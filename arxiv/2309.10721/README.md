# Short Cycles of Random Permutations with Cycle Weights: Point Processes Approach

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of:

> **Oleksii Galganov and Andrii Ilienko**, *"Short cycles of random permutations with cycle weights: point processes approach"*, `arXiv:2309.10721` (*Statistics & Probability Letters*, Vol. 213, 2024, 110169, DOI: `10.1016/j.spl.2024.110169`).
> Source file: `Cycles.tex`.

## Source & Attribution

- **Title**: *Short cycles of random permutations with cycle weights: point processes approach*
- **Author(s)**: Oleksii Galganov, Andrii Ilienko
- **Copyright**: Copyright © 2023 Oleksii Galganov, Andrii Ilienko (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.10721 (`arXiv:2309.10721v1`); DOI: https://doi.org/10.1016/j.spl.2024.110169; Statistics & Probability Letters, Volume 213, 2024, 110169
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

- **Scope**: Complete formalization of every compiled definition, lemma, remark, theorem, and proposition in `Cycles.tex` inside `namespace Papers.arxiv_2309_10721`, including all concrete cycle-weight models (uniform, Ewens with $c > 0$, fixed-point tilted), the Polish cycle space $\mathbb{X} = \bigcup_{k=1}^\infty \mathbb{X}_k$, vague distributional convergence of the cycle point process $\Psi_n \xrightarrow{vd} \Psi$, level restriction and multivariate Poisson cycle-count limits, sorted-atom point-measure continuity on compact spaces (Resnick Proposition 3.13), additive statistics, element sums and modified Bessel CDF, extreme $k$-cycle ranges, Sukhatme–Rényi uniform-spacing decomposition, and fixed-point extrema and spacings.

## Section-to-Module Mapping

All declarations are isolated inside `namespace Papers.arxiv_2309_10721`:

| Paper section / labels | Module | Key Lean declarations (`Papers.arxiv_2309_10721.*`) |
|:--- |:--- |:--- |
| Section 1 (Eqs. (1), (3)), Lemma 2 (Eqs. (7), (8)) | `Papers/arxiv_2309_10721/CycleWeightedPerm.lean` | `cycleCount`, `IsCycleTuple`, `IsCanonCycleTuple`, `cycleWeightedMeasure`, `CycleWeightStable`, `cycleWeightedMeasure_real_contains_cycles`, `isEquivalent_cycleWeightedMeasure_real_contains_cycles`, `isEquivalent_cycleWeightedMeasure_real_contains_fixed_cycles` |
| Section 1 concrete models (uniform, Ewens $c > 0$, fixed-point tilted) | `Papers/arxiv_2309_10721/CycleWeightModels.lean` | `cycleWeightStable_const_one`, `cycleWeightNorm_const_succ`, `cycleWeightStable_ewens`, `cycleWeightNorm_tilted_fixedPoints`, `cycleWeightStable_tilted_fixedPoints`, `isEquivalent_contains_one_and_twoThree_ewens` |
| Section 2 (Eqs. (4), (5), Polish space $\mathbb{X}$, Borel $\mathcal{B}(\mathbb{X})$, $\Psi$) | `Papers/arxiv_2309_10721/CycleSpace.lean` | `cycleLevelSet`, `CycleLevel`, `CycleSpace`, `CycleSpace.instPolishSpace`, `CycleSpace.measurableSet_iff`, `volume_cycleLevelSet`, `setIntegral_cycleLevelSet_of_permInvariant`, `cycleSpaceIntensity`, `cyclePoissonLaw` |
| Section 2 (Eq. (6), box partitions, grid-count limits) | `Papers/arxiv_2309_10721/CyclePointMeasure.lean` | `cycleWeightedProbMeasure`, `normCyclePoint`, `normCycleSpace`, `cycleLevelPointMeasure`, `cyclePointMeasure`, `IsLevelBox`, `exists_disjoint_isLevelBox_partition`, `tendsto_card_levelBox_div_pow` |
| Section 2 Theorem 1 ($\Psi_n \xrightarrow{vd} \Psi$) | `Papers/arxiv_2309_10721/CyclePointProcess.lean` | `tendsto_cyclePointMeasure`, `tendstoInDistribution_cyclePointMeasure`, `tendsto_cyclePointMeasure_nat`, `tendstoInDistribution_cyclePointMeasure_nat`, uniform/Ewens/tilted specializations |
| Remark 1, Eq. (2) | `Papers/arxiv_2309_10721/CycleRestrict.lean` | `restrictCycleLevel`, `iIndepFun_restrictCycleLevel_cyclePoissonLaw`, `isPoissonRandomMeasure_restrictCycleLevel`, `tendstoInDistribution_cycleLevelPointMeasure`, `tendstoInDistribution_cycleCount_pi`, `hasLaw_cycleCount_pi_cyclePoissonLaw`, `cycleLevelIntPointMeasure` |
| Section 3 point-measure sorted-atom continuity (Resnick Prop. 3.13) | `Papers/arxiv_2309_10721/IntegerPointMeasure.lean` | `IntegerPointMeasure`, `toIntegerPointMeasure`, `tendstoInDistribution_integerPointMeasure`, `IntegerPointMeasure.atomsList`, `IntegerPointMeasure.tendsto_atomsList_of_tendsto`, `IntegerPointMeasure.continuous_inf_atom`, `IntegerPointMeasure.continuous_sup_atom` |
| Section 3 Proposition 3 (Eqs. (11), (12)), Proposition 4 (Eqs. (13), (14)) | `Papers/arxiv_2309_10721/CycleAdditiveStats.lean` | `cycleAdditiveStat`, `cycleLiftCc`, `cycleAdditiveLimit`, `tendstoInDistribution_cycleAdditiveStat`, `integral_exp_neg_cycleAdditiveLimit`, `cycleElemSum`, `cycleSumLimit`, `tendstoInDistribution_cycleElemSum_div`, `integral_exp_neg_cycleSumLimit`, `map_cycleSumLimit_one_eq_compoundPoissonMeasure`, `cdf_cycleSumLimit_one` |
| Section 3 Proposition 5 (Eqs. (17), (18)) | `Papers/arxiv_2309_10721/CycleRangeStats.lean` | `minCycleRangeStat`, `maxCycleRangeStat`, `minCycleRangeLimit`, `maxCycleRangeLimit`, `tendstoInDistribution_cycleRangeStat_pair`, `tendstoInDistribution_minCycleRangeStat_div`, `tendstoInDistribution_maxCycleRangeStat_div`, `volume_real_cycleLevelSet_range_le`, `cdf_minCycleRangeLimit_of_mem_Ico`, `cdf_maxCycleRangeLimit_of_mem_Ico` |
| Section 3 Sukhatme–Rényi decomposition & Eq. (20) | `Papers/arxiv_2309_10721/SukhatmeRenyi.lean` | `rawExpSpacingsLinearEquiv`, `expOrderSpacings`, `map_expOrderSpacings_pi_expMeasure`, `hasLaw_expOrderSpacings_iid_expMeasure`, `minUniformSpacing`, `maxUniformSpacing`, `map_uniformSpacings_extrema_eq_expExtremaRatio`, `map_uniformSpacings_extrema_eq_expRatio`, `identDistrib_uniformSpacings_extrema_expRatio` |
| Section 3 Proposition 6 (extrema, spacings, joint convergence) | `Papers/arxiv_2309_10721/CycleFixedPointStats.lean` | `minFixedPointStat`, `maxFixedPointStat`, `minFixedPointSpacing`, `maxFixedPointSpacing`, `fixedPointStatsLimit`, `tendstoInDistribution_fixedPointStats` |
| Section 3 Proposition 6 (limiting CDFs of $m, M$ and exponential-ratio laws of $\delta, \Delta$) | `Papers/arxiv_2309_10721/CycleFixedPointLaws.lean` | `cdf_minFixedPointLimit_of_mem_Ico`, `cdf_maxFixedPointLimit_of_mem_Ico`, `identDistrib_fixedPointSpacingsLimit_expRatio`, `identDistrib_minFixedPointSpacingLimit_expRatio`, `identDistrib_maxFixedPointSpacingLimit_expRatio`, `exists_fixedPointSpacingsLimit_expRatio_witness` |
| Umbrella export | `Papers/arxiv_2309_10721/` | Re-exports all 12 submodules publicly |

## Verification

- `lake build`
- `lake exe runLinter --no-build`
- `lake exe module-system Papers.arxiv_2309_10721`
- `lake exe axioms --module Papers.arxiv_2309_10721`
