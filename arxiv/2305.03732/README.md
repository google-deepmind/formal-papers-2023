# Weighted High-Dimensional Data Reduction of Finite Element Features

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the weighted dimensionality reduction framework for Gaussian Markov random field (GMRF) finite-element features introduced in `arXiv:2305.03732v1`.

## Source & Attribution

- **Title**: *Weighted high dimensional data reduction of finite Element Features - An Application on High Pressure of an Abdominal Aortic Aneurysm*
- **Author(s)**: Christoph Striegel, Göran Kauermann, Jonas Biehler
- **Copyright**: Copyright © 2023 Christoph Striegel, Göran Kauermann, Jonas Biehler (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.03732 (`arXiv:2305.03732v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

Every formalized theorem and lemma in `Papers.arxiv_2305_03732` is proved in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero extra axioms.

- **Included mathematical content**:
  - High-stress exceedance frequencies $f(s_j)$ and their monotonicity and range properties (`paper_arxiv.tex`, Section 2).
  - Gaussian graph-geodesic kernel $K_\sigma(s_j, s_l)$ (including strict off-diagonal decay on connected graphs), row-stochastic Nadaraya–Watson smoothing matrix $\bm{S}(\sigma^2)$, smoothed weight vector $\bm{w} = \bm{S}(\sigma^2)\bm{f}$, simplex normalization, and formal resolution of the Section 3 kernel subscript and numerator index discrepancies (`paper_arxiv.tex`, Section 3; see `## Formalization Notes` below).
  - Graph-Laplacian GMRF precision matrix $\bm{Q}$, symmetry, positive semidefiniteness, kernel singularity ($\bm{Q}\mathbf{1} = \mathbf{0}$), diagonal regularization $\tilde{\bm{Q}} = \bm{Q} + \epsilon \bm{I}$, strict positive definiteness and invertibility of $\tilde{\bm{Q}}$ and $\bm{\Sigma} = \tilde{\bm{Q}}^{-1}$ for $\epsilon > 0$, and the Cholesky Frobenius-norm trace identities for both lower ($\tilde{\bm{Q}} = \bm{C}\bm{C}^T \implies \mathrm{tr}(\bm{W}\bm{\Sigma}) = \Vert \bm{W}^{1/2}\bm{C}^{-T} \Vert_F^2$) and upper ($\tilde{\bm{Q}} = \bm{C}^T\bm{C} \implies \mathrm{tr}(\bm{W}\bm{\Sigma}) = \Vert \bm{W}^{1/2}\bm{C}^{-1} \Vert_F^2$) Cholesky factors (`paper_arxiv.tex`, Section 4.1 & Appendix; supplementary `simulation_study.tex`).
  - Rank-one residual covariance $\tilde{\bm{\Sigma}}(\bm{b})$, distribution-free second-order expectation identities for both the first basis vector and sequential step $p \to p+1$, simplified weighted risk objective $R(\bm{b})$, exact Fréchet derivative, gradient $\nabla R(\bm{b})$, and Hessian $H_R(\bm{b})$ on `EuclideanSpace ℝ V`, non-convexity of $R(\bm{b})$, second-order Taylor expansion at $\bm{0}$ with spectral steepest-descent correspondence to $\bm{W}\bm{\Sigma} + \bm{\Sigma}\bm{W}$, bidirectional spectral-theorem equivalence of the equal-weights first-vector problem to the leading eigenvector of $\bm{\Sigma}$, sequential orthogonal deflation from $p$ to $p+1$ using canonical `Matrix.IsOrthonormalCols`, and the 4-way tensor contraction reformulation via canonical `Matrix.multilinearContract` (`paper_arxiv.tex`, Sections 4.1–4.2; supplementary `reformulation_tensor_decomposition.tex`).
  - Theoretical weighted compression error ratio $r_{\mathrm{comp}}$, contained information $i_c = 1 - r_{\mathrm{comp}}$, step-wise monotonicity under `appendBasisCol`, multi-fidelity low-to-high prediction pipeline, Pythagorean squared prediction error decomposition, empirical high-stress exceedance compression and prediction MSEs, and a joint intended-domain non-vacuity construction on a connected 3-vertex path finite-element graph (`paper_arxiv.tex`, Sections 4.4 & 5; supplementary `simulation_study.tex`).
- **Out of formal proof scope**: Empirical R, `CHOLMOD`, `RSpectra`, and `L-BFGS` solver runtimes and numerical abdominal aortic aneurysm finite-element simulation runs reported in Sections 2, 4.3–4.4, and 5.

## Formalization Notes

1. **Gaussian Kernel Subscript in Section 3 (`paper_arxiv.tex`, Section 3, eq. (2), `arXiv:2305.03732v1`)**:
   In Section 3 ("Modeling of the weights"), equation (2) prints
   $$K(s_j, s_l)_\sigma = \exp\!\left(-\frac{\mathrm{dist}(s_j, s_i)^2}{2\sigma^2}\right),$$
   writing an unbound subscript $s_i$ in $\mathrm{dist}(s_j, s_i)$ instead of $s_l$.
   - `Papers.arxiv_2305_03732.gaussianGraphKernel` repairs the subscript to $\mathrm{dist}(s_j, s_l)$, giving the symmetric graph-geodesic Gaussian kernel $K_\sigma(s_j, s_l) = \exp(-\mathrm{dist}(s_j, s_l)^2 / (2\sigma^2))$ (`gaussianGraphKernel_symm`, `gaussianGraphKernel_pos`, `gaussianGraphKernel_le_one`, `gaussianGraphKernel_lt_one_of_ne`).

2. **Kernel Smoothing Numerator Index in Section 3 (`paper_arxiv.tex`, Section 3, eq. (3), `arXiv:2305.03732v1`)**:
   In Section 3 ("Modeling of the weights"), equation (3) prints
   $$\bm{w}(s_j) = \frac{\sum_{l=1}^{m_y} K_\sigma(s_j, s_l)\bm{f}(s_j)}{\sum_{l=1}^{m_y} K_\sigma(s_j, s_l)},$$
   writing $\bm{f}(s_j)$ instead of $\bm{f}(s_l)$ in the numerator. Because $\bm{f}(s_j)$ is independent of the summation index $l$, the literal quotient evaluates identically to the unsmoothed frequency $\bm{f}(s_j)$, whereas the text immediately following equation (3) summarizes the smoothed weights as the matrix-vector product $\bm{w} = \bm{S}(\sigma^2)\bm{f}$.
   - `Papers.arxiv_2305_03732.literalKernelFormula_eq_self` proves that the literal quotient with $\bm{f}(s_j)$ collapses identically to $\bm{f}(s_j)$.
   - `Papers.arxiv_2305_03732.exists_literalKernelFormula_ne_smoothedWeights` and `Papers.arxiv_2305_03732.exists_exceedanceFrequency_literalKernelFormula_ne_smoothedWeights` exhibit a connected 2-vertex graph (`⊤ : SimpleGraph (Fin 2)`), positive bandwidth $\sigma = 1$, and empirical exceedance frequency vector $\bm{f} = (1, 0)$ where the literal quotient equals $0$ at vertex $1$ while the Nadaraya–Watson product $(\bm{S}(1)\bm{f})(1) > 0$.
   - `Papers.arxiv_2305_03732.smoothedWeights` formalizes the intended Nadaraya–Watson matrix-vector product $\bm{w} = \bm{S}(\sigma^2)\bm{f}$, and all downstream results build on this definition.

3. **Lower-Cholesky Frobenius-Norm Trace Identity (`simulation_study.tex`, Error Rate Numerics, eq. (2))**:
   In the supplementary material `simulation_study.tex` ("Error Rate Numerics"), equation (2) writes $\mathrm{tr}(\bm{W}\bm{\Sigma}) = \mathrm{tr}(\bm{W}^{1/2}\bm{C}^{-1}\bm{C}^{-T}\bm{W}^{1/2}) = \Vert \bm{W}^{1/2}\bm{C}^{-1} \Vert_F^2$ with $\bm{C}$ described as the lower Cholesky factor ($\tilde{\bm{Q}} = \bm{C}\bm{C}^T$). However, inverting $\tilde{\bm{Q}} = \bm{C}\bm{C}^T$ reverses the order of factors to $\bm{\Sigma} = \tilde{\bm{Q}}^{-1} = \bm{C}^{-T}\bm{C}^{-1}$, so the lower-Cholesky identity uses $\bm{C}^{-T}$ rather than $\bm{C}^{-1}$ (while $\Vert \bm{W}^{1/2}\bm{C}^{-1} \Vert_F^2$ holds for an upper Cholesky factor $\tilde{\bm{Q}} = \bm{C}^T\bm{C}$).
   - `Papers.arxiv_2305_03732.exists_lowerCholesky_frobeniusSq_inv_ne_trace` exhibits an explicit `Fin 2` lower-triangular Cholesky factor $\bm{C}$ with strictly positive diagonal and simplex weights $\bm{w} = (1, 0)$ for which $\mathrm{tr}(\bm{W}\bm{\Sigma}) = 2 \neq 1 = \Vert \bm{W}^{1/2}\bm{C}^{-1} \Vert_F^2$.
   - `Papers.arxiv_2305_03732.trace_diagonal_mul_eq_frobeniusSq_sqrtWeight_mul_invTranspose` formalizes the corrected lower-Cholesky identity $\mathrm{tr}(\bm{W}\bm{\Sigma}) = \Vert \bm{W}^{1/2}\bm{C}^{-T} \Vert_F^2$ for $\tilde{\bm{Q}} = \bm{C}\bm{C}^T$, and `Papers.arxiv_2305_03732.trace_diagonal_mul_eq_frobeniusSq_sqrtWeight_mul_inv` formalizes the companion upper-Cholesky identity $\mathrm{tr}(\bm{W}\bm{\Sigma}) = \Vert \bm{W}^{1/2}\bm{C}^{-1} \Vert_F^2$ for $\tilde{\bm{Q}} = \bm{C}^T\bm{C}$.

4. **Superdiagonal Four-Way MLSVD Claim (`reformulation_tensor_decomposition.tex`, eq. (5))**:
   In the supplementary material `reformulation_tensor_decomposition.tex`, equation (5) states that the 4-way weighted-risk tensor $\bm{\mathcal{T}}$ admits a multilinear singular value decomposition $\bm{\mathcal{T}} = \bm{\Lambda} \times_1 \bm{U} \times_2 \bm{U} \times_3 \bm{U} \times_4 \bm{U}$ with a superdiagonal core tensor $\bm{\Lambda}$ and orthonormal $\bm{U}$. In general, symmetric 4-way tensors—including $\bm{\mathcal{T}}$ even in the unweighted isotropic case—do not admit an orthogonal superdiagonalization.
   - `Papers.arxiv_2305_03732.weightedRiskTensor_finTwo_not_superdiagonal_under_orthonormal` and `Papers.arxiv_2305_03732.weightedRiskTensor_finTwo_not_exists_superdiagonal_mlsvd` refute equation (5) on `Fin 2` with uniform simplex weights $\bm{w} = (1/2, 1/2)$ and $\bm{\Sigma} = \bm{I}_2$: for every orthonormal $2 \times 2$ matrix $\bm{U}$, contracting $\bm{\mathcal{T}}$ along all four modes with $\bm{U}^T$ yields the nonzero off-superdiagonal entry $-4 \neq 0$ at index $(0, 0, 1, 1)$.

## Module Structure

| Module | Source Coverage (`arXiv:2305.03732v1`) | Key Declarations |
| :--- | :--- | :--- |
| `Papers/arxiv_2305_03732/Defs.lean` | Core definitions & unfolding APIs (`paper_arxiv.tex`, Sections 2–5 & Appendix) | `exceedanceFrequency`, `gaussianGraphKernel`, `kernelSmoothingMatrix`, `smoothedWeights`, `normalizedWeights`, `gmrfPrecisionMatrix`, `regPrecisionMatrix`, `gmrfCovarianceMatrix`, `residualCov`, `weightedRiskObj`, `weightedRiskGrad`, `weightedRiskHess`, `deflatedCov`, `stepResidualCov`, `appendBasisCol`, `weightedQuarticForm`, `weightedRiskTensor`, `theoreticalErrorRatio`, `multifidelityPredict`, `empiricalExceedanceMSE` |
| `Papers/arxiv_2305_03732/KernelWeights.lean` | `paper_arxiv.tex`, Sections 2–3 | `exceedanceFrequency_antitone_threshold`, `gaussianGraphKernel_lt_one_of_ne`, `kernelSmoothingMatrix_row_sum`, `smoothedWeights_nonneg`, `sum_normalizedWeights_eq_one`, `literalKernelFormula_eq_self`, `exists_exceedanceFrequency_literalKernelFormula_ne_smoothedWeights` |
| `Papers/arxiv_2305_03732/GMRFPrecision.lean` | `paper_arxiv.tex`, Section 4.1 & Appendix; supplementary `simulation_study.tex` | `gmrfPrecisionMatrix_posSemidef`, `gmrfPrecisionMatrix_not_isUnit`, `regPrecisionMatrix_posDef`, `gmrfCovarianceMatrix_posDef`, `trace_diagonal_mul_eq_frobeniusSq_sqrtWeight_mul_invTranspose`, `trace_diagonal_mul_eq_frobeniusSq_sqrtWeight_mul_inv`, `exists_lowerCholesky_frobeniusSq_inv_ne_trace` |
| `Papers/arxiv_2305_03732/WeightedBasis.lean` | `paper_arxiv.tex`, Sections 4.1.1, 4.1.3, 4.2 | `sum_weighted_expected_sq_error`, `trace_diagonal_mul_residualCov_eq`, `exists_max_eigenvector_minimizes_unweighted_risk`, `isEigenvector_of_minimizes_unweighted_risk`, `not_convexOn_weightedRiskObj`, `hasGradientAt_weightedRiskObj`, `hasFDerivAt_weightedRiskGrad_apply`, `weightedRiskObj_taylor_zero`, `exists_steepest_descent_hessian_zero` |
| `Papers/arxiv_2305_03732/DeflationAndTensor.lean` | `paper_arxiv.tex`, Section 4.1.2; supplementary `reformulation_tensor_decomposition.tex` | `appendBasisCol_isOrthonormalCols`, `deflatedCov_appendBasisCol`, `stepResidualCov_eq_residualCov_deflatedCov`, `step_residual_vector_eq`, `weightedRiskObj_eq_trace_add_weightedQuarticForm`, `multilinearContract_weightedRiskTensor_eq`, `weightedRiskTensor_finTwo_not_superdiagonal_under_orthonormal`, `weightedRiskTensor_finTwo_not_exists_superdiagonal_mlsvd` |
| `Papers/arxiv_2305_03732/MultifidelityPrediction.lean` | `paper_arxiv.tex`, Sections 4.1.2, 4.4 & 5; supplementary `simulation_study.tex` | `trace_diagonal_mul_stepResidualCov_eq`, `sum_weighted_expected_sq_error_step`, `unweighted_pca_step_optimal`, `theoreticalErrorRatio_appendBasisCol_le`, `containedInformation_le_appendBasisCol`, `sq_l2_prediction_error_decomp`, `empiricalPredictionError_eq_empiricalCompressionError_of_exact_latent`, `intendedDomain_path3_nonvacuity` |
| `Papers/arxiv_2305_03732/` | Umbrella export | Re-exports all six submodules inside `Papers.arxiv_2305_03732` |
