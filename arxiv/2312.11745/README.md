# Adaptive Multi-Stage Multi-Scenario Multi-Objective Optimization under Deep Uncertainty

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Babooshka Shavazipour and Theodor J. Stewart, *"A novel multi-stage multi-scenario multi-objective optimisation framework for adaptive robust decision-making under deep uncertainty"* (`arXiv:2312.11745`).

## Source & Attribution

- **Title**: *A novel multi-stage multi-scenario multi-objective optimisation framework for adaptive robust decision-making under deep uncertainty*
- **Author(s)**: Babooshka Shavazipour, Theodor J. Stewart
- **Copyright**: Copyright © 2023 Babooshka Shavazipour, Theodor J. Stewart (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.11745 (`arXiv:2312.11745v1`); DOI: https://doi.org/10.1016/j.omega.2025.103405; Omega, Vol. 138, January 2026, 103405
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview

Decision-making under deep uncertainty involves multiple conflicting criteria and plausible future scenarios for which reliable probability distributions are unavailable. Shavazipour and Stewart introduce an adaptive multi-stage, multi-scenario, multi-objective optimization framework over a $T$-stage planning horizon:

1. **Multi-scenario Pareto efficiency & reference-point goal programming (Section 2)**:
   - Evaluates decisions across all $(i, p) \in \{1, \dots, m\} \times \Omega$ criterion-scenario pairs without aggregating via scenario probabilities (`IsMultiScenarioParetoOptimal`).
   - Scalarizes the resulting multi-scenario multi-objective problem via Wierzbicki–Ogryczak augmented reference-point goal programming (RGP), guaranteeing Pareto efficiency and Geoffrion/Benson proper efficiency for positive weights $\omega_{ip} > 0$ and augmentation parameter $\varepsilon > 0$.

2. **Non-anticipative $T$-stage meta-decisions and meta-objectives (Sections 3.1–3.3)**:
   - Models an initial scenario-free decision $x^0$ at Stage $0$ together with recourse policies $x^t_{k(1)\dots k(t)}$ at Stages $t = 1, \dots, T-1$ depending strictly on the observed scenario prefix $(k(1), \dots, k(t))$ (`MultiStagePolicy`, `metaDecision_nonanticipative`).
   - Pairs each criterion $i \in \{1, \dots, m\}$ with each complete scenario path $(k(1), \dots, k(T-1))$ to form $m \times \prod_{t=1}^{T-1} p(t)$ meta-objectives (`MetaObjective`), formulating general nonlinear (`GeneralMultiStageProgram`) and linear (`LinearMultiStageProgram`) multi-stage programs and their epigraph RGP linear programs (`IsMultiStageLinearRgpFeasible`).
   - Proves that every feasible multi-stage policy restricts to a feasible two-stage policy (`twoStageTruncate_isFeasible_of_isFeasible`), while constructing explicit counterexamples showing that two-stage feasible and Pareto optimal decisions need not extend to a feasible $T$-stage policy (`exists_twoStage_isLinearFeasible_not_extendable`).

3. **Two-stage moving-horizon approach vs. three-stage planning (Section 3.4 & Appendices 7.1–7.2)**:
   - Formulates the rolling two-stage moving-horizon model (`IsMovingHorizonFeasible`) and proves Theorem 3.2 (`isMovingHorizonFeasible_iff_isThreeStageFeasible`): global moving-horizon policy feasibility over a three-stage window is equivalent to three-stage feasibility.
   - Formalizes Example 7.1 (`exmp1Program`), proving that myopic optimization of the first two-stage model selects $(x^0, x^1) = (1, 0)$, which leaves the second two-stage subproblem infeasible (`not_exists_exmpSecondTwoStageFeasible_one`), whereas the simultaneous three-stage model admits a continuum of feasible decisions $x^0 = x^1 = x^2 = 1/n$ for $n > 6$, including $n = 8$ (`isExmpThreeStageFeasible_one_eighth`).

4. **Sequential portfolio selection under deep uncertainty (Sections 4–5 & Appendices 7.3–7.6)**:
   - Models a 5-asset portfolio (`I_1, \dots, I_5`) with €5,000,000 initial capital across 5 macroeconomic regimes (`S_1, \dots, S_5`), regime-dependent transition possibilities (`Table 1`), growth rates (`Table 2`), asymmetric transfer/withdrawal transaction penalties (`Tables 3–7`), stage-wise withdrawal bounds (€250,000 to €1,500,000), and aspiration goals (`Table 8`).
   - Compares the 9-path three-stage model against the $2 \times$ two-stage moving-horizon model using scenario-based empirical attainment functions and a 10% (€500,000) minimum profit robustness threshold (`Tables 9–10`), verifying that the three-stage portfolio satisfies the threshold across all nine scenario paths whereas the moving-horizon portfolio incurs a €77,640 loss in the worst-case path `(S_2, S_1)`.

## Module Map

### Paper-Specific Modules (`Papers/arxiv_2312_11745/`)

- [`Papers/arxiv_2312_11745/`](Papers/arxiv_2312_11745/): Top-level umbrella importing all six paper modules below.
- [`Papers/arxiv_2312_11745/MultiStageFramework.lean`](Papers/arxiv_2312_11745/MultiStageFramework.lean):
  - Multi-scenario Pareto optimality (`scenarioObjVec`, `multiScenarioObj`, `IsMultiScenarioParetoOptimal`, `isMultiScenarioParetoOptimal_iff`, `sbmop_printedInequality_counterexample`).
  - Scenario trees, non-anticipative multi-stage policies, meta-decisions, and meta-objectives (`ScenarioPrefix`, `ScenarioPath`, `MultiStagePolicy`, `metaDecision`, `metaDecision_nonanticipative`, `MetaObjective`, `card_metaObjective`).
  - Nonlinear and linear $T$-stage multi-scenario multi-objective programs (`GeneralMultiStageProgram`, `LinearMultiStageProgram`, `convex_linearFeasibleSet`).
  - Two-stage truncations and non-extendability counterexamples (`twoStageTruncate_isFeasible_of_isFeasible`, `exists_twoStage_isLinearFeasible_not_extendable`, `exists_twoStage_isFeasible_not_extendable`).
- [`Papers/arxiv_2312_11745/GoalProgramming.lean`](Papers/arxiv_2312_11745/GoalProgramming.lean):
  - Single-scenario and multi-scenario RGP scalarizations and efficiency theorems (`singleScenarioRgpObj`, `multiScenarioRgpObj`, `isEfficient_and_properlyEfficient_of_singleScenarioRgpObj`, `isMultiScenarioParetoOptimal_and_properlyEfficient_of_isMinOn`).
  - Multi-stage RGP deviation equations, min-max objectives, and epigraph LP reformulations (`IsGoalDeviation`, `IsMultiStageRgpFeasible`, `IsMultiStageLinearRgpFeasible`, `multiStageLinearRgpObj`, `isMultiStageLinearRgpFeasible_and_isMinOn_iff_minMax`).
  - Weak efficiency for $\omega \ge 0$ (`exists_multiStageLinearRgp_zero_weight_not_isLinearParetoOptimal`), strict Pareto / Geoffrion / Benson proper efficiency for $\omega > 0, \varepsilon > 0$, maximization duality (`LinearMultiStageProgram.negCost`), and a three-stage conflicting-objective witness (`exists_threeStage_linearRgp_paretoOptimal_witness`).
- [`Papers/arxiv_2312_11745/MovingHorizon.lean`](Papers/arxiv_2312_11745/MovingHorizon.lean):
  - Matrix-vector three-stage and two-stage moving-horizon programs (`ThreeStageLinearProgram`, `IsFirstTwoStageFeasible`, `IsSecondTwoStageFeasible`, `IsThreeStageFeasible`, `IsMovingHorizonFeasible`).
  - Equivalence with `LinearMultiStageProgram` for $T = 3$ and proof of Theorem 3.2 (`isMovingHorizonFeasible_iff_isThreeStageFeasible`, `exists_isMovingHorizonFeasible_iff_exists_isThreeStageFeasible`, `secondTwoStageProgram_linearMetaObj_eq`, `LinearMultiStageProgram.isRollingTwoStageFeasible_iff_isLinearFeasible`).
  - Full formalization of Appendix 7.2 Example 7.1 (`isEfficient_exmpFirstTwoStage_one_zero`, `not_exists_exmpSecondTwoStageFeasible_one`, `exmpSimultaneous_iff_exmpThreeStageFeasible`, `isExmpThreeStageFeasible_inv_of_gt_six`, `isExmpThreeStageFeasible_one_eighth`, `exmp1Program_twoStageOptimal_not_extendable`).
- [`Papers/arxiv_2312_11745/PortfolioModel.lean`](Papers/arxiv_2312_11745/PortfolioModel.lean):
  - Domain parameters (`Tables 1–7`) and transitions for the 5-stock, 5-state sequential portfolio problem (`portfolioGrowth`, `portfolioPenalty`, `portfolioInitCapital`, `minPortfolioWithdrawal`, `maxPortfolioWithdrawal`).
  - Three-stage and two-stage portfolio models, both cumulative `Z_1` and terminal remained-fund `f_1` objectives (`threeStagePortfolioObj₁`, `threeStageTerminalObj₁`, `twoStagePortfolioObj₁`, `twoStageTerminalObj₁`), bounded withdrawal feasibility (`IsThreeStagePortfolioBoundedFeasible`, `IsTwoStagePortfolioBoundedFeasible`), stage-2 truncation, and non-vacuity (`sampleThreeStagePortfolioDecision`).
- [`Papers/arxiv_2312_11745/PortfolioMovingHorizon.lean`](Papers/arxiv_2312_11745/PortfolioMovingHorizon.lean):
  - `2 × 2`-stage moving-horizon portfolio subproblems (`\label{fig:e3scenarios1}`, `IsPortfolioSubproblemFeasible`, `MovingHorizonPortfolioStrategy`, `isMovingHorizonPortfolioFeasible_iff_exists_threeStage`).
  - Aspiration goals, stage-0 remained-fund unattainability (`stageZeroPortfolioGoal_remained_unattainable`), RGP LP scalarizations, exact dual-certified Pareto-optimal two-stage RGP solution (`twoStageTerminalPortfolioRgpOpt`, `isMinOn_and_isMaxEfficient_twoStageTerminalPortfolioRgpOpt`), and the sign-reversal counterexample (`portfolio_wrongSign_rgp_prefers_dominated`).
- [`Papers/arxiv_2312_11745/PortfolioApplication.lean`](Papers/arxiv_2312_11745/PortfolioApplication.lean):
  - Explicit bounded-feasible `2 × 2`-stage moving-horizon portfolio strategy (`movingHorizonPortfolioSolution`) matching all stage-0, stage-1, and 9-path outcomes in Table 9 within `< 78` EUR (`movingHorizonPortfolioSolution_matches_reported_within_100`) and failing `IsProfitRobust`.
  - LP dual infeasibility certificate for the reported Table 9 stage-1 `S_4` stock allocation `5,172,200` (`table9_threeStage_S4_infeasible_bound`), explicit feasible and profit-robust three-stage portfolio policy (`threeStageRobustPortfolioDecision`, `isProfitRobust_threeStageRobustPortfolioDecision`), `(S_3, S_3)` withdrawal mismatch (`table9_movingHorizon_S3_S3_withdrawal_mismatch`), SB-EAF attainment surfaces, and Table 9–10 profit robustness guarantees.

### Reusable Library Modules (`PaperLib/`)

- `PaperLib.Optimization.Multiobjective.ReferencePoint.Basic`: General Wierzbicki–Ogryczak signed achievement (`achievementObj`) and augmented RGP (`rgpObj`) scalarizations over arbitrary types, non-convex completeness theorems, zero-weight counterexamples (`exists_isMinOn_rgpObj_zero_weight_not_isEfficient`), and exact linear epigraph reformulations (`IsRgpEpigraphFeasible`, `rgpEpigraphObj`).
- `Papers.arxiv_2312_11745.Prerequisites.Optimization.Multiobjective.ReferencePoint.MaxScenario`: Maximization Pareto efficiency (building on `PaperLib.Optimization.MultiobjectiveLinear.Scalarization`), Geoffrion proper efficiency, sign-reversal duality and counterexamples (`maxRgpObj`, `IsMaxRgpEpigraphFeasible`, `maxRgp_signReversal_wrongSign_uniqueMin`, `maxRgp_signReversal_rightSign_uniqueMin`), and scenario-based attainment regions (`scenarioAttainmentSet`, `bestAttainmentRegion`, `worstAttainmentRegion`).

## Mathematical Scope

- **Case-study scope**: `PortfolioModel.lean`, `PortfolioMovingHorizon.lean`, and `PortfolioApplication.lean` formalize the exact linear algebraic models, parameter tables, moving-horizon submodels, RGP scalarizations, an exact LP-optimal two-stage RGP solution, an exact moving-horizon policy matching Table 9 (`±100` rounding), an LP dual infeasibility certificate for the printed three-stage stage-1 `S_4` allocation, a feasible profit-robust three-stage policy, SB-EAF attainment surface witnesses, and rational arithmetic verification of the reported `Table 9` and `Table 10` outcomes. Descriptive heatmap plots (`Portfolio_heatmaps.jpeg`) provide visual illustrations of those evaluated objective vectors.
- **Source discrepancies**: Verified mathematical discrepancies identified in `arXiv:2312.11745` during formalization (each accompanied by a compiling counterexample, LP dual certificate, or exact arithmetic proof and sharp repair) are documented in [Formalization Notes](#formalization-notes).

## Formalization Notes

This document records verified mathematical discrepancies observed in the compiled LaTeX source (`main.tex`) of Babooshka Shavazipour and Theodor J. Stewart, *"A novel multi-stage multi-scenario multi-objective optimisation framework for adaptive robust decision-making under deep uncertainty"* (`arXiv:2312.11745`), together with compiling counterexamples and exact mathematical repairs in the Lean 4 formalization.

---

### 1. Section 2.1 (`\label{eq:sbmop}`, `main.tex` line 179): Reversed Pareto Dominance Inequalities

- **Source text**: In the inline definition of Pareto optimality for the minimization problem `\label{eq:sbmop}`, the prose states that a feasible decision vector $\mathbf{x}^* \in \mathbf{X}$ is Pareto optimal if there does not exist any other feasible $\hat{\mathbf{x}} \in \mathbf{X}$ with better values in one objective function in one scenario without impairing any objective function in any scenario, and then writes:
  $$\forall i, p,\ f_{ip}(\mathbf{x}^*) \leq f_{ip}(\hat{\mathbf{x}}) \quad \text{and} \quad \exists j, q \text{ s.t. } f_{jq}(\mathbf{x}^*) < f_{jq}(\hat{\mathbf{x}}).$$
- **Discrepancy & counterexample**: For minimization, the printed inequalities state that $\mathbf{x}^*$ dominates $\hat{\mathbf{x}}$ rather than $\hat{\mathbf{x}}$ dominating $\mathbf{x}^*$. In `MultiStageFramework.lean`, `sbmop_printedInequality_counterexample` exhibits a concrete bi-objective, two-scenario minimization problem on $X = \{x : \mathbb{R}^1 \mid 1 \le x_0 \le 2\}$ with $f_{ip}(x) = x_0$ in which the unique Pareto optimal point $x_{\min} = (1)$ fails the printed non-dominance condition while the strictly dominated feasible point $x_{\max} = (2)$ satisfies it.
- **Repair**: `IsMultiScenarioParetoOptimal` (characterized in `isMultiScenarioParetoOptimal_iff`) uses the standard minimization dominance condition $f_{ip}(\hat{\mathbf{x}}) \le f_{ip}(\mathbf{x}^*)$ for all $(i, p)$ with strict inequality $f_{jq}(\hat{\mathbf{x}}) < f_{jq}(\mathbf{x}^*)$ for at least one $(j, q)$, matching the verbal definition and the minimization model `\label{eq:sbmop}`.

---

### 2. Section 3.2.2 (`\label{eq:lrpg}`, `main.tex` line 436 vs. Section 2.2 lines 194, 208, and line 381): Zero Weights Guarantee Only Weak Efficiency

- **Source text**: Section 2.2 (`\label{eq:RGP}`, `main.tex` lines 194, 208) and Section 3.2.2 (`main.tex` line 381) specify strictly positive weights $\omega > 0$ (and $\varepsilon > 0$) to guarantee Pareto efficiency, whereas `\label{eq:lrpg}` (`main.tex` line 436) states $\omega_{ik(1)\dots k(T-1)} \geq 0$.
- **Discrepancy & counterexample**: Permitting $\omega_q = 0$ on some coordinate guarantees only weak Pareto efficiency and allows an LP minimizer to be strictly dominated. `exists_isMinOn_rgpObj_zero_weight_not_isEfficient` (`PaperLib/Optimization/Multiobjective/ReferencePoint/Basic.lean`) exhibits a non-Pareto-optimal RGP minimizer in general, and `exists_multiStageLinearRgp_zero_weight_not_isLinearParetoOptimal` (`GoalProgramming.lean`) constructs an explicit feasible linear three-stage program with $\omega(0, \cdot) = 1$, $\omega(1, \cdot) = 0$, and $\varepsilon = 1 > 0$ whose LP minimizer `XBad` is weakly efficient (`IsWeaklyEfficient`) yet strictly dominated (`¬ L.IsLinearParetoOptimal XBad`).
- **Repair**: `GoalProgramming.lean` establishes both regimes: $\omega \ge 0$ with at least one positive coordinate guarantees weak Pareto efficiency (`isWeaklyEfficient_of_isMinOn_multiStageLinearRgp`), while strictly positive weights $\omega > 0$ and $\varepsilon > 0$ yield strict Pareto efficiency as well as Geoffrion and Benson proper efficiency (`isLinearParetoOptimal_of_isMinOn_multiStageLinearRgp`, `isGeoffrionProperlyEfficient_of_multiStageLinearRgp`, `isBensonProperlyEfficient_of_multiStageLinearRgp`).

---

### 3. Appendices 7.4–7.5 (`\label{eq:e33sGP}` line 1283, `\label{eq:e32sGP}` line 1333): Deviation Sign Reversal in Maximization RGP Models

- **Source text**: The three-stage and two-stage portfolio models maximize both objectives ($Z_1$ and $Z_2$), while the RGP linear programs `\label{eq:e33sGP}` (`main.tex` line 1283) and `\label{eq:e32sGP}` (`main.tex` line 1333) minimize $\psi = \phi + \varepsilon \sum \delta$ subject to $\delta - \phi \le 0$ and the minimization equality constraints:
  $$Z_{nk(1)k(2)} - \delta_{nk(1)k(2)} = g_{nk(1)k(2)} \qquad \text{and} \qquad z_{nk(1)} - \delta_{nk(1)} = g_{nk(1)}.$$
- **Discrepancy & counterexample**: With $Z - \delta = g$, minimizing $\phi$ and $\sum \delta$ drives $Z = g + \delta$ downward rather than upward, preferring dominated portfolios. In `Papers/arxiv_2312_11745/Prerequisites/Optimization/Multiobjective/ReferencePoint/MaxScenario.lean`, `maxRgp_signReversal_wrongSign_uniqueMin` shows that on $[0, 1]$ with $J(t) = (t, 2t)$ the wrong-sign formulation uniquely selects the dominated point $0$. On the exact portfolio models `\label{eq:e33s}` and `\label{eq:e32s}`, `portfolio_wrongSign_rgp_prefers_dominated` (`PortfolioMovingHorizon.lean`) constructs two feasible portfolios `dominatedPortfolioDecision` and `goodPortfolioDecision` such that `goodPortfolioDecision` strictly maximization-dominates `dominatedPortfolioDecision` across all 18 three-stage and 6 two-stage meta-objectives (`goodPortfolio_stronglyMaxDominates_dominated`), yet the printed $Z - \delta = g$ constraint gives strictly lower LP objective value to the dominated policy for every $\varepsilon \ge 0$.
- **Repair**: `IsThreeStagePortfolioRgpFeasible`, `IsTwoStagePortfolioRgpFeasible`, and `IsTwoStageTerminalPortfolioRgpFeasible` use the maximization shortfall equation $Z + \delta = g$, restoring maximization Pareto efficiency (`isMaxEfficient_of_isMinOn_threeStagePortfolioRgp`, `isMaxEfficient_of_isMinOn_twoStagePortfolioRgp`, `isMaxEfficient_of_isMinOn_twoStageTerminalPortfolioRgp`, and `maxRgp_signReversal_rightSign_uniqueMin`).

---

### 4. Section 4 (`\label{eq:e33s}` line 792) and Appendix 7.3 (`\label{eq:e32s}` line 1239): Cumulative vs. Terminal Remained-Fund Objective $Z_1$

- **Source text**: Both `\label{eq:e33s}` (`main.tex` line 792) and `\label{eq:e32s}` (`main.tex` line 1239) write the first objective as adding earlier-stage allocations to terminal remained funds:
  $$Z_{1k(1)k(2)} = \sum_{j=1}^5 \sum_{i=1}^5 (x_{ij}^0 + x_{ijk(1)}^1) + \sum_{i=1}^5 x_{i7k(1)k(2)}^2, \qquad Z_{1k(1)} = \sum_{j=1}^5 \sum_{i=1}^5 x_{ij}^0 + \sum_{i=1}^5 x_{i7k(1)}^1,$$
  whereas Section 4 line 763 defines $f_1$ as maximizing total available funds at the end of the horizon, and Table 8, Table 9, and Table 10 report terminal remained funds (`3.70M–7.51M`) against goals `7M–11M` (cumulative `Z_1` instead adds `~€4.75M` in 2-stage and `~€9.5M` in 3-stage; likewise stage-0 goal `g_1^0 = 5,500,000` in Table 8 exceeds the feasible stage-0 investment upper bound `4,748,000` proved in `stageZeroPortfolioGoal_remained_unattainable`).
- **Representation & reconciliation**: `PortfolioModel.lean` formalizes both the literal cumulative expressions (`threeStagePortfolioObj₁`, `twoStagePortfolioObj₁`) and the terminal remained-fund objectives (`threeStageTerminalObj₁`, `twoStageTerminalObj₁`) together with the exact algebraic identities `threeStagePortfolioObj₁_eq_add_terminal` and `twoStagePortfolioObj₁_eq_add_terminal`; `PortfolioMovingHorizon.lean` establishes exact LP optimality for `twoStageTerminalPortfolioRgpOpt` on the terminal objective (`isMinOn_and_isMaxEfficient_twoStageTerminalPortfolioRgpOpt`).

---

### 5. Section 4.1 Table 9 (`\label{tab:3s}` line 919): Three-Stage Stage-1 $S_4$ Allocation Bound

- **Source text**: In Table 9 (`\label{tab:3s}`, `main.tex` line 919), the three-stage solution reports stage-1 $S_4$ withdrawal $X_6^1(S_4) = 500{,}000$ together with stage-1 $S_4$ allocation $X_{4}^1 = (5{,}172{,}200, 0, 0, 0, 0)$.
- **Discrepancy & dual certificate**: Under the exact transfer/withdrawal penalty matrices of Tables 5–6 (`\label{tab:penS3}`–`\label{tab:penS4}`), `table9_threeStage_S4_infeasible_bound` (`PortfolioApplication.lean`) gives an explicit LP dual upper bound proving that **every** feasible three-stage portfolio policy (`IsThreeStagePortfolioFeasible d`) satisfying $500{,}000 \le \sum_{i=1}^5 x_{i6, S_4}^1$ satisfies
  $$\sum_{i=1}^5 x_{i1, S_4}^1 \le \frac{27{,}682{,}303{,}043{,}750}{5{,}371{,}443} \approx 5{,}153{,}606.40 < 5{,}172{,}200$$
  (reflecting the printed Table 9 $I_5 \to I_1$ transfer loss of $5\%$ in state $S_4$). Independently of Table 9's rounded cell, `threeStageRobustPortfolioDecision` (`isThreeStagePortfolioBoundedFeasible_robust`, `isProfitRobust_threeStageRobustPortfolioDecision`) exhibits an exact feasible three-stage policy meeting `maxPortfolioWithdrawal` and guaranteeing total profit $\ge €573{,}171 > €500{,}000$ across all 9 scenario paths.

---

### 6. Section 4.1 Table 9 (`\label{tab:3s}` line 928) and Section 5 Table 10 (`\label{tab:benefit23s}` line 1008): $(S_3, S_3)$ Moving-Horizon Withdrawal Sum and Profit Discrepancy

- **Source text**: In Table 9 (`\label{tab:3s}`, `main.tex` line 928), the $2 \times 2$-stage moving-horizon solution on scenario path $(k(1), k(2)) = (S_3, S_3)$ reports stage withdrawals $X_6^0 = 250{,}000$, $X_6^1 = 250{,}000$, and $X_6^2 = 761{,}110$, prints `Total` $= 1{,}312{,}180$, and lists remained fund $5{,}092{,}100$. Table 10 (`\label{tab:benefit23s}`, `main.tex` line 1008) repeats $(5{,}092{,}100, 1{,}312{,}180)$ and prints `Profit` $= 1{,}353{,}200$.
- **Discrepancy & verification**: The stage withdrawals in Table 9 sum to $250{,}000 + 250{,}000 + 761{,}110 = 1{,}261{,}110 \ne 1{,}312{,}180$. Applying the profit formula (`remained + withdrawal - 5,000,000`) to $1{,}312{,}180$ yields $5{,}092{,}100 + 1{,}312{,}180 - 5{,}000{,}000 = 1{,}404{,}280 \ne 1{,}353{,}200$, whereas applying it to the stage sum $1{,}261{,}110$ yields $1{,}353{,}210$, matching Table 10's printed $1{,}353{,}200$ within the $\pm 100$ rounding precision used throughout Tables 9–10 (`table9_movingHorizon_S3_S3_withdrawal_mismatch`). Furthermore, `movingHorizonPortfolioSolution_matches_reported_within_100` (`PortfolioApplication.lean`) verifies an exact feasible `2 × 2`-stage moving-horizon strategy matching every other Table 9 allocation and outcome within $< 78$ EUR while confirming `(S_3, S_3)` total withdrawal `1,261,110`.
- **Scope impact**: Across all remaining entries of Tables 9–10, component differences stay within $\pm 100$ rounding, and both the reported Table 10 profit column and the exact profit formula evaluated on `threeStageReportedOutcomes`, `movingHorizonReportedOutcomes`, `movingHorizonSolutionOutcomes`, and `threeStageRobustPortfolioDecision` satisfy the same robustness conclusions (`isProfitRobust_threeStageReportedOutcomes`, `not_isProfitRobust_movingHorizonReportedOutcomes`, `not_isProfitRobust_movingHorizonPortfolioSolution`, `isProfitRobust_threeStageRobustPortfolioDecision`).
