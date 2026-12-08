# Bounds on Binary Niederreiter-Rosenbloom-Tsfasman LCD Codes (`arXiv:2302.02037v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Welington Santos, *Bounds on Binary Niederreiter-Rosenbloom-Tsfasman LCD codes* (`arXiv:2302.02037v1`), proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.

## Formalization Notes

The following four statement discrepancies in Welington Santos, *Bounds on Binary Niederreiter-Rosenbloom-Tsfasman LCD codes* (`arXiv:2302.02037v1`), were identified during formalization, verified via compiling Lean 4 counterexamples, and repaired in the corresponding formalized theorems:

1. **Section 3, Proposition 2(ii) (`main.tex`, line 376)**:
   - *Printed statement*: For odd $s$, $\mathrm{LCD}[1 \times s, s - 1] = 1$.
   - *Discrepancy and repair*: The proof immediately following (lines 389–410) constructs a binary $[1 \times s, s - 1, 2]$ NRT-LCD code, matching the Singleton upper bound $(1 \cdot s) - (s - 1) + 1 = 2$. Thus $\mathrm{LCD}[1 \times s, s - 1] = 2$ for all odd $s \ge 3$ (`maxNRTLCDDist_one_odd_sub_one`). At $s = 3$, `erratum1_counterexample_s3` certifies `maxNRTLCDDist 1 3 2 = 2 ≠ 1`.

2. **Section 4.1, Lemma 3, Corollary 4, Corollary 5, and Corollary 6 (`main.tex`, lines 723, 730, and 834)**:
   - *Printed statements*:
     - Lemma 3 states $\mathrm{LCD}[n \times 2, k] \le \left(\frac{5}{2^k - 1}\right) n < 2n - k + 1$ for $n > \left(\frac{2^k - 1}{2^{k+1} - 7}\right)(k - 1)$, and Corollaries 4 and 5 deduce non-existence of binary NRT-MDS $[n \times 2, k]$ NRT-LCD codes and $\mathrm{LCD}[n \times 2, k] < 2n - k + 1$ under the same threshold.
     - Corollary 6 states that there exists a binary NRT-MDS $[n \times 2, 2]$ NRT-LCD code if and only if $n = 3$.
   - *Discrepancies and repairs*:
     - In Lemma 3, solving $2^k \le \frac{d_N}{d_N - 5n/4}$ for $d_N > 5n/4$ yields $(2^k - 1) d_N \le 2^k \cdot \frac{5}{4} n = 5 \cdot 2^{k-2} n$, so the upper bound carries the factor $2^{k-2}$: $\mathrm{LCD}[n \times 2, k] \le \left(\frac{5 \cdot 2^{k-2}}{2^k - 1}\right) n$ (`maxNRTLCDDist_two_col_le_plotkin`), which is strictly less than $2n - k + 1$ whenever $k \ge 2$ and $n > \left(\frac{2^k - 1}{3 \cdot 2^{k-2} - 2}\right)(k - 1)$, repairing Lemma 3, Corollary 4 (`not_exists_nrtMDS_nrtLCD_two_col`), and Corollary 5 (`maxNRTLCDDist_two_col_lt_singleton`). For $(k, n) = (4, 4)$, `lemma3_counterexample_k4_n4` exhibits a binary $[4 \times 2, 4]$ NRT-LCD code with $d_N \ge 2 > \frac{4}{3} = \frac{5}{2^4 - 1} \cdot 4$.
     - In Corollary 6, the boundary case $n = 1$ also admits a binary NRT-MDS $[1 \times 2, 2, 1]$ NRT-LCD code, namely the full space $M_{1,2}(\mathbb{F}_2)$ (`erratum2_counterexample_n1`); for $n \ge 1$, such a code exists if and only if $n = 1$ or $n = 3$ (`exists_nrtMDS_nrtLCD_two_col_dim_two_iff`).

3. **Section 4.2, Theorem 12 (`main.tex`, line 897)**:
   - *Printed statement*: The upper parameter of the inner binomial coefficient in $B_e(e^\star)$ is written $\sum_{r=0}^{2-t} e^\star_r - \sum_{r=t+1}^{2} e^\star_r$.
   - *Discrepancy and repair*: At $t = 1$, the printed expression evaluates to $e^\star_0 + e^\star_1 - e^\star_2$ instead of $e^\star_0 + e^\star_1 - e_2$ (coming from expanding $(X_0 + X_1 + 2X_2)^{e^\star_0}(X_0 + X_1 - 2X_2)^{e^\star_1}$ at total $X_2$-degree $a + b = e_2$). With `nrtShapeCoeff2` using `eStar₀ + eStar.1 - e.2`, `nrt_macWilliams_shape_two_col` holds for all binary $[n \times 2, k]$ codes. For $n = 2$, $\mathcal{C} = \{0\}$, and $e = (1, 1)$, `erratum3_counterexample` shows that $2^0 \mathcal{A}'_{(1,1)} = 4$ matches the amended formula (`4`), whereas the printed formula evaluates to `8`.

4. **Section 4.2, Theorem 13 (`main.tex`, lines 918–920)**:
   - *Printed statement*: For any binary $[n \times 2, k]$ NRT-LCD code $\mathcal{C}$, $2^k \mathcal{A}_e \le \sum_{e^\star \in \Delta_{n,2}} \mathcal{A}_{e^\star} \left[\binom{n}{e_0, e_1, e_2} - B_e(e^\star)\right]$.
   - *Discrepancies and repairs*: Two hypotheses/factors are required: (a) $e \ne (0, 0)$ (since $0 \in \mathcal{C} \cap \mathcal{C}^{\perp_N}$, so $\mathcal{A}_{(0,0)} + \mathcal{A}'_{(0,0)} = 2 > 1$); and (b) the total number of matrices in $M_{n,2}(\mathbb{F}_2)$ of shape $e = (e_1, e_2)$ is $\binom{n}{e_0, e_1, e_2} 2^{e_2}$ (eq. (26)), retaining the $2^{e_2}$ factor from eq. (27) (`nrt_lcd_lp_bound_two_col`). On $\mathcal{C} = M_{1,2}(\mathbb{F}_2)$, `erratum4_counterexample` shows that at $e = (0, 0)$ the left-hand side is $4 > 0$, and at $e = (0, 1)$ omitting $2^{e_2}$ yields $8 > 4$.

## Source & Attribution

- **Title**: *Bounds on Binary Niederreiter-Rosenbloom-Tsfasman LCD codes*
- **Author(s)**: Welington Santos
- **Copyright**: Copyright © 2023 Welington Santos (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.02037 (`arXiv:2302.02037v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

All definitions, intermediate lemmas, propositions, theorems, corollaries, and worked examples from Sections 2–5 of `arXiv:2302.02037v1` are formalized inside `namespace Papers.arxiv_2302_02037` on canonical `Submodule F (Matrix (Fin n) (Fin s) F)` array-code carriers bridged to `TauCeti.LinearArrayCode` and `TauCeti.LinearCode`, including self-contained proofs of the external prerequisites cited in the paper (Muniz's block echelon normal form, the Rosenbloom–Tsfasman Plotkin bound, and Trinker's `s = 2` NRT MacWilliams shape identity). Four minor statement discrepancies in `arXiv:2302.02037v1` are repaired and documented with formal counterexamples in `## Formalization Notes`.

## Module Map

| Module | Paper Section | Contents |
|:--- |:--- |:--- |
| `Papers/arxiv_2302_02037/` | Umbrella | Re-exports all formalized modules for `arXiv:2302.02037v1`. |
| `Papers/arxiv_2302_02037/Basic.lean` | Section 2 | NRT weight and metric (`rowNrtWeight`, `nrtWeight`, `nrtDist`), minimum NRT distance (`nrtMinDist`), Singleton bound (`nrtSingletonBound`), NRT-MDS codes (`IsNRTMDS`), NRT inner product and dual (`nrtInner`, `nrtDual`), NRT-LCD codes (`IsNRTLCD`), matrix flip/dagger operations (`flipMatrix`, `circMatrix`, `orderedFlip`, `daggerMatrix`), Lemma 1 (`isUnit_mul_daggerMatrix_iff`), Examples 1–3, and `LCD[n × s, k]` (`maxNRTLCDDist`). |
| `Papers/arxiv_2302_02037/OneRowBounds.lean` | Section 3 | Ozen–Siap standard-form generator matrices (`IsStandardFormGen`, `exists_standardFormGen`), Lemma 2 (`le_maxNRTLCDDist_add_two`), Proposition 2 (`maxNRTLCDDist_one_odd_one`, `maxNRTLCDDist_one_odd_sub_one`), Theorem 3 & Corollary 1 (`not_exists_nrtLCD_one_even_one`, `not_exists_nrtLCD_one_even_sub_one`), Theorem 4 & Corollary 2 (`exists_nrtMDS_nrtLCD_one_two`, `maxNRTLCDDist_one_two`, `maxNRTLCDDist_one_sub_two`), Theorem 5 (`not_exists_nrtMDS_nrtLCD_one_even_three`), Theorem 6 & Corollary 3 (`exists_nrtMDS_nrtLCD_one_odd_three`, `maxNRTLCDDist_one_odd_three`, `maxNRTLCDDist_one_odd_sub_three`), Theorem 7 (`exists_nrtMDS_nrtLCD_one_even_k`, `maxNRTLCDDist_one_even_k`), and Theorem 8 (`exists_nrtMDS_nrtLCD_one_odd_s_odd_k`, `maxNRTLCDDist_one_odd_s_odd_k`). |
| `Papers/arxiv_2302_02037/TwoColumnBounds.lean` | Section 2 (Theorem 1) | NRT metric equivalence (`IsNRTEquiv`) and Muniz's block echelon normal form (`IsBlockEchelonForm`, `alves_block_echelon_form`). |
| `Papers/arxiv_2302_02037/TwoColumnPlotkinBounds.lean` | Section 4.1 | Theorem 9 (Rosenbloom–Tsfasman Plotkin bound: `nrtPlotkinDeltaCrit`, `nrt_plotkin_bound`), Lemma 3 & Corollaries 4–5 (`maxNRTLCDDist_two_col_le_plotkin`, `maxNRTLCDDist_two_col_lt_singleton`, `not_exists_nrtMDS_nrtLCD_two_col`), Theorem 10 (`maxNRTLCDDist_two_two_two`, `maxNRTLCDDist_three_two_two`), Corollary 6 (`exists_nrtMDS_nrtLCD_two_col_dim_two_iff`), and Theorem 11 (`n_le_maxNRTLCDDist_two_col_dim_two`). |
| `Papers/arxiv_2302_02037/MacWilliamsAndConstructions.lean` | Sections 4.2 & 5 | Shape enumerator (`nrtShape2`, `shapeDist2`, `shapeEnumerator2`), Theorem 12 (Trinker's `s = 2` MacWilliams shape identity: `nrtShapeCoeff2`, `nrt_macWilliams_shape_two_col`), Theorem 13 LP bound (`nrt_lcd_lp_bound_two_col`), Theorem 14 (`extendGen1`, `construction1_isNRTLCD`), and Theorem 15 (`repeatBlockGen`, `construction2_isNRTLCD`). |
