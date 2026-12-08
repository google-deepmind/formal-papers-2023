# Leveraging the Two-Timescale Regime to Demonstrate Convergence of Neural Networks

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical results in **Pierre Marion and Raphaël Berthier**, *Leveraging the two-timescale regime to demonstrate convergence of neural networks* (`arXiv:2304.09576v2`).

## Source & Attribution

- **Title**: *Leveraging the two timescale regime to demonstrate convergence of neural networks*
- **Author(s)**: Pierre Marion, Raphaël Berthier
- **Copyright**: Copyright © 2023 Pierre Marion, Raphaël Berthier (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.09576 (`arXiv:2304.09576v2`, posted 2023-04-19); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All compiled definitions, intermediate lemmas, propositions, theorems, and the non-uniform initialization counterexample in `arXiv:2304.09576v2` are formalized inside `namespace Papers.arxiv_2304_09576` and proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero axiomatized external theorems, and zero unproven conjecture assumptions:

- **Target function class, admissible activations, and shallow network ODEs** (`TargetAndActivation`, `Defs`): piecewise-constant target class $\mathcal{F}_{n, \Delta v, \Delta f, M}$ (`piecewiseConstantClass`, Definition 1), odd-shifted $C^2$ sigmoidal activations (`IsAdmissibleActivation`) with explicit witness `quinticSigmoid`, shallow network `evalNet`, quadratic $L^2([0, 1])$ loss `loss`, open separated position domain $\mathcal{U}_\eta$ (`validPosSet`), $D$-good initializations `IsGoodInit` (Definition 2), and maximal forward ODE trajectories `slowMaxSol` and `gfMaxSol`.
- **Gradients, Hessian spectrum, fast-minimizer sensitivity, and Heaviside limit** (`GradientBounds`, `HessianSpectrum`, `FastMinSensitivity`, `HeavisideProjection`, `StepGradientControl`): exact $a$- and $u$-gradients, local Lipschitzness of the gradient-flow vector field, correlation bounds (Lemma 1), Hessian decomposition and $\Delta(u)/8$ spectral lower bound (Lemma 2, Proposition 1), differentiability and sensitivity of $a_\eta^*(u)$ (Lemma 3), envelope theorem (Remark 1), global Lipschitz regularity of $G(u) = \nabla_u L_\eta(a_\eta^*(u), u)$ on $\mathcal{U}_\eta$ (Proposition 2), explicit Heaviside approximation $a_0^*(u)$ and decoupled local loss formula (`loss_aStar_zero_eq`), uniform $M$ and $2M$ bounds (Lemmas 5–6), $\|a_\eta^*(u) - a_0^*(u)\|$ bound (Lemma 7), flanking-neuron gradient formulas and perturbation bounds (Lemmas 4 and 6), local $a$-Lipschitz loss bounds (Lemma 8), $\eta$-proximity $L^2$ recovery bound (Lemma 9), and the non-uniform initialization local-minimum counterexample (Appendix D.1).
- **Uniform initialization and convergence theorems** (`UniformInit`, `SlowTrajectoryEngine`, `SlowSystemDynamics`, `FastLayerTracking`, `MainTheorem`): $1 - \delta$ high-probability $D$-goodness for i.i.d. uniform initial positions along with the product measure `uniformPosMeasure` (Lemma 10), finite-time alignment and global $L^2$ convergence in the two-timescale limit (Proposition 3, Theorem 2), exponential fast-layer tracking along the two-timescale gradient flow (Proposition 4), main convergence theorem at $T = 6 / (\varepsilon (\Delta f)^2)$ with explicit universal constants $C_1 = 2^{-21}$, $C_2 = 2^{-36}$ (Theorem 1: `thm_main`, `thm_main_explicit`, `thm_main_ennreal_explicit`, `thm_main_of_isGoodInit`), and joint non-vacuity witness `thm_main_nonvacuity`.

Numerical SGD experiments and empirical plots in Section 6 and Appendix C of `arXiv:2304.09576v2` lie outside formal theorem scope. Every numbered theorem, proposition, lemma, and definition holds verbatim; see [Formalization Notes](#formalization-notes) below for details on minor intermediate constant adjustments in the informal proofs.

## Source-to-Module Mapping

| Source item (`arXiv:2304.09576v2`) | Lean module | Key declarations |
|:--- |:--- |:--- |
| Umbrella export | `Papers/arxiv_2304_09576/` | Re-exports all 12 modules below |
| §2 Definition 1 (piecewise-constant target class $\mathcal{F}_{n, \Delta v, \Delta f, M}$), $\sigma_\eta$, $\sigma_0$ | `Papers/arxiv_2304_09576/TargetAndActivation.lean` | `IsPiecewiseConstantSpec`, `piecewiseConstantClass`, `IsAdmissibleActivation`, `quinticSigmoid`, `sigma0`, `sigmaEta` |
| §2, §5.1 Definition 2 ($D$-good initialization), Appendix A setup | `Papers/arxiv_2304_09576/Defs.lean` | `WeightVec`, `PosVec`, `neuronGap`, `validPosSet`, `evalNet`, `loss`, `hessianMat`, `corrVec`, `aStar`, `IsGoodInit`, `slowMaxSol`, `gfMaxSol` |
| Appendix A Lemmas 1 and 8 | `Papers/arxiv_2304_09576/GradientBounds.lean` | `gradient_loss_a`, `gradient_loss_u`, `locallyLipschitzOn_gfVectorField`, `norm_corrVec_sub_zero_le`, `norm_corrVec_le`, `norm_gradient_u_loss_le`, `norm_gradient_a_loss_le`, `abs_loss_sub_le` |
| §5.1 Proposition 1, Appendix A Lemma 2 | `Papers/arxiv_2304_09576/HessianSpectrum.lean` | `hessianMat_eq_zero_add`, `posDef_hessianMat`, `eigenvalues_hessianMat_gt`, `opNorm_hessianMat_inv_le`, `loss_eq_loss_aStar_add`, `loss_aStar_le`, `loss_aStar_lt` |
| Appendix A Lemma 10 & canonical probability space | `Papers/arxiv_2304_09576/UniformInit.lean` | `prob_isGoodInit_ge`, `prob_real_isGoodInit_ge`, `uniformPosMeasure`, `isProbabilityMeasure_uniformPosMeasure`, `iIndepFun_uniformPosMeasure`, `isUniform_uniformPosMeasure`, `exists_isGoodInit` |
| §4.1 Remark 1 (envelope theorem) | `Papers/arxiv_2304_09576/FastMinSensitivity.lean` | `hasGradientAt_loss_comp_aStar`, `gradient_loss_comp_aStar` |
| §5.1 Proposition 2, Appendix A Lemma 3 | `Papers/arxiv_2304_09576/FastMinSensitivity.lean` | `hasFDerivAt_aStar_of_pos`, `differentiableOn_aStar_of_pos`, `norm_fderiv_aStar_le`, `lipschitzOnWith_slowGradMap`, `locallyLipschitzOn_slowGradMap`, `locallyLipschitzOn_slowVectorField` |
| §4.2 Eq. (6) (Heaviside two-timescale loss), Appendix A Lemmas 5, 7, 9, Appendix D.1 (non-uniform initialization counterexample) | `Papers/arxiv_2304_09576/HeavisideProjection.lean` | `aStar_zero_eq_zero_of_not_flank`, `aStar_zero_leftFlank`, `aStar_zero_rightFlank`, `loss_aStar_zero_eq`, `abs_evalNet_aStar_zero_le`, `norm_aStar_sub_zero_le`, `integral_sq_evalNet_aStar_sub_fStar_le`, `counterexampleTarget`, `nonUniformInit_stuck_local_min` |
| Appendix A Lemmas 4 and 6 | `Papers/arxiv_2304_09576/StepGradientControl.lean` | `gradient_u_aStar_zero_eq_zero_of_not_flank`, `gradient_u_aStar_zero_leftFlank`, `gradient_u_aStar_zero_rightFlank`, `abs_gradient_u_sub_aStar_zero_le`, `abs_slowGradMap_sub_aStar_zero_le` |
| Appendix B.3 & B.6 perturbed slow-system trajectory control | `Papers/arxiv_2304_09576/SlowTrajectoryEngine.lean` | `InitGood`, `BarrierWeak`, `WeakGoodOn`, `block_leftCloser_control`, `block_rightCloser_control`, `nonactive_pair_gap_gt`, `boundary_coords_trap` |
| §5.1 Proposition 3, Theorem 2 | `Papers/arxiv_2304_09576/SlowSystemDynamics.lean` | `slow_perturbed_trajectory_control`, `slowMaxSol_trap_control`, `prop_final_control_slow_system`, `thm_final_fs_cv`, `thm_final_fs_cv_ennreal` |
| §5.2 Proposition 4 | `Papers/arxiv_2304_09576/FastLayerTracking.lean` | `fastLayerTracking_bounds_of_isLocalForwardODESol`, `norm_sub_aStar_le_of_isLocalForwardODESol`, `norm_sub_aStar_le_gfMaxSol`, `norm_sub_aStar_le_gfMaxSol_rpow` |
| §2 Theorem 1, Appendix B.6 | `Papers/arxiv_2304_09576/MainTheorem.lean` | `thm_main_of_isGoodInit`, `thm_main_ennreal_explicit`, `thm_main_explicit`, `thm_main`, `thm_main_nonvacuity` |

## Formalization Notes

Every numbered theorem, proposition, lemma, and definition in `arXiv:2304.09576v2` holds verbatim as formalized. A few minor intermediate constant slips in the informal proofs in `main.tex` are resolved directly in the Lean proofs without altering any theorem statement:

- **Proposition 3 (`SlowSystemDynamics.lean`, `SlowTrajectoryEngine.lean`)**: In the informal proof of Proposition 3 in Appendix B, the leading factor of $1/2$ from Lemma 4 is omitted in a few intermediate drift estimates. The Lean proof (`slowMaxSol_trap_control` and `prop_final_control_slow_system`) tracks the exact factor of $1/2$ throughout and proves the stated result verbatim with $D = 2^{13/2} \sqrt{m+1} M \sqrt{\eta} / \Delta f$ and $\mathcal{T} = 6 / (\Delta f)^2$.
- **Proposition 4 (`FastLayerTracking.lean`)**: In the informal proof of Proposition 4, the initial Lyapunov bound at $t = 0$ is written with $2M\sqrt{m+1}$ instead of $3M\sqrt{m+1}$ (as appears in the proposition statement). The formal proof (`fastLayerTracking_bounds_of_isLocalForwardODESol`, `norm_sub_aStar_le_of_isLocalForwardODESol`) uses the exact $3M\sqrt{m+1}$ initial bound via `norm_aStar_le_three_mul` and strictly generalizes the statement by dropping the unused hypothesis that each target piece contains at least two neurons.
- **Theorem 1 (`MainTheorem.lean`)**: In the informal proof of Theorem 1, an intermediate arithmetic constant is written as $6144$ rather than $768$. The Lean proof (`thm_main_explicit`, `thm_main`) establishes the exact statement with explicit universal constants $C_1 = 2^{-21}$ and $C_2 = 2^{-36}$ (and similarly $C = 2^{-19}$ in Theorem 2, `thm_final_fs_cv`), while slightly generalizing the parameter domain by not requiring $M \ge 1$, $\Delta v < 1$, or $\delta \le 1$.
- **Mild generalizations**: Proposition 1 (`HessianSpectrum.lean`) is proved on all of `validPosSet η` without assuming neuron positions are pre-sorted, and Lemmas 5 and 6 (`HeavisideProjection.lean`, `StepGradientControl.lean`) hold without requiring at least two neurons per target piece.
