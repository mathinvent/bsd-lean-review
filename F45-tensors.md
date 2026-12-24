# F45. Bounded comparisons on four primes

## 1. The finite statement

Fix $E:y^2=x^3-7585x$, $K=\mathbf Q(i)$, $p\ge2713$ prime. Use the marked Mordell–Weil, CM, pairing, converse and local hypotheses of F44, tame44 and local44. Use the F40 relative class bound (check-units40 §1, estimate A) with the earlier strict Selmer identification. In particular
$$
 D=\mathrm{Sel}_p(E/\mathbf Q),\quad P=E(\mathbf Q)/pE(\mathbf Q)\subset D,\quad
 \dim P=4,\quad s=\dim D,\quad e=s-4=\dim\mathrm{Sha}(E/\mathbf Q)[p].
$$
Here $e$ is even by F44, and $s\le a+1<0.97(p^2-1)+1<p^2-2$ by F40 with the local norm at most $p^2$. The letter $e$ denotes excess dimension, not a ramification index. No finiteness of the entire obstruction group is assumed.

Use distinct good inert rational primes $\ell$ away from $102p$ with $p\mid\ell+1$, of depth $v_p(\ell+1)$. Each gives a row $L_\ell$ on D as in F44. Its restriction to P is known from point reduction. Fix **any three** anchors $\ell_1,\ell_2,\ell_3$ of point rank three, the first of depth at least three. Choose fixed local ray generators of orders $p^3,p,p$ respectively. Vary a fourth prime $\ell_4$ of depth three giving point rank four and a local generator of order $p^3$. At either deep prime the corresponding order-p generator is the $p^2$-th power.

For $\varnothing\ne T\subset\{1,4\}$ take order $p^3$ on T and p everywhere else. Form the valuation $v_T$ of the product of primitive central values normalized by $\Omega_0$ per factor, as in local44 §1, with infinity for zero. Set
$$
 w_T=|T|+(4-|T|)p^2,\qquad
 h_T=\min\{v_T-w_T,2p^2\}.
$$
Write $h_1,h_4,h_{14}$ for the three numbers. They are computable using just the reductions of torsion values modulo p and the power series in §3. Put
$$
 n=2p^{17+2p^2+\binom{p^2}{2}},\qquad
 X_p=(15170p\,n)^{12577n}.                                          \tag{1}
$$
On the paper inputs the following assertions hold.

* If $e=0$, all three numbers are zero on every such tuple.
* If $e>0$, there exists $\ell_4\le X_p$ and a generator with $|h_1-h_4|\ge2$. The two primitive products compared here have the same conductor, degree and local weight.
* For every e there exists $\ell_4\le X_p$ and a generator with $h_4=e$ and $h_1+h_{14}\ge3e$. In particular the maximum on this tuple is at least $3e/2$.
* Consequently $e=0$ **if and only if** $h_1=h_4$ throughout this finite search. A weaker sufficient comparison is $2\max h_T<3\min h_T$ on every tuple with positive minimum. Occurrences of a zero minimum already force $e=0$. Both tests use only a finite range determined by p. The best possible moving-prime value of $h_4$ in this range is exactly e.

The existential assertions may take different generators or primes. There exist initial anchors within the same bound by §4. The size of (1) makes this a theoretical finite comparison. Establishing equality throughout the indicated family for **every** remaining p is open.

## 2. The form on the part left after the point conditions

Four independent point rows imply rank four on D. The strict kernel
$$
 U=\bigcap_{j=1}^4\ker L_{\ell_j}
$$
maps isomorphically to $D/P$ because it is a complement to P. For each j let $B_j$ be the one-place form on $\ker L_{\ell_j}$ restricted to U, in the additive character coordinate supplied by the order-p generator. This restriction is exactly the form for the j-th direction on the common strict space. Indeed at any other selected place the j-th ray character is locally trivial because its Frobenius is a rational scalar. The strict classes restrict to zero as actual cocycles there since $E[p]$ is locally trivial as a representation. In the pairing computation one may use the zero local lift there in either sequence. Elsewhere use identical lifts and the same cochain primitive. This is the restriction proof in check-local44 §2 with three extra places.

Put $\nu_T=\dim\operatorname{rad}(\sum_{j\in T}B_j)$. F44 gives
$$
 h_T\ge e+\nu_T,\qquad h_T=e\iff \nu_T=0.                           \tag{2}
$$
In detail, the mixed trace variety A has $2(v_T-w_T)=v_p\#\mathrm{Sha}(A/K)$ on the nonzero branch. Its first kernel, for $\eta=\sigma-1$, has order $p^{2e}$. The image from the second kernel under $\eta$ has dimension $2\nu_T$ by the local correction of local44 §4 and tame44 §§3–4. Thus the second kernel has order $p^{2e+2\nu_T}$. This proves the inequality, also true at infinity. If the radical is zero then the second lift image is zero, the auxiliary rational Selmer spaces vanish and the CM converse gives nonvanishing before applying the valuation formula. This proves the converse in (2). The cap leaves (2) intact because $e+\nu_T\le2e<2p^2$.

Extend the three fixed rows by any fourth row L on D completing point rank. For the proof only, choose L on all of D. Then U, $B_1$ and the two other fixed restrictions are fixed. The commutator construction of tame44 §6 and §4 below realizes any desired fourth alternating form on U at a prime in (1). Indeed it prescribes a form on $\ker L$ and every alternating form on U extends to that hyperplane by choosing a complement. This step never replaces D by P.

When $e=0$ formula (2) settles all claims. Otherwise if $B_1$ is singular, choose $B_4$ nonsingular. If $B_1$ is nonsingular, choose $B_4=0$. In both cases exactly one of the two has zero nullity. The other has nullity at least two by parity. Equation (2) proves the two-product assertion.

For the stronger three-product conclusion write $U=V\oplus R$ where $R=\operatorname{rad}B_1$. Then $B_1=C\oplus0$ with C nonsingular, hence R has even dimension. Prescribe $B_4=-C\oplus J$ for a nonsingular alternating J on R. Zero-dimensional blocks are allowed. This makes $B_4$ nonsingular and the two radicals of $B_1$ and $B_1+B_4$ equal to R and V, respectively. Their dimensions sum to e. Adding the two inequalities (2) proves the result.

## 3. A residue computation without large factorials

Use $f=(1+i)^3 7585$, the primitive torsion points $U_j$ and the function H of local44 §5. Denote the reductions of $H(\sum[x_j]U_j)/f$ by $u_x$. Let $\Lambda_j(x_j)$ be the nonnegative representative for the generator exponent at its largest available order used here, and $\lambda_j$ its reduction modulo p. For each T put $b_j=1$ on T and $b_j=p^2$ elsewhere. In the residue algebra compute the polynomial
$$
 D_T(Z)=\sum_x u_x\prod_{j=1}^4
 \frac{(1+Z)^{b_j\Lambda_j(x_j)}-1}{Z^{b_j}}
 \pmod {Z^{2p^2}} .                                               \tag{3}
$$
The divisions are exact in characteristic p. On inactive coordinates one may use representatives modulo p, since a change by p in the exponent before multiplying by $p^2$ affects the divided expression only from degree $p^3-p^2$ onward.

The order of (3), with value $2p^2$ for the zero polynomial in this quotient, equals $h_T$. To prove it put $\varpi=\zeta_{p^3}-1$. The order of p in this parameter is $p^2(p-1)$. In the integral central sum for $v_T$, replacing all characters by their differences from 1 changes the sum only at order at least $w_T+p^2(p-1)-p^2$. Indeed the omitted coordinates cost a factor $-(\ell_j+1)$ each, by the exact trace law, with rational scalars preserving all remaining weights. This is beyond the cap. Also $w_T+2p^2\le5p^2+1<p^2(p-1)$. The unramified coefficient ring after adjoining $\varpi$, modulo $\varpi^{w_T+2p^2}$, is thus the truncated polynomial algebra over its residue field by the Eisenstein relation. Taking the coefficient sum there and removing $Z^{w_T}$ gives (3). F44's identification with the valuation uses only the unchanged p-unit factor from the CM character sum.

For a singleton $T=\{j\}$ all inactive divided factors are constant through degree $p^2-1$. For $0\le k<p^2$ the coefficient becomes
$$
 [Z^k]D_{\{j\}}=\sum_x u_x\binom{\Lambda_j(x_j)}{k+1}
                                      \prod_{i\ne j}\lambda_i(x_i).  \tag{4}
$$
The binomial is an integer reduced modulo p. In particular no division by a multiple of p is made. Every coefficient below e vanishes. The coefficient at e is nonzero exactly on a nonsingular $B_j$. Because $e<p^2-2$, the two-product equality test alone also works with (4) truncated at $p^2$ and zero assigned order $p^2$. This gives a comparison at bounded precision in the residue field even for excess at least p. One must still test the existence of a difference or equality on the indicated full range.

## 4. Controlling the ramification and the least auxiliary prime

Here are details for (1). Let $M=K(E[p])$, $M_4=K(E[p^4])$ and $\mathcal B$ be the Gaussian primes over $2,5,37,41,p$. There are at most nine. Use a rational basis of D and the cocycles $x_j$ of tame44 §6, normalized to vanish on complex conjugation c. At primes outside $\mathcal B$ the representation is unramified and the Selmer classes are unramified, so these cocycles vanish on inertia. For every $j<k$ choose a primitive $r_{jk}$ of the cup product with $i x_k$ as there. Such primitives exist by ordinary Kummer orthogonality and the global Brauer injection.

The primitives can all be taken unramified outside $\mathcal B$. Initially each continuous cochain has finite image and factors through a finite quotient, so only finitely many extra places occur. At one such place its inertia restriction is a homomorphism to $\mu_p$ since the two cocycles are unramified and the local action on $\mu_p$ is unramified. The group of these homomorphisms is one-dimensional over $\mathbf F_p$ by tame inertia. A Kummer cocycle for a generator of that Gaussian prime is a generator on inertia, since adjoining its pth root over the maximal unramified extension gives a totally ramified degree p extension. It is unramified at all other primes away from p, by the unit condition. Subtract appropriate multiples of these global cocycles. The differentials are unchanged. Finally take the anti-invariant projection for c, preserving the ramification set because $\mathcal B$ is stable. The cup product is anti-invariant, so the projected primitives have the same prescribed differential. In additive coordinates $r_{jk}(cgc^{-1})=r_{jk}(g)$.

To bound the common field, on $G_M$ take the simultaneous zero set of all the $x_j$ and $r_{jk}$. This is a subgroup. The tuple law is addition with the extra central terms $-e_p(x_j(u),i x_k(v))$ in the primitive coordinates, by the differential identity. The index is at most $p^{2s+\binom{s}{2}}$. This subgroup is normal over K even though the primitives are cochains. For an element h in the zero set and $g\in G_K$, one has $x_j(gh)=x_j(g)$ and $r_{jk}(gh)=r_{jk}(g)$, and the actions of gh and g on the coefficients agree. Applying the cocycle and primitive equations to $(gh,g^{-1})$ and $(g,g^{-1})$ gives zero at $ghg^{-1}$. Conjugation by c also preserves the subgroup by normalization. Its field is therefore Galois over $\mathbf Q$ and unramified outside the rational primes below $\mathcal B$.

Compose this field with $M_4$ and $R_0=M(\sqrt[p]{q}:q\text{ generates a prime in }\mathcal B)$. The latter is Galois over $\mathbf Q$ because Gaussian units have pth roots in K. Its degree over M is at most $p^9$. CM gives $[M_4:K]\le p^8$. The compositum F is Galois over $\mathbf Q$ of degree $d\le n$ and ramified only at primes dividing $15170p$. Its discriminant satisfies
$$
 |d_F|\le (15170p\,d)^d .
$$
Indeed at a rational prime r with ramification index a the local different exponent is at most $a-1+a v_r(a)$. Over the maximal unramified local subfield use a uniformizer with Eisenstein polynomial of degree a. Its derivative generates the different and the leading term has that valuation. The other nonzero terms have distinct valuations modulo a, so none can cancel it. Summing with residue degrees gives $v_r(d_F)\le d(1+v_r(d))$ using $a\mid d$. Multiplication gives the displayed bound.

The required Frobenius prescription takes place inside F. Over M the image of the Selmer cocycles is all $E[p]^s$ by the irreducibility and restriction proof in tame44 §6. It stays full after adjoining $M_4$ and $R_0$ because scalar negation acts oppositely on the cocycle image and those abelian groups. Also $M_4$ and $R_0$ are disjoint over M since the Cartan acts trivially on the former relative group and cyclotomically on the latter. Take a lift of c times a kernel element acting as $1+p^3$ on $E[p^4]$, trivially on $R_0$, and with the required plus projections on the Selmer cocycles. Such a scalar is available by the CM image computation of F43. Its determinant gives depth exactly three. Products of commutators with one pair of nonzero coordinates as in tame44 (8) vary each primitive independently without changing those data. Upon squaring the lift they add twice the prescribed value. Local Tate duality at the moving prime converts the primitive values to an arbitrary alternating form on the one-place strict hyperplane as in tame44 (9). The fixed bad and p-adic contributions vanish because the squared Frobenius acts trivially on $R_0$. Rescaling the ray generator by an allowed nonzero scalar absorbs the common nonzero normalization. Every order-p generator on the residue group lifts to order $p^3$ at depth three.

Apply [Ahn and Kwon, Theorem 1.1, Annales de l'Institut Fourier 69 (2019)](https://doi.org/10.5802/aif.3274) to F over $\mathbf Q$. A rational prime in the prescribed conjugacy class is available by $|d_F|^{12577}\le X_p$. One can also use [Kadiri and Wong, Theorem 1](https://arxiv.org/pdf/2105.14181#page=1) to replace 12577 by 310. Choose a prime above the rational prime realizing the selected representative. The depth excludes all the small primes in the setup. The fourth point row is independent of the first three, which excludes accidental equality with any anchor. Selection of four distinct prescribed independent point rows by the same argument also gives the asserted initial availability. The comparison hence needs no unbounded search for a witness at a fixed p, although the explicit bound is very large.

## 5. Dispersal under one moving prime, and a common-depth alternative

Keep the anchors and characters of §1 fixed. Sample the moving prime with depth three and point rank completing those anchors, using a common increasing bound and taking the limit at fixed p. Use a uniform generator at the moving prime. Conditional on its row, the form $B_4$ on U is uniform among alternating forms. The reason is the translation of the primitive tuple by arbitrary commutators in §4. When sampling all primes, retain the additive contributions of the fixed places by first conditioning on the images in $R_0$ and $M_4$ and on the Selmer cocycle values. The exceptional terms then have fixed values by check-tame44 §3. The translation preserves that conditioning and multiplies the primitive shifts by two upon squaring the inert lift. The extra fixed anchors contribute zero to the one-place formula by restriction. A uniformly chosen prime over the moving rational prime samples Frobenius representatives uniformly. Conjugation into the fixed residual representative preserves the row kernel and the family of generator choices. The disjointness argument ensures the row condition has positive density.

If $e>0$ write
$$
 r=\prod_{j=1}^{e/2}(1-p^{1-2j}),\qquad q=1-r,\qquad
 1/p\le q\le\frac{p^{-1}}{1-p^{-2}}<1/2 .
$$
Here r is the nonsingularity probability by successively exposing a nonzero first row and splitting off a plane, as in F44 extension §2. Conditional on the row, $B_1$ on U is fixed. If it is singular then $h_1\ne h_4$ at least when $B_4$ is nonsingular. If it is nonsingular then $h_1\ne h_4$ at least when $B_4$ is singular. Thus the lower relative density of discrepancy is at least $1/p$. Only the regularity events are asserted to have limiting densities here.

A version using no deep primes has three arbitrary fixed point-independent anchors of depth one and fixed generators. Vary the fourth prime at depth one, completing the point rank. Let $v$ denote the unadjusted common-order valuation. Then
$$
 \min \min(v,2p^2)=s,\qquad
 \max \min(v,2p^2)\ge2s-4,                                          \tag{5}
$$
over fourth primes through (1) and generators. Fix its row L as before and set $C=B_1+B_2+B_3$ on U. Prescribe $B_4=J-C$ and $B_4=-C$ in two searches, with J nonsingular. Apply (2) before the cap with $w=4$. Use $1+p$ instead of $1+p^3$ on the torsion field in §4. Since $s<p^2$, the indicated cap retains both bounds. If $s=4$ the capped values are all four. For $s\ge6$ the maximum is at least $4/3$ times the minimum. Thus a strict upper ratio below $4/3$ suffices in (5). Here, unlike (3), one may need higher precision than reduction modulo p to read the capped valuations. Coefficients known modulo $p^{2p+3}$ suffice since $(2p+3)(p-1)>2p^2$.

## 6. Correlations among all directions on one quartet

Sample four independent primes at fixed depth three, conditioning on point rank four, with independent uniform generators. Excluding equal primes does not affect limits. For $z\in\mathbf P^3(\mathbf F_p)$ take the support T of a representative, use orders $p^3$ there and p elsewhere, scaling the top generators by lifts of the nonzero entries. The normalized excess $h_z$ is defined as in §1. Choose any fixed lift rule. The indicator $\mathbf1_{\{h_z=e\}}$ is unaffected by the rule or representative, since (2) uses $\sum z_i B_i$ only up to nonzero scalar. Conditional on the rows the four forms on U are independent uniform by the translation argument. At $e>0$, each indicator has mean r. Any two are independent because two distinct projective vectors are linearly independent, giving a surjective linear map to two copies of the space of alternating forms. The two moments do not depend on the conditioning rows.

For $N=p^3+p^2+p+1$ let Y count directions with $h_z=e$. Then
$$
 \mathbf E\left[(Y/N-r)^2\right]=rq/N.
$$
Constancy of the observed $h_z$ forces $Y=0$ or $Y=N$, each at distance at least q from r after normalization. Consequently, for $e>0$,
$$
 \overline{\Pr}(\text{all observed excesses equal})
 \le\frac{r}{Nq}\le\frac{p-1}{N}<p^{-2}.                              \tag{6}
$$
The bar denotes upper limiting proportion. At $e=0$ constancy holds identically. For two different directions alone the lower limiting probability of unequal readings on the positive branch is at least $2rq\ge2(p-1)/p^2$. For an entirely shallow quartet sampled at depth one the same proof uses the $(p-1)^3$ full-support slopes and capped common-order valuations in (5), giving $(p-1)^{-2}$ in (6). No sampling theorem here is a probability that the unknown e vanishes.

## 7. A rank-one tensor at the first positive even excess

Take the four deep primes and full point rank as in §6, without randomness. At $e=2$ the degree-zero and degree-one terms vanish in each expansion (3). With $X_j=\lambda_j(x_j)$ write $M_i=\sum_xu_x X_i^3\prod_{j\ne i}X_j$ and $M_{ij}=\sum_xu_x X_i^2X_j^2\prod_{k\ne i,j}X_k$. For singleton active supports, vanishing of the first two terms says that the squarefree moment and all moments increasing one exponent to two vanish. Expanding the top divided factors in degree two and using these vanishings gives
$$
 [Z^2]D_T(Z)=\left(\prod_{i\in T}z_i\right)Q(z),\qquad
 Q(z)=\sum_i M_i z_i^2/6+\sum_{i<j}M_{ij} z_i z_j/4 .              \tag{7}
$$
Here $D_T$ uses the top exponents scaled by the selected lifts of $z_i$. Indeed the first three divided coefficients are $z_iX_i,\binom{z_i X_i}{2},\binom{z_i X_i}{3}$ in characteristic p. Inactive coordinates contribute just $X_i$ through this order. All moments in Q lie in the prime field. Frobenius reindexes each $X_i$ by an affine change with a common sign as in F43 extension §4 since $H/f$ is rational. Terms with an omitted coordinate vanish by the trace law and the remaining lower terms vanish as just shown. The common sign has sixth power one.

As U is two-dimensional, choose a basis and write $a_i$ for the entry of $B_i$. By (2) the projective zero set of Q equals that of $\sum_i a_i z_i$. It follows that Q is zero when all entries vanish, and otherwise is a nonzero scalar times the square of that linear form. To see this, take coordinates with the form equal to the first variable. The quadratic on the remaining hyperplane vanishes coefficientwise by evaluating at basis vectors and pairwise sums. The remaining linear factor must vanish on the same hyperplane because its kernel is contained in that hyperplane and has the same dimension. Thus the symmetric matrix of Q has rank at most one, in particular
$$
                     9M_{ij}^2=16 M_i M_j \quad(i\ne j).
$$
At $e>2$ the quadratic is identically zero by (2). At $e=0$ the requisite lower vanishings do not hold and this argument gives no identity. If $e=2$, a nonzero tensor is attained by §4 choosing a nonsingular fourth form. All of these are implications under the stated arithmetic inputs, without any independent exclusion of the positive-excess branch.
