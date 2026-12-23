# F34. Rational heights at all selected places and a denominator obstruction

**Result.** For the marked curve there are explicit rational regulators \(R_{m,K}\) using ten multiples of size at most \(8N_m\), where \(N_m=\operatorname{lcm}(1,\ldots,m+1)\), \(m\ge7\). Write \(H(r)=\max(|a|,b)\) for \(r=a/b\) reduced, \(b>0\). Uniformly for \(K\ge2\),
\[
 |R_{m,K}-R|\ll_E(15/16)^K,\qquad
 \log H(R_{m,K})\ll_E K N_m^4,
\]
\[
 v_p(16p^{-4}R_{m,K}-\widehat A_p)\ge
 2K-8\log_p(4K+4)-10
\]
for each good inert \(7\le p\le m\). The symbol \(\log_p\) in numerical bounds means real logarithm to base \(p\). This replaces increasing multiples at each precision by bounded multiples and rational partial sums. It uses neither analytic rank nor primary finiteness.

More sharply, the *actual sigma duplication formula* gives a rational sequence tending to 1 over the reals and to 0 at all selected primes with logarithmic denominator growing only on the order of the sum of the requested local precisions in natural logarithms. A denominator argument must do better than that scale or use further information specific to the numerator. This does not bound the denominator of \(W\).

## 1. The common series and its two determinations

Write \(D=7585,\ x=s^{-2},\ y=-s^{-3}\sqrt{1-Ds^4}\), \(t=Ds^4\), \(w_i=\binom{2i}i/4^i\). Put
\[
 Z(t)=\sum_{i\ge0}\frac{w_i}{4i+1}t^i,\qquad
 F(t)=\sum_{i\ge1}\frac{t^i}{2i}
 \left(w_i-\sum_{j=1}^i\frac{w_jw_{i-j}}{4j-1}\right).
\]
Then \(z=s Z(t)\) is the elliptic logarithm with the chosen sign and \(F(t)=2\log(\sigma(z)/s)\) for the Bernardi or Weierstrass sigma normalized by \(\sigma'(0)=1\), with \((\log\sigma)''=-x\) in \(z\). Indeed integrate \(dz=ds/\sqrt{1-Ds^4}\) once. Integrating \(-x\,dz\) gives \(s^{-1}-\sum_{j\ge1}w_jD^j s^{4j-1}/(4j-1)\). Multiply by \(dz/ds\), subtract \(1/s\) and integrate again. The coefficients of \(F\) have absolute value at most 1, and at odd primes their losses are at most \(2\lfloor\log_p(4i)\rfloor\). This gives convergence for \(0\le t<1\) in the reals and \(v_p(t)>0\) locally.

Take any of the ten F33 points \(P\) and \(Q=nP\) for even \(n\). Write \(x(Q)=a/d^2\) in lowest terms. By F18, \(a>0\), \((a,2D)=1\), \(x(Q)>\sqrt D\), and the multiple is in the identity components at the bad places. Define \(Y(Q)=\log a-F(t)\), \(t=Dd^4/a^2\), evaluating the same formula in the indicated completion. At good \(p\) with \(Q\) formal the F29/F33 height convention gives \(Y_p(Q)=h_{\eta,p}(Q)\). In the reals the full abscissa height satisfies
\[
 h(Q)=Y_\infty(Q)+\pi\theta^2,\qquad
 \theta=z/\omega_0,\quad -1/2<\theta<1/2,
\]
where the real lattice generator is \(\omega_0=\Omega/2\). Only the square of \(z\) is used, so either sign of the inverse abscissa is permissible.

For the last equality the lattice is \(\omega_0\mathbf Z[i]\) by square CM and two real components. Legendre's relation and rotation by \(i\) give the full real quasi-period \(\pi/\omega_0\). Thus \(2\log(d/|\sigma(z)|)+\pi z^2/\omega_0^2\) is unchanged by \(z\mapsto z+\omega_0\). It quadruples under doubling since \(\sigma(2z)=-\wp'(z)\sigma(z)^4\), \(\wp'=2y\) and \(d(2Q)=2|y(Q)|d^4\) by the coprimality in F18. It differs from \(\log a\) by a bounded term on the real identity component, including at \(O\) by \(\sigma(z)/s\to1\). Divide after repeated doubling by the corresponding power of four. This proves the formula with no unspecified real constant.

## 2. A rational sequence separating the places with a denominator bound

Let
\[
 f(t)=16t(1-t)^2/(1+t)^4,\quad
 B(t)=2\log(1+t)-F(f(t))+4F(t).
\]
Abscissa duplication sends \(t\) to \(f(t)\), and for the points in §1 sends \(a\) to \(a^4(1+t)^2\). The following is an identity for real \(t\in(0,1)\) off the half-period preimage, taking \(0<\theta<1/2\) from the corresponding positive real logarithm:
\[
 B(t)=\pi\big(4\theta^2-\|2\theta\|_{\mathbf R/\mathbf Z}^2\big)
     =\pi\max(4\theta-1,0).
\]
Indeed \(Y(2Q)-4Y(Q)=B(t)\) on rational even multiples, whose angles are dense on the real identity circle by any one nontorsion point. Continuity gives the statement, or one can apply sigma duplication directly. Thus \(B(t)\) is **zero as a formal power series at zero**. In every odd completion with \(v_p(t)>0\), both \(f(t)\) and \(t\) are inside the disc of convergence, so \(B_p(t)=0\).

For \(1/4\le t\le1/3\), the threshold at \(\theta=1/4\) is \(t=3-2\sqrt2\), the unique solution of \(f(t)=1\) in \((0,1)\). The map \(t\mapsto\theta\) is increasing and \(3/4\le f(t)\le576/625\). Consequently \(1/4<\theta<3/8\) and
\[
 \boxed{\ 2B(t)+B(f(t))=\pi\quad\text{in the reals},\qquad
 2B(t)+B(f(t))=0\quad\text{if }v_p(t)>0.\ }
\]
The first formula follows by using the angle \(1-2\theta\) for the doubled point. A direct instance from the marked curve is \(Q=32(-81,288)\) with \(422883/10^6<t<422884/10^6\). Although above \(1/3\), both \(t\) and \(f(t)\) exceed the same threshold, so this instance also satisfies the two formulas at the real place and at 7. The rational inequalities and \(7\mid d\) were checked by exact point addition.

For an integer \(M\ge1\) set \(\tau=M^4/(3M^4+1)\). Use the displayed combination at \(\tau\), truncating \(F\) and the Taylor series for \(\log(1+t)\) separately at degree \(K\) **after** selecting each argument, and call the result \(\Pi_K(M)\). Substituting a formal truncation of the identically zero \(B\) would be wrong. All arguments are in \([0,576/625]\) since \(f\) decreases above the threshold and \(f(3/4)<1/10\). Let
\[
 U_K=\sum_{i=0}^K\frac{(42i+5)\binom{2i}{i}^3}{2^{12i+4}},
 \qquad J_K(M)=U_K\Pi_K(M).
\]
By Ramanujan's formula (2) in [Guillera–Zudilin](https://arxiv.org/pdf/1302.0548), \(U_K=1/\pi+O((K+1)64^{-K})\), and it is integral at every odd prime. Convergence of \(U_K\) locally is unnecessary. Hence
\[
 |J_K(M)-1|\ll(15/16)^K,\quad
 v_p(J_K(M))\ge4(K+1)v_p(M)-2\log_p(4K+4),\quad p\mid M,\quad p\ge7.
\]
For the valuation use \(v_p(f(t))=v_p(t)\) here and bound the three tails. The real function \(4jv_p(M)-2\log_p(4j)\) increases for \(j\ge1\). The denominator of each \(F_K(r/s)\) divides \(4^K s^K\operatorname{lcm}(1,\ldots,4K)^2\). The other logarithmic terms need only one such least common multiple. The fixed rational functions \(\tau,f(\tau),f^2(\tau)\) have logarithmic heights \(O(\log(2M))\). Therefore
\[
 \log H(J_K(M))\ll K\log(2M).
\]
Here \(\log\operatorname{lcm}(1,\ldots,n)=O(n)\), e.g. divide the interval into successive halves and use the central binomial bound on prime powers.

For \(M\) a nonempty squarefree product of primes \(\ge7\), the last order of magnitude is **optimal**. For large \(K\), the numerator is nonzero and divisible by \(\prod_{p\mid M} p^{\lceil4(K+1)-2\log_p(4K+4)\rceil}\). Since the real absolute value is below two, this forces the logarithmic denominator to be at least \(4(K+1)\log M-2\omega(M)\log(4K+4)-\log 2\). In particular order-of-growth bounds at this scale cannot force a unique real limit even when using the elliptic sigma identity. This is a stronger obstruction than unrestricted rational perturbations.

## 3. Constructing the rational regulator with uniform cost

Set \(N=N_m\). For each \(P\) choose \(n=jN,\ 1\le j\le8\), with \(0<t=D/x(nP)^2\le1/16\). This is found by rational inequalities. Indeed by pigeonholing nine multiples of the real angle of \(NP\), some positive \(j\le8\) has angle of absolute value at most \(1/8\). Write
\[
 I=\int_0^1(1-u^4)^{-1/2}\,du,\qquad
 J=\int_0^1u^2(1-u^4)^{-1/2}\,du .
\]
Then \(\omega_0=2D^{-1/4}I\), \(2I\le\pi<4\) and \(t^{1/4}\le 2I|\theta|\). At every selected prime the point is formal, \(v_p(t)\ge4(1+v_p(n))\). Also \(0<\log a\le n^2 h(P)\) by F18.

For the log of the fixed numerator put \(b=\lfloor\log_2 a\rfloor,\ A=a/2^b\). To approximate \(\log r\) for \(r=A,2\), write \(r=c/d_0\) with \(d_0\) a power of two. Use the common modulus
\[
 L=\prod_{7\le p\le m,\ p\ {\rm good\ inert}}p^{v_p(N)}.
\]
Take \(B_0=(L+1)d_0^N,\ B_*=(L+1)c^N\). Both are \(1\bmod L\) by Fermat and lifting to prime powers, since \((p-1)p^{v_p(N)-1}\mid N\). For \(e=\lceil\log_2(r^N)\rceil\) insert intermediate \(B_i\) equal to the greatest integer \(1\bmod L\) at most \(2^i B_0\), \(0<i<e\), and take \(B_e=B_*\). An empty list gives zero if \(r=1\). Consecutive ratios lie in \([1,4]\), so \(x_i=(B_i-B_{i-1})/(B_i+B_{i-1})\) satisfies \(0\le x_i\le3/5,\ v_p(x_i)\ge v_p(N)\). Define
\[
 L_K(r)=\frac2N\sum_{i=1}^e\sum_{a'=0}^K\frac{x_i^{2a'+1}}{2a'+1},\qquad
 A_K=bL_K(2)+L_K(A).
\]
This telescopes by the series for twice the inverse hyperbolic tangent in both completions. The real error for \(A_K/n^2\) is \(O_E((3/5)^{2K})\) because \(e\le N\) and \(b=O_E(n^2)\). The local error has valuation at least \((2K+3)v_p(N)-v_p(N)-2v_p(n)-\log_p(2K+3)\). Each \(B_i\) has bit length \(O_E(N^3)\) and there are \(O(N)\) of them. Common denominators of these partial sums therefore have logarithm \(O_E(KN^4)\).

To supply the real quasi-period coefficient without dividing by a locally vanishing sum, use \(IJ=\pi/4\) by the beta integral. Thus
\[
 \frac{\pi}{\omega_0^2}=\pi\cdot 4\sqrt D\,J^2(1/\pi)^2.
\]
Approximate \(\sqrt D\) by \(D_K\), truncating \(128(1-(1-D/16384))^{1/2}\) to order \(K\). For \(J\), substitute \(v=u^4\) and split at \(1/2\). This gives
\[
 J=\frac14\left[
  2^{-3/4}\sum_{i\ge0}\frac{w_i 2^{-i}}{i+3/4}
 +2^{-1/2}\sum_{i\ge0}\frac{(1/4)_i\,2^{-i}}{i!(i+1/2)}\right].
\]
Use \(J'_K\) obtained by truncating both sums and each prefactor \(2^{-a}=(1-1/2)^a\) to order \(K\). Binomial coefficients of exponents with power-of-two denominator are integral at odd primes by continuity from nonnegative integers. Their powers-of-two denominators have logarithm \(O(K)\) by \(v_2(K!)\le K\). Consequently \(J'_K\) loses at most \(\log_p(4K+3)\) locally and has logarithmic denominator \(O(K)\). Both real errors are \(O((3/5)^K)\).

Finally use \(Z_K,F_K\) for the same degree truncations as above and form the rational number
\[
 h_{m,K}(P)=\frac1{n^2}
 \left[A_K-F_K(t)+
  \Pi_K(N)\,4D_K(J'_K)^2 U_K^2\,(d^2/a) Z_K(t)^2\right].
\]
The real limit is \(h(P)\) by §1. At each selected prime the correction term tends to zero because of \(\Pi_K(N)\), while the first two terms give \(h_{\eta,p}(P)\). The bounds in §2 and the log calculation give local error valuation at least \(2K-8\log_p(4K+4)-6\) after division by \(n^2\). In particular \(v_p(n)\le v_p(N)+1\). The real errors are \(O_E((15/16)^K)\). For small \(K\) the displayed valuation bound is deliberately coarse. In fact the entries are integral locally for \(K\ge2\) directly from the sharper individual estimates before relaxing them. Half-polarize on the ten points and take the determinant as in F33 Step 16. Its absolute height bound follows by clearing the fixed number of common denominators. Telescoping determinant products and using \(16p^{-4}\det B(h_{\eta,p})=\widehat A_p\) gives the claimed estimates.

## 4. What denominator control would have to achieve

An elementary positive criterion is useful for assessing any proposed scalar lift. Suppose rationals \(u_K\to W\) have errors \(O(e^{-\alpha K})\), and converge in the selected completions to fixed targets to precision \(r_{p,K}\) nondecreasing in \(K\), with new primes allowed to enter. Take nonnegative integer precisions with finitely many primes at each stage. Let \(d_K\) be the least common multiple of the two successive reduced denominators. If
\[
 \alpha K+\sum_p r_{p,K}\log p-\log d_K\longrightarrow+\infty ,
\]
then \(u_K\) is eventually constant. Indeed \(d_K(u_{K+1}-u_K)\) is an integer divisible by the indicated prime product and eventually smaller than that product. Thus \(W\) is rational and equals all the local limits whose precisions tend to infinity. If all primes occur with diverging precisions and their targets are integral, \(W\) is an integer. On analytic order four the F30 window then forces \(W=1\). To force trivial support one still needs targets vanishing modulo each supported prime, including the split ones.

The regulator bounds do **not** establish this criterion for the ratio in F33 Step 30. In particular multiplying \(R_{m,K}\) by \(1+J_K(N_m)\) preserves the finite-place limits and the order of the height bound while doubling the real limit. The extra term arises from the very same formal sigma expansion. No change to the actual curve or its canonical height is meant. A successful argument would have to control the special arithmetic of the real \(L\)-derivative and its relation to this regulator.

## References checked

- [DLMF §23.2](https://dlmf.nist.gov/23.2), (23.2.14)–(23.2.15), [§23.5](https://dlmf.nist.gov/23.5) and [§23.10](https://dlmf.nist.gov/23.10) for square lattices, quasi-periods and sigma duplication. Their periods are \(2\omega_j\).
- [Guillera and Zudilin, *Ramanujan-type formulae for \(1/\pi\): the art of translation*](https://arxiv.org/pdf/1302.0548), equation (2), for the dyadic partial sums.
- F18 Steps 4–5 and F33 Steps 16–19 for integer duplication, global height normalization and the Bernardi height. The split real and local argument here makes no appeal to conjectural leading terms. [Burns–Kurihara–Sano](https://kurihara.math.keio.ac.jp/bks4.pdf), Prop. 4.14 and Thm 7.8(d), distinguish the still conjectural real equality from the proved lattice implication.
