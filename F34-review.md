# F34 · Review and corrections

These are six internal reviews of successive drafts, informed by specialist challenges. They do not constitute external peer review. The [released paper](BSD-F34-Validation.pdf) includes subsequent corrections. The SHA-256 values below identify draft stages in the checkpoint.

## Corrections and scope

- F33 left analytic order four as an internal gap. The December external rank result can supply this input. Its own project was not rebuilt here. The October coefficient theorem applies under low corank and does not settle this marked example.
- The scalar in the finite formula of Section IV is C. The real expression tends to W, numerically close to one on the order-four branch. The twelve raw ratios are 4. The release adds the explicit rational factor 1 minus 3 divided by 4q to make the finite comparison use C divided by four. Its freedom is itself a warning against inferring rationality.
- Use denominators prime to the selected primes for the finite maps. The unrestricted rational symmetric space has no residue evaluation of this form.
- The original split argument of the tame note needs its old-place conditions. The further flat argument is a proposed removal for tame directions. The multiplication computation starts at doubled points to avoid discarding bad-prime factors. A finite regular row alone would not validate the flat argument.
- The sigma construction cites the formula of Guillera and Zudilin jointly. The trimmed low-corank wording includes the classical analytic-rank-zero result.
- Strict inequalities in the lift criteria matter. The lcm version needs local units. The product version checked in Lean instead takes divisibility of each cleared cross product as a premise. The upper bound on the auxiliary prime does not bound primary support.
- Draft 30 had 506 checked declarations. The release has 510 after four more statements on normalization, common divisibility, stabilization and passage to the limit. The final PDF also improves pagination and clarifies the seed step. No full-paper verification is claimed.


## Review after 5

Draft SHA-256 `39e111987324dd83fc01e71a35c1523c9c7bece9972348a7690cf1e314c06469`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** Focus on F33 Step 30 for the marked curve.
2. **Logic** No support implication from precision alone.
3. **Conventions** Full abscissa height and full real period fix the 96.
4. **Dependencies** F18 F30 F33 and the three external inputs are distinguished.
5. **Derivation** The inequality reverses by contradiction from 1001 below 1097.
6. **Boundary** Positive eventual denominator is needed for division.
7. **Limits** A cofinal subsequence is enough for a persistent jump.
8. **Reconstruction** Use the support product even before identifying the gcd.
9. **Consequences** Torsion alone suffices to infer triviality after excluding all primes.
10. **Challenge** An arbitrarily large first support prime defeats bounded sampling.
11. **Computation** The gap invokes the finite check in the next section.
12. **Formal scope** The Lean theorem takes a limit and gap as arguments.
13. **Repair** Separated analytic rank from base coefficient and from (T).
14. **Release** Leave Step 30 and rationality open.

Compiled snapshot text has 568 words by whitespace. Final visual review controls the rendered release.

## Review after 10

Draft SHA-256 `1a939274b976202fcc8415296d9e297f988a6cc634b78d0fe9b055db8ce3db70`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** Twelve prime exclusions are independent of the proposed scalar formula.
2. **Logic** Nonzero moments are sufficient in the F31 direction.
3. **Conventions** Half polarization on the four F18 generators.
4. **Dependencies** Apply F32 grid analysis at each actual auxiliary prime.
5. **Derivation** Checked fourth power and binomial conversion including 24.
6. **Boundary** Multiplication begins at the double to eliminate bad factors.
7. **Limits** An enlarged finite interval has no uniform implication.
8. **Reconstruction** Uniform generator choice checked by exponentiation.
9. **Consequences** The lower group order bound also uses the perfect pairing.
10. **Challenge** No assertion of constant 4 outside the table.
11. **Computation** Weights enclosed independently, scaled determinant pairs checked in Wolfram.
12. **Formal scope** Kernel proofs on arrays and integer expansions only.
13. **Repair** Separated candidate scalar interpretation from the raw identity.
14. **Release** All twelve rows and all ten coordinates per matrix retained.

Compiled snapshot text has 1105 words by whitespace. Final visual review controls the rendered release.

## Review after 15

Draft SHA-256 `64c50fad6039029e0d388d1ae170f12bd85e84f2fd638b3cb4e3c9e69ebe07c2`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** Restrict to good regular tame directions.
2. **Logic** Permitting unramified characters at p needed a flat primitive.
3. **Conventions** The inverse sign disappears in dimension four.
4. **Dependencies** The shear criterion and translations stay explicit inherited inputs.
5. **Derivation** Compared the two normalization identities on overlaps.
6. **Boundary** Use doubled points at additive primes and semilocal coordinates at p.
7. **Limits** The finite search terminates conditionally on governing hypotheses.
8. **Reconstruction** The candidate determinant uses only four point classes.
9. **Consequences** The primes may be chosen before examining any modular symbols.
10. **Challenge** A p-adic unit need not have unramified radical.
11. **Computation** Division forms at bad primes and the exponent 21 were rechecked.
12. **Formal scope** Two abstract commutative group formulas verified in Lean.
13. **Repair** A split version remains available if the flat argument needs revision.
14. **Release** Retain the independent companion check and both proofs.

Compiled snapshot text has 1739 words by whitespace. Final visual review controls the rendered release.

## Review after 20

Draft SHA-256 `748f98f246b26a25c3371a8253354329659e9c2e3b3b8516b9f97666a4dc86a2`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** Use one weight for derivative orders zero through four.
2. **Logic** The quotient is taken after evaluation.
3. **Conventions** The rational domain is localized away from D.
4. **Dependencies** Fourier aliases and companion bound are in the tame note.
5. **Derivation** The factorial, factor two and sign give the fourth ratio.
6. **Boundary** Regularity forbids a_q equal to 2 modulo p.
7. **Limits** The Gaussian shift has exponent negative three quarters plus lower order.
8. **Reconstruction** Rounding within a prescribed residue changes a weight by less than q to minus two.
9. **Consequences** Every computed prime passes the matrix test under the proposed extension.
10. **Challenge** Multiplication by one over q preserves finite values and destroys the real limit.
11. **Computation** The asymptotic error has no effective numerical constant here.
12. **Formal scope** Lean proves the abstract translated fourth sum.
13. **Repair** Added the normalization for noninert regular primes.
14. **Release** Rate and simultaneous construction do not prove the support inequality.

Compiled snapshot text has 2358 words by whitespace. Final visual review controls the rendered release.

## Review after 25

Draft SHA-256 `0b5d86630b68fdfbe83d06abd5bf8549ca8685c55570a7a49411d7535bc179d7`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** Recover the derivative without a base coefficient hypothesis.
2. **Logic** Rank enters only for the divided version at the specified order.
3. **Conventions** The real completion at one has factor A.
4. **Dependencies** Low corank applies to twists. The zero line is an independent external hypothesis.
5. **Derivation** Verified partial fraction residues and the direction of the log estimate.
6. **Boundary** Repeated zeros counted with multiplicity. The central zero has been removed.
7. **Limits** Summability uses the first factor and geometric decay the rest.
8. **Reconstruction** Interpolating at z at least two keeps every input product bounded.
9. **Consequences** The log interval measures error without individual zero ordinates.
10. **Challenge** Computed approximations need widened endpoints and effective constants.
11. **Computation** Explicit sign from degree 99 concerns exact observations only.
12. **Formal scope** Lean covers the local expectation, finite product loss, and the algebraic lower steps.
13. **Repair** Kept amplification separate from stability of the input average.
14. **Release** No transfer from this inequality to the support product is assumed.

Compiled snapshot text has 3105 words by whitespace. Final visual review controls the rendered release.

## Review after 30

Draft SHA-256 `4c32b99bde71146ff19458482e86ae36138f822feaa4bba797f12152f93fcfe3`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** Kept the two lift criteria separate from the support equivalence.
2. **Logic** Seed is supplied by the twelve calculations on the tame interpretation.
3. **Conventions** Normalized scalar is C divided by 4.
4. **Dependencies** Use all old congruences at each successive stage.
5. **Derivation** The lcm bound needs denominator units, while the product bound does not.
6. **Boundary** Equality at the threshold admits a first exceptional residue.
7. **Limits** A common rational limit follows only from exact stabilization.
8. **Reconstruction** The output height estimate has no implication for the quotient.
9. **Consequences** The stronger criterion would also identify the exact real value.
10. **Challenge** The pair (p,p) rules out dropping the new-prime condition.
11. **Computation** Recomputed the 37-digit seed as a product.
12. **Formal scope** Lean checks the rigidity and induction arguments but leaves arithmetic existence open.
13. **Repair** Reduced the claims to match the proof notes and flagged the split fallback.
14. **Release** Six staged reviews complete. No assertion of an exhaustive review of all earlier papers.

Compiled snapshot text has 4047 words by whitespace. Final visual review controls the rendered release.
