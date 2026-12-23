# Birch and Swinnerton-Dyer research · F35

Andrew S. Rice · 23 December 2026

**Partial formalization. Full BSD remains unproved in this work.** The cumulative project checks 562 named statements, including 52 added in F35. The complete F35 paper is not a Lean theorem. The arithmetic interpretation of the data, the external theorems and the analytic estimates require independent review.

[Read the paper](BSD-F35-Validation.pdf) · [Inspect the 30 claims](F35-claims.md) · [Browse the Lean proofs](F35/PaperAudit) · [Download F35](https://github.com/mathinvent/bsd-lean-review/releases/tag/F35)

## Reproduce the Lean verification

Start from a clean checkout using Git, elan, Python 3.10 or later and a Linux or WSL shell. The first build downloads Lean and Mathlib. Repository access is required. No Sprites account is needed.

~~~sh
set -e
git clone --branch F35 --single-branch https://github.com/mathinvent/bsd-lean-review.git
cd bsd-lean-review/F35
lake exe cache get
lake build +PaperAudit
lake env lean -j2 -DwarningAsError=true Combined.lean > fresh.log 2>&1
python3 -B check-report.py fresh.log
~~~

A successful Lean run is essential. The comparison script checks source hashes, names and axiom sets. Comparing stored logs alone does not check proofs. Of the 562 reports, 230 use no axioms. The others report only standard Lean foundations. The expected types were extracted from the statements. Verify independently whether each type captures the mathematics claimed.

## Review the argument

| Topic | Derivation | Independent internal check |
| --- | --- | --- |
| Projecting the residue to detect support | [Polynomial and height](F35-local.md) | [Rounding obstruction](F35-check-local.md) |
| Ramified comparison | [Norm and cochain calculation](F35-tame.md) | [Mixed moments and endpoints](F35-check-tame.md) |
| Higher rank and absolute normalization | [Relative tower formula](F35-general.md) | [Dyadic growth and limitations](F35-check-general.md) |

Read the [correction record](F35-review.md), [formal scope](F35.md), [52 separate checks](F35/separate.jsonl) and [cumulative log](F35/total.log). The [Overleaf archive](BSD-F35-Overleaf.zip) includes scripts, raw numerical inputs, the expected Lean types and the proof notes. The release adds the checkpoint and [checksums](F35-SHA256SUMS.txt).

**F34 Step 29 is still open at unbounded scales.** The [finite-set proof](F35/PaperAudit/Dense35.lean) shows how to recover an exact residue and control the real error from a success rate above 11/20. The paper gives a sharper sufficient threshold of 401/1201 for the marked inputs. Its circle counting argument remains informal. No independent estimate establishes either rate for unbounded moduli and growing blocks.

Steps 11–15 extend the finite calculation to 24 primes from 1021 through 1187 and give strict lifts on that prefix under the stated premises. The first unexcluded prime is 1193 on the earlier criteria. The [integer tests](F35/PaperAudit/Lift35.lean) and [grid bounds](F35/PaperAudit/Grid35.lean) have explicit hypotheses. The main remaining risk of circularity is assuming the target equality or trivial support to supply the successful lifts.

## Earlier work

[F34](F34.md) · [F33](F33.md) · [F32](F32.md) · [F31](F31.md) · [F30](F30.md) · [F29](F29.md) · [F28](F28.md) · [F27](F27.md) · [F26](F26.md) · [F25](F25.md) · [F24](F24.md) · [Original F23 guide](https://github.com/mathinvent/bsd-lean-review/blob/F31/README.md) · [All releases](https://github.com/mathinvent/bsd-lean-review/releases)

The versioned F35 project contains the F23–F35 checks. The older unversioned root files are historical copies. Earlier research records are separate from the 562 declarations.
