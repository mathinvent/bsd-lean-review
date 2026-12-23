# A positive twist average, its rare contribution and the rank premise

## 1. Separate the imports

**Marked order.** F18 gives four independent points. The December 19, 2026 OpenAI preprint [On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q](https://www.alphaxiv.org/abs/2612.birch-and-swinnerton-dyer-rank-conjecture.pdf), pp. 1–2, states Theorem 1.2 (vanishing from points) separately from the converse. Using **only that direction** as an external hypothesis with m=4 gives \(L(E,1)=L'(E,1)=L''(E,1)=L'''(E,1)=0\). The independently inherited F30 nonzero fourth completed coefficient then gives analytic order exactly four. The completion is a nonzero analytic factor, so no triangular contamination remains. The rank statement of Theorem 1.1 alone would give the same order with no numerical enclosure needed.

This is a specialization of an external result. It is not an independent proof of the Millennium rank claim. It is noncircular as an explicitly imported premise in an argument aimed at the refined coefficient. The preprint explicitly leaves that coefficient undetermined in general. Its rank theorem cannot be credited as a new proof in this project. Without the external input, numerical smallness of the second derivative still does not prove its vanishing.

**Verification scope.** [A. Sutherland, Lean exports and checks, December 20, 2026](https://math.mit.edu/~drew/openai-bsd/index.html) records the exact weak-BSD challenge, Mathlib's local polynomials, and successful checks for rank, finiteness and the completed-zero line among six challenge statements. The meromorphic continuation agrees on Re s>3/2 with the standard series. Its meromorphic germ agrees by continuation with the modular function, so the order agrees even if an isolated representative value is modified. The right side is finrank over Z, the usual rank by finite generation. These are reported external checks, not a replay performed here. The assertion of full BSD listed there is for global function fields. In the arguments below we label the elliptic Riemann hypothesis (H), the rank input (R), and base finiteness (F) separately.

**Twist inputs beyond CM.** The October 7, 2026 preprint [Exact Birch–Swinnerton-Dyer Formula from Low Selmer Corank](https://mathcommunity.github.io/oai-math-revised/papers/Exact-Birch-Swinnerton-Dyer-Formula-from-Low-Selmer-Corank-October-7-2026/exact-bsd-low-selmer-corank.pdf), §1.1 and Theorem 1.1, states the formula in exactly the F18 height and full-period conventions when the full q-power Selmer corank is 0 or 1 for some q. Use it as a separate external hypothesis (LC), not as a conclusion of the December checks. For any rational twist of analytic rank zero, the classical low analytic rank theorem gives rank zero and finite Sha, hence Selmer corank zero. Then (LC) gives the exact coefficient. Conversely if the central value vanishes, (LC) rules out Selmer corank zero at 2. Thus **(LC) with the classical rank-zero theorem** supplies both missing ingredients of F33 Steps 3–4 for every rational E. Neither December rank nor global finiteness is needed for this step. For CM use the original Burungale–Tian and Burungale–Flach inputs without (LC). None of these low-corank formulas applies to the marked curve itself because Kummer gives every corank at least four.

## 2. One positive finite sum with a uniform local law

Let \(N_0=\operatorname{lcm}(8,N)\) and take the sign, progression, finite masses \(A_d\) and functions \(\Phi_m\) of F33 Steps 2–4. The following argument is analytic for arbitrary E with \(A_d=L(E^d,1)\), arithmetic for CM and arithmetic for all rational E on (LC). Use \(Y=2^{m^2}\), \(D=\prod_{p\le Y,\ p\nmid 2N}p\), \(X=Y^{64}D^{64}\), with the twist family scaled by **this** X. Uniformity in X and the derivative seminorms in F33 Step 7 are sufficient. Give the discriminants with \((d,D)=1\) probability proportional to \(\Phi_m(|d|/X)A_d\), denoting it by \(\mu_m\). For the analytic version use central nonnegativity by Waldspurger, as recalled on p. 2 of Radziwiłł–Soundararajan. The normalizing mass is positive eventually by the main term below. For the marked model the normalized weights are rational since \(\sqrt{d/X}\Omega_d=\Omega/\sqrt X\). For the other fixed sign the corresponding constant also cancels. For real \(z>0\) set

\[
 F_z(d)=\prod_{p\mid D}
 (1-\chi_d(p)p^{-z})(1-\chi_d(p)p^{-1-z}),\qquad
 M_m(z)=\mathbb E_{\mu_m}F_z.
 \tag{1}
\]

All summands are positive on the support. The exponents at \(z=1/m\) can be evaluated by real algebraic arithmetic. No point counts, zeros, base Selmer orders or base regulators enter (1).

**Claim.** The joint law of \((\chi_d(p))_{p\mid D}\) is, uniformly on every sign pattern, the product of the laws

\[
 \Pr(\sigma_p=\pm1)=\tfrac12(1\pm a_p/(p+1))
 \tag{2}
\]

up to a relative error \(O_E(Y^{-6}D^{-2})\). This is a relative statement even on patterns of exponentially small probability. In particular

\[
 M_m(z)=
 \prod_{p\mid D}(1-a_p p^{-1-z}+p^{-1-2z})
       (1+O_E(Y^{-6}D^{-2})),\qquad z>0.
 \tag{3}
\]

To prove the claim insert \(\prod_{p\mid D}(\chi_d(p)^2+\sigma_p\chi_d(p))/2\) into the first moment of [Radziwiłł–Soundararajan](https://arxiv.org/pdf/1403.7067), Proposition 2 and (35)–(36), using F33 Step 6. In F33 notation the main term divided by \(2Xc_m L_0(1)H\) is

\[
 \prod_{p\mid D} \frac{w_p(E_p+\sigma_p O_p)}{2H_p}.
\]

Here \(L_0\) includes all primes dividing \(2N\). The absolute coefficient sum of the inserted character polynomial is one and arguments divide \(D^2\), so the normalized error is \(O_E(m^{k+1}X^{-7/64}D^{3/4})\). The local factor is \(L_{p,\sigma_p}/(2(E_p+1/p))\), using the notation of F33. By Hasse this exceeds 1/4 for all sufficiently large primes and is positive at the remaining finite set. Thus the product is \(\gg_E D^{-1}\). This proves the asserted relative bound with room to spare. Sum over signs and divide to condition on \((d,D)=1\). Since \(O_p/E_p=a_p/(p+1)\), this gives (2). Multiplying the local expectations gives (3) by positivity. No independence result for a growing set of primes has been inferred from fixed-modulus Chebotarev.


## 3. A direct positive expression for the absolute leading term on (H)

Write \(r=\operatorname{ord}_1 L(E,s)\), \(L^*=L^{(r)}(E,1)/r!\). On (H), \(L(E,s)>0\) for real \(s>1\) by continuity and its Euler product on the absolutely convergent range, and \(L^*>0\). For \(z=1/m\), one has

\[
 M_m(1/m)=\frac{L_0(1+1/m)}{L(E,1+1/m)}
       (1+O_E(e^{-c m})),\qquad
 \frac{M_m(1/m)}{m^r}=\frac{L_0(1)}{L^*}(1+O_E(m^{-1})).
 \tag{4}
\]

Here c>0 can be absolute, for example \(c=(\log2)/3\). To verify a growing-cutoff use of Euler multiplication, write \(a_p=\alpha_p+\beta_p\) with absolute values \(\sqrt p\). Under (H) the standard explicit formula gives
\(\sum_{p^j\le t}(\alpha_p^j+\beta_p^j)\log p=O_E(t\log^2(2t))\)
for the good terms. One may use the explicit formula at the beginning of [Sheth, proof of Theorem 3.4](https://arxiv.org/pdf/2312.05236), with zero count \(O_E(T\log(2T))\), absolute summation of reciprocal zeros up to t and a half-integer cutoff to avoid a boundary. Only this coarse all-t bound is needed. Removing the higher powers costs at most \(O(\sqrt t\,\sqrt t\log(2t))\) since each prime up to \(\sqrt t\) gives at most \(\log t\) in log weights. Bad and omitted primes cost less. Partial summation bounds \(\sum_{p>Y} a_p p^{-1-z}\) by \(O_E(Y^{-z}(\log Y+1/z))\) for real \(0<z\le1\). All prime powers of degree at least two with p>Y cost \(O(Y^{-2z}/z)\) by absolute convergence. The log Euler series represents the analytic log throughout Re z>0 by local uniform convergence and continuation from Re z>1/2. Thus there is no exceptional set in (4). This proves (4) from (3). Only the expansion at the center uses r.

An immediate gain in stability is that uniform relative perturbations ≤η<1 of the positive, nonzero masses change \(M_m(1/m)\) by a relative factor between \((1-\eta)/(1+\eta)\) and its reciprocal. The previous signed summands did not have this bound. This assertion assumes the support is retained.

## 4. The part carrying the positive sum is extremely rare

For \(F=F_{1/m}\), let \(B_m=\{d:F(d)\ge1\}\), a set definable without the first moment. There is an absolute \(c_1>0\) such that for large m

\[
 \mu_m(B_m)+
 \frac{\mathbb E_{\mu_m}(F\,{\bf1}_{B_m^c})}{M_m(1/m)}
 \le \exp\!\left(-c_1\,Y^{1-2/m}/\log Y\right).
 \tag{5}
\]

This requires **no (H)**. Let \(\nu=F\mu_m/M_m(1/m)\). The two measures on sign patterns are within relative \(1+O_E(Y^{-6}D^{-2})\) of their independent versions by (2) and positivity. For a prime p let \(\pi=(1+a_p/(p+1))/2\), \(a=p^{-1/m}\), and let \(\pi'\) be the probability of a plus after multiplying the original two probabilities by their local factors of F and normalizing. Then

\[
 \pi-\pi'=\frac{2\pi(1-\pi)(1+p^{-1})a}
                    {1-a_p a/p +a^2/p}\gg a
\]

uniformly for large p. For two probabilities on a two-point set the sum of square roots of corresponding products is at most \(1-(\pi-\pi')^2/2\), by Cauchy–Schwarz applied to the difference of the square roots and their sum. This sum multiplies in products of measures. Therefore
\(\mathbb E_{\mu_m}\sqrt F/\sqrt{M_m(1/m)}\le 2\exp(-c_2 Y^{1-2/m}/\log Y)\)
by restricting to primes between Y/2 and Y and the prime number theorem. Even without (H), (3) and Hasse give \(|\log M_m(1/m)|\ll_E\sqrt Y\) by summing \(O(1/\sqrt p)\). Thus multiplying the preceding bound by \(\sqrt M\) or its reciprocal still gives the right side of (5) after decreasing the constant. On B one has \(1\le\sqrt F\), and on the complement \(F\le\sqrt F\), proving (5).

In particular all but a vanishing fraction of the arithmetic probability mass can be discarded without changing the main term. Conversely a bound proved only outside an unspecified exceptional subset, even if that subset has mass exponentially small in m, need not control the answer. Taking the exceptional subset to be B itself proves the logical obstruction for the actual measures, without varying E.


## 5. The same positive input also recovers the complex germ without (H)

For complex t put
\[
 Q_m(t)=L_0(2-t)/M_m(1-t),\qquad k=\lfloor m^2/16\rfloor .
\]
Use the finite exponential polynomial (1) before division. On \(|t|\le1/4\), the maximum of \(|F_{1-t}|\) is at most \(\prod_{p\mid D}(1+p^{-3/4})(1+p^{-7/4})\le D^2\). Hence the relative error of (2) gives absolute error \(O_E(Y^{-6})\) for its complex average. The product in (3) has a uniform lower bound in modulus there by absolute Euler convergence, and truncation after Y costs \(O_E(Y^{-1/4})\) by Hasse and the integral test. Consequently Q_m is regular on this disc eventually and uniformly approximates \(G(t)=L(E,2-t)\) to \(O_E(Y^{-1/4})\).

Let \(Q_m^{[k]}\) denote its Taylor polynomial at zero through degree k. Cauchy on radius 1/4 bounds the error in its nth coefficient by \(O_E(4^nY^{-1/4})\). The tail of G is controlled by Cauchy on radius 2 since G is entire. Thus for each fixed j≥0,

\[
 (-1)^j (Q_m^{[k]})^{(j)}(1)
   =L^{(j)}(E,1)+O_{E,j}(k^j(4^kY^{-1/4}+2^{-k})).
 \tag{6}
\]

Only polynomials are evaluated at 1. One must not evaluate the original meromorphic quotient there or assume its own Taylor series converges that far. The first index j≤k for which the magnitude exceeds \(1/m\) is exactly r eventually, by (6) for each j≤r. This is eventual recovery, without an effective stabilization index. It proves no exact vanishing from any one finite output. Relative to F33 Step 13 it uses one common positive law, with no recovery or rounding of individual traces. Its derivative computation after taking the reciprocal may have cancellations. The simple positive arithmetic expression at the center remains (4) on (H).

## 6. What follows for the marked and general questions

On (R) in the one-sided form of §1 and (H), the marked curve has r=4 and \(L_0=1\) because every bad place is additive. The F30 window is now attached to the true leading coefficient. By (4)–(5),

\[
 W=\lim_{m\to\infty}
 \frac{m^4}{4\Omega R\,\mathbb E_{\mu_m}(F\,{\bf1}_{B_m})}.
 \tag{7}
\]

For a finite version of \(b_m\) omit the proposed governing-field theorem if desired. Use \(\prod_{103\le p\le m,\ \#\mathrm{Sel}_p(E)>p^4}p\), over primes. Kummer and F18 identify this with the product of primary support in the range even without (F). Under the tame gcd theorem it equals the original \(b_m\).

A sufficient bound for F33 Step 30 is

\[
 4\Omega R\, b_m\,\mathbb E_{\mu_m}(F\,{\bf1}_{B_m})
   \le 999 m^4
 \quad\text{for arbitrarily large }m.
 \tag{8}
\]

Indeed (7) and (8) imply that eventually along the subsequence \(b_m\le999(W+o(1))<1001\), whereas any nontrivial support gives \(b_m\ge1021\) eventually by F33. Thus (8) forces trivial Sha. In that case the older Step 30 lower bound holds eventually directly from \(T_m^*/R_m^*\to W>0.999\). The new bound concerns only the rare part of an explicitly positive sum. It has **not** been proved. The known scale of the expectation and known support alone give no saving of \(b_m\). Even after assuming (F), an unspecified constant in \(O_E(m^4)\) cannot control the gap. Nothing here proves W exactly one.

For arbitrary E on (R),(F),(H), put \(s=\operatorname{rank}E(\mathbf Q)\), \(C=\prod c_\ell\), \(t=\#E(\mathbf Q)_{\rm tors}\), \(H_m=\#\Sha(E)[\operatorname{lcm}(1,\ldots,m)]\). On the arithmetic twist inputs, (4)–(5) give

\[
 \lim U_m =
 \lim\frac{t^2 L_0(1)m^s}
 {\Omega C R\,H_m\,\mathbb E_{\mu_m}(F\,{\bf1}_{B_m})}.
\]

Each side equals \(W/\#\Sha(E)\) with the general convention of F32. The imported hypotheses do not identify either limit with one. On (LC) the F32 runs are eventually strictly positive for every curve with some corank ≤1 by the exact formula in that input. Indeed \(U_{j^2}-1=O_E(j^{-2})\), so \(S(M)=2M+O_E(M^{-1})\). This is a deduction of a consequence from the low-corank formula and must not be advertised as an independent argument for it. No proof of universal runs at higher rank has emerged. The quantitative obstruction (5) explains why bounds on typical twists from this same probability law alone cannot fill the gap.

