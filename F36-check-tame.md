# F36. Independent cross-check and optimal error on a proper field

## Verdict

The smallest-field claim, quantitative error (3) and integral augmentation argument in tame.md pass my checks **on the inherited F33 obstruction, vector-image and valuation hypotheses**. The optional \(p^2\) conductor requires the F35 ramified comparison and is unnecessary for the field result. There is a sharpening. Let \(d_j=\prod_{i=1}^{\lceil j/2\rceil}(1-p^{1-2i})\) be the nonsingularity probability of a uniform symmetric matrix. The **exact smallest error** over all competing Galois fields F with \(L\not\subset F\) and all their Boolean Frobenius rules is
\[
                        \boxed{\ \frac{d_{s-1}}{p}\ }.                \tag{A}
\]
It holds both on all regular primes and on the inert regular progression. It is attained by forgetting a single rank-one central line. A uniform bound independent of s is \(p^{-1}(1-p/(p^2-1))\), improving (3). The proof in §§1–2 is finite linear algebra and counting after the Chebotarev and governing-field reductions.

## 1. The rank-one line attains the bound

As in tame.md §6 let \(0\ne C\in\operatorname{Sym}_s(\mathbf F_p)\) be a central translation in \(J=\operatorname{Gal}(L/(L\cap F))\). It lifts to \(\operatorname{Gal}(LF/F)\). Every multiple can be applied to a uniform element of the allowed residual set, without changing the prediction on F. Averaging the error of that prediction over these p translates cannot beat the smaller of the two proportions of answers on the line. Thus
\[
 \Pr(\mathrm{error})\ge\mathbb E_Z\min(f(Z),1-f(Z)),\qquad
 f(Z)=p^{-1}\#\{t:\det(Z+tC)=0\},                                  \tag{B}
\]
with Z uniform symmetric. This uses only equal marginals for the shifts. The actual lift can have larger order than p.

If C has rank one, make it \(\operatorname{diag}(c,0,\ldots,0)\) by congruence, \(c\ne0\). The complementary principal block of Z is invertible with probability \(d_{s-1}\). In that case the determinant is a nonconstant affine polynomial in t, giving \(f=1/p\). Otherwise it is constant, so the minimum in (B) is zero. This proves (A) as a lower bound for this case.

For attainment, take F to be the fixed field of the central line \(\mathbf F_p C\) in L for any rank-one C. This field is Galois over \(\mathbf Q\) since conjugation on the relative center acts by scalar determinant. It contains M and has index p in L. Given a residual-allowed element of its quotient group, predict the majority answer over its p lifts. This is a class function because conjugation bijects lift sets and preserves the event. Elsewhere set the prediction to any constant. This rule achieves equality in (B).


## 2. Every missed translation of rank at least two costs more

Write \(r_C=\operatorname{rank}C\ge2\). For fixed distinct \(t_1,t_2,t_3\), the probability of simultaneous singularity is at most
\[
     \frac{3}{p^2(p-1)}+\frac1{(p-1)^3}\le\frac4{(p-1)^3}.           \tag{C}
\]
To prove this choose kernel lines \(v_i\) of \(Z+t_i C\), writing the same symbols for representatives. Prescribing the values of a uniform symmetric Z on k independent vectors has probability at most \(p^{-ks+\binom{k}{2}}\) since one fixes k columns after a congruence change. By symmetry, necessarily \(v_i^t C v_j=0\) for \(i\ne j\) as the \(t_i\) are distinct.

* If a line is in \(\ker C\), then Z kills such a line. This event costs at most \(p^{s-r_C}p^{-s}/(p-1)\) by counting lines. It covers all cases of repeated lines, since a line killed at two shifts is killed by C.
* Otherwise \(v_1,v_2\) are independent. If \(Cv_1,Cv_2\) are proportional, then \(v_1^t C v_1=0\). A nonzero quadratic form in odd characteristic has at most \(2p^{s-1}\) vector zeros by the polynomial root bound, so there are at most \(2p^{s-1}/(p-1)\) choices of the first line. The second lies in \(\langle v_1\rangle+\ker C\) outside \(\ker C\), leaving at most \(p^{s-r_C}\) lines. Ignoring the third condition entirely, the probability here is bounded by \(2p^{-r_C}/(p-1)\) using the two-column cost.
* When \(Cv_1,Cv_2\) are independent, \(v_3\) cannot be in their original vector span \(\langle v_1,v_2\rangle\). Indeed a relation \(v_3=a v_1+b v_2\) would force \(a(t_3-t_1)Cv_1+b(t_3-t_2)Cv_2=0\). The first, second and third lines have at most \(p^s/(p-1),p^{s-1}/(p-1),p^{s-2}/(p-1)\) choices by orthogonality. Multiplying by the three-column cost gives at most \(1/(p-1)^3\).

This proves (C). If \(k=p f(Z)>p/2\), the proportion of distinct ordered shift triples that are all singular is at least
\[
 \frac{k(k-1)(k-2)}{p(p-1)(p-2)}
 \ \ge\ \frac{(p+1)(p-3)}{8p(p-2)}\ \ge\ \frac19
\]
for \(p\ge103\). By averaging (C), \(\Pr(f>1/2)\le36/(p-1)^3\). Therefore the right hand side of (B) satisfies
\[
 \mathbb E\min(f,1-f)
   =1-d_s-\mathbb E(2f-1)_+
   \ge1-d_s-\frac{36}{(p-1)^3}
   >\frac{d_{s-1}}p.
\]
For the strict inequality, \(d_s,d_{s-1}\le1-1/p\) and \(36p^2<(p-1)^3\) suffice. This finishes the proof of (A), without an upper bound on s.

In fact the only equality fields must have \(F\cap L\) equal to the fixed field of a rank-one central line. If J has a nonzero vector over M, commute it with a vector supported at a different coordinate paired nontrivially with that nonzero component. The resulting central matrix has a two-by-two minor with a zero diagonal entry and nonzero off-diagonal, hence rank at least two. Any nonidentity residual element in J first gives such a vector by commutation. Finally two independent symmetric rank-one matrices sum to a rank-two matrix because their image lines are independent. Thus all other nontrivial J yield the strict bound.

For a finite formal check use \(p\ge103\), \(2k\ge p+1\), \(9k(k-1)(k-2)\ge p(p-1)(p-2)\), and \((p-1)^3>36p^2\). The finite matrix count leading to (C) is a separate step.


## 3. Checks of the smallest-field argument and the original bound

The old local contributions are linear in \(\lambda_q(\ell)\) for \(\ell\mid pN\) by F33's one-dimensional unramified calculation. Here the auxiliary conductor is tame. The local symmetry argument, not merely global symmetry, is what permits symmetric matrices \(D_\ell\). The global Kummer cocycle of \(\ell\) transforms by \(\det g\) and is unramified at q. Arithmetic Frobenius gives \(\ell^{(q-1)/p}\) on the radical quotient in the chosen reduction. The cochain correction in tame.md thus records exactly those old contributions. It need not preserve the old central field, but its multiplication law is unchanged. Over M the adjusted triples still surject on vectors. Their commutators realize the entire symmetric center since the commutator is \(-2B\) and the Weil form is nondegenerate. This directly gives degree \(p^{2s+s(s+1)/2}\) over M without additional radical fields.

Conjugation by \((1,b,0)\) changes u to \(u+(1-g)b\) and adds \(-B(b,u)+B(b+u,gb)\) to \(z^*\). At \(b=-(1-g)^{-1}u\), \(b+u=gb\), so the second summand vanishes and the sign in Z is plus. At a chosen vector-zero representative, changing the residual lift conjugates the residual coordinate and scales the center by its determinant character. The central coordinate of the conjugator cancels because the Frobenius determinant is one. Invertibility is therefore conjugacy invariant. The selected residual condition, including optional inertness, is visible over M, since M contains \(\mu_p\) and \(\mathbf Q(i)\). Uniformity survives that restriction.

For a competitor F the group J is normal, and contains the requisite central element by the commutator argument whenever nontrivial. Its lift fixing F exists by the compositum restriction theorem. Chebotarev, e.g. [Milne, Class Field Theory](https://www.jmilne.org/math/CourseNotes/CFT.pdf), counts group elements for the class predicates, with no claim that translation itself acts on conjugacy classes. Thus (11) in tame.md is valid even if F does not contain M. The kernel-line conditional complementary block and two possible pivot dimensions \(s-1,s-2\) give precisely the original union bound (3). My sharpening above uses all translates rather than one. The degree exponents 18 and 33 for s equal to four and six check. The second cutoff uses parity.

The four-point subfield calculation also checks. At a fixed permitted representative with invertible four-by-four block, condition further on the off-diagonal block. The remaining symmetric block is uniform, and subtracting the Schur correction is a translation. Therefore the conditional density of the minimum is \(d_d>1/2\), including the dimension-zero complement. This suffices to identify the eventual empirical mode even without convergence of the other frequencies.


## 4. Integral augmentation and interpolation checks

For \(R=\mathbf Z_p[(C_p)^n]\) the change to monomials \(T_i=\gamma_i-1\) of individual degrees \(<p\) is triangular and integral in both directions. Augmentation zero removes the constant monomial exactly. Each monomial generator of \(I^a\) for \(a\ge1\) has a factor \(T_i\). The equation \(pT_i u_i=-T_i^p\) with \(u_i\) a unit therefore implies \(pI^a\subset I^{a+p-1}\). Thus the minimum positive weight in (5) is a **lower** bound for the order in the filtration. For the reverse inequality the initial evaluation is the reduced polynomial (6), using \(p/\pi^{p-1}\equiv-1\). Distinct surviving monomials have individual degrees below p, so the function cannot vanish identically unless every coefficient vanishes. This proves equality and joint injectivity at all positive degrees.

As a shortcut the image of the integral piece in degree s is exactly the span of nonconstant monomials \(x^e\) with each \(e_i<p,\ |e|\le s,\ |e|\equiv s\bmod(p-1)\). For the converse to (6), use \((-p)^{(s-|e|)/(p-1)}T^e\). The positive-degree condition is essential. Reduction modulo p *before* calculating the augmentation order would, for example, lose \(pT_i\) in degree p.

The augmentations vanish exactly using \(I(0)=0\). The Hecke traces for omitted q and \(p^2\) reduce to \(a_q-2\) and \(a_p^2-p+1-2a_p\equiv(a_p-1)^2\). These are units by regularity and nonanomaly. Successive omissions are valid even at high initial degree because the valuation bound is known at the exact conductor. At the zero vector no primitive norm is required.

On the enlarged spanning list the matrix and kernel coordinates give every pair \((B,y)\). After substitution of \(U\operatorname{diag}(t_i)U^t\) and polynomial reduction, no total degree can increase. Vanishing whenever one \(t_i=0\), including for every y, forces every monomial to contain \(\prod_i t_i\), hence a single scalar multiple even for \(s\ge p\). For the two-column change, the common old diagonal entries are \(ab(ad-bc),-cd(ad-bc)\). An elementary shear factors as stated since \(A^{-1}S_t\) has entries proportional to \(1,t-d,-1,b-t\), all nonzero. Thus the proportionality does not depend on the basis. This proves the equality of reduced functions. It gives actual equality in \(I^s/I^{s+1}\) by the joint injection since evaluating the determinant in the T variables gives the required initial function. The argument avoids inferring equality of unreduced polynomials at high degree.

For (8), the image of \(I^{s+1}\) modulo p in the truncated polynomial ring has no squarefree term of degree s. Sending one generator to a product of new generators proves the repeated-slot variant because terms beyond its linear part increase filtration degree in the determinant. At multiplicity p the polarized coefficient vanishes. On the symbols side \(\lambda^p=\lambda\) also lowers the total number of slots below s. In the contraction tests a congruence change only multiplies by a nonzero square determinant. Testing two identical slots costs a factor 2, always a unit. The radicals and ranks are therefore recovered as claimed, provided the entire spanning collection is available.

## Scope of the review

The linear algebra and the counting improvement require no base rank theorem beyond the inherited value of the Mordell–Weil rank. The identification of \(\det Z\ne0\) with attainment of the exact norm valuation uses (4) of tame.md, including the F33 two-layer lifting, CM nonvanishing and arithmetic comparison. I have not derived those comparisons anew. The smallest field theorem is for the **actual minimum predicate**. Neither the exact optimal error nor the augmentation formula supplies a low-degree predictor for that predicate, excludes \(s>4\), or determines \(W\).

