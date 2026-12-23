# Birch and Swinnerton-Dyer research · F34

Andrew S. Rice · 23 December 2026

**Partial formalization. Full BSD remains unproved in this work.** The cumulative project checks 510 named statements, including 42 added in F34. The complete F34 paper is not a Lean theorem. The arithmetic interpretation of the data, the external theorems and the analytic estimates require independent review.

[Read the paper](BSD-F34-Validation.pdf) · [Inspect the 30 claims](F34-claims.md) · [Browse the Lean proofs](F34/PaperAudit) · [Download F34](https://github.com/mathinvent/bsd-lean-review/releases/tag/F34)

## Reproduce the Lean verification

Start from a clean checkout using Git, elan, Python 3.10 or later and a Linux or WSL shell. The first build downloads Lean and Mathlib. Repository access is required. No Sprites account is needed.

~~~sh
set -e
git clone --branch F34 --single-branch https://github.com/mathinvent/bsd-lean-review.git
cd bsd-lean-review/F34
lake exe cache get
lake build +PaperAudit
lake env lean -j2 -DwarningAsError=true Combined.lean > fresh.log 2>&1
python3 -B check-report.py fresh.log
~~~

A successful Lean run is essential. The comparison script checks source hashes, names and axiom sets. Comparing stored logs alone does not check proofs. Of the 510 reports, 205 use no axioms. The others report only standard Lean foundations. The expected types were extracted from the statements. Verify independently whether each type captures the mathematics claimed.

## Review the argument

| Topic | Derivation | Independent internal check |
| --- | --- | --- |
| Positive twist law | [Twist calculation](F34-general.md) | [Smoothed estimate and acceleration](F34-check-general.md) |
| Heights and the inert scalar | [Regulator approximation](F34-local.md) | [Addition chain and interpolation](F34-check-local.md) |
| One auxiliary prime and the support question | [Obstruction matrix](F34-tame.md) · [Old places](F34-oldplaces.md) | [Local and global arguments](F34-check-tame.md) |

Read the [correction record](F34-review.md), [formal scope](F34.md), [42 separate checks](F34/separate.jsonl) and [cumulative log](F34/total.log). The [Overleaf archive](BSD-F34-Overleaf.zip) includes scripts, raw numerical inputs, the expected Lean types and the proof notes. The release adds the checkpoint and [checksums](F34-SHA256SUMS.txt).

**The unresolved bound is F33 Step 30.** F34 Step 4 establishes an equivalence given the real limit and the gap in the support product. Steps 28 and 29 reduce the problem to constructing integer lifts subject to strict bounds. The [Lean proof](F34/PaperAudit/Stability34.lean) checks the product criterion with explicit assumptions. Existence of the lifts remains open. The first unexcluded prime under the inherited finite criteria is 1097. The twelve new moment rows and determinant identities are checked on supplied inputs.

## Earlier work

[F33](F33.md) · [F32](F32.md) · [F31](F31.md) · [F30](F30.md) · [F29](F29.md) · [F28](F28.md) · [F27](F27.md) · [F26](F26.md) · [F25](F25.md) · [F24](F24.md) · [Original F23 guide](https://github.com/mathinvent/bsd-lean-review/blob/F31/README.md) · [All releases](https://github.com/mathinvent/bsd-lean-review/releases)

The versioned F34 project contains the F23–F34 checks. The older unversioned root files are historical copies. Earlier research records are separate from the 510 declarations.
