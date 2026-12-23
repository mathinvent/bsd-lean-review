# F37. Amplifying a primary obstruction in two cyclic directions

## Results and scope

Let \(E:y^2=x^3-7585x\), \(p\ge103\), \(V=E[p]\), \(s=\dim\operatorname{Sel}_p(E/\mathbf Q)=4+d\) with \(d=\dim\Sha(E/\mathbf Q)[p]\). A regular prime q is good, \(q\equiv1\bmod p\) and \(p\nmid\#E(\mathbf F_q)\). Write
\[
   X_F=\Sha(E/F)[p^\infty],\qquad Y_F=\operatorname{Sel}_{p^\infty}(E/F).
\]
Subscript 0 means the rational base. Use the point and residual representation facts in F18 and F32 Steps 1–2, including parity of s. The following statements separate unconditional implications on those facts from the selection of favorable directions on the additional F33 inputs.

1. For any abelian p-extension K of the rationals with ramification only at regular primes and group \(C_{p^a}\times C_{p^b}\), \(a\ge b\ge0\),
\[
       \boxed{\dim\operatorname{Sel}_p(E/K)\ge p^b s.}                  \tag{1}
\]
Thus even **one** such field with dimension below \(6p^b\) excludes p-support by parity. Equality holds in (1) if the first degree-p layer of the longer cyclic factor has p-Selmer dimension s. This is a Selmer calculation, requiring no analytic nonvanishing theorem.
2. For fields \(K_{a,b}\) built from two independent cyclic directions, suppose **every** degree-p subfield has p-Selmer dimension s. Then \(E(K_{a,b})=E(\mathbf Q)\). With restriction understood, for \(a>b\) and for \(a=b>0\), respectively,
\[
   pX_{a,b}=X_{a-1,b},\qquad p^2 X_{b,b}=X_{b-1,b-1}.
                                                                         \tag{2}
\]
Write \(X_0\simeq (\mathbf Q_p/\mathbf Z_p)^e\oplus\bigoplus_i C_{p^{c_i}}\), \(c_i>0\). Without assuming finiteness the exact abstract group upstairs is
\[
 \boxed{ X_{a,b}\simeq(\mathbf Q_p/\mathbf Z_p)^e
   \oplus\bigoplus_i C_{p^{c_i+a+b}}
   \oplus\bigoplus_{j=1}^b
        \left(C_{p^{a+b-2j+1}}\right)^{s(p^j-p^{j-1})}. }               \tag{3}
\]
In particular at \(a=b=1\), absence gives an elementary group of rank \(4(p-1)\), whereas presence forces an element of order \(p^3\). This is a two-direction extension of the one-direction shift in F32 Step 12. The new summands account for noncyclic growth even with a trivial base group.
3. There is a weaker sufficient hypothesis for the transfer identity \(p^{a+b} X_K=X_0\), avoiding knowledge of s. On the F30–32 relative trace comparison, it suffices that the primitive norm valuations of **all degree-p lines alone** be at most \(p-2\). They need not equal four or each other. More general bounds are given in §6.
4. On F33's full obstruction and image results, at every prescribed finite depth the two directions in part 2 exist, ramified at just two inert primes. For any finite set of p the same two primes work simultaneously. This does not presume a bound for s. It gives equality in the minimum in (1), but it does not force that minimum to be \(4p^b\).

These results leave uniform support exclusion past 1279 open. No base leading formula, rank theorem beyond the given Mordell–Weil rank, or base finiteness is used. Sections 1–5 below give the algebraic argument, §6 the transfer test and §7 the selection and the obstruction to an immediate uniform conclusion.

## 1. Local descent and a choice of split primes

Let \(G=\operatorname{Gal}(K/\mathbf Q)\) be any finite abelian p-group with the stated regular ramification. Then \(E(K)[p]=0\), since a nonzero p-torsion invariant space over K would have a nonzero fixed vector over the rationals by the p-group action. In particular \(Y_K[p^n]=\operatorname{Sel}_{p^n}(E/K)\) canonically by the coefficient exact sequence and the local Kummer conditions, and the same holds at every intermediate field.

For \(F=K^H\) restriction identifies
\[
                   Y_F[p^n]=Y_K[p^n]^H.                             \tag{4}
\]
The global cohomology restriction is an isomorphism onto invariants by inflation–restriction and absence of torsion. Here are details of local descent.

- At good primes away from p with unramified extension the Kummer condition is the unramified condition, and the inertia groups agree. At a ramified regular prime the reduction group still has order prime to p over every residue extension of p-power degree. A nonzero fixed vector of a p-power of Frobenius would give a fixed vector of Frobenius by the p-group argument. The Kummer condition is zero and the full local first cohomology is zero by Tate duality and self-annihilation.
- At the bad additive primes multiplication by p is bijective, including after unramified extension, by the formal filtration, additive identity component and component orders at most four. Again the local group is zero. The infinite places contribute nothing.
- At p the extension is unramified. The residue groups have order prime to p already at the base by Hasse and rational two-torsion, then at all residue levels by the same fixed-vector argument. The formal logarithm on the unramified local fields identifies formal points with the maximal ideal. The first cohomology of the finite unramified Galois group on this ideal vanishes. Indeed the kernel of the additive trace on the residue field is the image of Frobenius minus one by dimension and surjectivity of the residue trace. Lift successively and divide errors by p, then use completeness. Thus \(H^1(H_w,E(K_w))[p^\infty]=0\) locally, and a class whose image in \(H^1(K_w,E)\) vanishes already maps to zero downstairs.

The same descent holds with conditions removed or set to zero at places split completely in K. For standard good-reduction Kummer identifications see [Česnavičius, Propositions 2.5 and 2.7](https://arxiv.org/pdf/1301.4724).

For each \(n\ge1\) choose a set D of \(s/2\) good primes different from p, split completely in \(K\mathbf Q(E[p^n])\), such that localization of the rational p-Selmer group is an isomorphism onto the sum of their local Kummer spaces. The set D may change with n. To prove this, over \(M=\mathbf Q(V)\) the s basis cocycles give all \(V^s\) jointly as in F32 Step 2. Its intersection quotient with \(K\mathbf Q(E[p^n])\) over M is zero. Indeed \(\mathbf Q(i)\subset M\) since any element fixing V fixes i by conjugation, and the indicated compositum is abelian over \(\mathbf Q(i)\) by CM and abelianity of K. Consequently the subgroup over \(\mathbf Q(i)\) acts trivially on that quotient. It has no coinvariants on V, for instance by Frobenius at 17 with \(\det(1-g)=26\) and \(p\ge103\). Prescribe two successive entries forming a basis of V and the others zero at each of the \(s/2\) primes. Chebotarev gives the required primes as in F32 Step 3. Conjugation preserves the specified pair ranks. For the density theorem see [Milne, Class Field Theory](https://www.jmilne.org/math/CourseNotes/CFT.pdf).

## 2. A square presentation using only finite Selmer groups

Write \(R_n=(\mathbf Z/p^n)[G]\). At all places of K above D take either the zero local condition or the entire local cohomology, denoting these Selmer groups by strict and relaxed. Elsewhere use the ordinary Kummer condition. The strict group is zero. At level p its G-invariants vanish by the choice of D and (4), hence it vanishes by the p-group fixed-vector lemma. At level \(p^n\) any nonzero strict class would give a nonzero strict class of order p, and at D the local coefficient injection at p is injective on first cohomology since the entire \(E[p^n]\) is rational there. Elsewhere use the identification with \(Y_K[p]\) on the ordinary subgroup.

Let \(\mathcal R_n\) denote the relaxed group. Its order is \(p^{ns|G|}\). For clarity, its localization image at D is self-annihilating in the full sum of local first cohomology groups, and the strict kernel is zero. The self-annihilation is Poitou–Tate exactness with the self-dual Kummer conditions imposed off D. Equivalently, in the restricted product, the global image is its own annihilator, and the subgroup with zero coordinates at D and Kummer conditions elsewhere has annihilator the subgroup with unrestricted coordinates at D and Kummer elsewhere. Taking annihilators of their sums and intersections gives the claim after projecting. The relevant sums are closed since the local conditions used here are open. At each split place the Kummer subgroup is free of rank two over \(\mathbf Z/p^n\) and the full group has order \(p^{4n}\). There are \(s|G|/2\) places. See [Milne, Arithmetic Duality Theorems, I.4.10](https://www.jmilne.org/math/Books/ADTnot.pdf) for the global duality.

Moreover \(\mathcal R_n[p]^G\) has dimension s. Indeed order-p classes of the relaxed group coincide with the relaxed level-p group. This follows by the same global coefficient injection, with no condition at D. Descent holds by (4) with D relaxed, and the rational relaxed group at p has dimension s by the same strict and relaxed argument. Hence the Pontryagin dual of \(\mathcal R_n\) has s generators over the local ring \(R_n\), by reduction modulo its maximal ideal \((p,g-1:g\in G)\). The order just computed forces a surjection from \(R_n^s\) to be an isomorphism. The dual of a free regular module is free, by the coefficient-of-identity pairing with inversion.

Localize the relaxed group at D modulo the ordinary local conditions. The target is also free of rank s over \(R_n\) by local duality and complete splitting. Its kernel is \(Y_K[p^n]\). Dualizing gives a square presentation
\[
       R_n^s\xrightarrow{B_n}R_n^s\longrightarrow
                                Y_K[p^n]^\vee\longrightarrow0 .
\]
There is a single square matrix B over \(R=\mathbf Z_p[G]\) presenting \(D_K=Y_K^\vee\). In fact lift the \(B_n\) arbitrarily and take a converging subsequence in the compact space of matrices. Modulo each fixed \(p^h\), all sufficiently late matrices in that subsequence give cokernel isomorphic to \(D_K/p^h D_K\) by right exactness. The isomorphisms need not have been chosen compatibly. The finite sets of isomorphisms form a finitely branching tree under reduction with nodes at every level. An infinite branch gives the asserted isomorphism by completeness. Here \(D_K\) is finitely generated over \(\mathbf Z_p\) by finiteness of the first Selmer layer.

For every F as in (4), \(D_F=(D_K)_H\) by dual restriction. It is presented by B projected to \(\mathbf Z_p[G/H]\). The map dual to corestriction is the norm from coinvariants \([x]\mapsto N_H x\), \(N_H=\sum_{h\in H}h\), because corestriction followed by restriction in the upper group is the norm operator. This description works for any chosen presentation isomorphism. The constant matrix at the trivial character is zero modulo p because the corresponding cokernel modulo p has dimension s.

## 3. Selmer growth forced by two generators

Reduce B modulo p. For \(G=C_P\times C_Q\) with \(P=p^a\ge Q=p^b\), the coefficient algebra is
\[
                A=\mathbf F_p[t,u]/(t^P,u^Q),
\]
with \(t,u\) the two generators minus one. All entries of B lie in \(I=(t,u)\). Its kernel and cokernel have equal dimensions over the field. On \((I^{Q-1})^s\) its image lies in \((I^Q)^s\), so its kernel has dimension at least
\[
              s\dim(I^{Q-1}/I^Q)=sQ.
\]
The monomials of degree \(Q-1\) all survive. This proves (1). More generally on an abelian p-group with cyclic orders \(P_i\), the same proof gives the lower bound s times the largest coefficient of \(\prod_i(1+z+\cdots+z^{P_i-1})\).

Suppose \(a>0\) and the first cyclic p-layer in the t-direction has Selmer dimension s. At that layer the matrix has form \(t C(t)\), with \(C(0)\) invertible. Otherwise the cokernel over \(\mathbf F_p[t]/t^p\) would have length larger than s, already detected modulo \(t^2\). Thus over A one has \(B=t C(t)+u D(t,u)\), with C invertible. The cokernel is free of rank s over \(A_0=\mathbf F_p[u]/u^Q\). Here is a direct verification. Reducing the cokernel modulo u gives dimension s, so it is generated over \(A_0\) by the standard vectors. This gives a surjection from \(A_0^s\), whose dimension is exactly the lower bound \(sQ\) in (1), so it is an isomorphism. This proves equality in (1) and freeness over the second cyclic subgroup. The dual p-Selmer representation and the p-Selmer group itself are both free over that subgroup.

## 4. The norm kernel between two adjacent fields

Assume every degree-p subfield has p-Selmer dimension s. This is a finite condition on the given K, and it is inherited by all subfields. For any nontrivial character \(\chi\) of G of exact order \(p^j\), put \(\pi=\zeta_{p^j}-1\). Then
\[
                   B(\chi)=\pi\cdot(\text{invertible matrix})
                   \quad\text{over }\mathbf Z_p[\zeta_{p^j}].
                                                                    \tag{5}
\]
Indeed dividing by \(\pi\) and reducing modulo it retains precisely the linear part in the direction of the degree-p quotient beneath \(\chi\). Write the values on the group generators as \(\zeta_{p^j}^{m_i}\). Then the linear coefficients are \(m_i\bmod p\), and the constant p-multiple disappears since \(p\in(\pi^2)\). The same linear part is invertible by §3 in coordinates on that degree-p quotient. The rational representation \(D_K\otimes\mathbf Q_p\) therefore has only the trivial character. In particular K has no rational point rank growth, since the Mordell–Weil contribution dualizes to a quotient of \(D_K\).

In fact \(E(K)=E(\mathbf Q)\). Torsion of prime-to-ramification order is fixed by each inertia subgroup by good reduction, and all inertia subgroups generate G because the rationals have no nontrivial everywhere unramified number field. For a ramification prime q there cannot be a nonzero q-torsion point over K. Its image under i would be independent by the opposite conjugation signs because K is totally real. This would put \(\mu_q\) in \(K(i)\), impossible since its unique quadratic subfield \(\mathbf Q(i)\) ramifies at 2. Thus all torsion is rational of order two. The conjugate differences of any point are rational torsion by rank equality, hence define a homomorphism from the odd-order group G to the two-element group, necessarily zero.

Let \(H\subseteq G\) have order p and \(F=K^H\). There is an exact sequence of lattices
\[
  0\longrightarrow\mathbf Z_p[G/H]\xrightarrow{N_H}
     \mathbf Z_p[G]\longrightarrow R'=\mathbf Z_p[G]/(N_H)
        \longrightarrow0.
\]
The final lattice is free over \(\mathbf Z_p\) by the sum vector on each coset. Apply B on free modules of size s across this sequence. On the last lattice B is injective since the characters occurring there are exactly those nontrivial on H. By the snake lemma the map \(D_F\to D_K\) dual to corestriction is injective with cokernel the cokernel of B on the last lattice. The p-length of that cokernel is the valuation of the ordinary determinant over \(\mathbf Q_p\). This is computed after scalar extension without requiring an integral decomposition into characters. By (5) every orbit of order-\(p^j\) characters contributes s, since the norm of \(\pi\) has p-valuation one. Consequently corestriction \(N:Y_K\to Y_F\) is onto and
\[
   \log_p\#\ker N=s\big(\ell(G)-\ell(G/H)\big),
\]
where \(\ell\) counts nontrivial cyclic subgroups of the dual. For the rectangular group this is
\[
            \ell(a,b)=(p+1)\frac{p^b-1}{p-1}+(a-b)p^b.
\]
Subtract the counts of elements killed by successive p-powers and divide by the number of generators of the cyclic group of that order. This gives \((p+1)p^{j-1}\) for \(1\le j\le b\) and \(p^b\) for \(b<j\le a\). In descending from \((a,b)\) to \((a-1,b)\) for \(a>b\), or from \((b,b)\) to \((b,b-1)\), the difference is exactly \(p^b\). In both cases
\[
         \log_p\#\ker N=sp^b=\dim Y_K[p].                            \tag{6}
\]

## 5. Determination of the full primary groups

For the two descents in (6) view all lower groups as subgroups via restriction, put \(U=Y_K\), \(V'=Y_F\), and let h generate H. In these coordinates \(N=1+h+\cdots+h^{p-1}\) has image \(V'\).

If \(a>b\), then \(V'[p]\subseteq\ker N\) and their orders agree by (1), equality in §3 and (6). Thus \((h-1)U\subseteq\ker N=V'[p]\). On U one has \((h-1)^2=0\) and \(p(h-1)=0\). Therefore
\[
         N=p+\binom p2(h-1)=p,
\]
giving \(pU=V'\).

At \(a=b>0\) descend in the second direction. Let \(U'=Y_{b-1,b-1}\). By the nonsquare case just proved, \(pV'=U'\). By §3 the module \(U[p]\) is free over the second cyclic subgroup, hence free over H by cosets. Consequently
\[
                   N(U[p])=U[p]^H=V'[p].
\]
The first equality holds on each regular module and the second is (4). Write \(J=\ker N\). Surjectivity on p-torsion implies \(\ker(N|_{pU})=pJ\), since if \(N(pu)=0\) one can subtract from u a p-torsion preimage of \(Nu\). Thus
\[
 \#\ker(N|_{pU})=\#J/\#J[p]=\# V'[p]=\# U'[p]
\]
by (6) and §3. It contains \(U'[p]\), since \(U'=p V'\subset pU\) and H fixes \(V'\). It is therefore exactly \(U'[p]\). Now \((h-1)pU\subset U'[p]\), and the same binomial calculation shows that N is multiplication by p on \(pU\). We conclude
\[
                        p^2U=N(pU)=pV'=U'.
\]
The common divisible point subgroup of rank four may be factored out at every level, proving (2).

For (3), multiplication by p preserves the divisible summands and drops each positive finite cyclic exponent by one, discarding zero exponents. In a nonsquare step the p-ranks match, so all finite exponents increase by one. In a square step \(pU\) and \(U'\) have the same p-rank. Thus \(pU\) has all the old finite exponents increased by one. Passing from \(pU\) to U increases these by one more and adds \(s(p^b-p^{b-1})\) exponents one. This inductively proves (3), using only the standard decomposition of a discrete p-primary group with finite p-torsion, by duality with finitely generated \(\mathbf Z_p\)-modules. In particular
\[
                    p^{a+b}X_{a,b}=\operatorname{res}X_0.
\]
The equality is with the actual restriction image. For \(b>0\) the extra summands in (3) have largest exponent \(a+b-1\).

## 6. A weaker arithmetic test using only modest valuation bounds

Here K can be an arbitrary abelian p-extension ramified only at regular primes, \(p^c=[K:\mathbf Q]\). The following algebraic version uses no analytic input. Suppose B of §2 has full rank at every nontrivial character, and at each character of order \(p^j\)
\[
  v_{\pi_j}(\det B(\chi))\le
       \delta_j+s-1,\qquad
  \delta_j=p^{j-1}\big(j(p-1)-1\big),\quad
  \pi_j=\zeta_{p^j}-1.                                               \tag{7}
\]
Then on the entire Selmer group \(Y_K\) the group norm equals multiplication by \(p^c\), and
\[
      p^cY_K=\operatorname{res}Y_0,\qquad
      p^c X_K=\operatorname{res} X_0.                                \tag{8}
\]

Indeed every entry of \(B(\chi)\) is divisible by \(\pi_j\) since the constant matrix is zero modulo p. Hence every adjugate entry is divisible by \(\pi_j^{s-1}\). By (7) the inverse entries lie in \(\pi_j^{-\delta_j}\mathbf Z_p[\zeta_{p^j}]\), the trace-dual lattice. To check the needed inclusion directly, the derivative of \(\Phi_{p^j}\) at \(\zeta_{p^j}\) has valuation \(j\varphi(p^j)-p^{j-1}=\delta_j\) by differentiating \((X^{p^j}-1)/(X^{p^{j-1}}-1)\). For any polynomial with integral coefficients the trace of its value divided by that derivative is integral. Reduce the polynomial modulo \(\Phi_{p^j}\) and compare the top coefficient of Lagrange interpolation over all conjugate roots. The order is the full valuation ring by Eisenstein after shift by one.

Over \(\mathbf Q_p[G]\) take the matrix C with character evaluations zero at the trivial character and \(p^c B(\chi)^{-1}\) elsewhere. In Fourier inversion the denominator \(p^c\) cancels and each orbit contributes an integral trace as above, since the root powers at group elements are units. Thus C has entries in \(\mathbf Z_p[G]\) and
\[
                         BC=(p^c-N_G)\mathbf1_s.
\]
This annihilator identity on \(D_K\) dualizes to the claimed operator identity on \(Y_K\). The lattice argument of §4 with H equal to G gives surjectivity of corestriction, since B has full rank on the nontrivial characters. Rank and point stability follow as in §4, giving (8). This proof explains why a valuation upper bound well above the minimum can suffice for exact transfer.

### Passing from primitive norms to (7)

Use the F30 Steps 2–10 and F32 Steps 4–9 rank-zero and relative volume comparison for primitive cyclic trace kernels. Its external input is [Burungale–Flach, Theorem 1.2 and Corollary 7](https://arxiv.org/pdf/2206.09874), applied only to nonzero auxiliary constituents, together with [Milne, Arithmetic Duality Theorems, I.6.26 and I.7](https://www.jmilne.org/math/Books/ADTnot.pdf). Suppose every order-p quotient has primitive norm valuation at most \(p-2\). All such valuations are finite. Every higher character has the same primitive norm valuation as the order-p character underneath it. To see this, project the uncentered integral modular-symbol polynomial to the order-p line. If a conductor prime disappears, the Hecke omission multiplier reduces to \(a_q-2\), a unit by regularity. Thus projection preserves the valuation. A valuation below \(p-1\) is the least degree with nonzero coefficient modulo p in the expansion at one. Indeed multiples of p cost at least \(p-1\) at *both* levels and the projection relation \(X^p-1\) begins in degree p modulo p. This proves the assertion, including the case of unequal local character orders. In the present setting conductors are squarefree since the ramification is tame and abelian.

For precision, take any cyclic quotient of exact order \(p^j\), its field L and the adjacent subfield F. The primitive evaluations give the product of the Gauss sums times the auxiliary central values divided by the full real periods. All characters of exact order \(p^j\) of this quotient have the same conductor m, possibly different from that of the preceding quotient. Conductor–discriminant gives the adjacent discriminant ratio \(m^{\varphi(p^j)}\) exactly, matching the paired Gauss sums. The cyclic augmentation lattice, CM centralizer and real disjointness arguments of F30 Steps 2–4 apply unchanged. The rational group stays fixed at each step by nonvanishing of all preceding constituents. The finite component products are p-units since every ramified prime is good and additive reduction remains unramified at the other bad places. Thus F30's relative order formula gives a surjective map on X with kernel length \(v_p(P_\chi)-4\), including all local images in the volume cancellation. On the common divisible point subgroup the map is multiplication by p, surjective with kernel length four. Hence the kernel on Y has length \(v_p(P_\chi)\).

The dual map on Selmer groups is injective with finite cokernel. The group-ring presentation projected to L identifies that cokernel by right exactness with the cokernel of B on the lattice for the primitive orbit, exactly the last lattice of §4. Finiteness forces full character rank, and determinant valuation gives
\[
                   v_{\pi_j}(\det B(\chi))=v_p(P_\chi).
\]
This proves (7) as \(\delta_j\ge p-2\).

**Improved bound from the matrix itself.** The order-p hypothesis can be weakened to \(v_p(P)\le p+s-3\), in particular to the explicit \(p+1\) without knowing s. Use the preceding relative comparison **at order p only**. For every j, modulo \(\pi_j^{p-1}\) the cyclotomic integer ring is canonically \(\mathbf F_p[t]/t^{p-1}\) in the chosen coordinate \(\pi_j\mapsto t\). Each group generator has image \((1+t)^{m_i}\) depending only on \(m_i\bmod p\). Thus the matrices \(B(\chi)/\pi_j\) agree modulo \(t^{p-2}\) with the corresponding matrix on the bottom line. Its determinant has valuation \(v_p(P)-s\le p-3\). Therefore the higher matrices have the same determinant valuation after division, proving (7) without needing any higher analytic values. This sharpening was suggested by the independent review.

Under either sufficient bound,
\[
  X_0=0\quad\Longleftrightarrow\quad p^c X_K=0
    \quad\Longleftrightarrow\quad X_K[p^{c+1}]=X_K[p^c].             \tag{9}
\]
The test on the right can be expressed in finite Selmer sizes, dividing out the point contribution of rank four. This is a transfer statement. Small norm valuations of size six, for example, do not alone exclude support.

## 7. Simultaneous realization and a countertest

Assume F33 Steps 26–28 including the cochain and image argument in F36/records/tame.md. For a nonzero order-p combination \(\chi\) of regular prime directions write \(H(\chi)\) for the full symmetric matrix on S. The inherited assertion is
\[
        \det H(\chi)\ne0 \quad\Longrightarrow\quad v_p(P_\chi)=s .
\]
Its proof first kills rank and positive primary corank on the trace kernel by the two-layer obstruction, and **then** uses [Burungale–Tian, Theorem 3.1](https://arxiv.org/pdf/2506.03465) on the CM newform constituents followed by the auxiliary rank-zero formula. In particular it is not an application of a conjectural leading coefficient for E. At this valuation §6 at degree p gives a matrix determinant of valuation s, each entry divisible by \(\pi_1\). The linear part is therefore invertible in this direction. By the cyclic calculation in §3, or dividing by the single truncated variable, the degree-p subfield has p-Selmer dimension s.

In any dimension s at least two there are two symmetric matrices every nonzero linear combination of which is invertible. On \(\mathbf F_{p^s}\) use the forms
\[
       (x,y)\longmapsto\operatorname{Tr}(xy),\qquad
       (x,y)\longmapsto\operatorname{Tr}(\lambda xy),
               \quad \lambda\notin\mathbf F_p .
\]
The trace pairing is nondegenerate by separability and every nonzero combination multiplies by a nonzero field element. This works even if p divides s. The trace of one is not used. F33 central translations and Chebotarev realize the two matrices up to independent nonzero scalings by two distinct regular inert primes. Such scalings preserve the pencil property.

One can impose arbitrary finite depths as well as a finite list of coefficient primes at the same time. Let \(D=\prod p^{a_p}\) encode the requested positive depths. Start with the nonempty progression \(q\equiv1\bmod D,\ q\equiv3\bmod4\). The group of the F36 field at each p over its residual field is a p-group, with metabelian residual group. The second derived group is therefore a p-group. It contains all pure central translations. Indeed commutators of the residual kernel with the full group already span the vector quotient since the coinvariants of V vanish. Commuting two such lifts supplies the whole center by the Weil pairing. In the compositum with the cyclotomic field of conductor \(4D\) the second derived group projects onto each of these second derived groups and is trivial on the cyclotomic field. It is their full direct product by coprimality. Hence after fixing the progression all needed central translations remain independently available. Apply Chebotarev twice. For each p take the two cyclic subfields of the requested orders from the two prime conductors. They are independent by disjoint ramification. All their degree-p lines have the required dimension. The unit scalings in the logarithms do not affect this assertion.

The proof supplies all finite rectangles in (2)–(3), with the auxiliary primes allowed to vary with depth. In particular (1) gives the exact minimum \(sp^b\) on these inputs. It does not provide an explicit successful pair without choosing or otherwise controlling the full Selmer data.

**Countertest for a tempting shortcut.** The two-dimensional pencil can have an invertible four-point block at every nonzero rational direction even when \(d\ge2\). Use the same trace construction separately in dimensions four and d and take orthogonal direct sums for the two matrices. By the same governing argument such a full pencil is selectable if those extra classes exist. It satisfies all the minimal-dimension hypotheses above, yet by (3) the upstairs group has elements of order \(p^{a+b+1}\). The four-point block tests and the simultaneous construction alone cannot prove the exponent upper bound in (9). Nor can the relative orders do so by replacing s with four before it is known. A proof uniform in p still requires a genuine upper bound for the Selmer dimensions or primary exponents, or an independent input of equivalent strength.

For small algebra checks, \(\ell(b,b)-\ell(b,b-1)=p^b\) and \(\ell(a,b)-\ell(a-1,b)=p^b\) are the exact two length identities. The nonsquare and square descents both use \((h-1)^2=0\), \(p(h-1)=0\) on the indicated subgroup, giving \(\sum_{i=0}^{p-1}h^i=p\). The square step uses this only on \(pU\), not on all of U. No full formal verification of the arithmetic descent is claimed.
