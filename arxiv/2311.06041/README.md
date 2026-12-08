# Formalization of `arXiv:2311.06041v1` (*Time Dynamics of the Dutch Municipality Network*)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Time Dynamics of the Dutch Municipality Network*
- **Author(s)**: Ivan Jokić, Edgar van Boven, Ioannis Manolopoulos, Trivik Verma, Gert Buiten, Frank Pijpers, Hans van Hooff, Piet Van Mieghem
- **Copyright**: Copyright © 2023 Ivan Jokić, Edgar van Boven, Ioannis Manolopoulos, Trivik Verma, Gert Buiten, Frank Pijpers, Hans van Hooff, Piet Van Mieghem (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.06041 (`arXiv:2311.06041v1`); arXiv physics.soc-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a Lean 4 formalization of the mathematical definitions, graph-contraction and population/area conservation laws, probability-distribution derivations, and inter-municipal migration-model theorems in `20231110_DMN.tex` (`arXiv:2311.06041v1`). All theorems are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) using canonical shared carriers from Mathlib, TauCeti, and PaperLib (`SimpleGraph`, `Matrix`, `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.paretoMeasure`, `TauCeti.Probability.logNormalMeasure`, `TauCeti.Probability.logisticMeasure`, `TauCeti.Probability.logLogisticMeasure`, `Stirling.stirlingSeq`, and `Bernoulli.bernoulliGenKernel`).

Empirical data tables, historical CBS/HDNG time-series plots, Anderson–Darling/Kolmogorov–Smirnov numerical $p$-values, heuristic parameter calibrations ($\alpha[k], \delta[k], b_1, b_2, c_1, c_2$), and qualitative socio-economic discussion in Sections 1–5 and Appendices A–C and F are non-theorem empirical content outside the scope of formal proof. Nine locally repairable mathematical discrepancies identified in the compiled preprint are formally refuted by counterexample and paired with their sharp repaired theorems; see [Formalization Notes](#formalization-notes).

## Module Map

All declarations are placed inside `namespace Papers.arxiv_2311_06041` and re-exported by [`Papers/arxiv_2311_06041/`](Papers/arxiv_2311_06041/):

| Module | Contents |
| :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2311_06041/Defs.lean) | Core DMN definitions on `SimpleGraph` and `Matrix`: `avgDegree`, `totalPop`, `vecMean`, `vecVar`, `logVec`, `largerNeighbors`, `smallerNeighbors`, `largerDeg`, `smallerDeg`, `migrationMatrix`, `migrationOperator`, `migrationStep`, `migrationIter`, `migrationIterVar`, `abolishmentIndex`, `mergeTwoNodes`, `mergeThreeNodes`. |
| [`MigrationModel.lean`](Papers/arxiv_2311_06041/MigrationModel.lean) | Section 4.2 and Appendix H: adjacency decomposition `A = M + Mᵀ`, node-level governing equation and net pairwise flows, diffusion reduction `α = δ` to the graph Laplacian `I - α Q`, Theorem 1 (`migration_totalPop_conserved`, `migrationVar_totalPop_conserved`), Theorem 2 (`migration_steady_state_iff_div`), connected 3-node non-vacuity witness (`exists_nontrivial_steady_state`), and bidirectional refutations of the reversed-inequality typo in Theorem 2. |
| [`GraphMergers.lean`](Papers/arxiv_2311_06041/GraphMergers.lean) | Section 2.1 and Appendix D: exact vertex-count, degree, edge-count, and repaired average-degree conservation laws for two-node and three-node simple-graph contractions (`avgDegree_mergeTwoNodes`, `edgeCount_mergeThreeNodes`, `avgDegree_mergeThreeNodes`), plus universal and concrete planar counterexamples for the Appendix D sign, double-counting, and prefactor discrepancies. |
| [`ConservationLaws.lean`](Papers/arxiv_2311_06041/ConservationLaws.lean) | Sections 3.1–3.3, 4.1, 4.3–4.4 and Appendix G: municipality-count recurrences (`nodeCount_iter`, `nodeCount_iter_pure_merging`), linear and logarithmic area merger laws (`area_mean_merger_law`, `logArea_mean_merger_law`), multiplicative population growth mean/variance laws (`popIncrease_linearMean`, `popIncrease_logMean`, `popIncrease_logVar`, `popScale_totalPop`), Zipf rank-size ratio, log-mean, Stirling approximation, log-variance, and `β = 1 / (τ - 1)` (`zipf_pop_ratio`, `zipf_logMean`, `log_factorial_root_stirling_eq`, `tendsto_log_factorial_root_stirling_error`, `zipf_logVar`, `zipf_slope_eq_inv_powerLaw_sub_one`), and abolishment-index positivity and scale invariance. |
| [`LogisticMoments.lean`](Papers/arxiv_2311_06041/LogisticMoments.lean) | Section 2.3.1 and Appendices E.3–E.4: logistic (Fermi–Dirac) CDF, PDF, peak height, standardization, bilateral Laplace transform `π w / sin(π w)`, Bernoulli-number Taylor expansion, all odd and even standardized moments (`integral_pow_odd_standardLogistic`, `integral_pow_even_standardLogistic`), mean and variance; log-logistic CDF, PDF, normalized moment divergence, repaired general real moments, mean, variance, and sharp existence strips (`|q| < 1/s`, `s < 1`, `s < 1/2`), together with formal refutations of the Section 2.3.1, Appendix E.3, and Appendix E.4 discrepancies. |
| [`Distributions.lean`](Papers/arxiv_2311_06041/Distributions.lean) | Section 2.3.2 and Appendices E.1, E.2, E.5: power-law (Pareto) complementary CDF, PDF, and derivative sign relation; normal and lognormal CDFs, PDFs, derivatives, means, and variances; repaired logistic and normal tail log-PDF formulas and right-tail asymptotics, together with formal refutations of the Section 2.3.2 and Appendix E.5 discrepancies. |

## Paper-to-Lean Correspondence

| Paper Location (`20231110_DMN.tex`) | Mathematical Statement | Lean Declaration (`Papers.arxiv_2311_06041`) |
| :--- | :--- | :--- |
| Sec. 2.1 (L176) | Average degree `d_av = (1/N) ∑ d_j = 2 L / N` | `avgDegree`, `avgDegree_eq_sum_degree` |
| Sec. 2.2–2.3 (Eqs. (2)–(5)) | Area/population mean, variance, total population, log-vectors | `vecMean`, `vecVar`, `totalPop`, `logVec`, `logArea_mean_eq_log_geomMean` |
| Sec. 2.3.1 (L310) | Logistic PDF mode & peak height (repaired; erratum) | `logisticPDFReal_mode`, `logisticPDFReal_mode_eq_div_sqrt_variance`, `erratum_logistic_mode_height` |
| Sec. 2.3.2 (Eqs. (6)–(7), L325) | Power-law survival function, PDF, and derivative sign | `powerLaw_ccdf`, `powerLaw_pdf`, `hasDerivAt_powerLaw_ccdf`, `erratum_powerLaw_deriv_sign` |
| Sec. 3.1 (Eqs. (8)–(9)) | Municipality count recurrence and pure-merging iteration | `nodeCount_iter`, `nodeCount_iter_pure_merging` |
| Sec. 3.2 & App. G.1 | Linear and log-area merger conservation laws | `totalArea_merged`, `area_mean_merger_law`, `area_mean_ratio_merger`, `logArea_mean_merger_law` |
| Sec. 3.3.1 & App. G.2–G.3 | Zipf ratio, log-mean, Stirling approximation, log-variance, `β = 1/(τ-1)` | `zipf_pop_ratio`, `zipf_logMean`, `log_factorial_root_stirling_eq`, `tendsto_log_factorial_root_stirling_error`, `zipf_logVar`, `zipf_slope_eq_inv_powerLaw_sub_one` |
| Sec. 4.1 & 4.4 | Multiplicative population growth and rescaling laws | `popIncrease_linearMean`, `popIncrease_logMean`, `popIncrease_logVar`, `popScale_totalPop`, `popScale_logVar` |
| Sec. 4.2 (Eqs. (23)–(24)) | Directed migration matrix `A = M + Mᵀ` and Laplacian diffusion limit (`α = δ`) | `migrationMatrix_add_transpose`, `migrationOperator_eq_sub_smul_lapMatrix`, `migrationStep_eq_laplacian_diffusion` |
| Sec. 4.3 (Eq. (25)) | Abolishment likelihood index positivity and scale invariance | `abolishmentIndex`, `abolishmentIndex_pos`, `abolishmentIndex_scale_invariant` |
| App. D (Eqs. (26), (27)) | Two-node and three-node merger conservation laws & errata | `edgeCount_mergeTwoNodes`, `avgDegree_mergeTwoNodes`, `edgeCount_mergeThreeNodes`, `avgDegree_mergeThreeNodes`, `erratum_two_node_avgDegree_sign_universal`, `erratum_three_node_edgeCount_internal_double_count`, `erratum_three_node_avgDegree_factor` |
| App. E.1–E.2 | Normal and lognormal CDF, PDF, mean, variance | `normal_pdf`, `normal_cdf_integral`, `normal_mean`, `normal_variance`, `logNormal_cdf_integral`, `logNormal_pdf`, `logNormal_mean`, `logNormal_variance` |
| App. E.3 | Logistic CDF, PDF, real & complex bilateral Laplace transform, Bernoulli series, all moments | `cdf_logisticMeasure_eq_half_add_half_tanh`, `logisticPDFReal_eq_inv_cosh_sq`, `integral_exp_neg_mul_standardLogistic`, `integral_exp_neg_mul_standardLogistic_complex`, `hasSum_pi_mul_div_sin_complex`, `integral_pow_odd_standardLogistic`, `integral_pow_even_standardLogistic`, `variance_id_logistic`, `erratum_logistic_pgf_gamma_factor` |
| App. E.4 | Log-logistic CDF, PDF, normalized non-integrability, repaired real & complex moments & errata | `cdf_logLogisticMeasure_exp_inv_tanh`, `logLogisticPDFReal_exp_inv_eq_inv_cosh_sq`, `not_integrable_pow_standardLogLogistic`, `integrable_cpow_logLogisticMeasure_exp_inv_iff`, `integral_cpow_logLogisticMeasure_exp_inv`, `integral_rpow_logLogisticMeasure_exp_inv`, `integral_id_logLogisticMeasure_exp_inv`, `variance_id_logLogisticMeasure_exp_inv`, `erratum_logLogistic_mean_existence_threshold`, `erratum_logLogistic_var_existence_threshold`, `erratum_logLogistic_mean_formula`, `erratum_logLogistic_var_formula` |
| App. E.5 | Logistic and normal tail log-PDF asymptotics & errata | `logistic_pdf_exp_form`, `logistic_log_pdf_log_p_tail_tendsto`, `normal_log_pdf_log_p`, `erratum_logistic_tail_pdf_quarter`, `erratum_logistic_tail_log_intercept`, `erratum_normal_tail_pi_vs_sigma` |
| App. H, Theorem 1 | Conservation of total population `T[k] = T[0]` | `totalPop_migrationStep`, `migration_totalPop_conserved`, `migrationVar_totalPop_conserved` |
| App. H, Theorem 2 | Steady-state characterization, non-vacuity, and reversed-inequality errata | `migration_steady_state_iff_div`, `denom_ne_zero_of_pos_of_exists_ne`, `migrationIter_eq_of_steady_state`, `exists_nontrivial_steady_state`, `erratum_steady_state_reversed_inequality`, `erratum_steady_state_reversed_inequality_if` |

## Formalization Notes

The following compiled mathematical discrepancies were identified in `20231110_DMN.tex` (`arXiv:2311.06041v1`, Jokić et al.) during formalization. Each discrepancy is minor and locally repairable: every literal formula is formally refuted on a genuine carrier under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), and the sharp repaired statement is proved in full.

---

### 1. Reversed inequalities in the set-builder definitions of $\mathcal{N}_i^+[k]$ and $\mathcal{N}_i^-[k]$ (Appendix H, Theorem 2)

- **Source location**: `20231110_DMN.tex:1178` (Theorem 2, `arXiv:2311.06041v1`).
- **Discrepancy**: In the statement of Theorem 2, the prose defines $\mathcal{N}_i^+[k]$ as the set of neighbours of node $i$ with *larger* population and $\mathcal{N}_i^-[k]$ as the set of neighbours with *smaller* population (agreeing with Eq. (23) at `20231110_DMN.tex:578`, Table 1 at `20231110_DMN.tex:1227-1229`, and the proof at `20231110_DMN.tex:1182-1197`), but the set-builder formulas write the reversed inequalities:
  $$\mathcal{N}_i^+[k] = \{ j \in \mathcal{N}_i[k] \mid p_i[k] > p_j[k] \}, \qquad \mathcal{N}_i^-[k] = \{ j \in \mathcal{N}_i[k] \mid p_i[k] < p_j[k] \}.$$
- **Formal refutation**: Both directions of Theorem 2 fail on the connected 2-node graph $K_2$ with strictly positive, strictly increasing populations $p = (1, 2)$ and nonzero denominators:
  - `Papers.arxiv_2311_06041.erratum_steady_state_reversed_inequality` (`MigrationModel.lean`): refutes the "only if" direction (`α = 2, δ = 1`, steady state violates the reversed equation).
  - `Papers.arxiv_2311_06041.erratum_steady_state_reversed_inequality_if` (`MigrationModel.lean`): refutes the literal "if" direction (`α = 1, δ = 2`, the reversed equation holds at every vertex, yet $p$ is not a steady state).
- **Repair**: Using $\mathcal{N}_i^+[k] = \{ j \in \mathcal{N}_i[k] \mid p_i[k] < p_j[k] \}$ and $\mathcal{N}_i^-[k] = \{ j \in \mathcal{N}_i[k] \mid p_j[k] < p_i[k] \}$, the full bidirectional characterization is proved in `Papers.arxiv_2311_06041.migration_steady_state_iff_div`, with a connected 3-node non-vacuity witness in `Papers.arxiv_2311_06041.exists_nontrivial_steady_state`.

---

### 2. Sign error in the two-node merger average-degree conservation law (Appendix D, Eq. (26))

- **Source location**: `20231110_DMN.tex:806` (Eq. (26), `arXiv:2311.06041v1`).
- **Discrepancy**: Substituting $L[k+1] = L[k] - |\mathcal{N}_i[k] \cap \mathcal{N}_j[k]| - 1$ and $N[k+1] = N[k] - 1$ (`20231110_DMN.tex:800-801`) into $d_{av}[k+1] = 2 L[k+1] / N[k+1]$ yields $-2 \frac{|\mathcal{N}_i[k] \cap \mathcal{N}_j[k]| + 1}{N[k] - 1}$, whereas Eq. (26) writes $-2 \frac{|\mathcal{N}_i[k] \cap \mathcal{N}_j[k]| - 1}{N[k] - 1}$.
- **Formal refutation**:
  - `Papers.arxiv_2311_06041.erratum_two_node_avgDegree_sign_universal` (`GraphMergers.lean`): proves that for every finite simple graph $G$ and every adjacent pair $(u, v)$, the literal formula exceeds the true post-merger average degree by exactly $\frac{4}{N - 1} > 0$.
  - `Papers.arxiv_2311_06041.erratum_two_node_avgDegree_counterexample` (`GraphMergers.lean`): concrete planar triangle $K_3$ counterexample (true post-merger average degree $1$ vs. literal value $3$).
- **Repair**: Proved in `Papers.arxiv_2311_06041.avgDegree_mergeTwoNodes`.

---

### 3. Three-node merger internal-neighbor double counting and prefactor error (Appendix D, Eq. (27))

- **Source location**: `20231110_DMN.tex:808-828` (Eq. (27), `arXiv:2311.06041v1`).
- **Discrepancies**:
  1. The degree and edge-count formulas (`20231110_DMN.tex:810-817`) apply inclusion–exclusion to the full neighbor sets $\mathcal{N}_i, \mathcal{N}_j, \mathcal{N}_m$ rather than the external neighbor sets $\mathcal{N}_x^{\mathrm{ext}} = \mathcal{N}_x \setminus \{i, j, m\}$, double-counting edges internal to $\{i, j, m\}$ when subtracting pairwise intersections together with $a_{ij} + a_{im} + a_{jm}$.
  2. Substituting $N[k+1] = N[k] - 2$ into $2 L[k] / (N[k] - 2) = \frac{N[k]}{N[k] - 2} d_{av}[k]$ yields the prefactor $1 + \frac{2}{N[k] - 2}$, whereas Eq. (27) (`20231110_DMN.tex:824`) writes $1 + \frac{1}{N[k] - 2}$.
- **Formal refutations**:
  - `Papers.arxiv_2311_06041.erratum_three_node_edgeCount_internal_double_count` (`GraphMergers.lean`): planar $K_3$ counterexample (true edge count $0$ vs. literal $-3$).
  - `Papers.arxiv_2311_06041.erratum_three_node_edgeCount_path4_counterexample` (`GraphMergers.lean`): planar path $P_4$ counterexample with $N = 4 > 3$ (true edge count $1$ vs. literal $0$).
  - `Papers.arxiv_2311_06041.erratum_three_node_avgDegree_factor` (`GraphMergers.lean`): 4-vertex counterexample where the literal edge-count formula holds, yet Eq. (27) evaluates to $3/4$ instead of the true average degree $1$.
- **Repairs**: Proved in `Papers.arxiv_2311_06041.degree_mergeThreeNodes_merged`, `Papers.arxiv_2311_06041.edgeCount_mergeThreeNodes`, and `Papers.arxiv_2311_06041.avgDegree_mergeThreeNodes`.

---

### 4. Missing factor of $1/4$ in the logistic PDF peak height (Section 2.3.1)

- **Source location**: `20231110_DMN.tex:310` (`arXiv:2311.06041v1`).
- **Discrepancy**: Line 310 writes $\mathrm{mode}(f_{Z[k]}(z)) = \frac{1}{\sigma_l[k]}$, where $\sigma_l[k]$ is the logistic scale parameter $s$ (Table 4, `20231110_DMN.tex:1333`, and `20231110_DMN.tex:293`). From Eq. (`Eq_Logistic_Distribution_f`, `20231110_DMN.tex:871`), the unique mode (maximizer) is $z = \mu_l[k]$ and the peak density height there is $f_Z(\mu_l) = \frac{1}{4s}$, missing the factor $1/4$.
- **Formal refutation**: `Papers.arxiv_2311_06041.erratum_logistic_mode_height` and `Papers.arxiv_2311_06041.erratum_logistic_mode_height_unit` (`LogisticMoments.lean`).
- **Repair**: Exact peak value and relation to $\sqrt{\mathrm{Var}(Z)}$ proved in `Papers.arxiv_2311_06041.logisticPDFReal_mode`, `Papers.arxiv_2311_06041.logisticPDFReal_le_mode`, and `Papers.arxiv_2311_06041.logisticPDFReal_mode_eq_div_sqrt_variance`.

---

### 5. Missing factor $w$ in the intermediate Gamma expression for the logistic pgf (Appendix E.3)

- **Source location**: `20231110_DMN.tex:894-895` (`arXiv:2311.06041v1`).
- **Discrepancy**: After establishing $\frac{\varphi(w)}{w} = \int_0^\infty \frac{u^{w-1}}{1+u}\,du = \Gamma(w)\Gamma(1-w)$ (`20231110_DMN.tex:886-892`), line 894 writes $\varphi(w) = \Gamma(w)\Gamma(1-w) = \frac{\pi w}{\sin(\pi w)}$, omitting the factor $w$ from the middle expression (which should be $w\,\Gamma(w)\Gamma(1-w) = \Gamma(1+w)\Gamma(1-w) = \frac{\pi w}{\sin(\pi w)}$). The resulting formula $\varphi(w) = \frac{\pi w}{\sin(\pi w)}$ and all subsequent moment derivations in Appendix E.3 are unaffected.
- **Formal refutation**: `Papers.arxiv_2311_06041.erratum_logistic_pgf_gamma_factor` and `Papers.arxiv_2311_06041.erratum_logistic_pgf_gamma_factor_half` (`LogisticMoments.lean`).
- **Repair**: Proved in `Papers.arxiv_2311_06041.integral_exp_neg_mul_standardLogistic` and `Papers.arxiv_2311_06041.integral_rpow_div_one_add_Ioi_eq_pi_div_sin`.

---

### 6. Dropped factor of $2$ in the log-logistic moment integral (Appendix E.4, Eq. (37))

- **Source location**: `20231110_DMN.tex:962-1002` (Eq. (37), `arXiv:2311.06041v1`).
- **Discrepancy**: Starting from the correct PDF $f_Y(y) = \frac{1}{4sy}\mathrm{sech}^2\left(\frac{\log y - \mu}{2s}\right)$ (`20231110_DMN.tex:931`), line 962 drops the factor $2$ in the denominator inside $\cosh^2$, writing $\cosh^2\left(\frac{\log t - \mu}{s}\right)$. This propagates through `20231110_DMN.tex:962-1002`, yielding a spurious factor of $1/2$ in $E[Y^\alpha]$, a halved argument $\frac{\pi \alpha s}{2}$ in $\sin$, and a doubled convergence strip $|\mathrm{Re}(\alpha)| < 2/s$ (giving $s < 2$ for $E[Y]$ and $s < 1$ for $\mathrm{Var}[Y]$ in Eq. (37)).
- **Formal refutations** (`LogisticMoments.lean`):
  - `Papers.arxiv_2311_06041.erratum_logLogistic_mean_existence_threshold`: at $\mu = 0, s = 1$ (which satisfies $s < 2$), $E[Y]$ does not exist (`¬ Integrable id`).
  - `Papers.arxiv_2311_06041.erratum_logLogistic_var_existence_threshold`: at $\mu = 0, s = 1/2$ (which satisfies $s < 1$), $E[Y^2]$ does not exist (`¬ Integrable (· ^ 2)`).
  - `Papers.arxiv_2311_06041.erratum_logLogistic_mean_formula`: at $\mu = 0, s = 1/3$, the true mean $\frac{2\pi}{3\sqrt{3}}$ differs from the literal value $\frac{\pi}{6}$.
  - `Papers.arxiv_2311_06041.erratum_logLogistic_var_formula`: at $\mu = 0, s = 1/3$, the true variance differs from the literal formula in Eq. (37).
- **Repairs**: Exact integrability strips ($|\mathrm{Re}(\alpha)| < 1/s$, $|q| < 1/s$, $s < 1$ for mean, $s < 1/2$ for variance) and repaired complex/real moment, mean, and variance formulas proved in `Papers.arxiv_2311_06041.integrable_cpow_logLogisticMeasure_exp_inv_iff`, `Papers.arxiv_2311_06041.integral_cpow_logLogisticMeasure_exp_inv`, `Papers.arxiv_2311_06041.integrable_rpow_logLogisticMeasure_exp_inv_iff`, `Papers.arxiv_2311_06041.integral_rpow_logLogisticMeasure_exp_inv`, `Papers.arxiv_2311_06041.integral_id_logLogisticMeasure_exp_inv`, and `Papers.arxiv_2311_06041.variance_id_logLogisticMeasure_exp_inv`.

---

### 7. Omitted minus sign in the power-law PDF derivative relation (Section 2.3.2)

- **Source location**: `20231110_DMN.tex:325` (`arXiv:2311.06041v1`).
- **Discrepancy**: Line 321 and Eq. (`Eq_Power_Law_P`, `20231110_DMN.tex:323`) define $F_{P[k]}(p) = \Pr(P[k] \ge p) = (p / p_{\min}[k])^{-\tau[k]+1}$ as the *complementary* distribution function (survival function), so $\frac{d}{dp} F_{P[k]}(p) = -f_{P[k]}(p) < 0$ for $\tau[k] > 1$, whereas line 325 writes $f_{P[k]}(p) = \frac{d F_{P[k]}(p)}{dp}$ without the minus sign.
- **Formal refutation**: `Papers.arxiv_2311_06041.erratum_powerLaw_deriv_sign` (`Distributions.lean`).
- **Repair**: Both $\frac{d}{dp} \Pr(P \ge p) = -f_P(p)$ and $\frac{d}{dp} \Pr(P \le p) = f_P(p)$ are proved in `Papers.arxiv_2311_06041.hasDerivAt_powerLaw_ccdf` and `Papers.arxiv_2311_06041.hasDerivAt_powerLaw_cdf`.

---

### 8. Spurious factor of $1/4$ in the logistic tail PDF and log-PDF (Appendix E.5, Eqs. (38) and (39))

- **Source location**: `20231110_DMN.tex:1007-1020` (Eqs. (38)–(39), `arXiv:2311.06041v1`).
- **Discrepancy**: Since $\frac{1}{4s}\mathrm{sech}^2\left(\frac{z-\mu}{2s}\right) = \frac{1}{s}\frac{e^{(z-\mu)/s}}{(e^{(z-\mu)/s} + 1)^2}$, the factor $1/4$ cancels. Eq. (38) (`20231110_DMN.tex:1007`) retains a spurious factor $1/4$, which propagates into $-\log(4s)$ in lines 1011, 1015, and Eq. (39) (`20231110_DMN.tex:1019`) instead of $-\log(s)$.
- **Formal refutations** (`Distributions.lean`):
  - `Papers.arxiv_2311_06041.erratum_logistic_tail_pdf_quarter`: the true logistic PDF never equals the Eq. (38) expression for any $s > 0, \mu, z \in \mathbb{R}$.
  - `Papers.arxiv_2311_06041.erratum_logistic_tail_log_intercept` and `Papers.arxiv_2311_06041.erratum_logistic_tail_log_intercept_not_tendsto_zero`: the residual against Eq. (39) converges to $\log 4 \neq 0$ as $p \to \infty$.
- **Repairs**: Proved in `Papers.arxiv_2311_06041.logistic_pdf_exp_form`, `Papers.arxiv_2311_06041.logistic_log_pdf`, `Papers.arxiv_2311_06041.logistic_log_pdf_tail_tendsto`, and `Papers.arxiv_2311_06041.logistic_log_pdf_log_p_tail_tendsto`.

---

### 9. Typo $2\pi^2$ instead of $2\sigma^2$ in the normal tail log-PDF (Appendix E.5, Eq. (40))

- **Source location**: `20231110_DMN.tex:1025, 1029` (Eq. (40), `arXiv:2311.06041v1`).
- **Discrepancy**: Taking the logarithm of the normal PDF Eq. (`Eq_Normal_Distribution_f`, `20231110_DMN.tex:843`) gives $-\log(\sigma\sqrt{2\pi}) - \frac{(z-\mu)^2}{2\sigma^2}$, whereas lines 1025 and 1029 replace $2\sigma^2$ by $2\pi^2$.
- **Formal refutations** (`Distributions.lean`): `Papers.arxiv_2311_06041.erratum_normal_tail_pi_vs_sigma` (universal for $\sigma > 0, \sigma \neq \pi, z \neq \mu$), `Papers.arxiv_2311_06041.erratum_normal_tail_witness`, and `Papers.arxiv_2311_06041.erratum_normal_tail_log_p_witness`.
- **Repairs**: Proved in `Papers.arxiv_2311_06041.normal_log_pdf` and `Papers.arxiv_2311_06041.normal_log_pdf_log_p`.
