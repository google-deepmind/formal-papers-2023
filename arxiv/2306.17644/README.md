# Two-Phase Porous-Medium Flow via a Diffuse-Interface Model (`arXiv:2306.17644`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All formalization notes and statement discrepancies below pertain strictly to the compiled LaTeX
source `preprint_kelm_20230630.tex` (`arXiv:2306.17644v1`, 2023-06-30
preprint by Mathis Kelm, Carina Bringedal, and Bernd Flemisch). Every discrepancy witness,
counterexample, and amended formulation is proved in `Papers/arxiv_2306_17644/` strictly under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### Summary of Statement Discrepancies and Repairs

#### 1. Sharp-interface momentum pressure term (Eq. (2), line 269)

- **Source text**: Eq. (2) prints `-p_\alpha` rather than `-\nabla p_\alpha` on
  the right-hand side of the sharp-interface momentum balance (compare `-\nabla p` in
  Eq. (6b), line 332, and `\nabla p^\mathrm{out}_0` in Appendix A, line 1748).
- **Witness & repair**: `Papers.arxiv_2306_17644.IsSharpInterfaceBulkSol`
  (`PoreScaleModels.lean`) uses `-TauCeti.PDE.spatialGrad (p t) x`.
  `Papers.arxiv_2306_17644.literalScalarPressureMomResidual_counterexample` proves that a
  constant nonzero pressure hydrostatic state (`p ≡ c ≠ 0`, `v ≡ 0`, `g = 0`) satisfies
  `IsSharpInterfaceBulkSol` while leaving a nonzero residual `-c • e₀ ≠ 0` in the literal `-p`
  formulation (`literalScalarPressureMomResidual`).

#### 2. Omitted `1 / Re` prefactor in the non-dimensional capillary force (Eq. (13b), line 568; Eq. (20b), line 670; Eq. (39), line 960; Eq. (43), line 1009; Eq. (50), line 1134; Appendix B, lines 2167–2168, 2190; Appendix C, lines 2307, 2334, 2343)

- **Source text**: Dividing the dimensional momentum equation by `\hat{\mu}\hat{v}/\hat{L}^2` yields
  capillary prefactor `-(\gamma / (\hat{\mu}\hat{v})) \varepsilon (3\xi/2) = -(\varepsilon / \mathrm{Ca})(3\xi/2)`
  alongside `\mathrm{Re}` on the inertial terms (`preprint_kelm_20230630.tex`, lines 2162–2173,
  where lines 2167–2168 also omit `+` between `-\frac{\hat{p}\hat{L}}{\hat{\mu}\hat{v}}\bar\nabla\bar p`
  and the viscous stress divergence). Dividing further by `\mathrm{Re}` to normalize the inertial
  terms multiplies the capillary force by `1 / \mathrm{Re}`, giving `-(\varepsilon / (\mathrm{Re}\,\mathrm{Ca})) (3\xi/2)`,
  whereas the printed non-dimensional momentum equation (Eq. (13b), lines 568, 2190, 2307) and
  leading-order `\varepsilon^{-2}` momentum cell equations (Eq. (20b), Eq. (39), Eq. (43), Eq. (50),
  and lines 944, 2334, 2343) omit `1 / \mathrm{Re}`.
- **Witness & repair**: `IsNonDimMomentumEq` (`NonDimensional.lean`), `momentumResidual` and
  `momentumHigherOrder` (`MomentumExpansion.lean`), `IsMomentumCellPDE` and
  `IsSurfaceTensionCellSol` (`FlowUpscaling.lean`), and `IsTwoScaleModelSol` (`TwoScaleModel.lean`)
  use `(re * ca)⁻¹`. Counterexamples and algebraic discrepancies for `Re ≠ 1` are proved in
  `Papers.arxiv_2306_17644.eq11b_capillary_missing_re_counterexample` (`NonDimensionalWitnesses.lean`),
  `Papers.arxiv_2306_17644.momentumLeading_missing_re_discrepancy` (`MomentumExpansion.lean`), and
  `Papers.arxiv_2306_17644.surfaceCell_missing_re_discrepancy` (`FlowUpscaling.lean`).

#### 3. Appendix B slip boundary sign and missing `ξ` factors in phase field (Appendix B, lines 2198, 2204, 2225; Appendix C, lines 2352–2381, 2389–2392)

- **Source text**: Lines 2198, 2204, and 2389–2392 print `v = +\varepsilon\lambda (\partial_n v_t) t`
  with the opposite sign from Eq. (9a) (line 391), Eq. (14) (line 576), and Eq. (20d) (line 689).
  Additionally, lines 2225 and 2352–2381 multiply Eq. (15) by `\xi^2` while omitting one factor of
  `\xi` from the diffusion and potential terms, printing
  `\xi^2 \partial_t u - S\varepsilon\xi^2 \Delta u + \xi^2 \nabla\cdot(uv) = -S\varepsilon^{-1} P'(u)`.
- **Witness & repair**: `IsNonDimSlipBC` and `IsNonDimAllenCahnEq` (`NonDimensional.lean`) implement
  the consistent forms proved equivalent to the dimensional system in
  `isNonDimDiffuseSol_iff_isDiffuseInterfaceSol`. Witnesses are proved in
  `Papers.arxiv_2306_17644.appB_slipBC_sign_counterexample`,
  `Papers.arxiv_2306_17644.appB_phaseField_missing_xi_ne`, and
  `Papers.arxiv_2306_17644.appB_phaseField_missing_xi_counterexample`
  (`NonDimensionalWitnesses.lean`).

#### 4. Phase-field expansion index, cell equation sign, and trivial solution label (Eq. (20c), line 682; Eq. (21), line 704; line 746)

- **Source text**:
  - Line 682 (Eq. (20c)) prints `\nabla_y^2 u_0` inside the `\varepsilon^0`
    bracket in place of `\nabla_y^2 u_1` (contrast line 757, Eq. (26)).
  - Line 704 (Eq. (21)) prints `-S\xi \nabla_y^2 u_0 + \nabla_y\cdot(v_0 u_0) = +S\xi^{-1} P'(u_0)`
    with opposite potential sign relative to Eq. (20c) (lines 673–674) and Eq. (48) (line 1092).
  - Line 746 refers to the constant phase-1 solution of Eq. (21) as `u_1 = 1` instead of `u_0 = 1`.
- **Witness & repair**: `phaseField_asymptotic_expansion_divGrad` (`TwoScaleExpansion.lean`) proves
  the exact `\varepsilon^0` bracket with `\Delta_y u_1`, and
  `Papers.arxiv_2306_17644.phaseField_eq21_erratum_witness` exhibits a smooth solution where the
  printed `\Delta_y u_0` term differs from `\Delta_y u_1`. `IsPhaseFieldCellSol` and
  `isPhaseFieldCellSol_const_one` (`PhaseFieldUpscaling.lean`) formalize the amended equation for
  `u₀`, with discrepancies proved in `Papers.arxiv_2306_17644.literalEq22_ne_cellPhaseField` and
  `Papers.arxiv_2306_17644.literalEq22_ne_cellPhaseField_witness`.

#### 5. Advection-dominated scaling order assignment (Remark 1, lines 715–744)

- **Source text**: Line 717 cites Eq. (20e) instead of Eq. (20c) and places Eq. (23)
  (`\nabla_y\cdot(v_0 u_0) = 0`) at `\mathcal{O}(\varepsilon^{-2})` and Eq. (25) at
  `\mathcal{O}(\varepsilon^{-1})` (without updating `S` or retaining `\partial_t u_0`), whereas
  under `S = \varepsilon S_1` (a scaling where diffusion and reaction are shifted one order down
  relative to advection) the `\varepsilon^{-2}` coefficient vanishes identically,
  `\nabla_y\cdot(v_0 u_0)` sits at `\mathcal{O}(\varepsilon^{-1})`, and the mixed
  advection–diffusion–reaction terms sit at `\mathcal{O}(\varepsilon^0)`. (Line 716 also writes
  `S \in \mathcal{O}(\varepsilon^1)` where advection dominance is discussed, contrasted with
  `S \in \mathcal{O}(1)` on line 741.)
- **Witness & repair**: `phaseField_advection_dominated_expansion` (`TwoScaleExpansion.lean`)
  establishes the exact expansion under `S = ε * S₁`, and
  `Papers.arxiv_2306_17644.remark1_order_shift_witness` demonstrates `ε^2 * res = 2 * ε ≠ 0` and
  `ε * res = 2`.

#### 6. Contact-angle wall flux, Section 3.2.1 solvability step, omitted `= 0`, and omitted porosity factors (Eq. (28), lines 789–792; Eq. (32), lines 807–829; Eq. (35), lines 863–866; Eq. (38), line 913; Eq. (48), line 1098)

- **Source text**:
  - Eq. (28) (lines 789–792): `\int_{\mathcal{P}} (-S\xi \Delta_y u_0 + \nabla_y\cdot(v_0 u_0)) dy = 0`
    holds under periodicity and neutral contact angle `\theta_{\mathrm{eq}} = \pi / 2`, whereas
    non-neutral contact angles `\theta_{\mathrm{eq}} \ne \pi / 2` introduce nonzero wall flux via
    Eq. (22). Witnessed by `Papers.arxiv_2306_17644.eq29_nonneutral_boundary_flux_witness`
    and `Papers.arxiv_2306_17644.eq29_contactAngle_zero_boundary_flux_witness`
    (`PhaseFieldUpscaling.lean`).
  - Section 3.2.1 solvability step (Eq. (32), lines 807–829): from
    `-\mathcal{L}(u_0)(u_1) = A(u_0, v_0)` and `\nabla_x u_0 \in \ker \mathcal{L}(u_0)` (giving
    `\langle A(u_0, v_0), \nabla_x u_0 \rangle_{L^2(\Omega)} = 0`), the text concludes `A(u_0, v_0) = 0`
    whenever `\nabla_x u_0` is non-constant on `\Omega`. In general, `L²`-orthogonality to a
    non-constant `\nabla_x u_0 \in \ker \mathcal{L}(u_0)` does not imply `A(u_0, v_0) = 0` without
    additionally requiring `\mathcal{L}(u_0)(u_1) = 0`. Amended in
    `isMacroSaturationEq_zero_of_pf_int_and_solvability` (`PhaseFieldSolvability.lean`) with explicit
    `fredholmPotentialFunctional C S ξ (u₀ t x) (u₁ t x) = 0`; refuted without that hypothesis by
    `Papers.arxiv_2306_17644.eq29_solvability_counterexample` (`PhaseFieldSolvability.lean`), which
    constructs an explicit smooth `(u₀, v₀, u₁)` on `centerSquarePoreCell` satisfying `u₀ ∈ [0, 1]`,
    Eq. (28), non-constant `\nabla_x u_0 \in \ker \mathcal{L}(u_0)`,
    `\langle A(u_0, v_0), \nabla_x u_0 \rangle = 0`, and Eq. (27), yet `A(u_0, v_0) = 3 / 4 ≠ 0`
    everywhere on `\Omega`.
  - Eq. (35) (lines 863–866) omits `= 0`; formalized as
    `IsIntegratedMassBalance` (`= 0`) and derived in `integratedMassBalance_of_expansion`.
  - Eq. (38) (line 913) prints `-\delta(\int_{\mathcal{P}} u_0 dy - S^{(1)})`
    missing `\varphi^{-1}` before `\int_{\mathcal{P}} u_0 dy`, and Eq. (48) (line 1098) prints
    `\int_{\mathcal{P}} u_0 dy = S^{(1)}` missing `\varphi` on `S^{(1)}`
    (compare line 831, `S^{(1)} = \varphi^{-1} \int_{\mathcal{P}} u_0 dy`). Amended in
    `IsConservativeAllenCahnPDE` and `IsPhaseFieldCellSol`, with counterexamples
    `Papers.arxiv_2306_17644.eq39_missing_porosity_inv_counterexample` and
    `Papers.arxiv_2306_17644.eq48_missing_porosity_counterexample` (`PhaseFieldUpscaling.lean`).

#### 7. Dilatation coefficient sign, auxiliary flow viscous signs, and stress grouping (Eq. (39), line 956; Eq. (42), lines 984–988; Eq. (43), lines 1003–1010; Eq. (49), lines 1108–1112; Eq. (50), lines 1128–1135)

- **Source text**:
  - Eq. (39) (line 956) prints `-\frac{\mu(u_0)}{\mathrm{Re}}(\nabla_y^2 v_0 - \frac{1}{3}\nabla_y(\nabla_y\cdot v_0))`
    with `-1/3` instead of `+1/3`, since `\nabla_y\cdot(\nabla_y v_0 + (\nabla_y v_0)^T - \frac{2}{3}(\nabla_y\cdot v_0)\mathbf{I}) = \nabla_y^2 v_0 + \frac{1}{3}\nabla_y(\nabla_y\cdot v_0)`.
  - Eq. (42), Eq. (43), Eq. (49), and Eq. (50) write
    `+\frac{1}{\mathrm{Re}} \nabla_y \cdot (\mu(u_0) 2\varepsilon_y(w_j) - \frac{2}{3}(\nabla_y\cdot w_j)\mathbf{I})`
    on the right-hand side against `\overline{\mathrm{Eu}}(e_j + \nabla_y \Pi_j)` (or `\overline{\mathrm{Eu}}\nabla_y \Pi_0`),
    which (1) reverses the viscous sign relative to the linear superposition
    Eq. (40) (`v_0 = -\sum_j w_j \partial_{x_j} p_0 - w_0`) and Darcy law
    Eq. (47b) (`\bar v^{(k)} = -\mathcal{K}^{(k)}\nabla p_0 - \mathcal{M}^{(k)}`),
    and (2) omits parentheses grouping `2\varepsilon_y(w_j) - \frac{2}{3}(\nabla_y\cdot w_j)\mathbf{I}`
    under `\mu(u_0)`.
- **Witness & repair**: Repaired with `+(1/3) • ...` in `divMatrix_newtonViscousStress_const`,
  `divMatrix_newtonViscousStress`, and `isMomentumCellPDE_iff_dilatation`, with `\mu` scaling the
  full tensor via `TauCeti.PDE.newtonViscousStress`, and with `-re⁻¹ • divMatrix (...)` in
  `IsPressureCellSol` and `IsSurfaceTensionCellSol` (`Defs.lean`, `FlowUpscaling.lean`).
  Discrepancies are proved in `Papers.arxiv_2306_17644.eq37_dilatation_sign_counterexample`,
  `Papers.arxiv_2306_17644.velocity_decomposition_sign_discrepancy`,
  `Papers.arxiv_2306_17644.surfaceTension_sign_discrepancy`,
  `Papers.arxiv_2306_17644.cellProblem_missing_parens_discrepancy` (`FlowUpscaling.lean`), and
  `Papers.arxiv_2306_17644.velocity_decomposition_sign_discrepancy_channel`
  (`PoiseuilleChannel.lean`).

#### 8. Sharp-interface limit inner-profile sign, pressure-free normal balance, and jump conventions (Appendix A, lines 1829, 1841–1848, 1868–1872, 1912, 1929–2012, 2028, 2033–2039, 2046–2052)

- **Source text**:
  - Lines 1829 and 1841–1848: with normal `n` pointing from fluid 1 (`u = 1`) into fluid 2 (`u = 0`),
    the decreasing inner profile `u_0(z) = (1 + \exp(4z/L))^{-1}` satisfies `u_0(-\infty) = 1`,
    `u_0(+\infty) = 0`, `\partial_z u_0 = -L^{-1}\sqrt{2P(u_0)} < 0`, and `u_0(z) = (1 - \tanh(2z/L))/2`,
    whereas the preprint prints `u_0(y_{1/2-}) = 0`, `\partial_z u_0 \ge 0`, `\partial_z u_0 = L^{-1}\sqrt{2P(u_0)}`,
    and `(1 + \tanh(2z/L))/2`.
  - Lines 1868–1872: the inner mass balance omits `\cdot n_0` in `\partial_z (v_0 \rho(u_0))` and swaps
    `\rho(1)` and `\rho(0)` at `y_{1/2\pm}`.
  - Lines 1929–2012 (the `\mathcal{O}(\bar{\xi}^{-2})` inner momentum equation in Appendix A): the
    `\mathcal{O}(\bar{\xi}^{-2})` inner momentum balance omits any `\mathcal{O}(\bar{\xi}^{-1})`
    inner capillary pressure term `-\partial_z p_{-1}^{\mathrm{inn}} \mathbf{n}_0`. Combining the
    full unprojected pressure-free vector balance with
    `\partial_z \mathbf{v}_0^{\mathrm{inn}} \cdot \mathbf{n}_0 = 0` (`\gamma, L \neq 0`,
    `u_0 \in [0, 1]`) annihilates the normal viscous term and forces `u_0` to be constant, which
    cannot hold for the diffuse-interface profile `u_0(z) = (1 + \exp(4z/L))^{-1}`; taking the
    tangential projection (`\cdot \mathbf{t}_0` with `\mathbf{t}_0 \cdot \mathbf{n}_0 = 0`, lines
    2000–2003) before applying `\partial_z \mathbf{v}_0^{\mathrm{inn}} \cdot \mathbf{n}_0 = 0` avoids
    the contradiction and yields `\partial_z \mathbf{v}_0^{\mathrm{inn}} = 0` in arbitrary dimension `d`.
  - Lines 1912, 1997–1998, 2028, 2033–2039, 2046–2052: moving momentum terms to `0 = ...` omits
    `n_0` in `(\partial_z v_0 \cdot n_0)` (line 1997), drops `+\nabla_\Gamma v_0` (line 2028), and
    inverts the fundamental-theorem jump sign (`[\psi]` vs `-[\psi]`, lines 2046–2049), canceling with
    the capillary sign to give Eq. (5).
- **Witness & repair**: Proved in `SharpInterfaceLimit.lean` (`innerProfileDec_eq_half_sub_tanh`,
  `innerProfileDec_firstIntegral`, `mass_jump_of_inner_balance_normal`,
  `tangential_deriv_eq_zero_of_inner_mom`, `capillary_stress_jump_of_inner_momentum`,
  `stressJump_eq_of_capillary_jump`) with counterexamples
  `Papers.arxiv_2306_17644.appA_tanh_sign_counterexample` and
  `Papers.arxiv_2306_17644.appA_inner_mom_normal_pressure_discrepancy` (via
  `u₀_const_of_pressureFree_inner_mom_normal`) and non-vacuity witness
  `tangential_deriv_eq_zero_of_inner_mom_witness`.

## Source & Attribution

- **Title**: *Upscaling and Effective Behavior for Two-Phase Porous-Medium Flow using a Diffuse Interface Model*
- **Author(s)**: Mathis Kelm, Carina Bringedal, Bernd Flemisch
- **Copyright**: Copyright © 2023 Mathis Kelm, Carina Bringedal, Bernd Flemisch (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.17644 (`arXiv:2306.17644v1`); arXiv math.AP (2023-06-30)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This Lean 4 formalization covers the mathematical models, derivations, asymptotic expansions, cell
problems, effective-parameter analysis, and sharp-interface limit of `preprint_kelm_20230630.tex`
(`arXiv:2306.17644v1`, 2023-06-30 preprint), with all declarations strictly inside
`namespace Papers.arxiv_2306_17644`. Every theorem, witness, and counterexample is proved under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and no
external axiomatized theorems.

Specifically formalized:
- **Section 2 (Sections 2.1–2.2, Eqs. (1)–(9))**: Sharp-interface two-phase Navier–Stokes model
  (`IsSharpInterfaceBulkSol`, `IsSharpInterfaceFluidInterface`, `IsSharpInterfaceSol`), diffuse-interface
  quasi-incompressible Navier–Stokes–Allen–Cahn system (`IsDiffuseMassEq`, `IsDiffuseMomentumEq`,
  `IsAdvectiveAllenCahnEq`, `IsNavierSlipBC`, `IsContactAngleBC`, `IsDiffuseInterfaceSol`), stress
  rewrites, structural equivalences, and 2D hydrostatic and capillary-jump witnesses.
- **Section 3.1 & Appendix B (Eqs. (12)–(18))**: Reference scales, dimensionless
  numbers (`Re`, `Ca`, `Eu`, `Fr`, `S`), scaling calculus, non-dimensionalized PDEs, exact
  equivalence `isNonDimDiffuseSol_iff_isDiffuseInterfaceSol`, and discrepancy witnesses.
- **Section 3.2 & Appendix C (Eqs. (19)–(20), Remark 1)**: Two-scale differential
  calculus, polynomial expansion algebra, full asymptotic expansions of momentum, mass, phase field,
  and boundary conditions, `HasDerivAt` coefficient extraction, and Remark 1 advection-dominated
  order analysis.
- **Section 3.2.1 (Eqs. (21)–(38))**: Averaged saturations, phase velocities,
  specific interfacial area, Leibniz pore-integral derivations of the integrated phase-field and
  mass equations, Fredholm potential functional, solvability analysis (including the repaired
  condition `\mathcal{L}(u₀)(u₁) = 0` and explicit counterexample `eq29_solvability_counterexample`),
  and conservative Allen–Cahn mass conservation.
- **Section 3.2.2 & Section 3.3 (Eqs. (39)–(50))**:
  Momentum cell PDE and dilatation equivalence, pressure-driven (`IsPressureCellSol`) and
  surface-tension (`IsSurfaceTensionCellSol`) auxiliary cell problems, linear velocity–pressure
  superposition (`velocity_decomposition_solves_cell_pde`), effective permeability/mobility and
  surface-tension tensors (`effectivePerm`, `relativePerm`, `effectiveSurfTen`), macroscopic Darcy
  averaging (`macroAvgPhaseVel_eq_effectiveDarcy`), and the coupled two-scale model
  (`IsTwoScaleModelSol`).
- **Section 4.3 (Eqs. (51)–(52)) & Channel Verification**: Analytical properties
  investigated in Section 4.3 (single-phase limit, equal-fluid-properties sum-to-one, nested-profile
  monotonicity, symmetric cancellation of `effectiveSurfTen`, and strict monotonicity/range
  properties of `radialInitProfile`), plus an explicit analytical 2D Poiseuille channel verification of
  `IsTwoScaleModelSol`.
- **Appendix A**: Matched asymptotic expansions in `\bar{\xi} \to 0` recovering bulk
  Navier–Stokes, inner `tanh`/logistic profile ODEs and improper integrals, interface normal velocity,
  mass jump, tangential shear vanishing, and the Young–Laplace stress jump.

**Out of scope / non-formalized empirical artifacts**: Finite-volume spatial discretizations, Newton
linearizations, DuMuˣ solver runs, ParaView streamline postprocessing, and numerical convergence plots
in Sections 4.1–4.3 are empirical PDE simulation experiments rather than mathematical theorems and are
not replicated as numerical solver code; the mathematical PDE formulations, analytical Section 4.3
properties, and analytical channel verification are formalized in full.

**Statement discrepancies & repairs**: Several sign, scaling, porosity-factor, index, and solvability
discrepancies in the preprint text are amended in the formalized definitions/theorems and witnessed
by explicit counterexamples under standard Lean axioms; see `## Formalization Notes` for full details.

## Module Map

| Module | Source correspondence | Role |
|:--- |:--- |:--- |
| `Papers/arxiv_2306_17644/` | Whole paper | Top-level re-export umbrella |
| `Papers/arxiv_2306_17644/Defs.lean` | Sec. 2, Sec. 3.2 (Eqs. (19), (21)–(22), (39)) | Pore cells, fluid properties, double well, stress & boundary operators |
| `Papers/arxiv_2306_17644/PoreScaleModels.lean` | Sec. 2.1–2.2 (Eqs. (1)–(9)) | Sharp- and diffuse-interface models, equivalences, hydrostatic witness |
| `Papers/arxiv_2306_17644/NonDimensional.lean` | Sec. 3.1 (Eqs. (12)–(18)), App. B | Reference scales, dimensionless numbers, scaling calculus, equivalence |
| `Papers/arxiv_2306_17644/NonDimensionalWitnesses.lean` | Eq. (13b), App. B | Counterexamples for omitted `1/Re`, slip sign, and missing `ξ` factors |
| `Papers/arxiv_2306_17644/PhaseFieldUpscaling.lean` | Sec. 3.2.1 (Eqs. (21)–(22), (28), (34)–(38)), Eq. (48), Eq. (52) | Averaged quantities, phase-field cell problem, conservative Allen–Cahn |
| `Papers/arxiv_2306_17644/TwoScaleCalculus.lean` | Sec. 3.2, App. C | Two-scale differential rules and polynomial expansion algebra |
| `Papers/arxiv_2306_17644/MomentumExpansion.lean` | Sec. 3.2 (Eq. (20b)), App. C | Momentum asymptotic expansion, `∇_y p₀ = 0`, `(Re Ca)⁻¹` discrepancy |
| `Papers/arxiv_2306_17644/TwoScaleExpansion.lean` | Sec. 3.2 (Eqs. (20a), (20c)–(20e), Remark 1, Eqs. (23)–(25)), App. C | Mass, phase-field, BC expansions, Remark 1 order shift |
| `Papers/arxiv_2306_17644/FlowUpscaling.lean` | Sec. 3.2.2 (Eqs. (39)–(43)), Sec. 3.3 (Eqs. (49)–(50)) | Momentum dilatation equivalence, velocity cell problems, superposition |
| `Papers/arxiv_2306_17644/PhaseFieldSolvability.lean` | Sec. 3.2.1 (Eqs. (26)–(35)) | Pore-integral Leibniz calculus, Eq. (28)/(32) derivations, solvability counterexample |
| `Papers/arxiv_2306_17644/TwoScaleModel.lean` | Sec. 3.3 (Eqs. (47)–(50)), Sec. 4.3 (Eqs. (51)–(52)) | Effective tensors, `IsTwoScaleModelSol`, Sec. 4.3 analytical properties |
| `Papers/arxiv_2306_17644/PoiseuilleChannel.lean` | Sec. 3.2.2–3.3 (Eqs. (42)–(50)) | 2D Poiseuille channel cell and coupled `IsTwoScaleModelSol` witness |
| `Papers/arxiv_2306_17644/SharpInterfaceLimit.lean` | App. A | Matched asymptotics, inner `tanh` integrals, mass and Young–Laplace jumps |

## Building & Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2306_17644
lake exe axioms --module Papers.arxiv_2306_17644
```
