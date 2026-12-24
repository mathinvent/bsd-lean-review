# F43. Recovering the absolute derivative from finite Selmer orders of auxiliary twists

## 1. Statement and scope

Let $D=7585$, $E:y^2=x^3-Dx$, $N=32D^2$, $A=\sqrt N/(2\pi)$, and let $\Omega$ denote the full real period. Use the conductor, root number $+1$, Tamagawa product 16, $A<7000$ and $\Omega>1/2$ from the marked data. Write $a_n$ for the classical, unnormalized Hasse–Weil coefficients. Define
$$
 F(z)=A^z\Gamma(1+z)L(E,1+z),\qquad C_j=F^{(j)}(0).
$$

There is an absolute recovery formula for every fixed even j, in particular for $C_2$ and $C_4$, using **nonnegative finite arithmetic weights** and characters of positive quadratic discriminants. No signed primitive central values, point counts for the base curve, analytic rank of the base, or base order of the Tate–Shafarevich group enter the data. Unlike the fixed cyclic tower of F40–F41, this uses many distinct quadratic extensions.

For an integer scale $X\ge 1$ take positive squarefree d with $d\equiv1\bmod N$ and $X/2\le d\le 5X/2$. In the asymptotic assertions take $X>2$, so the trivial twist is absent. Put
$$
 E_d:y^2=x^3-Dd^2x,\qquad b=\lceil X^{5/16}\rceil,\qquad
 m=\operatorname{lcm}(1,\ldots,b),\qquad
 Z_d=\frac{\#\operatorname{Sel}_m(E_d/\mathbf Q)}
                {\# E_d(\mathbf Q)[m]}.
$$
Write $c_d$ for the product of the finite Tamagawa numbers of $E_d$. For a fixed nonnegative smooth function $\Phi$ supported on $[1/2,5/2]$ and equal to one on $[1,2]$, use
$$
 W_d=\Phi(d/X)\,\frac{c_d}{4\sqrt d}\, Z_d\,\mathbf1_{Z_d<b^2}.
 \tag{1}
$$
The inputs to $Z_d$ can equivalently be computed separately at prime powers at most b. The power of X in b bounds the largest prime power, **not** m or the work needed for descent.

With $\chi_d$ the Kronecker character, put
$$
 T_X(u)=X^{-1}\sum_d W_d\chi_d(u).
$$
For each fixed $0<\delta<1/11$ and all sufficiently large X, simultaneously at every good prime $\ell\le Y=\lfloor X^{1/11-\delta}\rfloor$,
$$
 \boxed{\quad a_\ell=\operatorname{nint}
       \left((\ell+1)\frac{T_X(\ell)}{T_X(\ell^2)}\right).\quad}
 \tag{2}
$$
The denominator is then strictly positive. Complete the list through Y by the good Euler recursion and zero coefficients at bad primes. Denote this reconstructed list by $b_n(X)$. With
$$
 H_{j,n}=\frac2A\int_1^\infty(\log v)^j e^{-nv/A}\,dv
$$
one has
$$
 \boxed{\quad C_j=\sum_{n\le Y} H_{j,n} b_n(X)+O_{E,j}(e^{-Y/(2A)}).\quad}
 \tag{3}
$$
This is an asymptotic, without an explicit starting X. A second version in §6 gives $C_j$ directly from two independent copies of the weights, with no reconstruction by rounding. Both are paper consequences of established results and the arguments below. Neither proves the comparison $C_4=96\Omega R\,\#\mathrm{Sha}(E)$ or the exact vanishing of $C_2$.

## 2. Exact finite arithmetic weights

First allow **any** integer $b\ge6$ and the corresponding m. Denote $L(E_d,1)$ by $L_d$.

The discriminants are fundamental, prime to $2D$, and the twist conductor is $Nd^2$ with positive sign, by the coprime twist rule and $\chi_d(-N)=1$. The differential $dx/(2y)$ is minimal since the valuations of the displayed discriminant $64D^3d^6$ are all below 12. The real period is $\Omega/\sqrt d$ by scaling. Every old bad place sees a local square d, so $c_d\ge16$. At 5 and 37 the twists have the original type III reduction. Their component groups have order two and the identity components have additive reduction. Reduction therefore rules out all odd torsion prime to the corresponding residue characteristic. Using both places excludes all odd torsion. The only nonzero rational point of order two is $(0,0)$ since D is nonsquare, and it cannot be a double because the numerator of the duplication formula is $(x^2+Dd^2)^2$. Hence the torsion order is two.

When $L_d\ne0$, [Burungale–Flach, Corollary 8](https://arxiv.org/pdf/2206.09874#page=7) and isogeny invariance apply to the CM newform of $E_d$. They give rank zero, finite group and
$$
 L_d/\Omega=c_d\,\#\mathrm{Sha}(E_d)/(4\sqrt d).
 \tag{4}
$$
In particular $L_d>0$. The alternating perfect pairing on this finite group shows that its exponent squared divides its order. Indeed, at each prime an element of maximum order has a partner pairing to a value of the same order. The pairing with both elements proves independence, giving a subgroup of square order as asserted. If the order is below $b^2$ the exponent consequently divides m. Thus $Z_d$ equals the full order by Kummer. For larger orders Kummer still gives $Z_d=\#\mathrm{Sha}(E_d)[m]$ and this never exceeds the order.

When $L_d=0$, use the contrapositive of [Burungale–Tian, Annals of Mathematics 203 (2026)](https://annals.math.princeton.edu/2026/203-1/p01) for a CM elliptic curve over the rationals at each prime p. The $p^\infty$-Selmer corank is positive. In fact
$$
 \frac{\#\operatorname{Sel}_{p^k}}{\# E_d(\mathbf Q)[p^k]}
     =p^{k\operatorname{rank} E_d}\#\mathrm{Sha}(E_d)[p^k]
     \ \ge\ p^k .
$$
If the rank is zero the inequality follows from the positive corank of the cofinitely generated p-primary obstruction group, which then contains $\mathbf Q_p/\mathbf Z_p$. Multiplication over $p^k\parallel m$ gives $Z_d\ge m$. The lcm of the last three integers at most b is at least $b(b-1)(b-2)/2>b^2$. Hence (1) is zero in this case, independently of the actual rank or finiteness of the obstruction group.

In particular, for every d,
$$
 0\le W_d\le\Phi(d/X)L_d/\Omega,\qquad
 W_d\ne\Phi(d/X)L_d/\Omega\ \Longrightarrow\
 L_d/\Omega\ge 4b^2/\sqrt d .
 \tag{5}
$$

There is also a pointwise version, useful without any tail asymptotics. For the larger $b=\lceil20\sqrt X\rceil$ one has exact equality of weights for every d. To see this, the split Mellin formula gives
$$
 |L_d|\le 2\sum_{n\ge1}|a_n|e^{-n/(Ad)}/n
 \le \frac12\sum_{0\ne z\in\mathbf Z[i]} \frac{e^{-|z|^2/(Ad)}}{|z|}.
$$
Here the coprime twist multiplies coefficients by $\chi_d(n)$. In the Gaussian CM expansion of $a_n$, each ideal of norm n prime to the conductor contributes a number of modulus $\sqrt n$. Each ideal has four generators. On the square shell of maximum coordinate k there are $8k$ terms with $|z|\ge k$. Thus
$$
 |L_d|\le 4\sum_{k\ge1} e^{-k^2/(Ad)}
 \le 2\sqrt{\pi Ad}<300\sqrt d.
$$
When $L_d\ne0$, (4) gives $\#\mathrm{Sha}(E_d)<150d\le375X<b^2$.

## 3. Removing large levels on average

For the smaller b in §1, the unweighted bound
$$
 \sum_d |L_d|^2\ll_{E,\epsilon} X^{1+\epsilon}
 \tag{6}
$$
suffices. For clarity it follows directly from the [Heath-Brown quadratic large sieve, as stated in Soundararajan–Young, Theorem 2.4](https://arxiv.org/pdf/0907.4747#page=4). Use $L_d=2\sum a_n\chi_d(n)e^{-n/(Ad)}/n$ and truncate at $M=\lceil X\log^2 X\rceil$ with error smaller than every fixed inverse power for sufficiently large X. This follows by $|a_n|\le2n$ and geometric summation. The summation is over odd n since the coefficient at 2 is zero. Split uniquely as $n=ht^2$ with h squarefree. Each fixed t contributes the factor $\mathbf1_{(t,d)=1}$ and the character $\chi_d(h)=(h/d)$ by reciprocity. The exponential weight is positive decreasing in h. Partial summation bounds this contribution by twice the maximal absolute initial partial sum with coefficients $a_{ht^2}/(ht^2)$. Their squared sum is $\ll_\epsilon M^\epsilon/t^2$ by the divisor bound and $|a_n|\le\tau(n)\sqrt n$.

For each t pad to a power of two and decompose initial intervals into disjoint dyadic blocks, at most one per scale. Cauchy and summation over all blocks cost $O(\log^2(2M))$ over the large sieve bound for the full coefficient list, since blocks at a given scale partition that list. The resulting norm over d is $\ll_\epsilon X^{1/2+\epsilon}/t$. The triangle inequality and the harmonic sum over t prove (6), relabeling $\epsilon$. The sieve is applied only to odd squarefree h and d. This argument uses no moment asymptotic at the even conductor.

By (5), lost weight is bounded by the upper weight restricted to $L_d\gg_E b^2/\sqrt X$. Hence for every u the cost in $T_X(u)$ of clipping is at most
$$
 \ll_{E,\Phi} \frac{\sqrt X}{b^2 X}\sum_d L_d^2
 \ll_{E,\Phi,\epsilon} X^{-1/8+\epsilon}.
 \tag{7}
$$
The choice $5/16$ matches this loss to the first-moment error below. More generally $b=\lceil X^{1/4+\eta}\rceil$ gives a loss $O(X^{-2\eta+\epsilon})$.

## 4. Local factors and recovery without central-value signs

Use [Radziwiłł–Soundararajan, Proposition 2 and §10, equations (34)–(36)](https://arxiv.org/pdf/1403.7067#page=7), with $\kappa=a=v=1$ and $N_0=\operatorname{lcm}(8,N)=N$. Their normalized coefficient at $\ell$ is $a_\ell/\sqrt\ell$ and their center $1/2$ is our 1. The theorem has the required uniform error in u. We use only $v=1$. Write $a=a_\ell$ **locally** and put
$$
 \beta_\ell=\frac{\ell^2(\ell+1)}
 {\ell^2(\ell+1)+(\ell+1)^2-a^2}.
$$
For $u$ prime to N with all exponents at most two, (7) and that proposition yield
$$
 T_X(u)=B\prod_{\ell\parallel u}\frac{\beta_\ell a_\ell}{\ell+1}
            \prod_{\ell^2\parallel u}\beta_\ell
     +O_{E,\Phi,\epsilon}(X^{-1/8+\epsilon}u^{3/8}).
 \tag{8}
$$
Here B is the fixed positive main constant for $u=1$, including $1/\Omega$. Its nonvanishing follows from the nonzero product constant of Proposition 2 and the positive symmetric-square value at 1 (equivalently the positive Rankin–Selberg residue). The bad factors in $L_a$ are one by additive reduction. Positivity also follows from nonvanishing and the nonnegative weights.

To check the ratio of local factors, before imposing the discriminant coprimality weight write
$$
 U=\sum_{k\ge0}a_{\ell^{2k}}/\ell^{2k}
 =\frac{\ell(\ell+1)}{(\ell+1)^2-a^2},\qquad
 V=\sum_{k\ge0}a_{\ell^{2k+1}}/\ell^{2k+1}
 =\frac{\ell a}{(\ell+1)^2-a^2}.
$$
These follow by taking the even and odd parts of $(1-ax+\ell x^2)^{-1}$ at $x=1/\ell$. The three local factors in the square condition of §10 for exponents $0,1,2$ of u are $(1+\ell U)/(\ell+1),\ \ell V/(\ell+1),\ \ell U/(\ell+1)$, respectively, apart from the common squarefree density. Their ratios give (8), including the case $a=0$. This is an evaluation of finitely many changed Euler factors, not an exchange of a conditionally convergent product with the family sum.

By Hasse, $1/2\le\beta_\ell<1$ for all these primes. For $\ell\le Y$ the denominator in (2) is bounded away from zero, since $X^{-1/8+\epsilon}Y^{3/4}=o(1)$ for sufficiently small $\epsilon$. On subtracting $a_\ell$ from the quantity before rounding, the main terms cancel. The remaining error is
$$
 \ll_{E,\Phi,\epsilon} X^{-1/8+\epsilon}
      ((\ell+1)\ell^{3/8}+2\sqrt\ell\,\ell^{3/4})
 \ll_{E,\Phi,\epsilon} X^{-1/8+\epsilon}\ell^{11/8}.
$$
Taking $\epsilon<11\delta/8$ sufficiently small proves (2). The paired Mellin integral, as in F40 local40 §5, gives the exact series $C_j=\sum_{n\ge1}a_nH_{j,n}$ for every even j. Since $H_{j,n}\ll_{E,j}e^{-n/A}$, (3) follows. One may also evaluate the finite quotients with absolute error at most $1/8$ before rounding as the mathematical error tends to zero.

## 5. A two-variable arithmetic calculation for prime powers

The rational functions of a character in (8) make it possible to use a bounded number of copies of the family irrespective of the exponent of a prime power. The following derivation avoids iterative root choices. On $s\in\{0,1,-1\}$ put
$$
 J(s)=s^2,\qquad U_\ell(s)=(\ell+1)s,\qquad
 V_\ell(s)=(\ell+1)^2s^2-\ell^2(\ell+1)(1-s^2).
$$
The normalized limiting local averages in (8) of $J,U_\ell,V_\ell$ are respectively $\beta_\ell,\beta_\ell a,\beta_\ell a^2$. The last identity follows by clearing the denominator of $\beta_\ell$. On two independent copies $(s,t)$ the four functions
$$
 J(s)J(t),\qquad U_\ell(s)J(t),\qquad
 U_\ell(s)U_\ell(t),\qquad V_\ell(s)U_\ell(t)
 \tag{9}
$$
have normalized limiting means $\beta_\ell^2 a^i$ for $i=0,1,2,3$.

For $\ell\equiv1\bmod4$ write $\ell=u^2+v^2$. CM gives $a\in\{\pm2u,\pm2v\}$, hence $a^4-4\ell a^2+16u^2v^2=0$. Define $P_0=1$, $P_1=Z$ and $P_e=ZP_{e-1}-\ell P_{e-2}$. Reduce $P_e$ modulo the displayed monic quartic in Z and use its four remainder coefficients to combine (9), giving a function $Q_{\ell,e}(s,t)$. At inert primes put $Q_{\ell,e}=P_e(0)J(s)J(t)$. This constructs the functions without the unknown choices of signs or Gaussian associates. Their means are $\beta_\ell^2 a_{\ell^e}$ by the Euler recursion.

## 6. A smooth absolute comparison using two auxiliary orders at a time

For $(n,N)=1$ define
$$
 Q_n(d,d')=\prod_{\ell^e\parallel n}
 Q_{\ell,e}(\chi_d(\ell),\chi_{d'}(\ell)),\qquad
 B_n(d,d')=\mathbf1_{(dd',n)=1}.
$$
Use empty products equal to one. Write
$$
 [Q]_X=X^{-2}\sum_{d,d'} W_d W_{d'} Q(d,d'),\qquad
 \mathcal A_j(X)=
 \sum_{\substack{n\le(\log X)^2\\(n,N)=1}}
 H_{j,n}\frac{[Q_n]_X}{[B_n]_X}.
 \tag{10}
$$
Use zero for a quotient with zero denominator at early stages. The copies are sampled with replacement. Then
$$
 \boxed{\quad \mathcal A_j(X)=C_j+O_{E,j,\Phi,\epsilon}(X^{-1/8+\epsilon}).\quad}
 \tag{11}
$$

Indeed the limiting terms from (8) for the numerator and denominator are $B^2 a_n\prod_{\ell\mid n}\beta_\ell^2$ and $B^2\prod_{\ell\mid n}\beta_\ell^2$. The sense of the assertion with moving n is uniform, as follows. In the quotient by the CM quartic, multiplication by Z on the four coefficients has column sum norm at most $9\ell^2$ since $16u^2v^2\le4\ell^2$. The Euler recursion then bounds the sum of absolute remainder coefficients by $(10\ell^2)^e$. The four polynomials (9) have sums of absolute coefficients at most $10\ell^4$ for $\ell\ge3$. Thus the sum of absolute coefficients in the product $Q_n$ is at most $n^{11}$, since $100\le\ell^5$. The same loose bound covers inert factors. Every monomial gives a product of two $T_X$ values with arguments at most $n^2$. Each $T_X(u)$ is absolutely bounded by $T_X(1)=O(1)$, so the total error is $\ll_\epsilon n^{12}X^{-1/8+\epsilon}$. The denominator main term is at least $B^2 n^{-2}$ and the error is negligible uniformly in the chosen range. Division costs at most a further fixed polynomial in n, harmless against $H_{j,n}$. The omitted series tail is smaller than any fixed inverse power of X. This proves (11).

For the marked curve this produces the following two exact tasks expressed without complex twist values. Let $R$ be the regulator with the F18 normalization. The existing nonzero fourth-derivative bound, even sign and central vanishing give
$$
 \begin{aligned}
 \operatorname{ord}_{s=1}L(E,s)=4
    &\ \Longleftrightarrow\ \lim_X \mathcal A_2(X)=0,\\
 C_4=96\Omega R
    &\ \Longleftrightarrow\ \lim_X\big(\mathcal A_4(X)-96\Omega R\big)=0 .
 \end{aligned}
$$
On the F38 precision input, the second equality is the only possible leading-term equality at order four if the base group is trivial. For a finite nontrivial group one would need its order as an additional factor, incompatible with the inherited interval around one. Thus the absolute equality with factor one and the base support exclusion must still be proved independently. The auxiliary tests in (1) say nothing by themselves about the order of the group of the original curve.

The two-copy construction removes a specific limitation of the cyclic products in F41. Positive order data for different quadratic twists retain the signed local traces through character correlation. It would be circular to substitute the claimed marked leading coefficient for the limit of that correlation or use the conjectured marked order to normalize the auxiliary weights. All applications of a leading-coefficient theorem in (4) concern rank-zero CM twists with nonzero central value. The cut in (5) for the remaining twists uses the independently proved rank-zero converse alone. Neither a general rank theorem nor a full BSD assertion in positive rank is used here.

## 7. Formal and computational scope

Scalar bounds, the normalized local identities in §§4–5, the quartic reduction and the ratio cancellation are suitable for direct formal checks. The companion arithmetic control compares the local tensor formulas with exact character distributions and the Euler recursion at split and inert primes. It does not compute auxiliary Selmer groups. The analytic first moment, large sieve, CM and duality inputs remain mathematical arguments outside these scalar checks. The lcm construction places no practical complexity bound on high-degree descent.

## 8. Relation to earlier rounds

F33, records/general.md, already used nonnegative auxiliary Selmer weights and the quadratic-twist first moment. Its formula (2) recovers derivatives of the product of the base L-function with a germ J satisfying $J(0)=1$. In particular the higher derivatives there need control of lower ones. The distinction here is recovery of the actual completed derivatives without a germ or any lower-vanishing assumption. The finite level requirement in F33 used primes up to $X^2$ and powers up to $X^3$ in its family. Equations (5)–(7) allow the much shorter cutoff in this family. F38's variable local factors already contain the even and odd parts used here. The two independent copies in (9) and the CM remainder calculation recover the full good-prime Euler recurrence from these factors, with a summable error against the Mellin weights. No novelty claim about the underlying first moment is intended.
