# Conflict Optimization for Binary CSP Applied to Minimum Partition into Plane Subgraphs and Graph Coloring

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2303.09632` by Loïc Crombez, Guilherme D. da Fonseca, Florian Fontan, Yan Gerard, Aldo Gonzalez-Lorenzo, Pascal Lafourcade, Luc Libralesso, Benjamin Momège, Jack Spalding-Jamieson, Brandon Zhang, and Da Wei Zheng.

## Source & Attribution

- **Title**: *Conflict Optimization for Binary CSP Applied to Minimum Partition into Plane Subgraphs and Graph Coloring*
- **Author(s)**: Loïc Crombez, Guilherme D. da Fonseca, Florian Fontan, Yan Gerard, Aldo Gonzalez-Lorenzo, Pascal Lafourcade, Luc Libralesso, Benjamin Momège, Jack Spalding-Jamieson, Brandon Zhang, Da Wei Zheng
- **Copyright**: Copyright © 2023 Loïc Crombez, Guilherme D. da Fonseca, Florian Fontan, Yan Gerard, Aldo Gonzalez-Lorenzo, Pascal Lafourcade, Luc Libralesso, Benjamin Momège, Jack Spalding-Jamieson, Brandon Zhang, Da Wei Zheng (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.09632v2 (`arXiv:2303.09632v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

The source paper (`arXiv:2303.09632`) introduces conflict optimization as a general metaheuristic for Binary Constraint Satisfaction Problems (Binary CSPs), reduces minimum partition of a straight-line embedded graph into plane subgraphs to vertex coloring of its segment crossing graph, presents the conflict-optimization framework and team variants (Lasa, Gitastrophe, Shadoks) including Bounded Depth-First Search (BDFS) local recoloring and degeneracy-order easy-vertex peeling (Sections 1–5), and reports experimental benchmarks on CG:SHOP 2022 and DIMACS graphs (Section 6).

This formalization covers all mathematical definitions, reductions, algorithms, invariants, optimality certificates, and prose mathematical claims in Sections 1–5 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), together with concrete non-degenerate witnesses for every major construction. The empirical runtime curves and benchmark tables in Section 6 (Tables 1–2, Figures 2–6) are experimental measurements rather than deductive mathematical claims and are outside the scope of formal proof.

## Modules

Root module: `Papers.arxiv_2303_09632` ([Papers/arxiv_2303_09632/](Papers/arxiv_2303_09632/)), re-exporting five submodules in `namespace Papers.arxiv_2303_09632`:

1. **[PlanePartition.lean](Papers/arxiv_2303_09632/PlanePartition.lean)** — Straight-line segment crossing graph (`crossingGraph`), plane subgraphs (`IsPlaneSubgraph`), plane partitions (`PlanePartition`), bijection with crossing-graph colorings (`planePartitionEquivColoring`), minimum plane subgraph count (`minPlaneSubgraphs_eq_chromaticNumber`), clique optimality certificates (`chromaticNumber_eq_of_isNClique_of_coloring`, `minPlaneSubgraphs_eq_of_clique_of_planePartition`), clique color-fixing invariance (`exists_coloring_extending_clique_iff`), parallel-segments independent sets (`isPlaneSubgraph_parallel_family`), and geometric witnesses (`unitSquareCycleGraph`, `crossingSegmentGraph`, `threeCrossingSegments`).
2. **[BinaryCSP.lean](Papers/arxiv_2303_09632/BinaryCSP.lean)** — General Binary CSP structure (`BinaryCSP`), total and partial evaluations (`IsValidTotal`, `IsValidPartial`), conflict sets $K(i, x)$ (`conflictSet`, `conflictFinset`), weighted conflict sum (`conflictWeight`), conflict-optimizer step (`assignAndUnassign`, `CSPOptimizerState.step`), validity and termination soundness (`isValidPartial_assignAndUnassign`, `CSPOptimizerState.isValidTotal_run_of_unevaluatedEmpty`), and Binary CSP encodings of graph coloring (`coloringCSP`, `coloringCSPValidTotalEquiv`) and low-makespan coordinated motion planning (`motionPlanningCSP`).
3. **[GraphColoringOpt.lean](Papers/arxiv_2303_09632/GraphColoringOpt.lean)** — Valid partial colorings (`PartialColoring`), Step 1 color-class elimination (`eliminateColorClass`, `exists_smallestColorClass_card_le`), conflict score Equation (1) (`conflictScore`, `eConflictScore`), Step 3 vertex insertion (`insertVertex`), stateful optimization loop (`ColoringOptState`, `ColoringOptState.toColoringOfRunEmpty`), team weight schedules (`lasaWeight`, `gitastropheWeight`, `shadoksWeight`, `shadoksExtendedWeight`), Gitastrophe conflict-minimization phase (`conflictScore_ones_eq_card`), infinite-weight frozen-vertex preservation and restart trigger (`insertVertex_preserves_frozen_of_eConflictScore_ne_top`, `eConflictScore_eq_top_all_classes`), and TABUCOL conflict-edge soundness (`conflictEdgeCount_eq_zero_iff_valid`).
4. **[BDFS.lean](Papers/arxiv_2303_09632/BDFS.lean)** — Bounded Depth-First Search (BDFS) order-independent specification (`BDFSRecolors`), executable search (`bdfsSearch`, `bdfsSearch_sound`), monotonicity in depth and adjacency bound (`bdfsRecolors_mono_depth`, `bdfsRecolors_mono_aMax`), main soundness and bounded-distance theorem (`bdfsRecolors_spec`, `bdfsRecolors_card_conflictFinset`, `bdfsRecolors_changed_edist_le`), and a concrete multi-depth witness on `P₅` (`bdfs_pathFive_witness`).
5. **[DegeneracyGreedy.lean](Papers/arxiv_2303_09632/DegeneracyGreedy.lean)** — Degeneracy-order easy-vertex peeling (`IsEasyVertexSet`, `IsPeelingOrder`, `IsMaximalPeelingOrder`), executable reverse-greedy extension (`extendGreedyReverse`), easy-vertex extension and $k$-colorability reduction (`isEasyVertexSet_of_isPeelingOrder`, `colorable_iff_induce_compl_of_isPeelingOrder`), equivalence of maximal peeling with the upstream $k$-core and degeneracy (`compl_maximal_peelingOrder_eq_kCoreVerts`, `colorable_iff_kCore_colorable`, `kCoreVerts_empty_iff_isDegenerate`), ordered greedy / Welsh–Powell / DSATUR bounds (`greedyColoring_le_min_index_degree`, `exists_isWelshPowellOrder`, `exists_dsatur_coloring`), orientation greedy plane partitioning (`segmentOrientation_mem_Ioc`, `exists_orientationGreedy_planePartition`), and a concrete tadpole-graph witness (`degeneracy_easy_vertices_tadpole_witness`).

## Upstream Libraries Reused

- `Mathlib.Combinatorics.SimpleGraph.Coloring.Vertex`, `Clique`, `Metric`, `Hasse`, `CycleGraph`, and `Mathlib.Analysis.Convex.Segment`
- `PaperLib.Geometry.Euclidean.SegmentGraph` (`EuclideanGeometry.SegmentGraph`, `unitSquareCycleGraph`, `crossingSegmentGraph`)
- `PaperLib.Combinatorics.SimpleGraph.Degeneracy` (`SimpleGraph.IsDegenerate`, `SimpleGraph.isSubgraphDegenerate_iff_isDegenerate`)
- `CslibFrontier.Foundations.Combinatorics.SimpleGraph.GreedyColoring` (`SimpleGraph.chromaticNumber_le_maxDegree_add_one`)

## Source-to-Lean Correspondence

| Source location (`main.tex`) | Mathematical item | Lean declaration(s) in `Papers.arxiv_2303_09632` |
| :--- | :--- | :--- |
| §1 (L54–57) | Crossing graph & equivalence of minimum plane partition with vertex coloring | `edgesCross`, `crossingGraph`, `IsPlaneSubgraph`, `PlanePartition`, `planePartitionEquivColoring`, `minPlaneSubgraphs_eq_chromaticNumber` |
| §1 Fig. 1 (L129), §6 (L402) | Clique optimality certificate | `chromaticNumber_eq_of_isNClique_of_coloring`, `minPlaneSubgraphs_eq_of_clique_of_planePartition` |
| §1 (L136–149) | Binary CSP, partial evaluations, $K(i,x)$, weighted conflict optimizer, validity & termination soundness | `BinaryCSP`, `BinaryCSP.IsValidPartial`, `BinaryCSP.conflictSet`, `BinaryCSP.conflictWeight`, `BinaryCSP.assignAndUnassign`, `BinaryCSP.isValidPartial_assignAndUnassign`, `CSPOptimizerState.isValidTotal_run_of_unevaluatedEmpty` |
| §1 (L152–153) | Coordinated motion planning & graph coloring as Binary CSPs | `motionPlanningCSP`, `coloringCSP`, `coloringCSPValidTotalEquiv`, `coloringCSP_conflictSet_eq` |
| §1.1 (L171–173) | Ordered greedy coloring & DSATUR | `greedyColoring`, `greedyColoring_lt_maxDegree_add_one`, `minPlaneSubgraphs_le_crossingGraph_maxDegree_add_one`, `saturationDegree`, `IsDSATURChoice`, `exists_dsatur_coloring` |
| §2 (L197–224, Eq. (1)) | Graph coloring conflict optimization, Step 1 color elimination, conflict score & Step 3 move | `PartialColoring`, `eliminateColorClass`, `eliminateColorClass_conflictSet`, `PartialColoring.conflictScore`, `PartialColoring.insertVertex`, `ColoringOptState.toColoringOfRunEmpty` |
| §2 Options (a)–(d) (L230–236) | Smallest color class & Lasa / Gitastrophe / Shadoks weight schedules | `exists_smallestColorClass_card_le`, `lasaWeight`, `gitastropheWeight`, `shadoksWeight`, `shadoksWeight_strictMono` |
| §3.1 (L260–268) | Parallel segments independent set & orientation greedy | `isPlaneSubgraph_parallel_family`, `segmentOrientation`, `segmentOrientation_mem_Ioc`, `exists_orientationGreedy_planePartition` |
| §3.2 (L272–291) | TABUCOL & PARTIALCOL neighbourhoods | `conflictEdgeCount`, `conflictEdgeCount_eq_zero_iff_valid`, `coloringOfConflictEdgeCountZero` |
| §4.1–4.2 (L299–316) | Welsh–Powell ordering & Gitastrophe conflict-minimization phase | `IsWelshPowellOrder`, `exists_isWelshPowellOrder`, `greedyColoring_le_min_index_degree`, `PartialColoring.conflictScore_ones_eq_card` |
| §5 (L339, L351) | Infinite-weight threshold $q_{\max}$, frozen clique invariance & restart trigger | `shadoksExtendedWeight`, `exists_coloring_extending_clique_iff`, `PartialColoring.insertVertex_preserves_frozen_of_eConflictScore_ne_top`, `PartialColoring.eConflictScore_eq_top_all_classes` |
| §5 Option (e) (L372–379) | Bounded Depth-First Search (BDFS) local recoloring | `BDFSRecolors`, `bdfsRecolors_spec`, `bdfsRecolors_card_conflictFinset`, `bdfsRecolors_changed_edist_le`, `bdfsSearch`, `bdfsSearch_sound` |
| §5 (L382–385) | Degeneracy order, easy vertices, reverse greedy extension & $k$-core reduction | `IsEasyVertexSet`, `IsPeelingOrder`, `extendGreedyReverse`, `isEasyVertexSet_of_isPeelingOrder`, `compl_maximal_peelingOrder_eq_kCoreVerts`, `colorable_iff_kCore_colorable`, `kCoreVerts_empty_iff_isDegenerate` |

## Formalization Notes

- **Distinct-variable Binary CSP constraints (`main.tex:142,144`)**: Consistent with the paper's description of $K(i, x)$ as variables other than $x_i$, `BinaryCSP.allows` constrains distinct variable pairs $i \neq j$, while unary domain restrictions are encoded directly in the dependent domain family `D : ι → Type*`.
- **Counter $q(\cdot)$ conventions (`main.tex:148` vs. `main.tex:216,232`)**: Section 1 defines $q(j)$ as the number of times variable $x_j$ became non-evaluated (formalized in `CSPOptimizerState.unassignCount`), whereas Section 2 defines $q(u)$ as the number of times vertex $u$ has been removed from $S$ (formalized in `ColoringOptState.removalCount`). Both versions are formalized in their respective modules.
- **BDFS ancestor locking and depth-$0$ convention (`main.tex:377`)**: To ensure that recursively recoloring adjacent vertices in a class $C$ cannot undo the placement of $v$ or active ancestors on the recursion stack, `BDFSRecolors` and `bdfsSearch` carry a `locked : Finset V` set (initially `∅`, extended by `insert v locked` at each recursive level). At depth $d = 0$, direct placement into a conflict-free color class is permitted while further recursive calls are disallowed, yielding the exact walk-distance bound `G.edist v w ≤ d`.
- **Infinite weights (`main.tex:235,339,351`)**: Shadoks' infinite-weight rule $w(u) = \infty$ for $q(u) > q_{\max}$ and frozen clique vertices is modeled in `ENNReal` via `shadoksExtendedWeight` and `PartialColoring.eConflictScore`.
