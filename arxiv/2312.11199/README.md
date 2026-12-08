# Strong Edge Geodetic Problem on Complete Multipartite Graphs and Some Extremal Graphs (`arXiv:2312.11199v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Sandi Klavžar and Eva Zmazek, *Strong Edge Geodetic
Problem on Complete Multipartite Graphs and some Extremal Graphs for the Problem*
(`arXiv:2312.11199v1`), verified under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) with zero `sorry`s and zero custom axioms.

## Formalization Notes

All notes refer to the compiled LaTeX source `main.tex` of
Sandi Klavžar and Eva Zmazek, *Strong Edge Geodetic Problem on Complete Multipartite Graphs and
some Extremal Graphs for the Problem* (`arXiv:2312.11199v1`).

### 1. Isolated Vertices in Corollary 3.3 and $\mathrm{sg_e}(K_n) = n$ at $n = 1$

- **Compiled source location (`arXiv:2312.11199v1`)**: Section 3, lines
  397–405 (`\label{cor:simplicial}` and the immediately following remark on $K_n$).
- **Note**: Line 397 defines a vertex $u$ of a graph $G$ to be *simplicial* if its
  open neighborhood $N(u)$ induces a clique of $G$, argues *"If $u$ is a simplicial vertex and $v$
  its arbitrary neighbor, then $N[u] \subseteq N[v]$"*, and concludes in Corollary 3.3 that for any graph $G$, $\mathrm{sg_e}(G) \ge s(G)$, where $s(G)$ is
  the number of simplicial vertices of $G$ (followed on line 404 by $\mathrm{sg_e}(K_n) = n$).
  Unlike Lemma 3.1, Proposition 3.2, and
  Corollary 3.4 — all of which hold for arbitrary finite simple graphs without
  connectivity or minimum-degree hypotheses — the proof step on line 397 requires $u$ to possess at
  least one neighbor $v$. When $u$ is an isolated vertex ($\deg_G(u) = 0$), its empty open
  neighborhood $N(u) = \emptyset$ vacuously induces a clique so $u$ contributes to $s(G)$, yet no
  edge is incident to $u$ and $V(G) \setminus \{u\}$ covers all edges of $G$:
  1. On $G = K_2 \sqcup K_1$ (a 3-vertex graph with a nonempty edge set), all three vertices have
     clique open neighborhoods so $s(G) = 3$, whereas the endpoints of the unique edge form a
     strong edge geodetic set of size $2$, giving $\mathrm{sg_e}(G) = 2 < 3 = s(G)$ (consistent
     with Proposition 3.2, since the isolated vertex has no dominant neighbor).
  2. Even among connected graphs, on $G = K_1$ ($n = 1$), $s(K_1) = 1$, whereas $E(K_1) = \emptyset$
     is vacuously covered by $\emptyset$, giving $\mathrm{sg_e}(K_1) = 0 < 1$.
- **Compiling Lean counterexamples (`Papers/arxiv_2312_11199/Extremal.lean`)**:
  - `Papers.arxiv_2312_11199.not_simplicialCount_le_strongEdgeGeodeticNum_isolatedEdgeGraph`
    (with `Papers.arxiv_2312_11199.isolatedEdgeGraph_ne_bot`,
    `Papers.arxiv_2312_11199.simplicialCount_isolatedEdgeGraph`, and
    `Papers.arxiv_2312_11199.strongEdgeGeodeticNum_isolatedEdgeGraph` on `SimpleGraph (Fin 3)`).
  - `Papers.arxiv_2312_11199.not_simplicialCount_le_strongEdgeGeodeticNum_completeGraph_fin_one`
    (with `Papers.arxiv_2312_11199.connected_completeGraph_fin_one`,
    `Papers.arxiv_2312_11199.simplicialCount_completeGraph_fin_one`, and
    `Papers.arxiv_2312_11199.strongEdgeGeodeticNum_completeGraph_fin_one` on
    `completeGraph (Fin 1)`).
- **Amended statements (`Papers/arxiv_2312_11199/Extremal.lean`)**:
  - Unconditional bound on arbitrary finite simple graphs:
    `Papers.arxiv_2312_11199.ncard_isSimplicial_and_exists_adj_le_strongEdgeGeodeticNum` proves
    that $\mathrm{sg_e}(G)$ is at least the number of non-isolated simplicial vertices of $G$.
  - Isolation-free and nontrivial-connected bounds:
    `Papers.arxiv_2312_11199.simplicialCount_le_strongEdgeGeodeticNum` proves
    $\mathrm{sg_e}(G) \ge s(G)$ whenever every vertex of $G$ has at least one neighbor
    (`∀ u, ∃ v, G.Adj u v`),
    `Papers.arxiv_2312_11199.simplicialCount_le_strongEdgeGeodeticNum_of_connected` specializes
    this to all connected finite graphs on `[Nontrivial V]`, and
    `Papers.arxiv_2312_11199.strongEdgeGeodeticNum_completeGraph` proves $\mathrm{sg_e}(K_n) = n$
    for all $n \ge 2$.

## Source & Attribution

- **Title**: *Strong Edge Geodetic Problem on Complete Multipartite Graphs and some Extremal Graphs for the Problem*
- **Author(s)**: Sandi Klavžar and Eva Zmazek
- **Source**: https://arxiv.org/abs/2312.11199 (`arXiv:2312.11199v1`, submitted 18 December 2023; `main.tex`)
- **Copyright**: Copyright © 2023 Sandi Klavžar and Eva Zmazek, retained under CC BY 4.0.
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`, https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original preprint is provided "as-is" and without warranties of any kind, as set forth in Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv-2312.11199*` together with `README.md` constitute an AI-generated formalization adapted from `arXiv:2312.11199v1`, translating the paper's definitions, statements, and proofs into machine-checked Lean 4 code. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every definition, lemma, proposition, theorem, and corollary in `arXiv:2312.11199v1` is formalized
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero imported
megatheorems, zero open-conjecture hypotheses, and zero unformalized sections:

1. **General strong edge geodetic coverings**
   (`PaperLib/Combinatorics/SimpleGraph/GeodeticCover.lean`): strong edge geodetic path
   assignments (`SimpleGraph.IsStrongEdgeGeodeticAssign`), strong edge geodetic sets
   (`SimpleGraph.IsStrongEdgeGeodeticSet`), the strong edge geodetic number $\mathrm{sg_e}(G)$
   (`SimpleGraph.strongEdgeGeodeticNum`), equivalence with total geodesic assignments on connected
   graphs, isomorphism invariance, and path-graph evaluations.
2. **Complete bipartite and complete multipartite graphs** (`BipartiteLower.lean`,
   `Bipartite.lean`, `Multipartite.lean`): part containment, even and odd degree/pair-counting
   lower bounds, explicit round-robin $(n - 1)$-edge-coloring coverings of $K_{n, m}$, the exact
   closed-form formula for $\mathrm{sg_e}(K_{n, m})$ for all $n \ge m \ge 2$, and the exact closed-form formula for
   $\mathrm{sg_e}(K_{n_1, \dots, n_k})$ for all $k \ge 2$ and $2 \le n_1 \le \dots \le n_k$.
3. **Extremal graphs and Cartesian products $P_n \mathbin{\square} K_m$**
   (`Extremal.lean`, `CartesianProduct.lean`): dominant neighbors (`IsDominantNeighbor`),
   closed-neighborhood equivalence with canonical true twins (`SimpleGraph.AreTrueTwins` from
   `PaperLib.Combinatorics.SpectralGraph.ConvexLaplacian`), the geodesic endpoint obstruction
   and forced membership lemma, the characterization $\mathrm{sg_e}(G) =
   n(G)$ if and only if every vertex admits a dominant neighbor,
   simplicial-vertex and universal-vertex bounds,
   and the exact three-regime formula for $\mathrm{sg_e}(P_n \mathbin{\square} K_m)$ for all
   $m \ge 3$ and $n \ge 2$, including the correction
   $\mathrm{sg_e}(P_2 \mathbin{\square} K_m) = 2m - 1 \ne 2m - 2$ and the square-order corollary
   $\mathrm{sg_e}(P_{k^2} \mathbin{\square} K_m) = m k$.
4. **Source statement note**: `## Formalization Notes` records the isolated-vertex boundary in
   Corollary 3.3 and $\mathrm{sg_e}(K_n) = n$ at $n = 1$, together with
   compiling counterexamples and both the unconditional non-isolated simplicial bound and the
   isolation-free / nontrivial-connected bounds.

## Section-to-Module Mapping

All declarations in `Papers/arxiv_2312_11199/*.lean` live inside `namespace Papers.arxiv_2312_11199`.

| Module | Source section (`main.tex`) | Key Lean declarations |
|:--- |:--- |:--- |
| [`PaperLib/Combinatorics/SimpleGraph/GeodeticCover.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SimpleGraph/GeodeticCover.lean) | Abstract & Section 1 (lines 122–154) | `SimpleGraph.IsStrongEdgeGeodeticAssign`, `SimpleGraph.IsStrongEdgeGeodeticSet`, `SimpleGraph.strongEdgeGeodeticNum`, `SimpleGraph.Connected.isStrongEdgeGeodeticSet_iff_total`, `SimpleGraph.Iso.strongEdgeGeodeticNum_eq`, `SimpleGraph.strongEdgeGeodeticNum_pathGraph` |
| [`BipartiteLower.lean`](Papers/arxiv_2312_11199/BipartiteLower.lean) | Section 2 (`\label{lemma: atleastonepartofKnm}`, lines 188–243) | `Papers.arxiv_2312_11199.range_inl_subset_or_range_inr_subset_of_isStrongEdgeGeodeticSet`, `Papers.arxiv_2312_11199.add_one_le_card_of_inr_subset_isStrongEdgeGeodeticSet`, `Papers.arxiv_2312_11199.le_strongEdgeGeodeticNum_completeBipartiteGraph`, `Papers.arxiv_2312_11199.two_mul_div_add_le_card_of_odd_of_inl_subset_isStrongEdgeGeodeticSet` |
| [`Bipartite.lean`](Papers/arxiv_2312_11199/Bipartite.lean) | Section 2 (`\label{thm:complete bipartite}`, lines 164–186, 244–331) | `Papers.arxiv_2312_11199.roundRobinEdgeColor`, `Papers.arxiv_2312_11199.strongEdgeGeodeticNum_completeBipartiteGraph_of_even`, `Papers.arxiv_2312_11199.strongEdgeGeodeticNum_completeBipartiteGraph_of_odd`, `Papers.arxiv_2312_11199.strongEdgeGeodeticNum_completeBipartiteGraph` |
| [`Multipartite.lean`](Papers/arxiv_2312_11199/Multipartite.lean) | Section 2 (`\label{thm:complete multipartite}`, lines 333–362) | `Papers.arxiv_2312_11199.isStrongEdgeGeodeticSet_preimage_completeMultipartiteGraph`, `Papers.arxiv_2312_11199.exists_part_forall_ne_part_subset_of_isStrongEdgeGeodeticSet`, `Papers.arxiv_2312_11199.strongEdgeGeodeticNum_completeMultipartiteGraph_of_even`, `Papers.arxiv_2312_11199.strongEdgeGeodeticNum_completeMultipartiteGraph_of_odd`, `Papers.arxiv_2312_11199.strongEdgeGeodeticNum_completeMultipartiteGraph` |
| [`Extremal.lean`](Papers/arxiv_2312_11199/Extremal.lean) | Section 3 (`\label{lem:useful}`, lines 371–416) | `Papers.arxiv_2312_11199.IsDominantNeighbor`, `Papers.arxiv_2312_11199.areTrueTwins_iff_closedNeighborSet_eq`, `Papers.arxiv_2312_11199.eq_endpoints_of_isDominantNeighbor_of_isGeodesic_of_mem_edges`, `Papers.arxiv_2312_11199.mem_of_isDominantNeighbor_of_isStrongEdgeGeodeticSet`, `Papers.arxiv_2312_11199.mem_and_mem_of_areTrueTwins_of_isStrongEdgeGeodeticSet`, `Papers.arxiv_2312_11199.strongEdgeGeodeticNum_eq_card_iff_forall_exists_isDominantNeighbor`, `Papers.arxiv_2312_11199.simplicialCount`, `Papers.arxiv_2312_11199.ncard_isSimplicial_and_exists_adj_le_strongEdgeGeodeticNum`, `Papers.arxiv_2312_11199.simplicialCount_le_strongEdgeGeodeticNum`, `Papers.arxiv_2312_11199.simplicialCount_le_strongEdgeGeodeticNum_of_connected`, `Papers.arxiv_2312_11199.strongEdgeGeodeticNum_completeGraph`, `Papers.arxiv_2312_11199.card_sub_one_le_strongEdgeGeodeticNum_of_exists_isUniversal`, `Papers.arxiv_2312_11199.strongEdgeGeodeticNum_eq_card_sub_one_of_existsUnique_isUniversal` |
| [`CartesianProduct.lean`](Papers/arxiv_2312_11199/CartesianProduct.lean) | Section 3 (`\label{thm:path-by-complete}` & corollary, lines 417–673) | `Papers.arxiv_2312_11199.edist_pathGraph_boxProd_completeGraph`, `Papers.arxiv_2312_11199.vertical_edge_unique_of_isGeodesic_pathGraph_boxProd_completeGraph`, `Papers.arxiv_2312_11199.layer_card_mul_ge`, `Papers.arxiv_2312_11199.strongEdgeGeodeticNum_pathGraph_boxProd_completeGraph_of_eq_sq`, `Papers.arxiv_2312_11199.strongEdgeGeodeticNum_pathGraph_boxProd_completeGraph_of_add_le`, `Papers.arxiv_2312_11199.strongEdgeGeodeticNum_pathGraph_boxProd_completeGraph_of_add_gt`, `Papers.arxiv_2312_11199.strongEdgeGeodeticNum_pathGraph_boxProd_completeGraph`, `Papers.arxiv_2312_11199.strongEdgeGeodeticNum_pathGraph_two_boxProd_completeGraph`, `Papers.arxiv_2312_11199.strongEdgeGeodeticNum_pathGraph_sq_boxProd_completeGraph` |
| [`Papers/arxiv_2312_11199/`](Papers/arxiv_2312_11199/) | Top-level paper umbrella | Re-exports `BipartiteLower`, `Bipartite`, `Multipartite`, `Extremal`, and `CartesianProduct` |

## Verification Commands

```bash
lake build --no-ansi -q PaperLib.Combinatorics.SimpleGraph.GeodeticCover 'Papers.arxiv_2312_11199'
lake exe runLinter --no-build PaperLib.Combinatorics.SimpleGraph.GeodeticCover 'Papers.arxiv_2312_11199'
lake exe module-system PaperLib.Combinatorics.SimpleGraph.GeodeticCover 'Papers.arxiv_2312_11199'
lake exe axioms --module PaperLib.Combinatorics.SimpleGraph.GeodeticCover
lake exe axioms --module 'Papers.arxiv_2312_11199'
```
