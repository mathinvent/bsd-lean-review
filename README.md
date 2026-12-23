# Birch and Swinnerton-Dyer research · F38

Andrew S. Rice · 23 December 2026

**Partial formal verification.** The current build checks 786 named statements, including 90 new in F38. The uncentered arithmetic limit in F37 Step 28, full BSD for the marked curve and the general leading-coefficient formula remain open in this project.

[Six-page supplement](BSD-F38-Validation.pdf) · [Step-by-step Lean coverage](F38-claims.md) · [Research and open questions](F38.md) · [Corrections and internal reviews](F38-review.md) · [F38 release](https://github.com/mathinvent/bsd-lean-review/releases/tag/F38)

## Reproduce the formal checks

Use Git, elan and Python 3 with a network connection for the pinned Lean and mathlib v4.37.1 dependencies. Repository access is required. Run these commands in a fresh directory.

```bash
set -e
git clone --branch F38 --single-branch https://github.com/mathinvent/bsd-lean-review.git
cd bsd-lean-review/F38
lake exe cache get
lake build +PaperAudit
lake env lean -j2 -DwarningAsError=true Combined.lean > fresh.log 2>&1
python3 -B check-report.py fresh.log
```

Compare [the 103 modules](F38/PaperAudit), [expected statements](F38/Combined.lean), [recorded Lean log](F38/total.log), [90 individual checks](F38/separate.jsonl) and [source hashes](F38/source-sha256.txt). The recorded run on Sprites reports 346 declarations with no axioms. All other reports reference only subsets of propext, Classical.choice and Quot.sound. The individual tests reuse types extracted from source. Review each statement against its mathematical use.

## What changed

* Steps 1–15 of the [supplement](BSD-F38-Validation.pdf) prove a lower bound for the original average, compute a scaled limit superior and reduce the target to a sparse test. The recurrence and convergence required by the test are open. [Mass38](F38/PaperAudit/Mass38.lean) and [Jump38](F38/PaperAudit/Jump38.lean) check abstract parts of the argument.
* [Precision38](F38/PaperAudit/Precision38.lean) and [Window38](F38/PaperAudit/Window38.lean) check the new residual inequalities and finite lifting window. The [error analysis](F38-check-precision.md) uses modularity, curve and numerical inputs outside Lean. The small interval does not certify equality.
* The 24 new rows extend the inherited exclusion test through 1597, leaving 1601 untreated. The [field tests](F38/PaperAudit/Fields38.lean) include two finite pencils. The arithmetic interpretation and the required uniform bound are separate.
* A modified statistic treats general rational elliptic curves. [Levels38](F38/PaperAudit/Levels38.lean) constructs the factorial levels and [Recover38](F38/PaperAudit/Recover38.lean) proves recovery given explicit asymptotic alternatives and a subsequence. Neither the analytic identification nor hits on the subsequence are Lean results.

| Proof note | Cross-review |
|---|---|
| [Heights and residue choices](F38-local.md) | [Local and field checks](F38-check-fields.md) |
| [Cyclic and square extensions](F38-tame.md) | [Height and Mellin error analysis](F38-check-precision.md) |
| [Original average and generalization](F38-general.md) | [Direct alternative and proof review](F38-check-general.md) |

[Manuscript source](F38-manuscript.tex) · [Research archive with numerical replay](BSD-F38-Overleaf.zip) · [Checksums](F38-SHA256SUMS.txt) · [Release history](https://github.com/mathinvent/bsd-lean-review/releases)

## Earlier guides

[F37](F37.md) · [F36](F36.md) · [F35](F35.md) · [F34](F34.md) · [F33](F33.md) · [F32](F32.md) · [F31](F31.md) · [F30](F30.md) · [F29](F29.md) · [F28](F28.md) · [F27](F27.md) · [F26](F26.md) · [F25](F25.md) · [F24](F24.md) · [Original F23 guide](https://github.com/mathinvent/bsd-lean-review/blob/F31/README.md)
