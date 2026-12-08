# Formalization of `arXiv:2303.03351`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Viktoriya Nikitina, Sergejs Rogovs, and Matthias Gerdts, *"Piecewise linear value function approximations in nonlinear dynamic scheduling problems with VTOLs"* (`arXiv:2303.03351`, `2023-03-06`).

## Formalization Notes

The notes below record minor mathematical discrepancies identified in `manuscript.tex` (`arXiv:2303.03351`, `2023-03-06`) during formalization, together with the amended formulations used in `Papers/arxiv_2303_03351/` and explicit Lean 4 counterexamples in `Papers/arxiv_2303_03351/ErrataCounterexamples.lean`.

### 1. Omitted Time Derivative and Time Argument in the Eikonal Equation (`manuscript.tex:380-385`)

- **Source statement**: The unnumbered Eikonal equation display at the end of Section 3 (`manuscript.tex:380-385`) writes
  $$\|\nabla V_h(x_i)\| = 1 \quad \text{for } x_i \in \Omega_S(t), \; t \in \mathbb{R}_{t \geq 0}, \qquad V_h(x_i) = 0 \quad \text{for } x \in \partial \Omega_T, \; t \in \mathbb{R}_{t \geq 0},$$
  omitting both the time argument $t$ in $V_h(t, x)$ and the partial time derivative $-\partial_t V_h(t, x)$ arising from the time-augmented HJB equation (Section 2, Remark 1).
- **Mathematical issue**: When the obstacle domain $\Omega_O(t)$ moves with time, the shortest-path value function $V_h(t, x)$ depends explicitly on the departure time $t$ and satisfies the evolutionary Eikonal equation
  $$-\partial_t V_h(t, x) + \|\nabla_x V_h(t, x)\| = 1 \quad \text{for } x \in \Omega_S(t),$$
  reducing to the static Eikonal equation $\|\nabla_x V_h(x)\| = 1$ only after $t \geq t^\star$ when the environment becomes stationary.
- **Formalization & counterexample**:
  - Amended in `VTOLProblem.lean` (`vtol_evolutionaryEikonal_of_hasGradientAt` and `vtol_staticEikonal_of_timeIndep`) and `VTOLBoundaries.lean` (`vtolValueFun_eq_zero_of_mem_target`).
  - Explicitly refuted in `ErrataCounterexamples.lean` (`errata1_evolutionaryEikonal_counterexample`), which constructs a well-posed, globally partitioned `VTOLFleet 2 1 1` (`tStar = 4`, vanishing annular shell obstacle $\{ y \mid 3/2 < \|y\| < 5/2 \}$ before $t = 2$) where directly on `vtolValueFun fleet`, $V_h(0, x_0) = 7/2 \neq 2 = V_h(4, x_0)$, $V_h(t, x) = 7/2 - t$ on $(-1/4, 1/4) \times B(x_0, 1/4)$, and at $(0, x_0)$ with $x_0 \in \Omega_S(0)$, $\partial_t V_h(0, x_0) = -1 \neq 0$, $\nabla_x V_h(0, x_0) = 0$, $-\partial_t V_h(0, x_0) + \|\nabla_x V_h(0, x_0)\| = 1$, and $\|\nabla_x V_h(0, x_0)\| = 0 \neq 1$.

### 2. Unclamped Kružkov Iteration on Obstacle and Target Boundaries (`manuscript.tex:446-456`)

- **Source statement**: The iterative Kružkov update (`manuscript.tex:446-448`) is written uniformly for all $(t_k, x)$ as
  $$v_h^{m+1}(t_k, x) := \sup_{u \in U} \{ \exp(-c(x, u)) v_h^m(t_{k+1}, f(x, u)) \} \quad \text{for } k, m \in \mathbb{N}_0,$$
  with $c(x, u) = 0$ outside $\Omega_S(t_k)$ (`manuscript.tex:415`) and initial guess $v_h^0(t_k, x) = \mathbf{1}_{\Omega_T}(x)$ (`manuscript.tex:450-456`), without clamping $v_h^{m+1}(t_k, x) = 1$ on $\Omega_T$ and $v_h^{m+1}(t_k, x) = 0$ on $(\mathbb{R}^{n_x} \setminus \Omega) \cup \Omega_O(t_k)$.
- **Mathematical issue**: Because $c(x, u) = 0$ when $x \notin \Omega_S(t_k)$, a single unclamped iteration from $v_h^0$ allows an obstacle point $x \in \Omega_O(t_k)$ within one step of $\Omega_T$ to jump from $0$ to $\exp(0) \cdot 1 = 1$, while a target point $x \in \Omega_T$ whose one-step Euler images all leave $\Omega_T$ drops from $1$ to $0$.
- **Formalization & counterexample**:
  - Amended in `KruzhkovSolver.lean` (`vtolKruzhkovStepFun`, `vtolKruzhkovVal_eq_threeBranch`), enforcing the three-branch boundary clamping (`1` on $\Omega_T$, `0` outside $\Omega_S(t_k) \cup \Omega_T$, and the Bellman supremum on $\Omega_S(t_k)$).
  - Explicitly refuted in `ErrataCounterexamples.lean` (`vtolUnclampedKruzhkovStep`, `errata2_unclampedKruzhkov_counterexample`), which constructs a well-posed, globally partitioned `VTOLFleet 2 1 1` with $\Omega_T = \overline{B}(0, 1/4)$ and $\Omega_O = B((-1, 0), 1/4)$ where one unclamped step assigns $1 > 0$ at $(-1, 0)$ and $0 < 1$ at $(0, 0)$, whereas `vtolKruzhkovStepFun` and `vtolKruzhkovVal` preserve $0$ and $1$.

### 3. Off-by-One Periodic Grid Index Wraparound (`manuscript.tex:466-471`)

- **Source statement**: In Case 1 (`manuscript.tex:466-471`), for a periodic environment with global period $T = K h$, the recurrence is indexed over $k = 0, \dots, K$ with wraparound
  $$v_h^{m+1}(t_K, x) = \sup_{u \in U} \{ \exp(-c(x, u)) v_h^m(t_0, f(x, u)) \}.$$
- **Mathematical issue**: Since $t_K = t_0 + K h = t_0 + T$, the state at $t_K$ already coincides by $T$-periodicity with $t_0$ and transitions to $t_{K+1} = t_1 + T \equiv t_1$, not $t_0$. Wrapping $t_K \mapsto t_0$ creates a cycle of $K + 1$ steps (period $(K + 1)h = T + h$) rather than $K$ steps (period $K h = T$).
- **Formalization & counterexample**:
  - Amended in `KruzhkovSolver.lean` (`vtolKruzhkovPeriodicOp`, `vtolKruzhkovPeriodicVal_eq_kruzhkovVal`), indexing the cycle over `Fin K` (`k = 0, ..., K - 1`) with wraparound `(k + 1) mod K`.
  - Explicitly refuted in `ErrataCounterexamples.lean` (`errata3_periodicIndex_counterexample`), which constructs a $2$-periodic `VTOLFleet 2 1 1` ($T = 2, h = 1, K = 2$) where the `Fin 3` ($k = 0, 1, 2$ with $t_2 \mapsto t_0$) wrap yields $\leq e^{-3} < e^{-2}$ at $(2, (9/4, 0))$, whereas the `Fin 2` reduction recovers the exact value $e^{-2}$.

## Source & Attribution

- **Title**: *Piecewise linear value function approximations in nonlinear dynamic scheduling problems with VTOLs*
- **Author(s)**: Viktoriya Nikitina, Sergejs Rogovs, Matthias Gerdts
- **Copyright**: Copyright © 2023 Viktoriya Nikitina, Sergejs Rogovs, Matthias Gerdts (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.03351 (`arXiv:2303.03351v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope & Architecture

All declarations in `Papers/arxiv_2303_03351/` are isolated inside `namespace Papers.arxiv_2303_03351`, exported via `Papers/arxiv_2303_03351/`, and proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external axioms:

1. **`Papers.arxiv_2303_03351.OptimalControlHJB`** (Section 2, `manuscript.tex:111-242`):
   - Continuous-time infinite-horizon discounted optimal control (`ctsOCPObjective`, `ctsOCPValueFun`, `IsFeedbackLawAt`), Dynamic Programming Principle (`ctsOCPValueFun_dpp`), classical $C^1$ HJB equation (`ctsOCPValueFun_hjb`, `ctsOCPValueFun_hjb_of_isCompact`), viscosity subsolution and supersolution characterizations (`ctsOCPValueFun_isViscositySubsol`, `ctsOCPValueFun_isViscositySupersol`), and smooth feedback verification (`feedbackLaw_optimal_of_smooth_hjb`).
   - Discrete-time discounted optimal control (`discreteOCPObjective`, `discreteOCPValueFun`, `discreteBellmanOp`, `discreteBellmanIter`), strict contraction for `0 ≤ β < 1` (`discreteBellmanOp_contracting`), discrete Bellman fixed-point characterization (`discreteOCPValueFun_eq_bellman`), geometric convergence (`tendsto_discreteBellmanIter`), non-uniqueness at `β = 1` (`beta_one_bellman_nonunique`), and non-autonomous time augmentation (`ctsTimeAugTraj_iff`, `ctsTimeAugValueFun_eq`, `discreteTimeAugValueFun_eq`).
   - Explicit Euler discretization on equidistant grids (`eulerDynamics`, `eulerStageCost`, `eulerDiscount`, `euler_discreteOCPObjective_eq`, `eulerDynamics_finDiff`) and joint non-vacuity witness (`optimalControlHJB_witness`).
2. **`Papers.arxiv_2303_03351.VTOLProblem`** (Section 3, `manuscript.tex:243-387`):
   - Multi-VTOL time-dependent obstacle, target, and free-space domain (`VTOLFleet`, `IsPartitionedAt`, `IsStaticAfterTStar`, `IsWellPosed`), state-dependent velocity set and polar/spherical parametrizations (`vtolControlSet`, `vtolControlSet_polar_eq`, `vtolControlSet_spherical_eq`), lower-level shortest-path optimal control and state-space value function (`IsVTOLPathAdmissible`, `vtolPathLength`, `vtolShortestPathLen`, `vtolValueFun`, `vtolFlightDuration`), equivalence with time-augmented continuous OCP (`vtolShortestPathLen_eq_nonautonomousCtsValueFun`, `vtolShortestPathLen_eq_vtolValueFun`), upper-level disjunctive scheduling (`IsVTOLScheduleFeasible`, `vtolScheduleObj`, `vtolSchedule_disjoint_flights`, `vtolSchedule_sorted_chain`), genuine evolutionary and static Eikonal PDEs on `vtolValueFun` (`vtol_evolutionaryEikonal_of_hasGradientAt`, `vtol_staticEikonal_of_timeIndep`), and concrete 2-VTOL witness (`twoVTOL_oneObstacle_wellPosed`).
3. **`Papers.arxiv_2303_03351.VTOLBoundaries`** (Section 3 supplemental):
   - Terminal-time static bound `tStar` (`VTOLFleet.IsLastArrivalBeforeTStar`), target boundary vanishing (`vtolValueFun_eq_zero_of_mem_target`, `vtolShortestPathLen_eq_zero_of_mem_target`), finite-time reachability extension for Assumption 1 (`IsVTOLFiniteTimeReachable`, `isVTOLPathAdmissible_of_finiteTimeReachable`), and time-shift invariance justifying $t_{\min} = 0$ (`VTOLFleet.shiftTime`, `shiftTime_vtolShortestPathLen`, `shiftTime_isVTOLScheduleFeasible_iff`, `shiftTime_vtolScheduleObj`).
4. **`Papers.arxiv_2303_03351.KruzhkovSolver`** (Section 4.1, `manuscript.tex:397-483`):
   - Discrete Euler reach-avoid shortest-path dynamic programming (`vtolEulerStep`, `vtolDiscreteCost`, `vtolReachCost`), exponential Kružkov transformation (`vtolKruzhkovStepFun`, `vtolKruzhkovOp`, `vtolKruzhkovVal`, `vtolKruzhkovIter`), strict contraction and geometric convergence in $\ell^\infty$, exact correspondence `vtolKruzhkovVal = exp (-vtolReachCost)` (`vtolKruzhkovVal_eq_kruzhkovTransform_reachCost`, `invKruzhkov_vtolKruzhkovVal_eq_reachCost`), periodic $K$-cycle reduction (`vtolKruzhkovPeriodicVal_eq_kruzhkovVal`), static-after-$t^\star$ reduction (`vtolKruzhkovStaticVal_eq_kruzhkovVal`), and concrete witnesses.
5. **`Papers.arxiv_2303_03351.SchedulingMILP`** (Section 4.2, `manuscript.tex:484-490, 533-664`):
   - Exact equivalence between the bilevel scheduling problem and the single-level big-M MINLP (`vtolBigMConstraintSet`, `isClosed_exists_vtolBigMConstraintSet`, `isVTOLScheduleFeasible_iff_isMinlpFeasible`, `vtolScheduleObj_eq_pwlLinearObj`), 1D grid subdivisions and convex-combination piecewise linear envelopes (`IsVTOLEnvelopeMILP`, `isVTOLEnvelopeMILP_threeCase_iff`), MILP relaxation soundness and compactness minimum attainment (`IsVTOLMilpRelaxFeasible`, `IsVTOLMilpRelaxOptimal`, `exists_optimal_vtolMilpRelax`, `sInf_vtolMilpObjSet_le_sInf_minlpObjSet`, `abs_vtolScheduleObj_sub_milp_le`), end-to-end Algorithm 1 adaptive refinement finite termination and `Ensure` guarantees (`IsVTOLRefinementStep`, `IsVTOLOptimalRefinementStep`, `vtolRefinement_not_infinite`, `vtolAlgorithm1_terminates_and_ensures`, `vtolRefinement_ensure_bounds`), and a non-constant moving-obstacle 2-VTOL witness (`vtolSchedulingMILP_witness`).
6. **`Papers.arxiv_2303_03351.ForwardTrajectory`** (Section 4.3, `manuscript.tex:666-679`):
   - Grid round-up arrival times (`vtolGridRoundUpIdx`, `vtolGridRoundUpTime`), forward optimal trajectory recursion (`vtolForwardTrajectory`), feedback optimality equivalence with Bellman and Kružkov value functions (`isVTOLOptimalFeedbackControl_iff_bellman`, `isVTOLOptimalFeedbackControl_iff_kruzhkov`), stopping characterization on `target` (`vtolTrajectory_stopping_iff`), and existence of optimal feedback controls and trajectories (`exists_optimal_vtolForwardTrajectory`).
7. **`Papers.arxiv_2303_03351.PeriodicScenario`** (Section 5, `manuscript.tex:680-784`):
   - Formalization of the $N = 8$ VTOL, $P = 4$ rotating-obstacle periodic benchmark geometry (`scenarioFleet`, `scenarioFleet_isPartitionedAt`, `scenarioFleet_initPos_mem_freeSpace`), $80\text{s}$ periodicity and $20\text{s}$ cyclic obstacle exchange under $90^\circ$ rotation (`scenarioFleet_rot90_obstacleCenter`, `scenarioFleet_shortestPathLen_period20`, `scenarioFleet_shortestPathLen_all_eq`), and penalty-parameter $\alpha$-monotonicity comparative statics (`vtolScheduleObj_alpha_monotone`). Note: floating-point solver runtimes, commercial solver comparisons (CPLEX/Gurobi), and empirical CPU timing tables in Section 5 are experimental measurements rather than mathematical theorems and are out of scope.
8. **`Papers.arxiv_2303_03351.ErrataCounterexamples`**:
   - Formal counterexamples on well-posed `VTOLFleet 2 1 1` configurations backing all three items in `## Formalization Notes`.

### Shared `PaperLib` Modules

Reusable, paper-independent dynamic programming and piecewise linear foundations extracted during this formalization:
- `PaperLib.Optimization.DynamicProgramming.DiscreteBellman`
- `PaperLib.Optimization.DynamicProgramming.KruzhkovTransform`
- `PaperLib.Optimization.DynamicProgramming.ContinuousHJB`
- `PaperLib.Optimization.DynamicProgramming.EvolutionaryEikonal`
- `PaperLib.Optimization.PiecewiseLinear.ConvexCombination`
- `PaperLib.Optimization.PiecewiseLinear.AdaptiveRefinement`
