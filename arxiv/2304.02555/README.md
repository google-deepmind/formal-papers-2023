# Top-Down Lower Bounds for Depth-Four Circuits

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 (`v4.36.0`) formalization of *Top-Down Lower Bounds for Depth-Four Circuits* by Mika Göös, Artur Riazanov, Anastasia Sofronova, and Dmitry Sokolov (`arXiv:2304.02555v2`). Every definition, lemma, claim, and theorem in `depth-4.tex` — including a full unconditional proof of Rao's Spread Lemma (`lem:satisfy`) and the main $2^{n^{1/3 - o(1)}}$ depth-4 parity lower bound (`thm:main`) for arbitrary unbounded fan-in DAG circuits — is verified with zero `sorry` under standard Lean axioms.

## Source & Attribution

- **Title**: *Top-Down Lower Bounds for Depth-Four Circuits*
- **Author(s)**: Mika Göös, Artur Riazanov, Anastasia Sofronova, Dmitry Sokolov
- **Copyright**: Copyright © 2023–2024 Mika Göös, Artur Riazanov, Anastasia Sofronova, Dmitry Sokolov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.02555v2 (`arXiv:2304.02555v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live inside `namespace Papers.arxiv_2304_02555` under `Papers/arxiv_2304_02555/`:

- **`Papers/arxiv_2304_02555/Defs.lean`**: Hamming spheres `hammingSphere`, translated set families `translateFamily`, bit and block certificates (`IsBitCertificate`, `HasBitCertificate`, `IsBlockCertificate`, `HasBlockCertificate`), coordinate shattering `BitStringShatters`, spread and satisfying set families (`IsSpread`, `IsSatisfyingCount`, `IsSatisfying`, `IsRobustSunflower`), and circuit fan-in predicates (`Pi4FanInAtMost`, `Sigma3BoundedBottom`).
- **`Papers/arxiv_2304_02555/Entropy.lean`**: Entropy deficiency reduction (`lem:deficiency-reduction`), high-probability conditional entropy (`lem:conditional-entropy`), unconditional proof of bit unpredictability (`lem:bit-unpred`), local limits (`clm:local`), and the Section 2.1 depth-3 parity lower bound.
- **`Papers/arxiv_2304_02555/Shatter.lean`**: Pajor's lemma (`lem:sauer-shelah`), monotone slice densities of downward-closed families (`lem:increasing-density`), the good-subset shattering claim, and the random-subset shattering lemma (`lem:shattered`) with small-`k` counterexample witness.
- **`Papers/arxiv_2304_02555/BlockUnpred.lean`**: Certificate separation (`cl:certificate-separation`) and the block unpredictability lemma (`thm:unpred`) with small-`k` counterexample witness.
- **`Papers/arxiv_2304_02555/Spread.lean`**: Unconditional proof of Rao's Spread Lemma (`lem:satisfy`) via the Park–Pham fragment injection, adaptive halving rounds, and $S_n$-symmetry slice coupling.
- **`Papers/arxiv_2304_02555/Spreadify.lean`**: Local density on Hamming spheres (`clm:sphere`) and the spreadification lemma (`lem:spreadify`, Section 3.1 Claims 1 and 2).
- **`Papers/arxiv_2304_02555/Normalize.lean`**: Normalization of arbitrary unbounded fan-in depth-4 DAG circuits into $\Pi_4$ alternating formulas (`exists_pi4_of_depth_four_circuit`, `exists_pi4_of_sigma4_parity`).
- **`Papers/arxiv_2304_02555/DepthFour.lean`**: The top-down $2^{n^{1/3 - \varepsilon}}$ parity lower bound (`thm:main`) for $\Pi_4$/$\Sigma_4$ formulas and general depth-4 DAG circuits, plus unconditional non-vacuity witnesses (`exists_depth_four_circuit_parity`).

## Result Mapping

| Source item (`depth-4.tex`) | Lean declaration (`Papers.arxiv_2304_02555`) |
| :--- | :--- |
| Theorem 1 (`thm:main`, L159–161) | `depth_four_circuit_parity_lower_bound`, `depth_four_circuit_parity_lower_bound_depth`, `depth_four_altFormula_parity_lower_bound`, `depth_four_pi4_parity_lower_bound` |
| Lemma (`lem:bit-unpred`, L174–182) | `bit_unpredictability`, `bit_unpredictability_sharp` |
| Claim (`clm:local`, L192–197) | `local_limit_of_not_hasBitCertificate` |
| Section 2.1 Depth-3 bound (L184–199) | `depth_three_parity_lower_bound` |
| Lemma (`thm:unpred`, L242–250) | `block_unpredictability`, `block_unpredictability_nat` |
| Lemma (`lem:satisfy`, L271–276) | `rao_spread_lemma`, `rao_spread_lemma_count` |
| Claim (`clm:sphere`, L295–305) | `exists_locally_dense_set` |
| Lemma (`lem:spreadify`, L308–310) | `spreadify`, `spreadify_quantitative` |
| Section 3.1 Claim 1 (L381–402) | `spreadify_dist_le` |
| Section 3.1 Claim 2 (L404–438) | `spreadify_satisfying_count` |
| Lemma (`lem:deficiency-reduction`, L458–466) | `entropy_deficiency_reduction` |
| Lemma (`lem:conditional-entropy`, L471–478) | `conditional_entropy_high_prob`, `conditional_entropy_high_prob_finset` |
| Lemma (`lem:sauer-shelah`, L487–490) | `pajor_shattered_card_ge` |
| Lemma (`lem:increasing-density`, L494–500) | `downward_closed_slice_density_anti`, `downward_closed_slice_step` |
| Section 4.2 Good-subset Claim (L526–528) | `good_subset_shatter_prob` |
| Lemma (`lem:shattered`, L505–512) | `random_subset_not_shattered_le`, `random_subset_not_shattered_le_nat` |
| Claim (`cl:certificate-separation`, L568–576) | `certificate_separation_pointwise`, `certificate_separation_prob` |
| Non-vacuity witness for `thm:main` | `exists_depth_four_circuit_parity` |

## Upstream Libraries Reused

This formalization builds directly on canonical types and theorems from `Mathlib`, `Cslib`, and `CslibFrontier`:

- **Boolean strings and parity**: `Cslib.BitString`, `Cslib.parity`, `Cslib.parity_update_not`, `Cslib.card_filter_parity_eq_false`, `Cslib.BitString.supportEquiv`, `Cslib.BitString.weight`, `Cslib.BitString.hammingDist_eq_weight_add`.
- **Circuits and formulas**: `Cslib.Circuits.Circuit`, `Cslib.Circuits.Program`, `Cslib.Circuits.single`, `Cslib.Circuits.Boolean.Unbounded`, `Cslib.Circuits.Boolean.AltFormula` (including `AltFormula.cnf` and `AltFormula.exists_circuit`).
- **Entropy, shattering, and combinatorics**: `Cslib.Probability.PMF.entropy`, `Cslib.Probability.PMF.conditionalEntropy`, `Cslib.Probability.PMF.conditionalSnd`, `Cslib.Probability.PMF.uniformOfFinset`, Shearer's inequality (`CslibFrontier.Probability.Shearer`), Pajor's lemma (`Finset.card_le_card_shatterer`), small-subset binomial bounds (`Finset.card_filter_card_le_mul_pow_le`), and hypergeometric bounds (`Cslib.card_filter_subset_powersetCard_le`, `Cslib.card_filter_disjoint_powersetCard_le`).

## Formalization Notes

- **Small-`k` boundary condition in `lem:shattered` (`depth-4.tex:505-512`) and `thm:unpred` (`depth-4.tex:242-250`, `arXiv:2304.02555v2`)**: Both lemmas are stated for a density bound $|X|/2^n \ge 2^{-k}$ without explicitly restricting real values $k \in (0, 1)$. Taking $X = \{0, 1\}^n \setminus \{0^n\}$ and $k = -\log_2(1 - 2^{-n}) \in (0, 1)$:
  - In `lem:shattered`, choosing $r = n$ gives non-shattering probability $1$ (whereas $r = n - 1$ gives non-shattering probability $0$, since $X$ shatters every $(n - 1)$-subset of $[n]$), while $(k r / n)^{1/4} \to 0$ as $n \to \infty$, refuting the literal bound for every constant $C$ (`Papers.arxiv_2304_02555.random_subset_not_shattered_counterexample_small_k`).
  - In `thm:unpred`, choosing $r = n - 1$ and $q = 1$ gives block-certificate probability at least $1/3$, while $(k q r / n)^{1/6} \to 0$ as $n \to \infty$, likewise refuting the literal bound for every constant $C$ (`Papers.arxiv_2304_02555.block_unpredictability_counterexample_small_k`).

  Under the natural hypothesis `k = 0 ∨ 1 ≤ k` (and in particular for all natural numbers `k : ℕ`, covering every application in the paper), both bounds hold unconditionally under standard Lean axioms (`random_subset_not_shattered_le`, `random_subset_not_shattered_le_nat`, `block_unpredictability`, `block_unpredictability_nat`).
