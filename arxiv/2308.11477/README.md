# An improved column-generation-based matheuristic for learning classification trees

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical formulations and structural theorems in *An improved column-generation-based matheuristic for learning classification trees* (`arXiv:2308.11477v2`).

## Source & Attribution

- **Title**: *An improved column-generation-based matheuristic for learning classification trees*
- **Author(s)**: Krunal Kishor Patel, Guy Desaulniers, Andrea Lodi
- **Copyright**: Copyright © 2023 Krunal Kishor Patel, Guy Desaulniers, Andrea Lodi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.11477 (`arXiv:2308.11477v2`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

All declarations live in `namespace Papers.arxiv_2308_11477` and are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

The formalization covers all mathematical models, propositions, and theorems in Sections 2, 3, 4.1, and 4.2 of `Rev1DTreeCG.tex` (`arXiv:2308.11477v2`):

- **Complete univariate binary decision trees (Section 2)**: Fixed-depth complete binary trees (`Leaf k`, `InternalNode k`), ancestor relations (`IsAncestor`, `IsLeftAncestor`, `IsRightAncestor`), univariate feature-threshold split checks (`SplitCheck F`), candidate split families (`CandidateSplits k F`), root-to-leaf decision paths (`DecisionPath S T l`), row path-following (`FollowsPath`), and unique leaf evaluation (`evalTree`, `existsUnique_leaf_followsPath`).
- **Master problem and redundancy of row-coverage constraints (Sections 2 & 3.2)**: Full integer master problem (`IsMasterOldFeasible`, Model (1)), reduced integer master problem (`IsMasterNewFeasible`, Model (5)), **Lemma 3.1** (`existsUnique_rho_eq_one`, eq. (4)), and **Theorem 3.2** (`rowCoverageEq_of_isMasterNewFeasible` and `isMasterOldFeasible_iff_isMasterNewFeasible`), proving that row-coverage equalities (eq. (1c)) are implied by leaf-partition constraints (eq. (1b)), split-consistency constraints (eq. (1d)), and binary integrality (`x_p ∈ {0, 1}`, `ρ_{j,a} ∈ {0, 1}`, eqs. (1e)–(1f)) for every tree of depth `k ≥ 1`. Also includes a depth-2 sharpness counterexample (`exists_not_rowCoverageEq_without_binaryX`) showing that relaxing `x_p ∈ {0, 1}` breaks Theorem 3.2, and a non-degenerate depth-2, 3-class, 2-feature feasibility witness (`exists_isMasterOldFeasible_depthTwo`).
- **Auxiliary cut-generation separation MIP (Section 3.3)**: Separation model (`IsSeparationFeasible`, `separationObjective`, Model (8)) over active paths `DP*` and split indicators `ψ_a`, forward encoding of any unlabeled row (`rowToSeparation_isFeasible`), backward threshold-interval realization (`realizeUnlabeledRow`, `isSeparationFeasible_realizable`), and cut validity (`separationObjective_le_one_of_isMasterNewFeasible`, `not_isMasterNewFeasible_of_separationObjective_gt_one`).
- **Merged multiclass pricing subproblem (Sections 2 & 3.1)**: Original per-leaf, per-target pricing subproblem (`subOldObjective`, `IsSubOldFeasible`, Model (2)), single merged per-leaf pricing subproblem (`subNewObjective`, `IsSubNewFeasible`, Model (3)), exact path correspondence (`exists_isSubOldFeasible_of_path`, `existsUnique_path_of_isSubOldFeasible`), and pricing optimality equivalence (`exists_isSubNewFeasible_of_path`, `exists_path_weightedReducedCost_ge_of_isSubNewFeasible`, `forall_subNewObjective_le_zero_iff`).
- **Reachable-node equivalence and duplicate-row weight compression (Sections 4.1 & 4.2)**: Reachable internal nodes (`IsReachableNode`), branch equivalence on reachable nodes (`RowEquivalentOnReachable`), invariance of reachable-node sets (`isReachableNode_iff_of_rowEquivalentOnReachable`) and path-following (`followsPath_iff_of_rowEquivalentOnReachable`), and exact invariance of row-coverage constraints (`rowCoverageEq_iff_of_rowEquivalentOnReachable`), master objectives (`weightedMasterObjective_merge_eq`), and subproblem reduced costs (`weightedReducedCost_merge_eq`) under duplicate-row weight aggregation (`mergeWeight`).

**Out of scope**: Sections 4.3–4.5 (as well as the empirical timing and accuracy tables/figures in Section 4.2) report computational runtime benchmarks, solver comparisons (CP-SAT vs. Gurobi), and heuristic initialization experiments on UCI datasets rather than mathematical theorems, and are therefore not formalized.

## Module Structure

| Module | Paper Section | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2308_11477/Tree.lean` | Section 2 | `Leaf`, `InternalNode`, `IsAncestor`, `SplitCheck`, `DecisionPath`, `FollowsPath`, `evalTree`, `existsUnique_leaf_followsPath` |
| `Papers/arxiv_2308_11477/MasterProblem.lean` | Sections 2 & 3.2 (Models (1), (5)) | `IsMasterOldFeasible`, `IsMasterNewFeasible`, `existsUnique_rho_eq_one` (Lemma 3.1), `rowCoverageEq_of_isMasterNewFeasible` (Theorem 3.2), `isMasterOldFeasible_iff_isMasterNewFeasible`, `exists_not_rowCoverageEq_without_binaryX`, `exists_isMasterOldFeasible_depthTwo` |
| `Papers/arxiv_2308_11477/Separation.lean` | Section 3.3 (Model (8)) | `IsSeparationFeasible`, `separationObjective`, `rowToSeparation_isFeasible`, `realizeUnlabeledRow`, `isSeparationFeasible_realizable`, `separationObjective_le_one_of_isMasterNewFeasible` |
| `Papers/arxiv_2308_11477/Subproblem.lean` | Sections 2 & 3.1 (Models (2), (3)) | `weightedReducedCost`, `subOldObjective`, `IsSubOldFeasible`, `subNewObjective`, `IsSubNewFeasible`, `exists_isSubNewFeasible_of_path`, `exists_path_weightedReducedCost_ge_of_isSubNewFeasible`, `forall_subNewObjective_le_zero_iff` |
| `Papers/arxiv_2308_11477/Preprocessing.lean` | Sections 4.1 & 4.2 | `IsReachableNode`, `RowEquivalentOnReachable`, `isReachableNode_iff_of_rowEquivalentOnReachable`, `followsPath_iff_of_rowEquivalentOnReachable`, `mergeWeight`, `weightedMasterObjective_merge_eq`, `weightedReducedCost_merge_eq` |
| `Papers/arxiv_2308_11477/` | All | Public umbrella module re-exporting all five modules |
