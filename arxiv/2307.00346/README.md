# A Menon-Type Identity Derived Using Cohen–Ramanujan Sum (`arXiv:2307.00346v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Arya Chandran and K Vishnu Namboothiri, *"A Menon-type Identity derived using Cohen-Ramanujan sum"* (`arXiv:2307.00346v1`).

## Formalization Notes

The notes below record two minor typographical statement discrepancies encountered while formalizing Arya Chandran and K Vishnu Namboothiri, *A Menon-type Identity derived using Cohen-Ramanujan sum* (`arXiv:2307.00346v1`, https://arxiv.org/abs/2307.00346). Neither affects the validity of the main Menon-type identity (Theorem 3.4), since the authors' proofs in Section 3 use the intended mathematical expressions.

---

### 1. Product Formula Index for Cohen's Totient $\varphi_s(n)$ (Section 2, `main.tex` lines 104–105)

#### Source Statement (`arXiv:2307.00346v1`, Section 2, p. 2, lines 104–105)

Citing E. Cohen (*Some totient functions*, Duke Math. J. **23**(4):515–522, 1956, Theorem 3), Section 2 writes:

$$\phi_s(n) = n^s \prod_{\substack{p^s \mid n \\ p \text{ prime}}} \left(1 - \frac{1}{p^s}\right),$$

followed immediately by the conclusion $\phi_s(n) = \Phi_s(n^s)$.

#### Note

In Cohen (1956, Theorem 3, p. 516), the product ranges over primes $p \mid n$ (equivalently, primes $p$ such that $p^s \mid n^s$, as used later in the proof of Lemma 3.1 on line 135 of `main.tex`), rather than primes satisfying $p^s \mid n$. When $s \ge 2$ and $n$ has a prime factor of multiplicity strictly less than $s$ — for example, at the positive integers $s = 2$ and $n = 6$ — no prime satisfies $p^2 \mid 6$, so the printed product evaluates to $6^2 \cdot 1 = 36$, whereas $\varphi_2(6) = \Phi_2(36) = 24$.

#### Counterexample and Amended Statement in Lean

- **Counterexample under all standing assumptions (`0 < s`, `0 < n`)**:
  - `Papers.arxiv_2307_00346.cohenTotient_two_six_ne_pow_mul_prod_pow_dvd` and `Papers.arxiv_2307_00346.not_forall_cohenTotient_eq_pow_mul_prod_pow_dvd` in `Papers/arxiv_2307_00346/Preliminaries.lean` verify at $s = 2, n = 6$ that $\varphi_2(6) = 24 \neq 36$.
- **Amended statements**:
  - `Papers.arxiv_2307_00346.cast_cohenTotient_eq_pow_mul_prod` in `Papers/arxiv_2307_00346/Preliminaries.lean` proves $\varphi_s(n) = n^s \prod_{p \mid n,\, p \text{ prime}} (1 - 1 / p^s)$ for all positive integers $s, n \ge 1$ over any field of characteristic zero.
  - `Papers.arxiv_2307_00346.primeFactors_pow_filter_pow_dvd` and `Papers.arxiv_2307_00346.cast_cohenTotient_eq_pow_mul_prod_pow_dvd_pow` in `Papers/arxiv_2307_00346/Preliminaries.lean` establish the equivalent $p^s \mid n^s$ indexing that directly yields $\varphi_s(n) = \Phi_s(n^s)$.

---

### 2. Outer Totient Factor in Lemma 3.2 (Section 3, `main.tex` line 150)

#### Source Statement (`arXiv:2307.00346v1`, Section 3, Lemma 3.2, line 150)

For an arbitrary function $\psi : \mathbb{N}^2 \to \mathbb{C}$ and positive integers $n, s$ (with $k$ serving as the bound summation index on the left-hand side), the displayed statement of Lemma 3.2 prints:

$$\sum_{k=1}^{n^s} \psi(k; n^s)\,(k, n^s)_s = \sum_{d^s \mid n^s} \Phi_s(n^s) \sum_{j=1}^{\frac{n^s}{d^s}} \psi(d^s j; n^s).$$

#### Note

In the displayed statement on line 150, $\Phi_s(n^s)$ appears in place of $\Phi_s(d^s)$. The authors' proof of Lemma 3.2 (lines 163–165) derives the intended factor $\Phi_s(d^s)$, and the proof of Lemma 3.3 (line 178) likewise applies Lemma 3.2 with $\Phi_s(d^s)$. At the positive integers $n = 6, s = 2$ with the constant function $\psi \equiv 1$, the left-hand side $\sum_{k=1}^{36} (k, 36)_2$ equals $119$, whereas the printed right-hand side with $\Phi_2(36) = 24$ equals $24 \cdot (36 + 9 + 4 + 1) = 1200$.

#### Counterexample and Amended Statement in Lean

- **Counterexample under all standing assumptions (`0 < n`, `0 < s`)**:
  - `Papers.arxiv_2307_00346.sum_Icc_mul_genGcd_ne_kleeTotient_pow_two_six`, `Papers.arxiv_2307_00346.not_forall_sum_Icc_mul_genGcd_eq_kleeTotient_pow`, and `Papers.arxiv_2307_00346.not_forall_sum_Icc_mul_genGcd_eq_powDivisors_kleeTotient_pow` in `Papers/arxiv_2307_00346/TotientIdentities.lean` verify at $n = 6, s = 2, \psi \equiv 1$ that $119 \neq 1200$ under both divisor-root and $s$-th-power-divisor indexings.
- **Amended statements**:
  - `Papers.arxiv_2307_00346.sum_Icc_mul_genGcd_eq`, `Papers.arxiv_2307_00346.sum_Icc_mul_genGcd_eq_sum_powDivisors`, and `Papers.arxiv_2307_00346.sum_Icc_mul_genGcd_eq_sum_divisors` in `Papers/arxiv_2307_00346/TotientIdentities.lean` prove the sharp identity with $\Phi_s(d^s)$ for all $\psi : \mathbb{N} \times \mathbb{N} \to \mathbb{C}$ and all positive integers $n, s \ge 1$.

## Source & Attribution

- **Title**: *A Menon-type Identity derived using Cohen-Ramanujan sum*
- **Author(s)**: Arya Chandran, K Vishnu Namboothiri
- **Copyright**: Copyright © 2023 Arya Chandran, K Vishnu Namboothiri (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.00346 (`arXiv:2307.00346v1`; arXiv math.NT, 2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2307_00346/`, `Papers/arxiv_2307_00346/Preliminaries.lean`, `Papers/arxiv_2307_00346/TotientIdentities.lean`, `Papers/arxiv_2307_00346/MenonIdentity.lean`) and companion `README.md` is an AI-generated mathematical formalization adapted from `arXiv:2307.00346v1` (with formalization notes on two minor typographical statement discrepancies recorded in `## Formalization Notes`). No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every definition, arithmetic property, lemma, theorem, and corollary in the compiled preprint (`arXiv:2307.00346v1`, Sections 1–3) is formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero imported megatheorems and zero open-conjecture or conditional hypotheses:

1. **Generalized GCDs, Klee's and Cohen's totients, and Cohen–Ramanujan sums (Sections 1–2)**:
   - $s$-power-free positive integers (`Nat.IsPowerFree`, `Papers.arxiv_2307_00346.isPowerFree_iff_forall_one_lt`), the $s$-th root part $L_s(n)$ (`Papers.arxiv_2307_00346.nthRootPart`), and the $s$-th power divisor counting function $\tau_s$ (`ArithmeticFunction.powDivisorCount`, `Papers.arxiv_2307_00346.powDivisorRoots`, `Papers.arxiv_2307_00346.powDivisors`).
   - Cohen's generalized greatest common divisor $(a, b)_s$ on $\mathbb{N}$, $\mathbb{Z}$, and finite families (`Nat.genGcd`, `Papers.arxiv_2307_00346.intGenGcd`, `Papers.arxiv_2307_00346.finsetGenGcd`), proved equal to the greatest positive $s$-th power dividing all arguments when not all zero (`Papers.arxiv_2307_00346.isGreatest_natGenGcd`, `Papers.arxiv_2307_00346.isGreatest_intGenGcd`, `Papers.arxiv_2307_00346.isGreatest_finsetGenGcd`), reducing to the usual GCD at $s = 1$.
   - Klee's totient $\Phi_s(n)$ (`ArithmeticFunction.kleeTotient`), complete and $s$-reduced residue systems (`Papers.arxiv_2307_00346.IsCompleteResidueSystem`, `Papers.arxiv_2307_00346.sReducedResidueSystem`), Cohen's totient $\varphi_s(n)$ (`Papers.arxiv_2307_00346.cohenTotient`), characteristic-zero Euler-type product formulas (`Papers.arxiv_2307_00346.cast_kleeTotient_eq_mul_prod`, `Papers.arxiv_2307_00346.cast_cohenTotient_eq_pow_mul_prod`), and the identities $\varphi_s(n) = \Phi_s(n^s) = J_s(n)$ and $\Phi_1 = J_1 = \varphi_1 = \varphi$ (`Papers.arxiv_2307_00346.cohenTotient_eq_kleeTotient_pow`, `Papers.arxiv_2307_00346.cohenTotient_eq_jordanTotient`, `Papers.arxiv_2307_00346.cohenTotient_one_left`).
   - Eckford Cohen's exponential Ramanujan sum $c_r^s(n) = \sum_{1 \le h \le r^s,\, (h, r^s)_s = 1} e^{2\pi i n h / r^s}$ (`Complex.cohenRamanujanSum`, `Papers.arxiv_2307_00346.cohenRamanujanSum_eq_sum_exp`), its Kluyver–Cohen Möbius expansion $c_r^s(n) = \sum_{d \mid r,\, d^s \mid n} \mu(r / d)\,d^s$ (`CRS1`, `Papers.arxiv_2307_00346.cohenRamanujanSum_eq_sum_divisors`), the Cohen–Hölder closed form $c_r^s(n) = \frac{\varphi_s(r)\,\mu(d)}{\varphi_s(d)} = \frac{\Phi_s(r^s)\,\mu(d)}{\Phi_s(d^s)}$ for $d^s = r^s / (n, r^s)_s$ (`CRS2`, `Papers.arxiv_2307_00346.cohenRamanujanSum_eq_cohenTotient_mul_moebius_div`, `Papers.arxiv_2307_00346.cohenRamanujanSum_eq_kleeTotient_mul_moebius_div`), evenness $c_r^s(-n) = c_r^s(n)$ (`CRS3`, `Complex.cohenRamanujanSum_neg_right`), and evaluation $c_r^s(1) = \mu(r)$ (`CRS4`, `Papers.arxiv_2307_00346.cohenRamanujanSum_one_right`).
2. **Introductory multi-tuple Menon-type identity (Section 1)**:
   - Formalization and proof of the $(k, r)$-tuple generalized Menon identity (`Papers.arxiv_2307_00346.sum_menonTupleGenGcd_eq`, citing Chandran–Thomas–Namboothiri 2022), its single-variable corollary (`Papers.arxiv_2307_00346.sum_genGcd_sub_one_of_menonTuple`), and composite $s = 2, n = 6$ non-vacuity and evaluation witnesses.
3. **Harmonic derivation of the Menon-type identity via Cohen–Ramanujan sums (Section 3)**:
   - Preparatory identities: $n^s / \Phi_s(n^s) = \sum_{d \mid n} \mu(d)^2 / \Phi_s(d^s)$ (Lemma 3.1, `Papers.arxiv_2307_00346.pow_div_kleeTotient_pow_eq_sum_moebius_sq`), the weighted generalized GCD sum (amended Lemma 3.2, `Papers.arxiv_2307_00346.sum_Icc_mul_genGcd_eq`), and the exponential generalized GCD sum $\sum_{b=1}^{n^s} (b, n^s)_s\,e^{2\pi i b j / n^s} = \sum_{d^s \mid (j, n^s)_s} d^s\,\Phi_s(n^s / d^s)$ (Lemma 3.3, `Papers.arxiv_2307_00346.sum_Icc_genGcd_mul_exp_eq`).
   - Headline theorem (Theorem 3.4, `Papers.arxiv_2307_00346.sum_genGcd_sub_one_eq_kleeTotient_mul_powDivisorCount` and `Papers.arxiv_2307_00346.sum_intGenGcd_sub_one_eq_kleeTotient_mul_powDivisorCount`): for all positive integers $n, s \ge 1$,
     $$\sum_{\substack{a = 1 \\ (a, n^s)_s = 1}}^{n^s} (a - 1, n^s)_s = \Phi_s(n^s)\,\tau_s(n^s),$$
     derived directly through the Fourier–Cohen–Ramanujan expansion (`Papers.arxiv_2307_00346.menonTypeSum_eq_sum_cohenRamanujanSum`) and generalized-GCD fiber decomposition (`Papers.arxiv_2307_00346.menonTypeSum_eq_sum_moebius_sq_divisors`), together with classical Menon's identity at $s = 1$ (`Papers.arxiv_2307_00346.sum_genGcd_sub_one_one_right`, `Nat.sum_Icc_coprime_gcd_sub_one`) and composite $s = 2, n = 6$ evaluations.

## Module Structure

| Source Section (`arXiv:2307.00346v1`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Foundational arithmetic functions (`Nat.genGcd`, `Nat.IsPowerFree`, $\Phi_s$, $\tau_s$, $J_s$, $c_r^s(n)$, classical Menon's identity) | `PaperLib/NumberTheory/CohenRamanujan/Basic.lean`, `PaperLib/NumberTheory/CohenRamanujan/Sums.lean`, `PaperLib/NumberTheory/ArithmeticFunction/JordanTotient.lean`, `PaperLib/NumberTheory/ArithmeticFunction/Menon.lean` | `Nat.genGcd`, `Nat.IsPowerFree`, `ArithmeticFunction.kleeTotient`, `ArithmeticFunction.powDivisorCount`, `ArithmeticFunction.jordanTotient`, `Complex.cohenRamanujanSum`, `Int.cohenRamanujanSum`, `Complex.cohenRamanujanSum_neg_right`, `Nat.sum_Icc_coprime_gcd_sub_one` |
| Sections 1–2: Integer/finite-family $(a, b)_s$, residue systems, Cohen's $\varphi_s$, product formulas, and `CRS1`–`CRS4` (Cohen–Hölder) | `Papers/arxiv_2307_00346/Preliminaries.lean` | `Papers.arxiv_2307_00346.intGenGcd`, `Papers.arxiv_2307_00346.finsetGenGcd`, `Papers.arxiv_2307_00346.IsCompleteResidueSystem`, `Papers.arxiv_2307_00346.sReducedResidueSystem`, `Papers.arxiv_2307_00346.cohenTotient`, `Papers.arxiv_2307_00346.cast_kleeTotient_eq_mul_prod`, `Papers.arxiv_2307_00346.cast_cohenTotient_eq_pow_mul_prod`, `Papers.arxiv_2307_00346.cohenRamanujanSum_eq_cohenTotient_mul_moebius_div`, `Papers.arxiv_2307_00346.cohenRamanujanSum_eq_kleeTotient_mul_moebius_div` |
| Section 1 (Theorem 1.1 & eq. (2)) and Section 3 (Lemmas 3.1–3.2) | `Papers/arxiv_2307_00346/TotientIdentities.lean` | `Papers.arxiv_2307_00346.menonTupleGenGcd`, `Papers.arxiv_2307_00346.sum_menonTupleGenGcd_eq`, `Papers.arxiv_2307_00346.sum_genGcd_sub_one_of_menonTuple`, `Papers.arxiv_2307_00346.pow_div_kleeTotient_pow_eq_sum_moebius_sq`, `Papers.arxiv_2307_00346.sum_Icc_mul_genGcd_eq` |
| Section 1 (eq. (1)) and Section 3 (Lemma 3.3 & Theorem 3.4 via Cohen–Ramanujan sums) | `Papers/arxiv_2307_00346/MenonIdentity.lean` | `Papers.arxiv_2307_00346.sum_Icc_genGcd_mul_exp_eq`, `Papers.arxiv_2307_00346.menonTypeSum_eq_sum_cohenRamanujanSum`, `Papers.arxiv_2307_00346.menonTypeSum_eq_sum_moebius_sq_divisors`, `Papers.arxiv_2307_00346.sum_intGenGcd_sub_one_eq_kleeTotient_mul_powDivisorCount`, `Papers.arxiv_2307_00346.sum_genGcd_sub_one_eq_kleeTotient_mul_powDivisorCount`, `Papers.arxiv_2307_00346.sum_genGcd_sub_one_one_right` |
| Paper Umbrella | `Papers/arxiv_2307_00346/` | Re-exports `Preliminaries`, `TotientIdentities`, and `MenonIdentity` |

See `## Formalization Notes` for details on the two minor typographical statement discrepancies in `arXiv:2307.00346v1` and their corresponding Lean counterexamples and amended statements.
