# F33. A common scalar and an exact primary length at inert primes

Use the F18 rank, basis, minimal model, component orders two and torsion order two, the known central vanishing, and the notation of F32 Steps 14–19. Take any good \(p\ge7,\ p\equiv3\bmod4\). Write
\[
 X_p=\Sha(E/\mathbf Q)[p^\infty],\quad
 \delta=\log_p(1-p),\quad g=(\delta/p)^4,\quad
 \epsilon=1+1/p,\quad v=\Omega/\Omega_\xi,
\]
where \(\Omega\) is the **full** real period, and \(\Omega_\xi\) is the [BKS] period. Put \(h=\min(v_p\widehat A,v_p\widehat B)\), using \(v_p(0)=\infty\). Every assertion below about the curve uses the quoted theorems and the specified inherited inputs.

## Result

If \(h<\infty\), both quotients of F32 Step 17 exist and satisfy
\[
 \boxed{\quad q_\alpha=q_{-\alpha}=q_p\in\mathbf Z_p,\qquad
 v_p(q_p)=\operatorname{length}_{\mathbf Z_p}X_p.\quad}
\]
Use infinite length for an infinite group, so \(q_p=0\) exactly in that case. No finiteness of the entire Tate–Shafarevich group is assumed. The root equality under primary finiteness uses no main conjecture. The exact valuation uses the proved CM main conjecture. If \(h=\infty\), the same theorem inputs give \(e=o=0\), and the quotients are undefined.

### 1. Interpolation without a normalization hypothesis

Set \(S=\{\infty,p,2,5,37,41\}\), \(X=1+T\), \(C_j=\alpha^{1-j}\Theta_j-\alpha^{-j}\nu_j\Theta_{j-1}\) as in F31. The paired coefficients are integral by F31 Step 2. The trace recurrence gives
\[
 C_{j+1}-C_j=\alpha^{-j}(\Theta_{j+1}+\nu_j\Theta_{j-1})
                 +\alpha^{-j-1}(p-\nu_{j+1})\Theta_j.
\]
Both parentheses are divisible by \(X^{p^j}-1\) over \(\mathbf Z_p[T]\). For \(m\ge1\) the valuation of the degree-\(m\) difference is at least
\[
 -(j+1)/2+\max(0,j-\lfloor\log_p m\rfloor),
\]
by \(i\binom{p^j}i=p^j\binom{p^j-1}{i-1}\). This tends to infinity for fixed \(m\) and is uniformly at least \(-(\lfloor\log_p m\rfloor+1)/2\). Hence \(C=\lim C_j\) converges on every closed subdisc of the open unit disc and belongs to [BKS] \(\mathcal H_1\), since its coefficients have absolute value \(O(\sqrt m)\). At an exact order \(p^j\) character, \(j>0\), all later approximants equal \(C_j\) and \(\nu_j\) vanishes. The conductor is **\(p^{j+1}\)**. The even Gauss sum identity yields
\[
 \chi(C/\alpha^2)=\alpha^{-j-1}\tau(\chi)L(E,\chi^{-1},1)/\Omega.
\]
Indeed integrate the Fourier series first above a positive cutoff, sum the additive character against \(\chi\), then let the cutoff tend to zero using the twisted cusp form. Evenness absorbs the real-part projection. The additive bad places have trivial Euler factors, and the twist is ramified at \(p\). At the trivial character both sides vanish by the central vanishing and the trace recurrence. Thus by [BKS §6.1] uniqueness,
\[
 \mathcal L_{S,p,\alpha}=v C/\alpha^2,\qquad
 [T^4]\mathcal L_{S,p,\alpha}=v(e+\alpha o)/\alpha^2 .
\]
Here the cyclotomic character sends the chosen generator to \(1-p\) throughout. This argument treats arbitrary degree and rules out adding a multiple of the logarithm by interpolation ambiguity.

### 2. The height determinant including the coordinate factor

The representation \(V_pE\) is crystalline and self-dual up to twist by the Weil pairing, the identification in [BKS (2.1.1)]. By [BKS §5.1.2] the splitting line is \(N_\alpha=\langle\varphi\omega-\alpha^{-1}\omega\rangle=\langle\eta+t\omega\rangle\), \(t=-1/(\alpha c)\). The Tate twist is already included in \(\varphi=\Phi/p\). [Benois §§6.1.1, 6.3.1] conditions S and N2′ hold over the base local field \(\mathbf Q_p\) with extended coefficients. Both full modules and their indicated quotients have only slopes \(-1/2\), so no eigenvalue one. By his Theorem III, Proposition 6.2.3 and [BKS Remark 5.4] the height equals Nekovář's for that section. In [Benois §3.2.1 (36)] the element of the first augmentation quotient corresponding to \(1\) is \(T/\delta\). The idèle character in §5.1.4 is \(\log_p\) at \(p\) and sends other uniformizers to \(-\log_p\ell\). Thus taking the coefficient of \(T\) divides every entry by \(\delta\). A simultaneous sign from the connecting map or Weil duality drops out in degree four.

For clarity, no comparison over a ramified coefficient field needs to be assumed. For a rational slope \(t\in\mathbf Q_p\), [Besser Thm 1.1] identifies Nekovář's pairing on the Kummer images with Coleman–Gross for exactly this complement and character. In [Benois §6.2.1, after (73)] the section enters once, in the composition \(\exp\circ\mathrm{pr}\circ s_{\rm dR}\circ w_t\circ\exp^{-1}\), followed by subtraction of a fixed lift and application of the character. Here \(w_t(\bar\eta)=\eta+t\omega\). All other maps extend linearly. The height is affine in \(t\), hence values at \(0,1\) determine it over \(\mathbf Q_p(\alpha)\).

Take \(M=(p+1)P\) for a nontorsion point. It is formal at \(p\) and reduces nonsingularly at every bad prime. [Balakrishnan–Besser Cor. 4.3, **first assertion**] gives the global self-pairing **exactly** as \(\tau_t(M)+2\log_p d_M\). The ordinary assumption concerns only the subsequent comparison with Mazur–Tate. By their Thm 4.1 the second-kind dual has class in the chosen complement and pairs to one against \(\omega\). It is \(-(x+t)\omega\), since its polar part in the normalized parameter \(u=-x/y\) is \(-du/u^2\) (the residue computation at the beginning of the proof of Cor. 4.2 is independent of ordinarity). Thus for \(z=\log_\omega\) one has \(\tau_t''=2(x+t)\). The sigma equation \((\log\sigma)''=-x\), symmetry and the zero tangential constant give
\[
 \tau_t=-2\log_p\sigma+t z^2.
\]
The difference has zero second derivative on the punctured formal disc, symmetry kills its linear term and \(\sigma/u\to1\) fixes the constant. Dividing by \((p+1)^2\) gives \(h_\eta+t\log_\omega^2\), with **positive** relative sign. Consequently the pairing matrix \(G_\alpha\) in [BKS Def. 5.5], after taking coefficients of \(T\), satisfies
\[
 \det G_\alpha
 =\delta^{-4}\det\!\left(\frac p2\widehat H+t p^2\widehat l\widehat l^{\,t}\right)
 =\frac{\widehat A+2\alpha c^{-1}\widehat B}{16g}=R_\alpha.
\]
This uses half-polarization for the matrix of a bilinear form from its diagonal. The denominator \(16\) accounts for the full polarization in \(\widehat H\). Since \(\alpha\notin\mathbf Q_p\), either determinant vanishes exactly when both \(\widehat A,\widehat B\) vanish.

### 3. Two roots and the absolute local valuation

Suppose first \(X_p\) finite. Residual irreducibility holds by F32 Step 2 using the good prime 17, which is distinct from every inert \(p\) here. Hence [BKS Hyp. 2.2, Rem. 2.3] applies. Trivialize the successive augmentation powers by \(T^i\). Write \(k=\kappa_\infty,\ r=R_\omega^{\rm Boc}\), \(\lambda=(\log_\omega(P_i))_i\). By [BKS Thms 5.6, 6.2(i)] and §1,
\[
 G_\alpha k=\lambda v\epsilon\,\frac{e+\alpha o}{(1-\alpha)^2},
 \qquad G_\alpha r=\lambda R_\alpha .
\]
Indeed \((1-\alpha^{-1})(1+\alpha^{-1})=\epsilon\). No factorial enters the augmentation coefficient. The logarithm vector is nonzero because its kernel on local points is torsion. For \(h<\infty\) these equations imply \(r\ne0\) and
\[
 \boxed{k=4v\epsilon\,q_\alpha r.}
\]
Both vectors are defined over \(\mathbf Q_p\) before choosing a root. This proves root independence under primary finiteness, with no assumption on analytic rank.

For the valuation use [Pollack–Rubin Thm 7.3] for CM supersingular \(p>3\), [Kobayashi Thm 7.4, preprint Thm 5.3.1] on the trivial tame character, and [BKS Rem. 7.2]. Together they give [BKS Conj. 7.1] in this case. Only the trivial tame component is needed. There is no large-image hypothesis on the equivalence, unlike some divisibility theorems. In passing between the two signs, conventions can exchange the labels, and both signed equalities are available. The local factors away from \(p\) in \(S\) are one. Irreducibility identifies the integral lattice and makes the period change a \(p\)-unit [BKS §2.1]. By [BKS Thm 7.8(d) and (7.3.2)] one has
\[
 \mathbf Z_p k= \mathbf Z_p\,4v\epsilon\,\# X_p\,r.
\]
The proof there explicitly uses the **primary** group, avoiding any reading of the shorthand \(\#\Sha\) in Thm 7.3 as an assumption of global finiteness. The \(4\) is \(16/2^2\). Thus \(q_p\mathbf Z_p=(\#X_p)\mathbf Z_p\). If \(h=\infty\), apply \(G_\alpha\) to this lattice identity. The right side maps to zero and the first equation forces \(e=o=0\).

For \(X_p\) infinite, put \(b=\mathrm{corank}_{\mathbf Z_p}X_p>0\) by finite generation of the dual. Restriction injects the ordinary base \(p^\infty\)-Selmer group into the invariants of **each** signed group over the cyclotomic tower. Indeed the base local points satisfy both trace conditions and \(E(\mathbf Q_\infty)[p]=0\), by residual irreducibility and fixed vectors for a finite \(p\)-group at each level. Hence the coinvariants of either signed dual surject onto a group of \(\mathbf Z_p\)-rank \(4+b\). Localizing at the height-one prime \((T)\) gives characteristic order at least \(4+b\), since length dominates the dimension of the reduction. By [Pollack–Rubin Thm 7.3] both signed functions have at least this order. The decomposition [Pollack Thm 5.6, Lemma 5.9] then gives the same lower bound for \(L_\alpha\) at both roots, since the two logarithm factors are regular at zero. Changes of period or inversion preserve order. The Riemann sums there use the same paired symbols as §1 up to a period constant. Replacing their exponents by representatives modulo \(p^j\) costs at least \(j-\lfloor\log_p m\rfloor\) in degree \(m\) before the measure denominator of size at most \((j+2)/2\) in valuation. Thus the limits agree up to that constant. This proves \(e=o=0\) without applying [BKS Hyp. 2.2] when it is false.

### 4. A finite support test even at a loss of regulator precision

For \(h<\infty\) one has
\[
 4g\binom e o=q_p
 \begin{pmatrix}1-p&4pc^{-1}\\-2&2(1-p)c^{-1}\end{pmatrix}
 \binom{\widehat A}{\widehat B}.
\]
The determinant \(2c^{-1}(1+p)^2\) is a unit by F29 Step 2. Thus
\[
 \min(v_p e,v_p o)=h+\operatorname{length}_{\mathbf Z_p}X_p .
\]
With the error bounds of F32 Step 15, the exact finite test for \(X_p=0\) is that at least one of
\[
 \frac{D_{2h+1}}{(-p)^h},\qquad
 \frac{D_{2h+2}}{(-p)^{h+1}}
\]
is nonzero modulo \(p^{h+1}\). For \(h=0\) this reads
\[
 4m_4=\bar q_p A,\qquad 2t=\bar q_p(A-\beta B),\qquad
 X_p=0\ \Longleftrightarrow\ (m_4,t)\ne(0,0).
\]
If \(A\ne0\) the first coordinate alone suffices. If \(A=0,\ B\ne0\) the second is necessary. More generally one may preselect a single coordinate from \((\widehat A,\widehat B)/p^h\bmod p\) by the same rule. This does not assume nondegeneracy of the restriction of the height to the kernel of localization.

### 5. The exact unresolved real comparison

For finite \(X_p\) and \(h<\infty\), [BKS Prop. 4.14] expresses their Conjecture 4.8 for a chosen embedding \(\iota:\mathbf R\hookrightarrow\mathbf C_p\) as
\[
 k=\epsilon\,\iota\!\left(\frac{L^*(E,1)}{\Omega_\xi R_\infty}\right) r .
\]
Consequently it is equivalent here to \(q_p=\iota(L^*(E,1)/(4\Omega R_\infty))\), with \(R_\infty\) the BSD Néron–Tate regulator. Use the full abscissa pairing, i.e. \(\hat h(P+Q)-\hat h(P)-\hat h(Q)\) when \(\hat h\) is half the canonical abscissa height. This is the desired \(W\) in the analytic-rank-four branch. In other branches \(L^*\) still means the actual first nonzero Taylor coefficient. None of the comparisons establishes vanishing of the real second derivative.

In particular the integral main conjecture fixes a lattice and allows a unit. Replacing \(k\) by a unit multiple preserves its lattice. The interpolated local function does select a specific vector, so this is a limitation of the lattice argument, not a freedom to rescale the actual function. No proof of the real identification or uniform control over all primes results.

## Primary references

- [Burns–Kurihara–Sano, *On derivatives of Kato’s Euler system for elliptic curves*, journal version](https://kurihara.math.keio.ac.jp/bks4.pdf). §2.1, Hyp. 2.2 and Rem. 2.3, Prop. 4.14, (4.3.3), §5.1.2, Thm 5.6, §§6.1–6.2, Rem. 7.2, Thm 7.8(d) and (7.3.2).
- [Benois, *p-adic heights and p-adic Hodge theory*](https://arxiv.org/pdf/1412.7305). Thm III, §§3.2.1, 5.1.4, 6.1–6.3, especially (36), (73) and Prop. 6.2.3.
- [Besser, *The p-adic height pairings of Coleman–Gross and of Nekovář*](https://arxiv.org/pdf/math/0209006). Thm 1.1 and comment following Thm 3.3. [Balakrishnan–Besser, *Coleman–Gross height pairings and the p-adic sigma function*](https://arxiv.org/pdf/1201.6016), Thm 4.1 and Cor. 4.3. [Stein–Wuthrich](https://wstein.org/papers/shark/shark.pdf), §4 for the Bernardi convention.
- [Pollack, *On the p-adic L-function of a modular form at a supersingular prime*](https://math.bu.edu/people/rpollack/Papers/On_the_padic_Lfunction_of_a_modular_form_at_a_ss_prime.pdf), Thm 5.6, Lemma 5.9. [Pollack–Rubin, *The main conjecture for CM elliptic curves at supersingular primes*](https://arxiv.org/pdf/math/0509604), Def. 3.3 and Thm 7.3.
- [Kobayashi, *Iwasawa theory for elliptic curves at supersingular primes*](https://doi.org/10.1007/s00222-002-0265-4). See the exact sequences at [UTMS 2002–4, Thm 5.3.1](https://www.ms.u-tokyo.ac.jp/preprint/pdf/2002-4.pdf) on the trivial tame component. The preprint and journal numbering differ.
