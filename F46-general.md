# F46. Three positive tests for the marked curve

## 1. Results and inputs

Work with $E:y^2=x^3-7585x$. Use the rank-four basis, sign, conductor, period convention and $C_0=0$ of F18. For $A=\sqrt{32}\,7585/(2\pi)$ we have $6800<A<7000$. Write
$$
 F(z)=A^z\Gamma(1+z)L(E,1+z),\quad C_j=F^{(j)}(0),\quad
 \Lambda=4\Omega\,\mathrm{Reg}(E),\quad D=24\Lambda .
$$
Here the full real period is $\Omega$ and the regulator is normalized as in F38. Use the Fricke identity and Hasse bound as in F42 general42 §2. In the sign calculation the Gaussian coefficient formula is the one used in F38 Steps 17–18. For the numerical comparisons use the F38 enclosures
$$
 D>5905,\qquad |C_2|<10^{-1203},\qquad |C_4-D|<10^{-1203}.             \tag{1}
$$
In particular $C_j$ is the derivative, equal to $j!c_j$ in F45 notation. No arithmetic-to-analytic rank theorem or group finiteness is used. These inputs are inherited paper and computational inputs. The new interval verification uses integer and rational arithmetic.

Let $S_n=\prod_{p\le n}\#\mathrm{Sha}(E/\mathbf Q)[p]$, computed by finite Kummer theory. Alternatively use the squarefree support product from F45 for all primes beyond the proven exclusions, setting the empty product to one. The proof needs only positive integers with the property that $S_n=1$ means empty support through n. Either choice has this property on its own inputs. No upper cutoff on their values is imposed.

The three tests in §4 have the following implications.

* At **any** $n\ge1024$, a nonnegative third test forces $S_n=1$.
* At $1024\le n\le10^{240}$, all three are nonnegative exactly when $S_n=1$. This is an input classification. Proving that the actual arithmetic inputs pass beyond known exclusions still requires new information.
* Full BSD on the stated inputs is equivalent to the three tests being nonnegative together at arbitrarily large integers n. A success at n bounds $|C_2|$ by $151/n^3$ and $|C_4-DS_n|$ by $201/n^5$ even without using (1) to bound the errors.

The independent estimate here is on the **true** integrals. All three lie between $1/32$ and $200$ at every such n, despite the sign changes of the integrand. The open transfer is the lower bound for the three **arithmetic** values that replace the two unknown derivatives.

## 2. Sign and moment geometry

Use $x=e^t/A$ and write
$$
 h(t)=x\sum_{\ell\ge1} a_\ell e^{-\ell x},\qquad
 C_{2j}=2\int_0^\infty t^{2j}h(t)\,dt .
$$
The Fricke sign makes the full kernel even. On the positive half-line the kernel has exactly two simple zeros a and b with $2<a<3$ and $7<b<8$. Its signs in order are positive, negative, positive. In addition,
$$
                 |h(t)|\le2\quad(t\ge0),\qquad h(t)>1/2\quad(0\le t\le1).  \tag{2}
$$

Here are the certificate details. Run `python3 -B sign46.py` from the checks directory next to `gaussian.py` and `euler.txt`. The script uses integer powers, rational arithmetic and the finite Gaussian formula for the first $96\cdot8192$ coefficients. Its first 60000 entries agree with the separate Euler recurrence. On each interval with left endpoint $x_0=k/2^d$, $32\le k\le63$, $6\le d\le18$, write $x=x_0(1+z)$. On the interval $0\le z\le1/32$ consider
$$
 f(z)=x_0\sum_{\ell\ge1} a_\ell\exp(-\ell x_0(1+z)),\qquad h=(1+z)f(z).
$$
On $|z|\le1/2$, the inequality $|a_\ell|\le2\ell$ and $\sum\ell e^{-\ell v}\le v^{-2}$ give $|f(z)|\le8/x_0\le65536$. Thus the errors after degree nine in value and derivative are bounded respectively by
$$
 65536\sum_{j\ge10}16^{-j}<10^{-6},\qquad
 65536\cdot32\sum_{j\ge10}j16^{-j}<10^{-4}.
$$
Compute the first ten coefficients by retaining $\ell x_0\le96$. Each omitted coefficient tail is bounded by $72\cdot8192\cdot6^9 e^{-64}<10^{-12}$, using $u^j/j!\le6^j e^{u/6}$ and $e^{-5u/6}\le e^{-64}e^{-u/6}$ when $u\ge96$. For retained terms let $B_0=2^{200}$. Taylor truncation at degree 55 and rounding down give the base $e^{-x_0}$ within $2/B_0$. Both the rounded and exact bases lie in $[0,1]$. The gap table in the code incurs error at most $3s/B_0$ at exponent s by telescoping. Composing gaps to exponent $\ell$ gives at most $4\ell/B_0$. With $L=96\cdot8192$, the propagated coefficient error is at most $6\cdot96^{10}L^2/B_0$ using $\sum_{\ell\le M}\ell^2\le M(M+1)(2M+1)/6$ with $M=\lfloor96/x_0\rfloor\ge96$. The last bound is below $10^{-14}$. Rounding the resulting coefficients toward zero at scale $10^{12}$ adds at most $10^{-12}$ each. The code reserves $2\cdot10^{-6}$ for value and $2\cdot10^{-4}$ for derivative, covering all these errors. It bounds the nonconstant terms by absolute values and tests the derivative when the value test is inconclusive.

The following are the resulting contiguous regions. In the derivative rows each subinterval uses its own positive rescaling f.

| Left x | Right x | Certified information |
| --- | --- | --- |
| $1/8192$ | $51/32768$ | positive |
| $51/32768$ | $55/32768$ | negative derivative of f |
| $55/32768$ | $7/32$ | negative |
| $7/32$ | $15/64$ | positive derivative of f |
| $15/64$ | $1$ | positive |

Since $f=x_0\sum a_\ell e^{-\ell x}$, the derivative tests give strict monotonicity of the same unscaled series throughout each transition. The neighboring certified signs give exactly one crossing there. For $x\ge1$, the first coefficient is one, the next nonzero term is at nine, and the relative tail is bounded by $18(2/5)^8/(1-2/5)^2<1$. Consequently $0<h(t)<2xe^{-x}<1$ there. The code also verifies $|f|<1.9$ everywhere on the finite mesh and $f>1/2$ for $x_0\le1/2000$. Since $e/A<1/2000$, this proves (2). The inequalities for a and b follow by taking logarithms of the rational endpoint bounds times A.

A consequence valid at all orders uses $P(y)=(y-a^2)(y-b^2)$, $y=t^2$. The sequence
$$
 V_j=C_{2j+4}-(a^2+b^2)C_{2j+2}+a^2b^2 C_{2j}
$$
has strictly positive definite Hankel matrices $(V_{i+j+s})_{0\le i,j\le l}$ for every $l,s\ge0$. Indeed the measure $2P(t^2)h(t)dt$ on $t\ge0$ is positive with density strictly positive off two points. The quadratic form integrates $t^{2s}$ times a polynomial square. This proves all those strict inequalities independently of the conjectural values at two and four. The tests below need no root locations as real inputs.

## 3. Polynomial localization and unconditional bounds

Fix an integer $n\ge1024$, put $k=\lceil\log_2 n\rceil$, $R=4k$ and $m=nR$. Define polynomials with rational coefficients
$$
 W(y)=m^{-2}U_{m-1}(\sqrt{1-y/R^2})^2,\qquad
 p(y)=1-(1-W(y)^4)^3 ,
$$
where $U_j$ is the Chebyshev polynomial of the second kind. Parity makes the square a polynomial in y. Since $U_{m-1}(1)=m$, we have $p(y)=1+O(y^3)$ at the origin. Set
$$
 q_\pm(y)=p(y)(1\pm n^2 y),\qquad q_0(y)=p(y)(1-n^4 y^2).
$$
The constant, linear and quadratic coefficients of $q_i(y)^2$ are $1,\alpha_i n^2,\beta_i n^4$, where
$$
       (\alpha_+,\beta_+)=(2,1),\quad
       (\alpha_-,\beta_-)=(-2,1),\quad
       (\alpha_0,\beta_0)=(0,-2).                                  \tag{3}
$$

For every such n the three integrals satisfy
$$
           \boxed{\quad 1/32 < I_i:=2n\int_0^\infty h(t) q_i(t^2)^2dt<200.\quad}       \tag{4}
$$
Put $u=nt$. For $0\le t\le R$, write $\theta=\arcsin(t/R)$, so $W(t^2)=(\sin(m\theta)/(m\sin\theta))^2$. Thus $0\le W\le\min(1,u^{-2})$, including the limiting value at zero, and
$$
 |p(t^2)|\le 3\min(1,u^{-8}),\qquad
 |q_i(t^2)|^2\le36\min(1,u^{-8}).
$$
The second bound uses $|1\pm u^2|,|1-u^4|\le2\max(1,u^4)$. The absolute contribution to (4) on this interval is at most $144(1+1/7)<165$. For $u\le1/4$ we have $m\theta\le2u\le1/2$, so $\sin(m\theta)/(m\sin\theta)\ge23/24$. It follows that $p\ge W^4\ge(23/24)^8>2/3$ and all three $|q_i|>1/2$. By (2) this contributes at least $1/16$. Any negative contribution lies at $t>2$, and through R its absolute value is at most $144/[7(2n)^7]<1/32$.

For completeness, the part $t\ge R$ is positive and has absolute value below one. The same absolute bound holds if the Fourier series for h is replaced by any subseries. The Chebyshev recurrence gives $|U_j(z)|\le(2|z|+1)^j$ by induction. Hence on this tail $|p|\le7(3t/R)^{24m}$ and $|q_i|^2\le196(nt)^8(3t/R)^{48m}$. The Fourier majorant is $2x e^{-x}/(1-e^{-x})^2\le4x e^{-x}$. Writing $v=t-R$, we have $x\ge n^5 e^v/7000\ge 10000m e^v$, since $R\le n$ and $n\ge1024$. In particular
$$
 9\log n+8\log t+48m\log(3t/R) \le120m(1+v)\le x/2 .
$$
Changing variables $x=e^t/A$ bounds the tail by $1568\int_{e^R/A}^\infty e^{-x/2}dx<10^{-12}$, which proves (4).

## 4. Three finite tests and the remaining implication

For $N=100000k$ use $h_N(t)=x\sum_{\ell\le N}a_\ell e^{-\ell x}$. Form the three values
$$
 T_i(n,S)=\beta_i n^5 D S+
 2n\int_0^\infty h_N(t)
 \left[q_i(t^2)^2-1-\alpha_i n^2 t^2-\beta_i n^4 t^4\right]dt .                \tag{5}
$$
The polynomial in brackets starts at degree at least six in t. No central derivative is used as input. The Fourier coefficient count is logarithmic in n, while the degrees of the rational polynomials are of order $n\log n$. The integrals of the finite sums are effective by elementary quadrature and the tail bounds. No efficiency claim for the descent or the precision cost follows.

With
$$
 d_1=-n^3 C_2,\qquad d_2=n^5(DS-C_4)
$$
one has
$$
 \boxed{\quad |T_i-I_i-\alpha_i d_1-\beta_i d_2|<1/128.\quad}               \tag{6}
$$
For the full h this is an identity with zero remainder by $C_0=0$ and the definitions. As in F42, $|h-h_N|\le8Ae^{-t}e^{-N/(2A)}$. The subtracted polynomial through degree four costs at most $16A(1+4n^2+48n^4)n e^{-N/(2A)}$ in the scaled error. The $q_i^2$ part costs at most $16A\cdot36 n e^{-N/(2A)}$ through R and below $10^{-12}$ beyond R. The total is bounded by $16\cdot7000\cdot89 n^5 e^{-7k}+10^{-12}<1/128$ since $n\le2^k$, $k\ge10$ and $e>2.7$.

Suppose all three $T_i(n,S)$ are nonnegative. Equations (3), (4) and (6) imply
$$
           2d_1+d_2\ge-201,\qquad -2d_1+d_2\ge-201,\qquad -2d_2\ge-201 .
$$
Consequently $|d_1|\le151$ and $|d_2|\le201$. The third inequality by itself excludes every integer $S\ge2$ by (1). If $S=1$ and $n\le10^{240}$, (1) gives $|\alpha_i d_1+\beta_i d_2|\le4\cdot10^{-3}$, so all three pass by the margins in (4) and (6). The same implications and constants hold if each test in (5) is further approximated within $1/128$. For the positive conclusion use $1/32-2/128-4/1000>0$.

If all three pass at unbounded n for $S=S_n$, the support condition gives $\mathrm{Sha}=0$ by torsion. Letting n grow in the bounds on the two errors gives $C_2=0$ and $C_4=D>0$. The sign is positive, so the odd derivatives vanish and the order is exactly four. With all lower terms zero the completion multiplier at the center is one, giving the full leading formula. Conversely, on the marked data full BSD implies $C_4=D\#\mathrm{Sha}$ and (1) forces triviality. Both perturbations then vanish and all three tests pass at every $n\ge1024$.

The inequalities use a common n. Their sum has the exact cancellation $\sum_i(\alpha_i d_1+\beta_i d_2)=0$. The three separate lower bounds in (5) cannot be inferred from positivity of their sum. Extending these bounds to arbitrarily large n for the arithmetic input is the missing result.
