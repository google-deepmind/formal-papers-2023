# A New Characterization for the Lucas–Carmichael Integers and Sums of Base-$p$ Digits (`arXiv:2311.08012v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Sridhar Tamilvanan and Subramani Muthukrishnan, *A new characterization for the Lucas-Carmichael integers and sums of base-$p$ digits* (`arXiv:2311.08012v3`, `main.tex`).

## Formalization Notes

Statement discrepancies and formalization notes for Sridhar Tamilvanan and Subramani Muthukrishnan, *A new characterization for the Lucas-Carmichael integers and sums of base-$p$ digits* (`arXiv:2311.08012v3`, `main.tex`).

### Note

#### 1. Omitted Compositeness and $n > 1$ Conditions in Proposition 3.1

- **Source location**: `main.tex:173–178` (Proposition 3.1).
- **Source statement**:
  > An integer $n > 1$ is a Lucas-Carmichael integer if and only if $n$ is square-free and $S_{p+2}(n+2)\equiv 1 \pmod{p+1}$ for every prime divisor $p$ of $n$. That is,
  > $$\mathcal{L_C}=\Big\{ n\in \mathcal{S}~:~ p~|~n~\Longrightarrow~  S_{p+2}(n+2)\equiv 1 \pmod{p+1}\Big\}.$$
  > Here, $\mathcal{L_C}$ and $\mathcal{S}$ denote the set of all Lucas-Carmichael integers and positive square-free integers, respectively.
- **Note**:
  1. By Definition 1.3 (`main.tex:127–129`), a Lucas–Carmichael integer is a *composite* square-free positive integer $m$ satisfying $(p + 1) \mid (m + 1)$ for every prime $p \mid m$. In the prose equivalence of Proposition 3.1, the compositeness condition ($n$ is not prime) is omitted: every prime $q$ satisfies $q > 1$, is square-free, and has a unique prime divisor $p = q$, for which $S_{q+2}(q+2) = 1 \equiv 1 \pmod{q+1}$, yet $q$ is prime and hence not a Lucas–Carmichael integer.
  2. In the displayed set identity, both $n > 1$ and compositeness are omitted: $n = 1$ belongs to the set $\mathcal{S}$ of positive square-free integers and vacuously satisfies the implication over prime divisors $p \mid 1$, yet $1 \notin \mathcal{L_C}$.
- **Lean counterexamples**:
  - `Papers.arxiv_2311_08012.prop3_1_counterexample_prime` (`Papers/arxiv_2311_08012/Characterization.lean`) proves that every prime $q$ satisfies $1 < q$, `Squarefree q`, and `Nat.digitSum (p + 2) (q + 2) ≡ 1 [MOD (p + 1)]` for all prime $p \mid q$, while `¬ IsLucasCarmichael q` (specialized to $q = 3$ in `prop3_1_counterexample_three`).
  - `Papers.arxiv_2311_08012.prop3_1_set_counterexample_one` (`Papers/arxiv_2311_08012/Characterization.lean`) proves that $n = 1$ is a positive square-free integer satisfying the prime-divisor congruence vacuously while `¬ IsLucasCarmichael 1`.
- **Amended formalization**:
  - `Papers.arxiv_2311_08012.isLucasCarmichael_iff_digitSum` adds the compositeness hypothesis `(hcomp : ¬ n.Prime)`.
  - `Papers.arxiv_2311_08012.setOf_isLucasCarmichael_eq` includes `1 < n ∧ ¬ n.Prime` in the set comprehension.

#### 2. Omitted Factor $m$ in the Displayed Moduli of Examples 4.1 and 4.2

- **Source location**: `main.tex:438, 476` (Examples 4.1 and 4.2).
- **Source statement**:
  - Example 4.1 (`line 438`) prints $U_5'(m) \equiv -1 \pmod{396 r_i + p_i + 1}$ with $R = 396$.
  - Example 4.2 (`line 476`) prints $U_7'(m) \equiv -1 \pmod{432 r_i + p_i + 1}$ with $R = 432$.
- **Note**: Theorem 4.3 (`line 391`) states the modulus as $r_i R m + p_i + 1$. In Examples 4.1 and 4.2, the factor $m$ is omitted from the modulus:
  - In Example 4.1 at $m = 2$ and $i = 1$ ($r_1 = 3, p_1 = 5$), the printed modulus is $396 \cdot 3 + 5 + 1 = 1194 = 6 \cdot 199$, whereas $U_5'(2) + 1 = 2381 \cdot 3175 \cdot 7145 \cdot 9527 \cdot 17467 + 1 = 8988347276935688376 \equiv 606 \not\equiv 0 \pmod{1194}$ (failing modulo $199$, since $U_5'(2) + 1 \equiv 9 \not\equiv 0 \pmod{199}$).
  - In Example 4.2 at $m = 2$ and $i = 1$ ($r_1 = 4, p_1 = 7$), the printed modulus is $432 \cdot 4 + 7 + 1 = 1736 = 56 \cdot 31$, whereas $U_7'(2) + 1 = 3463 \cdot 5195 \cdot 7793 \cdot 10391 \cdot 13855 \cdot 23381 \cdot 31175 + 1 \equiv 1032 \not\equiv 0 \pmod{1736}$ (failing modulo $31$, since $U_7'(2) + 1 \equiv 9 \not\equiv 0 \pmod{31}$).
- **Lean counterexamples**:
  - `Papers.arxiv_2311_08012.example4_1_modulus_counterexample` (`Papers/arxiv_2311_08012/Structure.lean`) proves `¬ (396 * 3 + 5 + 1 ∣ U5' 2 + 1)`.
  - `Papers.arxiv_2311_08012.example4_2_modulus_counterexample` (`Papers/arxiv_2311_08012/Structure.lean`) proves `¬ (432 * 4 + 7 + 1 ∣ U7' 2 + 1)`.
- **Amended formalization**: `Papers.arxiv_2311_08012.U5'_modEq` and `Papers.arxiv_2311_08012.U7'_modEq` (`Papers/arxiv_2311_08012/Structure.lean`) state and prove the congruences with the exact moduli $396 r_i m + p_i + 1$ and $432 r_i m + p_i + 1$ given by Theorem 4.3.

#### 3. Coefficient of $(q + 2)^6$ in Lemma 4.3

- **Source location**: `main.tex:489` (Lemma 4.3).
- **Source statement**: In the base-$(q + 2)$ expansion of $U_7'(m) + 2$, the term of degree $6$ is printed as $(2592 m - 1644)(q + 2)^6$.
- **Note**: Expanding $U_7'(m) + 2 = (1728 m + 7)(2592 m + 11)(3888 m + 17)(5184 m + 23)(6912 m + 31)(11664 m + 53)(15552 m + 71) + 2$ in powers of $q + 2 = 2592 m + 13$ gives $(2592 m - 1633)(q + 2)^6$, differing by $11(q + 2)^6$. At $m = 0$ ($q = 11$), $U_7'(0) + 2 = 3512071873$, whereas the printed polynomial evaluates to $3458976974$; furthermore, summing the printed coefficients yields $7776 m + 26 = 3q - 7$ rather than the $3q + 4$ stated in Corollary 4.3 (`line 520`).
- **Lean counterexample**: `Papers.arxiv_2311_08012.lemma0_9_q_coeff_counterexample` (`Papers/arxiv_2311_08012/Infinitude.lean`) proves that at $m = 0$, `(U7' 0 + 2 : ℤ)` is not equal to the printed polynomial expression.
- **Amended formalization**: `Papers.arxiv_2311_08012.lemma0_9` and `Papers.arxiv_2311_08012.cor4_3` (`Papers/arxiv_2311_08012/Infinitude.lean`) use the exact coefficient `2592 * m - 1633` on `(q + 2) ^ 6`, recovering `Nat.digitSum (q + 2) (n + 2) = 3 * q + 4` in Corollary 4.3.

### Formalization Notes

- **Lemma 2.1 (`main.tex:144–146`)**: States $S_{m+1}(n+1) \equiv n+1 \pmod{m}$ under the hypothesis $n > m$; the congruence holds for all $m \ge 1$ and $n \ge 0$ (`Nat.digitSum_modEq`), and `Papers.arxiv_2311_08012.digitSum_succ_modEq_succ` preserves `hmn : m < n` to match the source statement verbatim.
- **Proposition 3.2 (`main.tex:205`)**: The proof deduces that $n + 1$ is even from $(p + 1) \mid (n + 1)$ for a prime factor $p \mid n$; this step requires $p \ne 2$, which follows because an even square-free composite integer $n$ possesses an odd prime divisor $p$. Our proof of `IsLucasCarmichael.odd` establishes $p \ne 2$ explicitly.
- **Lemmas 4.2 and 4.3 (`main.tex:444–518`)**: The polynomial identities for $U_5'(m) + 2$ and $U_7'(m) + 2$ in powers of $p_i + 2$ have rational coefficients for arbitrary $m \in \mathbb{N}$ and clear denominators when $156816 \mid m$ (Corollary 4.2) and $373248 \mid m$ (Corollary 4.3). Accordingly, `lemma0_8` and `lemma0_9` are formalized over $\mathbb{Q}$ and specialized to $\mathbb{Z}$ in `cor4_2` and `cor4_3`.

## Source & Attribution

- **Title**: *A new characterization for the Lucas-Carmichael Integers and sums of base-$p$ digits*
- **Author(s)**: Sridhar Tamilvanan, Subramani Muthukrishnan
- **Copyright**: Copyright © 2023 Sridhar Tamilvanan, Subramani Muthukrishnan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.08012 (`arXiv:2311.08012v3`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

The three infinitude theorems in Section 4 (Theorems 4.1, 4.4, and 4.5) are proved conditionally on the Hardy–Littlewood / Bateman–Horn prime $k$-tuples conjecture, passed as an explicit hypothesis `(hPKT : PrimeTuples.PrimeKTuplesConjecture)` defined in `PaperLib.NumberTheory.PrimeTuples.Basic`.

## Module Structure

- Export module: [`Papers/arxiv_2311_08012/`](Papers/arxiv_2311_08012/) (`Papers.arxiv_2311_08012`, with all paper declarations isolated inside `namespace Papers.arxiv_2311_08012`).
- Shared mathematical foundations:
  - `PaperLib.NumberTheory.CarmichaelNumber.DigitSum`: base-$b$ digit sums `Nat.digitSum`, integer-coefficient polynomial digit-sum evaluation `Nat.digitSum_of_int_poly_sum`, modular congruences `Nat.digitSum_modEq` and `Nat.digitSum_succ_modEq_one_of_dvd`, R. D. Carmichael's divisor theorems, the Kellner–Sondow characterization `Nat.isCarmichael_iff_digitSum`, and `Nat.IsPrimaryCarmichael`.
  - `PaperLib.NumberTheory.PrimeTuples.Basic`: admissible linear tuples `PrimeTuples.IsAdmissibleLinearTuple`, finite-prime constant-term criterion, counting function `PrimeTuples.primeTupleCount`, canonical open conjectures `PrimeTuples.DicksonConjecture` and `PrimeTuples.PrimeKTuplesConjecture`, and arithmetic-progression infinitude `PrimeTuples.PrimeKTuplesConjecture.infinite_dvd_of_isAdmissibleLinearTuple`.

| Module | Source section (`main.tex`) | Key Lean declarations |
|:--- |:--- |:--- |
| [`Characterization.lean`](Papers/arxiv_2311_08012/Characterization.lean) | Sections 1–3 & Section 4 definitions (lines 76–311) | `isLeast_isCarmichael_561`, `korselt_criterion`, `carmichael_divisor_properties`, `IsLucasCarmichael`, `isLucasCarmichael_399`, `isLeast_isLucasCarmichael_399`, `digitSum_succ_modEq_succ`, `digitSum_succ_modEq_one_of_dvd`, `isLucasCarmichael_iff_digitSum`, `setOf_isLucasCarmichael_eq`, `prop3_1_counterexample_prime`, `prop3_1_set_counterexample_one`, `IsLucasCarmichael.odd`, `IsLucasCarmichael.three_le_card_primeFactors`, `IsLucasCarmichael.prime_add_one_dvd_div_sub_one`, `IsLucasCarmichael.prime_lt_sqrt`, `lt_three_mul_sq_and_lt_three_mul_cube`, `IsPrimaryLucasCarmichael`, `isPrimaryLucasCarmichael_60059`, `lucasCarmichaelDegree`, `IsPrimaryLucasCarmichael.lucasCarmichaelDegree_eq_one`, `lucasCarmichaelDegree_399` |
| [`Structure.lean`](Papers/arxiv_2311_08012/Structure.lean) | Section 4 structural theorems & Examples 4.1–4.2 (lines 322–477) | `chernickCarmichaelPoly`, `isCarmichael_chernickCarmichaelPoly`, `exists_three_prime_factors_form`, `chernickLucasFamily`, `chernickLucasFamily_modEq`, `isLucasCarmichael_chernickLucasFamily`, `U5'`, `isLucasCarmichael_588455`, `U5'_modEq`, `example4_1_modulus_counterexample`, `U7'`, `isLucasCarmichael_3512071871`, `U7'_modEq`, `example4_2_modulus_counterexample` |
| [`Infinitude.lean`](Papers/arxiv_2311_08012/Infinitude.lean) | Section 4 digit-sum lemmas & conditional infinitude theorems (lines 326–526) | `U3'`, `lemma0_7`, `cor4_1`, `isAdmissibleLinearTuple_U3'`, `primeKTuplesConjecture_implies_infinite_degree_two_three_primes`, `lemma0_8`, `cor4_2`, `isAdmissibleLinearTuple_U5'_dilated`, `primeKTuplesConjecture_implies_infinite_degree_four_five_primes`, `lemma0_9`, `lemma0_9_q_coeff_counterexample`, `cor4_3`, `isAdmissibleLinearTuple_U7'_dilated`, `primeKTuplesConjecture_implies_infinite_degree_four_seven_primes` |

## Source-to-Lean Correspondence

| Source item (`main.tex`) | Lean declaration(s) |
|:--- |:--- |
| Definition 1.1 (`lines 80–82`) | `Nat.IsCarmichael`, `Nat.isCarmichael_iff_int_modEq`, `isLeast_isCarmichael_561` |
| Theorem 1.1: Korselt's criterion (`lines 86–87`) | `korselt_criterion` |
| Theorem 1.2: R. D. Carmichael (`lines 92–94`) | `carmichael_divisor_properties` |
| Definition 1.3: Lucas–Carmichael integer (`lines 127–129`) | `IsLucasCarmichael`, `isLucasCarmichael_399`, `isLeast_isLucasCarmichael_399` |
| Lemma 2.1 (`lines 144–146`) | `digitSum_succ_modEq_succ` |
| Corollary 2.1 (`lines 159–163`) | `digitSum_succ_modEq_one_of_dvd` |
| Proposition 3.1 (`lines 173–178`) | `isLucasCarmichael_iff_digitSum`, `setOf_isLucasCarmichael_eq` (repaired; counterexamples in `## Formalization Notes`) |
| Proposition 3.2 (`lines 201–203`) | `IsLucasCarmichael.odd`, `IsLucasCarmichael.three_le_card_primeFactors`, `IsLucasCarmichael.prime_add_one_dvd_div_sub_one`, `odd_and_three_le_card_primeFactors_and_dvd_div_sub_one` |
| Corollary 3.1 (`lines 237–239`) | `IsLucasCarmichael.prime_sq_lt`, `IsLucasCarmichael.prime_lt_sqrt` |
| Proposition 3.3 (`lines 244–246`) | `lt_three_mul_sq_and_lt_three_mul_cube` |
| Definition 4.1 (`lines 300–302`) | `IsPrimaryLucasCarmichael`, `isPrimaryLucasCarmichael_60059`, `not_isPrimaryLucasCarmichael_399` |
| Definition 4.2 & observation (`lines 304–311`) | `lucasCarmichaelDegree`, `IsLucasCarmichael.isGreatest_lucasCarmichaelDegree`, `IsPrimaryLucasCarmichael.lucasCarmichaelDegree_eq_one`, `lucasCarmichaelDegree_399`, `lucasCarmichaelDegree_60059` |
| Prime $k$-tuples Conjecture (`line 319`) | `PrimeTuples.PrimeKTuplesConjecture` |
| Chernick polynomial (`lines 322–324`) | `chernickCarmichaelPoly`, `isCarmichael_chernickCarmichaelPoly` |
| Lemma 4.1 (`lines 326–334`) | `U3'`, `lemma0_7` |
| Corollary 4.1 (`lines 357–359`) | `cor4_1` |
| Theorem 4.1 (`lines 372–373`) | `isAdmissibleLinearTuple_U3'`, `primeKTuplesConjecture_implies_infinite_degree_two_three_primes` |
| Theorem 4.2 (`lines 377–379`) | `exists_three_prime_factors_form` |
| Theorem 4.3 (`lines 389–394`) & Remark (`lines 427–431`) | `chernickLucasFamily`, `chernickLucasFamily_modEq`, `isLucasCarmichael_chernickLucasFamily` |
| Example 4.1 (`lines 437–439`) | `U5'`, `isLucasCarmichael_588455`, `U5'_modEq`, `example4_1_modulus_counterexample` (repaired; see `## Formalization Notes`) |
| Lemma 4.2 (`lines 444–463`) | `lemma0_8` |
| Corollary 4.2 (`lines 465–467`) | `cor4_2` |
| Theorem 4.4 (`lines 469–470`) | `isAdmissibleLinearTuple_U5'_dilated`, `primeKTuplesConjecture_implies_infinite_degree_four_five_primes` |
| Example 4.2 (`lines 474–477`) | `U7'`, `isLucasCarmichael_3512071871`, `U7'_modEq`, `example4_2_modulus_counterexample` (repaired; see `## Formalization Notes`) |
| Lemma 4.3 (`lines 481–518`) | `lemma0_9`, `lemma0_9_q_coeff_counterexample` (repaired; see `## Formalization Notes`) |
| Corollary 4.3 (`lines 519–521`) | `cor4_3` |
| Theorem 4.5 (`lines 523–524`) | `isAdmissibleLinearTuple_U7'_dilated`, `primeKTuplesConjecture_implies_infinite_degree_four_seven_primes` |

## Building

```bash
lake build
```
