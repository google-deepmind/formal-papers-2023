# Congruence Properties on the Parity of $(a, b, m)$-Copartitions of $n$

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yudhisthira Jamudulia, *"Congruence properties on the parity of the numbers
of $(a,b,m)$-copartitions of $n$"* (`arXiv:2303.13376v1`). Every declaration is verified under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no external axioms or
megatheorems.

## Formalization Notes

The notes below record statement discrepancies identified while formalizing Yudhisthira Jamudulia,
*"Congruence properties on the parity of the numbers of $(a,b,m)$-copartitions of $n$"*
(`arXiv:2303.13376v1`, `main.tex`) under standard Lean axioms. Each
entry cites the compiled location in `main.tex` and points to the corresponding Lean counterexample
and amended theorem in `namespace Papers.arxiv_2303_13376`.

### 1. Definition 1.1 (`main.tex`, lines 74–76): typographical repetition of $\gamma$ for $\sigma$

- **Source text**: Line 75 defines an $(a, b, m)$-copartition $(\gamma, \rho, \sigma)$ by stating
  *"where each of the parts of $\gamma$ is at least $a$ and congruent to $a \pmod{m}$, each of the
  parts of $\gamma$ is at least $b$ and congruent to $b \pmod{m}$"*.
- **Note**: The second $\gamma$ is a typographical repetition for $\sigma$ (cf. Burson and Eichhorn,
  *Ann. Comb.* 26 (2022), Definition 1.1). For $(a, b, m) = (1, 3, 4)$, no integer satisfies both
  $x \equiv 1 \pmod{4}$ and $x \equiv 3 \pmod{4}$, whereas Example 1.1 (`main.tex`, lines 77–82)
  lists six copartitions with nonempty $\gamma$ (such as $(\{9, 1^3\}, \emptyset, \emptyset)$) and
  restricts $\sigma$ to parts $\ge 3$ congruent to $3 \pmod{4}$, with $\rho = \emptyset$ whenever
  $\gamma$ or $\sigma$ is empty (as in $(\emptyset, \emptyset, \{3^4\})$).
- **Lean declarations (`Basic.lean`)**: `Copartition`, `copartitionEquivPartitionTriple`,
  `example_1_1_cp_1_3_4_12`, `example_1_1_equiv`.

### 2. Corollary 1.3 (`main.tex`, lines 136–142): progression modulus $49k + r$ vs. $121k + r$

- **Source text**: Corollary 1.3 (citing Burson and Eichhorn, `arXiv:2201.04247`, Corollary 4.7)
  states that for $r \in \{3, 14, 36, 47, 58, 69, 80, 91, 102, 113\}$ and every $k \ge 0$,
  $cp_{3,1,4}(49k + r) \equiv 0 \pmod{2}$.
- **Note**: The ten listed residues form the $p = 11$ ($p^2 = 121$, $24\delta \equiv 1
  \pmod{121}$ with $\delta = -5$) specialization of Corollary 1.1 (Eq. (1.5)), whereas $49k + r$
  repeats the $p = 7$ modulus from Corollary 1.2. At $r = 47$ and $k = 1$, $49 \cdot 1 + 47 = 96$
  and $cp_{3,1,4}(96)$ is odd.
- **Lean counterexample & repair (`Congruences314.lean`)**: `cp_3_1_4_96_mod_two`,
  `counterexample_corollary_1_3_forty_nine`, and amended theorem `cp_3_1_4_one_twenty_one_add`
  (`cp_3_1_4_one_twenty_one_add_modEq`) proving $cp_{3,1,4}(121k + r) \equiv 0 \pmod{2}$.

### 3. Theorem 3.1 (lines 195–229) and Corollary 3.1 (lines 230–239): condition $p \equiv 3 \pmod{4}$ and odd-step shift in Eq. (3.5)

- **Source text**: Theorem 3.1 (Eq. (3.1)) states $\sum_{n=0}^{\infty} cp_{3,1,4}(p^{2\alpha} n +
  5\frac{p^{2\alpha}-1}{24}) q^n \equiv f(-q)^5 \pmod{2}$ for any prime $p \ge 5$ and $\alpha \ge 0$
  via intermediate Eq. (3.5) (line 221) with shift $5\frac{p^{2\alpha+1}-1}{24}$, and
  Corollary 3.1 (Eq. (3.7)) deduces vanishing modulo $2$ along $p^{2\alpha} n + \frac{(24j + 5p)p^{2\alpha-1} -
  5}{24}$ for $\alpha \ge 1$ and $1 \le j \le p - 1$.
- **Note**: Since $f(-q)^5 \equiv f(-q^4) f(-q) \pmod{2}$, isolating a unique pivot in
  Eq. (3.4) requires $(6k_2 + 1)^2 + 4(6k_1 + 1)^2 \equiv 0 \pmod{p}$ to admit only
  $6k_1 + 1 \equiv 6k_2 + 1 \equiv 0 \pmod{p}$, which holds if and only if $\left(\frac{-1}{p}\right)
  = -1$, i.e. $p \equiv 3 \pmod{4}$. For $p = 5 \equiv 1 \pmod{4}$, $\alpha = 1, n = 0$ gives
  $cp_{3,1,4}(5) = 2 \not\equiv 1 = [q^0] f(-q)^5 \pmod{2}$, and in Corollary 3.1 at
  $p = 5, \alpha = 1, j = 1, n = 0$ one has $cp_{3,1,4}(10) = 5 \equiv 1 \pmod{2}$. Moreover, in
  Eq. (3.5), substituting $m = pn + 5\frac{p^2-1}{24}$ into $p^{2\alpha} m +
  5\frac{p^{2\alpha}-1}{24}$ yields shift $5\frac{p^{2\alpha+2}-1}{24}$ rather than
  $5\frac{p^{2\alpha+1}-1}{24}$ (for $p \equiv 3 \pmod{4}$, $24 \nmid p^{2\alpha+1} - 1$).
- **Lean counterexamples & repairs (`Congruences314.lean`)**:
  `counterexample_thm_3_1_without_mod_four`, `not_twentyFour_dvd_pow_two_mul_add_one_sub_one`,
  `counterexample_eq_c8_literal_shift`, `counterexample_corollary_3_1_without_mod_four`; repaired
  theorems `dissect_pow_two_mul_cpSeries_3_1_4_zmod2`, `cp_3_1_4_pow_two_mul_modEq`,
  `dissect_pow_two_mul_add_one_cpSeries_3_1_4_zmod2`, `cp_3_1_4_pow_two_mul_add_one_modEq`,
  `cp_3_1_4_cor_3_1_mod_two`, `cp_3_1_4_cor_3_1_modEq`, and
  `dissect_cor_3_1_cpSeries_3_1_4_zmod2`.

### 4. Corollary 3.2 (lines 240–250): Legendre symbol hypothesis on $f(-q)^5$

- **Source text**: Corollary 3.2 (Eq. (3.8)) states $cp_{3,1,4}(p^{2\alpha+1} n + \frac{(24j+5)p^{2\alpha} -
  5}{24}) \equiv 0 \pmod{2}$ for $1 \le j \le p - 1$ when $\left(\frac{24j+5}{p}\right) = -1$.
- **Note**: Non-representability as a single pentagonal number modulo $p$
  ($\left(\frac{24j+1}{p}\right) = -1$) implies $[q^{pn+j}] f(-q) = 0$
  (`coeff_pentagonalSeries_eq_zero_of_jacobiSym_eq_neg_one`), whereas Theorem 3.1 reduces modulo $2$
  to $f(-q)^5 \equiv f(-q^4) f(-q)$, whose nonzero coefficients satisfy $24m + 5 = (6k_2 + 1)^2 +
  4(6k_1 + 1)^2$. At $p = 7 \equiv 3 \pmod{4}$, $\alpha = 0, n = 0, j = 4$, one has
  $\left(\frac{24 \cdot 4 + 5}{7}\right) = \left(\frac{101}{7}\right) = -1$, while
  $cp_{3,1,4}(4) = 1$ is odd.
- **Lean counterexample & repairs (`Congruences314.lean`)**: `counterexample_corollary_3_2_jacobiSym`,
  inert-prime valuation repair `cp_3_1_4_cor_3_2_mod_two` (`cp_3_1_4_cor_3_2_modEq`), and
  unconditional two-prime progression `cp_3_1_4_two_prime_progression_mod_two`.

### 5. Theorem 3.2 (lines 251–264): omitted factor $n$ and condition $p_s \equiv 3 \pmod{4}$

- **Source text**: Eq. (3.9) (line 254) writes $\sum_{n=0}^{\infty}
  cp_{3,1,4}\left(\prod_{s=1}^l p_s^2 + 5\frac{\prod_{s=1}^l p_s^2 - 1}{24}\right) q^n \equiv
  f(-q)^5 \pmod{2}$ for primes $p_1, \dots, p_l$.
- **Note**: Line 254 omits the factor $n$ multiplying $\prod_{s=1}^l p_s^2$ (present on line
  261 of the proof), and omits the prime conditions $p_s \ge 5$ and $p_s \equiv 3 \pmod{4}$ needed at
  each inductive step via Theorem 3.1.
- **Lean counterexamples & repairs (`Congruences314.lean`)**: `counterexample_thm_3_2_missing_n_nil`,
  `counterexample_thm_3_2_missing_n`, `counterexample_thm_3_2_without_mod_four`; amended theorems
  `dissect_prod_sq_cpSeries_3_1_4_zmod2` and `cp_3_1_4_prod_sq_modEq`.

### 6. Theorem 3.3 (lines 266–298), Corollaries 3.3–3.4 (lines 300–320), and Theorem 3.4 (lines 322–335)

- **Source text**: Eq. (3.12) (line 280) applies both $f_2 \equiv f_1^2 \pmod{2}$ and
  $f_3 \equiv f_1^3 \pmod{3}$ in $\sum_{n \ge 0} cp_{5,1,6}(n) q^n = \frac{f_2 f_3}{f_1}$ to write
  $\sum_{n \ge 0} cp_{5,1,6}(n) q^n \equiv f_1^4 \pmod{6}$, from which Theorem 3.3 (Eq. (3.10),
  omitting $q^n$), Eq. (3.14) (with shift $4\frac{p^{2\alpha+1}-1}{24}$), Corollary 3.3
  (Eq. (3.16)), Corollary 3.4 (Eq. (3.17) under $\left(\frac{24j+4}{p}\right) = -1$), and
  Theorem 3.4 (Eq. (3.18), omitting $n$ on $\prod_{s=1}^l p_s^2$) state congruences modulo $6$
  for unrestricted primes $p \ge 5$.
- **Note**: Because $f_2 \equiv f_1^2 \pmod{2}$ holds modulo $2$ and $f_3 \equiv f_1^3
  \pmod{3}$ holds modulo $3$, the quotient $f_2 f_3 / f_1$ reduces to $f_1 f_3 \pmod{2}$, to
  $f_1^2 f_2 \pmod{3}$, and by the Chinese remainder theorem to $3 f_1 f_3 + 4 f_1^2 f_2 \pmod{6}$,
  whereas at $n = 1$ one has $cp_{5,1,6}(1) = 1$ and $[q^1] f_1^4 = -4$ (not congruent modulo $6$,
  $3$, or $2$), and in Corollary 3.3 at $p = 5, \alpha = 1, j = 1, n = 0$ one has $cp_{5,1,6}(9) = 2
  \not\equiv 0 \pmod{6}$. Modulo $2$ against $f_1 f_3$, unique-pivot extraction requires
  $(6k_2 + 1)^2 + 3(6k_1 + 1)^2 \equiv 0 \pmod{p}$ to have only the trivial solution modulo $p$,
  i.e. $p \equiv 2 \pmod{3}$ (failing at $p = 7$, where $cp_{5,1,6}(8) = 2$ and $cp_{5,1,6}(15) =
  5$), shift $4\frac{p^{2\alpha+2}-1}{24}$ in Eq. (3.14), factor $n$ restored in Theorem 3.4 (Eq. (3.18)),
  and odd-valuation inert-prime divisibility $\ell \mid 24(pn+j)+4, \ell^2 \nmid 24(pn+j)+4$
  ($\ell \equiv 2 \pmod{3}$ odd prime) in Corollary 3.4 (at $p = 5, \alpha = 0, n = 0, j = 2$,
  $\left(\frac{52}{5}\right) = -1$ while $cp_{5,1,6}(2) = 1$).
- **Lean counterexamples & repairs (`Congruences516.lean`)**:
  - Base modular reductions & refutation of $f_1^4$: `not_cp_5_1_6_modEq_pentagonalSeries_pow_four`,
    `cpSeries_5_1_6_zmod2`, `cp_5_1_6_modEq_two`, `cpSeries_5_1_6_zmod3`, `cp_5_1_6_modEq_three`,
    `cpSeries_5_1_6_zmod6`, `cp_5_1_6_modEq_six`.
  - Theorem 3.3 & Eq. (3.14): `not_thm_3_3_mod_six`, `not_thm_3_3_mod_two_without_mod_three`,
    `not_c19_unrepaired_shift_mod_two`, `dissect_cpSeries_5_1_6_even`, `cp_5_1_6_even_pow_modEq_two`,
    `dissect_cpSeries_5_1_6_odd`, `cp_5_1_6_odd_pow_modEq_two`.
  - Corollaries 3.3 & 3.4: `not_cor_3_3_mod_six_and_three`, `not_cor_3_3_mod_two_without_mod_three`,
    `cp_5_1_6_even_pow_progression_mod_two`, `dissect_cor_3_3_cpSeries_5_1_6_zmod2`,
    `not_cor_3_4_jacobiSym`, `cp_5_1_6_odd_pow_progression_mod_two`,
    `cp_5_1_6_even_pow_inert_progression_mod_two`.
  - Theorem 3.4: `not_thm_3_4_missing_n`, `not_thm_3_4_without_n_and_unrestricted`,
    `dissect_cpSeries_5_1_6_prod_primes`, `cp_5_1_6_prod_primes_modEq_two`.

## Source & Attribution

- **Title**: *Congruence properties on the parity of the numbers of $(a,b,m)$-copartitions of $n$*
  (arXiv metadata title: *Congruence properties on the parity of the numbers of 4(a,b,m)$-copartitions of $n$*)
- **Author(s)**: Yudhisthira Jamudulia
- **Copyright**: Copyright © 2023 Yudhisthira Jamudulia (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.13376 (`arXiv:2303.13376v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Summary

This directory formalizes the definitions, cited background identities, theta-series dissections,
and congruence families of `arXiv:2303.13376v1` inside `namespace Papers.arxiv_2303_13376` under
standard Lean axioms:

- **Section 1 (Introduction & Copartition Identities)**:
  - Definition 1.1 and Example 1.1 (`Copartition`, `copartitionEquivPartitionTriple`, `cp`,
    `cpByParts`, `example_1_1_cp_1_3_4_12`, `example_1_1_equiv`).
  - Andrews' $\mathscr{EO}^*(n)$ partition function on `Nat.Partition n` and Theorem 1.1:
    $cp_{1,1,2}(n) = \mathscr{EO}^*(2n)$ (`IsEOStarPartition`, `eoStar`,
    `copartitionOneOneTwoEquivEOStar`, `cp_one_one_two_eq_eoStar`).
  - Theorem 1.2 (Eq. (1.1)): trivariate generating series in `MvPowerSeries (Fin 3) R` and its
    infinite $q$-Pochhammer product evaluation (`cpMvSeries_mul_tprod`, `cpMvSeries_eq_div_tprod`,
    and univariate specialization `cpSeries_mul_tprod`, for $a, b, m \ge 1$).
  - Theorems 1.3–1.5: closed formulas for $cp_{1,1,1}(n)$, $cp_{0,1,1}(n)$, and $cp_{0,0,1}(n)$ (for
    $n \ge 1$) in terms of integer partitions `Nat.Partition` and divisor counts
    `ArithmeticFunction.sigma 0` (`cp_one_one_one`, `cp_zero_one_one`, `cp_zero_zero_one`).
  - Corollaries 1.1–1.6: prime-square parity progressions for $cp_{3,1,4}(n)$ ($p > 3$,
    $p \equiv 3 \pmod{4}$, including $49k + r$ at $p = 7$ and the repaired $121k + r$ family at
    $p = 11$) and for $cp_{5,1,6}(n)$ ($p > 2$, $p \equiv 2 \pmod{3}$, including $25k + r$ at
    $p = 5$ and $121k + r$ at $p = 11$).
- **Section 2 (Preliminary Results)**:
  - Lemma 2.1 (Eq. (2.1)): the Cui–Gu $p$-dissection of $f(-q)$ for any prime $p \ge 5$, together
    with non-congruence of non-pivot pentagonal exponents modulo $p$ (`cui_gu_dissection`,
    `pentagonal_not_modEq_of_ne`).
  - Lemma 2.2 (Eqs. (2.2)–(2.3)): Frobenius power congruences
    $f_{2k}^m \equiv f_k^{2m} \pmod{2}$ and $f_{3k}^m \equiv f_k^{3m} \pmod{3}$
    (`fSeries_two_mul_pow_zmod`, `coeff_fSeries_two_mul_pow_modEq`, `fSeries_three_mul_pow_zmod`,
    `coeff_fSeries_three_mul_pow_modEq`).
- **Section 3 (Main Results & Statement Repairs)**:
  - Several statements in Section 3 (and Corollary 1.3 in Section 1) require amended hypotheses or
    moduli — notably $121k + r$ in Corollary 1.3, the inert-prime conditions $p \equiv 3 \pmod{4}$
    for $cp_{3,1,4}$ and $p \equiv 2 \pmod{3}$ for $cp_{5,1,6}$, modulo-$2$ reduction against
    $f_1 f_3$ (together with exact modulo-$3$ and Chinese-remainder modulo-$6$ reductions of
    $f_2 f_3 / f_1$), odd-step shift exponents, restored $n$ factors in multi-prime dissections, and
    binary-quadratic-form valuation criteria in Corollaries 3.2 and 3.4. Each discrepancy is paired
    with an explicit compiling counterexample and a proved repair; see `## Formalization Notes` for details.

## Module Map

| File | Contents |
|:--- |:--- |
| `Papers/arxiv_2303_13376/` | Top-level umbrella re-exporting all modules for `arXiv:2303.13376v1`. |
| `Papers/arxiv_2303_13376/Basic.lean` | Definition 1.1 (`Copartition`, `cp`, `cpByParts`), `Nat.Partition` triple equivalence, computable evaluator `copartitionCount`, and Example 1.1 (`cp 1 3 4 12 = 7`). |
| `Papers/arxiv_2303_13376/EOStar.lean` | Andrews' $\mathscr{EO}^*(n)$ predicate and counting function, and combinatorial bijection proving Theorem 1.1 (`cp_one_one_two_eq_eoStar`). |
| `Papers/arxiv_2303_13376/SpecialCases.lean` | Partition generating-series reciprocity, Durfee-hook bijection, and Theorems 1.3, 1.4, and 1.5 (`cp_one_one_one`, `cp_zero_one_one`, `cp_zero_zero_one`). |
| `Papers/arxiv_2303_13376/GenFun.lean` | Theorem 1.2 (Eq. (1.1)): trivariate generating series `cpMvSeries` and univariate specialization `cpSeries_mul_tprod`. |
| `Papers/arxiv_2303_13376/Dissection.lean` | Euler series `fSeries`, Ramanujan theta series `ramanujanTheta`, Lemma 2.1 (`cui_gu_dissection`), and Lemma 2.2 (`fSeries_two_mul_pow_zmod`, `fSeries_three_mul_pow_zmod`). |
| `Papers/arxiv_2303_13376/DissectionExtractions.lean` | $p$- and $p^2$-dissection extractions for $f_1^5 \pmod{2}$ and $f_1 f_3 \pmod{2}$, Legendre non-residue vanishing, and inert-prime valuation obstructions. |
| `Papers/arxiv_2303_13376/Congruences314.lean` | Generating function of $cp_{3,1,4}$, Corollaries 1.1–1.3, Theorem 3.1, Corollaries 3.1–3.2, and Theorem 3.2 (with counterexamples and proved repairs). |
| `Papers/arxiv_2303_13376/Congruences516.lean` | Generating function and mod-$2$/$3$/$6$ reductions of $cp_{5,1,6}$, Corollaries 1.4–1.6, Theorem 3.3, Corollaries 3.3–3.4, and Theorem 3.4 (with counterexamples and proved repairs). |
