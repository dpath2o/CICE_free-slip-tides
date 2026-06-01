#!/usr/bin/env python3
import argparse
import warnings
from pathlib import Path
import numpy as np
import pandas as pd
import xarray as xr
import logging
import sys
import traceback

def parse_args():
    p = argparse.ArgumentParser(description="Compare daily-vector fast-ice classification with hourly-derived mobility diagnostics.")
    p.add_argument("--hist-dir", required=True, type=Path)
    p.add_argument("--start-date", required=True)
    p.add_argument("--end-date", required=True)
    p.add_argument("--out-csv", required=True, type=Path)
    p.add_argument("--thr", default=5.0e-4, type=float)
    p.add_argument("--near-mult", default=4.0, type=float)
    p.add_argument("--min-hourly-files", default=20, type=int)
    p.add_argument("--log-file", default=None, type=Path, help=("Optional log-file path. Default is beside this Python script: "
                                                                "hourly_vs_daily_fast_ice_diagnostics.log"))
    p.add_argument("--static-zarr", required=True, type=Path, help="Path to iceh_static.zarr containing tarea, tmask, TLAT/TLON.")
    p.add_argument("--hemisphere", default="SH", choices=["SH", "NH"])
    return p.parse_args()

def load_static_grid(static_zarr: Path, hemisphere: str, logger: logging.Logger):
    logger.info("Loading static grid from: %s", static_zarr)

    static = xr.open_zarr(static_zarr, consolidated=False)

    required = ["tarea", "tmask", "TLAT"]
    missing = [v for v in required if v not in static]
    if missing:
        raise ValueError(f"Static Zarr missing required variables: {missing}")

    tarea = static["tarea"].load()
    tmask = static["tmask"].load()
    tlat = static["TLAT"].load()

    # Remove accidental time dimension if present.
    if "time" in tarea.dims:
        tarea = tarea.isel(time=0)
    if "time" in tmask.dims:
        tmask = tmask.isel(time=0)
    if "time" in tlat.dims:
        tlat = tlat.isel(time=0)

    hemisphere = hemisphere.upper()
    if hemisphere == "SH":
        hemi_mask = tlat < 0.0
    elif hemisphere == "NH":
        hemi_mask = tlat > 0.0
    else:
        raise ValueError(f"Unsupported hemisphere: {hemisphere}")

    # CICE tmask may be logical, 0/1, or integer-like.
    ocean_mask = tmask > 0

    static_mask = ocean_mask & hemi_mask

    logger.info(
        "Loaded static grid: tarea dims=%s, tmask dims=%s, TLAT dims=%s",
        tarea.dims, tmask.dims, tlat.dims,
    )

    return {
        "tarea": tarea,
        "tmask": tmask,
        "TLAT": tlat,
        "static_mask": static_mask,
    }

def subset_static_grid_to_history(static_grid, template_ds, hemisphere, logger):
    """
    Match full/global static CICE grid to the history-output grid.

    Needed when history files are hemisphere-subsetted, e.g.
    static nj=1080 but SH history nj=540.
    """
    hemisphere = hemisphere.upper()

    tarea = static_grid["tarea"]
    tmask = static_grid["tmask"]
    tlat  = static_grid["TLAT"]

    hist_nj = template_ds.sizes["nj"]
    hist_ni = template_ds.sizes["ni"]

    stat_nj = tarea.sizes["nj"]
    stat_ni = tarea.sizes["ni"]

    if stat_ni != hist_ni:
        raise ValueError(
            f"Static/history ni mismatch: static ni={stat_ni}, history ni={hist_ni}"
        )

    # Already matched.
    if stat_nj == hist_nj:
        logger.info(
            "Static grid already matches history grid: nj=%d, ni=%d",
            hist_nj, hist_ni,
        )

    # Common case: global static grid, hemisphere-subset history.
    elif stat_nj == 2 * hist_nj:
        candidates = [
            ("first", slice(0, hist_nj)),
            ("last",  slice(stat_nj - hist_nj, stat_nj)),
        ]

        scored = []
        for name, slc in candidates:
            block_tlat = tlat.isel(nj=slc)
            if hemisphere == "SH":
                score = float((block_tlat < 0.0).mean().compute())
            elif hemisphere == "NH":
                score = float((block_tlat > 0.0).mean().compute())
            else:
                raise ValueError(f"Unsupported hemisphere: {hemisphere}")

            scored.append((score, name, slc))

        scored.sort(reverse=True)
        best_score, best_name, best_slc = scored[0]

        if best_score < 0.5:
            raise ValueError(
                f"Could not identify {hemisphere} half of static grid. "
                f"Best candidate={best_name}, score={best_score:.3f}"
            )

        logger.info(
            "Subsetting static grid from nj=%d to nj=%d using %s half for %s "
            "(hemisphere-score=%.3f)",
            stat_nj, hist_nj, best_name, hemisphere, best_score,
        )

        tarea = tarea.isel(nj=best_slc)
        tmask = tmask.isel(nj=best_slc)
        tlat  = tlat.isel(nj=best_slc)

    else:
        raise ValueError(
            f"Unsupported static/history nj mismatch: static nj={stat_nj}, "
            f"history nj={hist_nj}. Expected same size or 2x global/static grid."
        )

    ocean_mask = tmask > 0

    # Force static arrays to use the same nj/ni coordinates as the working history dataset.
    # This avoids xarray alignment problems after positional hemisphere slicing.
    for dim in ("nj", "ni"):
        if dim in template_ds.dims:
            if dim in tarea.coords:
                tarea = tarea.drop_vars(dim)
            if dim in tmask.coords:
                tmask = tmask.drop_vars(dim)
            if dim in tlat.coords:
                tlat = tlat.drop_vars(dim)
            tarea = tarea.assign_coords({dim: template_ds[dim]})
            tmask = tmask.assign_coords({dim: template_ds[dim]})
            tlat = tlat.assign_coords({dim: template_ds[dim]})
    ocean_mask = tmask > 0
    if hemisphere == "SH":
        hemi_mask = tlat < 0.0
    else:
        hemi_mask = tlat > 0.0
    static_mask = ocean_mask & hemi_mask

    logger.info(
        "Matched static grid: tarea dims=%s, history dims=(nj=%d, ni=%d)",
        tarea.dims, hist_nj, hist_ni,
    )

    return {
        "tarea": tarea,
        "tmask": tmask,
        "TLAT": tlat,
        "static_mask": static_mask,
    }

def get_area(ds, hist_dir: Path, day: str):
    if "tarea" in ds:
        area = ds["tarea"]
        if "time" in area.dims:
            area = area.isel(time=0)
        return area, "hourly:tarea"
    daily_file = hist_dir / f"iceh.{day}.nc"
    if daily_file.exists():
        dsd = xr.open_dataset(daily_file)
        if "tarea" in dsd:
            area = dsd["tarea"]
            if "time" in area.dims:
                area = area.isel(time=0)
            return area, f"daily:{daily_file.name}"
    warnings.warn(f"No tarea found for {day}; using unit cell area. Area columns will be cell-count-like, not 10^3 km^2.")
    return xr.ones_like(ds["aice"].isel(time=0)), "unit_area"

def area_sum_1e3km2(area, mask):
    return (area.where(mask).sum(skipna=True) / 1.0e9)

def awmean(area, x, mask):
    w = area.where(mask)
    return (x.where(mask) * w).sum(skipna=True) / w.sum(skipna=True)

def scalar(x):
    try:
        return float(x.compute())
    except Exception:
        return float(x)

def setup_logging(args):
    script_dir = Path(__file__).resolve().parent
    if args.log_file is None:
        log_file = script_dir / "hourly_vs_daily_fast_ice_diagnostics.log"
    else:
        log_file = args.log_file
    log_file.parent.mkdir(parents=True, exist_ok=True)
    logger = logging.getLogger("hourly_vs_daily_fastice")
    logger.setLevel(logging.INFO)
    logger.handlers.clear()
    fmt = logging.Formatter(fmt="%(asctime)s | %(levelname)-8s | %(message)s", datefmt="%Y-%m-%d %H:%M:%S")
    file_handler = logging.FileHandler(log_file, mode="a")
    file_handler.setLevel(logging.INFO)
    file_handler.setFormatter(fmt)
    stream_handler = logging.StreamHandler(sys.stdout)
    stream_handler.setLevel(logging.INFO)
    stream_handler.setFormatter(fmt)
    logger.addHandler(file_handler)
    logger.addHandler(stream_handler)
    # Capture warnings.warn(...) into the same log file.
    logging.captureWarnings(True)
    warnings_logger = logging.getLogger("py.warnings")
    warnings_logger.handlers.clear()
    warnings_logger.addHandler(file_handler)
    warnings_logger.addHandler(stream_handler)
    warnings_logger.setLevel(logging.WARNING)
    logger.info("=" * 100)
    logger.info("Starting hourly-vs-daily fast-ice diagnostic")
    logger.info("Log file: %s", log_file)
    return logger, log_file

def format_daily_row(row):
    """Compact one-line daily progress report for log file."""
    if row is None:
        return "row=None"
    return (f"{row['day']} | "
            f"n_hourly              = {row['n_hourly_files']:02d} | "
            f"ice                   = {row['ice_area_1e3_km2']:10.2f} | "
            f"daily_imm             = {row['daily_immobile_area_1e3_km2']:10.2f} | "
            f"daily_mobile          = {row['daily_mobile_area_1e3_km2']:10.2f} | "
            f"near                  = {row['daily_near_area_1e3_km2']:10.2f} | "
            f"hidden_any            = {row['hidden_any_area_1e3_km2']:10.2f} | "
            f"hidden_3h             = {row['hidden_3h_area_1e3_km2']:10.2f} | "
            f"hidden_any_frac       = {row['daily_immobile_hidden_any_frac']:.4f} | "
            f"hidden_3h_frac        = {row['daily_immobile_hidden_3h_frac']:.4f} | "
            f"pulsed_near           = {row['pulsed_near_area_1e3_km2']:10.2f} | "
            f"mean_frac_mobile_near = {row['mean_frac_mobile_immobile_or_near']:.4f}")

def process_day(
    hist_dir: Path,
    day: str,
    thr: float,
    near_mult: float,
    min_hourly_files: int,
    logger: logging.Logger,
    static_grid: dict,
    hemisphere: str,
):
    files = sorted(hist_dir.glob(f"iceh_01h.{day}-*.nc"))
    if len(files) < min_hourly_files:
        logger.warning("Skipping %s: only %d hourly files", day, len(files))
        return None
    logger.info("Processing %s with %d hourly files", day, len(files))
    required = ["uvel", "vvel", "aice", "hi"]
    ds0 = xr.open_mfdataset(
        files,
        combine="by_coords",
        data_vars="minimal",
        coords="minimal",
        compat="override",
        parallel=False,
        chunks=None,
    )
    required = ["uvel", "vvel", "aice", "hi"]
    missing = [v for v in required if v not in ds0]
    if missing:
        ds0.close()
        raise ValueError(f"{day}: missing required variables: {missing}")
    # Apply the same history-domain choice that you want to analyse.
    # If your hourly files are global, this slices to SH-like half.
    # If your hourly files are already SH-only, do not slice here.
    ds_work = ds0[required]
    if ds_work.sizes["nj"] == 1080 and hemisphere.upper() == "SH":
        ds_work = ds_work.isel(nj=slice(0, 540))
    elif ds_work.sizes["nj"] == 1080 and hemisphere.upper() == "NH":
        ds_work = ds_work.isel(nj=slice(540, 1080))
    # Load only after final slicing.
    ds = ds_work.load()
    ds0.close()
    logger.info("%s working history grid: nj=%d, ni=%d", day, ds.sizes["nj"], ds.sizes["ni"])
    # Now match static grid to the actual working dataset, not ds0.
    static_day      = subset_static_grid_to_history(static_grid = static_grid,
                                                    template_ds = ds,
                                                    hemisphere  = hemisphere,
                                                    logger      = logger)
    area            = static_day["tarea"]
    static_mask     = static_day["static_mask"]
    area_src        = "static_zarr:tarea"
    aice            = ds["aice"].mean("time")
    hi              = ds["hi"].mean("time")
    ice             = static_mask & (aice > 0.15) & (hi > 0.05)
    u               = ds.isel(nj=slice(0,540))["uvel"]
    v               = ds.isel(nj=slice(0,540))["vvel"]
    spd_h           = np.hypot(u, v)
    # What daily averaged u/v would imply.
    spd_vec_dly     = np.hypot(u.mean("time"), v.mean("time"))
    # Hourly-derived scalar diagnostics.
    spd_scalar_mean = spd_h.mean("time")
    spd_rms         = np.sqrt((u * u + v * v).mean("time"))
    spd_max         = spd_h.max("time")
    frac_mob        = (spd_h > thr).mean("time")
    any_mob         = (spd_h > thr).any("time")
    dly_imm         = ice & (spd_vec_dly < thr)
    dly_mob         = ice & (spd_vec_dly >= thr)
    dly_near        = ice & (spd_vec_dly >= thr) & (spd_vec_dly < near_mult * thr)
    dly_imm_or_near = ice & (spd_vec_dly < near_mult * thr)
    hid_any         = dly_imm & any_mob
    hid_1h          = dly_imm & (frac_mob >= 1 / 24)
    hid_3h          = dly_imm & (frac_mob >= 3 / 24)
    hid_6h          = dly_imm & (frac_mob >= 6 / 24)
    pulsed_near     = dly_imm_or_near & (frac_mob > 0) & (frac_mob < 0.5)
    ice_area        = area_sum_1e3km2(area, ice)
    dly_imm_area    = area_sum_1e3km2(area, dly_imm)
    row             = {"day"                                      : day,
                       "n_hourly_files"                           : len(files),
                       "area_source"                              : area_src,
                       "ice_area_1e3_km2"                         : scalar(ice_area),
                       "daily_immobile_area_1e3_km2"              : scalar(dly_imm_area),
                       "daily_mobile_area_1e3_km2"                : scalar(area_sum_1e3km2(area, dly_mob)),
                       "daily_near_area_1e3_km2"                  : scalar(area_sum_1e3km2(area, dly_near)),
                       "daily_immobile_or_near_area_1e3_km2"      : scalar(area_sum_1e3km2(area, dly_imm_or_near)),
                       "hidden_any_area_1e3_km2"                  : scalar(area_sum_1e3km2(area, hid_any)),
                       "hidden_1h_area_1e3_km2"                   : scalar(area_sum_1e3km2(area, hid_1h)),
                       "hidden_3h_area_1e3_km2"                   : scalar(area_sum_1e3km2(area, hid_3h)),
                       "hidden_6h_area_1e3_km2"                   : scalar(area_sum_1e3km2(area, hid_6h)),
                       "pulsed_near_area_1e3_km2"                 : scalar(area_sum_1e3km2(area, pulsed_near)),
                       "daily_immobile_hidden_any_frac"           : np.nan,
                       "daily_immobile_hidden_3h_frac"            : np.nan,
                       "mean_daily_vector_speed_immobile_or_near" : scalar(awmean(area, spd_vec_dly, dly_imm_or_near)),
                       "mean_hourly_scalar_speed_immobile_or_near": scalar(awmean(area, spd_scalar_mean, dly_imm_or_near)),
                       "mean_hourly_rms_speed_immobile_or_near"   : scalar(awmean(area, spd_rms, dly_imm_or_near)),
                       "mean_hourly_max_speed_immobile_or_near"   : scalar(awmean(area, spd_max, dly_imm_or_near)),
                       "mean_frac_mobile_immobile_or_near"        : scalar(awmean(area, frac_mob, dly_imm_or_near))}
    if row["daily_immobile_area_1e3_km2"] > 0:
        row["daily_immobile_hidden_any_frac"] = (row["hidden_any_area_1e3_km2"] / row["daily_immobile_area_1e3_km2"])
        row["daily_immobile_hidden_3h_frac"]  = (row["hidden_3h_area_1e3_km2"] / row["daily_immobile_area_1e3_km2"])
    return row

def main():
    args = parse_args()
    logger, log_file = setup_logging(args)
    logger.info("hist_dir         : %s", args.hist_dir)
    logger.info("start_date       : %s", args.start_date)
    logger.info("end_date         : %s", args.end_date)
    logger.info("out_csv          : %s", args.out_csv)
    logger.info("thr              : %.6e", args.thr)
    logger.info("near_mult        : %.3f", args.near_mult)
    logger.info("min_hourly_files : %d", args.min_hourly_files)
    args.out_csv.parent.mkdir(parents=True, exist_ok=True)
    days = pd.date_range(args.start_date, args.end_date, freq="D")
    logger.info("static_zarr      : %s", args.static_zarr)
    logger.info("hemisphere       : %s", args.hemisphere)
    static_grid = load_static_grid(static_zarr=args.static_zarr, hemisphere=args.hemisphere, logger=logger)
    rows = []
    for d in days:
        day = d.strftime("%Y-%m-%d")
        try:
            row = process_day(
                hist_dir=args.hist_dir,
                day=day,
                thr=args.thr,
                near_mult=args.near_mult,
                min_hourly_files=args.min_hourly_files,
                logger=logger,
                static_grid=static_grid,
                hemisphere=args.hemisphere,
            )
            if row is not None:
                rows.append(row)
                logger.info("DAILY_ROW | %s", format_daily_row(row))
                # Write partial progress after every successful day.
                # This lets you inspect results while the PBS job is still running.
                partial_df = pd.DataFrame(rows)
                partial_csv = args.out_csv.with_name(args.out_csv.stem + "_partial.csv")
                partial_df.to_csv(partial_csv, index=False)
                logger.info("Wrote partial CSV: %s", partial_csv)
        except Exception as exc:
            logger.error("Failed processing %s: %s", day, exc)
            logger.error(traceback.format_exc())
            raise
    df = pd.DataFrame(rows)
    df.to_csv(args.out_csv, index=False)
    monthly_csv = args.out_csv.with_name(args.out_csv.stem + "_monthly_summary.csv")
    if not df.empty:
        df["month"] = pd.to_datetime(df["day"]).dt.to_period("M").astype(str)
        numeric_cols = df.select_dtypes(include="number").columns
        monthly = df.groupby("month")[numeric_cols].mean()
        monthly.to_csv(monthly_csv)
        logger.info("Wrote monthly diagnostics: %s", monthly_csv)
    else:
        logger.warning("No rows were processed; monthly summary not written")
    logger.info("Wrote daily diagnostics: %s", args.out_csv)
    logger.info("Finished hourly-vs-daily fast-ice diagnostic")
    logger.info("Log file: %s", log_file)

if __name__ == "__main__":
    main()
