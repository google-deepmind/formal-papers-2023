# Formalization of *Radical bound for Zaremba's conjecture* (`arXiv:2310.09801`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 formalization of Nikita Shulga, *Radical bound for Zaremba's
conjecture* (`main.tex`), proved under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`), with the Remark 2.6 generalizations taking the cited Moshchevitin–Murphy–Shkredov
squarefree Korobov bound (Theorem 1.1 `shkredov`; N. Moshchevitin, B. Murphy, and I. Shkredov,
*On Korobov Bound Concerning Zaremba's Conjecture*, *International Mathematics Research Notices*
(IMRN), Vol. 2026, Issue 6 (2026), rnag048, DOI `10.1093/imrn/rnag048`) as an explicit hypothesis.

## Formalization Notes

The notes below record all genuine mathematical boundary and carry omissions in Nikita Shulga,
*Radical bound for Zaremba's conjecture* (`main.tex`).

---

### 1. Corollary 1.4 (`2n3m`): Omission of $1 \le n + m$

1. **Source location**: `main.tex`, lines 467–469, Corollary 1.4
   (`2n3m`):
   > *"For any non-negative integers $n,m$ there exists a positive integer $a$ with
   > $1\leq a < 2^n3^m$ and $\gcd(a,2^n3^m)=1$, such that $K(a/2^n3^m)\leq 5$."*
   (Compare the commented-out draft `neidgen` on lines 472–474 of `main.tex`, which
   explicitly included the hypothesis $n + m \ge 1$.)
2. **Mathematical counterexample**: At $n = 0$ and $m = 0$ (both non-negative integers),
   $2^0 3^0 = 1$. The strict range $1 \le a < 1$ is empty, so no integer $a$ satisfies
   $1 \le a < 2^0 3^0$.
3. **Compiling Lean counterexample**: `Papers.arxiv_2310_09801.corollary_1_4_zero_zero_counterexample` in
   `Papers/arxiv_2310_09801/RadicalBound.lean`:
   ```lean
   theorem corollary_1_4_zero_zero_counterexample :
       ¬ ∃ a : ℕ, 1 ≤ a ∧ a < 2 ^ 0 * 3 ^ 0 ∧ a.Coprime (2 ^ 0 * 3 ^ 0) ∧
         Rat.maxPartialQuotient ((a : ℚ) / ((2 ^ 0 * 3 ^ 0 : ℕ) : ℚ)) ≤ 5
   ```
4. **Sharp amended theorem**: `Papers.arxiv_2310_09801.exists_coprime_two_pow_mul_three_pow_maxPartialQuotient_le_five`
   in `Papers/arxiv_2310_09801/RadicalBound.lean` proves the exact claim for all $n, m \in \mathbb{N}$
   satisfying $1 \le n + m$ (combining Niederreiter's prime-power bounds when $n = 0$ or $m = 0$
   with `Papers.arxiv_2310_09801.exists_coprime_two_pow_mul_three_pow_pos_maxPartialQuotient_le_five` when
   $1 \le n, 1 \le m$).

---

### 2. Lemma 2.1 (`folding`): $b \ge 0$ Instead of $b \ge 1$

1. **Source location**: `main.tex`, lines 501–506, Lemma 2.1
   (`folding`, Folding Lemma):
   > *"If $t_r/q_r=[a_1,\ldots,a_r]$ and $b$ is a non-negative integer, then
   > $\frac{t_r}{q_r} + \frac{(-1)^r}{bq_r^2} = [a_1,\ldots,a_r,b-1,1,a_r-1,a_{r-1},\ldots,a_1]$."*
2. **Mathematical counterexample**: At $b = 0$, the denominator $b q_r^2 = 0$ vanishes on the
   left-hand side, while on the right-hand side the middle segment $[-1, 1, \dots]$ produces a zero
   sub-convergent $-1 + 1/1 = 0$ when $a_r = 2$ and $r = 2$ (for example, at $t_r / q_r = 2 / 9 =
   [0; 4, 2]$ and $b = 0$, the list `[0, 4, 2, -1, 1, 1, 4]` evaluates under `evalCF` to
   $0 \neq 2 / 9$, whereas under totalized division $(2 / 9) + (-1)^2 / 0 = 2 / 9$). Every
   invocation of Lemma 2.1 in the paper sets $b = p_{(i)} \ge 1$.
3. **Compiling Lean counterexample**: `GenContFract.evalCF_folding_zero_sharpness_witness` in
   `PaperLib/Algebra/ContinuedFractions/Folding.lean`:
   ```lean
   theorem evalCF_folding_zero_sharpness_witness :
       evalCF (([0, 4, 2, -1, 1, 1, 4] : List ℤ).map (Int.cast : ℤ → ℚ)) = 0 ∧
         (0 : ℚ) ≠ 2 / 9
   ```
4. **Sharp amended theorems**: `GenContFract.evalCF_folding_rat` and
   `GenContFract.evalCF_folding_rat_alt` in `PaperLib/Algebra/ContinuedFractions/Folding.lean`
   establish the rational identity for all $b \ge 1$ (with canonical regular continued-fraction
   forms `GenContFract.regularCF_fold_one` at $b = 1$ and `GenContFract.regularCF_fold_of_two_le`
   at $b \ge 2$), while the polynomial continuant and Bézout coprimality identities
   `GenContFract.continuant_folding_den`, `GenContFract.continuant_folding_num`, and
   `GenContFract.isCoprime_folding_num_den` hold unconditionally for arbitrary $c$ over any
   commutative ring $R$.

---

### 3. Remark 2.6 (`shkredov:generalization`): Missing Binary No-Carry Bound $n_r < 2^n$

1. **Source location**: `main.tex`, lines 706–709, Remark 2.6
   (`shkredov:generalization`):
   > *"Then using the same iterative procedure as in the proof of Theorem 1.2, one will
   > generate all numbers $q$ of the form
   > $p_{i_1}^{n_1}\cdots p_{i_j}^{n_j} d^{2^n}$ for all
   > $p_{i_1}\cdots p_{i_j}\in \mathcal{D},\, n_1,\ldots,n_j\in\mathbb{N}\cup\{0\}, n\in\mathbb{N}$."*
2. **Mathematical counterexample**: Starting from a squarefree seed $d = q_{(N)}$ and applying $n$
   reverse steps $q_{(i-1)} = p_{(i)} q_{(i)}^2$ with squarefree multipliers $p_{(i)} \mid
   p_{i_1} \cdots p_{i_j} \in \mathcal{D}$ adds the binary expansion $\sum_{r=0}^{n-1} v_p^{(r)}
   2^r \in \{0, \dots, 2^n - 1\}$ to the exponent $2^n$ of each prime $p \in \mathcal{D}$. When any
   exponent satisfies $n_r \ge 2^n$, the sum $n_r + 2^n$ carries into bit $n$ (or higher), changing
   the step count $N$ and terminal squarefree seed $q_{(N)}$ and forcing complementary prime factors
   of $d$ outside $\mathcal{D}$ into intermediate squarefree cores. Concretely, for $d = 22 =
   2 \cdot 11$, $B = 2$, $\mathcal{D} = \{1, 2\}$, $p_1 = 2 \in \mathcal{D}$, $n = 1$, and
   $n_1 = 2 = 2^1$, the number $q = 2^2 \cdot 22^{2^1} = 1936 = 2^4 \cdot 11^2$ decomposes as
   $1936 = 1 \cdot 44^2$ and $44 = 11 \cdot 2^2$, so $N = 2 \neq 1$, $q_{(N)} = 2 \neq 22$, and the
   intermediate multiplier $p_{(2)} = 11 > 2$ escapes $\mathcal{D}$.
3. **Compiling Lean counterexample**: `Papers.arxiv_2310_09801.remark_2_6_carry_counterexample` in
   `Papers/arxiv_2310_09801/IterativeDecomposition.lean`:
   ```lean
   theorem remark_2_6_carry_counterexample :
       Squarefree 22 ∧
         2 ∈ (22 : ℕ).primeFactors ∧
         2 ≤ 2 ∧
         iterSquarefreeSteps (2 ^ 2 * 22 ^ (2 ^ 1)) = 2 ∧
         terminalSquarefree (2 ^ 2 * 22 ^ (2 ^ 1)) = 2 ∧
         terminalSquarefree (2 ^ 2 * 22 ^ (2 ^ 1)) ≠ 22 ∧
         iterSquarefreeFactor (2 ^ 2 * 22 ^ (2 ^ 1)) 1 = 11 ∧
         ¬ iterSquarefreeFactor (2 ^ 2 * 22 ^ (2 ^ 1)) 1 ≤ 2
   ```
4. **Sharp amended theorems**: Under the sharp no-carry condition `∀ p ∈ s, e p < 2 ^ n`,
   `Papers.arxiv_2310_09801.iterSquarefreeSteps_prod_pow_mul_pow_two_pow`,
   `Papers.arxiv_2310_09801.terminalSquarefree_prod_pow_mul_pow_two_pow`, and
   `Papers.arxiv_2310_09801.iterSquarefreeFactor_prod_pow_mul_pow_two_pow` in
   `Papers/arxiv_2310_09801/IterativeDecomposition.lean` establish $N = n$, $q_{(N)} = d$, and exact
   bit-slice squarefree multipliers inside $\mathcal{D}$, yielding the repaired seed-lifting and
   Moshchevitin–Murphy–Shkredov composite bounds
   `Papers.arxiv_2310_09801.hasBoundedZarembaNumerator_prod_pow_mul_pow_two_pow_of_seed`,
   `Papers.arxiv_2310_09801.moshchevitin_murphy_shkredov_prod_pow_mul_pow_two_pow_eventually`, and
   `Papers.arxiv_2310_09801.moshchevitin_murphy_shkredov_prod_pow_mul_pow_two_pow` in
   `Papers/arxiv_2310_09801/KorobovApplications.lean` (assuming the Moshchevitin–Murphy–Shkredov
   squarefree Korobov bound as an explicit hypothesis). In addition, the $s = \emptyset$ dyadic-power
   claim $K(a / d^{2^n}) \le O(\log d / \log \log d)$ (`main.tex`, lines 711–715) holds for all
   $n \in \mathbb{N}$ via `Papers.arxiv_2310_09801.moshchevitin_murphy_shkredov_pow_two_pow`.

---

### Proof-Text Note (Line 548)

In the $N = 0$ base case of the proof of Theorem 1.2 (`main.tex`, line 548), the text writes
$(q - 1) / q = [1, q - 2, 1]$ (the non-canonical trailing-$1$ expansion from equation `twocf`) and
concludes $K((q - 1) / q) \le \mathrm{rad}(q) - 2$. Under the canonical regular continued-fraction
expansion $(q - 1) / q = [0; 1, q - 1]$ (`a_r \ge 2`), one has $K((q - 1) / q) = q - 1 =
\mathrm{rad}(q) - 1$ (`Rat.maxPartialQuotient_sub_one_div`; indeed at $q = 6$, Remark 2.5 notes that
$K(a / 6) \ge 5 = \mathrm{rad}(6) - 1$ for every coprime numerator $1 \le a < 6$). Because
Theorem 1.2 asserts $K(a / q) \le \mathrm{rad}(q) - 1$, Theorem 1.2 holds in full strength with
zero hypothesis modifications (`Papers.arxiv_2310_09801.exists_coprime_maxPartialQuotient_le_radical_sub_one`).

## Source & Attribution

- **Title**: *Radical bound for Zaremba's conjecture*
- **Author(s)**: Nikita Shulga
- **Copyright**: Copyright © 2023 Nikita Shulga (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.09801 (`arXiv:2310.09801v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Architecture

### Shared `PaperLib/` Infrastructure

- `PaperLib/Algebra/ContinuedFractions/Folding.lean`:
  - Zero-quotient collapse (`GenContFract.continuant_append_zero_collapse`,
    `GenContFract.evalCF_append_zero_collapse`), canonical regular continued fractions
    `GenContFract.regularCF` / `GenContFract.IsRegularCF` with uniqueness and `GenContFract.of`
    correspondence on `ℚ`.
  - Unit-interval reduced rationals, dual-parity trailing-`1` expansions (`twocf`), and
    `1 - r` complement laws.
  - van der Poorten–Shallit Folding Lemma (`folding`, `GenContFract.continuant_folding_den`,
    `GenContFract.continuant_folding_num`, `GenContFract.isCoprime_folding_num_den`,
    `GenContFract.evalCF_folding_rat`) and foldable endpoint invariant
    `GenContFract.IsFoldableTail` (`GenContFract.exists_coprime_isFoldableTail_mul_sq`).
- `PaperLib/NumberTheory/DiophantineApproximation/Zaremba/Basic.lean`:
  - Maximum partial quotient `Rat.maxPartialQuotient` (`K(a / q)`), unit-interval foldable upgrade
    `Rat.isFoldableTail_min_sub_of_coprime`, and Fibonacci denominator characterization of all-ones
    continued fractions (`Rat.eq_fib_of_evalCF_ones`).
  - Canonical `Prop` definitions `Nat.ZarembaConjectureAt`, `Nat.ZarembaConjecture`, and
    `Nat.HensleyPrimeZarembaConjectureAt`, small-denominator optimality at `q ∈ {4, 6, 9, 54}`, and
    Niederreiter's prime-power bounds for `2^n`, `3^n` (`≤ 3`) and `5^n` (`≤ 4`).
- `PaperLib/NumberTheory/DiophantineApproximation/Zaremba/KorobovBound.lean` (in `namespace PaperLib.Zaremba`):
  - `PaperLib.Zaremba.HasBoundedZarembaNumerator`, logarithm/threshold guards, and base
    sharpness/Zaremba-comparison theorems.
  - `PaperLib.Zaremba.moshchevitin_murphy_shkredov_korobov_bound` (Theorem 1.1 `shkredov`,
    N. Moshchevitin, B. Murphy, and I. Shkredov, *On Korobov Bound Concerning Zaremba's
    Conjecture*, *IMRN*, Vol. 2026, Issue 6 (2026), rnag048, DOI `10.1093/imrn/rnag048`) together
    with its derived consequences
    (`PaperLib.Zaremba.moshchevitin_murphy_shkredov_large_primeFactors`,
    `PaperLib.Zaremba.moshchevitin_murphy_shkredov_squarefree_eventually`,
    `PaperLib.Zaremba.moshchevitin_murphy_shkredov_squarefree`,
    `PaperLib.Zaremba.moshchevitin_murphy_shkredov_prime_pow`,
    `PaperLib.Zaremba.moshchevitin_murphy_shkredov_prime_pow_uniform`, and
    `PaperLib.Zaremba.moshchevitin_murphy_shkredov_prime`).

### `Papers/arxiv_2310_09801/` Paper Modules (in `namespace Papers.arxiv_2310_09801`)

- `Papers/arxiv_2310_09801/IterativeDecomposition.lean`:
  - Computable sequences `iterSquareRoot` ($q_{(i)}$), `iterSquarefreeFactor` ($p_{(i+1)}$),
    `iterSquarefreeSteps` ($N$), and `terminalSquarefree` ($q_{(N)}$) (`iterative`).
  - Arithmetic case reductions for Case 1 ($q_{(N)} \notin \{2, 3, 6\} \implies \varphi(q_{(N)}) \ge
    4$) and Case 2 ($\mathrm{rad}(q) \ge 10$ vs. $q = 2^n 3^m$).
  - Sharp binary no-carry decomposition laws for $\bigl(\prod_{p \in s} p^{e(p)}\bigr) d^{2^n}$
    (`e p < 2 ^ n`) and carry counterexample `remark_2_6_carry_counterexample`.
- `Papers/arxiv_2310_09801/RadicalBound.lean`:
  - Proposition 2.4 (`existcf`): `two_mul_add_one_le_continuant`,
    `exists_coprime_maxPartialQuotient_le_sub_one_div_two`,
    `exists_coprime_isFoldableTail_of_four_le_totient`, and `proposition_2_4_sharpness_six`.
  - Backward folding induction (`exists_coprime_isFoldableTail_of_iterSquareRoot`,
    `exists_coprime_maxPartialQuotient_le_of_iterSquareRoot`).
  - Theorem 1.2 (`thmradical`):
    `exists_coprime_two_pow_mul_three_pow_pos_maxPartialQuotient_le_five` and
    `exists_coprime_maxPartialQuotient_le_radical_sub_one`.
  - Remark 1.3 (`exists_coprime_two_pow_maxPartialQuotient_le_radical_add_one`,
    `exists_coprime_three_pow_maxPartialQuotient_le_radical`, sharpness at `q ∈ {2, 4, 9}`),
    Corollary 1.4 (`2n3m`,
    `exists_coprime_two_pow_mul_three_pow_maxPartialQuotient_le_five` and
    `corollary_1_4_zero_zero_counterexample`), Remark 2.5
    (`five_optimal_two_pow_mul_three_pow`), and composite witnesses.
- `Papers/arxiv_2310_09801/KorobovApplications.lean`:
  - Yodphotong–Laohakosol `6^n` corollary (`exists_coprime_six_pow_maxPartialQuotient_le_five`)
    and Remark 1.5 comparison between `p - 1` and `C * (log (p^n) / log log (p^n))` at
    `n = p^2` and as `n → ∞` (`exists_coprime_prime_pow_maxPartialQuotient_le_sub_one`,
    `sq_div_three_lt_korobov_pow_sq`, `prime_sub_one_lt_korobov_at_sq`,
    `eventually_prime_sub_one_lt_korobov_prime_pow`).
  - Small-divisor finset `smallDivisors` and squarefree seed-lifting theorem
    `hasBoundedZarembaNumerator_prod_pow_mul_pow_two_pow_of_seed` (with unconditional witness
    `seed_lifting_fifteen_witness` at $q = 5^3 \cdot 15^4$).
  - Remark 2.6 (`shkredov:generalization`) Moshchevitin–Murphy–Shkredov composite bounds
    (`moshchevitin_murphy_shkredov_prod_pow_mul_pow_two_pow_eventually`,
    `moshchevitin_murphy_shkredov_prod_pow_mul_pow_two_pow`, and
    `moshchevitin_murphy_shkredov_pow_two_pow`).
- `Papers/arxiv_2310_09801/`: top-level umbrella module.

## Source Correspondence Summary

| Source item (`main.tex`) | Lean declaration(s) |
|:--- |:--- |
| `twocf` & `K(a/q)` (lines 410–421) | `GenContFract.evalCF_zero_cons_dropLast_append_sub_one_one`, `Rat.maxPartialQuotient` |
| Zaremba / Hensley & Fibonacci `k = 1` (line 422) | `Nat.ZarembaConjectureAt`, `Nat.ZarembaConjecture`, `Nat.HensleyPrimeZarembaConjectureAt`, `Rat.eq_fib_of_evalCF_ones`, `Nat.not_hensleyPrimeZarembaConjectureAt_of_le_one` |
| Niederreiter `2^n, 3^n, 5^n` & `6^n` (line 431) | `Nat.exists_coprime_two_pow_maxPartialQuotient_le_three`, `Nat.exists_coprime_three_pow_maxPartialQuotient_le_three`, `Nat.exists_coprime_five_pow_maxPartialQuotient_le_four`, `Papers.arxiv_2310_09801.exists_coprime_six_pow_maxPartialQuotient_le_five` |
| Theorem 1.1 `shkredov` (lines 435–449) | `PaperLib.Zaremba.moshchevitin_murphy_shkredov_korobov_bound`, `PaperLib.Zaremba.moshchevitin_murphy_shkredov_large_primeFactors`, `PaperLib.Zaremba.moshchevitin_murphy_shkredov_squarefree_eventually`, `PaperLib.Zaremba.moshchevitin_murphy_shkredov_squarefree`, `PaperLib.Zaremba.moshchevitin_murphy_shkredov_prime_pow`, `PaperLib.Zaremba.moshchevitin_murphy_shkredov_prime_pow_uniform`, `PaperLib.Zaremba.moshchevitin_murphy_shkredov_prime` |
| Theorem 1.2 `thmradical` (lines 458–460) | `Papers.arxiv_2310_09801.exists_coprime_maxPartialQuotient_le_radical_sub_one` |
| Remark 1.3 (lines 462–464) | `Papers.arxiv_2310_09801.exists_coprime_two_pow_maxPartialQuotient_le_radical_add_one`, `Papers.arxiv_2310_09801.exists_coprime_three_pow_maxPartialQuotient_le_radical`, `Papers.arxiv_2310_09801.not_exists_coprime_maxPartialQuotient_le_radical_sub_one_{two,four,nine}` |
| Corollary 1.4 `2n3m` (lines 467–469) | `Papers.arxiv_2310_09801.exists_coprime_two_pow_mul_three_pow_maxPartialQuotient_le_five`, `Papers.arxiv_2310_09801.corollary_1_4_zero_zero_counterexample` |
| Remark 1.5 (lines 480–490) | `Papers.arxiv_2310_09801.exists_coprime_prime_pow_maxPartialQuotient_le_sub_one`, `Papers.arxiv_2310_09801.prime_sub_one_lt_korobov_at_sq`, `Papers.arxiv_2310_09801.eventually_prime_sub_one_lt_korobov_prime_pow` |
| Lemma 2.1 `folding` & Remark 2.3 `trivial` (lines 501–526) | `GenContFract.evalCF_folding_rat`, `GenContFract.isCoprime_folding_num_den`, `GenContFract.evalCF_append_zero_collapse`, `GenContFract.evalCF_folding_zero_sharpness_witness` |
| Iterative procedure `iterative` (lines 537–552) | `Papers.arxiv_2310_09801.iterSquareRoot`, `Papers.arxiv_2310_09801.iterSquarefreeFactor`, `Papers.arxiv_2310_09801.iterSquarefreeSteps`, `Papers.arxiv_2310_09801.terminalSquarefree`, `Papers.arxiv_2310_09801.iterSquarefreeSteps_eq_iff` |
| Proposition 2.4 `existcf` (lines 555–583) | `Papers.arxiv_2310_09801.exists_coprime_maxPartialQuotient_le_sub_one_div_two`, `Papers.arxiv_2310_09801.exists_coprime_isFoldableTail_of_four_le_totient`, `Papers.arxiv_2310_09801.proposition_2_4_sharpness_six` |
| Remark 2.5 (lines 686–688) | `Papers.arxiv_2310_09801.five_optimal_two_pow_mul_three_pow` |
| Remark 2.6 `shkredov:generalization` (lines 690–716) | `Papers.arxiv_2310_09801.smallDivisors`, `Papers.arxiv_2310_09801.hasBoundedZarembaNumerator_prod_pow_mul_pow_two_pow_of_seed`, `Papers.arxiv_2310_09801.moshchevitin_murphy_shkredov_prod_pow_mul_pow_two_pow_eventually`, `Papers.arxiv_2310_09801.moshchevitin_murphy_shkredov_prod_pow_mul_pow_two_pow`, `Papers.arxiv_2310_09801.moshchevitin_murphy_shkredov_pow_two_pow`, `Papers.arxiv_2310_09801.remark_2_6_carry_counterexample` |
