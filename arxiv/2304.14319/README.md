# The Covering Canadian Traveller Problem Revisited (`arXiv:2304.14319`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Niklas Hahn and Michalis Xefteris, *The Covering Canadian Traveller Problem Revisited* (`arXiv:2304.14319`).

## Source & Attribution

- **Title**: *The Covering Canadian Traveller Problem Revisited*
- **Author(s)**: Niklas Hahn, Michalis Xefteris
- **Copyright**: \Copyright{Niklas Hahn and Michalis Xefteris}
- **Source**: https://arxiv.org/abs/2304.14319 (`arXiv:2304.14319v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

All declarations live in `namespace Papers.arxiv_2304_14319` under `Papers/arxiv_2304_14319/`:

| Module | Contents |
| :--- | :--- |
| `Defs.lean` | Complete metric graphs, covering walks, offline optimum `optTourCost`, Hamiltonian tours, `MetricTSPAlg`, `ExplorationInstance`, step-by-step causal `OnlineExplorationAlg`, `CCTPInstance`, step-by-step causal `OnlineCCTPAlg` |
| `ShortCut.lean` | Algorithm 2 (`shortCutScan`, `shortCutWalk`, `shortCutUnvisited`), cost bound `≤ 2 · tourCost`, unvisited-set bound `|U_s| ≤ k + 1`, prefix causality |
| `Reduction.lean` | Algorithm 3 (`knownGraph`, `compressedGraph`, `compressedWeight`, `compressedInstance`, `opt_compressedInstance_le`, `expandWalk`), Algorithm 1 (`compressAndExplore`), **Theorem 1** (`compressAndExplore_isCompetitive`, `reduction`) |
| `Christofides.lean` | Real-weighted Christofides 5-step algorithm (`IsChristofidesTour`, `christofidesTourReal`, `metricTSPAlgOfChristofides`, `christofidesAlg`) and its `3/2`-approximation proof |
| `NearestNeighbor.lean` | Rosenkrantz–Stearns–Lewis (1977) Nearest Neighbor bound (`Real.log m + 1/2`), deterministic causal `nearestNeighborAlg`, and tie-breaking cost characterization |
| `Hurkens.lean` | Hurkens graph family `G_p` (`HurkensVert`, `hurkensGraph`, `hurkensDist`, `hurkensInstance`), recursive NN sequence `hurkensNNSeq`, **Lemma 1** (`hurkens_nn_tour`) |
| `HurkensPlus.lean` | Augmented graph family `G_p^+` (`hurkensPlusMetric`, `hurkensPlusUnblocked`, `hurkensPlusBlocked`, `hurkensPlusInstance`), exact blocked count `2 · (2^p - 1)^2`, exact offline optimum `2 + 3 · (2^p - 1)` |
| `CNN.lean` | `CNN` algorithm (`cnnAlgOf`, `cnnAlg`), **Corollary 1** (`cnn_isCompetitive`, `cnn_isCompetitive_log`, `cnn_competitive_isBigO_log`), zig-zag Christofides witness (`cnnTightAlg`), **Theorem 2** (`cnn_tightness_lower_bound`, `hurkensPlus_blocked_unbounded`) |
| `Example.lean` | **Example 1** (`example1Instance`, `example1_shortCut_support`, `example1_shortCut_unvisited`, `example1_compressed_shortcut_edge`), `k ≥ n - 1` **Remark** (`remark_k_ge_n_sub_one`), and joint non-vacuity witness (`joint_nonvacuity_witness`) |

## Mapping from Paper Results to Lean Declarations

| Paper Item (`main.tex`) | Lean Declaration(s) (`Papers.arxiv_2304_14319.*`) |
| :--- | :--- |
| Section 3: Metric TSP, $k$-CCTP, Online Graph Exploration, competitive ratio | `CompleteMetricGraph`, `IsCoveringWalk`, `optTourCost`, `MetricTSPAlg`, `ExplorationInstance`, `OnlineExplorationAlg`, `CCTPInstance`, `OnlineCCTPAlg` |
| Algorithm 1 (`comp_expl`) | `compressAndExplore`, `compressAndExploreWalk` |
| Algorithm 2 (`shortcut`) | `shortCutScan`, `shortCutWalk`, `shortCutUnvisited`, `walkLength_shortCutWalk_le`, `card_shortCutUnvisited_le` |
| Algorithm 3 (`compress`) | `knownGraph`, `compressedGraph`, `compressedWeight`, `compressedInstance`, `opt_compressedInstance_le`, `expandWalk` |
| **Theorem 1** (`\label{reduction}`, L175–202) | `compressAndExplore_isCompetitive`, `reduction` |
| Remark ($k \ge n - 1$, L295–297) | Handled uniformly in `compressAndExplore_isCompetitive` / `reduction`; explicitly witnessed on `G_2^+` (`n = 8, k = 18`) by `remark_k_ge_n_sub_one` |
| **Example 1** (`\label{example:CAE}`, L299–467) | `example1Instance`, `example1_shortCut_support`, `example1_shortCut_unvisited`, `example1_compressed_shortcut_edge` |
| Christofides `3/2`-approximation (Section 3 & Section 5) | `IsChristofidesTour`, `tourCost_le_three_halves_opt_of_isChristofidesTour`, `metricTSPAlgOfChristofides_isApprox`, `christofidesAlg_isApprox` |
| Nearest Neighbor $O(\log m)$ exploration (Rosenkrantz–Stearns–Lewis 1977) | `tourCost_le_log_add_half_of_nn`, `walkLength_le_log_add_half_opt_of_isNearestNeighborWalk`, `nearestNeighborAlg`, `nearestNeighborAlg_isCompetitiveOn` |
| **Corollary 1** (L473–478) | `cnnAlgOf_isCompetitive`, `cnn_isCompetitive`, `cnn_isCompetitive_log`, `cnn_competitive_isBigO_log` |
| **Lemma 1** (`\label{lem:hurkens}`, L667–687) | `HurkensVert`, `hurkensGraph`, `hurkensInstance`, `hurkensNNSeq`, `hurkens_nn_tour` |
| **Theorem 2** (L483–674) | `hurkensPlusInstance`, `hurkensPlusInstance_blocked_ncard`, `hurkensPlusInstance_opt`, `cnnTightAlg`, `cnnTightAlg_isCompetitive`, `cnnTightAlg_cost_hurkensPlus`, `cnn_tightness_lower_bound`, `hurkensPlus_blocked_unbounded` |
| Joint non-vacuity witness | `joint_nonvacuity_witness` |

## Upstream Reuse (`Mathlib` & `CslibFrontier`)

- **`CslibFrontier.Foundations.Combinatorics.SimpleGraph.MetricGraph.Basic`**: `SimpleGraph.walkLength`, `SimpleGraph.vertexDist`, `SimpleGraph.vertexDist_le`, `SimpleGraph.exists_isPath_walkLength_eq_vertexDist`, `SimpleGraph.walkLength_append`, `SimpleGraph.walkLength_reverse`.
- **`CslibFrontier.Algorithms.Lean.TSP.Walk`**: `Cslib.Algorithms.Lean.TSP.walkCost` and its triangle-inequality / sublist properties.
- **`CslibFrontier.Algorithms.Lean.Kruskal.Basic`**: `kruskalEdges`, `kruskal_isAcyclic`, `kruskal_card`, `kruskal_totalWeight_le_spanning`, `kruskal_connected`.
- **`CslibFrontier.Algorithms.Lean.Euler.{Circuit,Handshake}`**: `IsEulerCircuit`, `exists_isEulerCircuit`, `degree_even_of_isEulerCircuit`, `even_card_odd_degree`.
- **`CslibFrontier.Algorithms.Lean.TSP.{Christofides,PerfectMatching}`** & **`CslibFrontier.Algorithms.Lean.VertexCover.Matching`**: `oddDegreeVertices`, `IsPerfectMatchingOn`, `allPerfectMatchings` (adapted from `ℕ`-weighted to `ℝ`-weighted metric graphs in `Christofides.lean`).
- **`Mathlib`**: `SimpleGraph`, `SimpleGraph.Walk`, `Asymptotics.IsBigO`, `Real.log`, `Finset`, `Fintype`, `List`, `Sym2`.

## Modeling & Scope Notes

- **Explicit non-asymptotic bounds**: Corollary 1 is proved with explicit bound `Real.log (k + 1) + 7 / 2` for all `k : ℕ`, `9 * Real.log k` for all `k ≥ 2`, and `Asymptotics.IsBigO` (`O(log k)`). Theorem 2 is proved for a single deterministic causal `CNN` realization (`cnnTightAlg`) that simultaneously satisfies Corollary 1 on all instances and achieves exact cost `(p + 4) * 2^(p - 1)` vs. `OPT = 6 * 2^(p - 1) - 1` on `G_p^+` for every `p ≥ 1`, giving explicit lower bounds `(1 / (12 * Real.log 2)) * Real.log k_p` and `(1 / (6 * Real.log 2)) * Real.log n_p` with `k_p = 2 * (2^p - 1)^2` unbounded.
- **Compressed graph representation**: In Algorithm 3 (`Compress`), between two vertices of `U_s` there can be a direct edge and/or a shortest-path edge `P_{i,j}` through visited vertices. Keeping the minimum weight of the available direct edge and `P_{i,j}` yields an equivalent simple weighted graph (`compressedGraph`, `compressedWeight`) with identical shortest-path distances and optimal covering-walk cost.
- **Polynomial-time remark**: Matching `CslibFrontier.Algorithms.Lean.TSP.Christofides`, `minPerfectMatchingReal` uses exhaustive search over perfect matchings on odd-degree vertices; the informal closing remark about polynomial running time (`main.tex:765`) is not certified at a machine-complexity level, while approximation ratios, competitive ratios, and step-by-step online causality are formally verified.
