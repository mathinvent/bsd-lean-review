# F40 Lean build

From this directory use the commands below with elan, Git and Python 3 installed. A first build needs access to the pinned dependencies.

```bash
set -e
lake exe cache get
lake build +PaperAudit
lake env lean -j2 -DwarningAsError=true Combined.lean > fresh.log 2>&1
python3 -B check-report.py fresh.log
```

The project uses Lean and mathlib v4.37.1. The 127 modules compile as a library. Combined.lean imports it, applies the named declarations to their expected types and asks Lean to print their axiom dependencies.

[Step ledger](../F40-claims.md) · [Source hashes](source-sha256.txt) · [Recorded report](total.log) · [104 separate checks](separate.jsonl)

The report checker compares the log against all 988 names and allowed dependencies. A match of archived files alone does not run Lean. See the [research ZIP](../BSD-F40-Overleaf.zip) for the additional separate-process checks and numerical inputs. The expected types were extracted from the Lean source. Paper coverage is partial.
