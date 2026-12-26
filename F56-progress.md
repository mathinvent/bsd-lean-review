# F56 · 25 December 2026

**Full BSD remains open in this project.** The aim is equality of the ranks, finiteness of the Tate–Shafarevich group and the exact leading term for every elliptic curve over the rationals.

## Main comparison

For each X, count points at two height cutoffs to choose a trial rank. It eventually agrees with the true rank for each curve. On the arithmetic side count each element of order at most X exactly once by inclusion and exclusion of its appearances in the kernels. This yields a growing total even for groups supported at extremely sparse primes. Compare it with a signed mean of the analytic readings at a single slowly changing shift. Step 9 proves that an absolute error at most 1/X at arbitrarily large integer cutoffs is equivalent to full BSD. The two directions of the bound can be sought on different sequences.

The lower bound alone forces finiteness because the analytic mean stays bounded, whereas the arithmetic total tends to infinity for any infinite group. That boundedness argument does not prove the lower bound. The upper bound is still needed to force the correct coefficient by this route.

## Alternative tests

* The normalized sum of kernel sizes divided by X squared has limsup zero, one half, or strictly above one. Only zero corresponds to finiteness under the named parity and pairing inputs. No uniform upper bound is proved.
* Giving n weight equal to the reciprocal of the product of its distinct prime factors makes every fixed divisor appear with probability approaching one. The frequency of successful levels then tends to one on success and zero on failure, with the explicit loss scale in Steps 11–13. The threshold tends to zero. This changes the weights from F55.
* The complex direction 2+i distinguishes a wrong analytic order from a real scaling error. A single finite polynomial at each test index suffices for a separate recurrence criterion. It is expensive to evaluate.

## Marked curve

A determinant of at most five rows can certify one prime on the stated depth and transfer assumptions. Uniform witnesses remain missing. The three possible prime slopes are −7/4, −3/4 and negative infinity. Only the first gives analytic rank four on the earlier enclosures. No slope has been selected. Even the right slope leaves the exact constant to prove.

The twelve new reduced rows through 5107 passed all finite congruences. With the inherited grid, transfer and earlier exclusions, the first remaining prime is 5113. These calculations cannot control all later primes.

## Next target

Prove the lower inequality in Step 9 from an independent bound on the signed arithmetic sum for unbounded X. Test the opposite inequality independently. For the marked curve prove the absolute comparison in Step 18, or both prime inequalities of Step 19 followed by equality of the constant. Independently seek determinant nonvanishing beyond the finite interval. The formal verification is partial. See formal/README.md.
