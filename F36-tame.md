# F36. What the first nonzero modular-symbol term determines

## Scope and results

Take \(E:y^2=x^3-7585x\), \(p\ge103\), \(V=E[p]\), \(S=\mathrm{Sel}_p(E/\mathbf Q)\), \(s=\dim_{\mathbf F_p} S\), and \(d=s-4=\dim_{\mathbf F_p}\Sha(E/\mathbf Q)[p]\). A regular auxiliary prime q is good, congruent to one modulo p, with \(p\nmid \#E(\mathbf F_q)\). One can restrict the following prime selections to \(q\equiv3\bmod4\).

On the F33 obstruction and CM inputs specified below I obtain the following.

1. The first-term determinant identity holds in the **integral augmentation quotient** of every finite elementary abelian group of regular character directions, with **no bound on s relative to p**. The coefficient of p has weight \(p-1\) when multiplying a positive-degree monomial. Omitting it would lose information at large s.
2. For distinct regular primes \(q_i\) choose nonzero logarithms \(\lambda_i:(\mathbf Z/q_i)^\times\to\mathbf F_p\). With \(m=\prod_{i=1}^t q_i\), form the mixed moment
\[
   J(q_1,\ldots,q_t)=\sum_{a\bmod m}^{\times}
       \frac{\Re I(a/m)}{\Omega}\prod_{i=1}^t\lambda_i(a)\pmod p.
\]
Then
\[
        \boxed{\quad \min\{t\ge1:J(q_1,\ldots,q_t)\ne0
               \text{ for some such list}\}=4+d.\quad}                \tag{1}
\]
Only first powers of the individual logarithms are needed. There is no factorial, even if \(s\ge p\). The associated multilinear form at degree s also recovers the ranks of the full obstruction matrices.
3. Let \(P_q\) be F31's order-p primitive norm at q, with \(v_p(0)=\infty\). The binary event that \(v_p(P_q)\) attains its minimum on the regular primes has a **smallest** finite Galois field over the residual field \(M=\mathbf Q(V)\) which determines it by Frobenius. The competing fields need only be finite Galois over \(\mathbf Q\). They need not be assumed to contain M. The degree of the smallest field over M is exactly
\[
                      p^{2s+s(s+1)/2}.                               \tag{2}
\]
In fact every Frobenius rule on a field in this class omitting the smallest field makes errors on a relative density of at least
\[
                \eta_p=\frac1p\left(1-\frac{2p}{p^2-1}\right).       \tag{3}
\]
This is a restriction on approximate rules as well as exact ones. It persists on the inert progression. Under the parity input, absence of p-support is equivalent to the existence of a rule with error strictly less than (3) on a field F with \(v_p([F:\mathbf Q])<33\). In the absence case an exponent of 18 suffices.

4. There is also a sharp criterion which does not require knowing the true minimum. Condition q on the nonsingularity test using the four point classes. The largest limiting atom of \(v_p(P_q)\) is
\[
             \prod_{i=1}^{\lceil d/2\rceil}(1-p^{1-2i}).
\]
Thus a proportion strictly greater than \(1-1/p\) at **any** fixed valuation suffices for absence of support. The unknown valuation need not be specified in advance. The precise sense of this limit is given in §7.

These arithmetic reductions leave absence of support open. In particular the binary event in (2) refers to the true minimum, not to the fixed event \(v_p(P_q)=4\). The latter could be identically false. No assumption of base finiteness, real order four or a leading-term formula is made.

## 1. Inherited inputs and notation

The saturated rank-four basis, rational torsion of order two, and Kummer sequence give \(s=4+d\). The parity argument of F32 Step 1 makes s even. Parity is used only in the thresholds involving 33 and the count of possible ranks. The uncentered coefficients \(b_m(a)=\Re I(a/m)/\Omega\) are taken with opposite residues paired before reduction, as in the F31 period grid. In particular all the sums below are p-integral. Use the central vanishing \(I(0)=0\) from F31 and its Hecke trace, so the uncentered augmentation is zero exactly.

The arithmetic inputs used from F32 Steps 2, 4–9 and F33 Steps 26–28 (including the proof in F35/history/F33/records/tame.md) are as follows.

- For a finite list of distinct regular primes there is a symmetric obstruction matrix \(H_i=H(\lambda_i)\) on a fixed basis of S, linear in combinations of those directions. At a nonzero combination x, take the primitive evaluation \(\theta_x\) at the exact conductor of the combination, using the fixed primitive root \(\zeta=\zeta_p\). With \(\pi=\zeta-1\), normalized by \(v_\pi(\pi)=1\), one has
\[
 v_\pi(\theta_x)=v_p(P_x)\ge s,\qquad
 v_\pi(\theta_x)=s\quad\Longleftrightarrow\quad
                  \det\Big(\sum_i x_i H_i\Big)\ne0.                  \tag{4}
\]
Indeed the norm valuation equals the uniformizer valuation by total ramification. In the arithmetic proof the lift image from the second layer of the trace kernel to the first equals the kernel of the obstruction. Invertibility first kills rational rank and makes the auxiliary primary group finite and killed by T. Only then is the rank-zero converse used on the CM constituents. When the norm is nonzero the auxiliary rank-zero formula and the two layers give a lower bound \(s+\dim\ker H\) for its valuation. A zero norm is treated separately. None of these implications uses the order of the base group.
- By F33's governing cocycles, any prescribed nonzero symmetric matrix occurs up to scaling at infinitely many inert regular primes. The full vector projection over M follows from absolute irreducibility, prime-to-p residual order and independence of the classes. A derivation of the precise field used here is in §5. Thus independent spanning directions can be adjoined, avoiding any given finite list.
- The optional conductor \(p^2\) may be included once in the augmentation argument on the additional mixed-linearity and trace inputs of F35 Steps 21–25, records/tame.md and referee/check-tame.md. It is unnecessary for (1)–(3).

The external results behind these inputs include [Milne, Arithmetic Duality Theorems, I.4.10](https://www.jmilne.org/math/Books/ADTnot.pdf) for Poitou–Tate, [Burungale–Tian, Theorem 3.1](https://arxiv.org/pdf/2506.03465) for the CM newform converse and [Burungale–Flach, Theorem 1.2 and Corollary 7](https://arxiv.org/pdf/2206.09874) for the rank-zero CM argument with F32's descent and volume calculation. For reciprocity and Chebotarev see [Milne, Class Field Theory](https://www.jmilne.org/math/CourseNotes/CFT.pdf). The proof below treats (4) and the F33 cochain model as paper inputs. It does not claim a new proof of those comparisons.

## 2. An integral detection lemma

Let \(G=(C_p)^n\), with generators \(\gamma_i\), let \(R=\mathbf Z_p[G]\), \(I=\ker(R\to\mathbf Z_p)\), \(T_i=\gamma_i-1\). Every \(f\in I\) is uniquely
\[
         f=\sum_{0\le e_i\le p-1,\ |e|>0} c_e T^e .
\]
This follows by triangular change of basis. For x in \(\mathbf F_p^n\), evaluate \(\gamma_i\mapsto\zeta^{x_i}\), writing \(f(x)\) for the value. Then
\[
  \max\{k:f\in I^k\}=\min_x v_\pi(f(x))
      =\min_e\bigl(|e|+(p-1)v_p(c_e)\bigr),                         \tag{5}
\]
with infinite order for zero. When \(f\in I^s\), the function \(\pi^{-s}f(x)\bmod\pi\) is a polynomial function of total degree at most s. Its unique reduced polynomial, with every individual degree below p, is
\[
   \sum_{|e|+(p-1)v_p(c_e)=s}
       (-1)^{v_p(c_e)}
       \overline{p^{-v_p(c_e)}c_e}\, x^e.                          \tag{6}
\]
In particular the evaluations jointly inject \(I^s/I^{s+1}\) into functions to \(\mathbf F_p\).

For a proof, expand \((1+T_i)^p=1\). This gives
\[
  pT_i\left(1+\sum_{j=2}^{p-1}\frac{\binom pj}{p}T_i^{j-1}\right)
          =-T_i^p.
\]
The parenthesis is a unit, since modulo p the augmentation ideal is nilpotent and R is p-adically complete. Therefore \(pI^a\subset I^{a+p-1}\) for every \(a\ge1\) by applying the identity to one factor. In particular f belongs to the power on the right of (5). Each evaluation sends I into \((\pi)\). Also \(T_i(x)/\pi\equiv x_i\) and \(p/\pi^{p-1}\equiv-1\bmod\pi\), the latter by the same relation at \(T_i=\pi\). At the smallest weight these give precisely (6). A nonempty sum here cannot vanish identically since its monomials are distinct with individual degrees less than p. Apply the univariate root bound successively. This proves (5) and then (6), including the zero initial function.

The positive-degree condition is essential in the argument with \(pT_i\). For instance \(pT_i\) has initial degree p, detected by a linear function \(-x_i\). Looking only at bounded-exponent terms of ordinary degree p would miss that coefficient.

## 3. Determinant identity at every Selmer dimension

Let the regular character factors be indexed by i. Put \(u_i=a_{q_i}-2\bmod p\), or \(u_i=(a_p-1)^2\) at the optional conductor \(p^2\). All are units. Let \(m\) be the product of the conductor factors. In the ring of §2 use
\[
       \Theta_m=\sum_{a\bmod m}^\times b_m(a)
                    \prod_i\gamma_i^{\lambda_i(a)}.
\]
It is in I by §1. On omitting q in a character evaluation its projection supplies the multiplier
\[
     a_q-\chi(q)-\chi(q)^{-1}
\]
where \(\chi\) is the remaining multiplicative character. The optional omitted \(p^2\) supplies
\[
       a_p^2-p+1-a_p(\chi(p)+\chi(p)^{-1}).
\]
These follow by one or two Hecke traces with the nonunit lifts subtracted, as in F33 Step 29. The multipliers reduce to the corresponding \(u_i\) modulo \(\pi\). Thus (4) at exact conductor gives the bound at every x, and after dividing by \(\prod_i u_i\) the initial function restricts compatibly to every sublist. At the zero vector use the exact augmentation. In particular \(\Theta_m\in I^s\).

There is a common \(D_{p,S}\in\mathbf F_p^\times\) for this basis of S such that
\[
 \boxed{
    \Theta_m \equiv D_{p,S}\Big(\prod_i u_i\Big)
                     \det\Big(\sum_i T_i H_i\Big)
                     \pmod {I^{s+1}}.}                              \tag{7}
\]
Coefficients in \(\mathbf F_p\) are lifted arbitrarily since \(pI^s\subset I^{s+1}\). Here \(D_{p,S}\) concerns the full degree s. When \(s=4\) it is the F33 scalar in the same conventions. When \(s>4\) the F33 fourth-degree scalar is zero whereas \(D_{p,S}\ne0\).

To prove (7), adjoin enough tame anchors for the map \(x\mapsto\sum_i x_i H_i\) to be onto the symmetric matrices. Choose coordinates \((B,y)\) on the domain for this map and its kernel. By (5)–(6) the normalized initial function F, divided by \(\prod_i u_i\), has total degree at most s. By (4) it vanishes precisely when B is singular. For any \(U\in\mathrm{GL}_s(\mathbf F_p)\), restrict to \(B=U\operatorname{diag}(t_i)U^t\). **Reduce the polynomial after this linear substitution**, using \(z^p=z\) in each variable, including the y coordinates. The total degree cannot increase. Each coordinate hyperplane \(t_i=0\) gives the zero function and therefore the zero reduced polynomial. Every surviving monomial is divisible by all s coordinates. Hence the restriction equals a nonzero constant times \(\det B\), independent of y, even for \(s\ge p\).

Those constants agree. Bases admitting a common invertible diagonal form have equal constants. Scalings and permutations suffice along with two-column changes by invertible matrices \(\left(\begin{smallmatrix}a&b\\ c&d\end{smallmatrix}\right)\) with all entries nonzero. For the latter, new weights \((bd,-ac)\) give old mixed entry zero and old diagonal \((ab(ad-bc),-cd(ad-bc))\). For the shear \(S_t=\left(\begin{smallmatrix}1&t\\0&1\end{smallmatrix}\right)\), factor it as \(A(A^{-1}S_t)\) with \(A=\left(\begin{smallmatrix}b&d\\1&1\end{smallmatrix}\right)\) for distinct b,d outside \(\{0,t\}\). Both factors have all entries nonzero. These operations generate by elimination. Every symmetric matrix is diagonalizable by congruence over the odd field, so the functions agree everywhere. Restriction back to the original anchors fixes the scalar for all finite enlargements. Finally the determinant on the right of (7) gives exactly this initial function on evaluation. Injectivity from (5) proves (7) in the stated integral quotient. No equality of unreduced high-degree polynomials has been inferred.

## 4. First-power moments and recovery by contraction

The coefficient of \(T_1\cdots T_t\) in the bounded-exponent expansion of \(\Theta_m\), reduced modulo p, is exactly J of (1). If \(t<s\) it is zero by (5). For \(t=s\), (7) gives
\[
    J(q_1,\ldots,q_s)=D_{p,S}\Big(\prod_i u_i\Big)
           [x_1\cdots x_s]\det\Big(\sum_i x_i H_i\Big).              \tag{8}
\]
Indeed the monomial has degree s and individual degrees one. No reduction of an exponent at least p in another degree-s term can create it, as that lowers the total degree modulo p. Equivalently one can reduce (7) in \(\mathbf F_p[T_1,\ldots,T_s]/(T_1^p,\ldots,T_s^p)\). Choose s distinct inert primes with \(H_i\) nonzero multiples of the successive diagonal matrix units by §1. The coefficient in (8) is the product of those multiples. This proves (1).

More precisely let X be the free \(\mathbf F_p\)-space of the chosen regular directions over all auxiliary primes, and let \(H:X\to\mathrm{Sym}_s\) be their linear obstruction map. Define \(\mathcal T\) on an ordered s-tuple of individual directions, allowing repetitions, by the mixed moment on the product of the **distinct** conductor factors divided by their distinct omission units. In the summand include a logarithm for every occurrence. Extend multilinearly. Then
\[
 \mathcal T(v_1,\ldots,v_s)
     =D_{p,S}[x_1\cdots x_s]\det\Big(\sum_i x_i H(v_i)\Big).         \tag{9}
\]
To check repeated factors, map the group generator for a repeated prime to the product of the generators for all its occurrences. This ring map preserves the augmentation filtration. On the degree-one quotient its T maps to the sum of the corresponding T variables. Thus (7) permits the same squarefree extraction, proving (9). This argument is valid also when a multiplicity reaches p, in which case the corresponding polarized coefficient vanishes by permutation of equal slots.

The radical of \(\mathcal T\), in a single slot against arbitrary remaining slots, is exactly \(\ker H\). If \(H(v)\ne0\) choose a vector w with \(w^tH(v)w\ne0\) by polarization. In a basis starting with w, use the other diagonal units in the remaining slots, available by surjectivity of H. The squarefree coefficient is nonzero. Similarly the condition
\[
             \mathcal T(v,v,v_3,\ldots,v_s)=0
                  \quad\text{for every }v_3,\ldots,v_s
\]
is equivalent to \(\operatorname{rank}H(v)\le1\). Rank at most one makes the determinant affine in the sum of the two scalar variables. At rank at least two choose a congruence basis where the first two diagonal entries are nonzero and the matrix is diagonal. Fill the remaining slots with the other diagonal units. The coefficient contains twice the product of the first two entries, times a nonzero basis factor. Since p is odd it survives. Consequently the quotient by the radical has dimension \(s(s+1)/2\), and the rank of any direction is the minimum number of these rank-at-most-one classes summing to its class. This follows from rank subadditivity and diagonalization. This is recovery from the full collection of mixed moments. A finite sample cannot be presumed to span that quotient.

## 5. Removing the extra radical field from the distribution argument

Here and in §6 use only regular tame primes. I spell out the field depending on the full S, since a bound solely for the field of the four point classes would not suffice for (2). Identify \(\mu_p\) additively by \(\zeta\). Use F33's chosen cocycles of a basis, and the symmetric cochains before the correction to the ordered cup. The corresponding triples \((g,u,z)\) have multiplication
\[
  (g,u,z)(g',u',z')=
      (gg',u+gu',z+\det(g)z'-B(u,gu')),
 \qquad
 B_{ij}(v,w)=\frac{e(v_i,w_j)+e(v_j,w_i)}2 ,
\]
where e is the Weil form, \(u\in V^s\) and \(z\in\mathrm{Sym}_s(\mathbf F_p)\). The cochains can be taken unramified outside \(pN\) by F33. For any regular q, \(1-g\) is invertible for its Frobenius. The full vector projection permits conjugation by an element of the residual kernel so that \(u=0\). At such a representative normalize the logarithm by
\[
           \zeta^{\lambda_q(a)}\equiv a^{(q-1)/p}\pmod{\mathfrak q}
\]
at the chosen prime above q. The local cocycles at q vanish, since they vanish on inertia and Frobenius. The contribution at q is \(\epsilon z\) for a fixed nonzero scalar \(\epsilon\), by the F33 local reciprocity calculation. The ordered correction to the primitive is zero here. All other good places away from p have zero contribution.

At each old finite place \(\ell\mid pN\) the local character is unramified. On this one-dimensional line of characters the old contribution is linear, by the F33 lift rescaling rule. Symmetry follows since the local pairing on two Kummer lifts has zero invariant, by the same local symmetry proof as in F33. At a bad prime both classes vanish in cohomology, and at p one may use the two-dimensional Kummer argument of F35. The contribution is therefore \(D_\ell\lambda_q(\ell)\) for a symmetric matrix \(D_\ell\) fixed independently of q. A uniform convention on Frobenius is absorbed in \(D_\ell\). There is no archimedean contribution. The old embeddings for localization are fixed throughout.

For \(\kappa_\ell\) the global multiplicative Kummer cocycle of \(\ell\), its arithmetic Frobenius value at q is precisely \(\lambda_q(\ell)\) by reduction of \(\ell^{1/p}\). Replace the symmetric cochain coordinate globally by
\[
                   z^*=z+\epsilon^{-1}\sum_{\ell\mid pN}
                                      D_\ell\kappa_\ell.
\]
This is a recoding of the Frobenius data, keeping the original obstruction fixed. Adding these cocycles preserves the multiplication law because they transform with the determinant character. On Frobenius with vector coordinate killed we have
\[
                              H(\lambda_q)=\epsilon z^*.             \tag{10}
\]
No extra radical coordinates are needed. For comparison the F33 construction separately retained each radical and used translations fixing them.

Let L be the finite Galois field cut out by the adjusted triples. Over M the vector projection is all \(V^s\). The commutator of two lifts of vectors v,w has central coordinate \(-2B(v,w)\). These span every symmetric matrix by using a symplectic pair in one or two positions. Hence the group over M consists of all vector and central coordinates, proving the degree in (2) for this field. A conjugation killing the vector can be performed inside this group and does not depend on the central coordinate. It respects translations in that coordinate whenever \(\det g=1\). More explicitly conjugation by a vector b changes u to \(u+(1-g)b\). At \(b=-(1-g)^{-1}u\) the new central coordinate is
\[
                           Z=z^*+B((1-g)^{-1}u,u).
\]
The conjugating central coordinate cancels because \(\det g=1\). A different choice of prime over q simply rescales the character and the obstruction by a nonzero scalar. Consequently the predicate \(\det Z\ne0\) is a class function on the permitted residual set.

The progression of inert primes is a condition on the residual action as \(\mathbf Q(i)\subset M\). Indeed a Galois element acting trivially on V cannot conjugate i to \(-i\) on V since p is odd. Also \(\mu_p\subset M\) by the Weil pairing. The progression is nonempty by Dirichlet and regular by \(a_q=0\). At any fixed permitted g and u, Z varies uniformly among symmetric matrices as \(z^*\) varies. Chebotarev thus proves the spanning assertion in §1 and shows that the minimum is s by (4). It also gives the binary event as a Frobenius rule on L.

## 6. Minimality with a quantitative error bound

For any finite Galois field F over \(\mathbf Q\), call a rule on F a Boolean function of the Frobenius conjugacy class in \(\mathrm{Gal}(F/\mathbf Q)\). Compare it with the event of §5 on regular q, omitting the finitely many ramified primes. Relative natural densities exist by Chebotarev in LF. Suppose \(L\not\subset F\). Then
\[
                  J=\mathrm{Gal}(L/L\cap F)
\]
is a nontrivial normal subgroup of \(\mathrm{Gal}(L/\mathbf Q)\). It contains a nonzero pure central element C of the group over M. Indeed if an element of J has nonidentity residual coordinate g, commute it with a vector lift of u with \((g-1)u\ne0\), possible by faithfulness of the residual action on \(V^s\). The resulting element of J lies over M with a nonzero vector coordinate. Given any such element with vector v, commuting with a vector lift paired nontrivially at a nonzero coordinate of v gives the desired pure central element. If every element of J already has both trivial residual and zero vector coordinates, any nonidentity one works. This step avoids assuming independence of F and L.

Lift C to \(\mathrm{Gal}(LF/F)\), possible by the compositum restriction isomorphism. Left translation by this lift preserves the residual element and the prediction on F while sending Z to \(Z+C\). Work with the uniform counting measure on group elements in the permitted residual set. This is the measure for class functions in Chebotarev. The translation itself need not be a map of conjugacy classes. The triangle inequality for Boolean disagreement gives
\[
  2\Pr(\text{rule errs})\ \ge \Pr\big({\bf1}_{\det Z\ne0}\ne{\bf1}_{\det(Z+C)\ne0}\big)
   = 2\Pr(\det Z=0,\ \det(Z+C)\ne0),                                  \tag{11}
\]
using the equal marginals. The projected Z is uniform because restriction onto the group of L is surjective with equal-sized fibers.

Here is a bound for the last probability independent of s. For a uniform symmetric k-by-k matrix the chance of singularity is at most
\[
              \frac{p^k-1}{p-1}\,p^{-k}\le\frac1{p-1}
\]
by testing kernel lines. A slightly sharper bound \(p/(p^2-1)\) follows from the exact recurrence of F33
\[
 d_k=(1-p^{-1})d_{k-1}+p^{-1}(1-p^{1-k})d_{k-2}
    =\prod_{i=1}^{\lceil k/2\rceil}(1-p^{1-2i}),
\]
for nonsingularity with \(d_0=1,d_1=1-1/p\). For the recurrence pivot first on a nonzero upper-left entry, otherwise on a nonzero off-diagonal entry in its row. The remaining symmetric block after elimination is uniform. Substitution of the product proves the formula, and summing the geometric losses proves the sharper bound.

There are at least \(p^{s-1}\) lines \(\langle w\rangle\) outside \(\ker C\). At each, \(Zw=0\) has probability \(p^{-s}\), and conditional on this the complement block in a basis starting with w is uniform symmetric. With probability \(d_{s-1}\), the kernel of Z is exactly that line. In \(Z+C\) the first column is fixed nonzero and the remaining symmetric block is uniform. Its nonsingularity probability is \(d_{s-1}\) for a nonzero first entry, otherwise \(d_{s-2}\) by the two-dimensional pivot. The two successes need not be independent. The union bound gives joint probability at least \(1-2p/(p^2-1)\). The events with those exact kernel lines are disjoint. Summing and using (11) proves (3).

Thus the field of every exact rule, even up to a relative density zero exception, must contain L. As L itself gives an exact rule, it is the unique smallest such field. Its degree recovers s exactly via (2), since \([M:\mathbf Q]\) is prime to p by the CM Cartan normalizer argument of F32 Step 2. In particular \(s=4\) gives exponent 18 and \(s\ge6\) gives exponent at least 33. This proves the stated strict-degree criterion with error threshold (3). Without parity one could instead use exponent 25 from \(s=5\).

The order in (3) is close to the largest possible uniform threshold. Predicting minimum attainment at every prime, with no auxiliary data, has error \(1-d_s\) between \(1/p\) and \(p/(p^2-1)\).

## 7. A sharp concentration test with no unknown minimum

Use the subfield \(L_0\) of the adjusted triples retaining the four point coordinates and their ten central entries. It has degree \(p^{18}\) over M irrespective of d. The old-place adjustment for these entries only needs the point cocycles and their own primitives. One may start with the doubled point classes in F34 and their polarized primitives, using F34–35 for vanishing of the old contributions if desired. When \(d=0\), \(L_0=L\). When \(d>0\), \([L:L_0]=p^{d(d+13)/2}\), and every rule on \(L_0\) has the stated error. More specifically, conditional on invertibility of the four-point block of Z, the remaining Schur complement is uniform symmetric of size d. Hence the conditional relative density of minimum attainment is exactly \(d_d\), including \(d_0=1\). This follows by fixing the off-diagonal block and translating the independent bottom-right block. Full rank of the point block does not itself determine the full Schur complement.

Here is a formulation needing neither the value of s nor a full-field rule. Take the regular q, or the inert subfamily, for which the four-point matrix is nonsingular. This set has positive relative density \(d_4\) by the same translations. Membership is a point calculation on the F34–35 local comparison. For each X, count those primes through X and let \(A_X(k)\) be the fraction of them with \(v_p(P_q)=k\), including \(k=\infty\). The Schur complement calculation gives \(A_X(s)\to d_d>1/2\). Therefore for every sufficiently large X the largest atom is the one at s, even though the distribution at larger valuations is unknown. In particular
\[
         \lim_{X\to\infty}\max_{k\in\mathbf N\cup\{\infty\}} A_X(k)
          = d_d .
\]
No interchange of a limit with an uncontrolled countable supremum is needed. This proves the criterion in the introduction. Its threshold is attained at \(d=2\) if that case occurs. The same conclusion holds on restricting to any one permissible Frobenius conjugacy class in \(L_0\) with the point block invertible. Indeed at each fixed representative of the projected triple the remaining central entries are still uniform, so the Schur complement distribution is unchanged. This is an obstruction to any concentration proof based on point information alone when there are extra Selmer classes.

## 8. Boundary of the result

As algebra checks separate from the curve, I tested the initial-function matrices in (6) for two variables at \(p=3,5\) and every weight \(1\le s<4p\). All had full row rank on the finite grid. For symmetric two-by-two matrices at \(p=3,5,7,11,13\), exhaustive enumeration of the nonzero translations gave minima \(5,19,41,109,155\) for the number of matrices with \(\det Z=0\), \(\det(Z+C)\ne0\), out of \(p^3\) matrices. Each satisfies (3). These elementary tests do not verify (4) or exclude a prime for the marked curve.

The higher mixed moment test in (1) removes a dimension restriction. The field theorem measures the amount of Frobenius information necessary even for the true minimum predicate. Neither establishes an upper bound of \(p^{18}\) on the governing degree without first excluding extra Selmer classes. In particular, a rule predicting the fixed fourth moment to be nonzero is **not** known to approximate the true minimum predicate at the error in (3). At a supported prime the fixed fourth moment vanishes identically and the true minimum is attained very often. Replacing the true predicate by this fixed one would assume the missing conclusion. No bound for the last supported prime, uniform nonvanishing or equality of a nonzero scalar with 4 follows.
