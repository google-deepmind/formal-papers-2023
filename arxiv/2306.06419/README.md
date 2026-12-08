# Optimal Racing of an Energy-Limited Vehicle (`arXiv:2306.06419v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Optimal Racing of an Energy-Limited Vehicle*
- **Author(s)**: Nicholas Moehle
- **Copyright**: Copyright © 2023 Nicholas Moehle (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.06419 (`arXiv:2306.06419v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers Sections 2–4 of Nicholas Moehle's preprint *Optimal Racing of an Energy-Limited Vehicle* (`opt_racing.tex`, compiled text strictly before `\end{document}`, lines 1–755) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

- **Analytical scope covered**:
  - Vehicle longitudinal dynamics, velocity/acceleration limits, kinetic energy, aerodynamic drag, linear-force rolling resistance, convex increasing engine characteristic `f^{eng}` and its canonical inverse `(f^{eng})^{-1}`, lossless kinetic-energy constraint reformulations, and the nonconvex optimal control formulation `(10)` (Sections 2–3.1).
  - Kinetic-energy relaxation `(14)`, convexity of the relaxed feasible set when `0 ≤ a^{max}_t` a.e., explicit nonconvexity witness for `(10)`, and sharpness witness `nonconvex_isRelaxedFeasible_of_neg_aMax` when `a^{max}_t < 0` (Section 3.1).
  - Trajectory recovery mapping `z ↦ z̃` and tightness/optimality equivalence between `(10)` and `(14)` in both the absolutely continuous (`IsFeasible` / `IsRelaxedFeasible`, handling `K_t = 0` without dividing by zero as well as sign-free positive-`K` / positive-`v^{min}` cases) and pointwise-differentiable (`IsSmoothFeasible` / `IsSmoothRelaxedFeasible`, with a joint positive-`K` non-vacuity witness) regimes, plus bidirectional optimality equivalence (`optimal_equivalence_iff_of_relaxed`) and the Section 3.2 omitted-`x^{init}` counterexample (`section32_omitted_xInit_disproof`) (Section 3.2).
  - Quadratic drivetrain model `f^{eng}(p) = α p^2 + β p + γ`, closed-form inverse agreement, SI-unit Table 1 parameterization with an explicit non-degenerate feasible trajectory witness reaching `x^{end} = 5000 m`, equivalence of achievable `(energyConsumed, travelTime)` regions and Pareto-efficient curves between `(10)` and `(14)`, fixed-horizon Pareto efficiency conditions, and finite-horizon idling-loss bounds `T ≤ (E^{init} - E^{min}) / γ` (and `T ≤ 800 s` for Table 1) when `γ > 0` (Section 4).
- **Out of scope**:
  - Discrete-time `CVXPY`/`ECOS` numerical solves (`1001` grid points) and the plotted curves/time-varying speed profiles from external figure PDFs (`fig/limits.pdf`, `fig/pareto.pdf`, `fig/trajectories.pdf`), which are not included in the staged source bundle.
  - Commented-out paragraphs (`%`-comments) and uncompiled draft text appearing after `\end{document}` (`opt_racing.tex`, lines 756–826).

## Section-to-Module Mapping

| Paper Section / Labels | Lean Module | Key Declarations |
| :--- | :--- | :--- |
| Sections 2–3.1 (`e-dynamics`, `e-opt-ctrl`, `e-relaxed-opt-ctrl`) | `Papers/arxiv_2306_06419/Defs.lean` | `VehicleParams`, `VehicleParams.fEngInv`, `VehicleParams.kineticEnergyVel_le_iff`, `VehicleParams.deriv_kineticEnergyVel_le_iff`, `Trajectory`, `RelaxedTrajectory`, `HorizonTrajectory`, `HorizonRelaxedTrajectory`, `IsFeasible`, `IsRelaxedFeasible`, `IsSmoothFeasible`, `IsSmoothRelaxedFeasible` |
| Section 3.1 (`e-relaxed-opt-ctrl`) | `Papers/arxiv_2306_06419/Convexity.lean` | `convexOn_kineticEnergy`, `convexOn_dragPower`, `convexOn_rrPower`, `concaveOn_accelKineticBound`, `IsFeasible.toRelaxedFeasible`, `convexCombRelaxed`, `convex_isRelaxedFeasible`, `exists_nonconvex_isFeasible`, `nonconvex_isRelaxedFeasible_of_neg_aMax` |
| Section 3.2 (`s-tightness`) | `Papers/arxiv_2306_06419/Tightness.lean` | `recoverTrajectory`, `recoverTrajectory_isFeasible`, `recoverTrajectory_isFeasible_of_zero_aMax`, `recoverTrajectory_isFeasible_of_K_pos`, `recoverTrajectory_isFeasible_of_vMin_pos`, `recoverTrajectory_smooth_v_deriv`, `recoverTrajectory_smooth_isFeasible`, `smooth_positive_K_witness`, `optimal_equivalence_of_relaxed`, `optimal_equivalence_iff_of_relaxed`, `section32_omitted_xInit_disproof`, `gap_of_neg_aMax_at_zero_K` |
| Section 4 (`t-params`, `f-pareto`) | `Papers/arxiv_2306_06419/Example.lean` | `quadEngine`, `quadEngineRootInv`, `quadEngine_fEngInv_eq`, `table1VehicleParams`, `table1_nonvacuous_witness`, `pareto_achievable_eq`, `pareto_efficient_iff_relaxed`, `pareto_weaklyEfficient_iff_relaxed`, `fixed_horizon_opt_isWeaklyEfficient`, `fixed_horizon_opt_isWeaklyEfficient_of_nonincreasing`, `fixed_horizon_opt_isEfficient`, `table1_pareto_achievable_eq`, `horizon_le_of_engine_lower_bound`, `quadEngine_horizon_le`, `table1_horizon_le` |
| Umbrella & re-exports | `Papers/arxiv_2306_06419/` | Re-exports `Defs`, `Convexity`, `Tightness`, and `Example` |

## Formalization Notes

- Section 3.2 of `opt_racing.tex` (`arXiv:2306.06419v1`, lines 435, 443, and 488–492) writes `\tilde x_t = \int_0^t \tilde v_\tau \, d\tau`, omitting `+ x^{\mathrm{init}}` (which also enters the boundary condition `x_0 = x^{\mathrm{init}}` and the displacement comparison `\tilde x_T \geq x_T`). See [Formalization Notes](#formalization-notes) for the exact citation, compiling Lean counterexample (`section32_omitted_xInit_disproof`), and corrected formula (`recoverTrajectory`).
- Table 1 (`opt_racing.tex`, line 565) prints the unit of `v^{\mathrm{init}}` as `m` instead of `m/s` for the value `0`; because the numeric value is `0`, `vInit = 0` is unaffected.
- In Section 3.1–3.2 (`opt_racing.tex`, lines 325 and 358), convexity of `(14)` and tightness across zeros `K_t = 0` rely on the tacit physical nonnegativity `0 \leq a^{\mathrm{max}}_t` (at least where `K_t = 0`); `nonconvex_isRelaxedFeasible_of_neg_aMax` and `gap_of_neg_aMax_at_zero_K` verify sharpness when `a^{\mathrm{max}}_t < 0`.

### 1. Omitted Initial Position `x^{init}` in Section 3.2 Trajectory Recovery

- **Source location**: `opt_racing.tex` (`arXiv:2306.06419v1`, dated 2023-06-10), Section 3.2, lines 435, 443, and 488–492.
- **Discrepancy**: In the definition of the recovered displacement `\tilde x_t` from a solution `z = (x, v, K, P^{\mathrm{drv}}, E)` of the relaxed problem `(14)`, the compiled source writes
  $$\tilde x_t = \int_0^t \tilde v_\tau \, d\tau$$
  and argues `\tilde x_T = \int_0^T \tilde v_\tau \, d\tau \geq \int_0^T v_\tau \, d\tau = x_T \geq x^{\mathrm{end}}`. When `x^{\mathrm{init}} \neq 0`, omitting `+ x^{\mathrm{init}}` leaves `\tilde x_0 = 0 \neq x^{\mathrm{init}}`, and when `x^{\mathrm{init}} > 0` it can cause `\tilde x_T < x_T` and even violate `\tilde x_T \geq x^{\mathrm{end}}` on an optimal relaxed trajectory.
- **Compiling Lean counterexample**: `Papers.arxiv_2306_06419.section32_omitted_xInit_disproof` in [Tightness.lean](Papers/arxiv_2306_06419/Tightness.lean) constructs an explicit vehicle specification `p` with `T = 1`, `xInit = 1`, `xEnd = 1`, `vInit = 0`, `EInit = 10`, `EMin = 0`, `EMax = 10`, `m = 2`, `fEng = id`, and the stationary trajectory `zStar` (`x ≡ 1`, `v ≡ 0`, `K ≡ 0`, `PDrv ≡ 0`, `E ≡ 10`). It proves that `zStar` is feasible and optimal for `(14)`, while `xBad t = ∫ s in 0..t, √(2 * zStar.K s / p.m)` satisfies `xBad 0 ≠ p.xInit` and `¬ (p.xEnd ≤ xBad p.T)`.
- **Repaired formalization**: `Papers.arxiv_2306_06419.recoverTrajectory` in [Tightness.lean](Papers/arxiv_2306_06419/Tightness.lean) defines
  $$\tilde x_t = x^{\mathrm{init}} + \int_0^t \tilde v_\tau \, d\tau,$$
  under which `recoverTrajectory_isFeasible_of_zero_aMax`, `recoverTrajectory_isFeasible`, `optimal_equivalence_of_relaxed`, and `optimal_equivalence_iff_of_relaxed` hold for arbitrary `x^{\mathrm{init}} \in \mathbb{R}`.
