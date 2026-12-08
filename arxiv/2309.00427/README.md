# Infinite Families of Solutions for $A^3 + B^3 = C^3 + D^3$ and $A^4 + B^4 + C^4 + D^4 + E^4 = F^4$ in the Spirit of Ramanujan

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`) of Archit Agarwal and Meghali Garg, *"Infinite families of solutions for $A^3 + B^3 = C^3 + D^3$ and $A^4 + B^4 + C^4 + D^4 + E^4 = F^4$ in the spirit of Ramanujan"*, `arXiv:2309.00427v1`, *Int. J. Number Theory* (2023).

## Formalization Notes

The notes below record the verified mathematical discrepancies encountered in the compiled source text `main.tex` (`arXiv:2309.00427v1`, dated `2023-09-01`), together with compiling Lean counterexamples and amended theorems.

### 1. Six-Variable Five-Cube Parametric Identity (Theorem 2.2, Section 2)

* **Source location**: Theorem 2.2 (`main.tex` lines 187–193), proof at lines 428–471.
* **Note**: Given $p^3 + q^3 + r^3 + s^3 + t^3 = u^3$, the theorem defines six cross-term coefficients via separate square roots of ratios:
  $$g = (q - t)\sqrt{\frac{q + t}{p + s}}, \quad h = (p - s)\sqrt{\frac{p + s}{r - u}}, \quad k = (p - s)\sqrt{\frac{p + s}{q + t}},$$
  $$l = (q - t)\sqrt{\frac{q + t}{r - u}}, \quad m = (r + u)\sqrt{\frac{r - u}{p + s}}, \quad n = (r + u)\sqrt{\frac{r - u}{q + t}}.$$
  1. Nonzero denominators $p + s \neq 0$, $q + t \neq 0$, $r - u \neq 0$ are needed for the ratios to be well-defined.
  2. Over $\mathbb{R}$, $(p + s)$, $(q + t)$, and $(r - u)$ cannot all have the same sign when all three are nonzero, because $(p + s)(p^2 - ps + s^2) + (q + t)(q^2 - qt + t^2) + (r - u)(r^2 + ru + u^2) = 0$ with each quadratic factor strictly positive. Thus at least one radicand is negative over $\mathbb{R}$.
  3. Over $\mathbb{C}$, the proof substitutes $a \mapsto a/\sqrt{p + s}$, $b \mapsto b/\sqrt{q + t}$, $c \mapsto c/\sqrt{r - u}$, which requires coherent single-valued choices $\sigma_1, \sigma_2, \sigma_3 \in \mathbb{C}^\times$ with $\sigma_1^2 = p + s$, $\sigma_2^2 = q + t$, $\sigma_3^2 = r - u$ and ratios $\sigma_i / \sigma_j$. Evaluating $\mathrm{sq}((p + s)/(r - u))$ and $\mathrm{sq}((r - u)/(p + s))$ via **any** square-root function $\mathrm{sq} : \mathbb{C} \to \mathbb{C}$ satisfying $\mathrm{sq}(z)^2 = z$ forces $\mathrm{sq}(-1)\cdot \mathrm{sq}(-1) = -1 \neq 1$ whenever two of the three denominators have opposite signs, violating the cross-term cancellation $h \cdot m = (p - s)(r + u)$.
* **Compiling Lean counterexamples (`ParametricCubes.lean`)**:
  * `Papers.arxiv_2309_00427.not_all_pos_ratios_of_sum_five_cubes_eq_real`: proves over $\mathbb{R}$ that $\neg(0 < (q + t)/(p + s) \wedge 0 < (p + s)/(r - u))$ whenever $p^3 + q^3 + r^3 + s^3 + t^3 = u^3$ and $p + s, q + t, r - u \neq 0$.
  * `Papers.arxiv_2309_00427.sum_five_cubes_any_sqrt_fn_counterexample`: branch-independent counterexample over $\mathbb{C}$ at $(p, q, r, s, t, u) = (-6, 5, 3, -1, 1, -4)$ (where $r > u$ and $p + s = -7, q + t = 6, r - u = 7$ are all nonzero) and $(a, b, c) = (1, 0, 2)$ for **every** square-root function $\mathrm{sq} : \mathbb{C} \to \mathbb{C}$ satisfying $\mathrm{sq}(z)^2 = z$.
  * `Papers.arxiv_2309_00427.sum_five_cubes_complex_ratio_cpow_counterexample`: explicit numerical disproof using the principal complex square root $(\cdot)^{1/2}$ at $(p, q, r, s, t, u) = (3, 4, 8, 1, 5, 9)$ and $(a, b, c) = (2, 3, 5)$.
* **Amended Lean statements (`ParametricCubes.lean`)**:
  * `Papers.arxiv_2309_00427.sum_five_cubes_parametric_poly`: unconditional cleared-denominator polynomial identity over any commutative ring.
  * `Papers.arxiv_2309_00427.sum_five_cubes_parametric_field` and `Papers.arxiv_2309_00427.sum_five_cubes_parametric_complex`: coherent square-root formulations via $\sigma_1, \sigma_2, \sigma_3$ over any field and via principal square roots $(p + s)^{1/2}, (q + t)^{1/2}, (r - u)^{1/2}$ over $\mathbb{C}$ (with non-vacuity witness `Papers.arxiv_2309_00427.sum_five_cubes_parametric_witness`).
* **Minor Section 3 derivation notes (`main.tex` lines 441, 451, 454)**:
  * Line 441 prints $F = a\theta + u$ instead of $F = c\theta + u$ (from line 431).
  * Line 451 omits a `+` sign between $a^2 q (p + s)$ and $c^2 q (r - u)$.
  * Line 454 prints $b^2 (q + t)$ instead of $b^2 q (q + t)$.
  These intermediate display slips do not affect lines 463–468 or the final polynomial identity.

### 2. Negative-Index Exponent Shift in the $(-9)^n$ Cubic Family (Theorem 2.4, Equation (2.6), Section 2)

* **Source location**: Theorem 2.4, Equation (2.6), and Remark 2 (`main.tex` lines 219–238).
* **Note**: Expanding the rational functions
  $$\frac{2 - 8x - 90x^2}{1 - 58x - 522x^2 + 729x^3} = \sum_{n=1}^\infty \alpha_{n-1} x^{-n}, \quad \frac{1 + 53x + 9x^2}{1 - 58x - 522x^2 + 729x^3} = \sum_{n=1}^\infty \beta_{n-1} x^{-n}, \quad \frac{2 + 22x - 108x^2}{1 - 58x - 522x^2 + 729x^3} = \sum_{n=1}^\infty \gamma_{n-1} x^{-n}$$
  yields $(\alpha_0, \beta_0, \gamma_0) = (-10/81, 1/81, -4/27)$, which satisfies
  $$\left(-\frac{10}{81}\right)^3 + \left(\frac{1}{81}\right)^3 = \left(-\frac{4}{27}\right)^3 - \left(-\frac{1}{9}\right)^3.$$
  Because $\alpha_n$ multiplies $x^{-(n+1)}$, the Cassini term is $\delta_n = (-1/9)^{n+1}$ rather than $\delta_n = (-1/9)^n$ as written in line 230. Note that Remark 2 (lines 233–237) itself confirms $\alpha_0, \beta_0, \gamma_0$ correspond to $-(-1/9)^1 = -(-1/9)^{0+1}$ (labeling the $n=0$ instance as "$n=1$" in the remark, while lines 243–246 clear denominators on $\alpha_1, \beta_1, \gamma_1$ and $\alpha_2, \beta_2, \gamma_2$).
* **Compiling Lean counterexample (`NegNineCubicFamily.lean`)**:
  * `Papers.arxiv_2309_00427.neg_nine_cubic_stated_delta_counterexample`: verifies the convergent expansions at $\infty$ for `negNineCubicAlpha`, `negNineCubicBeta`, `negNineCubicGamma` and proves $\alpha_n^3 + \beta_n^3 \neq \gamma_n^3 - ((-1/9)^n)^3$ for **all** $n \ge 0$.
* **Amended Lean statements (`NegNineCubicFamily.lean`)**:
  * `Papers.arxiv_2309_00427.negNineCubic_neg_sum_pow_three`, `Papers.arxiv_2309_00427.negNineCubic_negInt_sum_pow_three`, `Papers.arxiv_2309_00427.neg_nine_cubic_powerSeries`, `Papers.arxiv_2309_00427.neg_nine_cubic_laurentSeries`, `Papers.arxiv_2309_00427.neg_nine_cubic`, `Papers.arxiv_2309_00427.neg_nine_cubic_rat`: prove $\alpha_n^3 + \beta_n^3 = \gamma_n^3 - ((-1/9)^{n+1})^3$ and the cleared integer form with $((-9)^{n+1})^3$.
* **Minor Section 3 display note (`main.tex` lines 555–557)**:
  * In the closed-form expressions for $\alpha_n, \beta_n, \gamma_n$, the prefactors of the Binet terms carry an extraneous factor of $81$ ($-162, 648, -486$ instead of $-2, 8, -6$).

### 3. Negative-Index Exponent Shift and Numerical Examples in the $2 \cdot 6^n$ Cubic Family (Theorem 2.5, Equation (2.8), Section 2)

* **Source location**: Theorem 2.5, Equation (2.8), and displayed examples (`main.tex` lines 250–275).
* **Statement discrepancies**:
  1. **Negative-index exponent shift (line 261)**: As in Theorem 2.4, expanding around $x = \infty$ as $\sum_{n=1}^\infty \alpha_{n-1} x^{-n}$ shifts the index by $1$: at $n = 0$, $(\alpha_0, \beta_0, \gamma_0) = (-5/18, 1/36, 1/4)$ satisfies $(-5/18)^3 + (1/36)^3 = (1/4)^3 - (2/6)^3$, so the true identity holds with $\delta_n = 2/6^{n+1}$ rather than $\delta_n = 2/6^n$. (Likewise the cleared examples at line 274 correspond to $n = 1, 2$ with $72 = 2 \cdot 6^2$ and $432 = 2 \cdot 6^3$.)
  2. **Omitted factor of $2$ in the $n = 3, 4$ examples (line 270)**: The third and fourth displayed equations print
     $$552^3 + (-36)^3 = 444^3 + 216^3 \quad \text{and} \quad 3360^3 + (-2736)^3 = 336^3 + 1296^3,$$
     whereas $2 \cdot 6^3 = 432$ and $2 \cdot 6^4 = 2592$ give $552^3 + (-36)^3 = 444^3 + 432^3$ and $3360^3 + (-2736)^3 = 336^3 + 2592^3$.
* **Compiling Lean counterexamples (`TwoSixCubicFamily.lean`)**:
  * `Papers.arxiv_2309_00427.two_six_cubic_stated_delta_counterexample`: verifies the convergent expansions at $\infty$ for `twoSixCubicAlpha`, `twoSixCubicBeta`, `twoSixCubicGamma` and proves $\alpha_n^3 + \beta_n^3 \neq \gamma_n^3 - (2/6^n)^3$ for **all** $n \ge 0$.
  * `Papers.arxiv_2309_00427.twoSixCubic_stated_l270_counterexample`: confirms `(552, -36, 444, 432)` and `(3360, -2736, 336, 2592)` as the $n = 3, 4$ values of `(twoSixCubicA, twoSixCubicB, twoSixCubicC, 2 * 6^n)` and proves $552^3 + (-36)^3 \neq 444^3 + 216^3$ and $3360^3 + (-2736)^3 \neq 336^3 + 1296^3$.
* **Amended Lean statements (`TwoSixCubicFamily.lean`)**:
  * `Papers.arxiv_2309_00427.twoSixCubic_neg_sum_pow_three`, `Papers.arxiv_2309_00427.twoSixCubic_negInt_sum_pow_three`, `Papers.arxiv_2309_00427.twoSixCubic_examples`, `Papers.arxiv_2309_00427.two_six_cubic_powerSeries`, `Papers.arxiv_2309_00427.two_six_cubic_laurentSeries`, `Papers.arxiv_2309_00427.two_six_cubic`, `Papers.arxiv_2309_00427.two_six_cubic_rat`.
* **Minor Section 3 display notes (`main.tex` lines 582, 598)**:
  * Line 582 displays $-9\omega_n^2$ instead of $-\omega_n^2$ in the second equality for $b_n$ (matching line 173, where $A^2 - 9AB - B^2$ has coefficient $-1$ on $B^2$).
  * Line 598 omits an opening parenthesis before $(1 - i\sqrt{5})^{2n+1}$.

### 4. Minor Section 3 Display Notes in the Fibonacci Cubic Proof (Theorem 2.3, Section 3)

* **Source location**: Proof of Theorem 2.3 (`main.tex` lines 487 and 496).
* **Formalization notes**:
  * Line 487 displays $-9\omega_n^2$ instead of $-\omega_n^2$ in the second equality for $d_n$ (line 202 and Equation (1.5) use the correct $-\omega_n^2$, which matches the generating function $(1 - 11x + x^2)/(1 - 2x - 2x^2 + x^3)$).
  * Line 496 writes a $+$ sign instead of a $-$ sign between $((1+\sqrt{5})/2)^n$ and $((1-\sqrt{5})/2)^n$ in Binet's formula for $\omega_n$. Lines 497 and 502–504 use the true Fibonacci sequence (`Nat.fib`).

## Source & Attribution

- **Title**: *Infinite families of solutions for $A^3 + B^3 = C^3 + D^3$ and $A^4 + B^4 + C^4 + D^4 + E^4 = F^4$ in the spirit of Ramanujan*
- **Author(s)**: Archit Agarwal, Meghali Garg
- **Copyright**: Copyright © 2023 Archit Agarwal, Meghali Garg (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.00427 (`arXiv:2309.00427v1`, submitted `2023-09-01`); *Int. J. Number Theory*, 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2309_00427/` and `Papers/arxiv_2309_00427/`) and companion `README.md` constitute an AI-generated mathematical formalization adapted from the source preprint, translating and formally proving its definitions, generating-function identities, parametric solutions, infinitude statements, and repaired variants in Lean 4, together with formal counterexamples for statement discrepancies. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All theorems, generating-function identities, parametric formulas, numerical examples, and cross-family distinctness claims in the compiled source (`main.tex`, `arXiv:2309.00427v1`, dated `2023-09-01`) are formalized inside `namespace Papers.arxiv_2309_00427`, including amended forms and compiling counterexamples for three printed statements with discrepancies (see below and `## Formalization Notes`).

* **Compiled-source boundary**: Draft theorem blocks and example lines commented out in `main.tex` are excluded as uncompiled material.
* **Amended statements**: The six-variable square-root ratio identity and the negative-index exponent shift in the $(-9)^n$ and $2 \cdot 6^n$ cubic families are accompanied by compiling counterexamples to the exact printed statements and formal proofs of the corrected versions; see `## Formalization Notes`.
* **Supporting infrastructure**: Homogeneous binary recurrence theory (`homBinaryRec`, generalized Binet, non-vanishing) is reused from `PaperLib/NumberTheory/LehmerSequence/Defs.lean`.

## Module Structure

| Module | Contents & Source Correspondence |
|:--- |:--- |
| [`Papers/arxiv_2309_00427/`](Papers/arxiv_2309_00427/) | Umbrella module exporting all seven formalization modules |
| [`ParametricCubes.lean`](Papers/arxiv_2309_00427/ParametricCubes.lean) | Ramanujan and Hirschhorn–Craig two-parameter cubic identities (Equations (1.4) and (1.5)), four-variable parametric cubic family (Theorem 2.1), six-variable five-cube parametric family and square-root coherence analysis (Theorem 2.2) |
| [`GeneratingFunctions.lean`](Papers/arxiv_2309_00427/GeneratingFunctions.lean) | Cassini identity for `homBinaryRec`, Fibonacci correspondence, bilateral recurrence extension `bilateralBinaryRec`, denominator-clearing identities, formal power/Laurent series and analytic `HasSum` equivalences at $0$ and $\infty$ |
| [`CubicFamilies.lean`](Papers/arxiv_2309_00427/CubicFamilies.lean) | Ramanujan's lost-notebook cubic family (Theorem 1.1) at both positive and negative indices, and the Fibonacci cubic family (Theorem 2.3) with shift relation $d_n = -a_{n + 1}$ |
| [`NegNineCubicFamily.lean`](Papers/arxiv_2309_00427/NegNineCubicFamily.lean) | The $(-9)^n$ cubic family (Theorem 2.4), cleared-denominator integer family, infinitude, formal/analytic characterizations, disproof of $\delta_n = (-1/9)^n$, and repair with $\delta_n = (-1/9)^{n + 1}$ |
| [`TwoSixCubicFamily.lean`](Papers/arxiv_2309_00427/TwoSixCubicFamily.lean) | The $2 \cdot 6^n$ cubic family (Theorem 2.5), cleared-denominator integer family, infinitude, formal/analytic characterizations, disproof of $\delta_n = 2/6^n$ and the misprinted $n = 3, 4$ examples, and repair with $\delta_n = 2/6^{n + 1}$ |
| [`CubicFamilyDistinctness.lean`](Papers/arxiv_2309_00427/CubicFamilyDistinctness.lean) | Pairwise distinctness of the four positive-index cubic solution families and three negative-index rational cubic solution families |
| [`QuarticFamilies.lean`](Papers/arxiv_2309_00427/QuarticFamilies.lean) | Ramanujan's two two-parameter fourth-power identities (Equations (3.13) and (3.17)), the four infinite fourth-power families (Theorems 2.6–2.9), and pairwise distinctness |

## Verification

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2309_00427
lake exe module-system Papers.arxiv_2309_00427
```
