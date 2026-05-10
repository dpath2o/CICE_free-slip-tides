# CICE standalone tides — one-month October diagnostic experiment 03

**Purpose.** This note summarises the one-month October diagnostic experiment for `CICE_free-slip-tides`, extending the previous 10-day current-only tide test through the full month. The experiment is intended to determine whether the bathymetry-aware tidal-current implementation continues to produce a physically coherent model response after the initial ramp period, and whether the response becomes increasingly relevant to fast-ice mobility toward the back half of October.

**Bottom line.** This is an encouraging result. The tide-current pathway is clearly active, stable over a full month, and no longer appears as a negligible perturbation. The preferred full-mask stress-ratio diagnostic is approximately **0.09–0.20** from the supplied figure, while vulnerable near-threshold fast-ice cells show much larger local stress perturbations. The strongest evidence for fast-ice relevance is the raw speed-threshold flipping diagnostic: after the ramp period, `control fast → tide mobile` generally exceeds `control mobile → tide fast`, especially in the back half of the month. That is consistent with the idea that tidal currents could influence breakout/persistence and eventually the seasonal timing of FIA maxima, although the binary-days persistence response still needs to be checked explicitly.

**Interpretive caution.** The CSV stress-ratio columns are area-means of local pointwise ratios. They become very large when `|τ_ocn,control|` is locally small. For the headline full-mask force-balance statement, use the ratio-of-area-means plot, not the local-ratio mean. The local-ratio metrics are still useful for identifying vulnerable fast-ice cells.

---

## 1. Experiment configuration inferred from the supplied diagnostics

The attached `ice_diag.d` confirms this was a restart/branch run covering October 1994 with hourly instantaneous history output.

| Item | Value |
|---|---:|
| CICE version | CICE_6.6.2 |
| runtype | `continue` |
| use_restart_time | `.true.` |
| start time | 1994-10-01 00:00 |
| end time | 1994-11-01 00:00 |
| npt_unit / npt | `m` / `1` |
| timestep | 1800 s |
| history stream | hourly instantaneous, `histfreq='h'`, `hist_avg=.false.` |
| hourly history files written | 744 |
| bathymetry file | `/g/data/gv90/da1339/grids/ACCESS-OM3-025_topog.nc` |
| tide file | `/g/data/gv90/da1339/afim_input/CATS08_v23/CATS2008_v2023_on_CICE_tgrid_SH50_proto.nc` |
| tide constituents | 10: `m2 s2 n2 k2 k1 o1 p1 q1 mf mm` |
| SSH tide forcing | off for this current-only diagnostic |

The run used the bathymetry-aware limiter. The supplied diagnostics confirm:

| Limiter diagnostic | Value |
|---|---:|
| CATS `wct` raw min / max | 0 / 8044 m |
| CATS mask raw min / max | 0 / 1 |
| CICE bathymetry min / max | 11.8057 / 5363.4692 m |
| `tide_use_bathymetry_limit` | `.true.` |
| `tide_wct_min` / `tide_wct_full` | 20 / 80 m |
| `tide_h_eff_min` | 50 m |
| `tide_depth_mismatch` | 4.0 |

The current factor, speed cap, and ramp length were not echoed in the supplied `ice_diag.d`; based on the experiment sequence and the first 10 days broadly matching the previous short experiment, I have treated this as the **one-month extension of the minimal current-only tide experiment** rather than the next stronger `tide_curr_fac=0.5` test.

---

## 2. Run status and operational notes

The model reached the requested end time and wrote the final hourly history file:

```text
Finished writing ./history/iceh_inst.1994-11-01-00000.nc
```

Relevant timers from `ice_diag.d`:

| Timer | Seconds |
|---|---:|
| Total | 4278.69 |
| TimeLoop | 4266.37 |
| Dynamics | 1027.87 |
| Coupling | 3008.61 |
| ReadWrite | 2543.48 |
| History | 2537.71 |
| Forcing | 3006.97 |
| EVP | 969.07 |

History I/O dominates the runtime, which is expected for hourly global output. This is a strong practical reason to move the eventual two-year experiment back to daily output once the hourly mechanism has been diagnosed.

One attached runlog contains many `SIGTERM` messages in `ice_write_hist/gather_global_dbl`, but the supplied `ice_diag.d` also shows a completed October run with 744 hourly history files and final timers. I would treat that failed runlog as a likely aborted/previous attempt unless it corresponds to the actual case used to produce the figures. The successful `ice_diag.d` should be the primary status source.

---

## 3. Velocity perturbation pathway

![Velocity perturbation pathway](figures/ivel_perturb.png)

This plot shows the tide-current perturbation remains dynamically active beyond the initial 10-day window. The important qualitative signal is not just that `uocn/vocn` are different, but that the ice velocity and relative ice-ocean velocity pathway are also responding through the month.

The back half of October shows the clearest fast-ice-relevant behaviour: the perturbation is no longer just a small oscillatory current signal superimposed on the background state. It appears to be modifying the modelled ice dynamics in a way that persists after the ramp period. This matters because the seasonal FIA question is not about instantaneous tidal motion alone; it is about whether repeated tidal stressing can alter the persistence of near-stationary coastal ice.

I would still keep this plot as a **pathway diagnostic**, not a final physical metric. The ocean-stress and speed-threshold flipping diagnostics are more directly interpretable.

---

## 4. Ocean-stress perturbation from tides

![Ocean-stress perturbation from tides](figures/ocn-tau_perturb_tides.png)

The tide run produces a visible ocean-stress perturbation through the full month. Approximate values estimated from the figure are:

| diagnostic                | min    | mean   | median   | max    | source                                   |
|:--------------------------|:-------|:-------|:---------|:-------|:-----------------------------------------|
| area-mean abs(τ_ocn), control | ~0.072 | ~0.115 | ~0.114   | ~0.166 | estimated from ocn-tau_perturb_tides.png |
| area-mean abs(τ_ocn), tide    | ~0.078 | ~0.121 | ~0.119   | ~0.172 | estimated from ocn-tau_perturb_tides.png |
| area-mean abs(Δτ_ocn)        | ~0.013 | ~0.018 | ~0.018   | ~0.024 | estimated from ocn-tau_perturb_tides.png |

The perturbation is not dominant relative to the background atmospheric stress, but it is large enough to be mechanically meaningful. The effect is especially important in cells near the fast-ice speed threshold, where the background ocean stress can be small and a modest absolute perturbation can change the local mobility state.

---

## 5. Preferred full-mask stress-ratio diagnostic

![Ocean-stress to tide-stress ratio](figures/ocn_stress_to_tide_stress_ratio.png)

The preferred full-mask ratio-of-area-means diagnostic is approximately:

| diagnostic                                                         | min   | mean   | median   | max   | source                                             |
|:-------------------------------------------------------------------|:------|:-------|:---------|:------|:---------------------------------------------------|
| preferred full-mask ratio-of-area-means abs(Δτ_ocn) / abs(τ_ocn,control) | ~0.09 | ~0.146 | ~0.141   | ~0.20 | estimated from ocn_stress_to_tide_stress_ratio.png |

This is the most concise result for the full ice mask: the tide-current implementation is now producing an O(10%) ocean-stress perturbation, not a sub-1% perturbation. That is a major difference from the first low-amplitude/capped test and supports proceeding to a stronger current-only experiment before adding SSH-gradient forcing.

---

## 6. Near-threshold fast-ice stress perturbation

![Ocean-stress perturbation in near-threshold fast-ice cells](figures/ocn_stress_perturb_near_LFI.png)

The near-threshold fast-ice cells show the strongest response. The absolute near-threshold stress perturbation grows through the month and is largest in the back half of October. This is exactly the region of phase space where tides should matter if they are going to influence FIA seasonality: cells that are close to being classified as fast ice, but can be periodically mobilised by repeated stress perturbations.

### Summary statistics from `stresses_near_LFI_thresh.csv`

Full-month statistics:

|                                            |    min |    mean |   median |     p90 |     p95 |      p99 |       max |
|:-------------------------------------------|-------:|--------:|---------:|--------:|--------:|---------:|----------:|
| local ratio mean, full ice mask [-]        | 0.2931 |  5.1869 |   2.3533 |  6.4815 |  8.3103 |  31.1776 | 1095.71   |
| local ratio mean, near-threshold cells [-] | 1.151  | 19.6009 |  10.5074 | 38.9905 | 59.0949 | 128.405  |  678.549  |
| near-threshold abs(Δτ_ocn) [N m^-2]           | 0.0166 |  0.0281 |   0.027  |  0.0387 |  0.042  |   0.0476 |    0.0494 |
| near-threshold abs(τ_ocn,control) [N m^-2]    | 0.0087 |  0.0174 |   0.0174 |  0.0218 |  0.023  |   0.0302 |    0.0344 |

Comparison between the first 10 days, post-ramp period, and back half of October:

|                                            |   first10_mean |   first10_median |   first10_p95 |   postramp_mean |   postramp_median |   postramp_p95 |   backhalf_mean |   backhalf_median |   backhalf_p95 |
|:-------------------------------------------|---------------:|-----------------:|--------------:|----------------:|------------------:|---------------:|----------------:|------------------:|---------------:|
| local ratio mean, full ice mask [-]        |         1.4392 |           0.8929 |        2.7751 |          6.9645 |            3.1427 |         9.453  |          8.0561 |            3.3633 |         9.5314 |
| local ratio mean, near-threshold cells [-] |         5.647  |           2.2244 |       22.3245 |         26.2386 |           15.7171 |        69.08   |         27.6199 |           19.0907 |        66.9869 |
| near-threshold abs(Δτ_ocn) [N m^-2]           |         0.0222 |           0.022  |        0.0278 |          0.0309 |            0.0302 |         0.0436 |          0.032  |            0.0311 |         0.0445 |
| near-threshold abs(τ_ocn,control) [N m^-2]    |         0.0176 |           0.0175 |        0.0228 |          0.0173 |            0.0173 |         0.0233 |          0.0173 |            0.0173 |         0.0233 |

The strongest clean result in that table is the increase in **absolute** near-threshold stress perturbation:

```text
first 10 days mean near-threshold |Δτ_ocn|  ≈ 0.0222 N m^-2
post-ramp mean near-threshold |Δτ_ocn|     ≈ 0.0309 N m^-2
back-half mean near-threshold |Δτ_ocn|     ≈ 0.0320 N m^-2
```

That is a useful, less denominator-sensitive way to say that the tidal influence becomes stronger later in the month.

### Peak times

| metric                                     | min_time            |   min_value | max_time            |   max_value |
|:-------------------------------------------|:--------------------|------------:|:--------------------|------------:|
| local ratio mean, full ice mask [-]        | 1994-10-01 11:00:00 |    0.293143 | 1994-10-25 13:00:00 | 1095.71     |
| local ratio mean, near-threshold cells [-] | 1994-10-03 16:00:00 |    1.15101  | 1994-10-28 09:00:00 |  678.549    |
| near-threshold abs(Δτ_ocn) [N m^-2]           | 1994-10-10 02:00:00 |    0.016627 | 1994-10-24 15:00:00 |    0.049377 |
| near-threshold abs(τ_ocn,control) [N m^-2]    | 1994-10-21 16:00:00 |    0.008705 | 1994-10-16 00:00:00 |    0.034377 |

The extreme local-ratio peaks should not be over-interpreted as physical stress magnitudes. They are mostly telling us where the control ocean stress denominator is very small. The absolute `|Δτ_ocn|` peak is more physically useful: about **0.0494 N m⁻²** on **1994-10-24 15:00:00**.

### Selected daily means

|            |   local ratio mean, full ice mask [-] |   local ratio mean, near-threshold cells [-] |   near-threshold abs(Δτ_ocn) [N m^-2] |   near-threshold abs(τ_ocn,control) [N m^-2] |
|:-----------|--------------------------------------:|---------------------------------------------:|-----------------------------------:|------------------------------------------:|
| 1994-10-01 |                                0.3612 |                                       1.1766 |                             0.0198 |                                    0.017  |
| 1994-10-05 |                                0.7408 |                                       1.8453 |                             0.0219 |                                    0.0183 |
| 1994-10-10 |                                2.0855 |                                      19.7432 |                             0.0184 |                                    0.012  |
| 1994-10-11 |                                3.2958 |                                      14.9469 |                             0.0202 |                                    0.0134 |
| 1994-10-16 |                                1.4808 |                                       6.9637 |                             0.0352 |                                    0.0255 |
| 1994-10-20 |                                4.7467 |                                      25.7382 |                             0.0301 |                                    0.0144 |
| 1994-10-24 |                                6.9637 |                                      46.8283 |                             0.0385 |                                    0.0155 |
| 1994-10-25 |                               54.1451 |                                      32.4182 |                             0.0388 |                                    0.0194 |
| 1994-10-28 |                                6.2879 |                                      57.8508 |                             0.0296 |                                    0.0161 |
| 1994-10-31 |                                3.1165 |                                      19.9669 |                             0.0382 |                                    0.0228 |

The daily means support the interpretation that the near-threshold response is stronger after the ramp period and especially in the back half of October.

---

## 7. Raw speed-threshold cell flipping before binary-days persistence

![Speed-threshold cell flipping before binary-days persistence](figures/ispd_threshold_b4_bindays_class.png)

This is the most directly encouraging fast-ice diagnostic. The tide perturbation is moving a substantial area across the raw speed threshold before the binary-days persistence filter is applied.

Approximate values estimated from the figure:

| diagnostic                      | min   | mean     | median   | max   | source                                                              |
|:--------------------------------|:------|:---------|:---------|:------|:--------------------------------------------------------------------|
| control fast → tide mobile area | ~24   | ~109     | ~109     | ~228  | 10^3 km^2; estimated from ispd_threshold_b4_bindays_class.png       |
| control mobile → tide fast area | ~10   | ~55      | ~42      | ~90+  | 10^3 km^2; figure estimate; occasional extraction artefacts ignored |
| near speed threshold area       | ~465  | ~650–690 | ~655     | ~940  | 10^3 km^2; estimated from ispd_threshold_b4_bindays_class.png       |

The key interpretation is directional: `control fast → tide mobile` is generally larger than `control mobile → tide fast`, particularly later in the month. That is the signature you need if tides are to reduce over-persistent fast ice and potentially shift the simulated FIA maximum earlier.

The next missing link is persistence. The raw hourly/daily speed threshold tells us that tides can mobilise cells, but the binary-days FIA metric requires repeated mobility within the classification window. The next diagnostic should count whether tide-driven mobility persists long enough to change `FI_mask` under the 11-day / 9-day rule.

---

## 8. Interpretation relative to the 10-day experiment

This one-month result builds directly on the 10-day diagnostic experiment. The first 10 days show the same broad behaviour: stress perturbations are already meaningful, vulnerable near-threshold cells respond strongly, and raw threshold crossings are present. The important new information is what happens after the initial ramp period.

Relative to the 10-day result:

| Quantity | 10-day diagnostic interpretation | One-month diagnostic interpretation |
|---|---|---|
| Model stability | Stable over 10 days | Stable through a full October branch, with final hourly output written |
| Full-mask stress-ratio pathway | O(10%) perturbation | O(10%) perturbation sustained through month, roughly 0.09–0.20 in preferred figure |
| Near-threshold stress perturbation | Strong local response | Stronger in back half; absolute `|Δτ_ocn|` mean rises from ~0.022 to ~0.032 N m⁻² after mid-month |
| Raw speed-threshold flipping | Encouraging but short-window | More compelling; tide-mobilised area is sustained and generally larger than compensating gains |
| FIA seasonality implication | Mechanism plausible | Mechanism now plausibly relevant to late-season persistence/breakout timing |

This supports your interpretation: tidal currents are being implemented in a way that definitely affects modelled sea ice under this configuration, and the response appears particularly relevant to fast ice later in the month. That is the strongest sign so far that tides could affect breakout and the seasonal timing of FIA.

---

## 9. Recommendation for the next current-only experiment

Before implementing SSH-gradient forcing, I agree with running one more one-month current-only experiment using your proposed stronger but still controlled settings:

```fortran
tide_data_type    = 'harmonic'
tide_data_format  = 'CICE_TMD3'
tide_data_file    = '/g/data/gv90/da1339/afim_input/CATS08_v23/CATS2008_v2023_on_CICE_tgrid_SH50_proto.nc'
tide_use_currents = .true.
tide_use_ssh      = .false.
tide_use_bathymetry_limit = .true.
tide_curr_fac             = 0.5
tide_speed_cap            = 2.0
tide_wct_min              = 10.0
tide_wct_full             = 80.0
tide_h_eff_min            = 50.0
tide_depth_mismatch       = 4.0
tide_ramp_days            = 20.0
```

The main change from this experiment is not just `tide_curr_fac=0.5`; lowering `tide_wct_min` from 20 m to 10 m will also allow more shallow/coastal cells to receive tapered tidal-current forcing. That is physically reasonable if the bathymetry-aware taper and `h_eff_min=50 m` remain active, but it should be diagnosed carefully.

For a full-month run with `tide_ramp_days=20`, interpret the month in two windows:

| Window | Purpose |
|---|---|
| 1–20 October | ramp/stability and transient adjustment |
| 21–31 October | full-amplitude `tide_curr_fac=0.5` current-only response |

I would keep hourly output for this one final current-only October test, because it is still a mechanism experiment. After that, if stable and coherent, move to daily output.

---

## 10. Path to two-year daily-output experiment

The two-year experiment should not use the full hourly diagnostic stream. At daily output, keep enough fields to diagnose both FIA and the tide mechanism:

```fortran
f_aice     = 'd'
f_hi       = 'd'
f_uvel     = 'd'
f_vvel     = 'd'
f_uocn     = 'd'
f_vocn     = 'd'
f_strocnx  = 'd'
f_strocny  = 'd'
f_strairx  = 'd'
f_strairy  = 'd'
f_strintx  = 'd'
f_strinty  = 'd'
f_strength = 'd'
f_divu     = 'd'
f_shear    = 'd'
```

For the first two-year test, I would still keep `tide_use_ssh=.false.`. The clean scientific sequence is:

```text
1. Current-only tides: does repeated tidal stressing alter FIA seasonality?
2. SSH-gradient tides: does adding sea-surface tilt alter the same metrics further?
3. Combined interpretation: currents versus pressure-gradient/tidal-slope pathway.
```

That separation will make the results much easier to defend.

---

## 11. Current conclusion

This one-month experiment is an important milestone. It shows that bathymetry-limited harmonic tidal currents in standalone CICE are not just numerically active; they produce a sustained and fast-ice-relevant dynamical response. The clearest evidence is the combination of:

1. sustained O(10%) full-mask ocean-stress perturbation;
2. much larger local perturbations in near-threshold fast-ice cells;
3. increasing absolute near-threshold `|Δτ_ocn|` after the ramp period;
4. substantial `control fast → tide mobile` area in the raw threshold-flipping diagnostic;
5. strongest apparent fast-ice relevance toward the back half of October.

This justifies one more stronger current-only monthly experiment before adding SSH. If the stronger run remains stable and increases persistence-relevant mobility, then it is reasonable to move quickly to a two-year daily-output tide/no-tide pair to test whether the mechanism translates into FIA seasonality.
