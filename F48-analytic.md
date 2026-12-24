# F48. Persistent exclusion and two late observations

## 1. A bound valid beyond the numerical precision window

Work with the marked curve and the F47 inputs, conventions and two samples of blocks47. In particular assume the rank-four basis, its height bounds, the Kummer identity, central vanishing, even sign, and the F46 analytic enclosures and coefficient signs. Only the support exclusions through 3559 are needed. We use **no upper bound on j**. Write
$$
 S=\#\mathrm{Sha}[j!],\quad t=X^{-2},\quad
 a=c_2/\Lambda,\quad b=c_4/\Lambda=1+\delta,\quad c=c_6/\Lambda.
$$
Here a denotes a real coefficient, not the analytic rank. Throughout $j\ge537$, $k=\lfloor\log_2(j!)\rfloor\ge4096$. Then
$$
 (4096k^2)^{-2}<t<(1536k^2)^{-2},\qquad
 |a|,|\delta|<10^{-1880},\qquad 1.6<c<114.
$$
Define $Z_i=(2^iX)^4 F(1/(2^iX))/\Lambda$. By evenness and $|c_d|\le28000$,
$$
 Z_i=4^i a/t+b+4^{-i}ct+R_i,\qquad
 0\le R_i\le115 t^2\qquad (i=0,1,2).                                  \tag{1}
$$
The term $a/t$ may have either sign and arbitrarily large magnitude. But it drops out of $4Z_0-Z_1$, giving $|4Z_0-Z_1|\le3.0001$.

For the original F47 observations $x,y$ set $u=Z_0/S$, $v=Z_1/S$. By F47 blocks47 (3) the multiplicative errors are at most $133 k^{-7}$ and the additive errors at most $(k+1)^{-4}$, even without the tighter rounding of Step 29. Thus
$$
 |x-u|\le 10^{-6}|x|+10^{-13},\qquad |y-v|\le10^{-6}|y|+10^{-13}.
$$
Indeed solve the error inequality for the difference using $|u|\le|x|+|x-u|$ and similarly for v. Writing $D=|y-x|$, we have
$$
 3|x|\le |4u-v|+4|x-u|+|y-v|+D,
 \qquad |x|\le B+D/2,\quad B=1.0001/S+10^{-10}.
$$
Consequently
$$
 |U_j|\le\max\{B/(1+B),1/(2k^2)\}.
$$
To see this, the quotient increases with $|x|$ for fixed D. At $B+D/2$ split the numerator and denominator into constant and D terms. The ratio for the latter is $1/(1+2k^2)$. A nontrivial kernel has order at least 3571 because all smaller primes are excluded. Hence
$$
 \boxed{S>1\quad\Longrightarrow\quad |U_j|<1/3500.}                     \tag{2}
$$
This implication allows infinite primary groups. A single hit of the F47 Step 29 band forces triviality of the entire factorial kernel, including all earlier levels. Any first obstruction prime forces all subsequent indices into the bound (2). This is a finite-index theorem, independent of an eventual rank dichotomy.

## 2. Strictly nested bounds on both coefficients

Use a separate three-sample calculation. Keep the factorial level and H fixed. Take $B_i=2^iH$, $0\le i\le2$, with the same F47 point sums but $J=16\lceil\log_2(k+1)\rceil$. Choose rational $v_i$ within $k^{-14}/S$ of the corresponding real sample. This precision is available since $S=D_{j!}/(j!)^4$ on the marked inputs.

We claim
$$
 |Sv_i-(4^ia/t+b+4^{-i}ct)|\le t/k^2.                                \tag{3}
$$
Indeed the Gaussian and height comparison cost at most $12/B_i$, the omitted range at most $65k^{-14}$ and the floors at most $2k^{-16}$ in relative error, by the F47 proof with twice J. Here $12/B_i+2k^{-16}\le k^{-14}$ since $12k^{12}/(512\cdot2^k)+2/k^2<1$ at 4096 and decreases. Hence squaring costs at most $133k^{-14}$. By (1) the absolute error after multiplying by S is at most
$$
 115t^2+k^{-14}\left[267+2128 |a|/t\right].
$$
Divide by $t/k^2$. The ratio is bounded by
$115/(1536^2 k^2)+267\cdot4096^2/k^8+2128\cdot4096^4\,10^{-1880}/k^4<1$.

Form the rational expressions
$$
 A=(4v_0-v_1)/3,\quad L=(2(4v_1-v_2)-(4v_0-v_1))/3,
 \quad P=(v_1-v_0)/3,\quad Q=(v_2-3v_1+2v_0)/6.
$$
Then the four **signed distances** $SA-b$, $b-SL$, $a-StP$, $StQ-a$ have respective principal terms
$$
     5ct/4,\qquad 5ct/8,\qquad ct^2/4,\qquad 7ct^2/32,
$$
with errors respectively at most $2t/k^2,6t/k^2,t^2/k^2,3t^2/k^2$ by (3). Each distance is strictly positive. In particular the two intervals
$$
                 (SL,SA),\qquad (StP,StQ)                              \tag{4}
$$
contain b and a. The common t in the second interval is only for the proof. Its test against zero is rational.

**All four distances decrease strictly at each step**, for arbitrary allowed rounding. Indeed if $k',X',t'$ are the corresponding quantities at $j+1$, then $k'\ge k+9$ and $X'/X\ge(k+9)^2/(k+1)^2$ by the floor bounds on H. In particular $t'\le (1-1/k)t$ and the analogous inequality holds for squares. Each distance is $Cu+e$, where $u=t$ or $t^2$, $C\ge1/4$ and $|e|\le6u/k^2$. Its decrease is at least $u/(4k)-12u/k^2>0$. This holds regardless of jumps in S. Both widths tend to zero.

Use the four strict rational comparisons
$$
                    P<0<Q,\qquad L<1<A.                              \tag{5}
$$
They pass together on an initial segment of the integers $j\ge537$, possibly the entire ray. Indeed $SA<2$ by (1) and (3). A pass forces $S=1$ by integrality, hence all earlier kernels are trivial. At those levels (4) strictly contains the intervals at the later level, so every earlier comparison passes as well. The comparisons hold throughout precisely when $a=0$, $b=1$, and the whole torsion group is trivial. On the inherited inputs this is equivalent to the full marked BSD formula, since that formula implies $b=\#\mathrm{Sha}$ and $b<2$. The nested bounds and the initial-segment property are proved without assuming that all the comparisons pass.

The distances in (4) exceed $t/2$ for b and $t^2/5$ for a. Thus for every $k\le10^{230}$, (5) is equivalent just to $S=1$ on the inherited enclosures. This uses $t^2/5>10^{-1880}$ over this range. Extending the interval of proven arithmetic exclusions would extend the interval of success within this range.

## 3. Two original F47 hits, even at consecutive indices

Return to the unmodified F47 statistic with the tighter tolerance of Step 29. Suppose
$$
                  1/2-10^{-3}/k^2<U_j<1/2.                             \tag{6}
$$
By (2), $S=1$. Put $M=|a|/t$, $q=k^2|y-x|$, $B'=1+|x|+q$. Each observation differs from $b+a/t$ and $b+4a/t$, respectively, by at most $(1+M)k^{-4}$ by (1) and F47 blocks47 (3). Indeed $114t+115t^2<10^{-3}k^{-4}$ and the lattice error is at most $133(2+4M)k^{-7}$. Since $x/B'>0.49$ one has $x>0$, $q<2x$ and $x\le2+2M$. If $M\ge1$ then $|x-y|\ge3M-2(1+M)k^{-4}\ge2M$, a contradiction. Thus $M<1$, $x<3$, $B'<7$, and
$$
 |x-1-q|\le B'/(500 k^2),\quad
 |x-1-\delta|\le M+2/k^4,\quad
 |q-3k^2M|\le4/k^2 .
$$
In particular
$$
                   |\delta-3k^2 M|\le M+5/k^2.                       \tag{7}
$$
At any later hit the corresponding $K\ge k+1$ and $M'\ge M$. Hence
$$
 [3(k+1)^2-1]M-5/k^2\le\delta\le(3k^2+1)M+5/k^2 .
$$
It follows even for two consecutive hits that
$$
              \boxed{|a|\le2t/k^3,\qquad |\delta|\le10/k.}           \tag{8}
$$
The same two hits with $K\ge2k$ give the stronger $|a|\le2t/k^4$ and $|\delta|\le10/k^2$, by replacing $(k+1)^2$ with $4k^2$.

Here is a quantitative link between the original and the nested tests. If (5) fails at an index with log-factorial h, **at most one** hit of (6) can occur at indices with $k\ge10^{10}h^4$. Indeed two would force $S=1$ at the earlier test. The bounds (8) are then strictly smaller than both margins there, since
$$
 10/k < 1/(2\cdot4096^2 h^4),\qquad
 2/k^3 < 1/(5\cdot4096^4 h^8).
$$
This contradicts failure. The argument does not supply even one new unbounded sequence of successes. The missing arithmetic input remains the assertion that (5) never fails or another argument forcing the three exact equalities.
