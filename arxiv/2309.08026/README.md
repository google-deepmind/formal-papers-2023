# Determinants of Successful Mitigation in Coupled Social-Climate Dynamics (`arXiv:2309.08026v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Longmei Shu and Feng Fu, *Determinants of successful mitigation in coupled social-climate dynamics* (`arXiv:2309.08026v1`, `elsarticle-template-num.tex`), housed in `namespace Papers.arxiv_2309_08026` and exported by `Papers/arxiv_2309_08026/`.

## Source & Attribution

- **Title:** *Determinants of successful mitigation in coupled social-climate dynamics*
- **Authors:** Longmei Shu, Feng Fu
- **Copyright:** Copyright © 2023 Longmei Shu, Feng Fu (retained under CC BY 4.0)
- **Source:** <https://arxiv.org/abs/2309.08026> (`arXiv:2309.08026v1`)
- **License:** Creative Commons Attribution 4.0 International (`CC BY 4.0`, <https://creativecommons.org/licenses/by/4.0/>; legalcode: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer & Adaptation Notice:** Adapted (AI-generated Lean 4 formalization) from the original work above. Per CC BY 4.0 Section 5, the original work and this adaptation are provided without warranties of any kind, whether express, implied, statutory, or other. Modifications: mathematical statements and proofs translated and formalized in Lean 4; no endorsement by the original authors is implied.

## Formalization Notes

None.

## Overview & Scope

Shu and Fu (2023) couple an Amazonian forest-dieback ODE for vegetation coverage $v(t) \in [0, 1]$ with an evolutionary game-theoretic replicator equation for the mitigator fraction $x(t) \in [0, 1]$ driven by a 10-year delayed temperature forecast $T_f(t) = \frac{15}{2}[T(t) - T(t - 10)]$:

$$\begin{cases}
\dfrac{dv}{dt} = 2\bigl[1 - 0.01(T_v - 23 - 5v)^2\bigr](0.2 + 0.4x)v(1 - v) - 0.2v, \\[6pt]
\dfrac{dx}{dt} = x(1 - x)\left[2x - 2 + \dfrac{5}{1 + \exp(-3[-7.5v(t) + 7.5v(t - 10) - T_c])}\right].
\end{cases}$$

This formalization establishes the analytical model, equilibrium formulas, bifurcation theory, phase-portrait classification, and delay-differential dynamical outcomes under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Analytical model & phase-portrait theory (Sections 2–3):** Every algebraic derivation, equilibrium formula, saddle-node bifurcation window, nullcline sign characterization, 2D Fréchet Jacobian, and 3-, 4-, 5-, 6-, and 7-equilibrium linear stability classification is formalized with exact proofs.
- **Delay-differential dynamics & asymptotic regimes (Section 4):** Section 4 investigates 200-year numerical ODE/DDE integrations across $(T_v, T_c)$ and initial conditions $(v(0), x(0))$, identifying the four non-oscillatory asymptotic regimes (`Barren`, `Brown`, `Green`, and optimal-temperature non-mitigator survival) as well as transient/long-term oscillatory `Swing` trajectories. The formalization establishes global existence, uniqueness, and forward invariance of $[0, 1]^2$ on $[0, \infty)$ for the two-phase delay system (`[0, 10]` uncoupled pre-history followed by `[10, \infty)` coupled DDE evolution), forward invariance of the boundary faces $v = 0$, $x = 0$, $x = 1$ and open interior $(0, 1)$, exponential collapse $v(t) \to 0$ (`Barren` and `Brown`) at extreme ambient temperatures, non-mitigator survival $v(t) \to v^*(0, T_v) \in (0, 1)$ throughout $T_v \in (23 - \sqrt{50}, 23 + \sqrt{50}) \supset [20, 30]$, full-mitigation survival (`Green`), bistable hysteresis at $T_v = 33$, concrete interior initial-condition witnesses $(v_0, x_0) \in (0, 1)^2$ for `Barren`, `Brown`, `Green`, and non-mitigator survival, and pointwise monotonicity of vegetation with respect to initial mitigation.

## Module Overview

| Module | Role |
| :--- | :--- |
| `Papers/arxiv_2309_08026/` | Umbrella export importing all 9 modules below |
| `Papers/arxiv_2309_08026/Defs.lean` | Physical/social parameters, vector fields, equilibria, two-phase trajectory predicate `IsCoupledTrajectory`, and outcome predicates |
| `Papers/arxiv_2309_08026/HumanReplicator.lean` | Replicator payoffs, canonical bridge to `GameTheory.replicatorVecField`, perceived temperature rise, and steady-state equilibrium $x^*(T_c)$ |
| `Papers/arxiv_2309_08026/UncoupledForest.lean` | Constant-growth forest dieback ODE (`Eq. (forest)`), Figure 1 equilibria/stability, and cubic level-set API for $\phi(v, T_v) = c$ |
| `Papers/arxiv_2309_08026/UncoupledBifurcation.lean` | Temperature-coupled uncoupled forest ODE well-posedness and Figure 2 saddle-node bifurcation regimes |
| `Papers/arxiv_2309_08026/CoupledEquilibria.lean` | Coupled nullcline $h(v, x, T_v)$, explicit inverse curve `nullclineX`, $x = 0$ and $x = 1$ saddle-node thresholds, and 2D Fréchet Jacobian |
| `Papers/arxiv_2309_08026/CoupledPhasePortrait.lean` | Complete 3-, 4-, 5-, 6-, and 7-equilibrium phase-portrait and linear stability classification across $(T_v, T_c)$ |
| `Papers/arxiv_2309_08026/DelayWellPosedness.lean` | Method-of-steps global existence, uniqueness, and $[0, 1] \times [0, 1]$ forward invariance for `IsCoupledTrajectory` |
| `Papers/arxiv_2309_08026/DelayInvariance.lean` | Forward invariance of boundary faces $v = 0$, $x = 0$, $x = 1$, strict positivity $0 < v(t)$ and $x(t) \in (0, 1)$, and Lyapunov/barrier convergence lemmas |
| `Papers/arxiv_2309_08026/DelayAsymptotics.lean` | Extreme-$T_v$ collapse (`Barren`/`Brown`), non-mitigator survival on $[20, 30]$, `Green` survival, hysteresis at $T_v = 33$, interior witnesses, and monotonicity |

## Source-to-Lean Correspondence

| Source Reference (`elsarticle-template-num.tex`) | Mathematical Content | Lean 4 Declarations (`Papers.arxiv_2309_08026.*`) |
| :--- | :--- | :--- |
| Section 2.1, Eq. `(forest)` (`lines 110–117`) | Constant-growth forest ODE $\dot{v} = g v(1 - v) - \gamma v$, equilibria $v = 0, 1 - \gamma/g$ | `forestRhs`, `forestRhs_eq_zero_iff`, `forestEq_mem_Ioo`, `forestEq_strictMonoOn`, `deriv_forestRhs_zero`, `deriv_forestRhs_posEq` |
| Section 2.1, Figure 1 (`g=0.3.jpg`, `g=1.2.jpg`, `v-g.jpg`, `lines 120–139`) | Equilibria at $g = 0.3$ ($v^* = 1/3$), $g = 1.2$ ($v^* = 5/6$), robust stability for $g > 2$, and ODE convergence | `forestEq_fig1_low`, `forestEq_fig1_high`, `forestEq_robust_gt_two`, `forest_ode_invariant_Icc`, `existsUnique_forest_ode`, `forest_ode_tendsto_zero`, `forest_ode_tendsto_posEq` |
| Section 2.1, Eqs. `(growth)`, `(ambient)`, `(fixed-points)` (`lines 142–166`) | Growth rate $g(T)$, temperature $T = T_v + (1 - v)a$, reduced cubic $\phi(v, T_v) = 0.1$ | `forestGrowth`, `ambientTemp`, `phiUncoupled`, `uncoupledReduced`, `uncoupledRhs_eq`, `uncoupledRhs_eq_zero_iff` |
| Section 2.1, Figure 2 (`v-T.jpg`, `lines 168–176`) | Uncoupled saddle-node bifurcation in $(32.5, 34.7)$ (`Tv_sn ∈ (34.7, 34.8)`), monostable & extinction windows | `uncoupled_saddleNode_Tv_bounds`, `uncoupled_bistable_interval`, `uncoupled_monostable_positive`, `uncoupled_extinction_regime` |
| Section 2.2, Eqs. `(warming)`, `(perception)`, `(mitigator)` (`lines 178–208`) | Replicator payoffs $E_M, E_N$, warming cost $f(T_f)$, forecast $T_f(t)$, replicator ODE | `warmingCost`, `payoffMitigator`, `payoffNonmitigator`, `meanPayoff`, `perceivedTempRise`, `replicatorRhs`, `replicatorRhs_expanded`, `mitigatorPayoffMatrix`, `replicatorVecField_mitigatorPayoffMatrix_zero` |
| Section 2.3, Eq. `(social-couple)` (`lines 212–233`) | Growth modifier $\eta(x) = 0.2 + 0.4x$ and coupled DDE system | `mitigationFactor`, `coupledForestFactor`, `coupledVegetationRhs`, `coupledMitigationRhs`, `perceivedTempRise_ambientTemp`, `replicatorRhs_perceived_eq_coupledMitigationRhs`, `coupledVegetationRhs_eq_forestRhs` |
| Section 3, Eq. `(root)` & Figure 3 (`v-T-0.jpg`, `v-T-1.jpg`, `lines 236–260`) | Nullcline $h(v, x, T_v) = 0$, bifurcation at $x = 0$ in $(30, 30.2)$ and at $x = 1$ in $(32.1, 33.7)$ | `coupledForestFactor_eq_zero_iff`, `nullclineX`, `coupled_bifurcation_x_zero`, `coupled_bifurcation_x_one` |
| Section 3, Figure 4 (`v-x-15.jpg`..`v-x-33.jpg`, `lines 261–298`) | Fixed-$T_v$ nullcline curves, monotone branch for $T_v \in [18, 30]$, backward parabola & sign of $h$ for $T_v \in \{31, 32, 33\}$ | `nullcline_sign_of_mid_Tv`, `existsUnique_nullcline_of_mid_Tv`, `nullcline_strictMono_of_mid_Tv`, `coupledForestFactor_sign_iff` |
| Section 3, Eq. `(x)` & Figure 5 (`Tc.jpg`, `lines 300–315`) | Interior mitigation equilibrium $x^*(T_c) = 1 - \frac{2.5}{1 + e^{3T_c}}$, threshold $T_c > \frac{1}{3}\ln(1.5) \approx 0.135$, $x^*(2.5) \approx 0.9986$ | `steadyMitigatorEq`, `coupledMitigationRhs_self_eq_zero_iff`, `steadyMitigatorEq_mem_Ioo_iff`, `strictMono_steadyMitigatorEq`, `critTempThreshold_bounds`, `steadyMitigatorEq_tCritDefault_bounds`, `steadyMitigatorEq_ge_two`, `deriv_coupledMitigationRhs_self_steady_pos` |
| Section 3, Figure 6 (`phase.png`, `phase-1.png`, `phase-2.png`, `lines 316–344`) | Phase portraits with 3 ($T_v \le 13$ or $T_v \ge 34$), 4, 5 ($T_v = 15, 31$), 6 ($T_v \in (23 - \sqrt{50}, 23 + \sqrt{50})$ or $T_v = 32$), and 7 ($T_v = 33$) equilibria and stability | `hasFDerivAt_coupledSteadyField`, `IsLinearlyStableCoupledEq`, `IsLinearlyUnstableCoupledEq`, `equilibria_disappearance_low`, `equilibria_le_13`, `equilibria_disappearance_high`, `equilibria_ge_34`, `equilibria_mid_Tv_six`, `equilibria_low_partial`, `equilibria_Tv_15_default`, `equilibria_low_partial_four`, `equilibria_Tv_31_default`, `equilibria_parabola_seven`, `equilibria_Tv_33_default`, `equilibria_parabola_five_right`, `equilibria_Tv_33_Tc_one_fifth`, `equilibria_parabola_six`, `equilibria_Tv_32_Tc_one_half` |
| Section 4, two-phase evolution & Figure 8 (`31.5.jpg`, `32.5.jpg`, `lines 345–379`, `390–407`) | 10-year uncoupled pre-history followed by coupled DDE evolution on $[10, \infty)$ (including oscillatory parameter regimes) | `IsCoupledTrajectory`, `coupledTrajectory_invariant_Icc`, `coupledTrajectory_unique`, `existsUnique_coupledTrajectory`, `coupledTrajectory_v_zero`, `coupledTrajectory_x_zero`, `coupledTrajectory_x_one`, `coupledTrajectory_v_pos`, `coupledTrajectory_x_mem_Ioo` |
| Section 4, Figures 7, 9, 10 (`0.1-0.9.jpg`..`0.9-0.1.jpg`, `barren-*.jpg`, `brown-*.jpg`, `lines 380–389`, `408–436`) | Extreme-$T_v$ collapse into `Barren` ($v, x \to 0$) and `Brown` ($v \to 0, x \to 1$), interior witnesses, and dieback prevention | `IsBarrenOutcome`, `IsBrownOutcome`, `coupledTrajectory_v_exp_decay_of_extreme_Tv`, `no_green_or_nonmitigator_survival_of_extreme_Tv`, `extreme_Tv_barren_and_brown_classification`, `exists_interior_barren_witness`, `exists_interior_brown_witness`, `mitigation_prevents_dieback_at_15` |
| Section 4, Figures 7, 11, 12 (`green-*.jpg`, `purple-*.jpg`, `lines 386–389`, `408`, `438–465`) | `Green` survival ($v \to v^* > 0, x \to 1$), non-mitigator survival on $T_v \in [20, 30]$, hysteresis at $T_v = 33$, and mitigation monotonicity | `IsGreenOutcome`, `IsNonMitigatorSurvivalOutcome`, `optimal_Tv_nonmitigator_survival`, `Icc_20_30_nonmitigator_survival`, `Tv_25_nonmitigator_survival_bounds`, `exists_interior_nonmitigator_survival_witness`, `full_mitigation_green_survival`, `hysteresis_bistable_at_33`, `exists_interior_green_witness`, `coupledTrajectory_v_mono_x` |
