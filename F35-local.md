# F35. A polynomial for the support and a one-modulus lift test

## 1. What the strict test asks

For the marked curve, retain (R) for analytic order four, (T) and the local comparison for F34 Step 15. Let \(M=M_j\) be a seed modulus and its successive extensions in F34 Step 28. Write \(r_p=C_p/4\) in \(\mathbf F_p\) for each \(p\mid M\). The complete *existence* hypothesis in F34 Step 29 is equivalent on (R) to
\[
 W=1,\qquad r_p=1\quad\text{for every }p\ge1021.
\]
One implication is F34 Step 29. In the other direction take all pairs \((1,1)\) and zero errors. Even the complete numerator identity \(W=1\) by itself would not justify this construction. There is a strictly weaker arithmetic target in the sense that it imposes only \(r_p\ne0\), leaving the unit value free. No claim of logical independence for the actual curve is needed.

Here is a way to obtain that target from the **same** tensor quotient, retaining W at the real place with any prescribed power saving and without needing the support as an input. It gives a single-modulus alternative to the successive test. It also yields an exact denominator obstruction to a tempting construction of the lifts.

## 2. Simultaneous polynomial with minimum degree for a prescribed order of contact

Let M be any odd squarefree integer \(>1\), \(P\) its greatest prime divisor and \(h\ge2\). There is an explicit integer polynomial
\[
 F_{M,h}(X)=X+(X-1)^h\sum_{i=0}^{P-2} c_i(X-1)^i,\qquad |c_i|\le M/2 ,
\]
with the following properties:
\[
 F_{M,h}(x)=\mathbf1_{x\ne0}\quad(x\in\mathbf F_p,\ p\mid M),
 \qquad
 |F_{M,h}(x)-x|\le\frac{M|x-1|^h}{2(1-|x-1|)}
 \quad(x\in\mathbf R,\ |x-1|<1).
\]
The degree \(h+P-2\) is the minimum over polynomials with those finite values and \(F-X\) divisible by \((X-1)^h\). The proof concerns polynomial **functions** over each finite field, so it applies even when h exceeds all the primes.

Put \(Y=X-1\). In \(\mathbf F_p\), the required correction is
\[
 (1+Y)^{p-1}-(1+Y)
   =\sum_{k=1}^{p-1}\big((-1)^k-\mathbf1_{k=1}\big)Y^k .
\]
All \(p-1\) coefficients are nonzero since p is odd. Positive exponents may be replaced by positive congruent exponents modulo \(p-1\), including at \(Y=0\). For \(0\le i<p-1\) take \(c_i\) modulo p equal to the displayed coefficient at the unique \(1\le k\le p-1\) congruent to \(h+i\bmod (p-1)\). For \(p-1\le i\le P-2\) take zero modulo p. Use centered CRT representatives. This proves the finite assertion. The real bound follows by a geometric sum. For minimality at P, the functions \(Y^1,\ldots,Y^{P-1}\) are independent on \(\mathbf F_P^\times\), by the root bound after division by Y. Every exponent class must occur and all exponents available for the correction are at least h. This forces the claimed degree. Even allowing a rational map with denominator everywhere nonzero on \(\mathbf F_P\), its degree must be at least \(P-1\) since numerator minus denominator vanishes at all nonzero arguments and does not vanish at zero.

For the stronger target replace the coefficient at k by \(-\mathbf1_{k=1}-\mathbf1_{k=p-1}\). The resulting \(F^{=}_{M,h}\) has the same real estimate and finite values \(\mathbf1_{x=1}\) by \(1-Y^{p-1}\). The upper degree bound remains valid. The preceding minimum-degree assertion is only for the support polynomial.

## 3. Specialization to the common numerator and regulator

For definiteness take inert q as in F34 Step 14, and put
\[
 X_q=\frac{(1-3/(4q))\mathcal U_{q,4}}{\mathcal R_{q+1}}
\]
in the localization at the indicated denominator. Evaluate fractions only where their denominators are nonzero. This is the normalization of F34 Step 20. For any fixed \(A>0\) choose q also satisfying \(q>M^{4A+8}\). On the F34 inputs this is possible by adjoining one extra prime above that threshold to the prescribed list. For \(h=\max(2,\lceil(A+1)\log M/(422\log10)\rceil)\) the quotient \(F_{M,h}(X_q)\) satisfies, as M grows on (R),
\[
 \operatorname{ev}_\infty F_{M,h}(X_q)=W+O_E(M^{-A}),\quad
 \operatorname{ev}_{\lambda_p} F_{M,h}(X_q)
   =\mathbf1_{\Sha(E/\mathbf Q)[p]=0}\quad(p\mid M).
\]
Indeed \(X_q\) has real error \(O_E(q^{-1/4+o(1)})\) and finite values \(r_p\). The F30 enclosure gives \(|W-1|<1.87\cdot10^{-423}\), so \(|\operatorname{ev}_\infty X_q-1|<10^{-422}\) eventually. This proves the stated error. Clearing \(\mathcal R_{q+1}^{h+P-2}\) gives a pair of homogeneous tensors, both of degree \(4(h+P-2)\). On the successive moduli \(\log M\sim P\) by the prime number theorem, so the degree before multiplication by four is asymptotically \((1+(A+1)/(422\log 10))P\). The same procedure with \(F^{=}\) tests \(C_p=4\).

This controls a quotient evaluated in several different fields. It does not prove the existence of one rational number with those evaluations. In particular changing the correction to any bounded finite table taking the value one at \(x=1\) is also possible. Expand the table minus \(1+Y\) in the basis above, place its coefficients by the same CRT recipe, and the real error bound is unchanged. Hence simultaneous tensor accuracy survives modifications of the finite values more extensive than a common rescaling.

## 4. Single-modulus lift criterion, sharp threshold and a weaker version under finiteness

Let \(S=\prod_{p\mid M,\ r_p=0}p\), \(G=M/S\) and \(u_p=\mathbf1_{r_p\ne0}\). The integers \((a,d)\) satisfying \(a\equiv d u_p\bmod p\) for all \(p\mid M\) form exactly
\[
 (a,a-d)\in S\mathbf Z\oplus G\mathbf Z .
\]
In particular
\[
 M\mid a(a-d).
\]
Thus any positive pair with \(|a(a-d)|<M\) satisfies \(a=d\) and \(S\mid d\). If \((d,M)=1\) this forces \(S=1\). The weak inequality with equality can fail to imply this, even for a unit denominator, since \((a,d)=(S,S+G)\) gives product \(-M\) and \((d,M)=1\). This sharpness concerns the arithmetic test without the additional real error requirement.

On any unbounded subsequence of the cumulative \(M_j\), suppose positive pairs with the indicated projected congruences satisfy \(a/d\to W\), the strict product bound, and no fixed prime divides all sufficiently late denominators of the subsequence. Then \(W=1\) and every primary part vanishes by cumulative coverage and the earlier small-prime exclusions. There is no need for successive lcm control, seed accuracy or pairwise denominator restrictions. Using \(F^{=}\) gives \(W=1\) and \(C_p=4\) everywhere on the tested range. The existential forms remain equivalences by \((1,1)\) in the reverse direction.

An explicit sufficient size regime for the product bound on (R) is
\[
 0<d\le10^{211}\sqrt M,\qquad |a/d-W|\le10^{-423}
\]
since \(|a/d-1|<2.87\cdot10^{-423}\), whence \(|a(a-d)|<0.288 M\). A **fixed** accuracy here suffices to exclude support with the denominator condition. It does not prove \(W=1\) without convergence or arbitrarily good accuracy.

If the support is finite, a consequence of (F), one can replace the product condition by the much weaker \(d=o(M)\) with \(a/d\to W\). In fact S is eventually constant, so \(|a-d|=O(d)=o(M/S)\) and the congruences force \(a=d\) again. This uses finiteness of support, not a bound on its largest member. It does not justify the denominator estimate. In the reverse direction, every integer \(d\) divisible by S gives \(a=d\) satisfying the congruences, so some restriction on persistent prime divisors cannot be dropped.

## 5. Why ordinary rounding followed by the polynomial fails

Take \(x=a/d\) in lowest terms, \(d>0\), and write \(k=h+P-2\). If a prime power \(\ell^v\Vert d\) satisfies \(v>v_\ell(c_{P-2})\), then the reduced denominator of \(F_{M,h}(x)\) has **exact** \(\ell\)-exponent
\[
 kv-v_\ell(c_{P-2}).
\]
Indeed \(d^k F_{M,h}(a/d)\equiv c_{P-2}(a-d)^k\bmod d\) and \((a-d,d)=1\). In particular for a reduced dyadic input with \(d>M\) the reduced denominator is at least \(2d^k/M\). The output cannot be one, also by the rational root test on \(F_{M,h}-1\).

Such inputs are always constructible with the unprojected residues: for a dyadic d choose the odd a in the specified class modulo M nearest \(d\,\operatorname{ev}_\infty X_q\), with error at most M in the numerator. Taking \(d\asymp M^{A+1}\) gives real error \(O_E(M^{-A})\) and the transformed values are exact support indicators. The product test necessarily fails for these transformed pairs when the real limit is positive. The obstruction persists if all finite inputs equal one and the real target itself is exactly one. This is a failure of a specific construction, not a counterexample on the marked curve.

**Exact stress test.** On the twelve F34 primes, I evaluated the centered CRT polynomials for \(h=2,3,7,1097\) and both tables at every finite field element. All \(8\cdot12688=101504\) evaluations agreed. The support degrees were \(1093,1094,1098,2188\), as required. For h equal to 3 the top coefficient was \(-377567835214255182127034741805897284\), of 2-adic valuation 2. The seed example \(x=1+M_0/2^{1600}\) has all finite values one and differs from one by less than \(10^{-444}\). The transformed reduced denominator is exactly \(2^{1750398}\) by the leading-coefficient calculation. These tests were exact integer computations, with no model of the unknown subsequent \(C_p\).

## Boundary

No estimate here supplies the necessary small rational pairs. The gain is an explicit, degree-optimal polynomial for converting the actual quotient into binary finite values, a product bound for single rather than consecutive moduli, and a demonstration that the usual dyadic approximation followed by that polynomial cannot furnish those pairs. The full strict lift assertion in F34 Step 29 remains open.
