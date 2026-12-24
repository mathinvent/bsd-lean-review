# F43. A valuation test using inert primes and the trace kernel over the CM field

## 1. Main result and conventions

Let $K=\mathbf Q(i)$, $\mathcal O=\mathbf Z[i]$, $E:y^2=x^3-7585x$ with full CM over K, and $\Omega_0>0$ the generator of the real part of the lattice $\Omega_0\mathcal O$ for $dx/(2y)$. Let $p\ge2347$ be prime. Choose $m\ge1$ distinct good rational primes $\ell$ inert in K with $v_p(\ell+1)=1$. For each choose a character of exact order p on $(\mathcal O/\ell)^\times$. Their product defines a Hecke character $\chi$ of K by the ray group since K has class number one and the characters kill the global units. In fact they kill all rational residue units, as $p\nmid\ell-1$. Write S for the corresponding m ideals of K. Each is totally tamely ramified in the cyclic degree-p extension $L/K$ cut out by $\chi$, and every other prime is unramified. For complex conjugation c, $\chi^c=\chi^{-1}$ by taking residue norms.

Use the Hecke character $\psi$ of E over K, chosen with $\psi^c=\bar\psi$. Define
$$
 P=\prod_{a=1}^{p-1}\left(\frac{L(\bar\psi\chi^a,1)}{\Omega_0}\right),
 \qquad s_p=\dim_{\mathbf F_p}\operatorname{Sel}_p(E/\mathbf Q).
$$
The period is divided out **once per factor**. Put $C=\operatorname{Res}_{L/K}E_L$, $A=\ker(C\to E)$ for the trace, and $J=\ker(\mathrm{cor}:\mathrm{Sha}(E/L)[p^\infty]\to\mathrm{Sha}(E/K)[p^\infty])$. On the nonzero-product branch one has
$$
 \boxed{\displaystyle
 v_p(P)=m+\tfrac12 v_p(\#\mathrm{Sha}(A/K))
       =4+\tfrac12 v_p(\#J)\ \ge\ s_p .}                           \tag{1}
$$
Here $P^2$ is rational, so the valuation is independent of the extension to algebraic numbers and normalized by $v_p(p)=1$. Set $v_p(0)=+\infty$ for the tests below.

Let M be the matrix of reductions of the four basis points from F18 in the one-dimensional spaces $E(\mathbf F_\ell)/p$. In particular a choice of bases does not affect its rank. Then
$$
 \boxed{\displaystyle
 m=4\quad\Longrightarrow\quad
 \left(v_p(P)=4\ \Longleftrightarrow\
    \operatorname{rank}M=4\ \text{and}\ \mathrm{Sha}(E/\mathbf Q)[p]=0\right).}
 \tag{2}
$$
This includes the implication from the right to $P\ne0$, using the CM newform rank-zero converse in §6. The argument needs the marked rank and basis and the published theorems specified below. It does not invoke F41's determinant, unit system, class dimension or support criterion.

## 2. The CM rank-zero theorem and the period

Over a splitting field A is the kernel of summation $E^p\to E$, hence connected. Its integral multiplicity lattice is the augmentation ideal $I$ in $\mathbf Z[G]$, $G=\operatorname{Gal}(L/K)=\langle\sigma\rangle$. The quotient by the diagonal has lattice $\mathbf Z[G]/\mathbf Z\sum_g g$ and identifies with $A^\vee$ by the dual trace sequence. Multiplication by $\sigma-1$ on the quotient is an integral isomorphism onto I. In particular $A^\vee\simeq A$ over K. This is not an assertion that the induced polarization is principal.

The algebra of K-endomorphisms is the integral centralizer of G on the Gaussian multiplicity lattice. Indeed all geometric endomorphisms of E are defined over K. The rational centralizer over K is the field $B=K(\zeta_p)$, since $K\cap\mathbf Q(\zeta_p)=\mathbf Q$ by ramification at 2. The integral centralizer contains $\mathbf Z[i,\zeta_p]=\mathcal O_B$ by the coprime discriminants, and consists of integral elements. Hence it is exactly the maximal order, and $[B:\mathbf Q]=2\dim A$. The two sets of CM characters in the Tate representation are $\psi\chi^a$ and $\bar\psi\chi^a$ for $1\le a<p$, by decomposition of I. Conjugating ideals exchanges the two sets, so
$$
 L(A/K,1)=P^2\Omega_0^{2(p-1)} .
$$
If $P\ne0$ all these factors are nonzero. This checks the Serre–Tate nonvanishing hypothesis of [Burungale–Flach, Theorem 1.2 and Corollary 6](https://arxiv.org/pdf/2206.09874#page=7), applied **over K**. Consequently $A(K)$ and $\mathrm{Sha}(A/K)$ are finite and
$$
 L(A/K,1)=\Omega(A)
    \frac{\#\mathrm{Sha}(A/K)\prod_w c_w(A)}
         {\#A(K)\,\#A^\vee(K)} .
 \tag{3}
$$

Here $\Omega(A)/\Omega_0^{2(p-1)}$ is a rational p-unit. To check precisely the p-part, write $\Lambda$ for the integral Lie lattice of A in the trace-zero subspace of L, using the differential of E to identify the Lie algebra of C with L. At all places above p it is the kernel of trace on $\mathcal O_L$, since the extension is unramified there and the trace morphism on good models is smooth and split after finite étale extension. Equality of these lattices at other primes is unnecessary. As $\mathcal O$ is principal take an $\mathcal O$-basis of $\Lambda$. Use all p embeddings of L above the chosen embedding of K, and express the resulting columns in the basis $e_j-e_p$ of I. Their determinant d belongs to K: the cyclic permutation of p slots has determinant one on I, so d is invariant. At primes over p the embedding matrix of $\mathcal O_L$ is invertible after unramified splitting, and so is its restriction to the trace kernel. Thus d is a unit there, even though division by p would not be an integral splitting. The Betti lattice at the complex place is $I\otimes \Omega_0\mathcal O$. Comparing its real determinant with the Lie lattice gives $\Omega_0^{2(p-1)}/|d|^2$ in the integral determinant convention of (3). Equivalently the Gaussian discriminant cancels the complex factor in the invariant volume convention. This proves the stated p-unit assertion.

## 3. Components, local norms and global torsion

At each $w=(\ell)$ in S write $F=K_w$ and $T=L_{w'}$. The residue field is $k=\mathbf F_{\ell^2}$. Rational Frobenius at $\ell$ has trace zero, so its square on E is $[-\ell]$. Thus
$$
 E(k)=E[\ell+1],\qquad E(k)[p]\simeq(\mathbf Z/p)^2.
$$
This notation means equality with the geometric torsion subgroup. The extension $T/F$ is totally ramified. On the residue group the local trace is multiplication by p. On the formal group it is onto, since it contains multiplication by p on the base formal group, an isomorphism as $\ell\ne p$. Hence the local norm index is $p^2$.

The component order $c_w(A)$ is also $p^2$. In detail, the Weil restriction of the good model over $\mathcal O_T$ is the Néron model of C by the mapping property and smoothness. Its trace to the base model of E is smooth because the derivative restricted to the diagonal is multiplication by the unit p. Its kernel is a smooth model with the Néron mapping property by factorization, hence is the Néron model of A. Over the residue field, reduction of the Weil restriction to E has connected kernel filtered by additive groups, using successive lifts through the nilpotent ideal in $\mathcal O_T/\ell\mathcal O_T$. Trace on this special fiber factors through multiplication by p on E, since it is the sum of the conjugates on reduction. The component group of the trace kernel is therefore $E[p]$, rational over k.

Away from S, unramified descent identifies the geometric component group of A with that of a product of $p-1$ copies of E. At the good places it vanishes. At the bad places E remains potentially good and the geometric component order is at most four. In particular there is no p-part. The trace on points at an unramified good place is onto: norm on the finite reduction is onto by Lang's theorem and cyclic cohomology, and on each successive formal quotient the finite field trace is onto, giving surjectivity by completeness. At the bad places the trace contains multiplication by p on the base, which is onto there. Indeed at the odd bad places reduction is additive. At the place above 2 the following additional check rules out a new good ordinary group of large order: the residue field has order two, and any identity component has at most $2+1+2\sqrt2$ points in the elliptic case and at most three in the linear cases. The kernel of reduction is pro-2. Complex places give no index.

The marked rank over K is eight, and $E(K)[p]=0$. For the latter and the rank, split under complex conjugation after inverting 2. Multiplication by i interchanges the eigenspaces, and the plus part comes from the rational points. The same observation for Selmer groups yields
$$
 \dim_{\mathbf F_p}\operatorname{Sel}_p(E/K)=2s_p,\qquad
 \dim_{\mathbf F_p}\mathrm{Sha}(E/K)[p]=2(s_p-4).
 \tag{4}
$$
Indeed restriction and corestriction split the plus part since p is odd, with Kummer conditions preserved locally. The minus part is its image under i.

If $E(L)[p]$ were nonzero, a p-group acting on that space would have nonzero invariants. Thus $E(L)[p]=0$ and $A(K)[p]=A^\vee(K)[p]=0$. On the nonzero branch the finite rational groups in (3) therefore contribute no p-part. The period and components prove the first equality of (1).

## 4. Restriction and corestriction

Continue on the nonzero branch. Since $A(K)$ is finite there is no rank growth in L. The quotient of $E(L)$ by its torsion has trivial G-action by rational equality of the ranks, and the torsion has order prime to p. Its higher G-cohomology vanishes. Therefore $H^1(G,E(L))=0$ and
$$
 \#(E(K)/\operatorname{Tr}E(L))=p^8 .
$$
For the first assertion use also $H^1(G,\mathbf Z^8)=0$ with trivial action. For the second the norm on the free quotient is multiplication by p and is surjective on invariant torsion.

Inflation-restriction now gives injection on the base obstruction group, carrying $\mathrm{Sha}(E/K)[p]$ into J because corestriction after restriction is p. The trace sequence gives
$$
 p^8\,\#J=\#\mathrm{Sha}(A/K)[p^\infty]\,p^{2m}.
 \tag{5}
$$
For details, use [Milne, Arithmetic Duality Theorems I.6.26(b)](https://jmilne.org/math/Books/ADTnot.pdf#page=100) on A at p. Localization in degree one is onto the direct sum because the group for A is finite and the dual rational group has trivial p-completion. In the long exact trace sequence the kernel of $H^1(K,C)\to H^1(K,E)$ is the image of $H^1(K,A)$ and the same holds locally. Shapiro identifies these maps with corestriction. A class in J lifts to $H^1(K,A)[p^\infty]$, and its localizations lie in the local norm quotients. Changing the lift adds the image of the global norm quotient. Surjectivity of localization realizes every such local tuple. Thus one has the exact sequence
$$
 0\to\ker f\to\mathrm{Sha}(A/K)[p^\infty]\to J
       \to\operatorname{coker} f\to0,
 \qquad f:E(K)/\operatorname{Tr}E(L)\to
           \bigoplus_w E(K_w)/\operatorname{Tr}E(L\otimes_K K_w).
$$
This proves (5) and the second equality and inequality of (1) by (4). Finiteness of the full base group is not used.

## 5. A residual Selmer calculation that does not assume the product is nonzero

Let $\eta=\sigma-1\in\operatorname{End}_K(A)$. Then $p$ is a unit times $\eta^{p-1}$ in $\mathbf Z[\zeta_p]$, and $A[\eta]=E[p]$ embedded diagonally in the trace kernel. Over K this identifies the $\eta$-Selmer group of A and the p-Selmer group of E with two systems of local conditions on the **same** global cohomology group.

Away from S the two conditions agree. At good places of residue characteristic different from p both are the unramified condition by good reduction and Lang's theorem. Over places above p the models are abelian schemes. After unramified splitting the kernel is diagonally $E[p]$ as a finite flat group scheme, and $\eta$ is a finite flat isogeny by the product description. Both local conditions are the image of flat degree-one cohomology of this same kernel over the integer ring, since torsors of the smooth abelian schemes there are trivial by Lang's theorem and lifting. At bad places the ambient $H^1(K_w,E[p])$ is zero: the Kummer quotient is zero by §3 and is self-annihilating by local Tate duality.

At a place in S the two Kummer conditions have zero intersection. Indeed the ordinary condition for E is unramified. Suppose $Q\in A(F)$ gives an unramified $\eta$-class. For $\eta P=Q$ the cocycle on inertia is identically zero, since inertia acts trivially on $A[\eta]=E[p]$. Thus $P$ lies in $A(F^{\rm nr})$. Over the totally ramified splitting field of A its slot reductions all agree, so $Q=(\sigma-1)P$ reduces to zero in each slot. The subgroup of $A(F)$ reducing to zero in the slots is a closed subgroup of the formal group over T and is pro-$\ell$. Multiplication by p is invertible on this subgroup, which is stable under $\sigma$. Since $\eta$ divides p, Q is $\eta$-divisible in $A(F)$ and its class is zero.

Write $t_S$ for the rank of the reduction map on $\operatorname{Sel}_p(E/\mathbf Q)$ to the m rational ordinary local spaces and $r_S=\operatorname{rank}M$. Under restriction to K the image has dimension $2t_S$: at each prime the plus part is the rational ordinary quotient, and i interchanges it with the minus line. The rational ordinary quotient is one-dimensional since $\#E(\mathbf F_\ell)=\ell+1$ and $v_p(\ell+1)=1$. In particular the ordinary Selmer classes with zero localizations at S form a subspace of $\operatorname{Sel}_\eta(A/K)$ of dimension $2(s_p-t_S)$.

If $t_S=m$, these are **all** the $\eta$-classes. Pair any such class with every ordinary global Selmer class using the Weil pairing, sum the local invariants, and apply global reciprocity. Contributions outside S vanish by local Kummer orthogonality. Since the ordinary classes surject onto the sum of the ordinary local spaces over S, the given class must lie in the self-annihilating ordinary spaces at S. The intersection calculation forces zero localization there. Hence
$$
 t_S=m\quad\Longrightarrow\quad
 \dim_{\mathbf F_p}\operatorname{Sel}_\eta(A/K)=2(s_p-m).
 \tag{6}
$$
For $m=4$ and $r_S=4$ this identifies the group with $\mathrm{Sha}(E/K)[p]$ via the ordinary Kummer quotient: the point space maps isomorphically to the full direct sum, and subtracting points cancels precisely the localizations. If $r_S<4$ the point space alone gives at least $2(4-r_S)$ independent strict classes. On the nonzero-product branch $\operatorname{Sel}_\eta(A/K)=\mathrm{Sha}(A/K)[\eta]$ since $A(K)$ is finite of order prime to p. Consequently one obtains the further bounds
$$
 v_p(P)\ \ge\ m+\max\{s_p-t_S,\ 4-r_S\}.
 \tag{7}
$$
If $t_S=m$, equality $v_p(P)=s_p$ on this branch is equivalent to the entire p-primary group of A being killed by $\eta$. For $m=4$ and full point rank this proves (2) on the nonzero branch, since a nonzero p-primary group has nonzero $\eta$-kernel.

## 6. Removing the nonzero-product proviso from (2)

Suppose $m=r_S=s_p=4$. By (6) the $\eta$-Selmer group vanishes even without a nonvanishing hypothesis. Then $A(K)/\eta A(K)=0$ and $\mathrm{Sha}(A/K)[\eta]=0$. As p is a multiple of a power of $\eta$ by a unit, this implies $A(K)/pA(K)=0$ and $\mathrm{Sha}(A/K)[p]=0$. Thus $H^1_f(K,V_p A)=0$ for the rational Tate module by Kummer and the usual identification with Bloch–Kato local conditions for abelian varieties.

Apply [Burungale–Tian, Theorem 3.1](https://arxiv.org/pdf/2506.03465#page=5), the converse for CM newforms of even weight, not merely its elliptic-curve corollary. For each $1\le a<p$ take the weight-two CM theta newform of $\psi\chi^a$ (or the conjugate convention). The characters are primitive, as the conductors are coprime and each local ramified factor is nontrivial. They are not invariant under conjugation because of their infinity types. The forms have trivial nebentypus since $\chi$ is trivial on rational ideles. The associated weight-two representation in the central twist convention restricts over K, after extension to $\overline{\mathbf Q}_p$, to the two characters of that induced representation, both occurring in $V_p A$. Indeed $V_p C$ is $V_p E$ tensored with the regular representation of G and $V_p A$ removes exactly the trivial multiplicity. For the cohomological convention, $H^1_{\rm et}(1)$ identifies with the rational Tate representation by the polarization, and dualizing the multiplicity merely permutes the nontrivial characters. This argument uses a finite coefficient extension containing the eigenvalues and characters. Rational decomposition suffices even though p divides $|G|$.

Bloch–Kato local conditions respect restriction and direct summands, so restriction to K annihilates the corresponding rational Selmer space over $\mathbf Q$. Restriction is injective over these coefficient fields by corestriction. Theorem 3.1 gives nonzero central value of each of the theta newforms. Conjugation of ideals now gives $P\ne0$. Applying (1) and (6) proves $v_p(P)=4$. The other direction was already proved, since finite valuation excludes zero. This also shows that the valuation-four test has the same truth value for every choice of the local nontrivial characters at a fixed full-rank set.

This is a second proof of an exact arithmetic equivalence on the cited inputs, rather than proof that either side succeeds uniformly. Nonzero complex factors alone allow valuation greater than four. The remaining task is to prove minimal valuation from independent information on their normalized product.

## 7. Minimum over all lengths, without an elliptic-unit comparison

The proof in §6 actually needs just $t_S=m=s_p$, since this is what makes (6) zero. Conversely if $m=s_p$ and $v_p(P)=m$, then (7) gives $t_S=m$. At this length the result is independent of the choice of the m nontrivial characters.

There are always lists with $t_S=m=s_p$. Here is a direct proof avoiding any previous point or Selmer density formula. Set $V=E[p]$ and $M_0=K(E[p])$. The CM image over K is $(\mathcal O/p)^\times$. Indeed, by the CM Artin description, taking Gaussian generators congruent to 1 modulo the fixed conductor and arbitrary units modulo p by the Chinese remainder theorem realizes every such multiplier. The same argument modulo $p^2$ realizes $1+p$. Complex conjugation acts by conjugation on the ring. Thus $\operatorname{Gal}(M_0/\mathbf Q)$ has order prime to p, V is irreducible over $\mathbf F_p$ (the two split lines are interchanged, and the inert Cartan acts transitively on nonzero vectors), and the scalar $-1$ occurs.

Take a nonzero rational Selmer class C that vanishes on all rows selected so far. Its restriction to $G_{M_0}$ is a nonzero homomorphism by inflation-restriction and the prime-to-p order. Its image is V by irreducibility. The resulting extension is disjoint over $M_0$ from $K(E[p^2])$, because conjugation by the scalar $-1$ acts by negation on V and trivially on $\operatorname{Gal}(K(E[p^2])/M_0)$ by abelianness over K. On $K(E[p^2])$ prescribe the product of complex conjugation with the multiplier $1+p$. Its cyclotomic determinant is $-(1+p)^2\equiv-1-2p\bmod p^2$, and its action g on V has eigenvalues $1,-1$. Over this fixed element all cocycle values of C occur by disjointness, so choose a lift with nonzero image in $V/(g-1)V$. Nonvanishing in the coinvariants is invariant under conjugacy: conjugating the cocycle value transports it by the conjugating element up to a coboundary. Chebotarev now supplies a fresh good inert rational prime with exactly the required valuation and nonzero unramified localization of C. Adding that row increases the rank. Iteration proves existence for every fixed p.

Together with (1), (2) and (6) this proves
$$
 \boxed{\displaystyle
 \min_{S,\chi} v_p(P)
 =\min\{|S|:\text{some allowed }\chi\text{ has }v_p(P)=|S|\}=s_p.}
$$
This minimum is finite even if the base obstruction group is infinite. The conclusion is independent of F40–F42's Euler-system index and the argument relating a derivative to the first local coefficient. It can be compared with the distinct minimum in the F43 units review on that review's additional hypotheses. Neither existence at length $s_p$ nor the equality of the two minima identifies their value as four.
