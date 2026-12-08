# Formalization of *"A class of graphs of zero Turán density in a hypercube"* (`arXiv:2308.11366v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete, `sorry`-free Lean 4 formalization of Maria Axenovich's paper
*"A class of graphs of zero Turán density in a hypercube"* (`arXiv:2308.11366v1`), verified under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms or
megatheorems.

## Formalization Notes

**Source**: Maria Axenovich, *"A class of graphs of zero Turán density in a hypercube"*,
`arXiv:2308.11366v1` (https://arxiv.org/abs/2308.11366; DOI:
https://doi.org/10.1017/s0963548324000063, *Combinatorics, Probability and Computing*, 2024).

No statement discrepancies were found in the compiled LaTeX source of `arXiv:2308.11366v1`. Every
numbered theorem and lemma (, , , , and
) holds as stated on finite simple graphs under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *A class of graphs of zero Turán density in a hypercube*
- **Author(s)**: Maria Axenovich
- **Copyright**: Copyright © 2023–2024 Maria Axenovich (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.11366 (`arXiv:2308.11366v1`); DOI:
  https://doi.org/10.1017/s0963548324000063; *Combinatorics, Probability and Computing* 33 (2024).
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All definitions, intermediate lemmas, and main theorems of `arXiv:2308.11366v1` are formalized
under standard Lean axioms inside `namespace Papers.arxiv_2308_11366` on canonical `SimpleGraph`
and `TauCeti.UniformHypergraph` carriers:

- **Hypercubes, edge layers, Turán density, and partite representations** (reusable background in
  `PaperLib.Combinatorics.ExtremalGraphTheory.HypercubeTuran` and
  `PaperLib.Combinatorics.ExtremalGraphTheory.PartiteRepresentation`): set-inclusion hypercube
  $Q_n$ (`SimpleGraph.setHypercubeGraph`), vertex layers $V_i(Q_n)$ (`SimpleGraph.cubeVertexLayer`),
  edge layers $L_i(Q_n)$ (`SimpleGraph.cubeEdgeLayer`), cubicality (`SimpleGraph.IsCubical`),
  hypercube extremal numbers $\mathrm{ex}(Q_n, H)$ (`SimpleGraph.hypercubeExtremalNumber`),
  coordinate-facet density antitonicity and hypercube Turán density
  (`SimpleGraph.hypercubeTuranDensity`, `SimpleGraph.HasZeroHypercubeTuranDensity`), $k$-partite
  representations (`SimpleGraph.PartiteRep`, `SimpleGraph.HasKPartiteRep`,
  `SimpleGraph.HasPartiteRep`), $(k + 1)$-lifting, the $8$-cycle representation, and Axenovich's
  open block characterization question (`SimpleGraph.AxenovichBlockPartiteQuestion`).
- **Theta graphs $\Theta(q) = K_{q,2}(1)$, nice edge-colorings, and $H(q)$** (`ThetaGraph.lean`,
  `AxenovichGraph.lean`): $1$-subdivision theta graphs (`thetaGraph`), their explicit $2$-partite
  representation in $Q_{q+2}$ (`thetaGraphPartiteRep`, `hasPartiteRep_thetaGraph`), Havel–Morávek
  nice edge-colorings (`IsNiceEdgeColoring`, `thetaNiceEdgeColoring`, `axenovichNiceEdgeColoring`
  corresponding to Figure 1, ), single-vertex gluing construction of $H(q)$
  (`axenovichGraph`, `axenovichGraphIsoAny`), cubicality (`isCubical_axenovichGraph`), block
  classification (`isBlock_axenovichGraph_iff`), main-pole Hamming distance $2$ in hypercube layers
  (`thetaGraph_layer_mainPole_symmDiff`), and non-existence of partite representations for $H(q)$
  when $q \ge 3$ (`not_hasPartiteRep_axenovichGraph`).
- **Lemma 3** (`PartiteGluing.lean`): top-top and bottom-bottom single-vertex
  amalgamation of connected graphs with $k$-partite representations (`hasPartiteRep_glue_of_same_layer`
  and subgraph-union form `hasPartiteRep_sup_subgraph`), together with $q$-fold bouquet
  representations (`bouquetGraph`, `hasPartiteRep_bouquetGraph`).
- **Lemma 4 and Conlon's theorem** (`BinomialBounds.lean`,
  `LayerEmbedding.lean`): upset subcube graphs $U_{x,k}$, full-vertex $k$-uniform hypergraphs,
  $k$-star convexity double counting, application of Erdős's 1964 $k$-partite hypergraph Turán
  theorem (`TauCeti.UniformHypergraph.exists_card_edges_le_of_not_embeds_completeMultipartite`),
  complement reflection $j' = n + 1 - j$, `exists_copies_in_central_cubeEdgeLayer`, and Conlon's
  zero-density theorem `hasZeroHypercubeTuranDensity_of_hasPartiteRep`.
- **Lemma 5, Theorem 1, and Theorem 2**
  (`LeafBlock.lean`, `BlockTuran.lean`): leaf-block decomposition on the block-cut tree
  (`exists_leaf_block_decomposition`), inductive central-layer embedding of connected bipartite
  graphs whose blocks admit partite representations (`exists_copies_in_central_cubeEdgeLayer_of_blocks`
  and `exists_copies_in_central_cubeEdgeLayer_of_blocks_eq`), bridge-path supergraph reduction to
  arbitrary finite graphs, Theorem 1 (`hasZeroHypercubeTuranDensity_of_forall_isBlock_hasPartiteRep`),
  and Theorem 2 (`axenovichGraph_main`).

## Module Layout

| File | Contents |
|:--- |:--- |
| `Papers/arxiv_2308_11366/BinomialBounds.lean` | Power-mean binomial bounds, central layer ratios, 4th-moment hypercube tail bound, subset-thinning averaging |
| `Papers/arxiv_2308_11366/ThetaGraph.lean` | $\Theta(q) = K_{q,2}(1)$, $2$-partite representation in $Q_{q+2}$, Havel–Morávek nice edge-colorings (Figure 1) |
| `Papers/arxiv_2308_11366/AxenovichGraph.lean` | Glued graph $H(q)$, cubicality, block classification, layer main-pole distance $2$, partite obstruction ($q \ge 3$) |
| `Papers/arxiv_2308_11366/PartiteGluing.lean` | Lemma 3 and $q$-fold bouquet partite representations |
| `Papers/arxiv_2308_11366/LayerEmbedding.lean` | Lemma 4, full-vertex hypergraphs, Erdős 1964 application, Conlon's theorem |
| `Papers/arxiv_2308_11366/LeafBlock.lean` | Block-cut tree leaf-block decomposition and disconnected bridge-path supergraph completion |
| `Papers/arxiv_2308_11366/BlockTuran.lean` | Lemma 5, Theorem 1, Theorem 2, $H(3)$ witness |
| `Papers/arxiv_2308_11366/` | Root umbrella module exporting the complete formalization |
