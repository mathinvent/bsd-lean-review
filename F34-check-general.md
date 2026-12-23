# Independent review of the positive law and an accelerated positive estimate

## Verdict

The positive product law, concentration estimate, transfer from the complex germ and marked normalization in general.md pass the following checks on the stated assumptions. I would replace the short appeal to a sharp explicit formula by the smoothed proof below. I also give an alternative with stretched-exponential convergence that preserves positivity and bounded multiplicative sensitivity. None of these arguments supplies the missing uniform comparison with base primary support.

## Source and constant checks

- The December preprint [On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q](https://www.alphaxiv.org/abs/2612.birch-and-swinnerton-dyer-rank-conjecture.pdf), Theorems 1.1–1.3, explicitly separates the two directions. Theorem 1.2 with four independent points gives precisely the lower analytic-order bound, sufficient with the inherited nonzero fourth coefficient. For arbitrary curves the equal-rank substitution in the last formula of general.md uses the full statement, not the one-sided version.
- The October preprint [Exact Birch–Swinnerton-Dyer Formula from Low Selmer Corank](https://mathcommunity.github.io/oai-math-revised/papers/Exact-Birch-Swinnerton-Dyer-Formula-from-Low-Selmer-Corank-October-7-2026/exact-bsd-low-selmer-corank.pdf), Theorem 1.1, requires full primary Selmer corank zero or one at some prime and includes both the leading-term formula and analytic order. To apply it to nonvanishing rational twists one additionally uses classical analytic-rank-zero finiteness. Thus the phrase “(LC) alone” should mean “among the new preprint inputs, using the classical rank-zero theorem.” No such corank hypothesis can hold for the marked curve by F18 and Kummer. [Sutherland’s verification report](https://math.mit.edu/~drew/openai-bsd/index.html) lists rank, elliptic RH and finiteness separately. It is not a check of a number-field rank-four coefficient.
- In [Radziwiłł–Soundararajan](https://arxiv.org/pdf/1403.7067), Proposition 2 with \(v=1\), the monomial error exponent is \(3/8\). Each term in the sign projector has argument dividing \(D^2\) and the absolute coefficient sum is one. Its normalized error is thus \(O_E(m^{k+1}Y^{-7}D^{-25/4})\). The main term is \(\gg_E D^{-1}\) by the lower bound on local factors, giving a relative error \(O_E(m^{k+1}Y^{-7}D^{-21/4})\) before conditioning. The normalization by the sum of sign masses costs only a bounded factor in the relative estimate. Rare patterns do not increase that loss. Locally \(w_p/(2H_p)=1/(2(E_p+1/p))\) and \(O_p/E_p=a_p/(p+1)\). Taking the positive expectation gives \(1-a_pp^{-1-z}+p^{-1-2z}\), with no missing local density.
- For the tilted local probabilities, subtracting the normalized plus mass gives the stated \(2\pi(1-\pi)(1+1/p)p^{-1/m}\) divided by the local expectation. The squared Hellinger affinity bound used in §4 follows from \(\|\pi-\pi'\|_{\rm TV}\le\sqrt{1-\mathrm{aff}^2}\). The change of measure and Hasse bound suffice without (H). A bound missing an arbitrary exceptional set cannot control the true expectation, since the example B depends only on the test function.
- On \(|t|\le1/4\), \(\Re(1-t)\ge3/4\), so the Euler tail is \(O_E(Y^{-1/4})\). Each denominator is bounded away from zero by absolute Euler convergence. The continuation of the polynomial truncations is valid by Cauchy and does not use zero-freeness on the rest of the path. The first-index rule requires estimates only for the finitely many indices through the true order. It is eventual, without a certified stopping index.
- For the marked model \(L^*=L^{(4)}(E,1)/24=4\Omega RW\) on the order-four branch. Thus the constant in (7) is correct. The numerical gap in (8) is sufficient even with \(W<1.001\). That inequality remains a target. The low-corank consequence for runs uses the formula as a premise, so it cannot independently prove that same formula.

## An all-cutoff consequence of (H)

[Sheth, proof of Theorem 3.4](https://arxiv.org/pdf/2312.05236) uses a sharp explicit formula to seek a much stronger estimate away from an exceptional set. To avoid relying on its precise endpoint error use the following argument. Write \(-L'/L(s)=\sum \Lambda_E(n)n^{-s}\) in the arithmetic normalization. Then \(|\Lambda_E(n)|\le2\sqrt n\log n\). For \(x\ge4\), replace \(\mathbf1_{[0,1]}(u)\) by a smooth cutoff \(f_x\) equal to one on \([0,1]\), falling to zero on \([1,1+x^{-1/2}]\) by a rescaled fixed smooth transition. The difference in \(\sum \Lambda_E(n)f_x(n/x)\) costs \(O(x\log x)\). For \(1/2\le\Re s\le2\) the Mellin transform satisfies
\[
 |\widehat f_x(s)|\ll (1+|t|)^{-1}
       \min(1,x(1+|t|)^{-2}).
\]
Use \(-s^{-1}\int f'_x(u)u^s\,du\) and two more integrations by parts for the second estimate.

Shift the inverse Mellin integral from 2 to \(1/2\). The standard Hadamard product of the completed L-function and (H) give \(O_E(\log(2+|t|))\) zeros in every unit window. Indeed the real part of the log derivative at \(2+it\), bounded by Stirling and absolute convergence, counts the zeros against \(1/(1+(t-\gamma)^2)\) up to an additive constant. Subtracting the log derivative at this point from its value at \(1/2+it\) gives \(O_E(\log(2+|t|))\) by the same window bound and separation of the real parts from the zeros. One can use horizontal edges a distance \(\gg_E1/\log(2+|t|)\) from the zero ordinates, giving \(O_E(\log^2(2+|t|))\) there, sufficient for the shift. The new vertical integral is \(O_E(\sqrt x\log^2 x)\). By the Mellin bound and unit-window count the absolute sum of the crossed residues is \(O_E(x\log^2 x)\). This proves the required all-x bound. Removing powers \(j\ge2\) and the finitely many omitted primes costs \(O_E(x\log x)\). Partial summation then gives the uniform tail used in general.md,
\[
 \sum_{p>Y}a_p p^{-1-z}\ll_E Y^{-z}(\log Y+1/z),\qquad 0<z\le1.
\]
This replacement is independent of any claim of a sharp truncation error at a prime power.

## A faster positive estimate with bounded multiplicative sensitivity

Assume (H) and the same twist inputs as general.md. Keep precisely its law \(\mu_m\), \(Y=2^{m^2}\), D and X. Put \(k=\lfloor m^{2/3}\rfloor\), \(b=3/4\) and define rational nodes and weights
\[
 z_j=\frac{(j-b)^2}{8k^2},\qquad
 u_j=\prod_{\substack{1\le i\le k\\i\ne j}}
       \frac{z_i}{z_i-z_j},\qquad 1\le j\le k .
\]
Let
\[
 A_j=\mathbb E_{\mu_m}\left(F_{z_j}\mathbf1_{F_{z_j}\ge1}\right).
\]
One can take the entire expectations as well. Then with the true order r,
\[
 \boxed{\displaystyle
 \prod_{j=1}^k\left(\frac{L_0(1+z_j)}{z_j^r A_j}\right)^{u_j}
 =L^*\left(1+O_E(e^{-c_E m^{2/3}})\right).}
\]
Only positive expectations, products and quotients with rational powers occur. With the stated arithmetic inputs and the fixed-sign family, the expression is a positive real algebraic number. No point count at a prime outside \(2N\) enters the expression.

To prove this, the smallest node is \(1/(128k^2)\), so \(Y^{-z_j}\le\exp(-(\log2)m^{2/3}/128)\). The Euler tail just proved gives a uniform relative error \(O_E(e^{-c m^{2/3}})\) for the whole expectation in place of \(L_0(1+z_j)/L(E,1+z_j)\), with some absolute c. The proof of §4 of general.md applies uniformly for \(0<z_j\le1/8\). Its exponent \(Y^{1-2z_j}/\log Y\) is at least \(Y^{3/4}/\log Y\), still dominating the \(O_E(\sqrt Y)\) logarithmic loss. This proves the same statement for the restricted expectation. The union of all the exceptional contributing sets has \(\mu_m\)-mass at most \(k\exp(-c'Y^{3/4}/\log Y)\).

Crucially the extrapolation weights satisfy \(\sum_j|u_j|\le C\) independently of k. Factoring the differences of squares gives
\[
 |u_j|=\frac{2\Gamma(k+1-b)^2\Gamma(j+1-2b)}
 {\Gamma(1-b)^2(j-b)\Gamma(j)\Gamma(k-j+1)\Gamma(k+j+1-2b)}.
\]
The k-dependent ratio is at most one by log convexity of \(\Gamma\). One may take the explicit constant \(C=\sqrt2\). Indeed extending the remaining sum to infinity and putting \(l=j-1\) gives
\[
 \frac{2}{\Gamma(1/4)^2}\sum_{l\ge0}
 \frac{\Gamma(l+1/2)}{(l+1/4)l!}
 =\frac{2\sqrt\pi}{\Gamma(1/4)^2}
  \int_0^1 t^{-3/4}(1-t)^{-1/2}\,dt
 =\frac{2\pi}{\Gamma(1/4)\Gamma(3/4)}=\sqrt2 .
\] For the positive function \(g(z)=L(E,1+z)/z^r\), continued at zero, (H) gives a branch of \(\log g\) on a fixed neighborhood of \([0,1/8]\) real on that interval. Consequently it admits polynomials of degree \(k-1\) with uniform error \(O_E(\rho_E^{-k})\) for some \(\rho_E>1\). One direct proof maps \([0,1/8]\) to \([-1,1]\) and uses the Laurent expansion under \(x=(w+w^{-1})/2\) on a fixed small annulus about the unit circle. Coefficients decay geometrically and opposite powers combine to Chebyshev polynomials. The u's evaluate every such polynomial at zero by Lagrange interpolation. Their bounded absolute sum therefore bounds the interpolation error for \(\log g\) by \(O_E(\rho_E^{-k})\). Applying the same bound to the logarithmic errors of the A's and exponentiating proves the formula.

If all nonzero twist masses are changed by relative at most \(\eta<1\) with support fixed, the final multiplicative error lies between \(((1-\eta)/(1+\eta))^C\) and its reciprocal. Unlike extrapolation at equally spaced nodes, the amplification is bounded independently of m. If r is unknown, the nearest integer to \(\log(A_1/L_0(1+z_1))/\log(1/z_1)\) is r eventually, since the normalized quotient tends to \(1/L^*\). The nearest-integer decision can be expressed by comparing positive algebraic powers. This has no asserted effective stabilization index.

The estimate is numerical in character. There is no useful upper bound here for the algebraic heights of these products or a connection to \(\#\Sha(E)\) at higher rank. Consequently even this acceleration does not turn a near-integer into an exact coefficient.
