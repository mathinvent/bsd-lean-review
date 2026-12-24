# F48. Audit of the relative order ideal

## 1. Quantitative controls for the trace method

The new filtered trace condition can accept exponentially large norms in the abstract class, even with the parity and congruence restrictions from F47. Take $z=\zeta_p$, $u=z+z^{-1}$ and $Y=4/u^2$. The element u is a unit since $1+z^2$ has norm one. The ideal of Y is a square. The real norm is $X=2^{p-1}$, with $v_2(X)$ even and divisible by the order of two modulo p, and $Y\equiv1$ at the prime over p. Write $h=(p-1)/2$. Then
\[
          u^{-1}=-z\sum_{j=0}^{h-1}(z^2)^{2j+1}.
\]
Indeed multiplication by u produces minus the sum of all nonconstant powers of $z^2$. The monomials are distinct. The full trace of the squared absolute value of that sum is $ph-h^2$, since equal frequencies contribute $p-1$ and unequal ones contribute $-1$. Thus
\[
 \operatorname{Tr}Y=p^2-1,\qquad
 \operatorname{Tr}(Y u\,s(u))=4(p-1)<4p .
\]
This example fails the unfiltered cutoff and both small norm tests. Conversely $Y=(2-z-z^{-1})(2-z^2-z^{-2})$ has square ideal, real norm $p^2$, ramified order four in the full field and full trace $4p$. Neither weak inequality at the trace boundary nor removal of the norm exception follows from integrality, ideal parity and positivity alone. These controls are algebraic examples, with no assertion of occurrence as auxiliary central values.

One can search the integral filters at any fixed nonzero sector by a finite computation. Write $f=\sum a_j z^j$ in integers with $a_0=0$, uniquely by the cyclotomic polynomial. If $\delta>0$ is a certified lower bound on all conjugates of Y, then
\[
 \operatorname{Tr}(Y f s(f))
 \ge\delta\left(p\sum_j a_j^2-(\sum_j a_j)^2\right)
 \ge\delta\sum_j a_j^2
\]
by Cauchy–Schwarz on the remaining $p-1$ coordinates. This bounds the search radius and gives no reason for success. Allowing arbitrary rational denominators would destroy the obstruction test. The correct ring is the integral cyclotomic ring.

## 2. Checks on the period and module arguments

- The coefficient field is $\mathbf Q(i,\zeta_p)$ and the base field is $\mathbf Q(i)$. The involution s inverts the cyclic action while fixing the base. It differs from the total conjugation su, and its action on the two central values need not complex-conjugate either one.
- Algebraic products of the two resolvents are justified before local base change. A single Fourier sum of embeddings need not belong to the coefficient field. In their product, the coefficient at each difference k is a relative trace. At an unramified place the two input vectors in the induced bilinear map vary independently after splitting. At ramified places the component decomposition exists integrally since p is a unit. At p itself the only calculation used is evaluation of adjacent differences. Replacing the integral augmentation ideal by a free quotient with the constant vector silently divided by p would change the period formula.
- For the paired period, multiplication of the two fractional lattices uses the same coefficient different in each dual and therefore cancels it. The norm to the rationals of the paired period lattice has the factor $L^{-2(p-1)}$, the square of the F47 factor. This is a necessary scalar check, insufficient alone to prove the coefficient identity.
- The order ideal of the base component group of order four at $1+i$ has Gaussian length two. The count of split odd bad places is $2b$. The $\Gamma$-norm of the correction $(\tau)^{m-4}$ is $p^{2m-8}$, agreeing with the relative norm exact sequence, including its negative exponent for two primes. No finiteness of the base obstruction group is used in that sequence.
- The nonzero branch is essential. The auxiliary rank-zero theorem supplies finiteness of the auxiliary group on that branch only. The primitive product need not be evaluated in a proof of the lower bound for a sector given to be nonzero. To use the filtered upper test a proof of strict positivity is required as well. F44 gives nonzero sectors at the unknown Selmer dimension, not minimal valuation four.
- The relative order ideal is not an isomorphism classification of the module. Even a square order ideal need not have a specified principal square root. No choice of such a generator enters the proof.

## 3. Verification limits

The formal statements cover expansion, phase cancellation, the tame monomial product, scalar period and component factors, valuation logic and exclusion inequalities. They do not encode the Néron comparison, the equivariant main theorem, descent of the period lattices, local duality or the numerical existence of any successful filter. The review is a focused self-check against the earlier notes and the ideal theorem. No full BSD conclusion follows from these parts.
