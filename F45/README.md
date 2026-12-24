# F45 verification project

Use elan with the Lean and mathlib v4.37.1 pins. Run from this directory in a clean checkout. The cache command needs network access.

~~~bash
set -e
lake exe cache get
lake build +PaperAudit
lake env lean -j2 -DwarningAsError=true Combined.lean >fresh.log 2>&1
python3 -B check-report.py fresh.log
~~~

The final command checks hashes, report names, allowed dependencies and equality with the recorded output. It also checks the saved results of the 118 individual processes. To rerun those processes use the formal directory and run.sh in the [source archive](../BSD-F45-Overleaf.zip). The [ledger](../F45-claims.md) distinguishes selected propositions from their broader mathematical contexts. No theorem here proves full BSD.
