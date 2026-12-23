# F37. Sparse hits, the exact center, and a general count

## Results and conditions

For the F36 count, (H) alone in addition to the cited low-rank and arithmetic inputs gives a quantitative **centered** concentration theorem. Set \(r=\operatorname{rank}E(\mathbf Q)\), \(r_0=\operatorname{ord}_1 L(E,s)\), \(t=\#E(\mathbf Q)_{\rm tors}\), \(C=\prod c_p\), \(L^*=L^{(r_0)}(E,1)/r_0!\) and \(W^*=t^2L^*/(\Omega C R)\), using the regulator for full abscissa heights. Let \(s_y=\#\Sha(E/\mathbf Q)[m_y]\), \(M_y=\prod_{p\le y}(1-1/p)^{-1}\), and
\[
 D_y=\log Z_y-2\log s_y+2\log W^*-2(r_0-r)\log M_y .
\]
For each fixed \(\epsilon>0\) and \(0<a<\sqrt{\pi\epsilon/2}\),
\[
 \#\{Y\le y<2Y: |D_y|>\epsilon\}
 \ll_{E,\epsilon,a} Y\exp(-a\sqrt{\log Y}).                       \tag{1}
\]
In particular, convergence in probability holds on every interval inside the block of length at least \(Y\exp(-o(\sqrt{\log Y}))\). No finiteness or rank identification is assumed. Here (H) is the zero-line hypothesis for E. Exactly the same estimate holds with \(C_y=A_y\) and \(s_y=1\).

**Unconditional finiteness implication** relative to the raw count, without (H). Merely one integer with \(\log Z_y\le o(Y)\) in each sufficiently large dyadic block \(Y=2^k\) implies finiteness. Indeed the raw Euler formula below and Hasse give \(\log Z_y=2\log s_y+O_E(\sqrt y)\). Since \(\log X_y=8y+o(y)\), an infinite fixed primary part gives \(\log s_y\ge 3\log X_y-\log p\) eventually by finite generation of the dual of that primary part. If infinitely many primes occur instead, for each such large p let j be the first index with \(X_j^2\ge p\). Then \(\log p>2\log X_{j-1}=16j+o(j)\). Throughout the block starting at the least dyadic \(Y\ge j\), one has \(s_y\ge p\) and hence \(\log Z_y\ge(16-o(1))Y\). These blocks have unbounded starting indices. This also allows an arbitrary fixed upper threshold \(cY\) with \(c<16\).

**Sparse criterion.** On (H), suppose for fixed \(a,\epsilon>0\) at least \(Y\exp(-a\sqrt{\log Y})\) integers per sufficiently large dyadic block have \(|\log Z_y|\le\epsilon\). Then finiteness holds, \(r_0=r\) and
\[
             2|\log(\#\Sha/W^*)|\le \epsilon+2a^2/\pi.            \tag{2}
\]
Indeed apply (1) with any tolerance above \(2a^2/\pi\) and exponent strictly above a. At least one hit survives. Finiteness was just shown, and the unbounded \(\log M_y\) forces rank equality. Pass to the limit and lower the tolerance. If rank equality is given in advance, infinitely many such blocks suffice since along the surviving subsequence \(s_y\) stays bounded and the levels are nested cofinal. For the marked curve \(a=4,\epsilon=1\) suffice for trivial support on the F36 exclusions and F30 window, since \(1+32/\pi<2\log(1283/1.001)\). Arbitrarily small positive a and \(\epsilon\) imply the exact formula.

**Limitation.** These implications require uncentered hits. Neither that hypothesis nor (H) follows from (1). Multiplying the statistic by a fixed \(\exp(c)\) and shifting its center by c preserves every centered estimate. Moreover a fixed nonzero shift smaller than a fixed tolerance is consistent with asymptotically full hits for that tolerance. No equality \(W=1\) is proved.

## Proof of the tail estimate

For \(U_p=L_p(E,1)\) put
\[
 F(x)=\log\prod_{p\le x}U_p-\log(L^*/\sqrt2)+r_0\log M_x .
\]
The raw count gives \(D_y=-2F(y)+o(1)\) with ordinary deterministic error. For the marked curve this uses F36 records/general §§1–3 without alterations. Under (H) write the noncentral completed zeros as \(1\pm i\gamma\) with multiplicity, \(\gamma>0\). For \(-L'/L(s)=\sum\Lambda_E(n)n^{-s}\), the F36 transform gives locally in mean square
\[
 B(u)=\sum_{\log n\le u}\Lambda_E(n)/n+r_0u
 =\log(\sqrt N/(2\pi))-\gamma_{\rm E}-\log(1-e^{-u})
            -2\sum_{\gamma>0}\sin(\gamma u)/\gamma .
\]
Indeed the Laplace transform is \((-L'/L(1+s)+r_0/s)/s\) for \(s>1/2\). Pairing opposite zeros of the completed function after removing the central power leaves a constant Hadamard factor by evenness. Its contribution to this transform is \(-2\sum_{\gamma>0}(s^2+\gamma^2)^{-1}\). The remaining terms follow by the digamma series. To justify the transform of the sine series, the standard degree-two zero count gives \(N^+(T)=T\log T/\pi+O_E(T)\) and \(O_E(\log(2+T))\) zeros per unit interval [Sheth, Thm 3.1](https://arxiv.org/pdf/2312.05236). To fix the leading constant if that count is written with unspecified coefficient \(\alpha_E/\pi\), evaluate the logarithmic derivative of the paired completed product at real \(s\to+\infty\). It gives \(2s\int_0^\infty(s^2+t^2)^{-1}dN^+(t)=\alpha_E\log s+O_E(1)\) by partial summation and scaling. Indeed the main term contributes this by \(\int_0^\infty 2/(1+u^2)du=\pi\), and the cumulative \(O_E(t)\) error for large t contributes a bounded amount. Stirling and the absolutely convergent Euler series give \(\log s+O_E(1)\), hence \(\alpha_E=1\). In signed unit frequency bins j the absolute coefficient masses are \(O_E(\log(2+|j|)/(1+|j|))\). Integrate the squared sum against a fixed smooth compactly supported majorant of a unit interval translated arbitrarily. Fourier decay bounds the cross-bin kernel by \(O((1+|j-k|)^{-2})\). By \(2uv\le u^2+v^2\) the integral is bounded by a constant times the sum of squared bin masses. In particular the tail above U has squared norm \(O_E((\log U)^2/U)\) on every translated unit interval. This proves local convergence and permits Laplace transformation, hence the identity by uniqueness.

Partial summation yields
\[
 F(e^u)=B(u)/u-\int_u^\infty B(v)v^{-2}dv+o(1).
\]
Here before passing to prime products the sum \(\sum_{\log n\le u}\Lambda_E(n)/(n\log n)+r_0\log u\) equals the two B terms plus a constant. The integral is \(O_E(1/u)\) by the unit norm bounds. Laplace averaging with density \(se^{-su}\) gives the constant \(\log L^*-r_0\gamma_{\rm E}\) since the transform of the uncorrected sum is \(\log L(E,1+s)\), first for \(s>1/2\) then by continuation to \(s>0\). The extra prime squares contribute \(-(\log 2)/2+o(1)\) by [Sheth, (4.1)](https://arxiv.org/pdf/2312.05236), higher powers cost \(o(1)\) by absolute convergence and ordinary Mertens replaces the logarithm by \(\log M_x\) with its constant.

Take \(U=\exp(a\sqrt{\log Y})\). Partial summation gives \(2\sum_{0<\gamma\le U}\gamma^{-1}=(\log U)^2/\pi+O_E(\log U)\). Thus in \(2F(e^u)\) the low frequencies contribute at most \(2a^2/\pi+o(1)<\epsilon\). The high frequencies cost squared integral \(O_E((\log U)^2/(U\log^2 Y))\) on this block in du. Chebyshev with any fixed fraction of the remaining gap, and \(du=dx/x\), prove (1) since F is constant throughout each \([y,y+1)\). Only after this passage add the deterministic \(o(1)\) in \(D_y\). No pointwise bound for the sine series on logarithms of integers is required.

## General E over the rationals, including an infinite dyadic base

The construction uses two explicit low-rank inputs for the quadratic twists in the family.

* Nonzero central value implies rank zero, finiteness and the exact rank-zero formula.
* Zero central value implies positive dyadic Selmer corank.

For maximal-order CM twists, including the marked family, use [Burungale–Flach, Corollary 2](https://arxiv.org/pdf/2206.09874) and [Burungale–Tian, Theorem 1.1](https://arxiv.org/pdf/2506.03465) as in F36. For the general assertion, including nonmaximal CM, retain these inputs explicitly, or import analytic rank-zero finiteness and the claimed low-corank theorem [October preprint, Theorem 1.1](https://mathcommunity.github.io/oai-math-revised/papers/Exact-Birch-Swinnerton-Dyer-Formula-from-Low-Selmer-Corank-October-7-2026/exact-bsd-low-selmer-corank.pdf). The preprint is an external dependency, without independent verification of its proof here. The second input needs only the contrapositive for corank zero. No formula in higher rank or base finiteness is needed.

Let \(\delta=\pm1\) be the sign for E, \(N_0=\operatorname{lcm}(8,N)\), \(J=\prod_{p\le y,\ p\nmid 2N}p,\ X=X_y=J^8,\ q_p=p^{\lfloor\log_p X^3\rfloor},\ m_y=\prod_{p\le X^2}q_p\). Take squarefree d of sign \(\delta\) with \(X\le|d|\le4X,\ d\equiv1\bmod N_0,\ (d/p)=1\) at each \(p\mid J\). These are fundamental discriminants and the twists have sign + since \(\chi_d(-N)=\delta\). Write \(K=\mathbf Q(\sqrt d)\), Galois generator \(\sigma\), \(S_m(F)=\#\operatorname{Sel}_m(E/F)\). Put
\[
  b(d)=S_{q_2}(K)/S_{q_2}(\mathbf Q).
\]
Use \(a(d)=c(d)=0\) if \(b(d)>X^2\), otherwise
\[
  a(d)=b(d)\prod_{2<p\le X^2}\#\ker(1+\sigma\mid\operatorname{Sel}_{q_p}(E/K)),
  \qquad c(d)=S_{m_y}(K)/(tm_y^r).
\]
Let \(A_y,C_y\) be the two sums divided by \(\sqrt X\) times the full sample count. Write \(e=\operatorname{corank}_{\mathbf Z_2}\Sha(E/\mathbf Q)[2^\infty]\), \(n=r+e\). The number \(2^n\) equals \(S_{q_2}(\mathbf Q)/S_{q_2/2}(\mathbf Q)\) eventually by Kummer and the structure theorem. At all large levels only the latter ratio is needed.

### Exact transfer

Write \(\Omega_+=\Omega\), and \(\Omega_-\) for the full period of the real negative twist using the pulled-back differential rescaled by the square root of minus one. Put \(\eta=1\) if \(\delta=1\), and \(\eta=\#\pi_0(E(\mathbf R))\) otherwise. For all sufficiently large d with nonvanishing central value we have
\[
 T_d=\#(\Sha(E/K)/\operatorname{res}\Sha(E/\mathbf Q))
   =\frac{\eta G_d\#\Sha(E^d/\mathbf Q)}{2^n t_2^2}
   =\frac{\eta\sqrt{|d|}\,L(E^d,1)}{2^n\Omega_\delta C},
 \quad
 t_2=\#E(\mathbf Q)[2],\quad G_d=\prod_{p\mid d}\#E[2](\mathbf F_p).   \tag{3}
\]

Indeed there is no new torsion for sufficiently large discriminants by Northcott and bounded difference of heights. The anti-invariant torsion thus has order \(t_2\). For any \(P\in E(K)\), \(\sigma P-P\) is anti-invariant hence torsion by rank zero of the twist. At any odd prime dividing d the difference reduces to zero because of total ramification. Such primes are good, and eventually all avoid t since every fixed good odd prime eventually splits. Hence \(E(K)=E(\mathbf Q)\). Likewise restriction on the base Tate–Shafarevich group is injective. Inflation-restriction places a kernel class in \(\operatorname{Hom}(\langle\sigma\rangle,E(\mathbf Q))\). Local triviality would express its value on \(\sigma\) as a local difference of the same form. Reduction excludes nonzero two-torsion there.

Apply the arithmetic isogeny formula [Dokchitser–Dokchitser, Theorem 4.3](https://arxiv.org/pdf/math/0610290) to the sum of character maps
\(\phi:E\times E^d\to\operatorname{Res}_{K/\mathbf Q} E\). Its dual composed with it is [2]. The free-point index is one and the kernel on divisible Sha is zero by injectivity and twist finiteness. Thus \(Q(\phi)=1\), \(Q(\phi^\vee)=2^{r+e}\) by multiplicativity. The source divided by target ratio of
\((\Omega C/t^2)\#\bar\Sha[2^\infty]\)
is \(Q(\phi^\vee)/Q(\phi)\) with bars denoting quotient by divisible parts. Here the target is evaluated over K with its period divided by \(\sqrt{|d|}\), as in the restriction-of-scalars identity [Dokchitser–Dokchitser, proof of Theorem 2.3](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n1-p11-p.pdf). To avoid any finiteness requirement for that restriction-of-scalars calculation, one can compute its factors directly. Shapiro identifies rational points, global and local cohomology and therefore Sha. At split primes use the product models. At good primes the Weil restriction of the good model is the Néron model by the mapping property, since base extension of a smooth test scheme stays smooth. At unramified primes it has connected geometric special fibre. At ramified primes the special fibre is an extension of the reduced good fibre by its tangent vector group, via evaluation on dual numbers, and thus also connected. The integral Lie lattice is identified with the ring of integers of K by the original minimal differential. Its integral basis has embedding Jacobian \(\sqrt{|d|}\) in two real coordinates, or \(\sqrt{|d|}/2\) in real and imaginary coordinates. Thus the dual volume gives exactly the discriminant divisor stated above, using complex volume \(2dx\,dy\). Restriction identifies divisible subgroups because its cokernel is killed by twice an exponent of the finite twist Sha by the isogeny. Hence the reduced quotient computes the actual dyadic index. The odd parts split by the two idempotents without correction.

For clarity, bad primes split, and the minimal differential stays minimal over K. The target component product is \(C^2\). The twist has component product \(C G_d\), since at the odd ramified primes a twist of good reduction has type \(I_0^*\) with component order one plus the number of roots of the good two-division cubic by Tate's algorithm. Its period is \(\Omega_\delta/\sqrt{|d|}\), as the standard twisted equation is minimal at odd ramified primes and the differential has unit scaling elsewhere by unramified twisting or splitting. The target period including the discriminant factor is \(\Omega_+\Omega_\delta/(\eta\sqrt{|d|})\). For the imaginary case a rectangular period lattice with generators \(a,ib\) gives product \(4ab\) and complex volume \(2ab\), whereas a lattice \(a,(a+ib)/2\) gives product and volume both \(ab\). Substitution proves the first equality of (3). Rank-zero BSD for the twist gives the second. Omitting e would introduce a factor \(2^e\) in the raw mean if the base dyadic group had a divisible part.

The split Mellin formula with \(|a_j|\le2j\) gives \(L(E^d,1)\ll_E |d|\), hence \(T_d\ll_E X^{3/2}\). The reduced dyadic order over K is at most the fixed reduced base dyadic order times \(T_d\), hence is captured by \(q_2>X^3/2\) for large X (the inequality refers to the level). Divisible factors and point factors cancel in b. Odd twist orders are captured by the corresponding levels since each p-power \(\le X^2\) divides \(q_p\). All points lie in the plus space and \(m_y\) eventually captures base torsion. Therefore Kummer gives \(a=T_d,\ c=s_y T_d\). For a zero central value the dyadic corank over K is at least \(n+1\) by the second low-rank input and isogeny. Then \(b\gg_E q_2>X^2\) eventually. This proves the same identities with the last expression of (3) equal to zero.

### Normalization

The raw mean is
\[
 A_y\sim\frac{28\eta}{9\cdot2^n\Omega_\delta C}\prod_{p\le y}U_p,
 \qquad C_y=s_y A_y.                                             \tag{4}
\]
For completeness write \(w_p=p/(p+1)\), \(V_p=(1+a_p/p+1/p)^{-1}\),
\(H_p=1+w_p((U_p+V_p)/2-1)\) at good odd primes. Their ordered product over \(p\nmid2N\) converges to H by
\(\log H_p=(a_p^2-2p)/p^2+1/p+O(p^{-2})\), Sheth (4.1) and prime Mertens. Abel convergence identifies this with the symmetric-square regularization, since its local logarithms differ by \(O(p^{-2})\). Put \(\rho=N_0^{-1}\prod_{p\nmid2N}(1-p^{-2})\). The squarefree sieve counts
\(3X\rho\prod_{p\mid J}(w_p/2)+O_E(J\sqrt X)\)
by summing errors over admissible classes modulo \(N_0J\).
Apply [Radziwiłł–Soundararajan, Proposition 2 and (35)–(36)](https://arxiv.org/pdf/1403.7067) with a fixed smooth test \(\phi(|d|/X)\) compactly supported on the positive half-line and splitting indicator \(\prod_{p\mid J}(\chi_d(p)^2+\chi_d(p))/2\). General fixed tests follow by partition and differences of allowed weights on their transition intervals as in F33. The normalized sum of central values divided by X is
\[
 2\rho\int\phi\ \prod_{p\mid2N}U_p\ H
      \prod_{p\mid J}\frac{w_p U_p}{2H_p}
 +O_{E,\phi}(X^{-7/64}J^{3/4}).
\]
The indicator coefficients have absolute sum one and arguments at most \(J^2\). At the split primes dividing \(2N\) every character equals one, giving the displayed fixed local factors. The error \(O(J^{-1/8})\) is negligible compared to the local product \(J^{-o(1)}\) by Hasse and the prime number theorem. Squeeze \(\sqrt u\,{\bf1}_{[1,4]}\) by fixed smooth bounds using nonnegativity. Its integral is \(14/3\), yielding \(2(14/3)/3=28/9\) and (4).

Count points \(Q_y\) of multiplicative abscissa height at most y including O, and vectors \(B_y\) in \(\mathbf Z^r\) of squared length at most \(h_y=\sum_{j\le y}1/j\). Then \((Q_y/B_y)^2\to t^2/R\) by ellipsoid volume and bounded height difference, also for rank zero with empty determinant one. If needed r is eventually the nearest integer to \(2\log Q_y/\log h_y\), implementable by rational powers comparison. Obtain rational \(P_y\to\Omega_\delta/\Omega\) by completing the square on a minimal equation to \(Y^2=f(x)\) and counting dyadic boxes of mesh \(2^{-y}\) within \([-y,y]\times[0,y]\) whose closures lie in
\(\{\pm f(x)>0,\ u>0,\ u^2(\pm f(x))<1\}\).
The inner areas increase to the respective periods by monotone convergence, since the two real branches supply \(dx/\sqrt{|f(x)|}\). Take the ratio for sign \(\delta\) to that for +. Finally set
\[
 F_y=\frac{9\cdot 2^n}{28\eta}P_y(Q_y/B_y)^2 M_y^r A_y,\qquad
 Z_y=\frac{(C_y/A_y)^2}{2 F_y^2}.
\]
Use one in exceptional undefined initial cases. Equation (4) gives the raw relation \(D_y=-2F(y)+o(1)\) and completes (1). For F36 omit O as originally, which changes no asymptotic. The marked prefactor is exactly \(\frac12(28/(9\cdot16))^2=49/2592\). F36's converse from bounded dyadic positive-part means also carries over, since \(s_y\ge1\) and the only change in its Mellin bound is \(2r\log M_y\) in place of \(8\log M_y\).

**Finite Lean targets.** If a hit set has larger cardinality than an exceptional set then a surviving hit exists. If \(z=2u-2v+d,\ |z|\le h,\ |d|\le k\) then \(2|u-v|\le h+k\). Check \(2\cdot2592\cdot28^2=49\cdot144^2\). The isogeny substitution is \((\eta G/t_2^2)(S/T)=2^n\Rightarrow 2^n t_2^2 T=\eta G S\) for positive denominators. These formalize finite algebra only.

## Removing the rational dyadic Selmer input by two fixed fields

Here is an optional descent argument so the general statistic too can use only Selmer data over quadratic fields, allowing restriction maps on the groups. There exist two fixed real quadratic fields \(K_1,K_2\), depending on E, with compositum L such that for every \(a\ge1\) restriction identifies
\[
 \operatorname{Sel}_{2^a}(E/\mathbf Q)
   \simeq
   \operatorname{res}_{L/K_1}\operatorname{Sel}_{2^a}(E/K_1)
    \cap\operatorname{res}_{L/K_2}\operatorname{Sel}_{2^a}(E/K_2)
 \quad\text{in }H^1(L,E[2^a]).
\]

Choose coprime positive squarefree discriminants \(d_i>1\) congruent to one modulo \(N_0\). Require also that among primes dividing \(d_1\), every nonzero class of
\(M(\mathbf Q)/2M(\mathbf Q)\), \(M=E[2^a]\), is detected by failure of divisibility by two in \(M(\mathbf Q_p)\) for at least one p. These conditions involve finitely many tests, since rational dyadic torsion stabilizes. For a representative T divisible in \(E(\mathbf Q)\) but not in \(M(\mathbf Q)\), every half has order too large for M, so any good odd prime detects it. Otherwise the nonzero Kummer class in \(H^1(\mathbf Q,E[2])\) is detected on a cyclic subgroup of a finite quotient through which its cocycle and action factor. Indeed if the class restricts nontrivially to the kernel of the action, one element suffices there. Otherwise it inflates from a subgroup of \({\rm GL}_2(\mathbf F_2)\), whose Sylow two-subgroup is cyclic and restriction to it injective by odd index. Chebotarev supplies arbitrarily large detecting primes. Multiply the chosen primes together and append one prime in the inverse residue class modulo \(N_0\) to form \(d_1\), then choose \(d_2\) by Dirichlet. Write \(K_i=\mathbf Q(\sqrt{d_i})\).

All three quadratic subfields ramify at good odd primes, where M is unramified. Thus \(M(L)=M(\mathbf Q)\) by disjointness with the torsion field. Restriction on Selmer groups in every quadratic step here is injective. A kernel class is an inflated character with value a rational two-torsion point. If nonzero it is ramified at an odd good prime ramified in the step, contrary to the unramified local condition for good reduction away from two. For the same reason \(M(K_{1,w})=M(\mathbf Q_p)\) at \(p\mid d_1\), using unramifiedness and total ramification.

For a class in the intersection let \(c_i\) be its Selmer preimages. Injectivity shows \(c_1\) invariant under the nontrivial automorphism of \(K_1\), because the common class is invariant under both quadratic subgroups of \(\operatorname{Gal}(L/\mathbf Q)\). Its obstruction to descent in
\(H^2(C_2,M(K_1))=M(\mathbf Q)/2M(\mathbf Q)\)
vanishes locally at all primes dividing \(d_1\). Indeed the class there is unramified and descends through the identical residue field. Naturality of inflation-restriction and the detecting conditions kill the global obstruction. Choose a lift in \(H^1(\mathbf Q,M)\). Its restriction to \(K_2\) differs from \(c_2\) by an inflated quadratic character with value in \(M(L)[2]\), hence by the restriction of a global class \(T\chi_{d_1}\) using additive quadratic character notation. Subtract that class, preserving the restriction to \(K_1\). The adjusted lift satisfies the Selmer conditions at infinity and primes dividing \(2N\) by splitting. At every remaining prime at least one quadratic field is unramified, so unramifiedness descends by equality of inertia groups. This proves the asserted intersection. Cardinalities of abstract groups without the maps need not determine this intersection.

The descent result is independent of (H), twist BSD and any finiteness assumption. It supplies an alternative for both rational dyadic Selmer sizes in the count. It has no bearing by itself on the location of the analytic center.

