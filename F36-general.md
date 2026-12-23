# F36. Absolute normalization by counts on the same elliptic curve

## Statement

Write \(D=7585,\ E:y^2=x^3-Dx,\ N=32D^2\). Use the rank, full period \(\Omega\), full-height regulator \(R\), torsion and component factors from F18. Let \(r=\operatorname{ord}_{s=1}L(E,s)\) and \(W^*=L^{(r)}(E,1)/(4r!\Omega R)\), with no rank assumption in this definition. Let (H) denote the assertion that all nontrivial zeros have real part one. The new result below gives an **absolute** limit, beyond the relative identity \(W_K^*/W^*=T_K\) of F35. The count uses finite Selmer groups of E over real quadratic fields and points on E over the rationals. No heights of generators, modular symbols, derivatives, period, arithmetic of a different curve or Euler traces are inputs to the count.

There is an explicitly given rational number \(Z_y>0\) for each integer \(y\ge2\) such that, on (H),
\[
 \boxed{\quad
 \log Z_y =
 2\log s_y -2\log W^* +2(r-4)\log M_y+e_y,\qquad
 \frac1Y\sum_{Y\le y<2Y}|e_y|^2\longrightarrow0.
 \quad}                                                        \tag{1}
\]
Here \(s_y=\#\Sha(E/\mathbf Q)[m_y]\) for explicit cofinal nested levels, and \(M_y=\prod_{\ell\le y}(1-1/\ell)^{-1}\) over primes. In particular a single dyadic block eventually distinguishes every fixed multiplicative discrepancy, in mean square of the logarithms. Separately there is a count giving \(1/(W^*)^2\) on (H) and \(r=4\), even if base finiteness is unknown.

There is a converse. Even a bounded dyadic mean of the **positive part** of \(\log Z_y\) implies (H), without first assuming the rank or finiteness. A sufficiently small fixed bound for the mean of \(|\log Z_y|\) forces the rank statement and finiteness. With the inherited prime exclusions this bound can be as large as any constant strictly below \(\log1193\), and it also forces trivial support using the F30 window. The vanishing-mean test below is equivalent to (H) and full marked BSD together. I do not prove the required upper bound on those arithmetic means. In particular there is no proof here that \(W=1\).

## 1. The finite counts

Set
\[
 J_y=\prod_{\ell\le y,\ \ell\nmid 2N}\ell,\quad X=J_y^8,\quad
 q_\ell=\ell^{\lfloor\log_\ell X^3\rfloor},\quad
 m_y=\prod_{\ell\le X^2}q_\ell.
\]
Use only \(X>2\), setting the output to 1 otherwise. Let \(\mathcal D_y\) consist of squarefree integers \(X\le d\le4X\), \(d\equiv1\bmod N\), with \((d/\ell)=+1\) for every \(\ell\mid J_y\). Thus every selected prime splits. Take \(K_d=\mathbf Q(\sqrt d)\) and let \(\sigma\) be its nontrivial automorphism. Define
\[
 b(d)=\frac{\#\operatorname{Sel}_{q_2}(E/K_d)}{2q_2^4}.
\]
When \(b(d)>X^2\), set \(a(d)=c(d)=0\). Otherwise take
\[
 a(d)= b(d)\!\!\prod_{2<\ell\le X^2}
       \#\ker\big(1+\sigma\mid\operatorname{Sel}_{q_\ell}(E/K_d)\big),
 \qquad
 c(d)=\frac{\#\operatorname{Sel}_{m_y}(E/K_d)}{2 m_y^4}.
\]
Write \(A_y,C_y\) for the sums of a,c each divided by \(\sqrt X\,\#\mathcal D_y\). The denominator counts **all** fields, including those assigned zero. Define
\[
 Q_y=\#\{P\in E(\mathbf Q)\setminus\{O\}: H(x(P))\le y\},
 \qquad
 B_y=\#\{v\in\mathbf Z^4:\ \sum_i v_i^2\le\sum_{n=1}^y 1/n\},
\]
where \(H(a/b)=\max(|a|,b)\) in lowest terms with \(b>0\). Finally put
\[
 Z_y=\frac{49}{2592}\left(\frac{B_y}{Q_y}\right)^4
                 \frac{C_y^2}{M_y^8 A_y^4}.                       \tag{2}
\]
Set \(Z_y=1\) for empty or zero samples. This exception occurs only finitely often by §3. The separate absolute statistic \(Z_y^{(0)}\) replaces \(C_y\) by \(A_y\). All of these are rational, nonnegative counts and operations with integers. The levels and fields grow rapidly, and this construction is not intended as a practical numerical algorithm.

## 2. Exact substitution and the role of the two eigenspaces

The torsion of \(E(K_d)\) has order two. At 3 and 7, even allowing residue fields of degree two, the orders divide \(16,64\) respectively since both traces are zero. Together these exclude all odd torsion. The other two-torsion abscissas require \(\sqrt D\), absent since \((d,D)=1\). A point halving \((0,0)\) would require \(x^2=-D\), impossible over this real field. Thus the extra splitting conditions at \(3,7,13\) in F35 are unnecessary here. The twist \(E^d\) also has torsion order two by embedding over \(K_d\).

If \(L(E^d,1)\ne0\), the CM rank-zero formula and F35 Steps 26–27 for this quadratic field give
\[
 E(K_d)=E(\mathbf Q),\qquad
 T_d=\#\big(\Sha(E/K_d)/\operatorname{res}\Sha(E/\mathbf Q)\big)
      =\frac{\sqrt d}{256\Omega}L(E^d,1).
\]
Indeed \(T_d=G_d\#\Sha(E^d)/64\), where \(G_d=\prod_{\ell\mid d}\#E[2](\mathbf F_\ell)\), and \(L(E^d,1)=4\Omega G_d\#\Sha(E^d)/\sqrt d\). The relative formula uses the arithmetic isogeny and restriction identities in [Dokchitser–Dokchitser, proof of Theorem 2.3](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n1-p11-p.pdf) only at two, where F18 proves the base group zero. The auxiliary formula is [Burungale–Flach, Corollary 2](https://arxiv.org/pdf/2206.09874). No base finiteness is assumed. The estimate \(|L(E^d,1)|\ll_E d\) follows from the split Mellin integral and \(|a_n|\le2n\). Thus \(T_d\ll_E X^{3/2}<X^2\) eventually and every primary order in it divides the corresponding \(q_\ell\). At two the entire primary contribution is \(b(d)\). At odd primes the idempotents \((1\pm\sigma)/2\) separate the original and twist summands exactly by restriction and corestriction. All point classes belong to the plus summand. The minus Selmer group at each indicated odd prime therefore gives precisely its factor in \(T_d\). The full count includes the old primary groups, truncated at \(m_y\).

If \(L(E^d,1)=0\), [Burungale–Tian, Theorem 1.1](https://arxiv.org/pdf/2506.03465) implies positive dyadic Selmer corank on the CM twist. The degree-two character isogeny implies additive coranks over the two rational constituents, so the full dyadic corank over \(K_d\) is at least five. Kummer, or passage to the divisible subgroup of the full Selmer group, gives \(b(d)\ge q_2>X^2\) for large X. Here \(E(K_d)[2^\infty]\) has order two as proved above. Consequently for all large y, uniformly over the selected fields,
\[
          a(d)=\frac{\sqrt d\,L(E^d,1)}{256\Omega},
          \qquad c(d)=s_y a(d).                                   \tag{3}
\]
The base primary groups enter the full count without any rank-zero formula for the base.


## 3. A raw, unsigned average with a growing splitting condition

Put \(U_\ell=(1-a_\ell/\ell+1/\ell)^{-1}\) at good primes and 1 at the additive primes. I claim **without (H)** that
\[
                 A_y\sim \frac7{576\Omega}\prod_{\ell\le y} U_\ell. \tag{4}
\]
Use the moment normalization of F33 Steps 6–8, with \(N_0=N\) and all omitted bad factors one. Put
\[
 w_\ell=(1+1/\ell)^{-1},\quad V_\ell=(1+a_\ell/\ell+1/\ell)^{-1},
 \quad H_\ell=1+w_\ell((U_\ell+V_\ell)/2-1),
 \quad \rho=N^{-1}\prod_{\ell\nmid 2N}(1-\ell^{-2}).
\]
Write \(H\) for the symmetric-square regularization of \(\prod H_\ell\) used in F33. In fact the ordinary product ordered by primes converges to H. Indeed
\[
 \log H_\ell=\frac{a_\ell^2-2\ell}{\ell^2}+\frac1\ell+O(\ell^{-2}).
\]
The first sum through y is \(-\log\log y+\mathrm{const}+o(1)\) by [Sheth, equation (4.1)](https://arxiv.org/pdf/2312.05236), the generalized Mertens theorem there, independent of the zero-line assumption on E. Prime Mertens cancels it. The logarithm of the incomplete symmetric-square factor differs from \(\log H_\ell\) by \(O(\ell^{-2})\) at its boundary 1. Abel's theorem on the logarithm as the real argument decreases to 1 therefore identifies the product with H, as the terms of prime-power degree at least two in that logarithm converge absolutely.

For any fixed smooth test \(\phi\) supported in a compact subinterval of \((0,\infty)\), sum over all positive fundamental discriminants in the progression with the splitting conditions, without imposing the interval yet. Insert
\(\prod_{\ell\mid J_y}(\chi_d(\ell)^2+\chi_d(\ell))/2\)
in [Radziwiłł–Soundararajan, Proposition 2 and (35)–(36)](https://arxiv.org/pdf/1403.7067). The sum of absolute coefficients is 1 and every argument divides \(J_y^2\). As in F33, arbitrary fixed tests follow by a finite partition into narrow intervals, rescaling each into a transition interval and taking differences of admissible smooth weights. Thus
\[
 \frac1X\sum_d\phi(d/X)L(E^d,1)
 =2\rho H\!\int\phi\,\prod_{\ell\mid J_y}\frac{w_\ell U_\ell}{2H_\ell}
       +O_{E,\phi}(X^{-7/64}J_y^{3/4}).
\]
The error is \(O_{E,\phi}(J_y^{-1/8})\). The positive product is \(J_y^{-o(1)}\), since its logarithm is \(O(\pi(y))=o(\log J_y)\) by Hasse and the prime number theorem. Separately
\[
 \#\mathcal D_y=3X\rho\prod_{\ell\mid J_y}(w_\ell/2)
                  +O_E(J_y\sqrt X)
\]
where **each** factor in the product is \(w_\ell/2\). This follows by the squarefree sieve on the \(O(J_y)\) admissible residue classes modulo \(NJ_y\), with error \(O_E(\sqrt X)\) per class including the truncated density tail. Squeeze \(\sqrt t\,{\bf1}_{[1,4]}(t)\) between fixed smooth majorants and minorants, then let their integral gap tend to zero. This is legitimate by (3) and nonnegativity on the compact supports, or by the rank-zero formula on all such discriminants. The integral is \(14/3\). Dividing by the field count and using \(H/\prod_{\ell\mid J_y}H_\ell\to1\) gives \(2(14/3)/(3\cdot256)=7/576\), proving (4). This argument requires no uniform derivative estimate for varying cutoffs.

By the bounded difference between the usual logarithmic abscissa height and the full canonical height, and elementary lattice counting in dimension four,
\[
 Q_y\sim\pi^2(\log y)^2/\sqrt R,\qquad
 B_y\sim(\pi^2/2)(\log y)^2,\qquad
 (B_y/Q_y)^4\to R^2/16 .                                          \tag{5}
\]
Indeed the ellipsoid of squared radius t for the height matrix has volume \((\pi^2/2)t^2/\sqrt R\), with two torsion translates. The \(O(1)\) change of t does not affect the asymptotic. The rational harmonic cutoff in \(B_y\) is asymptotic to \(\log y\).

## 4. The Euler statistic in logarithmic mean square

Here we give a direct proof to control whole dyadic blocks rather than discard an exceptional set. Assume (H). Put \(L^*=L^{(r)}(E,1)/r!>0\) and \(a=\sqrt N/(2\pi)\). For \(-L'/L(s)=\sum_n \Lambda_E(n)n^{-s}\) set
\[
 A(t)=\sum_{\log n\le t}\Lambda_E(n)/n,\qquad B(t)=A(t)+rt .
\]
Then for \(t>0\), as an identity locally in \(L^2\),
\[
 B(t)=\log a-\gamma_{\rm E}-\log(1-e^{-t})
                   -2\sum_{\gamma>0}\frac{\sin(\gamma t)}{\gamma},  \tag{6}
\]
where \(1\pm i\gamma\) are the noncentral completed zeros, with multiplicities.

Indeed the completed function divided by its central power is even in the shift s and entire of order at most one by the split Mellin formula. Pairing opposite zeros in Hadamard's product leaves only a constant factor by evenness. Hence the Laplace transform of B on real \(s>1/2\) is
\[
 \frac{-L'/L(1+s)+r/s}{s}
 =\frac{\log a+\psi(1+s)}s-\sum_{\gamma>0}\frac2{s^2+\gamma^2}.
\]
Here \(\psi\) is the logarithmic derivative of Gamma. Expand
\(\psi(1+s)=-\gamma_{\rm E}+\sum_{k\ge1}s/(k(k+s))\).
For the sine series group the frequencies \(\pm\gamma\) into unit bins. Their total absolute coefficients per bin are \(O_E(\log(2+|k|)/(1+|k|))\) by the usual completed zero count in unit intervals, e.g. [Sheth, Theorem 3.1](https://arxiv.org/pdf/2312.05236). These bounds are square summable. Majorize any translated unit interval by a translated nonnegative smooth compactly supported function. Expanding the squared integral costs at most a constant times the sum of squared bin masses, by Fourier decay \(O((1+|k-l|)^{-2})\) between bins k and l and \(2uv\le u^2+v^2\). The same estimate on tails proves convergence in \(L^2\) on each unit interval, uniformly under translation. This permits Laplace transformation and uniqueness proves (6). In particular B has uniformly bounded \(L^2\) norm on all unit intervals in \([1,\infty)\).

Partial summation now gives for \(t\ge1\), with a constant C,
\[
 \sum_{\log n\le t}\frac{\Lambda_E(n)}{n\log n}+r\log t
             =C+B(t)/t-\int_t^\infty B(u)u^{-2}\,du .
\]
The last two terms have \(L^2\) norm \(O_E(1/T)\) on \([T,T+1]\). Abel summation determines \(C=\log L^*-r\gamma_{\rm E}\). In detail multiply the Laplace transform of the original sum by s. This gives \(\log L(E,1+s)\) first for \(s>1/2\), then on \(\Re s>0\) by the displayed bounds and zero-freeness. As \(s\downarrow0\) the transform is \(C+r(\log s+\gamma_{\rm E})+o(1)\).

Putting \(x=e^t\), passing to \(\log\prod_{\ell\le x}U_\ell\) includes the extra prime squares between \(\sqrt x\) and x, contributing \(-\tfrac12\log2+o(1)\) by the same generalized Mertens estimate. All higher powers omitted cost \(o(1)\) by absolute convergence. Ordinary Mertens now gives
\[
 \log\prod_{\ell\le x} U_\ell
           = \log(L^*/\sqrt2)-r\log M_x+o_{L^2}(1) .              \tag{7}
\]
The meaning is vanishing squared integral against \(dx/x\) on \([Y,2Y]\). Both step functions are constant on every \([y,y+1)\), so this implies vanishing discrete mean square there. Combining (3)–(5) and (7) gives (1), using \(2592=2\cdot144^2/16\). Replacing \(C_y\) by \(A_y\) sets \(s_y=1\) in (1). No bound on the size of \(s_y\) was used.


## 5. One-sided converse without a zero or rank assumption

Suppose the dyadic mean of \(\log^+ Z_y\) is bounded, even just for \(Y=2^n\). Let \(P(x)=\sum_{\ell\le x}\log U_\ell\) and \(P_\pm=\max(\pm P,0)\). Equations (2)–(5), independent of (H), give
\[
 2P_-(y)\le\log^+Z_y+8\log M_y+O_E(1),
\]
since \(s_y\ge1\). Hence \(\int_1^\infty P_-(x)x^{-s-1}dx\) converges absolutely for \(\Re s>0\) by dyadic summation. For \(\Re s>1/2\),
\[
 s\int_1^\infty P(x)x^{-s-1}dx
      =\sum_\ell(\log U_\ell)\ell^{-s}
      =\log L(E,1+s)+K(s),
\]
where K is holomorphic on \(\Re s>0\). The linear terms at each prime agree and the remainders sum normally there by Hasse.

If the transform of \(P_+\) had positive abscissa of convergence \(\sigma_c\), its nonnegative integrand would force a singularity at the real point \(\sigma_c\). Indeed analyticity there gives a Taylor disc about a slightly larger real argument extending left of \(\sigma_c\). Expanding \(x^{s_0-s}\) under the integral for real \(s<s_0\) has nonnegative terms, so monotone convergence contradicts the abscissa. But on \(\Re s>\sigma_c\) the exponentiated identity gives \(L(E,1+s)=\exp(s\int P(x)x^{-s-1}dx-K(s))\). Approaching the real boundary from the right its real logarithm stays bounded below since the negative part stays bounded. The value at the boundary is nonzero. Taking a local logarithm therefore continues the positive-part transform. This contradiction proves \(\sigma_c\le0\), hence zero-freeness for \(\Re s>0\) in the shifted variable. The functional equation gives (H).

## 6. Integer jumps and exact tests

For \(u>0\) put \(v=\max(u,1/u)\), \(k=\lfloor\log_2 v\rfloor\) by integer comparison, and
\[
 \lambda(u)=k+v/2^k-1,\qquad
 D_Y=\frac1Y\sum_{Y\le y<2Y}\lambda(Z_y),\quad Y=2^n.
\]
This uses only rational operations. The continuous function \(\lambda\) increases in \(|\log u|\), and
\(|\log u|\le\lambda(u)\le|\log u|/\log 2\) by \(\log a\le a-1\) and concavity of \(\log_2 a\) on \([1,2]\).

**Fixed gap.** Assume \(\limsup D_Y<\lambda(1193)=10+169/1024\) using the inherited exclusions through 1187 of F35. Then (H) follows from §5. In each large block choose \(y_n\) with \(|\log Z_{y_n}|\le c<\log1193\) and \(e_{y_n}\to0\). Indeed choose a fixed threshold strictly between the limsup and \(\lambda(1193)\). Markov leaves a positive fraction below this threshold, and the minimum squared error on that fraction tends to zero by (1). The difference of \(\log M_{y_n}\) and \(\log M_{y_{n+1}}\) tends to zero by Mertens since these indices differ by at most a factor four. Thus
\[
 2\log(s_{y_{n+1}}/s_{y_n})\le2c+o(1)<2\log1193 .
\]
Nested finite torsion groups give an integer ratio whose prime factors if any are at least 1193. Hence \(s_y\) is eventually constant, and cofinality and torsion give finiteness. Equation (1) on the chosen subsequence forces \(r=4\) since \(\log M_y\to\infty\). The F30 window now applies. Even one nontrivial prime factor contradicts \(|2\log(\#\Sha/W)|\le c\), using only \(0.999<W<1.001\). Thus the base group vanishes. With no computational exclusion after F18, use 3 in place of 1193.

**Exact test.** Without the numerical window or exclusions,
\[
 D_{2^n}\to0\quad\Longleftrightarrow\quad
          \text{(H) and full marked BSD}.
\]
Indeed the argument with minimum jump 2 gives (H), finiteness and \(r=4\), and (1) forces \(W=\#\Sha\). Conversely these conclusions cancel the constant in (1) eventually and the mean absolute error tends to zero by Cauchy–Schwarz. This is an equivalence, not a proof of the required mean estimate. Equations (3)–(5) and §5 are independent of (H). The absolute recovery (1) assumes (H) only in addition to those inputs. Neither the small fixed gap nor the vanishing mean is proved here.

**Finite formal targets.** Check \(2\cdot144^2=16\cdot2592\) and the substitution \(B^4/Q^4=R^2/16,\ C=sA,\ M^4 A=7RW/(144\sqrt2)\) in (2), giving \(s^2/W^2\). The integer jump lemma takes \(s'>0\) divisible by \(s>0\), ratio either 1 or at least 1193 and \((s')^2<1193^2s^2\), and concludes \(s'=s\). Markov selection uses that mean below \(c<d\) for nonnegative entries forces more than a \(1-c/d\) fraction below d.

