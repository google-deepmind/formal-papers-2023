# Dynamic System Stability Verification Using Numerical Simulator

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Jongrae Kim, *"Dynamic System Stability Verification Using Numerical Simulator"* (`arXiv:2311.11372v1`).

## Overview & Scope

This formalization covers all mathematical definitions, assumptions, theorems, remarks, algorithms, and numerical examples in Sections 2 and 3 of `conv_Lyp_archiev.tex` (`arXiv:2311.11372v1`):

- **Formalized under standard Lean axioms**: All theorems and examples are proved in Lean 4 using only standard axioms (`propext`, `Classical.choice`, `Quot.sound`) on Mathlib's `NormedAddCommGroup` / `NormedSpace ℝ` and `EuclideanSpace ℝ (Fin n)` types, with zero `sorry`s and zero custom axioms.
- **Compiled-source discrepancies repaired and disproved**: Four mathematical discrepancies in `arXiv:2311.11372v1` (in Theorems 4–6, Theorem 6's energy-integral bound, Theorems 7–8, and Theorem 9 Eq. `(42)`) are documented in `## Formalization Notes`, disproved via explicit Lean counterexamples on `EuclideanSpace ℝ (Fin 1)` and `EuclideanSpace ℝ (Fin 2)` in [`Errata.lean`](Papers/arxiv_2311_11372/Errata.lean), and repaired with sharp hypotheses and scaling factors in [`ExponentialStability.lean`](Papers/arxiv_2311_11372/ExponentialStability.lean) and [`ForwardInvariance.lean`](Papers/arxiv_2311_11372/ForwardInvariance.lean).
- **Outside formal scope**: Empirical Monte-Carlo simulation trajectories and numerical parameter-fitting plots (Figures 1–4 of the preprint) are descriptive numerical illustrations rather than formal mathematical claims and are not formalized.

## Module Architecture

- [`Papers/arxiv_2311_11372/`](Papers/arxiv_2311_11372/): Umbrella module importing and re-exporting all submodules below.
- [`Integrators.lean`](Papers/arxiv_2311_11372/Integrators.lean) (Section 2, part 1):
  - Forward Euler (`eulerStep`, `eulerTransition`) and classical 4-stage Runge–Kutta (`rk4Step`, `rk4Transition`) one-step integrators.
  - Non-uniqueness benchmark $\dot{x} = x^{1/3}$ (`Example 1`: `cubeRootField`, `zeroSol`, `nontrivialCubeRootSol`, `not_lipschitzOn_cubeRootField`, `iterate_eulerStep_cubeRootField_zero`, `iterate_rk4Step_cubeRootField_zero`).
  - One-step Lipschitz (`Theorem 1`: `rk4LipschitzFactor`, `norm_eulerStep_sub_le_of_lipschitz_on`, `norm_rk4Step_sub_le_of_lipschitz_on`) and affine-discontinuity (`Theorem 2`: `norm_eulerStep_sub_le_on`, `norm_rk4Step_sub_le_on`, `norm_rk4Step_sub_le_ball`, `norm_rk4Step_sub_le`) error amplification bounds, plus zero-step identity (`Remark 1`: `eulerStep_zero_dt`, `rk4Step_zero_dt`, `one_le_rk4LipschitzFactor`).
  - Discontinuous cubic benchmark $\dot{x} = -2\,\mathrm{sgn}(x) + x^3/3$ (`Example 2`: `sgnCubicField`, `sgnCubicField_isAffinelyBoundedOn`, `rk4Amplification_sgnCubic_dt001`, `one_add_mul_rk4Amplification_sgnCubic_bounds`, `four_mul_rk4Amplification_sgnCubic_bounds`).
- [`MultiStepBounds.lean`](Papers/arxiv_2311_11372/MultiStepBounds.lean) (Section 2, part 2):
  - Multi-step simulator trajectories (`Definition 1`: `simIterate`, `simTransition`), Carathéodory integral solutions (`Assumption 1`: `IsIntegralCurveSolution`, `HasUniqueIntegralSolutionOn`), and simulator accuracy (`Assumption 2`: `IsSimulatorApproximation`).
  - Geometric multi-step sensitivity and discontinuity amplification factors `multiStepAmpA` ($a$) and `multiStepAmpB` ($b$) and long-horizon norm bounds (`Theorem 3`: `norm_simIterate_sub_le_along`, `norm_simIterate_rk4Step_sub_le_along`, `norm_simIterate_rk4Step_sub_le`).
  - Long-horizon enclosures at $N = 2000$ (`Example 3`: `multiStepAmpA_sgnCubic_2000_bounds`, `multiStepAmpB_sgnCubic_2000_bounds`).
- [`ExponentialStability.lean`](Papers/arxiv_2311_11372/ExponentialStability.lean) (Section 3, part 1):
  - Integral equilibria and exponential stability (`Definition 2`, `Assumption 3`: `IsIntegralEquilibrium`, `IsExpStableFlowOn`, `IsExpStableAtZero`, `IsExpStableSimulatorOn`, `IsExpStableSimulatorUpTo`, `AssumesExpStableSystem`).
  - Multi-step exponential and discretization-aware bounds (`Theorem 4`: `norm_flow_sub_le_exp`, `norm_simIterate_sub_le_exp`, `norm_simIterate_sub_le_exp_of_approx`) and square-root bounds (`Theorem 5`: `norm_simIterate_rk4Step_sub_le_sqrt_along`, `norm_simIterate_rk4Step_sub_le_sqrt`, `norm_simIterate_rk4Step_sub_le_sqrt_of_approx_along`, `norm_simIterate_rk4Step_sub_le_sqrt_of_approx`).
  - Horizon trade-off benchmarks at $N = 500$ (`Example 4`: `sgnCubicField_isAffinelyBoundedOn_closedBall`, `expBound_sgnCubic_500_lt`, `expAmpB_sgnCubic_500_lt`; `Remark 2`: `exp_decay_factor_anti`).
  - Quadratic Lyapunov energy $E({\bf z}) = \frac{1}{2}{\bf z}^T P {\bf z}$ and energy integral $V[t, {\bf x}]$ (`Definition 3`: `quadraticEnergy`, `maxEigenvalue`, `energyIntegral`, `simTrajectory`; `Theorem 6`: `quadraticEnergy_le_half_maxEigenvalue_mul_norm_sq`, `quadraticEnergy_le_of_norm_le_exp`, `energyIntegral_le_exp_bound`, `energyIntegral_le_mul_horizon`; `Example 5`: `quadraticEnergy_one_eq_half_norm_sq`).
  - Energy-difference bounds (`Theorem 7`: `abs_quadraticEnergy_sub_le`, `abs_quadraticEnergy_simIterate_sub_le_scaled_along`, `abs_quadraticEnergy_simIterate_sub_le_scaled`, `abs_quadraticEnergy_simIterate_sub_le_along`, `abs_quadraticEnergy_simIterate_sub_le`; `Example 6`: `multiStepAmpA_sgnCubic_300_bounds`, `multiStepAmpB_sgnCubic_300_bounds`, `expScaledAmpA_sgnCubic_300_bounds`, `expScaledAmpB_sgnCubic_300_bounds`).
- [`ForwardInvariance.lean`](Papers/arxiv_2311_11372/ForwardInvariance.lean) (Section 3, part 2):
  - Finite $\delta$-covers and $\delta$-sampling energy bounds (`Theorem 8`: `IsDeltaCover`, `abs_quadraticEnergy_simIterate_sub_delta_le_scaled_along`, `abs_quadraticEnergy_simIterate_sub_delta_le_scaled`, `abs_quadraticEnergy_simIterate_sub_delta_le_along`, `abs_quadraticEnergy_simIterate_sub_delta_le`, `exists_deltaSample_energy_diff_le_scaled_along`, `exists_deltaSample_energy_diff_le_scaled`, `exists_deltaSample_energy_diff_le_along`, `exists_deltaSample_energy_diff_le`).
  - Energy sublevel sets and forward invariance (`Definition 4`: `minEigenvalue`, `energySublevel`, `energySublevel_subset_closedBall_of_posDef`, `IsForwardInvariantSet`, `IsEnergyForwardInvariant`; `Theorem 9`: `isEnergyForwardInvariant_of_deltaCover_scaled_along`, `isEnergyForwardInvariant_of_deltaCover_scaled`, `isEnergyForwardInvariant_of_deltaCover_along`, `isEnergyForwardInvariant_of_deltaCover`, `isEnergyForwardInvariant_of_deltaCover_of_maxEigenvalue_le_one_along`, `isEnergyForwardInvariant_of_deltaCover_of_maxEigenvalue_le_one`).
  - Finite-sample verification algorithm (`Algorithm 1`: `maxSampleEnergy`, `gammaMargin`, `algorithm1_sound_along`, `algorithm1_sound`, `algorithm1_sound_unscaled_along`, `algorithm1_sound_unscaled`), parameter trade-offs (`Example 7`, `Remark 3`), and uniform grid $\delta$-cover verification (`Example 8`).
- [`Errata.lean`](Papers/arxiv_2311_11372/Errata.lean):
  - Formal counterexamples (`erratum1_theorem4_counterexample`, `erratum1_theorem5_counterexample`, `erratum1_theorem6_counterexample`, `erratum2_theorem6_integral_counterexample`, `erratum3_theorem7_and_8_counterexample`, `erratum4_theorem9_eq42_counterexample`) on `EuclideanSpace ℝ (Fin 1)` and `EuclideanSpace ℝ (Fin 2)`.

## Statement-by-Statement Correspondence

| Source Item (`conv_Lyp_archiev.tex`) | Module | Lean Declaration(s) | Status |
|:--- |:--- |:--- |:--- |
| Eq. `(5)` (Euler integrator) | `Integrators` | `eulerStep`, `eulerTransition` | Formalized |
| Eq. `(6)` (RK4 integrator) | `Integrators` | `rk4Stage1`–`rk4Stage4`, `rk4Step`, `rk4Transition` | Formalized |
| `Example 1` ($\dot{x} = x^{1/3}$) | `Integrators` | `cubeRootField`, `zeroSol`, `nontrivialCubeRootSol`, `not_lipschitzOn_cubeRootField`, `iterate_eulerStep_cubeRootField_zero`, `iterate_rk4Step_cubeRootField_zero` | Formalized |
| `Theorem 1` (Lipschitz bounds for Euler & RK4) | `Integrators` | `rk4LipschitzFactor`, `norm_eulerStep_sub_le_of_lipschitz_on`, `norm_eulerStep_sub_le_of_lipschitz`, `norm_rk4Step_sub_le_of_lipschitz_on`, `norm_rk4Step_sub_le_of_lipschitz` | Formalized |
| `Remark 1` ($\Delta t = 0$ identity & conservatism) | `Integrators` | `eulerStep_zero_dt`, `rk4Step_zero_dt`, `one_le_rk4LipschitzFactor` | Formalized |
| `Theorem 2` (affine-discontinuity bounds for Euler & RK4) | `Integrators` | `IsAffinelyBoundedOn`, `IsAffinelyBounded`, `rk4Amplification`, `RK4StagesIn`, `norm_eulerStep_sub_le_on`, `norm_eulerStep_sub_le`, `norm_rk4Step_sub_le_on`, `norm_rk4Step_sub_le_ball`, `norm_rk4Step_sub_le` | Formalized |
| `Example 2` (discontinuous cubic, $\Delta t = 0.01$) | `Integrators` | `sgnCubicField`, `sgnCubicField_isAffinelyBoundedOn`, `rk4Amplification_sgnCubic_dt001`, `one_add_mul_rk4Amplification_sgnCubic_bounds`, `four_mul_rk4Amplification_sgnCubic_bounds` | Formalized |
| `Definition 1` (discrete trajectory) | `MultiStepBounds` | `simIterate`, `simTransition` | Formalized |
| `Assumption 1` (Carathéodory uniqueness) | `MultiStepBounds` | `IsIntegralCurveSolution`, `HasUniqueIntegralSolutionOn` | Formalized |
| `Assumption 2` (simulator accuracy $\varepsilon$) | `MultiStepBounds` | `IsSimulatorApproximation` | Formalized |
| `Theorem 3` (multi-step bound $a, b$) | `MultiStepBounds` | `multiStepAmpA`, `multiStepAmpB`, `norm_simIterate_sub_le_along`, `norm_simIterate_rk4Step_sub_le_along`, `norm_simIterate_rk4Step_sub_le` | Formalized |
| `Example 3` ($N = 2000$ bounds) | `MultiStepBounds` | `multiStepAmpA_sgnCubic_2000_bounds`, `multiStepAmpB_sgnCubic_2000_bounds` | Formalized |
| `Definition 2` & `Assumption 3` (exponential stability) | `ExponentialStability` | `IsIntegralEquilibrium`, `IsExpStableFlowOn`, `IsExpStableAtZero`, `IsExpStableSimulatorOn`, `AssumesExpStableSystem` | Formalized |
| `Theorem 4` (exponential bound) | `ExponentialStability`, `Errata` | `norm_simIterate_sub_le_exp_of_approx`, `norm_simIterate_sub_le_exp`, `erratum1_theorem4_counterexample` | Repaired (see `## Formalization Notes`) |
| `Theorem 5` (square-root bound) | `ExponentialStability`, `Errata` | `norm_simIterate_rk4Step_sub_le_sqrt_of_approx_along`, `norm_simIterate_rk4Step_sub_le_sqrt_of_approx`, `norm_simIterate_rk4Step_sub_le_sqrt_along`, `norm_simIterate_rk4Step_sub_le_sqrt`, `erratum1_theorem5_counterexample` | Repaired (see `## Formalization Notes`) |
| `Example 4` & `Remark 2` ($N = 500$, horizon $T$) | `ExponentialStability` | `sgnCubicField_isAffinelyBoundedOn_closedBall`, `expBound_sgnCubic_500_lt`, `expAmpB_sgnCubic_500_lt`, `exp_decay_factor_anti` | Formalized |
| `Definition 3` (energy $E$ & integral $V$) | `ExponentialStability` | `quadraticEnergy`, `maxEigenvalue`, `energyIntegral`, `simTrajectory` | Formalized |
| `Theorem 6` & `Example 5` (bounds on $E$ and $V$) | `ExponentialStability`, `Errata` | `quadraticEnergy_le_half_maxEigenvalue_mul_norm_sq`, `quadraticEnergy_le_of_norm_le_exp`, `energyIntegral_le_exp_bound`, `energyIntegral_le_mul_horizon`, `quadraticEnergy_one_eq_half_norm_sq`, `erratum1_theorem6_counterexample`, `erratum2_theorem6_integral_counterexample` | Repaired (see `## Formalization Notes`) |
| `Theorem 7` (energy-slope bound) | `ExponentialStability`, `Errata` | `abs_quadraticEnergy_sub_le`, `abs_quadraticEnergy_simIterate_sub_le_scaled_along`, `abs_quadraticEnergy_simIterate_sub_le_scaled`, `abs_quadraticEnergy_simIterate_sub_le_along`, `abs_quadraticEnergy_simIterate_sub_le`, `erratum3_theorem7_and_8_counterexample` | Repaired (see `## Formalization Notes`) |
| `Example 6` ($N = 300$ energy bound) | `ExponentialStability` | `multiStepAmpA_sgnCubic_300_bounds`, `multiStepAmpB_sgnCubic_300_bounds`, `expScaledAmpA_sgnCubic_300_bounds`, `expScaledAmpB_sgnCubic_300_bounds` | Formalized |
| `Theorem 8` ($\delta$-sampling bound) | `ForwardInvariance`, `Errata` | `IsDeltaCover`, `abs_quadraticEnergy_simIterate_sub_delta_le_scaled_along`, `abs_quadraticEnergy_simIterate_sub_delta_le_scaled`, `abs_quadraticEnergy_simIterate_sub_delta_le_along`, `abs_quadraticEnergy_simIterate_sub_delta_le`, `erratum3_theorem7_and_8_counterexample` | Repaired (see `## Formalization Notes`) |
| `Definition 4` (forward-invariant sublevel set) | `ForwardInvariance` | `minEigenvalue`, `energySublevel`, `energySublevel_subset_closedBall_of_posDef`, `IsForwardInvariantSet`, `IsEnergyForwardInvariant` | Formalized |
| `Theorem 9` (forward-invariance verification) | `ForwardInvariance`, `Errata` | `isEnergyForwardInvariant_of_deltaCover_scaled_along`, `isEnergyForwardInvariant_of_deltaCover_scaled`, `isEnergyForwardInvariant_of_deltaCover_along`, `isEnergyForwardInvariant_of_deltaCover`, `isEnergyForwardInvariant_of_deltaCover_of_maxEigenvalue_le_one_along`, `isEnergyForwardInvariant_of_deltaCover_of_maxEigenvalue_le_one`, `erratum4_theorem9_eq42_counterexample` | Repaired (see `## Formalization Notes`) |
| `Algorithm 1` ($\delta$-sample check) | `ForwardInvariance` | `maxSampleEnergy`, `gammaMargin`, `algorithm1_sound_along`, `algorithm1_sound`, `algorithm1_sound_unscaled_along`, `algorithm1_sound_unscaled` | Formalized |
| `Example 7`, `Remark 3`, `Example 8` | `ForwardInvariance` | `example7_min_gamma_300_bounds`, `example7_scaledAmpA_400_lt`, `example7_scaledAmpB_400_bounds`, `isExpStableFlowOn_mono`, `isExpStableSimulatorOn_mono`, `example8_uniform_grid_isDeltaCover` | Formalized |

## Formalization Notes

The notes below record four mathematical discrepancies identified while formalizing the compiled LaTeX source (`conv_Lyp_archiev.tex`, lines 1–872) of Jongrae Kim, *"Dynamic System Stability Verification Using Numerical Simulator"* (`arXiv:2311.11372v1`). Each item includes the exact source location, a factual explanation, a compiling Lean 4 counterexample on genuine Euclidean spaces (`EuclideanSpace ℝ (Fin 1)` or `EuclideanSpace ℝ (Fin 2)`) satisfying all standing and local hypotheses of the paper (in [`Errata.lean`](Papers/arxiv_2311_11372/Errata.lean)), and the sharp amended theorem(s) proved in [`ExponentialStability.lean`](Papers/arxiv_2311_11372/ExponentialStability.lean) and [`ForwardInvariance.lean`](Papers/arxiv_2311_11372/ForwardInvariance.lean).

---

### 1. Continuous-Time vs. Discrete-Time Exponential Stability in Theorems 4, 5, and 6

- **Source location**: `conv_Lyp_archiev.tex` (`arXiv:2311.11372v1`), Section 3, Theorem 4 (Eq. `(26)`, lines 502–524), Theorem 5 (Eq. `(29)`, lines 530–538), and Theorem 6 (Eq. `(32)`, lines 586–598), referencing Definition 2 (lines 471–487) and Assumption 3 (lines 494–498).
- **Note**: Definition 2 and Assumption 3 assume exponential asymptotic stability
  $$\|{\boldsymbol\phi}(t, t_0, {\bf x}_0)\| \le k \|{\bf x}_0\| e^{-\lambda (t - t_0)}$$
  for the **continuous-time** trajectory ${\boldsymbol\phi}$, while Assumption 2 (lines 359–370) permits a simulator approximation error $\|{\boldsymbol\phi}(t, t_0, {\bf x}_0) - {\boldsymbol\phi}_N(t, t_0, {\bf x}_0)\| \le \varepsilon$. Theorems 4, 5, and 6 then apply the continuous-time exponential decay bound directly to the discrete numerical simulator ${\boldsymbol\phi}_N(N\Delta t, t, {\bf x})$ with zero discretization error ($\varepsilon = 0$). When the step size $\Delta t$ lies outside the discrete stability region of the numerical integrator, ${\boldsymbol\phi}_N$ can diverge even though the exact continuous-time flow is exponentially stable.
- **Lean counterexamples** ([`Errata.lean`](Papers/arxiv_2311_11372/Errata.lean)):
  - `Papers.arxiv_2311_11372.erratum1_theorem4_counterexample`
  - `Papers.arxiv_2311_11372.erratum1_theorem5_counterexample`
  - `Papers.arxiv_2311_11372.erratum1_theorem6_counterexample`
  - **Construction**: On `EuclideanSpace ℝ (Fin 1)`, take ${\bf f}(x) = -x$, exact flow ${\boldsymbol\phi}(t, t_0, x_0) = e^{-(t - t_0)} x_0$, $L = 1$, $M = 0$, $r_0 = 1$, $k = 1$, $\lambda = 1$ (verified to satisfy `AssumesExpStableSystem` in `Papers.arxiv_2311_11372.negVecField_assumesExpStableSystem`), $\Delta t = 3$, $N = 1$, $P = I_1$ ($k_E = 1$), $x = 1$, and $y = -1 \in \mathbb{D}_0$. A single RK4 step (`rk4Step_negVecField_three`) gives $\Phi_{\mathrm{RK}}(3, z) = \frac{11}{8} z$, so $\|\Phi_{\mathrm{RK}}(3, x) - \Phi_{\mathrm{RK}}(3, y)\| = \frac{11}{4} = 2.75$, exceeding both Theorem 4's bound $2 e^{-3} < 0.11$ and Theorem 5's bound $\sqrt{\frac{131}{2} e^{-3}} < 2$, while $E[\Phi_{\mathrm{RK}}(3, x)] = \frac{121}{128} > \frac{1}{2} e^{-6} = \frac{k_E}{2} k^2 e^{-2\lambda(N\Delta t)} \|x\|^2$ violates Theorem 6.
- **Amended theorems** ([`ExponentialStability.lean`](Papers/arxiv_2311_11372/ExponentialStability.lean)):
  - `Papers.arxiv_2311_11372.norm_simIterate_sub_le_exp_of_approx` (adding $+ 2\varepsilon$ under `IsExpStableFlowOn` and `IsSimulatorApproximation`) and `Papers.arxiv_2311_11372.norm_simIterate_sub_le_exp` (under discrete simulator decay `IsExpStableSimulatorOn`).
  - `Papers.arxiv_2311_11372.norm_simIterate_rk4Step_sub_le_sqrt_of_approx_along` and `Papers.arxiv_2311_11372.norm_simIterate_rk4Step_sub_le_sqrt_of_approx` (replacing $2 k r_0 e^{-\lambda(N\Delta t)}$ with $2 k r_0 e^{-\lambda(N\Delta t)} + 2\varepsilon$), together with `Papers.arxiv_2311_11372.norm_simIterate_rk4Step_sub_le_sqrt_along` and `Papers.arxiv_2311_11372.norm_simIterate_rk4Step_sub_le_sqrt` (under `IsExpStableSimulatorOn`).
  - `Papers.arxiv_2311_11372.quadraticEnergy_le_of_norm_le_exp` (when the trajectory itself satisfies $\|{\bf z}\| \le k \|{\bf x}\| e^{-\lambda \Delta t}$).

---

### 2. Free Integration Variable $\tau$ in Theorem 6's Energy-Integral Bound

- **Source location**: `conv_Lyp_archiev.tex` (`arXiv:2311.11372v1`), Section 3, Theorem 6 (Eq. `(33)`, lines 594–597).
- **Note**: For the energy integral $V[t, {\bf x}(t)] = \int_t^{t+T} E[{\boldsymbol\phi}_N(\tau, t, {\bf x}(t))]\,d\tau$ (Eq. `(31)`, lines 579–581), Theorem 6 prints the upper bound in Eq. `(33)` as
  $$V[t, {\bf x}(t)] \le T \frac{k_E}{2} k^2 e^{-2\lambda(\tau - t)} \|{\bf x}(t)\|^2,$$
  leaving the dummy integration variable $\tau$ free on the right-hand side. (Example 5, line 613, similarly writes $T E(\tau, 0, x_0)$.) Evaluating the right-hand side at $\tau \in [t, t + T]$ with $\tau > t$ can fall strictly below $V[t, {\bf x}(t)]$.
- **Lean counterexample** ([`Errata.lean`](Papers/arxiv_2311_11372/Errata.lean)):
  - `Papers.arxiv_2311_11372.erratum2_theorem6_integral_counterexample`
  - **Construction**: On `EuclideanSpace ℝ (Fin 1)` with $P = I_1$ ($k_E = 1$), $\psi(s) = e^{-s} x_0$ ($x_0 = 1$, $\|x_0\| = 1$), $k = 1$, $\lambda = 1$, $t = 0$, $T = 1$, and $\tau = t + T = 1 \in [0, 1]$, we have $V[0, x_0] = \int_0^1 \frac{1}{2} e^{-2s}\,ds = \frac{1 - e^{-2}}{4} > \frac{e^{-2}}{2} = T \frac{k_E}{2} k^2 e^{-2\lambda(\tau - t)} \|x_0\|^2$ (since $e^2 > 4 > 3$).
- **Amended theorems** ([`ExponentialStability.lean`](Papers/arxiv_2311_11372/ExponentialStability.lean)):
  - `Papers.arxiv_2311_11372.energyIntegral_le_exp_bound`: integrates $e^{-2\lambda(\tau - t)}$ over $[t, t + T]$ to obtain $V[t, {\bf x}] \le \frac{k_E k^2}{4\lambda}(1 - e^{-2\lambda T}) \|{\bf x}\|^2$.
  - `Papers.arxiv_2311_11372.energyIntegral_le_mul_horizon` and `Papers.arxiv_2311_11372.energyIntegral_simTrajectory_le_mul_horizon`: bound $e^{-2\lambda(\tau - t)} \le 1$ on $[t, t + T]$ to obtain $V[t, {\bf x}] \le T \frac{k_E}{2} k^2 \|{\bf x}\|^2$.

---

### 3. Omitted State-Norm Factor $k r_0 e^{-\lambda T}$ in Theorems 7 and 8

- **Source location**: `conv_Lyp_archiev.tex` (`arXiv:2311.11372v1`), Section 3, Theorem 7 (Eq. `(34)`, lines 618–627, proof lines 628–644) and Theorem 8 (Eq. `(38)`, lines 665–683).
- **Note**: For $E({\bf z}) = \frac{1}{2} {\bf z}^T P {\bf z}$, the gradient is $\nabla E({\bf z}) = P {\bf z}$, so
  $$|E({\bf u}) - E({\bf v})| = \frac{1}{2} |({\bf u} + {\bf v})^T P ({\bf u} - {\bf v})| \le \frac{1}{2} k_E (\|{\bf u}\| + \|{\bf v}\|)\|{\bf u} - {\bf v}\|.$$
  In the proof of Theorem 7 (lines 629–636), $\|\partial E / \partial {\boldsymbol\phi}\|$ is bounded by $k_E$ alone, omitting the norm factor $\|{\boldsymbol\phi}_N\| \le k r_0 e^{-\lambda T}$ and yielding
  $$|E[{\boldsymbol\phi}_N(\tau, t, {\bf x})] - E[{\boldsymbol\phi}_N(\tau, t, {\bf y})]| \le k_E \sqrt{2 k r_0 e^{-\lambda T} a \|{\bf x} - {\bf y}\| + 2 k r_0 e^{-\lambda T} b}$$
  (and the corresponding $\delta$-sampling bound in Theorem 8). This inequality holds whenever $k r_0 e^{-\lambda T} \le 1$, but can fail when $k r_0 e^{-\lambda T} > 1$.
- **Lean counterexample** ([`Errata.lean`](Papers/arxiv_2311_11372/Errata.lean)):
  - `Papers.arxiv_2311_11372.erratum3_theorem7_and_8_counterexample`
  - **Construction**: On `EuclideanSpace ℝ (Fin 1)` with $P = I_1$ ($k_E = 1$), ${\bf f}(x) = -x$ ($L = 1, M = 0$), RK4 step size $\Delta t = 1/100$, $N = 1$ ($T = 1/100$), $r_0 = 10$, $k = 1$, $\lambda = 9/10$ (so $k r_0 e^{-\lambda T} = 10 e^{-9/1000} > 1$, and `IsExpStableSimulatorOn` holds via `negVecField_rk4_isExpStableSimulatorOn_10`), and $x = 10, y = 9 \in \mathbb{D}_0$: $|E(\Phi_{\mathrm{RK}}(x)) - E(\Phi_{\mathrm{RK}}(y))| = \frac{19}{2}\left(\frac{2376119601}{2400000000}\right)^2 > 9$, whereas $k_E \sqrt{2 k r_0 e^{-\lambda T} a \|x - y\| + 2 k r_0 e^{-\lambda T} b} \le 5$.
- **Amended theorems** ([`ExponentialStability.lean`](Papers/arxiv_2311_11372/ExponentialStability.lean) and [`ForwardInvariance.lean`](Papers/arxiv_2311_11372/ForwardInvariance.lean)):
  - `Papers.arxiv_2311_11372.abs_quadraticEnergy_sub_le`: pointwise quadratic energy Lipschitz bound $\frac{1}{2} k_E (\|{\bf u}\| + \|{\bf v}\|)\|{\bf u} - {\bf v}\|$.
  - `Papers.arxiv_2311_11372.abs_quadraticEnergy_simIterate_sub_le_scaled_along`, `Papers.arxiv_2311_11372.abs_quadraticEnergy_simIterate_sub_le_scaled`, `Papers.arxiv_2311_11372.abs_quadraticEnergy_simIterate_sub_delta_le_scaled_along`, and `Papers.arxiv_2311_11372.abs_quadraticEnergy_simIterate_sub_delta_le_scaled`: general local-domain and global multi-step and $\delta$-sampling bounds carrying the prefactor $k_E (k r_0 e^{-\lambda(N\Delta t)})$.
  - `Papers.arxiv_2311_11372.abs_quadraticEnergy_simIterate_sub_le_along`, `Papers.arxiv_2311_11372.abs_quadraticEnergy_simIterate_sub_le`, `Papers.arxiv_2311_11372.abs_quadraticEnergy_simIterate_sub_delta_le_along`, and `Papers.arxiv_2311_11372.abs_quadraticEnergy_simIterate_sub_delta_le`: unscaled bounds matching Eq. `(34)` and Eq. `(38)` under the explicit hypothesis $k r_0 e^{-\lambda(N\Delta t)} \le 1$.

---

### 4. Omitted $k_E$ Factor (and Implicit Domain Inclusion) in Theorem 9, Eq. `(42)`

- **Source location**: `conv_Lyp_archiev.tex` (`arXiv:2311.11372v1`), Section 3, Theorem 9 (`Verification of Forward Invariant`, lines 708–720, Eq. `(42)`, vs. proof Eq. `(47)`, lines 754–756).
- **Note**: In Theorem 9, condition Eq. `(42)` is stated as
  $$\sqrt{2 k r_0 e^{-\lambda T} a \delta + 2 k r_0 e^{-\lambda T} b} \le \gamma,$$
  omitting the maximum-eigenvalue factor $k_E = \lambda_{\max}(P)$ even though the proof retains $k_E$ in Eq. `(47)` at lines 754–756 ($k_E \sqrt{2 k r_0 e^{-\lambda T} a \delta + 2 k r_0 e^{-\lambda T} b}$). In addition, Theorem 9 leaves the domain inclusion ${\mathbb S} \subseteq {\mathbb D}_0$ and the $\delta$-cover property of ${\mathbb S}_\delta \subseteq {\mathbb S}$ implicit. When $k_E > 1$ (even when ${\mathbb S} \subseteq {\mathbb D}_0$, ${\mathbb S}_\delta$ is a genuine finite $\delta$-cover of ${\mathbb S}$, and $k r_0 e^{-\lambda T} < 1$), Eq. `(41)` and Eq. `(42)` can both hold while ${\mathbb S}$ fails to be forward invariant.
- **Lean counterexample** ([`Errata.lean`](Papers/arxiv_2311_11372/Errata.lean)):
  - `Papers.arxiv_2311_11372.erratum4_theorem9_eq42_counterexample`
  - **Construction**: On `EuclideanSpace ℝ (Fin 2)` with ${\bf f}(z_0, z_1) = (-z_0 + 10^{-3} z_1, -z_1)$ ($L = 2, M = 0$), $P = \mathrm{diag}(5 \times 10^9, 200)$ ($k_E = 5 \times 10^9$), $\ell = 1$, $r_0 = 1/5$ (with ${\mathbb S} \subseteq \mathbb{D}_0$ verified), $k = 2$, $\lambda = 9/10$ (so $k r_0 e^{-\lambda T} = \frac{2}{5} e^{-9/1000} < 1$), $\Delta t = 1/100$, $N = 1$, $\delta = 6 \times 10^{-5}$, $\gamma = 8 \times 10^{-3}$, and the 2001-point finite $\delta$-cover ${\mathbb S}_\delta = \{(0, -0.1 + j / 10000) \mid 0 \le j \le 2000\} \subseteq {\mathbb S}$: every sample ${\bf x}_\delta \in {\mathbb S}_\delta$ satisfies $E(\Phi_{\mathrm{RK}}({\bf x}_\delta)) \le 0.992 = \ell - \gamma$ and Eq. `(42)` holds strictly ($\sqrt{2 k r_0 e^{-\lambda T} a \delta + 2 k r_0 e^{-\lambda T} b} \le 0.008 = \gamma$), yet ${\bf z}^* = (1.6 \times 10^{-5}, 0.06) \in {\mathbb S}$ ($E({\bf z}^*) = 1$) maps to $E(\Phi_{\mathrm{RK}}({\bf z}^*)) > 1.028 > 1 = \ell$.
- **Amended theorems** ([`ForwardInvariance.lean`](Papers/arxiv_2311_11372/ForwardInvariance.lean)):
  - `Papers.arxiv_2311_11372.isEnergyForwardInvariant_of_deltaCover_scaled_along` and `Papers.arxiv_2311_11372.isEnergyForwardInvariant_of_deltaCover_scaled`: explicitly assume ${\mathbb S} \subseteq {\mathbb D}_0$, `IsDeltaCover S_delta (energySublevel P ell) δ`, and $k_E (k r_0 e^{-\lambda(N\Delta t)}) \sqrt{2 k r_0 e^{-\lambda(N\Delta t)} a \delta + 2 k r_0 e^{-\lambda(N\Delta t)} b} \le \gamma$.
  - `Papers.arxiv_2311_11372.isEnergyForwardInvariant_of_deltaCover_along` and `Papers.arxiv_2311_11372.isEnergyForwardInvariant_of_deltaCover`: specializations when $k r_0 e^{-\lambda(N\Delta t)} \le 1$ (retaining $k_E$, matching Eq. `(47)`).
  - `Papers.arxiv_2311_11372.isEnergyForwardInvariant_of_deltaCover_of_maxEigenvalue_le_one_along`, `Papers.arxiv_2311_11372.isEnergyForwardInvariant_of_deltaCover_of_maxEigenvalue_le_one`, `Papers.arxiv_2311_11372.algorithm1_sound_unscaled_along`, and `Papers.arxiv_2311_11372.algorithm1_sound_unscaled`: specializations matching Eq. `(42)` verbatim when both $k r_0 e^{-\lambda(N\Delta t)} \le 1$ and $k_E \le 1$ (as in Examples 5–8 where $P = I_1$ and $k_E = 1$).

## Source & Attribution

- **Title**: *Dynamic System Stability Verification Using Numerical Simulator*
- **Author**: Jongrae Kim
- **Source**: <https://arxiv.org/abs/2311.11372> (`arXiv:2311.11372v1`, submitted 19 November 2023)
- **Copyright**: Copyright © 2023 Jongrae Kim, retained under the Creative Commons Attribution 4.0 International license.
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), <https://creativecommons.org/licenses/by/4.0/> (legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Disclaimer of Warranties**: The source work and this adaptation are provided as-is without warranties or representations of any kind, as set forth in Section 5 of the CC BY 4.0 license (<https://creativecommons.org/licenses/by/4.0/legalcode#s5>).
- **Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2311_11372/` and `Papers/arxiv-2311.11372/*.lean`) and accompanying documentation (`README.md`) are an AI-generated formalization adapted from Jongrae Kim's preprint (`arXiv:2311.11372v1`), translating the definitions, theorems, examples, and proofs into Lean 4 and documenting four mathematical discrepancies with formal counterexamples and repaired statements.
- **Non-Endorsement**: No endorsement of this formalization or its adaptations by Jongrae Kim or any affiliated institution is implied.
