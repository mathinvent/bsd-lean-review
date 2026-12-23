# F37 independent review of the local track

## Findings

I checked the formulas against F18 Steps 1–5 and 9, F33 Step 16, F34 Steps 16–20 and F36 Steps 1 and 6–10. No substantive numerical or arithmetic defect was found. I used the earlier real and finite evaluation theorems with their original dependencies. This review does not independently certify the arithmetic interpretation of the finite observations or the analytic rank. The enhancements below leave the actual absolute coefficient open.

* The doubling estimate uses four times the error \((\log2)/6\) in F18 (1). Even n ensures the doubled numerator is positive and prime to \(2D_0\). For a prime dividing it, \(j=\operatorname{ord}(\bar P)/2\) has the full two-part of n. At odd good primes the formal logarithm has higher terms of valuation strictly above that of the parameter, also at 3. Translation by T inverts the abscissa up to a unit. This proves the valuation formula without needing to bound possible high multiplicity of primitive prime divisors.
* Möbius summation uses \(\sum_{k\mid b}\mu(k)v_\ell(b/k)={\bf1}_{b=\ell^u,\ u\ge1}\). The constant valuation term remains only at \(b=1\). Extra terms therefore sum to at most \(2\sum_{\ell\mid n}\log\ell\). The primitive prime lower bound requires \((\sqrt2-1)\sqrt q>\sqrt2+1\), so already \(q\ge34\) suffices. The odd Euler product is \(8/\pi^2>0.81\) using \(\pi<3.142\).
* In the singular deformation the diagonal ratios give a generalized eigenvalue \(>4/5\), so \(1-1/\lambda\in(-1/4,1)\). No sign restriction on B is needed. The group-ring conclusion applies to the specified degree-four initial forms.
* The rational grid modulus divides \(q-1\), hence a q-power denominator is one in every selected residue field. The normalized point entries have perturbation \(O_E(q^{-3})\) by the height bound. Summation of q fourth-power errors costs \(O_{E,\epsilon}(q^{-3/2+\epsilon}\log^4 q)\). Nonzero reduction of the determinant excludes rational zero.
* For the finite margin \(f\) has minimum \(-9/16\) at \(-1/4\) and maximum 1. Thus the denominator bounds give exactly \(8/27\) times the first power below, and four times it above since \(g_2/g_1=|\cos(\pi\delta)/\cos(\pi\delta/M)|\le1\). With \(\pi<22/7\) the claimed upper bound on u follows from \(5.713783<5.72\) in units of \(10^{-846}\). The concave upper endpoint has coefficient \(\sqrt{70}-8.015>0.35\) in units of \(10^{843}\). The Taylor upper bound uses \(\frac{3.14^2}{6}(1-1021^{-2})(1-10^{-6})>1.643\). The abstract failure coefficient checks as \(32.8(1.862)^2(8/100)=9.097523456\). Both \(1.862<11000/5905<1.863\) and the substantial strict gaps are correct.

## Stronger deformation with monotonicity, positivity and a positive determinant

For every fixed \(1\le c\le12\), along any sequence of admissible primes and residue data as in F34 Step 16 with \(q\to\infty\), the same finite quotients occur on rational additive characters \(L'\) for which
\[
 \frac{\log\ell}{20000}\le L'(\ell)\le\log\ell,\qquad
 L'(\ell)<L'(\ell')\quad(\ell<\ell',\ \ell,\ell'\ne q)
\]
on primes, the polarized matrix is positive definite and the real quotient converges to \(cW\). Every prime in the finite tensor supports has denominator dividing \(q^6\). Off the supports the denominators can be variable powers of q. This is a countertest within the larger family of evaluations, with all original arithmetic data fixed.

First put \(\theta=10^{-4},\ \xi=\theta/2\). For \(t\in[\theta,1]\) use the real character \(L_t\) assigning to \(\ell\ne q\), with \(x=\log\ell,\ b=\log q\), the value
\[
 \begin{cases}
 x&x\le \xi b,\\
 \xi b+(t-\xi)(x-\xi b)/(1-\xi)&\xi b<x<b,\\
 tx&x\ge b .
 \end{cases}
\]
This increases strictly in x, lies between \(\theta x\) and x, and depends affinely on t. For each of the ten points P write \(u_P=n^{-2}L_\theta(a_n(P))\). The primitive estimate of the local note and \(8/\pi^2>0.81\) show for all large q that
\[
        0\le u_P\le(0.19+\theta)h(P)=0.1901h(P).
\]
The part below q contributes at most \(0.19h(P)\), and the rest has weight \(\theta\).

For explicit verification the following two lists are ordered by \(1,2,3,4,12,13,14,23,24,34\), a pair meaning the sum of points. The first gives \(C(P)\) in F18 Step 4, the second integers k with \(h(P)<k/100\).
\[
\begin{split}
 C={}&(7073,4993,113,7601,9832241,7193161,266942245753,6281,768953,496295593),\\
 k={}&(455,438,248,459,817,801,1328,449,690,1013).
\end{split}
\]
I recomputed the six x-coordinates by the chord law as \(2809/16,14801/100,516961/5929,369/4,961/9,162729/1369\). The height inequalities follow by F18 (1) and the ten integer tests
\[
                 (2C^3)^{100}10^{30k}<271828^{6k}
\]
using \(e>2.71828\) by Taylor summation. For the off-diagonals use \(|u_{ij}-u_i-u_j|\le\max(u_{ij},u_i+u_j)\), where \(u_{ij}\) denotes the value on \(P_i+P_j\). The squared row norms of the matrix are bounded by \((1901/1900)^2 v_i/20000^2\), with
\[
 v_i=(38k_i)^2+\sum_{j\ne i}(19\max(k_{ij},k_i+k_j))^2,\quad
 v=(1455094974,1025250830,860761902,1601788046).
\]
The exact inequality \(1901^8\prod v_i<81\cdot1900^8\cdot20000^8\) proves by Hadamard that the determinant has absolute value below 9. This is below \(R/12\) by F18. These integer comparisons were checked directly.

At \(t=1\) the matrix tends to the positive definite height matrix and its determinant tends to R. For \(1<c\le12\) move from 1 toward \(\theta\) until the first occurrence of determinant \(R/c\). Continuity ensures a solution while remaining positive definite, since loss of positivity would first require determinant zero. For \(c=1\) use \(t=1\). In all cases the matrix entries are bounded and the determinant is bounded away from zero, so the least eigenvalue also stays bounded away from zero.

For these varying t the numerator still tends to \(L^{(4)}(E,1)/(96\Omega)\). For \(j\le q^\xi\) all its primes retain the logarithm. For \(q^\xi<j<q\) the weights of F34 Step 17 are \(O(q^{-2})\) since \(\xi\log q-\sqrt{\log q}\) eventually exceeds \((\xi/2)\log q\), and the exact Gaussian tail beats every power. Thus changing these arguments costs \(O_{E,\epsilon}(q^{-1/2+\epsilon}\log^4 q)\) using the F34 Step 19 coefficient bound. This is an asymptotic statement and the onset may be extremely large.

Finally the relevant primes, including all primes below q and all factors of the ten numerators, number \(O_E(q^2)\) by the height bound. In descending order choose the greatest multiple of \(1/q^6\) in the required CRT class no larger than its target and strictly below the preceding assigned value, omitting the latter restriction initially. The spacing is \(D/q^6<q^{-5}\). Since the targets increase with the primes, the total downward error per prime is at most the number of primes times that spacing, hence \(O_E(q^{-3})\). This preserves the claimed lower bound and strict monotonicity. It perturbs all matrix entries by \(O_E(q^{-3})\) and the numerator by \(o(1)\) as in the original grid argument. For any unused prime, insert a value strictly between the two neighbors and strictly within its allowed bounds. Such an interval is nonempty by strict increase of both bounds and of the assigned values. Use just the existing lower neighbor for an unbounded gap. Rationals of q-power denominator with the given CRT value are dense, so this can be done successively. The finite evaluations are exactly as before. Strict monotonicity would be impossible with a common denominator on the entire infinite set by growth of the prime count. A common denominator on the tensor supports is sufficient.

The order condition here is on primes. Order preservation on all positive rational q-units would imply proportionality to the logarithm by comparing arbitrary powers of any two generators. Thus the stronger construction still does not address rigidity of the true logarithm.

## Removing the upper restriction on c on selected sequences

On the simultaneous translation and determinant-selection hypotheses of F33 Steps 26–29 and F34 Step 14 one may choose \(q\equiv3\bmod4\) with the additional conditions \(q\equiv1\bmod p\) at all odd primes \(p\le z\), for arbitrary growing z. Indeed the prescribed cyclotomic restrictions are compatible by CRT. They are abelian data, unchanged by the second derived translations that give nonzero determinants. Adjoining the extra cyclotomic fields does not destroy these translations, since a surjection of groups maps the second derived subgroup onto the second derived subgroup. This argument allows any growing finite lists D from that selection result. Chebotarev gives arbitrarily large q at each stage. No effective bound from F34 is claimed after enlarging the field.

Then \(n=q+1\) has no odd prime divisor below or equal to z. The primitive fraction is at least \(1-\sum_{j>z}j^{-2}-o(1)\), tending to one. Thus the contribution of primes below q to each normalized numerator logarithm tends to zero. In the construction choose \(t=c^{-1/4}\) for any fixed \(c\ge1\), \(\theta=t\), \(\xi=t/2\). The resulting matrix converges to t times the height matrix, with determinant \(R/c\) in the limit. The same rounding works, now with lower bound \((t/2)\log\ell\) on primes. This gives all fixed \(c\ge1\) on such sequences. Without the determinant-selection inputs the argument still applies to the real deformation alone along primes of those progressions by Dirichlet.

## Much tighter finite margin using only the real window

Let \(d=11000/5905,\ h=10^{-20},\ p=3.141592653589793238,\ l=7.6727648041259,\ u=7.6727648041260\), and
\[
 A=\frac{10}3(p+10^{-18})^2 d^2(1+h),\qquad
 B=\frac{10}3p^2 d^2(1-h)^4.
\]
Direct fraction comparisons, also suitable for Lean, give
\[
 A^2 l/10^5<1-2\cdot10^{-15},\qquad
 B^2 u/10^5>1+10^{-14}.
\]
The bracket \(p<\pi<p+10^{-18}\) follows by Machin's formula \(16\arctan(1/5)-4\arctan(1/239)\). I checked both rational inequalities using respectively 16 and 5 terms for the lower bound, 15 and 6 for the upper bound, by alternating series.

For \(r\equiv1\bmod M,\ M\ge1021,\ \delta\le d\,10^{-423}\), we have \(g_1\ge1-\pi^2\delta^2/6\) by the sine formula and \(1/(1-\pi^2\delta^2/6)\le1+h\). Thus the excess is at least
\[
               (8/27)\exp(-A\,10^{-846}K).
\]
For all integers \(4\le K\le l\,10^{1687}\), the concave expression \(s-A\,10^{-846}s^2\), \(s=\sqrt K\), exceeds \(5/4\) at both endpoints. At the larger endpoint \(A\,10^{-846}s<1-10^{-15}\) by the first rational comparison. Together with the original \(K\le3\) argument this proves the strict F36 margin on the whole range.

Conversely choose an abstract \(M\ge10^{10}\) and \(\delta=(1-h)d\,10^{-423}\), strictly inside the window, still with \(r\equiv1\bmod M\). For \(|v|\le2\pi\delta\), \(\cos v\le1-(1-h)v^2/2\). Averaging over the two uniforms as in the local note yields
\[
 -20\log g_1\ge(10/3)\pi^2\delta^2(1-M^{-2})(1-h)\ge B\,10^{-846}.
\]
At \(K=u\,10^{1687}\), the quantity \(B\,10^{-846}\sqrt K\) exceeds \(1+4\cdot10^{-15}\). Hence the excess is at most \(4\exp(-B\,10^{-846}K)<\exp(-\sqrt K)\). This brackets the universal window-only endpoint to about fourteen digits. It supplies no upper bound on K for the actual W, and cannot prove the sought infinite excess.

