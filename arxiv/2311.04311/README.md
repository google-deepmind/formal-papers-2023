# Formalization of `arXiv:2311.04311`: *Bayesian Approach for Radial Kernel Parameter Tuning*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source: Roberto Cavoretto, Alessandra De Rossi, and Sandro Lancellotti, *"Bayesian Approach for
Radial Kernel Parameter Tuning"*, `arXiv:2311.04311`
(`revised_jcam_paper_clean_version.tex`).

### 1. Missing addition operator in the Gaussian process conditional mean (Section 3.2, line 374)

- **Source location**: `revised_jcam_paper_clean_version.tex`, Section 3.2 (*Bayesian
  Optimization — Gaussian Processes*), unnumbered display equation on line 374.
- **Printed expression**:
  $$\Pr(\bar{g} \mid \boldsymbol{g}) = \mathcal{N} \begin{bmatrix} \mu(\bar{x}) K(X, \bar{x})^{\intercal} K(X, X)^{-1} (\boldsymbol{g} - \mu(\mathbf{x})), \; k(\bar{x}, \bar{x}) - K(X, \bar{x})^{\intercal} K(X, X)^{-1} K(X, \bar{x}) \end{bmatrix}.$$
- **Note**: The addition sign `+` between $\mu(\bar{x})$ and
  $K(X, \bar{x})^{\intercal} K(X, X)^{-1} (\boldsymbol{g} - \mu(\mathbf{x}))$ is omitted in
  typesetting, so the printed mean expression reads as a product rather than a sum. Under a zero
  prior mean $\mu \equiv 0$, the literal printed expression evaluates identically to $0$
  regardless of the observed data $\boldsymbol{g}$, failing to interpolate nonzero observations at
  the sample locations.
- **Counterexample**: On $\Omega = \mathbb{R}$ with the Gaussian radial kernel
  $k(x, z) = \exp(-(x - z)^2)$, prior mean $\mu \equiv 0$, single observation site $x_0 = 0$
  with value $g_0 = 1$, and prediction site $\bar{x} = 0$, the kernel Gram matrix
  $K(X, X) = [1]$ is positive definite, yet the literal printed formula gives
  $$\mu(0) K(X, 0)^{\intercal} K(X, X)^{-1} (g_0 - \mu(0)) = 0 \cdot 1 \cdot 1^{-1} \cdot (1 - 0) = 0 \ne 1 = g_0.$$
- **Amended formula and formalization**: Restoring the missing `+` operator yields the standard
  conditional Gaussian mean
  $$\mu_{\mathrm{post}}(\bar{x}) = \mu(\bar{x}) + K(X, \bar{x})^{\intercal} K(X, X)^{-1} (\boldsymbol{g} - \mu(\mathbf{x})),$$
  which evaluates to $1 = g_0$ in the example above and interpolates all observations
  $\mu_{\mathrm{post}}(x_j) = g_j$ whenever $K(X, X)$ is positive definite. Formalized in
  `Papers/arxiv_2311_04311/GaussianProcessBO.lean` via `printedLiteralGPPosteriorMean`,
  `gpPosteriorMean`, `gpPosteriorMean_apply_node`, and `erratum_gp_posterior_mean_missing_plus`.

## Source & Attribution

- **Title**: *Bayesian Approach for Radial Kernel Parameter Tuning*
- **Author(s)**: Roberto Cavoretto, Alessandra De Rossi, Sandro Lancellotti
- **Copyright**: Copyright © 2023 Roberto Cavoretto, Alessandra De Rossi, Sandro Lancellotti (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.04311 (`arXiv:2311.04311v1`); arXiv math.NA (2023), source file `revised_jcam_paper_clean_version.tex`
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Overview and Scope

This directory formalizes the mathematical theory, algorithms, radial kernels, and benchmark functions of Cavoretto, De Rossi, and Lancellotti (*"Bayesian Approach for Radial Kernel Parameter Tuning"*, `arXiv:2311.04311`) in Lean 4 (`v4.36.0`, `module` system) under `namespace Papers.arxiv_2311_04311`, proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and zero `sorry`s.

### Scope Boundaries

- **Included**:
  - **Section 2 (RBF Theory)**: Shape-parameterized radial kernels $\kappa_\varepsilon(x, z) = \varphi(\varepsilon \|x - z\|)$, isometric embedding transfer across Euclidean spaces $\mathbb{R}^d \hookrightarrow \mathbb{R}^3$, square collocation matrices $\mathsf{K}_\varepsilon$, unique solvability and exact interpolation of $P_f$, native Hilbert space $\mathcal{N}_{\kappa_\varepsilon}(\Omega)$ identification and power-function error bounds, rectangular collocation matrices $\tilde{\mathsf{K}}_\varepsilon$, full-column-rank theorem and unique Euclidean least-squares approximation for $\tilde{X} \subseteq X$, and recovery of exact interpolation when $\tilde{X} = X$.
  - **Section 3.1 (Leave-One-Out Cross Validation)**: Leave-one-out submatrices, partial RBF interpolants $P_f^j$, Rippa's closed-form formula $e_j(\varepsilon) = c_j / (\mathsf{K}_\varepsilon^{-1})_{jj}$, cost functional equivalence $\mathrm{Er}(\varepsilon)$, equally spaced shape-parameter grids on $(0, \varepsilon_{\max}]$, and existence of discrete grid minimizers.
  - **Section 3.2 (Bayesian Optimization)**: Gaussian process conditional mean and variance, equivalence with simple kriging, identification of posterior variance with the squared RKHS power function, monotone variance narrowing under sequential observations (Figure 1), Expected Improvement integral and closed-form acquisition formulas (with exploration-exploitation trade-off $\xi \ge 0$), and monotonicity/regularity lemmas.
  - **Section 4 (Algorithms)**: The $80\% / 20\%$ training/validation split ($\lfloor 0.8 N \rfloor$ and $\lceil 0.2 N \rceil$), validation $\mathrm{MAE}_{X_{\mathrm{val}}, F_{\mathrm{val}}}$, unified `RBF` evaluation dispatch (`Algorithm 2`), sequential `BO` optimization loop (`Algorithm 1`) with domain invariance and monotone incumbent improvement, and the end-to-end `RBF-BO` pipeline (`Algorithm 3`).
  - **Sections 5 & 6 (Kernels, Test Functions, and Evaluation Metrics)**: Strict positive definiteness and regularity of the Gaussian $C^\infty$ ($\mathrm{GA}$), Matérn $C^2$ ($\mathrm{M2}$), Wendland $C^2$ ($\mathrm{W2}$, compactly supported, $C^2$, 3D radial Fourier transform and $d \le 3$ positive definiteness), and Matérn $5/2$ GP prior kernels; Franke's test functions $f_1, f_2$ on $[0, 1]^2$; evaluation metrics $\mathrm{MAE}_{\bar{X}, \bar{F}}$ and $\mathrm{RMAE}_{\bar{X}, \bar{F}}$; and non-degenerate 2D intended-domain witnesses.
- **Explicitly Scoped / Not Formalized**:
  - Empirical timing and accuracy tables from Sections 5 and 6 (executed in Python/SciPy on synthetic random/Halton point sets and on the external R `volcano` elevation dataset, which is not bundled in the arXiv source archive) are not re-executed as floating-point benchmarks.
  - Stochastic sampling in `Algorithm 1` (`nstart` initial points and random candidate sets in $\mathcal{X}$) is parameterized over explicit candidate lists (`epsInit` and `cands t`) rather than a pseudo-random number generator.

---

## Module Structure

| Module | Paper Section(s) | Key Formalized Contents |
|:--- |:--- |:--- |
| [`Papers/arxiv_2311_04311/`](Papers/arxiv_2311_04311/) | Umbrella | Re-exports all six paper modules under `Papers.arxiv_2311_04311` |
| [`RBFTheory.lean`](Papers/arxiv_2311_04311/RBFTheory.lean) | Section 2 | `radialKernel`, isometric transfer, `rbfCollocationMatrix`, `rbfInterpolant`, RKHS power-function bound, `rbfRectCollocationMatrix`, `rbfApproximant`, full-rank least-squares theorem |
| [`LOOCV.lean`](Papers/arxiv_2311_04311/LOOCV.lean) | Section 3.1 | `loocvSubmatrix`, `partialInterpolant`, `loocvError`, `rippa_loocvError_eq`, `loocvCost_eq_rippaCost`, `equallySpacedShapeGrid`, `exists_equallySpacedShapeGrid_rippa_minimizer` |
| [`GaussianProcessBO.lean`](Papers/arxiv_2311_04311/GaussianProcessBO.lean) | Section 3.2 (`\label{bo}`, `\eqref{EI_eq}`–`\eqref{EI_closed_trade-off}`) | `gpPosteriorMean`, `gpPosteriorVar`, `gpPosteriorVar_append_le`, `expectedImprovementMax`, `expectedImprovementTradeOff`, integral equivalence, `erratum_gp_posterior_mean_missing_plus` |
| [`WendlandPosDef.lean`](Papers/arxiv_2311_04311/WendlandPosDef.lean) | Sections 5 & 7 (`W2`, Matérn $5/2$) | `wendlandC2Kernel`, `wendlandC2Kernel_support`, `contDiff_wendlandC2Kernel`, `fourier_wendlandC2Profile_three`, `isStrictlyPosDefKernel_wendlandC2Kernel`, `matern52Kernel`, `isStrictlyPosDefKernel_matern52Kernel` |
| [`Algorithms.lean`](Papers/arxiv_2311_04311/Algorithms.lean) | Section 4 (`\label{algorithms}`, Algorithms 1–3) | `trainSize`, `valSize`, `validationMAE`, `rbfEval`, `BOState`, `boStep`, `boRun`, `rbfBO`, `rbfBO_valMAE_optimal`, `rbfBO_interp_exact_and_powerBound`, `rbfBO_approx_unique_leastSquares` |
| [`KernelsAndBenchmarks.lean`](Papers/arxiv_2311_04311/KernelsAndBenchmarks.lean) | Sections 5 & 6 | `unitSquare2D`, `gaussianRBFKernel`, `maternC2RBFKernel`, `wendlandC2RBFKernel`, `frankeF1`, `frankeF2`, `testMAE`, `relativeMAE`, `intended_domain_2d_franke_loocv_and_rbfbo_witness` |

---
