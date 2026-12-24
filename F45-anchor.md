# F45. One preselected pair from the rational points

## 1. Statement and input boundary

Take $E:y^2=x^3-7585x$, $K=\mathbf Q(i)$, $\mathcal O=\mathbf Z[i]$ and a rational prime $p\ge2713$. Use the F18 basis and the CM, Kummer and second-lift inputs of F43–F44. Put
$$
 P=E(\mathbf Q)/p,\qquad D=\operatorname{Sel}_p(E/\mathbf Q),
 \qquad s=\dim D=4+\dim\mathrm{Sha}(E/\mathbf Q)[p].
$$
We identify the four-dimensional space P with its Kummer image. An admissible prime v is a good inert rational prime away from $102p$ with $p\mid v+1$. Its ordinary localization row $L_v$ on P can be computed in $E(\mathbf F_v)/p$. Throughout, the word deep requires $p^2\mid v+1$.

Fix **any** admissible anchor q with nonzero point row. Choose rational points X, Y, Z giving a basis of $\ker(L_q|P)$. The choices may depend on q and p. Let G be the extension
$$
 1\longrightarrow\mathbf G_m\longrightarrow G\longrightarrow E\longrightarrow0
$$
over K classified by $iX$ under the principal polarization. Let $T\in G(K)$ be the normalized lift of Y in §2. We write groups additively except for scalars in the torus.

**Claim.** There is a deep prime $\ell$ satisfying
$$
 \bar X,\bar Y\in pE(\mathbf F_\ell),\qquad
 \bar Z\notin pE(\mathbf F_\ell),\qquad
 \bar T\notin pG(\mathbf F_{\ell^2}).                              \tag{1}
$$
The moving prime can be taken at most
$$
                  B(p)=(30340\,p^{11})^{620p^{10}}.                \tag{2}
$$
These conditions use rational points, an extension by a torus, and finite reductions. They do not use any class of D outside P, the analytic coefficients, or tests of the central values. In particular they never test $M_{31}$ in selecting the prime. The pair is automatically distinct since $L_q(Z)=0$.

For **each** such $\ell$ one has, for the moment of F44 local44 §5 with the deep prime first,
$$
 \boxed{\quad M_{31}(\ell,q)\ne0\quad\Longleftrightarrow\quad
             \mathrm{Sha}(E/\mathbf Q)[p]=0 .\quad}                 \tag{3}
$$
This supplies a terminating choice of a single test at each p, independent of the answer. In contrast with an arbitrary pair in F44, here even a zero test gives a definite conclusion. The bound (2) is far too large to claim a practical exhaustive computation. No argument below proves that the selected moment is always nonzero.

## 2. A lift with local normalizations

Write $\mathcal B$ for the places of K above $2,5,37,41$. Over the complement of $\mathcal B$, E has an abelian scheme model. Use the rigidified Poincaré biextension $\mathcal P^\times$ over the two factors of E, identifying the second with the dual by principal polarization. Thus $G=\mathcal P^\times_{-,iX}$. Its fiber over Y is a torus torsor. It has an integral generator over $\mathcal O[1/(2\cdot7585)]$ since that ring has trivial Picard group. Take one such generator $T_0$.

At $w\in\mathcal B$ the group $E(K_w)$ is uniquely p-divisible by the local calculation of F43 check-cm43 §§3,5. Indeed the reduction kernel is pro-residue-characteristic, the component orders are at most four, and the identity component has order prime to p at the indicated places. The local unit group is uniquely p-divisible too, since the residue sizes at these places are at most 41. The exact sequence on points is right exact by Hilbert 90. Therefore
$$
 K_w^\times/K_w^{\times p}\ \simeq\ G(K_w)/pG(K_w)
$$
and valuation identifies the left side with $\mathbf F_p$. For each w multiply $T_0$ by a power of a Gaussian generator of w so that the corrected T is p-divisible at w. The power chosen at one place does not change the other conditions. This gives $T\in pG(K_w)$ at all bad places, integral at every good one. Any two choices differ by a global pth power since their quotient has every valuation divisible by p and every Gaussian unit is a pth power.

## 3. Interpreting the point pairing by reduction

On $X,Y$ strict at an admissible $\ell$, the alternating form of F44 tame44 §4 for the single-place order-p character $\lambda$ satisfies
$$
              b_\ell(X,Y)\ne0\quad\Longleftrightarrow\quad
                        \bar T\notin pG(\mathbf F_{\ell^2}).         \tag{4}
$$
Here and below the point arguments of the form are their Kummer classes. We give details because this comparison makes the choice independent of an explicit Selmer basis.

Write $V=E[p]$ and $e$ for the additive Weil pairing into $\mu_p$. A choice $pX'=X$ gives a splitting $s_{iX'}:V\to G[p]$ of the projection, over the field of the choice. For $u\in V$, start with a nonzero vector in the biextension fiber at $(u,iX')$. Multiply it by p in the second variable, dividing by the scalar obtained by multiplying it by p in the first variable and using the rigidification at 0. The ratio is independent of the vector. The interchange law of the biextension gives a homomorphism killed by p. Changing $iX'$ by $v\in V$ modifies this splitting by the ratio of the two p-multiplications on the fiber at $(u,v)$, namely $\varepsilon e(u,v)$, with a fixed sign $\varepsilon=\pm1$ depending on the Weil convention. This is the biextension definition of the Weil pairing. It works over the integral good models in the flat topology as well. The identity on the generic fiber determines it there since the p-kernel is finite flat. See the [pairing construction in §3 of Ando–Strickland](https://www.sciencedirect.com/science/article/pii/S0040938399000579) for the two multiplication maps, and [Robert, Theory of abelian varieties, pairings](https://www.math.u-bordeaux.fr/~damienrobert/pro/publications/books/avtheory.pdf#page=46) for duality.

Choose $pT'=T$ projecting to $Y'$, and write $x(g)=gX'-X'$, $y(g)=gY'-Y'$ on $G_K$. Define a cochain r by the equation in $G[p]$
$$
     gT'-T'=s_{iX'}(y(g))-\varepsilon r(g).
$$
Equivariance of the construction under change of $X'$ gives
$$
 dr(g,h)=e(g y(h),i x(g))=e(x(g),i g y(h)).
$$
The last equality uses alternation and the adjoint of i being $-i$. Thus $dr=x\cup i y$ using e in cup products. This is an explicit primitive in place of the Brauer-group existence argument.

We compute the local invariants in [Morgan–Smith, Definition 3.2](https://arxiv.org/pdf/2103.08530), with F44's exact sequence and the global cochain lift $(0,x)$. Use an admissible local lift $(a,x)$ so that $da=-\lambda\cup x$. Up to an overall sign the local two-cocycle is
$$
                        a\cup i y-\lambda\cup r.                    \tag{5}
$$
Indeed $d(-\lambda\cup r)=\lambda\cup x\cup i y$. The two cochains before subtraction in (5) each have differential $-\lambda\cup x\cup i y$. We check the local choices without requiring splitting at the exceptional places.

* At a good place away from $\ell$ and p all the division torsors of integral points are unramified. The lift may be taken unramified by the unramified local condition. The invariant is zero.
* At a good place above p use flat cohomology over the local integer ring R. The character is unramified, so its triangular twist is integral. The division torsors for X and T are finite flat, and the above construction on their common cover gives a flat cochain r with the same differential. More explicitly, for two local sections of the cover the differences of their X- and Y-divisions give x and y. Decompose the difference of the two T-divisions using the splitting for the **first** X-division. The relation on three sections is exactly the differential just calculated. The ordinary quotient class x has an integral lift in the triangular module by the flat Kummer local equality in F44 tame44 §3. One may use the same quotient cocycle x by choosing an isomorphism of the projected torsor with the X-division torsor, then refining the cover to choose compatible sections. Their difference has first component a with the required differential. Thus (5) represents an integral flat degree-two class. Taking generic sections with the chosen division points gives the indicated Galois cochains. Its invariant is zero because $H^2_{\rm fl}(R,\mu_p)=0$ by the Kummer sequence, $\operatorname{Pic}(R)=0$ and $\operatorname{Br}(R)=0$.
* At a bad place choose $X'_0,T'_0$ rational over $K_w$ dividing X and T. Put $U=X'-X'_0$. Then $x=dU$, and use the local coboundary of $(0,U)$ as lift, so $a=\lambda\cup U$. The splitting $s_{iX'_0}$ is rational. Decomposing $T'-T'_0$ in that splitting shows that r differs from $U\cup i y$ by a coboundary. To see the sign, the change to $s_{iX'}$ adds $\varepsilon e(y,iU)=\varepsilon e(U,iy)$ to the splitting term. Consequently (5) is exact. The complex invariant is zero.
* At $\ell$ both x and y are zero as local cocycles. In fact the rational reductions are divisible in $E(\mathbf F_\ell)$, so local divisions exist by smooth lifting, and $V$ is trivial over $K_\ell$ since rational Frobenius squared acts by $[-\ell]$. The splitting is therefore rational and all of $G[p]$ is trivial over $K_\ell$. Take $a=0$. The cochain r is an unramified homomorphism, nonzero exactly when the T-division torsor has no local point. The latter is equivalent to $\bar T\notin pG(\mathbf F_{\ell^2})$ by finite étale lifting. Local Tate duality pairs the unramified line in $H^1(K_\ell,\mu_p)$ nontrivially with the ramified $\lambda$. This is the only possible nonzero term.

This proves (4). For the pair $(\ell,q)$ with coefficient zero at q, the form is the restriction of this same form by F44 check-local44 §2. Equivalently the added place is strict, admits the zero lift, and $\lambda$ is trivial there because q is rational.

In (1) the torus check is elementary once the reduction of G is given. For $k=\mathbf F_{\ell^2}$ choose any $R\in G(k)$ projecting to a p-division of $\bar Y$. Then $u=\bar T-pR$ is in $k^\times$ and
$$
 \bar T\notin pG(k)\quad\Longleftrightarrow\quad
                          u^{(\ell^2-1)/p}\ne1.                     \tag{6}
$$
Indeed $G[p](k)\to E[p](k)$ is onto by the split torsion sequence. Hence $pG(k)\cap k^\times=k^{\times p}$, proving the independence of the choice. If $m$ is prime to p and $m\bar Y=0$, one may instead use $u=m\bar T$ by Bézout. In particular $m=(\ell+1)/p^2$ is permissible when the depth is exactly two and $\bar Y\in p^2 E(\mathbf F_\ell)$. Ordinary p-divisibility alone does not imply this last condition.

## 4. Existence without an unknown-space prescription

Here is a direct construction using only X, Y, Z and T. Put $M=K(E[p])$. The joint Kummer image of X, Y, Z on $G_M$ is $V^3$ by the irreducibility and prime-to-p restriction argument of F44 tame44 §6, applied just to these three independent point classes. The Kummer extension is disjoint over M from $M(\mu_{p^2})$ because the Cartan scalar $-1$ acts by negation on the former and trivially on the latter. Choose a complex conjugation c and an element $k_0\in G_M$ fixing $\mu_{p^2}$ and giving point values $(0,0,v)$ with v nonzero c-fixed. The element $g=c k_0$ has determinant $-1\bmod p^2$ in its cyclotomic action. The values of the three cocycles on $g^2$ are $(0,0,2v)$. This imposes precisely the first three point tests in (1). The rational localization of Z is nonzero since its doubled plus projection is nonzero.

For clarity choose the divisions $X',Y'$ real under c. These choices exist by averaging over c on the torsors in odd characteristic. T has a division above any chosen $Y'$ by divisibility of the geometric torus. On $G_M$, the differential of r is the bilinear expression on the pair of Kummer coordinates just proved. For $u,v'\in G_M$ its value on the commutator $w=[u,v']$ is
$$
      r(w)=-e(x(u),i y(v'))+e(x(v'),i y(u)).
$$
Vary the first and second coordinates separately. This realizes every value in $\mu_p$ while w fixes $M(\mu_{p^2})$ and all three point divisions. Furthermore $cwc^{-1}$ has the **same** r-value by applying the commutator formula to $cuc^{-1},cv'c^{-1}$. Indeed c negates i and inverts roots of unity, giving a double sign. On the kernel of the three Kummer coordinates in $G_M$, r is additive and invariant under $G_M$-conjugation, directly by its differential. Hence
$$
                         r((gw)^2)=r(g^2)+2r(w).
$$
The multiplier two is nonzero. Choose w so the result is nonzero. Chebotarev now supplies infinitely many deep primes satisfying all of (1). The construction depends only on the three point cocycles and T. No prescription on the unobserved complement of P has occurred.

For any such prime, the point rows at the pair have rank two and their common point kernel is exactly the span of X and Y. If $s=4$ this is the whole strict space. By (4) the alternating form on it is nonsingular. The mixed-order criterion of F44 local44 §§4–5 then gives valuation $p+3$ and $M_{31}\ne0$. Conversely any $M_{31}\ne0$ gives valuation $p+3$ and $p+3\ge p+1+s-2$, forcing $s=4$. This proves (3). The converse never assumes that the two-dimensional point subspace exhausts the strict space.

## 5. An explicit bound on the choice

The finite field of definition needed in §4 is
$$
       L=K(E[p],\mu_{p^2},X',Y',Z',T').
$$
Here $pZ'=Z$. The degree of M over K is at most $(p+1)^2$ by the Cartan action, and in fact is below $p^2$ since the split or inert Cartan has size $(p-1)^2$ or $p^2-1$. Adding $\mu_{p^2}$ costs at most p. The three point divisions cost at most $p^6$. Once $X',Y'$ are present one choice of $T'$ above $Y'$ costs at most p. The full torsion of G is not required. Its p-torsion is already rational by the splitting. Thus $n=[L:\mathbf Q]\le 2p^{10}$.

The extension is Galois over K since all the indicated torsors split over L. To see stability under conjugation, the conjugate of T lies over Y in the extension classified by $-iX$. Multiply T and its conjugate in the **second** variable of the biextension. This produces a scalar $a\in K^\times$ which is a unit at every good place. At each bad place there are local p-divisions of both lifts, with the same projection by $E(K_w)[p]=0$. Multiplying these two divisions in the second variable gives a pth root of a by the interchange law. Thus $a\in K^{\times p}$ as in §2. Given $T'$ above the real $Y'$, the complementary vector over $(Y',-iX)$ with product a chosen pth root of a is a division of the conjugate lift, defined over L. All such divisions are then defined over L. This proves Galois stability over $\mathbf Q$.

The only possible ramified rational primes are $2,5,37,41,p$, by good integral models and finite étale division torsors elsewhere. For each rational prime r the different estimate gives $v_r(d_L)\le n(1+v_r(n))$. Indeed after the unramified part, a totally ramified extension of degree e is generated by a uniformizer with Eisenstein polynomial. In its derivative at that uniformizer the terms have distinct valuations modulo e, so the valuation is at most $e-1+e v_r(e)$ from the leading term. Sum the local contributions and use $e\mid n$ by Galoisness. Hence
$$
              d_L\le(15170\,p\,n)^n.
$$
Apply [Kadiri and Wong, Theorem 1](https://arxiv.org/pdf/2105.14181#page=1) to the conjugacy class of $gw$ in $L/\mathbf Q$. The resulting prime is at most $d_L^{310}\le B(p)$. Such a prime is inert with $p^2\mid\ell+1$, so automatically avoids $102p$ and all bad places. A choice of a place realizing the given representative verifies (1), which is intrinsic. For the torus test, nondivisibility is unaffected by a change of place since conjugation exchanges the two extensions and their combined lift is p-divisible as just proved.

If q has not been fixed, an admissible q with nonzero point row is available below the same bound. Use $K(E[p],P_1/p)$ for one primitive basis point, degree at most $2p^4$, and prescribe conjugation times a nonzero plus Kummer translation. Its determinant gives $p\mid q+1$, enough for the second coordinate. No bound on the prime p to be tested follows.

## 6. A shallow version and exact frequency

One can dispense with the $p^2$ condition in (1) if two ordinary character choices are allowed in place of $M_{31}$. Suppose merely $p\mid\ell+1$ and impose (1). At $s=4$ the two matrices on the strict kernel have entries $A\ne0$ and B. At least one of $A+B,A-B$ is nonzero. Thus one of the two fully supported order-p tests has valuation four if and only if $\mathrm{Sha}[p]=0$. For this version omit $\mu_{p^2}$ in L and obtain the smaller bound $(30340 p^{10})^{620p^9}$. This version does not identify the endpoint moment on a shallow pair.

An additional saving is available when selecting the two-dimensional point kernel *after* the moving row is known. Among deep primes at fixed p and fixed q the point row has nonzero restriction to $\ker L_q|P$ with limiting probability $1-p^{-3}$. When this holds, take X,Y a basis of the joint point kernel and compute (6). The success probability for (6) conditioned on this row event is $1-p^{-1}$, regardless of s. To verify it, choose the basis and the lifts separately for every possible row kernel, finitely many possibilities. Condition on the ordinary point data for a Frobenius representative as in F44 check-tame44 §3. Multiplication by the commutators of §4 preserves those data and the cyclotomic depth, while shifting the T-coordinate by arbitrary doubled values. This works in a common finite Galois quotient for the finitely many choices, so counting representatives is legitimate. Nonzero T-coordinate is invariant under change of representative by (4). Consequently the density of acceptable choices is exactly
$$
                            (1-p^{-3})(1-p^{-1})
$$
within the deep primes. For a fixed prescribed X,Y,Z in §1, before allowing any basis change, the corresponding density is $p^{-2}(1-p^{-1})^2$. Both claims are for a fixed p with auxiliary prime bound tending to infinity. Only the choice has been accomplished independently. The nonzero torus coordinate controls the point block, while nonvanishing of the central moment on that block remains an arithmetic obligation.
