# Partial Stabilization of an Orbiting Satellite Model with a Flexible Attachment (`arXiv:2311.09691v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors:** Julia Kalosha, Yevgeniia Yevgenieva, Alexander Zuyev
- **Title:** *Partial Stabilization of an Orbiting Satellite Model with a Flexible Attachment*
- **arXiv:** [`arXiv:2311.09691v2`](https://arxiv.org/abs/2311.09691) (source file `satellite.tex`)
- **Journal / DOI:** *Journal of Mathematical Sciences*, Vol. 291, No. 6, pp. 991–999 (2025), [`10.1007/s10958-025-07875-1`](https://doi.org/10.1007/s10958-025-07875-1)
- **Namespace:** `Papers.arxiv_2311_09691`

## Overview & Scope

This formalization covers all mathematical definitions, derivations, feedback-control identities, operator-theoretic state-space constructions, and the main partial-stability theorem (`Theorem 1`) of `arXiv:2311.09691v2` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Rigid-carrier attitude kinematics and dynamics (Section 2):** Unit quaternion parameterization $(q, q_4) \in S^3 \subset \mathbb{R}^4$, orbital-to-body coordinate transformation vectors $(\mathbf{i}, \mathbf{j}, \mathbf{k})$, relative angular velocity $\bm{\omega}_{\mathrm{rel}} = \bm{\omega} + \omega_0 \mathbf{i}$, equivalence between the 4-component and reduced 3-component quaternion kinematics on $S^3$, gravity-gradient torque $\bm{\tau}_g$, magnetic control torque $\bm{u} = \bm{\mu} \times \bm{B}$ (including orthogonality $\langle \bm{u}, \bm{B}\rangle = 0$ and equatorial controllability singularity), Euler's rigid-body equations, and the circular-orbit equilibrium $\hat{\bm{\omega}} = (-\omega_0, 0, 0)^T$, $\hat{q} = (0, 0, 0)^T$, $\hat{q}_4 = 1$.
2. **Euler--Bernoulli cantilever boom PDEs and truncation (Section 2):** Kinetic energy $K$, bending potential energy $U$, Lagrangian $L = K - U$, fourth-order variational integration by parts on the cantilever domain $H^4_{\mathrm{cant}}(0, \ell)$, Euler/Coriolis/centrifugal inertial forces in the rotating body frame, and the second-order truncated partial differential equations for transverse beam deflections $(w_1, w_2)$.
3. **Lyapunov functional and stabilizing state-feedback control (Section 3):** Energy-like Lyapunov functional $\mathcal{V}$, feedback functionals $(\gamma_1, \gamma_2, \gamma_3)$, closed-loop torque law $(u_1, u_2, u_3)$, cancellation of gravity-gradient and cross-inertia terms, and the dissipation identity $\dot{\mathcal{V}} = -\nu_1 \gamma_1^2 - \nu_2 \gamma_2^2 - \nu_3 \gamma_3^2 \le 0$.
4. **Infinite-dimensional Hilbert space and closed-loop operator (Section 4):** Complete weighted state Hilbert space $X = H^2_{\mathrm{cl}}(0, \ell) \times L^2(0, \ell) \times H^2_{\mathrm{cl}}(0, \ell) \times L^2(0, \ell) \times \mathbb{R}^3 \times \mathbb{R}^3 \times \mathbb{R}$, dense cantilever-clamped operator domain $D(F) \subset X$, nonlinear closed-loop operator $F : D(F) \to X$, and verification that $F(\hat{\bm{\xi}}) = 0$.
5. **Partial stability theorem (`Theorem 1`, Section 5):** Partial-state output functional $y(\bm{\xi}) = \|w_1\|_{H^2(0, \ell)} + \|w_2\|_{H^2(0, \ell)} + \|v_1\|_{L^2(0, \ell)} + \|v_2\|_{L^2(0, \ell)}$, explicit positive constants $\alpha_1, \alpha_2 > 0$ via Wirtinger's inequality on $H^2_{\mathrm{cl}}(0, \ell)$ satisfying $\alpha_1 y^2(\bm{\xi}) \le \mathcal{V}(\bm{\xi}) \le \alpha_2 \|\bm{\xi} - \hat{\bm{\xi}}\|_X^2$, Fréchet differentiability of $\mathcal{V}$ on $X$ with $\mathcal{V}'(\bm{\xi})(F\bm{\xi}) \le 0$ on $D(F)$, and `Theorem 1` proving stability of $\hat{\bm{\xi}}$ with respect to $y(\bm{\xi})$:
   - Unconditionally along all classical trajectories (`theorem_1_classical`, `theorem_1_closedLoopClassical`) and generalized forward trajectories (`theorem_1_generalized`) of $\dot{\bm{\xi}} = F\bm{\xi}$.
   - Conditionally under **Assumption A1** (`IsClosedLoopWellPosed`, global well-posedness of the abstract Cauchy problem on $[0, +\infty)$, which the authors state as an assumption in Section 5 and defer to future semigroup analysis in Section 6) for the generated evolution semiflow (`theorem_1_semiflow`, `theorem_1_of_wellPosed`).

## Module Structure

| Module | Paper Section | Key Declarations |
| :--- | :--- | :--- |
| [`Parameters.lean`](Papers/arxiv_2311_09691/Parameters.lean) | Sections 2–4 | `SatelliteParams`, `SatelliteParams.IsPhysical`, `SatelliteParams.inertiaVec`, `FeedbackGains`, `FeedbackGains.IsPositive`, `sampleSatelliteParams`, `sampleFeedbackGains` |
| [`AttitudeKinematics.lean`](Papers/arxiv_2311_09691/AttitudeKinematics.lean) | Section 2 | `IsUnitAttitude`, `ocsVecI`, `ocsVecJ`, `ocsVecK`, `relAngVel`, `IsQuatKinematicsTrajectory`, `IsReducedQuatTrajectory`, `isUnitAttitude_invariant_of_reducedQuat`, `isQuatKinematicsTrajectory_iff_isReducedQuatTrajectory` |
| [`RigidCarrierDynamics.lean`](Papers/arxiv_2311_09691/RigidCarrierDynamics.lean) | Section 2 | `gravityGradientTorque`, `magneticControlTorque`, `inner_magneticControlTorque_field`, `magneticControlTorque_equatorial`, `IsEulerRigidTrajectory`, `eulerSysRHS`, `stationary_equilibrium_trajectory` |
| [`BeamEquations.lean`](Papers/arxiv_2311_09691/BeamEquations.lean) | Sections 2–3 | `beamKineticEnergy`, `beamPotentialEnergy`, `beamPotentialVariation_eq_fourthDeriv`, `totalInertialForcePerMass`, `truncatedBeamAccRHS₁`, `truncatedBeamAccRHS₂`, `beamLyapunov`, `gamma1`, `gamma2`, `gamma3`, `feedbackControl`, `closedLoop_beamLyapunovDeriv_eq`, `closedLoop_beamLyapunovDeriv_nonpos` |
| [`StateSpaceOperator.lean`](Papers/arxiv_2311_09691/StateSpaceOperator.lean) | Sections 4–5 | `SatelliteState`, `SatelliteState.inner_eq`, `SatelliteState.norm_sq_eq`, `DomainFElement`, `InDomainF`, `dense_inDomainF`, `closedLoopOp`, `equilibriumDomainF`, `equilibriumState`, `closedLoopOp_equilibrium`, `IsClosedLoopClassicalTrajectory`, `IsClosedLoopWellPosed` |
| [`PartialStabilityTheorem.lean`](Papers/arxiv_2311_09691/PartialStabilityTheorem.lean) | Section 5 | `partialOutputFunctional`, `stateLyapunov`, `lyapunovLowerConst_mul_partialOutputFunctional_sq_le`, `stateLyapunov_le_lyapunovUpperConst_mul_norm_sq`, `hasFDerivAt_stateLyapunov`, `stateLyapunovFDeriv_closedLoopOp_nonpos`, `theorem_1_classical`, `theorem_1_closedLoopClassical`, `theorem_1_generalized`, `theorem_1_semiflow`, `theorem_1_of_wellPosed`, `joint_nonvacuity_witness` |
| [`Papers/arxiv_2311_09691/`](Papers/arxiv_2311_09691/) | All | Top-level module aggregator re-exporting all six submodules |

## Source & Attribution

- **Title:** Partial Stabilization of an Orbiting Satellite Model with a Flexible Attachment
- **Authors:** Julia Kalosha, Yevgeniia Yevgenieva, Alexander Zuyev
- **Original copyright:** Copyright © 2024 Julia Kalosha, Yevgeniia Yevgenieva, Alexander Zuyev
- **arXiv URL & version:** <https://arxiv.org/abs/2311.09691> (`arXiv:2311.09691v2`)
- **Published DOI:** <https://doi.org/10.1007/s10958-025-07875-1>
- **License:** Creative Commons Attribution 4.0 International (CC BY 4.0), <https://creativecommons.org/licenses/by/4.0/> (legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>), provided without warranties as set forth in Section 5 of the CC BY 4.0 legal code.
- **Adaptation notice:** This Lean 4 formalization is an adapted work translating the mathematical definitions, proofs, and theorem statements of `arXiv:2311.09691v2` into machine-checked Lean 4 code. No endorsement by the original authors or publisher is implied.

## Formalization Notes

All errata below refer to the compiled LaTeX source `satellite.tex` (`arXiv:2311.09691v2`, *Partial Stabilization of an Orbiting Satellite Model with a Flexible Attachment* by Julia Kalosha, Yevgeniia Yevgenieva, and Alexander Zuyev).

1. **Sign slip in the cubic cross-coupling term of the second transverse inertial force (`satellite.tex`, Section 2, lines 180–182, `\eqref{eq:ext_forces2}`):**
   - **Compiled source statement:** In `\eqref{eq:ext_forces2}` (lines 180–182, with macros `\ra = \rho A`, `\dxx = d\zeta`, and `\xx = (\zeta + \ell_0)`), the second line of $\tfrac{1}{\rho A\, d\zeta}\langle \bm{F}, \delta \bm{w}\rangle$ is printed as
     $$\left((\omega_1^2 + \omega_3^2) w_2 - (\dot{\omega}_3 - \omega_1 \omega_2) w_1 - 2\omega_3 \dot{w}_1 + (\dot{\omega}_1 - \omega_2 \omega_3)(\zeta + \ell_0)\right)\delta w_2,$$
     with $-(\dot{\omega}_3 - \omega_1 \omega_2) w_1$ in place of $-(\dot{\omega}_3 + \omega_1 \omega_2) w_1$.
   - **Counterexample & repaired statement:** Expanding $-\bm{\omega} \times (\bm{\omega} \times \mathbf{w}) - \dot{\bm{\omega}} \times \mathbf{w} - 2\bm{\omega} \times \dot{\mathbf{w}}$ at $\mathbf{w} = (w_1, w_2, \zeta + \ell_0)^T$ and $\dot{\mathbf{w}} = (v_1, v_2, 0)^T$ (where $\dot{w}_1 = v_1$) gives the $\delta w_2$-coefficient $(\omega_1^2 + \omega_3^2) w_2 - (\dot{\omega}_3 + \omega_1 \omega_2) w_1 - 2\omega_3 \dot{w}_1 + (\dot{\omega}_1 - \omega_2 \omega_3)(\zeta + \ell_0)$, which the paper itself writes accurately seven lines later in `\eqref{eq:BeamEq}` (line 189) and truncates in `\eqref{eq:BeamEq_q}` (line 199) to $-\dot{\omega}_3 w_1 + (\dot{\omega}_1 - \omega_2 \omega_3)(\zeta + \ell_0) - 2\omega_3 \dot{w}_1$. Counterexample formalized in `Papers.arxiv_2311_09691.erratum_ext_forces2_counterexample` (`Papers/arxiv_2311_09691/PartialStabilityTheorem.lean`); repaired identity proved in `Papers.arxiv_2311_09691.totalInertialForcePerMass_apply_one` (`Papers/arxiv_2311_09691/BeamEquations.lean`).

2. **Duplicate velocity subscript in the displayed Lyapunov functional during the proof of Theorem 1 (`satellite.tex`, Section 5, line 350):**
   - **Compiled source statement:** In the proof of Theorem 1 (line 350), the Lyapunov candidate $\mathcal{V}(\bm{\xi})$ is displayed with integrand $v_1^2(\zeta) + v_1^2(\zeta) + \frac{EI}{\rho A}\bigl((w_1''(\zeta))^2 + (w_2''(\zeta))^2\bigr)$, followed on lines 355–357 by the claim $\alpha_1 y^2(\bm{\xi}) \le \mathcal{V}(\bm{\xi}) \le \alpha_2 \|\bm{\xi} - \hat{\bm{\xi}}\|_X^2$ with some positive constants $\alpha_1, \alpha_2 > 0$.
   - **Counterexample & repaired statement:** For every $\alpha_1 > 0$, choosing $w_1 = w_2 = 0$, $v_1 = 0$, and $v_2 \neq 0$ makes the misprinted functional vanish while $\alpha_1 y^2(\bm{\xi}) > 0$. In `\eqref{eq:E}` (line 232), $\mathcal{V}$ is defined with both transverse velocity components $v_1^2(\zeta) + v_2^2(\zeta)$, which is necessary and sufficient for the lower quadratic coercivity bound $\alpha_1 y^2(\bm{\xi}) \le \mathcal{V}(\bm{\xi})$. Counterexample formalized for all $\alpha_1 > 0$ in `Papers.arxiv_2311_09691.erratum_lyapunov_display_counterexample` (`Papers/arxiv_2311_09691/PartialStabilityTheorem.lean`); repaired functional and coercivity bound proved in `Papers.arxiv_2311_09691.stateLyapunov` and `Papers.arxiv_2311_09691.lyapunovLowerConst_mul_partialOutputFunctional_sq_le` (`Papers/arxiv_2311_09691/PartialStabilityTheorem.lean`).
