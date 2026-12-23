# F36. Independent check of the absolute count and two stronger consequences

## 1. Verdict and normalization

Equations (1)–(7) of general.md check out on their named inputs. The uniform substitution (3), unsigned twist moment (4) and lattice count (5) do not use (H), an order-of-vanishing identification or finiteness at the base. The absolute asymptotic (1) uses (H). Positivity of the first Taylor coefficient for taking its logarithm follows on (H) from nonvanishing on the real axis to the right of 1 and positivity in the Euler region. Nothing here proves the desired arithmetic upper bound on the means.

* The extension-field orders at 3 and 7 are \(4,16\) and \(8,64\) according to residue degree one or two. Together they exclude odd torsion. The missing abscissas \(\pm\sqrt{7585}\) and the necessary condition \(x^2=-7585\) for a half of \((0,0)\) exclude all further 2-power torsion. The inertia argument of F35 works at any prime of \(d>1\). With \(m=2\), the coefficient of \(G_d\#\Sha(E^d)\) in F35 Step 27 is \(4^{-1}2^{-4}=1/64\). Dividing the twist formula by \(256\Omega/\sqrt d\) gives precisely this same order. The dyadic equality uses only 2-primary finiteness under the restriction and isogeny facts in the [proof of Dokchitser–Dokchitser, Theorem 2.3](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n1-p11-p.pdf), as checked in F35.
* [Burungale–Tian, Theorem 1.1](https://arxiv.org/pdf/2506.03465) allows 2, including descent to the rationals. [Burungale–Flach, Corollary 2 and the following discussion](https://arxiv.org/pdf/2206.09874) applies to these rank-zero CM twists. If the rational twist has positive dyadic Selmer corank, the quadratic extension has dyadic corank at least five by isogeny after rationalization. If \(r_K\) is its point rank and \(s_K\) the dyadic corank, Kummer gives a numerator in \(b(d)\) of at least \(2q_2^{r_K}q_2^{s_K-r_K}\), from points and the divisible part of the obstruction group. In the nonvanishing case \(T_d\ll_E X^{3/2}\) implies each primary order divides the corresponding \(q_\ell\) for large X. At odd primes the minus part is exact since 2 is invertible. The point classes are all plus. The full Selmer count divides out exactly \(2m_y^4\), leaving \(T_ds_y\). In particular \(C_y/A_y=s_y\) for all large y.
* In [Radziwiłł–Soundararajan, Proposition 2 and (34)–(36)](https://arxiv.org/pdf/1403.7067) the diagonal requires \(nu\) square and contributes \((1+1/p)^{-1}\) at every \(p\mid nu\). With \(v=1\), this gives \(H_p\) for no insertion, \(w_p(U_p+V_p)/2\) for \(\chi^2\), and \(w_p(U_p-V_p)/2\) for \(\chi\). The factor after the split indicator is \(w_p U_p/2\). The factor 2 in the global main term is essential. Taking \(\epsilon=1/64\) and \(u\le J_y^2\) gives the normalized cost \(J_y^{-56/64+3/4}=J_y^{-1/8}\). The squarefree progression count has local factor \(((p-1)/(2p))/(1-p^{-2})=w_p/2\). Fixed smooth approximations suffice by positivity. The integral of \(\sqrt t\) from 1 to 4 is \(14/3\). Hence \(2(14/3)/(3\cdot256)=7/576\).
* With ordinary trace \(a_p\), \(\log H_p=(a_p^2-2p)/p^2+1/p+O(p^{-2})\). [Sheth, equation (4.1)](https://arxiv.org/pdf/2312.05236) gives \(-\log\log y+\text{constant}+o(1)\) for the sum of the first terms, independently of (H). This both justifies ordinary convergence and gives the extra \(-\tfrac12\log2\) from prime squares in (7). The symmetric-square logarithm has the same degree-one prime term up to \(O(p^{-2})\), making the Abel-limit identification sound.
* In (5) the two torsion translates give \(Q_y/B_y\to2/\sqrt R\) for the full abscissa height. Using (4) and (7), \(M_y^r A_y\) has logarithm tending in dyadic mean square to \(\log(7RW^*/(144\sqrt2))\). With \(C_y/A_y=s_y\), the residual numerical coefficient in (2) is \(2\cdot144^2/(16\cdot2592)=1\).

## 2. Analytic details

The signs in (6) follow from the shifted completed logarithmic derivative. The central term is \(-r/s\) in \(-L'/L(1+s)\), removed by the transform of \(+rt\) after division by s. The paired noncentral terms on (H) give \(-2/(s^2+\gamma^2)\). The inverse transform of \(\sum_{k\ge1}1/(k(k+s))\) is \(-\log(1-e^{-t})\). The zero count of [Sheth, Theorem 3.1](https://arxiv.org/pdf/2312.05236) gives square-summable bin masses \(O_E(\log(2+|k|)/(1+|k|))\). The translated smooth majorant and summable Fourier kernel give uniform local \(L^2\) convergence including tails. Pairing opposite shifts before transforming gives normally convergent paired transforms.

Partial summation gives \(B(t)/t-\int_t^\infty B(u)u^{-2}du\) with the stated minus sign. Its local \(L^2\) size is \(O_E(1/t)\) by summing unit-interval bounds. In the Abel step one should say that **s times** the Laplace transform is \(C+r(\log s+\gamma_{\rm E})+o(1)\), by \(s\int_0^\infty e^{-st}\log t\,dt=-\gamma_{\rm E}-\log s\). Hence \(C=\log L^*-r\gamma_{\rm E}\). For integer Y, \(\int_y^{y+1}dx/x\ge1/(2Y)\) on the dyadic block, so the step-function passage in (7) is valid. One passes the Euler statistic first, then incorporates (3)–(5). No growth bound on \(s_y\) is needed.

The one-sided Landau argument in §5 is sound. At a hypothetical positive real abscissa of the positive-part transform the bounded negative part and nonnegative positive part bound the real logarithm from below. This rules out a zero of L there before taking any local logarithm. There is no circular use of zero-freeness.

## 3. Finiteness from a weaker one-sided bound before (H)

Use the full \(Z_y\) of (2) and put
\[
 D_Y^+=Y^{-1}\sum_{Y\le y<2Y}\lambda^+(Z_y),\qquad
 \lambda^+(u)=\begin{cases}\lambda(u)&u>1,\\0&u\le1.\end{cases}
\]
Take \(Y=2^n\). Equations (2)–(5) and Hasse alone give
\[
                   \log Z_y=2\log s_y+O_E(\sqrt y).                 \tag{8}
\]
Indeed \(\sum_{\ell\le y}|\log U_\ell|\ll_E\sum_{n\le y}n^{-1/2}\), and the \(M_y\) contribution is smaller. All large y have nonzero samples by (4). I obtain
\[
 \Sha(E/\mathbf Q)\text{ finite}\ \Longrightarrow\ D_Y^+=O_E(\sqrt Y),
 \qquad
 \Sha(E/\mathbf Q)\text{ infinite}\ \Longrightarrow\
                   \limsup_{n\to\infty} D_Y^+/Y\ge16.                \tag{9}
\]

To prove this, \(\log X_y=8y+o(y)\) by the prime number theorem. If a fixed p-primary part is infinite then finiteness of its \(p^a\)-torsion for every a forces unbounded element orders, hence an element of order \(q_p\) at every sufficiently large level. Thus \(\log s_y\ge3\log X_y-\log p=24y+o(y)\), which more than suffices by (8). Otherwise infinitely many primes p occur in support. At the first integer \(n_p\) with \(p\le X_{n_p}^2\) one has
\[
                 \log p>2\log X_{n_p-1}=16n_p+o(n_p).
\]
All later groups contain an element of order p. Take the least dyadic \(Y\ge n_p\), so \(Y<2n_p\). Throughout that entire block (8) gives \(\log Z_y\ge 2\log p-O_E(\sqrt Y)\ge(16-o(1))Y\). These blocks are unbounded as p grows. This proves (9), using only \(\lambda^+(u)\ge\log^+u\). Conversely a finite group gives a bounded \(s_y\), proving the first assertion. In particular \(D_Y^+=o(Y)\) is equivalent to base finiteness without (H).

Consequently **any bounded dyadic mean of \(\lambda(Z_y)\)** forces (H), finiteness and rank equality for the marked curve. The first follows from §5 of general.md, the second from (9), and then the deterministic drift \(2(r-4)\log M_y\) in (1) forces \(r=4\) by boundedness of the absolute mean and Cauchy–Schwarz. Conversely those three assertions imply bounded mean. More precisely in that case
\[
 D_Y\longrightarrow \lambda\!\left((\#\Sha(E/\mathbf Q)/W)^2\right)
\]
since \(\lambda(e^t)\) is globally 2-Lipschitz, by its formula on each dyadic range. On the F35 exclusions and the alternating pairing for a finite elliptic-curve obstruction group, nontriviality gives \(\#\Sha\ge1193^2\). Thus even
\[
                 \limsup D_Y<\lambda\!\left(1193^4/(1+\epsilon_0)^2\right),
 \qquad \epsilon_0=11/(5905\cdot10^{420}),
\]
forces trivial support by the F30 window. Without using square order one can use \(1193^2/(1+\epsilon_0)^2\) inside \(\lambda\). Neither bound forces the exact coefficient in the absence of the vanishing mean or an additional arithmetic argument.

## 4. The separate statistic measures the rightmost zeros

Let \(D_Y^{+,0}\) be the preceding positive mean for \(Z_y^{(0)}\), which omits \(s_y\). Define \(\theta=\sup_\rho(\Re\rho-1)\) over nontrivial completed zeros. Symmetry and the Euler region give \(0\le\theta\le1/2\). Then
\[
 \boxed{\quad
 \limsup_{n\to\infty}\frac{\log(1+D^{+,0}_{2^n})}{n\log2}=\theta .
 \quad}                                                            \tag{10}
\]
Neither rank nor finiteness nor (H) is assumed. The same exponent is obtained from the full positive statistic if base finiteness holds. If the base group is infinite the full exponent is at least one by (9).

For the lower bound write \(\eta\) for the left side of (10). By (8) without \(s_y\), \(\eta\le1/2\). On \(\Re s>\eta\) the negative-part transform in general.md §5 converges by dyadic summation. Indeed for \(\eta<\sigma'<\Re s\) the positive means are eventually \(\le Y^{\sigma'}\), and the extra \(8\log M_y+O_E(1)\) is harmless. The same Landau argument now excludes any abscissa of the positive-part transform greater than \(\eta\) and gives zero-freeness for \(\Re s>\eta\) in the shifted variable. Thus \(\theta\le\eta\).

For the upper bound use the unconditional variant of (6). Write \(z=\rho-1\) and omit the central zero. In local \(L^2\),
\[
 B(t)=\log a-\gamma_{\rm E}-\log(1-e^{-t})
                           -\sum_{z\ne0}\frac{e^{zt}}{z}.
\]
The sum is grouped in pairs \(z,-z\), with multiplicities. Indeed the corresponding Laplace transforms of each negative pair give \(-2/(s^2-z^2)\), exactly the paired logarithmic derivative after division by s. For \([T,T+1]\), \(T\ge1\), the smooth majorant proof still works. The coefficients after translation are bounded by \(e^{\theta T}/|z|\). In cross terms the compactly supported smooth function is multiplied by \(e^{(\Re z+\Re z')u}\), whose derivatives on the support are uniformly bounded because \(|\Re z|\le1/2\). Two integrations by parts thus give the same summable kernel in the imaginary-frequency bins. This proves \(\|B\|_{L^2[T,T+1]}\ll_E e^{\theta T}\), also for tails of the zero sum with constants tending to zero. It justifies the transform on \(\Re s>1/2\) and inversion by uniqueness as before.

Before passing to any tail integral, partial summation gives
\[
 \sum_{\log n\le t}\frac{\Lambda_E(n)}{n\log n}
      =-r\log t+C_1+B(t)/t+\int_1^t B(u)u^{-2}\,du .
\]
The unit-interval \(L^2\) bound on the right is \(O_E((1+T)e^{\theta T})\), a deliberately loose bound valid also for \(\theta=0\). Prime squares in the change to \(P(e^t)\) cost \(O(1)\) by Hasse and ordinary Mertens, and higher powers are absolutely summable. Passing the Euler step function to the integer block gives mean absolute size \(O_E((1+\log Y)Y^\theta)\). By (2)–(5) with \(C_y=A_y\) this also bounds \(D_Y^{+,0}\), proving \(\eta\le\theta\). For a finite base group the full log differs by the bounded constant \(2\log\#\Sha\) eventually, so the same exponent holds.

These statements give threshold and growth equivalences. They supply no proof of an upper bound for the arithmetic positive means or of a vanishing absolute mean. The extensions here have not been formalized.
