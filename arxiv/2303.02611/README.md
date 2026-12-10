# A Solution to the 1-2-3 Conjecture (`arXiv:2303.02611`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Ralph Keusch, *A Solution to the 1-2-3 Conjecture* (`arXiv:2303.02611`, compiled from `123ConjectureRevisedVersion.tex`, published in *Journal of Combinatorial Theory, Series B*, DOI `10.1016/j.jctb.2024.01.002`).

All definitions, intermediate lemmas, base situations, case reductions, and Theorem 1 are proved unconditionally **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) for finite simple graphs (`[Finite V]`, matching the paper's standing finite-graph setting).

## Source & Attribution

- **Title**: *A solution to the 1-2-3 conjecture*
- **Author(s)**: Ralph Keusch
- **Copyright**: Copyright © 2024 Ralph Keusch (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.02611 (`arXiv:2303.02611v4`); DOI: https://doi.org/10.1016/j.jctb.2024.01.002; Journal of Combinatorial Theory, Series B
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Main Results

- **Main Theorem (`one_two_three_conjecture`, `one_two_three_conjecture_iff`, `exists_edgeWeighting_sum_neighborFinset`)**: every finite simple graph `G` without isolated edges (`G.HasNoIsolatedEdge`, i.e., without connected components isomorphic to $K_2$) admits an edge-weighting $\omega : E(G) \to \{1, 2, 3\}$ whose induced vertex sums properly color $G$ (equivalently, `G.HasVertexColoringWeighting 3 ↔ G.HasNoIsolatedEdge`).
- **Connected Reduction (`exists_edgeWeighting_of_connected_three_le`)**: every finite connected simple graph on at least $3$ vertices admits a vertex-coloring $3$-edge-weighting, obtained by handling degree-$1$ vertices and adjacent degree-$2$ pairs (`LowDegreeCases`) or choosing a shortest internally-disjoint $(N(x) \setminus \{y\})$–$(N(y) \setminus \{x\})$-path and an alternating independent set `R` to dispatch between odd `|B|` (`OddBlueCases`) and even `|B|` (`EvenBlueCases`).
- **Proof Machinery**: every lemma in Sections 2 and 3 of the paper is proved completely, including the maximum-cut auxiliary flow lemma (`MaxCutFlow`, via `TauCeti.Flow` and the algorithmic cut-flipping dichotomy noted in Section 4), greedy odd designated vertex colorings (`DesignatedWeighting`), parity `T`-join bipartite target edge-weightings (`BipartiteWeighting`), alternating bipartitions and pair deletion via Trémaux trees (`Preparations`), and the three base situations (`BasicSituations`, `Rearranging`).

## Module Map

Root re-export umbrella: [`Papers/arxiv_2303_02611/`](Papers/arxiv_2303_02611/) (`Papers.arxiv_2303_02611`).

### Paper Modules (`Papers/arxiv_2303_02611/`)

| Module | Paper Source | Key Declarations |
| :--- | :--- | :--- |
| [`Preparations.lean`](Papers/arxiv_2303_02611/Preparations.lean) | , ,  | `exists_isIndepSet_between_connected_alternating`, `IsGoodRBPartition`, `exists_adj_induce_compl_pair_connected` |
| [`MaxCutFlow.lean`](Papers/arxiv_2303_02611/MaxCutFlow.lean) | , Section 4 remark | `IsEdgeSubsetOrientation`, `MaxCutFlowHom`, `maxCutFlowCap`, `exists_maxCutFlow_or_lt_cutEdgeCount`, `exists_maxCutFlow` |
| [`DesignatedWeighting.lean`](Papers/arxiv_2303_02611/DesignatedWeighting.lean) |  | `exists_odd_designated_coloring_and_edgeWeighting` |
| [`BipartiteWeighting.lean`](Papers/arxiv_2303_02611/BipartiteWeighting.lean) |  | `exists_bipartite_target_edgeWeighting`, `exists_bipartite_target_edgeWeighting_with_path` |
| [`BasicSituations.lean`](Papers/arxiv_2303_02611/BasicSituations.lean) | ,  | `exists_edgeWeighting_of_isGoodRBPartition`, `hasVertexColoringWeighting_of_isGoodRBPartition`, `exists_edgeWeighting_of_remaining_vertex` |
| [`Rearranging.lean`](Papers/arxiv_2303_02611/Rearranging.lean) |  | `exists_edgeWeighting_of_rearranging_induce`, `exists_edgeWeighting_of_rearranging` |
| [`LowDegreeCases.lean`](Papers/arxiv_2303_02611/LowDegreeCases.lean) | Theorem 1 ($\deg = 1$ and $\deg(x)=\deg(y)=2$) | `exists_edgeWeighting_of_deg_one`, `exists_edgeWeighting_of_pair_deg_two`, `exists_edgeWeighting_of_deg_one_or_pair_deg_two` |
| [`OddBlueCases.lean`](Papers/arxiv_2303_02611/OddBlueCases.lean) | Theorem 1 (odd $\lvert B\rvert$ cases) | `exists_edgeWeighting_of_odd_blue` |
| [`EvenBlueCases.lean`](Papers/arxiv_2303_02611/EvenBlueCases.lean) | Theorem 1 (even $\lvert B\rvert$ cases) | `exists_edgeWeighting_of_even_blue` |
| [`Main.lean`](Papers/arxiv_2303_02611/Main.lean) |  (Theorem 1) | `exists_edgeWeighting_of_connected_three_le`, `one_two_three_conjecture`, `one_two_three_conjecture_iff`, `exists_edgeWeighting_sum_neighborFinset` |

### Shared Library Foundations

General, paper-independent foundations built directly on `SimpleGraph.EdgeLabeling`, `SimpleGraph.inducedWeight` (`PaperLib.Combinatorics.SimpleGraph.LocalAntimagic`), and `PaperLib.Combinatorics.SimpleGraph.EdgeWeighting` (`SimpleGraph.EdgeLabeling.IsKWeighting`, `SimpleGraph.HasNoIsolatedEdge`, `SimpleGraph.HasVertexColoringWeighting`):

- [`PaperLib/Combinatorics/SimpleGraph/EdgeWeightColoring.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SimpleGraph/EdgeWeightColoring.lean): induced-weight bridges (`inducedWeight_eq_weightedDegree`, `hasVertexColoringWeighting_iff_inducedWeight`), constant-weight formulas (`inducedWeight_const_nsmul`, `inducedWeight_const`), `IsKWeighting` helpers, additional `HasNoIsolatedEdge` characterizations (cardinality, degree-sum, max-degree, five-way `TFAE`, connected and edgeless graphs), and the $P_3$ witness.
- [`PaperLib/Combinatorics/SimpleGraph/EdgeLabelingGlue.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SimpleGraph/EdgeLabelingGlue.lean): weighted-degree parity calculus, single-edge modification calculus for `EdgeLabeling.update`, edge-disjoint subgraph gluing (`EdgeLabeling.glue`), and induced-subgraph spanning lifts (`EdgeLabeling.liftSpanningCoe`).
- [`PaperLib/Combinatorics/SimpleGraph/TreeParityJoin.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SimpleGraph/TreeParityJoin.lean): parity `T`-joins (`IsTree.existsUnique_parity_edgeSet`, `Connected.exists_parity_edgeSet`), spanning-tree path extensions (`Connected.exists_isTree_le_of_isPath`), four-point tree geodesic avoidance (`IsTree.notMem_uniquePath_or_notMem_uniquePath`), and minimum-distance internally disjoint paths (`Connected.exists_shortest_path_between_sets_avoiding`).

## Formalization Notes

Source: Ralph Keusch, *A Solution to the 1-2-3 Conjecture* (`arXiv:2303.02611`, `123ConjectureRevisedVersion.tex`, DOI `10.1016/j.jctb.2024.01.002`).

## Related formalizations

- [https://github.com/yooeonwoo/one-two-three-conjecture-lean](https://github.com/yooeonwoo/one-two-three-conjecture-lean) — Independent Lean 4 formalization referencing arXiv:2303.02611.
