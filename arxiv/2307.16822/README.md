# Learning-based State Estimation in Distribution Systems with Limited Real-Time Measurements (`arXiv:2307.16822`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of J. G. De la Varga, S. Pineda, J. M. Morales, and Á. Porras, *Learning-based State Estimation in Distribution Systems with Limited Real-Time Measurements* (`arXiv:2307.16822`, `main.tex`).

## Formalization Notes

Two discrepancies in the compiled source `main.tex` (`arXiv:2307.16822`) are documented below together with compiling Lean 4 counterexamples and sharp amended statements.

1. **Unobservable WLS optimal value for general nonlinear measurement maps (`main.tex:213`, `arXiv:2307.16822`)**:
   - **Source statement**: In Section II (Methodology, line 213), following problem (8), the paper states: *"Since the number of available measurements is lower than the number of state variables, problem (8) has multiple solutions and its optimal value is always 0."*
   - **Note**: When $h^a(x) = A x$ is linear with $m_a < n$ and $z^a \in \mathrm{range}(A)$, the WLS problem indeed attains optimal value $0$ at infinitely many solutions (`unobservableWLS_multiple_solutions_linear` in `WeightedLeastSquares.lean`). For general nonlinear measurement maps $h^a$ — including the AC power-flow measurement model (14a)–(14f) in Section III-A when additive measurement noise $e^a$ places $z^a = h^a(x) + e^a$ outside $\mathrm{range}(h^a)$ — the dimension inequality $m_a < n$ alone does not ensure $z^a \in \mathrm{range}(h^a)$, and the WLS objective is strictly positive everywhere (`wlsObjective_pos_of_not_mem_range`).
   - **Counterexample and formalization**:
     - Abstract nonlinear counterexample (`m_a = 1 < n = 2`): `exists_underdetermined_strictly_positive_wls` in `WeightedLeastSquares.lean`.
     - Concrete AC network counterexample (`3`-bus $\Pi$-model network with `n = 5` non-slack state variables and `m_a = 3` measurements $(V_0, V_1, P_{01})$, where $z^a = (1, 1, 4) \notin \mathrm{range}(h^a)$ and the unit-weight WLS objective is bounded below by $1/16 > 0$): `threeBusGrid_underdetermined_ac_infeasible` in `ACMeasurement.lean`.
     - Sharp amended statements adding the realizability hypothesis $z^a \in \mathrm{range}(h^a)$: `isMeasurementConsistent_of_unobservableWLS` and `unobservableWLS_multiple_solutions_linear` in `WeightedLeastSquares.lean`, and `isMeasurementConsistent_of_unobservable` in `LearningPipeline.lean`.

2. **Medium-variability voltage phase-angle half-width (`main.tex:269` vs. `main.tex:447`, `arXiv:2307.16822`)**:
   - **Source statement**: In Section III-A (Simulation setup, line 269), the base (medium-variability) voltage phase-angle range is stated as $[-15^\circ, +15^\circ]$, whereas Table III (Variability scenarios, line 447) tabulates the medium-variability angle distribution as $\mathcal{U}(-15.5^\circ, +15.5^\circ)$.
   - **Formalization record**: Both specifications are defined in `ACMeasurement.lean` (`mediumVariabilityText` and `mediumVariabilityTable`), and their $0.5^\circ$ difference is verified in `mediumVariability_angle_discrepancy`.

## Source & Attribution

- **Title**: *Learning-based State Estimation in Distribution Systems with Limited Real-Time Measurements*
- **Author(s)**: J. G. De la Varga, S. Pineda, J. M. Morales, Á. Porras
- **Copyright**: Copyright © 2023 J. G. De la Varga, S. Pineda, J. M. Morales, Á. Porras (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.16822 (`arXiv:2307.16822v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Mathematical scope**: All mathematical formulations, equations (1)–(16), AC polar power-flow measurement equations, $\Pi$-model conservation laws, unobservable weighted least-squares (WLS) consistency and non-uniqueness theorems, multi-output ordinary least-squares (OLS) feature-augmentation dominance results (`SF*` vs. `SF` and `PM*` vs. `PM`), RMSE / $\Delta\mathrm{RMSE}$ inequalities, $k$-nearest-neighbor (`1-NN`, `k-NN`) baselines, and IEEE 33-bus sensor and variability configurations are formalized in full generality. Numerical simulation tables and plots generated via Pyomo, Ipopt, and Scikit-learn on the 33-bus network (Tables I, II, IV and Figures 1–3) are outside formal scope and are represented by analytical dominance theorems together with verified concrete finite witnesses (`threeBusGrid_underdetermined_ac_infeasible`, `featureAugmentation_strict_improvement_witness`, and `threeBusACPipelineWitness`).
- **Formalization notes**: Two discrepancies in `arXiv:2307.16822` are documented with Lean counterexamples in `## Formalization Notes`.

## Module Structure

- Package modules: [`Papers/arxiv_2307_16822/`](Papers/arxiv_2307_16822/) (`Papers.arxiv_2307_16822`, all declarations in `namespace Papers.arxiv_2307_16822`).

| Module | Source section (`main.tex`) | Key Lean declarations |
|:--- |:--- |:--- |
| [`WeightedLeastSquares.lean`](Papers/arxiv_2307_16822/WeightedLeastSquares.lean) | Section II (Eqs. (1)–(3b), (8), lines 151–214) | `diagWeightMatrix`, `wlsObjective`, `wlsObjective_eq_quadForm`, `IsWLSMinimizer`, `wlsObjective_sum_elim`, `IsMeasurementConsistent`, `isMeasurementConsistent_of_unobservableWLS`, `unobservableWLS_multiple_solutions_linear`, `exists_underdetermined_strictly_positive_wls`, `exists_physics_agnostic_inconsistent`, `weightedGramMatrix`, `isWLSMinimizer_mulVec_iff_normalEq`, `linearWLSEstimate`, `not_injective_mulVec_of_lt` |
| [`ACMeasurement.lean`](Papers/arxiv_2307_16822/ACMeasurement.lean) | Section III-A (Eqs. (14a)–(14f), lines 254–306) & Tables III, IV | `DistributionGrid`, `PolarState`, `flatProfile`, `measVoltageMag`, `measVoltageAngle`, `measActiveFlow`, `measReactiveFlow`, `measActiveInjection`, `measReactiveInjection`, `complexInjection_re_eq_measActiveInjection`, `complexInjection_im_eq_measReactiveInjection`, `IsPiModelDiagonal`, `sum_measActiveFlow_eq_measActiveInjection`, `sum_measReactiveFlow_eq_measReactiveInjection`, `measActiveInjection_eq_of_eq_admittance_nbrs`, `threeBusGrid_underdetermined_ac_infeasible`, `ieee33BaseSetup_counts`, `mediumVariability_angle_discrepancy` |
| [`MetricsAndModels.lean`](Papers/arxiv_2307_16822/MetricsAndModels.lean) | Sections II & III-C (Eqs. (15)–(16), lines 178–247, 374–465) | `multiOutputOlsObjective`, `multiOutputOlsEstimate`, `isMinOn_multiOutputOlsObjective_iff_normalEq`, `isMinOn_multiOutputOlsObjective_iff_eq_estimate`, `sum_multiOutputOlsResidual_eq_zero`, `augDesignMatrix`, `embedBaseParams`, `multiOutputOlsObjective_aug_le_base`, `multiOutputOlsObjective_aug_lt_base_iff`, `residualVariance_aug_le_base`, `matrixRMSE`, `matrixRMSE_eq_sampleRMSE`, `deltaRMSE`, `deltaRMSE_nonneg_of_aug_ols`, `deltaRMSE_pos_iff_of_aug_ols`, `IsNearestNeighbor`, `knnAverage`, `featureAugmentation_strict_improvement_witness` |
| [`LearningPipeline.lean`](Papers/arxiv_2307_16822/LearningPipeline.lean) | Sections II & III (Eqs. (4)–(13), lines 160–250, 304–535) | `polarStateEquiv`, `IsFullWLS`, `IsUnobservableWLS`, `isMeasurementConsistent_of_unobservable`, `IsOneNNEstimate`, `IsKNNEstimate`, `IsOptimalSFParams`, `sfPredict`, `IsOptimalSFStarParams`, `sfStarPredict`, `IsOptimalPMParams`, `IsPMEstimate`, `IsOptimalPMStarParams`, `pmStarWeights`, `IsPMStarEstimate`, `pm_zero_mean_residuals`, `pmStar_zero_mean_residuals`, `sf_zero_mean_residuals`, `sfStar_zero_mean_residuals`, `pmStar_residualVariance_le_pm`, `pmStar_dominates_pm_inSample`, `sfStar_dominates_sf_inSample`, `pm_exact_recovery`, `pmStar_exact_recovery_with_pmStarWeights`, `threeBusACPipelineWitness` |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2307_16822
lake exe axioms --module Papers.arxiv_2307_16822
```
