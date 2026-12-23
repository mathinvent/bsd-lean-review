# F35 Lean project

The [review guide](../F35.md) describes the coverage limits. The [claim ledger](../F35-claims.md) links to the new declarations. [Combined.lean](Combined.lean) imports the full project. Use the pinned toolchain and manifest.

~~~sh
set -e
lake exe cache get
lake build +PaperAudit
lake env lean -j2 -DwarningAsError=true Combined.lean > fresh.log 2>&1
python3 -B check-report.py fresh.log
~~~

The reference report covers 562 declarations. The algebraic claims are individually inspectable in PaperAudit. They do not establish full BSD. Run the commands from this directory. To repeat the standalone checks and calculations, use the [source archive](../BSD-F35-Overleaf.zip).
