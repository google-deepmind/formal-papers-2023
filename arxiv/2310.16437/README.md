# Non-isotropic Persistent Homology: Leveraging the Metric Dependency of PH

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical inaccuracies identified in the compiled source of Vincent P. Grande and Michael T. Schaub, *Non-isotropic Persistent Homology: Leveraging the Metric Dependency of PH* (`arXiv:2310.16437v1`, `NIPHmainarxiv.tex`), together with the compiling Lean 4 counterexamples and adjusted formulations formalized in `Papers/arxiv_2310_16437/`.

### 1. Outlier Distance $d_\mu$ and Kernel Density Weight $\mu_\delta$ (Section 3.3, Definition 3.6)

- **Source statement (`NIPHmainarxiv.tex`, lines 531–541)**: Definition 3.6 defines, for a finite point cloud $X \subset \mathbb{R}^d$ and positive weight function $\mu : X \to \mathbb{R}_{>0}$,
  $$d_\mu(x, y) = \frac{2 d(x, y)}{\mu(x) + \mu(y)},$$
  calling $d_\mu$ a metric. Immediately afterward, for $f_\delta(x) = \sum_{y \neq x, y \in X} \exp(-d(x, y)^2 / \delta)$ and $\mu_\delta(x) = f_\delta(x) |X| / \sum_{y \in X} f_\delta(y)$ ($\delta > 0$), the text states that $\delta \to 0$ returns the original metric whereas increasing $\delta$ increases outlier distances.
- **Note**:
  1. $d_\mu$ is symmetric, nonnegative, and satisfies $d_\mu(x, y) = 0 \iff x = y$, but it is **not** a metric in general: for three collinear points $x_0 = 0, x_1 = 1, x_2 = 2$ in $\mathbb{R}$, any weight with $\mu(x_0) = \mu(x_2) < \mu(x_1)$ violates the triangle inequality $d_\mu(x_0, x_2) \le d_\mu(x_0, x_1) + d_\mu(x_1, x_2)$. In particular, for the paper's Gaussian kernel weight $\mu_\delta$ on $\{0, 1, 2\}$, symmetry and $\exp(-1/\delta) > \exp(-4/\delta)$ give $\mu_\delta(x_0) = \mu_\delta(x_2) < 1 < \mu_\delta(x_1)$, so $d_{\mu_\delta}$ fails the triangle inequality for **every** $\delta > 0$.
  2. The $\delta$-asymptotics are reversed: as $\delta \to +\infty$, $\exp(-d(x, y)^2/\delta) \to 1$ for all $x \neq y$, so $\mu_\delta(x) \to 1$ and $d_{\mu_\delta} \to d$; conversely, as $\delta \to 0^+$ on $\{0, 1, 2\}$, $\mu_\delta(x_1) \to 3/2 \neq 1$ and $\mu_\delta(x_0) = \mu_\delta(x_2) \to 3/4 \neq 1$.
- **Lean 4 counterexamples and repair (`Papers/arxiv_2310_16437/DirectionalMetrics.lean`)**:
  - `outlierDist_symm`, `outlierDist_nonneg`, `outlierDist_eq_zero_iff` formalize the exact semimetric/dissimilarity properties of $d_\mu$ without imposing a false `MetricSpace` structure.
  - `outlierDist_not_triangle` and `outlierDist_kernelWeight_not_triangle` prove that $d_{\mu_\delta}$ violates the triangle inequality on $\{0, 1, 2\}$ for every $\delta > 0$.
  - `tendsto_outlierKernelWeight_atTop` and `tendsto_outlierKernelWeight_threePoints_zero` establish the corrected limits $\lim_{\delta \to +\infty} \mu_\delta(x) = 1$ (for $|X| \ge 2$) and $\lim_{\delta \to 0^+} \mu_\delta(x_1) = 3/2$ on $\{0, 1, 2\}$.

### 2. Oblique Diagonal Shortcuts and Implicit $s \ge 1$ in Clean Grid Guarantees (Section 3.4 & Appendix A, Theorem 3.7, )

- **Source statement (`NIPHmainarxiv.tex`, lines 557–562 and 696–710)**: Given an orthogonal $n_1 \times n_2$ grid ($n_1, n_2 > 1$) in $\mathbb{R}^2$ rotated by $\varphi$ with spacings $0 < d_1 < d_2$, applying $0$-dimensional unweighted NIPH with scaling factor $s \le d_2 / d_1$ in direction $\psi$ yields a multiplicative shift diagram with a peak at $s_1 = \sqrt{(s^2 - 1)\cos^2(\psi - \varphi) + 1}$ of weight $(n_1 - 1)n_2$ and a second peak at $s_2 = \sqrt{(s^2 - 1)\sin^2(\psi - \varphi) + 1}$ of weight $n_2 - 1$.
- **Note**:
  1. For oblique probing angles $\psi$, the cross-term $2 \Delta i\,\Delta j (s^2 - 1) d_1 d_2 \cos(\psi - \varphi)\sin(\psi - \varphi)$ in the scaled squared distance can make diagonal inter-row edges $(\pm 1, 1)$ strictly shorter than the vertical inter-row edge $(0, 1)$ of length $s_2 d_2$. Specifically, on a clean $2 \times 2$ grid with $d_1 = 1 < 2 = d_2$, $\varphi = 0$, $\psi = \pi/3$, and $s = 2 \le d_2 / d_1$, the diagonal edge $((1, 0), (0, 1))$ has scaled length $\sqrt{59/4 - 3\sqrt{3}} < \sqrt{13} = s_2 d_2$. Thus the scaled $0$-dimensional Vietoris--Rips death spectrum is $(\sqrt{7}/2, \sqrt{7}/2, \sqrt{59/4 - 3\sqrt{3}})$, and under the unique optimal transport plan the claimed second peak $s_2 = \sqrt{13}/2$ receives mass $0 \neq n_2 - 1 = 1$.
  2. The proof in Appendix A also uses $s_1 \le s \le d_2 / d_1$ and $s_2 \ge 1$, which require $s \ge 1$: when $s = 1/4$ and $\psi = \pi/2$ on the same $2 \times 2$ grid ($0 < s \le d_2 / d_1$), all three scaled minimum-spanning-tree edges have lengths $(1/2, 1/2, 1)$, so every multiplicative shift equals $1/2$ and $s_1 = 1$ receives mass $0 \neq (n_1 - 1)n_2 = 2$.
- **Lean 4 counterexamples and repair (`Papers/arxiv_2310_16437/CleanGridGuarantees.lean`)**:
  - `cleanGrid_secondPeak_counterexample` and `cleanGrid_smallScale_counterexample` formalize both counterexamples above.
  - `cleanGrid_dominantPeak` proves unconditionally for all $1 \le s \le d_2 / d_1$ and every probing angle $\psi \in \mathbb{R}$ that all $(n_1 - 1)n_2$ intra-row classes have multiplicative shift $s_1$ and that $s_1$ is a global maximum peak (`IsUnweightedPeak`) with mass at least $(n_1 - 1)n_2$.
  - `cleanGrid_twoPeaks` proves the full two-peak spectrum with weights $(n_1 - 1)n_2$ at $s_1$ and $n_2 - 1$ at $s_2$ under the exact necessary-and-sufficient no-diagonal-shortcut condition $2 |s^2 - 1| d_2 |\cos(\psi - \varphi)\sin(\psi - \varphi)| \le s_1^2 d_1$ (`NoDiagonalShortcut`), which holds automatically at $\psi = \varphi$ and $\psi = \varphi + \pi/2$ (`cleanGrid_aligned_peaks`, `cleanGrid_ortho_peaks`).

### 3. Missing Noise Bound $2\delta < d_1$ in Noisy Grid Guarantees (Appendix A, Theorem A.1, )

- **Source statement (`NIPHmainarxiv.tex`, lines 713–717)**: Under the setting of Theorem 3.7 with additive noise $|\varepsilon| < \delta$ on every point, $d_1 + \delta < d_2 - \delta$, and $s \le (d_2 - 2\delta)/(d_1 + 2\delta)$, the multiplicative shift diagram has mass $(n_1 - 1)n_2$ in the interval
  $$\left[\frac{s_1 d_1 - 2s\delta}{d_1 + 2\delta},\, \frac{s_1 d_1 + 2s\delta}{d_1 - 2\delta}\right].$$
- **Note**:
  1. The hypothesis $d_1 + \delta < d_2 - \delta$ (i.e., $2\delta < d_2 - d_1$) does not ensure $2\delta < d_1$. When $2\delta > d_1$, the denominator $d_1 - 2\delta$ of the upper endpoint is strictly negative, making the upper endpoint strictly smaller than the lower endpoint and the interval empty. For instance, with $d_1 = 1$, $d_2 = 10$, $\delta = 3/5$, $s = 2$, $\varphi = \psi = 0$, and $\varepsilon \equiv 0$, every explicitly stated hypothesis holds, yet the interval is $[-2/11, -22] = \emptyset$, which has mass $0 \neq (n_1 - 1)n_2 = 2$.
  2. When $s$ is close to $1$ (e.g., $s = 1$), inter-row multiplicative shifts also lie inside the interval, so the interval mass is at least $(n_1 - 1)n_2$ rather than strictly equal to $(n_1 - 1)n_2$.
- **Lean 4 counterexample and repair (`Papers/arxiv_2310_16437/NoisyGridGuarantees.lean`)**:
  - `noisyGrid_largeNoise_counterexample` formalizes the empty-interval counterexample above.
  - `noisyGrid_shiftIntervalMass` proves that under $2\delta < d_1$ and $1 \le s \le (d_2 - 2\delta)/(d_1 + 2\delta)$, every intra-row class has multiplicative shift inside $[(s_1 d_1 - 2s\delta)/(d_1 + 2\delta), (s_1 d_1 + 2s\delta)/(d_1 - 2\delta)]$ for every probing angle $\psi \in \mathbb{R}$, so the unweighted interval mass is at least $(n_1 - 1)n_2$.

## Source & Attribution

- **Title**: *Non-isotropic Persistent Homology: Leveraging the Metric Dependency of PH*
- **Author(s)**: Vincent P. Grande, Michael T. Schaub
- **Copyright**: Copyright © 2023 Vincent P. Grande, Michael T. Schaub (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.16437 (`arXiv:2310.16437v1`); LoG 2023 - 2023 Learning on Graphs Conference (LoG)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a complete, `sorry`-free Lean 4 formalization of the mathematical definitions, constructions, algorithms, and theoretical guarantees of *Non-isotropic Persistent Homology: Leveraging the Metric Dependency of PH* (`arXiv:2310.16437v1`, `NIPHmainarxiv.tex`), inside `namespace Papers.arxiv_2310_16437` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

All mathematical statements in Sections 2–3 and Appendices A & D.1 of `arXiv:2310.16437v1` are formalized; Sections 4–5 and Appendices B, C, D (implementation details outside D.1), E, and F consist of empirical simulations, road-network experiments, and supplementary figures. Three minor inaccuracies in the source text are documented with compiling counterexamples and adjusted formulations in `## Formalization Notes`.

## Module Map

- [`Papers/arxiv_2310_16437/`](Papers/arxiv_2310_16437/): Root umbrella importing all formalization modules.
- [`DirectionalMetrics.lean`](Papers/arxiv_2310_16437/DirectionalMetrics.lean):
  - Planar axis-weighted Euclidean metric $d_{\alpha,\beta}$ (`anisotropicDist2D`, `anisotropicDist2DMetricSpace`, Definition 3.1).
  - Directional scaling operator $S_{\mathbf{u},\alpha}(x) = x + (\alpha - 1)\langle \mathbf{u}, x\rangle \mathbf{u}$ on `EuclideanSpace ℝ (Fin n)`, basis independence across all orthonormal bases with first vector $\mathbf{u}$ (`dirScale_eq_basis_diag`), self-adjointness (`real_inner_dirScale_left`), induced metric $d_{\mathbf{u},\alpha}$ (`dirDist`, `dirDistMetricSpace`, Definition 3.2), and isometry with the scaled point cloud $X_{\mathbf{u},\alpha}$ (`scaledPointCloud`, `isometryEquiv_dirScale_scaledPointCloud`, Definition 3.3).
  - Density-reweighted outlier distance $d_\mu$ and Gaussian kernel density weights $\mu_\delta$ (`outlierDist`, `outlierKernelWeight`, Definition 3.6), together with triangle-inequality counterexamples and $\delta$-asymptotics.
- [`VietorisRipsZeroPH.lean`](Papers/arxiv_2310_16437/VietorisRipsZeroPH.lean):
  - Vietoris--Rips abstract simplicial complex $\mathrm{VR}_r(X)$ on `AbstractSimplicialComplex` (`vietorisRipsComplex`, `metricVietorisRipsComplex`, Definitions 2.1–2.2), filtration monotonicity (`vietorisRipsComplex_mono`), and $1$-skeleton / clique-complex equivalence with `vrThresholdGraph` (`oneSkeleton_vietorisRipsComplex`, `vietorisRipsComplex_eq_cliqueComplex`, `vrBettiZero_eq_card_connectedComponent_oneSkeleton`).
  - $1$-skeleton threshold graph (`vrThresholdGraph`), $0$-dimensional Betti number $\beta_0(\mathrm{VR}_r(X))$ (`vrBettiZero`), minimum spanning tree edge-spectrum characterization (`IsMinSpanningTree`, `exists_isMinSpanningTree`, `vrBettiZero_eq_one_add_card_gt_of_isMinSpanningTree`), and unique $0$-dimensional death spectrum (`IsZeroDeathSpectrum`, `exists_isZeroDeathSpectrum`, Section 2).
  - $1$-dimensional quadratic optimal transport plans (`IsBistochasticPlan`, `IsOptimalBistochasticPlan`, Definition 2.3) bridged to `doublyStochastic ℝ (Fin m)`, `MeasureTheory.IsDiscreteCoupling`, `TauCeti.IsOptimalCoupling` (`isOptimalCoupling_discreteCouplingMeasure`), and `TauCeti.wassersteinEDist` (`wassersteinEDist_two_uniformProbMeasure_eq`), optimality of monotone sorting (`isOptimalBistochasticPlan_id_of_monotone`), block-diagonal decomposition across strict spectral gaps (`isOptimalBistochasticPlan_block_zero`), and multiplicative death shift diagrams (`multDeathShift`, `shiftDiagramWeight`, `unweightedShiftMass`, `unweightedShiftIntervalMass`, `IsUnweightedPeak`, Definition 3.4).
- [`AnalyticExpectedShift.lean`](Papers/arxiv_2310_16437/AnalyticExpectedShift.lean):
  - Analytic zero-variance expected peak formulas $\expP^{(1)}_{\psi, S}(\varphi, 0, s)$ and $\expP^{(0)}_{\psi, S}(\varphi, 0, s)$ (`expectedPeak1DZeroVar`, `expectedPeak0DZeroVar`, Appendix D.1), Gaussian-convolved expected peak $\expP_{\psi, S}(\varphi, V, s)$ (`expectedPeakConvolved`), and the NIPH least-squares parameter-estimation objective (`niphLeastSquaresObjective`, Section 3.2, Definition 3.5, Algorithm 1).
- [`GridGeometry.lean`](Papers/arxiv_2310_16437/GridGeometry.lean):
  - Rotated $n_1 \times n_2$ orthogonal grid geometry (`rotatedGrid`, `gridDist`, `scaledGridDist`), directional shift factors $s_1, s_2$ (`gridShift1`, `gridShift2`), exact scaled edge quadratic form (`scaledGridDist_sq`), universal dual-vector lower bound on inter-row scaled distances (`norm_dirScale_interRow_ge`), and two-step $0$-dimensional VR death spectrum characterizations (`twoStepSpectrum`, `isZeroDeathSpectrum_twoStep`, `isZeroDeathSpectrum_gridDist`, `NoDiagonalShortcut`, `isZeroDeathSpectrum_scaledGridDist`).
- [`CleanGridGuarantees.lean`](Papers/arxiv_2310_16437/CleanGridGuarantees.lean):
  - Theorem 3.7: unconditional dominant peak at $s_1$ (`cleanGrid_dominantPeak`), sharp two-peak spectrum under `NoDiagonalShortcut` (`cleanGrid_twoPeaks`), aligned and orthogonal probing corollaries (`cleanGrid_aligned_peaks`, `cleanGrid_ortho_peaks`), end-to-end zero-loss consistency with Algorithm 1 (`cleanGrid_niphLeastSquaresObjective_eq_zero`), and counterexamples (`cleanGrid_secondPeak_counterexample`, `cleanGrid_smallScale_counterexample`).
- [`NoisyGridGuarantees.lean`](Papers/arxiv_2310_16437/NoisyGridGuarantees.lean):
  - Theorem A.1: multiplicative shift concentration interval $[(s_1 d_1 - 2s\delta)/(d_1 + 2\delta), (s_1 d_1 + 2s\delta)/(d_1 - 2\delta)]$ on additively perturbed orthogonal grids (`noisyGrid_shiftIntervalMass`), counterexample showing necessity of $2\delta < d_1$ (`noisyGrid_largeNoise_counterexample`), and nonzero-noise non-vacuity instantiation (`noisyGrid_nonvacuous_example`).
