# Birch and Swinnerton-Dyer research · F40

Andrew S. Rice · 23 December 2026

**Partial formal verification.** The current build checks 988 named statements, including 104 new in F40. The prime average bound in F40 Step 20, full BSD for the marked curve and the general leading-coefficient formula remain open in this project.

[Six-page supplement](BSD-F40-Validation.pdf) · [Step-by-step Lean coverage](F40-claims.md) · [Research and open questions](F40.md) · [Corrections and internal reviews](F40-review.md) · [F40 release](https://github.com/mathinvent/bsd-lean-review/releases/tag/F40)

## Reproduce the formal checks

Use Git, elan and Python 3 with a network connection for the pinned Lean and mathlib v4.37.1 dependencies. Repository access is required. Run these commands in a fresh directory.

```bash
set -e
git clone --branch F40 --single-branch https://github.com/mathinvent/bsd-lean-review.git
cd bsd-lean-review/F40
lake exe cache get
lake build +PaperAudit
lake env lean -j2 -DwarningAsError=true Combined.lean > fresh.log 2>&1
python3 -B check-report.py fresh.log
```

Compare [the 127 modules](F40/PaperAudit), [expected statements](F40/Combined.lean), [recorded Lean log](F40/total.log), [104 individual checks](F40/separate.jsonl) and [source hashes](F40/source-sha256.txt). The recorded run on Sprites reports 454 declarations with no axioms. All other reports reference only subsets of propext, Classical.choice and Quot.sound. The individual tests reuse types extracted from source. Review each statement against its mathematical use.

## What changed

* Steps 1–5 give bounds on the mean and on a bounded function of the original prime errors. The lower bound above 0.30 needed in Step 20 is unproved. [Formal implications](F40/PaperAudit/PrimeMean40.lean) assume analytic inputs.
* Steps 6–10 treat a transformed sequence on each fixed arithmetic progression. [Power series checks](F40/PaperAudit/Series40.lean) cover the selected identities and conditional implications. Convergence to one remains open.
* Steps 11–20 give a four-prime derivative criterion, a class bound and 24 additional finite rows through 1979. The first untreated prime is 1987. The [length checks](F40/PaperAudit/Unit40.lean) do not supply uniform nonvanishing.
* Steps 21–29 analyze the real cyclotomic tower and recover integers from signed central values. See [seed checks](F40/PaperAudit/Seed40.lean), [norm and growth checks](F40/PaperAudit/Growth40.lean) and [rounding](F40/PaperAudit/Packet40.lean). The absolute equality remains open.

| Proof note | Cross-review |
|---|---|
| [Prime averages and general curves](F40-general.md) | [Weighted sums and rates](F40-check-general.md) |
| [Elliptic units](F40-tame.md) | [Relative class bound](F40-check-units.md) |
| [Tower and recovery](F40-local.md) | [Elementary divisors and character subsets](F40-check-tower.md) |

[Manuscript source](F40-manuscript.tex) · [Research archive with numerical replay](BSD-F40-Overleaf.zip) · [Checksums](F40-SHA256SUMS.txt) · [Release history](https://github.com/mathinvent/bsd-lean-review/releases)

## Earlier guides

[F39](F39.md) · [F38](F38.md) · [F37](F37.md) · [F36](F36.md) · [F35](F35.md) · [F34](F34.md) · [F33](F33.md) · [F32](F32.md) · [F31](F31.md) · [F30](F30.md) · [F29](F29.md) · [F28](F28.md) · [F27](F27.md) · [F26](F26.md) · [F25](F25.md) · [F24](F24.md) · [Original F23 guide](https://github.com/mathinvent/bsd-lean-review/blob/F31/README.md)
