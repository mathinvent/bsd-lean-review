# Birch and Swinnerton-Dyer research · F41

Andrew S. Rice · 23 December 2026

**Partial formal verification.** The current build checks 1087 named statements, including 99 new in F41. The strict lower bound for the prime average in F40 Step 20, full BSD for the marked curve and the general leading-coefficient formula remain open in this project.

[Six-page supplement](BSD-F41-Validation.pdf) · [Step-by-step Lean coverage](F41-claims.md) · [Research and open questions](F41.md) · [Corrections and internal reviews](F41-review.md) · [F41 release](https://github.com/mathinvent/bsd-lean-review/releases/tag/F41)

## Reproduce the formal checks

Use Git, elan and Python 3 with a network connection for the pinned Lean and mathlib v4.37.1 dependencies. Repository access is required. Run these commands in a fresh directory.

```bash
set -e
git clone --branch F41 --single-branch https://github.com/mathinvent/bsd-lean-review.git
cd bsd-lean-review/F41
lake exe cache get
lake build +PaperAudit
lake env lean -j2 -DwarningAsError=true Combined.lean > fresh.log 2>&1
python3 -B check-report.py fresh.log
```

Compare [the 139 modules](F41/PaperAudit), [expected statements](F41/Combined.lean), [recorded Lean log](F41/total.log), [99 individual checks](F41/separate.jsonl) and [source hashes](F41/source-sha256.txt). The recorded run on Sprites reports 502 declarations with no axioms. All other reports reference only subsets of propext, Classical.choice and Quot.sound. The individual tests reuse types extracted from source. Review each statement against its mathematical use.

## What changed

* [Steps 1–5 and 20](F41/PaperAudit/Threshold41.lean) give an equivalence on the stated transfer and gap hypotheses. A lower limit above 4.8 × 10⁻¹⁴ would suffice for the requested upper limit above 0.30. Both remain open. See also [drift estimates](F41/PaperAudit/Drift41.lean).
* Steps 6–18 reduce the remaining support question to first-order local tests and give a sampling law for unknown even dimension. [Unit calculations](F41/PaperAudit/Unit41.lean) and [sampling calculations](F41/PaperAudit/Sampling41.lean) cover parts of the argument. The high probability concerns accurate classification of an unknown answer.
* Step 19 adds 24 finite rows through 2141. The next untreated prime is 2143. The [claim ledger](F41-claims.md) identifies all 48 new finite Lean checks and their scope.
* Steps 21–29 use one specified signed orbit and a separate real recurrence for arbitrary curves. See [orbit checks](F41/PaperAudit/Orbit41.lean) and [limit checks](F41/PaperAudit/Series41.lean). The equality to one remains unproved.

| Proof note | Cross-review |
|---|---|
| [Drift and general curves](F41-general.md) | [Euler input and computational cost](F41-check-general.md) |
| [Local elliptic-unit test](F41-tame.md) | [Paired determinants and dimension](F41-check-units.md) |
| [Wild orbit and recovery](F41-local.md) | [Rigidity under a size condition](F41-check-orbit.md) |

[Sampling proof and transition to the original average](F41.md#common-auxiliary-primes-the-dimension-and-the-lower-bound)

[Manuscript source](F41-manuscript.tex) · [Research archive with numerical replay](BSD-F41-Overleaf.zip) · [Checksums](F41-SHA256SUMS.txt) · [Release history](https://github.com/mathinvent/bsd-lean-review/releases)

## Earlier guides

[F40](F40.md) · [F39](F39.md) · [F38](F38.md) · [F37](F37.md) · [F36](F36.md) · [F35](F35.md) · [F34](F34.md) · [F33](F33.md) · [F32](F32.md) · [F31](F31.md) · [F30](F30.md) · [F29](F29.md) · [F28](F28.md) · [F27](F27.md) · [F26](F26.md) · [F25](F25.md) · [F24](F24.md) · [Original F23 guide](https://github.com/mathinvent/bsd-lean-review/blob/F31/README.md)
