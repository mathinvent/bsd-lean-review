# Numerical review of the tame sums

**Conditional verdict.** Rounding is justified for all 32 vectors, coordinate by coordinate, assuming the prescribed modular-symbol formula, coefficient rule, period normalization, $|a_n|/n\le2$, and membership of each exact difference in $G^{-1}\mathbf Z$ for $G=64\cdot7585^3$. Numerical proximity alone does not establish the grid. This review checks the error analysis of the code, without a new derivation of those inputs.

Use $B=2^{200}$, $H=2^{104}$, $D=7585$, $A=2\sqrt2D/\pi<7000$, $K=(q-1)/p\le60$, $R=\lfloor\sqrt{80\cdot7000q}\rfloor+1\le359000$ and $J=\lceil R/2\rceil(\lfloor R/2\rfloor+1)$. Here $7703\le q\le229981$. Values with hats denote decoded approximations.

## Elementary functions

Machin's formula gives an absolute error below $1401/B$ from the 140 floors with multipliers 16 and 4 and the two alternating remainders. Square and fourth roots cost below $1/B$ each, since nested integer square roots give the exact floor of a fourth root. For the AGM starting at $(\sqrt2,1)$, the approximate and exact entries stay in $[1,2]$. Both mean maps have sup-norm Lipschitz constant at most 2 there. Thus after twelve steps the component errors are at most $(2^{13}-1)/B$. The exact AGM lies between the exact entries, and the computed entries differ by less than $10/B$. Applying the quotient rule as a bound on first derivatives to $2\pi/(D^{1/4}\mathrm{AGM})$ and adding a final floor gives period error below $10^{-53}$. Both periods exceed $1/2$ by the computed value $0.5619\ldots$ and this bound.

For the cosine, the argument error is at most $1402/B$. At fixed computed argument $|x|<4$, each recurrence floor contributes at most $e^4/B$ to the sum since subsequent factorial denominators only grow faster than those of a fresh series. The Taylor remainder is at most $4^{160}/160!$. The total error per cosine is below $10^{-55}$.

For the Gaussian table, the computed exponent parameter differs from $\alpha=1/(Aq)$ by at most $3/B$ and is below $10^{-7}$. The degree-31 Taylor remainder is at most $10^{-224}/32!$. Including 31 propagated floors, the initial error in $z$ relative to $e^{-\alpha}$ is below $100/B$. All factors remain in $[0,1]$. The stored square incurs at most $201/B$ error, so the $k$th odd-power factor has error at most $(100+202k)/B$. Summing these errors and the product floors gives error at most $101k^2/B$ for $w_k$ before conversion to scale $H$. Consequently
$$
|\widehat W_k-e^{-\alpha k^2}|\le101R^2/B+1/H<2/H.
$$

## Accumulation and rounding

The split product in sum.cpp discards two nonnegative fractions each below one integer unit. The product error after scaling is therefore below $6/H$. The final division by $n$ adds less than $1/H$ per retained pair. On the square shell $\max(u,b)=m$ at most $2m+1$ points contribute and $|v|/n\le2/m$. Thus the total absolute mass is at most $6R$ and the total error in the truncated class vector in the one-norm is at most $(J+36R)/H$. This also justifies the looser $J+42R$ used in finite.py. The simpler allowance $16/H$ per pair works as well. The product before division is bounded by $2RH<2^{124}$ and all partial sums by $6RH<2^{126}$. The split cross products fit unsigned 128-bit arithmetic. The norm and cutoff squares use 64-bit operands.

The omitted one-norm is bounded by integrating the decreasing exponential after $R^2$, giving $2Aq e^{-80}<4(1+7000q)/(5\cdot10^{34})$. For the last inequality use $\sum_{j=0}^{179}80^j/j!>5\cdot10^{34}$. Write $E$ for this latter rational bound plus $(J+42R)/H$.

The packed correlation is exact. Each nonnegative cyclic digit is below half the chosen base, and the constant shifts cancel in the differences. Each difference uses four cosine sums of at most $K$ unit contributions. The exact class vector has one-norm below $6R+1$, as does the computed vector. Applying the class error first with exact cosines and period, then the reciprocal-period error (at most $4\cdot10^{-53}$) with exact cosines, then the cosine error, bounds the scaled discrepancy by
$$
G\left[8KE+(6R+1)(64qK+1600K)10^{-55}\right].
$$
Adding the reported rounding residual in units of $10^{-18}$ gives the expression in finite.py. Its maximum is below $0.000022$ at $p=3833$, far below half a grid unit. Under the grid input this identifies the rounded integers uniquely. It supplies no independent theorem on Selmer groups or BSD.

**Reproduction scope.** Running `python3 -B run.py --cached` on the 32 supplied raw class vectors reproduced `answer.txt` byte for byte. I checked the combined upper bounds with rational arithmetic. This replay did not regenerate the raw C++ sums.
