# Automating Steady and Unsteady Adjoints: Efficiently Utilizing Implicit and Algorithmic Differentiation

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Andrew Ning and Taylor McDonnell, *Automating Steady and Unsteady Adjoints: Efficiently Utilizing Implicit and Algorithmic Differentiation* (`arXiv:2306.15243`, v1; compiled source `implicitad.tex`).

## Formalization Notes

### 1. Conduction Scaling Factor in Eq. (48)

- **Source location**: `implicitad.tex`, Section 3.2, Eq. (48) (lines 513–518 of `arXiv:2306.15243` v1).
- **Note**: Substituting uniform grid spacing $\Delta x_{i,j} = \Delta y_{i,j} = \delta$ into the second-order finite-difference discretization of $\alpha \nabla^2 T$ in Eq. (47) (`implicitad.tex`, lines 503–509),
  $$\alpha \left(\frac{T_{i+1,j} - 2T_{i,j} + T_{i-1,j}}{\Delta x_{i,j}^2} + \frac{T_{i,j+1} - 2T_{i,j} + T_{i,j-1}}{\Delta y_{i,j}^2}\right),$$
  yields the prefactor $\alpha / \delta^2$, whereas Eq. (48) prints $\alpha / \delta$ (omitting the square on $\delta$). Whenever $\alpha > 0$, $\delta > 0$, $\delta \neq 1$, and the discrete 5-point Laplacian at an interior node is nonzero, the two expressions differ.
- **Formalization & Counterexample**: In [`HeatPlateModel.lean`](Papers/arxiv_2306_15243/HeatPlateModel.lean), `heatPlateRhs n condCoeff beta gamma Ta` is parameterized by a general conduction coefficient `condCoeff : ℝ` (so all Jacobian symmetry, negative-definiteness, and implicit/explicit unsteady adjoint theorems apply both to `condCoeff = α / δ^2` and to `condCoeff = α / δ`). The theorem `Papers.arxiv_2306_15243.heatPlateRhs_eq516_ne_eq506` proves that `heatPlateRhs n (alpha / delta ^ 2) beta gamma Ta u y p ≠ heatPlateRhs n (alpha / delta) beta gamma Ta u y p` whenever `0 < alpha`, `0 < delta`, `delta ≠ 1`, and `plateLaplacian n u y p ≠ 0`.

## Source & Attribution

- **Title**: *Automating Steady and Unsteady Adjoints: Efficiently Utilizing Implicit and Algorithmic Differentiation*
- **Author(s)**: Andrew Ning, Taylor McDonnell
- **Copyright**: Copyright © 2023 Andrew Ning, Taylor McDonnell (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.15243 (`arXiv:2306.15243v1`, v1); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, implicit differentiation identities, forward and reverse discrete unsteady adjoint recurrences, explicit stepwise reverse-mode adjoint theorems, external-code chain rules, finite-difference truncation error estimates, and PDE/ODE benchmark discretizations in Sections 2.1–2.3 and 3.1–3.3 are formalized and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Hardware runtime timings reported in Figures 1–3 and Tables 1–3 are empirical benchmarks and are not formalized.

## Section-to-Module Overview

All declarations live inside `namespace Papers.arxiv_2306_15243` under [`Papers/arxiv_2306_15243/`](Papers/arxiv_2306_15243/).

| Source Section | Lean 4 Module | Key Formalized Results |
|:--- |:--- |:--- |
| Section 2.1: Nonlinear Functions (`implicitad.tex`, lines 60–179) | [`NonlinearAdjoint.lean`](Papers/arxiv_2306_15243/NonlinearAdjoint.lean) | Implicit Jacobian `dy/dx = -(∂r/∂y)⁻¹ (∂r/∂x)` (`coordJacobian_eq_neg_inv_stateJac_mul_inputJac`), smooth local implicit branches (`exists_implicitStateBranch`), forward-mode JVP linear system and single-pass directional RHS (`jvpRhs_eq_neg_fderiv`, `jvp_implicit_eq_forwardAdjointTangent`), reverse-mode adjoint system and single-pass VJP gradient identity (`vjpInputGrad_eq_coordGrad_neg_dotProduct`, `coordGrad_objective_of_isReverseAdjoint`), and fixed-point reformulations (`isForwardAdjointTangent_fixedPoint_iff`, `isReverseAdjoint_fixedPoint_iff`). |
| Sections 2.2.1–2.2.2: Differential Equations — Forward & Reverse Mode (`implicitad.tex`, lines 181–313) | [`UnsteadyAdjoint.lean`](Papers/arxiv_2306_15243/UnsteadyAdjoint.lean) | Trajectory flattening (`packTraj`, `trajResidual`), time-augmented state space (`augTimeStepRes`), causal and bounded-Markov block triangularity (`det_stateJac_trajResidual_eq_prod`, `isUnit_stateJac_trajResidual_iff`), forward substitution and 2-step Markov recurrence (`forwardSubst_eq_markovTwo`, `fderiv_implicit_eq_forwardSubst`), backward reverse substitution (`reverseSubst_eq_markovTwo`, `packTraj_reverseSubst_eq_reverseAdjoint`), stepwise input VJP accumulation (`reverseGradAccum_eq_vjpInputGrad`), and simultaneous step-`i` scalarized VJP splitting (`stepVjp_simultaneous_grad`). |
| Section 2.2.3: Explicit Methods (`implicitad.tex`, lines 314–376) | [`ExplicitUnsteadyAdjoint.lean`](Papers/arxiv_2306_15243/ExplicitUnsteadyAdjoint.lean) | Explicit residual reformulation (`explicitStepRes`), partial Jacobian identities `∂r_i/∂x = ∂f_i/∂x`, `∂r_i/∂y_i = -I`, and `∂r_i/∂y_j = ∂f_i/∂y_j` (`stepStateJac_explicitStepRes_diag`, `stepStateJac_explicitStepRes_of_lt`), unique forward trajectory rollout (`explicitRollout`, `eq_explicitRollout_of_trajResidual_eq_zero`), solve-free backward adjoint recurrence (`explicitReverseSubst_last`, `neg_explicitReverseSubst_eq_markovTwo`), exact equivalence with unrolled rollout differentiation (`coordGrad_explicitRollout_objective_eq_explicitReverseGradAccum`), and simultaneous 3-way step-`i` VJP splitting (`explicitStepVjp_simultaneous_three_way`). |
| Section 2.3: External Code (`implicitad.tex`, lines 378–412) | [`ExternalCode.lean`](Papers/arxiv_2306_15243/ExternalCode.lean) | External forward JVP and reverse VJP chain rules (`coordJacobian_external_comp`, `transpose_coordJacobian_external_comp`), adjoint duality (`dotProduct_jvpExternal_eq_vjpExternal_dotProduct`), scalarized VJP gradient (`vjpExternal_eq_coordGrad_dotProduct`), and forward/central finite-difference convergence and error bounds (`tendsto_forwardDiffJVP_eq_jvpExternal`, `norm_forwardDiffJVP_sub_fderiv_le`, `norm_centralDiffJVP_sub_fderiv_le`). |
| Section 3.1: Adjoint for a Nonlinear Solver (`implicitad.tex`, lines 419–491) | [`Rosenbrock.lean`](Papers/arxiv_2306_15243/Rosenbrock.lean) | $n$-dimensional Rosenbrock objective and 3-case root-finding residual (`rosenbrockResidual`, `coordGrad_rosenbrockObjective_eq`), symmetry and positive definiteness of the equilibrium state Jacobian for all `2 ≤ n` (`posDef_stateJac_rosenbrockResidual_ones`), benchmark instantiation at `x_i = 100` (`exists_implicitStateBranch_rosenbrock`, `existsUnique_isReverseAdjoint_rosenbrock_paper`), and explicit `n = 2` off-equilibrium forward/reverse AD witness (`exists_nonzero_forward_reverse_rosenbrock_two_offEq`). |
| Sections 3.2–3.3: 2D Heat-Plate Spatial Semi-Discretization (`implicitad.tex`, lines 497–523) | [`HeatPlateModel.lean`](Papers/arxiv_2306_15243/HeatPlateModel.lean) | Full `n × n` grid reconstruction with bottom Dirichlet control and top/left/right insulated Neumann boundaries (`plateFullGrid`), 5-point discrete Laplacian symmetry and negative semidefiniteness (`dotProduct_plateLaplacian_zero_symm`, `dotProduct_plateLaplacian_zero_nonpos`), semi-discrete convective-radiative ODE RHS (`heatPlateRhs`), strict negative definiteness of `∂F/∂y` at non-negative temperatures (`posDef_neg_stateJac_heatPlateRhs`), and benchmark constants (`paperPlateAlpha`, `paperPlateBeta`, `paperPlateGamma`, `paperPlateTa`, `paperBottomProfile`). |
| Sections 3.2–3.3: Implicit Euler & Explicit Tsitouras 5/4 Unsteady Adjoints (`implicitad.tex`, lines 520–585) | [`HeatPlateUnsteady.lean`](Papers/arxiv_2306_15243/HeatPlateUnsteady.lean) | 1-step Markov implicit Euler step residuals (`implicitEulerPlateStepRes`), symmetric positive definiteness and invertibility of the stacked trajectory Jacobian for all `3 ≤ n` and `0 < dt` (`isUnit_stateJac_trajResidual_implicitEulerPlate`), backward Euler adjoint recurrence (`reverseSubst_implicitEulerPlate_lt`), general `s`-stage explicit Runge-Kutta and 7-stage FSAL Tsitouras 5/4 tableau (`explicitRKStep`, `tsit5A`, `tsit5B`), and exact stepwise reverse-mode gradient equality for the terminal upper-left temperature objective (`coordGrad_upperLeftTemp_explicitRK_eq_explicitReverseGradAccum`). |

## Source Notes

See `## Formalization Notes` for a minor typographical discrepancy in Eq. (48) of `arXiv:2306.15243` (v1).
