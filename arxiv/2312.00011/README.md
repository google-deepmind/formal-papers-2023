# The Bivariate Normal Integral via Owen's $T$ Function as a Modified Euler's Arctangent Series

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Janez Komelj**, *"The Bivariate Normal Integral via Owen's $T$ Function as a Modified Euler's Arctangent Series"*, `arXiv:2312.00011v2` (*American Journal of Computational Mathematics*, 2023, Vol. 13, No. 4, pp. 476–504).

## Formalization Notes

The notes below record five mathematical statement and boundary-condition discrepancies identified in the compiled LaTeX source `OwenTjk.tex` of Janez Komelj, *"The Bivariate Normal Integral via Owen's $T$ Function as a Modified Euler's Arctangent Series"*, `arXiv:2312.00011v2`, together with the corresponding Lean 4 counterexamples and amended theorems in `namespace Papers.arxiv_2312_00011`.

### 1. Shape-Dependent Exponent Rate in Alzer's Incomplete Gamma Bounds

- **Compiled location**: Section 3, Equations `(23)`–`(24)` (`OwenTjk.tex` lines 334–340).
- **Source statement**: For real shape $a \ge 1$ and $x \ge 0$, Equation `(23)` writes
  $$(1 - e^{-s_{k+1} x})^a \le P(a, x) \le (1 - e^{-x})^a, \qquad 1 - (1 - e^{-x})^a \le Q(a, x) \le 1 - (1 - e^{-s_{k+1} x})^a,$$
  with $s_{k+1} = ((k + 1)!)^{-1/(k+1)}$ in Equation `(24)`.
- **Explanation**: In H. Alzer, *"On some inequalities for the incomplete gamma function"*, *Mathematics of Computation* 66(218), 1997, pp. 771–778 (Theorem 1), the sharp lower-bound rate for a general real shape parameter $a > 1$ is $\beta_a = (\Gamma(a + 1))^{-1/a}$, which specializes to $s_{k+1} = ((k + 1)!)^{-1/(k+1)}$ when $a = k + 1$ ($k \in \mathbb{N}$). Treating $a \ge 1$ and $k \in \mathbb{N}$ as independent parameters does not hold: for $a = 2$, $k = 0$, and $x = 1$, $s_1 = 1$ gives $(1 - e^{-1})^2 = 1 - 2e^{-1} + e^{-2} > 1 - 2e^{-1} = P(2, 1)$.
- **Lean counterexample**: `Papers.arxiv_2312_00011.not_regularizedGamma_alzer_decoupled` ([`GammaSeries.lean`](Papers/arxiv_2312_00011/GammaSeries.lean)).
- **Formalization**: `Papers.arxiv_2312_00011.regularizedGamma_alzer_bounds` and `Papers.arxiv_2312_00011.regularizedUpperGamma_alzer_bounds` for general real $a \ge 1$ with `alzerRate a = (Real.Gamma (a + 1)) ^ (-1 / a)`, and `Papers.arxiv_2312_00011.regularizedGamma_alzer_nat_bounds` and `Papers.arxiv_2312_00011.regularizedUpperGamma_alzer_nat_bounds` for integer shape $a = k + 1$ with `alzerSeq k` ([`GammaSeries.lean`](Papers/arxiv_2312_00011/GammaSeries.lean)).

### 2. Punctured-Axis Boundary Term in the Second Equality of Corollary 2

- **Compiled location**: Section 4, Corollary 2, Equation `(37)` (`OwenTjk.tex` lines 508–526).
- **Source statement**: For $x, y \in \mathbb{R}$ with $x^2 + y^2 > 0$ and $\varrho \in (-1, 1)$, setting $\varrho_x = \frac{(\varrho x - y)\,\mathrm{sgn}(x)}{\sqrt{x^2 - 2\varrho x y + y^2}}$, $\varrho_y = \frac{(\varrho y - x)\,\mathrm{sgn}(y)}{\sqrt{x^2 - 2\varrho x y + y^2}}$, and $q = \frac{x^2 - 2\varrho x y + y^2}{2(1 - \varrho^2)}$, Equation `(37)` states
  $$\Phi_\varrho^2(x, y) = \tfrac{1}{2}(\Phi(x) + \Phi(y)) + \tfrac{\arcsin\varrho_x + \arcsin\varrho_y}{2\pi} - S - \beta = \tfrac{1}{2}(\Phi(x) + \Phi(y)) + \tilde{S} - \beta.$$
- **Explanation**: The hypothesis $x^2 + y^2 > 0$ excludes the origin $(0, 0)$ while permitting points on the punctured coordinate axes ($x = 0, y \ne 0$ or $x \ne 0, y = 0$). The first equality (`corollary2LowerSum`) holds across the entire punctured plane $x^2 + y^2 > 0$ (`bivariateNormalCDF_eq_corollary2LowerSum`). However, the proof on line 525 derives the second equality (`corollary2UpperSum`) by applying Theorem 4 (Eq. `(34)`) to $\Phi_{\varrho_x}^2(x, 0)$ and $\Phi_{\varrho_y}^2(y, 0)$. When $x = 0$ and $y \ne 0$, one has $\varrho_x = -\mathrm{sgn}(y) \in \{-1, 1\}$, which lies outside the open interval $\varrho_x \in (-1, 1)$ required by Theorem 4: in the first equality $\frac{\arcsin\varrho_x}{2\pi} = -\frac{\mathrm{sgn}(y)}{4}$ supplies the axis jump while $|x|\varrho_x^{2k+1} = 0$, whereas in the second equality $|x|\varrho_x^{2k+1} = 0$ annihilates the corresponding terms in $\tilde{S}$ and omits $-\frac{\mathrm{sgn}(y)}{4}$ (and symmetrically $-\frac{\mathrm{sgn}(x)}{4}$ when $y = 0, x \ne 0$). In particular, at $\varrho = 1 / 2$, $x = 0$, $y = 1$ (where $|1 / 2| < 1$ and $0^2 + 1^2 > 0$), $\Phi_{1/2}^2(0, 1)$ equals the second right-hand side of `(37)` minus $1 / 4$.
- **Lean counterexample**: `Papers.arxiv_2312_00011.bivariateNormalCDF_half_zero_one_ne_corollary2UpperSum` ([`MainSeries.lean`](Papers/arxiv_2312_00011/MainSeries.lean)).
- **Formalization**: `Papers.arxiv_2312_00011.bivariateNormalCDF_eq_corollary2UpperSum` (holding under `|ρ| < 1`, `x ≠ 0`, and `y ≠ 0`) and `Papers.arxiv_2312_00011.bivariateNormalCDF_eq_corollary2UpperSum_axis` (holding across all `|ρ| < 1` and `0 < x ^ 2 + y ^ 2` with the explicit punctured-axis terms `if x = 0 then -sgn y / 4 else 0` and `if y = 0 then -sgn x / 4 else 0`, in [`MainSeries.lean`](Papers/arxiv_2312_00011/MainSeries.lean)).

### 3. Nonzero-Slope Condition $r \ne 0$ in Reciprocal-Parameter Series of Theorem 5

- **Compiled location**: Section 4, Theorem 5, Equations `(40c)`–`(40d)` (`OwenTjk.tex` lines 543–558).
- **Source statement**: Theorem 5 states four modified Euler arctangent series `(40a)`–`(40d)` for $T(h, r)$ under $|h| < \infty$ and $|r| < \infty$.
- **Explanation**: Equations `(40a)`–`(40b)` hold for all $h, r \in \mathbb{R}$ (`hasSum_owensT_lowerGamma`, `hasSum_owensT_upperGamma`), whereas `(40c)`–`(40d)` are derived on line 557 from `(40a)`–`(40b)` via Owen's reciprocal-slope identity $T(h, r) + T(r h, 1 / r) = U(h, r)$ (Equation `(15)`) and require $r \ne 0$. Equation `(40c)` explicitly contains $\arctan(1 / r)$, and in `(40d)` (where $1 / r$ cancels algebraically from the prefactor and power ratio), setting $r = 0$ leaves the unscaled series $\sum_{k=0}^\infty \frac{(2k)!!}{(2k + 1)!!}\,Q(k + 1, \frac{1}{2} h^2)$, which diverges for every $h \in \mathbb{R}$ because $\lim_{k \to \infty} Q(k + 1, \frac{1}{2} h^2) = 1$ and $\sum_{k=0}^\infty \frac{(2k)!!}{(2k + 1)!!} = \infty$; meanwhile $U(h, 0) = \frac{1}{4} \ne 0 = T(h, 0)$.
- **Lean counterexamples**: `Papers.arxiv_2312_00011.not_summable_owensT_upperGamma_inv_zero` ([`OwensTSeries.lean`](Papers/arxiv_2312_00011/OwensTSeries.lean)) and `Papers.arxiv_2312_00011.owensT_zero_right_ne_shift_sub_upperGamma_inv_tsum` ([`MainSeries.lean`](Papers/arxiv_2312_00011/MainSeries.lean)).
- **Formalization**: `Papers.arxiv_2312_00011.hasSum_owensT_lowerGamma_inv`, `Papers.arxiv_2312_00011.owensT_eq_shift_sub_arctan_inv_add_lowerGamma_tsum`, `Papers.arxiv_2312_00011.hasSum_owensT_upperGamma_inv`, and `Papers.arxiv_2312_00011.owensT_eq_shift_sub_upperGamma_tsum` under `r ≠ 0` ([`OwensTSeries.lean`](Papers/arxiv_2312_00011/OwensTSeries.lean)), together with the corresponding truncation bounds under `r ≠ 0` ([`MainSeries.lean`](Papers/arxiv_2312_00011/MainSeries.lean)).

### 4. Nonzero-Threshold Condition $h \ne 0$ for Strict Increase of $\{S_k\}$ in Recursion 2

- **Compiled location**: Section 5, `OwenTjk.tex` line 577 (following Recursion 1 and Recursion 2).
- **Source statement**: Line 577 states for both recursions: *"The sequence $\{S_k\}$ is strictly increasing if $r \ne 0$."*
- **Explanation**: In Recursion 1, $S_k = S_{k-1} + a_k d_k$ with $d_k = Q(k + 1, q) \ge e^{-q} > 0$, so $\{S_k\}$ is strictly increasing for all $h \in \mathbb{R}$ whenever $r \ne 0$ (`strictMono_recursion1S`). In Recursion 2, $S_k = S_{k-1} + a_k (1 - d_k)$ with $1 - d_k = P(k + 1, q)$; when $h = 0$ and $r \ne 0$ (for example $(h, r) = (0, 1)$), $q = 0$, $d_k = 1$, and $S_k = 0$ for every $k \in \mathbb{N}$, so $\{S_k\}$ is constant rather than strictly increasing (the stopping test $S_k \le S_{k-1}$ in Recursion 2 nonetheless halts at $k = 1$ with the exact value $T(0, r) = 0$).
- **Lean counterexample**: `Papers.arxiv_2312_00011.not_strictMono_recursion2S_zero_one` ([`Recursion.lean`](Papers/arxiv_2312_00011/Recursion.lean)).
- **Formalization**: `Papers.arxiv_2312_00011.strictMono_recursion2S` and `Papers.arxiv_2312_00011.strictMono_recursion2SMod` under `h ≠ 0` and `r ≠ 0`, alongside unconditional stopping accuracy `Papers.arxiv_2312_00011.abs_arctan_sub_sgn_mul_recursion2S_stop_sub_owensT_lt` for all $h, r \in \mathbb{R}$ ([`Recursion.lean`](Papers/arxiv_2312_00011/Recursion.lean)).

### 5. Convergence Domain $|r| \le 1$ of the Fayed–Atiya Upper Incomplete Gamma Series

- **Compiled location**: Section 7, unnumbered display on lines 912–914 (`OwenTjk.tex` lines 911–915).
- **Source statement**: Invoking $e^{-x} I_n(x) = P(n + 1, x)$, the Taylor series of the arctangent function, and Equation `(7)`, line 913 writes
  $$T(h, r) = \tfrac{\arctan r}{2\pi} - \tfrac{1}{2\pi}\sum_{k=0}^\infty \tfrac{(-1)^k r^{2k+1}}{2k+1}\,P(k + 1, \tfrac{1}{2} h^2) = \tfrac{1}{2\pi}\sum_{k=0}^\infty \tfrac{(-1)^k r^{2k+1}}{2k+1}\,Q(k + 1, \tfrac{1}{2} h^2)$$
  without recording the convergence restriction $|r| \le 1$ on the second equality.
- **Explanation**: Because $P(k + 1, \frac{1}{2} h^2)$ decays super-exponentially in $k$, the first series converges absolutely for all $h, r \in \mathbb{R}$ (`summable_owensT_fayed_lower`, `hasSum_owensT_fayed_lower`). Rewriting it into the second series via $Q(k + 1, \frac{1}{2} h^2) = 1 - P(k + 1, \frac{1}{2} h^2)$ substitutes the Maclaurin series $\arctan r = \sum_{k=0}^\infty \frac{(-1)^k r^{2k+1}}{2k+1}$, which converges only for $|r| \le 1$ (absolutely on $|r| < 1$ and conditionally via ordered partial sums at $r = \pm 1$). For $|r| > 1$ and any $h \in \mathbb{R}$, since $\lim_{k \to \infty} Q(k + 1, \frac{1}{2} h^2) = 1$ and $|r|^{2k+1} / (2k + 1) \to \infty$, the general term does not tend to zero and the ordered partial sums fail to converge to any finite real limit (in particular, not to $T(h, r)$).
- **Lean counterexamples**: `Papers.arxiv_2312_00011.not_tendsto_owensT_fayed_upper_term_zero`, `Papers.arxiv_2312_00011.not_exists_tendsto_owensT_fayed_upper_partialSum`, `Papers.arxiv_2312_00011.not_tendsto_owensT_fayed_upper`, and `Papers.arxiv_2312_00011.not_summable_owensT_fayed_upper` ([`FayedSeries.lean`](Papers/arxiv_2312_00011/FayedSeries.lean)).
- **Formalization**: `Papers.arxiv_2312_00011.hasSum_owensT_fayed_upper` under `|a| < 1` and `Papers.arxiv_2312_00011.tendsto_owensT_fayed_upper` under `|a| ≤ 1` ([`FayedSeries.lean`](Papers/arxiv_2312_00011/FayedSeries.lean)).

## Source & Attribution

- **Title**: *The Bivariate Normal Integral via Owen's T Function as a Modified Euler's Arctangent Series*
- **Author**: Janez Komelj
- **Copyright**: Copyright © 2025 Janez Komelj (retained from the original work under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2312.00011 (`arXiv:2312.00011v2`); published in *American Journal of Computational Mathematics*, 2023, Vol. 13, No. 4, pp. 476–504, DOI https://doi.org/10.4236/ajcm.2023.134026
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original work is licensed without warranties of any kind, as set forth in Section 5 of the Creative Commons Attribution 4.0 International Public License (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2312_00011/` and `Papers/arxiv-2312.00011/*.lean`) and accompanying documentation (`README.md`) are an AI-generated Lean 4 formalization adapted from `arXiv:2312.00011v2`, translating and formalizing its mathematical definitions, theorem statements, and proofs in Lean 4. No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope

- **Mathematical coverage**: Covers Sections 1–7 and equations `(1)`–`(42)` of `arXiv:2312.00011v2`, including:
  - the bivariate standard normal probability measure, cumulative distribution function $\Phi_\varrho^2(x, y)$, density $\varphi_\varrho^2(x, y)$, upper-tail function $L(x, y, \varrho)$, Plackett's PDE $\partial \Phi_\varrho^2(x, y) / \partial \varrho = \varphi_\varrho^2(x, y)$, and two-term reductions to $\Phi_{\varrho_x}^2(x, 0) + \Phi_{\varrho_y}^2(y, 0) - \beta(x, y)$ and Owen's $T$ function;
  - the classical, zero-threshold, and dual-correlation accelerated tetrachoric Hermite series;
  - Lemma 1 (Euler's arctangent series, parametric majorants, and remainder bounds), Alzer's exponential bounds, Mitrinović's exponential remainder inequalities, and Theorem 2 (termwise Gaussian integration of even and odd power series, plus half-integer and integer incomplete-gamma forward recurrences);
  - Theorems 3, 4, and 5 and Corollaries 1 and 2 (lower and upper regularized incomplete gamma modified Euler arctangent series for $\Phi_\varrho^2(h, 0)$, $\Phi(h)$, $\Phi_\varrho^2(x, y)$, and $T(h, r)$, truncation decompositions, sharp remainder bounds, and reciprocal-parameter transformations);
  - Section 5 iterative evaluation algorithms (Recursion 1, Recursion 2, and modified Recursion 2), exact loop invariants, unconditional $\varepsilon$-stopping guarantees, two-sided bracketing approximations $\tilde{\Phi}_\varrho^2(h, 0)$ and $\hat{\Phi}_\varrho^2(h, 0)$, Chen–Rubin gamma-median bounds $\nu_k \in (k + 2/3, k + 1)$, Gautschi's inequality, and explicit two-sided eventual asymptotic convergence rates;
  - Section 6 analytical thresholds and identities (underflow threshold $h_{\max}(\eta, r)$, near-singular density limits as $\varrho \to \pm 1$, the $\varrho^*$ and $\hat{\varrho}$ rotated-quadrant decompositions and unified rotated-quadrant identity Eq. `(41)`, and the exact $r = \pm 1$ benchmark reductions at $\varrho = \pm\sqrt{2}/2, h = 2.1$), and Section 7 series comparisons (Fayed–Atiya incomplete gamma series and the arcsine–arctangent series Eq. `(42)`).
- **Non-theorem numerical material**: Empirical double-precision and arbitrary-precision (`Rmpfr` / MPFR) CPU runtime measurements, iteration-count plots, and accuracy-comparison tables against CRAN `R` packages (`VGAM`, `pbv`, `mvtnorm`, `OwenQ`) in Section 6 (Figure 1 and Tables 1–6) are numerical experiments rather than mathematical theorems and are not formalized as Lean declarations.
- **Statement discrepancies**: Five boundary and parameter-indexing discrepancies identified in `arXiv:2312.00011v2` are documented with counterexamples and amended statements in `## Formalization Notes`.

## Canonical Shared Carriers

The formalization states its definitions and theorems directly on shared upstream types and functions:

- Univariate Gaussian measure, density, CDF, and Owen's $T$ function: `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.gaussianPDFReal`, `ProbabilityTheory.cdf`, and `Real.owensT`
- Regularized lower and upper incomplete gamma functions and quantiles: `TauCeti.regularizedGamma`, `TauCeti.lowerIncompleteGamma`, `Real.regularizedUpperGamma`, `Real.upperIncompleteGamma`, `TauCeti.inverseRegularizedGamma`, `ProbabilityTheory.gammaMeasure`, and `MeasureTheory.Measure.quantile`
- Probabilists' Hermite polynomials and Mehler's kernel: `Polynomial.hermite` and `Real.hasSum_hermite_bilinear`
- Double factorials and half-integer binomial coefficients: `Nat.doubleFactorial`, `Int.doubleFactorial`, and `Real.centralBinomHalf`

## Module Structure

- [`Papers/arxiv_2312_00011/`](Papers/arxiv_2312_00011/) — Umbrella module re-exporting all nine leaf modules.
- [`EulerArctan.lean`](Papers/arxiv_2312_00011/EulerArctan.lean) — Double-factorial identities, Wallis–Gautschi bounds, Euler's arctangent series and parametric majorants (Lemma 1, Eqs. `(19)`–`(22)`), integer-indexed remainder bounds via `Int.doubleFactorial`, and the arcsine–arctangent series (Eq. `(42)`).
- [`BivariateNormalBase.lean`](Papers/arxiv_2312_00011/BivariateNormalBase.lean) — Bivariate standard normal law, CDF $\Phi_\varrho^2(x, y)$, PDF $\varphi_\varrho^2(x, y)$, upper tail $L(x, y, \varrho)$, correlation–slope bijection $r = \varrho / \sqrt{1 - \varrho^2}$, auxiliary correlation/slope parameters, extended Owen's $T$, conditioning, symmetry, and mixed partial derivatives (Section 1 Eqs. `(1)`–`(6)`, Section 2 Eqs. `(12)`–`(17)`).
- [`BivariateNormal.lean`](Papers/arxiv_2312_00011/BivariateNormal.lean) — Owen's $T$ representation of $\Phi_\varrho^2(h, 0)$, Sheppard's quadrant probability, reciprocal-slope and dual-correlation equations, Plackett's PDE and correlation-integral representations, and two-term reductions of $\Phi_\varrho^2(x, y)$ (Section 1 Eq. `(4)`, Section 2 Eqs. `(10)`–`(17)`).
- [`GammaSeries.lean`](Papers/arxiv_2312_00011/GammaSeries.lean) — Alzer's exponential bounds (Eqs. `(23)`–`(24)`), Mitrinović's exponential remainder inequalities (Eq. `(25)`), and Theorem 2 Gaussian integration of even and odd power series plus half-integer and integer incomplete-gamma recurrences (Eqs. `(26)`–`(28)`).
- [`FayedSeries.lean`](Papers/arxiv_2312_00011/FayedSeries.lean) — Owen's classical alternating series (Eq. `(7)`) and the Fayed–Atiya lower and upper regularized gamma series, conditional partial-sum convergence on $|a| \le 1$, and partial-sum / unconditional divergence for $|a| > 1$ (Section 7).
- [`OwensTSeries.lean`](Papers/arxiv_2312_00011/OwensTSeries.lean) — Theorem 5 modified Euler arctangent series for Owen's $T$ function (Eqs. `(40a)`–`(40d)`), truncation decompositions, remainder bounds, $r^{2n+4}$ reciprocal-slope scaling, and Euler majorants.
- [`MainSeries.lean`](Papers/arxiv_2312_00011/MainSeries.lean) — Theorems 3 and 4 lower and upper regularized gamma series and truncation bounds for $\Phi_\varrho^2(h, 0)$ (Eqs. `(29)`–`(32)`, `(34)`–`(36)`), Corollary 1 univariate normal CDF series (Eq. `(33)`), Corollary 2 two-argument expansions (Eq. `(37)`), and transformed reciprocal-parameter truncations (Eqs. `(38)`–`(39)`).
- [`Tetrachoric.lean`](Papers/arxiv_2312_00011/Tetrachoric.lean) — Classical, zero-threshold, and dual-correlation accelerated tetrachoric Hermite series (Eqs. `(8)`, `(9)`, `(18)`), Gaussian tail bounds on $|T(h, r)|$, $\varrho^*$/$\hat{\varrho}$ and unified rotated-quadrant decompositions (Eq. `(41)`), and exact $r = \pm 1$ benchmark reductions (Section 6).
- [`Recursion.lean`](Papers/arxiv_2312_00011/Recursion.lean) — Recursion 1, Recursion 2, and modified Recursion 2 loop invariants, positivity, monotonicity, and $\varepsilon$-stopping guarantees, bracketing approximations $\tilde{\Phi}_\varrho^2(h, 0)$ and $\hat{\Phi}_\varrho^2(h, 0)$, Chen–Rubin gamma-median bounds, Gautschi's inequality, asymptotic convergence rates, underflow threshold $h_{\max}$, and near-singular density limits (Sections 5–6).
