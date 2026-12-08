# On Some Series Involving Harmonic and Skew-Harmonic Numbers

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *On Some Series Involving Harmonic and Skew-Harmonic Numbers*
- **Author(s)**: Vincent Nguyen
- **Copyright**: Copyright © 2023 Vincent Nguyen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.11614 (`arXiv:2304.11614`, exact formalized version `arXiv:2304.11614v3`); DOI: https://doi.org/10.7153/jca-2023-22-03; J. classical anal. 22 (2023) 25--43
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers **100%** of the compiled mathematical statements (Sections 1–3 of `main.tex`, `arXiv:2304.11614v3`; Section 4 discusses only open directions for further research and states no theorems). Every definition, lemma, theorem, and corollary is proved strictly inside `namespace Papers.arxiv_2304_11614` on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry` and zero extra axioms.

See `## Formalization Notes` below.

## Module Map

- [Papers/arxiv_2304_11614/](Papers/arxiv_2304_11614/): Top-level export module re-exporting all nine paper submodules.
- [Defs.lean](Papers/arxiv_2304_11614/Defs.lean): `Real.artanh` logarithmic identities and the exponential Taylor remainder `expTail`.
- [HarmonicZetaTwoTail.lean](Papers/arxiv_2304_11614/HarmonicZetaTwoTail.lean): Section 2.1 logarithmic integrals (`Lemma 1`, `Lemma 2`) and the $\zeta(2)$-tail harmonic series $S_1$.
- [LogMomentSeries.lean](Papers/arxiv_2304_11614/LogMomentSeries.lean): Beta–Gamma logarithmic moment evaluations, power-series expansions, and $\int_0^1 \frac{\log^2(1 - x)\mathrm{Li}_2(x)}{x}\,dx$.
- [LegendreChiIntegrals.lean](Papers/arxiv_2304_11614/LegendreChiIntegrals.lean): Symmetric/antisymmetric dilogarithm integrals $E_+$, $J_\chi$, and $K - E_- / 4$.
- [LogPolylogIntegral.lean](Papers/arxiv_2304_11614/LogPolylogIntegral.lean): Self-contained proof of Vălean's weight-five integral $\int_0^1 \frac{\log^2(1 + x)\mathrm{Li}_2(-x)}{x}\,dx$.
- [SkewHarmonicTails.lean](Papers/arxiv_2304_11614/SkewHarmonicTails.lean): Section 2.2 polylogarithmic integrals (`Lemmas 3–5`) and the $\zeta(3)$-tail skew-harmonic series $S_2$.
- [ExpTailSeries.lean](Papers/arxiv_2304_11614/ExpTailSeries.lean): Section 2.3 exponential-tail skew-harmonic series (`Theorem 2.3`) and $\{n!\,e\}/n!$ evaluation (`Corollary 1`).
- [HardySeries.lean](Papers/arxiv_2304_11614/HardySeries.lean): Section 3 unweighted rising-factorial Hardy series (`Theorem 3.1`, `Corollary 2(i)–(ii)`, `Theorem 3.2`, `Corollary 3(i)–(ii)`).
- [WeightedHardySeries.lean](Papers/arxiv_2304_11614/WeightedHardySeries.lean): Section 3 alternating linearly weighted Hardy series (`Theorem 3.3`, Furdui's $x = 1$ identity, and `Corollary 4(i)–(ii)` at $x = 1/2, 2/3$).

## Result Correspondence (`arXiv:2304.11614v3`)

| Source Result (`main.tex`) | Lean Declaration (`Papers.arxiv_2304_11614`) | Module |
|:--- |:--- |:--- |
| Section 2.1, Lemma 1 | `integral_arctanh_mul_log_one_sub_sq_div` | [HarmonicZetaTwoTail.lean](Papers/arxiv_2304_11614/HarmonicZetaTwoTail.lean) |
| Section 2.1, Lemma 2 | `integral_log_one_sub_sq_div` | [HarmonicZetaTwoTail.lean](Papers/arxiv_2304_11614/HarmonicZetaTwoTail.lean) |
| Section 2.1, Theorem 2.1 ($S_1$) | `hasSum_harmonic_two_mul_zeta_two_tail`, `tsum_harmonic_two_mul_zeta_two_tail` | [HarmonicZetaTwoTail.lean](Papers/arxiv_2304_11614/HarmonicZetaTwoTail.lean) |
| Section 2.2, Lemma 3 | `integral_polylog_four_neg_div_one_add` | [SkewHarmonicTails.lean](Papers/arxiv_2304_11614/SkewHarmonicTails.lean) |
| Section 2.2, Eq. (2.14) (Vălean's weight-5 integral) | `integral_log_one_add_sq_mul_polylog_two_neg_div` | [LogPolylogIntegral.lean](Papers/arxiv_2304_11614/LogPolylogIntegral.lean) |
| Section 2.2, Lemma 4 | `integral_log_one_add_mul_polylog_three_neg_div_one_add` | [SkewHarmonicTails.lean](Papers/arxiv_2304_11614/SkewHarmonicTails.lean) |
| Section 2.2, Lemma 5 | `integral_polylog_two_neg_sq_div_one_add` | [SkewHarmonicTails.lean](Papers/arxiv_2304_11614/SkewHarmonicTails.lean) |
| Section 2.2, Theorem 2.2 ($S_2$) | `hasSum_skewHarmonic_div_mul_zeta_three_tail`, `tsum_skewHarmonic_div_mul_zeta_three_tail` | [SkewHarmonicTails.lean](Papers/arxiv_2304_11614/SkewHarmonicTails.lean) |
| Section 2.3, Theorem 2.3 | `hasSum_skewHarmonic_mul_exp_sub_sum`, `tsum_skewHarmonic_mul_exp_sub_sum`, `hasSum_skewHarmonic_mul_expTail`, `tsum_skewHarmonic_mul_expTail` | [ExpTailSeries.lean](Papers/arxiv_2304_11614/ExpTailSeries.lean) |
| Section 2.3, Corollary 1 | `hasSum_skewHarmonic_mul_fract_factorial_exp_div`, `tsum_skewHarmonic_mul_fract_factorial_exp_div` | [ExpTailSeries.lean](Papers/arxiv_2304_11614/ExpTailSeries.lean) |
| Section 3, Theorem 3.1 | `tendsto_alternating_hardy_pochhammer` | [HardySeries.lean](Papers/arxiv_2304_11614/HardySeries.lean) |
| Section 3, Corollary 2(i) | `tendsto_alternating_hardy_pochhammer_one` | [HardySeries.lean](Papers/arxiv_2304_11614/HardySeries.lean) |
| Section 3, Corollary 2(ii) | `tendsto_alternating_hardy_log_shift` | [HardySeries.lean](Papers/arxiv_2304_11614/HardySeries.lean) |
| Section 3, Theorem 3.2 | `hasSum_hardy_pochhammer_barnesG`, `tsum_hardy_pochhammer_barnesG`, `tendsto_sum_Icc_hardy_pochhammer_barnesG` | [HardySeries.lean](Papers/arxiv_2304_11614/HardySeries.lean) |
| Section 3, Corollary 3(i) | `hasSum_hardy_pochhammer_one_barnesG`, `tsum_hardy_pochhammer_one_barnesG`, `tendsto_sum_Icc_hardy_pochhammer_one_barnesG` | [HardySeries.lean](Papers/arxiv_2304_11614/HardySeries.lean) |
| Section 3, Corollary 3(ii) | `hasSum_hardy_log_shift_gamma`, `tsum_hardy_log_shift_gamma`, `tendsto_sum_Icc_hardy_log_shift_gamma` | [HardySeries.lean](Papers/arxiv_2304_11614/HardySeries.lean) |
| Section 3, Theorem 3.3 | `tendsto_alternating_weighted_hardy` | [WeightedHardySeries.lean](Papers/arxiv_2304_11614/WeightedHardySeries.lean) |
| Section 3, Eq. (3.3) (Furdui's identity) & shifted-log difference | `tendsto_alternating_weighted_hardy_one`, `tendsto_alternating_weighted_log_shift_sub` | [WeightedHardySeries.lean](Papers/arxiv_2304_11614/WeightedHardySeries.lean) |
| Section 3, Corollary 4(i) | `tendsto_alternating_weighted_hardy_one_half` | [WeightedHardySeries.lean](Papers/arxiv_2304_11614/WeightedHardySeries.lean) |
| Section 3, Corollary 4(ii) | `tendsto_alternating_weighted_hardy_two_thirds` | [WeightedHardySeries.lean](Papers/arxiv_2304_11614/WeightedHardySeries.lean) |

## Formalization Notes

None.

## Reusable Upstream Modules Added

To support the main arguments without duplicating standard theory, five reusable modules were added to `PaperLib`:
- `PaperLib.Analysis.SpecialFunctions.ExpLogIntegral.Complementary`: complementary exponential integral $\mathrm{Ein}(y)$ and the Euler–Gompertz relation.
- `PaperLib.Analysis.SpecialFunctions.GammaTriplication`: Gauss triplication identity for $\Gamma(3z)$.
- `PaperLib.Analysis.SpecialFunctions.BarnesGValues`: special values of $\log G$ and $\psi^{(1)}$ at $1/2, 1/4, 3/4, 1/3, 5/6$ (involving Catalan's constant and Gieseking's constant).
- `PaperLib.NumberTheory.Harmonic.SkewHarmonic`: skew-harmonic numbers $\widetilde{H}_n$, Euler integral representations, zeta-tail bounds, and weight-5 alternating/odd Euler sums.
- `PaperLib.NumberTheory.MultipleZeta.Trilogarithm`: higher-order polylogarithm calculus, Landen's dilogarithm inversion, and unit-interval logarithmic power integrals.
