# F43. Positive Mellin density and one-sided bounds from the Euler region

## 1. Statement and scope

For the marked curve \(E:y^2=x^3-7585x\), retain the conductor, sign, central value and bin inputs from F37 Steps 16–18 and F42, general42 §2. Put \(A=\sqrt{N_E}/(2\pi)\), \(F(z)=A^z\Gamma(1+z)L(E,1+z)\), \(c_j=[z^j]F\). Then \(F\) is even, \(c_0=0\). Write \(G(w)=F(\sqrt w)/w\) by continuation at zero. The conclusions below do not need the very small F42 bound on \(c_2\).

1. The entire quotient \(D(z)=(F(z)-c_2z^2)/z^4\) has an everywhere strictly positive continuous bilateral Laplace density. In particular its conjugate Gram matrices on distinct complex points are strictly positive definite, in every size.
2. At any \(m\ge2\) distinct nodes \(9/25\le x_i\le4/9\), interpolate G by a polynomial \(P_m\) of degree less than m. Every node uses only the absolutely convergent Euler region of the original L-series. Then
\[
\begin{split}
0&<(-1)^{m-1}(P_m(0)-c_2)<10^{37}/143^m,\\
0&<(-1)^m(P'_m(0)-c_4)<3m\,10^{37}/143^m.
\end{split}                                                     \tag{1}
\]
The two linear combinations are explicit in §4. Thus odd and even lengths bracket both quantities independently. No estimate at the center is an input to these bounds. They use the known zero of the central value to define G.
3. The one-sided interpolation argument extends to all rational elliptic curves and every Taylor coefficient. It gives strict alternating inequalities with the *same* orientation for the rank test and the leading comparison after the appropriate sign in each degree. An arithmetic comparison with those inequalities is still required.

No calculation of the 600 complex-analytic samples or general proof of their comparison with the regulator is claimed. The final section explains a shorter conditional route for the analytic order.

## 2. A positive density despite signed Euler data

Use the F37 primitive \(H(t)=\sum_{n\ge1}(a_n/n)\exp(-ne^t/A)\), \(t\ge0\). Integration by parts gives \(F(z)=2z\int_0^\infty H(t)\sinh(zt)\,dt\) here. Put
\[
 P(v)=\int_v^\infty(t-v)^2 H(t)\,dt,\qquad v\ge0 .
\]
Then
\[
 D(z)=\int_0^\infty P(v)\cosh(vz)\,dv.                         \tag{2}
\]
Indeed the inner integral of \((t-v)^2\cosh(vz)\) from 0 to t equals \(2(\sinh(zt)-zt)/z^3\). All integrals converge absolutely and locally uniformly in z by the double exponential tail.

Let \(b(t)=v_i/1000\) on \([i/8,(i+1)/8)\), \(0\le i<80\), with the integer lower values in checks/mellin.log. The F37 pointwise lower bound is \(H\ge b\) there. The signs of b are negative up to \(a=44/8=11/2\), and positive afterwards. Direct integer addition gives
\[
 \int_0^{10}b(t)t^2dt=\frac{\sum_i v_i((i+1)^3-i^3)}{1536000}
                =\frac{80138291}{1536000}>52.
\]
For \(v\ge0\) the weight \(f_v(t)=(1-v/t)_+^2\) is nonnegative and increasing on \(t>0\) in the weak sense. Pointwise on the full interval,
\[
 t^2 f_v(t)H(t)\ge t^2 f_v(t)b(t)\ge t^2 f_v(a)b(t).
\]
The second inequality reverses the order of the two weights on each negative bin. For \(t\ge10\), \(q=\exp(-e^t/A)<1/3\), hence \(H(t)\ge q-2q^2/(1-q)>0\) by the Euler bound. The omitted tail contributes strictly even when \(v\ge10\). Consequently
\[
                      P(v)>52(1-2v/11)_+^2 .                 \tag{3}
\]
In particular the density \(P(|v|)/2\) on the entire real line has full support. This is stronger than separate signs of the Taylor coefficients. For distinct \(z_i\in\mathbf C\) the quadratic form of \(D(z_i+\overline z_j)\) integrates the squared modulus of an exponential polynomial. Vanishing implies the polynomial vanishes everywhere, hence has zero coefficients by differentiating at zero and the Vandermonde determinant. Similarly \((D^{(i+j)}(x))_{0\le i,j<d}\) is positive definite for any real x and any \(d\ge1\). In particular the sequence \(M_k=(2k)!\,c_{2k+4}\) satisfies \(M_kM_{k+2}>M_{k+1}^2\) for every k by strict Cauchy–Schwarz on the half-line. This argument does not apply to \(c_2\).

There is a related extremal formula for the absolute coefficient with only higher coefficients in the optimization:
\[
 c_4=\sup_{d\ge1} v_d^{\mathsf T} B_d^{-1} v_d,\quad
 v_d=(M_i)_{1\le i\le d},\quad B_d=(M_{i+j})_{1\le i,j\le d}.       \tag{4}
\]
Indeed the right sides are squared projection norms of the function 1 onto the span of \(v^2,\ldots,v^{2d}\) in \(L^2(P(v)dv)\) on the positive half-line. Their strict finite upper bound \(c_4\) follows from full support. If a function g is orthogonal to this union, reflect \(g(v)P(v)/2\) evenly. Its bilateral Laplace transform is entire by Cauchy–Schwarz and the tail decay. All nonconstant derivatives vanish at zero. The constant vanishes by Fourier decay along the imaginary axis. Fourier uniqueness gives \(g=0\) almost everywhere. Thus the projection norms increase to the stated limit. This supplies one family of strict lower bounds without small differences of singular terms.

## 3. The finite interpolation inequality

Let \(B(x)=\sum_{n\ge0}b_nx^n\) be entire with real coefficients. Use m distinct nodes \(0<l\le x_i\le u<R\), and suppose \(b_n\ge0\) for \(n\ge m\), with at least one strictly positive there. For its degree-below-m interpolant \(P_m\), any \(0\le j<m\), and \(U_R\ge\sum |b_n|R^n\), we have
\[
 0<(-1)^{m-1-j}([x^j]P_m-b_j)
       \le {m\choose j} l^{-j} U_R\left(\frac u{R-u}\right)^m .    \tag{5}
\]

For a proof let \(e_a,h_a\) be elementary and complete homogeneous symmetric functions of the nodes, with \(h_0=1\), \(h_a=0\) for \(a<0\), and \(e_a=0\) for \(a>m\). Divide \(x^{m+s}\) by \(\prod_i(x-x_i)\). Its quotient is \(\sum_{k=0}^s h_{s-k}x^k\) by the power series for \(\prod_i(1-x_i t)^{-1}\). Its remainder, the interpolant of that monomial, has coefficient of \(x^j\) equal to
\[
 (-1)^{m-1-j}\sum_{k=0}^j(-1)^k e_{m-j+k} h_{s-k}.
\]
The signed sum stripped of the factor outside lies in \((0,e_{m-j}h_s]\). To see this, a term in \(e_a h_b\) is a pair of index lists of lengths a and b. The first is strictly increasing, the second weakly increasing. Separate the pairs where the first minimum is at most the second, using infinity for an empty second list. Every remaining pair is matched with one of the first kind in \(e_{a+1}h_{b-1}\) by moving the first entry of the second list to the start of the first. This is a monomial-preserving bijection, with inverse obtained by moving the first minimum back. There are no unmatched pairs of the second kind at the final nonempty term. The alternating sum therefore counts exactly the pairs of the first kind at \(a=m-j,b=s\), and there is always such a pair. This is the hook Schur polynomial identity in elementary form.

Lower degrees below m are reproduced exactly. Summing the positive errors and bounding \(b_{m+s}\le U_R R^{-m-s}\) gives the upper bound \(U_R R^{-m}e_{m-j}\prod_i(1-x_i/R)^{-1}\). Use \(e_{m-j}\le{m\choose j} l^{-j}\prod_i x_i\) to obtain (5). In particular the sign is independent of the unknown coefficients of degrees below m.

## 4. Explicit simultaneous linear combinations

For the marked G, (2) implies strict positivity in all degrees at least one. At \(R=64\),
\[
 \sum_{n\ge0}|[w^n]G|64^n
     \le F(8)/64+2|c_2|
     \le 7000^8\,40320\cdot3/64+56000<10^{37}.
\]
Here \(|c_2|\le4A\) comes from F42's Mellin bound, and \(L(E,9)\le2\zeta(8)<3\) from \(|a_n|\le2n\). Now \(u/(R-u)=1/143\) for \(u=4/9\). This proves (1). Explicitly, put
\[
 \lambda_i=\prod_{k\ne i}\frac{x_k}{x_k-x_i},\qquad
 \nu_i=-\lambda_i\sum_{k\ne i}\frac1{x_k}.
\]
The estimates apply to \(\sum_i \lambda_i F(\sqrt{x_i})/x_i\) and \(\sum_i\nu_i F(\sqrt{x_i})/x_i\), respectively. Both use the *same* evaluations \(L(E,1+\sqrt{x_i})\) in the range \(8/5\) to \(5/3\), all strictly to the right of absolute convergence's boundary. No choice of square-root branch is needed if the positive roots are taken.

For \(m=600,601\), \(3m\,10^{37}/143^m<10^{-1250}\) by integer comparison. For equally spaced nodes spanning the designated interval, the amplification of errors on G is bounded by
\[
 \sum|\lambda_i|\le
 \frac{(2u(m-1)/(u-l))^{m-1}}{(m-1)!}<32^{m-1},
 \qquad
 \sum|\nu_i|\le3m\sum|\lambda_i|.
\]
This follows by multiplying the exact node spacings, the binomial theorem, and \(n!\ge(n/e)^n\) with \(e<3\). At these two m, errors of absolute size at most \(10^{-2170}\) per G value therefore contribute less than \(10^{-1260}\) to either output. Errors may swamp the sign of a very small interpolation error. For rigorous bounds retain each computed interval with its correct outward endpoint. The intrinsic interpolation error in (1) is separate from evaluation error.

A feasible improvement over brute-force Dirichlet truncation is to use F42's Fricke split. Truncating after n Euler coefficients costs at most \(16A\exp(-n/(2A))\) in each Taylor coefficient of F, as in general42 §2. Summing at \(\sqrt{x_i}\le2/3\) then dividing by \(x_i\ge9/25\) costs at most \(144 A\exp(-n/(2A))\) per G value. For \(n=72000000\) this is below \(10^{-2190}\), using \(A<7000\) and \(\log 10<2.31\). Numerical quadrature and rounding require additional control. We give error budgets here, not a second 1200-place replay. Neither a small signed interval nor (4) by itself proves an exact identity.

## 5. General curves and the arithmetic comparison

For an arbitrary rational elliptic curve, modularity gives the F42 formula
\[
 F(z)=\int_0^\infty h(t)(e^{zt}+\epsilon e^{-zt})\,dt,\qquad
 h(t)=x\sum_{n\ge1}a_n e^{-nx},\qquad x=e^t/A,
\]
with sign \(\epsilon\). For \(x\ge4\), \(q=e^{-x}<1/16\) and \(h(t)\ge xq(3-2/(1-q)^2)>xq/2\). This follows by majorizing \(n\ge2\) by \(2n\). Let T be any positive integer larger than \(\max(1,\log(4A))\). The negative part on \([0,T]\) has integral at most \(2A\) by general42 (1). The integral on \([T+1,T+2]\) is at least \(2\exp(-e^{T+2}/A)\). Hence every n with
\[
       ((T+1)/T)^n > A\exp(e^{T+2}/A)
\]
has strictly positive \(c_n\) when \((-1)^n=\epsilon\), and the other \(c_n\) vanish by parity. This gives an effective eventual sign threshold, with no input from ranks. At any such compatible \(n\ge1\), the density obtained by integrating \(h(t)(t-v)^{n-1}/(n-1)!\) on \(t\ge v\ge0\) is also strictly positive if the displayed bound holds for \(n-1\). Indeed removing the negative part bound and keeping just the good interval in this comparison, the weight \((1-v/t)_+^{n-1}\) favors the good interval. For \(v>T\) the omitted tail is strictly positive. Repeated Taylor integration gives the bilateral Laplace transform of its even reflection as the quotient after subtracting the Taylor polynomial through degree \(n-1\) and dividing by \(z^n\). The order of vanishing need not already be known.

For (5) apply the unrestricted interpolation to F itself with nodes in \([3/5,2/3]\), \(R=8\), \(U_R=8\cdot40320 A^8\). Indeed
\[
 \sum |c_n|8^n\le2\int_0^\infty |h(t)|e^{8t}dt
   \le4 A^8\sum_{k\ge1} k\int_0^\infty x^8e^{-kx}dx
   =4 A^8\,8!\,\zeta(8)<U_R .
\]
For m beyond the threshold the resulting error in degree j is at most \({m\choose j}(5/3)^j U_R/11^m\) with strict sign as in (5). This applies simultaneously to all candidate rank coefficients. It avoids evaluating any L-series at its center or along a path approaching it.

For clarity, suppose the algebraic rank r and regulator R of the full free lattice are given. Write \(\Lambda=\Omega C_{\rm fin} R/\#E(\mathbf Q)_{\rm tors}^2>0\). Put \(s_m=\#\Sha[m!]\), computable from finite descent under the F42 inputs. For all sufficiently large m, strong BSD implies
\[
 (-1)^{m-1-j}\left([x^j]P_m-\mathbf 1_{j=r}\Lambda s_m\right)>0
                    \qquad(0\le j\le r).                        \tag{6}
\]
Conversely, it suffices that (6) hold for unboundedly many m of *each* parity. Indeed where the sign for \(j=r\) is positive, the integers \(s_m\) are bounded along the subsequence by convergence. Monotonicity and cofinality then imply finiteness and stabilization, since the group is torsion. Taking the two parities gives exact equalities in all the required degrees. One can instead use the finite F42 basis and small-level tests followed by first-layer support exclusions, with the fixed S of that route. This is an exact reduction, and success of the inequalities is unproved.

## 6. External input and logical independence

The [19 December 2026 rank manuscript description](https://github.com/openai/math/blob/main/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/README.md) reports both inequalities for every rational elliptic curve. In the associated [Lean assembly](https://github.com/openai/math/blob/main/lean/OAI/NumberTheory/BSD.lean) the input called EllipticRank.upper is sufficient for the marked analytic order. The independently constructed four points imply algebraic rank at least four, so the inequality algebraic rank at most analytic rank forces analytic order at least four. In fact the weaker upper bound of analytic order plus one for the algebraic rank suffices here by evenness. The fixed positivity \(c_4>0\) then forces order exactly four and the unique displaced root of F42 is zero. No converse production of rational points is needed for this deduction.

This conditional corollary does not assume a high-rank coefficient formula or import a proof into the local Lean build. The [formalization guide](https://github.com/openai/math/blob/main/lean/docs/386.md) separately reports finiteness, which gives no order bound of the size required to force triviality. The comparator challenge statements define targets, not the accompanying proof files. The external formalization was not replayed here. Without its rank input this note leaves the displacement open. Even with both reported inputs, the arithmetic sign inequalities for the top coefficient still require proof.

