# Morphological Stability for *In Silico* Models of Avascular Tumors

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record three statement discrepancies identified in the compiled LaTeX manuscript
`main.tex` (Erik Blom and Stefan Engblom, *Morphological stability
for in silico models of avascular tumors*, *Bulletin of Mathematical Biology* **86**(75), 1–33
(2024), `arXiv:2309.07889`) during formalization in Lean 4. Every discrepancy below is backed by a
compiling Lean counterexample on genuine model objects satisfying all standing assumptions of the
paper, together with the amended formulation.

---

### 1. Missing $\mu_{\mathrm{death}}$ Factor in the Quiescent Radial Pressure Branch

- **Source location**: `main.tex`, Section 3.2
  ("Morphological stability", `subsec:linear_stability_analysis`), unnumbered equation between
  `eq:PDE_pressure_proliferatingregion` and `eq:PDE_pressure_necroticregion`
  (lines 1125–1127).
- **Printed statement**:
  $$p^{(q)}(r) = p^{(p)}(r_q) + \frac{1}{2} r_n^2 \log\frac{r}{r_q}, \qquad r_n \le r \le r_q.$$
- **Note**: In the quiescent annulus $r_n \le r \le r_q$, the pressure satisfies
  $\Delta p^{(q)} = 0$, so $(r p^{(q)}{}'(r))' = 0$. Matching $C^1$-continuity across $r = r_n$
  with the necrotic branch $p^{(n)}(r) = p^{(q)}(r_n) + \frac{\mu_{\mathrm{death}}}{4}(r^2 - r_n^2)$
  (`eq:PDE_pressure_necroticregion`, whose derivative at $r_n$ is $\frac{\mu_{\mathrm{death}}}{2} r_n$)
  and across $r = r_q$ with the proliferating branch $p^{(p)}(r)$
  (`eq:PDE_pressure_proliferatingregion`, whose derivative at $r_q$ is $\frac{\mu_{\mathrm{death}} r_n^2}{2 r_q}$)
  forces $r p^{(q)}{}'(r) = \frac{\mu_{\mathrm{death}}}{2} r_n^2$, and therefore
  $$p^{(q)}(r) = p^{(p)}(r_q) + \frac{\mu_{\mathrm{death}}}{2} r_n^2 \log\frac{r}{r_q}.$$
  Whenever $\mu_{\mathrm{death}} \neq 1$ and $r_n > 0$, the printed formula omits
  $\mu_{\mathrm{death}}$ and fails derivative continuity at both $r = r_q$ and $r = r_n$.
- **Lean counterexample & repair** (`Papers/arxiv_2309_07889/RadialPressure.lean`):
  - Printed and amended definitions: `Papers.arxiv_2309_07889.radialPressureQuiescentPrinted` vs.
    `Papers.arxiv_2309_07889.radialPressureQuiescent`.
  - Counterexample under all standing positivity, oxygen-threshold, and radial stationarity
    hypotheses (`standardStationaryParams` with $\mu_{\mathrm{death}} = 28/9$ and
    `standardStationaryRadii = (1/8, 1/4, 1/3)`):
    `Papers.arxiv_2309_07889.erratum_1_printed_quiescent_deriv_mismatch` and
    `Papers.arxiv_2309_07889.erratum_1_standardStationary_counterexample`.
  - Repaired $C^1$ matching and 2D PDE verification:
    `Papers.arxiv_2309_07889.radialPressureProlifDeriv_at_rq_eq`,
    `Papers.arxiv_2309_07889.radialPressureQuiescentDeriv_at_rn_eq`, and
    `Papers.arxiv_2309_07889.isPressurePDEOn_radialPressurePlanar_quiescent`.

---

### 2. Reversed Second-Derivative Jump Signs in Pressure Perturbation $C^1$-Continuity

- **Source location**: `main.tex`, Section 3.2
  ("Morphological stability", `subsec:linear_stability_analysis`),
  `eq:perturbation_derivative-continuity_relations` (lines 1179–1184).
- **Printed statement**:
  $$\gamma_k^{(p)}{}'(r_q) = \gamma_k^{(q)}{}'(r_q) + \alpha_k^{(q)}\bigl(p^{(p)}{}''(r_q) - p^{(q)}{}''(r_q)\bigr),$$
  $$\gamma_k^{(q)}{}'(r_n) = \gamma_k^{(n)}{}'(r_n) + \alpha_k^{(n)}\bigl(p^{(q)}{}''(r_n) - p^{(n)}{}''(r_n)\bigr).$$
- **Note**: By Lemma A.2 (`lemma:continuous_derivative`, line 2100),
  $q^{(1)}{}''(r)\zeta_k + \phi_k^{(1)}{}'(r) = q^{(2)}{}''(r)\zeta_k + \phi_k^{(2)}{}'(r)$,
  which rearranges to $\phi_k^{(1)}{}'(r) = \phi_k^{(2)}{}'(r) + \zeta_k\bigl(q^{(2)}{}''(r) - q^{(1)}{}''(r)\bigr)$.
  With $(1) = (p), (2) = (q)$ at $r_q$ and $(1) = (q), (2) = (n)$ at $r_n$, the second-derivative
  differences in lines 1179–1184 have the opposite sign: the repaired relations are
  $$\gamma_k^{(p)}{}'(r_q) = \gamma_k^{(q)}{}'(r_q) + \alpha_k^{(q)}\bigl(p^{(q)}{}''(r_q) - p^{(p)}{}''(r_q)\bigr) = \gamma_k^{(q)}{}'(r_q) + \alpha_k^{(q)},$$
  $$\gamma_k^{(q)}{}'(r_n) = \gamma_k^{(n)}{}'(r_n) + \alpha_k^{(n)}\bigl(p^{(n)}{}''(r_n) - p^{(q)}{}''(r_n)\bigr) = \gamma_k^{(n)}{}'(r_n) + \mu_{\mathrm{death}}\alpha_k^{(n)}.$$
  Using the printed signs flips the inner-region oxygen-feedback term in
  `eq:dispersion_relation_explicit` from negative (stabilizing) to positive (destabilizing).
  Note that `eq:dispersion_relation_explicit` itself carries the correct negative sign, so
  the sign reversal is confined to lines 1179–1184.
- **Lean counterexample & repair** (`Papers/arxiv_2309_07889/DispersionRelation.lean`,
  `Papers/arxiv_2309_07889/DispersionWitnesses.lean`):
  - General shift identity under the printed sign: `Papers.arxiv_2309_07889.erratum_2_printed_deriv_jump_sign`
    (showing the resulting growth rate equals `dispersionRelation + 2 * (dExt / (1 + dExt)) * innerPerturbationTerm`).
  - Stationary counterexample at mode $k = 2$ on `standardStationaryParams` and
    `standardStationaryRadii`: `Papers.arxiv_2309_07889.erratum_2_standardStationary_counterexample`
    (strictly violating `eq:dispersion_relation_explicit`).
  - Amended Theorem 3.2 derivation: `Papers.arxiv_2309_07889.linear_stability_dispersion` and
    `Papers.arxiv_2309_07889.linear_stability_dispersion_planar`.

---

### 3. Advective Flux Sign in the Finite-Volume Upwind Scheme

- **Source location**: `main.tex`, Appendix B
  ("Numerical methods", `apx:numerical_methods`), `eq:FV_scheme` (line 2360).
- **Printed statement**:
  $$F_i^n = -\frac{1}{V_i} \sum_{e_{ij} \in \partial V_i} \frac{p_j^n - p_i^n}{h_{ij}} e_{ij} R_{ij}^n + \Gamma_i^n, \qquad R_{ij}^n = \begin{cases} \rho_i^n, & p_i^n - p_j^n \ge 0, \\ \rho_j^n, & p_i^n - p_j^n < 0. \end{cases}$$
- **Note**: Under the continuity equation $\partial_t \rho + \nabla \cdot (\boldsymbol{v}\rho) = \Gamma$
  (`eq:PDE_conservation_law`) and Darcy's law $\boldsymbol{v} = -\nabla p$ (`eq:PDE_darcys`,
  nondimensionalized $D = 1$), we have $\partial_t \rho = \nabla \cdot (\rho \nabla p) + \Gamma$. Since
  $(p_j^n - p_i^n)/h_{ij}$ approximates the outward normal derivative $\nabla p \cdot \boldsymbol{n}_{ij}$
  across edge $e_{ij}$, integrating over control volume $V_i$ gives a *positive* sign on the sum
  with $(p_j^n - p_i^n)$:
  $$F_i^n = +\frac{1}{V_i} \sum_{e_{ij} \in \partial V_i} \frac{p_j^n - p_i^n}{h_{ij}} e_{ij} R_{ij}^n + \Gamma_i^n = -\frac{1}{V_i} \sum_{e_{ij} \in \partial V_i} \frac{p_i^n - p_j^n}{h_{ij}} e_{ij} R_{ij}^n + \Gamma_i^n.$$
  The upwind choice $R_{ij}^n = \rho_i^n$ for $p_i^n - p_j^n \ge 0$ (outflow from $i$ to $j$) matches
  this amended sign. With the printed leading minus sign on $(p_j^n - p_i^n)$, the drift transports
  mass uphill toward higher pressure, violates constant-density compatibility when $-\Delta p = \Gamma$
  and $\rho \equiv 1$, and drives empty lower-pressure voxels strictly negative for every $\Delta t > 0$.
- **Lean counterexample & repair** (`Papers/arxiv_2309_07889/NumericalSchemes.lean`):
  - Repaired vs. printed drift operators: `Papers.arxiv_2309_07889.fvDrift` vs.
    `Papers.arxiv_2309_07889.fvDriftPrinted`.
  - Concrete counterexamples on the positive 4-voxel mesh `lineFourGrid` with exact discrete
    pressure `lineFourPressure`:
    - `Papers.arxiv_2309_07889.erratum_3_printed_const_density_drift_mismatch` (printed drift yields
      $100 \neq 0$ at doubly occupied voxel `1` for $\rho \equiv 1$, whereas `fvDrift` gives $0$ via
      `Papers.arxiv_2309_07889.erratum_3_const_density_drift_zero`),
    - `Papers.arxiv_2309_07889.erratum_3_printed_uphill_negativity` (printed drift makes empty voxel `2`
      strictly negative for all $\Delta t > 0$ from $\rho = (1, 1, 0, 0)$, $\Gamma = 0$, whereas
      `Papers.arxiv_2309_07889.erratum_3_repaired_cfl_nonneg` preserves nonnegativity for all
      $0 \le \Delta t \le 1/50$),
    - Combined witness: `Papers.arxiv_2309_07889.erratum_3_fv_scheme_counterexample`.
  - General properties of repaired `fvDrift`: discrete mass conservation
    (`Papers.arxiv_2309_07889.sum_voxelArea_mul_fvDrift_eq`), constant-density equilibrium compatibility
    (`Papers.arxiv_2309_07889.fvDrift_const_one_eq_zero`), and CFL nonnegativity preservation
    (`Papers.arxiv_2309_07889.fvDrift_cfl_nonneg`).

## Source & Attribution

- **Title**: *Morphological stability for in silico models of avascular tumors*
- **Author(s)**: Erik Blom, Stefan Engblom
- **Copyright**: Copyright © 2023 Erik Blom, Stefan Engblom (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.07889 (`arXiv:2309.07889v2`); DOI: https://doi.org/10.1007/s11538-024-01297-x; Bull Math Biol 86(75):1--33 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

- **Staged manuscript**: `main.tex`, `NOTICE` (revised 2024 *Bulletin of Mathematical Biology* publication text for `arXiv:2309.07889`)
- **Package modules**: [`Papers/arxiv_2309_07889/`](Papers/arxiv_2309_07889/) (`Papers.arxiv_2309_07889`)
- **Axioms**: Proved entirely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Scope

This formalization covers all mathematical models, analytical derivations, propositions, theorems,
boundary cases, and discrete/numerical analytical properties in Sections 2–3, Section 4.1, and
Appendices A–B of `main.tex`:

- **Formalized in full**:
  - **Section 2.1–2.2 (`DLCM.lean`)**: cell-state lattice `CellState` ($\{-1, 0, 1, 2\}$), weighted
    planar voxel meshes (`VoxelGrid`, `IsPositiveMesh`), discrete Laplacian `L = D - W` and PSD/matrix
    properties, discrete pressure and oxygen PDEs with existence/uniqueness, mechanical equilibrium
    (Assumption 2.1), Darcy flux and cell movement/birth/death/degradation rates, CTMC generator
    properties, and concrete 4-voxel mesh instantiation (`lineFourGrid`).
  - **Section 2.3 (`PDEModel.lean`)**: continuous 2D PDEs on `EuclideanSpace ℝ (Fin 2)` (Darcy's
    law, incompressible continuity, piecewise tumor source, outer harmonic pressure, oxygen PDE,
    Young–Laplace and front-velocity interface boundary conditions), exact nondimensionalization
    equivalences (`eq:characteristic_units`), planar isoperimetric roundness $0 \le \mathrm{roundness}(S) \le 1$
    attaining $1$ on balls (`eq:roundness`), and signed curvature (`eq:apx_curvature`).
  - **Appendix A (`PlanarHarmonics.lean`, `OxygenPerturbation.lean`)**: complex-analytic planar
    harmonic modes, first-order interface perturbation continuity (Lemma A.1), normal-derivative
    continuity (Lemma A.2), signed curvature variation, and oxygen perturbation response (Lemma A.3,
    including $r_n = 0$, 2D planar harmonic derivation, and constructive coefficient existence).
  - **Section 3.1 (`RadialOxygen.lean`, `RadialSymmetry.lean`)**: radially symmetric oxygen field,
    Neumann flux matching (`eq:PDE_oxygen_law_radialsymmetry`), regional threshold relations, radial
    volume dynamics (`eq:PDE_regional_dynamics`), linearized eigenvalue $\Lambda_r$ via implicit
    differentiation (`eq:rad_eigenvalue`), Proposition 3.1 ($\Lambda_r < 0$ for $r_p \le e^{-1}$
    and endpoint limits $\eta \to 0^+, 1^-$), and sharpness across $(e^{-1}, 1)$.
  - **Section 3.2 (`RadialPressure.lean`, `DispersionRelation.lean`, `DispersionWitnesses.lean`)**:
    unperturbed radial pressure profiles and 2D PDE/interface verification, Theorem 3.2 dispersion
    relation (`eq:dispersion_relation_explicit`) including $r_n = 0$, $r_n = r_q = 0$, 2D planar
    derivation, constructive joint non-vacuity, and large-$k$ decay of the inner oxygen-feedback
    term (`eq:oxygen_perturbation_simplified`).
  - **Section 3.3 & Section 4.1 (`StabilityRegimes.lean`)**: Saffman–Taylor regimes
    ($D_{\mathrm{ext}} \to \infty$, homogeneous outer pressure derivation, $D_{\mathrm{ext}} \to 0^+$),
    growth phase discriminant $\Delta_\theta$, stationary stability bound, surface tension threshold
    $\sigma_{\mathrm{stable}, k}$ and universal sufficiency $\sigma \ge r_p^3 / 6$, creeping mode
    $k = 1$ instability (`eq:creeping_instability`), and constructive intermediate-value proof of
    the Table 4.1 stationary regime ($\sigma_{\mathrm{stable}, 2} \in (2\cdot 10^{-3}, 3.2\cdot 10^{-3})$).
  - **Appendix B (`NumericalSchemes.lean`)**: degrading necrotic particle Darcy trajectory
    (`eq:degrading_cell_motion`) and matched rate $\mu_{\mathrm{deg}}$, initial exponential growth
    ODE, finite-volume upwind advection scheme (`eq:FV_scheme`) with mass balance, constant-density
    equilibrium compatibility, CFL nonnegativity preservation, and Table 4.1 effective parameter
    scaling consistency.
- **Outside formal scope**: Empirical numerical FEM/FV and URDME continuous-time Markov chain
  floating-point time-stepping runs, Gaussian white-noise trajectory realizations, cubic-spline
  contour extraction heuristics, and plotted simulation figures (`Figs. 1–31`) in Section 4 and
  Appendix B are computational experiments rather than analytical mathematical theorems and are not
  simulated in Lean.
- **Formalization notes**: Three statement discrepancies in `main.tex` are
  documented with compiling Lean counterexamples and amended formulations in `## Formalization Notes`.

## Source-to-Module Mapping

| Paper Section / Labels | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Sec. 2.1–2.2 (`ass:DLCM`, `eq:cont`, `eq:flux`, `eq:p`, `eq:rates`, `eq:DLCM_oxygen_law`, `eq:BC_Young-Laplace`, `tab:model_parameters`) | [`DLCM.lean`](Papers/arxiv_2309_07889/DLCM.lean) | `CellState`, `VoxelGrid`, `IsPositiveMesh`, `IsDiscretePressure`, `IsDiscreteOxygen`, `movementRate`, `ctmcGenerator`, `existsUnique_discretePressure`, `existsUnique_discreteOxygen`, `discretePressure_eq_zero_of_equilibrium`, `movementRate_pos_implies_admissible`, `ctmcGenerator_row_sum`, `lineFourGrid` |
| Sec. 2.3, 4.2, App. B (`eq:PDE_conservation_law`–`eq:PDE_oxygen_law`, `eq:characteristic_units`, `eq:roundness`, `eq:apx_curvature`) | [`PDEModel.lean`](Papers/arxiv_2309_07889/PDEModel.lean) | `TumorParams`, `tumorSource`, `darcyVelocity`, `IsPressurePDEOn`, `IsOuterPressurePDEOn`, `IsOxygenPDEOn`, `IsInterfaceBC`, `nondimParams`, `isPressurePDEOn_iff_nondim`, `roundness_le_one`, `roundness_ball_eq_one`, `planarSignedCurvature_polar_circle`, `standardTableParams`, `quadraticBallPressure` |
| App. A (`lemma:continuity`, `lemma:continuous_derivative`, `eq:appendix_gradient`, `eq:oxygen_perturbation_form`) | [`PlanarHarmonics.lean`](Papers/arxiv_2309_07889/PlanarHarmonics.lean) | `toComplex`, `planarRadialAmp`, `planarHarmonicMode`, `harmonicOnNhd_planarHarmonicMode`, `perturbation_continuity`, `perturbation_derivative_continuity`, `perturbation_flux_continuity_of_gradient`, `hasDerivAt_planarSignedCurvature_perturbedCW`, `perturbation_youngLaplace_continuity` |
| Sec. 3.1 (`eq:PDE_oxygen_law_radialsymmetry`, `eq:PDE_oxygen_radialsymmetry`, `eq:PDE_regional_relations`) | [`RadialOxygen.lean`](Papers/arxiv_2309_07889/RadialOxygen.lean) | `kProl`, `kDeath`, `radialThresholdRHS`, `HasRadialOxygenEqs`, `radialOxygen`, `radialOxygenSource`, `deriv_radialOxygen_eq_neumann_mem_interfaces`, `isOxygenPDEOn_radialOxygenPlanar_annulus`, `isOxygenPDEOn_radialOxygenPlanar_outer` |
| Sec. 3.1 (`eq:PDE_regional_dynamics`, `eq:rad_eigenvalue`, `proposition:rad_stab`) | [`RadialSymmetry.lean`](Papers/arxiv_2309_07889/RadialSymmetry.lean) | `radialVolumeDeriv`, `radEigenvalue`, `deriv_radialVolumeDeriv_eq_radEigenvalue`, `radEigenvalueEta_neg`, `radEigenvalue_neg_of_stationary`, `tendsto_radEigenvalueEta_zero`, `tendsto_radEigenvalueEta_one`, `exists_stationary_radEigenvalue_pos_of_exp_neg_one_lt`, `standardStationaryParams` |
| App. A (`lemma:oxygen_perturbation_resonse`, `eq:regional_perturbation_coefficients`) | [`OxygenPerturbation.lean`](Papers/arxiv_2309_07889/OxygenPerturbation.lean) | `alphaQRatio`, `alphaNRatio`, `oxygen_perturbation_response`, `oxygen_perturbation_response_rn_zero`, `oxygen_perturbation_response_planar`, `oxygen_perturbation_coefficients_exists`, `oxygen_perturbation_coefficients_rn_zero_exists` |
| Sec. 3.2 (`eq:PDE_front_velocity`, `eq:PDE_pressure_outerregion`–`eq:PDE_pressure_necroticregion`, Note 1) | [`RadialPressure.lean`](Papers/arxiv_2309_07889/RadialPressure.lean) | `radialFrontVel`, `radialPressure`, `radialPressureQuiescent`, `radialPressureQuiescentPrinted`, `radialPressure_secondDeriv_jump_rq`, `radialPressure_secondDeriv_jump_rn`, `isInterfaceBC_radialPressurePlanar`, `erratum_1_standardStationary_counterexample` |
| Sec. 3.2 (`eq:dispersion_relation_explicit`, `eq:dispersion_relation`, `eq:oxygen_perturbation_simplified`) | [`DispersionRelation.lean`](Papers/arxiv_2309_07889/DispersionRelation.lean) | `innerPerturbationTerm`, `innerPerturbationSimplified`, `innerPerturbationTerm_eq_simplified`, `tendsto_innerPerturbationTerm_atTop`, `dispersionRelation`, `implicitDispersionRelation`, `planarRadialAmp_wronskian`, `linear_stability_dispersion`, `linear_stability_dispersion_rn_zero`, `linear_stability_dispersion_rn_rq_zero` |
| Sec. 3.2 (2D planar derivation, joint non-vacuity, Note 2) | [`DispersionWitnesses.lean`](Papers/arxiv_2309_07889/DispersionWitnesses.lean) | `linear_stability_dispersion_planar`, `pressure_perturbation_coefficients_exists`, `pressure_perturbation_coefficients_rn_zero_exists`, `dispersion_standardStationary_witness`, `erratum_2_printed_deriv_jump_sign`, `erratum_2_standardStationary_counterexample` |
| Sec. 3.3, Sec. 4.1 (`eq:dispersion_relation_largeDout`, `eq:dispersion_relation_largeD`, `eq:angular_discriminant`, `eq:stationary_state_instability`, `eq:surface_tension_stable_k`, `eq:creeping_instability`) | [`StabilityRegimes.lean`](Papers/arxiv_2309_07889/StabilityRegimes.lean) | `dispersionRelationLargeDExt`, `tendsto_dispersionRelation_atTop_dExt`, `homogeneous_outer_pressure_dispersion`, `dispersionRelationSmallDExt`, `growthPhaseDiscriminant`, `dispersionRelation_lt_stationary_bound`, `sigmaStable`, `dispersionRelation_neg_of_rp_cubed_div_six_le`, `creepingGrowthRate`, `dispersionRelation_one_pos`, `exists_stationary_table41EffectivePdeParams` |
| Sec. 4, App. B (`tab:PDE_parameters_numerical`, `eq:FV_scheme`, `eq:degrading_cell_motion`, Note 3) | [`NumericalSchemes.lean`](Papers/arxiv_2309_07889/NumericalSchemes.lean) | `degradingCellMotion`, `hasDerivAt_degradingCellMotion`, `degradingCellMotion_at_tau`, `matchedDegradationRate`, `initialExponentialRadius`, `fvUpwindFlux_antisymm`, `fvDrift`, `sum_voxelArea_mul_fvDrift_eq`, `fvDrift_const_one_eq_zero`, `fvDrift_cfl_nonneg`, `erratum_3_fv_scheme_counterexample`, `table41EffectivePdeParams` |
