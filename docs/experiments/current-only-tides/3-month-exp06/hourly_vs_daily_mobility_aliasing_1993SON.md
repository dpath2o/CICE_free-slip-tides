# Hourly-vs-daily mobility aliasing in the LD-tides experiment

**Experiment:** `LD-tides`
**Period:** 1 September--30 November 1993
**Diagnostic output:** paired hourly and daily CICE history output
**Threshold:** ice speed = `5.0e-4 m s^-1`
**Spatial mask:** Southern Hemisphere, ice-covered cells with daily-mean `aice > 0.15` and `hi > 0.05 m`
**Static grid:** `~/AFIM_archive/LD-tides/zarr/iceh_static.zarr` for `tarea`, `tmask`, and `TLAT`
**Terminology:** this document uses **mobile** and **immobile**, not *fast ice*, because fast ice requires mechanical fastening/persistence over a finite time window.

## Purpose

The immediate question was whether daily CICE history output is sufficient for diagnosing landfast-ice-relevant immobility in a tide-forced experiment, or whether daily vector-mean velocities alias out sub-daily tidal mobilisation. This matters because the existing binary-days / rolling-mean classification workflow operates as a post-simulation analysis on daily output. If tides primarily mobilise ice on sub-daily timescales, daily vector-mean `uvel/vvel` can look immobile even where hourly speed repeatedly exceeds the immobility threshold.

The diagnostic therefore compares two mobility estimates for each model day:

1. **Daily-vector mobility:** speed from daily-vector-mean ice velocity, `sqrt(mean(uvel)^2 + mean(vvel)^2)`.
2. **Hourly mobility:** scalar hourly ice speed, `sqrt(uvel^2 + vvel^2)`, assessed across hourly history files.

Cells are called **daily immobile** when the daily-vector speed is below `5.0e-4 m s^-1`. A daily-immobile cell is called **hidden hourly-mobile** if hourly speed exceeds the same threshold for at least part of the day.

## Data quality and run status

The diagnostic processed **91 daily rows** over September--November 1993. September 1 had 23 hourly files; all other processed days had 24 hourly files. The final workflow used real CICE T-cell area from `iceh_static.zarr`, with the static grid subset to the Southern Hemisphere history grid before area integration.

September should be treated partly as ramp/spin-up because the tide experiment used a finite tide ramp. The most defensible scientific interpretation should lean on October--November, while September remains useful for confirming that the diagnostic pathway behaves consistently.

## Headline result

Daily vector-mean velocity substantially underestimates hourly mobility in cells that would otherwise be classified as immobile candidates. Averaged over September--November, the daily-immobile candidate area is approximately **745 x 10^3 km^2**. Of this, approximately **269 x 10^3 km^2** is mobile for at least one hourly output in the same day, equivalent to **36.4%** of the daily-immobile candidate area.

The signal remains large under stricter persistence-within-day tests: **234 x 10^3 km^2** is mobile for at least 3 h/day, and **175 x 10^3 km^2** is mobile for at least 6 h/day. These areas are not small in the context of Antarctic landfast-ice diagnostics.

## Monthly summary of hidden hourly mobility

| Month   |   Daily immobile area (10^3 km²) |   Hidden hourly-mobile any (10^3 km²) |   Hidden ≥3 h/day (10^3 km²) |   Hidden ≥6 h/day (10^3 km²) | Hidden any / daily immobile   | Hidden ≥3 h / daily immobile   |
|:--------|---------------------------------:|--------------------------------------:|-----------------------------:|-----------------------------:|:------------------------------|:-------------------------------|
| 1993-09 |                              731 |                                   306 |                          270 |                          206 | 41.7%                         | 36.8%                          |
| 1993-10 |                              719 |                                   270 |                          233 |                          173 | 37.9%                         | 32.8%                          |
| 1993-11 |                              785 |                                   230 |                          197 |                          145 | 29.5%                         | 25.3%                          |

The hidden hourly-mobile area declines from September to November, but remains substantial after the September ramp period. October retains approximately **270 x 10^3 km^2** of daily-immobile area that is hourly-mobile at least once per day, including **233 x 10^3 km^2** mobile for at least 3 h/day and **173 x 10^3 km^2** mobile for at least 6 h/day. In November, the corresponding areas are still approximately **230**, **197**, and **145 x 10^3 km^2**, respectively.

## Speed diagnostics in the immobile-or-near-marginal zone

The velocity-magnitude diagnostics support the same interpretation. In the daily-immobile-or-near-marginal zone, hourly scalar, RMS, and maximum speeds are materially larger than the daily-vector speed. This is the expected signature of oscillatory motion being partly cancelled by daily vector averaging.

| Month   |   Daily vector speed (m s⁻¹) |   Hourly scalar mean (m s⁻¹) |   Hourly RMS (m s⁻¹) |   Hourly max (m s⁻¹) |   Mean mobile fraction |
|:--------|-----------------------------:|-----------------------------:|---------------------:|---------------------:|-----------------------:|
| 1993-09 |                     0.000561 |                     0.000985 |             0.00115  |              0.00222 |                  0.456 |
| 1993-10 |                     0.000538 |                     0.000892 |             0.00103  |              0.00192 |                  0.433 |
| 1993-11 |                     0.000464 |                     0.000807 |             0.000912 |              0.00162 |                  0.358 |

Expressed as ratios relative to daily-vector speed:

| Month   |   Scalar/daily-vector |   RMS/daily-vector |   Max/daily-vector |
|:--------|----------------------:|-------------------:|-------------------:|
| 1993-09 |                  1.76 |               2.05 |               3.95 |
| 1993-10 |                  1.66 |               1.91 |               3.56 |
| 1993-11 |                  1.74 |               1.97 |               3.49 |

Across the three months, hourly scalar mean speed is approximately **1.7 times** the daily-vector speed, hourly RMS speed is approximately **2.0 times** the daily-vector speed, and hourly maximum speed is approximately **3.5--4.0 times** the daily-vector speed.

## Daily variability

The signal is not confined to a single day. Across all processed days:

| Metric                   | Min   | Mean   | Max   |
|:-------------------------|:------|:-------|:------|
| Hidden any area          | 165   | 269    | 425   |
| Hidden ≥3 h/day area     | 138   | 234    | 375   |
| Hidden ≥6 h/day area     | 95    | 175    | 299   |
| Hidden any fraction      | 21.2% | 36.4%  | 57.6% |
| Hidden ≥3 h/day fraction | 16.4% | 31.6%  | 48.3% |

The daily hidden hourly-mobile fraction ranges from **21.2%** to **57.6%** of the daily-immobile candidate area, with a period mean of **36.4%**. The stricter `>=3 h/day` metric ranges from **16.4%** to **48.3%**, with a period mean of **31.6%**.

## Interpretation

These diagnostics show that the tide-forced hourly ice velocity contains a substantial sub-daily mobility signal that is suppressed by daily vector-mean velocity output. Therefore, the similarity between daily classified `LD-tides` and non-tidal blend-strain experiments should not be interpreted as evidence that tides are dynamically irrelevant. At least part of the tidal mechanism can be hidden by the temporal filtering implicit in daily output and daily post-processing.

The result is most defensibly framed as **mobility-state aliasing**:

> A large fraction of cells that are immobile under daily-vector velocity are intermittently mobile under hourly velocity.

This does not by itself prove that those cells are or are not fast ice, because fast ice requires persistence/mechanical fastening over a finite window. However, it does show that the daily mobility input to the binary-days classifier is not equivalent to the hourly mobility input. Consequently, a daily-only classifier can overestimate immobility in a tide-forced simulation by missing sub-daily mobilisation.

## Implications for the classification workflow

The existing daily binary-days / rolling-mean workflow is still scientifically useful, but this result suggests it may be too low-pass for tide-forced experiments. The next analysis step should not immediately be full in-model fast-ice classification. Instead, the more controlled path is:

1. Derive daily mobility summaries from hourly `uvel/vvel`, such as hourly-any-mobile, hourly-fraction-mobile, hourly-RMS speed, and hourly-maximum speed.
2. Compare persistence classification using daily-vector mobility versus hourly-derived daily mobility counters.
3. Repeat the diagnostic for a no-tide or non-tidal blend-strain hourly control if possible, at least for October, to isolate the tide-specific contribution from generic high-frequency model variability.
4. Only consider embedding counters or persistence logic in CICE if hourly-derived mobility demonstrably changes the classified fast-ice product in a coherent and physically interpretable way.

## Cautions

- The diagnostic evaluates **mobility**, not fast ice. The terms *mobile* and *immobile* should be retained until persistence criteria are applied.
- September includes tide ramp-up and should be treated as a diagnostic/spin-up month. October--November provide the cleaner evidence.
- The analysis currently uses only the `LD-tides` hourly run. A matched hourly no-tide control would strengthen attribution specifically to tides.
- The hidden hourly-mobile area should be mapped spatially. Area-integrated metrics are strong, but regional coherence near known tidal/fast-ice zones would make the mechanism much more compelling.

## Suggested concise write-up

Hourly tide-forced ice velocities reveal substantial intermittent mobility in cells that daily vector-mean velocities classify as immobile. Over September--November 1993, approximately **269 x 10^3 km^2** per day, on average, is daily-immobile but hourly-mobile at least once, representing **36%** of the daily-immobile candidate area. Even with stricter within-day criteria, approximately **234 x 10^3 km^2** is mobile for at least 3 h/day and **175 x 10^3 km^2** for at least 6 h/day. In the daily-immobile-or-near-marginal zone, hourly RMS speed is approximately twice the daily-vector speed, and hourly maximum speed is 3.5--4.0 times larger. These results indicate that daily velocity output can alias sub-daily tidal mobilisation, meaning that daily post-processed immobility classifications may under-detect tide-driven mobility. This provides a plausible mechanism by which tides can affect the mechanical fastening pathway without producing an obvious difference in daily classified circum-Antarctic fast-ice area.

## Proposed figure set for morning

1. **Monthly bar plot:** daily-immobile area, hidden hourly-mobile any, hidden `>=3 h/day`, and hidden `>=6 h/day`.
2. **Speed-ratio panel:** daily-vector speed, hourly scalar mean, hourly RMS, and hourly maximum speed in the immobile-or-near-marginal zone.
3. **Daily time series:** hidden hourly-mobile area and daily-immobile hidden fraction.
4. **Map diagnostics:** October mean hidden hourly-mobile frequency and mean hourly maximum speed over the daily-immobile candidate zone.

## Provenance

Input files reviewed:

- `hourly_vs_daily_fast_ice_diagnostics_1993SON.log`
- `hourly_vs_daily_fast_ice_diagnostics_1993-09_to_1993-11.csv`
- `hourly_vs_daily_fast_ice_diagnostics_1993-09_to_1993-11_partial.csv`
- `hourly_vs_daily_fast_ice_diagnostics_1993-09_to_1993-11_monthly_summary.csv`

The monthly and period statistics in this document are derived from the attached CSV outputs.
