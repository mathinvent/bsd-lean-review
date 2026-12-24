# F49. Recovering low coefficients from arbitrarily high moments

## 1. Result and scope

Write $A=\sqrt{N_E}/(2\pi)$, $F(z)=A^z\Gamma(1+z)L(E,1+z)=\sum c_dz^d$. Use the F42 Fricke and Euler inputs. For $x=e^t/A$ define
$$
 h(t)=x\sum_{j\ge1}a_j e^{-jx},\qquad h_N(t)=x\sum_{1\le j\le N}a_j e^{-jx}.
$$
Thus $h(-t)=\epsilon h(t)$, and $F(z)=\int_{\mathbf R}e^{zt}h(t)dt$. Work only in degrees $d\ge0$ with $(-1)^d=\epsilon$. Opposite-parity coefficients vanish. In particular $2\int_0^\infty h(t)t^d/d!\,dt=c_d$.

**Theorem.** Let $n\ge256$ and $m\ge1$ be integers. Set
$$
 N=6\lceil A\rceil n,\quad k=\lceil\log_2(mn)\rceil,\quad
 L=48mnk+(m\bmod 2).
$$
For every $d<2m$ of the specified parity the rational polynomial $P_{d,m,L}$ below is nonnegative on $[0,\infty)$, has no terms of degree below $2m$, and has degree at most $2L+d$. If $A\le7000$ then
$$
 I_d=2\int_0^\infty h_N(t)P_{d,m,L}(nt)dt,
 \qquad |I_d-n^dc_d|<4^{-n}\max(1,n^{d-4})/32.                  \tag{1}
$$
For any fixed curve the same result holds for all sufficiently large n depending only on A. The estimate is uniform in m and d. This permits discarding, for example, all moments of degrees below $2n$ while recovering the first n coefficients with exponentially small absolute errors after dividing by $n^d$. The Euler coefficient budget is linear in n. It does not measure bit complexity or cancellation when expanded in monomials.

There is also a **strict sign** for the polynomial approximation error against the signed full h in Section 3. The sign also persists when both sides use the same Euler truncation, by the proof in referee/analytic-review.md. Removing harmonics or changing one weight still requires an error estimate. Section 5 gives an independent algebraic separation result for the marked curve. Neither result assumes a general rank theorem or proves the required arithmetic equalities. No priority claim is made.

## 2. A positive inverse built from circle chords

Let
$$
 D(u)=\frac{(2-2\cos u)^m}{\binom{2m}{m}}
 =1+\sum_{l=1}^m a_l^*\cos(lu),\qquad
 a_l^*=2(-1)^l\binom{2m}{m-l}/\binom{2m}{m}.
$$
The numerator is the $2m$-th power of a chord length. Write $J_j$ for j successive integrations of D from zero, $J_0=D$, and
$$
 E(y)=\prod_{l=1}^m(1+y/l^2)=\sum_i e_i y^i,\qquad
 K_d(u)=\sum_{0\le i\le d/2} e_i J_{d-2i}(u).
$$
Every summand is nonnegative for $u\ge0$. Write $\mathcal L$ for the ordinary Laplace transform. For $s>0$,
$$
 s\mathcal L D(s)=1+\sum_{l=1}^m\frac{a_l^*s^2}{s^2+l^2}=\frac1{E(s^2)}.
$$
Indeed the middle expression is $O_m(s^{-2m})$ at infinity since $D(u)\le u^{2m}$, and equals one at zero by continuation. Its numerator over $E(s^2)$ must therefore be one. Consequently
$$
 \mathcal L K_d(s)=s^{-d-1}\frac{\sum_{i\le d/2}e_i s^{2i}}{E(s^2)}.
$$
The sole principal part at zero is $s^{-d-1}$. Repeated integration of cosines yields a polynomial plus harmonics, so the polynomial is exactly $u^d/d!$. The remaining terms are cosines for even d and sines for odd d. Each harmonic has amplitude at most $2\sum e_i\le2\exp(\sum_{l\ge1}l^{-2})<16$, by the factors $l^{-1}$ at each integration and $\sum l^{-2}<2$. No amplification growing with m or d is needed for any individual harmonic.

In $|\Im t|\le3/2$ one has $|h(t)|\le 2A\cos(3/2)^{-2}e^{-|\Re t|}$ by $|a_j|\le2j$, $\sum j e^{-jw}\le w^{-2}$ for real $w>0$, and Fricke symmetry extended holomorphically. Shifting the full Fourier integral gives
$$
 |F(iln)|\le4A\cos(3/2)^{-2} e^{-3ln/2}.
$$
Here $ln$ means $l\cdot n$. Twice the half-line cosine or sine integral is $F(iln)$ or $F(iln)/i$, respectively. Hence
$$
 \left|2\int_0^\infty h(t)K_d(nt)dt-n^d c_d\right|
 \le128 A\cos(3/2)^{-2}e^{-3n/2}.                                \tag{2}
$$
On the positive half-line $|h-h_N|\le8A e^{-N/(2A)}e^{-t}$ by splitting the exponent in half. Crucially,
$$
 \int_0^\infty e^{-t}K_d(nt)dt
 =n^d\frac{\sum_{i\le d/2}e_i n^{-2i}}{E(n^{-2})}\le n^d.
$$
Positivity thus bounds the cost of replacing h by $h_N$ in (2) by $16 A n^d e^{-3n}$ uniformly even as m grows.

## 3. Positive polynomials and strict signed brackets

Replace D by its Taylor polynomial through degree $2L$ and form $P_{d,m,L}$ by exactly the same integrations and linear combination as for $K_d$. Its order at zero is at least $2m$ because D has that order. For integer $L\ge1$ set
$$
 R_L(u)=(-1)^{L+1}\left(\cos u-\sum_{j=0}^L\frac{(-1)^j u^{2j}}{(2j)!}\right)
 =\int_0^u\frac{(u-v)^{2L-1}}{(2L-1)!}(1-\cos v)dv .
$$
For $0\le b\le2L-1$ its b-th derivative is positive for $u>0$. Comparing the integrals over $[0,lu]$ and $[0,mu]$ gives
$$
 l^b R_L^{(b)}(lu)\le(l/m)^{2L-1} m^b R_L^{(b)}(mu)\qquad(1\le l<m).
$$
Indeed $lu-v\le(l/m)(mu-v)$ throughout the shorter interval. The sum of the competing terms relative to the last harmonic is bounded by
$$
 \sum_{l<m,\ l\ge1}\binom{2m}{m-l}(l/m)^{2L-1}
 \le \exp(2m e^{-(2L-1)/m})-1 <1
$$
whenever $2L-1\ge m\log(4m)$, as holds for our L. Thus the Taylor polynomial of D minus D and all its derivatives through order $2L-1$ have strict sign $(-1)^{L+m}$ on the positive ray. This property passes through every integration and the positive sum. In particular the chosen $P_{d,m,L}$ majorizes $K_d$ pointwise. At $L+1$ the sign reverses.

The same strict errors persist **after integration against the full h** for all sufficiently large L. Indeed $h(t)>0$ for $t\ge T$ with T large by the first Euler term. For a sufficiently large fixed integer q,
$$
 B_q(v)=2\int_v^\infty\frac{(t-v)^{q-1}}{(q-1)!}h(t)dt>0\quad(v\ge0).
$$
For $v<T$, compare the negative part through T to the positive mass on $[T+1,T+2]$. The ratio before the common factorial is at most a fixed constant times $(T/(T+1))^{q-1}$. For $v\ge T$ the assertion is immediate. On the marked F43 inputs one may already take $q=4$ by the positive density in F43 Section 2, since one integration by parts gives that density. The difference $f(t)=P_{d,m,L}(nt)-K_d(nt)$ vanishes through degree $2L+1$. For $2L-1\ge q$, Taylor's integral identity at zero and absolute convergence give
$$
 2\int_0^\infty h(t)f(t)dt=\int_0^\infty B_q(v) f^{(q)}(v)dv .
$$
This proves the strict sign even for signed h. The argument applies at consecutive truncations, which therefore bracket the same integral of $K_d$. It uses no value of a low central derivative.

## 4. Error proof for the finite polynomials

Write $R=8k$, $D_0=2L+2$. Taylor's real remainder, $|a_l^*|\le2$, and the integrations give, for $u\ge0$,
$$
 |P_{d,m,L}(u)-K_d(u)|\le16m e^u\frac{(mu)^{D_0}}{D_0!}.
$$
For a primitive of order j use the maximum of the base error up to u times $u^j/j!\le e^u$. On $0\le t\le R$, $u=nt$ gives $emnR/D_0\le e/12<1/4$. The cost against twice $|h_N|$ is at most $64 A m e^{nR}4^{-D_0}\le64 A m4^{-2mn}$.

For $t\ge R$, the polynomial error is bounded by $16m e^{(m+1)nt}$. At $t=R$,
$$
 x_R=e^R/A\ge(mn)^{11}/A\ge4mnR
$$
for $A\le7000$, $mn\ge256$, since $e^8>2^{11}$ and $R\le mn$. This persists as $x/t$ increases. Thus $e^{(m+1)nt}\le e^{x/2}$ and $|h_N|\le4xe^{-x}$. The tail cost is at most $256m e^{-x_R/2}\le256m4^{-2mn}$.

After division by $4^{-n}\max(1,n^{d-4})$ the four errors are bounded respectively by
$$
 128 A(100/7)^2(9/10)^n,\quad
 16 A n^4 4^{-n},\quad 64 A n^4 4^{-n},\quad 256 n^4 4^{-n}.
$$
Use $\cos(3/2)>7/100$, $e^{3/2}>40/9$, $e^3>16$ and $m4^{-2(m-1)n}\le1$. Each bound is below $1/128$ at $n=256$, $A\le7000$, and decreases afterwards. For fixed larger A the same comparisons, including the one at R, eventually hold. This proves (1). The finite integrals are computable by convergent compact quadrature with a polynomial times double exponential tail. They need not be rational. The polynomial coefficients are rational.

## 5. Exact arithmetic restrictions on the marked residuals

Use the inherited rank-four basis, $\Lambda=4\Omega R_E>246$ where $R_E$ is the regulator, even sign, $c_0=0$, and the F46 **derivative** bounds $|2c_2|,|24(c_4-\Lambda)|<10^{-1880}$. Define
$$
 u=c_2/\Lambda,\qquad v=(c_4-\Lambda)/\Lambda,\qquad
 r=\max(|u|,|v|)<10^{-1880}/492 .
$$

**Two relations of unrestricted degree.** Suppose two nonzero integer polynomials $f,g$ vanish at $(u,v)$ and the product of their maximum coefficient magnitudes satisfies $H_fH_g\le10^{1881}$. If their Jacobian at the origin is nonsingular, then $u=v=0$. Indeed the nonconstant terms of each are bounded by $3H r<1$ by summing the geometric series in two variables. Both constant terms thus vanish. The tails from degree two are bounded by $4H r^2$. Cramer's rule with nonzero integral determinant gives $r\le8H_fH_g r^2$, impossible at this radius unless $r=0$.

More generally suppose $f,g$ have zero constant terms and initial homogeneous forms $U,V$ of positive degrees a and b, $s=a+b$. Let M have rows the coefficient vectors of the $b$ degree-$(s-1)$ monomial multiples of U and the $a$ such multiples of V, in the same monomial basis. If $\det M\ne0$ and
$$
 2(s+1)s! H_f^b H_g^a\le492\cdot10^{1880}|\det M|,
$$
again $u=v=0$. Otherwise evaluate at $w=(u,v)/r$. Summing the tails after division by $r^a,r^b$ gives $|U(w)|\le2(a+2)H_f r$ and $|V(w)|\le2(b+2)H_g r$. The entries of the vector of degree-$(s-1)$ monomials at w have maximum magnitude one. Multiplication by M bounds each output by $2(s+1)r$ times its row height bound. Cramer's rule, expanding the replacement determinant into $s!$ terms, gives $1\le2(s+1)s! H_f^b H_g^a r/|\det M|$, a contradiction. In particular two independent quadratic initial forms with nonzero determinant suffice at individual heights up to $10^{470}$, regardless of the highest degrees.

A separate scalar restriction uses $\eta=u^2+v^2<145\cdot10^{-3760}/(576\cdot246^2)<10^{-3765}$. If $\eta$ is nonzero algebraic, its multiplicative Mahler measure exceeds $10^{3765}$. Indeed the nonzero constant term of the primitive minimal polynomial has absolute value at least one and is at most $|\eta|$ times the measure, by multiplying the other roots and the leading coefficient. In particular a nonzero rational value must have denominator exceeding $10^{3765}$. No algebraicity or height bound for the actual residuals follows from the analytic approximation.

## 6. Finite comparison and its limits

For each $n\ge256$ choose any $m\ge3$ in (1). Take $S_n=\#\mathrm{Sha}[n!]$, or the product of first-layer orders through n, on the F48 descent inputs. Approximate $I_2$ and $I_4-n^4\Lambda S_n$ by rationals $X_n,Y_n$ to within $4^{-n}/32$ each, including the multiplication by the known finite integer. By (1) the errors against $n^2 c_2$ and $n^4(c_4-\Lambda S_n)$ are below $4^{-n}/16$. Test
$$
 |X_n|,|Y_n|<4^{-n}.
$$
A pass forces $S_n=1$ by the F46 bounds and $\Lambda>246$. Then all earlier orders are one. At an earlier index the true residuals after multiplication by $4^n n^d$ shrink by a factor at least four per step backwards. Since $(17/16)/4+1/16<1$, the test passes at every earlier index from 256, independently of the allowed choices of m and rounding. The F46 bounds guarantee a pass whenever $S_n=1$ through $n=3101$, since $16\cdot4^n n^d<15 d!10^{1880}$ for $d=2,4$ there. These finite applications use the inherited enclosures, without numerical evaluation of all polynomials.

Passing for unbounded n would force the two exact identities and triviality of the whole torsion group by prime support. Conversely full BSD on these inputs forces $S_n=1$ for every n and both identities, giving all passes. There is no proof here of unbounded success, of the polynomial relations, or of the required Mahler bound. The positive polynomials do not give positivity of their integrals against signed h. The companion exact checks cover the finite algebra and numerical margins only. The first draft of the check misnormalized a Taylor coefficient, corrected to $(-1)^m(m!)^2$ in the unscaled power sum.
