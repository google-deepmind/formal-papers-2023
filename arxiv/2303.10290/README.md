# Complete Asymptotic Expansions and the High-Dimensional Bingham Distributions (`arXiv:2303.10290v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Armine Bagyan and Donald Richards, *Complete Asymptotic Expansions and the High-Dimensional Bingham Distributions* (`arXiv:2303.10290v2` v1, 17 March 2023; `main.tex`), built on Mathlib and TauCeti under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Complete Asymptotic Expansions and the High-Dimensional Bingham Distributions*
- **Author(s)**: Armine Bagyan, Donald Richards
- **Copyright**: Copyright © 2023 Armine Bagyan, Donald Richards (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.10290 (`arXiv:2303.10290v2`); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Summary

- Every compiled definition, lemma, proposition, theorem, and corollary in Sections 1–4 and Appendix A of `main.tex` (`arXiv:2303.10290v2`) is formalized and proved with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- Section 4 also contains numerical tables (`Table 1` and `Table 2`) illustrating decimal evaluations of the proved remainder bounds (`binghamTailRemainder_abs_le` and `binghamGradTailRemainder_frobNorm_le`); these descriptive numerical tables are not restated as separate formal theorems.
- Three statement discrepancies identified in the preprint (`\label{eq_Taylor_expansion}` at `main.tex:251-255`, the explicit $l = 2, m = 3$ display at `main.tex:352`, and `\label{eq_compare_tables}` at `main.tex:502`) are documented with compiling counterexamples and proved sharp repairs under `## Formalization Notes` below.

## Formalization Notes

1. **Regularity hypothesis for the quadratic Taylor remainder (`main.tex:251-255`, `arXiv:2303.10290v2`)**:
   - The text defines $C^1(\mathbb{R}_{\mathrm{sym}}^{d\times d})$ as functions with continuous first-order partial derivatives and states that for $f \in C^1(\mathbb{R}_{\mathrm{sym}}^{d\times d})$,
     $$f(\Sigma + H) = f(\Sigma) + \langle H, \nabla f(\Sigma)\rangle + O(\|H\|^2), \qquad \|H\| \to 0.$$
     For general $C^1$ functions the first-order Taylor remainder is $o(\|H\|)$ rather than $O(\|H\|^2)$; the $O(\|H\|^2)$ bound requires $C^2$ (or locally Lipschitz-gradient) smoothness, which holds for every polynomial and exponential function to which `\eqref{eq_Taylor_expansion}` is applied in the paper.
   - **Disproof**: `Papers.arxiv_2303_10290.erratum_taylor_c1_counterexample` (`MatrixGradient.lean`) proves that at $d = 2$ and $S = 0$, $f(M) = M_{0,0}\sqrt{|M_{0,0}|}$ satisfies `ContDiff ℝ 1 f` yet $f(0 + H) - f(0) - \mathrm{tr}(H\,\nabla f(0))$ is not $O(\|H\|^2)$ as $H \to 0$ among symmetric matrices.
   - **Repaired formalization**: `Papers.arxiv_2303_10290.symMatrix_taylor_expansion` proves the $o(\|H\|)$ Peano expansion for arbitrary Fréchet-differentiable functions (`HasFDerivAt`), and `Papers.arxiv_2303_10290.symMatrix_taylor_expansion_isBigO` proves the $O(\|H\|^2)$ expansion for `ContDiff ℝ 2 f` (`MatrixGradient.lean`).

2. **Coefficient of $(\mathrm{tr}\,\Sigma) I_d$ in the explicit $l = 2, m = 3$ expansion (`main.tex:352`, `arXiv:2303.10290v2`)**:
   - Expanding line 351,
     $$\mathrm{Cov}(X) = \Big(1 - \frac{1}{d} \mathrm{tr}(\Sigma)\Big) \Big(\frac{1}{d} I_d + \frac{1}{d(d+2)} [(\mathrm{tr}\,\Sigma) I_d + 2 \Sigma]\Big) + O(d^{-(3-2r)/2}),$$
     gives coefficient $\frac{1}{d(d+2)} - \frac{1}{d^2} = -\frac{2}{d^2(d+2)}$ on $(\mathrm{tr}\,\Sigma) I_d$, whereas line 352 writes $-\frac{2}{(d+2)}(\mathrm{tr}\,\Sigma)I_d$ (omitting the factor $d^2$ in the denominator). Under $\|\Sigma\|_F \le \gamma_0 d^{r/2}$, the missing difference $\frac{2(d^2-1)}{d^2(d+2)}(\mathrm{tr}\,\Sigma)I_d$ can have Frobenius norm of order $d^{r/2}$, strictly exceeding $O(d^{-(3-2r)/2})$.
   - **Disproofs**: `Papers.arxiv_2303_10290.erratum_l2_m3_algebra_counterexample` (`CovarianceExpansion.lean`, exact algebraic mismatch at $d = 2, \Sigma = I_2$) and `Papers.arxiv_2303_10290.erratum_l2_m3_asymptotic_counterexample` (`MainExpansion.lean`, showing under all standing hypotheses for any $r < 1$ — and in particular any $r \in [0, 1)$ — with $\Sigma_d = d^{-(1-r)/2} I_d$ that the line 352 formula fails up to $O(d^{-(3-2r)/2})$).
   - **Repaired formalization**: `Papers.arxiv_2303_10290.bingham_cov_expansion_l2_m3` (`MainExpansion.lean`) proves the expansion with the exact coefficient $-\frac{2}{d^2(d+2)}(\mathrm{tr}\,\Sigma)I_d$, specializing to `Papers.arxiv_2303_10290.bingham_cov_expansion_l2_m3_trace_zero` when $\mathrm{tr}(\Sigma) = 0$.

3. **Remainder-bound comparison criterion (`main.tex:502`, `arXiv:2303.10290v2`)**:
   - The display `\label{eq_compare_tables}` states that the upper bound on $|R_m(\Sigma)|$ in `\eqref{eq_Rm_bound_4}` is at most the upper bound on $\|\nabla R_m(\Sigma)\|$ in `\eqref{eq_deriv_Rm_bound}` if and only if $d^r \ge \frac{m(m+1)}{4\gamma_0}$. Dividing `\eqref{eq_Rm_bound_4}` by `\eqref{eq_deriv_Rm_bound}` yields $\frac{2\gamma_0}{[m(m+1)]^{1/2}} d^{r/2}$, so `\eqref{eq_Rm_bound_4}` is at most `\eqref{eq_deriv_Rm_bound}` if and only if $d^r \le \frac{m(m+1)}{4\gamma_0^2}$ (reversed direction and $\gamma_0^2$ in place of $\gamma_0$), while $d^r \ge \frac{m(m+1)}{4\gamma_0^2}$ characterizes when `\eqref{eq_deriv_Rm_bound}` is at most `\eqref{eq_Rm_bound_4}` (matching the discussion at line 504 and Tables 1–2).
   - **Disproof**: `Papers.arxiv_2303_10290.erratum_compare_tables_counterexample` (`CovarianceExpansion.lean`) exhibits $(d, m, \gamma_0, r) = (25, 3, 1, 1/2)$ from Table 1, where $d^r = 5 \ge 3 = \frac{m(m+1)}{4\gamma_0}$ holds yet the `\eqref{eq_Rm_bound_4}` bound strictly exceeds the `\eqref{eq_deriv_Rm_bound}` bound.
   - **Repaired formalization**: `Papers.arxiv_2303_10290.normalizingBound_le_gradBound_iff` and `Papers.arxiv_2303_10290.gradBound_le_normalizingBound_iff` (`CovarianceExpansion.lean`) prove both sharp equivalences.

## Module Map

| Module | Contents |
| :--- | :--- |
| [`Papers/arxiv_2303_10290/`](Papers/arxiv_2303_10290/) | Public barrel importing all nine formalization modules |
| [`Defs.lean`](Papers/arxiv_2303_10290/Defs.lean) | Unit sphere `UnitSphere` (`Metric.sphere`), quadratic form `quadForm`, `binghamNormalizingConst`, `binghamPdf`, `binghamMeasure` (with respect to `TauCeti.Probability.uniformSphereMeasure`), `risingFactorial`, `partitionIndexSet`, `zonalPolyOnePart`, `binghamTailRemainder`, `symBasis`, `symMatrixGrad`, `zonalPolyGradOnePart`, `binghamGradTailRemainder`, and constants `gamma1`, `gamma2`, `gamma3` |
| [`GeneratingFunctions.lean`](Papers/arxiv_2303_10290/GeneratingFunctions.lean) | Complex Cauchy products and exponential monomial power series (`hasFPowerSeriesOnBall_ofScalars_mul`, `hasFPowerSeriesOnBall_exp_monomial`, `hasFPowerSeriesOnBall_fin_prod`), Taylor vanishing order (`exp_log_series_remainder_order`), Pochhammer bridges, partition bijection (`sum_piFinset_dvd_eq_partitionIndexSet`), and ratio-test summability (`summable_pow_div_sqrt_factorial`) |
| [`PochhammerBounds.lean`](Papers/arxiv_2303_10290/PochhammerBounds.lean) | Frobenius norm bounds, Reznick power-sum ratio inequality (`reznick_power_sum_ratio_le`, `reznick_power_sum_ratio_max_le`), Comtet generating-function identity (`comtet_partition_sum_eq`, Lemma `lem_ak_formula`), rising-factorial convolution, zonal polynomial bound (`abs_zonalPolyOnePart_le`), and ratio inequality (`risingFactorial_half_sqrt_div_le`, Lemma `lem_rem_rk_ineq`) |
| [`MatrixGradient.lean`](Papers/arxiv_2303_10290/MatrixGradient.lean) | Riesz representation (`symMatrixGrad_eq_of_hasFDerivAt`), Taylor expansions (`symMatrix_taylor_expansion`, `symMatrix_taylor_expansion_isBigO`), $C^1$ counterexample (`erratum_taylor_c1_counterexample`), calculus rules, Lemma `lem_nabla_app` (`symMatrixGrad_exp_trace`, `symMatrixGrad_trace_pow_scalar`, `symMatrixGrad_trace_matrix_pow`), and `symMatrixGrad_zonalPolyOnePart` |
| [`SphereMoments.lean`](Papers/arxiv_2303_10290/SphereMoments.lean) | Spherical polynomial moment identity via polar coordinates and Gaussian MGFs (`sphere_quadForm_pow_integral`), series expansion `binghamNormalizingConst_eq_tsum`, absolute and compact-uniform convergence (`binghamNormalizingConst_series_summable_norm`, `binghamNormalizingConst_tendstoUniformlyOn`), and partial-sum decomposition `binghamNormalizingConst_eq_partial_sum_add_remainder` |
| [`ZonalExpansion.lean`](Papers/arxiv_2303_10290/ZonalExpansion.lean) | Proposition `prop_Ck_series_tail_bound` (`binghamTailRemainder_abs_le`, `binghamTailRemainder_isBigO`) and Corollary `cor_inverse_normaliz_const` (`binghamNormalizingConst_pos_of_large_dim`, `binghamNormalizingConst_inv_sub_bound`, `binghamNormalizingConst_inv_isBigO`) |
| [`GradientTailBounds.lean`](Papers/arxiv_2303_10290/GradientTailBounds.lean) | Termwise gradient norm bounds (`zonalPolyGradOnePart_one_term_frobNorm`, `zonalPolyGradOnePart_frobNorm_le`) and Proposition `prop_termwise_diff` (`binghamGradTailRemainder_summable`, `binghamGradTailRemainder_frobNorm_le`, `binghamGradTailRemainder_isBigO`) |
| [`CovarianceExpansion.lean`](Papers/arxiv_2303_10290/CovarianceExpansion.lean) | Positivity (`binghamNormalizingConst_pos`), probability measure instance (`instIsProbabilityMeasureBinghamMeasure`), antipodal symmetry (`bingham_neg_hasLaw`, `bingham_mean_eq_zero`), integral differentiation (`symMatrixGrad_binghamNormalizingConst`), exact covariance identity via `TauCeti.covMatrix` (`covMatrix_bingham_eq`), termwise differentiation (`symMatrixGrad_binghamNormalizingConst_eq_tsum`, `symMatrixGrad_binghamTailRemainder`), sharp comparison criteria (`normalizingBound_le_gradBound_iff`, `gradBound_le_normalizingBound_iff`), and counterexamples for Sections 3–4 |
| [`MainExpansion.lean`](Papers/arxiv_2303_10290/MainExpansion.lean) | Theorem `th_cov_matrix` (`bingham_cov_asymptotic_expansion`, `bingham_cov_asymptotic_expansion_cases`), explicit `l = 2, m = 3` and trace-zero expansions (`bingham_cov_expansion_l2_m3`, `bingham_cov_expansion_l2_m3_trace_zero`), Section 4 cutoff criterion (`bingham_cutoff_criterion`), non-vacuity witness (`bingham_cov_asymptotic_nonvacuous`), and asymptotic Section 3 counterexample (`erratum_l2_m3_asymptotic_counterexample`) |

## Source Correspondence Summary

- **Section 1–2 (Definitions, Proposition `prop_Ck_series_tail_bound`, Corollary `cor_inverse_normaliz_const`)**: `Defs.lean`, `GeneratingFunctions.lean`, `PochhammerBounds.lean`, `SphereMoments.lean`, `ZonalExpansion.lean`.
- **Section 3 (Gradient operator, Lemma `lem_nabla_app`, Proposition `prop_termwise_diff`, Theorem `th_cov_matrix`, explicit $l=2, m=3$ expansion)**: `MatrixGradient.lean`, `GradientTailBounds.lean`, `CovarianceExpansion.lean`, `MainExpansion.lean`.
- **Section 4 (Comparison criterion and $m$-selection rule)**: `CovarianceExpansion.lean` (`normalizingBound_le_gradBound_iff`, `gradBound_le_normalizingBound_iff`), `MainExpansion.lean` (`bingham_cutoff_criterion`).
- **Appendix A (Lemmas `lem_ak_formula`, `lem_rem_rk_ineq`, and series proofs)**: `GeneratingFunctions.lean`, `PochhammerBounds.lean`, `SphereMoments.lean`, `ZonalExpansion.lean`, `GradientTailBounds.lean`, `CovarianceExpansion.lean`, `MainExpansion.lean`.
