# Discrete Quadratic Model QUBO Solution Landscapes (`arXiv:2305.00568`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Discrete quadratic model QUBO solution landscapes* by Tristan Zaborniak
and Ulrike Stege (`arXiv:2305.00568`), proved unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *Discrete quadratic model QUBO solution landscapes*
- **Author(s)**: Tristan Zaborniak, Ulrike Stege
- **Copyright**: Copyright © 2023 Tristan Zaborniak, Ulrike Stege (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.00568 (`arXiv:2305.00568v3`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Structure

All declarations live in `namespace Papers.arxiv_2305_00568` and build directly on
`Mathlib.InformationTheory.Hamming.hammingDist` and
`CslibFrontier.Foundations.Data.Hamming` (`hammingDist_eq_one_iff`,
`hammingDist_update_of_ne`, `update_not_eq_of_hammingDist_le_one`).

- `Papers/arxiv_2305_00568/Defs.lean`: Discrete quadratic models (`DQM`, `DQM.IsStandard`,
  `dqmEval`), strict and weak Hamming-1 local minima (`IsHammingLocalMin`,
  `IsWeakHammingLocalMin`), penalized QUBO energy `quboEnergy` (Eq. 8), exact global-minimum
  thresholds `gammaStar` (Eq. 9) and `gammaDagger` (Section 3), and one-hot / domain-wall
  encodings (Eqs. 1–7).
- `Papers/arxiv_2305_00568/Encodings.lean`: Section 2 and Table 1 structural properties —
  encoding bijections (`ohValidEquiv`, `dwValidEquiv`), valid/invalid counts (`l ^ k`,
  `2 ^ (k * l) - l ^ k`, `2 ^ (k * (l - 1)) - l ^ k`), domain-wall count identity
  (`dwDomainWalls_eq_penalty_add_one`), exact maximum penalties (`ohPenalty_le_max`,
  `ohPenalty_allTrue`, `dwPenalty_le_max`, `dwPenalty_alternating`), valid-solution separation
  (`ohValid_two_le_hammingDist`), domain-wall neighbor degree bounds
  (`card_dwValid_neighbors_bounds`), invalid-neighbor existence for `l ≥ 4`
  (`exists_dwInvalid_neighbor`), and valid-graph connectedness (`dwValid_const_of_adj_eq`).
- `Papers/arxiv_2305_00568/OneHot.lean`: Section 3.1 results for one-hot encodings — Lemma 1,
  Theorem 1 (`ohGammaPrime`, Eq. 17), Corollary 1.1 (`ohCounterexample1`, Eq. 18), Theorem 2
  (`ohGammaDoublePrime`, `ohGammaTriplePrime`, Eqs. 20–21), and Corollary 2.1
  (`ohCounterexample2`, Eq. 22).
- `Papers/arxiv_2305_00568/DomainWall.lean`: Section 3.2 general theory for domain-wall
  encodings — Lemma 2 and Eq. (27), five-class register classification (`dwReg_five_classes`),
  Theorem 3 (positive sub-result for classes `A`/`B`/`E` and `l ≤ 4`, plus counterexamples for
  `k = 1, l = 5` and all `k ≥ 1, l ≥ 5`), and Theorem 4 (counterexamples for Part 1 at `l = 2, 3`,
  exact necessary-and-sufficient repair and unconditional Part 1 for `l ≥ 4`, and unconditional
  Part 2 for `k ≥ 1, l ≥ 2`).
- `Papers/arxiv_2305_00568/DomainWallExamples.lean`: Corollary 4.1 (`dwCounterexample`,
  `k = 1, l = 4`, strict local minima) and a complete formal analysis of the paper's `k = 2, l = 3`
  matrix Eq. (31) (`dwPaperEq31`) under both strict and weak local minima.
- `Papers/arxiv_2305_00568/`: Top-level re-export module.

## Paper-to-Lean Correspondence

| Paper item (`main.tex`) | Lean declaration (`Papers.arxiv_2305_00568.*`) |
| :--- | :--- |
| Section 2.1, Eqs. 4–5 & Table 1 (one-hot counts, max penalty, separation) | `ohValidEquiv`, `card_ohValid`, `card_ohInvalid`, `ohPenalty_le_max`, `ohPenalty_allTrue`, `ohValid_two_le_hammingDist` |
| Section 2.2, Eqs. 6–7 & Table 1 (domain-wall counts, `N_i - 1`, max penalty, degree bounds) | `dwValidEquiv`, `card_dwValid`, `card_dwInvalid`, `dwDomainWalls_eq_penalty_add_one`, `dwPenalty_le_max`, `dwPenalty_alternating`, `card_dwValid_neighbors_bounds` |
| Section 3, Eqs. 8–9 (`γ*`, `γ†`) | `gammaStar`, `gammaStar_lt_iff`, `quboEnergy_optValid_le_of_gt_gammaStar`, `gammaDagger`, `gammaDagger_lt_iff` |
| Lemma 1 (`\label{lemma_1}`, `main.tex:253-255`, Eq. 12) | `lemma_1_ohPenalty_diff_ne_zero`, `ohPenalty_sub_update_false`, `ohPenalty_sub_update_true` |
| Theorem 1 (`\label{theorem_oh_no_invalid_local_minima}`, `main.tex:285-287`, Eq. 17) | `theorem_1_oh_no_invalid_local_minima`, `theorem_1_oh_no_invalid_local_min`, `ohGammaPrime`, `oh_exists_lower_neighbor_of_gt_gammaPrime` |
| Corollary 1.1 (`\label{theorem_oh_gammastar_neq_gammaprime}`, `main.tex:351-353`, Eq. 18) | `corollary_1_1_oh_gammaStar_ne_gammaPrime`, `ohGammaStar_ohCounterexample1`, `ohGammaPrime_ohCounterexample1`, `ohCounterexample1_invalid_local_min` |
| Theorem 2 (`\label{theorem 3}`, `main.tex:377-379`, Eqs. 20–21) | `theorem_2_oh_valid_local_minima`, `ohGammaDoublePrime`, `ohGammaTriplePrime`, `oh_no_valid_local_min_of_lt_gammaDoublePrime`, `oh_all_valid_local_min_of_gt_gammaTriplePrime` |
| Corollary 2.1 (`main.tex:414-416`, Eq. 22) | `corollary_2_1_oh_gammaDoublePrime_lt_gammaStar`, `ohGammaStar_ohCounterexample2`, `ohGammaDoublePrime_ohCounterexample2`, `ohCounterexample2_nonopt_valid_local_min` |
| Lemma 2 (`\label{lemma_2}`, `main.tex:450-452`, Eqs. 26–27) | `lemma_2_dwPenalty_diff_zero_exists`, `dwPenalty_sub_mem`, `dwPenalty_sub_update`, `lemma_2_example_length7` |
| Theorem 3 (`\label{theorem_dw_no_invalid_local_minima}`, `main.tex:483-485`, classes A–E) | `theorem_3_dw_no_invalid_local_minima`, `theorem_3_dw_no_gammaPrime_of_ge_five`, `dwReg_five_classes`, `dw_classABE_no_local_min`, `dw_exists_gammaPrime_of_le_four`, `dwClassDVec_local_min_forall_gamma` |
| Theorem 4 (`\label{theorem 6}`, `main.tex:550-552`) | `theorem_4_dw_valid_local_minima`, `theorem_4_part1_of_four_le`, `theorem_4_part1_iff`, `theorem_4_part1_counterexample_l3`, `theorem_4_part1_counterexample_l2`, `theorem_4_part2_no_all_valid_local_minima`, `theorem_4_part2_weak_of_nonconst` |
| Corollary 4.1 (`main.tex:585-587`, Eq. 31) | `corollary_4_1_dw_gammaDoublePrime_lt_gammaStar`, `dwGammaStar_dwCounterexample`, `dwCounterexample_valid_threshold`, `dwGammaStar_dwPaperEq31`, `dwPaperEq31_strict_threshold_eq_five`, `dwPaperEq31_weak_threshold_eq_neg_three` |

## Formalization Notes

1. **Clarified domain hypothesis for Theorem 4 Part 1 (`\label{theorem 6}`, `main.tex:550-552`, `arXiv:2305.00568`):**
   The first part of Theorem 4 asserts the existence of a threshold `γ''_{DW}` such that no valid
   domain-wall solution occupies a local minimum for `γ_{DW} < γ''_{DW}`. The proof on
   `main.tex:568-575` takes a maximum over invalid 1-local neighbors `x_b ∈ S'` of each valid
   solution `x_a ∈ S` that is locally minimal among its valid neighbors. However, for `l = 2` no
   invalid domain-wall solutions exist (`S' = ∅`), and for `l = 3` (register length `l - 1 = 2`)
   a valid solution whose registers all occupy state `1` (`1 0`) has all `2k` of its 1-local
   neighbors valid and zero invalid 1-local neighbors. Consequently, Part 1 does not hold
   unrestrictedly for `l ∈ {2, 3}`: we formalize explicit standard diagonal DQM counterexamples at
   `k = 1, l = 3` (`Papers.arxiv_2305_00568.theorem_4_part1_counterexample_l3`) and
   `k = 1, l = 2` (`Papers.arxiv_2305_00568.theorem_4_part1_counterexample_l2`) where a valid
   solution remains a strict local minimum for every `γ_{DW} ∈ ℝ`. We establish the exact
   necessary-and-sufficient characterization for all `k, l`
   (`Papers.arxiv_2305_00568.theorem_4_part1_iff`) and prove that the hypothesis holds
   unconditionally for all `k ≥ 1, l ≥ 4` (`Papers.arxiv_2305_00568.theorem_4_part1_of_four_le`,
   combined with Part 2 in `Papers.arxiv_2305_00568.theorem_4_dw_valid_local_minima`). Part 2
   holds unconditionally for all `k ≥ 1, l ≥ 2`
   (`Papers.arxiv_2305_00568.theorem_4_part2_no_all_valid_local_minima`).

2. **Strict vs. weak local minima for the Eq. (31) example in Corollary 4.1 (`main.tex:585-605`, `arXiv:2305.00568`):**
   Section 3 (`main.tex:232`) defines a local minimum strictly (`f(x_b) > f(x_a)` for all
   `|x_b - x_a| = 1`). Under this strict definition, Corollary 4.1 (`γ''_{DW} < γ*_{DW}` in some
   cases) holds as stated and is proved in
   `Papers.arxiv_2305_00568.corollary_4_1_dw_gammaDoublePrime_lt_gammaStar` using the standard
   `k = 1, l = 4` DQM `Papers.arxiv_2305_00568.dwCounterexample` (`γ''_{DW} = 0 < 1 = γ*_{DW}`).
   We also formalize the exact `k = 2, l = 3` matrix of Eq. (31) as the standard DQM
   `Papers.arxiv_2305_00568.dwPaperEq31`, verifying `γ*_{DW} = 3`
   (`Papers.arxiv_2305_00568.dwGammaStar_dwPaperEq31`). In Eq. (31), the two optimal valid
   solutions `(0, 0, 1, 0)` and `(0, 0, 1, 1)` are Hamming-1 adjacent and tied at cost `-6`, so
   neither satisfies the strict inequality `f(x_b) > f(x_a)`. Under strict local minima, the exact
   threshold for Eq. (31) is therefore `5 > 3 = γ*_{DW}`
   (`Papers.arxiv_2305_00568.dwPaperEq31_strict_threshold_eq_five`). Under weak (non-strict)
   local minima (`f(x_b) ≥ f(x_a)`), `(0, 0, 1, 0)` becomes a weak valid local minimum with
   invalid-neighbor threshold `-3`, recovering the value `γ''_{DW} = -3 < 3 = γ*_{DW}` reported
   on `main.tex:603` (`Papers.arxiv_2305_00568.dwPaperEq31_weak_threshold_eq_neg_three`).

3. **Minor notation notes in Section 2–3 prose (`arXiv:2305.00568`):**
   - For the one-hot maximum penalty `k (l - 1)^2` (Section 2.1, Table 1), `l ≥ 2` is assumed
     (at `l = 1`, `(l - 1)^2 = 0` while the all-zeros register has penalty `1`).
   - In the proof of Theorem 3 (`main.tex:501-502, 526`), the side labels `N'_{i'} = N_{i'} + 1`
     and `N'_{i'} = N_{i'} - 1` in Eq. (28) are transposed relative to the sign of `p(x_a) - p(x_b)`
     in Eq. (27); the argument in the text (decreasing a domain wall yields `-Δp = +1` and
     `γ_{DW} > c(x_b) - c(x_a)`) and the theorem statement are unaffected and formalized cleanly in
     `Papers.arxiv_2305_00568.dw_classABE_no_local_min`.
