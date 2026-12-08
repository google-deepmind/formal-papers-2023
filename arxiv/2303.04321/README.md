# Splitting Receiver with Multiple Antennas (`arXiv:2303.04321v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the multi-antenna envelope-detection and coherent-detection (ED-CD) splitting receiver architecture, high-SNR mutual information (MI) analysis, joint optimization of per-antenna power splitting ratios and combining coefficients, and asymptotic MI performance gain from Yanyan Wang, Wanchun Liu, and Xiangyun Zhou (`arXiv:2303.04321v1`).

## Formalization Notes

### Statement and Derivation Discrepancies in `arXiv:2303.04321v1`

The following five discrepancies appear in the intermediate derivation equations of the compiled LaTeX source (`journal_wanchun.tex`, `arXiv:2303.04321v1`). None of them affect the statements of Propositions 1–2 or Corollaries 1–3 in Sections III–V, whose main formulas and conclusions hold unconditionally (and are proved in `Papers.arxiv_2303_04321` without relying on the misprinted intermediate steps).

1. **Cone-tangent unit vector coordinate swap in `(A.16)` (`journal_wanchun.tex:612–615`)**:
   - **Printed formula**: At $\tilde{X} = (X_I, 0)$ with $X_I \ge 0$ on the I-Q-M cone $c_M = A\sqrt{c_I^2 + c_Q^2}$, `(A.16)` prints
     $$\mathbf{i}_{IM} \triangleq \left(\frac{A}{\sqrt{1+A^2}}, 0, \frac{1}{\sqrt{1+A^2}}\right).$$
   - **Discrepancy and repair**: Along the cone generator $(X_I, 0, A X_I)$, the unit tangent vector in the $I$-$M$ plane is $\left(\frac{1}{\sqrt{1+A^2}}, 0, \frac{A}{\sqrt{1+A^2}}\right)$ (which is the vector used in the projection `(A.15)` at `journal_wanchun.tex:608`, $\frac{B_k}{\sqrt{1+A^2}} + \frac{B'_k A}{\sqrt{1+A^2}}$). For $A = 2$, the printed vector has inner product $3/\sqrt{5} \ne 0$ with the cone normal $(A, 0, -1)$ and does not lie in the tangent plane.
   - **Formalization**: `Papers.arxiv_2303_04321.coneTangentIM` (`Papers/arxiv_2303_04321/MutualInformation.lean`) uses the true unit cone-generator tangent, and `Papers.arxiv_2303_04321.erratum_A16_unvec_not_tangent` (`Papers/arxiv_2303_04321/PerformanceGain.lean`) formalizes the $A = 2$ counterexample.

2. **Derivative denominator misprint in `(B.2)` (`journal_wanchun.tex:673`)**:
   - **Printed formula**: For $\kappa = \sum_{k=1}^K \frac{\beta_k^2}{(1-\rho_k)|\tilde{h}_k|^2}$, `(B.2)` prints
     $$\frac{\partial f}{\partial \rho_k} = -\frac{\partial f}{\partial \mu}\frac{\alpha_k^2}{\rho_k^2 |\tilde{h}_k|^2} + \frac{\partial f}{\partial \kappa}\frac{\beta_k^2}{(1-\rho_k^2)|\tilde{h}_k|^2}.$$
   - **Discrepancy and repair**: Since $\frac{\partial}{\partial \rho_k}(1-\rho_k)^{-1} = (1-\rho_k)^{-2}$, the second denominator is $(1-\rho_k)^2 |\tilde{h}_k|^2$ rather than $(1-\rho_k^2)|\tilde{h}_k|^2$ (equation `(B.5)` at `journal_wanchun.tex:695` uses the corrected factor $1-\rho_k$). For $K = 1$, $P = 1$, $\beta_1 = 1$, $|\tilde{h}_1| = 1$ at $\rho_1 = 1/2$, the true derivative of $\kappa = \mathrm{edNoiseWeightSum}$ with respect to $\rho_1$ is $4 \ne 4/3$ whereas the printed expression evaluates to $4/3$.
   - **Formalization**: `Papers.arxiv_2303_04321.erratum_B2_d_kappa_d_rho` (`Papers/arxiv_2303_04321/PerformanceGain.lean`) formalizes this counterexample.

3. **Omitted second-derivative operator on line 1 of `(B.20)` (`journal_wanchun.tex:807`)**:
   - **Printed formula**: For $S(\rho) = -\frac{1}{2}\log_2(s(\rho))$, line 1 of `(B.20)` writes
     $$\left.\frac{\mathrm{d}^2 S(\rho)}{\mathrm{d}\rho^2}\right|_{\rho=\Upsilon} = \left.-\frac{1}{2}\log_2(s(\rho))\right|_{\rho=\Upsilon},$$
     before equating to line 2 (`journal_wanchun.tex:808`), $-\frac{1}{2\ln 2}\frac{s''(\rho)s(\rho) - (s'(\rho))^2}{(s(\rho))^2}$.
   - **Discrepancy and repair**: Line 1 omits $\frac{\mathrm{d}^2}{\mathrm{d}\rho^2}$ on the right-hand side. At the Section VI operating point $\sigma_{\mathrm{A}} = 1/10$, $\sigma_{\mathrm{cov}} = 1$, $\sigma_{\mathrm{rec}} = 1/10$, $s(\rho) = \mathrm{noiseFactorS}$ and $S(\rho) = -\frac{1}{2}\log_2(s(\rho))$ satisfy $s'(\Upsilon) = S'(\Upsilon) = 0$, $s''(\Upsilon) > 0$, and $S''(\Upsilon) < 0$, whereas $s(\Upsilon) \le s(1/2) < 1$ implies $-\frac{1}{2}\log_2(s(\Upsilon)) > 0$, contradicting $S''(\Upsilon) = -\frac{1}{2}\log_2(s(\Upsilon))$.
   - **Formalization**: `Papers.arxiv_2303_04321.erratum_B20_second_deriv_S_typo` (`Papers/arxiv_2303_04321/PerformanceGain.lean`) formalizes this counterexample directly from `noiseFactorS` and `upsilonRoot`.

4. **Missing square in the denominator of `(B.25)` (`journal_wanchun.tex:841`)**:
   - **Printed formula**: Evaluating `(B.24)` at $\beta_k = c_\beta |\tilde{h}_k|^2$, `(B.25)` prints
     $$\frac{\partial^2 g(\beta_1,\dots,\beta_K)}{\partial \beta_k^2} = \frac{-\frac{2}{|\tilde{h}_k|^2}\sum_{k'=1}^K |\tilde{h}_{k'}|^2 + 2}{c_\beta^2 \sum_{k'=1}^K |\tilde{h}_{k'}|^2 \ln 2} \le 0.$$
   - **Discrepancy and repair**: Both terms in `(B.24)` have denominator degree $2$ in $H = \sum_{k'=1}^K |\tilde{h}_{k'}|^2$, so the denominator should contain $\left(\sum_{k'=1}^K |\tilde{h}_{k'}|^2\right)^2$ rather than $\sum_{k'=1}^K |\tilde{h}_{k'}|^2$. For $K = 2$, $|\tilde{h}_1| = |\tilde{h}_2| = 1$, $c_\beta = 1$, the true second partial derivative $\partial^2 g / \partial \beta_1^2$ at $(1, 1)$ is $-1 / (2\ln 2)$ whereas the printed formula gives $-1 / \ln 2$.
   - **Formalization**: `Papers.arxiv_2303_04321.erratum_B25_second_deriv_g_typo` (`Papers/arxiv_2303_04321/PerformanceGain.lean`) formalizes this counterexample.

5. **Diagonal Hessian matrix and negative-definiteness claim in `(B.26)` (`journal_wanchun.tex:848–859`)**:
   - **Printed formula**: `(B.26)` writes the Hessian matrix $H(\rho, \beta_1, \dots, \beta_K)$ of `approxMI` at $(\Upsilon, c_\beta |\tilde{h}_1|^2, \dots, c_\beta |\tilde{h}_K|^2)$ as a purely diagonal matrix and concludes at `journal_wanchun.tex:859` that $H$ is negative definite.
   - **Discrepancy and repair**: From `(B.21)`, for $i \ne j$ the mixed partial derivative at $\beta_k^* = c_\beta |\tilde{h}_k|^2$ is
     $$\frac{\partial^2 g}{\partial \beta_i \partial \beta_j} = \frac{4 c_\beta^2}{(c_\beta^2 H)^2 \ln 2} - \frac{2}{(c_\beta H)^2 \ln 2} = \frac{2}{c_\beta^2 H^2 \ln 2} \ne 0,$$
     so the $(\beta_i, \beta_j)$ off-diagonal entries are strictly positive rather than $0$. Moreover, $g(t\boldsymbol{\beta}) = g(\boldsymbol{\beta})$ is scale-invariant for all $t > 0$, so the directional derivative along $(0, \beta_1^*, \dots, \beta_K^*)$ vanishes identically; hence the true Hessian is negative semidefinite rather than negative definite. (Global optimality of Proposition 2 nevertheless holds unconditionally, up to the nonzero scalar scaling freedom $c_\alpha, c_\beta \ne 0$, as proved directly via Cauchy–Schwarz and minimization of $s(\rho)$ in `Papers/arxiv_2303_04321/OptimalDesign.lean`.)
   - **Formalization**: `Papers.arxiv_2303_04321.erratum_B26_hessian_offdiag_and_null_dir` (`Papers/arxiv_2303_04321/PerformanceGain.lean`) proves `HasDerivAt` for the first partial $\partial g/\partial \beta_1|_{\beta_1=1}$ on $(1/2, 3/2)$, the nonzero off-diagonal mixed partial $\partial^2 g / \partial\beta_2 \partial\beta_1 = 1/(2\ln 2) \ne 0$, and the vanishing scaling-ray derivative for $K = 2$, $|\tilde{h}_1| = |\tilde{h}_2| = 1$.

## Source & Attribution

- **Title**: *Splitting Receiver with Multiple Antennas*
- **Author(s)**: Yanyan Wang, Wanchun Liu, Xiangyun Zhou
- **Copyright**: Copyright © 2023 Yanyan Wang, Wanchun Liu, Xiangyun Zhou (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.04321 (`arXiv:2303.04321v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

- **`Papers/arxiv_2303_04321/`**: Root module re-exporting all eight submodules.
- **`Papers/arxiv_2303_04321/ReceiverModel.lean`** (Section II & Section III, eqs. `(1)–(8)`, `(12)–(13)`):
  - `rawCDSignal`, `rawEDSignal`, `normCDSignal`, `normEDSignal`, `normCDSignal_eq`, `normEDSignal_eq`: RF power-splitting baseband equations, phase alignment, and linear scaling.
  - `combinedCDSignal`, `combinedEDSignal`, `hasLaw_sum_mul_gaussianReal`, `hasLaw_phaseShift_complexGaussian1D`, `hasLaw_sum_mul_complexGaussian1D`, `hasLaw_cdBranchNoise_eq`, `hasLaw_edBranchNoise_eq`: Linearly combined CD and ED branch signals and exact Gaussian law equivalence for independent branch conversion and rectifier noises.
  - `parallelNoise`, `perpNoise`, `hasLaw_parallelNoise_perpNoise`, `edBranch_norm_eq_sqrt`, `tendsto_edBranch_highSNR_sub`: Parallel/orthogonal antenna noise decomposition and high-SNR envelope linearization as $P \to \infty$.
- **`Papers/arxiv_2303_04321/MutualInformation.lean`** (Section III & Appendix A, Proposition 1, eqs. `(14)–(15)`, `(A.1)–(A.20)`):
  - `gammaParam`, `paramA`, `paramB`, `paramC`, `paramB'`, `paramC'`, `processingNoise_variance_balance`: Variance-equalizing scaling $\gamma$ and normalized noise parameters.
  - `iqmPoint`, `OnIQMCone`, `coneEmbedding`, `mutualInfoRV_coneEmbedding`, `mutualInfoRV_pair_norm`, `mutualInfoRV_scale_cd_ed`, `coneTangentIM`, `coneTangentQ`, `coneNormalIQM`, `antennaNoise_tangent_coords`: Three-dimensional in-phase–quadrature–magnitude (I-Q-M) cone geometry, `InformationTheory.mutualInfoRV` invariances, and orthonormal tangent-normal frame.
  - `base2DiffEntropy`, `coneSurfaceEntropy`, `coneSurfaceEntropy_eq_relDiffEntropy_pi`, `tangentPlaneCondEntropy`, `tangentPlaneCondEntropy_eq_relDiffEntropy_pi`, `approxMI`, `proposition1_approxMI_derivation`, `hasLaw_tangentPlane_components`: Differential entropy evaluation via `InformationTheory.diffEntropy` and `InformationTheory.relDiffEntropy_pi_gaussianReal`, proving Proposition 1 (eq. `(14)`).
- **`Papers/arxiv_2303_04321/SplittingOptimization.lean`** (Section IV & Appendix B, eqs. `(18)–(19)`, `(B.15)–(B.20)`):
  - `psiParam`, `upsilonRoot`, `phiRoot`, `optSplittingRatio`, `noiseFactorS`, `sDerivQuad`, `hasDerivAt_noiseFactorS`, `tendsto_noiseFactorS_nhdsLT_one`: Discriminant $\Psi$, critical roots $\Upsilon$ and $\Phi$, optimal splitting ratio $\rho^*$, and splitting noise factor $s(\rho)$.
  - `upsilonRoot_mem_Ioo_and_phiRoot_gt_one`, `noiseFactorS_upsilon_le`, `noiseFactorS_upsilon_eq_iff`, `noiseFactorS_strictAntiOn_Ioo_of_le`: Interior localization $\Upsilon \in (0, 1)$ when $\sigma_{\mathrm{cov}}^2 > 4\sigma_{\mathrm{rec}}^2$, global minimization of $s(\rho)$ at $\Upsilon$, and strict decrease on $(0, 1)$ when $\sigma_{\mathrm{cov}}^2 \le 4\sigma_{\mathrm{rec}}^2$.
- **`Papers/arxiv_2303_04321/ProportionalCombining.lean`** (Section IV & Appendix B, eqs. `(17)–(21)`, `(B.13)–(B.23)`):
  - `gCombiningGain`, `maxApproxMI`, `approxMI_neg_beta`, `approxMI_uniform_rho_proportional`, `remark2_proportional_combining_mi`, `remark2_proportional_combining_opt`, `remark2_proportional_combining_opt_iff`, `remark2_proportional_combining_tendsto_of_le`: Combining-weight objective $g(\beta_1,\dots,\beta_K)$, maximum MI $\mathcal{I}_{\max}$, sign invariance under $\boldsymbol{\beta} \mapsto -\boldsymbol{\beta}$, proportional-weight MI evaluation, global splitting optimality across heterogeneous $\boldsymbol{\rho}$, uniqueness, and boundary attainment on the positive-sum domain $\sum_{k=1}^K \beta_k > 0$ (Remark 2, eq. `(21)`).
  - `proposition2_eval_opt`, `gCombiningGain_le`, `gCombiningGain_eq_iff`: Evaluation of $\mathcal{I}_{\max}$ at the optimal weights ($c_\alpha, c_\beta \ne 0$) and Cauchy–Schwarz maximization of $g$ ($\sum_{k=1}^K \beta_k > 0$).
- **`Papers/arxiv_2303_04321/OptimalDesignReduction.lean`** (Section IV & Appendix B, eqs. `(16)`, `(B.1)–(B.12)`):
  - `heteroSx`, `heteroU`, `heteroV`, `heteroEffectiveRho`, `heteroTBar`, `heteroVQ`, `heteroVIM`, `hetero_U_cs_and_iff`, `hetero_V_cs_and_iff`, `hetero_Sx_cs_and_iff`, `hetero_reduction_ineqs`, `approxMI_le_of_noiseFactorS_bound`: Reduction from heterogeneous splitting vectors $\boldsymbol{\rho} \in (0, 1)^K$ and general combining weights to the effective uniform splitting ratio $\bar{\rho} \in (0, 1)$.
- **`Papers/arxiv_2303_04321/OptimalDesign.lean`** (Section IV & Appendix B, Proposition 2, eqs. `(16)–(20)`):
  - `proposition2_global_opt`, `proposition2_boundary_opt_of_le`, `proposition2_tendsto_opt_of_le`, `proposition2_opt_iff`: Proposition 2 (eqs. `(17)–(20)`) proving global optimality across both $\sigma_{\mathrm{cov}}^2 > 4\sigma_{\mathrm{rec}}^2$ and $\sigma_{\mathrm{cov}}^2 \le 4\sigma_{\mathrm{rec}}^2$ (with boundary attainment $\lim_{\rho \to 1^-} \mathrm{approxMI} = \mathcal{I}_{\max}$), together with the exact uniqueness characterization $\rho_k^* = \rho^*$, $\alpha_k^* = c_\alpha |\tilde{h}_k|^2$, $\beta_k^* = c_\beta |\tilde{h}_k|^2$.
- **`Papers/arxiv_2303_04321/CombiningSchemes.lean`** (Section IV, Remark 1, Corollaries 1–2, eqs. `(22)–(24)`):
  - `egcApproxMI`, `corollary1_egc_mi`, `corollary1_egc_mi_opt`, `corollary1_egc_mi_opt_iff`, `corollary1_egc_mi_tendsto_of_le`, `mrcApproxMI`, `corollary2_mrc_mi`, `corollary2_mrc_mi_opt`, `corollary2_mrc_mi_opt_iff`, `corollary2_mrc_mi_tendsto_of_le`, `combining_gain_hierarchy`, `combining_gain_hierarchy_eq_iff`, `egc_le_mrc_le_opt_mi`, `egc_mrc_opt_mi_eq_iff`: Corollaries 1–2 (eqs. `(22)–(23)`) for equal gain combining (EGC) and maximum ratio combining (MRC) with heterogeneous splitting optimality and boundary attainment, plus the harmonic–arithmetic–quadratic mean ordering $\mathcal{I}_{\mathrm{EGC}} \le \mathcal{I}_{\mathrm{MRC}} \le \mathcal{I}_{\max}$ (eq. `(24)`) and equality characterization.
- **`Papers/arxiv_2303_04321/PerformanceGain.lean`** (Section V, Corollary 3, Remark 3, Section VI operating point, eqs. `(25)–(29)`):
  - `cdReceiverMI`, `cdReceiverMI_eq_complexAWGNCapacityBits`, `cdReceiverMI_eq_channelMutualInfo`, `cdReceiverMI_eq_canonical_channelMutualInfo`, `cdReceiverMI_sub_half_log_tendsto_atTop`, `cdReceiverMI_eventually_gt_half_log`: Conventional CD receiver mutual information bridged to `InformationTheory.complexAWGNCapacityBits` and `InformationTheory.channelMutualInfo`, plus high-SNR dominance of 2-DOF CD over 1-DOF ED.
  - `finiteSNRMIGain`, `generalMIGain`, `generalMIGain_eventually_eq_finiteSNRMIGain`, `tendsto_generalMIGain_atTop`, `asymptoticMIGainFormula`, `asymptoticMIGain`, `tendsto_finiteSNRMIGain_atTop`, `tendsto_finiteSNRMIGain_atTop_of_le`, `corollary3_asymptotic_mi_gain`, `asymptoticMIGain_pos`: High-SNR reduction from eq. `(25)` to eq. `(27)`, unconditional high-SNR convergence of the MI gain $G_{\mathrm{MI}}$ across both regimes (Corollary 3, eq. `(29)`), strict positivity for $\sigma_{\mathrm{cov}}^2 > 4\sigma_{\mathrm{rec}}^2$, and independence from the antenna count $K$ (Remark 3).
  - `nonvacuity_section6_witness`: Joint satisfiability, $\Upsilon \in (0.55, 0.57)$ (matching $\approx 0.56$), and strict MI ordering at the Section VI parameter operating point ($\sigma_{\mathrm{cov}}^2 = 1$, $\sigma_{\mathrm{A}}^2 = \sigma_{\mathrm{rec}}^2 = 0.01$, $K = 2$, $|\tilde{h}_1| = 1$, $|\tilde{h}_2| = 3$, $P = 100$).
  - `erratum_A16_unvec_not_tangent`, `erratum_B2_d_kappa_d_rho`, `erratum_B20_second_deriv_S_typo`, `erratum_B25_second_deriv_g_typo`, `erratum_B26_hessian_offdiag_and_null_dir`: Formal counterexamples for the compiled TeX discrepancies documented in `## Formalization Notes`.

## Scope & Assumptions

All declarations in `Papers.arxiv_2303_04321` are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms. In the source preprint (`arXiv:2303.04321v1`), Proposition 1 derives the closed-form high-SNR mutual information approximation (`approxMI`, eq. `(14)`) from the exact seven-dimensional finite-SNR integral formulation (`(9)–(11)`) via envelope linearization (`(12)–(13)`) and cone-tangent projection (`Appendix A`), which Proposition 2 and Corollaries 1–3 optimize and analyze. Section VI in the source preprint presents numerical Monte Carlo histogram plots (Figures 2–6) illustrating these analytical formulas; the Section VI operating point and inequalities themselves are formally verified in `nonvacuity_section6_witness`.
