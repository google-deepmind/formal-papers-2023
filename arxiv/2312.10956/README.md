# Spanning Caterpillar in Biconvex Bipartite Graphs (`arXiv:2312.10956v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical discrepancies identified during the formalization of Dhanyamol Antony, Anita Das, Shirish Gosavi, Dalu Jacob, and Shashanka Kulamarva, *"Spanning caterpillar in biconvex bipartite graphs"* (`arXiv:2312.10956v1`). Every counterexample and amended theorem below is formally verified in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Shortest $S$-Path Theorem Fails at Distance $3$ (`thm:ShortestSPath`)

- **Source location**: `Sections/Introduction.tex:28-30` (`\label{thm:ShortestSPath}`, `arXiv:2312.10956v1`), citing Theorem 4.2 of Abbas and Stewart (2000), *"Biconvex graphs: ordering and algorithms"*, *Discrete Applied Mathematics* 103 (2000), 1–19.
- **Compiled Claim**:
  > *Let $G$ be a connected biconvex bipartite graph with a biconvex $S$-ordering and let $u$ and $v$ be any two vertices in $G$. Then there exists a shortest $(u,v)$-path in $G$ that is an $S$-path.*
- **Issue**: The statement fails when $\mathrm{dist}_G(u, v) = 3$, both for fixed biconvex $S$-orderings and even when quantifying existentially over all biconvex $S$-orderings of $G$:
  1. **Fixed-ordering counterexample on $P_4$**: Take $G = P_4$ on $\{0, 1, 2, 3\}$ with bipartition $A = \{0, 2\}$ ordered $0 <_A 2$ and $B = \{1, 3\}$ ordered $3 <_B 1$. This is a valid biconvex $S$-ordering of $P_4$ (the edges $01$ and $23$ cross, resolved by the companion edge $21$), yet $\mathrm{dist}_{P_4}(0, 3) = 3$ and the unique shortest $(0, 3)$-path $0 - 1 - 2 - 3$ uses the crossing pair $01$ and $23$ and is therefore not an $S$-path.
     - Formal refutation: `Papers.arxiv_2312_10956.thm_ShortestSPath_counterexample_pathGraph_four` (via `SimpleGraph.isBiconvexSOrdering_pathGraph_four_dualRight` and `SimpleGraph.not_exists_isSPath_shortest_pathGraph_four`).
  2. **All-orderings counterexample on $8$ vertices**: Let $H$ be the connected biconvex bipartite graph on $\{0, \dots, 7\}$ with parts $A_0 = \{0, 1, 2, 3\}$, $B_0 = \{4, 5, 6, 7\}$, and edges $\{04, 14, 15, 24, 25, 26, 27, 35\}$ (`Papers.arxiv_2312_10956.distThreeEightVertexGraph`). In **every** biconvex $S$-ordering of $H$, there exists a pair of vertices at distance $3$ (specifically $(0, 6)$ or $(3, 6)$) joined by no shortest $S$-path: after normalizing $A_0, B_0$ and $0 <_A 3$, convexity of $N(4) = \{0, 1, 2\}$ and $N(5) = \{1, 2, 3\}$ forces $0 <_A 2 <_A 3$, and straightness of the unique shortest paths $0 - 4 - 2 - 6$ and $3 - 5 - 2 - 6$ then forces $4 <_B 6 <_B 5$, violating convexity of $N(1) = \{4, 5\}$.
     - Formal refutation: `Papers.arxiv_2312_10956.thm_ShortestSPath_existential_counterexample` (along with `Papers.arxiv_2312_10956.connected_distThreeEightVertexGraph` and `Papers.arxiv_2312_10956.isBiconvexBipartite_distThreeEightVertexGraph`).
- **Adjusted formulation & Impact on Downstream Results**:
  - Adding the single sharp condition $\mathrm{dist}_G(u, v) \ne 3$ restores the theorem in full (in fact, every shortest walk of length $\ne 3$ in any biconvex $S$-ordering is automatically an $S$-path): `Papers.arxiv_2312_10956.thm_ShortestSPath_repair` (via `SimpleGraph.IsBiconvexSOrdering.isSPath_of_length_eq_dist_ne_three`).
  - In particular, whenever $u$ and $v$ lie in the same partite set ($u, v \in A$ or $u, v \in B$), $\mathrm{dist}_G(u, v)$ is even and therefore $\ne 3$, so shortest $S$-paths always exist unconditionally: `Papers.arxiv_2312_10956.thm_ShortestSPath_same_part_left` and `Papers.arxiv_2312_10956.thm_ShortestSPath_same_part_right`.
  - **Impact**: In Section 2 (`Sections/Biconvex.tex:40`), `thm:ShortestSPath` is invoked exclusively on the endpoints $(b_1, b_{n_2}) \in B \times B$, which lie in the same partite set $B$. Consequently, Theorem 1.5 (`thm:BiconBipCaterpillar`) and Corollary 3.3 (`cor:BiconBipBound`) are completely unaffected and hold unconditionally.

## Source & Attribution

- **Title**: *Spanning caterpillar in biconvex bipartite graphs*
- **Author(s)**: Dhanyamol Antony, Anita Das, Shirish Gosavi, Dalu Jacob, Shashanka Kulamarva
- **Copyright**: Copyright © 2023 Dhanyamol Antony, Anita Das, Shirish Gosavi, Dalu Jacob, Shashanka Kulamarva (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.10956 (`arXiv:2312.10956v1`); DOI: https://doi.org/10.1016/j.dam.2024.05.016; *Discrete Applied Mathematics*, 356, (2024), 32–36
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Verification Scope

This directory formalizes the results and proofs of `arXiv:2312.10956v1` in Lean 4 on canonical `Mathlib` and `PaperLib` simple-graph carriers (`SimpleGraph`, `IsCaterpillar`, `IsBiconvexBipartite`, `IsBiconvexSOrdering`, `Walk.IsSPath`, `IsPermutationGraph`, `IsChainGraph`, `IsATFree`, `burningNumber`, `IsWellBurnable`, `BurningNumberConjecture`), verified exclusively under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

- **Main Theorem & Corollary (`thm:BiconBipCaterpillar`, `cor:BiconBipBound`)**: Formalized in full and unconditionally. Every finite connected biconvex bipartite graph contains a spanning caterpillar and therefore satisfies Bonato's burning number conjecture $b(G) \le \lceil \sqrt{|V(G)|} \rceil$.
- **Discrepancy & Adjusted formulation (`thm:ShortestSPath`)**: As documented in `## Formalization Notes`, the unrestricted shortest $S$-path statement (`Sections/Introduction.tex:28-30`, citing Abbas and Stewart 2000) fails at graph distance $3$—both for fixed biconvex $S$-orderings on $P_4$ and over all biconvex $S$-orderings on an $8$-vertex connected biconvex bipartite graph. We formalize explicit counterexamples alongside the sharp amended theorem (`thm_ShortestSPath_repair`, valid whenever $\mathrm{dist}(u, v) \ne 3$) and its same-part corollaries (`thm_ShortestSPath_same_part_left`, `thm_ShortestSPath_same_part_right`). Because Section 2 applies the shortest $S$-path theorem solely to endpoints in the same partite set $B$ (even distance), the proof of Theorem 1.5 and Corollary 3.3 stands unaltered.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** Conjecture 3.1 (`Papers.arxiv_2312_10956.conj_BurningNumber`, `Papers.arxiv_2312_10956.conj_BurningNumberFor`, reusing `SimpleGraph.BurningNumberConjecture` and `SimpleGraph.BurningNumberConjectureFor`) is formalized as a `Prop` definition rather than a kernel axiom.

## Module Structure

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2312_10956/`](Papers/arxiv_2312_10956/) | Top-level re-export umbrella for the formalization |
| [`Papers/arxiv_2312_10956/Introduction.lean`](Papers/arxiv_2312_10956/Introduction.lean) | Section 1 definitions, residual-path equivalence, Lemma 1.1, permutation/chain inclusions, Observation 1.2, Theorem 1.3, distance-$3$ counterexamples & adjusted formulation for Theorem 1.4, AT-free spanning caterpillars + $7$-vertex biconvex non-AT-free witness, and Figure 1 (`subdividedClaw`) convex non-biconvex example |
| [`Papers/arxiv_2312_10956/SpanningCaterpillar.lean`](Papers/arxiv_2312_10956/SpanningCaterpillar.lean) | Section 2 complete case analysis (`n ≤ 6`, singleton part, Cases 2.1.1–2.1.2, Cases 2.2.1–2.2.2 with $G_0 = G - A_1$, $G_1 = G - A_0$, claim $y_0 <_B y_1$, and double replacement), proving `thm_BiconBipCaterpillar` and bipartite permutation / chain corollaries |
| [`Papers/arxiv_2312_10956/BurningBound.lean`](Papers/arxiv_2312_10956/BurningBound.lean) | Section 3 Burning Number Conjecture (`conj_BurningNumber`), caterpillar bound (`thm_BurningBoundCaterpillar`), spanning transfer (`lem_burningNumber_le_of_isSpanning`), Corollary 3.3 (`cor_BiconBipBound`), subclass transfer, and joint intended-domain non-vacuity witness |

Supporting paper-independent Lean modules reside under `PaperLib`:
- `PaperLib.Combinatorics.Caterpillar.DominatingPath` (trees of order $\le 6$, subdivided-claw sharpness, dominating paths to spanning caterpillars)
- `PaperLib.Combinatorics.Caterpillar.Burning` (distinct-radii ball covers and caterpillar burning bound)
- `PaperLib.Combinatorics.SimpleGraph.BiconvexBipartite.Basic` (convex/biconvex orderings, straight orderings, straight paths, `subdividedClaw` separation)
- `PaperLib.Combinatorics.SimpleGraph.BiconvexBipartite.Permutation` (permutation graphs, bipartite permutation and finite chain graph inclusions into biconvex $S$-orderings)
- `PaperLib.Combinatorics.SimpleGraph.BiconvexBipartite.StraightOrdering` (Abbas–Stewart straight ordering theorem for connected biconvex bipartite graphs)
- `PaperLib.Combinatorics.SimpleGraph.BiconvexBipartite.StraightPath` (sharp distance $\ne 3$ and same-part shortest $S$-path theorem, strict monotonicity, and $P_4$ sharpness)

## Key Declarations

All paper declarations live inside `namespace Papers.arxiv_2312_10956`:

- **Section 1 (`Introduction.lean`)**:
  - `isCaterpillar_iff_isTree_and_exists_dominating_isPath` — tree is a caterpillar iff it admits a dominating simple path
  - `lem_SmallTreesAreCaterpillars`, `not_exists_spanning_caterpillar_subdividedClaw` — Lemma 1.1 and $7$-vertex sharpness
  - `thm_bipartite_permutation_is_biconvex_bipartite`, `thm_chain_is_biconvex_bipartite` — Spinrad–Brandstädt–Stewart and chain inclusions
  - `obs_BiconvexConsecutiveProperty_left`, `obs_BiconvexConsecutiveProperty_right` — Observation 1.2
  - `thm_BiconvexSOrdering` — Theorem 1.3 (Abbas–Stewart straight ordering)
  - `thm_ShortestSPath_counterexample_pathGraph_four`, `distThreeEightVertexGraph`, `thm_ShortestSPath_existential_counterexample`, `thm_ShortestSPath_repair`, `thm_ShortestSPath_same_part_left`, `thm_ShortestSPath_same_part_right` — Theorem 1.4 refutations and adjusted formulations
  - `thm_ATFree_exists_spanning_caterpillar`, `biconvexNonATFreeGraph`, `not_isATFree_biconvexNonATFreeGraph` — Corneil–Olariu–Stewart theorem and non-AT-free witness
  - `figureOneGraph`, `figureOneGraphIsoSubdividedClaw`, `isConvexBipartite_figureOneGraph`, `not_isBiconvexBipartite_figureOneGraph`, `not_exists_spanning_caterpillar_figureOneGraph` — Figure 1 convex non-biconvex example
- **Section 2 (`SpanningCaterpillar.lean`)**:
  - `spanning_caterpillar_of_card_le_six`, `spanning_caterpillar_of_singleton_part`, `spanning_caterpillar_case2_1_1`, `spanning_caterpillar_case2_1_2`, `spanning_caterpillar_case2_2_1`, `claim_y0_lt_y1`, `spanning_caterpillar_subgraphs_G0_G1_connected`, `spanning_caterpillar_case2_2_2` — full Section 2 case decomposition
  - `thm_BiconBipCaterpillar`, `thm_BiconBipCaterpillar_le` — Theorem 1.5
  - `cor_bipartite_permutation_spanning_caterpillar`, `cor_chain_graph_spanning_caterpillar` — subclass corollaries
- **Section 3 (`BurningBound.lean`)**:
  - `conj_BurningNumber`, `conj_BurningNumberFor` — Conjecture 3.1 (Burning Number Conjecture)
  - `thm_BurningBoundCaterpillar`, `thm_BurningBoundCaterpillar_isWellBurnable` — Theorem 3.2 (Hiller–Koster–Triesch)
  - `cor_BiconBipBound`, `cor_BiconBipBound_isWellBurnable` — Corollary 3.3
  - `cor_burningNumberConjecture_subclass`, `cor_bipartite_permutation_burningBound`, `cor_chain_graph_burningBound` — subclass consequences
  - `witness_biconvexNonATFreeGraph_spanning_caterpillar_and_wellBurnable` — joint non-vacuity witness on `biconvexNonATFreeGraph`
