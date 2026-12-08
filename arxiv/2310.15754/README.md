# Linear MIM-width of the Square of Trees

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Svein Høgemo, *Linear MIM-width of the Square of Trees*
(`arXiv:2310.15754`), proving all definitions, supporting structural lemmas (Lemmas 1–4), and
Theorem 1 (general bounds and downward/upward tightness for all $k \ge 0$) unconditionally under
standard Lean axioms.

## Source & Attribution

- **Title**: *Linear MIM-width of the Square of Trees*
- **Author(s)**: Svein Høgemo
- **Copyright**: Copyright © 2023 Svein Høgemo (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.15754 (`arXiv:2310.15754v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Modules & Main Results

All declarations live in `namespace Papers.arxiv_2310_15754`, built directly on Mathlib's
`SimpleGraph` API (`Mathlib.Combinatorics.SimpleGraph.*` for simple graphs, walks, paths, trees,
acyclicity, extended graph distance, induced subgraphs, connected components, and graph
embeddings/isomorphisms) and re-exported by `Papers/arxiv_2310_15754/`.

- `Papers/arxiv_2310_15754/Defs.lean`: Neighborhoods, bipartite cut graphs, graph powers and
  squares, induced matchings, maximum induced matching size (`mim`), linear layouts, layout
  MIM-width, linear MIM-width, tree edge-deletion components, and $k$-neighbors.
- `Papers/arxiv_2310_15754/CutLemmas.lean`: Cut-crossing walk lemmas, Vågset's three-parts lemma
  (Lemma 3), and Jaffke–Kwon–Telle's graph-power bound (Lemma 4).
- `Papers/arxiv_2310_15754/TreeLemmas.lean`: Path Layout Lemma (Lemma 1), the $k$-neighbor
  characterization for trees (Lemma 2), and the $k = 0$ counterexample witness.
- `Papers/arxiv_2310_15754/MainTheorem.lean`: Theorem 1 lower and upper bounds, recursive tree
  families `LTree k` and `HTree k`, tightness proofs for all $k \ge 0$, and concrete witness at
  $k = 2$.

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2310_15754.*`) | Notes |
| :--- | :--- | :--- |
| Definition 1 (`main.tex:58-67`, graph power & square) | `graphPower`, `graphSquare`, `graphPower_one`, `graphSquare_adj_iff` | Standard simple-graph power $G^k$ and square $G^2$ via `SimpleGraph.edist` |
| Definition 2 (`main.tex:69-71`, linear layout) | `LinearLayout`, `prefixSet` | Vertex bijection `V ≃ Fin (Nat.card V)` |
| Definition 3 (`main.tex:75-78`, MIM & layout MIM-width) | `IsInducedMatching`, `mim`, `cutGraph`, `layoutMimWidth` | Maximum induced matching size across prefix cuts |
| Definition 4 (`main.tex:80-82`, linear MIM-width) | `linearMimWidth`, `exists_optimal_layout` | Minimum layout MIM-width over all linear layouts |
| Definition 5 (`main.tex:87-89`, $k$-neighbor) | `edgeComponent`, `IsKNeighbor` | Component of $T \setminus \{vu\}$ containing $u$ has $\mathrm{lmw} \ge k$ |
| Lemma 1 (`main.tex:95-97`, Path Layout Lemma) | `linearMimWidth_le_succ_of_path_components` | Path Layout Lemma (Høgemo–Telle–Vågset 2019, Lemma 1), proved from first principles |
| Lemma 2 (`main.tex:99-101`, $k$-neighbor characterization) | `linearMimWidth_ge_succ_of_exists_three_kNeighbors`, `linearMimWidth_ge_succ_iff_exists_three_kNeighbors`, `lemma2_counterexample_k_zero` | Backward direction for all $k \ge 0$; full equivalence for $k \ge 1$ (see Formalization Notes) |
| Lemma 3 (`main.tex:105-116`, three-parts lemma) | `linearMimWidth_gt_of_three_parts`, `lemma3_three_parts` | Vågset's three-parts lower-bound lemma for all $k \ge 0$ |
| Lemma 4 (`main.tex:120-127`, graph power bound) | `mim_cutGraph_graphPower_le_two_mul`, `layoutMimWidth_graphPower_le_two_mul`, `linearMimWidth_graphPower_le_two_mul` | Jaffke–Kwon–Telle (2019, Theorem 5) cut, layout, and linear MIM-width bounds, proved from first principles |
| Theorem 1, bounds (`main.tex:129-143`) | `linearMimWidth_le_linearMimWidth_square`, `linearMimWidth_square_le_two_mul`, `theorem_linearMimWidth_square_bounds` | $k \le \mathrm{lmw}(T^2) \le 2k$ for every finite tree $T$ with $\mathrm{lmw}(T) = k$ |
| Theorem 1, downward tightness (`main.tex:145-163`) | `LVert`, `LTree`, `isTree_LTree`, `linearMimWidth_LTree_and_square` | $\mathrm{lmw}(L(k)) = \mathrm{lmw}(L(k)^2) = k$ for all $k \ge 0$ |
| Theorem 1, upward tightness (`main.tex:165-183`) | `HVert`, `HTree`, `isTree_HTree`, `linearMimWidth_HTree_and_square` | $\mathrm{lmw}(H(k)) = k$ and $\mathrm{lmw}(H(k)^2) = \mathrm{lmw}(H(k)^2 \setminus \{u_k\}) = 2k$ for all $k \ge 0$ |
| Theorem 1, combined tightness & witness (`main.tex:129-183`) | `theorem_linearMimWidth_square_tight`, `witness_tightness_k_two` | Both bounds achieved for every $k \ge 0$; explicit non-degenerate witness at $k = 2$ |

## Formalization Notes

- **Boundary hypothesis $k \ge 1$ in Lemma 2 (`main.tex:99-101`, `arXiv:2310.15754`)**:
  Lemma 2 states that for any tree $T$, $\mathrm{lmw}(T) \ge k + 1$ if and
  only if $T$ has a vertex $x$ with at least three $k$-neighbors, without explicitly stating
  $k \ge 1$. At $k = 0$, the forward implication does not hold: the two-vertex path tree $P_2$
  (`SimpleGraph.pathGraph 2`) is a finite tree with $\mathrm{lmw}(P_2) = 1 \ge 0 + 1$, yet it has
  only two vertices and therefore no vertex with three $0$-neighbors. This boundary case is
  recorded by the compiling theorem `Papers.arxiv_2310_15754.lemma2_counterexample_k_zero`
  under standard Lean axioms. In the formalization, the backward direction
  (`Papers.arxiv_2310_15754.linearMimWidth_ge_succ_of_exists_three_kNeighbors`) is proved for all
  $k \ge 0$, and the full equivalence
  (`Papers.arxiv_2310_15754.linearMimWidth_ge_succ_iff_exists_three_kNeighbors`) is proved for
  all $k \ge 1$. All applications in Theorem 1 are unaffected: the inductive lower-bound step uses
  the forward direction at $k \ge 1$, and the tightness constructions $L(k + 1)$ and $H(k + 1)$
  use the backward direction at $k \ge 0$.
