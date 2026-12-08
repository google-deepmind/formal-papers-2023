# On Power Sums and the Kummer Congruences (`arXiv:2305.05522v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Samuel Goodman's preprint *"On Power Sums and the Kummer Congruences"* (`arXiv:2305.05522v1`). All compiled lemmas, corollaries, and theorems from `main.tex` are formalized inside `namespace Papers.arxiv_2305_05522` on canonical `Mathlib` and `PaperLib` carriers, with zero `sorry`s and strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *On Power Sums and the Kummer Congruences*
- **Author(s)**: Samuel Goodman
- **Copyright**: Copyright © 2023 Samuel Goodman (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.05522 (`arXiv:2305.05522v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Verification Scope

- **Unconditional scope:** Every theorem in `Papers.arxiv_2305_05522` is proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external axiomatized theorems or open-conjecture hypotheses.
- **Discrepancies documented:** Two minor boundary discrepancies in the source preprint (the $\pmod{p^{2a + v_p(r) + 1}}$ modulus of Lemma 1 at $r = 2$ and at $a = 1, (p - 1) \mid (r - 2), p \nmid (r - 1)$, and two small-exponent boundary cases of Corollary 2) are accompanied by compiling counterexamples and sharp repaired theorems in [Formalization Notes](#formalization-notes); all downstream proofs of the Kummer congruences and Theorem 3 go through unconditionally without extra hypotheses.

## Module Map

| Module | Source Section(s) | Main Declarations |
| :--- | :--- | :--- |
| [Preliminaries.lean](Papers/arxiv_2305_05522/Preliminaries.lean) | Intro; Lemmas 1–3; Thms 1, 3 defs | `vParam`, `dParam`, `modulusExp`, `goodmanPoly`, `residueMultiset`, `cosetResidueMultiset`, `lemma1_counterexample_five_two`, `lemma1_counterexample_five_fourteen`, `sum_Icc_pow_qModEq_bernoulli`, `sum_Icc_pow_qModEq_bernoulli_succ`, `sum_Icc_pow_modEq_zero`, `isModIntegral_bernoulli_div`, `padicValRat_bernoulli_div_nonneg` |
| [ShiftEquivariance.lean](Papers/arxiv_2305_05522/ShiftEquivariance.lean) | Section "Theorem 1" (shift & geom sums) | `goodmanPoly_eval_shift_eq`, `geomSumZ`, `geomSumZ_add_symm_dvd`, `cyclic_unit_generator`, `zmod_pow_sub_pow_dvd` |
| [StabilizerInclusion.lean](Papers/arxiv_2305_05522/StabilizerInclusion.lean) | Section "Theorem 1"; Corollary 1 | `goodmanPoly_eval_mul_equivariance`, `theorem1_pointwise`, `exists_pow_kPrime_eq_cast`, `theorem1_stabilizer`, `corollary1_coset_eq` |
| [PowerSumLinearity.lean](Papers/arxiv_2305_05522/PowerSumLinearity.lean) | Corollary 2; Section "Theorem 2" | `corollary2_counterexample_five`, `corollary2_counterexample_three_branch`, `corollary2_sum_dvd`, `theorem2_linearity` |
| [PolynomialValuations.lean](Papers/arxiv_2305_05522/PolynomialValuations.lean) | Lemma 4 | `goodmanPoly_iterate_derivative_eval`, `lemma4_deriv_pow_dvd`, `lemma4_deriv1_pow_dvd`, `lemma4_deriv1_padicValInt_of_lt`, `lemma4_deriv2_padicValInt_of_eq`, `lemma4_deriv2_pow_dvd_of_lt`, `lemma4_deriv3_padicValInt_of_eq_ne_three`, `lemma4_deriv3_pow_dvd_of_eq_three`, `lemma4_deriv3_pow_dvd_of_lt`, `lemma4_deriv_valuation` |
| [TaylorLifting.lean](Papers/arxiv_2305_05522/TaylorLifting.lean) | Corollary 3; Lemma 5 | `corollary3_taylor`, `corollary3_taylor_of_lt`, `lemma5_exists_unique_mod_pow`, `lemma5_card_high_deriv` |
| [BalancedMultisets.lean](Papers/arxiv_2305_05522/BalancedMultisets.lean) | Section "Theorem 3" ($j$-balanced setup) | `IsJBalanced`, `isJBalanced_iff`, `isJBalanced_zero`, `isJBalanced_add`, `isJBalanced_add_iff_right`, `isJBalanced_sum`, `isJBalanced_map_castHom`, `isJBalanced_of_dvd_stabilizer`, `mul_mem_stabilizer_of_isJBalanced`, `exists_orderOf_mem_stabilizer_of_isJBalanced` |
| [KummerCongruences.lean](Papers/arxiv_2305_05522/KummerCongruences.lean) | Intro; "The proof of the congruences" | `kummer_case_one_step`, `kummer_case_one`, `kummer_case_two_base`, `kummer_case_three_branch`, `kummer_ge_a`, `voronoi_kubota_leopoldt_kummer_congruence`, `kummer_congruence_classical` |
| [CosetBalancedness.lean](Papers/arxiv_2305_05522/CosetBalancedness.lean) | Section "Theorem 3" (Cases 1–2) | `residueMultiset_map_val_eq_sum`, `residueMultiset_card`, `isJBalanced_card_dvd`, `residueMultiset_not_isJBalanced_succ`, `cosetResidueMultiset_isJBalanced_of_lt`, `residueMultiset_isJBalanced_of_lt`, `cosetResidueMultiset_not_one_balanced_of_eq`, `residueMultiset_not_one_balanced_of_eq` |
| [StabilizerClassification.lean](Papers/arxiv_2305_05522/StabilizerClassification.lean) | Section "Theorem 3" | `pow_dParam_eq_one_of_coprime_mem_stabilizer`, `theorem3_stabilizer_iff`, `theorem3_stabilizer_eq`, `theorem3_stabilizer_card`, `theorem3_stabilizer_card_witness_lt`, `theorem3_stabilizer_card_witness_eq` |
| [Papers/arxiv_2305_05522/](Papers/arxiv_2305_05522/) | Full paper root export | Re-exports all ten submodules above |

## Canonical Upstream Carriers Reused

- **`Mathlib`**: `bernoulli`, `bernoulli'`, `sum_Ico_pow`, `Bernoulli.vonStaudt_clausen`, `padicValNat`, `padicValInt`, `padicValRat`, `(ZMod M)ˣ`, `ZMod.castHom`, `ZMod.unitsMap`, `ZMod.isCyclic_units_of_prime_pow`, `Polynomial ℤ`, `hasseDeriv`, `taylor`, `MulAction.stabilizer`.
- **`PaperLib`**: `Rat.IsModIntegral`, `Rat.QModEq`, `Rat.qModEq_mul_prime_pow_zero`, `Rat.QModEq.mul_prime_pow_modulus`, `Rat.QModEq.cancel_natCast_modulus` (via `PaperLib.NumberTheory.Supercongruence.Wolstenholme`).

## Formalization Notes

This section records two boundary statement discrepancies in the compiled source preprint `main.tex` (`arXiv:2305.05522v1`, Samuel Goodman, *"On Power Sums and the Kummer Congruences"*), together with machine-checked counterexamples and sharp repaired formulations.

### 1. Lemma 1 (`main.tex`, Subsection "Lemma 1", lines 17–18)

- **Compiled claim**: For every prime $p > 3$, positive integer $a$, and positive even integer $r$,
  $$\sum_{n=1}^{p^a} n^r \equiv p^a B_r \pmod{p^{2a + v_p(r) + 1}}.$$
- **Discrepancy**: The congruence modulo $p^{2a + v_p(r) + 1}$ fails in two regimes under the stated hypotheses:
  1. **$r = 2$ (all primes $p > 3$ and integers $a \ge 1$)**: From the Faulhaber expansion $\sum_{n=1}^{N} n^2 = N B_2 + \frac{1}{2} N^2 + \frac{1}{3} N^3$, taking $N = p^a$ leaves the $j = 1$ remainder term $\frac{1}{2} p^{2a}$, whose $p$-adic valuation is $2a < 2a + v_p(2) + 1 = 2a + 1$.
  2. **$a = 1$, $r > 2$ even, $(p - 1) \mid (r - 2)$, and $p \nmid (r - 1)$**: The $j = 2$ Faulhaber remainder term is $B_{r-2} \frac{r(r-1)}{6} p^{3a}$. By the von Staudt–Clausen theorem, $(p - 1) \mid (r - 2)$ implies $v_p(B_{r-2}) = -1$, so at $a = 1$ this term has $p$-adic valuation $3(1) + v_p(r) - 1 = 2 + v_p(r) < 3 + v_p(r) = 2(1) + v_p(r) + 1$.
- **Compiling counterexamples** (`Preliminaries.lean`):
  - `Papers.arxiv_2305_05522.lemma1_counterexample_five_two` ($p = 5, a = 1, r = 2$):
    $\sum_{n=1}^5 n^2 - 5 B_2 = 55 - \frac{5}{6} = \frac{325}{6} = \frac{5^2 \cdot 13}{6} \not\equiv 0 \pmod{5^3}$.
  - `Papers.arxiv_2305_05522.lemma1_counterexample_five_fourteen` ($p = 5, a = 1, r = 14$):
    $\sum_{n=1}^5 n^{14} - 5 B_{14} = \frac{38260502575}{6} = \frac{5^2 \cdot 1530420103}{6} \not\equiv 0 \pmod{5^3}$.
- **Sharp repairs & impact on main proofs** (`Preliminaries.lean`, `KummerCongruences.lean`):
  - `sum_Icc_pow_qModEq_bernoulli` proves the unconditional congruence $\sum_{n=1}^{p^a} n^r \equiv p^a B_r \pmod{p^{2a + v_p(r)}}$ for all primes $p > 3$, $a \ge 1$, and even $r \ge 2$.
  - `sum_Icc_pow_qModEq_bernoulli_succ` proves the full $\pmod{p^{2a + v_p(r) + 1}}$ congruence under the sharp extra hypothesis $r > 2$ and ($a \ge 2 \vee (p - 1) \nmid (r - 2) \vee p \mid (r - 1)$).
  - In Section "The proof of the congruences", Cases 2 and 3 only require the unconditional modulus $p^{2a + v_p(r)}$. In Case 1 ($v_p(r) < a$), the $r = 2$ and $a = 1, (p - 1) \mid (r - 2)$ discrepancies cancel identically between the $i = 0$ term, the $i = p$ term, and $-p^r \sum_{m=1}^{p^{a-1}} m^r$ modulo $p^{2a + v_p(r) + 1}$ (`case_one_boundary_cancel`), while the $1 \le i \le p - 1$ terms need only the unconditional modulus $p^{2a + v_p(r)}$ because $p \mid \binom{p}{i}$. Thus the main Voronoi / Kubota–Leopoldt and classical Kummer congruences hold unconditionally as stated.

### 2. Corollary 2 (`main.tex`, Subsection "Corollary 2", line 33)

- **Compiled claim**: Let $p$ be an odd prime and $a, b, t$ be nonnegative integers (with $0 \le v \le t$ from Theorem 1) such that $p^{a+t} \mid b$ and $(p - 1) \nmid b$. Then
  $$\sum_{n=1}^{p^{a+1}} n^b \left(n^{p^{a+t}(p-1)} - 1\right)^2 \equiv 0 \pmod{p^{3a + t + v + 2}}.$$
- **Discrepancy**: In the small-exponent regime $b < 3a + t + v + 2$, the $n = p$ term contributes $p^b (p^{p^{a+t}(p-1)} - 1)^2 \equiv p^b \pmod{p^{b+1}}$, which does not vanish modulo $p^{3a + t + v + 2}$ in the following two boundary cases:
  1. $(a, t, b) = (0, 0, 1)$ (for any odd prime $p$ and $v = 0$), where the $n = p$ term has $p$-adic valuation $1 < 3(0) + 0 + v + 2 = v + 2$;
  2. $(p, a, t, b, v) = (3, 0, 1, 3, 1)$, where the sum has $3$-adic valuation $3 < 3(0) + 1 + 1 + 2 = 4$ (whereas for $p = 3, a = 0, t = 1, b = 3, v = 0$, divisibility by $3^3$ holds; and for $(p, a, t, b, v) = (3, 1, 0, 3, 0)$, direct evaluation confirms $3^5 \mid \sum_{n=1}^9 n^3 (n^6 - 1)^2$).
- **Compiling counterexamples** (`PowerSumLinearity.lean`):
  - `Papers.arxiv_2305_05522.corollary2_counterexample_five`: for every $v \ge 0$,
    $5^{2 + v} \nmid \sum_{n=1}^5 n^1 (n^4 - 1)^2 = 2226630 = 5 \cdot 445326$.
  - `Papers.arxiv_2305_05522.corollary2_counterexample_three_branch`:
    $3^4 \nmid \sum_{n=1}^3 n^3 (n^6 - 1)^2 = 14341320 = 3^3 \cdot 531160$.
- **Sharp repair & impact on main proofs** (`PowerSumLinearity.lean`):
  - `corollary2_sum_dvd` proves the congruence for all odd primes $p$ and nonnegative $a, b, t, v$ satisfying $v \le t$, $p^{a+t} \mid b$, and $(p - 1) \nmid b$, excluding the two sharp boundary cases $(a = 0 \land t = 0 \land b = 1)$ and $(p = 3 \land a = 0 \land t = 1 \land b = 3 \land v = 1)$.
  - Theorem 2 assumes $2 p^{2a+1} \mid k$, so every exponent $(k + p^a(p - 1) m) p^t$ in Theorem 2 is even and never equals $1$ or $3$; thus Theorem 2 and all downstream applications hold unconditionally.
