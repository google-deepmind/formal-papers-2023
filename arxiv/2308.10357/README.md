# `arxiv-2308.10357`: Explicit Fourth-Order Hybrid-Variable Method for Euler Equations

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Xianyi Zeng, *An Explicit Fourth-Order Hybrid-Variable Method for Euler Equations with A Residual-Consistent Viscosity* (`arXiv:2308.10357v1`, 2023-08-20).

All declarations live strictly inside `namespace Papers.arxiv_2308_10357` and are verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry` and zero custom or external axioms. All compiled mathematical definitions, lemmas, and theorems across Sections 2–5, together with the exact initial conditions, domains, boundary conditions, symmetries, positivity bounds, entropy residual extensions, and analytical PDE solutions for every Section 6 numerical benchmark, are formalized; empirical solver runs, convergence-rate plots, and runtime timings lie outside the scope of mathematical theorem proving. A single typographical divergence-index discrepancy in `eq:ext_ev_eqn` (`section_ext.tex:119`) is documented with a formal counterexample witness and repaired 2D viscous discretization in [Formalization Notes](#formalization-notes).

## Formalization Notes

Discrepancies identified between the compiled LaTeX source of Xianyi Zeng, *An Explicit Fourth-Order Hybrid-Variable Method for Euler Equations with A Residual-Consistent Viscosity* (`arXiv:2308.10357v1`, 2023-08-20) and its mathematical implementation in the same text.

### 1. Divergence-index typo in the 2D entropy-viscosity PDE (`eq:ext_ev_eqn`)

- **Location**: `section_ext.tex`, line 119.
- **Printed equation**:
  $$\boldsymbol{W}_t + \boldsymbol{F}(\boldsymbol{W})_x + \boldsymbol{G}(\boldsymbol{W})_y - (\nu_h(\boldsymbol{A}_1\boldsymbol{W}_x + \boldsymbol{A}_2\boldsymbol{W}_y))_x - (\nu_h(\boldsymbol{B}_1\boldsymbol{W}_x + \boldsymbol{B}_2\boldsymbol{W}_y))_x = 0\;.$$
- **Note**: The outer partial derivative on the second diffusive flux $\nu_h(\boldsymbol{B}_1\boldsymbol{W}_x + \boldsymbol{B}_2\boldsymbol{W}_y)$ is printed with subscript $x$ rather than $y$.
- **Intended mathematical statement & internal consistency**: In the same section (`section_ext.tex`, lines 165–175 for cell-averaged residuals and lines 188–189 for nodal residuals), the discretization explicitly computes outer $y$-derivatives $(\nu_h \boldsymbol{B}_1 \boldsymbol{W}_x)_y$ and $(\nu_h \boldsymbol{B}_2 \boldsymbol{W}_y)_y$ (dividing edge-flux differences by $h_y$ in the cellular equations and applying $\mathcal{D}_{xy}^c, \mathcal{D}_{yy}^c, \mathcal{D}_y^c$ in the nodal equations), matching the standard divergence-form diffusion operator
  $$-(\nu_h(\boldsymbol{A}_1\boldsymbol{W}_x + \boldsymbol{A}_2\boldsymbol{W}_y))_x - (\nu_h(\boldsymbol{B}_1\boldsymbol{W}_x + \boldsymbol{B}_2\boldsymbol{W}_y))_y\;.$$
- **Formal witness & repair (`Papers/arxiv_2308_10357/Extensions2D.lean`, proved under standard Lean axioms)**:
  - `Papers.arxiv_2308_10357.eq_ext_ev_eqn_x_vs_y_discrepancy` evaluates the literal outer $x$-derivative vs. the intended outer $y$-derivative on the smooth $x$-independent 2D Euler field $W(x, y) = \mathrm{eulerState2D}(\rho_0, 0, 0, y^2 / 2)$ with $\rho_0 \neq 0$ and uniform positive viscosity $\nu_0 \neq 0$. Here $\partial_x W = 0$ and $\partial_y W = [0, 0, 0, \rho_0 y]^T$; the printed outer $x$-derivative vanishes identically (eliminating all $y$-direction artificial diffusion), whereas the repaired outer $y$-derivative equals $[0, 0, 0, \nu_0 \rho_0]^T \neq 0$.
  - `Papers.arxiv_2308_10357.hvViscousCellRhs2D`, `Papers.arxiv_2308_10357.sum_hvViscousCellRhs2D_periodic_eq_zero`, and `Papers.arxiv_2308_10357.hvViscousNodeRhs2D` implement the repaired outer $y$-divergence discretization matching `section_ext.tex` lines 153–190.

## Source & Attribution

- **Title**: *An Explicit Fourth-Order Hybrid-Variable Method for Euler Equations with A Residual-Consistent Viscosity*
- **Author(s)**: Xianyi Zeng
- **Copyright**: Copyright © 2023 Xianyi Zeng (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.10357 (`arXiv:2308.10357v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

| Module | Paper Scope | Summary of Contents |
|:--- |:--- |:--- |
| [`Papers/arxiv_2308_10357/`](Papers/arxiv_2308_10357/) | Umbrella root | Exports all twelve formalization modules |
| [`Defs.lean`](Papers/arxiv_2308_10357/Defs.lean) | §2 (`section_hv.tex`) | Polytropic Euler EOS, 1D/multi-D states, upwind DDOs + `O(h³)` bounds, AV scaling & centered DDOs, periodic viscous conservation, RK4, CFL step, Gauss–Legendre IC |
| [`SymbolStability.lean`](Papers/arxiv_2308_10357/SymbolStability.lean) | §3 (`section_anal.tex`) | Semi-discrete linear advection symbol `C_θ`, characteristic polynomial, Lemmas 3.2 & 3.3 (`lm:anal_sc_sw_diff`, `lm:anal_sc_sw_stab`), fifth-order Puiseux roots |
| [`SimpleWave.lean`](Papers/arxiv_2308_10357/SimpleWave.lean) | §3 (`section_anal.tex`) | Simple-wave modal ODEs and amplitudes, `O(h⁴)` & linear-in-`m` amplitude bounds, periodicity, discrete `L²` uniqueness on `[0, T]` |
| [`Superconvergence.lean`](Papers/arxiv_2308_10357/Superconvergence.lean) | §3 (`section_anal.tex`) | Theorem 3.1 (`thm:anal_sc_sw`), Fourier extension, Theorem 3.4 (`thm:anal_esc`), Theorem 3.5 (`thm:anal_conv`), universal `forall` ODE versions, non-vacuity witness |
| [`EulerBridge1D.lean`](Papers/arxiv_2308_10357/EulerBridge1D.lean) | §2 (`section_hv.tex`) | 1D Euler Jacobian & eigendecomposition, Fréchet derivative, canonical `CompressibleEuler` (`Entropy`, `EntropyPair`, `GQL`) bridges, 1D Euler HV nodal/cell specializations |
| [`ResidualViscosity.lean`](Papers/arxiv_2308_10357/ResidualViscosity.lean) | §4 (`section_rcv.tex`) | Cellular specific-entropy residual, BDF1/BDF2 exactness & canonical bridges, normalization–sharpening–smoothing, `O(h⁶)`/`O(h⁷)` smooth bounds, startup & localized vNR saturation |
| [`Extensions2D.lean`](Papers/arxiv_2308_10357/Extensions2D.lean) | §5 (`section_ext.tex`) | 1D non-periodic boundary DDO & wall reflection, 2D Cartesian HV scheme, 2D AV scaling matrices & partial derivatives, 2D viscous residuals, `eq:ext_ev_eqn` formalization note witness |
| [`EulerBridge2D.lean`](Papers/arxiv_2308_10357/EulerBridge2D.lean) | §5 (`section_ext.tex`) | 2D Euler fluxes & canonical `CompressibleEuler` bridges, closed-form `x`/`y` Jacobians & eigendecompositions, `HasFDerivAt`, 2D Euler HV nodal/cell specializations |
| [`ResidualViscosity2D.lean`](Papers/arxiv_2308_10357/ResidualViscosity2D.lean) | §5.3 (`section_ext.tex`) | Fully discrete 2D BDF1/BDF2 entropy residual, 2D normalization scales, tensor-product smoother `M_ave^3 ∘ M_max^2`, `O(h⁷)` smooth bound, localized 2D vNR saturation |
| [`BoundaryExtensions2D.lean`](Papers/arxiv_2308_10357/BoundaryExtensions2D.lean) | §5.1–5.2 (`section_ext.tex`) | 1D Cauchy vs. IBVP advection ODE matrices (`eq:ext_bc_ode`, `fg:ext_bc_eigs`), 2D right/top boundary fluxes & edge averages, 2D slippery wall projection & ghost mirroring |
| [`NumericalBenchmarks.lean`](Papers/arxiv_2308_10357/NumericalBenchmarks.lean) | §6.1 (`section_num.tex`) | 1D Cauchy/IBVP setups & advection entropy residual bridge, composite wave, wave-collision symmetry & positivity, Sod shock tube setup |
| [`NumericalBenchmarks2D.lean`](Papers/arxiv_2308_10357/NumericalBenchmarks2D.lean) | §6.2 (`section_num.tex`) | 2D KPP flux/domain/BC & entropy bridge, traveling 2D isentropic vortex PDE solution, steady Taylor–Green vortex with heat source & entropy residual, shock-bubble domains & BCs |
| [Formalization Notes](#formalization-notes) | §5 (`section_ext.tex:119`) | Outer `x`-vs-`y` divergence-index discrepancy in `eq:ext_ev_eqn` |

## Key Formalized Results (`namespace Papers.arxiv_2308_10357`)

- **1D Euler Structure & Hybrid-Variable Consistency (§2, `Defs.lean`, `EulerBridge1D.lean`)**:
  - `hasDerivAt_pressure_at_const_entropy`: thermodynamic identity `(\partial p/\partial\rho)|_s = c_s^2`.
  - `eulerState_eq_consToFin`, `pressure_eq_eulerPressureOfCons`, `eulerFlux1D_eq_eulerFlux`, `eulerFluxJacMatrix_1D_eq_eulerJacobian1D`, `eulerFluxJacEigvecMatrix_1D_eq_eulerRightEigenvectors1D`: exact bridges to canonical `CompressibleEuler` (`Entropy`, `EntropyPair`, `GQL`).
  - `hasFDerivAt_eulerFlux1D_char_decomp`, `eulerJacobian1D_eq_char_decomp_of_admissible`: exact flux Jacobian `J = \partial F/\partial W = R \Lambda R^{-1}` connected to Fréchet differentiability and `soundSpeed1D`.
  - `ddoLeft_exact_cubic`, `ddoRight_exact_cubic`, `ddoLeft_error_bound`, `ddoRight_error_bound`: third-order upwind Hermite DDO exactness on cubics and `(5 M / 24) |h|³` remainder bounds for `C⁴` functions.
  - `ddoCentralFirst_exact_quadratic`, `ddoCentralSecond_exact_cubic`, `hasDerivAt_eulerScalingMatrix1D`, `sum_hvSemiCellRhs1D_periodic_eq_zero`, `sum_hvViscousCellRhs1D_periodic_eq_zero`: conservative AV scaling matrix derivatives, second-order centered DDO exactness, and periodic inviscid & viscous conservation.
  - `hvEulerSemiNodeRhs1D`, `hvEulerViscousNodeRhs1D`, `hvEulerViscousCellRhs1D`, `hvEulerSemiNodeRhs1D_eq_GQL`: 1D Euler specializations of the HV operators and `CompressibleEuler.GQL` equivalence.
  - `hvRk4Step_eq_rk4Step`, `maxCharSpeed_mul_cflTimeStep1D_le`, `gaussLegendreCellInit1D_exact_cubic`: RK4 bridge, CFL bound, and exactness of 2-point Gauss–Legendre initialization on cubics.
- **Stability, Superconvergence & Convergence (§3, `SymbolStability.lean`, `SimpleWave.lean`, `Superconvergence.lean`)**:
  - `norm_sub_roots_charPoly_ge_three` (Lemma 3.2, `lm:anal_sc_sw_diff`): uniform root separation `|\mu_1(\theta) - \mu_2(\theta)| \ge 3`.
  - `re_root_charPoly_nonneg` (Lemma 3.3, `lm:anal_sc_sw_stab`): right-half-plane root localization `\mathrm{Re}\,\mu_{1,2}(\theta) \ge 0` for all `\theta \in \mathbb{R}`.
  - `eq_of_isSemiDiscreteAdvectionSol_periodic`: discrete `L²` energy uniqueness of `N`-periodic solutions to the semi-discrete HV advection ODE on `[0, T]`.
  - `simple_wave_superconvergence`, `simple_wave_superconvergence_forall` (Theorem 3.1, `thm:anal_sc_sw`): uniform fourth-order `O(h⁴)` nodal and cell-average superconvergence on simple-wave initial data, both constructively and for every `N`-periodic continuous solution.
  - `essential_fourth_order_accuracy`, `essential_fourth_order_accuracy_forall` (Theorem 3.4, `thm:anal_esc`): `C h⁴ + \varepsilon` accuracy for arbitrary `L`-periodic `C^p` (`p \ge 3`) initial data.
  - `hv_advection_uniform_convergence`, `hv_advection_uniform_convergence_forall` (Theorem 3.5, `thm:anal_conv`): uniform convergence as `N \to \infty`, paired with `nonvacuity_cos_advection_hypotheses`.
- **Residual-Consistent Artificial Viscosity (§4, `ResidualViscosity.lean`)**:
  - `centeredCellDiff_exact_quadratic`, `bdf1_exact_affine`, `bdf2_exact_quadratic`, `bdfTimeDeriv_one_eq_backwardDiffQuot`, `bdfTimeDeriv_ge_two_eq_bdf2Derivative`: exactness of centered cell differences and BDF1/BDF2 temporal quotients bridged to `BackwardDifference.backwardDiffQuot` and `bdf2Derivative`.
  - `smoothIndicator1D_smooth_flow_bound`, `cellArtificialViscosity1D_smooth_flow_bound`, `nodeArtificialViscosity1D_smooth_flow_bound`: `O(h⁶)` indicator and `O(h⁷)` viscosity bounds preserving fourth-order accuracy in smooth flows (with explicit `0 ≤ h` positivity guards).
  - `cellArtificialViscosity1D_startup_zero_bound`, `cellArtificialViscosity1D_startup_one_bound`: `O(h³)` and `O(h⁵)` startup viscosity estimates.
  - `sharpenIndicator_eq_one_of_le`, `cellArtificialViscosity1D_eq_vonNeumannRichtmyer`, `cellArtificialViscosity1D_vonNeumannRichtmyer_localized_nonvacuous`, `shockIndicator1D_le_z0_of_h_le`: localized von Neumann–Richtmyer shock-wave saturation with an `N = 15` non-vacuity witness and asymptotic threshold `h \le (z_0 / C_Z)^{1/3}`.
- **Non-Periodic Boundaries, 2D Extensions & 2D Entropy Viscosity (§5, `Extensions2D.lean`, `EulerBridge2D.lean`, `ResidualViscosity2D.lean`, `BoundaryExtensions2D.lean`)**:
  - `ddoBoundaryLeft_exact_quadratic`, `cauchyAdvectionMatrix1D_mulVec_eq_hv`, `ibvpAdvectionMatrix1D_mulVec_eq_hv`, `ibvpAdvectionMatrix1D_det_ne_zero`, `advectionMatrix1D_n20_spectrum`: second-order boundary DDO and semi-discrete 1D Cauchy vs. Dirichlet IBVP ODE matrices (`eq:ext_bc_ode`, `fg:ext_bc_eigs`).
  - `edgeFluxYInt2D_exact_cubic`, `edgeFluxYBcRight2D_exact_quadratic`, `edgeAvgHorizBcTop02D_exact_quadratic`, `edgeAvgVertBcLeft02D_exact_quadratic`, `ddoCentralYYNode2D_exact_cubic`: interior fourth-order and boundary third-order 2D edge flux/average reconstructions.
  - `pressure2D_wallNodeProjectX2D`, `eulerFluxX2D_wallNodeProjectX2D`, `edgeAvgVertInt2D_wallGhostX_normal_eq_zero`, `edgeAvgHorizInt2D_wallGhostY_normal_eq_zero`: 2D slippery wall nodal projections and ghost reflections preserving pressure and canceling normal boundary fluxes.
  - `eulerJacobianX2D_eq_char_decomp_of_admissible`, `eulerJacobianY2D_eq_char_decomp_of_admissible`, `hvEulerSemiNodeRhs2D_eq_GQL`, `hvEulerViscousNodeRhs2D_eq_GQL`, `sum_hvEulerViscousCellRhs2D_periodic_eq_zero`: 2D Euler `x`/`y` flux Jacobians, eigendecompositions, and `CompressibleEuler.GQL` operator bridges.
  - `discreteCellEntropyResidual2D_ge_two_eq_bdf2Derivative`, `fullCellArtificialViscosity2D_smooth_flow_bound`, `fullCellArtificialViscosity2D_eq_vonNeumannRichtmyer`, `fullCellArtificialViscosity2D_vonNeumannRichtmyer_localized_nonvacuous`: 2D BDF2 residual, `O(h⁷)` smooth bound, and `15 × 15` localized 2D vNR witness.
  - `sum_hvSemiCellRhs2D_periodic_eq_zero`, `sum_hvViscousCellRhs2D_periodic_eq_zero`, `eq_ext_ev_eqn_x_vs_y_discrepancy`: 2D discrete periodic conservation and formal witness for the `eq:ext_ev_eqn` outer-derivative index typo (`## Formalization Notes`).
- **Numerical Benchmarks & Exact Solutions (§6, `NumericalBenchmarks.lean`, `NumericalBenchmarks2D.lean`)**:
  - `cauchyExact1D_is_advection_sol`, `ibvpDirichlet1D_eq_traveling`, `linearAdvectionSemiCellEntropyResidual1D_eq_semiCellEntropyResidual1D`, `gsteInitial1D_nonneg`, `gsteInitial1D_le_one`, `hvSemiCellRhs1D_wallGhost_symm`, `sodInitial1D_pos`: 1D linear-advection and Euler benchmark properties and entropy residual bridge.
  - `hasDerivAt_kppFlux`, `kppInitial2D_eq_dirichlet_on_boundary`, `kppSemiCellEntropyResidual2D_eq_semiCellEntropyResidual2D`, `vortexExact2D_pos`, `specificEntropy2D_vortexExact2D`, `vortexExact2D_is_euler_solution`: 2D KPP domain/BC/entropy bridge and traveling isentropic vortex PDE verification.
  - `taylorGreen_is_steady_euler_solution`, `hasFDerivAt_specificEntropy2D`, `taylorGreenCellEntropyResidual2D`, `taylorGreen_steady_entropy_balance`: steady 2D Taylor–Green Euler solution with heat source and exact continuous/discrete source-term entropy residual balance.
  - `shockBubbleFullDomain2D`, `shockBubbleHalfDomain2D_subset_full`, `isShockBubbleHalfBC_of_full_symm`, `isShockBubbleBC_initial_witness`: shock-bubble domains, boundary conditions, and half-domain symmetry reduction.

## Canonical Upstream Carriers Used

- `PaperLib.Analysis.CompressibleEuler.{RadialEquations, Entropy, EntropyPair, GQL}`: `polytropicPressure`, `polytropicSoundSpeedSq`, `multiDSpecificTotalEnergy`, `eulerPressureOfCons`, `velocityOfCons`, `internalEnergyOfCons`, `eulerFlux`, `eulerFluxJacMatrix`, `eulerFluxJacEigvals`, `eulerFluxJacEigvecMatrix`, `eulerFluxJacLeftEigMatrix`, `eulerFluxJacMatrix_conj_eigvec`.
- `PaperLib.NumericalAnalysis.FiniteDifference.HjWeno.CellAverage`, `PaperLib.NumericalAnalysis.SemiLagrangian.GridNorm`, `PaperLib.NumericalAnalysis.FiniteVolume.LaxFriedrichs`: `uniformGridNode`, `uniformGridPoint`, `bwdDiff`, `FiniteVolume.backwardDiff`.
- `PaperLib.NumericalAnalysis.Quadrature.GaussLegendreLobatto`: `Quadrature.gaussLegendreUnitNodes`, `Quadrature.gaussLegendreUnitRule`.
- `PaperLib.NumericalAnalysis.TimeIntegration.{RungeKuttaFour, BackwardDifference, IntegratingFactor}`: `rk4Stage1`–`rk4Stage4`, `rk4Step`, `backwardDiffQuot`, `bdf2Derivative`.
- `TauCeti.Analysis.Calculus.PeriodicDeriv`, `TauCeti.Analysis.Fourier.Decay`, `TauCeti.Analysis.Fourier.FourierCoeffOn`.
- `Mathlib.Analysis.Fourier.AddCircle` and Mathlib calculus/measure/algebra/linear-algebra foundations.

## Building & Checking

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2308_10357'
lake exe axioms --module 'Papers.arxiv_2308_10357'
```
