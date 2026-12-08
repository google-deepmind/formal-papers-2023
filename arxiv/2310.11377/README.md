# Faster Algorithms for Generalized Mean Densest Subgraph Problem (`arXiv:2310.11377`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of all theoretical results from Chenglin Fan, Ping Li, and Hanyu
Peng, *"Faster Algorithms for Generalized Mean Densest Subgraph Problem"* (`arXiv:2310.11377`),
proved completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Section 5
of the preprint reports empirical experiments on real-world graph datasets and contains no
theoretical theorems.

## Source & Attribution

- **Title**: *Faster Algorithms for Generalized Mean Densest Subgraph Problem*
- **Author(s)**: Chenglin Fan, Ping Li, Hanyu Peng
- **Copyright**: Copyright © 2023 Chenglin Fan, Ping Li, Hanyu Peng (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.11377 (`arXiv:2310.11377v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Upstream Libraries Used

- `Mathlib.Combinatorics.SimpleGraph.Finite` & `Mathlib.Combinatorics.SimpleGraph.DegreeSum`:
  canonical `SimpleGraph V`, induced subgraphs, degrees, edge finsets, and handshaking identity.
- `Mathlib.Analysis.SpecialFunctions.Pow.Real`, `Mathlib.Analysis.Calculus.Deriv.MeanValue`,
  `Mathlib.Analysis.SpecialFunctions.Log.Basic`, `Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics`:
  real powers, mean-value convexity bounds, logarithms, and asymptotic convergence.
- `Cslib.Algorithms.Lean.TimeM` & `Cslib.Algorithms.Lean.MergeSort.MergeSort`:
  `TimeM ℕ` cost-tracking monad and verified `Cslib.Algorithms.Lean.TimeM.mergeSort`
  (`mergeSort_sorted`, `mergeSort_perm`, `mergeSort_time`).

## Module Structure

- `Papers/arxiv_2310_11377/Defs.lean`: Section 2 preliminaries (`inducedNeighbors`,
  `inducedDegree`, `pPowerDensity`, `pDensity`, optimality predicates) and Definition 3.2
  (`lossValue`), with handshaking and vertex-deletion identities.
- `Papers/arxiv_2310_11377/Structural.lean`: Section 3 structural lemmas (`lemma_p_eq_one`,
  `lemma_p_pos`, `counterexample_lemma_p_pos_literal`, `fact_property`, `lemma_delta`,
  `lemma_bound`) and `p ≥ 1` convexity, subset-monotonicity, and aggregate loss bounds.
- `Papers/arxiv_2310_11377/Peeling.lean`: Section 4.1 (`IsSimPeelTrace`, `IsSimPeelOutput`,
  `simpeel`, `lemma_success`, `simpeel_approx`) and Algorithm 2 (`IsGenPeelTrace`,
  `IsGenPeelOutput`, `genpeel`, `genpeel_approx`).
- `Papers/arxiv_2310_11377/GenPeelPlusPlus.lean`: Section 4.2 Algorithm 3 (`GENPEEL++`) both
  relationally (`IsGenPeelPlusPlusRounds`, `IsGenPeelPlusPlusOutput`,
  `genPeelPlusPlus_approx_general`) and in `Cslib`'s `TimeM ℕ` monad (`genPeelPlusPlusTimed`,
  `genPeelPlusPlusGenTimed`), Theorem 4.2 (`theorem_result`, `genPeelPlusPlusTimed_time_le`,
  `genPeelPlusPlusTimed_time_le_of_no_isolated`), the general-`c` Remark (`remark_general_c`,
  `genPeelRounds_general_le`), convergence of the approximation ratio as `p → ∞`
  (`tendsto_approx_ratio_general`, `tendsto_approx_ratio_half`), and concrete witnesses
  (`counterexample_excluding_init_K2`, `nonvacuity_completeGraph_four`).
- `Papers/arxiv_2310_11377/`: Top-level re-export module for `Papers.arxiv_2310_11377`.

## Source Correspondence

All declarations live in `namespace Papers.arxiv_2310_11377`.

| Source item (`main.tex`) | Lean declaration(s) |
| :--- | :--- |
| Section 2, Eqs. (2)–(3) (`main.tex:290-316`) | `inducedNeighbors`, `inducedDegree`, `pPowerDensity`, `pDensity`, `pPowerDensity_one_eq_two_mul_card_edgeFinset_div`, `isOptimalPDensitySubgraph_iff_isOptimalPPowerSubgraph` |
| Lemma 3.1 (`main.tex:323-335`) | `lemma_p_eq_one` |
| Definition 3.2, Eq. (4) (`main.tex:338-344`) | `lossValue`, `sum_rpow_sub_erase_eq_lossValue`, `pPowerDensity_erase` |
| Lemma 3.3 (`main.tex:347-360`) | `lemma_p_pos`, `counterexample_lemma_p_pos_literal` |
| Fact 3.4 (`main.tex:366-370`) | `pPowerDensity_le_density`, `fact_property` |
| Lemma 3.5 (`main.tex:373-395`) | `lemma_delta`, `rpow_sub_pred_rpow_le_of_le_one` |
| Lemma 3.6 (`main.tex:399-420`) | `lemma_bound` |
| Algorithm 1 (`main.tex:473-488`) | `IsSimPeelTrace`, `IsSimPeelOutput`, `simpeel`, `simpeel_isSimPeelOutput` |
| Lemma 4.1 (`main.tex:438-464`) | `lemma_success_pPowerDensity`, `lemma_success`, `simpeel_approx` |
| Algorithm 2 (`main.tex:493-507`) | `IsGenPeelTrace`, `IsGenPeelOutput`, `genpeel`, `genpeel_approx` |
| Algorithm 3 (`main.tex:518-547`) | `batchDeleteSize`, `IsGenPeelPlusPlusRounds`, `IsGenPeelPlusPlusOutput`, `genPeelPlusPlusRoundsTimed`, `genPeelPlusPlusTimed`, `genPeelPlusPlusGenTimed`, `genPeelPlusPlusGenTimed_isOutput` |
| Theorem 4.2 (`main.tex:559-585`) & runtime (`main.tex:595-597`) | `theorem_result`, `genPeelPlusPlus_approx_general`, `genPeelRounds_half_eq`, `genPeelPlusPlusTimed_time_le`, `genPeelPlusPlusTimed_time_le_of_no_isolated` |
| Remark (`main.tex:587-590`) | `remark_general_c`, `genPeelRounds_general_le`, `genPeelPlusPlusGenTimed_time_le` |
| Approximation ratio limit (`main.tex:212, 275, 631`) | `tendsto_approx_ratio_general`, `tendsto_approx_ratio_half` |

## Formalization Notes

1. **Lemma 3.3 hypothesis (`main.tex:348`, `arXiv:2310.11377`)**: The printed
   statement writes `T = argmax_{S ⊆ V} f(S)` (omitting the subscript `p`), whereas the proof
   (`main.tex:355-358`) and subsequent applications require `T = argmax_{S ⊆ V} f_p(S)`. On the
   6-vertex unicyclic graph `lemmaPPosCounterexampleGraph` (`C_4` with two pendant leaves at vertex
   `0`) and `p = 4`, `T = V` maximizes `f_1` (`f_1(T) = 2`), while vertex `2` satisfies
   `Δ_2(T) = 46 < 51 = f_4(T)`; this is formally verified in
   `Papers.arxiv_2310_11377.counterexample_lemma_p_pos_literal` under standard Lean axioms. The
   repaired theorem for `T = argmax_{S ⊆ V} f_p(S)` is proved in
   `Papers.arxiv_2310_11377.lemma_p_pos` and used in all downstream results.
2. **Algorithm 3 candidate indexing (`main.tex:524, 545`, `arXiv:2310.11377`)**: Algorithm 3
   initializes `S_0 := V` (`main.tex:524`) and uses `S_I` with `T ⊆ S_I` in the proof of
   Theorem 4.2 (`main.tex:569-570`), while line 545 prints `I := 1, 2, 3, ... n`. As witnessed by
   `Papers.arxiv_2310_11377.counterexample_excluding_init_K2` on `K_2`, every proper subset has
   `f_p(S) = 0 < 1 = f_p(V)` for `p > 0`, so candidate maximization must range over `0 ≤ I ≤ n`
   (including `S_0 = V`).
3. **Time complexity cost model (`main.tex:560, 589, 595-597`, `arXiv:2310.11377`)**: Theorem 4.2
   states `O(m log n)` time, whereas the paper's runtime analysis (`main.tex:597`) establishes
   `O((n + m) log n)` time (which reduces to `O(m log n)` when `n = O(m)`, for example when `G`
   has no isolated vertices so `n ≤ 2m`). In the `TimeM ℕ` model, merge-sort comparisons are
   counted directly by `Cslib.Algorithms.Lean.TimeM.mergeSort`, while the degree/loss
   recomputation and incremental peeling passes are accounted via explicit `O(1 + d_G(v))`
   adjacency-list RAM tick charges. We prove both the unconditional bound
   `(7n + 6m)(⌈log₂ n⌉ + 1)` (`genPeelPlusPlusTimed_time_le`) and the `20m(⌈log₂ n⌉ + 1)` bound
   for graphs with no isolated vertices (`genPeelPlusPlusTimed_time_le_of_no_isolated`), together
   with the general-`c` bound (`genPeelPlusPlusGenTimed_time_le`).
4. **Generality of Lemma 3.5 and Lemma 4.1**: `lemma_delta` holds for every
   finite subset `S` and minimum-degree vertex `v` without requiring optimality of `S` (proved via
   `rpow_sub_pred_rpow_le_of_le_one`, bypassing an algebraic sign slip at `main.tex:386` for
   `1/2 < p < 1`). `lemma_success` is proved for all `0 < p ≤ 1`,
   encompassing both `0 < p < 1` and Charikar's `p = 1` case.
