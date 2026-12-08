# A Note on Universal Graphs for Spanning Trees (`arXiv:2311.01488`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ervin Győri, Binlong Li, Nika Salia, and Casey Tompkins,
*A note on universal graphs for spanning trees* (`arXiv:2311.01488`), proved unconditionally under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Source: Ervin Győri, Binlong Li, Nika Salia, and Casey Tompkins, *A note on universal graphs for
spanning trees*, `arXiv:2311.01488` (`main.tex`).

None.

## Source & Attribution

- **Title**: *A note on universal graphs for spanning trees*
- **Author(s)**: Ervin Győri, Binlong Li, Nika Salia, Casey Tompkins
- **Copyright**: Copyright © 2023 Ervin Győri, Binlong Li, Nika Salia, Casey Tompkins (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.01488 (`arXiv:2311.01488v2`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Summary & Scope

An $n$-vertex graph $G$ is universal for spanning trees if $G$ contains every $n$-vertex tree as a
subgraph. Following Chung and Graham, $\mathrm{s}(n)$ denotes the minimum number of edges of an
$n$-vertex graph universal for spanning trees, and $\mathrm{s}^*(n)$ denotes the minimum number of
edges of any graph (with no restriction on the number of vertices) containing every $n$-vertex tree
as a subgraph.

This formalization covers all definitions, observations, and Theorem 1 of
`arXiv:2311.01488` on canonical `SimpleGraph` carriers (`Mathlib.Combinatorics.SimpleGraph.*` and
`SimpleGraph.starForest` from `PaperLib.Combinatorics.HereditaryGraph.ChiBounded`), proved
entirely under standard Lean axioms:

- For every $n \in \mathbb{N}$, $\mathrm{s}^*(n) \le \mathrm{s}(n)$, and $\mathrm{s}^*(n)$ equals
  the minimum edge count over all graphs (of any vertex cardinality, finite or infinite, with
  finite edge set) containing every $n$-vertex tree.
- Any graph containing all $n$-vertex trees contains all finite forests on at most $n$ vertices, in
  particular each star forest $F_i$ of $i$ vertex-disjoint stars on $\lfloor n/i \rfloor$ vertices
  for $1 \le i \le \lfloor n/2 \rfloor$.
- Sequential greedy red-edge coloring yields at least
  $\sum_{k=1}^{\lfloor n/2 \rfloor} (\lfloor n/k \rfloor - 1)$ distinct edges in every
  $n$-tree-universal graph.
- Via the floor bound and comparison with
  $\int_1^{\lfloor n/2 \rfloor} (n/x - 2)\,dx = n \log \lfloor n/2 \rfloor - 2(\lfloor n/2 \rfloor - 1)$,
  every positive integer $n \ge 1$ satisfies
  $$n \log n - (1 + \log 3)\,n \le \mathrm{s}^*(n) \le \mathrm{s}(n),$$
  establishing $n \log n - O(n) \le \mathrm{s}^*(n)$ (in both explicit-constant and
  `Asymptotics.IsBigO` formulations).

Historical upper and earlier lower bounds of Chung–Graham–Pippenger cited in the Introduction as
context are not proved in the paper and are outside the scope of this formalization.

## Module Structure

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2311_01488/` | Root umbrella re-exporting all modules for `arXiv:2311.01488`. |
| `Papers/arxiv_2311_01488/Defs.lean` | `IsTreeUniversal`, `IsSpanningTreeUniversal`, `spanningTreeUniversalEdgeMin` ($\mathrm{s}(n)$), `treeUniversalEdgeMin` ($\mathrm{s}^*(n)$), $\mathrm{s}^*(n) \le \mathrm{s}(n)$, universe-polymorphic characterizations, and exact values for $n \le 3$. |
| `Papers/arxiv_2311_01488/StarForestColoring.lean` | Forest containment (`IsTreeUniversal.isContained_of_isAcyclic`), star-forest embeddings $F_i \sqsubseteq G$, sequential greedy red-edge coloring (`exists_redEdges_of_isTreeUniversal`), and $\sum_{k=1}^{\lfloor n/2 \rfloor} (\lfloor n/k \rfloor - 1) \le \mathrm{s}^*(n)$. |
| `Papers/arxiv_2311_01488/MainTheorem.lean` | Floor bound, sum-integral comparisons, explicit integral evaluation, and Theorem 1 lower bounds for $\mathrm{s}^*(n)$ and $\mathrm{s}(n)$. |

## Correspondence with Source Paper

| Source item (`main.tex`) | Lean declaration(s) (in `Papers.arxiv_2311_01488`) |
|:--- |:--- |
| Section 1 (lines 115–117): $\mathrm{s}(n)$, $\mathrm{s}^*(n)$, $\mathrm{s}^*(n) \le \mathrm{s}(n)$ | `IsTreeUniversal`, `IsSpanningTreeUniversal`, `spanningTreeUniversalEdgeMin`, `treeUniversalEdgeMin`, `treeUniversalEdgeMin_le_spanningTreeUniversalEdgeMin` |
| Section 2 (line 135): forest containment observation | `IsTreeUniversal.isContained_of_isAcyclic` |
| Section 2 (lines 137–151): star forests $F_i$ and sequential red-edge coloring | `isAcyclic_starForest`, `IsTreeUniversal.starForest_isContained`, `exists_redEdges_of_isTreeUniversal`, `sum_div_sub_one_le_treeUniversalEdgeMin` |
| Section 2 (lines 152–158): floor & sum-integral chain | `sum_div_sub_two_lt_sum_natDiv_sub_one`, `integral_div_sub_two_le_sum`, `integral_div_sub_two_lt_sum`, `integral_div_sub_two_eq` |
| Theorem 1 (`\label{main}`, lines 129–132): $n \log n - O(n) \le \mathrm{s}^*(n)$ | `treeUniversalEdgeMin_ge_mul_log_sub_explicit`, `treeUniversalEdgeMin_ge_mul_log_sub_linear`, `treeUniversalEdgeMin_ge_mul_log_sub_isBigO` |
