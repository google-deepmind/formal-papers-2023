# An Improved Data Augmentation Scheme for Model Predictive Control Policy Approximation

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Dinesh Krishnamoorthy, *"An Improved Data Augmentation Scheme for Model Predictive Control Policy Approximation"*, `arXiv:2303.05607v2` (`10.1109/LCSYS.2023.3282383`).

## Source & Attribution

- **Title**: *An Improved Data Augmentation Scheme for Model Predictive Control Policy Approximation*
- **Author(s)**: Dinesh Krishnamoorthy
- **Copyright**: Copyright © 2023 Dinesh Krishnamoorthy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.05607 (`arXiv:2303.05607v2`); DOI: https://doi.org/10.1109/LCSYS.2023.3282383; arXiv eess.SY (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all analytical definitions, assumptions, algorithmic iterations, remarks, and theoretical error bounds in Sections I–II of `arXiv:2303.05607v2` (`main_PredCorrDataAug.tex`):

- Finite-horizon discrete-time MPC (`Eq:MPC`) bridged to `PaperLib.Optimization.ModelPredictiveControl.Stability`, single-shooting NLP transcription (`MPCProblem.singleShootingNLP`), parametric NLP transcription (`Eq:NLP`, unified with `Optimization.ParametricNLP`), and active-set KKT optimality conditions (`Eq:KKTcompact`, `asm:TwiceDifferentiable`, `asm:UniqueMinima`).
- KKT Jacobian symmetry and nonsingularity under LICQ and SSOSC (`kktMatrix_isUnit_of_hasLICQ_hasSSOSC`), Fiacco's implicit $C^1$ local KKT branch (`exists_local_kkt_branch`) with open neighborhoods, local uniqueness, and persistence of LICQ, strict complementarity, SSOSC, and strict/isolated local optimality, plus Theorem 1 linear predictor error bounds (`thm:DataAugment`, `Eq:Taylor`, `Eq:SensitivityUpdate1`).
- Higher-order $C^3 \Rightarrow C^2$ local KKT branch (`exists_local_kkt_branch_contDiff2`), quadratic Taylor error from $C^3$ regularity (`exists_quadratic_predictor_error_of_contDiff3`), and end-to-end Algorithm 1 Newton corrector local convergence basin (`exists_predictorCorrector_basin_of_contDiff3`).
- Piecewise-affine predictor manifolds (`asm:inexactManifold`), empirical least-squares policy fitting (`Eq:LSE`, `asm:RichParametrization`), and predictor-only approximation bounds (`thm:MaxD`, `Eq:Errorbound0`), including an end-to-end Lipschitz-derivative Theorem 2 bound and an M-estimation consistency bridge.
- SQP/Newton corrector step algebra (`Eq:NewtonCorrector`, `key`), combined predictor–corrector system (`predictor_corrector_combined_system_iff`), predictor–corrector data augmentation (`alg:SensitivityTraining2`), uniform sublevel accuracy bounds independent of perturbation radius (`thm:MaxD2`, `Eq:Errorbound`), path-following chaining, and active-set preservation remarks.
- Concrete non-degenerate intended-domain instantiations (`Witnesses.lean`) and sharpness/localization counterexamples under full standing hypotheses (`Errata.lean`).

Numerical MATLAB/IPOPT/CasADi runtime benchmarks and closed-loop simulation plots in Section III and Appendix A are empirical experiments outside the theorem scope.

## Module Map

- `Papers/arxiv_2303_05607/` — Root umbrella importing all submodules of `Papers.arxiv_2303_05607`.
- `Papers/arxiv_2303_05607/MPCAndNLP.lean` — Finite-horizon MPC (`MPCProblem`), stability/single-shooting bridges, parametric NLP (`ParametricNLP` unified with `Optimization.ParametricNLP`), Lagrangian, active inequality finset, KKT optimality, strict complementarity, LICQ, SSOSC, and strict/isolated local optimality.
- `Papers/arxiv_2303_05607/SensitivityDefs.lean` — Reduced active primal-dual carriers (`ActiveState`), compact KKT map (`compactKKTMap`), KKT and parameter sensitivity Jacobians (`kktMatrix`, `paramSensitivityMatrix`, `sensitivityMatrix`), linear predictor, SQP corrector step, parametric policies, parameter covers, and localized KKT sublevel sets.
- `Papers/arxiv_2303_05607/SensitivityMatrix.lean` — KKT matrix symmetry, block row action, nonsingularity under LICQ + SSOSC, implicit sensitivity equation `M * H + N = 0`, and $C^k$ regularity and Fréchet derivatives of `compactKKTMap`.
- `Papers/arxiv_2303_05607/SensitivityTheorems.lean` — Fiacco (1976) local $C^1$ KKT solution branch (`exists_local_kkt_branch`) with open neighborhoods, local uniqueness, persistence of LICQ/strict complementarity/SSOSC/strict-isolated local optimality, and Theorem 1 linear predictor error bounds.
- `Papers/arxiv_2303_05607/HigherOrderSensitivity.lean` — Higher-order $C^3 \Rightarrow C^2$ local KKT branch (`exists_local_kkt_branch_contDiff2`), quadratic predictor error under $C^3$ regularity (`exists_quadratic_predictor_error_of_contDiff3`, `exists_quadratic_action_predictor_error_of_contDiff3`), and end-to-end Algorithm 1 Newton corrector local convergence basin (`exists_predictorCorrector_basin_of_contDiff3`).
- `Papers/arxiv_2303_05607/PredictorErrorBound.lean` — Piecewise-affine predictor manifold, uniform manifold approximation bounds, and Theorem 2 deterministic, in-probability, Lipschitz-derivative, and M-estimation LSE policy approximation bounds.
- `Papers/arxiv_2303_05607/PredictorCorrector.lean` — SQP/Newton corrector equivalence, combined predictor–corrector KKT linear system, local Newton convergence, and Algorithm 1 iteration and dataset construction.
- `Papers/arxiv_2303_05607/PredictorCorrectorBounds.lean` — Theorem 3 localized sublevel radius scaling (`localKKTRadius_le_mul_eps`, `tendsto_localKKTRadius_zero`), deterministic/in-probability/M-estimation policy error bounds, path-following chaining, and active-set preservation.
- `Papers/arxiv_2303_05607/Witnesses.lean` — Concrete non-degenerate intended-domain instantiations (`demoNLP`, `demoMPC`, `demoPolicy`) verifying joint standing hypotheses and end-to-end pipeline theorems.
- `Papers/arxiv_2303_05607/Errata.lean` — Compiling standard-Lean-axioms counterexamples under full standing hypotheses verifying the sharpness and localization conditions noted below.

## Formalization Notes

All statements below compare compiled text in `main_PredCorrDataAug.tex` (`arXiv:2303.05607v2`) with the exact hypotheses formalized in `Papers/arxiv_2303_05607/`. Every counterexample is proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with all standing hypotheses of Assumptions 1 and 2 verified.

### 1. Global and Stationarity-Only Sublevel Set in Theorem 3 (`\label{thm:MaxD2}`, `\eqref{Eq:Errorbound}`) and Algorithm 1

- **Compiled source location**: `main_PredCorrDataAug.tex`, lines 328–329 (Algorithm 1 `while` stopping criterion), lines 431–446 (Theorem 3, Eq. (10)), and Figure 3 (`figures/ErrorBound.eps`).
- **Mathematical note**:
  1. Equation (10) writes $\mathcal{S}(p) := \{\mathbf{s}(p) \mid \|\nabla \mathcal{L}(\hat{\mathbf{s}}(p))\| \le \epsilon_{tol}\}$ globally over all primal-dual vectors rather than intersecting with a local ball $\overline{B}(\mathbf{s}^*(p), \delta)$ around the isolated KKT branch $\mathbf{s}^*(p)$ (as illustrated visually by the tubular neighborhood in Figure 3, and correcting the typographical $\hat{\mathbf{s}}(p)$ inside the set-builder on line 435 to $\mathbf{s}(p)$ as in the proof on line 439). When $\Pi(p)$ admits two distinct KKT points $\mathbf{s}_1^*(p) \ne \mathbf{s}_2^*(p)$ both satisfying Assumptions 1 and 2, both belong to the global sublevel set for every $\epsilon_{tol} \ge 0$, so the global radius stays bounded below by $\|\mathbf{s}_2^*(p) - \mathbf{s}_1^*(p)\| > 0$ and does not vanish as $\epsilon_{tol} \to 0^+$.
  2. Both Equation (10) and line 10 of Algorithm 1 write only the primal stationarity residual $\|\nabla \mathcal{L}(\hat{\mathbf{s}})\| \le \epsilon_{tol}$ rather than the full compact active KKT residual $\|\varphi_{\mathbb{A}}(\hat{\mathbf{s}}, p)\| = \|[\nabla_{\mathbf{w}} \mathcal{L}; c; g_{\mathbb{A}}]\| \le \epsilon_{tol}$ driven to zero by the Newton corrector step in Equation (9). Under active constraints, $\nabla_{\mathbf{w}} \mathcal{L}(\mathbf{w}, \lambda, \mu, p) = 0$ alone admits an affine ray of infeasible primal-dual points at arbitrarily large distance from $\mathbf{s}^*(p)$.
- **Formalization & counterexamples**:
  - `Papers.arxiv_2303_05607.localKKTSublevelSet` and `Papers.arxiv_2303_05607.localKKTRadius` (`SensitivityDefs.lean`) intersect the full active KKT sublevel set $\{\mathbf{s} \mid \|\varphi_{\mathbb{A}}(\mathbf{s}, p)\| \le \epsilon_{tol}\}$ with `Metric.closedBall sCenter δ`. Under $C^2$ regularity, LICQ, strict complementarity, and SSOSC, `Papers.arxiv_2303_05607.localKKTRadius_le_mul_eps` and `Papers.arxiv_2303_05607.tendsto_localKKTRadius_zero` (`PredictorCorrectorBounds.lean`) prove $r_{\mathrm{loc}}(p) \le C \epsilon_{tol} \to 0$ as $\epsilon_{tol} \to 0^+$ for sufficiently small $\delta > 0$.
  - `Papers.arxiv_2303_05607.doubleWellNLP_standing_hypotheses`, `Papers.arxiv_2303_05607.doubleWellNLP_global_sublevel_radius_ge_two`, and `Papers.arxiv_2303_05607.doubleWellNLP_not_tendsto_localKKTRadius` (`Errata.lean`) verify on $J(w, p) = \frac{1}{4}w^4 - \frac{1}{2}w^2 - pw$ at $p = 0$ that both $w_1^* = 1$ and $w_2^* = -1$ satisfy all standing $C^3$/$C^2$, KKT, LICQ, strict complementarity, SSOSC, and strict/isolated local optimality hypotheses, while `2 ≤ localKKTRadius doubleWellNLP ∅ 0 s₁ s₁ δ ε_tol` for all $\delta \ge 2$ and $\epsilon_{tol} \ge 0$ (so the radius does not tend to $0$ as $\epsilon_{tol} \to 0^+$).
  - `Papers.arxiv_2303_05607.eqConstrainedQuadNLP_standing_hypotheses` and `Papers.arxiv_2303_05607.eqConstrainedQuadNLP_stationarity_only_unbounded` (`Errata.lean`) verify on $J(w, p) = \frac{1}{2}w^2$ subject to $c(w, p) = w - p = 0$ at $p = 0$ that all standing hypotheses hold at $(0, 0)$, yet `lagrangianGrad` vanishes identically at $(t, -t)$ for every $t \in \mathbb{R}$ with $|t| \le \|(t, -t) - (0, 0)\|$.

### 2. Tolerance Slack in Convergence-in-Probability Policy Bounds

- **Compiled source location**: `main_PredCorrDataAug.tex`, lines 277–282 (Theorem 2, Eq. (7)) and lines 431–446 (Theorem 3, Eq. (10)).
- **Mathematical note**: Theorems 2 and 3 state that $\|\pi(p; \theta_1) - \pi^*(p)\| \le B$ holds "in probability as $M \to \infty$" for a consistent estimator $\theta_1^{(M)} \xrightarrow{p} \hat{\theta}$, where $B$ is the deterministic bound on $\|\pi(p; \hat{\theta}) - \pi^*(p)\|$. When $\|\pi(p; \hat{\theta}) - \pi^*(p)\| = B$ lies on the boundary, symmetric fluctuations of $\theta_1^{(M)}$ around $\hat{\theta}$ can exceed $B$ with constant positive probability even as $\theta_1^{(M)} \xrightarrow{p} \hat{\theta}$.
- **Formalization & counterexample**:
  - `Papers.arxiv_2303_05607.predictor_only_policy_error_in_prob` (`PredictorErrorBound.lean`) and `Papers.arxiv_2303_05607.predictorCorrector_policy_error_in_prob` (`PredictorCorrectorBounds.lean`) formalize the sharp tolerance-slack convergence-in-probability statement $\forall \delta > 0,\ \mathbb{P}(\|\pi(p; \theta_1^{(M)}) - \pi^*(p)\| > B + \delta) \to 0$ as $M \to \infty$ (together with the complementary probability-1 statements `predictor_only_policy_error_in_prob_le` and `predictorCorrector_policy_error_in_prob_le`).
  - `Papers.arxiv_2303_05607.not_tendsto_prob_le_zero_slack_of_boundary_estimator` (`Errata.lean`) constructs a fair-coin probability space and consistent estimators $\theta_1^{(M)} \to \hat{\theta}$ in probability with $\|\pi(p; \hat{\theta}) - u^*(p)\| = 1$ for which $\mathbb{P}(\|\pi(p; \theta_1^{(M)}) - u^*(p)\| \le 1) = 1/2$ for every $M \in \mathbb{N}$.

### 3. Regularity Order for Quadratic Taylor Predictor Error (`\label{asm:TwiceDifferentiable}`, `\eqref{Eq:Taylor}`)

- **Compiled source location**: `main_PredCorrDataAug.tex`, lines 193–195 (Assumption 1), lines 216–219 (Eq. (4) Taylor expansion), and lines 284–287 (Theorem 2 proof).
- **Mathematical note**: Assumption 1 assumes $C^2$ regularity of $J, c, g$, which by Fiacco's implicit function theorem guarantees a $C^1$ local KKT branch $\mathbf{s}^*(p)$ and a first-order Taylor remainder $o(\|\Delta p\|)$ (`linearPredictor_first_order_taylor`). Obtaining a quadratic remainder $\|\hat{\mathbf{s}}(p_i + \Delta p) - \mathbf{s}^*(p_i + \Delta p)\| \le L_{p_i} \|\Delta p\|^2$ (Eq. (4) and Theorem 2) requires Lipschitz continuity of the derivative $\partial \mathbf{s}^* / \partial p$ (implied by $C^3$ regularity or Lipschitz second derivatives of $J, c, g$).
- **Formalization & counterexample**:
  - `Papers.arxiv_2303_05607.linearPredictor_first_order_taylor` (`SensitivityTheorems.lean`) establishes the exact $o(\|\Delta p\|)$ Taylor limit under $C^2$ regularity alone; `Papers.arxiv_2303_05607.linearPredictor_quadratic_error_of_lipschitzDerivative` (`SensitivityTheorems.lean`) and `Papers.arxiv_2303_05607.hasQuadraticPredictorError_of_lipschitzDerivative` (`PredictorErrorBound.lean`) establish the exact quadratic bound under Lipschitz derivative of $\mathbf{s}^*$; and `Papers.arxiv_2303_05607.exists_local_kkt_branch_contDiff2` and `Papers.arxiv_2303_05607.exists_quadratic_predictor_error_of_contDiff3` (`HigherOrderSensitivity.lean`) derive both the $C^2$ branch and the $\mathcal{O}(\|\Delta p\|^2)$ predictor bound directly from $C^3$ regularity (`HasC3Regularity`).
  - `Papers.arxiv_2303_05607.c2NonLipschitzHessianNLP_standing_hypotheses` and `Papers.arxiv_2303_05607.c2NonLipschitzHessianNLP_not_quadratic_predictor_error` (`Errata.lean`) verify on $J(w, p) = \frac{1}{2}w^2 + \frac{4}{15}w^2\sqrt{|w|} - pw$ that all standing $C^2$, KKT, LICQ, strict complementarity, and SSOSC hypotheses hold at $(0, 0)$ (with continuous Hessian $1 + \sqrt{|w|}$), yet no constant $L_p$ satisfies $\|\mathbf{s}^*(\Delta p) - \hat{\mathbf{s}}(\Delta p)\| \le L_p \|\Delta p\|^2$ near $\Delta p = 0$.
