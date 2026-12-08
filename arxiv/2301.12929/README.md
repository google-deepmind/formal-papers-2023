# Can Persistent Homology Provide an Efficient Alternative for Evaluation of Knowledge Graph Completion Methods?

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Anson Bastos, Kuldeep Singh, Abhishek Nadgeri, Johannes Hoffart, Toyotaro Suzumura, and Manish Singh, *"Can Persistent Homology provide an efficient alternative for Evaluation of Knowledge Graph Completion Methods?"*, `arXiv:2301.12929v2` (2023).

## Formalization Notes

The notes below record two mathematical statement clarifications identified during the formalization of Anson Bastos, Kuldeep Singh, Abhishek Nadgeri, Johannes Hoffart, Toyotaro Suzumura, and Manish Singh, *"Can Persistent Homology provide an efficient alternative for Evaluation of Knowledge Graph Completion Methods?"*, `arXiv:2301.12929v2`.

---

### 1. Half-Line Orientation, Derivative Signs, Fixed-Variance Condition, and Cutoff Bounds in Lemma 4.1 / Theorem 4.3

- **Source location**: `main.tex` (`arXiv:2301.12929v2`), Section 4.2.4 (lines 443–465, Lemma 4.1 and Theorem 4.3) and Section 8.2 (lines 888–932 and 1065–1067, Lemma 8.1 and Theorem 8.1).
- **Statement notes**:
  1. **Half-line orientation and notation**: At lines 444–450 and 896, $D^+$ ($\mu$) denotes the positive-triple score distribution and $D^-$ ($\nu$) denotes the negative-triple score distribution, with $\mathrm{ER}(a) = \int_a^\infty D^-(x)\,dx$ and $\mathrm{PERM} = \int_{-\infty}^\infty D^+(x)\,\mathrm{ER}(x)\,dx$ (lines 455 and 891 inadvertently swap the labels $m_\nu$ and $m_\mu$). On the upper half-line $m_\mu \le m_\nu$, deviating $m_\nu$ above $m_\mu$ strictly increases both $\mathcal{KP}$ and $\mathrm{PERM}$ (and $\mathbb{E}[\mathrm{MR}]$), while strictly decreasing $\mathbb{E}[\mathrm{MRR}]$ and $\mathbb{E}[\mathrm{Hits@}N]$ (for $1 \le N \le M$). Conversely, on the lower half-line $m_\nu \le m_\mu$ (where positive triple scores exceed negative triple scores in expectation), deviating $m_\nu$ further below $m_\mu$ strictly *increases* $\mathcal{KP}$ while strictly *decreasing* $\mathrm{PERM}$ and $\mathbb{E}[\mathrm{MR}]$ (and strictly *increasing* $1 - \mathrm{PERM}$, $\mathbb{E}[\mathrm{MRR}]$, and $\mathbb{E}[\mathrm{Hits@}N]$).
  2. **Partial derivative signs**: Line 911 asserts $\partial \mathrm{PERM}/\partial \Sigma_\nu \le 0$ unconditionally, whereas for Gaussian laws with $v_\mu + v_\nu > 0$ the exact derivative is
     $$\frac{\partial \mathrm{PERM}}{\partial (\sigma_\nu^2)} = -\frac{m_\nu - m_\mu}{2(\sigma_\mu^2 + \sigma_\nu^2)^{3/2}}\,\varphi\!\left(\frac{m_\nu - m_\mu}{\sqrt{\sigma_\mu^2 + \sigma_\nu^2}}\right),$$
     which is strictly *positive* whenever $m_\nu < m_\mu$. Similarly, line 916 states $\partial W_2^2(\mu, \nu)/\partial m_\nu = 2|m_\mu - m_\nu| \ge 0$, whereas the true derivative is $2(m_\nu - m_\mu)$ (negative on $m_\nu < m_\mu$).
  3. **Fixed-variance condition**: Even on the upper half-line $m_\mu < m_\nu$ with equal positive and negative variances ($\sigma_\mu^2 = \sigma_\nu^2$), allowing the common variance to change preserves $\mathcal{KP} = |m_\mu - m_\nu|$ while strictly changing $\mathrm{PERM} = \Phi((m_\nu - m_\mu)/\sqrt{2\sigma^2})$, breaking global one-to-one correspondence unless variances are held fixed.
  4. **Cutoff condition for $\mathrm{Hits@}N$**: Strict monotone correspondence with $\mathbb{E}[\mathrm{Hits@}N]$ against $M$ i.i.d. negative candidates requires $1 \le N \le M$; at $N = 0$ ($\mathrm{Hits@}0 = 0$) and $N > M$ ($\mathrm{Hits@}N = 1$), $\mathbb{E}[\mathrm{Hits@}N]$ is constant across strictly separated $\mathcal{KP}$ values.
- **Lean verification**:
  - `Papers.arxiv_2301_12929.counterexample_lm_corr_kp_perm_lower_direction`: proves for $\mu = \mathcal{N}(0, 1)$, $\nu_1 = \mathcal{N}(-1, 1)$, $\nu_2 = \mathcal{N}(-2, 1)$ that $\mathcal{KP}(\mu, \nu_1) < \mathcal{KP}(\mu, \nu_2)$ while $\mathrm{PERM}(\mu, \nu_2) < \mathrm{PERM}(\mu, \nu_1)$ and $0 < \frac{\partial}{\partial \sigma_\nu^2}\mathrm{PERM}\big|_{\sigma_\nu^2 = 1}$.
  - `Papers.arxiv_2301_12929.counterexample_lm_corr_kp_perm_varying_variance`: proves for $(\mathcal{N}(0, 1), \mathcal{N}(1, 1))$ and $(\mathcal{N}(0, 4), \mathcal{N}(1, 4))$ that $\mathcal{KP}$ is identical while $\mathrm{PERM}(\mathcal{N}(0, 4), \mathcal{N}(1, 4)) < \mathrm{PERM}(\mathcal{N}(0, 1), \mathcal{N}(1, 1))$.
  - `Papers.arxiv_2301_12929.counterexample_hitsAt_cutoff_boundary`: proves for $M = 5$ and $N \in \{0, 6\}$ that $\mathbb{E}[\mathrm{Hits@}N]$ collapses across distinct $\mathcal{KP}$ values.
  - **Repaired/oriented statements**: `lm_corr_kp_perm_upper`, `lm_corr_kp_perm_lower`, `thm_corr_kp_ranking_upper`, and `thm_corr_kp_ranking_lower` fix $(v_\mu, v_\nu)$ and separate both half-lines explicitly (under $1 \le N \le M$ for $\mathrm{Hits@}N$).

---

### 2. Isotropic vs. Unequal Noise Variances and Density Substitution in Theorem 4.4 / Theorem 8.2

- **Source location**: `main.tex` (`arXiv:2301.12929v2`), Section 4.2.4 (lines 466–470, Theorem 4.4) and Section 8.2 (lines 1073–1113 and 1171, Theorem 8.2).
- **Statement notes**:
  1. **Unequal additive noise counterexamples ($W_2$ and $W_1$)**: Under *isotropic* additive zero-mean Gaussian noise ($\Sigma_{\mu_2} = \Sigma_{\mu_1} + \varepsilon I$, $\Sigma_{\nu_2} = \Sigma_{\nu_1} + \varepsilon I$ with common $\varepsilon \ge 0$) on positive diagonal covariances, the relative contraction bound holds with the sharper exponent $1/2$ (`stability_kp_univariate_isotropic_sqrt`, `stability_kp_multivariate_diagonal_isotropic_sqrt`), which implies the stated exponent $3/2$ in 1D (`thm_stability_kp_univariate_isotropic`) and $d/2 + 1$ in $d$ dimensions (`thm_stability_kp_multivariate_diagonal_isotropic`). However, when positive and negative score distributions receive *unequal* additive zero-mean noise ($\varepsilon_\mu \ne \varepsilon_\nu$), the relative bound $\Delta \mathcal{KP}/\mathcal{KP} \le \max(1 - |\Sigma_{\mu_1}\Sigma_{\mu_2}^{-1}|^{3/2}, 1 - |\Sigma_{\nu_1}\Sigma_{\nu_2}^{-1}|^{3/2})$ can fail for both $W_2$ and $W_1$ (and for both signed $\mathcal{KP}_1 - \mathcal{KP}_2$ and $|\mathcal{KP}_1 - \mathcal{KP}_2|$).
  2. **Proof-sketch determinant factor**: At line 1104 of `main.tex`, the compiled sketch substitutes $d\mu_1(x) = \det(\mathrm{diag}(-\mu_1 \Sigma_{\mu_1}^{-1}(x - m_{\mu_1})))\,dx$. In 1D, this factor equals the derivative $\mu_1'(x)$ of the Gaussian density rather than $\mu_1(x)$ itself, vanishing at $x = m_{\mu_1}$ and becoming strictly negative for $x > m_{\mu_1}$.
- **Lean verification**:
  - `Papers.arxiv_2301_12929.counterexample_stability_unequal_noise_w2`: for $\mu_1 = \mathcal{N}(0, 1)$, $\nu_1 = \mathcal{N}(1/100, 4)$, and unequal noise $(\varepsilon_\mu, \varepsilon_\nu) = (3, 0)$, the claimed bound is $1 - (1/4)^{3/2} = 7/8 = 0.875$, whereas $(\mathcal{KP}_1 - \mathcal{KP}_2)/\mathcal{KP}_1 = |\mathcal{KP}_2 - \mathcal{KP}_1|/\mathcal{KP}_1 > 99/100 > 7/8$.
  - `Papers.arxiv_2301_12929.counterexample_stability_unequal_noise_w1`: for $\mu_1 = \mathcal{N}(0, 1)$, $\nu_1 = \mathcal{N}(1/1000, 4)$, and $(\varepsilon_\mu, \varepsilon_\nu) = (3, 0)$, the relative $W_1$ drop $(W_1(\mu_1, \nu_1) - W_1(\mu_2, \nu_2))/W_1(\mu_1, \nu_1)$ also strictly exceeds $7/8$.
  - `Papers.arxiv_2301_12929.proof_sketch_diag_grad_ne_gaussianPDFReal`: proves the line 1104 factor equals `(gaussianPDFReal m v)'(x)` and differs from `gaussianPDFReal m v x` at $x = m$ and on $(m, \infty)$.
  - **Repaired/general statements**: `thm_stability_kp_univariate_isotropic` and `thm_stability_kp_multivariate_diagonal_isotropic` isolate the isotropic-noise regime, while `knowledgePersistence_gaussianReal_heterogeneous_noise_le`, `knowledgePersistence_sub_abs_le_wassersteinEDist`, and `knowledgePersistenceSW_sub_abs_le_wassersteinEDist` prove unconditional triangle-inequality stability under arbitrary heterogeneous perturbations.

## Source & Attribution

- **Title**: *Can Persistent Homology provide an efficient alternative for Evaluation of Knowledge Graph Completion Methods?*
- **Author(s)**: Anson Bastos, Kuldeep Singh, Abhishek Nadgeri, Johannes Hoffart, Toyotaro Suzumura, Manish Singh
- **Copyright**: Copyright © 2023 the author(s) (`\copyrightyear{2023}` in source TeX)
- **Source**: https://arxiv.org/abs/2301.12929 (`arXiv:2301.12929v2`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

- **Axioms**: Every definition, theorem, lemma, counterexample, and witness in this formalization is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Namespace**: All declarations are isolated inside `namespace Papers.arxiv_2301_12929` and re-exported from `Papers.arxiv_2301_12929` (`Papers/arxiv_2301_12929/`).
- **Canonical carriers**: Definitions and theorems use canonical `SimpleGraph`, `PreAbstractSimplicialComplex`, `SimpleGraph.cliqueComplex`, `MeasureTheory.sphericalSlicedWassersteinEDist`, `TauCeti.wassersteinEDist`, `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.multivariateGaussian`, `TauCeti.Probability.empiricalMeasureOfFintype`, and `PaperLib` Gaussian Bures–Wasserstein results.
- **Mathematical scope**: All mathematical definitions, lemmas, and theorems in Sections 3, 4.1–4.2.4, and Section 8.2 of `arXiv:2301.12929v2` are formalized. Empirical benchmark evaluation tables, GPU timing runs, and carbon-footprint experiments (Sections 5–6 and Section 8.1) are outside the mathematical theorem scope. Where the source text leaves half-line orientations, fixed-variance hypotheses, `Hits@N` cutoff bounds, or isotropic-noise conditions implicit, the formalization states the sharp amended hypotheses and provides compiling counterexamples in `## Formalization Notes`.

## Module Structure

| Module | Paper Section | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2301_12929/Defs.lean` | Sections 3 & 4.1–4.2.3 | `KnowledgeGraph`, `KnowledgeGraph.IsPositiveSample`, `KnowledgeGraph.IsNegativeSample`, `finFourKG_ranking_eval`, `tripleRank`, `meanRank`, `meanReciprocalRank`, `hitsAt`, `weightedSublevelGraph`, `weightedSuperlevelGraph`, `tripleSublevelGraph`, `tripleSuperlevelGraph`, `sublevelCliqueComplex`, `cliqueFaceWeight`, `sublevelCliqueComplex_eq_weightSublevel`, `sublevelCliqueComplex_persistentHomology_obj`, `acyclic_sublevel_deaths_eq_edge_count`, `acyclic_tripleSublevelGraph_deaths_eq_edge_count`, `finFourKG_sublevel_deaths_eval`, `triangle_sublevel_deaths_lt_edges`, `concatPersistenceFamily`, `concatPersistenceMeasure`, `knowledgePersistenceSW`, `knowledgePersistence`, `sphericalSlicedWassersteinEDist_fin_one_eq_wassersteinEDist`, `knowledgePersistenceSW_fin_one_eq_knowledgePersistence`, `knowledgePersistenceSW_map_planarLineEmbed`, `knowledgePersistenceSW_map_planarVerticalLine`, `knowledgePersistenceSW_concatPersistenceMeasure_vertical` |
| `Papers/arxiv_2301_12929/PermCalculus.lean` | Section 4.2.4 & Section 8.2 (Definitions 4.1–4.2, Lemma 4.1 / Lemma 8.1) | `expectedRanking`, `expectedRankingDensity`, `expectedRanking_gaussianReal_eq_cdf`, `perm`, `permDensity`, `perm_eq_prod_measureReal_lt`, `perm_gaussianReal`, `gaussianPermVal`, `wassersteinEDist_two_gaussianReal`, `knowledgePersistence_gaussianReal`, `hasDerivAt_perm_gaussianReal_mean_neg`, `hasDerivAt_gaussianPermVal_var_neg`, `hasDerivAt_gaussianPermVal_var_pos`, `hasDerivAt_kp_gaussianReal_sq_mean_neg`, `hasDerivAt_gaussianKPSq_var_neg`, `lm_corr_kp_perm_upper`, `lm_corr_kp_perm_lower`, `counterexample_lm_corr_kp_perm_lower_direction`, `counterexample_lm_corr_kp_perm_varying_variance` |
| `Papers/arxiv_2301_12929/RankingCorrespondence.lean` | Section 4.2.4 & Section 8.2 (Theorem 4.3 / Theorem 8.1) | `sampleRank`, `tripleRank_eq_sampleRank`, `rankingProdMeasure`, `expectedMeanRank`, `expectedMRR`, `expectedHitsAt`, `expectedMeanRank_gaussianReal`, `expectedMRR_gaussianReal_strictAnti_mean_neg`, `expectedHitsAt_gaussianReal_strictAnti_mean_neg`, `thm_corr_kp_ranking_upper`, `thm_corr_kp_ranking_lower`, `cdf_empirical_death_eq_acyclic_sublevel_deaths`, `chebyshev_empiricalHitsAt`, `chebyshev_empiricalMRR`, `chebyshev_empiricalMeanRank`, `kp_sq_var_deriv_sum_nonpos`, `equal_var_kp_sq_deriv_sum_eq_zero`, `counterexample_hitsAt_cutoff_boundary`, `rankingCorrespondence_nonvacuity_witness` |
| `Papers/arxiv_2301_12929/Stability.lean` | Section 4.2.4 & Section 8.2 (Theorem 4.4 / Theorem 8.2) | `corruptedGaussian`, `multivariateGaussianKP`, `multivariateGaussianKP_diagonal`, `stability_kp_univariate_isotropic_sqrt`, `thm_stability_kp_univariate_isotropic`, `stability_kp_multivariate_diagonal_isotropic_sqrt`, `thm_stability_kp_multivariate_diagonal_isotropic`, `knowledgePersistence_gaussianReal_heterogeneous_noise_le`, `knowledgePersistenceSW_sub_abs_le_wassersteinEDist`, `counterexample_stability_unequal_noise_w2`, `counterexample_stability_unequal_noise_w1`, `proof_sketch_diag_grad_ne_gaussianPDFReal`, `stability_nonvacuity_witness` |
| `Papers/arxiv_2301_12929/` | Umbrella | Publicly re-exports all four modules above |

## Statement Notes

Two statement clarifications concerning half-line orientations, variance/cutoff hypotheses, and unequal-variance noise counterexamples (`W_2` and `W_1`) are documented and verified in `## Formalization Notes`.
