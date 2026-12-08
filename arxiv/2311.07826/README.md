# Adaptive Search Optimization: Dynamic Algorithm Selection and Caching for Enhanced Database Performance

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Hakikat Singh, *Adaptive Search Optimization: Dynamic Algorithm Selection and Caching for Enhanced Database Performance* (`arXiv:2311.07826v1`).

## Scope

This package formalizes all algorithms, correctness properties, theoretical time and space complexity guarantees, and worked examples from Sections 2, 3, and 4 of `arXiv:2311.07826v1`, proved solely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry` and zero megatheorem axioms. Section 5 of the paper reports empirical Java execution timings on external Kaggle datasets; those experimental measurements lie outside formal mathematical proof scope.

All project declarations live in `namespace Papers.arxiv_2311_07826` under [Papers/arxiv_2311_07826/](Papers/arxiv_2311_07826/).

## Modules

| Module | Summary |
| :--- | :--- |
| [BinarySearch.lean](Papers/arxiv_2311_07826/BinarySearch.lean) | Sortedness predicate `IsSorted`, step-instrumented binary search, total correctness, worst-case (`≤ Nat.log 2 n + 1`) and average-case `O(log n)` bounds, Section 2 worked example, and upstream `CslibFrontier` query-model and Word-RAM (`O(1)` working space) certifications. |
| [InterpolationSearch.lean](Papers/arxiv_2311_07826/InterpolationSearch.lean) | Guarded step-instrumented interpolation search, total correctness, `≤ n` worst-case bound, `≤ 1`-probe arithmetic-progression optimality, `Ω(n)` non-uniform degradation family `irregularArray`, Section 2 & 3 worked examples, and Java guard/denominator edge-case witnesses. |
| [OrderStatistics.lean](Papers/arxiv_2311_07826/OrderStatistics.lean) | Uniform `n`-subsets `uniformSubsets n M` of `{1, ..., M}`, sorted/sentineled array embeddings, exact order-statistic pivot decomposition `sum_uniformSubsets_pivot`, Chu–Vandermonde identities, and exact order-statistic mean and variance. |
| [UniformPotential.lean](Papers/arxiv_2311_07826/UniformPotential.lean) | Concave potential `potentialPhi u = 4 * Real.log (Real.log (u + 8)) + 501`, deterministic small-potential probe bounds (`≤ countLt + ...`), linear small-potential expectation bound, and Cauchy–Schwarz scaled deviation bound. |
| [UniformInterpolation.lean](Papers/arxiv_2311_07826/UniformInterpolation.lean) | Strong induction via Jensen's inequality establishing `expectedSentineledSteps_le_potentialPhi`, exact unsentineled bound `expectedUniformSteps_le`, asymptotic `T(n) = O(log log n)` theorem `expectedUniformSteps_isBigO`, and positive non-vacuity witness `uniformInterpolation_nonvacuity`. |
| [DynamicCache.lean](Papers/arxiv_2311_07826/DynamicCache.lean) | Capacity-bounded key-value LRU cache `SearchCache` certified equivalent to `Cslib.DataStructure.Paging.lruNext`/`lruRun`/`lruFaults`, `S(k) = O(k)` cache space complexity, Sleator–Tarjan `k`-competitiveness, parameterized `dynamicSearch` and `cachedDynamicSearch`, adaptive complexity guarantees, Section 3 worked example, and Section 3 implementation witnesses. |

## Main Formalized Results

| Source section | Claim / Algorithm | Lean declaration(s) in `Papers.arxiv_2311_07826` |
| :--- | :--- | :--- |
| Section 2 (Binary Search) | Binary search algorithm, correctness, and worked example (`#[2, 3, 4, 10, 40]`, target `10`) | `binarySearchWithSteps`, `binarySearch_some_spec`, `binarySearch_none_iff`, `binarySearch_isSome_iff`, `section2_binarySearch_example` |
| Section 2 (Interpolation Search) | Interpolation search algorithm, correctness, arithmetic optimality, non-uniform `O(n)` degradation, and worked example | `interpolationSearchWithSteps`, `interpolationSearch_some_spec`, `interpolationSearch_none_iff`, `interpolationSearchSteps_le_size`, `interpolationSearchSteps_arithmetic_le_one`, `interpolationSearchSteps_irregularArray`, `section2_interpolationSearch_example` |
| Section 3 (Proposed Dynamic Search Algorithm) | Dynamic algorithm selection (`shouldUseInterpolation`, `dynamicSearch`) and worked example (`#[1, 3, ..., 21]`, target `13`) | `shouldUseInterpolationDefault`, `dynamicSearchWithSteps`, `dynamicSearch_some_spec`, `dynamicSearch_none_iff`, `section3_interpolationSearch_example`, `section3_dynamicSearch_example` |
| Section 3 (Caching Strategy) | LRU caching mechanism (`getCachedResult`, `cacheResult`, `evictLRU`), temporal locality, and `cachedDynamicSearch` | `SearchCache`, `SearchCache.access_keys_eq_lruNext`, `SearchCache.access_coherent`, `SearchCache.access_repeat_hit`, `SearchCache.runQueries_eq_lru`, `cachedDynamicSearch`, `cachedDynamicSearch_coherent`, `cachedDynamicSearch_repeat_zero_probes` |
| Section 4, Item 1 (Time Complexity: Uniform Data) | Interpolation search on uniformly distributed data: `T(n) = O(log log n)` (citing Perl–Itai–Avni 1978) | `expectedUniformSteps`, `expectedUniformSteps_le`, `expectedUniformSteps_isBigO`, `dynamicSearchSteps_uniform_expected_le`, `dynamicSearchSteps_uniform_expected_isBigO`, `uniformInterpolation_nonvacuity` |
| Section 4, Item 2 (Time Complexity: Non-Uniform Data) | Binary search on non-uniformly distributed data: `T(n) = O(log n)` average and worst case | `binarySearchSteps_le`, `binarySearchSteps_isBigO`, `binarySearch_avgSteps_le`, `dynamicSearchSteps_nonUniform_le`, `dynamicSearchSteps_nonUniform_isBigO`, `queryModel_binarySearch_correct`, `queryModel_binarySearch_queries_le` |
| Section 4 (Space Complexity: Algorithms) | Algorithmic components constant working space `O(1)` | `wordRAMBinarySearchProgram`, `wordRAM_binarySearch_computesInLogTime`, `wordRAM_binarySearch_time_isBigO` |
| Section 4 (Space Complexity: Caching Mechanism) | Caching mechanism space complexity `S(k) = O(k)` and LRU competitive optimality | `lruRun_length_le`, `lruCache_space_isBigO`, `SearchCache.size_le_cap`, `SearchCache.size_isBigO`, `lruCache_isCompetitive`, `lruCache_isCompetitiveAnyInit`, `lruCache_faults_amortized_bound` |

## Upstream Reuse

This formalization directly reuses and connects to upstream verified libraries in `CslibFrontier` and `Mathlib`:

- **`CslibFrontier.Algorithms.Lean.Query.BinarySearch`**: `Cslib.Algorithms.Lean.Query.BinarySearch.lowerBound`, `lowerBound_spec`, `lowerBoundQ`, and `countQueries_lowerBoundQ_le` (via `queryModel_binarySearch_correct` and `queryModel_binarySearch_queries_le`).
- **`CslibFrontier.Algorithms.WordRAM.BinarySearch`**: `Cslib.Algorithms.WordRAM.BinarySearch.lowerBoundProgram` and `lowerBoundProgram_computesInLogTime` (via `wordRAMBinarySearchProgram`, `wordRAM_binarySearch_computesInLogTime`, and `wordRAM_binarySearch_time_isBigO`), certifying `O(log n)` time in `O(1)` working registers on the standard Word-RAM model.
- **`CslibFrontier.DataStructure.Paging.LRU`**: `Cslib.DataStructure.Paging.lruNext`, `lruRun`, `lruFaults`, `lruStrategy`, `lruStrategy_isCompetitive`, `lruStrategy_isCompetitiveAnyInit`, and `lruFaults_amortized_bound` (via `lruCache_space_isBigO`, `lruCache_isCompetitive`, `lruCache_isCompetitiveAnyInit`, `SearchCache.access_keys_eq_lruNext`, and `SearchCache.runQueries_eq_lru`).

## Formalization Notes

During formalization of the illustrative Java snippets in `arXiv:2311.07826v1`, four implementation boundary details required explicit handling so that total correctness and the stated Section 4 complexity bounds hold unconditionally:

1. **Equal-endpoint denominator guard in interpolation search** (Sections 2 and 3): The illustrative Java probe expression `low + ((target - arr[low]) * (high - low)) / (arr[high] - arr[low])` divides by `arr[high] - arr[low]` without checking `arr[low] == arr[high]`, which occurs on singleton ranges (`low = high`) or flat intervals containing duplicates (`#[5]` or `#[5, 5]` with `target = 5`). Our `interpolationSearchLoop` explicitly checks `arr[left] = arr[right]` before dividing, returning `some left` when `arr[left] = target`. Witnesses: `Papers.arxiv_2311_07826.interpolationSearch_unguarded_denom_zero_singleton` and `Papers.arxiv_2311_07826.interpolationSearch_unguarded_denom_zero_dup`.
2. **Loop guard ordering in Section 2 interpolation search** (Section 2): The Section 2 Java loop header `while (target >= array[low] && target <= array[high] && low <= high)` dereferences `array[low]` and `array[high]` before checking `low <= high`, causing an out-of-bounds access on an empty array (`low = 0`, `high = -1`). Section 3 places `left <= right` first, which our `interpolationSearchLoop` follows. Witness: `Papers.arxiv_2311_07826.section2_interpolationSearch_guard_order_empty`.
3. **Example size heuristic vs. distribution-aware selection** (Section 3): Section 3's prose describes selecting between interpolation and binary search according to the dataset's distribution uniformity, whereas the accompanying example method `shouldUseInterpolation` uses a placeholder size check `arr.length > 10` (annotated `// Example condition`). For every `n > 10`, this placeholder routes the non-uniform sorted array `irregularArray n = #[0, 1, ..., n - 2, n^2]` to interpolation search, taking `n - 1` probes (`Ω(n)`) instead of `O(log n)`. Parameterizing `dynamicSearchWithSteps` by an arbitrary selection predicate `useInterp` faithfully separates total correctness (valid for all predicates) from the Section 4 distribution-matched complexity bounds. Witness: `Papers.arxiv_2311_07826.shouldUseInterpolationDefault_irregular_linear`.
4. **In-place key updates in Java `Cache.cacheResult`** (Section 3): In the illustrative Java `Cache` class, `cacheResult(query, result)` checks `cache.size() >= CACHE_SIZE` and appends `query` to `queryHistory` without checking whether `query` is already cached or removing its prior occurrence from `queryHistory`. Updating an already-cached key at capacity therefore evicts an unrelated live key and introduces duplicate entries in `queryHistory`, allowing `queryHistory.size()` to exceed `CACHE_SIZE`. Our `SearchCache.cacheResult` removes any prior occurrence of `q` before prepending and truncating to capacity `cap`, preserving duplicate-freeness, `size ≤ cap`, and exact correspondence with `Cslib.DataStructure.Paging.lruNext`. Witness: `Papers.arxiv_2311_07826.javaCacheResult_duplicate_bug_witness`.

## Source & Attribution

- **Title**: *Adaptive Search Optimization: Dynamic Algorithm Selection and Caching for Enhanced Database Performance*
- **Author(s)**: Hakikat Singh
- **Copyright**: Copyright © 2023 Hakikat Singh (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.07826v1 (`arXiv:2311.07826v1`); DOI: https://doi.org/10.13140/RG.2.2.34751.69281
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
