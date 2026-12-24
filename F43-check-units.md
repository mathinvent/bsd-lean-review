# F43. The first nonzero length and a fourth-order test at every Selmer dimension

## 1. Statement and scope

Keep the marked curve, K, k, p, N and the auxiliary conditions of tame43. Write
\[
 \mathscr S=\operatorname{Sel}_p(E/\mathbf Q),\qquad
 s=\dim_{\mathbf F_p}\mathscr S,\qquad d=\dim_k e(\mathrm{Cl}(F)/p),
 \qquad F=K(E[\pi]).
\]
For a nonempty list S of distinct auxiliary ideals, write \(c_S\) for the full product specialization in F42, tame42, using the same H for all S. Under the F40–F42 hypotheses carried below,
\[
 \boxed{\quad s=\min\{|S|: c_S\ne0,\ S\text{ consists of inert ideals in tame43 (1)}\}.\quad} \tag{1}
\]
In fact, for \(m=|S|\) and these inert primes,

* if \(m<s\), then \(c_S=0\);
* if \(m=s\), then \(c_S\ne0\) exactly when the m rational localization rows on \(\mathscr S\) are independent;
* at \(m=s\), such lists exist and have limiting probability \(\prod_{i=1}^{s}(1-p^{-i})\) among independent draws at a common cutoff.

This includes the case of nonzero p-torsion in the obstruction group. It does not identify which s occurs. F41, check-units41 §§3–4 already gave an analogous minimum for pairs of conjugate ideals over completely split rational primes. Here the rows are individual rational lines at nonsplit primes, and §§5–6 below keep the cyclic calculation at order four even if s is large. The argument uses no independence assumption about the full-weight coefficient. No explicit finite-field point coordinates are required.

## 2. Extension of the determinant argument

Use the notation \(U,W,\mathcal X,\mathcal Y,\Delta,V,V^*\) and the Kummer identification (7) of F41, tame41. To separate the two character conventions, denote F41's residue functional on W by \(\Lambda_q\). The symbol \(\lambda_j\) below denotes F42's additive character on \(G_j\). These have distinct domains.

The precise inputs here are the F40 global length bound and attainment for the fixed Robert system at precision one, F41's divisor identity and minimal determinant formula (3)–(5), ordinary and strict local identifications, and the unprojected local test of F41 §9 together with F42, tame42 (4). In particular
\[
 \dim_k U=d,\quad\dim_k W=d+1,\quad\dim_k\mathcal Y=1,\quad
 d=s\ \text{or}\ s-1,\quad s\ge4 .
\]
Parity gives even s. The dimension alternatives themselves need only the one-dimensional localization and its strict kernel. The length-d determinant argument in F41 §3 applies with arbitrary d. Its selection of new primes takes place among **all** admissible ideals of K. One cannot confine that auxiliary spanning argument to the inert primes of (1) without a new proof. Its common scalar is fixed before specializing the determinant formula to inert ideals.

For an ordered list T of length d, let \(u_q=e[Q]\in U\) as in F41. Choose volume forms and write
\[
 \kappa_T=\gamma\,\det(u_q:q\in T)\,w(T),\qquad
 \Lambda(w(T))=\det((\Lambda_q)_{q\in T},\Lambda),\qquad \gamma\in k^\times.
 \tag{2}
\]
This uses no division by \(d!\). In checking (2), the principal-divisor relation gives zero for dependent class columns by testing against a functional killing those columns and adding one new prime. For independent columns, division by their determinant gives the alternating exchange relation F41 (6). The diagonal case follows using a basis of \(W^*\) and two disjoint further spanning lists, then skewness in odd characteristic. A dependent residue row forces zero by exchanging it with a row nonzero on the purported value. When both lists are independent, exchanges with independent combined rows preserve the scalar in (2). The common replacements in F41 avoid at most four hyperplanes at a time, so their argument does not impose a bound \(d<p\). Nonzero attainment at length d forces \(\gamma\ne0\). Lower lengths vanish globally. This last input is essential, and is distinct from attainment of a *singular* value at length four.

Choose a basis \(C_1,\ldots,C_s\) of \(\mathscr S\). Restrict to K and take
\[
 A_j=\operatorname{pr}_V C_j,\qquad B_j(v)=e_p(v,C_j)
\]
with the Weil pairing convention in F41, check-units41 §3, interpreting the second classes in W. Indeed restriction identifies the rational group with the conjugation plus part, by degree two prime to p and the compatibility of local conditions. Multiplication by i carries that part isomorphically onto the minus part. Consequently the restricted classes form a basis over \(\mathcal O/p\) of the p-Selmer group over K. Taking a CM projection gives the k-basis \(A_j\), and duality with conjugate scalar action gives the k-basis \(B_j\) of the ordinary dual group. This uses cohomology classes throughout. One must not replace these s classes by global rational points unless generation by those points has already been proved.

Put
\[
 D_+=\det(a_q(A_j))_{q\in S,1\le j\le s},\qquad
 D_-=\det(\Lambda_q(B_j))_{q\in S,1\le j\le s},
\]
for a list of length s. Here \(a_q(A)\) denotes the coordinate of the unramified cocycle at the chosen Frobenius, as in tame41 §4. We obtain
\[
                    \operatorname{loc}_p^{\rm sing} z_S=C\,D_+D_-,\qquad
                    0\ne C\in\mathcal Y.                              \tag{3}
\]

If \(d=s\), the \(A_j\) form a basis of the strict space \(U^*\). Thus their evaluation determinant is a fixed nonzero multiple of the first determinant in (2). The \(B_j\) span the kernel of \(W\to\mathcal Y\), of codimension one. Extend them by one vector of nonzero singular value. Extracting its coefficient in \(w(S)\) by (2) gives a fixed nonzero multiple of \(D_-\). This proves (3).

If \(d=s-1\), then W is entirely ordinary. Change the basis of the \(A_j\), independently of the \(B_j\), to put the first \(s-1\) in the strict space and the last, \(A_s'\), outside it. In the changed matrix let \(m_i\) be the determinant with row i and the last column removed. The valuation coefficient at \(q_i\) of the s-factor derivative is
\[
 t_i=\Lambda_{q_i}(\kappa_{S-q_i})=\gamma' m_i(-1)^{s-i}D_-
\]
by F41 (3) and (2) above, placing the omitted residue row last. The factor \(\gamma'\) is independent of i and nonzero. It would be wrong on this branch to put the s-factor derivative itself in W. Apply global reciprocity to \(y A_s'\) and \(z_S\) for every \(y\in k\). The terms away from S and p vanish by ordinary orthogonality. At \(q_i\) the contribution, up to the common sign convention, is
\[
 |\Delta|^{-1}\operatorname{Tr}_{k/\mathbf F_p}
                (y\,a_{q_i}(A_s')t_i).
\]
This is evaluation of the valuation vector at Q via the orbit idempotent. There is no extra residue-degree factor because the prime of K splits in \(F/K\). The passage from a rational Frobenius to the one over K is already in the \(a_q\) and residue rows. The localization of \(A_s'\) spans the ordinary line over p. Perfect local pairing and nondegeneracy of the field trace therefore identify the singular value up to a fixed nonzero scalar with \(\sum_i a_{q_i}(A_s')t_i\). The signs \((-1)^{s-i}=(-1)^{s+i}\) give the last-column determinant expansion, and undoing the basis change gives (3).

For \(m<s\), if \(m<d\) use the F40 vanishing directly. The remaining possibility is \(m=d=s-1\), where the derivative is in W and hence ordinary, so its singular value is zero even when the global derivative survives. F41's local congruence and F42's first-coefficient formula were proved using arbitrary nonempty sets with splitting of each ideal in \(M/K\). Neither computation uses the number four or a bound on the size of the set. In particular they identify the vanishing of this singular value with \(c_S=0\). The normalizing multiplier \(21+i\) has norm 442 and changes of primitive choices cost units.

## 3. Exact normalization for a single inert row

Let \(V_0=E[p]\), and write \(\iota\) for complex conjugation, reserving i for the Gaussian unit. For each prime \(\ell\) in tame43 (1), choose the representative of rational Frobenius in M to be \(\iota\). To see that this is possible, its original representative is \(a\iota\) in the normalizer of the full CM Cartan, with \(a\bar a=1\) because its square is 1. The map \(z\mapsto z/\bar z\) from that Cartan onto its norm-one subgroup is surjective, by direct computation in the split case and by cyclicity in the inert case. Conjugation by a Cartan element therefore gives the desired representative. Choose the prime in F by restriction.

When p splits choose any nonzero \(v_0\in V\subset V_0\). When p is inert choose \(v_0\) with \(\iota v_0=i v_0\), possible by the same norm-one identity for a semilinear involution. In both cases \((v_0,\iota v_0)\) is an \(\mathbf F_p\)-basis. Put \(\zeta=e_p(v_0,\iota v_0)\) and choose each tame generator so that its local residue \(\xi_q\) is the reduction of \(\zeta\) at the chosen representative. The tame character on the totally ramified degree-p factor has order p, so this choice can be made separately at each q and maintained on all subsets.

For each rational class represent its value on rational Frobenius by v modulo \((\iota-1)V_0\). Define L by the coordinates
\[
    (1+\iota)v=L_{qj}(v_0+\iota v_0).
\]
This is unambiguous and a nonzero coordinate on the one-dimensional rational unramified space since \(p\ne2\). The left side is exactly the value of the restricted cocycle at Frobenius over K, by taking the square in the rational decomposition group. For point classes the matrix agrees with rational point reduction in these Kummer coordinates.

For \(w\in V_0\) let \(\alpha_0(w)=\operatorname{pr}_V(w)/v_0\), and define \(\beta_0\) by
\[
 \operatorname{Tr}_{k/\mathbf F_p}(a\beta_0(w))=\log_\zeta e_p(a v_0,w)
                    \quad(a\in k).
\]
The logarithm here denotes the additive coordinate of a pth root of unity in the chosen basis. By F41, check-units41 (A) and §3, the two rows use \(\alpha_0\) and \(-|\Delta|\beta_0=\beta_0\) on w. This uses all a, not only 1. For \(w_+=v_0+\iota v_0\) the values are 1 and 1 at split p. For inert p, \(\alpha_0(w_+)=1+i\). Write \(a=x+iy\), so the right side for \(w_+\) is \(x-y\) by alternation. Thus \(\beta_0(w_+)=(1+i)/2\), because the trace is twice the real coordinate. Their product is i. Consequently in these bases,
\[
 D_+D_-=\begin{cases}
        \det(L)^2,&p\equiv1\bmod4,\\
        i^s\det(L)^2,&p\equiv3\bmod4.
         \end{cases}                                                \tag{4}
\]
This is the exact product of the two determinants, not the system-dependent singular scalar C in (3). In the four-row test the factor equals one in both cases. The same row computation applies to the four point classes even when they do not span the whole Selmer group.

## 4. Existence, dimension and the four-point test

Restriction of \(\mathscr S\) to \(G_M\) is injective because \([M:\mathbf Q]\) is prime to p. The simultaneous image for the s classes is a submodule of \(V_0^s\). The representation \(V_0\) is absolutely irreducible, since the two distinct CM characters after scalar extension are exchanged by conjugation. Its equivariant endomorphism ring is \(\mathbf F_p\). A proper submodule would therefore be killed by a nonzero scalar combination of the projections, contradicting independence. Thus the simultaneous image is all of \(V_0^s\). This uses no rational point lifts of the Selmer basis.

The added cyclotomic restriction modulo \(p^2\) in tame43 (1) is independent of these values by the same abelian-over-K and negation argument as tame43 §3. For a permitted rational Frobenius, variation in the simultaneous extension above a fixed representative therefore gives a uniform rational row in \(\mathbf F_p^s\). Changing the representative transports the one-dimensional target by an isomorphism, preserving the rank event. Chebotarev and independent sampling now give the asserted square-matrix probability. In particular some admissible lists have full rank, irrespective of s. Combining this with (3)–(4) and the lower-length result proves (1).

At \(m=4\), if \(s=4\), the four point classes span by the F18 basis and Kummer. If \(s>4\), all four-factor singular values vanish by §2. Thus for an arbitrary four-row list from tame43 (1),
\[
          c_S\ne0\iff L_{\rm points}\text{ invertible and }
                    \mathrm{Sha}(E/\mathbf Q)[p]=0.                  \tag{5}
\]
For the last equivalence use the Kummer exact sequence and the marked rank four with no rational p-torsion, with no assumption of finiteness of the full group. The zero test has the same meaning even at degenerate point rank. Proving a full-rank point matrix by itself cannot establish the right side.

## 5. Keeping four free coordinates at every possible minimum

A direct substitution of s for four in every formula of tame43 would be invalid. The factorial at degree s can vanish modulo p, and the nonzero product \(h(h-1)(h-2)(h-3)\) for the formal leading exponent need not extend to s successive factors. We can, however, keep the extraction at degree four for **every** \(4\le m\le s\), with no assumption \(m<p\).

Take S as in (1) of size m and choose b as in tame43 §4. Retain \(X_j,Z,e_j,e_b,\alpha,\mathcal L\) from that note with S now of size m. Choose a subset J of four coordinates and set
\[
       W=\prod_{j\notin J}(X_j-e_jZ/e_b),\qquad
       M_x=Z+x\sum_{j\in J}X_j,\qquad A_x=e_b+x\sum_{j\in J}e_j .
\]
Here W denotes only a polynomial weight. It is invariant under simultaneous Frobenius translation \(X_j\mapsto X_j+e_j,\ Z\mapsto Z+e_b\). In particular the weighted fiber
\[
 R_i(x;P)=\sum_{M_x=i} W\ H\left(P+[x_b]U_b+\sum_{j\in S}[x_j]U_j\right)
\]
again satisfies \(\sigma R_i=R_{i+A_x}\), with \(\sigma\) acting by Nth power on coefficients.

For every polynomial of total degree below m, its \(\mathcal L\)-value is zero: in any monomial omitting t of the inert variables, the exponent of Z is below t. Sum those omitted variables by tame43 (9). In degree m, the only surviving candidates are \(Z^t\prod_{j\in T}X_j\) with \(t=m-|T|\). The value for \(\varnothing\ne T\subsetneq S\) is
\[
 (-1)^t t!\left(\prod_{j\notin T}\lambda_b(a_j)\right)(\alpha-1)c_T=0,
\]
by §2 since \(|T|<m\le s\). This is still valid if the factorial itself vanishes. The term with T empty has an x-independent coefficient in \(W M_x^4\), since taking any positive power of x introduces an inert variable. The squarefree term on S has coefficient \(24x^4\). Therefore
\[
 \mathcal L(W M_x^d)=0\quad(0\le d<4),\qquad
 \mathcal L(W M_x^4)-\mathcal L(W Z^4)=24x^4(\alpha-1)c_S .
\]
With \(\delta=\sigma-1\) and \(r_x=R_0(x;O)\), choose \(x\in\{1,2\}\) with \(A_x\ne0\). Apply tame43 (12) to the weighted fibers. For
\[
             r_*=x^{-4}(A_x^4 r_x-e_b^4r_0)
\]
we get
\[
         \delta^{p-5}r_*=(\alpha-1)c_S,\qquad\delta^{p-4}r_*=0.        \tag{6}
\]
If \(C_b=0\) by an independent argument the \(r_0\) term can again be omitted. No such fact is needed here. The factor 24 in tame43 (14) is absent in (6) by the definition of \(r_*\).

## 6. A uniform lower bound on the normalizing exponent

Put \(\mathcal H(P)=\sum_iR_i(x;P)\), independent of x. Its simple poles are among \(-Q_a-[x_b]U_b-\sum[x_j]U_j\) in F42 notation. They are distinct by the coprime torsion orders. Exactly those tuples with \(W\ne0\) contribute poles, since the residue of the translated differential is the original nonzero residue times W. For each fixed Z and each preweighted index precisely one character value is excluded. Thus \(\mathcal H\) is nonzero and its pole degree is
\[
 D_0=\#(\mathcal O/\mathfrak f)^\times\,|G_b|
                     \prod_{j\in S}|G_j|\,(1-1/p)^{m-4}.
\]
Here the exponent \(m-4\) belongs to the single final factor, not to each coordinate. No dependence on the unknown \(c_S\) enters the pole count.

In fact \(4N\le L_*=\operatorname{ord}_O\mathcal H\le D_0\). The upper bound follows by equality of divisor degrees. For the lower bound, take any sublist of l inert coordinates, always retaining b, and the analogous sum of translated H weighted by any polynomial of degree at most \(d'\le l\). Its nonconstant part at O vanishes to order at least \(4+(l-d')(N-1)\). It suffices to prove this on monomials. For \(d'=l\) it follows from rotation by the Gaussian units, since H is invariant and all characters kill those units. The parameter t transforms by multiplication by the same unit. For \(d'<l\), choose a missing coordinate j. If \(V_f\) denotes the sum on the smaller list with polynomial f, the trace gives
\[
     ([a_j]^*-1)V_f+[a_j]^* V_{f(X,Z-\lambda_b(a_j))-f(X,Z)} .
\]
The first term kills the constant and raises nonconstant order by at least \(N-1\) since \([a_j]t=t+O(t^N)\). The second uses degree at most \(d'-1\), or is zero when \(d'=0\). Induction proves the bound. For the specified W, \(d'=m-4\), and the constant vanishes by the degree argument in §5. This gives the lower bound \(4N\), including possible further cancellation. At \(m=4\) the more precise \(L_*=h+4(N-1)\) follows from tame43 (13).

Take \(u=[t^{L_*}]R_0(0;P)\) at slope zero. Its trace is exactly the nonzero coefficient of \(\mathcal H\), since \(A_0=e_b\ne0\). Thus u generates a normal basis in \(\mathbf F_{N^p}\) by the same nilpotent argument as F42. With \(r_*=D(\delta)u\) and \(\deg D<p\), F42's linear lemma gives
\[
       X^4\mid D,\qquad [X^4]D=(\alpha-1)c_S/\operatorname{Tr}(u).       \tag{7}
\]
This supplies a fourth-order test at every possible first length, even above p. It requires a possibly large search for the first nonzero normalizing coefficient. There is no claim of practical complexity.

## 7. Removing the unknown-length restriction at a cost in prime density

There is a second version valid at every \(m\ge4\), without any hypothesis on m relative to s. First choose b as in tame43 (6), of rational norm r. Then impose the extra progression
\[
                 \ell_j\equiv 1\pmod r\quad(j\in S).
\]
The rational primes still satisfy tame43 (1) and now \(\lambda_b(a_j)=0\) because \(a_j=-\ell_j\) and the character kills \(-1\). Consequently summing a missing inert coordinate gives zero even with b present, by (9) of tame43. All lower terms disappear independently of any Selmer input. In particular the single-slope formula
\[
 r_*=x^{-4}A_x^4r_x,\qquad
             \delta^{p-5}r_*=(\alpha-1)c_S
\]
holds for every m on these lists. The proof of §6 still applies. This construction avoids any assertion about the characteristic-zero trace constant.

For clarity, the extra progression preserves availability of full-rank localization. The rational primes have density \(1/(2p(r-1))\) by coprimality of the moduli. The field \(K(E[p^2],\mu_r)\) is abelian over K, so its intersection over M with the simultaneous Selmer extension is still trivial by the action of negation, even though \(p\mid r-1\). The individual rational Frobenius cosets are nonempty by the progression conditions. The argument of §4 therefore applies unchanged after conditioning. One can fix b, and the first length in (1) remains s on this thinner family. Reading that length from the fourth coordinates in (7) now uses no prior knowledge of s.

**Boundary.** The arithmetic inputs and their uses are explicit in §§1–4. The lower-bound and extraction arguments are paper proofs, separate from formal proofs of individual polynomial or difference identities. No assumption that \(s=4\) was made in proving the minimum. Showing that this minimum is four for every remaining p is the unresolved step.

## 8. Independent check of the exact trace constant in characteristic zero

Here add the inherited exact vanishing \(L(E,1)=0\) and the CM Hecke description of the marked L-series. This is a central value input, not an order-four assertion. The preceding two-slope calculation and the progression in §7 do not need it.

Write \(\Omega_0>0\), \(\Lambda=\Omega_0\mathcal O\), \(f=(1+i)^3 7585\) as in F42 and \(\xi:\mathbf C/\Lambda\to E(\mathbf C)\) for uniformization. For \(z\notin-\Lambda\) define
\[
 \mathcal E(z,s)=\sum_{\omega\in\Lambda}
           \frac{\overline{z+\omega}}{|z+\omega|^{2s}},\qquad \Re s>3/2.
\]
For \(\Theta(z,t)=\sum_\omega e^{-t|z+\omega|^2}\) we have
\[
 \Gamma(s)\mathcal E(z,s)=-\int_0^\infty t^{s-2}\partial_z\Theta(z,t)\,dt .
\]
At small t, Poisson summation gives the term \(\pi/(t\,\mathrm{area}(\Lambda))\) independent of z, with the rest exponentially small in \(1/t\) up to polynomial factors, also after spatial derivatives. At large t the decay is exponential on compact sets avoiding the poles. Thus the differentiated integral continues near 1, locally smoothly in z. Near a pole subtract its individual summand first. At small t the subtracted derivative is \(O(t)\), still integrable near \(s=1\), and at large t the remaining Gaussian terms decay uniformly. Consequently the singular part at 1 is \(1/z\) at O. The undifferentiated Mellin integral gives a simple pole of \(\sum_\omega|z+\omega|^{-2s}\) at 1 of residue \(\pi/\mathrm{area}(\Lambda)\). As \(\partial_{\bar z}\mathcal E=(1-s)\sum_\omega|z+\omega|^{-2s}\), the antiholomorphic derivative at 1 is constant.

Define
\[
 G(z,s)=\tfrac14\sum_{a\in(\mathcal O/(f))^\times}
      \epsilon(a)^{-1}\mathcal E(z+\Omega_0 a/f,s).
\]
The sum of the weights is zero by the unit action. Hence \(G(z,1)\) is meromorphic and elliptic, with the same simple principal parts as \(H(\xi(z))\) from F42, tame42 (2). At O, rearrangement of the absolutely convergent sums followed by continuation gives
\[
 G(0,s)=\frac{|f|^{2s}\Omega_0^{1-2s}}{\bar f}
                       L(s,\bar\psi).
\]
Indeed every nonzero Gaussian integer w prime to f occurs with weight \(\epsilon(w)^{-1}\bar w\), and the four generators of a given ideal contribute the same value \(\overline{\psi((w))}\). The factor \(1/4\) cancels their multiplicity. Conjugating ideals gives the marked L-series. Thus \(G(0,1)=0\), and comparison of the constant gives \(G(z,1)=H(\xi(z))\).

For any prime ideal b prime to f choose \(a_b=\psi(b)\), so \(\epsilon(a_b)=1\). Summing \(\mathcal E(z+w,s)\) over \(w\in a_b^{-1}\Lambda/\Lambda\) replaces the lattice by \(a_b^{-1}\Lambda\) and gives \(|a_b|^{2s}\mathcal E(a_b z,s)/\bar a_b\). In G, multiplication of the conductor residues by \(a_b\) preserves the weights. Thus at 1 the exact identity is
\[
               \sum_{T\in E[b]} H(P+T)=a_b H([a_b]P).                 \tag{8}
\]
In particular the previously retained \(C_b\) is zero on this additional input. The proof does not use the singular value at p or a positive-rank leading formula.

## 9. Character specialization and the ramified valuation

For distinct inert \(\ell_j\) as in tame43 (1), \(L=\prod_j\ell_j\), take \(U_j=\xi(\Omega_0/\ell_j)\). With \(\zeta\) a primitive complex pth root, put \(\chi_j(x)=\zeta^{\lambda_j(x)}\) and define \(\chi((w))=\prod_j\chi_j(w\bmod\ell_j)\) on ideals prime to L. This uses a generator because K has class number one, and is independent of its unit multiple. Use this explicit character convention throughout. Define
\[
 B_S=\sum_{x\in\prod G_j}\prod_j\chi_j(x_j)\,
             H\left(\sum_j[x_j]U_j\right).
\]
Then
\[
        \boxed{\ B_S=\frac{\epsilon(L) f L}{\Omega_0}
                          L(1,\bar\psi\chi).\ }                       \tag{9}
\]
Indeed the numerator of the lattice argument after clearing \(fL\) is
\(w\equiv L a+f\sum_j(L/\ell_j)x_j\bmod fL\).
The conductor weight becomes \(\epsilon(L)\epsilon(w)^{-1}\). At \(\ell_j\) the scalar \(f(L/\ell_j)\) is killed by \(\lambda_j\), since \((1+i)^2=2i\) and rational units and Gaussian units at this prime are killed. Thus the auxiliary weight becomes \(\chi((w))\). The Chinese remainder theorem gives each class prime to \(fL\) exactly once. As above, do the rearrangement at \(\Re s>3/2\) with factor \(|fL|^{2s}\Omega_0^{1-2s}/\overline{fL}\) before taking \(s=1\). The product character has conductor at each auxiliary prime since the original CM character is unramified there and every \(\chi_j\) is nontrivial. There is no missing Euler factor. With general \(U_j=[v_j]\xi(\Omega_0/\ell_j)\) the right side acquires \(\prod_j\chi_j(v_j)^{-1}\), which does not affect the valuation test. Inverting the Artin convention requires inverting the indicated character as well.

For the valuation embed the **algebraic** left side at \(\mathfrak p\), and set \(\varpi=\zeta-1\), \(v_\varpi(\varpi)=1\). The torsion values of H are integral over an unramified extension of \(K_\mathfrak p\), since their orders are prime to p and the conductor components exclude all poles after reduction. The cyclotomic extension of this unramified field has \(v_\varpi(p)=p-1\) by the Eisenstein polynomial of \(\zeta-1\). For every \(m=|S|\),
\[
         v_\varpi(B_S)\ge m,\qquad
         \varpi^{-m}B_S\bmod\varpi=c_S.                               \tag{10}
\]
To prove it expand the product using \(1+(\chi_j-1)\) in each factor. For the term retaining the differences at exactly J, sum first in the omitted variables. By (8) each omission costs the exact multiplicative factor \(-(\ell_j+1)\), because multiplication by \(-\ell_j\) permutes all remaining coordinates and preserves their characters. The remaining sum is integral with valuation at least \(|J|\). The total term has valuation at least
\[
             |J|+(p-1)(m-|J|)=m+(p-2)(m-|J|).
\]
For J empty there is in addition \(H(O)=0\). Thus only the full product can contribute at order m. Reducing its individual quotients \((\chi_j-1)/\varpi\) gives the corresponding \(\lambda_j\), proving (10) without factorials for all m, even \(m\ge p\). Combining (1) and (10) recovers the Selmer dimension as the least length at which this lower bound is attained. For \(m=4\) and point rank four, sharp valuation is equivalent to trivial p-support, and is still unproved uniformly.

A caution on extra valuation gains: complex conjugation also acts on the torsion coordinates. Reality of a Hecke value alone does not show invariance under inversion of the cyclotomic root with the coefficient field fixed at a chosen p-adic place. No parity-based strengthening of the strict inequality in the vanishing case has been used.
