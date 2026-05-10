#!/usr/bin/env python3
"""Summarise current-only tide stress diagnostics for an experiment directory.

Usage:
  python summarise_stress_csv.py ../tables/stresses_near_LFI_thresh.csv
"""
from pathlib import Path
import sys
import pandas as pd

path = Path(sys.argv[1]) if len(sys.argv) > 1 else Path('../tables/stresses_near_LFI_thresh.csv')
df = pd.read_csv(path, parse_dates=['time'])
cols = ['tau_ratio_full_ice_mask', 'tau_ratio_near_threshold', 'delta_tau_near_threshold', 'tau_control_near_threshold']
periods = {
    'full_month': df,
    'first_10_days': df[df.time < pd.Timestamp('1994-10-11')],
    'back_half': df[df.time >= pd.Timestamp('1994-10-16')],
    'post_ramp': df[df.time >= pd.Timestamp('1994-10-21')],
}
rows=[]
for pname,d in periods.items():
    for c in cols:
        rows.append({
            'period': pname, 'metric': c, 'n': len(d),
            'min': d[c].min(), 'mean': d[c].mean(), 'median': d[c].median(),
            'p75': d[c].quantile(.75), 'p95': d[c].quantile(.95), 'max': d[c].max(),
        })
out = pd.DataFrame(rows)
print(out.to_markdown(index=False, floatfmt='.4g'))
