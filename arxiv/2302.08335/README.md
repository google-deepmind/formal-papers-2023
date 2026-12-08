# The Rocking Can: A Reduced Equation of Motion and a Matched Asymptotic Solution

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of B. W. Collins, C. L. Hall, and S. J. Hogan, *The rocking can: a reduced equation of motion and a matched asymptotic solution*, `arXiv:2302.08335v1` (`main.tex` and `appendix.tex`).

## Source & Attribution

- **Title**: *The rocking can: a reduced equation of motion and a matched asymptotic solution*
- **Author(s)**: B. W. Collins, C. L. Hall, S. J. Hogan
- **Copyright**: Copyright © 2023 B. W. Collins, C. L. Hall, S. J. Hogan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.08335 (`arXiv:2302.08335v1`); DOI: https://doi.org/10.1137/23m1551031; SIAM Journal on Applied Dynamical Systems
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every mathematical definition, differential equation, conservation law, asymptotic expansion, matching theorem, angle-of-turn formula, contact-locus equation, friction ratio limit, and uniform solid cylinder optimization result across Sections 2–6 and Appendices A–G of `arXiv:2302.08335v1` is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2302_08335`. Empirical MATLAB numerical ODE simulations and simulation plots are outside deductive scope, while all underlying equations, parameters (`benchmarkCan`, `nondimBenchmarkCan`, `benchmarkInitialCondition`), and analytical formulas are verified formally. Purely editorial typesetting slips (such as the dummy summation index `n = 0` for `i` at `main.tex:792,811` and omitting the elementary polynomial entry `J_0(T) = T^2/2` in `appendix.tex:211–216`) are normalized directly in the formalization. An unconditional non-degenerate joint witness (`Papers.arxiv_2302_08335.rockingCan_joint_nonvacuity`) proves simultaneous satisfiability of the physical cylinder and initial-condition hypotheses.

## Module Structure

- `Papers/arxiv_2302_08335/` — Top-level re-export module.
- `Papers/arxiv_2302_08335/Kinematics.lean` — Section 2: `RockingCan`, Euler frames `rotGI`/`rotIB`/`rotGB`, no-slip kinematics, Newton–Euler balance, non-dimensional ODEs, and the planar non-spinning pendulum subsystem.
- `Papers/arxiv_2302_08335/Frictionless.lean` — Appendices B & C: frictionless Lagrangian, Euler–Lagrange equations, cyclic angular momenta `angMomB`/`angMomG`, slipping ODE expansion, and intermediate-frame tangential friction.
- `Papers/arxiv_2302_08335/Equilibria.lean` — Section 3: static equilibrium, balanced steady states, straight-line Jacobian characteristic polynomial and critical spin, general steady rolling, circular orbits, and stationary rest orbits.
- `Papers/arxiv_2302_08335/FrobeniusSeries.lean` — Sections 4.1–4.2 & Appendix A: closed `(\Psi, \Theta)` subsystem, Frobenius ODE, indicial polynomial `r(r+2)=0`, and truncated Frobenius series solutions.
- `Papers/arxiv_2302_08335/Frobenius.lean` — Sections 4.1–4.2 & Appendix C: exact Gauss hypergeometric (`₂F₁`) basis solutions, Wronskian inversion for `(B_0, B_{-2})`, small-angle asymptotics, and angular-momentum correspondence.
- `Papers/arxiv_2302_08335/ReducedHamiltonian.lean` — Section 4.3 & Appendices D–E: reduced nutation ODE, `(\epsilon, \zeta)` scaling, Appendix D coefficients, planar Hamiltonian conservation, symmetry, and `\epsilon = 0` oscillation period.
- `Papers/arxiv_2302_08335/OuterIntegrals.lean` — Section 5.1 & Appendices F–G: `O(\epsilon)` outer ODE rescaling, real dilogarithm formulas, and exact iterated double integrals `J_0`–`J_3`, `J_{l0}`–`J_{l2}`, `J_{ll}`.
- `Papers/arxiv_2302_08335/OuterSolution.lean` — Section 5.1 & Appendix G: composite two-term outer approximation, uniform `O(\epsilon)` consistency, `O(\epsilon^2)` ODE residual, and `\tau \to 1^-` boundary breakdown.
- `Papers/arxiv_2302_08335/MatchedAsymptotics.lean` — Sections 5.2–5.4: inner Ermakov–Pinney ODE and solution, Van Dyke matching, uniformly valid composite solution, bounce minimum, and inner `(\psi, \theta, \varphi)` reconstruction.
- `Papers/arxiv_2302_08335/PhysicalPhenomena.lean` — Section 6: angle of turn `\Delta\psi` and sign boundary, 3D/planar contact locus trajectories, inner Coulomb friction ratio limit `h/a_p`, uniform solid cylinder bound, and joint non-vacuity.

## Formalization Notes

All items below concern minor typographical or sign discrepancies in the compiled text of `arXiv:2302.08335v1` (`{main,appendix}.tex`). In every case the formalization provides both a standard-Lean-axioms counterexample theorem witnessing the printed expression and a proof of the repaired mathematical result:

1. **Section 2 (`main.tex:228,248,264,327,369,371`)**:
   - Line 228 prints `\mathrm{R}_{\mathcal{G}\mathcal{B}} = \mathrm{R}_{\mathcal{G}\mathcal{I}}\mathrm{R}_{\mathcal{I}\mathcal{B}}`, whereas vector transformation from `\mathcal{G}` to `\mathcal{B}` requires `\mathrm{R}_{\mathcal{I}\mathcal{B}}\mathrm{R}_{\mathcal{G}\mathcal{I}}` (`Papers.arxiv_2302_08335.rotGI_mul_rotIB_ne_rotGB_benchmark`).
   - Lines 248 and 264 print `+ M \sin\psi` instead of `- M \sin\psi` in `\ddot{x}_G^{\mathcal{G}}` and `F_x` (`Papers.arxiv_2302_08335.printed_comAccelX_ne_deriv_comVelX_benchmark`).
   - Line 327 prints non-dimensional values `(a, c, a_p, c_p, h, k) = (0.727, 0.615, 2.897, 1.6156, 1.473, 0.245)` alongside SI parameters yielding `a ≈ 1.184`, `c ≈ 1.001` (`Papers.arxiv_2302_08335.RockingCan.printed_material_parameters_ne_si_benchmark`, `benchmarkCan` vs `nondimBenchmarkCan`).
   - Line 369 prints `\phi(t) = \arctan(1/h) \pm \int^{\tau}(-2\cos s + C_1)^{-1/2}\,\mathrm{d}s + C_2`, inverting the dependent and independent variables of the elliptic quadrature (`Papers.arxiv_2302_08335.printed_pendulum_quadrature_ne_ode`); the separated-variables relation is `\tau(x) = \pm \int_{x_0}^{x}(-2\cos s + C_1)^{-1/2}\,\mathrm{d}s + C_2` with `x = \phi - \phi^*` (`Papers.arxiv_2302_08335.pendulum_inverse_quadrature_hasDerivAt`, `pendulum_quadrature_inverse_ode`).
   - Line 371 prints `\tau = \sqrt{(h^2 + 1)/(a_p + 1)}\,t` instead of `\sqrt{\sqrt{h^2 + 1}/(a_p + 1)}\,t` (`Papers.arxiv_2302_08335.printed_pendulumFreq_ne_benchmark`).
2. **Appendices B & C (`appendix.tex:37,57,82`)**:
   - Line 37 prints `\dpsi` instead of `\dpsi^2` in the frictionless `\phi`-equation (`Papers.arxiv_2302_08335.printed_frictionless_el_phi_ne_zero_benchmark`).
   - Line 57 prints `c(\Theta + \Phi)` instead of `c(\Theta + \Psi)` in  (`Papers.arxiv_2302_08335.printed_angMomB_approx_not_isBigO_benchmark`).
   - Line 82 omits the overall minus sign in `F_y^{\mathcal{I}}` (`Papers.arxiv_2302_08335.printed_tangentialFriction_sign_ne_benchmark`).
3. **Section 3 (`main.tex:412,416,422,426,465,473,475`)**:
   - Lines 412 and 426 print `(a - c)\cos\phi^*\Psi_e - c\Theta_e = 0`, whereas `eq01:Phi` at `\phi = \phi^*` gives `(a - c)\cos\phi^*\Psi_e - (c_p + h^2)\Theta_e = 0` (`Papers.arxiv_2302_08335.printed_S_bal_relation_ne_benchmark`).
   - Lines 416 and 422 print `hk(h + c_p)` instead of `k(c_p + h^2)` in the straight-line rolling eigenvalues and `\Theta_{\mathrm{crit}}^2` (`Papers.arxiv_2302_08335.printed_eigenvalue_ne_benchmark`).
   - Line 465 asserts that setting `\Theta_e = 0, \Psi_e \ne 0` on `S_{\mathrm{bal}}` yields `r_{\mathrm{circ}} = 0`, whereas `nondimPhiRHS_balancingAngle_eq_zero_iff` forces `(a - c)\cos\phi^*\Psi_e = 0` when `\Theta_e = 0`, so no such orbit exists whenever `a \ne c` (`Papers.arxiv_2302_08335.RockingCan.not_isBalancedSteadyState_zero_spin_of_a_ne_c`, `Papers.arxiv_2302_08335.not_isBalancedSteadyState_zero_spin_benchmark`).
   - Line 473 prints `+ ch\sin^2\phi_0` instead of `- ch\sin^2\phi_0` in the denominator of `\Psi_e^2` for `S_{\mathrm{rest}}` (`Papers.arxiv_2302_08335.printed_S_rest_denom_ne_benchmark`), and line 475 states that `S_{\mathrm{rest}}` only exists for `\phi_0 < \phi^*`, whereas orbits also exist for `\phi_0 > \phi^*` when numerator and denominator are both negative (`Papers.arxiv_2302_08335.printed_S_rest_existence_gt_balancingAngle_benchmark` at `\phi_0 = \pi/4`).
4. **Sections 4.1–4.2 & Appendix A (`main.tex:504,613,622`, `appendix.tex:5–6`)**:
   - `main.tex:504` prints `\rho = (9 + 4\gamma + 4i\beta)/16` instead of `(9 - 4\gamma - 4i\beta)/16` (`Papers.arxiv_2302_08335.RockingCan.printed_hyperGeomSol₁_ne_zero_benchmark`).
   - `main.tex:613` prints `4c_p + 3` instead of `3(c_p + 1)` (`appendix.tex:8`) in `\Theta_{00}` (`Papers.arxiv_2302_08335.printed_theta00_ne_benchmark`), while `appendix.tex:5–6` omits the leading minus signs on `\Psi_{l0}, \Psi_{l1}` (`Papers.arxiv_2302_08335.printed_psiL0_ne_benchmark`).
   - `main.tex:622` states `\Theta + \Psi = O(1)`, whereas `\Theta_{l0} + \Psi_{l0} = 0` holds only when `B_{-2}(h^2 k - 1) = 0`; in general `\Theta + \Psi = O(|\log\phi|)` (`Papers.arxiv_2302_08335.RockingCan.thetaSeriesTrunc_add_psiSeriesTrunc_isBigO_log`, `Papers.arxiv_2302_08335.thetaSeriesTrunc_add_psiSeriesTrunc_not_isBigO_one_benchmark`).
5. **Section 4.3 & Appendices D–E (`main.tex:681`, `appendix.tex:94–116,123–124,157`)**:
   - `main.tex:681` prints remainder `O(\phi \log\phi)` instead of `O(\phi (\log\phi)^2)` (`Papers.arxiv_2302_08335.nondimPhiRHS_seriesTrunc_not_isBigO_log_benchmark`, `Papers.arxiv_2302_08335.RockingCan.nondimPhiRHS_seriesTrunc_isBigO`).
   - `appendix.tex:94–116` computes `a_1, a_{l0}, a_0` from the `O(\phi^2)` Frobenius expansion (`fullFrobA1`, `fullFrobAl0`, `fullFrobA0`) rather than the truncated series (`reducedA1`, `reducedAl0`, `reducedA0`), omits `\Theta_2 \phi^2` in `a_0`, and prints `B` for `B_{-2}` at line 101 (`Papers.arxiv_2302_08335.printedAppDA1_ne_reducedA1_benchmark`, `printedAppDAl0_ne_reducedAl0_benchmark`, `printedAppDA0_ne_reducedA0_benchmark`, `printedAppDA0_ne_fullFrobA0_benchmark`).
   - `appendix.tex:123–124` omits `a_1\log\phi`, repeats `a_{ll}` for `a_{l1}`, flips the sign of `a_{l2}/\phi`, and omits `\phi` on `(-2a_{ll} + a_{l0})\log\phi` (`Papers.arxiv_2302_08335.printedHamiltonian_neg_deriv_ne`); `appendix.tex:157` retains `\sqrt{h - \phi}` from an uncompiled `\iffalse` energy parameterization (`h = E = \phi_1` vs dimensionless `h = H/R`, `Papers.arxiv_2302_08335.printed_epsilon_zero_period_ne_benchmark`), whereas `\sqrt{\phi_1 - \phi}` yields `2\sqrt{2\phi_1}` (`Papers.arxiv_2302_08335.epsilon_zero_period_integral`).
6. **Section 5 & Appendix G (`main.tex:822,894,962,966`, `appendix.tex:213,220–237`)**:
   - `appendix.tex:213` prints `T^2/(8T^2 - 8)` with opposite sign (`Papers.arxiv_2302_08335.printedJ3_deriv_ne_integrand`); `appendix.tex:220–237` omits integration constants ensuring `J(0) = 0` (`Papers.arxiv_2302_08335.printedJl2_zero_ne`, `printedJl1_zero_ne`, `printedJll_zero_ne`); and `main.tex:822` states `J_1(t/\sqrt{I})` diverges as `t \to \sqrt{I}`, whereas `J_1(\tau) \to \log 2` while `J_1'(\tau) \to +\infty` (`Papers.arxiv_2302_08335.not_tendsto_J1_nhdsLT_one_atTop`, `tendsto_J1_nhdsLT_one`, `tendsto_deriv_J1_nhdsLT_one`).
   - `main.tex:894` prints `-\epsilon a_p / (2 I^{5/2}(t - \sqrt{I}))` instead of `-\epsilon a_p / (2 I^{3/2}(t - \sqrt{I}))` (`Papers.arxiv_2302_08335.printedOuterInInner_ne_true`, `not_tendsto_printedOuterInInner`).
   - `main.tex:962,966` (`eq01:psi_inner`, `eq01:theta_inner`) omit `\sqrt{a_p}` in the denominator of `\sqrt{a_p + 1}\,\mathrm{sign}(B_{-2}) / \sqrt{a_p}` (`Papers.arxiv_2302_08335.deriv_innerPsi_ne_innerPsiDeriv`, `deriv_innerTheta_ne_innerThetaDeriv`, `hasDerivAt_innerPsi_scaled`, `hasDerivAt_innerTheta_scaled`).
7. **Section 6 (`main.tex:1061–1062,1073,1078–1079,1084,1155–1157`)**:
   - Lines 1061–1062 and 1078–1079 print `+\sin(\dots)` instead of `-\sin(\dots)` in `y_l` (`Papers.arxiv_2302_08335.printed_contactLocusInner_deriv_ne`, `printed_contactLocusOuter_deriv_ne`), reversing the clockwise/anticlockwise sense stated at line 1084 (`Papers.arxiv_2302_08335.contactLocusCurve_orientation`); line 1073 omits the `I^{-3/2}` factor on `\mathrm{artanh}(t/\sqrt{I})` (`Papers.arxiv_2302_08335.printedOuterPsi_deriv_ne`).
   - Lines 1155–1157 substitute `H^2` rather than `(2H)^2/4` into the cylinder transverse inertia `A = m(3R^2 + (2H)^2)/12`, yielding `12h/(3 + 13h^2)` (maximum `6/\sqrt{39} \approx 0.9608` at `h = \sqrt{39}/13 \approx 0.4804`) instead of `12h/(3 + 16h^2)` (maximum `\sqrt{3}/2 \approx 0.8660` at `h = \sqrt{3}/4 \approx 0.4330`) (`Papers.arxiv_2302_08335.RockingCan.uniformSolidCylinder_frictionRatio_eq`, `uniformSolidCylinder_frictionRatio_le`, `printedUniformCylinderFrictionRatio_ne`).
