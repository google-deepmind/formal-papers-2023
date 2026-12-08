# Trade-Off Between Predictive Performance and FDR Control for High-Dimensional Gaussian Model Selection

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Perrine Lacroix and Marie-Laure Martin, *"Trade-off between predictive
performance and FDR control for high-dimensional Gaussian model selection"*, `arXiv:2302.01831`
(staged LaTeX source `Revision_ArXiv.tex`).

## Formalization Notes

The notes below record statement discrepancies encountered while formalizing Perrine Lacroix and
Marie-Laure Martin, *Trade-off between predictive performance and FDR control for high-dimensional
Gaussian model selection*, `arXiv:2302.01831` (staged LaTeX source `Revision_ArXiv.tex`).

### 1. Section 2 (lines 237–240): Parameter Uniqueness of Constrained Least Squares When $n < p$

#### Source statement (`arXiv:2302.01831`, `Revision_ArXiv.tex`, lines 236–240)

For each model $m \in \mathcal{M} = \{m_0, m_1, \dots, m_q\}$ with $q = \min(n, p)$ and
$(X_1, \dots, X_q)$ linearly independent in $\mathbb{R}^n$, Section 2 defines the least-squares
estimator onto $m$ by
$$\hat{\beta}_m = \underset{\{\beta,\, X\beta \in m\}}{\mathrm{arg\,min}} \left\{ \|Y - X\beta\|_2^2 \right\}$$
over $\beta \in \mathbb{R}^p$ and states: *"With the definition of $q$ and properties on the family
$(X_1, \dots, X_q)$, $\hat{\beta}_m$ is unique for each $m \in \mathcal{M}$."*

#### Analysis

Because $X : \mathbb{R}^p \to \mathbb{R}^n$ is a linear map from a $p$-dimensional space to an
$n$-dimensional space:

- When $p \le n$, we have $q = p$, so linear independence of $(X_1, \dots, X_q)$ implies
  $\ker(X) = \{0\}$, and the constrained minimizer $\hat{\beta}_m \in \mathbb{R}^p$ is indeed unique
  for every $m \in \mathcal{M}$.
- In the high-dimensional regime $n < p$, rank-nullity forces $\dim(\ker(X)) \ge p - n \ge 1$. For
  any $\beta \in \mathbb{R}^p$ satisfying $X\beta = \Pi_m Y$ and any nonzero $\delta \in \ker(X)$,
  the shifted parameter vector $\beta + \delta \ne \beta$ satisfies
  $X(\beta + \delta) = X\beta = \Pi_m Y \in m$ and achieves the identical minimum residual norm
  $\|Y - X(\beta + \delta)\|_2^2 = \|Y - \Pi_m Y\|_2^2$. Thus the unconstrained set of minimizers in
  $\mathbb{R}^p$ is an affine translate of $\ker(X)$ rather than a singleton whenever $n < p$.

All theoretical criteria, predictive risks, and false discovery rate formulas in Sections 2–6
depend on $\hat{\beta}_m$ solely through the fitted vector $X\hat{\beta}_m = \Pi_m Y$, which is
always uniquely determined, or through coordinates restricted to the active candidate indices
$\{1, \dots, q\}$ (or $\{1, \dots, D_m\}$), on which $(X_1, \dots, X_q)$ is linearly independent.

#### Lean counterexample and amended statements (`Papers/arxiv_2302_01831/Model.lean`)

- **Set of unconstrained minimizers**: `Papers.arxiv_2302_01831.olsMinimizers` models the exact
  set $\{\beta \in \mathbb{R}^p: X\beta \in m \text{ and } \forall \beta',\, X\beta' \in m \implies
  \|Y - X\beta\|_2^2 \le \|Y - X\beta'\|_2^2\}$.
- **General $n < p$ non-uniqueness**: `Papers.arxiv_2302_01831.exists_ne_mem_olsMinimizers_of_lt`
  proves that for every $n < p$, every $X$ with linearly independent leading columns
  `firstCol X`, every $m \in \mathcal{M}$, and every $Y \in \mathbb{R}^n$, there exist
  $\beta_1, \beta_2 \in \mathrm{olsMinimizers}(X, Y, m)$ with $\beta_1 \ne \beta_2$.
- **Concrete high-dimensional counterexample satisfying all standing assumptions**:
  `Papers.arxiv_2302_01831.olsMinimizers_nonunique_fin2_fin3_witness` exhibits $n = 2 < 3 = p$,
  $$X_0 = \begin{pmatrix} 1 & 0 & 1 \\ 0 & 1 & 0 \end{pmatrix}, \qquad \beta_0 = (2, 0, 0)^\top, \qquad Y = (0, 0)^\top, \qquad m_1 = \mathrm{Span}(X_{0,1}),$$
  verifies linear independence of $(X_{0,1}, X_{0,2})$, ordered support of $\beta_0$,
  $m^* \in \mathcal{M}$, and $D_{m^*} = 1 < 2 = \min(2, 3)$, and proves that both $(0, 0, 0)^\top$
  and $(1, 0, -1)^\top$ belong to `olsMinimizers X₀ 0 (nestedModel X₀ 1)` with
  $(0, 0, 0)^\top \ne (1, 0, -1)^\top$.
- **Sharp repaired uniqueness theorems**:
  1. `Papers.arxiv_2302_01831.olsMinimizers_eq_singleton_of_le`: when $p \le n$ and `firstCol X`
     is linearly independent, `olsMinimizers X y m = {olsEstimator X y m}` is a singleton.
  2. `Papers.arxiv_2302_01831.designVec_eq_starProjection_of_mem_olsMinimizers`: for all $(n, p)$
     and every $\beta \in \mathrm{olsMinimizers}(X, Y, m)$, the fitted response vector is uniquely
     $X\beta = \Pi_m Y$.
  3. `Papers.arxiv_2302_01831.eq_olsEstimator_of_mem_olsMinimizers_of_support`: for all $(n, p)$,
     `olsEstimator X y m` is the unique minimizer in `olsMinimizers X y m` supported on coordinates
     $< \min(n, p)$ (and vanishes on coordinates $\ge D_m$ by
     `olsEstimator_eq_zero_of_modelDim_le`).

## Source & Attribution

- **Title**: *Trade-off between predictive performance and FDR control for high-dimensional Gaussian model selection*
- **Author(s)**: Perrine Lacroix, Marie-Laure Martin
- **Copyright**: Copyright © 2023 Perrine Lacroix, Marie-Laure Martin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.01831 (`arXiv:2302.01831v4`, staged source `Revision_ArXiv.tex`); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, observable calibration quantities, propositions, theorems,
corollaries, theoretical remarks, and proofs in Sections 1–6 of `arXiv:2302.01831`
(`Revision_ArXiv.tex`) are formalized under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`), with zero external megatheorems and zero unproven conjecture hypotheses:

- **Unconditional Gaussian criterion injectivity**: Proposition 3.1 and Theorem 3.2 in the paper
  assume that the penalized criterion $\mathrm{crit}_K$ is injective on the nested collection
  $\mathcal{M}$. Under the paper's standing isotropic Gaussian noise assumption
  $\varepsilon \sim \mathcal{N}(0, \sigma^2 I_n)$ ($\sigma > 0$) and linear independence of the
  first $q = \min(n, p)$ columns of $X$, almost-sure injectivity of $\mathrm{crit}_K$ on
  $\mathcal{M}$ is proved directly (`ae_injOn_crit`), so all Gaussian FDR factorizations,
  non-asymptotic bounds, and asymptotic theorems hold without an external injectivity hypothesis
  (while the deterministic/general-measure decomposition under almost-sure injectivity is also
  provided via `fdr_selectedModel_eq_sum_prob_crit_of_ae_injOn`).
- **Simulation sections**: Empirical R simulation studies, Monte Carlo tables, and numerical curves
  in Subsections 4.3–4.4 and Section 7 are empirical illustrations rather than deductive theorems;
  the underlying mathematical quantities — the predictive risk difference identity (Eq. (4.1)),
  observable prediction-difference statistic $\widehat{\mathrm{diff\text{-}PR}}$ (Eq. (4.2)),
  plug-in upper bound $B(K, \hat{\beta}_{\hat{m}(4)}, \hat{\sigma}^2)$, and finite-grid
  hyperparameter calibration rule (Algorithm 1) — are formalized in `Model.lean`,
  `FDRDecomposition.lean`, and `GaussianBounds.lean`.
- **Formalization notes**: One statement discrepancy regarding unconstrained parameter uniqueness of
  $\hat{\beta}_m \in \mathbb{R}^p$ when $n < p$ (Section 2, lines 237–240) is documented with a
  compiling counterexample and sharp amended theorems in `## Formalization Notes`.

## Section-to-Module Mapping

All declarations reside in `namespace Papers.arxiv_2302_01831` and are re-exported by the
umbrella module `Papers/arxiv_2302_01831/`.

| Paper section (`arXiv:2302.01831`, `Revision_ArXiv.tex`) | Lean module | Main declarations |
|:--- |:--- |:--- |
| Section 1 (Eqs. (1.1), (1.4)) & Section 2 (Eqs. (2.1)–(2.3), OLS, FDP, FDR) | `Papers/arxiv_2302_01831/Model.lean` | `designCol`, `firstCol`, `designVec`, `nestedModel`, `modelCollection`, `modelDim`, `trueModel`, `IsOrderedSupport`, `IsAdaptedOrthonormalBasis`, `exists_isAdaptedOrthonormalBasis`, `olsMinimizers`, `olsEstimator`, `olsMinimizers_eq_singleton_of_le`, `exists_ne_mem_olsMinimizers_of_lt`, `olsMinimizers_nonunique_fin2_fin3_witness`, `penalty`, `crit`, `selectedModel`, `predictiveRisk`, `expectedPredError`, `varsInModel`, `falsePositives`, `fdp`, `fdr`, `fdr_eq_zero_of_modelDim_eq_min`, `gaussianNoiseLaw`, `hasLaw_inner_response`, `iIndepFun_inner_response` |
| Subsection 3.2.1 (Eq. (3.1), Proposition 3.1, Eqs. (3.2)–(3.3)) & Subsection 6.1 (Lemmas 6.1–6.2) | `Papers/arxiv_2302_01831/FDRDecomposition.lean` | `norm_sub_olsEstimator_sq_sub_of_le`, `norm_sub_olsEstimator_sq_sub_of_ge`, `crit_nestedModel_lt_iff_of_lt`, `crit_nestedModel_lt_iff_of_gt`, `ae_injOn_crit`, `fdr_selectedModel_eq_sum_prob_crit`, `termP_eq_prob_iid`, `fdr_selectedModel_eq_sum_termP_mul_termQ`, `fdr_selectedModel_eq_sum_termP_mul_termQ_of_isOrderedSupport`, `termP_pos`, `tendsto_termP_atTop` |
| Subsection 3.2.2 (Theorem 3.2, Eq. (3.4)), Section 5 ($D_{m^*} = q$), & Subsection 6.2 (Lemma 6.3, Eqs. (6.2), (6.6)) | `Papers/arxiv_2302_01831/GaussianBounds.lean`, `Papers/arxiv_2302_01831/MainResults.lean` | `stdNormalCDF`, `chiSqCDF`, `lowerG`, `lowerH`, `lowerF`, `upperFNoiseMax`, `upperFSignalMax`, `upperF`, `fdrLowerBound`, `fdrUpperBound`, `recurrenceLowerEvent`, `prob_recurrenceLower_le`, `lowerF_le_termQ`, `termQ_le_upperF`, `fdrLowerBound_eq_zero_of_min_le`, `fdrUpperBound_eq_zero_of_min_le`, `fdrLowerBound_le_fdr_selectedModel`, `fdr_selectedModel_le_fdrUpperBound`, `fdr_selectedModel_mem_Icc_bounds`, `fdr_mem_Icc_bounds_of_isMin` |
| Subsection 3.2.3 (Corollary 3.3) & Subsection 6.3 (Lemma 6.4, Eq. (6.7)) | `Papers/arxiv_2302_01831/GaussianBounds.lean`, `Papers/arxiv_2302_01831/MainResults.lean` | `erfc_eq_two_mul_one_sub_cdf_half`, `kschischang_erfc_lower`, `kschischang_erfc_upper`, `kschischang_le_lowerF`, `kschischangFDRLowerBound`, `kschischangFDRLowerBound_pos`, `kschischangFDRLowerBound_le_fdr_selectedModel`, `fdr_selectedModel_pos` |
| Subsection 3.2.4 (Corollary 3.4, Eqs. (3.5)–(3.7), Remarks 3.6–3.7, Eq. (3.8)) & Subsection 6.4 (Laurent–Massart Eq. (6.9), Eqs. (6.10)–(6.11)) | `Papers/arxiv_2302_01831/GaussianBounds.lean`, `Papers/arxiv_2302_01831/MainResults.lean` | `laurent_massart_chiSquaredMeasure`, `laurent_massart_of_hasLaw_chiSquared`, `upperF_le_exp_sub_modelDim`, `upperF_le_exp_noise`, `upperF_le_exp_signal_tight`, `upperF_le_exp_signal`, `tendsto_fdr_selectedModel_atTop`, `fdr_selectedModel_isLittleO_exp`, `exists_exp_le_fdr_selectedModel_atTop`, `large_deviation_log_fdr_selectedModel`, `liminf_div_mul_log_fdr_ge`, `limsup_div_mul_log_fdr_le`, `log_fdr_selectedModel_isEquivalent_neg_half_mul`, `fdr_selectedModel_isLittleO_exp_joint` |
| Subsection 3.3 (Corollary 3.5) & Subsection 6.5 | `Papers/arxiv_2302_01831/MainResults.lean` | `lowerGOrth`, `lowerHOrth`, `lowerFOrth`, `upperFOrth`, `fdrLowerBoundOrth`, `fdrUpperBoundOrth`, `fdr_selectedModel_mem_Icc_bounds_orth`, `fdr_selectedModel_mem_Icc_bounds_orth_of_isOrderedSupport`, `fdr_selectedModel_mem_Icc_bounds_orth_of_le`, `highDimExample_joint_verification` |
| Subsections 4.1–4.2 (Eqs. (4.1)–(4.2), Algorithm 1) | `Papers/arxiv_2302_01831/Model.lean`, `Papers/arxiv_2302_01831/FDRDecomposition.lean`, `Papers/arxiv_2302_01831/GaussianBounds.lean` | `expectedPredError_selectedModel_sub_eq`, `estimatedDiffPR`, `estimatedDiffPR_eq_norm_sq`, `integrable_estimatedDiffPR`, `calibratedSetI1`, `calibratedSetI2`, `calibrateKGrid`, `estimatedFDRUpperBound`, `algoCalibratedSetI1`, `algoCalibrateKGrid` |

## Verification

To build and check all modules and axioms from the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2302_01831'
lake exe axioms --module 'Papers.arxiv_2302_01831'
```
