# Birch and Swinnerton-Dyer research · F37

Andrew S. Rice · 23 December 2026

**Partial formal verification.** The current build checks 696 named statements, including 79 new in F37. The unbounded arithmetic lifting estimate, full BSD for the marked curve and the general leading-coefficient formula remain open in this project.

[Six-page supplement](BSD-F37-Validation.pdf) · [Step-by-step Lean coverage](F37-claims.md) · [Research and open questions](F37.md) · [Corrections and internal reviews](F37-review.md) · [F37 release](https://github.com/mathinvent/bsd-lean-review/releases/tag/F37)

## Reproduce the formal checks

Use Git, elan and Python 3 with a network connection for the pinned Lean and mathlib v4.37.1 dependencies. Repository access is required. Run these commands in a fresh directory.

```bash
set -e
git clone --branch F37 --single-branch https://github.com/mathinvent/bsd-lean-review.git
cd bsd-lean-review/F37
lake exe cache get
lake build +PaperAudit
lake env lean -j2 -DwarningAsError=true Combined.lean > fresh.log 2>&1
python3 -B check-report.py fresh.log
```

Compare [the 90 modules](F37/PaperAudit), [expected statements](F37/Combined.lean), [recorded Lean log](F37/total.log), [79 individual checks](F37/separate.jsonl) and [source hashes](F37/source-sha256.txt). The recorded run on Sprites reports 294 declarations with no axioms. All other reports reference only subsets of propext, Classical.choice and Quot.sound. The individual tests reuse types extracted from source. Review each statement against its mathematical use.

## What changed

* The [finite law](F37/PaperAudit/Law37.lean) proves the strict inequality for the central residue on the specified window through 7.6727648041259 times 10^1687. The [inverse bound](F37/PaperAudit/Limit37.lean) explains the obstruction to extending that argument indefinitely.
* Twenty more finite directions have nonzero fourth moments. Applying the earlier arithmetic criterion leaves 1439 first unexcluded. There is no uniform exclusion here.
* The [analytic review](F37-review.md) details a signed integral estimate, positivity of all even coefficients from degree four and an absolute Selmer count average on the marked curve. Step 28 states a criterion. Its uncentered limit is unproved. [Bridge37](F37/PaperAudit/Bridge37.lean) checks selected scalars, the bin sums and the subsequence implication. The analytic continuation and Selmer identifications are paper arguments.

| Proof note | Cross-review |
|---|---|
| [Abscissa heights](F37-local.md) | [Logarithm deformation and finite range](F37-check-local.md) |
| [Two cyclic directions](F37-tame.md) | [Restriction, norm and upper bound](F37-check-tame.md) |
| [Sparse counts and generalization](F37-general.md) | [First version of the positive average](F37-check-general.md) |

[Manuscript source](F37-manuscript.tex) · [Research archive with numerical replay](BSD-F37-Overleaf.zip) · [Checksums](F37-SHA256SUMS.txt) · [Release history](https://github.com/mathinvent/bsd-lean-review/releases)

## Earlier guides

[F36](F36.md) · [F35](F35.md) · [F34](F34.md) · [F33](F33.md) · [F32](F32.md) · [F31](F31.md) · [F30](F30.md) · [F29](F29.md) · [F28](F28.md) · [F27](F27.md) · [F26](F26.md) · [F25](F25.md) · [F24](F24.md) · [Original F23 guide](https://github.com/mathinvent/bsd-lean-review/blob/F31/README.md)
