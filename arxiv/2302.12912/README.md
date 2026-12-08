# A Generalized Conditional Gradient Method for Multiobjective Composite Optimization Problems (`arXiv:2302.12912v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of the multiobjective composite conditional gradient (Frank–Wolfe) algorithm and convergence/complexity theory from `arXiv:2302.12912v1`, proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms.

## Formalization Notes

The notes below record all statement discrepancies, tacit domain/regularity hypotheses, proof-step gaps, and boundary repairs identified while formalizing P. B. Assunção, O. P. Ferreira, and L. F. Prudente, *A generalized conditional gradient method for multiobjective composite optimization problems* (`arXiv:2302.12912v1`, compiled TeX source `CondGradMethMutiOptSumTwo13Fev2023.tex`). All counterexamples and amended theorems compile strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Polyak Quadratic Recurrence Index Shift (`arXiv:2302.12912v1`, Lemma 3, Section 2)

- **Source statement (`arXiv:2302.12912v1`)**: Lemma 3 (citing Polyak, *Introduction to Optimization*, 1987, Lemma 6) assumes `(a_k)_{k ∈ ℕ}` is nonnegative and satisfies `Γ a_k^2 ≤ a_k - a_{k+1}` for `k = 1, ..., ℓ` (with `Γ > 0`), and concludes `a_ℓ ≤ a_0 / (1 + ℓ Γ a_0) < 1 / (Γ ℓ)`.
- **Discrepancy & counterexample**: Starting the recurrence at `k = 1` instead of `k = 0` omits the first step `Γ a_0^2 ≤ a_0 - a_1` (and tacitly assumes `ℓ ≥ 1` so `Γ ℓ ≠ 0`). With `a_0 = 1/2`, `a_1 = 1`, `a_k = 0` for `k ≥ 2`, `Γ = 1`, and `ℓ = 1`, the recurrence holds for `k ∈ {1, ..., ℓ}`, yet `a_1 = 1 > (1/2)/(1 + 1/2) = 1/3` and `a_1 = 1 ≮ 1/(1 · 1)`.
- **Formalization & repair**: [polyak_rate_counterexample](Papers/arxiv_2302_12912/Preliminaries.lean#L643-L657) refutes the `k ∈ {1, ..., ℓ}` hypothesis, and [polyak_quadratic_recurrence](Papers/arxiv_2302_12912/Preliminaries.lean#L662-L705) proves the amended statement for `1 ≤ ℓ` and `∀ k < ℓ` (i.e., `k = 0, ..., ℓ - 1`), matching the application in Remark 2.

---

### 2. Standing Assumptions `(A1)` and `(A3)` and Remark 1 (`arXiv:2302.12912v1`, Section 3; Section 4)

- **Source statements (`arXiv:2302.12912v1`)**:
  - `(A1)` states differentiability of `h_j`, while Section 1 and Section 4 (e.g., the definition of `ρ` in Eq. (4.15) and upper semicontinuity of `θ` in Lemma 5(iii)) invoke continuity of `∇h_j`.
  - `(A3)` states that `dom(G)` is convex and compact without explicitly stating nonemptiness, while `Ω > 0` (Eq. (3.1)) and `p(x) ∈ dom(G)` require `dom(G)` to be nonempty (and `Ω > 0` even when `diam(dom(G)) = 0`).
  - Remark 1 takes `G` to be the indicator of `C` without restating that `C` is nonempty, convex, and compact under `(A2)`–`(A3)`.
- **Formalization**: [HasDiffSmoothPart](Papers/arxiv_2302_12912/CompositeProblem.lean#L163-L166) models continuous differentiability (`ContDiff ℝ 1`, `C¹`); [HasConvexCompactDom](Papers/arxiv_2302_12912/CompositeProblem.lean#L176-L181) includes `nonempty` alongside convexity and compactness; [DiamBound](Papers/arxiv_2302_12912/CompositeProblem.lean#L399-L403) requires `0 < Ω` and `Metric.diam (vecEffDom G) ≤ Ω`; and [indicatorVec_assumptions](Papers/arxiv_2302_12912/ArmijoStep.lean#L204-L212) states nonemptiness, convexity, and compactness of `C` explicitly.
- **Cross-reference note**: In Lemma 2, the source text refers to Problem (1.1) rather than Problem (2.1); [isWeaklyParetoOptimal_of_isParetoCritical](Papers/arxiv_2302_12912/Preliminaries.lean#L612-L631) holds at full Problem (2.1) generality.

---

### 3. Continuity vs. Lower Semicontinuity in Theorem 8 (`arXiv:2302.12912v1`, Section 4.1)

- **Source statement (`arXiv:2302.12912v1`)**: Theorem 8 asserts under `(A1)`–`(A3)` that every limit point of an Armijo sequence `(x^k)` is Pareto critical. In the proof, the authors state *"Moreover, since `F` is continuous, we have `lim_{k ∈ 𝕂} F(x^k) = F(\bar{x})`"* and deduce `lim_{k → ∞} (F(x^k) - F(x^{k+1})) = 0`.
- **Discrepancy & counterexample**: Assumptions `(A1)`–`(A3)` only ensure lower semicontinuity of `G` (and hence `F`) on compact `dom(G)`, not continuity on `dom(G)`. [not_continuousOn_of_properConvexLsc_compact](Papers/arxiv_2302_12912/ArmijoConvergence.lean#L318-L484) constructs an explicit 2D proper convex lower semicontinuous function `G(x) = sup_{a ∈ ℝ} (2a x₀ - a² x₁)` on the compact convex set `{(x₀, x₁) | x₀² ≤ x₁ ≤ 1}` satisfying `(A1)`–`(A3)` that is discontinuous on `dom(G)` at `(0, 0)` (equal to `1` along `(1/(k+1), 1/(k+1)²) → (0, 0)` while `0` at `(0, 0)`).
- **Formalization & repair**: Theorem 8 remains true under `(A1)`–`(A3)`: [ArmijoConvergence.lean](Papers/arxiv_2302_12912/ArmijoConvergence.lean#L165-L307) proves [armijo_subseq_limit_isParetoCritical](Papers/arxiv_2302_12912/ArmijoConvergence.lean#L165-L290) and [armijo_clusterPt_isParetoCritical](Papers/arxiv_2302_12912/ArmijoConvergence.lean#L293-L307) directly from coordinatewise monotonicity of `(f_j(x^k))` together with boundedness below from lower semicontinuity on compact `dom(G)`.

---

### 4. Missing Parameter Quantifiers in Lemma 9, Theorem 10(ii), and Proposition 15(ii) (`arXiv:2302.12912v1`, Sections 4.1–4.2)

- **Source statements (`arXiv:2302.12912v1`)**:
  - Lemma 9: writes `λ_k ≥ γ |θ(x^k)| > 0, for all ∈ ℕ` (omitting the index variable `k ∈ ℕ`).
  - Theorem 10(ii) and Proposition 15(ii): take `min { |θ(x^k)| | k = 0, 1, ..., N - 1 }` over `N ∈ ℕ` (and Eq. (4.25) in the proof of Proposition 15 writes strict `0 < min ...`).
- **Formalization & notes**: The index range `{0, ..., N - 1}` requires `1 ≤ N` (`N ∈ ℕ*`). Both [armijo_inf_abs_gapFun_le](Papers/arxiv_2302_12912/ArmijoConvergence.lean#L711-L735) and [min_abs_gapFun_le_of_isAdaptiveRun](Papers/arxiv_2302_12912/AdaptiveConvergence.lean#L122-L170) take `{N : ℕ} (hN : 1 ≤ N)`. In Proposition 15(ii), `min(...) ≥ 0` holds unconditionally along every infinite run.

---

### 5. Function-Evaluation Bound in Theorem 13 (`arXiv:2302.12912v1`, Section 4.1)

- **Source statement (`arXiv:2302.12912v1`)**: For any `ε > 0`, Theorem 13 states that Algorithm 1 generates a point `x^k` with `|θ(x^k)| ≤ ε` performing at most
  `m * ((1 + ln(γ ε) / ln(ω₂)) * ((f_{j*}(x^0) - f_{j*}^{inf}) / (ζ γ)) * (1 / ε^2) + 1)`
  evaluations of `f_1, ..., f_m`.
- **Discrepancy & counterexample**: Whenever `γ ε > 1 / ω₂` (so `ln(γ ε) / ln(ω₂) < -1` since `0 < ω₂ < 1`), the factor `1 + ln(γ ε) / ln(ω₂)` is strictly negative, making the entire claimed upper bound strictly negative when `|θ(x^0)| ≤ ε` and `f_{j*}(x^0) > f_{j*}^{inf}` (whereas at `k = 0` the method performs `m` initial evaluations).
- **Counterexample and formalization**: [th_cbas_counterexample](Papers/arxiv_2302_12912/ArmijoComplexity.lean#L415-L614) constructs a 1D two-objective indicator-constrained instance with `ζ = 1/2`, `ω₁ = 1/4`, `ω₂ = 1/2`, `Ω = 2`, `γ = 1/32`, and `ε = 128` (`γ ε = 4 > 2 = 1/ω₂`) where `|θ(x^0)| ≤ ε` and the unguarded source bound is strictly negative while `armijoFunEvals 2 innerSteps 0 = 2 > 0`. [armijoFunEvals_le_of_le_inv](Papers/arxiv_2302_12912/ArmijoComplexity.lean#L155-L181) proves the literal formula under `γ * ε ≤ 1 / ω₂`, and [armijoFunEvals_le_max](Papers/arxiv_2302_12912/ArmijoComplexity.lean#L186-L206) / [armijoEvalComplexity_repaired](Papers/arxiv_2302_12912/ArmijoComplexity.lean#L211-L246) prove the unconditional bound using `max 1 (1 + ln(γ ε) / ln(ω₂))` along with `=O(|ln ε| ε⁻²)` asymptotics ([armijoFunBound_isBigO](Papers/arxiv_2302_12912/ArmijoComplexity.lean#L266-L280)).

---

### 6. Standing Hypotheses in Remark 2 and Eq. (4.19) (`arXiv:2302.12912v1`, Section 4.1)

- **Source statement (`arXiv:2302.12912v1`)**: Remark 2 writes *"Assume that `F` satisfies `(A4)`–`(A6)`"* and states the inequality `min_j (f_j(x^k) - f_j(x^*)) ≤ 1 / (ζ γ k)` in Eq. (4.19) for `k ∈ ℕ*`.
- **Formalization note**: Standing assumptions `(A1)`–`(A3)` remain active alongside `(A4)`–`(A6)` (as `γ` and `θ` rely on `(A1)`–`(A3)`). [armijo_convex_min_sub_le](Papers/arxiv_2302_12912/ArmijoComplexity.lean#L628-L680) formalizes Eq. (4.19) for all `1 ≤ k` under `(A1)`–`(A6)` via [polyak_quadratic_recurrence](Papers/arxiv_2302_12912/Preliminaries.lean#L662-L705).

---

### 7. Proof Gap in Theorem 17 and `k = 0` Boundary in Remark 3 / Eq. (4.29) (`arXiv:2302.12912v1`, Section 4.2)

- **Source statements (`arXiv:2302.12912v1`)**:
  - In the proof of Theorem 17, under `(A5)`–`(A6)` and `lim_{k → ∞} F(x^k) = F(x^*)` for both adaptive and diminishing step sizes, the source asserts `0 ≥ f_j(x^*) - f_j(x^k)` (`F(x^*) ⪯ F(x^k)`) for all `k ∈ ℕ`.
  - In Remark 3, the bound `min_j (f_j(x^k) - f_j(x^*)) ≤ 2 L Ω^2 / k` in Eq. (4.29) is stated for all `k ∈ ℕ` (`k = 0` included, whereas Lemma 4(i), citing Beck 2017 Lemma 13.13, holds for `k ∈ ℕ*`).
- **Discrepancies & counterexamples**:
  - For diminishing step sizes `λ_k = 2 / (k + 2)`, `(f_j(x^k))` need not be monotone nonincreasing, so `lim_{k → ∞} F(x^k) = F(x^*)` does not imply `F(x^*) ⪯ F(x^k)`. [diminishing_limit_le_counterexample](Papers/arxiv_2302_12912/DiminishingCounterexample.lean#L442-L469) exhibits a concrete 2D convex smooth box-constrained problem on `[-1, 1]^2` (`H(x) = ((1/2)(x₀ + 1/2)² + (1/10) x₁², (1/2)(x₀ - 1/2)² + (1/10) x₁²)`) with a diminishing run converging to `x^* = (1/3, 0)` where `f₀(x^1) = 9/40 < 25/72 = f₀(x^*)`.
  - On the same trajectory at `k = 0`, [remark_three_zero_counterexample](Papers/arxiv_2302_12912/DiminishingCounterexample.lean#L475-L511) shows `min_j (f_j(x^0) - f_j(x^*)) = 19/90 > 0`, confirming that Eq. (4.29) in Remark 3 requires `1 ≤ k` (`k ∈ ℕ*`).
- **Formalization & repair**: Theorem 17 is true and proved without assuming coordinatewise monotonicity `F(x^*) ⪯ F(x^k)` in [min_abs_gapFun_le_of_tendsto](Papers/arxiv_2302_12912/ConvexRates.lean#L267-L292) via a telescoping lower tail bound on `a_k = min_j (f_j(x^k) - f_j(x^*))` and [beck_diminishing_rate_general_part_ii](Papers/arxiv_2302_12912/Preliminaries.lean#L783-L904). Likewise, Eq. (4.29) in Remark 3 is proved for all `1 ≤ k` in [min_obj_sub_le_of_tendsto](Papers/arxiv_2302_12912/ConvexRates.lean#L314-L331) without needing `F(x^k) → F(x^*)`. (Eq. (4.28) in the proof of Theorem 17 also has a typographical quantifier `∀ n ∈ ℕ` instead of `∀ k ∈ ℕ`.)

---

### 8. Section 5 Robust Regularizer and Dual Notation (`arXiv:2302.12912v1`, Eqs. (5.3)–(5.4) and Dual Subproblems, Section 5)

- **Source statements (`arXiv:2302.12912v1`)**:
  - Section 5 defines `dom(g_j) = {x ∈ ℝ^n | lb ⪯ x ⪯ ub}` prior to Eq. (5.3) without explicitly stating `lb ⪯ ub` so that `dom(G)` is nonempty (`(A3)`).
  - Prior to Eq. (5.4), the source writes *"Let `B_j ∈ ℝ^{n×n}` a nonsingular matrix and `δ > 0` be given"* (the Lean formalization only requires `0 ≤ δ` together with `IsUnit (B j).det` and `∀ i, lb i ≤ ub i`).
  - In the Section 5 dual LP and QP subproblem formulations (for the Generalized Conditional Gradient and Proximal Gradient methods), the source writes `⟨b_j, w⟩` omitting the index subscript `j` on `w_j`.
- **Formalization**: [hasProperConvexLscPart_robustRegVec](Papers/arxiv_2302_12912/RobustRegularizer.lean#L317-L368) and [hasConvexCompactDom_robustRegVec](Papers/arxiv_2302_12912/RobustRegularizer.lean#L371-L376) require `∀ i, lb i ≤ ub i`, `∀ j, IsUnit (B j).det`, and `0 ≤ δ`; [IsVProblem2Feasible](Papers/arxiv_2302_12912/RobustSubproblemLP.lean#L216-L223) uses the indexed dual variable `w j` in `evalgRHS δ ⬝ᵥ w j`.

## Source & Attribution

- **Title**: *A generalized conditional gradient method for multiobjective composite optimization problems*
- **Author(s)**: P. B. Assunção, O. P. Ferreira, L. F. Prudente
- **Copyright**: Copyright © 2023 P. B. Assunção, O. P. Ferreira, L. F. Prudente (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.12912 (`arXiv:2302.12912v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Axioms**: Every theorem in `Papers.arxiv_2302_12912` depends strictly on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Mathematical coverage**: All formalizable mathematical definitions, propositions, lemmas, theorems, corollaries, and remarks in Sections 2–4 (together with the Section 5 robust multiobjective regularizer on `Convex.supportFun`, `(A2)`–`(A4)` verification, and the weak/strong LP duality reformulation of the direction-finding subproblem) of `arXiv:2302.12912v1` are formalized faithfully on canonical Hilbert-space (`EuclideanSpace ℝ (Fin n)` / general complete inner-product spaces `E`) and extended-real (`EReal`) multiobjective carriers.
- **Discrepancies & repairs**: Tacit domain/regularity hypotheses, proof gaps (such as Theorem 8 invoking continuity rather than lower semicontinuity, and Theorem 17 assuming `F(x^*) ⪯ F(x^k)` under diminishing steps), and unguarded boundary cases (such as Theorem 13 when `γ ε > 1 / ω₂`, the Lemma 3 Polyak recurrence index shift, and Remark 3 / Eq. (4.29) at `k = 0`) in `arXiv:2302.12912v1` are documented with compiling counterexamples and amended statements in `## Formalization Notes`.
- **Outside mathematical scope**: Empirical Matlab benchmark tables (`Table 1`), performance/metric plots (`Figures 1–3`), and the external proximal-gradient baseline QP (cited from Tanabe–Fukuda–Yamashita 2019) in Section 5 are empirical/comparative experiment artifacts outside the formal theorem scope.
- **Non-vacuity**: `robustExample_joint_instantiation` in [RobustSubproblemLP.lean](Papers/arxiv_2302_12912/RobustSubproblemLP.lean) constructs an explicit non-degenerate 2D two-objective robust composite optimization problem jointly satisfying `(A1)`–`(A6)` and `DiamBound` together with Armijo, adaptive, and diminishing trajectories.

## Module Overview

| Module | Source section (`arXiv:2302.12912v1`) | Main content |
|:--- |:--- |:--- |
| [Preliminaries.lean](Papers/arxiv_2302_12912/Preliminaries.lean) | Section 2 | Extended-real semicontinuity, convex directional derivatives (Lemma 1), Pareto optimality/criticality (Lemma 2), repaired Polyak quadratic recurrence (Lemma 3) + `polyak_rate_counterexample`, Beck's Lemma 13.13 (Lemma 4) |
| [CompositeProblem.lean](Papers/arxiv_2302_12912/CompositeProblem.lean) | Section 3, 3.1 | Composite objective `F = H + G`, `(A1)`–`(A6)`, `DiamBound` (Eq. (3.1)), gap function `θ(x)` (Eq. (3.2)), upper semicontinuity (Lemma 5), majorization descent lemma (Lemma 6) |
| [ArmijoStep.lean](Papers/arxiv_2302_12912/ArmijoStep.lean) | Section 4 | Indicator regularizer via `VariationalAnalysis.charIndicator` (Remark 1), Armijo step existence (Proposition 7 and Eq. (4.6)), backtracking search `IsArmijoLineSearchStep`, Algorithm 1 trajectory dichotomy |
| [ArmijoConvergence.lean](Papers/arxiv_2302_12912/ArmijoConvergence.lean) | Section 4.1 | Asymptotic stationarity (Theorem 8) + `not_continuousOn_of_properConvexLsc_compact`, `armijoGamma` bound (Lemma 9 and Eq. (4.16)), `O(1/√N)` gap convergence (Theorem 10), bad-step and inner-eval bounds (Corollaries 11–12) |
| [ArmijoComplexity.lean](Papers/arxiv_2302_12912/ArmijoComplexity.lean) | Section 4.1 | Repaired `O(ε⁻²)` gradient & `O(\|ln ε\| ε⁻²)` function evaluation bounds (Theorem 13) + `th_cbas_counterexample`, convex `O(1/k)` objective rate (Remark 2 and Eq. (4.19)) |
| [StepsizeRuns.lean](Papers/arxiv_2302_12912/StepsizeRuns.lean) | Section 4, 4.2 | Adaptive (Eq. (4.4)) and diminishing (Eq. (4.5)) step sizes, bridge to `TauCeti.frankWolfeStepSize`, run constructions, adaptive descent (Lemma 14 and Eq. (4.21)) |
| [AdaptiveConvergence.lean](Papers/arxiv_2302_12912/AdaptiveConvergence.lean) | Section 4.2 | Adaptive `θ(x^k) → 0` and `O(1/√N)` complexity (Proposition 15), cluster-point Pareto criticality (Theorem 16) |
| [ConvexRates.lean](Papers/arxiv_2302_12912/ConvexRates.lean) | Section 4.2 | Convex `O(1/k)` gap and objective rates under adaptive and diminishing step sizes (Theorem 17, Remark 3 and Eq. (4.29)) |
| [DiminishingCounterexample.lean](Papers/arxiv_2302_12912/DiminishingCounterexample.lean) | Section 4.2 | Concrete 2D counterexamples `diminishing_limit_le_counterexample` (`f₀(x^1) < f₀(x^*)`) and `remark_three_zero_counterexample` (`k = 0`) |
| [RobustRegularizer.lean](Papers/arxiv_2302_12912/RobustRegularizer.lean) | Section 5 | Box domain `boxDomain`, polyhedral uncertainty set `uncertaintySet` (Eq. (5.4)), closed-form `Convex.supportFun` evaluation `supportFun_uncertaintySet_eq_sum_abs` (Eq. (5.3)), verification of `(A2)`–`(A4)` |
| [RobustSubproblemLP.lean](Papers/arxiv_2302_12912/RobustSubproblemLP.lean) | Section 5 | Weak and strong LP duality (`evalg_weak_duality`, `evalg_strong_duality`), equivalence of the direction-finding subproblem and its LP dual reformulation (`gapFun_eq_sInf_vproblem2`), joint 2D instantiation `robustExample_joint_instantiation` |
| [Papers/arxiv_2302_12912/](Papers/arxiv_2302_12912/) | Root export | Top-level module re-exporting all 11 submodules |

## Building and Checking

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2302_12912
```
