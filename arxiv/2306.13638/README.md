# Some New Primality Criteria Based on Lucas Sequences (`arXiv:2306.13638v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Konstantinos Gaitanas, *Some new primality criteria based on Lucas sequences* (`arXiv:2306.13638v1`).

## Formalization Notes

1. **Sign-symmetric `n = 12` exception in Theorem 4.4 (Section 4.1)**:
   - **Compiled statement**: *"Suppose that $P^2-4Q>0$. If $n\neq 1, 2, 6$, $U_n$ has a prime divisor $p$, such that $p\nmid U_m$, for every $m<n$. The only exception is $U_{12}(1, -1)=F_{12}=144$."*
   - **Note**: Under the paper's standing assumptions ($P, Q \in \mathbb{Z}$ coprime and $P^2 - 4Q > 0$), the sign-reversed pair $(P, Q) = (-1, -1)$ also satisfies $\gcd(-1, -1) = 1$ and $(-1)^2 - 4(-1) = 5 > 0$ (Carmichael's 1913 classification normalizes $P > 0$ up to $U_n(-P, Q) = (-1)^{n-1} U_n(P, Q)$). At $n = 12$, $U_{12}(-1, -1) = -144$, whose prime divisors $2$ and $3$ already divide $U_3(-1, -1) = 2$ and $U_4(-1, -1) = -3$.
   - **Formalization**:
     - Counterexample verified in `Papers.arxiv_2306_13638.lucasU_neg_one_neg_one_twelve_no_primitive_divisor` (`CarmichaelAndLegendre.lean`).
     - Amended statement excluding both `(P, Q) = (1, -1)` and `(P, Q) = (-1, -1)` at `n = 12` proved in `Papers.arxiv_2306_13638.exists_prime_dvd_lucasU_and_forall_lt_not_dvd_of_real` (`CarmichaelAndLegendre.lean`).

## Source & Attribution

- **Title**: *Some new primality criteria based on Lucas sequences*
- **Author(s)**: Konstantinos Gaitanas
- **Copyright**: Copyright © 2023 Konstantinos Gaitanas (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.13638 (`arXiv:2306.13638v1`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

Every definition, identity, lemma, proposition, theorem, corollary, and concluding remark in `arXiv:2306.13638v1` is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Primality domain (`2 ≤ n`)**: Theorems 4.3 and 4.6 characterize primality of positive integers and tacitly exclude `n = 0, 1` (where the empty sum `0` is divisible by `2^1 - 1 = 1` and `F_1 = 1`).
- **Sign-symmetric `n = 12` exception in Theorem 4.4**: Theorem 4.4 states that `(P, Q) = (1, -1)` at `n = 12` is the sole exception to the existence of a primitive prime divisor when `P^2 - 4Q > 0`. Under the paper's standing assumptions (`gcd(P, Q) = 1` and `P^2 - 4Q > 0`), `(P, Q) = (-1, -1)` at `n = 12` also gives `U_{12}(-1, -1) = -144` without a primitive prime divisor (`## Formalization Notes`).

## Module Map

- [`Papers/arxiv_2306_13638/`](Papers/arxiv_2306_13638/) — root export module importing all four submodules.
- [`Basic.lean`](Papers/arxiv_2306_13638/Basic.lean) — Binet formulas, fundamental Lucas identities (Theorem 2.1, parts (1)–(3)), strong divisibility (`gcd_lucasU`), parity-split congruences (Lemma 3.1, Eqs. (1)–(2); Lemma 3.2, Eqs. (3)–(5)), parity-bit congruences (Corollary 3.3, Eqs. (6)–(7)), the law of repetition, and the shifted congruence modulo `U_k`.
- [`Congruences.lean`](Papers/arxiv_2306_13638/Congruences.lean) — general quotient congruence modulo `U_n` (Theorem 4.1) and specializations to Fibonacci and Mersenne sequences (Theorem 4.2, Eqs. (19)–(22)).
- [`CarmichaelAndLegendre.lean`](Papers/arxiv_2306_13638/CarmichaelAndLegendre.lean) — Carmichael's primitive prime divisor theorem for real Lucas sequences (Theorem 4.4), the sign-symmetric `n = 12` counterexample, and Legendre-index divisibility `p ∣ F_{p - (5/p)}` with the primitive divisor lower bound `n - 1 ≤ p` (Theorem 4.5).
- [`PrimalityCriteria.lean`](Papers/arxiv_2306_13638/PrimalityCriteria.lean) — totient fiber counting, the Mersenne quotient sum primality criterion (Theorem 4.3; proof Eqs. (23)–(24)), the Fibonacci quotient sum primality criterion for `n ≡ 1 [MOD 4]` with `n ∉ {9, 25}` (Theorem 4.6, establishing the congruence in Eq. (25)), and unconditional vanishing modulo `F_n` for `n ≡ 3 [MOD 4]` (Section 4.1, Remark 1).

## Statement Correspondence

| Paper Reference | Lean Declaration (`namespace Papers.arxiv_2306_13638`) |
|:--- |:--- |
| Section 1 (Binet formulas) | `lucasU_eq_div_sub_pow`, `lucasV_eq_add_pow_of_roots` |
| Theorem 2.1 (parts (1)–(3)) | `lucasU_add_eq_sub`, `lucasV_eq_two_mul_lucasU_succ_sub`, `lucasV_sq_sub_disc_mul_lucasU_sq` |
| Section 2 (Strong divisibility) | `gcd_lucasU`, `lucasU_dvd_of_dvd`, `isCoprime_lucasU_div_gcd` |
| Section 2 (Totient fiber count) | `card_Ico_gcd_eq_totient` |
| Lemma 3.1 (Eqs. (1)–(2)) | `lucasU_mul_succ_div_eq`, `lucasU_mul_div_modEq` |
| Lemma 3.2 (Eqs. (3)–(5)) | `lucasU_mul_add_two_add_one_modEq`, `lucasU_mul_add_one_modEq` |
| Corollary 3.3 (Eqs. (6)–(7)) | `parityBit`, `lucasU_mul_div_modEq_parityBit`, `lucasU_mul_add_one_modEq_parityBit` |
| Section 3 (Applications) | `lucasU_mul_modEq_sq`, `pow_succ_dvd_lucasU_mul`, `lucasU_mul_add_modEq` |
| Theorem 4.1 | `lucasU_mul_div_modEq_lucasU` |
| Theorem 4.2 (Eqs. (19)–(22)) | `fib_mul_add_one_modEq`, `fib_mul_div_modEq`, `fib_mul_div_modEq_fib`, `mersenne_mul_div_modEq` |
| Theorem 4.3 (proof Eqs. (23)–(24)) | `mersenne_quotient_sum_modEq_totient`, `mersenne_quotient_sum_twelve_modEq`, `mersenne_quotient_sum_dvd_iff_prime` |
| Theorem 4.4 | `exists_prime_dvd_lucasU_and_forall_lt_not_dvd_of_real`, `exists_prime_dvd_fib_of_ne_six_twelve`, `exists_prime_dvd_mersenne_of_ne_six` |
| Theorem 4.5 | `prime_dvd_fib_sub_legendreSym`, `sub_one_le_prime_of_fib_primitive` |
| Theorem 4.6 (congruence in Eq. (25)) | `fib_quotient_sum_modEq_totient_of_mod_four_eq_one`, `fib_quotient_sum_dvd_iff_prime` |
| Section 4.1, Remark 1 | `sum_Ico_coprime_neg_one_pow_eq_zero`, `fib_quotient_sum_modEq_zero_of_mod_four_eq_three` |
