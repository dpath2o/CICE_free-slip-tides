# CICE standalone tides — 10-day October diagnostic experiment 02

**Purpose.** This note summarises the second short diagnostic experiment for `CICE_free-slip-tides`: a 10-day October branch run using harmonic CATS2008_v2023 tidal currents coupled into standalone CICE with free-slip and lateral-drag physics. The specific aim was to test whether the new bathymetry-aware tidal-current limiter gives a stronger, still-stable ocean-stress perturbation before increasing the tidal-current forcing again.

**Bottom line.** Experiment 02 is a clear step forward. The model completed successfully with hourly instantaneous output, and the tide perturbation is now large enough to matter dynamically. The full-ice-mask ocean-stress response is visually about **O(10%)** in the preferred ratio-of-area-means diagnostic, and the near-threshold fast-ice cells show much stronger perturbations than the previous low-amplitude experiment. Raw speed-threshold cell flipping also increased substantially. This justifies moving to the next controlled increase, but the diagnostic products also show two caveats: the velocity-perturbation plot should be checked for label/variable consistency, and the local pointwise stress-ratio means can become very large when the denominator stress is small.

---

## 1. Experiment configuration

This run used the bathymetry-aware limiter and a cautious current factor before the planned next run.

| Setting                   | Value                                                                                  |
|:--------------------------|:---------------------------------------------------------------------------------------|
| runtype                   | 'continue'                                                                             |
| npt_unit                  | 'd'                                                                                    |
| npt                       | 10                                                                                     |
| histfreq                  | 'h','x','x','x','x'                                                                    |
| histfreq_n                | 1 , 1 , 1 , 1 , 1                                                                      |
| hist_avg                  | .false.,.true.,.true.,.true.,.true.                                                    |
| history_file              | 'iceh'                                                                                 |
| bathymetry_file           | '/g/data/gv90/da1339/grids/ACCESS-OM3-025_topog.nc'                                    |
| bathymetry_format         | 'default'                                                                              |
| use_bathymetry            | .true.                                                                                 |
| lateral_drag              | .true.                                                                                 |
| form_func                 | 'blend_strain'                                                                         |
| Cs                        | 2.0e-4                                                                                 |
| Cq                        | 50.0                                                                                   |
| C_L                       | 0.15                                                                                   |
| u_sat                     |                                                                                        |
| u_blend                   |                                                                                        |
| eps_blend                 | 1.0e-7                                                                                 |
| blend_exp                 | 2.0                                                                                    |
| u0                        |                                                                                        |
| tide_data_type            | 'harmonic'                                                                             |
| tide_data_format          | 'CICE_TMD3'                                                                            |
| tide_data_file            | '/g/data/gv90/da1339/afim_input/CATS08_v23/CATS2008_v2023_on_CICE_tgrid_SH50_proto.nc' |
| tide_use_currents         | .true.                                                                                 |
| tide_use_ssh              | .false.                                                                                |
| tide_use_bathymetry_limit | .true.                                                                                 |
| tide_curr_fac             | 0.25                                                                                   |
| tide_speed_cap            | 1.0                                                                                    |
| tide_wct_min              | 20.0                                                                                   |
| tide_wct_full             | 80.0                                                                                   |
| tide_h_eff_min            | 50.0                                                                                   |
| tide_depth_mismatch       | 4.0                                                                                    |
| tide_ramp_days            | 10.0                                                                                   |

Key interpretation of the settings:

- `tide_curr_fac = 0.25` means the applied tidal-current amplitude is still deliberately sub-physical.
- `tide_ramp_days = 10` means the half-cosine ramp reaches the full `0.25` factor only at the end of this 10-day run.
- `tide_use_ssh = .false.` keeps this as a **current-only** tide experiment. That is the right sequencing; SSH-gradient forcing should remain a separate later pathway.
- `tide_use_bathymetry_limit = .true.` means the new limiter is active: tidal transports are filtered through CATS `wct`, CICE bathymetry, a smooth shallow-depth taper, an effective minimum depth, and a high emergency speed cap.

---

## 2. Run status and operational notes

| Item                        | Value                |
|:----------------------------|:---------------------|
| Completion                  | successful           |
| CICE hourly history outputs | 240                  |
| Walltime used               | 00:23:48             |
| NCPUs requested             | 1232                 |
| Memory requested / used     | 700.0 GB / 339.03 GB |
| Service units               | 610.87               |
| Total timer                 | 1410.19 s            |
| History timer               | 841.04 s             |
| Forcing timer               | 1011.51 s            |

The run completed cleanly. The output stream produced **240 hourly instantaneous history files**, covering 1994-10-01 01:00 to 1994-10-11 00:00. History I/O is now a major part of the run cost, which is expected for hourly global output.

There are repeated `zap_snow_temperature: temperature out of bounds` messages in `ice_diag.d`/runlog, but I did not find a tide-specific abort, remap failure, or model crash. Treat those snow-temperature messages as something to keep tracking, but they did not prevent this diagnostic tide experiment from completing.

---

## 3. Bathymetry-aware limiter diagnostics

| Diagnostic                       | Value                                       |
|:---------------------------------|:--------------------------------------------|
| CATS wct raw min / max           | 0 / 8044 m                                  |
| CATS mask raw min / max          | 0 / 1                                       |
| CICE bathymetry min / max        | 11.8057 / 5363.4692 m                       |
| Depth taper interval             | 20–80 m                                     |
| Effective minimum depth          | 50 m                                        |
| Depth mismatch threshold         | 4.0                                         |
| Master-task local limiter counts | valid=0, tapered=0, zeroed=4840, mismatch=0 |

The bathymetry/water-column numbers are plausible: CATS `wct` spans 0–8044 m, while the CICE bathymetry field spans roughly 11.8–5363.5 m. The limiter therefore has enough information to suppress unresolved shallow cells and avoid transport-to-current blow-ups.

One implementation caveat: the current printed limiter counts appear to be **local to the master task/block**, not global reductions across all MPI tasks. The master-task local count reports zero valid cells, but that does not mean the limiter is globally inactive; the diagnostic figures show tides are active. Before using these counts in a manuscript or slide, add global reductions for `n_valid`, `n_tapered`, `n_zeroed`, and `n_mismatch`.

Recommended diagnostic fix:

```fortran
! conceptually: replace local-only counter printing with global sums
n_valid_global    = global_sum(n_valid)
n_tapered_global  = global_sum(n_tapered)
n_zeroed_global   = global_sum(n_zeroed)
n_mismatch_global = global_sum(n_mismatch)
```

---

## 4. Velocity perturbation pathway

![Velocity perturbation pathway](figures/ivel_perturb.png)

This diagnostic shows the tide-forced run is no longer a weak perturbation of the previous kind. The ocean-current perturbation grows smoothly through the 10-day ramp and reaches roughly **5 × 10⁻³ m s⁻¹** by the end of the experiment. The ice-velocity and relative ice–ocean terms are much larger than in the earlier low-amplitude test, indicating that the ice state is responding nonlinearly to the imposed tide-current perturbation.

However, this plot should be audited before using it as a final result. The orange, green, and red curves suggest that at least one plotted quantity may not be a simple vector perturbation in the same sense as the earlier diagnostic. In particular, `|Δu_ice|` and `|Δ(u_ocn - u_ice)|` appear close to **O(0.04 m s⁻¹)**, while `|Δu_ocn|` is only **O(0.005 m s⁻¹)**. That may be physically possible if the coupled ice state diverges strongly from the control, but it is large enough that I would verify the plotting variables and alignment before interpreting the sign/magnitude mechanistically.

Recommended check before the next write-up version:

```python
# confirm these are vector differences, not absolute speeds
assert np.allclose(d_ice_vec, hypot2(TIDE.uvel - CTRL.uvel, TIDE.vvel - CTRL.vvel))
assert np.allclose(d_rel_vec, hypot2((TIDE.uocn - TIDE.uvel) - (CTRL.uocn - CTRL.uvel),
                                    (TIDE.vocn - TIDE.vvel) - (CTRL.vocn - CTRL.vvel)))
```

---

## 5. Ocean-stress perturbation

![Ocean-stress perturbation from tides](figures/ocn-tau_perturb_tides.png)

This is the main success metric for Experiment 02. In the previous low-amplitude experiment, the area-mean ocean-stress perturbation was much less than 1% of the background ocean stress. Here, the tide run produces a visibly separated ocean-stress magnitude relative to the control.

The absolute perturbation `|Δτ_ocn|` is roughly **0.012–0.017 N m⁻²** across the 10-day experiment, while the control ocean stress varies roughly **0.08–0.16 N m⁻²**. This is no longer a negligible perturbation in the force balance.

The atmospheric stress remains larger than the ocean stress through much of the interval, but the tide-induced ocean-stress perturbation is now comparable to a meaningful fraction of the internal-stress diagnostic and should be large enough to influence near-threshold fast-ice cells.

---

## 6. Full-mask stress-ratio diagnostic

![Ocean-stress to tide-stress ratio](figures/ocn_stress_to_tide_stress_ratio.png)

The stable ratio diagnostic shown in this figure is approximately **0.09–0.16**, i.e. about **9–16%**. This is the cleanest high-level indicator that the bathymetry-limited current forcing is doing what it was supposed to do: it has moved the tide-current experiment from a visually detectable velocity perturbation to a dynamically meaningful stress perturbation.

Important distinction: the CSV also contains an area-mean of **local pointwise ratios**. That diagnostic can become very large when `|τ_ocn,control|` is locally small. For the full-mask headline result, I would prefer the ratio of area-mean stresses:

```python
ratio_preferred = awmean(abs_delta_tau_ocn, ice_mask) / awmean(tau_ocn_control, ice_mask)
```

rather than:

```python
ratio_local_mean = awmean(abs_delta_tau_ocn / tau_ocn_control, ice_mask)
```

The first is better for assessing the domain-integrated force-balance perturbation. The second is useful for identifying vulnerable, low-background-stress regions.

---

## 7. Near-threshold fast-ice stress perturbation

![Ocean-stress perturbation in near-threshold fast-ice cells](figures/ocn_stress_perturb_near_LFI.png)

The near-threshold fast-ice cells are now highly sensitive to the tide perturbation. The local stress-ratio diagnostic is above the 10% line throughout the experiment and reaches very large values around 7–8 October and again near 10 October. These large values should be interpreted carefully because they can reflect small control-stress denominators, but they are still important: they identify cells where the imposed tide perturbation is dynamically significant relative to the local background ocean stress.

Summary statistics from `stresses_near_LFI_thresh.csv`:

|                                                                   |    min |   mean |   median |     max |    std |
|:------------------------------------------------------------------|-------:|-------:|---------:|--------:|-------:|
| Area-mean of local |Δτ_ocn|/|τ_ocn,control|, full ice mask        | 0.2932 | 1.2336 |   0.8358 | 47.5763 | 3.2965 |
| Area-mean of local |Δτ_ocn|/|τ_ocn,control|, near-threshold cells | 1.1492 | 4.1669 |   2.1896 | 38.0728 | 5.3399 |
| Area-mean |Δτ_ocn|, near-threshold cells [N m^-2]                 | 0.0155 | 0.0217 |   0.0217 |  0.0288 | 0.0034 |
| Area-mean |τ_ocn,control|, near-threshold cells [N m^-2]          | 0.0111 | 0.0176 |   0.0175 |  0.0245 | 0.0031 |

Peak values:

| Metric                                 | Peak time        |   Peak value |
|:---------------------------------------|:-----------------|-------------:|
| Full-mask local stress-ratio mean      | 1994-10-07 05:00 |      47.5763 |
| Near-threshold local stress-ratio mean | 1994-10-07 16:00 |      38.0728 |
| Near-threshold |Δτ_ocn|                | 1994-10-04 13:00 |       0.0288 |
| Near-threshold |τ_ocn,control|         | 1994-10-04 11:00 |       0.0245 |

Daily means through 10 October:

| time       |   tau_ratio_full_ice_mask |   tau_ratio_near_threshold |   delta_tau_near_threshold |   tau_control_near_threshold |
|:-----------|--------------------------:|---------------------------:|---------------------------:|-----------------------------:|
| 1994-10-01 |                    0.3614 |                     1.1767 |                     0.0198 |                       0.017  |
| 1994-10-02 |                    0.3623 |                     1.2131 |                     0.0225 |                       0.0194 |
| 1994-10-03 |                    0.4599 |                     1.1873 |                     0.0237 |                       0.0203 |
| 1994-10-04 |                    0.5425 |                     1.3383 |                     0.0262 |                       0.0225 |
| 1994-10-05 |                    0.7459 |                     1.871  |                     0.0219 |                       0.0183 |
| 1994-10-06 |                    1.1101 |                     2.8084 |                     0.0213 |                       0.0172 |
| 1994-10-07 |                    4.2772 |                    11.2639 |                     0.0243 |                       0.0184 |
| 1994-10-08 |                    1.819  |                     6.4969 |                     0.0227 |                       0.0169 |
| 1994-10-09 |                    1.1882 |                     3.5109 |                     0.0186 |                       0.0141 |
| 1994-10-10 |                    1.4449 |                    10.5221 |                     0.0162 |                       0.012  |

The near-threshold cells show a mean local stress-ratio of **4.17** and a median of **2.19**, with a peak of **38.07**. The absolute near-threshold stress perturbation has a mean of **0.0217 N m⁻²**, compared with a mean control near-threshold stress of **0.0176 N m⁻²**. That is a very strong local response.

---

## 8. Raw speed-threshold cell flipping before binary-days persistence

![Speed-threshold cell flipping before binary-days persistence](figures/ispd_threshold_b4_bindays_class.png)

This is the most encouraging fast-ice classification diagnostic. The tide perturbation is now large enough to move a substantial area across the raw speed threshold before the binary-days persistence filter is applied.

Approximate figure-based interpretation:

| Diagnostic | Approximate range | Interpretation |
|---|---:|---|
| Near speed threshold area | ~500–980 × 10³ km² | A large reservoir of cells remains vulnerable to small mechanical perturbations. |
| Control fast → tide mobile | ~20–220 × 10³ km² | Tide forcing is now mobilising a substantial fast-ice area intermittently. |
| Control mobile → tide fast | ~10–90 × 10³ km² | Some compensation remains, but it is generally smaller than the tide-mobilised area. |

This is the key difference from the earlier test. Previously, lost/gained threshold crossings were small and largely cancelling. Here, `control fast → tide mobile` becomes clearly larger than `control mobile → tide fast` for extended periods, especially around 5–8 October. That is exactly the direction needed if tides are to reduce over-persistent late-season fast ice and potentially pull the simulated FIA maximum earlier.

The binary-days filter will still damp these hourly/raw crossings. The next useful question is therefore not just whether cells flip instantaneously, but whether they remain mobile often enough within the 11-day / 9-day classification window to alter `FI_mask`.

---

## 9. Comparison with the earlier low-amplitude experiment

| Quantity | Earlier low-amplitude tide run | Experiment 02 with bathymetry-aware limiter | Interpretation |
|---|---:|---:|---|
| Current factor | 0.1 | 0.25 with 10-day ramp | Experiment 02 is stronger but still sub-physical. |
| SSH forcing | on/unclear in earlier test; now intentionally off | off | Cleaner current-only pathway. |
| Area-mean ocean-stress perturbation | <1% | ~9–16% in preferred full-mask ratio figure | Large improvement in dynamical leverage. |
| Near-threshold stress ratio | locally >1, peak ~5 previously | median ~2.19, peak ~38.07 | Vulnerable cells are now strongly affected. |
| Raw fast/mobile cell flipping | mostly tens of 10³ km² | up to O(100–200) × 10³ km² | Stronger potential for persistence/FIA impact. |
| Stability | stable | stable | Safe to proceed cautiously. |

The key scientific message is that the bathymetry-aware limiter appears to let you increase physically motivated tide forcing without simply imposing a blunt global hard cap. It also produces a much more meaningful stress perturbation in the cells most relevant to fast-ice classification.

---

## 10. Recommendation before the next experiment

The proposed next settings are reasonable:

```fortran
tide_curr_fac             = 0.5
tide_speed_cap            = 1.5
tide_ramp_days            = 15.0
```

However, note the ramp implication. If the next run is again only 10 days long, a 15-day half-cosine ramp will not reach the full `0.5` factor. At day 10 of a 15-day ramp, the ramp multiplier is about 0.75, so the effective final current factor is approximately:

```text
0.5 × 0.75 = 0.375
```

That is still stronger than Experiment 02, which reached `0.25` at day 10, and it is probably a sensible stability step. But if you want to test the full `0.5` amplitude within the diagnostic window, either run for 15 days or use `tide_ramp_days = 10.0` again.

My preferred next step:

```fortran
! Stability-first version, good for the next run
tide_curr_fac             = 0.5
tide_speed_cap            = 1.5
tide_ramp_days            = 15.0
npt                       = 15   ! preferred if queue/storage cost is acceptable
```

If you keep `npt = 10`, label it clearly as a **partial-ramp 0.5 experiment**, not a full-amplitude 0.5 experiment.

---

## 11. Immediate follow-up diagnostics

For the next run, produce the same five figures again, but add two small improvements:

1. **Use ratio-of-area-means as the headline full-mask stress-ratio diagnostic.** Keep the area-mean of local pointwise ratios only for vulnerable-cell analysis.
2. **Add binary-days-window diagnostics** to determine whether the raw threshold crossings persist long enough to alter the classification mask.

Suggested additional metric:

```python
# For each cell, count how often tide run is mobile within the binary-days window
ctrl_fast_hourly = ice_spd_ctrl < ispd_thresh
tide_fast_hourly = ice_spd_tide < ispd_thresh

ctrl_mobile_count = (~ctrl_fast_hourly).rolling(time=11*24, center=True).sum()
tide_mobile_count = (~tide_fast_hourly).rolling(time=11*24, center=True).sum()

extra_mobile_hours = tide_mobile_count - ctrl_mobile_count
```

This will connect the hourly dynamics directly to the binary-days persistence logic.

---

## 12. Current conclusion

Experiment 02 supports the working hypothesis that tides can influence Antarctic fast-ice persistence in standalone CICE, provided that the tidal-current forcing is not suppressed into irrelevance. The bathymetry-aware limiter is doing useful work: it allows a stronger tide-current perturbation while keeping the model stable and physically constraining shallow/coastal current artefacts.

The next experiment should increase the current factor to 0.5 with a larger emergency cap and longer ramp. The expected result is not necessarily an immediate seasonal FIA correction; the first target is a clean scaling response:

```text
0.25-current experiment: stress perturbation O(10%), substantial raw threshold flipping.
0.5-current experiment: stronger but still stable perturbation, larger persistence-relevant mobility.
1.0-current experiment: near-physical current amplitude, only if 0.5 remains stable and coherent.
```

If the 0.5 experiment remains stable and increases persistent mobility in late-season near-threshold fast-ice cells, then a longer August–November branch experiment is justified to test whether tides can pull the simulated FIA maximum earlier.
