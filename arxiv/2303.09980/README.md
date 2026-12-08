# Formalization of `arXiv:2303.09980v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete, `sorry`-free Lean 4 formalization of Mikhail Karapetyants, *"A fast continuous time approach for non-smooth convex optimization using Tikhonov regularization technique"* (`arXiv:2303.09980v1`, submitted 2023-03-17), constructed strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All notes below are read against the sole submitted version `arXiv:2303.09980v1` (`A_fast_continuous_time_approach_for_non-smooth_convex_optimization_using_Tikhonov_regularization_technique.tex`). Understated, mathematical adjustments and compiling counterexamples are isolated below and in the named Lean theorems.

### 1. Missing `lim_{t → +∞} λ(t) ε(t) = 0` Hypothesis in Theorem 6 (`L683`, `L720`)

- **Compiled statement (Theorem 6, `L669–684`)**: Theorem 6 drops the condition `lim_{t → +∞} λ(t) ε(t) = 0` (Eq. (8), `L298`) and states unconditionally that if `x : [t₀, +∞) → H` is a solution of Eq. (1) with `lim_{t → +∞} E(t) / ε(t) = 0`, then `x(t)` converges strongly to `x* = proj_{argmin Φ}(0)`. In the proof (`L720`), however, convergence `x(t) → x*` is deduced via `lim_{t → +∞} ‖x_{ε(t), λ(t)} - x*‖ = 0` (Eq. (10) in Lemma 3), which depends on Eq. (8) (`lim_{t → +∞} λ(t) ε(t) = 0`). Without `λ(t) ε(t) → 0`, `x_{ε(t), λ(t)}` can stay bounded away from `x*` even when `ε(t) → 0` and `E(t) / ε(t) → 0`.
- **Lean counterexample (`Papers.arxiv_2303_09980.counterexample_theorem6_without_prod_tendsto_zero`)**: On `H = ℝ` with `Φ(z) = |z - 1|` (`minNormMinimizer Φ = 1`), `α = 2`, `β = 1`, `γ = 1`, `t₀ = 3`, `λ(t) = t`, `ε(t) = (t - 1) / t²` (which is positive, `C¹`, nonincreasing, and converges to `0`), the constant curve `x(t) ≡ 1 / 2` is a strong global solution of Eq. (1) with `x(3) = 1 / 2`, `ẋ(3) = 0` satisfying `E(t) / ε(t) ≤ t / (t - 1) · t⁻¹ → 0`, yet `x(t) ≡ 1 / 2` does not converge to `x* = 1` (indeed `λ(t) ε(t) → 1 ≠ 0` and `x_{ε(t), λ(t)} = t / (2 t - 1) → 1 / 2`).
- **Amended formalization**: `Papers.arxiv_2303_09980.tendsto_minNormMinimizer_of_lyapunovEnergy_div_eps_tendsto_zero` and `Papers.arxiv_2303_09980.convergence_and_bounds_of_lyapunovEnergy` include the explicit hypothesis `Tendsto (fun t ↦ lam t * eps t) atTop (𝓝 0)` for the strong-convergence implication, while proving all four pointwise bounds (`L670–682`) without it.

### 2. Boundary Regimes `d = 2` and `d = 1, β ≥ 1` in Section 5.1 (`L898–920`)

- **Compiled statement (`L898–920`)**: For `λ(t) = t^l` (`l ≥ 0`) and `ε(t) = 1 / t^d` (`d > 0`), Section 5.1 summarizes the polynomial Lyapunov feasibility conditions `(i)`–`(v)` as `1 ≤ d ≤ 2` and `0 ≤ l < d`. Both endpoints have stricter compatibility constraints:
  1. **`d = 2` incompatibility (`L904–906`)**: At `d = 2`, `(d / 2) t^{d/2 - 1}` is identically `1` rather than vanishing. Condition `(ii)` (`L886`) therefore forces `1 ≤ 2 γ - α + γ β / t` and `1 ≤ α - γ (a + 1) / a` for large `t`, yielding `1 ≤ 2 γ - α` and `1 < α - γ`. Summing gives `γ > 2`, whence `2 γ (α - γ) > 4 > 1`, contradicting `2 γ (α - γ) + γ / c < 1` from `(iii)` (`L888`).
  2. **`d = 1, β ≥ 1` incompatibility (`L890`, `L908`)**: At `d = 1`, condition `(iv)` simplifies to `(2 (β - 1) + γ β / √t) / t² ≤ 0`. For any `β ≥ 1` and `γ > 0`, the numerator is strictly positive for all `t > 0`, so `(iv)` holds eventually as `t → +∞` if and only if `β < 1`.
- **Lean disproofs and characterization (`Papers/arxiv_2303_09980/Conditions.lean`)**:
  - `not_eventually_polynomial_lyapunov_at_d_eq_two` refutes eventual joint satisfiability of `(ii)` and `(iii)` at `d = 2` for all `α > 0`, `β, γ : ℝ`, `a > 0`, `c > 0`.
  - `not_eventually_polynomial_condition_iv_at_d_eq_one_of_one_le_beta` proves strict positivity (and eventual failure of `≤ 0`) for `(iv)` at `d = 1` whenever `β ≥ 1` and `γ > 0`.
  - `polynomial_lyapunov_conditions_iff` establishes the exact necessary-and-sufficient regime `l < d ∧ ((1 < d ∧ d < 2) ∨ (d = 1 ∧ β < 1))` for `α > 0`, `β > 0`, `l ≥ 0`, `d > 0`.

### 3. Consolidated Proximal Displacement Exponent in Section 6.5 (`L1085`)

- **Compiled statement (`L1071`, `L1085`)**: For `1 ≤ d < 2` and `0 ≤ l < d`, the intermediate bound on `L1071` correctly gives
  `‖prox_{λ(t) Φ}(x(t)) - x(t)‖² ≤ 2 C₃ t^{l - d / 2 - 1} + t^{l - d} ‖x*‖²`,
  which is then consolidated on `L1085` as `‖prox_{λ(t) Φ}(x(t)) - x(t)‖² ≤ C₅ / t^{d / 2 + 1 - l}`. Because `d < 2` implies `l - d > l - d / 2 - 1` (equivalently `d - l < d / 2 + 1 - l`), the `t^{l - d} ‖x*‖²` term dominates whenever `x* ≠ 0`.
- **Lean counterexample (`Papers.arxiv_2303_09980.counterexample_section6_prox_rate`)**: With `H = ℝ`, `Φ(z) = |z - 1|` (`minNormMinimizer Φ = 1`), `t₀ = 1`, `α = 2`, `β = 1`, `d = 6 / 5`, `l = 23 / 20`, and `(x₀, x₁) = (1, 0)`, a global solution exists and satisfies `‖x_{ε(t), λ(t)} - 1‖ = (1 / (t^{-1/20} + 1)) · t^{-1/20}` while `‖x(t) - x_{ε(t), λ(t)}‖ = O(t^{-1/5})`, so `‖prox_{λ(t) Φ}(x(t)) - x(t)‖² ≥ (1 / 16) t^{-1/10}` for large `t`, giving a counterexample to `O(t^{-9/20})` (`d / 2 + 1 - l = 9 / 20`).
- **Amended formalization**: `polynomial_convergence_rates` proves both the exact two-term bound (`L1071`) and the true consolidated bound `‖prox_{λ(t) Φ}(x(t)) - x(t)‖² ≤ C₅ / t^{d - l}`, while `polynomial_prox_rate_of_minNormMinimizer_eq_zero` proves the `O(t^{-(d / 2 + 1 - l)})` rate when `minNormMinimizer Φ = 0`.

### 4. Borderline Case `d = 2` and Transition Value `α = 2` in Section 7 (`L1092–1189`)

- **Compiled statement (`L1092–1189`)**: Section 7 applies Theorem 5 to `ε(t) = 1 / t²`, `λ(t) = t^l` (`0 ≤ l < 2`), integrates `Γ(s) g(s)` via power-rule antiderivatives with denominator `α - γ - 1` (`L1113`), sets `γ = α / 2` (`L1151`), and states `O(1 / t²)` value convergence for all `α ≥ 2` (`L1177–1188`).
  1. **Unscaled `1 / t²` vs rescaled `κ / t²`**: As noted in Item 2, unscaled `ε(t) = 1 / t²` does not satisfy the asymptotic Theorem 5 parameter assumptions; moreover, setting `γ = α / 2` gives `2 γ (α - γ) = α² / 2`, which violates `2 γ (α - γ) < 1` for `α ≥ √2`. Rescaling to `ε(t) = κ / t²` with `κ ≥ κ₀ > 0` and choosing `γ ∈ (α / 2, α)` with `2 γ (α - γ) < 1` (Remark 2) makes `(d / dt)(1 / √ε(t)) = 1 / √κ` small enough to satisfy all Lyapunov inequalities and shifts the integrating-factor exponent to `(α - γ) √κ + 1 > 2`, yielding genuine `O(1 / t²)` value convergence for strong global solutions across every `α > 0` (`rescaled_d_eq_two_fast_value_rates`).
  2. **Logarithmic transition at `α = 2, γ = 1` in the unscaled integral bound (`L1113`, `L1177`)**: In the Section 7 integrating-factor integral itself (`ε(t) = 1 / t²`, `γ = α / 2`), `O(1 / t²)` holds for strict `α > 2` (`section7_rates_of_two_lt_alpha`), whereas at `α = 2, γ = 1` (`α - γ - 1 = 0`), the `s^{α - γ - 2}` term equals `s⁻¹`, whose integral is `log(t / t₁)` rather than a bounded power-law primitive. Consequently, when `x* ≠ 0`, the integrating-factor upper bound grows as `Θ((log t) / t²)` (`section7_log_rates_at_alpha_eq_two`) and cannot be bounded by `C₆ / t²` for any constant `C₆` (`not_O_inv_sq_section7_integral_at_alpha_eq_two`).

### 5. Minor Proof-Level Formalization Notes (No Statement Change Needed)

- **Theorem 5 proof algebra (`L502`, `L583`, `L605`, `L623`)**: Theorem 5 (`lyapunov_energy_and_gradient_estimates`) holds verbatim as stated (and without Eq. (8) or Eq. (18)). In the proof, combining `(γ / a + γ - α) (√ε / 2) ‖ẋ‖²` (`L575`) with `-(ε' / (2 ε)) ‖ẋ‖²` (`L583`) yields `-ε' / ε^{3/2} = 2 (d/dt)(1 / √ε)` rather than `(d/dt)(1 / √ε)` (`L623`). Replacing the symmetric Cauchy–Schwarz / Young step (`L511`, `L515`, `L583`) by asymmetric Young weights `a₁ = (3 / 2) a`, `a₂ = (1 / 2) a` (`a₁ + a₂ = 2 a`) and `‖ẋ + β ∇ Φ_λ(x)‖² ≤ (1 + θ) ‖ẋ‖² + (1 + θ⁻¹) β² ‖∇ Φ_λ(x)‖²` with `θ = γ / (3 a (α - γ + 1))` proves the exact Theorem 5 inequalities and `forcingTerm` formula verbatim.
- **Section 4.4 concluding display (`L854`)**: Subsection 4.4 establishes `lim_{t → +∞} λ(t) E(t) = 0` (`L824–852`), while `L854` writes `lim_{t → +∞} E(t) / λ(t) = 0`. `Papers.arxiv_2303_09980.tendsto_lam_mul_lyapunovEnergy_zero` formalizes both `λ(t) E(t) → 0` (yielding `‖prox_{λ(t) Φ}(x(t)) - x(t)‖² → 0`) and `E(t) / λ(t) → 0`.

## Source & Attribution

- **Title**: *A fast continuous time approach for non-smooth convex optimization using Tikhonov regularization technique*
- **Author(s)**: Mikhail Karapetyants
- **Copyright**: Copyright © 2023 Mikhail Karapetyants (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.09980 (`arXiv:2303.09980v1`, sole submitted version 2023-03-17); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Notes

- **Exact version and compiled source**: Formalized against the sole submitted version `arXiv:2303.09980v1` (`A_fast_continuous_time_approach_for_non-smooth_convex_optimization_using_Tikhonov_regularization_technique.tex`). The commented-out Subsection 6.3 draft block (`L975–1026`, inside `\begin{comment}...\end{comment}`) is excluded from the compiled source and not formalized.
- **Axioms**: Every declaration in `Papers.arxiv_2303_09980` and all supporting `PaperLib` modules compiles under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero additional axioms.
- **Statement notes and counterexamples**: Four statement discrepancies in the compiled preprint—concerning the missing `lim_{t → +∞} λ(t) ε(t) = 0` hypothesis in the strong trajectory-convergence clause of Theorem 6, boundary feasibility in Section 5.1 (`d = 2` and `d = 1, β ≥ 1`), the consolidated proximal displacement exponent in Section 6.5 (`O(t^{-(d - l)})` vs `O(t^{-(d/2 + 1 - l)})` when `x* ≠ 0`), and the `d = 2` borderline regime (`O((log t) / t²)` at `α = 2, γ = 1` vs rescaled `ε(t) = κ / t²` yielding `O(1 / t²)` for all `α > 0`)—are documented in `## Formalization Notes` and accompanied by compiling Lean 4 counterexamples and amended theorems.
- **Numerical examples (Section 8)**: The empirical plot figures (`Multiple_Moreau.jpg`, `Multiple_Tikhonov.jpg`, `No_Tikhonov_0.jpg`, `Tikhonov_0.jpg`, `Several_Tikhonov_s_0.jpg`, `No_conv.jpg`) are absent from the staged arXiv TeX source and represent numerical ODE plots rather than formal theorems; the two underlying nonsmooth convex objectives (`Φ(x) = |x| + x² / 2` and `Φ(x) = max(|x| - 1, 0)`) and their exact variational properties (`IsProper`, epigraph convexity, lower semicontinuity, corner non-differentiability, global minimizers, optimal values, and minimal-norm minimizers) are formalized in [`Conditions.lean`](Papers/arxiv_2303_09980/Conditions.lean), alongside an infinite-dimensional closed-ball instantiation on `ℓ²(ℕ; ℝ)` in [`PolynomialRates.lean`](Papers/arxiv_2303_09980/PolynomialRates.lean).

## Module Map

All declarations live in `namespace Papers.arxiv_2303_09980`, exported together by [`Papers/arxiv_2303_09980/`](Papers/arxiv_2303_09980/):

| Module | Source Coverage | Key Declarations |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2303_09980/Defs.lean) | Section 1 (Eqs. (1)–(3), Remark 1), Section 2.1 (Eqs. (6)–(7)), Section 3 (Eq. (14)), Section 4 (`g̃`) | `optValue`, `minNormMinimizer`, `tikhonovEnvelope`, `tikhonovMinimizer`, `IsStrongGlobalSolution`, `lyapunovVelocity`, `lyapunovEnergy`, `dampingRate`, `integratingFactor`, `forcingTerm`, `upperForcingTerm`, `not_integrableOn_remark1_tikhonov` |
| [`Preparatory.lean`](Papers/arxiv_2303_09980/Preparatory.lean) | Section 2.1 (Lemmas 1–3), Section 2.2 (Theorem 4), Appendix (Lemma 7) | `moreauEnvelope_moreauEnvelope_add`, `proximalMap_moreauEnvelope_add`, `hasDerivAt_tikhonovEnvelope_tikhonovMinimizer`, `lipschitzOnWith_tikhonovMinimizer_Icc`, `ae_norm_deriv_tikhonovMinimizer_le`, `norm_tikhonovMinimizer_le_minNormMinimizer`, `tendsto_tikhonovMinimizer_minNormMinimizer`, `existsUnique_isStrongGlobalSolution`, `opial_weak_convergence_Ici` |
| [`Conditions.lean`](Papers/arxiv_2303_09980/Conditions.lean) | Section 5 (polynomial parameters & Remark 2), Section 8 (concrete nonsmooth objectives) | `tendsto_rpow_mul_inv_rpow_nhds_zero_iff`, `exists_gamma_mem_Ioo_and_two_mul_sub_lt_one`, `not_eventually_polynomial_lyapunov_at_d_eq_two`, `not_eventually_polynomial_condition_iv_at_d_eq_one_of_one_le_beta`, `polynomial_lyapunov_conditions_iff`, `polynomial_section4_conditions`, `absAddHalfSq`, `deadzoneObjective` |
| [`MainResult.lean`](Papers/arxiv_2303_09980/MainResult.lean) | Section 3 (Theorems 5 & 6) | `eventually_lyapunov_assumption_three`, `ae_lyapunovEnergy_deriv_le`, `lyapunov_energy_and_gradient_estimates`, `moreauEnvelope_and_trajectory_bounds_of_lyapunovEnergy`, `tendsto_minNormMinimizer_of_lyapunovEnergy_div_eps_tendsto_zero`, `convergence_and_bounds_of_lyapunovEnergy`, `counterexample_theorem6_without_prod_tendsto_zero` |
| [`Asymptotics.lean`](Papers/arxiv_2303_09980/Asymptotics.lean) | Section 4 (Subsections 4.1–4.4) | `integral_integratingFactor_mul_forcingTerm_le`, `integratingFactor_eq_sqrt_div_mul_exp`, `tendsto_integratingFactor_atTop`, `tendsto_lyapunovEnergy_zero`, `tendsto_lyapunovEnergy_div_eps_zero_and_trajectory`, `tendsto_lam_mul_lyapunovEnergy_zero` |
| [`PolynomialRates.lean`](Papers/arxiv_2303_09980/PolynomialRates.lean) | Section 6 (`1 ≤ d < 2`) & infinite-dimensional `ℓ²(ℕ; ℝ)` witness | `dampingRate_polynomial`, `integratingFactor_polynomial`, `forcingTerm_polynomial`, `hasDerivAt_exp_sublinear_div_mul`, `polynomial_lyapunovEnergy_rate`, `polynomial_convergence_rates`, `polynomial_prox_rate_of_minNormMinimizer_eq_zero`, `counterexample_section6_prox_rate`, `lpBallDeadzone`, `lp_two_nonsmooth_tikhonov_witness` |
| [`BorderlineRates.lean`](Papers/arxiv_2303_09980/BorderlineRates.lean) | Section 7 (`d = 2` & rescaled `ε(t) = κ / t²`) | `dampingRate_d_eq_two`, `integratingFactor_d_eq_two`, `forcingTerm_d_eq_two`, `section7_rates_of_sub_ne_one`, `section7_rates_of_alpha_lt_two`, `section7_rates_of_two_lt_alpha`, `section7_log_rates_at_alpha_eq_two`, `not_O_inv_sq_section7_integral_at_alpha_eq_two`, `rescaled_d_eq_two_fast_value_rates` |

## Shared Prerequisites Used

The formalization builds on canonical convex/variational carriers and ODE/curve infrastructure across `Mathlib`, `TauCeti`, and `PaperLib`:

- **Canonical carriers (`TauCeti`)**: `TauCeti.moreauEnvelope`, `TauCeti.proximalMap`, `TauCeti.IsProper`, `Metric.nearestPointProj`, and `RealInnerProductSpace` gradients `∇`.
- **Moreau parameter calculus (`PaperLib.Optimization.VariationalAnalysis.MoreauParameterCalculus`)**: parameter Lipschitz continuity of `proximalMap`, nested Moreau semigroup identities, joint `(τ, x)` Fréchet derivative and chain rule (`Optimization.hasDerivAt_moreauEnvelope_comp`), minimal-norm projection geometry, and `Optimization.moreauTikhonov`.
- **Hilbert curve calculus & Opial (`PaperLib.Analysis.InnerProductSpace.LipschitzCurve`)**: Kōmura almost-everywhere differentiability, Bochner fundamental theorem of calculus for locally Lipschitz Hilbert-space curves, inner-product / quadratic-energy differentiation rules, and continuous-time Opial weak convergence.
- **Global nonautonomous ODE flows & weak lower semicontinuity**: `PaperLib.Analysis.ODE.NonautonomousFlow` (`ODE.nonautFlow`) for Theorem 4 global Cauchy–Lipschitz well-posedness and `PaperLib.Analysis.Variational.DirectMethod` (`LowerSemicontinuous.isWeakSeqLowerSemicontinuous_of_convex_epigraph`) for Lemma 3 weak sequential lower semicontinuity.
