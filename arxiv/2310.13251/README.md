# Stochastic Conjugate Frameworks for Nonconvex and Nonsmooth Optimization (`arXiv:2310.13251`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of all mathematical definitions, lemmas, theorems, and corollaries in Jiangshan Wang and Zheng Peng, *Stochastic Conjugate Frameworks for Nonconvex and Nonsmooth Optimization* (`arXiv:2310.13251`, `SCG.tex`), verified with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). All declarations live inside `namespace Papers.arxiv_2310_13251`.

## Source & Attribution

- **Title**: *Stochastic Conjugate Frameworks for Nonconvex and Nonsmooth Optimization*
- **Author(s)**: Jiangshan Wang, Zheng Peng
- **Copyright**: Copyright © 2023 Jiangshan Wang, Zheng Peng (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.13251 (`arXiv:2310.13251v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalized Results & Module Map

- [`Papers/arxiv_2310_13251/`](Papers/arxiv_2310_13251/): umbrella module re-exporting all 13 formalization modules.
- [`Papers/arxiv_2310_13251/Defs.lean`](Papers/arxiv_2310_13251/Defs.lean):
  - `HasAvgSmoothGrad` (Assumption 1, eq. (2.6)), `hasAvgSmoothGrad_of_individual`, `hasAvgSmoothGrad_of_uniform`
  - `sarahGradUpdate` (Algorithm 1 & Algorithm 2 mini-batch SARAH recursive gradient update)
  - `betaFR`, `betaAFR`, `betaPR`, `betaFRPR` (Fletcher–Reeves, Adaptive FR, Polak–Ribière, and hybrid FR–PR conjugate-gradient parameters)
  - `scgProxStep`, `scgMomentumStep`, `scgStochGradMap`, `scgMomentumStep_iterate_eq_weighted_sum`
  - `IsEpsOptimal`, `IsGradientDominant`, `isGradientDominant_of_isPolyakLojasiewicz` (composite gradient dominance and Polyak–Łojasiewicz specialization)
  - `phiAux`, `dirBoundCoeff`, `sum_dirBoundCoeff_eq`, `sum_dirBoundCoeff_le`, `sum_dirBoundCoeff_two_eq`, `scgXi`, `scgC`, `scgXi2`, `scgC2`, `scgXiSt`, `scgCSt`, `Thm1ParamCond`, `Thm3ParamCond`, `thm1ParamCond_of_le_sqrt_bound`
- [`Papers/arxiv_2310_13251/ExperimentalLosses.lean`](Papers/arxiv_2310_13251/ExperimentalLosses.lean):
  - `hasLipschitzGrad_comp_inner`
  - Explicit Lipschitz gradient smoothness proofs for all four Section 6.1 nonconvex loss families: Lorenz-like loss (`lorenzLoss`, `L = 4`), normalized sigmoid loss (`normSigmoidLoss`, `L = 4 / (3√3)`), logistic difference loss (`logisticDiffLoss`, `L = 1 / (6√3)` and `L = 92372 / 1000000`), and two-layer neural-network loss (`twoLayerNNLoss`, `L = 4 / 25`), together with counterexamples for the printed `\nabla_w \ell_c` formula (`logisticDiffLossGrad_ne_printed_formula`) and the printed `L = 0.15405` constant (`not_abs_twoLayerNNLossScalarDeriv_sub_le_paper`, `not_hasLipschitzGrad_twoLayerNNLoss_paper`)
- [`Papers/arxiv_2310_13251/SarahVariance.lean`](Papers/arxiv_2310_13251/SarahVariance.lean):
  - Combinatorial without-replacement mini-batch variance identity (`sarahGradUpdate_powersetCard_norm_sub_sq_eq`), `IsUniformMiniBatchGiven`, conditional expectation identity, and epoch-summed SARAH mean-squared error bound (`Lemma 1`, `sum_integral_norm_grad_sub_sarah_sq_le_mul`)
- [`Papers/arxiv_2310_13251/SearchDirection.lean`](Papers/arxiv_2310_13251/SearchDirection.lean):
  - Strong-Wolfe geometric search-direction moment bounds (`Lemma 2`): `integral_norm_searchDir_sq_le_alg1`, `integral_norm_searchDir_sq_le_of_neg_init`, `sum_integral_norm_searchDir_sq_le_alg1`, `sum_integral_norm_searchDir_sq_le_of_neg_init`, and `sum_integral_norm_searchDir_switching_le`
  - Explicit trajectory and uniform-constant counterexamples (`exists_alg1_trajectory_gt_lemma2_bound`, `not_exists_uniform_tau_lemma2_of_bounded_deviation`, `not_exists_tau_without_init_inner_bound`)
- [`Papers/arxiv_2310_13251/InnerDescent.lean`](Papers/arxiv_2310_13251/InnerDescent.lean):
  - Proximal gradient-mapping step-size monotonicity (`norm_gradMapping_anti`), single-step composite Lyapunov descent (`compositeObj_scgMomentumStep_le` and `2x` firm-nonexpansiveness sharpening `compositeObj_scgMomentumStep_le_sharp` for `η ≤ 1`), and integrated inner-loop telescoping bounds (`Lemma 3`: `integral_compositeObj_inner_loop_le`, `integral_compositeObj_inner_loop_le_alg1`, `integral_compositeObj_inner_loop_switching_le`, `integral_compositeObj_inner_loop_switching_le_sharp`)
- [`Papers/arxiv_2310_13251/InnerConvergence.lean`](Papers/arxiv_2310_13251/InnerConvergence.lean):
  - `Theorem 1`: `theorem1_alg1`, `theorem1_alg1_uniform`, `theorem1_alg1_gradMapping_upper`, `theorem1_alg1_gradMapping_upper_uniform`, `theorem1_alg2`, `theorem1_alg2_uniform`, `theorem1_alg2_gradMapping_upper`, `theorem1_alg2_gradMapping_upper_uniform`
  - `Corollary 1`: `corollary1_alg1`, `corollary1_alg1_uniform`, `corollary1_alg2`, `corollary1_alg2_uniform` (`c₂ ≤ 1 / 3`, covering `c₂ ∈ (0, 1 / 5)`)
  - Sample-complexity guarantees (`isEpsOptimal_alg1_of_le`, `isEpsOptimal_alg1_of_epoch_ge`, `isEpsOptimal_alg2_of_le`, `isEpsOptimal_alg2_of_epoch_ge`)
- [`Papers/arxiv_2310_13251/SwitchingVariant.lean`](Papers/arxiv_2310_13251/SwitchingVariant.lean):
  - Hybrid CG/GD switching algorithm (`Algorithm 4`, `switchingConjSteps`, `card_switchingConjSteps`, `total_switchingLineSearch_calls`)
  - `Theorem 3`: sharpened (`theorem3_alg4_sharp`, `theorem3_alg4_gradMapping_upper_sharp`, `theorem3_alg4_restarted_sharp`) and literal `SCG.tex` line 800 bounds (`theorem3_alg4`, `theorem3_alg4_gradMapping_upper`, `theorem3_alg4_restarted`)
  - `Theorem 4`: `theorem4_repaired_of_grad_le_gradMapping`, `theorem4_s1`, `theorem4_repaired_smooth`, `theorem4_smooth_of_pow_le_half`, together with `scgC_lt_scgCSt` and `deltaSt_printed_lt_repaired`
- [`Papers/arxiv_2310_13251/OuterConvergence.lean`](Papers/arxiv_2310_13251/OuterConvergence.lean):
  - `Theorem 2` (eqs. (4.9)–(4.10)): `gradMapping_wTilde_eq_of_uniform_iterate`, `theorem2_alg1_of_grad_le_gradMapping`, `theorem2_alg1_s1`, `theorem2_alg1_smooth`, `theorem2_alg2_of_grad_le_gradMapping`, `theorem2_alg2_s1`, `theorem2_alg2_uniform`, `theorem2_alg2_smooth`
  - Radius ordering (`0 < Δ̄ ≤ Δ`, `SCG.tex` line 646): `alg2Radius_le_alg1Radius`, `alg2Radius_lt_alg1Radius`, `alg2Radius_pos`
  - `Corollary 2`: `scgXiPrime`, `corollary2_alg1`, `corollary2_alg2`
- [`Papers/arxiv_2310_13251/Witnesses.lean`](Papers/arxiv_2310_13251/Witnesses.lean):
  - Non-degenerate multi-component stochastic quadratic trajectory witnesses (`twoComponentQuad_stochastic_trajectory_witness`, `twoComponentQuad_nonstationary_trajectory_witness`), contraction-regime parameter witness (`contraction_regime_joint_witness`), nonzero-composite trajectory witness (`nonzero_composite_stochastic_theorem1_witness`), ascent-restart Wolfe counterexamples (`not_wolfe_curvature_of_pos_init_dir`, `twoComponentQuad_pos_init_dir_not_wolfe`), and composite counterexamples (`composite_grad_norm_gt_gradMapping_norm_witness`, `composite_outer_epoch_grad_norm_gt_gradMapping_witness`)
- [`Papers/arxiv_2310_13251/ExtendedWitnesses.lean`](Papers/arxiv_2310_13251/ExtendedWitnesses.lean):
  - Product probability infrastructure (`epochProdMeasure`, `epochFiltration`, `eraseCoordBatch`) and multi-epoch (`s = 2`, `m = 7`, `b = 8 < n = 9`) smooth stochastic trajectory witnesses (`alg2_smooth_joint_witness`, `alg1_smooth_joint_witness`)
- [`Papers/arxiv_2310_13251/SwitchingWitnesses.lean`](Papers/arxiv_2310_13251/SwitchingWitnesses.lean):
  - Multi-epoch (`s = 2`, `m = 7`, `t = 2`, `q = 3`, `b = 8 < n = 9`) switching smooth stochastic trajectory witness (`alg4_smooth_joint_witness`)
- [`Papers/arxiv_2310_13251/CompositeWitnesses.lean`](Papers/arxiv_2310_13251/CompositeWitnesses.lean):
  - Multi-epoch (`s = 2`, `m = 3`, `b = 10 < n = 11`) nonsmooth composite (`φ(w) = |w| ≠ 0`) trajectory witness (`composite_alg2_and_alg4_joint_witness`)
- [`Papers/arxiv_2310_13251/LastIterateCounterexamples.lean`](Papers/arxiv_2310_13251/LastIterateCounterexamples.lean):
  - Deterministic last-iterate vs. uniform inner-iterate average counterexamples (`deterministic_last_iterate_gt_uniform_avg_alg2`, `deterministic_last_iterate_gt_uniform_avg_alg1_const_eta`)

## Formalization Notes

1. **Deterministic-restart initial direction sign (`SCG.tex:362,1238` vs. `SCG.tex:491,538,584,606,675`, `arXiv:2310.13251`)**: Algorithm 2 (`SCG.tex:362`) and Appendix A (`SCG.tex:1238`) define the restarted initial search direction as the steepest-descent direction `d_0^{(s)} = -v_0^{(s)} = -\nabla f(w_0^{(s)})`, whereas the summaries at `SCG.tex:491,538,584,606,675` omit the minus sign (`d_0^{(s)} = v_0^{(s)}`). If `v_0 ≠ 0` and `d_0 = v_0`, strong Wolfe curvature (`SCG.tex:413`) fails for every `c₂ > 0` (`Papers.arxiv_2310_13251.not_wolfe_curvature_of_pos_init_dir`, `Papers.arxiv_2310_13251.twoComponentQuad_pos_init_dir_not_wolfe`). The formalization uses `d_0 = -v_0 = -\nabla f(w_0)` throughout Algorithm 2.
2. **Non-restarted initial-epoch hypotheses in Lemma 2 (`SCG.tex:485-490,1200-1238`, `arXiv:2310.13251`)**:
   - In Appendix A (`SCG.tex:1237`), bounded estimator deviation `𝔼[‖v_k^{(s)} - \nabla f(w_k^{(s)})‖^2] ≤ σ^2` does not imply a uniform constant `τ > 0` with `𝔼[|‖d_0^{(s)}‖^2 - ‖v_0^{(s)}‖^2|] ≤ τ σ^2` over all initial points `w_0`, because `‖v_m‖^2 - ‖\nabla f(w_m)‖^2` has a cross term `2⟪\nabla f(w_m), v_m - \nabla f(w_m)⟫` growing linearly with `‖\nabla f(w_m)‖` (`Papers.arxiv_2310_13251.exists_alg1_trajectory_gt_lemma2_bound`, `Papers.arxiv_2310_13251.not_exists_uniform_tau_lemma2_of_bounded_deviation`).
   - In Appendix A (`SCG.tex:1204`), applying strong Wolfe curvature at `k = 0` when `d_0 ≠ -v_0` requires `-⟪v_0, d_0⟫ ≤ (1 / (1 - c₂)) ‖v_0‖^2` (`Papers.arxiv_2310_13251.not_exists_tau_without_init_inner_bound`).
   - Both conditions (`hinit` and `hdev`) are stated explicitly in `integral_norm_searchDir_sq_le_alg1`, `theorem1_alg1`, `corollary1_alg1`, `theorem2_alg1_of_grad_le_gradMapping`, `theorem2_alg1_smooth`, `corollary2_alg1`, and the corresponding Algorithm 4 theorems.
3. **Output iterate vs. uniform inner-iterate average (`SCG.tex:350,380,526,540,789,799` vs. `SCG.tex:1427`, `arXiv:2310.13251`)**: The algorithm pseudocode sets `\widetilde{w}_s = w_m^{(s)}` (`SCG.tex:350,380,789`) and the theorem displays write `‖\mathcal{G}_\eta(w_m^{(s)})‖^2`, while Appendix C (`SCG.tex:1427`) proves the bound for the uniform inner-iterate draw `\widetilde{w}_s \sim U(\{w_k^{(s)}\}_{k=0}^m)`. Even on deterministic trajectories (`b = n = 2`, `m = 2`), `‖\mathcal{G}_\eta(w_m)‖^2` can strictly exceed the uniform average (`Papers.arxiv_2310_13251.deterministic_last_iterate_gt_uniform_avg_alg2`, `Papers.arxiv_2310_13251.deterministic_last_iterate_gt_uniform_avg_alg1_const_eta`). The formalization states the inner-loop bounds for the uniform average over `0 ≤ k ≤ m` (`theorem1_alg1`, `theorem1_alg1_uniform`, `theorem1_alg2`, `theorem1_alg2_uniform`, `theorem3_alg4`) and proves that independent uniform sampling satisfies the outer-epoch output condition `hwTilde_succ` (`gradMapping_wTilde_eq_of_uniform_iterate`, `theorem2_alg2_uniform`).
4. **Outer-epoch telescoping in Theorem 2 and Theorem 4 for `φ ≠ 0` (`SCG.tex:630,833`, `arXiv:2310.13251`)**: At `SCG.tex:630`, telescoping across outer epochs replaces `𝔼[‖\nabla f(\widetilde{w}_{s-1})‖^2]` with `𝔼[‖\mathcal{G}_\eta(\widetilde{w}_{s-1})‖^2]`. When `φ = 0`, `\mathcal{G}_\eta = \nabla f` identically (`theorem2_alg1_smooth`, `theorem2_alg2_smooth`, `theorem4_repaired_smooth`, `theorem4_smooth_of_pow_le_half`). When `φ ≠ 0`, `‖\mathcal{G}_\eta(w)‖ < ‖\nabla f(w)‖` can hold at a composite stationary point (`Papers.arxiv_2310_13251.composite_grad_norm_gt_gradMapping_norm_witness`, `Papers.arxiv_2310_13251.composite_outer_epoch_grad_norm_gt_gradMapping_witness`); accordingly, the general composite outer-loop theorems include `hgrad_le : ∀ k, 1 ≤ k → k < s → 𝔼[‖\nabla f(\widetilde{w}_k)‖^2] ≤ 𝔼[‖\mathcal{G}_{\eta_2}(\widetilde{w}_k)‖^2]` (`theorem2_alg1_of_grad_le_gradMapping`, `theorem2_alg2_of_grad_le_gradMapping`, `theorem4_repaired_of_grad_le_gradMapping`), which holds vacuously when `s = 1` (`theorem2_alg1_s1`, `theorem2_alg2_s1`, `theorem4_s1`).
5. **Theorem 3 coefficient and Theorem 4 noise radius (`SCG.tex:800,825-830,1464,1486`, `arXiv:2310.13251`)**:
   - Using the `2x` firm-nonexpansiveness sharpening (`compositeObj_scgMomentumStep_le_sharp` for `η ≤ 1`, implied by `Thm3ParamCond`), the formalization proves both the sharper `1 / ((m + 1) γ η₁^2)` gap bound (`theorem3_alg4_sharp`) and the literal `SCG.tex:800` display (`theorem3_alg4`), as well as the sharper `scgCSt / 2` noise term.
   - In `SCG.tex:825-826` (Theorem 4), `δ_k^{st}` matches Appendix D (`SCG.tex:1486`) while `\Delta^{st}` is printed with `C` (`scgC`) instead of `C^{st}` (`scgCSt`), where `C < C^{st}` strictly for `q ≥ 1, σ ≠ 0` (`scgC_lt_scgCSt`, `deltaSt_printed_lt_repaired`). The formalization proves `theorem4_repaired_of_grad_le_gradMapping` and `theorem4_repaired_smooth` with `C^{st}`, and also proves the literal `SCG.tex:829` bound with `C` in the smooth regime when `\hat{\beta}^q ≤ 1 / 2` (`theorem4_smooth_of_pow_le_half`, where `C^{st} / 2 ≤ C`).
   - In Appendix D (`SCG.tex:1464`), the complement `Finset.Icc 1 m \ H` has cardinality `m - q` (`card_sdiff_switchingConjSteps`) rather than `m - 1 - q`, giving `m + q` instead of `m - 1 + q` at `SCG.tex:1474`; `Thm3ParamCond` (`SCG.tex:1481`) still closes the bound directly via the factor `2` in `2 + 4 \eta_2^2`.
6. **Section 6.1 nonconvex experimental loss formulas (`SCG.tex:890,905`, `arXiv:2310.13251`)**:
   - At `SCG.tex:890` (logistic difference loss `\ell_c`), the printed gradient `\nabla_w \ell_c` duplicates the normalized sigmoid formula `\nabla_w \ell_b`; `ExperimentalLosses.lean` formalizes the exact derivative of `\ell_c`, proves `L = 0.092372` (`hasLipschitzGrad_logisticDiffLoss_paper`), and proves disagreement with the duplicated formula (`logisticDiffLossGrad_ne_printed_formula`).
   - At `SCG.tex:905` (two-layer neural network loss `\ell_d`), the printed constant `L = 0.15405` is slightly below `\ell_d''(-\ln(5 / 8)) = 4400 / 28561 ≈ 0.15405623`; `ExperimentalLosses.lean` disproves `L = 0.15405` (`not_abs_twoLayerNNLossScalarDeriv_sub_le_paper`, `not_hasLipschitzGrad_twoLayerNNLoss_paper`) and proves the valid global bound `L = 4 / 25 = 0.16` (`hasLipschitzGrad_twoLayerNNLoss`; the true supremum is `≈ 0.154057`).

## Scope & Verification

- Every mathematical definition, lemma, theorem, and corollary in the compiled source `SCG.tex` (`arXiv:2310.13251`) is formalized and proven under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`); `Algorithm 3` (`SCG.tex` lines 719–730) is an expository restatement of the background PAGE algorithm of Li et al. (2021) with no standalone theorem, and empirical benchmark plots and runtime tables in Sections 6.2–6.4 are outside theorem scope.
