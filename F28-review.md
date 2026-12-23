# F28 • Review outcome

**Partial result.** The supplement gives a presentation and ideal calculation for the marked CM curve and nine further computer-assisted prime exclusions. It does not prove the marked leading term, the universal rank assertion or the general formula. No manuscript-wide Lean certification is claimed.

The frozen drafts after steps 5, 10, 15, 20, 25 and 30 received separate 14-item reports. The full checkpoint contains both versions of each reviewed draft. The gate files bind each initial and corrected digest. A separate reader examined the final 30-step draft, prior inputs, the finite-layer argument and formal boundaries. These are internal adversarial reviews. They are not journal peer review.

|Reviewed steps|Resolution and scope|
|---|---|
|1–5|Rechecked the clearing input, classes, error budget and consequences. At 263 the original 1/4000 estimate does not follow. Use 1/2000. The sharper finite endpoint uses at most 18 nontrivial stages through 10^89.|
|6–10|Spelled out the integral splitting, signs, rank source, involution, level-zero transfer and higher-ideal counterexample. Pure minors cannot be omitted indiscriminately.|
|11–15|Restricted the first-layer specialization to the correct trace sign. The opposite sign controls the base. A large Selmer corank cannot be identified with a large point rank.|
|16–20|Corrected the period-three endpoint and clarified that the non-strict hypotheses can hold without recovery. Neither upper bound has been proved uniformly for the curve.|
|21–25|Allowed infinite energy. Limited the missing-index counterexample to the individual tests. Added the total error after rational enclosure. The two-point obstruction concerns moving starts.|
|26–30|Restored domains, controlled near ties by an angular tolerance, and accounted for the final incomplete block. The sign threshold is sharp among the abstract inputs only. The formal count assumes a geometric bound.|

## Circularity and adverse cases

The reviewed arguments do not infer a multiplier from the desired leading term, infer nonvanishing from base vanishing, or use the desired finite Fitting equality to prove positive rank. The sign argument splits on success and its negation to prove an equivalence. The success expansion cannot be used to establish the open lower estimate independently. The signed finite interval cannot be sent to infinity with unchanged constants. All these restrictions are part of the final scope.

The script records/dependencies.py checks 121 vertices and 170 directed dependencies. All 15 injected circular dependencies are rejected. The graph models proofs of implications as separate from applications that require open inputs. A dependency graph cannot find a premise omitted by its author. No circular inference was found within the examined arguments. The historic descent, every earlier appendix, imported proofs and their implementations have not been independently rederived.

## Formal and numerical review

The Sprite build used Lean 4.37.1 with pinned mathlib. All 164 expected types pass together and independently, with exits 0 in each range. The axiom reports show 32 declarations with none, 9 with propext alone, one with propext and Quot.sound, and 122 with propext, Classical.choice and Quot.sound. A temporary filename collision with the inherited Blocks module caused a development import cycle. Restoring the original and naming the new module Curvature removed it before the clean build. This was a source import problem and supplied no proof.

The nine kernel computations use the given reduced input lists. A separate compiled Lean program reproduced the integer transform. The executable, C++ enumeration and mathematical identification of those integers have distinct trust boundaries. The numerical controls compare all 2,163 entries, residuals, point counts and the table. The Wolfram record checks selected constants, polynomial expansions and the energy sum. It supplies no arithmetic theorem.

For review start with the first non-formal implication relevant to the claim of interest. A new proof should independently establish an open bound, or extend the formal coverage through the presentation or analytic limits. Adding another implication with the same unproved premise does not close the problem.

A fresh run of replay.py --recompute regenerated all nine CM sum files byte for byte. The recorded result is in records/recompute.log. The final edits to Steps 25–30 were rechecked by substitution in g(1), g(2), the angular tolerance estimate and the bounded weight of any incomplete dyadic block.
