# Solution of the Basel Problem Using the Feynman Integral Trick (`arXiv:2312.04608v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

**Paper:** F. L. Freitas, *Solution of the Basel problem using the Feynman integral trick*, `arXiv:2312.04608v2` (`basel.tex`).

The main theorem ($\sum_{n=1}^\infty \frac{1}{n^2} = \frac{\pi^2}{6}$), Apostol's identity recalled in Section 1, and every step of the Feynman-integral derivation for $\alpha \in [-2, 2]$ in Section 2 hold unconditionally as intended. Two auxiliary trigonometric identities displayed in Section 2 omit routine branch/sign hypotheses when stated in general form; both hypotheses hold unconditionally on the paper's parameter range $\alpha \in (-2, 2)$ with $u = \arccos(\alpha / 2) \in (0, \pi)$, and counterexamples alongside sharp amended theorems are formalized in [`ParametricIntegral.lean`](Papers/arxiv_2312_04608/ParametricIntegral.lean).

---

### 1. Principal-Branch Condition in the $\arctan$ Difference Identity (Line 80)

- **Source location (`arXiv:2312.04608v2`):** `basel.tex`, Section 2, Equation (9) (line 80).
- **Printed statement:**
  $$\arctan(x) - \arctan(y) = \arctan\left(\frac{x - y}{1 + xy}\right).$$
- **Discrepancy:** With the standard principal branch $\arctan : \mathbb{R} \to (-\pi / 2, \pi / 2)$, this equality holds when $xy > -1$ (so that $\arctan(x) - \arctan(y) \in (-\pi / 2, \pi / 2)$). When $xy < -1$ (even with $1 + xy \ne 0$), the left-hand side lies outside $(-\pi / 2, \pi / 2)$ and differs from the right-hand side by $\pm \pi$.
- **Concrete counterexample (`Papers.arxiv_2312_04608.arctan_two_sub_arctan_neg_two_ne`):** Taking $x = 2$ and $y = -2$ gives a nonvanishing denominator $1 + xy = -3 \ne 0$, yet $\arctan(2) - \arctan(-2) = 2 \arctan(2) > 0 > \arctan(-4 / 3)$.
- **Amended statement and verification on the paper's domain:**
  - `Papers.arxiv_2312_04608.arctan_sub_arctan` proves the sharp identity under the exact branch condition `-1 < x * y`.
  - In the paper's application at line 74, $x = (\alpha + 2) / \sqrt{4 - \alpha^2}$ and $y = \alpha / \sqrt{4 - \alpha^2}$ for $\alpha \in (-2, 2)$ satisfy $1 + xy = 2 / (2 - \alpha) > 0$, so $xy > -1$ holds throughout $(-2, 2)$ and line 86 (`Papers.arxiv_2312_04608.two_div_sqrt_mul_arctan_sub_eq`) holds without any extra hypothesis.

---

### 2. Sign Condition in the Half-Angle Identity (Line 92)

- **Source location (`arXiv:2312.04608v2`):** `basel.tex`, Section 2, Equation (11) (lines 89–93).
- **Printed statement:** After substituting $\alpha = 2 \cos u$,
  $$\sqrt{\frac{1 - \cos u}{1 + \cos u}} = \sqrt{\frac{2 \sin^2(u / 2)}{2 \cos^2(u / 2)}} = \tan\left(\frac{u}{2}\right).$$
- **Discrepancy:** Since $\sqrt{t^2} = |t|$, the ratio equals $|\tan(u / 2)|$ whenever $\cos(u / 2) \ne 0$, matching $\tan(u / 2)$ only when $\tan(u / 2) \ge 0$ (for instance on the principal interval $u \in [0, \pi)$). Outside intervals where $\tan(u / 2) \ge 0$, the sign is negated—even for choices of $u$ solving $\alpha = 2 \cos u$ with $\alpha \in (-2, 2)$.
- **Concrete counterexample (`Papers.arxiv_2312_04608.sqrt_one_sub_cos_div_one_add_cos_neg_pi_div_two_ne`):** Taking $u = -\pi / 2$ satisfies $2 \cos u = 0 \in (-2, 2)$ as well as nonvanishing denominators $1 + \cos u = 1 \ne 0$ and $\cos(u / 2) \ne 0$, yet
  $$\sqrt{\frac{1 - \cos(-\pi / 2)}{1 + \cos(-\pi / 2)}} = 1 \ne -1 = \tan\left(-\frac{\pi}{4}\right).$$
- **Amended statements and verification on the paper's domain:**
  - `Papers.arxiv_2312_04608.sqrt_one_sub_cos_div_one_add_cos_eq_abs_tan` establishes $\sqrt{(1 - \cos u) / (1 + \cos u)} = |\tan(u / 2)|$ for all $u \in \mathbb{R}$ with $\cos(u / 2) \ne 0$.
  - `Papers.arxiv_2312_04608.sqrt_one_sub_cos_div_one_add_cos` proves the unsigned identity $\sqrt{(1 - \cos u) / (1 + \cos u)} = \tan(u / 2)$ on $u \in [0, \pi)$.
  - For all $\alpha \in (-2, 2)$, choosing $u = \arccos(\alpha / 2)$ gives $u \in (0, \pi)$, so line 98 (`Papers.arxiv_2312_04608.arctan_sqrt_two_sub_div_two_add` and `Papers.arxiv_2312_04608.feynmanBaselIntegral_eq`) holds unconditionally on $[-2, 2]$.

## Source & Attribution

- **Title**: Solution of the Basel problem using the Feynman integral trick
- **Author**: F. L. Freitas
- **Copyright**: Copyright © 2023 F. L. Freitas (retained under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2312.04608 (`arXiv:2312.04608v2`, staged source `basel.tex`, `arXiv math.CA`, 2023-12-07)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original source work is provided under CC BY 4.0 without warranties of any kind, as set forth in Section 5 (Disclaimer of Warranties and Limitation of Liability) of https://creativecommons.org/licenses/by/4.0/legalcode.
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2312_04608/` and `Papers/arxiv-2312.04608/*.lean`) and companion documentation (`README.md`) constitute an AI-generated formalization adapted from the source preprint, translating its mathematical statements, derivations, and theorems into machine-checked Lean 4 code. No endorsement by, or affiliation with, the original author or copyright holder is implied.

## Mathematical Scope

This formalization covers all formalizable identities, calculations, and theorems in Sections 1 and 2 of F. L. Freitas, *"Solution of the Basel problem using the Feynman integral trick"* (`arXiv:2312.04608v2`, `basel.tex` lines 18–160; Section 3 is the qualitative concluding commentary). Every theorem is proved in **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, no auxiliary axioms, no open-conjecture hypotheses, and no reliance on pre-evaluated zeta or polylogarithm constants—following the paper's proof via parametric integration, differentiation under the integral sign, substitution, completing the square, elementary trigonometric reductions, the symmetry $I(2) = 4 I(0)$, and power-series term-by-term integration.

Routine domain hypotheses implicit in standard calculus notation are made explicit in Lean:
- $\alpha \in (-2, 2)$ and $\alpha \in [-2, 2]$ for convergence, differentiability under the integral sign, and closed-form evaluation of $I(\alpha)$, as well as $\alpha > -2$ for integrability of the substituted rational integrand $\int_0^1 (1 + \alpha u + u^2)^{-1}\,\mathrm{d}u$.
- $1$-based indexing (`n + 1` and `{n : ℕ // 1 ≤ n}`) alongside the `ℕ`-indexed form (where $1 / 0^2 = 0$), and $|x| < 1$ ($t > 0$ when $x = e^{-t}$) in the geometric and logarithmic series expansions.
- Two auxiliary trigonometric identities displayed in Section 2 (`basel.tex` lines 80 and 92) omit principal-branch / sign hypotheses; counterexamples and sharp amended statements are recorded in `## Formalization Notes`, and both conditions hold unconditionally on the paper's domain $\alpha \in (-2, 2)$ with $u = \arccos(\alpha / 2) \in (0, \pi)$.

## Section-to-Module Mapping

| Source Location (`basel.tex`, `arXiv:2312.04608v2`) | Module | Principal Lean Declarations |
|:--- |:--- |:--- |
| §1 Eq. (1) (line 23) & §2 Eq. (22) (line 158): $\sum_{n=1}^\infty \frac{1}{n^2} = \frac{\pi^2}{6}$ | [`BaselTheorem.lean`](Papers/arxiv_2312_04608/BaselTheorem.lean) | `Papers.arxiv_2312_04608.hasSum_one_div_nat_succ_sq_basel`, `Papers.arxiv_2312_04608.tsum_one_div_nat_succ_sq_basel`, `Papers.arxiv_2312_04608.hasSum_subtype_one_le_one_div_sq_basel`, `Papers.arxiv_2312_04608.tsum_subtype_one_le_one_div_sq_basel`, `Papers.arxiv_2312_04608.hasSum_one_div_nat_sq_basel`, `Papers.arxiv_2312_04608.tsum_one_div_nat_sq_basel`, `Papers.arxiv_2312_04608.tendsto_sum_Icc_one_div_nat_sq_basel` |
| §1 Eq. (2) (line 31): Apostol's identity $\sum_{n=1}^\infty \frac{1}{n^2} = \int_0^1 \int_0^1 \frac{\mathrm{d}x\,\mathrm{d}y}{1 - xy} = \frac{\pi^2}{6}$ | [`SeriesAndApostol.lean`](Papers/arxiv_2312_04608/SeriesAndApostol.lean), [`BaselTheorem.lean`](Papers/arxiv_2312_04608/BaselTheorem.lean) | `Papers.arxiv_2312_04608.integral_unit_square_one_div_one_sub_mul_eq_tsum`, `Papers.arxiv_2312_04608.integral_unit_square_dx_dy_one_div_one_sub_mul_eq_tsum`, `Papers.arxiv_2312_04608.setIntegral_unitSquare_one_div_one_sub_mul_eq_tsum`, `Papers.arxiv_2312_04608.integral_unit_square_one_div_one_sub_mul_basel`, `Papers.arxiv_2312_04608.integral_unit_square_dx_dy_one_div_one_sub_mul_basel`, `Papers.arxiv_2312_04608.setIntegral_unitSquare_one_div_one_sub_mul_basel` |
| §2 Eq. (3) (line 44) & Eq. (4) (line 50): $I(\alpha) = \int_0^\infty \ln(1 + \alpha e^{-x} + e^{-2x})\,\mathrm{d}x$ | [`ParametricIntegral.lean`](Papers/arxiv_2312_04608/ParametricIntegral.lean) | `Papers.arxiv_2312_04608.feynmanBaselIntegral`, `Papers.arxiv_2312_04608.feynmanBaselIntegral_def`, `Papers.arxiv_2312_04608.integrableOn_log_one_add_mul_exp_neg_add_exp_neg_two_mul`, `Papers.arxiv_2312_04608.continuousOn_feynmanBaselIntegral`, `Papers.arxiv_2312_04608.feynmanBaselIntegral_zero_eq`, `Papers.arxiv_2312_04608.integral_Ioi_log_one_add_exp_neg_two_mul` |
| §2 Eq. (5)–(6) (lines 56, 62): differentiation under the integral sign and $u = e^{-x}$ | [`ParametricIntegral.lean`](Papers/arxiv_2312_04608/ParametricIntegral.lean) | `Papers.arxiv_2312_04608.hasDerivAt_feynmanBaselIntegral`, `Papers.arxiv_2312_04608.integrableOn_Ioi_exp_neg_div`, `Papers.arxiv_2312_04608.intervalIntegrable_one_div_one_add_mul_add_sq`, `Papers.arxiv_2312_04608.integral_Ioi_exp_neg_div_eq_intervalIntegral`, `Papers.arxiv_2312_04608.hasDerivAt_feynmanBaselIntegral_intervalIntegral` |
| §2 Eq. (7)–(10) (lines 68, 74, 80, 86): completing the square and $\arctan$ reduction | [`ParametricIntegral.lean`](Papers/arxiv_2312_04608/ParametricIntegral.lean) | `Papers.arxiv_2312_04608.hasDerivAt_two_div_sqrt_mul_arctan`, `Papers.arxiv_2312_04608.intervalIntegral_one_div_quad`, `Papers.arxiv_2312_04608.arctan_sub_arctan`, `Papers.arxiv_2312_04608.arctan_two_sub_arctan_neg_two_ne`, `Papers.arxiv_2312_04608.two_div_sqrt_mul_arctan_sub_eq`, `Papers.arxiv_2312_04608.hasDerivAt_feynmanBaselIntegral_arctan_sqrt` |
| §2 Eq. (11) & Eq. (12) (lines 92, 98): half-angle identity and $I(\alpha) = -\tfrac{1}{2}\arccos(\alpha / 2)^2 + c$ | [`ParametricIntegral.lean`](Papers/arxiv_2312_04608/ParametricIntegral.lean) | `Papers.arxiv_2312_04608.sqrt_one_sub_cos_div_one_add_cos_eq_sqrt_sin_cos_half`, `Papers.arxiv_2312_04608.sqrt_one_sub_cos_div_one_add_cos_eq_abs_tan`, `Papers.arxiv_2312_04608.sqrt_one_sub_cos_div_one_add_cos`, `Papers.arxiv_2312_04608.sqrt_one_sub_cos_div_one_add_cos_neg_pi_div_two_ne`, `Papers.arxiv_2312_04608.arctan_sqrt_two_sub_div_two_add`, `Papers.arxiv_2312_04608.hasDerivAt_neg_half_arccos_div_two_sq`, `Papers.arxiv_2312_04608.exists_const_feynmanBaselIntegral` |
| §2 Eq. (13)–(16) (lines 104, 110, 116, 122): $I(2) = 4 I(0)$ and $c = \pi^2 / 6$ | [`ParametricIntegral.lean`](Papers/arxiv_2312_04608/ParametricIntegral.lean) | `Papers.arxiv_2312_04608.feynmanBaselIntegral_two_eq_two_mul`, `Papers.arxiv_2312_04608.two_mul_integral_Ioi_log_one_add_exp_neg`, `Papers.arxiv_2312_04608.feynmanBaselIntegral_two_eq_four_mul_zero`, `Papers.arxiv_2312_04608.feynmanBaselIntegral_zero_eq_neg_pi_sq_div_eight_add_two`, `Papers.arxiv_2312_04608.feynmanBaselIntegral_const_eq_pi_sq_div_six`, `Papers.arxiv_2312_04608.feynmanBaselIntegral_two`, `Papers.arxiv_2312_04608.feynmanBaselIntegral_eq`, `Papers.arxiv_2312_04608.feynmanBaselIntegral_zero` |
| §2 Eq. (17) & Eq. (18) (lines 128, 134): $\int_0^\infty \ln(1 - e^{-x})\,\mathrm{d}x = -\pi^2 / 6$ | [`ParametricIntegral.lean`](Papers/arxiv_2312_04608/ParametricIntegral.lean) | `Papers.arxiv_2312_04608.feynmanBaselIntegral_neg_two_eq_two_mul`, `Papers.arxiv_2312_04608.feynmanBaselIntegral_neg_two`, `Papers.arxiv_2312_04608.integral_Ioi_log_one_sub_exp_neg` |
| §2 Eq. (19), Eq. (20), & Eq. (21) (lines 140, 146, 152): series expansion and term-by-term integration | [`SeriesAndApostol.lean`](Papers/arxiv_2312_04608/SeriesAndApostol.lean) | `Papers.arxiv_2312_04608.hasSum_geometric_of_abs_lt_one_basel`, `Papers.arxiv_2312_04608.hasSum_pow_succ_div_succ_eq_neg_log_one_sub`, `Papers.arxiv_2312_04608.hasSum_subtype_one_le_pow_div_eq_neg_log_one_sub`, `Papers.arxiv_2312_04608.hasSum_exp_neg_mul_div_eq_neg_log_one_sub_exp_neg`, `Papers.arxiv_2312_04608.integral_Ioi_exp_neg_nat_succ_mul_div`, `Papers.arxiv_2312_04608.hasSum_integral_Ioi_exp_neg_mul_div`, `Papers.arxiv_2312_04608.hasSum_one_div_nat_succ_sq_eq_neg_integral_log_one_sub_exp_neg` |
| Paper umbrella | [`Papers/arxiv_2312_04608/`](Papers/arxiv_2312_04608/) | Re-exports `ParametricIntegral`, `SeriesAndApostol`, and `BaselTheorem` |
