# F52 | Formal scope

Sprite bsd-f27-lean-check, separate directory ~/bsd-f52/F52/formal, Lean 4.37.1. The build reused downloaded dependency packages with the included Lake manifest. For replay in a writable copy with the matching toolchain and packages, run `sha256sum -c sources.sha256` before rebuilding. Use `lake exe cache get` when the mathlib cache is absent, then `bash run.sh`. The script regenerates the digest list and outputs. Inspect the exit status and new logs. F52's project is separate from the external Lean 4.34.1 exports.

**Result.** Combined.lean and 31 individual type checks passed. The latter import one solution module per check, type-check a separate expected proposition and assignment of the named declaration to that proposition, and query its axioms. This checks the written types. It does not determine whether our definitions model BSD correctly. The 15 general claims use at most propext, Classical.choice and Quot.sound. The 16 concrete statements report no axioms.

| Source | Checked | Missing arithmetic |
|---|---|---|
| Growth | Dyadic cardinality, one weight, mean bound and a real limit for each natural power assuming a positive numerator floor and bounded positive denominators | Construction of the numerator and verification of those hypotheses for all curves |
| Calibration | Bounded log error implies a real rate, zero rate criterion, and four supporting algebraic comparisons | Producing the log error from elliptic data |
| Implications | For every sequence tending to infinity, the zero limit is equivalent to W = M given the log error and M positive. Also four algebraic parts of the interval arguments | No derivation of the limiting equality itself |
| RowsA52 and RowsB52 | Two theorems per row for the supplied arrays, determinants and congruences | Computing the inputs from modular symbols and the implication for Selmer groups |

The two unsuccessful elaborations in the initial Growth build were fixed. Growth1.log documents the first build. Growth2.log and build52.log document the corrected one. separate.jsonl has one entry per theorem. total.log contains the combined axiom report. The source and expected types are supplied to permit direct inspection, including all hypotheses. The numerical and analytical derivations in the text outside these statements are not Lean theorems here.
