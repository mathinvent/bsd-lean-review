# A single-prime minimum, joint prime support and a common tame determinant

This is a proof proposal using F18, F30–32 and the external results below. It does not assume base BSD, base analytic rank, finiteness of base Sha, the leading-term conjecture of Burns–Kurihara–Sano, or any comparison of Bernardi heights. It does not prove an absolute support cutoff. The symbol normalizations, primitive trace varieties, and CM descent are as in F32.

## Results

Fix the marked curve, a prime \(p\ge103\), \(V=E[p]\), \(S=\operatorname{Sel}_p(E/\mathbf Q)\), \(s=\dim S\). A good prime \(q\equiv1\pmod p\) is called regular here if \(p\nmid\#E(\mathbf F_q)\). Every inert \(q\equiv1\pmod p\) is regular since \(a_q=0\). For any nontrivial order-p character at a regular q, let P denote the F31 norm. Then

\[
 \min_{q\text{ regular}} v_p(P)=s.
\]

In fact the relative natural density of equality among regular q, and separately among inert q in this progression, is
\[
 d_s(p)=\prod_{i=1}^{\lceil s/2\rceil}(1-p^{1-2i}).
\]
Hence the relative density of nonzero fourth moments among these q is zero if \(\Sha(E)[p]\ne0\), and \((1-1/p)(1-1/p^3)\) otherwise. For any finite list of p, these events are independent in a common inert progression. This is a statement of Chebotarev density with fixed list, with no assumption of independence as p varies in a growing list.

## Local obstruction

Allow a sum \(\chi\in H^1(\mathbf Q,\mathbf F_p)\) of additive characters of regular primes, each arising from its residue field unit group. Optionally include a character of conductor \(p^2\), in which case require the accompanying tame characters to be trivial on p. For \(\chi\ne0\) use the cyclic degree-p extension cut out by \(\chi\) and its primitive trace kernel A. Choose the lattice generator so Galois acts through \(\sigma^{\chi}\) on the lattice, replacing the generator by its inverse if needed. Write \(T=\sigma-1\).

By F32 Steps 4–6, \(\operatorname{Sel}_T(A)=S\). At a regular ramified prime the local group \(H^1(\mathbf Q_q,V)=0\) by self-duality of the zero Kummer condition. At p the local extension is unramified or precisely the first cyclotomic one. The trace is onto in the second case by F30 Step 15, ordinary and inert. At all other places use F32. The torsion in \(A(\mathbf Q)\) vanishes by F32 Step 7 or F30 Step 5. The rank-zero formula of F32 Steps 8–9 therefore gives, whenever the primitive norm is nonzero,
\[
 v_p(P)=\log_p\#\Sha(A)[p^\infty].
\]
For the mixed conductor, all nontrivial characters have conductor \(p^2\prod q\), hence precisely the same conductor-discriminant cancellation. Local norm indices are one. The argument from Selmer corank zero to complex nonvanishing uses Burungale–Tian Theorem 3.1 on *every* weight-two CM constituent as in F32 Step 8. The reverse implication and the order use Burungale–Flach Theorem 1.2 and Corollary 7.

The primitive lattice \(\mathbf Z_p[\zeta_p]\) gives an exact sequence
\[
 0\to V\to W=A[T^2]\xrightarrow{T} V\to0,\qquad
 g(b,c)=(gb+\chi(g)gc,gc).
\]
Indeed the kernel is the last two powers of T in the lattice modulo p, and \(T^{p-1}\) is p times a unit. Choose the top vector to give diagonal V. Thus a lift of a cocycle c is a pair \((b,c)\) with \(db=-\chi\cup c\). Locally every T-Kummer class has a lift to a \(T^2\)-Kummer class by using the same point. Two such lifts of the same fixed cocycle differ in the first coordinate by a cocycle in the ordinary Kummer condition U. In fact the preimage of the \(T^2\)-Kummer subgroup under \(H^1(V)\to H^1(W)\) is the T-Kummer subgroup, by composing both maps with \(H^1(A)\). Representatives can always be changed by a coboundary to give the fixed c.

At an unramified good place, including p, the local \(T^2\)-Kummer condition is the integral flat condition, by good reduction and Lang (or Česnavičius, Prop. 2.5(d)). The flat model is the unramified descent of two copies of \(E[p]\) using the displayed shear. In particular it depends only on the local character. At a bad prime, \(H^1(V)=0\) since the additive Kummer condition vanishes, hence \(H^1(W)=0\). At any place, rescaling a local character by \(k\ne0\) rescales the first coordinate of lifts by k while fixing the second. For a nontrivial local character this follows by changing the generator to \(\sigma^{1/k}\), using \(T'=k^{-1}T\) on W and scaling representatives by k. For a trivial local character the lattice splits and the condition is \(U\oplus U\). At a good prime away from p and the conductor it is the unramified condition.

## Global cocycles and lift criterion

Fix actual cocycles \(c_i\) for a basis of S beginning with the four points. Pair V using the additive Weil pairing e with values in \(\mu_p\). We write cups of V-cochains with this pairing understood. The class \(c_i\cup c_j\) is zero in every local Brauer group by isotropy of Kummer, hence globally by Brauer–Hasse–Noether and Kummer. Choose symmetric continuous 1-cochains \(h_{ij}=h_{ji}\) satisfying
\[
 dh_{ij}=(c_i\cup c_j+c_j\cup c_i)/2,\qquad
 h^0_{ij}=h_{ij}-e(c_i,c_j)/2,\qquad dh^0_{ij}=c_i\cup c_j.
\]
Here e in the middle formula is evaluated on the same group element. At good primes outside p the \(c_i\) are literally unramified because inertia acts trivially and their classes are unramified. We may take h also unramified there. Indeed at each extra ramified prime \(\ell\), the restriction of h to inertia is a homomorphism into \(\mu_p\), a multiple of the restriction of the Kummer cocycle of \(\ell\) by tame inertia. Subtract this multiple globally, with no new ramification outside p. Vanishing on inertia gives factorization through the local unramified quotient by the displayed cochain rule.

For each v choose local Kummer lifts \((b_{i,v},c_i)\). Define a matrix with values in \(\tfrac1p\mathbf Z/\mathbf Z\simeq\mathbf F_p\) by
\[
 H_{ij}(\chi)=\sum_v\operatorname{inv}_v
 \big(b_{i,v}\cup c_j-\chi_v\cup h^0_{ij}\big).
\]
The two terms together are a cocycle by the cochain rule. The sum is finite, independent of local lifts by isotropy, and independent of the chosen primitives by global reciprocity. Only p, bad places and the conductor can contribute. Set \(H(0)=0\). This matrix is linear on any of the indicated character spaces. At each fixed place the allowed local characters lie in one line, by unramifiedness at p or by the extra splitting hypothesis there. At a regular ramified q they may span two lines, but \(H^1(V)=H^1(W)=0\) there. Write \(c_i=du_i\) locally and choose the lift \(d(0,u_i)\), whose first coordinate is linear in the local character. At every one-line place use the rescaling rule already proved.

The matrix is symmetric. For the local lift pairs take the invariant pairing
\[
 ((b,c),(b',c'))\longmapsto e(b,c')-e(c,b').
\]
Their cup equals the difference between the ij and ji cochains defining H, plus \(d(e(c_i,b_{j,v}))\), by expanding the action on W. At a regular ramified place and the bad places both local classes are zero. At unramified good places the pairing extends to the flat model by descent and the cup has zero invariant because \(\operatorname{Br}(\mathbf Z_v)=0\). If the cyclotomic direction is included, the remaining place p has a Kummer subgroup of dimension two for \(T^2\), by the local index formula and \(E(\mathbf Q_p)[p]=0\). One of its generators comes from the 1-dimensional U in the first coordinate. This generator pairs to zero with any Kummer lift by isotropy of U and the displayed pairing. The cup pairing on \(H^1(W)\) is alternating since the coefficient pairing is symmetric and p is odd. It is consequently zero on this two-dimensional subgroup. The claimed local absence of p-torsion follows from the formal logarithm and the nonanomalous reduction of F30.

The key exact assertion is
\[
 \operatorname{im}(\operatorname{Sel}_{T^2}(A)\longrightarrow
 \operatorname{Sel}_{T}(A))=\ker H(\chi).
\]
For necessity replace the local lifts for the proposed linear combination by a global lift and apply reciprocity. For sufficiency the obstruction to *any* global cohomological lift lies in the everywhere locally trivial part of \(H^2(\mathbf Q,V)\). By Poitou–Tate this is dual to the locally trivial part of \(H^1(\mathbf Q,V)\), which is zero. Indeed a locally trivial class restricts to a homomorphism on the kernel of the action on V. It vanishes on this kernel by Chebotarev applied to the finite cocycle extension. Inflation from the image gives zero since its order is prime to p. Now choose any global lift \((b,c)\). The differences \(b-b_v\) are local V-cocycles, unramified almost everywhere. They can be adjusted into U at every place by a single global V-class exactly when their local pairings sum to zero against S. This is the middle exactness of Poitou–Tate for the self-dual Kummer conditions. Explicitly, in the restricted product of the local \(H^1(V)\) the global image and the product of U are each self-annihilating. Their sum is open and closed, so its annihilator is precisely their intersection. Global reciprocity on \(b\cup c_j-\chi\cup h^0_{ij}\) identifies this test with the negative of the chosen row combination of H. This proves sufficiency.

If H is nonsingular, no nonzero point class in \(A(\mathbf Q)/T\) can exist because every such class lifts. Finite generation and \(T^{p-1}=p\) times a unit imply rank zero. Kummer identifies the asserted image with \(T\Sha(A)[T^2]\), so the p-primary group is killed by T and has order \(p^s\). The CM converse and formula apply in this order. Conversely for a nonzero norm the valuation is at least \(s+\dim\ker H\), by counting \(\Sha(A)[T^2]\). Consequently
\[
 v_p(P)=s \quad\Longleftrightarrow\quad \det H(\chi)\ne0.
\]
This includes the possibility of a zero norm, by using the forward construction of complex nonvanishing from invertibility.

## Distribution from a finite extension

Write \(G=\operatorname{im}(G_\mathbf Q\to\operatorname{Aut}(V))\). The triples \((g,c,h)\) are a finite Galois representation with multiplication
\[
 (g,u,z)(g',u',z')=(gg',u+gu',z+\det(g)z'-B(u,gu')),\qquad
 B_{ij}(u,v)=(e(u_i,v_j)+e(u_j,v_i))/2.
\]
The center coordinate takes values in symmetric matrices over \(\mu_p\). Over \(M=\mathbf Q(V)\), the vector projection is all \(V^s\) by F32 Step 2. Its commutators give all central matrices, since \(-2B(u,v)\) spans them by using a symplectic pair in one or two positions.

Adjoin also \(R=\mathbf Q(\mu_p,\ell^{1/p}:\ell\mid pN)\) to this governing extension. Write \(\Gamma_p\) for the resulting Galois group over \(\mathbf Q\). The second derived group \(\Gamma_p''\) is a p-group since both G and \(\operatorname{Gal}(R/\mathbf Q)\) are metabelian. Moreover \(\Gamma_p''\) contains all pure central translations with trivial R action. Indeed in the kernel over M, commutators with the full group project onto \(V^s\), since the coinvariants of V vanish. Commuting any two of these elements of the first derived group gives every central translation by generation, and is trivial on R since R is metabelian.

For any regular q select a prime above q so its Frobenius triple is \((g,0,z)\). This is possible by conjugating by a vector since \(1-g\) is invertible. Then \(c_i\) vanish as local cocycles at q, so take their zero lifts. The local term in H is \(-\operatorname{inv}_q(\chi_q\cup h_{ij})\), with \(h_{ij}\) unramified of Frobenius value \(z_{ij}\). Normalize the character using the chosen reduction of a fixed primitive root \(\zeta_p\) by
\[
 \zeta_p^{\chi_q(u)}\equiv u^{(q-1)/p}\pmod q.
\]
Thus by local reciprocity this contribution is a fixed nonzero scalar times z, after using \(\zeta_p\) to identify \(\mu_p\) with \(\mathbf F_p\). Indeed an unramified Kummer class of value \(\zeta_p^t\) is represented by a unit u with that residue power. The reciprocity action of u on q-th roots of unity has exponent \(u^{-1}\) in the arithmetic Frobenius convention. The common sign is immaterial here. The old local terms at \(\ell\mid pN\) depend only on the restrictions of \(\chi_q\), unramified there and determined by Frobenius on \(\ell^{1/p}\) in R. Hence for fixed remaining coordinates H is a translate of a nonzero scalar multiple of z. Conjugating to kill the vector is independent of z and preserves such translations since \(\det g=1\). A further change of chosen prime merely rescales the character and H, preserving rank.

Consequently Chebotarev makes rank distributed as for a uniform symmetric matrix. The same holds on restricting to any nonempty admissible residual Frobenius set and radical restrictions stable under conjugation, in particular when p must be a p-th power modulo q. The latter family exists with q inert by taking q split in R and inert in \(\mathbf Q(i)\). Indeed the only quadratic subfield of R is the one in \(\mathbf Q(\mu_p)\), since \([R:\mathbf Q(\mu_p)]\) is odd. To count invertibility, split on the first diagonal entry. A nonzero entry leaves a uniform symmetric block of size \(s-1\) after elimination. When zero, a nonzero off-diagonal row permits a two-dimensional pivot leaving a uniform symmetric block of size \(s-2\). Thus
\[
 d_s=(1-1/p)d_{s-1}+p^{-1}(1-p^{1-s})d_{s-2},
 \quad d_0=1,\quad d_1=1-1/p,
\]
giving the product stated above.

## A support gcd from one simultaneous prime

For squarefree \(D>1\) with every \(p\mid D\) at least 103 take q inert, \(q\equiv1\pmod D\), and choose a surjective additive logarithm \(\lambda:(\mathbf Z/q)^\times\to\mathbf Z/D\). Let
\[
 J_D(q)=64\cdot7585^3\sum_{a\in(\mathbf Z/q)^\times}
 \lambda(a)^4\,\Re I(a/q)/\Omega \pmod D.
\]
The sum uses the opposite pairs before reduction as in F31 Step 2. At each p this is a unit times the fourth moment, by the lower vanishings and \(p>5\). In the compositum of all the governing fields with \(\mathbf Q(i)\) the second derived group surjects onto each \(\Gamma_p''\) and is a subgroup of their product. Since the orders are coprime in pairs it is the entire product. Inertness and the progression are fixed by these translations. Thus all the central shifts are independent under this conditioning, even though the entire extensions need not be disjoint. It follows that
\[
 \min_q\gcd(D,J_D(q))=\prod_{p\mid D,\ \Sha(E)[p]\ne0}p,
 \qquad
 \operatorname{dens}_{q\equiv1(D),\ q\equiv3(4)}
 \left(\text{attainment}\right)=
 \prod_{p\mid D,\ \Sha(E)[p]=0}(1-1/p)(1-1/p^3).
\]
The progression is nonempty by Dirichlet, and the events are invariant under changes of the logarithm. The density is relative. A single gcd of one certifies vanishing at all these p. A gcd greater than one at a single q need not equal the minimum.

## A common determinant across regular tame conductors and the first cyclotomic layer

Let \(H^{\rm pt}\) be the upper left four-by-four matrix, using only the four point cocycles and their pairwise primitives. Its definition does not require knowing any extra Selmer classes. For each regular q and additive direction \(\chi_q\), and for the first cyclotomic character \(\chi_*\) of conductor \(p^2\), there exists a *single* \(C_p\in\mathbf F_p\) satisfying
\[
 \frac{m_4(q)}{a_q-2}=C_p\det H^{\rm pt}(\chi_q),\qquad
 \frac{m_4(p^2)}{(a_p-1)^2}=C_p\det H^{\rm pt}(\chi_*),\qquad
 C_p=0\ \Longleftrightarrow\ \Sha(E)[p]\ne0.
\]
The normalization is the fourth binomial moment with the same full period as F31. Both sides scale by the fourth power under a change of character. This is an identity with the actual first-order arithmetic obstruction. No replacement by a chosen analytic p-adic height is being made.

On any finite list of allowed distinct conductor factors \(f_i=q_i\) or \(p^2\), write \(m=\prod_i f_i\), \(u_{q}=a_q-2\), \(u_{p^2}=(a_p-1)^2\) in \(\mathbf F_p^\times\). Nonvanishing of the latter uses F30's nonanomalous reduction. Consider the homogeneous quartic
\[
 F_m(x)=\frac{1}{4!\prod_i u_{f_i}}
 \sum_{a\bmod m}^{\times}
 \left(\sum_i x_i\chi_i(a)\right)^4\frac{\Re I(a/m)}{\Omega}.
\]
This is p-integral before reduction with the usual opposite-pair grouping. When every coordinate is nonzero, the valuation lower bound by s makes the moments of degree below four zero, so this is the normalized binomial moment. It is zero precisely when \(v_p(P)>4\). The zero primitive norm case follows by the degree-p cyclotomic relation. If a coordinate is zero, dropping it from the list leaves exactly the same normalized value. To see the latter, let the remaining modulus be n. Projection of the modular symbol to n on a tame omitted factor q replaces the coefficient \(I(a/n)\) by
\[
 a_q I(a/n)-I(qa/n)-I(q^{-1}a/n).
\]
This is the Hecke trace over all q lifts followed by subtraction of the nonunit lift. For omitted \(p^2\), performing two full traces and subtracting the p nonunit lifts gives
\[
 (a_p^2-p+1)I(a/n)-a_p I(pa/n)-a_p I(p^{-1}a/n).
\]
Both formulas follow from \(\sum_{j=0}^{l-1} I((r+j)/l)=a_lI(r)-I(lr)\) at a good prime l. The multiplications of a induce constant shifts of the character. At a nonzero residual direction all lower moments vanish, also after any previously removed factors by induction. Hence the multipliers on the fourth powers are exactly \(u_q\) and \(u_{p^2}\) modulo p. At the all-zero vector the quartic is zero directly.

If \(s>4\), take \(C_p=0\). Otherwise \(s=4\), and the proved criterion and linearity show that \(F_m\) vanishes exactly on the vectors whose matrix \(\sum x_iH(\chi_i)\) is singular. Select ten tame primes whose matrices form a basis of the symmetric four-by-four matrices, requiring p to be a p-th power at each q, so that we can add the cyclotomic direction. Such a basis exists by the central shifts and Chebotarev. Indeed for each target nonzero matrix its scalar orbit is realized with positive density, which suffices for independence.

Use these ten primes and enlarge by any one additional factor, either any other regular prime or the first cyclotomic one. Take linear coordinates \((B,y)\) in the domain with B the resulting arbitrary symmetric matrix and y the kernel coordinates. The quartic vanishes whenever \(B=\sum_{j=1}^3 t_j v_j v_j^t\). Substitution gives a polynomial of individual degrees at most 8 vanishing at every rational tuple, so it is identically zero by \(p>8\). Over the algebraic closure every singular symmetric matrix has this presentation by diagonalization. The singular locus is irreducible as the image of this affine parametrization and the determinant is squarefree since its gradient is nonzero at \(\operatorname{diag}(1,1,1,0)\) and the locus is irreducible. Hence the determinant divides the quartic, and equal degree forces a constant multiple. The constant is nonzero by evaluating at an invertible matrix. Restriction to the original ten primes fixes it independently of every enlargement. The axis restrictions give the two assertions. The same proof gives the mixed formula for any allowed list of regular factors by adjoining the ten fixed primes.

The result reduces to an exact support test at *any* regular q for which the point obstruction is invertible. Such q have relative density \((1-1/p)(1-1/p^3)\) among regular or inert progressions, even when extra Selmer classes exist, by the same central shifts on the upper block. For these q a zero fourth moment proves nonzero primary support. The proof supplies no claim that \(C_p\) is a fixed global rational number reduced modulo p. Its possible vanishing is precisely the unresolved issue.

## Source and scope checks

- Milne, [Arithmetic Duality Theorems](https://jmilne.org/math/Books/ADTnot.pdf), second edition I.4.10(a),(b), p. 57, is the finite-module duality used for W-lifting and V-adjustment. Take all places and identify the dual of V via Weil.
- Česnavičius, [Selmer groups as flat cohomology groups](https://arxiv.org/pdf/1301.4724), Proposition 2.5(d), supplies the good-reduction identification including at p. The sheared W-model comes by finite étale descent of the lattice description over the unramified splitting extension.
- Burungale–Tian, [A rank zero p-converse to a theorem of Gross–Zagier, Kolyvagin and Rubin](https://arxiv.org/pdf/2506.03465), Theorem 3.1, applies to CM newforms on \(\Gamma_1(N)\) of even weight. The input is zero rational Bloch–Kato Selmer, which follows here only after the lift obstruction has killed positive rank and primary corank.
- Burungale–Flach, [The conjecture of Birch and Swinnerton-Dyer for certain elliptic curves with complex multiplication](https://arxiv.org/pdf/2206.09874), Theorem 1.2 and Corollary 7. The arithmetic formula is applied to the auxiliary variety only, with the F32 CM and volume argument.
- A useful comparison for the unit calculation is Milne, [Class Field Theory](https://jmilne.org/math/CourseNotes/CFT.pdf), local reciprocity and global reciprocity for cyclotomic extensions. Equivalently, for \(u\in\mathbf Z_q^\times\), compute the action on \(\mu_q\) first for a positive integer prime to q representing its residue. Global reciprocity makes the unit action at q the inverse of the product of Frobenius actions at its factors. Inertia on \(\mu_q\) factors through the residue units by tameness, proving the formula for all u.

The results concern least valuations and support *within a fixed modulus*. There is no claimed uniform effective bound for the first prime q or the last prime p in the support. Taking D to infinity inside a fixed Chebotarev asymptotic is unjustified. This argument has not been formally verified in Lean or independently referee-checked.

## Two refinements

The flat-model input is dispensable. At p the dimension-two Kummer argument above also works when the local character is unramified. A nontrivial unramified character determines the unique unramified degree-p extension, so dependence on the character follows directly from the local lattice and generator argument. At unramified good places away from p the two lifts are unramified, hence their cup has zero invariant by cohomological dimension one.

In fact the determinant identity for mixed conductors need not require all tame characters to vanish on p. At p the compositum of the degree-p unramified and first cyclotomic extensions has surjective norm to the base. Take the unramified norm down to the cyclotomic extension, then the cyclotomic norm to the base. Good reduction over the intermediate field gives surjectivity of the former by Lang and formal trace. The latter is F30 Step 15. Norm transitivity gives surjectivity from every degree-p subextension. Thus every previous local argument holds except that the local character at p may lie in a two-dimensional space, so linearity in that character has not yet been justified.

This can be avoided entirely in the mixed formula. Use the same ten spanning anchors with trivial local character at p, still assuming \(s=4\). For fixed coefficients x of the *additional* primes and cyclotomic direction, and arbitrary anchor coordinates B, the obstruction matrix is \(B+H(x)\) because the anchor directions are zero at p. At all other places the previous linearity argument applies. The corresponding normalized quartic in B vanishes exactly on that translated determinant locus. Applying the same interpolation proof after translating B gives \(F(B,x)=C(x)\det(B+H(x))\). The homogeneous top part in B is independent of x, so \(C(x)=C_p\). Evaluation at \(B=0\) proves the mixed formula. In fact the cubic part in B is \(C_p\operatorname{tr}(\operatorname{adj}(B)H(x))\) and has coefficients linear in x. These functionals separate symmetric matrices, using rank-three B with prescribed kernel line and odd characteristic. Hence H is linear on this larger space when s=4. When \(s>4\) the vanishing of every quartic follows already from the norm lower bound. This extension takes no position on the linearity of the full higher-dimensional obstruction for arbitrary mixed characters when \(s>4\).
