# F39. Independent review of the two field arguments

The main finite pairing bound and the conductor-31 comparisons survive review on the stated background inputs. I give a one-sided improvement to the adjacent-level estimate and an equivariant refinement identifying the precise quadratic factor at 27329. Neither calculation evaluates the absolute coefficient of the base curve.

## 1. Regular fields and the two directions of the pairing

Use the notation of tame39, with \(S_k\) upstairs and \(V_k\) downstairs. The hypothesis on ramification is sufficient for \(V_k=S_k^G\), also for a noncyclic p-group. In fact \(E(K)[p]=0\) by the fixed-vector argument. This kills both outer obstructions in global inflation-restriction for \(E[p^k]\), and removes the point-torsion correction in the passage from the finite Selmer group to \(Y_K[p^k]\). Locally the required vanishing is \(H^1(D_w,E(K_w))=0\) for the decomposition group. Here are details of the descent.

* At regular ramification the residue p-extension cannot create p-torsion, again by the fixed-vector argument. The formal group is uniquely p-divisible since the residue characteristic differs from p. Thus multiplication by \(\#D_w\) is invertible on the local group, yet kills its positive cohomology.
* At an unramified good prime the residue \(H^1\) for the cyclic extension vanishes by inflation into the zero group of Lang's theorem. For the formal filtration each successive quotient is the additive residue field with its natural Galois action, using a base uniformizer. Kill a given cocycle successively by subtracting coboundaries. The corrections converge in the formal group and give one coboundary. This works also above p.
* At the four bad primes the reduction remains additive in unramified extensions, with geometric component order at most four. The connected reduction and formal kernel have residue-primary order or pro-order. Multiplication by p is therefore invertible. Real places split since p is odd.

Now apply local inflation-restriction to the images of the descended classes in \(H^1(\mathbf Q_v,E)\). This proves control. As a consequence, \(\ell(S_h^G)-4h=x_h\) is already an exact benchmark when the whole action on \(S_h\) is available. The value of the new inequalities is to separate what can be read from norms and liftable classes.

For \(a,b\ge1\), the finite pairing from
\[
 0\longrightarrow E[p^b]\longrightarrow E[p^{a+b}]
 \xrightarrow{p^b} E[p^a]\longrightarrow0
\]
pairs the level a group on the left with the level b group on the right. Over either field its left kernel is \(p^b S_{a+b}\) and its right kernel \(p^a S_{a+b}\), replacing S by V downstairs. This follows from [Morgan–Smith, Theorem 1.3 and the example following Theorem 1.4](https://arxiv.org/pdf/2103.08530#page=5). Under the Weil pairing, dualizing the inclusion on the left gives multiplication by \(p^a\), since \(e_{p^{a+b}}(P,Q)=e_{p^b}(P,[p^a]Q)\) for \(P\in E[p^b]\). Kummer conditions are self-dual. Restriction preserves them at the middle level, so [Morgan–Smith, Field change, Corollary 4.9(2)](https://arxiv.org/pdf/2206.13403#page=14) gives the identity
\[
 \langle\operatorname{res}x,y\rangle_K
 =\langle x,\operatorname{cor}y\rangle_{\mathbf Q}.
\]
There is no extension-degree multiplier in this formula. It occurs if both arguments are restrictions.

Identifying \(M_b=NS_b\) with the image of corestriction, this shows that \((p^b S_{a+b})^G\) is exactly its left annihilator. The pairing modulo the two indicated kernels is perfect by finiteness. Restricting the dual of the right quotient to its subgroup represented by \(M_b\) is surjective by divisibility of \(\mathbf Q/\mathbf Z\). Thus
\[
 4a+x_a=\ell((p^b S_{a+b})^G)+\ell M_b
       -\ell(M_b\cap p^a V_{a+b}).
\]
This checks both the diagonal and unequal-level uses. For \(a=b=h\), \(P\subset C\) follows by lifting rational point classes \(h+\log_p|G|\) steps and taking the norm on invariants. Any \(p^h y\in C\) has \(p^{2h}y=0\), giving \(C\subset B_0\). Subtracting the right intersection lengths as in tame39 then proves its (1), with the two error quotients lying in \(Z/B_0\) and \(B_0/P\). The cyclic and product versions follow as stated, provided the factors replaced by one are genuinely excluded primes.

Two wording and sign checks are useful.

* Retain the condition \(\mu<6\) in the sentence about \(\dim M_1-\dim(M_1\cap P)\le\dim((\sigma-1)B)\) in §3. That inequality by itself only gives \(s\le\mu\). For instance the abstract module \((\mathbf Q_p/\mathbf Z_p)^4\oplus((\mathbf Z/p^2)[C_p])^2\), with the first summand trivial, has \(s=6,\ \mu=4+2p,\ \dim M_1=2,\ \dim((\sigma-1)B)=2(p-1)\). The finite summands admit the invariant perfect alternating pairing obtained by summing the standard pairings over the p coordinates.
* In the adjacent-level Lean target, if i is the true intersection length **above the common intersection with \(P_1\)** and c the surrogate length above the same subgroup, then \(b_h+c=x_h+i\). The displayed relation in tame39 §6 uses the opposite naming. The original symmetric inequality is unchanged under that swap.

## 2. Stronger adjacent-level estimate

Let \(a_0=\log_p|G|\ge1\) and \(h\ge a_0\). Put \(x_0=0\). With the same two consecutive levels set
\[
 C_h'=(p^{h-a_0} M_{h+1})[p],\qquad
 b_h=\ell((p S_{h+1})^G)+\ell M_1-\ell(M_1\cap C_h')-4h.
\]
Then
\[
 \boxed{x_{h-a_0}\le x_{h+1}-(x_{h+1-a_0}-x_{h-a_0})
           \le b_h\le x_h.}
\]
In fact \(p^{a_0}V_{h+1}\subset M_{h+1}\), so
\[
    p^h V_{h+1}\subset C_h'\subset p^{h-a_0} V_{h+1-a_0}.
\]
The last inclusion uses the order test in the definition of \(C_h'\). The length of \(p^t V_{t+1}\) is \(4+x_{t+1}-x_t\). The difference \(x_h-b_h\) is the extra intersection length from enlarging the true kernel to \(C_h'\), at most the difference of the two outer lengths. The first inequality uses monotonicity of \(x_t\).

For a line this gives \(x_{h-1}\le b_h\le x_h\), improving (6). Even for varying lines the increasing sequence \(\max_{1\le h\le H}b_h\) is squeezed between \(x_{H-1}\) and \(x_H\). A single \(b_h=0\) for \(h\ge2\) is equivalent to vanishing of the base p-primary part. If the part is finite the estimator is exact as soon as \(p^{h-1}\) kills it. The proof uses neither parity nor finiteness upstairs. A Lean check only needs \(b+c=x+i\) and \(0\le c-i\le (x_{h+1-a_0}-x_{h-a_0})-(x_{h+1}-x_h)\), interpreted in integers.


## 3. Trace kernel and conductor 31

The cyclic representation argument in local39 applies to odd composite degree. On the permutation lattice \(\sigma-1\) has kernel the diagonal and image the full augmentation ideal. Its nonzero Smith entries are all one. The same statement therefore holds for the morphism on powers of \(E\), proving the asserted self-duality of the connected kernel as a variety. The rational decomposition of the kernel into exact-order factors does require isogeny in general. For \(A(d)\) the centralizer over \(K=\mathbf Q(i)\) is the full ring \(\mathbf Z[i,\zeta_d]\) by the free rank-one lattice argument and disjointness. No endomorphism restriction over \(\overline{\mathbf Q}\) is needed.

The product of nontrivial character values is nonzero in every row. Hence the order-zero inputs of [Burungale–Flach, Theorem 1.2 and Corollary 7](https://arxiv.org/pdf/2206.09874#page=7) apply to the exact-order factors, after base change to K and use of the quadratic self-twist. They give the rank-zero formula for the full kernel by isogeny invariance. The torsion argument, equality of point groups, and \(A^\vee(\mathbf Q)=0\) hold as stated. In the application of [Milne, Arithmetic Duality Theorems I.6.26(b),(c)](https://jmilne.org/math/Books/ADTnot.pdf#page=100), take all places. The auxiliary finiteness and vanishing of the dual point group give the required surjectivity in degree one. The degree-two obstruction vanishes by the real comparison, since the class is locally trivial. This uses no finiteness of the base \(\Sha\).

With the notation of local39 the counting and volume equations are
\[
 |J_F|=|\Sha(A)|\prod_v I_v/m^4,\qquad
 \tau(A)=\tau(C)\prod_v I_v/\tau(E).
\]
Thus the indices cancel exactly. The precise citation for equality of Tamagawa measures under restriction of scalars is [Milne, On the arithmetic of abelian varieties, **Proposition 2(b)**, p. 180](https://jmilne.org/math/articles/1972a.pdf#page=4), correcting “Lemma 2”. The discriminant occurs in the denominator. Equivalently the integral Lie lattice of the restriction is \(\mathcal O_F\) in a minimal tangent coordinate, and the real embedding matrix of an integral basis has absolute determinant \(\sqrt{d_F}\). The volume with the associated integral rational top form therefore has the factor \(1/\sqrt{d_F}\). At 31 the smooth connected reduction and pro-31 kernel both admit unique division by 15 since the residue point count is 32. At unramified places, Lang on a connected group gives vanishing of the cyclic residue \(H^1\), hence surjectivity of the norm by the equality of orders of cyclic Tate cohomology in degrees zero and one for a finite module. Formal quotients use the surjective finite-field trace. At the bad primes the odd norm hits the order-two component. Thus all the local indices really are one at conductor 31.

The integral row and column argument for the primitive kernel is valid. A small identification detail is that an action by \(\zeta_3\zeta_5\) is an action by a primitive fifteenth root, which may be identified with the chosen \(\zeta_{15}\) via a cyclotomic automorphism. For statements about a **fixed** generator, identify the ring by sending \(\zeta_{15}\) to the endomorphism induced by that generator. The two partial trace maps on boundary subgroups are precisely reduction modulo 3 and 5. The endomorphism \((3-N_3)(5-N_5)\) annihilates both partial traces and acts as multiplication by 15 on the 27329-primary part. This proves the primitive-group assertion without passing through a nonintegral splitting at 3 or 5.

I reran the integer certificate with Python assertions enabled and checked output against the supplied log, with no difference. Independently, the reflected Fricke matrix times \(W_N^{-1}\) equals
\(\left(\begin{smallmatrix}(1+aNb)/q&a\\Nb&q\end{smallmatrix}\right)\),
which checks the determinant, subgroup and sign. The paired denominator argument of F31 Step 2 is unaffected by composite degree because its only character-class requirements are equal cardinality and stability under negation. The stated estimates for the grid are ample. In particular \(4q(2\cdot7000q)e^{-80}(6\cdot10^{13})<3.1\cdot10^{-13}\) even at 71. The numerical verification retains the inherited Gaussian coefficient and exact period inputs.

## 4. Equivariant refinement at a good coefficient prime

The following determines the Frobenius orbit left open in local39. It uses the **equivariant** formula of Burungale–Flach, including its period ideal. A nonequivariant order alone would not distinguish these orbits.

Keep the marked E. Let q be a good odd prime and \(m>1\) an odd divisor of \(q-1\) with \(P_m\ne0\) in local39. Write \(F_e\) for the degree e subfield, \(e\mid m\). Choose g primitive modulo q and fix \(\sigma=\operatorname{Frob}_g\) in the sense of the automorphism \(\zeta_q\mapsto\zeta_q^g\), restricted to these fields. Use this g in defining \(b_j\), and put \(P(X)=\sum_{j=0}^{m-1} b_j X^j\). For \(1<d\mid m\) let \(D_d=A(d)\) and \(R_d=\mathbf Z_\ell[\zeta_d]\) with \(\zeta_d\) acting by \(\sigma\). Assume \(\ell\nmid 2Dqm\), \(D=7585\). Then
\[
 \boxed{\quad
 \operatorname{Fitt}_{R_d,0}\big(\Sha(D_d/\mathbf Q)[\ell^\infty]\big)
                   =\big(P(\zeta_d)\big)R_d .
 \quad}                                                        \tag{A}
\]
The ring is a product of unramified discrete valuation rings. Equivalently, each local length equals the valuation of the indicated character value. These modules are exactly the primitive components of the relative group \(J_{F_m}[\ell^\infty]\). Changing from the permutation convention to its inverse leaves the ideal unchanged, as seen below.

**Scalar totals.** For every \(e\mid m\), the auxiliary norm indices are supported on e since the trace of a diagonal is multiplication by e. Global boundary quotients have the same support property. Hence the \(\ell\)-primary pieces of \(\Sha(A_e/\mathbf Q)\) and \(J_{F_e}\) are isomorphic equivariantly by the boundary sequence. Over \(\mathbf Z[1/e]\) the augmentation lattice splits into all cyclotomic lattices for \(1<d\mid e\), by the idempotents of the cyclic group or polynomial CRT. Clearing powers of e in mutually inverse maps gives isogenies whose composites are scalar powers of e. These induce isomorphisms on the direct sums of \(\ell\)-primary groups. The character projection from modulus m to e preserves all evaluations of order dividing e except the trivial one. By the relative order formula, since the component corrections are powers of two,
\[
 \sum_{1<d\mid e} v_\ell|\Sha(D_d/\mathbf Q)|
   =\sum_{1<d\mid e} v_\ell
                 N_{\mathbf Q(\zeta_d)/\mathbf Q}P(\zeta_d).
\]
Subtracting the proper-divisor identities yields equality termwise. This determines the sum of the local lengths weighted by residue degrees for each d.

**One-sided local comparison.** Fix d and put \(H=\mathbf Q(i,\zeta_d)\), \(\mathcal R=\mathbf Z_\ell[i,\zeta_d]\). Over \(K=\mathbf Q(i)\) take the CM action identifying \(\zeta_d\) with \(\sigma\). Since \(\ell\) is odd, restriction identifies the rational \(\ell\)-primary subgroup with the plus part over K. Indeed restriction followed by corestriction is 2, and the reverse composite is \(1+\mathrm{conj}\). Multiplication by \([i]\) interchanges plus and minus and commutes with \(\sigma\). Thus
\[
 \Sha(D_d/K)[\ell^\infty]\simeq
 \mathcal R\otimes_{R_d}\Sha(D_d/\mathbf Q)[\ell^\infty].
\]
Each length above a prime of \(R_d\) is the original length, since the extension is unramified. Neither \(D_d(K)\) nor its dual has \(\ell\)-torsion. Both split into powers of E over \(KF_d\). By good reduction and total ramification at a place of K above q, the prime-to-q torsion of \(E(KF_d)\) lies in \(E(K)\). The two conjugation eigenspaces of \(E(K)[\ell]\) are interchanged by \([i]\), and the rational one is zero.

For the period factor use [Burungale–Flach, Definition 1 and (21)–(23)](https://arxiv.org/pdf/2206.09874#page=17). Choose a rational generator \(\eta\) of their differential line over H which generates the integral lattice at all primes over \(\ell\). Choose a Betti generator \(\beta\) in the same way. Such choices are possible by localization at finitely many primes of a Dedekind ring. Each line has rank one over H since the base K is imaginary quadratic and \([H:\mathbf Q]=2\dim D_d\). The inverse different of K causes no change at \(\ell\). Define \(\Omega_A\) by \(\operatorname{per}(\eta)=\Omega_A\beta\), so that the fractional ideal \(\mathfrak a(\Omega_A)\) is a unit at all these primes.

We only need the following integrality, with \(\Omega\) the full real period of E. For every complex component \(\tau:H\hookrightarrow\mathbf C\), the ratio \((\Omega_A)_\tau/\Omega\) is algebraic and integral above \(\ell\). To see this, split \(D_d\) over \(KF_d\) as a power of E using the integral twist lattice. At primes above \(\ell\) the extension is unramified, and the split isomorphism identifies Néron differential lattices by unramified base change. Thus \(\eta\) becomes a sum of the standard elliptic differentials with coefficients integral above \(\ell\). The period lattice of E is stable under i and conjugation. Its real generator is \(\Omega/2\) since \(E(\mathbf R)\) has two components. For every period z both \(z+\bar z\) and \((z-\bar z)/i\) are real periods. Consequently every period divided by \(\Omega\) lies in \(\tfrac14\mathbf Z[i]\). Taking the real trace in the period comparison preserves integrality above \(\ell\). It follows that \(\operatorname{per}(\eta)/\Omega\) in an integral Betti basis has algebraic coordinates integral above \(\ell\). Passing to the generator \(\beta\) and projecting onto an embedding preserves this property because \(\beta\) generates over the localized integer ring. This proves the asserted integrality. No choice making all the ratios units is required.

At an embedding \(\tau\), let \(\chi(g)=\tau(\zeta_d)\). The corresponding CM Hecke component \(L(\bar\varphi_\tau,s)\) in Theorem 1.2 is \(L(E,\chi^{\pm1},s)\), where inversion accounts for dual and permutation conventions. For clarity, over \(G_K\) the Tate module is the tensor of the two CM lines of E with the cyclotomic twist lattice. Selecting \(\tau\) selects one CM line and the factor that sends an element restricting to \(\sigma^j\) to \(\tau(\zeta_d)^{\pm j}\). The two CM lines are conjugate by the nontrivial element over \(\mathbf Q\). Inducing either to \(G_{\mathbf Q}\) recovers the elliptic representation, and the twist character already extends to \(G_{\mathbf Q}\). This gives the stated component equality by the usual CM character description and Artin induction, including ramified Euler factors. Equivalently one can compare the unramified Frobenius eigenvalues and use uniqueness of the Hecke character. This identification uses the actual generator g for both actions.

By the character-sum formula in local39 §2, the quotient of this value at 1 by \(\Omega\) equals \(P(\tau(\zeta_d)^{\mp1})\) divided by the corresponding Gauss sum. The Gauss sum is an algebraic unit above \(\ell\) since its conjugate product is q. Moreover the reflected Fricke formula gives \(B_j=B_{c-j}\) with \(c=-\lambda(N)\), so
\[
 P(X)=X^c P(X^{-1})\pmod{X^m-1}.
\]
Thus for any prime \(\mathfrak L\) of H above \(\ell\) the two possible evaluations have equal valuation. Applying Theorem 1.2 at that prime gives
\[
 \operatorname{length}_{\mathcal R_{\mathfrak L}}
                \Sha(D_d/K)[\ell^\infty]_{\mathfrak L}
 \le v_{\mathfrak L}\big(L(\bar\varphi,1)/\Omega_A\big)
 \le v_{\mathfrak L} P(\zeta_d).
\]
Indeed the component ideals on the arithmetic side have nonnegative valuations and both torsion denominators are units. The second inequality uses precisely the integrality proved above. To read that comparison one can fix a complex embedding, then extend the valuation on the embedded H to the algebraic numbers containing the Gauss sum and the period ratio. Descend the inequality to \(R_d\) by the equality of lengths. The already proved scalar totals force equality at every prime, proving (A).

**Conductor 31.** Put \(m=d=15,\ g=3,\ \ell=27329\). Direct polynomial arithmetic over \(\mathbf F_\ell\) gives
\[
 \Phi_{15}(X)=\prod_{t\in\{-8007,1787,2093,4126\}}(X^2+tX+1).
\]
In that order the remainders of the polynomial from the displayed vector in local39 modulo the four quadratic factors are
\[
              -11946X,\qquad 1157X,\qquad 10842X,\qquad 0.
\]
All quadratics are irreducible because \(\ell\equiv-1\bmod15\). Also \(\operatorname{Res}(\Phi_{15},P)=746874241=\ell^2\). Thus exactly one prime has positive length, which is one. Via (A) and the primitive inclusion this gives the sharpened conclusion
\[
 \boxed{\quad J\simeq \mathbf F_{27329}[X]/(X^2+4126X+1),
 \qquad \sigma_3\ \text{acts by }X.\quad}
\]
The reciprocal quadratic removes any inversion convention. In particular \(\sigma_3+\sigma_3^{-1}\) acts as \(-4126\), a normalization test available independently of the choice of eigenvector. The four remainders and product are small, direct formalization targets. The arithmetic input is the stated equivariant theorem, not just the integer norm. This argument does not address the possible base 27329-primary summand or require base finiteness.

