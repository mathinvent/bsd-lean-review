
## F48 review, corrections and limitations

**Corrections.** The tentative normalization using the square of a descent size divided by the size at the doubled exponent loses a cyclic group of order p squared at the first level. Step 12 instead uses consecutive growth at the last observed level. This normalizes the whole filtration in the finite case after stabilization. The old F46 positive trace shortcut remains rejected. The corrected ideal and strict filtered trace are conditional on additional local and equivariant inputs. Abstract examples in check-anchor48 prevent removal of the exceptional norm or weakening the strict trace bound.

**Circularity checks.** In the forward argument the regulator ceiling is a consequence of the full identity being tested. The algorithm chooses a box size without assuming this ceiling for the actual curve. In the reverse direction one first obtains equality of ranks from a kernel count, then bounds the subgroup regulator from the tested real identity, and only then concludes that the subgroup is the full group. A saturated lattice of relations among enumerated points does not imply saturation of their image in the full group. Stabilization is used in evaluating the average only on the finite branch. The auxiliary argument is not a premise of the general criterion or the new moment computations.

The declared graph has 30 steps and 14 external labels. It is acyclic and each of 70 individual reverse-edge controls was detected. The module import graph also passed the acyclicity check. These checks cannot detect an omitted hypothesis or a circular informal justification outside the graph. No unconditional certification of the earlier manuscript is claimed.

**Computations.** The two group tests agreed in all 58,080 finite test cases, with 57,170 rejections. The code includes a hidden-prime control. The numerical replay regenerated quadratures 300 and 311, heights, Euler data, 4,039,861 weights and the 32 new arrays. Wolfram reproduced the determinant and moment pairs. The older meshes 470 and 481 were checked from stored integer residuals and bounds, without regenerating those two meshes this round. These checks establish the finite computations within their input assumptions.

**Lean.** Draft errors included group and subtype coercions, induction syntax, a strict inequality, deprecated rewrite names and linter warnings. The final sources and log comparison control the status. No failed draft is used as a proof. Expected types were extracted from the formal statements. Checking them individually is a second elaboration, not an independent translation of the paper. The ledger records which implications were actually proved. Neither the arithmetic meaning of the input arrays nor the full analytic and geometric argument is certified by these logs.
# F48 review through Step 5

Cumulative source SHA-256 4e562ac1d79edf1a2c8d5bab1615b3abb9c3219363bdca5ebc30260daac241d4

Scope review against the detailed research notes and the claim ledger.

**1. Setup.** Ordinary finite descent only. No assumed global rank equality or finiteness.

**2. A ceiling before computing a basis.** Follows from modularity and the height normalization. The ceiling is conditional on an integer identity.

**3. A lower bound on lengths.** The homogeneous duplication identities and the point count appear in witness48 section 2.

**4. A finite set of generators under the ceiling.** No index-one assumption. Enumeration can be extremely expensive. The resulting integer order under BSD is at most M.

**5. Determine the subgroup.** Saturation concerns the relation lattice only. The free index of H in the full group is still unknown.
# F48 review through Step 10

Cumulative source SHA-256 c6a054facffa678e64ec62cf195b317b198074869701ccd5e53062476f830e47

Scope review against the detailed research notes and the claim ledger.

**6. Choose the proposed order.** Lean checks the integer separation. Rounding is applied to a certified rational, avoiding an equality test on a real.

**7. Test at each prime.** The interval implication is formal. Effective approximation of the coefficients, periods and heights and finite Selmer computation are external.

**8. One successful arithmetic test.** Lean proves the rank comparison and the translation argument without a group structure theorem.

**9. From all primes to the whole group.** witKernels proves the abstract torsion theorem. witFull combines it with the exact coefficient and rounding hypotheses and explicitly assumed implications of the height bound.

**10. Only one prime power is needed.** Lean proves the prime-power criterion for abstract torsion groups with finite kernels. A finite initial run does not exclude a new prime.
# F48 review through Step 15

Cumulative source SHA-256 fd3aa77233f83f61a61f3c758c5cec5a28217ceefbe8fcf00ec8aadb2898bc52

Scope review against the detailed research notes and the claim ledger.

**11. Ordinary levels.** These use common descent data at the two scales. No basis or regulator appears in the sampling rule.

**12. Weight each order.** Formal local inequalities and telescoping. Using the last layer avoids an incorrect normalization on groups of exponent p squared.

**13. A mean giving the full factor.** Lean covers scalar, window and endpoint implications. The arithmetic averaging identity is proved in general48.

**14. Divergence and square roots.** The ordinary mean needs no pairing. Square sampling uses the alternating pairing on finite primary groups and avoids a parity theorem.

**15. A bounded alternative.** The progression equivalence is formal under explicit sample and kernel coverage hypotheses. Its arithmetic inequalities remain open.
# F48 review through Step 20

Cumulative source SHA-256 fe6a8d7ac88beb99204be04bf856396a045b2dd9492bfbb2ac191a9febb2af53

Scope review against the detailed research notes and the claim ledger.

**16. Two scales beyond the precision window.** Assumes the marked inputs and exclusions through 3559. Lean checks the scalar estimate, leaving the Fricke and sample estimates as paper inputs.

**17. Three rational samples.** No order assumption. S is computable from the given rank-four basis. The analytic error budget is in analytic48.

**18. Strict inclusion.** Lean checks the scalar shrinking margin. Growth of S cancels before comparing successive distances.

**19. Failure persists.** The first failure rules out every later pass. Absence of a failure has not been proved.

**20. Two original observations.** Formal scalar estimates only. The signed error comparisons are detailed in analytic48.
# F48 review through Step 25

Cumulative source SHA-256 43e745e7cac61d9e48fac8df4a0c85cd623674ae077a80713d4f712525a61295

Scope review against the detailed research notes and the claim ledger.

**21. Scope of the auxiliary calculation.** Auxiliary branch only. The CM, local, norm and duality identifications are hypotheses for this application.

**22. Two period factors.** Selected algebraic identities only. The integral lattice and trace-dual comparison require the proof in anchor48.

**23. The order ideal.** Conditional on the precise endomorphism ring, central nonvanishing, period and component calculations and F43 localization. No finiteness for the base group is assumed.

**24. A corrected trace test.** The scale differs from the rejected F46 cutoff. The existence of a successful filter for two or four primes is open.

**25. A wider norm interval.** No argument puts the actual norm in the sufficient range for every remaining prime.
# F48 review through Step 30

Cumulative source SHA-256 8f5655eb979ed262b5648c21bc744b59e3c874ee1ae89269bd02115894eb8ba2

Scope review against the detailed research notes and the claim ledger.

**26. Thirty-two new primes.** Lean checks the moments and determinant arithmetic on the supplied data. The analytic array generation and the bridge to the group remain outside Lean.

**27. Updated support.** Arithmetic transfer remains an input. No exclusion at 3833.

**28. Extending the strict tests.** Finite proof only. This neither rules out later failure nor proves equality from small numerical error.

**29. What a coarse bound would give.** The target remains open. A bound of either kind would still leave the exact leading coefficient.

**30. The remaining obligations.** The full conjecture, the unbounded estimates and complete formalization remain open.
