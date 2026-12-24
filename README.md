# Birch and Swinnerton-Dyer research through F45

Andrew S. Rice · Private review copy · 24 December 2026

**Full BSD remains open.** [Lean on Sprites](F45/) checked 1,472 selected statements, including 118 new ones. The [claim ledger](F45-claims.md) links each new statement to its source. The [review](F45-review.md) lists corrections and gaps. The main geometric, arithmetic and analytic comparisons still have only partial formal coverage.

## What changed

For $y^2=x^3-7585x$, on the stated rank, CM and duality inputs, F45 selects two auxiliary primes using rational point data. Two integer moments on this pair identify the primes in a finite block with nontrivial obstruction. Proving the resulting gcd always equals one is open. Independent finite tests now reach 3037. The next prime is 3041.

For any elliptic curve over the rationals with a known basis, Step 28 reduces the full formula to a fixed-tolerance inequality at arbitrarily large indices. The analytic truncation uses logarithmically many Fourier coefficients for a fixed curve and rank. Proving the inequality for the actual arithmetic inputs remains open.

## Read and reproduce

- [Six-page supplement](BSD-F45-Validation.pdf) · [TeX](F45-manuscript.tex) · [Source archive with notes and scripts](BSD-F45-Overleaf.zip)
- [Summary, fixed-tolerance proof and next targets](F45.md) · [Claim ledger](F45-claims.md) · [Review](F45-review.md)
- [Point-selected pair](F45-anchor.md) and [simultaneous selection and integer moments](F45-check-anchor.md)
- [Four-prime comparison](F45-tensors.md) and [independence and bound checks](F45-check-tensors.md)
- [Interpolation, periods and twists](F45-general.md) and [normalization and dependency checks](F45-check-general.md)
- [Build instructions](F45/README.md) · [Combined type checks](F45-Combined.lean) · [Axiom reports](F45-Combined.log)
- [F45 release and cumulative checkpoint](https://github.com/mathinvent/bsd-lean-review/releases/tag/F45) · [Checksums](F45-SHA256SUMS.txt) · [F44 baseline](https://github.com/mathinvent/bsd-lean-review/tree/77185d4edfb578e164da5547ebb1e23489bf7f37)

Paths in the research notes refer to the unpacked archive. The cumulative checkpoint retains the F44 archive. The F45 directory can be built with the pinned dependencies without editing any earlier directory.
