# F30 claims and verification

Final TeX SHA-256 ee5d5bd3a49dc089b153cf8e18d18bbd3ee2e5789a26562c87056da788d42fcc

The status applies to the stated scope. A paper argument uses the hypotheses and cited results in main.tex. A formal reduction verifies only the explicit Lean statement with every supplied hypothesis. External results have not been recertified. No step proves absolute BSD.

|Step|Claim and status|Formal or other evidence and remaining scope|
|---|---|---|
|1|Primitive target, conditional|Definitions and Artin formalism|
|2|Trace kernel and self-duality, paper|Block lattice proof. No principal polarization inferred|
|3|Integral multiplication, paper|CM centralizer and cyclotomic lattice|
|4|Rank-zero factors, paper|Burungale–Flach and isogeny invariance under stated conditions|
|5|Torsion and splitting, paper with formal reductions|tangentTrace and splitOff check abstract homomorphisms. Shapiro and point equality on paper|
|6|Corestriction onto, paper with formal reduction|globalCorestrictionLift checks the chase given localization and exactness|
|7|Four terms and order, paper with formal reductions|corestrictionKernelExact and traceFormula. The latter assumes the cardinality identities|
|8|Local volume, paper|Milne and local integration. No Lean measure argument|
|9|Relative theorem, conditional paper result|Local factors cancel. Rohrlich gives eventual application at each fixed prime|
|10|Restriction and first layer, paper with formal reductions|restrictionMiddle, corankAdjustment and firstLayerVanishing. Kummer and divisible structure on paper|
|11|Moments, computer assisted|Prime313 verifies 14 lists through degree four. Next two moments by Python. Corrected (7) checked by records/tables.py|
|12|Precision, computer assisted|Independent weight and rounding audit. Raw C++ and analytic tail outside the Lean kernel|
|13|Heights and propagation, computer assisted|Height30 checks six determinant rows and additivity. Heights.lean computes residues. All-layer statements use earlier theorems|
|14|Complementary orders, paper with finite checks|bad30 and inherited badGenerators. No formal identification of arithmetic groups|
|15|Local trace, paper|Local generators and saturation. Arithmetic module computation not formalized|
|16|Primitive isogeny, paper|Lie determinant and kernel over the base|
|17|Kummer images, paper|Local norm argument and compact measure|
|18|Any-layer bound, paper|One nonzero value needed per application. Uniform upper bound of four after correction remains open|
|19|Integral grid, paper|Case split before the moment computation. Away-from-p grid from F27|
|20|Finite propagation, paper|Hecke recurrence. Even seed needs a separate coefficient|
|21|Sign average, family only|Theorem completed at Step 25|
|22|Auxiliary projection, paper with formal reductions|orbitShiftInjective, orbitShiftSquare, orbitShiftDeterminant, orbitLevel and orbitValence cover algebra. Modularity on paper|
|23|Differential, paper|Parametrization via periods. Even discriminant exception repaired|
|24|Denominator and derivative, paper with formal reduction|signCoefficient checks algebra under a supplied identity. Gross–Zagier and nonvanishing external|
|25|Separation and three-quarters, paper with formal reduction|signPhaseSeparation handles a real inequality. No formal density theorem|
|26|Numerical window, inherited calculation|gapWindow and gapBudget check implications and integer margins. F26 components assumed|
|27|Counting flanks, paper with formal reductions|gapSlope, gapFlank and gapDensity. Uniform limiting argument on paper|
|28|Thresholds, paper with formal reductions|gapLinearPair, gapGrid, gapSharp and gapLinearThreshold. No arithmetic lower bound|
|29|Multiplier, sufficient only|gapInteger and gapDenominator check rounding. controls.py checks finite sum margins. Integrality remains unproved|
|30|Open absolute problem and formal boundary|No formal proof of full BSD or the entire supplement|

## Exact formal inventory

The combined and per-declaration runs check the same project. Each module listed below is new. rankDelta is an auxiliary natural-number cancellation. In formal/, expected/ stores the requested types, PaperAudit/ the sources and PaperAudit.jsonl the results. Combined.log includes the axiom list for every declaration. The 223 older declarations have been recompiled. Recompilation cannot audit the translation of earlier prose.

- Gap.lean (18) · gapBudget, gapWindow, gapSlope, gapFlank, gapDensity, gapLinearPair, gapGrid, gapSharp, gapLinearThreshold, gapInteger, gapDenominator, orbitShiftInjective, orbitShiftSquare, orbitShiftDeterminant, orbitLevel, orbitValence, signCoefficient, signPhaseSeparation
- Height30.lean (6) · determinant331, determinant347, determinant359, determinant367, determinant379, determinant383
- Kernel.lean (3) · restrictionMiddle, firstLayerVanishing, corankAdjustment
- Lifting.lean (2) · globalCorestrictionLift, corestrictionKernelExact
- Prime313.lean (14) · moment313, moment317, moment331, moment337, moment347, moment349, moment353, moment359, moment367, moment373, moment379, moment383, moment389, moment397
- Transport.lean (5) · bad30, traceFormula, splitOff, tangentTrace, rankDelta
