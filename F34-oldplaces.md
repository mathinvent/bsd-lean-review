# Removing the splitting conditions at p and the additive primes

This extends Section 1 of tame.md. The proposed calculation applies at **every** good regular q in the sense of F33. It uses only that the extension cut out by the character at q is unramified at the other places. In particular no residue condition on p, 2, 5, 37 or 41 is needed. No lifting comparison with a Bernardi height is invoked.

Use \(n=\#E(\mathbf F_q)\), so \(n=q+1\) for inert q. This n is even by rational two-torsion and is prime to p by regularity. For a point P among the ten points in tame.md, let \(X=nP\) and \(x(X)=a/d^2\) be reduced. Use the commutator form \(e'\) of that note. Write \(c_g=gY-Y\) with \(pY=X\), and
\[
 b(g)=gU/(U\Lambda_{c_g}(Y)),\qquad U^p=\Psi_p(Y)/d,\qquad h=-2b,
 \quad dh=c\cup c.
\]
Multiplicative notation for \(b\) and additive notation for h are related by the usual convention for \(\mu_p\). Write \((w,c)\) for the local lift to the two-layer shear, so \(dw=-\chi\cup c\). The two-cocycle to be localized is \(w\cup c-\chi\cup h\).

## Changing the division point locally

One can choose Y independently at each place within this computation. Indeed for \(Y'=Y+t\) take \(U'=U\Lambda_t(Y)\). With \(c'=c+dt\), the multiplication rule for \(\Lambda\) gives
\[
 \frac{b'(g)}{b(g)}=\frac{C(c_g,gt)}{C(t,c'_g)},\qquad
 h'=h-c\cup t+t\cup c'.
\]
The latter is exactly the change of primitive obtained by altering the second input by \(dt\) and then the first. With \(w'=w+\chi\cup t\) the obstruction changes by the coboundary \(-d(w\cup t)\). Another choice of root U changes h by a coboundary, also irrelevant. This local argument is needed because a single global choice of Y need not be fixed at all the places under consideration.

## The additive places

The doubling calculation F18 Step 4 gives \(d\) even and \(a\) prime to \(2\cdot7585\). Thus X is formal at 2 and nonsingular at each odd additive prime, possibly formal there. Multiplication by p is an isomorphism on the group of points with nonsingular reduction by the additive residue group and the formal group. Take Y in that group. Then \(c=0\) and \(w=0\) is a local lift. At a formal X the valuation of \(\Psi_p(Y)/d\) equals \(-p^2v_\ell(d)\), as \([p]\) is an automorphism of the formal group and the Laurent leading coefficient is p. At a nonformal X one has \(\ell\mid7585\), \(v_\ell(d)=0\), and Y reduces to a nonzero abscissa on \(y^2=x^3\). Indeed multiplication by p permutes the nonidentity points of the additive group. The odd division polynomial reduces to \(p x^{(p^2-1)/2}\) there by weighted homogeneity with both short Weierstrass coefficients zero. Its value is a unit. In both cases b is an unramified Kummer class. Since \(\chi\) is unramified the invariant vanishes.

## An integral primitive at the coefficient prime

Set \(S=\operatorname{Spec}\mathbf Z_p\), let \(\mathscr E/S\) be the good elliptic scheme and put \(\mathscr V=\mathscr E[p]\). All covers below are in the fppf topology. The key point is to produce a primitive on a flat cover, rather than treating a root of a p-adic unit as unramified.

First, on \(\mathscr E\) one has the integral Cartier divisor identity
\[
 \operatorname{div}\Psi_p=[p]^*(O)-p^2(O).
\]
The generic identity is the usual one. No vertical divisor occurs. Indeed \(\phi_p\) is monic in x, so it is nonzero on the generic point of the special fiber. The identity \(x([p]Y)\Psi_p(Y)^2=\phi_p(Y)\) implies that \(\Psi_p\) is also nonzero there because the multiplication map remains finite surjective. The right hand side of the divisor identity has no vertical component either. The good model is regular with integral special fiber.

Next use the universal torsion section t over \(\mathscr V\). On \(\mathscr E_{\mathscr V}\) the line bundle of \(p((O)-(-t))\) comes from \(\mathscr V\). In the relative \(\operatorname{Pic}^0\) its class is \(pt=0\) by elliptic self-duality. Rigidification at O gives the assertion even over this possibly nonreduced base. The base is affine semilocal since it is finite over a local ring, so every invertible module there is free. Thus there is a rational function f with that Cartier divisor. This is also the standard theta-group construction for the line bundle \(p(O)\). Compare the relative theta and Picard construction in [Carls, §4.3](https://math.leidenuniv.nl/scripties/carls.pdf).

There is no need to extract a p-th root of an arbitrary unit to normalize f. Set
\[
 R_t(W)=\Psi_p(W+t)/\Psi_p(W),\quad
 A=f(W)^p/R_t(W),\qquad B=f(W)f(-W-t).
\]
A and B have trivial Cartier divisors by the integral identity, translation and \(pt=0\). Therefore both are units coming from \(\mathscr V\), since the elliptic scheme has only base global functions. As \(R_t(-W-t)R_t(W)=1\), we have \(A^2=B^p\). Put
\[
 \Lambda_t(W)=f(W) B^{(p-1)/2}/A .
\]
It has p-th power \(R_t\), is inverted by \(W\mapsto-W-t\), and agrees on the generic fiber with the uniquely normalized function of tame.md. This construction uses no division by p. In particular the commutator pairing extends integrally, also clear since it is a fixed nonzero scalar multiple of the Weil pairing.

Now take the finite faithfully flat scheme \(\mathscr C=[p]^{-1}X\) with tautological point Y. The pullback of the divisor \((O)\) on \(\mathscr C\) admits a global equation r, because this base too is semilocal. Its generic fiber is disjoint from O, hence r is a nonzerodivisor and invertible generically. The pullback of \((O)\) by X on S has equation d up to a unit, by the formal parameter at O. Consequently
\[
 A_Y=\Psi_p(Y)r(Y)^{p^2}/d\in\mathcal O(\mathscr C)^\times.
\]
On \(\mathscr C\times_S\mathscr C\), for \(t=Y_2-Y_1\), the unit
\[
 L_{12}=\Lambda_t(Y_1)\left(r(Y_2)/r(Y_1)\right)^p
\]
has p-th power \(A_{Y_2}/A_{Y_1}\). The ratios displayed here are initially generic functions. Their Cartier divisors cancel integrally by the preceding construction, since the two section divisors pull back with local equations \(r(Y_1)\) and \(r(Y_2)\). The pullbacks are legitimate because every scheme in question is flat over S and the horizontal divisors are avoided generically.

On the finite flat refinement with \(U'^p=A_Y\), the overlap quotient \(b_{12}=U'_2/(U'_1L_{12})\) belongs to \(\mu_p\). The Čech differential of \(h_{12}=-2b_{12}\) equals \(c\cup c\) for \(c_{12}=Y_2-Y_1\). On the generic fiber \(U'=r(Y)^pU\), so this is precisely the original cochain calculation. The identity extends to the whole triple overlap by flatness over S. This works for both ordinary and supersingular reduction, with no étaleness assumption on \(\mathscr V\).

Finally the local character at p extends over S as it is unramified. The two-layer Kummer lift is integral. In fact the unramified twist of the trace lattice gives an abelian scheme, and its \(T^2\)-kernel is the unramified shear of \(\mathscr V\oplus\mathscr V\). Apply the Kummer sequence on that scheme, or [Česnavičius, Proposition 2.5(d)](https://arxiv.org/pdf/1301.4724). Its projection to \(\mathscr V\) represents the class of \(\mathscr C\) already over S. Equality on the generic fiber suffices because a generically trivial torsor under a finite flat group over a DVR has a section by properness. Fix an isomorphism of the projected torsor with \(\mathscr C\).

Refine the cover to trivialize the character, select a shear-Kummer section above Y, and keep the radical \(U'\). In these frames the overlap coordinates \((w,c)\) satisfy \(dw=-\chi\cup c\) by the shear rule, where \(c_{12}\) is the same tautological difference used above. One can check this directly on triples by transporting the second overlap through the first frame, which adds \(\chi_{12}c_{23}\) to its first coordinate. The Čech two-cocycle \(w\cup c-\chi\cup h\) therefore defines a class in \(H^2_{\rm fppf}(S,\mu_p)\) whose restriction gives the desired local obstruction. This group vanishes by the fppf Kummer sequence, \(\operatorname{Pic}(\mathbf Z_p)=0\) and \(\operatorname{Br}(\mathbf Z_p)=0\). Thus the invariant at p is zero. Only the natural map from Čech classes to derived cohomology is used. No identification of the two theories in general is necessary.

## Consequences for the tame direction

All places except q now contribute zero. Section 1 of tame.md at q proves
\[
 H^{\rm pt}_{\chi}(P,P)=\pm n^{-2}\lambda_p(a_n(P))
\]
for all regular q, without a radical splitting assumption. This proves the claimed removal for the proposed cochain model, conditional on the inherited F33 obstruction criterion.

In the finite evaluation of \(a_n\bmod q\) without massive rational multiples, Section 2 of tame.md used the radical splitting to ignore cancellation at bad primes. That argument needs adjustment here. Write \(n=2m\) and **start at \(2P\)**. Its reduced numerator is prime to \(2\cdot7585\) and its denominator is even. Apply the degree \(m^2\) homogeneous multiplication forms to these coordinates. There is no common factor at good odd primes by the degree argument of tame.md. At 2 the monic numerator and even denominator give an odd numerator. At an odd divisor of 7585 the numerator polynomial is \(x^{m^2}\) modulo that prime by weighted homogeneity and monicity. Thus no cancellation occurs anywhere. Since \(m(2P)\) is a double the numerator is positive, and these forms give the actual \(a_n\bmod q\).

For the simultaneous test in (A)–(D) keep q inert. The selection now requires only the progression and (B). One can **also** save the five radical dimensions per prime in the degree bound. For the four point classes take diagonals of the above primitive at the four points \(2P_i\) and their six pair sums. With coherently chosen division points, polarize by taking half the difference of the diagonal primitives. This gives the symmetric primitives for the four classes scaled by 2, which is a unit. At a regular q choose the prime in the governing field for which all four division points are locally fixed. At q the primitive is then just the radical Kummer cocycle and the local height is its Frobenius value up to a fixed nonzero scalar. All other places vanish by this note. The argument at the additive primes applies already to \(2P\), so this choice does not depend on q. These primitives are unramified outside \(pN\) by the good-prime calculation of tame.md. Consequently central translations in this field alone suffice to prescribe nonsingularity. No information from the radical fields \(R_p\) is needed. The degree bound is now \(2\prod_{p\mid D}2p^{20}\le D^{21}\). In (A) both occurrences of \(D^{26}\) may be replaced by \(D^{21}\). In particular the original, weaker bound still holds even if one retains the radical splitting condition throughout.

This proof proposal has not been formalized. The higher obstruction and CM input from F33 remain separate. The argument does not give a bound on the last prime in the support of the base group.
