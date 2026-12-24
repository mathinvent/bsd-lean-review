# F44. Review of the one-sided bound and the finite twist reconstruction

This is an internal self-review. The arithmetic growth conditions remain open.

## Arithmetic dependency and circularity checks

The direction giving the true upper bound uses the full leading formula only as a hypothesis for a necessary condition. In the reverse direction the critical fact is discreteness of the nondecreasing factorial-level orders. A cofinal bounded subsequence makes the orders stabilize and exhausts the torsion group. Equality of the lower moments is then forced independently from the estimates. Neither an exact rank nor the size of the obstruction group of the marked curve is used to establish its finite classification. The rank and basis in the universal statement are algebraic inputs. Equality with the analytic rank is a conclusion of the reverse implication when the stated energy condition is supplied.

For the finite classification S is a free positive integer. The proof does not put S equal to one on the strength of a narrow central-value enclosure. The use of S equal to one at actual levels requires previous Selmer exclusions. Hence sizes up to 3013 in this classification should not be counted as prime exclusions up to 3013. F43 alone gives those inputs through size 2542. The same argument extends to any new sizes at most 3013 for which the independent test of each relevant prime has passed. The finite test is deliberately different from the alternating approximants of F43. No numerical samples of a new twisted family are asserted.

The pair test uses first-layer orders whose exact divisibility holds without the finiteness of the full group. If both magnitudes are at most 245, division in (4) shows that along the two sequences the order divided by the index must converge to the same real number. A nonzero positive number leads to ratios between one and two, precluded by integral divisibility. A signed limit of zero is compatible with the marked coefficient, and the direct fixed bound then excludes any integer order at least two. This test cannot by itself certify the absolute leading equality.

## Analytic and numerical checks

Equation (1) is a distance estimate. If p is the shortest correction of the true function H to the affine space of prescribed jets and samples, its norm is not necessarily the difference of the two minimum norms. The proof uses both triangle inequalities. Vanishing at every node gives the exact isometric Blaschke divisibility required to identify the correction. The sign in the correction jet is positive in \(c_4-\Lambda S+D_m c_2\), since the logarithmic derivative of the product at zero is \(-D_m\).

For the marked density the inequalities \(e^{10}>21000\), \(e^3>18\) suffice for the two cutoffs in §4. The coefficient sum is bounded by \(2\int |h(u)|e^u\,du<42A\), and \(\sum|c_j|^2\le\sup|c_j|\sum|c_j|\). Paired node products lie between \(4/25\) and \((181/450)^2\) by expanding about the midpoint. The endpoints of the classification rely on the following integer budgets suitable for formal checking.

* \(4\cdot42\cdot7000^2<91000^2\), \(5905>24\cdot246\).
* \((2+3\cdot3013)5^{3013}<2^{3013}10^{1203}\).
* \(200000\cdot181^8<244\cdot450^8\).
* \(6(13/9)/(19/225)<103\), \(103<128\).

The code energy44.py checks the constants and compares the Gram minimum on zero sample data with the exact Blaschke correction norm for three test jets and sizes 2 through 21. It also checks the norm inequality after inserting a nonzero polynomial with a zero initial jet. These are exact rational controls. They yield no information on the missing uniform estimates for the actual curve.

## Scope of the twist argument

The separation matrix uses different good primes for every rival at a fixed target. Reusing a factor can invalidate the factorization into first moments. The factors are fixed before passing to large X. Deletion is simultaneous across the list, justified by the finite family second-moment estimate. Cramer's rule gives the inverse bound after deletion. The robust minimization result only requires correct observations on retained columns. It never infers accuracy of a clipped quantity merely because it is small.

In the first moment the factor for a single insertion is the one for a square insertion times \(a_\ell/(\ell+1)\). A missing denominator would change the diagonalizing weights. For a negative fundamental discriminant \(d\equiv1\bmod8\), \(|d|\equiv3\bmod4\), so the sign from reciprocity in \((|d|/h)\) cancels the one in \((-1/h)\) at odd h. The sieve therefore sees \((h/|d|)\). The division of the real period by \(\sqrt{|d|}\) uses a real integration cycle depending on the sign. It does not set the periods of positive and negative twists equal.

The finite list method reconstructs the analytic side by low-rank data and analytic reference functions. Even a perfectly conditioned matrix would not transfer the rank-zero formula to higher-rank curves, because the period, regulator, and obstruction factors have no established linear law in this interpolation. The arithmetic version for arbitrary non-CM curves retains the extra low-corank inputs explicitly. The §§2–6 norm criterion itself is independent of those inputs and the reconstruction.
