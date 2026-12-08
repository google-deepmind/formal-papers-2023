# Scenic Routes in $\mathbb{R}^d$ (`arXiv:2306.14569`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Kamalakar Karlapalem, *Scenic Routes in $R^d$*
(`arXiv:2306.14569`), proved unconditionally under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) on canonical `Mathlib`, `PaperLib`, and `CslibFrontier`
carriers.

## Source & Attribution

- **Title**: *Scenic Routes in $R^d$*
- **Author(s)**: Kamalakar Karlapalem
- **Copyright**: Copyright © 2023 Kamalakar Karlapalem (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.14569 (`arXiv:2306.14569v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Structure

All declarations live in `namespace Papers.arxiv_2306_14569` and are re-exported from
`Papers/arxiv_2306_14569/`.

| Module | Paper Section(s) | Main Contents |
| :--- | :--- | :--- |
| `Papers/arxiv_2306_14569/Defs.lean` | Sections 2–6 | Core definitions: `IsScenicPointFor`, `IsScenicPoint`, `scenicBisector` (via `AffineSubspace.perpBisector`), `scenicIntersections`, `scenicGraph`, `RouteCoversPair`, `IsCompleteScenicRoute`, `WeightedPoint`, `apparentWeight`, `IsWeightedScenicPointFor`, `weightedScenicLocus`, `weightedScenicCircle` (via `EuclideanGeometry.Sphere.apollonius`), `circularArcLength`, `hyperplaneTraversalGraph`, `nodeTransitDist`, `centroidScenicPoint` (via `Finset.centroid`), `ColoredPoint`, `IsTwoColorScenicPoint`, `IsThreeColorScenicPoint`. |
| `Papers/arxiv_2306_14569/Unweighted2D.lean` | Section 2 | Requirement 1 (`scenicGraph_edge_only_scenic`) and segment-endpoint coverage equivalence (`scenicGraph_edge_views_pair_iff_endpoint`); Figure 1 one-red/three-blue triangle and single-edge completeness (`one_red_three_blue_scenic_triangle`, concrete witness `fig1_concrete_nonvacuity`); Requirement 4 repeated-edge bounds for degree-1 vertices and bridges (`closed_walk_visiting_degree_one_not_isTrail`, `closed_walk_visiting_degree_one_repeats_edge`, `closed_walk_using_bridge_repeats_edge`) and zero-repetition of simple cycles (`cycle_has_no_repeated_edges`); Floyd–Warshall APSP correctness and $O(n^3)$ arithmetic query complexity (`scenicGraph_floydWarshall_correct`, `scenicGraph_floydWarshall_query_correct_and_cost`, reusing `CslibFrontier.Algorithms.ShortestPaths.FloydWarshall` and `CslibFrontier.Algorithms.Lean.Query.Arith.FloydWarshall`). |
| `Papers/arxiv_2306_14569/Weighted2D.lean` | Section 3 | Equivalence of equal apparent weights and $w_1 d_2 = w_2 d_1$ (`apparentWeight_eq_iff_isWeightedScenicPointFor`); Apollonius circle/line dichotomy (`weightedScenicLocus_eq_apolloniusLocus`, `weightedScenicLocus_dichotomy`, reusing `PaperLib.Geometry.Euclidean.ApolloniusCircle`); interior/exterior separation of lighter vs. heavier foci (`left_mem_ball_weightedScenicCircle`, `right_notMem_closedBall_weightedScenicCircle`, `dist_left_lt_dist_right_of_weight_lt`); circular arc length triangle inequality, exact chord length `dist_eq_two_mul_radius_mul_sin_half_angle`, and chord-arc inequality (`dist_le_circularArcLength`); near-equal weights curvature limit (`tendsto_apolloniusRadius_atTop_near_equal_weights`); disjoint weighted scenic curves (`disjoint_spheres_of_dist_gt_add`, `disjoint_spheres_of_dist_lt_abs_sub`, `exists_disjoint_weightedScenicLoci_2D`). |
| `Papers/arxiv_2306_14569/HighDim.lean` | Sections 4 & 5 | Exact bisecting hyperplane dimension `d - 1` (`finrank_direction_scenicBisector`, `finrank_direction_scenicBisector_2D`, `finrank_direction_scenicBisector_3D`) and progressive intersection dimension `d - k` (`iInf_scenicBisector_nonempty_and_finrank`, `two_nonparallel_planes_3D_inter_line`, `three_indep_planes_3D_inter_unique_point`, `d_indep_hyperplanes_inter_unique_point`); parallel bisector disjointness and disconnected traversal graphs (`disjoint_scenicBisector_of_parallel`, `exists_disconnected_hyperplaneTraversalGraph`); verified computable descending-degree DFS traversal (`densestStartVertex`, `densestSpanningWalk`, `mem_support_densestSpanningWalk_of_reachable`, `densestSpanningWalk_covers_all_of_connected`). |
| `Papers/arxiv_2306_14569/MultiColorAndBounds.lean` | Sections 6 & 7 | Centroid scenic point convex-hull membership (`centroidScenicPoint_mem_convexHull`, `centroidScenicPoint_union_mem_convexHull`), parallel-axis identity (`sum_dist_sq_eq_centroid_add`), and unique squared-distance optimality (`centroidScenicPoint_minimizes_sum_dist_sq`, `eq_centroidScenicPoint_of_sum_dist_sq_eq`); pairwise multi-color bisector characterization (`isTwoColorScenicPoint_iff_exists_bisector`) and unique planar 3-color circumcenter (`existsUnique_threeColorScenicPoint_2D`); exact combinatorial bounds on scenic lines (`card_twoColorBisectors_le_mul`, `card_twoColorBisectors_le_sq_div_four`, `card_allPairsBisectors_le_choose_two`), planar intersections (`scenicIntersections_finite_and_ncard_le`, `fig2_fig3_intersection_upper_bounds`), and scenic edges (`scenicGraph_edgeSet_finite_and_ncard_le`). |

## Formalization Notes

Because `arXiv:2306.14569` is an introductory overview paper presenting definitions, geometric
characterizations, examples, and open problems in prose without numbered formal theorem
environments, this formalization proves the paper's mathematical definitions, geometric
characterizations, graph-theoretic properties, and complexity bounds directly. The heuristic
visualization pipelines described qualitatively in Sections 2.2 and 3.2 (Min-Max Hull, Densest
Line with alpha shapes, ACU, ACCH, DPE) and empirical map/dataset illustrations (Figures 5, 14,
and 16) do not carry formal pseudocode or correctness proofs in the source and are captured via
their underlying mathematical primitives (Floyd–Warshall APSP, simple-cycle zero-repetition,
circular arc lengths, disjoint weighted curves, and centroid optimality).

The following statement clarifications and verified counterexamples arose when translating
specific prose claims from `arXiv:2306.14569` into Lean 4:

1. **Affine dimension of bisecting hyperplanes in $\mathbb{R}^d$ (Section 5, `arXiv:2306.14569`)**:
   Section 5 refers to the bisecting hyperplane between two points in $\mathbb{R}^d$ as a
   "$d$ dimensional hyperplane" whose pairwise intersections give "$(d - 1)$ hyperplanes" and
   progressively "$(d - 2)$ hyperplanes" down to a "3D plane", line, and point. For distinct
   points $r \ne b \in \mathbb{R}^d$ ($d \ge 1$), the perpendicular bisector has affine dimension
   $d - 1$ (codimension $1$), not $d$ (consistent with Section 4, which states that the
   bisecting plane in $\mathbb{R}^3$ is two-dimensional). The literal dimension-$d$ reading is
   refuted under standard Lean axioms by
   `Papers.arxiv_2306_14569.scenicBisector_finrank_ne_dim` (with concrete $\mathbb{R}^3$
   witness `Papers.arxiv_2306_14569.scenicBisector_finrank_3D_witness`), and the exact
   dimensions $d - 1$ and $d - k$ for $k$ hyperplanes with linearly independent normal vectors
   are proved in `Papers.arxiv_2306_14569.finrank_direction_scenicBisector` and
   `Papers.arxiv_2306_14569.iInf_scenicBisector_nonempty_and_finrank`.

2. **Degree-monotone walks vs. full traversal in the densest hyperplane algorithm (Section 5, `arXiv:2306.14569`)**:
   Section 5 describes the densest hyperplane algorithm as starting from the hyperplane connected
   to the most hyperplanes and moving to other nodes with fewer connections, asserting that this
   generates a connected scenic route whenever the traversal graph is connected. If movement is
   restricted strictly or weakly to non-increasing vertex degrees without backtracking, a walk
   cannot always cover a connected traversal graph:
   `Papers.arxiv_2306_14569.exists_connected_traversal_graph_no_monotone_degree_covering_walk`
   exhibits seven explicit affine lines in $\mathbb{R}^3$ whose hyperplane traversal graph is
   connected (a 7-vertex double-star tree with two degree-3 hubs separated by a degree-2 bridge)
   yet admits no weakly degree-monotone covering walk. Interpreting the algorithm as a
   descending-degree depth-first traversal starting from a maximum-degree vertex
   (`Papers.arxiv_2306_14569.densestSpanningWalk`) restores the claimed connectivity property
   in full generality (`Papers.arxiv_2306_14569.densestSpanningWalk_covers_all_of_connected`
   and `Papers.arxiv_2306_14569.mem_support_densestSpanningWalk_of_reachable`).

3. **Quadratic scenic lines vs. quartic intersections and edges (Section 7, `arXiv:2306.14569`)**:
   Section 7 states that equidistant scenic points produce "on the order of $n^4$ scenic lines in
   2D for $n$ points" and that "for 100 points, 100 million scenic lines are there." For $n$
   points in $\mathbb{R}^2$, each scenic line is the perpendicular bisector of a pair of points,
   so there are at most $|R| \cdot |B| \le \lfloor n^2 / 4 \rfloor$ two-color scenic lines and at
   most $\binom{n}{2}$ all-pairs scenic lines. For $n = 100$, these counts are at most $2500$
   and $4950$, respectively, strictly below $10^8$; this is proved under standard Lean axioms in
   `Papers.arxiv_2306_14569.card_twoColorBisectors_100_lt` and
   `Papers.arxiv_2306_14569.card_allPairsBisectors_100_lt`. The $O(n^4)$ growth occurs instead
   in the bisector intersection set $I_P$ and edge set $E_P$ of the planar arrangement, proved in
   `Papers.arxiv_2306_14569.scenicIntersections_finite_and_ncard_le`
   ($|I_P| \le \binom{|R|\cdot|B|}{2}$ and $32 |I_P| \le n^4$, matching Figures 2 and 3 where
   $26 \le 28$ and $107 \le 120$) and
   `Papers.arxiv_2306_14569.scenicGraph_edgeSet_finite_and_ncard_le`
   ($|E_P| \le m(m - 1)$ and $16 |E_P| \le n^4$).

4. **Union notation for multi-class centroids (Section 6, `arXiv:2306.14569`)**:
   The text writes "the centroid of points $R_P \subset C_P$" when referring to the combined set
   of row-class and column-class points from earlier in Section 6 ("centroid of these two sets of
   points"); this is formalized as the union $R_P \cup C_P$ in
   `Papers.arxiv_2306_14569.centroidScenicPoint_union_mem_convexHull`.
