# A Closed-Form Expression for the Variance of Truncated Distribution and Its Uses

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Roberto Vila, Narayanaswamy Balakrishnan, and Raul Matsushita, *"A closed-form expression for the variance of truncated distribution and its uses"* (`arXiv:2303.06839v1`), under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record two minor typographical discrepancies found in the compiled LaTeX source of Roberto Vila, Narayanaswamy Balakrishnan, and Raul Matsushita, *"A closed-form expression for the variance of truncated distribution and its uses"* (`arXiv:2303.06839v1`, `Paper_Variance.tex`), together with their Lean 4 counterexamples and amended statements in `Papers/arxiv_2303_06839/TableConstants.lean` and `Papers/arxiv_2303_06839/ExamplesAndApplications.lean`.

---

### 1. Table 1, Row 2: Student-$t$ ($\nu = 2$) Cumulative Distribution Function (`Paper_Variance.tex`, lines 672–685, `arXiv:2303.06839v1`)

#### Source Statement
In Section 2.2, Table 1 (lines 672–685 of `Paper_Variance.tex` in `arXiv:2303.06839v1`), the second row lists for the Student-$t$ ($\nu = 2$) distribution:
- Column 2 ($G(x)$):
  $$G(x) = \frac{1}{2}\left(1 + \sqrt{\frac{x^2}{x^2 + 1}}\right)$$
- Column 3 ($C(\ell) = \frac{2}{\ell^2} \int_0^\ell y G(y)\,\mathrm{d}y$):
  $$C(\ell) = \frac{1}{2\ell^2} \left\{ \ell^2 + \frac{1}{\ell}\sqrt{\frac{\ell^2}{2 + \ell^2}} \left[ 2\ell + \ell^3 - 2\sqrt{2 + \ell^2}\,\mathrm{arcsinh}\left(\frac{\ell}{\sqrt{2}}\right) \right] \right\}.$$

#### Discrepancy Explanation
The cumulative distribution function of the standard Student-$t$ distribution with $\nu = 2$ degrees of freedom is
$$G_{t_2}(x) = \frac{1}{2}\left(1 + \frac{x}{\sqrt{2 + x^2}}\right),$$
which satisfies the skewing-function symmetry condition $G_{t_2}(-x) = 1 - G_{t_2}(x)$ of Section 2.2 (line 613) and on the positive half-line $x \ge 0$ takes the form $\frac{1}{2}\bigl(1 + \sqrt{x^2 / (2 + x^2)}\bigr)$. Integrating $\frac{2}{\ell^2} \int_0^\ell y G_{t_2}(y)\,\mathrm{d}y$ for $\ell > 0$ yields the exact expression printed in Column 3 of Row 2.

By contrast, the expression printed in Column 2, $G_{\mathrm{printed}}(x) = \frac{1}{2}\bigl(1 + \sqrt{x^2 / (x^2 + 1)}\bigr)$, is an even function of $x$ (so $G_{\mathrm{printed}}(-x) = G_{\mathrm{printed}}(x) \ne 1 - G_{\mathrm{printed}}(x)$ for $x \ne 0$) and has $x^2 + 1$ rather than $2 + x^2$ under the radical; its integral $\frac{2}{\ell^2} \int_0^\ell y G_{\mathrm{printed}}(y)\,\mathrm{d}y$ evaluates to $\frac{1}{2\ell^2}\bigl(\ell^2 + \ell\sqrt{1 + \ell^2} - \mathrm{arcsinh}(\ell)\bigr)$, which differs from Column 3 for every $\ell > 0$.

#### Lean 4 Counterexample and Amended Statement
In `Papers/arxiv_2303_06839/TableConstants.lean`:
- **Counterexample on the printed Column 2 expression** (`printedStudentT2G`):
  - `Papers.arxiv_2303_06839.not_isSkewingFunction_printedStudentT2G`: proves `¬ IsSkewingFunction printedStudentT2G`.
  - `Papers.arxiv_2303_06839.skewingConstC_printedStudentT2G`: evaluates `skewingConstC printedStudentT2G ℓ` for `0 < ℓ` to `(1 / (2 * ℓ ^ 2)) * (ℓ ^ 2 + ℓ * √(1 + ℓ ^ 2) - Real.arsinh ℓ)`.
  - `Papers.arxiv_2303_06839.skewingConstC_printedStudentT2G_ne_table1`: proves for every `0 < ℓ` that `skewingConstC printedStudentT2G ℓ` does not equal the Column 3 formula of Table 1 Row 2.
- **Amended statement on the genuine Student-$t$ ($\nu = 2$) CDF** (`ProbabilityTheory.cdf (TauCeti.Probability.studentTMeasure 2)`):
  - `Papers.arxiv_2303_06839.cdf_studentTMeasure_two_eq`: identifies `ProbabilityTheory.cdf (TauCeti.Probability.studentTMeasure 2) x` with `(1 + x / √(2 + x ^ 2)) / 2` for all `x : ℝ` (and `cdf_studentTMeasure_two_eq_of_nonneg` gives the radical form on `0 ≤ x`).
  - `Papers.arxiv_2303_06839.instIsSkewingFunctionCdfStudentTMeasureTwo`: proves `IsSkewingFunction (ProbabilityTheory.cdf (TauCeti.Probability.studentTMeasure 2))`.
  - `Papers.arxiv_2303_06839.skewingConstC_studentTMeasure_two`: proves for all `0 < ℓ` that `skewingConstC (ProbabilityTheory.cdf (TauCeti.Probability.studentTMeasure 2)) ℓ` equals the exact Column 3 expression in Table 1 Row 2.

---

### 2. Example 2.2: $H(\ell)$ Formula for the Symmetrically Truncated Standard Gaussian Distribution (`Paper_Variance.tex`, lines 748–754, `arXiv:2303.06839v1`)

#### Source Statement
In Example 2.2 (lines 748–754 of `Paper_Variance.tex` in `arXiv:2303.06839v1`), for a symmetrically truncated standard Gaussian distribution on $(-\ell, \ell)$ with boundary density value $f(\ell) = \{\sqrt{2\pi}[1 - 2\Phi(-\ell)]\}^{-1} \exp(-\ell^2 / 2)$ and variance $\sigma^2 = 1 - 2\ell f(\ell)$, the displayed equation on line 752 writes:
$$H(\ell) = \frac{1}{\ell^2} - \frac{2}{\ell^3 f(\ell)}.$$

#### Discrepancy Explanation
By Proposition 2.10 (line 623), $\sigma^2 = \ell^2 H(\ell)$, so $H(\ell) = \sigma^2 / \ell^2$. Dividing the variance formula $\sigma^2 = 1 - 2\ell f(\ell)$ by $\ell^2$ gives
$$H(\ell) = \frac{1 - 2\ell f(\ell)}{\ell^2} = \frac{1}{\ell^2} - \frac{2 f(\ell)}{\ell},$$
with $f(\ell)$ in the numerator rather than the denominator. In the printed expression $\frac{1}{\ell^2} - \frac{2}{\ell^3 f(\ell)}$, at $\ell = 1$ (satisfying the example's standing assumption $0 < \ell \le 1$), one has $0 < f(1) < 1/2$, so $1 - \frac{2}{f(1)} < -3 < 0$, whereas $H(1) = \sigma^2 > 0$.

#### Lean 4 Counterexample and Amended Statement
In `Papers/arxiv_2303_06839/ExamplesAndApplications.lean`:
- **Counterexample at $\ell = 1 \in (0, 1]$**:
  - `Papers.arxiv_2303_06839.printed_example2_2_rhs_neg`: proves `1 / (1 : ℝ) ^ 2 - 2 / ((1 : ℝ) ^ 3 * symmTruncatedNormalBoundaryDensity 1) < 0`.
  - `Papers.arxiv_2303_06839.varianceRatioH_gaussianReal_zero_one_ne_printed`: proves that `varianceRatioH (ProbabilityTheory.cdf (ProbabilityTheory.gaussianReal 0 1)) 1` does not equal `1 / (1 : ℝ) ^ 2 - 2 / ((1 : ℝ) ^ 3 * symmTruncatedNormalBoundaryDensity 1)`.
- **Formalized statement**:
  - `Papers.arxiv_2303_06839.variance_truncatedMeasure_gaussianReal_zero_one`: proves $\sigma^2 = 1 - 2\ell f(\ell)$ for all $\ell > 0$.
  - `Papers.arxiv_2303_06839.varianceRatioH_gaussianReal_zero_one`: proves $H(\ell) = \frac{1}{\ell^2} - \frac{2 f(\ell)}{\ell}$ for all $\ell > 0$.
  - `Papers.arxiv_2303_06839.tendsto_mul_varianceRatioH_gaussianReal_zero_one_atTop`: proves $\lim_{\ell \to \infty} \ell H(\ell) = 0$ (line 761).

## Source & Attribution

- **Title**: *A closed-form expression for the variance of truncated distribution and its uses*
- **Author(s)**: Roberto Vila, Narayanaswamy Balakrishnan, Raul Matsushita
- **Copyright**: Copyright © 2023 Roberto Vila, Narayanaswamy Balakrishnan, Raul Matsushita (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.06839 (`arXiv:2303.06839v1`); arXiv stat.ME (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every theorem, proposition, corollary, analytical example, and closed-form table identity from Sections 2.1, 2.2, and 3 of `arXiv:2303.06839v1` (`Paper_Variance.tex`) is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) without external axioms or open-conjecture hypotheses:

- **Section 2.1 (General case)**:
  - Truncated probability law `truncatedMeasure G a b = ProbabilityTheory.cond G.measure (Set.Ioc a b)` on $(a, b]$ and its normalized cumulative distribution function `truncatedCdf G a b x = (G x - G a) / (G b - G a)` (Equation 2.1), proved to agree with `MeasureTheory.Measure.cdf_cond_Ioc` (`Defs.lean`).
  - Exact closed-form $p$-th moment identity about $c \in (a, b)$ in terms of $I_G(c; a - c, b - c, p) = \int_{a-c}^{b-c} y^{p-1} G(y + c)\,dy$ for both real powers $p > 0$ and natural powers $p \in \mathbb{N}$ (Theorem 2.1, `GeneralMoments.lean`).
  - Partial moment upper bounds for even and odd $p$ (Corollary 2.2), tail lower bounds for even $p$ (Proposition 2.3), and generalized Popoviciu upper bounds on $\inf_{a < c < b} \mathbb{E}[(X - c)^p]$ (Proposition 2.4, `GeneralMoments.lean`).
  - Closed-form variance identity (Proposition 2.5), Popoviciu's variance inequality $\sigma^2 \le ((b - a) / 2)^2$ (Proposition 2.6), and the reverse Popoviciu variance inequality (Proposition 2.7, `GeneralMoments.lean`).
  - Full-line pointwise convergence of the rescaled truncated cumulative distribution function and small-interval ($\frac{b-a}{2} \to 0^+$, for all $p > -1$) and large-interval ($\frac{b-a}{2} \to \infty$) asymptotic limits for normalized $p$-th moments $\mathbb{E}[((X - a) / (b - a))^p]$ (Theorem 2.8, `MomentAsymptotics.lean`) and variance ratios (Corollary 2.9, `VarianceAsymptotics.lean`).
- **Section 2.2 (Symmetric case)**:
  - Symmetric truncation of skewing functions ($G(x) \ge 0$, $G(-x) = 1 - G(x)$) on $[-\ell, \ell]$ (Equation 2.4, `Defs.lean`), zero-mean property $\mu = 0$, variance factorization $\sigma^2 = \ell^2 H(\ell)$ with $H(\ell) = 1 - \frac{2 C(\ell) - 1}{2 G(\ell) - 1}$ and $C(\ell) = \frac{2}{\ell^2} \int_0^\ell y G(y)\,dy$, and the bounds $\frac{1}{2} \le C(\ell) \le G(\ell)$ (Proposition 2.10, `SymmetricCase.lean`).
  - Closed-form evaluations of $C(\ell)$ for all five symmetric distributions in Table 1 on canonical `Mathlib`/`TauCeti` probability measures: standard normal (`gaussianReal 0 1`), Student-$t$ ($\nu = 2$, `studentTMeasure 2`), standard Cauchy (`cauchyMeasure 0 1`), standard Laplace (`laplaceMeasure 0 1`), and standard logistic (`logisticMeasure 0 1`, in terms of `TauCeti.Polylog.polylog 2`, proved equal on $(-\infty, 0]$ to $-\int_0^z \frac{\log(1-x)}{x}\,dx$) (`TableConstants.lean`).
  - Asymptotic limits $\lim_{\ell \to 0^+} H(\ell) = \lim_{\ell \to 0^+} \sigma^2 / \ell^2 = 1 / 3$ and $\lim_{\ell \to \infty} H(\ell) = \lim_{\ell \to \infty} \sigma^2 / \ell^2 = 0$ (Proposition 2.12, `VarianceAsymptotics.lean`).
  - Exact density, variance, and $H(\ell)$ formulas for the symmetrically truncated Cauchy distribution with $\lim_{\ell \to \infty} \ell H(\ell) = 2 / \pi$ (Example 2.1) and the symmetrically truncated standard normal distribution (linked to `TauCeti.Probability.truncatedNormalMeasure` and `truncatedNormalPDFReal`) with $\lim_{\ell \to \infty} \ell H(\ell) = 0$ (Example 2.2, `ExamplesAndApplications.lean`).
- **Section 3 (Illustration with financial data)**:
  - Section 3 illustrates the symmetric truncation ratio $\sigma / \ell$ on proprietary intraday spot exchange rate returns from Tick Data, LLC (Table 2, Figures 1 and 2, empirical datasets not distributed with the preprint). The mathematical definitions and identities from Section 3—the 1,000-point truncation grid $\ell_m = m \ell^* / 1000$, the small-$\ell$ power-law reformulation $\sigma^\beta / \ell = \zeta \leftrightarrow \sigma / \ell = \zeta^{1/\beta} \ell^{-1 + 1/\beta}$, and the log-log linear equation $\ln(\sigma / \ell) = \frac{1}{\beta} \ln \zeta + (-1 + \frac{1}{\beta}) \ln \ell$—are formalized in `ExamplesAndApplications.lean`.

Two minor typographical discrepancies in `arXiv:2303.06839v1` (Table 1 Row 2 Column 2 and Example 2.2's displayed $H(\ell)$ formula) are recorded with Lean counterexamples and amended statements in `## Formalization Notes`.

## Module Structure

| Module | Paper Section(s) | Contents |
|:--- |:--- |:--- |
| `Papers/arxiv_2303_06839/Defs.lean` | Sections 2.1 & 2.2 | Equations (2.1), (2.2), (2.4); `truncatedMeasure`, `truncatedCdf`, shifted CDF integrals, `IsSkewingFunction`, `skewingConstC`, `varianceRatioH` |
| `Papers/arxiv_2303_06839/GeneralMoments.lean` | Section 2.1 | Theorem 2.1; Corollary 2.2; Propositions 2.3, 2.4, 2.5, 2.6, and 2.7 |
| `Papers/arxiv_2303_06839/SymmetricCase.lean` | Section 2.2 | Proposition 2.10 ($\mu = 0$, $\sigma^2 = \ell^2 H(\ell)$, $1/2 \le C(\ell) \le G(\ell)$) and standard Gaussian witness |
| `Papers/arxiv_2303_06839/MomentAsymptotics.lean` | Section 2.1 | Full-line rescaled CDF convergence and Theorem 2.8 (small-interval $p > -1$ and large-interval moment asymptotics) |
| `Papers/arxiv_2303_06839/VarianceAsymptotics.lean` | Sections 2.1 & 2.2 | Corollary 2.9, Proposition 2.12, and standard Gaussian instantiations |
| `Papers/arxiv_2303_06839/TableConstants.lean` | Section 2.2 | Table 1 (all 5 rows on canonical measures + `polylog 2` integral identity) and Note 1 counterexample |
| `Papers/arxiv_2303_06839/ExamplesAndApplications.lean` | Sections 2.2 & 3 | Examples 2.1 and 2.2, tail scaling of $\ell H(\ell)$, Note 2 counterexample, and Section 3 truncation grid and power-law / log-log identities |
| `Papers/arxiv_2303_06839/` | All | Top-level paper umbrella module |
