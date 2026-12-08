# Addressing Parameter Choice Issues in Unsupervised Domain Adaptation by Aggregation

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record two mathematical discrepancies in the compiled source `iclr2023_conference.tex` (`arXiv:2305.01281v1`) that become false if read literally across all $\delta \in (0, 1)$ or with a $\delta$-independent sample-size threshold, together with their adjusted formulations and machine-checked counterexamples in `Papers/arxiv_2305_01281/Errata.lean`.

### 1. Vanishing $\log(1/\delta)$ factor as $\delta \to 1^-$

- **Location in `arXiv:2305.01281v1`**:
  - Theorem 1 (main generalization bound, Section 3),
  - Appendix A, Lemma 1 (the three operator and residual concentration bounds),
  - Appendix A, Lemma 5, and
  - Appendix A (the right-hand-side and Gram-matrix difference bounds).
- **Statement in source**: The probability bounds state confidence $1 - \delta$ (for arbitrary $\delta \in (0, 1)$, with no upper restriction such as $\delta \le 1/2$) while using $\sqrt{\log(1/\delta)}$ and $\log(1/\delta)$ rather than $\sqrt{\log(2/\delta)}$ and $\log(2/\delta)$ from Lemmas 2–3.
- **Why it fails as $\delta \to 1^-$**: As $\delta \to 1^-$, $\log(1/\delta) \to 0$ whereas $\log(2/\delta) \ge \log 2 > 0$. For fixed $n, m$ and arbitrary $C > 0$, choosing $\delta = e^{-t} \in (0, 1)$ with $t$ sufficiently small forces $C \sqrt{\log(1/\delta)} / \sqrt{n} < 1/n$ and $C \log(1/\delta)(n^{-1} + m^{-1}) < n^{-2}$. On a symmetric Rademacher label distribution $y \in \{\pm 1\}$ at a single point $x_0 = 1$ with one constant model $f_1 \equiv 1$ ($p = q$, $f_q = f^* = 0$, $G = \widetilde{G} = (1)$ invertible for all samples), every odd source sample size $n = 2n_0 + 1$ has $|\sum_{i=1}^n y_i| \ge 1$ almost surely, so $\|T_{\mathbf{x},\beta} f_q - g_{\mathbf{x},\mathbf{y},\beta}\|_{\mathcal{H}} \ge 1/n$ and $\mathcal{R}_q(\widetilde{f}) - \mathcal{R}_q(f_q) \ge 1/n^2$ almost surely; hence the literal $\log(1/\delta)$ events have probability $0 < 1 - \delta$.
- **Machine-checked counterexample**: `Papers.arxiv_2305_01281.errata_log_one_div_near_one_counterexample` in `Papers/arxiv_2305_01281/Errata.lean`.
- **Repairs formalized**:
  - For all $\delta \in (0, 1)$, replace $\log(1/\delta)$ by $\log(2/\delta)$ (`lem1_log_two_div`, `inner_agg_lem_log_two_div`, `thm_main_log_two_div`, `thm_main_explicit_l_log_two_div`).
  - Under the mild restriction $\delta \in (0, 1/2]$, since $\log(2/\delta) \le 2\log(1/\delta)$, the literal $\log(1/\delta)$ statements hold verbatim with a doubled constant (`lem1`, `inner_agg_lem`, `thm_main`, `thm_main_explicit_l`).

### 2. Target sample threshold in Theorem 1 necessarily depends on $\delta$

- **Location in `arXiv:2305.01281v1`**:
  - Theorem 1 (main generalization bound, Section 3), which requires the bound with constant $C > 0$ independent of $(n, m, \delta)$ to hold with probability at least $1 - \delta$ for "sufficiently large $m$ and $n$" without specifying that the threshold on $m$ depends on $\delta$ (compare Appendix A, the inverse-matrix perturbation bounds and the paragraph *"On the dependence of the error bound on the number $l$ of models"*, where the Neumann-series condition $\|G - \widetilde{G}\| < \|\widetilde{G}^{-1}\|^{-1}$ requires $m \ge M_0 \log(2/\delta)$ so that the high-probability matrix perturbation estimate applies).
- **Why it fails without $\delta$-dependence in the sample threshold**: On compact input space $[0, 1]$ with continuous linear models $f_1(x) = 1$, $f_2(x) = x$, symmetric Rademacher labels $y \in \{\pm 1\}$ ($p = q$, $f_q = f^* = 0$), and atomic input distribution $\frac{1}{2}\delta_0 + \frac{1}{4}\delta_1 + \sum_{k=0}^\infty 2^{-(k+3)}\delta_{2^{-(k+1)}}$ (so $G$ is invertible), for any $C > 0$ and any $n \ge 1, m \ge 2$, taking $k = \lceil C(n^{-1} + m^{-1})\rceil + m + 3n + 5$ and the sample event where all source inputs equal $1$ (with label $1$), one target input equals $2^{-(k+1)}$, and $m - 1$ target inputs equal $0$ yields an invertible empirical Gram matrix $\widetilde{G}$ whose event probability $P_k \ge 2^{-(k+m+3n+2)} > 0$. Setting $\delta = P_k / 2 \in (0, 1/2]$, this single event already has probability $> \delta$, yet $\widetilde{f}(1) \ge 2^{2k+3}$ so $\mathcal{R}_q(\widetilde{f}) - \mathcal{R}_q(f_q) \ge 2^{4k+4} > C \log(2/\delta)(n^{-1} + m^{-1})$. Hence the event of Theorem 1 holds with probability strictly less than $1 - \delta$, even with $\log(2/\delta)$ in place of $\log(1/\delta)$.
- **Machine-checked counterexample**: `Papers.arxiv_2305_01281.errata_delta_independent_threshold_counterexample` in `Papers/arxiv_2305_01281/Errata.lean`.
- **Repairs formalized**:
  - Explicit sample-size condition $m \ge M_0 \log(2/\delta)$ for all $\delta \in (0, 1)$ (`thm_main_log_two_div`) and $m \ge M_0 \log(1/\delta)$ for all $\delta \in (0, 1/2]$ (`thm_main`), with $M_0 > 0$ independent of $n, m, \delta$ (and $m \ge M_0 l^2 \log(\cdot/\delta)$ in the explicit-$l$ bounds `thm_main_explicit_l_log_two_div`, `thm_main_explicit_l`).
  - Equivalent fixed-$\delta$ formulation (`thm_main_fixed_delta`): for every $\delta \in (0, 1/2]$, there exists $m_0(\delta) \ge 1$ such that the bound holds for all $n \ge 1$ and $m \ge m_0(\delta)$.

## Source & Attribution

- **Title**: *Addressing Parameter Choice Issues in Unsupervised Domain Adaptation by Aggregation*
- **Author(s)**: Marius-Constantin Dinu, Markus Holzleitner, Maximilian Beck, Hoan Duc Nguyen, Andrea Huber, Hamid Eghbal-zadeh, Bernhard A. Moser, Sergei Pereverzyev, Sepp Hochreiter, Werner Zellinger
- **Copyright**: Copyright © 2023 Marius-Constantin Dinu, Markus Holzleitner, Maximilian Beck, Hoan Duc Nguyen, Andrea Huber, Hamid Eghbal-zadeh, Bernhard A. Moser, Sergei Pereverzyev, Sepp Hochreiter, Werner Zellinger (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.01281 (`arXiv:2305.01281v1`); International Conference On Learning Representations (ICLR), https://openreview.net/forum?id=M95oDwJXayG, 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a complete, `sorry`-free Lean 4 formalization of the mathematical results in Dinu et al. (`arXiv:2305.01281v1`, compiled source `iclr2023_conference.tex`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), together with the reusable Hilbert-space concentration foundation added in `PaperLib/Probability/Concentration/PinelisHoeffding.lean`.

The empirical sections of `arXiv:2305.01281v1` (Sections 4–5 and Appendices C–D, evaluating neural network architectures and benchmark datasets) contain no mathematical theorems, lemmas, or proofs and are outside the scope of mathematical formalization.

## Module Map

| Module / File | Paper Correspondence | Key Formalized Declarations |
|---|---|---|
| `Papers/arxiv_2305_01281/` | Paper root | Re-exports all eight formalization modules below |
| `Papers/arxiv_2305_01281/Basic.lean` | Section 2, Eqs. (1)–(2) | `targetRisk`, `sourceRisk`, `regressionFn`, `targetRegressionFn`, `sourceRegressionFn`, `HasCovariateShift`, `HasBoundedDensityRatio`, `HasBoundedLabels`, `targetRisk_sub_eq_integral_sq`, `targetRisk_sub_eq_iw_integral_sq` |
| `Papers/arxiv_2305_01281/LeastSquares.lean` | Section 2, Algorithm 1, Eq. (3); Appendix A, Lemma 4 | `empGramMatrix`, `empRhsVector`, `iwaWeights`, `iwaAggregation`, `popGramMatrix`, `popRhsVector`, `idealWeights`, `idealAggregation`, `hasDerivAt_l2SqError_update`, `least_squares_sol`, `least_squares_sol_unique`, `targetRisk_opt_le_binary`, `targetRisk_opt_le_model`, `binary_inf_targetRisk_le_model_inf` |
| `Papers/arxiv_2305_01281/RKHSModel.lean` | Appendix A, Hypothesis 1, Eqs. (5)–(11) & (16) | `IsRKHSModelSpace`, `pointwiseOp`, `pointwiseHSOp`, `popCovOp`, `popCovHSOp`, `popRhsElem`, `empTargetCovOp`, `empIwCovOp`, `empIwRhsElem`, `IsRKHSModelSpace.pointwiseOp_norm_chain`, `IsRKHSModelSpace.popCovOp_norm_chain`, `IsRKHSModelSpace.targetRisk_sub_eq_norm_sqrt_popCovOp_sq`, `IsRKHSModelSpace.popCovOp_apply_eq_popRhsElem`, `empGramMatrix_eq_inner_empTargetCovOp`, `empRhsVector_eq_inner_empIwRhsElem`, `IsRKHSModelSpace.popGramMatrix_eq_inner_sqrt`, `IsRKHSModelSpace.popRhsVector_eq_inner_sqrt` |
| `Papers/arxiv_2305_01281/FunctionSpaces.lean` | Section 3 outline & Appendix B | `spanEvalCLM`, `FiniteSpanRKHS`, `finiteSpanGen`, `isRKHSModelSpace_finiteSpanRKHS`, `kernel_finiteSpanRKHS_singleton`, `kernel_finiteSpanRKHS_singleton_real`, `norm_finiteSpanGen_singleton_zero`, `finrank_finiteSpanRKHS_singleton`, `exists_rkhsModelSpace_of_continuous_models`, `separableSpace_sumSpace`, `IsRKHSModelSpace.sumSpace`, `exists_rkhsModelSpace_fin_sum` |
| `Papers/arxiv_2305_01281/Concentration.lean` | Appendix A, Lemmas 2 & 3 | `sampleMeasure`, `pinelis_hilbert_concentration`, `huang_importance_weighted_concentration` |
| `Papers/arxiv_2305_01281/OperatorConcentration.lean` | Appendix A, Lemmas 1 & 5 | `lem1_target_cov`, `lem1_iw_cov`, `lem1_iw_cov_apply`, `lem1_iw_rhs`, `lem1_explicit`, `lem1_log_two_div`, `lem1`, `inner_agg_lem_explicit`, `inner_agg_lem_log_two_div`, `inner_agg_lem` |
| `Papers/arxiv_2305_01281/MainTheorem.lean` | Section 3, Theorem 1 & Appendix A | `euclideanMatCLM`, `inv_perturbation_bound`, `popGram_inv_norm_le_of_empGram`, `gram_and_rhs_norm_bounds_explicit`, `iwaWeights_sub_idealWeights_eq`, `iwaWeights_sub_idealWeights_eq_dual`, `iwaWeights_sub_idealWeights_norm_le`, `excessRisk_iwaAggregation_le`, `thm_main_log_two_div_invertible`, `thm_main_log_two_div`, `thm_main`, `thm_main_fixed_delta`, `thm_main_explicit_l_log_two_div`, `thm_main_explicit_l`, `exists_nontrivial_thm_main_witness` |
| `Papers/arxiv_2305_01281/Errata.lean` | Formalization notes counterexamples for `arXiv:2305.01281v1` | `errata_log_one_div_near_one_counterexample`, `errata_delta_independent_threshold_counterexample` |
| `PaperLib/Probability/Concentration/PinelisHoeffding.lean` | Reusable Pinelis–Hoeffding exponential inequality | `ProbabilityTheory.evenCoshSeries*`, `second_deriv_cosh_norm_add_smul_le`, `integral_cosh_mul_norm_add_le`, `iIndepFun.integral_cosh_mul_norm_sum_le`, `iIndepFun.measureReal_norm_average_ge_sqrt_log_le`, `iIndepFun.one_sub_le_measureReal_norm_average_le_sqrt_log` |

## Upstream Reusable Foundations

All operator-ideal, reproducing-kernel, functional-calculus, and probability concentration foundations reuse canonical upstream carriers (`Mathlib.Analysis.InnerProductSpace.Reproducing`, `Mathlib.Analysis.InnerProductSpace.Reproducing.Operations`, `PaperLib.Analysis.PositiveDefinite.KernelOperations`, `TauCeti.Analysis.InnerProductSpace.ContinuousFunctionalCalculus`, `PaperLib.Analysis.OperatorIdeal.MultilinearHilbertSchmidt`, `PaperLib.Probability.Concentration.BoundedDifferences`, and `PaperLib.Probability.Concentration.PinelisHoeffding`), with all cited external results—including Pinelis (1992) (Lemma 3), Huang et al. (2006) Lemma 4 (recalled as Lemma 2 in Appendix A), and the Appendix B Aronszajn–Godement RKHS sum theorem—proved directly under standard Lean axioms.

## Formalization Context

Two precise scope/constant discrepancies in `arXiv:2305.01281v1` (both concerning the near-1 behavior of the literal factor $\log(1/\delta)$ and the $\delta$-dependence of the sample-size threshold on $m$) are documented with machine-checked RKHS counterexamples and adjusted formulations in `## Formalization Notes` and `Papers/arxiv_2305_01281/Errata.lean`. Every hypothesis of Theorem 1 is jointly instantiated on a two-dimensional vector-valued, domain-shifted RKHS witness in `exists_nontrivial_thm_main_witness`.
