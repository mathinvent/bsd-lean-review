# F41. Review of the drift envelope and the all-rank limit

## 1. Verdict

I find no substantive gap in general41 on the stated inputs. The marked argument needs the inherited quantitative transfer, jump bounds, analytic alternatives and the numerical window where invoked. The all-rank construction uses a different statistic. It needs the standard curve inputs listed in its §5, including modularity and the bounded height difference. Neither proof produces the absolute lower bound $\limsup J>0.30$.

A refinement below preserves the real Euler-logarithm recurrence and the threshold $(9/10)^n$ with only $O(n^9)$ Euler data. For each fixed rational elliptic curve the rest of this version, apart from one capped Selmer-order query at level at most n, can be implemented with a number of bit operations polynomial in n. This is asymptotic in n with E fixed, with no time claim for the Selmer query. If a slower geometric threshold is acceptable the Euler cutoff can be $O_\epsilon(n^{2+\epsilon})$ for any $\epsilon>0$.

## 2. Checks on the drift branch

The logarithmic derivative of $K_j=e^{u/2}\mu_j$ in general41 is correct. The denominator is $8(u/8+\ell)$ in each term. Stirling with $u=vj$ gives one power $j^{-1/2}$ and the displayed $\phi(v)$ uniformly on compact subintervals of $v>0$. At $a=4/63$ the contribution from $-(a/8)\log(a/8)-(\log64-4)a/8$ alone exceeds $4/126>1/63$, sufficient for the sign. The numerical values are $\phi(216)\simeq0.00854$ and $\phi(217)\simeq-0.00679$. The larger root has negative derivative by strict concavity. The decreasing logarithmic derivative of $K_j$ is then bounded above by a negative constant to the right of $v_+j$, uniformly for large j. On the lower interval the chord gives
\[
 j\phi(t/j)\ge\frac{\phi(a)}{v_+-a}(v_+j-t).
\]
Across the next unit interval the log derivative is bounded below by $-(\log64-4)/8$. These facts give (3) with a sufficiently large fixed H, including allowance for the Stirling factor. The untilted variance and exponential concentration follow from the single pole of $\kappa/(z-h)$ for both signs of small h.

The cutoffs are compatible. For $j\ge\sqrt X$ the bulk begins above $\log X$, hence above $\log\lfloor10\log X\rfloor$. If $L_X>12\log X$ then $d_j\ge(12-o(1))\log X$ since both entries in the minimum exceed that bound on the bulk. In the opposite case and before the distant next jump, $D=L_X$ throughout $[\log X,t_X)$ because the cap there is at least $(1-o(1))\sqrt X$. Below this interval the untilted lower-tail estimate applies even after multiplication by $O_E(\sqrt X)$. The upper tail uses (3) on $D$. In the case $t_X<aj$, the next jump is at an integer $Y>10\log X$ by the floor convention, giving $2\log s_Y\ge2Y>20\log X$. Monotonicity and the cap therefore suffice. At $t_X=aj$ use the second inequality of (3), and the transition near $v_+j=t_X$ costs $O(\log X)$ indices, including either endpoint. The single points of discontinuity in u have zero integration mass. Empty next-jump sets use only the constant plateau case.

The error on the unaffected range is $O_E(1/j)$ by the Lipschitz property of $e^{-|x|}$. The omitted primes cost $\pi(\sqrt X)/\pi(X)=O(X^{-1/2})$. The ratio for the transition costs $O(\log^2 X/X)$, also sufficient. To pass to the integral with the discontinuity at $U_X/X$, one may use uniform convergence of the empirical prime distribution functions and the uniform total variation bound at most three for the truncated functions. The uniform distribution-function error applies also to left limits. Hence either convention for the single endpoint gives the same limiting result. No effective error for the second equality in (2) is used.

For (4), $I(c)$ reaches its maximum at $c^3=5/2$ with value $(2/5)^{4/3}$, and $Q(c)$ reaches its minimum $\log2$ at 2. The subsequences $X=cA_i^+$ for $c<\rho$ obey $Y_i\le\lfloor10\log X\rfloor<Y_{i+1}$ and $t_X-v_+X\gg_c X$. Even for $j<\sqrt X$ the tail at $t_X$ then costs exponentially little for large j by the derivative bound, and for any fixed small j by a polynomial times a decreasing exponential in u. Thus the integral argument for M has no omitted early-prime spike. Conversely bounded M implies J bounded below by convexity, and (2) gives $U_X\asymp X\asymp A_X$. If $U_X/X$ stays away from one on this sequence, a final fixed fraction of the primes lies beyond the transition. There $|e_j|\gg\log X$ by the two post-jump cases above, contradicting bounded M. This yields the asserted lower bound via compactness of $X/A_X$ and truncation away from 0 and 1. The endpoints $\rho=0$ and $\rho=\infty$ use Jensen and the fixed finite optimizers, respectively.

The elimination of fast levels in (5) also survives simultaneous entries. Before the entry of $p_{h+1}$ the order is at most $S_h$, whether or not $p_h$ has entered. This gives one inequality since $\log Y(p)=\log\log p+O(1)$. On the reverse subsequences the old-primary saturation argument uses $X_{Y-1}^3/p\ge X_{Y-1}$ at the **previous** cutoff. If an included primary is unsaturated its elements include a cyclic subgroup at that cutoff, contradicting $\log Y\gg\sqrt{s_i^+}$. An infinite fixed primary gives unbounded exponents by finiteness at each fixed level and therefore eventual jumps between Y and $2Y$. The abstract square-order examples satisfy the jump restriction and do not supply elliptic-curve counterexamples. The separate finite-prefix obstruction uses truncated observations, as required.

For the marked curve, combining (4) with the escape alternatives gives the useful identity
\[
 \liminf J(X)=\lim_{n\to\infty}
        \frac{\min(1,Z_n^2)}{\max(1,Z_n^2)}
\]
with $Z_n$ of general41 §5 or its accelerated version below. Off finite order four both sides vanish, and on that branch $Z_n\to W/s$. This identity alone gives no positive numerical bound because the future support remains unknown.

## 3. Verification of the all-rank construction

The original full Euler integral transforms to $\log L(E,2-w)/(1-w)$ near zero, since $\Re(1-w)>1/2$ there. The missing zeroth integral contributes a constant to A in (8). As $T_0^0=0$, the first differences for $j\ge1$ give exactly the series $(1-w)\sum T_j^0w^j$ with zero constant. The integral omitted beyond $6j$ costs $O((6/e^2)^j)$ by the stated logarithmic derivative argument. The analytic error factor in (8) equals one at $w=1$ after the multiplication by $1-w$. Thus noncentral zeros require no continued branch of a logarithm. The sign $(-1)^k$ in the translation is correct because the centered variable is $1-w$. The search needs the errors only through the fixed actual order, so a potentially unstable tail of higher-index tests cannot change eventual selection. Input perturbations of size $2^{-j}$ have the indicated analytic radius.

The ratio $Q(n^4)/Q(n)$ tends to $2^r$ from the positive definite lattice volume, also at rank zero. A bounded height error affects the squared radius by $O_E(1)$, and finite torsion multiplies the main term by t when all points with both signs and the origin are counted. The Gram estimate uses the **full abscissa** canonical height, with half the difference on sums for polarization. Its uniform $O_E(4^{-n})$ entry error follows by applying the bounded height difference after doubling. Multilinearity then gives $O_E((1+\log n)^{r-1}4^{-n})$ on each determinant for positive r. Zero determinants fall below the threshold and positive ones are R times integer squares. Since a fixed basis eventually appears, the recovered regulator and the finite-level Kummer ratios are as stated. The largest factorial at most n is nested for divisibility and cofinal. These facts prove (9) including the infinite case, since the eventual normalized Selmer denominator is at least one and tends to infinity for an infinite group.

## 4. Polynomial cutoff for the real Euler recurrence

Keep the same $S(u)$, but at each stage n form a new row. Set
\[
 L_n=\lceil\log_2(n+1)\rceil,\qquad
 \beta=\max(100,n/(3L_n)),\qquad
 T_{n,j}=\int_0^{2j/\beta}S(u)\beta e^{-\beta u}
                  \frac{(\beta u)^j}{j!}\,du,\quad j\ge0 .
\]
The zeroth term is zero. Use the same recursion along this row with $g_{n,0}=1$, $h_{n,j}=T_{n,j}-T_{n,j-1}$. Replace the translated coefficient by
\[
       D^*_{n,k}=\beta^{-k}(-1)^k
                    \sum_{j=k}^n\binom jk g_{n,j}.
\]
Use precisely the same threshold $(9/10)^n$. The conclusions (7) and (9) of general41 hold with these replacements, including if each $T_{n,j}$ for $j\ge1$ is perturbed by at most $2^{-j}$. The last Euler index needed is at most
\[
 e^{2n/\beta}\le e^{6L_n}<404^{L_n}=O(n^9).
\]
This uses $\log_2 404<9$.

To prove the claim, extend the row in j at the same $\beta$, with zero numerical errors beyond n. Its full untruncated integral gives the germ
\[
        \log L(E,1+\beta(1-w))/(1-w).
\]
Substituting $v=\beta u$, the tail beyond $2j$ is bounded by a fixed multiple of the integral of $e^{-av}v^j/j!$ there, with $a=1-1/(2\beta)$. The logarithmic derivative is at most $-a+1/2\le-0.495$ for $j\ge1$. By $j!\ge(j/e)^j$ the tail is $O((2e^{-1+1/\beta})^j)$. The error at zero is bounded as well by the same integral from zero. Consequently on $|w|\le 13/10$ the series $A_n$ of row errors is uniformly bounded since $(13/10)2e^{-0.99}<1$. The first-difference identity gives
\[
 \sum_{j\ge0}g_{n,j} w^j=
       L(E,1+\beta(1-w))\exp((1-w)A_n(w)).
\]
This equality begins as a germ and the right side supplies its continuation. The exponential factor has value one at 1.

It is important here that the L-function varies with n on the Cauchy circle. Put $z=\beta(1-w)$ and $x=\Re z$. For $|z|\le3\beta$ the completed function satisfies
\[
 |A_E^z\Gamma(1+z)L(E,1+z)|
     \le\exp(|x|\log\beta+O_E(\beta)),\qquad A_E=\sqrt N/(2\pi).
\]
Indeed the split Mellin integral is bounded by a constant times $\int_1^\infty v^{|x|}e^{-v/A_E}dv$ from the two terms related by the Fricke sign. Maximizing $v^{|x|}e^{-v/(2A_E)}$ gives the stated bound. Also
\[
 |\Gamma(1+z)^{-1}|\le \exp(-x\log\beta+O(\beta)).
\]
For the latter use the Weierstrass product $e^{\gamma z}\prod_{j\ge1}(1+z/j)e^{-z/j}$. Up to $6\beta$, the sum of $\log(1+3\beta/j)$ is $O(\beta)$ by integration or the binomial bound. The linear exponent sums to $-x\log\beta+O(\beta)$ and the remaining quadratic tail is $O(\beta)$. The bound holds also at reciprocal gamma zeros. On the circle in question $x\ge-0.3\beta$, so Cauchy's estimate gives
\[
 |g_{n,j}|\le(10/13)^j\exp(0.6\beta\log\beta+O_E(\beta)).
\]
For fixed k the translated tail after index n is therefore at most
\[
 O_{E,k}\big((n+1)^k\big)
       \exp\left(n\left[-\log(13/10)+\tfrac15\log2+o_E(1)\right]\right)
 =o_{E,k}((9/10)^n),
\]
since $2^{1/5}/1.3<0.884$. The factor $\beta^{-k}$ does not enlarge this bound. In powers of $1-w$ the first nonzero coefficient is multiplied by exactly $\beta^{r_0}$ and division removes that factor. The original selection and regulator proof now applies without change.

More generally, for any prescribed $\epsilon>0$ choose a fixed rational $\lambda>0$ with $c=\lambda\log2<1/2$ sufficiently close to $1/2$, and a rational $a>1$ close enough to one that $a/c<2+\epsilon$. Use $\beta=\max(B,\lambda n/L_n)$ and truncate at $aj/\beta$. Choose a fixed Cauchy radius $1<R_*<2$ close enough to one that
\[
       R_*a e^{1-a}<1,\qquad \log R_*>2c(R_*-1).
\]
Both strict inequalities hold for such a choice because $a>1$ and $2c<1$. Take B large enough for the integral tail ratio and derivative bound above, now with $a e^{1-a+a/(2B)}$ and $-1+1/(2B)+1/a$. Then the cutoff is $O(n^{2+\epsilon})$ and any threshold $\theta^n$ with
$\max(1/2,e^{2c(R_*-1)}/R_*)<\theta<1$ suffices. This assertion concerns this particular positive-kernel construction, with no optimality claim among all methods for evaluating the derivative.

## 5. Fixed-curve bit sizes outside one Selmer query

Here is one implementation argument for the $O(n^9)$ cutoff version. For a fixed curve E, regard its integral model, conductor, torsion list and finite Tamagawa product as fixed data as in general41. All costs below are polynomial in n, with constants and degrees allowed to depend on E. There is no cost bound here for computing a Selmer group.

**Analytic data.** Enumerating the primes and prime powers through $404^{L_n}$ and counting points by exhaustive reduction at the good primes cost polynomially many bit operations. The power traces of Euler roots are computed by the quadratic recurrence from those point counts, with the bad factors treated separately. The contribution to $T_{n,j}$ from a term of $S$ starting at $u=\log m$ is its rational coefficient times
\[
 E_j(\min(\beta\log m,2j))-E_j(2j),\qquad
 E_j(v)=e^{-v}\sum_{i=0}^j v^i/i! .
\]
This also handles cutoffs without a decision about equality of a transcendental endpoint and an integer. The derivative has magnitude at most one on the positive axis. Logs of positive rational inputs are computed by reduction to $[1,2]$ and the atanh series with argument at most $1/3$. Rounding these logs to $n^2$ bits after the binary point, clipping as above and evaluating the exponential by its rational Taylor polynomial through $n^3$ on $[0,2n]$ suffice eventually. Indeed the Taylor remainder is at most $(2n)^{n^3+1}/(n^3+1)!$ and the finite exponential sum costs at most $e^{2n}$ as error multiplier. These errors over polynomially many indices are $o(2^{-2n})$. An initial finite range can be treated by increasing precision until the error bound is met. Rational intermediate bit lengths remain polynomial by using powers of the common argument denominator and a common factorial for each polynomial. Even multiplying denominators over the polynomially many terms preserves a polynomial bit bound.

Round the row to multiples of $2^{-2n}$ before the recurrence. Then $g_{n,j}$ has denominator dividing $j!2^{2nj}$ by induction. Its numerator length is polynomial by the Cauchy estimate above. The translated coefficients and threshold comparisons can thus use exact rational arithmetic.

**Heights.** Brute-force rational abscissas of height through $n^4$ use polynomially many pairs and an exact quadratic test for the ordinate. The number of tuples from the smaller search is polynomial since $r_n$ is eventually fixed. Construct two homogeneous integral quartics $F,G$ for the multiplication-by-two abscissa map with no common projective zero, including at infinity. Fix an integer $B_0\ge2$ divisible by all possible gcds of $F(a,b),G(a,b)$ at primitive pairs. Such a bound follows from the two dehomogenized Bézout identities after clearing denominators. In homogeneous form the gcd divides both a fixed integer times a power of a and a fixed integer times a power of b.

For a primitive initial pair $x_0$ put $x_{i+1}=(F,G)(x_i)/d_i$ with $d_i$ the positive gcd, and $w_i=x_i/\|x_i\|_\infty$. Then
\[
 4^{-n} h([2^n]P)=\log\|x_0\|_\infty+
 \sum_{i=0}^{n-1}4^{-i-1}
       \left(\log\|(F,G)(w_i)\|_\infty-\log d_i\right).
\]
One only needs $x_i$ modulo $B_0^{n-i}$ to obtain $d_i$ by taking the gcd with $B_0$, then $x_{i+1}$ modulo $B_0^{n-i-1}$ by exact division of representatives. Division is valid because $d_i\mid B_0$. Independently propagate real $w_i$ by dividing $(F,G)(w_i)$ by its maximum norm. On the compact annulus $1/2\le\|w\|_\infty\le2$ the norm of the quartic pair is bounded above and bounded away from zero. Both the normalized map and the logarithm of the norm are Lipschitz there by the polynomial bounds and the positive lower bound. Dyadic iteration with $n^2$ fractional bits therefore costs total error at most $O_E(C_E^n2^{-n^2})=o_E(4^{-n})$ for a fixed $C_E>1$, staying in the annulus for large n by induction. These operations avoid constructing the enormous exact doubled abscissas. Initial pairs for sums of two points have polynomial bit length by the rational group law. The origin is handled separately. Rational determinant approximations with the threshold of general41 give the same result.

**Period.** If a period oracle is not desired, on the fixed minimal model complete the square to integrate $dx/\sqrt{f(x)}$ on the intervals with $f>0$ for a monic cubic f with distinct roots. This includes both real branches and gives the full period. Divide any bounded interval at its midpoint and use a squared variable at each simple endpoint. On the final unbounded interval starting at a use $x=a+v^2$ and $x=a+v^{-2}$ for $0\le v\le1$ on the two pieces. After cancellation the integrals are fixed algebraic constants times integrals of $P(v)^{-1/2}$ on $[0,1]$ for fixed polynomials positive throughout that interval. Take a fixed rational $B>\max P$. Expanding in $1-P/B$ gives terms with geometric bound of ratio $1-\min P/B<1$. Integrating the polynomial terms through order $n^2$ gives error $o_E(2^{-n})$. The coefficients lie in a fixed number field and have polynomial bit lengths after multiplying out powers, binomial factors and integration denominators. Fixed real algebraic numbers can be approximated by bisection in polynomially many bit operations, using enough extra bits for these coefficient lengths. Choose a positive approximation even on the initial range.

**Query size.** It suffices to request
\[
 \min\big(\#\operatorname{Sel}_{m_n}(E/\mathbf Q),
                       \;2^n m_n^{r_n}\#E(\mathbf Q)[m_n]\big)
\]
once. The requested response has polynomial length. On the eventual correct rank the denominator becomes $\min(\#\Sha[m_n],2^n)$ after normalization. This changes the statistic by $O_E(2^{-n})$ since the translated first coefficient is bounded and the regulator and period estimates eventually stay away from zero. The output may itself be rounded to $2^{-n}$ absolute accuracy. Thus the accelerated sequence has all the limiting alternatives and asymptotic error of (9), with polynomial bit work outside this single arithmetic query for the fixed curve.

The procedure does not supply an oracle, an effective final support bound, a certified rank-stabilization index or a rounding argument for the true BSD scalar. In particular the exact group multiplier in the finite order-four case cannot be inferred from the apparent stability of any finite prefix.
