# A New Inexact Gradient Descent Method with Applications to Nonsmooth Convex Optimization

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Pham Duy Khanh, Boris S. Mordukhovich, and Dat Ba Tran,
*A New Inexact Gradient Descent Method with Applications to Nonsmooth Convex Optimization*
(`arXiv:2303.08785`), placed entirely inside `namespace Papers.arxiv_2303_08785`.

## Source & Attribution

- **Title**: *A New Inexact Gradient Descent Method with Applications to Nonsmooth Convex Optimization*
- **Author(s)**: Pham Duy Khanh, Boris S. Mordukhovich, Dat Ba Tran
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2303.08785 (`arXiv:2303.08785v2`); arXiv math.OC
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

| Module | Source Section | Summary |
|:--- |:--- |:--- |
| `Papers/arxiv_2303_08785/` | Umbrella | Public umbrella re-exporting all four paper modules |
| `Papers/arxiv_2303_08785/KLDescent.lean` | Section 2 | Euclidean matrix/$\ell_1$ norms, $\mathcal{C}^{1,1}$ descent lemma, integral KL property, semialgebraic KL verification, global iterate convergence & KL rate dichotomy |
| `Papers/arxiv_2303_08785/InexactGradient.lean` | Section 3 | Inexact Gradient Descent (`IGD`), backtracking step-index complexity, forward/centered finite differences, Moreau envelope gradient approximations, global stationarity & KL rates |
| `Papers/arxiv_2303_08785/ProximalPoint.lean` | Section 4 (intro & §4.1) | Moreau envelope & proximal map regularity, Gradient-Based Inexact Proximal Point Method (`GIPPM`), finite termination, global convergence & KL rates via `IGD` reduction, semialgebraic convex KL, relative-error & Rockafellar-type extensions |
| `Papers/arxiv_2303_08785/AugmentedLagrangian.lean` | Section 4 (§4.2) | Primal–dual Lagrangian & augmented Lagrangian for linearly equality-constrained nonsmooth convex programs, proximal representation, Sion minimax & proximal error bound, Gradient-Based Inexact Augmented Lagrangian Method (`GIALM`), finite termination, primal–dual convergence & KL rates |

## Formalized Results

### Section 2 (`KLDescent.lean`)

- **Norms & $\mathcal{C}^{1,1}$ descent**: `euclideanMatrixNorm`, `exists_norm_eq_one_norm_toEuclideanLin_eq`, `euclideanMatrixNorm_eq_sSup_unitSphere`, `euclideanL1Norm`, `norm_le_euclideanL1Norm`, `euclideanL1Norm_le_sqrt_mul_norm`, `IsStationaryPoint`, `hasLipschitzGrad_of_lipschitz_gradient`, `apply_le_add_inner_gradient_add_div_norm_sq` (Lemma 2.1), `exists_descent_condition_not_lipschitz_gradient` (Remark 2.2).
- **Kurdyka–Łojasiewicz property**: `HasAbsilKLWith`, `HasAbsilKLAt`, `HasAbsilKLPowerAt` (Definition 2.3), `hasAbsilKLAt_of_not_isStationaryPoint` (Remark 2.4(i)), `hasAbsilKLAt_of_hasLocalSubdiffKLAt`, `hasAbsilKLPowerAt_of_hasSubdiffLojasiewiczAt` (Remark 2.4(ii)), `isSemialgebraicEReal_mul_coe`, `isSemialgebraicEReal_iInf_append`, `exists_hasAbsilKLPowerAt_of_isSemialgebraicEReal` (Proposition 2.5).
- **Abstract descent convergence & rates**: `summable_norm_sub_of_absilKL_descent`, `tendsto_of_absilKL_descent` (Theorem 2.6), `absilKLPower_rate_dichotomy`, `convergesRLinearlyTo_of_absilKLPower_descent`, `isBigO_norm_sub_rpow_of_absilKLPower_descent` (Theorem 2.7), `exists_euclidean_absilKL_linear_witness`.

### Section 3 (`InexactGradient.lean`)

- **Algorithm 1 (`IGD`) & backtracking**: `IsIGDStepAccept`, `igdBacktrackIndex`, `IsIGDSequence`, `igdState`, `exists_isIGDSequence_of_approx`, `exists_isIGDSequence_of_step_invariant` (Algorithm 1), `exists_isIGDStepAccept_of_forall_norm_sub_le`, `eq_zero_of_lt_inv_add_one_mul_norm_gradient`, `le_logb_add_one_of_inv_add_one_mul_norm_gradient_le`, `sqrt_one_sub_inv_sq_mul_lt_inner_of_isIGDStepAccept`, `inner_gradient_pos_of_isIGDStepAccept` (Remark 3.1).
- **Inexact gradient oracles**: `forwardFiniteDiff`, `norm_forwardFiniteDiff_sub_gradient_le`, `centeredFiniteDiff`, `HasLipschitzIteratedFDeriv.norm_centeredFiniteDiff_sub_gradient_le`, `norm_centeredFiniteDiff_sub_gradient_le` (Example 1), `norm_smul_sub_sub_gradient_moreauEnvelope_le_of_toReal`, `norm_smul_sub_sub_gradient_moreauEnvelope_le` (Proposition 3.2).
- **Relative-error & `IGD` convergence**: `inexactGradient_convergence_of_eventually_relError`, `inexactGradient_convergence_dichotomy`, `tendsto_gradient_zero_of_relError_descent`, `isStationaryPoint_of_relError_descent_of_mapClusterPt`, `tendsto_of_relError_descent_of_hasAbsilKLAt`, `convergesRLinearlyTo_of_relError_descent_of_hasAbsilKLPowerAt`, `isBigO_of_relError_descent_of_hasAbsilKLPowerAt` (Theorem 3.3), `inexactGradient_convergence_of_gradRelError` (Remark 3.4), `igd_convergence_dichotomy`, `igd_tendsto_error_and_gradient_zero`, `igd_isStationaryPoint_of_mapClusterPt`, `igd_tendsto_of_hasAbsilKLAt`, `igd_rates_of_hasAbsilKLPowerAt` (Theorem 3.5), `exists_euclidean_igd_forwardFiniteDiff_witness`.

### Section 4.1 (`ProximalPoint.lean`)

- **Moreau envelope & proximal operator**: `moreauEnvelope_convexOn`, `moreauEnvelope_contDiff_one`, `gradient_moreauEnvelope_eq`, `lipschitzWith_gradient_moreauEnvelope`, `norm_gradient_moreauEnvelope_sub_le`, `proximalMap_lipschitzWith_one` (Proposition 4.1), `isStationaryPoint_moreauEnvelope_iff_zero_mem_subdifferential`, `isStationaryPoint_moreauEnvelope_iff_isMinOn`, `isMinOn_of_isStationaryPoint_moreauEnvelope` (Proposition 4.2).
- **Algorithm 2 (`GIPPM`) & convergence**: `IsGIPPMStepAccept`, `isGIPPMStepAccept_iff_isIGDStepAccept_moreauEnvelope`, `gippmBacktrackIndex`, `IsGIPPMSequence`, `gippmState`, `exists_isGIPPMStepAccept_of_not_zero_mem_subdifferential`, `exists_isGIPPMSequence_of_approx`, `exists_isGIPPMSequence_of_step_invariant` (Algorithm 2 & Remark 4.3), `IsGIPPMSequence.toIsIGDSequence`, `IsGIPPMSequence.not_zero_mem_subdifferential`, `gippm_convergence_dichotomy`, `gippm_tendsto_step_and_error_zero`, `gippm_isMinOn_of_mapClusterPt`, `gippm_tendsto_of_hasAbsilKLAt`, `gippm_rates_of_hasAbsilKLPowerAt` (Theorem 4.4), `isSemialgebraicEReal_moreauEnvelope`, `exists_hasAbsilKLPowerAt_moreauEnvelope_of_isSemialgebraicEReal`, `hasAbsilKLAt_moreauEnvelope_of_isSemialgebraicEReal`, `inexactProximal_convergence_of_eventually_relError`, `inexactProximal_convergence_of_relError`, `inexactProximal_convergence_of_gradRelError`, `inexactProximal_convergence_of_summable_relError` (Remark 4.5), `exists_euclidean_gippm_witness`.

### Section 4.2 (`AugmentedLagrangian.lean`)

- **Primal–dual augmented Lagrangian framework**: `PrimalConstrainedMin`, `lagrangianEReal`, `augLagrangianEReal`, `dualLagrangeFn`, `negDualLagrangeFn`, `DualConstrainedMax`, `lowerSemicontinuous_negDualLagrangeFn`, `convex_epigraph_negDualLagrangeFn`, `isProper_negDualLagrangeFn`, `dualConstrainedMax_iff_zero_mem_subdifferential_negDual`, `dualConstrainedMax_iff_proximalMap_negDual_eq_self`, `augLagrangianEReal_eq_iSup_lagrangianEReal` (Proposition 4.6), `iInf_augLagrangianEReal_eq_iSup_dualLagrangeFn`, `coe_div_norm_sub_proximalMap_negDual_sq_add_iInf_le`, `div_norm_sub_proximalMap_negDual_sq_le` (Proposition 4.7).
- **Algorithm 3 (`GIALM`) & primal–dual convergence**: `IsGIALMStepAccept`, `IsGIALMSequence`, `exists_isGIALMStepAccept_of_not_dualConstrainedMax` (Algorithm 3 & Remark 4.7), `IsGIALMSequence.toIsIGDSequence_moreauEnvelope`, `gialm_convergence_dichotomy`, `gialm_dual_isMaxOn_of_mapClusterPt`, `gialm_primal_min_of_bounded_of_mapClusterPt`, `gialm_tendsto_of_hasAbsilKLAt`, `gialm_rates_of_hasAbsilKLPowerAt` (Theorem 4.8), `exists_euclidean_gialm_linear_witness`.

## Scope

- All mathematical definitions, lemmas, propositions, theorems, remarks, and corollaries in Sections 2–4 of `arXiv:2303.08785` are formalized in full generality on arbitrary real Hilbert spaces (with finite dimensionality assumed where compactness or semialgebraicity is used) and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms.
- Section 5 of the paper reports empirical MATLAB numerical experiments (image deblurring and randomly generated Lasso benchmarks) and contains no mathematical theorem statements.
