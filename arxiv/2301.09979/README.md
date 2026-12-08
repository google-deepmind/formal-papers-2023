# General Sharp Upper Bounds on the Total Coalition Number (`arXiv:2301.09979`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of János Barát and Zoltán L. Blázsik, *"General sharp upper bounds on the
total coalition number"* (`arXiv:2301.09979`). Every definition, construction, lemma, theorem,
corollary, and remark in the paper is proved in `Papers/arxiv_2301_09979/` under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero additional axioms or open-conjecture
hypotheses.

## Formalization Notes

Notes recorded during the Lean 4 formalization of János Barát and Zoltán L. Blázsik, *"General
sharp upper bounds on the total coalition number"* (`arXiv:2301.09979`).

### 1. Statement Discrepancy: Connected Optimal Total Coalition Graphs at $\Delta(G) = 2$ (Section 5, line 347)

- **Source location**: `JBarat_ZLBlazsik_General_sharp_upper_bounds_on_the_total_coalition_number.tex`,
  Section 5, lines 344–347 (`arXiv:2301.09979`).
- **Source statement**: After showing that for $\Delta(G) = 2$ and $TC(G) = 4$ every optimal total
  coalition graph belongs to $\{C_4, \overline{C_4}, P_4\}$ and that all three occur (Figure
  , which uses disconnected unions with $C_4$), line 347 states:
  > *"However, it is straightforward that only $C_4$ is possible if $G$ is connected."*
- **Observation**: The connected 8-cycle $C_8$ (`SimpleGraph.cycleGraph 8` on `Fin 8`) is finite,
  connected, and isolate-free with $\Delta(C_8) = 2$ and $TC(C_8) = 4$, yet admits optimal
  4-part total coalition partitions realizing all three candidate graphs:
  1. $C_4$: $\{\{0, 4\}, \{1, 5\}, \{2, 6\}, \{3, 7\}\}$.
  2. $\overline{C_4} \simeq 2K_2$: $\{\{0, 1, 4\}, \{2, 3, 6\}, \{5\}, \{7\}\}$, where
     $\{0, 1, 4\} \cup \{5\}$ and $\{2, 3, 6\} \cup \{7\}$ are total coalitions and no other pair is
     total dominating.
  3. $P_4$: $\{\{5\}, \{0, 1, 4\}, \{2, 3, 7\}, \{6\}\}$, whose total coalitions are precisely
     $(\{5\}, \{0, 1, 4\})$, $(\{0, 1, 4\}, \{2, 3, 7\})$, and $(\{2, 3, 7\}, \{6\})$.
- **Formalization**:
  - The unrestricted three-case classification for all finite isolate-free graphs with
    $\Delta(G) = 2$ and $TC(G) = 4$ is proved faithfully in
    `Papers.arxiv_2301_09979.totalCoalitionGraph_cases_of_maxDegree_eq_two`
    (`OptimalGraphs.lean`).
  - Feasibility of all three candidates is proved in
    `Papers.arxiv_2301_09979.exists_optimal_totalCoalitionGraph_of_maxDegree_two`
    (`SmallDeltaRealizations.lean`).
  - The connected counterexample $G = C_8$ satisfying all standing hypotheses (`Connected`,
    `HasNoIsolatedVertices`, `maxDegree = 2`, `totalCoalitionNumber = 4`) and realizing optimal
    total coalition graphs isomorphic to `(cycleGraph 4)ᶜ` and `pathGraph 4` (neither isomorphic to
    `cycleGraph 4`) is verified in
    `Papers.arxiv_2301_09979.exists_connected_optimal_totalCoalitionGraph_not_iso_cycleGraph_four`
    (`SmallDeltaRealizations.lean`).

### 2. Proof-Detail Notes (Theorems Unchanged)

1. **Vertex choice in the center-clique step of  (Section 4, line 320)**:
   In the proof that any two star centers $s \ne s' \in S$ are adjacent in $TCG(G, \Psi)$, line 320
   writes *"Suppose on the contrary that for some $s \ne s' \in S$ the edge $ss'$ is missing ...
   Thus the partition class $C_{s'}$ corresponding to $s'$ does not intersect $N(v)$"*, referring
   back to a fixed vertex $v$ not dominated by $C_s$. An arbitrary $v$ undominated by $C_s$ could
   still be dominated by $C_{s'}$; instead, since $C_s \cup C_{s'}$ is not a total dominating set
   when $ss'$ is missing, one chooses $v$ undominated by $C_s \cup C_{s'}$, for which neither $C_s$
   nor $C_{s'}$ intersects $N(v)$, and the rest of the counting argument goes through verbatim.
   This is how `Papers.arxiv_2301_09979.totalCoalitionGraph_iso_starClique_of_card_parts_eq`
   (`StarDecomposition.lean`) proves `hs_adj_s`.
2. **Leaf count in the $(\Delta, \nu) = (5, 4)$ branch of  (Section 4, line 331)**:
   In the proof of , line 331 states *"Since $\Delta(G) \ge 5$, the number of
   leaves in both cases are at least 3"*. When $\Delta(G) = 5$ and
   $\nu(H) = \lceil(\Delta(G) + 2)/2\rceil = 4$, each of the 4 stars has $(5 + 1)/2 = 3$ vertices,
   hence **2 leaves** rather than 3. For 2 leaves per star, cross-star leaf edges are still ruled
   out by maximum-matching augmentation, while intra-star leaf edges are ruled out via
    (`isVertexCover_neighborSet_of_degree_eq_maxDegree`, exactly as the authors
   note in Section 5 lines 356–359 for $\Delta = 4$ and $(\Delta, \nu) = (3, 2)$) because $\nu \ge 2$
   gives another star center of degree $\Delta(G)$ whose neighborhood is a vertex cover disjoint from
   both leaves. `StarDecomposition.lean` handles both $\Delta - \nu \ge 2$ and
   $(\Delta - \nu = 1 \land \nu \ge 2)$ uniformly, so 
   (`totalCoalitionGraph_unique_of_odd_ge_five`) holds as stated for all odd $\Delta(G) \ge 5$.

## Source & Attribution

- **Title**: *General sharp upper bounds on the total coalition number*
- **Author(s)**: János Barát, Zoltán L. Blázsik
- **Copyright**: Copyright © 2023 János Barát, Zoltán L. Blázsik (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.09979 (`arXiv:2301.09979v3`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Canonical Carriers

Graphs are represented using Mathlib's `SimpleGraph V` on finite vertex types (`[Fintype V]`),
vertex partitions via `Finpartition (Finset.univ : Finset V)`, and total domination, matchings,
degrees, vertex covers, cycles, paths, and complete multipartite graphs via existing `Mathlib` and
`PaperLib` carriers (`SimpleGraph.IsTotalDominatingSet`, `SimpleGraph.HasNoIsolatedVertices`,
`SimpleGraph.IsMatchingSet`, `SimpleGraph.maxMatchingSize`, `SimpleGraph.maxDegree`,
`SimpleGraph.minDegree`, `SimpleGraph.IsVertexCover`, `SimpleGraph.cycleGraph`,
`SimpleGraph.pathGraph`, `SimpleGraph.completeBipartiteGraph`, `SimpleGraph.IsCompleteMultipartite`).

All declarations live inside `namespace Papers.arxiv_2301_09979` and are re-exported by
`Papers/arxiv_2301_09979/`:

- **`Basic.lean`** (Sections 1–2):
  - `IsTotalCoalition`, `IsTotalCoalitionPartition`, `totalCoalitionGraph`, `totalCoalitionNumber`,
    `IsOptimalTotalCoalitionPartition`, `finpartitionOfIndexed`, `starCliqueGraph`.
  - `totalCoalitionGraph_maxDegree_le`: $\Delta(TCG(G, \Psi)) \le \Delta(G)$.
  - `totalCoalitionGraph_maxMatchingSize_le`:
    $\nu(TCG(G, \Psi)) \le \Delta(G)$.
  - `forall_of_totalCoalitionGraph_maxMatchingSize_eq` and
    `eq_of_totalCoalitionGraph_maxMatchingSize_eq`: when
    $\nu(TCG(G, \Psi)) = \Delta(G)$, every matching edge has combined class size $|V(G)|/\Delta(G)$
    and $|\Psi| = 2\Delta(G)$.
  - `isVertexCover_neighborSet_of_degree_eq_maxDegree`: the neighborhood of any
    degree-$\Delta(G)$ vertex in $TCG(G, \Psi)$ is a vertex cover.
  - `exists_totalCoalitionGraph_iso` (Section 2, lines 126–155): every finite isolate-free graph is
    isomorphic to $TCG(H, \pi)$ for a finite isolate-free graph $H$ and total coalition partition
    $\pi$.
- **`QuadraticBounds.lean`** (Section 3):
  - `card_parts_le_maxMatchingSize_mul`: $|\Psi| \le m(\Delta(G) - m + 2)$ for
    $m = \nu(TCG(G, \Psi))$.
  - `totalCoalitionNumber_mul_four_le`, `totalCoalitionNumber_le_div_four`, and
    `totalCoalitionNumber_le_real`:
    $TC(G) \le \left(\frac{\Delta(G) + 2}{2}\right)^2$.
  - `totalCoalitionNumber_le_of_odd_maxDegree`:
    $TC(G) \le \frac{\Delta(G) + 1}{2}\cdot\frac{\Delta(G) + 3}{2}$ for odd $\Delta(G)$.
- **`MinMaxBounds.lean`** (Sections 3–4):
  - `totalCoalitionGraph_maxMatchingSize_le_minDegree`:
    $\nu(TCG(G, \Psi)) \le \delta(G)$.
  - `totalCoalitionNumber_le_minMax`:
    $TC(G) \le \delta(G)(\Delta(G) - \delta(G) + 2)$ when
    $\delta(G) < \lfloor(\Delta(G) + 2)/2\rfloor$.
  - `not_minDegree_lt_of_maxDegree_eq_one` (Section 4 remark, lines 290–292).
  - `totalCoalitionNumber_le_add_one_of_minDegree_eq_one` and
    `totalCoalitionNumber_le_two_mul_of_minDegree_eq_two`.
- **`Constructions.lean`** (Sections 3–4):
  - `threeBlockGraph` and `threeBlockPartition`: the unified three-block construction achieving
    exact maximum degree, exact minimum degree, and $s(k + 1)$ total coalition classes.
  - `exists_totalCoalitionNumber_sharp`, `exists_totalCoalitionNumber_sharp_real`, and
    `exists_totalCoalitionNumber_sharp_of_one_le` ( and Section 3 remark,
    lines 217–219).
  - `exists_totalCoalitionNumber_minmax_sharp` and `exists_totalCoalitionNumber_minmax_of_two_le`.
- **`StarDecomposition.lean` & `OptimalGraphs.lean`** (Sections 4–5):
  - `totalCoalitionGraph_iso_starClique_of_card_parts_eq`: structural isomorphism to
    `starCliqueGraph ν (Δ - ν + 1)`.
  - `totalCoalitionGraph_iso_of_even_ge_six` and `totalCoalitionGraph_unique_of_even_ge_six`.
  - `maxMatchingSize_of_odd_optimal`, `totalCoalitionGraph_iso_of_odd_ge_five_eq_left`,
    `totalCoalitionGraph_iso_of_odd_ge_five_eq_right`, and
    `totalCoalitionGraph_unique_of_odd_ge_five`.
  - `totalCoalitionGraph_iso_of_maxDegree_eq_one` ($\Delta = 1$),
    `totalCoalitionGraph_cases_of_maxDegree_eq_two` ($\Delta = 2$),
    `totalCoalitionGraph_iso_of_maxDegree_eq_four` ($\Delta = 4$), and
    `totalCoalitionGraph_iso_of_maxDegree_eq_three_matching_two` ($\Delta = 3, \nu = 2$).
- **`CubicClassification.lean` & `SmallDeltaRealizations.lean`** (Sections 3–5):
  - `cubicCandidate`, `IsRealizableCubicCandidate`, `not_nonempty_iso_cubicCandidate_of_ne`, and
    `totalCoalitionGraph_iso_cubicCandidate`: classification of the 13 pairwise non-isomorphic
    candidate graphs for $\Delta(G) = 3, TC(G) = 6, \nu = 3$.
  - `totalCoalitionGraph_adj_of_path_six` and
    `optimal_totalCoalitionGraph_iso_completeBipartiteGraph_of_cycle_six`.
  - `not_nonempty_totalCoalitionGraph_iso_cubicCandidate_of_not_realizable` and
    `exists_optimal_totalCoalitionGraph_iso_cubicCandidate_iff`: exclusion of the 5 non-realizable
    candidates and explicit realization of all 8 realizable candidates.
  - `isOptimalTotalCoalitionPartition_singletonFinpartition` (Section 5, Footnote 1): singleton
    partition optimality on isolate-free complete multipartite graphs.
  - `exists_optimal_totalCoalitionGraph_of_maxDegree_two` and
    `exists_connected_optimal_totalCoalitionGraph_not_iso_cycleGraph_four` (Section 5, line 347).
  - `exists_nonisomorphic_optimal_totalCoalitionGraphs_fixed_matching` (,
    Section 4 line 334).
