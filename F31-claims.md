# F31 claim ledger

Final manuscript SHA-256 `1a2a03c3e791033fbfd333c344fd6579f98f58ef05a107b288e9dc8d0beb65f4`

The status “paper” means a mathematical argument subject to the hypotheses and cited inputs in the paper. The kernel checks a named formal proposition with its stated hypotheses. A compiled program checks a computation on the recorded inputs. The full conjecture remains unresolved in this work.

|Step|Status|Evidence and limits|
|---|---|---|
|1|Tame criterion (1), paper|Implication proved in Step 5. No Lean proof of the analytic formula|
|2|Period grid, paper|twoTranslatedGrids proves Bezout cancellation. CM denominator clearing and modularity are paper inputs|
|3|Primitive norm, paper|Artin factors and Burungale–Flach use actual CM data|
|4|Relative order (3), paper|F30 volume and duality inputs. No surjectivity at q assumed|
|5|First four vanishings and exclusion, paper plus computation|Tame1 through Tame10 compute residue vectors. Ramification and moment interpretation on paper|
|6|Integral kernel (5), paper|Smith decomposition and lattice saturation|
|7|Local trace lift, paper|Normal basis and signed local lattices under [PR]|
|8|All partitions, paper|Haar disintegration and positivity independent of BSD|
|9|Local comparison (6), paper with formal reduction|primitiveLocalCocycles verifies an abstract comparison given lifts. Kummer and local indices on paper|
|10|Truncated bound (7), paper with formal reduction|primitiveComplementaryImages and inherited exact sequence lemmas assume maps and identities|
|11|Upper stages (8), paper with formal reduction|primitiveHighStageControl abstracts the covering argument. [R] supplies stages|
|12|Specializations (9), paper with formal reduction|primitiveDualFactor checks factorization. Selmer limits and compact Nakayama on paper|
|13|Single equality (10), paper with formal reduction|sharpSeparatedDescent uses separation hypotheses. No mixed parity or uniform equality|
|14|Tame propagation, paper|No measured q has a second layer. This is a general implication|
|15|Local obstruction (11), paper with formal reduction|localDimensionBound checks the dimension implication from local hypotheses. Chebotarev on paper|
|16|Auxiliary twist (12), paper|[SZ] and Fricke convention|
|17|Unit projection, paper|Fourier separation and index raising|
|18|Scalar level and valence, paper with formal reductions|characterLevel and auxiliaryValence check matrix arithmetic and the inequality. Weil representation on paper|
|19|Fundamental discriminant, paper|Hecke relation, [GKZ] and sign reversal|
|20|Derivative and denominator, paper|[CST] with unit factor and Gross–Zagier–Kolyvagin. Gives no fourth derivative|
|21|Finite residue (13), computer assisted|Anchor checks eight groups of determinants and scaled moments. Inputs linked by Python, GMP, division polynomials and earlier moments|
|22|Leading term (14), paper|F27 (11) required for exact vanishing. SW measure, recurrence and limits outside Lean|
|23|Regulator reduction, paper|Half-polarization, ordinary crystalline direction and inert projection. The computed determinant is formalized separately|
|24|Local unit (15), paper|Substitution into normalized quotient, maximal ideal precision only. No real comparison|
|25|Window (16), conditional|residueWindow checks arithmetic separation. normSquareResidue checks the congruence example. Missing comparison, rationality, size and divisibility|
|26|Rounding and inputs, computer assisted|Rational interval scripts and paper tail bound. Replay and Tame check transforms from stored raw sums. No Lean proof of the tail|
|27|Exclusions and (17), paper plus formal reductions|91 tame moment lists and Counts executable. absoluteGap checks integer bound. Prior exclusions, (1) and Cassels–Tate outside Lean|
|28|Cyclotomic specialization, paper plus computer assistance|12 Prime401 lists, 5 Height31 rows, Heights executable, bad31. Inherited interpolation and Selmer implications on paper|
|29|Two frequencies (18), paper|F27–F29 asymptotics, roots of unity and equidistribution. Neither required lower bound established in general|
|30|Scope and outstanding goals|Formal inventory below. External rank and finiteness reports kept separate from the internal proof|

## Formal inventory

The 271 inherited and 129 additional theorems are listed with their exact expected types, outcomes and axiom dependencies in formal/PaperAudit.jsonl. The expected types are regression specifications. Many computational declarations and type files were generated from the same data. Separate scripts compare those data with reconstructed inputs. The 400 declarations do not represent 400 independent BSD theorems.

|New module|Number|First and last names in source order|
|---|---|---|
|Anchor.lean|8|anchor103to139 through anchor431to463|
|Bridge.lean|8|localDimensionBound through bad31|
|Height31.lean|5|determinant419 through determinant463|
|Prime401.lean|12|moment401 through moment463|
|Sharp.lean|5|primitiveLocalCocycles through primitiveDualFactor|
|Tame1.lean|10|tame401 through tame457|
|Tame10.lean|1|tame1009 through tame1009|
|Tame2.lean|10|tame461 through tame521|
|Tame3.lean|10|tame523 through tame593|
|Tame4.lean|10|tame599 through tame647|
|Tame5.lean|10|tame653 through tame719|
|Tame6.lean|10|tame727 through tame787|
|Tame7.lean|10|tame797 through tame857|
|Tame8.lean|10|tame859 through tame929|
|Tame9.lean|10|tame937 through tame997|
