# CICE standalone tides — one-month October diagnostic experiment 04

**Purpose.** This note summarises the latest one-month October (1994) diagnostic experiment for `CICE_free-slip-tides`. The experiment tests whether the bathymetry-aware, current-only CATS2008_v2023 harmonic tide implementation produces a coherent dynamical response in standalone CICE, and whether that response is relevant to near-threshold Antarctic fast ice in the later part of the month.

**Bottom line.** This result is very encouraging. The tide-current pathway is stable for a full October branch and now produces a sustained, visibly stronger ocean-stress perturbation than the preceding one-month diagnostic. The preferred full-mask stress-ratio figure reaches roughly **0.25–0.28** late in the month, while the CSV-based near-threshold diagnostics show the absolute ocean-stress perturbation increasing from about **0.023 N m⁻²** in the first 10 days to about **0.057 N m⁻²** after the 20-day ramp. The raw speed-threshold cell-flipping diagnostic is also now clearly asymmetric: `control fast → tide mobile` is generally larger than `control mobile → tide fast`, especially after the ramp has strengthened.

---

## 1. Experiment configuration inferred from `ice_diag.d`

| Item | Value |
|---|---:|
| CICE version | CICE 6.6.2 branch diagnostic output |
| runtype | `continue` |
| model timestep | 1800 s |
| run length | 1 month |
| diagnostic period | October 1994, hourly output through 1994-10-31 23:00 |
| history stream | hourly instantaneous, `histfreq='h'`, `hist_avg=.false.` |
| tide data type / format | `harmonic` / `CICE_TMD3` |
| tide file | `/g/data/gv90/da1339/afim_input/CATS08_v23/CATS2008_v2023_on_CICE_tgrid_SH50_proto.nc` |
| tide constituents | 10: `m2 s2 n2 k2 k1 o1 p1 q1 mf mm` |
| tidal currents | enabled |
| tidal SSH forcing | disabled |
| bathymetry-aware limiter | enabled |
| `tide_curr_fac` | 1.0 |
| `tide_speed_cap` | 2.0 m s⁻¹ |
| `tide_wct_min` / `tide_wct_full` | 20 / 80 m |
| `tide_h_eff_min` | 50 m |
| `tide_depth_mismatch` | 4.0 |
| `tide_ramp_days` | 20 days |

The 20-day half-cosine ramp means the effective tide amplitude approximately evolves as:

| Date in October | Ramp fraction | Effective current factor |
|---|---:|---:|
| Oct 1 | 0.00 | 0.00 |
| Oct 6 | 0.15 | 0.15 |
| Oct 11 | 0.50 | 0.50 |
| Oct 16 | 0.85 | 0.85 |
| Oct 21 onward | 1.00 | 1.00 |

The depth limiter diagnostics in `ice_diag.d` confirm that the CATS/TMD water-column thickness, tide mask, CICE bathymetry, and smoother depth taper were initialised. The local master-task min/max lines are tests only; they are not global extrema because they depend on which blocks are owned by `master_task`.

Relevant run products are included here:

- [`diagnostics/ice_diag.d`](diagnostics/ice_diag.d)
- [`diagnostics/tide_settings_excerpt.txt`](diagnostics/tide_settings_excerpt.txt)
- [`logs/cice.runlog.260510-113145`](logs/cice.runlog.260510-113145)
- [`logs/free-slip-tides.o167995971`](logs/free-slip-tides.o167995971)
- [`tables/stresses_near_LFI_thresh.csv`](tables/stresses_near_LFI_thresh.csv)

---

## 2. Run status and operational notes

The PBS output reports successful completion:

```text
CICE COMPLETED SUCCESSFULLY
CICE run completed successfully
Walltime Used: 01:12:57
Memory Used: 328.74GB
NCPUs Requested: 1232
```

The runlog includes repeated `zap_snow_temperature: temperature out of bounds!` messages near the end of the printed excerpt, but the model completed successfully. They do not appear to be a tide-forcing abort or instability signal in this experiment.

---

## 3. Velocity perturbation

![Velocity perturbation pathway](figures/ivel_perturb.png)

The velocity-pathway figure shows that the current-only tide forcing is no longer a subtle perturbation. The ocean-current perturbation grows through the 20-day ramp and reaches roughly O(0.02 m s⁻¹) late in the month. The ice velocity and relative ice-ocean velocity diagnostics also respond strongly. A useful interpretation is that the tide is not simply adding a small passive oscillation to the prescribed ocean current. It is changing the coupled ice/ocean relative-velocity pathway seen by the CICE dynamics. The scalar `Δ|u_ocn-u_ice|` is negative in the full-mask area mean for much of the month, so this figure should not be interpreted alone as “more relative speed everywhere”. The direct ocean-stress diagnostic below is the more authoritative force-balance metric.

---

## 4. Ocean-stress perturbation from tides

![Ocean-stress perturbation from tides](figures/ocn-tau_perturb_tides.png)

The simulation produces a sustained positive perturbation to the area-mean ocean stress. Visually, `abs(delta_tau_ocn)` increases from about 0.012–0.015 N m⁻² early in the month to roughly 0.02–0.03 N m⁻² later in the month. The tide-run `abs(tau_ocn)` is consistently above the no-tide control, while atmospheric stress remains the dominant external stress term. This is a strong improvement over the 10-day experiment with capped diagnostics, where the area-mean ocean-stress perturbation was much smaller. It re-indicates that the bathymetry-aware current-only pathway is now dynamically meaningful without relying primarily on SSH forcing, but also not swamping the mechanical ice stresses.

---

## 5. Full-mask stress-ratio diagnostic

![Ocean-stress to tide-stress ratio](figures/ocn_stress_to_tide_stress_ratio.png)

This figure is the preferred full-mask stress-ratio diagnostic because it represents the ratio of area-mean stress perturbation to the area-mean control ocean stress. It rises from about **0.09** early in October to repeated late-month peaks of roughly **0.25–0.28**. That is a substantial O(10%) to near-O(25%) perturbation in the modelled ocean-stress pathway. This is now large enough that it is reasonable to expect effects on fast-ice persistence, provided the perturbation occurs in cells that are close to the fast-ice speed threshold!

---

## 6. Near-threshold fast-ice stress perturbation

![Ocean-stress perturbation in near-threshold fast-ice cells](figures/ocn_stress_perturb_near_LFI.png)

Near-threshold fast-ice cells show the strongest and most intermittent response. The local-ratio curve has extreme spikes because the control stress denominator can become very small. Those spikes should be treated as a vulnerability indicator, not as the main physical magnitude. The more robust result is the absolute near-threshold stress perturbation from `stresses_near_LFI_thresh.csv`:

| metric                                     |    min |    mean |   median |     p75 |      p95 |      p99 |       max |
|:-------------------------------------------|-------:|--------:|---------:|--------:|---------:|---------:|----------:|
| local-ratio mean, full ice mask [-]        | 0.2932 | 13.6433 |   4.7547 |  9.052  |  19.9702 |  76.9225 | 4114.84   |
| local-ratio mean, near-threshold cells [-] | 1.1489 | 48.5654 |  26.2997 | 56.0808 | 140.893  | 364.68   | 2643.15   |
| near-threshold abs(delta_tau_ocn) [N m^-2]           | 0.0177 |  0.0409 |   0.0387 |  0.0549 |   0.07   |   0.0789 |    0.0879 |
| near-threshold abs(tau_ocn_control) [N m^-2]    | 0.0087 |  0.0174 |   0.0174 |  0.0197 |   0.023  |   0.0302 |    0.0344 |

The most important period comparison is:

| period        | metric                                     |    mean |   median |     p75 |      p95 |       max |
|:--------------|:-------------------------------------------|--------:|---------:|--------:|---------:|----------:|
| first_10_days | local-ratio mean, near-threshold cells [-] |  8.1239 |   2.5682 |  6.8668 |  33.3231 |   76.0346 |
| first_10_days | near-threshold abs(delta_tau_ocn) [N m^-2]           |  0.0232 |   0.0227 |  0.0252 |   0.0289 |    0.0319 |
| back_half     | local-ratio mean, near-threshold cells [-] | 75.1346 |  49.6013 | 77.1329 | 182.239  | 2643.15   |
| back_half     | near-threshold abs(delta_tau_ocn) [N m^-2]           |  0.0536 |   0.0538 |  0.0622 |   0.0732 |    0.0879 |
| post_ramp     | local-ratio mean, near-threshold cells [-] | 93.6673 |  59.2403 | 86.3614 | 220.2    | 2643.15   |
| post_ramp     | near-threshold abs(delta_tau_ocn) [N m^-2]           |  0.0575 |   0.0568 |  0.0653 |   0.0769 |    0.0879 |

The cleanest scalar result is the growth in near-threshold absolute stress perturbation:

```text
first 10 days mean near-threshold abs(delta_tau_ocn)  ≈ 0.0232 N m^-2
back-half mean near-threshold abs(delta_tau_ocn)     ≈ 0.0536 N m^-2
post-ramp mean near-threshold abs(delta_tau_ocn)     ≈ 0.0575 N m^-2
```

So the near-threshold stress perturbation is about **2.5× stronger after the ramp** than during the first 10 days. This is exactly the diagnostic behaviour expected if the tide-current forcing is becoming relevant to late-month fast-ice mobility and potential breakout.

### Peak times

| metric                                     | min_time            |   min_value | max_time            |   max_value |
|:-------------------------------------------|:--------------------|------------:|:--------------------|------------:|
| local-ratio mean, full ice mask [-]        | 1994-10-01 11:00:00 |      0.2932 | 1994-10-25 13:00:00 |   4114.84   |
| local-ratio mean, near-threshold cells [-] | 1994-10-03 16:00:00 |      1.1489 | 1994-10-28 09:00:00 |   2643.15   |
| near-threshold abs(delta_tau_ocn) [N m^-2]           | 1994-10-01 16:00:00 |      0.0177 | 1994-10-24 15:00:00 |      0.0879 |
| near-threshold abs(tau_ocn_control) [N m^-2]    | 1994-10-21 16:00:00 |      0.0087 | 1994-10-16 00:00:00 |      0.0344 |

The extreme local-ratio maxima should not be over-interpreted because they are denominator-sensitive. The absolute `abs(delta_tau_ocn)` peak is more physically useful: approximately **0.0879 N m⁻²** on **1994-10-24 15:00**.

### Selected daily means

| date       |   local-ratio mean, full ice mask [-] |   local-ratio mean, near-threshold cells [-] |   near-threshold abs(delta_tau_ocn) [N m^-2] |   near-threshold abs(tau_ocn_control) [N m^-2] |
|:-----------|--------------------------------------:|---------------------------------------------:|-----------------------------------:|------------------------------------------:|
| 1994-10-01 |                                0.3612 |                                       1.1766 |                             0.0198 |                                    0.017  |
| 1994-10-05 |                                0.7906 |                                       2.0732 |                             0.0221 |                                    0.0183 |
| 1994-10-10 |                                2.9867 |                                      32.8794 |                             0.0214 |                                    0.012  |
| 1994-10-11 |                                5.4057 |                                      26.5905 |                             0.024  |                                    0.0134 |
| 1994-10-16 |                                2.9622 |                                      18.175  |                             0.0449 |                                    0.0255 |
| 1994-10-20 |                                9.1384 |                                      53.0242 |                             0.0566 |                                    0.0144 |
| 1994-10-21 |                               13.7636 |                                     172.45   |                             0.0583 |                                    0.0104 |
| 1994-10-24 |                               16.3039 |                                     131.206  |                             0.0691 |                                    0.0155 |
| 1994-10-28 |                               19.0631 |                                     219.759  |                             0.0557 |                                    0.0161 |
| 1994-10-31 |                                7.493  |                                      56.5275 |                             0.0627 |                                    0.0228 |

---

## 7. Raw speed-threshold cell flipping before binary-days persistence

![Speed-threshold cell flipping before binary-days persistence](figures/ispd_threshold_b4_bindays_class.png)

This is the most directly encouraging fast-ice diagnostic. The tide perturbation is now moving a substantial and sustained area across the raw speed threshold before the binary-days persistence filter is applied.

The figure shows:

- a large near-threshold reservoir, roughly **500–1000 × 10³ km²** through October;
- `control fast → tide mobile` frequently around **100–250 × 10³ km²** after the first few ramp days;
- `control mobile → tide fast` generally lower, mostly **20–100 × 10³ km²**;
- the strongest tide-mobilised area appears after the tide ramp has become dynamically significant.

This asymmetry is the result I was hoping to see: current-only tides are preferentially mobilising cells that would otherwise remain fast in the control run.

*The next question is persistence*: do these raw mobility changes persist long enough to alter `FI_mask` under the 11-day / 9-day binary-days criterion?

---

## 8. How experiment 04 builds on experiments 02 and 03

The stress CSV comparison shows that experiment 04 is substantially stronger than the earlier monthly current-only diagnostic, especially after the ramp period.

| experiment   | period        |   mean_delta_tau_near_threshold_Nm2 |   median_delta_tau_near_threshold_Nm2 |   p95_delta_tau_near_threshold_Nm2 |   median_local_ratio_near_threshold |
|:-------------|:--------------|------------------------------------:|--------------------------------------:|-----------------------------------:|------------------------------------:|
| exp02_10d    | first_10_days |                              0.0217 |                                0.0217 |                             0.027  |                              2.1866 |
| exp03_1month | first_10_days |                              0.0222 |                                0.022  |                             0.0278 |                              2.2089 |
| exp03_1month | back_half     |                              0.032  |                                0.0311 |                             0.0445 |                             19.0907 |
| exp03_1month | post_ramp     |                              0.0335 |                                0.0326 |                             0.0457 |                             23.5197 |
| exp04_1month | first_10_days |                              0.0232 |                                0.0227 |                             0.0289 |                              2.5682 |
| exp04_1month | back_half     |                              0.0536 |                                0.0538 |                             0.0732 |                             49.6013 |
| exp04_1month | post_ramp     |                              0.0575 |                                0.0568 |                             0.0769 |                             59.2403 |

Compared with experiment 03, the post-ramp mean near-threshold absolute stress perturbation increased from about **0.0335 N m⁻²** to about **0.0575 N m⁻²**, a factor of roughly **1.7**. The first 10 days are similar because the 20-day ramp keeps the effective current amplitude modest early in the month. The divergence occurs after mid-month, when the ramp approaches full strength.

This supports the interpretation that the implementation is now crossing from a proof-of-coupling test into a dynamically meaningful fast-ice forcing experiment.

---

## 9. Interpretation for FIA seasonality

This experiment supports these three statements:

1. **Tidal currents are dynamically active in standalone CICE.** The current-only CATS2008_v2023 forcing changes the modelled ocean-current, ice-velocity, and ocean-stress pathways.

2. **The response is fast-ice relevant.** The largest and most interpretable response occurs in near-threshold fast-ice cells, and the raw speed-threshold flipping is biased toward `control fast → tide mobile`.

3. **The timing is encouraging.** The response strengthens in the back half of October, after the ramp has approached full amplitude. That is the part of the seasonal cycle where a tide-induced reduction in persistence could plausibly affect breakout timing and the seasonal FIA maximum.

This does not yet prove that tides shift the `binary-days` FIA maximum. The missing diagnostic is a direct comparison of classified `FI_mask` and FIA under the operational binary-days method. However, the hourly mechanics now look strong enough to justify moving to a longer daily-output experiment before adding SSH forcing.

---

## 10. Recommended next step

Before adding SSH-gradient forcing, I will run a longer current-only experiment with daily CICE output using this same implementation class:

```fortran
tide_data_type             = 'harmonic'
tide_data_format           = 'CICE_TMD3'
tide_use_currents          = .true.
tide_use_ssh               = .false.
tide_use_bathymetry_limit  = .true.
tide_curr_fac              = 1.0
tide_speed_cap             = 2.0
tide_wct_min               = 20.0
tide_wct_full              = 80.0
tide_h_eff_min             = 50.0
tide_depth_mismatch        = 4.0
tide_ramp_days             = 20.0
```

For the two-year daily-output experiment, the key outputs should be sufficient for classification and dynamical attribution:

```text
aice, hi, uvel, vvel, uocn, vocn, strocnx, strocny,
strairx, strairy, strintx, strinty, strength, divu, shear
```

I will also retain diagnostics to reconstruct the tide experiment settings from `ice_diag.d`, including the tide namelist block and bathymetry-limiter block.

The decision point after the two-year run should be:

- Does current-only tidal forcing reduce late-season over-persistence?
- Does it shift FIA maximum timing leftward toward observations?
- Are the changes regionally concentrated in tidally active continental-shelf/coastal sectors?
- Does the binary-days persistence filter retain the hourly/daily mobility signal seen here?

If the answer is positive or regionally promising, then SSH forcing should be added as a distinct, separately attributable experiment rather than mixed into the current-only pathway at this stage.

