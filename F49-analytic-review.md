# F49 analytic referee report

**Verdict.** The stated uniform bound (1), the polynomial construction, the conditional separation criteria and the finite comparison follow on the declared inputs. There is one substantive scope correction in §1. Replacing the weight by the same Euler truncation on **both** sides of the signed bracket preserves its sign throughout the stated range. The proof below gives an explicit bound and requires no low central derivative. A comparison with a different weight on the other side, or with the central coefficient itself, still needs an additional estimate.

I checked the argument in the F49 analytic record, using the conventions and input statements in F46 general46 and precision46 and F48 analytic48 and witness48. The Fricke identity, Euler input, F46 numerical enclosures and sign certificates, rank, period conventions and descent results are inherited hypotheses. I did not rerun those certificates or inspect F43. The independent proof of the marked $q=4$ assertion below uses the F46 sign pattern and enclosures. No assertion here proves a missing BSD equality.

## 1. Normalization and harmonic error

The change $dt=dx/x$ gives the stated Mellin normalization in the region of absolute convergence. Fricke symmetry and decay at both ends then give the continuation and justify differentiation. For the prescribed parity the factor on the half-line is $2/d!$.

Writing $p=\lfloor d/2\rfloor$, the numerator of $s\mathcal LD(s)$ over $E(s^2)$ is a polynomial bounded at infinity, since $0\le D(u)\le u^{2m}$ gives $s\mathcal LD(s)\le(2m)!s^{-2m}$. Its value at zero is one by rational continuation. Hence
$$
\mathcal LK_d(s)=s^{-d-1}\big(1+O(s^{2p+2})\big).
$$
The remainder has exponent $2p+1-d\in\{0,1\}$, so it has no pole even at odd $d$. The transforms of the nonconstant harmonics are regular at zero, which fixes the polynomial part uniquely. Repeated integration divides the amplitude at frequency $\ell$ by $\ell$ each time. Its final magnitude is bounded by $2E(1)<2e^2<16$.

The strip estimate follows from $\sum j e^{-jw}=(2\sinh(w/2))^{-2}\le w^{-2}$ for real $w>0$, applied to $\Re x$, and reflection for $\Re t<0$. The series is holomorphic in the open strip $|\Im t|<\pi/2$ by local uniform convergence. The vertical sides in the upward shift vanish by the given decay. For odd parity the factor $1/i$ in the half-line sine integral is correct. The sum of the harmonic errors is at most
$$
64A\cos(3/2)^{-2}\frac{e^{-3n/2}}{1-e^{-3n/2}},
$$
which implies (2) independently of $m$. For the Euler tail use $e^{-jx}\le e^{-N/(2A)}e^{-jx/2}$ when $j>N$ and $t\ge0$. Positivity of $K_d$ permits exact use of $\mathcal LK_d(1/n)/n\le n^d$, giving $16An^d e^{-3n}$.

## 2. Dominant harmonic and signed brackets

For derivative order $b\le2L-1$ the integral kernel in $R_L^{(b)}$ has power $2L-1-b$. The bound on the shorter interval gives $(\ell/m)^{2L-1-b}$ and the chain rule contributes the remaining $(\ell/m)^b$. This includes power zero. With $j=m-\ell$ the competitor sum is bounded by
$$
\sum_{j=1}^{m-1}\frac{(2m)^j}{j!}e^{-j(2L-1)/m}
\le \exp(2m e^{-(2L-1)/m})-1\le e^{1/2}-1<1.
$$
The last harmonic has sign $(-1)^{L+m}$ in the Taylor polynomial minus the function. Every derivative of a zero-based primitive up to order $2L-1$ is a lower primitive or a derivative of the original error, preserving strict sign for $u>0$. The resulting majorant is rational, has degree at most $2L+d$, and starts at degree $2m$ for even $d$ and $2m+1$ for odd $d$. For clarity, the unscaled power sum $\sum_{\ell=1}^m a_\ell^*\ell^{2m}$ is $(-1)^m(m!)^2$, whereas the Taylor coefficient of $u^{2m}$ in $D$ is $1/\binom{2m}{m}$.

### Scope correction and stronger result

Let $w$ denote either $h$ or any $h_N$ with $N\ge1$. Both obey $|w(t)|\le2Ae^{-t}$ for $t\ge0$. For $x\ge3$ and $a_1=1$,
$$
\frac{|w(t)-xe^{-x}|}{xe^{-x}}
\le2\big((1-e^{-x})^{-2}-1\big)
\le 78/361<1/2.
$$
Thus $w(t)\ge xe^{-x}/2$ there. If $3A\le1$, this covers the entire positive ray. Otherwise put $T=\log(3A)$, so $0<T<10$ when $A\le7000$. Throughout $[T+1,T+2]$ we have $3<x=3e^{t-T}<27$ and $w(t)\ge(3/2)e^{-27}$. For $0\le v<T$ divide the absolute contribution from $[v,T]$ by the positive contribution from $[T+1,T+2]$ in the integral with weight $(t-v)^{q-1}$. This ratio is at most
$$
\frac{4A}{3}e^{27}
\left(\frac{T-v}{T+1-v}\right)^{q-1}
\le 28000\cdot3^{26}(10/11)^{511}<1/10000
\qquad(q=512).
$$
Here $e^3>20$, $e^{10}>21000$ and $e<3$ suffice. For $v\ge T$ positivity is direct. This proves $B_{512,w}(v)>0$ uniformly, with $w$ replacing $h$ in the definition of $B_q$. For larger fixed $A$ the same proof takes $q$ sufficiently large depending on $A$ alone.

The F49 choice satisfies $2L-1\ge512$. For $f(t)=P_{d,m,L}(nt)-K_d(nt)$ all derivatives through degree $2L+1$ vanish at zero. Taylor's integral identity and Fubini apply because $f^{(512)}$ grows at most polynomially for fixed parameters and $w$ has finite absolute moments of every order. Hence for either weight
$$
2\int_0^\infty w(t)P_{d,m,L+1}(nt)\,dt
<2\int_0^\infty w(t)K_d(nt)\,dt
<2\int_0^\infty w(t)P_{d,m,L}(nt)\,dt .
$$
The strict inequalities hold for every $N\ge1$ in the truncated case, including the prescribed $N$. Replace the §1 sentence about loss of sign by the following.

> The signed brackets persist for the full weight and for any common Euler truncation on all three integrals. They do not by themselves bound the sign of the error relative to $n^dc_d$ or to an integral with a different weight.

### Independent marked check at order four

Use F46 general46 §2 with sign changes $2<a<3$, $7<b<8$ and signs $+,-,+$. For $v\ge b$ positivity is immediate. Otherwise let $g(y)=(\sqrt y-v)_+^3$ and let $\ell(y)$ interpolate $g$ at $a^2,b^2$. The function is convex since $g''(y)=3(y-v^2)/(4y^{3/2})$ above $v^2$ and $g$ is zero below it. Thus $(g(t^2)-\ell(t^2))h(t)\ge0$. The slope of $\ell$ lies in $[0,g'(b^2)]\subset[0,12]$. By $c_0=0$ and $\int_0^\infty t^2h(t)\,dt=c_2$, the affine contribution is at least $-12|c_2|$.

For $11\le t\le12$, the tangent at $b^2$ majorizes the secant extrapolation. The excess over the tangent is bounded below by integrating $(t^2-y)g''(y)$ over $81\le y\le100$. This gives at least $19\cdot21\cdot3\cdot17/4000>5$. Since $6800<A<7000$ we have $3<x<80$ on this interval and $h(t)\ge(3/2)e^{-80}$. Consequently
$$
3B_{4,h}(v)=\int_0^\infty h(t)g(t^2)\,dt
> (15/2)e^{-80}-12|c_2|>0.
$$
This verifies the smaller order using the extra marked inputs. The uniform order 512 proof above is independent of those inputs.

## 3. Finite polynomial error

Taylor expansion of cosine through degree $2L+1$ has the same polynomial as through $2L$. The real remainder has denominator $D_0!=(2L+2)!$. Each primitive contributes at most $u^j/j!$ times the supremum of the base error. The sum of the weights is at most $E(1)<8$, giving the claimed $16me^u(mu)^{D_0}/D_0!$ bound. On $[0,R]$, $D_0\ge12mnR$ and $e<3$ give the $4^{-D_0}$ factor by the factorial lower bound. Also $e^{nR}\le4^{nR}$ and $D_0-nR\ge2mn$. Finally $2\int_0^R|h_N|\le4A$.

For $z=mn\ge256$ one has $R\le 8(\log_2 z+1)\le z$ and $e^R\ge z^{11}$. The needed tail inequality follows from $z^9\ge4A$. Since $x/t$ is increasing for $t>1$, $x\ge4mnt$ on the tail and $(m+1)nt\le x/2$. Using $dt=dx/x$, the integral bound is
$$
128m\int_{x_R}^\infty e^{-x/2}\,dx=256m e^{-x_R/2}\le256m4^{-2mn}.
$$
For the normalization use $n^d/\max(1,n^{d-4})\le n^4$ and $m\le4^{2(m-1)n}$. The four normalized upper bounds at $A=7000$, $n=256$ are all less than $1/2000$ by exact rational comparison. Each decreases with $n$, since $(1+1/n)^4/4<1$ on this range. This proves (1), with slack. The proof also gives the fixed-$A$ assertion uniformly over $m,d$. The count of Euler coefficients alone gives no bound on total arithmetic cost or working precision.

## 4. Arithmetic and finite comparisons

F46 precision46 uses $C_j=j!c_j$, $D=24\Lambda>5905$. These imply the stated radius and the bound on $\eta$. For $r\le1/10$,
$$
\sum_{j\ge1}(j+1)r^j\le3r,\qquad
\sum_{j\ge2}(j+1)r^j\le4r^2,\qquad
\sum_{j\ge1}(a+j+1)r^j\le2(a+2)r.
$$
The Jacobian argument has $3Hr<30/492$ for each height and $8H_fH_g r<80/492$. For the homogeneous criterion, retain explicitly the assumption $f(u,v)=g(u,v)=0$ with integer coefficients. The evaluation vector has sup norm one. In every summand of the replacement determinant exactly one factor gains the multiplier $2(s+1)r$, while the product of row heights is bounded by $H_f^b H_g^a$. For quadratics the numerical multiplier is $240<492$. Nonzero determinant is essential. Linear independence alone would admit $U=X^2$, $V=XY$.

The scalar inequality uses $145\cdot10^5<576\cdot246^2$ and the nonzero integer constant of the primitive minimal polynomial. It is conditional on algebraicity when applied to nonzero $\eta$. No algebraicity, height bound or pair of annihilating relations is supplied.

For $S_n\ge2$ the true fourth residual has magnitude at least $n^4(\Lambda-10^{-1880}/24)$, inconsistent with a pass. Either definition of $S_n=1$ means $\mathrm{Sha}[p]=0$ for every prime $p\le n$. For $S_n=1$ the scaled error tolerance is $1/16$ and the true scaled residual at the preceding index is smaller by the factor $((n-1)/n)^d/4$. Thus $17/64+1/16=21/64<1$ proves the asserted backward implication, even with independently chosen rounding.

The exact integer comparisons for $16\cdot4^n n^d/(15d!10^{1880})$ give the following decimal displays.

| $n$ | $d=2$ | $d=4$ |
|---:|---:|---:|
| 3101 | $4.98925118\cdot10^{-7}$ | 0.399813685 |
| 3102 | $1.99698781\cdot10^{-6}$ | 1.601318626 |

The ratios increase in $n$. Thus 3101 is the last index guaranteed by this particular sufficient comparison. Failure of the bound at 3102 leaves the test itself undecided. The inherited F48 conditional exclusion through 3823 supplies $S_n=1$ throughout the guaranteed interval if that input is taken. No new descent or direct numerical evaluation of $I_d$ is involved.

Unbounded passes imply trivial prime support and both exact coefficient identities by taking the limit of the two true residual bounds. Conversely full marked BSD gives $c_4=\Lambda\#\mathrm{Sha}$ and $c_2=0$. Integrality and the F46 enclosure then give $\#\mathrm{Sha}=1$. This is an equivalence on the stated inputs, with no proof of unbounded success.

**Verification scope.** The finite numerical margins, including the endpoint ratios, were independently checked with exact rational arithmetic in Python and Wolfram Language. Wolfram Language also checked the displayed second derivative and the extra sign-bound inequalities. The analytic arguments above are paper proofs.
