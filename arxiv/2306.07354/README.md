# Formalization of `arXiv:2306.07354v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Title**: *Vertex decomposability, shellability and Cohen-Macaulayness of graphs upon graph operations*
- **Author**: Fahimeh Khosh-Ahang Ghasr
- **Source**: https://arxiv.org/abs/2306.07354 (`arXiv:2306.07354v1`; *Collectanea Mathematica* 75 (2024), no. 3, 703–714)

## Formalization Notes

The notes below record discrepancies encountered when formalizing
`main.tex` (`arXiv:2306.07354v1`), under the standing conventions
and definitions stated in the compiled paper.

### 1. Rooted Product Criterion — Missing Deletion Hypothesis (Theorem 2.5, Part 1)

- **Source location**: `main.tex` (`arXiv:2306.07354v1`), Section 2.3, Theorem 2.5, Part 1
  (lines 184–187), citing Proposition 2.3 of Mousivand–Seyed Fakhari–Yassemi (2015) under the
  definitions of Section 1 (lines 88–93).
- **Source claim**: Under Section 1's definition of a shedding vertex (lines 90–93, where $x$ is a
  shedding vertex of $H_x$ iff no independent set of $H_x \setminus N_{H_x}[x]$ is maximal in
  $H_x \setminus x$, without requiring $H_x \setminus x$ to be vertex decomposable), if each $H_x$
  is vertex decomposable and its root is a shedding vertex of $H_x$ for every $x \in V(G)$, then
  the rooted product $G(\mathcal{H})$ is vertex decomposable.
- **Note**: A shedding vertex $r$ of a vertex decomposable graph $H$ need not have a vertex
  decomposable deletion $H \setminus r$ under Section 1's definition. When $G$ has an edge $xy$,
  forming the link $G(\mathcal{H}) \setminus N[r_y]$ deletes the root $r_x$ from $H_x$, producing a
  disjoint-union component isomorphic to $H_x \setminus r_x$.
- **Lean counterexample**: `Papers.arxiv_2306_07354.exists_counterexample_rootedProd_part1` in
  `Papers/arxiv_2306_07354/RootedCorona.lean`:
  - $G = K_2$ (`Fin 2`), $H_0 = \mathrm{houseGraph}$ (the $5$-vertex graph formed by the $4$-cycle
    $0\text{-}1\text{-}2\text{-}3\text{-}0$ with apex $4$ adjacent to $0$ and $1$) with root $4$,
    and $H_1 = K_2$ (`Fin 2`) with root $0$.
  - Both $H_0$ and $H_1$ are finite, nonempty, simple, and vertex decomposable (`0` is a shedding
    vertex of `houseGraph`), and the roots `4` in $H_0$ and `0` in $H_1$ satisfy
    `IsSheddingVertex (H x) (root x)`.
  - However, the link of `rootedProd G H root` at `⟨1, 0⟩` is isomorphic to $C_4$, which is not
    shellable, so `rootedProd G H root` is neither shellable nor vertex decomposable.
- **Formalized statement**: `Papers.arxiv_2306_07354.isVertexDecomposable_rootedProd_of_forall`
  (adding `∀ x : V, IsVertexDecomposable ((H x).induce ({root x}ᶜ))`, which holds under the
  stronger convention in Mousivand–Seyed Fakhari–Yassemi (2015) that a shedding vertex deletes to a
  vertex decomposable graph). Note that in Section 2.4 (`familyCorona`), the factors are $K_1 + H_x$
  with root $K_1$, whose deletion $(K_1 + H_x) \setminus K_1 \cong H_x$ is vertex decomposable by
  assumption, so Theorem 2.6 is unaffected.

### 2. Rooted Product Descent — Missing Non-Isolated Root Hypothesis (Theorem 2.5, Part 2)

- **Source location**: `main.tex` (`arXiv:2306.07354v1`), Section 2.3, Theorem 2.5, Part 2
  (lines 184–189), citing Remark 2.4 of Mousivand–Seyed Fakhari–Yassemi (2015) under the standing
  assumptions of Section 2 (line 103: all graphs are finite, nonempty, and simple).
- **Source claim**: If $G(\mathcal{H})$ is vertex decomposable (respectively shellable), then
  $H_x$ is vertex decomposable (respectively shellable) for every $x \in V(G)$.
- **Note**: When a neighbor $z \in N_G(x)$ has an isolated root $r_z$ in $H_z$ (for
  example $H_z = K_1$, which satisfies the standing assumption that every graph is finite, nonempty,
  and simple), $r_z$ has no neighbor inside $H_z$ to remove the root $r_x$ from the rest of $H_x$
  by closed-neighborhood link deletion. Adding a pendant leaf at a vertex of a non-shellable graph
  can make the rooted product vertex decomposable and shellable even though the base factor $H_x$
  is neither.
- **Lean counterexample**: `Papers.arxiv_2306_07354.exists_counterexample_rootedProd_part2` in
  `Papers/arxiv_2306_07354/RootedCorona.lean`:
  - $G = K_2$ (`Fin 2`), $H_0 = C_4$ (`SimpleGraph.cycleGraph 4`) with root $0$, and $H_1 = K_1$
    (`(⊥ : SimpleGraph (Fin 1))`) with root $0$.
  - Every factor is finite, nonempty, and simple. The vertex `⟨0, 0⟩` is a shedding vertex of
    `rootedProd G H root` (whose closed neighborhood contains that of the pendant leaf `⟨1, 0⟩`),
    deleting `⟨0, 0⟩` yields $P_3 \sqcup K_1$, and deleting its closed neighborhood yields an
    edgeless graph, so `rootedProd G H root` is both vertex decomposable and shellable.
  - Meanwhile $H_0 = C_4$ is neither shellable nor vertex decomposable.
- **Amended statements**: `Papers.arxiv_2306_07354.isVertexDecomposable_of_rootedProd` and
  `Papers.arxiv_2306_07354.isShellableGraph_of_rootedProd`, which require
  `∀ z ∈ G.neighborSet x, ¬ (H z).IsIsolated (root z)` (satisfied automatically in Section 2.4
  because every $K_1 + H_z$ with nonempty $H_z$ has a non-isolated root).

## Source & Attribution

- **Title**: *Vertex decomposability, shellability and Cohen-Macaulayness of graphs upon graph operations*
- **Author(s)**: Fahimeh Khosh-Ahang Ghasr
- **Copyright**: Copyright © 2023 Fahimeh Khosh-Ahang Ghasr (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.07354 (`arXiv:2306.07354` / `arXiv:2306.07354v1`); Collectanea Mathematica, 75 (2024), no. 3, 703--714
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every module in `Papers/arxiv_2306_07354` compiles cleanly with zero `sorry` and zero `axiom`
declarations, proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

All compiled statements in `main.tex` (`arXiv:2306.07354v1`) are
formalized across seven submodules exported by `Papers/arxiv_2306_07354/`:

- **Section 1 (Preliminaries and external lemmas)**:
  - Independence complexes, unmixedness (`IsUnmixedGraph`), Woodroofe's shedding vertices
    (`IsSheddingVertex`) and recursive vertex decomposability (`IsVertexDecomposable`), and
    Björner–Wachs nonpure shellability (`IsShellableGraph`), together with
    `IsVertexDecomposable.isShellableGraph`, the $C_5$-free shedding characterization
    (Khosh-Ahang–Moradi 2014, Lemma 2.3), Cohen–Macaulayness of graphs via `G.EdgeRing R`
    (`IsCohenMacaulayGraph`), Villarreal's unmixedness theorem (Villarreal 2001, Corollary 5.3.12),
    and Villarreal's pure shellability criterion (Villarreal 2001, Theorem 5.3.18).
- **Section 2 (Cycles, chordal graphs, and graph operations)**:
  - Cycles and chordal graphs (Theorem 2.1),
  - Disjoint union (Lemma 2.2),
  - Complete join (Proposition 2.3 and Corollary 2.4),
  - Rooted product (Theorem 2.5 — formalized with repaired boundary
    hypotheses and explicit Lean counterexamples to the unamended statements; see
    `## Formalization Notes`),
  - Family and constant-fiber corona (Theorem 2.6 and Corollary 2.7),
  - Cartesian product (Proposition 2.8, Lemma 2.9, Proposition 2.10, Corollary 2.11, and
    Corollary 2.12 on $C_n \square C_m$),
  - Lexicographic product (Theorem 2.13, Corollary 2.14, Theorem 2.15, Examples 2.16,
    Corollary 2.17, Proposition 2.18, Theorem 2.19, and Corollary 2.20).

Note: `main.tex` is compiled from the single version `arXiv:2306.07354v1`
(no later arXiv version is present in the source bundle). Commented-out draft passages in the LaTeX
source (such as commented remarks in Sections 2.2, 2.4, and 2.6) are excluded from the paper text
and from formalization.

## Module & Theorem Correspondence

| Module | Source Section | Key Lean Declarations |
| --- | --- | --- |
| `Papers.arxiv_2306_07354.Defs` | Sec. 1 & 2 defs | `IsCycleFree`, `IsUnmixedGraph`, `IsSheddingVertex`, `IsVertexDecomposable`, `IsGraphShelling`, `IsShellableGraph`, `IsVertexDecomposable.isShellableGraph`, `exists_closedNeighborSet_subset_of_isSheddingVertex`, `rootedProd`, `familyCorona`, `familyCoronaIsoRootedProd`, `familyCoronaConstIso` |
| `Papers.arxiv_2306_07354.CyclesChordal` | Sec. 2 (Thm. 2.1) | `IsVertexDecomposable.sum`, `IsChordal.isVertexDecomposable`, `IsChordal.isShellableGraph`, `isVertexDecomposable_cycleGraph_iff`, `isShellableGraph_cycleGraph_iff` |
| `Papers.arxiv_2306_07354.CohenMacaulay` | Sec. 1 (Villarreal 2001) | `IsCohenMacaulayGraph`, `Iso.isCohenMacaulayGraph_iff`, `isCohenMacaulayGraph_bot`, `isCohenMacaulayGraph_top`, `ncard_eq_indepNum_of_isCohenMacaulayGraph`, `ncard_eq_ncard_of_isCohenMacaulayGraph`, `isCohenMacaulayGraph_of_pure_facets` |
| `Papers.arxiv_2306_07354.UnionJoinCorona` | Sec. 2.1–2.2 (Lem. 2.2, Prop. 2.3, Cor. 2.4) | `IsCohenMacaulayGraph.isUnmixedGraph`, `IsUnmixedGraph.isCohenMacaulayGraph_of_isShellableGraph`, `isVertexDecomposable_sum_iff`, `isShellableGraph_sum_iff`, `isVertexDecomposable_sigma_iff`, `isShellableGraph_sigma_iff`, `isVertexDecomposable_join_iff`, `isShellableGraph_join_iff`, `indepNum_eq_of_isCohenMacaulayGraph_join`, `isVertexDecomposable_join_iff_eq_top_of_isCohenMacaulayGraph` |
| `Papers.arxiv_2306_07354.RootedCorona` | Sec. 2.3–2.4 (Thm. 2.5, Thm. 2.6, Cor. 2.7) | `isVertexDecomposable_rootedProd_of_forall`, `isVertexDecomposable_of_rootedProd`, `isShellableGraph_of_rootedProd`, `houseGraph`, `exists_counterexample_rootedProd_part1`, `exists_counterexample_rootedProd_part2`, `isVertexDecomposable_familyCorona_iff`, `isShellableGraph_familyCorona_iff`, `isCohenMacaulayGraph_familyCorona_iff`, `isVertexDecomposable_corona_iff`, `isShellableGraph_corona_iff`, `isCohenMacaulayGraph_corona_iff` |
| `Papers.arxiv_2306_07354.Cartesian` | Sec. 2.5 (Prop. 2.8, Lem. 2.9, Prop. 2.10, Cor. 2.11, Cor. 2.12) | `isUnmixedGraph_top_boxProd_two`, `isVertexDecomposable_top_boxProd_two`, `isCohenMacaulayGraph_top_boxProd_two`, `top_boxProd_two_unmixed_vertexDecomposable_cohenMacaulay`, `isSheddingVertex_boxProd_imp`, `not_isSheddingVertex_boxProd`, `not_isVertexDecomposable_boxProd`, `not_isVertexDecomposable_boxProd_of_isCycleFree_three`, `min_egirth_eq_three_of_isVertexDecomposable_boxProd`, `girth_eq_three_or_girth_eq_three_of_isVertexDecomposable_boxProd`, `not_isUnmixedGraph_cycleGraph_boxProd`, `eq_three_or_eq_three_of_cycleGraph_boxProd` |
| `Papers.arxiv_2306_07354.Lexicographic` | Sec. 2.6 (Thm. 2.13, Cor. 2.14, Thm. 2.15, Ex. 2.16, Cor. 2.17, Prop. 2.18, Thm. 2.19, Cor. 2.20) | `maximal_isIndepSet_subst_iff`, `isShellableGraph_subst_iff_of_eq_bot`, `isShellableGraph_of_subst`, `eq_top_or_eq_top_of_isShellableGraph_subst`, `isVertexCover_eq_top_of_isShellableGraph_subst`, `not_isShellableGraph_subst_of_ncard_lt_vertexCoverNum`, `isShellableGraph_subst_of_shelling`, `isShellableGraph_subst_of_forall_eq_top`, `isShellableGraph_subst_of_eq_top_of_subsingleton_ne_top`, `isShellableGraph_subst_of_eq_top_of_card_le`, `exampleGraphC`, `isShellableGraph_exampleGraphC_subst`, `isCohenMacaulayGraph_subst_of_eq_top`, `isCohenMacaulayGraph_subst_of_eq_top_of_card_le`, `isSheddingVertex_subst_of_isCycleFree_five`, `isSheddingVertex_subst_of_isSheddingVertex`, `isSheddingVertex_subst_imp`, `subsingleton_or_isSheddingVertex_of_isSheddingVertex_subst`, `isVertexDecomposable_subst_iff_of_forall_eq_top`, `isVertexDecomposable_subst_iff_of_eq_bot`, `exists_eq_top_of_isVertexDecomposable_subst`, `isVertexDecomposable_of_subst`, `isCohenMacaulayGraph_of_subst` |
