# Formalization of *New approach to $\lambda$-Stirling numbers* (`arXiv:2308.09486v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of Dae San Kim, Hye Kyung Kim, and Taekyun Kim, *New approach to $\lambda$-Stirling numbers* (`arXiv:2308.09486v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

To make all analytic and algebraic statements completely rigorous in Lean 4, several implicit domain and convergence hypotheses from the source preprint are stated explicitly in the formalized theorems:

- **Alternating-sum formula for $\lambda$-$r$-Stirling numbers of the second kind (Eq. (11))**: Because the formula divides by $\lambda^k$, `lambdaRStirlingSecond_eq_alternating_sum` includes the explicit hypothesis $\lambda \neq 0$ over any field of characteristic zero; the cleared-denominator identity `pow_mul_factorial_mul_lambdaRStirlingSecond_eq_alternating_sum` holds over any commutative ring for all $\lambda$.
- **Theorem 1(e) and Corollary 2(e) (infinite-series inversion)**: Over any complete normed commutative ring, the formalization makes the implicit interchange-of-summation condition explicit via a joint absolute summability (Fubini) hypothesis (`hfub`) and states the equivalence as two separate implications. Parts (a)–(d) hold over any commutative ring (with the standard index ordering $l \le n$ for the finite interval sums).
- **Theorem 3 (Eq. (19)) and Theorem 8 (Eq. (36))**: Both Laurent-series expansions of reciprocals of generalized rising factorials are formalized over any characteristic-zero normed field with their sharp convergence bounds: $k \|\lambda\| < \|x\|$ for Theorem 3 and $r + k \|\lambda\| < \|x\|$ for Theorem 8 (covering both $\lambda = 0$ and $\lambda \neq 0$).
- **Corollary 4 (Eq. (20)) and Corollary 9**: Both inverse rising-factorial series for $\lambda$-Stirling and $\lambda$-$r$-Stirling numbers of the first kind are formalized over $\mathbb{R}$ under the explicit positive-real convergence domain $\lambda > 0$ and $x > 0$. Rather than invoking infinite-series inversion formally, the Lean proofs establish convergence directly via exact partial-sum telescoping and harmonic-series exponential remainder decay.
- **Remarks 5 and 10 (ordinary and exponential generating functions)**: The ordinary generating functions are formalized under the explicit convergence conditions $k \|\lambda x\| < 1$ (Remark 5) and $(r + k \|\lambda\|)\|x\| < 1$ (Remark 10), and the exponential generating functions include the explicit condition $\lambda \neq 0$ required by the factor $\lambda^{-k}$.
- **Eqs. (30)–(32) (shifted inverse-power series)**: Formalized over $\mathbb{R}$ under the corresponding positive-real convergence domains ($\lambda > 0$, $x > 0$ for Eq. (30); $\lambda > 0$, $x > \lambda$ for Eqs. (31)–(32), with $k \ge 1$ in Eq. (31)).
- **Theorem 11**: Proved directly via translation invariance of the improper integral (reducing to Theorem 6) and Tonelli's theorem applied to Corollary 9, bypassing a minor typographical duplication of $\frac{1}{n!}$ (and a cross-reference to Corollary 6 where Corollary 9 is intended) in the intermediate display of Eq. (38) in the source preprint.

## Source & Attribution

- **Title**: *New approach to $\lambda$-Stirling numbers*
- **Author(s)**: Dae San Kim, Hye Kyung Kim, Taekyun Kim
- **Copyright**: Copyright © 2023 Dae San Kim, Hye Kyung Kim, Taekyun Kim (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.09486 (`arXiv:2308.09486v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` form an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every compiled definition, equation, theorem, corollary, and remark in `main.tex` (`arXiv:2308.09486v1`) is formalized in `namespace Papers.arxiv_2308_09486` and exported from [`Papers/arxiv_2308_09486/`](Papers/arxiv_2308_09486/).
- All proofs use only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no `sorry` and no custom axioms or megatheorems.
- Canonical upstream carriers are reused for the classical Stirling numbers (`Nat.stirlingFirst`, `Nat.stirlingSecond`, `Nat.signedStirlingFirst`), $r$-Stirling numbers (`Nat.rStirlingFirst`, `Nat.rStirlingSecond`), degenerate falling factorials and degenerate Stirling numbers of the first kind (`degenerateDescFactorial`, `degenerateStirlingFirst`), Stirling exponential generating functions (`Complex.hasSum_stirlingSecond_div_factorial`), and Frullani's integral (`Frullani.integral_Ioi_eq`, `ProbabilityTheory.frullani_integrableOn`).

## Module Map

| Module | Paper Coverage | Main Declarations |
| --- | --- | --- |
| [`Basic.lean`](Papers/arxiv_2308_09486/Basic.lean) | Section 1, Eqs. `(1)`–`(13)` | `lambdaAscFactorial`, `lambdaAscPochhammer`, `lambdaStirlingFirst`, `lambdaStirlingSecond`, `lambdaRStirlingFirst`, `lambdaRStirlingSecond`, `lambdaBinom`, recurrences, specializations (`r = 0`, $\lambda = 1$, $\lambda = 0$), and non-vacuity witnesses |
| [`Inversion.lean`](Papers/arxiv_2308_09486/Inversion.lean) | Section 1, Theorem 1 `(a)`–`(e)`, Corollary 2 `(a)`–`(e)` | `sum_neg_one_pow_mul_lambdaRStirlingFirst_mul_lambdaRStirlingSecond`, `sum_neg_one_pow_mul_lambdaRStirlingSecond_mul_lambdaRStirlingFirst`, `lambdaRStirling_inversion_range_iff`, `lambdaRStirling_inversion_Icc_iff`, `hasSum_lambdaRStirlingFirst_of_hasSum_lambdaRStirlingSecond`, `hasSum_lambdaRStirlingSecond_of_hasSum_lambdaRStirlingFirst`, and `lambdaStirling` counterparts |
| [`PartialFractions.lean`](Papers/arxiv_2308_09486/PartialFractions.lean) | Section 2, Eqs. `(14)`–`(19)`, Theorem 3, Remark 5 | `partialFractionCoeff`, `inv_lambdaAscFactorial_succ_eq_sum_partialFraction`, `inv_lambdaAscFactorial_succ_hasSum`, `ogf_lambdaStirlingSecond_hasSum`, `egf_lambdaStirlingSecond_hasSum`, `real_egf_lambdaStirlingSecond_hasSum` |
| [`GeneratingFunctions.lean`](Papers/arxiv_2308_09486/GeneratingFunctions.lean) | Section 2, Corollary 4 (Eq. `(20)`), Eqs. `(30)`–`(32)` | `inv_pow_succ_hasSum_lambdaStirlingFirst`, `inv_pow_hasSum_lambdaStirlingFirst`, `inv_sub_pow_hasSum_lambdaStirlingFirst`, `inv_sub_hasSum_lambdaBinom` |
| [`FrullaniIntegrals.lean`](Papers/arxiv_2308_09486/FrullaniIntegrals.lean) | Section 2, Eqs. `(21)`–`(29)`, Theorem 6, Corollary 7 | `frullani_integral_eq`, `integral_exp_sub_exp_div_eq_log`, `tendsto_sum_choose_neg_one_pow_log_zero`, `integral_Ioi_inv_lambdaAscFactorial_succ`, `inv_mul_pow_hasSum_lambdaStirlingFirst_log` |
| [`RStirlingSeries.lean`](Papers/arxiv_2308_09486/RStirlingSeries.lean) | Section 3, Eqs. `(33)`–`(36)`, Theorem 8, Corollary 9, Remark 10 | `inv_lambdaAscFactorial_add_succ_eq_sum_partialFraction`, `inv_lambdaAscFactorial_add_succ_hasSum`, `inv_pow_succ_hasSum_lambdaRStirlingFirst`, `inv_pow_succ_hasSum_lambdaRStirlingFirst_lambdaBinom`, `ogf_lambdaRStirlingSecond_hasSum`, `egf_lambdaRStirlingSecond_hasSum`, `real_egf_lambdaRStirlingSecond_hasSum` |
| [`RStirlingIntegrals.lean`](Papers/arxiv_2308_09486/RStirlingIntegrals.lean) | Section 3, Eqs. `(37)`–`(38)`, Theorem 11 | `integrableOn_inv_lambdaAscFactorial_add_succ`, `integral_Ioi_inv_lambdaAscFactorial_add_succ`, `inv_mul_pow_hasSum_lambdaRStirlingFirst_log` |
