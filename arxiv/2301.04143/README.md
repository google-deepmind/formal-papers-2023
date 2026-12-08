# Topological Defects as Lagrangian Correspondences (`arXiv:2301.04143v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Alex S. Arvanitakis, *"Topological defects as lagrangian correspondences"*, [`arXiv:2301.04143v3`](https://arxiv.org/abs/2301.04143) (`arXivV3.tex`; Phys. Rev. D 107, 066016, 2023), verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s, zero additional axioms, and zero conjectures.

All compiled mathematical claims of `arXivV3.tex` (`Sections 1–5`) are formalized on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers, with full formal counterexamples, adjusted formulations, and non-vacuity witnesses on `CotangentBundle 𝓘(ℝ) ℝ` for the two Case-1 sign discrepancies documented in [Formalization Notes](#formalization-notes).

## Formalization Notes

Source paper: Alex S. Arvanitakis, *"Topological defects as lagrangian correspondences"*, `arXiv:2301.04143v3` (`arXivV3.tex`; DOI: `10.1103/PhysRevD.107.066016`, Phys. Rev. D 107, 066016, 2023).

All compiled discrepancies below are Case-1 sign repairs: the paper's main conclusions (`dS/dt₁₂ = 0` when the Hamiltonians match, or `h₂ = h₁ - ∂S^D₁₂/∂t₁₂` for a time-dependent defect action) remain valid after repairing the intermediate signs, and all downstream claims are proved under standard Lean axioms.

### 1. Sign of the worldline variation (`eq. (18)`, `arXivV3.tex:212`)

- **Source text (`arXivV3.tex:212`, `arXiv:2301.04143v3`)**:
  > `\delta S = \Gamma_{12}^\star (h_1 - h_2)|_{\tau=0} = 0.`
- **Mathematical discrepancy and repair**:
  From `eq:foldedcurve` (`Γ₁₂(τ) = (γ₁(t₁₂ - τ), γ₂(t₁₂ + τ))`), `arXivV3.tex:199` establishes `δ Γ₁₂^*(H₁₂) = d/dτ Γ₁₂^*(h₂ - h₁)` (`deriv_foldedHamiltonian`), and the variation of `S = ∫_0^{+∞} (Γ₁₂^* Θ₁₂ - Γ₁₂^* H₁₂ dτ)` contributes `-∫_0^{+∞} d/dτ Γ₁₂^*(h₂ - h₁) dτ = +(h₂ - h₁)|_{τ=0}` under the vanishing tail and adapted boundary condition `Θ₁₂|_{Γ₁₂(0)} = 0` (not `h₁ - h₂`). Thus the sharp derivative formula is `dS/dt₁₂ = h₂(γ₂ t₀) - h₁(γ₁ t₀)` (and the vanishing condition `dS/dt₁₂ = 0` still holds iff `h₂(γ₂ t₀) = h₁(γ₁ t₀)`).
- **Formalization artifacts**:
  - Counterexample (`0` sorrys, standard Lean axioms): `Papers.arxiv_2301_04143.counterexample_eq18_sign_arXivV3_line212` in [`Papers/arxiv_2301_04143/ExamplesAndErrata.lean`](Papers/arxiv_2301_04143/ExamplesAndErrata.lean) constructs an explicit smooth datum on `CotangentBundle 𝓘(ℝ) ℝ` satisfying every standing hypothesis of `eq. (18)` with `dS/dt₁₂ = 1 ≠ h₁(γ₁ 0) - h₂(γ₂ 0) = -1`.
  - Adjusted formulation and non-vacuity: `Papers.arxiv_2301_04143.hasDerivAt_foldedAction_Ici_timeIndep`, `Papers.arxiv_2301_04143.hasDerivAt_openDefectAction_Icc`, `Papers.arxiv_2301_04143.hasDerivAt_openDefectAction_Ici` in [`Papers/arxiv_2301_04143/TopologicalDefect.lean`](Papers/arxiv_2301_04143/TopologicalDefect.lean), and `Papers.arxiv_2301_04143.nonvacuity_timeIndep_topologicalDefect_cotangent` in [`Papers/arxiv_2301_04143/ExamplesAndErrata.lean`](Papers/arxiv_2301_04143/ExamplesAndErrata.lean).

### 2. Sign in the time-dependent defect jump formula (`arXivV3.tex:274`)

- **Source text (`arXivV3.tex:274`, `arXiv:2301.04143v3`)**:
  > `The effect is to introduce a discontinuity in the hamiltonians, so $h_2=h_1+\pd S^\mathrm{D}_{12}/\pd t_{12}$ on the defect.`
- **Mathematical discrepancy and repair**:
  For `S = S^D₁₂(t₁₂) + ∫_0^{+∞} (Γ₁₂^* Θ₁₂ - Γ₁₂^* H₁₂ dτ)`, combining the endpoint variation `∂S^D₁₂/∂t₁₂` with the repaired bulk variation `h₂ - h₁` gives `dS/dt₁₂ = ∂S^D₁₂/∂t₁₂ + h₂ - h₁`. Therefore topological invariance (`dS/dt₁₂ = 0`) holds iff `h₂ = h₁ - ∂S^D₁₂/∂t₁₂`, with a minus sign rather than a plus sign.
- **Formalization artifacts**:
  - Counterexample (`0` sorrys, standard Lean axioms): `Papers.arxiv_2301_04143.counterexample_timeDep_sign_arXivV3_line274` in [`Papers/arxiv_2301_04143/ExamplesAndErrata.lean`](Papers/arxiv_2301_04143/ExamplesAndErrata.lean) constructs an explicit smooth datum on `CotangentBundle 𝓘(ℝ) ℝ` with `S^D₁₂(t₁₂) = t₁₂`, `dS/dt₁₂ = 0` at `t₀ = 0`, and `h₂(γ₂ 0) = -1 ≠ h₁(γ₁ 0) + deriv S^D₁₂ 0 = 1`.
  - Adjusted formulation and non-vacuity: `Papers.arxiv_2301_04143.hasDerivAt_foldedAction_Ici`, `Papers.arxiv_2301_04143.hasDerivAt_foldedAction_Ici_zero_iff_timeDep` in [`Papers/arxiv_2301_04143/TopologicalDefect.lean`](Papers/arxiv_2301_04143/TopologicalDefect.lean), and `Papers.arxiv_2301_04143.nonvacuity_timeDep_topologicalDefect_cotangent` in [`Papers/arxiv_2301_04143/ExamplesAndErrata.lean`](Papers/arxiv_2301_04143/ExamplesAndErrata.lean).

### Typographic notation note (not a substantive mathematical error)

- **`arXivV3.tex:109` (`arXiv:2301.04143v3`)**: displays `\theta_\beta - \theta_\alpha = g_{\alpha\beta}` without the exterior derivative `\dr` on the right-hand side (`θ_β - θ_α = d g_αβ`). The text immediately above (`arXivV3.tex:107`, *"scalar functions $g_{\alpha\beta}$ describing a `gauge transformation' from $\theta_\alpha$ to $\theta_\beta$"*) and the Wu–Yang action formula below (`arXivV3.tex:114-115`) confirm the intended identity is `θ_β - θ_α = d g_αβ`, which is formalized directly in `Papers.arxiv_2301_04143.WuYangPatchSystem` and the overlap lemmas in [`Papers/arxiv_2301_04143/WuYangPrescription.lean`](Papers/arxiv_2301_04143/WuYangPrescription.lean).

## Source & Attribution

- **Title**: *Topological defects as lagrangian correspondences*
- **Author(s)**: Alex S. Arvanitakis
- **Copyright**: Copyright © 2023 Alex S. Arvanitakis (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.04143 (`arXiv:2301.04143v3`); DOI: https://doi.org/10.1103/PhysRevD.107.066016; Phys. Rev. D 107, 066016, 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

Root re-export module: [Papers/arxiv_2301_04143/](Papers/arxiv_2301_04143/) (`Papers.arxiv_2301_04143`).

### Paper Formalization (`Papers/arxiv_2301_04143/`)

| Module | Coverage (`arXivV3.tex`) | Key Declarations |
|:--- |:--- |:--- |
| [PhaseSpaceAction.lean](Papers/arxiv_2301_04143/PhaseSpaceAction.lean) | Sec. 1 (`eq:phasespaceaction`, `eq:type1cantransf`) & Sec. 2 (`eq:quantizationcondition`) | `phaseSpaceAction`, `worldlineAction`, `phaseSpaceAction_sub_eq_of_type1`, `IsDiracQuantized` |
| [WuYangPrescription.lean](Papers/arxiv_2301_04143/WuYangPrescription.lean) | Sec. 2 (`eq:wuyangexample1overlap`, `eq:nodefectaction`, `arXivV3.tex:106–129`) | `wuYangTwoPatchAction`, `actionWithEndpoints_gauge_change`, `openWuYangTwoPatchAction`, `WuYangPatchSystem`, `wuYangPartitionAction` |
| [WuYangMultiPatch.lean](Papers/arxiv_2301_04143/WuYangMultiPatch.lean) | Sec. 2 (`arXivV3.tex:104–118`, multi-patch invariance modulo `2πℤ`) | `wuYangPartitionAction_insert_patch`, `wuYangPartitionAction_mod_two_pi_invariant`, `wuYangCotangentSystem` |
| [LagrangianCorrespondences.lean](Papers/arxiv_2301_04143/LagrangianCorrespondences.lean) | Sec. 3 (`arXivV3.tex:135–163`, `eq:sympPotLagneigh`, `eq:lagcorrcomp`) | `IsLagrangianCorrespondence`, `type1AdaptedPotential`, `isMIntegralCurve_type1HamiltonianFlow`, `geometricCompositionSet`, `noExcess_of_transverse_of_isIsotropicMap`, `isLagrangianCorrespondence_relComp_transverseFiberProduct` |
| [TopologicalDefect.lean](Papers/arxiv_2301_04143/TopologicalDefect.lean) | Sec. 4 (`arXivV3.tex:164–216`, `eq:topdefectconditionworldline`, `eq:foldedcurve`, `eq:oncefoldedaction`, `eq:deltaTheta12`, repaired `eq. (18)`) & Sec. 5 (`arXivV3.tex:274`) | `foldedCurve`, `foldedHamiltonian`, `twistedPotential`, `foldingReflection`, `hasDerivAt_pullback_oneForm_twoParam`, `hasDerivAt_openDefectAction_Ici`, `hasDerivAt_foldedAction_Ici_timeIndep`, `hasDerivAt_foldedAction_Ici_zero_iff_timeDep`, `exists_adapted_potential_hasDerivAt_defectAction_zero` |
| [DefectFusion.lean](Papers/arxiv_2301_04143/DefectFusion.lean) | Sec. 4 fusion (`arXivV3.tex:222–258`, `eq:fusiontrick`, `eq:twicefolded`, `eq:lagcorrcomp`) | `twoDefectAction`, `fusionTrickAction`, `twoDefectAction_eq_fusionTrickAction`, `twiceFoldedCurve`, `twiceFolded_sub_eq_fusedFoldedAction`, `tendsto_twoDefectAction_coincidence`, `exists_adapted_potential_fused_topologicalDefect` |
| [DefectFusionCotangent.lean](Papers/arxiv_2301_04143/DefectFusionCotangent.lean) | Sec. 4 concrete witnesses on `CotangentBundle 𝓘(ℝ) ℝ` | `transverse_generatingProd_zeroMomentum`, `nonvacuity_twiceFolded_cotangent`, `isLagrangianCorrespondence_prodMul`, `nonvacuity_fused_topologicalDefect_cotangent` |
| [CanonicalExamples.lean](Papers/arxiv_2301_04143/CanonicalExamples.lean) | Sec. 3 (`arXivV3.tex:150`) & Sec. 5 (`arXivV3.tex:259–275`: symplectomorphisms, 4d `U(1)` S-duality, `S^D₁₂` boundary reduction) | `isLagrangianCorrespondence_graph`, `exists_adapted_potential_symplectomorphism_defect`, `not_range_eq_graph_zeroMomentumLocusParam`, `sDualCoupling`, `sDualInv_zero_theta`, `integralTopForm_wedge_mextDerivₗ_eq_zero`, `exists_adapted_potential_sDualMaxwell_defect`, `sDefect_time_indep_of_curve_stationary_variation` |
| [ExamplesAndErrata.lean](Papers/arxiv_2301_04143/ExamplesAndErrata.lean) | Sec. 5 (`arXivV3.tex:276–278`: transversality failure/perturbation, coisotropic reduction) & formal formalization notes witnesses (`arXivV3.tex:212, 274`) | `not_transverse_zeroMomentumLocusParam_self`, `isLagrangianCorrespondence_relComp_perturbedZeroMomentum`, `exists_adapted_potential_coisotropic_reduced_defect`, `exists_adapted_potential_hyperplane_reduced_defect`, `counterexample_eq18_sign_arXivV3_line212`, `counterexample_timeDep_sign_arXivV3_line274`, `nonvacuity_timeIndep_topologicalDefect_cotangent`, `nonvacuity_timeDep_topologicalDefect_cotangent` |

### Reusable Symplectic Library Modules (`PaperLib/Geometry/Symplectic/`)

- [LagrangianNeighborhood.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Geometry/Symplectic/LagrangianNeighborhood.lean): Darboux–Weinstein adapted local symplectic potential `θ_L` vanishing along a Lagrangian immersion `L → M` (`exists_adapted_symplecticPotential`, `exists_adapted_symplecticPotential_neg`, and the global `T^* ℝ` zero-section witness `SymplecticGeometry.cotangentBundle_real_zeroSection_witness`).
- [CoisotropicCorrespondence.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Geometry/Symplectic/CoisotropicCorrespondence.lean): Coisotropic reduction map `i^* σ = p^* η` inducing a Lagrangian correspondence `C → M × Q`, plus the concrete hyperplane reduction (`hyperplaneIncl`, `hyperplaneProj`, `hyperplaneReducedForm`).

## Formalization Context

- **Formalization notes (`Case 1`, repaired)**: Two sign discrepancies in `arXivV3.tex:212` (`eq. (18)`) and `arXivV3.tex:274`, together with the missing exterior-derivative symbol at `arXivV3.tex:109`, are documented and counterexample-witnessed in [Formalization Notes](#formalization-notes).
- **Discussion references (`arXivV3.tex:260–272`)**: As noted in `arXivV3.tex:60`, the letter works *"in finite dimensions for technical simplicity"*. Alongside the finite-dimensional constructions (symplectomorphisms, Type 1 canonical transformations, reduced 1-mode `U(1)` S-duality, 4d `∫_{M_4} dA ∧ dÃ = 0`, coupling inversion `τ ↦ -τ⁻¹`, coisotropic reduction defects, and transversality restoration by Hamiltonian perturbation), the informal physics references to infinite-dimensional field theory, D-branes, string/Poisson–Lie/fermionic T-duality, and 2d bosonisation in `arXivV3.tex:264–272` contain no formal theorem statements.
