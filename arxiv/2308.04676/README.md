# Formalization of `arXiv:2308.04676v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Hongyang Xiao and Xiwang Cao, *"New Constructions of Mutually Orthogonal Complementary Sets and Z-Complementary Code Sets Based on Extended Boolean Functions"* (`arXiv:2308.04676v1`), proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *New Constructions of Mutually Orthogonal Complementary Sets and Z-Complementary Code Sets Based on Extended Boolean Functions*
- **Author(s)**: Hongyang Xiao, Xiwang Cao
- **Copyright**: Copyright © 2023 Hongyang Xiao, Xiwang Cao (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.04676 (`arXiv:2308.04676v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Module Map

- **Axiomatic scope**: Every declaration in `Papers.arxiv_2308_04676` depends only on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero additional axioms or open-conjecture hypotheses. Sections 5 and 6 of `arXiv:2308.04676v1` consist solely of literature-comparison summary tables (Tables 1 and 2) and concluding remarks with no additional definitions, lemmas, or theorems.
- **Paper modules (`Papers/arxiv_2308_04676/` & `Papers/arxiv_2308_04676/`)**:
  - `Papers/arxiv_2308_04676/`: top-level umbrella exporting all thirteen modules below.
  - `Papers/arxiv_2308_04676/SequenceCorrelation.lean`: Section 2 $q$-ary complex phase character (`phaseChar`), aperiodic cross-correlation and auto-correlation (`aperiodicCrossCorr`, `aperiodicAutoCorr`), block-concatenated correlation decomposition (`aperiodicCrossCorr_blockConcat`), sequence-set correlations (`setCrossCorr`, `setAutoCorr`), and Golay complementary set, MOCS, CCC, and ZCCS predicates (`IsGolayComplementarySet`, `IsMOCS`, `IsCCC`, `IsZCCS`).
  - `Papers/arxiv_2308_04676/SequenceBounds.lean`: Section 2 Suehiro–Hatori MOCS bound (`mocs_card_le`), general ZCCS shift-embedding bound (`zccs_card_mul_le`, `zccs_card_le_div_add`) and divisibility specializations, and the senary $(3, 2, 3, 2)$-ZCCS counterexample (`zccsWitnessThreeTwoThreeTwo`).
  - `Papers/arxiv_2308_04676/ExtendedBoolean.lean`: base-$q$ digit extraction and evaluation (`qDigit`, `qDigits`, `qEval`), modular digit shifting (`qShiftDigit`), and truncated extended Boolean function sequences (`ExtendedBooleanFun`, `ebfSeq`).
  - `Papers/arxiv_2308_04676/Preliminaries.lean`: Section 2 set-size upper bounds (**Lemma 2.4** and repaired **Lemma 2.5** with counterexample `not_zccs_floor_bound`), shared binary/character involution helpers, and Section 3 block-shift and digit-support lemmas (**Lemmas 3.2 and 3.3**).
  - `Papers/arxiv_2308_04676/QuadEBF.lean`: Section 3 partitioned quadratic generalized Boolean function difference identity (**Lemma 3.4**) and linear extended Boolean function phase-cancellation lemma (**Lemma 3.5**).
  - `Papers/arxiv_2308_04676/ChenLength.lean` & `Papers/arxiv_2308_04676/ChenGCS.lean`: Section 3 Chen flexible-length Golay complementary set construction over even alphabets (**Lemma 3.1**).
  - `Papers/arxiv_2308_04676/MOCSDiff.lean` & `Papers/arxiv_2308_04676/MOCS.lean`: Section 3 direct construction of $(q^{d'}, q^{v+d}, L)$-MOCSs with flexible lengths (**Theorem 3.6**), binary non-power-of-two specialization (**Remark 3.7**), and ternary $(3, 27, 108)$-MOCS (**Example 3.8**).
  - `Papers/arxiv_2308_04676/CCCDiff.lean` & `Papers/arxiv_2308_04676/CCC.lean`: Section 4 direct construction of $(q^d, q^d, q^m)$-CCCs (**Theorem 4.1**).
  - `Papers/arxiv_2308_04676/ZCCS.lean`: Section 4 direct construction of optimal $(q^{v+d}, q^d, q^m, q^{m-v})$-ZCCSs (**Theorem 4.2**), optimality verification, and $v = 0$ reduction to Theorem 4.1 (**Remark 4.3**).
  - `Papers/arxiv_2308_04676/ZCCSExample.lean`: Section 4 quaternary $(16, 4, 64, 16)$-ZCCS (**Example 4.4**), correlation profiles for Figures 1 and 2 (`example_4_4_fig1_autoCorr`, `example_4_4_crossCorr_F3_F10`, `example_4_4_fig1_crossCorr_F3_F10`), and verification of the printed parameter and matrix-entry discrepancies (`printedF3`, `printedF10`, `example_4_4_literal_discrepancy`, `example_4_4_printed_matrix_mismatch`).

## Paper-to-Lean Correspondence

| Paper Item (`arXiv:2308.04676v1`) | Lean Declaration | Module |
| :--- | :--- | :--- |
| Definition 2.1 (GCS) | `IsGolayComplementarySet` | `Papers/arxiv_2308_04676/SequenceCorrelation.lean` |
| Definition 2.2 (MOCS) | `IsMOCS` | `Papers/arxiv_2308_04676/SequenceCorrelation.lean` |
| Definition 2.3 (ZCCS) | `IsZCCS` | `Papers/arxiv_2308_04676/SequenceCorrelation.lean` |
| Lemma 2.4 (MOCS bound & CCC) | `mocs_upper_bound`, `mocs_eq_ccc_iff` | `Papers/arxiv_2308_04676/Preliminaries.lean` |
| Lemma 2.5 (ZCCS bound & repair) | `IsOptimalZCCS`, `not_zccs_floor_bound`, `zccs_shift_upper_bound`, `zccs_div_add_upper_bound` | `Papers/arxiv_2308_04676/Preliminaries.lean` |
| Lemma 3.1 (Chen's GCS) | `chenGCS`, `chenLength_le_pow`, `chen_even_q_gcs` | `Papers/arxiv_2308_04676/ChenLength.lean`, `ChenGCS.lean` |
| Lemma 3.2 (Block shift invariance) | `shift_mem_block` | `Papers/arxiv_2308_04676/Preliminaries.lean` |
| Lemma 3.3 (Digits above block) | `digit_eq_zero_above_block` | `Papers/arxiv_2308_04676/Preliminaries.lean` |
| Lemma 3.4 (Quadratic GBF diff) | `cyQuadGBF`, `partitioned_quadratic_diff` | `Papers/arxiv_2308_04676/QuadEBF.lean` |
| Lemma 3.5 (Linear EBF balance) | `linear_ebf_balanced` | `Papers/arxiv_2308_04676/QuadEBF.lean` |
| Theorem 3.6 (Flexible-length MOCS) | `mocsCodeSet`, `pow_lt_mocsLength`, `mocsLength_lt_pow`, `theorem_3_6_mocs` | `Papers/arxiv_2308_04676/MOCSDiff.lean`, `MOCS.lean` |
| Remark 3.7 (Binary $2^{m-1}+2^u$ MOCS) | `remark_3_7_binary_length`, `remark_3_7_binary_mocs` | `Papers/arxiv_2308_04676/MOCS.lean` |
| Example 3.8 ($(3,27,108)$-MOCS) | `example38MOCS`, `example_3_8_mocs` | `Papers/arxiv_2308_04676/MOCS.lean` |
| Theorem 4.1 (EBF CCC construction) | `cccCodeSet`, `theorem_4_1_ccc` | `Papers/arxiv_2308_04676/CCCDiff.lean`, `CCC.lean` |
| Theorem 4.2 (Optimal EBF ZCCS) | `zccsCodeSet`, `theorem_4_2_zccs` | `Papers/arxiv_2308_04676/ZCCS.lean` |
| Remark 4.3 (Optimality & $v=0$ case) | `remark_4_3_optimal_zccs`, `remark_4_3_v_zero_reduces_to_4_1` | `Papers/arxiv_2308_04676/ZCCS.lean` |
| Example 4.4 & Figures 1–2 | `example44Family`, `example44Fig1Family`, `printedF3`, `printedF10`, `example_4_4_isOptimalZCCS`, `example_4_4_crossCorr_F3_F10`, `example_4_4_fig1_crossCorr_F3_F10`, `example_4_4_fig1_autoCorr`, `example_4_4_literal_discrepancy`, `example_4_4_printed_matrix_mismatch` | `Papers/arxiv_2308_04676/ZCCSExample.lean` |

## Formalization Notes

Two minor boundary and typographical discrepancies in `arXiv:2308.04676v1` (the non-divisible $Z \nmid L$ boundary case of Lemma 2.5 and printed parameter/matrix-entry discrepancies in Example 4.4 vs. Figure 1) are documented with machine-checked counterexamples and repaired statements in [Formalization Notes](#formalization-notes).

This note documents two minor boundary and typographical discrepancies encountered in the compiled LaTeX source (`cc.tex`, version `arXiv:2308.04676v1`) during Lean 4 formalization, together with their machine-checked counterexamples and corrected statements.

### 1. Non-Divisibility Boundary Case in Lemma 2.5 (`\label{15}`, `cc.tex` lines 149–152)

- **Source statement (`arXiv:2308.04676v1`, Lemma 2.5)**: For any $(M, N, L, Z)$-ZCCS, the paper states (citing Feng, Fan, and Zhou, *Wirel. Pers. Commun.* 72(2), 1475–1488 (2013))
  $$M \le N \left\lfloor \frac{L}{Z} \right\rfloor$$
  without assuming $Z \mid L$.
- **Discrepancy**: While the Section 4 constructions (Theorem 4.2 and Remark 4.3) satisfy $Z = q^{m-v} \mid q^m = L$ and achieve $M = q^{v+d} = N (L / Z)$, and while $M \le N \lfloor L / Z \rfloor$ holds unconditionally when $Z = L$, $Z = 1$, $N = 1$ with $Z \mid L$, or $Z = 2$ with $2 \mid L$, the unrestricted floor bound fails for general aperiodic ZCCSs when $Z \nmid L$. Specifically, for $(q, M, N, L, Z) = (6, 3, 2, 3, 2)$, the three sequence pairs over $\mathbb{Z}/6\mathbb{Z}$
  $$\begin{aligned}
    \mathcal{S}_0 &= \{(0, 0, 0),\; (0, 3, 0)\}, \\
    \mathcal{S}_1 &= \{(0, 4, 2),\; (0, 1, 2)\}, \\
    \mathcal{S}_2 &= \{(0, 2, 4),\; (0, 5, 4)\}
  \end{aligned}$$
  form an aperiodic $(3, 2, 3, 2)$-ZCCS: at shift $\tau = 0$, $R_{\mathcal{S}_i, \mathcal{S}_j}(0) = 6 \delta_{ij}$ because $1 + \zeta_6^2 + \zeta_6^4 = 0$, and at shifts $|\tau| = 1 < Z$, the second sequence in each pair flips the middle symbol by $+3 \pmod 6$ ($\zeta_6^3 = -1$), canceling the shift-$1$ correlation identically for all $i, j \in \{0, 1, 2\}$. Yet $M = 3 > 2 = 2 \lfloor 3 / 2 \rfloor = N \lfloor L / Z \rfloor$.
- **Formalization resolution**:
  - `Papers.arxiv_2308_04676.not_zccs_floor_bound` (in `Papers/arxiv_2308_04676/Preliminaries.lean`, backed by `Papers.arxiv_2308_04676.zccsWitnessThreeTwoThreeTwo`, `Papers.arxiv_2308_04676.isZCCS_zccsWitnessThreeTwoThreeTwo`, and `Papers.arxiv_2308_04676.not_le_mul_div_zccsWitnessThreeTwoThreeTwo` in `Papers/arxiv_2308_04676/SequenceBounds.lean`) disproves the unrestricted inequality $M \le N \lfloor L / Z \rfloor$ on genuine canonical ZCCS carriers.
  - `Papers.arxiv_2308_04676.zccs_shift_upper_bound` and `Papers.arxiv_2308_04676.zccs_div_add_upper_bound` prove the unconditional shift-embedding upper bound $M Z \le N (L + Z - 1)$ (equivalently $M \le \lfloor N (L + Z - 1) / Z \rfloor$) for all $N \ge 1$ and $1 \le Z \le L$, together with the exact specializations `zccs_upper_bound_of_eq` ($Z = L \implies M \le N$), `zccs_upper_bound_of_one` ($Z = 1 \implies M \le N L$), `zccs_upper_bound_of_subcarrier_one` ($N = 1,\; Z \mid L \implies M \le L / Z$), and `zccs_upper_bound_of_two_dvd` ($Z = 2,\; 2 \mid L \implies M \le N (L / 2)$).
  - `Papers.arxiv_2308_04676.IsOptimalZCCS` records the optimality equality $M = N \lfloor L / Z \rfloor$, and `Papers.arxiv_2308_04676.remark_4_3_optimal_zccs` verifies that Theorem 4.2 achieves it.

### 2. Parameter and Printed Matrix Discrepancies in Example 4.4 (`\label{7}`, `cc.tex` lines 411–456 & Figures 1–2)

- **Source statement (`arXiv:2308.04676v1`, Example 4.4, `Figure1.png`, `Figure2.png`)**: Example 4.4 instantiates Theorem 4.2 with $q = 4$, $m = 3$, $v = 1$, $d = 1$, $m_1 = 2$, $(\pi_1(1), \pi_1(2)) = (2, 1)$, $a_{1,1} = b = 1$, $h_0 = 1$, $(h_{1,1}, h_{2,1}, h_{3,1}) = (1, 2, 2)$, $(h_{1,2}, h_{2,2}, h_{3,2}) = (3, 1, 0)$, and $(h_{1,3}, h_{2,3}, h_{3,3}) = (2, 1, 3)$, displays explicit $4 \times 64$ sequence matrices for $\mathcal{F}^3$ and $\mathcal{F}^{10}$, plots the signed real auto-correlation $R_{\mathcal{F}^3}(\tau)$ in Figure 1 (`Figure1.png`), and plots the cross-correlation $R_{\mathcal{F}^3, \mathcal{F}^{10}}(\tau)$ in Figure 2 (`Figure2.png`).
- **Discrepancies**:
  1. **Coefficients $(h_{3,1}, h_{3,2}, h_{3,3})$ vs. Figure 1**: Under the printed prose tuple $(h_{3,1}, h_{3,2}, h_{3,3}) = (2, 0, 3)$, the high-variable polynomial $2 x_3 + 0 x_3^2 + 3 x_3^3 \pmod 4$ evaluates to block offsets $(0, 1, 0, 3)$ for $x_3 \in \{0, 1, 2, 3\}$, yielding purely imaginary out-of-zone auto-correlations $R_{\mathcal{F}^3}(16) = R_{\mathcal{F}^3}(48) = 64 i$. By contrast, Figure 1 (`Figure1.png`) plots real signed values $R_{\mathcal{F}^3}(0) = 256$, $R_{\mathcal{F}^3}(\pm 16) = 64$, $R_{\mathcal{F}^3}(\pm 48) = -64$, and $0$ at all remaining shifts $|\tau| < 64$, which corresponds to block offsets $(0, 0, 0, 2)$ produced by $(h_{3,1}, h_{3,2}, h_{3,3}) = (2, 1, 1)$.
  2. **Printed $4 \times 64$ matrices for $\mathcal{F}^3$ and $\mathcal{F}^{10}$ (`cc.tex` lines 417–423, 430–436)**: Both displayed $4 \times 64$ matrices in `cc.tex` differ systematically from the prose formula over $\mathbb{Z}/4\mathbb{Z}$ in two ways:
     - All four 16-entry $x_3$-blocks have block offsets $(0, 0, 0, 0)$ in printed $\mathcal{F}^3$ and $(0, 2, 0, 2)$ in printed $\mathcal{F}^{10}$, corresponding to $h_3(x_3) \equiv 0 \pmod 4$ (e.g. $(h_{3,1}, h_{3,2}, h_{3,3}) = (0, 0, 0)$) rather than $(2, 0, 3)$ or $(2, 1, 1)$. In particular, because printed $\mathcal{F}^3$ repeats the same 16-entry $4 \times 16$ block four times with constant block offsets (verified by the 16-periodicity clause of `Papers.arxiv_2308_04676.example_4_4_printed_matrix_mismatch`), overlapping blocks correlate constructively at block-shift lags $\tau = \pm 16 k$ ($k \in \{1, 2, 3\}$), yielding $(4 - k) \cdot 64$ (i.e., $R_{\mathcal{F}^3_{\mathrm{print}}}(\pm 16) = 192$, $R_{\mathcal{F}^3_{\mathrm{print}}}(\pm 32) = 128$, and $R_{\mathcal{F}^3_{\mathrm{print}}}(\pm 48) = 64$), matching neither the $(2, 0, 3)$ formula nor Figure 1.
     - Even relative to $h_3 = (0, 0, 0)$, **all 64** entries with $x_2 = 2$ (0-indexed column positions $i \bmod 16 \in \{8, 9, 10, 11\}$ across all 4 rows and all 4 blocks) in **both** printed $\mathcal{F}^3$ and printed $\mathcal{F}^{10}$ are shifted by $+2 \pmod 4$ (matching $(h_{2,1}, h_{2,2}, h_{2,3}) \in \{(1, 1, 2), (3, 1, 0)\}$ instead of $(2, 1, 1)$).
     Consequently, `example44Family` (`h3 = (2, 0, 3)`) differs from the printed matrices $\mathcal{F}^3$ and $\mathcal{F}^{10}$ in **160 of 256** entries each (16/64 in blocks 0 and 2, and all 64/64 in blocks 1 and 3), while `example44Fig1Family` (`h3 = (2, 1, 1)`) differs in **96 of 256** entries each (16/64 in blocks 0, 1, and 2, and 48/64 in block 3); for instance, at $(n, i) = (0, 8)$, both `example44Family` and `example44Fig1Family` evaluate to `1` while the printed $\mathcal{F}^3$ matrix has `3`.
- **Formalization resolution**:
  - Both parameterizations satisfy all hypotheses of Theorem 4.2 and yield optimal quaternary $(16, 4, 64, 16)$-ZCCSs: `Papers.arxiv_2308_04676.example44Family` models the literal $(2, 0, 3)$ coefficients, `Papers.arxiv_2308_04676.example44Fig1Family` models the Figure 1 $(2, 1, 1)$ coefficients, and `Papers.arxiv_2308_04676.example_4_4_isOptimalZCCS` proves `IsOptimalZCCS 4 16 4 64 16` for **both** `example44Family` and `example44Fig1Family`.
  - `Papers.arxiv_2308_04676.example_4_4_crossCorr_F3_F10` (for `example44Family`) and `Papers.arxiv_2308_04676.example_4_4_fig1_crossCorr_F3_F10` (for `example44Fig1Family`) verify Figure 2 (`Figure2.png`) for both parameterizations: $R_{\mathcal{F}^3, \mathcal{F}^{10}}(\tau) = 0$ identically across all shifts $|\tau| < 64$.
  - `Papers.arxiv_2308_04676.example_4_4_fig1_autoCorr` verifies the exact Figure 1 (`Figure1.png`) auto-correlation profile for `example44Fig1Family 3`.
  - `Papers.arxiv_2308_04676.example_4_4_literal_discrepancy` proves the out-of-zone auto-correlation values $R_{\mathcal{F}^3}(16) = R_{\mathcal{F}^3}(48) = 64 i$ (and non-equality to $64$ and $-64$, respectively) for `example44Family 3`, together with the $(0, 8)$ point discrepancy (`example44Family 3 0 8 = 1`, `example44Fig1Family 3 0 8 = 1`, `printedF3 0 8 = 3`).
  - `Papers.arxiv_2308_04676.example_4_4_printed_matrix_mismatch` proves the block-offset periodicity ($(0, 0, 0, 0)$ for `printedF3` and $(0, 2, 0, 2)$ for `printedF10`), the initial-block $+2 \pmod 4$ shift on $x_2 = 2$ (`qDigit 4 r.val 1 = 2`), and the exact $160/256$ (for `example44Family`) and $96/256$ (for `example44Fig1Family`) entry-mismatch counts against `printedF3` and `printedF10`.
