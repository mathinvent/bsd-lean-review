# Independent review of the count and an alternative to the critical-line hypothesis

## Assessment

The arithmetic identities, finite-level cutoff, descent intersection and concentration estimate in general37 hold on the stated inputs, with two qualifications to source scope below. I give proofs of the source-sensitive points and a different positive average. This average gives an exact test under a much smaller zero-free region. The test alone does not establish the required bound.

### Arithmetic checks

* [Burungale and Tian, Theorem 1.1](https://arxiv.org/pdf/2506.03465) permits 2 and every CM order over its CM field, including the descent to the rationals. [Burungale and Flach, Corollary 2 and Theorem 1.1](https://arxiv.org/pdf/2206.09874) directly require **maximal** CM. For the marked curve and its quadratic twists use the CM field itself as F. Its Galois action on all torsion is abelian since the Tate modules have rank one over the completed CM ring. Quadratic base change to that field squares the rational L-function by the CM self-twist, so nonvanishing suffices. For a nonmaximal order of conductor f one may first pass to the maximal order by the rational isogeny whose kernel is killed by the ideal \(f\mathcal O_K\) in the original order. Indeed on a complex lattice I with multiplier ring \(\mathcal O_f\) this kernel is \(\mathcal O_K I/I\). To see this, locally scale the proper lattice to \(\mathcal O_f\), using invertibility of proper ideals in a quadratic order. The condition \(f\mathcal O_K z\subset\mathcal O_f\) then means \(z\in\mathcal O_K\) by the definition of conductor. The ideal is conjugation-stable. Isogeny invariance in rank zero gives the result back on the original curve. For general E I retain the two low-rank implications as hypotheses. I do not assume a higher-rank formula or independently certify the October preprint.
* [Dokchitser and Dokchitser, Theorem 4.3](https://arxiv.org/pdf/math/0610290) gives precisely the source-to-target quotient with reduced primary groups and dual-to-forward Q ratio. There is a citation subtlety. The [proof of their Theorem 2.3](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n1-p11-p.pdf) states the full restriction-of-scalars BSD quotient identity under primary finiteness. For a potentially infinite base the geometric factors can be verified directly. At bad primes the target model splits. At good primes the restriction of the good model is a Néron model by adjunction, since a smooth test scheme stays smooth after base change. Its fibre is geometrically connected, including at ramified primes where reduction from the ring of dual numbers has vector kernel given by the tangent space. This proves the target component product \(C^2\). The Lie lattice is \(\mathcal O_K\) using the dual of a rational minimal differential. The determinant of an integral basis under the two embeddings in the real case is \(\sqrt{|d|}\) in absolute value. The determinant into real and imaginary coordinates in the imaginary case is \(\sqrt{|d|}/2\). This yields precisely the target period divided by \(\sqrt{|d|}\) with complex volume \(2\,dx\,dy\). The two period lattice shapes in general37 then give its factor \(1/\eta\). Shapiro identifies the actual obstruction groups by compatibility with local restriction of scalars.
* The ramified reduction argument gives equality of point groups as stated. In fact the difference \(\sigma P-P\) is rational torsion once the twist has rank zero and there is no new torsion, hence is killed by two. Every odd ramified good prime suffices to detect it. Inflation-restriction gives the same test for the kernel on the base obstruction group. The cokernel is killed by twice a finite exponent via the dual map. Thus the image of the base divisible subgroup equals the target divisible subgroup, by divisibility and injectivity. For the reduced two-parts the quotient in Theorem 4.3 becomes
\[
 \frac{\eta G_d}{t_2^2}
 \frac{\#\bar\Sha_0[2^\infty]\,\#\Sha_d[2^\infty]}
      {\#\bar\Sha_K[2^\infty]}=2^{r+e}.
\]
The odd factors split exactly, proving (3). The twist has rational torsion of order \(t_2\) since the anti-invariant torsion is precisely rational two-torsion. Every local two-division factor in \(G_d\) is a power of two. Kummer gives the claimed finite ratios because the surviving reduced dyadic orders are bounded by a fixed constant times \(X^{3/2}\), whereas the dyadic level exceeds \(X^3/2\). At vanishing central values, the corank jump gives a ratio at least a positive fixed constant times that level. Both inequalities are uniform. They require no vanishing of the reduced dyadic base.
* In the two-field argument, for each a the global transgression obstruction lies in rational dyadic torsion modulo doubling. The finite list of detecting primes indeed suffices for every a. Rational torsion stabilizes and for a half of a torsion point the order can increase by at most a factor of two. For any point without a rational half, detection on a cyclic subgroup follows from the order-two Sylow bound for subgroups of \(\mathrm{GL}_2(\mathbf F_2)\) after separating the kernel of the action. For points with a half necessarily outside M, every half has the same order when the point is nonzero of two-power order. The three quadratic fields are disjoint from each dyadic torsion field in the required sense, by good odd ramification. At a ramified good prime local unramified classes descend through the identical residue field. This kills the obstruction after applying all detecting primes. The correction character lifts from the second field since all torsion fixed by L is rational. The last verification uses equality of inertia at unramified places and splitting at the remaining prescribed places. There is no need for a local-global assumption on divisibility of arbitrary points by high powers of two.

### Analysis checks

In [Radziwiłł and Soundararajan, Proposition 2 and (35)–(36)](https://arxiv.org/pdf/1403.7067), the argument u is prime to the fixed modulus and \(v=1\). The norm of the indicator coefficients is one. The error after normalization by X is \(O(X^{-7/64}J^{3/4})=O(J^{-1/8})\), choosing their epsilon as \(1/64\). The two sign choices work since \(\chi_d(-N)=\delta\). The local even and odd sums at a selected prime are \(w_p(U_p+V_p)/2\) and \(w_p(U_p-V_p)/2\) before the extra indicator factor one half. Their sum after that factor is \(w_p U_p/2\). At fixed primes dividing \(2N\) the local character equals one. The normalized integral factor is \(2(14/3)/3=28/9\). The full abscissa height gives the point factor \(t^2/R\), including at rank zero when O is counted.

[Sheth, (4.1)](https://arxiv.org/pdf/2312.05236) supplies both ordinary product convergence after prime Mertens and the correction \(-\tfrac12\log 2\) in passing from the prime-power cutoff to the prime cutoff. Theorem 3.1 there writes the leading coefficient of the positive zero count as \(\alpha_E/\pi\) with unspecified \(\alpha_E\). Here is a check of the coefficient needed in (1). On (H) the logarithmic derivative of the completed even function after removal of the central power at large real shift s equals
\[
 \int_0^\infty\frac{2s}{s^2+t^2}\,dN^+(t)
 = \alpha_E\log s+O_E(1).
\]
Indeed partial integration and \(t=sv\) reduce the coefficient to
\(\alpha_E\pi^{-1}\int_0^\infty 4v^2/(1+v^2)^2\,dv=\alpha_E\).
Stirling and the absolutely convergent Euler product give \(\log s+O_E(1)\), so \(\alpha_E=1\). Consequently the low-frequency bound for twice the Euler discrepancy is \(2a^2/\pi+o(1)\). The translated unit estimates imply a squared integral bound \(O_E((\log U)^2/(U\log^2Y))\) for the rest. The comparison to integer points uses the step function before the deterministic errors are restored. There is no pointwise evaluation of a merely square-integrable series.

A small strengthening of the finiteness threshold is available. If every fixed primary part is finite, each nonzero odd part has square order by Cassels–Tate duality. Thus already its p-torsion has size at least \(p^2\). At the first inclusion index j the lower estimate in general37 improves to \((32-o(1))Y\) throughout the next dyadic block. An infinite fixed primary part gives at least \((48-o(1))Y\). Hence any fixed threshold below 32 suffices. For the marked finite-group conclusion the right side in (2) can be compared against \(2\log(1283^2/1.001)\), by the same square property.

## A positive average requiring only a thin zero-free region

The following independent alternative uses the raw count (4) of general37 and the same low-rank inputs. Let \(Z^{(0)}_y\) denote the version with \(C_y=A_y\). For \(u\ge0\) put \(y=\lfloor e^u\rfloor\) and
\[
 f_0(u)=\log Z^{(0)}_y,\qquad
 f(u)=\min(\log Z_y,y).
\]
Take the same convention for undefined initial values. Fix \(c>0\) and set
\[
 b=1-e^{-2/c},\quad s(w)=2+c\log(1-bw),\quad
 \kappa=cb/(1-b),\quad
 d\mu_j(u)=\kappa e^{-2u}\frac{b^j(cu)_j}{j!}\,du,
\]
where \((x)_j=x(x+1)\cdots(x+j-1)\). These are positive measures on the positive half-line, of mass tending to one. Define
\[
 H_j=\sum_{k=1}^j\frac1k,\qquad
 T_j=\int_0^{j^2} f(u)\,d\mu_j(u),
 \qquad T_j^{(0)}=\int_0^{j^2} f_0(u)\,d\mu_j(u).
\]
They use only finitely many count levels at each j. The weights are integrals of elementary functions over the intervals cut out by logarithms of integers.

**Theorem.** Suppose \(L(E,1+s(w))\) has no zero for \(|w|<1\). Boundary zeros are allowed. Then
\[
 T_j^{(0)}=-2\log W^*+2(r_0-r)(H_j-\log\kappa)+o(1).
 \tag{A}
\]
If \(\Sha\) is finite then \(T_j=T_j^{(0)}+2\log\#\Sha+o(1)\). Conversely, for any fixed c, boundedness of \(T_j\) in absolute value implies the stated open disk is zero-free, \(\Sha\) is finite and \(r_0=r\). Thus
\[
 T_j\longrightarrow0
 \quad\Longleftrightarrow\quad
 \text{the open disk condition and full BSD for E}.
 \tag{B}
\]
The condition for **some** c is simply nonvanishing for real \(1<s\le3\) in the original L-variable. Indeed \(s(w)\) on the open unit disk has positive real part at most \(2+c\log 2\) and imaginary part bounded by \(c\pi/2\). Its range contains \((0,2]\). Isolatedness of the central zero and compactness therefore give the equivalence. No exclusion of complex zeros uniformly up the critical strip enters (A) or (B).

### Proof

The generating function of the measure densities is \(\kappa e^{-s(w)u}\). The only zero of \(s(w)\) on \(|w|<1/b\) is 1, with derivative \(-\kappa\). In particular
\[
 \int d\mu_j=\kappa[w^j]\frac1{s(w)}=1+O(\rho^{-j})
\]
for some \(\rho>1\). The notation \([w^j]\) denotes Taylor coefficient at zero. On fixed compact u intervals the densities decay exponentially in j by Cauchy estimates at any radius between 1 and \(1/b\). Thus locally integrable errors tending to zero at infinity contribute \(o(1)\). Both functions are \(O_E(e^u)\) by the clamp, the Hasse bound \(f_0=O_E(e^{u/2})\) and \(\log Z_y=f_0+2\log s_y\) eventually. The discarded tails are \(o(1)\), since at any fixed \(0<q<1\) with \(s(q)>1\) the densities are bounded by \(\kappa q^{-j}e^{-s(q)u}\) by positivity.

Set \(B=t^2/(\Omega C R)\), and \(S(u)=\sum_{\log n\le u}\Lambda_E(n)/(n\log n)\), summing from 2. The ordinary error estimate in (4), the prime-square correction and prime Mertens give
\[
 f_0(u)=g(u)+o(1),\qquad
 g(u)=-2S(u)-2r(\log u+\gamma_{\rm E})-2\log B.
\]
The constant from the prime-square correction cancels the factor 2 in the definition of \(Z_y\). The value of g at zero is immaterial. It is locally integrable. On \(\Re s>1/2\) its Laplace transform is
\[
 G(s)=\frac{-2\log L(E,1+s)+2r\log s-2\log B}{s},
\]
using real branches on the positive ray there. Thus \(T_j^{(0)}=\kappa[w^j]G(s(w))+o(1)\). All transform exchanges here hold in a neighbourhood of zero in w by absolute convergence.

Under the disk condition \(L(E,1+s)/s^{r_0}\) at \(s=0\) has positive value \(L^*\) by continuity from the positive ray. Write \(s(w)=\kappa(1-w)h(w)\), with \(h(1)=1\) and h holomorphic and nonzero in a larger disk. The function \(L(E,1+s(w))/s(w)^{r_0}\) is also holomorphic there, and after extracting finitely many boundary factors \((1-w/\xi)^m\), \(|\xi|=1,\xi\ne1\), is nonzero in a possibly smaller larger disk. Use logarithms normalized by continuation along \([0,1)\). Subtract from \(\kappa G(s(w))\) the expression
\[
 \frac{-2\log W^*-2(r_0-r)\log\kappa-2(r_0-r)\log(1-w)}{1-w}.
\]
The remaining coefficients are \(o(1)\). Indeed analytic numerator differences at 1 cancel the denominator. The central logarithm times an analytic function has coefficients tending to zero by absolute summability of the analytic coefficients and \([w^j]\log(1-w)=-1/j\) for positive j. For each other boundary factor the extra expression
\[
 \frac{\log(1-w/\xi)-\log(1-1/\xi)}{1-w}
\]
has coefficients tending to zero by convergence of \(\sum_{k\ge1}\xi^{-k}/k\). The subtracted expression gives (A) exactly by extracting its coefficient. Finite obstruction order gives the claimed shift since the clamp is then eventually inactive and the levels are nested and cofinal.

For the converse write \(a_j=\kappa[w^j]G(s(w))\). Let \(d_j\ge0\) be the integral over the whole half-line against \(\mu_j\) of the nonnegative part of \(f-f_0\). This difference is eventually nonnegative. Hence \(T_j=a_j+d_j+o(1)\). Boundedness gives a power series \(U(w)=\sum_j(a_j+d_j)w^j\) analytic on the open unit disk. The nonnegative series \(D(w)=\sum d_jw^j\) has positive radius by the exponential estimates above. On the initial real interval of convergence
\[
 U(w)=\kappa G(s(w))+D(w).
\]
If a real zero of the L-factor occurred before 1 and at or before the radius of D, the G term would diverge to positive infinity as w approached the first such zero. The other term is nonnegative, contradicting analyticity of U. If D instead had radius below 1 before any such zero, the identity would analytically continue D at its positive radius. This contradicts the positive-coefficient singularity theorem, or follows directly by Taylor expansion just to the left and monotone convergence. Thus D is analytic throughout the open unit disk. Now \((U-D)/\kappa\) continues \(G(s(w))\) to that disk, and exponentiating
\[
 L(E,1+s(w))=B^{-1}s(w)^r
 \exp\!\left(-\frac{s(w)}{2\kappa}(U(w)-D(w))\right)
\]
proves the disk condition. This reasoning needs only an upper bound on the real values of U on compact subintervals of \([0,1)\), supplied here by bounded coefficients.

By (A), \(d_j=O_E(1+\log j)\) for fixed c. But on large u its integrand is at least
\(\min(2\log s_{\lfloor e^u\rfloor},\lfloor e^u\rfloor/2)\).
The mass on \(u\ge j/(2\kappa)\) tends to one. To verify this, the generating functions of the first two moments are \(\kappa/s(w)^2\) and \(2\kappa/s(w)^3\). Their pole expansions give mean \(j/\kappa+O(1)\) and variance \(O(j)\) after normalization. Chebyshev suffices. Monotonicity now implies \(\log s_y=O(\log\log y)\) by taking \(j=\lceil 2\kappa\log y\rceil\). An infinite primary part contradicts this by the fixed-prime growth estimate. Infinitely many nonzero primary parts contradict it at the first inclusion indices. Thus the group is finite. Boundedness of \(T_j\) forces rank equality by (A), and its limit then gives (B).

**Scope.** The signed averages \(T_j\) have positive weights but can have cancellation between the observed values. No estimate forcing their boundedness or convergence to zero is established. The thin region condition is weaker than (H) as a hypothesis to the proof, and is not asserted unconditionally for the marked curve here. The auxiliary leading-coefficient calculation, transform and descent in this report are mathematical arguments outside any Lean check of the finite algebra.

## Removing the disk hypothesis for the marked equivalence

For the marked curve one can take the **fixed** value \(c=10^{-6}\) in (B) and drop the disk hypothesis on its right:
\[
 \boxed{\quad T_j\longrightarrow0
 \quad\Longleftrightarrow\quad \text{full BSD for the marked curve}.\quad}
 \tag{C}
\]
This uses the inherited marked conductor, sign, algebraic rank four and the other inputs to the count. It requires no assumption about the noncentral zeros. One direction already follows from (B). For the converse I prove that analytic rank four suffices for the disk condition. The constants are deliberately loose. The resulting weights introduce an enormous scale \(\kappa\), so (C) has no asserted advantage for numerical evaluation.

Use \(N_E=32\cdot7585^2,\ A=\sqrt{N_E}/(2\pi)<7000\), and write
\[
 F(s)=A^s\Gamma(1+s)L(E,1+s),\qquad
 h(z)=x\sum_{n\ge1}a_n e^{-nx},\quad x=e^z/A.
\]
Here \(a_n\) are the coefficients of the unshifted elliptic L-function. The sign + modular transformation gives \(h(-z)=h(z)\) on \(|\Im z|<\pi/2\). Indeed for the normalized weight-two newform the Fricke transformation with sign + in the functional equation gives \(f(i/(N_E t))=N_E t^2f(it)\), with \(t=e^z/\sqrt{N_E}\) for real z, followed by analytic continuation. The split Mellin formula then gives \(F(s)=\int_{\mathbf R} h(u)\cosh(su)\,du\). Since \(|a_n|\le2n\) by the Hasse bound, multiplicativity and the divisor bound, on the closed strip \(|\Im z|\le\pi/4\) one has
\[
 |h(z)|\le4A e^{-|\Re z|}.
\]
Indeed for \(\Re z\ge0\) use \(\sum n e^{-nt}=(2\sinh(t/2))^{-2}\le t^{-2}\) with \(t=\Re x\), then use evenness. On the real line the factor 4 can be replaced by 2.

Consider the entire function
\[
 D(s)=\frac{F(s)-F(0)-s^2 F''(0)/2}{s^4}
     =\int_{\mathbf R} h(u)K(s,u)\,du,\qquad
 K(s,u)=\frac{u^4}{6}\int_0^1 (1-v)^3\cosh(vsu)\,dv.
\]
The removable value at zero is intended. I verify
\[
 D(s)>199\quad(0\le s\le1/2,\ s\in\mathbf R),
 \qquad |D'(s)|<9\cdot10^6\quad(0\le\Re s\le1/2).
 \tag{D}
\]
For the derivative use \(|\sinh(vsu)|\le e^{|u|/2}\) and the real bound for h. This gives \(4A\cdot5!\cdot2^6/24<9\cdot10^6\).

For the real bound, Poisson summation at mesh \(1/8\) has absolute error below \(10^{-6}\) uniformly on the stated interval. Indeed the integrand is smooth and rapidly decreasing. On both lines \(\Im z=\pm\pi/4\) its integral of the absolute value is less than
\[
 \frac{8A e^{1/2}}{24}\int_0^\infty (t+1)^4e^{-t/2}dt<10^8,
\]
by the formula for K. Moving the Fourier integral to the appropriate line therefore bounds the total nonzero-frequency error by \(2\cdot10^8/(\exp(4\pi^2)-1)<10^{-6}\). For \(u\ge14\), \(x=e^u/A>150\), and the first term \(a_1=1\) dominates the absolute sum of all others by the same coefficient bound. All these nodes give nonnegative contributions. The node at zero contributes zero. At the remaining nodes \(u=i/8,\ 1\le i\le112\), one has
\[
 k_i=u^4/24\le K(s,u)\le l_i=16(\cosh(u/2)-1-u^2/8)
\]
by the power series with nonnegative even coefficients. With \(N=40000\), set \(P_i=x\sum_{n\le N}a_n e^{-nx}\). The omitted part has absolute value at most \(E_i=2(N+1/x)e^{-Nx}\) by integrating the decreasing function \(t e^{-xt}\) from N. The following self-contained integer calculation proves
\[
 \tfrac14\sum_i \min(P_i k_i,P_i l_i)>200,\qquad
 \tfrac14\sum_i E_i l_i<1/40.
\]
Here \(1/4\) is the mesh times two by evenness. Combined with the Poisson estimate this proves (D).

The code uses the multiplicative good-prime recurrence, zero at the four additive primes, and direct point counts at primes \(p\equiv1\bmod4\). The other odd good prime traces vanish by pairing \(x\) with \(-x\). Every scaled bound uses \(M=10^{50}\). Machin's formula with 50 alternating terms gives the bounds for \(\pi\). The displayed arctangent sum floors each term, and 51 units cover rounding and the next term. The exponential subroutine is degree 60 Taylor evaluation by outward integer Horner arithmetic on \([-1,1]\), with an extra unit covering \(e/61!\). The lower and upper bounds for \(e^{i/16}\) determine x and \(l_i\). To compute \(e^{-x}\) first divide the exponent by 256 and square eight times. At a multiplier q known only within an interval, Horner propagation of a lower bound uses the upper endpoint precisely when the current lower bound is negative. This also explains the last multiplication by x. Only integer operations occur.

```python
from math import isqrt
N = 40000
a = [0]*(N+1)
a[1] = 1
prime = [True]*(N+1)
for p in range(2,N+1):
    if not prime[p]:
        continue
    for m in range(2*p,N+1,p):
        prime[m] = False
    if (2*7585)%p == 0:
        continue
    ap = 0
    if p%4 == 1:
        leg = [-1]*p
        for i in range(1,(p+1)//2):
            leg[i*i%p] = 1
        leg[0] = 0
        ap = -sum(leg[(i*(i*i-7585))%p] for i in range(p))
    for k in range(1,N//p+1):
        a[k*p] = ap*a[k] - (p*a[k//p] if k%p == 0 else 0)

M = 10**50
def up(a,b):
    return -((-a)//b)
def exponential(z):
    assert abs(z) <= M
    l = h = M
    for j in range(60,0,-1):
        l,h = (M + min(z*l,z*h)//(M*j), M + up(max(z*l,z*h),M*j))
    return l-1,h+1
def power_bound(q,k):
    r = M
    while k:
        if k%2:
            r = up(r*q,M)
        q = up(q*q,M)
        k //= 2
    return r
def atan_bounds(n):
    l = sum(((-1)**j*M)//((2*j+1)*n**(2*j+1)) for j in range(50))
    return l,l+51

v,w = atan_bounds(5)
g,h = atan_bounds(239)
piL,piH = 16*v-4*h,16*w-4*g
r = isqrt(32*M*M)
t,T = exponential(M//16)
z = Z = M
total = loss = 0
for i in range(1,113):
    z = z*t//M
    Z = up(Z*T,M)
    x = 2*piL*z*z//(7585*(r+1)*M)
    X = up(2*piH*Z*Z,7585*r*M)
    assert x*N > M
    q = exponential((-X)//256)[0]
    Q = exponential(up(-x,256))[1]
    for _ in range(8):
        q = q*q//M
        Q = up(Q*Q,M)
    assert 0 <= q <= Q < M
    L = 0
    for j in range(N,0,-1):
        L += M*a[j]
        L = L*(q if L >= 0 else Q)//M
    F = L*(x if L >= 0 else X)//M
    tail = up(2*(N*x+M)*power_bound(Q,N),x)
    small = (M*i**4)//(24*8**4)
    large = 8*(Z+up(M*M,z))-16*M-M*i*i//32
    assert large >= small
    total += F*(small if F >= 0 else large)//M
    loss += up(tail*large,M)
assert total > 800*M and loss < M//10
print(total//(4*10**44),up(loss,4*10**44))
```

The observed output is `200840767 13845`. The first number is a downward bound in millionths and the second an upward bound in millionths. This is a local Python calculation with explicit error bounds, not a Lean certificate of the modular input or quadrature.

Finally if the analytic rank is four then \(F(s)=s^4 D(s)\). Throughout \(0\le\Re s\le1/2,\ |\Im s|\le\pi\cdot10^{-6}/2\), (D) gives \(\Re D(s)>199-9\pi/2>0\). For \(\Re s>1/2\) absolute Euler convergence already gives nonvanishing. The open disk under the chosen substitution lies within these two regions and omits zero, as required. This proves (C). The arithmetic problem of proving \(T_j\to0\) is still open here.

