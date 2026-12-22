# F23 claim ledger

The step numbers refer to the final main.tex. The formal coverage report gives the same source fingerprint, exact proposition files and the checked exports. An accepted implication does not discharge its premises. Every section has partial formal coverage.

| Step | Claim and dependency | Verification status and remaining mathematical work |
|---|---|---|
| 1 | Local index and strict restriction, F18 rank and torsion | Paper deduction. First missing formal bridge is the Kummer projection over the quadratic field, with its local compatibility. |
| 2 | Quartic parameters and common character at 5 | Algebraic argument on paper. The parameter change transfers only the representation. |
| 3 | CM action, inertia and degree | Paper deduction using the F20 convention, primary normalization and reciprocity. |
| 4 | Projected elliptic-unit index | External theorem and paper deduction. Audit the norm, Teichmüller projector and Robert normalization. |
| 5 | Three nonzero residues and vanishing | Finite program outputs and kernel arithmetic on supplied outputs. The implication to the Selmer group uses 1–4. |
| 6 | Residue r−1/2 | Logarithmic derivatives and Conrad. Continuation and even-power subtraction need formalization. |
| 7 | Finite exponential expansion | Paper proof by compact contour shift after inversion. |
| 8 | No alias at one, real annihilator | Paper argument. hankelCancel proves vanishing for one given mode. |
| 9 | Signed resolvent bound | signedResolvent, realQuadratic, resolventEnergy, witnessEnergy for a supplied solution. Existence by real spectrum on paper. |
| 10 | Gap limit and threshold | (7), (8), F22 heights and a norm estimate on paper. A smallness proof for actual curves remains open. |
| 11 | Determinant obstruction | gaussianDeterminant covers the strict case with explicit Bezout inputs and the weaker squared-distance conclusion. Equality and the exact norm identity require paper reasoning. |
| 12 | Packing estimate | Paper proof by a parallelogram count. |
| 13 | Endpoint dichotomy | Paper implication conditional on the two inherited alternatives and approximation rate. |
| 14 | Surviving signed mass | Paper implication using 8–13. A direct lower bound is open. |
| 15 | Joint density test | Paper reduction using F22 (3). No diagonal density limit in m. |
| 16 | Mixed height cancellation | mixedHeightCancellation checks exact algebra. Kummer cardinality and the height asymptotic remain imported. |
| 17 | Smoothed convolution | Mellin argument on paper using modularity, growth and inversion. |
| 18 | Success implies polynomial proximity, constant case | Paper estimates. stableTail proves stabilization for a monotone sequence with recurring fixed value. |
| 19 | Divisibility and derivative separation | twoHitRigidity, twoHitSlopeExclusion, twoHitRelativeSlope check finite inequalities. Eventual estimates use paper analysis. |
| 20 | Two-sample equivalence | Paper consequence. Existence of arbitrarily late pairs remains open. |
| 21 | Split character and orbit identity | Uses F20 and F21 plus paper calculation. |
| 22 | Eight finite residues | Programs + certificate declarations. Full transfer depends on Steps 1, 4 and 21. |
| 23 | All primes below 101 and density thresholds | Paper deduction on earlier project inputs and new witnesses, using finiteness before square order. No all-prime assertion. |
| 24 | Square schedule | squareHeight checks algebra. The uniform estimate uses Step 16. |
| 25 | Same-level Euler recovery | Imported F22 (23) using global duality. Leaves the absolute size. |
| 26 | Small primary groups exhausted at a late weak hit | Paper proof by order of a cyclic subgroup. No existence of hits assumed outside the implication. |
| 27 | Separation of strong hits on the false branch | sparseGrowth checks a finite ratio inequality. The factorial argument and polynomial growth remain on paper. |
| 28 | Weak-hit count | Mean value and divisibility argument on paper. |
| 29 | Bounded average dichotomy | Conditional cases proved on paper. The true branch is not selected. |
| 30 | Lower-bound target | Open for general curves. Neither universal rank equality nor full BSD is claimed. |

The 11 declarations certificate5, certificate37, certificate41 and certificate13, certificate17, certificate29, certificate53, certificate61, certificate73, certificate89, certificate97 concern the moduli and residues of Steps 5 and 22. classBound proves the last integer squeeze with all inequalities supplied. The order tests at bad primes include both Psi and its inverse twelfth power. The compiled products have a separate computational trust boundary. Older rounds keep their own ledgers and qualifications. This release does not upgrade any earlier open claim.
