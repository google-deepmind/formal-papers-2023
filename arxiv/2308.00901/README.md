# Higher-Order Degenerate Harmonic Numbers Related to Degenerate Riemann Zeta Function

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the paper:

> Taekyun Kim and Dae San Kim, *"Higher-order degenerate harmonic numbers related to degenerate Riemann zeta function"*, `arXiv:2308.00901v1` (`2023-08-01`), https://arxiv.org/abs/2308.00901.

## Formalization Notes

The notes below record statement discrepancies identified while formalizing Taekyun Kim and Dae San Kim, *"Higher-order degenerate harmonic numbers related to degenerate Riemann zeta function"*, `arXiv:2308.00901v1` (`2023-08-01`, `main.tex`). Each item cites the compiled source location, explains the mathematical boundary condition, points to a compiling counterexample in `Papers/arxiv_2308_00901/` satisfying the paper's standing assumptions, and cites the sharp amended theorem.

---

### 1. Convergence Threshold in $\lambda$ for $\zeta_\lambda(s)$, Theorem 3, and Equation (30)

- **Source location**: `arXiv:2308.00901v1` (`main.tex`), Section 2:
  - Equation (12), lines 138–141: defines $\zeta_\lambda(s) = \sum_{n=1}^\infty \frac{(-\lambda)^{n-1}(1)_{n,1/\lambda}}{n^s (n-1)!}$ for $\lambda \in \mathbb{R}$ (standing assumption, line 77) and $s \in \mathbb{C}$ with $\mathrm{Re}(s) > 1$.
  - Theorem 3, lines 204–209: states $\int_0^\infty \frac{\log_\lambda(1+x)}{x(1+x)}\,dx = \mathrm{Li}_{2,-\lambda}(1) = \zeta_{-\lambda}(2)$ without restricting $\lambda \in \mathbb{R}$.
  - Equation (30), lines 267–269: states $-\int_0^1 \frac{1}{x}\log_\lambda(1-x)\,dx = \zeta_\lambda(2)$ without restricting $\lambda \in \mathbb{R}$.
- **Note**:
  For $\lambda \in \mathbb{R} \setminus \mathbb{Z}_{\ge 1}$, the coefficient $\frac{(-\lambda)^{n-1}(1)_{n,1/\lambda}}{(n-1)!} = \binom{n - 1 - \lambda}{n - 1}$ has asymptotic order $\frac{n^{-\lambda}}{\Gamma(1 - \lambda)}$ as $n \to \infty$, so the general term of $\zeta_\lambda(s)$ has magnitude comparable to $n^{-(\mathrm{Re}(s) + \lambda)}$. Consequently:
  1. When $\lambda < 0$, the condition $\mathrm{Re}(s) > 1$ in Equation (12) does not suffice for convergence of $\zeta_\lambda(s)$; the series converges absolutely on the shifted half-plane $\mathrm{Re}(s) > 1 - \lambda$ (and for all $s \in \mathbb{C}$ when $\lambda \in \mathbb{Z}_{\ge 1}$, where the series terminates). For instance, at $\lambda = -1 \neq 0$ and $s = 2$ ($\mathrm{Re}(2) = 2 > 1$), $(1)_{n, -1} = n!$, so the $n$-th term of $\zeta_{-1}(2)$ is $\frac{n!}{n^2 (n-1)!} = \frac{1}{n}$, which diverges.
  2. In Theorem 3, both the improper integral $\int_0^\infty \frac{\log_\lambda(1+x)}{x(1+x)}\,dx$ and the series $\zeta_{-\lambda}(2)$ converge if and only if $\lambda < 1$. For every $\lambda \ge 1$ — for example $\lambda = 1 \in \mathbb{R} \setminus \{0\}$, where $\log_1(1 + x) = x$, the integrand on $(0, \infty)$ is $\frac{1}{1 + x}$, and $\zeta_{-1}(2) = \sum_{n=1}^\infty \frac{1}{n}$ — both the integral and the series diverge to $+\infty$.
  3. Dually, in Equation (30), both $-\int_0^1 \frac{1}{x}\log_\lambda(1-x)\,dx$ and $\zeta_\lambda(2)$ converge if and only if $\lambda > -1$, diverging for every $\lambda \le -1$ (such as $\lambda = -1$, where $-\frac{1}{x}\log_{-1}(1 - x) = \frac{1}{1 - x}$ on $(0, 1)$).
- **Lean counterexamples**:
  - `Papers.arxiv_2308_00901.degRiemannZeta_counterexample_neg_one_two` (`ZetaIntegral.lean`): proves $(-1 : \mathbb{R}) \neq 0$, $1 < (2 : \mathbb{C}).\mathrm{re}$, and non-summability of the defining series of $\zeta_{-1}(2)$ in $\mathbb{C}$.
  - `Papers.arxiv_2308_00901.not_summable_degRiemannZetaReal_two_of_le` & `Papers.arxiv_2308_00901.not_integrableOn_neg_degLogOneAdd_div_Ioo_of_le` (`ZetaIntegral.lean`): prove divergence of $\zeta_\lambda(2)$ and non-integrability of $-\frac{1}{x}\log_\lambda(1 - x)$ on $(0, 1)$ for all $\lambda \le -1$.
  - `Papers.arxiv_2308_00901.theorem3_counterexample_one`, `Papers.arxiv_2308_00901.not_integrableOn_degLogOneAdd_div_Ioi_of_le`, & `Papers.arxiv_2308_00901.not_summable_degRiemannZetaReal_two_neg_of_le` (`ZetaIntegral.lean`): prove non-integrability on $(0, \infty)$ and non-summability of $\zeta_{-\lambda}(2)$ for all $\lambda \ge 1$ (and explicitly at $\lambda = 1 \neq 0$).
- **Amended Lean statements**:
  - `Papers.arxiv_2308_00901.summable_degRiemannZeta` (`1 < s.re + lam`) and `Papers.arxiv_2308_00901.summable_degRiemannZeta_of_pos_nat` (`lam = m` with `1 ≤ m`).
  - `Papers.arxiv_2308_00901.integrableOn_degLogOneAdd_div_Ioi_iff` (`IntegrableOn ... (Ioi 0) ↔ lam < 1`), `Papers.arxiv_2308_00901.integral_degLogOneAdd_div_Ioi_eq_degPolylog`, `Papers.arxiv_2308_00901.degPolylog_two_neg_one_eq_degRiemannZetaReal`, `Papers.arxiv_2308_00901.integral_degLogOneAdd_div_Ioi_eq_degRiemannZetaReal`, and `Papers.arxiv_2308_00901.ofReal_integral_degLogOneAdd_div_Ioi_eq_degRiemannZeta` (all proved for the sharp domain $\lambda < 1$).
  - `Papers.arxiv_2308_00901.integrableOn_neg_degLogOneAdd_div_Ioo_iff` (`IntegrableOn ... (Ioo 0 1) ↔ -1 < lam`), `Papers.arxiv_2308_00901.integral_neg_degLogOneAdd_div_Ioo`, and `Papers.arxiv_2308_00901.intervalIntegral_neg_degLogOneAdd_div` (proved for the sharp domain $\lambda > -1$).

---

### 2. Initial Value $H_0$ in Introductory Recall Equation (4)

- **Source location**: `arXiv:2308.00901v1` (`main.tex`), Section 1, Equation (4), line 92 (compared with Equation 8 on line 109, Equation 9 on line 113, and Equation 10 on line 117).
- **Note**:
  Equation (4) writes $H_0 = 1$ alongside $H_n = 1 + \frac{1}{2} + \cdots + \frac{1}{n}$ ($n \ge 1$), whereas Equation (9) recalls the Conway–Guy identity $H_n^{(r)} = \binom{n+r-1}{n}(H_{n+r-1} - H_{r-1})$ for all $r \ge 1$ (and Equation 10 sets $H_{0,\lambda} = 0$). At $r = 1$ and $n = 1$, Equation (8) gives $H_1^{(1)} = H_1^{(0)} = 1$, while substituting $H_0 = 1$ into Equation (9) yields $\binom{1}{1}(H_1 - H_0) = 1 - 1 = 0 \neq 1$.
- **Lean counterexample**:
  - `Papers.arxiv_2308_00901.harmonic_zero_one_contradicts_hyperharmonic` (`Defs.lean`): shows that modifying `harmonic` solely at $n = 0$ to $H'_0 = 1$ does not satisfy Equation (9) at $r = 1, n = 1$.
- **Amended Lean statement**:
  - Using Mathlib's standard convention `harmonic 0 = 0`, `Papers.arxiv_2308_00901.hyperharmonic_eq_choose_self_mul_sub_harmonic` (`Defs.lean`) establishes Equation (9) for all $r \ge 1$ and $n \ge 0$.

## Source & Attribution

- **Title**: *Higher-order degenerate harmonic numbers related to degenerate Riemann zeta function*
- **Author(s)**: Taekyun Kim, Dae San Kim
- **Copyright**: Copyright © 2023 Taekyun Kim, Dae San Kim (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.00901 (`arXiv:2308.00901v1`, submitted `2023-08-01`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Design

All definitions, numbered equations, $\lambda \to 0$ classical limits, generating functions, binomial-inversion relations, and integral representations in Sections 1 and 2 of `arXiv:2308.00901v1` are formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`; zero custom axioms or external megatheorems). All paper-specific declarations reside in `namespace Papers.arxiv_2308_00901`.

To avoid division-by-zero artifacts at $\lambda = 0$ while preserving exact fidelity to the paper's falling-factorial expressions $(1)_{n, 1/\lambda} \lambda^{n-1}$ and $(-\lambda)^{n-1} (1)_{n, 1/\lambda}$ for $\lambda \neq 0$, the formalization introduces the polynomial kernels

$$\mathrm{degLogKernel}(\lambda, n) = \prod_{j=1}^{n-1} (\lambda - j), \qquad \mathrm{degPolylogKernel}(\lambda, n) = \prod_{j=1}^{n-1} (j - \lambda),$$

proves their exact equality with $(1)_{n, 1/\lambda} \lambda^{n-1}$ and $(-\lambda)^{n-1} (1)_{n, 1/\lambda}$ whenever $\lambda \neq 0$, and proves all $\lambda \to 0$ limits continuously across $\lambda = 0$. Similarly, `degPolylog` extends the open-disc series of Equation (7) to $(-\infty, 1]$ via iterated radial integration (matching `-degLogOneAdd` at weight $1$), so both the boundary evaluation $\mathrm{Li}_{2,-\lambda}(1) = \zeta_{-\lambda}(2)$ in Theorem 3 (for $\lambda < 1$) and the Möbius-transformed generating function in Theorem 6 on the full interval $|t| < 1$ hold directly on their natural domains. The informal open question posed at the end of Section 2 (lines 349–353) is not assumed anywhere; its weight-$1$ motivating identity (Equation 39) is proved in full away from the poles $\lambda \in \{1, \dots, k\}$.

Two statement discrepancies in `arXiv:2308.00901v1` (the parameter convergence threshold $\lambda < 1$ in Theorem 3 / $\lambda > -1$ in Equation 30 / $\mathrm{Re}(s) + \lambda > 1$ in Equation 12, and the $H_0 = 1$ typo in the recall Equation 4) are documented with compiling counterexamples and sharp amended theorems in `## Formalization Notes`.

## Module Overview

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2308_00901/`](Papers/arxiv_2308_00901/) | Top-level umbrella re-exporting all modules of the formalization. |
| [`Papers/arxiv_2308_00901/Defs.lean`](Papers/arxiv_2308_00901/Defs.lean) | Degenerate kernels, degenerate exponential and logarithm (`degLogOneAdd`, Eqs. 1–3), degenerate polylogarithm (`degPolylog`, Eqs. 6–7), sequences $H_{n,\lambda}$, $H_{n,\lambda}(\alpha)$, $\overline{H}_{n,\lambda}(\alpha)$, $\overline{H}_n(\alpha)$, $H_{n,\lambda}^{(r)}(\alpha)$, and $H_{n,\lambda}^{(r)}$, classical $\lambda \to 0$ limits, Section 1 recalls (Eqs. 4–9), and **Theorem 1** (binomial inversion). |
| [`Papers/arxiv_2308_00901/CombinatorialIdentities.lean`](Papers/arxiv_2308_00901/CombinatorialIdentities.lean) | Binomial-inversion identities for $H_{n,-\lambda}$ and $H_n$ (Eqs. 14, 15, 15-1), **Theorem 2** (Eq. 18), order-step recurrences for $\overline{H}_{n,\lambda}(\alpha)$, **Theorem 7** (Eqs. 35–36), **Theorem 5** (Eqs. 27–28), and closed-form hyperharmonic identities (line 126 & Eq. 39). |
| [`Papers/arxiv_2308_00901/ZetaIntegral.lean`](Papers/arxiv_2308_00901/ZetaIntegral.lean) | Degenerate Riemann zeta functions `degRiemannZeta` and `degRiemannZetaReal` (Eq. 12), convergence on $\mathrm{Re}(s) + \lambda > 1$, $\lambda \to 0$ limit to `riemannZeta`, generating series for $H_{n,\lambda}$ (Eqs. 13, 16, 20), unit-interval integral for $\zeta_\lambda(2)$ (Eq. 30), **Theorem 3** for $\lambda < 1$, and divergence counterexamples for $\lambda \ge 1$ / $\lambda \le -1$. |
| [`Papers/arxiv_2308_00901/GeneratingFunctions.lean`](Papers/arxiv_2308_00901/GeneratingFunctions.lean) | Generating functions on $|t| < 1$ for $H_{n,\lambda}(\alpha)$ (**Theorem 4**, Eq. 24), $H_{n,\lambda}^{(r)}(\alpha)$ (**Theorem 8**, Eq. 38), and $\overline{H}_{n,\lambda}(\alpha)$ (**Theorem 6**, Eqs. 32 & 32-1), transformed polylogarithm expansions at $t/(1 + t)$ (Eqs. 25–26, 33–34), and joint non-vacuity witness at $\lambda = 1/2$. |

## Main Theorem Correspondence

| Paper Item | Lean Declaration(s) |
|:--- |:--- |
| Theorem 1 (Binomial inversion) | `binomial_inversion_iff`, `binomial_inversion_ring_iff`, `binomial_inversion_le_iff` |
| Theorem 2 | `degHarmonic_neg_succ_div_eq_sum_descFactorial_of_ne_zero`, `descFactorial_succ_div_sq_mul_factorial_mul_pow_eq_sum`, `degHarmonic_neg_succ_div_eq_sum_degLogKernel`, `degLogKernel_succ_div_sq_mul_factorial_eq_sum` |
| Theorem 3 (repaired for $\lambda < 1$) | `integral_degLogOneAdd_div_Ioi_eq_degPolylog`, `degPolylog_two_neg_one_eq_degRiemannZetaReal`, `integral_degLogOneAdd_div_Ioi_eq_degRiemannZetaReal`, `ofReal_integral_degLogOneAdd_div_Ioi_eq_degRiemannZeta` |
| Theorem 4 | `hasSum_degHarmonicOrder_mul_pow`, `tsum_degHarmonicOrder_mul_pow` |
| Theorem 5 | `one_div_mul_degHarmonic_neg_eq_sum_degHarmonicOrder_two`, `degHarmonicOrder_two_eq_sum_degHarmonic_neg_div` |
| Theorem 6 | `hasSum_altDegHarmonicOrder_mul_pow`, `tsum_altDegHarmonicOrder_mul_pow` |
| Theorem 7 | `one_div_mul_altDegHarmonicOrder_pred_eq_sum`, `degHarmonicOrder_eq_sum_altDegHarmonicOrder_pred_div` |
| Theorem 8 | `hasSum_degHyperharmonicOrder_mul_pow`, `tsum_degHyperharmonicOrder_mul_pow` |
