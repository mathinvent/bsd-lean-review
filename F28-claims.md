# F28 • Claim and verification register

Final main.tex SHA-256 80a36fcb39a358f5459b123ba5013f3e208b730645de78a70b5d7149c41247f7

Read the final source with the six review reports and their corrections. Each row distinguishes a proof about the indicated Lean objects from the mathematical interpretation remaining on paper. “Paper” means a deduction on the referenced inputs. “Open” means the required inequality, witness or specialization has not been supplied. The 37 new declarations are in namespace F28. An unqualified name below refers to that namespace.

|Step|Result and status|Lean coverage and boundary|
|---|---|---|
|1|Paper, (1) sufficient test and lower moments|Inherited F27.orderFour checks a dimension inequality. Clearing, inclusion, Kummer and Nakayama are mathematical inputs.|
|2|Paper and computation, error below 1/2000|bound263 checks a numerical part. controls.py checks arithmetic margins. The Gaussian formula, tail and machine bounds are not Lean theorems.|
|3|Computer-assisted on Steps 1–2, nine exclusions|moment223, moment227, moment229, moment233, moment239, moment241, moment251, moment257, moment263 evaluate the supplied lists. Replay.lean is an executable. It does not prove the lists are modular symbols.|
|4|Paper, first remaining prime 269. Multiplier open|bound263 checks the square. Prime indices checked by Python. Pairing, rank and finiteness assumptions in the multiplier argument require separate evidence.|
|5|Paper, finite interval only|bound263 and signed263 check exponent and stage inequalities. Angular estimates, stage identification and the infinite continuation remain external.|
|6|Paper, opposite signs and independent positive rank|Uses PR and KK. No formal CM main conjecture.|
|7|Paper, local fiber product|Trace lattices, saturation, duality and inverse limits outside the formalization.|
|8|Paper, finite quotient|Requires descent at every place. No formal local control theorem.|
|9|Paper, zeroth Fitting equality without moment hypothesis|borderSingle, borderFactor and borderMixed verify scaled determinant identities on arbitrary finite index types. Passing from a presentation to the ideal and the analytic comparison are on paper.|
|10|Paper, higher Fitting equality and generators|Same minor lemmas. layerGenerators checks numerical consequences of the cyclic relation. No complete higher Fitting formalization.|
|11|Paper, truncated dimension, stabilization and growth|layerFloor checks the lower bound for the remaining dimension when the point rank is four. Decomposition and stabilization use arithmetic and algebra on paper.|
|12|Paper, exact first-layer converse|Square presentations, specialized control and the ordinary comparison use KK. No claim that the base converse follows.|
|13|Paper, sufficient second-digit tests. Further residues open|smithEven and finiteTransfer check parity and valuation implications. Smith operations and power series comparison are paper arguments.|
|14|Paper, cyclic kernel conditional on moment|External signed torsion, characteristic ideals and the lifting argument. No Lean proof of the exact sequence.|
|15|Paper, dichotomy for five primes. Branch open|Independent scalar checks of 49510 and 222. No formal DVR or Selmer interpretation.|
|16|Paper, two growth rates and support|Inherited F26.pairedCriterion and F27.directTest cover related abstractions. Kummer and the normalization of x,y are paper inputs.|
|17|Paper and formal, pair criterion|pairCarry proves all carries vanish under the recurrence, initial zero and pair bound. The all-index bound is open.|
|18|Paper and formal, triple criterion|tripleCarry provides the corresponding induction. The estimate is open.|
|19|Paper, optimal constants in the abstract model|Periodic examples and junctions reviewed separately. No claim they are curves.|
|20|Paper and formal, choice of bound at each index|adaptiveCarry proves the disjunction of integer inequalities suffices. Norm estimates, initial conditions and proxy transfer are separate.|
|21|Formal quadratic identity|energyPrefix checks the exact telescoping formula. Initial recovery still uses the windows.|
|22|Formal sharp gap and support reduction|energyLattice, lastCarryEnergy, finiteEnergyGap, energyTail, sharpEnergyGap and energySupport. Summability is an explicit premise for the infinite real series. Its strict bound is open.|
|23|Formal equality data and paper family|energyAttained supplies an abstract equality example at shift one. The arbitrary delayed examples and the prime countermodel are paper calculations.|
|24|Formal scalar implications and paper equivalence|blockCurvature, recoverCurvature, recoverLinear and recoverSpacing. Passing from liminf to witnesses for every fixed support prime and interpreting the data are on paper. The liminf is open.|
|25|Paper, cutoff and two-point counterexample|Uses F27 Step 30 and the inherited Mellin estimate. No claim of logarithmic total work.|
|26|Paper, phase-free determinant limit|phaseIdentity verifies the finite-angle algebra. Limits, including variation and success asymptotics, use earlier paper results.|
|27|Paper, finite rotation cases|closedArcCount and weightedCount check counting and weighting inequalities. Equidistribution, tie control and passage to logarithmic density are outside Lean.|
|28|Paper, rare jumps and drift at order four|jumpChain checks the integer spacing implication. The parity theorem, block selection and interval count remain on paper.|
|29|Paper, alternating sign|No formal proof of the smooth approximation and variation bound. The inherited crude slope bound by itself is insufficient.|
|30|Paper equivalence. Universal arithmetic estimate open|No theorem in the Lean project states BSD. A computation of a conditional implication does not prove its premises.|

## Verification provenance

The formal project includes 127 earlier declarations from F23–F27 and 37 from this supplement. The separate F27 Prefix run stays in the parent archive. The combined run and the five exact-type ranges use the same declarations. Count them once. No application is certified solely by a successful build. The expected types are explicit and open to independent review. They were specified during the formalization rather than obtained from an independent translation of the paper.
