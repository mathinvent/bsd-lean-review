# Independent review of the support polynomial and short lifts

## Verdict and arithmetic checks

I find the implications in local.md correct on the stated inputs. The short-lift hypothesis is still open. Two additions below give a stronger obstruction to using a rational evaluation of the polynomial itself and an effective construction at the optimal scale on the other side of the obstruction.

The finite values require the polynomial as a function on each residue field. At a prime p, division by Y on the nonzero elements makes the listed monomials independent by the degree bound. The coefficient at exponent one is \(-2\), so oddness of p is necessary in the minimum-degree argument. The contact hypothesis and the simultaneous support table force the last possible exponent at the largest prime to occur. The argument for rational functions is a lower bound only. The identity table uses \(1-Y^{p-1}\) as stated.

For Section 3 take M supported on the allowed F34 primes. The normalization at p uses \(q=1\bmod p\), hence \(1-3/(4q)=1/4\bmod p\). The added prime forcing q to be large can be taken in the permitted range. For fixed A, the inequality \(q>M^{4A+8}\) absorbs the \(o(1)\) in the exponent of the F34 real estimate. Also \(M10^{-422h}\le M^{-A}\) by choice of h. These facts suffice even if the auxiliary q grows more rapidly than any fixed power of M. The finite-value and real assertions concern evaluations in different fields. No rational lift follows from this error estimate.

For Section 4 the projected lattice follows prime by prime. The stated example attaining the negative endpoint has unit denominator because S and G are coprime. At the numerical threshold for d the product bound follows from \(10^{422}(2.87\cdot10^{-423})(1+2.87\cdot10^{-423})<0.288\). Under finite support and cumulative coverage a little-o bound on d suffices for the support table. For the equality table the same relaxation would require finiteness of the exceptional set \(C_p\ne4\) independently. Finiteness of the base group only controls the zero residues. Under the strict product hypothesis, the denominator condition can be phrased more weakly. It suffices that for every tested prime p there be **one** tested modulus divisible by p at which \(p\nmid d\). If every stage is used then just the new-prime unit condition suffices after the twelve seed rows.

I independently regenerated the two polynomials using successive CRT lifting and evaluated all 101,504 finite-field inputs for the four h in the note by Horner evaluation. I obtained the same seed modulus, degrees and top coefficient for h equal to three. The seed abscissa error has base-ten logarithm approximately \(-445.359\). The denominator exponent is \(1094\cdot1600-2=1{,}750{,}398\). The exact divisibility in Section 5 follows since the proposed leading valuation is strictly smaller than the valuation of d. The following stronger result uses no denominator-size assumption.

## A seed residue rules out every nonconstant rational input with the prescribed contact

Suppose a modulus contains one prime \(\ell\) with \(r_\ell=1\). In this application all twelve seed primes work. Let x be any rational input, integral at each prime dividing M and with the required unprojected residues. Suppose
\[
 F(X)=X+(X-1)^hK(X),\qquad h\ge2,
\]
where K is integral at x over \(\mathbf Z_{(\ell)}\). This includes both polynomial families in local.md, all choices of CRT representatives, and rational functions with the same contact and with unit denominators near one at this seed. For \(x\ne1\),
\[
 F(x)-1=(x-1)\left(1+(x-1)^{h-1}K(x)\right),\qquad
 v_\ell(F(x)-1)=v_\ell(x-1)<\infty .
\]
Indeed the parenthesis is one modulo \(\ell\). The same conclusion holds for any rational function regular over \(\mathbf Z_{(\ell)}\) near one, fixing one with derivative a unit there. It survives any number of such compositions.

If F has the prescribed binary values and its rational output is positive, write \(F(x)=a/d\) in lowest terms. Then \(M\mid a(a-d)\), but both factors are nonzero. Thus **every such rational input other than one fails the strict test**, including inputs of small or odd denominator. This also precludes evaluating all the tensor generators by rationals first and applying F to their rational quotient, whenever those evaluations produce the indicated residues and a positive output. Clearing denominators without reducing cannot improve the product. A successful rational evaluation by this method forces \(x=1\) and hence every original \(r_p=1\) on the modulus, even for the weaker support table. A direct construction of lifts of the projected values which is not a rational specialization of this contact map is outside the argument.

Quantitatively put \(G=\prod_{r_p\ne0}p\) for the support table, and suppose x differs from one. The reduced output satisfies
\[
 G\prod_{\ell\mid M,\ r_\ell=1}
       \ell^{v_\ell(x-1)-1}\ \mid\ a-d.
\]
Consequently each extra seed digit in the rational approximation worsens the lower bound on d at a fixed real accuracy. This argument concerns the order of contact at the seed. It does not preclude a different construction with vanishing derivative modulo each seed prime.

## An effective near-minimal denominator above the barrier

Fix \(0<\eta<1\), use the support table, set \(S=M/G\), and require \(a,d>0\), \(a\ne d\), \((d,M)=1\). Let \(D_M(\eta)\) be the least denominator of a projected lift with
\[
                    0<|a/d-1|\le\eta.
\]
One may also prescribe either sign \(\sigma\in\{1,-1\}\) of the difference. In both cases
\[
 \frac{G}{\eta}\le D_M(\eta) < \frac{G}{\eta}+S H_G,
 \qquad H_G=4^{\omega(G)}+1 .                                      \tag{1}
\]
The lower bound follows from \(G\mid a-d\). For the upper bound choose the first integer t coprime to G with
\[
 t\ge\frac{G/\eta+\sigma G}{S},\qquad
 a=St,\quad d=St-\sigma G .
\]
This pair satisfies all congruences, positivity and the unit condition and is already reduced, since \((St,G)=1\). Every block of \(H_G\) consecutive integers contains an integer coprime to G. Indeed inclusion–exclusion counts at least \(H_G\varphi(G)/G-2^{\omega(G)}>0\) by \(\varphi(G)/G\ge2^{-\omega(G)}\). This proves (1) and gives a terminating construction. For \(\eta=1/K\) with integer \(K>1\) and \(S=1\), the exact minimum is \(KG+1\), since \(G=M>1\) excludes the lower endpoint and the next denominator works with either sign.

For a target \(w\) near one take \(\eta=|w-1|+\varepsilon<1\), choosing the sign toward w. The lower bound in (1) still applies to any nontrivial lift satisfying \(|a/d-w|\le\varepsilon\). The constructed lift satisfies
\[
       0\le\eta-G/d<\eta^2 S H_G/G .
\]
It is therefore within \(\varepsilon\) of w once the last bound is at most \(2\varepsilon\). If \(w=1\) there is no such restriction. With cumulative moduli and finite support, S is eventually fixed and \(H_G=G^{o(1)}\) by the factorial lower bound for a product of distinct primes. For every fixed admissible accuracy the least nontrivial denominator for target w therefore satisfies
\[
      \frac{D_M(w,\varepsilon)}M\longrightarrow
          \frac{1}{S(|w-1|+\varepsilon)}.
\]
In particular, if \(w\ne1\) then even accuracy tending to zero, for example \(G^{-1/2}\), is compatible with \(d=O(M)\) and a unit denominator irrespective of fixed support. If w equals one, convergence with bounded \(d/M\) would force eventual equality under finite support. These are sharp distinctions between the scales in the note.

This construction uses the finite support table on the chosen modulus, obtainable by the F34 gcd on its stated inputs. It supplies no independent bound on S. With \(a-d=\sigma G\), its strict-test product is exactly \(M t\) in absolute value, so the construction reaches the natural allowed scale without crossing into the range which would prove support exclusion.
