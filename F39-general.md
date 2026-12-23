# F39. A signed first correction for the original Selmer average

## 1. Results

Use the original \(T_j\) of F37 Steps 21–23 and F38 Steps 1–3, including the upper clamp, the harmonic integer ball, the naive point cutoff and the sharp field interval. No observation is changed. Write \(r=\operatorname{rank}E(\mathbf Q)\), \(r_0=\operatorname{ord}_1L(E,s)\), \(B=t^2/(\Omega C R)\) with torsion order t, full period, finite component product and full abscissa regulator. Write \(W^*=B L^{(r_0)}(1)/r_0!\), and \(W=W^*\) on rank four for the marked curve \(E:y^2=x^3-7585x\).

**Marked estimate.** On the arithmetic raw-count and interval inputs of F38, if the analytic order is four, then
\[
 T_j=-2\log W+d_j+\frac{\Lambda_E}{j}+o_E(1/j),
 \qquad 80<\Lambda_E<200,                                      \tag{1}
\]
where \(d_j\ge0\) is exactly the excess integral of F38. If the base Sha is finite, \(d_j=2\log\#\Sha+O_E(e^{-c_E j})\). In particular, independently of any hit estimate or the absolute leading identity, on rank and finiteness the true averages approach their limiting constant **from above**, with
\[
 \frac{80}j < T_j-2\log(\#\Sha/W)<\frac{200}j
\]
for every sufficiently large j. Without finiteness the lower bound \(T_j>-2\log W+80/j\) still holds on rank four. For instance, the F38 window gives \(T_j>80/j-3.5\cdot10^{-1207}\) eventually on that branch. The onset is not made effective. On full marked BSD the unscaled data therefore cannot have \(T_j=o(1/j)\).

Without assuming either rank or finiteness, the same positive first correction holds after subtracting the exact analytic coefficient \(a_j\) and \(d_j\). This leads to a test on **three consecutive indices**, unlike the separated indices in F38. If along an unbounded sequence
\[
 |T_j|\le1,\quad j|T_{j+1}-T_j|\le1,\quad
                    j(T_{j+2}-T_{j+1})\le40,                     \tag{2}
\]
then rank four and finiteness follow and Sha is trivial on the F38 window. In particular
\[
 \boxed{\ \text{full marked BSD}\iff
 \text{infinitely often }\quad 80<jT_j<200,\quad
       j|T_{j+1}-T_j|\le1,\quad j(T_{j+2}-T_{j+1})\le40 .\ }      \tag{3}
\]
The missing step remains a proof of this recurrence, not a numerical refinement of the window.

**General curves.** Use the original positive weights and the general raw count of F38 records/general38 §1. For every such E, including without a zero-free hypothesis, there is a fixed positive integer \(m_E\) with
\[
 \max_{0\le i<m_E} T_{j+i}\ \ge -2r\log j-O_E(1)
\]
for every large j. If the original open image disk contains an L-zero, that maximum grows at least exponentially. A short-interval criterion in §6 proves the arithmetic formula from just a sparse collection of small blocks. The direct Euler input in F38 Step 27 is a different statistic and is not substituted here.

**Dependency boundary.** The arithmetic transfer, canonical height conventions and F37 marked moment certificate are used as in F38. The auxiliary family needs exact rank-zero BSD on nonvanishing twists and the dyadic corank-zero converse, supplied for the marked maximal-CM twists by [Burungale–Flach, Corollary 2](https://arxiv.org/pdf/2206.09874) and [Burungale–Tian, Theorem 1.1](https://arxiv.org/pdf/2506.03465), retained as hypotheses for general E. The [MIT comparison report](https://math.mit.edu/~drew/openai-bsd/index.html) describes separate results on rational rank equality, Sha finiteness and elliptic RH. Importing just the first two specializes (1) to a convergent sequence without any RH input. The report does not assert the rational higher-rank coefficient. No external proof export was replayed here. The marked implication (2), equivalence (3) and general block lower bounds do not use those three results.

## 2. Isolating the geometric correction

Keep \(u\ge0,\ y=\lfloor e^u\rfloor,\ z(w)=\log(64-63w)/8,\ b=63/64,\ \kappa=63/8\). Write
\[
 \mu_j(u)=\kappa e^{-z(0)u}b^j(u/8)_j/j!,\qquad
 a_j=\kappa[w^j]\frac{-2\log L(E,1+z)+2r\log z-2\log B}{z},
\]
where \((x)_j\) denotes the rising factorial. With \(f_0=\log Z_y^0,\ f=\min(\log Z_y,\sqrt y)\), define \(d_j=\int_0^\infty (f-f_0)_+\mu_j\,du\). For the vector and rational point counts \(B_y,Q_y\), put \(V_r=\operatorname{vol}\{|x|\le1\}\) in dimension r, \(c_Q=tV_r/\sqrt R\), \(c_B=V_r\). The marked count omits O as originally. In other ranks use the F38 convention including O. Then for some \(c_E>0\),
\[
 T_j-a_j-d_j =
 4\int_1^\infty
 \left\{\log\frac{B_y}{c_B u^{r/2}}-
        \log\frac{Q_y}{c_Q u^{r/2}}\right\}\mu_j(u)\,du
        +O_E(e^{-c_E j}).                                      \tag{4}
\]
Undefined initial logarithms may be set to zero. The proof requires quantitative control of the original twist average. A mere asymptotic equivalence would not justify (4).

**Sharp interval.** Write \(J=\prod_{p\le y,\ p\nmid 2N}p,\ X=J^8\) and \(H_p,U_p,H\) as in F38 records/general38 §1. Retain the factor \(H/\prod_{p\mid J}H_p\) in that proof instead of replacing it by one. The raw mean is then
\[
 A_y=\frac{28\eta}{9\cdot2^{n_2}\Omega_\delta C}
 \left(\prod_{p\le y}U_p\right)\frac{H}{\prod_{p\mid J}H_p}
        (1+O_E(e^{-\sqrt y})).
\]
Here the sign, dyadic corank, real-component and period factors are precisely the ones in F38. For fixed smooth tests supported in \([1/2,5]\), the normalized central-value moment has error \(O_{E,\phi}(J^{-1/8})\) by [Radziwiłł–Soundararajan, Proposition 2 and (35)–(36)](https://arxiv.org/pdf/1403.7067), inserting the split indicators, with \(\epsilon=1/64\). Fixed smooth tests follow by partition, rescaling and differences of admissible weights on transition intervals as in F33. Divide the resulting error functionals by \(J^{-1/8}\). They are continuous linear functionals on the Fréchet space of smooth functions with that fixed support, pointwise bounded, hence bounded by a common multiple of the largest derivative supremum through some fixed order k. Smoothly squeeze \(\sqrt t\,{\bf1}_{[1,4]}\) between two weights with transition width \(e^{-\sqrt y}\), integral gap \(O(e^{-\sqrt y})\), and seminorm \(O_k(e^{k\sqrt y})\). This is valid by nonnegativity. Since \(\log J\sim y\) and the main local product is \(J^{-o(1)}\), the normalized relative errors are smaller than that gap. The squarefree count error \(O_E(J/\sqrt X)\) in density is smaller as well. This proves the assertion including the sharp cutoff.

**Averaged Euler terms.** The Laplace transform of each discarded arithmetic error below is holomorphic for \(\Re s>0\) and through \(s=0\). Hence its composition with \(z(w)\) is holomorphic on a disk of radius greater than one, since \(\Re z(w)>0\) on the closed unit disk except at 1. Multiplication by \(\kappa\) and coefficient extraction thus make the error exponentially small. Exchanges near w equal to zero follow from absolute convergence. For the elementary \(O(e^{-c u})\) errors the same conclusion holds immediately.

Here are details showing why no effective PNT for a symmetric square is necessary. Let \(D_2(s)=\sum_{n\ge1}|a_n/\sqrt n|^2 n^{-s}\) for the Euler coefficients. Use the classical Rankin–Selberg simple pole with positive residue at 1, as in F33 Step 10. Equivalently unfold \(y^2|f(z)|^2\) against the Eisenstein series at infinity for the newform, whose constant positive residue integrates to a positive multiple of the Petersson norm. The resulting factor \(\Gamma(s+1)/(4\pi)^{s+1}\) times \(D_2(s)\) has that same pole. This proof also works at nonsquarefree level. On \(\Re s>0\) the following identities hold up to additive functions holomorphic near zero:
\[
 \sum_{p\nmid2N}\log H_p\,p^{-s}=\log D_2(1+s)-\log\zeta(1+s)+\text{holomorphic},
\]
\[
 U(s):=\sum_{p\nmid2N}\frac{a_p^2-2p}{2p^{2+s}}
 =\tfrac12\log D_2(1+s)-\log\zeta(1+s)+\text{holomorphic}.
\]
Indeed the first-order coefficients agree by \(\log H_p=(a_p^2-p)/p^2+O(p^{-2})\). Higher-degree errors converge normally near zero by the Hecke bounds, with finitely many small-prime local logarithms regular there. Both \(D_2\) and zeta have simple poles at one.

* The first series is regular at zero with value \(\log H\) by the regularization in F38 or Abel convergence using [Sheth (4.1)](https://arxiv.org/pdf/2312.05236). Thus the transform of the log tail of H divides a vanishing analytic numerator by s.
* The extra prime squares in the prime product relative to the prime-power sum have transform \((U(s)-U(2s))/s\), up to harmless fixed primes. Since \(U(s)=\tfrac12\log s+\text{holomorphic}\), adding \(\tfrac12\log2\) cancels the pole. Extra powers of degree at least three cost \(O(e^{-u/12})\) by factoring \((p^k/e^u)^{1/12}\) into their absolute majorant.
* The transform of \(\log M_y-\log u-\gamma\), where \(M_y=\prod_{p\le y}(1-1/p)^{-1}\), has numerator
\[
 \log(s\zeta(1+s))+\sum_{p,k\ge2}^{\prime}
            \frac{p^{-s}-p^{-ks}}{kp^k}
\]
over s, with the prime denoting summation over all primes p and integers \(k\ge2\). This too is removable at zero.

For negative sign the area approximation \(P_y\) to the period ratio in F37 has error \(O_E(y^{-1/2})\). Indeed the tails outside \(|x|\le y\) for the completed-square cubic cost \(O_E(y^{-1/2})\), and the vertical cutoff y costs \(O_E(y^{-1})\) near its simple roots. In the retained rectangle the graph splits into a fixed number of monotone arcs and their boundary boxes have total area \(O_E(y2^{-y})\). For positive sign there is no ratio error. The square correction cancels the fixed \(-\log 2\) as in F38. The discarded upper tail past \(j^2\) costs exponentially little by positivity and comparison at small positive w with \(z(w)>1/2\). A fixed initial u interval costs exponentially little by Cauchy on a larger disk. These facts and the Laplace identity in F38 prove (4).

## 3. The geometric calculation

Write \(h(P)\) for the full canonical abscissa height and \(d_x(P)=h(P)-\log H(x(P))\), with height zero at O. This bounded difference extends continuously to the closure K of rational points in a product of the real and finitely many p-adic point groups. Indeed represent the multiplication-by-two abscissa map by coprime integral homogeneous quartics F,G. At every place take
\[
 \epsilon_v([a:b])=\log\frac{\max(|F(a,b)|_v,|G(a,b)|_v)}
                                  {\max(|a|_v,|b|_v)^4}.
\]
These are continuous, uniformly bounded at each place, and identically zero outside infinity and primes of the resultant. The product formula and telescoping give \(d_x(P)=\sum_{k\ge0}4^{-k-1}\sum_v\epsilon_v(x(2^kP))\), a uniformly convergent series. Include any further finite places needed for the marked calculation. Write \(\bar d_x\) for its Haar mean on K.

For \(r\ge4\), the right side of (4) equals
\[
                2r\kappa(\gamma-\bar d_x)/j+o_E(1/j).             \tag{5}
\]
For \(r\ge1\) it is \(O_E(j^{-1/2})\) even without the sharper lattice argument. At rank zero it is exponentially small. The distinguished scale \(j^{-1}\) in (5) requires the smoothness of the original weights in the radial variable.

Here are full details of the lattice argument. Let \(R_j=\sqrt j\), written as R for the remainder of this section only, and put \(a=1/\kappa\). The measures \(\mu_j\,du\) have mass \(1+O(e^{-c j})\), mean \(aj+O(1)\), variance \(O(j)\) after normalization, by the generating functions \(\kappa/z,\kappa/z^2,2\kappa/z^3\). Outside \(aj/2<u<2aj\) their mass is \(O(e^{-c j})\) by exponential tilting. Indeed the mass series for weight \(e^{\theta u}\) is \(\kappa/(z(w)-\theta)\), with sole pole near one at \(w_\theta=(64-e^{8\theta})/63\) for fixed sufficiently small \(|\theta|\), and \(-\log w_\theta=a\theta+O(\theta^2)\). Apply Markov for small fixed positive and negative \(\theta\). Polynomial factors in u do not change this consequence. Insert a smooth cutoff \(\chi(u/j)\) equal to one on that interval and supported in \(a/4<u/j<4a\).

For every fixed \(l\ge0\) and every positive integer M the truncated density \(\phi_j=\chi\mu_j\) satisfies
\[
 |\phi_j^{(l)}(u)|\ll_{l,M} R^{-1-l}
          (1+|u-aj|/R)^{-M}.
\]
To see this, differentiate the log density. On the support its first derivative is
\[
 -z(0)+\tfrac18\sum_{i=0}^{j-1}(u/8+i)^{-1}
   =-z(0)+\tfrac18\log(1+8j/u)+O(j^{-1}).
\]
This vanishes to \(O(j^{-1})\) at \(aj\). Its second log derivative is negative of size comparable to \(j^{-1}\) there and throughout the support, with higher log derivatives of order k bounded by \(O_k(j^{1-k})\). The density at \(aj\) is \(O(1/R)\) by the bounded total integral and a matching lower comparison within distance R. Integrating the derivative estimates gives a Gaussian bound with scale R, and differentiating gives the stated estimates.

Use a fixed Euclidean lattice after a linear change turning the height form into \(|x|^2\). The unshifted count of points in a ball of radius \(R'\asymp R\) equals its volume divided by covolume plus \(o(R^{r-1})\) uniformly for \(r\ge2\). One elementary proof sandwiches by convolution of balls of radii \(R'\pm\epsilon\) with a nonnegative smooth probability bump of fixed radius \(\epsilon\). At nonzero dual frequencies the Fourier transform of the ball is \(O(R^{(r-1)/2}|\xi|^{-(r+1)/2})\) by integration over the boundary. The bump provides summability. Divide by \(R^{r-1}\), pass to infinity and then let \(\epsilon\downarrow0\). A bounded shift of the squared radius preserves this error by the same sandwich. Thus replacing each log in (4) by its relative count discrepancy incurs \(o(R^{-2})\) for \(r\ge2\). For the rough assertion in all positive ranks use just \(O(R^{r-1})\) by covering with fundamental cells.

Set \(W(u)=\phi_j(u)u^{-r/2}\), zero outside the cutoff, and \(K_j(x)=\int_{|x|^2}^\infty W(u)du\). The weighted unshifted count discrepancy, after division by the leading constant \(c_B\) or \(c_Q\), is \(O_E(R^{-(r+1)/2})\) by Poisson summation. In detail, any fixed positive-order spatial derivative of \(K_j\) is supported in an annulus of radii comparable to R and bounded by
\[
 O_{M,E}\big(R^{-r}(1+||x|-\sqrt a R|)^{-M}\big).
\]
Each term is radial times a polynomial in the angular coordinates of bounded degree, by the estimates for \(\phi_j\). After differentiating N times in the frequency direction and integrating on spheres, the Fourier transform at \(\xi\ne0\) is bounded by
\[
 C_{N,E}|\xi|^{-N} R^{-1}(1+R|\xi|)^{-(r-1)/2}.
\]
For clarity, the spherical bound with polynomial amplitude follows by rotating to the frequency axis and slicing. The integrals reduce to polynomials in v times \((1-v^2)^{(r-3)/2+l}\) on \([-1,1]\) with nonnegative integer l. The endpoint intervals of width inverse frequency have the claimed decay. On successive dyadic strips of distance d from an endpoint, integration by parts n times with smooth cutoffs gives \(O(d^{(r-1)/2+l}(1+dR|\xi|)^{-n})\), summable for sufficiently large n. This also verifies the boundary estimate above. Summing over nonzero dual frequencies with \(N>r\) proves the claim. In particular the unshifted contribution is \(o(j^{-1})\) for \(r\ge4\).

Now use the actual shift of the squared cutoff. For points this is exactly \(d_x(P)\), since the naive height is integral and comparison with \(\lfloor e^u\rfloor\) is the same as comparison with \(e^u\). For integer vectors it is \(\gamma+O(e^{-u})\) by the harmonic cutoff. Sandwich by the two constant shifts differing by the uniform exponentially small error on the annulus. For a bounded shift D at squared length v the extra integral is
\[
 \int_{v-D}^v W(u)\,du=D W(v)+O_E\Big(\sup_{|u-v|\le C_E}|W'(u)|\Big).
\]
The summed error is \(O_E(R^{-3})\). Indeed the derivative bound is \(O(R^{-r-2})\) with the rapid width-one radial decay above, and each unit shell contains \(O_E(R^{r-1})\) lattice points by cell covering. Omission of O in rank four costs \(O(R^{-4})\).

The weighted sum of \(d_x(P)W(h(P))\) over points is
\[
        \bar d_x\,c_Q\,\frac r2\int W(u)u^{r/2-1}du+o(R^{-2}).
\]
To justify this last equidistribution, approximate the continuous function on K uniformly by finite linear combinations of characters. Characters of the real circle with its finite component and of the finite quotients of the compact p-adic groups separate points, so Stone–Weierstrass applies on the closure. For a character nontrivial on rational torsion the sum vanishes. A character trivial on torsion and nontrivial on K induces a nonintegral frequency on the free lattice by density. Apply the same Poisson bound to \(W(|x|^2)\) on this shifted dual lattice, gaining an extra \(R^{-1}\) since the amplitude is \(O(R^{-r-1})\). No frequency is zero. For the trivial character the zero frequency gives the displayed polar integral. The remaining terms are \(O_E(R^{-(r+3)/2})\) for each fixed character, hence \(o(R^{-2})\) for \(r\ge2\). The total absolute weight is \(O(R^{-2})\), so approximation needs no quantitative bound for near-resonances. Finally \(\int W(u)u^{r/2-1}du=\kappa/j+o(1/j)\) by concentration. For the ball the corresponding mean shift is \(\gamma\). With the factor four and sign in (4) this proves (5).

## 4. The sign for the marked curve

Put \(D=7585\), and write \(x=a/b\) in reduced coordinates. F18 (1) gives away from torsion
\[
 d_x(P)=\frac12\log\frac{x^2+D}{\max(1,x^2)}
       -\frac12\log(\epsilon d)+\frac14 e(2P),
 \qquad d=\gcd(a,D),\quad
 \epsilon=\begin{cases}2&a,b\text{ odd},\\1&\text{otherwise},\end{cases}
\]
where \(0\le e(2P)\le2\log2/3\). The first term extends at infinity. The finite factors are locally constant on the respective local projective lines for the squarefree D. The equation and bounds extend by continuity from nontorsion points, dense since K is an infinite compact group. By the F18 squareclass calculation the four absolute classes \(d=1,41,185,7585\) have equal weight. Indeed absolute squareclass is a surjective homomorphism on rational points to the four classes, and the continuous finite-valued formula for d extends it to K. Hence the mean of \(\log d\) is \((\log D)/2\).

Projection to the real group gives full Haar measure since there is a nontorsion double and T exchanges the components. Pair the two abscissas \(\sqrt D/v,-\sqrt D\,v\) by translation by T, \(0<v\le1\). The mean of the first term within this pair equals
\[
 \tfrac12\log(1+v^2)+\tfrac12\min(-\log v,\log\sqrt D).
\]
By invariant differential the density of v is proportional to \(v^{-1/2}(1-v^2)^{-1/2}\). The expected \(-\log v\) is at most 2, since with base density \(v^{-1/2}/2\) its mean is 2 and the additional factor is increasing while the logarithm here decreases. The covariance sign follows by two independent copies, or by truncating the endpoint factors first. Therefore
\[
 -\tfrac14\log D-\tfrac12\log2\le\bar d_x
 \le 1+\tfrac23\log2-\tfrac14\log D.
\]
Using \(8.9<\log D<8.95,\ \log2<0.70,\ 0.55<\gamma<0.58\) gives
\[
                80<\Lambda_E=63(\gamma-\bar d_x)<200.
\]
The gamma bounds follow for example from \(H_{256}-\log256-1/256<\gamma<H_{256}-\log256\) and the atanh series for \(\log2\).

When rank is four the F38 disk argument removes the single pole \(-2\log W/(1-w)\) from the generating function of \(a_j\), leaving exponentially decaying coefficients. Finiteness makes the excess eventually constant in u, giving its exponential estimate. This proves (1). No claim of a computable threshold for the two inequalities follows from the character approximation.

## 5. The consecutive-index test

Here is a useful strengthened form of F38 Steps 11–13, valid in all ranks on the same arithmetic levels. Whenever \(d_k=O_E(\log k)\), there is a number \(L_k=O_E(\log k)\) and nonnegative \(R_i\) for \(k/2\le i\le k\) such that
\[
 d_i=L_k+R_i+O_E(e^{-c k}),\qquad R_{i+1}\ge16R_i\quad(i<k).
                                                               \tag{6}
\]
For completeness, \(s_y=\#\Sha[m_y]\) is nested and cofinal. A late jump at Y has \(\log s_Y\ge Y\) by the old versus new prime cutoff argument of F38 Step 6. At large u the excess integrand is
\(\min(2\log s_y,\sqrt y-f_0(u))\), the second argument at least \(\sqrt y/2\). The mass above \(u_*=k/(2\kappa)\) tends to one, so \(\log s_{\lfloor e^{u_*}\rfloor}=O_E(\log k)\). This rules out jumps from k to \(e^{u_*}\). A jump with \(u_*<\log Y\le128k\) would force excess \(\gg e^{u/2}\) on \([\log Y,\log Y+1]\). There the logarithm of \(e^{u/2}\mu_k(u)\) divided by k has main term
\[
 (1+v)\log(1+v)-v\log v+\log(63/64)-(\log64-4)v,\qquad v=u/(8k),
\]
with error \(O(\log k/k)\) uniformly by Stirling. It exceeds \(0.02\) in the limit by concavity and the two endpoints \(1/126,16\), as in F38. Thus this jump is excluded too. On \([\log k,128k]\) the excess is exactly a fixed \(L_k=2\log s_k\) since the upper argument exceeds it. Below \(\log k\) the integrated error is exponentially small by Cauchy on a larger circle. The missing constant on the far tail now costs exponentially little by the tilting proof of §3. Take \(R_i\) to integrate just the true excess on \(u>128k\). The successive density ratio is at least \((63/64)(17k-1)/k>16\) there for large k. This proves (6).

In the marked case put \(F(z)=A^z\Gamma(1+z)L(E,1+z)\), \(A=\sqrt{32}\,7585/(2\pi)\). F38 Steps 4–5 say that if \(F''(0)<0\), \(a_j\) grows exponentially to positive infinity. This is incompatible with (2). For the remaining cases \(r_0=2\) or 4 and the only possible singularity in the closed disk is central. More precisely
\[
 a_{i+1}-a_i=\frac{2(r_0-4)}{i+1}+O_E(i^{-2}).
\]
Indeed after subtracting constant and harmonic poles the generating function is an analytic function plus \(\log(1-w)\) times one analytic in a larger disk. Taking first differences multiplies the latter log by \(1-w\), whose resulting coefficients are \(O(i^{-2})\), preserved under convolution with exponentially decreasing coefficients.

In (2) put \(k=j+2\). We have \(T_k\le1+41/j\), hence \(d_k=O_E(\log k)\). Suppose \(r_0=2\). Equations (4)–(6) and \(j|T_{j+1}-T_j|\le1\) give
\[
 j R_{j+1}\ge j(R_{j+1}-R_j)\ge3+o(1).
\]
The common geometric term \(\Lambda_E/i+o(1/i)\) contributes \(o(1)\) to each rescaled difference. Therefore
\[
 j(T_{j+2}-T_{j+1})\ge-4+15\cdot3+o(1)=41+o(1),
\]
contradicting 40. Thus rank equality follows. Infinite Sha would force the excess integrand to infinity and therefore \(d_j\to\infty\), impossible. Equation (1) gives \(|2\log(\#\Sha/W)|\le1\), forcing triviality by \(2\log(2/1.001)>1\) and the F38 window. With \(80<jT_j<200\) we also get exact equality. Conversely full marked BSD gives \(jT_j\to\Lambda_E\) and both rescaled consecutive differences tend to zero by (1). This proves (2)–(3).

## 6. General curves with the original positive weights

Use the same \(T_j\) and low-rank inputs for E. Write \(\mathcal D\) for the assertion \(L(E,1+z(w))\ne0\) on \(|w|<1\). This small region does not include the central point. Write \(h_j=\lceil j^{3/4}\rceil\). Then
\[
 \boxed{\max_{j\le i\le j+2h_j}|T_i|\le j^{-1/3}
          \text{ for unbounded j}
 \quad\Longleftrightarrow\quad
 \mathcal D\ \text{and full BSD for E}.}                         \tag{7}
\]
In particular the implication from arithmetic hits has no zero hypothesis. For an equivalence to full BSD alone one may use the external elliptic RH result or separately verify \(\mathcal D\). F38 Steps 26–29 avoid this extra condition by changing the observations.

**Interior zero obstruction.** If \(\mathcal D\) fails, let \(\rho<1\) be the smallest modulus of a zero in w, and write the finitely many at that modulus as \(\xi_l=\rho\omega_l\) with multiplicities \(n_l\). Here \(\rho>0\) by absolute Euler convergence at \(z(0)\). Factor those zeros on a slightly larger disk free of other zeros, still of radius below one. Expanding the logarithms yields
\[
 a_j=\frac{\rho^{-j}}{j}
 \left(\sum_l\frac{2\kappa n_l}{z(\xi_l)}\omega_l^{-j}
                     +O_E(1/j)\right).
\]
This follows by separating each analytic multiplier at its respective zero. The remainder includes a factor \(1-w/\xi_l\) multiplying the logarithm and has coefficients \(O_E(\rho^{-j}/j^2)\). The displayed sum is real by conjugation, and its real part when all phases equal one is strictly positive, since all shifts there have positive real part. Simultaneous returns of the phases to a sufficiently small neighborhood of one have bounded gaps. Indeed the closure of the integer powers of this torus element is a compact group, and finitely many translates of that neighborhood by integer powers cover it. Shifting the finite range of powers gives a bound for the next return from any index. Thus there are fixed \(m_E,c_E>0\) with
\[
           \max_{0\le i<m_E}T_{j+i}\ge c_E\rho^{-j}/j
\]
for all sufficiently large j by (4) and nonnegativity of the excess. No unknown arithmetic term can cancel all these returns.

**No interior zeros.** Here \(L^*>0\) by the real ray and
\[
  T_j=-2\log W^*+2(r_0-r)(H_j-\log\kappa)+d_j+O_E(j^{-1/2}).
\]
The geometric bound is §3. For the coefficient error factor out any boundary zeros \(\xi\ne1\). Subtract the value at 1 from \(\log(1-w/\xi)\) before division by \(1-w\). The remaining coefficients are tails of \(\sum \xi^{-n}/n\), bounded by \(O_\xi(1/j)\) by partial summation. Analytic multipliers in a larger disk preserve that bound. The central log is handled as in §5. This proves the claimed general block lower bound in §1, with \(m_E=1\) in this case.

If the small blocks occur, an interior zero is impossible by the returns. Taking \(k=j+2h_j\), the last upper bound gives \(d_k=O_E(\log k)\). By (6), \(d_j,d_{j+h_j}\) agree up to \(O_E(16^{-h_j}\log k+e^{-c k})\). Consequently
\[
 T_{j+h_j}-T_j=2(r_0-r)j^{-1/4}+O_E(j^{-1/2}).
\]
But the left side is \(O(j^{-1/3})\), forcing \(r_0=r\). Escape of mass then forces finiteness as in §5, and the constant gives the coefficient. Conversely full BSD and \(\mathcal D\) give \(T_i=O_E(i^{-1/2})\) for all large i, proving (7).

**Near-term Lean targets.** Verify \(63(0.55-1-2\cdot0.70/3+8.9/4)>80\) and \(63(0.58+0.70/2+8.95/4)<200\). For the consecutive-index test let \(x\ge0,\ y\ge x+3-\epsilon,\ z\ge16y\). Then \(z-y-4-\epsilon\ge41-16\epsilon>40\) if \(0\le\epsilon<1/16\). The density-ratio comparison reduces to \(63(17k-1)>1024k\) for \(k\ge2\). The elementary covariance bound for the marked constant follows by summing \((u_i-u_j)(v_i-v_j)\le0\) against positive product weights. None of the continuous arguments is asserted to have been formalized here.

