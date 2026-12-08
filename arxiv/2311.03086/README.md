# Mathematical Modeling of Heat Process in a Cylindrical Domain (`arXiv:2311.03086v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Julieta Bollati, Adriana C. Briozzo, Stanislav N. Kharin, and Targyn A.
Nauryz, *"Mathematical modeling of heat process in a cylindrical domain with nonlinear thermal
coefficients and a heat source on the axis"* (`arXiv:2311.03086v1`), under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Mathematical modeling of heat process in a cylindrical domain with nonlinear thermal
  coefficients and a heat source on the axis*
- **Author(s)**: Julieta Bollati, Adriana C. Briozzo, Stanislav N. Kharin, Targyn A. Nauryz
- **Copyright**: Copyright © 2023 Julieta Bollati, Adriana C. Briozzo, Stanislav N. Kharin,
  Targyn A. Nauryz (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.03086 (`arXiv:2311.03086v1`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, PDE/ODE/integral equations `(e1)`–`(e31)`, intermediate lemmas,
propositions, theorems, and corollaries of Sections 1–3 of `BoBrKhNa-ArXiv-6-11-23.tex`
(`arXiv:2311.03086v1`) are formalized in `Papers.arxiv_2311_03086` using standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) and canonical `Mathlib` carriers
(`BoundedContinuousFunction`, `ContractingWith`, `Set.IccExtend`, `Set.IciExtend`,
`intervalIntegral`). Where the compiled manuscript contains false statements or impossible
hypotheses (documented and disproved in [Formalization Notes](#formalization-notes)), both the counterexamples
([`Counterexamples.lean`](Papers/arxiv_2311_03086/Counterexamples.lean)) and the mathematically repaired statements are
formalized. Figure 1 (`fig1`, `Picture1` not supplied in the source archive) is an illustrative
domain schematic whose caption repeats the definitions of `D₁` and `D₂`.

## Module Map

- [`Defs.lean`](Papers/arxiv_2311_03086/Defs.lean): Physical thermal constants (`ThermalConstants`), growth and Lipschitz
  exponent bounds (`GrowthExponents`), Banach function spaces `C0`, `Cb`, `targetSubset`, `calK`,
  interval-bound structures (`HasFixedAlphaBounds`, `HasIntervalBounds`), integral operators
  `E1`, `F1`, `E2`, `F2`, `F2Inf`, contraction bounds `phi`, `phiHat`, and interface balance maps
  `Phi`, `Phi1Paper`, `Phi2Paper`, `Phi1`, `Phi2`.
- [`Bounds.lean`](Papers/arxiv_2311_03086/Bounds.lean): Integrability, continuity, and Lemma 1 (`E1_bounds`, `F1_bounds`,
  `E2_bounds`, `F2_bounds`, `F2Inf_bounds`).
- [`LipschitzBounds.lean`](Papers/arxiv_2311_03086/LipschitzBounds.lean): Lemma 2 (`E1_lip`, `F1_lip`, `E2_lip`, `F2_lip`,
  `F2Inf_lip`).
- [`FixedPoint.lean`](Papers/arxiv_2311_03086/FixedPoint.lean): Self-mapping operators (`Uop`, `WopFun`, `Wop`, `PsiOp`),
  Lemmas 3–4 (`lipschitzWith_Uop`, `lipschitzWith_Wop`), monotonicity and unique thresholds
  `alpha01`, `alpha02`, Theorem 1 (`existsUnique_fixedPoint_PsiOp`,
  `existsUnique_fixedPoint_calK`), and Corollary 1 (`f1Sol`, `f2Sol`, `f1Sol_unique`,
  `f2Sol_unique`).
- [`CrossAlphaBounds.lean`](Papers/arxiv_2311_03086/CrossAlphaBounds.lean): Uniform cross-`α₀` liquid-phase estimates
  (`crossF1Const`, `crossDelta1Const`, `B1Sharp`, `f1Sol_cross_lip`, `E1_sol_cross_lip`).
- [`SolidCrossAlpha.lean`](Papers/arxiv_2311_03086/SolidCrossAlpha.lean): Uniform cross-`α₀` solid-phase estimates
  (`crossE2Const`, `crossF2Const`, `invF2InfUpper`, `crossDelta2Const`, `B2Sharp`,
  `f2Sol_cross_lip`, `inv_F2Inf_sol_cross_lip`) and Lipschitz continuity `Phi_sol_lip_on_Icc`.
- [`Counterexamples.lean`](Papers/arxiv_2311_03086/Counterexamples.lean): Repaired Lemma 5 (`Phi1_le_Phi`, `Phi_le_Phi2`)
  and compiling counterexamples for all six items in [Formalization Notes](#formalization-notes).
- [`SimilarityReduction.lean`](Papers/arxiv_2311_03086/SimilarityReduction.lean): Section 2 equivalence between ODE
  system `(e18)`–`(e23)` and integral system `(e25)`, `(e26)`, `(e31)`, together with
  verification of the two-phase cylindrical Stefan PDE `(e1)`–`(e7)`.
- [`AlphaExistence.lean`](Papers/arxiv_2311_03086/AlphaExistence.lean): Continuity `continuousOn_PhiOnIcc`,
  `continuousOn_Phi_sol`, and Repaired Theorem 2 (`exists_alpha0_root`).
- [`AlphaUniqueness.lean`](Papers/arxiv_2311_03086/AlphaUniqueness.lean): Repaired Theorem 3 local uniqueness on
  `[α₁, α₂] ⊆ (alpha01, alpha02)` (`alpha0_root_eq_of_Icc`), global uniqueness
  (`existsUnique_alpha0_root_global`), and unique integral triple (`existsUnique_integral_system`).
- [`MainTheorem.lean`](Papers/arxiv_2311_03086/MainTheorem.lean): Repaired Theorem 4 uniting global integral existence and
  uniqueness with similarity PDE satisfaction and uniqueness.
- [`Witness.lean`](Papers/arxiv_2311_03086/Witness.lean): Concrete non-degenerate nonlinear thermal system verifying all
  repaired hypotheses jointly.
- [`Papers/arxiv_2311_03086/`](Papers/arxiv_2311_03086/): Public re-export umbrella.

## Formalization Notes

Source paper: Julieta Bollati, Adriana C. Briozzo, Stanislav N. Kharin, and Targyn A. Nauryz,
*"Mathematical modeling of heat process in a cylindrical domain with nonlinear thermal coefficients
and a heat source on the axis"*, `arXiv:2311.03086v1` (`BoBrKhNa-ArXiv-6-11-23.tex`).

The six notes below document every divergence between the compiled text of `arXiv:2311.03086v1`
and the repaired statements proved in this formalization, each paired with a Lean 4 counterexample
or disproof under standard Lean axioms in
[`Papers/arxiv_2311_03086/Counterexamples.lean`](Papers/arxiv_2311_03086/Counterexamples.lean). Two items are clear
typographical misprints in the printed manuscript — Note 2 (`ξ ≤ α₀` in the statement of Lemma 1,
whereas line 463 of the paper's own proof writes `ξ ≥ α₀`) and the printed similarity-argument
display formulas in Note 6 (Theorem 4's `r² / (4 α₀*² t)` and `r / (4 α₀*² t)`, contradicting
`(e16)`). The remaining items — Notes 1, 3, 4, 5, and Theorem 4's omitted existence-bracketing
hypothesis and inherited hypotheses in Note 6 — are structural or algebraic obstructions under the
paper's standing assumptions.

1. **Incompatibility of constitutive law `(e24)` with growth bounds `(e36)` and `(e38)`** *(structural obstruction)*
   (`BoBrKhNa-ArXiv-6-11-23.tex`, lines 308–310 and 390–402)
   - *Paper claim*: Equation `(e24)` defines `L*(f_i)(s) = λ(f_i(s) θ_m + θ_m) / λ₀`, while
     `(e36)` and `(e38)` assume `L_{1m} η^{-μ} ≤ L*(f₁)(η) ≤ L_{1M} η^{-μ}` (`μ > 1`) on `(0, α₀]`
     and `L_{2,m} ξ^β ≤ L*(f₂)(ξ) ≤ L_{2,M} ξ^β` (`β > σ + 2 > 2`) on `[α₀, +∞)`.
   - *Obstruction*: Evaluating at continuous bounded functions `f₁ ≡ 0 ∈ C[0, α₀]` and
     `f₂(ξ) = -min 1 (ξ - α₀) ∈ ℳ` makes `L*(f₁)(η) = λ(θ_m) / λ₀` constant on `(0, α₀]` (cannot
     dominate `L_{1m} η^{-μ} → +∞` as `η → 0⁺`) and `L*(f₂)(ξ) = λ(0) / λ₀` constant for
     `ξ ≥ α₀ + 1` (cannot dominate `L_{2,m} ξ^β → +∞` as `ξ → +∞`), for **every** function
     `λ : ℝ → ℝ`.
   - *Formal disproof*: `e24_incompatible_with_e36` and `e24_incompatible_with_e38` in
     [`Counterexamples.lean`](Papers/arxiv_2311_03086/Counterexamples.lean).
   - *Repair*: Sections 3.1–3.2 (fixed-point analysis, existence, and uniqueness of `α₀*`) and
     Theorem 4 formalize the abstract nonlinear operators `L₁, N₁, L₂, N₂ : (ℝ → ℝ) → ℝ → ℝ`
     directly under `(e36)`–`(e43)` (`HasFixedAlphaBounds`, `HasIntervalBounds`). On the positive
     side, `stefan_pde_physical_coeffs` in [`MainTheorem.lean`](Papers/arxiv_2311_03086/MainTheorem.lean) (together with
     `similarity_solves_stefan_pde_of_physical` in
     [`SimilarityReduction.lean`](Papers/arxiv_2311_03086/SimilarityReduction.lean)) bridges back to the physical
     constitutive law `(e24)`: whenever temperature-dependent `λ(θ)` and `(c γ)(θ)` agree with
     `(L₁, N₁, L₂, N₂)` along a similarity solution `(f₁, f₂)` on their respective domains, the
     resulting temperature profiles satisfy `IsStefanPDESol` directly for `λ(θᵢ(r, t))` and
     `(c γ)(θᵢ(r, t))`.

2. **Wrong domain inequality `ξ ≤ α₀` in Lemma 1 (`lem1`)** *(typographical misprint in statement)*
   (`BoBrKhNa-ArXiv-6-11-23.tex`, line 433, equations `(e45)`, `(e45-1)`, `(e47)`)
   - *Paper claim*: Line 433 introduces `(e45)`, `(e45-1)`, and `(e47)` for `"ξ ≤ α₀"` rather than
     `ξ ≥ α₀` (whereas line 463 of the paper's proof itself writes `ξ ≥ α₀`).
   - *Obstruction*: When `0 < ξ < α₀`, the integral `∫_{α₀}^ξ N₂/L₂ ds` reverses sign, so
     `E₂(α₀, ξ, f₂) ≥ 1` while the RHS of `(e45-1)` is strictly `< 1`, and `F₂(α₀, ξ, f₂) ≤ 0`
     while both bounds in `(e47)` are violated. At `α₀ = 1, ξ = 1/2` (with all `HasFixedAlphaBounds`
     conditions satisfied), both `(e45-1)` and `(e47)` fail strictly.
   - *Formal disproof*: `lemma1_prose_e45_e47_fail_below_alpha0` in
     [`Counterexamples.lean`](Papers/arxiv_2311_03086/Counterexamples.lean).
   - *Repair*: Lemma 1 bounds for `E₂` and `F₂` (`E2_bounds`, `F2_bounds` in
     [`Bounds.lean`](Papers/arxiv_2311_03086/Bounds.lean)) are stated and proved for `ξ ≥ α₀` (`Set.Ici α₀`), matching line
     463 of the paper's proof.

3. **Omitted exponent factor in printed Lemma 5 bounds (`lemCotasPhi`, `ePhi1`, `ePhi2`)** *(algebraic omission)*
   (`BoBrKhNa-ArXiv-6-11-23.tex`, lines 681–698, equations `(ePhi1)` and `(ePhi2)`)
   - *Paper claim*: Lemma 5 states `Φ₁^{paper}(α₀) ≤ Φ(α₀, f₁^{α₀}, f₂^{α₀}) ≤ Φ₂^{paper}(α₀)`
     with `Φ₁^{paper}(α₀)` and `Φ₂^{paper}(α₀)` using `exp(-α₀² a N_{1M}/L_{1m})` and
     `exp(-α₀² a N_{1m}/L_{1M})`.
   - *Obstruction*: Applying Lemma 1 (`e44`) at `η = α₀` yields the exponent
     `-α₀ a (N₁/L₁) α₀^{μ - ν + 1} / (μ - ν + 1) = -a (N₁/L₁) α₀^{μ - ν + 2} / (μ - ν + 1)`.
     The paper dropped `α₀^{μ - ν} / (μ - ν + 1)`. Under valid `(e36)`–`(e43)` and `(hipQ0)`,
     `Φ(1/2) > Φ₂^{paper}(1/2)` (at `α₀ = 1/2`, `μ = 2, ν = 1`) and
     `Φ(3) < Φ₁^{paper}(3)` (at `α₀ = 3`, `μ = 2, ν = 1`).
   - *Formal disproof*: `exists_counterexample_Phi2Paper` and `exists_counterexample_Phi1Paper` in
     [`Counterexamples.lean`](Papers/arxiv_2311_03086/Counterexamples.lean).
   - *Repair*: Restored `Phi1` and `Phi2` with `α₀^{μ - ν + 2} / (μ - ν + 1)`, proved in
     `Phi1_le_Phi` and `Phi_le_Phi2` ([`Counterexamples.lean`](Papers/arxiv_2311_03086/Counterexamples.lean)) and
     `Phi1_le_Phi_sol`, `Phi_sol_le_Phi2` ([`AlphaExistence.lean`](Papers/arxiv_2311_03086/AlphaExistence.lean)).

4. **Reversed/impossible bracketing hypothesis `(hipPhi1Phi2)` and unproved continuity in Theorem 2** *(structural/algebraic obstruction)*
   (`BoBrKhNa-ArXiv-6-11-23.tex`, lines 701–711, Theorem 2 (`thmExistenciaalpha0`))
   - *Paper claim*: Equation `(hipPhi1Phi2)` (line 704) assumes
     `Φ₂(α₀₁) < M* α₀₁²` and `Φ₁(α₀₂) < M* α₀₂²`, while line 710 attempts to deduce
     `R(α₀₂) > Φ₁(α₀₂) - M* α₀₂² > 0` and applies Bolzano's theorem without proving continuity of
     `α₀ ↦ Φ(α₀, f₁^{α₀}, f₂^{α₀})`.
   - *Obstruction*: Line 710 requires `M* α₀₂² < Φ₁(α₀₂)` (opposite to line 704). Furthermore,
     even the intended orientation `Φ₂(α₀₁) < M* α₀₁² ∧ M* α₀₂² < Φ₁(α₀₂)` is **empty** for all
     valid parameters with `α₀₁ < α₀₂` because `Φ₁(α₀₂) ≤ Φ₂(α₀₁) < M* α₀₁² < M* α₀₂²`. Under the
     literal `(hipPhi1Phi2)`, valid systems exist where `(hipQ0)` holds yet no root `α₀ ∈ (α₀₁, α₀₂)`
     exists.
   - *Formal disproof*: `not_exists_hipPhi1Phi2_repaired` and `theorem2_literal_hipPhi1Phi2_no_root`
     in [`Counterexamples.lean`](Papers/arxiv_2311_03086/Counterexamples.lean).
   - *Repair*: Cross-`α₀` Lipschitz continuity of `α₀ ↦ (f₁^{α₀}, f₂^{α₀}, Φ(α₀))` is proved on
     every `[α₁, α₂] ⊆ (α₀₁, α₀₂)` (`Phi_sol_lip_on_Icc` in
     [`SolidCrossAlpha.lean`](Papers/arxiv_2311_03086/SolidCrossAlpha.lean), `continuousOn_PhiOnIcc` in
     [`AlphaExistence.lean`](Papers/arxiv_2311_03086/AlphaExistence.lean)), and Repaired Theorem 2 (`exists_alpha0_root`)
     assumes the valid sign-change bracketing `M* α₁² < Φ₁(α₁) ∧ Φ₂(α₂) < M* α₂²`.

5. **Unsatisfiable hypothesis `(A2) < 1` and defective constants `(A1), (B1), (B2)` in Theorem 3** *(structural/algebraic obstruction)*
   (`BoBrKhNa-ArXiv-6-11-23.tex`, lines 714–823, equations `(A1)`, `(A2)`, `(B1)`, `(B2)`, `(cotaM*)`)
   - *Paper claim*: Theorem 3 assumes `A₂ := 2 F̄₂(α₀₁) L_{2M} β α₀₂^β exp(...) < 1` (line 720)
     and estimates `H₁ ≤ B₁ |α₀ - α̃₀|`, `H₂ ≤ B₂ |α₀ - α̃₀|`.
   - *Obstruction*: Whenever `α₀₁ < α₀₂` (equivalently `(hipQ0)`),
     `A₂ = (α₀₂ / α₀₁)^β φ̂(α₀₁) = (α₀₂ / α₀₁)^β > 1` strictly for every choice of parameters,
     making Theorem 3 vacuously true as printed. In addition, the proof of `(A1)`, `(B1)`, `(A2)`,
     `(B2)` omits cross-`α₀` variations of `E₁` and `E₂` when shifting `α₀` to `α̃₀` and drops `β²`
     from `(L_{2M} β α₀₂^β)²` in `(B2)` (lines 733, 787).
   - *Formal disproof*: `A2_paper_gt_one` in [`Counterexamples.lean`](Papers/arxiv_2311_03086/Counterexamples.lean).
   - *Repair*: Replaced `(A1), (A2), (B1), (B2)` with rigorous cross-`α₀` constants `B1Sharp` and
     `B2Sharp` on `[α₁, α₂] ⊆ (α₀₁, α₀₂)` ([`CrossAlphaBounds.lean`](Papers/arxiv_2311_03086/CrossAlphaBounds.lean),
     [`SolidCrossAlpha.lean`](Papers/arxiv_2311_03086/SolidCrossAlpha.lean)) and proved local and global uniqueness under
     `2 α₁ M* - (D* B₁*(α₂) + B₂*(α₁, α₂)) > 0` (`alpha0_root_eq_of_Icc` and
     `existsUnique_alpha0_root_global` in [`AlphaUniqueness.lean`](Papers/arxiv_2311_03086/AlphaUniqueness.lean)).

6. **Printed similarity-argument misprints and incomplete/inherited hypotheses in Theorem 4** *(typographical misprint in displayed formulas; structural omission in hypotheses)*
   (`BoBrKhNa-ArXiv-6-11-23.tex`, lines 846–858, Theorem 4)
   - *Paper claim*: Theorem 4 assumes `(e24)`, `(e36)`–`(e43)`, `(hipQ0)`, `(A1)`, `(A2)`, and
     `(cotaM*)` (omitting any root-existence bracketing hypothesis) and prints
     `θ₁(r, t) = θ_m f₁^{α₀*}(r² / (4 α₀*² t)) + θ_m` and
     `θ₂(r, t) = θ_m f₂^{α₀*}(r / (4 α₀*² t)) + θ_m` for `α(t) = 2 a α₀* √t`.
   - *Obstruction*: The two printed display arguments are typographical misprints that contradict
     the similarity coordinate `(e16)` (`η = r² / (4 a² α₀* t)`): the liquid argument omits `a²`
     and squares `α₀*`, while the solid argument additionally drops `r²` (replaced by `r`).
     Consequently, along the moving interface `r = 2 a α₀* √t`, neither printed formula evaluates
     to `α₀*`, and `r / (4 α₀*² t)` can lie strictly below `α₀*` (outside `[α₀*, +∞)` where
     `f₂^{α₀*}` is defined). Structurally, Theorem 4 also inherits the contradictory hypotheses
     `(e24)` and `(A2) < 1` from Notes 1 and 5 while omitting Theorem 2's bracketing condition
     needed for `α₀*` to exist.
   - *Formal disproof*: `thm4_paper_similarity_arg_invalid` (together with
     `e24_incompatible_with_e36`, `e24_incompatible_with_e38`, and `A2_paper_gt_one`) in
     [`Counterexamples.lean`](Papers/arxiv_2311_03086/Counterexamples.lean).
   - *Repair*: Repaired Theorem 4 (`existsUnique_similarity_stefan_pde` in
     [`MainTheorem.lean`](Papers/arxiv_2311_03086/MainTheorem.lean)) uses the exact coordinate
     `simVar tc α₀* r t = r² / (4 tc.a² α₀* t)` from `(e16)` together with the repaired Theorem 2
     wing bounds and repaired Theorem 3 contraction hypothesis, plus
     `stefan_pde_physical_coeffs` bridging to physical coefficients `(e24)`.
