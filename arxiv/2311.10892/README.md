# Formalization of *The Hidden Linear Structure in Score-Based Models and its Application*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, analytical derivations, algorithm properties, and high-noise asymptotic equivalence results from Binxu Wang and John J. Vastola, *The Hidden Linear Structure in Score-Based Models and its Application* (`arXiv:2311.10892v1`).

## Formalization Notes

Compiled source: `neurips_2023.tex` (`arXiv:2311.10892v1`).

### 1. Omitted $1/N$ Factor on the Third-Moment Term in Appendix A.6 (Eqs. 1017 and 1024)

- **Location**: `neurips_2023.tex`, Section 7.6 (*Alternative score expansion for delta point distribution*), lines 1016–1025.
- **Note**: Starting from the linearized weight approximation
  $$w_i(\mathbf{x}) \approx \frac{1}{N\sigma^2}\Big[\sigma^2 - (\mathbf{x}-\mu)^T(\mu-\mathbf{y}_i) - \frac{1}{2}\|\mu-\mathbf{y}_i\|_2^2 + \frac{1}{2}\operatorname{tr}\Sigma\Big]$$
  (line 1012), line 1016 writes
  $$\sum_i w_i(\mathbf{x})(\mathbf{y}_i - \mu) \approx \frac{1}{N\sigma^2}\Big[N\Sigma(\mathbf{x}-\mu) - \sum_i \frac{1}{2}\|\mu-\mathbf{y}_i\|^2(\mathbf{y}_i - \mu)\Big].$$
  When distributing $\frac{1}{N\sigma^2}$ across the two terms inside the brackets, lines 1017 and 1024 omit the factor $\frac{1}{N}$ from the second term, giving
  $$\nabla_{\mathbf{x}} \log q(\mathbf{x};\sigma) \approx \frac{1}{\sigma^2}(\mu - \mathbf{x}) + \frac{1}{\sigma^4}\Sigma(\mathbf{x}-\mu) - \frac{1}{2\sigma^4}\sum_i \|\mu-\mathbf{y}_i\|^2(\mathbf{y}_i - \mu) + \cdots$$
  rather than $-\frac{1}{2N\sigma^4}\sum_{i=1}^N \|\mu-\mathbf{y}_i\|^2(\mathbf{y}_i - \mu) = -\frac{1}{2\sigma^4}\gamma$ (which agrees with Eq. 979 earlier in Appendix A.6, where $\gamma := \frac{1}{N}\sum_{i=1}^N \|\mathbf{y}_i - \mu\|_2^2(\mathbf{y}_i - \mu)$).
- **Formalization & Counterexample**:
  - Amended identities: `sum_linearizedWeight_smul_sub_eq` and `pointCloudScoreApprox` in [`HighNoiseAsymptotics.lean`](Papers/arxiv_2311_10892/HighNoiseAsymptotics.lean) retain the factor $\frac{1}{N}$ and establish the quantitative $O(\sigma^{-6})$ remainder bound `pointCloudScore_sub_secondOrder_bound`.
  - Exact discrepancy & counterexample: `linearized_thirdMoment_missing_card_factor` in [`ErrataCounterexamples.lean`](Papers/arxiv_2311_10892/ErrataCounterexamples.lean) shows that the unscaled formula differs from `pointCloudScoreApprox` by $-\frac{N - 1}{2\sigma^4}\gamma$. On the 3-point dataset `errataThreePointCloud` $= \{-1, -1, 2\} \subset \mathbb{R}^1$ (with $\mu = 0$ and $\gamma = 2$), `errata_eq1024_threePoint_counterexample` proves that at $\sigma = 1$ and $\mathbf{x} = 0$ the printed Eq. 1024 formula evaluates to $-3$ whereas `pointCloudScoreApprox` evaluates to $-1$, and `errata_eq1024_threePoint_tendsto` proves that $\sigma^4 \nabla_{\mathbf{x}}\log q(0;\sigma) \to -1$ as $\sigma \to \infty$.

### 2. Minor Notational Notes

- **Appendix A.2 (line 732)**: The off-manifold initial residual is printed as $\mathbf{y}_T^\perp = (\mathbf{I} - \mathbf{U}^T\mathbf{U})(\mathbf{x}_T - \alpha_T \mu)$, transposing $\mathbf{U}\mathbf{U}^T$ (as in Eq. 135, $(\mathbf{I} - \mathbf{U}\mathbf{U}^T)(\mathbf{x}_T - \mu)$). The formalization uses the projection $\mathbf{I} - U U^\top$ (`offManifoldProj` in [`Defs.lean`](Papers/arxiv_2311_10892/Defs.lean)).
- **Appendix A.6 (lines 883, 898, and 999)**: Lines 883 and 898 omit the gradient symbol $\nabla_{\mathbf{x}}$ before $\log p(\mathbf{x};\sigma)$, and line 999 places $-\operatorname{tr}\Sigma$ outside the inner parentheses before expanding it with $+\frac{1}{2\sigma^2}\operatorname{tr}\Sigma$ on line 1008. Both are formalized using the intended expressions (`gaussianScore` and `pointCloudWeight_trace_centered_eq`).

## Source & Attribution

- **Title**: *The Hidden Linear Structure in Score-Based Models and its Application*
- **Author(s)**: Binxu Wang, John J. Vastola
- **Copyright**: Copyright © 2023 Binxu Wang, John J. Vastola (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.10892 (`arXiv:2311.10892v1`); arXiv cs.AI (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, closed-form ODE solutions, uniqueness theorems, Gaussian mixture and point-cloud score identities, hybrid sampler properties, and high-noise asymptotic error bounds in `neurips_2023.tex` (`arXiv:2311.10892v1`) are formalized and proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

Empirical validation experiments on pretrained image models (CIFAR-10, FFHQ-64, AFHQv2-64, MNIST, LSUN-Church, CelebA-HQ) and numerical Fréchet Inception Distance (FID) tables in Sections 4–5 and Extended Results (Sections 7.1–7.2) report experimental measurements rather than mathematical theorems and are not formalized.

## Module Overview

- [`Papers/arxiv_2311_10892/`](Papers/arxiv_2311_10892/): Root umbrella module exporting all declarations in `Papers.arxiv_2311_10892`.
- [`Defs.lean`](Papers/arxiv_2311_10892/Defs.lean): Semi-orthogonal factors and compact eigendecompositions (`IsSemiOrthogonal`, `IsCompactEigendecomp`), Woodbury spectral filters, Gaussian/isotropic/GMM/point-cloud scores, EDM and VP-SDE closed-form trajectories and ideal denoisers, empirical moments, EDM noise schedule, and the hybrid teleportation Heun sampler.
- [`GaussianScoreODE.lean`](Papers/arxiv_2311_10892/GaussianScoreODE.lean): Woodbury matrix inversion identities for $\sigma^2 I + S$, identification of `gaussianScore` with $\nabla_{\mathbf{x}} \log \mathcal{N}(\mathbf{x}; \mu, \sigma^2 I + S)$, orthogonal subspace decomposition, closed-form solution and uniqueness for the EDM probability flow ODE (Section 3, Eqs. 3–5; Appendix A.1), and ideal denoiser trajectory.
- [`VPSDEGaussianODE.lean`](Papers/arxiv_2311_10892/VPSDEGaussianODE.lean): Differential schedule identity $\sigma_t \dot{\sigma}_t = \beta_t \alpha_t^2$, Woodbury inverse for $\sigma^2 I + \alpha^2 S$, closed-form solution and uniqueness for the VP-SDE probability flow ODE, and VP-SDE ideal denoiser trajectory (Appendix A.2).
- [`GaussianMixtureScore.lean`](Papers/arxiv_2311_10892/GaussianMixtureScore.lean): Score gradient of general Gaussian mixtures $\nabla_{\mathbf{x}} \log q(\mathbf{x}) = -\sum_i w_i(\mathbf{x}) \Sigma_i^{-1}(\mathbf{x} - \mu_i)$ (Appendix A.3), Woodbury time-dependent GMM score, softmax barycentric score for equal-weight isotropic mixtures (Appendix A.4), exact delta point-cloud score and endpoint denoiser (Appendix A.5), EDM polynomial noise schedule monotonicity, and hybrid teleportation sampler NFE reduction (Section 6.4, Algorithm 1).
- [`HighNoiseAsymptotics.lean`](Papers/arxiv_2311_10892/HighNoiseAsymptotics.lean): Geometric/Neumann series expansion and convergence for `gaussianScore`, empirical point-cloud moment identities, trace-shifted softmax linearization, and quantitative $O(\sigma^{-6})$ / $O(\sigma^{-4})$ high-noise asymptotic equivalence bounds between point-cloud and Gaussian scores (Section 4; Appendix A.6).
- [`ErrataCounterexamples.lean`](Papers/arxiv_2311_10892/ErrataCounterexamples.lean): Formalization of the omitted $1/N$ factor in the alternative high-noise expansion of Appendix A.6 (Eqs. 1017 and 1024) together with an explicit 3-point counterexample in `EuclideanSpace ℝ (Fin 1)`. See `## Formalization Notes` for details.
