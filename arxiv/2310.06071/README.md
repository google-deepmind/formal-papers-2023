# A new lower bound for doubly metric dimension and related extremal differences (`arXiv:2310.06071`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jozef Kratica, Vera Kovačević-Vujčić, and Mirjana Čangalović, *"A new lower bound for doubly metric dimension and related extremal differences"* (`arXiv:2310.06071`).

## Formalization Notes

Minor boundary-hypothesis discrepancies in the compiled text `paper.tex` (`arXiv:2310.06071`) that are amended in the formalized statements, together with verified Lean 4 counterexamples on genuine connected `SimpleGraph` instances:

1. **Proposition 2 (`\label{dou1a}`, line 146): `ψ(G) ≤ n - 1` fails at `n = 2` (and requires connectedness).**
   - **Note**: The compiled text states `"Let G be any graph of order n, then 2 ≤ ψ(G) ≤ n - 1"` (citing Caceres et al.). The upper bound `ψ(G) ≤ n - 1` requires `G` to be connected and `n ≥ 3`: on the unique connected graph of order `2`, `P_2 = K_2`, every single vertex fails to doubly resolve `{0, 1}`, so `ψ(P_2) = 2 > 2 - 1 = 1`; and on the disconnected edgeless graph `⊥` of order `3`, no pair of vertices doubly resolves a vertex outside it, so `ψ(⊥_3) = 3 > 3 - 1 = 2`.
   - **Lean counterexamples**: `Papers.arxiv_2310_06071.connected_and_one_lt_doublyMetricDim_pathGraph_two` proves `(pathGraph 2).Connected ∧ 1 < (pathGraph 2).doublyMetricDim`, and `Papers.arxiv_2310_06071.doublyMetricDim_bot_fin_three` proves `(⊥ : SimpleGraph (Fin 3)).doublyMetricDim = 3`, both in [`HittingBounds.lean`](Papers/arxiv_2310_06071/HittingBounds.lean).
   - **Formalized statement**: `SimpleGraph.two_le_doublyMetricDim_of_nontrivial` (`2 ≤ n` finite) and `SimpleGraph.Connected.doublyMetricDim_le_card_sub_one` (`G.Connected` and `3 ≤ Nat.card V`) in `PaperLib.Combinatorics.SimpleGraph.DoublyMetric.Basic`.

2. **Proposition 6 (`\label{edim1}`, line 162): `β_E(P_2) = β_E(K_2) = 0`, not `1`.**
   - **Note**: The compiled text states `"For n ≥ 2 it holds β_E(P_n) = β(P_n) = 1, ... β_E(K_n) = β(K_n) = n - 1"`. At `n = 2`, `P_2 = K_2` has only a single edge, so the empty set `∅` vacuously resolves all pairs of distinct edges and `β_E(P_2) = β_E(K_2) = 0` (the non-triviality of `E(G)` and the formula `β_E(P_n) = 1`, `β_E(K_n) = n - 1` hold for `n ≥ 3`).
   - **Lean counterexample**: `Papers.arxiv_2310_06071.edgeMetricDim_top_fin_two` and `Papers.arxiv_2310_06071.edgeMetricDim_pathGraph_two` in [`HittingBounds.lean`](Papers/arxiv_2310_06071/HittingBounds.lean) prove `(⊤ : SimpleGraph (Fin 2)).edgeMetricDim = 0` and `(pathGraph 2).edgeMetricDim = 0`.
   - **Formalized statement**: `SimpleGraph.edgeMetricDim_pathGraph` (`3 ≤ n`), `SimpleGraph.Connected.edgeMetricDim_eq_one_iff` (`3 ≤ Fintype.card V`), `SimpleGraph.edgeMetricDim_cycleGraph` (`3 ≤ n`), and `SimpleGraph.edgeMetricDim_top` (`3 ≤ Fintype.card V`) in `PaperLib.Combinatorics.SimpleGraph.DoublyMetric.DimensionClassifications`, together with `Papers.arxiv_2310_06071.metricDim_pathGraph_eq_one` (`2 ≤ n`), `Papers.arxiv_2310_06071.metricDim_cycleGraph_eq_two` (`3 ≤ n`, the standard cycle domain as in Proposition 5), and `SimpleGraph.metricDim_top` (`PaperLib.Combinatorics.SimpleGraph.MetricDimensionExtremal`).

Note that Sections 2 and 3 of the paper only invoke Propositions 2 and 6 on connected graphs of order `n ≥ 3` (or `n ≥ 4`), where all cited bounds hold as stated.

## Source & Attribution

- **Title**: *A new lower bound for doubly metric dimension and related extremal differences*
- **Author(s)**: Jozef Kratica, Vera Kovačević-Vujčić, Mirjana Čangalović
- **Copyright**: Copyright © 2023 Jozef Kratica, Vera Kovačević-Vujčić, Mirjana Čangalović (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.06071 (`arXiv:2310.06071v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All results from Sections 1–3 of `paper.tex`—including the background metric, edge metric, doubly metric, and mixed metric dimension classifications cited from the literature, the hitting-set invariants `mhsLt` and `mhsLe`, the benchmark tree family `primeTree` ($T'_n$, Figure 1), and every theorem, lemma, proposition, property, and corollary—are formally proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) only, with no `sorry`s and no additional axioms.

Two Section 1 boundary omissions in the preprint statement wording (Proposition 2 for `P_2 = K_2` and disconnected `⊥_3`, and Proposition 6 for `P_2 = K_2`) are made explicit as minimal boundary hypotheses in the formalized statements and documented with Lean counterexamples in `## Formalization Notes`; routine edge-existence and nontriviality assumptions (e.g. in Property 1 `\label{mhsg2}` and Proposition 8 `\label{mpath}`) are made explicit directly in the theorem signatures.

## Module Overview

- `Papers.arxiv_2310_06071` ([`Papers/arxiv_2310_06071/`](Papers/arxiv_2310_06071/)): Public entry point re-exporting all formalization modules for the paper.
- [`Defs.lean`](Papers/arxiv_2310_06071/Defs.lean):
  - Closer-set complements (`complCloserSet`), strict and non-strict closer-set families and hitting-set invariants (`ltCloserFamily`, `leCloserFamily`, `IsLtHittingSet`, `mhsLt`, `IsLeHittingSet`, `mhsLe`) bridged to `Set.IsHittingSet` (`isLtHittingSet_iff_isHittingSet`, `isLeHittingSet_iff_isHittingSet`), and `mhsLe ≤ mhsLt` on finite graphs.
  - Extremal difference `extDiff` over connected simple graphs on `Fin n` with isomorphism-transport and sharp-bound API lemmas.
  - Star graph exact distance/closer-set evaluations (`starGraph`), benchmark trees `primeTree n` ($T'_n$, `\label{dedge}` / Figure 1 `\label{ston}`), acyclicity (`isTree_primeTree`), leaf counts (`card_leaves_primeTree`), and doubly metric dimension (`doublyMetricDim_primeTree`).
- [`HittingBounds.lean`](Papers/arxiv_2310_06071/HittingBounds.lean):
  - Section 1 equidistant-set identities (`equidistantSet_eq_complCloserSet_sdiff_closerSet`), `2 ≤ mhsLt G` when an edge exists (`two_le_mhsLt_of_exists_adj`, Property 1 `\label{mhsg2}`), mixed-metric hitting property and `mhsLt G ≤ G.mixedMetricDim` (Proposition 1 `\label{mmetd}`, Corollary 1 `\label{mmetd2}`), and extremal-difference minimum / order-2 remarks (`isLeast_sub_neg_extDiff`, `extDiff_two_eq`).
  - Section 2 hitting-set lower bound for doubly metric dimension (`Connected.isLeHittingSet_of_isDoublyResolvingSet`, Theorem 2 `\label{doub}`, and `Connected.mhsLe_le_doublyMetricDim`, Corollary 3 `\label{doub2}`).
  - Exact evaluations of `mhsLe` and `mhsLt` on paths (`pathGraph`), stars (`starGraph`), complete graphs (`⊤`), and complete bipartite graphs $K_{2,m}$ (`completeBipartiteGraph`) (Proposition 10 `\label{hitst}` (i)–(iv)), Proposition 6's exact metric dimensions on paths (`metricDim_pathGraph_eq_one`) and cycles (`metricDim_cycleGraph_eq_two`), plus the general tight bounds `mhsLe G ≤ mhsLt G`, `2 ≤ mhsLe G ≤ |V| - 1`, and `mhsLt G ≤ |V|` for connected graphs of order `n ≥ 3` (Lemma 1 `\label{hitl1}`).
- [`PrimeTreeEdgeDiff.lean`](Papers/arxiv_2310_06071/PrimeTreeEdgeDiff.lean):
  - Section 3 closed-form shortest-path distances in `primeTree n` (`4 ≤ n`), verification that `{0, n - n / 2}` is an edge metric generator (`isEdgeMetricGenerator_primeTree_endpoints`), and exact edge metric dimension `(primeTree n).edgeMetricDim = 2`.
  - Order-3 extremal differences `(ψ - β_E)(3) = 1` and `(β_E - ψ)(3) = 0` (Property 2 `\label{dedge3}`), general `n ≥ 4` bounds `⌊n / 2⌋ - 1 ≤ (ψ - β_E)(n) ≤ n - 3` (Theorem 7 `\label{dedge}`), and concrete checks on `primeTree 8` and `primeTree 9`.
- [`ExtremalDifferences.lean`](Papers/arxiv_2310_06071/ExtremalDifferences.lean):
  - Section 3 extremal differences `(mhs_≤ - ψ)(n) = 0` and `(ψ - mhs_≤)(n) = n - 3` (Theorem 3 `\label{psimhs1}`), `(mhs_≤ - mhs_<)(n) = 0` and `(mhs_< - mhs_≤)(n) = n - 2` (Theorem 4 `\label{hslel1}`), maximal-neighbor characterizations `mhsLt G = |V| ↔ G.IsMaximalNeighborGraph ↔ G.mixedMetricDim = |V|` (Theorem 5 `\label{mngt2}`, Corollary 4 `\label{mngt2a}`), and `(mhs_< - β_M)(n) = 0` and `(β_M - mhs_<)(n) = n - 3` (Theorem 6 `\label{mdiml1}`).

### Supporting Graph-Dimension Library

Background results cited in Section 1 (`\label{dou1a}`–`\label{mngt}`) are formalized in the shared simple-graph library and re-exported into `Defs.lean` (with path and cycle `metricDim` proved directly in [`HittingBounds.lean`](Papers/arxiv_2310_06071/HittingBounds.lean)):
- `PaperLib.Combinatorics.SimpleGraph.MetricDimension`: `IsMetricGenerator`, `metricDim`, `IsMixedMetricGenerator`, `mixedMetricDim`, `two_le_mixedMetricDim_of_exists_adj`, and `mixedMetricDim_le_card`.
- `PaperLib.Combinatorics.SimpleGraph.DoublyMetric.Basic`: `DoublyResolves`, `IsDoublyResolvingSet`, `doublyMetricDim`, general bounds `2 ≤ ψ(G) ≤ n - 1` (`n ≥ 3`), and exact values on complete graphs, trees (`ψ(T) = |leaves(T)|`), paths, and cycles (Propositions 2–5 and Corollary 2).
- `PaperLib.Combinatorics.SimpleGraph.MetricDimensionExtremal`: exact `metricDim` value on complete graphs (`SimpleGraph.metricDim_top`, Proposition 6).
- `PaperLib.Combinatorics.SimpleGraph.DoublyMetric.DimensionClassifications`: `Connected.clog_maxDegree_le_edgeMetricDim` (Proposition 7), exact values and characterizations for `edgeMetricDim` and `mixedMetricDim` on paths, cycles, complete graphs, and complete bipartite graphs $K_{r,t}$ (Propositions 6, 8, and 9).
- `PaperLib.Combinatorics.SimpleGraph.DoublyMetric.MaximalNeighbor`: `IsMaximalNeighborGraph` (Definition 4) and `mixedMetricDim_eq_card_iff_isMaximalNeighborGraph` (Theorem 1).

## Source-to-Lean Correspondence

| Source item (`paper.tex`) | Description | Lean declaration(s) |
|:--- |:--- |:--- |
| Def. 1 | Closer sets & complements | `SimpleGraph.closerSet`, `complCloserSet`, `SimpleGraph.equidistantSet`, `equidistantSet_eq_complCloserSet_sdiff_closerSet` |
| Def. 2–3 | Strict hitting sets & `mhs_<(G)` | `Set.IsHittingSet`, `ltCloserFamily`, `IsLtHittingSet`, `isLtHittingSet_iff_isHittingSet`, `sUnion_ltCloserFamily_of_connected`, `mhsLt` |
| Property 1 | `mhs_<(G) ≥ 2` (requires an edge) | `two_le_mhsLt_of_exists_adj`, `two_le_mhsLt_of_connected` |
| Prop. 1, Cor. 1 | `W_{uv} ∩ M ≠ ∅` & `β_M(G) ≥ mhs_<(G)` | `Connected.closerSet_inter_nonempty_of_isMixedMetricGenerator`, `Connected.isLtHittingSet_of_isMixedMetricGenerator`, `Connected.mhsLt_le_mixedMetricDim` |
| Prop. 2–5, Cor. 2 (`\label{dou1a}`–`\label{dcyc}`) | Bounds & exact values for `ψ` | `two_le_doublyMetricDim_of_nontrivial`, `Connected.doublyMetricDim_le_card_sub_one`, `doublyMetricDim_top`, `IsTree.doublyMetricDim_eq`, `doublyMetricDim_pathGraph`, `doublyMetricDim_cycleGraph` |
| Prop. 6–7 | Bounds & exact values for `β`, `β_E` | `metricDim_pathGraph_eq_one`, `edgeMetricDim_pathGraph`, `Connected.edgeMetricDim_eq_one_iff`, `metricDim_cycleGraph_eq_two`, `edgeMetricDim_cycleGraph`, `SimpleGraph.metricDim_top`, `edgeMetricDim_top`, `Connected.clog_maxDegree_le_edgeMetricDim` |
| Prop. 8–9 | Bounds & exact values for `β_M` | `SimpleGraph.two_le_mixedMetricDim_of_exists_adj`, `SimpleGraph.mixedMetricDim_le_card`, `mixedMetricDim_pathGraph`, `Connected.mixedMetricDim_eq_two_iff`, `mixedMetricDim_completeBipartiteGraph` |
| Def. 4, Thm. 1 | Maximal neighbor graphs | `SimpleGraph.IsMaximalNeighborGraph`, `SimpleGraph.mixedMetricDim_eq_card_iff_isMaximalNeighborGraph` |
| Def. 5 | Non-strict hitting invariant `mhs_≤(G)` | `leCloserFamily`, `IsLeHittingSet`, `isLeHittingSet_iff_isHittingSet`, `sUnion_leCloserFamily_of_exists_adj`, `mhsLe` |
| Def. 6 & remarks | Extremal differences & `n = 2` | `extDiff`, `isLeast_sub_neg_extDiff`, `sInf_sub_eq_neg_extDiff`, `extDiff_two_eq` |
| Thm. 2, Cor. 3 | `W̄_{uv} ∩ S ≠ ∅` & `ψ(G) ≥ mhs_≤(G)` | `Connected.complCloserSet_inter_nonempty_of_isDoublyResolvingSet`, `Connected.isLeHittingSet_of_isDoublyResolvingSet`, `Connected.mhsLe_le_doublyMetricDim` |
| Prop. 10 (i)–(iv) | `mhs_≤` & `mhs_<` on `P_n`, `S_n`, `K_n`, `K_{2,m}` | `mhsLe_pathGraph`, `mhsLt_pathGraph`, `mhsLe_starGraph`, `mhsLt_starGraph`, `mhsLe_top`, `mhsLt_top`, `mhsLe_completeBipartiteGraph`, `mhsLt_completeBipartiteGraph` |
| Lemma 1 (i)–(iii) | Tight general bounds (`n ≥ 3`) | `mhsLe_le_mhsLt`, `two_le_mhsLe_of_connected`, `Connected.mhsLe_le_card_sub_one`, `mhsLt_le_card`, `Connected.mhsLe_le_mhsLt_and_bounds`, `mhs_bounds_tightness` |
| Thm. 3 | `(mhs_≤ - ψ)(n) = 0`, `(ψ - mhs_≤)(n) = n - 3` | `extDiff_mhsLe_doublyMetricDim`, `extDiff_doublyMetricDim_mhsLe` |
| Thm. 4 | `(mhs_≤ - mhs_<)(n) = 0`, `(mhs_< - mhs_≤)(n) = n - 2` | `extDiff_mhsLe_mhsLt`, `extDiff_mhsLt_mhsLe` |
| Thm. 5, Cor. 4 | `mhs_<(G) = n ↔` maximal neighbor `↔ β_M(G) = n` | `Connected.mhsLt_eq_card_iff`, `Connected.mhsLt_eq_card_iff_mixedMetricDim_eq_card` |
| Thm. 6 | `(mhs_< - β_M)(n) = 0`, `(β_M - mhs_<)(n) = n - 3` | `extDiff_mhsLt_mixedMetricDim`, `extDiff_mixedMetricDim_mhsLt` |
| Property 2 | `(ψ - β_E)(3) = 1`, `(β_E - ψ)(3) = 0` | `extDiff_doublyMetricDim_edgeMetricDim_three`, `extDiff_edgeMetricDim_doublyMetricDim_three` |
| Thm. 7 & Fig. 1 | `T'_n`, `β_E(T'_n) = 2`, bounds for `n ≥ 4` | `primeTree`, `doublyMetricDim_primeTree`, `isEdgeMetricGenerator_primeTree_endpoints`, `edgeMetricDim_primeTree`, `extDiff_doublyMetricDim_edgeMetricDim_bounds` |
