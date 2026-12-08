# Low-complexity Linear Multicast Beamforming for Cache-aided MIMO Communications (`arXiv:2312.02839v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of the mathematical system model, linear multicast beamforming
formulation, LMMSE optimality, successive convex approximation (SCA) and alternating optimization
monotonicity, KKT optimality and Lemma 1 primal–dual updates, subgradient ascent fixed-point
characterization, and degrees-of-freedom (DoF) regime analyses from:

- **Mohammad NaseriTehrani, MohammadJavad Salehi, and Antti Tölli**,
  *Low-complexity Linear Multicast Beamforming for Cache-aided MIMO Communications*,
  `arXiv:2312.02839v1` (December 2023).

All declarations live strictly inside `namespace Papers.arxiv_2312_02839` and are verified with
zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Section IV
Monte-Carlo empirical rate curves (CVX and iterative solver plots in Figures 1–3) are numerical
simulations rather than theorem statements; their analytical DoF formulas, sub-stream splitting
thresholds, and baseline gaps are formalized directly in `DofRegimes.lean`.

## Source & Attribution

- **Title**: *Low-complexity Linear Multicast Beamforming for Cache-aided MIMO Communications*
- **Author(s)**: Mohammad NaseriTehrani, MohammadJavad Salehi, Antti Tölli
- **Copyright**: Copyright © 2023 Mohammad NaseriTehrani, MohammadJavad Salehi, Antti Tölli (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.02839 (`arXiv:2312.02839v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

| Module | Role | Key Declarations |
| --- | --- | --- |
| `Papers/arxiv_2312_02839/` | Umbrella re-export | Re-exports all five submodules |
| `Papers/arxiv_2312_02839/Defs.lean` | Section II system model, cache placement, XOR decoding, symmetric rate, DoF & multicast signal decomposition (Eqs. `(1)`–`(5)`) | `MimoCodedCachingNetwork`, `channelLaw`, `noiseLaw`, `decodeXorCodeword_eq`, `symmetricRate_eq_mul_div`, `maxDof`, `dofObjective_le_maxDof`, `substreamCount_spec`, `substreamCount_mul_eq_of_dvd`, `rxSignal_multicast_decomp` |
| `Papers/arxiv_2312_02839/Beamforming.lean` | Section III beamforming carriers, LMMSE combiner, SINR/MSE, SCA tangent, Lagrangian, KKT operators & Algorithm 2 maps (Eqs. `(6)`–`(18)`) | `rxCovMatrix`, `lmmseCombiner`, `sinr`, `mse`, `mmse`, `scaSlope`, `scaIntercept`, `scaTangent`, `IsScaEpigraphFeasible`, `DualMultipliers`, `scaLagrangian`, `IsKktStationary`, `kktPrecoderMatrix`, `kktPowerMultiplier`, `subgradientV`, `projectedSubgradientStep`, `normalizeUserDualWeights` |
| `Papers/arxiv_2312_02839/LmmseOptimality.lean` | Receive covariance positive definiteness, LMMSE optimality, MMSE–SINR duality, SCA majorization & Algorithm 1 monotonicity | `rxCovMatrix_posDef`, `mse_eq_mmse_add_quadForm`, `mmse_le_mse`, `mse_eq_mmse_iff`, `mmse_eq_inv_one_add_sinr`, `sinr_le_sinr_lmmseCombiner`, `inv_two_pow_ge_scaTangent`, `isMajorizerOn_inv_two_pow`, `algorithm1_step_monotone` |
| `Papers/arxiv_2312_02839/KktOptimality.lean` | Convex SCA duality, KKT sufficiency, Lemma 1 closed-form updates (Eqs. `(11)`–`(16)`), uplink–downlink power duality & Algorithm 2 properties (Eqs. `(17)`–`(18)`) | `kkt_primal_optimal_of_isKktStationary`, `kktPrecoderMatrix_posDef`, `kkt_beamformer_eq_inv_mulVec`, `kkt_stream_rate_eq`, `kkt_common_rate_eq`, `kkt_dual_v_sum_eq_zeta`, `kkt_total_dual_v_sum_eq_one`, `kkt_lambda_eq_of_tight`, `kkt_power_multiplier_eq`, `projectedSubgradientStep_fixed_point_iff`, `normalizeUserDualWeights_sum_eq_one` |
| `Papers/arxiv_2312_02839/DofRegimes.lean` | Section IV DoF parameter regimes (Figures 1–3), non-degenerate multi-user witnesses & counterexamples to Section III discrepancies | `fig1_L3_dof_regime`, `fig1_L4_dof_regime`, `fig2_L6_G3_dof_regime`, `fig2_L7_G4_dof_regime`, `fig2_zero_cache_dof_gap`, `fig3_L2_G2_substream_regime`, `fig3_L8_G4_substream_regime`, `fig3_L5_G4_insufficient_tx_antennas`, `fig3_G4_Omega3_tx_threshold`, `exists_nondegenerate_mimo_cc_instance`, `exists_nondegenerate_kkt_lmmse_instance`, `sca_slope_sign_counterexample`, `kkt_precoder_weight_counterexample`, `dual_v_normalization_counterexample`, `uplink_downlink_noise_factor_counterexample`, `subgradient_rate_counterexample` |

## Formalization Notes

During formal verification of `arXiv:2312.02839v1`, five minor, locally repairable typographical
discrepancies were identified in Section III
(`Multi-Group_Multicast_Communication_in_Coded_caching.tex`). In
each case, a concrete genuine-carrier counterexample to the literal printed expression is proved
under standard Lean axioms in `Papers/arxiv_2312_02839/DofRegimes.lean`, and the sharp repaired
statement and all downstream consequences are proved in `LmmseOptimality.lean` and
`KktOptimality.lean`:

1. **SCA linearization slope sign (and Step 5 inverse notation)**
   (`Multi-Group_Multicast_Communication_in_Coded_caching.tex:38`, `arXiv:2312.02839v1`):
   For $f(t) = 2^t$, differentiating $1 / f(t) = 2^{-t}$ gives the tangent slope
   $\bar{\alpha}_{k,\mathcal{T}}^i = -f'(\bar{t}_{k,\mathcal{T}}^i) / f(\bar{t}_{k,\mathcal{T}}^i)^2 = -(\ln 2)\,2^{-\bar{t}_{k,\mathcal{T}}^i} < 0$.
   The printed display omits the minus sign (and Algorithm 1 Step 5, line 51, writes
   $f((\epsilon_{k,\mathcal{T}}^i)^{-1})$ for $f^{-1}((\epsilon_{k,\mathcal{T}}^i)^{-1}) = \log_2((\epsilon_{k,\mathcal{T}}^i)^{-1})$).
   - Counterexample: `Papers.arxiv_2312_02839.sca_slope_sign_counterexample` (shows the printed
     positive slope violates $2^{-t} \ge \bar{\alpha}\, t + \bar{\psi}$ at $\bar{t} = 0, t = 1$).
   - Sharp repair & downstream proofs: `scaSlope`, `scaSlope_neg`, `inv_two_pow_ge_scaTangent`,
     `isMajorizerOn_inv_two_pow`, and `algorithm1_step_monotone`.

2. **Dual weights in the KKT precoder Gram matrix (Lemma 1, Eq. `(11)`)**
   (`Multi-Group_Multicast_Communication_in_Coded_caching.tex:69-70`, `arXiv:2312.02839v1`):
   Setting $\nabla_{\mathbf{w}_{\mathcal{T}}^i}\mathcal{L} = 0$ in Eq. `(10)` produces the weighted
   Gram matrix $\sum_{k \in \mathcal{K},\, \bar{\mathcal{T}} \in \mathsf{S}_k^{\mathcal{K}},\, j \in [q]} \lambda_{k,\bar{\mathcal{T}}}^{j*} \mathbf{H}_k^H \mathbf{u}_{k,\bar{\mathcal{T}}}^j (\mathbf{u}_{k,\bar{\mathcal{T}}}^j)^H \mathbf{H}_k + \mu^* \mathbf{I}$,
   whereas the printed matrix inverse in Eq. `(11)` omits the $\lambda_{k,\bar{\mathcal{T}}}^{j*}$
   weights inside the sum.
   - Counterexample: `Papers.arxiv_2312_02839.kkt_precoder_weight_counterexample` (exhibits a
     concrete two-user KKT stationary point where the unweighted matrix fails stationarity).
   - Sharp repair & downstream proofs: `kktPrecoderMatrix`, `kktPrecoderMatrix_posDef`,
     `kkt_beamformer_eq_inv_mulVec`, and `kkt_primal_optimal_of_isKktStationary`.

3. **Per-user vs. network-wide normalization of $v_{k,\mathcal{T}}^{i*}$ (Lemma 1, Eq. `(14)`)**
   (`Multi-Group_Multicast_Communication_in_Coded_caching.tex:73`, `arXiv:2312.02839v1`):
   Stationarity of Eq. `(10)` with respect to $r_k^i$ and $r_c$ yields
   $\frac{1}{q} \sum_{\mathcal{T} \in \mathsf{S}_k^{\mathcal{K}},\, i \in [q]} v_{k,\mathcal{T}}^{i*} = \zeta_k^*$
   for each user $k \in \mathcal{K}$ together with $\sum_{k \in \mathcal{K}} \zeta_k^* = 1$, so
   the network-wide sum equals $1$, rather than each user's sum equaling $1$ individually when
   $\Omega \ge 2$.
   - Counterexample: `Papers.arxiv_2312_02839.dual_v_normalization_counterexample` (two-user KKT
     stationary point with $\zeta_0^* = 1, \zeta_1^* = 0$).
   - Sharp repair & downstream proofs: `kkt_dual_v_sum_eq_zeta` and `kkt_total_dual_v_sum_eq_one`
     (while `normalizeUserDualWeights_sum_eq_one` also formalizes the per-user normalization step
     implemented in Algorithm 2 Step 8).

4. **Receiver noise variance factor $N_0$ in the uplink–downlink power multiplier (Lemma 1, Eq. `(16)`)**
   (`Multi-Group_Multicast_Communication_in_Coded_caching.tex:75`, `arXiv:2312.02839v1`):
   Evaluating $\sum_{\mathcal{T},i} (\mathbf{w}_{\mathcal{T}}^{i*})^H \nabla_{\mathbf{w}_{\mathcal{T}}^i}\mathcal{L} = 0$
   at a joint LMMSE and KKT stationary point with an active power constraint
   $\sum_{\mathcal{T},i} \|\mathbf{w}_{\mathcal{T}}^{i*}\|^2 = P_T$ yields
   $\mu^* = \frac{N_0}{P_T} \sum_{k,\mathcal{T},i} \lambda_{k,\mathcal{T}}^{i*} \|\mathbf{u}_{k,\mathcal{T}}^i\|^2$.
   The printed Eq. `(16)` omits the factor $N_0$ (which implicitly assumes unit noise $N_0 = 1$).
   - Counterexample: `Papers.arxiv_2312_02839.uplink_downlink_noise_factor_counterexample`
     (joint LMMSE–KKT stationary point with $N_0 = 2, P_T = 1$ where the $N_0$-free formula yields
     half the true $\mu^*$).
   - Sharp repair & downstream proofs: `kktPowerMultiplier`, `kkt_power_multiplier_mul_power_eq`,
     and `kkt_power_multiplier_eq`.

5. **Sub-stream rate $r_k^i$ vs. common rate $r_c$ in the subgradient formula (Eq. `(18)`)**
   (`Multi-Group_Multicast_Communication_in_Coded_caching.tex:86`, `arXiv:2312.02839v1`):
   From Eq. `(10)`, $\partial \mathcal{L} / \partial v_{k,\mathcal{T}}^i = r_k^i - t_{k,\mathcal{T}}^i = r_k^i + \log_2(\epsilon_{k,\mathcal{T}}^i)$
   at $t_{k,\mathcal{T}}^i = -\log_2(\epsilon_{k,\mathcal{T}}^i)$, which reduces to the printed
   $r_c + \log_2(\epsilon_{k,\mathcal{T}}^i)$ in the single-substream case $q = 1$ with $r_k^1 = r_c$,
   but differs for $q \ge 2$ where $\sum_{i \in [q]} r_k^i = r_c$.
   - Counterexample: `Papers.arxiv_2312_02839.subgradient_rate_counterexample` ($q = 2$,
     $r_k = (1, 1)$, $r_c = 2$, $\epsilon = 1/2$).
   - Sharp repair & downstream proofs: `subgradientV`, `subgradientV_eq_lagrangian_coeff`,
     `subgradientV_eq_rc_add_logb`, and `projectedSubgradientStep_fixed_point_iff`.
