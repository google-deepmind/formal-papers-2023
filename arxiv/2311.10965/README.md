# Formally Verified k-d Tree Construction and Search (`arXiv:2311.10965`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Nadeem Abdul Hamid, *(Nearest) Neighbors You Can Rely On:
Formally Verified k-d Tree Construction and Search in Coq* (`arXiv:2311.10965`). All definitions,
algorithms, lemmas, and theorems in the compiled source (`main.tex`,
Sections 3–4 and Appendix A) are formalized and proved unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *(Nearest) Neighbors You Can Rely On: Formally Verified k-d Tree Construction and Search in Coq*
- **Author(s)**: Nadeem Abdul Hamid
- **Copyright**: Copyright © 2024 Nadeem Abdul Hamid (`\copyrightyear{2024}` in source; arXiv preprint 2023)
- **Source**: https://arxiv.org/abs/2311.10965 (`arXiv:2311.10965v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live inside `namespace Papers.arxiv_2311_10965` and are re-exported by
[`Papers/arxiv_2311_10965/`](Papers/arxiv_2311_10965/):

- [`Quickselect.lean`](Papers/arxiv_2311_10965/Quickselect.lean) — Three-way partitioning quickselect (`leProps`,
  `partitionSmEqLg`, `qsp`, `quickSelect`, `medianPartition`), full correctness
  (`qsp_works`, `quick_select_always_some`, `quick_select_permutation`, `qsp_position`,
  `qsp_all_smaller`, `qsp_all_larger`, `quick_select_exists_correct`), the alternative
  filter-count characterization (`quick_select_filter_counts`), and the Section 3.1 numerical
  benchmark (`quick_select_example`).
- [`KdTree.lean`](Papers/arxiv_2311_10965/KdTree.lean) — Data points (`Datapt`), $k$-d trees (`KdTree`, `InKdTree`,
  `ContentsKdTree`, `buildKdTreeAux`, `buildKdTree`), axis-aligned bounding boxes (`BBox`,
  `bbSplit`, `bbContains`, `kdtreeBounded`), closest enclosed point (`clampOpt`, `cep`,
  `closestEdgePoint`), Manhattan distance (`sumDist` built on Mathlib's `Nat.dist`), and all
  bounding-box and tree-contents theorems (`in_kdtree_bounded_bb_contains`, `build_kdtree_bounded`,
  `cep_min_dist`, `build_kdtree_contents_perm_gen`, `build_kdtree_contents_perm`,
  `bb_split_example`).
- [`MaxPQ.lean`](Papers/arxiv_2311_10965/MaxPQ.lean) — Abstract VFA-style max-priority queue interface (`MaxPQ`),
  $K$-bounded insertion (`insertBounded`) with invariant/size/ordering theorems, and a concrete,
  computable, verified unsorted-list implementation (`listMaxPQ`).
- [`KnnSearch.lean`](Papers/arxiv_2311_10965/KnnSearch.lean) — List ordering (`allInLeb`), Riesz permutation refinement
  (`perm_split_rearrange_all_in_leb`), branch-and-bound $K$-nearest neighbors search (`knn`,
  `knnSearch`), size and partitioning theorems (`knn_search_build_size_gen`,
  `knn_search_build_size`, `knn_full_relate_gen`, `knn_full_relate`), end-to-end correctness
  (`knn_search_build_kdtree_correct`), and concrete 2D/3D intended-domain witnesses
  (`knn_search_fig1_witness`, `knn_search_3d_witness`).

## Paper-to-Lean Correspondence

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2311_10965.*`) | Scope / notes |
| :--- | :--- | :--- |
| Lemma `qsp_works` (`prop:qsp_works`, L529, L626) | `qsp_works` | Exact 1:1 (universe-polymorphic `X : Type u`) |
| Theorem `quick_select_always_some` (L540, L632) | `quick_select_always_some` | Exact 1:1 |
| Theorem `quick_select_permutation` (L541, L637) | `quick_select_permutation` | Exact 1:1 (via `qsp_permutation`) |
| Theorem `qsp_position` (L542, L642) | `qsp_position` | Exact 1:1 |
| Theorem `qsp_all_smaller` (L543, L647) | `qsp_all_smaller` | Exact 1:1 |
| Theorem `qsp_all_larger` (L544, L652) | `qsp_all_larger` | Exact 1:1 |
| Theorem `quick_select_exists_correct` (`prop:quick_select_exists_correct`, L536, L657) | `quick_select_exists_correct` | Exact 1:1 |
| Filter-count specification (Section 4.3, L560) | `quick_select_filter_counts` | Proved as a corollary of `quick_select_exists_correct` |
| Lemma `In_kdtree_bounded_bb_contains` (L684) | `in_kdtree_bounded_bb_contains` | Exact 1:1 |
| Lemma `build_kdtree_bounded` (`prop:build_kdtree_bounded`, L504, L688) | `build_kdtree_bounded` | Strictly generalizes source (omits unneeded `0 < k`) |
| Lemma `cep_min_dist` (`prop:cep_min_dist`, L511, L694) | `cep_min_dist` | Exact 1:1 |
| Lemma `build_kdtree_contents_perm_gen` (`prop:build_kdtree_contents_perm_gen`, L518, L700) | `build_kdtree_contents_perm_gen` | Strictly generalizes source (omits unneeded `0 < k`, `depthMod < k`) |
| Lemma `build_kdtree_contents_perm` (L710) | `build_kdtree_contents_perm` | Strictly generalizes source (omits unneeded `0 < k`) |
| Lemma `knn_search_build_size_gen` (`prop:knn_search_build_size_gen`, L456, L717) | `knn_search_build_size_gen` | Strictly generalizes source (omits unneeded `lst`, `Abs pq lst`) |
| Lemma `knn_search_build_size` (L461, L726) | `knn_search_build_size` | Strictly generalizes source (omits unneeded `0 < k`) |
| Lemma `perm_split_rearrange_all_in_leb` (L735) | `perm_split_rearrange_all_in_leb` | Exact 1:1 (universe-polymorphic `A : Type u`) |
| Lemma `knn_full_relate_gen` (`prop:knn_full_relate_gen`, L472, L747) | `knn_full_relate_gen` | Strictly generalizes source (omits unneeded `0 < K`, derives `priq (knn ...)` via `knn_priq`) |
| Lemma `knn_full_relate` (`prop:knn_full_relate`, L465, L770) | `knn_full_relate` | Strictly generalizes source (omits unneeded `0 < K`, `0 < data.length`, `0 < k`) |
| Theorem `knn_search_build_kdtree_correct` (`prop:knn_search_build_kdtree_correct`, L432, L785) | `knn_search_build_kdtree_correct` | Strictly generalizes source (omits unneeded `0 < K`, `0 < data.length`, `0 < k`) |

## Formalization Notes

- **Generalized preconditions**: Several Coq statements in Appendix A include domain preconditions
  (`0 < K`, `0 < data.length`, `0 < k`, `depth_mod < k`, or an explicit `priq (knn ...)` /
  `Abs pq lst` witness) that are not mathematically required for the proofs. In Lean, the
  corresponding theorems omit these redundant hypotheses and are therefore strictly stronger; all
  original source statements follow directly by specialization (as illustrated on non-degenerate
  positive-dimension inputs in `knn_search_fig1_witness` and `knn_search_3d_witness`).
- **Priority queue interface & witness**: The Coq `MaxPQ` module type is modeled as the structure
  `MaxPQ`, parameterized over arbitrary element types `A : Type u` and priority keys `A → ℕ`. All
  KNN search theorems hold for every lawful `MaxPQ`, and `listMaxPQ` provides a concrete,
  computable, verified unsorted-list implementation inhabiting `MaxPQ`.
- **Compositional proof of `knn_full_relate_gen`**: Rather than duplicating tactic proofs across
  the symmetric left-then-right and right-then-left recursive branches of `knn`, the proof factors
  the core partition invariant into a composable relation (`KnnRelate`) closed under sequential
  `knn` calls via `perm_split_rearrange_all_in_leb`.

## Related formalizations

- **Original Rocq/Coq formalization (Nadeem Abdul Hamid)** — Original Rocq/Coq formalization described in arXiv:2311.10965; this Lean 4 package is an independent AI-generated formalization from the paper.
