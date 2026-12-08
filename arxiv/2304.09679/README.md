# Sparse graphs without long induced paths (`arXiv:2304.09679`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Oscar Defrain and Jean-Florent Raymond, *Sparse graphs without long induced paths* (`arXiv:2304.09679`, *Journal of Combinatorial Theory, Series B*, 2024).

## Formalization Notes

None. See `## Formalization Notes`.

## Source & Attribution

- **Title**: *Sparse graphs without long induced paths*
- **Author(s)**: Oscar Defrain, Jean-Florent Raymond
- **Copyright**: Copyright © 2024 Oscar Defrain, Jean-Florent Raymond (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.09679 (`arXiv:2304.09679v2`); DOI: https://doi.org/10.1016/j.jctb.2023.12.003; Journal of Combinatorial Theory, Series B
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every compiled mathematical definition, construction, remark, lemma, claim, theorem, and conjecture refutation proved in `main.tex` is formalized inside `namespace Papers.arxiv_2304_09679` with zero `sorry`s and verified strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external axiom pillars and no open-conjecture axioms.

The formalization builds directly on canonical shared graph-theory definitions:
- `SimpleGraph`, `SimpleGraph.Walk.IsPath`, `SimpleGraph.Walk.IsHamiltonian`, `SimpleGraph.Hom`, `SimpleGraph.Iso` from `Mathlib`;
- `SimpleGraph.Walk.IsInducedPath` from `PaperLib.Combinatorics.Grid.InfinitePath` and `PaperLib.Combinatorics.GraphConvexity.ChordalPaths`;
- `SimpleGraph.IsDegenerate`, `SimpleGraph.IsSubgraphDegenerate`, `SimpleGraph.degeneracy` from `PaperLib.Combinatorics.SimpleGraph.Degeneracy`;
- `SimpleGraph.HasHamiltonianPath` from `PaperLib.Combinatorics.ExtremalGraphTheory.HamiltonianExtremal`;
- `SimpleGraph.strongReachable`, `SimpleGraph.orderStrongColoringNum`, `SimpleGraph.strongColoringNum` from `PaperLib.Combinatorics.ShallowMinor.Defs`.

Historical background results cited in Section 1 of the paper (Nešetřil–Ossona de Mendez `\label{th:nodm}` and `\label{que:nodm}`, Galvin–Rival–Sands `\label{th:grs}`, Esperet–Lemoine–Maffray `\label{th:elm}`, and Hilaire–Raymond `\label{th:claire}`) provide motivation and context only and are not used in the paper's proofs; similarly, external graphics files referenced by `\includegraphics` (`blow`, `intervals`, `ribs`, `nested-ribs.pdf`, `onigiri`, `longlip`) are not bundled in the source archive, while all definitions and proofs carried in `main.tex` are formalized completely.

## Module Map

| Module | Contents |
|:--- |:--- |
| [Papers/arxiv_2304_09679/](Papers/arxiv_2304_09679/) | Top-level re-export of all 8 formalization modules |
| [`Intervals.lean`](Papers/arxiv_2304_09679/Intervals.lean) | Height function $h(\ell)$ (`eq:rec`, `eq:exp`), nested intervals $\mathcal{N}_\ell$ (`rem:nestint`), and complete binary tree `BinNode p` (`rem:bintree`) |
| [`Construction.lean`](Papers/arxiv_2304_09679/Construction.lean) | Binary tree blow-up $F_p$, ribs, ribbed graphs $G_\ell$, projection $\pi$ (`rem:preimage-partition`), sources, $B_\ell(s)$, $G_\ell(s)$, and separators $X_s$ |
| [`BasicProperties.lean`](Papers/arxiv_2304_09679/BasicProperties.lean) | Hamiltonian path in $F_p$ and $G_\ell$ (`lem:ham`), vertex count lower bound $|V(G_\ell)| \ge 2^{2^{\ell+1}}$ (`lem:taillede`), and exact $2$-degeneracy $\mathrm{d}(G_\ell) = 2$ (`lem:2deg`) |
| [`RibsAndTau.lean`](Papers/arxiv_2304_09679/RibsAndTau.lean) | $Q$-special sources, rank function $\tau$ (`rem:intertau`), separator property of $X_s$ (`lem:separation`), edge $\tau$-drop lemma (`lem:tau-decreasing`), unique minimum-depth node (`lem:depth-root`), and constant-$\tau$ induced-path bound (`lem:tau-constant`) |
| [`ColoringNumbers.lean`](Papers/arxiv_2304_09679/ColoringNumbers.lean) | Hourglass ancestor property (`cl:sablier`), non-rib and rib reachability bounds (`cl:8`, `cl:2r`), bridge to `SimpleGraph.strongColoringNum`, and linear bounds $\mathrm{col}_r(G_\ell) \le 2r+8$ and $\mathrm{scol}_r(G_\ell) \le 2r+9$ (`th:linecol`) |
| [`BimonotonePaths.lean`](Papers/arxiv_2304_09679/BimonotonePaths.lean) | Monotone/bimonotone walks (`claim:bimonotone`), monotonicity of $\tau$ (`claim:tau-increasing`, `claim:tau-increasing2`), and $847 \cdot \ell$ bound without $Q$-special sources (`lem:bluegreen`) |
| [`InducedPaths.lean`](Papers/arxiv_2304_09679/InducedPaths.lean) | Subtree trapping (`eq:interval-subtree`), at most two $Q$-special sources per rank (`lem:twosou`), and quadratic bound $|Q| \le 12719 \cdot \ell^2$ (`cl:elldeux`) |
| [`MainTheorem.lean`](Papers/arxiv_2304_09679/MainTheorem.lean) | Main theorem (`th:main` and $k \ge 2$ extension), universe-polymorphic `EsperetLemoineMaffrayConjecture` (`conj:esp`), and its disproof for every $k \ge 2$ |

## Source-to-Lean Correspondence

| Source Label | Lean Declaration(s) |
|:--- |:--- |
| `\label{rem:bintree}` | `BinNode`, `completeBinaryTree`, `card_binNode`, `completeBinaryTree_isTree` |
| `\label{eq:rec}`, `\label{eq:exp}` | `intervalHeight`, `intervalHeight_succ`, `intervalHeight_eq` |
| `\label{rem:nestint}` | `nestedIntervals`, `nestedIntervals_bounds`, `nestedIntervals_distinct_endpoints`, `nestedIntervals_rank_form`, `nestedIntervals_noncrossing` |
| `\label{sec:blozup}`, `\label{rem:preimage-partition}` | `BagSlot`, `BlowUpVertex`, `blowUpGraph`, `isRibEdge`, `graph`, `card_bag_root`, `card_bag_nonroot`, `card_blowUpVertex` |
| `\label{lem:ham}` | `blowUpGraph_exists_hamiltonian_walk_rootEdge`, `blowUpGraph_hasHamiltonianPath`, `graph_hasHamiltonianPath`, `graph_exists_path_card` |
| `\label{lem:taillede}` | `card_blowUpVertex_eq`, `card_blowUpVertex_ge` |
| `\label{lem:2deg}` | `graph_isSubgraphDegenerate`, `graph_isDegenerate`, `graph_isDegenerate_of_ge`, `graph_degeneracy_le`, `graph_degeneracy_eq` |
| `\label{sec:riiibs}`, `\label{rem:intertau}` | `IsSource`, `IsSourceOfRank`, `sourceRank`, `subtreeNodes`, `subGraph`, `sepSet`, `IsQSpecial`, `tau`, `tau_le_of_isInternalInSubtree`, `tau_eq_add_one_of_eq_or_isLeafOfSubtree` |
| `\label{lem:separation}` | `sepSet_separates` |
| `\label{rem:depth-decreasing}`, `\label{lem:tau-decreasing}` | `graph_adj_of_depth_lt`, `tau_decreasing` |
| `\label{lem:depth-root}` | `exists_unique_min_depth_node_of_walk` |
| `\label{lem:tau-constant}` | `tauConstantBound`, `tau_constant_bound` |
| `\label{claim:bimonotone}` | `IsMonotoneWalk`, `IsBimonotoneWalk`, `bimonotone_of_no_isQSpecial` |
| `\label{claim:tau-increasing}`, `\label{claim:tau-increasing2}` | `tau_nondecreasing_right`, `tau_nonincreasing_left` |
| `\label{lem:bluegreen}` | `length_le_of_no_isQSpecial` |
| `\label{eq:interval-subtree}` | `subset_subgraphVerts_sdiff_pred_of_isQSpecial` |
| `\label{lem:twosou}` | `card_isQSpecial_of_rank_le_two` |
| `\label{cl:elldeux}` | `isInducedPath_support_length_le` |
| `\label{th:main}` | `main_theorem`, `main_theorem_of_two_le` |
| `\label{conj:esp}` | `EsperetLemoineMaffrayAt`, `EsperetLemoineMaffrayConjecture`, `not_esperetLemoineMaffray_at_k`, `not_esperetLemoineMaffrayConjecture` |
| `\label{cl:sablier}`, `\label{th:linecol}` | `sablier_end_anc`, `sablier_internal_anc`, `card_nonrib_strictStrongReachable_le_eight`, `card_rib_strictStrongReachable_le_two_mul`, `graph_strictStrongColoringNum_le`, `graph_strongColoringNum_le`, `graph_class_linear_strictColoringNumbers`, `graph_class_linear_coloringNumbers` |
