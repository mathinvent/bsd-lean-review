# F31 referee assessment

**Partial mathematical result.** This round does not prove full BSD, even for y² = x³ − 7585x. Its strongest finite consequence is exclusion of primary components at all primes through 1009 under the cited mathematical inputs, including the earlier exclusions. The combined file is a formal audit of selected statements.

The six review reports have 14 checks each, covering the cumulative manuscript and its additions. The graph audit includes 30 numbered steps and tests 41 deliberate dependency errors. No cycle was found in the declared F31 derivations. Its checks concern the recorded dependencies. They cannot certify completeness of those dependencies or rule out mistakes in the older manuscripts and outside literature. Source review, computer-assisted data and kernel statements must be evaluated separately.

## Repairs and limitations

- Step 2 now uses the same translation to remove every denominator prime in question. The trace comparison does not presume surjectivity at q.
- The simultaneous control proof distinguishes source and target nonvanishing, and handles the two inert parities separately. The criterion applies to the indicated integral lattice.
- The auxiliary split condition uses a squared factor in the input to the Jacobi lemma. The general rank-one denominator argument needs Gross–Zagier–Kolyvagin in addition to the CM material.
- The generator was explicitly changed from 1+p to 1−p. Ordinary heights use the unit line of crystalline pullback. The normalized Frobenius eigenvalue must be distinguished from that of the pullback. All 64 finite residues are unchanged.
- The strict test requires explicit handling of t=2 and of ties at a finite rotation. Step 29 now gives the details. Its positivity is still open in the required generality.
- The four standalone programs check raw-input transforms, local point counts and projective height computations. No analytic tail theorem or elliptic identification was formalized thereby.
- The 400 aggregate and individual checks passed on Sprites. The initial audit wrapper rejected the pair propext and Classical.choice because it did not list that subset. The verifier now accepts that exact standard pair. The earlier diagnostic remains in driver.log, and check.log records both corrected checks. No Lean theorem changed because of that error.

## Independent follow-up

The first missing formal link for (1) is the passage from the modular integral to the exact arithmetic grid, followed by the rank-zero CM, trace and duality theorems. For (13) the stored finite identity is reproducible independently of the interpretation in (14)–(15). For (16) the local-to-real comparison, rationality and simultaneous size and divisibility assumptions are unproved. A claim that the whole paper has been verified, or that F31 proves full BSD, would exceed this record.
