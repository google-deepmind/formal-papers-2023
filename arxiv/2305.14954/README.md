# Formalization of `arXiv:2305.14954`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record discrepancies identified during formalization of the compiled LaTeX source
`main.tex` (`arXiv:2305.14954`, submitted 2023-05-24, stopping at
`\end{document}`). All counterexamples and amended theorems below are formalized on genuine system
carriers satisfying every standing hypothesis in [Errata.lean](Papers/arxiv_2305_14954/Errata.lean).

1. **Missing sign change for `γ < 0` in Equation (86) (`main.tex`, Section 4.2, lines 1024–1028)**
   - **Compiled claim**: Equation (86) writes
     `Γ = ((1 + K̂₁(q₁))(2 K̂₁(2q₁) + K̂₁(q₁))) / (2 K̂₁(q₁)(K̂₁(2q₁) + K̂₁(q₁))) - 1`
     as a single expression applying across both mutual avoidance (`γ > 0`) and mutual attraction
     (`γ < 0`).
   - **Note**: Substituting `γ_c = γ_c^{±} = ± 1 / (ū₁ K̂₁(q₁))` into `Λ`,
     `μ = 1 + γ_c ū₁`, `η`, and `ν` gives the displayed expression only for `γ > 0`
     (`γ_c = γ_c^+`). For `γ < 0` (`γ_c = γ_c^-`), `μ` and `Λ` change signs to
     `Γ^- = -((1 - K̂₁(q₁))(K̂₁(q₁) - 2 K̂₁(2q₁))) / (2 K̂₁(q₁)(K̂₁(q₁) - K̂₁(2q₁))) - 1`.
     At `L = 4`, `ū₁ = ū₂ = 1`, `K = K₁`, `γ_c = γ_c^- < 0` (where `q₁ = π/2`, `K̂₁(q₁) = 2/π`,
     `K̂₁(2q₁) = 0`), true `Γ^- < -1 < 0`, whereas the published formula (86)
     evaluates to `(1 - 2/π)/(4/π) > 0`. (The discussion accompanying Figure 2(b) reflects the
     true `Γ^- < 0` sign rather than the displayed right-hand side of Equation (86).)
   - **Formal counterexample & repair**: `erratum_eq_Gamma_th_neg_counterexample`
     (`publishedStabilityGammaFormula`) and `erratum_eq_Gamma_th_neg_repair` (see also
     `stabilityGamma_ndTopHat_neg_eq`, `stabilityGamma_ndTopHat_neg_lt_zero` in
     [TopHat.lean](Papers/arxiv_2305_14954/TopHat.lean)).

2. **Unequal-density lower sign transition of `Λ(L)` (`main.tex`, Section 4.2, line 1018)**
   - **Compiled claim**: For `γ > 0` and `ū₁ ≠ ū₂`, the text states that `Λ(L)` is negative for
     `2 < L < 3` and becomes positive for `L > 3`.
   - **Note**: Because `r + r⁻¹ > 2` whenever `r = √(ū₂ / ū₁) ≠ 1`, the unequal-density
     sign factor `2 cos(2π/L) + (r + r⁻¹)(1 - 2 cos²(2π/L))` is already strictly positive at
     `L = 3` (where `cos(2π/3) = -1/2`), equaling `(r + r⁻¹)/2 - 1 > 0`. Consequently, the true
     lower transition `L₁` lies strictly in `(8/3, 3)` depending on `ū₁ / ū₂`, so `Λ^+(L) > 0`
     on `(L₁, 3]`. In particular, for the benchmark densities `ū₁ = 0.1`, `ū₂ = 10` at
     `L = 2.9 ∈ (2, 3)`, `Λ^+ > 0`.
   - **Formal counterexample & repair**: `erratum_unequal_pos_below_three_counterexample` and
     `erratum_unequal_pos_sharp_repair` (see `exists_roots_stuartLandauLambda_ndTopHat_pos_unequal`
     in [TopHat.lean](Papers/arxiv_2305_14954/TopHat.lean)).

3. **Equal-density stability cutoff in `Γ^+(L)` (`main.tex`, Section 4.2 line 1028 and Section 4.3 line 1122)**
   - **Compiled claim**: For `γ > 0` and `ū₁ = ū₂`, the text states that small-amplitude patterns
     are unstable for `3 < L < 3.5` and become stable for `L > 3.5`.
   - **Note**: For `γ > 0` and `ū₁ = ū₂ > 0`, `Γ^+(L)` has the sign of
     `2 cos(2π/L) + 1 - sin(2π/L)/(2π/L)`, whose unique root `L_*` on `(2, ∞)` satisfies
     `L_* ∈ (3.48, 3.49)` (strictly below `3.5`). At `L = 3.49 ∈ (3, 3.5)` (with `ū₁ = ū₂ = 1`),
     `Λ^+ > 0`, `Γ^+ > 0`, and all nonzero spatial perturbation eigenvalues `λ̄^{±}(Q)` of the
     linearized amplitude system are strictly negative.
   - **Formal counterexample & repair**: `erratum_equal_pos_stability_below_3_5_counterexample` and
     `erratum_equal_pos_stability_sharp_repair` (see `exists_root_stabilityGamma_ndTopHat_pos` in
     [TopHat.lean](Papers/arxiv_2305_14954/TopHat.lean)).

4. **Sign flip and omitted `γ_c` in the order-`ε³` second-harmonic term of `G` (`main.tex`, Section 3, Equation (61), lines 753 and 765)**
   - **Compiled claim**: Equation (61) prints the coefficient of
     `(A A_X e^{2iq_c x} - A^* A_X^* e^{-2iq_c x})` as
     `+ 8 i q_c L_sym(2q_c) ψ - 4 i q_c K̂(q_c) ρ₂ [1, 1]ᵀ`.
   - **Note**: Expanding `-2 ∂_{xX} L^{γ_c}[w₂]` contributes `-8 i q_c L_sym(2q_c) ψ`
     (with a minus sign rather than `+8 i q_c`), and the quadratic advection cross-terms
     `-∂_x Q^{γ_c}[w₁, ∂_X(K * w₁)] - ∂_X Q^{γ_c}[w₁, ∂_x(K * w₁)]` carry the coupling factor
     `γ_c`, yielding `-4 i q_c γ_c K̂(q_c) ρ₂ [1, 1]ᵀ`. With both corrections, the second-harmonic
     vector `G₂` cancels identically to zero (`8 L_sym(2q_c) ψ = 4 u₁⁻¹ [1, 1]ᵀ =
     -4 γ_c K̂(q_c) ρ₂ [1, 1]ᵀ`), whereas the literal published expression on lines 753 and 765
     is nonzero whenever `γ_c ≠ -1` (for example, at `L = 4`, `ū₁ = ū₂ = 1`, `K = K₁`,
     `γ_c = π / 2`).
   - **Formal counterexample & repair**: `erratum_eq_G_second_harmonic_counterexample`
     (`publishedOrderThreeSecondHarmonic`) and `erratum_eq_G_second_harmonic_repair` (see
     `forcingCoeffG₂_eq_zero` in [WeaklyNonlinearOrderThree.lean](Papers/arxiv_2305_14954/WeaklyNonlinearOrderThree.lean)).

## Source & Attribution

- **Title**: *Weakly nonlinear analysis of a two-species non-local advection-diffusion system*
- **Author(s)**: Valeria Giunta, Thomas Hillen, Mark A. Lewis, Jonathan R. Potts
- **Copyright**: Copyright © 2023 Valeria Giunta, Thomas Hillen, Mark A. Lewis, Jonathan R. Potts (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.14954 (`arXiv:2305.14954v1`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Namespace**: `Papers.arxiv_2305_14954`
- **Source Version**: `arXiv:2305.14954` (submitted 2023-05-24; compiled LaTeX source `main.tex` stopping strictly at `\end{document}` on line 1232; commented-out fragments and the uncompiled `Bifurcation analysis/main.tex` draft are excluded).
- **Formalized Scope**: All analytical mathematical definitions, calculations, lemmas, propositions, and theorems across Sections 1–4.2 are formalized, together with exact parameter-regime verifications for the analytical benchmarks in Section 4.3 and concrete counterexamples plus adjusted formulations for four compiled discrepancies (see `## Formalization Notes`).
- **Out-of-Scope Material**: Numerical PDE simulations, continuation algorithms, figures (`Figs. 1–9`, whose image files are not included in the staged source), and strongly modulated energy-functional steady states cited from earlier work in Sections 4.3–4.4 are numerical/external and lie outside the formal deductive scope.

## Section-to-Module Mapping

| Source Section / Content | Lean Module | Key Declarations |
|---|---|---|
| Section 1–4 core definitions | [Defs.lean](Papers/arxiv_2305_14954/Defs.lean) | `IsSymmetricCompactKernel`, `periodicKernelConv`, `periodicKernelConvC`, `kernelFourierCos`, `topHatKernel`, `ndTopHatKernel`, `IsAdvectionDiffusionSol`, `IsNDAdvectionDiffusionSol`, `linearStabilityMatrix`, `growthRatePlus`/`Minus`, `instabilityThresholdPlus`/`Minus`, `modeVectorRho₂`, `adjointVectorA₂`, `harmonicCoeffPsi₁`/`₂`, `stuartLandauSigma`, `stuartLandauLambda`, `zeroModeCouplingDelta`, `amplitudeNu`, `zeroModeMu`, `amplitudeEta`, `stabilityGamma`, `IsStuartLandauSol`, `IsCoupledAmplitudeSol`, `patternStabilityMatrix`, `patternGrowthRatePlus`/`Minus` |
| Section 2 (`sec:lin_analysis`): nondimensionalization & linear stability | [LinearStability.lean](Papers/arxiv_2305_14954/LinearStability.lean) | `periodicKernelConv_eq_domain_integral`, `mass_conservation`, `homogeneousEquilibrium_unique`, `isAdvectionDiffusionSol_iff_nd`, `nd_mass_conservation`, `ndEquilibrium_unique`, `linearization_nd_pde`, `linearized_residual_mode_eq`, `mem_spectrum_linearStabilityMatrix_iff`, `spectrum_linearStabilityMatrix_nonpos_of_small_abs`, `growthRate_pos_iff_threshold`, `criticalThreshold_minimal` |
| Section 3 (`sec:wnl_analysis`): perturbation operators & order `ε¹` | [WeaklyNonlinearOps.lean](Papers/arxiv_2305_14954/WeaklyNonlinearOps.lean) | `linearAdvectionOp`, `quadraticAdvectionOp`, `pde_eq_perturbation_form`, `isNDAdvectionDiffusionSol_perturbation_form`, `linearSymbolAt`, `modeVectorRho`, `adjointVectorA`, `dotProduct_modeVectorRho_adjointVectorA`, `order_one_mode_selection`, `l2InnerProdC_conj_pair_adjointMode` |
| Section 3: Theorem 3.1, order `ε²` hierarchy | [WeaklyNonlinearOrderTwo.lean](Papers/arxiv_2305_14954/WeaklyNonlinearOrderTwo.lean) | `orderTwoRhs`, `orderTwoRhs_from_pde_derivs`, `orderTwoAdjoint_in_ker`, `orderTwoRhs_inner_adjointMode_eq`, `orderTwoRhs_fredholm_adjointMode_iff`, `orderTwoRhs_fredholm_adjoint_pair_iff`, `orderTwoRhs_fredholm_forces_dT₁A_zero`, `orderTwoRhs_fredholm_forces_zero`, `harmonicVectorPsi`, `order_two_harmonic_sol` |
| Section 3: Theorem 3.1, order `ε³` Fredholm hierarchy | [WeaklyNonlinearOrderThree.lean](Papers/arxiv_2305_14954/WeaklyNonlinearOrderThree.lean) | `forcingCoeffG₁`, `forcingCoeffG₁₂`, `forcingCoeffG₁₃`, `forcingCoeffG₂`, `forcingCoeffG₃`, `orderThreeRhs_from_pde_derivs`, `forcingCoeffG₂_eq_zero`, `orderThree_fredholm_iff`, `stuartLandauSigma_stable`, `stuartLandauSigma_unstable`, `gamma_eps_expansion_stable_unstable` |
| Section 3: Theorem 3.1, order `ε⁴` zero-mode coupling | [WeaklyNonlinearOrderFour.lean](Papers/arxiv_2305_14954/WeaklyNonlinearOrderFour.lean) | `orderFour_deriv_terms_integral_zero`, `orderFour_zero_mode_average_eq`, `orderFour_unequal_density_stuartLandau`, `orderFour_unequal_density_equal_psi_forces_B0XX_zero`, `orderFour_equal_density_delta_div`, `orderFour_equal_density_coupled_iff`, `orderFour_equal_density_coupled_vec_iff` |
| Section 3: two-mode expansion & `O(ε³)` stationary PDE residual | [WeaklyNonlinearApprox.lean](Papers/arxiv_2305_14954/WeaklyNonlinearApprox.lean) | `asymptoticApprox₁`, `asymptoticApprox₂`, `asymptoticApprox_stationary_periodic`, `asymptoticApprox_stationary_mass`, `asymptoticApprox_stationary_pde_residual`, `asymptoticApprox_stationary_o3_fredholm` |
| Section 3.1: Proposition 3.1 (pattern stability) | [PatternStability.lean](Papers/arxiv_2305_14954/PatternStability.lean) | `exists_small_amplitude_stationary_sol`, `exists_nonstationary_coupledAmplitudeSol`, `exists_nonstationary_stuartLandauSol`, `stuartLandau_small_amplitude_linear_stability`, `coupledAmplitude_perturbation_expansion`, `linearization_coupled_amplitude_modes`, `patternStabilityMatrix_charpoly`, `mem_spectrum_patternStabilityMatrix_iff_of_nonneg`, `small_amplitude_unstable_of_stabilityGamma_neg`, `small_amplitude_stable_of_stabilityGamma_pos`, `ndSystem_small_amplitude_stability`, `exists_small_amplitude_stability_witness` |
| Section 4.1–4.2 (`sec:th`): top-hat kernel & regime classifications | [TopHat.lean](Papers/arxiv_2305_14954/TopHat.lean) | `topHatKernel_rescale`, `kernelFourierCos_ndTopHatKernel`, `abs_kernelFourierCos_ndTopHatKernel_lt`, `instabilityThreshold_ndTopHatKernel`, `growthRate_ndTopHat_higher_modes_neg`, `stuartLandauLambda_ndTopHat_equal_pos_signs`, `stuartLandauLambda_ndTopHat_equal_neg_signs`, `exists_root_stabilityGamma_ndTopHat_pos`, `stabilityGamma_ndTopHat_neg_lt_zero`, `exists_roots_stuartLandauLambda_ndTopHat_pos_unequal`, `exists_roots_stuartLandauLambda_ndTopHat_neg_unequal`, `benchmark_unequal_pos_regimes`, `benchmark_unequal_neg_regimes`, `benchmark_equal_regimes` |
| Formalization notes & repairs | [Errata.lean](Papers/arxiv_2305_14954/Errata.lean) | `erratum_eq_Gamma_th_neg_counterexample`, `erratum_eq_Gamma_th_neg_repair`, `erratum_unequal_pos_below_three_counterexample`, `erratum_unequal_pos_sharp_repair`, `erratum_equal_pos_stability_below_3_5_counterexample`, `erratum_equal_pos_stability_below_3_5_witness`, `erratum_equal_pos_stability_sharp_repair`, `erratum_eq_G_second_harmonic_counterexample`, `erratum_eq_G_second_harmonic_repair` |
| Root re-export umbrella | [Papers/arxiv_2305_14954/](Papers/arxiv_2305_14954/) | Public imports of all ten modules above |
