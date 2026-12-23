# The first cyclotomic obstruction from the same ten numerators

## Statement

Assume the marked curve and F33's CM inputs for the single-scalar theorem. For \(p\ge103\), set \(n_p=\# E(\mathbf F_p)=p+1-a_p\) and
\[
 f_p(u)=(u^{p-1}-1)/p\bmod p \quad (u\in\mathbf Z_p^\times),
 \qquad
 h_*(P)=n_p^{-2} f_p(a_{n_p}(P)).
\]
Here \(a_n(P)\) is the reduced numerator of \(x(nP)\) as in F34. Take the matrix \(H_*\) with these diagonal entries and half-polarize on the six pair sums. Then in the same normalizations as F34 Steps 7 and 15,
\[
 \boxed{\quad m_4(p^2)=(a_p-1)^2 C_p\det H_* \pmod p .\quad}       \tag{1}
\]
Use the direction \(f_p\) for the first cyclotomic moment. For another choice multiply the moment and determinant by the same fourth power. This identifies the **ramified** first cyclotomic obstruction. The flat proof in F34 by itself only treated characters unramified at p. The proof below also gives an alternative to that flat proof at p for every tame character.

In the inert case write A for F33's determinant of the full polarization of \(h_\eta/p\) reduced modulo p. Then \(\det H_*=A/16\), so
\[
                      16m_4(p^2)= C_p A.                         \tag{2}
\]
For \(A\ne0\) one can read \(C_p\) from the first cyclotomic layer alone. In the notation of F32 Step 17 its normalized \(q_\alpha\) has residue \(C_p/4\) at the uniformizer \(\alpha\) already before proving equality of the two roots. Indeed \(e\equiv m_4\), \(g\equiv1\pmod p\), and \(16R_\alpha\equiv A\bmod\alpha\). A zero fourth moment on the first layer proves nontrivial primary support when this determinant is a unit. When A vanishes (2) need not read the scalar. No equality \(C_p=4\) or nonvanishing for all remaining p has been proved.

## 1. Elementary formal norm calculation

The marked curve has rational 2-torsion and good p. Hasse gives \(0<n_p<2p\), and evenness excludes \(n_p=p\). Thus \(1-a_p\not\equiv0\bmod p\). For the ramified local cyclic degree-p extension L in the first cyclotomic layer the trace of formal points maps onto the base formal subgroup. The same holds for a degree-p line in the compositum with the unramified degree-p extension. It holds in the unramified case by lifting the residue trace. For the ramified cases, the conductor exponent is 2 and the different exponent is \(2(p-1)\) by conductor-discriminant. In particular, for \(i\ge1\),
\[
 \operatorname{Tr}\mathfrak m_L^i
   =p^{\lfloor(i+2p-2)/p\rfloor}\mathbf Z_p
\]
by the trace-dual definition of the different. Choose a local parameter \(s=x^{-1/2}\) with \(s=-x/y+\cdots\) at O. Then
\[
 \log_\omega(s)=\int_0^s(1-7585t^4)^{-1/2}\,dt .
\]
For \(s\in\mathfrak m_L\), all terms of the trace with exponent \(i\ge2\), other than \(i=p\), are zero modulo \(p^2\). Indeed the coefficient costs at most \(v_p(i)\), and \(\lfloor(i+2p-2)/p\rfloor-v_p(i)\ge2\) in this range. The coefficient of \(s^p/p\) reduces to \(a_p\) by the Hasse invariant. Directly, the coefficient of \(x^{p-1}\) in \((x^3-7585x)^{(p-1)/2}\) equals \(a_p\bmod p\) by the finite-field character sum and agrees with the binomial coefficient of \(t^{p-1}\) above. The identical trace estimate on \(\log(1+s)\) gives
\[
 \operatorname{Tr}(s+s^p/p)=0\bmod p^2.
\]
Indeed every norm of a principal unit in this ramified extension is \(1\bmod p^2\), since the corresponding local order-p character is nontrivial on principal units and trivial on \(1+p^2\mathbf Z_p\). Thus \(\operatorname{Tr}\log_\omega(s)\equiv(1-a_p)\operatorname{Tr}s\bmod p^2\). The possible traces of s fill \(p\mathbf Z_p\). The logarithm on the base formal subgroup identifies it with \(p\mathbf Z_p\), and the image of the formal norm is closed. This proves surjectivity without signed trace generators.

## 2. The cubical rational function and its unit

Everything in Sections 2–4 is local over \(\mathbf Q_p\). Use \(S(Z)=\sum_i Z_i\) on \(E^p\) with \(i\in\mathbf F_p\), and \(s_{ij}(Z)=Z_i+Z_j\). The divisor
\[
 S^*(O)+(p-2)\sum_i Z_i^*(O)-\sum_{i<j}s_{ij}^*(O)
\]
is principal by the theorem of the cube, applied inductively to the addition maps. In detail, \(f\mapsto f^*\mathcal O(O)\) modulo isomorphism has vanishing third difference and zero constant term, so its value on a sum equals the sum of its individual values plus all pairwise cross terms. See [Milne, Abelian Varieties, Corollary 5.3](https://www.jmilne.org/math/CourseNotes/AVc.pdf). This uses pullbacks of line bundles, not an ill-defined pullback divisor along a constant map.

Take a rational function F with this divisor. On the good product model remove its vertical valuation by a scalar, as the special fiber is integral and the model regular. Put \(z=-x/y\). On the formal product its expansion has the shape
\[
 F(Z)=U(Z)\,\frac{z(S(Z))\prod_i z(Z_i)^{p-2}}
                           {\prod_{i<j} z(Z_i+Z_j)},\quad
 U\in\mathbf Z_p[[z_i]]^\times,\quad U(0)=1                         \tag{3}
\]
after normalizing the remaining scalar. The asserted unit follows by cancellation of Cartier divisors in the completed local ring. Permutation invariance follows by uniqueness and the constant term. Under simultaneous inversion F changes by \((-1)^{1+p(p-2)-\binom p2}\), and U is even.

Use F34's \(\Psi_p,\Lambda_t\). For any one-variable function g put
\[
 \mathcal D g(Z)=g(S(Z))\prod_i g(Z_i)^{p-2}/\prod_{i<j}g(Z_i+Z_j).
\]
For \(\Lambda\) use the corresponding arguments \(S(t),t_i,t_i+t_j\) in the torsion subscript as well. Then
\[
 \mathcal D\Psi_p(Z)=F([p]Z)/F(Z)^{p^2},\qquad
 \mathcal D\Lambda_t(Z)=\big(F(Z)/F(Z+t)\big)^p.                    \tag{4}
\]
The first follows by divisors. The multiplicative constant is one by comparing leading homogeneous terms at the origin, using \(\Psi_p(W)\sim p z(W)^{1-p^2}\) and \([p]z\sim pz\). For the second, raise to the p-th power and use the first identity. The remaining constant in \(\mu_p\) equals its inverse by \(Z\mapsto-Z-t\), so it is one. The normalization here works for all odd p.

## 3. A norm computation of the local lift

Let \(X=nP\) be a non-torsion rational point formal at p, with reduced denominator \(d=d_n(P)\). Take a nonzero local character \(\chi\) cutting out L, unramified or ramified as above. Choose a formal point \(R\in E_1(L)\) with norm X by Section 1. Index its conjugates \(R_i\) so \(gR_{i-\chi(g)}=R_i\). No two distinct indexed conjugates can sum to O since an odd-order automorphism taking a point to its negative would make it two-torsion. Choose \(pY_i=R_i\), put \(Y=\sum Y_i\), and let
\[
 c_{g,i}=gY_{i-\chi(g)}-Y_i,\quad c_g=\sum_i c_{g,i},\quad
 w_g=\sum_i i c_{g,i}.
\]
Then \((w,c)\) is an actual local Kummer lift for the two-layer module, not just a cohomological lift. In fact in the Weil restriction take \(T=\sigma-1\) on the index lattice, \(\sigma e_i=e_{i+1}\). The point \(T^{p-2}(Y_i)_i\) belongs to the trace kernel and its \(T^2\) multiple is rational since \(T^p\) kills the p-torsion tuple of differences. Moreover \(T^{p-2}e_i=T^{p-2}e_0+iT^{p-1}e_0\bmod p\), and the top vector is the diagonal sum. This gives the stated coordinates and \(dw=-\chi\cup c\).

For each i and each pair \(i<j\), use F34's diagonal primitive \(-2b\) on \(Y_i\) and \(Y_i+Y_j\) with root of \(\Psi_p\) itself, without a denominator. Use permuted Galois action in these cochains. For example, if \(U_i^p=\Psi_p(Y_i)\), then
\[
 b_{g,i}=gU_{i-\chi(g)}/(U_i\Lambda_{c_{g,i}}(Y_i)).
\]
Write \(h_{ii}\) for the resulting diagonal primitive and \(h_{ij}\) for half the difference of the pair primitive and the two diagonal primitives. These are entries of a symmetric matrix of cochains, with the simultaneous index permutation and the usual action on \(\mu_p\). Thus its differential is the symmetrized Weil cup of the individual \(c_i\)'s. Write
\[
 H=\sum_{ij}h_{ij},\quad K=\sum_{ij} i h_{ij},\quad h_X=-2b_X
\]
where \(b_X\) uses the root of \(\Psi_p(Y)/d\) as in F34. The identities (4) give, up to a harmless coboundary,
\[
                 h_X=H-2\kappa(F(R_i)/d).                         \tag{5}
\]
Here \(\kappa\) is the local multiplicative Kummer class. Explicitly, if \(U_{ij}^p=\Psi_p(Y_i+Y_j)\), take the root at Y to be
\[
 F(Y_i)^{-p}\,(F(R_i)/d)^{1/p}
       \prod_{i<j}U_{ij}\prod_i U_i^{2-p},
\]
where F uses the whole tuple. The first formula (4) verifies the root and the second cancels its translation factor. The ordered matrix sum H equals the sum of the pair primitives plus \(2-p\) times the diagonal sum, so no extra factor of two enters.

For clarity the weight i in K is **not** invariant. Let \(e\) be the F34 commutator form and let \(J(g)=e(w_g,c_g)\). The permutation transports a second cochain of weight i to weight \(i+\chi(g)\). Expanding gives
\[
 \begin{aligned}
 dK(g,g')&=\tfrac12\{e(w_g,gc_{g'})+e(c_g,gw_{g'})
                   +\chi(g)e(c_g,gc_{g'})\}-(\chi\cup H)(g,g'),\\
 dJ(g,g')&=-e(w_g,gc_{g'})+e(c_g,gw_{g'})
                   +\chi(g)e(c_g,gc_{g'}).
 \end{aligned}
\]
Hence \(d(K-J/2)=w\cup c-\chi\cup H\). By (5), the local invariant of the F33 obstruction on the diagonal is exactly
\[
                  2\operatorname{inv}_p(\chi\cup\kappa(F(R_i)/d)).      \tag{6}
\]
Changing Y locally is justified by F34 oldplaces.md, first calculation. Thus there is no compatibility assumption on local choices of the global division point.

## 4. Eliminating the formal unit

All single and pair factors in (3) evaluated at the orbit \((R_i)\) give norms. The cyclic permutation has free orbits on the single indices and the unordered pairs because p is odd. The factors are nonzero by Section 3. The unit \(U(R_i)\) is also a norm.

For a proof, work up to total degree \(2p-1\) in the formal parameters. The constant term is one. Proceed by increasing degree, maintaining evenness and cyclic symmetry. Every nonconstant surviving monomial orbit below degree \(2p\) has p elements. A fixed monomial must have every exponent equal. The only candidate in the range is the product of all p variables, of odd degree. For a representative monomial M with coefficient a at the first surviving degree, divide by the invariant product \(\prod_{\tau\in C_p}(1+a\tau M)\), canceling its orbit at that degree. This preserves evenness, the constant term and cyclic invariance. After evaluation each removed product is a norm of a unit of L. The remaining series evaluates into \(1+p^2\mathbf Z_p\) because all formal parameters have valuation at least \(1/p\) and the result is invariant. This group is contained in the norm subgroup for both unramified and conductor-two characters. This proves the assertion without a formal p-th root of a unit.

Consequently (6) uses only \(z(X)/d\), a p-adic unit. Moreover
\[
 (z(X)/d)^2 = a_n(P)^{-1}\,x(X)z(X)^2,\qquad
 x(X)z(X)^2=(1-7585/x(X)^2)^{-1}\in1+p^4\mathbf Z_p.
\]
At an unramified character the invariant is therefore zero. At the cyclotomic character it is \(\pm f_p(a_n(P))\) by reciprocity, the same sign as at the tame prime when both characters are normalized by their action on roots of unity. The sign disappears in dimension four.

For a pure cyclotomic character take \(n=n_p\). It is even. The other places contribute zero by F34's nonformal good and additive calculations because their characters are unramified. Dividing by \(n_p^2\) and polarizing proves (1) on the F33 scalar theorem. At inert p the log convention gives \(f_p(u)\equiv-\log_p(u)/p\bmod p\); F33 Step 17 with \(n=p+1\) identifies these half-polarized entries with the negatives of half the entries of its full matrix, proving (2).

For a tame character at q one can instead take \(n=n_p\#E(\mathbf F_q)\), a p-unit. Then X is formal at both places, the obstruction at p is zero as just proved, and the usual q calculation applies. The formula descends to \(\#E(\mathbf F_q)\) in the numerator since the homogeneous multiplication form of index \(n_p\) is monic and has no discarded factor at a doubled input (F34 Step 7). At q the denominator of that input vanishes modulo q, so the new numerator is the \(n_p^2\)-th power of the old numerator there. This gives a second proof removing all radical splittings at the old places.

The same argument applies simultaneously to arbitrary sums of regular tame directions and the first cyclotomic direction. Multiply all the indicated n's, use the same monic reduction at each prime, and use (6) at p. Specifically the input second homogeneous coordinate at p is \(d_{n_p}^2\equiv0\bmod p^2\), giving \(a_{k n_p}\equiv a_{n_p}^{k^2}\bmod p^2\), as required for the Fermat quotient. The unit calculation is unchanged for an unramified perturbation of the local cyclotomic character. This proves linearity and the explicit point matrix in every such direction without deducing local linearity from a global determinant.

## 5. Linearity on the whole Selmer space

The preceding computation also removes a restriction in the final paragraph of F33/records/tame.md for \(s>4\). The full \(s\)-dimensional symmetric obstruction is linear in all sums of regular tame characters and the first cyclotomic character, without any splitting requirement at p.

It suffices to check the p-local contribution for fixed representatives and fixed primitives. Indeed the other places admit a linear choice of local lifts up to the Kummer condition as in F33. At p the Kummer space \(U_p\) is one-dimensional. Reduction has prime-to-p order and the base formal logarithm identifies the formal subgroup with \(p\mathbf Z_p\). Choose a generator of this quotient represented by a point X of formal parameter valuation one. The construction of Sections 1–4 works over the local field with \(d=p\) and this fixed X. It proves that with this fixed primitive \(h_X\) the local diagonal invariant is
\[
            2\operatorname{inv}_p(\chi\cup\kappa(z(X)/p)),
\]
also at zero character by taking the zero first coordinate. This is linear in the local character.

Explicitly, let c be the fixed local point cocycle. Write \(c_i=r_i c+dt_i\) locally for the global Selmer representatives. If w lifts c for a given character then \(w_i=r_i w+\chi\cup t_i\) is a Kummer lift in the first coordinate. In place of the global primitive \(h^0_{ij}\), take locally
\[
      h'_{ij}=r_i r_j h_X-r_i c\cup t_j+t_i\cup c_j.
\]
Its differential is \(c_i\cup c_j\). With this choice the obstruction differs from \(r_i r_j\) times the fixed local point obstruction by \(-d(r_i w\cup t_j)\), by the Leibniz rule. Restoring the original primitive adds the invariant of \(-\chi\cup(h^0_{ij}-h'_{ij})\), linear since the difference is a fixed cocycle. This proves the assertion without assuming \(s=4\), or inferring linearity from the determinant identity.

A consequence in the range \(s<p-1\) is an extension of the scalar theorem at the **actual** first possible degree s. Fix a basis of S and the same moment convention using degree s. Then there exists \(D_{p,S}\in\mathbf F_p^\times\) such that
\[
 \frac{m_s(m,\chi)}{\prod_{f\mid\mid m}u_f}
     =D_{p,S}\det H_S(\chi),\qquad
 u_q=a_q-2,\quad u_{p^2}=(a_p-1)^2.
\]
Here m is the conductor, with the product over its prime-power factors of exact exponent. The same formula holds upon inflating a direction to additional permitted factors and taking the moment at that enlarged modulus, including those factors in the product. Indeed \(s<p-1\) makes the valuation test and omission of characters in F33 valid through degree s. Choose \(s(s+1)/2\) tame directions spanning all symmetric matrices by the same central commutators. Adjoin any finite list of extra directions. The normalized moment is a homogeneous degree-s form in the coefficients by lower vanishing, singular precisely when the full obstruction is singular by the exact lift test. 
There is a short finite-field proof which removes the bound \(2s<p\) one would obtain by extending the interpolation proof verbatim. Work in coordinates \((B,y)\) where B is the arbitrary symmetric obstruction and y records the kernel of the linear map. For each \(U\in\mathrm{GL}_s(\mathbf F_p)\), restrict the homogeneous form to
\[
       B=U\operatorname{diag}(t_1,\ldots,t_s)U^t .
\]
Vanishing on each coordinate hyperplane implies divisibility by every \(t_i\), since the degree is less than p. Thus it equals \(D_U\det B\) on this subspace, with \(D_U\ne0\) independent of y. Two bases yielding a common invertible B have the same constant. Permuting or rescaling columns is harmless. For a two-column change with matrix \(\left(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\right)\) with all entries nonzero, take the new weights \((bd,-ac)\). The old off-diagonal entry vanishes and both weights are nonzero, giving a common invertible matrix. Every elementary shear is a product of two such changes. For \(S=\left(\begin{smallmatrix}1&t\\0&1\end{smallmatrix}\right)\), take \(A=\left(\begin{smallmatrix}b&d\\1&1\end{smallmatrix}\right)\) with b,d distinct outside \(\{0,t\}\). Both A and \(A^{-1}S\) have all entries nonzero. Elementary matrices, permutations and diagonal scalings generate the whole group by elimination. Therefore all \(D_U\) agree. Since every symmetric matrix is diagonalizable by congruence over this field, this proves the formula on every direction. Restriction to the spanning directions fixes a common scalar for all enlargements. This does not assert a bound \(s<p-1\) or identify the scalar at any s.

## 6. Review of F34's flat proof and its dependencies

The independent local norm proof above agrees with F34. I find the flat proof in F34/records/oldplaces.md sound with the following precision points.

- The relative Picard argument uses the universal section over the finite flat base \(G=\mathscr E[p]\). The special fiber may be nonreduced. The total scheme G itself is reduced because it is flat with reduced generic fiber. The statement about a possibly nonreduced base is harmless as a statement of the general Picard argument. The divisor trivialization uses semilocality of this actual base. The identity for the divisor of the division polynomial uses the nonzero reduction of the monic numerator and finiteness of multiplication even at supersingular reduction.
- In a commutative group of units, \(A^2=B^{2k+1}\) implies that \(t=B^k/A\) is the unique element with \(t^2 B=t^{2k+1}A=1\). The first equality follows by substitution and the second by multiplying \((t^2)^k\) by t. Uniqueness follows by dividing the two putative normalizations. This proves simultaneous normalization of the universal translation section without extraction of a root over the original base.
- The equation r of O on the p-division cover exists by semilocality and generic avoidance. Pull back the invertible ideal and its map to the structure sheaf. Generic injectivity implies injectivity by flatness over the DVR. This also applies on overlaps. The divisor of \(\Lambda_t(Y_1)\) is \(p(\mathrm{div}(r_1)-\mathrm{div}(r_2))\), which cancels the ratio used in the note. The overlap units are integral by this divisor argument. Merely knowing their p-th powers are units would be insufficient on a nonnormal base. The radical cover is finite free and the Čech identity extends by generic equality and flatness.
- The unramified shear extends by descent. Local points give integral Kummer torsors by properness and flatness of the isogeny. A generic isomorphism of their projected torsors extends by finiteness of the isomorphism torsor and the DVR property. Thus the use of the same Y for both computations is legitimate. The Čech class maps to the vanishing flat second cohomology by Kummer, Picard and Brauer triviality. The translation and representative formula in oldplaces.md justifies changing Y separately at every place.
- At the bad places the even multiple is formal at 2 and nonsingular at every odd bad prime by F18. On the identity group multiplication by p is bijective. In the nonformal case the odd polynomial reduces to \(p x^{(p^2-1)/2}\) by homogeneity. In the formal case the valuation after division by d is a multiple of p. Each gives an unramified Kummer class. The Weil sign is fixed up to inversion by the disjoint-divisor computation in F34/referee/check-tame.md and the determinant has degree four.

For clarity the dependence on the earlier arithmetic inputs is as follows.

1. The residual image has prime-to-p order by CM and the Cartan normalizer. The count at 17 gives discriminant \(-4\) with commuting i-action. Conjugation interchanges the two lines, giving absolute irreducibility. This supplies the joint vector image by inflation–restriction and semisimplicity. It also kills everywhere locally trivial classes in degree one by applying Chebotarev to the finite cocycle representation. Duality then kills the corresponding degree-two obstruction.
2. The trace kernel has \(T^{p-1}\) equal to p times an integral unit on the primitive lattice. Its T-Kummer condition is the ordinary one at every place by the local trace criterion for regular ramification, including p by Section 1 and the prime-to-p reduction order. The local lifting and adjustment test uses self-duality of the Kummer conditions and exactness of [Milne, Arithmetic Duality Theorems, I.4.10](https://jmilne.org/math/Books/ADTnot.pdf). At p the two-layer Kummer image has dimension two by the local index and absence of rational p-torsion. Its symmetric coefficient pairing induces an alternating cup. The line in the first coordinate is orthogonal to the entire image by Kummer isotropy, proving vanishing on this two-dimensional space. This also checks symmetry for a ramified character.
3. The map from the second Selmer layer onto its image in the first has kernel of size \(p^s\), since global T-torsion is zero and the preimage local condition is T-Kummer. Invertibility kills point classes, which lift at every depth, hence kills rank. It also gives \(T\Sha(A)[T^2]=0\), so the primary group is already killed by T. Only **after** this finite-group argument is the zero rational Bloch–Kato condition used on each CM weight-two constituent for [Burungale–Tian, Theorem 3.1](https://arxiv.org/pdf/2506.03465). Conversely at a nonzero norm, the [Burungale–Flach, Theorem 1.2 and Corollary 7](https://arxiv.org/pdf/2206.09874) argument applies to the auxiliary CM variety via the F32 descent and trace-volume calculation. All local trace indices here are one. The nontrivial order-p twists have the same conductor, so the discriminant exponent cancels the Gauss-sum exponent. The resulting valuation is the length of its primary group, at least \(s+\dim\ker H\). This checks the logical order relative to those external inputs and the inherited volume calculation. The base leading coefficient is not an input.
4. Commutators give every symmetric central translation since the Weil form is nondegenerate and 2 is invertible. These translations already occur in the second derived group, so one can fix the metabelian radical restrictions. The ten independent directions and the interpolation argument of F33 are consequently available. At omitted conductor \(p^2\) the Hecke multiplier is \(a_p^2-p+1-2a_p\) on the fourth moment after lower vanishings. This is a unit by Section 1. The finite-grid criterion uses individual degree at most eight, well below p. If \(s>4\), valuation alone annihilates every fourth moment. If \(s=4\), the determinant scalar is nonzero by the lift test.

The audit is relative to F18 and the named CM and volume inputs. It does not formalize the geometry, verify every upstream numerical certificate, or prove that the fourth-degree scalar is nonzero for every p. The first cyclotomic calculation identifies that scalar modulo p when the point determinant is invertible. Its value is still the missing arithmetic information.
