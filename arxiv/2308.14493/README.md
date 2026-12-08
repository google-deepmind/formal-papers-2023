# Efficient Batch Dynamic Graphlet Counting (`arXiv:2308.14493`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, exact static and batch dynamic graphlet counting algorithms, and correctness proofs in *Efficient Batch Dynamic Graphlet Counting* by Hriday G, Pranav Saikiran Sista, and Apurba Das (`arXiv:2308.14493`), verified unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *Efficient Batch Dynamic Graphlet Counting*
- **Author(s)**: Hriday G, Pranav Saikiran Sista, Apurba Das
- **Copyright**: Copyright © 2023 Hriday G, Pranav Saikiran Sista, Apurba Das (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.14493 (`arXiv:2308.14493v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Conventions

- **Mathematical scope**: Every compiled mathematical definition, problem formulation, static/dynamic algorithm, and lemma in Sections 3 and 4 of `main.tex` (`arXiv:2308.14493`) is formalized and proved under standard Lean axioms: the six connected 4-node graphlets (Figure 1) and their uniqueness classification, the size-$k$ diameter bound $\le k - 1$ (attained at 3 by the 3-path), the static **PGD** counting algorithm and baseline **PGDN**, $r$-hop neighborhoods and local subgraphs, **Algorithm 1 (`IGC`)** and **Lemma 1**, **Algorithm 2 (`FDGC`)** and **Lemma 2**, generalized size-$k$ batch maintenance (**Problem 1**), and batch overlap-cancellation preprocessing (Section 5). The empirical C++ runtime benchmarks on SNAP datasets in Section 5 (`main.tex:354-457`) contain no mathematical theorems and are not formalized.
- **Standing batch assumptions**: Following Section 3 (`main.tex:126`, "adding a new edge or deleting an existing edge") and Lemma 1 (`main.tex:254`, "a batch of new edges $\mathcal{B}$"), valid incremental batches satisfy `Disjoint G.edgeSet B` and valid fully dynamic batches satisfy `DynamicBatch.ValidFor` (`Disjoint G.edgeSet A` and `D ⊆ G.edgeSet`, which automatically implies `Disjoint A D`). Sharpness witnesses in `Witnesses.lean` demonstrate that omitting either condition breaks the local-update identity.
- **Integer-valued signed deltas**: Because local count differences $\mathcal{C}' = \mathcal{C}_a - \mathcal{C}_b$ can be negative (for example when adding edges turns a 3-path into a diamond), signed frequency updates are stated in `ℤ` via `graphlet4FreqInt`, accompanied by equivalent natural-number identities `F_4 G' + C_b = F_4 G + C_a`.
- **Extended-distance $r$-hop neighborhoods**: Closed $r$-hop neighborhoods $N_r(u)$ are defined using `SimpleGraph.edist u v ≤ r` (and equivalently computable BFS `kHopFinset`), avoiding Mathlib's totalized `SimpleGraph.dist u v = 0` on unreachable vertex pairs.

## Module Architecture

- `Papers/arxiv_2308_14493/Graphlets.lean`: The six connected 4-node graphlets (`Graphlet4`), canonical realizations reusing Mathlib (`pathGraph 4`, `starGraph 0`, `cycleGraph 4`, `⊤`) and PaperLib (`diamondGraph`), pairwise non-isomorphism, complete uniqueness classification of connected 4-vertex simple graphs (`existsUnique_graphlet4_iso`), diameter bounds (`edist_le_card_sub_one`, `Graphlet4.dist_le_three`, `Graphlet4.path3_dist_zero_three`), induced copy counts (`inducedCopyCount`, `graphlet4Freq`), and subgraph transfer (`inducedCopyCount_subgraph_coe_eq_spanningCoe`).
- `Papers/arxiv_2308_14493/PGD.lean`: Computable static **PGD** algorithm (`pgd`) via per-edge neighborhood partitions, all six exact combinatorial identities (`pgdClique4Sum_eq` through `pgdPathSum_eq`), exactness theorem (`pgd_eq_graphlet4Freq`), and baseline `PGDN` (`pgdn`, `pgdn_correct`).
- `Papers/arxiv_2308_14493/Incremental.lean`: Closed $r$-hop neighborhoods (`kHopNeighborhood`, `edgeNeighborhood`), local union and induced-on-union subgraphs (`localSubgraph`, `localInducedSubgraph`), shared pointwise cancellation theorem (`inducedCopyCount_diff_eq_of_pointwise`), incremental update `applyAdd`, local subgraphs `incGraphA`/`incGraphB`, general size-$k$ sandwich theorem (`incremental_copyCount_update_of_between`, `incremental_copyCount_update_general`), **Lemma 1** (`lemma1_incremental_graphlet4_update`, `lemma1_incremental_graphlet4_update_nat`), computable BFS (`kHopFinset`), and **Algorithm 1 (`IGC`)** (`igcStep`, `igcStream`, `igcStream_correct`, `igcStream_from_empty_correct`).
- `Papers/arxiv_2308_14493/FullyDynamic.lean`: Dynamic batch structures (`DynamicBatch`, `DynamicBatch.ValidFor`, `DynamicBatchFin`), `applyBatch`, batch overlap cancellation and normalization (`normalizeBatch`, `normalizeBatch_validFor`, `applyBatch_normalizeBatch`), local subgraphs `fdLocalH`, `fdGraphA`, `fdGraphB`, general size-$k$ fully dynamic sandwich theorem (`fullyDynamic_copyCount_update_of_between`, `fullyDynamic_copyCount_update_general`), **Lemma 2** (`lemma2_fullyDynamic_graphlet4_update`, `lemma2_fullyDynamic_graphlet4_update_nat`), and computable **Algorithm 2 (`FDGC`)** (`fdgcStep`, `fdgcStream`, `fdgcStream_correct`, `fdgcStream_from_empty_correct`).
- `Papers/arxiv_2308_14493/Witnesses.lean`: Non-degenerate intended-domain joint-hypothesis and strict-locality witnesses on `Fin 8` (`igc_nonvacuity_witness`, `fdgc_nonvacuity_witness`) and hypothesis-sharpness counterexamples on `Fin 4` (`lemma1_sharpness_existing_edge`, `lemma2_sharpness_missing_deleted_edge`).
- `Papers/arxiv_2308_14493/`: Root export module re-exporting all five submodules.

## Source-to-Lean Correspondence

| Source item (`main.tex`) | Lean declaration(s) |
| :--- | :--- |
| $k$-hop neighborhood $N_k(u)$ (`main.tex:138`) | `kHopNeighborhood`, `edgeNeighborhood`, `kHopFinset` |
| Problem 1: size-$k$ dynamic graphlet maintenance (`main.tex:145-147`) | `DynamicBatch`, `applyBatch`, `fullyDynamic_copyCount_update_general` |
| Figure 1: six connected 4-node graphlets $g_1^4, \dots, g_6^4$ (`main.tex:156-161`) | `Graphlet4`, `Graphlet4.toSimpleGraph`, `existsUnique_graphlet4_iso` |
| Static PGD algorithm & Baseline `PGDN` (`main.tex:166-168, 183-185`) | `pgd`, `pgd_eq_graphlet4Freq`, `pgdn`, `pgdn_correct` |
| Diameter of size-4 graphlets is 3, attained by 3-path (`main.tex:217`) | `edist_le_card_sub_one`, `Graphlet4.dist_le_three`, `Graphlet4.path3_dist_zero_three` |
| Local subgraphs $\mathcal{G}_a, \mathcal{G}_b$ & Algorithm 1 `IGC` (`\label{algo-1}`, `main.tex:217-251`) | `incGraphA`, `incGraphB`, `igcStep`, `igcStream`, `igcStream_correct`, `igcStream_from_empty_correct` |
| Lemma 1 (`\label{lemma-1}`, `main.tex:253-265`) | `lemma1_incremental_graphlet4_update`, `lemma1_incremental_graphlet4_update_nat`, `incremental_copyCount_update_general` |
| Local subgraphs $H, \mathcal{G}_a, \mathcal{G}_b$ & Algorithm 2 `FDGC` (`\label{fully-dynamic}`, `main.tex:281-315`) | `fdLocalH`, `fdGraphA`, `fdGraphB`, `fdgcStep`, `fdgcStream`, `fdgcStream_correct`, `fdgcStream_from_empty_correct` |
| Lemma 2 (`main.tex:317-331`) | `lemma2_fullyDynamic_graphlet4_update`, `lemma2_fullyDynamic_graphlet4_update_nat`, `fullyDynamic_copyCount_update_general` |
| Overlap-cancellation batch preprocessing (`main.tex:386`) | `normalizeBatch`, `normalizeBatch_validFor`, `applyBatch_normalizeBatch` |
