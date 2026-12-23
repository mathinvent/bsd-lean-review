# Independent review of the tame comparison

**Verdict.** I find the single-prime minimum, the fixed-list densities and the proportionality to one common determinant justified on the stated inherited inputs. The comparison reaches the actual obstruction \(H\). It supplies no value of \(C_p\) independent of the arithmetic of \(E\), no comparison of \(H(\chi_*)\) with the Bernardi matrix, and no uniform cutoff on support. Below I give details which remove possible choices in the proof, and a separate extension to all mixed characters.

## 1. The cochains and the global lifting criterion

Write \(e\) additively. For \(x_{ij}(\sigma)=e(c_i(\sigma),c_j(\sigma))\), the inhomogeneous cochain differential gives
\[
 dx_{ij}=-c_i\cup c_j+c_j\cup c_i.
\]
Thus the proposed \(h^0_{ij}=h_{ij}-x_{ij}/2\) has precisely the required differential. Global primitives exist because \(H^2(\mathbf Q,\mu_p)\) maps injectively to the sum of its local analogues, by Kummer and Brauer reciprocity. At a good \(\ell\ne p\) the \(c_i\) vanish on inertia. An extra inertia restriction of \(h_{ij}\) is therefore a homomorphism to \(\mu_p\), killed by subtracting a multiple of the Kummer cocycle of \(\ell\). The latter cocycle is unramified at all other places away from \(p\). There are finitely many corrections by continuity and compactness. Make the correction symmetrically in the indices.

For \(db_i=-\chi\cup c_i\), the differential of \(b_i\cup c_j\) equals that of \(\chi\cup h^0_{ij}\). Put \(P_{ij,v}=b_{i,v}\cup c_j-\chi_v\cup h^0_{ij}\). Expansion of the sheared action shows that
\[
 P_{ij,v}-P_{ji,v}+d(e(c_i,b_{j,v}))
\]
is the cup product of the lifted classes under \(e(b,c')-e(c,b')\). This coefficient pairing is symmetric, Galois invariant and extends by unramified descent at good unramified places. Flat Kummer classes thus have zero cup invariant there. At \(p\), a simpler argument covers both ramified and unramified cases. The Kummer subspace for \(T^2\) has dimension two by the local index formula, since \(W^{G_p}=0\) follows from \(V^{G_p}=0\). The copy of the one-dimensional ordinary Kummer subspace in the first coordinate injects and pairs to zero with every lifted class. The cup pairing is alternating for odd \(p\). Its restriction to this plane is zero. At the regular conductor primes and the additive places \(H^1(V)=H^1(W)=0\). This proves symmetry.

For representative independence use the existence of an unrestricted global lift **before** imposing the Selmer conditions. The obstruction is in the locally trivial part of \(H^2(\mathbf Q,V)\). Its dual is zero by [Milne, I.4.10](https://jmilne.org/math/Books/ADTnot.pdf) and the Chebotarev proof in the draft. Indeed a locally trivial cocycle must vanish on every element in the kernel of the residual representation, by evaluating at Frobenius in the finite semidirect-product quotient. Inflation then vanishes since the residual image has order prime to \(p\). For such a global lift \((b_i,c_i)\), reciprocity gives
\[
 H_{ij}=\sum_v\operatorname{inv}_v((b_{i,v}-b_i)\cup c_j).
\]
When \(c_i\) changes by \(du\), add the coboundary \(d(0,u)\) to both the global and local lifts. Their difference is unchanged. The second slot already uses only a class. This also establishes independence from decomposition embeddings by functoriality of localization on classes. The remaining adjustment by a global \(H^1(V)\) is exactly the Poitou–Tate annihilator calculation in the draft. The local product of Kummer conditions is compact open, so taking double annihilators loses no closure. The kernel formula follows.

No global finiteness is used here. A nonsingular \(H\) kills \(A(\mathbf Q)/T\), hence the free part of \(A(\mathbf Q)\) by \(T^{p-1}=p\) times a unit, and kills \(T\Sha(A)[T^2]\). Every \(p\)-primary element is killed by a power of \(T\), so \(\Sha(A)[p^\infty]=\Sha(A)[T]\) has cardinality \(p^s\). The application of [Burungale–Tian, Thm 3.1](https://arxiv.org/pdf/2506.03465) then has vanishing **rational** Bloch–Kato Selmer group for all CM summands, including in conductor divisible by \(p\). The statement imposes no coprimality between that level and the coefficient prime. In the reverse direction [Burungale–Flach, Thm 1.2 and Cor. 7](https://arxiv.org/pdf/2206.09874) is applied only after nonvanishing, with the F30–32 endomorphism and period calculations. When \(P\ne0\), Kummer and \(A(\mathbf Q)=0\) give \(\#\Sha(A)[T^2]=p^{s+\dim\ker H}\) by taking the kernel and image of \(T\). This justifies the strict converse inequality.

## 2. Frobenius calculation without changing the chosen embedding

For a regular \(q\), let \(F\) be arithmetic Frobenius and put \(g=F|_V\), \(w_i=c_i(F)\), \(z_{ij}=h_{ij}(F)\). Fix \(u_i=(g-1)^{-1}w_i\). Then \(c_i=du_i\) locally. Use \(d(0,u_i)\) as the lift and obtain, already on cochains,
\[
 P_{ij,q}=-\chi_q\cup\big(h^0_{ij}-u_i\cup c_j\big).
\]
The second factor is a closed unramified cochain with Frobenius value
\[
 z_{ij}-\tfrac12e(w_i,w_j)-e(u_i,w_j).
\]
This gives the same calculation for an arbitrary Frobenius representative. The noncentral correction is symmetric, as follows from \(e(gu_i,gu_j)=e(u_i,u_j)\), since \(\det(g)=1\). Local reciprocity maps the unramified value \(t\) to a scalar multiple \(\pm t\) of the local invariant under the chosen residue logarithm. Indeed choose a unit \(a\) with residue power \(a^{(q-1)/p}=\zeta_p^t\). Its Kummer cocycle is unramified with that Frobenius value. In the arithmetic Frobenius convention the local Artin map on \(a\) acts on \(\mu_q\) through \(a^{-1}\bmod q\), by global reciprocity on an integer representative prime to \(q\). Hence this multiplier is a unit independent of the prime and central coordinate. No sign is needed for the density.

The group law has central correction \(-B\) and on the kernel of the residual action the commutator is \(-2B\). Even though the symmetric coordinate is acted on by the determinant in the entire group, it is central in that kernel. All elementary symmetric matrices occur in its span. Since the residual image is abelian by a group of order two and the radical extension is metabelian, the second derived subgroup is a \(p\)-group. It contains each pure symmetric translation fixing the radicals by the two commutators in the draft. The old local terms at \(\ell\mid pN\) are fixed since \(\chi_q(F_\ell)\) is read on \(\ell^{1/p}\), by the same residue logarithm. Thus each fiber over the other coordinates is a uniform translate of the full symmetric space. A conjugation rescales the residue logarithm by one scalar, so projective matrix conditions and ranks are conjugacy invariant. Chebotarev gives the asserted relative density. For a finite product the second derived subgroup projects onto each corresponding subgroup, and pairwise coprimality of the orders implies equality with their direct product. This justifies independence only for fixed finite lists.

## 3. The common quartic

For a unit class \(a\bmod n\) put \(r=a/n\). Two full \(p\)-traces give \((a_p^2-p)I(r)-a_p I(pr)\). The nonunit lifts sum to \(a_p I(p^{-1}a/n)-I(r)\), where the inverse is modulo \(n\). Subtraction gives exactly the draft's multiplier \((a_p-1)^2\bmod p\) after the lower moments vanish. The single tame prime contributes \(a_q-2\), a unit by regularity. Removing any number of unused factors preserves lower vanishing by induction and the top normalized coefficient. If all coefficients of the direction are zero, the quartic itself is zero without an appeal to lower moments.

The ten auxiliary directions exist because projective matrix classes have positive density even on the indicated split-radical subfamily. A quartic in the symmetric matrix and extra variables pulls back along \(B=\sum_{i=1}^3 t_i v_i v_i^t\) to individual degrees at most eight. Thus vanishing on the finite grid gives an identity. The singular symmetric variety is the image over the algebraic closure in odd characteristic, hence irreducible. The determinant vanishes simply at \(\mathrm{diag}(1,1,1,0)\), so its ideal is prime. Divisibility and equality of degrees prove the scalar relation. The chosen ten directions fix the scalar for all enlargements. This proves a common \(C_p\) for the actual obstruction, even though proportionality with an analytically normalized Bernardi determinant remains unproved.

## 4. Optional strengthening to all mixed conductors

The restriction that the tame characters be trivial on \(p\) can be dropped by two local arguments. This extension is independent of §§1–3 for the smaller family.

**The local norm.** Let \(L/\mathbf Q_p\) be the ramified cyclic degree-\(p\) extension for a mixed direction. It is totally ramified of conductor exponent two. All \(p-1\) nontrivial characters have that exponent, hence the different has exponent \(2(p-1)\) by the conductor-discriminant formula, also directly from the global cyclic conductor. For any uniformizer \(\pi\) we have
\[
 \operatorname{Tr}(\mathfrak m_L^n)
 =p^{\lfloor(n+2p-2)/p\rfloor}\mathbf Z_p
\]
by trace duality, since inclusion of the trace in \(p^r\mathbf Z_p\) is equivalent to inclusion of the ideal in \(p^r\mathfrak D^{-1}\). Write \(s_n=\operatorname{Tr}(\pi^n)\) and \(e_j\) for the elementary symmetric functions of the conjugates. Newton identities give \(e_j\in p^2\mathbf Z_p\) for \(2\le j<p\), then \(s_p\equiv pN\pi\bmod p^3\). By [local reciprocity](https://jmilne.org/math/CourseNotes/CFT.pdf), \(N(1+\pi)\equiv1\bmod p^2\). Indeed on \(1+p\mathbf Z_p\) the character has order \(p\) and kernel \(1+p^2\mathbf Z_p\). Expansion yields \(s_1\equiv-N\pi\bmod p^2\), of valuation one.

For the formal coordinate \(u=x^{-1/2}\) at \(O\) with \(y=-u^{-3}\sqrt{1-7585u^4}\), write
\[
 \log_E(u)=\sum_{n\ge1} b_{n-1}u^n/n,\qquad
 \sum b_i u^i=(1-7585u^4)^{-1/2}.
\]
The coefficient \(b_{p-1}\equiv a_p\bmod p\). Indeed \(a_p\) is the coefficient of \(x^{p-1}\) in \((x^3-7585x)^{(p-1)/2}\bmod p\) by summing powers over the residue field. It vanishes for \(p\equiv3\bmod4\), and otherwise equals \(\binom{(p-1)/2}{(p-1)/4}(-7585)^{(p-1)/4}\), the same coefficient. In the trace of the series at \(\pi\) all terms except \(1,p\) vanish modulo \(p^2\) by the ideal bound minus \(v_p(n)\). For multiples \(n=kp,\ k\ge2\), the lower bound is \(k-v_p(k)\ge2\). Thus
\[
 \operatorname{Tr}\log_E(\pi)\equiv(1-a_p)s_1\not\equiv0\bmod p^2.
\]
Here \(p\nmid\#E(\mathbf F_p)\) by Hasse and rational 2-torsion. The base formal logarithm identifies the formal group with \(p\mathbf Z_p\), so compactness and this one generator prove surjectivity of formal trace. On reduction the trace is multiplication by \(p\), also onto. This proves equality of the first Kummer conditions for all mixed directions.

**Linearity under addition.** Let \(F/\mathbf Q_p\) be unramified of degree \(p\). For two local characters \(\chi,\psi\) and a fixed \(c_i\), the difference \(b_{\chi+\psi}-b_\chi-b_\psi\) is a \(V\)-cocycle. Over \(F\) the unramified components die and the restricted characters lie on a single line. The cyclic trace varieties base change to the same model for equal restricted characters, or the split power for the zero restriction. Changing a generator as in the draft rescales the first coordinate, and an alternative lift of the second lattice vector adds a multiple of \(c_i\), itself Kummer. Thus the difference restricts to a class in \(U_F\) by the one-line argument. The restriction on \(H^1(V)/U\) is injective by Tate duality since corestriction \(U_F\to U_{\mathbf Q_p}\) is onto. The unramified norm is onto on reduction by \(p\nmid\#E(\mathbf F_p)\), and onto on formal points by the integral logarithm and surjectivity of residue field trace. This proves additivity already over \(\mathbf Q_p\). The extension uses no inversion of the degree \(p\).
