# F40. Review of the tower and two refinements

## 1. Audit

The tower proof checks on the stated inputs of F31, F38 and F39. The main-term exponential replacement in the first draft of local40 §5, estimated as \(O_E(q^{-1})\) for \(m\le q/14\), follows as \(O_E(q^{-1/2})\) from \(|a_m|\le 2m\). The latter, sufficient for (4), is already in the revised text.

* The paired summation gives one contribution per unit residue and the exact Gauss multiplier of (1). Centering cancels at nontrivial characters. Projection from r to \(r-1\) collects seven lifts, including every paired lift once. The Hecke recurrence contributes \(-I(a/7^{r-2})\) with coefficient one. The factors \(7\) from the seven lifts and \(1/(7n)\) in the antiderivative cancel before use of the Hecke relation. The centered correction at every residue is \(c_r\) since \(a_7=0\). At \(r=3\) the constant vector can interfere at 1 in the first possible degree, which justifies the extra seed. At \(r\ge4\) the upper bound \(48\cdot7^{r-4}-1<7^{r-2}-1\) excludes this. Evaluating about the lifted cubic root gives the unique minimum valuation because the first surviving order is strictly below \(e_r\).
* I replayed the complete integer computation using Python with assertions on, piping the output to a byte comparison with tower.log. The comparison succeeded. In particular the contribution of nonunit coefficient indices is retained. The largest tail estimate in grid units is at most \(8\cdot2\cdot7000\cdot343\,e^{-80}\cdot6\cdot10^{13}<10^{-12}\). The error budget of the fixed-point recurrence and cosine Taylor range is sufficient. This check uses the exact grid and Gaussian coefficient inputs, and does not independently derive them from the curve.
* The Gauss sums for a pair of conjugate even characters multiply to the **primitive conductor**. All characters in these odd-order groups except the trivial character occur in pairs. Thus the multiplier over all pairs is the square root of the absolute discriminant by conductor-discriminant. The trivial cubic factor at conductor 7 does not occur in the trace-kernel value. The nontrivial cubic pair at that conductor contributes \(18^2\) in the full real field and has valuation zero. For the degree-\(7^{r-1}\) field only the trivial tame part is kept. At the finite places the trace indices multiply the point and volume formulas in compensating positions. Wild norms need not be surjective. The rank-zero invocation concerns the full-order CM constituents over \(\mathbf Q(i)\), which are defined over \(\mathbf Q\), satisfy the maximum endomorphism-ring hypothesis and have nonzero central values by the character calculation. This is the situation of [Burungale–Flach, Theorem 1.2 and Corollary 7](https://arxiv.org/pdf/2206.09874#page=7), with the descent and isogeny argument as in F39. No such invocation is made for E itself.
* The inverse Gauss transform on primitive characters uses \(\overline{\tau_q(\chi)}/q\), with the conjugation on the exponential as well as the character. Orthogonality on **all** even characters is allowed because imprimitive Gauss sums vanish when \(r\ge2\). The result indeed gives two cosine terms for each sign pair, and the constant disappears by the zero Ramanujan sum. The factor \(6/7\) follows from \(c_q(0)/q\). At \(m\le q/14\), equality with the endpoint is impossible since q is odd. The other diagonal is absent. For a unit u, the stationary equation \(u x^2=v\bmod 7^{\lfloor r/2\rfloor}\) has no solutions for nonunit v and at most two lifted roots otherwise. The split into \(7^{\lfloor r/2\rfloor}\) lifts costs at most \(2\sqrt{7q}\) for both parities. The Mellin split gives \(2/A\) in \(H_n\), and \(C_4/\Omega=96RW\) uses analytic order four. There is no implication from the relative products to the absolute limit.

## 2. Exact elementary divisors of both primary groups

The stated tower lengths imply the **full abelian group structures**, using the inherited duality inputs. Write \(L_r=F_r\) or \(K_r\), \(Y_r=\Sha(E/L_r)[7^\infty]\), \(\ell_r=\log_7|Y_r|\), \(b_r=\ell_r-\ell_{r-1}\) for \(r\ge2\) and \(b_1=0\). Here both groups at level one are zero. Solving the recurrence for \(w_t\) gives

\[
\begin{array}{c|cc}
 &r\ {\rm even}&r\ {\rm odd},\ r\ge3\\ \hline
 w_1(r)&(7^{r-1}+25)/8&(7^{r-1}+31)/8\\
 w_2(r)=w_4(r)&(7^{r-1}+1)/8&(7^{r-1}-1)/8\\
 b_r(K)&(7^{r-1}-7)/8&(7^{r-1}-1)/8\\
 b_r(F)&(3\cdot7^{r-1}-5)/8&(3\cdot7^{r-1}-3)/8
\end{array}
\]
The two initial indices and the substitution \(r\mapsto r+2\) verify all formulas. Therefore
\[
        \ell_r\le \frac38\sum_{j=2}^r7^{j-1}
          =\frac{7^r-7}{16}<6\cdot7^{r-2}=e_r.
\]

For the degree-seven step write \(R_r\) and \(C_r\) for restriction and corestriction. Restriction injects since rational points have stayed fixed and \(H^1(C_7,E(L_r))=0\), using the absence of rational 7-torsion. The Cassels–Tate pairing is perfect on the finite 7-primary groups even if other primary groups are infinite. Restriction and corestriction are adjoint, so \(C_r\) is onto. This is the usual functoriality for finite extensions, or follows from [Morgan–Smith, Corollary 4.9](https://arxiv.org/pdf/2206.13403) at sufficiently high finite Selmer levels as in F39. In that argument one takes both paired levels above the exponents of the groups at the two fields. After factoring out the point subspaces the finite Cassels–Tate pairing is perfect at both fields and gives the asserted adjunction.

Choose a generator \(\sigma\) of \(\operatorname{Gal}(L_r/L_1)\), a cyclic 7-group of order \(7^{r-1}\), and put \(T=\sigma-1\). Then \(T^{\ell_r}Y_r=0\). Indeed T is nilpotent modulo 7 by the group order, hence nilpotent on the finite group, and each nonzero image drops in length by at least one. Now
\[
 R_r C_r=\sum_{i=0}^6\sigma^{i7^{r-2}}
          =\Phi_{7^{r-1}}(1+T).
\]
The polynomial on the right is monic of degree \(e_r\), has constant term 7 and is \(T^{e_r}\) modulo 7 by the Frobenius identity. Its leading term therefore acts by zero and \(R_rC_r\) acts as 7 times a polynomial in T of constant term one, an automorphism followed by multiplication by 7. We get
\[
   \boxed{\quad 7Y_r=R_rY_{r-1},\qquad
               \ker C_r=Y_r[7],\qquad
     Y_r\simeq\bigoplus_{j=2}^{r}
       (\mathbf Z/7^{r-j+1}\mathbf Z)^{\,b_j-b_{j-1}}.\quad}       \tag{A}
\]
In fact \(7^uY_r\simeq Y_{r-u}\) by iterated restriction for \(0\le u<r\). Thus the number of cyclic factors of exponent at least \(7^{u+1}\) is \(b_{r-u}\), proving the decomposition. For example \(Y_3(F)\simeq(\mathbf Z/49)^2\oplus(\mathbf Z/7)^{16}\) and \(Y_3(K)\simeq(\mathbf Z/7)^6\). No assumption about the base group away from 7 enters this calculation.

The decomposition can be given on the three tame eigenspaces over \(\mathbf Z_7\) in the full tower. The fixed part under the order-three subgroup is \(Y_r(K)\) by restriction and corestriction since 3 is a unit. The two nontrivial eigenspaces are dual under the perfect pairing by invariance and the inverse relation of their eigencharacters. Consequently each has the formula (A) with increments \(w_2(j)=w_4(j)\) for \(j\ge2\) and initial increment zero.


## 3. One prescribed coset of primitive characters suffices

Write \(q=7^r\), choose \(H=7^h\) with \(1\le h\le r/2\), and let \(Q=q/H\). Fix **any** primitive even \(\chi_0\bmod q\), including a tame-trivial one. Use only the coset
\[
 \mathcal C=\{\chi_0\rho:\rho\bmod Q,\ 
                       \rho|_{\mu_6}=1\},
\]
where \(\mu_6\) denotes the six roots of unity modulo the indicated power of 7. Every character is primitive and even, and the cardinality is \(Q/7\). Define
\[
 S_{\mathcal C}(m)=\frac1{|\mathcal C|}
       \sum_{\chi\in\mathcal C}\chi(m)L(E,\bar\chi,1)/\Omega .
\]
For units \(1\le m\le\sqrt Q/4\),
\[
     S_{\mathcal C}(m)=\frac{a_m}{m\Omega}
                          +O_{E,\epsilon}(\sqrt H\,q^{-1/4+\epsilon}).
                                                               \tag{B}
\]
The estimate is uniform in that coset and H. Thus for the \(K_m\) of local40 §5,
\[
 \frac{C_4}{\Omega}
   =\sum_{\substack{1\le m\le\sqrt Q/4\\7\nmid m}}
            mK_m S_{\mathcal C}(m)
       +O_{E,\epsilon}(\sqrt H\,q^{-1/4+\epsilon}).
                                                               \tag{C}
\]
There is **no** \(7/6\) multiplier for this normalization. Taking \(h=\lfloor(1/2-\delta)r\rfloor\) with fixed \(0<\delta<1/2\) gives \(O(q^{1/2+\delta})\) central values and error \(O_{E,\epsilon,\delta}(q^{-\delta/2+\epsilon})\). For \(\chi_0\) tame-trivial every \(D_r(\chi(3))\) used in (C) is a Galois conjugate of the single value \(D_r(\zeta_{7^{r-1}})\), since the coefficients are rational. This says nothing about recovering conjugates from an approximate complex value.

Here is the proof. By Gauss inversion and orthogonality on the subgroup of characters,
\[
 S_{\mathcal C}(m)=
 \frac1{q\Omega}\sum_{a\bmod q}^{*} I(a/q)
                \sum_{z\in Z}\overline{\chi_0(z)}e(-mza/q),
 \qquad Z=\{\theta(1+Qj):\theta^6=1,\ j\bmod H\}.
                                                               \tag{D}
\]
Indeed after inserting \(\overline{\tau_q(\chi)}\), its summation variable must equal \(ma z\). The subgroup \(1+Q\mathbf Z/q\mathbf Z\) is additive in j since \(Q^2\equiv0\bmod q\), and \(\chi_0(1+Qj)=e(cj/H)\) with \(7\nmid c\) by primitivity.

Use the split in local40 §5 at height
\[
                       t=H q^{-3/2}.
\]
The first series has effective length \(q^{3/2}/H\), the reflected series effective length \(O_E(\sqrt q H)\). On the first side the multipliers are
\[
 \sum_{z\in Z}\overline{\chi_0(z)}
   \left(\mathbf1_{n\equiv mz\bmod q}
         -\tfrac17\mathbf1_{n\equiv mz\bmod q/7}\right).
\]
The second indicator cancels by summing over the last seven lifts, because the primitive character is nontrivial on that kernel. The first coefficient is at most one in modulus and supported on the six progressions \(n\equiv m\theta\bmod Q\). At \(n=m\) it equals one. Replacing the exponential at this index costs \(O_E(mt)\), negligible in (B). For \(\theta=-1\) the first positive index is \(Q-m\). For the other four nontrivial roots one has \(\theta^2\pm\theta+1\equiv0\bmod Q\), whence \(n^2\pm mn+m^2\) is a positive multiple of Q and \(n+m\ge\sqrt Q\). Thus the first off-diagonal contribution per progression is \(O_\epsilon(Q^{-1/4+\epsilon})\). Subsequent terms, and all noncentral terms of the \(\theta=1\) progression, cost altogether
\[
 \ll_\epsilon Q^{-1/2+\epsilon}
       \sum_{k\ge1} k^{-1/2+\epsilon}e^{-2\pi k/\sqrt q}
 \ll_\epsilon \sqrt H\,q^{-1/4+3\epsilon/2}.
\]

On the reflected side first sum over j in (D). This costs H and forces
\[
                        m\theta a+c\equiv0\bmod H.
\]
The remaining restricted sum is
\[
 \sum_{\substack{a\bmod q\\a\equiv-c/(m\theta)\bmod H}}
            e\big((-m\theta a-nN^{-1}/a)/q\big).
\]
Writing \(a=x+7^{r-\lfloor r/2\rfloor}y\) preserves this restriction. The same stationary congruence as in local40 forces \(m\theta a^2\equiv nN^{-1}\bmod7^{\lfloor r/2\rfloor}\), leaving at most two simple lifted roots and the bound \(2\sqrt{7q}\). In particular one must have
\[
                      n\equiv Nc^2/(m\theta)\pmod H .
\]
For each of the six choices of \(\theta\), the sum of \(n^{-1/2+\epsilon}e^{-c_E n/(\sqrt q H)}\) in this progression is at most
\[
 O_{E,\epsilon}\left(1+
             H^{-1/2+\epsilon}q^{1/4+\epsilon/2}\right)
\]
by separating the first term and summing the rest. Multiplication by \(H/\sqrt q\) gives the required result since \(H\le\sqrt q\). Shrink the initial epsilon to absorb the displayed losses. This proves (B). The exponentially small m-tail and absolute summability of \(mK_m\) give (C).

## 4. A smaller random sample with an almost-sure statement

There is a complementary random-sample formula. For fixed \(\delta>0\) take \(\lceil r^{3+\delta}\rceil\) independent, uniformly sampled primitive even characters at each level \(r\ge2\), with replacement. Put
\[
 X_r(\chi)=\frac{L(E,\bar\chi,1)}{\Omega}
              \sum_{\substack{1\le m\le q/14\\7\nmid m}}
                      mK_m\chi(m),
 \qquad \widehat B_r=\text{sample mean of }X_r .
\]
Then
\[
              \sum_{r\ge2}\left|\widehat B_r-C_4/\Omega\right|
                       <\infty\qquad\text{almost surely}.
\]
This does not provide a deterministic sparse sequence or a uniform absolute coefficient estimate.

Indeed \(\mathbf E X_r=B_r\), since the primitive even count is \(6M_r/7\). The second moment of the central values is \(O_E(\log q)\), as follows. Split the Mellin transform symmetrically at \(t=1/(q\sqrt N)\). The resulting central-value formula consists of two sums of the shape
\[
                 \sum_{n\ge1}\frac{a_n}{n}e^{-n/(Aq)}\psi(n)
\]
with factors of modulus one and \(\psi=\chi,\bar\chi\). This also follows from the additive split by summing against \(\chi(a)\), using \(b=-(Na)^{-1}\) and \(|\tau_q(\chi)|=\sqrt q\). For a mean-square upper bound use all characters, losing only a constant proportion. Orthogonality groups the indices by residue. On each progression use Cauchy–Schwarz with exponential weight, whose sum there is \(O_E(1)\). The bound reduces to
\[
                O_E\left(\sum_{n\ge1}|a_n|^2 n^{-2}e^{-n/(Aq)}\right)
                =O_E(1+\log q).
\]
For the final equality, \(y|f(x+iy)|\) is bounded by modular invariance and decay at all cusps. Parseval on the horizontal line \(y=1/X\) gives \(\sum_{n\le X}|a_n|^2\ll_E X^2\). Now sum on dyadic intervals. The m-weights in \(X_r\) have uniformly bounded absolute sum. The sample mean has variance \(O_E(r^{-2-\delta})\), so the expected absolute deviation from \(B_r\) is \(O_E(r^{-1-\delta/2})\). Tonelli and local40 (5) give the claim, with no independence needed between different levels.
