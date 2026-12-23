# Independent audit of the F38 marked Mellin computation

## Conclusion and scope

For $E:y^2=x^3-7585x$ use $D=7585$, $A=\sqrt{32}D/(2\pi)$, $B=2^{4096}>10^{1233}$ and
$$
F(z)=A^z\Gamma(1+z)L(E,1+z),\qquad C_k=F^{(k)}(0).
$$
The $C_k$ are derivatives, not Taylor coefficients. Use the full real period $\Omega$ and regulator $R$ of the full canonical abscissa height. With the inherited conductor, modularity, sign and saturated basis of F18 and F37, the two computations support the following bound **without a rank-order assumption**:
$$
\boxed{\max\{|C_0|,|C_2|,|C_4-96\Omega R|\}<10^{-1203}.}
$$
The requested $10^{-1170}$ follows with room to spare. This is a paper error analysis plus exact integer replay. It is not a Lean theorem. The estimate alone proves neither vanishing of $C_2$ nor equality at degree four. On analytic order four $C_4$ here equals $L^{(4)}(E,1)$. Then $96\Omega R>5905$ and $|W-1|<10^{-1203}/5905$.

I rebuilt the supplied C++ with GNU C++, GMP and OpenMP, using four threads. I replayed the $h=300$ and $h=311$ computations with the supplied Python initializer, including the 60000 coefficients on the second run. Both outputs agreed byte for byte with the archived files. I also recomputed the Python arithmetic and both residual checks and compared their complete outputs. Writing $L_B=\lfloor96O_B R_B/B\rfloor$ for the scaled integer from the arithmetic log, the exact signed discrepancies in **integer units** are

| $h$ | $B\widetilde C_0$ | $B\widetilde C_2$ | $B\widetilde C_4-L_B$ |
|---:|---:|---:|---:|
| 300 | 1506451 | −17056358 | 1579275150 |
| 311 | 1404138 | −20316000 | 1611197077 |

Each has magnitude below $10^{-1223} B$. The program asserts the weaker $10^{-1180}B$. Thus even the script's threshold suffices for $10^{-1170}$. The sharper bound here uses the actual integers.

## 1. Justification of all Gaussian coefficients

The direct Euler list through 60000 checks signs but does not cover the full C++ length 21000000. The formula can be checked for **all** indices. Use [quartic reciprocity in the Gaussian integers, §5.1](https://arxiv.org/pdf/2307.02749#page=12), in particular symmetry for primary arguments when one is a rational integer. Let $\alpha$ be the unique primary generator of an ideal of odd norm prime to $D$. The required Gaussian coefficient at that ideal is
$$
\psi((\alpha))=\alpha\,\overline{(\alpha/D)_4}.
$$
Primary means that the real part is odd, the imaginary part even and their sum 1 modulo 4. This expression is multiplicative since products of primary integers are primary.

For a good split prime $p=\pi\bar\pi$, $\pi$ primary, put $\chi(a)=(a/\pi)_4$, $\phi=\chi^2$ and extend characters by zero. Let $J=\sum_t\chi(t)\phi(1-t)$. Grouping $x$ by $t=x^2$ gives
$$
-a_p=\sum_x\phi(x)\phi(x^2-D)
=2\Re(\overline{\chi(D)}J).
$$
Here the sum of $\phi(x)$ over the roots of $x^2=t$ is $\chi(t)+\bar\chi(t)$, and $\phi(-1)=1$. The usual Gauss sum calculation gives $|J|^2=p$ since $\chi,\phi,\chi\phi$ are nontrivial. Explicitly, multiplying the two ordinary Gauss sums and grouping by the sum of their variables gives $J$ times the third Gauss sum, and each squared magnitude is $p$ by additive character orthogonality. Reduction modulo $\pi$ gives zero by summing the polynomial $t^{(p-1)/4}(1-t)^{(p-1)/2}$ of degree below $p-1$.

To fix the associate, on the auxiliary curve with $D=1$ all two-torsion is rational and $(i,1-i)$ doubles to $(0,0)$ over $\mathbf F_p$. Hence its group order is divisible by eight. The same character calculation gives $\Re(-J)\equiv(p+1)/2\pmod4$. With norm $p$ this forces $-J$ primary, distinguishing $p\equiv1,5\pmod8$ by whether the imaginary part is $0,2\pmod4$. Thus $-J=\pi$ and $\chi(D)=(\pi/D)_4$ by reciprocity. The split Euler roots are $\psi((\pi))$ and its conjugate. At inert primes the primary generator $-p$ contributes $-p$ at norm $p^2$, agreeing with trace zero. Factors at $2D$ are omitted by additive reduction. This proves the Gaussian sum gives the Euler coefficients at every index by multiplication of local series.

The code enumerates $u+iv$ with $u>0$ odd, $v\ge0$ even, using a minus sign if $u+v\equiv3\pmod4$. Changing that sign does not affect the symbol at rational $D$. For each $l=5,37,41$ with chosen square root $I=2,6,9$ of $-1$, the two prime factors of $l$ give a combined symbol represented by
$$
((u+vI)/(u-vI))^{(l-1)/4}
$$
in coordinates $i\mapsto I$. The inverse in this expression accounts for using $-I$ at the conjugate factor. Zero numerator or denominator omits precisely a bad factor. Phase $e$ gives real part $\Re((u+iv)i^{-e})$, equal successively to $u,v,-u,-v$. Multiplicity two for $v>0$ includes the conjugate, and $v=0$ occurs once. The nonzero indices are $1\bmod4$.

All coordinates are at most 4583, the squared-index and phase calculations fit signed 32 bits, and for each index at most 2292 choices of $u$ contribute, each with absolute value at most 9166. All integer accumulations before GMP are safe. The asserted $|a_n|\le2n$ also holds for every index beyond the table by the Euler roots and $d(n)\le2\sqrt n$.

## 2. Mellin formula and analytic tails

Set $x(t)=e^t/A$, $\Phi(t)=x(t)\sum_{n\ge1} a_n e^{-n x(t)}$. By F37 Step 16, Fricke gives evenness and the bilateral Mellin integral gives $C_k=\int_{\mathbf R}t^k\Phi(t)\,dt$ for $k=0,2,4$. The code sums both halves with the central sample once. Indeed for $\Re z>1/2$ the change $x=e^t/A$ gives the stated completion term by term, then Fricke decay gives analytic continuation of that integral. The extra factor at each index $i$ is $i^k/h^{k+1}$.

**Infinite mesh.** On the closed strip $|\Im t|\le3/2$ one has $\cos(\Im t)>0.07$ by the alternating Taylor bound at $3/2$. For $u=\Re t\ge0$,
$$
|\Phi(t)|\le 2(e^u/A)\sum_{n\ge1} n e^{-0.07ne^u/A}
\le 2A e^{-u}/0.07^2<3\cdot10^6 e^{-u}.
$$
Use $\sum n e^{-ny}=(2\sinh(y/2))^{-2}\le y^{-2}$. Evenness extends by holomorphy, giving the same estimate with $|u|$ everywhere. On each strip edge the integral of $|t^k\Phi(t)|$ is below $2\cdot10^9$ by $2\int_0^\infty(u+2)^4e^{-u}du=336$. Periodize with period $1/h$, integrate the Fourier coefficients by shifting to the appropriate edge, and sum the absolutely convergent series at 0. The difference between the integral and the infinite trapezoidal rule is at most
$$
4\cdot10^9/(e^{3\pi h}-1)<10^{-1216}\quad(h\ge300).
$$
This needs no assumed zero-free region.

**Outer tail.** For $u\ge0$ one has $3400(1+u)<x(17+u)<4000e^u$, by $6800<A<7000$. Then $|\Phi|\le3x e^{-x}$ and $(17+u)^k\le10^5e^u$. After multiplication by the mesh size the sum past 17 on both sides is at most $2.4\cdot10^9e^{-3400}/3398<10^{-1460}$ by a decreasing exponential majorant.

**Inner tail.** Write $x=x(i/h)$, $\tilde x=x[i]/B$ for the computed value, and $N=\lfloor3000/\tilde x\rfloor\le21000000$. The relative bound of §3 below gives $(N+1)x>2999$ and $Nx\le3001$. Since $x\ge1/7000$, $(1-e^{-x})^{-1}\le7001$. Thus
$$
\sum_{n>N}|a_n|e^{-nx}
\le 2e^{-2999}((N+1)7001+7001^2)<4\cdot10^{11}e^{-2999}.
$$
This includes $N=0$. Multiplication by $x<4000$ and the total absolute mesh weight below $3\cdot10^6$ gives error less than $10^{22}e^{-2999}<10^{-1280}$. For the decimal comparisons one may use $\pi>3.14$ and $\log10<2.303$.

## 3. Fixed-point quadrature rounding

All errors here are in real units **after** dividing the returned integers by $B$. A multiply-and-shift loses less than $1/B$ in absolute value, also for signed values. Final integer division toward zero has the same bound.

**Starting values.** Machin's identity and the two 900-term alternating sums give $|\tilde\pi-\pi|<20000/B$. Each omitted tail starts below $1/B$ by $5^{1801}>B$, each included floor costs at most $1/B$, and the absolute multipliers sum to 20. The square root of 32 is rounded by less than $1/B$. Substituting these estimates in the initialization formula with denominator at least $7585\cdot5$ gives $|\tilde x_0-x(0)|<5/B$.

**Positive exponential.** For an exact grid argument $u\in[0,1]$, the backward evaluation of the degree-570 Taylor polynomial loses at most $2/B$ per stage before propagation. Propagation to the result costs a factor at most $1/(k-1)!$ for stage $k$, so the entire error is below $2e/B$. The remaining series is below $1/B$ by $570!>10 B$. Even after flooring an argument by less than $1/B$ the exponential error is below $12/B$. This applies to the ratio $e^{1/h}$ and to $e^{\tilde x/4096}$. For the latter the code checks the endpoint, and the argument sequence is nondecreasing. Alternatively the relative estimate below already implies $\tilde x<4096$ without using any negative exponential.

Let $d_i=|\tilde x_i/x(i/h)-1|$. Since $x(i/h)\ge1/7000$ and the exact ratio exceeds one,
$$
d_0<35000/B,\qquad d_i\le(1+12/B)d_{i-1}+7012/B.
$$
For $i\le5440$ the accumulated multiplier is less than two. Thus $d_i<10^8/B$. In particular both the tail estimate in §2 and $\tilde x<4096$ hold. The exact endpoints used by the program imply the array cutoff, or use $3000 A<21000000$ with the ample numerical slack in $A=7585\sqrt{32}/(2\pi)$.

**Negative exponential.** The reciprocal has Lipschitz constant one on $[1,\infty)$, so after division its error relative to $e^{-\tilde x/4096}$ is at most $13/B$ in absolute units. Twelve rounded squarings stay in $[0,1]$ and give error at most $(14\cdot4096)/B$. The exact negative exponential has Lipschitz constant one. The computed $q$ in real units therefore satisfies
$$
|\tilde q-e^{-x}|\le(10^8 x+10^5)/B.
$$

**Baby and giant powers.** Write $w$ for the block width. The computed baby of index $j$ represents degree $1+4j$ and the giant degree $4w$. Expanding the final Horner expression formally uses the baby times an exact power of the **computed** giant, plus the errors of the signed outer Horner multiplications. A product of total degree $m$ in $\tilde q$ constructed from rounded products of numbers in $[0,1]$ differs from $\tilde q^m$ by at most $(m-1)/B$. This follows by induction on the product tree, copying repeated factors if needed. Exact multiplications in the formal expansion use no extra rounding. Thus the monomial of index $m\le N$ differs from $e^{-mx}$ by at most
$$
m(10^8 x+10^5+1)/B<3\cdot10^{12}/B,
$$
using $mx\le3001$ and $m\le21000000$. The GMP block additions with integer coefficients are exact. Horner contributes at most $N/B$ extra for $N\ge1$ because the giant has magnitude at most one. The block width chosen using a square root affects efficiency only. Every positive width covers the indices by quotient and remainder.

Writing $z=\sum_{m\le N}a_m e^{-mx}$ and $\tilde z$ for its approximation, we have
$$
|z|\le N(N+1),\qquad
|\tilde z-z|\le(3\cdot10^{12}N(N+1)+N)/B.
$$
Use $\tilde xN\le3000$, $xN\le3001$ and the relative error in $x$ to conclude
$$
|Y[i]/B-x z|
\le \tilde x|\tilde z-z|+|\tilde x-x|\,|z|+1/B<2\cdot10^{23}/B .
$$
The case $N=0$ has no rounding contribution at this stage. The mesh sum of absolute multipliers is at most $(34+1/h)17^4<3\cdot10^6$. With final division the total quadrature rounding is at most $(6\cdot10^{29}+1)/B$. The factor $xN\le3001$ is useful for retaining precision here.

## 4. Arithmetic side

**Height recurrence.** F18 Steps 4–5 with $x=x(2P)$ give $c=\sqrt{\operatorname{num}(x)}$ and
$$
h(P)=\tfrac12\left(\log c+\sum_{j\ge0}4^{-j-1}\log(1+v_j)\right),
\qquad v_0=D/x^2,\qquad
v_{j+1}=16v_j(1-v_j)^2/(1+v_j)^4.
$$
The last formula follows by duplication. The interval $[0,1]$ maps into itself since the denominator minus numerator equals $(1-6v+v^2)^2$. The derivative is $16(1-v)(1-6v+v^2)/(1+v)^5$, bounded in modulus by 16 using $|1-6v+v^2|\le(1+v)^2$. With $S=2^{13000}$ the initial and each subsequent floor cost at most $1/S$, so the error before downshifting, through $j=2047$, is at most $16^{2048}/S=2^{-4808}<1/B$. The stored $B$-grid values therefore have error less than $2/B$.

The backward fourth-root recurrence from 1 evaluates the exponential of the truncated sum. On $0\le v\le1$, $1\le t\le2$, the map $((1+v)t)^{1/4}$ has both partial derivatives bounded by $1/2$ and values in $[1,2]$. Two nested integer square roots give the exact floor of the fourth root. The successive errors obey $d'\le d/2+2/B$, so the last value has error below $4/B$. Taking its log costs no more since the argument is at least one. The omitted log tail is at most $4^{-2048}\log(2)/3<1/B$.

**Logarithm routine.** The actual arguments of the series satisfy $r/B\le1/3$. With $a=r/B$ the code uses the rounded square of $a$ and rounded updates of the odd powers. The odd-power errors are at most $3/B$ by induction from $d'\le d/4+2/B$. After division floors and the outer factor two, 1400 terms cost at most $11200/B$. The omitted tail is below $1/B$ by $3^{2800}>B$. The first normalization shift loses less than $1/B$ in the normalized argument, which is at least one. Flooring $(y-1)/(y+1)$ or $1/3$ costs less than $1/B$, and $2\operatorname{arctanh}$ has derivative at most $9/4$ here. Using the checked exponent $0\le k\le60$, the whole log error is below $61\cdot12000/B$, apart from the preceding fourth-root and tail errors. Thus a single height including division by two has error below $400000/B$.

**Determinant.** Half-polarization including its floor costs below $700000/B$ per matrix entry. The computed entries have magnitude less than 6, hence all exact and approximate entries are bounded by 7. Telescoping each of 24 products, and allowing the last floor, bounds the regulator error by
$$
(24\cdot4\cdot7^3\cdot700000+1)/B<3\cdot10^{10}/B.
$$

**Period.** The positive component contributes $\int_{\sqrt D}^\infty dx/\sqrt{x^3-Dx}$ for $|dx/(2y)|$. The other component has the same measure by translation. Substituting $x=\sqrt D/\sin^2 t$ and using [Gauss's AGM formula, DLMF §19.8(i)](https://dlmf.nist.gov/19.8) gives
$$
\Omega=\frac{2\pi}{D^{1/4}\operatorname{AGM}(\sqrt2,1)}.
$$
Both exact and computed mean iterates stay in $[1,2]$. The sup-norm Lipschitz constants of the two mean operations are at most 2 there. Starting from error below $1/B$, 18 updates each costing at most $1/B$ yield error below $2^{19}/B$. The exact limiting AGM is between the exact iterates, so either final grid value differs from it by at most $(2^{19}+10)/B$ using the observed separation. The integer fourth root of $D$ costs less than $1/B$, with both values at least 9. With the Machin bound and final division the period error is below $2\cdot10^6/B$. Finally the checked ranges $O_B/B<1$, $R_B/B<110$ and the rigorous errors give
$$
|L_B/B-96\Omega R|<4\cdot10^{12}/B.
$$
The lower endpoint $5905$ holds for the true value too, for instance by checking $L_B>5905 B+4\cdot10^{12}$ directly.

## 5. Combining the bounds and a derivative corollary

The archived $L_B$ satisfies $\lfloor10^{30} L_B/B\rfloor=5905740953038767111252903185329907$. The maximum error for any of the three stated comparisons is bounded by
$$
10^{-1216}+10^{-1460}+10^{-1280}
+\frac{6\cdot10^{29}+1+4\cdot10^{12}+1611197077}{B}
<10^{-1203}.
$$

There is also an unconditional **estimate** for the uncompleted fourth derivative, useful for avoiding rank assumptions in a finite test. Put $G(z)=A^{-z}/\Gamma(1+z)$. By [DLMF 5.7.3](https://dlmf.nist.gov/5.7.E3), the first four derivatives of $\log G$ at zero are $\gamma-\log A,-\zeta(2),2\zeta(3),-6\zeta(4)$, of magnitudes at most $10,2,4,12$. Thus $|G''(0)|\le102$ and $|G^{(4)}(0)|\le10^4+6\cdot100\cdot2+4\cdot10\cdot4+3\cdot4+12<12000$. By evenness of $F$ and $L(E,1+z)=G(z)F(z)$,
$$
|L''(E,1)|<103\cdot10^{-1203},\qquad
|L^{(4)}(E,1)-96\Omega R|<12613\cdot10^{-1203}.
$$
Consequently the raw fourth-derivative quotient differs from one by less than $3\cdot10^{-1203}$, independently of whether the order at one is four. Its **identification as a leading term** still requires the lower vanishings. If exact central vanishing is imported separately, $C_0=0$ removes the $G^{(4)}$ contribution.

## 6. Reproduction and correction suggestions

The C++ and Python sources reviewed have SHA-256 digests

- `quadrature.cpp` — `d4980845b9d4a2153b37b1cc57c0df1c4a4b64dd7ccd73ebde6943b22d438c32`
- `higher.py` — `0c4021e9fe7347bae8c157f18e8c3bc6837415950d1a31731dc391c7d16b9afd`

Replay from the checks directory with assertions enabled, writing the executable to temporary storage:

```bash
set -euo pipefail
d=$(mktemp -d)
trap 'rm -f -- "$d/Q"; rmdir "$d"' EXIT
g++ -O3 -march=native -Wall -fopenmp -o "$d/Q" quadrature.cpp -lgmpxx -lgmp
export OMP_NUM_THREADS=4 PYTHONDONTWRITEBYTECODE=1
python higher.py --init | "$d/Q" 300 | cmp - quad.log
python higher.py --init | "$d/Q" 311 extra | cmp - quad2.log
python higher.py --arithmetic | cmp - arith.log
python higher.py quad.log quad2.log | cmp - higher.log
```

No change of numerical result is indicated. The following hardening suggestions distinguish proof inputs from parser checks.

- The C++ chooses its block size with floating-point `sqrt`. The identity uses only a positive width, and actual fixed-point arithmetic is integral. To make the “integer arithmetic throughout” comment literally accurate, choose any fixed safe positive width or an integer square root.
- The final Python mode reads rather than recomputes the saved arithmetic and quadrature. Include byte comparisons against freshly regenerated files in the replay. Require the exact row counts, header values $300,311$ and 1477908, and derivative labels in order if treating these logs as external input. Current assertions alone do not require the second list to be present.
- For an explicit $10^{-1203}$ certificate strengthen the recorded residual assertion to $10^{1223}|x|<B$, or cite the six signed integer discrepancies above. The existing $10^{-1180}$ assertion is already sufficient for the requested $10^{-1170}$ result.
- In the Mellin tail proof distinguish the exact $x$ from the computed $\tilde x$ used to choose $N$. Use $2999$ instead of treating the true exponential cutoff as exactly $3000$.
