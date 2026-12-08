# $\Gamma$-Counterparts for Robust Nonlinear Combinatorial and Discrete Optimization

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Dennis Adelhütte and Frauke Liers, *"$\Gamma$--counterparts for robust
nonlinear combinatorial and discrete optimization"* (`arXiv:2304.01688v1`, 2023-04-04), covering
the compiled mathematical content of `main_OR.tex` (excluding `%`-commented draft material).

## Source & Attribution

- **Title**: *Gamma counterparts for robust nonlinear combinatorial and discrete optimization*
- **Author(s)**: Dennis Adelhütte, Frauke Liers
- **Copyright**: Copyright © 2023 Dennis Adelhütte, Frauke Liers (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.01688 (`arXiv:2304.01688v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized mathematical content**: All compiled mathematical definitions, assumptions, lemmas,
  propositions, theorems, corollaries, examples, and optimization models in `main_OR.tex`
  (Sections 2--4, Electronic Companion / Appendix A VRPGTW formulation and multi-$\Gamma$
  subproblem reuse, and Appendix B uncertain constraints) are formalized faithfully inside
  `namespace Papers.arxiv_2304_01688`.
- **Omitted empirical benchmarks**: The empirical Python/Gurobi running-time tables and numerical
  plots on Solomon VRP instances and QAPLIB/QAP instances in `Applications_OR.tex` (included by
  `main_OR.tex`) are not formalized.
- **Source statement notes**: During formalization, seven source statement discrepancies were
  identified in the compiled source (`arXiv:2304.01688v1`). Each is formalized with a compiling
  Lean counterexample together with its sharp repaired theorem and all downstream proofs under
  [Formalization Notes](#formalization-notes).

## Formalization Notes

All references below cite the compiled `main_OR.tex` section files of `arXiv:2304.01688v1`.
Every item below is a repairable source statement discrepancy (Case 1): we commit a standard-Lean-axioms
counterexample theorem to the literal printed wording together with the sharp repaired theorem and
all downstream results.

1. **Inner-program pruning criterion (`\label{Theo:RedNumber}`,
   `Non_Linear_Objective_Functions_OR.tex:1596`, `arXiv:2304.01688v1`)**:
   The printed pruning clause compares only the inner-program infimum
   $\inf_{x \in \mathcal{X}} \{ f(x, \overline{u}) + \sum_{i \in [k]} (\Delta u_i - \Delta u_k) l_i(x) \}$
   (omitting the leading $+\,\Gamma \Delta u_k$ term) against $\Gamma \Delta u_l$ for $l \in \mathcal{L}$.
   Because the $k$-th subproblem value is $z_k = \Gamma \Delta u_k + \inf_{x \in \mathcal{X}} G^k(x)$,
   the inner infimum alone can fall strictly below $\Gamma \Delta u_l$ even when $k$ attains the
   unique global minimum (`Papers.arxiv_2304_01688.erratum_redNumber_inner_pruning_counterexample`
   on $m = 2$, $\Gamma = 1$ with $k = l_0 = 1$, raising the pruned infimum from $6$ to $10$; and
   `Papers.arxiv_2304_01688.erratum_redNumber_distinct_indices_counterexample` on $m = 4$,
   $\Gamma = 1$ with distinct indices $k = 1 < l_0 = 3$, raising the infimum from $6$ to $35 / 2$).
   Comparing the full subproblem value `Optimization.leeKwonSubproblem` against $\Gamma \Delta u_l$
   preserves exact equivalence (`Papers.arxiv_2304_01688.gammaCounterpart_pseudoLin_eq_iInf_leeKwonIndices_gt_of_lt`
   in [ZeroOneOracle.lean](Papers/arxiv_2304_01688/ZeroOneOracle.lean), alongside `card_leeKwonIndices_eq`).

2. **Index swap in generalized scheduling (`\label{Ex:SchedulingGeneral}`,
   `Non_Linear_Objective_Functions_OR.tex:1703`, `arXiv:2304.01688v1`)**:
   The printed subproblem objective writes leading term $\Gamma q_k \Delta u_l$ alongside inner
   coefficients $(\overline{u}_i + \max\{0, \Delta u_i - \Delta u_k q_l / q_j\}) q_j$. From
   `Corollary~\ref{Cor:LPsAssigment}` with $B_{i,(i,j)} = q_j$, the threshold penalty is
   $\Gamma \Delta u_k q_l$ (matching $\Delta u_k q_l$ inside the inner term) rather than
   $\Gamma q_k \Delta u_l$. Even with $q_j > 0$ and $\Delta u_i \ge 0$, the index swap alters the
   minimum (`Papers.arxiv_2304_01688.erratum_schedulingGeneral_swap_counterexample` on `Fin 2`,
   $\Gamma = 1$, $q = (2, 1)$, $\Delta u = (3, 1)$, giving $5 < 6$). Both the division-free
   reformulation under $q_j \ge 0$ (`Papers.arxiv_2304_01688.schedulingGeneralCounterpart_eq_divFree`)
   and the quotient reformulation under $q_j > 0$
   (`Papers.arxiv_2304_01688.schedulingGeneralCounterpart_eq_repaired`) are proved in
   [PracticalExamples.lean](Papers/arxiv_2304_01688/PracticalExamples.lean).

3. **Symmetry reduction, index count, and Lee--Kwon pruning for QAP (`\label{ex:QAP_genau}`,
   `Non_Linear_Objective_Functions_OR.tex:1771--1780`, `arXiv:2304.01688v1`)**:
   - *Diagonal condition (`Non_Linear_Objective_Functions_OR.tex:1771`)*: Under symmetry
     $\Delta c_{i,j} = \Delta c_{j,i}$ and $d_{r,s} = d_{s,r}$ alone, restricting thresholds to
     $\mathcal{M} = \{(k_1, k_2, k_3, k_4) \in [n]^4 : k_1 < k_2, k_3 < k_4\} \cup \{(0,0,0,0)\}$
     omits diagonal threshold weights $\Delta c_{i,i} d_{r,r}$
     (`Papers.arxiv_2304_01688.erratum_qap_symm_nonzero_diag_counterexample` at $n = 2$,
     $\Gamma = 1$, $\Delta c = d = I$, giving $2 \neq 1$). Adding the vanishing-diagonal hypothesis
     $(\forall i, \Delta c_{i,i} = 0) \lor (\forall r, d_{r,r} = 0)$ restores exact equivalence
     (`Papers.arxiv_2304_01688.qap_symmReduced_eq_gammaCounterpart` in
     [QAPSymmetryAndOracle.lean](Papers/arxiv_2304_01688/QAPSymmetryAndOracle.lean)).
   - *Symmetry-reduced index count (`Non_Linear_Objective_Functions_OR.tex:1775`)*: The text equates
     $1 + (n(n-1)/2)^2$ with $(n^4 - n^3)/2 + 1$; these differ strictly for every $n \ge 2$
     (`Papers.arxiv_2304_01688.card_qapSymmIdx` and
     `Papers.arxiv_2304_01688.erratum_qap_symm_card_ne` in [QAPExamples.lean](Papers/arxiv_2304_01688/QAPExamples.lean)).
   - *Lee--Kwon reduction over $\mathcal{M}$ (`Non_Linear_Objective_Functions_OR.tex:1780`)*:
     Applying `\label{Theo:RedNumber}` to the reduced index set $\mathcal{M}$ instead of all $n^4$
     ordered tuples changes the minimum even when all data matrices are symmetric with vanishing
     diagonals (`Papers.arxiv_2304_01688.erratum_qap_leeKwon_reduced_M_counterexample` at $n = 3$,
     $\Gamma = 1$, giving $590 \neq 500$). Applying Lee--Kwon reduction over all $n^4$ tuples
     preserves exact equivalence (`Papers.arxiv_2304_01688.gammaCounterpart_qap_eq_leeKwon`) and
     multi-$\Gamma$ subproblem reuse (`Papers.arxiv_2304_01688.qapLeeKwon_multiGamma_reuse` in
     [QAPSymmetryAndOracle.lean](Papers/arxiv_2304_01688/QAPSymmetryAndOracle.lean)).

4. **Coefficient count in binary quadratic programming (`\label{Prob:QuadUnc}`,
   `Non_Linear_Objective_Functions_OR.tex:1931`, `arXiv:2304.01688v1`)**:
   The text defines $\mathcal{M} := \{(k, l) \in [n]^2 : l \le k\}$ alongside
   $m := n^2 - n(n+1)/2 = (n^2 - n)/2$. Because $\mathcal{M}$ includes diagonal pairs $k = l$, its
   true cardinality is $n(n + 1)/2$, which differs strictly from $n^2 - n(n+1)/2$ for every
   $n \ge 1$ (`Papers.arxiv_2304_01688.card_lowerTriPair`,
   `Papers.arxiv_2304_01688.erratum_binaryQp_card_ne`, and
   `Papers.arxiv_2304_01688.binaryQp_gammaCounterpart_eq_pseudoLin` in
   [BinaryQPExamples.lean](Papers/arxiv_2304_01688/BinaryQPExamples.lean)).

5. **Rotated-SOC inequality and multiplier bound in separable non-concave QP (`\label{Prob:FirstQuad}`,
   `Non_Linear_Objective_Functions_OR.tex:2024--2026`, `arXiv:2304.01688v1`)**:
   The printed reformulation of `\eqref{Ineq:ReformedQuad}` writes
   $(1 + v) h_i^*\left(\frac{2x + 2\overline{u}_i v_i + \Delta u_i v_i}{1 + v_i}\right) - \overline{u}_i^2 v_i - \overline{u}_i v_i \Delta u_i v_i + 2 x_i \overline{u}_i \le p_i + \theta + \overline{u}_i^2$
   with $1 + v_i \ge 0$ and $v_i \ge 0$, which differs from the quadratic epigraph dualization by
   a quadratic $-\overline{u}_i v_i \Delta u_i v_i$ term (versus $-(\overline{u}_i^2 + \overline{u}_i \Delta u_i) v_i$)
   and $(1 + v_i)$ with $+ (2\overline{u}_i + \Delta u_i) v_i$ and $v_i \ge 0$ (versus the rotated
   second-order cone form with $v_i - 1$, $2x_i - (2\overline{u}_i + \Delta u_i) v_i$, and $v_i \ge 1$).
   `Papers.arxiv_2304_01688.erratum_nonConcaveQuad_compiled_counterexample` refutes the printed
   inequality both at $v = 0$ and via unboundedness in $v \to \infty$, while
   `Papers.arxiv_2304_01688.nonConcaveQuad_ineq_iff_rotatedSOC`,
   `Papers.arxiv_2304_01688.gammaCounterpart_nonConcaveQuad_eq_repaired`,
   `Papers.arxiv_2304_01688.convexOn_nonConcaveQuadPerspective`,
   `Papers.arxiv_2304_01688.convex_nonConcaveQuadRepairedIneq`, and
   `Papers.arxiv_2304_01688.convex_nonConcaveQuadRepairedFeasible` in
   [SeparableQPExamples.lean](Papers/arxiv_2304_01688/SeparableQPExamples.lean) establish the sharp rotated-SOC equivalence
   and convexity (without even requiring $x \ge 0$ or $x \ge \overline{u}$).

6. **Swapped subproblem constraints under deadline uncertainty (`\label{Prob:SubProbVRPNOTRec}`, `Non_Linear_Objective_Functions_OR.tex:2191--2203`,
   `arXiv:2304.01688v1`)**:
   Subproblem `\eqref{Prob:SubProbVRPNOTRec}` (objective with Case (i) threshold $\Gamma \Delta b_k$)
   imposes $x_k \in [\overline{b}_k - \Delta b_k, \overline{b}_k]$, whereas
   `\eqref{Prob:SubProbVRPRec}` (objective with Case (ii) threshold $\Gamma (x_k - \overline{b}_k + \Delta b_k)$)
   imposes $x_k \ge b_k$ (for $\overline{b}_k$), interchanging the constraints between the two
   subproblems (`Papers.arxiv_2304_01688.erratum_deadline_subprob_swap_counterexample` on `Fin 2`,
   $\Gamma = 1$, giving $20 > 19$). Swapping the constraints back yields exact equivalence
   (`Papers.arxiv_2304_01688.gammaCounterpart_deadline_eq_repaired` and
   `Papers.arxiv_2304_01688.sInf_gammaCounterpart_deadline_eq_repaired` in
   [DeadlineExamples.lean](Papers/arxiv_2304_01688/DeadlineExamples.lean)).

7. **VRPGTW end-depot conservation and binary arc domain (`\label{Const:VehR4}`, `Applications_OR.tex:16, 18`, `arXiv:2304.01688v1`)**:
   - *End-depot constraint (`\label{Const:VehR4}`, `Applications_OR.tex:16`)*: Prints
     $\sum_{(i, n+1) \in \delta^{\mathrm{in}}(0)} x_{i, 0}^k = 1$ for $k \in [K]$; since the
     extended digraph $\bar{D}$ has no arcs entering the start depot $0$, the compiled feasible set
     is empty for all $K \ge 1$ (`Papers.arxiv_2304_01688.erratum_vrp_compiled_empty`). Replacing
     $\delta^{\mathrm{in}}(0)$ with $\delta^{\mathrm{in}}(n+1)$ and $x_{i, n+1}^k$ restores feasibility.
   - *Binary arc domain (`\label{Const:Binary}`, `Applications_OR.tex:18`)*: Restricts
     $x_{i,j}^k \in \{0, 1\}$ to $(i,j) \in A$ rather than $(i,j) \in \bar{A}$ (as stated on line 9),
     which admits fractional depot flows $x_{0,j}^k = 1/2$ even after repairing `\label{Const:VehR4}`
     (`Papers.arxiv_2304_01688.erratum_vrp_binary_A_fractional` with `N = Fin 2`, `K = 2`).
     Imposing integrality on all arcs of `vrpExtDigraph N` yields `vrpRepairedFeasible`, exact
     deadline reduction `Papers.arxiv_2304_01688.vrpGammaCounterpart_eq_deadlineRepairedCounterpart`,
     multi-$\Gamma$ reuse `Papers.arxiv_2304_01688.deadlineRepairedCounterpart_multiGamma_reuse`,
     and `Papers.arxiv_2304_01688.fin2_vrp_repaired_and_multiGamma_witness` in
     [VehicleRouting.lean](Papers/arxiv_2304_01688/VehicleRouting.lean) and [VehicleRoutingReuse.lean](Papers/arxiv_2304_01688/VehicleRoutingReuse.lean).

## Shared Upstream Carriers

The formalization states its definitions and theorems directly on shared canonical carriers:

- `PaperLib.Optimization.BudgetedUncertainty.DiscreteReduction`: `Optimization.IsBinary`,
  `Optimization.discreteBudgetMax`, `Optimization.budgetPolytope`,
  `Optimization.IsBertsimasSimDualFeasible`, `Optimization.leeKwonIndices`,
  `Optimization.leeKwonSubproblem`, and discrete-budget oracle reductions.
- `PaperLib.Optimization.VariationalAnalysis.ConcaveRobust`: `VariationalAnalysis.concaveConjugate`
  and `VariationalAnalysis.supportFun` (with intrinsic-interior Fenchel duality via
  `PaperLib.Analysis.Convex.FenchelIntrinsic`).
- `PaperLib.Combinatorics.Optimization.QuadraticAssignment`: `QuadraticAssignment.koopmansBeckmannCost`,
  `QuadraticAssignment.quadAssignmentCost`, and `QuadraticAssignment.minQuadAssignmentCost`.
- `PaperLib.Optimization.Scheduling.SingleMachine`: `Scheduling.totalCompletionTime` and
  `Scheduling.tardiness`.
- `PaperLib.Combinatorics.Digraph.Basic`: `Digraph`, `SimpleGraph.toDigraph`,
  `Digraph.outNeighborSet`, and `Digraph.inNeighborSet`.
- `TauCeti`: `TauCeti.piDotPairing` and `TauCeti.Data.EReal.Operations`.

## Section-to-Module Mapping

All modules live under [Papers/arxiv_2304_01688/](Papers/arxiv_2304_01688/)
and correspond to the compiled section files included by `main_OR.tex`:

1. **Section 2 — Modeling framework & motivating models**:
   - [`Basic.lean`](Papers/arxiv_2304_01688/Basic.lean) (`Revisiting_OR.tex`, L3--30; `Generalization_OR.tex`, L1--58):
     combinatorial $\Gamma$-counterpart (`combGammaCounterpart`, `combThresholdCounterpart`,
     `combGammaCounterpart_eq_combThresholdCounterpart`), general nonlinear $\Gamma$-counterpart
     (`gammaTermSup`, `gammaDeviation`, `gammaSubsetObj`, `gammaCounterpart`), and linear/interval
     reductions.
   - [`MotivatingModels.lean`](Papers/arxiv_2304_01688/MotivatingModels.lean) (`Generalization_OR.tex`, L134--225):
     permutation assignment matrices (`IsPermAssignMatrix`, `permAssignMatrix`), single-machine
     scheduling, Koopmans--Beckmann / Lawler QAP, and logistics deadline tardiness.
2. **Section 3.1 — General LP dualization & concave Fenchel duality**:
   - [`ObjectiveReformulation.lean`](Papers/arxiv_2304_01688/ObjectiveReformulation.lean)
     (`Non_Linear_Objective_Functions_OR.tex`, L3--205): LP dualization (`\label{Lem:ReModel}`:
     `remodelFeasible`, `remodelCounterpart`, `gammaCounterpart_eq_remodelCounterpart`,
     `sInf_gammaCounterpart_eq_sInf_remodel`), general dual-variable elimination
     (`\label{Rem:NoFenchel}`: `noFenchelSubObj`, `noFenchelCounterpart`,
     `gammaCounterpart_eq_noFenchelCounterpart`, `sInf_gammaCounterpart_eq_iInf_noFenchel`), and
     `Fin 2` witnesses (`fin2_comb_and_gamma_counterpart_witness`,
     `fin2_nonlinear_gamma_counterpart_witness`, `fin2_remodel_and_noFenchel_sInf_witness`).
   - [`ConcaveDuality.lean`](Papers/arxiv_2304_01688/ConcaveDuality.lean)
     (`Non_Linear_Objective_Functions_OR.tex`, L207--307, L712--760): general concave principle, concave and linear Fenchel-dualized $\Gamma$-counterparts
     (`concaveDualCounterpart`, `linearDualCounterpart`, and domain-restricted
     `gammaCounterpart_eq_linearDualCounterpart_of_eqOn`,
     `sInf_gammaCounterpart_eq_sInf_linearDual_of_eqOn`).
   - [`ConcaveElimination.lean`](Papers/arxiv_2304_01688/ConcaveElimination.lean)
     (`Non_Linear_Objective_Functions_OR.tex`, L1604--1622): concave dual-variable elimination
     (`\label{Rem:Concave}`, `\label{Reform:Concave}`: `concaveTheta`, `concaveElimCounterpart`,
     `gammaCounterpart_eq_concaveElimCounterpart`).
   - [`LinearIntervalDual.lean`](Papers/arxiv_2304_01688/LinearIntervalDual.lean)
     (`Non_Linear_Objective_Functions_OR.tex`, L985--1088): combinatorial interval-partition
     counterpart (`\label{Cor:LinInt}`: `linIntPartitionSet`, `linIntCounterpart`,
     `gammaCounterpart_eq_linIntCounterpart`, `sInf_gammaCounterpart_eq_iInf_linInt`,
     domain-restricted `gammaCounterpart_eq_linIntCounterpart_of_eqOn`,
     `sInf_gammaCounterpart_eq_iInf_linInt_of_eqOn`, and `Fin 2` witnesses
     `fin2_linear_and_linInt_counterpart_witness`, `fin2_linear_eqOn_counterpart_witness`).
3. **Section 3.2 — Assignment decoupling & $0/1$ indicator oracles**:
   - [`AssignmentOracle.lean`](Papers/arxiv_2304_01688/AssignmentOracle.lean)
     (`Non_Linear_Objective_Functions_OR.tex`, L1227--1504): row-block-diagonal decoupling
     (`blockRowDiagMatrix`,
     `gammaCounterpart_blockRowDiag_eq_of_existsUnique`,
     `sInf_gammaCounterpart_blockRowDiag_eq_of_existsUnique`), assignment-matrix threshold
     reformulation (`\label{Cor:LPsAssigment}`, `gammaCounterpart_assignmentMatrix_eq_threshold`,
     `sInf_gammaCounterpart_assignmentMatrix_eq_threshold`), and `Fin 2 × Fin 2` witnesses
     (`fin2_assignmentMatrix_gammaCounterpart_witness`,
     `fin2_assignmentMatrix_sInf_gammaCounterpart_witness`).
   - [`ZeroOneOracle.lean`](Papers/arxiv_2304_01688/ZeroOneOracle.lean)
     (`Non_Linear_Objective_Functions_OR.tex`, L1532--1602): pseudo-linear $0/1$ reduction, $\alpha$-approximation transfer (`\label{Theo:Approx}`:
     `IsAlphaApproxOn`, `approxGammaCandidate`, `isAlphaApproxOn_gammaCounterpart_of_subproblems`),
     and Lee--Kwon reduction, index count, and pruning (`\label{Theo:RedNumber}`:
     `card_leeKwonIndices_eq`, `gammaCounterpart_pseudoLin_eq_iInf_leeKwonIndices`,
     `gammaCounterpart_pseudoLin_eq_iInf_leeKwonIndices_gt_of_lt`,
     `erratum_redNumber_inner_pruning_counterexample`,
     `erratum_redNumber_distinct_indices_counterexample`).
4. **Section 4 — Practical examples**:
   - [`PracticalExamples.lean`](Papers/arxiv_2304_01688/PracticalExamples.lean)
     (`Non_Linear_Objective_Functions_OR.tex`, L1692--1721): generalized single-machine scheduling
     (`\label{Ex:SchedulingGeneral}`, division-free and positive-divisor repairs, and index-swap
     counterexample).
   - [`QAPExamples.lean`](Papers/arxiv_2304_01688/QAPExamples.lean)
     (`Non_Linear_Objective_Functions_OR.tex`, L1725--1775): four-index QAP threshold
     reformulation (`\label{Prob:QAP_Reform_Two}`, `qapReformTwo`), symmetry cardinality discrepancy
     (`card_qapSymmIdx`, `erratum_qap_symm_card_ne`), and nonzero-diagonal symmetry counterexample.
   - [`QAPSymmetryAndOracle.lean`](Papers/arxiv_2304_01688/QAPSymmetryAndOracle.lean)
     (`Non_Linear_Objective_Functions_OR.tex`, L1765--1780; `Applications_OR.tex`, L419--422,
     L667--671): repaired QAP symmetry reduction (`qap_symmReduced_eq_gammaCounterpart`),
     counterexample to Lee--Kwon pruning on the reduced set $\mathcal{M}$, full $n^4$-tuple
     Lee--Kwon oracle equivalence (`gammaCounterpart_qap_eq_leeKwon`), binary product
     linearization (`eq_mul_iff_mccormick_of_isBinary`), $\Gamma = 1, 2$ multi-$\Gamma$ subproblem
     reuse (`qapLeeKwon_multiGamma_reuse`), and `Fin 2` non-vacuity witness
     (`fin2_qap_symm_and_multiGamma_witness`).
   - [`BinaryQPExamples.lean`](Papers/arxiv_2304_01688/BinaryQPExamples.lean)
     (`Non_Linear_Objective_Functions_OR.tex`, L1922--1964): binary QP over `LowerTriPair` and cardinality discrepancy.
   - [`SeparableQPExamples.lean`](Papers/arxiv_2304_01688/SeparableQPExamples.lean)
     (`Non_Linear_Objective_Functions_OR.tex`, L1995--2030): separable non-concave QP rotated
     second-order cone reformulation, perspective and feasible-set convexity
     (`convexOn_nonConcaveQuadPerspective`, `convex_nonConcaveQuadRepairedIneq`,
     `convex_nonConcaveQuadRepairedFeasible`), and `Fin 1` / `Fin 2` witnesses
     (`fin1_nonConcaveQuad_witness`, `fin2_nonConcaveQuad_witness`).
   - [`DeadlineExamples.lean`](Papers/arxiv_2304_01688/DeadlineExamples.lean)
     (`Non_Linear_Objective_Functions_OR.tex`, L2127--2211): piecewise-linear deadline uncertainty
     $2m + 1$ decomposition (`\label{Ex:UncertainBounds}`, repaired Case (i)/(ii) branches, and
     constraint-swap counterexample).
5. **Electronic Companion / Appendix A & B**:
   - [`VehicleRouting.lean`](Papers/arxiv_2304_01688/VehicleRouting.lean) (`Applications_OR.tex`, L5--27, included by
     `main_OR.tex`): VRPGTW extended digraph (`VRPVertex`, `vrpCustomerDigraph`, `vrpExtDigraph`),
     compiled vs. repaired feasible sets (`vrpCompiledFeasible`, `vrpRepairedFeasible`), flow
     conservation, and deadline reduction.
   - [`VehicleRoutingReuse.lean`](Papers/arxiv_2304_01688/VehicleRoutingReuse.lean) (`Applications_OR.tex`, L42--45):
     multi-$\Gamma$ subproblem reuse theorem (`deadlineRepairedCounterpart_multiGamma_reuse`) and
     `Fin 2` non-vacuity witness (`fin2_vrp_repaired_and_multiGamma_witness`).
   - [`UncertainConstraints.lean`](Papers/arxiv_2304_01688/UncertainConstraints.lean) (`UncertainConstraints_OR.tex`,
     L77--220, included by `main_OR.tex`): uncertain-constraint $\Gamma$-counterpart
     (`gammaConstraintCounterpart`), LP dualization, and concave
     Fenchel dual.
   - [`UncertainConstraintsLinear.lean`](Papers/arxiv_2304_01688/UncertainConstraintsLinear.lean)
     (`UncertainConstraints_OR.tex`, L221--290): linear-uncertainty Fenchel constraint dual
     (`fst_image_linearDualConstraintFeasible_eq`, `gammaConstraintCounterpart_eq_linearDual`,
     `sInf_gammaConstraintCounterpart_eq_sInf_linearDual`, domain-restricted
     `fst_image_linearDualConstraintFeasible_eq_of_eqOn`,
     `gammaConstraintCounterpart_eq_linearDual_of_eqOn`,
     `sInf_gammaConstraintCounterpart_eq_sInf_linearDual_of_eqOn`) and `Fin 2`, $\Gamma = 1$
     witnesses.
