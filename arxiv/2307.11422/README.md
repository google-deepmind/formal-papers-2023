# Pressure-Free Long-Time Stable Reduced-Order Model for 2D Rayleigh–Bénard Convection (`arXiv:2307.11422v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical formulation, continuous and staggered-grid structure-preservation identities, pressure-free POD-Galerkin reduced-order model (ROM), dimension-independent energy stability, POD error decomposition, and statistical diagnostic invariances from K. Chand, H. Rosenberger, and B. Sanderse, *A pressure-free long-time stable reduced-order model for two-dimensional Rayleigh-Bénard convection* (`arXiv:2307.11422v2`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Source paper: K. Chand, H. Rosenberger, and B. Sanderse, *A pressure-free long-time stable reduced-order model for two-dimensional Rayleigh-Bénard convection*, `arXiv:2307.11422v2` (*Chaos* 34, 2024; DOI: `10.1063/5.0168857`).

None.

## Source & Attribution

- **Title**: *A pressure-free long-time stable reduced-order model for two-dimensional Rayleigh-Bénard convection*
- **Author(s)**: Krishan Chand, Henrik Rosenberger, Benjamin Sanderse
- **Copyright**: Copyright © 2023 Krishan Chand, Henrik Rosenberger, Benjamin Sanderse (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.11422 (`arXiv:2307.11422v2`); DOI: https://doi.org/10.1063/5.0168857; Chaos 34, 2024
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All analytical, semi-discrete, and POD-Galerkin reduced-order mathematical definitions, identities, energy-stability theorems, and diagnostic invariances in Sections 2–4 of `arXiv:2307.11422v2` are formalized and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), reusing canonical weighted-projection and port-Hamiltonian congruence APIs from `PaperLib` together with Mathlib's Grönwall inequality. Empirical simulation datasets, fourth-order Runge–Kutta time-stepping benchmarks, and figure plots from Section 4 and Appendix A are computational experiments rather than mathematical theorems and are not formalized.

## Module Structure

- [`Papers/arxiv_2307_11422/`](Papers/arxiv_2307_11422/): root module exporting all paper submodules.
- [`Papers/arxiv_2307_11422/ContinuousBoussinesq.lean`](Papers/arxiv_2307_11422/ContinuousBoussinesq.lean): dimensionless Boussinesq parameters (`RbcParameters`), rectangular cavity and boundary conditions (`CavityDomain`, `IsPeriodicX`, `IsNoSlipTopBottom`, `IsIsothermalTopBottom`, `IsDivFree2D`, `linearConductionProfile`), continuous energy-conservation identities (`continuous_pressure_gradient_orthogonal`, `continuous_momentum_convection_energy_neutral`, `continuous_temp_convection_energy_neutral`), Nusselt/Reynolds numbers, temperature mean/variance profiles (`timeMeanField`, `horizontalTimeMean`, `horizontalTimeVariance`), and horizontal shift-invariance theorems (`nusseltNumber_horizontalShift`, `reynoldsNumber_horizontalShift`, `timeMeanField_horizontalShift`, `horizontalTimeMean_horizontalShift`, `horizontalTimeVariance_horizontalShift`).
- [`Papers/arxiv_2307_11422/StaggeredFOM.lean`](Papers/arxiv_2307_11422/StaggeredFOM.lean): semi-discrete staggered-grid finite-volume FOM (`RbcSemiDiscreteFom`, `RbcSemiDiscreteFom.IsSolution`), discrete pressure orthogonality (`pressure_work_zero`) and convective skew-symmetry identities (`momentum_convection_zero`, `temp_convection_zero`), semi-discrete kinetic and thermal energy evolution (`kineticEnergy_hasDerivAt`, `internalEnergy_hasDerivAt`), and concrete $N_x \times N_y$ staggered finite-volume grid operators (`staggeredDivMatrix`, `staggeredGradMatrix`, `staggeredFomOperators`).
- [`Papers/arxiv_2307_11422/ReducedOrderModel.lean`](Papers/arxiv_2307_11422/ReducedOrderModel.lean): weighted POD bases (`RbcPodBasis`), pressure-free Galerkin elimination (`pressure_proj_eq_zero`), projected ROM system (`RbcRom`, `RbcRom.IsSolution`), preservation of skew-symmetry and dissipativity (`convV_skew`, `convT_skew`, `neg_diffV_posSemidef`, `neg_diffT_posSemidef`), dimension-independent long-time energy stability (`homogeneous_internalEnergy_antitone`, `totalEnergy_gronwall_bound`), POD error decomposition and best-approximation optimality (`pod_error_decomposition`, `pod_error_pythagorean`, `pod_best_approx_norm_le`, `pod_best_approx_le_l2_error`), and a non-vacuous $2 \times 2$ staggered-grid ROM and dynamical trajectory witness (`staggeredRomWitness`, `staggeredRomWitness_isSolution`).
- `## Formalization Notes`: formalization notes on `arXiv:2307.11422v2`.

## Main Results

| Source Location (`main_revision2_onefile.tex`) | Lean Declaration (`namespace Papers.arxiv_2307_11422`) |
|:--- |:--- |
| Continuous conservation identities (Section 2.3, Eqs. 8, 10, 12) | `continuous_pressure_gradient_orthogonal`, `continuous_momentum_convection_energy_neutral`, `continuous_temp_convection_energy_neutral` |
| Discrete FOM structure preservation (Section 2.3, Eqs. 9, 11, 13) | `RbcSemiDiscreteFom.pressure_work_zero`, `RbcSemiDiscreteFom.momentum_convection_zero`, `RbcSemiDiscreteFom.temp_convection_zero` |
| Semi-discrete FOM energy equations (Section 2.2–2.3) | `RbcSemiDiscreteFom.kineticEnergy_hasDerivAt`, `RbcSemiDiscreteFom.internalEnergy_hasDerivAt` |
| Pressure-free POD projection (Section 3.1, Eq. 18) | `RbcPodBasis.pressure_proj_eq_zero`, `RbcPodBasis.div_phi_mulVec` |
| ROM skew-symmetry & dissipativity (Section 3.2, Eqs. 19–22) | `RbcRom.convV_skew`, `RbcRom.convT_skew`, `RbcRom.convV_energy_zero`, `RbcRom.convT_energy_zero`, `RbcRom.neg_diffV_posSemidef`, `RbcRom.neg_diffT_posSemidef` |
| Dimension-independent ROM energy stability (Section 3.2) | `RbcRom.kineticEnergy_hasDerivAt`, `RbcRom.internalEnergy_hasDerivAt`, `RbcRom.homogeneous_internalEnergy_antitone`, `RbcRom.totalEnergy_gronwall_bound` |
| POD error splitting & best approximation (Section 4.1, Eqs. 25–26) | `pod_error_decomposition`, `pod_error_pythagorean`, `pod_best_approx_norm_le`, `pod_best_approx_le_l2_error` |
| Horizontal shift invariance of diagnostics (Section 4.1) | `nusseltNumber_horizontalShift`, `reynoldsNumber_horizontalShift`, `timeMeanField_horizontalShift`, `horizontalTimeMean_horizontalShift`, `horizontalTimeVariance_horizontalShift` |
