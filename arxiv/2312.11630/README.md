# Pseudospectrum of de Sitter Black Holes (`arXiv:2312.11630v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Kyriakos Destounis, Valentin Boyanov, and Rodrigo Panosso Macedo, *Pseudospectrum of de Sitter black holes* (`arXiv:2312.11630v2`, Phys. Rev. D 109, 044023 (2024)).

## Source & Attribution

- **Title**: *Pseudospectrum of de Sitter black holes*
- **Author(s)**: Kyriakos Destounis, Valentin Boyanov, Rodrigo Panosso Macedo
- **Copyright**: Copyright © 2023 Kyriakos Destounis, Valentin Boyanov, Rodrigo Panosso Macedo (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.11630 (`arXiv:2312.11630v2`); DOI: https://doi.org/10.1103/PhysRevD.109.044023; Phys. Rev. D 109, 044023 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Deductive scope**: Every theorem in `Papers.arxiv_2312_11630` compiles with zero `sorry`s strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), formalizing the analytical framework and mathematical propositions in Sections 2 and 3 of `dS_pseudospectrum.tex` (`arXiv:2312.11630v2`):
  - Sub-extremal Reissner–Nordström–de Sitter (RNdS) and Schwarzschild–de Sitter (SdS) spacetime parameterizations, extremal limits, and minimal-gauge hyperboloidal geometry (`w > 0`, `|γ| ≤ 1` on `[χ_Λ, 1]`).
  - Spherical harmonic angular separation, Klein–Gordon wave-equation transformation to the first-order hyperboloidal evolution system `u_{,τ} = i L u`, and ingoing/outgoing horizon boundary conditions.
  - Abstract operator `ε`-pseudospectrum, eigenvalue condition number `κ`, normal-operator stability (`κ = 1` and concentric `ε`-ball characterization), sharp first-order eigenvalue derivative bound, discrete `H`-adjoint, and induced energy norm.
  - Positive-definiteness of the scalar energy norm for `ℓ ≥ 1`, horizon-flux energy dissipation, and energy conservation / real spectrum for the `L₂ = 0` conservative truncation.
  - Complete `ℓ = 0` zero-mode analysis: sign change of `q₀` in SdS, `φ₀(χ) = 1/χ` lying in `ker L`, Picone weighted-square factorization showing positive-semidefiniteness with zero-energy radical `ℂ · (1/χ, 0)`, singularity of the `ℓ = 0` Gram matrix vs. positive definiteness for `ℓ ≥ 1`, unboundedness of `δL₁` on the zero mode, and grid-refinement blowup `‖δL₁‖_E⁻¹ → 0` as `λ₀ → 0⁺`.
  - Near-extremal RNdS charge bounds and existence, parameter existence for the RNdS configurations in Fig. 8, fundamental mode gap stability, and overtaking instability mechanisms with a concrete `2 × 2` complex matrix witness.
- **Outside deductive scope**: Empirical Chebyshev spectral discretization computations and numerical plots (Figs. 1–8 of `dS_pseudospectrum.tex` at grid sizes `N = 100..250`), together with heuristic remarks about limiting numerical values as `ℓ → 0` (`dS_pseudospectrum.tex:373, 399`) and empirical random/cosine QNM eigenvalue sweeps (`dS_pseudospectrum.tex:447-453, 475-477`), lie outside deductive scope. The analytical mechanisms underlying these experiments (Gram matrix singularity, discrete perturbation norm blowup, exact spacetime parameter existence for Figs. 6–8, and overtaking instability) are formalized rigorously.
- **Source discrepancies**: Nine minor formulation/typographical discrepancies in `arXiv:2312.11630v2` (`dS_pseudospectrum.tex`) are logged with compiling counterexamples and repaired theorems in [Formalization Notes](#formalization-notes).

## Module Map

All declarations live strictly in `namespace Papers.arxiv_2312_11630`.

| File | Coverage | Key Declarations |
| :--- | :--- | :--- |
| [Papers/arxiv_2312_11630/](Papers/arxiv_2312_11630/) | Umbrella export | Publicly re-exports all six modules below |
| [Spacetime.lean](Papers/arxiv_2312_11630/Spacetime.lean) | Secs. 2.1–2.2 | `horizonRedshift_eq_factorized`, `SubextremalRNdS`, `hasDerivAt_tortoiseX`, `hasDerivAt_heightH`, `one_sub_metricGamma_sq_eq`, `metricW_pos_on_Icc`, `abs_metricGamma_le_one_on_Icc`, `metricP_no_lam_false` |
| [Pseudospectrum.lean](Papers/arxiv_2312_11630/Pseudospectrum.lean) | Secs. 2.4–2.5, 3.1.1 | `opPseudospectrum_matrix_eq_exists_add_spectrum`, `condNumber_eq_one_of_isStarNormal`, `pseudospectrum_normal_eq_iUnion_ball`, `deriv_eigenvalue_norm_le_condNumber`, `condNumber_bound_finite_eps_false`, `energyAdjoint`, `isGreatest_spectrum_energyAdjoint_mul_self`, `posSemidef_singular_of_zero_norm` |
| [KleinGordon.lean](Papers/arxiv_2312_11630/KleinGordon.lean) | Secs. 2.1–2.4 | `rn_params_unique_of_roots`, `sds_params_unique_of_roots`, `conformalRescaling_eq_of_lam_eq_rh`, `conformalRescaling_naive_xi_false`, `sphericalHarmonic_laplacian_eq`, `kleinGordon_separation_sphericalHarmonic`, `wave_eq_hyperboloidal_transform`, `hyperboloidal_ingoing_bc_tendsto_rh`, `hyperboloidal_outgoing_bc_tendsto_rL`, `outgoing_bc_cauchy_horizon_ne_zero` |
| [WaveOperator.lean](Papers/arxiv_2312_11630/WaveOperator.lean) | Secs. 2.3–2.4, 3.1.2 | `potentialQ_pos_on_Icc`, `opL`, `opLZeroL2`, `waveEvolution_fourier_iff`, `hyperboloidal_wave_eq_iff_opL`, `opL_potential_pert_eq`, `energyNormSq_nonneg_of_ell_pos`, `energyNormSq_eq_zero_iff_of_ell_pos`, `energyInner_opLZeroL2_eq`, `energyNormSq_dissipation_nonpos`, `energyInner_paper_sesq_false`, `opL_potential_pert_naive_ne` |
| [ZeroMode.lean](Papers/arxiv_2312_11630/ZeroMode.lean) | Secs. 3.1.1–3.1.2 | `sdsSample_potentialQ_zero_sign_change`, `opL_zeroMode_eq_zero`, `kleinGordonStaticSpher_const_zeroMode`, `hasDerivAt_ellZero_picone`, `energyNormSq_eq_zero_iff_of_ell_zero`, `energyGramMatrix_singular_of_zeroMode`, `energyGramMatrix_posDef_of_ell_pos`, `no_energyNorm_bound_potentialPertOp_ell_zero`, `tendsto_inv_inducedEnergyNorm_zero`, `opLZeroL2_nonzero_eigenmode_real_ell_zero`, `eq277_matrix_evolution_false`, `eq308_zero_mode_eq_false`, `zeroMode_eq320_deriv_ne` |
| [Instability.lean](Papers/arxiv_2312_11630/Instability.lean) | Secs. 3.2–3.3 | `chargeSq_lt_extremalChargeSq`, `tendsto_horizonChargeSq_extremal`, `exists_near_extremal_rnds`, `exists_rnds_overtaking_params`, `overtaking_params_energyNorm_posDef`, `fundamental_mode_no_overtaking_stable`, `overtaking_instability_of_unperturbed_re_sep`, `overtaking_instability_matrix_witness` |

## Verification

Run from the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2312_11630'
lake exe axioms --module 'Papers.arxiv_2312_11630'
```

## Formalization Notes

This file logs minor typographical and formulation discrepancies found while formalizing Kyriakos Destounis, Valentin Boyanov, and Rodrigo Panosso Macedo, *Pseudospectrum of de Sitter black holes* (`arXiv:2312.11630v2`, `dS_pseudospectrum.tex`). Each item below includes a compiling counterexample theorem in `Papers.arxiv_2312_11630` under the paper's standing assumptions alongside the sharp repaired theorem.

---

### 1. Conformal rescaling factor `Ξ` (`dS_pseudospectrum.tex:156`)

- **Compiled statement**: In Sec. 2.2 (`dS_pseudospectrum.tex:156–159`), the conformal rescaling `ds² = Ξ² d\bar{s}²` with `d\bar{s}² = -p(χ) dτ² + 2γ(χ) dτ dχ + w(χ) dχ² + (r_h² / λ²) dΩ²` writes `Ξ = σ / λ` (using an unintroduced symbol `σ` for the compact radial coordinate `χ`).
- **Discrepancy and resolution**: Under the coordinate map `r = r_h / χ`, the angular block of `ds²` is `(r_h / χ)² dΩ²`. Setting `Ξ = χ / λ` yields `Ξ² (r_h / λ)² = χ² r_h² / λ⁴ ≠ (r_h / χ)²` even when `λ = r_h = 1` (at `χ = 1/2`, `1/4 ≠ 4`). When `λ = r_h`, the exact conformal factor is `Ξ = r_h / χ` (or `Ξ = λ / χ` with `(r_h / λ)² dΩ²` matching the sphere block; for general `λ > 0`, the `(t, r)` block pulls back with prefactor `λ r_h / χ²`).
- **Lean counterexample & repair** ([KleinGordon.lean](Papers/arxiv_2312_11630/KleinGordon.lean)):
  - Counterexample: `conformalRescaling_naive_xi_false`
  - Repaired theorems: `schwLineElemTR_pullback_hyperboloidal`, `conformalRescaling_eq_of_lam_eq_rh`

---

### 2. Missing `λ / r_h` factor in explicit `p(χ)` formula (`dS_pseudospectrum.tex:168`)

- **Compiled statement**: `eq:func_p` writes
  `p(χ) = (r_h² Λ / 3) (1 - χ)(1 - χ/χ_c)(χ/χ_Λ - 1)(1 - χ/χ_o)`
  alongside `x(χ) = r_*(r(χ)) / λ` and `p = -1 / x'(χ)`.
- **Discrepancy and resolution**: Because `x(χ)` carries `1 / λ`, `-1 / x'(χ)` carries the prefactor `λ r_h Λ / 3`, not `r_h² Λ / 3`. The two agree when `λ = r_h`, but differ whenever `λ ≠ r_h`. On `sdsSample` (`r_h = 1`, `r_Λ = 10`, `r_c = 0`) with `λ = 2` at `χ = 1/2`, the `λ`-free formula evaluates to `13/111`, whereas `-(deriv (p.tortoiseX 2) (1/2))⁻¹ = 26/111`.
- **Lean counterexample & repair** ([Spacetime.lean](Papers/arxiv_2312_11630/Spacetime.lean)):
  - Counterexample: `metricP_no_lam_false`
  - Repaired definition & theorem: `SubextremalRNdS.metricP`, `SubextremalRNdS.hasDerivAt_tortoiseX`

---

### 3. Outgoing boundary condition evaluated at `r = r_c` (`dS_pseudospectrum.tex:202`)

- **Compiled statement**: `outgoing` prints `(ψ_{,t} + ψ_{,r_*})|_{r = r_c} = 0` for the purely outgoing boundary condition at the cosmological horizon.
- **Discrepancy and resolution**: `r_c` denotes the Cauchy horizon (`dS_pseudospectrum.tex:101`), whereas the cosmological horizon is `r = r_Λ` (`χ = χ_Λ`). In the hyperboloidal minimal gauge with `r_c ≠ 0`, `p(χ_c) = 0` and `γ(χ_c) = -1` (matching the `+` sign of `x_c` in `H = x_h + x_c - x_Λ - x_reg`), so `λ⁻¹ ((1 - γ(χ_c)) u_τ - p(χ_c) u_χ) = (2 / λ) u_τ ≠ 0` whenever `λ ≠ 0` and `u_τ ≠ 0`. Evaluating at the cosmological horizon `χ = χ_Λ` (`r → r_Λ⁻`), where `p(χ_Λ) = 0` and `γ(χ_Λ) = +1`, makes the outgoing characteristic derivative vanish identically.
- **Lean counterexamples & repairs** ([KleinGordon.lean](Papers/arxiv_2312_11630/KleinGordon.lean)):
  - Counterexamples: `metricP_cauchy_horizon`, `metricGamma_cauchy_horizon`, `outgoing_bc_cauchy_horizon_ne_zero`, `rndsSample_outgoing_bc_cauchy_horizon_ne_zero`
  - Repaired theorems: `hyperboloidal_outgoing_bc_at_horizon`, `hyperboloidal_outgoing_bc_tendsto_rL`

---

### 4. Sesquilinear energy scalar product notation and conjugation order (`dS_pseudospectrum.tex:251–256`)

- **Compiled statement**: `energy norm scalar` prints
  `|⟨u, v⟩|_E = (1/2) ∫_{χ_Λ}^{χ_h} (w(χ) φ_v^* φ_u + p(χ) ∂_χ ψ_u^* ∂_χ ψ_v + q(χ) ψ_u^* ψ_v) dχ`.
- **Discrepancy and resolution**: (i) The left-hand side carries absolute-value bars `|⟨u, v⟩|_E`, whereas the right-hand side is complex-valued (and in general non-real); (ii) the first integrand term conjugates `φ_v` instead of `φ_u`, which disagrees with the conjugation order `ψ_u^* ψ_v` in the spatial/potential terms and breaks conjugate-linearity in `u` and `ℂ`-linearity in `v` whenever both `ψ` and `φ` components are nonzero. Using `⟨u, v⟩_E` with `φ_u^* φ_v` restores Hermitian sesquilinearity.
- **Lean counterexample & repairs** ([WaveOperator.lean](Papers/arxiv_2312_11630/WaveOperator.lean)):
  - Counterexample: `energyInner_paper_sesq_false`
  - Repaired definition & theorems: `energyInner`, `energyInner_conj_symm`, `energyInner_add_left`, `energyInner_add_right`, `energyInner_smul_left`, `energyInner_smul_right`

---

### 5. Finite-`ε` global eigenvalue bound `|ω_n(ε) - ω_n| ≤ ε κ_n` (`dS_pseudospectrum.tex:263`)

- **Compiled statement**: For a perturbed operator `L + ε δL` (`‖δL‖ = 1`, `ε > 0`), `dS_pseudospectrum.tex:261–264` states globally that `|ω_n(ε) - ω_n| ≤ ε κ_n`.
- **Discrepancy and resolution**: For non-normal operators, `|ω_n(ε) - ω_n| ≤ ε κ_n` holds only asymptotically to first order (`‖ω'(0)‖ ≤ κ_n ‖δL‖`) for a differentiable simple eigenvalue branch, not globally at finite `ε > 0`, even when `κ_n = 1` at the unperturbed simple eigenvalue `ω_n`. On a `3 × 3` complex matrix `counterexL` with simple eigenvalues `{0, 4/5, 6/5}` and coinciding unit left/right eigenvector `e₀` at `0` (`κ(0) = 1`), the unit-norm perturbation `counterexE` at `ε = 1/5` shifts `0` along a continuous real branch to `-1`, and every eigenvalue `μ` of `counterexL + (1/5) counterexE` satisfies `1 ≤ ‖μ - 0‖ > 1/5 = ε κ`.
- **Lean counterexamples & repairs** ([Pseudospectrum.lean](Papers/arxiv_2312_11630/Pseudospectrum.lean)):
  - Counterexamples: `condNumber_bound_finite_eps_false`, `exists_continuous_eigenvalue_branch_counterex`
  - Repaired theorems: `deriv_eigenvalue_norm_le_condNumber`, `deriv_eigenvalue_norm_le_condNumber_of_norm_le_one`, `eigenvalue_dist_le_of_normal_matrix`

---

### 6. Discrete energy scalar product matrix representation (`dS_pseudospectrum.tex:277`)

- **Compiled statement**: `matrix evolution` prints `|⟨u, v⟩|_E = ⟨u|Ĥ|u⟩`.
- **Discrepancy and resolution**: In addition to the outer `|·|` bars on the left-hand side, the right-hand side writes `|u⟩` instead of `|v⟩` in the second ket, violating linearity in `v` (corrected form: `⟨u, v⟩_E = ⟨u|Ĥ|v⟩`). For `H = I₂`, `u = (1, 0)ᵀ`, `v = (0, 0)ᵀ`, `⟨u|Ĥ|v⟩ = 0 ≠ 1 = ⟨u|Ĥ|u⟩`.
- **Lean counterexample & repairs** ([ZeroMode.lean](Papers/arxiv_2312_11630/ZeroMode.lean)):
  - Counterexample: `eq277_matrix_evolution_false`
  - Repaired definition & theorems: `energyGramMatrix`, `energyGramMatrix_isHermitian`, `energyGramMatrix_posSemidef_of_ell_zero`, `energyGramMatrix_posDef_of_ell_pos`

---

### 7. Missing factor `φ₀(χ)` in the zero-mode ODE (`dS_pseudospectrum.tex:308`)

- **Compiled statement**: `zero_mode equation` prints `d/dχ (p(χ) φ₀'(χ)) - q₀(χ) = 0`.
- **Discrepancy and resolution**: The linear Sturm–Liouville zero-mode equation `(p(χ) φ₀'(χ))' - q₀(χ) φ₀(χ) = 0` drops `φ₀(χ)` multiplying `q₀(χ)`. On `sdsSample` (`λ = r_h = 1`) at `χ = 1/2` with `φ₀(χ) = 1/χ`, `(p φ₀')'(1/2) - q₀(1/2) = 47/111 ≠ 0`, whereas `(p φ₀')'(1/2) - q₀(1/2) φ₀(1/2) = 0`.
- **Lean counterexample & repair** ([ZeroMode.lean](Papers/arxiv_2312_11630/ZeroMode.lean)):
  - Counterexample: `eq308_zero_mode_eq_false`
  - Repaired theorem: `deriv_metricP_deriv_zeroMode_sub_eq_zero`

---

### 8. Antiderivative bracket for `‖φ₀‖_E²` (`dS_pseudospectrum.tex:320`)

- **Compiled statement**: `dS_pseudospectrum.tex:320` evaluates
  `‖φ₀‖_E² = (r_h² Λ / (3 χ³)) [1 - χ² (1 + r_Λ/r_h + (r_Λ/r_h)²)]|_{χ_h}^{χ_Λ} = 0`.
- **Discrepancy and resolution**: Relative to the exact antiderivative `-(1/2) p(χ) / χ³` of `(1/2)(p(χ) |φ₀'(χ)|² + q₀(χ) |φ₀(χ)|²)` in `energy norm`, the printed bracket `F₃₂₀(χ)` (i) omits the `1/2` energy prefactor, (ii) omits the additive integration constant `(r_h² Λ / 6)(r_Λ / r_h)(1 + r_Λ / r_h)`, and (iii) reverses the integration limits `|_{χ_h}^{χ_Λ}` relative to `∫_{χ_Λ}^{χ_h}`. While the endpoint difference `F₃₂₀(χ_Λ) - F₃₂₀(1)` still evaluates to `0` because `F₃₂₀(χ_Λ) = F₃₂₀(1) = 0`, at `χ = 1/2` on `sdsSample` (`λ = r_h = 1`) one has `F₃₂₀'(1/2) = 2 * integrand(1/2)` and `(-F₃₂₀)'(1/2) = -2 * integrand(1/2) ≠ integrand(1/2)`.
- **Lean counterexamples & repairs** ([ZeroMode.lean](Papers/arxiv_2312_11630/ZeroMode.lean)):
  - Verification & counterexamples: `zeroMode_eq320_eval_zero`, `zeroMode_eq320_deriv_ne`
  - Repaired theorems: `hasDerivAt_zeroMode_primitive`, `energyNormSq_zeroMode_eq_zero`

---

### 9. Missing `-i` prefactor in potential perturbation `δL₁` (`dS_pseudospectrum.tex:348–358`)

- **Compiled statement**: `perturbed potential normalisation` writes `L → L + ε δL` with `δL = δL₁ / ‖δL₁‖_E` and `δL₁ = [[0, 0], [-δq(χ)/w(χ), 0]]`.
- **Discrepancy and resolution**: Because `L = (1/i) [[0, 1], [L₁, L₂]] = -i [[0, 1], [L₁, L₂]]` (`matrix_evolution`, `dS_pseudospectrum.tex:212`), shifting `q ↦ q + δq` inside `L₁` shifts the evolution operator `L` by `-i δL₁`, not `+δL₁`. Since `‖-i δL₁‖_E = ‖δL₁‖_E`, the normalized perturbation amplitude `ε / ‖δL₁‖_E` is unchanged, while the matrix operator shift itself requires the `-i` factor.
- **Lean counterexample & repair** ([WaveOperator.lean](Papers/arxiv_2312_11630/WaveOperator.lean)):
  - Counterexample: `opL_potential_pert_naive_ne`
  - Repaired theorem: `opL_potential_pert_eq`
