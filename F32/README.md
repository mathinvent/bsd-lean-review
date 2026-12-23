# F32 · Rebuilding the proofs

This directory is the Lake project. Use a clean checkout with elan, Git and Python 3.10 or newer. The toolchain is Lean 4.37.1 and the locked Mathlib revision is `58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf`. Keep the supplied manifest.

```sh
set -e
lake exe cache get
lake build +PaperAudit
lake env lean -j2 -DwarningAsError=true Combined.lean > fresh.log 2>&1
python3 -B check-report.py fresh.log
```

Inspect [Combined.lean](Combined.lean) to see each exact type, the named proof and the axiom query. [PaperAudit.lean](PaperAudit.lean) imports the 61 source modules. A successful build and comparison cover all 442 declarations recorded for F23–F32. The comparison normalizes line endings and permits the three standard foundations propext, Classical.choice and Quot.sound only where reported for the same declaration. It rejects missing or duplicate entries.

The [claim ledger](../F32-claims.md) maps the four new modules to the paper. The [review guide](../F32.md) explains separate per-declaration checks and the numerical replay. No proof of full BSD is claimed.
