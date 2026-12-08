# Grid-Forming Hybrid Angle Control: Behavior, Stability, Variants and Verification

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical modeling, equilibrium classification, nonlinear
Lyapunov/LaSalle stability analysis, weak-grid impedance reduction and power-based
approximation, and control variants from *Grid-Forming Hybrid Angle Control: Behavior, Stability,
Variants and Verification* (`arXiv:2307.09398v1`).

## Formalization Notes

The notes below record verified discrepancies between compiled mathematical statements in
`arXiv:2307.09398` (*Grid-Forming Hybrid Angle Control: Behavior, Stability, Variants and
Verification*, Ali Tayyebi, Denis Vettoretti, Adolfo Anta, and Florian Dörfler, 2023-07-18) and
their exact formal behavior under the paper's standing physical and control assumptions.

---

### 1. Sign of $i_q^\star \sin \delta^\star$ in the Steady-State Integrator Formula (`TSG-eq:equilibria3`)

- **Source location**: Section 3.2, `main.tex` line 315,
  `arXiv:2307.09398`.
- **Printed statement**: Solving the steady-state dc-link balance equation (`TSG-eq:SS system3`,
  lines 301–302),
  $$-\kappa_p(v_{\mathrm{dc}}^\star - v_{\mathrm{dc},r}) - \kappa_i \zeta^\star - G_{\mathrm{dc}} v_{\mathrm{dc}}^\star - \mu\left(i_d^\star \cos \delta^\star + i_q^\star \sin \delta^\star\right) = 0,$$
  with $v_{\mathrm{dc}}^\star = v_{\mathrm{dc},r}$, the paper prints
  $$\zeta^\star = \frac{-G_{\mathrm{dc}} v_{\mathrm{dc}}^\star - \mu\left(i_d^\star \cos \delta^\star - i_q^\star \sin \delta^\star\right)}{\kappa_i}.$$
- **Note**: The sign in front of $i_q^\star \sin \delta^\star$ inside the parentheses
  multiplying $-\mu$ is flipped from $+$ to $-$. Substituting the printed expression into the
  closed-loop dc-voltage equation (`TSG-eq:CL system3`) leaves a nonzero residual
  $$\dot{v}_{\mathrm{dc}} = -\frac{2 \mu i_q^\star \sin \delta^\star}{C_{\mathrm{dc}}}$$
  whenever $\mu i_q^\star \sin \delta^\star \neq 0$.
- **Counterexample**: In `Papers/arxiv_2307_09398/ClosedLoopEquilibria.lean`:
  - `HybridAngleControl.erratum_equilibria3_discrepancy` proves the exact residual formula for
    arbitrary parameters with $C_{\mathrm{dc}} \neq 0$ and $\kappa_i \neq 0$.
  - `HybridAngleControl.erratum_equilibria3_sign_counterexample` evaluates the closed-loop vector
    field at `HybridAngleControl.exampleConverter` (where all 13 physical and control parameters
    are strictly positive, $\delta_r = \pi/2$, $i_d^\star = -3/2$, $i_q^\star = 1/2$, and
    $\kappa_{\mathrm{ac}} / \kappa_{\mathrm{dc}} = 100 > 9.5 = \rho_{\mathrm{critical}}$) and
    proves `closedLoopField exampleConverter exampleConverter.paperDesiredEquilibrium ≠ 0`.
- **Formalized statement**: Replacing $- i_q^\star \sin \delta^\star$ by $+ i_q^\star \sin \delta^\star$
  in `HybridAngleControl.GridConnectedConverter.steadyStateZeta` gives the exact equilibrium
  classification `HybridAngleControl.closedLoopField_eq_zero_iff` and
  `HybridAngleControl.closedLoopField_desiredEquilibrium`.

---

### 2. Non-Strict Dissipation of the Energy Function Along the Integrator Axis (Section 3.3)

- **Source location**: Section 3.3, `main.tex` lines 345 and 357 (around  and
  ), `arXiv:2307.09398`.
- **Printed statement**: With
  $V(\hat{x}) = \frac{4}{\kappa_{\mathrm{dc}}}\left(1 - \cos \frac{\hat{\delta}}{2}\right) +
  \frac{\kappa_i}{2}\hat{\zeta}^2 + \frac{C_{\mathrm{dc}}}{2}\hat{v}_{\mathrm{dc}}^2 +
  \frac{L}{2}\hat{i}_d^2 + \frac{L}{2}\hat{i}_q^2$,
  the text states that under $\rho = \kappa_{\mathrm{ac}} / \kappa_{\mathrm{dc}} > \rho_{\mathrm{critical}}$,
  $\mathrm{d}V(\hat{x})/\mathrm{d}t < 0$ for all $x \neq x^\star$.
- **Note**: In the orbital derivative $\dot{V}(x)$, the integrator error $\hat{\zeta}$
  enters through $\kappa_i \hat{\zeta} \dot{\hat{\zeta}} = \kappa_i \hat{\zeta} \hat{v}_{\mathrm{dc}}$
  and through the term $-\kappa_i \hat{\zeta} \hat{v}_{\mathrm{dc}}$ from
  $C_{\mathrm{dc}} \hat{v}_{\mathrm{dc}} \dot{\hat{v}}_{\mathrm{dc}}$, which cancel identically.
  Consequently, $\dot{V}(x)$ depends only on
  $(\hat{\delta}, \hat{v}_{\mathrm{dc}}, \hat{i}_d, \hat{i}_q)$ and is independent of
  $\hat{\zeta}$. At any nonzero displacement along the integrator axis,
  $x = x^\star + (0, \varepsilon, 0, 0, 0)$ with $\varepsilon \neq 0$, one has
  $x \in \{|\delta - \delta_r| < 2\pi\}$, $x \neq x^\star$, and $\dot{V}(x) = 0$.
  Hence $\dot{V}(x)$ is only negative semidefinite ($\dot{V}(x) \le 0$), not strictly negative
  definite on $x \neq x^\star$.
- **Counterexample**: In `Papers/arxiv_2307_09398/LyapunovStability.lean`:
  - `HybridAngleControl.energyOrbitalDeriv_zeta_axis_eq_zero` proves $\dot{V}(x^\star +
    (0, \varepsilon, 0, 0, 0)) = 0$ for every parameter set and every $\varepsilon \in \mathbb{R}$.
  - `HybridAngleControl.erratum_strict_dissipation_counterexample` proves on the strictly positive
    parameter set `HybridAngleControl.exampleConverter` satisfying
    $\rho = 100 > 9.5 = \rho_{\mathrm{critical}}$ that $x = x^\star + (0, 1, 0, 0, 0)$ lies in
    the local region, satisfies $x \neq x^\star$, and has $\dot{V}(x) = 0$.
- **Formalized statement**: The paper's asymptotic stability conclusion remains true under the exact
  same gain condition $\rho > \rho_{\mathrm{critical}}$ via LaSalle's invariance principle.
  In `Papers/arxiv_2307_09398/LyapunovStability.lean`:
  - `HybridAngleControl.energyOrbitalDeriv_eq_sum_of_squares` and
    `HybridAngleControl.energyOrbitalDeriv_le_neg_dissipationFun` establish
    $\dot{V}(x) \le -W(x) \le 0$ with $W(x) = 0$ on $\{|\delta - \delta_r| < 2\pi\}$ if and only if
    $\hat{\delta} = \hat{v}_{\mathrm{dc}} = \hat{i}_d = \hat{i}_q = 0$.
  - Any forward ODE trajectory remaining in $\{W = 0\}$ has constant $v_{\mathrm{dc}}(t) \equiv
    v_{\mathrm{dc},r}$, so $0 = \dot{v}_{\mathrm{dc}} = -(\kappa_i / C_{\mathrm{dc}})\hat{\zeta}$,
    forcing $\hat{\zeta} \equiv 0$.
  - `HybridAngleControl.closedLoop_locally_asymptotically_stable` proves global forward existence
    and uniqueness, Lyapunov stability, and asymptotic convergence $x(t) \to x^\star$ for every
    initial state in the open sublevel basin $\{x \mid |\delta - \delta_r| < 2\pi \land
    V(x) < 8 / \kappa_{\mathrm{dc}}\}$.

## Source & Attribution

- **Title**: Grid-Forming Hybrid Angle Control: Behavior, Stability, Variants and Verification
- **Authors**: Ali Tayyebi, Denis Vettoretti, Adolfo Anta, and Florian Dörfler
- **Copyright**: Copyright © 2023 Ali Tayyebi, Denis Vettoretti, Adolfo Anta, and Florian Dörfler
  (retained by the authors under the source license)
- **Source**: [https://arxiv.org/abs/2307.09398](https://arxiv.org/abs/2307.09398)
  (`arXiv:2307.09398`, staged from the 2023-07-18 submission)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) —
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (full legal code:
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source work is provided without warranties under Section 5
  (Disclaimer of Warranties and Limitation of Liability) of the CC BY 4.0 license; see the legal
  code link above.
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2307_09398/`,
  `Papers/arxiv_2307_09398/*.lean`) and companion documentation (`README.md`) are an
  AI-generated formalization adapted from the source preprint, translating and formalizing its
  mathematical definitions, identities, and stability proofs in Lean 4 (including the statement
  repairs documented in `## Formalization Notes`). No endorsement by or affiliation with the original authors
  or copyright holders is implied.

## Scope

All formalized definitions and theorems are proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with no `sorry`s and no additional axioms.

- **Formalized**: All mathematical definitions, equations, algebraic identities, equilibrium
  classifications, nonlinear energy-based stability theorems, weak-grid impedance reductions,
  small-signal power-angle approximations, and control-law variants in Sections 2, 3, and 4
  (Sections 2.1–2.8, 3.1–3.3, 4.1–4.2, and 4.4).
- **Out of scope**: Section 4.3 qualitatively describes cascaded inner PI voltage/current loops
  via block diagrams without closed-form equations, and Section 5 reports physical
  controller-hardware-in-the-loop (C-HiL) laboratory simulations on OPAL-RT OP5700 and Texas
  Instruments LaunchPad F28379D control cards; neither contains mathematical theorems for formal
  proof.

## Module Structure and Section Mapping

| Paper Section | Lean Module | Key Declarations (`namespace HybridAngleControl`) |
|:--- |:--- |:--- |
| Section 2 & §3.1 Clarke map | `Papers/arxiv_2307_09398/ConverterDynamics.lean` | `modulationAbc`, `switchedCurrent`, `switchedVoltageAbc`, `powerPreserving_averaged_converter`, `pidDcCurrent`, `openLoopDcDynamics_with_pid`, `hacFrequency`, `hasDerivAt_relativeAngle`, `hacFrequency_expand_sin_half_sub`, `tendsto_vDc_iff_tendsto_freq_pureDc`, `pureAc_hacFrequency_droop_hasDerivAt`, `pureAc_hacFrequency_droop_error_le`, `governor_iff_droop`, `kineticEnergy`, `dcPotentialEnergy`, `dcPotentialEnergy_power_balance`, `clarkeMap`, `clarkeMap_inner_eq_of_balanced`, `clarkeMap_modulationAbc`, `clarkeMap_openLoop_ac_dynamics` |
| Sections 3.1–3.2 | `Papers/arxiv_2307_09398/ClosedLoopEquilibria.lean` | `GridConnectedConverter`, `GridConnectedConverter.withFeedforwardMod`, `mkState`, `closedLoopField`, `contDiff_closedLoopField`, `locallyLipschitz_closedLoopField`, `closedLoopField_eq_zero_iff_steadyState`, `GridConnectedConverter.steadyStateId`, `GridConnectedConverter.steadyStateIq`, `GridConnectedConverter.steadyStateZeta`, `GridConnectedConverter.desiredEquilibrium`, `closedLoopField_eq_zero_iff`, `closedLoopField_desiredEquilibrium`, `erratum_equilibria3_discrepancy`, `erratum_equilibria3_sign_counterexample` |
| Section 3.3 | `Papers/arxiv_2307_09398/LyapunovStability.lean` | `energyFunGeneral`, `energyFun`, `localRegion`, `sublevelBasin`, `GridConnectedConverter.rhoCritical`, `rhoCritical_strictAnti_kP`, `energyFDeriv`, `hasFDerivAt_energyFun`, `energyOrbitalDeriv`, `energyOrbitalDeriv_eq_sum_of_squares`, `dissipationFun`, `energyOrbitalDeriv_le_neg_dissipationFun`, `energyOrbitalDeriv_zeta_axis_eq_zero`, `erratum_strict_dissipation_counterexample`, `existsUnique_globalForwardODESol_of_sublevelBasin`, `lyapunov_stable_desiredEquilibrium`, `tendsto_desiredEquilibrium_of_sublevelBasin`, `closedLoop_locally_asymptotically_stable`, `intendedDomain_stability_witness` |
| Sections 4.1–4.2 & 4.4 | `Papers/arxiv_2307_09398/WeakGridAndVariants.lean` | `GridConnectedConverter.mergeGridImpedance`, `weakGrid_series_impedance_merge`, `weakGrid_closedLoop_dq_merge`, `powerAngleGain`, `inductiveActivePower`, `sin_eq_powerAngleGain_mul_power`, `approxHacAcGain`, `approxHacFrequency`, `approxHacFrequency_tradeoff`, `smallSignal_hac_approx_equiv`, `approxHacFrequency_error_le`, `multivariableField`, `stateSplitEquiv`, `closedLoopField_eq_multivariableField`, `arctanAngleHacFrequency`, `arctanPowerHacFrequency`, `arctanPowerHacFrequency_bounded_ac_term`, `arctanPowerHacFrequency_strictAnti_power`, `energyLikeHacFrequency`, `dcPotentialEnergy_sub_eq` |
| Umbrella | `Papers/arxiv_2307_09398/` | Re-exports all four modules above |
