# Birch and Swinnerton-Dyer research through F46

Andrew S. Rice · Private review copy · 24 December 2026

**Full BSD remains open.** [Lean on Sprites](F46/) checked 1,591 selected statements, including 119 new ones. The [claim ledger](F46-claims.md) links each new statement to its source. The [review](F46-review.md) lists corrections and gaps. The main geometric, arithmetic and analytic comparisons still have only partial formal coverage.

## What changed

For a fixed elliptic curve over the rationals, Step 30 reduces the conjecture to two simultaneous inequalities at arbitrarily large factorial levels. The test uses a weighted rational point count, a finite Selmer quotient and one off-center sample. The new argument removes any prescribed frequency of success by dividing the quotient by whole powers of the level. The two inequalities remain to be proved on an unbounded sequence.

For $y^2=x^3-7585x$, conditional on the marked inputs, strict interpolation brackets now reach even index 500. The real enclosure is sharper than 10 to the power −1880. The independent prime calculations now reach 3319. The next prime is 3323. These finite results do not prove exact equality or uniform support exclusion.

## Read and reproduce

- [Six-page supplement](BSD-F46-Validation.pdf) · [TeX](F46-manuscript.tex) · [Source archive with notes and scripts](BSD-F46-Overleaf.zip)
- [General proof, precision estimates and next targets](F46.md) · [Claim ledger](F46-claims.md) · [Review](F46-review.md)
- [Two-prime trace](F46-anchor.md) and [lattice and second moment review](F46-check-anchor.md)
- [Point counts and signed averages](F46-tensors.md) and [point count and support checks](F46-check-tensors.md)
- [Three marked tests](F46-general.md) and [strict interpolation argument](F46-check-general.md)
- [Build instructions](F46/README.md) · [Combined type checks](F46-Combined.lean) · [Axiom reports](F46-Combined.log)
- [F46 release and cumulative checkpoint](https://github.com/mathinvent/bsd-lean-review/releases/tag/F46) · [Checksums](F46-SHA256SUMS.txt) · [F45 baseline](https://github.com/mathinvent/bsd-lean-review/tree/f05708159ce860b2b02fe7cf357698f280d570dd)

Paths in the research notes refer to the unpacked archive. The cumulative checkpoint retains the F45 archive. The F46 directory can be built with the pinned dependencies without editing any earlier directory.
