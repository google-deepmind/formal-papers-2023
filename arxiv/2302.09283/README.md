# Convex subgraphs and spanning trees of the square cycles (`arXiv:2302.09283v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Akihiro Munemasa and Yuuho Tanaka, *Convex subgraphs and spanning trees of
the square cycles* (`arXiv:2302.09283v1`).

All declarations live in `namespace Papers.arxiv_2302_09283` and every theorem and corollary is
proved completely without `sorry` under **standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`), with no external `megatheorem` or conjecture axioms.

## Formalization Notes

Source checked: Akihiro Munemasa and Yuuho Tanaka, *Convex subgraphs and spanning trees of the
square cycles* (`arXiv:2302.09283v1`, `main.tex`).

None.

## Source & Attribution

- **Title**: *Convex subgraphs and spanning trees of the square cycles*
- **Author(s)**: Akihiro Munemasa, Yuuho Tanaka
- **Copyright**: Copyright © 2023 Akihiro Munemasa, Yuuho Tanaka (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.09283 (`arXiv:2302.09283`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Formalized from `main.tex` (`arXiv:2302.09283v1`), covering all
  definitions, lemmas, theorems, and corollaries of Sections 2, 3, and 4 on canonical `Mathlib` and
  `PaperLib` graph-theoretic carriers (`SimpleGraph`, `circulantGraph`, `graphPower`,
  `cycleGraph`, `SimpleGraph.IsTree`, `SimpleGraph.spanningTrees`, `SimpleGraph.lewisSubgroup`).
- No formalization notes were found (`## Formalization Notes`).

## Module Map

- `Papers/arxiv_2302_09283/`: public root module re-exporting all 12 submodules below.
- `Papers/arxiv_2302_09283/SquareCycle.lean`: the square cycle $C_n^2$ (`squareCycleGraph`),
  translation automorphisms (`squareCycleTranslateIso`), frame edges $e_i$, window edges $f_i$,
  $\mathcal{F}(n)$, $\mathcal{W}(n)$, triangles $T_i$, and edge-set decompositions.
- `Papers/arxiv_2302_09283/EscapeRoutes.lean`: triangle convexity (`IsConvexAtTriangle`,
  `IsTriangleConvex`), escape routes $ES(n,k,j)$ (`escapeRoute`), strip graphs with tails
  $S_{n,k,j}$ (`stripGraphWithTails`), the window circulant graph (`windowCycleGraph`), and
  `IsTrivialConvexSubgraph`.
- `Papers/arxiv_2302_09283/StripTailsProperties.lean`: connectedness and triangle convexity of
  $S_{n,k,j}$ and $C_n^2$, and the odd-$n$ connectedness criterion for `windowCycleGraph`.
- `Papers/arxiv_2302_09283/StripGraph.lean`: spanning-tree count $t(G) = |T_G|$
  (`spanningTreeCard`), strip graphs $S_k$ (`stripGraph`), distance-square isomorphism with
  `(pathGraph k).graphPower 2`, and parity-split $F_n^2$ summation formulas (Lemma 2.6).
- `Papers/arxiv_2302_09283/StripGraphTrees.lean`: Kleitman–Golden formula $t(S_n) = F_{2n-2}$ for
  $n \ge 2$ (Lemma 2.5).
- `Papers/arxiv_2302_09283/TailDecomposition.lean`: structural decomposition of $S_{n,k,j}$ into
  core $S_{n-2k}$ plus $k$ pairs of degree-$1$ tail vertices.
- `Papers/arxiv_2302_09283/StripTails.lean`: degree-$1$ leaf-attachment invariance for spanning
  trees and $t(S_{n,k,j}) = t(S_{n-2k})$ (Lemma 2.8).
- `Papers/arxiv_2302_09283/WindowChain.lean`: window-chain frame propagation (Lemma 3.1),
  `IsNontrivialConnectedConvexSubgraph`, frame-free convex subgraph classification (Lemma 3.2), and
  maximal frame-run helpers.
- `Papers/arxiv_2302_09283/ConvexClassification.lean`: frame-containing convex subgraph
  classification (Lemma 3.3), full three-family classification of connected spanning convex
  subgraphs (Theorem 3.4), and inclusion/parameter rigidity of $S_{n,k,j}$.
- `Papers/arxiv_2302_09283/LewisSquareCycle.lean`: Lewis triangle-homotopy triviality
  (`lewisSubgroup v₀ 3 = ⊤`) for trees, $S_k$, and $S_{n,k,j}$; invariance under triangle
  completion; and winding-number obstructions (`lewisSubgroup v₀ 3 ≠ ⊤`) for $C_m$ ($m \ge 4$),
  `windowCycleGraph n` ($n \ge 5$ odd), and $C_n^2$ ($n \ge 7$).
- `Papers/arxiv_2302_09283/SmallSquareCycles56.lean`: direct verification that every spanning tree
  of $C_5^2$ or $C_6^2$ lies in some $S_{n,k,j}$.
- `Papers/arxiv_2302_09283/SpanningTreePartition.lean`: Lewis triangle-completion induction for
  $n \ge 7$, general containment for $n \ge 5$, unique convex container and disjoint union
  $T_{C_n^2} = \bigsqcup_{k,j} T_{S_{n,k,j}}$ (Theorem 4.1), and $t(C_n^2) = n F_n^2$
  (Corollary 4.2).

## Source Correspondence

| Source item (`main.tex`) | Lean declaration(s) (`Papers.arxiv_2302_09283.*`) |
|:--- |:--- |
| Definition 2.1 ($T_G$, $t(G)$) | `SimpleGraph.IsTree`, `SimpleGraph.spanningTrees`, `spanningTreeCard` |
| Definition 2.2 ($C_n^2$, $e_i$, $f_i$, $\mathcal{F}(n)$, $\mathcal{W}(n)$, $T_i$) | `squareCycleGraph`, `frameEdge`, `windowEdge`, `frameFinset`, `windowFinset`, `squareCycleTriangle`, `edgeSet_squareCycleGraph_eq_iUnion_triangle` |
| Definition 2.3 (triangle convexity) | `IsConvexAtTriangle`, `IsTriangleConvex` |
| Definition 2.4 ($S_k$) | `stripGraph`, `stripGraphIsoGraphPower` |
| Lemma 2.5 (`lem:kleitman1`) | `spanningTreeCard_stripGraph` |
| Lemma 2.6 (`fib3`) | `fib_sq_of_even`, `fib_sq_of_odd`, `fib_sq_eq_ite` |
| Definition 2.7 ($ES(n,k,j)$, $S_{n,k,j}$, trivial subgraphs) | `escapeRoute`, `stripGraphWithTails`, `windowCycleGraph`, `IsTrivialConvexSubgraph`, `connected_stripGraphWithTails`, `isTriangleConvex_stripGraphWithTails` |
| Lemma 2.8 (`lem:strip_tail`) | `spanningTreeCard_stripGraphWithTails` |
| Lemma 3.1 (`lem:pn`) | `frameEdge_mem_of_windowEdge_chain`, `image_frameEdge_subset_edgeSet_of_windowEdge_chain` |
| Lemma 3.2 (`lem:2-3`) | `eq_stripGraphWithTails_of_disjoint_frameFinset` |
| Lemma 3.3 (`lem:2-2`) | `eq_stripGraphWithTails_of_not_disjoint_frameFinset` |
| Theorem 3.4 (`th:4-4`) | `exists_eq_stripGraphWithTails_of_isNontrivialConnectedConvexSubgraph`, `isNontrivialConnectedConvexSubgraph_iff`, `connected_and_isTriangleConvex_iff` |
| Section 4 homotopy properties | `lewisSubgroup_three_eq_top_of_isTree`, `lewisSubgroup_three_stripGraph`, `lewisSubgroup_three_stripGraphWithTails`, `lewisSubgroup_three_sup_squareCycleTriangle_eq_top`, `lewisSubgroup_three_cycleGraph_ne_top`, `lewisSubgroup_three_windowCycleGraph_ne_top`, `lewisSubgroup_three_squareCycleGraph_ne_top` |
| Theorem 4.1 (`th:gsnkj`, disjoint-union display in Theorem 4.1) | `exists_le_stripGraphWithTails_of_isTree_five`, `exists_le_stripGraphWithTails_of_isTree_six`, `exists_le_stripGraphWithTails_of_isTree_ge_seven`, `exists_le_stripGraphWithTails_of_isTree`, `existsUnique_isNontrivialConnectedConvexSubgraph_of_isTree`, `pairwiseDisjoint_spanningTrees_stripGraphWithTails`, `spanningTrees_squareCycleGraph_eq_disjiUnion`, `spanningTreeCard_squareCycleGraph_eq_sum` |
| Corollary 4.2 (`kleitman`) | `spanningTreeCard_squareCycleGraph` |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2302_09283
lake exe axioms --module Papers.arxiv_2302_09283
```
