# Independent review of the F41 elliptic-unit test

## 1. Verdict and scope

I checked tame41 §§1–9, conditional on the F40 finite elliptic-unit equality, its fixed Robert system, descent and parity inputs. I find no sign or dimension defect in (1), (3), (5), (8), (9) or (11). In particular the three-factor case at \(d=3\) requires an extra argument by reciprocity, as given there. The high-precision choice of auxiliary primes is removed from the final test. F40's proof of existence of a minimal nonzero derivative still uses high precision.

There are strengthenings on these inputs.

* The row units in the paired formula can be completely fixed by a Weil pairing normalization.
* Twice the least number of rational auxiliary primes with a nonzero local test is the **actual rational Selmer dimension**, including primes on support.
* The exact probability that some pair of three primes gives an invertible point matrix has failure \(<3p^{-3}\). The same failure estimate applies to a search for the actual dimension using one more draw than the minimum.
* One may prescribe splitting of the auxiliary fields at p without changing these probabilities. There is also a Frobenius test without this prescription.

None of these assertions proves that the minimum is always two. The positive branch of the original two-prime test remains conditional on absence of support.

## 2. Local identifications, signs and exceptional cases

Keep K, F, M, \(\Delta\), \(k\), \(V\), \(V^*\), \(U\), \(W\), \(\mathcal X\), \(\mathcal Y\) and the orbit idempotent e of tame41. Put \(h=|\Delta|=N-1\). The character \(\chi:\Delta\to k^\times\) is the action on V. For \(x\in k\) the e-component of the group ring with character value x is
\[
 \frac1h\sum_{\sigma\in\Delta}
    \operatorname{Tr}_{k/\mathbf F_p}(x\chi(\sigma)^{-1})\sigma.
                                                               \tag{A}
\]
Indeed after scalar extension this is the sum of the character idempotents with weights the distinct embeddings of x. Thus a scalar x multiplying \(eQ\) has Q-coordinate \(\operatorname{Tr}(x)/h\). At inert p a single coordinate can vanish for nonzero x. Taking all k-multiples, as required in the note, recovers x uniquely.

Restriction to F identifies the global cohomology with the equivariant homomorphisms in tame41 (7), since \(p\nmid h\) and V is trivial there. Kummer theory for \(\mu_p\) works over F without adjoining its points. The k-structure on the dual is precomposition, and hence
\[
 \langle a v_0,z|_F\rangle=a\langle v_0,z|_F\rangle
\]
in \(\mathcal X\), with the right side using the group-ring action. On identifying the dual by the Weil pairing, Rosati conjugates the usual CM action. These choices explain the conjugate embedding in §3 below.

Away from p the precise reference is [Česnavičius, Proposition 2.7(d)](https://arxiv.org/pdf/1301.4724#page=9). Its étale and component-order requirements hold for these isogenies since the residue characteristic differs from p and the local component numbers are prime to p. Inertia restriction through \(F/K\) has trivial kernel on p-cohomology by the prime-to-p index. After restriction, unit classes for \(\mu_p\) are exactly the unramified ones by étaleness and the valuation sequence. Testing the whole valuation vector gives the required statement for all v by (A). At p use the two finite flat kernels of dual isogenies on abelian schemes. The Kummer torsor of a point extends over the valuation ring, and each v extends as a section after passage to the torsion field. Evaluation is an integral \(\mu_p\)-torsor, hence a unit class. This proves the inclusion of the ordinary dual Selmer group in W. Imposing the ordinary local condition over p on W gives that Selmer group exactly.

With \(s=\dim_{\mathbf F_p}\operatorname{Sel}_p(E/\mathbf Q)\), F40's local computation gives strict V-Selmer dimension d, ordinary dimension s for each of V and its dual over k, and \(s-d\in\{0,1\}\). The ordinary V-local space over p has k-dimension one, and the singular dual space \(\mathcal Y\) has dimension one by local Tate duality. In the split case this singular contribution comes from \(\mathfrak p\) alone. The dimension of W is \(d+1\) by the virtual-unit sequence. In particular the map \(W\to\mathcal Y\) is zero when \(d=s-1\), even though the local map on the full cohomology is surjective. Treating all s-factor derivatives as virtual units on that branch would give an incorrect zero test.

The local derivative relation in F40 lifts from equality of orders to the vector identity of tame41 (3). In the notation of F40 §4 a projection power congruent to e removes the residual root of unity. It preserves the descended classes modulo p. The quotient \(C^{\tau_q-1}\) reduces to \(\xi_q^{-\operatorname{ord}_Q(y)}\) with \(\xi_q\) the tame generator. This uses \(p\,\operatorname{ord}(C)=-p\,\operatorname{ord}_Q(y)\) in the totally ramified step. The other side reduces to \(x^{(Nq-1)/p}\), since the additional factor \(B^{Nq\,\phi^{-1}-1}\) reduces to one. The resulting minus sign belongs to the residue functional. A local uniformizer of the degree-p factor over K can be used at every extension place, since the other factors are unramified at q. Thus the same \(\xi_q\) works throughout the divisor vector and throughout the different subsets S. This consistency is essential to the alternating identity.

In the cup product with an unramified class first, normalization by arithmetic Frobenius and reciprocity sending a uniformizer to arithmetic Frobenius gives the **positive** local contribution \(\operatorname{Tr}(ya_q(A)t_q)/h\) after identifying \(p^{-1}\mathbf Z/\mathbf Z\) with \(\mathbf F_p\). See [Milne, Class Field Theory III, §§3–4, in particular the proof of Proposition 4.3](https://www.jmilne.org/math/CourseNotes/CFT.pdf#page=122). The contribution at p is the negative sum. Reversing the cup convention or the sign of the evaluation pairing changes a common factor. There is no extra residue-degree multiplier because q splits in F. In the cofactor expansion the sign from placing the omitted row last is \((-1)^{s-i}=(-1)^{s+i}\), agreeing with the last column of the other determinant.

The alternating proof of tame41 §3 handles singular lists. If the class columns are dependent, project the principal divisor relation to a functional annihilating them and choose the extra prime with its class outside that kernel and its residue functional nonzero on any putative derivative. Each forbidden hyperplane costs \(1/N\). For the residue constraint use the f independent \(\mathbf F_p\)-classes in the k-line after restriction to M and evaluate their Kummer characters simultaneously. Here \(f=[k:\mathbf F_p]\) and \([M:F]\) is prime to p. This justifies the spanning argument even without independence from the class constraint. With class columns independent, division by their determinant gives the skew identity (6) for two distinct exchanges. The auxiliary linear map there agrees on all extensions outside its defining basis. Two disjoint extra bases establish skewness on the whole dual. Excluding the tested prime from the defining basis proves its diagonal vanishing. A dependent list of residue functionals now forces zero by exchanging a dependent member. The common replacements joining two good lists require at most four hyperplane avoidances at each step. F40's nonvanishing at length d implies that the shared scalar is nonzero.

A useful extra degeneracy check follows directly from F40's length bound. At precision one every **nonzero global derivative**, of any length, has class columns spanning U. Indeed the right side \(L-c\) is zero. In the four-factor paired test a point matrix of rank at most two makes the global derivative zero as well. If \(d\ge5\) this follows from the length. At \(d=3,4\), the strict classes are a subspace of the point classes and their evaluation matrix then has rank at most two. A rank-three point matrix at \(d=3\) is different. The singular localization vanishes and all valuations vanish by (9), but those statements alone do not exclude a nonzero ordinary global class.

## 3. Exact normalization of the square for paired primes

This argument applies to an even number \(s=2m\) of rational p-Selmer classes \(C_1,\ldots,C_s\), including the four rational point classes of tame41. We use the precise projections
\[
 A_j=\operatorname{pr}_{V}C_j,\qquad
 B_j(v)=e_p(v,C_j)
\]
after restriction to K, with \(\operatorname{pr}_V=1\) at inert p. The second expression is then evaluated in \(\mathcal X\) as in (7). Denote complex conjugation by c. Choose \(v_0\in V\) so \((v_0,c v_0)\) is an \(\mathbf F_p\)-basis of \(E[p]\). In the split case any nonzero choice works. In the inert case choose a vector outside both eigenspaces of c. The involution has both eigenvalues since its determinant is \(-1\) by the Weil pairing. Set \(\zeta=e_p(v_0,c v_0)\).

For each auxiliary rational prime take conjugate representatives in M. At a representative above q write \(\xi_q=\zeta^{b_q}\) in the residue field for the tame generator, with \(b_q\in\mathbf F_p^\times\). We can choose \(\tau_q\) separately so \(b_q=1\) at each representative. These choices are compatible over all subsets, and can be lifted if higher precision is needed for the auxiliary existence argument.

Let L be the \(s\times s\) matrix with successive two-row blocks formed by the coordinates of \(C_j(\operatorname{Frob}_{\widetilde Q})\) in the basis \((v_0,c v_0)\), using the first representative at each rational prime. Here the cocycles are restricted to \(G_M\), on which \(E[p]\) is trivial. Thus the Frobenius values are independent of coboundaries. At the conjugate representative their values are obtained by applying c, by rationality of the classes. For point classes L is the rational reduction matrix in the indicated Kummer coordinates.

Define \(\mathbf F_p\)-linear maps \(\alpha,\beta:E[p]\to k\) by
\[
 \alpha(w)=\operatorname{pr}_V(w)/v_0,\qquad
 \operatorname{Tr}(a\beta(w))=\log_\zeta e_p(a v_0,w)
             \quad(a\in k).
\]
Then a row of \(D_+\) uses \(\alpha(w)\). By (A) and the negative residue logarithm a row of \(D_-\) uses \(-h b_q^{-1}\beta(w)\). In fact the Q-coordinate for \(a B_j\) is \(\operatorname{Tr}(a\lambda_q(B_j))/h\) and is also \(-b_q^{-1}\log_\zeta e_p(a v_0,w)\) by the Frobenius description of the power-residue symbol. This proves the row formula as a k-valued identity.

Write \(\mathcal A,\mathcal B\) for the two-by-two matrices with rows \((\alpha,\alpha c)\) and \((\beta,\beta c)\), respectively, in the fixed basis. At split p they are the identity and the swap matrix. At inert p write \(c v_0=u v_0\), so \(u\bar u=1\), \(u\ne\bar u\), \(\bar x=x^p\). The coordinates of \(xv_0\) use the basis \(1,u\) of k and
\[
 \log_\zeta e_p(a v_0,x v_0)
     =\frac{a\bar x-\bar a x}{\bar u-u}
     =\operatorname{Tr}\left(a\frac{\bar x}{\bar u-u}\right).
\]
Consequently
\[
 \mathcal A=\begin{pmatrix}1&u\\u&1\end{pmatrix},\qquad
 \mathcal B=(\bar u-u)^{-1}
             \begin{pmatrix}1&\bar u\\\bar u&1\end{pmatrix}.
\]
Their determinant product is \(-1\) in both cases. Since \(h=N-1=-1\) in k we get the exact formula
\[
 \boxed{\displaystyle
   D_+(S)D_-(S)=(-1)^m\left(\prod_{q\in S} b_q^{-1}\right)
                                     \det(L)^2 .}                \tag{B}
\]
In particular at \(m=2\) with \(b_q=1\) the multiplier is exactly one. This fixes the row units, while the common system-dependent scalar \(C_p\) of tame41 (8) still requires a separate determination.

Changing the prime Q by \(\sigma\in\Delta\) multiplies the class column and the A-row by \(\chi(\sigma)\), and divides the residue row by it in the corresponding \(eQ\)-basis. Changing \(\tau_q\) to its a-th power multiplies its logarithm functional by \(a^{-1}\) and its derivative operator modulo p by the same factor by reindexing. These are compatible with (B). Formula (B) uses the specified Kummer coordinates and conjugate representatives. Arbitrary finite-field bases need their ordinary change-of-determinant factors.

## 4. The minimum detects the whole Selmer dimension

Now take a basis of the rational p-Selmer group, of even dimension \(s\ge4\), for the preceding \(C_j\). This is a proof device. Evaluating the local derivative needs no such basis. For squarefree paired S as above define \(\delta(S)=1\) if the first coordinate in tame41 §9 is nonzero and 0 otherwise. The claim is
\[
 \boxed{\displaystyle
 \frac{s}{2}=\min\{j:\text{some }j\text{ distinct admissible rational
   primes give }\delta(S)=1\}.}                                \tag{C}
\]
At the minimum size, for **each** such S, \(\delta(S)=1\) precisely when L in §3 is invertible. The probability with \(s/2\) independent draws and a common cutoff tends to \(\prod_{i=1}^s(1-p^{-i})\), including at coefficient primes on support.

Indeed the plus/minus decomposition over K by multiplication by i shows that the \(A_j\) form a k-basis of the V-Selmer group, and the \(B_j\) a k-basis of the ordinary dual Selmer group. This uses the conjugate k-action on the second basis, which preserves independence. Parity and strict localization give \(d=s\) or \(s-1\).

If \(d=s\), the \(A_j\) constitute the strict dual basis up to a change of basis on U. The kernel in W of singular localization is spanned by the \(B_j\) and has codimension one. The length-d identity tame41 (5) followed by singular localization gives \(D_+D_-\) times a nonzero fixed vector by bordering the \(B_j\) by any final basis vector of W.

If \(d=s-1\), the \(B_j\) span W. Change the A-basis so just its last vector is needed beyond the strict space. For each omitted row i, (3) and (5) give the coefficient of the corresponding valuation of the s-factor derivative as the product of a common nonzero scalar, the minor of the strict columns with row i deleted, and \((-1)^{s-i}D_-\). Global reciprocity against all k-multiples of the last A-vector, whose local image spans the ordinary line, gives the cofactor expansion of \(D_+\) times \(D_-\). The proportionality is nonzero by perfect local duality. Reverting the change of basis only changes the common nonzero scalar. This proves the claim for each paired S by (B) and tame41 (11). Every smaller paired list has \(2j\le s-2<d\), so its derivative vanishes already globally by F40.

For existence and density, restriction of \(C_1,\ldots,C_s\) to \(G_M\) is injective on their span since \([M:\mathbf Q]\) is prime to p. The joint image is a \(\operatorname{Gal}(M/\mathbf Q)\)-submodule of \(E[p]^s\). The representation \(E[p]\) is absolutely irreducible by the two distinct CM characters after scalar extension and their interchange by c. Its equivariant endomorphisms over \(\mathbf Q\) are the scalars \(\mathbf F_p\). A proper submodule would then be killed by a nonzero linear combination of the s projections, contradicting independence. Thus the whole matrix is uniform under sampling Frobenius elements over M. Invertibility is unchanged by the representative selected for each two-row block. Chebotarev and the usual pivot probabilities give the claimed density for rational primes split in M. This argument proves (C) without assuming any support exclusion at p.

This is also an exact description of the missing lower bound at the marked curve. An upper bound of two in (C) for every p in range is equivalent to no support there, with all F40 hypotheses. Knowing that some length works for each p does not imply that the first length works.

## 5. Exact probability with one extra rational prime

Let \(m=s/2\) and \(t_2=(1-p^{-1})(1-p^{-2})\). The limiting probability of finding an invertible stack of m blocks among \(m+1\) independently sampled two-row blocks is
\[
 \boxed{\displaystyle
 \left(\prod_{i=3}^{s}(1-p^{-i})\right)
       \big(1-(1-t_2)^{m+1}\big).}                              \tag{D}
\]
This applies directly at \(s=4\) to the four independent point classes, independently of whether they span the Selmer group. Thus (D) with \(s=4\) gives the exact classification probability of the three-draw procedure in tame41.

To prove (D), the full \((s+2)\times s\) matrix must have column rank s, which has probability \(\prod_{i=3}^{s+2}(1-p^{-i})\). Conditional on this event its left kernel is a uniform two-plane in \(\mathbf F_p^{s+2}\). Removing a two-row block leaves an invertible square matrix if and only if the projection of the kernel onto that pair of coordinates is invertible. Generate this kernel by a uniform \(2\times(s+2)\) matrix conditioned on row rank two. Before conditioning, each of its \(m+1\) disjoint two-column blocks is invertible independently with probability \(t_2\). At least one such success implies the conditioning event, of probability \((1-p^{-(s+1)})(1-p^{-(s+2)})\). Divide by that probability and cancel to obtain (D).

For \(s=4\) a shorter check uses inclusion-exclusion. Write \(r_2=(1-p^{-3})(1-p^{-4})\). A specified pair succeeds with probability \(r_2 t_2\), two specified pairs together with \(r_2 t_2^2\), and all three with \(r_2 t_2^3\). For the latter condition on the first two blocks forming a basis. The last block must be invertible in each of the two complementary projections, independently. Thus the union has probability \(r_2(3t_2-3t_2^2+t_2^3)\).

For all \(p\ge1987\) and even \(s\ge4\) failure in (D) is bounded by
\[
 \frac{p^{-3}}{1-p^{-1}}+(p^{-1}+p^{-2})^3<3p^{-3}.
\]
The joint cost for any fixed finite set of coefficient primes is less than \(3/(2\cdot1986^2)\) by the integral comparison. This applies to the original classification procedure using three primes. It applies also to a search for the minimum in (C) by testing all subsets obtained by omitting a single block from the first \(j+1\) draws at candidate size j. At the true minimum the success probability is (D), and at every earlier size every test vanishes. A finite upper cutoff for this search per coefficient prime is available from F40 Step 16 and \(s\le d+1\). A missed minimum can cause overestimation. The probability here is a limiting sampling statement, with no effective prime cutoff.

## 6. Local different and the unprojected check

I checked the new first-coordinate argument of tame41 §9. Write \(B=K_{\mathfrak p}\), \(L=F_{\mathfrak P}\) in this section only. With t the torsion parameter, \(v_L(t)=1\), \(v_L(p)=N-1\). Valuation is a trivial \(\Delta\)-coordinate, so every e-class is represented by a unit. On units \((x^{N-1}-1)/t\bmod t\) kills p-th powers and has character \(\chi\). It is nonzero on \(1+t\), hence surjective onto k after e-projection. In the split case the ordinary dual subspace here is zero. In the inert case the full local space is two-dimensional over k, the ordinary subspace one-dimensional.

For inert p, \(\#E(\mathbf F_{p^2})=(p+1)^2\) and the ordinary classes can be represented by formal points over B. The formal logarithm on \(p\mathcal O_B\) sends multiplication by p to ordinary multiplication by p and preserves valuation, so a nonzero class has a representative P of parameter valuation one. For a p-division point Q with parameter b the formal series has first unit coefficient at degree \(p^2\), giving \(v_B(b)=1/p^2\). Hence \(L(Q)/L\) has ramification degree \(p^2\) by the denominator in \(v_L(b)\) and degree at most \(p^2\) by the torsor. All translates are rational over this extension. For each nonidentity automorphism the translation parameter has valuation \(p^2\) upstairs and the cross terms in the formal group have higher valuation. It follows that \(t/b\) has valuation one and its difference under each nonidentity automorphism has valuation two. The different exponent is therefore \(2(p^2-1)\). If a Kummer unit x for the evaluated ordinary class had nonzero first coordinate, \(y=x^{N-1}\) would have \(v_L(y-1)=1\). The degree-p Eisenstein polynomial \((1+X)^p-y\) has a root in \(L(Q)\), since the evaluated class dies there. Its derivative gives different exponent \(p(p^2-1)\) over L in that intermediate field. The intermediate ramification contribution to the top different alone would be \(p^2(p^2-1)\), a contradiction. Thus the kernel is exactly ordinary by dimension.

Above p all the added fields are unramified and \(\Delta\) still acts as inertia. In an unramified extension with residue field \(k'\) the first coordinate on units is
\[
 \mathcal D(x)= (x^{|k'|-1}-1)/t\bmod t.
\]
It restricts to the original coordinate since \((|k'|-1)/(N-1)\equiv1\bmod p\). This handles even unramified degrees divisible by p. The entire first-coordinate module has character \(\chi\) in the sense that inertia acts by the scalars \(\chi(\sigma)\in k\). Thus e acts as identity. For \(u=\alpha_S^{D_S}\) the projection and descent imply \(\mathcal D(u)\in k\subset k'\), with value the coordinate of the descended e-class. This verifies (11) at any chosen prime. Changing the torsion parameter or prime representative can rescale the coordinate but preserves nonvanishing.

Two simplifications are available.

1. Let \(\phi\) be arithmetic Frobenius of the unramified completion over L. Then
   \[
      \mathcal D(u)\ne0
            \ \Longleftrightarrow\ u^N\not\equiv\phi(u)\pmod{t^2}.
   \]
   Indeed write \(u=[a](1+t v)\bmod t^2\) using the Teichmüller lift of \(a\in k'^\times\). Then \(\mathcal D(u)=-\bar v\), and \(u^N/\phi(u)\equiv1-t\bar v^N\bmod t^2\). This uses \(\phi(t)=t\) and \(p\mid N\). One only needs the degree-one Frobenius action on the coefficient field.
2. One may instead require all rational auxiliary primes to split completely in
   \[
     M\big(\sqrt[p]{\pi},\sqrt[p]{\bar\pi}\big).
   \]
   Inert p needs just the radical of p. For q over each such auxiliary prime, the generator of \(\mathfrak p\) is a p-th power modulo q. Its Artin class in the degree-p ray subfield \(K(q)\) is therefore trivial by the ray group \((\mathcal O_K/q)^\times/\mathcal O_K^\times\) and class number one. The same holds at the conjugate prime. Thus every added field is locally trivial at p, and one can use \(u^N\not\equiv u\bmod t^2\) directly.

The extra splitting condition in 2 preserves the matrix law. Over M the radical Galois group is a quotient of copies of \(\mu_p\) on which \(\operatorname{Gal}(M/K)\) acts cyclotomically. The scalar \(-1\) in the CM image acts trivially on it by determinant one and by fixing the radicands. On the Selmer Kummer image it acts as minus one. Hence the two extensions over M intersect trivially. For a finite family of coefficient primes first pass to the compositum of their division fields, abelian over K. This does not shrink any of the Selmer images by the same scalar argument. For each p a lift of that scalar still acts as above on the corresponding two images. Across different p the remaining Galois groups have coprime orders. The combined radical fields are normal over \(\mathbf Q\) since conjugate radicals are included. Chebotarev therefore gives exactly the same conditional laws, with the new splitting requirement.

The arguments in this review are mathematical, without a Lean replay or a numerical evaluation of any of the unknown derivative coordinates.
