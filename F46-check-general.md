# F46. Independent check of the three tests and a second arithmetic comparison

## 1. Audit of the integrals

The sign certificate has 416 cells. The rescaled function f on each cell is the unscaled Fourier sum times a fixed positive number. Its sign is the sign of h. The derivative comparisons hold for the Fourier sum. They imply uniqueness and simplicity of the zero in each crossing region, without needing h itself to be monotone throughout the cell. At each zero, multiplication by the positive smooth factor and the strictly increasing parameter change preserve simplicity. The zero brackets from the rational x endpoints are wider than the actual crossings. None of the three tests needs to evaluate a root.

In the arithmetic part of the sign script the coefficient bound can be checked directly. With $M=\lfloor 96/x_0\rfloor\ge96$ the rounding loss in the jth Taylor coefficient is at most
$$
 8x_0 96^j B_0^{-1}\sum_{\ell=1}^M \ell^2
 \le 4x_0 96^j M^3/B_0
 \le 4\cdot96^{10}L^2/B_0 .
$$
This is within the reserve in §2 of the general note. The tail bound for a coefficient follows by writing $e^{-v}=e^{-v/2}e^{-v/2}$, **retaining half an exponential for summation** after absorbing the polynomial. More precisely for $v\ge96$ and $j\le9$,
$$
 (v^j/j!)e^{-v/2}\le (96^j/j!)e^{-48}
$$
since the expression decreases there. This yields $8\cdot8192(96^9/9!)e^{-48}$, which would be too large for a $10^{-12}$ coefficient allowance. One must instead retain a smaller exponential for summation or sum the series with its actual lower endpoint. The corrected bound is given below.

Use $v^j/j!\le 4^j e^{v/4}$. Then $v^j e^{-v}/j!\le 4^j e^{-v/2}e^{-v/4}$. Summing gives $32\cdot8192\cdot4^9 e^{-48}$, smaller than $10^{-9}$. This suffices for both reserves, since the geometric factors from $z\le1/32$ bound the respective coefficient error totals by $2\cdot10^{-9}$ each. For the sharper reserve in the final script, use $v^j/j!\le6^j e^{v/6}$, leaving $e^{-2v/3}e^{-v/6}$. Then
$$
 \sum_{\ell x_0>96} x_0|a_\ell|(\ell x_0)^j e^{-\ell x_0}/j!
 \le 72\cdot8192\cdot6^9 e^{-64}<10^{-12}.
$$
The final inequality follows from $e>27/10$. The early estimate which paid for only one of the two exponential losses has been corrected in the general note and numerical script.

The localized test is inexpensive in the **count** of Fourier coefficients because $n^5$ times the exponential tail is small. The Chebyshev polynomial has large degree. Evaluation by unguarded expansion introduces substantial cancellation. The proof bounds the function before quadrature and does not assume small numerical condition numbers. Similarly the Fourier estimates beyond R depend on the double exponential tail. Extending $|h|\le2$ alone over that tail would give no bound on the integral of a nonconstant polynomial.

The error terms in the three measured values need not have the same sign. The joint inference uses the upper bound 200 on each true value and the individual errors below $2/128$. With $\alpha,\beta$ as in (3) of the general note one can even allow each measured value to be at least $-H_n$, with $H_n\ge0$ and $H_n=o(n^3)$ along a common unbounded sequence. The same argument then gives
$$
 |d_1|\le3(201+H_n)/4,\qquad |d_2|\le201+H_n .
$$
Both errors in the real formula tend to zero, and the integer input is eventually one by the strict gap in (1). For example $H_n=n^2$ is admissible. The assertion with this much slack is still unproved.

## 2. What the signs imply for all higher derivatives

Use $u=a^2$, $v=b^2$ and $M_j=C_{2j}$, so $4<u<9$ and $49<v<64$. The strict Hankel inequalities include
$$
         M_{j+2}-vM_{j+1}>u(M_{j+1}-vM_j)\qquad(j\ge0).
$$
By (1), $M_2-vM_1>5904$. Induction gives
$$
             M_{j+1}>vM_j\quad(j\ge2),\qquad
             C_{2j}>5904\cdot49^{j-2}\quad(j\ge2).                       \tag{7}
$$
The true moments therefore grow strictly from degree four by at least the indicated geometric factor. No assumption that $C_2=0$ was made. The entire series $F(\sqrt x)/x$ has strictly positive coefficients in positive degrees. It is strictly increasing on the whole nonnegative real axis. There is at most one positive real zero of F, and it is simple if present. A negative $C_2$ gives exactly one by growth, and a nonnegative $C_2$ gives none. These facts alone cannot decide whether a zero pair has coalesced at the center. The two-sided alternatives near zero are detailed in F42 general42 §2.

## 3. Independent comparisons using ordinary Euler values

This argument uses (7) and requires no localization or polynomial integration. It gives signed bounds at rational arguments inside absolute convergence.

Take $x_i=(1+1/(4i))^2$ for $i\ge1$. Let $P_k$ denote the value at zero of the polynomial of degree less than k interpolating
$$
                   H(x)=F(\sqrt{x})/x^2
$$
at $x_1,\ldots,x_k$. These data use $L(E,2+1/(4i))$. Write $\xi_k=\sum_{i\le k}1/x_i$. Then
$$
         P_k=\xi_k c_2+c_4+(-1)^{k-1}E_k,\qquad E_k>0,                 \tag{8}
$$
where now $c_j=C_j/j!$. In fact $G(x)=H(x)-c_2/x$ is entire and $G(0)=c_4$. If Q interpolates $1/x$ at the k nodes, then $1-xQ(x)=\prod_{i\le k}(1-x/x_i)$, so $Q(0)=\xi_k$. For G the ordinary real interpolation remainder at zero equals $(-1)^k\prod_i x_i$ times $G^{(k)}(\zeta)/k!$ for some $\zeta\in(0,x_1)$. By (7), all terms of this derivative at positive arguments are nonnegative and the constant is greater than $5904\cdot49^k/(2k+4)!$ after division by $k!$. Thus
$$
 \frac{5904\cdot49^k}{(2k+4)!}<E_k\le
 \mathcal B_k=\frac{8\cdot560000^{80}+6400}{80^4\,3199^k}.            \tag{9}
$$
For the upper estimate take the circle $|x|=80^2$. The Fricke integral gives $|F(z)|\le 4A^{80}80!\sum_{\ell\ge1}\ell^{-80}<8\cdot560000^{80}$ on $|z|=80$. Since $|c_2|<1$, the maximum modulus of G on the circle is bounded by $(8\cdot560000^{80}+6400)/80^4$. Integrating
$$
 \frac{G(x)}x\prod_{i\le k}\frac{-x_i}{x-x_i}
$$
around the circle with the residue factor gives the interpolation error at zero. Each new factor costs at most $2/(6400-2)=1/3199$, proving the bound. The same argument with any integer radius parameter $J\ge2$ replaces $80$ by J, $560000$ by $7000J$, $6400$ by $J^2$ and $3199$ by $(J^2-2)/2$. Taking $J=\max(2,\lfloor k/\log k\rfloor)$ for $k\ge2$ gives $\log E_k\le-2k\log k+2k\log\log k+O(k)$.

Take **even** k and a positive integer S. A single signed comparison on three consecutive interpolation sizes is
$$
                    \max(P_k,P_{k+2})\le\Lambda S\le P_{k+1}.       \tag{10}
$$
The first adjacent pair implies $(\xi_{k+1}-\xi_k)c_2\ge-E_k-E_{k+1}$. The second pair implies $(\xi_{k+2}-\xi_{k+1})c_2\le E_{k+1}+E_{k+2}$. The successive differences exceed $1/2$ and $\xi_j\le j$. Hence
$$
               |c_2|\le4\mathcal B_k,\qquad
               |\Lambda S-c_4|\le(4k+5)\mathcal B_k .               \tag{11}
$$
This works even for unbounded S. In particular (10) with $S=S_k$ for arbitrarily large even k implies full BSD on the marked inputs. Conversely full BSD forces $S_k=1$ for all k and $c_2=0$, $c_4=\Lambda$, so (10) follows for every even k from (8). If desired a common additive relaxation bounded by $\mathcal B_k$ can be made at the two ends, with absolute constants in (11) changed by a fixed factor.

## 4. Explicit finite interval and honest boundary

For every even k from 132 through 370, (10) holds exactly when $S=1$. For a direct check,
$$
 5904\cdot49^{372}10^{1195}>748!,\quad
 8\cdot560000^{80}+6400<80^4\,3199^{132},\quad
 (8\cdot560000^{80}+6400)10^{1299}<80^4\,3199^{500}.
$$
For $132\le j\le372$ the lower bound in (9) exceeds $10^{-1195}$ by monotonicity of the bound, while $|\xi_j c_2+c_4-\Lambda|\le373\cdot10^{-1203}$ by (1). This proves the strict brackets around $\Lambda$ using (8). The upper error is below one, so $2\Lambda$ exceeds the upper bracket. The last integer inequality would make a successful comparison at $k=500$ imply $|c_2|\le4\cdot10^{-1299}$ and $|\Lambda S-c_4|\le2005\cdot10^{-1299}$ by (11). We have not certified such a comparison from (1). The counts of Euler samples are independent of how many terms and digits are required to evaluate each of them.

The pole subtraction in (8) is used in the proof of the bounds only. All three values of P are defined before deciding the pole and before querying S. The true Gram bound, the moment cone and the signed interpolation error are independent of the arithmetic target. They do not guarantee passage of either arithmetic comparison on an unbounded sequence. The input from older notes, in particular the Gaussian formula and exact central vanishing, remains outside the new numerical certificate.
