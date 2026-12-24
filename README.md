# Birch and Swinnerton-Dyer research through F44

Andrew S. Rice · Private review copy · 24 December 2026

**Full BSD remains open in this project.** The [Lean project](F44/) checks 1,354 selected statements. The main arithmetic and analytic arguments have only partial formal coverage. Read the [claim ledger](F44-claims.md) alongside the [corrections and review](F44-review.md).

## What changed

For the marked curve $y^2=x^3-7585x$, on the specified CM, local and rank inputs, the F44 paper argument shows that two inert auxiliary primes suffice to realize the actual Selmer dimension as a minimum. Odd lists force central vanishing. This withdraws the F43 search at lengths one and three. The dimension could still exceed four.

The separate finite checks now reach prime 2711. The next prime is 2713. The remaining problems include independent nonvanishing at every remaining prime and the exact leading-coefficient comparison. The interpolation bound for general rational curves is a criterion with an open growth hypothesis.

## Read and reproduce

- [Six-page supplement](BSD-F44-Validation.pdf) · [TeX](F44-manuscript.tex) · [Source archive with proof notes and scripts](BSD-F44-Overleaf.zip)
- [Summary, conventions, probability law and next targets](F44.md) · [Ledger](F44-claims.md) · [Review](F44-review.md)
- [Two-prime argument](F44-tame.md) and [sign, lifts and distribution review](F44-check-tame.md)
- [Mixed orders](F44-local.md) and [projective incidence review](F44-check-local.md)
- [Interpolation and twists](F44-general.md) and [normalization and dependence review](F44-check-general.md)
- [Build instructions](F44/README.md) · [Combined type checks](F44-Combined.lean) · [Axiom reports](F44-Combined.log)
- [F44 release and cumulative checkpoint](https://github.com/mathinvent/bsd-lean-review/releases/tag/F44) · [Checksums](F44-SHA256SUMS.txt) · [F43 baseline](https://github.com/mathinvent/bsd-lean-review/tree/0dad3eae2f8142cf79c122e2353cb544ba069bed)

Paths in the research notes refer to the unpacked archive. The cumulative checkpoint retains the F43 archive. The F44 folder is independently buildable with the pinned dependencies. No earlier folder needs to be edited.
