# Review of Ensemble Gradients for Robust Optimisation (`arXiv:2304.12136v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All notes below refer to the compiled LaTeX source
`EnOpt-review.tex` of Patrick N. Raanes, Andreas S. Stordal, and
Rolf J. Lorentzen, *Review of ensemble gradients for robust optimisation*, `arXiv:2304.12136v1`.

1. **Appendix A (Centring, lines 1513–1517): variance of the known-mean
   cross-covariance estimator for constant $f(u) = \beta$.**
   - *Source statement (`arXiv:2304.12136v1`)*: for constant $f(u) = \beta$, the known-mean
     estimator $\frac{1}{N} \sum_n f(u_n) (u_n - \mu) = \beta (\bar{u} - \mu)$ is stated to have
     variance $\beta C_{f, u} / N$.
   - *Discrepancy*: because $f(u) = \beta$ is constant, the cross-covariance $C_{f, u}$ is
     identically $0$, whereas $\mathrm{Var}(\beta (\bar{u} - \mu)) = \beta^2 \mathrm{Var}(u) / N =
     \beta^2 C_u / N$ (scaling as $\beta^2$ times the input variance $C_u$, not $\beta C_{f, u}$).
   - *Lean counterexample*: `Papers.arxiv_2304_12136.knownMeanCrossCov_const_variance_erratum`
     in `Papers/arxiv_2304_12136/CentringAndVariance.lean` (for $u_1, u_2 \sim \mathcal{N}(0, 1)$
     i.i.d. and $\beta = 2$, $\mathrm{Var}(\beta (\bar{u} - \mu)) = 2 \neq 0 =
     \beta C_{f, u} / N$).
   - *Amended statement*: `Papers.arxiv_2304_12136.variance_knownMeanCrossCov_const_scalar`
     proves $\mathrm{Var}(\beta (\bar{u} - \mu)) = \beta^2 \sigma^2 / N$ for pairwise independent,
     square-integrable samples with common mean $\mu$ and variance $\sigma^2$.

2. **Appendix A (Centring, lines 1519–1531): sign of $\beta$ in the known-mean
   cross-covariance expansion for linear $f(u) = \alpha u + \beta$.**
   - *Source statement (`arXiv:2304.12136v1`)*: for $f(u) = \alpha u + \beta$, the known-mean
     estimator (Eq. (2)) is written as
     $\frac{\alpha}{N} \sum_n (u_n - \mu)^2 + (\alpha \mu - \beta) (\bar{u} - \mu)$, and the true
     mean $\eta = \mathbb{E}[f(u)]$ is correspondingly written as $\alpha \mu - \beta$.
   - *Discrepancy*: expanding $\alpha u_n + \beta = \alpha (u_n - \mu) + (\alpha \mu + \beta)$
     yields $\frac{\alpha}{N} \sum_n (u_n - \mu)^2 + (\alpha \mu + \beta) (\bar{u} - \mu)$, with
     $\eta = \mathbb{E}[\alpha u + \beta] = \alpha \mu + \beta$ rather than $\alpha \mu - \beta$.
   - *Lean counterexample*: `Papers.arxiv_2304_12136.knownMeanCrossCov_linear_sign_erratum` in
     `Papers/arxiv_2304_12136/CentringAndVariance.lean` (for $\alpha = 1$, $\beta = 1$, $\mu = 0$,
     $u = (1, 1)$, the known-mean estimator equals $2$, whereas the printed formula with
     $\alpha \mu - \beta$ evaluates to $0$).
   - *Amended statement*: `Papers.arxiv_2304_12136.knownMeanCrossCov_linear_scalar` proves the
     exact expansion with $+ (\alpha \mu + \beta) (\bar{u} - \mu)$.

3. **Appendix C (StoSAG as variance reduction, lines 1595–1599): correlation threshold for
   variance reduction.**
   - *Source statement (`arXiv:2304.12136v1`)*: with $r \coloneqq \sqrt{\mathrm{Var}(b) /
     \mathrm{Var}(a)}$, the improvement $\mathrm{Var}(a) - \mathrm{Var}(a - b)$ is stated to be
     positive if the linear correlation satisfies $\rho \ge \frac{1}{2 r}$.
   - *Discrepancy*: by the paper's own subsequent formula (lines 1640–1642),
     $(\mathrm{Var}(a) - \mathrm{Var}(a - b)) / \mathrm{Var}(a) = r (2 \rho - r)$, which is
     strictly positive if and only if $\rho > r / 2$ (and nonnegative iff $\rho \ge r / 2$),
     rather than $\rho \ge 1 / (2 r)$. (The printed inequality corresponds to defining $r$ as the
     reciprocal ratio $\sqrt{\mathrm{Var}(a) / \mathrm{Var}(b)}$.)
   - *Lean counterexample*: `Papers.arxiv_2304_12136.variance_reduction_criterion_erratum` in
     `Papers/arxiv_2304_12136/CentringAndVariance.lean` (for $Z \sim \mathcal{N}(0, 1)$, $a = Z$,
     $b = 3 Z$, we have $r = 3$ and $\rho = 1 \ge 1 / 6 = 1 / (2 r)$, yet
     $\mathrm{Var}(a) - \mathrm{Var}(a - b) = 1 - 4 = -3 < 0$).
   - *Amended statement*: `Papers.arxiv_2304_12136.relativeVarianceImprovement_eq` proves
     $(\mathrm{Var}(a) - \mathrm{Var}(a - b)) / \mathrm{Var}(a) = r (2 \rho - r)$ and
     `Papers.arxiv_2304_12136.variance_reduction_pos_iff` proves
     $0 < \mathrm{Var}(a) - \mathrm{Var}(a - b) \iff r / 2 < \rho$.

## Source & Attribution

- **Title**: *Review of ensemble gradients for robust optimisation*
- **Authors**: Patrick N. Raanes, Andreas S. Stordal, Rolf J. Lorentzen
- **Copyright**: Copyright © 2023 Patrick N. Raanes, Andreas S. Stordal, Rolf J. Lorentzen
  (retained under the Creative Commons license below)
- **Source**: [https://arxiv.org/abs/2304.12136](https://arxiv.org/abs/2304.12136)
  (formalized version: `arXiv:2304.12136v1`, 2023-04-24)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) —
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (legal code:
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original work is provided without warranties of any kind
  (see Section 5 of CC BY 4.0 at
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2304_12136/` and
  `Papers/arxiv_2304_12136/`, together with this `README.md`, are an
  AI-generated formalization adapted from the source preprint. Mathematical statements and proofs
  have been translated and verified in Lean 4, with three minor formula discrepancies in Appendices
  A and C documented with counterexamples and repaired statements in `## Formalization Notes`. No endorsement by
  or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization verifies all analytical, algebraic, and probabilistic results from Sections 2–7
and Appendices A, C, and D of `arXiv:2304.12136v1` in Lean under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), without `sorry` or additional axioms. All declarations are
placed inside `namespace Papers.arxiv_2304_12136`.

Specifically:

- **Formalized in full**:
  - Section 2: unbiasedness of sample and known-mean cross-covariance estimators (`eq:ens_cov`,
    `eq:cov_estim_true_mean`, `eq:ens_cov2`); the Moore–Penrose Gram identity
    $A^{\mathsf{T}} (A A^{\mathsf{T}})^+ = A^+$ (`eq:pinv_identity`); equivalence of the ensemble
    regression gradient $\bar{\nabla} f = \bar{C}_{f, u} \bar{C}_u^+ = f(U) \tilde{U}^+$
    (`eq:ensgrad`); strong consistency $\bar{\nabla}^{(N)} f \xrightarrow{\mathrm{a.s.}}
    C_{f, u} C_u^{-1}$ (`eq:ensgrad_consistent`); multivariate Stein's lemma
    $\mathbb{E}[\nabla f(u)] = C_{f, u} C_u^{-1}$ (`eq:cov_grad`, `eq:ensgrad_lim`); implicit
    Gaussian blurring $\nabla_\theta \mathbb{E}[f(Z + \theta)] = \mathbb{E}[\nabla f(Z + \theta)]$
    (`eq:exp_grad_exp`); Figure 1's anisotropic Rastrigin objective; and preconditioning identities
    for affine objectives (Section 2.5).
  - Section 3: robust average objective (`eq:Loss`), analytic gradient (`eq:Grad`), and plain EnOpt
    gradient distributivity and strong consistency (`eq:ensgrad_Loss`, `eq:ensgrad_Loss_lim`).
  - Section 4: fragile mean-model gradient and strong consistency (`eq:grad_fragile1`,
    `eq:grad_fragile2`), paired gradient, expectation equivalence, and strong consistency
    (`eq:ensgrad_paired`, `eq:nested_and_joint_sample_averages`), and StoSAG gradient, zero-mean
    correction, and strong consistency (`eq:ensgrad_StoSAG`).
  - Section 5: deterministic coupling-function formulation of paired and StoSAG objectives
    (`eq:Loss_paired`, `eq:Loss_StoSAG`), total-derivative chain-rule decomposition (`eq:total`),
    and two-step mean- and variance-preserving orthogonal decorrelation (`sub:decorrelating`).
  - Section 6: operator distributivity (`eq:ensgrad_distributed`), generalized ratio-of-averages
    StoSAG (`eq:ensgrad_multiplex`), pooling-recovers-paired and hybrid generalized StoSAG
    identities (`sub:ratio_averages`), zero pooled parameter-control cross-covariance under equal
    sub-ensemble means, two-point ($N_m = 2$) covariance and cross-covariance identities
    (`eq:mean_cov2`, `eq:crosscov_m`), reduction to the two-sided gradient (`eq:ensgrad_2s`),
    mirrored specialization (`eq:ensgrad_mirrored`), and one-sided recovery of StoSAG under
    midpoint value mirroring (`eq:loss_mirrored`).
  - Section 7 (analytical properties): Tikhonov singular-value filter formula, and exact
    analytical behavior of the ensemble gradient estimators on Hermite polynomial test objectives
    of degrees $0, 1, 2$ (including why the fragile and plain LLS gradients agree identically for
    degree $2$).
  - Appendices A, C, and D: centring comparisons for constant and linear objectives
    (`sec:centring`), scalar and multivariate variance-reduction identities and sharp improvement
    criteria (`sec:variance_reduction`, `eq:var_reduction`), and the exact bilinear objective
    analysis (`sec:linear_example`, `eq:Loss_linear`, `eq:ensgrad_loss_linear`) together with a
    concrete $\mathbb{R}^2$ separation witness.
- **Outside formalization scope**: the large-scale Python/NumPy/SciPy Monte-Carlo simulation plots
  of Section 7 ($10^6$ random seeds across Hermite degrees $0$–$6$ and ensemble sizes) and the
  narrative literature review/commentary in Section 1, Section 8, and Appendix B.

## Section-to-Module Map

| Paper section / appendix | Lean module | Key declarations |
|:--- |:--- |:--- |
| §2.1, §2.2, §2.5 (linear algebra & covariance basics) | `Papers/arxiv_2304_12136/Defs.lean` | `transpose_mul_mul_transpose_pinv`, `sampleCrossCov`, `knownMeanCrossCov`, `ensembleGrad`, `sampleCrossCov_mul_sampleCov_pinv`, `ensembleGrad_mul_sampleCov`, `ensembleGrad_affine` |
| §3, §4, §5.3, §6, §7.1 (estimator definitions) | `Papers/arxiv_2304_12136/Estimators.lean` | `robustObjective`, `plainEnOptGrad`, `fragileGrad`, `pairedGrad`, `stosagGrad`, `decorrelateProject`, `decorrelateScale`, `decorrelateEnsemble`, `decorrelatedGrad`, `averageLLSGrad`, `generalizedStosagGrad`, `hybridStosagGrad`, `twoSidedGrad`, `mirroredGrad`, `tikhonovPinvSingular` |
| §3.1, §5 | `Papers/arxiv_2304_12136/DecouplingAndDecorrelation.lean` | `hasFDerivAt_robustObjective`, `hasFDerivAt_pairedObjective`, `pairedGrad_eq_scalarEnsembleGrad_pairedObjective`, `stosagGrad_eq_scalarEnsembleGrad_stosagObjective`, `sampleCov_decorrelateEnsemble_diag`, `baseRow_mul_pinv_decorrelateEnsemble_eq_zero` |
| §6, Appendix D | `Papers/arxiv_2304_12136/GeneralizedAndBilinear.lean` | `generalizedStosagGrad_eq_avg_ratio`, `pooledCrossCov_mul_pooledCov_pinv_eq_pairedGrad`, `pooledParamControlCrossCov_eq_zero_of_const_mean`, `generalizedStosagGrad_twoPoint_eq`, `twoSidedGrad_mirrored_eq`, `mirroredGrad_eq_stosagGrad_of_midpoint_avg`, `pairedGrad_bilinearLoss_fullRank`, `stosagGrad_bilinearLoss_fullRank`, `generalizedStosagGrad_bilinearLoss`, `hybridStosagGrad_bilinearLoss`, `decorrelatedGrad_bilinearLoss_fullRank`, `exists_bilinearLoss_fullRank_witness` |
| §2.1, §4.2, §4.3, Appendices A & C | `Papers/arxiv_2304_12136/CentringAndVariance.lean` | `integral_knownMeanCrossCov_eq`, `integral_sampleCrossCov_eq`, `variance_knownMeanCrossCov_const_scalar`, `sampleCrossCov_linear_scalar`, `knownMeanCrossCov_linear_scalar`, `integral_paired_avg_eq_unpaired_avg`, `integral_baseRow_mul_centered_transpose_eq_zero`, `variance_sub_eq`, `relativeVarianceImprovement_eq`, `variance_reduction_pos_iff`, `crossCovMatrix_sub_eq`, and the three formalization notes counterexamples |
| §2.3, §2.4 (consistency & blurring) | `Papers/arxiv_2304_12136/ConsistencyAndBlurring.lean` | `tendsto_sampleCrossCov_ae`, `tendsto_sampleCov_ae`, `tendsto_ensembleGrad_ae`, `hasFDerivAt_integral_translate`, `hasFDerivAt_gaussianBlurred` |
| §2.3 (`eq:cov_grad`, `eq:ensgrad_lim`) | `Papers/arxiv_2304_12136/MultivariateStein.lean` | `multivariate_stein_lemma_cov`, `multivariate_stein_lemma`, `tendsto_ensembleGrad_eq_integral_grad_ae` |
| §3.2, §4.1–§4.3 (robust estimator asymptotics) | `Papers/arxiv_2304_12136/RobustAsymptotics.lean` | `tendsto_plainEnOptGrad_ae`, `tendsto_fragileGrad_ae`, `tendsto_pairedGrad_ae`, `tendsto_stosagGrad_ae` |
| Fig. 1, §7 (analytical benchmarks) | `Papers/arxiv_2304_12136/Benchmarks.lean` | `rastriginObjective_nonneg`, `rastriginObjective_eq_zero_iff`, `hermiteTestLoss`, `plainEnOptGrad_hermiteTestLoss_zero`, `stosagGrad_hermiteTestLoss_one_fullRank`, `pairedGrad_hermiteTestLoss_one_fullRank`, `robustObjective_hermiteTestLoss_two_eq_fragile_add_const`, `fragileGrad_hermiteTestLoss_two_eq_plainEnOptGrad` |
| Umbrella | `Papers/arxiv_2304_12136/` | Re-exports all modules above |

## Building

```bash
lake build
```
