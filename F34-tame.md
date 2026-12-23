# A single rational pair with a real estimate and an exact support test

## Result and boundary

Use the marked curve and the notation of F33. This argument uses F33 Steps 26–29, with the Weil form normalized below. It gives an explicit formula for the four-point obstruction using exactly F33's numerators. It also constructs a rational numerator tensor from the modular symbols of the **same prime**. This supplies simultaneous effective control in two different evaluations. I do not obtain the lower bound of F33 Step 30 or a bound on the last prime of the support.

For any squarefree \(D>1\) supported on primes \(p\ge103\) there exists a good prime
\[
 q\equiv3\pmod4,\qquad q\equiv1\pmod D,\qquad
 q\le(\operatorname{rad}(2ND)\,D^{26})^{310D^{26}}. \tag{A}
\]
Take a surjective additive logarithm \(\lambda:(\mathbf Z/q)^\times\to\mathbf Z/D\) and \(n=q+1\). We can require, for every \(p\mid D\), that \(\lambda_p=\lambda\bmod p\) annihilate each prime dividing \(pN\). The test that selects q additionally is
\[
 \gcd(D,\operatorname{ev}_{\lambda}\mathcal R_n)=1. \tag{B}
\]
Here \(\mathcal R_n\) is F33 Step 16, evaluated with the *half* polarization there. Use the symmetric algebra of the multiplicative group of positive rational q-units tensored with \(\mathbf Z[1/b:(b,D)=1]\) for these evaluations. The rational coefficients all lie in this localization. A mod-p logarithm does **not** extend to the full rational vector space. All the numerator arguments in \(\mathcal R_n\) are q-units since \(nP\) reduces to the identity.

There is an explicit \(\mathcal U_q\) in the same fourth symmetric power such that
\[
 \frac{\operatorname{ev}_\infty\mathcal U_q}
      {\operatorname{ev}_\infty\mathcal R_n}
  =\frac{L^{(4)}(E,1)}{96\Omega R}+O_{E,\epsilon}(q^{-1/5+\epsilon}),
 \qquad
 \frac{\operatorname{ev}_{\lambda_p}\mathcal U_q}
      {\operatorname{ev}_{\lambda_p}\mathcal R_n}=C_p
 \quad(p\mid D).                                                   \tag{C}
\]
The first quotient is interpreted for sufficiently large q and the second uses (B). No analytic-order assumption is needed to recover the fourth derivative. On the analytic order-four branch the limiting quotient is W. More generally (C) holds for **every** q satisfying the stated congruences, splitting and determinant test, without the upper bound in (A).

Consequently, with \(b(D)=\prod_{p\mid D,\ \Sha(E)[p]\ne0}p\), one actually has
\[
 b(D)=\gcd\left(D,\operatorname{ev}_{\lambda}\mathcal U_q\right)
 =\gcd\left(D,\ 64\cdot7585^3\sum_{a=1}^{q-1}
 \lambda(a)^4\,\Re I(a/q)/\Omega\right).                            \tag{D}
\]
An admissible q can be found by a finite search using the four points and tests in finite fields, without any modular-symbol tests or unknown Selmer classes in the search. For a selected q the gcd gives the exact answer also when it is greater than one. F33's minimum over q is no longer needed. The bound (A) is very large. It is a bound on the **auxiliary** prime in terms of the prescribed list, not a bound on the primes that can occur in Sha.

## 1. Identifying the point obstruction with F33's actual numerator

A related construction is M. Jaswal, *Tame theta elements and the Tate–Shafarevich group of congruent number curves of rank two*, preprint 9 December 2026, [doi:10.5281/zenodo.24993588](https://doi.org/10.5281/zenodo.24993588), §4.1, especially (4.2) and the commutator argument on p. 26. That work uses ring-class directions over the CM field. Here we need a diagonal computation over the rationals in the cyclotomic-residue direction of F33. We give the cochain calculation to fix the factor of two.

For a point P among the basis and its six pair sums put \(X=nP\), \(x(X)=a/d^2\) reduced with \(d>0\). Let \(\Psi_p\) be the division polynomial with divisor \([p]^*(O)-p^2(O)\), leading coefficient p in x. For \(t\in V=E[p]\) there is a function \(\Lambda_t\) with
\[
 \Lambda_t(W)^p=\Psi_p(W+t)/\Psi_p(W),\qquad
 \Lambda_t(-W-t)\Lambda_t(W)=1.
\]
Take \(\Lambda_0=1\). Otherwise the divisor \(p((O)-(-t))\) is principal. Normalize its function to have value \(-1\) at \(-t/2\in V\). The ratio on the right in the first formula has value \(-1\) there by the evenness and simple zeros of \(\Psi_p\) at the nonzero p-torsion points. This proves the first identity by divisors, and the second by inversion and normalization. The functions are Galois equivariant by uniqueness.

Let \(C(t,s)=\Lambda_t(W)\Lambda_s(W+t)/\Lambda_{t+s}(W)\in\mu_p\). Replacing W by \(-W-t-s\) gives \(C(t,s)C(s,t)=1\). Hence \(e'(t,s)=C(t,s)^2\) is the commutator, alternating and bilinear. It is nonzero. Otherwise the commuting operators \(v(W)\mapsto v(W+t)/\Lambda_t(W)\) on the p-dimensional space of functions with poles bounded by \(p(O)\) would have a common nonzero eigenvector over the algebraic closure. Its effective degree-p divisor \(\operatorname{div}(v)+p(O)\) would be invariant under the free translation action of \(p^2\) points, which is impossible. Thus \(e'\) is a nonzero scalar multiple of the Weil form. Use it as the pairing throughout F33 Steps 26–29, which merely rescales the common constant by a fourth power of a unit. If the initial Weil pairing was fixed, the corresponding C in (C) is rescaled accordingly. Its zero set is unchanged.

Choose \(pY=X\) and \(U^p=\Psi_p(Y)/d\). With \(c_g=gY-Y\), put
\[
 b(g)=\frac{gU}{U\Lambda_{c_g}(Y)}\in\mu_p .
\]
The coboundary is \(C(c_g,gc_{g'})^{-1}\). In additive notation \(h^0=-2b\) therefore satisfies \(dh^0=c\cup c\) for the pairing \(e'\).

Here are details that ensure this choice is valid inside the global obstruction. Replacing the first input cocycle c by \(c+du\) changes the first coordinate of a lift by \(\chi\cup u\) and we can change the primitive by \(u\cup c_j\). The two new terms in the obstruction cancel identically. In the second variable, changing \(c_j\) by \(du\) allows the primitive to be changed by \(-c\cup u\), giving a coboundary since the first coordinate of the lift has differential \(-\chi\cup c\). Changing a primitive by a global cocycle contributes zero by reciprocity. Consequently we may choose Y for convenience at q and use bilinearity on the classes.

For every good \(\ell\ne p\), the p-division points of X are unramified, and \(b\) is unramified as a cochain. To see the latter, the valuation of \(\Psi_p(Y)/d\) is a multiple of p. If X reduces away from O it is a unit. If X reduces to O and Y reduces to O, the valuation is \(-p^2 v_\ell(d)\) by the formal parameter and the leading coefficient p. If Y reduces to a nonzero p-torsion point, its distance in the formal parameter from that torsion lift has valuation \(v_\ell(d)\), because multiplication by p is étale. The division polynomial has a simple zero there with unit derivative in a local parameter, so the ratio is a unit. These divisor statements on the good model also follow by factoring the odd division polynomial over the unramified field into its distinct root abscissas, with unit leading coefficient. Thus the radical U is unramified there. The defining cochain factors through the unramified quotient by its coboundary rule. The bad primes and p make no contribution since the local character is trivial there by the imposed splitting. At all other places away from q the obstruction terms can be taken unramified, and the archimedean terms vanish.

At q, choose Y to be the unique formal p-th part of X. Then \(c|_{G_q}=0\) and we may use the zero local lift. With \(z=-x/y\) a formal parameter,
\[
 \Psi_p(Y)=p\,z(Y)^{1-p^2}(1+O(z(Y))),\qquad
 z(X)=p\,z(Y)(1+O(z(Y))).
\]
The correction factors lie in \(1+q\mathbf Z_q\), hence are p-th powers. In the local multiplicative quotient modulo p-th powers this gives
\[
 [\Psi_p(Y)/d]=[z(X)/d],\qquad
 2[z(X)/d]=-[a],
\]
since \(x(X)z(X)^2\equiv1\bmod q\). The local invariant in F33 is \(2\operatorname{inv}_q(\chi\cup b)\). By local reciprocity its value equals \(\pm\lambda_p(a)\), with the same sign for every point. Here \(\chi\) corresponds to \(\lambda_p\) by the action on q-th roots of unity. The sign only reflects the reciprocity convention. Dividing by \(n^2\) gives
\[
 H^{\rm pt}_{\chi}(P,P)=\pm n^{-2}\lambda_p(a_n(P)).
\]
Polarization gives the same signed matrix as in F33 Step 16. The sign disappears in the determinant. This proves the identification without a p-adic height convention. In particular the modular-symbol test does not need a separate evaluation of the global cup primitives.

## 2. Selecting the prime without access to Sha

Apply the governing construction of F33 Step 28 to the **four** point cocycles alone, with any symmetric primitives unramified outside \(pN\) as in the tame note. Let \(F_p'\) be the resulting field including \(R_p=\mathbf Q(\mu_p,\ell^{1/p}:\ell\mid pN)\). It is unramified outside \(pN\). Its degree over the rationals is at most \(2p^{25}\). Indeed the residual image has order at most \(2p^2\), the vector part has dimension eight, the symmetric central part has dimension ten, and the radicals contribute at most \(p^5\) over the residual field, since the latter already contains \(\mu_p\).

Let \(F=\mathbf Q(i)\prod_{p\mid D}F_p'\) denote the compositum. The compositum of the \(R_p\) over \(\mathbf Q(\mu_D)\) has odd degree. It is disjoint from \(\mathbf Q(i)\) over the rationals since D is odd and \(\mathbf Q(i)\) ramifies at 2. We can therefore prescribe inertness and all radical splittings at once. Lift this choice to F. Its residual images fix the p-th roots of unity and act on V with trace zero since complex conjugation interchanges the CM lines. Thus \(1-g\) is invertible. The second derived groups of the individual extensions contain the ten-dimensional central translation groups and are p-groups by F33 Step 28. The second derived group of the compositum projects onto each of these and lies in their product. Pairwise coprimality gives the full product. Consequently we may adjust every symmetric matrix to be nonsingular simultaneously, fixing the residual and radical data. This works regardless of the dimension of the full mod-p Selmer group. Any prime with the prescribed Frobenius conjugacy class then passes (B) by Section 1, since rescaling the chosen residue character preserves nonsingularity.

If \(r=[F:\mathbf Q]\), then \(r\le2\prod_{p\mid D}2p^{25}\le D^{26}\). The local different exponent is at most \(e-1+e\,v_\ell(e)\) for ramification index e. For example, pass to the maximal unramified subextension and differentiate an Eisenstein polynomial of a uniformizer. The possible nonzero terms in the derivative have distinct valuations modulo e and the leading derivative term gives this upper bound. Since F is Galois, \(e\mid r\). Hence
\[
 |\operatorname{disc} F|\le(\operatorname{rad}(2ND)\,r)^r.
\]
[H. Kadiri and P.-J. Wong, *Primes in the Chebotarev density theorem for all number fields*, Theorem 1](https://www-math.nsysu.edu.tw/~pjwong/stuff/leastprimeALL.pdf) gives the exponent 310 in (A). The progression itself forces \(q>D\), hence good reduction. The formula (D) now follows from F33 Step 29 since \(a_q=0\), after replacing the fourth binomial moment by the fourth power using the lower vanishings.

**Avoiding large rational multiples in the test.** One can obtain the residue input in (B) without ever expanding \(x((q+1)P)\) over the rationals. Write \(x(P)=A/B\) in lowest terms, and let \(\phi_n=x\Psi_n^2-\Psi_{n-1}\Psi_{n+1}\) with the standard compatible division polynomials. Then
\[
 \lambda_p(a_n(P))=\lambda_p\!\left(B^{n^2}\phi_n(P)\bmod q\right).
\]
Indeed \(\phi_n\) and \(\Psi_n^2\) are polynomials in x of degrees \(n^2\) and at most \(n^2-1\), respectively, with integral coefficients and the former monic. Homogenize both to degree \(n^2\). The resulting forms have no common zero modulo any good prime of odd residue characteristic. To see this even at a prime dividing n, reduce the identity of maps \(x([n]P)=\phi_n(P)/\Psi_n(P)^2\) by cross multiplication on the good model. The reduction of \(x\circ[n]\) is surjective of degree \(2n^2\), counting inseparable degree, and the reduction of \(\phi_n\) is nonzero by monicity. Thus the denominator cannot be identically zero, and the induced rational map on the x-line has degree \(n^2\), ruling out cancellation. The common integer factor at the input \((A,B)\) can therefore only involve primes of \(2N\), killed by the imposed character restrictions. Since \([n]\bar P=O\), the homogenized numerator is nonzero at q. Homogenization is important if the initial rational abscissa is not integral. This is a finite-field evaluation of standard multiplication polynomials, not an assumption about cancellation in unreduced global coordinates.

## 3. An explicit tensor with both evaluations

Write \(B_a=\Re I(a/q)/\Omega\). They lie in \((2\cdot64\cdot7585^3)^{-1}\mathbf Z\) by F31 and central vanishing. Choose rational \(v_t\), \(1\le t<q\), with
\[
 q^2v_t\in\mathbf Z,\qquad \sum_{t=1}^{q-1}v_t=-1,\qquad
 |v_t-\cos(2\pi t/q)|\le q^{-2}.
\]
Take floors after scaling by \(q^2\), then distribute the integer deficit in unit increments to distinct entries. The deficit is less than \(q-1\) by summing the fractional parts. For uniqueness one may use the increasing order of t. Set
\[
 B^*_{q,j}=q^{-1}\sum_{a=1}^{q-1}B_a v_{aj\bmod q},
 \quad M=\lceil q^{1/20}\rceil+(q-1)^{-1},\quad
 w_j=\frac{1}{1+(j/M)^4},\qquad
 \mathcal U_q=\frac1{48}\sum_{j=1}^{q-1} w_j B^*_{q,j}[j]^4.             \tag{E}
\]
The rational damping satisfies \(w_j\equiv1\bmod D\), because \(M(q-1)\equiv1\bmod D\). Its denominator after reducing is prime to D. At each \(p\mid D\) expand \((\lambda_p(t)-\lambda_p(a))^4\) with \(t=aj\bmod q\). The first four lower moments vanish, and the cosine row sum is exactly \(-1\). Thus
\[
 \operatorname{ev}_{\lambda_p}\mathcal U_q
   =-\frac1{48q}\sum_a B_a\lambda_p(a)^4
   =-\frac{m_4(q)}{2q}= C_p\det H^{\rm pt}(\chi_q).
\]
The last equality uses \(a_q=0\), \(q\equiv1\bmod p\), and F33 Step 29. Here centering does not affect the first five moments because each residue fiber has equal size and \(p>5\). The calculation proves the finite part of (C).

## 4. A power-saving real estimate at that same prime

For a good q coprime to N, the split in F27 Step 18 can be taken at height \(y=q^{-3/2}\) instead of the symmetric height. The companion height is \(y'=1/(Nq^2y)=1/(N\sqrt q)\), and the companion residue is \(-(Na)^{-1}\bmod q\). Thus \(\Omega B_a\) is the sum of the real Fourier series
\[
 \sum_{k\ge1}(a_k/k)e^{-2\pi ky}\cos(2\pi ka/q)
\]
and the corresponding companion series with \(y'\) and the companion residue. The sign is plus by the base root number and would be harmless for the bound. Use \(|a_k/k|\ll_\epsilon k^{-1/2+\epsilon}\). Splitting symmetrically first gives \(|B_a|\ll_{E,\epsilon}q^{1/2+\epsilon}\), so replacing \(v_t\) by the exact cosines costs \(O_{E,\epsilon}(q^{-3/2+\epsilon})\) in \(B^*_{q,j}\).

For \(1\le j\le q/2\), cosine orthogonality on the first series gives half the j-th coefficient plus the terms \(k\equiv\pm j\bmod q\), \(k\ne j\), with an error from the omitted residue zero of size \(O_{E,\epsilon}(q^{-1/4+\epsilon})\). Indeed the entire absolute sum is \(O_\epsilon(q^{3/4+\epsilon})\) after relabelling \(\epsilon\). The aliases are bounded by
\[
 \ll_\epsilon q^{-1/2+\epsilon}
   \sum_{h\ge1} h^{-1/2+\epsilon}e^{-c h/\sqrt q}
 \ll_\epsilon q^{-1/4+\epsilon}
\]
with the same relabelling. Removing the damping from the j-th coefficient costs \(O_\epsilon(q^{-1+\epsilon})\). The companion average is a sum of prime Kloosterman sums divided by q, bounded by \(2q^{-1/2}\) by Weil, with the degenerate case a Ramanujan sum. Its whole contribution is \(O_{E,\epsilon}(q^{-1/4+\epsilon})\) since its length scale is \(\sqrt q\). Therefore
\[
 B^*_{q,j}=\frac{a_j}{2j\Omega}+O_{E,\epsilon}(q^{-1/4+\epsilon}),
 \qquad 1\le j\le q/2 .
\]
For the Weil bound see [G. Harcos, *Weil's bound for Kloosterman sums*, Theorem 1](https://www.renyi.hu/~gharcos/weil.pdf). The pointwise estimate for \(j>q/2\) is unnecessary. The crude \(O_{E,\epsilon}(q^{1/2+\epsilon})\) there gives total tail \(O_{E,\epsilon}(M^4 q^{-5/2+\epsilon})\), including the logarithms by changing \(\epsilon\). Since \(\sum w_j=O(M)\), (E) gives
\[
 \operatorname{ev}_\infty\mathcal U_q=
 \frac1{96\Omega}\sum_{j\ge1}\frac{a_j}{j}\frac{(\log j)^4}{1+(j/M)^4}
 +O_{E,\epsilon}(q^{-1/5+\epsilon}).
\]
Mellin inversion of \(1/(1+x^4)\) uses the kernel \((\pi/4)\csc(\pi s/4)\). Shift the integral of \(M^s L^{(4)}(E,1+s)\) times this kernel from \(\Re s=1\) to \(-5\). The fixed-strip polynomial growth from modularity and Cauchy bounds on derivatives suffice because of exponential decay of the cosecant. The residues are \(L^{(4)}(E,1)-M^{-4}L^{(4)}(E,-3)\), with residual integral \(O_E(M^{-5})\). F33 Step 16 gives the denominator \(R+O_E(q^{-2})\), proving (C).

## 5. What is and is not forced at this stage

For \(D=D_m\) from F33 Step 30 the prime can be selected before looking at any modular-symbol value, using the four points alone. The real comparison has error \(O_{E,\epsilon}(D_m^{-1/5+\epsilon})\), since \(q>D_m\). In particular the error along the selected sequence decays exponentially in m by the prime number theorem. For any fixed precision on W the sign or size of the real expression can thus be estimated separately while all support decisions through m are made by the same two tensors. None of this compares real logarithms to discrete logarithms by an order-preserving map.

A concrete warning about the remaining problem is already present in (E). Replacing the entire tensor by \(q^{-1}\mathcal U_q\) preserves its discrete evaluations for every prime dividing \(D\) and sends its real evaluation to zero. This changes the prescribed analytic normalization and is no counterexample to BSD. It shows why the finite congruences and even upper bounds on real size alone cannot prove a positive real lower bound in terms of the support. Likewise an element \(1-q^{-1}\) vanishes at all these finite moduli but tends to one. An independent argument using the fixed normalization or a separate bound on the last possible p is still needed. The auxiliary prime bound must not be substituted for such a bound. The arguments in this note have not been formally verified.
