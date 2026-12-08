# Exponential Trichotomy and Global Linearization of Non-Autonomous Differential Equations

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Chaofan Pan, Manuel Pinto, and Yonghui Xia, *Exponential trichotomy and global linearization of non-autonomous differential equations* (`arXiv:2303.00151v1`, 2023).

## Formalization Notes

The notes below record mathematical inaccuracies found in the compiled TeX source of Chaofan Pan, Manuel Pinto, and Yonghui Xia, *Exponential trichotomy and global linearization of non-autonomous differential equations* (`arXiv:2303.00151v1`), together with explicit counterexamples and amended statements formalized in `Papers.arxiv_2303_00151`.

### 1. Swapped Kernel Arguments in Theorem 3.4

- **Source location**: Section 3, Theorem 3.4 (integral hypotheses and equation `(13)`), `arXiv:2303.00151v1`.
- **Issue**: The printed integral hypotheses integrate `‖G(t, s)‖ Δ₁(t, s)^q` and `‖G(t, s)‖ Δ₂(t, s)^q` with respect to `s ∈ ℝ`, reversing the arguments of `Δ₁` and `Δ₂`. In the variation-of-constants estimate for `y(s; t, y₁) - y(s; t, y₂)` and `x(s; t, x₁) - x(s; t, x₂)` integrated over `s ∈ ℝ`, the Lipschitz growth factors from `t` to `s` are `Δ₁(s, t)` and `Δ₂(s, t)`. (The parameter bounds `p > 0` and `0 < q < 1` are already present in the printed statement.)
- **Counterexamples**: On `ℝ` with `A(t) = -I`, `P = I`, `Q = 0`, `f(t, x) = (1/4) max(-1, min(x, 1))`, `p = 1`, `q = 7/8`, `m = 1/2`, `Δ₁(t, s) = e^{s - t}`, and `Δ₂(t, s) = e^{(3/4)(s - t)}` (`s ≤ t`) or `e^{(5/4)(s - t)}` (`t < s`), all printed hypotheses including the unswapped integrals (`4/15 ≤ 1/2` and `16/53 ≤ 1/2`) hold, while `ℒ(0, x) = (3/4) x^{4/3}` for `0 < x ≤ 1`, violating `‖ℋ(0, y) - ℋ(0, 0)‖ ≤ (1 + p) ‖y‖^q` at `y = ℒ(0, 2⁻¹²)`. Formalized in [`Papers/arxiv_2303_00151/Counterexamples.lean`](Papers/arxiv_2303_00151/Counterexamples.lean) (`not_holder_printed_thm33_scalar`) and lifted to `EuclideanSpace ℝ (Fin 2)` (`not_holder_printed_thm33_euclidean2`).
- **Formalization**: Replacing `Δ₁(t, s), Δ₂(t, s)` by `Δ₁(s, t), Δ₂(s, t)` yields local `(1 + p, q)`-Hölder continuity of `ℋ(t, ·)` and `ℒ(t, ·)` on every ball of radius `1/2`, proved in [`Papers/arxiv_2303_00151/HolderRegularity.lean`](Papers/arxiv_2303_00151/HolderRegularity.lean) (`isHolderEquivalentFunctionPair_of_isExpTrichotomyWith`) and instantiated on Example 5.1 (`isHolderEquivalentFunctionPair_negTanh_sin_sin`).

### 2. Omitted Smallness Hypothesis and Coefficient Typo in Theorem 3.5

- **Source location**: Section 3, Theorem 3.5 (equation `(14)`), and Section 4, proof of Theorem 3.5 (equations `(57)` and `(68)` and the contraction estimate for `ℛ`), `arXiv:2303.00151v1`.
- **Issue**: In the proof of Theorem 3.5 (equations `(57)` and `(68)` and the contraction display for `ℛ`), splitting `G̃(t, s)` produces two terms bounded by `κ₁` and two terms bounded by `κ₂`, giving `(β + 2 κ₁ + 2 κ₂) c₁` and `(β + 2 κ₁ + 2 κ₂) c₂` rather than the printed `(β + 2 κ₁ + κ₂) c₁` and `(β + 2 κ₁ + κ₂) c₂`. Furthermore, the contraction-mapping step requires the smallness condition `(β + 2 κ₁ + 2 κ₂) c₂ < 1`, which is omitted from the printed statement of Theorem 3.5.
- **Formalization**:
  1. Adding `(β + 2 κ₁ + 2 κ₂) c₂ < 1` (and correcting the coefficient in the norm and contraction estimates) makes the Banach fixed-point operator `decompOp` a strict contraction, formalized in [`Papers/arxiv_2303_00151/IntegrableLinearization.lean`](Papers/arxiv_2303_00151/IntegrableLinearization.lean) (`areTopologicallyConjugated_of_decompGreen_integrable`).
  2. When the printed uniform whole-line bounds `‖U(t) P₁ U(s)⁻¹‖ ≤ κ₁` and `‖U(t) P₄ U(s)⁻¹‖ ≤ κ₂` (equations `(9)`–`(10)`) hold for all `t, s ∈ ℝ`, combining them with exponential trichotomy forces `P₁ = 0`, `P₄ = 0`, and `P = Q = I`, so `AreTopologicallyConjugated A f` also holds unconditionally without smallness restrictions via direct variation of constants on `[0, t]`; formalized in [`Papers/arxiv_2303_00151/UncondLinearization.lean`](Papers/arxiv_2303_00151/UncondLinearization.lean) (`isExpTrichotomyWith_eq_one_of_decomp_bounded`, `areTopologicallyConjugated_of_decompGreen_integrable_uncond`).

### 3. Swapped Kernel Arguments, Exponent Typo `q'`, and Omitted Smallness Hypothesis in Theorem 3.6

- **Source location**: Section 3, Theorem 3.6 (integral hypotheses and equation `(15)`), `arXiv:2303.00151v1`.
- **Issue**: As in Theorem 3.4, the printed integral bounds use `Δ₁(t, s)` and `Δ₂(t, s)` instead of `Δ₁(s, t)` and `Δ₂(s, t)`. In addition, the Hölder estimate for `ℒ(t, y)` in equation `(15)` prints the exponent `q'` instead of `q`, and the contraction smallness hypothesis `(β + 2 κ₁ + 2 κ₂) c₂ < 1` (needed for the fixed-point conjugacies `ℋ` and `ℒ` from Theorem 3.5) is omitted. (The parameter and nonnegativity conditions `0 < p`, `0 < q < 1`, `0 ≤ φ(t)`, and `0 ≤ ψ(t)` are already present in Theorems 3.5 and 3.6.)
- **Counterexamples**: On `ℝ` with `K = 1000`, `A(t) = -K tanh(K t) I`, `P = Q = I`, `P₁ = P₄ = 0`, `P₂₃ = I`, and a continuous piecewise-linear bump `ψ` supported on `[0, 0.046]` with `∫ ψ = 0.45 < c₂ = 0.46`, all printed hypotheses including the unswapped integrals and `(β + 2 κ₁ + 2 κ₂) c₂ < 1` hold (`< 1/11 = p / (1 + p)` for `p = 1/10`, `q = 999/1000`, `m = 20`), while `‖ℋ(0.045, y₀) - ℋ(0.045, 0)‖ = e⁻⁴⁷ > (11/10) ‖y₀‖^{999/1000}` for `y₀ = ℒ(0.045, e⁻⁴⁷)`. Formalized in [`Papers/arxiv_2303_00151/Counterexamples.lean`](Papers/arxiv_2303_00151/Counterexamples.lean) (`not_holder_printed_thm35_scalar`) and lifted to `EuclideanSpace ℝ (Fin 2)` (`not_holder_printed_thm35_euclidean2`).
- **Formalization**: Correcting `Δ₁(s, t), Δ₂(s, t)` and `q` and supplying the omitted smallness hypothesis `(β + 2 κ₁ + 2 κ₂) c₂ < 1` yields local `(1 + p, q)`-Hölder continuity of `ℋ(t, ·)` and `ℒ(t, ·)`, formalized in [`Papers/arxiv_2303_00151/HolderRegularity.lean`](Papers/arxiv_2303_00151/HolderRegularity.lean) (`isHolderEquivalentFunctionPair_of_decompGreen_integrable`) and instantiated on Example 5.2 (`isHolderEquivalentFunctionPair_negTanh_inv_one_add_sq_sin`).

### 4. Periodicity, Asymptotic Periodicity, and Bohr Almost Periodicity in Lemma 4.2 and Theorem 3.7

- **Source location**: Section 3, Theorem 3.7, and Section 4, Lemma 4.2, `arXiv:2303.00151v1`.
- **Issue**: In Section 4, Lemma 4.2 states that `G(t + T, s + T) = G(t, s)` and `G̃(t + T, s + T) = G̃(t, s)` for a `T`-periodic linear system admitting an exponential trichotomy (its proof uses `B = (1/T) ln D`, implicitly requiring `T ≠ 0`, and assumes `e^{BT}` commutes with the projections without justification). Theorem 3.7 then asserts that the equivalent function `ℋ(t, x)` and its inverse `ℒ(t, y)` in Theorems 3.1 and 3.5 are not periodic, asymptotically periodic, or almost periodic with respect to `t`, based on a change-of-variables calculation that leaves a boundary integral over `[-T, 0]`. In fact, whenever `y' = A(t) y` is continuous and `T`-periodic (`T ≠ 0`) on a Banach space and admits an exponential trichotomy `(U, P, Q, β, α)`, the monodromy operator `Φ(T, 0) = U(T) U(0)⁻¹` automatically commutes with `U(0) P U(0)⁻¹` and `U(0) Q U(0)⁻¹`, forcing `P Q = 0`, `Q = I - P` (so the trichotomy reduces to an exponential dichotomy), and rigorous `T`-periodicity `G(t + T, s + T) = G(t, s)` and `G̃(t + T, s + T) = G̃(t, s)`. Consequently, the `[-T, 0]` boundary integral in the proof of Theorem 3.7 vanishes identically, and the unique fixed-point conjugacies `ℋ(t, y)` and `ℒ(t, x)` in Theorems 3.1 and 3.5 are `T`-periodic, asymptotically `T`-periodic, and Bohr almost periodic.
- **Counterexample to printed negation**: For `A(t) = -I`, `T = 1`, and `f(t, x) = (1/8) sin(2 π t) sin(x)` on `ℝ`, all hypotheses of Theorem 3.7 hold and `ℋ(t, y)` and `ℒ(t, x)` are `1`-periodic, asymptotically `1`-periodic, and Bohr almost periodic; formalized in [`Papers/arxiv_2303_00151/Periodicity.lean`](Papers/arxiv_2303_00151/Periodicity.lean) (`counterexample_printed_thm36_negation`).
- **Formalization**: Formalized in [`Papers/arxiv_2303_00151/Periodicity.lean`](Papers/arxiv_2303_00151/Periodicity.lean) (`commute_evol_proj_and_isExpDichotomyWith_of_periodic`, `periodic_trichotomyGreen`, `periodic_decompGreen`, `periodic_decompGreen_of_split`, `periodic_trichotomyConjH`, `periodic_trichotomyConjL`, `tendsto_trichotomyConjH_sub_period`, `tendsto_trichotomyConjL_sub_period`, `isBohrAlmostPeriodic_trichotomyConjH`, `isBohrAlmostPeriodic_trichotomyConjL`, `periodic_decompConjH`, `periodic_decompConjL`, `isBohrAlmostPeriodic_decompConjH`, `isBohrAlmostPeriodic_decompConjL`).

## Source & Attribution

- **Title**: *Exponential trichotomy and global linearization of non-autonomous differential equations*
- **Author(s)**: Chaofan Pan, Manuel Pinto, Yonghui Xia
- **Copyright**: Copyright © 2023 Chaofan Pan, Manuel Pinto, Yonghui Xia (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.00151 (`arXiv:2303.00151v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations live in `namespace Papers.arxiv_2303_00151` and are proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and no additional axioms. Every compiled definition, remark, lemma, theorem, and scalar example from `arXiv:2303.00151v1` is formalized; mathematical corrections required by errors in the printed preprint are documented with explicit counterexamples and amended statements in `## Formalization Notes`.

## Module Map

| Module | Contents |
| --- | --- |
| [`Papers/arxiv_2303_00151/`](Papers/arxiv_2303_00151/) | Root umbrella re-exporting all submodules |
| [`Papers/arxiv_2303_00151/Flows.lean`](Papers/arxiv_2303_00151/Flows.lean) | Linear/nonlinear flows (`linearFlow`, `nonlinearFlow`), topological equivalence `(ℋ, ℒ)` (Definition 2.1), Condition `(I)` & Remark 3.3 |
| [`Papers/arxiv_2303_00151/Trichotomy.lean`](Papers/arxiv_2303_00151/Trichotomy.lean) | Exponential trichotomy & dichotomy (Definition 2.2, Remarks 2.3–2.4) and scalar example `x' = -tanh(t) x` (Example 2.5) |
| [`Papers/arxiv_2303_00151/GreenKernels.lean`](Papers/arxiv_2303_00151/GreenKernels.lean) | Green's functions `trichotomyGreen` & `decompGreen` (equations `(8)` and `(11)`), norm bounds, differentiability, and improper Bochner integral estimates |
| [`Papers/arxiv_2303_00151/Linearization.lean`](Papers/arxiv_2303_00151/Linearization.lean) | Contraction framework, Theorem 3.1 (bounded perturbation linearization), Remark 3.2 (Palmer's dichotomy theorem), Example 5.1 |
| [`Papers/arxiv_2303_00151/IntegrableLinearization.lean`](Papers/arxiv_2303_00151/IntegrableLinearization.lean) | Contraction-based Theorem 3.5 (`(β + 2 κ₁ + 2 κ₂) c₂ < 1`) and Example 5.2 |
| [`Papers/arxiv_2303_00151/UncondLinearization.lean`](Papers/arxiv_2303_00151/UncondLinearization.lean) | Whole-line projection collapse (`P₁ = P₄ = 0`, `P = Q = 1`) and unconditional Theorem 3.5 without smallness |
| [`Papers/arxiv_2303_00151/HolderRegularity.lean`](Papers/arxiv_2303_00151/HolderRegularity.lean) | Repaired local Hölder regularity Theorems 3.4 & 3.6 and joint instantiations on Examples 5.1 & 5.2 |
| [`Papers/arxiv_2303_00151/Periodicity.lean`](Papers/arxiv_2303_00151/Periodicity.lean) | Lemma 4.1, periodic trichotomy-to-dichotomy reduction, Lemma 4.2, amended Theorem 3.7 (periodicity, asymptotic periodicity, Bohr almost periodicity), and counterexample to the printed negation |
| [`Papers/arxiv_2303_00151/Counterexamples.lean`](Papers/arxiv_2303_00151/Counterexamples.lean) | Genuine standing-assumption-compliant counterexamples on `ℝ` and `EuclideanSpace ℝ (Fin 2)` to printed Theorems 3.4 and 3.6 |

## Result Correspondence (`arXiv:2303.00151v1`)

| Paper Item | Lean Declaration(s) |
| --- | --- |
| Definition 2.1 — Equivalent function pair & topological conjugacy | `IsEquivalentFunctionPair`, `IsEquivalentFunction`, `AreTopologicallyConjugated` (`Papers/arxiv_2303_00151/Flows.lean`) |
| Definition 2.2 (equation `(5)`) — Exponential trichotomy | `IsExpTrichotomyWith`, `HasExpTrichotomy` (`Papers/arxiv_2303_00151/Trichotomy.lean`) |
| Remarks 2.3–2.4 (equation `(6)`) — Exponential dichotomy & relation to exponential trichotomy | `IsExpDichotomyWith`, `HasExpDichotomy`, `isExpTrichotomyWith_sub_iff_isExpDichotomyWith` (`Papers/arxiv_2303_00151/Trichotomy.lean`) |
| Example 2.5 (equation `(7)`) — `x' = -tanh(t) x` | `negTanhCoeff`, `negTanhGen`, `negTanhFund`, `isExpTrichotomyWith_negTanh`, `hasExpTrichotomy_negTanh`, `not_hasExpDichotomy_negTanh` (`Papers/arxiv_2303_00151/Trichotomy.lean`) |
| Green's functions `G(t, s)` and `G̃(t, s)` (equations `(8)` and `(11)`) | `trichotomyGreen`, `decompGreen`, `norm_trichotomyGreen_le`, `norm_decompGreen_le`, `hasDerivAt_integral_trichotomyGreen` (`Papers/arxiv_2303_00151/GreenKernels.lean`) |
| Theorem 3.1 (equation `(12)`) — Global linearization under bounded perturbations | `trichotomyConjL`, `trichotomyConjH`, `isEquivalentFunctionPair_trichotomyConj`, `areTopologicallyConjugated_of_isExpTrichotomyWith`, `areTopologicallyConjugated_of_hasExpTrichotomy` (`Papers/arxiv_2303_00151/Linearization.lean`) |
| Remark 3.2 — Palmer's linearization theorem under exponential dichotomy | `areTopologicallyConjugated_of_isExpDichotomyWith`, `areTopologicallyConjugated_of_hasExpDichotomy` (`Papers/arxiv_2303_00151/Linearization.lean`) |
| Condition `(I)` & Remark 3.3 — Equivalence under general flows | `HasConditionI`, `exists_hasConditionI` (`Papers/arxiv_2303_00151/Flows.lean`) |
| Theorem 3.4 (equation `(13)`) — Local Hölder regularity under bounded perturbations (repaired) | `isHolderEquivalentFunctionPair_of_isExpTrichotomyWith` (`Papers/arxiv_2303_00151/HolderRegularity.lean`), `not_holder_printed_thm33_scalar`, `not_holder_printed_thm33_euclidean2` (`Papers/arxiv_2303_00151/Counterexamples.lean`) |
| Theorem 3.5 (equation `(14)`) — Global linearization under integrable bounds (repaired contraction & unconditional flow proof) | `areTopologicallyConjugated_of_decompGreen_integrable`, `areTopologicallyConjugated_of_isExpTrichotomyWith_integrable` (`Papers/arxiv_2303_00151/IntegrableLinearization.lean`); `isExpTrichotomyWith_eq_one_of_decomp_bounded`, `areTopologicallyConjugated_of_decompGreen_integrable_uncond` (`Papers/arxiv_2303_00151/UncondLinearization.lean`) |
| Theorem 3.6 (equation `(15)`) — Local Hölder regularity under integrable bounds (repaired) | `isHolderEquivalentFunctionPair_of_decompGreen_integrable` (`Papers/arxiv_2303_00151/HolderRegularity.lean`), `not_holder_printed_thm35_scalar`, `not_holder_printed_thm35_euclidean2` (`Papers/arxiv_2303_00151/Counterexamples.lean`) |
| Lemma 4.1 — Shift invariance of periodic flows | `periodic_linearFlow`, `periodic_nonlinearFlow` (`Papers/arxiv_2303_00151/Periodicity.lean`) |
| Lemma 4.2 — Periodicity of Green's functions (proved via monodromy commutativity for `T ≠ 0`) | `commute_evol_proj_and_isExpDichotomyWith_of_periodic`, `periodic_trichotomyGreen`, `periodic_decompGreen`, `periodic_decompGreen_of_split` (`Papers/arxiv_2303_00151/Periodicity.lean`) |
| Theorem 3.7 — Periodicity, asymptotic periodicity, and Bohr almost periodicity of `ℋ` and `ℒ` (refuted as printed; positive periodicity theorems proved) | `periodic_trichotomyConjH`, `tendsto_trichotomyConjH_sub_period`, `isBohrAlmostPeriodic_trichotomyConjH`, `periodic_trichotomyConjL`, `tendsto_trichotomyConjL_sub_period`, `isBohrAlmostPeriodic_trichotomyConjL`, `periodic_decompConjH`, `periodic_decompConjL`, `counterexample_printed_thm36_negation` (`Papers/arxiv_2303_00151/Periodicity.lean`) |
| Example 5.1 (equations `(81)`–`(82)`) — `x' = -tanh(t) x + δ sin(t) sin(x)` | `areTopologicallyConjugated_negTanh_sin_sin` (`Papers/arxiv_2303_00151/Linearization.lean`), `isHolderEquivalentFunctionPair_negTanh_sin_sin` (`Papers/arxiv_2303_00151/HolderRegularity.lean`) |
| Example 5.2 (equations `(83)`–`(84)`) — `x' = -tanh(t) x + (ε / (1 + t²)) sin(x)` | `areTopologicallyConjugated_negTanh_inv_one_add_sq_sin` (`Papers/arxiv_2303_00151/IntegrableLinearization.lean`), `areTopologicallyConjugated_negTanh_inv_one_add_sq_sin_uncond` (`Papers/arxiv_2303_00151/UncondLinearization.lean`), `isHolderEquivalentFunctionPair_negTanh_inv_one_add_sq_sin` (`Papers/arxiv_2303_00151/HolderRegularity.lean`) |
