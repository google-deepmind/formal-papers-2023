# Periodicity of $p$-adic Expansion of Rational Number (`arXiv:2310.14869v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Rafik Belhadef and Henri-Alex Esbelin, *Periodicity of $p$-adic Expansion
of Rational Number* (`arXiv:2310.14869v1`, *J. Math. Comput. Sci.* 11 (2021), No. 2, 1704–1713).

## Formalization Notes

All notes below refer to the compiled text of `main.tex`
(`arXiv:2310.14869v1`, submitted 2023-10-23).

### 1. Non-strict upper bound at $i = 0$ in Main Theorem 3.1, Case 2.2 (`main.tex`, line 276)

- **Source location**: Section 3, Main Theorem 3.1, Case 2.2 (`main.tex`, line 276).
- **Note**: Under the standing assumptions of Definition 2.1 ($p$ prime, $c \in \mathbb{N}$,
  $d \in \mathbb{N}^*$, $\gcd(c, p) = \gcd(d, p) = \gcd(c, d) = 1$) together with $c > d$,
  $p \ge 3$, and $1 < \frac{c(p-1)}{2dp}$, Case 2.2 states
  $$d < |\beta_i| < c \quad \text{for } 0 \le i < m + 1,$$
  where $m = \lfloor \log(c(p-1)/(2dp)) / \log p \rfloor \ge 0$. Because $\beta_0 = c > 0$ by
  Definition 2.1 (`line 142`), at $i = 0$ one has $|\beta_0| = c$, so the strict upper bound
  $|\beta_0| < c$ does not hold (for instance, in the paper's own Table 3 with $p = 3, c = 17,
  d = 5$, we have $m = 0$ and $|\beta_0| = 17 = c$).
- **Counterexample and formalization**: In the paper's proof (`lines 343, 367`) and in Corollary 3.3
  (`line 502`), the upper bound on $0 \le i < m + 1$ is written non-strictly as $\le c$. In
  `Papers/arxiv_2310_14869/Examples.lean`, `erratum_main_theorem_case2_2_counterexample`
  verifies the boundary case $(p, c, d) = (3, 17, 5)$ at $i = 0$, and `main_theorem_case2_2` /
  `main_theorem` in `Periodicity.lean` prove the sharp amended bound $d < |\beta_i| \le c$ for
  all $0 \le i < m + 1$ (with strict inequality $d < |\beta_i| < c$ for all $1 \le i < m + 1$).

### 2. Strict index threshold $m + 1 < i$ in Corollary 3.3, Cas 2.2 (`main.tex`, line 505)

- **Source location**: Section 3, Corollary 3.3, Cas 2.2 (`main.tex`, line 505).
- **Note**: For $p = 2$, $c > d$, and $1 < \frac{c}{2d}$ with
  $m = \lfloor \log(c/(2d)) / \log 2 \rfloor$, Cas 2.2 states
  $$0 \le |\beta_i| \le d \quad \text{for } m + 1 \le i,$$
  including $i = m + 1$. When $\frac{c}{2d} \in (\frac{3}{2} \cdot 2^m, 2^{m+1})$, $|\beta_{m+1}|$
  can exceed $d$. For example, taking $p = 2, c = 11, d = 3$ satisfies all hypotheses of
  Definition 2.1 and Cas 2.2 ($\gcd(11, 2) = \gcd(3, 2) = \gcd(11, 3) = 1$, $3 < 11$, and
  $\frac{11}{6} > 1$ gives $m = 0$), yet $\alpha_0 = 1$ and $\beta_1 = \frac{11 - 3}{2} = 4 > 3 = d$.
- **Counterexample and formalization**: Matching Main Theorem 3.1 (`line 279`), the bound
  $0 \le |\beta_i| < d$ holds for all strict post-threshold indices $m + 1 < i$, while at
  $i = m + 1$ the bound is $0 \le |\beta_{m+1}| < c$. In
  `Papers/arxiv_2310_14869/Examples.lean`, `erratum_corollary_two_case2_2_counterexample`
  verifies $(p, c, d) = (2, 11, 3)$ at $i = 1 = m + 1$, and `corollary_two_case2_2` /
  `corollary_two` in `Periodicity.lean` prove the amended bounds for all $0 \le i < m + 1$,
  $i = m + 1$, and $m + 1 < i$.

### 3. Omitted $\beta_2 = 13$ entry in Example 3.2, Table 4 (`main.tex`, line 454)

- **Source location**: Section 3, Example 3.2, Table 4 (`main.tex`, lines 445–456).
- **Note**: For $p = 3, c = 124, d = 7$, the recurrence gives $\beta_0 = 124$
  ($\alpha_0 = 1$), $\beta_1 = \frac{124 - 7}{3} = 39$ ($\alpha_1 = 0$),
  $\beta_2 = \frac{39 - 0}{3} = 13$ ($\alpha_2 = 1$), and $\beta_3 = \frac{13 - 7}{3} = 2$
  ($\alpha_3 = 2$). While the $\alpha_k$ row correctly includes $\alpha_2 = 1$, the $\beta_k$ row
  omits $\beta_2 = 13$ and shifts $\beta_3, \dots, \beta_{16}$ left by one column, displaying
  $\beta_2 = 2$ and misaligning the two rows from $k = 2$ onward.
- **Counterexample and formalization**: `erratum_table4_counterexample` verifies $\alpha_2 = 1$ and
  $\beta_2 = 13 \neq 2$, and `example_table4` records the exact sequences for $0 \le k \le 15$.

## Source & Attribution

- **Title**: *Periodicity of p-adic Expansion of Rational Number*
- **Author(s)**: R. Belhadef, H-A. Esbelin (Rafik Belhadef, Henri-Alex Esbelin)
- **Copyright**: Copyright © 2023 R. Belhadef, H-A. Esbelin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.14869 (`arXiv:2310.14869v1`); DOI: https://doi.org/10.28919/jmcs/5384; J. Math. Comput. Sci. 11 (2021), No. 2, 1704-1713
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

All formalizable definitions, lemmas, remarks, theorems, corollaries, and numerical tables
(Tables 1–10) from Sections 1–3 of `main.tex` (`arXiv:2310.14869v1`)
are formalized in `Papers/arxiv_2310_14869/` and proved unconditionally under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`), with three minor boundary/tabulation repairs
documented in `## Formalization Notes`.

The formalization builds directly on canonical $p$-adic types (`ℚ_[p]`, `ℤ_[p]`, `ZMod p`) and
Laurent base-$p$ digit expansions (`Padic.digit`, `Padic.HasPurelyPeriodicDigits`,
`Padic.HasEventuallyPeriodicDigits`, and Bachman's rationality criterion
`Padic.mem_range_ratCast_iff_pure_or_eventually_periodic` in
`PaperLib.NumberTheory.Padics.LaurentDigits`).

## Module Structure

| Paper section (`main.tex`) | Lean module | Main formalized results |
|:--- |:--- |:--- |
| Root export | `Papers/arxiv_2310_14869/` | Public re-export of `Algorithm`, `Periodicity`, and `Examples` |
| Section 1 (`lines 97–117`) & Section 2 (`lines 118–242`) | `Papers/arxiv_2310_14869/Algorithm.lean` | Theorem 1.1 (`rat_iff_periodic_or_ultimately_periodic`), Definition 2.1 (`ratRemainder`, `ratDigit`, `IsRatAlgorithmSeq`), Lemma 2.2 (`hasSum_ratDigit_mul_pow`, `digit_div_eq_ratDigit`, `eq_ratDigit_and_isRatAlgorithmSeq_of_hasSum`), Lemma 2.3 (`eq_mul_sum_ratDigit_add_ratRemainder_mul_pow`, `div_eq_sum_ratDigit_add_div_mul_pow`), Remark 2.4 (`hasSum_ratDigit_mul_zpow_div_pow_mul`, `digit_div_pow_mul_eq_ratDigit`, `ratRemainder_succ_eq_scaled`) |
| Section 3 (`lines 246–519`) | `Papers/arxiv_2310_14869/Periodicity.lean` | Pigeonhole periodicity from bounded remainders (`ratRemainder_eventually_periodic_of_abs_le`, `hasEventuallyPeriodicDigits_div_of_abs_le`), Main Theorem 3.1 (`main_theorem`, `main_theorem_case2_2`), Corollary 3.3 (`corollary_two`, `corollary_two_case2_2`), and `hasEventuallyPeriodicDigits_div_pow_mul` |
| Section 1 examples (`lines 107–113`) & Section 3 tables (`lines 398–595`) | `Papers/arxiv_2310_14869/Examples.lean` | Introductory examples (`example_neg_half_padic3`, `example_eleven_fifths_padic3`, `example_213_sevenths_padic5`), Tables 1–10 (`example_table1`–`example_table10`), and formalization notes witnesses |
