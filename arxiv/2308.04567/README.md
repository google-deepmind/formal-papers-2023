# Binomial Fibonacci Sums from Chebyshev Polynomials

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors:** Kunle Adegoke, Robert Frontczak, Taras Goy
- **Source:** [`arXiv:2308.04567v1`](https://arxiv.org/abs/2308.04567) (`math.CO`, submitted 2023-08-04)
- **Lean 4 Namespace:** `Papers.arxiv_2308_04567`
- **Umbrella Module:** `Papers/arxiv_2308_04567/`

This project formalizes all five sections (27 numbered theorems, 7 lemmas, 2 corollaries, 1 remark, 11 examples, and accompanying displayed identities) of Adegoke, Frontczak, and Goy's paper *Binomial Fibonacci sums from Chebyshev polynomials* (`main.tex`, `arXiv:2308.04567v1`) in Lean 4 using canonical carriers from Mathlib (`Polynomial.Chebyshev.T`, `Polynomial.Chebyshev.U`, `Int.fib`, `Real.goldenRatio`, `Real.goldenConj`, `Real.cosh`, `Real.artanh`, `ProbabilityTheory.beta`) and `PaperLib` (`PaperLib.Algebra.GirardWaring.Basic`, `PaperLib.Data.Int.Lucas`).

All proofs compile without `sorry` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). In particular, all cited Chu–Guo alternating binomial-quotient identities in Section 5 (`Proposition 5` and the `m = 1, 2, 3, 4` evaluations) are proved directly in Lean via Euler's beta integral and polynomial integration by parts, and all domain guards and 12 localized typographical or domain discrepancies in the source preprint are documented collegially in [`## Formalization Notes`](#formalization-notes) with both sharp repairs and explicit Lean counterexamples.

## Module Overview

| Module | Source Scope | Content |
| :--- | :--- | :--- |
| `Papers.arxiv_2308_04567.Prelims` | Section 1 | Bilateral Binet formulas (`ℝ`, `ℂ`), Chebyshev `T_n`/`U_n` polynomial/Binet/hyperbolic identities (Eqs. (1)–(6)), Girard–Waring bridges, quadratic denominator lemmas |
| `Papers.arxiv_2308_04567.ChebyshevTIdentities` | Section 2 (lines 178–444) | Theorem 1–Theorem 5, Lemmas 1–2, Examples 1–4, Remark 1, and displayed identities Eqs. (7)–(19) |
| `Papers.arxiv_2308_04567.ChebyshevTSums` | Section 2 (lines 445–640) | Theorem 6–Theorem 13, Corollaries 7–8, Examples 5–7, and Eqs. (20)–(22) |
| `Papers.arxiv_2308_04567.ChebyshevTBivariate` | Section 2 (lines 643–693) | Lemma 3 (Eq. (23) and accompanying displays), Theorem 14 (Eqs. (24)–(27)), Example 8 |
| `Papers.arxiv_2308_04567.ChebyshevUIdentities` | Section 3 (lines 697–776) | Eqs. (28)–(29), unnumbered `U_{2n-1}(x)/x` display, specialization/composition identities, Lemma 4, Theorem 15 |
| `Papers.arxiv_2308_04567.ChebyshevUSums` | Section 3 (lines 777–889) | Lemma 5, Theorem 16–Theorem 20 (including Eqs. (30)–(33)) |
| `Papers.arxiv_2308_04567.ChebyshevULemma6` | Section 3 (lines 890–914) | Lemma 6 (Eq. (34) and accompanying displays) complex radical `U_{2n-1}` evaluations for Fibonacci and Lucas arguments |
| `Papers.arxiv_2308_04567.ChebyshevUBivariate` | Section 3 (lines 917–962) | Theorem 21 (Eqs. (35)–(38)) four-parameter bivariate Fibonacci and Lucas Girard–Waring identities |
| `Papers.arxiv_2308_04567.BinomialWeights` | Section 4 (lines 968–1066) | Theorem 22–Theorem 25, Lemma 7 (Eq. (39)), Examples 9–10 |
| `Papers.arxiv_2308_04567.CombinatorialSums` | Section 5 (lines 1071–1195) | Theorem 26, Theorem 27, Example 11, and beta-integral/IBP proofs of Chu–Guo sums |
| `Papers.arxiv_2308_04567.Counterexamples` | Sections 2–4 | Compiling counterexamples on genuine carriers for the 12 localized source discrepancies |

## Source Correspondence

### Section 1: Preliminaries (`main.tex`, lines 111–174)
- **Binet formulas (Eq. (1)):** `Papers.arxiv_2308_04567.real_fib_eq`, `real_lucas_eq`, `complex_fib_eq`, `complex_lucas_eq`
- **Chebyshev representations (Eqs. (2)–(3)):** `chebT_eq_sum_choose`, `chebU_eq_sum_choose`
- **Chebyshev Binet & hyperbolic forms (Eqs. (4)–(5)):** `two_mul_chebT_eval_of_sq`, `two_mul_chebU_eval_of_sq`, `two_mul_chebT_eval_eq_zpow_add_inv`, `sub_inv_mul_chebU_eval_eq_zpow_sub_inv`, `real_sub_pow_add_add_pow_eq_cosh`
- **Chebyshev connection & composition laws (Eq. (6)):** `chebT_two_mul_sq_sub_one`, `chebU_mul_sub_one_eq_comp`, `chebU_eval_chebT_eq_div`
- **Triple-binomial Girard–Waring rewrite (line 172 & line 1129):** `ratio_mul_choose_eq_triple_choose`

### Section 2: Sums from `T_n(x)` (`main.tex`, lines 178–693)

*Naming note:* In `main.tex`, `Corollary` shares the `Theorem` counter, so Corollaries 7–8 are followed by Theorems 9–14. The Lean identifiers `thm7_even_p` through `thm12_bivariate` count theorems sequentially without the two corollaries and therefore correspond to Theorems 9 through 14 of `main.tex` (an offset of `-2`), as listed explicitly below.

- **Theorem 1 (Eqs. (7)–(8)):** `thm1_main_id1`, `thm1_main_id2`
- **Eqs. (9)–(10):** `eq_main_id3`, `eq_main_id4`
- **Example 1 (lines 214–224):** `example1_eval_zero`, `example1_eval_neg_one`
- **Example 2 (lines 225–235):** `example2_lucas`, `example2_fib`, `example2_integrality`
- **Theorem 2 (lines 236–288):** `thm2_chebT_add_of_odd`, `thm2_chebT_sub_of_odd`, `thm2_chebU_add_of_odd`, `thm2_chebU_sub_of_odd`, `thm2_chebT_add_of_even`, `thm2_chebT_sub_of_even`, `thm2_chebU_add_of_even`, `thm2_chebU_sub_of_even`, `thm2_integrality`
- **Example 3 (lines 289–300):** `example3_two`, `example3_three`, `example3_unit`, `example3_four`
- **Lemma 1 (Eqs. (11)–(14)):** `lem1_chebT_lucas_half`, `lem1_chebT_sqrt5_fib_half`, `lem1_specializations`
- **Theorem 3 (lines 326–351, with Eq. (15) in proof):** `thm3_lucas_and_fib`
- **Theorem 4 (lines 354–366):** `thm4_odd_odd_odd`, `thm4_odd_even`, `thm4_even`
- **Example 4 (lines 370–383):** `example4_alpha_chains`, `example4_lucas_sums`
- **Lemma 2 (Eqs. (16)–(17) and proof Eq. (18)):** `eq_h51c7s8`, `lem2_odd`, `lem2_even`
- **Eq. (19) and unnumbered displays (lines 405–416):** `eq_wry7jin`, `eq_410_and_414`
- **Theorem 5 (lines 417–435):** `thm5_all`
- **Remark 1 (lines 436–444):** `remark1_all`
- **Theorem 6 (lines 445–460):** `thm6_odd_p`
- **Corollary 7 (lines 462–468):** `cor7_vanishing`
- **Corollary 8 (lines 469–481):** `cor8_p_one`
- **Theorem 9 (lines 484–502):** `thm7_even_p` *(internally numbered `thm7`)*
- **Example 5 (Eqs. (20)–(22)):** `eq_help_ch_id1`, `example5_fib_lucas`
- **Example 6 (lines 524–532):** `example6_inverse`
- **Example 7 (lines 534–547):** `example7_all`
- **Theorem 10 (lines 548–581):** `thm8_triple_index` *(internally numbered `thm8`)*
- **Theorem 11 (lines 586–595):** `thm9_lucas_fib_ratio` *(internally numbered `thm9`)*
- **Theorem 12 (lines 605–616):** `thm10_fib_diff` *(internally numbered `thm10`)*
- **Theorem 13 (lines 625–640):** `thm11_triple_double` *(internally numbered `thm11`)*
- **Lemma 3 (Eq. (23) and accompanying displays, lines 643–655):** `lem3_fib`, `lem3_lucas`
- **Theorem 14 (Eqs. (24)–(27)):** `thm12_bivariate` *(internally numbered `thm12`)*
- **Example 8 (lines 685–693):** `example8_all`

### Section 3: Sums from `U_n(x)` (`main.tex`, lines 697–962)
- **Eqs. (28)–(29), unnumbered `U_{2n-1}(x)/x` display, and specializations (lines 700–737):** `sum_neg_two_pow_waring_chebU_sub`, `sum_neg_two_pow_waring_chebU_add`, `sum_four_pow_sub_one_chebU`, `sum_neg_four_pow_mul_sq_chebU`, `sum_waring_ratio_eq_half_fib_two_mul`, `sum_neg_five_pow_waring_ratio_eq_half_fib_two_mul`, `sum_neg_one_pow_waring_lucas_three_mul`, `chebU_eval_sqrt_five_div_two`, `sum_neg_two_pow_waring_chebT_comp_chebU`
- **Lemma 4 (lines 739–756):** `chebU_eval_lucas_div_two_of_even`, `chebU_eval_I_mul_lucas_div_two_of_odd`, `chebU_eval_sqrt_five_fib_div_two_of_odd`, `chebU_eval_I_mul_sqrt_five_fib_div_two_of_even`
- **Theorem 15 (lines 759–776):** `sum_waring_lucas_pow_eq_fib_two_mul_div`, `sum_waring_five_pow_fib_eq_fib_two_mul_div`
- **Lemma 5 (lines 777–783):** `chebU_eval_sqrt_alpha_pow_five_div_eight`, `chebU_eval_sqrt_beta_pow_five_div_eight`
- **Theorem 16 (lines 784–798):** `sum_neg_two_pow_waring_lucas_five_mul_add`, `sum_neg_two_pow_waring_fib_five_mul_add`
- **Theorem 17 (lines 799–828):** `chebU_eval_sqrt_alpha_cube_div_two`, `sum_neg_one_pow_waring_lucas_three_mul_add`, `sum_neg_one_pow_waring_fib_three_mul_add`
- **Theorem 18 (Eqs. (30)–(31), lines 829–858):** `chebU_eval_sqrt_alpha`, `sum_neg_four_pow_waring_lucas_add`, `sum_neg_four_pow_waring_fib_add`
- **Theorem 19 (and proof Eq. (32), lines 866–877):** `chebU_eval_lucas_two_mul_div_sqrt_five_fib`, `sum_neg_one_pow_waring_lucas_two_mul_ratio`
- **Theorem 20 (and proof Eq. (33), lines 878–889):** `chebU_eval_I_pow_fib_prod_div_two_mul`, `sum_neg_one_pow_waring_fib_prod_ratio`
- **Lemma 6 (Eq. (34) and accompanying displays, lines 890–914):** `lem6_fib_alpha`, `lem6_fib_beta`, `lem6_lucas_alpha`, `lem6_lucas_beta`
- **Theorem 21 (Eqs. (35)–(38)):** `thm21_bivariate_fib_lucas`, `thm21_bivariate_fib_fib`, `thm21_bivariate_lucas_fib`, `thm21_bivariate_lucas_lucas`

### Section 4: Binomial-Coefficient Weighted Sums (`main.tex`, lines 968–1066)
- **Theorem 22 (lines 973–983):** `sum_choose_lucas_sq_eq_fib_div`, `sum_choose_five_mul_fib_sq_eq_lucas_div`
- **Theorem 23 (lines 986–998):** `sum_choose_fib_mixed_lucas`, `sum_choose_fib_mixed_fib`, `sum_choose_lucas_mixed_fib`, `sum_choose_lucas_mixed_lucas`
- **Example 9 (lines 999–1030):** `sum_neg_one_pow_choose_lucas_three_mul_add`, `sum_neg_one_pow_choose_fib_three_mul_add`, `sum_neg_one_pow_choose_lucas_three_mul`, `sum_neg_one_pow_choose_fib_three_mul`, `sum_neg_one_pow_choose_lucas_three_mul_sub_one`, `sum_neg_one_pow_choose_fib_three_mul_sub_one`
- **Example 10 (lines 1031–1037):** `sum_neg_two_pow_choose_lucas_five_mul_add`, `sum_neg_two_pow_choose_fib_five_mul_add`
- **Lemma 7 (Eq. (39), lines 1041–1046):** `sum_neg_four_pow_choose_eq_chebU`, `sum_neg_four_pow_choose_eq_chebU_complex`
- **Theorem 24 (lines 1048–1056):** `sum_neg_one_pow_choose_two_mul_lucas_div_sqrt_five_fib`
- **Theorem 25 (lines 1058–1066):** `sum_choose_fib_add_mul_fib_sub_div`

### Section 5: Related Combinatorial Sums (`main.tex`, lines 1071–1195)
- **Theorem 26 (lines 1080–1125) and lines 1133, 1139, 1144 (Chu–Guo Proposition 5):** `thm26_combinatorial_sum`, `thm26_spec_zero`, `thm26_spec_n`, `thm26_four_binom_form`, `thm26_comb_m0_chu_guo`, `chu_guo_prop5`
- **Example 11 (lines 1148–1167):** `chu_guo_eval_one`, `chu_guo_eval_two`, `chu_guo_eval_three`, `chu_guo_eval_four`, `ex11_m1`, `ex11_m2`, `ex11_m3`, `ex11_m4`
- **Theorem 27 (lines 1174–1188):** `thm27_double_sum`, `thm27_spec_zero`, `thm27_spec_n`

## Formalization Notes

1. **Positive-index domain condition (`1 ≤ n`) for `k = 0` sums with `n / (n + k)`:**
   In `main.tex`, several identities summing from `k = 0` to `n` with the factor `n / (n + k)` state `n ≥ 0` (e.g., Theorem 1 at `main.tex:183`, Example 1 at `main.tex:215`, Example 2 at `main.tex:226`, Example 3 at `main.tex:290`, Theorem 12 at `main.tex:605`, and Theorem 13 at `main.tex:625`). At `n = 0` and `k = 0`, `n / (n + k) = 0 / 0` is indeterminate mathematically (evaluating to `0` in Lean's totalized field division, whereas `(±1)^0 T_0(x) = 1`). All such `k = 0` sums are formalized under the sharp non-zero-denominator condition `1 ≤ n`, while sums starting at `k = 1` (`Finset.Icc 1 n`, where `n + k ≥ 1`) and unweighted binomial sums (Section 4) hold for all `n : ℕ` including `n = 0`.

2. **Non-zero-denominator domain guards in Sections 3–5:**
   In addition to `1 ≤ n` above, seven results in `main.tex` omit explicit non-zero-denominator hypotheses that are necessary to avoid division by zero:
   - **Lemma 4 (`chebU_eval_lucas_div_two_of_even`, `main.tex:742`):** adds `p ≠ 0` so the denominator `F_p` does not vanish at `p = 0` (where `U_n(L_0 / 2) = U_n(1) = n + 1`, while `F_0 = 0`).
   - **Theorem 22 (`sum_choose_lucas_sq_eq_fib_div`, `main.tex:975`):** adds `p ≠ 0` so the denominator `F_p` does not vanish at `p = 0` (the second identity, `sum_choose_five_mul_fib_sq_eq_lucas_div`, has denominator `L_p ≠ 0` and holds for all `p : ℤ`).
   - **Theorem 21 (`thm21_bivariate_fib_lucas`, `thm21_bivariate_fib_fib`, `main.tex:920–930`):** adds `p ≠ 0 ∨ q ≠ 0` so the quadratic Fibonacci denominator `F_{p+q}^2 + F_p F_{p+q} L_q + (-1)^q F_p^2` does not vanish at `p = q = 0` (the two Lucas-denominator cases hold for all `p, q : ℤ`).
   - **Theorem 23 (`sum_choose_fib_mixed_lucas`, `sum_choose_fib_mixed_fib`, `main.tex:987–992`):** adds `p ≠ 0 ∨ q ≠ 0` for the same quadratic Fibonacci denominator (the two Lucas-denominator cases hold for all `p, q : ℤ`).
   - **Theorem 20 (`chebU_eval_I_pow_fib_prod_div_two_mul`, `sum_neg_one_pow_waring_fib_prod_ratio`, `main.tex:881, 887`):** adds `F_p^2 + (-1)^{p - q} F_q^2 ≠ 0` (`hden`), since even for `p, q ≠ 0` this denominator vanishes whenever `|F_p| = |F_q|` and `p - q` is odd (for example, `p = 2, q = 1`).
   - **Theorem 25 (`sum_choose_fib_add_mul_fib_sub_div`, `main.tex:1060`):** adds the same guard `F_p^2 + (-1)^{p - q} F_q^2 ≠ 0` (`hden`), which likewise vanishes at `p = 2, q = 1`.
   - **Theorem 27 (`thm27_double_sum`, `main.tex:1174`):** adds `0 < n + m` (alongside `m ≤ n + 1`, matching Theorem 26's explicit `0 < n + m ≤ 2n + 1`) to exclude `n = m = 0`, where the denominator `n + m` on both sides vanishes.

3. **Internal Lean theorem-number offset (Theorems 9–14):**
   Because `main.tex` shares a single counter between `Theorem` and `Corollary`, Corollaries 7 and 8 sit between Theorem 6 and Theorem 9. In `ChebyshevTSums.lean` and `ChebyshevTBivariate.lean`, the declarations `thm7_even_p`, `thm8_triple_index`, `thm9_lucas_fib_ratio`, `thm10_fib_diff`, `thm11_triple_double`, and `thm12_bivariate` are numbered sequentially without counting Corollaries 7–8 and correspond to Theorems 9, 10, 11, 12, 13, and 14 of `main.tex`, respectively.

4. **Localized source discrepancies, counterexamples, and sharp repairs (`arXiv:2308.04567v1`):**
   Every localized typographical or domain discrepancy in `main.tex` (`arXiv:2308.04567v1`) has a compiling counterexample theorem on genuine Mathlib/PaperLib carriers in `Papers.arxiv_2308_04567.Counterexamples` alongside the sharp repair and all downstream results:

   - **Example 3 (`main.tex:295–298`, `arXiv:2308.04567v1`):**
     - Lines 295–296 printed `T_n(√5 β / 2)` as the second term instead of `T_n(-√5 β / 2)` (since `1 - (-√5 β / 2) = -β / 2`). Disproved at `n = 1` in `Papers.arxiv_2308_04567.counterexample_example3_line295` and `counterexample_example3_line296`; repaired in `example3_unit`.
     - Lines 297–298 printed `T_n(2α) ± T_n(2β)` instead of `T_n(α^3) ± T_n(β^3)` (since `1 - 4α = -α^3` and `1 - 4β = -β^3`). Disproved at `n = 1, 2` in `counterexample_example3_line297` and `counterexample_example3_line298`; repaired in `example3_four`.
   - **Lemma 2 (Eqs. (16)–(17), `main.tex:387–388`), Theorem 6 (`main.tex:445–457`), and Theorem 9 (`main.tex:484–501`, `arXiv:2308.04567v1`):**
     - The real principal `artanh` identities omit `0 < p`: for odd `n` and `p < 0`, `L_p < 0` (odd `p`) and `F_p < 0` (even `p`) make the LHS negative while `cosh(...) ≥ 1 > 0`. Disproved at `p = -1` and `p = -2` in `counterexample_lemma2_odd_neg_p`, `counterexample_lemma2_even_neg_p`, `counterexample_thm6_neg_p`, and `counterexample_thm9_neg_p`; repaired with `0 < p` in `lem2_odd`, `lem2_even`, `thm6_odd_p`, and `thm7_even_p` (and downstream `cor7_vanishing` is proved for all `p : ℤ`).
   - **Unnumbered display (`main.tex:414–415`, `arXiv:2308.04567v1`):**
     - Printed `625^k` (free summation variable `k` on the RHS) instead of `625^n`, and `(4^k + (-1)^k) / (2n + k) * (L_{2p} / F_{2p})^{2k}` instead of `(4^k + (-1)^k L_{2p}^{2k}) / ((2n + k) F_{2p}^{2k})`. Even with `625^n`, the unparenthesized numerator fails at `n = 1, p = 1` (`counterexample_unnumbered_line414`); repaired in `eq_410_and_414`.
   - **Example 7, third display (`main.tex:543`, `arXiv:2308.04567v1`):**
     - Omitted the parity prefactor `((-1)^n ± 1)` before `∑_{k=0}^{⌊n/2⌋} C(n, 2k) 4^k F_{3(n-k)}`. Disproved at `n = 1` (lower sign) in `counterexample_example7_line543`; repaired in `example7_all`.
   - **Eq. (28) (`main.tex:701`, `arXiv:2308.04567v1`):**
     - For the lower sign `(1 + x)^{k-1}`, printed `+ U_{n-1}(x)` instead of `(-1)^n U_{n-1}(x)` (note downstream lines 718, 722, and 735 already use `(-1)^n`). Disproved at `n = 1, x = 0` in `counterexample_main_id5_lower`; repaired in `sum_neg_two_pow_waring_chebU_add`.
   - **Lemma 4 (`main.tex:749`, `arXiv:2308.04567v1`):**
     - For `p` odd and `n` odd, printed `F_p F_{p(n+1)} F_p / L_p` instead of `√5 F_{p(n+1)} / L_p` (note downstream Theorem 15 at line 766 already uses `√5`). Disproved at `p = 1, n = 1` in `counterexample_lemma4_line749`; repaired in `chebU_eval_sqrt_five_fib_div_two_of_odd`.
   - **Theorem 16, second identity (`main.tex:789`, `arXiv:2308.04567v1`):**
     - Printed `L_{n - t - 3}` instead of `L_{t - n + 3}`. Disproved at `n = 1, t = 1` in `counterexample_thm16_line789`; repaired in `sum_neg_two_pow_waring_fib_five_mul_add`.
   - **Theorem 18 (Eqs. (30)–(31), `main.tex:832–840`, `arXiv:2308.04567v1`):**
     - Printed prefactors `-1/2`, `5/2`, `-1/2`, `1/2` instead of `1/8`, `-5/8`, `1/8`, `-1/8` (off by `-4` from indexing `(-4)^{k-1}` instead of `(-4)^k`). Disproved at `n = 1, t = 0` in `counterexample_thm18_line832` and `counterexample_thm18_line836`; repaired in `sum_neg_four_pow_waring_lucas_add` and `sum_neg_four_pow_waring_fib_add`.
   - **Eq. (33) (proof of Theorem 20, `main.tex:887`, `arXiv:2308.04567v1`):**
     - Printed `(F_p^{2n} + (-1)^{p-q} F_q^{2n}) / (F_q^{n-1} F_p^{n-1} (F_p^2 + (-1)^{p-q} F_q^2))` without `(i^{p-q+1})^{n-1}` and with `+ (-1)^{p-q}` instead of `- (-1)^{n(p-q+1)}`. Disproved at `n = 2, p = 3, q = 1` in `counterexample_eq_ormac9f`; repaired in `chebU_eval_I_pow_fib_prod_div_two_mul` (downstream Theorem 20 at line 881 holds under the denominator guard noted above).
   - **Lemma 6 (second and fourth displays following Eq. (34), `main.tex:899, 911`, `arXiv:2308.04567v1`):**
     - Line 899 printed the sign exponent `(q + 1)(n + 5/2) + ⌊q/2⌋ + p` instead of `(q + 1)(n + 5/2) + q + p` (disproved at `n = 1, p = 1, q = 1` in `counterexample_lemma6_line899`; repaired in `lem6_fib_beta`).
     - Line 911 printed the leading numerator term `L_p^{2n+1} β^{qn+p}` instead of `L_{p+q}^{2n+1} β^{qn+p}` and omitted braces in `L_p^2n` (disproved at `n = 1, p = 1, q = 1` and `n = 2, p = 2, q = 1` in `counterexample_lemma6_line911` and `counterexample_lemma6_line911_missing_braces`; repaired in `lem6_lucas_beta`).
     - Also, because principal complex square roots `(·)^{1/2}` and `(·)^{n - 1/2}` are used, Lemma 6 is formalized under `0 < p` and `0 < q` (while downstream Theorem 21 in `ChebyshevUBivariate.lean` holds for all `p, q : ℤ` with `p ≠ 0 ∨ q ≠ 0` for Fibonacci denominators and all `p, q : ℤ` for Lucas denominators).
   - **Theorem 23 (`main.tex:991, 996`, `arXiv:2308.04567v1`):**
     - Line 991 printed `- F_p^{2n} F_{t - qn}` instead of `+ F_p^{2n} F_{t - qn}` (downstream Example 9 at line 1006 uses `+`), and line 996 printed `L_{p+q}^{2n+1}` instead of `L_{p+q}^{2n}` (downstream Example 9 at line 1002 uses `L_{p+q}^{2n}`). Disproved at `n = 1, p = 1, q = 1, t = 0` in `counterexample_thm23_line991` and `counterexample_thm23_line996`; repaired in `sum_choose_fib_mixed_fib` and `sum_choose_lucas_mixed_lucas`.
   - **Theorem 24 (`main.tex:1051`, `arXiv:2308.04567v1`):**
     - Printed the summand denominator `√5 F_p` instead of `√5 F_{2p}` (the proof at line 1055 explicitly sets `x = L_{2p} / (√5 F_{2p})`). Disproved at `n = 1, p = 2` in `counterexample_thm24_line1051`; repaired in `sum_neg_one_pow_choose_two_mul_lucas_div_sqrt_five_fib`.

## Source & Attribution

- **Title**: *Binomial Fibonacci sums from Chebyshev polynomials*
- **Author(s)**: Kunle Adegoke, Robert Frontczak, Taras Goy
- **Copyright**: Copyright © 2023 Kunle Adegoke, Robert Frontczak, Taras Goy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.04567 (`arXiv:2308.04567v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
