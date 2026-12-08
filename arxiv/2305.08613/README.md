# Reconnection of Infinitely Thin Antiparallel Vortices and Coherent Structures

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, derivations, stability theorems, a priori
reconnection bounds, numerical-scheme analyses, and coherent-structure models in
`arXiv:2305.08613v2` inside `namespace Papers.arxiv_2305_08613`.

## Formalization Notes

The notes below record mathematical discrepancies identified in the compiled LaTeX source of Sergei
Iakunin and Luis Vega, *Reconnection of infinitely thin antiparallel vortices and coherent
structures* (`arXiv:2305.08613v2`, 2023). Each entry cites the compiled source location, the
compiling counterexample theorem in `namespace Papers.arxiv_2305_08613`, and the repaired
statement proved in Lean under standard Lean axioms.

1. **Self-induction cutoff window half-width vs total length (`derivation.tex`, Section 2, lines 82
   and 85 vs lines 96–104, Eq. (5) self-induction expansion and Eq. (6) VFE)**
   - **Printed statement**: The self-induction expansion (Eq. (5)) writes symmetric integration limits
     `\int_{s - L_{lia}}^{s + L_{lia}}` (total window length `2 L_{lia}`), whereas the closed-form
     radical `\sqrt{|\mathbf{X}_s|^2 + 4 \rho^2 / L_{lia}^2}` in lines 96–99 and the asymptotic
     logarithm `-1 + \ln(L_{lia} |\mathbf{X}_s| / \rho)` in the VFE (Eq. (6)) evaluate the integral
     on `[s - L_{lia} / 2, s + L_{lia} / 2]` (total window length `L_{lia}`).
   - **Formalization**: Both window conventions are proved explicitly in `Derivation.lean`:
     `integral_selfInduction_binormal_halfWidth` and `tendsto_selfInduction_log_asymptotic` on
     `[s - L / 2, s + L / 2]`, and `integral_selfInduction_binormal_fullWidth` and
     `tendsto_selfInduction_log_asymptotic_fullWidth` (yielding `\rho^2 / L_{lia}^2` and
     `-1 + \ln(2 L_{lia} |\mathbf{X}_s| / \rho)`) on `[s - L, s + L]`.

2. **Factor-of-`4` denominator omission in the Rosenhead external velocity (`derivation.tex`,
   Section 2, lines 121–125 vs lines 128–142, Eq. (8) external flow and Eq. (9) asymptotic
   external velocity)**
   - **Printed statement**: Factoring `4^{3/2} (x_1^2 + r_c^2)^{3/2} = 8 (x_1^2 + r_c^2)^{3/2}` out
     of `(4 r_c^2 + 4 x_1^2 + 4 x_1(y_1(s) - y_1(q)) + |\mathbf{Y}(s) - \mathbf{Y}(q)|^2)^{3/2}` in
     the external-flow equation (Eq. (8)) divides `(q - s)^2 |\mathbf{Y}_s(s)|^2` by
     `4(x_1^2 + r_c^2)`. Line 131 writes `(q - s)^2 |\mathbf{Y}_s(s)|^2 / (x_1^2 + r_c^2)` without
     the factor `4`, halving the `\alpha \to +\infty` integral in the asymptotic external velocity
     (Eq. (9)) from `1 / (4\pi)` to `1 / (8\pi)`.
   - **Counterexample and formalization**: On an exact straight antiparallel filament pair (`\mathbf{Y}`
     affine, zero Taylor truncation error), `errata_external_flow_straight_counterexample` and
     `tendsto_exactStraightRosenhead_atTop` in `Derivation.lean` prove that the symmetric cutoff
     limit of Eq. (8) equals `2 • asymptoticExternalVelocity`, strictly differing from Eq. (9).

3. **Factor-of-`4` local-induction prefactor under the `ε` definition (Eq. (7)) and
   `[t] = 8\pi\varepsilon / \Gamma` (`derivation.tex`, Section 2, lines 103, 110, 146–152, Eq. (6)
   VFE, Eq. (7) `ε`, and Eq. (10) main vortex-filament equation)**
   - **Printed statement**: Substituting `L_{lia} = \tilde{L}_{lia} / |\mathbf{X}_s|` and
     `\varepsilon = 2 / (-1 + \ln(\tilde{L}_{lia} / \rho))` (Eq. (7)) into the VFE (Eq. (6))
     produces `(\Gamma / (2\pi\varepsilon)) \, \mathrm{liaVelocity}` rather than
     `(\Gamma / (8\pi\varepsilon)) \, \mathrm{liaVelocity}`, so rescaling time by
     `[t] = 8\pi\varepsilon / \Gamma` gives `4 \, \mathrm{liaVelocity} + \mathrm{interactionVelocity}`
     instead of the main vortex-filament equation (Eq. (10)).
   - **Counterexample and formalization**: Witnessed on a smooth `2\pi`-periodic vortex curve in
     `errata_vfe_rescaled_prefactor_counterexample` (`vfeVelocity_eq_smul_liaInteractionParam`), and
     repaired in `repaired_rescaled_vortexPDE_iff` (`Derivation.lean`), where
     `\varepsilon_{\mathrm{eff}} = 1 / (-1 + \ln(\tilde{L}_{lia} / \rho))` and
     `[t] = 4\pi\varepsilon_{\mathrm{eff}} / \Gamma` paired with the exact factor-of-`2` external
     velocity yield `SatisfiesAntiparallelVortexPDE`.

4. **Arclength-time commutator factor in the generalized torsion evolution (`frenet.tex`,
   Appendix A / Section 3.1, line 93, `ω_t` evolution equation)**
   - **Printed statement**: `\omega_t = (u_s \kappa_2 + v_s \kappa_1 + \lambda_{3,s}) / L + \omega (-v \kappa_2 + u \kappa_1)`.
   - **Note**: Comparing `(N_{1,q})_t` and `(N_{1,t})_q` combines the frame compatibility
     contribution `\omega(u \kappa_1 - v \kappa_2)` with the non-commuting arclength-time commutator
     `[\partial_t, \partial_q] N_1 = -(L_t / L) N_{1,q} = -(v \kappa_2 - u \kappa_1)(-\kappa_1 T + \omega N_2)`,
     doubling the algebraic term to `2 \omega (u \kappa_1 - v \kappa_2)`.
   - **Counterexample and formalization**: Witnessed on a smooth `C^4` local spacetime solution of
     `SatisfiesAntiparallelVortexPDE` in `errata_omega_t_counterexample` (`InteractionFrame.lean`),
     with amended identity `deriv_omega_t_eq` (`FrenetCompatibility.lean`).

5. **Sign and `L`-factor substitutions in the direct interaction frame (`frenet.tex`, Appendix A /
   Section 3.2, lines 109, 113, 117, 118, and 126, interaction-frame `λ₃`, `(κ₁, ω)`, `x_{1,t}`,
   and `L_t` equations)**
   - **Printed statements**: Substituting the first coordinate of
     `\mathbf{N}_1 = (T_1 \mathbf{T} - \mathbf{e}_1) / \sqrt{1 - T_1^2}` as positive rather than
     `n_1 = -\sqrt{1 - T_1^2} = -\sqrt{L^2 - x_{1,s}^2} / L < 0` flips the sign in the second
     equality of the `λ₃` formula, both equalities of the `(κ₁, ω)` display, the reduced `x_{1,t}`
     equation, and line 126 (`\kappa_2`), and leaves an extra factor of `L` in the reduced `L_t`
     equation.
   - **Counterexample and formalization**: All six printed formulas are refuted simultaneously on a smooth
     local spacetime solution of `SatisfiesAntiparallelVortexPDE` in
     `errata_interactionFrame_counterexamples`, and their exact forms are proved in
     `lambda₃_interactionFrame_eq`, `spatialKappa₁_interactionFrame`,
     `spatialOmega_interactionFrame`, `deriv_x1_t_interactionFrame_eq`,
     `deriv_L_t_interactionFrame_eq`, and `kappa₂_interactionFrame_eq` (`InteractionFrame.lean`).

6. **Interaction and core-radius factors in the symmetric Klein–Majda display (`analysis.tex`,
   Section 4.1, lines 12–27, 3D Klein–Majda system vs reduced Klein–Majda system)**
   - **Printed statement**: The 3D Klein–Majda display omits the mutual-interaction factor `2` of
     the introductory Klein–Majda model and the core-radius factor `4` of the Rosenhead
     regularization, reducing under `\Psi_2 = -\overline{\Psi}_1` to `2 x_1 / (4 x_1^2 + r_c^2)`
     rather than `x_1 / (x_1^2 + r_c^2)` in the reduced Klein–Majda system.
   - **Counterexample and formalization**: Refuted in `errata_kleinMajda_reduction_counterexample` and
     repaired via `SatisfiesRosenheadKleinMajdaSystem` and
     `satisfiesRosenheadKleinMajdaSystem_iff_reduced` (`CrowInstability.lean`).

7. **Chain-rule factor `\omega` in the `(3, 2)` entry of the Crow operator (`analysis.tex`,
   Section 4.2, lines 78 and 87, Crow eigenvalue problem)**
   - **Printed statement**: Entry `(3, 2)` of the linearized matrix in the Crow eigenvalue problem
     is printed as `-\varepsilon b / (b^2 + r_c^2)` instead of
     `-\varepsilon b \omega / (b^2 + r_c^2)` from differentiating `\cos(\omega s)` in `s`.
   - **Counterexample and formalization**: Refuted for `\omega \neq 1` in
     `errata_crowMatrix_entry_counterexample` and repaired in `crowMatrix` and
     `crowPerturbedVortex_pde_isBigO_sq`, while `charpoly_crowMatrix_eq_printed` proves that the
     characteristic polynomial and Crow instability interval are unchanged (`CrowInstability.lean`).

8. **Tangent-speed factor `|G'|` in the isolated second-order self-similar ODE (`analysis.tex`,
   Section 4.4, lines 164–166, second-order self-similar ODE)**
   - **Printed statement**: Isolating `G''` from `G' \wedge G''` in lines 156–159 multiplies every
     right-hand term by `|G'|`, which is omitted on the two `\varepsilon`-terms in the
     second-order self-similar ODE.
   - **Counterexample and formalization**: Refuted on a `C^3` local profile solution with `|G'(1)| = 2` in
     `exists_smooth_selfSimilarProfile_ne_printedRHS`, and proved in exact form in
     `deriv_deriv_selfSimilarProfile_eq` (`TangentModulus.lean`).

9. **Discriminant sign outside `|x_0| \le r_c` in the semi-implicit Klein–Majda step bound
   (`numerics.tex`, Section 5.1, lines 51–54, `τ` step-size condition)**
   - **Printed statement**: Resolving `0 \le \lambda^2 \zeta^2 + \lambda \zeta \mu \le 4` via the
     real square root `\sqrt{1 - 16(r_c^2 - x_0^2) / (h^2 \varepsilon (r_c^2 + x_0^2)^2)}` requires a
     nonnegative radicand, which can become negative when `|x_0| > r_c` (`\mu < 0`).
   - **Counterexample and formalization**: Witnessed in `errata_kmStabilityRadicand_neg_counterexample`,
     while `kmStabilityRadicand_pos_of_abs_le` establishes positivity for `|x_0| \le r_c` and
     `kmStability_uniform_of_tau_le` proves unconditional upper-bound stability under the Nyquist
     step restriction (`NumericalStability.lean`).

10. **Truncated 6th column in the Runge–Kutta–Fehlberg `4(5)` Butcher tableau
    (`numerical_algorithm.tex`, Appendix B, Table `tab:butcher_table`)**
    - **Printed statement**: The 5-column `{c|c c c c c}` tabular omits stage 6 and truncates the
      sixth 5th-order weight `\hat{b}_6 = 6 / 25`, leaving weights whose sum is `19 / 25 \neq 1`.
    - **Counterexample and formalization**: Refuted in `errata_printedRkfWeights5_counterexample` (using
      `printedRkf45Tableau`) and repaired by the full 6-stage Fehlberg `4(5)` embedded tableau
      `rkf45Tableau` (`EmbeddedButcherTableau 6`) in `rkf45Tableau_orderFour`,
      `rkf45Tableau_embedded_orderFive`, `rkf45Tableau_linear_step_and_errorEstimate`, and
      `rkf45Tableau_nonauto_error_diff` (`NumericalStability.lean`).

11. **Chain-rule factor `T_1` in the coupled tangent evolution equation (`numerics.tex`,
    Section 5.3, lines 122–125, coupled `T_t` evolution equation)**
    - **Printed statement**: Differentiating `x_1 / (x_1^2 + r_c^2)` with respect to `s` in
      `\mathbf{T}_t = \mathbf{X}_{st}` introduces `x_{1,s} = T_1` on
      `((r_c^2 - x_1^2) / (x_1^2 + r_c^2)^2) (\mathbf{T} \wedge \mathbf{e}_1) / |\mathbf{T}|`,
      which is omitted in the coupled `T_t` equation.
    - **Counterexample and formalization**: Refuted on a smooth stationary-time solution configuration in
      `errata_numSystemT_counterexample` and proved in amended form in `deriv_t_tangent_coupled_eq`
      (`NumericalStability.lean`).

12. **Cosine vs sine vertical profile at the corner of the eye-shaped vortex
    (`eye_shaped_details.tex`, Appendix C, and `eye_shaped_vortex.tex`, Section 7, line 47,
    eye-shaped vortex parameterization)**
    - **Printed statement**: The eye-shaped vortex parameterization in `eye_shaped_details.tex` writes
      `x_3(s) = -b \sqrt{(1 + \cos\theta) / (1 - \cos\theta) - 1 / b^2} \cos s` on `(0, \pi]`
      (reflected across `x_1 = 0` on `(\pi, 2\pi]`) and claims that `\theta` is the corner angle
      at `s = 0` (with benchmark `b = 0.4`, `\theta = \pi / 6`).
    - **Note**: Because `d/ds (-c \cos s)|_{s=0} = c \sin 0 = 0`, the actual outgoing
      branch tangents of `eyeShapedVortex b \theta` at `s = 0` are `(b, 1, 0)` and `(-b, 1, 0)`,
      whose opening-angle cosine is `(1 - b^2) / (1 + b^2)` independent of `\theta`.
    - **Counterexample and formalization**: `eyeShapedVortex_corner_opening_cos` proves the `(1 - b^2)/(1 + b^2)`
      formula from the one-sided derivatives at `s = 0`,
      `errata_eyeShapedVortex_corner_angle_counterexample` proves `0 < eyeVortexRadicand (2/5) (\pi/6)`
      yet opening-angle cosine `21 / 29 \neq \cos(\pi / 6)` at the paper's benchmark, and
      `repairedEyeShapedVortex` (`x_3(s) = -c |\sin s|`) repairs the `2\pi`-periodic reflected curve
      so that `repairedEyeShapedVortex_corner_opening_cos` achieves exact corner-angle cosine
      `\cos\theta` (`EyeShapedVortex.lean`).

13. **Crow half-wavelength direction reversal in the `r_c = 0` inclination and separation bounds
    (`analysis.tex`, Section 4.5, lines 196–211, Crow half-wavelength inclination bound and line 210)**
    - **Printed statement**: Substituting `s = \lambda / 2` from the Crow instability condition
      (`\lambda > 2\pi b / \sqrt{\varepsilon}` at `r_c = 0`, i.e., `s > \pi b / \sqrt{\varepsilon}`)
      into the simplified `r_c = 0` inclination bound is stated to yield
      `\sup_{q \in (0, s)} |T_1| / \|\mathbf{T}\| \ge \sqrt{\varepsilon} / ((1 + \varepsilon) \pi)`
      (final inclination estimate) and
      `x_1(s) \le b ((1 + \varepsilon) \pi / \sqrt{\varepsilon})^{1 / (1 + \varepsilon)}` (line 210).
    - **Note**: Both inequalities follow from the simplified `r_c = 0` inclination bound only on
      the upper-bounded half-wavelength range `0 < s \le \pi b / \sqrt{\varepsilon}`; for strictly
      unstable Crow half-wavelengths `s > \pi b / \sqrt{\varepsilon}`,
      `1 / s < \sqrt{\varepsilon} / (\pi b)`, reversing the inequality needed to deduce the final
      inclination estimate and line 210.
    - **Counterexample and formalization**: `crow_halfWavelength_inclination_lower_bound` and
      `crow_halfWavelength_separation_upper_bound` establish both bounds on the sharp range
      `0 < s \le \pi b / \sqrt{\varepsilon}`, while
      `errata_crow_halfWavelength_bounds_counterexample` exhibits smooth curves at
      `\varepsilon = b = 1` with `s = 8 > \pi` and `s = 100 > \pi` satisfying all remaining
      hypotheses while violating the final inclination estimate (`1 / 8 < 1 / (2\pi)`) and line 210
      (`10 > \sqrt{2\pi}`) (`ReconnectionBounds.lean`).

## Source & Attribution

- **Title**: *Reconnection of infinitely thin antiparallel vortices and coherent structures*
- **Author(s)**: Sergei Iakunin, Luis Vega
- **Copyright**: Copyright © 2023 Sergei Iakunin, Luis Vega (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.08613 (`arXiv:2305.08613v2`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

| Module | Paper Section(s) | Summary |
|:--- |:--- |:--- |
| `Papers/arxiv_2305_08613/` | All | Public umbrella module re-exporting all leaf modules |
| `Papers/arxiv-2305.08613/Defs.lean` | Sec. 2, 4 | Canonical `EuclideanSpace ℝ (Fin 3)` calculus, `reflectX1`, `liaVelocity`, `interactionVelocity`, `SatisfiesAntiparallelVortexPDE`, `initialStretchedModulus` |
| `Papers/arxiv-2305.08613/Derivation.lean` | Sec. 2 | Biot–Savart and Rosenhead integrands, cutoff self-induction `ρ → 0⁺` logarithmic limit, linearized external-flow `α → +∞` limit, time rescaling |
| `Papers/arxiv-2305.08613/GeneralizedFrenet.lean` | Sec. 3.1 | Generalized Frenet frames, spatial Frenet ODEs, relations to `InnerProductGeometry.frenetCurvature` and `InnerProductGeometry.frenetTorsion`, stationary `ω` formula |
| `Papers/arxiv-2305.08613/FrenetCompatibility.lean` | Sec. 3.1 | Temporal Frenet ODEs and compatibility evolution equations for `L`, `λ₁`, `λ₂`, `κ₁`, `κ₂`, `x₁`, `n₁`, `n₂`, and `ω` |
| `Papers/arxiv-2305.08613/InteractionFrame.lean` | Sec. 3.2 | Direct interaction frame `N₁`, `N₂`, closure of `λ₃`, `κ₁`, `ω`, and three-unknown evolution system for `(x₁, L, κ₂)` |
| `Papers/arxiv-2305.08613/CrowInstability.lean` | Sec. 4.1–4.2 | Regularized Klein–Majda long-wave `O(a ξ)` reduction and Crow linear stability `O(δ²)` spectral/wavelength analysis |
| `Papers/arxiv-2305.08613/TangentModulus.lean` | Sec. 4.3–4.4 | Exact tangent-modulus conservation law `‖X_s(s, t)‖ = L₀(s) (x₁² + r_c²)^{-ε / 2}`, vortex stretching, and self-similar profile ODE |
| `Papers/arxiv-2305.08613/ReconnectionBounds.lean` | Sec. 4.5 | Gauss hypergeometric `₂F₁` lower bounds on `cos β` and sharp `0 < s ≤ π b / √ε` Crow half-wavelength separation bounds |
| `Papers/arxiv-2305.08613/NumericalStability.lean` | Sec. 5 | Semi-implicit Klein–Majda Von Neumann stability, 6-stage Fehlberg `4(5)` on `EmbeddedButcherTableau 6` (8/17 Butcher rooted trees, `errorEstimate`), and coupled `(X, T)` PDE |
| `Papers/arxiv-2305.08613/EyeShapedVortex.lean` | Sec. 6–7 | Periodic perturbed initial vortex data, 3D eye-shaped vortex ansatz (and `-c |sin s|` corner-angle repair), Riemann non-differentiable series, and fluid impulse invariance |

## Main Formalized Results

1. **Biot–Savart Regularization and Model Derivation (`Derivation.lean`)**: Exact evaluation of the
   cutoff local self-induction integral (`cutoffSelfInductionIntegral_eq_coreRotation_add_binormal`),
   its `ρ → 0⁺` logarithmic binormal-flow limit (`tendsto_selfInduction_log_asymptotic`), the
   closed-form linearized Rosenhead external integral and `α → +∞` limit
   (`linearizedExternalVelocity_eq`, `tendsto_linearizedExternalVelocity_atTop`), and time rescaling
   to `SatisfiesAntiparallelVortexPDE` (`satisfiesAntiparallelVortexPDE_rescaledVortexCurve_iff`,
   `repaired_rescaled_vortexPDE_iff`).
2. **Generalized Frenet Compatibility and Direct Interaction Frame (`GeneralizedFrenet.lean`,
   `FrenetCompatibility.lean`, `InteractionFrame.lean`)**: Equivalence of generalized curvatures and
   torsion with `InnerProductGeometry.frenetCurvature` and `InnerProductGeometry.frenetTorsion`
   (`frenetCurvature_eq_sqrt_sq_add_sq`, `frenetTorsion_eq_omega_add`), the full compatibility
   system (`deriv_L_t_eq`, `deriv_kappa₁_t_eq`, `deriv_kappa₂_t_eq`, `deriv_omega_t_eq`), and exact
   closure in the direct interaction frame (`lambda₃_interactionFrame_eq`,
   `deriv_x1_t_interactionFrame_eq`, `deriv_L_t_interactionFrame_eq`,
   `deriv_kappa₂_t_interactionFrame_eq`).
3. **Long-Wave Klein–Majda Limit and Crow Linear Instability (`CrowInstability.lean`)**: Quantitative
   and asymptotic `O(a ξ)` long-wave reduction to the symmetric regularized Klein–Majda PDE
   (`longWave_cancelled_isBigO`, `longWaveVectorPDE_iff_reducedKleinMajda`), `O(δ²)` linearization
   around the translating antiparallel line pair (`crowPerturbedVortex_pde_isBigO_sq`), and the
   exact spectral instability threshold `0 < |ω| < crowCriticalFrequency ε b r_c`
   (`charpoly_crowMatrix`, `crowInstability_iff`, `crowInstability_wavelength_iff`).
4. **Tangent-Modulus Conservation Law, Self-Similar Profile, and Hypergeometric Reconnection Bounds
   (`TangentModulus.lean`, `ReconnectionBounds.lean`)**: Pointwise integration of the tangent
   modulus `‖X_s(s, t)‖ = L₀(s) (x₁(s, t)² + r_c²)^{-ε / 2}`
   (`norm_tangent_eq_initialStretchedModulus`), equivalence of the `r_c = 0` self-similar ansatz
   with the profile ODE and isolated second-order ODE (`satisfiesAntiparallelVortexPDE_selfSimilarAnsatz_iff`,
   `deriv_deriv_selfSimilarProfile_eq`), Gauss hypergeometric `₂F₁` lower bounds on `cos β`
   (`general_inclination_lower_bound`), sharp `0 < s ≤ π b / √ε` Crow half-wavelength inclination
   and separation bounds (`crow_halfWavelength_inclination_lower_bound`,
   `crow_halfWavelength_separation_upper_bound`), and counterexamples for `s > π b / √ε`
   (`errata_crow_halfWavelength_bounds_counterexample`).
5. **Numerical Scheme Analysis and Coherent-Structure Models (`NumericalStability.lean`,
   `EyeShapedVortex.lean`)**: Exact Fourier-mode stability equivalence
   `0 ≤ λ² ζ² + λ ζ μ ≤ 4` and Nyquist step bound for the semi-implicit Klein–Majda scheme
   (`kmErrorMatrix_eigenvalues_le_one_iff`, `kmStability_uniform_of_tau_le`), full 8/17 Butcher
   rooted-tree order-4/5 verification and `τ⁵` state-dependent `EmbeddedButcherTableau.errorEstimate`
   on `rkf45Tableau` (`rkf45Tableau_orderFour`, `rkf45Tableau_embedded_orderFive`,
   `rkf45Tableau_linear_step_and_errorEstimate`, `rkf45Tableau_nonauto_error_diff`), coupled
   `(X, T)` evolution (`deriv_t_tangent_coupled_eq`), the periodic eye-shaped vortex ansatz with
   its `-c cos s` corner-angle counterexample and `-c |sin s|` repair (`eyeShapedVortex_not_coplanar`,
   `errata_eyeShapedVortex_corner_angle_counterexample`, `repairedEyeShapedVortex_corner_opening_cos`),
   Riemann's non-differentiable series (`continuous_riemannNDF`), and fluid-impulse invariance and
   planarity (`fluidImpulse_origin_indep_of_periodic`, `fluidImpulse_eyeShapedVortex_apply_zero`,
   `fluidImpulse_repairedEyeShapedVortex_apply_zero`).

## Scope

- **Empirical boundary**: Numerical simulation plots, empirical power-law fits (such as fitted
  reconnection scaling exponents and corner-angle time series), and linked video visualizations in
  Section 6 are empirical observations outside mathematical theorem scope. All analytical formulas
  in Sections 6–7 (the smooth periodic perturbed initial filament, its stretched arclength modulus,
  the 3D eye-shaped vortex parameterization, corner one-sided derivatives, Riemann's trigonometric
  series, and periodic fluid-impulse identities) are formalized in `EyeShapedVortex.lean`.
- **Formalization notes**: Mathematical sign, prefactor, chain-rule, domain-reversal, corner-angle, and
  table-truncation discrepancies in `arXiv:2305.08613v2` are documented in `## Formalization Notes` alongside
  compiling counterexample and repair theorems.
