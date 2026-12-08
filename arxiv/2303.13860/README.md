# Generalized Sparse Regression Codes for Short Block Lengths

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical theory, algorithms, dictionary constructions, recovery guarantees, and multi-user reductions in *"Generalized Sparse Regression Codes for Short Block Lengths"* (`arXiv:2303.13860v1`).

## Source & Attribution

- **Title**: *Generalized Sparse Regression Codes for Short Block Lengths*
- **Author(s)**: Madhusudan Kumar Sinha, Arun Pachai Kannu
- **Copyright**: Copyright © 2023 Madhusudan Kumar Sinha, Arun Pachai Kannu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.13860 (`arXiv:2303.13860v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (including [Formalization Notes](#formalization-notes)) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: Formalizes all mathematical definitions, constructions, algorithms, bounds, recovery theorems, multi-user reductions, expected codeword energy, and parameter verifications across Sections II–VI and Appendix A of `arXiv:2303.13860v1` (compiled source `bare_conf.tex`). The Section III-B root-of-unity inner-product conjecture (`\eqref{innerProdsMUB}`, line 858) is proved unconditionally for all `n ≥ 1`. Section VI Monte Carlo BLER simulation curves (comparisons against OMP, online-AMP, Golay, LDPC, Turbo, PAC, and sphere-packing bounds) are empirical plots rather than mathematical theorems; all analytical statements accompanying Section VI (offset-QPSK anti-alignment, `E_s = K`, SPA per-user bit counts, and short-code parameters) are formalized.
- **Formalization Notes**: Four mathematical discrepancies identified in compiled `arXiv:2303.13860v1` are documented with explicit Lean counterexamples and repaired statements in [Formalization Notes](#formalization-notes).

## Section-to-Module Mapping

| Paper Section / Topic | Lean Module | Key Declarations |
| --- | --- | --- |
| Sec II-A: SSE encoding & code rates | [Encoding.lean](Papers/arxiv_2303_13860/Encoding.lean) | `SubblockPartition`, `sparseVec`, `sseCodeword`, `sseBitCount`, `realChannelUses`, `sseCodeRate` |
| Sec II-B: SPA & global optimality | [Encoding.lean](Papers/arxiv_2303_13860/Encoding.lean) | `spaSize`, `spaPartition`, `continuous_logb_bound`, `spa_optimal`, `spa_optimal_sseBitCount` |
| Sec II-C: SFE vs. SSE bit count | [Encoding.lean](Papers/arxiv_2303_13860/Encoding.lean) | `sfeCodeword`, `sfeBitCount`, `prod_le_choose_sum`, `sseBitCount_le_sfeBitCount` |
| Sec II-C: SFE combinadic indexing & Table I | [CombinadicIndexing.lean](Papers/arxiv_2303_13860/CombinadicIndexing.lean) | `sfeRankEquiv`, `sfe_table_five_choose_three`, `sfeRank_explicit`, `sfeTail_eq_unrank_shift` |
| App A: Ratio bounds & `\bar{i}` search | [CombinadicIndexing.lean](Papers/arxiv_2303_13860/CombinadicIndexing.lean) | `sfeBound1_lower`, `sfeBound1_upper`, `sfeChooseRatio_centered_bounds`, `sfeBound2`, `sfeFindFirstCoord_eq` |
| Sec III: Mutual coherence formulas | [Dictionaries.lean](Papers/arxiv_2303_13860/Dictionaries.lean) | `colMutualCoherence_eq_sup_of_hasUnitNormCols`, `colMutualCoherence_real_eq_mutualCoherence` |
| Sec III-A: Gold code dictionaries | [Dictionaries.lean](Papers/arxiv_2303_13860/Dictionaries.lean) | `goldDictionary`, `goldAugmentedDictionary`, `goldDictionary_three_valued_inner`, `colMutualCoherence_goldAugmentedDictionary` |
| Sec III-B: MUB dictionaries & L858 conjecture | [Dictionaries.lean](Papers/arxiv_2303_13860/Dictionaries.lean) | `mubDictionary`, `maxMUBExcludingStd_eq_of_isPrimePow`, `mub_inner_prod_rootOfUnity_conj_proved`, `exists_fourSign_mubDictionary_two_pow`, `mub_spaPartition_bounds` |
| Sec IV-A, IV-B: MAD, Thm 1 (ML), Thm 2 | [MadDecoder.lean](Papers/arxiv_2303_13860/MadDecoder.lean) | `madMetric`, `madRun`, `mad_one_eq_ml`, `constelCoherence`, `mad_recovery`, `mad_recovery_bpsk_qpsk`, `mad_recovery_mub` |
| Sec IV-C, VI: PMAD, spark, offset-QPSK | [PmadDecoder.lean](Papers/arxiv_2303_13860/PmadDecoder.lean) | `injOn_sparse_of_two_mul_lt_sparkNat`, `pmadRun`, `pmad_norm_residual_le_mad`, `pmad_recovery`, `offsetQPSK`, `norm_add_offsetQPSK_mul_lt_two` |
| Sec V, VI: MAC/BC/IC, `E_s = K`, MUB counterexample | [MultiUserAndErrata.lean](Papers/arxiv_2303_13860/MultiUserAndErrata.lean) | `MultiUserAssignment`, `mac_mad_noiseless_recovery`, `bc_mad_noiseless_recovery`, `ic_mad_noiseless_recovery`, `expected_energy_sseCodeword_of_indep`, `spa_user_bit_bounds`, `mub_threshold_literal_counterexample` |
| Root re-export | [Papers/arxiv_2303_13860/](Papers/arxiv_2303_13860/) | Public re-export of all paper modules |

### Supporting Library Modules

- [GoldSequence.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/InformationTheory/Coding/GoldSequence.lean) — Finite-field trace Gold sequences, three-valued cross-correlations, `n ∈ {1, 2}` and `n = 4` counterexamples, and augmented-dictionary mutual coherence.
- [MutuallyUnbiasedBases.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/EquiangularTightFrame/MutuallyUnbiasedBases.lean) — Mutually unbiased bases, stacked dictionary coherence `1 / √N`, Wootters–Fields `N + 1` bound and prime-power Weyl–Heisenberg/Galois construction, power-of-two four-sign MUBs, and the root-of-unity inner-product theorem.

## Formalization Notes

All entries below are verified directly against compiled `bare_conf.tex` (`arXiv:2303.13860v1`). Minor dummy-index typographical slips (such as the summation limit `i = 1` to `K` in Section V line 1021 or `i = 1` to `K_i` in line 1027) are quietly regularized in the formalization and omitted here.

### 1. Recursive SFE unranking subproblem block size (`bare_conf.tex:796`, Section II-C)

- **Source location (`arXiv:2303.13860v1`)**: `bare_conf.tex`, line 796 (Section II-C).
- **Discrepancy**: After determining the first active column `b_0` (`i` in the text), the paper states that the problem reduces to selecting `K - 1` columns out of `L - b_0` columns with adjusted index `d - (\binom{L}{K} - \binom{L - b_0}{K})`. Because columns `0, \dots, b_0` are no longer available for the strictly increasing tail `(b_1, \dots, b_{K-1})`, the remaining block length is `L - b_0 - 1` rather than `L - b_0` (matching the counting identity `\binom{L - b_0}{K} - \binom{L - b_0 - 1}{K} = \binom{L - b_0 - 1}{K - 1}` and tail shift `+(b_0 + 1)`).
- **Lean counterexample**: `Papers.arxiv_2303_13860.sfeRecursive_literal_counterexample` in [CombinadicIndexing.lean](Papers/arxiv_2303_13860/CombinadicIndexing.lean). For `L = 5, K = 3, d = 8` (corresponding to `b = (1, 3, 4)` in Table I, so `b_0 = 1` and `d' = 2`), unranking `(L - b_0, K - 1, d') = (4, 2, 2)` yields `(0, 3)`, which neither shifts by `+1` to `(3, 4)` (`(1, 4) \neq (3, 4)`) nor shifts by `+(b_0 + 1) = +2` within `Fin 5` (`3 + 2 = 5`), whereas unranking `(L - b_0 - 1, K - 1, d') = (3, 2, 2)` produces `(1, 2)`, whose shift by `+(b_0 + 1) = +2` gives `(3, 4)`.
- **Repaired theorem**: `Papers.arxiv_2303_13860.sfeTail_eq_unrank_shift` in [CombinadicIndexing.lean](Papers/arxiv_2303_13860/CombinadicIndexing.lean) proves the exact reduction to `L - i - 1` and shift `+(i + 1)` for all `2 \le K \le L`.

### 2. Missing domain hypotheses `n \ge 3` and `4 \nmid n` for Gold code mutual coherence (`bare_conf.tex:821-831`, Section III-A)

- **Source location (`arXiv:2303.13860v1`)**: `bare_conf.tex`, lines 821–831 (`\eqref{mugold}`, Section III-A).
- **Discrepancy**: For length `N = 2^n - 1` Gold code dictionaries (`n \ge 1`, with `t(n)` defined for both odd and even `n`), Section III-A asserts three-valued cross-correlations `{-1/N, -t(n)/N, (t(n) - 2)/N}` and mutual coherence `\mu = t(n)/N` without stating the standard restrictions `n \ge 3` and `4 \nmid n`.
- **Lean counterexamples**:
  - `Papers.arxiv_2303_13860.gold_coh_gt_one_of_le_two` and `Papers.arxiv_2303_13860.not_colMutualCoherence_gold_of_le_two` in [Dictionaries.lean](Papers/arxiv_2303_13860/Dictionaries.lean): for `n \in {1, 2}`, `t(n) / (2^n - 1) > 1` (`3` and `5/3`), so no real matrix can have mutual coherence `t(n) / (2^n - 1)`.
  - `Papers.arxiv_2303_13860.gold_four_gf16_counterexample` in [Dictionaries.lean](Papers/arxiv_2303_13860/Dictionaries.lean): for `n = 4` (`N = 15`, `t(4) = 9`, `4 \mid n`), over every characteristic-2 field of size `16`, no decimation `d \in \{1, \dots, 14\}` produces three-valued cross-correlations in `{-1/15, -9/15, 7/15}` and no coprime decimation achieves mutual coherence `9/15`.
- **Repaired theorems**: `Papers.arxiv_2303_13860.goldDictionary_three_valued_inner`, `colMutualCoherence_goldDictionary`, and `colMutualCoherence_goldAugmentedDictionary` in [Dictionaries.lean](Papers/arxiv_2303_13860/Dictionaries.lean) (building on `PaperLib.InformationTheory.Coding.GoldSequence`) establish the three-valued spectrum and `\mu = t(n) / (2^n - 1)` under the explicit hypotheses `3 \le n` and `n % 4 \neq 0`.

### 3. Parenthesization of the MUB recovery threshold (`bare_conf.tex:990`, Section IV-B)

- **Source location (`arXiv:2303.13860v1`)**: `bare_conf.tex`, line 990 (Section IV-B).
- **Discrepancy**: Substituting `\mu = 1 / \sqrt{N}` into the BPSK/QPSK recovery condition `K < (1 + \mu) / (2\mu)` (`bare_conf.tex:989`) gives `K < (1 + \sqrt{N}) / 2`. Line 990 drops the outer parentheses around `1 + \sqrt{N}` and prints `K < 1 + \frac{\sqrt{N}}{2}`.
- **Lean counterexample**: `Papers.arxiv_2303_13860.mub_threshold_literal_counterexample` in [MultiUserAndErrata.lean](Papers/arxiv_2303_13860/MultiUserAndErrata.lean). Using the explicit `3`-basis `9 \times 27` complex MUB dictionary `mubNineDict` (`N = 9`, `\mu = 1/3`, unit-norm columns), sparsity `K = 2` satisfies `2 < 1 + \sqrt{9} / 2 = 2.5` while failing `2 < (1 + \sqrt{9}) / 2 = 2`. For the valid `2`-sparse BPSK signal supported at `{9, 18}`, MAD selects inactive column `0` on step 1 and fails to recover the signal or support in both SFE and SSE modes.
- **Repaired theorems**: `Papers.arxiv_2303_13860.mub_threshold_identity` and `Papers.arxiv_2303_13860.mad_recovery_mub` in [MadDecoder.lean](Papers/arxiv_2303_13860/MadDecoder.lean) prove `(1 + \mu) / (2\mu) = (1 + \sqrt{N}) / 2` and establish noiseless MAD recovery whenever `K < (1 + \sqrt{N}) / 2`.

### 4. Lower-bound numerator in `\eqref{Bound2}` (`bare_conf.tex:1249`, Appendix A)

- **Source location (`arXiv:2303.13860v1`)**: `bare_conf.tex`, line 1249 (Appendix A, `\eqref{Bound2}`).
- **Discrepancy**: The leftmost ratio in the five-term bound `\eqref{Bound2}` is printed as `\left(\frac{L - m - (L - 1)}{L - (K - 1)}\right)^K` instead of `\left(\frac{L - m - (K - 1)}{L - (K - 1)}\right)^K`. Because `L - m - (L - 1) = 1 - m`, squaring makes this quantity positive and potentially larger than `\binom{L - m}{K} / \binom{L}{K}` whenever `m \ge 2`.
- **Lean counterexample**: `Papers.arxiv_2303_13860.sfeBound2_literal_counterexample` in [CombinadicIndexing.lean](Papers/arxiv_2303_13860/CombinadicIndexing.lean). For `L = 10, K = 2, m = 8` (`m \le L - K`), `((10 - 8 - (10 - 1)) / (10 - (2 - 1)))^2 = 49 / 81`, whereas `\binom{10 - 8}{2} / \binom{10}{2} = 1 / 45 < 49 / 81`.
- **Repaired theorem**: `Papers.arxiv_2303_13860.sfeBound2` in [CombinadicIndexing.lean](Papers/arxiv_2303_13860/CombinadicIndexing.lean) proves the full five-term inequality chain with numerator `L - m - (K - 1)` for all `1 \le K \le L` and `m \le L - K + 1`.
