# F38. A one-sided bound on the original average and continuation for general curves

## Results and scope

For the marked curve the F37 statistic itself has the bound
\[
 \boxed{T_j\ \ge -4\log j-O_E(1)}
\]
at every large index. No analytic rank equality, base finiteness or RH is needed. There is an explicit obstruction to cancellation by late primes in the arithmetic count. On any unbounded sequence of integers j satisfying
\[
 \boxed{\quad |T_j|\le1,\qquad |T_{2j}|\le1,\qquad T_{2j+1}\le10,\quad}       \tag{1}
\]
the analytic rank must be four and the base Tate–Shafarevich group must be finite. The F30 window then gives triviality, without any additional prime exclusion. The full marked formula is equivalent to (1) on an unbounded sequence with just \(T_j\to0\) there. These are the actual F37 averages, with no change of measure. The proof gives an all-index estimate and rules out one possible scenario for the uncentered limit. It does not produce the required arithmetic hits.

For any rational elliptic curve there is also a modified finite average recovering the signed absolute coefficient without a restriction on any noncentral zero. The changes to the weights can have total variation \(O(j^{-A})\) for any prescribed A. The generalization uses the raw asymptotic of F37, with its two auxiliary low-rank inputs stated separately below. The new weights can be complex. Neither global RH nor weak BSD enters these proofs.

## 1. Inputs and normalization audit

Write \(r=\operatorname{rank}E(\mathbf Q)\), \(r_0=\operatorname{ord}_1 L(E,s)\), \(t=\#E(\mathbf Q)_{\rm tors}\), \(C=\prod c_p\), R the full canonical abscissa regulator, \(\Omega\) the full real period, and
\[
 B=t^2/(\Omega C R),\quad L^*=L^{(r_0)}(E,1)/r_0!,\quad W^*=B L^*.
\]
The general \(L^*\) is signed. At the marked curve \(r=4,\ t=2,\ C=16\) by F18. Take the conductor, modularity, sign and interval bounds of F37 Steps 16–18 as inputs. Central vanishing also follows from rank four on the arithmetic side by the rank-zero theorem. The F30 window is used only after proving rank equality in (1).

Here are details checking the normalization independently. Denote the sign by \(\delta\), take \(N_0=\operatorname{lcm}(8,N)\),
\(J_y=\prod_{p\le y,\ p\nmid 2N}p,\ X_y=J_y^8,\ q_p=p^{\lfloor\log_p X_y^3\rfloor},\ m_y=\prod_{p\le X_y^2}q_p\).
Let \(s_y=\#\Sha(E/\mathbf Q)[m_y]\), \(M_y=\prod_{p\le y}(1-1/p)^{-1}\).
Average over squarefree d of sign \(\delta\), \(X_y\le |d|\le4X_y\), \(d\equiv1\bmod N_0\), all primes of \(J_y\) split. The twist sign is +. Use \(K=\mathbf Q(\sqrt d)\), with generator \(\sigma\), and write \(S_m(F)=\#\operatorname{Sel}_m(E/F)\).
Put \(b_d=S_{q_2}(K)/S_{q_2}(\mathbf Q)\). Discard \(b_d>X_y^2\) by giving zero for both summands. For the others take
\[
 a_d=b_d\prod_{2<p\le X_y^2}\#\ker(1+\sigma\mid\operatorname{Sel}_{q_p}(E/K)),
 \qquad c_d=S_{m_y}(K)/(tm_y^r).
\]
Divide both sums by \(\sqrt{X_y}\) times the full sample count to give \(A_y,C_y\). In particular there is no conditioning on the survivors.

Require the following auxiliary twist results. Nonzero central value implies rank zero, finite obstruction group and the exact rank-zero formula. Zero central value implies positive dyadic Selmer corank. For the marked curve these use [Burungale–Flach, Corollary 2](https://arxiv.org/pdf/2206.09874) with maximal Gaussian CM and [Burungale–Tian, Theorem 1.1](https://arxiv.org/pdf/2506.03465), as in the F37 reviews. For general E retain the two assertions explicitly. No formula on the higher-rank base is being assumed.

For a nonvanishing twist the arithmetic transfer of F37 gives
\[
 T_d=\#(\Sha(E/K)/\operatorname{res}\Sha(E/\mathbf Q))
 =\frac{\eta G_d\#\Sha(E^d/\mathbf Q)}{2^{n_2}t_2^2}
 =\frac{\eta\sqrt{|d|}L(E^d,1)}{2^{n_2}\Omega_\delta C}.
\]
Here \(n_2=r+\operatorname{corank}_{\mathbf Z_2}\Sha(E/\mathbf Q)[2^\infty]\), \(t_2=\#E(\mathbf Q)[2]\), \(G_d=\prod_{p\mid d}\#E[2](\mathbf F_p)\), \(\Omega_\delta\) is the real period with the sign twist, and \(\eta=1\) for positive d or the number of real components for negative d. In particular the marked coefficient is \(1/(256\Omega)\).

To check this, torsion is eventually unchanged by the bounded-degree height theorem. Anti-invariant torsion then has order \(t_2\). The difference \(\sigma P-P\) is torsion for every point over K by twist rank zero. It is killed by two and reduces to zero at any odd ramified prime of good reduction, hence is zero. The same local test on inflated characters proves injectivity on base Sha. For the sum isogeny \(E\times E^d\to\operatorname{Res}_{K/\mathbf Q}E\) the free-point index and divisible-kernel order are one. Its dual composed with it is [2], so the Q ratio of [Dokchitser–Dokchitser, Theorem 4.3](https://arxiv.org/pdf/math/0610290) is \(2^{n_2}\). Restriction identifies divisible parts because its cokernel has bounded exponent by twist finiteness and the dual isogeny. The source-to-target torsion, period and component factor is \(\eta G_d/t_2^2\). Indeed the twist has period \(\Omega_\delta/\sqrt{|d|}\) and component product \(CG_d\) by the ramified good-prime \(I_0^*\) calculation. The target has period \(\Omega\Omega_\delta/(\eta\sqrt{|d|})\) and component product \(C^2\). The integral Lie lattice is \(\mathcal O_K\) in the original minimal differential, with embedding determinant \(\sqrt{|d|}\) in the real case or \(\sqrt{|d|}/2\) in the complex case. Ramified good special fibres are extensions by the additive tangent space, hence connected. The two shapes of the complex period lattice give complex volume \(\Omega\Omega_-/\eta\) for \(2\,dx\,dy\). This geometric check avoids any primary finiteness premise for the target. Odd parts split into the two characters. Substituting the auxiliary formula proves the last equality.

The crude split Mellin bound \(T_d\ll_E X_y^{3/2}\) makes the levels sufficient, including the finite reduced dyadic base order. Kummer gives \(a_d=T_d,\ c_d=s_yT_d\), since divisible dyadic growth cancels in the first ratio and point classes are invariant. For vanishing twists the corank jump gives \(b_d\gg_E q_2>X_y^2\) eventually. Thus \(C_y=s_y A_y\) for large y.

For the moment set \(U_p=L_p(E,1)\), at good odd p put \(V_p=(1+a_p/p+1/p)^{-1},\ w_p=p/(p+1),\ H_p=1+w_p((U_p+V_p)/2-1)\). In [Radziwiłł–Soundararajan, Proposition 2 and (35)–(36)](https://arxiv.org/pdf/1403.7067), \(v=1\), the square condition on the Hecke index times insertion gives \(w_p(U_p+V_p)/2\) for insertion \(\chi_d(p)^2\) and \(w_p(U_p-V_p)/2\) for \(\chi_d(p)\). Their half-sum is \(w_pU_p/2\). Without the insertion the local contribution is \(H_p\). Its product over good odd primes agrees with the regularization, by
\(\log H_p=(a_p^2-2p)/p^2+1/p+O(p^{-2})\),
[Sheth (4.1)](https://arxiv.org/pdf/2312.05236), prime Mertens and Abel convergence. Fixed factors at \(2N\) are \(U_p\). The indicator expansion has absolute coefficient sum one and indices at most \(J_y^2\), giving normalized error \(O(X_y^{-7/64}J_y^{3/4})=O(J_y^{-1/8})\) for fixed smooth tests. The squarefree count has density \(N_0^{-1}\prod_{p\nmid2N}(1-p^{-2})\prod_{p\mid J_y}(w_p/2)\) with normalized error \(O_E(J_y/\sqrt{X_y})\) by summing the elementary sieve over classes. These errors are negligible since both products of variable local factors are \(J_y^{-o(1)}\). Squeezing the square-root weight on \([1,4]\) by fixed smooth bounds is valid by nonnegativity. After division, the unselected \(H_p\) tail tends to one and the scalar is \(2\int_1^4\sqrt u\,du/3=28/9\). Hence
\[
 A_y\sim\frac{28\eta}{9\cdot2^{n_2}\Omega_\delta C}\prod_{p\le y}U_p.
\]
No missing factor was found.

For point and vector counts \(Q_y,B_y\) as in F37 use dimension r and harmonic cutoff \(\sum_{k\le y}1/k\) for squared length, multiplicative height y for points. Include O for rank zero. Ellipsoid volumes give \((Q_y/B_y)^2\to t^2/R\). Let \(P_y\to\Omega_\delta/\Omega\), e.g. F37 inner area counts, and set
\[
 F_y=\frac{9\cdot 2^{n_2}}{28\eta}P_y(Q_y/B_y)^2 M_y^r A_y,\qquad
 Z_y^0=1/(2F_y^2),\quad Z_y=(C_y/A_y)^2 Z_y^0.
\]
Use one for undefined initial values. The marked prefactor in \(Z_y\) is \((28/(9\cdot16))^2/2=49/2592\). Here \(2^{n_2}\) can be replaced eventually by \(S_{q_2}(\mathbf Q)/S_{q_2/2}(\mathbf Q)\).
With \(y=\lfloor e^u\rfloor,\ f_0(u)=\log Z_y^0\), put
\(S(u)=\sum_{2\le n\le e^u}\Lambda_E(n)/(n\log n)\)
where \(-L'/L(s)=\sum\Lambda_E(n)n^{-s}\). The extra squares in the prime product give \(-\tfrac12\log2+o(1)\) by Sheth (4.1), cancelling the factor of two. Higher powers cost \(o(1)\) by absolute convergence. Thus
\[
 f_0(u)=-2S(u)-2r(\log u+\gamma)-2\log B+o(1),\qquad
 \log Z_y=f_0(u)+2\log s_y
\]
with the second identity eventual. Hasse and the prime-count upper bound give \(f_0=o(\sqrt y)\). The Laplace transform of the displayed main term for \(\Re z>1/2\) is
\[
 G(z)=\frac{-2\log L(E,1+z)+2r\log z-2\log B}{z}.              \tag{2}
\]

## 2. The original marked statistic without the rank hypothesis

Use \(z(w)=\log(64-63w)/8,\ b=63/64,\ \kappa=63/8\). The measures have densities
\(\mu_j(u)=\kappa e^{-z(0)u}b^j(u/8)_j/j!\), with rising factorial. Their generating function is \(\kappa e^{-z(w)u}\). Write
\[
 T_j=\int_0^{j^2}\min(\log Z_y,\sqrt y)\mu_j(u)du,\quad
 d(u)=(\min(\log Z_y,\sqrt y)-f_0(u))_+,\qquad
 d_j=\int_0^\infty d(u)\mu_j(u)du.
\]
Then
\[
 T_j=a_j+d_j+o(1),\qquad a_j=\kappa[w^j]G(z(w)).              \tag{3}
\]
Indeed \(\kappa/z(w)\) has a sole pole in \(|w|<64/63\), with principal part \(1/(1-w)\). Thus the mass tends to one exponentially. On fixed compact u intervals the density decays geometrically by Cauchy on a slightly larger disk. Tails past \(j^2\) for \(O(e^{u/2})\) integrands decay by comparison with \(q^{-j}\kappa e^{-z(q)u}\) for any small fixed \(q>0\) with \(z(q)>1/2\). These facts pass the ordinary errors in §1 and the finite initial negative part of the excess. For large u,
\[
 d(u)=\min(2\log s_y,\sqrt y-f_0(u))\ge\min(2\log s_y,\sqrt y/2).
                                                               \tag{4}
\]

**Location of zeros.** Put \(A=\sqrt{32}\,7585/(2\pi)\), \(F(z)=A^z\Gamma(1+z)L(E,1+z)\),
\(H(t)=\sum a_n e^{-n e^t/A}/n\) with Euler coefficients \(a_n\) here. By F37,
\(F(0)=0\) and \(F(z)=2z\int_0^\infty H(t)\sinh(zt)dt\).
Set \(g(z)=F(z)/z^2,\ a=g(0)\). I claim
\[
 \frac{\Im g(\sigma+i\tau)}{2\sigma\tau}>11
 \quad (0<\sigma\le1/2,\quad0<|\tau|\le1/5).                  \tag{5}
\]
In particular no off-axis zero is possible there, even if the analytic order is two.

Indeed the quotient is \(\int_0^\infty H(t)t^3 J(t)dt\) where
\[
 J(t)=\int_0^1 v^2\,\frac{\sinh(v\sigma t)}{v\sigma t}
                      \frac{\sin(v\tau t)}{v\tau t}\,dv .
\]
Let \(J_0\) omit the last ratio. Then \(J_0\) increases and is at least \(1/3\). Through 11,
\((1-t^2/150)J_0(t)\le J(t)\le J_0(t)\).
F37's checked moment bounds are
\(N=\int_0^6 H_-t^3dt\le3088101335/16384000\),
\(P=\int_6^{10}Ht^3dt\ge13352096991/16384000\)
and \(H\ge0\) from 6 onwards. Thus the contribution through 11 is at least \(J_0(6)(P/3-N)>27\). Beyond 11 use \(|H|\le3e^{-8-8(t-11)}\), \(|J|\le e^{t/2}/3\) and \(t^3\le1331e^{3(t-11)/11}\). The cost is at most \(1331e^{-5/2}/(7.5-3/11)<16\). This proves (5), including the limiting derivative inequality \(g'(\sigma)\ge22\sigma\).

The real function g is strictly increasing on \([0,1/2]\) and positive beyond by absolute Euler convergence. If \(a<0\) it has exactly one positive zero \(\sigma_0\le1/2\), simple. Otherwise it has none. In the closed unit disk in w the shift z has real part nonnegative, vanishing only at 1, and \(|\Im z|<\pi/16\). Consequently:

* If \(a<0\), put \(w_0=(64-e^{8\sigma_0})/63\in(0,1)\). The single singularity inside the disk is the logarithm of this simple zero. Factoring \(1-w/w_0\) on any slightly larger concentric disk still of radius below 1 gives
\[
 a_j=\left(\frac{2\kappa}{\sigma_0}+o(1)\right)\frac{w_0^{-j}}j .
\]
Indeed multiplication of the logarithm by the analytic prefactor convolves \(w_0^{-j}/j\) with exponentially smaller coefficients. Splitting the convolution at \(j/2\) gives the prefactor evaluated at \(w_0\). In particular \(T_j\to+\infty\).
* If \(a=0\), then \(r_0=4\) by F37 Step 18. If \(a>0\), \(r_0=2\). In both cases the quotient by the central power is nonzero in a slightly larger disk, with positive value \(L^*\) at 1. Since \(z(w)=\kappa(1-w)h(w)\), \(h(1)=1\), analytic and nonzero, expansion of (2) gives
\[
 a_j=-2\log W^*+2(r_0-4)(H_j-\log\kappa)+o(1),\qquad
 H_j=\sum_{i=1}^j1/i .
\]
In fact \([w^j]\log(1-w)/(1-w)=-H_j\), while the central logarithm times any function analytic in a larger disk has coefficients tending to zero. The branch is fixed along the positive axis.

These alternatives and \(d_j\ge0\) prove the asserted unconditional lower bound relative to §1. In particular an unknown sign of a tiny second derivative cannot give a negative exponential trough in these averages.

## 3. A short arithmetic test

Let \(k=2j+1\) along (1). The preceding results give \(d_k=O_E(1+\log k)\). Any strict jump \(s_Y>s_{Y-1}\) at a large integer Y forces
\[
                         \log s_Y\ge Y.                          \tag{6}
\]
Indeed \(\log X_Y=8Y+o(Y)\) by the prime number theorem. A new prime exceeds \(X_{Y-1}^2\). For an old prime p where the truncation grows, the group must contain a point of order above the previous p-power cutoff, which is greater than \(X_{Y-1}^3/p\ge X_{Y-1}\). In either case (6) follows. This uses no finiteness assumption on the whole group.

Put \(u_*=k/(2\kappa)\). The mass of \(\mu_k\) on \(u\ge u_*\) tends to one. Indeed the generating functions of its first and second moments are \(\kappa/z(w)^2\) and \(2\kappa/z(w)^3\), giving mean \(k/\kappa+O(1)\) and variance \(O(k)\) after normalization. By (4) and monotonicity, \(\log s_{\lfloor e^{u_*}\rfloor}=O_E(\log k)\), so (6) rules out jumps for integer \(k\le Y\le e^{u_*}\).

There can be no jumps for \(u_*<\log Y\le128k\) either. In this range a jump gives \(d(u)\gg e^{u/2}\) for \(u\in[\log Y,\log Y+1]\) by (4) and (6). But uniformly for \(u_*\le u\le128k+1\), Stirling applied to the rising factorial gives, with \(v=u/(8k)\),
\[
 k^{-1}\log(e^{u/2}\mu_k(u))
 =(1+v)\log(1+v)-v\log v+\log(63/64)-(\log64-4)v
      +O(\log k/k).
\]
The main function is concave and exceeds \(0.02\) at \(v=1/126\) and 16. For example use \(4.15<\log64<4.16\), \(\log126>4.8\), \(\log(63/64)>-0.016\), \(\log17>2.8\) and discard the nonnegative remaining terms. Continuity handles the extra \(1/(8k)\). Thus one jump would contradict the logarithmic bound on \(d_k\) by an exponential factor.

It follows that \(s_{\lfloor e^u\rfloor}\) is a fixed value on \(\log k\le u\le128k\), with twice its logarithm \(L_k=O_E(\log k)\). Equation (4) is an equality with \(d(u)=L_k\) there for large k. For \(i=j,k-1,k\), write
\[
 d_i=L_k+R_i+o(1),\qquad R_i=\int_{128k}^\infty d(u)\mu_i(u)du .
\]
The mass past \(128k\) is \(O(1/k)\) by the first moment location and variance. Below \(\log k\) both mass and weighted integral decay exponentially, by Cauchy for the density at any fixed radius in \((1,64/63)\), costing only a polynomial in k on this interval. On the far tail
\[
 \frac{\mu_{i+1}(u)}{\mu_i(u)}
  =\frac{63}{64}\frac{i+u/8}{i+1}>16
 \qquad(j\le i<k,\ u\ge128k)
\]
for large k, by taking the minimum at \(i=k-1\). Consequently \(R_j=o(1)\) and \(R_k\ge16R_{k-1}\), since \(R_k\le d_k=O(\log k)\).

If \(a>0\), the analytic terms satisfy \(a_{k-1}-a_j\to-4\log2\) and \(a_k-a_{k-1}\to0\). Therefore (1) would require
\[
 R_{k-1}\ge4\log2-2+o(1),\qquad
 T_k\ge-1+15(4\log2-2)+o(1)>10 .
\]
This is impossible. Negative a was excluded already, so the rank is four. Then \(d_j\) is bounded on the sequence. If Sha were infinite, the nested cofinal levels would give \(d(u)\to+\infty\) by (4) and hence \(d_j\to+\infty\) by escaping mass. Thus Sha is finite and \(T_j\to2\log(\#\Sha/W)\) on the entire sequence of positive integers. Even \(\#\Sha\ge2\) contradicts \(|T_j|\le1\) on the F30 window since \(2\log(2/1.001)>1\). This last argument in fact needs no lower bound from a prime exclusion. The assertion about exact equality follows.

## 4. General continuation avoiding all noncentral zeros

Use the general f and count in §1. Fix a positive integer A and an even integer \(m\ge2A+6\). For each integer \(k\ge2\) put
\[
 N_k=2^{k^2},\quad
 z(w)=k^{-2}\log(N_k-(N_k-1)w),\quad
 p(w)=z(w)+ i z(w)^m/k,\quad
 \kappa=(N_k-1)/k^2.
\]
Here k is a fixed parameter independent of the averaging index j. Define densities
\[
 \mu_j(u)=\kappa[w^j]e^{-z(w)u},\qquad
 \nu_j(u)=\kappa[w^j]e^{-p(w)u}.
\]
Take \(h(u)=\min(u,(\log Z_y-\log Z_y^0)_+)\), equal eventually to \(\min(u,2\log s_y)\), and compute
\[
 V_{j,k}=\int_0^{j^2}(f_0(u)+h(u))\,\nu_j(u)\,du,\qquad
 {\cal A}_{j,k}=\exp(-V_{j,k}/2).
\]
These finite expressions need no L-values or zero locations. The baseline observations are crucial. The excess alone has polynomial growth after clamping, whereas the baseline can be exponentially large.

**Theorem.** For every sufficiently large fixed k, without any assumption on noncentral zeros, the densities satisfy
\[
 \int_0^\infty(1+u)|\nu_j(u)-\mu_j(u)|du=O_{k,m}(j^{-A}).
\]
The real densities \(\mu_j\) are nonnegative with mass tending to one. With \(D_j=\int_0^\infty h(u)\mu_j(u)du\), one has the signed asymptotic
\[
 {\cal A}_{j,k}
   = B L^* \exp\big(-(r_0-r)(H_j-\log\kappa)-D_j/2\big)(1+o(1)).
                                                               \tag{7}
\]
In particular full BSD for E is equivalent to \(\mathcal A_{j,k}\to1\) for every sufficiently large fixed k. In fact convergence to one for **one** k suffices as proved below. This section treats fixed k. Section 5 gives one explicit diagonal choice.

**Proof of avoidance and density comparison.** The logarithm is the branch real at zero. Both maps are holomorphic in a larger disk. On \(|w|\le1\) write \(z=x+iy'\), where \(0\le x\le\log2+k^{-2}\log2,\ |y'|\le\pi/(2k^2)\), and \(x=0\) only at 1. Since m is even, \(|\Im z^m|\ll_m x|y'|\) on this compact range by the binomial expansion. Thus \(\Re p\ge x/2\) for all sufficiently large k. Moreover \(p'(1)=z'(1)=-\kappa\). The image under p avoids every noncentral zero of \(L(E,1+\cdot)\) for large k. Otherwise, by compactness and isolated zeros, a fixed noncentral zero would recur infinitely often. The image converges in distance to the real interval from 0 to \(\log2\), so that zero would be a positive real number \(\beta\). Its preimages would satisfy \(z\to\beta\), but \(k\Im p=k y'+\Re z^m\to\beta^m\ne0\), impossible.

For later use \(\Re p>0\) off 1 actually holds for all \(k\ge2\). Indeed \(|z|\le\sqrt{(5\log2/4)^2+(\pi/8)^2}<1\). For \(x\ge1/2\) the correction has modulus strictly below \(1/2\). For \(x\le1/2\) use \(|z|<0.64\) and \(|\Im z^m|\le m x(0.64)^{m-1}\) by integrating horizontally from \(iy'\), where the imaginary part vanishes. Since \(m\ge8\), the relative correction is below \(1/2\). For each fixed k this gives \(\Re p\gg_{k,m}x\).

On the unit circle \(w=e^{i\theta},\ |\theta|\le\pi\), one has \(x\gg_k\theta^2\) by
\(|N_k-(N_k-1)e^{i\theta}|^2=1+2N_k(N_k-1)(1-\cos\theta)\),
and \(|z|\ll_k|\theta|\). For \(u\ge1\) the Cauchy coefficient bound for the difference along the circle therefore gives
\[
 |\nu_j(u)-\mu_j(u)|\ll_{k,m}
  u\int_{-\pi}^{\pi}|\theta|^m e^{-c_k u\theta^2}d\theta
 \ll_{k,m}u^{-(m-1)/2}
\]
with a positive constant depending also on m. This uses the integral of the derivative along the segment between p and z. On \(0\le u\le\epsilon j\) use instead a fixed larger circle of radius \(\rho>1\) within the logarithm domain. Both densities are \(O(\rho^{-j}e^{C u})\) there. For sufficiently small fixed \(\epsilon>0\) the contribution is exponentially small. Integration of the first bound above \(\epsilon j\) with the factor \(1+u\) gives \(O(j^{-(m-5)/2})\) as required.

The mass and moment statements for the positive \(\mu_j\) follow exactly as in §2 and §3 from the pole at 1 and the positive binomial expansion. The density comparison transfers the clamped h integral up to \(o(1)\). It also gives bounded total variation and escape on compact sets for \(\nu_j\), so a locally integrable ordinary error tending to zero contributes \(o(1)\). Both maps have real part \(\log2>1/2\) at zero. Cauchy on a small circle thus makes every tail past \(j^2\) negligible for \(O(e^{u/2})\) integrands. The power-series exchanges defining the transform are absolutely convergent near zero. We conclude for all fixed \(k\ge2\)
\[
 V_{j,k}=\kappa[w^j]G(p(w))+D_j+o(1).                           \tag{8}
\]
Total variation closeness alone does **not** allow interchanging the two measures on \(f_0\). The exponential growth bound there is why the deformation can bypass a real zero.

**Coefficients and converse.** For large k, \(p(w)/(\kappa(1-w))\) is analytic and nonvanishing on a slightly larger disk and equals one at 1. The same nonvanishing holds for \(L(E,1+p(w))/p(w)^{r_0}\). Choose the logarithms by continuation from the absolutely convergent branch at zero. The logarithm of p has its ordinary right-half-plane branch. If \(\lambda\) is the value of the logarithm of the latter L-quotient at 1, \(e^\lambda=L^*\), including its sign. Expansion of (2) as previously gives
\[
 \kappa[w^j]G(p(w))=-2(\log B+\lambda)
         +2(r_0-r)(H_j-\log\kappa)+o(1).
\]
Exponentiating (8) proves (7). For finite Sha, \(D_j\to2\log\#\Sha\) by escape of mass, proving the forward implication.

Conversely fix any \(k\ge2\) with \({\cal A}_{j,k}\to1\). The real part of (8) tends to zero. Since \(0\le D_j\le\int u\mu_j(u)du=O(j+1)\), the real parts of the coefficients of \(U(w)=\kappa G(p(w))\) are \(O(j+1)\). Hence \((U(w)+\overline{U(\bar w)})/2\) extends to the open disk. Neither \(L(E,1+p(w))\) nor its conjugate series can have an interior zero. At a zero of smallest modulus approach radially from inside. The real part of the corresponding logarithmic singularity diverges to positive infinity since its multiplier is \(-2\kappa\) times a positive multiplicity divided by a shift of positive real part. A coincident zero in the conjugate term has the same sign, precluding cancellation. All other terms are bounded there.

Any finitely many extra unit-circle zeros away from 1 still allow (7). Factor their linear terms before continuing the remaining logarithm. For a zero at \(\xi\ne1\), the coefficients of
\((\log(1-w/\xi)-\log(1-1/\xi))/(1-w)\)
tend to zero by convergence of \(\sum \xi^{-n}/n\), with the value at 1 taken radially. Multiplication by analytic prefactors preserves this conclusion. Thus \(\lambda\) still has exponential \(L^*\). By absolute values in (7), \(D_j=O(1+\log j)\). Equation (4) is no longer needed for h, since \(h=\min(u,2\log s_y)\) eventually. Mass on \(u\ge j/(2\kappa)\) tends to one, so taking \(j=\lceil2\kappa\log y\rceil\) gives \(\log s_y=O(\log\log y)\). The jump bound (6) proves eventual stabilization and hence finiteness. Finally \(H_j\to\infty\) in (7) forces rank equality, and the signed limit gives \(BL^*=\#\Sha\).

## 5. One explicit diagonal sequence for all curves

The unknown threshold for k in §4 can in fact be eliminated. Fix even \(m\ge 4A+12\) and at index j take the largest integer \(k\ge2\) with \(2^{100k^2}\le j\), taking 2 for an empty initial choice. Then (7) and the total variation estimate both hold as \(j\to\infty\) with these varying parameters. In particular
\[
               \lim_{j\to\infty}\mathcal A_{j,k(j)}=1
            \quad\Longleftrightarrow\quad \text{full BSD for E}.
\]
There is no choice of a path based on observed zeros.

Here are uniform estimates proving the assertion. Write \(N=N_k\le j^{1/100}\) on the tail and \(R_1=1+1/(2N)\). On the larger closed disk of radius \(R_1\), the logarithm argument \(N-(N-1)w\) has real part at least \(1/2\). Thus \(|z|\le1,\ |p|\le2,\ |p'|\ll_m N\) for all large k. The images now have real parts as low as \(-O(k^{-2})\), with imaginary parts \(O(1/k)\). The same compactness argument shows that the distance from every noncentral zero is \(\gg_E1/k\). Indeed a sequence at distance \(o(1/k)\) would approach a fixed positive real zero and give the same contradiction \(k\Im p\to\beta^m>0\). On the outer circle \(|z|\gg1/k^2\), since the argument of the logarithm differs from 1 by at least \((N-1)/(2N)\). There \(|p|\gg1/k^2\) as well. Throughout this disk p vanishes only at 1 since \(p=z(1+iz^{m-1}/k)\).

The logarithm of \(L(E,1+p)/p^{r_0}\) has derivative \(O_E(Nk)\), by factoring the finitely many zeros on a fixed compact neighborhood and the distance estimate. Its branch at w equal to zero stays bounded by absolute convergence. The logarithm of \(p/(\kappa(1-w))\) has derivative \(O_m(Nk^2)\) on the outer circle, hence throughout by the maximum principle, and is zero at 1. The normalization at 1 follows also by approach from \([0,1)\) using the right-half-plane branch. Both logarithms are therefore \(O_{E,m}(N^2)\). Subtract the principal terms
\[
 \frac{-2(\log B+\lambda)-2(r_0-r)(\log\kappa+\log(1-w))}{1-w}
\]
from \(\kappa G(p(w))\). The remainder is \(U_1(w)+U_2(w)\log(1-w)\) with analytic factors through the enlarged disk. On its boundary the preceding estimates give \(U_1=O_{E,m}(N^4), U_2=O_{E,m}(N^2)\) by direct substitution. Cauchy and convolution split at \(j/2\) give a coefficient error
\(O_{E,m}(N^4 e^{-c j/N}+N^3/j)=o(1)\) for an absolute \(c>0\). Any dependence of \(\lambda\) on the branch disappears upon exponentiation.

For the density comparison, up to \(u=j/(20N)\) the larger circle gives \(O(N R_1^{-j}e^{2u})\) for both densities. On the unit circle \(x\gg\theta^2/k^2\) by the exact squared-modulus identity and \(|z|\ll N|\theta|\). Thus for larger u the difference is \(O_m(N^{2m+2}u^{-(m-1)/2})\), by the Gaussian integral of §4 and \(k\le N\). Integration with weight \(1+u\) gives
\[
 O_m(N^{2m+2}(j/N)^{-(m-5)/2})=O_m(j^{-A})
\]
by the choice of m. For \(u>j^2\) Cauchy on \(|w|=1/100\) gives exponentially negligible tails even after multiplication by \(e^{u/2}\), since both real parts there tend uniformly to \(\log 2\). The positive measures still have mass \(1+o(1)\) by Cauchy applied to \(\kappa/z-1/(1-w)\), bounded by \(O(N^2)\) on the enlarged circle. Together these bounds justify (8) with varying parameters. No uniform rate for the raw count error is required.

Finally the mass below \(j/(20N)\) tends to zero by the same enlarging-circle bound, which suffices in place of the moment argument. If the diagonal limit is one, (7) yields \(D_j=O(\log j)\). Given y use \(j=\lceil(\log y)^2\rceil\), so \(j/(20N)>\log y\) eventually. Hence \(\log s_y=O(\log\log y)\) as before. Finiteness follows by (6), and \(H_j-\log\kappa\to\infty\) gives rank equality and the asserted coefficient. The forward implication uses only finite Sha, rank equality and the exact leading formula. All diagonal estimates concern the arithmetic observations after §1, without any imported results about locations of zeros.


## Limits of the argument

The [external comparator report](https://math.mit.edu/~drew/openai-bsd/index.html) distinguishes weak BSD, Sha finiteness and elliptic RH from the leading formula over the rationals. None of those three global results is needed for the new implications above, and they are not independently verified here. Assuming the first two for the marked curve simplifies (3) to convergence with value \(2\log(\#\Sha/W)\). It does not locate that number at zero. Likewise the general construction removes the noncentral-zero hypothesis from the equivalence, without proving convergence to one. The arithmetic upper bound on the true count remains open.

Finite formal checks include \((13352096991/3-3088101335)/(3\cdot16384000)>27\), \(1331/(12(7.5-3/11))<16\), \(15(4\cdot0.69-2)>11\), and \((63/64)(17k-1)>16k\) for \(k\ge2\). No full formalization of the analytic continuation, Selmer transfer or numerical input is asserted here.

