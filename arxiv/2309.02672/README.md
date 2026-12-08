# Lean 4 Formalization of `arXiv:2309.02672v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of the mathematical definitions,
algorithms, lemmas, propositions, theorems, and corollaries of *"Geometry of Sensitivity: Twice
Sampling and Hybrid Clipping in Differential Privacy with Optimal Gaussian Noise and Application
to Deep Learning"* (`arXiv:2309.02672v2`, ACM CCS 2023), verified under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`) via [`Papers/arxiv_2309_02672/`](Papers/arxiv_2309_02672/).

## Source & Attribution

- **Title**: *Geometry of Sensitivity: Twice Sampling and Hybrid Clipping in Differential Privacy with Optimal Gaussian Noise and Application to Deep Learning*
- **Author(s)**: Hanshen Xiao, Jun Wan, Srinivas Devadas
- **Copyright**: Copyright © 2023 Hanshen Xiao, Jun Wan, Srinivas Devadas (the authors)
- **Source**: https://arxiv.org/abs/2309.02672 (`arXiv:2309.02672v2`); ACM CCS 2023, DOI: [10.1145/3576915.3623142](https://doi.org/10.1145/3576915.3623142)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. Mathematical statements and proofs are translated into Lean 4 (`namespace Papers.arxiv_2309_02672`), and three minor repairable source discrepancies are documented with counterexamples and sharp repairs in [Formalization Notes](#formalization-notes). No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Source figures**: Mathematical diagrams referenced by the text (`workflow.jpg`, `clipping_picture.jpg`, `noise_picture.jpg`) were inspected directly; figures under `graph/` are empirical experimental plots.
- **Repaired discrepancies**: Three minor source discrepancies (in Theorem 5.3 / Appendix F, Corollary 5.5 / Appendix H, and Appendix G Eq. (36)) are formalized with explicit counterexamples and sharp repairs in [`Errata.lean`](Papers/arxiv_2309_02672/Errata.lean) and described in [Formalization Notes](#formalization-notes); all downstream theorems hold unconditionally via the sharp repairs.

## Module Map

| Module | Paper Coverage | Main Formalized Results |
| :--- | :--- | :--- |
| [`Preliminaries.lean`](Papers/arxiv_2309_02672/Preliminaries.lean) | Sec. 2 (`def:DP`, `def: RenyiDP`, `lemma: composition-RDP`, `def: sensitivity set`, Clipping) | `IsAdjacentDataset`, `IsApproxDP`, `IsRenyiDP`, `IsRenyiDP.prod`, `IsRenyiDP.pi`, `IsRenyiDP.compProd`, `IsRenyiDP.isApproxDP`, `sensitivitySet`, `isRenyiDP_multivariateGaussian_iff`, `l2Clip`, `linfClip` |
| [`OptimalGaussianNoise.lean`](Papers/arxiv_2309_02672/OptimalGaussianNoise.lean) | Sec. 4 & App. B–C (`thm: signAndperm`, `cor: l_p mix`, `lem:stochasticConcave`, `thm: cube`) | `gaussianSetLoss`, `optimal_gaussian_variance_lpMixtureSet`, `mem_doublyStochastic_inner_sq`, `sum_concave_mul_ge_of_doublyStochastic`, `optimal_gaussian_variance_hypercubeSet` |
| [`HybridClippingNoise.lean`](Papers/arxiv_2309_02672/HybridClippingNoise.lean) | Sec. 4 & App. D (`thm: hybrid clipping`) | `blockIndices`, `blockRank`, `hybridClippingSet`, `sq_sum_le_gaussianSetLoss_hybridClippingSet`, `gaussianSetLoss_hybridClippingSet_optimal`, `optimal_gaussian_variance_hybridClippingSet`, `hybridClipping_variance_le_composition_variance` |
| [`Mechanisms.lean`](Papers/arxiv_2309_02672/Mechanisms.lean) | Sec. 2 (Lemma 2.3 adaptive composition) & Sec. 4 `PosSemidef` covariance lifting | `adaptiveMech`, `isRenyiDP_adaptiveMech`, `isApproxDP_adaptiveMech_of_eq`, `covMatrix`, `isRenyiDP_multivariateGaussian_covMatrix_posSemidef_iff`, `covMatrix_spectral_eq`, `integral_norm_sq_multivariateGaussian`, `optimal_multivariateGaussian_sign_perm_invariant`, `optimal_multivariateGaussian_lpMixtureSet`, `optimal_multivariateGaussian_hypercubeSet`, `optimal_multivariateGaussian_hybridClippingSet` |
| [`CoordinateSampling.lean`](Papers/arxiv_2309_02672/CoordinateSampling.lean) | Sec. 5.1 & App. E–F (Alg. 1, Prop. 5.1, Lemma E.1, Thm. 5.2, Remark 5.1, Thm. 5.3) | `coordSubsampleExpect_eq_inputSubsampleExpect`, `coordSubsampleMSE_eq_inputSubsampleMSE`, `convexOn_log_sum`, `subsampledGaussianRDP`, `coordSamplingLoss_le_coordSamplingBound`, `coordSamplingLoss_le_coordSamplingBound_general`, `tendsto_coordSamplingTauBound_atTop`, `coordSamplingTauBound_one_le_small_q`, `tendsto_coordSamplingTauBound_one_div_sq_zero`, `coordSamplingTauBound_one_ge_large_q` |
| [`MixtureHellinger.lean`](Papers/arxiv_2309_02672/MixtureHellinger.lean) | App. E & G mixture Hellinger foundations | `poissonSubsetWeight`, `sum_powerset_insert`, `hellingerIntegral_finset_sum_le`, `hellingerIntegral_reverse_subsampled_le`, `hellingerIntegral_reverse_subsampled_le_max` |
| [`CoordinateMech.lean`](Papers/arxiv_2309_02672/CoordinateMech.lean) | Measure-theoretic Alg. 1, Prop. 5.1, Thm. 5.2, Remark 5.1, clipping bridge | `coordMarginalMech`, `coordSamplingMech`, `integral_coordSamplingMech_eval_div`, `integral_coordSamplingMech_mse`, `isRenyiDP_coordSamplingMech`, `isRenyiDP_coordSamplingMech_frac`, `isRenyiDP_coordSamplingMech_convexHull`, `isRenyiDP_generalCoordSamplingMech`, `isRenyiDP_coordSamplingMech_linfClip_l2Clip` |
| [`TwiceSampling.lean`](Papers/arxiv_2309_02672/TwiceSampling.lean) | Sec. 5.2 & 5.4, App. G–H & J (Pearson–Vajda $\chi^t$, Thm. 5.4 bounds, Cor. 5.5, Thm. 5.6 bounds) | `integral_gaussianPDFReal_chiPseudoDiv_nonneg`, `twiceSamplingMoment`, `twiceSamplingBound`, `twiceSampling_forward_rdp_le_twiceSamplingBound`, `twiceSampling_reverse_moment_le_twiceSamplingMoment`, `coordSamplingBound_mul_le_twiceSamplingCoordBound`, `tendsto_twiceSampling_coordSamplingTauBound_atTop`, `twiceSamplingAsympBound_le_two_mul`, `hybridL2LinfSensitivitySet`, `hybridTwiceSampling_rdp_of_feasible`, `exists_hybridTwiceSampling_feasible_nondegenerate` |
| [`BasisExtraction.lean`](Papers/arxiv_2309_02672/BasisExtraction.lean) | App. I Algorithm 4 | `approxEigenStep`, `approxEigen`, `approxEigen_transpose_mul_self`, `deflateMatrix`, `generatingBasisResidual`, `generatingBasisBlock`, `generatingBasisMatrix`, `generatingBasisMatrix_transpose_mul_self`, `exists_orthonormalBasis_generatingBasis`, `exists_generatingBasis_nondegenerate_k_lt_d` |
| [`TwiceSamplingMech.lean`](Papers/arxiv_2309_02672/TwiceSamplingMech.lean) | Measure-theoretic Alg. 2–3, Thm. 5.4, Thm. 5.6 (Eq. (9) optimization) & Alg. 4 integration | `inputSubsampleMech`, `twiceSamplingMech`, `isRenyiDP_inputSubsampleMech`, `isRenyiDP_twiceSamplingMech`, `anisoCoordSamplingMech`, `hybridClip`, `hybridTwiceSamplingMech`, `isRenyiDP_hybridTwiceSamplingMech`, `integral_norm_sq_hybridNoise_eq_hybridTotalVariance`, `isRenyiDP_hybridTwiceSamplingClippedMech_of_generatingBasis`, `hybridTwiceSamplingFeasible`, `exists_isMinOn_hybridTwiceSampling`, `exists_optimal_hybridTwiceSamplingClippedMech` |
| [`Errata.lean`](Papers/arxiv_2309_02672/Errata.lean) | Counterexamples & sharp repairs for [Formalization Notes](#formalization-notes) | `thm5_3_not_tendsto_of_p_eq_one`, `thm5_3_counterexample`, `tendsto_coordSamplingBound_general_p_mul_rpow`, `not_small_q_exp_tau_sub_one_bound`, `cor5_5_not_eq_for_finite_d0`, `cor5_5_not_tendsto_of_p_eq_one`, `cor5_5_asymptotic_repair_p_eq_two`, `appen2_ts_reverse_split_false` |

## Formalization Notes

This note records three minor repairable mathematical discrepancies identified while
formalizing Hanshen Xiao, Jun Wan, and Srinivas Devadas, *"Geometry of Sensitivity: Twice Sampling
and Hybrid Clipping in Differential Privacy with Optimal Gaussian Noise and Application to Deep
Learning"* (`arXiv:2309.02672v2`, ACM CCS 2023, DOI `10.1145/3576915.3623142`). All three
discrepancies are formalized with explicit counterexamples and sharp repairs under standard Lean
axioms in [`Papers/arxiv_2309_02672/Errata.lean`](Papers/arxiv_2309_02672/Errata.lean),
[`CoordinateSampling.lean`](Papers/arxiv_2309_02672/CoordinateSampling.lean),
[`MixtureHellinger.lean`](Papers/arxiv_2309_02672/MixtureHellinger.lean), [`TwiceSampling.lean`](Papers/arxiv_2309_02672/TwiceSampling.lean), and
[`TwiceSamplingMech.lean`](Papers/arxiv_2309_02672/TwiceSamplingMech.lean).

---

### 1. Theorem 5.3 and Appendix F: Scaling of $c_\infty^2 / (2\sigma^2)$ for $p \ne 2$ and Small-$q$ Scaling at $d_0 = 1$

- **Source location**: `main4-twiceSP.tex:62-66` (Theorem 5.3) and `appen2-ts.tex:124-187` (Appendix F) in `arXiv:2309.02672v2`.
- **Issue**:
  1. Appendix F (`appen2-ts.tex:129-135`) substitutes $c_\infty^2 / (2\sigma^2) = \tau / d_0$ (with $\tau = c_p^2 / (2\sigma^2)$) without specifying $p = 2$. Under the standing Theorem 5.2 constraint $d_0 c_\infty^p = c_p^p$, one has $c_\infty = c_p d_0^{-1/p}$ and hence $c_\infty^2 / (2\sigma^2) = \tau d_0^{-2/p}$. Only at $p = 2$ does $d_0 \cdot \mathrm{coordSamplingBound}$ cancel the $d_0$ factor to yield limit $\alpha q^2 \tau$. For any $p \in (0, 2)$ (such as $p = 1$), the bound converges to $0$ as $d_0 \to \infty$ rather than $\alpha q^2 \tau$.
  2. In the $d_0 = 1$ small-$q$ analysis (`main4-twiceSP.tex:63-66`, `appen2-ts.tex:169-173`), the leading $v = 2$ term of $\mathrm{subsampledGaussianMoment}(\alpha, q, \sigma, c_\infty)$ carries $\exp(2(2 - 1)\tau) - 1 = e^{2\tau} - 1$, not $e^\tau - 1$. Thus $\mathrm{coordSamplingTauBound}(\alpha, q, \tau, 1) / q^2 \to \frac{\alpha}{2}(e^{2\tau} - 1)$ as $q \to 0^+$, and no constant $C$ bounds the small-$q$ rate uniformly by $C \alpha q^2 (e^\tau - 1)$ for all $\tau > 0$.
- **Disproofs**:
  - `Papers.arxiv_2309_02672.thm5_3_not_tendsto_of_p_eq_one` and `Papers.arxiv_2309_02672.thm5_3_counterexample` (`Errata.lean`): at $p = 1$ ($c_\infty = c_p / d_0$), Theorem 5.2 holds for every $d_0 \ge 1$, while `coordSamplingBound` converges to $0 \ne \alpha q^2 \tau$.
  - `Papers.arxiv_2309_02672.not_small_q_exp_tau_sub_one_bound` (`Errata.lean`): refutes any uniform $C (e^\tau - 1)$ or $C \alpha q^2 (e^\tau - 1)$ bound at $d_0 = 1$.
- **Sharp Repair**:
  - `Papers.arxiv_2309_02672.tendsto_coordSamplingBound_general_p_mul_rpow` (`Errata.lean`): for all $p > 0$ with $c_\infty(d_0) = c_p d_0^{-1/p}$, $d_0^{2/p - 1} \cdot \mathrm{coordSamplingBound}(\alpha, d_0, q, \sigma, c_\infty(d_0)) \to \alpha q^2 \tau$ as $d_0 \to \infty$.
  - `Papers.arxiv_2309_02672.tendsto_coordSamplingBound_p_eq_two` and `Papers.arxiv_2309_02672.tendsto_coordSamplingBound_zero_of_p_lt_two` (`Errata.lean`): exact limit $\alpha q^2 \tau$ at $p = 2$ and $0$ for $0 < p < 2$.
  - `Papers.arxiv_2309_02672.tendsto_coordSamplingTauBound_one_div_sq_zero` and `Papers.arxiv_2309_02672.coordSamplingTauBound_one_le_small_q` (`CoordinateSampling.lean`): exact $q \to 0^+$ limit $\frac{\alpha}{2}(e^{2\tau} - 1)$ and $O(\alpha q^2 (e^{2\tau} - 1))$ upper bound at $d_0 = 1$.

---

### 2. Corollary 5.5 and Appendix H: Finite-$d_0$ Inequality and $p = 2$ Restriction

- **Source location**: `main4-twiceSP.tex:126-131` (Corollary 5.5) and `appen2-ts.tex:327-370` (Appendix H) in `arXiv:2309.02672v2`.
- **Issue**: Corollary 5.5 states an equality between the finite-$d_0$ twice-sampling RDP bound and the asymptotic formula `twiceSamplingAsympBound α q₁ q₂ τ` for "sufficiently large $d_0$", and omits the hypothesis $p = 2$ ($c_\infty = c_p / \sqrt{d_0}$). For any finite $d_0 > 0$, $0 < q_1 \le 1$, $0 < q_2 < 1$, and $\tau > 0$, strict Jensen convexity implies `twiceSamplingAsympBound` is strictly smaller than the finite-$d_0$ bound; equality holds only in the $d_0 \to \infty$ limit (at $p = 2$, whereas at $p = 1$ the finite-$d_0$ bound converges to $0$).
- **Disproofs**:
  - `Papers.arxiv_2309_02672.v_mul_sq_mul_tau_lt_coordSamplingTauBound`, `Papers.arxiv_2309_02672.twiceSamplingAsympBound_lt_finite`, and `Papers.arxiv_2309_02672.cor5_5_not_eq_for_finite_d0` (`Errata.lean`): prove strict inequality for every finite $d_0 > 0$.
  - `Papers.arxiv_2309_02672.cor5_5_not_tendsto_of_p_eq_one` (`Errata.lean`): proves convergence to $0$ rather than `twiceSamplingAsympBound α q₁ q₂ τ` when $p = 1$.
- **Sharp Repair**:
  - `Papers.arxiv_2309_02672.cor5_5_asymptotic_repair_p_eq_two` (`Errata.lean`), `Papers.arxiv_2309_02672.tendsto_twiceSampling_coordSamplingTauBound_atTop`, and `Papers.arxiv_2309_02672.twiceSamplingAsympBound_le_two_mul` (`TwiceSampling.lean`): prove asymptotic convergence to `twiceSamplingAsympBound α q₁ q₂ τ` as $d_0 \to \infty$ when $p = 2$, together with eventual $\eta$-closeness and the small-$(q_1, q_2)$ bound $2 \alpha (q_1 q_2)^2 \tau$.

---

### 3. Appendix G Equation (36): Reverse Subsampled Hellinger Split

- **Source location**: `appen2-ts.tex:268-281` (Appendix G, Eq. (36)) in `arXiv:2309.02672v2`.
- **Issue**: To bound the reverse subsampled Hellinger integral $H_\alpha(P_0 \Vert (1 - q_1) P_0 + q_1 P_1)$, Appendix G applies the binomial reflection $(2 - r(o))^v$ inside an expansion weighted by $(1 - q_1) P_0 + q_1 P_1$ (`appen2-ts.tex:268-281`). Because $(1 - q_1 + q_1(2 - r(o)))^\alpha$ can raise negative quantities to odd powers and mixes signs in the binomial sum, the resulting expression on the right-hand side of Eq. (36) can be strictly negative while $1 \le H_\alpha(P_0 \Vert (1 - q_1) P_0 + q_1 P_1) < \infty$.
- **Disproofs**:
  - `Papers.arxiv_2309_02672.appen2_ts_reverse_split_rhs_eq`, `Papers.arxiv_2309_02672.appen2_ts_reverse_split_rhs_neg`, and `Papers.arxiv_2309_02672.appen2_ts_reverse_split_false` (`Errata.lean`): at $\alpha = 3$, $q_1 = 1/20$, $P_0 = \mathcal{N}(0, 1)$, and $P_1 = \mathcal{N}(3, 1)$, the Eq. (36) right-hand side evaluates to $\frac{39691}{40000} + \frac{627}{80000} e^9 - \frac{9}{80000} e^{27} < 0$, whereas $1 \le H_3(P_0 \Vert Q) < \infty$.
- **Sharp Repair**:
  - `Papers.arxiv_2309_02672.hellingerIntegral_reverse_subsampled_le` and `Papers.arxiv_2309_02672.hellingerIntegral_reverse_subsampled_le_max` (`MixtureHellinger.lean`), together with `Papers.arxiv_2309_02672.hellingerIntegral_subsampled_le` and `Papers.arxiv_2309_02672.isRenyiDP_inputSubsampleMech` (`TwiceSamplingMech.lean`): prove universally for all probability measures $P_0, P_1$, integer $\alpha \ge 2$, and $q_1 \in [0, 1]$ that
    $$H_\alpha(P_0 \Vert (1 - q_1) P_0 + q_1 P_1) \le (1 - \lambda) H_\alpha((1 - q_1) P_0 + q_1 P_1 \Vert P_0) + \lambda H_\alpha((1 - q_1) P_1 + q_1 P_0 \Vert P_1)$$
    with $\lambda = \frac{(2\alpha - 1) q_1}{(2\alpha - 4) q_1 + 3} \in [0, 1]$, establishing Theorem 5.4 without Eq. (36).
