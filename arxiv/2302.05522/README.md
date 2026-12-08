# Weissler and Bernoulli Type Inequalities in Bergman Spaces

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Anton D. Baranov, Ilgiz R. Kayumov, Diana M. Khammatova, and Ramis Sh. Khasyanov
- **Publication**: *Archiv der Mathematik* **121** (2023), 189–199, DOI `10.1007/s00013-023-01876-9`
- **arXiv version**: `arXiv:2302.05522v1` (`weissler2.tex`)
- **Entrypoint**: `Papers/arxiv_2302_05522/` (`Papers.arxiv_2302_05522`)

## Source & Attribution

- **Title**: *Weissler and Bernoulli type inequalities in Bergman spaces*
- **Author(s)**: Anton D. Baranov, Ilgiz R. Kayumov, Diana M. Khammatova, Ramis Sh. Khasyanov
- **Copyright**: Copyright © 2023 Anton D. Baranov, Ilgiz R. Kayumov, Diana M. Khammatova, Ramis Sh. Khasyanov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.05522 (`arXiv:2302.05522v1`); arXiv math.CV (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every original definition, lemma, theorem, counterexample construction, and remark in
`arXiv:2302.05522v1` is formalized and proved inside `namespace Papers.arxiv_2302_05522`.
Introductory survey mentions in Section 1 of prior results on Hardy spaces $H^p$ and classical
Bergman spaces $A_\alpha^p$ (Weissler, Carleman, Burbea, Bayart et al., Kulikov, and Melentijević)
provide historical motivation in the source paper; all numbered results and formal statements of the
authors are proved in full.

## Section-to-Module Mapping

All Lean declarations below live in `namespace Papers.arxiv_2302_05522`.

| Paper Section | Source Items (`weissler2.tex`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |:--- |
| Section 1 | Radial dilations $f_r$, weighted Bergman spaces $A^p(w)$, moments $h_m$, Cauchy bound $h_{2m}^2 \le h_{2(m-1)} h_{2(m+1)}$, Hölder bound $h_2^n \le h_{2n}$ | `Papers/arxiv_2302_05522/RadialBergman.lean` | `radialDilation`, `bergmanMoment`, `IsBergmanWeight`, `IsSummableBergmanWeight`, `radialBergmanMeasure`, `MemWeightedBergman`, `weightedBergmanNorm`, `IsBergmanWeight.bergmanMoment_even_sq_le`, `IsBergmanWeight.bergmanMoment_two_pow_le` |
| Section 1 & Section 2 | $A^2(w)$ Parseval identity, nonvanishing exponential expansion `\eqref{ram}`, exponential norm series `\eqref{bern}` | `Papers/arxiv_2302_05522/RadialBergmanParseval.lean` | `diskTaylorCoeff`, `diskTaylorCoeff_pow`, `IsBergmanWeight.lintegral_norm_sq_eq_tsum`, `IsBergmanWeight.weightedBergmanNorm_two_sq_eq_tsum`, `expSeriesCoeff`, `IsBergmanWeight.weightedBergmanNorm_radialDilation_exp_comp_rpow`, `IsBergmanWeight.weightedBergmanNorm_radialDilation_exp_rpow` |
| Section 1, Section 2 & Remark 4.1 | Classical weights $w_\alpha(r) = 2(\alpha - 1)(1 - r^2)^{\alpha - 2}$ ($\alpha > 1$), bridge to `Complex.DiskWeightedBergmanSpace`, power weights $(m + 2)\rho^m$ ($m \ge 0$) | `Papers/arxiv_2302_05522/ConcreteBergmanWeights.lean` | `classicalBergmanWeight`, `radialBergmanMeasure_classicalBergmanWeight`, `weightedBergmanNorm_classicalBergmanWeight_eq_norm`, `bergmanMoment_classicalBergmanWeight_even`, `classicalBergmanWeight_moment_identity`, `powerBergmanWeight`, `bergmanMoment_powerBergmanWeight_even`, `powerBergmanWeight_moment_diff` |
| Section 1 & Section 2 | Theorem 1.1 (`\label{even}`, `\eqref{weakcond}`, `\eqref{conc}`), polar Parseval bound `\eqref{bb}`, sharpness via $1 + \varepsilon z$, classical and power weight specializations | `Papers/arxiv_2302_05522/EvenWeissler.lean`, `Papers/arxiv_2302_05522/ConvolutionInequality.lean` | `weissler_bergman_even_iff`, `weissler_bergman_even_eLpNorm_iff`, `weissler_bergman_even_pos_iff`, `weissler_bergman_even_circleAverage_bound`, `mul_sq_le_one_of_weightedBergmanNorm_radialDilation_le`, `weissler_classicalBergmanWeight_even_iff`, `weissler_powerBergmanWeight_even_iff`, `theorem_1_1_nonvacuous`, `sum_inv_prod_antidiagonalTuple_le` |
| Section 3 | Lemma 3.1 (`\label{lem1}`, `\eqref{simpCond}`, `\eqref{eqns}`) and modified Bessel bounds (`\eqref{bess1}`–`\eqref{bess3}`) | `Papers/arxiv_2302_05522/ConvolutionInequality.lean` | `sum_div_factorial_sq_mul_succ_le`, `lemma3_1_nonvacuous`, `mul_le_div_add_one_mul_mul`, `div_add_one_mul_mul_le_mul`, `sq_mul_besselI_zero_sub_eight_mul_besselI_two_nonneg`, `sixteen_mul_log_besselI_zero_sub_nonneg`, `div_add_one_le_log_besselI_zero_two_mul_sqrt` |
| Section 3 & Section 4 | Lemma 3.2 (`\label{lem2}`, `\eqref{ind}`, `\eqref{h2h4}`), Theorem 1.2 (`\label{mainth}`, `\eqref{cond}`, `\eqref{concl}`, `\eqref{bern}`) | `Papers/arxiv_2302_05522/BernoulliInequality.lean`, `Papers/arxiv_2302_05522/ConvolutionInequality.lean` | `bergmanMoment_four_le`, `bergmanMoment_even_succ_div_le_mul_log`, `bernoulli_bergman_moment_inequality`, `bernoulli_bergman_moment_lt_of_one_lt`, `weightedBergmanNorm_radialDilation_exp_le`, `bernoulli_bergman_moment_classicalBergmanWeight`, `bernoulli_bergman_moment_powerBergmanWeight`, `theorem_1_2_nonvacuous`, `add_half_sub_one_add_mul_log_neg` |
| Section 1 & Section 4 | Theorem 1.3, piecewise weight $w^*$ and smooth monotonically decreasing summable weight | `Papers/arxiv_2302_05522/Counterexample.lean` | `exists_antitone_bergmanWeight_not_weissler_exp`, `starCounterWeight`, `bergmanMoment_starCounterWeight`, `not_integrableOn_starCounterWeight`, `not_weissler_exp_starCounterWeight`, `smoothCounterWeight`, `contDiff_smoothCounterWeight`, `isSummableBergmanWeight_smoothCounterWeight`, `not_weissler_exp_smoothCounterWeight` |
