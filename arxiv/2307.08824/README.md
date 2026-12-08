# Packing and Covering Triangles in Bilaterally-Complete Tripartite Graphs (`arXiv:2307.08824`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Amarnani, De Burgos, and Broughton's proof that in every finite bilaterally-complete tripartite graph $G$, the minimum triangle transversal number equals the maximum edge-disjoint triangle packing number: $\tau_\triangle(G) = \nu_\triangle(G)$.

## Formalization Notes

Source inspected: `main.tex` (`arXiv:2307.08824`, DOI: `10.1007/s00373-024-02845-x`).

None. All formalizable definitions, examples, figures, lemmas, and theorems in the compiled LaTeX source hold faithfully as stated.

## Source & Attribution

- **Title**: *Packing and Covering Triangles in Bilaterally-Complete Tripartite Graphs*
- **Author(s)**: Naivedya Amarnani, Amaury De Burgos, Wayne Broughton
- **Copyright**: Copyright © 2024 Naivedya Amarnani, Amaury De Burgos, Wayne Broughton (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.08824 (`arXiv:2307.08824v1`); DOI: https://doi.org/10.1007/s00373-024-02845-x; Graphs and Combinatorics (Rank #209)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Source formalized**: `main.tex` (`arXiv:2307.08824`, DOI `10.1007/s00373-024-02845-x`).
- **Complete coverage**: All formalizable definitions, constructions, lemmas, examples, TikZ figures (Figures 1–4), classical theorems (Menger's theorem for digraphs and Kőnig's line colouring theorem), Theorem 1 ($\tau_\triangle(G) = \nu_\triangle(G)$), and Section 5's alternative derivation via Cai Mao Cheng's matching theorem (proved here rather than assumed) are formalized with zero `sorry`s.
- **Namespace isolation**: All paper-specific declarations live inside `namespace Papers.arxiv_2307_08824`, stated over canonical `Mathlib.Combinatorics.SimpleGraph`, `TauCeti.Combinatorics.Digraph.Menger`, and `PaperLib` carriers.

## Module Map & Reusable Prerequisites

General triangle-transversal theory reused from `PaperLib/` and `TauCeti/`:
- [`PaperLib/Combinatorics/TrianglePacking/Transversal.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/TrianglePacking/Transversal.lean): `SimpleGraph.IsTriangleTransversal`, `SimpleGraph.triangleTransversals`, `SimpleGraph.minTriangleTransversal` ($\tau_\triangle(G)$), and the general bounds `ν_△(G) ≤ τ_△(G) ≤ 3 · ν_△(G)`.
- `PaperLib.Combinatorics.TrianglePacking.Basic`: `SimpleGraph.IsEdgeDisjointTriangleFamily`, `SimpleGraph.maxEdgeDisjointTriangles` ($\nu_\triangle(G)$).
- `PaperLib.Combinatorics.LatinSquare.TriangleDecomposition`: `SimpleGraph.IsTripartiteWith`, `SimpleGraph.tripartiteTriangleFinset`, `SimpleGraph.crossNeighbors`, `SimpleGraph.crossDegree`.
- `PaperLib.Combinatorics.EdgeColoring.KernelListColoring`: `SimpleGraph.IsBipartite.colorable_lineGraph_maxDegree`.
- `TauCeti.Combinatorics.Digraph.Menger`: `Digraph`, `TauCeti.ArrowWalk`, `Digraph.exists_paths_vertexSeparator_card_eq`.

Paper modules in [`Papers/arxiv_2307_08824/`](.):
- [`Papers/arxiv_2307_08824/`](Papers/arxiv_2307_08824/): Umbrella import module re-exporting all seven paper modules.
- [`ClassicalTheorems.lean`](Papers/arxiv_2307_08824/ClassicalTheorems.lean): Digraph vertex separators, internally disjoint path families, Menger's theorem min-max equality, matching partitions, Kőnig's line colouring theorem, and non-vacuity/sharpness witnesses.
- [`BilaterallyComplete.lean`](Papers/arxiv_2307_08824/BilaterallyComplete.lean): Cross-edge sets $E_{MW}$, bilaterally-complete tripartite graphs, residual bipartite graph $G[E_{BC} \setminus E'_{BC}]$, uniform transversals, minimum formula for $\tau_\triangle(G)$, and small witnesses (`K_3`, `bilateralFinFour`, `¬ K_4`).
- [`NetworkGraph.lean`](Papers/arxiv_2307_08824/NetworkGraph.lean): Auxiliary directed network graph $H(G)$, canonical 4-arc $s$–$t$ paths, and exact separator–transversal cardinality correspondence.
- [`FigureOneExample.lean`](Papers/arxiv_2307_08824/FigureOneExample.lean): The 10-vertex graph of Figure 1, induced $K_{2,4}$ sides, Figure 2 bipartite subgraph $G[B \cup C]$, unique minimum transversal $\{02, 12, 09, 19, 38\}$ of size 5, matching 5-packing, and Figure 3 network separator $\{2, 2', 38, 9, 9'\}$.
- [`MainTheorem.lean`](Papers/arxiv_2307_08824/MainTheorem.lean): Path-family subgraph $F$, matching-to-packing lift, and the main min-max theorem $\tau_\triangle(G) = \nu_\triangle(G)$ (Theorem 1).
- [`EdgeCoverPenalty.lean`](Papers/arxiv_2307_08824/EdgeCoverPenalty.lean): Incident edge sets $\partial(X)$ and the Section 5 penalty minimization identity for $\tau_\triangle(G)$.
- [`AlternativeDerivation.lean`](Papers/arxiv_2307_08824/AlternativeDerivation.lean): Proof of Cai Mao Cheng's matching theorem (Theorem 6), alternative proof of Theorem 1, and Figure 1 penalty/obstruction witnesses.

## Paper-to-Lean Correspondence

| Source Reference (`main.tex`) | Mathematical Content | Lean Declaration(s) |
|:--- |:--- |:--- |
| Section 1 | $\nu_\triangle(G) \le \tau_\triangle(G) \le 3\nu_\triangle(G)$ | `SimpleGraph.maxEdgeDisjointTriangles_le_minTriangleTransversal`, `SimpleGraph.minTriangleTransversal_le_three_mul_maxEdgeDisjointTriangles` |
| Section 1 | Edge sets $E_{MW}$ between $M$ and $W$ | `Papers.arxiv_2307_08824.crossEdges` |
| Section 1, Definition 1 | Bilaterally-complete tripartite graph | `Papers.arxiv_2307_08824.IsApexBilaterallyCompleteTripartite`, `IsBilaterallyCompleteTripartite`, `IsBilaterallyCompleteTripartiteGraph` |
| Theorem 1 | $\tau_\triangle(G) = \nu_\triangle(G)$ for bilaterally-complete tripartite $G$ | `Papers.arxiv_2307_08824.IsBilaterallyCompleteTripartiteGraph.minTriangleTransversal_eq_maxEdgeDisjointTriangles` |
| Section 2 | Bijection between $a$-triangles and $E_{BC}$; cover correspondence; uniform minimum transversal; $\tau_\triangle(G) = \min_{E'_{BC}}(\lvert E'_{BC}\rvert + p\lvert W\rvert)$ | `triangleEquivCrossEdgesBC`, `bc_vertexCover_of_isTriangleTransversal`, `isTriangleTransversal_of_bc_vertexCovers`, `IsUniformTriangleTransversal`, `exists_minTriangleTransversal_uniform`, `minTriangleTransversal_eq_inf_vertexCoverNum` |
| Figures 1–3 (`\label{fig:1}`–`\label{fig:3}`) | 10-vertex graph, $G[B \cup C]$ (7 edges), unique transversal $\{02, 12, 09, 19, 38\}$, 5-packing, separator $\{2, 2', 38, 9, 9'\}$ | `figureOneGraph`, `figureOneBCEdges`, `figureOneMinTransversal`, `unique_minTriangleTransversal_figureOneGraph`, `figureOnePacking`, `figureOneNetworkSeparator`, `figureOneNetworkSeparator_eq` |
| Section 3 (`\label{NWG}`, Figure 4) | Network digraph $H(G)$ and $s$–$t$ walk structure | `TripartiteNetworkVertex`, `networkGraph`, `canonicalNetworkPath`, `networkWalk_spec` |
| Section 4 | Menger's theorem for digraphs; Kőnig's line colouring theorem | `exists_paths_isVertexSeparator_card_eq`, `menger_min_separator_eq_max_paths`, `exists_isMatchingPartition_maxDegree_of_isBipartite`, `konig_min_matchingPartition_eq_maxDegree` |
| Section 4 | Separator–transversal correspondence; $\Delta(F) \le p$; matching lift to triangle packing | `exists_networkSeparator_of_isUniformTriangleTransversal`, `exists_isTriangleTransversal_of_networkSeparator`, `min_networkSeparator_eq_minTriangleTransversal`, `networkPathSubgraph`, `maxDegree_networkPathSubgraph_le`, `exists_isEdgeDisjointTriangleFamily_of_matchingPartition` |
| Section 5 (`\label{CMT}`, Theorem 6) | $\partial(X)$; Cai Mao Cheng's matching theorem; penalty minimization; alternative proof of Theorem 1 | `incidentEdges`, `incidentEdges_inter_eq_crossEdges`, `caiMaoCheng_exists_matchings_iff`, `isLeast_bcEdgeCoverPenalty_minTriangleTransversal`, `minTriangleTransversal_eq_maxEdgeDisjointTriangles_via_matchings` |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2307_08824'
lake exe axioms --module 'Papers.arxiv_2307_08824'
```
