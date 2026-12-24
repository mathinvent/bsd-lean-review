# F44. Unequal character orders and the primitive trace kernel

## 1. Statement

Let $K=\mathbf Q(i)$, $\mathcal O=\mathbf Z[i]$, $E:y^2=x^3-7585x$ and let $p\ge2543$ be prime. Use the marked rank-four data and the CM and central value inputs of F43. Fix $m=2$ or $4$ distinct good rational primes $\ell_j$ inert in K outside $102p$ with $p\mid\ell_j+1$. The earlier exact valuation one at these primes is relaxed here. Fix local order exponents
$$
 1\le a_j\le v_p(\ell_j+1),\qquad n=\max a_j,\quad D=p^n,\quad
 b_j=p^{n-a_j},\quad w=\sum_j b_j,\quad e=\varphi(D).
$$
Take surjections $\Lambda_j:G_j=(\mathcal O/\ell_j)^\times\to\mathbf Z/p^{a_j}$ and let $\lambda_j$ be their nonzero reductions modulo p. Each kills rational units and $\mu_4$. Put $L=\prod_j\ell_j$ and use
$$
 \chi((x))=\zeta_D^{\sum b_j\Lambda_j(x)},\quad
 P=\prod_{a\in(\mathbf Z/D)^\times}
       \frac{L(1,\bar\psi\chi^a)}{\Omega_0},\quad v=v_p(P).
$$
Here $\psi,\Omega_0$ are as in F43, the valuation of p is one, and $v_p(0)=+\infty$. Let $T/K$ be the cyclic field of degree D cut out by this character, $T'$ the subfield with $[T:T']=p$, and put
$$
 A=\ker\left(\operatorname{Res}_{T/K}E\longrightarrow
                        \operatorname{Res}_{T'/K}E\right)
$$
with the relative trace. Choose a generator $\sigma$ of $\operatorname{Gal}(T/K)$ and set $\eta=\sigma-1$ on A. Use arithmetic Artin reciprocity and label $\sigma$ by $\zeta_D$. Write $s=\dim_{\mathbf F_p}\mathrm{Sel}_p(E/\mathbf Q)$, t for the rank of localization to the m rational ordinary lines at the $\ell_j$, and r for its rank on the point subspace.

* For $P\ne0$,
$$
 \boxed{\,2(v-w)=v_p\#\mathrm{Sha}(A/K)\ \ge\
                     2\max(s-t,4-r).\,}                              \tag{1}
$$
In particular $v\ge w+s-m$ in all cases.
* For $t=m$, equality $v=w+s-m$ holds exactly when no nonzero $\eta$-Selmer class lifts to the $\eta^2$-Selmer group under multiplication by $\eta$. The lift uses the residual character exponent $\sum_{a_j=n}\lambda_j$. All places in S remain in the relaxed set, including the lower-order coordinates.
* For four primes, $v=w$ if and only if $r=4$ and $\mathrm{Sha}(E/\mathbf Q)[p]=0$. For two primes with $a_1=2,a_2=1$, writing $M_{31}$ as in F43 with these two reductions,
$$
               \boxed{v=p+3\ \Longleftrightarrow\ M_{31}\ne0.}       \tag{2}
$$
The reversed orders give $M_{13}$. Both choices are available on the same pair when $p^2$ divides both $\ell_j+1$.

These are paper arguments on the listed inputs. No positive-rank leading formula is used.

## 2. Field decomposition and primitive CM variety

Conjugation sends $\chi$ to its inverse because norms are rational. At $(\ell_j)$ the inertia image has order $p^{a_j}$ by the local character. The local uniformizer $\ell_j$ has trivial Artin image. Indeed the principal idele $\ell_j$ has trivial image, and at every other finite place the contribution is unramified on units or is a character killing rational units. The complex place has trivial image. Thus decomposition equals inertia. There are $b_j$ primes above $(\ell_j)$ in T with trivial residue extension, and equally many in $T'$ because every nontrivial subgroup contains the subgroup of order p. The corresponding extensions to T from $T'$ are totally ramified of degree p. All other finite places are unramified in $T/K$.

Put $G=\langle\sigma\rangle$ and $\tau=\sigma^{D/p}$. Over a splitting field the trace is addition on each coset of $\langle\tau\rangle$ and has connected kernel. Its multiplicity lattice is
$$
 I=(\tau-1)\mathbf Z[G]\ \simeq\ \mathbf Z[G]/(1+\tau+\cdots+\tau^{p-1})
     =\mathbf Z[\zeta_D].
$$
The isomorphism from the quotient is multiplication by $\tau-1$. The quotient is also the multiplicity lattice of $A^\vee$ by the dual trace sequence. This suffices for $A^\vee\simeq A$ over K, without identifying the induced polarization as principal. The integral centralizer of G on $\mathcal O\otimes I$ is $\mathcal O[\zeta_D]$, the full integer ring of $K(\zeta_D)$ by coprime discriminants. It computes $\operatorname{End}_K A$ since all endomorphisms of E are defined over K. In particular the CM field has degree $2e=2\dim A$, and $p$ is a unit times $\eta^e$ in $\mathbf Z[\zeta_D]$.

The Tate representation after extending scalars has precisely the twists of both CM characters by primitive powers $\chi^a$, since trace removes the powers factoring through $T'$. Conjugating ideals interchanges the two sets, so $L(A/K,1)=P^2\,\Omega_0^{2e}$. On nonvanishing the CM rank-zero theorem of [Burungale–Flach, Theorem 1.2 and Corollary 6](https://arxiv.org/pdf/2206.09874#page=7) gives finiteness of $A(K)$ and $\mathrm{Sha}(A/K)$ and the full order formula for this auxiliary A.

The period ratio $\Omega(A)/\Omega_0^{2e}$ is a rational p-unit. The Néron Lie lattice at p is the relative trace kernel, using the marked differential and unramified splitting. The split trace adds the coordinates of each block, with integral splitting by one slot per block. Choose a global Gaussian basis of the Néron Lie lattice, possible over the principal ideal ring $\mathcal O$. The determinant of its columns in a basis of I after all embeddings above K is fixed by G since the determinant on I of an odd-order element in $\operatorname{GL}_e(\mathbf Z)$ is one. It lies in K and is a unit above p by the integral description just given. The Betti lattice is $I\otimes\Omega_0\mathcal O$. Their real determinant ratio after dividing by $\Omega_0^{2e}$ is the reciprocal of the absolute norm of the Lie determinant, up to the Gaussian volume convention contributing only powers of two.

The marked data give $E(K)[p]=0$. If $E(T)[p]$ were nonzero the p-group G would have nonzero fixed vectors there. Thus $A(K)[p]=A^\vee(K)[p]=0$. At every unramified place the geometric component groups of A are those of a product of e copies of E after unramified splitting. The marked curve has potentially good reduction at its bad primes, with geometric component orders at most four. Thus these places contribute no p-part.

## 3. Local components and the residual Selmer group

At $(\ell_j)$ take $F=K_{(\ell_j)}$, residue field $k=\mathbf F_{\ell_j^2}$. The square of rational Frobenius on E over this residue field is $[-\ell_j]$. Thus $E[p]$ is rational over k and over F by good reduction. Rational Frobenius on $E[p]$ has distinct eigenvalues $1,-1$ because its trace is zero and determinant is $-1$ modulo p. This gives the one-dimensional rational ordinary line regardless of the larger valuation of $\ell_j+1$.

There are $b_j$ independent blocks for the local trace map of Weil restrictions. Consider one. Write $U/F$ for the totally ramified extension of degree $p^{a_j}$, $U'/F$ for its index-p subfield. The trace between the Weil restrictions of the good models over the two integer rings is smooth, since on the diagonal inclusion of the smaller restriction it is $[p]$, étale here. The kernel has the Néron mapping property by factorization through the trace kernel, and the restrictions are Néron models by the mapping property. On the special fibers each restriction maps onto E with smooth connected unipotent kernel filtered by vector groups from successive reduction along powers of the maximal ideal modulo the base uniformizer. Relative trace induces $[p]$ on E. The map on unipotent kernels admits a section by diagonal inclusion composed with the inverse of $[p]$ on the smaller unipotent kernel. This inverse exists since a power of $\ell_j$ kills that group. In particular its kernel is connected as a factor of the connected source. Consequently each trace block has geometric component group $E[p]$, rational over k. The local Tamagawa number is $p^{2b_j}$. Multiplying gives $p^{2w}$ and proves the equality in (1).

The $\eta$-kernel is the diagonal $V=E[p]$ since fixed slots all agree and the relative block trace of a diagonal point is its p-multiple. Away from the selected primes the $\eta$-Kummer conditions on $H^1(K_v,V)$ agree with the ordinary ones. At good places away from p these are unramified. Above p they are the flat conditions on the same finite flat diagonal kernel, as can be verified after unramified splitting. Lang's theorem and lifting give the flat Kummer assertion for the abelian schemes. At the bad places the ambient group vanishes by the marked local calculation of F43, CM review §§3,5, using prime-to-p component and identity orders and local duality.

At $(\ell_j)$ let $Q\in A(F)$ give an unramified $\eta$-Kummer class. For $\eta P_0=Q$ inertia fixes $P_0$, because inertia acts trivially on V and the restricted cocycle is a coboundary. In slot coordinates the reductions of $P_0$ are constant on each of the $b_j$ inertia orbits. They need **not** agree between orbits. Each such constant lies in $E[p]$ by the relative block trace relation, since the p positions in a $\tau$-coset belong to one inertia orbit. The constants lift uniquely to $E[p](F)$. Assign these lifts separately to the corresponding orbits to get $P_1\in A(F)$, using decomposition equal to inertia. Now $Q-\eta P_1$ has all slot reductions zero. This subgroup of $A(F)$ is a closed subgroup of a product of pro-$\ell_j$ formal groups, stable under $\sigma$. Multiplication by p is an automorphism there and $\eta$ divides p, so $Q-\eta P_1$ is $\eta$-divisible. The new local condition therefore has zero intersection with the ordinary one. Its dimension is two, since $A(F)$ has a pro-$\ell_j$ open subgroup with invertible $\eta$, so the cokernel and kernel of $\eta$ have equal cardinality. The ordinary dimension is two and ambient dimension four by local duality. These are complementary subspaces.

Restriction to K gives ordinary dimension $2s$ and image dimension $2t$ by the plus-minus decomposition and multiplication by i. The ordinary classes strict at the chosen places inject into the new Selmer group, giving $d=\dim\mathrm{Sel}_\eta(A/K)\ge 2(s-t)$. The point subspace gives $d\ge2(4-r)$. When $t=m$ the ordinary classes surject onto the sum of ordinary local spaces there. Pairing with them, global reciprocity and ordinary self-orthogonality force every new class to be ordinary at the chosen primes, hence zero there by transversality. Thus $d=2(s-m)$ and the new Selmer group is exactly the strict ordinary space. On nonvanishing this is the $\eta$-kernel in the auxiliary obstruction group by Kummer and the vanishing of $A(K)/\eta A(K)$. This proves (1).

## 4. Why only top-order coordinates deform the first lift

Assume $t=m$. Inside $A[p]$ we have
$$
 0\longrightarrow V\xrightarrow{\iota}A[\eta^2]
                  \xrightarrow{\eta}V\longrightarrow0 .
$$
Indeed in $\mathbf F_p[G]=\mathbf F_p[z]/(z^D)$ with $z=\sigma-1$, the reduction of I is the ideal $(z^{D/p})$. This is the actual image because the relative trace sequence is split on underlying lattices. On the two-step kernel the ordered basis of the multiplicity space is $z^{D-1},z^{D-2}$. The first vector is the diagonal $\sum_{g\in G}g$. In this basis a shift by c acts by the unipotent matrix with diagonal 1 and upper-right entry $c\bmod p$. Thus the extension is $V$ tensored by a two-dimensional unipotent representation. Its upper-right character is, up to the common choice of inverse slot labeling,
$$
                         \theta=\sum_{a_j=n}\lambda_j .               \tag{3}
$$
The character here is viewed on the absolute Galois group of K by reciprocity. The same description applies over integer rings above p because the splitting is unramified and the integral matrix description of the p-kernel applies to the abelian schemes. The possible common sign changes neither liftability nor nonsingularity.

A strict ordinary class lifts under $\eta$ to $\mathrm{Sel}_{\eta^2}(A/K)$ if and only if it lifts to a global class in $H^1(K,A[\eta^2])$ satisfying the unramified conditions at good places outside S and p, the flat conditions above p and **no additional conditions over S**. At bad places the ambient group vanishes by the exact sequence and the vanishing for V. Necessity is immediate. For sufficiency each lifted localization over S has zero projection, so equals $\iota_*(x_j)$ for some local class in V. Decompose $x_j$ into ordinary and new components by §3. Subtract $\iota_*$ of a global ordinary class matching every ordinary component, available since $t=m$. This keeps the stipulated conditions elsewhere. Now each remaining local component is in the image of the $\eta$-Kummer space under $\iota_*$, hence in the $\eta^2$-Kummer space by functoriality. This proves sufficiency. In particular a lower-order coordinate in (3) has zero coefficient but its place still belongs to the strict set, and no new obstruction to local correction is introduced.

The image of $\mathrm{Sel}_{\eta^2}\to\mathrm{Sel}_\eta$ is zero if and only if $v=w+s-m$. On the nonzero branch both Selmer groups are the corresponding kernels in the finite auxiliary obstruction group. The image is then zero precisely when its p-part is killed by $\eta$, equivalent to $v_p\#\mathrm{Sha}(A/K)=d=2(s-m)$. To remove a possible zero product in the reverse direction, suppose the image is zero. It contains the Kummer image of $A(K)/\eta A(K)$, by projecting the $\eta^2$-Kummer classes of the same points. Hence $A(K)$ has rank zero since p is associated to $\eta^e$ and the point group is finitely generated. The vanishing point quotient identifies the two Selmer groups with the corresponding kernels in $\mathrm{Sha}$. No element of the p-primary group can have $\eta$-length greater than one since such an element would yield one of length two. The p-primary group is therefore finite, being contained in the finite $\eta$-Selmer group.

Kummer theory now gives zero rational Bloch–Kato Selmer space for $V_p A$. For each primitive power of $\chi$ the weight-two CM newform attached to $\psi\chi^a$ has trivial nebentype by rational-unit triviality. Its central Tate representation over K occurs as a direct summand of $V_p A$ after coefficient extension since the primitive powers are closed under inversion. Restriction from $\mathbf Q$ to K is injective on the rational Selmer spaces by corestriction, and the local conditions respect restriction and direct summands. The [Burungale–Tian CM newform converse, Theorem 3.1](https://arxiv.org/pdf/2506.03465#page=5) now gives nonvanishing of all these values, hence $P\ne0$. This finishes the equivalence. The four-row claim follows since $v=w$ forces $s=t=4$, hence $r=4$, and conversely $r=s=4$ makes the strict space zero.

The same lifting problem is used in the two-prime note. At depths $(2,1)$ it is the endpoint $(1,0)$, at depths $(1,2)$ the endpoint $(0,1)$. No assumption of splitting of the auxiliary character at the lower-order prime is needed for §3. Only its reduction in (3) is zero.

## 5. A geometric isolation of the endpoint coefficients

Let $U_j=\xi(\Omega_0/\ell_j)$ and $H,f$ be as in F43, units review §§8–9. Put $u_x=H(\sum [x_j]U_j)/f$ and
$$
 B=\sum_x u_x\prod_j\zeta_D^{b_j\Lambda_j(x_j)}
                       =\epsilon(L)L\,L(1,\bar\psi\chi)/\Omega_0 .
$$
The earlier lattice summation identity applies verbatim to these characters. The Chinese remainder substitution involves factors $f(L/\ell_j)$ killed by all the present characters since rational units and Gaussian units are killed and $(1+i)^2=2i$. Conductor coprimality ensures no omitted Euler factor. The ordinary central zero of E gives the exact trace law on H by F43. This uses no assertion about its fourth derivative.

All $u_x$ are integral in a finite unramified extension at p by good reduction and disjoint orders of the torsion and poles. Write $\varpi=\zeta_D-1$ with $v_\varpi(p)=e$. The e primitive cyclotomic conjugates over this unramified extension have the same order. Consequently $v=v_\varpi B$ including zeros, because the scalar before the normalized central value is a p-unit. Expand each weight as $1+(\zeta_D^{b_j\Lambda_j}-1)$. Omitting any coordinate costs $-(\ell_j+1)$ by the exact trace law, since $-\ell_j$ permutes every remaining coordinate preserving its characters. For every j, $e-b_j\ge p-2$. Thus every proper subproduct has order at least $w+p-2$.

For a top coordinate $b_j=1$, the quotient of its difference by $\varpi$ has coefficients through degree two given by $\binom{\lambda_j}{1},\binom{\lambda_j}{2},\binom{\lambda_j}{3}$ after reducing its unramified coefficients modulo p. For $b_j>1$,
$$
             \frac{(1+\varpi)^{b_j\Lambda_j(x_j)}-1}{\varpi^{b_j}}
                    \equiv \lambda_j(x_j) \pmod{\varpi^3}.
$$
Indeed in characteristic p the numerator is $(1+X^{b_j})^{\Lambda_j(x_j)}-1$ at $X=\varpi$. Each term changed by reducing its integer coefficient costs at least $e+1-b_j\ge3$ after division, and $b_j\ge p$. These congruences use arbitrary nonnegative representatives. The ring modulo $\varpi^3$ has characteristic p, with the residue field of the unramified part canonically embedded by reduction.

Use $X=\lambda_1(x_1)$ and $Y=\lambda_2(x_2)$. When $a_1>a_2$, we obtain
$$
 \varpi^{-w} B\equiv\sum_x\bar u_x
       \left(XY+\binom X2Y\varpi+\binom X3Y\varpi^2\right)
                         \pmod{\varpi^3}.                            \tag{4}
$$
The bar denotes reduction. Since $v\ge w+s-2\ge w+2$, the first two coefficients vanish. Thus
$$
 (\varpi^{-w-2}B\bmod\varpi)=\frac{1}{6}\sum_x\bar u_x X^3Y
                                      =\frac{M_{31}}{6f}
$$
in the F43 convention where the moment weights use H. This proves (2), and also proves the test for any unequal depths with threshold $w+2$. The similarly reversed formula uses $M_{13}$. At equal depths both factors contribute higher terms. Whenever $p^2$ divides both $\ell_j+1$, (4) and its reversal kill all mixed moments of total degree below four, so the equal-depth normalized degree-two term is
$$
              \frac{1}{6f}\left(M_{31}+\frac32 M_{22}+M_{13}\right).
$$
Scaling the two characters by nonzero residues scales each monomial by its bidegree. The mixed-order values isolate the two endpoints of the resulting homogeneous quadratic after removal of the two mandatory linear factors. No claim of noncancellation follows solely from this isolation.

## 6. The integral cyclic index

There is a direct integral interpretation that also works when $p$ splits completely in $T/K$. Write
$$
 u_j^*=\sum_{\sum b_i\Lambda_i(x_i)=j}u_x,\quad j\in\mathbf Z/D,\qquad u=u_0^*.
$$
By CM reciprocity the Frobenius of an ideal prime to the auxiliary and bad primes acts on the tuple by the CM scalar $\psi(\mathfrak a)$. Its exponent equals the one from the generator of $\mathfrak a$, since the discrepancy is a Gaussian unit. The conductor kernel defining H is stable under this action by F43. Thus Frobenius translates the labels by the character exponent. This identifies $u_j^*=\sigma^j u$ with $u\in T$, by Chebotarev in a common Galois field of definition. The sum of all labels is zero by the exact trace law and $H(O)=0$.

Fix $\mathfrak p\mid p$, $R=\mathcal O_{K_\mathfrak p}$ and write $W=\mathcal O_T\otimes_\mathcal O R$, $W'=\mathcal O_{T'}\otimes_\mathcal O R$. These are unramified étale algebras at p. Choose $b\in W$ with unit trace, possible by surjectivity of the residue trace. Then $W=R[G]b$. Indeed the cyclic difference $\delta=\sigma-1$ satisfies $\delta^D=0$ and $\delta^{D-1}=\sum_{g\in G}g$ modulo p. Its last power on b is nonzero. Applying successive powers gives independence of the D terms $b,\delta b,\dots,\delta^{D-1}b$ modulo p, hence a basis over R. In particular
$$
 U=W/W'\simeq R[G]/(1+\tau+\cdots+\tau^{p-1})
                      \simeq R[\zeta_D].
$$
Here $W'$ is the $\tau$-fixed space, the stated norm ideal on a free generator. Write $\bar u$ for the image of u in U. If $u=F(\sigma)b$, then
$$
 B=F(\zeta_D^{-1})\sum_{j=0}^{D-1}\sigma^j b\,\zeta_D^j .
$$
In a chosen unramified component the last sum reduces to the unit trace. Since $R[\zeta_D]$ is a discrete valuation ring with uniformizer $\zeta_D-1$, the order of $\bar u$ in the $\delta$ filtration on U equals v. Inversion of $\zeta_D$ does not change this order. Thus $\bar u\in\delta^w U$ and, when v is finite,
$$
 \boxed{\quad \operatorname{length}_R
       \left(\delta^w U/R[G]\bar u\right)=v-w
                     =\tfrac12 v_p\#\mathrm{Sha}(A/K).\quad}        \tag{5}
$$
If $B=0$ then $\bar u=0$. For $n=1$ the trace-zero lattice in W is $\delta W$, mapping isomorphically onto $\delta U$, since a base element of trace zero is zero. In particular the index length in the trace-zero lattice before removing the forced $m-1$ additional powers is $v-1$. The orbit dimension in $W/pW$ for $n=1$ is $\max(p-v,0)$, interpreted as zero when $v=+\infty$. Indeed under the isomorphism $\delta W\simeq\delta U$ the reduction kernel on $\delta W$ is $p\delta W$ by the torsion-free trace quotient, and $p\delta U=\delta^pU$. This is a statement in the full étale algebra even when an individual residue component has no Frobenius shift.

## 7. A stability result along equal-depth towers

When $p^n\mid\ell_j+1$ for all j, fix top surjections of depth n and reduce them to depth $a=1,\ldots,n$. Denote the resulting primitive valuations by $v_a$. Then
$$
                     \min(v_a,p-1)=\min(v_1,p-1).                   \tag{6}
$$
Indeed compare the coefficient expansions of the full B at $X=\zeta_{p^a}-1$ in degrees $0,\ldots,p-2$. All coefficients modulo p agree since the exponents are congruent modulo p and the factorials through degree $p-2$ are units. A coefficient divisible by p costs at least $p-1$ orders, so the first unit among these degrees gives the exact valuation at every layer. If none is a unit, all valuations are at least $p-1$. This argument uses the same H and the same list at every layer.

If $v_1<p-1$, every primitive layer has rank zero, finite obstruction group and identical p-primary order $p^{2(v_1-m)}$ by (1). In particular sharpness at four on any one equal-depth layer gives vanishing of all these auxiliary p-parts simultaneously. There is no fixed list of rational primes supporting unbounded depths, and (6) gives no independent upper bound on $v_1$.

**Scope for verification.** The weight computation, two-slot congruences, changes of polynomial basis and truncated order implication are finite algebra. The CM variety, integral model, ray field, Selmer lift, converse, central identity and cyclic index rely on the mathematical arguments above. In particular the existence of a two-row minimum and any additional nonvanishing claims must be justified separately.

