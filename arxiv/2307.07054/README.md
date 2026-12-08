# Local Elimination in the Traveling Salesman Problem (`arXiv:2307.07054v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization (under standard Lean axioms: `propext`, `Classical.choice`, `Quot.sound`)
of the mathematical theory, LP reduced-cost rules, combinatorial edge-elimination and edge-fixing
rules, path-ordering partitions, compressed-tour $k$-opt move reuse, Hamilton-Tutte game trees,
and certificate verification algorithms from
*Local elimination in the traveling salesman problem* (`arXiv:2307.07054v1`).

## Formalization Notes

**Paper:** *Local elimination in the traveling salesman problem*
**Authors:** William Cook, Keld Helsgaun, Stefan Hougardy, and Rasmus T. Schroeder
**Source version:** `arXiv:2307.07054v1` (`tspelim.tex`)

None.

## Source & Attribution

- **Title:** Local elimination in the traveling salesman problem
- **Authors:** William Cook, Keld Helsgaun, Stefan Hougardy, and Rasmus T. Schroeder
- **Copyright:** Copyright © 2023 William Cook, Keld Helsgaun, Stefan Hougardy, and Rasmus T. Schroeder (retained under the source license)
- **Source:** https://arxiv.org/abs/2307.07054 (`arXiv:2307.07054v1`, submitted 2023-07-13)
- **Source Paper License:** Creative Commons Attribution 4.0 International (`CC BY 4.0`, canonical URL: https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties:** The original work is licensed under `CC BY 4.0` and is provided "as-is" without warranties or representations of any kind, as set forth in Section 5 of the Creative Commons Attribution 4.0 International Public License (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice:** The Lean 4 modules under `Papers/arxiv_2307_07054/` and `Papers/arxiv_2307_07054/` together with this `README.md` constitute an AI-generated formalization adapted from the source preprint `arXiv:2307.07054v1`, translating its mathematical definitions, constructions, algorithms, and proofs into machine-checked Lean 4 code. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers the mathematical definitions, propositions, algorithms, and soundness
proofs across the compiled source `tspelim.tex` (`arXiv:2307.07054v1`,
lines 1–1229) and its companion figures (`elim_path1.pdf`, `elim_4opt.pdf`, `elim_HT.pdf`,
`elim_outside.pdf`, `elim_inside.pdf`, `elim_outside2.pdf`, `elim_3opt.pdf`, `elim_fix.pdf`).
All theorems are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)
with zero custom axioms and zero `megatheorem` dependencies.

Empirical benchmark tables and multi-core runtime statistics from external runs of the C solver
(`elim`, `KH-elim`), LKH, Concorde, and CPLEX on large TSPLIB and 100,000-city instances reported
in Section 3 and Tables 1–8 are experimental logs rather than mathematical theorem statements;
the mathematical specifications underlying those computations (TSPLIB `EUC_2D` and `CEIL_2D`
distance norms, Dantzig-Fulkerson-Johnson LP relaxations, reduced-cost elimination and variable
fixing, sparse/fixed subtour LP bound monotonicity, Jonker-Volgenant fast 2-opt elimination,
path-ordering invariance and compressed-tour inside-matching reuse, Hamilton-Tutte search and
certificate verification, and concrete 4-city and 5-city elimination benchmarks) are formalized
in full.

## Section-to-Module Mapping

| Paper Section | Topic | Lean Module | Key Declarations (`namespace Papers.arxiv_2307_07054`) |
|:--- |:--- |:--- |:--- |
| Introduction (lines 96–138), Section 1 (lines 148–153), Section 3.1 (lines 548–550) | Symmetric TSP tours, vertex degrees, tour length, optimality, elimination/fixing, `ContainsAllOptimalTours`, subgraph pruning, TSPLIB `EUC_2D` and `CEIL_2D` norms | `Papers.arxiv_2307_07054.Defs` | `Tour`, `Tour.edgeSet`, `Tour.rotate`, `Tour.reverse`, `Tour.incidentDegree_eq_two`, `Tour.not_triangle_subset_edgeSet`, `Tour.length`, `Tour.IsOptimal`, `exists_isOptimal_tour`, `IsIncompatible`, `IsEliminatedEdge`, `IsFixedEdge`, `ContainsAllOptimalTours`, `Tour.transferDeleteEdges`, `containsAllOptimalTours_deleteEdges`, `euc2dDist`, `ceil2dDist` |
| Introduction (lines 105–116), Section 5.1.4 (lines 1013–1020), Section 5.2.1 (lines 1046–1087) | TSP LP relaxations, dual solutions, reduced costs, weak duality, integrality gap $\Delta = U - L$, DFJ elimination & fixing, sum rule, subtour LP relaxation, sparse/fixed LP bound monotonicity | `Papers.arxiv_2307_07054.LPReducedCost` | `tourIncidence`, `TSPLPRelaxation`, `TSPLPDual`, `TSPLPDual.reducedCost`, `TSPLPDual.lowerBound`, `TSPLPDual.lowerBound_add_reducedCost_le_primal`, `integralityGap`, `isIncompatible_of_sum_reducedCost_gt_gap`, `isEliminatedEdge_of_reducedCost_gt_gap`, `isFixedEdge_of_reducedCost_lt_neg_gap`, `cutEdges`, `Tour.two_le_card_inter_cutEdges`, `subtourLPRelaxation`, `TSPLPRelaxation.restrictSubgraphFixed`, `TSPLPDual.lowerBound_liftRestrictSubgraphFixed` |
| Section 1.1 (`\label{section_witnesses}`, lines 155–177) | $e$-witness families, witness elimination theorem, $e$-centered paths & subwalks (Example 1), endpoint neighbors (Example 2), vertex pairs (Example 3) | `Papers.arxiv_2307_07054.Witnesses` | `IsEdgeWitnessFamily`, `isEliminatedEdge_of_isEdgeWitnessFamily`, `IsEdgeWitnessFamily.refine`, `ceilHalf`, `centerEdgeIdx`, `Walk.IsCenteredPath`, `Walk.IsCenteredSubwalk`, `centeredPathWitnessFamily`, `isEdgeWitnessFamily_centeredPathWitnessFamily`, `isEdgeWitnessFamily_centeredSubwalkWitnessFamily`, `endpointWitnessFamily`, `isEdgeWitnessFamily_endpointWitnessFamily`, `vertexPairWitnessFamily`, `isEdgeWitnessFamily_vertexPairWitnessFamily` |
| Section 2.5 (lines 517–527) & Section 5.1.1 (lines 984–995) | Set witness families, non-pair list elimination, midpoint degree-2 exclusion, full-witness families and bootstrapping | `Papers.arxiv_2307_07054.SetAndFullWitnesses` | `IsSetWitnessFamily`, `isIncompatible_of_isSetWitnessFamily`, `isIncompatible_pair_of_isSetWitnessFamily`, `isIncompatible_of_nonPair_subset`, `not_mem_tour_of_twoEdgePath`, `isIncompatible_twoEdgePath_insert_third`, `twoEdgePathNeighborWitnessFamily`, `IsFullWitnessFamily`, `isEliminatedEdge_of_isFullWitnessFamily`, `isIncompatible_of_isFullWitnessFamily`, `isFullWitnessFamily_of_vertex`, `IsFullWitnessFamily.bootstrap_erase` |
| Section 2.1.2 (`\label{small_incompatible}`, lines 413–450), Section 2.2 (lines 479–492), Section 2.4 (lines 504–515), Section 3.6 (lines 808–819) | Flood's 2-opt condition (Equation (1)), universal 3-opt condition (Equation (2), Figure 7), Jonker-Volgenant fast 2-opt rule (full and sparse), paired $(c, d)$ Tutte conflicts, candidate-set edge fixing (Figure 8) | `Papers.arxiv_2307_07054.SmallIncompatible` | `FloodTwoOptCondition`, `Tour.exists_twoOpt_reconnection`, `isIncompatible_of_floodTwoOptCondition`, `isIncompatible_of_floodTwoOptCondition_top`, `UniversalThreeOptCondition`, `Tour.exists_threeOpt_reconnection`, `isIncompatible_of_universalThreeOptCondition`, `isIncompatible_of_universalThreeOptCondition_top`, `isEliminatedEdge_of_jonkerVolgenant`, `isEliminatedEdge_of_jonkerVolgenant_top`, `isIncompatible_of_pairedTutteConflict`, `edgeFixingCandidateSets`, `isFixedEdge_of_edgeFixingCandidates_incompatible` |
| Section 1.2 (lines 178–208), Section 2.1.1 (lines 346–382), Section 2.1.4 (lines 461–477), Section 5.1.2 (lines 1004–1005) | $k$-opt moves, padding, path systems, $2^{m-1}(m-1)!$ path orderings, outside matchings $O_F(\sigma, \mathbf{b})$, exact $2m$ ordering extensions, local TSP solver reduction & penalty fixing | `Papers.arxiv_2307_07054.KOptMoves` | `KOptMove`, `KOptMove.not_isOptimal`, `KOptMove.padTo`, `LocalKOptMove`, `PathSystem`, `PathOrdering`, `card_pathOrdering`, `PathSystem.outsideEdge`, `PathSystem.outsideMatching`, `PathSystem.compressedTourEdges`, `PathOrdering.restrict`, `PathOrdering.extend`, `card_pathOrdering_extensions`, `KOptMove.ofShorterTour`, `exists_kOptMove_of_shorter_tour_containing_outsideMatching`, `penalizedLength` |
| Section 1.2 (lines 192–210) & Section 2.1.1 (lines 382–401) | Inside matchings, endpoint-circuit compatibility, alternating-cycle gluing, compressed tour $T_F(\sigma, \mathbf{b})$ on $V_F$, path-ordering partition of $\mathcal{T}_F$, inside path cover extraction (Extraction A) | `Papers.arxiv_2307_07054.CompressedTours` | `InsideMatching`, `InsideMatching.IsPerfectMatching`, `InsideMatching.FormsEndpointCircuit`, `InsidePathCover`, `ExternalSegmentSystem`, `gluePathCoverAndExternalSegments`, `PathSystem.compressedTour`, `Tour.pathOrdering`, `PathSystem.orderingClass`, `PathSystem.iUnion_orderingClass`, `extractInsidePathCover` |
| Section 1.2 (lines 192–210) & Section 2.1.1 (lines 382–401) | Tour decomposition into oriented path system and external segment system (Extraction B) | `Papers.arxiv_2307_07054.ExtractionB` | `extractExternalSegmentSystem` |
| Section 1.2 (lines 206–222), Section 2.1.1 (lines 383–411), Section 2.1.3 (lines 452–459), Section 5.1.2 (lines 998–1006) | Nowhere $k$-optimality, Section 1.2 class invariance, compressed-tour inside-matching extraction & reuse, worklist pruning, brute-force small $k$-opt, order-specific Tutte moves | `Papers.arxiv_2307_07054.PathOrderingReuse` | `IsNowhereKOptimal`, `IsNowhereKOptimalByOrdering`, `IsUniformlyNowhereKOptimal`, `KOptMove.added_endpoints_subset_vertexSet`, `KOptMove.applyToSameOrdering`, `isUniformlyNowhereKOptimal_of_exists_in_class`, `extractInsidePathCover_of_compressedMove`, `KOptMove.reuseOnCompressedTour`, `InsidePathCover.reuseOnTopTour`, `isIncompatible_of_compressedTours_covered`, `isIncompatible_of_insideMatchingCoverList`, `bruteForceSmallKOptCovered`, `PathSystem.extendPath`, `PathSystem.pathOrdering_restrict_eq`, `isIncompatible_of_orderSpecificTutteMoves`, `isEliminatedEdge_of_winning_htGameTrees_nowhereKOpt` |
| Section 1.3 (`\label{section_ht}`, lines 224–325), Section 2.2 (lines 489–492), Section 2.3 (lines 494–502), Section 5.1.3 (lines 1007–1011) | Hamilton reveals, paired $(c, d)$ Tutte elimination, Hamilton-Tutte game trees, Algorithm 1, complexity thresholds, 3-edge path look-ahead elimination | `Papers.arxiv_2307_07054.HamiltonTutte` | `hamiltonReveals`, `exists_hamiltonReveal_subset_tour`, `isEliminatedEdge_of_pairedTutteMoves`, `HTGameTree`, `HTGameTree.leafEdgeSets`, `HTGameTree.isEdgeWitnessFamily_leafEdgeSets`, `isEliminatedEdge_of_winning_htGameTrees`, `tutteMoveAlgo`, `hamiltonRevealAlgo`, `hamiltonTutteAlgo`, `isEliminatedEdge_of_hamiltonTutteAlgo_eq_true`, `HTThresholdConfig`, `HTThresholdConfig.maxActiveReveals`, `isIncompatible_threeEdgePath_of_tutteLookahead` |
| Section 4 (`\label{section_certification}`, lines 854–933) | Certificate data structures (`httree`, `htnode`), depth-first verification run, soundness for edge/pair elimination and edge fixing, leaf-omission compression | `Papers.arxiv_2307_07054.Certification` | `HTElimTarget`, `HTCertNode`, `HTCertTree`, `verifyHTCertNode`, `verifyHTCertReveal`, `HTCertTree.verify`, `isIncompatible_of_verifyHTCertNode_eq_true`, `isEliminatedEdge_of_verifyHTCertNode`, `isIncompatible_pair_of_verifyHTCertNode`, `isFixedEdge_of_verifyHTCertNodes`, `HTCertNode.fromHTGameTree`, `verifyHTCertNode_fromHTGameTree_eq_true` |
| Concrete Non-Vacuity Benchmarks | Concrete 4-city quadrangle ($K_4$), sparse $K_4$, and 5-city pentagon ($K_5$) instances exercising all major rules and structures | `Papers.arxiv_2307_07054.Benchmarks` | `quadPerimeterTour`, `quadCrossingTour₁`, `floodTwoOptCondition_quad_diagonals`, `quadTwoOptMove`, `isEliminatedEdge_quad_diag₀₂`, `isOptimal_quadPerimeterTour`, `isFixedEdge_quad_perimeter`, `quadSubtourDual_lowerBound`, `quadZeroDual_lowerBound_lt_liftRestrictSubgraphFixed`, `isEliminatedEdge_quad_diag₀₂_of_jonkerVolgenant`, `isEliminatedEdge_quad_diag₀₂_of_jonkerVolgenant_top`, `universalThreeOptCondition_pent`, `pentPathSystem`, `pentCompressedTour_edgeSet_image`, `exists_extractInsidePathCover_pent`, `isUniformlyNowhereKOptimal_pent`, `card_pathOrdering_extensions_two`, `quadHTGameTree`, `quadHTAlgo_eq_true`, `quadDiagCertTree_verify` |
