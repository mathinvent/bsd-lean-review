# Birch and Swinnerton-Dyer research · F39

Andrew S. Rice · 23 December 2026

**Partial formal verification.** The current build checks 884 named statements, including 98 new in F39. The uncentered sum bound in F39 Step 14, full BSD for the marked curve and the general leading-coefficient formula remain open in this project.

[Six-page supplement](BSD-F39-Validation.pdf) · [Step-by-step Lean coverage](F39-claims.md) · [Research and open questions](F39.md) · [Corrections and internal reviews](F39-review.md) · [F39 release](https://github.com/mathinvent/bsd-lean-review/releases/tag/F39)

## Reproduce the formal checks

Use Git, elan and Python 3 with a network connection for the pinned Lean and mathlib v4.37.1 dependencies. Repository access is required. Run these commands in a fresh directory.

```bash
set -e
git clone --branch F39 --single-branch https://github.com/mathinvent/bsd-lean-review.git
cd bsd-lean-review/F39
lake exe cache get
lake build +PaperAudit
lake env lean -j2 -DwarningAsError=true Combined.lean > fresh.log 2>&1
python3 -B check-report.py fresh.log
```

Compare [the 115 modules](F39/PaperAudit), [expected statements](F39/Combined.lean), [recorded Lean log](F39/total.log), [98 individual checks](F39/separate.jsonl) and [source hashes](F39/source-sha256.txt). The recorded run on Sprites reports 395 declarations with no axioms. All other reports reference only subsets of propext, Classical.choice and Quot.sound. The individual tests reuse types extracted from source. Review each statement against its mathematical use.

## What changed

* Steps 1–15 of the [supplement](BSD-F39-Validation.pdf) estimate the first correction to the original marked average and give a sparse criterion using any set with divergent reciprocal sum. The uncentered criterion is open. See [proof of the power saving and summability](F39.md) and [conditional limit checks](F39/PaperAudit/Limits39.lean).
* Steps 16–21 and 28 give [a stopping rule](F39/PaperAudit/Stop39.lean) for a fixed prime and a [mean error bound](F39.md) under the field and reciprocity assumptions. A uniform upper bound below six on the base dimension remains open.
* Steps 22–25 treat a new relative summand at conductor 31. [Polynomial calculations](F39/PaperAudit/Orbit39.lean) are formalized. Arithmetic identifications require auxiliary CM and equivariant comparisons. The absolute coefficient remains unknown.
* The 24 new rows extend the inherited finite exclusion criterion through 1777. The first untreated prime is 1783. The general block test in Step 29 requires additional hypotheses and unproved observations.

| Proof note | Cross-review |
|---|---|
| [Real mean and original count](F39-general.md) | [Slope and sparse estimates](F39-check-slope.md) |
| [Norm and pairing bounds](F39-tame.md) | [Local and field checks](F39-check-fields.md) |
| [Conductor 31](F39-local.md) | [Independent analytic calculation and generalization](F39-check-general.md) |

[Manuscript source](F39-manuscript.tex) · [Research archive with numerical replay](BSD-F39-Overleaf.zip) · [Checksums](F39-SHA256SUMS.txt) · [Release history](https://github.com/mathinvent/bsd-lean-review/releases)

## Earlier guides

[F38](F38.md) · [F37](F37.md) · [F36](F36.md) · [F35](F35.md) · [F34](F34.md) · [F33](F33.md) · [F32](F32.md) · [F31](F31.md) · [F30](F30.md) · [F29](F29.md) · [F28](F28.md) · [F27](F27.md) · [F26](F26.md) · [F25](F25.md) · [F24](F24.md) · [Original F23 guide](https://github.com/mathinvent/bsd-lean-review/blob/F31/README.md)
