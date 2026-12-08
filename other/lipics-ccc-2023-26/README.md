# New Sampling Lower Bounds via the Separator

> This formalization is of the published version of the paper (DOI `10.4230/LIPIcs.CCC.2023.26`) — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then, e.g. in a subsequent revision or extended publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Emanuele Viola's CCC 2023 paper *New Sampling Lower Bounds via the Separator* (`doi:10.4230/LIPIcs.CCC.2023.26`).

## Source & Attribution

- **Title**: *New Sampling Lower Bounds via the Separator*
- **Author(s)**: Emanuele Viola
- **Copyright**: Copyright © Emanuele Viola (retained under CC BY 4.0).
- **Source**: `lipics-ccc-2023-26`; DOI: https://doi.org/10.4230/LIPIcs.CCC.2023.26; LIPIcs CCC 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source article. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Modules

All declarations live in `namespace Papers.lipics_ccc_2023_26` across the following modules (re-exported by [Papers/lipics_ccc_2023_26/](Papers/lipics_ccc_2023_26/)):

- [Defs.lean](Papers/lipics_ccc_2023_26/Defs.lean) — Depth-`q` decision-tree forests, `Rank`, `Pred`, `CMPred` (`CMIn`, `CMOut`, `PiBlockChoice`, `piMatrixOfChoice`, `cmPredPMF`), `IsEpsIndep`, `IsComet`, `DataStructure`, and `SamplerProtocol` (Definitions 1, 2, 5, 6, 11, 13, 20; Examples 3, 7).
- [EntropyAndComets.lean](Papers/lipics_ccc_2023_26/EntropyAndComets.lean) — Sub-distribution conditioning, comet-finding, entropy chain-rule extraction, and sub-distribution splitting (Lemmas 15, 21, 22, 24).
- [FixedSet.lean](Papers/lipics_ccc_2023_26/FixedSet.lean) — Depth-`d` decision-tree indistinguishability and fixed-set conditioning (Lemma 19).
- [RankComet.lean](Papers/lipics_ccc_2023_26/RankComet.lean) — Block conditional entropy along a comet in uniform bitstrings (Lemma 23).
- [SeparatorTrees.lean](Papers/lipics_ccc_2023_26/SeparatorTrees.lean) — Probed coordinates, tree simplification, intersection tests, and conversion from `2q`-tree/product indistinguishability to almost pairwise independence (Lemma 18).
- [Separator.lean](Papers/lipics_ccc_2023_26/Separator.lean) — Iterative tree-collection separator lemmas and theorems (Lemma 17, Theorem 16, Theorem 14).
- [RankAndProtocols.lean](Papers/lipics_ccc_2023_26/RankAndProtocols.lean) — Sampling lower bound for `Rank` and communication lower bound for sampler protocols (Theorem 4, Corollary 12).
- [CMPredCore.lean](Papers/lipics_ccc_2023_26/CMPredCore.lean) — Block-local color characterization, injectivity, and uniform-block probability estimates for `CMPred(Π)`.
- [CMPredToPred.lean](Papers/lipics_ccc_2023_26/CMPredToPred.lean) — Reduction from iterated `CMPred` queries to `Pred` (Section 6).
- [CMPredAndHierarchies.lean](Papers/lipics_ccc_2023_26/CMPredAndHierarchies.lean) — Sampling lower bound for `CMPred(Π)` (Theorem 8).
- [HierarchyCore.lean](Papers/lipics_ccc_2023_26/HierarchyCore.lean) — Bit-level data-structure reduction to sampler forests, `dtreeToDNF`, and explicit bit-packing bijection for `PiBlockChoice`.
- [Hierarchies.lean](Papers/lipics_ccc_2023_26/Hierarchies.lean) — Data-structure lower bounds for `Rank` and `CMPred` (Section 1.1) and the sampling hierarchy / DNF separation (Corollary 9).
- [HierarchyDataStructures.lean](Papers/lipics_ccc_2023_26/HierarchyDataStructures.lean) — Explicit data-structure hierarchy separating zero-redundancy `O(q)`-probe structures from `r ≥ m / w^{O(q)}` redundancy at `q` probes (Corollary 10).

## Results

| Paper Reference | Formalized Declaration(s) | Module |
|---|---|---|
| Definition 1 | `Papers.lipics_ccc_2023_26.DepthQForest` | [Defs.lean](Papers/lipics_ccc_2023_26/Defs.lean) |
| Definition 2 | `Papers.lipics_ccc_2023_26.rankMap`, `rankUniformPMF` | [Defs.lean](Papers/lipics_ccc_2023_26/Defs.lean) |
| Example 3 | `Papers.lipics_ccc_2023_26.example_3` | [Defs.lean](Papers/lipics_ccc_2023_26/Defs.lean) |
| Theorem 4 | `Papers.lipics_ccc_2023_26.theorem_4` | [RankAndProtocols.lean](Papers/lipics_ccc_2023_26/RankAndProtocols.lean) |
| Definition 5 | `Papers.lipics_ccc_2023_26.predMap` | [Defs.lean](Papers/lipics_ccc_2023_26/Defs.lean) |
| Definition 6 | `Papers.lipics_ccc_2023_26.CMIn`, `CMOut`, `cmPred`, `PiBlockChoice`, `piMatrixOfChoice`, `cmPredPMF` | [Defs.lean](Papers/lipics_ccc_2023_26/Defs.lean) |
| Example 7 | `Papers.lipics_ccc_2023_26.example_7` | [Defs.lean](Papers/lipics_ccc_2023_26/Defs.lean) |
| Theorem 8 | `Papers.lipics_ccc_2023_26.theorem_8` | [CMPredAndHierarchies.lean](Papers/lipics_ccc_2023_26/CMPredAndHierarchies.lean) |
| Corollary 9 | `Papers.lipics_ccc_2023_26.corollary_9` | [Hierarchies.lean](Papers/lipics_ccc_2023_26/Hierarchies.lean) |
| Section 1.1 (Rank DS) | `Papers.lipics_ccc_2023_26.rank_dataStructure_lower_bound` | [Hierarchies.lean](Papers/lipics_ccc_2023_26/Hierarchies.lean) |
| Section 1.1 (CMPred DS) | `Papers.lipics_ccc_2023_26.cmPred_dataStructure_lower_bound` | [Hierarchies.lean](Papers/lipics_ccc_2023_26/Hierarchies.lean) |
| Corollary 10 | `Papers.lipics_ccc_2023_26.corollary_10`, `corollary_10_large_m` | [HierarchyDataStructures.lean](Papers/lipics_ccc_2023_26/HierarchyDataStructures.lean) |
| Definition 11 | `Papers.lipics_ccc_2023_26.SamplerProtocol` | [Defs.lean](Papers/lipics_ccc_2023_26/Defs.lean) |
| Corollary 12 | `Papers.lipics_ccc_2023_26.corollary_12` | [RankAndProtocols.lean](Papers/lipics_ccc_2023_26/RankAndProtocols.lean) |
| Definition 13 | `Papers.lipics_ccc_2023_26.IsEpsIndep` | [Defs.lean](Papers/lipics_ccc_2023_26/Defs.lean) |
| Theorem 14 | `Papers.lipics_ccc_2023_26.theorem_14`, `theorem_14_counterexample_unbounded_t` | [Separator.lean](Papers/lipics_ccc_2023_26/Separator.lean) |
| Lemma 15 | `Papers.lipics_ccc_2023_26.lemma_15` | [EntropyAndComets.lean](Papers/lipics_ccc_2023_26/EntropyAndComets.lean) |
| Theorem 16 | `Papers.lipics_ccc_2023_26.theorem_16`, `theorem_16_counterexample_unbounded_t` | [Separator.lean](Papers/lipics_ccc_2023_26/Separator.lean) |
| Lemma 17 | `Papers.lipics_ccc_2023_26.lemma_17` | [Separator.lean](Papers/lipics_ccc_2023_26/Separator.lean) |
| Lemma 18 | `Papers.lipics_ccc_2023_26.lemma_18` | [SeparatorTrees.lean](Papers/lipics_ccc_2023_26/SeparatorTrees.lean) |
| Lemma 19 | `Papers.lipics_ccc_2023_26.lemma_19` | [FixedSet.lean](Papers/lipics_ccc_2023_26/FixedSet.lean) |
| Definition 20 | `Papers.lipics_ccc_2023_26.IsComet`, `CometsDisjoint` | [Defs.lean](Papers/lipics_ccc_2023_26/Defs.lean) |
| Lemma 21 | `Papers.lipics_ccc_2023_26.lemma_21`, `lemma_21_counterexample_small_m` | [EntropyAndComets.lean](Papers/lipics_ccc_2023_26/EntropyAndComets.lean) |
| Lemma 22 | `Papers.lipics_ccc_2023_26.lemma_22` | [EntropyAndComets.lean](Papers/lipics_ccc_2023_26/EntropyAndComets.lean) |
| Lemma 23 | `Papers.lipics_ccc_2023_26.lemma_23` | [RankComet.lean](Papers/lipics_ccc_2023_26/RankComet.lean) |
| Lemma 24 | `Papers.lipics_ccc_2023_26.lemma_24` | [EntropyAndComets.lean](Papers/lipics_ccc_2023_26/EntropyAndComets.lean) |
| Section 6 (`CMPred` → `Pred`) | `Papers.lipics_ccc_2023_26.concatTensorPrefix_predMap_eq`, `iterPredReduce_recovers`, `cmPred_to_predMap_reduces`, `cmPred_depthQForest_transfer` | [CMPredToPred.lean](Papers/lipics_ccc_2023_26/CMPredToPred.lean) |

## Formalization Notes

- **Comet-finding lower bound on `m` (Lemma 21, `paper.md:390`, `doi:10.4230/LIPIcs.CCC.2023.26`):** The literal statement of Lemma 21 omits an explicit lower bound on `m` relative to `ℓ^(b + c + O(1))`, whereas `m / ℓ^(b + c + C)` can be non-zero (in `(0, 1)`) even when `A` has fewer than 3 elements or contains no `ℓ^c`-comet (`lemma_21_counterexample_small_m` proves for every constant `C : ℕ` a counterexample at `m = 100, ℓ = 7, b = 2, c = 1, A = {0, 1, 99}`). Adding the regime condition `ℓ ^ (b + c + 8) ≤ m` repairs the statement while covering all asymptotic applications in the paper (`lemma_21` in `EntropyAndComets.lean` and `lemma_21_mem` in `CMPredCore.lean`).
- **Regime bound `t_i ≤ m / 2` in the Separator (Theorem 14, Theorem 16, Lemma 17, `paper.md:148-153,224-229,262-265,312`, `doi:10.4230/LIPIcs.CCC.2023.26`):** Without an upper bound keeping `t_k ≤ m` along the iteration (since the conclusion requires `t_k` distinct indices `T ⊆ [m]`, so `t_k ≤ m`), the literal growth hypotheses alone admit counterexamples where `t_1 > m` (`theorem_14_counterexample_unbounded_t` and `theorem_16_counterexample_unbounded_t`, both with `m = 10, w = 1, q = 1, t_i = (11 * c^2)^i`). Adding the natural regime hypothesis `∀ i, 1 ≤ i → i ≤ 8 * q / α + 1 → t i ≤ m / 2` (matching the intended parameter regime `t_i = m / w^{a(q/α) - b i}` in `paper.md:155` and the bound needed for the complement-of-`T` covering step at `paper.md:312`) restores all three claims (`lemma_17`, `theorem_16`, `theorem_14`) and all downstream lower bounds.

## Verification

All modules compile under Lean 4 (`v4.36.0`) with zero `sorry`s and standard Mathlib linters enabled, using only standard Lean axioms.
