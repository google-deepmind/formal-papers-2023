# A Data-Assisted Two-Stage Method for the Inverse Random Source Problem

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical theory in **Peijun Li, Ying Liang, and Yuliang Wang**, *A data-assisted two-stage method for the inverse random source problem* (`arXiv:2303.16953v1`).

## Formalization Notes

The notes below record one statement discrepancy encountered while formalizing Peijun Li, Ying Liang, and Yuliang Wang, *A data-assisted two-stage method for the inverse random source problem* (`arXiv:2303.16953v1`). All theorems in Sections 2, 3, 4.1, 4.3, 4.4, and 5 hold as stated under standard mathematical hypotheses.

---

### 1. Projected vs. Exact Predictor in the Dynamic Mode Decomposition Formula

- **Source location**: `paper.tex` (`arXiv:2303.16953v1`), Section 4.2 (*Dynamic mode decomposition*), unnumbered display equation at line 525 (with $A_{s_D}$ defined at line 520).
- **Source statement**: For data matrices $X, Y \in \mathbb{R}^{n^2 \times M}$ and a rank-$s_D$ truncated singular value decomposition $X_{s_D} = U_{s_D} \Sigma_{s_D} V_{s_D}^*$ with $U_{s_D} \in \mathbb{R}^{n^2 \times s_D}$, $V_{s_D} \in \mathbb{R}^{M \times s_D}$, diagonal $\Sigma_{s_D} \in \mathbb{R}^{s_D \times s_D}$, and reduced operator $A_{s_D} = U_{s_D}^* Y V_{s_D} \Sigma_{s_D}^{-1}$, line 525 writes
  $$y_{\mathrm{test}} = U_{s_D} A_{s_D} U_{s_D}^* x_{\mathrm{test}} = Y V_{s_D} \Sigma_{s_D}^{-1} U_{s_D}^* x_{\mathrm{test}}.$$
- **Mathematical note**: Orthonormality of the left singular vectors gives $U_{s_D}^* U_{s_D} = I_{s_D}$, whereas $U_{s_D} U_{s_D}^* \in \mathbb{R}^{n^2 \times n^2}$ is the orthogonal projector onto the $s_D$-dimensional column space $\mathrm{range}(U_{s_D})$ of $X_{s_D}$ and differs from $I_{n^2}$ whenever $s_D < n^2$. Substituting $A_{s_D} = U_{s_D}^* Y V_{s_D} \Sigma_{s_D}^{-1}$ into the middle expression yields
  $$U_{s_D} A_{s_D} U_{s_D}^* x_{\mathrm{test}} = (U_{s_D} U_{s_D}^*) \bigl(Y V_{s_D} \Sigma_{s_D}^{-1} U_{s_D}^* x_{\mathrm{test}}\bigr),$$
  which is the orthogonal projection onto $\mathrm{range}(U_{s_D})$ of the exact DMD predictor $Y V_{s_D} \Sigma_{s_D}^{-1} U_{s_D}^* x_{\mathrm{test}}$ ($= Y X_{s_D}^\dagger x_{\mathrm{test}}$). In the stage-two setting where $X$ collects smooth stage-one reconstructions and $Y$ collects sharp target source profiles on an $n \times n$ grid with $s_D < n^2$ (for example $n = 64$, $n^2 = 4096$, $s_D = 100$ in Section 5.2), $\mathrm{range}(Y V_{s_D})$ need not be contained in $\mathrm{range}(U_{s_D})$, so the projected DMD predictor $U_{s_D} A_{s_D} U_{s_D}^* x_{\mathrm{test}}$ and the exact DMD predictor $Y V_{s_D} \Sigma_{s_D}^{-1} U_{s_D}^* x_{\mathrm{test}}$ are distinct linear predictors in general.
- **Lean counterexamples (`Papers/arxiv_2303_16953/PCADMD.lean`)**:
  - `Papers.arxiv_2303_16953.erratum_dmd_projected_ne_exact`: constructs flattened $2 \times 2$ grid images ($n = 2$, $n^2 = 4$, $M = 2$, $s_D = 2 < 4$) with orthonormal $U_D^\top U_D = I_2$, orthonormal $V_D^\top V_D = I_2$, strictly positive ordered singular values $\sigma = (2, 1)$, and exact SVD $X = U_D \mathrm{diag}(\sigma) V_D^\top$, for which `dmdProjectedPredict` evaluates to $(0, 0, 0, 0)$ while `dmdExactPredict` evaluates to $(0, 0, 1, 0)$.
  - `Papers.arxiv_2303_16953.erratum_dmd_projected_ne_exact_meanCentered`: strengthens the counterexample on a $2 \times 2$ image grid ($n = 2$, $M = 4$, $s_D = 1 < 4$) so that both $X$ and $Y$ are strictly mean-centered across training samples (`columnSampleMean X = 0` and `columnSampleMean Y = 0`), establishing inequality both for flattened vectors (`dmdProjectedPredict ≠ dmdExactPredict`) and for reshaped $2 \times 2$ grid matrices (`dmdProjectedPredictMatrix ≠ dmdExactPredictMatrix`).
- **Amended Lean statements (`Papers/arxiv_2303_16953/PCADMD.lean`)**:
  - `Papers.arxiv_2303_16953.dmdProjectedPredict_eq_proj_dmdExactPredict`: proves the unconditional identity `dmdProjectedPredict U_D Y V_D σ x_test = U_D *ᵥ (U_Dᵀ *ᵥ dmdExactPredict U_D Y V_D σ x_test)`.
  - `Papers.arxiv_2303_16953.dmdProjectedPredict_eq_dmdExactPredict_of_range` and `Papers.arxiv_2303_16953.dmdProjectedPredict_eq_dmdExactPredict_iff_range`: prove that for orthonormal $U_D$ ($U_D^\top U_D = I_{s_D}$) and nonzero singular values ($\sigma_i \neq 0$), the projected and exact DMD predictors coincide for all $x_{\mathrm{test}}$ if and only if $\mathrm{range}(Y V_D) \subseteq \mathrm{range}(U_D)$, i.e., $U_D U_D^\top (Y V_D) = Y V_D$.

## Source & Attribution

- **Title**: *A data-assisted two-stage method for the inverse random source problem*
- **Author(s)**: Peijun Li, Ying Liang, Yuliang Wang
- **Copyright**: Copyright © 2023 Peijun Li, Ying Liang, Yuliang Wang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.16953 (`arXiv:2303.16953v1`, formalized version `arXiv:2303.16953v1`); DOI: https://doi.org/10.1137/23M1562561; SIAM Mathematics Journals
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Verification Scope

All declarations in `Papers/arxiv_2303_16953/` and `Papers/arxiv_2303_16953/*.lean` live inside `namespace Papers.arxiv_2303_16953` and are verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external `megatheorem` axioms and no open-conjecture hypotheses.

- **Formalized mathematical content (Sections 2–5)**:
  - **Section 2 & Section 3.1**: Deterministic and stochastic 2D Helmholtz PDEs, outgoing Sommerfeld radiation condition and Rellich uniqueness, inverse random source formulations `IP1`–`IP3`, medium-independence of the two-stage pipeline, outgoing 2D Hankel Green's function $G_\kappa(x, y) = -\frac{\mathrm{i}}{4} H_0^{(1)}(\kappa \lVert x - y \rVert)$, infinite-dimensional spatial white noise $\dot{W}$ constructed via an isonormal Gaussian process on $L^2(D)$, mild solution representation, and the exact first- and second-moment Fredholm integral equations of the first kind.
  - **Section 3.1 & Section 3.2 (Stage 1 — Regularized Block Kaczmarz)**: Quadrature block discretization, regularized block Kaczmarz iteration $q_\gamma^k$, Moore–Penrose minimal-norm solution $q^\dagger = A^\dagger p$, geometric noise-free convergence $q_\gamma^k \to q^\dagger$ as $k \to \infty$, preconditioned Gram splitting, Lemma 3.1 ($\lVert \tilde{B}_\gamma \rVert_2 = \sqrt{1 - \sigma_\gamma^2}$), Theorem 3.2 (accumulated data-error bound), Corollary 3.3 and Remark 3.4 (linear and saturating semi-convergence regimes), single-realization Gaussian perturbation law $\tilde{u}_R \sim \mathcal{N}(A g, A H A^\top + \delta^2 I)$, empirical $N$-realization multivariate central limit theorem, and Corollary 3.5 (asymptotic Gaussianity $\sqrt{N}\, e^k \xrightarrow{d} \mathcal{N}(0, \Lambda_k)$ and spectral covariance norm bound). General block-preconditioned regularized Kaczmarz theory over `RCLike` fields is extracted in `PaperLib/NumericalAnalysis/LinearAlgebra/BlockKaczmarz.lean`.
  - **Section 4.1 & Section 4.2 (Stage 2 — PCA & DMD)**: Grid flattening/reshaping norm isometries, sample-matrix mean centering, truncated SVD principal modes with Frobenius Eckart–Young optimality, Moore–Penrose linear regression, reduced DMD operator $A_{s_D}$ and exact DMD gain, Koopman eigenvector correspondence, and the repaired orthogonal projection relation for the Section 4.2 DMD prediction formula (documented in `## Formalization Notes`).
  - **Section 4.3 & Section 4.4 (Stage 2 — U-Net & Pix2pix)**: Multi-channel 2D convolution, Ioffe–Szegedy batch normalization, ReLU activation, $2\times$ nearest-neighbor upsampling, six-stage encoder–decoder U-Net with five skip concatenations ($512, 512, 256, 128, 64$ channels matching Figure 2), population and finite-batch $L^1$ losses, $(0, 1)$-valued PatchGAN conditional discriminator, binary cross-entropy cGAN and pix2pix objectives, Goodfellow's pointwise optimal discriminator $p / (p + q)$, and global minimax saddle-point existence.
  - **Section 5 (Computational Geometry & Benchmark Profiles)**: Source square $D = [-1, 1]^2$, PML domain $[-3, 3]^2$ with physical interior $[-2.5, 2.5]^2$, five wavenumbers $\kappa_j = (0.5 + j)\pi$, $32$ uniform sensors on $\Gamma_2$, smooth profile $h$, inhomogeneous medium $\eta(x) = q(3x_1, 3x_2)$, random three-disk piecewise source profiles, domain inclusion proofs ($D_l \subseteq [-1, 1]^2 \subset B_2$ and $\Gamma_2 \subseteq [-2.5, 2.5]^2 \subseteq [-3, 3]^2$), relative $L^1$ reconstruction error functional, and end-to-end intended-domain non-vacuity witnesses.
- **Empirical numerical experiments**: Quantitative finite-element solver runs, neural-network SGD/Adam training curves, and empirical error tables/plots in Sections 5.2–5.4 are numerical experiments rather than mathematical propositions and are outside deductive scope.

## Section-to-Module Mapping

| Paper Section (`arXiv:2303.16953v1`) | Lean Module | Key Formalized Results |
|:--- |:--- |:--- |
| General block Kaczmarz linear algebra | `PaperLib/NumericalAnalysis/LinearAlgebra/BlockKaczmarz.lean` | `Matrix.kaczmarzBlockStep`, `Matrix.kaczmarzCycleSweep`, `Matrix.kaczmarzIter`, `Matrix.l2_opNorm_kaczmarzProjErrorOp_eq`, `Matrix.norm_kaczmarzIter_sub_le`, `Matrix.norm_kaczmarzIter_sub_le_linear`, `Matrix.norm_kaczmarzIter_sub_le_saturating` |
| Sec. 2 & Sec. 3.1 (Forward PDE & integral equations) | `Papers/arxiv_2303_16953/ForwardProblem.lean` | `SatisfiesDeterministicHelmholtz`, `SatisfiesSommerfeldRadiation`, `eq_zero_of_homogeneous_helmholtz_of_sommerfeld`, `helmholtzGreen2D_pde`, `spatialWhiteNoise_exists`, `integral_re_mildHelmholtzField`, `variance_re_sub_im_mildHelmholtzField` |
| Sec. 3.1 & Sec. 3.2 (Deterministic block Kaczmarz) | `Papers/arxiv_2303_16953/Kaczmarz.lean` | `discretizedMeanRealBlock`, `discretizedVarDiffBlock`, `kmIter`, `minNormSolution`, `kmIter_tendsto_minNormSolution`, `lemma_norm_B_tilde`, `theorem_accumulated_error`, `corollary_error_regimes` |
| Sec. 3.2 (Stochastic perturbations & asymptotic law) | `Papers/arxiv_2303_16953/KaczmarzStochastic.lean` | `noisyMeasurementCov`, `hasLaw_noisyMeasurement_diff`, `tendstoInDistribution_noisyMeasurement_sampleMean`, `corollary_accumulated_error_distribution`, `l2_opNorm_kaczmarzAsymptoticCov_le`, `kaczmarz_helmholtz_intended_domain_witness` |
| Sec. 4.1 & Sec. 4.2 (PCA & DMD) | `Papers/arxiv_2303_16953/PCADMD.lean` | `pcaPrincipalModes_eckartYoung_optimality`, `pca_isLeastSquaresSol_pinv`, `dmdExactGain_eq_mul_pinv`, `dmdReducedOp_eigenvector_koopman`, `dmdProjectedPredict_eq_proj_dmdExactPredict`, `dmdProjectedPredict_eq_dmdExactPredict_iff_range` |
| Sec. 4.3 & Sec. 4.4 (U-Net & Pix2pix cGAN) | `Papers/arxiv_2303_16953/NeuralStage.lean` | `UNetNetwork`, `UNetNetwork.eval`, `expectedL1Loss_eq_zero_iff`, `PatchGANDiscriminator`, `cganLoss`, `pix2pixLoss`, `goodfellow_optimal_discriminator_maximizes`, `exists_pix2pix_minimax_solution` |
| Sec. 5 (Experiment geometry & benchmark profiles) | `Papers/arxiv_2303_16953/ExperimentGeometry.lean` | `hExpr_pos`, `continuous_etaExpr`, `closure_sourceSquare_subset_ball_two`, `closedBall_subset_sourceSquare`, `measurementCircle_two_subset_pmlInterior`, `l1RelativeError`, `neuralStage_intended_domain_witness` |
| Umbrella export | `Papers/arxiv_2303_16953/` | Re-exports all six paper modules |
