# Building A Theoretical Foundation for Combining Negative Controls and Replicates

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization (`v4.36.0`) of the asymptotic RUV-III and PRPS theory in *Building A Theoretical Foundation for Combining Negative Controls and Replicates* (`arXiv:2310.01918v2`, 2025-06-17 `aism.tex`).

## Source & Attribution

- **Title**: *Building A Theoretical Foundation for Combining Negative Controls and Replicates*
- **Author(s)**: Jiming Jiang, Johann A. Gagnon-Bartsch, Terence P. Speed
- **Copyright**: Copyright © 2025 Jiming Jiang, Johann A. Gagnon-Bartsch, Terence P. Speed (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.01918 (`arXiv:2310.01918v2`, 2025-06-17 `aism.tex`); arXiv math.ST (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalized Scope

All declarations live strictly inside `namespace Papers.arxiv_2310_01918` with zero `sorry`s.

Formalized mathematical scope from `aism.tex` (`arXiv:2310.01918v2`):
- **Model & Definitions**: mapping matrices (`IsMappingMatrix`), replicate/centering orthogonal projections (`repProj`, `repPerp`, `centeringProj`, `centeringPerp`), ordered eigendecomposition (`IsRuvEigendecomp` + existence `exists_isRuvEigendecomp`), RUV-III estimators (`ruvAlphaHat`, `ruvWHat`, `ruvEstimate`), Definition 1 (`ApproxUnwantedVariation`), regularity eigenvalues (`lambdaMinWithin`, `lambdaMaxTotal`), and PRPS operators (`IsAveragingMatrix`, `prpsStack`, `prpsMr`, `prpsM0`, `prpsM`, `prpsX`).
- **Results proved**: Lemma 1 (`lemma1_weyl`), Theorem 1 (`theorem1_known_k`, `theorem1_general_noise`, `theorem1_heteroscedastic`), Theorem 2 (`theorem2_underestimation`, `theorem2_underestimation_inf`), Corollary 1 (`corollary1_k_hat_ge_k0`, `corollary1_ruvDimHat_ge_k0`), Theorem 3 (`theorem3_uniform_ge_k0`, `theorem3_tendsto_seq_k`, `theorem3_fixed_k`), Corollary 2 (`corollary2_k_max`), Theorem 4 (`theorem4_random_k_hat`, `theorem4_ruvDimHat`, `theorem4_k_max`), Theorem 5 (`theorem5_prps_eigendecomp`, `theorem5_prps_theorem1`, `theorem5_prps_theorem2`, `theorem5_prps_corollary1`, `theorem5_prps_theorem3_uniform`, `theorem5_prps_theorem3_tendsto_seq`, `theorem5_prps_corollary2_k_max`, `theorem5_prps_theorem4`, `theorem5_prps_theorem4_k_max`), and unconditional joint non-vacuity witnesses (`standard_ruv_joint_nonvacuity`, `prps_joint_nonvacuity`).
- **Sharp regularity refinements**: Theorems 1–5 incorporate the additional regularity hypotheses documented with compiling counterexamples under `## Formalization Notes` below: `m / (λ_m n) → 0` or `‖ε‖ = o_P(√(λ_m n))` in Theorems 1–4 and Corollaries 1–2; `m_0 / (λ_{m,r} n) → 0` in Theorem 5; `(ξ_c ξ_cᵀ).PosDef` / `(ξ_rc ξ_rcᵀ).PosDef` with probability tending to `1`; `1_mᵀ W = 0`; and in PRPS Theorem 5, `λ_{M,r} = O(λ_{m,r})` (`hWr_cond1`) suffices for PRPS Theorems 1, 3, Corollary 2, and Theorem 4, whereas PRPS Theorem 2 and Corollary 1 additionally require full-`W` `λ_M(W) = O(λ_{m,r})` (`hW_cond1`). Note also that in Theorem 5, `m - s = m_r - s_r` holds definitionally and `s → ∞` is not needed.
- **Outside formal scope**: Section 5 (`sims.tex`, `brain.tex`) and the Figures / Supplementary Material (`supplementary_figures.tex`) present empirical Monte Carlo simulations and a microarray dataset analysis rather than mathematical theorems, and are not formalized.

## Formalization Notes

Four statement-level regularity conditions that are left implicit in `aism.tex` (`arXiv:2310.01918v2`, 2025-06-17 revision) are required for the theorems to hold as stated. Each is accompanied by compiling counterexample theorems under standard Lean axioms together with the corresponding sharp repaired theorems and all downstream consequences:

1. **Asymptotic rate `m / (λ_m n) → 0` (and `m_0 / (λ_{m,r} n) → 0` in PRPS)** (`aism.tex:285-299`, Theorem 1; `aism.tex:364-436`, Theorems 2–4 and Corollaries 1–2; `aism.tex:574-583`, Theorem 5; `aism.tex:657` and `aism.tex:1009-1031`, Appendix):
   - *Observation*: Theorem 1 assumes Conditions (I)–(IV) (`n, m - s → ∞`, `liminf (n_c / n) > 0`, `λ_M = O(λ_m)`, `λ_m → ∞`) without constraining the relative growth of `m`, `n`, and `λ_m`. For an `m × n` matrix `ε` of i.i.d. standardized Rademacher entries, `‖ε‖ ≥ √m` almost surely, so `‖ε‖ = √n O_P(1)` fails when `m / n → ∞`, and when `m / (λ_m n) → ∞` the projected error `‖P_{M⊥} ε‖` dominates `‖W α‖`, falsifying `ApproxUnwantedVariation` under all stated conditions of Theorem 1. Similarly, in PRPS Theorem 5 (`aism.tex:1009-1031`, Eqs. `(62)`–`(63)`), `‖ε‖ ≤ (‖A_a‖ + 1) √n O_P(1)` omits `m_0 / (λ_{m,r} n) → 0`; when `m_0 / (λ_{m,r} n) → ∞`, unaveraged non-replicated noise on the bottom `s_{nr}` rows falsifies `ApproxUnwantedVariation` even if both replicated `hWr_cond1` and full-`W` `hW_cond1` hold.
   - *Counterexamples*: `Papers.arxiv_2310_01918.not_opNorm_rademacherMatrixSlice_isBigOInProb_sqrt_cols`, `Papers.arxiv_2310_01918.thm1Counterexample_satisfies_stated_hypotheses`, and `Papers.arxiv_2310_01918.exists_eigendecomp_not_approxUnwantedVariation_thm1Counterexample` ([Counterexamples.lean](Papers/arxiv_2310_01918/Counterexamples.lean)), strengthened with exact i.i.d. Condition (III) in `Papers.arxiv_2310_01918.thm1Counterexample_satisfies_exact_conditionIII` ([NonVacuity.lean](Papers/arxiv_2310_01918/NonVacuity.lean)); and for PRPS, `Papers.arxiv_2310_01918.hm0Ce_satisfies_stated_hypotheses`, `Papers.arxiv_2310_01918.not_approxUnwantedVariation_hm0Ce`, and `Papers.arxiv_2310_01918.exists_eigendecomp_not_hm0Ce` ([PrpsHm0Counterexample.lean](Papers/arxiv_2310_01918/PrpsHm0Counterexample.lean)).
   - *Repair*: Using the rectangular fourth-moment spectral-norm bound `‖ε‖ = O_P(√(m + n))` (`Papers.arxiv_2310_01918.l2_opNorm_iid_isBigOInProb_sqrt_add` in [RandomMatrixOpNorm.lean](Papers/arxiv_2310_01918/RandomMatrixOpNorm.lean)), Theorems 1–4 and Corollaries 1–2 assume `m / (λ_m n) → 0` (and Theorem 5 assumes `m_0 / (λ_{m,r} n) → 0`), yielding `‖ε‖ = o_P(√(λ_m n))`; sharper general-noise versions are also proved directly under `‖ε‖ = o_P(√(λ_m n))`.

2. **Positive definiteness `ξ_c ξ_cᵀ > 0` (and `n_c ≥ k`)** (`aism.tex:240-243`, Eq. `(5)`; `aism.tex:415-436`, Eq. `(17)`, Theorem 3, Corollary 2, Theorem 4; `aism.tex:581`, Theorem 5 `(v)`; `aism.tex:851-964`, Appendix):
   - *Observation*: Condition (I) requires only `liminf (n_c / n) > 0` while `m` and `n` diverge independently, permitting `n_c < m` (or `n_c < m_r`, or `n_c < k ≤ m - s`). When `n_c < m`, `ξ_c ξ_cᵀ` has rank at most `n_c < m` and is singular, so `(ξ_c ξ_cᵀ)^{-1/2}` in Eq. `(17)` does not exist; when `n_c < k`, `U_{(k)}ᵀ Y_c Y_cᵀ U_{(k)}` in Eq. `(5)` is singular. (Relatedly, `aism.tex:982` writes `K ≤ m_r` in the PRPS eigendecomposition discussion, whereas `P_{M_r⊥}` has rank at most `m_r - s_r` and Theorem 5 line 583 states `k_N ≤ m_r - s_r`.)
   - *Counterexamples*: `Papers.arxiv_2310_01918.not_posDef_mul_transpose_of_cols_lt`, `Papers.arxiv_2310_01918.not_posDef_gram_of_cols_lt`, and `Papers.arxiv_2310_01918.singular_gram_and_ruvWHat_eq_zero_of_negControls_lt_k` ([Counterexamples.lean](Papers/arxiv_2310_01918/Counterexamples.lean)).
   - *Repair*: Theorems 3–4 and Corollary 2 include `(ξ_c * ξ_cᵀ).PosDef` with probability tending to `1` alongside `(17)` ([Theorem3.lean](Papers/arxiv_2310_01918/Theorem3.lean), [Theorem4.lean](Papers/arxiv_2310_01918/Theorem4.lean)), and Theorem 5 includes `(ξ_rc * ξ_rcᵀ).PosDef` with probability tending to `1` alongside PRPS condition `(v)` ([Theorem5.lean](Papers/arxiv_2310_01918/Theorem5.lean)).

3. **Full-matrix total-to-replicated signal ratio `λ_M(W) = O(λ_{m,r})` in PRPS Theorem 2 and Corollary 1** (`aism.tex:542-548`, Eq. `(23)`; `aism.tex:579-580`, Theorem 5 `(iv)`):
   - *Observation*: Theorem 5 `(iv)` imposes Conditions `(6)` and `(7)` only on the first `m_r` rows `W_r` (`λ_{M,r} = O(λ_{m,r})` and `λ_{m,r} → ∞`), leaving the non-replicated rows of `W_0` in `W = [A_a; I_{m_0}] W_0` unconstrained. While PRPS Theorems 1, 3, Corollary 2, and Theorem 4 hold under `λ_{M,r} = O(λ_{m,r})` (`hWr_cond1`) alone, PRPS Theorem 2 and Corollary 1 fail without `λ_M(W) = O(λ_{m,r})` (`hW_cond1`): large energy in non-replicated rows of `W` couples with finite-sample cross-row correlation between `α_0` and `α_1`, driving `frobNormSq (est 2) < frobNormSq (est 1)` with bounded positive probability at `k_0 = 2`.
   - *Counterexamples*: `Papers.arxiv_2310_01918.wCe_satisfies_stated_hypotheses` ([PrpsWCond1Remainder.lean](Papers/arxiv_2310_01918/PrpsWCond1Remainder.lean)), `Papers.arxiv_2310_01918.wCe_prob_frob_est2_lt_est1_eventually`, `Papers.arxiv_2310_01918.not_prps_thm2_and_cor1_wCe`, and `Papers.arxiv_2310_01918.exists_eigendecomp_not_wCe` ([PrpsWCond1Counterexample.lean](Papers/arxiv_2310_01918/PrpsWCond1Counterexample.lean)).
   - *Repair*: In [Theorem5.lean](Papers/arxiv_2310_01918/Theorem5.lean), `theorem5_prps_theorem1`, `theorem5_prps_theorem3_*`, `theorem5_prps_corollary2_k_max`, and `theorem5_prps_theorem4*` assume only `hWr_cond1` (`λ_{M,r} ≤ C_W λ_{m,r}`), whereas `theorem5_prps_theorem2`, `theorem5_prps_theorem2_inf`, `theorem5_prps_corollary1`, and `theorem5_prps_corollary1_ruvDimHat` additionally assume `hW_cond1` (`λ_M(W) ≤ C_W λ_{m,r}`).

4. **Centering `1_mᵀ W = 0` under PRPS stacking** (`aism.tex:507-548`, Eqs. `(18)`–`(23)`; `aism.tex:992`, Eq. `(61)`):
   - *Observation*: RUV-III requires `1_mᵀ W = 0` (`aism.tex:223`) so that centering `P_{1⊥} Y_c` preserves `W α_c`. Under PRPS stacking `W = [A_a; I_{m_0}] W_0`, assuming only `1_{m_0}ᵀ W_0 = 0` and row-stochasticity `A_a 1_{m_0} = 1_{m_{pa}}` does not force `1_mᵀ W = 0` when assays appear with unequal column weights in `1_{m_{pa}}ᵀ A_a`.
   - *Counterexample*: `Papers.arxiv_2310_01918.prpsUncentered_not_centered` ([Counterexamples.lean](Papers/arxiv_2310_01918/Counterexamples.lean)).
   - *Repair*: [PrpsModel.lean](Papers/arxiv_2310_01918/PrpsModel.lean) and [Theorem5.lean](Papers/arxiv_2310_01918/Theorem5.lean) explicitly assume `1_mᵀ W = 0` (`hW_orth`) on the combined PRPS matrix `W`.

## Module Overview

| Module | Source Correspondence | Key Declarations |
| :--- | :--- | :--- |
| [Asymptotics.lean](Papers/arxiv_2310_01918/Asymptotics.lean) | Stochastic order notation; Condition (II) | `WithProbTendstoOne`, `IsBigOInProb`, `IsLittleOInProb`, `IsZeroMeanCovFourthMomentCols`, `norm_cols_isBigOInProb`, `sampleCov_sub_isBigOInProb` |
| [MatrixHelpers.lean](Papers/arxiv_2310_01918/MatrixHelpers.lean) | Matrix norm & eigenvalue tools; Lemma 1 (Section 6) | `frobNormSq`, `lemma1_weyl`, `minEigenvalue_transpose_mul_le_eigenvalues₀_mul_transpose`, `minEigenvalue_mul_le_minEigenvalue_sqrt_conj` |
| [Model.lean](Papers/arxiv_2310_01918/Model.lean) | Sections 1.2 & 2 (`eq:M_expression`–`eq:Wcond2`, Def. 1) | `IsMappingMatrix`, `repPerp`, `centeringPerp`, `IsRuvEigendecomp`, `exists_isRuvEigendecomp`, `ruvAlphaHat`, `ruvWHat`, `ApproxUnwantedVariation`, `lambdaMinWithin`, `lambdaMaxTotal`, `exists_nontrivial_mappingMatrix_and_W` |
| [RandomMatrixOpNorm.lean](Papers/arxiv_2310_01918/RandomMatrixOpNorm.lean) | Condition (III); Section 6 RMT `‖ε‖` bound | `IsIIDZeroMeanFourthMomentEntries`, `measure_l2_opNorm_iid_gt_le`, `l2_opNorm_iid_isBigOInProb_sqrt_add`, `l2_opNorm_iid_isBigOInProb_sqrt_cols` |
| [AlgebraicDecomp.lean](Papers/arxiv_2310_01918/AlgebraicDecomp.lean) | Section 6 (`eq:expr1`–`eq:Q_decom`, `eq:prps_ed`–`eq:ub_Aa`) | `ruvWHat_mul_ruvAlphaHat_decomp`, `g_pop`, `g_pop_sub_ge`, `frobNormSq_leadingTerm_sub_g_pop_eq_sum_d`, `schur_proj_and_Q_decomp`, `IsAveragingMatrix`, `prps_eigendecomp_and_estimator_reduction` |
| [Counterexamples.lean](Papers/arxiv_2310_01918/Counterexamples.lean) | Theorem 1, rank-deficiency, and PRPS centering witnesses | `not_opNorm_rademacherMatrixSlice_isBigOInProb_sqrt_cols`, `thm1Counterexample_satisfies_stated_hypotheses`, `exists_eigendecomp_not_approxUnwantedVariation_thm1Counterexample`, `singular_gram_and_ruvWHat_eq_zero_of_negControls_lt_k`, `prpsUncentered_not_centered` |
| [Theorem1.lean](Papers/arxiv_2310_01918/Theorem1.lean) | Section 2 (Theorem 1 & heteroscedastic remark) | `ruvEstimate`, `subspace_bounds_of_le_k0`, `subspace_gram_bounds_of_le_k0`, `theorem1_general_noise`, `theorem1_known_k`, `theorem1_known_k_ruvWHat`, `theorem1_heteroscedastic` |
| [Theorem2.lean](Papers/arxiv_2310_01918/Theorem2.lean) | Section 3.1 (Theorem 2, `eq:thm2`, Corollary 1) | `IsRuvDimMaximizer`, `ruvDimHat`, `theorem2_underestimation`, `theorem2_underestimation_inf`, `corollary1_k_hat_ge_k0`, `corollary1_ruvDimHat_ge_k0` |
| [Theorem3.lean](Papers/arxiv_2310_01918/Theorem3.lean) | Section 3.2 (`eq:add_cond`, Theorem 3, Corollary 2) | `pos_eigenvalues_of_repPerp_and_posDef_gram`, `posDef_gram_of_isOrthonormalCols`, `theorem3_uniform_ge_k0`, `theorem3_tendsto_seq_k`, `theorem3_fixed_k`, `corollary2_k_max` |
| [PrpsModel.lean](Papers/arxiv_2310_01918/PrpsModel.lean) | Section 4 (`eq:LMM0`–`eq:Mr`) & PRPS `k ≤ k₀` bounds | `prpsStack`, `prpsMr`, `prpsM0`, `prpsM`, `prpsX`, `prpsStack_Y0_eq_LMM1`, `lambdaMinWithin_prpsM_eq`, `prps_eps_isLittleOInProb`, `prps_k_le_k0_bounds` |
| [Theorem4.lean](Papers/arxiv_2310_01918/Theorem4.lean) | Section 3.2 (Theorem 4 & `K = m - s`) | `approxUnwantedVariation_of_uniform_and_random_range`, `theorem4_random_k_hat`, `theorem4_ruvDimHat`, `theorem4_fixed_K`, `theorem4_k_max` |
| [Theorem5.lean](Papers/arxiv_2310_01918/Theorem5.lean) | Section 4 (Theorem 5 PRPS extension) | `theorem5_prps_eigendecomp`, `theorem5_prps_theorem1`, `theorem5_prps_theorem2`, `theorem5_prps_corollary1`, `theorem5_prps_theorem3_uniform`, `theorem5_prps_theorem3_tendsto_seq`, `theorem5_prps_corollary2_k_max`, `theorem5_prps_theorem4`, `theorem5_prps_theorem4_k_max` |
| [PrpsCounterexampleHelpers.lean](Papers/arxiv_2310_01918/PrpsCounterexampleHelpers.lean) | Shared PRPS averaging & Gram concentration helpers | `disjointPairAa`, `opNorm_disjointPairAa_rademacher_isBigO`, `rowGram_sub_diag_wp`, `posDef_xi_rc_and_conj_bound_rademacher`, `hadd_cond_rademacher` |
| [PrpsHm0Counterexample.lean](Papers/arxiv_2310_01918/PrpsHm0Counterexample.lean) | PRPS `m_0 / (λ_{m,r} n) → 0` necessity witness | `hm0Ce_satisfies_stated_hypotheses`, `not_approxUnwantedVariation_hm0Ce`, `exists_eigendecomp_not_hm0Ce` |
| [PrpsWCond1Model.lean](Papers/arxiv_2310_01918/PrpsWCond1Model.lean) | PRPS `hW_cond1` counterexample model & eigenspectrum | `wCeMpr`, `wCeMrrMat`, `wCeAa`, `wCeW0`, `wCeW`, `wCeAlpha`, `wCeEps0`, `wCeY0`, `wCeV_orthonormal`, `wCe_eigs` |
| [PrpsWCond1Tail.lean](Papers/arxiv_2310_01918/PrpsWCond1Tail.lean) | Rademacher cross-row joint tail lower bound | `wCeProd`, `wCeZc`, `wCeBlk`, `wCeZd`, `wCe_joint_tail_ge`, `wCe_zd_abs_gt_le` |
| [PrpsWCond1Remainder.lean](Papers/arxiv_2310_01918/PrpsWCond1Remainder.lean) | PRPS `wCe*` hypothesis check & remainder order `o_P` | `wCe_satisfies_stated_hypotheses`, `wCe_good_event_tail_ge`, `wCe_eps_isBigO`, `wCe_prps_bounds`, `wCe_frobNormSq_est_sub_lead_isLittleO` |
| [PrpsWCond1Counterexample.lean](Papers/arxiv_2310_01918/PrpsWCond1Counterexample.lean) | Refutation of PRPS Thm 2 & Cor 1 without `hW_cond1` | `wCe_lead_k1_sub_W_alpha_ge`, `wCe_prob_frob_est2_lt_est1_eventually`, `not_prps_thm2_and_cor1_wCe`, `exists_eigendecomp_not_wCe` |
| [NonVacuity.lean](Papers/arxiv_2310_01918/NonVacuity.lean) | Joint hypothesis & conclusion non-vacuity witnesses | `thm1Counterexample_satisfies_exact_conditionIII`, `standard_ruv_joint_nonvacuity`, `prps_joint_nonvacuity` |
| [Papers/arxiv_2310_01918/](Papers/arxiv_2310_01918/) | Root umbrella export | Re-exports all modules above |

## Dependencies & Verification

Built on canonical matrix, eigenvalue, concentration, truncation, and sample-covariance infrastructure from `Mathlib`, `TauCeti` (`TauCeti.Analysis.Matrix.{L2OpNorm,Eigenvalues.Basic}`), and `PaperLib` (`PaperLib.Analysis.Matrix.{HermitianInverse,SingularSubspacePerturbation}`, `PaperLib.Optimization.Conic.SymmFrobenius`, `PaperLib.LinearAlgebra.TensorProduct.ModeProduct`, `PaperLib.Probability.{Concentration.EmpiricalDensityBernstein,CentralLimitTheorem.MatrixSlutsky}`, `PaperLib.Probability.SpikedSampleCovariance.{EnsembleFoundations,EntryTruncation,OperatorNormBounds}`).

Verify the full library with:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2310_01918'
lake exe axioms --module 'Papers.arxiv_2310_01918'
```
