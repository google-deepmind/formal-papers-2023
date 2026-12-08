# Federated TD Learning over Finite-Rate Erasure Channels (`arXiv:2305.08104v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the finite-time convergence analysis and multi-agent linear speedup of Quantized Federated Temporal-Difference Learning (`QFedTD`) over Bernoulli erasure channels under Markovian sampling, following Dal Fabbro, Mitra, and Pappas (`arXiv:2305.08104v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Federated TD Learning over Finite-Rate Erasure Channels: Linear Speedup under Markovian Sampling*
- **Author(s)**: Nicolò Dal Fabbro, Aritra Mitra, George J. Pappas
- **Copyright**: Copyright © 2023 Nicolò Dal Fabbro, Aritra Mitra, George J. Pappas (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.08104 (`arXiv:2305.08104v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

None.

## Scope & Mathematical Content

Every formalizable mathematical definition, standing assumption, intermediate lemma, main finite-time theorem, and linear-speedup corollary in `ExtendedTechnicalReport.tex` (`arXiv:2305.08104v1`, Sections 2–4) is formalized inside `namespace Papers.arxiv_2305_08104`:

1. **MDP Policy Evaluation & Feature Geometry (`MDPFoundations.lean`)**:
   - Induced Markov reward process (`mrpTransition`, `mrpReward`), discounted value function (`ProbabilityTheory.policyValue`, `policyValue_apply_eq`), and Bellman operator (`bellmanMRP`, `bellmanMRP_policyValue`).
   - Normalized row features (`IsNormalizedFeatures`), full column rank (`HasFullColumnRank`), weighted feature covariance $\Sigma = \Phi^\top \mathbf{D} \Phi$ (`weightedCov`), and strictly positive minimum eigenvalue $\omega = \lambda_{\min}(\Sigma) \in (0, 1]$ (`covMinEig`, `covMinEig_pos`, `covMinEig_le_one`).
   - Sample and steady-state $\mathrm{TD}(0)$ update directions (`tdDir`, `steadyTDDir`), $\mathbf{D}$-weighted projected Bellman fixed-point characterization (`IsProjectedBellmanFixedPoint`, `weightedStarProjection`, `steadyTDDir_eq_zero_iff_starProjection`, `existsUnique_steadyTDDir_eq_zero`, `tdOptimalParam`), negative coercivity (`inner_sub_steadyTDDir_ge`, ), 2-Lipschitz continuity (`norm_tdDir_sub_le`, `norm_steadyTDDir_sub_le`, ), and linear norm growth (`norm_tdDir_le`, `norm_tdDir_sq_le`, ).
2. **Unbiased Quantization & Bernoulli Erasure Channels (`ChannelAndProbability.lean`)**:
   - Unbiased stochastic quantizer with relative variance factor $\zeta \ge 0$ (`IsUnbiasedQuantizer`, , plus `idQuantizer_isUnbiasedQuantizer`), Bernoulli erasure indicator moments, infinite-product prefix/tail factorizations, and elementary step-size and affine-recurrence inequalities.
3. **Markov Chain Mixing, Value-Function Trajectory Identity & `QFedTD` Joint Probability Space (`MixingAndProcess.lean`)**:
   - Geometric total-variation mixing under irreducibility and aperiodicity (, `exists_geom_tvDistVec_pow_le`), conditional $\mathrm{TD}(0)$ mixing time $\tau_\epsilon$ (`IsTDMixingTime`, `tdMixingTime`, ), logarithmic mixing-time bound $\tau_\epsilon \le K \log(1/\epsilon)$ (`exists_tdMixingTime_le_mul_log`), discounted expected cumulative reward identity (`summable_pow_mul_mrpReward`, `policyValue_eq_integral_tsum`, ), canonical `QFedTDProbSpace`, product probability measure `qfedTDMeasure`, and the `QFedTD` parameter recursion (`qfedTDIterate`, ).
4. **Prefix Conditioning & $L^2(\mathbb{P})$ Integrability (`ProcessMoments.lean`)**:
   - Finite-horizon prefix representation (`qfedTDPrefixIter`, `qfedTDIterate_eq_qfedTDPrefixIter`), step-$k$ product measure factorization (`qfedTDStepSplit`, `qfedTDMeasure_map_stepSplit`), conditional quantization and erasure expectations (`integral_step_quant_inner_eq_zero`, `integral_step_quant_norm_sq_le`, `integral_erasure_mul_pref_eq`, `integral_erasure_mul_erasure_mul_pref_eq`), and $L^2(\mathbb{P})$ integrability (`memLp_qfedTDIterate`, `memLp_localTDAt`, `memLp_steadyFedDirAt`, `memLp_aggDirAt`).
5. **Mean-Square Error Recursion & Coarse Second-Moment Bound (`MomentRecursion.lean`)**:
   - Exact expected squared error recursion (`qfedTD_recursion_identity`, ) and coarse direction second-moment bound (`integral_norm_aggDirAt_sq_coarse_le`, ).
6. **Tight Second-Moment Bound (`DirectionSecondMoment.lean`)**:
   - Cross-agent trajectory independence (`jointTrajMeasure_integral_inner_eval_ne`), unquantized aggregated direction bound (`integral_norm_unquantizedFedDirAt_sq_le`), quantization variance bound (`integral_norm_aggDirQuantErr_sq_bound`), and Lemma 2 (`lemma_claim_1`, ).
7. **Multi-Step Displacement Bound (`DisplacementBound.lean`)**:
   - Lemma 3 (`lemma_claim_2`, ) bounding $\mathbb{E}[\delta_{k,\tau}^2]$ for $\alpha \le \frac{1}{484\tau\zeta'}$ and $k \ge 2\tau$, together with the delayed pairing conditioning identity (`psiAt_T2_mixing_pairing_eq`).
8. **Mixing-Time Pairing Bound (`MixingPairingTerms.lean`, `TechnicalLemmas.lean`)**:
   - Individual residual pairing bounds (`psiAt_lipschitz_pairing_bound`, `lemma_claim_3_T5_eq_zero`, `lemma_claim_3_T1_bound`, `lemma_claim_3_T2_bound`) and Lemma 4 (`lemma_claim_3`, ) decomposing $\psi_k = T_1 + T_2 + T_3 + T_4 + T_5$ and bounding $\mathbb{E}[\psi_k]$ with explicit constants $(3191, 2461, 30)$.
9. **Main Finite-Time Convergence & Linear Speedup (`MainResults.lean`)**:
   - Burn-in growth bound (`qfedTD_initial_growth_bound`), Theorem 1 (`qfedTD_finite_time_bound`, `qfedTD_finite_time_bound_of_irreducible_aperiodic`, ) with universal constants $C_0 = 6446$, $C_2 = 5162$, $C_3 = 61$, and $C_1 = 4\delta_0^2 + 2p\sigma^2$, Corollary 1 (`qfedTD_linear_speedup`, `qfedTD_linear_speedup_of_irreducible_aperiodic`, ) with explicit constant $5229$, and the logarithmic mixing-time bound $\tau_{\alpha^2} \le 2K\log(\omega(1-\gamma)pT)$ (`qfedTD_mixing_time_log_bound`).
10. **Intended-Domain Witnesses (`Witnesses.lean`)**:
    - Genuinely randomized unbiased quantizer with $\zeta = 2 > 1$ (`bernoulliScaleQuantizer`, `isUnbiasedQuantizer_bernoulliScaleQuantizer`).
    - Concrete 2-state, 2-feature, 2-agent erasure-channel witnesses: `exists_joint_nondegenerate_qfedTD_instance` (Theorem 1), `exists_joint_nondegenerate_qfedTD_correlated_quantized_instance` (Theorem 1 directly under Assumption 1 with genuinely non-i.i.d. Markov chain `Matrix.flipChainFinTwo`, $p = 1/2$, and randomized quantizer $\zeta = 2 > 1$), `exists_joint_nondegenerate_qfedTD_linear_speedup_instance` (unconditional Corollary 1 witness with $N = 2$, $p = 1/2$, $\zeta = 2 > 1$, $T = 10^8$), and the single-agent noiseless specialization ($N = 1, p = 1, \zeta = 0$, `qfedTD_single_agent_noiseless_specialization`).

Section 5 of `arXiv:2305.08104v1` consists solely of numerical plots on a synthetic 20-state MDP and contains no formal mathematical statements.

## Module Inventory

| Module | Paper Reference | Key Declarations |
|---|---|---|
| `Papers/arxiv_2305_08104/` | Top-level export | Re-exports all 11 submodules |
| `Papers/arxiv_2305_08104/MDPFoundations.lean` | Sec. 2–4, , ,  | `weightedCov`, `covMinEig`, `tdDir`, `steadyTDDir`, `tdOptimalParam`, `inner_sub_steadyTDDir_ge`, `norm_tdDir_sub_le`, `norm_tdDir_le` |
| `Papers/arxiv_2305_08104/ChannelAndProbability.lean` | Sec. 2,  | `IsUnbiasedQuantizer`, `erasureIndicator`, `agentQuantMeasure`, `agentErasureMeasure`, `affine_recurrence_bound` |
| `Papers/arxiv_2305_08104/MixingAndProcess.lean` | Sec. 2–3, , , ,  | `IsTDMixingTime`, `tdMixingTime`, `exists_tdMixingTime_le_mul_log`, `policyValue_eq_integral_tsum`, `QFedTDProbSpace`, `qfedTDMeasure`, `qfedTDIterate` |
| `Papers/arxiv_2305_08104/ProcessMoments.lean` | Sec. 4 | `qfedTDPrefixIter`, `qfedTDStepSplit`, `integral_step_quant_inner_eq_zero`, `integral_erasure_mul_pref_eq`, `memLp_qfedTDIterate` |
| `Papers/arxiv_2305_08104/MomentRecursion.lean` | Sec. 4, ,  | `δSqAt_succ_eq`, `qfedTD_recursion_identity`, `integral_norm_aggDirAt_sq_coarse_le` |
| `Papers/arxiv_2305_08104/DirectionSecondMoment.lean` | Sec. 4, Lemma 2 | `jointTrajMeasure_integral_inner_eval_ne`, `integral_norm_unquantizedFedDirAt_sq_le`, `lemma_claim_1` |
| `Papers/arxiv_2305_08104/DisplacementBound.lean` | Sec. 4, Lemma 3 | `qfedTDIterate_stepSize_zero`, `lemma_claim_2`, `psiAt_T2_mixing_pairing_eq` |
| `Papers/arxiv_2305_08104/MixingPairingTerms.lean` | Sec. 4, Lemma 4 | `psiAt_lipschitz_pairing_bound`, `lemma_claim_3_T5_eq_zero`, `lemma_claim_3_T1_bound` |
| `Papers/arxiv_2305_08104/TechnicalLemmas.lean` | Sec. 4, Lemma 4 | `lemma_claim_3` |
| `Papers/arxiv_2305_08104/MainResults.lean` | Sec. 3–4, Theorem 1, Corollary 1 | `qfedTD_initial_growth_bound`, `qfedTD_finite_time_bound`, `qfedTD_finite_time_bound_of_irreducible_aperiodic`, `qfedTD_linear_speedup`, `qfedTD_linear_speedup_of_irreducible_aperiodic`, `qfedTD_mixing_time_log_bound` |
| `Papers/arxiv_2305_08104/Witnesses.lean` | Sec. 3, , ,  | `bernoulliScaleQuantizer`, `exists_joint_nondegenerate_qfedTD_instance`, `exists_joint_nondegenerate_qfedTD_correlated_quantized_instance`, `exists_joint_nondegenerate_qfedTD_linear_speedup_instance`, `qfedTD_single_agent_noiseless_specialization` |
