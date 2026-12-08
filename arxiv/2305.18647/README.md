# Formalization of *An Alternate Proof of Near-Optimal Light Spanners* (`arXiv:2305.18647v6`)

> This formalization is of v6 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of Greg Bodwin's paper *An Alternate Proof of Near-Optimal Light Spanners* (`arXiv:2305.18647v6`, published in *TheoretiCS*, Vol. 2025, Art. 2, DOI [`10.46298/theoretics.25.2`](https://doi.org/10.46298/theoretics.25.2)).

All definitions, reductions, puzzles, intermediate lemmas, dispersion bounds, counting lemmas, end-to-end greedy spanner bounds, and non-vacuity/sharpness witnesses from `final-theoretics.tex` (`arXiv:2305.18647v6`) are formalized without `sorry` and proved entirely **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with two compiled statement discrepancies proved false via explicit counterexample theorems, sharply repaired, and documented under [`## Formalization Notes`](#formalization-notes).

## Source & Attribution

- **Title**: *An Alternate Proof of Near-Optimal Light Spanners*
- **Author(s)**: Greg Bodwin
- **Copyright**: Copyright © 2025 Greg Bodwin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.18647 (`arXiv:2305.18647v6`); DOI: https://doi.org/10.46298/theoretics.25.2; TheoretiCS (Rank #141)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and this `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

All definitions, reductions, puzzles, intermediate claims, dispersion bounds, counting lemmas, and end-to-end spanner theorems in `final-theoretics.tex` (`arXiv:2305.18647v6`) are formalized without `sorry` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Two compiled statements whose literal wording admits counterexamples under the standing hypotheses are accompanied by formal counterexample theorems and sharp repairs covering every downstream application:

1. **Maximum edge weight bound on spanning-cycle edges (`\label{lem:maxwt}`, `final-theoretics.tex:535-548`, `arXiv:2305.18647v6`)**:
   - *Compiled statement and counterexample*: Lemma `\label{lem:maxwt}` states that if `H` is an `n`-node graph with weighted girth `> t` and a unit-weight spanning cycle `C`, then *all* edges `(u, v)` of `H` have weight `w(u, v) < n / (2 * (t - 1))`. Because every spanning-cycle edge has unit weight `w(u, v) = 1`, this strict inequality does not hold on cycle edges whenever `2 * (t - 1) ≥ n` (where joining `(u, v) ∈ E(C)` to the shorter `u ⇝ v` path along `C` produces a backtracking 2-walk rather than a simple cycle). This is witnessed formally by `Papers.arxiv_2305_18647.not_forall_edge_weight_lt_div_of_unitWeightSpanningCycle` in [`MaxEdgeWeight.lean`](Papers/arxiv_2305_18647/MaxEdgeWeight.lean) on `V = Fin 6`, `H = cycleGraph 6`, unit weights `w _ _ = 1`, `c = cycleGraph.cycle 3`, and `t = 28 / 5` (`= (1 + 4 * (1 / 10)) * (2 * 2)`), where `H` has weighted girth `6 > 28 / 5` while `w 0 1 = 1 > 6 / (2 * (28 / 5 - 1)) = 15 / 23`.
   - *Sharp repairs and downstream completeness*: Every downstream appeal to `\label{lem:maxwt}` in Sections 4 and 5 is applied exclusively to non-spanning-cycle chords `s(u, v) ∉ c.edges`, where the strict bound holds unconditionally for all `1 < t` (`Papers.arxiv_2305_18647.IsUnitWeightSpanningCycle.two_mul_sub_one_mul_weight_lt_card`, `Papers.arxiv_2305_18647.IsUnitWeightSpanningCycle.weight_lt_div_of_notMem`, jointly witnessed on a heavy-chord graph in `Papers.arxiv_2305_18647.exists_chorded_unitWeightSpanningCycle_fin_six`). Across all edges of `H`, [`MaxEdgeWeight.lean`](Papers/arxiv_2305_18647/MaxEdgeWeight.lean) also proves `Papers.arxiv_2305_18647.IsUnitWeightSpanningCycle.weight_le_max_div` (`w u v ≤ max 1 (|V| / (2 * (t - 1)))` for `1 < t`) and `Papers.arxiv_2305_18647.IsUnitWeightSpanningCycle.weight_lt_div_of_two_mul_sub_one_lt_card` (strict bound for all edges when `1 < t` and `2 * (t - 1) < |V|`).

2. **Additive spanning-cycle baseline in the large-`ε` regime (`\label{thm:warmupmain}`, `final-theoretics.tex:614-618, 1056-1066`; `\label{thm:main}`, `final-theoretics.tex:1404-1408, 2005-2015`; Table 1, `final-theoretics.tex:246`, `arXiv:2305.18647v6`)**:
   - *Compiled statements and counterexample*: Theorem 4.1 and the Main Theorem are stated for all `ε > 0` with pure multiplicative bounds `w(H) = O(ε⁻¹ * k * n ^ (1 + 1 / k))` and `w(H) = O(ε⁻¹ * n ^ (1 + 1 / k))`, respectively (and Table 1 at line 246 summarizes lightness as `O(ε⁻¹ * n ^ (1 / k))`). In both proofs (`w(H) = w(H \ C) + w(C) = nd + n` at lines 1065 and 2014), the off-cycle weight `w(H \ C)` satisfies `O(ε⁻¹ * k * n ^ (1 + 1 / k))` (resp. `O(ε⁻¹ * n ^ (1 + 1 / k))`) for all `ε > 0`, while the unit-weight spanning cycle `C` contributes an irreducible `+ n` baseline. For every `k ≥ 2` and every constant `C > 0`, taking `ε` large and `N = 20 * k * ε > (1 + 4 * ε) * (2 * k)` yields `C * ε⁻¹ * N ^ (1 + 1 / k) < N = w(C_N)`, proved formally in `Papers.arxiv_2305_18647.not_totalEdgeWeight_le_const_div_eps_of_large_eps` in [`MainTheorem.lean`](Papers/arxiv_2305_18647/MainTheorem.lean) (which refutes the pure multiplicative bound of `\label{thm:main}`, and via `C * k` also `\label{thm:warmupmain}`, for `k ≥ 2` and unbounded `ε`).
   - *Sharp repairs and end-to-end spanner theorems*: Both [`WarmupCounting.lean`](Papers/arxiv_2305_18647/WarmupCounting.lean) and [`MainTheorem.lean`](Papers/arxiv_2305_18647/MainTheorem.lean) establish the exact unconditional off-cycle bounds for all `ε > 0` (`Papers.arxiv_2305_18647.warmup_offCycle_totalEdgeWeight_le`, `Papers.arxiv_2305_18647.main_offCycle_totalEdgeWeight_le`), the unconditional `+ |V|` total-weight bounds for all `ε > 0` (`Papers.arxiv_2305_18647.warmup_totalEdgeWeight_le_add_card`, `Papers.arxiv_2305_18647.main_totalEdgeWeight_le_add_card`), and the pure multiplicative `O(ε⁻¹ ...)` bounds under the standard regime `0 < ε ≤ 1` (`Papers.arxiv_2305_18647.warmup_totalEdgeWeight_le`, `Papers.arxiv_2305_18647.main_totalEdgeWeight_le`). Furthermore, Theorem 1.4 (`\label{thm:sotalight}`, `final-theoretics.tex:228-231`), which states `ℓ(H | G) = O_ε(n ^ (1 / k))` with an `ε`-dependent constant, holds unconditionally for **all** `ε > 0` (`Papers.arxiv_2305_18647.greedySpanner_lightness_le`, `Papers.arxiv_2305_18647.exists_isWeightedSpanner_lightness_le`, and `Papers.arxiv_2305_18647.exists_isWeightedSpanner_lightness_le_const_mul_rpow` with bound `(6 + 3840 * ε⁻¹) * |V| ^ (1 / k)`), as well as in the `O(ε⁻¹ * n ^ (1 / k))` form `3846 * ε⁻¹ * |V| ^ (1 / k)` for `0 < ε ≤ 1` (`Papers.arxiv_2305_18647.exists_isWeightedSpanner_lightness_le_of_le_one`).

## Reusable Library Support (`PaperLib`)

Paper-independent weighted graph spanner definitions, lightness, weighted girth, and the greedy weighted spanner algorithm live in:

- [`PaperLib/Combinatorics/SimpleGraph/Spanner/WeightedExt.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SimpleGraph/Spanner/WeightedExt.lean):
  - `SimpleGraph.sym2EdgeWeight`, `SimpleGraph.sumEdgeWeights`, `SimpleGraph.mstWeight`, `SimpleGraph.spannerLightness`, `SimpleGraph.selfLightness`, and Kruskal bridge `SimpleGraph.mstWeight_eq_sum_kruskalFinset`.
  - `SimpleGraph.IsWeightedSpanner` and `SimpleGraph.isWeightedSpanner_iff_forall_adj`.
  - `SimpleGraph.Walk.maxEdgeWeight`, `SimpleGraph.Walk.normalizedWeight`, `SimpleGraph.weightedGirth`, `SimpleGraph.coe_lt_weightedGirth_iff`, and `SimpleGraph.le_egirth_of_lt_weightedGirth`.
  - `SimpleGraph.greedySpanner`, `SimpleGraph.isWeightedSpanner_greedySpanner`, `SimpleGraph.lt_weightedGirth_greedySpanner`, `SimpleGraph.mstWeight_greedySpanner_eq`, and weighted Althöfer bound `SimpleGraph.exists_isWeightedSpanner_card_le`.

## Module Map (`Papers.arxiv_2305_18647`)

All paper-specific declarations are scoped inside `namespace Papers.arxiv_2305_18647` and exported by [`Papers/arxiv_2305_18647/`](Papers/arxiv_2305_18647/):

- [`BernoulliPowerset.lean`](Papers/arxiv_2305_18647/BernoulliPowerset.lean): Finite independent Bernoulli powerset expectation identities (`bernoulliProb`, `sum_bernoulliProb_powerset_filter_subset`, `sum_bernoulliProb_mul_sum_filter_subset`, `sum_bernoulliProb_mul_sum_mem`) for the random edge-sampling proofs.
- [`MooreBounds.lean`](Papers/arxiv_2305_18647/MooreBounds.lean): Section 2 Moore bounds via edge-simple `k`-paths (`IsEdgeSimpleKPath`, Unweighted Dispersion `eq_of_isEdgeSimpleKPath_of_egirth_ge`, Weak, Medium, and Full Counting Lemmas including `\label{lem:moorefc}`, `card_edgeFinset_le_two_mul_rpow_of_egirth_ge`, and greedy `(2k - 1)`-spanner sparsity `\label{thm:sotasparse}` in `exists_isWeightedSpanner_card_le_two_mul_rpow`).
- [`HikerPuzzle.lean`](Papers/arxiv_2305_18647/HikerPuzzle.lean): Section 4.3 Hiker Puzzle: `IsHikerTrail` and the `2m / n` trail-length bound (`exists_isHikerTrail_length_ge`, `exists_isHikerTrail_length_ge_div`).
- [`ShuttlePuzzle.lean`](Papers/arxiv_2305_18647/ShuttlePuzzle.lean): Section 5.3 Shuttle-Bus Hiker Puzzle: `ShuttleItinerary`, `ShuttleItinerary.IsValid`, and multi-day `2mt / n` itinerary existence (`exists_valid_shuttleItinerary_trails_ge`, `exists_valid_shuttleItinerary_trails_ge_div`).
- [`SpanningCycleDefs.lean`](Papers/arxiv_2305_18647/SpanningCycleDefs.lean): Unit-weight spanning cycles (`cycleSubgraph`, `IsUnitWeightSpanningCycle`, `mstWeight_eq`, `selfLightness_eq`) and the forward/backward Hamiltonian orientation toolkit (`IsForwardDart`, `IsBackwardDart`, `cycEquiv`, `cycFwdEquiv`, `cycFwdWalk`, `cycBwdWalk`, `shortCycPath`).
- [`MaxEdgeWeight.lean`](Papers/arxiv_2305_18647/MaxEdgeWeight.lean): Closed-walk single-edge cycle extraction (`exists_isCycle_of_count_edges_eq_one`), chord-plus-arc girth inequalities, sharp maximum chord weight bounds (`\label{lem:maxwt}` repaired in `weight_lt_div_of_notMem`, `weight_le_max_div`, `weight_lt_div_of_two_mul_sub_one_lt_card`), and spanning-cycle counterexample (`not_forall_edge_weight_lt_div_of_unitWeightSpanningCycle`).
- [`SubdivisionReduction.lean`](Papers/arxiv_2305_18647/SubdivisionReduction.lean): Section 3.2 MST rescaling and edge-subdivision reduction (`exists_subdividedMST_reduction`).
- [`SpanningCycleReduction.lean`](Papers/arxiv_2305_18647/SpanningCycleReduction.lean): Completion of Section 3.2 reduction from general finite non-forest weighted graphs to unit-weight spanning cycles (`exists_unitWeightSpanningCycle_of_not_isAcyclic`, `exists_unitWeightSpanningCycle_reduction`).
- [`WarmupDispersion.lean`](Papers/arxiv_2305_18647/WarmupDispersion.lean): Sections 4.1–4.2 edge-safe and extra-safe paths (`IsEdgeSafePath`, `IsEdgeExtraSafePath`), Claim `\label{clm:esmatching}`, canonical tie-breaking chord orders (`IsChordOrder`), monotone safe `k`-paths (`IsMonotoneSafeKPathBy`, `IsMonotoneSafeKPathStrictWeight`), and Monotone Dispersion Lemma (`\label{lem:warmupdisp}`, `eq_of_isMonotoneSafeKPathBy`, `eq_of_isMonotoneSafeKPathStrictWeight`).
- [`WarmupCounting.lean`](Papers/arxiv_2305_18647/WarmupCounting.lean): Section 4.3 counting infrastructure, Warmup Weak, Medium, and Full Counting Lemmas, and Theorem 4.1 (`\label{thm:warmupmain}`: `warmup_offCycle_totalEdgeWeight_le`, `warmup_totalEdgeWeight_le_add_card`, `warmup_totalEdgeWeight_le`).
- [`BucketDispersion.lean`](Papers/arxiv_2305_18647/BucketDispersion.lean): Sections 5.1–5.2 dyadic off-cycle weight buckets (`inWeightBucket`), bucket-safe and extra-safe paths (`IsBucketSafePath`, `IsBucketExtraSafePath`), Claim `\label{clm:bsmatching}` (`eq_of_isBucketSafePath_of_nonSpanningCycleDarts_eq`), `BucketChain`, `IsBucketMonotoneSafeKPath`, and Dispersion Lemma (`\label{lem:fulldisp}`, `eq_of_isBucketMonotoneSafeKPath`).
- [`BucketCounting.lean`](Papers/arxiv_2305_18647/BucketCounting.lean): Section 5.3 dyadic bucket partition (`edgeBucketIdx`, `weightBucketFinset`), multi-day hiker protocol and Weak Counting Lemma (`exists_isBucketMonotoneExtraSafePathOfLength`), and Claim `\label{clm:bmsdistinct}` (`IsBucketMonotoneSafeKPath.nodup_edges_nonSpanningCycleDarts`, `card_offCycleEdgeFinset`).
- [`MainTheorem.lean`](Papers/arxiv_2305_18647/MainTheorem.lean): Section 5.3 Medium and Full Counting Lemmas (`bucketMonotoneSafeKPathCount_ge_medium`, `bucketMonotoneSafeKPathCount_ge_full`), Main Theorem (`\label{thm:main}`: `main_offCycle_totalEdgeWeight_le`, `main_totalEdgeWeight_le_add_card`, `main_totalEdgeWeight_le`), large-`ε` sharpness counterexample (`not_totalEdgeWeight_le_const_div_eps_of_large_eps`), and Theorem 1.4 (`\label{thm:sotalight}`: `selfLightness_le_of_lt_weightedGirth`, `greedySpanner_lightness_le`, `exists_isWeightedSpanner_lightness_le`, `exists_isWeightedSpanner_lightness_le_const_mul_rpow`, `exists_isWeightedSpanner_lightness_le_of_le_one`).

## Source-to-Lean Correspondence

| Compiled source result (`final-theoretics.tex`) | Primary Lean declaration(s) | Notes |
| :--- | :--- | :--- |
| Spanners & Lightness (Defs, L197–221) | `SimpleGraph.IsWeightedSpanner`, `SimpleGraph.spannerLightness`, `SimpleGraph.selfLightness` | Canonical reusable API |
| Theorem `\label{thm:sotasparse}` (L207–210) | `exists_isWeightedSpanner_card_le_two_mul_rpow` | Proved via Moore bounds on greedy spanner |
| Theorem `\label{thm:sotalight}` (L228–231) | `greedySpanner_lightness_le`, `exists_isWeightedSpanner_lightness_le`, `exists_isWeightedSpanner_lightness_le_const_mul_rpow`, `exists_isWeightedSpanner_lightness_le_of_le_one` | `6 + 3840 * ε⁻¹ * n ^ (1 / k)` and `(6 + 3840 * ε⁻¹) * n ^ (1 / k)` for all `ε > 0`; `3846 * ε⁻¹ * n ^ (1 / k)` for `0 < ε ≤ 1` |
| Algorithm `\label{alg:greedy}` & Moore Bounds (§2, L343–429) | `SimpleGraph.greedySpanner`, `eq_of_isEdgeSimpleKPath_of_egirth_ge`, `exists_isEdgeSimpleKPath_of_card_le_edges`, `sub_card_le_edgeSimpleKPathCount`, `unweighted_full_counting_lemma`, `card_edgeFinset_le_two_mul_rpow_of_egirth_ge` | Dispersion, Weak, Medium, Full, and Moore bound |
| Weighted Girth & Lemma `\label{lem:wtgirth}` (§3.1, L438–456) | `SimpleGraph.Walk.normalizedWeight`, `SimpleGraph.weightedGirth`, `SimpleGraph.lt_weightedGirth_greedySpanner` | Also includes `kruskalFinset_subset_greedySpannerFinset` |
| Section 3.2 Reduction (L465–532, Fig. 1) | `IsUnitWeightSpanningCycle`, `exists_subdividedMST_reduction`, `exists_unitWeightSpanningCycle_reduction` | Rescaling, MST edge subdivision, and tree tour expansion |
| Lemma `\label{lem:maxwt}` (§3.2, L535–548) | `IsUnitWeightSpanningCycle.weight_lt_div_of_notMem`, `weight_le_max_div`, `not_forall_edge_weight_lt_div_of_unitWeightSpanningCycle` | Disproved on cycle edges; repaired for chords and via `max 1` (see [`## Formalization Notes`](#formalization-notes)) |
| Section 4 Warmup (`\label{thm:warmupmain}`, L614–1066) | `IsEdgeSafePath`, `eq_of_isEdgeSafePath_end`, `eq_of_isMonotoneSafeKPathBy`, `exists_isHikerTrail_length_ge_div`, `monotoneSafeKPathCountStrictWeight_ge_medium`, `monotoneSafeKPathCountStrictWeight_ge_full`, `warmup_totalEdgeWeight_le_add_card`, `warmup_totalEdgeWeight_le` | Tie-breaking proved without assuming distinct input weights; large-`ε` `+ \|V\|` refinement in [`## Formalization Notes`](#formalization-notes) |
| Section 5 Full Proof (`\label{thm:main}`, Weak/Medium/Full Counting, L1404–2015) | `IsBucketSafePath`, `eq_of_isBucketSafePath_of_nonSpanningCycleDarts_eq`, `eq_of_isBucketMonotoneSafeKPath`, `exists_valid_shuttleItinerary_trails_ge_div`, `exists_isBucketMonotoneExtraSafePathOfLength`, `bucketMonotoneSafeKPathCount_ge_medium`, `IsBucketMonotoneSafeKPath.nodup_edges_nonSpanningCycleDarts`, `bucketMonotoneSafeKPathCount_ge_full`, `main_totalEdgeWeight_le_add_card`, `main_totalEdgeWeight_le` | Large-`ε` counterexample `not_totalEdgeWeight_le_const_div_eps_of_large_eps` in [`## Formalization Notes`](#formalization-notes) |

## Non-Vacuity and Sharpness Witnesses

All key hypothesis bundles are jointly inhabited on concrete finite graphs:

- `SimpleGraph.exists_nontrivial_weighted_althofer_witness` (`PaperLib/Combinatorics/SimpleGraph/Spanner/WeightedExt.lean`): `⊤ : SimpleGraph (Fin 4)` with non-uniform weight `pathFourWeight` (`1` on `pathGraph 4`, `2` off-path).
- `cycleGraph_six_moore_witness`, `top_fin_five_full_counting_witness`, `exists_ne_isEdgeSimpleKPath_cycleGraph_four`, `top_fin_four_weighted_spanner_sparsity_witness` (`MooreBounds.lean`).
- `fin4_exists_isHikerTrail_length_ge_three` (`HikerPuzzle.lean`) and `fin4_exists_valid_shuttleItinerary_trails_ge_six` (`ShuttlePuzzle.lean`).
- `exists_chorded_unitWeightSpanningCycle_fin_six` (`MaxEdgeWeight.lean`), `exists_unitWeightSpanningCycle_from_complete_fin_four` (`SpanningCycleReduction.lean`).
- `exists_warmup_monotone_lightness_witness_fin_twentyEight` (`WarmupCounting.lean`): bipartite `K_{14,14}` with distinct chord weights in `(1, 1.08]` jointly witnessing the dense `d ≥ 2k ε⁻¹` regime and `thm:warmupmain`.
- `top_fin_four_greedy_light_spanner_witness` (`MainTheorem.lean`): greedy `(1 + 1/2) * (2 * 2 - 1)`-spanner of `K₄` with non-uniform `pathFourWeight`.

## Verification

Verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) using:

```bash
lake build PaperLib.Combinatorics.SimpleGraph.Spanner.WeightedExt
lake exe runLinter --no-build PaperLib.Combinatorics.SimpleGraph.Spanner.WeightedExt
lake exe module-system 'Papers.arxiv_2305_18647' PaperLib.Combinatorics.SimpleGraph.Spanner.WeightedExt
```
