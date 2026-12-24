# F45. Review of integer sampling and finite identification

## 1. Circularity and the inherited arguments

The F44 norm proof uses two triangle inequalities between the shortest matching series and a shortest correction to the true series. It does not equate the difference of their norms to the norm of their difference. The range of the finite Blaschke product consists precisely of series vanishing at the nodes. Evaluation at each node in the open disk is continuous and the finite Gram matrix is invertible by the Vandermonde determinant. In F45 the nodes approach the unit circle as the sample count grows, but each minimum is taken over a finite list strictly inside. The constant in the correction estimate depends on the norm of the true function and is independent of the Gram condition number.

The true function satisfies the proposed arithmetic jet only in the forward direction under full BSD. The implication from a bounded subsequence uses the exact computed minimum and the independently proved parity relation, with no assumption about the order of vanishing. In particular the term of degree \(r+1\) of the uncompleted series in the new variable is generally nonzero. It must be prescribed as \((r+\gamma_{\rm Euler}-1-\log A)\Lambda S\). Omitting the derivative of the multiplier, or using the completed series at unbounded positive integers in place of the bounded function, would invalidate the estimate.

The general orders are nested factorial levels. Merely counting the first layers cannot give the full order of an arbitrary finite group. For the marked data the conclusion is vanishing, and every nontrivial torsion group contains an element of some prime order. This is why the shortening works only with the extra marked bounds. Even dimension uses F44 and its prior inputs, not an assumption that the base group is finite. Without the evenness input the marked threshold between \(1\) and \(2713^2\) would need modification.

## 2. Independent algebra and scale checks

For \(x_i=i/(i+1)\) the difference is \(1/i+1/(i+1)\), giving the stated \(D_m\). The power series used in the correction consists of factors \((1-x_i w)/(1-w/x_i)\), so the logarithmic derivative has coefficients \(s_j=\sum(x_i^{-j}-x_i^j)\) with a positive sign. In particular
\[
 d_2=(D^2+s_2)/2,\qquad d_3=(D^3+3Ds_2+2s_3)/6,\qquad
 D d_2-d_3=(D^3-s_3)/3 .
\]
The leading coefficient in (4) is \(1/a!-1/(a+1)!=a/(a+1)!\), never zero at positive a. This avoids cancellation by the unknown order irrespective of its rate of growth. The norm in (5) grows only logarithmically after rescaling. For example replacing the cofinal hypothesis by \(U_m=O(\log m)\) would also allow a fixed nonzero leading discrepancy when the lower degrees and order are correct. The proven criterion needs the strict improvement, and \(U_m=O(1)\) suffices.

A second implementation keeps \(F\) and uses real nodes between \(3/5\) and \(2/3\). In the marked case divide F by \(z^2\), prescribe \(\Lambda S z^2\) through degree three, and use the same correction estimate with \(b=\prod x_i\). The last two coordinates are then exactly
\[
 X=\Lambda S-c_4-d_2 c_2,\qquad Y=D(\Lambda S-c_4)-d_3 c_2.
\]
Thus \(Y-DX=(D d_2-d_3)c_2\). Here \(D\ge5m/6\), \(s_3\le5m\), so \(D d_2-d_3\ge m^3/10\) for \(m\ge5\). Consequently a single cofinal \(b\sqrt{\mathcal E_m}=o(m)\) forces \(c_2=0\) and then the exact leading equality by the second coordinate and the discrete order. These coordinates apply to this completed, shortened version only. The integer-node proof uses (4) with the multiplier terms. The integer version's advantage is that the norm threshold is polynomial while the samples stay in the absolute-convergence region.

Numerical constant checks use
\[
 246(2713^2-1)=1,810,650,528>1,764,000,002=36\cdot7000^2+2.
\]
The bound \(10^{-1198}\) on the individual coefficients follows from \(4^5\cdot80\cdot10/81<10^5\). The correction is bounded by \(36\cdot10^{1170-1198}<10^{-25}\) even using the sum of absolute values. In the gamma product, each logarithmic correction is bounded above in absolute value by \((|z|/n)^2/(2(1-|z|/n))\). This justifies the bound for the reciprocal gamma factor with a complex argument. An independent finite rational control checked the harmonic sum and the cubic identity for the first 50 integer-node lists, and the coefficient bounds in degrees one through nine. It used only the recurrence in (3). No actual elliptic sample count of size \(10^{10^{389}}\) was evaluated. That range is the result of an inequality on inputs, not an asymptotic claim or an extension of the prime exclusions.

## 3. Finite-list checks

For the period argument, the point supplied to the analytic subgroup theorem can be taken nonzero by dividing the period vector by three. Only a positive-dimensional subgroup is required, and the rational hyperplane contains the Lie algebras of all of its Galois conjugates. There is no need to assume that the conjugates themselves contain a chosen complex logarithm. The connected subgroup they generate is defined over the rationals. Minimality over the rationals, rather than over an algebraic closure, makes the projection argument valid for twists as well. Rational isogeny gives the reverse implication by prime-degree factorization. This argument recognizes the isogeny class of the analytic series. It does not identify arithmetic invariants such as the regulator within that class.

The second method uses only the distinction of rows in the unscaled first-moment argument of F44 general44 §7. It requires neither a bound on the inverse nor an effective starting scale. Nonzero versus zero candidates use different logic. At a positive value the perfect alternating pairing bounds the exponent of the primary group by the square root of its order, and a maximum-order element with a partner gives the lower bound at the queried depth. At zero the proof needs positive corank only at the selected prime. Assuming a zero value has positive Mordell–Weil rank would be unjustified here. A single prime chosen in advance need not divide any entry distinguishing two rows, so the prime is chosen after isolating their square candidates.

The two finite identifications do not constitute a solution of the analytic comparison. In particular a successful period identification cannot be substituted for a proof that the leading coefficient divided by the regulator is a rational period multiple. No passage from the finite window to a cofinal bound has been established.

## 4. Check on the scalar shortcut

In general45 (7) use the variable s in the right half-plane before the disk change. The multiplier derivative at zero is \(\mu\), without the additional r from the disk substitution. The auxiliary pole at \(-2\) is outside the strip. Both vertical integrals converge absolutely, including when \(r=0\), and the shift crosses only zero. The polynomial has bounded values on an unbounded real sequence only if it is constant. Here the order variable is first clipped to a bounded nondecreasing integer sequence, so the argument indeed concerns one fixed polynomial. The general clip exceeds a necessary analytic maximum and does not presume finiteness. At the marked clip, order two is ruled out by the inherited fourth-coefficient bound, so first layers suffice. Formula (8) is an unproved arithmetic upper bound, even though the error estimate (7) is unconditional on the analytic inputs. Neither the finite enclosure nor the availability of elementary summands justifies a limit.
