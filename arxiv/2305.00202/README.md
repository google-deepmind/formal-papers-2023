# The Resolvent Kernel on the Discrete Circle and Twisted Cosecant Sums (`arXiv:2305.00202`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of Jay
Jorgenson, Anders Karlsson, and Lejla Smajlović, *The resolvent kernel on the discrete circle and
twisted cosecant sums* (`main.tex`, `arXiv:2305.00202v1`).

## Formalization Notes

Statement discrepancies and omitted side conditions observed in
`main.tex` (*The resolvent kernel on the discrete circle and twisted
cosecant sums*, Jay Jorgenson, Anders Karlsson, and Lejla Smajlović) are documented below with
(1) exact source location, (2) mathematical explanation of the counterexample, (3) compiling Lean 4
disproof theorem(s) satisfying all remaining original hypotheses, and (4) sharp amended theorem(s).

*(Note on minor typographical misprints absorbed into notation: line 646 writes
$e^{-2\pi i \beta b j}$ with a leftover symbol $b$ already removed on lines 636–638; lines 791 and
809 write $F_{3k,3}$ instead of $F_{3k,k}$ in Section 4, Example 10; line 1170 prints $+-$ in place
of $z+\sqrt{z^2-1}$ in the Chebyshev recall; line 1204 repeats 8.949.2. These do not affect the
formal statements.)*

---

### 1. Argument $\cos(2m\beta)$ in twisted generating series Eq. (5) (`line 129`)

1. **Source location**: `main.tex`, Section 1, Eq. (5) (line 129).
2. **Counterexample explanation**: Line 129 prints $\cos(2m\arcsin(y)) - \cos(2m\beta)$ in the denominator instead of $\cos(2m\arcsin(y)) - \cos(2\pi\beta)$ (compare line 254, which correctly has $\cos 2\pi\beta$). At $m = 2$, $\beta = 1/2$, $y = 1/2$, one has $\arcsin(1/2) = \pi/6$ and $\sin^2((j + \frac{1}{2})\pi/2) = \frac{1}{2} > \frac{1}{4}$ for $j \in \{0, 1\}$, so the series converges absolutely to
   $$\frac{2 \cdot \frac{1}{2}}{\sqrt{3}/2}\cdot \frac{\sin(2\pi/3)}{\cos(2\pi/3) - \cos(\pi)} = \frac{2}{\sqrt{3}}\cdot\frac{\sqrt{3}/2}{-1/2 + 1} = 2,$$
   whereas substituting $\cos(2m\beta) = \cos(2) = 2\cos^2(1) - 1 > -1$ gives $\frac{1}{-1/2 - \cos 2} \ne 2$.
3. **Compiling Lean counterexample** (`Papers/arxiv_2305_00202/MainCosecantSecant.lean:828`):
   - `Papers.arxiv_2305_00202.not_generating_series_three_literal` (witness $m = 2$, $\beta = 1/2$, $y = 1/2$).
4. **Sharp amended theorem** (`Papers/arxiv_2305_00202/MainCosecantSecant.lean:774`):
   - `Papers.arxiv_2305_00202.generating_series_three_repaired`, replacing $\cos(2m\beta)$ with $\cos(2\pi\beta)$.

---

### 2. Single-pole exclusion $j \equiv m/4$ when $4 \mid m$ (`line 180`)

1. **Source location**: `main.tex`, Section 1, lines 178–181.
2. **Counterexample explanation**: For $\alpha = 0$ and $4 \mid m$, line 180 states that one needs to exclude only the single residue $j \equiv m/4 \pmod{m}$ from $\{0, \dots, m-1\}$ in Eq. (10). However, $\cos(2j\pi/m) = 0$ holds whenever $2j/m \in \mathbb{Z} + \frac{1}{2}$, which in $\{0, \dots, m-1\}$ has **two** roots: $j = m/4$ and $j = 3m/4$. For example, at $m = 4$ and $j = 3$, $4j = 12 \ne 4$, yet $\cos(2 \cdot 3 \cdot \pi / 4) = \cos(3\pi/2) = 0$, leaving $\sec(3\pi/2)$ undefined.
3. **Compiling Lean counterexample** (`Papers/arxiv_2305_00202/DoubleArgumentEvaluations.lean:146`):
   - `Papers.arxiv_2305_00202.not_cos_two_mul_div_ne_zero_of_single_exclusion` (witness $m = 4$, $j = 3$).
4. **Sharp amended definition and lemma** (`Papers/arxiv_2305_00202/Defs.lean:239, 391`):
   - `Papers.arxiv_2305_00202.cos_two_mul_div_ne_zero` and `Papers.arxiv_2305_00202.untwistedDoubleArgSecSum`, excluding both $4j = m$ and $4j = 3m$.

---

### 3. Binomial coefficients $\binom{n}{j}$ in Corollary 2 (`lines 303 & 313`)

1. **Source location**: `main.tex`, Section 1.1.1, Corollary 2, displayed equations at lines 303 and 313 (Eq. (15)).
2. **Counterexample explanation**: Both recurrence relations arise from multiplying Taylor series $Q_2(s) P(s) = Q_1(s)$ around $s = 0$ and equating coefficients of $s^n$. The coefficient of $s^n$ in the Cauchy product of $\sum a_k s^k$ and $\sum c_k s^k$ is $\sum_{j=0}^n a_{n-j} c_j$, without the binomial coefficients $\binom{n}{j}$ printed in lines 303 and 313 (which would correspond to exponential generating functions).
   - For the twisted recurrence (line 303), at $m = 3$, $r = 0$, $\beta = 1/2$, $n = 2$, the $j = 1$ term picks up $\binom{2}{1} = 2$ instead of $1$, yielding an excess of $\tilde{a}_3(1)\, c_{3,0}(1/2, 1) = 9 \cdot (-11/4) \ne 0$.
   - For the untwisted recurrence (line 313), at $m = 2$, $r = 0$, $n = 2$, the $j = 1$ term picks up $\binom{2}{1} = 2$ instead of $1$, yielding an excess of $a_2(2)\, c_{2,0}(1) = 2 \cdot (-1/8) = -1/4 \ne 0$.
3. **Compiling Lean counterexamples** (`Papers/arxiv_2305_00202/CosecantRecurrences.lean:285, 322`):
   - `Papers.arxiv_2305_00202.not_twistedCosecRecCoeff_recurrence_binom` ($m = 3$, $r = 0$, $\beta = 1/2$, $n = 2$).
   - `Papers.arxiv_2305_00202.not_cosecRecCoeff_recurrence_binom` ($m = 2$, $r = 0$, $n = 2$).
4. **Sharp amended theorems** (`Papers/arxiv_2305_00202/CosecantRecurrences.lean:110, 180`):
   - `Papers.arxiv_2305_00202.twistedCosecRecCoeff_recurrence` and `Papers.arxiv_2305_00202.cosecRecCoeff_recurrence`, giving the exact Cauchy-product recurrences without $\binom{n}{j}$.

---

### 4. Unspecified chirality of primitive third root $\omega$ in Eq. (17) (`line 324`)

1. **Source location**: `main.tex`, Section 1.1.1, Eq. (17) (lines 323–326) and Section 4, Example 10 (lines 785, 793, 800).
2. **Counterexample explanation**: Line 326 defines $\omega$ only as "a primitive third root of unity" without specifying $\omega = e^{2\pi i / 3}$. Under the conjugate choice $\omega = e^{-2\pi i / 3}$, complex conjugation of the true identity (at $k = 1$) forces the sum to equal $3 e^{+i\pi / 3}$, whose imaginary part $+3\sqrt{3}/2$ differs from $\mathrm{Im}(3 e^{-i\pi/3}) = -3\sqrt{3}/2$.
3. **Compiling Lean counterexample** (`Papers/arxiv_2305_00202/CosecantRecurrences.lean:443`):
   - `Papers.arxiv_2305_00202.not_sum_csc_sq_third_root_conj` (witness $k = 1$, $\omega = e^{-2\pi i / 3}$).
4. **Sharp amended theorems** (`Papers/arxiv_2305_00202/CosecantRecurrences.lean:432, 504`):
   - `Papers.arxiv_2305_00202.sum_csc_sq_third_root` and `Papers.arxiv_2305_00202.sum_csc_pow_four_third_root`, proved with $\omega = e^{2\pi i / 3}$.

---

### 5. Missing $(-1)^r$ factor in even-$m$ untwisted secant equality (`line 360`)

1. **Source location**: `main.tex`, Section 1.1.1, Corollary 4 (lines 351–363, line 360).
2. **Counterexample explanation**: Line 360 claims that when $m$ is even, $S_{m,r}(n) = C_{m,r}(n)$. However, shifting the summation index $j \mapsto j + m/2 \pmod{m}$ satisfies $\cos(j\pi/m) = \pm \sin((j + m/2)\pi/m)$ (so the $2n$-th powers agree), while multiplying the twist $e^{2\pi i r j / m}$ by $e^{2\pi i r (m/2) / m} = (-1)^r$. At $m = 2$, $r = 1$, $n = 1$, $S_{2,1}(1) = \frac{1}{2} \sec^2(0) = \frac{1}{2}$, whereas $C_{2,1}(1) = \frac{1}{2} \csc^2(\pi/2)\, e^{\pi i} = -\frac{1}{2}$.
3. **Compiling Lean counterexample** (`Papers/arxiv_2305_00202/CosecantRecurrences.lean:702`):
   - `Papers.arxiv_2305_00202.not_untwistedSecSum_even_eq_untwistedCosecSum` (witness $m = 2$, $r = 1$, $n = 1$).
4. **Sharp amended theorems** (`Papers/arxiv_2305_00202/Defs.lean:605`, `Papers/arxiv_2305_00202/CosecantRecurrences.lean:691`):
   - `Papers.arxiv_2305_00202.untwistedSecSum_of_even_eq_neg_one_pow_mul` and `Papers.arxiv_2305_00202.hasSum_untwistedSec_even`, supplying the exact $(-1)^r$ factor.

---

### 6. Missing `Odd k` parity condition in Eqs. (19)–(20) (`lines 376, 380`) and chirality in `line 941`

1. **Source location**: `main.tex`, Section 1.1.2, Eq. (19) (line 376) and Eq. (20) (line 380); Section 5, Example 14 (lines 937–945).
2. **Counterexample explanation**: Lines 375–382 assert Eqs. (19) and (20) for all integers $k \ge 1$ (only Section 5, line 938 mentions $k$ odd). When $k$ is even:
   - In Eq. (19), $(-1)^{(k-1)/2} \notin \mathbb{R}$, and when $4 \mid k$ the angle $\frac{4j}{3k}\pi$ hits poles $\cos(\pi/2) = 0$.
   - In Eq. (20), at $k = 2$, all denominators $\cos(2j\pi/3)$ are nonzero ($\in \{1, -1/2\}$), yet the sum evaluates to $\frac{1}{6}\cdot 2(1 + 4\omega + 4\omega^2) = \frac{4}{3}(1 + \omega + \omega^2) - 1 = -1 \ne -2 = -k$.
   - Additionally, in line 941 ($\alpha = 1/2$), the RHS factor $e^{-i\pi/3}$ selects $\omega = e^{2\pi i / 3}$ and fails for the conjugate primitive third root $\omega = e^{-2\pi i / 3}$ (already at $k = 1$, where conjugating yields $e^{+i\pi/3} \ne e^{-i\pi/3}$).
3. **Compiling Lean counterexamples** (`Papers/arxiv_2305_00202/DoubleArgumentEvaluations.lean:841, 713`):
   - `Papers.arxiv_2305_00202.not_sum_sec_sq_double_third_root_all` (witness $k = 2$).
   - `Papers.arxiv_2305_00202.not_sum_sec_half_shift_third_root_conj` (witness $k = 1$, $\omega = e^{-2\pi i / 3}$).
4. **Sharp amended theorems** (`Papers/arxiv_2305_00202/DoubleArgumentEvaluations.lean:777, 831, 667`):
   - `Papers.arxiv_2305_00202.sum_sec_double_third_root_odd`, `Papers.arxiv_2305_00202.sum_sec_sq_double_third_root_odd`, and `Papers.arxiv_2305_00202.sum_sec_half_shift_third_root`, assuming `Odd k` and specifying $\omega = e^{2\pi i / 3}$ in the $\alpha = 1/2$ identity.

---

### 7. Real codomain and $\mathbb{Z}/m\mathbb{Z}$-periodicity of $K_{X_m, \chi_\beta}$ (`line 512`)

1. **Source location**: `main.tex`, Section 2.3, Eq. (26) (lines 510–519).
2. **Counterexample explanation**: Line 512 declares the twisted heat kernel as a function $K_{X_m, \chi_\beta} : G_m \times G_m \times \mathbb{R}_{\ge 0} \to \mathbb{R}$ (with domain $G_m = \mathbb{Z}/m\mathbb{Z}$ and codomain $\mathbb{R}$), immediately contradicting the transformation law Eq. (27) $K_{X_m, \chi_\beta}(x + km, y; t) = e^{2\pi i \beta k} K_{X_m, \chi_\beta}(x, y; t)$. At $m = 3$, $\beta = 1/3$, $x = 3$, $y = 0$, $t = 0$, the method-of-images series Eq. (28) gives $K_{X_3, \chi_{1/3}}(3, 0; 0) = e^{2\pi i / 3} \ne 1 = K_{X_3, \chi_{1/3}}(0, 0; 0)$, with imaginary part $\sqrt{3}/2 \ne 0$. Thus $K_{X_m, \chi_\beta}$ is $\mathbb{C}$-valued and lives on the covering $\mathbb{Z} \times \mathbb{Z} \times \mathbb{R}_{\ge 0}$, where it is $\chi_\beta$-equivariant rather than $m\mathbb{Z}$-periodic.
3. **Compiling Lean counterexamples** (`Papers/arxiv_2305_00202/CayleyHeat.lean:534, 544`):
   - `Papers.arxiv_2305_00202.not_twistedHeatKernel_realValued` ($m = 3$, $\beta = 1/3$, $x = 3$, $y = 0$, $t = 0$).
   - `Papers.arxiv_2305_00202.not_twistedHeatKernel_zmod_periodic` ($m = 3$, $\beta = 1/3$, $x = 0$, $y = 0$, $t = 0$).
4. **Sharp amended definitions and theorems** (`Papers/arxiv_2305_00202/CayleyHeat.lean:389, 555, 567`):
   - `Papers.arxiv_2305_00202.twistedHeatKernel : ℕ → ℝ → ℤ → ℤ → ℝ → ℂ` and $\chi_\beta$-equivariance `Papers.arxiv_2305_00202.twistedHeatKernel_add_mul_left` and `Papers.arxiv_2305_00202.twistedHeatKernel_add_mul_right`.

---

### 8. Off-by-one upper summation limit $j = m$ in Eq. (33) (`line 578`)

1. **Source location**: `main.tex`, Section 2.3, Eq. (33) (line 578).
2. **Counterexample explanation**: Line 578 writes $\sum_{j=0}^{m} e^{-\lambda_j t} \psi_j(x) \overline{\psi_j(y)}$ even though there are only $m$ orthonormal eigenfunctions $\{\psi_j\}_{j=0}^{m-1}$ (line 557) and the resolvent formula at line 685 sums over $0 \le j \le m - 1$. At $m = 2$, $\beta = 0$, $x = 0$, $y = 0$, $t = 0$, each summand equals $|\psi_j(0)|^2 = 1/2$, so summing $j = 0, 1, 2$ gives $3/2 \ne 1 = K_{X_2, \chi_0}(0, 0; 0)$.
3. **Compiling Lean counterexample** (`Papers/arxiv_2305_00202/CayleyHeat.lean:719`):
   - `Papers.arxiv_2305_00202.not_twistedHeatKernel_eq_sum_range_succ` (witness $m = 2$, $\beta = 0$, $x = 0$, $y = 0$, $t = 0$).
4. **Sharp amended theorem** (`Papers/arxiv_2305_00202/CayleyHeat.lean:754`):
   - `Papers.arxiv_2305_00202.twistedHeatKernel_eq_spectral`, summing over `Finset.range m` ($0 \le j \le m - 1$).

---

### 9. Binomial coefficients $\binom{n}{j}$ in double-argument recurrence Eq. (48) (`line 850`)

1. **Source location**: `main.tex`, Section 5, Theorem 11, Eq. (48) (line 850).
2. **Counterexample explanation**: Just as in Corollary 2, multiplying the Taylor expansions of $T_m(z) - \cos(2\pi\alpha)$ and $\sum_{n=0}^\infty \tilde{c}_{m,r}(\alpha, n) z^n$ yields an ordinary Cauchy product without binomial weights $\binom{n}{j}$. At $m = 1$, $r = 0$, $\alpha = 0$, $n = 2$, the $j = 1$ term picks up $\binom{2}{1} = 2$ instead of $1$, contributing an extra $t_1(1)\, \tilde{c}_{1,0}(0, 1) = 1 \cdot (-1) = -1 \ne 0$.
3. **Compiling Lean counterexample** (`Papers/arxiv_2305_00202/DoubleArgumentSums.lean:394`):
   - `Papers.arxiv_2305_00202.not_doubleSecRecCoeff_recurrence_binom` (witness $m = 1$, $r = 0$, $\alpha = 0$, $n = 2$).
4. **Sharp amended theorem** (`Papers/arxiv_2305_00202/DoubleArgumentSums.lean:425`):
   - `Papers.arxiv_2305_00202.doubleSecRecCoeff_recurrence`, proving the exact Cauchy-product recurrence without $\binom{n}{j}$.

---

### 10. Omitted $-m/4$ shift in exponential prefactors of $\tilde{h}_{m,r}(z, \beta)$ (`line 885`)

1. **Source location**: `main.tex`, Section 5, Corollary 12 (lines 874–889, displayed equation at line 885).
2. **Counterexample explanation**: Substituting $\alpha = \beta - m/4$ into Theorem 11 (line 839) transforms the denominator $\cos(2\pi\alpha)$ into $\cos(\pi(2\beta - m/2))$ as printed at line 885, **but** also shifts $\alpha$ to $\beta - m/4$ inside the exponential prefactors $e^{-2\pi i \alpha \ell / m}$ and $e^{2\pi i \alpha}$ (multiplying them by $e^{+i\pi\ell/2}$ and $e^{-i\pi m/2}$ respectively). Line 885 leaves $\beta$ unshifted in both exponentials. At $m = 2$, $r = 1$, $\beta = 1/2$, $z = 0$, the unshifted formula yields $\frac{U_0(0) + e^{i\pi} U_0(0)}{T_2(0) - \cos(0)} = \frac{1 - 1}{-1 - 1} = 0$, whereas $\sin(\pi/2) = 1$, $\sin(3\pi/2) = -1$, and $e^{\pi i} = -1$ give $-\tilde{C}_{2,1}(1/2, 1) = -\frac{1}{2}\bigl(\csc(\pi/2)\,e^0 + \csc(3\pi/2)\,e^{i\pi}\bigr) = -\frac{1}{2}(1 + (-1)(-1)) = -1 \ne 0$.
3. **Compiling Lean counterexample** (`Papers/arxiv_2305_00202/DoubleArgumentSums.lean:548`):
   - `Papers.arxiv_2305_00202.not_doubleCosecGenRat_literal` (witness $m = 2$, $r = 1$, $\beta = 1/2$, $z = 0$).
4. **Sharp amended definition and theorem** (`Papers/arxiv_2305_00202/GeneratingDefs.lean:203`, `Papers/arxiv_2305_00202/DoubleArgumentSums.lean:593`):
   - `Papers.arxiv_2305_00202.doubleCosecGenRat` and `Papers.arxiv_2305_00202.hasSum_doubleCosecGenRat`, using `resolventRat m r (β - (m : ℝ) / 4) (z - 1)`.

---

### 11. Pole residue $2/(mz)$ vs $(1 + (-1)^r)/(mz)$ for even $m$ (`lines 912 & 930`)

1. **Source location**: `main.tex`, Section 5, lines 910–913 and Corollary 13 (lines 923–935, displayed equation at line 930).
2. **Counterexample explanation**: For even $m$, excluding $j = 0$ and $j = j_m = m/2$ from $\frac{1}{m}\sum_{j=0}^{m-1} \frac{e^{2\pi i r j/m}}{z + \sin(2\pi j/m)}$ removes $\frac{1}{mz}$ (from $j = 0$) and $\frac{(-1)^r}{mz}$ (from $j = m/2$). When $r$ is odd, these two poles cancel to $0$ rather than $2/(mz)$. At $m = 2$, $r = 1$, the index set $\{1\} \setminus \{1\}$ is empty so $\tilde{C}_{2,1}(1) = 0$ and $F_{2,1}(z - 1, 1/2) = 0$, whereas subtracting $2/(2z) = 1/z$ gives $-1/z$, which diverges as $z \to 0$ instead of converging to $0$.
3. **Compiling Lean counterexample** (`Papers/arxiv_2305_00202/DoubleArgumentEvaluations.lean:324`):
   - `Papers.arxiv_2305_00202.not_doubleCosecGenRatUntwisted_literal` (witness $m = 2$, $r = 1$).
4. **Sharp amended definition and theorems** (`Papers/arxiv_2305_00202/GeneratingDefs.lean:212`, `Papers/arxiv_2305_00202/DoubleArgumentEvaluations.lean:239, 355`):
   - `Papers.arxiv_2305_00202.doubleCosecGenRatUntwisted`, `Papers.arxiv_2305_00202.doubleSineSeries_sub_pole_of_even`, and `Papers.arxiv_2305_00202.hasSum_doubleCosecGenRatUntwisted`, subtracting `(1 + (-1)^r) / (m * z)` for even $m$.

---

### 12. Unhalved twist index $r$ in Section 5, Remark 15 reduction (`line 949`)

1. **Source location**: `main.tex`, Section 5, Remark 15, equation at line 949.
2. **Counterexample explanation**: Line 949 writes $\tilde{C}_{2k,r}(\beta, 2n) = C_{k,r}(\beta, n)\frac{1 + (-1)^r}{2}$. Splitting $\sum_{j=0}^{2k-1}$ into $0 \le j < k$ and $k \le j < 2k$ halves the modulus $2k \mapsto k$ in $\sin(2(j+\beta)\pi/(2k)) = \sin((j+\beta)\pi/k)$ and also halves $r$ in the exponential $e^{2\pi i r j / (2k)} = e^{2\pi i (r/2) j / k}$, yielding $C_{k, r/2}(\beta, n)$ for even $r$ rather than $C_{k, r}(\beta, n)$. At $k = 3$, $r = 2$, $\beta = 1/2$, $n = 1$, $\tilde{C}_{6,2}(1/2, 2) = C_{3,1}(1/2, 1) = \frac{1}{3}(4 + \omega + 4\omega^2)$, whereas $C_{3,2}(1/2, 1) = \frac{1}{3}(4 + \omega^2 + 4\omega) = \overline{C_{3,1}(1/2, 1)}$ ($\omega = e^{2\pi i / 3}$), which differs by $\omega^2 - \omega = -i\sqrt{3} \ne 0$.
3. **Compiling Lean counterexample** (`Papers/arxiv_2305_00202/DoubleArgumentEvaluations.lean:942`):
   - `Papers.arxiv_2305_00202.not_doubleArgCosecSum_two_mul_eq_same_r` (witness $k = 3$, $r = 2$, $\beta = 1/2$, $n = 1$).
4. **Sharp amended theorems** (`Papers/arxiv_2305_00202/DoubleArgumentEvaluations.lean:882, 923`):
   - `Papers.arxiv_2305_00202.doubleArgCosecSum_two_mul_even_exp` and `Papers.arxiv_2305_00202.doubleArgSecSum_two_mul_even_exp`, proving the exact identities with twist index `r / 2`.

---

### 13. Polynomial factor in $L_{X_m}(2, \chi)$ (`line 1027`)

1. **Source location**: `main.tex`, Section 6, Example 17, displayed formula for $L_{X_m}(2, \chi)$ at line 1027.
2. **Counterexample explanation**: Line 1027 prints
   $$L_{X_m}(2, \chi) = -\frac{2}{3\,\overline{\tau(\chi)}} \sum_{r=0}^{m-1} \overline{\chi(r)}\, (r - 2m)(r - m) r (r + m).$$
   Computing $c_{m,r}(1)$ from the untwisted recurrence Eq. (15) at $n = 1$ gives
   $$m c_{m,r}(1) = \frac{-m^4 - 10 m^2 + 11}{180} + \frac{1}{6}\, r(r - m)(r^2 - m r - 2),$$
   whose $r$-dependent quartic factor is $r(r - m)(r^2 - m r - 2)$, **not** $(r - 2m)(r - m)r(r + m) = r(r - m)(r^2 - m r - 2m^2)$ (the constant $-2$ was printed as $-2m^2$, which agrees only when $m = 1$). Since the $r$-independent term vanishes upon summing against $\overline{\chi(r)}$ for any primitive character modulo $m > 1$, the true value is
   $$L_{X_m}(2, \chi) = -\frac{2}{3\,\overline{\tau(\chi)}} \sum_{r=0}^{m-1} \overline{\chi(r)}\, r(r - m)(r^2 - m r - 2).$$
   At $m = 8$ with the even primitive character $\chi_8$, the two sums differ (their difference contains a nonvanishing $2m^2 = 128$ multiple of $\sum \chi_8(r)\, r(r - 8)$).
3. **Compiling Lean counterexample** (`Papers/arxiv_2305_00202/MultiplicativeTwist.lean:469`):
   - `Papers.arxiv_2305_00202.not_spectralL_two_literal` (witness $m = 8$, $\chi = \chi_8$).
4. **Sharp amended lemmas and theorem** (`Papers/arxiv_2305_00202/MultiplicativeTwist.lean:398, 438`):
   - `Papers.arxiv_2305_00202.cosecRecCoeff_one_eq` and `Papers.arxiv_2305_00202.spectralL_two_repaired`.

---

### 14. Power-series index shift in double-argument secant $L$-function Corollary 18 (`lines 1060–1065`)

1. **Source location**: `main.tex`, Section 6, Corollary 18 (lines 1056–1069, equations at lines 1060 and 1065).
2. **Counterexample explanation**: Line 1060 writes $\hat{F}_{m,\chi}(s) = \sum_{n=0}^{\infty} \hat{L}_{X_m}(n, \chi)\, s^n$ starting at $n = 0$, whereas Theorem 11 (line 835) has Taylor series $\tilde{f}_{m,r}(s, 0) = -\sum_{n=0}^{\infty} \tilde{S}_{m,r}(0, n + 1)\, s^n$ whose coefficient of $s^n$ is the $(n + 1)$-st power. At $s = 0$ with $m = 5$ and the primitive even Legendre character $\chi_5 = (\cdot / 5)$, $\hat{L}_{X_5}(0, \chi_5) = \sum_{j=1}^4 \chi_5(j) = 0$, whereas line 1065 gives $\hat{F}_{5, \chi_5}(0) = 20 / \tau(\overline{\chi_5}) \ne 0$.
3. **Compiling Lean counterexample** (`Papers/arxiv_2305_00202/TwistExtensions.lean:261`):
   - `Papers.arxiv_2305_00202.not_doubleArgSecSpectralL_literal` (witness $m = 5$, $\chi_5 = (\cdot/5)$, $s = 0$).
4. **Sharp amended theorems** (`Papers/arxiv_2305_00202/TwistExtensions.lean:139, 171`):
   - `Papers.arxiv_2305_00202.hasSum_doubleArgSpectralL` (indexing coefficients by $n + 1$) and `Papers.arxiv_2305_00202.hasSum_doubleArgSpectralL_mul` (equating $\sum_{n=0}^\infty \hat{L}_{X_m}(n, \chi) s^n = s \hat{F}_{m,\chi}(s)$).

---

### 15. Setting $C_{m,r}(\beta, 0) = 1$ in the Section 7.1 cotangent binomial identity (`line 1100`)

1. **Source location**: `main.tex`, Section 7.1, displayed identity and following sentence at lines 1097–1101.
2. **Counterexample explanation**: Line 1100 asserts that $C_{m,r}(\beta, 0) := 1$ for all $m, r, \beta$. By the definition Eq. (6) at $n = 0$, however, $C_{m,r}(\beta, 0) = \frac{1}{m}\sum_{j=0}^{m-1} e^{2\pi i r j / m}$ equals $1$ when $m \mid r$ and **$0$** when $m \nmid r$. At $m = 3$, $r = 1$, $\beta = 1/2$, $n = 1$, setting $C_{3,1}(1/2, 0) = 1$ makes the RHS of the binomial identity equal $C_{3,1}(1/2, 1) - 1$, whereas $\cot^2 x = \csc^2 x - 1$ gives $\frac{1}{3}\sum_{j=0}^2 \cot^2(\dots) e^{2\pi i j / 3} = C_{3,1}(1/2, 1) - 0$, a discrepancy of $1 \ne 0$.
3. **Compiling Lean counterexample** (`Papers/arxiv_2305_00202/TwistExtensions.lean:338`):
   - `Papers.arxiv_2305_00202.not_twistedCotSum_even_pow_const_one` (witness $m = 3$, $r = 1$, $\beta = 1/2$, $n = 1$).
4. **Sharp amended theorem** (`Papers/arxiv_2305_00202/TwistExtensions.lean:302`):
   - `Papers.arxiv_2305_00202.twistedCotSum_even_pow`, retaining the exact `k = 0` term `twistedCosecSum m r β 0` (which equals `if (m : ℤ) ∣ r then 1 else 0` by `Papers.arxiv_2305_00202.twistedCosecSum_zero_exp`).

## Source & Attribution

- **Title**: *The resolvent kernel on the discrete circle and twisted cosecant sums*
- **Author(s)**: Jay Jorgenson, Anders Karlsson, Lejla Smajlović
- **Copyright**: Copyright © 2023 Jay Jorgenson, Anders Karlsson, Lejla Smajlović (`arXiv:2305.00202v1` preprint, retained under CC BY 4.0; published in 2024 in *Journal of Mathematical Analysis and Applications*).
- **Source**: https://arxiv.org/abs/2305.00202 (`arXiv:2305.00202v1`, 2023); published version: *Journal of Mathematical Analysis and Applications* (2024), DOI: https://doi.org/10.1016/j.jmaa.2024.128454
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Supporting `PaperLib` Modules

General, paper-independent infrastructure resides in `PaperLib`:

- `PaperLib/Combinatorics/WeightedGraph/Cayley.lean`:
  generator-indexed and subset-indexed weighted Cayley graphs on abelian groups, degree and
  regularity formulas, Chung–Yau group-homomorphism coverings, and additive-character eigenfunctions
  on $\ell^2(G; \mathbb{C})$.
- `PaperLib/Analysis/LatticeDifferential/BesselLaplace.lean`:
  complex square-root slit-plane and inverse-hyperbolic identities, Poisson kernel cosine integral,
  and holomorphy and exact complex/real Laplace transforms on $(0, \infty)$ of integer-order
  modified Bessel functions $I_\ell(a t)$ and lattice heat kernels.

## Module Map (`Papers/arxiv_2305_00202/`)

Package modules: [`Papers/arxiv_2305_00202/`](Papers/arxiv_2305_00202/)
(`Papers.arxiv_2305_00202`).

| Module | Source Coverage | Key Results |
|:--- |:--- |:--- |
| `Defs.lean` | §1, §5 (`lines 99–194`) | `remMod`, trigonometric denominator nonvanishing, and twisted/untwisted & double-argument cosecant and secant sums. |
| `GeneratingDefs.lean` | §1, §4–7.3 (`lines 392–398, 1116, 1176–1211`) | Rational generating functions (`resolventRat`, `cosecGenRat`, `secGenRat`, `doubleSecGenRat`, `doubleCosecGenRat`, `doubleCosecGenRatUntwisted`), recurrence coefficients, spectral $L$-functions (`spectralL`, `oddSpectralL`, `doubleArgSpectralL`, `shiftedSpectralL`), and Chebyshev coefficients (`chebTCoeffOne`, `chebUCoeffOne`, `chebTCoeffZero`, `chebUCoeffZero`). |
| `CayleyHeat.lean` | §2 (`lines 434–589`) | Nearest-neighbor Cayley graph $X_m$, $\mathbb{Z} \to \mathbb{Z}/m\mathbb{Z}$ covering (`isCoveringWith_int_circle`), twisted eigenfunctions/eigenvalues (`circleEigenfun`, `circleLaplacianEigenval`), twisted heat kernel (`twistedHeatKernel`) via method of images, $\chi_\beta$-equivariance, discrete heat equation, initial condition, and spectral expansion `twistedHeatKernel_eq_spectral` (+ 3 discrepancy disproofs). |
| `ResolventKernel.lean` | §3–4 (`lines 590–765`) | Resolvent kernel Laplace transform `twistedResolventKernel`, hyperbolic evaluation `twistedResolventKernel_eq_hyp`, spectral identity `twistedResolventKernel_eq_spectral`, Chebyshev rational formula `hypResolvent_eq_chebyshev`, zero-mode subtraction limits as $\beta \to 0$, and $s = 0$ holomorphy. |
| `MainCosecantSecant.lean` | §1, §4 (`lines 99–168, 234–292, 701–766`) | Theorem 1 (`hasSum_cosecGenRat`, `hasSum_cosecGenRatUntwisted`, meromorphy & uniform convergence) and `generating_series_one`–`three` (+ 1 discrepancy disproof). |
| `CosecantRecurrences.lean` | §1, §4 (`lines 293–364, 767–823`) | Linear recurrences `twistedCosecRecCoeff_recurrence` & `cosecRecCoeff_recurrence`, Section 4 Examples 9–10, and secant series `hasSum_secGenRat` & `hasSum_untwistedSec_{odd,even}` (+ 4 discrepancy disproofs). |
| `DoubleArgumentSums.lean` | §5, §7.3 (`lines 824–889, 1194–1212`) | Constant-term Chebyshev formulas, Theorem 11 (`hasSum_doubleSecGenRat`, `meromorphic_doubleSecGenRat`, `doubleSecRecCoeff_recurrence`), and shifted double-argument cosecant series (+ 2 discrepancy disproofs). |
| `DoubleArgumentEvaluations.lean` | §1, §5 (`lines 170–194, 366–385, 898–958`) | Unshifted double-argument cosecant series, Section 1 & 5 cubic-root secant evaluations, and even-power reductions (+ 5 discrepancy disproofs). |
| `MultiplicativeTwist.lean` | §1, §6 (`lines 386–418, 959–1055`) | Gauss sums, generating series `hasSum_spectralLGenRat`, `spectralL_nat_eq`, `spectralL_one_eq`, `spectralL_two_repaired`, and bivariate polynomiality (`exists_mvPolynomial_spectralL`) (+ 1 discrepancy disproof). |
| `TwistExtensions.lean` | §6, §7.1–7.2 (`lines 1056–1147`) | Double-argument secant $L$-function `hasSum_doubleArgSpectralL`, cotangent binomial identity `twistedCotSum_even_pow`, $\beta$-derivative `hasDerivAt_shiftedSpectralL_zero`, and joint intended-domain witnesses modulo `5` and `4` (+ 2 discrepancy disproofs). |

## Verification Commands

```bash
lake build \
  PaperLib.Combinatorics.WeightedGraph.Cayley \
  PaperLib.Analysis.LatticeDifferential.BesselLaplace
lake exe runLinter --no-build \
  PaperLib.Combinatorics.WeightedGraph.Cayley \
  PaperLib.Analysis.LatticeDifferential.BesselLaplace
lake exe module-system Papers.arxiv_2305_00202 \
  PaperLib.Combinatorics.WeightedGraph.Cayley \
  PaperLib.Analysis.LatticeDifferential.BesselLaplace
lake exe axioms --module Papers.arxiv_2305_00202
lake exe axioms --module PaperLib.Combinatorics.WeightedGraph.Cayley
lake exe axioms --module PaperLib.Analysis.LatticeDifferential.BesselLaplace
```
