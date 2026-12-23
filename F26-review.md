# F26 internal review and corrections

**Decision.** Retain as a conditional and computer-assisted supplement. The leading coefficient still requires an independent argument. This is an internal check, with no claim of independent peer review or complete formalization.

Six separate fresh reviewers read the cumulative texts after steps 5, 10, 15, 20, 25 and 30. Each report is paired with a record of the frozen and revised hashes. The last report refers to the pre-correction draft. The reviewer examined the countermodel correction and the guide. The prior F25 archive is included intact in the full checkpoint. Earlier work enters through listed dependencies and selected checks. We have not repeated every historical calculation.

## Circularity review

The declared graph in records/dependencies.py has 104 vertices and 136 edges. A topological sort succeeded. Eight deliberate back edges were rejected. This tests the listed dependencies. It cannot find an omitted dependency or an implicit appeal to the goal. Independent reviews also checked the following risks.

* Using the success expansion to obtain the growth needed in Step 5 would assume the goal. Variation on the failure branches gives an upper bound only.
* Gaussian base change squares the analytic scalar. Identifying it with the independently computed group order would assume the missing coefficient comparison. Computing a lattice index does not supply integrality.
* Section IV separates rank and finiteness from the coefficient. In the narrow real interval after rounding to one, (P) would rule out every remaining support prime. It needs an independent arithmetic source. Prescribed finite congruences leave the single-exception examples intact.
* The signed finite bound uses the inherited exclusions. The two-mode criterion needs only the previous two-primary exclusion, along with the analytic and normalization inputs. It may not use those same desired divisibilities as evidence. Once the strict approximation holds forever, its divisibility clause is equivalent to absence of all odd support.
* The abstract paired plane of Step 27 meets even the signed estimate for all lengths and still has zero limiting mean. Passing a cutoff cannot certify an asymptotic crossing. No counterexample here is an elliptic curve.

## Corrections

1. The first sparse mesh source had a changed digit string in alpha following a global replacement of a coordinate limit. The output disagreed, SHA-256 dd653726a7bb4e6a87b714f4dcc5dc17268cb89c32d414f5aac5055fa8b94333. The failed source is in research/diagnostics/obsolete-mesh.txt in the full checkpoint. The coefficient was regenerated, tested against the input formula and the sparse program rerun. Both integers now match the dense calculation byte for byte.
2. The threshold 1390 applies to the rounded window. The unrounded comparison admits 1393. This changes the sufficient bound and does not prove any denominator statement.
3. The first endpoint example used J=710. It missed the linear tolerance. The revised value 1410 satisfies the normalized and unnormalized bounds. Step 18 now specifies the extra exponent choice in the odd-odd case. Step 27 includes the all-length obstruction. The stronger finite dyadic cutoff is 693.
4. Development failures in Lean notation, coercions and large-power simplification were fixed before the clean build. The log parser originally omitted the valid propext-only case. The accepted output forms are now explicit. No project axiom was added.

## Status of the proof record

The compiled declarations and their exact types establish only the parts identified in records/claims.md. The application of arithmetic and analytic premises, the estimates for infinite sums, the descent and the interpretation of the prime predicate require the written arguments and external inputs. Additional exploratory memos are not relied on as proofs.
