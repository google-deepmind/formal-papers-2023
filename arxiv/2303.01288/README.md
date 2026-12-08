# Statistical Linearization for Robust Motion Planning (`arXiv:2303.01288v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Statistical Linearization for Robust Motion Planning** by Clara Leparoux, Riccardo Bonalli, Bruno Hérissé, and Frédéric Jean (`arXiv:2303.01288v1`, submitted 2023-03-02, sole arXiv version).

## Formalization Notes

The notes below record statement discrepancies encountered while formalizing Clara Leparoux, Riccardo Bonalli, Bruno Hérissé, and Frédéric Jean, *Statistical Linearization for Robust Motion Planning*, `arXiv:2303.01288v1` (2023-03-02), under standard Lean axioms. Each item identifies the exact compiled `.tex` location in `arXiv:2303.01288v1`, exhibits a compiling counterexample on canonical carriers satisfying all standing assumptions of the paper, and points to the amended theorem proved in `Papers/arxiv-2303.01288/`.

---

### 1. Theorem 2 (`Justification.tex`, line 137): Upper Integration Limit `t_f` vs. `t`

- **Compiled statement (`Justification.tex`, lines 129–145)**: Under Assumption 1, bounded control set $\mathcal{U}$, and $t_f > 0$, Theorem 2 prints
  \[
    \sup_{t \in [0, t_f]} \|\bm{m}(t) - m(t)\|^2 + \sup_{t \in [0, t_f]} \|\bm{P}(t) - P(t)\| \le C \int_0^t \|P(s)\|\,\mathrm{d}s.
  \]
- **Note**: The variable $t$ is bound inside the suprema on the left-hand side and is unbound on the right-hand side; the intended upper integration limit is the horizon $t_f$, matching Proposition 1 (`Justification.tex`, line 46) and Corollary 3 (`Justification.tex`, line 168). Interpreting $t$ universally on $[0, t_f]$ and evaluating at $t = 0$ forces the right-hand side $C \int_0^0 \|P(s)\|\,\mathrm{d}s$ to vanish, whereas the left-hand side can be strictly positive.
- **Counterexample (`Papers/arxiv-2303.01288/BoundedEstimates.lean`)**: `Papers.arxiv_2303_01288.not_literal_theo_estimate_at_zero` constructs a 1D filtered probability space with $f(x, u) = \sin(\pi x)$, $g(x, u) = 0$, bounded control set $\mathcal{U} = \{0\}$, $t_f = 1$, and symmetric Rademacher initial state $x^0 = \pm 1$ ($\bm{m}(0) = 0$, $\bm{P}(0) = 1$). Assumption 1 holds with constant modulus $\varphi(r) = \pi$, the true process is constant ($x_t \equiv x^0$, $\bm{P}(t) \equiv 1$), the statistical linearization covariance is $P(t) = e^{2\pi t}$, and at $t = 0$ the right-hand side is $0$ while $\sup_{t \in [0, 1]} \|\bm{P}(t) - P(t)\| \ge e^{2\pi} - 1 > 0$.
- **Amended formulation (`Papers/arxiv-2303.01288/BoundedEstimates.lean`)**: `Papers.arxiv_2303_01288.exists_const_bound_statLin_error_of_bounded` proves Theorem 2 with upper integration limit $t_f$:
  \[
    \sup_{t \in [0, t_f]} \|\bm{m}(t) - m(t)\|^2 + \sup_{t \in [0, t_f]} \|\bm{P}(t) - P(t)\| \le C \int_0^{t_f} \|P(s)\|\,\mathrm{d}s.
  \]

---

### 2. Section 3.2 Note after Assumption 2 (`Justification.tex`, lines 204 and 259): Euclidean Modulus $\varphi(r) = \sqrt{k}\,L r$ vs. $\varphi(r) = L r$

- **Compiled statement (`Justification.tex`, lines 189–204)**: Assumption 2 considers a control-linear drift $f(x, u) = \sum_{i=1}^k u_i f_i(x)$ on $\mathbb{R}^n \times \mathbb{R}^k$ with $\|D_x f_i(x)\| \le L$ for every $i \in \{1, \dots, k\}$ and $x \in \mathbb{R}^n$. Line 204 states that Assumption 2 implies Assumption 1 ($\|D_x f(x, u)\| \le \varphi(\|u\|)$) with modulus $\varphi(r) = L r$.
- **Note**: When $\mathbb{R}^n$ and $\mathbb{R}^k$ carry the standard Euclidean $\ell^2$ norm and $D_x f$ carries the induced operator norm, triangle inequality and Cauchy–Schwarz yield the sharp bound
  \[
    \Big\|\sum_{i=1}^k u_i D_x f_i(x)\Big\| \le L \sum_{i=1}^k |u_i| \le \sqrt{k}\,L\,\|u\|,
  \]
  so for $k \ge 2$ the unscaled modulus $\varphi(r) = L r$ omits the factor $\sqrt{k}$ (unless the $\ell^1$ norm is used on the control space $\mathbb{R}^k$).
- **Counterexample (`Papers/arxiv-2303.01288/Controllability.lean`)**: `Papers.arxiv_2303_01288.not_literal_controlLinear_modulus_without_sqrt_k` sets $n = 1$, $k = 2$, $d = 1$, $L = 1$, $g \equiv 0$, and $f_1(x) = f_2(x) = 2 + \sin x$, verifying every clause of Assumption 2 (`IsControlLinearBracketGenerating`), whereas at $x = 0$ and $u = (1, 1)$ we have $\|D_x f(0, u)\| = 2 > \sqrt{2} = 1 \cdot \|u\|$.
- **Amended formulation (`Papers/arxiv-2303.01288/Controllability.lean`)**: `Papers.arxiv_2303_01288.IsControlLinearBracketGenerating.isUniformDerivativeBounded` proves Assumption 1 with the sharp Euclidean modulus $\varphi(r) = \sqrt{k}\,L r$ (with $k = 1$ specialization `isUniformDerivativeBounded_fin_one`), and Proposition 4 is proved both for $\varphi(r) = \sqrt{k}\,L r$ (`exists_approxAdmissible_steering`) and for $\varphi(r) = L r$ (`exists_approxAdmissible_steering_literal_modulus`).

---

### 3. Section 4.3.2, Thrust-Norm Chance Constraint and Problem 6 (`Application.tex`, lines 263 and 291–293): Signed vs. Norm Event and Marginal vs. Joint Quantile Level

- **Compiled statement (`Application.tex`, lines 261–297)**: For the partial-feedback law $u_{FB}(x, \nu) = (\rho + K_n \overline{x}) u_r(\theta + K_\theta \overline{x})$ where $\|u_r(\cdot)\| = 1$ (`Application.tex`, lines 148–158), the chance-constraint equation (`Application.tex`, line 263) writes
  \[
    \Pr\big(\|u_{FB}(x_t, \nu)\| \in [u_{\min}, u_{\max}]\big) = \Pr\big((\rho + K_n \overline{x}_t) \in [u_{\min}, u_{\max}]\big) \ge p,
  \]
  and Problem 6 (`Application.tex`, lines 291–293) transforms this into the two statistical-linearization state inequalities
  \[
    u_{\max} - (\rho(t) + K_n(t)\overline{m}(t)) \ge \Psi^{-1}(p)\sqrt{K_n(t)\overline{P}(t)K_n(t)^\top}, \qquad
    (\rho(t) + K_n(t)\overline{m}(t)) - u_{\min} \ge \Psi^{-1}(p)\sqrt{K_n(t)\overline{P}(t)K_n(t)^\top}.
  \]
- **Discrepancies**:
  1. **Signed radial command vs. Euclidean norm**: Because $\|u_{FB}(x, \nu)\| = |\rho + K_n \overline{x}|$, whenever $0 < u_{\min} < u_{\max}$ the norm event $\{|\rho + K_n \overline{x}| \in [u_{\min}, u_{\max}]\}$ is the disjoint union $[\,u_{\min}, u_{\max}\,] \cup [\,-u_{\max}, -u_{\min}\,]$. Hence $\Pr(\rho + K_n \overline{x}_t \in [u_{\min}, u_{\max}])$ is a conservative lower bound for $\Pr(\|u_{FB}(x_t, \nu)\| \in [u_{\min}, u_{\max}])$, and strict inequality holds for every non-degenerate Gaussian law on $\rho + K_n \overline{x}_t$.
  2. **Marginal half-space quantiles vs. two-sided interval probability**: Under a Gaussian law $\rho + K_n \overline{x}_t \sim \mathcal{N}(\rho + K_n \overline{m}(t),\, K_n \overline{P}(t) K_n^\top)$, the two Problem 6 inequalities at quantile $\Psi^{-1}(p)$ are equivalent to the two separate one-sided bounds $\Pr(\rho + K_n \overline{x}_t \le u_{\max}) \ge p$ and $\Pr(\rho + K_n \overline{x}_t \ge u_{\min}) \ge p$. For $p \in (1/2, 1)$, when both inequalities hold with equality, the signed interval probability equals $2p - 1 < p$ (e.g., $0.98 < 0.99$ at $p = 0.99$), and the thrust-norm probability can also be strictly less than $p$.
- **Counterexamples (`Papers/arxiv-2303.01288/ActuatorLimits.lean`)**:
  - `Papers.arxiv_2303_01288.prob_feedbackRadialAmp_lt_prob_norm_feedbackLaw_of_gaussian` and `Papers.arxiv_2303_01288.not_eq_prob_norm_feedbackLaw_signed` prove strict inequality between the signed and norm probabilities at the Table 1 thrust bounds $u_{\min} = 1/5$, $u_{\max} = 4/5$.
  - `Papers.arxiv_2303_01288.not_joint_interval_prob_ge_p_from_two_marginal_constraints` constructs for every $p \in (1/2, 1)$ a 5D Gaussian state $(x_t, m, P, \nu)$ satisfying both Problem 6 constraints with equality at $u_{\min} = 1/5$, $u_{\max} = 4/5$, while $\Pr(\rho + K_n \overline{x}_t \in [1/5, 4/5]) = 2p - 1 < p$ and $\Pr(\|u_{FB}(x_t, \nu)\| \in [1/5, 4/5]) < p$.
- **Amended guarantees (`Papers/arxiv-2303.01288/ActuatorLimits.lean`)**:
  - `Papers.arxiv_2303_01288.prob_feedbackRadialAmp_mem_Icc_le_prob_norm_feedbackLaw` proves the conservative domination $\Pr(\rho + K_n \overline{x} \in [u_{\min}, u_{\max}]) \le \Pr(\|u_{FB}(x, \nu)\| \in [u_{\min}, u_{\max}])$ whenever $0 \le u_{\min}$.
  - `Papers.arxiv_2303_01288.chanceStateConstraints_at_iff_marginal_probs` and `Papers.arxiv_2303_01288.prob_norm_feedbackLaw_ge_two_mul_sub_one` prove that Problem 6 as stated characterizes the two marginal tail bounds $\ge p$ and guarantees joint signed and norm probabilities $\ge 2p - 1$.
  - `Papers.arxiv_2303_01288.prob_norm_feedbackLaw_ge_of_bonferroni_quantile` proves that replacing $\Psi^{-1}(p)$ by the Bonferroni quantile $\Psi^{-1}((1 + p)/2)$ guarantees both $\Pr(\rho + K_n \overline{x}_t \in [u_{\min}, u_{\max}]) \ge p$ and $\Pr(\|u_{FB}(x_t, \nu)\| \in [u_{\min}, u_{\max}]) \ge p$.

## Source & Attribution

- **Title**: *Statistical Linearization for Robust Motion Planning*
- **Author(s)**: Clara Leparoux, Riccardo Bonalli, Bruno Hérissé, Frédéric Jean
- **Copyright**: Copyright © 2023 Clara Leparoux, Riccardo Bonalli, Bruno Hérissé, Frédéric Jean (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.01288 (`arXiv:2303.01288v1`, 2023-03-02); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations in `Papers/arxiv-2303.01288/` live inside `namespace Papers.arxiv_2303_01288` and are verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero external axiomatic pillars, and zero unproved conjecture hypotheses.

- **Formalized content**: Every compiled mathematical definition, optimal control problem formulation (Problems 1–6), standing assumption (Assumption `(H)`, Assumption 1, Assumption 2), lemma, proposition, theorem, corollary (Proposition 1, Theorem 2, Corollary 3, Proposition 4, Lemma 5), analytical remark (Remarks 1–6), physical benchmark parameter set (Table 1 in `plots/params.tex`, including $g = \mathrm{diag}(0, 0, 100, 10, 0)\,\mathrm{N}$ and mass-divided dispersion $g = \sigma / \mu$), and smooth saturation family (Figure 1 in `plots/plotAprox.tex`) across Sections 1–5 of `arXiv:2303.01288v1`.
- **Empirical simulation plots (Section 4.4, Figures 2–5)**: Section 4.4 illustrates discretized numerical trajectories computed externally on a 150-node grid via CasADi and IPOPT. All mathematical objects introduced in Section 4.4 — the gain-regularized closed-loop cost functional (`Application.tex`, line 345), the Table 1 physical parameters and covariance penalties, non-degenerate feasible trajectory witnesses for Problems 4–6 (`exists_poweredDescentDirectFeasible_witness`, `exists_saturatedFeedbackFeasible_witness`, `exists_chanceConstrainedFeedbackFeasible_witness`), and full statistical-linearization accessibility rank — are formalized; the numerical solver trajectory plots themselves are empirical illustrations rather than mathematical theorems.
- **Matrix norm convention**: We equip real matrices with the Euclidean operator (spectral) norm `Matrix.Norms.L2Operator`, matching the operator-norm Fréchet derivative bounds in Assumptions 1 and 2. For positive-semidefinite matrices $P \in \mathrm{Sym}_+(\mathbb{R}^n)$, `l2_opNorm_le_trace_of_posSemidef` and `trace_le_card_mul_l2_opNorm_of_posSemidef` establish $\|P\| \le \mathrm{tr}(P) \le n\,\|P\|$; the dimensional factor $n$ in `Justification.tex` (line 103) is absorbed into the dimension-dependent monotone multiplier $\alpha_n$ of Proposition 1 (`statLinErrorMultiplier`).

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2303_01288/` | Top-level umbrella re-exporting all ten modules of `Papers.arxiv_2303_01288`. |
| `Papers/arxiv-2303.01288/Formulation.lean` | Section 2: admissible $L^2$ open-loop controls, spatial Jacobian `spatialJacobian`, Euclidean mean `meanVec` and covariance `covMat`, PSD spectral-norm vs. trace bounds, deterministic motion planning (Problem 1), and multi-Brownian Itô stochastic open-loop optimal control (Problem 2). |
| `Papers/arxiv-2303.01288/StatLin.lean` | Section 2 (Problem 3): statistical linearization ODEs `IsStatLinTrajectory`, mean decoupling and Remark 1 (`IsStatLinTrajectory.eqOn_detTrajectory`), quadratic state-cost Assumption `(H)`, exact expectation decompositions, Problem 3 (`statLinCost`, `IsStatLinFeasible`, `IsStatLinOptimal`), and exactness for affine-linear stochastic systems (`stochRobustCost_eq_statLinCost_of_affine`, `exists_affine_statLin_exact_fin_two`). |
| `Papers/arxiv-2303.01288/ErrorEstimates.lean` | Section 3.1 (Assumption 1): uniform-in-state derivative bound and state-independent dispersion `IsUniformDerivativeBounded` (Assumption 1), Bochner integrability, and exact Itô mean and covariance difference integral equations (`trueMean_sub_eq`, `trueCov_sub_eq_of_stateIndependent_dispersion`). |
| `Papers/arxiv-2303.01288/ApproxBounds.lean` | Section 3.1 (Proposition 1): weighted Grönwall inequality `weighted_gronwall_le`, mean error bound `norm_trueMean_sub_le_mBound`, covariance error bound `norm_trueCov_sub_le_PBound`, and Proposition 1 (`statLinError_le_statLinErrorMultiplier_mul`, `exists_monotone_bound_statLin_error`). |
| `Papers/arxiv-2303.01288/BoundedEstimates.lean` | Sections 3.1–3.2 (Theorem 2, Corollary 3): trajectory uniqueness under Assumption 1, Theorem 2 (`exists_const_bound_statLin_error_of_bounded`, repaired upper-limit bound plus counterexample `not_literal_theo_estimate_at_zero`), approximation constraint set `approxAdmissibleSet`, and Corollary 3 (`statLin_error_le_of_mem_approxAdmissibleSet`). |
| `Papers/arxiv-2303.01288/Controllability.lean` | Section 3.2: control-linear drift and bracket-generating Assumption 2 (`IsControlLinearBracketGenerating`), sharp Cauchy–Schwarz modulus $\varphi(r) = \sqrt{k}\,L r$ plus $k = 2$ counterexample, linear matrix propagator `IsLinearMatrixPropagator` and Lyapunov variation-of-parameters formula, time-rescaled steering `timeRescaledControl`, Proposition 4 (`exists_approxAdmissible_steering`, `exists_approxAdmissible_steering_literal_modulus`), Remark 3 (`exists_approxAdmissible_steering_zero_cov`), end-to-end stochastic $\varepsilon$-steering (`exists_stochastic_eps_steering`), and step-two Heisenberg witness. |
| `Papers/arxiv-2303.01288/PoweredDescent.lean` | Sections 4.1, 4.2, 4.3.1, and 4.4: 5D planar powered-descent state/covariance projections, unperturbed drift `poweredDescentDrift`, thrust annulus `thrustAnnulus`, dispersion `poweredDescentDispersion` and `poweredDescentMassDispersion`, Problem 4 (`IsPoweredDescentDirectFeasible`, `IsPoweredDescentDirectOptimal`), polar partial-feedback law `feedbackLaw`, closed-loop drift `poweredDescentFeedbackDrift`, gain-regularized cost `regularizedFeedbackCost`, Table 1 parameters (including `tableOneDispersionDiag` and `tableOneMassDispersion`), and Problem 4 trajectory witness `exists_poweredDescentDirectFeasible_witness`. |
| `Papers/arxiv-2303.01288/LauncherAccessibility.lean` | Sections 4.2 and 4.3.1: right-nested bracket closure `derivedBracketSet`, zero-time accessibility Lie space `accessibilityLieSpace`, lifted symmetric-Jacobian rank condition `SatisfiesStatLinRankCondition` (on canonical `Matrix.symmMatrixSubmodule`), Lemma 5 (`finrank_statLinAccessibilitySubspace_poweredDescent_le_nine`, `not_satisfiesStatLinRankCondition_poweredDescent`), Remark 4 (`finrank_unperturbedAccessibilitySubspace_poweredDescent_thrustAnnulus`), and full rank `20` under partial feedback (`finrank_statLinAccessibilitySubspace_poweredDescentFeedback`, `satisfiesStatLinRankCondition_poweredDescentFeedback`, `tableOne_accessibility_summary`). |
| `Papers/arxiv-2303.01288/ActuatorLimits.lean` | Section 4.3.2 and Figure 1: exact clamp saturation `exactSaturation`, smooth square-root approximation `smoothSaturation` ($C^\infty$ regularity, strict monotonicity, $|\varepsilon|/2$ uniform error bound), Problem 5 (`IsSaturatedFeedbackFeasible`, `IsSaturatedFeedbackOptimal`), Remark 5, Gaussian half-space chance-constraint equivalence `gaussian_halfspace_chance_constraint_iff` using canonical `ProbabilityTheory.cdf` and `ProbabilityTheory.stdNormalQuantile`, Problem 6 (`IsChanceConstrainedFeedbackFeasible`, `IsChanceConstrainedFeedbackOptimal`), Remark 6, and probability bounds and counterexamples for the thrust-norm chance constraint. |
| `Papers/arxiv-2303.01288/ClosedLoopWitnesses.lean` | Non-degenerate feasible trajectory witnesses (`tf = 1`, `P₀ = 1 ≠ 0`, `m 1 ∈ landingTargetSet`) for Problem 5 (`exists_saturatedFeedbackFeasible_witness`) and Problem 6 (`exists_chanceConstrainedFeedbackFeasible_witness` with `K_n ≠ 0` and positive initial variance). |
| `PaperLib/Geometry/SubRiemannian/EuclideanChowRashevskii.lean` | Reusable sub-Riemannian / geometric control prerequisite: Hörmander bracket-generating condition, global diffeomorphism flows, Sussmann's Euclidean orbit openness theorem, the global Chow–Rashevskii theorem on `EuclideanSpace ℝ (Fin n)`, and unit-interval constant-norm $L^2$ control steering (`VectorField.exists_const_norm_control_steering_of_finrank_pos`). |

## Source Correspondence Summary

| Paper Item (`arXiv:2303.01288v1`) | Principal Lean Declarations (`namespace Papers.arxiv_2303_01288`) |
|:--- |:--- |
| Problem 1 (Section 2) | `IsAdmissibleControl`, `IsDetTrajectory`, `detCost`, `IsDetFeasible`, `IsDetOptimal` |
| Problem 2 (Section 2) | `IsControlledSDESolution`, `trueMean`, `trueCov`, `stochRobustCost`, `IsStochFeasible`, `IsStochOptimal` |
| Assumption `(H)` & expectation identities (Section 2) | `IsQuadraticStateCost`, `IsQuadraticRunningCost`, `expected_detCost_eq_of_quadratic`, `stochRobustCost_eq_of_quadratic` |
| Problem 3 & Remark 1 (Section 2) | `statLinCovDrift`, `IsStatLinTrajectory`, `IsStatLinTrajectory.eqOn_detTrajectory`, `statLinCost`, `IsStatLinFeasible`, `IsStatLinOptimal` |
| Assumption 1 & moment error identities (Section 3.1) | `IsUniformDerivativeBounded`, `trueMean_sub_eq`, `trueCov_sub_eq_of_stateIndependent_dispersion` |
| Proposition 1 (Section 3.1) | `norm_trueMean_sub_le_mBound`, `norm_trueCov_sub_le_PBound`, `statLinErrorMultiplier`, `statLinError_le_statLinErrorMultiplier_mul`, `exists_monotone_bound_statLin_error` |
| Theorem 2 (Section 3.1) | `exists_const_bound_statLin_error_of_bounded`, `not_literal_theo_estimate_at_zero` |
| Corollary 3 (Section 3.2) | `approxAdmissibleSet`, `statLin_error_le_of_mem_approxAdmissibleSet` |
| Assumption 2 (Section 3.2) | `controlLinearDrift`, `IsControlLinearBracketGenerating`, `IsControlLinearBracketGenerating.isUniformDerivativeBounded`, `not_literal_controlLinear_modulus_without_sqrt_k` |
| Proposition 4 & Remark 3 (Section 3.2) | `IsLinearMatrixPropagator`, `IsStatLinTrajectory.cov_eq_propagator`, `timeRescaledControl`, `exists_approxAdmissible_steering`, `exists_approxAdmissible_steering_zero_cov`, `exists_stochastic_eps_steering` |
| Problem 4 (Sections 4.1–4.2) | `poweredDescentDrift`, `thrustAnnulus`, `landingTargetSet`, `fuelTerminalCost`, `poweredDescentDispersion`, `poweredDescentMassDispersion`, `IsPoweredDescentDirectFeasible`, `IsPoweredDescentDirectOptimal`, `exists_poweredDescentDirectFeasible_witness` |
| Lemma 5 & Remark 4 (Section 4.2) | `accessibilityLieSpace`, `SatisfiesStatLinRankCondition`, `finrank_statLinAccessibilitySubspace_poweredDescent_le_nine`, `not_satisfiesStatLinRankCondition_poweredDescent`, `finrank_unperturbedAccessibilitySubspace_poweredDescent_thrustAnnulus` |
| Section 4.3.1 Partial Feedback | `polarUnitVec`, `feedbackLaw`, `poweredDescentFeedbackDrift`, `finrank_statLinAccessibilitySubspace_poweredDescentFeedback`, `satisfiesStatLinRankCondition_poweredDescentFeedback` |
| Problem 5, Figure 1 & Remark 5 (Section 4.3.2) | `exactSaturation`, `smoothSaturation`, `abs_smoothSaturation_sub_exactSaturation_le`, `tendstoUniformly_smoothSaturation`, `poweredDescentSaturatedFeedbackDrift`, `IsSaturatedFeedbackFeasible`, `IsSaturatedFeedbackOptimal`, `exists_saturatedFeedbackFeasible_witness` |
| Problem 6 & Remark 6 (Section 4.3.2) | `ProbabilityTheory.cdf`, `ProbabilityTheory.stdNormalQuantile`, `gaussian_halfspace_chance_constraint_iff`, `SatisfiesFeedbackChanceStateConstraints`, `IsChanceConstrainedFeedbackFeasible`, `IsChanceConstrainedFeedbackOptimal`, `prob_norm_feedbackLaw_ge_two_mul_sub_one`, `prob_norm_feedbackLaw_ge_of_bonferroni_quantile`, `exists_chanceConstrainedFeedbackFeasible_witness` |
| Section 4.4 Cost & Table 1 | `regularizedFeedbackCost`, `tableOneSigmaY`, `tableOneSigmaZ`, `tableOneDispersionDiag`, `tableOneMassDispersion`, `tableOne_params_valid`, `tableOne_matrices_posSemidef`, `tableOne_accessibility_summary`, `tableOne_initial_chanceStateConstraints_strict` |
