# Optimizing Substructure Search (`arXiv:2310.02022`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the binary BallTree fingerprint indexing and substructure
search algorithms from Vsevolod Vaskin, Dmitri Jakovlev, and Fedor Bakharev, *Optimizing
substructure search: a novel approach for efficient querying in large chemical databases*
(`arXiv:2310.02022`).

All mathematical specifications, invariants, correctness proofs, balance bounds, pruning
guarantees, and graph-theoretic instantiations from Section 2 (`main.tex:131-275`, Algorithms 1–4)
are formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)
with zero `sorry`s. Section 3 (`main.tex:276-325`, empirical runtime benchmarks against Bingo
NoSQL), Section 4 (`main.tex:327-350`, qualitative discussion of future enhancements), and
Section 5 (`main.tex:351-357`, conclusion) contain empirical timing measurements and prose
discussion rather than formal mathematical claims.

## Source & Attribution

- **Title**: *Optimizing substructure search: a novel approach for efficient querying in large chemical databases*
- **Author(s)**: Vsevolod Vaskin, Dmitri Jakovlev, Fedor Bakharev
- **Copyright**: Copyright © 2023 Vsevolod Vaskin, Dmitri Jakovlev, Fedor Bakharev (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.02022 (`arXiv:2310.02022v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

- `Papers/arxiv_2310_02022/` — Root re-export umbrella (`Papers.arxiv_2310_02022`).
- `Papers/arxiv_2310_02022/Defs.lean` — Fixed-length binary fingerprints (`Fingerprint fl := Cslib.BitString fl`), pointwise submask order `F₁ ≤ F₂`, bitwise join centroids `listCentroid`, `BallTree`, `BallTree.CentroidInvariant`, and `BallTree.IsCompleteOfDepth`.
- `Papers/arxiv_2310_02022/Split.lean` — Algorithm 4 (`SplitFingerprints`), imbalance objective `| |ℱ| - 2k |`, optimal coordinate selection `bestSplitBit` via `List.argmin`, `takeLastElements` / `dropLastElements`, exact partition conservation, `⌊n/2⌋` / `⌈n/2⌉` balance, and left-subtree pruning lemmas.
- `Papers/arxiv_2310_02022/Tree.lean` — Algorithm 3 (`BuildTree`) and Algorithm 1 (`FindInSubtree`), complete-tree depth/leaf/node counts (`2^(d-1)` leaves, `2^d - 1` nodes), pairwise-disjoint leaf partitions, balanced leaf cardinality bounds `[⌊n / 2^(d-1)⌋, ⌈n / 2^(d-1)⌉]`, exact subtree search correctness, and quantitative pruning bounds.
- `Papers/arxiv_2310_02022/Search.lean` — Algorithm 2 (`FindMetaStructures`), filter-stage equivalence with exhaustive fingerprint scanning, canonical computable `buildDatabaseTree`, `Mathlib.Combinatorics.SimpleGraph.Copy` motif-fingerprint instantiation (`SimpleGraph.IsContained`), unconditional 6-graph joint non-vacuity witness, and concrete witness to the prose argument-order discrepancy in `main.tex:162-163`.

## Source-to-Lean Correspondence

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2310_02022.*`) | Summary |
| :--- | :--- | :--- |
| Fingerprints & submask order (`main.tex:142, 157`) | `Fingerprint`, `fingerprint_le_iff`, `fingerprint_le_iff_true` | `Cslib.BitString fl` (`Fin fl → Bool`) with pointwise `≤` |
| Centroid formula (`main.tex:151-154`) | `listCentroid`, `BallTree.subtreeCentroid`, `BallTree.CentroidInvariant.centroid_eq_subtreeCentroid`, `BallTree.CentroidInvariant.centroid_apply_eq_true_iff` | `v.centroid = ⋁_{ℓ ∈ v.leaves} ⋁_{F ∈ ℓ.set} F` and bitwise characterization |
| Complete binary tree of depth `d` (`main.tex:146-151, 233`) | `BallTree`, `BallTree.IsCompleteOfDepth`, `buildTree_isCompleteOfDepth`, `buildTree_leafCount`, `buildTree_nodeCount` | Complete binary tree with `2^(d-1)` leaves and `2^d - 1` nodes |
| Algorithm 1 `FindInSubtree` (`alg:FindInSubtree`, `main.tex:170-187`) | `findInSubtree`, `findInSubtree_of_not_le`, `findInSubtree_eq_filter`, `findInSubtree_toFinset`, `findInSubtree_buildTree_toFinset` | Exact list- and set-level `\Ensure` `{F' ∈ ⋃_{ℓ} ℓ.set \| F ≤ F'}` with centroid cutoff |
| Algorithm 2 `FindMetaStructures` (`alg:FindMetaStructures`, `main.tex:189-200`) | `findMetaStructures`, `candidateSuperstructures_eq_exhaustive_filter`, `findMetaStructures_eq_superstructures`, `findMetaStructures_buildDatabaseTree_eq_superstructures` | Exact `\Ensure` `{M' ∈ ℳ \| SubStructure(M, M')}` and equivalence with exhaustive fingerprint filtering (`main.tex:69, 126`) |
| Algorithm 3 `BuildTree` (`alg:BuildTree`, `main.tex:204-224`) | `buildTree`, `buildTree_centroidInvariant`, `buildTree_allFingerprints_perm`, `buildTree_leaves_pairwise_disjoint`, `buildTree_leaf_length_bounds`, `buildTree_leaf_length_diff_le_one` | Centroid invariant, disjoint partition conservation, and balanced leaf sizes differing by at most `1` |
| Algorithm 4 `SplitFingerprints` (`alg:SplitFingerprints`, `main.tex:237-256`) | `splitImbalance`, `bestSplitBit`, `bestSplitBit_le`, `takeLastElements`, `dropLastElements`, `rebalanceSplit`, `splitFingerprints`, `splitFingerprints_perm`, `splitFingerprints_disjoint_of_nodup`, `splitFingerprints_left_length`, `splitFingerprints_right_length` | Optimal coordinate `argmin_i \| \|ℱ\| - 2k \|`, disjoint split conservation, and exact sizes `⌊n/2⌋` / `⌈n/2⌉` |
| Splitting & pruning analysis (`main.tex:258-274`) | `naiveSplitByBit_prunes_of_bit_true`, `splitFingerprints_left_bit_false_of_ge`, `splitFingerprints_right_bit_true_of_le`, `splitFingerprints_prunes_left_of_ge`, `findInSubtreeVisitedLeaves_buildTree_le_half_of_ge` | Left-subtree pruning when `q[j] = 1` and `n₀ ≥ ⌊n/2⌋` (scanning at most `2^(d-2)` leaves) |
| Subgraph-isomorphism instantiation (`main.tex:95, 107-109`) | `hasSubgraphCopy_eq_true_iff`, `motifFingerprint_mono`, `generalMotifFingerprint_isMonotone`, `joint_nonvacuity_graph_substructure_search` | Monotone motif fingerprints under `SimpleGraph.IsContained` (`⊑`) with 6-graph non-degenerate witness |

## Upstream Declarations Reused

- `Cslib.BitString` (`Cslib.Foundations.Data.BitString`) — fixed-length bit strings `Fin n → Bool`.
- `Cslib.BitString.equivFin` (`CslibFrontier.Foundations.Data.BitString.Basic`) — canonical equivalence `BitString fl ≃ Fin (2 ^ fl)` inducing a computable total order for `Finset.sort`.
- `List.getD_argmin_le` (`CslibFrontier.Foundations.Data.List.ArgMin`) — optimality of the first list minimizer for `bestSplitBit`.
- `SimpleGraph.Copy`, `SimpleGraph.IsContained` (`Mathlib.Combinatorics.SimpleGraph.Copy`) — subgraph isomorphism relation (`⊑`).
- `Finset.sup`, `List.foldr_sup_eq_sup_toFinset`, `Finset.sort` (`Mathlib.Data.Finset.Lattice.Fold`, `Mathlib.Data.Finset.Sort`) — join centroids and deterministic finite-set sorting.

## Formalization Notes

- **Argument order in prose (`main.tex:162-163`) vs. Algorithm 2 (`main.tex:193-197`)**: In Section 2.1 (`main.tex:162-163` of `arXiv:2310.02022`), the prose states that the verification stage tests whether each candidate `M'` is a substructure of the query `M` via `SubStructure(M', M)`. This reverses the argument order used in the Introduction (`main.tex:84`) and in Algorithm 2 (`alg:FindMetaStructures`, `main.tex:190, 193, 197`), which searches for all superstructures `M'` of `M` via `SubStructure(M, M')` in agreement with the fingerprint filter `fp(M) ≤ fp(M')`. The formalization follows Algorithm 2 (`findMetaStructures`). Theorem `Papers.arxiv_2310_02022.prose_reversed_substructure_misses_strict_substructure` verifies on the 6-graph database over `SimpleGraph (Fin 4)` that a strict substructure (`P_3 + K_1 ⊑ K_4`) fails `fp(K_4) ≤ fp(P_3 + K_1)` and is therefore absent from `candidateSuperstructures`, showing why `SubStructure(M, M')` is the sound verification direction.
- **Explicit screening soundness and domain hypotheses**: Algorithm 2's `\Ensure` (`main.tex:193`) holds under the standard cheminformatics monotonicity condition `SubStructure(M, M') → fp(M) ≤ fp(M')` (described in `main.tex:107-109` and formalized as `IsMonotoneFingerprint`) together with tree coverage `db.image fp ⊆ t.allFingerprintSet` (established automatically by `buildDatabaseTree`). Likewise, Algorithm 3 (`main.tex:211`) uses positive tree depth `1 ≤ d` (with `d = 1` producing a single leaf), and Algorithm 4's bit-index minimization (`main.tex:157, 243`) uses positive fingerprint length `0 < fl` (when `fl = 0`, `splitFingerprints` falls back to halving the list into lengths `⌊n/2⌋` and `⌈n/2⌉`).
