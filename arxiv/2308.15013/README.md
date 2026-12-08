# Formalization of `arXiv:2308.15013`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All line and label references below are to `main.tex` (`arXiv:2308.15013`, `Some identities on degenerate harmonic and degenerate higher-order harmonic numbers` by Taekyun Kim and Dae San Kim). Each item records a missing convergence/domain hypothesis or minor typesetting discrepancy in the source text, the corresponding Lean counterexample theorem (proved under standard Lean axioms), and the repaired domain formalized in `Papers/arxiv_2308_15013/`.

### 1. Convergence domain of the degenerate zeta function (`eq. (12)`, `main.tex:120-122`)

- **Note**: `eq. (12)` states that $\zeta_\lambda(s) = \sum_{n=1}^\infty \frac{(-1)^{n-1}\lambda^{n-1}(1)_{n,1/\lambda}}{(n-1)! n^s}$ converges for $s \in \mathbb{C}$ with $\mathrm{Re}(s) > 1$ (under the standing hypothesis $\lambda \in \mathbb{R} \setminus \{0\}$ from `main.tex:90`). However, the coefficients satisfy $\left|\frac{(-\lambda)^{n-1}(1)_{n,1/\lambda}}{(n-1)!}\right| \asymp n^{-\lambda}$, so when $\lambda < 0$ the series does not converge on $1 < \mathrm{Re}(s) \le 1 - \lambda$.
- **Counterexample**: [`Section1.lean`](Papers/arxiv_2308_15013/Section1.lean) proves `Papers.arxiv_2308_15013.degenZeta_diverges_at_neg_two`, showing that at $\lambda = -2$ and $s = 2$ (where $\lambda \ne 0$ and $\mathrm{Re}(s) = 2 > 1$), the $n$-th coefficient equals $(n+1)(n+2)/2$ (`degenCoeff_neg_two`) and the defining series of `degenZeta (-2) 2` diverges (`¬ Summable`).
- **Formalization**: [`Section1.lean`](Papers/arxiv_2308_15013/Section1.lean) proves convergence in `Papers.arxiv_2308_15013.summable_degenZeta_of_lt` under `lam ≠ 0` and `1 - lam < s.re`.

### 2. Omitted $\lambda > -1$ in Theorems 1–3 (`main.tex:184-190, 213-222, 240-245`)

- **Note**: Theorems 1, 2, and 3 (`eqs. (23), (26), (27), (30)`) omit the condition $\lambda > -1$ (beyond the standing assumption $\lambda \ne 0$ and the explicit denominator condition $\lambda + 1 \ne 0$). When $\lambda \le -1$, the factor $\zeta_\lambda(2)$ appearing on the right-hand side has a divergent defining series, even in parameter regimes where the left-hand side converges.
- **Counterexample**: [`MomentAndSeries.lean`](Papers/arxiv_2308_15013/MomentAndSeries.lean) proves `Papers.arxiv_2308_15013.theorem_1_3_zeta_diverges_at_neg_two`: at $\lambda = -2$ (`(-2 : ℝ) ≠ 0`, `(-2 : ℝ) + 1 ≠ 0`), $p = 3$, and $r = 1$, the integrand $x^{r-1}\mathrm{Li}_{3,-2}(x)$ in Theorem 1 is interval integrable on $[0, 1]$ and the series on the left-hand side of Theorem 3 is summable (the left-hand side of Theorem 2 (`eq. (27)`) also converges at $\lambda = -2, p = 3$ via the $O(k^{-3/2})$ bound in `theorem_5_two_diverges_at_neg_two`), whereas the $\zeta_{-2}(2)$ defining series on the right-hand sides of Theorems 1, 2 (`eq. (27)`), and 3 diverges.
- **Formalization**: [`MomentAndSeries.lean`](Papers/arxiv_2308_15013/MomentAndSeries.lean) proves `theorem_1` (`1 ≤ r`, `1 < p`, `-1 < lam`, `lam ≠ 0`), `theorem_2_general` and `theorem_2_factorial` (`2 ≤ n`, `1 ≤ p`, `-1 < lam`, `lam ≠ 0`), `theorem_2_two` (`1 ≤ p`, `-1 < lam`, `lam ≠ 0`), and `theorem_3` (`2 ≤ p`, `-1 < lam`, `lam ≠ 0`).

### 3. Omitted $\lambda > -1$ in Theorem 4 and $n \ge 2$ in `eqs. (31)-(32)` (`main.tex:246-266`)

- **Statement discrepancy (Theorem 4)**: Theorem 4 (`main.tex:261-266`) states only $n \ge 1$ (under the standing hypothesis $\lambda \ne 0$ from `main.tex:90` and the higher-order harmonic context $p \ge 1$), omitting the convergence condition $\lambda > -1$. Without $\lambda > -1$, the infinite series itself need not converge.
- **Counterexample**: [`DifferenceSeries.lean`](Papers/arxiv_2308_15013/DifferenceSeries.lean) proves `Papers.arxiv_2308_15013.theorem_4_diverges_at_neg_two`, showing that at $\lambda = -2, n = 1, p = 1$, the left-hand series $\sum_{k=1}^\infty \frac{H_{k,-2}^{(1)}}{\binom{k}{1}(k+1)}$ has terms bounded below by $1/4$ and therefore diverges (`¬ Summable`).
- **Statement discrepancy (`eqs. (31)-(32)`)**: The intermediate derivation at `main.tex:246-254` replaces $n$ by $n - 1$ in `eq. (29)` (`main.tex:232`, where $n \ge 1$ is required), which yields $(n-2)!$ and sums over $j = 0, \dots, n-2$ and therefore requires $n \ge 2$.
- **Formalization**: [`DifferenceSeries.lean`](Papers/arxiv_2308_15013/DifferenceSeries.lean) proves `eq31_series_eq_polylogMoment_sum`, `eq32_series_eq_polylogMoment_sum`, and `eq32_eq_harmonic_series` for `2 ≤ n, 1 ≤ p, -1 < lam, lam ≠ 0`, and proves `theorem_4` directly for all `1 ≤ n, 1 ≤ p, -1 < lam, lam ≠ 0` by Abel/Fubini summation.

### 4. Omitted $\lambda > -1$ in Theorem 5 (`main.tex:298-307`)

- **Note**: Both identities in Theorem 5 (`eqs. (37)-(38)`) omit the condition $\lambda > -1$. In particular, for the second identity (`eq. (38)`), at $\lambda = -2$ and $p = 3$ the left-hand series $\sum_{k=1}^\infty \frac{H_{k,-2}^{(3)}}{k(k+2)}$ converges whereas the $\zeta_{-2}(2)$ defining series on the right-hand side diverges; at $\lambda = -2$ and $p = 2$, both sides diverge.
- **Counterexamples**: [`DifferenceSeries.lean`](Papers/arxiv_2308_15013/DifferenceSeries.lean) proves `Papers.arxiv_2308_15013.theorem_5_two_diverges_at_neg_two` (at $\lambda = -2, p = 3$: LHS `Summable`, RHS `degenZeta (-2) 2` `¬ Summable`) and `Papers.arxiv_2308_15013.theorem_5_two_p2_diverges_at_neg_two` (at $\lambda = -2, p = 2$: both LHS and RHS `¬ Summable`).
- **Formalization**: [`DifferenceSeries.lean`](Papers/arxiv_2308_15013/DifferenceSeries.lean) proves `shifted_harmonic_series` (`n < m`), `theorem_5_one`, and `theorem_5_two` under `1 ≤ p, -1 < lam, lam ≠ 0`.

### 5. Omitted $n \ge p$ and $\lambda > 0$ in Theorem 6 and Corollary 7 (`main.tex:356-385`)

- **Note**: Theorem 6 (`main.tex:356-362`, `eq. (44)`) and Corollary 7 (`main.tex:374-385`) state only $p \ge 1$, omitting both $n \ge p$ (required so that the Hurwitz shift $x = n - p + 1$ satisfies the paper's own constraint $x > 0$ at `main.tex:367`, and so $(1-x)^{n-p}$ in `eq. (42)` has non-negative integer exponent) and a positivity requirement $\lambda > 0$ (matching the change-of-variables interval $[0, 1/\lambda]$ in `main.tex:330` and needed for convergence of the left-hand series across $1 \le p \le n$).
- **Counterexample**: [`ProductHurwitz.lean`](Papers/arxiv_2308_15013/ProductHurwitz.lean) proves `Papers.arxiv_2308_15013.theorem_6_diverges_at_neg_seven_thirds`, showing that at $\lambda = -7/3, p = 2, n = 3$ (so $1 \le p \le n$, all binomial denominators on the left-hand side are nonzero, and all rising factorials $\langle 2 + m \rangle_{3, -7/3}$ on the right-hand side are nonzero), the right-hand series $\sum_{m=0}^\infty \langle 2 + m \rangle_{3,-7/3}^{-1}$ is summable while the left-hand series diverges (`¬ Summable`).
- **Formalization**: [`ProductHurwitz.lean`](Papers/arxiv_2308_15013/ProductHurwitz.lean) proves `theorem_6`, `corollary_7_hurwitz`, `corollary_7_binom`, and the combined `corollary_7` under `1 ≤ p`, `p ≤ n`, and `0 < lam`.

### 6. Minor prose and typesetting typos in `main.tex`

- `main.tex:76`: Prints "$H_0 = 1$", whereas the constant term of `eq. (1)` (`-\log(1-t)/(1-t) = \sum_{n=1}^\infty H_n t^n` at `main.tex:74`) gives $H_0 = 0$ (`harmonic 0 = 0` in `Mathlib`, used in `Section1.harmonic_gf`).
- `main.tex:146` (`eq. (17)`): Integrates $x^{n+r-1}$ with respect to $dp$ instead of $dx$.
- `main.tex:225` (`eq. (28)`): Prints a double equals sign `==` and $(p-1)!$ instead of $(k-1)!$ in the denominator of the second expression.
- `main.tex:227` (`eq. (28)`): Omits the argument $(t)$ in $\int_0^1 \mathrm{Li}_{p,\lambda} t^j dt$.
- `main.tex:330` (`eq. (42)`): Omits the subscript $\lambda$ in $e^{n-p+1-\lambda}(-t)$ (intended $e_\lambda^{n-p+1-\lambda}(-t)$).
- `main.tex:350`: Omits the subscript $n,\lambda$ on the left-hand side of $\langle x \rangle = x(x+\lambda)\cdots(x+(n-1)\lambda)$ (intended $\langle x \rangle_{n,\lambda}$).

## Source & Attribution

- **Title**: *Some identities on degenerate harmonic and degenerate higher-order harmonic numbers*
- **Author(s)**: Taekyun Kim, Dae San Kim
- **Copyright**: Copyright © 2023 Taekyun Kim, Dae San Kim (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.15013 (`arXiv:2308.15013v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, Section 1 background identities (including the $\lambda \to 0$ limits at `main.tex:103, 108, 119, 124, 135, 370`), and Section 2 results (Equations `(1)`–`(44)`, Theorems 1–6, and Corollary 7, together with their restatement in Section 3) of `main.tex` (`arXiv:2308.15013`). Every theorem is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external axioms or open conjectures, strictly inside `namespace Papers.arxiv_2308_15013` on canonical `Mathlib` and `PaperLib` carriers (`Harmonic.genHarmonic`, `degenerateDescFactorial`, `Real.degenerateExp`, `harmonic`, `descPochhammer`, `ascPochhammer`, `Ring.choose`, `Real.rpow`, `Complex.cpow`, `Complex.Gamma`, `Complex.betaIntegral`, `intervalIntegral`, `MeasureTheory.integral`, and `tsum`/`HasSum`/`Summable`).

Several identities in `main.tex` omit sharp convergence or parameter-domain hypotheses (`1 - \lambda < \mathrm{Re}(s)` in `eq. (12)`, `-1 < \lambda` in Theorems 1–5, `n \ge 2` in `eqs. (31)-(32)`, and `1 \le p \le n` with `0 < \lambda` in Theorem 6 and Corollary 7). The Lean theorems state and prove each identity on its sharp repaired domain and pair these repairs with explicit counterexample theorems under standard Lean axioms; see `## Formalization Notes` for details.

## Module and Declaration Map

- [`Papers/arxiv_2308_15013/`](Papers/arxiv_2308_15013/): root module re-exporting the submodules below.
- [`Defs.lean`](Papers/arxiv_2308_15013/Defs.lean):
  - Degenerate rising factorials and binomial coefficients (`eq. (7)`, `main.tex:350`, `main.tex:382`) built on canonical `PaperLib` `degenerateDescFactorial`: `degenRising`, `degenRising_eq_ascPochhammer`, `degenRising_eq_degenerateDescFactorial`, `degenRising_eq_degenerateDescFactorial_neg`, `degenBinom`, `degenBinom_one_eq_ringChoose`.
  - Normalized coefficients and special functions: `degenCoeff`, `degenCoeff_eq_prod_one_sub`, `degenCoeff_eq_neg_one_pow_mul_ringChoose`, `degenCoeff_eq_ringChoose`, `degenLog` (`main.tex:98`), `degenPolylog` (`eq. (9)`), `degenHarmonic` (`eq. (11)`), `degenHigherHarmonic` (`eq. (14)`), `degenZeta` (`eq. (12)`), `polylogMoment` (`eq. (16)`), `degenHarmonicProd` (`eq. (40)`), `degenHurwitzZeta` (`main.tex:365`).
- [`Section1.lean`](Papers/arxiv_2308_15013/Section1.lean):
  - Gamma-Beta identities (`eqs. (4)-(5)`): `integral_pow_mul_one_sub_pow`, `integral_pow_mul_one_sub_pow_eq_choose`, `integral_pow_mul_one_sub_pow_eq_beta`.
  - Polynomial growth bounds: `degenCoeff_abs_le`, `degenCoeff_abs_le_const`, `degenHigherHarmonic_abs_le_rpow`, `degenHigherHarmonic_abs_le_const`.
  - Degenerate exponential, logarithm, and polylogarithm identities (`eqs. (6)-(9), (24)`): `degenLog_degenExp` and `degenExp_degenLog` on canonical `PaperLib` `Real.degenerateExp`, `degenLog_one_add_eq_tsum`, `summable_degenPolylog_of_abs_lt_one`, `degenPolylog_one_eq_neg_degenLog`, `hasDerivAt_degenPolylog`, `hasDerivAt_degenPolylog_of_ne_zero`, `continuousOn_degenPolylog_Icc`, `degenPolylog_one_eq_degenZeta`.
  - Classical $\lambda \to 0$ limits (`main.tex:103, 108, 119, 124, 135`) using `PaperLib` `Harmonic.genHarmonic` and `Mathlib` `harmonic` / `riemannZeta`: `degenLog_tendsto_log`, `degenCoeff_tendsto_one`, `degenHarmonic_tendsto_harmonic`, `degenHigherHarmonic_tendsto_genHarmonic`, `degenPolylog_tendsto`, `degenZeta_tendsto`.
  - Generating functions and zeta convergence (`eqs. (1), (10), (12), (13)`): `harmonic_gf`, `neg_degenLog_div_one_sub_eq_tsum`, `degenPolylog_div_one_sub_eq_tsum`, `summable_degenZeta_of_lt`, `degenZeta_natCast`, `degenZeta_diverges_at_neg_two`, and `intervalIntegral_tsum_of_summable_integral_norm`.
- [`MomentAndSeries.lean`](Papers/arxiv_2308_15013/MomentAndSeries.lean):
  - Moment recurrence and base cases (`eqs. (17)-(22)`): `polylogMoment_eq_tsum`, `polylogMoment_recurrence`, `polylogMoment_eq_zeta_sum_add`, `integral_pow_mul_one_sub_rpow`, `factorial_div_prod_eq_inv_ringChoose_mul`, `polylogMoment_one_eq_factorial_sum`, `polylogMoment_one`.
  - Main results: `theorem_1` (`eq. (23)`, Theorem 1), `theorem_2_general`, `theorem_2_factorial`, `theorem_2_two` (`eqs. (25)-(27)`, Theorem 2), `series_moment_identity`, `theorem_3` (`eqs. (28)-(30)`, Theorem 3), and `theorem_1_3_zeta_diverges_at_neg_two`.
- [`DifferenceSeries.lean`](Papers/arxiv_2308_15013/DifferenceSeries.lean):
  - Binomial/moment transformations (`eqs. (31)-(33)`): `eq31_series_eq_polylogMoment_sum`, `eq32_series_eq_polylogMoment_sum`, `eq32_eq_harmonic_series`, `eq33_series_eq_choose`.
  - Main results: `theorem_4` (Theorem 4), `shifted_harmonic_series` (`eq. (36)`), `theorem_5_one` (`eq. (37)`, Theorem 5), `theorem_5_two` (`eq. (38)`, Theorem 5), and counterexamples `theorem_4_diverges_at_neg_two`, `theorem_5_two_diverges_at_neg_two`, `theorem_5_two_p2_diverges_at_neg_two`.
- [`ProductHurwitz.lean`](Papers/arxiv_2308_15013/ProductHurwitz.lean):
  - Product-sum bounds and generating function (`eqs. (39)-(40)`): `degenHarmonicProd_bound`, `summable_degenHarmonicProd_div_choose`, `neg_degenLog_div_one_sub_pow_eq_tsum`.
  - Integral representations, Hurwitz zeta evaluations, and $\lambda \to 0$ limit (`eqs. (41)-(44)`, `main.tex:370`): `series_eq_integral_degenLog`, `integral_degenLog_subst`, `theorem_6` (Theorem 6), `corollary_7_hurwitz`, `corollary_7_binom`, `corollary_7` (Corollary 7), `degenHurwitzZeta_tendsto`, and `theorem_6_diverges_at_neg_seven_thirds`.
