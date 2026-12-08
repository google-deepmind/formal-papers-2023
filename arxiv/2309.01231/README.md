# Formalization of *Two Games on Arithmetic Functions: SALIQUANT and NONTOTIENT*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record statement discrepancies found in the compiled text of `Games_Crew.tex` (`arXiv:2309.01231v1`, `2023-09-03`), together with Lean 4 counterexamples in [`Errata.lean`](Papers/arxiv_2309_01231/Errata.lean) and repaired formalizations in [`Nontotient.lean`](Papers/arxiv_2309_01231/Nontotient.lean) and [`Fundamental.lean`](Papers/arxiv_2309_01231/Fundamental.lean).

1. **Theorem 4.2 (two-prime NONTOTIENT parity statement, lines 491–497, and Mersenne prime remark at line 503)**:
   - **Note**: In both parts (a) and (b) of Theorem 4.2, the parity condition is written with the prime `q` in place of the exponent `k` (`"q is even"` in part (a) and `"q + l is even"` in part (b)), even though the proof computes the exact game length as $k + l b$. In addition, the standing assumption $k \ge 1$ (needed for $p^{k-1} q^{l-1} (p + q - 1)$ in the first step) is left implicit, and the subsequent remark applying part (b) to every Mersenne prime pair $(2, 2^p - 1)$ includes $p = 2$, where $b = 2$ is even rather than odd.
   - **Lean counterexamples**:
     - `nontotient_even_exp_original_counterexample` (`p = 2, q = 3, b = 2, k = 2, l = 1`): `nontotientSG (2 ^ 2 * 3 ^ 1) = 0` while `q = 3` is odd (and `nontotient_even_exp_three_seven_counterexample` for `(3, 7)`).
     - `nontotient_even_exp_k_zero_counterexample` (`k = 0, l = 1`): `Even 0` holds, yet `nontotientSG (2 ^ 0 * 3 ^ 1) ≠ 0`, showing $k \ge 1$ is required.
     - `nontotient_odd_exp_original_counterexample` (`p = 2, q = 7, b = 3, k = 2, l = 1`): `Even (7 + 1)` holds, yet `nontotientSG (2 ^ 2 * 7 ^ 1) ≠ 0`.
     - `nontotient_mersenne_two_counterexample` and `nontotient_mersenne_two_original_not_iff` (`p = 2, 2 ^ 2 - 1 = 3`): both the repaired odd-exponent criterion `Even (k + l)` (`k = 2, l = 1`) and the printed `Even (q + l)` (`k = 1, l = 1`) fail at $p = 2$.
   - **Amended statements**: `nontotientSG_prime_pow_mul_of_even_repaired` ($1 \le k \implies (\mathcal{SG}(p^k q^l) = 0 \iff 2 \mid k)$ for even $b$), `nontotientSG_prime_pow_mul_of_odd_repaired` ($1 \le k \implies (\mathcal{SG}(p^k q^l) = 0 \iff 2 \mid k + l)$ for odd $b$), and `nontotientSG_two_pow_mul_mersenne_pow` (for odd Mersenne primes with $p \ne 2$).

2. **Composite pair `(11, 14631)` in the prime-pair list (line 503)**:
   - **Note**: Under the section's convention that $p, q$ represent primes (line 488), the listed pair `(11, 14631)` satisfies $11^4 - 11 + 1 = 14631$, but $14631 = 3 \times 4877$ is composite rather than prime.
   - **Lean verification**: `pair_11_14631_not_prime` proves `11 ^ 4 - 11 + 1 = 14631 ∧ ¬ Nat.Prime 14631 ∧ 14631 = 3 * 4877`, and `pair_11_14631_nontotientStep` verifies `nontotientStep (11 * 14631) = 63421 ≠ 11 ^ 4`.

3. **Table 1 entry at `b = 4, m = 0` (line 344)**:
   - **Note**: Evaluating `saliquantFormula a 4 0 = (2a + 1) * 2^3 - a - 1` yields `15a + 7`, whereas the printed entry in Table 1 is `5a + 7`.
   - **Lean verification**: `saliquant_fundamental_b4_m0_eq` proves `(0 / (2 * 0 + 1)) * ((2 * a + 1) * 2 ^ 4 - 1) + (1 / (2 * 0 + 1)) * ((2 * a + 1) * 2 ^ 3 - a - 1) = 15 * a + 7`, and `saliquant_table_b4_m0_counterexample` verifies at $a = 1$ that `(2 * 1 + 1) * 2 ^ 4 = 48` has `saliquantSG 48 = 22 ≠ 5 * 1 + 7`.

4. **Minimal element of the dyadic class set $S_i$ in the proof of Theorem 4.8 (line 566)**:
   - **Note**: The proof of Theorem 4.8 for $S_i = \{C(n) \mid 2^{i-1} \le n \le 2^i \text{ and } n \text{ is even}\}$ states that the minimal element of $S_i$ is $i$, citing the lower bound from Lemma 4.6 (whose hypothesis is strict: $2^{i-1} < n \le 2^i$). Because $S_i$ uses the non-strict lower bound $2^{i-1} \le n$, for every $i \ge 2$ the even endpoint $n = 2^{i-1}$ lies in $[2^{i-1}, 2^i]$ and contributes $C(2^{i-1}) = i - 1 < i$.
   - **Lean verification & repaired interval characterization**: `nontotientInterval_min_at_two` (`1 ∈ nontotientInterval 2`) and `nontotientInterval_min_general` (`i - 1 ∈ nontotientInterval i ∧ i - 1 < i` for `i ≥ 2`) establish the counterexample, `nontotientInterval_le_of_mem` proves the lower bound `i - 1 ≤ k` for `i ≥ 2`, and `nontotientInterval_eq_Icc` (together with `nontotientInterval_ordConnected`) establishes the exact lower endpoint `if i = 1 then 1 else i - 1` and the full interval characterization for all `i ≥ 1`.

5. **Minor phrasing note in Section 3 Conjecture 2 (line 421)**:
   - The introductory sentence preceding Conjecture 2 writes *"all but a finite number of values are non-zero"*, whereas the displayed conjecture immediately following it asserts that for each $a > 0$, $M(a, b) = 0$ for all sufficiently large $b$ (so only finitely many values of $b$ give $M(a, b) \ne 0$). The formalization `SaliquantEventualZeroConjecture` follows the displayed conjecture.

## Source & Attribution

- **Title**: *Two Games on Arithmetic Functions: SALIQUANT and NONTOTIENT*
- **Author(s)**: Paul Ellis, Jason Shi, Thotsaporn Aek Thanatipanonda, Andrew Tu
- **Copyright**: Copyright © 2023 Paul Ellis, Jason Shi, Thotsaporn Aek Thanatipanonda, Andrew Tu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.01231 (`arXiv:2309.01231v1`, `2023-09-03`); arXiv math.NT, math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory formalizes the mathematical definitions, lemmas, theorems, and corollaries of `Games_Crew.tex` (`arXiv:2309.01231v1`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), inside `namespace Papers.arxiv_2309_01231`.

### Formalization Boundaries

- **Proved results**: Every lemma, proposition, theorem, and corollary in Sections 1–4 of the compiled LaTeX source is formalized and proved under standard Lean axioms, using the amended forms documented in `## Formalization Notes` where the printed statements require minor hypothesis or variable adjustments.
- **Open conjectures**: Section 3 Conjectures 1 and 2 are formalized purely as `Prop` predicates (`SaliquantDensityConjecture` and `SaliquantEventualZeroConjecture`) and never assumed as axioms; conditional consequences and unconditionally proved special cases (`a ∈ {0, 1, 2, 4}`) are verified alongside them.
- **Experimental plots and large finite tables**: The scatter plot `SaliquantLabels.jpg` referenced in Figure 1 is not included in the arXiv source archive, and the large empirical tables (`a ≤ 5000`, `2000`, `1000` in Table 1 and higher-`b` columns in Table 2) are not enumerated computationally. Initial Sprague–Grundy and class tables (`saliquantSG` on `0..42`, `nontotientClass` on `1..20`, `30`, `32`) and algebraic benchmarks in Table 2 (`b = 1` for `3 ≤ a ≤ 11`, `M(3, 2) = 0`, `M(4, b) = 0`, `M(10, b) ∈ {0, 1}`) are proved.

## Section-to-Module Mapping

| Source Section | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 1 (Introduction & game rules) | [`Defs.lean`](Papers/arxiv_2309_01231/Defs.lean) | `saliquantDigraph`, `saliquantPGameSG`, `saliquantSG`, `nontotientStep`, `nontotientDigraph`, `nontotientClass`, `nontotientSG`, `saliquantSG_table_42`, `nontotientClass_table_20` |
| Section 2 (Let's play SALIQUANT!) | [`Saliquant.lean`](Papers/arxiv_2309_01231/Saliquant.lean) | `saliquantSG_of_odd`, `two_mul_saliquantSG_lt`, `saliquantSG_two_mul_le_of_three_dvd`, `saliquantSG_four_mul_le_of_five_dvd`, `saliquantSG_minFac_le`, `le_four_mul_saliquantSG_add_two`, `dvd_of_saliquantSG_two_mul_add`, `saliquantSG_two_mul_prime`, `saliquantSG_two_mul_prime_mul_prime`, `saliquantSG_two_mul_prime_of_mod_six`, `infinite_saliquantSG_eq_sub_two_div_four`, `saliquantSG_odd_mul_two_pow_small`, `saliquantSG_two_pow`, `saliquantSG_21_mul_two_pow`, `saliquantSG_two_mul_mersenne_prime` |
| Section 3 (Fundamental Theorem, density, `M(a,b)`, conjectures) | [`Fundamental.lean`](Papers/arxiv_2309_01231/Fundamental.lean) | `saliquantFormula`, `not_exists_int_saliquantFormula_zero`, `tendsto_saliquantFormula_zero_real`, `saliquantSG_odd_mul_two_pow_eq_divisor`, `saliquantSG_odd_mul_two_pow_formula`, `saliquantSG_odd_mul_two_pow_bounds`, `saliquantSG_four_mul_add_two_formula`, `saliquantSet`, `upperNaturalDensity_saliquantSet_le`, `saliquantParam`, `saliquantParam_table_checks`, `SaliquantDensityConjecture`, `SaliquantEventualZeroConjecture` |
| Section 4 (NONTOTIENT) | [`Nontotient.lean`](Papers/arxiv_2309_01231/Nontotient.lean) | `even_totient_and_nontotientStep_parity`, `nontotientStep_prime_pow`, `nontotientClass_prime_pow`, `nontotientSG_prime_pow_eq_zero_iff`, `nontotientSG_prime_pow_mul_of_even_repaired`, `nontotientSG_prime_pow_mul_of_odd_repaired`, `nontotientSG_two_pow_mul_mersenne_pow`, `nontotientSG_two_pow_mul_five`, `nontotientClass_four_mul`, `nontotientSG_four_mul`, `le_nontotientClass_of_two_pow_lt`, `nontotientClass_two_mul_prime`, `nontotientInterval`, `nontotientInterval_eq_Icc`, `nontotientInterval_ordConnected` |
| Formalization notes counterexamples | [`Errata.lean`](Papers/arxiv_2309_01231/Errata.lean) | `nontotient_even_exp_original_counterexample`, `nontotient_odd_exp_original_counterexample`, `nontotient_mersenne_two_counterexample`, `pair_11_14631_not_prime`, `pair_11_14631_nontotientStep`, `saliquant_table_b4_m0_counterexample`, `nontotientInterval_min_at_two`, `nontotientInterval_min_general` |
| Umbrella re-export | [`Papers/arxiv_2309_01231/`](Papers/arxiv_2309_01231/) | Re-exports all five modules under `Papers.arxiv_2309_01231` |

Reusable game-digraph Sprague–Grundy and height foundations (`Digraph.grundy`, `Digraph.height`) live in `PaperLib.Combinatorics.ImpartialGame.Grundy`, and asymptotic/upper density lemmas (`upperNaturalDensity`, `lowerAsymptoticDensity`, `HasAsymptoticDensity`) live in `PaperLib.Combinatorics.Additive.ProgressionDensity`.
