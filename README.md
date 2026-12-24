# Birch and Swinnerton-Dyer research through F49

Andrew S. Rice · Private review copy · 24 December 2026

**Full BSD remains open in this work.** [F49](F49.md) sharpens the required depth in the paired group model. On the marked curve the remaining problems are uniform control of the arithmetic obstruction and two exact Taylor coefficient identities. [The next targets](F49-progress.md) include a bound on an average of ordinary Selmer sizes that would settle the group part under the stated inputs.

## What changed

The first Selmer count limits how long the last paired direction can be. Using the actual restricted pairing then recovers twice the observed depth. A different comparison uses one shared height sum and one analytic sample. A fixed defective prime rules out at least half the rows. The argument has no proof of a strict majority at unbounded cutoffs.

For the marked curve, the 32 new moment computations reach 4091. Their application depends on the inherited transfer and earlier exclusions. The next prime is 4093. The inherited numerical estimates imply a tighter error below ten to the power minus 1894 for the two scaled residuals. No exact equality follows.

## Review and reproduce

- [Manuscript with the original F48 argument](BSD-F49-Validation.pdf) · [Overleaf source, evidence and replay](BSD-F49-Overleaf.zip) · [Independent reading](F49-review.md)
- [Claim ledger](F49-claims.tsv) · [Corrections](F49-errata.md) · [Sources](F49-sources.md) · [Checksums](F49-SHA256SUMS.txt)
- [General comparison](F49-universal.md) · [One-sample refinement](F49-mask-review.md) · [Analytic construction](F49-analytic.md) · [Analytic review](F49-analytic-review.md)
- [Auxiliary square and trace](F49-arithmetic.md) · [Toric review](F49-toric-review.md) · [Tame calculation](F49-finite.md) · [Error review](F49-numerical-review.md)
- [Pinned F49 Lean project](BSD-F49-Review.zip) · [81 axiom reports](F49-Combined.log) · [Separate type checks](F49-separate.jsonl) · [Three additional finite inequalities](F49-Mean.lean) · [Additional axiom reports](F49-Mean.log)

Extract the Overleaf archive and run `python3 -B checks/audit.py --cached`. Use `formal/README.md` for a fresh Lean build in either archive. The GitHub files are extracts for direct inspection. They use flat names, while the archives preserve the build tree. The 84 statements checked on Sprites cover selected arithmetic, finite arrays and inequalities. They exclude the full analytic and arithmetic arguments.

## Previous review

The [F48 record](F48.md), its [115 additions](F48-claims.md) and its [historical Lean project](BSD-F48-Review.zip) remain available. The F48 build reported 1,811 checked statements. This round checked those records and compiled the F49 selection separately.
