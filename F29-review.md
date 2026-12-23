# F29 review verdict

**Partial mathematical and formal validation. Full BSD remains unproved.**

Final source SHA-256 00697d746bde04def4812b3afce5a7f4c1c35c2abf622ea2064e09543f8b3ab3

The six reports review frozen steps 5, 10, 15, 20, 25 and 30. The corresponding gate notes state the repairs and record the source hashes before and after them. The final report revisits all five earlier reports. These are internal adversarial reviews, without external peer review.

## What changed

- Step 3 now gives a congruence for the logarithm. Step 4 specifies the p-adic basis. In Step 1 use the invertible matrix at its lowest nonzero order. Discarding derivatives of that matrix at higher orders would be unjustified.
- Steps 6–10 specify the initial module, projections and the restriction image. The previously open second-layer alternative is resolved on the cited inputs.
- The preliminary marked threshold 2/(P+2) was too large for the next possible exception. The even half modulus forces the full period, giving 2/(P+4).
- The uniform proof handles small angles by subtraction before summation. At order six a lower-order term controls the zeros. A family mean cannot give the general pointwise bound.
- Step 21 now cites F28 (1) for the finite test. F28 (12) concerns a different valuation criterion.
- In the frozen Step 27, 888 times 0.000003177 exceeded 0.002821. Exact fractions give less than 0.0000031763 at the intermediate step. The revised text and two explicit assertions in cert.py use the tighter number. No endpoint or theorem changes.
- The final Sprites build supersedes the 219-declaration run. It includes Relative.lean and 223 individually audited declarations. Primitive.log includes the full 49,729-term dot product.

## Circularity review

The selected graph has 196 vertices and 278 edges. It was acyclic and all 32 injected failures were rejected. This finding applies to the dependencies recorded explicitly. No test can rule out an unrecorded premise in the earlier papers or an error in an external theorem.

Base vanishing follows first from the fourth moments. Only after that does the proof invoke finiteness in Castella. The direct second-layer test excludes an extra corank without giving the exact length. The exact calculation uses both units. Step 30 uses the signed ideal equality for inert primes and the ordinary propagation argument separately. It cancels the base leading coefficient. Inferring that coefficient back from the ratio would be circular.

A known rank-zero case enters the family average. No rank-one leading formula is assumed. For the marked curve the multiplier argument remains conditional on rank, finiteness and the existence of the multiplier. The density theorem is a conditional criterion. None of those conclusions is used as evidence for its own missing input.

## Verification limits

The 223 proofs checked with only standard Lean foundations. They formalize selected reductions and computations. The three compiled programs check arithmetic under supplied inputs. In particular neither the class-sum programs nor a matching raw digest constitute a Lean proof of the CM coefficient formula, analytic tail bounds, cohomology, control theorem, or BSD. See records/claims.md. Earlier supplements and the cited research remain dependencies.
