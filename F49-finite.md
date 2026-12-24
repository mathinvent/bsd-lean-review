# Finite calculation and its boundary

For each prime $3833\le p\le4091$ select the first prime $q=1+2jp$ and the first integer generating the order-$p$ quotient at $q$. This is 2 in every row. The label map $\ell$ vanishes on nonzero $p$th powers and sends that generator to 1. Put $D=7585$, $N=32D^2$, $M=64D^3$, $c=-\ell(N)$. The F38–F48 Gaussian sums are grouped as
$$
 U_j=\sum_{\ell(n)=j}\frac{a_n}{n}e^{-n/(Aq)},\quad
 C_j=\sum_{\ell(r)=j,\ 0<r<q}\cos(2\pi r/q),\qquad
 T_j=\sum_i U_i(C_{j+i}+C_{c-j+i}).
$$
The class condition omits multiples of $q$. The grid for $(T_j-T_0)/\Omega$ is assumed to be $M^{-1}\mathbf Z$. Each scaled nearest integer was divisible by $M$. The resulting integer vector $v$ satisfies $v_j=v_{c-j}$ and $m_b=\sum_j\binom jb v_j\bmod p$. See checks/tame/answer.txt for $p,q,g,c,m_0,\ldots,m_6$, a rounding residual bound in units $10^{-18}$, then the signed vector. The t*.raw files contain Gaussian contributions at scale $2^{104}$. The packed cyclic correlation shifts both inputs by their minima and reverses the first array. Three direct sums per row check orientation. See referee/numerical-review.md for the fixed-point proof.

**Correction.** The former $0.00002$ diagnostic failed at $(3833,229981)$. The largest rational upper bound is below $0.000022$ grid units. The exploratory check in finite.py uses $0.00003$. The release audit independently requires $0.000022$. Unique rounding on the assumed grid needs less than $1/2$. No row was omitted.

The marked points are $(-81,288),(-49,504),(-41,492),(-4,174)$. Compute $a_q$ by a Legendre sum, $m=q+1-a_q$, and apply the division-polynomial recursion for $m/2$ to the doubled point in integral scaled coordinates. The script coord.py checks nonzero numerator and zero denominator modulo $q$. The script ratio.py divides the numerator label by $m^2$ modulo $p$ on each point and pair sum. Half-polarization supplies $H_q$. See ratios.json and ratio.log for the matrices and the unforced ratios $m_4/((a_q-2)\det H_q)$. All ratios equal four. Wolfram Language returned the same 32 determinant and fourth-residue pairs. Lean checks supplied arrays, determinant expressions, congruences and nonzero residues.

Identification with modular symbols assumes the inherited Gaussian coefficient, period and grid results. Arithmetic use requires the F48 transfer and earlier exclusions. On these inputs the combined range has 392 consecutive primes from 1021, the factorial kernels remain trivial through index 4092 and a finite nontrivial group has size at least 16,752,649. No extension of F48's separate precision-dependent band to 4092 is asserted.
