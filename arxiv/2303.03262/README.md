# The Mathematical Foundations of the Asymptotic Iteration Method

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Davide Batic and Marek Nowakowski, *The mathematical foundations of the
asymptotic iteration method*, `arXiv:2303.03262v1` (`arXiv:2303.03262`,
https://arxiv.org/abs/2303.03262; *Mathematical Methods in the Applied Sciences*, 2023, 1–17,
DOI: https://doi.org/10.1002/mma.9154).

## Formalization Notes

This document records mathematical statement discrepancies and formalization notes encountered
while formalizing the compiled LaTeX source `main.tex` of Davide
Batic and Marek Nowakowski, *The mathematical foundations of the asymptotic iteration method*
(`arXiv:2303.03262v1`, `arXiv:2303.03262`, *Mathematical Methods in the Applied Sciences*, 2023,
1–17, DOI `10.1002/mma.9154`).

For each item below, the formalization in `namespace Papers.arxiv_2303_03262` proves under
standard Lean axioms both an explicit counterexample on genuine smooth ODE or nonvanishing
recurrence carriers under the paper's standing assumptions and the corresponding sharp repaired
theorem.

---

### 1. Section I — Derivative Formula, General Solution, and Operator Factorization (`AIMRecurrence.lean`)

1. **Index threshold in Eq. (8) (`main.tex` line 118)**:
   - *Compiled statement*: Under the termination condition Eq. (7) ($s_n(x)/\lambda_n(x) =
     \alpha(x)$ for all $n \ge N$), Eq. (8) states the derivative representation
     $y^{(n+1)}(x) = C_1 \lambda_{n-1}(x) \exp\!\left(\int^x [\lambda_0(t) + \alpha(t)]\,dt\right)$
     for all $n \ge N$.
   - *Formalization note*: Deriving Eq. (8) from the ratio identity Eq. (5) requires both
     $s_n/\lambda_n = \alpha$ and $s_{n-1}/\lambda_{n-1} = \alpha$, which holds in general for
     $n \ge N + 1$ rather than at the boundary index $n = N$ when $s_{N-1}/\lambda_{N-1} \neq
     \alpha$.
   - *Counterexample & amended theorem*: On $I = (0, \infty)$ with $\lambda_0(x) = -1/x$,
     $s_0(x) = 4/x^2$, $\alpha(x) = -2/x$, and smooth solution $y(x) = x^2 + 1/x^2$, termination
     holds at $N = 1$ ($s_m/\lambda_m = \alpha$ for all $m \ge 1$), yet at $n = N = 1$ and $x = 1$
     the logarithmic derivative $y'''(1)/y''(1) = -3$ differs from
     $\lambda_0'(1)/\lambda_0(1) + \lambda_0(1) + \alpha(1) = -4$
     (`aim_erratum_y1n_counterexample`; see also `aim_authentic_termination_witness`). The formula
     holds for all $n \ge N + 1$ (`aim_termination_y1n`, `aim_termination_deriv_eq`).

2. **Inner integral exponent in Eq. (9) (`main.tex` line 121)**:
   - *Compiled statement*: Eq. (9) writes the inner exponential integrand of the general
     solution as $\lambda_0(t) + \alpha(t)$, asserting on lines 123–126 that Eq. (9) solves
     $y'' = \lambda_0 y' + s_0 y$ if and only if $\alpha$ satisfies the Riccati equation
     $\alpha' = \alpha^2 + \lambda_0 \alpha - s_0$ (Eq. (10)).
   - *Formalization note*: Substituting $y = \exp(-\int \alpha)\,u$ into $y'' - \lambda_0 y' -
     s_0 y = 0$ when $\alpha' = \alpha^2 + \lambda_0 \alpha - s_0$ yields $u'' - (\lambda_0 +
     2\alpha) u' = 0$, so the inner integrand is $\lambda_0(t) + 2\alpha(t)$ rather than
     $\lambda_0(t) + \alpha(t)$.
   - *Counterexample & amended theorem*: For $\lambda_0 \equiv 1$ ($\lambda_0 \neq 0$),
     $s_0 \equiv 2$, and constant Riccati solution $\alpha \equiv 1$ with $x_0 = 0, C_1 = 1,
     C_2 = 0$, the Eq. (9) integrand $\lambda_0 + \alpha = 2$ produces
     $y(x) = e^{-x}\int_0^x e^{2\tau}\,d\tau = \sinh x$, for which $y''(0) = 0 \neq 1 =
     \lambda_0(0) y'(0) + s_0(0) y(0)$ (`aim_erratum_gs_counterexample`). With inner integrand
     $\lambda_0 + 2\alpha$, exact equivalence with the Riccati equation holds
     (`aim_general_solution_of_riccati`, `aim_general_solution_riccati_iff`).

3. **Order of non-commuting differential factors in Eq. (11) (`main.tex` line 129)**:
   - *Compiled statement*: Eq. (11) (line 129) writes the second-order operator factorization as
     $(\frac{d}{dx} + \alpha(x))(\frac{d}{dx} + \beta(x)) y = 0$ with $\beta = -\lambda_0 - \alpha$.
   - *Formalization note*: Expanding $(\frac{d}{dx} + \alpha)(\frac{d}{dx} + \beta) y$ contributes
     $\beta' y = (-\lambda_0' - \alpha') y$, which differs from $-s_0 y$ by $-\lambda_0' y$
     whenever $\lambda_0' \neq 0$; reversing the factor order to
     $(\frac{d}{dx} + \beta)(\frac{d}{dx} + \alpha) y$ contributes $\alpha' + \beta \alpha = -s_0$.
   - *Counterexample & amended theorem*: On $I = (0, \infty)$ with $\lambda_0(x) = x$
     ($\lambda_0 \neq 0$ on $I$), $s_0 \equiv 0$, Riccati solution $\alpha \equiv 0$, and ODE
     solution $y \equiv 1$, at $x = 1 \in I$ we have $(\frac{d}{dx} + \alpha)(\frac{d}{dx} +
     \beta) y(1) = -1 \neq 0 = y''(1) - \lambda_0(1) y'(1) - s_0(1) y(1)$
     (`aim_erratum_factorization_counterexample`), whereas the reversed factorization
     $(\frac{d}{dx} + \beta)(\frac{d}{dx} + \alpha) y = y'' - \lambda_0 y' - s_0 y$ holds
     identically whenever $\alpha$ solves Eq. (10) (`aim_operator_factorization`).

---

### 2. Section III — Continued-Fraction Termination Remark and `q_2` Display (`ContinuedFractionLink.lean`)

1. **Non-terminating solution branch under $q_N \equiv 0$ (`main.tex` lines 269–272)**:
   - *Compiled statement*: Remark 1 asserts that if $q_N(x) = 0$ for all $x \in I$ for some
     $N \ge 1$, then Eq. (37) ($\varphi_n = q_n / (p_n + \varphi_{n+1})$) induces
     termination so that $\alpha(x) = \varphi_0(x)$ equals the finite continued fraction of depth
     $N - 1$.
   - *Formalization note*: At $n = N$, the three-term ODE Eq. (31) reads $y^{(N+2)} = p_N
     y^{(N+1)}$. Along any solution branch with $y^{(N+1)} \neq 0$, one has $\varphi_{N+1} =
     -y^{(N+2)}/y^{(N+1)} = -p_N$, making the denominator $p_N + \varphi_{N+1}$ vanish alongside
     $q_N = 0$ (`0 / 0`), so $\varphi_N = -y^{(N+1)}/y^{(N)}$ need not vanish. Termination of
     $\varphi_0 = -y'/y$ occurs specifically on the polynomial-type solution branch satisfying
     $y^{(N+1)}(x_0) = 0$ (while the algebraic continued-fraction approximants $C_n = s_n/\lambda_n$
     stabilize unconditionally once $q_N = 0$). In addition, Eq. (30) (line 235) prints a stray
     factor $y''$ in the displayed formula for $q_2$, which is absent in the general recurrence
     Eq. (33) on line 244.
   - *Counterexample & amended theorem*: On $I = (0, \infty)$ with $\lambda_0(x) = 1 + 1/x$ and
     $s_0(x) = -1/x$, one has $p_1 \equiv 1$ and $q_1 \equiv 0$; the smooth solution $y_2(x) = e^x$
     has $y_2^{(n)}(x) > 0$ for all $n$ and $\varphi_0(x) = -1 \neq (-1/x)/(1 + 1/x) =
     q_0(x)/p_0(x)$ everywhere on $I$ (`aim_erratum_termination_phi_counterexample`), whereas the
     companion branch $y_1(x) = x + 1$ satisfies $y_1'' = 0$ and $\varphi_0 = q_0 / p_0 = s_1 /
     \lambda_1$ (`aim_cf_termination_witness`, `aim_phi_termination_of_q_eq_zero`).

---

### 3. Section IV — Theorems IV.2, IV.3, and IV.4 (`ContinuedFractionCriteria.lean`)

1. **Equivalence scaling factor and positivity of $q_n$ in Theorem IV.2 (`main.tex` lines 389–454)**:
   - *Compiled statement*: Assuming $p_n(x) > 0$ and $q_n(x) \neq 0$, Theorem IV.2 states that the
     continued fraction $K_{n=0}^\infty(q_n(x)/p_n(x))$ converges pointwise if and only if
     $\sum_{n=0}^\infty p_n(x)$ diverges, setting $\gamma_{n-1} = 1/q_n$ on line 401 to write
     $K(q_n/p_n) \approx q_0 K(1/p_n)$ on line 403.
   - *Formalization note*: An equivalence transformation turning every partial numerator $\gamma_{n-1}
     \gamma_n q_n$ ($n \ge 1$) into $1$ satisfies the coupled recursion $\gamma_{-1} = 1$,
     $\gamma_0 = 1$, and $\gamma_{n-1}\gamma_n = 1/q_n$, which multiplies $p_n$ by the recursive
     scale factor $\sigma_n = \gamma_n$ (`GenContFract.simpScale`), and the alternating-series
     monotonicity argument on lines 414–421 requires $q_n > 0$ for $n \ge 1$. Without $q_n > 0$ and
     the scale factor $\sigma_n$, $\sum p_n = \infty$ is neither sufficient nor necessary.
   - *Counterexamples & amended theorems*:
     - For negative $q_n$, the smooth constant-coefficient AIM ODE $\lambda_0 \equiv 1$,
       $s_0 \equiv -2$ has $p_n \equiv 1 > 0$ ($\sum p_n = \infty$), $q_n \equiv -2 \neq 0$, and
       $\lambda_n \neq 0$, yet $C_n = s_n/\lambda_n$ oscillates without converging
       (`theorem_4_2_erratum_aim_ode_counterexample`).
     - Even for $p_n > 0$ and $q_n > 0$, $p_n = 1$ with $q_0 = 1, q_{k+1} = 4^{2k+1}$ has
       $\sum p_n = \infty$ while $C_n$ diverges (`theorem_4_2_erratum_pos_q_divergent_counterexample`),
       and $p_n = 2^{-n}$ with $q_0 = 1, q_{k+1} = 4^{-(2k+1)}$ has $\sum p_n < \infty$ while $C_n$
       converges (`theorem_4_2_erratum_pos_q_convergent_counterexample`).
     - For $p_n > 0$ and $q_n > 0$, $C_n$ converges if and only if the scaled series
       $\sum \sigma_n p_n$ diverges (`theorem_4_2_repaired_pos`, `theorem_4_2_repaired_aim`), which
       reduces to $\sum p_n = \infty$ when $q_n = c > 0$ is constant (`theorem_4_2_repaired_const_q`).

2. **Initial-value hypothesis and limit sign in Theorem IV.3 (`main.tex` lines 464–527)**:
   - *Compiled statement*: Theorem IV.3 assumes a minimal solution $\psi_n$ of
     $\mathfrak{x}_n - p_n \mathfrak{x}_{n-1} - q_n \mathfrak{x}_{n-2} = 0$ (Eq. (87)) with
     $\psi_{-1}(x) \neq 0$ (line 469), normalizes $\psi_{-2}(x) = 1$ in the proof (line 500), and
     states on lines 522–525 that $K(a_n/-b_n)$ and $K(a_n/b_n)$ share the same limit so that
     $\lim_{n\to\infty} C_n(x) = \psi_{-1}(x)$ (also summarized on line 156 and line 528).
   - *Formalization note*: Normalizing $\psi_{-2} = 1$ requires $\psi_{-2} \neq 0$ (i.e.,
     $\psi(0) \neq 0$ in `0`-based indexing $x_{n+2} = p_n x_{n+1} + q_n x_n$), whereas
     $\psi_{-2} = 0$ forces $\psi$ to be proportional to the denominator continuant $B_n$, for
     which $C_n$ diverges. Moreover, negating all partial denominators negates every approximant
     ($C_n(-p, q) = -C_n(p, q)$, `aimApprox_neg_left`), and in Eqs. (95)–(97) the
     continuants of Eq. (87) already satisfy $A_n / B_n \to -(\psi_{-1}/\psi_{-2})$
     (`-(ψ 1 / ψ 0)` in `0`-based indexing).
   - *Counterexamples & amended theorems*:
     - For $p_0 = 1, p_1 = 3/2, p_{n+2} = 5/2$ and $q_n \equiv -1$, the denominator continuant
       $\psi = B$ is a minimal solution with $\psi(0) = 0$ ($\psi_{-2} = 0$) and $\psi(1) = 1 \neq
       0$ ($\psi_{-1} \neq 0$), while $C_n = -1/3 - \frac{2}{3} 4^n \to -\infty$
       (`theorem_4_3_erratum_psi_minus_one_counterexample`).
     - On the smooth golden-ratio AIM ODE $\lambda_0 \equiv 1, s_0 \equiv 1$ ($p_n \equiv 1,
       q_n \equiv 1$), the minimal solution normalized by $\psi(0) = 1$ is $\psi(n) =
       ((1 - \sqrt{5})/2)^n$ with $\psi(1) = (1 - \sqrt{5})/2 < 0$, whereas $C_n = s_n/\lambda_n
       \to (\sqrt{5} - 1)/2 = -\psi(1) \neq \psi(1)$ and $K(1/-1) \to -(\sqrt{5} - 1)/2$
       (`theorem_4_3_erratum_sign_counterexample`).
     - Under $\psi(0) \neq 0$, $B_n$ is eventually nonzero and $C_n \to -(\psi(1)/\psi(0))$
       (`theorem_4_3_repaired_pincherle`, `theorem_4_3_converse_pincherle`,
       `theorem_4_3_repaired_aim`).

3. **Unscaled reduction on $\mathfrak{K} = \{x \in I \mid p_n(x) \ge 1\}$ in Theorem IV.4 (`main.tex` lines 726–755)**:
   - *Compiled statement*: Theorem IV.4 states that $p_n(x) \ge 1$ for all $n$ implies the AIM
     difference condition $\lim_{n\to\infty} [C_n(x) - C_{n-1}(x)] = 0$, invoking the unscaled
     equivalence between $K(q_n/p_n)$ and $K(1/p_n)$ from Theorem IV.2 on line 730.
   - *Formalization note*: Because $K(q_n/p_n)$ is not equivalent to $q_0 K(1/p_n)$ for general
     $q_n$, $p_n \ge 1$ alone does not force $C_{n+1} - C_n \to 0$; the proof's quadratic bound
     $B_n B_{n-1} \ge \sum_{k=0}^n p_k$ holds when $q_n = 1$, and for general $q_n$ convergence and
     $C_{n+1} - C_n \to 0$ hold under Pringsheim dominance $|q_n| + 1 \le |p_n|$.
   - *Counterexamples & amended theorems*: Both the smooth AIM ODE $\lambda_0 \equiv 1,
     s_0 \equiv -2$ ($p_n \equiv 1, q_n \equiv -2$) and the positive sequence $p_n \equiv 1$,
     $q_0 = 1, q_{k+1} = 4^{2k+1}$ satisfy $p_n \ge 1$ while $C_{n+1} - C_n \not\to 0$
     (`theorem_4_4_erratum_aim_ode_counterexample`, `theorem_4_4_erratum_pos_q_counterexample`).
     The amended criteria are proved in `theorem_4_4_repaired_unit_q`,
     `theorem_4_4_repaired_unit_q_aim`, `theorem_4_4_repaired_pringsheim`, and
     `theorem_4_4_repaired_pringsheim_aim`.

---

### 4. Section IV — Normalized Gauge Substitution and Cases 1–3 (`MinimalSolutionCriteria.lean`)

1. **Gauge sign, product index shift, and normalized parameter sign in Eqs. (101)–(104) (`main.tex` lines 530–547)**:
   - *Compiled statement*: Eq. (101) sets $\mathfrak{x}_n = (-1/2)^{n-1} (\prod_{j=n_0}^{n-2}
     p_j) \mathfrak{y}_n$ and states that Eq. (87) transforms into $\mathfrak{y}_n -
     2\mathfrak{y}_{n+1} + \frac{4 q_n}{p_{n-1} p_n} \mathfrak{y}_{n+2} = 0$ (Eq. (102)), with
     $q(x) = \lim_{n\to\infty} \frac{4 q_n}{p_{n-1} p_n}$ and $r_\pm = 1 \pm \sqrt{1 - q(x)}$.
   - *Formalization note*: In `0`-based indexing $x_{n+2} = p_n x_{n+1} + q_n x_n$ (shifting the
     recurrence index in Eq. (87) by $2$), eliminating the first-order coefficient to $+2$
     uses the positive shifted gauge $G_n = (1/2)^n \prod_{j=n_0}^{n-1} p_{j-1}$ (`aimNormGauge`)
     and places the normalized parameter on $Y_n$ rather than $Y_{n+2}$ with a minus sign:
     $Y_{n+2} = 2 Y_{n+1} - c_n Y_n$ where $c_n = -4 q_n / (p_{n-1} p_n)$ (`aimNormParam`). Under
     the printed $+4 q_n / (p_{n-1} p_n)$ sign, the golden-ratio ODE $p_n \equiv 1, q_n \equiv 1$
     gives $q(x) = +4 > 1$ (complex roots $1 \pm i\sqrt{3}$), whereas its true normalized parameter
     is $\tilde{q} = -4 < 1$ with real roots $1 \pm \sqrt{5}$.
   - *Counterexample & amended theorem*: Verified on $\lambda_0 \equiv 1, s_0 \equiv 1$ and
     non-constant $p$ in `erratum_kk_substitution_counterexample`, with exact gauge equivalence
     and minimal-solution preservation proved in `aimNormGauge_isOrderTwoSolFrom_iff` and
     `aimNormGauge_preserves_minimal`.

2. **Nonvanishing $\tilde{q} \neq 0$ and branch signs in Case 1(b)–(c) (`main.tex` lines 579–607)**:
   - *Compiled statement*: Case 1 assumes $\tilde{q}(x) < 1$ and states power asymptotics
     $r_\pm^n [1 + o(1)]$ under $\sum |a_n| < \infty$ (Case 1(b)) and product asymptotics
     $\prod [1 \mp \sqrt{1 - \tilde{q}} \pm \frac{a_j}{2\sqrt{1 - \tilde{q}}}][1 + o(1)]$ for
     $\mathfrak{x}_{\pm,n}$ under $\sum |a_n|^2 < \infty$ (Case 1(c), line 605), concluding that
     $\mathfrak{x}_{-,n}$ is minimal.
   - *Formalization note*: When $\tilde{q} = 0$, the subdominant characteristic root
     $r_- = 1 - \sqrt{1 - 0} = 0$ vanishes, so division by $r_-^n$ or by the perturbed product
     around $r_- = 0$ degenerates even when $q_n \neq 0$ for all $n$; both Case 1(b) and Case 1(c)
     require $\tilde{q} \neq 0$ (while Case 1(a) holds for all $\tilde{q} < 1$). In addition, line
     605 swaps $\mp$ and $\pm$, assigning the dominant root $1 + \sqrt{1 - \tilde{q}}$ to the
     branch $\mathfrak{x}_{-,n}$ claimed to be minimal.
   - *Counterexamples & amended theorems*: Refuted for $\tilde{q} = 3/4$ ($p \equiv 4, q \equiv
     -3$) in `case_1c_erratum_counterexample` and for $\tilde{q} = 0$ ($p \equiv 1, q_n = 2^{-n}$
     and $q_n = 1/(n+1)$, all with $q_n \neq 0$) in `case_1_erratum_qTilde_zero_counterexample`;
     repaired for $\tilde{q} < 1, \tilde{q} \neq 0$ in `case_1b_ell1`, `case_1b_aim`,
     `case_1c_repaired_ell2`, and `case_1c_aim` (with `case_1a_poincare_perron` and `case_1a_aim`
     covering all $\tilde{q} < 1$).

3. **Oscillatory non-existence of minimal solutions in Case 3 (`main.tex` lines 616–628)**:
   - *Compiled statement*: For $\tilde{q}(x) > 1$ with bounded variation
     $\sum_{n=n_0}^\infty |a_{n+1}(x) - a_n(x)| < \infty$, line 628 concludes that a minimal
     solution can be extracted from the complex-conjugate product basis Eq. (119).
   - *Formalization note*: When $\tilde{q} > 1$, the characteristic roots $1 \pm i\sqrt{c_n - 1}$
     are non-real complex conjugates of equal modulus $\sqrt{c_n} > 1$ (with purely imaginary
     square root $\Re\sqrt{1 - c_n} = 0$). Every nontrivial real solution is an oscillatory linear
     combination of cosine and sine phase sums of comparable amplitude envelope, so neither the
     real nor the complex recurrence admits a minimal solution when $q_n \neq 0$ for all $n$.
   - *Counterexamples & amended theorems*: Proved in general in `case_3_not_exists_minimal`, with
     trigonometric polar basis asymptotics in `case_3_bounded_variation_basis`, and instantiated on
     both the smooth AIM ODE $\lambda_0 \equiv 1, s_0 \equiv -1$ ($\tilde{q} = 4$) and the
     non-constant bounded-variation system $p \equiv 1, q_n = -1/2 - 1/(n+4)$ ($\tilde{q} = 2$) in
     `case_3_erratum_aim_ode_counterexample` and `case_3_erratum_nonconst_counterexample`.

---

### 5. Section IV — Case 4(a)–(b) Kreuser–Perron Power-Growth Criteria (`KreuserPerronCriteria.lean`)

1. **Dominant sign and subdominant exponent in Case 4(a) (`main.tex` lines 636–642)**:
   - *Compiled statement*: For $\mathfrak{x}_n - p_n \mathfrak{x}_{n-1} - q_n \mathfrak{x}_{n-2}
     = 0$ with $p_n \approx a n^\sigma$, $q_n \approx b n^\tau$ ($a b \neq 0$), and $\sigma >
     \tau / 2$, lines 639–640 state ratio asymptotics $\mathfrak{x}_{-,n+1}/\mathfrak{x}_{-,n} \sim
     -a n^\sigma$ and $\mathfrak{x}_{+,n+1}/\mathfrak{x}_{+,n} \sim -(b/a) n^{\sigma - \tau}$.
   - *Formalization note*: Kreuser's theorem for $x_{n+2} + A_n x_{n+1} + B_n x_n = 0$ has
     dominant ratio $-A_n$; for Eq. (87) ($A_n = -p_n$, $B_n = -q_n$), the dominant ratio is
     $+a n^\sigma$ rather than $-a n^\sigma$, and balancing $p_n x_{n+1} \approx -q_n x_n$ gives
     subdominant ratio $-(b/a) n^{\tau - \sigma}$ with exponent $\tau - \sigma$ rather than
     $\sigma - \tau$.
   - *Counterexample & amended theorem*: On the smooth AIM ODE $y'' = (-1/x) y' + (1/x) y$ on
     $(0, \infty)$, one has $p_n(x) = -(n+1)/x$ ($a(x) = -1/x, \sigma = 1$) and $q_n(x) = 1/x$
     ($b(x) = 1/x, \tau = 0$); at $x = 1$, no global solution satisfies either displayed limit
     (`case_4a_erratum_aim_ode_counterexample`), while `case_4a_repaired_kreuser_perron` and
     `case_4a_aim` establish the $+a n^\sigma$ and $-(b/a) n^{\tau - \sigma}$ basis, minimality of
     $\mathfrak{x}_+$, and AIM convergence.

2. **Characteristic polynomial, growth exponent, and minimal branch in Case 4(b) (`main.tex` lines 643–650)**:
   - *Compiled statement*: When $\sigma = \tau / 2$, line 644 defines $r_\pm$ as the roots of
     $\lambda^2 + \sigma \lambda + \tau = 0$ ordered by $|r_+| \ge |r_-|$ with $|r_+| \neq |r_-|$,
     lines 646–647 state $\mathfrak{x}_{-,n+1}/\mathfrak{x}_{-,n} \sim r_- n^\sigma$ and
     $\mathfrak{x}_{+,n+1}/\mathfrak{x}_{+,n} \sim r_+ n^\tau$, and line 649 states that
     $\mathfrak{x}_{+,n}$ is minimal.
   - *Formalization note*: Rescaling by $n^{\sigma n}$ balances all three terms of
     $x_{n+2} = p_n x_{n+1} + q_n x_n$ at common growth scale $n^\sigma$, yielding the coefficient
     characteristic polynomial $r^2 - a r - b = 0$ (rather than $\lambda^2 + \sigma \lambda + \tau
     = 0$), common exponent $n^\sigma$ on both branches (rather than $n^\tau$ on $\mathfrak{x}_+$),
     and minimality for the smaller-modulus root $|r_1| < |r_2|$ (rather than the larger-modulus
     branch $|r_+| > |r_-|$).
   - *Counterexamples & amended theorems*: On $p_n = n + 2$, $q_n = 2(n+2)(n+1)$ ($a = 1, b = 2,
     \sigma = 1, \tau = 2$) with exact global basis $x_1(n) = (-1)^n n!$ and $x_2(n) = 2^n n!$,
     the polynomial $\lambda^2 + \lambda + 2 = 0$ has equimodular complex roots $|z| = \sqrt{2}$,
     $x_1$ (smaller modulus $|-1| < |2|$) is minimal while $x_2$ is not, and no solution grows at
     exponent $n^\tau = n^2$ (`case_4b_erratum_counterexample`; see also the smooth AIM ODE
     companion $\lambda_0 \equiv 1, s_0 \equiv 2$ in `case_4b_erratum_aim_ode_counterexample`). The
     repaired real, complex, and AIM criteria are proved in `case_4b_repaired_kreuser_perron`,
     `case_4b_repaired_complex`, and `case_4b_aim`.

---

### 6. Section IV — Case 5(a)–(c) Birkhoff–Adams Asymptotic Criteria (`BirkhoffAdamsCriteria.lean`)

1. **Wong–Li normal-form sign conventions across Case 5(a)–(c) (`main.tex` lines 657–699)**:
   - *Compiled statement*: For Eq. (87) ($\mathfrak{x}_n - p_n \mathfrak{x}_{n-1} - q_n
     \mathfrak{x}_{n-2} = 0$) with $p_n \sim \sum_{j=0}^\infty a_j n^{-j}$ and $q_n \sim
     \sum_{j=0}^\infty b_j n^{-j}$ ($b_0 \neq 0$), lines 657–699 transcribe the Wong–Li formulas
     for $x_{n+2} + A_n x_{n+1} + B_n x_n = 0$ without substituting $(A_n, B_n) = (-p_n, -q_n)$
     (i.e., $(a_j, b_j) \mapsto (-a_j, -b_j)$):
     - Lines 657–659 write $r^2 + a_0 r + b_0 = 0$ and $a_0^2 \neq 4 b_0$ instead of
       $r^2 - a_0 r - b_0 = 0$ (`aimBACharPoly`) and $a_0^2 + 4 b_0 \neq 0$ (note that in
       $\alpha_\pm = \frac{a_1 r_\pm + b_1}{a_0 r_\pm + 2 b_0}$ on line 666, the minus signs in
       numerator and denominator cancel, so $\alpha_\pm$ is unchanged: `aim_ba_distinct_exp_neg`,
       whereas the coefficient recurrence on lines 670–680 has $-r_\pm \sum \binom{\alpha_\pm -
       j}{k - j} a_{s-k} - b_{s-j}$: `aim_ba_distinct_coeff_recurrence`). Furthermore, for real
       sequences with $a_0^2 + 4 b_0 < 0$, the conjugate roots are equimodular with conjugate
       $\alpha_\pm$ (equal real parts), so no minimal solution exists
       (`case_5a_real_neg_disc_not_exists_minimal`, `case_5a_not_exists_minimal_equimodular`).
     - Lines 683–693 (Case 5(b)) write double root $r = -a_0 / 2$ and subexponential parameter
       $\gamma_\pm = \pm 2\sqrt{(a_0 a_1 - 2 b_1)/(2 b_0)}$ instead of $r = +a_0 / 2$ (with
       $b_0 = -r^2$) and $\gamma_\pm = \pm 2\sqrt{-(a_0 a_1 + 2 b_1)/(2 b_0)} =
       \pm 2\sqrt{(a_1 r + b_1)/r^2}$ (while $\widetilde{\alpha} = \frac{1}{4} + \frac{b_1}{2 b_0}$
       on line 689 is unchanged: `aim_ba_sub_exp_neg`, and $c_{\pm,1}$ has negated $a_j, b_j$ signs:
       `aim_ba_sub_coeff_one`).
     - Lines 696–699 (Case 5(c)) write the Frobenius tangency condition as $2 b_1 = a_0 a_1$ and
       indicial equation $\widetilde{\alpha}(\widetilde{\alpha} - 1) r^2 + (a_1 \widetilde{\alpha}
       + a_2) r + b_2 = 0$ instead of $a_0 a_1 + 2 b_1 = 0$ (i.e., $a_1 r + b_1 = 0$) and
       $\widetilde{\alpha}(\widetilde{\alpha} - 1) r^2 - (a_1 \widetilde{\alpha} + a_2) r - b_2 =
       0$ (`aimBAIndicial`).

2. **Multiplicative series factor in Eq. (135) and logarithmic `ln n` term in Case 5(c)(ii)–(iii) (`main.tex` lines 713–721)**:
   - *Compiled statement*: In Case 5(c)(ii), Eq. (135) (line 714) prints an addition sign
     $z_n(x) = r^n(x) n^{\widetilde{\alpha}_+(x)} + \sum_{s=0}^\infty d_s n^{-s}$ instead of a
     product, and in Case 5(c)(iii) ($\widetilde{\alpha}_+ = \widetilde{\alpha}_-$), lines 717–721
     represent the second linearly independent solution solely via Eq. (135) and line 719
     without a logarithmic $\mathfrak{x}_{-,n}(x) \ln n$ term (printing a duplicated sum after `+`).
   - *Formalization note*: In the integer-difference Frobenius case $\widetilde{\alpha}_+ -
     \widetilde{\alpha}_- = k \ge 1$, the non-logarithmic part $z_n$ is a multiplicative asymptotic
     series $r^n n^{\widetilde{\alpha}_+} \sum_{s=0}^\infty d_s n^{-s}$. In the equal-indicial-root
     case $\widetilde{\alpha}_+ = \widetilde{\alpha}_- = \alpha$, every second linearly independent
     solution necessarily carries a nonzero logarithmic leading term $\mathfrak{x}_{+,n} \sim
     \mathfrak{x}_{-,n} \ln n$, making $\mathfrak{x}_{-,n}$ unconditionally minimal.
   - *Counterexamples & amended theorems*:
     - `case_5_erratum_char_poly_aim_counterexample`: on the smooth golden-ratio AIM ODE
       $\lambda_0 \equiv 1, s_0 \equiv 1$ ($a_0 = 1, b_0 = 1$), $z^2 + z + 1 = 0$ gives equimodular
       cube roots of unity that do not solve $x_{n+2} = x_{n+1} + x_n$, whereas $r^2 - r - 1 = 0$
       gives $(1 \pm \sqrt{5})/2$ and minimal solution $((1 - \sqrt{5})/2)^n$.
     - `case_5b_erratum_double_root_counterexample`: on $p_n = 2 + (n+1)^{-1}, q_n = -1$ ($a_0 = 2,
       b_0 = -1, a_1 = 1, b_1 = 0$), $-a_0/2 = -1$ is not a root of $r^2 - 2r + 1 = 0$ and
       $(a_0 a_1 - 2 b_1)/(2 b_0) = -1 < 0$, whereas $r = a_0/2 = 1$ gives $\gamma = 2 > 0$ and a
       genuine real minimal solution.
     - `case_5c_erratum_equal_roots_harmonic_counterexample`: on the rational Frobenius system
       $p_n = (2n + 3)/(n + 2)$, $q_n = -(n + 1)/(n + 2)$ ($r = 1$, double indicial root
       $\alpha = 0$), $x_1(n) = 1$ and the harmonic sum $x_2(n) = \sum_{k=0}^{n-1} (k+1)^{-1} \sim
       \ln n$ form a global basis with $x_1$ minimal, and every solution not proportional to $x_1$
       is unbounded (excluding any bounded pure-power expansion $n^{2 - k_0}$ with $k_0 \ge 3$),
       together with verification that an additive constant $+ d_0$ does not preserve solutions of
       $x_{n+2} = 3 x_{n+1} - 2 x_n$.
     - The sharp amended Case 5 theorems are proved in `case_5a_repaired_distinct`,
       `case_5a_repaired_real`, `case_5a_aim`, `case_5b_repaired_subexp`, `case_5b_repaired_real`,
       `case_5b_aim`, `case_5c_i_repaired_frob_nonres`, `case_5c_i_aim`,
       `case_5c_ii_repaired_frob_log_res`, `case_5c_ii_aim`, `case_5c_iii_repaired_frob_equal`, and
       `case_5c_iii_aim`.

## Source & Attribution

- **Title**: *The mathematical foundations of the asymptotic iteration method*
- **Author(s)**: Davide Batic, Marek Nowakowski
- **Copyright**: Copyright © 2023 Davide Batic, Marek Nowakowski (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.03262 (`arXiv:2303.03262v1`, `arXiv:2303.03262`); DOI: https://doi.org/10.1002/mma.9154; *Mathematical Methods in the Applied Sciences* (2023), 1–17.
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode).
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every theorem, lemma, construction, and asymptotic criterion across Sections I–IV of
`arXiv:2303.03262v1` (`main.tex`) is formalized inside
`namespace Papers.arxiv_2303_03262` (exported via `Papers/arxiv_2303_03262/`).

Several compiled formulas and convergence or minimality criteria in `arXiv:2303.03262v1` contain
sign, index-shift, equivalence-scaling, or oscillatory-regime statement discrepancies under the
paper's standing assumptions. Rather than leaving those statements unexamined or silently
weakening hypotheses, each corresponding Lean module formalizes and proves **both**:
1. an explicit counterexample on genuine smooth second-order ODE or nonvanishing three-term
   recurrence carriers demonstrating why the literal compiled formula or criterion does not hold
   as printed, and
2. the sharp repaired mathematical theorem establishing the intended identity, asymptotic basis,
   minimal-solution existence (or oscillatory non-existence), and pointwise AIM ratio convergence
   under standard Lean axioms.

All statement discrepancies, counterexamples, and amended theorems are documented item-by-item
in [Formalization Notes](#formalization-notes).

## Theorem & Equation Mapping (`main.tex`)

All declarations listed below live in `namespace Papers.arxiv_2303_03262`.

| Paper Section / Result | Paper References | Module (`Papers/arxiv_2303_03262/`) | Primary Lean Declarations & Counterexamples |
|:--- |:--- |:--- |:--- |
| §I Coupled AIM recurrence & iterated derivatives | Section I, Eqs. (1)–(5) | `AIMRecurrence.lean` | `aimLambda`, `aimS`, `aimLambda_contDiffOn`, `aimS_contDiffOn`, `aim_iterated_deriv`, `aim_deriv_ratio` |
| §I Termination, Riccati ODE, operator factorization & general solution | Section I, Eqs. (6)–(11) | `AIMRecurrence.lean` | `aim_termination_riccati`, `aim_termination_deriv_eq`, `aim_termination_y1n`, `aim_operator_factorization`, `aim_general_solution_riccati_iff`, `aim_authentic_termination_witness`, `aim_erratum_y1n_counterexample`, `aim_erratum_gs_counterexample`, `aim_erratum_factorization_counterexample` |
| §I Taylor ratio summability & asymptotic difference convergence | Section I, Eqs. (12)–(17) | `AIMRecurrence.lean` | `aim_taylor_ratio_summable`, `aim_asymptotic_diff_tendsto_zero` |
| §II Matrix differential operator & power-series recurrence | Section II, Eqs. (18)–(23) | `AIMRecurrence.lean` | `aimMatrixA`, `aimVecPhi`, `aimDiffOp`, `aimVecPhi_eq_iterate`, `aim_powerSeries_coeff_recurrence`, `aim_powerSeries_coeff_unique`, `aim_powerSeries_sol_unique` |
| §III Elimination sequences, logarithmic-derivative Riccati chain & finite CF | Section III, Eqs. (24)–(39), Remark 1 | `ContinuedFractionLink.lean` | `aimP`, `aimQ`, `aim_iterated_deriv_three_term`, `aimPhi`, `aim_phi_riccati`, `aim_phi_cf_step`, `aimFiniteCFWithTail`, `aim_phi_eq_finiteCFWithTail`, `aim_phi_termination_of_q_eq_zero`, `aim_erratum_termination_phi_counterexample` |
| §IV Generalized continued fraction & Theorem IV.1 (continuants = AIM sequences) | Section IV, Theorem IV.1, Eqs. (40)–(60) | `ContinuedFractionLink.lean` | `aimGenContFract`, `aimPartNum`, `aimPartDen`, `aimApprox`, `theorem_4_1_continuant_recurrence`, `aimPartNum_eq_aimS`, `aimPartDen_eq_aimLambda`, `aimApprox_eq_aimRatio`, `aimS_div_aimLambda_termination_of_q_eq_zero` |
| §IV Casoratian determinant product & Euler series representation | Section IV, Eqs. (61)–(68) | `ContinuedFractionLink.lean` | `aimDet`, `aimDet_eq_prod`, `aimApprox_sub_prev`, `aimApprox_eq_sum`, `aim_tendsto_series_iff_approx`, `aim_tendsto_series_iff_aimRatio`, `aim_cf_golden_witness`, `aim_cf_termination_witness` |
| §IV Theorem IV.2 (equivalence-scaled Seidel–Stern criterion) | Section IV, Theorem IV.2, Eqs. (69)–(84) | `ContinuedFractionCriteria.lean` | `aimContFract`, `aimGenContFract_simpScale_pos`, `theorem_4_2_repaired_pos`, `theorem_4_2_repaired_const_q`, `theorem_4_2_repaired_aim`, `theorem_4_2_erratum_aim_ode_counterexample`, `theorem_4_2_erratum_pos_q_divergent_counterexample`, `theorem_4_2_erratum_pos_q_convergent_counterexample` |
| §IV Theorem IV.3 (Pincherle minimal-solution criterion & converse) | Section IV, Theorem IV.3, Eqs. (87)–(100) | `ContinuedFractionCriteria.lean` | `aimPartNumAux_eq_cfNum`, `aimPartDenAux_eq_cfDen`, `theorem_4_3_repaired_pincherle`, `theorem_4_3_converse_pincherle`, `theorem_4_3_repaired_aim`, `theorem_4_3_erratum_psi_minus_one_counterexample`, `theorem_4_3_erratum_sign_counterexample` |
| §IV Normalized gauge substitution & characteristic roots | Section IV, Eqs. (101)–(105) | `MinimalSolutionCriteria.lean` | `aimNormGauge`, `aimNormParam`, `aimNormDev`, `aimNormRootPos`, `aimNormRootNeg`, `aimNormGauge_isOrderTwoSolFrom_iff`, `aimNormGauge_preserves_minimal`, `erratum_kk_substitution_counterexample` |
| §IV Case 1(a)–(c) ($\tilde{q} < 1$: Poincaré–Perron & Levinson–Elaydi $\ell^1, \ell^2$) | Section IV, Case 1, Eqs. (106)–(116) | `MinimalSolutionCriteria.lean` | `case_1a_poincare_perron`, `case_1a_aim`, `case_1b_ell1`, `case_1b_aim`, `case_1c_repaired_ell2`, `case_1c_aim`, `case_1c_erratum_counterexample`, `case_1_erratum_qTilde_zero_counterexample` |
| §IV Case 2 ($\tilde{q} = 1$: Coffman double-root criterion) | Section IV, Case 2, Eq. (117) | `MinimalSolutionCriteria.lean` | `case_2_coffman`, `case_2_aim` |
| §IV Case 3 ($\tilde{q} > 1$: bounded-variation oscillatory basis & non-minimality) | Section IV, Case 3, Eqs. (118)–(120) | `MinimalSolutionCriteria.lean` | `case_3_bounded_variation_basis`, `case_3_not_exists_minimal`, `case_3_aim`, `case_3_erratum_aim_ode_counterexample`, `case_3_erratum_nonconst_counterexample` |
| §IV Case 4(a)–(b) (Kreuser–Perron power-growth criteria) | Section IV, Case 4, Eqs. (121)–(123) | `KreuserPerronCriteria.lean` | `case_4a_repaired_kreuser_perron`, `case_4a_aim`, `case_4b_repaired_kreuser_perron`, `case_4b_repaired_complex`, `case_4b_aim`, `case_4a_erratum_aim_ode_counterexample`, `case_4b_erratum_counterexample`, `case_4b_erratum_aim_ode_counterexample` |
| §IV Case 5(a) (Birkhoff–Adams distinct characteristic roots) | Section IV, Case 5(a), Eqs. (124)–(127) | `BirkhoffAdamsCriteria.lean` | `aimBACharPoly`, `aim_ba_distinct_exp_neg`, `aim_ba_distinct_coeff_recurrence`, `case_5a_repaired_distinct`, `case_5a_not_exists_minimal_equimodular`, `case_5a_repaired_real`, `case_5a_aim`, `case_5a_real_neg_disc_not_exists_minimal`, `case_5_erratum_char_poly_aim_counterexample` |
| §IV Case 5(b) (Birkhoff–Adams subexponential double root) | Section IV, Case 5(b), Eqs. (128)–(131) | `BirkhoffAdamsCriteria.lean` | `aim_ba_sub_exp_neg`, `aim_ba_sub_coeff_one`, `case_5b_repaired_subexp`, `case_5b_repaired_real`, `case_5b_aim`, `case_5b_erratum_double_root_counterexample` |
| §IV Case 5(c)(i)–(iii) (Birkhoff–Adams Frobenius double-root regimes) | Section IV, Case 5(c), Eqs. (132)–(136) | `BirkhoffAdamsCriteria.lean` | `aimBAIndicial`, `case_5c_i_repaired_frob_nonres`, `case_5c_i_repaired_real`, `case_5c_i_aim`, `case_5c_ii_repaired_frob_log_res`, `case_5c_ii_repaired_real`, `case_5c_ii_aim`, `case_5c_iii_repaired_frob_equal`, `case_5c_iii_repaired_real`, `case_5c_iii_aim`, `case_5c_erratum_equal_roots_harmonic_counterexample` |
| §IV Theorem IV.4 (unit-$q$ and Pringsheim AIM difference criteria) | Section IV, Theorem IV.4, Eq. (45) | `ContinuedFractionCriteria.lean` | `aimPartDen_mul_prev_eq_sum_sq`, `sum_le_aimPartDen_mul_prev`, `theorem_4_4_repaired_unit_q`, `theorem_4_4_repaired_unit_q_aim`, `theorem_4_4_repaired_pringsheim`, `theorem_4_4_repaired_pringsheim_aim`, `theorem_4_4_erratum_aim_ode_counterexample`, `theorem_4_4_erratum_pos_q_counterexample` |

## Architecture & Module Map

### Paper Formalization (`Papers/arxiv_2303_03262/`)

All declarations in the six paper modules live in `namespace Papers.arxiv_2303_03262`:

1. **`Papers/arxiv_2303_03262/AIMRecurrence.lean`** — *Sections I and II (`main.tex` lines 89–204)*:
   - Coupled AIM coefficient sequences `aimLambda` and `aimS`, smoothness preservation
     (`aimLambda_contDiffOn`, `aimS_contDiffOn`), higher-order derivative expansion
     `aim_iterated_deriv` ($y^{(n+2)} = \lambda_n y' + s_n y$), and derivative-ratio identity
     `aim_deriv_ratio`.
   - Termination-Riccati equation (`aim_termination_riccati`), derivative representation
     (`aim_termination_deriv_eq`, `aim_termination_y1n` for $n \ge N + 1$), reversed differential
     operator factorization (`aim_operator_factorization`), and exact integral general-solution
     equivalence (`aim_general_solution_riccati_iff`).
   - Taylor-series ratio summability inside $|x - x_0| < \mathfrak{a}_1^{-1}$
     (`aim_taylor_ratio_summable`) and asymptotic difference convergence
     (`aim_asymptotic_diff_tendsto_zero`).
   - Matrix differential operator formulation (`aimMatrixA`, `aimVecPhi`, `aimDiffOp`,
     `aimVecPhi_eq_iterate`) and power-series Cauchy-product recurrence and uniqueness
     (`aim_powerSeries_coeff_recurrence`, `aim_powerSeries_coeff_unique`,
     `aim_powerSeries_sol_unique`).
   - Non-degenerate termination witness `aim_authentic_termination_witness` and statement
     discrepancy counterexamples `aim_erratum_y1n_counterexample`,
     `aim_erratum_gs_counterexample`, and `aim_erratum_factorization_counterexample`.

2. **`Papers/arxiv_2303_03262/ContinuedFractionLink.lean`** — *Section III and Section IV, Part 1 (`main.tex` lines 208–385)*:
   - Iterative elimination sequences `aimP` and `aimQ`, smoothness preservation, three-term
     iterated-derivative ODE (`aim_iterated_deriv_three_term`), logarithmic-derivative sequence
     `aimPhi`, Riccati equation (`aim_phi_riccati`), finite continued-fraction expansion
     (`aimFiniteCFWithTail`, `aim_phi_eq_finiteCFWithTail`), and terminating-branch identity when
     $q_N \equiv 0$ and $y^{(N+1)}(x_0) = 0$ (`aim_phi_termination_of_q_eq_zero`).
   - Generalized continued-fraction realization `aimGenContFract`, continuant sequences
     `aimPartNum` and `aimPartDen`, approximants `aimApprox`, Theorem IV.1 continuant recurrence
     (`theorem_4_1_continuant_recurrence`), and exact identification $(A_n, B_n) = (s_n, \lambda_n)$
     and $C_n = s_n / \lambda_n$ (`aimPartNum_eq_aimS`, `aimPartDen_eq_aimLambda`,
     `aimApprox_eq_aimRatio`).
   - Casoratian determinant product (`aimDet_eq_prod`) and Euler alternating-series equivalence
     (`aimApprox_eq_sum`, `aim_tendsto_series_iff_approx`, `aim_tendsto_series_iff_aimRatio`),
     together with `aim_cf_golden_witness`, `aim_cf_termination_witness`, and
     `aim_erratum_termination_phi_counterexample`.

3. **`Papers/arxiv_2303_03262/ContinuedFractionCriteria.lean`** — *Section IV, Theorems IV.2, IV.3, and IV.4 (`main.tex` lines 389–527 and 726–755)*:
   - Canonical regular continued-fraction realization `aimContFract` and equivalence-scaled
     Seidel–Stern necessary and sufficient convergence criteria (`theorem_4_2_repaired_pos`,
     `theorem_4_2_repaired_const_q`, `theorem_4_2_repaired_aim`), paired with counterexamples
     `theorem_4_2_erratum_aim_ode_counterexample`,
     `theorem_4_2_erratum_pos_q_divergent_counterexample`, and
     `theorem_4_2_erratum_pos_q_convergent_counterexample`.
   - Continuant bridge (`aimPartNumAux_eq_cfNum`, `aimPartDenAux_eq_cfDen`), forward and converse
     Pincherle minimal-solution convergence theorems (`theorem_4_3_repaired_pincherle`,
     `theorem_4_3_converse_pincherle`, `theorem_4_3_repaired_aim`), and counterexamples
     `theorem_4_3_erratum_psi_minus_one_counterexample` and
     `theorem_4_3_erratum_sign_counterexample`.
   - Unit-numerator quadratic denominator bound (`aimPartDen_mul_prev_eq_sum_sq`,
     `sum_le_aimPartDen_mul_prev`), repaired unit-$q$ and Pringsheim AIM difference criteria
     (`theorem_4_4_repaired_unit_q`, `theorem_4_4_repaired_unit_q_aim`,
     `theorem_4_4_repaired_pringsheim`, `theorem_4_4_repaired_pringsheim_aim`), and
     counterexamples `theorem_4_4_erratum_aim_ode_counterexample` and
     `theorem_4_4_erratum_pos_q_counterexample`.

4. **`Papers/arxiv_2303_03262/MinimalSolutionCriteria.lean`** — *Section IV, Normalized Substitution and Cases 1–3 (`main.tex` lines 528–628)*:
   - Normalized gauge factor `aimNormGauge`, normalized characteristic parameter `aimNormParam`,
     deviation `aimNormDev`, characteristic roots `aimNormRootPos` and `aimNormRootNeg`, exact
     gauge equivalence (`aimNormGauge_isOrderTwoSolFrom_iff`), backward minimal-solution lifting
     (`aimNormGauge_preserves_minimal`), and `erratum_kk_substitution_counterexample`.
   - Case 1(a)–(c) ($\tilde{q} < 1$): Poincaré–Perron criterion (`case_1a_poincare_perron`,
     `case_1a_aim`), Levinson–Elaydi $\ell^1$ power asymptotics (`case_1b_ell1`, `case_1b_aim`),
     and $\ell^2$ product asymptotics (`case_1c_repaired_ell2`, `case_1c_aim`), with
     counterexamples `case_1c_erratum_counterexample` and
     `case_1_erratum_qTilde_zero_counterexample`.
   - Case 2 ($\tilde{q} = 1$): Coffman's double-root minimal-solution criterion (`case_2_coffman`,
     `case_2_aim`).
   - Case 3 ($\tilde{q} > 1$, bounded variation): trigonometric polar oscillatory basis and
     non-existence of minimal solutions (`case_3_bounded_variation_basis`,
     `case_3_not_exists_minimal`, `case_3_aim`), with counterexamples
     `case_3_erratum_aim_ode_counterexample` and `case_3_erratum_nonconst_counterexample`.

5. **`Papers/arxiv_2303_03262/KreuserPerronCriteria.lean`** — *Section IV, Case 4(a)–(b) (`main.tex` lines 629–650)*:
   - Super-critical Kreuser–Perron power-growth criterion ($\tau / 2 < \sigma$): global dominant
     and minimal basis and pointwise AIM convergence (`case_4a_repaired_kreuser_perron`,
     `case_4a_aim`), plus smooth non-constant ODE witness and counterexample
     `case_4a_erratum_aim_ode_counterexample`.
   - Balanced Kreuser–Perron criterion ($\sigma = \tau / 2$): real and complex distinct-modulus
     characteristic root analysis (`kreuser_char_roots_iff_vieta`,
     `complex_quad_roots_norm_ne_iff`), minimal-solution and AIM convergence theorems
     (`case_4b_repaired_kreuser_perron`, `case_4b_repaired_complex`, `case_4b_aim`), and
     counterexamples `case_4b_erratum_counterexample` and
     `case_4b_erratum_aim_ode_counterexample`.

6. **`Papers/arxiv_2303_03262/BirkhoffAdamsCriteria.lean`** — *Section IV, Case 5(a)–(c) (`main.tex` lines 652–723)*:
   - Wong–Li sign-negation bridge $(A, B) = (-p, -q)$, characteristic polynomial `aimBACharPoly`,
     exponent identity `aim_ba_distinct_exp_neg`, and formal coefficient recurrence
     `aim_ba_distinct_coeff_recurrence`.
   - Case 5(a) (distinct characteristic roots $a_0^2 + 4 b_0 \neq 0$): global Poincaré-asymptotic
     basis, minimal-solution and equimodular non-minimality criteria, real specialization, and
     pointwise AIM convergence (`case_5a_repaired_distinct`,
     `case_5a_not_exists_minimal_equimodular`, `case_5a_repaired_real`, `case_5a_aim`,
     `case_5a_real_neg_disc_not_exists_minimal`).
   - Case 5(b) (subexponential double root $r = a_0 / 2 \neq 0$, $a_1 r + b_1 \neq 0$): formal
     identities (`aim_ba_sub_exp_neg`, `aim_ba_sub_coeff_one`), global `invSqrtNatScale` basis,
     real minimal solution, and AIM convergence (`case_5b_repaired_subexp`,
     `case_5b_repaired_real`, `case_5b_aim`).
   - Case 5(c)(i)–(iii) (regular-singular Frobenius double root $a_1 r + b_1 = 0$): indicial
     polynomial `aimBAIndicial` and global asymptotic bases, minimal solutions, and AIM
     convergence across the nonresonant (`case_5c_i_repaired_frob_nonres`, `case_5c_i_aim`),
     integer-difference logarithmic resonant (`case_5c_ii_repaired_frob_log_res`,
     `case_5c_ii_aim`), and equal-indicial-root logarithmic (`case_5c_iii_repaired_frob_equal`,
     `case_5c_iii_aim`) regimes, together with counterexamples
     `case_5_erratum_char_poly_aim_counterexample`, `case_5b_erratum_double_root_counterexample`,
     and `case_5c_erratum_equal_roots_harmonic_counterexample`.

### Companion Reusable Library Modules (`PaperLib/Analysis/DifferenceEquation/`)

General, paper-independent theory for homogeneous second-order linear difference equations is
developed under standard Lean axioms in seven modules in `PaperLib/Analysis/DifferenceEquation/`:

- `PaperLib/Analysis/DifferenceEquation/Basic.lean` — tail and global solution predicates,
  backward tail extension, discrete Casoratian and Lagrange variation of parameters, minimal
  solutions, weighted-box Banach contractions, and infinite-product asymptotics.
- `PaperLib/Analysis/DifferenceEquation/PoincarePerron.lean` — continuants and Pincherle's
  theorem, the second-order Poincaré–Perron theorem, Levinson–Elaydi $\ell^1$ and $\ell^2$
  asymptotic product theorems, Coffman's double-root theorem, and Kreuser–Perron power-growth
  asymptotics.
- `PaperLib/Analysis/DifferenceEquation/BoundedVariation.lean` — discrete Levinson–Elaydi
  bounded-variation oscillatory bases and non-existence of real or complex minimal solutions in
  the elliptic regime $q > 1$.
- `PaperLib/Analysis/DifferenceEquation/BirkhoffAdamsFormal.lean` — Poincaré scales
  `invNatScale` and `invSqrtNatScale`, Borel–Ritt realizations, formal shift operators, and
  super-polynomial residual and Casoratian limit theorems across all Birkhoff–Adams regimes.
- `PaperLib/Analysis/DifferenceEquation/BirkhoffAdams.lean` — super-polynomial Poincaré-scale
  invariance, perturbed Casoratian limits, and backward, subdominant, and dominant
  variation-of-parameters contraction engines.
- `PaperLib/Analysis/DifferenceEquation/BirkhoffAdamsDistinct.lean` — real–complex minimal
  solution equivalence and global analytic Birkhoff–Adams realizations for simple characteristic
  roots and subexponential double roots.
- `PaperLib/Analysis/DifferenceEquation/BirkhoffAdamsFrobenius.lean` — global analytic
  Birkhoff–Adams realizations and minimal-solution theorems for nonresonant, resonant logarithmic,
  and equal-root logarithmic Frobenius double-root regimes.

## Verification

To build and verify the complete formalization from the repository root:

```bash
lake build
```
