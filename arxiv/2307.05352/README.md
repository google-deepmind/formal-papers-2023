# Leveraging Variational Autoencoders for Parameterized MMSE Estimation (`arXiv:2307.05352v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical theory from *Leveraging Variational Autoencoders for Parameterized MMSE Estimation* (`arXiv:2307.05352v3`) by Michael Baur, Benedikt Fesl, and Wolfgang Utschick, built on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers and verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero extra axioms.

## Formalization Notes

The notes below record the mathematical statement discrepancies identified between the compiled LaTeX source of `arXiv:2307.05352v3` (*Leveraging Variational Autoencoders for Parameterized MMSE Estimation* by Michael Baur, Benedikt Fesl, and Wolfgang Utschick) and the Lean 4 formalization, together with the amended theorems and compiling counterexamples.

---

### 1. Missing Outer Expectation on the Posterior Covariance Trace (Theorem 1, `cor:cme_bound`, `eq:cme_bound_exp`, `eq:bound_end2`)

- **Source location**: Theorem 1 (`cor:cme_bound`, display `eq:cme_bound_exp` in `content/model.tex:218-221`) and Appendix B (`eq:bound_end2` in `content/app.tex:284-286`) of `arXiv:2307.05352v3`.
- **Note**: In Appendix B, `eq:first_summ` (`content/app.tex:281`) writes
  $$
  \sqrt{\mathrm{E}\Bigl[\mathrm{E}_{p_{\bm{\theta}}(\bm{z}\mid\bm{y})}\bigl[\bigl(\|\bm{z} - \bar{\bm{\mu}}\|_2 + \|\bar{\bm{\mu}} - \bm{\mu}_{\bm{\phi}}\|_2\bigr)^2\bigr]\Bigr]}
  $$
  where both the posterior mean $\bar{\bm{\mu}} = \mathrm{E}_{p_{\bm{\theta}}(\bm{z}\mid\bm{y})}[\bm{z}]$ and the posterior covariance $\bar{\bm{C}} = \mathrm{Cov}_{p_{\bm{\theta}}(\bm{z}\mid\bm{y})}(\bm{z})$ depend on the random observation $\bm{y}$. Applying the triangle inequality in $L^2(P_{\bm{y}} \otimes p_{\bm{\theta}}(\cdot \mid \bm{y}))$ gives
  $$
  \sqrt{\mathrm{E}\bigl[\mathrm{tr}(\bar{\bm{C}})\bigr]} + \sqrt{\mathrm{E}\bigl[\|\bar{\bm{\mu}} - \bm{\mu}_{\bm{\phi}}(\bm{y})\|_2^2\bigr]},
  $$
  with an outer expectation $\mathrm{E}[\cdot]$ over $\bm{y}$ inside $\sqrt{\mathrm{tr}(\bar{\bm{C}})}$. Both `eq:bound_end2` and `eq:cme_bound_exp` omit this outer expectation, leaving an unaveraged pointwise posterior covariance trace $\mathrm{tr}(\bm{C}_{p_{\bm{\theta}}(\bm{z}\mid\bm{y})})$ on the right-hand side of a bound whose left-hand side is averaged over $\bm{y}$.
- **Formalization**:
  - [`cme_mapVae_expected_dist_le`](Papers/arxiv_2307_05352/CmeBound.lean) proves the amended bound with $\sqrt{\mathrm{E}[\mathrm{tr}(\bm{C}_{p_{\bm{\theta}}(\bm{z}\mid\bm{y})}(\bm{y}))]}$, derived via [`sqrt_integral_norm_sub_sq_le_posterior`](Papers/arxiv_2307_05352/CmeBoundMoments.lean).
  - [`cme_mapVae_expected_dist_le_of_const_trace`](Papers/arxiv_2307_05352/CmeBound.lean) recovers the literal unaveraged expression in the special case where $\mathrm{tr}(\bm{C}_{p_{\bm{\theta}}(\bm{z}\mid\bm{y})}(\bm{y}))$ is almost surely constant in $\bm{y}$.
- **Counterexample**: [`exists_counterexample_unaveraged_cme_bound`](Papers/arxiv_2307_05352/CmeBoundExamples.lean) constructs an explicit one-dimensional probability space ($N = N_L = 1$, $\varsigma = 1$, $\bm{z} \sim \mathcal{N}(0, 1)$, decoder mean $f_{\bm{\theta},1}(z) = 3|z|$, decoder covariance $f_{\bm{\theta},2}(z) = 1$, encoder mean $\bm{\mu}_{\bm{\phi}}(y) = 0$) satisfying every hypothesis of Theorem 1 (`cor:cme_bound`), for which:
  - on the measurable positive-probability event $\{\omega \mid \mathrm{Re}(y(\omega)) \le 0\}$, the posterior covariance trace satisfies $\mathrm{tr}(\bm{C}_{p_{\bm{\theta}}(\bm{z}\mid\bm{y})}(y(\omega))) \le \tfrac{1}{10}$ (via a Gaussian tilt bound and Chebyshev's integral inequality), so $\sqrt{\mathrm{tr}(\bm{C}_{p_{\bm{\theta}}(\bm{z}\mid\bm{y})}(y(\omega)))} < \tfrac{1}{2}$;
  - meanwhile $(C_1 L_1 + C_2 L_2) = \tfrac{3}{2}$, the first-moment mismatch vanishes a.e. by oddness of $z$ in the posterior, the left-hand side of `eq:cme_bound_exp` is at least $\tfrac{3}{2}\cdot\tfrac{2}{\sqrt{2\pi}} > \tfrac{3}{4}$, and the left-hand side of `eq:bound_end2` equals $1 > \tfrac{1}{2}$. Hence both unaveraged inequalities strictly fail on a positive-probability event.

---

### 2. Inverted Wiener Filter Entries in Fast Conditional LMMSE Evaluation (Section IV-B, `eq:lmmse-vae-simple`)

- **Source location**: Section IV-B, display `eq:lmmse-vae-simple` (`content/practical.tex:171-174`) of `arXiv:2307.05352v3`.
- **Note**: Under unitary $\bm{Q}$, unitary pilot operator $\bm{A}$, and $\bm{C}_{\bm{\theta}}(\bm{z}) = \bm{Q}^{\mathrm{H}} \mathrm{diag}(\bm{c}_{\bm{\theta}}(\bm{z})) \bm{Q}$ with $\bm{\Sigma} = \varsigma^2 \mathbf{I}$, substituting into the conditional LMMSE formula (`eq:lmmse-vae`) yields
  $$
  \bm{C}_{\bm{\theta}}(\bm{z})\bm{A}^{\mathrm{H}}\bigl(\bm{A}\bm{C}_{\bm{\theta}}(\bm{z})\bm{A}^{\mathrm{H}} + \varsigma^2 \mathbf{I}\bigr)^{-1}
  = \bm{Q}^{\mathrm{H}}\mathrm{diag}\!\bigl(\bm{c}_{\bm{\theta}}(\bm{z}) \odot (\bm{c}_{\bm{\theta}}(\bm{z}) + \varsigma^2 \bm{1})^{-1}\bigr)\bm{Q}\bm{A}^{\mathrm{H}},
  $$
  whose $i$-th diagonal filter entry is $c_{\bm{\theta},i}(\bm{z}) / (c_{\bm{\theta},i}(\bm{z}) + \varsigma^2) = (1 + \varsigma^2 c_{\bm{\theta},i}(\bm{z})^{-1})^{-1}$ (for $c_{\bm{\theta},i}(\bm{z}) > 0$). Display `eq:lmmse-vae-simple` instead prints $\mathrm{diag}(\bm{1} + \bm{c}_{\bm{\theta}}(\bm{z}) \odot \varsigma^{-2}\bm{1})$, which omits both the outer inversion and the reciprocal on $\bm{c}_{\bm{\theta}}(\bm{z}) \odot \varsigma^{-2}\bm{1}$.
- **Formalization**: [`condLmmseGain_spectralCov_unitary`](Papers/arxiv_2307_05352/ChannelEstimation.lean) and [`condLmmse_spectralCov_unitary`](Papers/arxiv_2307_05352/ChannelEstimation.lean) establish the exact diagonalized Wiener filter with entries $c_i (c_i + \varsigma^2)^{-1}$ (valid for all $c_i \ge 0$ and $\varsigma > 0$), and [`wienerFilter_diag_eq`](Papers/arxiv_2307_05352/ChannelEstimation.lean) records its equality with $(1 + \varsigma^2 c_i^{-1})^{-1}$ when $c_i \ne 0$.
- **Counterexample**: [`exists_counterexample_eq_lmmse_vae_simple`](Papers/arxiv_2307_05352/ChannelEstimation.lean) exhibits the $1 \times 1$ unitary-DFT instance $\bm{Q} = \bm{A} = \bm{F}_1 = 1$, $\bm{\mu}_{\bm{\theta}} = 0$, $\bm{c}_{\bm{\theta}} = 1$, $\varsigma = 1$, and $\bm{y} = [1]$, where the true conditional LMMSE estimator evaluates to $[\tfrac{1}{2}]$ while the printed expression in `eq:lmmse-vae-simple` evaluates to $[2]$.

## Source & Attribution

- **Title**: *Leveraging Variational Autoencoders for Parameterized MMSE Estimation*
- **Author(s)**: Michael Baur, Benedikt Fesl, Wolfgang Utschick
- **Copyright**: Copyright © 2023 Michael Baur, Benedikt Fesl, Wolfgang Utschick (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.05352 (`arXiv:2307.05352v3`); DOI: https://doi.org/10.1109/TSP.2024.3439097; arXiv eess.SP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized scope**: All mathematical definitions, derivations, theorems, and channel-estimation formulations in the compiled source (`main.tex` -> `content/{def,introduction,system,model,practical,results,conclusion,app}.tex` up to `\end{document}`), covering Sections II–IV and Appendices A–B. Two statement discrepancies found in the compiled source (`cor:cme_bound`/`eq:cme_bound_exp`/`eq:bound_end2` and `eq:lmmse-vae-simple`) are amended in the main theorems and refuted in their literal printed form by verified counterexamples documented in `## Formalization Notes`.
- **Outside mathematical theorem scope**: The empirical neural-network architecture diagram (`fig:vae_layers`) and experimental simulation plots/NMSE curves in Section V (`content/results.tex`, Figs. 3–12) are empirical evaluations rather than mathematical theorems and are not formalized. Commented-out LaTeX source (`th:cme_bound`, `app:cme_bound`) excluded from compilation is likewise excluded.

## Module Map

| Module | Source correspondence | Key declarations |
|:--- |:--- |:--- |
| [`Papers/arxiv_2307_05352/`](Papers/arxiv_2307_05352/) | Full compiled paper (`arXiv:2307.05352v3`) | Public umbrella re-exporting all 9 modules |
| [`Defs.lean`](Papers/arxiv_2307_05352/Defs.lean) | `content/{system,model,practical,app}.tex` | `linearObservation`, `bayesianMse`, `cgDecoderKernel`, `vaeElbo`, `condLmmse`, `mapVaeEstimator`, `spectralCov`, `circulantDftCov`, `blockCirculantDftCov`, `spatialCovMatrix`, `multipathChannelMatrix`, `genieCovEstimator`, `globalCovEstimator`, `lsEstimator` |
| [`VaePreliminaries.lean`](Papers/arxiv_2307_05352/VaePreliminaries.lean) | Section II (`content/system.tex`), `eq:vae-estimator-mu` | `bayesianMse_eq_cme_add`, `bayesianMse_eq_condExp_iff`, `condExp_signal_ae_eq_bayesPosteriorMean`, `log_cgMarginalDensity_eq_vaeElbo_add_klDiv`, `vaeElbo_le_log_cgMarginalDensity`, `isMaxOn_multivariateGaussianPDFReal_variationalEncoder_iff`, `toReal_klDiv_variationalEncoder_latentPrior` |
| [`ConditionalGaussian.lean`](Papers/arxiv_2307_05352/ConditionalGaussian.lean) | Section III-A/C (`content/model.tex`), Appendix A (`content/app.tex`) | `condExp_signal_eq_tower`, `condLmmseInfo_eq_condLmmse`, `condExp_signal_given_latent_obs`, `condExp_signal_given_obs_eq_condExp_condLmmse`, `vaeReal_obs_condLaw`, `mcVaeEstimator_one_zero_noise`, `integral_mcVaeEstimator_eq`, `integral_norm_mcVaeEstimator_sub_sq_eq` |
| [`CmeBoundAlgebra.lean`](Papers/arxiv_2307_05352/CmeBoundAlgebra.lean) | Section III-D, Appendix B (`eq:push_through`–`eq:bound_spectral_norm`) | `push_through_cov_resolvent`, `resolvent_diff_identity`, `condLmmse_sub_mapVaeEstimator_eq`, `smallestEigenvalue_lipschitz`, `l2_opNorm_gamma_inv_eq`, `l2_opNorm_one_sub_gamma_inv_mul` |
| [`CmeBoundMoments.lean`](Papers/arxiv_2307_05352/CmeBoundMoments.lean) | Appendix B (`eq:bound_noise_vec`–`eq:bound_end2`) | `integral_norm_sq_complexGaussianEuclidean_isotropic`, `posteriorLatentMean_ae_eq_condExp`, `integral_trace_posteriorLatentCov_eq`, `sqrt_integral_norm_sub_sq_le_posterior`, `memLp_two_signal_of_cgDecoderKernel` |
| [`CmeBound.lean`](Papers/arxiv_2307_05352/CmeBound.lean) | Section III-D (`cor:cme_bound`, `eq:cme_bound_exp`, `eq:c1_c2_exp`), Appendix B | `cme_mapVae_expected_dist_le`, `cme_mapVae_expected_dist_le_of_const_trace`, `cme_eq_mapVae_ae_of_deterministic_latent`, `tendsto_snrFactorC2_atTop`, `tendsto_snrFactorC1_nhdsGT_zero` |
| [`CmeBoundExamples.lean`](Papers/arxiv_2307_05352/CmeBoundExamples.lean) | Section III-D (`cor:cme_bound`), Appendix B (`eq:bound_end2`) | `exists_fin2_cme_mapVae_model`, `exists_counterexample_unaveraged_cme_bound` |
| [`StructuredCovariances.lean`](Papers/arxiv_2307_05352/StructuredCovariances.lean) | Section III-B (`eq:circulant`), Section IV/IV-A (`eq:system-mimo`–`eq:loss_training`, Table I) | `kroneckerDftMatrix_mem_unitaryGroup`, `vec_mimoObservation_eq`, `blockCirculantDftCov_one_left_eq_circulantDftCov`, `posDef_spectralCov`, `spectralCov_inv`, `det_smul_spectralCov`, `negDecoderLogLikelihood_spectralCov`, `neg_vaeElbo_vaeNoisyBatchLoss_eq`, `neg_vaeElbo_vaeGenieBatchLoss_eq`, `neg_vaeElbo_vaeRealBatchLoss_eq` |
| [`ChannelEstimation.lean`](Papers/arxiv_2307_05352/ChannelEstimation.lean) | Section IV-B/C/D (`eq:lmmse-vae-simple`, `eq:ccm-3gpp`, `eq:genie-cov`, `eq:global-cov`) | `lsObservation_eq_add_rotated_noise`, `hasLaw_conjTranspose_mulVec_isotropic`, `condLmmse_spectralCov_unitary`, `exists_counterexample_eq_lmmse_vae_simple`, `posSemidef_spatialCovMatrix`, `posSemidef_kronecker_spatialCov`, `multipathChannelMatrix_norm_le`, `posSemidef_sampleCovMatrix`, `genieCovEstimator_eq_condLmmse`, `globalCovEstimator_eq_condLmmse` |

## Upstream Carrier Reuse

- **Proper complex Gaussians & Euclidean moments**: `TauCeti.Probability.properComplexGaussianMeasure`, `properComplexGaussianPDFReal`, `TauCeti.covMatrix`, `TauCeti.integral_norm_sub_sq_eq_norm_integral_sub_sq_add_trace_covMatrix`
- **Real multivariate Gaussians, conditional distributions & KL**: `ProbabilityTheory.multivariateGaussian`, `ProbabilityTheory.condDistrib`, `MeasureTheory.condExp`, `InformationTheory.klDiv`, `InformationTheory.toReal_klDiv_multivariateGaussian`, `ProbabilityTheory.integral_norm_sub_condExp_sq_le`
- **Matrix norms, eigenvalues, DFT & Woodbury identities**: `Matrix.instL2OpNormedRing`, `Matrix.IsHermitian.eigenvalues₀`, `Matrix.IsHermitian.l2_opNorm_eq_norm_eigenvalues`, `Matrix.dftMatrix`, `Matrix.vec`, `Matrix.kronecker_mulVec_vec`, `Matrix.woodbury_inv_mul_eq`, `Matrix.inv_sub_inv_eq_inv_mul_sub_mul_inv'`

## Building & Verification

```bash
lake build
lake exe axioms --module Papers.arxiv_2307_05352
```
