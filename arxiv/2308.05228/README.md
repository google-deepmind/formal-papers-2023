# Arithmetic Progressions of Integers that are Relatively Prime to their Digital Sums

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2308.05228v1` under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with zero custom axioms, zero imported megatheorems, and zero
`sorry`s.

## Source & Attribution

- **Title**: *Arithmetic progressions of integers that are relatively prime to their digital sums*
- **Author(s)**: Ryan Blau, Joshua Harrington, Sarah Lohrey, Eliel Sosis, Tony W. H. Wong
- **Copyright**: Copyright © 2023 Ryan Blau, Joshua Harrington, Sarah Lohrey, Eliel Sosis, Tony W. H. Wong (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.05228 (`arXiv:2308.05228v1`); DOI: https://doi.org/10.1216/rmj.2026.56.13; *Rocky Mountain Journal of Mathematics* 56 (2026), 13–21
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Let $b \ge 2$ be an integer, and for $n \ge 1$ let $s_b(n)$ denote the sum of the digits in the
base-$b$ expansion of $n$. A positive integer $n$ is *$b$-Niven* if $s_b(n) \mid n$ and
*$b$-anti-Niven* if $\gcd(s_b(n), n) = 1$. Every definition, lemma, theorem, corollary, and open
conjecture in `arXiv:2308.05228v1` is formalized inside `namespace Papers.arxiv_2308_05228`:

- **Unconditional proofs under standard Lean axioms**: all proved results in Sections 2–4 are
  established unconditionally under standard Lean axioms, including the cited coprime-digit-sum
  multiple construction (`exists_mul_coprime_digitSum`), Dirichlet's theorem on primes in
  arithmetic progressions (from Mathlib's `Nat.forall_exists_prime_gt_and_modEq`), and the
  nonexistence of infinite $b$-anti-Niven arithmetic progressions (`not_exists_isInfiniteAntiNivenAP`).
- **Maximum-length convention**: to avoid boundedness preconditions when taking suprema (especially
  in Section 4 where upper bounds remain open), `maxAntiNivenAPLength b d` takes values in `ℕ∞`
  (`sSup (Nat.cast '' {t : ℕ | ∃ n, IsAntiNivenAP b n d t})`), accompanied by equivalence theorems
  connecting it to universal upper bounds (`maxAntiNivenAPLength_le_coe_iff`), existence of finite
  progressions (`coe_le_maxAntiNivenAPLength_iff`), and `IsGreatest` (`maxAntiNivenAPLength_eq_coe_iff_isGreatest`).
- **Open conjectures in Section 4**: Conjectures 4.3 and 4.4
  are defined as `Prop` predicates (`OddBaseEvenStepConjecture`,
  `EvenBaseOddStepAntiNivenConjecture`, and `EvenBaseOddStepNivenConjecture`, capturing both the
  $b$-anti-Niven attainability statement introduced in the preceding paragraph and the literal
  printed $b$-Niven wording of Conjecture 4.4).

## Section-to-Module Mapping

| Paper Section / Result | Lean Module | Main Declarations |
|:--- |:--- |:--- |
| Section 1 (Introduction: $s_b(n)$, $b$-Niven, $b$-anti-Niven $d$-APs) | `Papers/arxiv_2308_05228/Basic.lean` | `digitSum`, `exists_fin_sum_pow_and_digitSum_eq`, `IsNiven`, `IsNivenAP`, `IsInfiniteNivenAP`, `IsAntiNiven`, `IsAntiNivenAP`, `IsInfiniteAntiNivenAP`, `maxAntiNivenAPLength` |
| Section 2, Lemma 2.1 | `Papers/arxiv_2308_05228/Basic.lean` | `modEq_digitSum_of_dvd_sub_one`, `dvd_iff_dvd_digitSum`, `not_isAntiNiven_of_dvd_sub_one` |
| Section 2, Theorem 2.2 ($\gcd(n, d, b - 1) = 1$ criterion) | `Papers/arxiv_2308_05228/GeneralAP.lean` | `exists_mul_coprime_digitSum`, `exists_isAntiNiven_add_mul_iff` |
| Section 2, Theorem 2.3 (no infinite $b$-anti-Niven $d$-AP) | `Papers/arxiv_2308_05228/GeneralAP.lean` | `infinite_not_isAntiNiven_add_mul`, `not_isInfiniteAntiNivenAP`, `not_exists_isInfiniteAntiNivenAP` |
| Section 2, Theorem 2.4 | `Papers/arxiv_2308_05228/GeneralAP.lean` | `exists_isAntiNivenAP_of_length`, `infinite_isAntiNivenAP_of_length` |
| Section 2, Theorem 2.5 | `Papers/arxiv_2308_05228/Basic.lean` | `isAntiNivenAP_length_le_of_isLeast_prime`, `maxAntiNivenAPLength_le_of_isLeast_prime` |
| Section 3, Lemma 3.1 | `Papers/arxiv_2308_05228/Basic.lean` | `infinite_pow_modEq_self_prod_primes`, `infinite_two_le_pow_modEq_self_prod_primes`, `infinite_two_le_pow_succ_modEq_self_prod_primes` |
| Section 3, Theorem 3.2 | `Papers/arxiv_2308_05228/SmallStep.lean` | `isLeast_minFac_sub_one`, `infinite_isAntiNivenAP_one`, `maxAntiNivenAPLength_one`, `isGreatest_isAntiNivenAP_one`, `maxAntiNivenAPLength_one_and_infinite` |
| Section 3, Theorem 3.3 | `Papers/arxiv_2308_05228/SmallStep.lean` | `forall_int_ne_two_zpow_add_one_iff`, `exists_isLeast_odd_prime_dvd_sub_one`, `infinite_isAntiNivenAP_two`, `maxAntiNivenAPLength_two`, `isGreatest_isAntiNivenAP_two`, `maxAntiNivenAPLength_two_and_infinite` |
| Section 3, Theorem 3.4 | `Papers/arxiv_2308_05228/SmallStep.lean` | `isAntiNivenAP_length_le_ceil_add_two`, `maxAntiNivenAPLength_le_ceil_add_two`, `ceil_two_mul_div_add_two_lt_sub_two` |
| Section 3, Theorem 3.5 | `Papers/arxiv_2308_05228/BasePredStep.lean` | `isAntiNivenAP_sub_one_length_le_of_even`, `infinite_isAntiNivenAP_sub_one_of_even`, `maxAntiNivenAPLength_sub_one_of_even`, `isGreatest_isAntiNivenAP_sub_one_of_even`, `maxAntiNivenAPLength_sub_one_and_infinite_of_even` |
| Section 3, Corollary 3.6 | `Papers/arxiv_2308_05228/BasePredStep.lean` | `maxAntiNivenAPLength_two_one`, `isGreatest_isAntiNivenAP_two_one`, `infinite_isAntiNivenAP_two_one`, `maxAntiNivenAPLength_two_one_and_infinite` |
| Section 4, Theorem 4.1 | `Papers/arxiv_2308_05228/BasePredStep.lean` | `exists_isAntiNivenAP_two_of_eq_two_pow_add_one`, `le_maxAntiNivenAPLength_two_of_eq_two_pow_add_one` |
| Section 4, Theorem 4.2 | `Papers/arxiv_2308_05228/BasePredStep.lean` | `isAntiNivenAP_one_sub_one_of_prime_odd`, `le_maxAntiNivenAPLength_sub_one_of_prime_odd` |
| Section 4, Conjectures 4.3 & 4.4 | `Papers/arxiv_2308_05228/BasePredStep.lean` | `OddBaseEvenStepConjecture`, `maxAntiNivenAPLength_eq_of_oddBaseEvenStepConjecture`, `EvenBaseOddStepAntiNivenConjecture`, `EvenBaseOddStepNivenConjecture` |
| Paper Umbrella | `Papers/arxiv_2308_05228/` | Re-exports all modules above |
