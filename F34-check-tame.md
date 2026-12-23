# Independent check of the tame comparison

## Verdict

I find no error in (A)–(E) under the stated restrictions, relative to F33 Steps 26–29 and the inherited arithmetic inputs. The fourth power removes the sign in the Weil convention exactly. The real computation recovers the ordinary fourth derivative with factor \(1/(96\Omega)\), regardless of lower vanishing. It gives no inequality between the discrete support gcd and the real limit.

Three refinements below are separate from the validity of the original proof. The first fixes the pairing constant, the second removes auxiliary splitting conditions, and the third sharpens the real error. The flat argument in §3 independently gives the extension in oldplaces.md. No such flat calculation is needed for the original result.

## 1. Cochains, normalization and signs

For the disjoint-divisor convention \(e_p(t,s)=f_t(D_s)/f_s(D_t)\) with \(\operatorname{div}(f_i)=pD_i\), take
\[
 D_t=(O)-(-t),\quad D_s=(S)-(S-s),\quad
 f_t(W)=\Lambda_t(W),\quad f_s(W)=\Lambda_s(W-S)
\]
for generic \(S\). These represent \(t,s\) in \(\operatorname{Pic}^0\). Put \(W=S-s\) and apply the inversion identity for \(\Lambda_s\). Then
\[
 e_p(t,s)=
 \frac{\Lambda_t(S)}{\Lambda_t(S-s)}
 \frac{\Lambda_s(-t-S)}{\Lambda_s(-S)}
 =\frac{\Lambda_t(W+s)\Lambda_s(W)}
 {\Lambda_t(W)\Lambda_s(W+t)}
 =\frac{C(s,t)}{C(t,s)}=e'(t,s)^{-1}.
\]
This identifies the pairing exactly and bypasses the eigenvector argument. If using the latter, the operators with division by \(\Lambda_t\) have multiplier \(C^{-1}\), so their own commutator is \(e'^{-1}\). The nondegeneracy argument is unaffected. In either Weil convention **the same \(C_p\)** of F33 works, since inverting the form negates the matrix and its size is four. See [Sutherland, 18.783 Lecture 23, pp. 16–19](https://ocw.mit.edu/courses/18-783-elliptic-curves-fall-2025/mit18_783_f25_lec_s_23.pdf) for the divisor convention.

At the midpoint \(-t/2\) the quotient of the two simple zeros is \(-1\) by oddness of the derivative in the invariant parameter. The chosen divisor and value give both \(\Lambda_t\) identities. Direct multiplication gives
\[
 \frac{b(g)\,g b(g')}{b(gg')}=
 \frac{\Lambda_{c_{gg'}}(Y)}{\Lambda_{c_g}(Y)\Lambda_{gc_{g'}}(Y+c_g)}
 = C(c_g,gc_{g'})^{-1}.
\]
Hence \(dh^0=c\cup_{e'} c\) for \(h^0=-2b\), or use \(+2b\) for \(e_p\). For a lift with first coordinate \(l\), \(dl=-\chi\cup c\). Changing \(c\) by \(du\) in the first input adds \(\chi\cup u\) to \(l\) and \(u\cup c_j\) to the primitive. The change in the obstruction is zero. In the second input subtract \(c\cup u\) from the primitive, and the change is \(-d(l\cup u)\). These facts justify evaluation on different representatives and subsequent polarization.

At \(q\) the formal choice makes \(c=0\), so \(b\) is the Kummer class of \(\Psi_p(Y)/d\). The factor \(p\) in the leading term cancels the factor in \(z(X)/z(Y)\), and \(1-p^2\equiv 1\bmod p\). Thus \(2[b]=-[a]\) in the local multiplicative quotient. With the \(e'\) convention the diagonal obstruction is \(2\operatorname{inv}_q(\chi\cup b)\). Arithmetic reciprocity on units acts on \(\mu_q\) by inverse powers, yielding \(+\lambda_p(a)\) with the cup invariant normalized by evaluation on the reciprocity image. The opposite cup or reciprocity convention negates the result uniformly. Division by \(n^2\) is legitimate since \(n\equiv2\bmod p\). The half-polarization in F33 is exactly right, so no factor \(16\) survives. At the other good places away from \(p\) the listed valuations of \(\Psi_p(Y)/d\) follow from the étale division map and simple zeros. Unramifiedness of the cochain follows by adjoining the unramified root and using the coboundary rule.

## 2. Selection, and removal of the four bad-prime splittings

The degree estimate in the original proof is valid. The radical dimensions are at most five, the residual order at most \(2p^2\), the four vectors contribute eight and the symmetric coordinates ten. The odd-degree assertion for the radicals holds over \(\mathbf Q(\mu_D)\). Any quadratic subfield of their compositum lies in this cyclotomic field, so inertia at 2 excludes \(\mathbf Q(i)\). The available translations lie in the second derived group and vary independently on the different prime factors by coprimality of the projected orders. The local bound on the different follows from the leading derivative term of an Eisenstein polynomial after taking out the unramified part. [Kadiri–Wong, Theorem 1](https://www-math.nsysu.edu.tw/~pjwong/stuff/leastprimeALL.pdf) does give 310 for every nontrivial Galois field over the rationals. These calculations only bound the auxiliary q.

In fact, first keep only \(\lambda_p(p)=0\) and drop the four other restrictions. At every \(\ell\mid N\), \(X=nP\) belongs to \(E_0(\mathbf Q_\ell)\) by F18 since n is even. Multiplication by p is an automorphism there, by the formal filtration and additive reduction. Take the rational local p-th part \(Y\in E_0\). Thus \(c=0\) and \(b\) is a Kummer class. If X is formal, the same valuation as in the tame note is a multiple of p. This always applies at 2 since F18 Step 4 gives even denominator. At odd bad primes outside the formal group, \(x(Y)\) is a unit and
\[
 \Psi_p(Y)\equiv p\,x(Y)^{(p^2-1)/2}\pmod\ell.
\]
Indeed lower coefficients of the odd division polynomial are divisible by 7585 by weighted homogeneity for this model. The quotient by d is then a unit as well. Thus b is unramified, as is \(\chi\), so the local cup has zero invariant. The global \(Y\) used to compute any single local term can be reselected via the representative calculation in §1. In particular, on changing \(Y\) by \(t\), take \(U'=U\Lambda_t(Y)\). Then
\[
 \frac{b'(g)}{b(g)}=
 \frac{\Lambda_{g t}(Y+c_g)\Lambda_{c_g}(Y)}
 {\Lambda_t(Y)\Lambda_{c_g+g t-t}(Y+t)}
 =\frac{C(c_g,g t)}{C(t,c_g+g t-t)} .
\]
In additive notation with \(e'=2C\) this says \((h^0)'-h^0=t\cup c-c\cup t+t\cup dt\), precisely the successive representative adjustment (second, then first). It proves that replacing Y locally leaves the individual invariant unchanged, without inserting a global reciprocal correction.

For the finite-field test, compute \(P'=2P\) once over the rationals and evaluate the homogenized multiplication numerator for \(n/2\) on \(P'\). No common factor occurs even at bad primes. At a formal point this follows from monicity and the vanishing of the homogenized denominator at infinity. At the odd bad primes with unit abscissa, the monic numerator reduces to \(x^{(n/2)^2}\) by the same weighted homogeneity. This avoids any correction for omitted bad-prime restrictions. The original proof at good primes via degree, including inseparable degree, is valid.

Keeping only the splitting at p lowers the radical contribution to \(p\) and allows \(D^{22}\) instead of \(D^{26}\) in (A). The compositum bound is \(2\prod_{p\mid D}2p^{21}\le D^{22}\).

## 3. Further proposal removing the splitting at p

Here \(\chi\) is tame at q and unramified at p. Work over \(R=\mathbf Z_p\) with the good elliptic scheme \(\mathcal E\), \(G=\mathcal E[p]\), the line bundle \(L=\mathcal O(p(O))\) and its section \(\sigma\) of divisor \(p(O)\). The section \(V_0=\Psi_p\sigma^{\otimes p}\) of \(L^{\otimes p}\) has divisor \([p]^*(O)\) integrally. The generic identity is standard. No vertical term occurs because \(\Psi_p\) is integral and its reduction is nonzero. Indeed \(x([p])\Psi_p^2=\phi_p\) in the function field, \(x([p])\) is regular at the generic point of the special fiber by surjectivity of multiplication, and \(\phi_p\) is monic. Over the finite flat torsor \(T=[p]^{-1}X\), \(V_0/d\) trivializes \(L^{\otimes p}\), since the pullback of \((O)\) along X has ideal \((d)\) in R. Here d is the reduced abscissa denominator square root.

For \(t\in G\), let \(\tau_t\) be translation by t. There is an integral isomorphism \(\Phi_t:L\to\tau_t^*L\) with p-th tensor power given by \(\tau_t^*V_0/V_0\) and with the same inversion rule as \(\Lambda_t\). Indeed \(\tau_t^*L\otimes L^{-1}\) has relative degree-zero class \(-pt=0\) in the relative Picard scheme. Thus it is trivial fppf locally on the t-base. The required p-th power is an isomorphism since the two divisors coincide. The ratio to the p-th power of any initial isomorphism is a base unit, since functions on a proper elliptic scheme are base functions. Take its p-th root fppf locally. Identify \([-1]^*L=L\) by the canonical divisor isomorphism preserving \(\sigma\). Then the product of the two isomorphisms at \(W,-W-t\) is a base element of \(\mu_p\) by evenness of \(V_0\). Adjust by its unique inverse square root in \(\mu_p\). This yields uniqueness and descent. Over the generic fiber, writing the map in the rational frame \(\sigma\) gives precisely multiplication by \(\Lambda_t(W)\). The multiplier in the composition law therefore agrees with the above C, or equivalently the inverse half Weil pairing, by flatness of \(G\times G\) and equality on the generic fiber. For the relative Picard identification see [Weinstein, AWS notes, p. 3](https://math.bu.edu/people/jsweinst/AWS/AWSLectureNotes.pdf), referring to Katz–Mazur 2.1.2.

Choose a faithfully flat cover carrying a point \(Y\in T\) and a root \(\mathcal U^p=V_0(Y)/d\) in \(L_Y\). On its intersections set
\[
 c_{12}=Y_2-Y_1,\qquad b_{12}=\mathcal U_2/\Phi_{c_{12}}(\mathcal U_1)\in\mu_p .
\]
The composition identity gives \(d(-2b)=c\cup_{e'}c\) in flat Čech cochains. On the generic fiber these are the prescribed cochains by the chosen rational frame. A common refinement can also trivialize the unramified character torsor and the local Kummer lift torsor for the sheared \(W=A[T^2]\) of F33. Indeed the latter is finite flat by unramified descent, and the local Kummer lift extends integrally by good reduction, as in [Česnavičius, Proposition 2.5(d)](https://arxiv.org/pdf/1301.4724). Its projection is the torsor \(T\) since a generic isomorphism of finite flat G-torsors extends over the normal DVR by finiteness of the isomorphism torsor. Use the projection as the choice of Y. On this refinement the first coordinate \(l\) of the lift satisfies \(dl=-\chi\cup c\) by the shear descent rule. Thus
\[
 l\cup c-\chi\cup(-2b)
\]
represents a class in \(H^2_{\rm fppf}(R,\mu_p)=0\) by flat Kummer and \(\operatorname{Pic}(R)=\operatorname{Br}(R)=0\). Its generic restriction has zero invariant. The explicit change-of-Y identity in §2 permits the local choice of Y here too. This argument uses unramifiedness of \(\chi_p\) and does not cover the cyclotomic character of conductor \(p^2\).

If adopted, only inertness, the progression and (B) remain. No radical extensions are needed. The bound \(2\prod_{p\mid D}2p^{20}\le D^{21}\) allows \(D^{21}\) in (A). Use the fixed doubled points \(X_i=2P_i\) here, independent of q. For sums choose \(Y_{ij}=Y_i+Y_j\) and take half the differences of their primitives with the two diagonal primitives. The differential is the required symmetrized cup, and the individually vanishing old terms vanish upon polarization. The F33 conjugation at q kills the four cocycles, so the matrix for these doubled classes is a nonzero scalar times the symmetric Frobenius coordinate. Its determinant is a unit multiple of the original one. Thus the four-cocycle extension suffices, and the central translations in its second derived group vary the matrix without any larger field. For the weaker conclusion in §2 the same reasoning applies, keeping only the radical of p.

I compared this argument with oldplaces.md after deriving it. Its concrete construction also works. In that notation the relations \(A^2=B^p\), \(\Lambda_t=f B^{(p-1)/2}/A\) give both normalizations, including over the special fiber. The integral overlap expression is the line-bundle computation in a local frame where \(\sigma(Y)=r(Y)^p\). The argument at q works with \(n=\#E(\mathbf F_q)\) for every regular q, since n is even and prime to p. The statement of the real two-tensor limit as written still uses inert q to normalize \(a_q-2=-2\).

## 4. Discrete evaluation and the real error

In the finite evaluation \(w_j=1\bmod D\) because \((q-1)M\equiv1\bmod D\) and the denominator can be written as \(((q-1)M)^4+((q-1)j)^4\). The row sum of the rounded cosines is \(-1\). After the change \(t=aj\), all terms except \(\lambda_p(a)^4\) vanish by the lower moments. Binomial conversion and \(q\equiv1\bmod p\) give \(-24m_4/(48q)=-m_4/2\), exactly the factor for \(a_q=0\). Opposite residue pairs make the gcd integrand integral with \(64\cdot7585^3\).

In the real evaluation the missing residue zero in the first Fourier average costs \(O(q^{-1}y^{-1/2-\epsilon})\). The aliases cost \(O_\epsilon(q^{-1/4+\epsilon})\) at \(y=q^{-3/2}\). The dual Kloosterman sum costs \(O_{E,\epsilon}(q^{-1/2}(y')^{-1/2-\epsilon})\) at \(y'=(N\sqrt q)^{-1}\), hence the same order. Orthogonality gives \(1/2\), accounting for the real \(1/96\). For the damped infinite sum the residues at \(0,-4\) are as stated, including the minus sign at \(-4\). The fourth derivative does not require a rank assumption. For fixed integer \(h\ge 4\), one may replace the exponent 4 **only in the damping** by h and use
\[
 M=\lceil q^{1/(4(h+1))}\rceil+(q-1)^{-1}.
\]
Shift across \(0,-h\) to \(-h-1\) using \((\pi/h)\csc(\pi s/h)\). The two errors are \(O_{E,h,\epsilon}(q^{-1/4+\epsilon} M+M^{-h})\), giving exponent \(h/(4(h+1))\), arbitrarily close to \(1/4\). All finite congruences persist. This refinement changes neither the rank premise nor the gap between discrete support and the real scalar.

## 5. Extension of both evaluations to all regular auxiliary primes

One can even drop inertness in (C) if \(q\equiv1\bmod D\) is good and regular for every \(p\mid D\), and passes (B) with \(n=\#E(\mathbf F_q)\). Use the result of oldplaces.md and replace \(\mathcal U_q\) by
\[
 \mathcal U'_q=\left(1-\frac{a_q}{q(a_q-2)}\right)\mathcal U_q .
\]
Regularity gives \(a_q-2\in(\mathbf Z/D)^\times\). Since q is 1 modulo D, the parenthesis is \(-2q/(a_q-2)\) modulo D and converts \(-m_4/(2q)\) to \(m_4/(a_q-2)\). Over the reals its difference from 1 is at most \(3/q\) since \(a_q\ne2\) is an integer. The original cosine estimates require only good reduction at q. Hasse gives \(n\asymp q\) and the real error in F33 Step 16 is unchanged. This extends (C) and (D) to every such q, retaining the original normalization when \(a_q=0\). The existence bound can still be obtained by choosing an inert prime.
