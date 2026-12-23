# Corrections and scope of the release

* A draft of the two-direction proof reversed restriction and corestriction. The corrected version in the tame note and the review use restriction to identify the lower group in invariants and the norm for restriction after corestriction. See the detailed argument before using the transfer identity.
* The calculation was expanded from the F36 template of twelve rows to twenty. The count check and stopping prime were updated. References to 1279 or 1283 in early working notes refer to the preceding boundary. The new first unexcluded prime under the same criterion is 1439. The coarse finite range in the local draft was sharpened in the review and in Step 8. The closer upper example is a paper argument. The Lean example uses 8 times 10^1687.
* The F36 name finiteWindow is preserved. Its F37 counterpart is strictWindow. Two individual checks initially lacked the filter namespace for Tendsto and atTop. Their explicitly qualified versions passed on rerun. No mathematical statement changed. The two corrected results are also recorded in formal/fix.jsonl. The combined report passed with the open namespaces.
* The initial disk average has a different clamp and rate. The final version uses the square-root clamp and kappa equal to 63/8. The prime-square correction and the extra factor A in the completed derivative must both be retained.
* The integer arrays, bin sums, finite probability law and scalar implications have different scopes. The exact input arrays do not prove the modular-symbol interpretation. The integer certificate does not prove that the Euler list and exponential enclosures represent the curve in Lean. The report of 696 statements must not be presented as a formal verification of the paper.

# F37 independent analytic review

I find the positive-average argument (A)–(C) in check-general37 sound on the initial raw count hypotheses. The separate script mellin.py gives a second, stronger certificate. In particular no quadrature theorem is needed for (C) if this bin certificate is used. I retain the marked conductor, modularity, sign and raw count as inputs. No argument below proves that the arithmetic average tends to zero.

## The integrated kernel and all higher coefficients

Put \(A=\sqrt{32}\cdot7585/(2\pi)\), so \(6800<A<7000\), and distinguish
\[
 F(s)=A^s\Gamma(1+s)L(E,1+s),\qquad
 \Lambda(1+s)=A F(s).
\]
For \(x=e^t/A\) let
\[
 H(t)=\sum_{n\ge1}\frac{a_n}n e^{-nx},\qquad
 h(t)=-H'(t)=x\sum_{n\ge1}a_n e^{-nx}.
\]
The Fricke relation makes h even. Mellin transformation then integration by parts on the positive half-line give
\[
 F(s)=2\int_0^\infty h(t)\cosh(st)\,dt
     =2H(0)+2s\int_0^\infty H(t)\sinh(st)\,dt .
\]
These equalities hold for every complex s by analytic continuation and rapid decay on that half-line. In particular \(2H(0)=F(0)\), irrespective of central vanishing. The coefficient of \(s^{2m}\), for \(m\ge1\), is \(2\int H(t)t^{2m-1}\,dt/(2m-1)!\). The integral is over \(t\ge0\).

I regenerated all 60,001 stored entries including \(a_0=0\) directly using the coefficient routine, confirmed equality to euler.txt, and regenerated all 80 lower bounds. I also reran the different 40,000-term implementation in check-general37 and confirmed exact equality of its overlapping coefficients and its reported output. The direct point-count formula for \(p\equiv1\bmod4\) sums the nonzero inputs in opposite pairs, since \(-1\) is a square. For \(p\equiv3\bmod4\) the two contributions cancel. The divisor recurrence gives the Euler coefficients by induction, with zero coefficients on all multiples of the four additive primes. The general bound \(|a_n|\le \tau(n)\sqrt n\le2n\) suffices for the tails.

For the script exponential enclosure, after the term of degree 80 the sum of further terms relative to that term is at most \(10/(81-10)<1/6\). All input exponents lie in the asserted interval. Successive outward rounding therefore bounds x throughout the bin and \(e^{-x}\) between qlo/B and qhi/B. The integer update bounds \(B e^{-nx}\), and floor division by n is a lower rounding even on negative inputs. The remaining absolute tail after L indices, in units of B, is at most \(2\cdot\mathrm{hi}\cdot\mathrm{qhi}/(B-\mathrm{qhi})\) by the geometric series. Thus \(1000H(t)\ge v_i\) on the entire ith bin. At \(t\ge10\) we have \(x>3\), so \(H(t)\ge e^{-x}-2e^{-2x}/(1-e^{-x})>0\).

Write \(H_+=\max(H,0),\ H_-=\max(-H,0)\). The checked integer sums give
\[
 \int_0^6 H_-t^3dt\le \frac{3088101335}{16384000},\qquad
 \int_6^{10} H_+t^3dt\ge\frac{13352096991}{16384000},\qquad H(t)\ge0\quad(t\ge6).
\]
The denominator is \(4\cdot 1000\cdot8^4\). For every real \(j\ge3\), multiplying by \(t^{j-3}\) bounds the difference from below by \(6^{j-3}\) times the difference of these bounds. Consequently
\[
 [s^4]F(s)\ge\frac{10263995656}{49152000}>208,\qquad
 [s^4]\Lambda(1+s)>1\,419\,000,
\]
and every even coefficient of degree at least four is positive. The claimed million bound pertains to the full completion, not the shifted function F with the factor A removed. There is no lower-derivative vanishing hypothesis for these conclusions. They imply analytic order at most four, leaving order two possible in the presence of known central vanishing.

## A wider region without Poisson summation

For the entire removable quotient
\[
 D(s)=\frac{F(s)-F(0)-s^2F''(0)/2}{s^4}
\]
one has the stronger bound
\[
 \boxed{\Re D(\sigma+i\tau)>18 \quad
             (0\le\sigma\le1/2,\ |\tau|\le1/5).}
\]
In particular if the analytic rank is four then the marked L-function is nonzero in this rectangle away from zero shift. To verify, Taylor's integral remainder for \(\sinh\) gives
\[
 D(s)=\int_0^\infty H(t)t^3 I(st)\,dt,\qquad
 I(z)=\int_0^1(1-v)^2\cosh(vz)\,dv=\frac{2(\sinh z-z)}{z^3}.
\]
For real \(a\ge0\), \(I''(a)/I(a)\) is nondecreasing. It is the mean of \(v^2\) under density proportional to \((1-v)^2\cosh(av)\), and its derivative is the covariance with \(v\tanh(av)\). Both functions increase, so the covariance is nonnegative by the independent-copy identity. At 6 the ratio equals
\[
 \frac13+\frac{1-e^{-6}}{\sinh 6-6}<\frac7{20}.
\]
Thus for \(0\le t\le11\) the inequalities \(1-y^2/2\le\cos y\le1\) give
\[
 (1-7t^2/1000)I(\sigma t)
 \le\Re I(st)\le I(\sigma t).
\]
The lower factor is positive here and is at least \(3/10\) up to 10. On the negative part before 6 use \(I(\sigma t)\le I(6\sigma)\). On the positive part from 6 through 10 reverse that inequality. The integrand from 10 through 11 is nonnegative. Since \(I(6\sigma)\ge1/3\), the resulting lower bound through 11 is
\[
 \frac{(3/10)13352096991-3088101335}{3\cdot16384000}>18.66 .
\]
For \(t\ge11\), \(x=e^t/A>8+8(t-11)\) since \(e^{11}>56000\) and \(A<7000\). Also \(|H(t)|\le3e^{-x}\), \(t^3|I(st)|\le t^3I(t/2)\le16e^{t/2}\). The absolute tail is at most \(48e^{5.5-8}/7.5<0.54\), proving the claim. These elementary exponential bounds also follow from the series for e.

This improves the derivative-based strip estimate in check-general37 and avoids the need to assume RH or certify individual zero ordinates. Its numerical inputs are precisely the signed moment bounds of mellin.py.

## Audit of the positive averages and a smaller choice of scale

The following modification of the proposed parameters is available. It keeps the clamp exactly as in check-general37 and takes
\[
 c=\tfrac18,\qquad b=1-e^{-16},\quad
 s(w)=2+c\log(1-bw),\qquad \kappa=\tfrac18(e^{16}-1).
\]
Here \(s(0)=2\). On the open unit disk \(\Re s>0,\ |\Im s|<\pi/16<1/5\). The wider rectangle above plus the absolutely convergent Euler product for \(\Re s>1/2\) therefore prove disk nonvanishing on analytic rank four for these parameters.

For a much smaller scale one may instead take
\[
 s(w)=\tfrac18\log(64-63w),\quad
 s(0)=\tfrac18\log64>1/2,\quad b=63/64,\quad
 c=1/8,\quad \kappa=63/8.
\]
In the measure replace \(e^{-2u}\) by \(e^{-s(0)u}\) and in f replace the upper clamp y by \(\sqrt y\). This preserves all the conclusions of (A)–(C). The altered clamp is eventually inactive on the baseline because the raw count gives \(f_0=o(\sqrt y)\) by Hasse and \(\sum_{p\le y}p^{-1/2}=O(\sqrt y/\log y)\) by the elementary prime-count upper bound and partial summation. Thus \(f=O(e^{u/2})\) and \(f-f_0\ge\min(2\log s_y,\sqrt y/2)\) eventually. The disk has the same imaginary bound, contains the real interval \((0,s(0)]\) in its image, and the rest of the positive axis is covered by absolute Euler convergence. This choice avoids an enormous \(\kappa\). The arithmetic cost of the original levels themselves remains large.

Here are my checks for either form, also valid with the original parameters of check-general37. I use the raw asymptotic, the prime square correction of [Sheth (4.1)](https://arxiv.org/pdf/2312.05236) and Mertens as in general37. No hypothesis on other zeros is needed for that correction. Set \(S(u)=\sum_{2\le n\le e^u}\Lambda_E(n)/(n\log n)\), \(B=t_{\rm tors}^2/(\Omega C R)\) and \(r=\operatorname{rank}E(\mathbf Q)\). In the notation of the review,
\[
 f_0=-\log 2-2\log B-2r\log M_y-2\sum_{p\le y}\log U_p+o(1)
     =-2S(u)-2r(\log u+\gamma_{\rm E})-2\log B+o(1).
\]
Here the extra prime squares contribute \(-\tfrac12\log2\) in the prime-product logarithm. In particular there is no factor of two left in the Laplace numerator. For \(\Re s>1/2\), the transform of the main expression is
\[
        G(s)=\frac{-2\log L(E,1+s)+2r\log s-2\log B}{s}.
\]

The generating function of the positive measures is \(\kappa e^{-s(w)u}du\). Their mass is \(1+O(\rho^{-j})\) for some \(\rho>1\) since the sole pole of \(\kappa/s(w)\) in \(|w|<1/b\) is at 1 with principal part \(1/(1-w)\). On any fixed bounded u interval the densities decay uniformly and exponentially by Cauchy estimates with a slightly enlarged disk. The error in \(f_0\) above is locally integrable including zero and vanishes at infinity, so its integral is \(o(1)\). At a sufficiently small positive \(q<1\), \(s(q)\) exceeds the exponential growth exponent of the clamped functions (1 or \(1/2\)). The bound \(\kappa q^{-j}e^{-s(q)u}\) controls all discarded tails \(u>j^2\). This also proves positive initial convergence radius for the transforms. Consequently \(T_j^{(0)}=a_j+o(1)\), with \(a_j=\kappa[w^j]G(s(w))\).

Under the open-disk condition the central leading coefficient \(L^*\) is positive by continuity along the positive ray. The logarithm of \(L(E,1+s(w))/s(w)^{r_0}\) extends to a slightly larger disk after factoring all noncentral unit-circle zeros. The branch is fixed by the real axis. Near w equal to 1 the only principal terms contributing nonvanishing coefficients are
\[
 \frac{-2\log(BL^*)-2(r_0-r)\log\kappa-2(r_0-r)\log(1-w)}
      {1-w}.
\]
Indeed \(s(w)/(\kappa(1-w))\) is analytic and nonzero in the larger disk and equals one at 1. The remaining central logarithm times an analytic function has coefficients tending to zero. At any other unit root \(\xi\), subtraction of the value at 1 in \(\log(1-w/\xi)\) before division by \(1-w\) leaves coefficients tending to zero by the convergent series \(\sum \xi^{-k}/k\). Thus (A) has the correct signs and harmonic shift. In the finite case the clamp is eventually inactive and the obstruction group shifts the mean by \(2\log\#\Sha+o(1)\), since the total mass tends to one.

### A stronger one-sided converse

A uniform upper bound on \(T_j\) alone already implies the disk condition, finiteness and \(r_0\le r\). No lower bound is needed for these three conclusions. Put
\[
 d_j=\int_0^\infty (f-f_0)_+\,d\mu_j.
\]
The compact-interval and tail estimates show \(T_j=a_j+d_j+o(1)\), since \(f-f_0\) is eventually nonnegative. Choose a fixed M with \(a_j+d_j\le M\) for all j, including the finitely many initial terms. Then \(b_j=M-a_j\ge d_j\ge0\), and near zero
\[
 \frac M{1-w}=\kappa G(s(w))+\sum_{j\ge0}b_j w^j.
\]
If the first real zero before 1 occurred at or before the positive convergence radius of the series, \(G\) would tend to positive infinity on approach from the left. This contradicts the identity by nonnegativity. If the radius were less than 1 and strictly before any real zero, the right-hand series would extend analytically there, impossible for a nonnegative series of finite radius. For this last fact one may Taylor-expand at a nearby smaller positive point and use monotone convergence to obtain convergence past the radius. The real-interval identity continues along the zero-free segment independently of any off-axis zero. Hence the series is analytic on the open unit disk, and exponentiating the continued logarithm proves disk nonvanishing there.

Equation (A) now gives \(d_j=O(1+\log j)\). The first and second moment generating functions of the measures are \(\kappa/s(w)^2\) and \(2\kappa/s(w)^3\). Their principal parts at 1 give normalized mean \(j/\kappa+O(1)\) and variance \(O(j)\). Thus the mass of \(u\ge j/(2\kappa)\) tends to one. Use the lower bound \(\min(2\log s_y,\sqrt y/2)\) on \(f-f_0\), also valid eventually in the original version, with \(j=\lceil 2\kappa\log y\rceil\). Monotonicity gives \(\log s_y=O(\log\log y)\). An infinite primary part gives growth at least \(3\log X_y-\log p\) eventually. Infinitely many nonzero primary parts give growth at least \(2\log X_{y-1}\) along first inclusion indices. Both contradict the estimate. Finiteness follows, then (A) gives \(r_0\le r\) from the one-sided bound.

In fact (C) on the marked curve can be stated with only \(\limsup_{j\to\infty}T_j=0\). This gives the upper bound just used, and if \(r_0<r\) then \(T_j\to-\infty\), excluded by this limsup. With equality of ranks the sequence converges to \(2\log(\#\Sha/W)\), forcing the formula. Conversely full BSD gives the disk condition by the integrated-kernel bound and hence \(T_j\to0\). If rank four is already assumed, one even has \(\liminf T_j=0\) as an equivalent condition. In that case disk nonvanishing is known, \(a_j\) converges and infinite Sha would force \(d_j\to+\infty\) by the escaping mass and monotonicity. No estimate forcing these uncentered bounds or limits is established.

## Check of the separate quadrature in check-general37

The original real-axis argument is also valid. On the lines of imaginary part \(\pm\pi/4\), for nonnegative real part u, write \(x=e^z/A\). Then \(2|x|\sum n e^{-n\Re x}\le 2|x|/(\Re x)^2=4A e^{-u}\), and h is even throughout the strip by analytic continuation. The factor on the real line is \(2A\). The fourth-order remainder kernel there is \(z^4\int_0^1(1-v)^3\cosh(vsz)\,dv/6\). Thus the derivative bound \(4A\cdot120\cdot64/24<9\cdot10^6\) is valid on the whole vertical strip with real part between 0 and \(1/2\). The contour shift for mesh \(1/8\) costs \(e^{-4\pi^2|k|}\) at integer frequency k. The shifted integral bound \(10^8\) and total error \(10^{-6}\) are conservative. At \(u\ge14\) the tail has the asserted positive sign since \(e^{14}/7000>150\).

The 40,000-term tail estimate is \(2x\int_N^\infty t e^{-xt}\,dt=2(N+1/x)e^{-Nx}\) when \(Nx>1\), as checked at every node. Lower Horner evaluation uses the upper exponential endpoint exactly when the current lower value is negative. After the last factor of x, using this lower value with the smaller kernel if positive and larger kernel if negative is valid by monotonicity of the pointwise minimum in the coefficient. The printed output \(200840767,\ 13845\) means lower sum \(200.840767\) and tail cost at most \(0.013845\). This confirms the stated \(D>199\) on the real segment. My checks used exact local Python arithmetic. Neither that code nor the transform proof has been verified in Lean here.


# F37 review through Step 5

Revision `51449677b53162dec8317bbfb81d864c7db071319ea8ce1a6ddb179bcdac8d49`. Internal cumulative review, with later corrections tracked separately.

- Step 1. The F30 window is used only under the rank hypothesis. The general finite inequality quantifies over a displacement.
- Step 2. Nearest-integer distance is strict. The frequency changes sign when the two draws are interchanged.
- Step 3. At either zero of f the mass is zero. The cubic estimate gives a positive denominator after averaging.
- Step 4. The absolute value on d is harmless inside cosine. There are two draws each of length 10K.
- Step 5. The central zero is treated before geometric division. The sign change uses conjugation.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

# F37 review through Step 10

Revision `d8ca1cc9c048f2ff745f3cc22c573cbc3637bd8154c41a614f90c892bd5d0dfc`. Internal cumulative review, with later corrections tracked separately.

- Step 6. At the removable zero use g(0)=1. The estimate is uniform in the modulus.
- Step 7. Both lower bounds use a positive factor before taking powers.
- Step 8. Near the upper endpoint the exact rational comparison in parabola carries the strict margin. Small integers use both waves.
- Step 9. The inverse requires the lower bound on expected mass. An abstract displacement cannot disprove an assertion about the actual period ratio.
- Step 10. The support prime exceeds two. The displacement bound is a hypothesis here. Cofinality must involve both m and K.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

# F37 review through Step 15

Revision `279fc588a606e1b8f300d2723e86139b90ebac65301f9c931f6e51caa15247d0`. Internal cumulative review, with later corrections tracked separately.

- Step 11. The grid error is in grid units. The modular integral identification remains external.
- Step 12. All arrays and 4 by 4 determinants were regenerated. The computed ratio alone cannot imply the general comparison.
- Step 13. The pairing gives the square lower bound only for a finite nontrivial group. Divisible parts are untreated by it.
- Step 14. The numerator is prime to 2D. The valuation correction in inversion is at most twice the log radical of n.
- Step 15. The singular deformation respects absolute bounds. Only the specified norm obstruction is concluded.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

# F37 review through Step 20

Revision `b04e0d40a9b05e54a646df27e37a0a8547bcb16a261abd9e7bb07aa2aefa8c14`. Internal cumulative review, with later corrections tracked separately.

- Step 16. The shifted F differs from the standard completion by a positive factor A. Fricke and conductor are inputs.
- Step 17. Independent coefficient tables and the independent quadrature agree where comparable. Bins give rigorous lower bounds under the Euler model.
- Step 18. Positivity does not establish any lower-order vanishing. The completion factor is restored for the numerical bound.
- Step 19. The tilted probability density is positive. The covariance derivative uses its normalizing derivative as well.
- Step 20. The negative portion before six is charged at the larger weight. Division by the central power in applications is conditional on rank.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

# F37 review through Step 25

Revision `ff27d3b566b5d019ee989657aba660efedd2fff57d1cb3fc3213b7fb31b598b1`. Internal cumulative review, with later corrections tracked separately.

- Step 21. Only the raw F36 count equations are imported. The unconditional branch does not import the dyadic hypothesis.
- Step 22. The extra log two cancels the factor one half. Euler convergence starts at real shift strictly above one half.
- Step 23. The rising factorial is positive. The upper clamp still dominates the baseline eventually. Initial log singularities are integrable.
- Step 24. The marked rectangle controls the part of the closed disk where the Euler product alone is insufficient. The central quotient uses an explicit assumption.
- Step 25. An escaping positive measure suffices even for unbounded excess by arbitrary fixed lower cutoffs. No prime exclusions are used here.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

# F37 review through Step 30

Revision `86c1648a2b996e06f95592a2cfbf307e278850d86ab0988fac2489d1726d5252`. Internal cumulative review, with later corrections tracked separately.

- Step 26. The positive series has positive radius by convergence near zero. The contradiction uses the upper bound before continuation.
- Step 27. The finite generation of each primary dual follows from finite Selmer groups. The first-inclusion argument does not require a density of support primes.
- Step 28. The converse uses Step 20 on the rank-four branch. The forward direction only needs the one-sided continuation argument and the raw count.
- Step 29. Only the numerical dimension implication is in Lean. The zero-line assumption pertains to the separate concentration route mentioned in Step 28, not the dimension deduction.
- Step 30. No estimate for the uncentered target is inferred from a centered one. The formal list does not cover the analytic and arithmetic proof chain.

Scope includes the preceding steps on which this block depends. The named external inputs are retained as premises. The final scope table, numerical replay, axiom checks and layout comparison accompany this record.

