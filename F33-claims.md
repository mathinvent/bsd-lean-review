# F33 · Claim ledger

Each link opens a Lean theorem at its source line. An entry marked “Paper” has no new F33 Lean subclaim. Even where a theorem is linked, the mathematical interpretation and the listed hypotheses require review. See the [paper](BSD-F33-Validation.pdf) and [review guide](F33.md).

| Step | Topic | Lean subclaims | Scope and limitations |
| --- | --- | --- | --- |
| 1 | The comparison to be proved | Paper | The marked comparison is a target. The window is conditional on analytic order. |
| 2 | An arithmetic family | Paper | Discriminants and signs require the twist root number formula. |
| 3 | Finite Selmer factors | [thresholdSubstitution](F33/PaperAudit/Transform33.lean#L31) | Abstract threshold decision only. Corank and Kummer are mathematical inputs. |
| 4 | Uniformity of the substitution | Paper | The bound applies uniformly for sufficiently large m. Rank zero is external. |
| 5 | Signed split projection | Paper | The transform is defined before any rank conclusion. |
| 6 | The two parity moments | [localParity](F33/PaperAudit/Transform33.lean#L8) · [splitProjector](F33/PaperAudit/Transform33.lean#L14) | Local identities only. The family first moment is external. |
| 7 | Moving the smooth weight | Paper | The moving-weight argument and density require analysis. |
| 8 | The main term | Paper | Power saving and coefficient size on paper. |
| 9 | Removing the apparent Euler bias | [eulerCancellation](F33/PaperAudit/Transform33.lean#L20) | Leading polynomial cancellation only. No Euler convergence in Lean. |
| 10 | A contour reaching the center | Paper | Shrinking contour, polynomial growth and inverse estimates on paper. |
| 11 | Taking the derivative | Paper | Only the first nonzero entry is identified with the corresponding derivative. |
| 12 | A rational fourth tensor | Paper | Rational tensor target evaluated given analytic order four. |
| 13 | Exact recovery by rounding a different ratio | [traceRecovery](F33/PaperAudit/Transform33.lean#L25) · [nearestTrace](F33/PaperAudit/Transform33.lean#L85) | Cancellation identity and uniqueness of integer rounding. The uniform threshold is on paper. |
| 14 | Consequences for the universal samples | Paper | Exact finite sample substitution. No length bound on positive runs. |
| 15 | Removing all lower-order contamination | Paper | Cauchy estimate on a fixed disk. Does not prove central vanishing. |
| 16 | Ten numerators | [perturbFour](F33/PaperAudit/Transform33.lean#L47) | Four-factor telescoping only. Canonical height and basis on paper. |
| 17 | A simultaneous local bound | [regulatorPrecision](F33/PaperAudit/Transform33.lean#L52) | Natural-number valuation budget only. Formal logarithm and sigma equation on paper. |
| 18 | Gaining precision without an extra factor of $p$ | [filterStep](F33/PaperAudit/Transform33.lean#L80) | One dilation identity. Real coefficient bound on paper. |
| 19 | Why the denominators cancel | [gaussianStep](F33/PaperAudit/Transform33.lean#L100) | A rational recursion identity only. The Gaussian count and inverse series are on paper. |
| 20 | Independent integer checks | [determinant7](F33/PaperAudit/Finite33.lean#L15) · [determinant11](F33/PaperAudit/Finite33.lean#L18) · [determinant19](F33/PaperAudit/Finite33.lean#L21) · [determinant23](F33/PaperAudit/Finite33.lean#L24) | Kernel evaluates expanded integer determinants. Numerator construction and interval proof outside Lean. |
| 21 | What must be identified | Paper | Normalization of the two roots defined only with a nonzero regulator pair. |
| 22 | Matching interpolation | Paper | Interpolation, growth and central vanishing are source-dependent. |
| 23 | Matching the splitting | Paper | Splitting and augmentation convention require the cited height comparisons. |
| 24 | What the lattice determines | Paper | Finite-primary case uses the CM main conjecture theorem and the stated BKS specialization. No real identification. |
| 25 | Guarding the finiteness premise | [adjugateOne](F33/PaperAudit/Transform33.lean#L57) · [adjugateTwo](F33/PaperAudit/Transform33.lean#L62) · [supportCriterion](F33/PaperAudit/Transform33.lean#L112) | The adjugate and kernel are verified. The infinite case and order formula are on paper. |
| 26 | The second lift | [localNormImage](F33/PaperAudit/Transform33.lean#L166) · [liftedKernel](F33/PaperAudit/Transform33.lean#L151) | Abstract norm and lift calculations. Local cohomology identifications remain on paper. |
| 27 | Exact obstruction | [globalAdjustment](F33/PaperAudit/Transform33.lean#L127) | Abstract annihilators given self-duality and double orthogonality. Poitou-Tate and CM descent remain external. |
| 28 | Variation of the symmetric matrix | [commutatorCoordinate](F33/PaperAudit/Transform33.lean#L67) | One central coordinate identity. The field construction and distribution are proposed proofs. |
| 29 | The same scalar in different directions | [cyclotomicFactor](F33/PaperAudit/Transform33.lean#L107) · [proportionalForms](F33/PaperAudit/Transform33.lean#L72) · [at1019](F33/PaperAudit/Finite33.lean#L12) · [bound1019](F33/PaperAudit/Finite33.lean#L27) | Omission algebra, conditional proportionality, moment row and squared bound. The prime exclusion uses only F31 and the row. The new density theorem is separate. |
| 30 | The base comparison | [absoluteLimit](F33/PaperAudit/Transform33.lean#L39) | Limit algebra only. The inequality and denominator estimate are targets. No assertion of BSD. |
