# Formalization of `arXiv:2304.11471`

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Christian Krattenthaler and Thomas W. Müller, *"The congruence properties of Romik's sequence of Taylor coefficients of Jacobi's theta function $\theta_3$"* (`arXiv:2304.11471`). All declarations live strictly inside `namespace Papers.arxiv_2304_11471` and depend only on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record eight statement discrepancies observed while formalizing Krattenthaler and Müller, *"The congruence properties of Romik's sequence of Taylor coefficients of Jacobi's theta function $\theta_3$"* (`main.tex`, `arXiv:2304.11471`). Each entry provides a compiling counterexample to the literal compiled statement together with the repaired Lean 4 formulation used in this formalization.

1. **Remark 10 (`main.tex`, lines 1105–1110): omitted divisibility hypothesis `p ∣ f((p - 1) / 2)`.**
   - *Discrepancy*: Remark 10 states that $\Pi_1(n)$ and $\Pi_3(n)$ in (2.4) may be replaced by arbitrary integer sequences $f(n)$ and $g(n)$ satisfying (4.1) ($p^{2 \lfloor N / p \rfloor} \mid f(N), g(N)$) while preserving Proposition 8 and Theorem 9. However, the proofs at lines 876–880 and 904–906 also require $p \mid f((p - 1) / 2)$ (which holds for $f = \Pi_1$ when $p \equiv 3 \pmod{4}$).
   - *Counterexample* ([`OddPrimesU.lean`](Papers/arxiv_2304_11471/OddPrimesU.lean)): `exists_genU_not_dvd_prime_sq_without_half_dvd` sets $p = 3$, $f(N) = g(N) = 3^{2 \lfloor N / 3 \rfloor}$, where (4.1) holds for all $N$ and $n = 5 \ge \lfloor 3^2 / 2 \rfloor = 4$, yet $3^2 \nmid u_{f, g}(5)$.
   - *Repair* ([`OddPrimesU.lean`](Papers/arxiv_2304_11471/OddPrimesU.lean)): `genU_dvd_prime_sq` and `genU_dvd_prime_pow_of_mod_four_eq_three` include `(hf0 : (p : ℤ) ∣ f ((p - 1) / 2))`.

2. **Remark 12 (`main.tex`, lines 1395–1404): omitted normalization/tail hypotheses and index restriction.**
   - *Discrepancy*: Remark 12 states that $\Pi_1(n)$ and $\Pi_3(n)$ may be replaced by any $f(n)$ and $g(n)$ satisfying (4.1) and (4.2) with $f(n)$ a quadratic residue modulo $p$ not divisible by $p$, without restricting the quadratic-residue/coprimality condition to $n = (p - 1) / 2$, and without requiring $g(0) = 1$ or the multiplicative block-shift congruences modulo $p^{2k + 1}$ used in Task 4 ((4.15), lines 1373–1380).
   - *Counterexample* ([`OddPrimesU.lean`](Papers/arxiv_2304_11471/OddPrimesU.lean)): `exists_genU_not_dvd_prime_without_shift_modEq` sets $p = 5$, $f(N) = 5^{2 \lfloor N / 5 \rfloor}$, and $g(N) = 1$ for $N = 0$ and $4 \cdot 5^{2 \lfloor (N + 3) / 5 \rfloor}$ for $N \ge 1$; all valuation bounds, $g(0) = 1$, and quadratic-residue/coprimality of $f((5 - 1) / 2)$ hold, yet $5 \nmid u_{f, g}(3)$ despite $3 \ge \lceil 1 \cdot 5 / 2 \rceil$.
   - *Repair* ([`OddPrimesU.lean`](Papers/arxiv_2304_11471/OddPrimesU.lean)): `genU_dvd_prime_pow_of_mod_four_eq_one` adds $g(0) = 1$ and the shift congruences `hg_shift`, `hf_shift`, while `isSquare_genU_half_prime_sub_one_zmod` and `coprime_genU_half_prime_sub_one` localize the residue conditions to $f((p - 1) / 2)$.

3. **Theorem 22 (`main.tex`, lines 2199–2205): $f = 1$ supplement fails at $e = 0$.**
   - *Discrepancy*: Theorem 22 relaxes the positive-integer assumption of Proposition 21 to non-negative integers $n, k, e, f$. While $p^{e - f + 1} \mid R^{-1}(2n, 2k)$ holds for all non-negative $n, k, e, f$ satisfying the bounds, the $f = 1$ supplement $p^{e + 1} \mid R^{-1}(2n, 2k) v(k)$ requires $e \ge 1$ (inherited from Proposition 21 at line 2187).
   - *Counterexample* ([`ModThreeFour.lean`](Papers/arxiv_2304_11471/ModThreeFour.lean)): `exists_romikRInv_mul_romikV_not_dvd_at_zero` exhibits $(p, n, k, e, f) = (3, 1, 1, 0, 1)$, where $R^{-1}(2, 2) v(1) = 1$ is not divisible by $3^{0 + 1} = 3$.
   - *Repair* ([`ModThreeFour.lean`](Papers/arxiv_2304_11471/ModThreeFour.lean)): `romikRInv_two_mul_mul_romikV_dvd_of_mod_four_eq_three` assumes `1 ≤ e` (Theorem 23 applies Theorem 22 with $e - 1 \ge 1$ for $e \ge 2$, so `romikD_dvd_prime_pow_of_mod_four_eq_three` is unaffected).

4. **Theorem 32 (`main.tex`, lines 3151–3162): omitted `Odd (x 2)` hypothesis for the mod-$4$ residue pattern.**
   - *Discrepancy*: Theorem 32 assumes only $x(0) = 1$ and $x(1)$ odd, yet asserts the mod-$4$ sequence `1, x(1), 3, x(1) + 2, 1, ...` (skipping $n < 4$ in the proof at line 3172). Since $v_{\mathbf{x}}(2) = 2x(2) - 3x(1)^2 \equiv 2x(2) + 1 \pmod{4}$, the value $v_{\mathbf{x}}(2) \equiv 3 \pmod{4}$ holds if and only if $x(2)$ is odd; for even $x(2)$, the mod-$4$ residue sequence is $1, x(1), 1, x(1), \dots$.
   - *Counterexample* ([`TwoPowers.lean`](Papers/arxiv_2304_11471/TwoPowers.lean)): `exists_genRecV_two_not_modEq_three` takes $x = (1, 1, 0, 0, \dots)$, giving $v_{\mathbf{x}}(2) = -3 \equiv 1 \not\equiv 3 \pmod{4}$.
   - *Repair* ([`TwoPowers.lean`](Papers/arxiv_2304_11471/TwoPowers.lean)): `genRecV_mod_four` adds `Odd (x 2)`; `genRecV_mod_four_of_even` handles even $x(2)$; and `genRecV_periodic_four` proves period-$4$ periodicity under `Odd (x 1)` alone.

5. **Lemma 35 (`main.tex`, lines 3475–3494; inherited by Lemma 37, lines 3578–3593): omitted $c_1 = 0$ and upper index $2n - 2k$ vs $2n - 2k + 1$.**
   - *Discrepancy*: The standalone statement omits $c_1 = 0$ (which is used in the proof at line 3524, `"for all odd i >= 3 with i != p"`) and writes product upper bound $2n - 2k$ rather than $2n - 2k + 1$ (with $1 \le k \le n$) matching the $R_y^{-1}(2n, 2k)$ partition-sum expansion in Theorem 41 (`main.tex`, lines 3966–4012).
   - *Counterexample* ([`MainTheorem.lean`](Papers/arxiv_2304_11471/MainTheorem.lean)): `lem16_without_c1_eq_zero_counterexample` takes $p = 5$, $n = 3$, $k = 1$, $m = 17$, $y = u$, and $(c_1, c_3) = (15, 2)$, where all literal hypotheses hold yet the $5$-adic valuation is $1 < 11/8$.
   - *Repair* ([`ModOneFourValuations.lean`](Papers/arxiv_2304_11471/ModOneFourValuations.lean)): `lem16_pow_dvd_of_lt_add_one`, `lem16_padicValInt_ge`, `lem16_pow_carries_dvd`, and `lem17_*` include $c_1 = 0$ and $1 \le k \le n$ with product over $1 \le i \le 2n - 2k + 1$.

6. **Lemma 40 (`main.tex`, lines 3739–3756): omitted $c_1 = 0$ and upper index $2n - 2k$ vs $2n - 2k + 1$.**
   - *Discrepancy*: As in Lemma 35, Lemma 40 omits $c_1 = 0$ and writes upper product bound $2n - 2k$ rather than $2n - 2k + 1$ (with $1 \le k \le n$).
   - *Counterexample* ([`MainTheorem.lean`](Papers/arxiv_2304_11471/MainTheorem.lean)): `lem13_without_c1_eq_zero_counterexample` takes $p = 5$, $n = 3$, $k = 1$, $m = 27$, $y = u$, and $(c_1, c_3) = (25, 2)$, where the left-hand side of Lemma 40's valuation inequality is $0 + 1 = 1 < 2 = 1 + \max_{0 < i \le 6} v_5(i)$.
   - *Repair* ([`ModOneFourValuations.lean`](Papers/arxiv_2304_11471/ModOneFourValuations.lean)): `lem13_pow_dvd` and `lem13_padicValInt_ge` include $c_1 = 0$ and $1 \le k \le n$ with product over $1 \le i \le 2n - 2k + 1$.

7. **Conjecture 47(3) (`main.tex`, lines 4575–4577): `"fixed a"` typo and false period $2^{e - 3}$ at $(n, e) = (1, 3)$.**
   - *Discrepancy*: `"For fixed a"` is a typographical slip for `"For fixed n"`. Moreover, even after correcting $a$ to $n$, periodicity of $(R^{-1}(2n + k, k))_{k \ge 0}$ modulo $2^e$ with period $2^{e - 3}$ fails (even eventually) at $(n, e) = (1, 3)$, where $2^{e - 3} = 1$: `romikRInv_two_add` evaluates $R^{-1}(2 + k, k) = -2k(k + 1)(k + 2)$, which equals $0 \pmod{8}$ at $k = 4K_0$ and $4 \pmod{8}$ at $k = 4K_0 + 1$.
   - *Counterexample* ([`MainTheorem.lean`](Papers/arxiv_2304_11471/MainTheorem.lean)): `conj5Part3_counterexample` proves that no threshold $K_0$ makes $(R^{-1}(2 + k, k))_{k \ge K_0}$ periodic of period $1$ modulo $8$, and `not_conj5Part3` proves `¬ Conj5Part3`.

8. **Conjecture 48 (`main.tex`, lines 4600–4601): deduced bound $v_2(u(n)) \ge 2n - \lceil \log_2(n) \rceil$ fails at $n = 1$.**
   - *Discrepancy*: The manuscript states `"In particular, we have v_2(u(n)) >= 2n - \lceil \log_2(n) \rceil"`, which fails at $n = 1$ since $u(1) = 6$ gives $v_2(u(1)) = 1 < 2 = 2 \cdot 1 - \lceil \log_2(1) \rceil$.
   - *Counterexample* ([`MainTheorem.lean`](Papers/arxiv_2304_11471/MainTheorem.lean)): `not_thm5Part2Ceiling_at_one` proves `¬ Thm5Part2Ceiling`.
   - *Repair* ([`MainTheorem.lean`](Papers/arxiv_2304_11471/MainTheorem.lean)): `thm5_log_bound_of_part1` proves that `Thm5Part1` ($u(n) / (2n + 1)! \in \mathbb{Z}_2$) implies $v_2(u(n)) \ge 2n - \lceil \log_2(n) \rceil$ for all $n \ge 2$ and $v_2(u(n)) \ge 2n - \lceil \log_2(n + 1) \rceil$ for all $n \ge 0$.

## Source & Attribution

- **Title**: *The congruence properties of Romik's sequence of Taylor coefficients of Jacobi's theta function $\theta_3$*
- **Author(s)**: Christian Krattenthaler, Thomas W. Müller
- **Copyright**: Copyright © 2023 Christian Krattenthaler, Thomas W. Müller (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.11471 (`arXiv:2304.11471v4`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every theorem, proposition, lemma, and corollary proved in Sections 1–12 of `main.tex` (`arXiv:2304.11471`) is proved in Lean 4 under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero extra axioms.
- Section 13's open conjectures (`Conj1Part1`–`Thm5Part3`) are represented as `Prop` definitions, accompanied by proved specializations/implications (`conj1Part2a_true`, `conj4Part2_implies_conj4Part1Pure`, `thm5_log_bound_of_part1`, `thm5Part3_at_zero_iff_thm5Part1`) and formal disproofs (`not_conj5Part3`, `not_thm5Part2Ceiling_at_one`).
- **Introductory background disclosures**:
  - Equation (1.1) (Romik's 2020 Taylor expansion relating $d(n)$ to $\theta_3(i \frac{1+z}{1-z})$) and Footnote 2 (`main.tex`, lines 270–281, adapting the Rodríguez Villegas–Zagier polynomial recursion to $d(n) = 2^{-n} p_{2n}(0)$) are background motivational remarks in Section 1; the paper defines $u(n)$, $v(n)$, $r(n, k)$, and $d(n)$ recursively in Section 2 ((2.2)–(2.8)) and builds all proofs on that construction. We formalize the classical special value $\theta_3(i) = \pi^{1/4} / \Gamma(3/4)$ (`jacobiTheta_I_re`) and the Section 2 exponential/hypergeometric series identities ((2.1), (2.5)) directly from canonical Jacobi theta and ${}_2F_1$ libraries, while leaving the modular-form Taylor expansion (1.1) and Footnote 2 remark unproved.
  - Eight minor statement discrepancies between the literal compiled text of `main.tex` and what the proofs establish (including refuting counterexamples on genuine objects and amended formulations) are documented in `## Formalization Notes`.

## Module Map

| Module | Paper Coverage | Key Declarations |
|:--- |:--- |:--- |
| [`Papers/arxiv_2304_11471/`](Papers/arxiv_2304_11471/) | Umbrella export | Re-exports all 14 modules |
| [`Defs.lean`](Papers/arxiv_2304_11471/Defs.lean) | Sections 1–4 (Lemmas 3–6, (2.2), (2.6)) | `pi1`, `pi3`, `genU`, `romikU`, `genRecV`, `romikV`, `legendre_formula`, `kummer_theorem`, `carries_eq_digits_sum` |
| [`PartitionsAndMatrices.lean`](Papers/arxiv_2304_11471/PartitionsAndMatrices.lean) | Sections 1–2 (partition tuples, (2.9)–(2.11)) | `partitionTuples`, `oddPartitionTuples`, `partitionProdFactorial_dvd`, `romikROf`, `romikRInvOf`, `romikR`, `romikRInv`, `romikr`, `romikD` |
| [`GeneratingSeries.lean`](Papers/arxiv_2304_11471/GeneratingSeries.lean) | Sections 1–2 formal EGFs | `seriesUOf`, `seriesU`, `seriesF1`, `seriesF3`, `seriesVOf`, `seriesV`, `seriesF3_mul_seriesU`, `seriesVOf_sq` |
| [`Hypergeometric.lean`](Papers/arxiv_2304_11471/Hypergeometric.lean) | Section 2 analytic ${}_2F_1$ identities ((2.1), (2.5)) | `tsum_seriesU_eq_ordinaryHypergeometric`, `tsum_seriesV_sq_eq_ordinaryHypergeometric`, `tsum_seriesV_eq_sqrt_ordinaryHypergeometric` |
| [`LagrangeMatrix.lean`](Papers/arxiv_2304_11471/LagrangeMatrix.lean) | Section 2 (Proposition 2, (2.12)) and $v(n)$ partition expansion | `sum_romikR_mul_romikRInv`, `sum_romikRInv_mul_romikR`, `romikD_eq_sum_romikRInv_mul_romikV`, `genRecV_eq_sum_partitionTuples`, `romikD_one`, `romikD_two` |
| [`OddPrimesU.lean`](Papers/arxiv_2304_11471/OddPrimesU.lean) | Section 4 (Lemma 7, Proposition 8, Theorem 9, Remark 10, Theorem 11, Remark 12, Lemmas 13–14) | `romikU_dvd_prime_pow_of_mod_four_eq_three`, `romikU_dvd_prime_pow_of_mod_four_eq_one`, `isSquare_romikU_half_prime_sub_one_zmod`, `exists_genU_not_dvd_prime_sq_without_half_dvd`, `exists_genU_not_dvd_prime_without_shift_modEq` |
| [`OddPrimesV.lean`](Papers/arxiv_2304_11471/OddPrimesV.lean) | Section 5 (Lemma 15, Proposition 16, Theorem 17, Remark 18, Theorem 19, Remark 20) | `romikV_dvd_prime_pow`, `romikV_dvd_prime_pow_of_mod_four_eq_one` |
| [`ModThreeFour.lean`](Papers/arxiv_2304_11471/ModThreeFour.lean) | Sections 6–7 (Proposition 21, Theorems 22–23) | `romikRInv_two_mul_dvd_of_mod_four_eq_three`, `romikRInv_two_mul_mul_romikV_dvd_of_mod_four_eq_three`, `romikD_dvd_prime_pow_of_mod_four_eq_three`, `exists_romikRInv_mul_romikV_not_dvd_at_zero` |
| [`TwoAdicValuations.lean`](Papers/arxiv_2304_11471/TwoAdicValuations.lean) | Section 8 (Lemma 24, Corollaries 25–26, Lemmas 27–30) | `padicValNat_two_mul_factorial_div_c2`, `max_padicValNat_le_evenPartition_quotient`, `partitionsWithBlockCounts`, `card_partitionsWithBlockCounts` |
| [`TwoPowersV.lean`](Papers/arxiv_2304_11471/TwoPowersV.lean) | Section 8 (Theorem 31) | `genRecV_periodic_two_pow`, `romikV_periodic_two_pow` |
| [`TwoPowers.lean`](Papers/arxiv_2304_11471/TwoPowers.lean) | Sections 8–10 (Theorems 32–34) | `genRecV_mod_four`, `romikV_mod_four`, `romikRInv_add_two_mul_periodic_two_pow`, `romikD_periodic_two_pow`, `romikD_mod_four`, `exists_genRecV_two_not_modEq_three` |
| [`ModOneFourValuations.lean`](Papers/arxiv_2304_11471/ModOneFourValuations.lean) | Section 11 (Lemma 35, Remark 36, Lemma 37, Remark 38, Lemmas 39–40) | `romikRInvUnsignedTerm`, `neg_half_le_digit_defect`, `lem16_padicValInt_ge`, `lem17_padicValInt_ge`, `lem13_padicValInt_ge` |
| [`ModOneFour.lean`](Papers/arxiv_2304_11471/ModOneFour.lean) | Sections 11–12 (Theorems 41–42, half-totient congruence) | `mul_romikRInvOf_periodic_of_mod_four_eq_one`, `romikD_periodic_prime_pow_of_mod_four_eq_one`, `romikD_add_half_totient_modEq` |
| [`MainTheorem.lean`](Papers/arxiv_2304_11471/MainTheorem.lean) | Section 1 (Theorem 1, (1.2)), Section 13 (Conjectures 43–48), Section 11 counterexamples | `jacobiTheta_I_re`, `romikD_main_theorem`, `romikD_mod_five`, `romikRInv_two_add`, `Conj1Part1`–`Thm5Part3`, `conj5Part3_counterexample`, `not_thm5Part2Ceiling_at_one`, `thm5_log_bound_of_part1` |

## Shared Library Extensions

Two reusable domain modules in `PaperLib/` support this formalization under standard Lean axioms:

- [`PaperLib/NumberTheory/Padics/LegendreKummer.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumberTheory/Padics/LegendreKummer.lean): `Nat.padicCarries`, Legendre's carry-digit identity, Kummer's theorem, borrow lower bounds, and prime-power block congruences for $p$-coprime factorials and odd double factorials.
- [`PaperLib/RingTheory/LaurentSeries/LagrangeInversion.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/RingTheory/LaurentSeries/LagrangeInversion.lean): Formal Lagrange Inversion via residue pairing invariance (`LaurentSeries.nsmul_coeff_substInvOfIsUnit_pow`, `LaurentSeries.coeff_substInvOfIsUnit_pow`) and factorial-rescaled lower-triangular matrix inversion (`LaurentSeries.sum_laurentPowerMat_mul_laurentInvPowerMat`, `LaurentSeries.sum_laurentInvPowerMat_mul_laurentPowerMat`).
