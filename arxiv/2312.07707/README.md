# Learning for System Identification of NDAE-modeled Power Systems (`arXiv:2312.07707v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, assumptions, error-dynamics equations,
and infinite-horizon Lyapunov identification error analysis from *Learning for System Identification
of NDAE-modeled Power Systems* by Wenjie Mei, Muhammad Nadeem, MirSaleh Bahavarnia, and Ahmad F.
Taha (`arXiv:2312.07707v1`).

## Formalization Notes

1. **Section 3.4, Equation (7) (`\label{eq:final_ineq}`, `l4dc2024-sample.tex`, lines 377–381)**:
   In the proof of Proposition 1, after establishing the differential inequality $\dot{V}(e) \le -\alpha V(e) + c^0$ with $\alpha := \lambda_{\min}(\tilde{W}) > 0$ and $V(e) = e^\top P e$, Equation (7) states:
   $$\lambda_{\min}(P)\|e(t)\|^2 \le V(0)e^{-\alpha t} + \frac{c^0}{\alpha} e^{-\alpha t}\bigl(e^{\alpha t} - 1\bigr) \le \frac{c^0}{\alpha},$$
   and justifies the second inequality by writing $0 < e^{-\alpha t}(e^{\alpha t} - 1) \le 1$.

   Two details in this step require refinement:
   - **Uniform upper bound for all $t \ge 0$**: Because $e^{-\alpha t}(e^{\alpha t} - 1) = 1 - e^{-\alpha t}$, the right-hand side of the first inequality is the convex combination $V(0)e^{-\alpha t} + (c^0/\alpha)(1 - e^{-\alpha t})$. This expression is bounded above by $c^0/\alpha$ for all $t \ge 0$ if and only if $V(0) \le c^0/\alpha$. Whenever $V(0) > c^0/\alpha$, we have $V(0)e^{-\alpha t} + (c^0/\alpha)(1 - e^{-\alpha t}) > c^0/\alpha$ for every $t \ge 0$, and the transient term $V(0)e^{-\alpha t}$ decays exponentially to $0$ as $t \to \infty$ without violating the asymptotic limit superior bound of Proposition 1.
   - **Strict positivity at $t = 0$**: At $t = 0$, $e^{-\alpha \cdot 0}(e^{\alpha \cdot 0} - 1) = 0$, so $0 \le e^{-\alpha t}(e^{\alpha t} - 1) < 1$ holds for all $t \ge 0$, whereas the strict inequality $0 < e^{-\alpha t}(e^{\alpha t} - 1)$ holds for $t > 0$.

   **Formalized counterexample and repair** (verified under standard Lean axioms):
   - `Papers.arxiv_2312_07707.final_ineq_uniform_bound_counterexample` (`Papers/arxiv_2312_07707/CaseStudy.lean`) constructs a genuinely nonlinear multi-dimensional ($n_d = 12, n_a = 24$) power-system NDAE (satisfying $f(0, 0) = 0$, $g(0, 0) = 0$, $w_0 \ne 0$, $h \ne 0$), DNN model, index-1 algebraic solver, Hurwitz matrix $A$, and trajectories satisfying all standing hypotheses (`Assumption1`, `Assumption2`, `Assumption3`) with $V(0) = 100 > 98 = c^0/\lambda_{\min}(\tilde{W})$, for which the middle-to-right inequality fails for every $t \ge 0$, the outer inequality fails both at $t = 0$ and at a strictly positive time $t > 0$, and $0 < e^{-\alpha \cdot 0}(e^{\alpha \cdot 0} - 1)$ fails at $t = 0$.
   - `Papers.arxiv_2312_07707.final_ineq_transient_bound` (`Papers/arxiv_2312_07707/ErrorAnalysis.lean`) proves the first inequality of Equation (7) unconditionally for all $t \ge 0$.
   - `Papers.arxiv_2312_07707.final_ineq_uniform_bound_of_init_le` (`Papers/arxiv_2312_07707/ErrorAnalysis.lean`) proves the second inequality for all $t \ge 0$ under the sharp initial-energy hypothesis $V(0) \le c^0/\lambda_{\min}(\tilde{W})$.
   - `Papers.arxiv_2312_07707.proposition_1_identification_error_bound` (`Papers/arxiv_2312_07707/ErrorAnalysis.lean`) proves the asymptotic identification error bound of Proposition 1 unconditionally for arbitrary initial states.

## Source & Attribution

- **Title**: *Learning for System Identification of NDAE-modeled Power Systems*
- **Author(s)**: Wenjie Mei, Muhammad Nadeem, MirSaleh Bahavarnia, Ahmad F. Taha
- **Copyright**: Copyright © 2023 Wenjie Mei, Muhammad Nadeem, MirSaleh Bahavarnia, Ahmad F. Taha (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.07707 (`arXiv:2312.07707v1`); arXiv eess.SY (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All mathematical statements in `arXiv:2312.07707v1` are formalized under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2312_07707`, with
Euclidean state, algebraic, and control spaces modeled on `EuclideanSpace ℝ (Fin n)`, $C^1$ signal
spaces built on `ContDiffOn ℝ 1`, quadratic forms and minimum eigenvalues modeled via
`Matrix.quadForm` and `Matrix.IsHermitian.minEigenvalue`, principal matrix square roots modeled via
the continuous functional calculus (`CFC.sqrt`), Implicit Runge-Kutta step integration bridged to
`ButcherTableau`, Figure 1 neural blocks built on `NeuralNetwork.ANN`, Hurwitz stability bridged to
`Matrix.IsHurwitzStable`, and global nonlinear trajectories constructed via
`TauCeti.flowOfLipschitz`. The empirical MATLAB `ode15i` numerical simulations plotted in Section 4
are represented at the analytical level by the relative error metric $e^r(t)\,(\%)$, the
feedforward-substituted dynamic vector field, an explicit nonlinear 12-dynamic-state,
24-algebraic-state IEEE 9-bus witness with nonzero synchronous speed certifying joint satisfiability
of all assumptions of Proposition 1, and a Figure 1 two-layer `NeuralNetwork.ANN` witness.

## Module Structure & Section Correspondence

| Source section | Lean module | Main formalized objects and results |
|:--- |:--- |:--- |
| Sections 1–3 (Core definitions & structures) | `Papers/arxiv_2312_07707/Defs.lean` | $C^1_n([t_1, t_2])$ and $C^1_n(\mathbb{R}_{\ge 0})$ signal spaces (`IsC1OnInterval`, `c1IntervalNorm`, `IsC1OnNonneg`), descriptor matrix `descriptorMatrix`, 4th-order power system NDAE `PowerSystemNDAE`, output map `ndaeOutput`, data collection set `dataCollectionSet`, `IRKStepIterate`, congruent matrix `tildeW`, Lyapunov function `lyapunovV`, `CoupledDNNArchitecture`, `DifferentialNN`, error `idError`, nonlinearities `tildePhi` and `phi = phi0 + phi1`, and `Assumption1`–`Assumption3`. |
| Sections 1 & 3.4 (Spectral & Lyapunov foundations) | `Papers/arxiv_2312_07707/SpectralLyapunov.lean` | Rayleigh quotient lower bound `minEigenvalue_mul_norm_sq_le_quadForm` and eigenvector sharpness `exists_unit_vec_quadForm_eq_minEigenvalue` on `Matrix.quadForm` / `Matrix.IsHermitian.minEigenvalue`, positive-definiteness `posDef_tildeW`, generalized Rayleigh bound `minEigenvalue_tildeW_mul_quadForm_le`, Matrix Young inequality `matrix_young_inequality`, Lyapunov derivative `hasDerivAt_quadForm`, exponential decay comparison `lyapunov_exp_decay_bound`, and asymptotic limit bound `limsup_norm_le_of_lyapunov_deriv_ineq`. |
| Sections 1 & 2 | `Papers/arxiv_2312_07707/PowerSystemDAE.lean` | `derivWithin` characterizations `isC1OnInterval_iff_derivWithin` and `isC1OnNonneg_iff_derivWithin`, norm properties of `c1IntervalNorm`, bounded $C^1$ extension `exists_bounded_isC1OnNonneg_extension_of_isC1OnInterval`, index-1 Implicit Function Theorem reductions `PowerSystemNDAE.exists_local_algebraic_solver_of_strictFDerivAt` and `PowerSystemNDAE.exists_local_algebraic_solver_of_contDiffAt_g`, global NDAE/reduced-NODE equivalence `PowerSystemNDAE.isNDAESolutionOn_iff_isReducedNODESolutionOn`, output injectivity `ndaeOutput_injective`, and nonemptiness `dataCollectionSet_nonempty`. |
| Sections 3.1 & 3.3 | `Papers/arxiv_2312_07707/ImplicitRungeKutta.lean` | IRK stage time `irkStageTime`, step relation `PowerSystemNDAE.IsIRKStepSolution`, bridge `PowerSystemNDAE.isIRKStepSolution_iff_isStageSolution` to `ButcherTableau.IsStageSolution`, existence and uniqueness `PowerSystemNDAE.existsUnique_irkStepIterate_of_lipschitz` and `PowerSystemNDAE.exists_delta_pos_existsUnique_irkStepIterate`, reconstructed initial state `irkReconstructedInit`, dynamic loss `dynamicLoss`, algebraic loss `algebraicLoss`, `IsLossAggregator`, and penalty loss `penaltyLoss` with exact characterization `penaltyLoss_eq_zero_iff_isIRKStepSolution`. |
| Sections 3.2 & 3.4 | `Papers/arxiv_2312_07707/ErrorAnalysis.lean` | Layered constructor `CoupledDNNArchitecture.ofANN`, specialization bridges `toAugmentedDNN_vectorField_eq`, `isSolutionOn_toAugmentedDNN_iff`, and `toZeroSpeedDNN_vectorField_eq`, identification error ODEs `hasDerivAt_idError_tildePhi` and `hasDerivAt_idError_phi`, decomposition `phi_eq_phi0_add_phi1`, constructive sector bounds `quadForm_phi_le` and `quadForm_phi_le_of_lipschitz`, Remark 1 comparison `remark1_c1_condition_strictly_milder`, Hurwitz stability `Assumption3.isHurwitzStable`, transient bound `final_ineq_transient_bound`, uniform bound `final_ineq_uniform_bound_of_init_le`, and Proposition 1 `proposition_1_identification_error_bound` and `CoupledDNNArchitecture.proposition_1_identification_error_bound`. |
| Section 3.4 formalization note & Section 4 | `Papers/arxiv_2312_07707/CaseStudy.lean` | Nonlinear ($n_d = 12, n_a = 24$) counterexample `final_ineq_uniform_bound_counterexample` to the unguarded second inequality of Eq. (7), percentage relative error `relativeErrorPercent` with coordinate bound `abs_coord_sub_le_norm_sub` and asymptotic bound `limsup_relativeErrorPercent_le`, FNN-substituted dynamic vector field `PowerSystemNDAE.fnnSubstitutedField` with perturbation bound `PowerSystemNDAE.norm_reducedNODEField_sub_fnnSubstitutedField_le`, nonlinear IEEE 9-bus ($n_d = 12, n_a = 24$) joint non-vacuity witness `ieee9Bus_joint_nonvacuity`, and Figure 1 two-layer `NeuralNetwork.ANN` witness `coupledANN_joint_nonvacuity`. |
| Umbrella | `Papers/arxiv_2312_07707/` | Public re-export of all six paper modules. |
