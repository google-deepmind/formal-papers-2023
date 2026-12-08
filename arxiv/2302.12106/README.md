# On tree decompositions whose trees are minors (`arXiv:2302.12106v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *On tree decompositions whose trees are minors*
- **Author(s)**: Pablo Blanco, Linda Cook, Meike Hatzel, Claire Hilaire, Freddie Illingworth, Rose McCarty
- **Copyright**: Copyright © 2024 Pablo Blanco, Linda Cook, Meike Hatzel, Claire Hilaire, Freddie Illingworth, Rose McCarty (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.12106 (`arXiv:2302.12106v1`); DOI: https://doi.org/10.1002/jgt.23083; *Journal of Graph Theory*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers all definitions, claims, lemmas, theorems, and conjecture refutations of *On tree decompositions whose trees are minors* (`arXiv:2302.12106v1`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Theorem 1**: For every integer $k \ge 1$, there exists a finite connected simple graph $G$ of treewidth $2$ such that every tree decomposition $(T, \mathcal{B})$ of $G$ whose index tree $T$ is a minor of $G$ has width at least $k$ (`exists_connected_treewidth_two_minor_treeDecomposition_width_ge`, `exists_connected_treewidth_two_minor_treeDecomposition_width_gt`, and universe-polymorphic `exists_connected_treewidth_two_minor_treeDecomposition_width_ge_univ`).
- **Negative answers to Question 1 and Conjectures 2.2–2.4**: Formal refutations `not_dvorakSubgraphQuestion`, `not_minorTreeDecompositionConjecture`, `not_spanningTreeDecompositionConjecture`, and `not_groundedSpanningTreeDecompositionConjecture` even on connected graphs of treewidth $2$.

## Module & Section Correspondence

| Module | Paper Section / Result | Key Formalized Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2302_12106/` | Umbrella export | Re-exports all eight modules in `Papers.arxiv_2302_12106` |
| `Papers/arxiv_2302_12106/SubtreeView.lean` | Section 2, Definition 2.1 | `vertexSubtree`, `IsSubtreeDecomposition`, `isTreeDecomposition_iff_isSubtreeDecomposition`, `bagsOfSubtrees` |
| `Papers/arxiv_2302_12106/MinorSpanning.lean` | Section 1, Question 1 | `dvorakSubgraphQuestion`, `dvorakSubgraphQuestion_iff_univ` |
| `Papers/arxiv_2302_12106/MinorSpanning.lean` | Section 2, Conjectures 2.2–2.4, Lemma 2.5 | `minorTreeDecompositionConjecture`, `spanningTreeDecompositionConjecture`, `groundedSpanningTreeDecompositionConjecture`, `exists_spanning_tree_isTreeDecompositionOfWidthLe_of_isMinor`, `minorTreeDecompositionConjecture_iff_spanningTreeDecompositionConjecture` |
| `Papers/arxiv_2302_12106/LongPath.lean` | Section 3, Lemma 3.1 | `le_height_of_isTreeDecompositionOfWidthLe_pathGraph`, `exists_isPath_length_eq_of_isPath_of_isTreeDecompositionOfWidthLe`, `exists_isPath_bagFiber_of_isPath_of_isTreeDecompositionOfWidthLe` |
| `Papers/arxiv_2302_12106/CompleteAryTree.lean` | Section 3 (complete $w$-ary trees of height $h$) | `CompleteAryTreeVertex`, `completeAryTree`, `isTree_completeAryTree`, `isRootedFullKaryTree_completeAryTree`, `length_lt_two_mul_of_isPath_completeAryTree_notMem_root`, `disjoint_support_completeAryTreeBranchPath` |
| `Papers/arxiv_2302_12106/Reduction.lean` | Section 3, Definition 3.2, Lemma 3.3, Claims 1–3 | `attachedTreesGraph`, `reductionGraph`, `connected_attachedTreesGraph`, `treewidth_attachedTreesGraph`, `vertexSubtree_inter_left_nonempty_of_not_isLeaf`, `exists_child_verts_vertexSubtree_subset`, `verts_vertexSubtree_and_adj_of_not_grounded`, `exists_grounded_spanning_tree_isTreeDecompositionOfWidthLe_of_attachedTreesGraph` |
| `Papers/arxiv_2302_12106/ReflectedTree.lean` | Section 4, Definition 4.1 | `ReflectedTreeVertex`, `reflectedTree`, `reflectedTreeTwoIsoCycleGraphFour`, `connected_reflectedTree`, `not_isAcyclic_reflectedTree`, `exists_rooted_isTreeDecompositionOfWidthLe_reflectedTree`, `treewidth_reflectedTree` |
| `Papers/arxiv_2302_12106/ReflectedTreeCycles.lean` | Section 4, Lemma 4.2 | `fundamentalCycle`, `eq_fundamentalCycle_of_isCycle_le_sup`, `IsEdgeMatching`, `exists_matching_fundamentalCycle_inter_nonempty` |
| `Papers/arxiv_2302_12106/MainTheorem.lean` | Section 4, Lemma 4.3; Theorem 1 | `le_ncard_bag_of_grounded_spanning_tree_reflectedTree`, `le_of_grounded_spanning_tree_isTreeDecompositionOfWidthLe_reflectedTree`, `not_groundedSpanningTreeDecompositionConjecture`, `exists_connected_treewidth_two_minor_treeDecomposition_width_ge`, `exists_connected_treewidth_two_minor_treeDecomposition_width_gt`, `not_spanningTreeDecompositionConjecture`, `not_minorTreeDecompositionConjecture`, `not_dvorakSubgraphQuestion`, `joint_intended_domain_nonvacuity` |
