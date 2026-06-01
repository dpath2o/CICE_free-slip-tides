# Current-only tidal forcing experiments

These experiment notes document current-only CATS2008_v2023 tidal forcing tests in standalone `CICE_free-slip-tides`, with free-slip and lateral-drag physics active.

The purpose is to make the diagnostic pathway reviewable by supervisors before moving from hourly short/monthly tests to longer daily-output integrations and, later, separate SSH-gradient forcing tests.

## Experiments

| Experiment | Duration | Tide-current emphasis |
|---|---:|---|
| [`10-days-exp02`](10-days-exp02/) | 10 days | Initial bathymetry-aware current-only stability/pathway test |
| [`1-month-exp03`](1-month-exp03/) | 1 month | First October extension of current-only tide pathway |
| [`1-month-exp04`](1-month-exp04/) | 1 month | Stronger current-only October experiment with bathymetry limiter and 20-day ramp |
| [`1-year-exp05`](1-year-exp05/) | 12 months | full year (1993) experiment with same settings as exp04 except no hourly output just daily|
| [`3-month-exp06`](3-month-exp06/) | 3 months | three-year (1993) experiment with same settings as above except hourly-avg. and daily-avg. results|

Large CICE history files, restart files, and Zarr stores are intentionally excluded from this repository-ready package.
