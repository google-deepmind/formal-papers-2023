# Lower Bounds for Non-Adaptive Shortest Path Relaxation (`arXiv:2305.09230`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of David Eppstein's *Lower Bounds for Non-Adaptive Shortest Path Relaxation* (`arXiv:2305.09230`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Lower Bounds for Non-Adaptive Shortest Path Relaxation*
- **Author(s)**: David Eppstein
- **Copyright**: Copyright © 2023 David Eppstein (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.09230 (`arXiv:2305.09230v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

A *non-adaptive* (oblivious) shortest-path relaxation algorithm fixes a sequence of directed edges of a graph $G$ (deterministically or drawn from a distribution independent of the edge weights) and relaxes each edge in turn from the standard Bellman–Ford initialization. This formalization proves all deterministic and randomized lower bounds in `arXiv:2305.09230` (Sections 2–4), matching the paper's proof structure:

1. **Complete graphs, deterministic (Section 2)**: $(1/6 - o(1)) n^3$ lower bound (exact integer bound $n^3 \le 6 |\sigma| + n$) via greedy adversarial even-position path selection, even for $\{0,1\}$-valued weights.
2. **Reduced cost & Yao's principle (Section 3)**: reduction of high-probability randomized step counts to expected reduced cost via appending Bellman–Ford, exact minimax equality (attained over all real no-negative-cycle weights $W_G$ and finite relaxation sequences $\Sigma_G$) via finite tight-edge reduction and von Neumann's minimax theorem, and the $(1/12 - o(1)) n^3$ randomized lower bound on complete directed graphs.
3. **Rearrangeable non-blocking networks & incomplete graphs (Section 4)**: complete bipartite networks $K_{c,c}$, general 3-stage Clos networks proved via König's bipartite multigraph edge-coloring theorem, Clos capacity squaring ($3cn - 2c^2$ vertices, $3cm$ edges), recursive Beneš/Beizer $O(c \log c)$ networks, iterated Clos networks ($O(c)$ vertices, $O(c^{1+\varepsilon})$ edges), and the $\Omega(mn / \log n)$ general and $\Omega(mn)$ dense ($m = \Omega(n^{1+\varepsilon})$) lower bounds for incomplete directed graphs.

## Formalized Results (1:1 Mapping to `main.tex`)

All declarations live in `namespace Papers.arxiv_2305_09230` under `Papers/arxiv_2305_09230/`.

| Source Item (`main.tex`) | Module | Lean Declaration(s) |
| :--- | :--- | :--- |
| Theorem 1 (`thm:complete-deterministic`, L83–86) | `CompleteDeterministic.lean` | `complete_deterministic_lower_bound_exact`, `complete_deterministic_lower_bound_exact_of_all`, `complete_deterministic_lower_bound_real`, `complete_deterministic_lower_bound` |
| Lemma 1 (L110–112) | `YaoMinimax.lean` | `reduced_cost_conversion_quant`, `reduced_cost_conversion` |
| Corollary 1 (`cor:red`, L118–121) | `YaoMinimax.lean` | `reduced_cost_lower_bound_transfer` |
| Definition 1 (L125–127) | `Defs.lean`, `YaoMinimax.lean` | `ValidWeight`, `ValidRelaxSeq`, `WeightDist`, `RandRelaxAlg`, `ValidRandRelaxAlg`, `expectedReducedCost`, `distExpectedReducedCost`, `relaxErrorProb` |
| Lemma 2 (`lem:yao`, L129–135) | `YaoMinimax.lean` | `yao_minimax_attained`, `yao_minimax_principle` |
| Corollary 2 (`cor:yao`, L141–144) | `YaoMinimax.lean` | `yao_lower_bound` |
| Theorem 2 (`thm:complete-random`, L150–153) | `CompleteRandom.lean` | `complete_random_expected_reduced_cost`, `complete_random_lower_bound_quant`, `complete_random_lower_bound` |
| Definition 2 (L179–181) | `NonBlockingNetworks.lean` | `DirectedNetwork`, `IsPartialMatching`, `DirectedNetwork.IsRearrangeableNonBlocking`, `DirectedNetwork.isRearrangeableNonBlocking_iff_perm` |
| Observation 3 (L183–185) | `NonBlockingNetworks.lean` | `completeBipartiteNetwork`, `card_completeBipartiteNetwork`, `edgeCount_completeBipartiteNetwork`, `completeBipartiteNetwork_isRearrangeableNonBlocking` |
| Lemma 4 (`lem:expander`, L187–190) | `NetworkBounds.lean` | `exists_benesNetwork`, `exists_nonBlockingNetwork_clog`, `exists_nonBlockingNetwork_log` |
| Lemma 5 (`lem:clos`, L201–205) | `NonBlockingNetworks.lean` | `closNetwork`, `card_closVertex`, `edgeCount_closNetwork`, `closNetwork_isRearrangeableNonBlocking`, `clos_lemma` |
| Corollary 3 (`cor:clos`, L217–220) | `NetworkBounds.lean` | `exists_nonBlockingNetwork_pow` |
| Theorem 3 (L228–230) | `NetworkLowerBound.lean`, `IncompleteGraphs.lean` | `network_graph_lower_bound`, `incomplete_graph_lower_bound_dense`, `incomplete_graph_lower_bound_sparse`, `incomplete_graph_lower_bound` |

Concrete non-vacuity witnesses (`witness_complete_deterministic_K3`, `witness_complete_random_K3`, `witness_clos_capacity4`, `witness_incomplete_graph_params`) are included in `IncompleteGraphs.lean`.

## Module Architecture

- `Papers/arxiv_2305_09230/`: top-level public barrel importing all nine submodules.
- `Papers/arxiv_2305_09230/Defs.lean`: directed edges, loopless complete digraphs, directed walks, absence of reachable negative cycles, shortest-path distances, relaxation execution (`Cslib.Algorithms.Lean.BellmanFord`), reduced cost, and round-robin Bellman–Ford.
- `Papers/arxiv_2305_09230/TightEdges.lean`: tight-edge reachability, `{0,1}` tight-edge indicator weights, path weights, greedy subsequence hitting times, and the injective offset-sum lemma.
- `Papers/arxiv_2305_09230/CompleteDeterministic.lean`: Section 2 Theorem 1.
- `Papers/arxiv_2305_09230/YaoMinimax.lean`: Section 3 Definition 1, Lemma 1, Corollary 1 (`cor:red`), finite tight-edge reduction, Lemma 2 (`lem:yao`), and Corollary 2 (`cor:yao`).
- `Papers/arxiv_2305_09230/CompleteRandom.lean`: Section 3 Theorem 2.
- `Papers/arxiv_2305_09230/NonBlockingNetworks.lean`: Section 4 Definition 2, Observation 3 ($K_{c,c}$), general 3-stage Clos networks via König's theorem, and Lemma 5 (`lem:clos`).
- `Papers/arxiv_2305_09230/NetworkBounds.lean`: Section 4 Lemma 4 (`lem:expander`) and Corollary 3 (`cor:clos`).
- `Papers/arxiv_2305_09230/NetworkLowerBound.lean`: augmented network-plus-circulant-bipartite digraphs, simple-path stitching, and sequential disjoint-edge hitting-time lower bounds.
- `Papers/arxiv_2305_09230/IncompleteGraphs.lean`: Section 4 Theorem 3 (sparse and dense regimes) and concrete non-vacuity witnesses.

## Upstream Reuse

- **`Cslib` & `CslibFrontier`**:
  - `Cslib.Algorithms.Lean.BellmanFord.{relax, init, relax_le, relax_apply_le, init_self}` (`CslibFrontier.Algorithms.Lean.BellmanFord.Basic`)
  - `Cslib.Probability.exists_isMinimaxValue`, `Cslib.Probability.PMF.{errorProb, errorProb_nonneg, exists_errorProb_le, ofStdSimplex}` (`CslibFrontier.Probability.Minimax`, `CslibFrontier.Probability.Minimax.Value`)
  - `Cslib.Probability.PMF.{uniformOfFinset, uniformOfFinset_apply, mem_support_uniformOfFinset_iff}` (`Cslib.Probability.PMF`)
- **`TauCeti`**:
  - `Graph.IsBipartition.exists_matching_partition_iff_forall_incidenceCount_le` (`TauCeti.Combinatorics.Graph.Matching.EdgeColoring`, König's bipartite multigraph edge-coloring theorem)
  - `Graph.IsBipartition`, `Graph.IsMatching`, `Graph.incidenceCount` (`TauCeti.Combinatorics.Graph.{Bipartition, Matching.Basic, Incidence.Basic}`)
- **`Mathlib`**: `Digraph`, `Graph`, `PMF`, `Real.log`, `Real.rpow`, `Nat.clog`, `Nat.sqrt`, `Finset`, `Fintype`.
