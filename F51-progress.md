# F51 stopping point

**Neither rank equality for every curve nor full BSD has been proved in this project.** F50 supplied a comparison of adjacent Selmer levels, a complex height sum and a coupled local test. Its last conditional prime bound was 4447. The F50 archive is preserved as a unit in the complete F51 checkpoint. The new proof starts at page 1 of main.tex. Historical cutoffs and step numbers in the appendices apply only to their own editions.

## What changed

* Steps 1–10 count pairs of rational points inside a height bound against a signed Mellin tail. The main term is a polynomial in log n divided by a Selmer quotient after removing its free part. Positive exponential weights retain the contribution of rare multiples. Every infinite torsion group with finite kernels forces upper rate one on the full sequence. A rate strictly between −1 and 1 forces rank equality, finiteness and positive sign. The rate is zero exactly for the full formula. No independent proof of that growth rate is given.
* Steps 11–15 use the ordinary kernel at the first level and its chosen local lifts to gain one digit on the first coordinate. The second coordinate requires a Frobenius correction. The local exclusion, including the representation by two fixed rational differentials, uses the listed CM, parity, descent, index and generation inputs. No unit was numerically evaluated. For a generator at a given prime, a nonzero first digit is equivalent to minimal Selmer dimension and a zero image from level two.
* Steps 16–19 locate the only possible zero of the divided completion in a disk reaching the expansion at s = 2. The reciprocal coefficients have an effective dominant term plus an exponentially decaying error. Their differences give a separate condition for exact order four. Even the coarse recurring sign holds through an enormous finite interval in every permitted central configuration. Agreement throughout the interval cannot decide exact vanishing.
* Step 20 computes the 16 consecutive primes from 4447 through 4567. Under the inherited arithmetic transfer and prior exclusions the least possible supported prime becomes 4583. A nontrivial finite group then has order at least 21,003,889. The numerical comparisons themselves are independent of the conclusion about support.

## Next proof obligations

1. Prove a bound for the positive sums from the point counts and Selmer conditions themselves. A first objective is a strict upper rate below one. This rules out every infinite group. A lower rate above −1 is needed to remove the positive divergent branch. To fix the scalar, prove subexponential growth and nondecay on the logarithmic scale, as in Step 10. Deducing such bounds by putting the desired leading term or a bounded group into Step 4 would be circular.
2. On the marked curve even an absolute rate below one half suffices for rank and a trivial group on the marked inputs. Separately, target a bound for the inverse Euler sums of Step 19 from multiplicativity and cancellation. The elementary absolute bounds do not prove the required recurrence. The marked equalities are still c₂ = 0 and, for a trivial group, c₄ = Λ.
3. Compute the Step 15 formula at a known split and inert prime, with independent unit evaluation and CRT choices. Prove a uniform exclusion at all remaining primes, or an independent lower bound for the F50 correlation. An observed zero in the two-digit test has no converse.
4. An independent formal proof would need the height, Mellin, Selmer, CM, zero-location and transfer arguments. The present Lean checks cover selected propositions only.

The source-level status table is records/claims.tsv. The four referee reports and dispositions are in referee/. No priority or literature-wide novelty claim is made.
