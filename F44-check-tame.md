# F44. Review of the two-prime minimum and a density result

## 1. Audit of the lifting and sign arguments

Use the marked assumptions and conventions of the two-prime note (tame44). The sign computation was checked directly. The dual Gaussian lattice of $C\mathcal O$ for the real dot product is $\bar C^{-1}\mathcal O$. A dual index y gives the additive numerator $\bar y$ in the finite sum, hence the multiplier $A_C(\bar y)^{-1}=A_C(y)$, using primitivity for zero factors. The complex Gaussian derivative contributes $-i\bar z$, and the factor at the inert auxiliary prime is $\ell$, because the imaginary line contributes $\ell-1$ and the sum over the other lines contributes one. The ratio to the marked untwisted sign is therefore $\epsilon(L)^{-1}=(-1)^m$. This remains true for higher-order nontrivial local p-power characters. It eliminates the odd-length tests **entirely**, regardless of rank. In particular an odd-length optimum at the Selmer dimension would contradict the sign. This gives a parity check using the minimum in F43 independently of the parity input.

For the lift, [Morgan–Smith, Theorem 1.3](https://arxiv.org/pdf/2103.08530#page=5) uses the unsigned duality identity for the dual exact sequence, with the evaluation map. Under $f_V(v)(u)=e(u,v)$, its transpose is $-f_V$. Pairing the two copies of V by $\beta$ as in tame44 gives the end maps $f_V,-f_V$ in that order. Thus $H_\lambda$ is symmetric, and the sign change from conjugating the anticyclotomic character is separate. Multiplication by i is a Weil isometry. These give the skew form $b_\lambda$ on the rational strict subspace together with a radical of double dimension in the full form. For zero coefficients in some directions one must keep **all** places S in the relaxed middle condition. The distinction is necessary, since changing S changes the strict subspace. The correction by ordinary global classes works at full localization rank. For mixed-order characters the version in local44 §§3–4 verifies the same correction even when the local decomposition groups have different orders.

For the commutator construction, setting the value on c to zero by a coboundary is legitimate since p is odd. The Weil product with $ix_k$ is anti-invariant under c, so projection onto the anti-invariant part of a primitive cochain still has the required differential. Since the coefficient action of c on $\mu_p$ is negation, that primitive takes the **same** value on $cgc^{-1}$ and g. Thus no cancellation occurs upon taking the square of a lifted inert Frobenius. The commutator formula follows from (7) of tame44 on the subgroup where V and $\mu_p$ are trivial. In particular no assumption that the entire cochain factors through an abelian quotient is justified or needed. At the fixed bad and exceptional places, the imposed radical splitting makes the ray character trivial, so $(0,x_j)$ really is an admissible lift there. The surjectivity of the joint Selmer cocycles in the Chebotarev step must be applied to a basis of **all** classes. Four points alone yield no upper bound on s.

## 2. Extension to arbitrary depth

For any fixed integer $N\ge1$ the commutator prescription works with $v_p(\ell+1)=N$ instead of one. In tame44 §6 replace $M_2$ by $M_{N+1}=K(E[p^{N+1}])$ and prescribe the scalar $1+p^N$ there, using the identical CM generator argument. Its product with c has determinant $-(1+p^N)^2$ modulo $p^{N+1}$. The Cartan acts trivially on $\operatorname{Gal}(M_{N+1}/M)$ by abelianness over K. The disjointness with the radical field and the joint Selmer classes is unchanged, including when the torsion extension has exponent larger than p. The commutators act trivially on both abelian-over-M extensions. Independent fixed depths may be used at the different selected primes. No selected prime needs to be reused at unbounded depth.

In particular suppose $m=2$ and both depths are at least two. On $s=4,t=2$, choose a basis of the two-dimensional rational strict space. Write $A,B$ for the two alternating-form entries of the locally supported additive characters. The equal-order tests on nonzero coordinates $(x,y)$ attain four exactly when $Ax+By\ne0$. The mixed orders $p^2,p$ test $A\ne0$ by local44 §4, and $p,p^2$ test $B\ne0$. The geometric calculation in local44 §5 therefore gives the complete projective zero set
$$
 Q(x,y)=4M_{31}x^2+6M_{22}xy+4M_{13}y^2,\qquad
 Q(x,y)=0\quad\Longleftrightarrow\quad Ax+By=0
$$
on $\mathbf P^1(\mathbf F_p)$. Its coefficients divided by f are in $\mathbf F_p$ by F43, extension §4, using lower-moment vanishing and the same line-sum argument at greater depth. If $A=B=0$, interpolation forces $Q=0$. Otherwise a quadratic over the prime field with a unique rational projective root is a nonzero constant times the square of a linear form. Indeed in coordinates with that root $(0,1)$ it has a factor x, and the remaining rational linear factor must have that very same root. Hence $Q/f$ is a scalar multiple of $(Ax+By)^2$. For $s>4$ or $t<2$ the lower bound already kills Q by testing all nonzero slopes. This proves for **all** these deep pairs
$$
                         9M_{22}^2=16M_{31}M_{13}.                   \tag{A}
$$
This conclusion needs both endpoint tests. A root count on the torus alone would allow, for instance, a quadratic with no rational root. At either deep endpoint a nonzero moment excludes p-support. Conversely, if $s=4$, §2 and the commutator prescription allow any desired nonzero form in the first direction, so there are infinitely many such pairs with $M_{31}\ne0$. Prescribing zero in both directions gives infinitely many full point pairs with all three moments zero. No nonzero claim for all full point pairs is possible.

## 3. Distribution without forcing radical splitting

The argument gives a quantitative improvement if the fixed exceptional places are allowed to contribute an additive offset. Fix p and fixed depths $N_1,N_2\ge1$. Draw two distinct inert good primes independently up to a common cutoff subject to $v_p(\ell_j+1)=N_j$. Exclude the fixed bad places as before. For each prime draw an independent uniform nonzero generator of its order-p character line. Conditional on full two-row localization on the rational Selmer group, the two alternating forms on its strict subspace are asymptotically independent and **uniform on the entire space of alternating forms**. This also holds conditional on the two rational row kernels when independent. The following proof checks the use of representatives and the contribution of places outside the pair.

Choose a rational Selmer basis and primitives as in tame44 §6, now for every pair of basis indices. All these cochains factor through a single finite Galois quotient over $\mathbf Q$ after taking normal cores. Enlarge the finite exceptional set $\mathcal B$ to include their ramified primes, the marked bad primes and primes over p. Include the radical field R for Gaussian generators of $\mathcal B$ and the torsion field through level $1+\max N_j$ in the quotient. Any newly ramified places of R are already in $\mathcal B$. For each possible rational strict subspace we can choose a basis by fixed linear combinations. Equivalently one can prepare all bases and their primitives before choosing $\mathcal B$, as there are only finitely many. The use of multiplicative $\mu_p$ as an additive group is fixed throughout.

Chebotarev for this quotient permits counting by uniform Frobenius **elements** for events invariant under conjugacy. More precisely, after sampling a rational prime, choose a uniform prime of the finite Galois field above it, giving uniform representatives of its conjugacy class. This does not affect row kernels or the multiset of character choices. The prescribed depth is a determinant condition on the torsion field. Conditional on inertness and that depth, Frobenius on V lies in the Cartan coset of c with square one. It is conjugate to c by a Cartan element since $a\mapsto a/\bar a$ surjects onto the norm-one subgroup. For each residual Frobenius element, make one such fixed conjugation on the whole finite quotient. This carries the uniform measure on the corresponding fiber to the uniform measure on the fiber over c, preserving depth, row kernels and the ray lines. Thus write the representative as $g=c k$ with $k\in G_M$.

First condition on the images in the torsion and radical fields, and on the values of the basis cocycles on k. The latter values jointly have the uniform distribution on $V^s$ before conditioning on them, by the disjointness argument in tame44 §6. The rational rows are the plus projections up to nonzero scalars. Thus before imposing independence, each row is uniform in $\mathbf F_p^s$ with a choice of target generator. For independent rows let U be their joint kernel, with one of the prepared bases $x_1,\ldots,x_d$, $d=s-2$. At either prime the Frobenius over K is $g^2$ and the restrictions of these strict cocycles to the local group are zero as cocycles. Indeed they are unramified and their value there is the doubled plus projection, which vanishes.

For a selected prime normalize its additive ray character $\lambda$ by fixing a primitive $\zeta\in\mu_p$ and using the chosen prime above $\ell$ to identify roots of unity via reduction. Use
$$
           \zeta^{\lambda(u)}\equiv u^{(\ell^2-1)/p}\pmod{\ell}
                        \quad (u\in G_\ell).
$$
An arbitrary generator is obtained by multiplying this one by a uniform nonzero scalar. At a place in $\mathcal B$ the unramified character $\lambda$ is fixed by the selected image in R. In fact if q generates that prime, the K-Frobenius $g^2$ acting on $\sqrt[p]{q}$ gives ratio exactly $\zeta^{\lambda(q)}$ by the residue formula. This fixes the value of the ray character on Frobenius at q. At the other selected place it is trivial because the generator there is a rational scalar.

Compute the pairing as in tame44 (9), **retaining** the exceptional-place terms. At $\mathcal B$ both the input cochains and the restriction of $\lambda$ are fixed under the conditioning, so choose fixed local lifts for each such local datum. They exist by the local exactness of (3) of tame44, including over p. These terms give a fixed offset matrix. At the other selected place the contribution vanishes. Outside these places and the prime under consideration the computation remains unramified. At the chosen prime the entry has the form
$$
 C_{jk}+\kappa\,\log_\zeta r_{jk}(g^2),\qquad j<k\le d,                \tag{B}
$$
where $\log_\zeta$ denotes the chosen additive coordinate on $\mu_p$. The scalar $\kappa$ is a fixed sign for the reciprocity and cup conventions. To check uniform normalization, represent the local unramified $\mu_p$-class by Kummer of a unit u. Its Frobenius value reduces to $u^{(\ell^2-1)/p}$. The invariant of the cup with $\lambda$ equals the character on the local reciprocity image of u up to the fixed pairing sign. Local units act on ideal generators by the inverse residue convention, so this is $\pm\lambda(u)$ with the same sign at every prime. In particular there is no varying residue-degree factor. This uses the standard local Kummer and reciprocity description of the Tate pairing, for example [Milne, Arithmetic Duality Theorems, I Remark 1.5(a) and §2](https://jmilne.org/math/Books/ADTnot.pdf).

By tame44 (8), products of commutators in $G_M$ give any tuple of values $r_{jk}(w)$ while fixing the radical and torsion fields and all basis cocycle values. Multiplication $g\mapsto gw$ permutes the finite fiber specified by the conditioning. The anti-invariant projection gives
$$
                   r_{jk}((gw)^2)=r_{jk}(g^2)+2r_{jk}(w).
$$
The tuple on the right can be translated by every vector in $\mu_p^{\binom d2}$ since p is odd. The counting measure on the fiber is invariant under these permutations, so the tuple is uniform. In (B) the offset is fixed and the coefficient is invertible. Independent choices for the two primes give independent translations in both factors. Excluding equal rational primes has vanishing effect on the limiting probabilities. Finally independent nonzero rescalings of the ray generators preserve this uniform distribution. The argument now applies to the sampled data without dependence on an auxiliary choice of Frobenius representative.

## 4. Consequences and limitations

For fixed nonzero weights on the two additive character lines the alternating form of their sum is uniform on full row rank. In dimension $d=2a$ the proportion of nonsingular alternating forms is $\prod_{j=1}^a(1-p^{1-2j})$. Indeed expose the first row outside the diagonal. It is nonzero with probability $1-p^{-(2a-1)}$. Choose a pivot vector and a basis for the remaining orthogonal complement by eliminating the first two coordinates. The remaining alternating block is uniform since conditional on the pivot row and column the elimination adds a fixed alternating matrix to a uniform block. Iteration gives the formula. Since the full-row probability is $(1-p^{-s})(1-p^{1-s})$, the limiting probability of exact valuation s for a uniformly chosen order-p direction nontrivial at both primes equals
$$
      (1-p^{-s})(1-p^{1-s})
            \prod_{j=1}^{(s-2)/2}(1-p^{1-2j}).                       \tag{C}
$$
Here the direction is sampled by choosing the two generators independently. For larger prime depths the primary order-p argument still applies by local44, taking both character exponents one and allowing $v_p(\ell_j+1)>1$.

When $s=4$, failure at every nonzero slope on an independent pair requires both scalar entries to be zero, with probability $p^{-2}$. Thus the limiting density of pairs with a nonzero fourth-degree moment is
$$
                  (1-p^{-4})(1-p^{-3})(1-p^{-2}).                  \tag{D}
$$
If $s>4$ it is zero instead. When both primes have depth at least two, the density for the first endpoint alone under $s=4$ is $(1-p^{-4})(1-p^{-3})(1-p^{-1})$. The second endpoint has the same density. These events are unchanged by rescaling the generators. Equations (C) and (D) are qualitative limits at each fixed p and fixed depths, without effective uniform errors in p.

**Boundary of the argument.** Formula (C) always concerns the unknown actual s. Formula (D) is conditional on its value being four. Using the positive branch of (D) as evidence of uniform nonvanishing without independently proving it would be circular. No absolute leading comparison follows. The mixed-order and distribution arguments are additional paper results, outside any scalar Lean checks.

## 5. One fixed anchor

There is a further specialization of §3 to the fixed-anchor test of check-local44. Fix **any** allowed inert prime q with $L_q\ne0$ on the full rational Selmer group. Nonzero on the marked point subspace suffices. Let $\ell$ vary over inert primes of a fixed depth $N\ge2$ and take orders $p^2,p$ at $\ell,q$. Then the relative density of
$$
                         v=p+s-1
$$
exists and equals
$$
       \boxed{\quad(1-p^{1-s})\prod_{j=1}^{(s-2)/2}(1-p^{1-2j}).\quad}   \tag{E}
$$
Indeed the row of $\ell$ must avoid the one-dimensional span of $L_q$, of probability $1-p^{1-s}$. By §3 the form for the moving character restricted to $\ker L_\ell\cap\ker L_q$ is conditionally uniform. For this application the pair need not avoid the exceptional set at q. The moving character is trivial locally there because q is a rational scalar. Even if a primitive $r_{jk}$ ramifies there, its term vanishes since the local character is zero and the strict cocycles have zero restriction. For the latter, $E[p]$ is trivial locally and vanishing in cohomology is actual vanishing as a cocycle. Thus the moving-place computation (B) applies by including q in the fixed set. The entry in the q direction is unnecessary, since only the moving character survives in (3) of local44. By the mixed-order lifting criterion, the displayed valuation holds exactly on nonsingularity of this one form. The usual product count proves (E).

Under $s=4$ the density for $M_{31}(\ell,q)\ne0$ is therefore $(1-p^{-3})(1-p^{-1})$. Under $s>4$ that particular event is empty, although (E) remains positive at its larger valuation. For fixed p the statement about the valuation in (E) is uniform in the choice among all nonzero anchor **row lines**, since check-local44 (A) shows that the event depends on q only through its kernel and there are finitely many such kernels. This supplies no effective rate as p varies.

The accompanying mixed44.py checks synthetic binomial expansions at distinct depths, the top two cyclic basis vectors, the projective root count and small-field rank proportions. It does not sample actual CM values or verify the arithmetic or density arguments.

