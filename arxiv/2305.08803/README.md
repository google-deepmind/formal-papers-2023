# Multilinear HJB-POD Optimal Control of PDEs (`arXiv:2305.08803v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Gerhard Kirsten and Luca Saluzzi, *A multilinear HJB-POD method for the optimal control of PDEs* (`arXiv:2305.08803v1`, compiled source `KS_JSC.tex`), inside `namespace Papers.arxiv_2305_08803` under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *A multilinear HJB-POD method for the optimal control of PDEs*
- **Author(s)**: Gerhard Kirsten, Luca Saluzzi
- **Copyright**: Copyright © 2023 Gerhard Kirsten, Luca Saluzzi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.08803 (`arXiv:2305.08803v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification Summary

- **Mathematical scope**: Covers Sections 2–6 and Appendix A of `KS_JSC.tex`, including continuous-time Bolza optimal control, Dynamic Programming Principle (DPP), classical Hamilton–Jacobi–Bellman (HJB) verification, Tree Structure Algorithm (TSA) dynamic programming, Kronecker/Tucker/STHOSVD multilinear HO-POD-DEIM operators, snapshot selection, low-rank Tucker storage, array vs. vectorized semi-implicit schemes, geometric/statistical/monotone-control/sum-based pruning (Propositions 1–3 and Algorithm 1), the semi-implicit state error bound (Section 6 Proposition 1 and Appendix A with Remarks 1–2), and the full-vs-reduced value-function convergence theorem (Theorem 6.1), plus the finite-difference semilinear PDE array/tensor ODE models of Section 7 (2D bilinear advection–diffusion, 2D Allen–Cahn, and 3D viscous Burgers).
- **Non-theorem experiments**: Empirical MATLAB runtime timings, memory measurements, and numerical plots/tables (Section 5.2 Figure 1 Van der Pol illustration and Section 7 Figures 3–10, Tables 1–3) are benchmark observations rather than mathematical theorems; Figure 2 depicts the monotone control tree structure formalized in Section 5.3 (`monotoneTreeBranch_eq_last_of_first_eq_last`, `card_monotoneTreeBranch_topSubtree`, `card_monotoneTreeBranch_eq_choose`).
- **Repaired statements**: Six mathematical discrepancies in `arXiv:2305.08803v1` (transposed lifts in the reduced HJB scheme of Section 3.3.4, statistical-pruning lower bound `-T M_f - M_g`, Propositions 2–3 cardinality bounds, Theorem 6.1 projection/square-root/scheme mismatches, the missing lagged term in the single-step residual estimate of Appendix A, and Remark 1's strictness and geometric-series bound) are documented below under `## Formalization Notes` with compiling genuine-carrier counterexamples and formally proved repairs.

## Module Map

| Module | Sections Covered | Contents |
| :--- | :--- | :--- |
| `Papers/arxiv_2305_08803/` | All | Public umbrella re-exporting all 11 modules |
| [`Defs.lean`](Papers/arxiv_2305_08803/Defs.lean) | Secs. 2, 2.1, 3.2–3.3, 4.3, 6 | Continuous OC problem, TSA trees & `discreteHJB`, tensor/HO-POD-DEIM operators, semi-implicit steps, Rayleigh log-norm |
| [`TensorMOR.lean`](Papers/arxiv_2305_08803/TensorMOR.lean) | Secs. 3.1–3.3, 4.1–4.3, 7 | Kronecker/unfolding identities, POD-DEIM & HO-POD-DEIM compression, STHOSVD criterion, Tucker storage, `arraySemiImplicitStep`, Section 7 PDE models |
| [`TreeAndPruning.lean`](Papers/arxiv_2305_08803/TreeAndPruning.lean) | Secs. 2.1, 3.3.4, 5.1–5.3 | TSA branch bijection, Bellman optimality, geometric & statistical pruning, Algorithm 1 convergence & witness, monotone tree Prop. 1 & Figure 2 |
| [`BilinearPruning.lean`](Papers/arxiv_2305_08803/BilinearPruning.lean) | Secs. 5.4, 7.1 | Bilinear semi-implicit rollout, sum-based pruning, repaired Propositions 2–3, `N = 80` check (`3321`), Props. 2–3 counterexamples |
| [`ErrorEstimate.lean`](Papers/arxiv_2305_08803/ErrorEstimate.lean) | Sec. 6 Prop. 1, App. A | Log-norm resolvent estimates, Kronecker DEIM bound, Appendix A inductive proof of Section 6 Proposition 1, Remarks 1–2 & counterexamples |
| [`ContinuousHJB.lean`](Papers/arxiv_2305_08803/ContinuousHJB.lean) | Sec. 2 | Carathéodory trajectory well-posedness, global Lipschitz value function, Bellman DPP, classical HJB verification & 2D witness |
| [`SemiImplicitDiscretization.lean`](Papers/arxiv_2305_08803/SemiImplicitDiscretization.lean) | Sec. 6 | Continuous-time explicit & semi-implicit HJB schemes, variable-first-step rollouts, discrete Grönwall, semilinear well-posedness |
| [`SemiImplicitTimeError.lean`](Papers/arxiv_2305_08803/SemiImplicitTimeError.lean) | Sec. 6 | Time- and control-discretization error constants and `valueFunction ≤ fullContSemiImplicitHJB + C Δt` upper bound |
| [`ReducedHJBError.lean`](Papers/arxiv_2305_08803/ReducedHJBError.lean) | Sec. 6 | Bounded-variation control approximation, Galerkin log-norm preservation, two-sided full and reduced `√(E_y + E_f)` HJB bounds |
| [`ValueFunctionConvergence.lean`](Papers/arxiv_2305_08803/ValueFunctionConvergence.lean) | Sec. 6 Thm. 6.1 | Repaired Theorem 6.1 (`pod_deim`, `hoPodDeim`, `array_hoPodDeim`), `arrayContSemiImplicitHJB`, and 2D / 2D×2D joint-hypotheses witnesses |
| [`ValueFunctionErrata.lean`](Papers/arxiv_2305_08803/ValueFunctionErrata.lean) | Secs. 3.3.4, 6 | Counterexamples falsifying `V_mᵀ` lifts (1D & 2D), `V_Y x` in Theorem 6.1, omitted `√(E_y + E_f)`, and explicit/semi-implicit mismatch |

## Key Formalized Results

- **Continuous Optimal Control & HJB Verification** (`ContinuousHJB.lean`):
  - `existsUnique_stateTrajectoryOn`, `abs_valueFunction_sub_le`, `valueFunction_dpp`: Carathéodory well-posedness, Lipschitz continuity of `valueFunction`, and Bellman's Dynamic Programming Principle.
  - `isClassicalHJBSolution_eq_valueFunction`, `isClassicalHJBSolution_eq_valueFunction_finiteDimensional`, `classicalHJB_verification_joint_witness`: classical HJB verification theorem and non-degenerate 2D joint witness.
- **Multilinear Model Order Reduction** (`TensorMOR.lean`):
  - `kronecker_mulVec_vecLinearEquiv`, `modeKronOp_three_mulVec_eq_vecLinearEquiv`, `opNorm_toEuclideanCLM_modeKronOp`: Kronecker vectorization and spectral norm multiplicativity.
  - `hoPodLift_eq_hoPodKronBasis_mulVec`, `arrayModeSumOp_hoPodReducedModeMatrix`, `sq_frobeniusNorm_sub_hoPodLift_hoPodProject`, `hoDeimApprox_eq_hoPodKronBasis_mul_hoDeimKronProj_mulVec`: HO-POD-DEIM equivalence between tensor mode products and Kronecker projections.
  - `arraySemiImplicitStep`, `arraySemiImplicitStep_eq_semiImplicitRedStep`, `forall_isArraySemiImplicitStep_iff_isSemiImplicitRedSeq`: exact equivalence between tensor array and vectorized semi-implicit steps.
- **TSA Pruning & Cardinality Bounds** (`TreeAndPruning.lean`, `BilinearPruning.lean`):
  - `tsaTrajectory_branch_succ`, `discreteHJB_eq_discreteRolloutCost_optimal`, `tendsto_constrainedDiscreteHJB_statPruning`, `discreteHJB_lower_bound`, `statPruning_joint_hypotheses_witness`: Bellman optimality, Algorithm 1 monotone convergence above `-(T - t_n) M_L - M_g`, and 2D joint witness.
  - `monotoneTreeBranch_eq_last_of_first_eq_last`, `card_monotoneTreeBranch_topSubtree`, `card_monotoneTreeBranch_eq_choose`, `card_monotoneStateTree_le`: Figure 2 top-subtree characterization and Proposition 1 monotone tree cardinality `(M + N)! / (M! N!)`.
  - `card_sumPrunedTree_le_of_equispaced`, `exists_equispaced_sumPrunedTree_card_le`, `card_fullTree_bilinearTwoControls_le`: repaired Propositions 2 and 3.
- **Error Estimates & Value-Function Convergence** (`ErrorEstimate.lean`, `ReducedHJBError.lean`, `ValueFunctionConvergence.lean`):
  - `semi_implicit_tensor_pod_deim_error_estimate`, `remark1_strict_dissipative_bound`, `remark1_nonstrict_dissipative_bound`, `prop4_tensor_pod_deim_joint_witness`: Section 6 Proposition 1, Appendix A Remarks 1–2, and 2D×2D multilinear joint witness.
  - `abs_valueFunction_sub_fullContSemiImplicitHJB_le`, `abs_fullContSemiImplicitHJB_sub_redContSemiImplicitHJB_le`: two-sided full time/control and reduced `√(E_y + E_f)` bounds.
  - `arrayContSemiImplicitHJB`, `arrayContSemiImplicitHJB_eq_redContSemiImplicitHJB`, `theorem1_semiImplicit_pod_deim_valueFunction_convergence`, `theorem1_semiImplicit_hoPodDeim_valueFunction_convergence`, `theorem1_array_hoPodDeim_valueFunction_convergence`, `theorem1_joint_hypotheses_witness`, `theorem1_hoPodDeim_joint_hypotheses_witness`: repaired Section 6 Theorem 6.1 (vectorized and array-form) and non-degenerate 2D and 2D×2D joint-hypotheses witnesses.

## Formalization Notes

Six mathematical statements in the compiled source `KS_JSC.tex` (`arXiv:2305.08803v1`) fail as literally written under all standing hypotheses; each is accompanied by compiling counterexamples on genuine carriers under standard Lean axioms and a formally proved repair.

1. **Transposed mode-lift operator in reduced HJB costs (`KS_JSC.tex:687,690`, `arXiv:2305.08803v1`)**:
   - *Source*: In the reduced HJB scheme (Section 3.3.4, lines 687 and 690), the reduced running and terminal costs lift a reduced tensor $\widehat{\zeta}$ by $\bigtimes_{m=1}^d \mathbf{V}_m^\top$ instead of $\bigtimes_{m=1}^d \mathbf{V}_m$ (as in line 569). For $\mathbf{V}_m \in \mathbb{R}^{n_m \times k_m}$, $\mathbf{V}_m^\top$ is dimensionally incompatible when $k_m \ne n_m$ and applies the inverse rotation even for square orthogonal $\mathbf{V}_m$.
   - *Counterexamples*: `Papers.arxiv_2305_08803.hoPodLift_transpose_erratum_witness` ($d = 1$, $2 \times 2$ rotation) and `Papers.arxiv_2305_08803.hoPodLift_transpose_erratum_witness_2d` ($d = 2$, $2 \times 2$ mode rotations) in `ValueFunctionErrata.lean`.
   - *Repair*: `hoReducedRunningCost` and `hoReducedFinalCost` (`Defs.lean`) lift $\widehat{\zeta}$ via `hoPodLift V` ($\bigtimes_{m=1}^d \mathbf{V}_m$).

2. **Statistical pruning value-function lower bound (`KS_JSC.tex:799`, `arXiv:2305.08803v1`)**:
   - *Source*: Section 5.2 (line 799) states $V_k^n(x) \ge -T M_f - M_g$ for all $k \ge 0$, $n \in \{0, \ldots, N_t\}$, $x \in \mathcal{T}_k^n$, using the dynamics bound $M_f$ rather than the running-cost bound $M_L$.
   - *Counterexamples*: `Papers.arxiv_2305_08803.discreteHJB_lt_neg_T_Mf` and `Papers.arxiv_2305_08803.constrainedDiscreteHJB_lt_neg_T_Mf` (`TreeAndPruning.lean`) exhibit a 1D problem on $[0, 1]$ with $N_t = 1$, $f \equiv 0$ ($M_f = 0$), $L \equiv -1$ ($M_L = 1$), $g \equiv 0$ ($M_g = 0$) where all standing boundedness and Lipschitz hypotheses hold and both `discreteHJB` and `constrainedDiscreteHJB` equal $-1 < 0 = -T M_f - M_g$.
   - *Repair*: `discreteHJB_lower_bound` proves $-(T - t_n) M_L - M_g \le V^n(z)$, and `discreteHJB_ge_neg_T_ML` and `tendsto_constrainedDiscreteHJB_statPruning` establish $-T M_L - M_g \le V_k^0(x_0)$ and Algorithm 1 convergence for $0 \le t \le T$.

3. **Bilinear sum-based pruning cardinality bounds (`KS_JSC.tex:970,983`, `arXiv:2305.08803v1`)**:
   - *Source*: Proposition 2 (line 970) states cardinality at most $\frac{N(N-1)}{2}(M-1) + N + 1$ without stating equispacing of the $M$ discrete controls; Proposition 3 (line 983) states cardinality at most $\frac{N(N+1)}{2} + 1$ for $M = 2$ controls. Summing $1 + n(M-1)$ over $n = 0, \ldots, N$ instead gives $\frac{N(N+1)}{2}(M-1) + N + 1$, which at $M = 2$ equals $\frac{(N+1)(N+2)}{2} = \frac{N(N+1)}{2} + N + 1$ (matching the Section 7.1 value $3321$ at $N = 80$, `KS_JSC.tex:1305`).
   - *Counterexamples* (`BilinearPruning.lean`): `Papers.arxiv_2305_08803.bilinear_prop2_prop3_counterexample` ($M = 2, N = 1$, tree cardinality $3 > 2$, verified in both $\mathbb{N}$ and $\mathbb{R}$), `Papers.arxiv_2305_08803.nonEquispaced_sumClasses_counterexample` ($M = 3, N = 2$, non-equispaced $\{0, 1, 3\}$ giving $10 > 9$ distinct `(level, sum)` classes in $\mathbb{N}$ and $\mathbb{R}$), and `Papers.arxiv_2305_08803.bilinearTwoControls_numerical_N80` ($3321$ vs. $3241$).
   - *Repair*: `card_sumPrunedTree_le_of_equispaced`, `exists_equispaced_sumPrunedTree_card_le`, and `card_fullTree_bilinearTwoControls_le` (`BilinearPruning.lean`).

4. **Theorem 6.1 projection, square-root scaling, and time-integration scheme (`KS_JSC.tex:1084,1088–1098`, `arXiv:2305.08803v1`)**:
   - *Source*: Theorem 6.1 (lines 1084, 1088–1098) writes $|v(x, s) - \widehat{V}(V_Y x, s)| \le C(T)(\Delta t + \mathcal{E}_y + \mathcal{E}_f)$ for the explicit-Euler reduced HJB scheme (Section 6, lines 1071–1077), invoking Section 6 Proposition 1 (`KS_JSC.tex:1038–1049`). Three independent discrepancies arise: (i) the reduced initial state is $V_Y^\top x$, not $V_Y x$; (ii) Cauchy–Schwarz applied to Section 6 Proposition 1 (`KS_JSC.tex:1038–1049`) yields $\sqrt{\mathcal{E}_y + \mathcal{E}_f}$, not $\mathcal{E}_y + \mathcal{E}_f$; and (iii) Section 6 Proposition 1 governs the semi-implicit scheme (Section 6, lines 1007–1025) under $\Delta t\,\mu(V_Y^\top L V_Y) < 1$, whereas the explicit-Euler scheme (Section 6, lines 1071–1077) diverges when $\Delta t\,\mu(V_Y^\top L V_Y) \ll -1$.
   - *Counterexamples* (`ValueFunctionErrata.lean`): `Papers.arxiv_2305_08803.theorem1_transpose_projection_counterexample` (2D square orthogonal rotation with $|v(x, s) - \widehat{V}(V_Y x, s)| = 2 > C \Delta t$ at both interior $s = 0$ and terminal $s = 1$), `Papers.arxiv_2305_08803.theorem1_missing_sqrt_counterexample` (2D bounded problem satisfying all hypotheses including BV-control infimum and invertible DEIM selection with error $1/m^4 > C(\Delta t + \mathcal{E}_y + \mathcal{E}_f)$), and `Papers.arxiv_2305_08803.theorem1_explicit_vs_semiImplicit_counterexample` (1D dissipative $L = -10$ where explicit Euler produces error $> 9$ while semi-implicit stays within $1/11$).
   - *Repair*: `theorem1_semiImplicit_pod_deim_valueFunction_convergence`, `theorem1_semiImplicit_hoPodDeim_valueFunction_convergence`, and `theorem1_array_hoPodDeim_valueFunction_convergence` (`ValueFunctionConvergence.lean`) prove the two-sided bound with `redContSemiImplicitHJB` / `arrayContSemiImplicitHJB`, `V_Yᵀ *ᵥ x` / `hoPodProject V X`, and $\sqrt{\mathcal{E}_y + \mathcal{E}_f}$.

5. **Missing lagged projection term in Appendix A step residual bound (`KS_JSC.tex:1797`, `arXiv:2305.08803v1`)**:
   - *Source*: Appendix A (line 1797) drops the lagged term $\gamma \|\rho_{k-1}\|$ from the single-step estimate $\|\widehat{R}_k\| \le \alpha \|\rho_k\| + \beta \|w_{k-1}\|$, which fails at $k = 1$ when $\rho_1 = 0, w_0 = 0, \rho_0 \ne 0$, though the summed squared-residual bound at line 1804 remains valid with $\alpha = \|V_Y^\top L\| + \gamma$.
   - *Counterexample*: `Papers.arxiv_2305_08803.semiImplicitResidual_missing_lag_counterexample` (`ErrorEstimate.lean`), using a genuine rank-1 DEIM oblique projector `Matrix.deimProj V_F (Matrix.deimSelectionMatrix p)` with `IsUnit ((Matrix.deimSelectionMatrix p)ᵀ * V_F)` and $\|\widehat{R}_1\| = 3 > 0$.
   - *Repair*: `semiImplicitResidual_norm_le` includes $\gamma \|\rho_{k-1}\|$ and `sum_sq_semiImplicitResidual_le` recovers the summed squared bound and Section 6 Proposition 1 (`semi_implicit_tensor_pod_deim_error_estimate`).

6. **Appendix A Remark 1 strictness and geometric-series bound (`KS_JSC.tex:1818–1824`, `arXiv:2305.08803v1`)**:
   - *Source*: Remark 1 (lines 1818–1824) claims that $\gamma \le -\mu(\widehat{L})$ gives $\zeta \eta < 1$ and $q = \sum_{k=0}^{N_t - 1} (\zeta \eta)^{2k} \le \frac{1}{1 - (\zeta \eta)^{2 N_t}}$. Equality $\zeta \eta = 1$ occurs when $\gamma = -\mu(\widehat{L})$, and for $0 < r = (\zeta \eta)^2 < 1$ with $N_t \ge 2$ the upper bound is $\frac{1}{1 - r} = \frac{1}{1 - (\zeta \eta)^2}$, whereas $\frac{1}{1 - r^{N_t}} < q$.
   - *Counterexamples* (`ErrorEstimate.lean`): `Papers.arxiv_2305_08803.remark1_nonstrict_counterexample` ($\zeta \eta = 1$) and `Papers.arxiv_2305_08803.remark1_geom_bound_counterexample` ($q = 5/4 > 16/15$).
   - *Repair*: `remark1_strict_dissipative_bound` ($\Delta t > 0, \gamma < -\mu(\widehat{L})$) and `remark1_nonstrict_dissipative_bound` ($\gamma \le -\mu(\widehat{L}) \implies q \le N_t$).

## Reused Canonical Infrastructure

This formalization imports shared mathematical machinery directly from `Mathlib`, `TauCeti`, and `PaperLib` without re-implementing standard objects:
- Logarithmic matrix norms and resolvent bounds: `PaperLib.Analysis.ODE.LogarithmicNorm`
- Carathéodory ODE well-posedness: `PaperLib.Analysis.ODE.Caratheodory` and `TauCeti.MeasureTheory.Function.AbsolutelyContinuous.Basic`
- Mode unfoldings, Tucker decompositions, and separable Kronecker operators: `PaperLib.LinearAlgebra.TensorProduct.TuckerOperator`
- Elementwise array products: `PaperLib.Analysis.Matrix.HadamardProduct`
- DEIM selection matrices, projectors, and weighted norm error bounds: `PaperLib.NumericalAnalysis.ModelReduction.Deim`
- Discrete state rollouts, time grids, and dynamic programming transcription: `PaperLib.Optimization.Control.StateRollout`, `PaperLib.Optimization.Control.DirectTranscription`

## Verification

Build and check all modules under `Papers/arxiv-2305.08803` (including `auditAxioms` inside `runLinter`):

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2305_08803'
```
