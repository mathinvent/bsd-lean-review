# Independent review of the ramified calculation

## Verdict and scope

The local computation in tame.md passes my checks. In particular the cubical unit is a norm even for an unramified perturbation of the first cyclotomic character. I find no sign or factor-of-two error in the stated determinant comparison. The passage to the modular-symbol residue is conditional on the F33 single-scalar theorem, including its cohomological and CM comparisons. The local calculation itself concerns only a Kummer obstruction. It provides no rationality of \(W\) or proof of \(C_p=4\).

There is a further consequence. The local calculation proves **linearity on the full Selmer group even for arbitrary mixed characters and \(s>4\)**. F33's final refinement had left this open. The argument below also gives the normalized degree-s moment identity when \(4\le s<p\), with a change to uncentered moments at the endpoint.

## 1. Formal trace and norms

For \(p\ge103\), Hasse and the nonzero rational point of order two give \(0< n_p<2p\) even, hence \(n_p\not\equiv0\bmod p\). This argument covers ordinary and inert primes. For a nonzero local Galois character \(\chi\) of order p, the multiplicative character obtained by local reciprocity is trivial on \(1+p^2\mathbf Z_p=(1+p\mathbf Z_p)^p\). If ramified, it is nontrivial on \(1+p\mathbf Z_p\), since the residue units have order prime to p. Thus its unit kernel there is exactly \(1+p^2\mathbf Z_p\), also after adding any unramified character. The norm of \(1+\mathfrak m_L\) is contained in this kernel because of reduction of the field norm. This conclusion only concerns principal units. It need not hold for the norm of an arbitrary unit.

For the ramified case, \(e=p,\ f=1\). All \(p-1\) nontrivial characters of the extension have conductor exponent two, giving different exponent \(2p-2\). By trace duality,
\[
 \operatorname{Tr}(\mathfrak m_L^i)\subseteq p^a\mathbf Z_p
 \quad\Longleftrightarrow\quad i-pa\ge-(2p-2).
\]
This proves the stated equality of ideals, including \(\operatorname{Tr}\mathfrak m_L=p\mathbf Z_p\). For the exponent estimate, \(2\le i<p\) gives 2. For \(i=kp,\ k\ge2\), the lower bound is \(k-v_p(k)\ge2\). For \(i>p\) prime to p the bound is immediate. Only \(i=p\) survives among the nonlinear terms. If \(p\equiv1\bmod4\), put \(j=(p-1)/4\). The Hasse coefficient is \(\binom{(p-1)/2}j(-D)^j\equiv4^{-j}\binom{2j}j D^j\bmod p\), \(D=7585\). Both coefficients vanish at inert p. The character-sum sign is positive since \(a_p=-\sum_x(x^3-Dx)^{(p-1)/2}\) modulo p and the sum of \(x^{p-1}\) is \(-1\). The coefficient in \(\log(1+s)\) is \(+1/p\). Consequently the trace of the elliptic logarithm is \((1-a_p)\operatorname{Tr}s\bmod p^2\), as claimed. Trace commutes with summation since the valuations of the traced terms tend to infinity. The base logarithm maps isomorphically onto \(p\mathbf Z_p\), and the compact image of the norm contains an element of valuation one in this coordinate. This proves formal surjectivity. For unramified degree p use the logarithm on \(p\mathcal O_L\) and surjectivity of the finite-field trace, which does not require the trace of 1 to be a unit. For full points in the ramified case, lift a base point whose p-multiple has the required reduction, then take a formal norm. Unramified full norms follow by Lang on reduction and formal surjectivity.

For the reciprocity convention and norm correspondence see [Milne, Class Field Theory, I.1](https://www.jmilne.org/math/CourseNotes/CFT.pdf). A uniform inversion of local reciprocity changes the sign of the obstruction at every prime, leaving the dimension-four determinant unchanged.

## 2. The cubical quotient, signs and the Kummer representative

- [Milne, Abelian Varieties, Corollary 5.3](https://www.jmilne.org/math/CourseNotes/AVc.pdf) gives the third difference of pullbacks used in the note. Thus the divisor is principal over \(\mathbf Q_p\). Its summands extend to Cartier divisors without vertical components since all displayed morphisms reduce to surjective addition maps or projections. There is only one vertical prime divisor on the regular product model. Cancelling it by a scalar gives the unit in (3), with constant normalized to one. Permutations preserve F by uniqueness. Inversion contributes exactly \((-1)^{1+p(p-2)-\binom p2}\) because \(z(-P)=-z(P)\), so U is even.
- The leading homogeneous factor of F has degree \(h=1+p(p-2)-\binom p2\). Both sides of the first identity in (4) have the same leading factor, namely \(p^h\) times that homogeneous factor to power \(1-p^2\). This comparison may be made on a generic line avoiding all zero linear factors in the leading quotient. For the second identity, the p-th powers agree since \([p](Z+t)=[p]Z\). Inversion \(Z\mapsto-Z-t\) inverts both sides. A constant in \(\mu_p\) equal to its inverse is one.
- Index conjugates by \(R_i=\sigma^iR_0\) with \(\chi(\sigma)=1\), and use the shift \(e_i\mapsto e_{i+1}\) on the tuple lattice. Then \(gY_{i-\chi(g)}-Y_i\) is the coordinate of the Kummer difference tuple. Its entries are p-torsion, so \(T^p\) annihilates this tuple. It is not necessary that \(T^p\) annihilate the original Y tuple. Therefore \(T^2(T^{p-2}Y_\bullet)\) is rational in the trace kernel. On the differences, \(T^{p-1}e_0=\sum_i e_i\) modulo p, and \(T^{p-2}e_i=T^{p-2}e_0+iT^{p-1}e_0\). This gives the coordinates \((w,c)\), the positive shear \(g(b,c)=(gb+\chi(g)gc,gc)\) and \(dw=-\chi\cup c\). Commuting these shifts with Galois uses the abelian cyclic quotient. No global point in the trace kernel has been assumed.
- The orbit argument excludes \(R_i+R_j=O\), and \(X\ne O\) excludes a vanishing total. Consequently the divisions, roots and all translated evaluations used in (4)–(5) avoid their zeros and poles. In the formula for the total root the powers \(2-p\) on single factors come from moving the single terms of \(\mathcal D\Psi_p\) to the other side. On taking the Galois ratio, \(F(Y_\bullet)^{-p}\) contributes \((F(Y_\bullet)/F(Y_\bullet+c_\bullet))^p\), which cancels the inverse of \(\mathcal D\Lambda\). Thus \(h_X=H-2\kappa(F(R_\bullet)/d)\) modulo a coboundary with precisely the given minus sign.
- Under permuted action the sum with weight i of a transported cochain is the transported weighted sum plus \(\chi(g)\) times the transported unweighted sum. Hence the isolated term in \(dK\) is \(-\chi\cup H\). Expanding \(w_{gg'}=w_g+gw_{g'}+\chi(g)gc_{g'}\) gives the stated \(dJ\), and \(d(K-J/2)=w\cup c-\chi\cup H\). The difference between this and the desired cocycle contributes \(+2\chi\cup\kappa(F(R_\bullet)/d)\). The permutation action on unordered pairs is sufficient, since the pair primitives use addition and are symmetric.
- Each degree below \(2p\) in the even cyclic unit has free nonconstant monomial orbits, since the only possible fixed nonconstant monomial has degree p. The orbit-product elimination preserves evenness and symmetry under the cycle. Evaluation of every removed product is an actual norm, with the integral coefficient fixed by Galois. The residual series evaluates in \(1+p^2\mathbf Z_p\). It is a norm in both cases by local reciprocity, or directly because that group consists of p-th powers of principal units in the base. This argument uses the residual order \(2p\), not only p.
- It follows that the class in (6) is \(-\operatorname{inv}_p(\chi\cup\kappa(a_n))\) since \(xz^2\in1+p^4\mathbf Z_p\). At tame q the identical expression holds with q in place of p. Arithmetic Frobenius reciprocity sends a unit to its inverse on roots of unity of the local prime-power order. Thus the sign relating the invariant and the additive logarithm is common to both calculations. The Fermat quotient has \(f_p(1-p)=1\) modulo p and \(f_p(u)=-\log_p(u)/p\bmod p\). Consequently the F32 first coordinate uses the desired direction. Full polarization of \(h_\eta/p\) gives \(-2H_*\) modulo p and determinant \(16\det H_*\). The factor \((a_p-1)^2\) reduces to one in the inert case. Finally \(q_\alpha=(e+\alpha o)/(4(1-\alpha)^2R_\alpha)\) reduces to \(4m_4/A=C_p/4\) when \(A\ne0\). Reduction modulo \(\alpha\) here needs no equality between roots.

**One clarification worth printing.** The monic reduction at p in the final mixed-character paragraph must be taken modulo \(p^2\), since a Fermat quotient is sensitive to the second digit. This works: \(x(n_pP)=a/d^2\) has \(p\mid d\), hence the entire denominator is zero modulo \(p^2\). The numerator form of multiplication by the additional factor b gives \(a^{b^2}\bmod p^2\) with no discarded gcd at a doubled input by F34 Step 7. Applying the Fermat quotient therefore supplies exactly \(b^2 f_p(a)\). At tame primes only reduction modulo q is needed.

## 3. Full local linearity, including extra Selmer classes

This closes the local linearity gap at the end of F33 records/tame.md. No hypothesis \(s=4\) is necessary. Denote by \(U\subset H^1(\mathbf Q_p,E[p])\) the ordinary local Kummer condition. Nonanomaly and the formal logarithm give \(\dim U=1\). Take a *local* formal point X with \(z(X)=p\), so its class spans U. Fix a cocycle c from one division point Y for X. Form the same primitive h of \(c\cup c\) as in tame.md, now using the local scalar \(d=z(X)\) in \(\Psi_p(Y)/d\). The proof of (5) works for every fixed \(d\in\mathbf Q_p^\times\), since it only pulls out its p-th root. No global rationality of X was used in the local proof.

For every \(\chi_p\) choose the Kummer lift \((w_\chi,c)\) as in §3 of tame.md. Match the fixed Y by changing one \(Y_i\) by the necessary p-torsion point, and match the chosen primitive up to a root coboundary. For \(\chi_p=0\) choose \(w_0=0\). The norm elimination proves
\[
             \operatorname{inv}_p(w_\chi\cup c-\chi_p\cup h)=0
\]
simultaneously for all directions, since \(z(X)/d=1\).

For fixed representatives of any global Selmer basis, write their restrictions as \(c_i=k_i c+dt_i\) with \(k_i\in\mathbf F_p,\ t_i\in E[p]\), independently of the direction. One may use
\[
 w_i=k_i w_\chi+\chi_p\cup t_i,\qquad
 h'_{ij}=k_i k_j h-k_i c\cup t_j+t_i\cup c_j .
\]
The first formula follows by adding the shear coboundary of \((0,t_i)\). The second satisfies \(dh'_{ij}=c_i\cup c_j\). In fact
\[
 w_i\cup c_j-\chi_p\cup h'_{ij}
 = k_i k_j(w_\chi\cup c-\chi_p\cup h)-k_i\,d(w_\chi\cup t_j).
\]
Thus the contribution at p for the fixed global primitive \(h^0_{ij}\) is
\[
       -\operatorname{inv}_p\bigl(\chi_p\cup(h^0_{ij}|_p-h'_{ij})\bigr).
\]
The difference is a fixed local one-cocycle. This proves linearity over the entire two-dimensional character space. All other places already have the F33 linearity proof. In particular the full s-by-s matrix is linear on arbitrary finite sets of regular tame and cyclotomic directions, including when \(\Sha(E)[p]\ne0\). The proof does not extend the explicit rational numerator formula to a non-point Selmer class.

## 4. F33 input audit and a higher moment consequence

The passage to the single-scalar statement uses more than the formal norm. It assumes the global duality calculation of F33 Steps 26–27, the CM valuation criterion for the auxiliary trace kernel and the governing-field construction of Step 28. In particular the relevant reverse implication uses [Burungale–Tian, Theorem 3.1](https://arxiv.org/pdf/2506.03465) on the even-weight CM *newform constituents* after killing rational Bloch–Kato Selmer, not the elliptic-curve statement alone on a higher-dimensional variety. In the forward direction [Burungale–Flach, Theorem 1.2 and Corollary 7](https://arxiv.org/pdf/2206.09874) requires the CM endomorphism and type hypotheses and nonvanishing as supplied in F32. For mixed conductors the cyclic trace kernel still has dimension \(p-1\), the cyclotomic augmentation lattice over \(\mathbf Z[i]\), and the same CM centralizer \(\mathbf Z[i,\zeta_p]\), since the character field extension is disjoint from \(\mathbf Q(i)\). Every nontrivial constituent has the same conductor as a Dirichlet character of that cyclic extension. The conductor-discriminant cancellation is unchanged. Full local norms at p were checked above. A direct use of the two axis identities of F33 Step 29 suffices for (1). This review does not claim a formal proof of the inherited global arguments.

Here is an extension on those same inputs. For \(s=\dim\mathrm{Sel}_p(E/\mathbf Q)\) with **\(4\le s<p\)**, there is a nonzero scalar \(C_{p,s}\) depending on the chosen full basis and pairing, such that for the conductor list \(f_i\) of F33 and every direction x,
\[
 \frac{\sum_{a\bmod m}^{\times}(\sum_i x_i\chi_i(a))^s\Re I(a/m)/\Omega}
      {s!\prod_i u_{f_i}}
        = C_{p,s}\det\left(\sum_i x_i H(\chi_i)\right)
        \quad\bmod p,\qquad m=\prod_i f_i .
\]
Use the full s-by-s obstruction and **uncentered** symbols here. This scalar is distinct from the fourth-moment scalar when \(s>4\). F33 gives the nonzero valuation criterion \(v_p(P)=s\) precisely when the full matrix is nonsingular.

For a direction of full conductor, the uncentered polynomial in \(X^i\) has integral p-adic coefficients by the F31 grid and \(I(0)=0\). Its value at \(X=1\) is exactly zero by the Hecke trace back to the central value. Thus when evaluated at \(X=\zeta_p\), a coefficient divisible by p in any *positive* degree in \(X-1\) costs at least p uniformizer units of valuation. This proves vanishing of all binomial moments below s and the equality test at s even for \(s=p-1\). At that endpoint centering would change the top residue and is generally impermissible. If the primitive norm is zero, the degree \(\le p-1\) polynomial is divisible by \(\Phi_p\) and vanishes at 1, hence is zero. Ordinary powers and binomial moments agree after the factorial normalization by lower vanishings. Removing a conductor factor again works by the F33 omission identities because character shifts contribute only lower terms.

For completeness one can replace F33's \(2s<p\) interpolation shortcut by a polynomial argument valid for \(s<p\). Use tame anchors spanning \(\operatorname{Sym}_s\) by the F33 central translations, and §3 for full linearity. Write the left polynomial as \(F(B,y)\) in the arbitrary matrix B and remaining coordinates y. It is homogeneous of degree s and vanishes at all rational tuples with B singular. Substitute \(B=\sum_{i=1}^h t_i v_i v_i^\top\) for any finite list of **fixed rational** vectors over \(\mathbf F_p\). Restrict to at most \(s-1\) nonzero \(t_i\), allowing arbitrary y. Each restriction is the zero polynomial by the finite grid and \(s<p\). Therefore every surviving monomial in t and y has at least s distinct t variables. The degree forces exactly s distinct variables, each once, and no y. In particular \(F(B+t vv^\top,y)\) is affine in t for every fixed rational B, v and y, by decomposing B into a sum of symmetric rank-one terms.

To extend the statement beyond the finite field, take the coefficient of \(t^2\) in that last polynomial. Its degrees in individual coordinates of v are at most 4, and in B and y at most \(s-2\). It vanishes identically by interpolation. As \(s<p\), vanishing of the second derivative at all base points implies the rank-one affine property over the algebraic closure as well. Independence of y already follows by using a spanning rational rank-one list in the first substitution. Now on a sum of \(s-1\) rank-one matrices the resulting polynomial is separately affine in the \(s-1\) scalar multipliers and homogeneous of degree s, hence zero. This covers all singular symmetric matrices over the algebraic closure. Irreducibility and squarefreeness of the determinant as in F33 force the claimed proportionality. Evaluation on an invertible matrix gives a nonzero constant, unchanged by adjoining further conductor factors by the omission identities.

This gives a full higher-moment identity in the specified range. It provides no bound that \(s<p\) for every p, no exclusion of \(s>4\), and no control of the arithmetic size of the lift in F34.

## 5. Comparison with the expanded tame.md and an explicit split-prime range

The later addition of §5 in tame.md independently gives the full linearity calculation and the \(s<p-1\) formula. Taking the point there with \(z(X)=p\) is exactly the normalization in §3 above. Its alternative finite-field argument works. The proposed two-column weights cancel the off-diagonal term \(ac(bd)+bd(-ac)\) and leave an invertible form. The diagonal entries are \(ab(ad-bc)\) and \(-cd(ad-bc)\). The matrices A and \(A^{-1}S\) both have nonzero entries under the restrictions given there. The missing endpoint \(s=p-1\) requires the uncentered convention of §4 above. The simultaneous reduction clarification modulo \(p^2\) has also been incorporated.

Here is an independent, very coarse upper bound showing the range \(s<p-1\) is actually guaranteed for all sufficiently large **split** primes, without any hypothesis of finiteness of the base group. The threshold is intentionally loose. It does not control the support.

Suppose \(p\equiv1\bmod4\) and \(p\ge103\). Put \(K=\mathbf Q(i)\), choose a Gaussian prime \(\pi\) above p and write \(V_\pi=E[\pi]\), \(L=K(V_\pi)\), \(d=[L:K]\le p-1\). This extension is cyclic of degree prime to p since the line is defined over K. The restriction map
\[
 H^1(\mathbf Q,E[p])\longrightarrow H^1(K,V_\pi)
 \longrightarrow H^1(L,V_\pi)
\]
is injective. Indeed the first arrow restricts and projects, the omitted conjugate coordinate is determined by conjugation, and both restrictions have prime-to-p degree. The strict Selmer subspace cut out by zero localization at p has dimension at least \(s-1\), by the one-dimensional local Kummer group. Its last image gives everywhere unramified homomorphisms to \(\mathbf F_p\). At p the classes are zero before projection. At good places away from p the Kummer classes are unramified, and at the four additive places the local Kummer group is zero by F18 and the additive identity component. Thus by the Hilbert class field theorem,
\[
                              s\le1+\log_p h_L .                     \tag{7}
\]

One has the elementary discriminant bound
\[
 |\operatorname{disc} L|\le (4\cdot 2^7 D^2 p)^d,\qquad D=7585 .
\]
To see this, outside \(2Dp\) use good reduction. Only **one** of the primes of K above p can ramify. The differential of \([\pi]\) is \(\pi\) for the choice \([i](x,y)=(-x,iy)\), so its kernel is étale at the conjugate place on the good model. At the other place the ramification is tame since \(d\mid p-1\). At each odd prime dividing D adjoining a fourth root of D gives good reduction, so again ramification is tame. At the unique prime above 2 the inertia image has order dividing 24. Indeed \(j=1728\) gives potential good reduction. The inertia image on \(T_3 E\) is finite and injects on reduction to \(\mathrm{SL}_2(\mathbf F_3)\), since \(\mu_3\) is unramified and \(1+3M_2(\mathbf Z_3)\) is torsion-free. Over \(K_2(E[3])\) inertia is then trivial on \(T_3 E\), giving good reduction by Néron–Ogg–Shafarevich and hence trivial inertia also on \(V_\pi\). Thus \(e\mid24\) at 2. The different exponent is at most \(e-1+v_w(e)\le7e-1\) since \(v_w(2)=2e\). For this elementary bound pass to the maximal unramified subextension and use the derivative of an Eisenstein polynomial at a uniformizer. The nonzero derivative terms have distinct valuations modulo e, so its valuation is at most that of the leading term. Norming the different and multiplying by \(4^d\) gives the bound.

By [Minkowski's ideal representative bound, Theorem 15.13](https://www.mit.edu/~anser/files/18_785.pdf), every ideal class has an integral representative of norm at most \((4/\pi_{\rm real})^d\sqrt{|\operatorname{disc} L|}\), where \(\pi_{\rm real}=3.14159\ldots\). Counting ideals with the Dedekind zeta function at \(6/5\) and \(\zeta_L(6/5)\le\zeta(6/5)^{2d}\le6^{2d}\) yields
\[
 h_L\le\left((4/\pi_{\rm real})^{6/5}36 (4\cdot2^7D^2)^{3/5}p^{3/5}\right)^d
       \le (10^9 p^{3/5})^d .
\]
In particular, at \(p\ge10^{24}\), (7) gives \(s\le1+(39/40)(p-1)<p-1\). Taking the zeta parameter \(1+1/\log p\) instead proves \(s\le(\tfrac12+o(1))p\). This is a range statement for the higher-moment theorem, not an upper bound on the last prime of support. At inert primes the single CM line used in (7) need not be defined over \(\mathbf F_p\), so the same proof does not give the range there.

