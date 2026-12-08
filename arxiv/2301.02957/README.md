# Semi-Analytical Solutions of Shallow Water Waves with Idealised Bottom Topographies (`arXiv:2301.02957v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of all theoretical results in Chang Liu and Antwan D. Clark, *Semi-analytical solutions of shallow water waves with idealised bottom topographies* (`arXiv:2301.02957v3`, *Geophysical & Astrophysical Fluid Dynamics*, 2023, Volume 117, Issue 1, Pages 35–58), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Semi-Analytical Solutions of Shallow Water Waves with Idealised Bottom Topographies*
- **Author(s)**: Chang Liu, Antwan D. Clark
- **Copyright**: Copyright © 2023 Chang Liu, Antwan D. Clark (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.02957 (`arXiv:2301.02957v3`); DOI: https://doi.org/10.1080/03091929.2023.2169283; Geophysical & Astrophysical Fluid Dynamics, 2023, Volume 117, Issue 1, Pages 35-58
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Content

Every theoretical statement in Sections 2, 3, and 4 of `arXiv:2301.02957v3` (`GAFD-2022-0015-main.tex`) is formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Section 2 — Adomian Decomposition Formulation**:
  - Classical partial differentiability (`HasSWEDerivsAt`), governing non-dimensional 2D rotating shallow water equations (`IsSWESolutionOn`, `IsSWESolution`, `(1a)`–`(1c)`), idealised parabolic bottom topography `D(x, y) = D₀ (1 - x² / L² - y² / l²)` (`idealBottom`, `(2)`), initial conditions (`SatisfiesSWEInitial`, `(3a)`–`(3c)`), Adomian polynomials (`adomianPoly`, `(6)`), recursive ADM iterates (`admStep`, `admSeq`, `admU`, `admV`, `admH`, `(5a)`–`(5c)`), partial sums (`admPartialSum`, `(7)`), and time-domain / global series decomposition (`IsADMDecompositionOn`, `IsADMDecomposition`, `(4)`).
  - **Lemma 2.1** (`adm_partial_derivative_coeff`, ): if `u₀, v₀` have vanishing second spatial partial derivatives and `h₀` has vanishing third spatial partial derivatives, then every ADM iterate `(u_n, v_n, h_n)` has spatially affine velocities and spatially quadratic surface height with vanishing higher-order spatial derivatives.
  - **Theorem 2.2** (`adm_ansatz_connection`, `adm_ansatz_connection_global`, ): any convergent ADM series solution `(u, v, h)` on a time domain `T : Set ℝ` arising from such initial data satisfies the classical spatial ansatz `u(x, y, t) = ũ₀(t) + ũ_x(t) x + ũ_y(t) y`, `v(x, y, t) = ṽ₀(t) + ṽ_x(t) x + ṽ_y(t) y`, and `h(x, y, t) = h̃₀(t) + h̃_x(t) x + h̃_y(t) y + ½ h̃_{xx}(t) x² + ½ h̃_{yy}(t) y² + h̃_{xy}(t) x y`, together with an unconditional non-degenerate parabolic-bottom witness (`adm_ansatz_connection_nonvacuous`, `D₀ = 1, L = 1, l = 1`).
- **Section 3.1 — Inertial Oscillations in Geostrophic Flows**:
  - Initial conditions I–III (`condIInitial`, `condIIInitial`, `condIIIInitial`, `(14)`–`(16)`) and closed-form trigonometric inertial oscillation fields (`inertialOscillationU`, `inertialOscillationV`, `inertialOscillationH`, `(24a)`–`(24c)`).
  - **Lemma 3.1** (`adm_partial_derivative_coeff_sin`, ): over a flat bottom `D = 0`, if `(u₀, v₀)` have vanishing first spatial partial derivatives and `h₀` has vanishing second spatial partial derivatives (planar `h₀`), then every positive-order ADM iterate `(u_n, v_n, h_n)` (`n ≥ 1`) has vanishing first spatial partial derivatives.
  - **Theorem 3.2** (`adm_order_n_sin`, `swe_iff_reduced_ode_sin`, ): spatial uniformity of `(u, v)`, planar form of `h`, and `HasDerivAt` reduction of the SWE on a time domain `T` (`0 ∈ T`) to the three-variable ODE system `(23a)`–`(23c)`, with non-degenerate witness `adm_order_n_sin_nonvacuous`.
  - **Theorem 3.3** (`general_inertial_oscillations`, `inertialOscillation_unique_of_ode`, ): full verification that the closed-form inertial oscillation solution solves the rotating SWE, satisfies initial condition I, equals the convergent ADM Taylor series for all `f_bar ≠ 0`, and is the unique solution of the reduced ODE system `(23a)`–`(23c)`.
  - **Corollary 4** (Section 3.1, `one_sided_inertial_oscillations_i`, `one_sided_inertial_oscillations_ii`, ): specializations to one-sided surface gradients (`η_y = 0` and `η_x = 0`, `(25a)`–`(26c)`).
- **Section 3.2 — Anticyclonic Vortices with Finite Escape Times**:
  - Initial conditions IV–VII (`condIVInitial`–`condVIIInitial`, `(27)`–`(30)`), initial anticyclonic vorticity (`anticyclonic_initial_vorticity`), and closed-form tangent/secant vortex solutions (`condIVExactU`–`condVIIExactH`, `(47a)`–`(48c)`, `(51a)`–`(52c)`).
  - **Lemmas 3.5 & 3.6** (`adm_partial_derivative_coeff_tan_u`, `adm_partial_derivative_coeff_tan_v`): vanishing of `u_n` (resp. `v_n`) for `n ≥ 1` and preservation of linear velocity and spatially constant surface height over `D = 0`.
  - **Theorems 3.7 & 3.8** (`adm_order_n_tan_u`, `adm_order_n_tan_v`, `swe_iff_reduced_ode_tan_u`, `swe_iff_reduced_ode_tan_v`): time-domain ADM spatial reduction and hypothesis-free `HasDerivAt` equivalence with the four-variable time-dependent ODE systems `(43a)`–`(43d)` and `(46a)`–`(46d)`, witnessed on `[0, π / 2)` by `adm_order_n_tan_u_nonvacuous` and `adm_order_n_tan_v_nonvacuous`.
  - **Theorems 3.9 & 3.10** (`anticyclonic_vor_a_i`, `anticyclonic_vor_a_ii`, `anticyclonic_vor_b_i`, `anticyclonic_vor_b_ii`, `condIV_unique_of_ode`–`condVII_unique_of_ode`, `condIV_isADMDecompositionOn`–`condVII_isADMDecompositionOn`, `condIV_escape_time_blowup`–`condVII_escape_time_blowup`, , ): classical PDE verification on `{t | cos (f_bar * t) ≠ 0}` and `[0, π / (2 * |f_bar|))`, reduced-ODE uniqueness, complex-analytic ADM series convergence on `(-π / (2 * |f_bar|), π / (2 * |f_bar|))` and `[0, π / (2 * |f_bar|))`, and finite-escape-time blow-up.
- **Section 4 — Relative Integral Squared Error Functionals**:
  - Definitions (`relIntegralSqError`, `convResidualSq`, `exactResidualSq`, `numADMResidualSq`, `numExactResidualSq`, `(55)`–`(59)`) together with non-negativity and exact-vanishing identities (`convResidualSq_eq_zero_of_isSWESolution`, `exactResidualSq_eq_zero`). Finite-difference numerical experiments and plots in Section 4 are computational illustrations and are not formalized.

## Formalization Notes

None.

## Module Map

- `Papers/arxiv_2301_02957/` — Top-level umbrella importing all modules of the formalization.
- `Papers/arxiv_2301_02957/Defs.lean` — Classical partial differentiability (`HasSWEDerivsAt`), governing PDE definitions, idealised bottom topography, Adomian polynomials and ADM recursion, time-domain ADM series decomposition (`IsADMDecompositionOn`), relative integral squared error functionals, and 2D smooth polynomial characterization helpers.
- `Papers/arxiv_2301_02957/AnsatzConnection.lean` — ADM polynomial preservation (Lemma 2.1), time-domain series ansatz theorem (Theorem 2.2), non-degenerate parabolic-bottom witness, and Section 4 residual identities.
- `Papers/arxiv_2301_02957/InertialOscillations.lean` — Geostrophic inertial oscillations over flat bottom topographies (Lemma 3.1, Theorem 3.2, Theorem 3.3 with reduced-ODE uniqueness, Corollary 4).
- `Papers/arxiv_2301_02957/AnticyclonicVortices.lean` — Anticyclonic vortices with finite escape times (Lemmas 3.5–3.6, Theorems 3.7–3.8, Theorems 3.9–3.10 with reduced-ODE uniqueness and initial vorticity).
- `Papers/arxiv_2301_02957/AnticyclonicConvergence.lean` — Complex-analytic ADM series convergence on `(-π / (2|f_bar|), π / (2|f_bar|))` and `[0, π / (2|f_bar|))`, finite-escape-time blow-up, and non-degenerate witnesses for Theorems 3.7–3.8.
