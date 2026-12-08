# Formalization of arXiv:2301.00365

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Anuj Jakhar, Sumandeep Kaur, and Surender Kumar, *"On common index divisor
of the number fields defined by $x^7+ax+b$"* (`arXiv:2301.00365v1`, 2023).

## Scope and Verification Summary

This formalization is verified entirely under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`) with no additional axioms or `sorry`s.

Because the paper's two main characterization theorems (Theorem 1.1 for $p = 2$ and Theorem 1.5 for
$p = 3$), the $a - 1$ branch of Corollary 1.2, and Example 1.10 are mathematically false under the
paper's standing assumptions, this formalization proves **every sound result of the paper directly**
and **formally disproves** the four false statements under standard Lean axioms (see
[Formalization Notes](#formalization-notes)).

### Sound Results Formalized

| Paper item (`main.tex`, compiled `amsart` numbering) | Lean declaration |
| :--- | :--- |
| Eq. (1.1) (`main.tex:322-324`) | `Papers.arxiv_2301_00365.discr_trinomial_eq_index_sq_mul_discr` |
| Field index $i(K)$ (`main.tex:325`) | `NumberField.fieldIndex` (`PaperLib.NumberTheory.NumberField.HenselCriterion`) |
| Scaling reduction & Assumption (1.2) (`main.tex:335-338`) | `Papers.arxiv_2301_00365.SatisfiesAssumption1`, `scaling_reduction`, `exists_reduced_trinomial` |
| Eq. (1.3) (`main.tex:338-341`) | `Papers.arxiv_2301_00365.discr_trinomial` |
| Corollary 1.2, sound $8 \mid (a + 1)$ half (`main.tex:359-362`) | `Papers.arxiv_2301_00365.isCommonIndexDivisor_two_of_eight_dvd_add_one`, `corollary_1_plus` |
| Corollary 1.3 (`main.tex:363-366`) | `Papers.arxiv_2301_00365.isCommonIndexDivisor_two_of_thirtytwo_dvd`, `corollary_2` |
| Corollary 1.4 (`main.tex:367-370`) | `Papers.arxiv_2301_00365.isCommonIndexDivisor_two_of_onetwentyeight_dvd`, `corollary_3` |
| Corollary 1.6 (`main.tex:404-410`) | `Papers.arxiv_2301_00365.isCommonIndexDivisor_three_of_mod_nine`, `corollary_4` |
| Theorem 1.7 (`main.tex:411-413`) | `Papers.arxiv_2301_00365.theorem_1_3` |
| Remark 1.8 ($a = 0$, $b$ odd $\implies i(K) = 1$) (`main.tex:414-416`) | `Papers.arxiv_2301_00365.remark_index_eq_one_of_a_eq_zero_odd_b` |
| Corollary 1.9 ($a \equiv 15$, $b \equiv 12 \pmod{72} \implies i(K) = 1$) (`main.tex:417-419`) | `Papers.arxiv_2301_00365.corollary_5` |
| Example 1.10 irreducibility (`main.tex:428-430`) | `Papers.arxiv_2301_00365.irreducible_trinomial_17_51` |
| Example 1.11 ($x^7 + 7x + 56$) (`main.tex:432-434`) | `Papers.arxiv_2301_00365.irreducible_trinomial_7_56`, `example_2` |
| Lemma 2.1 (Hensel's criterion) (`main.tex:439`) | `Papers.arxiv_2301_00365.lemma_2_1`, `NumberField.isCommonIndexDivisor_iff_exists_ncard_lt` |

### Bypassed Preliminary Machinery

Section 2 of the source preprint also states **Definitions 2.2–2.5** (Gauss valuation,
$\phi$-Newton polygons, residual polynomials, and $p$-regularity) and **Theorem 2.6** (Ore's
theorem, cited from [SKS1] as a weaker version of Theorem 1.2 of Khanduja–Kumar) as background
proof machinery. These preliminary items are not formalized separately in Lean; instead, they are
bypassed via direct `primeVal`, norm-valuation (`padicValInt_norm_eq_sum`), Dedekind-criterion,
and Hensel-criterion (`lemma_2_1`) proofs.

## Module Map

- `PaperLib/NumberTheory/NumberField/HenselCriterion.lean` — reusable library formalization of
  the field index $i(K)$ and Hensel's 1894 criterion for common index divisors (both directions).
- `Papers/arxiv_2301_00365/` — umbrella module re-exporting the paper formalization.
- `Papers/arxiv_2301_00365/Defs.lean` — trinomial $x^7 + ax + b$, Assumption (1.2), discriminant
  identity $D = -7^7 b^6 - 6^6 a^7$, prime valuations, norm formulas, and the literal conditions of
  Theorems 1.1 and 1.5.
- `Papers/arxiv_2301_00365/LargePrimes.lean` — Lemma 2.1 (Hensel's criterion), Theorem 1.7,
  Remark 1.8, Corollary 1.9, and the full analysis and refutation of Example 1.10.
- `Papers/arxiv_2301_00365/NonMonogenicTwo.lean` — valuation/prime-counting lemmas, the sound
  $8 \mid (a + 1)$ half of Corollary 1.2, and Example 1.11 ($x^7 + 7x + 56$).
- `Papers/arxiv_2301_00365/NonMonogenicHigher.lean` — Corollaries 1.3, 1.4, and 1.6.
- `Papers/arxiv_2301_00365/Refutations.lean` — standing-hypothesis non-vacuity witness and formal
  disproofs of Theorem 1.1, Corollary 1.2, and Theorem 1.5.

## Source & Attribution

- **Title**: *On common index divisor of the number fields defined by $x^7+ax+b$*
- **Author(s)**: Anuj Jakhar, Sumandeep Kaur, Surender Kumar
- **Copyright**: Copyright © 2023 Anuj Jakhar, Sumandeep Kaur, Surender Kumar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.00365 (`arXiv:2301.00365v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

Source preprint: Anuj Jakhar, Sumandeep Kaur, and Surender Kumar, *"On common index divisor of the
number fields defined by $x^7+ax+b$"* (`arXiv:2301.00365v1`, `main.tex`). Statement numbers below
follow the compiled `amsart` numbering of `main.tex`.

All counterexamples and disproofs below are formally proved in Lean 4 under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) while retaining every standing and local hypothesis of
the paper, including irreducibility of $f(x) = x^7 + ax + b \in \mathbb{Z}[x]$ and the minimality
assumption (1.2) (`SatisfiesAssumption1`: for every prime $p$, either $v_p(a) \le 5$ or
$v_p(b) \le 6$). Joint satisfiability of these standing hypotheses is verified by
`Papers.arxiv_2301_00365.standing_hypotheses_inhabited`.

---

### 1. Theorem 1.1 (`main.tex:344-356`)

- **Claimed statement**: Under assumption (1.2), for $K = \mathbb{Q}(\theta)$ with $\theta$ a root
  of an irreducible trinomial $f(x) = x^7 + ax + b \in \mathbb{Z}[x]$, $2 \mid i(K)$ if and only if
  one of conditions (1)–(8) holds; in particular, condition (3) asserts that $a \equiv 1 \pmod{4}$
  and $b \equiv 0 \pmod{4}$ implies $2 \mid i(K)$.
- **Source of discrepancy**: In the proof of Case A1 (`main.tex:515`), for $a \equiv 1 \pmod{4}$
  and $b \equiv 0 \pmod{2}$, the $\phi_2$-Newton polygon of $f$ with respect to
  $\phi_2(x) = x^2 + x + 1$ has a single edge of slope $1/2$ with linear residual polynomial. By
  Ore's theorem, the resulting prime ideal $\mathfrak{p}_2$ has residual degree
  $\deg(\phi_2) \cdot 1 = 2$, not $1$ as written in `main.tex:515`. Consequently, when
  $a \equiv 1 \pmod{4}$ and $b \equiv 0 \pmod{4}$, the factorization of $2\mathcal{O}_K$ is
  $\mathfrak{p}_1 \mathfrak{p}_2^2 \mathfrak{p}_3^2$ with residual degrees $(1, 2, 1)$ (two primes
  of degree $1$ and one of degree $2$), so by Hensel's criterion $2 \nmid i(K)$. Related issues
  affect items (4), (5), and (6) (which share the same degree miscount for $\mathfrak{p}_2$, and
  where `main.tex:345,525` sets $\rho = 2^u - \mu = 2^u + 7b/(6a)$ rather than the Taylor shift
  $2^u + \mu = 2^u - 7b/(6a)$ around $\mu = -7b/(6a)$) and item (8)
  ($a \equiv 48 \pmod{64}, b \equiv 0 \pmod{128}$, where $v_2(a+16) = 6$ for
  $a \equiv 48 \pmod{128}$ gives $w' = 20$ and an irreducible quadratic residual polynomial, so
  $2 \nmid i(K)$, as actually computed in `main.tex:562`).
- **Counterexample and formal disproof**: Take $f(x) = x^7 + 9x + 8$.
  - `Papers.arxiv_2301_00365.irreducible_trinomial_9_8`: $f$ is irreducible in $\mathbb{Z}[x]$
    (irreducible modulo $5$).
  - `Papers.arxiv_2301_00365.satisfiesAssumption1_9_8`: $(9, 8)$ satisfies assumption (1.2).
  - $(9, 8)$ satisfies condition (3) of Theorem 1.1 ($9 \equiv 1 \pmod{4}$ and
    $8 \equiv 0 \pmod{4}$).
  - `Papers.arxiv_2301_00365.not_isCommonIndexDivisor_two_of_mod_four`: in fact, for every
    irreducible $x^7 + ax + b$ with $a \equiv 1 \pmod{4}$ and $b \equiv 0 \pmod{4}$, $2$ does not
    divide $\mathrm{ind}\,\theta$ (`not_two_dvd_index_of_mod_four`) and $2 \nmid i(K)$. Moreover,
    for $x^7 + 9x + 8$, $\mathrm{ind}\,\theta = 1$ (`index_eq_one_of_trinomial_9_8`) and $K$ is
    monogenic (`isMonogenic_of_trinomial_9_8`).
  - `Papers.arxiv_2301_00365.disproof_theorem_1_1`: formal refutation of the literal biconditional
    in Theorem 1.1 under standard Lean axioms.
- **Downstream results not formalized**: None — the sound half of Corollary 1.2 ($8 \mid (a + 1)$),
  Corollaries 1.3, 1.4, and 1.9, Remark 1.8, and Example 1.11 are all proved directly without
  invoking Theorem 1.1, while the false $8 \mid (a - 1)$ branch of Corollary 1.2 is directly
  refuted below.

---

### 2. Corollary 1.2 (`main.tex:359-362`)

- **Claimed statement**: If $8$ divides both $a \pm 1$ and $b$, then $K = \mathbb{Q}(\theta)$ is
  non-monogenic.
- **Source of discrepancy**: The $8 \mid (a - 1)$ branch falls under $a \equiv 1 \pmod{4}$ and
  $b \equiv 0 \pmod{4}$ (item (3) of Theorem 1.1), where $2 \nmid i(K)$ and the field can be
  monogenic.
- **Counterexample and formal disproof**: Again take $f(x) = x^7 + 9x + 8$, which satisfies
  $8 \mid (a - 1)$ and $8 \mid b$, assumption (1.2), and irreducibility, yet defines a monogenic
  number field (`Papers.arxiv_2301_00365.isMonogenic_of_trinomial_9_8`).
  - `Papers.arxiv_2301_00365.disproof_corollary_1`: formal refutation of the literal
    $8 \mid (a \pm 1)$ statement under standard Lean axioms.
- **Sound half proved**: The $8 \mid (a + 1)$ and $8 \mid b$ branch is true and is proved directly
  (without invoking Theorem 1.1) in
  `Papers.arxiv_2301_00365.isCommonIndexDivisor_two_of_eight_dvd_add_one` and
  `Papers.arxiv_2301_00365.corollary_1_plus`.
- **Downstream results not formalized**: None — Example 1.11 uses the sound $8 \mid (a + 1)$ branch
  ($7 + 1 = 8$) and is proved directly (see *Sound Results Formalized* above).

---

### 3. Theorem 1.5 (`main.tex:377-400`)

- **Claimed statement**: Under assumption (1.2), $3 \mid i(K)$ if and only if one of conditions
  (1)–(9) holds.
- **Source of discrepancy**:
  1. In Case B1 (`main.tex:576-584`), for $v_3(a) = 3$ and $v_3(b) > 5$ with $v_3(a - 27\delta) > 4$
     (specifically $a \equiv 27 \pmod{81}$, $\delta = 1$, $v_3(b) \ge 6$), the second-order
     $\Phi$-expansion of $f$ with $\Phi(x) = x^2 + 3$ is
     $x\Phi^3 - 9x\Phi^2 + 27x\Phi + b + x(a - 27)$ (the factor $x$ on $-9x\Phi^2$ is omitted in
     `main.tex:578`), and the residual polynomial of the first edge of the second-order Newton
     polygon is $Y^2 - 1 = (Y - 1)(Y + 1)$ over $\mathbb{F}_3$ (reducible, not $Y^2 + 1$ as stated
     in `main.tex:584`). This splits into two prime ideals of residual degree $1$, together with
     one prime from the second edge and one prime from the first-order edge $S_2$, yielding four
     distinct prime ideals of residual degree $1$ above $3$ and hence $3 \mid i(K)$ despite
     $a \equiv 0 \pmod{3}$ satisfying none of conditions (1)–(9).
  2. Additional discrepancies appear in Case B2 (e.g. item (6) writes `$=$` instead of `$<$`,
     contradicting `main.tex:604-605`, and items (1), (2), (4), (5) contain sign/degree slips).
- **Counterexample and formal disproof**: Take $f(x) = x^7 + 27x + 729$.
  - `Papers.arxiv_2301_00365.irreducible_trinomial_27_729`: $f$ is irreducible in $\mathbb{Z}[x]$
    (irreducible modulo $2$).
  - `Papers.arxiv_2301_00365.satisfiesAssumption1_27_729`: $(27, 729)$ satisfies assumption (1.2)
    since $v_3(27) = 3 \le 5$.
  - None of conditions (1)–(9) of Theorem 1.5 hold for $(27, 729)$ ($27 \equiv 0 \pmod{9}$ and
    $v_3(27 + 1) = 0$).
  - `Papers.arxiv_2301_00365.isCommonIndexDivisor_three_of_trinomial_27_729`: $3$ is a common
    index divisor of $K$ (proved by constructing four distinct prime ideals of $\mathcal{O}_K$
    above $3$ of inertia degree $1$).
  - `Papers.arxiv_2301_00365.disproof_theorem_1_2`: formal refutation of the literal biconditional
    in Theorem 1.5 under standard Lean axioms.
- **Downstream results not formalized**: None — Corollary 1.6, Corollary 1.9, and Remark 1.8 are
  all proved directly without invoking Theorem 1.5.

---

### 4. Example 1.10 (`main.tex:428-430`)

- **Claimed statement**: For $f(x) = x^7 + 17x + 51$, $f$ is irreducible by $17$-Eisenstein's
  criterion, and by Corollary 1.6 the field $K = \mathbb{Q}(\theta)$ is non-monogenic.
- **Source of discrepancy**: Corollary 1.6 requires $a \equiv 5 \pmod{9}$ and
  $b \equiv 3 \text{ or } 6 \pmod{9}$, whereas $17 \equiv 8 \not\equiv 5 \pmod{9}$, so
  Corollary 1.6 does not apply (`Papers.arxiv_2301_00365.example_1_not_hyp_corollary_4`). Moreover,
  the claimed conclusion is false: the discriminant is
  $D(x^7 + 17x + 51) = -17^6 \cdot 3^7 \cdot 31 \cdot 8867$, and Dedekind's criterion shows
  $17 \nmid \mathrm{ind}\,\theta$ and $3 \nmid \mathrm{ind}\,\theta$, so $\mathrm{ind}\,\theta = 1$,
  $i(K) = 1$, and $K$ is monogenic ($\mathcal{O}_K = \mathbb{Z}[\theta]$).
- **Formal results**:
  - `Papers.arxiv_2301_00365.irreducible_trinomial_17_51`: $x^7 + 17x + 51$ is irreducible.
  - `Papers.arxiv_2301_00365.example_1_not_hyp_corollary_4`: $17 \not\equiv 5 \pmod{9}$.
  - `Papers.arxiv_2301_00365.example_1_fieldIndex_eq_one`: $i(K) = 1$.
  - `Papers.arxiv_2301_00365.example_1_index_eq_one` and
    `Papers.arxiv_2301_00365.example_1_isMonogenic`: $\mathrm{ind}\,\theta = 1$ and $K$ is
    monogenic.
  - `Papers.arxiv_2301_00365.disproof_example_1`: formal refutation of the non-monogenicity claim
    for $x^7 + 17x + 51$ under standard Lean axioms.
- **Downstream results not formalized**: None.
