# Fast Convergence of Random Reshuffling under Over-Parameterization and the Polyak-Łojasiewicz Condition

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, lemmas, propositions, and convergence theorems in Chen Fan, Christos Thrampoulidis, and Mark Schmidt, *Fast Convergence of Random Reshuffling under Over-Parameterization and the Polyak-Łojasiewicz Condition* (`arXiv:2304.00459v1`).

## Source & Attribution

- **Title**: *Fast Convergence of Random Reshuffling under Over-Parameterization and the Polyak-Łojasiewicz Condition*
- **Author(s)**: Chen Fan, Christos Thrampoulidis, Mark Schmidt
- **Copyright**: Copyright © 2023 Chen Fan, Christos Thrampoulidis, Mark Schmidt (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.00459 (`arXiv:2304.00459v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Notes

- All mathematical definitions, assumptions (Section 3 Assumptions 1–7), structural growth relations (Section 3 and Section 4 Table 1), lemmas (Appendix C Lemmas 1–5), propositions (Appendix A Propositions 1–3), theorems (Section 5 Theorems 5.1–5.2 and Appendix B Theorem B.1), remarks (Section 5 Remarks 1–2), and Appendix E comparisons in `arXiv:2304.00459v1` are formalized in `Papers.arxiv_2304_00459` and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with side-condition clarifications and one sharpness condition documented under `## Formalization Notes`.
- Section 6 of the preprint presents numerical experiments (synthetic linearly separable classification, RBF kernel classification, and MNIST training plots) rather than mathematical theorems; all mathematical claims referenced in Section 6 (such as the SGC bound for linearly separable monotone losses) are formalized.
- Reusable background definitions and theorems live in `PaperLib.Optimization.FirstOrder.GrowthConditions` (finite-sum interpolation, strong/weak growth conditions, and noisy relaxations) and `PaperLib.Probability.Combinatorics.RandomPermutation.SampleMeanVariance` (without-replacement sample mean expectation and variance identities).

## Formalization Notes

- **Section 4 and Appendix E SGC comparison with Nguyen et al. (`arXiv:2304.00459v1`):** Section 4 states unconditionally under Assumption 4 (SGC) that the modified Nguyen et al. rate factor $\max\{\frac{L_{\max}}{\mu}n, \frac{L_{\max}}{\mu^2}\sqrt{n}\sqrt{n+\rho-1}\}$ is at least the RR SGC rate factor $\max\{\frac{L_{\max}}{\mu}n, \frac{L_{\max}}{\mu}\sqrt{n}\sqrt{\rho}\}$. Without an upper scale bound on $\mu$ (such as the $L \sim 1$ convention of Footnote 2 in Section 2, or the exact threshold $\rho \le n \lor \mu^2\rho \le n+\rho-1$), the inequality fails under all standing Assumptions 1–4 and $L \le L_{\max}$: `Papers.arxiv_2304_00459.exists_counterexample_rr_sgc_rate_factor_gt_nguyen` proves a concrete 2-component counterexample on `EuclideanSpace ℝ (Fin 2)` ($L_{\max} = 20$, $L = 16$, $\mu = 4$, $\rho = 5$, where the Nguyen et al. factor is $10 < 5\sqrt{10}$). We prove the exact sharp characterization `Papers.arxiv_2304_00459.rr_sgc_rate_factor_le_nguyen_iff` ($\iff \rho \le n \lor \mu^2\rho \le n+\rho-1$), together with the sufficient-regime bounds `Papers.arxiv_2304_00459.rr_sgc_rate_factor_le_nguyen` and `Papers.arxiv_2304_00459.rr_sgc_rate_factor_le_nguyen_of_hasStrongGrowth` for $0 < \mu \le 1$.
- **Appendix A Proposition 3 (non-constancy hypothesis):** Proposition 3 establishes the lower bound $\frac{\mu}{L} \le \alpha$ for an $L$-smooth $\mu$-PL objective satisfying WGC with constant $\alpha$ by dividing by $f(x) - f(x^*)$, which implicitly requires $f$ to be non-constant. In `Papers.arxiv_2304_00459.div_le_of_isPolyakLojasiewicz_hasWeakGrowth`, we make this explicit via the hypothesis `hne : ∃ x, fStar < F x` (together with $0 < L$). The necessity of non-constancy is confirmed by `Papers.arxiv_2304_00459.exists_const_isPolyakLojasiewicz_hasWeakGrowth_lt`, which exhibits a constant objective ($f \equiv 0$) satisfying $\mu$-PL and WGC with $\alpha < \frac{\mu}{L}$.
- **Appendix C Lemma 5 (contraction-regime step-size bound):** Lemma 5 derives the epoch complexity bound from the linear contraction $(1 - \eta \mu n)^T \le \exp(-\eta \mu n T)$ for a step size $\eta$ satisfying $\eta \le \min\{\eta_1^{-1}, \eta_2^{-1}\}$, which implicitly relies on the contraction-regime condition `η * μ * n ≤ 1`. We make this side condition explicit in `Papers.arxiv_2304_00459.recurrence_sample_complexity`, `Papers.arxiv_2304_00459.recurrence_sample_complexity_of_eq_min`, and `Papers.arxiv_2304_00459.recurrence_sample_complexity_exists_step`.

## Module Map

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2304_00459/` | Root export module re-exporting all seven paper modules |
| `Papers/arxiv_2304_00459/Defs.lean` | Standing assumptions (`SmoothnessCondition`, `PolyakLojasiewiczCondition`, `InterpolationCondition`, `StrongGrowthCondition`, `WeakGrowthCondition`, `NoisyStrongGrowthCondition`, `NoisyWeakGrowthCondition`), component smoothness maximum $L_{\max}$, Algorithm 1 (`rrInnerStep`, `rrEpoch`), IG (`igIter`), RR (`rrRun`, `rrProductMeasure`), and SGD (`sgdStep`, `sgdRun`, `sgdProductMeasure`) |
| `Papers/arxiv_2304_00459/ProbabilityMeasures.lean` | Finite-sum smoothness and Polyak–Łojasiewicz helpers (`hasLipschitzGrad_finiteSumObj_componentLipMax`, `mu_le_lip_of_isPolyakLojasiewicz`), epoch displacement telescoping (`rrInnerStep_sub_eq_neg_smul_sum`, `rrEpoch_sub_eq_neg_smul_sum`, `rrRun_const_eq_igIter`), Appendix C Lemma 1 (`prefixSampleMean_integral_eq`, `prefixSampleMean_norm_sub_sq_integral_eq`), and RR/SGD product measure tower lemmas |
| `Papers/arxiv_2304_00459/DriftBounds.lean` | Appendix C Lemma 2 (`finiteSumObj_rrEpoch_sub_le`, `integral_finiteSumObj_rrEpoch_sub_le`, `integral_finiteSumObj_rrRun_succ_sub_le`), Lemma 3 (`sum_norm_rrInnerStep_sub_sq_le` and noisy SGC/WGC corollaries), and Lemma 5 (`recurrence_sample_complexity`, `recurrence_sample_complexity_exists_step`) |
| `Papers/arxiv_2304_00459/RandomReshufflingDrift.lean` | Appendix C Lemma 4 (`integral_sum_norm_rrInnerStep_sub_sq_le`, noisy SGC/WGC corollaries, and multi-epoch `rrRun` trajectory drift bounds) |
| `Papers/arxiv_2304_00459/GrowthAndSGD.lean` | Appendix A Proposition 1 (`hasFDerivAt_linear_separable_loss`, `hasStrongGrowth_monotone_linear_separable`, `hasStrongGrowth_monotone_linear_separable_of_monotone`, `hasStrongGrowth_linear_separable_of_exists_margin`, `exists_nontrivial_linear_separable_sgc_witness`), Proposition 2 (`hasWeakGrowth_of_hasStrongGrowth`), Proposition 3 (`div_le_of_isPolyakLojasiewicz_hasWeakGrowth`, `exists_const_isPolyakLojasiewicz_hasWeakGrowth_lt`), Section 3 / Section 4 Table 1 interpolation-invexity relations (`hasWeakGrowth_of_isInterpolatingFiniteSum_of_invex`, `hasStrongGrowth_of_isInterpolatingFiniteSum_of_invex`, `hasStrongGrowth_of_hasWeakGrowth_of_isPolyakLojasiewicz`, `growthConditions_tfae_of_invex`), and Appendix B Theorem B.1 (`sgdStep_expected_sub_le`, `integral_finiteSumObj_sgdRun_sub_le`, `integral_finiteSumObj_sgdRun_succ_sub_le`) |
| `Papers/arxiv_2304_00459/Convergence.lean` | Section 5 Theorem 5.1 (`integral_finiteSumObj_rrRun_sub_le_of_noisyStrongGrowth`, `integral_finiteSumObj_rrRun_sub_le_of_noisyWeakGrowth`, `_of_le_min`, `integral_finiteSumObj_rrRun_sub_le_of_interp_invex`) and Theorem 5.2 (`finiteSumObj_igIter_sub_le_of_noisyStrongGrowth`, `finiteSumObj_igIter_sub_le_of_noisyWeakGrowth`, `_of_le_min`, `finiteSumObj_igIter_sub_le_of_interp_invex`) |
| `Papers/arxiv_2304_00459/SampleComplexity.lean` | Section 5 Remarks 1–2 (`rr_sample_complexity_*`, `ig_sample_complexity_*`, `rr_rate_factor_le_ig_*`, `rr_rate_factor_lt_sgd_*`, `ig_rate_factor_lt_sgd_*` and domain-object specializations), Section 4 / Appendix E (`nguyen_et_al_interp_complexity`, `nguyen_et_al_sgc_complexity`, `rr_interp_invex_rate_factor_le_nguyen*`, `rr_sgc_rate_factor_le_nguyen*`, `rr_sgc_rate_factor_le_nguyen_iff`, `exists_counterexample_rr_sgc_rate_factor_gt_nguyen`), and joint non-vacuity witness (`exists_nontrivial_rr_ig_sgd_witness`) |

## Paper-to-Lean Correspondence

| Paper Item | Lean Declaration(s) |
| :--- | :--- |
| Algorithm 1 (Eq. (2)) | `Papers.arxiv_2304_00459.rrInnerStep`, `rrEpoch`, `igIter`, `rrRun`, `rrRun_const_eq_igIter` |
| Assumption 1 | `Papers.arxiv_2304_00459.SmoothnessCondition`, `TauCeti.HasLipschitzGrad`, `Papers.arxiv_2304_00459.componentLipMax`, `hasLipschitzGrad_finiteSumObj_componentLipMax` |
| Assumption 2 | `Papers.arxiv_2304_00459.PolyakLojasiewiczCondition`, `TauCeti.IsPolyakLojasiewicz` |
| Assumption 3 | `Papers.arxiv_2304_00459.InterpolationCondition`, `Optimization.IsInterpolatingFiniteSum` |
| Assumption 4 | `Papers.arxiv_2304_00459.StrongGrowthCondition`, `Optimization.HasStrongGrowth` |
| Assumption 5 | `Papers.arxiv_2304_00459.WeakGrowthCondition`, `Optimization.HasWeakGrowth` |
| Assumption 6 | `Papers.arxiv_2304_00459.NoisyStrongGrowthCondition`, `Optimization.HasNoisyStrongGrowth` |
| Assumption 7 | `Papers.arxiv_2304_00459.NoisyWeakGrowthCondition`, `Optimization.HasNoisyWeakGrowth` |
| Section 3 & Section 4 Table 1 (`Interp+Invex`) | `Papers.arxiv_2304_00459.isInterpolatingFiniteSum_of_hasStrongGrowth`, `hasWeakGrowth_of_isInterpolatingFiniteSum_of_invex`, `hasStrongGrowth_of_isInterpolatingFiniteSum_of_invex`, `hasStrongGrowth_of_hasWeakGrowth_of_isPolyakLojasiewicz`, `growthConditions_tfae_of_invex` |
| Section 5 Theorem 5.1 | `Papers.arxiv_2304_00459.integral_finiteSumObj_rrRun_sub_le_of_noisyStrongGrowth`, `integral_finiteSumObj_rrRun_sub_le_of_noisyWeakGrowth`, `_of_le_min`, `integral_finiteSumObj_rrRun_sub_le_of_interp_invex` |
| Section 5 Remark 1 | `Papers.arxiv_2304_00459.rr_sample_complexity_of_strongGrowth`, `rr_sample_complexity_of_weakGrowth`, `rr_sample_complexity_of_interp_invex`, `rr_rate_factor_lt_sgd_sgc*`, `rr_rate_factor_lt_sgd_wgc*` |
| Section 5 Theorem 5.2 | `Papers.arxiv_2304_00459.finiteSumObj_igIter_sub_le_of_noisyStrongGrowth`, `finiteSumObj_igIter_sub_le_of_noisyWeakGrowth`, `_of_le_min`, `finiteSumObj_igIter_sub_le_of_interp_invex` |
| Section 5 Remark 2 | `Papers.arxiv_2304_00459.ig_sample_complexity_of_strongGrowth`, `ig_sample_complexity_of_strongGrowth_simplified`, `ig_sample_complexity_of_weakGrowth`, `ig_sample_complexity_of_weakGrowth_simplified`, `ig_sample_complexity_of_interp_invex`, `rr_rate_factor_le_ig_sgc*`, `rr_rate_factor_le_ig_wgc*`, `ig_rate_factor_lt_sgd_sgc*`, `ig_rate_factor_lt_sgd_wgc*` |
| Appendix A Proposition 1 | `Papers.arxiv_2304_00459.hasFDerivAt_linear_separable_loss`, `hasStrongGrowth_monotone_linear_separable`, `hasStrongGrowth_monotone_linear_separable_of_monotone`, `hasStrongGrowth_linear_separable_of_exists_margin`, `exists_nontrivial_linear_separable_sgc_witness` |
| Appendix A Proposition 2 | `Papers.arxiv_2304_00459.hasWeakGrowth_of_hasStrongGrowth` |
| Appendix A Proposition 3 | `Papers.arxiv_2304_00459.div_le_of_isPolyakLojasiewicz_hasWeakGrowth`, `exists_const_isPolyakLojasiewicz_hasWeakGrowth_lt` |
| Appendix B Theorem B.1 | `Papers.arxiv_2304_00459.sgdStep_expected_sub_le`, `integral_finiteSumObj_sgdRun_sub_le`, `integral_finiteSumObj_sgdRun_succ_sub_le` |
| Appendix C Lemma 1 | `Papers.arxiv_2304_00459.prefixSampleMean_integral_eq`, `prefixSampleMean_norm_sub_sq_integral_eq` |
| Appendix C Lemma 2 | `Papers.arxiv_2304_00459.finiteSumObj_rrEpoch_sub_le`, `finiteSumObj_rrEpoch_sub_le_fin_succ`, `integral_finiteSumObj_rrEpoch_sub_le`, `integral_finiteSumObj_rrRun_succ_sub_le`, `integral_finiteSumObj_rrRun_succ_sub_le_fin_succ` |
| Appendix C Lemma 3 | `Papers.arxiv_2304_00459.sum_norm_rrInnerStep_sub_sq_le`, `sum_norm_rrInnerStep_sub_sq_le_of_noisyStrongGrowth`, `sum_norm_rrInnerStep_sub_sq_le_of_noisyWeakGrowth` |
| Appendix C Lemma 4 | `Papers.arxiv_2304_00459.integral_sum_norm_rrInnerStep_sub_sq_le`, `integral_sum_norm_rrInnerStep_sub_sq_le_of_noisyStrongGrowth`, `integral_sum_norm_rrInnerStep_sub_sq_le_of_noisyWeakGrowth`, `integral_sum_norm_rrInnerStep_rrRun_sub_sq_le_of_noisyStrongGrowth`, `integral_sum_norm_rrInnerStep_rrRun_sub_sq_le_of_noisyWeakGrowth` |
| Appendix C Lemma 5 | `Papers.arxiv_2304_00459.recurrence_sample_complexity`, `recurrence_sample_complexity_of_eq_min`, `recurrence_sample_complexity_exists_step` |
| Section 4 & Appendix E (Comparisons with Nguyen et al.) | `Papers.arxiv_2304_00459.nguyen_et_al_interp_complexity`, `nguyen_et_al_sgc_complexity`, `rr_interp_invex_rate_factor_le_nguyen*`, `rr_sgc_rate_factor_le_nguyen*`, `rr_sgc_rate_factor_le_nguyen_iff`, `exists_counterexample_rr_sgc_rate_factor_gt_nguyen` |
