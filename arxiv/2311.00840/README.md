# Sharp Noisy Binary Search with Monotonic Probabilities (`arXiv:2311.00840`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Lucas Gretta and Eric Price, *Sharp Noisy Binary Search with Monotonic Probabilities* (`arXiv:2311.00840`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Sharp Noisy Binary Search with Monotonic Probabilities*
- **Author(s)**: Lucas Gretta, Eric Price
- **Copyright**: Copyright © 2023 Lucas Gretta, Eric Price (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.00840 (`arXiv:2311.00840v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Upstream Reuse

Given `n ≥ 2` coins with unknown nondecreasing heads probabilities `p_0 ≤ p_1 ≤ ⋯ ≤ p_{n-1}` straddling a target `τ ∈ (0, 1)`, the noisy binary search problem `NBS(τ, ε)` seeks an interval `[i, i + 1]` such that `[p_i, p_{i+1}] ∩ (τ - ε, τ + ε) ≠ ∅`. The optimal query rate is governed by the capacity `C_{τ, ε}` of the `(τ, ε)`-binary asymmetric channel (`bacChannel`).

The formalization builds directly on:

- `Mathlib.Analysis.SpecialFunctions.BinaryEntropy` (`Real.binEntropy`, concavity and derivative)
- `Cslib.Probability.PMF` (`uniformOfFintype`)
- `CslibFrontier.Probability.BennettStep` (`sum_mul_exp_sub_mean_le_bennett`, `bennett_laplace_exponent_eq`, `exp_neg_klFun_le_exp_bernstein`)
- `CslibFrontier.Probability.Entropy`, `CslibFrontier.Probability.Entropy.Fano` (`entropy_uniform`, `entropy_bool`, `entropy_coin`, `conditionalEntropy_bind_pair`, `conditionalEntropy_le_binEntropy_add_mul_logb`)
- `CslibFrontier.Probability.MutualInformation` (`mutualInfo`, `condMutualInfo`, chain rule, data processing, conditioning identities)
- `CslibFrontier.Probability.PMF.{Coin,Event,Bind,Map,ToReal}` (`coin`, outer-measure complement and bind lemmas)

Note on proof strengthenings: because `ε / (τ(1 - τ)) ≤ 1` holds uniformly whenever `0 < ε ≤ min(τ, 1 - τ) / 2`, the clamped Bennett/Bernstein analysis in `BayesLearn.lean` and `Screening.lean` yields explicit universal constants independent of `τ` in `bayesLearn_good_fraction_prob`, `bayesianScreeningSearch_main`, and `sillyBayesianScreeningSearch_expected_queries`. Likewise, Lemma A.5 (`CapacityBounds.lean`) is proved across the full stated range `0 < ε ≤ min(τ, 1 - τ) / 2` via `|2q - 1| ≤ 1 / 2` (avoiding the intermediate `x ∈ [0, 1/4]` step in `main.tex:1512`).

## Module Structure

- `Papers/arxiv_2311_00840/`: root umbrella module re-exporting all submodules.
- `Papers/arxiv_2311_00840/Defs.lean`: problem definitions (`IsGoodInterval`, `MonotonicNBSInstance`, `fixedNoiseProbs`, `fixedNoiseInstance`), closed-form BAC capacity/optimizer/multipliers and Lemma A.1 (`bacCapacity`, `bacOptQ`, `dFactor`), adaptive query trees and randomized query algorithms (`QueryTree`, `RandQueryAlg`), BAC channel (`bacChannel`), and interactive feedback communication protocols (`FeedbackCode`, `SharedRandFeedbackProtocol`).
- `Papers/arxiv_2311_00840/Capacity.lean`: BAC capacity maximization (`bacOptQ_mem_Ioo`, `bacCapacity_eq_sSup`), Lemma A.2, and the Appendix A optimizer bound `|q - 1/2| ≤ 2ε / (τ(1 - τ))`.
- `Papers/arxiv_2311_00840/CapacityBounds.lean`: Lemma A.5 and Lemma A.4 (capacity scaling under `(1 - α)ε`).
- `Papers/arxiv_2311_00840/BayesLearn.lean`: Algorithms 1 and 2 (`BayesLearn`), posterior invariants, Lemma 3.1, and Lemma 1.5 (clamped Bennett/Bernstein supermartingale analysis with universal constants independent of `τ`).
- `Papers/arxiv_2311_00840/Screening.lean`: repeated-flip clamped Bernstein coin-bias testing (`flipCountTree`, `biasTestSamples`), sorted quantile extraction (`extractQuantiles`, `reductionToGammaTree`), linear screening scan (`linearScanTree`), and extreme-coin padding (`padCoins`).
- `Papers/arxiv_2311_00840/Algorithm.lean`: Algorithms 3 and 4 (`bayesianScreeningSearchTree`, `sillyBayesianScreeningSearch`), Theorem 1.1, and Corollary 1.3.
- `Papers/arxiv_2311_00840/StrongConverse.lean`: Lemma 5.1, repaired Lemma 5.2, and repaired Theorem 1.2.
- `Papers/arxiv_2311_00840/WeakConverse.lean`: exact Fano, repaired, and small-`δ` weak converses for Theorem 1.4.
- `Papers/arxiv_2311_00840/LowerBoundsDisproofs.lean`: unconditional counterexample theorems for the two literal Section 5 discrepancies (`strongConverse_literal_disproof`, `weakConverse_literal_disproof`) and concrete non-degenerate joint non-vacuity witnesses (`nonVacuity_main_witness`, `nonVacuity_lowerBounds_witness`).

## Main Results

All public declarations live in `namespace Papers.arxiv_2311_00840`.

| Source item (`main.tex`) | Lean declaration(s) | Status |
| :--- | :--- | :--- |
| Definition of `(τ, ε)`-good interval (`main.tex:418–421`) | `IsGoodInterval`, `isGoodInterval_iff_of_mono`, `MonotonicNBSInstance`, `fixedNoiseInstance` | Faithful |
| Capacity `C_{τ, ε}` & optimizer `q` (`main.tex:287–289`, `768–802`, `1326–1330`) | `bacMutualInfo`, `bacZ`, `bacOptQ`, `bacCapacity`, `dFactor`, `bacCapacity_eq_sSup`, `bacCapacity_half` | Faithful |
| Algorithm 1 & Algorithm 2 (`BayesLearn`, `main.tex:435–460`, `810–838`) | `getIntervalFromQuantile`, `roundIntervalToCoin`, `bayesWeightUpdate`, `bayesLearnTree`, `bayesLearn_half_update` | Faithful |
| Lemma 3.1 (`main.tex:843–959`) | `expected_potential_step_ge` | Faithful |
| Lemma 1.5 (`main.tex:490–500`, `964–1038`) | `bayesLearn_good_fraction_prob`, `bayesLearnTree_failure_prob_le_exp` | Generalizes (universal `τ`-independent constants) |
| Algorithm 3 (`ReductionToGamma`, `BayesianScreeningSearch`, `main.tex:1042–1078`) | `reductionToGammaTree`, `linearScanTree`, `padCoins`, `bayesianScreeningSearchBaseTree`, `bayesianScreeningSearchTree` | Faithful |
| Theorem 1.1 (`main.tex:305–314`, `1089–1154`) | `bayesianScreeningSearch_main` | Generalizes (universal `τ`-independent constant) |
| Algorithm 4 (`SillyBayesianScreeningSearch`, `main.tex:1080–1087`) | `sillyBayesianScreeningSearch` | Faithful |
| Corollary 1.3 (`main.tex:363–370`, `1156–1162`) | `sillyBayesianScreeningSearch_expected_queries` | Generalizes (universal `τ`-independent constant) |
| Lemma 5.1 (`main.tex:1167–1178`) | `treeToFeedbackCode`, `reduction_from_communication` | Faithful |
| Lemma 5.2 (`main.tex:1182–1189`) | `shannonStrongConverse_bac_feedback` | Repaired (blocklength `m` in place of alphabet/message size `n`; see below) |
| Theorem 1.2 (`main.tex:334–342`, `1191–1209`) | `strongConverse_repaired`, `strongConverse_literal_disproof` | Repaired + literal disproof (see below) |
| Theorem 1.4 (`main.tex:376–383`, `1213–1218`) | `weakConverse_fano`, `weakConverse_repaired`, `weakConverse_of_binEntropy_le`, `weakConverse_literal_disproof` | Repaired + small-`δ` literal bound + literal disproof (see below) |
| Lemma A.1 (`main.tex:1332–1366`) | `bacCapacity_eq_kl_high`, `bacCapacity_eq_kl_low` | Faithful |
| Lemma A.2 (`main.tex:1368–1410`) | `bacCapacity_lower_bound`, `bacCapacity_upper_bound` | Faithful |
| Appendix A bound on `\|q - 1/2\|` (`main.tex:1412–1463`) | `abs_two_mul_bacOptQ_sub_one_le_half`, `abs_bacOptQ_sub_half_le` | Faithful |
| Lemma A.4 (`main.tex:1465–1498`) | `bacCapacity_scale_ge`, `bacCapacity_scale_ge_two_ninths`, `bacCapacity_scale_tendsto` | Faithful |
| Lemma A.5 (`main.tex:1500–1519`) | `logb_d00_ge`, `logb_inv_d01_ge`, `logb_inv_d10_ge`, `logb_d11_ge` | Faithful |

## Formalization Notes

1. **Strong converse error term in Lemma 5.2 and Theorem 1.2 (`main.tex:334–342`, `main.tex:1182–1209`, `arXiv:2311.00840`).**
   In Lemma 5.2 (`main.tex:1187`), the blocklength parameter in Gallager's strong converse is described as the input alphabet size rather than the number of channel uses `m`, and in `main.tex:1200` the number of intervals `n - 1` is substituted in place of `m = α lg(n - 1) / C_{τ, ε}`, producing the stated error term `O(1 / (γ² n ε⁴))` in Theorem 1.2 (`main.tex:337`).
   - **Counterexample to the literal `O(1 / (γ² n ε⁴))` error term:** `Papers.arxiv_2311_00840.strongConverse_literal_disproof` proves unconditionally that for every `τ ∈ (0, 1)`, `0 < ε ≤ min(τ, 1 - τ) / 2`, `γ ∈ (0, 1)`, and every proposed constant `K > 0`, there exist `n ≥ 3`, `δ ∈ (0, 1 / 2)`, and a randomized algorithm `A` (mixing full binary search with repetition with probability `3/4` and constant-depth `d`-level coarse binary search plus uniform guessing with probability `1/4`) succeeding with probability at least `1 - δ` on every `fixedNoiseInstance`, yet making at least `(1 - γ) lg n / C_{τ, ε}` queries with probability strictly less than `1 - δ - K / (γ² n ε⁴)` on every `fixedNoiseInstance`.
   - **Sharp repair:** Using the exact capacity-achieving output measure `Q*` (`bacOptOutputPMF`) and the Bennett/Bernstein concentration machinery, `Papers.arxiv_2311_00840.shannonStrongConverse_bac_feedback` proves Shannon's strong converse unconditionally for feedback protocols with shared randomness over `bacChannel` at blocklength `m` (`P_e ≥ 1 - 2^{-m(R - C)/2} - exp(-m(R - C)² / (272 R))`, and hence `≥ 1 - 272 R / (m(R - C)²) - 2^{-m(R - C)/2}`), and `Papers.arxiv_2311_00840.strongConverse_repaired` derives the sharp NBS strong converse with probability at least `1 - δ - (n - 1)^{-γ/2} - exp(-γ² lg(n - 1) / 272)` at threshold `(1 - γ) lg(n - 1) / C_{τ, ε}` without any lower bound on `ε`.

2. **Parenthesization in Theorem 1.4 (`main.tex:376–383`, `main.tex:1217`, `arXiv:2311.00840`).**
   In `main.tex:1217`, Fano's inequality correctly yields `(1 - δ) lg(n - 2) - 1 ≤ q C_{τ, ε}`, which is then rewritten as `(1 - δ)(lg(n - 2) - 1) ≤ q C_{τ, ε}` in the final step and theorem statement (`main.tex:380`).
   - **Counterexample to the literal formula:** `Papers.arxiv_2311_00840.weakConverse_literal_disproof` proves unconditionally that for every `n ≥ 5`, `τ ∈ (0, 1)`, and `0 < ε ≤ min(τ, 1 - τ) / 2`, the zero-query algorithm `RandQueryAlg.uniformDone` achieves success probability `1 - δ = 1 / (n - 1)` on every `fixedNoiseInstance` while using `0` expected queries, strictly below `(1 - δ)(lg(n - 2) - 1) / C_{τ, ε} > 0`.
   - **Sharp repairs:** `Papers.arxiv_2311_00840.weakConverse_fano` establishes the exact Fano bound `(lg(n - 1) - H(δ) - δ lg(n - 2)) / C_{τ, ε}` for all `n ≥ 3` and `δ ≤ 1 - 1 / (n - 1)` (with `0 ≤ δ` implied by `1 - δ ≤ A.successProb ≤ 1`); `Papers.arxiv_2311_00840.weakConverse_repaired` proves the correctly parenthesized `((1 - δ) lg(n - 2) - 1) / C_{τ, ε}` bound for all `n ≥ 3` and all `δ : ℝ`; and `Papers.arxiv_2311_00840.weakConverse_of_binEntropy_le` proves that the literal `(1 - δ)(lg(n - 2) - 1) / C_{τ, ε}` formula holds whenever `δ ≤ 1 - 1 / (n - 1)` and `H(δ) ≤ 1 - δ` (in particular for `δ ∈ [0, 1 / 5]`).
