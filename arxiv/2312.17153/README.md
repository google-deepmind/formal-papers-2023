# Formalization of *The $m$th-order Eulerian Numbers* (`arXiv:2312.17153v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of Tian-Xiao He, *The $m$th-order Eulerian
Numbers* (`arXiv:2312.17153v1`), proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with zero custom axioms, zero imported megatheorems, and zero
unproved conjectures. All paper-specific declarations live inside
`namespace Papers.arxiv_2312_17153` under `Papers/arxiv_2312_17153/`.

## Formalization Notes

The notes below record statement-level discrepancies identified while formalizing Tian-Xiao He,
*The $m$th-order Eulerian Numbers* (`arXiv:2312.17153v1`, `main.tex`)
in Lean 4. Routine standing assumptions of the paper ($m \ge 1$, $n \ge 1$, $t \ne 1$ at rational
poles, and non-negative index ranges) are made explicit in theorem signatures without being listed
here. Each item below cites the exact compiled `.tex` location in `arXiv:2312.17153v1`, provides a
compiling Lean witness satisfying the paper's standing assumptions, and points to the repaired
statement.

---

### 1. Definition 2.1 (`main.tex:192`, `arXiv:2312.17153v1`) — Terminal-Index Clause in Descent Count

- **Compiled source statement**: In Definition 2.1 (`\label{def:2.1}`, `main.tex:192`), a
  permutation $a_1 a_2 \ldots a_{m n} \in Q_{m n}$ is parenthetically described as having $k$
  descents when "$a_j > a_{j+1}$ or $j = m n$ for exactly $k$ values of
  $j \in [m n] = \{1, 2, \ldots, m n\}$", followed by "$T^{(m)}_{1, 1} = 1$, $T^{(m)}_{1, k} = 0$
  for $k \ne 1$, and $T^{(m)}(n, k) = 0$ for all $k < 0$ and $k \ge n$".
- **Note**: Including the terminal index $j = m n$ adds $1$ to the strict interior descent
  count of every nonempty word. At $n = 1$, the two clauses "$T^{(m)}_{1, 1} = 1$" and
  "$T^{(m)}(n, k) = 0$ for all $k \ge n$" conflict directly at $k = 1$; at $(m, n) = (2, 3)$,
  including $j = 6$ leaves zero permutations with $k = 0$ descents, whereas the example immediately
  following Definition 2.1 (`main.tex:198-205`) lists `112233` with $0$ descents and records
  $T^{(2)}_{3, 0} = 1$, $T^{(2)}_{3, 1} = 8$, $T^{(2)}_{3, 2} = 6$, and Theorem 2.2
  (`main.tex:213`) and all subsequent results use $T^{(m)}_{1, 0} = 1$.
- **Lean witnesses (`Papers.arxiv_2312_17153.EulerianNumbers`)**:
  - `wordTerminalDescentCount_eq_succ`: for every nonempty word $w$,
    `wordTerminalDescentCount w = wordDescentCount w + 1`.
  - `card_filter_wordTerminalDescentCount_one_one`, `card_filter_wordTerminalDescentCount_one_zero`,
    and `card_filter_wordTerminalDescentCount_two_three_zero`: under the terminal-index convention,
    $n = 1, k = 1$ has count $1 \ne 0$ and $k = 0$ has count $0 \ne 1$ at both $(1, 1)$ and
    $(2, 3)$.
- **Amended formalization**: `wordDescentCount` and `higherEulerian` count strict interior descents
  $a_j > a_{j+1}$ ($1 \le j \le m n - 1$), matching `higherEulerian_one_left_zero`,
  `higherEulerian_eq_zero_of_le`, `higherEulerian_two_three_zero`, `higherEulerian_two_three_one`,
  `higherEulerian_two_three_two`, and Theorem 2.2 (`higherEulerian_recurrence`).

---

### 2. Post-Theorem 3.2 Specialization (`main.tex:455`, `arXiv:2312.17153v1`) — Missing $(1 - t)$ Factor at $m = 2$

- **Compiled source statement**: After proving equation `\label{3.2-3}`
  ($t \frac{d}{dt} \widehat{F}_{m; n}(t) = (1 - t)^{m - 1} \widehat{F}_{m; n + 1}(t)$) in Theorem
  3.2, `main.tex:452-456` writes for $m = 2$:
  $t \frac{t}{dt} \widehat{F}_{2; n}(t) = \widehat{F}_{2; n + 1}(t)$ (with $t \frac{d}{dt}$ also
  misprinted as $t \frac{t}{dt}$ in `main.tex:420, 455`).
- **Note**: At $m = 2$, $(1 - t)^{m - 1} = (1 - t)^1 = 1 - t$ rather than $1$. At $n = 1$
  and $t = -1 \ne 1$, $(-1) \widehat{F}'_{2; 1}(-1) = \frac{1}{16}$, whereas
  $\widehat{F}_{2; 2}(-1) = \frac{1}{32} \ne \frac{1}{16}$.
- **Lean witness (`Papers.arxiv_2312_17153.EulerianFractions`)**:
  - `mul_deriv_altEulerianFraction_two_left_ne`
- **Amended formalization**: `mul_deriv_altEulerianFraction_two_left` proves
  $t \frac{d}{dt} \widehat{F}_{2; n}(t) = (1 - t) \widehat{F}_{2; n + 1}(t)$ for all $n \ge 1$ and
  $t \ne 1$.

---

### 3. Proposition 3.3 (`main.tex:459-492`, `arXiv:2312.17153v1`) — Denominator Exponent for $m \ne 2$ and Convergence Condition on $(-\infty, 0)$

- **Compiled source statement**: Proposition 3.3
  states that for integers $m, n \ge 1$, $a \ge 0$, and $n + a + b \ge 0$, both
  $\int_{-\infty}^0 t^a (1 - t)^{-a - b - 2} F_{m; n}(t)\, dt$ and
  $\int_{-\infty}^0 t^{a - 1} (1 - t)^{m - a - b - 3} \widehat{F}_{m; n}(t)\, dt$ equal
  $\frac{(-1)^a}{m n + a + b + 1} \sum_{k = 0}^{n - 1} (-1)^k T^{(m)}_{n, k}
  \binom{m n + a + b}{a + k}^{-1}$.
- **Note**:
  1. In `main.tex:477`, substituting $x = t/(t - 1)$ into $F_{m; n}(x)$ replaces the denominator
     exponent $m(n - 1) + 2$ from Definition 3.1 with $m n$. Since $m(n - 1) + 2 = m n$ holds if
     and only if $m = 2$, the right-hand side differs from the convergent integral whenever
     $m \ne 2$: at $(m, n, a, b) = (1, 1, 0, 0)$ ($n + a + b = 1 \ge 0$), the integral equals
     $1/3$ while the printed formula gives $1/2$; at $(m, n, a, b) = (3, 1, 0, 0)$, the integral
     equals $1/3$ while the printed formula gives $1/4$.
  2. As $t \to -\infty$, the factors $t^a$ and $(1 - t)^{-a}$ cancel in asymptotic order, so the
     integrand decays as $|t|^{-((m - 1)(n - 1) + b + 4)}$ independent of $a$. Consequently,
     $n + a + b \ge 0$ does not imply integrability on $(-\infty, 0)$, even when $m = 2$: at
     $(m, n, a, b) = (2, 1, 2, -3)$, $n + a + b = 0 \ge 0$, yet the integrand equals
     $t^2 (1 - t)^{-3} \sim |t|^{-1}$, which diverges on $(-\infty, 0)$.
- **Lean witnesses (`Papers.arxiv_2312_17153.EulerianFractions`)**:
  - `eulerianFraction_integral_counterexample_m1`,
    `altEulerianFraction_integral_counterexample_m1`, and
    `eulerianFraction_integral_counterexample_m3`
  - `not_integrableOn_eulerianFraction_m2_counterexample` and
    `not_integrableOn_altEulerianFraction_m2_counterexample`
- **Amended formalization**:
  - Keeping the left-hand integrands from `(3.3)` and `(3.3-2)`, `integral_eulerianFraction_Iio` and
    `integral_altEulerianFraction_Iio` prove exact equality with $m n + a + b$ replaced by
    $m(n - 1) + a + b + 2$ under the sharp convergence threshold $(m - 1)(n - 1) + b + 2 \ge 0$,
    specializing at $m = 2$ to `integral_eulerianFraction_two_Iio` and
    `integral_altEulerianFraction_two_Iio` under $n + b + 1 \ge 0$.
  - Adjusting the $(1 - t)$ weight exponents by $m - 2$,
    `integral_eulerianFraction_weightAdjusted_Iio` and
    `integral_altEulerianFraction_weightAdjusted_Iio` recover the $m n + a + b$ right-hand side for
    all $m$ under $m n - n + b + 1 \ge 0$.

---

### 4. Theorem 3.8 (`\label{thm:3.6}`, `main.tex:633`, `arXiv:2312.17153v1`) — Sign Exponent Relating Unsigned and Signed Stirling Numbers of the First Kind

- **Compiled source statement**: In Theorem 3.8, equation `\label{3.5-3}`
  (`main.tex:633`) writes
  $\genfrac{[}{]}{0pt}{}{n}{n - k} = (-1)^{n - k} s(n, n - k) =
  \sum_{i = k + 1}^n T^{(2)}_{k, 2k - i} \binom{2k + n - i}{2k}$.
- **Note**: Under the standard sign convention
  $s(u, v) = (-1)^{u - v} \genfrac{[}{]}{0pt}{}{u}{v}$ (used in Example 3.9 at `main.tex:668`),
  setting $(u, v) = (n, n - k)$ for $k \le n$ gives $u - v = n - (n - k) = k$ rather than $n - k$.
  Thus $\genfrac{[}{]}{0pt}{}{n}{n - k} = (-1)^k s(n, n - k)$; whenever $n$ is odd and $k$ is even
  (with $1 \le k < n$), $(-1)^{n - k} = -1 \ne 1 = (-1)^k$. For instance, at $(n, k) = (3, 2)$,
  $\genfrac{[}{]}{0pt}{}{3}{1} = 2$ and $s(3, 1) = 2$ (as calculated in `main.tex:673, 676`),
  whereas $(-1)^{3 - 2} s(3, 1) = -2 \ne 2$.
- **Lean witnesses (`Papers.arxiv_2312_17153.WorpitzkyStirlingFirst`)**:
  - `signedStirlingFirst_sign_counterexample` ($(n, k) = (3, 2)$) and
    `signedStirlingFirst_sign_counterexample_five_two` ($(n, k) = (5, 2)$)
- **Amended formalization**: `neg_one_pow_mul_signedStirlingFirst_sub` and
  `signedStirlingFirst_sub_eq_sum_higherEulerian_two` (alongside the unsigned relation
  `stirlingFirstInt_sub_eq_sum_higherEulerian_two` and
  `stirlingFirst_sub_eq_sum_higherEulerian_two`).

---

### 5. Section 3 Remark (`main.tex:703-704`, `arXiv:2312.17153v1`) — Outer Lower Summation Limit $k = 1$ vs $k = 0$

- **Compiled source statement**: The first displayed identity of the Remark (`main.tex:703-704`)
  writes
  $S(n + \ell, \ell) = \sum_{k = 1}^{\ell - 1} \sum_{j = 0}^{2n - k} (-1)^{2n - k - j}
  \binom{2n + 1}{2n - k - j} \binom{2n - k + \ell - 1}{2n} \genfrac{[}{]}{0pt}{}{j}{j - n}$.
- **Note**: Equation `\label{3.4-3}` (`main.tex:510`) sums over $0 \le k \le \ell - 1$, so
  starting the outer sum at $k = 1$ omits the $k = 0$ contribution
  $T^{(2)}_{n, 0} \binom{2n + \ell - 1}{2n} = \binom{2n + \ell - 1}{2n}$. At $(n, \ell) = (2, 2)$,
  $S(4, 2) = 7$, whereas the sum over $1 \le k \le 1$ evaluates to $2 \ne 7$.
- **Lean witness (`Papers.arxiv_2312_17153.StirlingSecondSeries`)**:
  - `stirlingSecond_doubleSum_k_one_counterexample`
- **Amended formalization**: `stirlingSecond_add_eq_doubleSum_stirlingFirstInt` and
  `stirlingSecond_add_eq_doubleSum_stirlingFirst` prove exact equality for all $n \ge 1$ and
  $\ell \in \mathbb{N}$ when the outer sum starts at $k = 0$.

---

### 6. Definition 3.10 (`\label{def:3.6}`, `main.tex:716`, `arXiv:2312.17153v1`) — Falling-Factorial Denominator $(m n)!$ vs $m n$

- **Compiled source statement**: In Definition 3.10, equation `\label{3.6}`
  (`main.tex:716`) defines
  $\phi_{m; n}(x) = \sum_{k = 0}^{n - 1} T^{(m)}_{n, k} \binom{x + k}{m n} =
  \sum_{k = 0}^{n - 1} T^{(m)}_{n, k} \frac{(x + k)_{m n}}{m n}$, where $(x)_\ell$ is the falling
  factorial $x(x - 1)\cdots(x - \ell + 1)$.
- **Note**: Because $\binom{x + k}{m n} = \frac{(x + k)_{m n}}{(m n)!}$, the denominator in
  the falling-factorial expansion is $(m n)!$ rather than $m n$ whenever $m n \ge 3$. At
  $(m, n, x) = (3, 1, 3)$, $\phi_{3; 1}(3) = \binom{3}{3} = 1$ (matching `main.tex:733`), whereas
  dividing $(3)_3 = 6$ by $3$ instead of $3! = 6$ yields $2 \ne 1$.
- **Lean witness (`Papers.arxiv_2312_17153.WorpitzkyStirlingFirst`)**:
  - `worpitzkyPhi_unfactorial_counterexample`
- **Amended formalization**: `worpitzkyPhi` is defined via `Ring.choose (x + k) (m * n)`, and
  `worpitzkyPhi_eq_sum_descPochhammer` establishes the falling-factorial representation with
  denominator `(m * n).factorial`.

## Source & Attribution

- **Title**: *The $m$th-order Eulerian Numbers*
- **Author(s)**: Tian-Xiao He
- **Copyright**: Copyright © 2023 Tian-Xiao He (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.17153 (`arXiv:2312.17153v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Highlights

Every definition, theorem, proposition, corollary, remark identity, and worked numerical example in
Sections 1–4 of `arXiv:2312.17153v1` is formalized directly on canonical combinatorial, algebraic,
and analytic carriers:

- **Combinatorial $m$-Stirling permutations and $m$th-order Eulerian numbers (Sections 1 & 2)**:
  `stirlMultiset m n` represents the multiset $\{1^m, \ldots, n^m\}$, `IsStirlingBetween` encodes
  the betweenness condition ($u < v < w$ and $a_u = a_w \implies a_v \le a_u$),
  `stirlingPermFinset m n` constructs the finite set $Q_{m n}$, and `higherEulerian m n k` counts
  words in $Q_{m n}$ with `wordDescentCount w = k`. Using an explicit contiguous-block insertion
  bijection between `stirlingPermFinset m n × Fin (m * n + 1)` and `stirlingPermFinset m (n + 1)`,
  we prove the linear recurrence
  $T^{(m)}_{n, k} = (k + 1) T^{(m)}_{n - 1, k} + (m n - k - m + 1) T^{(m)}_{n - 1, k - 1}$, deduce
  agreement with `Nat.eulerianNumber` and palindromic symmetry at $m = 1$, verify the parametric
  rows $n = 1, \ldots, 5$ and tables for $m = 1, 2, 3, 4$, and establish the differential
  recurrence and multifactorial row-sum formulas for the $m$th-order Eulerian polynomials
  `higherEulerianPoly R m n`.
- **$m$th-order Eulerian fractions and improper Beta-type integrals (Section 3)**:
  `eulerianFraction m n t` and `altEulerianFraction m n t` model $F_{m; n}(t)$ and
  $\widehat{F}_{m; n}(t)$ on $\mathbb{R}$, satisfying the differential recurrences away from
  $t = 1$ via `deriv`. For the improper Lebesgue integrals on $(-\infty, 0)$, we prove exact
  Beta-type rational integration formulas by integration by parts, establish the sharp convergence
  threshold $(m - 1)(n - 1) + b + 2 \ge 0$, and derive both the exact general-$m$ integral formulas
  and their $m = 2$ and weight-adjusted specializations.
- **Generating series and Stirling inversions of both kinds (Section 3)**:
  `altEulerianPowerSeries R m n` defines $X S_{m; n}(X) (1 - X)^{-(m n + 1)}$ over any commutative
  ring $R$ via `PowerSeries.invOfUnit`, `altEulerianCoeff m n l` extracts its coefficients
  $f_{m; n}(\ell)$, and `hasSum_altEulerianCoeff_mul_pow` proves analytic convergence to
  `altEulerianFraction m n t` for $|t| < 1$. We prove Gessel–Stanley's identity
  $f_{2; n}(\ell) = S(n + \ell, \ell)$ under standard Lean axioms, derive the mutual inversions
  between $T^{(2)}_{n, k}$ and both `Nat.stirlingSecond` and `Nat.stirlingFirst` /
  `Nat.signedStirlingFirst`, prove the first- and second-order Worpitzky identities for
  `worpitzkyPhi`, and establish the double-sum reciprocity formulas linking Stirling numbers of the
  first and second kinds.
- **Exact Faà di Bruno weak-composition formula and boundary identities (Section 4)**:
  `higherEulerian_eq_sum_antidiagonalTuple` expresses $T^{(m)}_{n, k}$ as a sum of `faaDiBrunoTerm`
  over `Finset.Nat.antidiagonalTuple (k + 1) (n - 1 - k)`, yielding the closed forms for
  $T^{(m)}_{n, n - 1}$ and $T^{(m)}_{n, 1} = m(2^n - n - 1)$, the order-shift row-sum identity
  $\sum_{k = 0}^{n - 1} T^{(m - 1)}_{n, k} = T^{(m)}_{n, n - 1}$, and the explicit
  $[2, 1]$-insertion bijection `bijOn_insertTwoOne_stirlingPermFinset_two` at $n = 2$.

Statement-level discrepancies in `arXiv:2312.17153v1` (along with compiling counterexamples and
their amended theorems) are documented in `## Formalization Notes`.

## Section-to-Module Mapping

| Paper section (`main.tex`) | Lean module | Key declarations (`Papers.arxiv_2312_17153`) |
|:--- |:--- |:--- |
| Sections 1 & 2 | `Papers/arxiv_2312_17153/EulerianNumbers.lean` | `stirlMultiset`, `IsStirlingBetween`, `stirlingPermFinset`, `wordDescentCount`, `higherEulerian`, `higherEulerian_succ_succ`, `higherEulerian_recurrence`, `higherEulerian_one_eq_eulerianNumber`, `higherEulerianPoly`, `higherEulerianPoly_succ`, `eval_higherEulerianPoly_succ`, `sum_higherEulerian`, `card_stirlingPermFinset` |
| Section 3 | `Papers/arxiv_2312_17153/EulerianFractions.lean` | `eulerianFraction`, `altEulerianFraction`, `altEulerianFraction_eq_mul`, `deriv_mul_eulerianFraction`, `mul_deriv_altEulerianFraction`, `integrableOn_eulerianFraction_Iio`, `integral_eulerianFraction_Iio`, `integral_altEulerianFraction_Iio`, `integral_eulerianFraction_two_Iio` |
| Section 3 (`\label{thm:3.4}`, Remark `main.tex:700-707`) | `Papers/arxiv_2312_17153/StirlingSecondSeries.lean` | `altEulerianPowerSeries`, `altEulerianCoeff`, `hasSum_altEulerianCoeff_mul_pow`, `altEulerianCoeff_eq_sum_higherEulerian`, `altEulerianCoeff_two_eq_stirlingSecond`, `stirlingSecond_add_eq_sum_higherEulerian_two`, `altEulerianCoeff_two_right`, `higherEulerian_eq_sum_altEulerianCoeff`, `higherEulerian_two_eq_sum_stirlingSecond`, `stirlingSecond_add_eq_doubleSum_stirlingFirstInt`, `stirlingFirstInt_sub_eq_doubleSum_stirlingSecond` |
| Section 3 | `Papers/arxiv_2312_17153/WorpitzkyStirlingFirst.lean` | `higherEulerianInt`, `stirlingFirstInt`, `signedStirlingFirstInt`, `stirlingFirstInt_sub_eq_sum_higherEulerian_two`, `stirlingFirst_sub_eq_sum_higherEulerian_two`, `higherEulerianInt_two_sub_eq_sum_stirlingFirst`, `higherEulerian_two_eq_sum_stirlingFirst`, `worpitzkyPhi`, `worpitzkyPhi_eq_sum_descPochhammer`, `worpitzkyPhi_one_left`, `worpitzkyPhi_two_natCast` |
| Section 4 (`\label{thm:2.5}`, Remark 4.1) | `Papers/arxiv_2312_17153/ExplicitValues.lean` | `faaDiBrunoTerm`, `higherEulerian_eq_sum_antidiagonalTuple`, `higherEulerian_one_eq_sum_antidiagonalTuple`, `higherEulerian_pred`, `higherEulerian_pred_eq_mul_prod_Icc`, `higherEulerian_one_right_col`, `sum_higherEulerian_pred_order_eq_pred`, `insertTwoOne`, `bijOn_insertTwoOne_stirlingPermFinset_two` |
