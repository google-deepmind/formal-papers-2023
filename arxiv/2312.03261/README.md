# Series Expansions for the Riemann Zeta Function (`arXiv:2312.03261v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Alexey Kuznetsov, *Series expansions for the Riemann zeta function*
(`arXiv:2312.03261v2`, December 2023).

All theorems, propositions, corollaries, examples, and counterexamples are proved completely under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no custom axioms or
megatheorems.

## Scope & Main Results

Every mathematical result in `main.tex` (`arXiv:2312.03261v2`) is
formalized on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (`riemannZeta`,
`completedRiemannZeta`, `hardyZ`, `Complex.Gamma`, `HasMellin`, `mellin`,
`ProbabilityTheory.gaussianReal`, `AnalyticOnNhd`, `TendstoUniformlyOn`,
`Complex.tricomiIncompleteGamma`, `Real.upperIncompleteGamma`, `Complex.hypergeometric1F2`,
`Complex.meijerGKernel`, `Complex.meijerG`):

| Source item (`main.tex`) | Lean declarations (`namespace Papers.arxiv_2312_03261`) |
| --- | --- |
| **Theorem 1(i)** (`main.tex:229-236`) | `theorem_1_part_i_log`, `theorem_1_part_i_slitPlane`, `theorem_1_part_i` (`Kernel.lean`) |
| **Theorem 1(ii)** (`main.tex:237-244`) | `theorem_1_part_ii_log`, `theorem_1_part_ii`, `theorem_1_part_ii_of_neg_pi_div_two_le`, `theorem_1_part_ii_zeta_log`, `theorem_1_part_ii_zeta`, `tendstoUniformlyOn_mellinKernelLog_compact`, `tendstoUniformlyOn_mellinKernelLog_one_sub_compact` (`Kernel.lean`) |
| **Proposition 1** (`main.tex:350-360`) | `proposition_1_log`, `proposition_1_slitPlane`, `proposition_1_ofReal`, `proposition_1_exists_log`, `proposition_1_exists`, `proposition_1_exists_of_neg_pi_le` (`Proposition1.lean`) |
| **Example 1** & **Eq. (3) Paris–Cang** (`main.tex:193-195, 402-421`) | `isKuznetsovKernel_inv`, `mellinKernelLog_inv`, `mellinKernel_inv`, `example_1_expansion`, `example_1_expansion_zeta`, `example_1_expansion_one`, `paris_cang_formula` (`Examples12.lean`) |
| **Example 2** (`main.tex:424-435`) | `isKuznetsovKernel_gauss`, `prop1KernelLog_gauss`, `prop1Kernel_gauss`, `example_2_lognormal_density_integral`, `example_2_mellinKernelLog_eq_gaussianReal`, `example_2_mellinKernel_eq_expectation`, `example_2_expansion_log`, `example_2_expansion_expectation` (`Examples12.lean`) |
| **Example 3** & **Corollary 1** (`main.tex:460-490`) | `isKuznetsovKernel_cosecHalf`, `mellinKernelLog_cosecHalf`, `mellinKernelLog_cosecHalf_eq_regularized`, `mellinKernel_cosecHalf`, `mellinKernel_cosecHalf_eq_regularized`, `corollary_1_log`, `corollary_1_zeta_log`, `corollary_1`, `corollary_1_zeta` (`Example3.lean`) |
| **Example 4** (rational $r = p/q$ double series, `main.tex:494-531`) | `isKuznetsovKernel_ratCosec` (`Example3.lean`), `example_4_seriesLog_eq`, `example_4_mellinKernelLog_eq`, `example_4_mellinKernel_eq` (`Example4.lean`) |
| **Example 4** ($r = 1/4$ hypergeometric formula, `main.tex:532-540`) | `ratCosec_quarter_seriesLog_eq_hypergeom`, `ratCosec_quarter_series_eq_hypergeom` (`HypergeometricSeries.lean`), `example_4_quarter_mellinKernelLog_eq`, `example_4_quarter_mellinKernel_eq` (`Example4Quarter.lean`) |
| **Example 5** (Gamma-ratio kernel, Meijer $G$ formula & $n=1, \alpha_1=1, m=0$ reduction, `main.tex:554-586`) | `exists_norm_gammaRatioKernel_le_exp_of_gt`, `exists_norm_gammaRatioKernel_le_exp_exact`, `meijerGLogAt_log_eq_meijerG`, `mellinBarnes_gammaRatioKernel_eq_half_mul_meijerGLogAt`, `mellinBarnes_gammaRatioKernel_eq_half_mul_meijerG` (`MeijerG.lean`), `isKuznetsovKernel_gammaRatioKernel_of_gt`, `isKuznetsovKernel_gammaRatioKernel_exact`, `mellinKernelLog_gammaRatioKernel_eq`, `mellinKernel_gammaRatioKernel_eq`, `example_5_expansion_log`, `example_5_expansion_log_exact`, `gammaRatioKernel_one_zero_eq_cosec`, `half_mul_meijerGLogAt_one_zero_eq_incompleteGamma` (`Example5.lean`) |

Because several applications use sectors $|\arg(x)| < \frac{\pi}{2} - b$ wider than $(-\pi, \pi)$
(for instance $|\arg(\tau)| < 3\pi/2$ in Corollary 1 and $|\arg(x)| < \pi/2 + 2\pi r$ in
Example 4), the formalization establishes every multi-sheet result both on the universal
logarithmic covering ($x = e^u$, $|\mathrm{Im}(u)| < \frac{\pi}{2} - b$) and in principal-branch
coordinates on `Complex.slitPlane`.

Five repairable mathematical discrepancies in `arXiv:2312.03261v2`—open-strip uniform convergence
in Theorem 1(ii), the convergence strip of Oberhettinger 5.26 in Example 3, the restriction
$0 < r < 2$ in Example 4, the Stirling boundary exponent $b = \pi(m - n)$ in Example 5, and the
prefactor and swapped $0$/$1$ entries in the printed Example 5 Meijer $G$-function formula—are
formally shown not to hold as stated via counterexample and proved in amended form; see
`## Formalization Notes`.

## Module Map

* `Papers/arxiv_2312_03261/`: Umbrella re-exporting all 12 submodules.
* `Papers/arxiv-2312.03261/ContourAndGamma.lean`: Stirling vertical-strip estimates for $\Gamma$,
  Phragmén–Lindelöf decay of `completedRiemannZeta`, and Mellin–Barnes contour shift lemmas.
* `Papers/arxiv-2312.03261/IncompleteGamma/Basic.lean`: Complex and logarithmic-sheet upper
  incomplete gamma functions $\Gamma(s, x)$ and $Q(s, x)$, joint analyticity, and recurrences.
* `Papers/arxiv-2312.03261/IncompleteGamma/BoundsAndMellin.lean`: Closed right-half-plane bounds,
  Gradshteyn–Ryzhik 6.455.1, repaired Oberhettinger 5.26, and divergence counterexample.
* `Papers/arxiv-2312.03261/Kernel.lean`: `IsKuznetsovKernel`, inverse Mellin kernel `h(s, x)`,
  and Theorem 1(i)–(ii) with compact-subset uniform convergence.
* `Papers/arxiv-2312.03261/Proposition1.lean`: Proposition 1 Mellin-convolution representation.
* `Papers/arxiv-2312.03261/Examples12.lean`: Example 1, the Paris–Cang critical-line formula (3),
  and Example 2 (Gaussian / lognormal expectation).
* `Papers/arxiv-2312.03261/HypergeometricSeries.lean`: Rational cosecant kernel bounds and
  $r = 1/4$ reduction to canonical `Complex.hypergeometric1F2`.
* `Papers/arxiv-2312.03261/Example3.lean`: Example 3, Corollary 1, rational cosecant kernel
  admissibility for $0 < r < 2$, and counterexamples at $r = 2$ and on the open strip.
* `Papers/arxiv-2312.03261/Example4.lean`: General rational $r = p/q$ residue double-series
  representation for $h(s, x)$.
* `Papers/arxiv-2312.03261/Example4Quarter.lean`: Closed-form $r = 1/4$ trigonometric and
  `Complex.hypergeometric1F2` identity.
* `Papers/arxiv-2312.03261/MeijerG.lean`: Logarithmic-sheet extension `meijerGLogAt` of canonical
  `Complex.meijerGKernel`/`Complex.meijerG`, Example 5 Gamma-ratio kernel, sharp Stirling growth,
  and repaired Meijer $G$ identity.
* `Papers/arxiv-2312.03261/Example5.lean`: Example 5 Theorem 1 bridge, reduction to Example 3 at
  $n = 1, \alpha_1 = 1, m = 0$, and counterexamples to the printed Meijer $G$ formula.

## Formalization Notes

This file records mathematical discrepancies found in the compiled LaTeX source
(`main.tex`, `arXiv:2312.03261v2`) of Alexey Kuznetsov,
*Series expansions for the Riemann zeta function*, together with formal counterexamples and
amended statements proved under standard Lean axioms in `Papers/arxiv-2312.03261/`.

### 1. Theorem 1(ii) — Open-Strip vs. Compact-Subset Uniform Convergence

* **Location**: `main.tex:244` (Theorem 1(ii), `arXiv:2312.03261v2`).
* **Source statement**: Both infinite series in Equation (6) "converge absolutely and uniformly in
  the strip $1 - a < \mathrm{Re}(s) < a$."
* **Note**: For fixed $\tau$, the series do not converge uniformly across the entire open
  strip $1 - a < \mathrm{Re}(s) < a$ because the decay exponent of the summands degenerates as
  $\mathrm{Re}(s)$ approaches the strip boundary. Specifically, for Example 3
  ($g(z) = (\pi/2)/\sin(\pi z / 2)$, $a = 2$, $b = -\pi$) at $\tau = 1$ ($u = 0$), the partial
  sums of $\sum_{n \ge 1} h(1 - s, \pi n^2)$ diverge like the harmonic series as $s \to 2^-$
  along the real axis, ruling out global uniform convergence on $-1 < \mathrm{Re}(s) < 2$.
* **Counterexample**:
  `Papers.arxiv_2312_03261.not_tendstoUniformlyOn_cosecHalf_openStrip`
  (`Papers/arxiv-2312.03261/Example3.lean`).
* **Formalization**: Uniform convergence holds on every compact subset $K \subset \{s \in \mathbb{C}:
  1 - a < \mathrm{Re}(s) < a\}$, proved in
  `Papers.arxiv_2312_03261.tendstoUniformlyOn_mellinKernelLog_compact` and
  `Papers.arxiv_2312_03261.tendstoUniformlyOn_mellinKernelLog_one_sub_compact`
  (`Papers/arxiv-2312.03261/Kernel.lean`).
  (As a separate minor typographical slip inside the proof of Theorem 1 at `main.tex:316` and
  `main.tex:323`, the second boundary term is printed as $-\tau^{(1-s)/2} g(1-s)$ whereas the
  theorem statement at `main.tex:242` and the residue identity at `main.tex:307` correctly have
  $-\tau^{(s-1)/2} g(1-s)$.)

### 2. Example 3 — Convergence Strip of Oberhettinger 5.26

* **Location**: `main.tex:469-470` (Example 3, `arXiv:2312.03261v2`).
* **Source statement**:
  $$\int_0^{\infty} e^x \Gamma(\nu, x) x^{z-1}\,dx = \frac{\pi \Gamma(z)}{\Gamma(1-\nu)\sin(\pi(\nu+z))}, \qquad 0 < \mathrm{Re}(z) < 1 - \mathrm{Re}(\nu).$$
* **Note**: As $x \to 0^+$ with $\mathrm{Re}(\nu) < 0$, $\Gamma(\nu, x)$ behaves like
  $-x^{\nu}/\nu$, so $e^x \Gamma(\nu, x) x^{z-1}$ is not integrable near $0$ unless
  $\mathrm{Re}(z) > -\mathrm{Re}(\nu)$. At $\nu = -1$ and $z = 1/2$, the printed strip condition
  $0 < 1/2 < 2$ holds, yet the Mellin integral diverges.
* **Counterexample**:
  `Papers.arxiv_2312_03261.not_mellinConvergent_exp_mul_upperIncompleteGamma_neg_one_half`
  (`Papers/arxiv-2312.03261/IncompleteGamma/BoundsAndMellin.lean`).
* **Formalization**: The identity holds on the sharp strip
  $\max(0, -\mathrm{Re}(\nu)) < \mathrm{Re}(z) < 1 - \mathrm{Re}(\nu)$, proved in
  `Papers.arxiv_2312_03261.hasMellin_exp_mul_upperIncompleteGamma` and
  `Papers.arxiv_2312_03261.mellin_exp_mul_upperIncompleteGamma`
  (`Papers/arxiv-2312.03261/IncompleteGamma/BoundsAndMellin.lean`), which suffices for the
  identification of $h(s, x)$ in Example 3 and Corollary 1.

### 3. Example 4 — Upper Bound $r < 2$ for the Rational Cosecant Kernel

* **Location**: `main.tex:497-501` (Example 4, `arXiv:2312.03261v2`).
* **Source statement**: For any positive rational number $r = p/q$, $g(z) = \pi r / \sin(\pi r z)$
  "satisfies the conditions of Theorem 1 with $b = -2\pi r$ and $a = 1/r$."
* **Note**: Theorem 1 requires $a > 1/2$, so $a = 1/r > 1/2$ holds if and only if
  $0 < r < 2$. At $r = 2$, $g(z) = 2\pi / \sin(2\pi z)$ has poles at $z = \pm 1/2$ and cannot be
  analytic on any punctured strip $0 < |\mathrm{Re}(z)| < a$ with $a > 1/2$.
* **Counterexample**:
  `Papers.arxiv_2312_03261.not_isKuznetsovKernel_ratCosec_two`
  (`Papers/arxiv-2312.03261/Example3.lean`).
* **Formalization**: `g(z) = \pi r / \sin(\pi r z)` satisfies `IsKuznetsovKernel (1 / r) (-2 * π * r)`
  for every $0 < r < 2$, proved in
  `Papers.arxiv_2312_03261.isKuznetsovKernel_ratCosec`
  (`Papers/arxiv-2312.03261/Example3.lean`), and the Example 4 double-series representation is
  proved for all $r = p/q$ with $0 < r < 2$ in
  `Papers.arxiv_2312_03261.example_4_mellinKernelLog_eq` and
  `Papers.arxiv_2312_03261.example_4_mellinKernel_eq`
  (`Papers/arxiv-2312.03261/Example4.lean`).

### 4. Example 5 — Boundary Growth Exponent $b = \pi(m - n)$ of the Gamma-Ratio Kernel

* **Location**: `main.tex:566-569` (Example 5, `arXiv:2312.03261v2`).
* **Source statement**: For $n \ge m$, $\mathrm{Re}(\beta_j) > 0$, and $\mathrm{Re}(\alpha_j) > 1/4$,
  the Gamma-ratio kernel $g(z)$ satisfies Theorem 1 with
  $a = 2 \min_j \mathrm{Re}(\alpha_j)$ and $b = \pi(m - n)$.
* **Note**: By Stirling's formula, as $|\mathrm{Im}(z)| \to \infty$ in the strip,
  $|g(z)|$ grows like $|\mathrm{Im}(z)|^{P} e^{\pi(m - n)|\mathrm{Im}(z)|/2}$ where
  $P = 2 \sum_{j=1}^n \mathrm{Re}(\alpha_j) - 2 \sum_{j=1}^m \mathrm{Re}(\beta_j) + m - n - 1$.
  Whenever $P > 0$, the strict exponential bound $|g(z)| < C e^{b|\mathrm{Im}(z)|/2}$ fails at the
  boundary value $b = \pi(m - n)$. In particular, for $n = 1$, $m = 0$, $\alpha_1 = 2$ (where
  $P = 2 > 0$), no constant $C > 0$ satisfies $|g(z)| < C e^{-\pi |\mathrm{Im}(z)|/2}$ on
  $|\mathrm{Re}(z)| < 4$, $|\mathrm{Im}(z)| > 1$.
* **Counterexample**:
  `Papers.arxiv_2312_03261.not_gammaRatioKernel_bound_at_alpha_two`
  (`Papers/arxiv-2312.03261/MeijerG.lean`).
* **Formalization**: The growth bound holds for every $b' > \pi(m - n)$ unconditionally (preserving the
  open sector $|\arg(\tau)| < \pi/2 - \pi(m - n)$ in Theorem 1(ii)), and holds at the exact
  boundary $b = \pi(m - n)$ whenever $P \le 0$. Proved in
  `Papers.arxiv_2312_03261.exists_norm_gammaRatioKernel_le_exp_of_gt`,
  `Papers.arxiv_2312_03261.exists_norm_gammaRatioKernel_le_exp_exact`
  (`Papers/arxiv-2312.03261/MeijerG.lean`),
  `Papers.arxiv_2312_03261.isKuznetsovKernel_gammaRatioKernel_of_gt`,
  `Papers.arxiv_2312_03261.isKuznetsovKernel_gammaRatioKernel_exact`,
  `Papers.arxiv_2312_03261.example_5_expansion_log`, and
  `Papers.arxiv_2312_03261.example_5_expansion_log_exact`
  (`Papers/arxiv-2312.03261/Example5.lean`).

### 5. Example 5 — Prefactor and Parameter Vectors in the Meijer $G$-Function Identity

* **Location**: `main.tex:571-583` (Example 5, `arXiv:2312.03261v2`).
* **Source statement**:
  $$h(s, x) = A \cdot G_{p, q}^{n+2, n}\!\left(\begin{matrix} \mathbf{a} - s/2 \\ 0,\, \mathbf{b} - s/2 \end{matrix} \;\middle|\; x\right)$$
  with $p = m + n + 1$, $q = m + n + 2$,
  $\mathbf{a} = [1-\alpha_1, \dots, 1-\alpha_n, \beta_1, \dots, \beta_m, 0]$, and
  $\mathbf{b} = [1, \alpha_1, \dots, \alpha_n, 1-\beta_1, \dots, 1-\beta_m]$.
* **Note**: Because $(2w - s)^{-1} = \frac{1}{2} \frac{\Gamma(w - s/2)}{\Gamma(1 + w - s/2)}$,
  the Meijer $G$ integrand requires both (i) a prefactor of $A / 2$ rather than $A$, and (ii)
  swapping the $0$ and $1$ entries between $\mathbf{a}$ and $\mathbf{b}$, so that the corrected
  vectors are
  $\mathbf{a}_{\mathrm{corr}} = [1-\alpha_1, \dots, 1-\alpha_n, \beta_1, \dots, \beta_m, 1]$ and
  $\mathbf{b}_{\mathrm{corr}} = [0, \alpha_1, \dots, \alpha_n, 1-\beta_1, \dots, 1-\beta_m]$.
  At the paper's own specialization $n = 1, \alpha_1 = 1, m = 0$ and $s = 0$, the printed formula
  and each half-repaired variant disagree with the Example 3 kernel
  $\frac{1}{2} e^x \Gamma(0, x)$.
* **Counterexamples**:
  * `Papers.arxiv_2312_03261.meijerGPrinted_ne_true_at_one_zero` and
    `Papers.arxiv_2312_03261.meijerGPrinted_ne_true_at_one_zero_meijerG` (printed formula fails),
  * `Papers.arxiv_2312_03261.meijerG_unhalved_ne_true_at_one_zero` and
    `Papers.arxiv_2312_03261.meijerG_unhalved_ne_true_at_one_zero_meijerG` (missing $1/2$ fails
    even with corrected vectors),
  * `Papers.arxiv_2312_03261.meijerG_swapped_ab_ne_true_at_one_zero` and
    `Papers.arxiv_2312_03261.meijerG_swapped_ab_ne_true_at_one_zero_meijerG` (swapped $0$/$1$
    fails even with prefactor $A/2$),
  all in `Papers/arxiv-2312.03261/Example5.lean`.
* **Formalization**: The corrected identity
  $$h(s, x) = \frac{A}{2} G_{n+m+1,\, n+m+2}^{n+2,\, n}\!\left(\begin{matrix} \mathbf{a}_{\mathrm{corr}} - s/2 \\ 0,\, \mathbf{b}_{\mathrm{corr}} - s/2 \end{matrix} \;\middle|\; x\right)$$
  is proved in `Papers.arxiv_2312_03261.mellinBarnes_gammaRatioKernel_eq_half_mul_meijerGLogAt`,
  `Papers.arxiv_2312_03261.mellinBarnes_gammaRatioKernel_eq_half_mul_meijerG`
  (`Papers/arxiv-2312.03261/MeijerG.lean`),
  `Papers.arxiv_2312_03261.mellinKernelLog_gammaRatioKernel_eq`,
  `Papers.arxiv_2312_03261.mellinKernel_gammaRatioKernel_eq`, and the reduction at
  $n = 1, \alpha_1 = 1, m = 0$ to Example 3 in
  `Papers.arxiv_2312_03261.half_mul_meijerGLogAt_one_zero_eq_incompleteGamma`
  (`Papers/arxiv-2312.03261/Example5.lean`).

## Source & Attribution

- **Title**: *Series expansions for the Riemann zeta function*
- **Author(s)**: Alexey Kuznetsov
- **Copyright**: Copyright © 2023 Alexey Kuznetsov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.03261 (`arXiv:2312.03261v2`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
