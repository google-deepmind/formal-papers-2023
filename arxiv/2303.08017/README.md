# Reliable Beamforming at Terahertz Bands: Are Causal Representations the Way Forward?

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, problem formulations, generalized-eigenvector
beamforming derivations, variational causal network (VCN) inference framework, and end-to-end
terahertz MIMO benchmarks from `arXiv:2303.08017v1`.

## Source & Attribution

- **Title**: *Reliable Beamforming at Terahertz Bands: Are Causal Representations the Way Forward?*
- **Authors**: Christo Kurisummoottil Thomas and Walid Saad (Wireless@VT, Bradley Department of
  Electrical and Computer Engineering, Virginia Tech, Arlington, VA, USA)
- **Copyright**: Copyright © 2023 Christo Kurisummoottil Thomas and Walid Saad (retained under
  `CC BY 4.0`; original research supported by the Office of Naval Research (ONR) under MURI grant
  N00014-19-1-2621).
- **Source**: [https://arxiv.org/abs/2303.08017](https://arxiv.org/abs/2303.08017)
  (`arXiv:2303.08017v1`, submitted March 14, 2023; arXiv cs.IT (2023); compiled LaTeX source
  `main.tex`).
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  canonical license summary [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/),
  full legal code [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode).
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  `CC BY 4.0`; see [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2303_08017/` and
  `Papers/arxiv_2303_08017/*.lean`) and companion `README.md` (`## Formalization Notes`) are an
  AI-generated mathematical formalization adapted from the source preprint `arXiv:2303.08017v1`,
  including repaired formulations where printed equations contain algebraic or typographical
  discrepancies (documented below under `## Formalization Notes`). No endorsement by or affiliation
  with the original authors or copyright holders is implied.

## Formalization Scope

All analytical definitions, optimization subproblems, and theorem statements in Sections 1–3 of
`arXiv:2303.08017v1` are formalized and verified under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), without custom axioms or `sorry` placeholders:

1. **Section 2 — System Model (`Papers/arxiv_2303_08017/SystemModel.lean`)**:
   - Subspace dimension constraint $D \le \min(M, N)$ (`Papers.arxiv_2303_08017.ValidSubspaceDim`),
     canonical real-to-complex causal state embedding (`Papers.arxiv_2303_08017.toComplexVec`),
     Hermitian rank-1 outer product $\boldsymbol{z}_k \boldsymbol{z}_k^T = \boldsymbol{z}_k
     \boldsymbol{z}_k^H$ (`Papers.arxiv_2303_08017.causalOuterMatrix`), and semantic weighting
     factor $w_{\widehat{z}_k} = p(\boldsymbol{y}_k \mid z_k)\, S_s(z_k)\, Z_{\doublehat{z}_k z_k}$
     (`Papers.arxiv_2303_08017.semanticWeight`).
   - Two-component convex combinations $\boldsymbol{V}_k^{(t)} = \lambda \widehat{\boldsymbol{V}}_k^{(t)}
     + (1 - \lambda)\widetilde{\boldsymbol{V}}_k^{(t)}$ (`Papers.arxiv_2303_08017.beamformingMatrix`)
     and $\boldsymbol{z}_k^{(t)} = \beta \widehat{\boldsymbol{z}}_k^{(t)} +
     (1 - \beta)\widetilde{\boldsymbol{z}}_k^{(t)}$ (`Papers.arxiv_2303_08017.causalState`).
   - Downlink multi-user MIMO observation model after receive combining (Equation (1),
     : `Papers.arxiv_2303_08017.desiredSignal`,
     `Papers.arxiv_2303_08017.multiUserInterference`, `Papers.arxiv_2303_08017.combinedNoise`,
     `Papers.arxiv_2303_08017.receivedSignal`), total transmit waveform superposition
     (`Papers.arxiv_2303_08017.receivedSignal_eq_conjTranspose_mulVec_total`), equal-power
     factorization (`Papers.arxiv_2303_08017.receivedSignal_of_const_power`), and zero-forcing
     interference cancellation (`Papers.arxiv_2303_08017.multiUserInterference_eq_zero_of_effChannel_orthog`).
   - Terahertz delay-domain multipath channel model (Equation (2), :
     `Papers.arxiv_2303_08017.pathResponseMatrix`, `Papers.arxiv_2303_08017.thzDelayChannel`),
     line-of-sight (LOS) path gain $\alpha_0 = \frac{c}{4\pi f r} e^{-\kappa(f)r/2} e^{-j 2\pi f \tau_0}$
     with molecular absorption attenuation (`Papers.arxiv_2303_08017.losChannelGain`,
     `Papers.arxiv_2303_08017.norm_losChannelGain`,
     `Papers.arxiv_2303_08017.norm_losChannelGain_anti_kappa`), and subcarrier frequency-domain
     channel synthesis (`Papers.arxiv_2303_08017.thzSubcarrierChannel`).
   - Orthogonal LMMSE channel decomposition $\boldsymbol{H}_k = \widehat{\boldsymbol{H}}_k +
     \widetilde{\boldsymbol{H}}_k$ with its Pythagorean Gram identity
     (`Papers.arxiv_2303_08017.lmmseChannelSum`,
     `Papers.arxiv_2303_08017.mul_conjTranspose_lmmseChannelSum_of_orthog`) and posterior mode
     characterization (Equation (3), : `Papers.arxiv_2303_08017.IsPosteriorMode`,
     `Papers.arxiv_2303_08017.isPosteriorMode_iff_log_le`,
     `Papers.arxiv_2303_08017.isPosteriorMode_prod_iff`).

2. **Section 3 & Section 3.1 — Problem Formulation and Semantic Information Measure
   (`Papers/arxiv_2303_08017/SemanticInformation.lean` & `Papers/arxiv_2303_08017/MatrixLogDet.lean`)**:
   - Euclidean semantic state distortion $E(\boldsymbol{z}_k, \doublehat{\boldsymbol{z}}_k) =
     \|\boldsymbol{z}_k - \doublehat{\boldsymbol{z}}_k\|^2$
     (`Papers.arxiv_2303_08017.semanticStateDistortion`), scalar semantic information distortion
     $E(S, \widehat{S}) = |S - \widehat{S}|^2$ (`Papers.arxiv_2303_08017.semanticInfoDistortion`),
     and the $\delta$-threshold semantic message space (`Papers.arxiv_2303_08017.semanticMessageSpace`).
   - Measure-theoretic semantic reliability probabilities
     $p(E(\boldsymbol{z}_k, \doublehat{\boldsymbol{z}}_k) \le \delta)$ and
     $p(E(\boldsymbol{z}_k, \doublehat{\boldsymbol{z}}_k) < \delta)$
     (`Papers.arxiv_2303_08017.semanticReliabilityLe`,
     `Papers.arxiv_2303_08017.semanticReliabilityLt`), the Problem $\mathcal{P}_1$ reliability
     constraint (`Papers.arxiv_2303_08017.IsP1Reliable`), and the max-min fairness objective
     $\min_k \mathbb{E}_q[S_k(\boldsymbol{z}_k; \boldsymbol{y}_k)]$ (Equation (4), :
     `Papers.arxiv_2303_08017.minUserSemanticInfo`).
   - Receiver's extracted semantic information measure and log-determinant upper bound (Equation (5),
     : `Papers.arxiv_2303_08017.extractedSemanticInfo`,
     `Papers.arxiv_2303_08017.semanticInfoUpperBound`), Gibbs' non-negativity inequality via
     `InformationTheory.discreteKLDiv_nonneg`
     (`Papers.arxiv_2303_08017.extractedSemanticInfo_nonneg_of_similarity_one`), complex Hermitian
     matrix Jensen's inequality for $\log\det$ (`Papers.arxiv_2303_08017.sum_mul_log_re_det_le_log_re_det_sum`,
     `Papers.arxiv_2303_08017.expected_log_re_det_inv_mul_le`), and step `(a)` of Equation (5)
     (`Papers.arxiv_2303_08017.expected_semanticInfoUpperBound_le`,
     `Papers.arxiv_2303_08017.expected_extractedSemanticInfo_le_upperBound`,
     `Papers.arxiv_2303_08017.expected_extractedSemanticInfo_le_upperBound_witness`).
   - Transmit and combined receive covariance matrices (`Papers.arxiv_2303_08017.userTransmitCov`,
     `Papers.arxiv_2303_08017.userReceivedCov`), interference-plus-noise covariance
     $\boldsymbol{R}_{\overline{k}}$ (`Papers.arxiv_2303_08017.interferenceNoiseCov`), and total
     covariance $\boldsymbol{R}_k$ (`Papers.arxiv_2303_08017.signalInterferenceNoiseCov`).
   - Repaired second-moment expansion of $\mathbb{E}_q[\boldsymbol{W}_k^H \widehat{\boldsymbol{H}}_k
     \boldsymbol{V}_i \boldsymbol{z}_i \boldsymbol{z}_i^T \boldsymbol{V}_i^H
     \widehat{\boldsymbol{H}}_k^H \boldsymbol{W}_k]$ under zero-mean fluctuation
     $\mathbb{E}_q[\widetilde{\boldsymbol{V}}_i] = 0$ (Equation (6), :
     `Papers.arxiv_2303_08017.expected_userTransmitCov_of_zero_mean`,
     `Papers.arxiv_2303_08017.expected_userReceivedCov_of_zero_mean`) together with
     counterexamples to the swapped coefficients and remainder term in the printed formula
     (`Papers.arxiv_2303_08017.printedEqExpRHS`,
     `Papers.arxiv_2303_08017.printedEqExp_ne_expected_userReceivedCov`,
     `Papers.arxiv_2303_08017.printedEqExp_no_remainder_exists`).

3. **Section 3.2 — Causality-Aware Beamforming with Generalized Eigenvectors
   (`Papers/arxiv_2303_08017/GeneralizedEigenvector.lean` &
   `Papers/arxiv_2303_08017/ProblemP3Bisection.lean`)**:
   - Subproblem $\mathcal{P}_2$ decomposition into concave signal and convex leakage terms
     (Equation (7), : `Papers.arxiv_2303_08017.p2SignalTerm`,
     `Papers.arxiv_2303_08017.p2LeakageTerm`, `Papers.arxiv_2303_08017.p2Objective`,
     `Papers.arxiv_2303_08017.p2Objective_eq_sum_all`,
     `Papers.arxiv_2303_08017.p2SignalTerm_concaveOn_posSemidef`,
     `Papers.arxiv_2303_08017.p2LeakageTerm_convexOn_posSemidef`,
     `Papers.arxiv_2303_08017.p2Leakage_surrogate_le`,
     `Papers.arxiv_2303_08017.p2Leakage_surrogate_eq_self`).
   - Theorem 1 (, Equation (8), ) transmit and receive
     signal and leakage matrices $\boldsymbol{S}_{t,k}, \boldsymbol{I}_{t,k}, \boldsymbol{S}_{r,k},
     \boldsymbol{I}_{r,k}$ (`Papers.arxiv_2303_08017.txSignalMatrix`,
     `Papers.arxiv_2303_08017.txLeakageMatrix`, `Papers.arxiv_2303_08017.rxSignalMatrix`,
     `Papers.arxiv_2303_08017.rxLeakageMatrix`) with Hermitian symmetry and Kronecker / rank-1
     factorizations.
   - Difference-of-convex (DC) first-order Taylor linearized objective (Equation (9),
     : `Papers.arxiv_2303_08017.dcLinearizedObjective`,
     `Papers.arxiv_2303_08017.dcLinearizedObjective_eq_p2SignalTerm_sub_quadForm`), directional
     `HasDerivAt` stationarity proofs
     (`Papers.arxiv_2303_08017.hasDerivAt_dcLinearizedObjective_dir`,
     `Papers.arxiv_2303_08017.hasDerivAt_dcLinearizedObjective_eq_zero_iff_isGeneralizedEigenvector`,
     `Papers.arxiv_2303_08017.hasDerivAt_rayleighQuotient_eq_zero_iff_isGeneralizedEigenvector`),
     and Kronecker vectorization identities
     (`Papers.arxiv_2303_08017.txSignalMatrix_mulVec_vec`,
     `Papers.arxiv_2303_08017.txLeakageMatrix_mulVec_vec`).
   - Generalized eigenvector predicates (`Papers.arxiv_2303_08017.IsGeneralizedEigenvector`,
     `Papers.arxiv_2303_08017.IsColumnwiseGEV`,
     `Papers.arxiv_2303_08017.IsDominantColumnwiseGEV`), Theorem 1 transmit and receive stationarity
     equivalences (Equation (10), , and Equation (8), :
     `Papers.arxiv_2303_08017.matrix_stationarity_iff_eq_gev`,
     `Papers.arxiv_2303_08017.eq_gev_iff_isGeneralizedEigenvector_tx`,
     `Papers.arxiv_2303_08017.theorem_gev_tx_stationarity_iff`,
     `Papers.arxiv_2303_08017.theorem_gev_rx_stationarity_iff`), generalized Rayleigh quotient
     signal-to-leakage ratios (`Papers.arxiv_2303_08017.rayleighQuotient_eq_of_isGeneralizedEigenvector`,
     `Papers.arxiv_2303_08017.IsColumnwiseGEV.rayleighQuotient_eq`,
     `Papers.arxiv_2303_08017.IsDominantColumnwiseGEV.rayleighQuotient_eq`), and semantic null-space
     orthogonality (`Papers.arxiv_2303_08017.txLeakageMatrix_mulVec_vec_eq_zero_of_active_channel_null`,
     `Papers.arxiv_2303_08017.conjTranspose_mul_rxLeakageMatrix_mul_eq_zero_of_effChannel_null`).
   - Max-min causal representation subproblem $\mathcal{P}_3$ (Equation (11), :
     `Papers.arxiv_2303_08017.IsP3Feasible`), positive semidefiniteness of the rank-1 SDP lifting
     $\widehat{\boldsymbol{Z}}_k = \boldsymbol{z}_k \boldsymbol{z}_k^H$
     (`Papers.arxiv_2303_08017.re_star_dotProduct_causalOuterMatrix_mulVec_nonneg`), and Algorithm 1 bisection convergence and bracketing invariants
     (`Papers.arxiv_2303_08017.bisectionMid`, `Papers.arxiv_2303_08017.bisectionStep`,
     `Papers.arxiv_2303_08017.bisectionIter`, `Papers.arxiv_2303_08017.bisectionIter_width`,
     `Papers.arxiv_2303_08017.bisectionIter_bounds`,
     `Papers.arxiv_2303_08017.bisectionIter_invariant`,
     `Papers.arxiv_2303_08017.bisectionIter_dist_le_of_threshold`).
   - Concrete self-consistent terahertz MIMO covariance and GEV benchmarks constructed via
     `interferenceNoiseCov` and `signalInterferenceNoiseCov` (`Papers.arxiv_2303_08017.benchmarkRBar`,
     `Papers.arxiv_2303_08017.benchmarkR`,
     `Papers.arxiv_2303_08017.benchmark_isGeneralizedEigenvector_tx`,
     `Papers.arxiv_2303_08017.benchmark_isColumnwiseGEV_rx`,
     `Papers.arxiv_2303_08017.benchmark_isDominantColumnwiseGEV_rx`,
     `Papers.arxiv_2303_08017.benchmark_isDominantColumnwiseGEV_rx_strict_subspace`,
     `Papers.arxiv_2303_08017.benchmark_p2SignalTerm_pos`).

4. **Sections 3.3–3.6 — Proposed Variational Causal Network (VCN)
   (`Papers/arxiv_2303_08017/VariationalCausalNetwork.lean`)**:
   - Trajectory generative factorization and additive log-likelihood decomposition (Equation (14):
     `Papers.arxiv_2303_08017.vcnStepUserFactor`, `Papers.arxiv_2303_08017.vcnGenerativeIntegrand`,
     `Papers.arxiv_2303_08017.log_vcnGenerativeIntegrand`,
     `Papers.arxiv_2303_08017.vcnGenerativeMarginal`) and mean-field factored variational posterior
     (`Papers.arxiv_2303_08017.factoredVariationalPosterior`,
     `Papers.arxiv_2303_08017.sum_factoredVariationalPosterior_eq_one`).
   - Discrete Kullback–Leibler divergence on `InformationTheory.discreteKLDiv`
     (`Papers.arxiv_2303_08017.discreteKLDiv_factoredVariationalPosterior`) and the variational
     Evidence Lower Bound (ELBO, Equation (15): `Papers.arxiv_2303_08017.singleStepElbo`,
     `Papers.arxiv_2303_08017.vcnElbo`,
     `Papers.arxiv_2303_08017.singleStepElbo_eq_log_marginal_sub_kl`,
     `Papers.arxiv_2303_08017.singleStepElbo_le_log_marginal`,
     `Papers.arxiv_2303_08017.singleStepElbo_eq_log_marginal_of_eq_posterior`).
   - Observational and interventional Causal Graphical Model (CGM) factorizations and DAG
     normalization grounded on `Digraph` and `ProbabilityTheory.bayesianJointDist` from
     `PaperLib.Probability.GraphicalModel.BayesianNetwork`
     (`Papers.arxiv_2303_08017.cgmObservationalJoint`,
     `Papers.arxiv_2303_08017.isProbDist_cgmObservationalJoint`,
     `Papers.arxiv_2303_08017.sum_cgmObservationalJoint_eq_one`,
     `Papers.arxiv_2303_08017.cgmInterventionalJoint`,
     `Papers.arxiv_2303_08017.cgmInterventionalJoint_eq_prod_ite`,
     `Papers.arxiv_2303_08017.cgmInterventionalJoint_eq_bayesianJointDist`,
     `Papers.arxiv_2303_08017.isProbDist_cgmInterventionalJoint`,
     `Papers.arxiv_2303_08017.sum_cgmInterventionalJoint_eq_one`,
     `Papers.arxiv_2303_08017.exists_nontrivial_cgm_dag_witness`).
   - Hadamard-masked interventional causal state transition model (Equation (12),
     : `Papers.arxiv_2303_08017.maskedCausalParent`,
     `Papers.arxiv_2303_08017.causalStateObsTransition`,
     `Papers.arxiv_2303_08017.causalStateIntervTransition`,
     `Papers.arxiv_2303_08017.causalStateIntervTransition_of_binary_mask`), normalized DFT
     beamforming codebook on canonical `Matrix.dftMatrix`
     (`Papers.arxiv_2303_08017.dftCodebookMatrix`,
     `Papers.arxiv_2303_08017.sum_normSq_dftCodebookMatrix_col`), and interventional beamforming
     transition model (Equation (13), :
     `Papers.arxiv_2303_08017.bfInterventionMask`, `Papers.arxiv_2303_08017.maskedBeamformer`,
     `Papers.arxiv_2303_08017.beamformerIntervTransition`,
     `Papers.arxiv_2303_08017.beamformerIntervTransition_of_binary_mask`).
   - Logistic sigmoid (`Real.sigmoid`) Bernoulli graph edge and intervention mask parameterization
     (`Papers.arxiv_2303_08017.expectedGraphEdgeCount`,
     `Papers.arxiv_2303_08017.expectedIntervMaskCount`) and sparsity-regularized multi-environment
     training objective (Equation (16): `Papers.arxiv_2303_08017.vcnTrainingObjective`,
     `Papers.arxiv_2303_08017.vcnTrainingObjective_le_sum_expectedElbo`,
     `Papers.arxiv_2303_08017.vcnTrainingObjective_strictAnti_graphCard`).

5. **End-to-End Cross-Section Synthesis and 300 GHz Benchmark
   (`Papers/arxiv_2303_08017/EndToEndBridge.lean`)**:
   - Bridges the VCN factored variational posterior to the Equation (3) posterior mode
     (`Papers.arxiv_2303_08017.isPosteriorMode_factoredVariationalPosterior_iff`), the repaired
     Equation (6) covariance expansion, and the Equation (15) ELBO bound
     (`Papers.arxiv_2303_08017.endToEnd_expected_userReceivedCov_of_vcnPosterior`).
   - Connects the Equation (5) semantic information upper bound to the Equation (7) Problem
     $\mathcal{P}_2$ signal term (`Papers.arxiv_2303_08017.semanticInfoUpperBound_eq_sum_p2SignalTerm`,
     `Papers.arxiv_2303_08017.extractedSemanticInfo_le_sum_p2SignalTerm`) and unifies two-component
     zero-forcing, semantic leakage nulling, DC objective reduction, and Problem
     $\mathcal{P}_1 \leftrightarrow \mathcal{P}_3$ max-min feasibility
     (`Papers.arxiv_2303_08017.endToEnd_zeroInterference_gev_maxMin`).
   - Formalizes the Figure 1 (`VCN.png`, ) semantic richness beam-shaping
     property (`Papers.arxiv_2303_08017.benchmark_semanticRichness_beamShaping`) and a concrete 300 GHz,
     2-user, $2 \times 2$ terahertz MIMO and 2-environment VCN instantiation
     (`Papers.arxiv_2303_08017.endToEnd_thz_vcn_gev_benchmark`).

**Note on Section 4 (Simulation Results)**: Section 4 (lines 616–626, Table 1 simulation
parameters and Figures 2–3 empirical curves `SemanticReliability.eps` and
`SemanticSE_ICASSP.eps`) reports numerical Monte Carlo evaluations over random Erdős–Rényi graphs
and neural network training runs, which are outside the scope of algebraic theorem proving. The
physical 300 GHz line-of-sight link gain from Table 1 and the multi-user semantic beam-width
mechanism of Figure 1 (`VCN.png`) are formalized analytically in
`Papers.arxiv_2303_08017.benchmarkLosGain300GHz` and
`Papers.arxiv_2303_08017.benchmark_semanticRichness_beamShaping`.

## Source-to-Lean Correspondence

| Paper Location (`main.tex`) | Mathematical Object / Result | Lean 4 Declarations |
| :--- | :--- | :--- |
| Sec. 2, line 337 | Subspace constraint $D \le \min(M, N)$ and causal outer product $\boldsymbol{z}_k \boldsymbol{z}_k^T$ | `Papers.arxiv_2303_08017.ValidSubspaceDim`, `Papers.arxiv_2303_08017.toComplexVec`, `Papers.arxiv_2303_08017.causalOuterMatrix` |
| Sec. 2, line 338 | Two-component decompositions $\boldsymbol{V}_k^{(t)}, \boldsymbol{z}_k^{(t)}$ | `Papers.arxiv_2303_08017.beamformingMatrix`, `Papers.arxiv_2303_08017.causalState` |
| Sec. 2, Eq. (1) | Downlink received signal after combining and zero-forcing cancellation | `Papers.arxiv_2303_08017.desiredSignal`, `Papers.arxiv_2303_08017.multiUserInterference`, `Papers.arxiv_2303_08017.combinedNoise`, `Papers.arxiv_2303_08017.receivedSignal`, `Papers.arxiv_2303_08017.receivedSignal_eq_conjTranspose_mulVec_total`, `Papers.arxiv_2303_08017.receivedSignal_of_const_power` |
| Sec. 2, Eq. (2) | Terahertz delay-domain multipath channel, LOS path gain $\alpha_0$, and subcarrier channel $\boldsymbol{H}_f$ | `Papers.arxiv_2303_08017.pathResponseMatrix`, `Papers.arxiv_2303_08017.thzDelayChannel`, `Papers.arxiv_2303_08017.losChannelGain`, `Papers.arxiv_2303_08017.norm_losChannelGain`, `Papers.arxiv_2303_08017.thzSubcarrierChannel` |
| Sec. 2, Eq. (3) | Orthogonal LMMSE channel sum $\boldsymbol{H}_k = \widehat{\boldsymbol{H}}_k + \widetilde{\boldsymbol{H}}_k$ and posterior mode | `Papers.arxiv_2303_08017.lmmseChannelSum`, `Papers.arxiv_2303_08017.mul_conjTranspose_lmmseChannelSum_of_orthog`, `Papers.arxiv_2303_08017.IsPosteriorMode`, `Papers.arxiv_2303_08017.isPosteriorMode_factoredVariationalPosterior_iff` |
| Fig. 1 & Sec. 3.2, line 478 | Semantic richness beam-shaping and active-channel leakage nulling | `Papers.arxiv_2303_08017.txLeakageMatrix_mulVec_vec_eq_zero_of_active_channel_null`, `Papers.arxiv_2303_08017.benchmark_semanticRichness_beamShaping` |
| Sec. 3, lines 377–383 | Semantic state distortion, semantic info distortion, and semantic message space | `Papers.arxiv_2303_08017.semanticStateDistortion`, `Papers.arxiv_2303_08017.semanticInfoDistortion`, `Papers.arxiv_2303_08017.semanticMessageSpace`, `Papers.arxiv_2303_08017.semanticReliabilityLe` |
| Sec. 3, Eq. (4) | Problem $\mathcal{P}_1$ max-min semantic information and reliability constraint | `Papers.arxiv_2303_08017.semanticReliabilityLt`, `Papers.arxiv_2303_08017.IsP1Reliable`, `Papers.arxiv_2303_08017.minUserSemanticInfo` |
| Sec. 3.1, Eq. (5) | Extracted semantic information measure, matrix Jensen's inequality, and log-det upper bound `(a)` | `Papers.arxiv_2303_08017.extractedSemanticInfo`, `Papers.arxiv_2303_08017.semanticInfoUpperBound`, `Papers.arxiv_2303_08017.sum_mul_log_re_det_le_log_re_det_sum`, `Papers.arxiv_2303_08017.expected_log_re_det_inv_mul_le`, `Papers.arxiv_2303_08017.expected_extractedSemanticInfo_le_upperBound`, `Papers.arxiv_2303_08017.expected_extractedSemanticInfo_le_upperBound_witness` |
| Sec. 3.1, line 416 | Covariance matrices $\boldsymbol{R}_{\overline{k}}$ and $\boldsymbol{R}_k$ | `Papers.arxiv_2303_08017.userTransmitCov`, `Papers.arxiv_2303_08017.userReceivedCov`, `Papers.arxiv_2303_08017.interferenceNoiseCov`, `Papers.arxiv_2303_08017.signalInterferenceNoiseCov` |
| Sec. 3.1, Eq. (6) | Second-moment covariance expansion under zero-mean $\widetilde{\boldsymbol{V}}_i$ (repaired & counterexamples) | `Papers.arxiv_2303_08017.userTransmitCov_beamformingMatrix`, `Papers.arxiv_2303_08017.expected_userTransmitCov_of_zero_mean`, `Papers.arxiv_2303_08017.expected_userReceivedCov_of_zero_mean`, `Papers.arxiv_2303_08017.printedEqExpRHS`, `Papers.arxiv_2303_08017.printedEqExp_ne_expected_userReceivedCov`, `Papers.arxiv_2303_08017.printedEqExp_no_remainder_exists`, `Papers.arxiv_2303_08017.endToEnd_expected_userReceivedCov_of_vcnPosterior` |
| Sec. 3.2, Eq. (7) | Problem $\mathcal{P}_2$ concave signal and convex leakage log-determinant decomposition | `Papers.arxiv_2303_08017.p2SignalTerm`, `Papers.arxiv_2303_08017.p2LeakageTerm`, `Papers.arxiv_2303_08017.p2Objective`, `Papers.arxiv_2303_08017.p2Objective_eq_sum_all`, `Papers.arxiv_2303_08017.p2SignalTerm_concaveOn_posSemidef`, `Papers.arxiv_2303_08017.p2LeakageTerm_convexOn_posSemidef` |
| Sec. 3.2, Thm. 1 & Eq. (8) | Transmit and receive GEV signal/leakage matrices $\boldsymbol{S}_{t,k}, \boldsymbol{I}_{t,k}, \boldsymbol{S}_{r,k}, \boldsymbol{I}_{r,k}$ and RX stationarity | `Papers.arxiv_2303_08017.txSignalMatrix`, `Papers.arxiv_2303_08017.txLeakageMatrix`, `Papers.arxiv_2303_08017.rxSignalMatrix`, `Papers.arxiv_2303_08017.rxLeakageMatrix`, `Papers.arxiv_2303_08017.IsGeneralizedEigenvector`, `Papers.arxiv_2303_08017.IsColumnwiseGEV`, `Papers.arxiv_2303_08017.IsDominantColumnwiseGEV`, `Papers.arxiv_2303_08017.theorem_gev_rx_stationarity_iff`, `Papers.arxiv_2303_08017.hasDerivAt_rayleighQuotient_eq_zero_iff_isGeneralizedEigenvector`, `Papers.arxiv_2303_08017.IsColumnwiseGEV.rayleighQuotient_eq`, `Papers.arxiv_2303_08017.benchmark_isDominantColumnwiseGEV_rx_strict_subspace` |
| Sec. 3.2, Eq. (9) | Difference-of-convex linearized objective, Taylor minorization, and vectorized quadratic form | `Papers.arxiv_2303_08017.p2Leakage_surrogate_le`, `Papers.arxiv_2303_08017.p2Leakage_surrogate_eq_self`, `Papers.arxiv_2303_08017.dcLinearizedObjective`, `Papers.arxiv_2303_08017.dcLinearizedObjective_eq_p2SignalTerm_sub_quadForm` |
| Sec. 3.2, Eq. (10) | Directional calculus derivative, Kronecker vectorization, and transmit GEV stationarity equivalence | `Papers.arxiv_2303_08017.hasDerivAt_dcLinearizedObjective_dir`, `Papers.arxiv_2303_08017.hasDerivAt_dcLinearizedObjective_eq_zero_iff_isGeneralizedEigenvector`, `Papers.arxiv_2303_08017.txSignalMatrix_mulVec_vec`, `Papers.arxiv_2303_08017.txLeakageMatrix_mulVec_vec`, `Papers.arxiv_2303_08017.matrix_stationarity_iff_eq_gev`, `Papers.arxiv_2303_08017.eq_gev_iff_isGeneralizedEigenvector_tx`, `Papers.arxiv_2303_08017.theorem_gev_tx_stationarity_iff`, `Papers.arxiv_2303_08017.eq_gev_twoComponent_at_lam_one_iff` |
| Sec. 3.2, Eq. (11) & Alg. 1 | Max-min epigraph subproblem $\mathcal{P}_3$, rank-1 SDP lifting, and bisection convergence | `Papers.arxiv_2303_08017.IsP3Feasible`, `Papers.arxiv_2303_08017.isP1Reliable_iff_isP3Feasible_minUserSemanticInfo`, `Papers.arxiv_2303_08017.re_star_dotProduct_causalOuterMatrix_mulVec_nonneg`, `Papers.arxiv_2303_08017.bisectionIter`, `Papers.arxiv_2303_08017.bisectionIter_width`, `Papers.arxiv_2303_08017.bisectionIter_bounds`, `Papers.arxiv_2303_08017.bisectionIter_invariant`, `Papers.arxiv_2303_08017.bisectionIter_dist_le_of_threshold` |
| Sec. 3.3, Eqs. (12)–(13) | Observational & interventional CGM factorizations on `Digraph`/`ProbabilityTheory.bayesianJointDist` and causal state / beamformer transitions | `Papers.arxiv_2303_08017.cgmObservationalJoint`, `Papers.arxiv_2303_08017.isProbDist_cgmObservationalJoint`, `Papers.arxiv_2303_08017.cgmInterventionalJoint`, `Papers.arxiv_2303_08017.cgmInterventionalJoint_eq_bayesianJointDist`, `Papers.arxiv_2303_08017.isProbDist_cgmInterventionalJoint`, `Papers.arxiv_2303_08017.exists_nontrivial_cgm_dag_witness`, `Papers.arxiv_2303_08017.maskedCausalParent`, `Papers.arxiv_2303_08017.causalStateIntervTransition`, `Papers.arxiv_2303_08017.causalStateIntervTransition_of_binary_mask`, `Papers.arxiv_2303_08017.maskedBeamformer`, `Papers.arxiv_2303_08017.beamformerIntervTransition`, `Papers.arxiv_2303_08017.beamformerIntervTransition_of_binary_mask` |
| Sec. 3.3, Eqs. (14)–(15) | VCN trajectory generative model, factored variational posterior, and ELBO bound | `Papers.arxiv_2303_08017.vcnGenerativeIntegrand`, `Papers.arxiv_2303_08017.log_vcnGenerativeIntegrand`, `Papers.arxiv_2303_08017.factoredVariationalPosterior`, `Papers.arxiv_2303_08017.discreteKLDiv_factoredVariationalPosterior`, `Papers.arxiv_2303_08017.singleStepElbo`, `Papers.arxiv_2303_08017.singleStepElbo_eq_log_marginal_sub_kl`, `Papers.arxiv_2303_08017.singleStepElbo_le_log_marginal` |
| Sec. 3.5, Eq. (16) | Sigmoid Bernoulli graph edge count and sparsity-regularized multi-environment training objective | `Real.sigmoid`, `Papers.arxiv_2303_08017.expectedGraphEdgeCount`, `Papers.arxiv_2303_08017.expectedIntervMaskCount`, `Papers.arxiv_2303_08017.vcnTrainingObjective`, `Papers.arxiv_2303_08017.vcnTrainingObjective_le_sum_expectedElbo`, `Papers.arxiv_2303_08017.vcnTrainingObjective_strictAnti_graphCard` |
| Table 1 (line 600) & End-to-End Synthesis | Joint 300 GHz 2-user $2 \times 2$ THz MIMO and 2-environment VCN benchmark | `Papers.arxiv_2303_08017.benchmarkLosGain300GHz`, `Papers.arxiv_2303_08017.endToEnd_zeroInterference_gev_maxMin`, `Papers.arxiv_2303_08017.endToEnd_thz_vcn_gev_benchmark` |

## Formalization Notes

During formalization of `arXiv:2303.08017v1` (`main.tex`), one
substantive algebraic discrepancy in a displayed equation (Equation (6), ,
`main.tex:420-422`) and two minor notational/indexing variations (in Equations (7)–(10) and
Equations (12)–(13)) were identified, analyzed, and paired with counterexample and repaired Lean 4
theorems under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

### 1. Second-Moment Expansion of the Combined Receive Covariance (Section 3.1, Equation (6), , `main.tex:420-422`, `arXiv:2303.08017v1`)

- **Printed equation in `main.tex:420-422`**:
  $$\mathbb{E}_q\left(\boldsymbol{W}_k^H \widehat{\boldsymbol{H}}_k \boldsymbol{V}_i
  \boldsymbol{z}_i \boldsymbol{z}_i^T \widehat{\boldsymbol{H}}_k^H \boldsymbol{V}_i^T
  \boldsymbol{W}_i\right) = \boldsymbol{W}_k^H \widehat{\boldsymbol{H}}_k \left(
  \lambda^2 \mathbb{E}_q\left(\widetilde{\boldsymbol{V}}_i \boldsymbol{z}_i \boldsymbol{z}_i^T
  \widetilde{\boldsymbol{V}}_i^H\right) + \lambda^2 \mathrm{tr}\{\boldsymbol{z}_i
  \boldsymbol{z}_i^T\} \mathbb{E}_q(\widetilde{\boldsymbol{V}}_i \widetilde{\boldsymbol{V}}_i^H) +
  (1 - \lambda)^2 \widehat{\boldsymbol{V}}_i^H \boldsymbol{z}_i \boldsymbol{z}_i^T
  \widehat{\boldsymbol{V}}_i \right) \boldsymbol{H}_k^H \boldsymbol{W}_k +
  f(\widehat{\boldsymbol{V}}_i),$$
  under the assumption $\mathbb{E}_q(\widetilde{\boldsymbol{V}}_i) = 0$ (`main.tex:425`).
- **Mathematical analysis**: In Section 2 (`main.tex:338`), the transmit beamforming matrix is
  $\boldsymbol{V}_i = \lambda \widehat{\boldsymbol{V}}_i + (1 - \lambda)\widetilde{\boldsymbol{V}}_i
  \in \mathbb{C}^{M \times D}$, where $\widehat{\boldsymbol{V}}_i$ is the deterministic
  instantaneous tracking component and $\widetilde{\boldsymbol{V}}_i$ is the posterior dynamic
  component with $\mathbb{E}_q[\widetilde{\boldsymbol{V}}_i] = 0$. Expanding
  $\boldsymbol{V}_i \boldsymbol{z}_i \boldsymbol{z}_i^T \boldsymbol{V}_i^H$
  (`Papers.arxiv_2303_08017.userTransmitCov_beamformingMatrix`) and taking expectations kills the
  cross terms, giving the exact identity
  $$\mathbb{E}_q\left[\boldsymbol{W}_k^H \widehat{\boldsymbol{H}}_k \boldsymbol{V}_i
  \boldsymbol{z}_i \boldsymbol{z}_i^T \boldsymbol{V}_i^H \widehat{\boldsymbol{H}}_k^H
  \boldsymbol{W}_k\right] = \boldsymbol{W}_k^H \widehat{\boldsymbol{H}}_k \left(
  \lambda^2 \widehat{\boldsymbol{V}}_i \boldsymbol{z}_i \boldsymbol{z}_i^T
  \widehat{\boldsymbol{V}}_i^H + (1 - \lambda)^2 \mathbb{E}_q\left[\widetilde{\boldsymbol{V}}_i
  \boldsymbol{z}_i \boldsymbol{z}_i^T \widetilde{\boldsymbol{V}}_i^H\right]\right)
  \widehat{\boldsymbol{H}}_k^H \boldsymbol{W}_k.$$
  By comparison, printed Equation (6) interchanges $\lambda^2$ and $(1 - \lambda)^2$, adds an extra
  term $\lambda^2 \mathrm{tr}\{\boldsymbol{z}_i \boldsymbol{z}_i^T\}
  \mathbb{E}_q(\widetilde{\boldsymbol{V}}_i \widetilde{\boldsymbol{V}}_i^H)$ and remainder
  $f(\widehat{\boldsymbol{V}}_i)$, and writes $\widehat{\boldsymbol{H}}_k^H \boldsymbol{V}_i^T
  \boldsymbol{W}_i$, $\widehat{\boldsymbol{V}}_i^H \boldsymbol{z}_i \boldsymbol{z}_i^T
  \widehat{\boldsymbol{V}}_i$, and $\boldsymbol{H}_k^H$ in place of $\boldsymbol{V}_i^H
  \widehat{\boldsymbol{H}}_k^H \boldsymbol{W}_k$, $\widehat{\boldsymbol{V}}_i \boldsymbol{z}_i
  \boldsymbol{z}_i^T \widehat{\boldsymbol{V}}_i^H$, and $\widehat{\boldsymbol{H}}_k^H$.
- **Machine-checked counterexamples and repairs (`Papers/arxiv_2303_08017/SemanticInformation.lean`,
  `Papers/arxiv_2303_08017/EndToEndBridge.lean`)**:
  - `Papers.arxiv_2303_08017.printedEqExpRHS` formalizes the literal printed right-hand side in
    the square regime $N = M = D$.
  - `Papers.arxiv_2303_08017.printedEqExp_ne_expected_userReceivedCov` proves on $1 \times 1$
    carriers (`ValidSubspaceDim 1 1 1`) with $\lambda = 1$, $\widetilde{\boldsymbol{V}}_i = 0$
    under a unit point-mass posterior $q$, $\boldsymbol{W}_k = \widehat{\boldsymbol{H}}_k =
    \widehat{\boldsymbol{V}}_i = 1$, $\boldsymbol{z}_i = 1$, and $f(\widehat{\boldsymbol{V}}_i) = 0$
    that the printed formula evaluates to $0$ while the true expected receive covariance evaluates
    to $1 \neq 0$.
  - `Papers.arxiv_2303_08017.printedEqExp_no_remainder_exists` proves that no single remainder
    matrix $f(\widehat{\boldsymbol{V}}_i)$ reconciles `printedEqExpRHS` with the true expected
    receive covariance across both point-mass and antithetic zero-mean posteriors.
  - `Papers.arxiv_2303_08017.expected_userTransmitCov_of_zero_mean`,
    `Papers.arxiv_2303_08017.expected_userReceivedCov_of_zero_mean`, and
    `Papers.arxiv_2303_08017.endToEnd_expected_userReceivedCov_of_vcnPosterior` prove the exact
    repaired expectation identity for general rectangular dimensions $M, N, D$ and factored VCN
    variational posteriors.

### 2. Semantic Weight Indexing and Stationarity Scaling (Section 3.2, Equations (7)–(10), `main.tex:437-472`)

- In Equation (8) (, `main.tex:450`), the transmit signal matrix is written
  once as `\bmS_{t_k}` in the `where` clause while denoted `\bmS_{t,k}` in lines 448 and 470; it is
  formalized uniformly as `Papers.arxiv_2303_08017.txSignalMatrix`.
- In Equation (7) (, `main.tex:437`) and $\boldsymbol{I}_{r,k}$ in Equation (8)
  (`main.tex:451`), the inner sum over semantic states inside $\sum_{i \neq k}$ uses user $k$'s
  weights $w_{\widehat{z}_k}$, whereas $\boldsymbol{I}_{t,k}$ (Equation (8), `main.tex:450`),
  Equation (9) (, `main.tex:462`), and Equation (10) (,
  `main.tex:469`) use the interfering user's weights $w_{\widehat{z}_i}$. Each definition matches
  its literal printed indexing, and their equivalence under uniform per-user total semantic weight
  is proved in `Papers.arxiv_2303_08017.p2LeakageTerm_eq_sum_interferingWeight_of_uniform` and
  `Papers.arxiv_2303_08017.rxLeakageMatrix_eq_sum_interferingWeight_of_uniform`.
- In Equation (10) (, `main.tex:469-471`), the first line displays the direct
  stationarity equality in terms of $\boldsymbol{V}_k$ and $\sum_{\widehat{z}_k} w_{\widehat{z}_k}$,
  while the second writes $\mathrm{vec}(\widehat{\boldsymbol{V}}_k) =
  \mathrm{G.E.V}(\boldsymbol{S}_{t,k}, \boldsymbol{I}_{t,k})$. The exact equivalence at generalized
  eigenvalue $\mu_k = (\sum_{\widehat{z}_k} w_{\widehat{z}_k})^{-1}$ and $\lambda = 1$ is proved in
  `Papers.arxiv_2303_08017.eq_gev_iff_isGeneralizedEigenvector_tx`,
  `Papers.arxiv_2303_08017.theorem_gev_tx_stationarity_iff`, and
  `Papers.arxiv_2303_08017.eq_gev_twoComponent_at_lam_one_iff`.

### 3. Product Index Shorthand and Binary Survival Mask Convention (Section 3.3, Equations (12)–(13), `main.tex:492, 497, 547-556`)

- In Equations (12)–(13) and `main.tex:547`,
  $\prod_{i \neq I}^d$ is shorthand for $\prod_{i \notin \mathcal{I}}$. Because the exponents
  $R_{ki}$ (resp. $Q_{ki}$) sit on the non-intervened observational factors $i \notin \mathcal{I}$
  and $1 - R_{ki}$ (resp. $1 - Q_{ki}$) on the intervened factors $i \in \mathcal{I}$, recovering
  the interventional CGM factorization on `main.tex:547` corresponds to the binary survival
  indicator `fun i ↦ if i ∈ I then 0 else 1`, proved in
  `Papers.arxiv_2303_08017.causalStateIntervTransition_of_binary_mask` and
  `Papers.arxiv_2303_08017.beamformerIntervTransition_of_binary_mask`.
