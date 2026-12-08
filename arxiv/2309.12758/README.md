# Distributionally Robust Model Predictive Control: Closed-loop Guarantees and Scalable Algorithms (`arXiv:2309.12758v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Robert D. McAllister and Peyman Mohajerin Esfahani, *Distributionally Robust Model Predictive Control: Closed-loop Guarantees and Scalable Algorithms* (`arXiv:2309.12758v2`, `paper.tex`), verified with zero `sorry` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Distributionally Robust Model Predictive Control: Closed-loop Guarantees and Scalable Algorithms*
- **Author(s)**: Robert D. McAllister, Peyman Mohajerin Esfahani
- **Copyright**: Copyright © 2023 Robert D. McAllister, Peyman Mohajerin Esfahani (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.12758v2 (`arXiv:2309.12758v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Completeness

This package formalizes all mathematical definitions, assumptions, lemmas, propositions, theorems, corollaries, algorithmic guarantees, appendices, and the Section 6.1 mathematical system in the compiled source `paper.tex` (`arXiv:2309.12758v2`, up to `\end{document}` at line 1371):

- **Problem formulation & existence/continuity (Section 2, Appendices A & C)**: causal disturbance-feedback policies, ambiguity sets, Gelbrich ball moment duality, compactness/convexity (`lem:compact`), ambiguity-parameter boundedness (`lem:calD`), measurable control-law selection (`prop:exist`), and polyhedral continuity (`cor:contV`).
- **Closed-loop guarantees under positive-definite stage cost (Sections 3–4)**: robust positive invariance, expected cost decrease (`lem:costdec`), long-term performance (`thm:performance`), quadratic upper bound (`lem:upperbound`), stage-wise performance (`thm:resie`), mean-squared ISS (`cor:mss`), terminal control law (`lem:K_f`), pathwise ISS (`thm:iss`), Borel–Cantelli terminal-set entry (`lem:bc`), exact long-term performance (`thm:performance_opt`), and DRMPC vs. SMPC equality (`cor:equal`).
- **Detectable stage cost extension (Section 3.3, Remark 3.1)**: full extension of Theorems 3.2, 3.4, 3.5, Lemma 4.4, and Corollaries 3.3, 3.6 from $Q \succ 0$ to $(A, Q^{1/2})$ detectable (`DetectableStageCost`, `exists_ioss_lyapunov`) with explicit $R \succ 0$ and $P \succ 0$ plus $1 \times 1$ sharpness counterexamples.
- **Scalable optimization algorithms (Section 5, Appendices D & E)**: exact LMI reformulation (`prop:sdp`), minimax saddle-point existence (`rem:saddle`), exact policy gradients & Taylor identities, Danskin differentiability for $\widehat{\Sigma} \succ 0$, Algorithm 1 (`alg:NT`) backtracking & Frank–Wolfe/quadratic subproblem oracles (`ntAlgorithmIter_guarantees`), and an unconditional $2 \times 2$ witness (`ntAlgorithmIter_nonvacuity_example`).
- **Optimal terminal cost & Section 6.1 system (Appendix B, Section 6.1)**: Case-1 repair of Lemma B.1 (`lem:optP`) under explicit stabilizability and inverted DARE gain (`optimal_terminal_cost_dare`), iff characterization (`exists_lyapunov_terminal_iff_isStabilizable`), counterexamples for the unstabilizable and uninverted formulations, and end-to-end closed-loop and polyhedral-continuity witnesses on the Section 6.1 small-scale system as well as a two-state DARE benchmark.

## Source-to-Lean Correspondence

| Paper Reference (`paper.tex`) | Lean Declaration(s) |
| --- | --- |
| Sec. 2 (`214–366`): dynamics, causal policies, ambiguity sets, $L$, $V_d^0$ | `Papers.arxiv_2309_12758.{openLoopState, causalPolicySpace, feasiblePolicies, feasibleSet, expectedCostL, horizonAmbiguitySet, worstCaseCost, optimalValue, optimalPolicySet, IsDRMPCControlLaw}` |
| Assumption 2.1 (`as:convex`, `229`) | `Papers.arxiv_2309_12758.DynamicsRegularities` |
| Lemma 2.1 (`lem:compact`, `275`) | `Papers.arxiv_2309_12758.lemma_compact` |
| Assumption 2.2 (`as:cost`, `284`) | `Papers.arxiv_2309_12758.PosSemidefCost` |
| Def. RPI (`405`) | `Papers.arxiv_2309_12758.IsRPI` |
| Assumption 3.1 (`as:term`, `418`) | `Papers.arxiv_2309_12758.TerminalCostConstraint` |
| Theorem 3.1 (`thm:performance`, `430`) | `Papers.arxiv_2309_12758.theorem_performance` |
| Assumption 3.2 (`as:track`, `441`) | `Papers.arxiv_2309_12758.PosDefStageCost` |
| Theorem 3.2 (`thm:resie`, `447`) | `Papers.arxiv_2309_12758.theorem_resie` |
| Corollary 3.3 (`cor:mss`, `457`) | `Papers.arxiv_2309_12758.corollary_mss`, `corollary_mss_norm` |
| Assumption 3.3 (`as:term_lqr`, `468`) | `Papers.arxiv_2309_12758.DARETerminalCost`, `dareGain` |
| Theorem 3.4 (`thm:iss`, `478`) | `Papers.arxiv_2309_12758.theorem_iss_uniform`, `theorem_iss` |
| Theorem 3.5 (`thm:performance_opt`, `494`) | `Papers.arxiv_2309_12758.theorem_performance_opt` |
| Corollary 3.6 (`cor:equal`, `504`) | `Papers.arxiv_2309_12758.corollary_equal` |
| Remark 3.1 (`rem:detectable`, `516`) | `Papers.arxiv_2309_12758.{DetectableStageCost, posDefStageCost_imp_detectableStageCost, exists_ioss_lyapunov, theorem_resie_of_detectable, corollary_mss_of_detectable, theorem_iss_uniform_of_detectable, theorem_iss_of_detectable, lemma_bc_of_detectable, theorem_performance_opt_of_detectable, corollary_equal_of_detectable, counterexample_detectable_zero_R, counterexample_detectable_zero_P}` |
| Lemma 4.1 (`lem:costdec`, `526`) & Remark 4.1 (`635`) | `Papers.arxiv_2309_12758.{feasibleSet_isRPI, lemma_costdec, remark_independent_worstCaseCov}` |
| Lemma 4.2 (`lem:upperbound`, `660`) | `Papers.arxiv_2309_12758.{termFeedbackPolicy, lemma_upperbound}` |
| Lemma 4.3 (`lem:K_f`, `745`) & `eq:Vopt_costdec` | `Papers.arxiv_2309_12758.{optimalValue_eq_of_mem_terminalSet, lemma_K_f, optimalValue_nominal_step_le}` |
| Lemma 4.4 (`lem:bc`, `843`) | `Papers.arxiv_2309_12758.{lemma_bc, ae_eventually_mem_terminalSet}` |
| Proposition 5.1 (`prop:sdp`, `916`) & Remark 5.1 (`949`) | `Papers.arxiv_2309_12758.{proposition_sdp, remark_saddle}` & `Optimization.sSup_trace_mul_gelbrichCovBall_eq_sInf_lmi` |
| Sec. 5.2, Alg. 1 (`alg:NT`, `983–1024`), App. D & E (`1309–1366`) | `Papers.arxiv_2309_12758.{expectedCostGrad, expectedCostDeriv, expectedCostL_taylor_eq, hasFDerivAt_expectedCostL, hasFDerivAt_worstCaseCost_of_posDef, ntQuadraticModel, IsNTMinOracle, IsFWMinOracle, adaptiveStepSize, ntGap, ntBacktrackStep, ntAlgorithmIter, ntGap_eq_zero_iff_mem_optimalPolicySet, fwGap_eq_zero_iff_mem_optimalPolicySet, ntAlgorithmIter_guarantees, ntAlgorithmIter_nonvacuity_example}` |
| Section 6.1 (`1034–1060`) | `Papers.arxiv_2309_12758.{section6_smallScale_benchmark, section6_smallScale_closedLoop_guarantees, section6_smallScale_polyhedral_continuity}` |
| Appendix A, Lemma A.1 (`lem:calD`, `1211`) | `Papers.arxiv_2309_12758.isBounded_compatibleAmbiguityParams` |
| Appendix B, Lemma B.1 (`lem:optP`, `1229–1261`) | `Papers.arxiv_2309_12758.{optimal_terminal_cost_dare, exists_lyapunov_terminal_iff_isStabilizable, not_exists_lyapunov_terminal_of_unstabilizable_fin_one, not_posSemidef_uninverted_gain_fin_one}` |
| Appendix C, Proposition C.1 (`prop:exist`, `1269`) | `Papers.arxiv_2309_12758.{proposition_exist, exists_isDRMPCControlLaw}` |
| Appendix C, Corollary C.1 (`cor:contV`, `1295`) | `Papers.arxiv_2309_12758.{isConvexPolyhedron_feasibleSet, continuousOn_optimalValue_of_polyhedral}` & `Convex.continuousOn_of_convexOn_lowerSemicontinuousOn_isConvexPolyhedron` |

## Module Map

- `Papers/arxiv_2309_12758/`: barrel module re-exporting all 16 submodules below.
- `Papers/arxiv-2309.12758/Defs.lean`: core state/input/disturbance spaces, causal affine feedback policies, quadratic costs, Gelbrich ambiguity sets, closed-loop trajectories, and standing assumptions (`DynamicsRegularities`, `PosSemidefCost`, `TerminalCostConstraint`, `PosDefStageCost`, `DARETerminalCost`, `IsRPI`).
- `Papers/arxiv-2309.12758/PolicyExistence.lean`: worst-case quadratic reformulation via Gelbrich-ball supremum, Lemma 2.1 (`lemma_compact`), Lemma A.1 (`isBounded_compatibleAmbiguityParams`), Proposition C.1 & measurable selection (`proposition_exist`, `exists_isDRMPCControlLaw`), and Corollary C.1 (`isConvexPolyhedron_feasibleSet`, `continuousOn_optimalValue_of_polyhedral`).
- `Papers/arxiv-2309.12758/LongTermStagewise.lean`: shifted candidate policy, Remark 4.1 (`remark_independent_worstCaseCov`), Lemma 4.1 (`feasibleSet_isRPI`, `lemma_costdec`), and Theorem 3.1 (`theorem_performance`).
- `Papers/arxiv-2309.12758/StagewisePerformance.lean`: terminal linear feedback policy (`termFeedbackPolicy`), Lemma 4.2 (`lemma_upperbound`), Theorem 3.2 (`theorem_resie`), and Corollary 3.3 (`corollary_mss`, `corollary_mss_norm`).
- `Papers/arxiv-2309.12758/LMIReformulation.lean`: block diagonal decomposition, Proposition 5.1 (`proposition_sdp`), and Remark 5.1 minimax saddle-point existence (`remark_saddle`).
- `Papers/arxiv-2309.12758/PolicyGradients.lean`: Appendix E exact gradients (`expectedCostGrad`, `expectedCostDeriv`), exact Taylor identity (`expectedCostL_taylor_eq`), Fréchet differentiability, and Danskin differentiability of $V_d(x, \cdot)$ for $\widehat{\Sigma} \succ 0$ (`hasFDerivAt_worstCaseCost_of_posDef`).
- `Papers/arxiv-2309.12758/ScalableAlgorithms.lean`: quadratic model, Newton-type & Frank–Wolfe subproblem oracles, adaptive step sizes, backtracking termination (`exists_backtrackExponent`), Algorithm 1 guarantees (`ntAlgorithmIter_guarantees`), and an unconditional $2 \times 2$ non-vacuity witness (`ntAlgorithmIter_nonvacuity_example`).
- `Papers/arxiv-2309.12758/LQRCompletion.lean`: discrete-time LQR dynamic-programming completion and DARE lower bound (`optimalValue_ge_dare_lowerBound`).
- `Papers/arxiv-2309.12758/TerminalControlLaw.lean`: Lemma 4.3 (`optimalValue_eq_of_mem_terminalSet`, `lemma_K_f`) and nominal-step optimal value decrease (`optimalValue_nominal_step_le`).
- `Papers/arxiv-2309.12758/PathwiseISS.lean`: uniform and per-parameter pathwise ISS (`theorem_iss_uniform`, `theorem_iss`).
- `Papers/arxiv-2309.12758/OptimalTerminalCost.lean`: Case-1 repair and iff characterization of Lemma B.1 (`optimal_terminal_cost_dare`, `exists_lyapunov_terminal_iff_isStabilizable`), $1 \times 1$ counterexamples (`not_exists_lyapunov_terminal_of_unstabilizable_fin_one`, `not_posSemidef_uninverted_gain_fin_one`), Section 6.1 benchmark (`section6_smallScale_benchmark`), and two-state DARE benchmark (`dare_twoState_benchmark`).
- `Papers/arxiv-2309.12758/DetectableStageCost.lean`: Remark 3.1 detectable stage cost predicate (`DetectableStageCost`), proof from `PosDefStageCost`, and quadratic IOSS Lyapunov construction (`exists_ioss_lyapunov`).
- `Papers/arxiv-2309.12758/DetectablePerformance.lean`: Remark 3.1 detectable extensions of Theorem 3.2 and Corollary 3.3 (`theorem_resie_of_detectable`, `corollary_mss_of_detectable`).
- `Papers/arxiv-2309.12758/DetectablePathwiseISS.lean`: Remark 3.1 detectable extension of Theorem 3.4 (`theorem_iss_uniform_of_detectable`, `theorem_iss_of_detectable`).
- `Papers/arxiv-2309.12758/DetectableCounterexamples.lean`: Remark 3.1 counterexamples showing $R \succ 0$ and $P \succ 0$ remain necessary (`counterexample_detectable_zero_R`, `counterexample_detectable_zero_P`), end-to-end Section 6.1 closed-loop witness (`section6_smallScale_closedLoop_guarantees`), and polyhedral continuity witness (`section6_smallScale_polyhedral_continuity`).
- `Papers/arxiv-2309.12758/PathwiseExact.lean`: Lemma 4.4 (`lemma_bc`, `lemma_bc_of_detectable`), Borel–Cantelli almost-sure terminal-set entry, Theorem 3.5 (`theorem_performance_opt`, `theorem_performance_opt_of_detectable`), Corollary 3.6 (`corollary_equal`, `corollary_equal_of_detectable`), and two-state exact long-term witness (`dare_twoState_exact_longTerm_guarantees`).
- `PaperLib/Analysis/Convex/PolyhedralContinuity.lean`: paper-independent convex-polyhedral projection, extreme-point representation, upper semicontinuity, and continuity of lower-semicontinuous convex functions on polyhedra.
- `PaperLib/Optimization/MomentDuality/GelbrichBall.lean`: paper-independent Gelbrich strong LMI moment duality (`Optimization.sSup_trace_mul_gelbrichCovBall_eq_sInf_lmi`) built over `MeasureTheory.gelbrichCovBall` (`PaperLib.MeasureTheory.OptimalTransport.GelbrichBall`).

## Formalization Notes

1. **Case-1 repair of Appendix B, Lemma B.1 (`lem:optP`, `paper.tex:1229–1237`, `arXiv:2309.12758v2`)**:
   - The compiled statement of Lemma B.1 omits the hypothesis that $(A, B)$ is stabilizable. On $\mathbb{R}^1$ with $A = 2$, $B = 0$, $Q = R = 1$, no $P^* \succ 0$ solves the Lyapunov/DARE inequalities (`Papers.arxiv_2309_12758.not_exists_lyapunov_terminal_of_unstabilizable_fin_one`). Under explicit `Matrix.IsStabilizable A B`, the full existence/optimality theorem is proved in `Papers.arxiv_2309_12758.optimal_terminal_cost_dare`, together with exact necessity and sufficiency in `Papers.arxiv_2309_12758.exists_lyapunov_terminal_iff_isStabilizable`.
   - At `paper.tex:1236` (`arXiv:2309.12758v2`), Lemma B.1 prints $K_f := -(R + B' P B) B' P A$, omitting the inverse exponent `${}^{-1}$` present in Assumption 3.3 (`eq:dare`, `paper.tex:473`). The $1 \times 1$ counterexample `Papers.arxiv_2309_12758.not_posSemidef_uninverted_gain_fin_one` shows that the uninverted gain fails the Lyapunov decrease inequality, while all formalizations use `Papers.arxiv_2309_12758.dareGain` (`-(R + Bᵀ * P * B)⁻¹ * (Bᵀ * P * A)`).
2. **Dimension notation in Appendix B (`paper.tex:1236, 1242, 1260`, `arXiv:2309.12758v2`)**:
   - At lines 1236, 1242, and 1260, $G$ is consistently modeled as $G \in \mathbb{R}^{n \times q}$ (matching Section 2, $x^+ = Ax + Bu + Gw$), rather than $\mathbb{R}^{m \times q}$.
3. **Explicit strict positive definiteness in Remark 3.1 (`rem:detectable`, `paper.tex:516–518`, `arXiv:2309.12758v2`)**:
   - When weakening $Q \succ 0$ to $(A, Q^{1/2})$ detectable (`Papers.arxiv_2309_12758.DetectableStageCost`), strict positive definiteness $R \succ 0$ and $P \succ 0$ are still required for the mean-squared/pathwise ISS and exact performance guarantees. Two $1 \times 1$ counterexamples (`Papers.arxiv_2309_12758.counterexample_detectable_zero_R` and `Papers.arxiv_2309_12758.counterexample_detectable_zero_P`) formalize these sharpness boundaries alongside the complete detectable generalizations.
4. **Indexing and constant clarifications (`arXiv:2309.12758v2`)**:
   - In Algorithm 1 (`alg:NT`, `paper.tex:1015`), the backtracking condition uses the current step size $\eta_t$ (`Papers.arxiv_2309_12758.ntAlgorithmIter_guarantees`).
   - In Theorem 3.4 (`thm:iss`, `paper.tex:478–484`) and Theorem 3.5 (`thm:performance_opt`, `paper.tex:494–500`), bounded $\mathcal{X}$ and uniform ISS follow from bounded $\mathbb{W}$ under Assumption 2.1 (`Papers.arxiv_2309_12758.theorem_iss_uniform` and `theorem_performance_opt`).
   - In Appendix E (`paper.tex:1364`), the $\mathbf{M}$-independent part of $\partial L / \partial \mathbf{v}$ is formalized cleanly via exact quadratic completion and Fréchet differentiation (`Papers.arxiv_2309_12758.expectedCostGrad`, `expectedCostL_taylor_eq`, `hasFDerivAt_expectedCostL`).
5. **Empirical plots vs. analytical Section 6.1 system (`paper.tex:1034–1190`, `arXiv:2309.12758v2`)**:
   - The six compiled figures (`convergence_ieee.pdf`, `comparison.pdf`, `n2_nom_plot.pdf`, `n2_stats_ieee.pdf`, `n2_rhos.pdf`, `oilfr_sim_plot.pdf`) and Table 1 are Section 6 numerical solver/simulation plots and are excluded from statement formalization, while the Section 6.1 mathematical system definition and analytical properties are proved in `section6_smallScale_benchmark`, `section6_smallScale_closedLoop_guarantees`, and `section6_smallScale_polyhedral_continuity`.

## Verification

```bash
lake build \
  PaperLib.Analysis.Convex.PolyhedralContinuity \
  PaperLib.Optimization.MomentDuality.GelbrichBall
lake exe runLinter --no-build \
  'Papers.arxiv_2309_12758' \
  PaperLib.Analysis.Convex.PolyhedralContinuity \
  PaperLib.Optimization.MomentDuality.GelbrichBall
lake exe module-system \
  'Papers.arxiv_2309_12758' \
  PaperLib.Analysis.Convex.PolyhedralContinuity \
  PaperLib.Optimization.MomentDuality.GelbrichBall
```
