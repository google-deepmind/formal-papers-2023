# Formalization of *Extended Blumberg–Dieckmann Series* (`arXiv:2306.12565`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Robert Reynolds,
*Extended Blumberg–Dieckmann Series* ([`arXiv:2306.12565`](https://arxiv.org/abs/2306.12565), v1).
Theorem 4.1 (Eq. (4.1)), Examples 1–30, Table 1, and six Case-1
counterexamples with adjusted formulations (Examples 6, 8, 9, 10, 20, and 23) are proved under **standard
Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) strictly inside
`namespace Papers.arxiv_2306_12565`, making explicit the §2 closed unit-disk (`0 ≤ m.im` /
`‖z‖ ≤ 1`, `z ≠ 1`), Gamma/Hurwitz–Lerch pole (`0 < Re(a)`, `k ≠ -1`), and complex half-plane
(`2 < Re(a)` for Example 6, `1/2 < Re(a)` for complex-log Example 20) domain hypotheses.

## Formalization Notes

This document records mathematical discrepancies identified during the formalization of
Robert Reynolds, *Extended Blumberg-Dieckmann Series*
([`arXiv:2306.12565`](https://arxiv.org/abs/2306.12565), `main.tex`).
All counterexamples and adjusted formulations below are proved under standard Lean axioms inside
`namespace Papers.arxiv_2306_12565`.

### 1. Example 6 (`main.tex:281-293`, `arXiv:2306.12565`): Complex Branch-Cut Discrepancy for $a \le 2$

- **Source location**: `main.tex:281-293`.
- **Note**: Example 6 writes a right-hand side containing
  $$3 \log\left(\frac{\sqrt{3} \left(\frac{\Gamma((a-2)/2)}{\Gamma((a-1)/2)}\right)^{1/3} \Gamma\left(\frac{a+1}{6}\right)}{((a-2)\sqrt{a-1})^{2/3} \Gamma\left(\frac{a-2}{6}\right)}\right) + \log 2.$$
  For real $1 < a < 2$, the quantities $(a-2)$, $\Gamma((a-2)/2)$, and $\Gamma((a-2)/6)$ are negative. Under the principal complex logarithm and power branches, the inner argument picks up the non-trivial phase factor $\exp(2\pi i / 3)$, shifting the right-hand side by $2\pi i$ relative to the real-valued left-hand side.
- **Disproof theorem (standard Lean axioms)**:
  `Papers.arxiv_2306_12565.ex6_counterexample` (`Papers/arxiv_2306_12565/LogGammaEvaluations.lean`) exhibits $a = 3/2$ where every Gamma argument avoids nonpositive integer poles, every factor is nonzero, and the literal principal-branch identity fails.
- **Formalization**:
  - `Papers.arxiv_2306_12565.ex6_evaluation` proves the real logarithmic identity on the sharp positive domain $2 < a$.
  - `Papers.arxiv_2306_12565.ex6_evaluation_complex` proves the literal principal-branch complex-logarithm formula across the complex right half-plane $2 < \mathrm{Re}(a)$ (via slit-plane argument bounds in `Papers/arxiv_2306_12565/Ex6BranchBounds.lean`).

### 2. Example 8 (`main.tex:313-336`, `arXiv:2306.12565`): Half-Integer Power Branch Cut on $\mathbb{C}$

- **Source location**: `main.tex:313-336`.
- **Note**: Example 8 multiplies fractional powers $\bigl(z_j\bigr)^{(-1)^j / 2}$ under the tacit power-combination rule $(u^a)^b = u^{ab}$ / $\prod_j u_j^{1/2} = (\prod_j u_j)^{1/2}$. While each ratio $u_j = \frac{\sin\alpha_j - 1}{\sin\alpha_j + 1} \cdot \frac{\sin\beta_j + 1}{\sin\beta_j - 1}$ is strictly positive for real $x, b$ with nonvanishing cosines, complex parameters allow the individual ratios to rotate across the nonpositive real ray $(-\infty, 0]$ and flip the sign of the principal square root.
- **Disproof theorem (standard Lean axioms)**:
  `Papers.arxiv_2306_12565.ex8_complex_counterexample` (`Papers/arxiv_2306_12565/BranchCutTrigProducts.lean`) witnesses $n = 1$, $x = -i \log 2$, $b = -1$, where all trigonometric denominators are nonzero and the literal complex identity fails ($\mathrm{LHS} = -\mathrm{RHS} \neq \mathrm{RHS}$).
- **Formalization**:
  `Papers.arxiv_2306_12565.prod_alternating_exp_csec_sin_ratio` proves the identity on the full real domain $x, b \in \mathbb{R}$ with $b \neq 0$ and nonvanishing endpoint cosines $\cos((2n+1)x) \neq 0$, $\cos((2n+1)x/b) \neq 0$.

### 3. Example 9 (`main.tex:341-357`, `arXiv:2306.12565`): Half-Integer Power Branch Cut on $\mathbb{C}$

- **Source location**: `main.tex:341-357`.
- **Note**: Like Example 8, Example 9 forms products of principal square roots $\bigl(\frac{(\sin\alpha_j + 1)^3(\sin\beta_j - 1)}{(\sin\alpha_j - 1)^3(\sin\beta_j + 1)}\bigr)^{(-1)^j / 2}$ whose bases remain positive on the real line but can cross $(-\infty, 0]$ for complex $x$.
- **Disproof theorem (standard Lean axioms)**:
  `Papers.arxiv_2306_12565.ex9_complex_counterexample` (`Papers/arxiv_2306_12565/BranchCutTrigProducts.lean`) witnesses $n = 1$, $x = 2 i \log 2$, where all denominators avoid $0$ yet the principal-branch identity fails.
- **Formalization**:
  `Papers.arxiv_2306_12565.prod_alternating_sin_ratio_quarter_half_one` proves the identity for all real $x \in \mathbb{R}$ with $\cos((2n+1)x) \neq 0$, $\cos((2n+1)x/2) \neq 0$, and $\cos((2n+1)x/4) \neq 0$.

### 4. Example 10 (`main.tex:362-396`, `arXiv:2306.12565`): Complex Power Branch Cut at $u = -1$

- **Source location**: `main.tex:362-396`.
- **Note**: Example 10 pairs reciprocal complex factors $u^{i\pi/2} \cdot (u^{-1})^{i\pi/2}$ under the principal complex power branch $z^w = \exp(w \operatorname{Log} z)$. Whenever $u \in (-\infty, 0)$, $\operatorname{Log}(u^{-1}) \neq -\operatorname{Log}(u)$ because $\arg(u) = \arg(u^{-1}) = \pi$, so $u^{i\pi/2} (u^{-1})^{i\pi/2} = \exp(-\pi^2) \neq 1$.
- **Disproof theorem (standard Lean axioms)**:
  `Papers.arxiv_2306_12565.ex10_complex_counterexample` (`Papers/arxiv_2306_12565/SymmetricTrigProducts.lean`) witnesses $n = 1$ and $x = 2\pi + 2iy$ with $\sinh(y)\sinh(2y) = 1$, where every denominator is nonzero and the $j = 0$ ratio equals $-1$, causing the left-hand side to differ from the right-hand side by $\exp(-\pi^2)$.
- **Formalization**:
  - `Papers.arxiv_2306_12565.prod_alternating_symm_sin_ratio_exp_csec` proves the complex identity on the full slit-plane locus where the $x$-ratio and $(2n+1)x$-ratio lie in $\mathbb{C} \setminus (-\infty, 0]$.
  - `Papers.arxiv_2306_12565.prod_alternating_symm_sin_ratio_exp_csec_real` proves the identity unconditionally on the real domain ($\cos((2n+1)x) \neq 0$, $\cos((2n+1)x/2) \neq 0$).

### 5. Example 23 (`main.tex:570-581`, `arXiv:2306.12565`): Parenthesization Typo in Denominator

- **Source location**: `main.tex:570-581`.
- **Note**: The compiled right-hand side denominator of Example 23 reads $\cos(m(1+2)n)^2 = \cos(3mn)^2$ instead of $\cos(m(1+2n))^2$, dropping parentheses around $1+2n$.
- **Disproof theorem (standard Lean axioms)**:
  `Papers.arxiv_2306_12565.ex23_literal_counterexample` (`Papers/arxiv_2306_12565/FunctionalEquations.lean`) proves that at $n = 2$ and $m = 1/4$, all denominators are nonzero and the literal formula with $\cos(m(1+2)n)^2$ is false.
- **Formalization**:
  `Papers.arxiv_2306_12565.sum_trig_quotient_sq` proves the corrected identity with denominator $2 \sin(2m) \cos(m(1+2n))^2$ across the entire nonvanishing complex domain.

### 6. Example 20 (`main.tex:510-520`, `arXiv:2306.12565`): Complex Logarithm Branch-Cut Crossing on $0 < \mathrm{Re}(a) < 1/2$

- **Source location**: `main.tex:510-520` (and restated in Table 1, `main.tex:712-717`).
- **Note**: Example 20 writes
  $$(-1)^{2/3} \Phi'\!\left(\sqrt[3]{-1}, 0, a\right) - \sqrt[3]{-1}\,\Phi'\!\left(-(-1)^{2/3}, 0, a\right) = \log\!\left(\frac{12\sqrt{3}\,\Gamma\!\left(\frac{a+1}{2}\right)\Gamma\!\left(\frac{a+4}{6}\right)^3}{\Gamma\!\left(\frac{a}{2}\right)\Gamma\!\left(\frac{a+1}{6}\right)^3}\right),$$
  with `main.tex:522` working over complex $a$ ($a = e^{ai}$ in the derivation). While the exponentiated equality holds across the full right half-plane $0 < \mathrm{Re}(a)$, the imaginary part of the left-hand side exceeds $\pi$ on the strip $0 < \mathrm{Re}(a) < 1/2$ for sufficiently large $\mathrm{Im}(a) > 0$ (along $a = 1/4 + i y$, $(\mathrm{Im}(\mathrm{LHS}(a)) - \pi) y$ tends to the positive limit $1/2$ as $y \to +\infty$). Under the principal branch $-\pi < \mathrm{Im}(\log z) \le \pi$, the literal complex logarithmic identity therefore fails by $2\pi i$ on this strip.
- **Disproof theorem (standard Lean axioms)**:
  `Papers.arxiv_2306_12565.ex20_complex_counterexample` (`Papers/arxiv_2306_12565/LogGammaEvaluations.lean`) proves the existence of $a = 1/4 + i y$ with $0 < \mathrm{Re}(a)$ where all four Gamma arguments avoid nonpositive integer poles and zeros, the inner quotient is nonzero, and the literal principal-branch `Complex.log` equality fails.
- **Formalization**:
  - `Papers.arxiv_2306_12565.exp_deriv_hurwitzLerchCont_cube_root_log_gamma` proves the exponentiated identity across the full right half-plane $0 < \mathrm{Re}(a)$.
  - `Papers.arxiv_2306_12565.deriv_hurwitzLerchCont_cube_root_log_gamma` proves the literal principal-branch `Complex.log` identity on the sharp half-plane $1/2 < \mathrm{Re}(a)$ (via $|\mathrm{Im}(\mathrm{LHS})| < \pi$ in `Papers/arxiv_2306_12565/CubeRootBranchBounds.lean`).
  - `Papers.arxiv_2306_12565.deriv_hurwitzLerchCont_cube_root_log_gamma_real` proves the real-logarithm identity unconditionally on $0 < a$.

## Source & Attribution

- **Title**: *Extended Blumberg-Dieckmann Series*
- **Author(s)**: Robert Reynolds
- **Copyright**: Copyright © 2023 Robert Reynolds (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.12565 (`arXiv:2306.12565v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

### Shared `PaperLib` Infrastructure
- `PaperLib/NumberTheory/LSeries/HurwitzLerchAbel.lean`: Analytic continuation
  `Complex.hurwitzLerchCont`, root-of-unity continuation `Complex.hurwitzLerchRoot`,
  polylogarithm continuation `Complex.polylogCont`, entire differentiability in `s`, and
  bridges to `HurwitzZeta.hurwitzLerchZeta`, `Complex.polylog`, `TauCeti.Polylog.polylog`,
  and `HurwitzZeta.expZeta`.
- `PaperLib/NumberTheory/LSeries/HurwitzZetaDerivative.lean`: Analytic continuation
  `Complex.hurwitzZetaCont`, regularized `Complex.hurwitzZetaReg`, generalized Stieltjes
  constants `Complex.generalizedStieltjesConstant`, Lerch's derivative formula
  (`HurwitzZeta.deriv_hurwitzZeta_eq_log_Gamma`), `hurwitzZetaReg 1 a = -Complex.digamma a`,
  `Complex.deriv_riemannZeta_neg_two`, and `Complex.deriv_riemannZeta_neg_one_eq_log_glaisher`.

### Paper Modules (`Papers/arxiv_2306_12565/`)
- `Papers/arxiv_2306_12565/`: Umbrella module re-exporting all fourteen leaves below.
- `Papers/arxiv_2306_12565/Basic.lean`: `csec`, `ccsc`, `catalanConstant`,
  `catalanConstant_eq_expZeta`, Example 2 (`sum_alternating_csec`), and `-1`-base
  `hurwitzLerchCont` evaluations and derivatives.
- `Papers/arxiv_2306_12565/FunctionalEquations.lean`: `hurwitzLerchCont_multisection`,
  Theorem 4.1 (`extended_blumberg_dieckmann_fslf`), Example 1 (`hurwitzLerchCont_alternate_fe`),
  Example 3 (`hurwitzLerchCont_cubic_fe`), Example 4 (`hurwitzLerchCont_quintic_fe`),
  Example 16 (`sum_hurwitzLerchCont_eq_polylogCont`), Example 23
  (`sum_trig_quotient_sq` + `ex23_literal_counterexample`), and Example 28
  (`sum_alternating_polylogCont`).
- `Papers/arxiv_2306_12565/ComplexZetaGamma.lean`: right-half-plane Euler–Maclaurin
  continuation, holomorphy, conjugation, and complex Gamma triplication bridges.
- `Papers/arxiv_2306_12565/ComplexDigamma.lean`: Binet-style complex digamma identity and
  imaginary difference bounds on the right half-plane.
- `Papers/arxiv_2306_12565/ComplexBeta.lean`: right-half-plane complex Beta improper integral
  (`complex_betaIntegral_Ioi`) and Gamma-ratio real/imaginary sign bounds.
- `Papers/arxiv_2306_12565/CubeRootTriplicationBounds.lean`: exponentiated complex triplication
  identity and `|Im(LHS)| < π` bound for Example 5.
- `Papers/arxiv_2306_12565/CubeRootBranchBounds.lean`: exponentiated identity (`0 < a.re`),
  `|Im(LHS)| < π` on `1 / 2 < a.re`, and large-`y` branch-cut crossing asymptotics for
  Example 20.
- `Papers/arxiv_2306_12565/Ex6BranchBounds.lean`: slit-plane argument bounds across `2 < z.re`
  for Example 6 (`ex6_slitPlane_data`).
- `Papers/arxiv_2306_12565/LogGammaEvaluations.lean`: cube-root log-Gamma and digamma evaluations
  for Examples 5 (`deriv_hurwitzLerchCont_cube_root_triplication`, `_real`), 6
  (`ex6_counterexample`, `ex6_evaluation`, `ex6_evaluation_complex`), 20
  (`exp_deriv_hurwitzLerchCont_cube_root_log_gamma`, `deriv_hurwitzLerchCont_cube_root_log_gamma`,
  `_real`, `ex20_complex_counterexample`), and 21 (`hurwitzLerchCont_cube_root_one_eq_digamma`).
- `Papers/arxiv_2306_12565/GammaRatioEvaluations.lean`: `(2n+1)`-section Gamma-ratio, digamma,
  and Beta-integral evaluations for Examples 11 (`prod_exp_deriv_hurwitzLerchCont_eq_gamma_ratio`,
  `_real`), 26 (`prod_exp_deriv_polylogCont_eq_gamma_ratio`), 27
  (`sum_alternating_log_one_add_exp_eq_digamma`), and 30
  (`prod_exp_deriv_hurwitzLerchCont_eq_integral_Ioi`, `_real`).
- `Papers/arxiv_2306_12565/ConstantAndStieltjesEvaluations.lean`: derivative-sum and generalized
  Stieltjes evaluations (Examples 12–15, 17–19, 24, 25).
- `Papers/arxiv_2306_12565/TrigonometricProducts.lean`: `sinRatio` and Examples 7
  (`prod_alternating_cos_add_sin`), 22 (`prod_alternating_sin_ratio_exp_csec`), and 29
  (`prod_alternating_euler_csec_sin`).
- `Papers/arxiv_2306_12565/BranchCutTrigProducts.lean`: `realSinRatio`,
  `prod_realSinRatio_pow_div_cpow`, Example 8 (`prod_alternating_exp_csec_sin_ratio` +
  `ex8_complex_counterexample`), and Example 9 (`prod_alternating_sin_ratio_quarter_half_one` +
  `ex9_complex_counterexample`).
- `Papers/arxiv_2306_12565/SymmetricTrigProducts.lean`: Example 10
  (`prod_alternating_symm_sin_ratio_exp_csec`, `prod_alternating_symm_sin_ratio_exp_csec_real`,
  and `ex10_complex_counterexample`).

## Source Correspondence

| Paper Result | `main.tex` Lines | Lean Declaration(s) |
|---|---|---|
| Theorem 4.1, Eq. (4.1) | 200–210 | `extended_blumberg_dieckmann_fslf` |
| Example 1 | 215–224 | `hurwitzLerchCont_alternate_fe` |
| Example 2 | 229–235 | `sum_alternating_csec` |
| Example 3, Eq. (4.4) | 240–247 | `hurwitzLerchCont_cubic_fe` |
| Example 4 | 252–263 | `hurwitzLerchCont_quintic_fe` |
| Example 5 | 268–276 | `deriv_hurwitzLerchCont_cube_root_triplication`, `deriv_hurwitzLerchCont_cube_root_triplication_real` |
| Example 6 | 281–293 | `ex6_counterexample`, `ex6_evaluation`, `ex6_evaluation_complex` |
| Example 7 | 298–308 | `prod_alternating_cos_add_sin` |
| Example 8 | 313–336 | `prod_alternating_exp_csec_sin_ratio`, `ex8_complex_counterexample` |
| Example 9 | 341–357 | `prod_alternating_sin_ratio_quarter_half_one`, `ex9_complex_counterexample` |
| Example 10 | 362–396 | `prod_alternating_symm_sin_ratio_exp_csec`, `prod_alternating_symm_sin_ratio_exp_csec_real`, `ex10_complex_counterexample` |
| Example 11, Eq. (4.12) | 401–410 | `prod_exp_deriv_hurwitzLerchCont_eq_gamma_ratio`, `prod_exp_deriv_hurwitzLerchCont_eq_gamma_ratio_real` |
| Example 12 | 415–425 | `sum_deriv_hurwitzLerchCont_one_half` |
| Example 13 | 430–437 | `sum_deriv_hurwitzLerchCont_neg_one_half` |
| Example 14 | 442–449 | `sum_deriv_hurwitzLerchCont_neg_one_add_one` |
| Example 15 | 454–460 | `sum_deriv_hurwitzLerchCont_neg_two_add_one` |
| Example 16, Eq. (4.17) | 465–473 | `sum_hurwitzLerchCont_eq_polylogCont` |
| Example 17 | 478–484 | `sum_deriv_polylogCont_cube_root_zero` |
| Example 18 | 489–495 | `sum_deriv_polylogCont_cube_root_neg_one` |
| Example 19 | 500–505 | `sum_deriv_polylogCont_cube_root_one` |
| Example 20 | 510–520 | `exp_deriv_hurwitzLerchCont_cube_root_log_gamma`, `deriv_hurwitzLerchCont_cube_root_log_gamma`, `deriv_hurwitzLerchCont_cube_root_log_gamma_real`, `ex20_complex_counterexample` |
| Example 21 | 525–532 | `hurwitzLerchCont_cube_root_one_eq_digamma` |
| Example 22 | 537–565 | `prod_alternating_sin_ratio_exp_csec` |
| Example 23 | 570–581 | `sum_trig_quotient_sq`, `ex23_literal_counterexample` |
| Example 24 | 586–598 | `sum_deriv_hurwitzLerchCont_one_stieltjes` |
| Example 25 | 603–618 | `sum_deriv_deriv_hurwitzLerchCont_one_stieltjes` |
| Example 26 | 623–630 | `prod_exp_deriv_polylogCont_eq_gamma_ratio` |
| Example 27 | 635–642 | `sum_alternating_log_one_add_exp_eq_digamma` |
| Example 28 | 647–655 | `sum_alternating_polylogCont` |
| Example 29 | 661–668 | `prod_alternating_euler_csec_sin` |
| Example 30 | 674–681 | `prod_exp_deriv_hurwitzLerchCont_eq_integral_Ioi`, `prod_exp_deriv_hurwitzLerchCont_eq_integral_Ioi_real` |
| Table 1 | 687–732 | Restates Examples 5, 13–15, 17–20, 26, 29, and 30 |

## Case-1 Repairs and Domain Notes

Six statements in the paper require domain restrictions, branch-cut boundaries, or parenthesization
repairs under standard complex principal-branch conventions; in each case both a literal
counterexample and a sharp corrected evaluation are proved under standard Lean axioms (see
`## Formalization Notes`):

- **Example 6**: Principal-branch complex log fails at $a = 3/2$ (`ex6_counterexample`); the real logarithmic identity holds on $2 < a$ (`ex6_evaluation`), and the literal complex-logarithm identity holds across the complex right half-plane $2 < \mathrm{Re}(a)$ (`ex6_evaluation_complex`).
- **Examples 8–9**: Complex half-integer power identities fail at complex branch-cut crossings (`ex8_complex_counterexample`, `ex9_complex_counterexample`), and hold across the full real nonvanishing domain (`prod_alternating_exp_csec_sin_ratio`, `prod_alternating_sin_ratio_quarter_half_one`).
- **Example 10**: Complex power inversion fails where the sine-ratio crosses $(-\infty, 0]$ (`ex10_complex_counterexample`), and holds on the slit-plane locus (`prod_alternating_symm_sin_ratio_exp_csec`) and unconditionally on the real domain (`prod_alternating_symm_sin_ratio_exp_csec_real`).
- **Example 20**: Principal-branch complex log fails on $0 < \mathrm{Re}(a) < 1/2$ for large imaginary parts where $\mathrm{Im}(\mathrm{LHS}) > \pi$ (`ex20_complex_counterexample`); the exponentiated identity holds across $0 < \mathrm{Re}(a)$ (`exp_deriv_hurwitzLerchCont_cube_root_log_gamma`), the literal complex-logarithm identity holds on $1/2 < \mathrm{Re}(a)$ (`deriv_hurwitzLerchCont_cube_root_log_gamma`), and the real-logarithm identity holds for $0 < a$ (`deriv_hurwitzLerchCont_cube_root_log_gamma_real`).
- **Example 23**: Literal $\cos(m(1+2)n)^2$ fails at $n = 2, m = 1/4$ (`ex23_literal_counterexample`), repaired to $\cos(m(1+2n))^2$ (`sum_trig_quotient_sq`).
- **Tacit domain hypotheses & editorial notes**:
  - Functional equations and polylogarithm identities from Theorem 4.1 (`main.tex:200-210`) make explicit the §2 unit-disk condition (`0 ≤ m.im` / `‖z‖ ≤ 1`), singularity exclusion (`z ≠ 1` / `cos((2n+1)m) ≠ 0` and `z^3 ≠ 1`, `z^5 ≠ -1`), nonpositive-integer pole exclusion (`∀ r : ℕ, r + a ≠ 0`), and `k ≠ -1` in Example 28 (`sum_alternating_polylogCont`, guarding the simple pole of `hurwitzZeta · 1`). Complex Gamma/digamma/Stieltjes/Beta identities (`Examples 5, 11, 21, 24, 25, 30`) are proved on the full right half-plane (`0 < Re(a)`, `0 < Re(x)`).
  - Editorial typesetting typos: Example 19 (`main.tex:503`, and its Table 1 copy at `main.tex:711`) includes a stray `1,` inside `Li_1'(1, -(-1)^{2/3})`, and Example 28 (`main.tex:650`) omits an opening parenthesis in `-1)^j`; both are formalized with their intended mathematical meaning.
