# Formalization of *Stringent bounds for the non-zero Bernoulli numbers*

> This formalization is of v7 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yogesh J. Bagul, *"Stringent bounds for the non-zero Bernoulli numbers"* (`arXiv:2303.14532v7`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Source paper: Yogesh J. Bagul, *"Stringent bounds for the non-zero Bernoulli numbers"*, `arXiv:2303.14532v7` (`Bounds_Bernoulli.tex`).

### 1. Boundary Equality at $k = 1$ in Theorem 2.6 (eq. `(2.7)`)

- **Compiled statement**: Theorem 2.6 states that for all $k \in \mathbb{N}$ ($k \ge 1$), with $\alpha = 1$ and $\beta = 9\left(1 - \frac{8}{\pi^2}\right)$,
  $$\frac{2 \cdot (2k)!}{\pi^{2k}(2^{2k} - 1)} \frac{3^{2k}}{3^{2k} - \alpha} < |B_{2k}| < \frac{2 \cdot (2k)!}{\pi^{2k}(2^{2k} - 1)} \frac{3^{2k}}{3^{2k} - \beta}.$$
- **Note**: Because $\beta = h(2)$ is defined as the boundary value of the strictly decreasing function $h(x) = 3^x \left[1 - \frac{1}{(1 - 2^{-x})\zeta(x)}\right]$ at $x = 2$, evaluating at $k = 1$ ($2k = 2$) yields exact equality on the right-hand side:
  $$|B_2| = \frac{1}{6} = \frac{2 \cdot 2!}{\pi^2 (2^2 - 1)} \frac{3^2}{3^2 - 9(1 - 8/\pi^2)}.$$
  Thus the strict upper inequality `<` fails at $k = 1$.
- **Formalization**:
  - Counterexample at $k = 1$: `Papers.arxiv_2303_14532.thm2_6_eq_at_one` and `Papers.arxiv_2303_14532.thm2_6_strict_counterexample_at_one` in `Papers/arxiv_2303_14532/BestConstants.lean`.
  - Corrected statements: `Papers.arxiv_2303_14532.thm2_6_non_strict` (non-strict upper inequality `≤` for all $k \ge 1$) and `Papers.arxiv_2303_14532.thm2_6_strict_of_two_le` (strict upper inequality `<` for all $k \ge 2$).

### 2. Boundary Equality at $k = 1$ in Conjecture 1 (Section 3)

- **Compiled statement**: Conjecture 1 (Section 3, Conclusion) states that for all $m, k \in \mathbb{N}$ with $m \ge 2$ ($k \ge 1$), with $\alpha' = 1$ and $\beta' = p_m^2\left[1 - \frac{8}{\pi^2} \prod_{n=1}^{m-1} \frac{p_n^2}{p_n^2 - 1}\right]$,
  $$\prod_{n=1}^{m-1}\left(\frac{p_n^{2k}}{p_n^{2k} - 1}\right) \times \frac{p_m^{2k}}{p_m^{2k} - \alpha'} < \frac{\pi^{2k}(2^{2k} - 1)}{2 \cdot (2k)!} |B_{2k}| < \prod_{n=1}^{m-1}\left(\frac{p_n^{2k}}{p_n^{2k} - 1}\right) \times \frac{p_m^{2k}}{p_m^{2k} - \beta'}.$$
- **Note**: Because $\beta' = h_m(2)$ is defined as the boundary value of the strictly decreasing function $h_m(x) = p_m^x \left(1 - \frac{1}{\zeta_m(x)}\right)$ at $x = 2$, evaluating at $k = 1$ ($2k = 2$) yields exact equality on the right-hand side for every $m \ge 2$:
  $$\frac{\pi^2(2^2 - 1)}{2 \cdot 2!} |B_2| = \frac{\pi^2}{8} = \prod_{n=1}^{m-1}\left(\frac{p_n^2}{p_n^2 - 1}\right) \times \frac{p_m^2}{p_m^2 - \beta'}.$$
  Thus the strict upper inequality `<` fails at $k = 1$.
- **Formalization**:
  - Counterexample at $k = 1$: `Papers.arxiv_2303_14532.thm2_8_eq_at_one` and `Papers.arxiv_2303_14532.thm2_8_strict_counterexample_at_one` in `Papers/arxiv_2303_14532/BestConstants.lean`.
  - Proved statements (resolving Conjecture 1): `Papers.arxiv_2303_14532.thm2_8_non_strict` (non-strict upper inequality `≤` for all $m \ge 2, k \ge 1$) and `Papers.arxiv_2303_14532.thm2_8_strict_of_two_le` (strict upper inequality `<` for all $m \ge 2, k \ge 2$).

### 3. Boundary Equality at $k = 1$ in Remark 2.7 (Comparison with Alzer's Bound `(1.9)`)

- **Compiled statement**: Remark 2.7 states that the lower bound in `(2.7)` is stronger than Alzer's lower bound `(1.9)` and that the upper bound in `(2.7)` satisfies the non-strict comparison `≤` against Alzer's upper bound `(1.9)` for all $k \in \mathbb{N}$ ($k \ge 1$), via $\beta (2^{2k} - 1) \le (2^\delta - 1) 3^{2k}$.
- **Note**: Since $\frac{\beta}{2^\delta - 1} = 3$, at $k = 1$ we have $3(2^2 - 1) = 9 = 3^2$, so both Bagul's upper bound `(2.7)` and Alzer's upper bound `(1.9)` equal $|B_2| = 1/6$. Thus non-strict `≤` holds for all $k \ge 1$ as stated in Remark 2.7, while strict `<` holds for all $k \ge 2$.
- **Formalization**:
  - Non-strict comparison for all $k \ge 1$: `Papers.arxiv_2303_14532.remark3_upper_le` in `Papers/arxiv_2303_14532/BestConstants.lean`.
  - Strict refinement for $k \ge 2$ and $k = 1$ boundary equality witnesses: `Papers.arxiv_2303_14532.remark3_upper_stronger`, `Papers.arxiv_2303_14532.remark3_upper_eq_at_one`, and `Papers.arxiv_2303_14532.remark3_upper_strict_counterexample_at_one`.

## Source & Attribution

- **Title**: *Stringent bounds for the non-zero Bernoulli numbers*
- **Author(s)**: Yogesh J. Bagul
- **Copyright**: Copyright © 2023 Yogesh J. Bagul (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.14532 (`arXiv:2303.14532v7`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live in `namespace Papers.arxiv_2303_14532` and operate on Mathlib's `_root_.bernoulli`, `riemannZeta`, and `Nat.nth Nat.Prime` together with `PaperLib.NumberTheory.BernoulliPolynomial.EvenBounds`:

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2303_14532/`](Papers/arxiv_2303_14532/) | Root export module re-exporting all formalization leaves |
| [`EulerProductBounds.lean`](Papers/arxiv_2303_14532/EulerProductBounds.lean) | Proposition 1.1 (`(1.11)`–`(1.12)`), `(1.4)`, `(1.7)`, `(1.13)`–`(1.14)`, Proposition 2.1 (`(2.1)`–`(2.3)`), Remark 2.2 (`(2.4)`), Proposition 2.3, Corollary 2.4 (`(2.5)`), and Remark 2.5 (`(2.6)`) |
| [`SievedZetaAsymptotics.lean`](Papers/arxiv_2303_14532/SievedZetaAsymptotics.lean) | Prime-sieved zeta function $\zeta_m(x) = \prod_{n=0}^{m-1}(1 - p_n^{-x})\zeta(x)$, exact value $\zeta_m(2)$, asymptotics as $x \to \infty$, logarithmic derivative $\zeta_m'(x)/\zeta_m(x)$, and tail bounds |
| [`SievedZetaSmallPrimeCert.lean`](Papers/arxiv_2303_14532/SievedZetaSmallPrimeCert.lean) | Certified rational partial-sum bounds proving the logarithmic-derivative sign inequality for $2 \le m \le 134$ |
| [`SievedZetaLogDeriv.lean`](Papers/arxiv_2303_14532/SievedZetaLogDeriv.lean) | Uniform logarithmic-derivative sign inequality $\zeta_m(x) - 1 < \sum_{n=0}^\infty \frac{\log p_{m+n} / \log p_m}{p_{m+n}^x - 1}$ for all $m \ge 1$ and $x \ge 2$ |
| [`BestConstants.lean`](Papers/arxiv_2303_14532/BestConstants.lean) | Auxiliary monotonicity function $h_m(x)$, Theorem 2.6 (`(2.7)`), Remark 2.7 (comparison with Alzer's bounds `(1.9)`), Conjecture 1 ($m \ge 2$), and $k = 1$ boundary equality witnesses |

## Key Formalized Results

- **Proposition 1.1 & Special Cases**: `prop1_1_i`, `prop1_1_ii`, `prop1_1_ii_gt_i`, `eqn1_4`, `eqn1_7`, `eqn1_13`, `eqn1_14`.
- **Proposition 2.1 & Remark 2.2**: `prop2_1`, `eqn2_2`, `eqn2_3`, `prop2_1_lhs_strictMono`, `remark1_eqn2_4`.
- **Proposition 2.3, Corollary 2.4 & Remark 2.5**: `prop2_2`, `cor1`, `remark2_eqn2_6`.
- **Auxiliary Function & Derivative Sign**: `bagulAuxFun`, `bagulAuxFun_two`, `tendsto_bagulAuxFun_atTop`, `deriv_bagulAuxFun`, `deriv_bagulAuxFun_neg`, `bagulAuxFun_strictAntiOn`, `sievedZetaReal_sub_one_lt_log_ratio_sum`.
- **Theorem 2.6**: `thm2_6_beta`, `thm2_6_beta_approx`, `thm2_6_non_strict`, `thm2_6_strict_of_two_le`, `thm2_6_lower_best_possible`, `thm2_6_upper_best_possible`, `thm2_6_eq_at_one`, `thm2_6_strict_counterexample_at_one`.
- **Remark 2.7**: `alzerDelta`, `two_rpow_alzerDelta`, `remark3_lower_stronger`, `remark3_upper_stronger`, `remark3_upper_le`, `remark3_upper_eq_at_one`, `remark3_upper_strict_counterexample_at_one`.
- **Conjecture 1**: `thm2_8_beta`, `thm2_8_beta_one`, `thm2_8_beta_bounds`, `thm2_8_non_strict`, `thm2_8_strict_of_two_le`, `thm2_8_lower_best_possible`, `thm2_8_upper_best_possible`, `thm2_8_eq_at_one`, `thm2_8_strict_counterexample_at_one`.

## Scope Notes

- Every mathematical proposition, theorem, corollary, remark, and Conjecture 1 in `arXiv:2303.14532v7` is formalized and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- In `arXiv:2303.14532v7`, Theorem 2.6 and Conjecture 1 state strict `<` on the upper bound for all $k \in \mathbb{N}$ ($k \ge 1$). At $k = 1$, $|B_2| = 1/6$ equals the upper bound identically; accordingly, `thm2_6_non_strict` and `thm2_8_non_strict` establish `≤` for all $k \ge 1$, `thm2_6_strict_of_two_le` and `thm2_8_strict_of_two_le` establish strict `<` for all $k \ge 2$, and `*_eq_at_one` / `*_strict_counterexample_at_one` record the $k = 1$ boundary equalities (see `## Formalization Notes`). Remark 2.7 already states non-strict `≤` for the upper-bound comparison with Alzer's bound `(1.9)` for all $k \ge 1$ (`remark3_upper_le`), with equality at $k = 1$ (`remark3_upper_eq_at_one`) and strict `<` for $k \ge 2$ (`remark3_upper_stronger`).
- Table 1 lists illustrative decimal approximations for $m = 1$, and Figure 1 plots the bound differences $E_1(k)$ and $E_2(k)$ for $k = 1, \dots, 12$; neither constitutes a theorem claim.
