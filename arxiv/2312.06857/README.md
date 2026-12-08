# Knowledge-Informed Neuro-Integrators for Aggregation Kinetics (`arXiv:2312.06857v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

- **Title**: *Knowledge-Informed Neuro-Integrators for Aggregation Kinetics*
- **Authors**: Dmitrii Lukashevich, Ivan Tyukin, Nikolay Brilliantov
- **Source**: `arXiv:2312.06857v1` ([https://arxiv.org/abs/2312.06857](https://arxiv.org/abs/2312.06857)), `main.tex`

All definitions, intermediate lemmas, propositions, theorems, remarks, corollaries, and counterexamples live strictly inside `namespace Papers.arxiv_2312_06857` and compile with zero `sorry` under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Scope & Mathematical Findings

- **Axiom footprint**: Every theorem and counterexample in `Papers.arxiv_2312_06857` depends solely on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), reusing canonical `Mathlib` ODE/Gronwall, Hausdorff-distance, interval-integral, and Euclidean-space infrastructure together with `PaperLib.NumericalAnalysis.NeuralNetwork.{Operations,SigmoidUniversal}`.
- **Theorem 2 & Remark 1 product-norm repair**: Under the Euclidean product norm `ParamInitEuclid` (`‖(x₀, θ)‖ = √(‖x₀‖² + ‖θ‖²)` stated in the Appendix notation), the proof step `L_x ‖x̂₀ - x₀*‖ + L_θ ‖θ̂ - θ*‖ ≤ max{L_x, L_θ} ‖Θ̂ - Θ*‖` in Theorem 2 and Remark 1 can fail by up to `√2`; see [Formalization Notes](#formalization-notes). We prove the sharp Euclidean bound with coefficient `√(L_x² + L_θ²)` (`extrapolation_error_bound_euclid`, `extrapolation_error_bound_exact_euclid`), confirm that literal `max{L_x, L_θ}` holds under the additive product norm `ParamInitL1` (`extrapolation_error_bound_l1`, `extrapolation_error_bound_exact_l1`), and commit a concrete 1D Euclidean counterexample (`exists_euclid_counterexample_literal_extrapolation_bound`).
- **Corollary 1**: Because Corollary 1 initializes `x_j(0) = σ(b¹_j)` directly in terms of the network bias vector `θ`, the Corollary 1 extrapolation bound holds unconditionally as written for all `1 ≤ N₁` (`neural_net_extrapolation_error_bound`). Under an uncoupled Euclidean product parametrization `ParamInitEuclid` with `(L_x, L_θ) = (a₂ √N₁, (1/4) √N₁)`, the same bound also holds for all `2 ≤ N₁` (`neural_net_extrapolation_error_bound_uncoupled`), while `neural_net_extrapolation_error_bound_uncoupled_sharp` records the sharp `√(a₂² + (1/4)²)` bound for every `N₁ : ℕ`.
- **Empirical experiments vs. proved mathematics**: All mathematical models, exact closed-form benchmark kernels and trajectories (`unitDiscreteKernel`, `productDiscreteKernel`, `sumSqrtDiscreteKernel`, `smoluchowskiUnitExactSol`, `dimerUnitTruncSol`, `N = 1` monomer-source solutions), ReLU/sigmoid network architectures, parameter transformations, alternating-derivative properties, loss functionals, and theoretical bounds in `arXiv:2312.06857v1` are formalized. Empirical gradient-descent training runs, quadrature timing comparisons, and experimental plots in Section III and Appendix C are empirical illustrations rather than mathematical theorems and lie outside the formalization scope.

## Module Map

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2312_06857/`](Papers/arxiv_2312_06857/) | Root export barrel re-exporting all nine formalization modules. |
| [`SmoluchowskiKinetics.lean`](Papers/arxiv_2312_06857/SmoluchowskiKinetics.lean) | Symmetric/homogeneous kernels, infinite discrete Smoluchowski equations, mass conservation, and `M(t) = t + 1` with monomer source. |
| [`TruncatedSmoluchowski.lean`](Papers/arxiv_2312_06857/TruncatedSmoluchowski.lean) | Smoluchowski's exact unit-kernel solution, truncated `N`-cluster systems, exact mass-flux defect, mass dissipation bounds, and `N = 1` solutions. |
| [`KnowledgeInformedNet.lean`](Papers/arxiv_2312_06857/KnowledgeInformedNet.lean) | Endogenous logarithmic cutoff transform & inverse, 1- and 2-neuron ReLU parametrizing networks (`ANN`) + expressivity separation, bijective parameter transforms, `HasAlternatingThreeDerivsOn`, and integral losses. |
| [`LogisticODENet.lean`](Papers/arxiv_2312_06857/LogisticODENet.lean) | Appendix A logistic ODE equivalence, uniqueness, `ANN.singleHiddenLayer1D` coincidence, Theorem 1 density/approximation, and Appendix B `tanh` Riccati ODE extension. |
| [`LogisticODELipschitz.lean`](Papers/arxiv_2312_06857/LogisticODELipschitz.lean) | Euclidean parameter boxes (`nnParamBox`, `nnInitBox`), logistic ODE dynamics on `[0, 1]^{N₁}`, Lipschitz constants, and closed-form readout sensitivity. |
| [`ParamGenerationODE.lean`](Papers/arxiv_2312_06857/ParamGenerationODE.lean) | `supNormIcc`, `L^p` state-parameter product spaces (`ParamInitLp`, `ParamInitEuclid`, `ParamInitL1`), Assumption 1, trajectory uniqueness, and Gronwall perturbation bounds. |
| [`ExtrapolationAssumptions.lean`](Papers/arxiv_2312_06857/ExtrapolationAssumptions.lean) | Indistinguishability sets, generalized inverses (`pseudoInv`, `upperPseudoInv`), Assumption 2, Assumption 3, parametrization classes, and looseness constants. |
| [`ExtrapolationBounds.lean`](Papers/arxiv_2312_06857/ExtrapolationBounds.lean) | Short-horizon parameter-distance bounds, Theorem 2, Remark 1, monotonicity properties, and the Euclidean `max{L_x, L_θ}` counterexample. |
| [`NeuralNetErrorBounds.lean`](Papers/arxiv_2312_06857/NeuralNetErrorBounds.lean) | Corollary 1 in coupled and uncoupled forms, `HasAlternatingThreeDerivsOn` and `derivPenaltyLoss = 0` for sigmoid networks, `N = 2` dimer benchmark, and end-to-end cascade theorem. |

## Paper-to-Lean Correspondence

| Paper Reference (`main.tex`) | Mathematical Content | Key Lean Declarations (`Papers.arxiv_2312_06857.*`) |
|:--- |:--- |:--- |
| Sec. II.A, Eq. (1) | Infinite discrete Smoluchowski equations | `discreteGainOp`, `discreteLossOp`, `discreteSmoluchowskiOp`, `IsDiscreteSmoluchowskiSolOn` |
| Sec. II.A, Eq. (2) | First-moment cancellation and mass conservation | `discreteTotalMass`, `tsum_mass_discreteSmoluchowskiOp_eq_zero`, `discreteTotalMass_eq_of_isDiscreteSmoluchowskiSolOn` |
| Sec. II.A, Eq. (3) | Symmetric and homogeneous coagulation kernels | `IsDiscreteSymmetricKernel`, `homogeneousDiscreteKernel`, `homogeneousDiscreteKernel_scale` |
| Sec. II.A | Closed-form infinite unit-kernel solution | `smoluchowskiUnitExactSol`, `isDiscreteSmoluchowskiSolOn_unit_exact`, `discreteTotalMass_smoluchowskiUnitExactSol` |
| Sec. II.B, Eq. (4) | Truncated `N`-cluster system, mass-flux defect, dissipation | `truncLossOp`, `truncSmoluchowskiOp`, `IsTruncSmoluchowskiSolOn`, `sum_mass_truncSmoluchowskiOp`, `truncTotalMass_le_of_isTruncSmoluchowskiSolOn` |
| Sec. II.B, Eq. (5) | Monomer-source system, `M(t) = t + 1`, `N = 1` exact solutions | `monodisperseInit`, `monomerSource`, `IsDiscreteSourceSmoluchowskiSolOn`, `discreteTotalMass_eq_add_one_of_isDiscreteSourceSmoluchowskiSolOn`, `isTruncSourceSmoluchowskiSolOn_unit_monodisperseInit`, `isTruncSourceSmoluchowskiSolOn_unit_tanh`, `isTruncSmoluchowskiSolOn_unit_inv` |
| Sec. II.C, Eqs. (6)–(8) | Scaling approximations and parameter-generation ODEs | `IsScalingParamApproxOn`, `paramODEReadout` |
| Sec. II.D, Eqs. (11), (13), Sec. III.C | Log cutoff scaling, 1- and 2-neuron ReLU `NN_p`, expressivity gap | `logCutoffTransform`, `expCutoffInverse`, `expCutoffInverse_logCutoffTransform`, `reluParamNet1`, `reluParamNet2`, `exists_reluParamNet2_not_eq_reluParamNet1` |
| Sec. II.E, Eqs. (14)–(15) | Bijective parameter maps and alternating derivatives | `transformW`, `restoreW`, `transformWEquiv`, `transformB`, `restoreB`, `transformBOrderIso`, `HasAlternatingThreeDerivsOn`, `hasAlternatingThreeDerivsOn_mul_rpow`, `hasAlternatingThreeDerivsOn_mul_log_one_add` |
| Sec. II.F, Eqs. (16)–(17) | Derivative-penalty and data-fit integral losses | `derivPenaltyLoss`, `derivPenaltyLoss_eq_zero_iff`, `derivPenaltyLoss_eq_zero_of_hasAlternatingThreeDerivsOn`, `dataFitLoss`, `dataFitLoss_eq_zero_iff` |
| Sec. III.A–B, App. C | Benchmark kernels (`K = 1`, `i j`, `√i + √j`) and `N = 2` dimer solution | `unitDiscreteKernel`, `productDiscreteKernel`, `sumSqrtDiscreteKernel`, `dimerUnitTruncSol`, `isTruncSmoluchowskiSolOn_unit_dimer` |
| App. A, Eqs. (19)–(22) | Logistic ODE equivalence and uniqueness | `logisticBias`, `logisticBiasEquiv`, `IsScalarLogisticSol`, `IsLogisticODESystemSol`, `existsUnique_isLogisticODESystemSol`, `logisticODEReadout_eq_realize` |
| App. A, Theorem 1 | Density and uniform approximation by logistic ODE nets | `dense_logisticODEReadout_Icc`, `exists_logisticODEReadout_approx_Icc`, `exists_isLogisticODESystemSol_approx_Icc` |
| App. B, `tanh` Remark | Hyperbolic-tangent Riccati ODE equivalence and approximation | `tanhBias`, `tanhBiasEquiv`, `IsScalarTanhODESol`, `IsTanhODESystemSol`, `tanhODEReadout_eq_realize`, `exists_isTanhODESystemSol_approx_Icc` |
| App. B, Assumption 1 | Lipschitz parameter ODE and Gronwall estimates | `supNormIcc`, `ParamInitLp`, `ParamInitEuclid`, `ParamInitL1`, `IsLipschitzParamODE`, `IsLipschitzParamODE.traj_unique_on_Icc`, `IsLipschitzParamODE.norm_traj_sub_le` |
| App. B, Assumption 2 & parameter-distance bound | Indistinguishability sets, generalized inverses, parameter inference | `indistinguishableSet`, `isCompact_indistinguishableSet`, `pseudoInv`, `upperPseudoInv`, `IsParamInferableAt`, `IsParamInferableOn`, `infDist_indistinguishableSet_le_pseudoInv` |
| App. B, Assumption 3 & parametrization classes | Uniform scaling Lipschitzness, parametrization classes, looseness | `IsUniformClusterLipschitz`, `exactParamClass`, `derivBoundedParamClass`, `maxClusterSupErr`, `bestParamSet`, `IsExtrapolationDelta`, `IsIndistinguishableGamma`, `IsApproxLooseness`, `IsOptimalClusterError` |
| App. B, Theorem 2 & Remark 1 | Extrapolation error bounds (sharp Euclidean, additive `L^1`, counterexample) | `extrapolation_error_bound_lp`, `extrapolation_error_bound_euclid`, `extrapolation_error_bound_l1`, `extrapolation_error_bound_exact_euclid`, `extrapolation_error_bound_exact_identifiable_euclid`, `exists_euclid_counterexample_literal_extrapolation_bound` |
| App. B, Corollary 1 | Sigmoid neural-network extrapolation bounds and end-to-end cascade | `isLipschitzParamODE_logisticEuclid`, `neural_net_extrapolation_error_bound`, `neural_net_extrapolation_error_bound_uncoupled_sharp`, `neural_net_extrapolation_error_bound_uncoupled`, `hasAlternatingThreeDerivsOn_logisticODEReadout`, `cascadeScaling`, `exists_smoluchowski_neuro_integrator_cascade` |

## Formalization Notes

The notes below record a mathematical discrepancy identified while formalizing Dmitrii Lukashevich, Ivan Tyukin, and Nikolay Brilliantov, *Knowledge-Informed Neuro-Integrators for Aggregation Kinetics* (`arXiv:2312.06857v1`), in `main.tex`.

### 1. Euclidean vs. Additive Product-Norm Coefficient in Theorem 2 and Remark 1

- **Compiled locations (`arXiv:2312.06857v1`, `main.tex`)**:
  - Appendix B, Theorem 2 (`main.tex:702` and `main.tex:797`).
  - Appendix B, Remark 1 (`main.tex:873`).
- **Statement in the paper**: In the proof of Theorem 2 (`main.tex:797`), the Gronwall sensitivity estimate bounds the weighted sum of initial-state and parameter perturbations by
  $$L_x \|\hat{x}_0 - x_0^*\| + L_\theta \|\hat{\theta} - \theta^*\| \le \max\{L_x, L_\theta\} \|\hat{\Theta} - \Theta^*\|,$$
  carrying the factor $\max\{L_x, L_\theta\} / L_x$ into the extrapolation error bound of Theorem 2 (`main.tex:702`) and the exact-class simplification of Remark 1 (`main.tex:873`).
- **Mathematical issue**: The Appendix notation defines the combined vector norm $\|\Theta\|$ on $\mathbb{R}^{n} \times \mathbb{R}^{d}$ to be the Euclidean norm $\sqrt{\|x_0\|^2 + \|\theta\|^2}$ (`main.tex:520`). Under the Euclidean product norm (`ParamInitEuclid`), the tight upper bound on $L_x \|u\| + L_\theta \|v\|$ in terms of $\sqrt{\|u\|^2 + \|v\|^2}$ is given by the Cauchy–Schwarz inequality as $\sqrt{L_x^2 + L_\theta^2}$, not $\max\{L_x, L_\theta\}$: when $L_x, L_\theta > 0$ and both components vary concurrently, $L_x \|u\| + L_\theta \|v\|$ can exceed $\max\{L_x, L_\theta\} \sqrt{\|u\|^2 + \|v\|^2}$ by a factor up to $\sqrt{2}$.
- **Formal counterexample**: Under all standing assumptions of Appendix B (`IsLipschitzParamODE`, `IsParamInferableOn`, `IsUniformClusterLipschitz`, `IsExtrapolationDelta`, `IsIndistinguishableGamma`, `IsApproxLooseness`, `IsOptimalClusterError`) equipped with the Euclidean product norm `ParamInitEuclid` and coupled to the exact `N = 1` monomer-source unit-kernel Smoluchowski solution (`isTruncSourceSmoluchowskiSolOn_unit_monodisperseInit`), [`Papers.arxiv_2312_06857.exists_euclid_counterexample_literal_extrapolation_bound`](Papers/arxiv_2312_06857/ExtrapolationBounds.lean) constructs an explicit 1D linear ODE system (`x' = x + θ`, `L_x = L_θ = L_h = L_{hθ} = 1`, `τ = 1/10`, `T = 4`, `β(r) = r`, `Δ_τ = γ_τ = δ_T = ε_opt = 0`) whose `[0, 4]` worst-case error strictly exceeds the literal `max{L_x, L_θ}` formula.
- **Repairs formalized in [`ExtrapolationBounds.lean`](Papers/arxiv_2312_06857/ExtrapolationBounds.lean) and [`NeuralNetErrorBounds.lean`](Papers/arxiv_2312_06857/NeuralNetErrorBounds.lean)**:
  1. **Euclidean product norm (`ParamInitEuclid`, `p = 2`)**: Replacing `max{L_x, L_θ}` with `√(L_x² + L_θ²)` yields the valid bounds `Papers.arxiv_2312_06857.extrapolation_error_bound_euclid`, `Papers.arxiv_2312_06857.maxClusterSupErr_extrapolation_bound_euclid`, `Papers.arxiv_2312_06857.extrapolation_error_bound_euclid_monotone`, `Papers.arxiv_2312_06857.extrapolation_error_bound_exact_euclid`, and `Papers.arxiv_2312_06857.extrapolation_error_bound_exact_identifiable_euclid` (all proved from the unified $L^p$ theorem `Papers.arxiv_2312_06857.extrapolation_error_bound_lp`).
  2. **Additive product norm (`ParamInitL1`, `p = 1`)**: Equipping the state-parameter product with the additive norm `‖(x₀, θ)‖ = ‖x₀‖ + ‖θ‖` (`ParamInitL1`) preserves the literal `max{L_x, L_θ}` formula as written in `Papers.arxiv_2312_06857.extrapolation_error_bound_l1` and `Papers.arxiv_2312_06857.extrapolation_error_bound_exact_l1`.
  3. **Corollary 1**: Because Corollary 1 couples the initial condition directly to the network bias via `x_j(0) = σ(b¹_j)` (`main.tex:899`), the Corollary 1 extrapolation bound holds as stated for every width `1 ≤ N₁` (`Papers.arxiv_2312_06857.neural_net_extrapolation_error_bound`). In an uncoupled `ParamInitEuclid` formulation with `(L_x, L_θ) = (a₂ √N₁, (1/4) √N₁)`, the Corollary 1 bound holds for all `2 ≤ N₁` (`Papers.arxiv_2312_06857.neural_net_extrapolation_error_bound_uncoupled`), while `Papers.arxiv_2312_06857.neural_net_extrapolation_error_bound_uncoupled_sharp` gives the tight `√(a₂² + (1/4)²)` bound for every `N₁ : ℕ`.

## Source & Attribution

- **Title**: *Knowledge-Informed Neuro-Integrators for Aggregation Kinetics*
- **Author(s) / Creator(s)**: Dmitrii Lukashevich, Ivan Tyukin, Nikolay Brilliantov
- **Copyright Notice**: Copyright © 2023 Dmitrii Lukashevich, Ivan Tyukin, Nikolay Brilliantov (retained under CC BY 4.0).
- **Source**: [https://arxiv.org/abs/2312.06857](https://arxiv.org/abs/2312.06857) (`arXiv:2312.06857v1`), arXiv math.NA (2023), submitted 2023-12-11.
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) ([https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/), legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: AI-generated Lean 4 formalization and documentation adapted from the source preprint. Mathematical statements and proofs were translated and formalized in Lean 4, including the Euclidean product-norm sharpening in Theorem 2 and Remark 1 documented in `## Formalization Notes`. No endorsement by or affiliation with the original authors or copyright holders is implied.
