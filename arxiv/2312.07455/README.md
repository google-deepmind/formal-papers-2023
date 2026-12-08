# Solving high-dimensional Fokker-Planck equation with functional hierarchical tensor

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical framework, hierarchical tensor sketching theory, Fokker-Planck PDE structures, and Ginzburg-Landau models from Xun Tang and Lexing Ying, *Solving high-dimensional Fokker-Planck equation with functional hierarchical tensor* (`arXiv:2312.07455`).

## Formalization Notes

The notes below record minor discrepancies identified in `main.tex` (`arXiv:2312.07455`) during formalization, together with Lean counterexample witnesses and amended definitions/theorems.

### 1. Transposed Leaf and Root Conditional Headers in Algorithm 1

- **Location**: `main.tex`, Section 2.3, Algorithm 1 (`\label{alg:1}`, lines 339–348).
- **Note**: In lines 339–347 of Algorithm 1, the `if q is leaf node` branch displays `B_q(μ, ν) = (1/N) ∑_i s_a(y_a^{(i)}, μ) s_b(y_b^{(i)}, ν)` and `(A_a ⊗ A_b) G_q = B_q`, whereas the `elsif q is root node` branch displays `B_q(j, ζ) = (1/N) ∑_i ψ_j(y_k^{(i)}) s_f(y_f^{(i)}, ζ)` and `(A_f) G_q = B_q`. This swaps the leaf and root headers relative to the main-text derivation (`main.tex` line 292) and lines 328–338 of Algorithm 1 (which compute `(a, b)` and `A_a, A_b` when `q` is not a leaf node, and `f` and `A_f` when `q` is not the root node).
- **Lean witness & repair**:
  - Witness: `Papers.arxiv_2312_07455.algOneSwappedRootData` and `Papers.arxiv_2312_07455.algOneSwap_witness` (`Papers/arxiv_2312_07455/Sketching/Recovery.lean`) construct two distinct normalized rank-1 product densities on `L = 1, n = 2` (`d = 2`) that differ on the second coordinate (`k = 1`) yet produce identical swapped root right-hand sides `B_q(j, ζ)` when evaluated at `k = 0`.
  - Repair: `sketchedRootRHS`, `sketchedLeafRHS`, `kronecker_mulVec_rootCore_eq_sketchedRootRHS`, `kronecker_mulVec_leafCore_eq_sketchedLeafRHS`, `solveSketchedHTN`, `contractTensor_solveSketchedHTN`, and `evalFHT_solveSketchedHTN` (`Papers/arxiv_2312_07455/Sketching/LinearSystems.lean` and `Papers/arxiv_2312_07455/Sketching/Recovery.lean`) use `(A_a ⊗ A_b) G_q = B_q` at the root (`l = 0`) and `G_q A_f^T = B_q` at each leaf (`l = L`), recovering both densities uniquely up to bond gauge.

### 2. Missing Prefix-Marginal Denominator in Sequential Conditional Density

- **Location**: `main.tex`, Section 3, Application II (line 398).
- **Note**: The conditional density of `X_k` given `X_1 = a_1, ..., X_{k-1} = a_{k-1}` is written as
  `p_j(x_k = x | x_{k-1} = a_{k-1}, ..., x_1 = a_1) = \mathbb{E}_{X \sim p_j}[\prod_{i \in [k-1]} \delta(X_i - a_i)\delta(X_k - x)]`,
  which evaluates to the joint prefix marginal `p_j(a_1, ..., a_{k-1}, x)` and omits division by the prefix marginal `p_j(a_1, ..., a_{k-1})` required for a conditional density integrating to `1` in `x`.
- **Lean witness & repair**:
  - Witness: `Papers.arxiv_2312_07455.prefixMarginal_ne_seqConditionalDensity_witness` (`Papers/arxiv_2312_07455/GinzburgLandau.lean`) exhibits a normalized product density on `ℝ^2` where the unnormalized prefix marginal integrates to `1/2 ≠ 1` in `x_2`, whereas `seqConditionalDensity` divides by `prefixMarginal` and integrates to `1`.
  - Repair: `prefixMarginal`, `seqConditionalDensity`, `seqConditionalDensity_integral_eq_one`, `prefixMarginal_succ_eq_mul_seqConditionalDensity`, and `density_eq_prod_seqConditionalDensity` (`Papers/arxiv_2312_07455/FokkerPlanck.lean`) include the normalizing denominator `1 / prefixMarginal p k a` on the positive-marginal locus.

### 3. Omitted Itô `1/2` Prefactor in the Generalized Fokker-Planck Equation

- **Location**: `main.tex`, Section 3.1, display equation preceding `\label{eqn: general sde for fokker-planck}` (lines 406–408).
- **Note**: For the general Itô SDE `dX_t = -f(X_t, t) dt + \sigma(X_t, t) dB_t`, the displayed Fokker-Planck equation writes `\partial_t p = \nabla \cdot (p f) + \sum_{i,j,k=1}^d \partial_{x_i x_j}(\sigma_{ik}\sigma_{jk} p)` without the standard Itô factor `\frac{1}{2}` in front of the second-order diffusion term. Under the isotropic Langevin specialization `f = \nabla V` and `\sigma = \sqrt{2\beta^{-1}} I_d`, `\sum_{k=1}^d \sigma_{ik}\sigma_{jk} = 2\beta^{-1}\delta_{ij}`, so matching `\partial_t p = \nabla \cdot (p \nabla V) + \beta^{-1}\Delta p` requires the `\frac{1}{2}` prefactor.
- **Lean witness & repair**:
  - Witness: `Papers.arxiv_2312_07455.unscaledGeneralFokkerPlanckRHS_ouGibbs_ne_zero` (`Papers/arxiv_2312_07455/FokkerPlanck.lean`) proves that for any `d > 0` on the isotropic Ornstein–Uhlenbeck potential `V(x) = \frac{1}{2}\lVert x \rVert^2` with `\sigma = \sqrt{2} I_d` (`\beta = 1`), the unscaled operator `unscaledGeneralFokkerPlanckRHS` fails to annihilate the stationary Gaussian density (`≠ 0`), whereas `generalFokkerPlanckRHS` (with the `\frac{1}{2}` factor) agrees identically with `fokkerPlanckRHS` and vanishes (`generalFokkerPlanckRHS_langevin`).
  - Repair: `generalFokkerPlanckRHS`, `generalItoGenerator`, `generalItoGenerator_adjoint_pointwise`, `integral_mul_generalItoGenerator_eq`, and `generalFokkerPlanckRHS_langevin` (`Papers/arxiv_2312_07455/FokkerPlanck.lean`) include the `\frac{1}{2}` diffusion prefactor.

## Source & Attribution

- **Title**: *Solving high-dimensional Fokker-Planck equation with functional hierarchical tensor*
- **Author(s)**: Xun Tang, Lexing Ying
- **Copyright**: Copyright © 2023 Xun Tang, Lexing Ying (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.07455 (`arXiv:2312.07455v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors is implied.

## Overview & Module Map

All declarations live in `namespace Papers.arxiv_2312_07455` under [`Papers/arxiv_2312_07455/`](Papers/arxiv_2312_07455/):

- [`Papers/arxiv_2312_07455/Bipartition.lean`](Papers/arxiv_2312_07455/Bipartition.lean) (re-exporting `Bipartition/Tree.lean`, `Bipartition/Network.lean`, `Bipartition/Existence.lean`, and `Bipartition/Grid.lean`):
  - Subvector restrictions, gluing (`subvec`, `glueSubvec`, `splitSubvecEquiv`), the functional tensor forward map (`functionalTensorEval`), and the multidimensional `L^2` Parseval identity (`integral_functionalTensorEval_mul`).
  - Recursive dyadic hierarchical bipartition (`dyadicBlock`, `dyadicBlock_eq_union_children`) and bipartition unfolding rank equivalence (`bipartitionUnfold`, `rank_bipartitionUnfold_le_iff_exists_sum`).
  - Binary-tree hierarchical tensor network contraction (`HierarchicalTensorNetwork`, `subtreeVec`, `envVec`, `contractTensor`, `evalFHT`), forward low-rank unfolding bound (`rank_bipartitionUnfold_contractTensor_le`), `O(d r^3)` parameter count bound (`paramCount_le`), and inductive core existence from low-rank unfoldings (`exists_hierarchicalTensorNetwork_of_rank_le`).
  - Concrete `L = 3, d = 8` rank-1 and rank-2 witnesses (`rankOneWitness3`, `rankTwoWitness3`) and the Section 4 bit-interleaved grid bipartition (`bitInterleaveEquiv`, Figure 1).
- [`Papers/arxiv_2312_07455/Sketching.lean`](Papers/arxiv_2312_07455/Sketching.lean) (re-exporting `Sketching/LinearSystems.lean`, `Sketching/Recovery.lean`, and `Sketching/Analysis.lean`):
  - Block-indexed subtree and environment factor matrices (`subtreeFactorMat`, `envFactorMat`), unsketched and sketched linear systems in scalar, matrix, and Kronecker forms (`sketchedSubtreeMat`, `sketchedEnvMat`, `crossSketchMat`, `kronecker_mulVec_internalCore_eq_sketchedInternalRHS`, `crossSketchMat_contractTensor_eq_mul`).
  - Moore–Penrose pseudoinverse core solver (`solveSketchedHTN`), unique invertible bond-gauge recovery (`existsUnique_gauge_of_crossSketch_factorization`), and gauge-invariant exact recovery (`solveSketchedHTN_cores_eq_gauge`, `contractTensor_solveSketchedHTN`, `evalFHT_solveSketchedHTN`).
  - Continuous sketch functions (`sketchFun`), `L^2` orthonormal and empirical density expectation bridges (`integral_functionalTensorEval_mul_sketchFun`, `integral_withDensity_sketchFun`), finite-sample unbiasedness (`integral_empiricalCrossSketch`), strong-law almost-sure consistency (`ae_tendsto_empiricalCrossSketch`), and pseudoinverse perturbation continuity (`continuousAt_pinv_of_injective`, `tendsto_evalFHT_solveSketchedHTN`).
  - Iterative bottom-up tree overlap contraction for observable expectations (`subtreeOverlapMat`, `htnInner`, `integral_evalFHT_mul_eq_htnInner`, `integral_obs_withDensity_evalFHT_eq_htnInner`, Figure 4).
- [`Papers/arxiv_2312_07455/FokkerPlanck.lean`](Papers/arxiv_2312_07455/FokkerPlanck.lean):
  - Langevin Fokker-Planck PDE (`IsFokkerPlanckSolution`, `fokkerPlanckRHS`, `langevinFlux`), Gibbs stationary densities (`gibbsDensity`), backward generator `langevinGenerator`, $L^2$ adjoint duality, and the multivariate Ornstein–Uhlenbeck Gaussian witness (`ouGaussianDensity`).
  - Euler–Maruyama time discretization (`eulerMaruyamaStep`, `eulerMaruyamaGridPath`) with exact linear-drift mean and covariance recursions, plus piecewise-linear snapshot interpolation (`interpolateSnapshots`).
  - Sequential conditional density chain rule (`prefixMarginal`, `seqConditionalDensity`, `density_eq_prod_seqConditionalDensity`) and Section 3.1 generalized Itô (`generalFokkerPlanckRHS`, `generalItoGenerator`) and nonlinear Wasserstein Fokker-Planck (`nonlinearFokkerPlanckRHS`) differential operators.
- [`Papers/arxiv_2312_07455/GinzburgLandau.lean`](Papers/arxiv_2312_07455/GinzburgLandau.lean):
  - Continuum 2D Ginzburg-Landau energy functional (`unitSquare2D`, `glContinuousPotential2D`), nonnegativity, $\mathbb{Z}_2$ reflection symmetry, and global minimizers $x \equiv \pm 1$.
  - Orthonormal sine-cosine Fourier basis on `[-B, B]` (`fourierSinCosBasis`), truncated spectral projection $\mathcal{P}_q p^\star$ (`spectralCoeffTensor`, `spectralTruncation`), and $L^2([-B, B]^d)$ Pythagorean truncation error decomposition (`integral_sub_functionalTensorEval_sq`).
  - Fourier monomial (`fourierMonomialSketch`) and renormalization-group coarse-grained cluster (`coarseGrainSketch`, `coarseGrainSineSketch`) sketch functions.
  - Discretized 1D, 2D, and 3D Dirichlet Ginzburg-Landau potentials (`glPotential1D`, `glPotential2D`, `glPotential3D`) with quartic coercivity, Gibbs integrability, Fokker-Planck stationarity, bit-interleaved FHT representations (`glDyadicGibbsFHT`), parameter instantiations for the three numerical benchmarks (`gl1DPaperBenchmark`, `gl2DPaperBenchmark`, `gl3DPaperBenchmark`), and two-point correlation Cauchy–Schwarz bounds (`twoPointCorr`, `abs_twoPointCorr_le_one`).

## Mathematical Scope

All formalized definitions, lemmas, and theorems are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero external megatheorems, and zero unproven conjecture hypotheses. Empirical Monte Carlo SDE simulation trajectories, wall-clock/memory timings, and numerical marginal or correlation plots in Figures 2 and 5–8 lie outside formal theorem scope.
