# Simple Proofs of Certain Inequalities with Logarithmic Coefficients of Univalent Functions (`arXiv:2311.09901v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

### 1. Sign discrepancy in the Taylor series of $f_\lambda$ (Section 3, Lemma 1, line 138)

- **Source location**: `main.tex`, Section 3, Lemma 1, line 138 (`arXiv:2311.09901v2`, `2023-11-27`, originally submitted `2023-11-16`).
- **Note**: The compiled statement defines the extremal convex univalent family for $0 \le \lambda \le 1$ as
  $$f_{\lambda}(z) = \int_0^z \left(\frac{1 - t}{1 + t}\right)^{\lambda} \frac{1}{1 - t^2}\,dt = z + \lambda z^2 + \frac{1}{3}(2\lambda^2 + 1)z^3 + \cdots.$$
  Because $\left.\frac{d}{dt}\left(\frac{1 - t}{1 + t}\right)^{\lambda}\right|_{t = 0} = -2\lambda$, the actual power series of the displayed integral is
  $$z - \lambda z^2 + \frac{1}{3}(2\lambda^2 + 1)z^3 + \cdots,$$
  so $a_2 = -\lambda$ rather than $+\lambda$ whenever $\lambda \neq 0$. At $\lambda = 1$, for instance, $f_1(z) = z / (1 + z) = z - z^2 + z^3 - \cdots$ has $a_2 = -1 \neq 1$.
- **Lean counterexample**: In `Papers/arxiv_2311_09901/ConvexClassBounds.lean`:
  - `Papers.arxiv_2311_09901.taylorCoeffZero_extremalConvexFun_two` proves `taylorCoeffZero (extremalConvexFun l) 2 = -(l : ℂ)` for every `l : ℝ`.
  - `Papers.arxiv_2311_09901.extremalConvexFun_one_isConvexAnalytic_and_taylorCoeffZero_two_ne` establishes for $\lambda = 1 \in [0, 1]$ that `extremalConvexFun 1` belongs to `Complex.IsConvexAnalytic` (and hence $\mathcal{K}$) with `taylorCoeffZero (extremalConvexFun 1) 2 = -1` and `taylorCoeffZero (extremalConvexFun 1) 2 ≠ 1`.
- **Amended formalization**:
  - All inequalities in Lemma 1 and Theorem 2 of the paper are unaffected because $|-\lambda| = \lambda$ and $(-\lambda)^2 = \lambda^2$, and `norm_a3_sub_a2_sq_extremalConvexFun` proves sharpness of Trimble's inequality for `extremalConvexFun l` across all `l ∈ Set.Icc (-1 : ℝ) 1`.
  - Replacing $\left(\frac{1 - t}{1 + t}\right)^{\lambda}$ by $\left(\frac{1 + t}{1 - t}\right)^{\lambda}$ corresponds to `extremalConvexFun (-l)`: `extremalConvexFun_neg_eq_integral` equates `extremalConvexFun (-l)` on `Metric.ball (0 : ℂ) 1` to the integral of $\left(\frac{1 + t}{1 - t}\right)^{\lambda}\frac{1}{1 - t^2}$, `isConvexAnalytic_extremalConvexFun` places it in $\mathcal{K}$ for every `l ∈ Set.Icc 0 1`, `taylorCoeffZero_extremalConvexFun_neg_two` and `taylorCoeffZero_extremalConvexFun_neg_three` yield $a_2 = \lambda$ and $a_3 = \frac{1}{3}(2\lambda^2 + 1)$, and `norm_a3_sub_a2_sq_extremalConvexFun` gives equality in Trimble's bound.

## Source & Attribution

- **Title**: *Simple proofs of certain inequalities with logarithmic coefficients of univalent functions*
- **Author(s)**: Milutin Obradovic, Nikola Tuneski
- **Copyright**: Copyright © 2023 Milutin Obradovic, Nikola Tuneski (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.09901 (`arXiv:2311.09901v2`, updated `2023-11-27`, submitted `2023-11-16`); arXiv math.CV (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of Milutin Obradović and Nikola Tuneski, *Simple proofs of certain inequalities with logarithmic coefficients of univalent functions* (`arXiv:2311.09901v2`, `2023-11-27`, originally submitted `2023-11-16`), verified strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) using `Mathlib`, `TauCeti`, and `PaperLib` (explicitly without importing `PaperLib.Analysis.Complex.UnivalentDistortion.DeBranges`).

Mathematical notes on scope:

- **Function classes**: The normalized analytic class $\mathcal{A}$ and normalized univalent (schlicht) class $\mathcal{S}$ on `Metric.ball (0 : ℂ) 1` are modeled by `Complex.IsNormalizedAnalytic` and `Complex.IsSchlicht`. The convex univalent class $\mathcal{K}$ (functions in $\mathcal{A}$ mapping the unit disc univalently onto a convex domain) is formalized in both its geometric form `Complex.IsSchlicht f ∧ Convex ℝ (f '' Metric.ball 0 1)` and its analytic form `Complex.IsConvexAnalytic f`, bridged via Study's full equivalence (`Complex.isConvexAnalytic_iff_isSchlicht_convex_image_ball`).
- **Logarithmic coefficients**: $\gamma_n(f)$ are represented by `Complex.logCoeff f n` and connected globally on `Metric.ball (0 : ℂ) 1` to $\frac{1}{2}\log(f(z)/z)$ via `Complex.IsSchlicht.exists_holomorphic_half_log_dslope`.
- **Theorem 1 (Section 2, class $\mathcal{S}$)**: Both the bound $|a_3 - a_2^2| \le 1$ (proved via Gronwall's area theorem for exterior schlicht expansions) and Bieberbach's $|a_2| \le 2$ are proved under standard Lean axioms, yielding $-\frac{\sqrt{2}}{2} \le |\gamma_2| - |\gamma_1| \le \frac{1}{2}$ along with full $\theta$-parameterized sharpness witnesses `extremalOddS` and `extremalQuadS`.
- **Theorem 2 (Section 3, class $\mathcal{K}$)**: Trimble's inequality $|a_3 - a_2^2| \le \frac{1}{3}(1 - |a_2|^2)$ (proved via Pommerenke's Carathéodory bound) and Rogosinski's bound $|a_n| \le 1$ ($n \ge 1$) yield $-\frac{1}{\sqrt{10}} \le |\gamma_2| - |\gamma_1| \le \frac{1}{6}$, together with upper-bound sharpness at `extremalConvexFun 0`. Sharpness of the lower bound $-\frac{1}{\sqrt{10}}$ remains an open problem as noted in Remark 1 (`main.tex:182-184`).
- **Formalization notes**: Section 3, Lemma 1 (`main.tex:138`) contains a sign discrepancy in the $z^2$-coefficient of the integral extremal function $f_\lambda$. Both the exact integral and the sign-corrected kernel are formalized; see `## Formalization Notes`.

## Section-to-Module Mapping

All paper-specific declarations live inside `namespace Papers.arxiv_2311_09901`.

| Paper Location (`main.tex`) | Mathematical Content | Lean Module & Key Declarations |
|:--- |:--- |:--- |
| Section 1 (Eq. (1), Eq. (2), lines 70–87) | Classes $\mathcal{A}, \mathcal{S}, \mathcal{K}$; $\gamma_1 = \frac{a_2}{2}$, $\gamma_2 = \frac{1}{2}(a_3 - \frac{a_2^2}{2})$ | `UnivalentClassBounds.lean`: `logCoeff_one_eq_taylorCoeffZero`, `logCoeff_two_eq_taylorCoeffZero` |
| Section 2 (Eq. (3), lines 92–95) | $\|a_3 - a_2^2\| \le 1$ for $f \in \mathcal{S}$ | `UnivalentClassBounds.lean`: `norm_a3_sub_a2_sq_le_one_of_isSchlicht`, `norm_iteratedDeriv_three_div_six_sub_sq_le_one_of_isSchlicht` |
| Section 2 (Theorem 1, Eq. (4), lines 97–128) | Sharp bounds $-\frac{\sqrt{2}}{2} \le \|\gamma_2\| - \|\gamma_1\| \le \frac{1}{2}$ on $\mathcal{S}$ and extremals $f_1, f$ | `UnivalentClassBounds.lean`: `diff_norm_logCoeff_two_one_bounds_of_isSchlicht`, `norm_a3_sub_half_a2_sq_ge_of_isSchlicht`, `diff_norm_logCoeff_two_one_sharp_of_isSchlicht`, `extremalOddS`, `isSchlicht_extremalOddS`, `diff_norm_logCoeff_two_one_extremalOddS`, `extremalQuadS`, `isSchlicht_extremalQuadS`, `diff_norm_logCoeff_two_one_extremalQuadS` |
| Section 3 (Lemma 1, lines 134–140) | Trimble's bound $\|a_3 - a_2^2\| \le \frac{1}{3}(1 - \|a_2\|^2)$ on $\mathcal{K}$ and extremal family $f_\lambda$ | `ConvexClassBounds.lean`: `norm_a3_sub_a2_sq_le_of_isConvexAnalytic`, `norm_a3_sub_a2_sq_le_of_convex_image`, `extremalConvexFun`, `isConvexAnalytic_extremalConvexFun`, `isSchlicht_extremalConvexFun`, `convex_image_extremalConvexFun`, `taylorCoeffZero_extremalConvexFun_two`, `taylorCoeffZero_extremalConvexFun_three`, `norm_a3_sub_a2_sq_extremalConvexFun` |
| Section 3 (line 142) | Coefficient bound $\|a_n\| \le 1$ ($n \ge 1$) on $\mathcal{K}$ | `ConvexClassBounds.lean`: `norm_taylorCoeffZero_le_one_of_isConvexAnalytic`, `norm_taylorCoeffZero_le_one_of_convex_image` |
| Section 3 (Theorem 2, Eq. (5), lines 145–184) | $-\frac{1}{\sqrt{10}} \le \|\gamma_2\| - \|\gamma_1\| \le \frac{1}{6}$ on $\mathcal{K}$ and sharpness at $f_0$ | `ConvexClassBounds.lean`: `diff_norm_logCoeff_two_one_bounds_of_isConvexAnalytic`, `diff_norm_logCoeff_two_one_bounds_of_convex_image`, `isConvexAnalytic_extremalConvexFun_zero`, `isSchlicht_and_convex_image_extremalConvexFun_zero`, `diff_norm_logCoeff_two_one_extremalConvexFun_zero` |
| Umbrella export | Re-exports both section modules | `Papers/arxiv_2311_09901/` |
