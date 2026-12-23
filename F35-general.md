# F35. Exact relative leading coefficients in towers that keep the four marked generators

## Result and scope

For the marked \(E:y^2=x^3-7585x\), one can construct an infinite sequence of totally real multiquadratic fields \(K_j\) of degrees \(m=2^j\) with
\[
 E(K_j)=E(\mathbf Q),\qquad
 \mathrm{res}\colon \Sha(E/\mathbf Q)\hookrightarrow\Sha(E/K_j),\qquad
 T_j=\#\bigl(\Sha(E/K_j)/\mathrm{res}\,\Sha(E/\mathbf Q)\bigr)<\infty.
\]
One gets the **exact scalar** \(T_j\), including its dyadic part, from a product of rank-zero twist orders and elementary local factors. The normalized analytic coefficient over \(K_j\) is exactly \(T_j\) times the corresponding coefficient over \(\mathbf Q\). Moreover
\[
 v_2(T_j)\ \ge\ (j-2)2^j+j(j-1)+2 .
\]
In particular arbitrarily large finite primary growth occurs while the entire point group remains unchanged. No base finiteness, unproved tame comparison, elliptic RH, general rank equality, or higher-rank leading-term formula is used in the relative assertion. On (R), both coefficients are the normalized fourth derivatives. Without (R), use the actual analytic order at both places and the rank-four regulator.

This settles the relative normalization in the indicated extensions. It leaves the absolute rational-base scalar unchanged and unknown. I make no priority claim for the applications of restriction of scalars or isogeny invariance.

## 1. Constructing the tower

Let \(D=7585\). Choose pairwise coprime squarefree \(d_i>1\), each \(1\bmod 8\cdot 3\cdot7\cdot13\cdot D\). Additional finitely many prescribed splitting conditions away from previous ramification can be imposed. Write \(d_S=\prod_{i\in S}d_i\), and \(K_j=\mathbf Q(\sqrt{d_1},\ldots,\sqrt{d_j})\). Require
\[
                          L(E^{d_S},1)\ne0\quad(S\ne\varnothing).
\]
Here \(E^d:y^2=x^3-Dd^2x\). At stage j, keep all previous products fixed and vary \(d_j\) in the progression, imposing coprimality with the preceding products. This set has positive density among positive integers by elementary squarefree sieving. For each fixed previous character, [Smith, Theorem 1.1 and (1.2)](https://arxiv.org/pdf/2503.17619) gives full 2-power Selmer corank at most one outside a zero-density set of twisting integers. Each new twist has positive sign by the usual root-number formula \(\epsilon(E^d)=\epsilon(E)\chi_d(-N)\), since the discriminant d is positive and split at \(2N\). Dyadic parity forces corank zero. The union of finitely many exceptional sets still has density zero. By [Burungale–Tian, Theorem 1.1](https://arxiv.org/pdf/2506.03465), the CM rank-zero 2-converse applies even at the bad prime 2. This proves the requirement at every stage, without any uniform density estimate as j varies. A search for nonzero central values terminates by dovetailing rigorous positive-precision enclosures. No numerical search threshold follows.

For each \(S\ne\varnothing\), [Burungale–Flach, Corollary 2 and its discussion](https://arxiv.org/pdf/2206.09874), as in F33 Steps 3–4, gives rank zero, finite \(\Sha\) of order \(A_S\), and the exact central value. Write \(g_\ell=\#E[2](\mathbf F_\ell)\in\{2,4\}\), \(G_S=\prod_{\ell\mid d_S}g_\ell\). The local product for the twist is \(16G_S\). At old bad places the twist is split. Each new \(\ell\) is at least 5 and gives \(I_0^*\), with auxiliary polynomial \(X^3-D(d_S/\ell)^2 X\) having distinct roots. Its number of roots over the residue field plus one gives \(g_\ell\) by [Tate's algorithm, short-model case](https://uva.theopenscholar.com/files/ken-ono/files/tamagawalivefile.pdf). At these primes discriminant valuation six gives minimality. The full real period is \(\Omega/\sqrt{d_S}\).

The three split good primes \(3,7,13\) have reduced orders \(4,8,18\) respectively by direct counting. Prime-to-residue-characteristic torsion injects under reduction. These orders bound the torsion by two, both over \(K_j\) and on every rational twist here. Indeed 3-primary torsion is excluded at 7, all other odd torsion at 3 and the 2-part is bounded at 13. The point \((0,0)\) supplies the lower bound. Hence
\[
                 L(E^{d_S},1)=4\,\Omega\,G_S A_S/\sqrt{d_S}.       \tag{1}
\]

## 2. Integral point control

The character decomposition of \(E(K_j)\otimes\mathbf Q\) shows that only the trivial character survives, since all nontrivial components have rank zero. For a point P over \(K_j\), every \(\sigma P-P\) therefore belongs to the two-element torsion group. Each coordinate involution is inertia at a prime dividing \(d_i\), since only that quadratic generator ramifies and the primes are odd. At such a good place it fixes the reduction of P. Reduction is injective on torsion of order two there, so this difference is zero. The coordinate involutions generate the group. This gives equality on integral Mordell–Weil groups, including the absence of any saturation index. In the BSD regulator with *field-relative* heights, each pairing entry on the F18 basis is multiplied by m. The determinant is \(m^4R\), also when working with the full abscissa height convention.

The original minimal differential remains minimal over \(K_j\), since old bad primes split and good reduction persists. Its Tamagawa product is \(16^m\). By conductor–discriminant for the multiquadratic field, \(\Delta_j=|\mathrm{disc}(K_j)|=\prod_{S\ne\varnothing}d_S\). Thus the period including the discriminant factor is \(\Omega^m/\sqrt{\Delta_j}\). Set
\[
 B_j=\frac{\Omega^m\,16^m\,m^4R}{4\sqrt{\Delta_j}},\qquad
 B_0=4\Omega R,\qquad
 W_j^*=\frac{L^*(E/K_j,1)}{B_j},
\]
where \(L^*\) is the first nonzero Taylor coefficient. In particular \(W_0^*=W\) on (R). The decomposition of the induced representation gives the **full** Euler-factor identity \(L(E/K_j,s)=L(E,s)\prod_{S\ne\varnothing}L(E^{d_S},s)\), including the ramified factors by Artin formalism. By (1) the analytic order is unchanged. Multiplying and cancelling gives exactly
\[
 \frac{W_j^*}{W_0^*}
    = Z_j := 4^{1-m}m^{-4}\prod_{S\ne\varnothing}G_S A_S .           \tag{2}
\]
There are no derivatives of auxiliary factors in this equality, since it uses the first nonzero coefficient of the product.

## 3. Integral identification without base finiteness

Over \(\mathbf Q\) the character maps give an isogeny
\[
 \prod_{S\subseteq\{1,\ldots,j\}} E^{d_S}
      \longrightarrow \mathrm{Res}_{K_j/\mathbf Q} E
\]
whose reverse composite in both orders is multiplication by m. Indeed, after base change to \(K_j\) and identifying the twists, the matrix is the character table of \((\mathbf Z/2)^j\), with transpose as reverse map. The maps descend by equivariance. The trivial column induces restriction on \(\Sha\) under Shapiro, including the local conditions. For each odd p these maps give mutually inverse isomorphisms on p-primary groups after dividing the reverse map by m. There is no need to assume those groups finite. Thus the odd part of the cokernel is exactly the product of the odd parts of the \(A_S\), in the sense of orders. At 2, F18 Step 2 gives \(\Sha(E/\mathbf Q)[2^\infty]=0\). This proves injectivity of restriction at all primes. The target 2-part is finite since the source of the displayed isogeny has finite 2-part, the reverse map has kernel killed by m, and the m-torsion in the target \(\Sha\) is finite by descent.

For the dyadic valuation use just the arithmetic invariance facts in [Dokchitser–Dokchitser, proof of Theorem 2.3, page 6](https://pure.mpg.de/pubman/item/item_3122955_1/component/file_3122956/dokchitser_birch_2010.pdf). The BSD quotient with only the 2-primary \(\Sha\) order is preserved by restriction of scalars, and its ratio under isogeny has trivial 2-valuation when the 2-parts are finite. Here those facts apply directly to the two abelian varieties above. This is an application of the proof's isogeny and restriction statements, since the source contains twists rather than only permutation restrictions. One may use the standard BSD height convention throughout the comparison. A uniform change of height convention cancels as both total ranks are four. The discriminant and archimedean terms cancel by §2. Explicitly the ratio
\[
 \frac{B_j\,\#\Sha(E/K_j)[2^\infty]}
 {B_0\prod_{S\ne\varnothing}
         (4\Omega G_S/\sqrt{d_S})\,2^{v_2(A_S)}}
\]
is rational of valuation zero. It follows that \(v_2(T_j)=v_2(Z_j)\). Since all \(G_S\) and m are powers of two, the odd valuations from the preceding paragraph agree as well. Both sides are positive rationals. This proves
\[
 \boxed{\displaystyle T_j=Z_j\in\mathbf Z_{>0},\qquad
                 W_j^*=T_j W_0^*.}                                    \tag{3}
\]
The 2-part is the order of a finite primary group with its nondegenerate alternating Cassels–Tate pairing. All odd parts are products of orders of finite elliptic-curve obstruction groups. Therefore \(T_j\) is even a perfect square, with no base finiteness input. This last observation is unnecessary for (3).

## 4. Forced growth, including the dyadic loss

For each nonempty S write \(T(S)\) for the same relative order over the quadratic field \(\mathbf Q(\sqrt{d_S})\). The preceding argument for one generator gives
\[
 T(S)=G_S A_S/64,\qquad
 T_j=2^{4(m-1-j)}\prod_{S\ne\varnothing}T(S).                       \tag{4}
\]
Consequently \(v_2(G_S A_S)\ge6\) even for twists supported on very few primes. One also has \(v_2(G_S)\ge 2|S|\). For each i the product of the quadratic symbols \((D/\ell)\) over \(\ell\mid d_i\) is \(+1\) by reciprocity and \(d_i\equiv1\bmod 4D\). Thus a single ramified prime already has \(g_\ell=4\), and two or more primes contribute at least two powers of 2. Pairwise coprimality gives the bound on S. Combining (2) and (4) yields
\[
 \begin{aligned}
 v_2(T_j)
 &\ge -2(m-1)-4j+\sum_{S\ne\varnothing}\max(6,2|S|)\\
 &= -2(m-1)-4j+jm+4j+2\binom j2\\
 &= (j-2)2^j+j(j-1)+2 .
 \end{aligned}
\]
The first three bounds for \(j=1,2,3\) are \(0,4,16\). In particular the relative order is unbounded in this rank-four tower. Formula (4) explicitly accounts for the power of two that would be lost by just multiplying quadratic relative orders.

A consequence about precision is exact. For any real b,
\[
                  |W_j^*-b T_j|=T_j|W_0^*-b|.
\]
The growing integer \(T_j\) amplifies every nonzero discrepancy, however small, and can be chosen arbitrarily divisible by 2. The formula also shows why controlling only the order of magnitude or the ratios of tower coefficients cannot determine the absolute constant. Even in the multiplicative family \(bT_j\), an arbitrary b satisfies all scale transitions. On base finiteness, \(b=\#\Sha(E/\mathbf Q)\) gives the true arithmetic orders. The relative formula does not bound the difference for that b. It gives neither F34 Step 29 nor the missing base support exclusion.

## 5. Higher ranks with exact absolute formula in a different setting

On the separate low-corank theorem (LC), [Theorem 1.1, October 7 preprint](https://mathcommunity.github.io/oai-math-revised/papers/Exact-Birch-Swinnerton-Dyer-Formula-from-Low-Selmer-Corank-October-7-2026/exact-bsd-low-selmer-corank.pdf), one has this application. Start with any rational curve A of negative sign and full 2-power Selmer corank one. Such a starting twist exists in each rational twist family by Smith. Choose a similar tower of positive discriminants split at \(2N_A\). Smith and parity now give **corank one** at every nontrivial character by the same induction. By (LC), every character constituent, including A itself, has rank and order one and satisfies the full rational formula. By the same character isogeny, all \(\Sha(A/K_j)\) are finite, and the arithmetic quotient equals the product of the character quotients by restriction and isogeny invariance. Artin factorization gives the identical product for the leading coefficients. Thus one fixed elliptic curve A has the exact absolute BSD formula at ranks \(2^j\) up this tower. Also, for any fixed such multiquadratic field split at \(2N_A\) and with its discriminants prime to a varying negative-sign twist parameter in an admissible progression, all but density zero of the parameters in that progression give this rank and formula. In this last statement choose the varying twists split at \(2N_A\) as well, so the signs do not change. A finite union of Smith exceptional sets suffices.

This application is conditional on the low-corank input and concerns higher rank over number fields whose rational character constituents all have rank one. It gives no decomposition of a single higher-rank elliptic curve over \(\mathbf Q\) into such constituents. Indeed every restriction tower of the kind above contains the original rational character once. Eliminating the original coefficient by comparing those towers cancels the original arithmetic factor in exactly the same way.

