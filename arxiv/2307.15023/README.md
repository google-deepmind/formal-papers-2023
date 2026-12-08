# Revealing the Impact of Beamforming in ISAC (`arXiv:2307.15023v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Chongjun Ouyang, Yuanwei Liu, and Xingqi Zhang,
*Revealing the Impact of Beamforming in ISAC* (`arXiv:2307.15023v1`, 2023).

## Source & Attribution

- **Title**: *Revealing the Impact of Beamforming in ISAC*
- **Author(s)**: Chongjun Ouyang, Yuanwei Liu, Xingqi Zhang
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2307.15023 (`arXiv:2307.15023v1`); arXiv cs.IT (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Summary

This package formalizes all mathematical definitions, constructions, lemmas, theorems, corollaries,
remarks, and the Table I comparison from Sections II–IV and Appendices A–E of `arXiv:2307.15023v1`
(`Manuscript.tex`) strictly inside
`namespace Papers.arxiv_2307_15023`, on canonical `Mathlib`, `TauCeti`, and `PaperLib`
carriers:

- Proper complex Gaussian laws (`TauCeti.Probability.properComplexGaussianMeasure`), Gamma laws
  (`ProbabilityTheory.gammaMeasure`), and exact incomplete Gamma / Digamma / Cauchy exponential
  integral functions (`TauCeti.regularizedGamma`, `TauCeti.lowerIncompleteGamma`, `Real.digamma`,
  `Real.cauchyExpIntegral`, `Real.expIntegralE1`).
- Genuine unconditional and conditional mutual information (`InformationTheory.mutualInfoRV`,
  `InformationTheory.condMutualInfoRV`) on the complex Gaussian sensing echo channel
  $\mathbf{Y}_{\rm s} = \mathbf{G}\mathbf{X} + \mathbf{N}_{\rm s}$ for Lemma 1.
- Exact KKT analysis, monotonicity/uniqueness of the scalar Pareto rate equation, global optimality
  of the closed-form rate-profile beamformer $\mathbf{w}_\alpha^\star$ (Theorem 7), subspace
  parametrization $\mathbf{w}_\xi$ (Corollary 1, Remark 9, Fig. 2), and high-SNR asymptotics
  (Theorems 1–6, Corollaries 2–3, Remarks 1–10 and 12, Table I).
- **Theorem 8 / Remark 11 (Eq. (15))**: Under the literal constant-$\alpha$ ergodic rate region
  $\mathcal{C}_{\rm i}$ of Eq. (15) (Remark 11), the ergodic inclusion
  $\mathcal{C}_{\rm f} \subseteq \mathcal{C}_{\rm i}$ of Theorem 8 does not hold in general. We
  prove a concrete counterexample on the broadside ULA steering vector
  $\mathbf{h}_{\rm s} = (1, \dots, 1)$
  (`exists_not_ergodicFDSACRateRegion_subset_ergodicISACConstAlphaRateRegion`) together with both
  sharp repairs (`instFDSACRateRegion_subset_instISACRateRegion` and
  `ergodicFDSACRateRegion_subset_ergodicISACAchievableRateRegion`); see `## Formalization Notes`
  below.
- Section V (`Numerical Results`, Figs. 2–4) consists of Monte Carlo simulation plots illustrating
  the analytical formulas of Sections III–IV and contains no additional theorems; the Section V
  broadside ULA steering vector $\mathbf{b}(0) = (1, \dots, 1)$ is used directly in the
  non-vacuity witness `sensingMI_nonvacuous_witness` and the counterexample in
  `ConstAlphaCounterexample.lean`.

## Module Map

| Module | Contents |
|---|---|
| `Papers/arxiv_2307_15023/` | Root umbrella re-exporting all 9 submodules |
| `Papers/arxiv_2307_15023/Defs.lean` | System model, Rayleigh channel law `CN(0, α_c I_M)`, C-C/S-C/Pareto/FDSAC rates & regions, Gamma/independence laws |
| `Papers/arxiv_2307_15023/SensingMI.lean` | Sensing echo channel model, Lemma 1 (`I(Y_s; β \| X)` and `I(Y_s; G \| X)`), and non-vacuity witness |
| `Papers/arxiv_2307_15023/ExtremeDesigns.lean` | Sections III-A & III-B (Appendices B–C): Eqs. (5), (10), Theorems 1–6, Remarks 1–8 |
| `Papers/arxiv_2307_15023/ParetoEquation.lean` | Section III-C / Appendix D: Gram bounds, scalar Pareto equation, strict monotonicity, and interior-root existence |
| `Papers/arxiv_2307_15023/ParetoDesign.lean` | Section III-C / Appendix D: Theorem 7 KKT conditions, closed-form beamformer `w_α^⋆`, global optimality, and interior non-vacuity witness |
| `Papers/arxiv_2307_15023/SubspaceTradeoff.lean` | Section III-C / Appendix E: Corollary 1, Remark 9, Fig. 2, monotonicity in `ξ`, rate-region equality, Pareto-optimality witness, pointwise sandwich, measurability/integrability |
| `Papers/arxiv_2307_15023/ParetoAsymptotics.lean` | Section III-C: ergodic/outage sandwich, endpoints, Corollary 2 high-SNR slopes/offsets/diversity orders, Remark 10 |
| `Papers/arxiv_2307_15023/FDSACComparison.lean` | Section IV: Corollaries 3–4, Remark 12 (Table I), `fdsacMatchedBeamformer`, Theorem 8 sharp repairs, Remark 13 |
| `Papers/arxiv_2307_15023/ConstAlphaCounterexample.lean` | Counterexample refuting the literal constant-`α` ergodic inclusion of Theorem 8 under Remark 11 (Eq. (15)) |

## Paper-to-Lean Correspondence

All Lean identifiers below are in `namespace Papers.arxiv_2307_15023`.

| Paper Reference (`Manuscript.tex`) | Formalized Declarations |
|---|---|
| §II-A Communication model (Eq. (1)) | `rayleighChannelMeasure`, `commSNR`, `commRate`, `hasLaw_norm_sq_rayleighChannel`, `hasLaw_norm_inner_sq_rayleighChannel` (`Defs.lean`) |
| §II-B Sensing model & Lemma 1 (`SR_Def_Lemma`, Eqs. (2)–(4), App. A) | `targetResponseMatrix`, `dfsacSignalMatrix`, `sensingEchoVec`, `sensingEchoMatrix`, `sensingMI_beta_eq`, `sensingRate_eq_mutualInfoRV_beta`, `sensingMI_targetMatrix_eq`, `sensingRate_eq_mutualInfoRV_targetMatrix`, `sensingMI_matrix_beta_eq`, `sensingMI_matrix_targetMatrix_eq`, `condSensingMI_beta_eq`, `sensingRate_eq_condMutualInfoRV_beta`, `condSensingMI_targetMatrix_eq`, `sensingRate_eq_condMutualInfoRV_targetMatrix`, `sensingMI_nonvacuous_witness` (`SensingMI.lean`) |
| §III-A C-C beamformer (Eq. (5)) | `ccBeamformer`, `ccBeamformer_norm_eq_one`, `commRate_ccBeamformer`, `commRate_le_ccInstCommRate` (`Defs.lean`, `ExtremeDesigns.lean`) |
| Theorem 1 (`Ergodic_Communication_Rate_C_C_Theorem`, App. B) | `ccErgodicCommRate_eq_expIntegralE1`, `ccErgodicCommRate_eq`, `digamma_nat_eq_digamma_one_add_harmonic`, `tendsto_ccErgodicCommRate_sub_asymp` (`ExtremeDesigns.lean`) |
| Remark 1 (C-C ECR slope & power offset) | `tendsto_ccErgodicCommRate_div_logb`, `tendsto_ccErgodicCommRate_sub_offset`, `ccCommPowerOffset` (`Defs.lean`, `ExtremeDesigns.lean`) |
| Theorem 2 (`Outage_Probability_UT_C_C_Theorem`, App. B) | `ccOutageProb_eq_regularizedGamma`, `ccOutageProb_eq_lowerIncompleteGamma_div`, `tendsto_ccOutageProb_asymp` (`ExtremeDesigns.lean`) |
| Remark 2 (C-C diversity order $M$) | `tendsto_ccOutageProb_diversityOrder` (`ExtremeDesigns.lean`) |
| Theorem 3 (`Average_Sensing_Rate_C_C_Theorem`, App. C) | `integrable_ccInstSensingRate`, `tendsto_ccAvgSensingRate_sub_asymp` (`ExtremeDesigns.lean`) |
| Remark 3 (C-C SR slope & power offset) | `tendsto_ccAvgSensingRate_div_logb`, `tendsto_ccAvgSensingRate_sub_offset`, `ccSensingPowerOffset` (`Defs.lean`, `ExtremeDesigns.lean`) |
| §III-B S-C beamformer (Eq. (10)) | `scBeamformer`, `scBeamformer_norm_eq_one`, `sensingRate_scBeamformer`, `sensingRate_le_scSensingRate` (`Defs.lean`, `ExtremeDesigns.lean`) |
| Theorem 4 (`Sensing_Rate_S_C_Theorem`) | `scSensingRate_eq`, `tendsto_scSensingRate_sub_asymp` (`ExtremeDesigns.lean`) |
| Remarks 4 & 5 (`BF_Influence_Sensing_1`) | `tendsto_scSensingRate_div_logb`, `tendsto_scSensingRate_sub_offset`, `ccSensingPowerOffset_sub_scSensingPowerOffset`, `strictMonoOn_harmonic_div_log_two`, `ccSensingPowerOffset_sub_scSensingPowerOffset_lt_of_lt` (`ExtremeDesigns.lean`) |
| Theorem 5 (`Ergodic_Communication_Rate_S_C_Theorem`, App. B) | `scErgodicCommRate_eq_ccErgodicCommRate_one`, `scErgodicCommRate_eq`, `tendsto_scErgodicCommRate_sub_asymp` (`ExtremeDesigns.lean`) |
| Remark 6 (S-C ECR slope & power offset) | `tendsto_scErgodicCommRate_div_logb`, `tendsto_scErgodicCommRate_sub_offset`, `scCommPowerOffset` (`Defs.lean`, `ExtremeDesigns.lean`) |
| Theorem 6 (`Outage_Probability_UT_S_C_Theorem`, App. B) | `scOutageProb_eq_ccOutageProb_one`, `scOutageProb_eq`, `tendsto_scOutageProb_asymp` (`ExtremeDesigns.lean`) |
| Remarks 7 & 8 (`BF_Influence_Communications_1`) | `tendsto_scOutageProb_diversityOrder`, `scCommPowerOffset_sub_ccCommPowerOffset`, `scCommPowerOffset_sub_ccCommPowerOffset_eq_sum`, `strictMonoOn_scCommPowerOffset_sub_ccCommPowerOffset` (`ExtremeDesigns.lean`) |
| Theorem 7 (`Optimal_Solution_Problem_CR_SR_Tradeoff`, Eqs. (12)–(13), App. D) | `IsParetoFeasible`, `paretoOptRate`, `paretoBeamformer`, `paretoEqLHS`, `paretoEqLHS_strictMonoOn_interior`, `exists_interior_root`, `paretoOptRate_unique_eq_interior`, `paretoMu_pos_of_interior`, `paretoBeamformer_interior_rates_eq`, `paretoBeamformer_kkt_conditions`, `paretoBeamformer_eq_ccBeamformer_of_le`, `paretoBeamformer_eq_scBeamformer_of_le`, `paretoBeamformer_norm_eq_one`, `isParetoFeasible_paretoBeamformer`, `paretoOptRate_isGreatest`, `paretoInterior_nonvacuous_witness` (`Defs.lean`, `ParetoEquation.lean`, `ParetoDesign.lean`) |
| Corollary 1 (`Simplified_Solution_Problem_CR_SR_Tradeoff`, Eq. (14), App. E) | `subspaceBeamformer`, `subspaceBeamformer_norm_eq_one`, `monotoneOn_commRate_subspaceBeamformer`, `antitoneOn_sensingRate_subspaceBeamformer`, `instSubspaceRateRegion_eq_instParetoRateRegion`, `instParetoRateRegion_eq_instISACRateRegion`, `instSubspaceRateRegion_eq_instISACRateRegion`, `exists_xi_of_isParetoOptimal_instISACRateRegion`, `isParetoOptimal_instISACRateRegion_nonvacuous_witness` (`Defs.lean`, `SubspaceTradeoff.lean`) |
| Remark 9 (`Subspace_Trade_Off`, Fig. 2) | `subspaceBeamformer_eq_normalize_nonneg_comb`, `exists_xi_paretoBeamformer_rates_eq`, `paretoBeamformer_mem_span`, `subspaceBeamformer_zero`, `subspaceBeamformer_one` (`SubspaceTradeoff.lean`) |
| Corollary 2 (`CR_SR_Pareto_Boundary_Asymptotic`) & Remark 10 | `paretoErgodicCommRate_mem_Icc`, `paretoAvgSensingRate_mem_Icc`, `paretoOutageProb_mem_Icc`, `paretoErgodicCommRate_zero`/`_one`, `paretoAvgSensingRate_zero`/`_one`, `paretoOutageProb_zero`/`_one`, `tendsto_paretoAvgSensingRate_div_logb`, `tendsto_paretoErgodicCommRate_div_logb`, `paretoAvgSensingRate_powerOffset_liminf_limsup`, `paretoErgodicCommRate_powerOffset_liminf_limsup`, `paretoOutageProb_diversityOrder_liminf_limsup`, `paretoOutageProb_isBigO_inv`, `beamforming_highSNRSlope_invariant_and_offset_diversity_bounded` (`ParetoAsymptotics.lean`) |
| Remark 11 (`Rate_Regio_ISAC`, Eq. (15)) | `ergodicISACConstAlphaRateRegion`, `ergodicISACAchievableRateRegion` (`Defs.lean`); see `## Formalization Notes` |
| Corollary 3 (`FDSAC_Diversity_Order_FDSAC_HSPO`) | `fdsacOutageProb_eq_regularizedGamma`, `tendsto_fdsacOutageProb_diversityOrder`, `tendsto_fdsacErgodicCommRate_div_logb`, `tendsto_fdsacErgodicCommRate_div_logb_zero`, `tendsto_fdsacSensingRate_div_logb`, `tendsto_fdsacSensingRate_div_logb_one` (`FDSACComparison.lean`) |
| Corollary 4 (`FDSAC_Rate_Region`, Eq. (16)) | `ergodicFDSACRateRegion`, `ergodicFDSACRateRegion_nonempty`, `ergodicFDSACRateRegion_cc_endpoint`, `ergodicFDSACRateRegion_sc_endpoint` (`Defs.lean`, `FDSACComparison.lean`) |
| Remark 12 (`High_SNR_Slope_Compare`, Table I) | `isac_highSNRSlope_gt_fdsac`, `isac_highSNRSlope_ge_fdsac` (`FDSACComparison.lean`) |
| Theorem 8 (`theorem_Rate_Region_Comparision`) & Remark 13 | Counterexample to literal constant-`α` ergodic inclusion: `exists_not_ergodicFDSACRateRegion_subset_ergodicISACConstAlphaRateRegion` (`ConstAlphaCounterexample.lean`). Sharp repairs: `fdsacMatchedBeamformer`, `instFDSACRateRegion_subset_instISACRateRegion`, `ergodicFDSACRateRegion_subset_ergodicISACAchievableRateRegion` (`FDSACComparison.lean`) |

## Formalization Notes

### Theorem 8 (`theorem_Rate_Region_Comparision`) under Remark 11 (`Rate_Regio_ISAC`, Eq. (15))

- **Source locations**: `Manuscript.tex:392-400` (Remark 11, Eq. (15), `Rate_Regio_ISAC`) and
  `Manuscript.tex:433-439` (Theorem 8, `theorem_Rate_Region_Comparision`) in `arXiv:2307.15023v1`.
- **Compiled statement**: Remark 11 writes the ergodic ISAC rate region using a single constant
  (channel-independent) rate-profile parameter $\alpha \in [0, 1]$ across all Rayleigh fading
  realizations $\mathbf{h}_{\rm c} \sim \mathcal{CN}(\mathbf{0}, \alpha_{\rm c} \mathbf{I}_M)$:
  $$\mathcal{C}_{\rm i} = \left\{ (\mathcal{R}^{\rm s}, \mathcal{R}^{\rm c}) \;\middle|\; \mathcal{R}^{\rm s} \in [0, \mathcal{R}_{\rm s}^\alpha], \; \mathcal{R}^{\rm c} \in [0, \mathcal{R}_{\rm c}^\alpha], \; \alpha \in [0, 1] \right\},$$
  where $\mathcal{R}_{\rm s}^\alpha = \mathbb{E}[\overline{\mathcal{R}}_{\rm s}^\alpha]$ and
  $\mathcal{R}_{\rm c}^\alpha = \mathbb{E}[\overline{\mathcal{R}}_{\rm c}^\alpha]$ are the ergodic
  averages achieved by $\mathbf{w}_\alpha^\star(\mathbf{h}_{\rm c})$. Theorem 8 then states that
  the ergodic FDSAC rate region $\mathcal{C}_{\rm f}$ (Corollary 4, Eq. (16)) satisfies
  $\mathcal{C}_{\rm f} \subseteq \mathcal{C}_{\rm i}$.
- **Mathematical note**: Under the literal constant-$\alpha$ ergodic definition of
  $\mathcal{C}_{\rm i}$ in Eq. (15), the inclusion $\mathcal{C}_{\rm f} \subseteq \mathcal{C}_{\rm i}$
  does not hold in general. Fixing a single channel-independent $\alpha$ locks the per-realization
  rate ratio $\overline{\mathcal{R}}_{\rm s}^\alpha(\mathbf{h}_{\rm c}) / \overline{\mathcal{R}}_{\rm c}^\alpha(\mathbf{h}_{\rm c})$
  to $\alpha / (1 - \alpha)$ on the interior branch. When the transmit-antenna count $M$ is large,
  the communication SNR $p \alpha_{\rm c}$ is small, and the sensing SNR
  $p N L \alpha_{\rm s} \|\mathbf{h}_{\rm s}\|^2$ is large, an FDSAC allocation with small
  bandwidth fraction $\kappa$ and power split $\mu = 1 - \Theta(M^{-1/2})$ attains an ergodic pair
  $(\mathcal{R}_{\rm s}^{\rm f}, \mathcal{R}_{\rm c}^{\rm f}) \in \mathcal{C}_{\rm f}$ that no
  single constant $\alpha \in [0, 1]$ dominates simultaneously in both coordinates—even for the
  broadside ULA steering vector $\mathbf{h}_{\rm s} = (1, \dots, 1) \in \mathbb{C}^M$ ($\theta = 0$)
  from Section V.
- **Formalized counterexample**:
  `Papers.arxiv_2307_15023.exists_not_ergodicFDSACRateRegion_subset_ergodicISACConstAlphaRateRegion`
  (`Papers/arxiv_2307_15023/ConstAlphaCounterexample.lean`) proves, under standard Lean axioms,
  the existence of valid parameters $M, N, L \ge 1$, $p, \alpha_{\rm c}, \alpha_{\rm s} > 0$, and
  the broadside ULA steering vector $\mathbf{h}_{\rm s} = (1, \dots, 1) \neq \mathbf{0}$ such that
  `¬ (ergodicFDSACRateRegion N L p αc αs hs ⊆ ergodicISACConstAlphaRateRegion N L p αc αs hs)`.
- **Formalized sharp repairs**: Both intended formulations of Theorem 8 hold universally for all
  valid system parameters ($M, N, L \ge 1$, $p, \alpha_{\rm c}, \alpha_{\rm s} > 0$,
  $\mathbf{h}_{\rm s} \neq \mathbf{0}$) and are proved in
  `Papers/arxiv_2307_15023/FDSACComparison.lean`:
  1. **Instantaneous inclusion**
     (`Papers.arxiv_2307_15023.instFDSACRateRegion_subset_instISACRateRegion`): for every nonzero
     channel pair $(\mathbf{h}_{\rm c}, \mathbf{h}_{\rm s})$, the instantaneous FDSAC rate region
     is contained in the instantaneous ISAC rate region (which coincides with the Pareto and
     subspace rate regions by Corollary 1).
  2. **Ergodic achievable inclusion**
     (`Papers.arxiv_2307_15023.ergodicFDSACRateRegion_subset_ergodicISACAchievableRateRegion`):
     defining the ergodic ISAC achievable rate region over measurable channel-adaptive unit-norm
     beamforming policies $\mathbf{w} : \mathbb{C}^M \to \mathbb{C}^M$, we have
     $\mathcal{C}_{\rm f} \subseteq \mathcal{C}_{\rm i}^{\mathrm{ach}}$ via the explicit
     measurable phase-aligned subspace policy `Papers.arxiv_2307_15023.fdsacMatchedBeamformer`.
