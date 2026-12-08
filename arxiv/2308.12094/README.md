# On the Ternary Purely Exponential Diophantine Equation $(ak)^x + (bk)^y = ((a + b)k)^z$ with Prime Powers $a$ and $b$

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2308.12094v1` by Maohua Le and Gökhan Soydan.

## Formalization Notes

The notes below record two statement discrepancies encountered while formalizing Maohua Le and Gökhan
Soydan, *On the Ternary Purely Exponential Diophantine Equation $(ak)^x + (bk)^y = ((a + b)k)^z$
with Prime Powers $a$ and $b$*, `arXiv:2308.12094v1` (*Journal of Integer Sequences*, 2023).

*Numbering note:* In `arXiv:2308.12094v1`, the environments `conjecture`, `theorem`, `corollary`,
and `lemma` share a single sequential counter (`Conjecture 1`, `Theorem 2`, `Corollary 3`,
`Lemmas 4–13`), and equations are numbered sequentially across the paper (Eqs. (1)–(44) and
beyond). Compiled theorem and equation numbers are cited below.

Neither discrepancy affects Theorem 2, Corollary 3, or the abstract's $\min\{a, b\} > 2$
uniqueness result.

---

### 1. Lemma 4 (Section 2, lines 130–136 of `arXiv:2308.12094v1`)

#### Source statement
Quoting W. Ljunggren (*Norsk Mat. Tidsskr.* **25**, 1943, 17–20), Lemma 4 states that the
Nagell–Ljunggren equation
$$\frac{X^m - 1}{X - 1} = Y^n, \qquad X, Y, m, n \in \mathbb{N}, \quad X > 1,\; Y > 1,\; m > 2,\; n > 1$$
has only the solution $(X, Y, m, n) = (3, 11, 5, 2)$ with $2 \mid n$.

#### Discrepancy and counterexample
Ljunggren (1943) showed that for even $n > 1$ and $m > 2$, there are two solutions: $(3, 11, 5, 2)$
at odd exponent $m = 5$, and $(7, 20, 4, 2)$ at even exponent $m = 4$, since
$$\frac{7^4 - 1}{7 - 1} = \frac{2400}{6} = 400 = 20^2.$$
Because Lemma 4 in `arXiv:2308.12094v1` does not exclude $m = 4$ (or restrict $m$ to be odd), the
tuple $(X, Y, m, n) = (7, 20, 4, 2)$ satisfies every standing and local hypothesis ($X = 7 > 1$,
$Y = 20 > 1$, $m = 4 > 2$, $n = 2 > 1$, and $2 \mid 2$) while differing from $(3, 11, 5, 2)$.

- **Counterexample in Lean**: `Papers.arxiv_2308_12094.nagellLjunggren_four_counterexample` in
  `Papers/arxiv_2308_12094/PowerMinusOne.lean` (and `Nat.nagellLjunggren_even_four_witness` in
  `PaperLib/NumberTheory/ExponentialEquation/NagellLjunggren.lean`).
- **Amended statements in Lean**:
  - `Nat.nagellLjunggren_even_of_odd`
    (`PaperLib/NumberTheory/ExponentialEquation/NagellLjunggren.lean`), proving under standard
    Lean axioms that $(3, 11, 5, 2)$ is the unique solution when $m > 2$ is odd and $n > 1$ is
    even.
  - `Nat.nagellLjunggren_even_of_ne_four`
    (`PaperLib/NumberTheory/ExponentialEquation/Catalan.lean`), proving (via Mihăilescu's
    theorem `Nat.mihailescu_catalan` and Fermat's quartic obstruction
    `Nat.pow_four_add_one_ne_two_mul_sq`) that $(3, 11, 5, 2)$ is the unique solution for all
    $m > 2$ with $m \ne 4$ and even $n > 1$.
- **Downstream impact**: None. In Section 3 of `arXiv:2308.12094v1` (lines 456 and 735), Lemma 4 is
  applied only after the repunit exponent $z$ has already been proved to be an odd prime, so
  $z \ne 4$ holds automatically.

---

### 2. Lemma 10(ii) (Eq. (10), Section 2, line 198 of `arXiv:2308.12094v1`)

#### Source statement
Under the standing Section 2 assumptions $X, \ell, m, n \in \mathbb{N}$ with $X > 1$, $\ell > 1$,
and $p$ an odd prime (line 146), Lemma 10 (lines 189–205) classifies solutions to
$X^\ell - 1 = 2^m p^n$ into three branches, with branch (ii) (Eq. (10), line 198) printed as
$$\ell = 2, \quad m \ge 6, \quad n = 1, \quad X = 2^{m - 1} + \zeta, \quad p = 2^{m - 2} - \zeta, \quad \zeta \in \{1, -1\}.$$

#### Discrepancy and counterexample
In the proof of Lemma 10 (Eqs. (12) and (14), lines 209 and 217), eliminating
$X^{\ell/2}$ from $X^{\ell/2} + \zeta = 2 p^n$ and $X^{\ell/2} - \zeta = 2^{m - 1}$ gives
$p^n - 2^{m - 2} = \zeta$ with $n = 1$, which rearranges to $p = 2^{m - 2} + \zeta$ rather than
$p = 2^{m - 2} - \zeta$. Indeed, $(2^{m - 1} + \zeta)^2 - 1 = 2^{2m - 2} + 2^m \zeta =
2^m(2^{m - 2} + \zeta)$. At $(p, X, \ell, m, n) = (17, 33, 2, 6, 1)$, all hypotheses hold ($17$ is
an odd prime, $X = 33 > 1$, $\ell = 2 > 1$, $m = 6 \ge 1$, $n = 1 \ge 1$, and
$33^2 - 1 = 1088 = 2^6 \cdot 17^1$), with $33 = 2^5 + 1$ ($\zeta = 1$) and
$17 = 2^4 + 1 = 2^{6 - 2} + \zeta$, whereas neither $\zeta = 1$ nor $\zeta = -1$ satisfies both
$X = 2^{m - 1} + \zeta$ and $p = 2^{m - 2} - \zeta$.

- **Counterexample in Lean**: `Papers.arxiv_2308_12094.pow_two_sub_one_two_pow_six_prime_counterexample`
  in `Papers/arxiv_2308_12094/PowerMinusOne.lean`.
- **Amended statement in Lean**: `Papers.arxiv_2308_12094.pow_sub_one_eq_two_pow_mul_prime_pow` in
  `Papers/arxiv_2308_12094/PowerMinusOne.lean`, proved under standard Lean axioms with the
  corrected relation `(p : ℤ) = 2 ^ (m - 2) + ζ` in branch (ii).
- **Downstream impact**: None. When Lemma 10(ii) is invoked in Section 3.1 (Eq. (44),
  line 394), `arXiv:2308.12094v1` already writes the intended relation $p = 2^{rx - 2} + \zeta$.

## Source & Attribution

- **Title**: *On the Ternary Purely Exponential Diophantine Equation $(ak)^x+(bk)^y=((a+b)k)^z$ with Prime Powers $a$ and $b$*
- **Authors**: Maohua Le and Gökhan Soydan
- **Source**: [https://arxiv.org/abs/2308.12094v1](https://arxiv.org/abs/2308.12094v1) (`arXiv:2308.12094v1`, submitted 2023-08-23; published in *Journal of Integer Sequences*, 2023)
- **Copyright / Public-Domain Dedication**: Dedicated to the public domain by the authors under the CC0 1.0 Universal Public Domain Dedication (no separate copyright reservation line appears in the `arXiv:2308.12094v1` TeX source).
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication — [https://creativecommons.org/publicdomain/zero/1.0/](https://creativecommons.org/publicdomain/zero/1.0/) (legal code: [https://creativecommons.org/publicdomain/zero/1.0/legalcode](https://creativecommons.org/publicdomain/zero/1.0/legalcode))
- **Disclaimer of Warranties**: Pursuant to Section 4(b) of the CC0 1.0 legal code, the original work is provided "as-is", without warranties or conditions of any kind.
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2308_12094/` and `Papers/arxiv_2308_12094/*.lean`) together with `README.md` constitute an AI-generated formalization adapted from `arXiv:2308.12094v1`. Two minor statement discrepancies in Section 2 of the preprint are documented and repaired in `## Formalization Notes`. No endorsement by, or affiliation with, the original authors is implied.

## Scope & Foundational Assumptions

Let $k > 1$ be an integer and let $a, b$ be coprime positive integers. Le and Soydan study positive
integer solutions $(x, y, z)$ to the ternary purely exponential Diophantine equation
$$(ak)^x + (bk)^y = ((a + b)k)^z,$$
proving that when $a$ and $b$ are coprime prime powers with $\min\{a, b\} > 2$, the trivial tuple
$(x, y, z) = (1, 1, 1)$ is the unique positive integer solution. In particular, this confirms
Conjecture 1 of P. Z. Yuan and Q. Han (*Acta Arith.* **184**(1), 2018, 37–49) for all coprime prime
powers $a, b$ with $\min\{a, b\} > 3$ and $k > 1$.

Every formalizable definition, open conjecture statement, lemma, theorem, and corollary in
`arXiv:2308.12094v1` is formalized without `sorry`:

- **Proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)**:
  - Every paper-level theorem in `Papers.arxiv_2308_12094`: Lemmas 10–11
    (`Papers.arxiv_2308_12094.pow_sub_one_eq_two_pow_mul_prime_pow`,
    `Papers.arxiv_2308_12094.pow_sub_one_eq_prime_pow_mul_prime_pow`), Lemma 13
    (`Papers.arxiv_2308_12094.pow_eq_and_add_one_eq_of_isPrimePow_of_isTernaryExpSol`), all three
    cases and the combined statement of Theorem 2
    (`Papers.arxiv_2308_12094.not_isTernaryExpSol_two_pow_odd_prime_pow`,
    `Papers.arxiv_2308_12094.not_isTernaryExpSol_odd_prime_pow_two_pow`,
    `Papers.arxiv_2308_12094.not_isTernaryExpSol_odd_prime_pow_odd_prime_pow`,
    `Papers.arxiv_2308_12094.not_isTernaryExpSol_of_prime_pow_cases`), the abstract's
    $\min\{a, b\} > 2$ uniqueness theorem
    (`Papers.arxiv_2308_12094.yuanHanConjectureFor_of_isPrimePow_of_two_lt`,
    `Papers.arxiv_2308_12094.eq_one_of_isTernaryExpSol_of_isPrimePow`), and Corollary 3
    (`Papers.arxiv_2308_12094.yuanHanConjectureFor_of_isPrimePow`) are proved unconditionally
    under standard Lean axioms. In Section 3, the paper's two appeals to Mihăilescu's theorem
    (Lemma 5) are avoided via Birkhoff–Vandiver lifting-the-exponent in Subcase (iii)-1 and an
    elementary size comparison on $q^t (p^r)^x = (q^t + 1)^z - 1$ in Case (ii) and Subcase
    (iii)-5.
  - The ternary exponential solution predicates (`Nat.IsTernaryExpSol`,
    `Nat.IsExceptionalTernaryExpSol`), the open conjecture of Yuan and Han (`Nat.YuanHanConjecture`,
    `Nat.YuanHanConjectureFor`), and the Sun–Tang (2018) exponent ordering and radical-splitting
    theorems (`Nat.ordering_of_isExceptionalTernaryExpSol`,
    `Nat.radical_dvd_and_exists_split_of_isTernaryExpSol`).
  - Nagell's shifted-power divisibility criterion, Birkhoff–Vandiver lifting-the-exponent valuations
    and prime-exponent repunit congruences, and the odd prime-power repunit theorem (Lemmas 6–9).
  - Ljunggren's 1943 odd-exponent Nagell–Ljunggren theorem (`Nat.nagellLjunggren_even_of_odd`,
    proved via Pell descent and cyclotomic Lehmer valuations) and Fermat's quartic obstruction
    $X^4 + 1 \ne 2 v^2$ (`Nat.pow_four_add_one_ne_two_mul_sq`).
- **Cited background lemma in `PaperLib`**:
  - Mihăilescu's theorem on Catalan's equation (`Nat.mihailescu_catalan` in
    `PaperLib.NumberTheory.ExponentialEquation.Catalan`, citing P. Mihăilescu, *J. Reine Angew.
    Math.* **572**, 2004, 167–195), cited as Lemma 5 in the paper and used in `PaperLib` for the
    auxiliary $m \ne 4$ Nagell–Ljunggren variant `Nat.nagellLjunggren_even_of_ne_four`, is not
    needed by any theorem in `Papers.arxiv_2308_12094`.
- **Statement discrepancies**: Two statement discrepancies in Section 2 of `arXiv:2308.12094v1` (the
  $m = 4$ solution $(7, 20, 4, 2)$ in Lemma 4 and an inverted sign on $\zeta$ in Lemma 10(ii)) are
  accompanied by compiling counterexamples and amended statements; see `## Formalization Notes`.
- **Informal prose boundary**: The brief unnumbered remark at the end of Section 1 (line 116
  comparing heuristic pair counts $F(N)$ across earlier papers) is motivating commentary rather than
  a formal theorem and is omitted.

## Module Structure & Source Correspondence

In `arXiv:2308.12094v1`, all theorem-like environments share a single sequential `[theorem]` counter
(`Conjecture 1`, `Theorem 2`, `Corollary 3`, `Lemmas 4–13`).

| Source item (`arXiv:2308.12094v1`) | Module | Main Lean declaration(s) |
|:--- |:--- |:--- |
| Equation (2), Sun–Tang ordering | `PaperLib.NumberTheory.ExponentialEquation.YuanHan` | `Nat.IsTernaryExpSol`, `Nat.IsExceptionalTernaryExpSol`, `Nat.ordering_of_isExceptionalTernaryExpSol` |
| Conjecture 1 | `PaperLib.NumberTheory.ExponentialEquation.YuanHan` | `Nat.YuanHanConjectureFor`, `Nat.YuanHanConjecture` |
| Abstract ($\min\{a, b\} > 2$ uniqueness) | `Papers.arxiv_2308_12094.PrimePowerBases` | `Papers.arxiv_2308_12094.yuanHanConjectureFor_of_isPrimePow_of_two_lt`, `Papers.arxiv_2308_12094.eq_one_of_isTernaryExpSol_of_isPrimePow` |
| Theorem 2 & Section 3 Cases (i)–(iii) | `Papers.arxiv_2308_12094.PrimePowerBases` | `Papers.arxiv_2308_12094.not_isTernaryExpSol_of_prime_pow_cases`, `Papers.arxiv_2308_12094.not_isTernaryExpSol_two_pow_odd_prime_pow`, `Papers.arxiv_2308_12094.not_isTernaryExpSol_odd_prime_pow_two_pow`, `Papers.arxiv_2308_12094.not_isTernaryExpSol_odd_prime_pow_odd_prime_pow` |
| Corollary 3 | `Papers.arxiv_2308_12094.PrimePowerBases` | `Papers.arxiv_2308_12094.yuanHanConjectureFor_of_isPrimePow` |
| Lemma 4 (Ljunggren 1943) | `PaperLib.NumberTheory.ExponentialEquation` & `Papers.arxiv_2308_12094.PowerMinusOne` | `Nat.nagellLjunggren_even_of_odd`, `Nat.nagellLjunggren_even_of_ne_four`, `Papers.arxiv_2308_12094.nagellLjunggren_four_counterexample` |
| Lemma 5 (Mihăilescu 2004) | `PaperLib.NumberTheory.ExponentialEquation.Catalan` | `Nat.mihailescu_catalan`, `Nat.mihailescu_catalan_sub_iff` |
| Lemma 6 (Nagell) | `PaperLib.NumberTheory.ExponentialEquation.RepunitDivisibility` | `Nat.dvd_and_odd_div_of_pow_add_one_dvd_pow_add_one`, `Nat.pow_add_one_dvd_pow_add_one_iff` |
| Lemma 7 (Birkhoff–Vandiver) | `PaperLib.NumberTheory.ExponentialEquation.RepunitDivisibility` | `Nat.modEq_one_two_mul_of_prime_dvd_pow_sub_one_div`, `Nat.exactDvd_pow_sub_one_div_of_modEq_one`, `Nat.modEq_one_two_mul_of_prime_dvd_pow_sub_one_div_div` |
| Lemma 8 (Birkhoff–Vandiver) | `PaperLib.NumberTheory.ExponentialEquation.RepunitDivisibility` | `Nat.prime_pow_exactDvd_pow_sub_one_div_iff` |
| Lemma 9 | `PaperLib.NumberTheory.ExponentialEquation.RepunitDivisibility` | `Nat.prime_and_modEq_of_pow_sub_one_div_eq_prime_pow` |
| Lemma 10 | `Papers.arxiv_2308_12094.PowerMinusOne` | `Papers.arxiv_2308_12094.pow_sub_one_eq_two_pow_mul_prime_pow`, `Papers.arxiv_2308_12094.pow_two_sub_one_two_pow_six_prime_counterexample` |
| Lemma 11 | `Papers.arxiv_2308_12094.PowerMinusOne` | `Papers.arxiv_2308_12094.pow_sub_one_eq_prime_pow_mul_prime_pow` |
| Lemma 12 (Sun–Tang) | `PaperLib.NumberTheory.ExponentialEquation.YuanHan` | `Nat.radical_dvd_and_exists_split_of_isTernaryExpSol` |
| Lemma 13 | `Papers.arxiv_2308_12094.PrimePowerBases` | `Papers.arxiv_2308_12094.pow_eq_and_add_one_eq_of_isPrimePow_of_isTernaryExpSol` |
| Top-level paper umbrella | `Papers.arxiv_2308_12094` | Re-exports all modules above |
