# Formalization of `arXiv:2310.13931v1`: Trajectory and Power Design for Aerial CRNs with Colluding Eavesdroppers

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of the mathematical model, convex-analytic surrogate inequalities, alternating optimization subproblems, convergence analysis, and benchmark hierarchy of:

> Hongjiang Lei, Jiacheng Jiang, Haosi Yang, Ki-Hong Park, Imran Shafique Ansari, Gaofeng Pan, and Mohamed-Slim Alouini, **"Trajectory and Power Design for Aerial CRNs with Colluding Eavesdroppers"**, `arXiv:2310.13931v1` (2023).

All definitions and theorems are checked under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), without `sorry` or additional axioms.

## Formalization Notes

The notes below record five mathematical discrepancies identified in the compiled LaTeX source (`double231006.tex`, strictly before `\end{document}`) of `arXiv:2310.13931v1` (*"Trajectory and Power Design for Aerial CRNs with Colluding Eavesdroppers"* by Hongjiang Lei, Jiacheng Jiang, Haosi Yang, Ki-Hong Park, Imran Shafique Ansari, Gaofeng Pan, and Mohamed-Slim Alouini), along with compiling Lean 4 counterexamples on Euclidean network configurations and the amended formulations used in the formalization.

---

### 1. Unstated Separation Assumptions for Ground-to-Ground Links

- **Compiled source location (`arXiv:2310.13931v1`)**: Section II, Eqs. (4), (6), and (14) (`double231006.tex`, lines 350–395 and 469–480).
- **Note**: In line 352, the manuscript states the uncertainty-ball separation assumption $\|\mathbf{q}_S(n) - \hat{\mathbf{w}}_E\| \ge r_E$ for the air-to-ground link from the UAV $S$, but omits the corresponding separation assumptions $\hat{d}_{D_k E_m} > r_{E_m}$ and $\hat{d}_{E_m U_r} > r_{E_m}$ for the ground-to-ground links between cognitive users $D_k$, primary users $U_r$, and eavesdroppers $E_m$. Without these hypotheses:
  1. When $\hat{d}_{D_k E_m} < r_{E_m}$ or $\hat{d}_{E_m U_r} < r_{E_m}$, the true eavesdropper position $\mathbf{w}_{E_m}$ inside the uncertainty ball $\|\mathbf{w}_{E_m} - \hat{\mathbf{w}}_{E_m}\| \le r_{E_m}$ can lie strictly closer to $D_k$ or $U_r$ than $|\hat{d} - r_{E_m}|$ (including at distance $0$), reversing both the distance lower bound $d_{D_k E_m} \ge |\hat{d}_{D_k E_m} - r_{E_m}|$ in Eq. (4) and the worst-case channel/interference upper bounds $\hat{h}_{D_k E_m} \ge h_{D_k E_m}$ in Eq. (6) and $I_r(n) \ge \hat{I}_r(n)$ in Eq. (14).
  2. When $\hat{d}_{D_k E_m} = r_{E_m}$ or $\hat{d}_{E_m U_r} = r_{E_m}$, the denominators $A_{k,m}^\alpha = 0$ and $d_{E_m U_r}^\alpha = 0$ in Eqs. (6), (9), (12), (14), and (17) vanish.
- **Lean counterexample**: `AerialCRN.erratum_missing_eavesdropper_separation` in [WitnessesAndErrata.lean](Papers/arxiv_2310_13931/WitnessesAndErrata.lean) exhibits a Euclidean `NetworkConfig` (`separationCounterConfig`) with $\mathbf{w}_{D_0} = \mathbf{w}_{U_0} = (0, 0)$, $\hat{\mathbf{w}}_{E_0} = (1, 0)$, $r_{E_0} = 3$, and $\mathbf{w}_{E_0} = (1/2, 0)$ inside the uncertainty ball ($\|\hat{\mathbf{w}}_{E_0} - \mathbf{w}_{E_0}\| = 1/2 \le 3$), where $d_{D_0 E_0} = 1/2 < 2 = A_{0,0}$, $\hat{h}_{D_0 E_0} < h_{D_0 E_0}$, and $I_0(0) < \hat{I}_0(0)$.
- **Formalized statement**: `AerialCRN.NetworkAssumptions` in [NetworkModel.lean](Papers/arxiv_2310_13931/NetworkModel.lean) includes explicit separation fields `cogEavesDist_gt_radius` ($\hat{d}_{D_k E_m} > r_{E_m}$) and `primEavesDist_gt_radius` ($\hat{d}_{E_m U_r} > r_{E_m}$).

---

### 2. Extraneous Outer Logarithm in the First Line of Eq. (12)

- **Compiled source location (`arXiv:2310.13931v1`)**: Section II, Eq. (12) (`\label{RSEC1}`, `double231006.tex`, lines 454–455).
- **Note**: Line 454 writes
  $$R_{\sec}(n) = \left[\log_2\left(R_S^{\mathbf{L}}(n) - R_E(n)\right)\right]^+,$$
  applying an extraneous outer $\log_2$ to the rate difference $R_S^{\mathbf{L}}(n) - R_E(n)$, whereas line 455 of the same displayed equation writes the intended log-ratio expression
  $$\left[\log_2\left(\frac{1 + \sum_{k=1}^K \frac{P_S(n) h_{SD_k}(n)}{\beta_0 P_E \sum_{m=1}^M A_{k,m}^{-\alpha} + \sigma^2}}{1 + \sum_{m=1}^M \frac{P_S(n) \hat{h}_{SE_m}(n)}{\sigma^2}}\right)\right]^+ = \left[R_S^{\mathbf{L}}(n) - R_E(n)\right]^+.$$
  Whenever $R_S^{\mathbf{L}}(n) - R_E(n) = 1$, line 454 evaluates to $[\log_2 1]^+ = 0$, whereas line 455 evaluates to $[1]^+ = 1$.
- **Lean counterexample**: `AerialCRN.erratum_rsec1_outer_log2` in [WitnessesAndErrata.lean](Papers/arxiv_2310_13931/WitnessesAndErrata.lean) constructs a configuration (`rsec1CounterConfig`) satisfying all `NetworkAssumptions` at $P_S(0) = 5/3$ where $R_S^{\mathbf{L}}(0) - R_E(0) = 1$, proving that line 454 evaluates to `0` while `secrecyRate` (line 455) evaluates to `1`.
- **Formalized statement**: `AerialCRN.secrecyRate` in [NetworkModel.lean](Papers/arxiv_2310_13931/NetworkModel.lean) uses `[R_S^L(n) - R_E(n)]^+`, proven equal to line 455 in `AerialCRN.secrecyRate_eq_max_logb_div` ([ExpectationBounds.lean](Papers/arxiv_2310_13931/ExpectationBounds.lean)).

---

### 3. Slot-Index Typo in the Terminal Waypoint Constraint Eq. (16e)

- **Compiled source location (`arXiv:2310.13931v1`)**: Section III, Eq. (16e) (`\label{P1e}`, `double231006.tex`, line 500).
- **Note**: Line 500 writes the initial and terminal UAV position constraints as $\mathbf{q}_S(0) = \mathbf{q}_S^{\mathbf{I}},\ \mathbf{q}_S(n) = \mathbf{q}_S^{\mathbf{F}}$ using the running slot index $n$ rather than the terminal index $N$. Under a literal universal interpretation $\forall n \in \{1, \dots, N\},\ \mathbf{q}_S(n) = \mathbf{q}_S^{\mathbf{F}}$, the first-slot speed constraint $\|\mathbf{q}_S(1) - \mathbf{q}_S(0)\| \le V_S^{\max} \delta_t$ forces $\|\mathbf{q}_S^{\mathbf{F}} - \mathbf{q}_S^{\mathbf{I}}\| \le V_S^{\max} \delta_t$, rendering the trajectory set empty on configurations such as Table III Scenario 1 where $\|\mathbf{q}_S^{\mathbf{F}} - \mathbf{q}_S^{\mathbf{I}}\| = 400\text{ m} > 60\text{ m} = V_S^{\max}\delta_t$.
- **Lean counterexample**: `AerialCRN.erratum_terminal_slot_index` in [WitnessesAndErrata.lean](Papers/arxiv_2310_13931/WitnessesAndErrata.lean) proves that no 10-slot trajectory on `tableIIIScenario1Config` satisfies $\forall n,\ \mathbf{q}_S(n) = \mathbf{q}_S^{\mathbf{F}}$ together with the initial and speed constraints, while `tableIIIScenario1Trajectory` satisfies the terminal boundary condition $\mathbf{q}_S(N) = \mathbf{q}_S^{\mathbf{F}}$.
- **Formalized statement**: `AerialCRN.IsTrajectoryFeasible` in [PowerSubproblem.lean](Papers/arxiv_2310_13931/PowerSubproblem.lean) enforces `q.pos (Fin.last N) = cfg.finalPos`.

---

### 4. Quadratic Gradient Evaluation Point, Location Variable, and Slack Positivity Guards in Subproblem $\mathcal{P}_{2.2}$

- **Compiled source location (`arXiv:2310.13931v1`)**: Section IV-B, Eqs. (24), (26), (27e), and (27f) (`double231006.tex`, lines 611–643).
- **Discrepancies**:
  1. **Gradient evaluated at $\mathbf{q}_S(n)$ instead of $\mathbf{q}_S^{(l)}(n)$**: Eqs. (24), (26), (27e), and (27f) write the inner-product linearization term as $2(\mathbf{q}_S(n) - \mathbf{w})^T(\mathbf{q}_S(n) - \mathbf{q}_S^{(l)}(n))$ instead of $2(\mathbf{q}_S^{(l)}(n) - \mathbf{w})^T(\mathbf{q}_S(n) - \mathbf{q}_S^{(l)}(n))$. Because
     $$\|\mathbf{q}_S^{(l)} - \mathbf{w}\|^2 + 2(\mathbf{q}_S - \mathbf{w})^T(\mathbf{q}_S - \mathbf{q}_S^{(l)}) = \|\mathbf{q}_S - \mathbf{w}\|^2 + \|\mathbf{q}_S - \mathbf{q}_S^{(l)}\|^2 \ge \|\mathbf{q}_S - \mathbf{w}\|^2,$$
     the written formula is a quadratic **upper** bound rather than a lower bound whenever $\mathbf{q}_S(n) \neq \mathbf{q}_S^{(l)}(n)$, and is strictly convex (non-concave) in $\mathbf{q}_S(n)$.
  2. **Exact vs. estimated eavesdropper location**: Eqs. (24) and (27e) write $\mathbf{w}_{E_m}$ instead of the known estimated center $\hat{\mathbf{w}}_{E_m}$ from Eq. (23).
  3. **Omitted strict positivity guards on slack denominators**: Eqs. (27a)–(27g) omit $0 < \tilde{\xi}_m(n)$ and $0 < \tilde{d}_{SU_r}(n) + H^2$; without these guards, large steps allow negative slack denominators where reciprocal monotonicity reverses.
- **Lean counterexamples**:
  - `AerialCRN.erratum_p22_quadratic_gradient_and_convexity` in [WitnessesAndErrata.lean](Papers/arxiv_2310_13931/WitnessesAndErrata.lean) proves the algebraic identity showing the written quadratic expression equals $\|\mathbf{q}_S - \mathbf{w}\|^2 + \|\mathbf{q}_S - \mathbf{q}_S^{(l)}\|^2$ and violates midpoint concavity on `PlanarPoint`.
  - `AerialCRN.erratum_p22_unguarded_slack` in [WitnessesAndErrata.lean](Papers/arxiv_2310_13931/WitnessesAndErrata.lean) shows that admitting $\tilde{\xi}_0(0) = -2/3 \le \text{eavesSlackSurrogate}$ causes `trajSubTaylorRate` to strictly exceed `trajSubSecrecyRate`.
- **Formalized statement**: `AerialCRN.eavesSlackSurrogate`, `AerialCRN.primSlackSurrogate`, and `AerialCRN.IsP22Feasible` in [TrajectorySubproblem.lean](Papers/arxiv_2310_13931/TrajectorySubproblem.lean) evaluate gradients at $\mathbf{q}_S^{(l)}(n)$, use $\hat{\mathbf{w}}_{E_m}$, and enforce $0 < \tilde{\xi}_m(n)$ and $0 < \tilde{d}_{SU_r}(n) + H^2$, yielding `trajSubTaylorRate_le`, `isP21Feasible_of_isP22Feasible`, and `convex_p22FeasibleSet`.

---

### 5. Scope of $[x]^+$ Operator Removal for Fixed-Power Subproblem $\mathcal{P}_{2.1}$

- **Compiled source location (`arXiv:2310.13931v1`)**: Section IV (`\label{sec:ProposedAlgorithm1}`, `double231006.tex`, lines 523–525) and Subsection IV-B, Eq. (20) (`\label{P20a}`–`\label{P20d}`, lines 568–576).
- **Note**: Section IV notes that removing $[x]^+$ from $R_{\sec}(n)$ preserves the optimal value of $\mathcal{P}_1$ because transmit power can be set to zero on any slot with negative secrecy rate, and then drops $[x]^+$ in both $\mathcal{P}_{1.1}$ (optimizing $\mathbf{P}$) and $\mathcal{P}_{2.1}$ (optimizing $\mathbf{Q}$ for **fixed** $\mathbf{P}$). While the equivalence holds for $\mathcal{P}_1$ and $\mathcal{P}_{1.1}$ (where $\mathbf{P}$ varies), for fixed $\mathbf{P}$ in $\mathcal{P}_{2.1}$ one cannot zero negative-rate slots: a pair $(\mathbf{P}, \mathbf{Q})$ feasible for $\mathcal{P}_1$ with positive SEE can fail $\mathcal{P}_{2.1}$ feasibility (and achieve strictly lower unclipped average rate) when mandatory flight toward $\mathbf{q}_S^{\mathbf{F}}$ traverses a region with negative slot secrecy rate. (Algorithm 1 remains valid because Step 1 outputs $\mathbf{P}^{(l+1)}$ with non-negative slot secrecy rates at $\mathbf{Q}^{(l)}$ via `zeroNegSlots`, and Step 2 only requires $R_{\sec}^3(n) \le R_{\sec}(n)$ at $\mathbf{Q}^{(l+1)}$.)
- **Lean counterexample**: `AerialCRN.erratum_p21_plus_removal_fixed_power` in [WitnessesAndErrata.lean](Papers/arxiv_2310_13931/WitnessesAndErrata.lean) exhibits a valid network (`p21CounterConfig`) and fixed power `P` such that `(P, q)` is feasible for $\mathcal{P}_1$ (`IsP1Feasible`), yet no trajectory `q'` is feasible for $\mathcal{P}_{2.1}$ (`¬ ∃ q', IsP21Feasible p21CounterConfig P q'`).
- **Formalized statement**: `AerialCRN.p1_plus_removal_equiv` in [PowerSubproblem.lean](Papers/arxiv_2310_13931/PowerSubproblem.lean) establishes exact $[x]^+$ removal equivalence between $\mathcal{P}_1$ and $\mathcal{P}_{1.1}$ via `zeroNegSlots`, and `AerialCRN.IsPowerUpdateStep` in [AlgorithmConvergence.lean](Papers/arxiv_2310_13931/AlgorithmConvergence.lean) explicitly applies `zeroNegSlots` after solving $\mathcal{P}_{1.2}$.

## Source & Attribution

- **Title**: Trajectory and Power Design for Aerial CRNs with Colluding Eavesdroppers
- **Authors**: Hongjiang Lei, Jiacheng Jiang, Haosi Yang, Ki-Hong Park, Imran Shafique Ansari, Gaofeng Pan, and Mohamed-Slim Alouini
- **Copyright**: Copyright © 2023 the author(s), retained under the Creative Commons Attribution 4.0 International License
- **Source**: [https://arxiv.org/abs/2310.13931](https://arxiv.org/abs/2310.13931) (`arXiv:2310.13931v1`, submitted 2023-10-21)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (full legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: Pursuant to Section 5 of the CC BY 4.0 license ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)), the source preprint and this adapted formalization are provided on an "as-is" basis without warranties or conditions of any kind, either express or implied.
- **Modifications / Adaptation Notice**: This Lean 4 formalization and the accompanying documentation (`Papers/arxiv_2310_13931/`, `Papers/arxiv_2310_13931/*.lean`, and `README.md`) are an AI-generated adaptation in which the mathematical definitions, claims, and proofs of `arXiv:2310.13931v1` have been translated and machine-checked in Lean 4 (including explicit separation and positivity guards and repaired quadratic Taylor surrogates documented in `## Formalization Notes`). No endorsement by, sponsorship from, or affiliation with the original authors or copyright holders is implied.

## Scope and Verification Boundary

- **Formalized mathematical content**:
  - **Section II (System Model & Expectation Bounds)**: 2D Euclidean ground and UAV coordinates, air-to-ground line-of-sight (LoS) path loss, ground-to-ground quasi-static Rayleigh fading with unit-mean exponential variables, bounded eavesdropper location uncertainty balls, coordinated multi-point (CoMP) maximal ratio combining (MRC) legitimate rate and its Jensen lower bound $R_S^{\mathbf{L}}(n)$, worst-case colluding full-duplex eavesdropper rate $R_E(n)$ with inter-eavesdropper interference cancellation, secrecy rate $R_{\sec}(n)$, secrecy energy efficiency (SEE) $\mu$, and worst-case primary-user interference $I_r(n)$.
  - **Section III (Problem Formulation $\mathcal{P}_1$)**: Joint optimization of UAV trajectory $\mathbf{Q}$ and slot transmit power $\mathbf{P}$ subject to SEE threshold $\Psi$, peak power $P_S^{\max}$, average interference temperature thresholds $\Gamma_r$, initial/final boundary positions, and per-slot speed limits.
  - **Section IV (Proposed Alternating BCD/SCA Algorithm)**:
    - Exact equivalence between $\mathcal{P}_1$ (with $[x]^+$) and the fixed-trajectory power subproblem $\mathcal{P}_{1.1}$ (without $[x]^+$) via zeroing negative-secrecy-rate slots (`AerialCRN.zeroNegSlots`), and concavity/feasibility-preservation of the first-order Taylor power subproblem $\mathcal{P}_{1.2}$.
    - Fixed-power trajectory subproblem $\mathcal{P}_{2.1}$ and its repaired convex SCA surrogate $\mathcal{P}_{2.2}$ (incorporating exact expansion-point gradients $\mathbf{q}_S^{(l)}(n)$, estimated eavesdropper positions $\hat{\mathbf{w}}_{E_m}$, and positive slack denominator guards), proving global secrecy-rate lower bounding, feasibility transfer $\mathcal{P}_{2.2} \Rightarrow \mathcal{P}_{2.1}$, iterate self-feasibility, and joint convexity.
    - Monotonic objective improvement, persistent $\mathcal{P}_1$-feasibility, uniform upper boundedness, convergence of the objective sequence, finite-step $\varepsilon$-stopping termination, iteration-count bounds, and interior-point problem dimensions $\phi = 2N + R + 1$ and $\psi = NK + NM + NR + N + R + 5$ for Algorithm 1.
  - **Section V (Simulation Setup & Benchmark Hierarchy)**: Exact parameter instantiation of Table III (Scenario 1) with trajectory feasibility, non-degenerate multi-user positive-secrecy-rate witnesses for $\mathcal{P}_1$ and Algorithm 1, and formal dominance inequalities relating Fixed Power Fixed Trajectory (FPFT), Fixed Power Optimized Trajectory (FPOT), Optimized Power Fixed Trajectory (OPFT), Algorithm 1 iterates, and Joint Optimization.
- **Boundary of formalization**: Each alternating step of Algorithm 1 is modeled relationally (`AerialCRN.IsPowerUpdateStep`, `AerialCRN.IsTrajectoryUpdateStep`, `AerialCRN.IsAlgorithm1Step`) as any feasible subproblem update achieving objective value at least that of the previous iterate; numerical interior-point solver execution and the simulation plots in Figs. 2–7 are not executed numerically.

## Module Overview

| Module | Source Coverage | Key Declarations |
|:--- |:--- |:--- |
| [ConvexityAndJensen.lean](Papers/arxiv_2310_13931/ConvexityAndJensen.lean) | Jensen & Taylor inequalities (Sections II, IV-A, IV-B) | `convexOn_logb_one_add_sum_div`, `convexOn_logb_one_add_sum_linear_div`, `logb_one_add_sum_div_taylor_le`, `logb_one_add_mul_le_taylor`, `eavesdropper_ball_sq_taylor_le`, `concaveOn_eavesdropper_ball_surrogate` |
| [NetworkModel.lean](Papers/arxiv_2310_13931/NetworkModel.lean) | Section II channel, rate, SEE, and interference definitions | `PlanarPoint`, `NetworkConfig`, `NetworkAssumptions`, `Trajectory`, `PowerAllocation`, `legitRateLower`, `eavesRate`, `secrecyRate`, `avgSecrecyRate`, `secrecyEnergyEfficiency`, `worstPrimInterference` |
| [ExpectationBounds.lean](Papers/arxiv_2310_13931/ExpectationBounds.lean) | Section II stochastic & worst-case bounds (`\label{rateS2}`–`\label{IRconstraint}`) | `legitRateLower_le_expectedLegitRate`, `legitRateLower_le_trueExpectedLegitRate`, `eavesRateWithInterference_le_eavesRate`, `secrecyRate_eq_max_logb_div`, `expectedPrimInterference_le_worstPrimInterference`, `avg_expectedPrimInterference_le_threshold` |
| [PowerSubproblem.lean](Papers/arxiv_2310_13931/PowerSubproblem.lean) | Section III ($\mathcal{P}_1$) & Section IV-A ($\mathcal{P}_{1.1}, \mathcal{P}_{1.2}$) | `IsTrajectoryFeasible`, `IsP1Feasible`, `zeroNegSlots`, `p1_plus_removal_equiv`, `powerSubTaylorRate`, `IsP12Feasible`, `isP11Feasible_of_isP12Feasible_of_pos_obj`, `concaveOn_powerSubTaylorRate_sum`, `convex_p12FeasibleSet` |
| [TrajectorySubproblem.lean](Papers/arxiv_2310_13931/TrajectorySubproblem.lean) | Section IV-B trajectory subproblems ($\mathcal{P}_{2.1}, \mathcal{P}_{2.2}$) | `trajSubSecrecyRate`, `IsP21Feasible`, `trajSubTaylorRate`, `eavesSlackSurrogate`, `primSlackSurrogate`, `IsP22Feasible`, `trajSubTaylorRate_le`, `isP22Feasible_self`, `isP21Feasible_of_isP22Feasible`, `convex_p22FeasibleSet` |
| [AlgorithmConvergence.lean](Papers/arxiv_2310_13931/AlgorithmConvergence.lean) | Section IV-C Algorithm 1 & Section V benchmarks | `IsPowerUpdateStep`, `IsTrajectoryUpdateStep`, `IsAlgorithm1Step`, `powerUpdateStep_mono`, `trajectoryUpdateStep_mono`, `algorithm1Step_mono`, `algorithm1_converges`, `algorithm1_terminates`, `powerSubproblemDim`, `trajSubproblemDim`, `benchmark_domination` |
| [WitnessesAndErrata.lean](Papers/arxiv_2310_13931/WitnessesAndErrata.lean) | Table III Scenario 1, intended-domain witnesses, & counterexamples | `tableIIIScenario1Config`, `tableIIIScenario1Trajectory_feasible`, `witnessPair₀_feasible`, `witnessAlgorithm1Step_strict`, `witness_positive_optimal_rates`, `erratum_*` |
| [Papers/arxiv_2310_13931/](Papers/arxiv_2310_13931/) | Top-level library entry point | Re-exports all seven modules |
