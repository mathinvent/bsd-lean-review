# F42. Review of the cubic comparison and transport of the local coefficient

## 1. The trace argument at 13

At 13 the field used is the **cubic** subfield, of index four in the full cyclotomic field. It is real, cyclic, disjoint from $\mathbf Q(i)$ and totally tamely ramified at 13. Both nonidentity characters have conductor 13. Their conjugate Gauss product is 13, agreeing with the square root of the field discriminant. The relative volume has a denominator 13, independently of the base root number.

The trace-kernel CM argument of F40 local40 §4 needs the two twisted central values. The positive product proves both are nonzero. Over $\mathbf Q(i)$ the order-three multiplicity representation still has commuting ring $\mathbf Z[i,\zeta_3]$. Multiplication by i identifies the quadratic self-twist and the base-changed value is the square of the rational-field product. All individual Hecke factors are regular at 1, so the nonzero product gives the Serre–Tate nonvanishing required by [Burungale–Flach, Theorem 1.2 and Corollary 7](https://arxiv.org/pdf/2206.09874#page=7). The application avoids any positive-rank BSD input.

There is an independent check on torsion. Any nonzero point of order 13 over the real cubic field and its i-multiple would be independent by complex conjugation. The Weil pairing would place $\mu_{13}$ in a degree-six extension of the rationals, impossible. Torsion of order prime to 13 descends by unramifiedness and total ramification. The absence of rational 3-torsion uses additive reduction and rational 2-torsion at 5. Thus the global norm quotient has order $3^r$. One cannot substitute the exponent four from F40 before knowing r. No local index at 13 has to be trivial. The kernel and cokernel count of F39 local39 §4 gives the factor $\prod I_v$ on the auxiliary group side. The volume formula supplies the same factor, yielding $P_{13}=3^r(c_F/c_{\mathbf Q})\#J_F$. Since restriction is injective and corestriction after restriction is multiplication by three, the whole base subgroup killed by three contributes to $J_F$. This proves the claimed divisibility without assuming finiteness of the base group.

## 2. Sign, integral and rounding checks

Choose b with $Nab\equiv-1\bmod q$. The matrix
$$
 \gamma=\begin{pmatrix}(1+Nab)/q&a\\Nb&q\end{pmatrix}
$$
has determinant one and belongs to $\Gamma_0(N)$. For $w_N=\left(\begin{smallmatrix}0&-1\\N&0\end{smallmatrix}\right)$, the map $\gamma w_N$ takes $z'=b/q+iu$ to $a/q+i/(Nq^2u)$. The weight-two differential transforms by the Fricke eigenvalue $-\eta$. The lower integral runs from infinite u down to $1/(q\sqrt N)$, reversing orientation and leaving the sign $+\eta$ in local42 (5). On the upper pieces all expansions are absolutely convergent. This derivation never uses absolute convergence of the Dirichlet series directly at 1.

At 13 we have $N\equiv8$ and $b=-5/a\bmod13$. The classes for the generator 2 are
$$
  \{1,5,8,12\},\quad \{2,3,10,11\},\quad \{4,6,7,9\}.
$$
The map b fixes the first class as a set and exchanges the other two. Negative sign therefore forces $X_0=0$, $X_2=-X_1$ and $P_{13}=3 X_1^2$. In (5) the $X_1$ multiplier is exactly $2(c_2+c_3-c_4-c_6)$. This gives a check on the three-class implementation. Multiplying the stored millionth bounds for $P_{13}/81$ by 81 gives
$$
 [14699964888,14700035115]/10^6,\qquad
 [58799859552,58800140460]/10^6 .
$$
Only after using the independent integrality from §1 can the exact answers be identified as 14700 and 58800. Each interval alone excludes a multiple of 81. The second model has parameter $-4$ times the first positive one, hence identical coefficients and half the full real period. Its product must be four times as large. The same ratio checks the exceptional pairs at 7.

The certificate bounds both finite rounding and infinite truncation for all cubic integrals used here. The two conservative bounds on a residue sum from local42 (6) are $38515/10^{12}$ and $152230/10^{12}$. The 13 calculation remains separated despite the smaller period. All terms use directed integer operations. The proof of the interval algorithm and its implementation are outside the Lean calculation. This review supplies no certificate for an identity between the absolute fourth derivative and an arithmetic regulator.

## 3. The surviving twist and the local function

Work over $K=\mathbf Q(i)$, write $a=1+i$ and put $D'=-4D$. The map
$$
 \delta_a:E_D\longrightarrow E_{D'},\qquad
              (x,y)\longmapsto(a^2x,a^3y)
$$
is a K-isomorphism since $a^4=-4$, with $\delta_a^*\omega'=a^{-1}\omega$. It respects Gaussian multiplication. Thus the K-Hecke character, conductor and finite character in tame42 are identical. For a primitive conductor generator use $R'=\delta_a R$. With this choice each summand in tame42 (1) is multiplied by $a^5/a^4=a$. Hence
$$
                       H'(\delta_a P)=aH(P).
$$
The rational 2-isogeny is $\phi=\delta_a\circ[a]$, with affine formula
$$
 \phi(x,y)=(x-D/x,\ y(1+D/x^2)).
$$
Indeed the addition slope for $P+[i]P$ is $(1-i)y/(2x)$, giving the displayed first coordinate after scaling, and the invariant differential pulls back unchanged. One must avoid using $\phi R$ as a primitive conductor point, since $a$ divides the conductor.

Use $\phi U_q$ for the auxiliary points. They remain primitive because the auxiliary ideals are prime to 2. Write $A_S^S$ for the full weighted sum of tame42 §4 and use primes for the corresponding data on $E_{D'}$. Changing variables $x_q\mapsto ax_q$ in the scaled sum replaces each weight by $\lambda_q(x_q)-\lambda_q(a)$. Every proper-weight sum is zero by the translation argument of tame42 §4. Consequently
$$
                         (A_S^S)'=a\, A_S^S
$$
in the residue field. The factor is a unit at every coefficient prime in F41 Step 9. Thus the two models have exactly the same zero condition even at the level of the explicit weighted torsion sum. Moving between them cannot remove cancellation. This calculation uses only proper-weight vanishing, with no hypothesis on the full-weight value, on the base Selmer dimension or on the leading coefficient.
