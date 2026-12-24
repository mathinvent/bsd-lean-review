# F40. An absolute test using at most four elliptic-unit derivatives

## 1. Statement and scope

Let \(E:y^2=x^3-7585x\), \(K=\mathbf Q(i)\), \(p\ge1783\) prime. Choose \(\mathfrak p=(\pi)\mid p\) in \(K\), with \(\pi=p\) for inert p. Write
\[
 k=\mathbf Z[i]/\mathfrak p,\quad f=[k:\mathbf F_p],\quad
 F=K(E[\pi]),\quad \Delta=\operatorname{Gal}(F/K)\simeq k^\times .
\]
Here \(f=1\) at split and 2 at inert primes. Use the idempotent e in \(\mathbf Z_p[\Delta]\) for the **orbit** of the character on \(E[\pi]\), with \(R=e\mathbf Z_p[\Delta]\simeq W(k)\) the unramified integer ring of residue field k. In particular at an inert prime this orbit contains two characters over a splitting field and contributes just one R-module. Define
\[
 A=e(\mathbf Z_p\otimes\mathrm{Cl}(F)),\quad
 a=\ell_R A,\quad d=\dim_k A/pA,\quad
 s=\dim_{\mathbf F_p}\mathrm{Sel}_p(E/\mathbf Q).
\]
Lengths in this note are over R, so \(|A|=p^{fa}\). Use F18's rank and torsion calculation and the parity input of F39, so that \(s=4+\dim_{\mathbf F_p}\Sha[p]\) is even. No rank or finiteness claim from the external comparator is needed.

The derivative \(\kappa_{r,L}\in e(F^\times/(F^\times)^{p^L})\) below starts with a Robert elliptic unit and uses a squarefree ideal r of K with \(j=\omega(r)\) factors split in \(F(\mu_{p^L})/K\). Allow all the initial units described in §3. Then
\[
 \boxed{d=\min\{\omega(r):\kappa_{r,1}\ne0\},\qquad
 s=2\lceil d/2\rceil.}                                            \tag{1}
\]
In particular the following are equivalent for each p on the stated classical inputs.

* \(\Sha(E/\mathbf Q)[p]=0\).
* For some \(j\le4\) there is a nonzero derivative with j factors at precision \(L=5-j\).
* There is a nonzero derivative with exactly four factors modulo p.

For \(j=0\) the middle test is simply failure of the projected unit to be a \(p^5\)-th power. This **single** test is sufficient. It can fail if the class group has longer cyclic factors. More generally if \(\kappa_{r,L}\) has order \(p^c>1\), and \(U_r\subset A\) is generated over R by the projected classes of one prime over each factor of r, then
\[
 \boxed{\ell_R A/U_r\le L-c,\qquad
               d\le j+L-c.}                                      \tag{2}
\]
A single nonzero reduction at an additional prime suffices to certify nonvanishing. The tests do not require computing a Selmer basis, a class group or its exponent. They replace the auxiliary Selmer growth of F39 by an absolute class-group bound. No proof that all p have a successful test is given here.

## 2. The one-dimensional local defect

The CM facts used here follow from [K. Rubin, *Elliptic Curves with Complex Multiplication and the Conjecture of Birch and Swinnerton-Dyer*, §§5–6](https://swc-math.github.io/notes/files/99RubinCM.pdf). The full CM ring is defined over K. At the chosen prime of good reduction, \(F/K\) is totally ramified of degree \(p^f-1\). One can also see this directly. The differential of \([\pi]\) is \(\pi\) under \([i](x,y)=(-x,iy)\). The reduction is purely inseparable of degree p in the split case. In the inert case \(a_p=0\) by pairing x and \(-x\), so the reduction is supersingular and \([p]\) is purely inseparable of degree \(p^2\). In both cases the formal series divided by its parameter has constant coefficient of valuation one and first unit coefficient in degree \(p^f-1\). Weierstrass preparation gives an Eisenstein polynomial of this degree. The action on the one-dimensional k-space embeds the global group in \(k^\times\), forcing equality. In the split case the kernel is étale at the conjugate prime by the differential criterion.

The \(\pi\)-Selmer group over K has k-dimension s. Indeed the plus part of \(\mathrm{Sel}_p(E/K)\) under conjugation is the group over \(\mathbf Q\) by degree-two restriction and corestriction, including the local conditions. Multiplication by i exchanges the plus and minus parts. Hence the full group over K is free of rank s over \(\mathbf Z[i]/p\), with the \(\pi\)-component given by the \(\pi\)-Kummer condition, by splitting the isogeny when p splits. This also covers inert p directly.

The subgroup cut out by zero localization at \(\mathfrak p\) is precisely
\[
 \operatorname{Hom}_\Delta(\mathrm{Cl}(F),E[\pi]).
\]
To verify this, restriction on global cohomology is an isomorphism onto equivariant homomorphisms by \(p\nmid |\Delta|\). Away from p and bad reduction the Kummer condition is unramified. At an additive prime, local points modulo \(\pi\) vanish because the component group has order prime to p and multiplication by p is invertible on the connected part. The same absence of local \(\pi\)-torsion implies that unramified classes there vanish, since \(H^1_{\rm ur}\) is the Frobenius coinvariant quotient of inertia invariants. At the conjugate prime above p in the split case the étale Kummer condition is unramified and zero. Indeed \(\#E(\mathbf F_p)\) is even and strictly between zero and \(2p\) by rational two-torsion and Hasse, and the formal map is invertible. In every case, unramified after restriction descends to unramified by the prime-to-p inertia index. Finally the unique prime over \(\mathfrak p\) in F has class killed by \(|\Delta|\), so every unramified homomorphism to \(E[\pi]\) vanishes on its decomposition group. Local restriction is injective there. The assertion follows by the Hilbert class field theorem.

The Kummer space at \(\mathfrak p\) has k-dimension one, by the formal logarithm on an open subgroup, absence of local \(\pi\)-torsion and the index of the differential \(\pi\). Consequently
\[
                  d\le s\le d+1.
\]
This is Rubin's descent inequality, also quoted separately for both types of primes in [De–Majumdar–Mondal, §2](https://arxiv.org/pdf/2412.13022). Parity gives the second equality of (1). In particular \(s=4\) allows both \(d=3\) and \(d=4\).

## 3. Input units and auxiliary extensions

Use the finite elliptic-unit Gras equality [Rubin, Remark 9.7, citing Theorem 3.3 of his 1991 paper](https://swc-math.github.io/notes/files/99RubinCM.pdf#page=46). Namely for the full group \(C_F\) of elliptic units one has
\[
 \ell_R\bigl(e(\mathbf Z_p\otimes(\mathcal O_F^\times/C_F))\bigr)=a.
\]
The base K is imaginary quadratic of class number one, \(F/K\) abelian, \(p\nmid 6|\Delta|\). We use the finite equality, with no infinite-level specialization. The e-part of the completed unit group is free of rank one over R by Dirichlet's unit theorem. Indeed the archimedean permutation representation is regular and the trivial summand is removed. There is no e-part of p-power roots of unity. In the split case \(F\) is unramified at the conjugate prime while \(K(\mu_p)\) is ramified there. In the inert case the cyclotomic character on \(\mu_p\) is the norm \(k^\times\to\mathbf F_p^\times\) by the Weil pairing, distinct from the faithful orbit for e.

Here are precise usable generators. Write \(H_m\) for the ray class field modulo m and \(\Psi_m(g)=\Psi(1;m,g^{-1}m)\in H_m\) for Robert's function before norm, \((g,6m)=1\). Take m to be the conductor of \(F/K\), and allow
\[
                 \eta=N_{H_m/F}\Psi_m(g).
\]
For the generator description, distribution and reduction identities see [Oukhaba–Viguié, p. 155 and Remark 4.3](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/0148F81E2EC11C708E2769B9AF48720C/S000843950000062Xa.pdf#page=8). Their notation for the norm differs from ours. Their **Theorem 1.1**, concerning primes dividing the base roots of unity, is not the Gras input here.

The modulus m contains \(\mathfrak p\) and a prime over 5. At 5 the quartic twist by 7585 of \(y^2=x^3-x\) has inertia of order four on \(E[\pi]\), since adjoining a fourth root is totally ramified and the original curve has good reduction. In particular \(\Psi_m(g)\) is a unit and the only root of unity of K congruent to 1 modulo m is 1. In the full elliptic-unit generators of Remark 4.3, a norm to a proper intersection \(H_b\cap F\subsetneq F\) is killed after applying e, by faithfulness. Otherwise \(m\mid b\), and the distribution formulas reduce its norm to a group-ring multiple of a generator at m. The factors \(\sigma-1\) in that remark cause no loss since some \(\sigma-1\) is invertible on e. Thus the projections of the displayed \(\eta\)'s generate the full e-part. As R is local and this part is of rank one, **some** g gives an element of exact divisibility \(p^a\) in the completed e-unit group. The upper bound (2) works for every g and uses no index equality.

Fix \(M=p^L\). Take distinct auxiliary primes \(q\nmid 6pmg\) of K splitting completely in \(F(\mu_M)\). Let \(K(q)\) be the degree M subfield of \(H_q\), and \(F(r)=F\prod_{q\mid r}K(q)\). The fields exist because the ray group at q is cyclic of order \((Nq-1)/4\). The cyclic factors are independent by total ramification and disjoint ramification, and \(\operatorname{Gal}(F(r)/K)=\Delta\times\prod_{q\mid r} C_M\). Define
\[
             \alpha_r=N_{H_{mr}/F(r)}\Psi_{mr}(g).
\]
For \(q\nmid r\), let \(\phi\) denote arithmetic Frobenius of q on \(F(r)\), and \(b_q=(Nq-1)/M\). Then
\[
 N_{F(rq)/F(r)}\alpha_{rq}=\alpha_r^{1-\phi^{-1}},
 \qquad
 \alpha_{rq}\equiv\alpha_r^{b_q\phi^{-1}}\pmod{Q}\quad(Q\mid q).
                                                               \tag{3}
\]
The first formula follows by transitivity of norms. For the second use the Robert congruence \(\Psi_{mrq}(g)^{Nq}\equiv\Psi_{mr}(g)\) at all primes over q. The map from \(\operatorname{Gal}(H_{mrq}/F(rq))\) to \(\operatorname{Gal}(H_{mr}/F(r))\) is onto with fibers of size \((Nq-1)/M\), since the full ray degree ratio is \(Nq-1\) and the added field has degree M totally ramified at q. Take the product over these fibers and invert the residue Frobenius. This proves (3) directly for our p.

## 4. Derivative and divisor relation

Choose a generator \(\tau_q\) of each added cyclic factor and put
\[
 D_q=\sum_{i=0}^{M-1}i\tau_q^i,\qquad D_r=\prod_{q\mid r}D_q.
\]
Then \((\tau_q-1)D_q=M-\sum_i\tau_q^i\). The class of \(\alpha_r^{D_r}\) modulo M-th powers is invariant under the added cyclic factors by induction using (3). Indeed for \(q\mid r\) the norm contributes the previous derivative to the power \(1-\phi^{-1}\), zero modulo M-th powers since q splits in F and the lower class is invariant.

Define \(\kappa_{r,L}\) by descending the e-projection of this class to F. Descent exists uniquely by Kummer theory and inflation-restriction. The outer obstructions involve \(H^i(\operatorname{Gal}(F(r)/F),\mu_M(F(r)))\) for \(i=1,2\). They vanish on e since the two factors of the Galois group commute and the e-part of the roots vanishes. In fact adjoining a p-extension cannot add \(\mu_p\) if absent, and otherwise its character on the p-torsion remains distinct from e. The construction commutes with decrease of L for an admissible r, using compatible generators. For a decrease from M to \(M'\mid M\), modulo \(M'\) each \(D_q\) is the lower operator multiplied by the norm of the kernel, as follows by writing \(i=i_0+tM'\). The norms of the Robert units across the two levels at fixed r agree by transitivity. Injective descent proves compatibility.

At primes not over r all valuations of a representative of \(\kappa_{r,L}\) are divisible by M by unramifiedness and the unit construction. At a new admissible q, the valuation vector of \(\kappa_{rq,L}\) above q has the same order in the divisor group modulo M as the residue vector of \(\kappa_{r,L}\) in
\[
      (\mathcal O_F/q\mathcal O_F)^\times/
                   ((\mathcal O_F/q\mathcal O_F)^\times)^M.
                                                               \tag{4}
\]
Represent the old class by a unit at the primes over q, using weak approximation. This statement parallels [Rubin, Proposition 8.10](https://swc-math.github.io/notes/files/99RubinCM.pdf#page=42). We include its proof for the degree-M fields used here.

Use the same integral group-ring lift of e modulo M at both levels to replace \(\alpha\) by its projected power, denoted \(\beta\). At levels r and rq write
\[
 \beta_r^{D_r}=x B^M,\qquad \beta_{rq}^{D_rD_q}=y C^M,
\]
where \(x,y\in F^\times\) represent the descended classes, x is a unit over q and \(B\in F(r)^\times,C\in F(rq)^\times\). Thus B is also a unit there. From the derivative identity and (3),
\[
          C^{\tau_q-1}=\zeta\,\beta_{rq}^{D_r}/B^{1-\phi^{-1}},
                   \qquad \zeta\in\mu_M(F(rq)).
\]
One may kill \(\zeta\) by raising this equality and both representations to the same group-ring power \(T\in\mathbf Z[\Delta]\) congruent to e modulo M. Indeed \(T\) annihilates roots of order dividing M and is the identity on the e-part modulo M. Rename the new representatives as before. On reduction at a prime above q the right side now equals
\[
      (x B^M)^{b_q\phi^{-1}}B^{\phi^{-1}-1}
        =x^{b_q}B^{Nq\phi^{-1}-1}\equiv x^{b_q}.
\]
Here \(\phi\) fixes F and acts as residue Frobenius on the lower field. The left side reduces to a primitive M-th root raised to \(-\operatorname{ord}_Q(y)\), since \(\tau_q\) generates tame inertia and the normalized valuation of C upstairs equals \(-\operatorname{ord}_Q(y)\) at \(Q\mid q\) in F. Raising a residue-field unit to \(b_q\) identifies its quotient by M-th powers with the M-th roots of unity. This proves the order assertion, including when the lower residue field inside \(F(r)\) has larger degree. The power on x is evaluated in the residue field of F, of order \(Nq\).

## 5. A finite-precision length inequality

Given a nonzero \(\kappa_{r,L}\) of order \(p^c\), one can choose an additional admissible q for which (4) has order \(p^c\), and, when \(A/(U_r+pA)\ne0\), the projected class of some \(Q\mid q\) is nonzero in this quotient. Here and below a new prime can avoid any finite list.

For detail put \(F_M=F(\mu_M)\). The restriction of a Kummer class from F to \(F_M\) preserves order by [Rubin, Lemma 9.3 and Proposition 9.4](https://swc-math.github.io/notes/files/99RubinCM.pdf#page=44). For a direct verification, \(\operatorname{Gal}(F_M/F)\) is a cyclic subgroup of \((\mathbf Z/M)^\times\), and its \(H^1\) on \(\mu_M\) vanishes. If a generator is nontrivial modulo p, subtraction of 1 acts invertibly. Otherwise write its p-adic distance to 1 as valuation t, \(0<t<L\). The cyclic norm has valuation \(L-t\) by binomial expansion, so its kernel is exactly the image of subtraction of 1. The trivial subgroup causes no problem. Also \(F_M/F\) has no nontrivial everywhere unramified p-quotient. The p-part of its degree is \(p^{L-1}\), all in the inertia at \(\mathfrak p\), since \(K_{\mathfrak p}/\mathbf Q_p\) is unramified, the cyclotomic extension totally ramified and \([F:K]\) prime to p.

On the absolute Galois group of \(F_M\) the Kummer character therefore has full order \(p^c\). Avoid the kernel of its \(p^{c-1}\) multiple. If a new class is needed, also avoid the kernel of any fixed nonzero \(\mathbf F_p\)-linear functional on \(A/(U_r+pA)\) pulled back by Artin reciprocity. This second homomorphism is still onto by the unramified quotient observation. The union costs at most \(2/p\) of the finite quotient. Apply Chebotarev over K in a common normal closure, choosing a prime above q realizing the desired representative. The resulting q splits in \(F_M\), and the Kummer Frobenius evaluation is precisely the power-residue test for (4). The full residue-vector order and membership of the projected prime class in the R-span are independent of the prime representative since conjugation acts through \(\Delta\). Thus the limiting lower proportion of suitable q among these split primes is at least \(1-2/p\), also after any fixed preceding choices.

Write \(p^{c'}\) for the order of \(\kappa_{rq,L}\). By §4, \(c'\ge c\). The e-part of \(F^\times\otimes\mathbf Z_p\) is torsion-free, since the only possible p-torsion comes from roots of unity. Hence the new derivative is divisible by \(p^{L-c'}\) modulo \(p^L\). Divide a lift by this power, obtaining a principal divisor in the completed module well defined modulo \(p^{c'}\). Its support modulo that power is over rq. The q-coefficient in the projected divisor module
\[
                  e\mathbf Z_p[\{Q:Q\mid q\}]=R\cdot eQ
\]
is a unit times \(p^{c'-c}\), since the original coefficient had order \(p^c\) modulo \(p^L\). Mapping to the class group gives
\[
             p^{c'-c} e[Q]\in U_r+p^{c'} A.                      \tag{5}
\]
No divisibility of an ideal class has been inferred merely by cancelling p in a finite group. Division was performed on a representative in the torsion-free multiplicative module first.

### Removing the largest remaining cyclic factor

In choosing q above impose that the new class in \(B=A/U_r\) have **maximal order** \(p^t\) in B, if B is nonzero. Indeed choose the functional by projecting onto one cyclic summand of greatest length t, reducing modulo p, and taking a nonzero \(\mathbf F_p\)-linear functional on k. Avoiding its kernel ensures a unit coordinate. The same lower proportion \(1-2/p\) applies. A class with such a coordinate generates a direct summand of length t, since one can replace the generator of that longest factor by this class via an invertible change of generators.

Now (5) implies \(t\le c'-c\). Otherwise the left side in B has order exponent \(t-c'+c>0\) which strictly exceeds the upper bound \(\max(t-c',0)\) for the right side. Consequently
\[
              \ell_R A/U_r-\ell_R A/U_{rq}=t\le c'-c.
\]
Iterate until nothing remains. The order exponents increase and are at most L, proving (2), even when L is small compared with the exponent of A. A residue observation of order at least \(p^{c_0}>1\) also gives (2) with \(c_0\) on the right.

## 6. Attainment, one fixed g and all elementary divisors

One can fix \(g=(4+i)\) for this entire family. At 17 the equation has 26 points including infinity by direct enumeration, so the Frobenius polynomial is \(P_{17}(X)=X^2+8X+17\), and \(P_{17}(17)=442\) is prime to all p in range. Thus \(17-\sigma_g\) acts invertibly on the e-part, where \(\sigma_g\) is arithmetic Frobenius. The modulus m is prime to 17 by good reduction. For any other allowed g' the Stark identity on p. 155 of Oukhaba–Viguié with \(m'=m\) gives, after norm and projection in completed units,
\[
       (17-\sigma_g)e\eta(g')=(Ng'-\sigma_{g'})e\eta(g).
\]
Indeed the two cross products agree after multiplication by the root count \(w_m\) in the ray field. This integer may be divisible by p but cancels in the torsion-free e-unit module. Thus \(e\eta(g)\) generates the entire elliptic-unit component and has divisibility exactly \(p^a\) relative to the ambient completed units.

List the elementary divisor lengths of A as \(t_1\ge\cdots\ge t_d>0\), then zeros. For any \(L>a\) the initial projected derivative has order exponent \(c_0=L-a>0\), since units inject modulo powers into the multiplicative group modulo powers. Apply §5 successively, selecting a maximal-order class at each step. Each gain \(c_i-c_{i-1}\) is at least \(t_i\), and their sum through d is at most \(L-c_0=a=\sum_i t_i\). Therefore every gain equals \(t_i\). Further primes may be added without loss by testing the current full order. At any j, no derivative with j factors can do better. In fact for a j-generated submodule U, the image of U in \(A/p^nA\) has length at most \(jn\). Thus
\[
       \ell_R A/U\ge \sum_i \min(t_i,n)-jn,
\]
which for \(n=t_{j+1}\) is \(\sum_{i>j}t_i\). Applying (2), with the zero derivative harmless since \(L>a\), proves the exact formula
\[
 \boxed{\min_{\omega(r)=j}(L-\log_p\operatorname{ord}\kappa_{r,L})
                  = \sum_{i>j}t_i\qquad(L>a).}                     \tag{6}
\]
The minimum allows only admissible factors, with the fixed g above. Here the order of the zero class is one. For \(j=d\) the extremizer survives reduction to precision one by §4. Conversely every nonzero derivative at precision one has \(d\le\omega(r)\) by (2). This proves (1). Attainment also works at exactly four factors when \(d\le4\). If the middle test in §1 succeeds then (2) gives \(d\le j+5-j-1=4\), proving the equivalence.

## 7. Absolute density gap and limits

A common **formula** for a sufficient depth, with no unknown class number, is \(L=12p^2\). Indeed \(H=\mathbf Q(E[p])\) contains F and has degree \(n\le2(p^2-1)\) prime to p. Extension on p-primary ideal classes is injective by norm. The elementary bound \(h_H<p^{6n}\) of F39, records/line-average §6, gives \(a\le\log_p h_H<12p^2\). One can also use any smaller proved bound exceeding a.

At this depth take four successive primes splitting in \(F(\mu_{p^L})/K\), but evaluate the derivative at precision one. If the base p-part vanishes, the **iterated** lower limiting success proportion is at least \((1-2/p)^4\). Indeed, after any fixed successful prefix under the construction in §5, the next choice has limiting lower success proportion \(1-2/p\) for that construction. After four steps (6) forces full order and reduction gives nonvanishing. Take the last prime cutoff to infinity first and the first cutoff last. With a fifth independent split prime to test the final residue vector modulo p one obtains at least \((1-2/p)^4(1-1/p)\), by the single Kummer avoidance with the same higher splitting field. For this last claim use the order-preserving injection at precision L on the final full-order class, then reduce the full-order residue modulo p. On support the four-factor success proportion is exactly zero for every cutoff by (2). These are absolute alternatives. As with F39, the distribution theorem itself supplies no independent positive lower bound for the measured nonvanishing event. In particular it is invalid to invoke the high-probability branch to deduce absence of support.

The uncomputed case \(A\simeq(R/p)^5\) would give \(s=6\), \(a=5\), and a zero result for every indicated test at \(j\le4\). This is an example of the algebra allowed by the bounds, without any assertion that it is realized. Even an external proof of finiteness of the base group would only leave an unspecified finite exceptional set here. Uniform nonvanishing, the bound \(s_p<6\) for every \(p\ge1783\), and the absolute real coefficient remain open in this argument.

## 8. Finite checks suitable for Lean

All variables here may be natural numbers. These checks isolate the arithmetic of the proof.

* If \(c>0\), \(c\le c'\), and \(t+c\le c'+(t-c')\) with truncated subtraction, then \(t+c\le c'\). This is the maximal-order step.
* If \(b=b'+t\), \(t+c\le c'\) and \(b'+c'\le L\), then \(b+c\le L\). This is the backward induction in (2).
* If \(s=4+2h\), \(d\le s\le d+1\), \(d\le j+b\), \(b+c\le L\), \(c>0\) and \(j+L\le5\), then \(s=4\) and \(h=0\).
* For the exact step, \(b+c=L\), \(b=b'+t\), \(t+c\le c'\), \(b'+c'\le L\) imply \(c'=c+t\) and \(b'+c'=L\).
* The check at 17 is \(1+\sum_{0\le x,y<17}\mathbf1_{y^2+7585x\equiv x^3\ (17)}=26\), and \(17^2+8\cdot17+17=442\).

The CM descent, unit index theorem, ray-field identities, reciprocity and Chebotarev are mathematical inputs outside those checks.
