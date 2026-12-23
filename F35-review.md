# F35 · Review and corrections

These are six internal reviews of successive drafts, informed by specialist challenges. They do not constitute external peer review. The [released paper](BSD-F35-Validation.pdf) includes subsequent corrections. The SHA-256 values below identify draft stages in the checkpoint.

## Corrections and scope

- The strict F34 existence question includes the demand that each normalized residue equal one. A successful proof of the projected version addresses support without identifying every unit.
- The block theorem giving a sufficient fraction above 11/20 is formal. The sharper 401/1201 bound uses a circle counting argument in the paper. Lean verifies the numerical grid inequalities given the counting bounds. The sharpness examples are abstract and do not claim an actual bad prime.
- A finite prefix permits a constant error. The limiting claim requires convergence. The arithmetic tests do not settle the general step.
- A nontrivial rational input sent through the contact polynomial cannot yield the required exact output because of the preserved valuation at a seed prime. Replacing it by one would assume precisely the missing scalar information.
- At degree p minus one, centering can alter the residue. The proposed extension in the cross-review uses uncentered symbols and additional assumptions. The main text confines the argument to smaller degrees.
- The tower comparison gives a relative formula. The additional high-rank examples concern larger number fields, with the separate low-corank input.
- The complete paper, supplied numerical inputs, and geometric arithmetic interpretations remain outside full Lean coverage.


## Review after 5

Draft SHA-256 `330082aafd3e2903415f803e1960a9ffb4a002e0bb1b51d8ce2f18a3978da9e3`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** F34 Step 29 on the marked normalization.
2. **Logic** The full existence claim is recognized as equivalent to two target equalities.
3. **Conventions** The finite scalar is divided by four.
4. **Dependencies** R and T are separate. No finiteness input in the counting lemma.
5. **Derivation** Subtraction doubles the tolerance and three errors need strict inequality.
6. **Boundary** The zeroth index is allowed. The endpoint KM is included.
7. **Limits** No limiting exchange in the finite block.
8. **Reconstruction** All differences arise from pairs of members.
9. **Consequences** Only density above the stated threshold is sufficient here.
10. **Challenge** At the equality boundary a nonzero carry need not be ruled out.
11. **Computation** Finite instances come later.
12. **Formal scope** The five algebraic steps are covered conditionally by the Dense module.
13. **Repair** Do not confuse a residue formula with a rational scalar.
14. **Release** The construction of dense sets is still required.

Compiled snapshot text has 546 words by whitespace. Final visual review controls the rendered release.

## Review after 10

Draft SHA-256 `9e43a900619c1d93e3c6e363e7155d3237a8113160750b87095102654b3cbee1`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** Separate a persistent finite exception from an independent real discrepancy.
2. **Logic** The sufficient threshold does not prove it is exceeded.
3. **Conventions** Distances are computed modulo one.
4. **Dependencies** Use only the seed through 1187 for the sharp constants.
5. **Derivation** Each grid point is repeated exactly M over b times.
6. **Boundary** Tested the two endpoint orders and the composite exclusion.
7. **Limits** In the nonzero discrepancy case the bound on L depends on the fixed discrepancy.
8. **Reconstruction** Rotation comparison applies to each full block of length M.
9. **Consequences** A single persistent exception suffices to bound the limsup.
10. **Challenge** Oscillation at the exact endpoints precludes replacing the strict comparison.
11. **Computation** Exact finite counts checked in projection.py.
12. **Formal scope** Lean checks the grid inequalities and the full coarser density implication.
13. **Repair** The converse for varying observations needs a rate or exact x.
14. **Release** The unbounded density estimate is open.

Compiled snapshot text has 1164 words by whitespace. Final visual review controls the rendered release.

## Review after 15

Draft SHA-256 `30db69e0e500a3311347e6503c71080b1e3100895e2100d15f5bab31376e7208`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** Twelve new residues and one contiguous prefix.
2. **Logic** The normalization interpretation uses T while exclusion uses F31.
3. **Conventions** Trace and point numerator symbols are distinct.
4. **Dependencies** No base rank needed for the row computations.
5. **Derivation** Twenty-four rows combine the old seed with the new extension list.
6. **Boundary** The strict bound at index zero is immediate.
7. **Limits** No convergence claim is made from a constant finite error.
8. **Reconstruction** Reconstructed the inputs from the Gaussian sum files.
9. **Consequences** The first unexcluded prime is not claimed to be in support.
10. **Challenge** No deduction about all subsequent residues is possible by induction alone.
11. **Computation** Checked every grid bound and each matrix pair independently.
12. **Formal scope** The 24 new row statements check arrays and determinant expansions.
13. **Repair** Separate the finite numerical relation from the obstruction comparison.
14. **Release** The finite prefix and full coverage range are conditional on the named inputs.

Compiled snapshot text has 1700 words by whitespace. Final visual review controls the rendered release.

## Review after 20

Draft SHA-256 `939c0bdeed933a27c65d3560ac6f086f40e5e23a0ff727abd217a9ca88879160`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** Seek support exclusion without a prescribed value for units.
2. **Logic** Projection alone supplies no arithmetic lift.
3. **Conventions** Contact is at one, finite evaluation is in each residue field.
4. **Dependencies** F34 supplies the simultaneous tensor on the comparison inputs.
5. **Derivation** All exponent classes at P are needed for the nonzero indicator.
6. **Boundary** Equality of the product with M admits a unit denominator.
7. **Limits** For finite support the projection modulus factor eventually stabilizes.
8. **Reconstruction** The seed unit obstructs a rational evaluation before projection.
9. **Consequences** The density argument can take the projected residue in place of the original.
10. **Challenge** A denominator of unrestricted size makes approximation alone inconclusive.
11. **Computation** Checked both indicator functions on all 24 finite fields for four contact orders.
12. **Formal scope** Lean covers divisibility, the strict test, its edge, the size bound and the factorization.
13. **Repair** The support polynomial is applied to tensor evaluations separately.
14. **Release** Denominator savings remain a sufficient criterion.

Compiled snapshot text has 2326 words by whitespace. Final visual review controls the rendered release.

## Review after 25

Draft SHA-256 `907fdefc7d43f0aaf556ad1c9212143517fd766522afbf591b335ab755744fc0`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** Ramified and tame local contributions.
2. **Logic** Independence of local choices is inherited from the explicit change-of-point formula.
3. **Conventions** The Fermat quotient uses first cyclotomic coordinates.
4. **Dependencies** F33 supplies the global comparison, the cube theorem supplies the principal divisor.
5. **Derivation** The moving index of a cochain contributes a correction before taking a coboundary.
6. **Boundary** Unramified norm and conductor-two norm conditions were distinguished.
7. **Limits** Only degrees strictly below 2p enter the monomial orbit test.
8. **Reconstruction** The common sign drops out of a four-dimensional determinant.
9. **Consequences** The higher moment describes the actual Selmer dimension if known.
10. **Challenge** A singular determinant does not imply vanishing of the common scalar.
11. **Computation** The two-column weights were checked by polynomial expansion.
12. **Formal scope** Formal fragments include normalization uniqueness and cochain algebra, not the torsors.
13. **Repair** Keep the uncentered endpoint in the review with its extra conditions.
14. **Release** Treat the cyclotomic formula as a proposed argument dependent on F33.

Compiled snapshot text has 2953 words by whitespace. Final visual review controls the rendered release.

## Review after 30

Draft SHA-256 `c5882782617e99591b35aa7c780b9b9337d875f4e83e59ade6b345464270da46`


Cumulative self-review with specialist comments where cited. Earlier findings carry forward. No claim of a fresh referee at every step.

1. **Scope** Multiquadratic extension comparison and absolute question.
2. **Logic** Rank-zero constituents do not contain the unknown base scalar.
3. **Conventions** Field-relative heights contribute m to each pairing entry.
4. **Dependencies** The dyadic argument uses the arithmetic statements in the proof of the cited result.
5. **Derivation** Odd-primary splitting uses the transpose composition on character lattices.
6. **Boundary** No estimate uniform in the previous tower is asserted.
7. **Limits** Choosing a finite set at each extension is sufficient.
8. **Reconstruction** Both approaches preserve the original point group.
9. **Consequences** A relative scalar alone cannot settle the absolute normalization.
10. **Challenge** Any common multiplier satisfies the same transitions.
11. **Computation** Verified the three small reduction counts separately.
12. **Formal scope** Lean covers defect scaling and exponent algebra, not isogeny invariance.
13. **Repair** Kept the extension examples separate from rational higher rank.
14. **Release** Formal scope and open estimates are explicit. No external referee endorsement.

Compiled snapshot text has 3540 words by whitespace. Final visual review controls the rendered release.
