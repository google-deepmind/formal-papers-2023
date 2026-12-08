# Formalization of `arXiv:2311.06069` (Briant et al., 2025)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical statement discrepancies encountered while formalizing Jérémy Briant, Paul Mycek, Mayeul Destouches, Olivier Goux, Serge Gratton, Selime Gürol, Ehouarn Simon, and Anthony T. Weaver (2025), *A filtered multilevel Monte Carlo method for estimating the expectation of cell-centered discretized random fields* (`arXiv:2311.06069`, DOI `10.1615/Int.J.UncertaintyQuantification.2025057754`). Routine standing assumptions and Lean totalization conventions are handled silently in module hypotheses without appearing here.

### 1. Prefactor in the 2D Spectral Variance Definition

- **Compiled TeX location**: `body-final.tex`, Section 4.3, equation `\label{eq:2D_spectral_var_field}` (lines 1373–1382) and line 1431 (`arXiv:2311.06069`, DOI `10.1615/Int.J.UncertaintyQuantification.2025057754`).
- **Note**:
  In Section 4.3, the 2D spatial domain is $\mathcal{D} = (0, 2) \times (0, 1) \subset \mathbb{R}^2$ of area $2$, so on level $\ell$ with $n_\ell = n_\ell^x \times n_\ell^y$ cells the Gram matrix is $\mathbf{W}_\ell = 2 n_\ell^{-1} \mathbf{I}_{n_\ell}$ (`body-final.tex`, line 1273). The 2D cell-centered Hartley matrix $\mathbf{H}_L = \mathbf{H}_{L,x} \otimes \mathbf{H}_{L,y}$ (and its frequency-reordered form $\mathbf{H}_L (\mathbf{\Pi}_x \otimes \mathbf{\Pi}_y)$) satisfies $\mathbf{H}_L \mathbf{H}_L^\top = \mathbf{H}_L^\top \mathbf{H}_L = n_L \mathbf{I}_{n_L}$.
  Equation `\label{eq:2D_spectral_var_field}` defines the 2D spectral variance entries of an unbiased estimator $\hat{\boldsymbol{\theta}}_L$ of $\boldsymbol{\theta}_L$ as
  $$\nu_k := 4 n_L^{-2} \, \mathbb{E}\!\left[\left((\mathbf{h}_k^L)^\top (\hat{\boldsymbol{\theta}}_L - \boldsymbol{\theta}_L)\right)^2\right], \quad k = 0, \dots, n_L - 1,$$
  and line 1431 states that $\nu^{\mathrm{cml}}_{n_L^y - 1} = \sum_{k=0}^{n_L - 1} \nu_k$ coincides with the total variance $\mathcal{V}(\hat{\boldsymbol{\theta}}_L) = \mathbb{E}[\|\hat{\boldsymbol{\theta}}_L - \boldsymbol{\theta}_L\|_{\mathbf{W}_L}^2]$.
  However, since $\sum_{k=0}^{n_L - 1} ((\mathbf{h}_k^L)^\top \mathbf{u})^2 = \mathbf{u}^\top \mathbf{H}_L \mathbf{H}_L^\top \mathbf{u} = n_L \|\mathbf{u}\|_2^2$ while $\|\mathbf{u}\|_{\mathbf{W}_L}^2 = 2 n_L^{-1} \|\mathbf{u}\|_2^2$, summing with prefactor $4 n_L^{-2}$ yields
  $$\sum_{k=0}^{n_L - 1} 4 n_L^{-2} \, \mathbb{E}\!\left[\left((\mathbf{h}_k^L)^\top (\hat{\boldsymbol{\theta}}_L - \boldsymbol{\theta}_L)\right)^2\right] = 4 n_L^{-1} \mathbb{E}\!\left[\|\hat{\boldsymbol{\theta}}_L - \boldsymbol{\theta}_L\|_2^2\right] = 2 \, \mathcal{V}(\hat{\boldsymbol{\theta}}_L).$$
- **Lean counterexample**:
  In `Papers/arxiv_2311_06069/Diffusion2DSpectral.lean`, theorem `spectralVariance2DPaper_counterexample` constructs an explicit unbiased Rademacher estimator $\hat{\boldsymbol{\theta}}$ on a $4 \times 2$ Cartesian grid ($n_L = 8$) with $\mathbf{W}_L = \frac{2}{8}\mathbf{I}_8$ (`gram2DFlat 4 2`) and reordered 2D Hartley matrix (`reorderedHartleyMatrix2DFlat 2 1`), proving:
  - `weightedVecVariance W_L θHat μ = 2`,
  - `cumulativeSpectralVariance2D 4 2 (spectralVariance2DPaper H_L θHat μ) 1 = 4`,
  - `cumulativeSpectralVariance2D 4 2 (spectralVariance2DPaper H_L θHat μ) 1 = 2 * weightedVecVariance W_L θHat μ`, and
  - `cumulativeSpectralVariance2D 4 2 (spectralVariance2DPaper H_L θHat μ) 1 ≠ weightedVecVariance W_L θHat μ`.
- **Amended formalization**:
  Replacing the prefactor $4 n_L^{-2}$ by $2 n_L^{-2}$ (`spectralVariance2DExact` in `Papers/arxiv_2311_06069/Diffusion2DSpectral.lean`) restores exact equality: for any $n_x, n_y > 0$, any matrix $\mathbf{H}_L$ satisfying $\mathbf{H}_L \mathbf{H}_L^\top = n_L \mathbf{I}_{n_L}$ (in particular `hartleyMatrix2DFlat` and `reorderedHartleyMatrix2DFlat`), and any square-integrable estimator $\hat{\boldsymbol{\theta}}_L$, theorem `sum_spectralVariance2D_eq` proves
  $$\sum_{k=0}^{n_L - 1} \nu_k^{\mathrm{exact}} = \mathcal{V}(\hat{\boldsymbol{\theta}}_L),$$
  and when $n_x = 2 n_y$, `cumulativeSpectralVariance2D_exact_last` proves $\nu_{n_y - 1}^{\mathrm{cml},\mathrm{exact}} = \mathcal{V}(\hat{\boldsymbol{\theta}}_L)$.

## Source & Attribution

- **Title**: *A filtered multilevel Monte Carlo method for estimating the expectation of cell-centered discretized random fields*
- **Author(s)**: Jérémy Briant, Paul Mycek, Mayeul Destouches, Olivier Goux, Serge Gratton, Selime Gürol, Ehouarn Simon, Anthony T. Weaver
- **Copyright**: Copyright © 2025 Jérémy Briant, Paul Mycek, Mayeul Destouches, Olivier Goux, Serge Gratton, Selime Gürol, Ehouarn Simon, Anthony T. Weaver (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.06069 (`arXiv:2311.06069v4`); DOI: https://doi.org/10.1615/Int.J.UncertaintyQuantification.2025057754; Published in *International Journal for Uncertainty Quantification* (2025).
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode).
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization translates the mathematical definitions, constructions, lemmas, theorems, spectral analyses, cost model calculations, and finite-grid examples of Briant et al. (`arXiv:2311.06069`) into Lean 4 (`v4.36.0`), compiled from `FMLMC_preprint.tex` and verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), without custom axioms or unproven assumptions.

### Scope Boundaries

- **Included**:
  - **Section 2** (`WeightedSpaces.lean`, `TransferMLMC.lean`, `FilteredMLMC.lean`, `PiecewiseAndAllocation.lean`, `FactoredMatrixTransfer.lean`): SPD-weighted finite-dimensional Hilbert spaces `WeightedVec`, weighted Frobenius norms and orthogonal invariance, Bochner $L^2$-membership, unbiasedness, telescoping, MSE, and variance decompositions for consistent, grid-transferred, and filtered (F-MLMC) estimators, piecewise-constant $\mathbb{P}^0$ cell spaces and canonical nested prolongation, Cauchy--Schwarz optimal sample allocation, and matrix-factored transfer identities.
  - **Section 3 & Appendices A–F** (`GridHartley1D.lean`, `SpectralMLMCAndGalerkin.lean`, `ShapiroAndSpectralWitnesses.lean`, built on `PaperLib.LinearAlgebra.Matrix.Hartley`): 1D uniform cell-centered grids and nested transfer matrices $(\mathbf{P}_\ell^{\ell+1}, \mathbf{R}_{\ell+1}^\ell)$, cell-centered Hartley orthogonal identities, symmetric circulant diagonalization in the Hartley basis, two-level spectral block decomposition $\mathbf{M}$, Galerkin coarse-grid optimality and uniqueness, damping extremizers, and second-order Shapiro filter eigenanalysis and filtered spectral blocks $\bar{\mathbf{M}}$.
  - **Section 4 & Appendix G** (`DiffusionCovariance.lean`, `CostAndSpectral1D.lean`, `Diffusion2DSpectral.lean`): SPD diffusion covariance matrix $\mathbf{L} = (\mathbf{I}-\mathbf{\Delta})^{-2q}\mathbf{W}^{-1}$ and symmetric factorization $\mathbf{L} = \mathbf{A}\mathbf{W}\mathbf{A}^\top$, diagonal normalization, Hadamard randomization unbiasedness and non-negativity of single-level Monte Carlo, explicit counterexample showing two-level MLMC can produce negative entries even for SPD operators, iterative linear solve equivalence, coupled restriction covariance PSDness, cost model closed form, $\gamma \to 0^+$ limit, exact rational verification of Tables 1 and 2, 1D Hartley Parseval identity with frequency reordering, and 2D staggered-grid Kronecker spectral variance analysis.
- **Outside formalized scope**:
  - Continuous elliptic PDE existence/regularity theory for $(I - \nabla \cdot \mathbf{K} \nabla)^m u = b$ on $\mathbb{R}^d$, numerical Cholesky linear algebra routines, and the empirical ensemble Monte Carlo numerical experiments plotted across Figures 3–13 (`n_L = 512` and `256 × 128` ensemble simulations).
- **Formalization notes**: A factor-of-two discrepancy in the 2D spectral variance formula `\label{eq:2D_spectral_var_field}` of Section 4.3 is documented with a counterexample and amended statement in `## Formalization Notes`.

## Module Organization & Source Correspondence

| Module (`Papers/arxiv_2311_06069/*.lean`) | Paper Section / Appendix | Core Contents |
|:--- |:--- |:--- |
| `WeightedSpaces.lean` | Sec. 2.3, Sec. 3.1 | `WeightedVec`, `weightedVecInner`, `weightedFrobeniusNormSq`, `weightedVecVariance`, trace/Frobenius variance identity |
| `TransferMLMC.lean` | Sec. 2.1–2.3 | `consistentLevelDiff`, `mlmcConsistentEstimator`, `composedProlongation`/`Restriction`, `mlmcTransferredEstimator`, $L^2$/unbiasedness/variance |
| `FilteredMLMC.lean` | Sec. 2.4 | `filteredProlongation`/`Restriction`, `filteredSimulator`, `fmlmcEstimator`, $L^2$/unbiasedness/variance/MSE theorems |
| `PiecewiseAndAllocation.lean` | Sec. 2.5 | `piecewiseConstInterp`, `canonicalNestedProlongation`, `optimalSampleReal`/`Count`, Cauchy--Schwarz optimality |
| `FactoredMatrixTransfer.lean` | Sec. 2.5 | `composedProlongationMat`/`RestrictionMat`, Gram invariance, factored estimator identities, Rademacher witness |
| `GridHartley1D.lean` | Sec. 2.5, Sec. 3.2–3.3, App. B–C | `uniformGramMatrix`, `gridProlongation1D`/`Restriction1D`, `hartleyDampingCoeff`, `hartleyBlockCoupling`, Hartley matrix identities |
| `SpectralMLMCAndGalerkin.lean` | Sec. 3.1, Sec. 3.4, App. D–E | `linearMLMCEstimator`, `twoLevelBlockMatrix`, `galerkinCoarseOp` optimality/uniqueness, damping extremizers |
| `ShapiroAndSpectralWitnesses.lean` | Sec. 2.5, Sec. 3.5, App. F | `shapiroFilter`, `filteredGridProlongation1D`, non-isometry proof, `twoLevelFilteredBlockMatrix`, `Fin 4`/`Fin 8` witnesses |
| `DiffusionCovariance.lean` | Sec. 4.1–4.2, App. G | `diffusionCovarianceOp`, `diffusionSquareRootFactor`, `mcDiffusionEstimator`, `mlmc_two_level_negative_counterexample`, `diffusionSolveIter`, 4-cell periodic Laplacian witness |
| `CostAndSpectral1D.lean` | Sec. 4.2, Tables 1–2 | `mlmcCouplingCov`, `levelCost`, `normalizedCostFormula`, Tables 1–2, `spectralVariance1D`, `hartleyReorderMatrix` |
| `Diffusion2DSpectral.lean` | Sec. 4.3, `fig:2d_discr` | `cellCenter2D`, `edgeXCenter2D`/`edgeYCenter2D`, `diffusionTensor2D`, Kronecker operators, `spectralVariance2DExact`/`Paper`, Parseval identity, counterexample |

All modules live under [Papers/arxiv_2311_06069/](Papers/arxiv_2311_06069/) and declare symbols strictly inside `namespace Papers.arxiv_2311_06069`, reusing shared theory from `PaperLib.Analysis.Matrix.{WeightedNorm,HadamardProduct}`, `PaperLib.LinearAlgebra.Matrix.Hartley`, `PaperLib.Probability.MonteCarlo.Multilevel.{Allocation,Hilbert}`, and `TauCeti`.
