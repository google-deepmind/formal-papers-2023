# Formalization of *Runs of Consecutive Integers Having the Same Number of Divisors*

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Runs of Consecutive Integers Having the Same Number of Divisors*
- **Author(s)**: Vlad-Titus Spătaru
- **Copyright**: Copyright © 2023 Vlad-Titus Spătaru (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.04464 (`arXiv:2301.04464v2`); DOI: https://doi.org/10.46787/pump.v6i0.3621; The PUMP Journal of Undergraduate Research, Vol. 6 (2023), 96-101
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This Lean 4 formalization covers the entire mathematical content of `main.tex` (`arXiv:2301.04464`), including Sections 1–4 and all numbered theorems and lemmas (`thm:1`, `thm:2`, `lem:1`–`lem:6`, and equations `(1)`–`(9)`).

All paper-level and supporting `PaperLib` proofs are formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), building on `PaperLib` results for:
- Prime Number Theorem and explicit Mertens / prime-sum asymptotics (`EulerProduct.abs_mertensSecondSum_sub_log_log_sub_meisselMertensConstant_le`, `Chebyshev.exists_abs_primeCounting_sub_div_log_le`, `ArithmeticFunction.theta_isEquivalent_id`, `Nat.tendsto_primeCounting_floor_div_div_log`, `ArithmeticFunction.exists_sum_primesLE_inv_pred_sub_log_log_le`)
- Brun's sieve polynomial upper bound for the Jacobsthal function (`Nat.jacobsthal_primorial_le_mul_primeCounting_pow`)

(The introductory historical background paragraph in Section 1 mentioning Spiro, Heath-Brown, Pinner, and the open Erdős–Mirsky conjecture is prose context rather than a theorem of the paper; no theorems in the paper depend on the Erdős–Mirsky conjecture.)

## Module & Section Correspondence

| Source Reference | Lean Module | Key Declarations |
|---|---|---|
| Section 1 (`\ell_N`, elementary bounds) | [Basic.lean](Papers/arxiv_2301_04464/Basic.lean) | `longestEqualDivisorsRun`, `two_le_longestEqualDivisorsRun`, `longestEqualDivisorsRun_four`, `two_pow_cardDistinctFactors_le_divisors_card`, `divisors_card_le_two_pow_cardFactors`, `cardDistinctFactors_prod_Icc_ge` |
| Section 2 (, `lem:1`, `lem:2`, `eq:1`–`eq:4`, elementary `thm:1`) | [Elementary.lean](Papers/arxiv_2301_04464/Elementary.lean) | `two_pow_le_lcmUpto_succ`, `mertens_second_bound`, `lcmUpto_log_dvd_of_equal_divisors`, `div_four_le_of_equal_divisors`, `elemDivisorRunAux`, `elemDivisorRunAux_monotoneOn`, `log_longestEqualDivisorsRun_le_sqrt_elementary`, `log_longestEqualDivisorsRun_isBigO_sqrt_elementary` |
| Section 3 (, `lem:3`, `lem:4`, `eq:5`, `eq:6`, explicit `thm:1`) | [Explicit.lean](Papers/arxiv_2301_04464/Explicit.lean) | `log_primorial_isEquivalent_id`, `sum_primesLE_inv_log_sub_isBigO`, `sum_primesLE_inv_log_isLittleO`, `sum_Icc_padicValNat_lt`, `maxPrimorialLe`, `cardFactors_sum_ge_mul_primeCounting`, `sum_cardFactors_le_explicit`, `log_longestEqualDivisorsRun_le_sqrt_explicit` |
| Section 4 (, `lem:5`, `lem:6`, `eq:7`–`eq:9`, `thm:2`) | [JacobsthalBrun.lean](Papers/arxiv_2301_04464/JacobsthalBrun.lean) | `sum_primesLE_id_sub_isBigO`, `sum_primesLE_id_isEquivalent`, `cardFactors_divisors_card_weighted_le`, `maxJacobsthalPrimorialLe`, `exists_consecutive_minFac_gt`, `log_longestEqualDivisorsRun_le_cbrt`, `log_longestEqualDivisorsRun_isBigO_cbrt` |
| Umbrella export | [Papers/arxiv_2301_04464/](Papers/arxiv_2301_04464/) | Exports all four modules above |
