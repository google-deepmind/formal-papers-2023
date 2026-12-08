# Resource Augmentation Analysis of the Greedy Algorithm for the Online Transportation Problem

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Resource Augmentation Analysis of the Greedy Algorithm for the Online Transportation Problem* (`arXiv:2307.08832`) by Stephen Arndt, Josh Ascher, and Kirk Pruhs.

All definitions, lemmas, and theorems of the paper are formally proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Resource Augmentation Analysis of the Greedy Algorithm for the Online Transportation Problem*
- **Author(s)**: Stephen Arndt, Josh Ascher, Kirk Pruhs
- **Copyright**: Copyright © 2023 Stephen Arndt, Josh Ascher, Kirk Pruhs (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.08832 (`arXiv:2307.08832v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

In the online transportation problem, a finite collection of server sites `s_1, …, s_m` with capacities `a_1, …, a_m` and a sequence of arriving requests `r_1, …, r_n` lie in a (pseudo)metric space `M`. With capacity augmentation factor `k`, the greedy online algorithm `GREEDY_k` gives each server site capacity `k * a_j` and assigns each arriving request to a nearest unfull server site, while the offline benchmark `OPT` is restricted to the unaugmented capacities `a_j`.

The formalization establishes:

1. **Main Upper Bound (`thm:comp. general k`)**: For every `k ≥ 3`, every feasible instance `I` in any `(Pseudo)MetricSpace M`, and every `k`-augmented greedy assignment `σ`,
   `GREEDY_k(I) ≤ (1 + 2 / (k - 2)) * OPT(I)`.
2. **Asymptotically Tight Lower Bound (`thm:kweak_lowerbound`)**: For every `k ≥ 3` and every `ε > 0`, there exists a feasible real-line instance `I` on `ℝ` with positive capacities and a unique `k`-augmented greedy assignment such that every `k`-augmented greedy assignment `σ` satisfies
   `GREEDY_k(I) > (1 + 2 / (k - 2) - ε) * OPT(I)`.

### Modeling Highlights

- **Arbitrary greedy tie-breaking**: `IsGreedyAssignment` allows any valid tie-breaking among equidistant nearest unfull servers. The upper bound holds for *all* greedy assignments, and in the lower bound we perturb the first server site from `-1` to `-1 - δ` (`δ > 0` small) so every distance tie is broken strictly and the lower bound also holds for *all* greedy assignments, with exact optimal cost `OPT(I) = k^{m - 1} (1 + δ)`.
- **Pseudometric generality**: All upper-bound results hold over any `[PseudoMetricSpace M]` (generalizing `[MetricSpace M]`), while the lower-bound construction lives on the canonical metric space `ℝ`.
- **Cycle-breaking lemma (`lemma:2.4`)**: Proved both without assuming `r_i` lies on a cycle (`componentIsTree_after_delete_onlineEdge`, directly powering the tree decomposition) and with the explicit cycle hypothesis (`component_eq_and_isTree_of_inCycle`, showing the connected component of `r_i` is preserved as well as becoming a tree).

## Module Structure

- `Papers/arxiv_2307_08832/Defs.lean`: `TransportationInstance`, `loadBefore`, `totalLoad`, `IsValidAssignment`, `IsFeasible`, `IsGreedyAssignment`, `cost`, `optCost`, plus feasibility, attainment of `optCost`, and existence of greedy assignments.
- `Papers/arxiv_2307_08832/ResponseGraph.lean`: bipartite multigraph representation of the response graph (`RespVertex`, `RespEdge`, `RespEdge.weight`, `RespWalk`, `InCycle`, `ComponentIsTree`) and Lemma `lemma:2.4`.
- `Papers/arxiv_2307_08832/ResponseTree.lean`: inductive `ResponseTree`, `ResponseTree.IsValid`, `TreeDecomposition`, constructive `exists_treeDecomposition`, `TreeDecomposition.edge_partition`, `optCost`, `onCost`, root-to-leaf path distance `LeafPath.length`, `leafDist`, `serverLeafDist`, `rootOnlineServerLeafDist`, `weightedTreeCost`, and `levelRequests`.
- `Papers/arxiv_2307_08832/UpperBound.lean`: Lemmas `lm:edge-bound`, `lm:ld-bound`, `lm:recursive-formula`, `lm:bounded-tree` (`lemma 5`), `lm:ai=1 case`, the server-splitting reduction, and Theorem `thm:comp. general k`.
- `Papers/arxiv_2307_08832/LowerBound.lean`: real-line lower-bound family `lowerBoundInstance`, uniqueness of `lowerBoundGreedy`, exact costs, Theorem `thm:kweak_lowerbound`, and non-degenerate intended-domain witnesses (`nonvacuity_upper_bound`, `nonvacuity_branching_responseTree_and_cycle`).
- `Papers/arxiv_2307_08832/`: top-level module importing all components above.

## Correspondence with Source Paper

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2307_08832.*`) |
| :--- | :--- |
| Theorem 1.1 (`thm:comp. general k`, L168–170) | `greedy_competitive_ratio`, `greedy_cost_le_of_valid` |
| Definition 2.1 (Response Graph, L211–213) | `RespVertex`, `RespEdge`, `RespEdge.weight`, `RespWalk` |
| Lemma 2.2 (`lemma:2.4`, L233–235) | `componentIsTree_after_delete_onlineEdge`, `component_eq_and_isTree_of_inCycle` |
| Definition 2.3 (Tree Decomposition, L245–279) | `ResponseTree`, `ResponseTree.IsValid`, `TreeDecomposition`, `TreeDecomposition.edge_partition`, `exists_treeDecomposition` |
| Definition 2.4 (Adversary Cost of `T`, L297–300) | `ResponseTree.optCost` |
| Definition 2.5 (Online Cost of `T`, L303–306) | `ResponseTree.onCost` |
| Definition 2.6 (Leaf Distance in `T`, L309–313) | `ResponseTree.LeafPath`, `ResponseTree.leafDist`, `ResponseTree.serverLeafDist`, `ResponseTree.rootOnlineServerLeafDist`, `ResponseTree.leafDistAt` |
| Definition 2.7 (Weighted Tree Cost, L316–324) | `ResponseTree.weightedTreeCost`, `ResponseTree.weightedTreeCostAt` |
| Lemma (`lm:edge-bound`, L332–335) | `ResponseTree.online_edge_le_leafDist`, `ResponseTree.online_edge_le_leafDistAt` |
| Lemma (`lm:ld-bound`, L343–346) | `ResponseTree.leafDist_le_weightedTreeCost`, `ResponseTree.leafDistAt_le_weightedTreeCostAt` |
| Lemma (`lm:recursive-formula`, L368–373) | `ResponseTree.weightedTreeCost_eq_level_sum` |
| Lemma (`lm:bounded-tree` / `lemma 5`, L406–409) | `ResponseTree.onCost_le_optCost` |
| Lemma (`lm:ai=1 case`, L422–424) | `greedy_competitive_unitCap`, `greedy_cost_le_unitCap` |
| Theorem (`thm:kweak_lowerbound`, L442–444) | `greedy_competitive_lower_bound` |
