# The Nullity of the Net Laplacian Matrix of a Signed Graph

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Zhuang Xiong, *The nullity of the net Laplacian matrix of a signed graph*, covering every compiled theorem, lemma, and corollary unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) over finite signed simple graphs `SignedSimpleGraph V` and real symmetric net Laplacian matrices `SignedSimpleGraph.netLapMatrix`.

## Formalization Notes

None.

All compiled theorems, lemmas, and corollaries in Zhuang Xiong, *The nullity of the net Laplacian matrix of a signed graph* (`Nullity_N_Signed_graph.tex`, `arXiv:2310.12784v1`, 2023-10-19) formalize faithfully under standard standing finite simple-graph assumptions.

## Source & Attribution

- **Title**: The nullity of the net Laplacian matrix of a signed graph
- **Author**: Zhuang Xiong
- **Source**: [arXiv:2310.12784v1](https://arxiv.org/abs/2310.12784) (`arXiv:2310.12784v1`, 2023-10-19, `Nullity_N_Signed_graph.tex`)
- **Copyright**: Original paper copyright © 2023 Zhuang Xiong (retained under the source license).
- **Source Paper License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) (legal text: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Disclaimer of Warranties**: The original paper is provided as-is without warranties of any kind (see Section 5 of CC BY 4.0 at the legalcode link above).
- **Modifications / Adaptation Notice**: These Lean 4 modules, root module file, and `README.md` constitute an AI-generated Lean 4 formalization adapted from the source preprint, translating its definitions, theorems, and proofs into mechanized Lean 4. No endorsement by or affiliation with the original author is implied.

## Scope

- **Scope**: Formalizes all compiled results from `Nullity_N_Signed_graph.tex` (`arXiv:2310.12784v1`): the all-minors / spanning-forest characteristic polynomial formula, component additivity and edgeless criterion, Courant–Weyl inequalities, edge-deletion eigenvalue interlacing, edge-deletion nullity bounds, signed trees, signed unicyclic graphs, cut edges, vertex coalescence and pendant-tree pruning, the general connected nullity bounds, extremal graph classification $K_{n/2} \triangledown^- K_{n/2}$ / $-(K_{n/2} \triangledown^- K_{n/2})$, and signed cactus characterizations (`\label{tho:nullupp}` (i)–(iv)), and the cycle-edge deletion corollary for signed cactus graphs.

## Module Map

| Source Reference | Lean Module | Key Declarations (`Papers.arxiv_2310_12784`) |
|:--- |:--- |:--- |
| Sections 1–2 | `Papers/arxiv_2310_12784/Preliminaries.lean` | `netLapMatrix_charpoly_coeff`, `netLapNullity_eq_sum_connectedComponent'`, `netLapNullity_eq_card_iff_no_edges`, `courantWeyl_add_le`, `courantWeyl_le_add`, `netLapEigenvalues_interlacing_of_edgeSign_eq_one`, `netLapEigenvalues_interlacing_of_edgeSign_eq_neg_one`, `netLapNullity_deleteEdges_singleton_bounds` |
| Section 3 (auxiliary leaf-block & cactus edge-deletion structure) | `Papers/arxiv_2310_12784/CactusDecomp.lean` | `exists_leaf_isBlock_of_exists_isCutVertex`, `isCactus_induce_of_sep`, `cyclomaticNumber_eq_add_of_sep`, `isCycleBlock_univ_iff_isUnicyclic_and_not_isCutVertex`, `deleteEdges_singleton_of_mem_cycle_of_isCactus`, `forall_simpleCycle_iff_sep` |
| Section 3 | `Papers/arxiv_2310_12784/Operations.lean` | `netLapNullity_eq_one_of_isTree`, `netLapNullity_of_isUnicyclic`, `netLapNullity_cutEdge_ge`, `netLapNullity_isBridge_ge`, `netLapNullity_coalesce_eq`, `netLapNullity_coalescenceDecomp`, `netLapNullity_coalesce_tree_left`, `netLapNullity_eq_left_of_isTree` |
| Theorem `\label{tho:nullupp}` (i)–(iv) & Final Corollary | `Papers/arxiv_2310_12784/MainTheorem.lean` | `netLapNullity_bounds_of_connected`, `netLapNullity_eq_card_sub_one_iff`, `netLapNullity_eq_one_iff_of_isCactus`, `netLapNullity_eq_cyclomaticNumber_add_one_iff_of_isCactus`, `netLapNullity_deleteEdges_of_isCactus_eq_sub_one`, `netLapNullity_deleteEdges_of_isCactus_eq_one` |
| Root Module Re-export | `Papers/arxiv_2310_12784/` | Exports all four modules under `Papers.arxiv_2310_12784` |

Shared signed-graph, weighted-Laplacian spanning-forest characteristic polynomial, and net Laplacian leaf modules reside in `PaperLib/Combinatorics/MatrixTree/ForestCharpoly.lean` and `PaperLib/Combinatorics/SpectralGraph/NetLaplacian/` (`Basic.lean`, `Coalescence.lean`, `Nullity.lean`).
