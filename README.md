# Birch and Swinnerton-Dyer research · F36

Andrew S. Rice · 23 December 2026

**Partial formal verification.** The current build checks 617 named statements, including 55 new in F36. The strict arithmetic lifting estimate, full BSD for the marked curve and the general leading-coefficient formula remain open in this project.

[Six-page supplement](BSD-F36-Validation.pdf) · [Step-by-step Lean coverage](F36-claims.md) · [Research and open questions](F36.md) · [Corrections and internal reviews](F36-review.md) · [F36 release](https://github.com/mathinvent/bsd-lean-review/releases/tag/F36)

## Reproduce the formal checks

Use Git, elan and Python 3 with a network connection for the pinned Lean and mathlib v4.37.1 dependencies. Repository access is required. Run these commands in a fresh directory.

```bash
set -e
git clone --branch F36 --single-branch https://github.com/mathinvent/bsd-lean-review.git
cd bsd-lean-review/F36
lake exe cache get
lake build +PaperAudit
lake env lean -j2 -DwarningAsError=true Combined.lean > fresh.log 2>&1
python3 -B check-report.py fresh.log
```

Compare [the 80 modules](F36/PaperAudit), [expected statements](F36/Combined.lean), [recorded Lean log](F36/total.log), [55 individual checks](F36/separate.jsonl) and [source hashes](F36/source-sha256.txt). The recorded run on Sprites reports 254 declarations with no axioms. All other reports reference only subsets of propext, Classical.choice and Quot.sound. The individual tests reuse types extracted from source. Review each statement against its mathematical use.

## What changed

* [Counting](F36/PaperAudit/Count36.lean) proves the projected density implication at 401/1201. It requires a sequence with sufficiently many lifts.
* [Harmonic estimates](F36/PaperAudit/Energy36.lean) establish the finite vector identities for a weighted lower bound of one third. An independent excess is still required. The trigonometric and limiting arguments are in the manuscript.
* Twelve exact finite checks extend the tested prime interval through 1279. On the F31 arithmetic criterion, 1283 is the next unexcluded prime. The paper also gives conditional field and Selmer-count arguments.

| Proof note | Cross-review |
|---|---|
| [Denominator weights](F36-local.md) | [Weighted and unweighted bounds](F36-check-local.md) |
| [Selmer classes and minimum valuation](F36-tame.md) | [Field and filtration checks](F36-check-tame.md) |
| [Absolute coefficient](F36-general.md) | [Twist average and mean square](F36-check-general.md) |

[Manuscript source](F36-manuscript.tex) · [Overleaf project with numerical replay](BSD-F36-Overleaf.zip) · [Release checksums](F36-SHA256SUMS.txt) · [All releases and checkpoints](https://github.com/mathinvent/bsd-lean-review/releases)

## Earlier guides

[F35](F35.md) · [F34](F34.md) · [F33](F33.md) · [F32](F32.md) · [F31](F31.md) · [F30](F30.md) · [F29](F29.md) · [F28](F28.md) · [F27](F27.md) · [F26](F26.md) · [F25](F25.md) · [F24](F24.md) · [Original F23 guide](https://github.com/mathinvent/bsd-lean-review/blob/F31/README.md)
