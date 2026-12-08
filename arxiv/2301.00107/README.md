# Formalization of *Another irreducibility criterion* (`arXiv:2301.00107`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jitender Singh and Sanjeev Kumar, *"Another irreducibility criterion"*
(`arXiv:2301.00107`, 2022-12-30), compiled from `main.tex`. All
declarations live inside `namespace Papers.arxiv_2301_00107`.

## Formalization Notes

The notes below record minor statement discrepancies found while formalizing Jitender Singh and
Sanjeev Kumar, *Another irreducibility criterion* (`arXiv:2301.00107`, compiled from
`main.tex`). In each case, the underlying irreducibility claims
remain true and have been formalized alongside explicit counterexamples to the literal printed
displays and sharp amended statements under standard Lean axioms.

### 1. Example 2: Lower Summation Index for the Constant Coefficient (`main.tex:127`)

- **Compiled source (`main.tex:127`, `arXiv:2301.00107`)**:
  For $Y = (x - p) + (x - p)^2 + \cdots + (x - p)^{m - 1} \pm (p^{2k - 1} d) x^m$, the text
  writes $a_i = \sum_{j=i}^{m-1} \binom{j}{i} (-p)^{j-i}$ for $i = 0, 1, \ldots, m - 1$.
- **Note**: Because the defining sum for $Y$ begins at $j = 1$ rather than $j = 0$, the
  constant coefficient is $a_0 = \sum_{j=1}^{m-1} (-p)^j$ rather than
  $\sum_{j=0}^{m-1} \binom{j}{0} (-p)^j$, which exceeds $a_0$ by $1$.
- **Counterexample**: `Papers.arxiv_2301_00107.not_example2Poly_coeff_zero_from_zero` proves at
  $m = 3, k = 3, d = 1, p = 2, s = 1$ (satisfying all Example 2 hypotheses $k \ge m \ge 2$, $p$
  prime, $d \ge 1$, and $p \ge 1 + d$) that the actual constant term is $2$ while the $j = 0$ sum
  evaluates to $3$.
- **Formalization**: `Papers.arxiv_2301_00107.example2Poly_coeff_zero` proves
  $a_0 = \sum_{j=1}^{m-1} (-p)^j$ for $m \ge 2$, `Papers.arxiv_2301_00107.example2Poly_coeff_of_pos_lt`
  proves the displayed formula for $1 \le i < m$, and `Papers.arxiv_2301_00107.irreducible_example2Poly`
  proves irreducibility of $Y$ under the paper's stated hypotheses.

### 2. Example 2: Strictness in the Coefficient-Modulus Bound (`main.tex:129`)

- **Compiled source (`main.tex:129`, `arXiv:2301.00107`)**:
  The bounding chain for $\alpha = 1$ ends with an equality
  $(1 + p)\frac{(1 + p)^{m - 1} - 1}{1 + p - 1} = \sum_{i=0}^{m-1} |a_i| \alpha^i$.
- **Note**: Equality holds at $m = 2$, whereas for $m \ge 3$ cancellation in the alternating
  signs $(-p)^{j-i}$ and the absence of a $j = 0$ term yield strict inequality
  $\sum_{i=0}^{m-1} |a_i| < (1 + p)\frac{(1 + p)^{m - 1} - 1}{p}$.
- **Counterexample**: `Papers.arxiv_2301_00107.not_example2Poly_sum_abs_eq_upper` proves at
  $m = 3, k = 3, d = 1, p = 2, s = 1$ that $\sum_{i=0}^{2} |a_i| = 6 \ne 12$.
- **Formalization**: `Papers.arxiv_2301_00107.example2Poly_sum_abs_le` proves
  $\sum_{i=0}^{m-1} |a_i| \le (1 + p)\frac{(1 + p)^{m - 1} - 1}{p}$ for all $m \ge 2$ and $p > 0$,
  which suffices for `Papers.arxiv_2301_00107.irreducible_example2Poly`.

### 3. Example 3: Decimal Digit Count of $Z(28)/13$ and Notation Slip (`main.tex:174, 179`)

- **Compiled source (`main.tex:174, 179`, `arXiv:2301.00107`)**:
  For $Z = 9 - x + 72 x^{18}$, line 174 prints $Y(9)/8 = 3^{38}$ (a symbol slip for $Z(9)/8$), and
  line 179 describes $Z(28)/13 = 619774506599223645785433953$ as an "18-digit prime number".
- **Note**: While $Z$ has degree $18$, the prime $Z(28)/13 = 619774506599223645785433953$
  has $27$ decimal digits ($10^{26} \le 619774506599223645785433953 < 10^{27}$).
- **Counterexample**: `Papers.arxiv_2301_00107.example3Poly_twentyEight_div_thirteen_not_eighteen_digit`
  proves $\neg ((Z(28)).\mathrm{natAbs} / 13 < 10^{18})$.
- **Formalization**: `Papers.arxiv_2301_00107.example3Poly_eval_nine_div_eight` proves
  $(Z(9)).\mathrm{natAbs} / 8 = 3^{38}$, and
  `Papers.arxiv_2301_00107.example3Poly_twentyEight_div_thirteen_twentySeven_digits` proves
  $10^{26} \le Z(28)/13 < 10^{27}$ together with certified Pocklington primality
  (`Papers.arxiv_2301_00107.prime_example3Poly_twentyEight_div_thirteen`).

### 4. Example 4: Linear Coefficient $a_1$ and Coefficient Sum when $m = 1$ (`main.tex:186, 189`)

- **Compiled source (`main.tex:186, 189`, `arXiv:2301.00107`)**:
  Example 4 defines $Z_d = p^k - x \pm (p^k d) x^m$ for positive integers $k, m, d$ with $k \ge 2$,
  $2 \le d \le p^k - 1$, and $p$ prime, and writes $a_1 = -1$, $a_m = \pm p^k d$, and
  $\sum_{i=0}^{m-1} |a_i| = p^k + 1$.
- **Note**: When $m = 1$, the $-x$ and $\pm (p^k d) x^m$ terms combine into
  $a_1 = \pm p^k d - 1 \ne -1$, and $\sum_{i=0}^{0} |a_i| = |a_0| = p^k \ne p^k + 1$.
- **Counterexample**: `Papers.arxiv_2301_00107.not_example4Poly_coeff_one_eq_neg_one_at_one`
  proves at $p = 2, k = 2, d = 2, m = 1, s = 1$ (satisfying all hypotheses $k \ge 2$,
  $2 \le d \le p^k - 1$, $m \ge 1$) that $(Z_d).\mathrm{coeff}\ 1 = 7 \ne -1$ and
  $\sum_{i=0}^{0} |a_i| = 4 \ne 2^2 + 1$.
- **Formalization**: `Papers.arxiv_2301_00107.example4Poly_coeff_one_eq_one` handles $m = 1$,
  `Papers.arxiv_2301_00107.example4Poly_coeff_one_of_two_le` handles $m \ge 2$, and
  `Papers.arxiv_2301_00107.irreducible_example4Poly` together with
  `Papers.arxiv_2301_00107.irreducible_example4Poly_pred` prove irreducibility of $Z_d$ and
  $Z_{p^k - 1}$ for all $m \ge 1$.

## Source & Attribution

- **Title**: *Another irreducibility criterion*
- **Author(s)**: Jitender Singh, Sanjeev Kumar
- **Copyright**: Copyright © 2022 Jitender Singh, Sanjeev Kumar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.00107 (`arXiv:2301.00107v1`); arXiv math.NT (2022)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, theorems, proof arguments, remarks, and examples in
`main.tex` under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`):

- **Root bound and factor lower bound (Section 2)**: Every complex root $\theta$ of a polynomial
  $f \in \mathbb{Z}[x]$ with $|a_m|\alpha^m > \sum_{i=0}^{m-1} |a_i|\alpha^i$ satisfies
  $\|\theta\| < \alpha$, and any nonconstant factor $f_1 \mid f$ satisfies $|f_1(n)| > d$ whenever
  $n \ge \alpha + d$ (`d > 0`).
- **Main irreducibility criterion (`th:1`, Section 1–2)**: Both the division formulation
  (`irreducible_of_domCoeff_primePow_eval`) and the multiplicative formulation
  (`irreducible_of_domCoeff_primePow_mul`).
- **Cited criteria (`th:A`, `th:B`, Remark)**: Jakhar's prime-value criterion
  (`jakhar_irreducible`, deduced as the $k = 1$ specialization of the main theorem) and Singh and
  Kumar's Cauchy-bound criterion (`singhKumar2022_irreducible`, together with `coeffRatioMax` and
  its bridge `one_add_coeffRatioMax_eq_cauchyBound` to `Polynomial.cauchyBound`).
- **Infinite families (Examples 1, 2, and 4)**: Irreducibility of $X = -p + x \pm p^{k-m} d x^m$
  (`irreducible_example1Poly`), $Y = \sum_{j=1}^{m-1}(x - p)^j \pm p^{2k-1} d x^m$
  (`irreducible_example2Poly`), and $Z_d = p^k - x \pm p^k d x^m$ (`irreducible_example4Poly` and
  `irreducible_example4Poly_pred` for $Z_{p^k - 1}$), including all $m \ge 1$.
- **Numerical comparison (Example 3)**: Irreducibility of $Z = 9 - x + 72 x^{18}$ via the main
  theorem at $n = 9, d = 8$, via Jakhar's and Singh–Kumar's criteria at $n = 28, d = 13$, certified
  Pocklington primality of $Z(28)/13 = 619774506599223645785433953$ (via
  `PaperLib.NumberTheory.Pseudoprime.Pocklington`), and exact minimality proofs for $n = 9$ and
  $n = 28$.

## Module Structure

| Module | Contents |
|:--- |:--- |
| [Papers/arxiv_2301_00107/](Papers/arxiv_2301_00107/) | Umbrella module re-exporting all three submodules |
| [IrreducibilityCriterion.lean](Papers/arxiv_2301_00107/IrreducibilityCriterion.lean) | Root bound, factor bound, main theorem, Theorem A, `coeffRatioMax`, Theorem B |
| [FamilyExamples.lean](Papers/arxiv_2301_00107/FamilyExamples.lean) | Polynomial families and irreducibility proofs for Examples 1, 2, and 4 |
| [NumericalExample.lean](Papers/arxiv_2301_00107/NumericalExample.lean) | Example 3 polynomial, Pocklington primality, and minimality proofs for $n = 9, 28$ |
