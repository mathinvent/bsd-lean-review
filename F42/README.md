# Replaying F42

From this directory run the commands below with elan and Python 3. The build pins Lean and mathlib to v4.37.1. All 152 Lean files in PaperAudit are included. The root import and cumulative file pin the selected types and request the axiom reports. Use the [ledger](../F42-claims.md) and [review notes](../F42.md) to check the limits of formalization.

~~~bash
set -e
lake exe cache get
lake build +PaperAudit
lake env lean -j2 -DwarningAsError=true Combined.lean >fresh.log 2>&1
python3 -B check-report.py fresh.log
~~~

The comparison checks local source and log hashes, the exact replay, theorem names and reported foundations. The recorded separate checks were run in two groups on Sprites. Use the formal directory of the [research archive](../BSD-F42-Overleaf.zip) to rerun them. These checks do not establish full BSD.
