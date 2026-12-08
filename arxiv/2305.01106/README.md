# Optimal Power Assignment for MIMO Channels Under Joint Total and Per-Group Power Constraints

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of the mathematical definitions,
constructions, algorithms, lemmas, propositions, theorems, and concrete multi-antenna benchmarks of
**`arXiv:2305.01106v1`**, verified under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`), with two minor Section III misstatements documented and repaired in
`## Formalization Notes`.

## Formalization Notes

Two minor Section III statements in `main.tex` (`arXiv:2305.01106v1`)
are slightly imprecise as literally stated; both are easily repaired without affecting Theorem 1,
Algorithm 1, Propositions 3–6, or the benchmarks in Section V.

1. **Proposition 2 zero-target dual multiplier (`main.tex:228`)**:
   - **Original statement**: *"Once $\mu$ is determined, if $\min\{P_j, \sum_{i \in I(j)}(\mu^{-1} - g_i^{-1})_+\} = 0$, then $\lambda_j = \max_i g_i$."*
   - **Note**: Because $P_j > 0$, a zero target power implies $\sum_{i \in I(j)} p_i^* = 0 < P_j$, so KKT complementary slackness (`\eqref{eq.KKT2}`, $\lambda_j(\sum_{i \in I(j)} p_i^* - P_j) = 0$) strictly forces the KKT dual multiplier to be $\lambda_j = 0$, not $\max_i g_i$. Choosing $\lambda_j = \max_i g_i$ (or any $\lambda_j \ge 0$) does satisfy the nonlinear equation `\eqref{eq.lambda_j.find}` and produces the same primal power allocation $p_i^* = 0$ for all $i \in I(j)$, which explains why the paper's bisection procedure still yields the right primal solution.
   - **Formal counterexample**: `Papers.arxiv_2305_01106.prop2_zero_target_kkt_counterexample` (`Papers/arxiv_2305_01106/FixedOrthogonalDual.lean`) constructs a genuine 2-antenna, 2-group partition ($g = (10, 1)$, $P_1 = P_2 = 10$, $P_T = 1/2$) admitting a KKT optimum where every KKT tuple satisfies $\min\{P_2, \sum_{i \in I(2)}(\mu^{-1} - g_i^{-1})_+\} = 0$ and $\lambda_2 = 0 \ne 10 = \max_i g_i$.
   - **Formalization**: For every KKT tuple, zero group target power forces $\lambda_j = 0$ (`Papers.arxiv_2305_01106.prop1_prop2_of_kkt`), while any $\lambda_j \ge 0$ (in particular $\lambda_j = 0$ and $\lambda_j = \max_i g_i$) solves `\eqref{eq.lambda_j.find}` and gives $p_i^* = 0$ on $I(j)$ (`Papers.arxiv_2305_01106.activeTPC_groupDual_of_target_eq_zero`).

2. **Cross-group gain monotonicity remark after Theorem 1 (`main.tex:194`)**:
   - **Original statement**: *"Similar to the water-filling solution, stronger streams (i.e. corresponding to larger $g_i$) get more power compared to the weaker ones, that is $g_i \ge g_j$ implies $p^*_i \ge p^*_j$."*
   - **Note**: Under distinct per-group power constraints, antennas in different groups have distinct dual multipliers $\lambda_{u(i)} \ne \lambda_{u(j)}$, so a stronger stream in a tightly power-limited group can receive strictly less optimal power than a weaker stream in a group with a larger budget.
   - **Formal counterexample**: `Papers.arxiv_2305_01106.mono_gain_cross_group_counterexample` (`Papers/arxiv_2305_01106/FixedOrthogonalDual.lean`) constructs a genuine 2-antenna, 2-group partition ($g = (10, 1)$, $P_1 = 1$, $P_2 = 10$, $P_T = 100$) where the unique optimal allocation satisfies $g_0 = 10 > 1 = g_1$ yet $p_0^* = 1 < 10 = p_1^*$.
   - **Formalization**: Gain monotonicity $g_{i_1} \le g_{i_2} \implies p_{i_1}^* \le p_{i_2}^*$ holds within every antenna group $i_1, i_2 \in I(j)$ (`Papers.arxiv_2305_01106.fixedOrthogonalOPA_mono_gain`, `Papers/arxiv_2305_01106/FixedOrthogonal.lean`), where both antennas share the common water level $(\mu + \lambda_j)^{-1}$.

## Source & Attribution

- **Title**: *Optimal Power Assignment for MIMO Channels Under Joint Total and Per-Group Power Constraints*
- **Author(s)**: Mahdi Khojastehnia, Ioannis Lambadaris, Ramy H Gohary, Sergey Loyka
- **Copyright**: Copyright © 2023 Mahdi Khojastehnia, Ioannis Lambadaris, Ramy H Gohary, Sergey Loyka (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.01106 (`arXiv:2305.01106v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All results are proved under standard Lean axioms inside `namespace Papers.arxiv_2305_01106` on
canonical shared carriers (`PaperLib.Optimization.Waterfilling`, `TauCeti.MajorizedBy`,
`TauCeti.IsSchurConcaveOn`, `Real.expIntegralE1`, `Real.cauchyExpIntegral`,
`TauCeti.Probability.properComplexGaussianMeasure`, and `TauCeti.Probability.expMeasure`):

1. **System Model and Feasible Sets (Section II, `Defs.lean`)**:
   - Discrete-time Gaussian MIMO channel output $\mathbf{y} = \mathbf{H}\mathbf{x} + \boldsymbol{\xi}$ (`mimoOutput`), complex channel Gram matrix $\mathbf{W} = \mathbf{H}^+ \mathbf{H}$ (`channelGram`, `posSemidef_channelGram`, `channelGram_eq_diagonal_iff`), and instantaneous mutual-information rate $\ln|\mathbf{I} + \mathbf{W}\mathbf{R}| = \ln|\mathbf{I} + \mathbf{H}\mathbf{R}\mathbf{H}^+|$ (`fixedMimoRate`, `fixedMimoChannelRate`, `fixedMimoChannelRate_eq_fixedMimoRate`).
   - Classical single-constraint water-filling $p_{i,\mathrm{WF}}^* = (\mu_{\mathrm{WF}}^{-1} - \lambda_i^{-1})_+$ (`wfAlloc`, `existsUnique_wfAlloc_level`, `isMaxOn_wfAlloc`, `eq_of_isMaxOn_wfAlloc`).
   - Partition of $m$ transmit antennas into $s$ nonempty disjoint groups $I(1), \dots, I(s)$ with positive per-group budgets $P_j > 0$ and total power budget $P_T > 0$ (`AntennaGroupPartition`), together with the joint TPC and PGPC covariance feasible set $S_R$ (`AntennaGroupPartition.feasibleCovSet`) and diagonal power feasible set $S_P$ (`AntennaGroupPartition.feasiblePowerSet`).

2. **Fixed Orthogonal MIMO Capacity, KKT Theory, and Dual Bounds (Section III & Appendices A–B, `FixedOrthogonal.lean`, `FixedOrthogonalDual.lean`)**:
   - Hadamard determinant reduction (`re_det_one_add_diagonal_mul_le_prod_diag`, `fixedMimoRate_diagonal_le_fixedOrthogonalObj`, `fixedMimoRate_diagonal_diagonal`) showing that diagonal transmit covariances $\mathbf{R} = \mathbf{D}(p_i)$ dominate general positive semidefinite covariances for orthogonal channel Gram matrices $\mathbf{W} = \mathbf{D}(g_i)$.
   - Lagrangian, partial derivatives, and Karush–Kuhn–Tucker (KKT) necessary and sufficient conditions (`fixedOrthogonalLagrangian`, `hasDerivAt_fixedOrthogonalLagrangian_update`, `IsFixedOrthogonalKKT`), closed-form optimal power allocation $p_i^* = ((\mu + \lambda_j)^{-1} - g_i^{-1})_+$ (`fixedOrthogonalOPA`, `fixedOrthogonalOPA_mono_gain`), and Theorem 1 (`eq_fixedOrthogonalOPA_of_kkt`, `isFixedOrthogonalKKT_fixedOrthogonalOPA`, `isMaxOn_fixedOrthogonalObj_of_kkt`, `eq_of_isMaxOn_fixedOrthogonalObj`, `isMaxOn_fixedMimoRate_diagonal_of_kkt`).
   - Propositions 1 and 2 (`prop1_prop2_of_kkt`, `existsUnique_inactiveTPC_groupDual`, `exists_activeTPC_totalDual`, `eq_of_totalTargetPower_eq_of_unsat`, `activeTPC_groupDual_of_target_eq_zero`, `existsUnique_activeTPC_groupDual_of_pos`, `exists_kkt_dual_fixedOrthogonal`, `exists_kkt_of_isMaxOn_fixedOrthogonalObj`) establishing necessity, existence, uniqueness, and bounds $0 \le \mu \le \max_i g_i$ and $0 \le \lambda_j \le \max_{i \in I(j)} g_i$ for the dual variables solving the nonlinear water-level equations, together with formal counterexamples and adjusted formulations for two minor Section III misstatements (see `## Formalization Notes`).

3. **Rayleigh Fading MIMO Theory and $2 \times n$ Lemmas (Appendices D–E, `RayleighMatrix.lean`, `RayleighTwoByN.lean`)**:
   - Complex Hermitian Schur–Horn majorization $\mathbf{d}(\mathbf{R}) \prec \boldsymbol{\lambda}(\mathbf{R})$ (`majorizedBy_diagVec_eigVec`) and concavity of $\mathbf{R} \mapsto \ln\det(\mathbf{I} + \mathbf{H}\mathbf{R}\mathbf{H}^+)$ on positive semidefinite complex matrices (`concaveOn_log_det_one_add_conjTranspose`, `concaveOn_log_det_one_add_diagonal`, `log_det_one_add_diagonal_mono`).
   - Canonical i.i.d. standard proper complex Gaussian Rayleigh fading MIMO channel measure (`rayleighRowMeasure`, `rayleighMimoMeasure`), right unitary invariance (`measurePreserving_mul_unitary_rayleighMimoMeasure`), Bochner integrability (`integrable_log_det_rayleighMimoMeasure`), and the Appendix E eigenvalue-to-diagonal upper bound (`ergodicMimoRate_eq_ergodicMimoDiagRate_eigenvalues`, `isSchurConcaveOn_ergodicMimoDiagRate`, `ergodicMimoRate_le_ergodicMimoDiagRate_diagVec`).
   - Appendix D Lemmas 3 and 4 for $2 \times n$ Rayleigh fading channels (`map_neg_w₃_rayleighMimoMeasure`, `map_w₁_w₂_neg_w₃_rayleighMimoMeasure`, `det_one_add_gram_mul_re_fin2`, `ergodicMimoRate_fin2_le_integral_log_diag`, `ergodicMimoRate_fin2_le_diagonal`).

4. **Finite-Step Optimal Power Assignment Algorithm and Fading Propositions 3–6 (Section IV & Appendix C, `FadingAlgorithm.lean`, `FadingOPA.lean`)**:
   - Algorithm 1 iterative active-group elimination both in batch form (`AntennaGroupPartition.algoLoop`, `AntennaGroupPartition.inactiveGroups`, `AntennaGroupPartition.activeGroups`, `AntennaGroupPartition.fadingOPA`, `AntennaGroupPartition.fadingOptimalCov`) and in exact sequential `For`-loop form (`AntennaGroupPartition.algoForStep`, `AntennaGroupPartition.algoForPass`, `AntennaGroupPartition.algoLoopSeq`) with order-independent confluence (`AntennaGroupPartition.algoLoopSeq_eq_inactiveGroups`, `AntennaGroupPartition.algoLoopSeq_finRange_eq_inactiveGroups`).
   - Appendix C Lemma 2 (`perturbedVec`, `sum_perturbedVec_eq`, `majorizedBy_perturbedVec`, `majorizedBy_sorted_perturbedVec`, `AntennaGroupPartition.majorizedBy_fadingOPA_fadingOPAPerturbed`) and general Schur-concave optimality (`isMaxOn_fadingOPA_of_isSchurConcaveOn_mono`).
   - Proposition 3 & Appendix C Lemma 1 under sharp logarithmic integrability `Integrable (fun ω ↦ Real.log (1 + g i ω)) μ` (`isSchurConcaveOn_fadingOrthogonalObj`, `isMaxOn_fadingOrthogonalObj_fadingOPA`, `isMaxOn_fadingOrthogonalCovObj_fadingOptimalCov`) together with Special Cases 1 and 2 (`fadingOrthogonalObj_fadingOPA_eq_tpc`, `fadingOrthogonalObj_fadingOPA_eq_pgpc`), Proposition 4 for Rayleigh fading MISO (`isMaxOn_ergodicMisoDiagRate_fadingOPA`, `isMaxOn_ergodicMisoRate_fadingOptimalCov`), Proposition 5 for $2 \times n$ Rayleigh fading MIMO (`isMaxOn_ergodicMimoDiagRate_fin2_fadingOPA`, `isMaxOn_ergodicMimoRate_fin2_fadingOptimalCov`), and Proposition 6 for general $n \times m$ Rayleigh fading MIMO (`isMaxOn_ergodicMimoDiagRate_fadingOPA`, `isMaxOn_ergodicMimoRate_fadingOptimalCov`).

5. **Analytical Rate Formulas and Multi-Antenna Benchmarks (Section V, `FixedOrthogonalDual.lean`, `RayleighTwoByN.lean`, `FadingOPA.lean`)**:
   - Capacity comparison bounds $C^* \le \min\{C_{\mathrm{TPC}}, C_{\mathrm{PGPC}}\}$ (`fixedOrthogonalObj_le_min_tpc_pgpc`, `fixedMimoRate_le_min_tpc_pgpc`), exponential-integral rate formula $\mathbb{E}[\ln(1 + g p)] = \int_0^\infty \ln(1 + g p) e^{-g}\,dg = e^{1/p} E_1(1/p) = -e^{1/p}\mathrm{Ei}(-1/p)$ (`cauchyExpIntegral_eq_integral_Iio`, `integral_log_one_add_mul_exp_neg_Ioi`, `integral_log_one_add_mul_exp_neg_Ioi_eq_neg_cauchyExpIntegral`, `integral_log_one_add_mul_expMeasure_one`, `integral_log_one_add_norm_sq_mul_rayleighRowMeasure`), and Jensen upper bound (`integral_sum_log_one_add_mul_le`).
   - Concrete 9-antenna, 3-group fixed orthogonal benchmark (`ex1ChannelGains`, `ex1Partition`, `ex1_exists_optimal_allocation`) and 8-antenna, 3-group fading orthogonal benchmark (`ex2Partition`, `ex2Partition_fadingOPA_of_le_six`, `ex2Partition_fadingOPA_of_twenty_four_le`, `ex2_isMaxOn_ergodicMimoRate`, `ex2_fadingOrthogonalObj_expMeasure_eq`, `ex2_fadingOrthogonalObj_expMeasure_eq_neg_ei`, `ex2_fadingOrthogonalObj_le_jensen`). Empirical Monte-Carlo simulation plots (Figures 1–2) are outside formal proof scope, while every mathematical formula, regime, and bound underlying them is formally proved.

## Section-to-Module Mapping

| Paper Section | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section II (System Model & Feasible Sets) | `Papers/arxiv_2305_01106/Defs.lean` | `mimoOutput`, `channelGram`, `fixedMimoRate`, `fixedMimoChannelRate`, `wfAlloc`, `AntennaGroupPartition`, `feasibleCovSet`, `feasiblePowerSet` |
| Section III Theorem 1 & Appendix A (Fixed Orthogonal KKT) | `Papers/arxiv_2305_01106/FixedOrthogonal.lean` | `fixedMimoRate_diagonal_le_fixedOrthogonalObj`, `fixedOrthogonalLagrangian`, `hasDerivAt_fixedOrthogonalLagrangian_update`, `IsFixedOrthogonalKKT`, `fixedOrthogonalOPA`, `isMaxOn_fixedMimoRate_diagonal_of_kkt` |
| Section III Propositions 1–2, Appendix B & Section V Example 1 | `Papers/arxiv_2305_01106/FixedOrthogonalDual.lean` | `prop1_prop2_of_kkt`, `exists_kkt_dual_fixedOrthogonal`, `exists_kkt_of_isMaxOn_fixedOrthogonalObj`, `prop2_zero_target_kkt_counterexample`, `mono_gain_cross_group_counterexample`, `fixedMimoRate_le_min_tpc_pgpc`, `ex1Partition`, `ex1_exists_optimal_allocation` |
| Appendix E (Schur–Horn, Log-Det Concavity & Rayleigh MIMO Measure) | `Papers/arxiv_2305_01106/RayleighMatrix.lean` | `majorizedBy_diagVec_eigVec`, `concaveOn_log_det_one_add_conjTranspose`, `rayleighMimoMeasure`, `measurePreserving_mul_unitary_rayleighMimoMeasure`, `isSchurConcaveOn_ergodicMimoDiagRate`, `ergodicMimoRate_le_ergodicMimoDiagRate_diagVec` |
| Appendix D ($2 \times n$ Lemmas 3–4) & Section V Analytical Formulas | `Papers/arxiv_2305_01106/RayleighTwoByN.lean` | `map_neg_w₃_rayleighMimoMeasure`, `det_one_add_gram_mul_re_fin2`, `ergodicMimoRate_fin2_le_diagonal`, `cauchyExpIntegral_eq_integral_Iio`, `integral_log_one_add_mul_exp_neg_Ioi_eq_neg_cauchyExpIntegral`, `integrable_log_one_add_mul_of_integrable_log`, `integral_sum_log_one_add_mul_le` |
| Section IV Algorithm 1 & Appendix C Lemma 2 | `Papers/arxiv_2305_01106/FadingAlgorithm.lean` | `majorizedBy_perturbedVec`, `majorizedBy_sorted_perturbedVec`, `AntennaGroupPartition.algoLoop`, `AntennaGroupPartition.algoLoopSeq`, `AntennaGroupPartition.algoLoopSeq_eq_inactiveGroups`, `AntennaGroupPartition.fadingOPA`, `isMaxOn_fadingOPA_of_isSchurConcaveOn_mono` |
| Section IV Propositions 3–6, Appendix C Lemma 1 & Section V Example 2 | `Papers/arxiv_2305_01106/FadingOPA.lean` | `isSchurConcaveOn_fadingOrthogonalObj`, `isMaxOn_fadingOrthogonalObj_fadingOPA`, `isMaxOn_fadingOrthogonalCovObj_fadingOptimalCov`, `fadingOrthogonalObj_fadingOPA_eq_tpc`, `fadingOrthogonalObj_fadingOPA_eq_pgpc`, `isMaxOn_ergodicMisoRate_fadingOptimalCov`, `isMaxOn_ergodicMimoRate_fin2_fadingOptimalCov`, `isMaxOn_ergodicMimoRate_fadingOptimalCov`, `ex2Partition`, `ex2_fadingOrthogonalObj_expMeasure_eq_neg_ei` |
| Umbrella Export | `Papers/arxiv_2305_01106/` | Re-exports all seven modules above |
