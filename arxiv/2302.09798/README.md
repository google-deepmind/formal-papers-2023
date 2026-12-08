# Reconstruction of Sequences Distorted by Two Insertions

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the paper *Reconstruction of Sequences Distorted by Two Insertions* (`arXiv:2302.09798`, IEEE Transactions on Information Theory, 2023) by Zuo Ye, Xin Liu, Xiande Zhang, and Gennian Ge.

## Source & Attribution

- **Title**: *Reconstruction of Sequences Distorted by Two Insertions*
- **Author(s)**: Zuo Ye, Xin Liu, Xiande Zhang, Gennian Ge
- **Copyright**: Copyright © 2023 Zuo Ye, Xin Liu, Xiande Zhang, Gennian Ge (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.09798v1 (`arXiv:2302.09798v1`); DOI: https://doi.org/10.1109/tit.2023.3260872; IEEE Transactions on Information Theory
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled definitions, constructions, lemmas, propositions, theorems, corollaries, examples, remarks, Table 1 (`tb_comparison`), and Appendices A, B, E, and F of `RC_2insertion.tex` (up to `\end{document}`, excluding `%`-commented draft Appendices C–D and the open future-research questions in Section 6) are formalized and proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external `megatheorem` axioms.

Two minor local statement discrepancies in the compiled source are formally refuted under standard Lean axioms and repaired in full so all downstream results hold unconditionally; see `## Formalization Notes` below.

## Formalization Notes

During formalization of Zuo Ye, Xin Liu, Xiande Zhang, and Gennian Ge, *Reconstruction of Sequences Distorted by Two Insertions* (`arXiv:2302.09798`, DOI: `10.1109/tit.2023.3260872`), two minor local statement discrepancies in `RC_2insertion.tex` were identified, refuted by explicit counterexamples under standard Lean axioms, and sharply repaired so that all downstream theorems hold unconditionally:

### 1. Parity obstruction in the `(n, n + 5)` code parameter choice (`RC_2insertion.tex:848`)

* **Compiled source claim (`RC_2insertion.tex:848`)**: For the `(n, n + 5; B^{I(2)})`-reconstruction code `\mathcal{C}_2(n; c, d)` (`np5Code`), the text states: *"Furthermore, if we set $2P = 3\lceil \log_2(n)\rceil + 9$, then $\mathcal{C}_2(n;c,d)$ has redundancy at most $\log_2(P+1)+2$ for some choice of $c$ and $d$."*
* **Discrepancy**: Whenever `⌈log₂ n⌉` is even (for instance, `n = 4`, where `⌈log₂ 4⌉ = 2`), the right-hand side `3 * ⌈log₂ n⌉ + 9` is odd, so no integer `P` satisfies `2 * P = 3 * ⌈log₂ n⌉ + 9`.
* **Formal disproofs (under standard Lean axioms, in `Papers/arxiv_2302_09798/CodeNp4.lean`)**:
  * `Papers.arxiv_2302_09798.erratum_np5_two_mul_P_eq_three_clog_add_nine_false`: exhibits `n = 4` (`4 ≤ n`, `Even (Nat.clog 2 4)`) and proves `¬ ∃ P : ℕ, 2 * P = 3 * Nat.clog 2 4 + 9`.
  * `Papers.arxiv_2302_09798.np5_two_mul_P_eq_three_clog_add_nine_false_of_even`: general parity obstruction whenever `Even (Nat.clog 2 n)`.
* **Sharp repair**: Replacing `2 * P = 3 * ⌈log₂ n⌉ + 9` by `P = (3 * Nat.clog 2 n + 10) / 2` (i.e., `⌈(3 * ⌈log₂ n⌉ + 9) / 2⌉`) restores integer solvability for every `n ≥ 4`, satisfies `4 ≤ P` and `Nat.clog 2 n + 3 ≤ 2 * P / 3`, and yields the full pigeonhole cardinality and redundancy bound in `Papers.arxiv_2302_09798.np5Code_redundancy_repaired` (paired with the concrete joint non-vacuity witness `Papers.arxiv_2302_09798.np4Code_np5Code_witness`).

### 2. Weight-vector index in the Section 5 segment syndrome `h_k(x)` (`RC_2insertion.tex:1009, 1013`)

* **Compiled source claim (`RC_2insertion.tex:878, 1009, 1013`)**: Equation `eq:fh` (`L878`) defines the second Sima–Raviv–Bruck syndrome component using the second-order weight vector `\bm{m}^{(1)}` (`TauCeti.vtSyndrome 2`):
  $$h(\bm{x}) = \bigl(wt_H(\mathbbm{1}_{01}(\bm{x})) \bmod 3,\; \mathbbm{1}_{01}(\bm{x}) \cdot \bm{m}^{(1)} \bmod 2n\bigr).$$
  At `L1009`, however, the segment parity check is written with `\bm{m}^{(0)}` (`TauCeti.vtSyndrome 1`):
  $$h_k(\bm{x}) = \bigl(wt_H(\mathbbm{1}^{(k)}_{01}(\bm{x})) \bmod 3,\; \mathbbm{1}^{(k)}_{01}(\bm{x}) \cdot \bm{m}^{(0)} \bmod 4m\bigr),$$
  and `L1013` states that for `\bm{z} = \bm{x}[km+1:km+2m]`, *"it is easy to see that $f_k(\bm{x})=f(\bm{z})$ and $h_k(\bm{x})=h(\bm{z})$."*
* **Discrepancy**: With `\bm{m}^{(0)}` in place of `\bm{m}^{(1)}`, `h_k(x)` does not equal `h(x[km+1 : km+2m])` even on `R(n, 3, P)` codewords in the construction regime `m = 7P + 1 < n`, `m ∣ n`, and replacing `\bm{m}^{(1)}` by `\bm{m}^{(0)}` in `h` destroys two-deletion uniqueness.
* **Formal disproofs (under standard Lean axioms, in `Papers/arxiv_2302_09798/CodeN5.lean`)**:
  * `Papers.arxiv_2302_09798.erratum_hBlockLiteral_ne_simaH`: exhibits the concrete codeword `patternSixWord 44 ∈ R(44, 3, 3)` (`P = 3`, `m = 7 * 3 + 1 = 22 < 44`, `22 ∣ 44`), for which `(hBlockLiteral 22 0 x).2.val = 59 ≠ 9 = (InformationTheory.simaH 44 (segSubword 22 0 x)).2.val`, refuting `h_k(x) = h(x[km+1 : km+2m])` at `L1013`.
  * `Papers.arxiv_2302_09798.erratum_simaH_literal_not_deletion_code`: exhibits distinct binary words `x = ![0, 0, 1, 0, 1, 1]` and `y = ![0, 1, 1, 0, 0, 1]` sharing `(simaF 6, hammingNorm (adjTransitionInd 0 1 ·) mod 3, vtSyndrome 1 (adjTransitionInd 0 1 ·) mod 12)`, with common `2`-deletion `[0, 0, 0, 1]` and `6` common `2`-insertions.
* **Sharp repair**: Defining `hBlockRepaired` (`Papers/arxiv_2302_09798/Defs.lean`) with `\bm{m}^{(1)}` (`TauCeti.vtSyndrome 2`) restores exact agreement with `InformationTheory.simaH (2 * m)` (`Papers.arxiv_2302_09798.segSubword_syndrome_eq_repaired`), enabling complete proofs of Theorem 5.2 (`thm_construction4`), the `N = 6` remark (`L1050–1052`), Remark 5.2 (`rmk_extension`, `L1053–1055`), the Section 5 summary theorem (`L1064–1077`), and Table 1 (`tb_comparison`) in `CodeN5.lean` and `Summary.lean` (with joint non-vacuity verified in `n5Code_nonempty_witness`).

## Module Overview

### `Papers/arxiv_2302_09798` Modules

| Module | Source Coverage |
| :--- | :--- |
| [`Papers/arxiv_2302_09798/`](Papers/arxiv_2302_09798/) | Public umbrella exporting all paper modules. |
| [`Defs.lean`](Papers/arxiv_2302_09798/Defs.lean) | Section 2 binary sequence/set operations, Section 3 `TypeBConfusable`, `invCount`, `hammingWeight`, `vtSum`, Section 4 (`rsvCondition`, `tableC1Pred`, `np4Code`, `np5Code`), and Section 5 (`fBlock`, `hBlockLiteral`, `hBlockRepaired`, `n5Code`, `n5CodeExt`). |
| [`BallAPI.lean`](Papers/arxiv_2302_09798/BallAPI.lean) | Insertion-ball prefix/suffix/reversal decomposition API, Equations `(1)` (`Nl=0`), `(2)` (`Nl=1`), `(3)` (`comN`), `(5)` (`eq_VTcode`), Theorem 2.1 (`thm_1inser`), and Example `L212`. |
| [`Confusability.lean`](Papers/arxiv_2302_09798/Confusability.lean) | Section 3 Type-A/Type-B confusability characterizations (Lemma 3.1 `lem_typA`, Proposition 3.1 `prop_summary`, Example 3.1 `examp_typAtypB`, Lemma 3.2 `lem_typB`, Corollary 3.1 `cor_summary`) and Lemma 3.3 (`lem_basecase2`). |
| [`TwoBalls.lean`](Papers/arxiv_2302_09798/TwoBalls.lean) | Section 3 two-ball trichotomy Lemma 3.4 (`lem_max2`), single/two-insertion code equivalences Corollary 3.2 (`cor_n5`), inclusion hierarchy Figure 3 (`fig_inclusionrelationship`), and Proposition 3.2 (`prop_summary1`). |
| [`GeneralInsertions.lean`](Papers/arxiv_2302_09798/GeneralInsertions.lean) | Section 6 and Appendix F general `t`-insertion bounds (Appendix F base case `lem_basecase1`, Lemma 6.1 `thm_tinsertion`, and `(n, 2; B^{I(1)})` corollaries `L1092–1093`). |
| [`ClassificationAppB.lean`](Papers/arxiv_2302_09798/ClassificationAppB.lean) | Appendix B (`appendix2`) proof of Case (ii) of Theorem 4.1 (`thm_classification1`, Table 2 `tb_thmC1`). |
| [`Classification.lean`](Papers/arxiv_2302_09798/Classification.lean) | Section 4 and Appendix A (`appendix1`) reduction Lemma 4.1 (`lem_reduced`) and full structural classification Theorem 4.1 (`thm_classification1`). |
| [`CodeNp4.lean`](Papers/arxiv_2302_09798/CodeNp4.lean) | Section 4 Equation `eq_inv`, Lemma 4.2 (`lem_zq`), Theorem 4.2 (`thm_construction1`, `N = n + 4`), `np5Code` (`N = n + 5`), formalization note #1 (`L848`) with sharp repair, and joint non-vacuity witness. |
| [`CodeN5Parts.lean`](Papers/arxiv_2302_09798/CodeN5Parts.lean) | Section 5 window reduction `eq:I2`, partition `eq_S`, Appendix E Claims 1–7 (`clm_part1`–`clm_part7`), Lemma 5.1 (`lem_part1`), Lemma 5.2 (`lem_part2`), and `7P + 1` / `5P + 1` window bounds. |
| [`CodeN5.lean`](Papers/arxiv_2302_09798/CodeN5.lean) | Section 5 Theorem 5.1 (`lem_2deletioncode`), formalization note #2 (`L1009`/`L1013`) with sharp repair, Theorem 5.2 (`thm_construction4`, `N = 5`), `N = 6` remark, Remark 5.2 (`rmk_extension`), and joint witness. |
| [`Summary.lean`](Papers/arxiv_2302_09798/Summary.lean) | Section 5 optimal redundancy bounds for `N ∈ {5, 6}`, five-regime summary theorem (`L1064–1077`), and Table 1 (`tb_comparison`) summary. |

### Supporting `PaperLib/` Modules

* [`PaperLib/Combinatorics/Words/BoundedPeriodFree.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Words/BoundedPeriodFree.lean): bounded-period-free word sets `R(n, \ell, P)` and the Chee–Gabrys–Kiah–Yaakobi density bound `|R(n, \ell, P)| ≥ 2^{n-1}`.
* [`PaperLib/Combinatorics/Words/InversionCount.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Words/InversionCount.lean): word inversion counts and Type-A/Type-B shift inversion differences.
* [`PaperLib/InformationTheory/Coding/InsertionBall.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/InformationTheory/Coding/InsertionBall.lean): insertion/deletion balls, exact cardinalities, Type-A confusability, and Levenshtein extremal bounds `N^+(n, t)` and `N^+(n, t, \ell)`.
* [`PaperLib/InformationTheory/Coding/InsertionReconstruction.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/InformationTheory/Coding/InsertionReconstruction.lean): `(n, N; B^{I(t)})`-insertion reconstruction codes, read coverage, and optimal redundancy `ρ(n, t, N)`.
* [`PaperLib/InformationTheory/Coding/CaiInsertionCode.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/InformationTheory/Coding/CaiInsertionCode.lean): Cai–Kiah–Nguyen–Wang single-insertion `(n, 2; B^{I(1)})`-reconstruction code and `log₂ log₂ n + O(1)` redundancy.
* [`PaperLib/InformationTheory/Coding/TwoDeletionCode.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/InformationTheory/Coding/TwoDeletionCode.lean): Sima–Raviv–Bruck two-deletion/insertion code `simaF`, `simaH`, `simaRavivBruckCode`, and `7 log₂ n + O(1)` redundancy.
