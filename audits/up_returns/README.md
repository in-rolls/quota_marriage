# Check UP marriage estimates using the printed election returns

The estimated change in the share of men linked to a wife after the 2005 quota moves from 0.309 to 0.311 percentage points. The estimated age gap changes by less than a thousandth of a year.

| Measure | Original | Five checked | All linked |
|---|---:|---:|---:|
| Linked wife share, 2005 quota (pp) | 0.3091 | 0.3109 | 0.3106 |
| Age gap, 2005 quota (years) | 0.0245 | 0.0247 | 0.0244 |

The archived polling-station bridge and cohorts keep the same 20,349 councils. Two councils change 2005 status in the checked run and 31 in the broader run. The raw elector files were unavailable. These estimates therefore measure recoding on the existing cohorts. The four Rajasthan primary tests stay in the eight-test adjustment.

The [UP source audit](https://github.com/in-rolls/local_elections_up/pull/19)
reads the seat column separately from the winner. The five checked changes
are statewide. The broad scenario uses all 98,150 linked rows, changing
119 known flags and filling 745 missing ones. The other rows retain their
original coding. The broad run tests sensitivity because 114 disagreements
still need visual review. Percentages marked pp are percentage points.

## Reproduce the comparison

Run `Rscript --vanilla audits/up_returns/check.R` at the repository root.
It checks the [comparison](comparison.csv) against the aggregate tables
for the [original](results/base), [five checked](results/five) and
[broader](results/all) runs using base R.

The [shared replay](https://github.com/in-rolls/quota_spending_review/tree/2acfc526f05a3773f1fb4e3d8c758fdc008554aa/audits/up_returns) records the source versions, input requirements
and commands for rebuilding the estimates from the study snapshots.
