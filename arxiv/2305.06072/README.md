# Explicit, Recurrent, Determinantal Expressions of the $k$th Power of Formal Power Series and Applications to the Generalized Bernoulli Numbers (`arXiv:2305.06072v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Said Zriaa and Mohammed Mouçouf, *"Explicit, recurrent, determinantal expressions of the $k$th power of formal power series and applications to the generalized Bernoulli numbers"* (`arXiv:2305.06072v1`, submitted 2023-05-10).

## Source & Attribution

- **Title**: *Explicit, recurrent, determinantal expressions of the $k$th power of formal power series and applications to the generalized Bernoulli numbers*
- **Author(s)**: Said Zriaa, Mohammed Mouçouf
- **Copyright**: Copyright © 2023 Said Zriaa, Mohammed Mouçouf (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.06072 (`arXiv:2305.06072v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Canonical Carriers

Every definition, proposition, theorem, and corollary in Sections 1 and 2 of `arXiv:2305.06072v1` is formalized and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), stated on canonical Mathlib and `PaperLib` carriers (`PowerSeries`, `Polynomial`, `LaurentPolynomial`, `Nat.Partition`, `PowerSeries.pentagonalSeries`, `Matrix.toeplitzHessenberg`, `Matrix.lowerToeplitzHessenberg`, `Matrix.partitionMultiplicities`, `Matrix.partitionMultiplicitiesOfSum`, `bernoulli`, `Bernoulli.generalized`, and `Nat.stirlingSecond`).

Two superscript sign misprints in negative-order generalized Bernoulli recurrences in Section 2 of `arXiv:2305.06072v1` (Theorems 2.9 and 2.11) are resolved with explicit rational counterexamples, universal refutation theorems, and sharp repaired theorems; see `## Formalization Notes` below.

## Module Structure & Source Correspondence

- [Papers/arxiv_2305_06072/](Papers/arxiv_2305_06072/): Root module re-exporting the paper formalization.
- [PowerSeriesPowers.lean](Papers/arxiv_2305_06072/PowerSeriesPowers.lean) — Section 1 (`main.tex`, lines 163–258):
  - `bracketMap`, `bracketNatMap`, `bracketEval`, `bracketNatEval`, `eval₂_bracketMap`, `eval_bracketNatMap`, `eval_bracketNatMap_X_pow_zero`, `bracketEval_neg_one_eq`: $R$-linear polynomial bracket operators $[\cdot]_k^r$, their evaluations $[\cdot]_k^r(a_0)$, the convention $X^{k-p}\binom{k}{p} = \delta_{k,p}$ at $X = 0$, and the $k = -1$ specialization (lines 163–174, 246–258).
  - `charPolyTH`, `charPolyTH_eq_sum_partitionMultiplicities`, `charPolyTH_eq_sum_factorial`, `coeff_zpow_eq_bracketEval_charPolyTH`, `coeff_pow_eq_bracketNatEval_charPolyTH`, `coeff_zpow_eq_sum_partitionMultiplicities`, `coeff_pow_eq_sum_partitionMultiplicities`, `bracketEval_charPolyTH_eq_sum_factorial`, `coeff_zpow_eq_sum_factorial`: characteristic Toeplitz-Hessenberg polynomial $\mathcal{X}_n(X)$ and closed-form integer and nonnegative power expansions (Theorem `thm1` and Remark 1.2, lines 176–220).
- [PowerSeriesInversion.lean](Papers/arxiv_2305_06072/PowerSeriesInversion.lean) — Section 1 (`main.tex`, lines 120–143, 222–358):
  - `coeff_inv_eq_det_lowerToeplitzHessenberg`, `coeff_inv_one_eq_det_lowerToeplitzHessenberg`, `coeff_inv_eq_sum_partitionMultiplicities`, `card_partition_eq_det_lowerToeplitzHessenberg`, `coeff_pentagonalSeries_eq_det_lowerToeplitzHessenberg`: Wronski's determinantal and multinomial inversion formulas for $S^{-1}$ (Theorem `Thm f1`) and mutual determinantal inversion of the Euler pentagonal series and partition generating series (lines 120–143, 222–244).
  - `coeff_inv_one_sub_finite_sum`, `coeff_inv_one_sub_finite_sum_factorial`, `choose_add_sub_one_eq_sum_partitionMultiplicities`: inversion of $1 - \sum_{m=1}^k a_m X^m$ and multinomial identity for $\binom{n + k - 1}{n}$ (Theorem `thm f2` and Corollary 1.5, lines 267–283).
  - `coeff_zero_pow_eq_constantCoeff_pow_mul_choose`, `coeff_pow_eq_sum_partitionMultiplicitiesOfSum`, `hatCoeff`, `coeff_pow_succ_eq_sum_hatCoeff`, `coeff_pow_succ_rec`: double-sum expansion (both $n = 0$ and $n \ge 1$) and recursive formulas for nonnegative powers $S^k$ (Theorems 1.6, `thm: gggg`, and `thm:bern`, lines 296–358).
- [PowerSeriesRecurrences.lean](Papers/arxiv_2305_06072/PowerSeriesRecurrences.lean) — Section 1 (`main.tex`, lines 383–537):
  - `coeff_zpow_eq_sum_choose_mul_choose`, `choose_mul_coeff_zpow_eq_sum`: finite binomial combinations expressing $[X^n](u^k)$ and $\binom{n + k}{n}[X^n](u^k)$ in terms of nonnegative powers $[X^n](u^j)$ (Theorem `thm:w`, lines 383–400).
  - `nsmul_coeff_zpow_eq_sum`, `nsmul_mul_coeff_zpow_succ_eq_sum`: formal-derivative recurrence and Euler–Miller recurrence for integer powers of invertible formal power series (Theorems `thm:ww` and `thm:www`, lines 459–506).
- [BernoulliApplications.lean](Papers/arxiv_2305_06072/BernoulliApplications.lean) — Section 2 (`main.tex`, lines 593–775):
  - `bernoulli_eq_factorial_mul_sum_partitionMultiplicities`, `bernoulli_eq_det_lowerToeplitzHessenberg`: multinomial and Toeplitz-Hessenberg determinant expressions for $B_n$ (Theorem 2.1, lines 593–610).
  - `one_div_factorial_succ_eq_sum_partitionMultiplicities`, `neg_one_pow_div_factorial_succ_eq_det_lowerToeplitzHessenberg`: dual expressions for $\frac{1}{(n+1)!}$ in terms of $B_1, \dots, B_n$ (Theorem 2.2, lines 617–635).
  - `generalized_div_factorial_eq_sum_choose_add_sub_one`, `generalized_div_factorial_eq_sum_choose_bernoulli`, `neg_one_pow_mul_generalized_div_factorial_eq_det`, `generalized_div_factorial_eq_sum_generalized_neg`: closed-form multinomial and determinantal formulas for $B_n^{(m)}$ (Theorems 2.3–2.5, lines 644–696).
  - `stirlingSecond_eq_factorial_mul_sum`, `stirlingSecond_succ_succ_eq_sum`, `sum_choose_mul_generalized_mul_stirlingSecond_eq_zero`, `sum_choose_mul_bernoulli_eq_zero`, `choose_mul_generalized_neg_eq_stirlingSecond_paper`, `sum_choose_mul_choose_mul_generalized_eq_zero`: Stirling number identities and orthogonality relations with $B_n^{(k)}$ (Theorems 2.6, `thm: kkk`, and 2.8, lines 714–775).
- [BernoulliRecurrences.lean](Papers/arxiv_2305_06072/BernoulliRecurrences.lean) — Section 2 (`main.tex`, lines 549–553, 791–949):
  - `generalized_ofNat_eq_sum`, `generalized_neg_ofNat_eq_sum_repaired`, `generalized_neg_two_two_ne_source_rhs`, `not_source_generalized_neg_ofNat_eq_sum`, `generalized_eq_sum_choose_mul_choose`, `choose_mul_generalized_eq_sum`, `generalized_succ_eq_sum_bernoulli`, `generalized_neg_succ_eq_sum_repaired`, `generalized_neg_two_two_ne_source_recurrence_rhs`, `not_source_generalized_neg_succ_eq_sum`, `generalized_succ_eq_sum_sub_choose`, `generalized_neg_succ_eq_sum_sub_choose`, `generalized_succ_order_paper`, `sum_choose_mul_bernoulli_mul_generalized_eq`, `sum_Icc_choose_mul_bernoulli_mul_generalized_eq`, `sum_choose_mul_bernoulli_mul_bernoulli_eq`, `sum_Icc_choose_mul_bernoulli_mul_bernoulli_eq`: recursive formulas for $B_n^{(k)}$, Nörlund's order-shift recurrence (`Thm ooo`), and the generalized and classical Euler identities (Theorems 2.9–2.14 and Equation `eulerr`, lines 549–553, 791–934).

## Formalization Notes

Two superscript sign misprints appear in Section 2 of `main.tex` (`arXiv:2305.06072v1`), both arising from writing $-k - l$ or $-k - 1$ instead of $-(k - l) = -k + l$ or $-(k - 1) = -k + 1$ when substituting $-k$ for $k$ in the superscript of the generalized Bernoulli numbers $B_m^{(k)}$. Neither affects any downstream theorem in the paper, and both admit sharp repairs proved unconditionally under standard Lean axioms.

1. **Theorem 2.9, second identity (`main.tex:798`, `arXiv:2305.06072v1`)**:
   - **Printed statement**: For integers $k \ge 1$ and $n \ge 1$, the source writes
     $$B_n^{(-k)} = \binom{k}{1}\frac{1}{n + 1} + \sum_{i=1}^{n-1} \frac{1}{i + 1}\binom{n}{i}\sum_{l=1}^{k-1} B_{n-i}^{(-k-l)},$$
     whereas applying the positive-power recurrence (Theorem `thm:bern`, `main.tex:356`) to $\bigl(1 + \sum_{m \ge 1} \frac{X^m}{(m+1)!}\bigr)^k = \sum_{m \ge 0} \frac{B_m^{(-k)}}{m!} X^m$ produces $B_{n-i}^{(-(k-l))} = B_{n-i}^{(-k+l)}$ inside the inner sum.
   - **Counterexample**: At $k = 2$ and $n = 2$, $B_2^{(-2)} = \frac{7}{6}$, while the printed right-hand side evaluates to $\binom{2}{1}\frac{1}{3} + \frac{1}{2}\binom{2}{1} B_1^{(-3)} = \frac{2}{3} + \frac{3}{2} = \frac{13}{6} \ne \frac{7}{6}$.
   - **Lean formalization**: Counterexample `Papers.arxiv_2305_06072.generalized_neg_two_two_ne_source_rhs`, universal refutation `Papers.arxiv_2305_06072.not_source_generalized_neg_ofNat_eq_sum`, and sharp repaired theorem `Papers.arxiv_2305_06072.generalized_neg_ofNat_eq_sum_repaired` (replacing $-k - l$ with $-(k - l)$) in [BernoulliRecurrences.lean](Papers/arxiv_2305_06072/BernoulliRecurrences.lean).

2. **Theorem 2.11, second identity (`main.tex:836`, `arXiv:2305.06072v1`)**:
   - **Printed statement**: For $k \in \mathbb{Z}$ and $n \ge 0$, the source writes
     $$B_{n+1}^{(-k)} = k \sum_{i=0}^n \binom{n}{i} \frac{1}{i + 2} B_{n-i}^{(-k-1)},$$
     whereas applying Theorem `thm:ww` (`main.tex:470`) to $S = 1 + \sum_{m \ge 1} \frac{X^m}{(m+1)!}$ relates the $k$-th power coefficients $\frac{1}{m!} B_m^{(-k)}$ to the $(k - 1)$-st power coefficients $\frac{1}{m!} B_m^{(-(k-1))} = \frac{1}{m!} B_m^{(-k+1)}$.
   - **Counterexample**: At $k = 2$ and $n = 1$, $B_2^{(-2)} = \frac{7}{6}$, while the printed right-hand side evaluates to $2\bigl(\binom{1}{0}\frac{1}{2} B_1^{(-3)} + \binom{1}{1}\frac{1}{3} B_0^{(-3)}\bigr) = 2\bigl(\frac{3}{4} + \frac{1}{3}\bigr) = \frac{13}{6} \ne \frac{7}{6}$.
   - **Lean formalization**: Counterexample `Papers.arxiv_2305_06072.generalized_neg_two_two_ne_source_recurrence_rhs`, universal refutation `Papers.arxiv_2305_06072.not_source_generalized_neg_succ_eq_sum`, and sharp repaired theorem `Papers.arxiv_2305_06072.generalized_neg_succ_eq_sum_repaired` (replacing $-k - 1$ with $-k + 1$) in [BernoulliRecurrences.lean](Papers/arxiv_2305_06072/BernoulliRecurrences.lean).
