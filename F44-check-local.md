# F44. Review of mixed orders and a projective incidence formula

## 1. Arithmetic checks

Take the hypotheses of local44 and tame44, identifying each inert rational prime with its prime of $K=\mathbf Q(i)$. All claims here are paper arguments on those inputs. The ordinary E localization ranks in this note concern the full rational Selmer group $D$ of dimension s. Write $L_\ell:D\to\mathbf F_p$ for a choice of ordinary row, possibly zero. The symbol D here is the Selmer space, not the character order in local44.

- The decomposition calculation in local44 §2 is needed. Local reciprocity on a rational uniformizer is trivial since every other conductor factor kills it. For an order-$p^n$ character with local exponent $a_j$, there are $p^{n-a_j}$ inertia orbits, each stable under the full local Galois group. The index-p relative trace is therefore a product of that many local traces. Its component group contributes two valuation units **per orbit**. The splitting of the unipotent map is valid because multiplication by p is invertible on the unipotent kernel in residue characteristic $\ell_j\ne p$.
- In local44 §3 a lift fixed by inertia can have different reductions on the different orbits. These reductions lie in $E[p]$ by the *relative* trace. They lift to rational torsion because the residue Frobenius on $E[p]$ is $[-\ell_j]=1$ over $\mathbf F_{\ell_j^2}$. This proves the needed transversality even when the character order is nonmaximal at this place. The ordinary rational quotient still has dimension one because rational Frobenius has eigenvalues $1,-1$ on $E[p]$, regardless of higher p-divisibility.
- The relative trace on split lattices is surjective by single-slot sections. Thus reduction of its kernel is exact at p. In the group algebra of order $p^n$, the last two powers of $\sigma-1$ are in the primitive lattice because $p^n-2\ge p^{n-1}$. Their triangular action uses only the exponent modulo p. All lower-depth entries disappear in this action, but remain in the strict localization conditions. The ordinary-class correction in local44 §4 matches tame44 §3.
- The precise auxiliary rank-zero inputs are [Burungale–Flach, Theorem 1.2 and Corollary 6](https://arxiv.org/pdf/2206.09874#page=7), requiring the full integral CM order and nonvanishing of the Serre–Tate central factors, and [Burungale–Tian, Theorem 3.1](https://arxiv.org/pdf/2506.03465#page=5), applied to the weight-two CM newforms after rational Selmer vanishing. The former runs only on the nonzero branch. The latter removes that proviso when all second lifts vanish. Neither supplies any order or leading identity on the original rank-four curve.
- In local44 §5, $e+1-b_j\ge3$ permits reductions through degree two after the indicated division. For unequal orders the third falling power gives $X^3-3X^2+2X$ with lower weighted sums zero. The endpoint is $M_{31}/(6f)$ in the H convention. The residue is independent of the higher-order lift of the character. In §6 cyclic differences act on the entire unramified algebra. Selecting one residue component before forming this algebra can lose the shift. In §7 equality of truncated orders ends at $p-1$ because even a coefficient in $pR$ can enter at that order for depth one. No argument there gives stability above the stated cutoff.

For the pairing used in tame44, the symmetric middle pairing has endpoint maps $f_V,-f_V$, accounting for the sign in [Morgan–Smith, Theorem 1.3](https://arxiv.org/pdf/2103.08530#page=5). The linearity argument uses local conditions on the fiber product, including integral lifts at p. Choosing the cochain primitive in tame44 (7) requires ordinary local orthogonality, not divisibility of the Selmer classes. The local formula (9) requires triviality of the chosen character at the fixed ramification set of the primitives. That requirement is imposed in the Chebotarev construction there. It cannot be assumed for arbitrary auxiliary primes. Using $K(E[p^{n+1}])$ and the multiplier $1+p^n$ in that construction gives any desired exact depth n. Indeed the extension of the torsion field above $K(E[p])$ is abelian with trivial Cartan action, while the fixed radical extension has nontrivial cyclotomic action. The scalar $-1$ still separates the Selmer classes from both. The commutators leave these two abelian extensions fixed. The determinant $-(1+p^n)^2$ gives exact depth n. This extension of tame44 §6 is used below.

## 2. Sharpness is a single projective incidence condition

Let $\ell$ be deep, meaning $p^2\mid\ell+1$, and q any different allowed inert prime with $p\mid q+1$. Use orders $(p^2,p)$ in this order. Put
$$
 h(\ell,q)=v_p(P_{\ell,q}),\qquad
 C(\ell,q)=\mathbf 1_{\{h(\ell,q)=p+s-1\}} ,
$$
and put $C(\ell,\ell)=0$ by convention. The value h may depend on character choices. The indicator C does not. Its threshold is the global minimum over such pairs, as proved below.

Suppose $L_\ell\ne0$ and let $W_\ell=\ker L_\ell$ have odd dimension $s-1$. Form the alternating form $b_\ell$ of tame44 §4 for the **single place** $\ell$ and the reduction of its order-$p^2$ character. This construction uses only the order-p quotient, works also at depth two and needs no nonzero central value. The odd-length sign does not obstruct formation of the pairing. Write $R_\ell=\operatorname{rad}(b_\ell)$, a space of positive odd dimension. Rescaling the local character does not affect this radical.

For the mixed pair the first lifting character is the same character, with coefficient zero at q. When the two ordinary rows have rank two, the obstruction on
$$
 W_{\ell,q}=W_\ell\cap\ker L_q
$$
is the restriction of $b_\ell$ to $W_{\ell,q}$. To see this directly compare the cochain definitions of the two pairings on strict classes for the pair. Outside q use the same lifts, global cochain and primitive in both definitions. At q the character is unramified and trivial on its Frobenius, since q is a rational generator. The strict cocycles vanish there as actual cocycles because V is trivial locally. The zero lift is admissible for both local conditions, so the invariant sums agree. No splitting condition at a fixed set of other places is needed for this comparison.

Consequently
$$
 \boxed{\quad C(\ell,q)=1
 \quad\Longleftrightarrow\quad
 L_\ell\ne0,\ \dim R_\ell=1,\ L_q(R_\ell)\ne0 .\quad}              \tag{A}
$$
In fact $w=p+1$ and local44 gives $h\ge p+1+s-t$. Thus equality at $p+s-1$ forces $t=2$. At rank two the lifting criterion is nonsingularity on the indicated hyperplane by the previous paragraph and tame44 §§4–5. A hyperplane in an odd-dimensional space with an alternating form can carry a nonsingular restriction exactly when the radical is one-dimensional and the hyperplane avoids that line. Necessity follows by dimension. Sufficiency follows because projection to the quotient by the radical is then an isomorphism. Conversely the right side of (A) forces rank two as $R_\ell\subseteq\ker L_\ell$. It also vanishes on the formal diagonal, as required.

## 3. Prescribing one prime against every other prime

Fix **any** nonzero $P_0\in D$, for instance the Kummer class of a marked basis point. Choose a nonzero row L killing $P_0$. In the one-place construction of tame44 §6 choose this row and specify an alternating form on $\ker L$ with radical exactly $\mathbf F_p P_0$. Such a form is obtained from a nondegenerate alternating form on the even-dimensional quotient. The deep version in §1 gives infinitely many choices of $\ell$ with that row up to scalar and this radical. For each of them, **simultaneously for every other allowed q**,
$$
                 h(\ell,q)=p+s-1
             \quad\Longleftrightarrow\quad L_q(P_0)\ne0.            \tag{B}
$$
The q with the right side nonzero exist by ordinary row selection. In particular $p+s-1$ is the global minimum. If $P_0$ comes from a point, the right side is tested by ordinary point reduction at q. The selection of $\ell$ uses the full D. Its proof cannot be carried out by merely setting D equal to the point space.

Conversely one can first freeze an arbitrary q with a known nonzero point row and choose $P_0$ with $L_q(P_0)\ne0$. Then
$$
 \boxed{\quad
 \mathrm{Sha}(E/\mathbf Q)[p]=0
 \quad\Longleftrightarrow\quad
 \exists\,\ell\text{ deep},\ \ell\ne q,\ M_{31}(\ell,q)\ne0 .
 \quad}                                                         \tag{C}
$$
Indeed the right side means $h=p+3$ by local44 §5, so the bound gives $s=4$. If $s=4$, (B) supplies infinitely many successes. The same deep prime can serve any fixed set of at most p such anchors simultaneously: in the four-dimensional point subspace the union of at most p proper hyperplanes has size at most $1+p(p^3-1)<p^4$, so some common $P_0$ works. This argument does not require any independence among the anchor rows.

There is an exact finite structure in the infinite table C. Remove zero rows and columns and identify duplicate rows and columns. By (A)–(B) and ordinary row prescription, each projective point of D occurs as a radical line and each projective hyperplane occurs as an anchor kernel. Distinct points are separated by hyperplanes and conversely. Thus the resulting matrix N is exactly the point–hyperplane **nonincidence** matrix of D. Its side length is $(p^s-1)/(p-1)$. Counting nonzero linear functionals up to scale gives row weight $p^{s-1}$ and common weight $(p-1)p^{s-2}$ for two distinct rows. Hence
$$
                      N N^{\mathsf T}=p^{s-2}(I+(p-1)J),
$$
where J has every entry one. This is a structural conclusion. A finite sample of the infinite table does not show that every possible row has appeared.

## 4. Consequence at two deep primes

Let both primes be deep. Define
$$
 Q(X,Y)=4M_{31}X^2+6M_{22}XY+4M_{13}Y^2 .
$$
If $s>4$ or $t<2$, all nonzero slopes vanish at fourth order by the lower bound, so Q is identically zero. Otherwise $s=4$ and $t=2$. On the two-dimensional strict space let $aX+bY$ be the Pfaffian of the linear family of tame44 §4. At nonzero slopes Q vanishes exactly where this linear form vanishes. The two unequal depth choices extend this equivalence to the two coordinate axes by local44 §§4–5. The character lifts on each axis exist because both primes are deep, and one may choose generators with the prescribed reductions. If the linear form vanishes identically, so does Q. Otherwise Q has its projective zero at the root of the linear form. Dividing by the corresponding linear factor gives another rational linear form. Its projective root must be the same, proving that Q is a scalar multiple of $(aX+bY)^2$. In all cases
$$
                  36 M_{22}^2=64 M_{31}M_{13}.                      \tag{D}
$$
This is stronger than excluding two distinct nonzero failed slopes. The two endpoint arguments are needed to rule out a second root on a coordinate axis. No extension of (D) to a pair of arbitrary shallow primes is claimed.

None of (A)–(D) supplies a nonzero fourth moment independently of the actual dimension s. The remaining nonvanishing question in (C) is a single moving-prime question with an independently chosen anchor. The marked absolute leading coefficient also remains open.
