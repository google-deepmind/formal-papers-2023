# Formalization of `arXiv:2310.08290v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Wafa Ahmedi and Akram Ben Aissa, *"Stabilization of a locally transmission problems of two strongly-weakly coupled wave systems"* (`arXiv:2310.08290v1`), under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry` and zero custom axioms.

## Source & Attribution

- **Title**: *Stabilization of a locally transmission problems of two strongly-weakly coupled wave systems*
- **Author(s)**: Wafa Ahmedi, Akram Ben Aissa
- **Copyright**: Copyright © 2023 Wafa Ahmedi, Akram Ben Aissa (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.08290 (`arXiv:2310.08290`, version `arXiv:2310.08290v1`); arXiv math.AP
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Summary

This development formalizes Sections 1–4 and Appendix A of `arXiv:2310.08290v1` (`probl__me_de_transmission.tex`, lines 1–1262; geometric configuration cross-checked with Figure 1, `mon_graphe10.png`) under **standard Lean axioms**:

- **Physical setting (Case 1, `d₁ = 0` on `(0, L₀)`)**: Throughout Sections 2–4, the paper analyzes Case 1 where localized damping acts solely through `d₂` on `(β₂, β₄) ⊂ (L₀, L)` while the weakly coupled system on `(0, L₀)` is undamped (`d₁ = 0`). Section 5 (*Conclusion and future works*, lines 1204–1208) poses three unproved open questions for future investigation (optimality of the `t⁻¹` decay rate, multidimensional domains, and `d₁ ≠ 0`).
- **Statement repairs and formalization notes (`## Formalization Notes`)**: Four statement discrepancies in `arXiv:2310.08290v1`—the mixed-boundary/wave-speed Poincaré factor in `(1.6)–(1.7)`, omitted velocity/flux interface conditions in `D(A)`, the inverted cutoff step `δ` in Section 4, and the norm in Appendix Definition A.1(3)—are repaired in the formalization and accompanied by zero-`sorry` counterexamples in `AppendixAndErrata.lean`. In addition, `(4.1)` prints `ℓ = 1` while the proof and Appendix Theorem A.4 use `ℓ = 2` (`t⁻¹` energy decay), and Theorem 4.1 (`systemSemigroup_exponential_stability`) proves the `a₂ = 1` sufficiency direction stated in Theorem 4.1, whereas the abstract/introduction/conclusion prose writes `"if and only if"` while leaving optimality for `a₂ ≠ 1` as Open Problem 1; Theorem 4.2 (`systemSemigroup_polynomial_stability`) holds unconditionally for every `P : TransmissionCoefficients` (specializing to `a₂ ≠ 1`).

## Canonical Carriers & Upstream Machinery

All function spaces and semigroup characterizations use shared upstream abstractions:

- **1D complex Sobolev and Lebesgue spaces**: `TauCeti.W12Complex`, `MeasureTheory.Lp ℂ 2`, `TauCeti.W1p.{intervalRepresentativeL, intervalTraceL, intervalLiftL}`, `TauCeti.Wkp`, and compact Sobolev embeddings from `PaperLib.Analysis.Sobolev.{ComplexInterval.Basic, ComplexInterval.SecondOrder, ComplexInterval.Poincare, IntervalWirtinger}`, plus `Mathlib.Analysis.InnerProductSpace.LaxMilgram`.
- **Contraction semigroups and spectral stability**: `TauCeti.Semigroups.{ContractionSemigroup, StronglyContinuousSemigroup, IsClassicalSolution, IsMildSolution}`, Lumer–Phillips generation (`TauCeti.Analysis.Semigroups.Generation.LumerPhillips`), Hilbert dissipativity (`TauCeti.Analysis.Semigroups.Dissipative.Hilbert`), and semigroup stability theorems from `PaperLib.Analysis.Semigroups.{ArendtBatty, GearhartPruss, BorichevTomilov}`.

## Module Map (`namespace Papers.arxiv_2310_08290`)

- [`Papers/arxiv_2310_08290/`](Papers/arxiv_2310_08290/): public export of all 11 modules.
- [`SobolevInterval.lean`](Papers/arxiv_2310_08290/SobolevInterval.lean): complex 1D `L²`, `H¹`, `H¹_L`, `H¹_R`, `H¹₀`, and `H²` spaces, continuous traces `evalLeftL`/`evalRightL`, integration by parts, Rellich–Kondrachov compactness, Poincaré inequalities (`poincareConstZero`, `poincareConstLeft`), and weak Poisson regularity (`isInH2_of_weak_poisson`).
- [`Defs.lean`](Papers/arxiv_2310_08290/Defs.lean): `TransmissionCoefficients`, piecewise profiles (`d₁Fun`, `c₁Fun`, `d₂Fun`, `c₂Fun`), `EnergySpace`, norm equivalence, `InOperatorDomain`/`operatorDomain`, `systemOperator`, dissipativity identity `(2.6)` (`re_inner_systemOperator_self`), and non-degenerate fixtures (`exampleCoeffsExp`, `exampleCoeffsPoly`, `exampleDomainState`).
- [`WellPosedness.lean`](Papers/arxiv_2310_08290/WellPosedness.lean): variational forms (`theta1Form`, `theta2Form`, `lambdaForm`, `rhsFunctional`) for `(2.19)`, Lax–Milgram inversion (`zero_mem_resolventSet_systemOperator`, `isCompactOperator_resolvent_zero_systemOperator`), Proposition 2.1 (`systemSemigroup`), energy dissipation identity `(2.2)`, and Theorem 2.2 (`wellPosedness_classical`, `wellPosedness_mild`).
- [`SpectralUniqueness.lean`](Papers/arxiv_2310_08290/SpectralUniqueness.lean): 1D Banach-space Grönwall uniqueness and Section 3 imaginary-axis eigenvalue triviality (`eq_zero_of_systemOperator_eq_imag_smul`).
- [`AppendixAndErrata.lean`](Papers/arxiv_2310_08290/AppendixAndErrata.lean): Definition A.1 (`IsStronglyStableContractionSemigroup`, `IsExponentiallyStableContractionSemigroup`, `IsUniformPolynomiallyStableLiteral`, `IsPolynomiallyStableContractionSemigroup`), Theorems A.2–A.4 (`appendix_arendt_batty`, `appendix_huang_pruss`, `appendix_borichev_tomilov`, `appendix_borichev_tomilov_isBigO`), and all six counterexamples.
- [`FrequencyMultipliers.lean`](Papers/arxiv_2310_08290/FrequencyMultipliers.lean): repaired cutoff admissibility (`ValidCutoffStep`, `defaultCutoffStep`), cubic-Hermite `C¹` cutoffs `cutoffTheta1`–`cutoffTheta5`, `FreqResolventSeq`, uniform `L²` bounds `(4.13)–(4.14)`, and Lemma 4.3 (`eta_damping_isLittleO`, `freq_phi_damping_isLittleO`).
- [`InterfaceMultipliers.lean`](Papers/arxiv_2310_08290/InterfaceMultipliers.lean): Lemma 4.4 (`deriv_phi_cutoff_isLittleO`), Lemma 4.5 (`deriv_psi_cutoff_asymptotic`), and Lemma 4.6 (`xi_cutoff_asymptotic`).
- [`BoundaryMultipliers.lean`](Papers/arxiv_2310_08290/BoundaryMultipliers.lean): Remark 4.7 (`quadBoundaryMultiplier`), Lemma 4.8 (`eta_boundary_isBigO`, `xi_psiDeriv_boundary_isBigO`), and Lemma 4.9 (`right_multiplier_identity_isLittleO`).
- [`LeftBoundaryEstimates.lean`](Papers/arxiv_2310_08290/LeftBoundaryEstimates.lean): Lemma 4.10 exterior right-subinterval energy bounds (`right_energy_left_boundary_asymptotic`, `right_energy_right_boundary_asymptotic`).
- [`InterfaceAndLeftEstimates.lean`](Papers/arxiv_2310_08290/InterfaceAndLeftEstimates.lean): Lemma 4.11 (`interface_trace_asymptotic`) and Lemma 4.12 (`left_subinterval_energy_asymptotic`).
- [`StabilityRates.lean`](Papers/arxiv_2310_08290/StabilityRates.lean): Theorem 3.1 (`systemSemigroup_strong_stability`, `systemSemigroup_tendsto_zero`), high-frequency contradiction (`freqResolventSeq_tendsto_zero`), Theorem 4.1 (`systemSemigroup_exponential_stability`, `systemSemigroup_exponential_decay_rate`), Theorem 4.2 (`systemSemigroup_polynomial_stability`, `systemSemigroup_isPolynomiallyStable`), and joint non-vacuity witnesses (`exampleCoeffsExp_satisfies_exponential_stability`, `exampleCoeffsPoly_satisfies_polynomial_stability`).

## Key Results & Joint Non-Vacuity

- **Well-posedness (`WellPosedness.lean`)**: `systemSemigroup` (Proposition 2.1), `wellPosedness_classical`, `wellPosedness_mild` (Theorem 2.2).
- **Strong stability (`StabilityRates.lean`)**: `systemSemigroup_strong_stability` and `systemSemigroup_tendsto_zero` (Theorem 3.1).
- **Exponential stability (`StabilityRates.lean`)**: `systemSemigroup_exponential_stability` and `systemSemigroup_exponential_decay_rate` when `a₂ = 1` (Theorem 4.1).
- **Polynomial stability (`StabilityRates.lean`)**: `systemSemigroup_polynomial_stability` and `systemSemigroup_isPolynomiallyStable` giving `E(t) ≤ (C / t) ‖U₀‖²_{D(A)}` (Theorem 4.2).
- **Joint non-vacuity (`StabilityRates.lean`)**: `exampleCoeffsExp_satisfies_exponential_stability` and `exampleCoeffsPoly_satisfies_polynomial_stability` verify on concrete parameter tuples with nonzero domain states that all hypotheses hold simultaneously in both regimes (`a₂ = 1` and `a₂ = 2 ≠ 1`).

## Formalization Notes

Every statement discrepancy below targets compiled TeX in `arXiv:2310.08290v1` (`probl__me_de_transmission.tex`) and has a formal counterexample and sharp repair proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) in `Papers/arxiv_2310_08290/AppendixAndErrata.lean`.

1. **Standing Coercivity Bound `(1.6)–(1.7)`**:
   - **Source location**: `probl__me_de_transmission.tex:175–181` (used in the energy norm at `probl__me_de_transmission.tex:219` and coercivity of `ϑ₁` in Proposition 2.1 at `probl__me_de_transmission.tex:313`).
   - **Statement discrepancy**: Equation `(1.6)` writes `|c₁| < 1 / C₀`, where `(1.7)` defines `C₀ = L₀² / π²` as the optimal Poincaré constant on `H¹₀(0, L₀)`. However: (i) the displacement components `u, y` lie in `H¹_L(0, L₀)` (vanishing only at `x = 0`, not at `x = L₀`), where the sharp Poincaré constant is `C_L(L₀) = 4 L₀² / π² = 4 C₀`; and (ii) the quadratic energy norm `(2.3)` and sesquilinear form `ϑ₁` weight `‖u_x‖²` by `a₁ > 0` while `‖y_x‖²` has weight `1`, so positive-definiteness requires controlling `2 |c₁| ‖u‖ ‖y‖` by `a₁ ‖u_x‖² + ‖y_x‖²`, which needs a factor of `√a₁`.
   - **Counterexamples (`AppendixAndErrata.lean`)**:
     - `Papers.arxiv_2310_08290.errata1_counterexample_poincare_factor`: for `a₁ = a₂ = 1`, `L₀ = 1`, `L = 2`, `c₁ = -9` satisfies `|c₁| < 1 / C₀ = π²`, yet there exists a nonzero state satisfying `u(1) = φ(1)`, `y(1) = ψ(1)` with `literalEnergySq < 0`.
     - `Papers.arxiv_2310_08290.errata1_counterexample_wave_speed`: even on `H¹₀(0, 1)` (`φ = ψ = 0`), choosing `a₁ = 1 / 900` and `c₁ = -1` (`|c₁| < π² = 1 / C₀`) yields nonzero `u, y ∈ H¹₀(0, 1)` with `literalEnergySq < 0`.
   - **Formalization repair**: `TransmissionCoefficients.c₁_lt` (`Defs.lean`) enforces `|c₁| < Real.sqrt a₁ / poincareConstLeft L₀` with `poincareConstLeft L₀ = 4 * L₀ ^ 2 / Real.pi ^ 2`, which ensures norm equivalence (`energyNorm_sq_equiv_rawNormSq`) and coercivity of `ϑ₁` in `WellPosedness.lean`.

2. **Displayed Operator Domain `D(\mathcal{A})`**:
   - **Source location**: `probl__me_de_transmission.tex:239–243`.
   - **Statement discrepancy**: The displayed definition of `D(\mathcal{A})` repeats the displacement transmission conditions `u(L₀) = φ(L₀)` and `y(L₀) = ψ(L₀)` (already part of `\mathcal{H}`) while omitting: (i) the velocity transmission conditions `v(L₀) = η(L₀)` and `z(L₀) = ξ(L₀)` required so that `\mathcal{A} U ∈ \mathcal{H}`; and (ii) the flux transmission conditions `(1.3)` (`probl__me_de_transmission.tex:141–143`), `a₁ u_x(L₀) = a₂ φ_x(L₀)` and `y_x(L₀) = ψ_x(L₀)`, which are used in the dissipativity identity `(2.6)`, the variational derivation `(2.15)–(2.19)`, Section 3 Step 2 `(3.18)`, and Lemma 4.11.
   - **Counterexample (`AppendixAndErrata.lean`)**: `Papers.arxiv_2310_08290.errata2_counterexample_literal_domain` witnesses on `exampleCoeffsExp` both that (i) states in `InLiteralOperatorDomain` can violate `v(L₀) = η(L₀)` (so `\mathcal{A} U ∉ \mathcal{H}`), and (ii) even when `v(L₀) = η(L₀)` and `z(L₀) = ξ(L₀)` hold, omitting the flux transmission conditions allows `Re ⟪\mathcal{A} U₂, U₂⟫_{\mathcal{H}} > 0`, contradicting dissipativity `(2.6)`.
   - **Formalization repair**: `InOperatorDomain` and `operatorDomain` (`Defs.lean`) include `v(L₀) = η(L₀)`, `z(L₀) = ξ(L₀)`, `a₁ u_x(L₀) = a₂ φ_x(L₀)`, and `y_x(L₀) = ψ_x(L₀)`.

3. **Cutoff Step Parameter `δ` in Section 4**:
   - **Source location**: `probl__me_de_transmission.tex:608`, `probl__me_de_transmission.tex:645`, `probl__me_de_transmission.tex:745`, `probl__me_de_transmission.tex:809`, `probl__me_de_transmission.tex:921`, `probl__me_de_transmission.tex:941`, `probl__me_de_transmission.tex:1045`, `probl__me_de_transmission.tex:1089` (Lemmas 4.4–4.6, Lemma 4.8, the construction of `θ₄, θ₅`, and Lemmas 4.10–4.12; 4.7 is Remark 4.7).
   - **Statement discrepancy**: Those statements assume `max(β₂, (β₃ - β₂)/5) < δ < β₄`. Whenever `(β₃ - β₂)/5 < δ`, one has `β₃ - 2δ < β₂ + 3δ`, which inverts `[β₂ + 3δ, β₃ - 2δ]` and overlaps `[L₀, β₂ + 3δ]` with `[β₃ - 2δ, L]`, preventing the existence of `θ₄, θ₅`. Furthermore, `δ < β₄` omits the upper bound `δ < β₄ - β₃` needed for `β₃ < β₄ - δ` so that `(β₂ + 2δ, β₃ - δ) ⊂ (β₂ + δ, β₄ - δ)` and `θ₂, θ₃` vanish outside `(β₂, β₄)`.
   - **Counterexample (`AppendixAndErrata.lean`)**: `Papers.arxiv_2310_08290.errata3_counterexample_cutoff_step` proves that for every `P : TransmissionCoefficients` an admissible `δ` satisfying the literal inequality exists, forces `β₃ - 2δ < β₂ + 3δ`, and precludes any function `θ₄ : ℝ → ℝ` equal to `1` on `[L₀, β₂ + 3δ]` and `0` on `[β₃ - 2δ, L]`.
   - **Formalization repair**: `ValidCutoffStep P δ` (`FrequencyMultipliers.lean`) requires `0 < δ`, `δ < (β₃ - β₂) / 5`, and `δ < β₄ - β₃`, canonically inhabited for every `P` by `defaultCutoffStep P`; Theorems 4.1 and 4.2 are unaffected.

4. **Appendix Definition A.1(3) Polynomial Stability Norm**:
   - **Source location**: `probl__me_de_transmission.tex:1226–1230`.
   - **Statement discrepancy**: Definition A.1(3) defines polynomial stability via `‖e^{t A} x₀‖_{\mathcal{H}} ≤ C t^{-α} ‖x₀‖_{\mathcal{H}}` for all `t > 0` and all `x₀ ∈ \mathcal{H}` (`IsUniformPolynomiallyStableLiteral`). Choosing `t₀ > 0` with `C t₀^{-α} ≤ 1/2` forces `‖e^{t₀ A}‖ ≤ 1/2 < 1`, which by the semigroup property implies uniform exponential stability and excludes polynomially stable non-exponential semigroups. Both Theorem 4.2 (`probl__me_de_transmission.tex:542`) and Theorem A.4 (`probl__me_de_transmission.tex:1260`) instead measure initial data in the `D(A)` graph norm `‖x₀‖_{D(A)}` for `x₀ ∈ D(A)`.
   - **Counterexamples (`AppendixAndErrata.lean`)**:
     - `Papers.arxiv_2310_08290.errata4_literal_poly_forces_exponential`: proves `IsUniformPolynomiallyStableLiteral S → IsExponentiallyStableContractionSemigroup S` on any complex Hilbert space.
     - `Papers.arxiv_2310_08290.errata4_counterexample_semigroup`: constructs the diagonal contraction semigroup `(S(t) x)_n = e^{(-1/(n+1) + i(n+1)) t} x_n` on `ℓ²(ℕ; ℂ)`, proving it satisfies graph-norm polynomial stability (`C = 1, α = 1`) while failing both exponential stability and `IsUniformPolynomiallyStableLiteral`.
   - **Formalization repair**: `IsPolynomiallyStableContractionSemigroup` (`AppendixAndErrata.lean`) replaces `‖x₀‖_{\mathcal{H}}` with the `D(A)` graph norm `Real.sqrt (‖x₀‖ ^ 2 + ‖A x₀‖ ^ 2)` for `x₀ ∈ D(A)`, matching Theorems 4.2 and A.4.

5. **Additional Notes**:
   - **Exponent `ℓ` in `(4.1)` (`probl__me_de_transmission.tex:550`)**: Equation `(4.1)` prints `ℓ = 1` for Theorem 4.2, whereas the proof (`probl__me_de_transmission.tex:1173–1199`) and Theorem A.4 (`probl__me_de_transmission.tex:1260`) take `ℓ = 2` so that `‖(iλ I - \mathcal{A})⁻¹‖ = O(|λ|²)` yields energy decay `E(t) ≤ (C / t) ‖U₀‖²_{D(\mathcal{A})}` (`t^{-2/ℓ} = t⁻¹`).
   - **Directionality of Theorem 4.1 (`probl__me_de_transmission.tex:531–537`)**: While the abstract (`probl__me_de_transmission.tex:98`), introduction (`probl__me_de_transmission.tex:184`), and conclusion (`probl__me_de_transmission.tex:1203`) refer to exponential stability `"if and only if"` `a₂ = 1`, Theorem 4.1 states and proves only the sufficiency implication `a₂ = 1 →` exponential stability, and Section 5 Open Problem 1 (`probl__me_de_transmission.tex:1205`) explicitly notes that proving optimality of the `t⁻¹` decay rate for `a₂ ≠ 1` remains open. Theorem 4.2 (`systemSemigroup_polynomial_stability`) holds unconditionally for every `P : TransmissionCoefficients` (and specializes to `a₂ ≠ 1`).
