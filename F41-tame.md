# F41. An exact determinant formula and a local test at two rational primes

## 1. Result

Let \(E:y^2=x^3-7585x\). Use the rank-four integral basis \(P_1,\ldots,P_4\) modulo torsion, and the transfer, parity and descent inputs of F40 when indicated. For each rational prime \(p\ge1987\), write
\[
 K=\mathbf Q(i),\quad \mathfrak p=(\pi)\mid p,\quad
 V=E[\pi],\quad k=\mathbf Z[i]/\mathfrak p,\quad N=|k|,\quad
 F=K(V),\quad M=F(\mu_p)=\mathbf Q(E[p]).
\]
Take \(\pi=p\) in the inert case. The equality for M follows in that case by the Weil pairing and the CM action, which places K inside the full division field. In the split case the missing character is the cyclotomic character divided by the first. Let \(V^*=\operatorname{Hom}_{\mathbf F_p}(V,\mu_p)\) with k acting by precomposition. Write
\[
 \mathcal Y=\bigoplus_{v\mid p}H^1(K_v,V^*)/H^1_f(K_v,V^*)
\]
using the ordinary Kummer conditions under \(V^*\simeq E[\bar\pi]\). The k-action on the latter is conjugated by Rosati. The space \(\mathcal Y\) has k-dimension one.

Choose **any** two distinct good rational primes \(\ell_1,\ell_2\) away from \(6p\cdot17\) splitting completely in M. Let \(S\) be the four primes of K over them. Use the F40 derivative of the fixed Robert system \(g=(4+i)\), with these four factors **at precision one**, and denote its class under the Kummer identification of §4 by \(z_S\in H^1(K,V^*)\). Write
\[
      L_{\ell_1,\ell_2}:E(\mathbf Q)/p
       \longrightarrow E(\mathbf F_{\ell_1})/p\oplus
                       E(\mathbf F_{\ell_2})/p
\]
for reduction. Both spaces have \(\mathbf F_p\)-dimension four. Then
\[
 \boxed{\quad
       \operatorname{loc}^{\rm sing}_p z_S\ne0
       \quad\Longleftrightarrow\quad
       \Sha(E/\mathbf Q)[p]=0\ \text{ and }\
                           L_{\ell_1,\ell_2}\text{ is bijective} .
        \quad}                                                    \tag{1}
\]
This replaces the high splitting depth, existential choice of a derivative and global power test of F40 by a test at p for each pair with known invertible point matrix. Such pairs exist independently of the unknown support. Below we prove a product formula also for arbitrary, unpaired auxiliary ideals.

For fixed p and independent uniformly sampled rational split primes up to X the limiting success proportion for (1) is exactly
\[
 \mathbf1_{\Sha[p]=0}\prod_{j=1}^{4}(1-p^{-j}).                 \tag{2}
\]
One common cutoff suffices. For any fixed finite set of p in range impose simultaneous splitting. Three sampled rational primes permit selection of an invertible pair at each p with limiting probability at least \(1-2/1986\), independently of support. In that event the tests classify all the primes in the set, including any on support. There is no uniform assertion about the onset X.

**Status.** This gives an unconditional estimate for the probability of reliable classification on the inherited arithmetic inputs. The positive branch of (2) requires absence of support. No lower bound proving that branch at every p has been established. Section 7 specifies the exact remaining assertion for \(J(X)\).

## 2. The finite spaces and local divisor relation

Use F40 records/tame40 §§1–6 and its referee note. In particular the finite elliptic-unit index is [Rubin, §9, Remark 9.7](https://swc-math.github.io/notes/files/99RubinCM.pdf#page=46), used for attainment in F40. The Robert identities and generator description are those of [Oukhaba–Viguié, p. 155 and Remark 4.3](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/0148F81E2EC11C708E2769B9AF48720C/S000843950000062Xa.pdf/on-the-gras-conjecture-for-imaginary-quadratic-fields.pdf#page=8). The auxiliary choices in this note exclude the same bad places as F40 and split at the **first** cyclotomic level only.

With \(\Delta=\operatorname{Gal}(F/K)\simeq k^\times\) use the orbit idempotent e of the character on V. Identify \(e\mathbf F_p[\Delta]\) with k by this character. Put
\[
 U=e(\mathrm{Cl}(F)/p),\qquad d=\dim_k U,\qquad
 \mathcal X=e(F^\times/F^{\times p}),\qquad
 W=\ker(\operatorname{div}:\mathcal X\to e(\mathrm{Div}(F)/p)).
\]
Here divisors mean fractional ideals, in additive notation. The exact sequence from principal ideals gives
\[
 0\to e(\mathcal O_F^\times/\mathcal O_F^{\times p})
 \to W\to e\mathrm{Cl}(F)[p]\to0 .
\]
Indeed a virtual unit x with divisor p times D maps to the class of D. The first term has dimension one by F40, since the roots of unity have no e-part. The last term has dimension d by elementary divisors. Hence \(\dim_k W=d+1\). Let \(s_p=\dim_{\mathbf F_p}\mathrm{Sel}_p(E/\mathbf Q)\). From F40, \(s_p=2\lceil d/2\rceil\), so \(d\ge3\).

Fix generators of the added degree-p cyclic factors consistently for all squarefree r, and a prime \(Q\mid q\) of F for each admissible prime q of K. Put \(u_q=e[Q]\in U\). The q-component of the divisor module after projection is the k-line with basis eQ. On the subspace of \(\mathcal X\) with zero divisor over q modulo p define a k-linear functional \(\lambda_q\) as follows. Choose a representative unit over q, using weak approximation. At **each** prime over q take the negative discrete logarithm of its \((Nq-1)/p\)-power in the residue field, using as generator the residue of \(\tau_q(\varpi)/\varpi\), for a local uniformizer of the degree-p totally ramified factor at q. Here \(Nq\) denotes the ideal norm, distinct from N. The generator has order p by tameness and is unchanged by unramified base extension. The construction uses the same generator at all primes above q, commutes with \(\Delta\), kills p-th powers and thus gives a scalar times eQ. This scalar is \(\lambda_q\). We use the same letter for its restriction to W.

Write \(\kappa_S\) for the derivative with factors S modulo p. The proof in F40 §4 gives the **vector identity**
\[
    \operatorname{div}_q(\kappa_{S\cup\{q\}})
                     =\lambda_q(\kappa_S)eQ ,\qquad q\notin S.   \tag{3}
\]
In fact the reduction of \(C^{\tau_q-1}\) in that proof is the chosen generator raised to minus the new valuation, and also the old residue to the power \((Nq-1)/p\). This explains the sign and why the functional does not change with the other factors. Outside its factors every derivative has zero divisor modulo p. Derivatives with fewer than d factors are zero, and one with exactly d factors is nonzero by F40. We need only that existence statement, proved there by reduction from higher precision. Formula (3) consequently places **every** d-factor derivative in W. For any set T of \(d+1\) distinct primes the principal divisor relation is
\[
                  \sum_{q\in T}u_q\lambda_q(\kappa_{T-q})=0
                            \quad\text{in }U .                  \tag{4}
\]

We will use this selection property. Given finitely many exclusions and at most four specified proper k-subspaces, each in U or in \(W^*\), one can take q with \(u_q\) or \(\lambda_q\), respectively, outside each specified subspace. For U use the surjection from the unramified p-class extension over F, preserved on passing to \(M/F\) of degree prime to p. For \(W^*\), avoiding a hyperplane means \(\lambda_q(x)\ne0\) at some fixed nonzero \(x\in W\). Its k-line has \([k:\mathbf F_p]\) independent Kummer classes over M by prime-to-p restriction. Thus for a uniform Galois element over M the condition of killing every translate in this line has proportion \(1/N\). Evaluation at a prime representative and its translates is precisely the full residue vector in (3). For the U constraint the proportion is also at most \(1/N\). The union costs at most \(4/N<1\), with no independence assertion. Apply Chebotarev over K in a common normal closure as in F40 §5. Replacing the chosen Q rescales the coordinates by units and does not change these avoidance conditions. In particular the \(\lambda_q\) with \(u_q\) outside a given hyperplane span \(W^*\), even after finitely many exclusions.

## 3. An alternating determinant at the minimal length

Choose volume forms on U and \(W^*\). For an ordered d-tuple S of distinct primes let \(b(S)=\det(u_q:q\in S)\), and let \(w(S)\in W\) be defined by
\[
                \lambda(w(S))=\det((\lambda_q)_{q\in S},\lambda)
                          \quad(\lambda\in W^*).
\]
There is a single \(\gamma\in k^\times\), independent of S, such that
\[
                 \boxed{\quad\kappa_S=\gamma\,b(S)\,w(S).\quad}  \tag{5}
\]
Neither the order of the tuple nor the choices of volume forms affect the nonvanishing statement. Here is a proof from (4).

If \(b(S)=0\), apply a nonzero functional killing the \(u_q\) in S to (4) for \(T=S\cup\{x\}\). It follows that \(\lambda_x(\kappa_S)=0\) for all x avoiding that hyperplane, so \(\kappa_S=0\). Otherwise set \(v(S)=\kappa_S/b(S)\), alternating in the ordered tuple. For an independent list I of \(d-1\) class columns and two distinct extensions x,y to bases, project (4) modulo the span of I. This gives
\[
             \lambda_y(v(I,x))+\lambda_x(v(I,y))=0 .           \tag{6}
\]
It also holds with \(y=x\). To see this without using repeated primes, choose \(d+1\) extensions \(y_j\ne x\) whose functionals form a basis, and define a linear map \(B:W^*\to W\) by \(\lambda_{y_j}(B\lambda)=-\lambda(v(I,y_j))\). Equation (6) gives \(v(I,z)=B\lambda_z\) for every extension outside the chosen list. Two further disjoint spanning lists outside it show by bilinearity that \(B\) is skew. Since p is odd, \(\lambda_x(v(I,x))=0\). Thus every member of S annihilates \(v(S)\).

If its functionals are dependent and \(v(S)\ne0\), delete a dependent member x and extend the remaining list I to a class basis with y such that \(\lambda_y(v(S))\ne0\), by selection. The other term of (6) is zero since \(\lambda_x\) is in the span of the functionals of I. This contradiction proves vanishing. If both lists are independent, \(v(S)\) is a scalar times \(w(S)\), the common annihilator line. The scalar is unchanged on replacing one member x by y when both class lists are bases and the combined \(d+1\) functionals independent. Indeed (6) has opposite nonzero determinants as coefficients of the two scalars.

Any two such tuples are connected by these replacements. Order both lists and, at each position, replace the two current members by a **common fresh prime**. Avoid the two hyperplanes spanned by the remaining class columns of each list and the two spans of their respective current d functionals. The selection property permits this at every step. At the end the two lists agree. Finally the existence of a nonzero minimal derivative forces the common scalar to be nonzero. This proves (5).


## 4. Kummer identification and the two point matrices

Fix a k-basis element \(v_0\) of V. There is a k-linear isomorphism
\[
 \begin{split}
 H^1(K,V^*)&\longrightarrow
     \operatorname{Hom}_{\mathbf F_p[\Delta]}(V,F^\times/F^{\times p})
                       \longrightarrow\mathcal X,\\
 z&\longmapsto(v\mapsto\langle v,z|_F\rangle)
                       \longmapsto \langle v_0,z|_F\rangle .       \tag{7}
 \end{split}
\]
Here the pairing is evaluation followed by the Kummer isomorphism for \(\mu_p\). Indeed V is trivial over F, \(|\Delta|\) is prime to p, and V is the simple module k for this group-ring factor. In particular (7) does not require all roots of unity to lie in F at split p. Write \(z_S\) for the inverse image of \(\kappa_S\).

We record the local facts used in (7). We use Kummer orthogonality and local Tate duality as in F39, and [Česnavičius, Proposition 2.7](https://arxiv.org/pdf/1301.4724#page=9) for unramified conditions.

* At a place away from p, zero valuation vector modulo p is precisely the unramified condition after passage to F. Evaluation on all v is detected by (7), since the k-multiples of \(v_0\) give all v. Kummer classes of units for \(\mu_p\) are unramified there. Restriction to inertia is injective on cohomology after the prime-to-p extension of inertia groups. Thus zero valuation gives the ordinary condition downstairs, and conversely. This uses the prime-to-p component orders over K at the additive places, as in F40.
* Ordinary conditions at places above p imply the unit valuation condition in (7). Both isogenies extend over the good abelian schemes. The Kummer torsor of a local point is finite flat and evaluation on a section of the dual finite flat kernel gives a \(\mu_p\)-torsor over the integer ring, by the integral Weil pairing. All points of V over the extension extend by properness, and the torsor has unit Kummer class by vanishing of the Picard group of a DVR. We only use this implication.
* Consequently the ordinary \(V^*\)-Selmer group is a subspace of W and is exactly the kernel of the map \(W\to\mathcal Y\). Kummer orthogonality identifies \(\mathcal Y\) with the \(\mathbf F_p\)-dual of \(\bigoplus_{v\mid p}H_f^1(K_v,V)\). The latter has k-dimension one from the formal index at \(\mathfrak p\) and zero contribution at its distinct conjugate in the split case, as in F40. Hence the singular space also has k-dimension one. For the original V, its Selmer group with zero localization over p identifies with \(U^*=\operatorname{Hom}_k(U,k)\) by F40. The two ordinary Selmer groups have k-dimension \(s_p\), by the same CM argument for the conjugate isogeny.

Let \(A_1,\ldots,A_4\) be the V-Kummer classes of the four points over K and let \(B_1,\ldots,B_4\in W\) be the corresponding \(V^*\)-Kummer classes via (7). We may use the projections of the p-Kummer classes in the split case, which only differs from using the separate isogenies by scalar units. The plus/minus decomposition over K and multiplication by i as in F40 show that these four classes in each group are k-independent. At each q with the chosen Q define
\[
       a_q(A)=A(\operatorname{Frob}_{Q})/v_0\in k
\]
where the cocycle is restricted to F, arithmetic Frobenius is used and division means the coordinate in the chosen basis. For strict A this is its evaluation on \(u_q\) via Artin reciprocity. Use this reciprocity convention also to identify \(U^*\). For any ordered list S of four admissible prime ideals define
\[
 D_+(S)=\det(a_q(A_j))_{q\in S,\,1\le j\le4},\qquad
 D_-(S)=\det(\lambda_q(B_j))_{q\in S,\,1\le j\le4}.
\]
The second row functional is also a nonzero choice of k-coordinate on the local unramified \(V^*\)-Kummer space. In detail, the coefficient at Q of \(y eQ\) is \(\operatorname{Tr}_{k/\mathbf F_p}(y)/|\Delta|\). This follows by expanding the character idempotents in the orbit. Applying the same rule to every k-multiple of a residue vector recovers the full functional by nondegeneracy of trace. Since q splits in M, residue evaluation at Q of the Kummer class paired with v is the pairing of v with the Frobenius value of its unramified cocycle. The power-residue symbol is exactly that evaluation. Taking all v thus gives an injective k-linear map of a k-line into k and proves the assertion.

## 5. A singular determinant formula in all cases

There exists a fixed \(C_p\in\mathcal Y\) depending on the system and basis such that, for **every** ordered four-tuple S of admissible prime ideals of K,
\[
    \boxed{\operatorname{loc}^{\rm sing}_p z_S
                     =D_+(S)D_-(S)\,C_p,\qquad
           C_p\ne0\ \Longleftrightarrow\ \Sha[p]=0 .}           \tag{8}
\]
The common scalar has not been assumed. Its nonvanishing on the small-dimension branch follows from (5). We distinguish the three possible ranges.

**\(d\ge5\).** F40 gives zero for every four-factor derivative and \(s_p\ge6\). Take \(C_p=0\).

**\(d=4\).** Both ordinary groups are generated by the four corresponding point classes. All V-classes are strict. Thus \(D_+\) expresses the determinant of the four class columns in the dual basis. The \(B_j\) span a hyperplane in W. The singular map on W has exactly that kernel by §4 and is nonzero since \(\dim_k W=5\). Applying it to the vector \(w(S)\) of (5) gives, up to a fixed nonzero factor, the determinant of the restrictions of the four \(\lambda_q\) to this hyperplane. To see this, extend \(B_1,\ldots,B_4\) by a fifth vector and take the last coordinate in that basis. Formula (5) now gives (8).

**\(d=3\).** Again both ordinary groups are generated by points. This time \(W=\langle B_1,\ldots,B_4\rangle\). Change the first basis by a fixed invertible matrix so \(A_1,A_2,A_3\) form a basis of the strict subgroup and \(A_4\) has nonzero localization over p. The resulting constant determinant is absorbed into \(C_p\). Write \(S=(q_1,\ldots,q_4)\), and let \(m_i\) be the minor of the first three columns of the first matrix with row i deleted. The projected valuation coefficient of \(\kappa_S\) at \(q_i\) is, by (3) and (5),
\[
          t_i=\lambda_{q_i}(\kappa_{S-q_i})
                     =\gamma' m_i(-1)^{4-i}D_-(S)              \tag{9}
\]
for a fixed nonzero \(\gamma'\). Here we order the three remaining rows as in S and place the omitted functional last.

Apply the global reciprocity law to \(A_4\cup z_S\), and also to every k-multiple of \(A_4\). Outside p and S the local pairing is zero by orthogonality. At \(q_i\), pairing the unramified class \(yA_4\) with \(z_S\) evaluates its Frobenius on the local valuation, giving
\[
      \pm|\Delta|^{-1}\operatorname{Tr}_{k/\mathbf F_p}
                  \big(y\,a_{q_i}(A_4)t_i\big),\qquad y\in k ,
\]
with a common sign fixed by the cup convention. Indeed pairing the Frobenius value \(y\,a_{q_i}(A_4)v_0\) with \(z_S\) multiplies the projected valuation vector by \(y\,a_{q_i}(A_4)\) in (7). Its coordinate at Q is the displayed trace divided by \(|\Delta|\). The local invariant of an unramified character cupped with a multiplicative Kummer class is the Frobenius value times the valuation, with no extra residue index since q splits in F. See [Milne, Class Field Theory, III.4](https://www.jmilne.org/math/CourseNotes/CFT.pdf). The pairing over p with all \(yA_4\) identifies the singular line with k by trace duality because \(A_4\) spans the ordinary line there. Thus, up to a common nonzero scalar, its coordinate on \(z_S\) is
\[
          \sum_i a_{q_i}(A_4)t_i
             =\gamma' D_+(S)D_-(S)
\]
by expansion along the last column. This proves (8). In particular the evaluation at p alone detects the nonzero divisor case as well.

## 6. Pairing the two primes over each rational prime

Take S as in §1. Each pair of rows above a rational prime \(\ell\) in either determinant is an invertible k-linear change of the two \(\mathbf F_p\)-coordinates of point localization, after extension of scalars to k. To see this, first choose primes upstairs in M that are exchanged by complex conjugation. Because the four points are rational, their restricted p-Kummer cocycles at the two Frobenius elements are related by complex conjugation on \(E[p]\). In the split case this interchanges the two CM lines. The two projections onto the same line, taken at the conjugate primes, therefore give independent coordinates. In the inert case identify \(E[p]\) with k. Conjugation has the form \(x\mapsto u x^p\) for some nonzero u, so the two coordinate rows are invertible over k on an \(\mathbf F_p\)-basis \(1,\theta\) by \(\theta^p-\theta\ne0\). This applies to the dual projection as well, including a possible reversal of the two embeddings of k. Changing the prime representative merely rescales each row by a unit. Good reduction and unramified Kummer identify the rational localization coordinates with the finite-field point map, since all p-torsion is rational in the residue field. Consequently
\[
     D_+(S)D_-(S)=u(S)\det(L_{\ell_1,\ell_2})^2,\quad
                           u(S)\in k^\times,
\]
in any chosen target bases, with a factor independent of the point columns. This proves (1).

For the density assertion, the four independent rational p-Kummer cocycles have joint image \(E[p]^4\) over M. This is the F32 argument, also used in F37 records/tame37 §1. Briefly, the residual group has order prime to p and V over \(\mathbf Q\) in that argument means the full absolutely irreducible two-dimensional representation \(E[p]\). Over K the two characters after scalar extension are distinct by inertia and conjugation interchanges them. The restricted classes are independent by inflation-restriction. A proper submodule of \(E[p]^4\) would be annihilated by a nonzero linear combination of the four projections, since the endomorphism ring of the rational residual representation is \(\mathbf F_p\).

For a fixed finite set of p, adjoining all the division fields M preserves each such joint image. The compositum is abelian over K, hence any intersection quotient over an individual M has trivial action by \(\operatorname{Gal}(M/K)\). No nonzero quotient of the vector module has this property, for example by the action of \(-1\) in the CM image. In the split case the two inertia groups at p independently generate the two scalar factors, since each is full on one factor and trivial on the other. For inert p use the single full Cartan. The remaining joint p-groups at different p give a direct product by coprimality.

Chebotarev now gives, conditional on splitting, uniform independent \(2\times4\) point matrices for different sampled primes, for the rank events under consideration. A change of Frobenius representative multiplies a block on the left by an invertible matrix, preserving every such event. Equivalently average over elements with class-invariant events, using the product distribution for independent draws. The collision probability tends to zero. Stacking two blocks gives a uniform square matrix, with invertibility probability \(\prod_{j=1}^4(1-p^{-j})\). This proves (2), and also proves existence of test pairs irrespective of support.

For three draws the first block fails full row rank with probability at most \(p^{-4}+p^{-3}\). Given full rank, the two further blocks project independently to the quotient of dimension two. Each fails to span with probability at most \(p^{-1}+p^{-2}\). Thus failure to find an invertible pair costs at most
\[
              p^{-4}+p^{-3}+(p^{-1}+p^{-2})^2<2p^{-2}.
\]
The union bound over a finite set in range is less than \(2\sum_{n\ge1987}n^{-2}<2/1986\). This proves the stated classification guarantee, taking the same cutoff for all three draws. It does not require an independence hypothesis between the point rank and the derivative.

## 7. A normalized arithmetic average and what remains for J

For real \(Y\ge1987\) take the finite set of primes \(1987\le p\le Y\). Choose two rational primes up to X split in all the corresponding division fields, excluding the bad places and the coefficient primes. Let \(D(Y)\) be the limiting probability, as X increases with Y fixed, that the **local** test of (1) succeeds simultaneously at every p. The product distribution in §6 gives the exact identity
\[
 D(Y)=
 \mathbf1_{\Sha[p]=0\ (1987\le p\le Y)}
      \prod_{1987\le p\le Y}\prod_{j=1}^4 (1-p^{-j}).           \tag{10}
\]
Thus a positive fixed lower bound independent of Y on the unnormalized two-prime probability would be false even with trivial support. With the inherited smaller-prime exclusions, Mertens' product theorem instead gives
\[
 \lim_{Y\to\infty}(\log Y)D(Y)
 =
 \mathbf1_{\Sha=0}\,
 \frac{e^{-\gamma_{\rm Euler}}}{\prod_{p<1987}(1-p^{-1})}
           \prod_{p\ge1987}\prod_{j=2}^4(1-p^{-j}).
\]
The product on the right is strictly positive without its indicator. Every nonzero torsion group has nonzero p-torsion for at least one prime. Thus this assertion uses no base finiteness. Alternatively one may retain a constant threshold with the three sampled rational primes by allowing the successful pair to vary with p. Its limiting probability at each Y exceeds \(1-2/1986\) when there is no support through Y, and is zero otherwise.

By F40 Steps 1–5 and 20 the target \(\limsup J>0.30\) is equivalent to order four and trivial group. Indeed on that branch the limit exceeds \(1-5.1\cdot10^{-1207}\) by the real window and \(e^{-x}\ge1-x\). Off it F40 gives either at most \((2/5)^{4/3}<0.30\) or at most \(e^{-29.9}\). Consequently **on analytic order four**, positivity of the normalized limit in (10) is equivalent to the requested strict inequality. The external rank-equality claim, if imported, would give the order condition. Neither that claim nor external finiteness bounds the first support prime from above. I have no independent lower bound on the left side of (10) at scale \(1/\log Y\). In particular, it would be circular to apply the random point-matrix estimate in §6 directly to the singular classes, ignoring \(C_p\) in (8).

## 8. Finite steps for Lean and limitations

* For \(p\ge1987\), clearing denominators in the three-prime estimate gives \(p^2+3p+2<2p^2\). The two-prime complement can be checked against the exact product of the four pivot probabilities.
* For \(u,v,w\) in a field of odd characteristic, \(uv\ne0\) and \(uv\,w^2=0\) imply \(w=0\). This is the scalar part of (1), not an assertion that the unknown \(C_p\) is nonzero.
* The d=3 expansion in (9) uses the signs \(-,+,-,+\) on the four deleted-row minors. The finite matrix identity is the cofactor expansion along the fourth column multiplied by the determinant of the second matrix.
* The analytic input of F40 and the CM, reciprocity, descent and Chebotarev inputs do not follow from these finite checks. The primary advance here is a deterministic local criterion with first-level splitting only, plus the determinant and classification laws. The decisive all-prime nonvanishing assertion remains open.

## 9. The local test is a first-order congruence on one unprojected unit

This gives a simpler form of (1). Write \(F_S=F(S)\) in F40's notation at precision one. In the completion at **any one** prime over \(\mathfrak p\), let \(Q_0\) be the residue-field size and t a uniformizer from the formal parameter of a nonzero \(\pi\)-torsion point. Form the ordinary, unprojected Robert unit
\[
                         u=\alpha_S^{D_S}
\]
with the operators of F40 §4. Then
\[
     \boxed{\quad \operatorname{loc}^{\rm sing}_p z_S\ne0
       \quad\Longleftrightarrow\quad
              u^{Q_0-1}\not\equiv1\pmod{t^2}.\quad}               \tag{11}
\]
In particular no global extraction of roots, descent computation, class-group exponent, local pairing evaluation or high precision in the torsion field is required for the final check.

Put \(B=K_{\mathfrak p}\), \(L=F_{\mathfrak P}\) for the unique prime over \(\mathfrak p\). By F40, L/B is totally tamely ramified of degree \(N-1\), residue field k. The map
\[
      x\longmapsto (x^{N-1}-1)/t\bmod t
\]
on units is multiplicative-to-additive and kills p-th powers of units. Indeed \(p\) is divisible by t and \(v_L(p)=N-1\). On \(1+t\mathcal O_L\) this induces a nonzero scalar times the usual first coordinate modulo \(t^2\). The \(\Delta\)-action on this coordinate is the torsion character, since \([a](t)\equiv at\bmod t^2\) for each Gaussian endomorphism and \(\Delta\) acts on the chosen torsion point by those scalars. Hence e acts as the identity here. The e-component of \(L^\times/L^{\times p}\) has unit representatives because the valuation target is trivial as a representation and e is nontrivial. We obtain a nonzero k-linear functional on this component, which identifies with \(H^1(B,V^*)\) by the local version of (7).

In the split case \(H^1_f(B,V^*)=0\) by the étale conjugate isogeny and the nonanomalous point count in F40. In the inert case \(V^*\simeq E[p]\). We show directly that **every ordinary local class has zero first coordinate**. Write \(Q\) for a p-division point of a representative P in the formal group over B. Such a representative exists since the reduction group over \(\mathbf F_{p^2}\) has order \((p+1)^2\). A nonzero ordinary class has a representative with parameter of valuation exactly one in B, by the formal logarithm on the maximal ideal of the unramified field B. Supersingularity makes all division points formal. Write \(b\) for the parameter of Q. In \([p](X)\), the coefficient of \(X^{p^2}\) is a unit and all lower coefficients are divisible by p. The equation \([p](b)=t(P)\) thus gives \(v_B(b)=1/p^2\). Consequently \(J=L(Q)\) has degree at least \(p^2\) over L by the valuation denominator \(v_L(b)=(p^2-1)/p^2\), and at most \(p^2\) by the division torsor. The extension is totally ramified and Galois since all p-torsion is rational over L. In normalized valuations on J one has
\[
         v_J(t)=p^2,\qquad v_J(b)=p^2-1,\qquad
         v_J(\sigma b-b)=p^2\quad(1\ne\sigma\in\operatorname{Gal}(J/L)).
\]
The last identity uses the formal group law for addition of a nonzero p-torsion point, whose parameter is a uniformizer of L. In particular \(t/b\) is a uniformizer of J and \(v_J(\sigma(t/b)-t/b)=2\). Its Eisenstein polynomial generates the different by its derivative, giving different exponent \(2(p^2-1)\) for J/L.

Evaluation of this Kummer class at \(v_0\) becomes zero over J since Q is defined there. If its first coordinate were nonzero for a unit representative x, then \(y=x^{N-1}\) would satisfy \(v_L(y-1)=1\). Hence \((1+X)^p-y\) is Eisenstein and has a root in J by the vanishing of the Kummer class there. The resulting degree-p intermediate extension has different exponent \(p(p^2-1)\), by the derivative \(p(1+X)^{p-1}\). Transitivity of differents would force different exponent at least \(p^2(p^2-1)\) for J/L, impossible. The zero ordinary class already has zero first coordinate.

It follows by dimension that in both cases the kernel of the nonzero functional is exactly the ordinary condition. The singular contribution at a distinct conjugate prime above p is zero by the duality computation in §4. Finally \(F_S/F\) is unramified at \(\mathfrak P\) and the full \(\Delta\) acts as inertia over B on each completion, since the added factors over K are unramified there. The first-coordinate test on L extends injectively on its values to the completion of \(F_S\): if the residue degree is b, then raising \(x^{N-1}\) to \(1+N+\cdots+N^{b-1}\) multiplies the first coordinate by 1 in the residue field. In particular this does not cost a factor b when p divides b. The action on the new first-coordinate space is still multiplication by the torsion character, so e acts identically. By definition of descent the class of the e-projection of u agrees with the restriction of the descended class modulo p-th powers, which have zero first coefficient. This proves (11).

Combining (11) with §6, at a pair with full point rank the missing all-p assertion is that this explicit first coefficient never vanishes. The local different argument identifies precisely the coordinate that must be bounded. It does not force it to be nonzero.
