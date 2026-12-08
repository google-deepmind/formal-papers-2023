# Lean 4 Formalization of `arXiv:2310.10807v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Antônio H. Ribeiro, Dave Zachariah, Francis Bach, and Thomas B. Schön,
*Regularization properties of adversarially-trained linear regression* (`arXiv:2310.10807v1`).

## Formalization Notes

This document records statement discrepancies identified between the compiled LaTeX source of
Antônio H. Ribeiro, Dave Zachariah, Francis Bach, and Thomas B. Schön, *Regularization properties
of adversarially-trained linear regression*, `arXiv:2310.10807v1` (`main.tex`),
and the sharp statements verified in Lean 4 under standard Lean axioms. Every concrete
counterexample and amended identity below is formalized in
`Papers/arxiv_2310_10807/Errata.lean`.

### Verified Statement Discrepancies

### 1. Non-uniqueness of dual solutions and boundary cases in `thm:dual-minnormsol` (`main.tex:222-230`, `arXiv:2310.10807v1`)

- **Source statement**: Assumes $X \in \mathbb{R}^{n \times p}$ has full row rank, refers to *"the solution $\hat{\alpha}$ of the dual problem $\max_{\|\alpha^\top X\| \le 1} \alpha^\top y$"*, defines $\bar{\delta} = (n \|\hat{\alpha}\|_\infty)^{-1}$ (`eq:delta`), and asserts that the minimum $\|\cdot\|_*$-norm interpolator minimizes $R^{\mathrm{adv}}(\beta; \delta, \|\cdot\|)$ if and only if $\delta \in (0, \bar{\delta}]$.
- **Discrepancy 1 (non-uniqueness of dual maximizers)**: Even when $X$ has full row rank and $y \neq 0$, optimal dual solutions need not be unique, and distinct dual maximizers can have different $\ell^\infty$ norms and therefore yield different thresholds $(n \|\alpha\|_\infty)^{-1}$.
  - **Counterexample**: `Papers.arxiv_2310_10807.dual_minnormsol_nonunique_counterexample` constructs $X = \begin{bmatrix} 1 & 0 & 1 \\ 0 & 1 & 1 \end{bmatrix} \in \mathbb{R}^{2 \times 3}$, $y = [1, 1]^\top$, and $\nu = \|\cdot\|_\infty$. Here $\alpha_1 = [1, 0]^\top$ and $\alpha_{\min} = [1/2, 1/2]^\top$ both solve the dual problem, giving $(2\|\alpha_1\|_\infty)^{-1} = 1/2$ versus $(2\|\alpha_{\min}\|_\infty)^{-1} = 1$, while $\hat{\beta} = [0, 0, 1]^\top$ still minimizes $R^{\mathrm{adv}}$ at $\delta = 1$.
  - **Formalization**: Using any $\ell^\infty$-minimal dual solution $\alpha_{\min}$ (`exists_min_lInfCoord_dualSol`), the threshold equivalence holds sharply (`isMinOn_advRisk_minNormInterpolator_iff`, `isMinOn_advRisk_minNormInterpolator_iff_of_rank_eq`).
- **Discrepancy 2 (`y = 0` and `δ = 0` edge cases)**: When $\delta = 0$, every interpolator minimizes $R^{\mathrm{adv}}(\cdot; 0, \nu)$ (`isMinOn_advRisk_of_delta_zero`), so $\delta = 0$ is excluded from $(0, \bar{\delta}]$ only artificially; when $y = 0$, $\hat{\beta} = 0$ and $\hat{\alpha} = 0$ satisfy $\|\hat{\alpha}\|_\infty = 0$ while $\hat{\beta} = 0$ minimizes $R^{\mathrm{adv}}(\cdot; \delta, \nu)$ for all $\delta \ge 0$ (`dual_minnormsol_y_zero_edge_case`, `isMinOn_advRisk_of_y_zero`).
- **Formalization**: Formalize the $\delta > 0$ threshold equivalence assuming $y \neq 0$, together with explicit statements for $\delta = 0$ and $y = 0$.

### 2. Projector dual constraint and rank assumption in `thm:dual-minnormsol-linmap` (`main.tex:743-753`, `arXiv:2310.10807v1`)

- **Source statement**: Assumes $\operatorname{rank}(X S^\top) = n$ and writes $\bar{\delta} = (n \|\hat{\alpha}\|_\infty)^{-1}$ where $\hat{\alpha}$ solves $\max_{\|\alpha^\top X P\| \le 1} \alpha^\top y$ with $P = S^\top (S S^\top)^{-1} S$.
- **Discrepancy 1 (rank of $S$ and invertibility of $S S^\top$)**: Full row rank of $X S^\top$ does not imply $S$ has full row rank or that $S S^\top$ is invertible (`Papers.arxiv_2310_10807.linMap_fullRowRank_not_S_fullRowRank`).
- **Discrepancy 2 (Euclidean projector $P$ with non-Euclidean norms)**: Even when $\operatorname{rank}(X S^\top) = n$, $\det(S S^\top) \neq 0$, and $y \neq 0$, the constraint $\|\alpha^\top X P\| \le 1$ agrees with the true Fenchel dual constraint $\sup_{\beta : \|S^\top \beta\|_* \le 1} |\alpha^\top X S^\top \beta| \le 1$ when $\|\cdot\| = \|\cdot\|_2$ (`linMapDualConstraint_l2_iff`), **but does not agree in general**, e.g., for $\ell^\infty$ perturbations (`ν = lInfCoord`).
  - **Counterexample**: `Papers.arxiv_2310_10807.dual_minnormsol_linmap_projector_counterexample` takes $S = [2, 1] \in \mathbb{R}^{1 \times 2}$, $X = [1, 0] \in \mathbb{R}^{1 \times 2}$, $y = [1]$, and $\nu = \|\cdot\|_\infty$. Both $X S^\top = [2]$ and $S S^\top = [5]$ are invertible, yet the $X P$-dual problem gives threshold $4/5$ whereas the true dual problem gives $2/3$, and at $\delta = 3/4 \in (2/3, 4/5]$ the minimum-norm interpolator $\hat{\beta} = [1/2]$ is strictly worse than $0$ under $R^{\mathrm{adv}}_S$.
- **Formalization**: Define `IsMinNormLinMapDualSol` directly via the variational dual constraint (characterized by `linMapDualConstraint_iff_exists`), prove the sharp general threshold theorem (`isMinOn_advRiskLinMap_minNormInterpolator_iff`), and prove the $P = S^\top (S S^\top)^{-1} S$ specialization specifically for $\nu = \|\cdot\|_2$ under $\det(S S^\top) \neq 0$ (`isMinOn_advRiskLinMap_l2_minNormInterpolator_iff`).

### 3. Boundary equality in `thm:proxy-paramshriking3` (`main.tex:320-324, 831-834`, `arXiv:2310.10807v1`)

- **Source statement**: Assumes $y \ge 0$, $X^\top \mathbf{1} = 0$, and $\|\hat{\beta}\|_* \le \min_i \frac{|y_i|}{\|x_i\|}$, asserting that $\hat{\beta}$ also minimizes $\frac{1}{n}\sum_{i=1}^n |y_i - x_i^\top \beta|^2 + (\delta \|\beta\|_* + \frac{1}{n}\|y\|_1)^2$.
- **Note**: At boundary equality $\|\hat{\beta}\|_* = \min_i |y_i| / \|x_i\|$, an active residual $y_i - x_i^\top \hat{\beta} = 0$ can occur. Because $\partial |0| = [-1, 1]$, the adversarial risk KKT condition permits subgradient weights strictly smaller than $1$, so $\hat{\beta}$ need not satisfy the subgradient condition of the proxy problem (whose proof in `thm:proxy-paramshriking`, `main.tex:807`, explicitly requires $y_i \neq x_i^\top \hat{\beta}$ for all $i$). Note also that `main.tex:832` shifts to $y > 0$ inside the proof.
  - **Counterexample**: `Papers.arxiv_2310_10807.proxy_paramshriking3_boundary_counterexample` exhibits $X = [1; 2; -3] \in \mathbb{R}^{3 \times 1}$, $y = [1, 99, 3]^\top$, $\delta = 13/8$, and $\hat{\beta} = [1]$ where $y > 0$, $\|x_i\|_\infty \neq 0$, $X^\top \mathbf{1} = 0$, and $\|\hat{\beta}\|_1 = 1 = \min_i |y_i|/\|x_i\|_\infty$, yet $\hat{\beta}$ minimizes $R^{\mathrm{adv}}$ and fails to minimize `proxyAdvRisk`.
- **Formalization**: Require strict inequality $|x_i^\top \hat{\beta}| < y_i$ (`isMinOn_proxyAdvRisk_ones_of_abs_dotProduct_lt`) or $\nu(x_i)\|\hat{\beta}\|_* < y_i$ (`isMinOn_proxyAdvRisk_ones_of_isMinOn_advRisk`) alongside $y_i > 0$.

### 4. Missing `1 / √n` penalty scaling in `thm:robust_sqrtlasso` (`main.tex:409-419`, `arXiv:2310.10807v1`)

- **Source statement**: Defines $R^{\sqrt{\mathrm{lasso}}}(\beta, \lambda) = \sqrt{\frac{1}{n}\sum_{i=1}^n |y_i - x_i^\top \beta|^2} + \lambda \|\beta\|_1$ (`eq:square-root-lasso`, `main.tex:200, 420`) and states in `thm:robust_sqrtlasso` (`main.tex:418`) that $\arg\min_\beta R^{\mathrm{robust}}(\beta; \mathcal{C}_{2, \delta}) = \arg\min_\beta R^{\sqrt{\mathrm{lasso}}}(\beta, \delta)$.
- **Note**: For column-bounded disturbances $\mathcal{C}_{2, \delta}$, the worst-case robust objective equals $\|y - X\beta\|_2 + \delta \|\beta\|_1$ (`robustRisk_colDisturbanceSet_eq`), which differs from $R^{\sqrt{\mathrm{lasso}}}(\beta, \lambda)$ by a factor of $\sqrt{n}$ on the residual term (the cited theorem in Xu–Caramanis–Mannor, 2008 uses the unnormalized $\ell^2$ norm $\|y - X\beta\|_2$). Consequently, the penalized minimizer matches $R^{\sqrt{\mathrm{lasso}}}(\beta, \delta / \sqrt{n})$ rather than $R^{\sqrt{\mathrm{lasso}}}(\beta, \delta)$ whenever $n > 1$.
  - **Counterexample**: `Papers.arxiv_2310_10807.robust_sqrtlasso_unscaled_counterexample` uses $X = [1; 1] \in \mathbb{R}^{2 \times 1}$, $y = [1, 1]^\top$, and $\delta = 6/5 \in (1, \sqrt{2})$: $\hat{\beta} = [1]$ minimizes $R^{\mathrm{robust}}(\cdot; \mathcal{C}_{2, 6/5})$ and $R^{\sqrt{\mathrm{lasso}}}(\cdot, (6/5)/\sqrt{2})$, whereas $R^{\sqrt{\mathrm{lasso}}}(\cdot, 6/5)$ is uniquely minimized at $0$.
- **Formalization**: Formalize the exact identity $R^{\mathrm{robust}}(\beta; \mathcal{C}_{2, \delta}) = \sqrt{n}\, R^{\sqrt{\mathrm{lasso}}}(\beta, \delta / \sqrt{n})$ (`robustRisk_colDisturbanceSet_eq_sqrtLassoRisk`) and minimizer equivalence (`isMinOn_robustRisk_colDisturbanceSet_iff`).

### 5. Appendix C.3 dimensionality reduction / adversarial PCA (`main.tex:551, 1254-1271`, `arXiv:2310.10807v1`)

- **Discrepancy 1 (sign of projection matrix)**: `main.tex:551, 1258, 1264, 1267, 1270` write $\|x_i + P_d P_d^\top x_i\|_2^2$ and $\|(I + p_d p_d^\top)(\tilde{x} + \Delta x)\|_2^2$ with a `+` sign rather than the orthogonal-projection residual `x - P Pᵀ x` (and in `main.tex:1256` swap $P$ and $P^\top$ in $z = P x$, $\hat{x} = P^\top z$ relative to `main.tex:1258, 1260`; `main.tex:1264` also omits the transpose in $P_{(d-1)}^\top p_d = 0$). For $P^\top P = I$, $\|x - P P^\top x\|_2^2 = \|x\|_2^2 - \|P^\top x\|_2^2$ (`l2Coord_sub_proj_sq`, `l2Coord_sub_dot_smul_sq`), whereas $\|x + P P^\top x\|_2^2 = \|x\|_2^2 + 3\|P^\top x\|_2^2$ (`l2Coord_add_proj_sq`, `l2Coord_add_dot_smul_sq`), which reverses variance ordering and is always nonnegative.
- **Discrepancy 2 (concavity vs. convexity)**: `main.tex:1266` applies `thm:rewriting-adv-error` to $L(z) = -z^2$, which is strictly concave rather than convex (`not_convexOn_neg_sq`).
- **Discrepancy 3 (missing $\max(0, \cdot)$ truncation)**: Even for the adversarial maximization of $-((\tilde{x} + \Delta x)^\top p_d)^2$, once $\delta \|p_d\|_* \ge |\tilde{x}^\top p_d|$ an admissible perturbation sets $(\tilde{x} + \Delta x)^\top p_d = 0$, capping the supremum at $0$ rather than $-(|\tilde{x}^\top p_d| - \delta \|p_d\|_*)^2$.
  - **Counterexample**: `Papers.arxiv_2310_10807.pca_plus_sign_and_formula_counterexample` refutes the `+`-sign variance ordering, the literal $\|(I + p p^\top)(x + \Delta x)\|_2^2$ supremum, and the untruncated negative-square formula.
- **Formalization**: Formalize the sharp truncated supremum $\max_{\|\Delta x\| \le \delta} -((\tilde{x} + \Delta x)^\top \beta)^2 = -(\max(0, |\tilde{x}^\top \beta| - \delta \|\beta\|_*))^2$ in normed spaces and coordinate spaces (`rewriting_neg_sq_adv_error`, `isGreatest_neg_sq_adv_error_coord`, `rewriting_neg_sq_adv_error_coord`, `rewriting_neg_sq_adv_error_l2`).

### Minor Notation and Presentation Notes

- `main.tex:329` (`eq:lagrangian_form`): omits the exponent `^2` in $\frac{1}{n}\sum_{i=1}^n (y_i - x_i^\top \beta)$; the square appears in the surrounding displays at `main.tex:332, 334` and is included in `isMinOn_lassoRisk_iff_isMinOn_proxyAdvRisk`.
- `main.tex:335`: writes $\Delta \ge \frac{1}{n}\|y\|_1$ where the constraint at `main.tex:334` is $(\delta\|\beta\|_1 + \frac{1}{n}\|y\|_1)^2 \le \Delta$, corresponding to $\Delta \ge (\frac{1}{n}\|y\|_1)^2$ (`proxyConstraint_eq_ball`).
- `main.tex:454`: the informal $\lesssim$ display $\frac{1}{n}\|X(\hat{\beta} - \beta^*)\|_2^2 \lesssim M \sigma \sqrt{\frac{\log p}{n}}$ omits the $\|\beta^*\|_1$ factor present in `thm:pred-error-slowrate-lasso` (`main.tex:444`).
- `main.tex:699-700` (`sec:bounds_on_bardelta`): $\sigma_n(X)$ denotes the smallest singular value (with $n$ rows), matching `(Xᵀ).minSingularValue` in Lean; under `X.rank = Fintype.card m`, the upper bound holds both with $\sqrt{n}\,\sigma_1(X)$ and $\sqrt{p}\,\sigma_1(X)$ (`dualSol_inv_lInf_singularValue_bounds_linf`, `dualSol_inv_lInf_singularValue_bounds_l2`).
- `main.tex:796` (proof of `thm:zero-solution`): writes $z = X^\top y / (\delta \|y\|_1)$ without a minus sign; the intended dual subgradient vector is $z = -X^\top y / (\delta \|y\|_1)$ (`isMinOn_advRisk_zero_iff`). Similarly, `thm:zero-solution` (`main.tex:300`) implicitly assumes $y \neq 0$ when writing $\|X^\top y\| / \|y\|_1$; the non-fractional equivalence $\delta \|y\|_1 \ge \|X^\top y\|$ holds unconditionally (`isMinOn_advRisk_zero_iff`).
- `main.tex:1032` (proof of `thm:techincal-ineq`): writes *"for $b, c \ge 0$"*, although `thm:techincal-ineq` (`main.tex:1006`) and its application (`main.tex:981-986, 1011`) allow negative $c$ (only $y^2 \le by + c$ is needed, which automatically implies $b^2 + 4c \ge 0$; `zero_le_sq_add_four_mul`, `sq_le_sq_add_two_mul_of_sq_le_mul_add`).
- `main.tex:1063` (`sec:high-dimensional-analysis`): the one-sided concentration lower bound on $n^{-1}\|\varepsilon\|_1$ holds with probability at least $1 - \gamma$ (`highDim_empirical_l1_noise_probReal`), tightening the $1 - 2\gamma$ bound written in the text and giving a combined event probability of at least $1 - 3\gamma$ (`highDim_pivotal_cond_probReal`).

## Source & Attribution

- **Title**: *Regularization properties of adversarially-trained linear regression*
- **Author(s)**: Antônio H. Ribeiro, Dave Zachariah, Francis Bach, Thomas B. Schön
- **Copyright**: Copyright © 2023 Antônio H. Ribeiro, Dave Zachariah, Francis Bach, Thomas B. Schön (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.10807 (`arXiv:2310.10807v1`); arXiv stat.ML (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Pinned source**: `arXiv:2310.10807v1` (`main.tex`).
- **Mathematical scope & repairs**: All mathematical definitions, propositions, lemmas, theorems, and analytical derivations across Sections 1–6 and Appendices A–C are formalized. Five source statement discrepancies (`thm:dual-minnormsol`, `thm:dual-minnormsol-linmap`, `thm:proxy-paramshriking3`, `thm:robust_sqrtlasso`, and Appendix C.3 dimensionality reduction) are formalized both in their sharp amended forms and via explicit counterexamples in [Errata.lean](Papers/arxiv_2310_10807/Errata.lean); see [Formalization Notes](#formalization-notes).
- **Empirical sections**: Numerical experiments and dataset plots generated with CVXPY in Section 5 (`sec:examples`) and Appendix E (`sec:examples-appendix`) are non-theorem experimental illustrations and are not replicated as solver runs; the underlying mathematical analysis of the $n = 1$ abrupt transition (`sec:transition`, Figure 4) is formalized in full in `n_one_abrupt_transition`.

## Module Map

- [Papers/arxiv_2310_10807/](Papers/arxiv_2310_10807/): root export module for `Papers.arxiv_2310_10807`.
- [Defs.lean](Papers/arxiv_2310_10807/Defs.lean): empirical adversarial risks (`advRisk`, `advRiskLinMap`, `proxyAdvRisk`), shrinkage/robust risks (`lassoRisk`, `ridgeRisk`, `sqrtLassoRisk`, `robustRisk`, `rowDisturbanceSet`, `colDisturbanceSet`), minimum-norm interpolator and dual predicates (`IsMinNormInterpolator`, `IsMinNormDualSol`, `IsMinNormLinMapInterpolator`, `IsMinNormLinMapDualSol`), and population risks (`popRisk`, `popAdvRisk`).
- [GeneralLoss.lean](Papers/arxiv_2310_10807/GeneralLoss.lean): general convex-loss rewriting in normed spaces and coordinate spaces (`thm:rewriting-adv-error`), regression/classification specializations, closed-form empirical and population squared-error adversarial risks (`thm:advtraining-closeform`), linear-map rewriting (`thm:rewriting-adv-error-linmap`, `thm:advtraining-closeform-proj-linmap`), and finite-dimensional/Banach witnesses.
- [Interpolators.lean](Papers/arxiv_2310_10807/Interpolators.lean): minimum-norm strong duality and KKT conditions (`thm:dual-equivalence`), repaired adversarial-radius interpolation thresholds (`thm:dual-minnormsol`, `thm:dual-minnormsol-linmap`), robustness gap bounds (`thm:robustness-gap-ratio`, `thm:robustness-gap-ratio-l2-linf`), Rayleigh and singular-value bounds on the threshold (`sec:bounds_on_bardelta`), and `Fin 2 × Fin 3` witnesses.
- [Regularization.lean](Papers/arxiv_2310_10807/Regularization.lean): zero-solution characterization (`thm:zero-solution`), proxy parameter-shrinking equivalences (`thm:proxy-paramshriking`, repaired `thm:proxy-paramshriking3`), Lasso/ridge/constrained-MSE Lagrangian equivalences (`eq:lagrangian_form`), symmetric zero-mean covariate SLLN asymptotic, `n = 1` abrupt transition (`sec:transition`), and `Fin 3` witness.
- [SparseRecovery.lean](Papers/arxiv_2310_10807/SparseRecovery.lean): row-bounded and repaired $1/\sqrt{n}$-scaled column-bounded robust regression equivalences (`thm:robust_training_advtrain`, `thm:robust_sqrtlasso`), quadratic technical inequality (`thm:techincal-ineq`), slow-rate prediction bounds (`thm:pred-error-slowrate`, `thm:pred-error-slowrate-lasso`), threshold separation under large noise, high-dimensional Gaussian pivotal bounds (`sec:high-dimensional-analysis`), and `Fin 2` / `Fin 16` standard-normal witnesses.
- [Errata.lean](Papers/arxiv_2310_10807/Errata.lean): concrete counterexamples for `thm:dual-minnormsol`, `thm:dual-minnormsol-linmap`, `thm:proxy-paramshriking3`, and `thm:robust_sqrtlasso`, together with the repaired Appendix C.3 projection identities, negative-square adversarial rewriting theorems, non-convexity proof, and counterexample.

### Shared Library Prerequisites (`PaperLib`)

- `PaperLib.Analysis.NormedSpace.CoordinateDualNorm`: coordinate $\ell^1 / \ell^2 / \ell^\infty$ norms, dual norm `Seminorm.coordDual`, ball compactness, attainment, biduality, explicit coordinate duals, and dual subgradient `Seminorm.dualSubgrad`.
- `PaperLib.Probability.Concentration.FoldedGaussian`: sub-Gaussian MGF of centered folded Gaussians and non-asymptotic empirical $\ell^1$-norm concentration for i.i.d. centered Gaussians.
- Existing shared modules reused: `PaperLib.Probability.Concentration.GaussianLinearForm`, `PaperLib.Analysis.Matrix.SingularSubspacePerturbation`, `PaperLib.NumericalAnalysis.LinearAlgebra.RandomizedSketching`, and `TauCeti.Analysis.InnerProductSpace.SingularValues`.

## Source Correspondence

| Source label (`main.tex`) | Lean declaration(s) | Notes |
|:--- |:--- |:--- |
| `thm:advtraining-closeform` (`128-135`) | `advtraining_closeform`, `advRisk_nonneg`, `convexOn_advRisk` | `GeneralLoss.lean` |
| `thm:dual-minnormsol` (`222-230`) | `exists_min_lInfCoord_dualSol`, `isMinOn_advRisk_minNormInterpolator_iff`, `isMinOn_advRisk_minNormInterpolator_iff_mem_Ioc`, `isMinOn_advRisk_minNormInterpolator_iff_of_rank_eq`, `isMinOn_advRisk_of_delta_zero`, `isMinOn_advRisk_of_y_zero` | Repaired for $\ell^\infty$-minimal $\alpha_{\min}$ and edge cases (`## Formalization Notes`) |
| `thm:robustness-gap-ratio` (`270-277`) | `popAdvRisk_bounds`, `robustness_gap_ratio`, `robustness_gap_ratio_of_minNorm`, `exists_minNormInterpolator_robustness_gap_ratio` | `Interpolators.lean` |
| `thm:zero-solution` (`298-301`, `785-799`) | `isMinOn_advRisk_zero_iff`, `isMinOn_advRisk_zero_iff_div`, `isMinOn_advRisk_zero_of_eq_zero` | `Regularization.lean` |
| `thm:proxy-paramshriking3` (`320-324`, `831-834`) | `isMinOn_proxyAdvRisk_ones_of_abs_dotProduct_lt`, `isMinOn_proxyAdvRisk_ones_of_isMinOn_advRisk` | Repaired with strict inequality (`## Formalization Notes`) |
| `eq:lagrangian_form` (`327-341`, `846-848`) | `isMinOn_proxyAdvRisk_iff_normPenalized`, `isMinOn_lassoRisk_iff_isMinOn_proxyAdvRisk`, `isMinOn_ridgeRisk_of_isMinOn_proxyAdvRisk`, `isMinOn_mse_normBall_of_isMinOn_proxyAdvRisk`, `integral_smul_eq_zero_of_symm`, `ae_tendsto_inv_sum_smul_of_symm_iid` | `Regularization.lean` |
| `sec:transition` (`344-379`) | `n_one_advRisk_proj_le`, `n_one_abrupt_transition` | Exact characterization across $\delta = 0$, $(0,1)$, $1$, $(1,\infty)$ |
| `thm:robust_training_advtrain` (`393-404`, `895-905`) | `robustRisk_rowDisturbanceSet_eq`, `isMinOn_robustRisk_rowDisturbanceSet_iff` | `SparseRecovery.lean` |
| `thm:robust_sqrtlasso` (`409-419`) | `robustRisk_colDisturbanceSet_eq`, `robustRisk_colDisturbanceSet_eq_sqrtLassoRisk`, `isMinOn_robustRisk_colDisturbanceSet_iff` | Repaired with $\delta / \sqrt{n}$ scaling (`## Formalization Notes`) |
| `thm:pred-error-slowrate` (`428-435`, `906-1027`) | `l1Coord_le_eight_mul_of_isMinOn_advRisk`, `pred_error_slowrate_adv`, `pred_error_slowrate_adv_strict` | `SparseRecovery.lean` |
| `thm:pred-error-slowrate-lasso` (`439-446`) | `pred_error_slowrate_lasso`, `pred_error_slowrate_lasso_strict` | `SparseRecovery.lean` |
| Remark on $\bar{\delta}$ and $\delta^*$ (`459-461`) | `deltaBar_lt_deltaStar_of_large_noise`, `exists_isMinOn_advRisk_lInf` | `SparseRecovery.lean` |
| `thm:rewriting-adv-error` (`537-556`, `1222-1237`) | `rewriting_adv_error`, `rewriting_adv_error_attained`, `isGreatest_rewriting_adv_error_coord`, `rewriting_adv_error_coord`, regression/classification corollaries | `GeneralLoss.lean` |
| `thm:dual-equivalence` (`617-629`) | `exists_mulVec_eq_of_rank_eq`, `weak_duality_minNorm`, `exists_minNormInterpolator_and_dualSol`, `dual_minNorm_sInf_eq_sSup`, `isMinNormInterpolator_and_dualSol_iff_mem_dualSubgrad` | `Interpolators.lean` |
| `thm:robustness-gap-ratio-l2-linf` (`659-676`) | `robustness_gap_ratio_l2_linf` | `Interpolators.lean` |
| `sec:bounds_on_bardelta` (`678-722`) | `dualSol_inv_lInf_bounds`, `dualSol_inv_lInf_bounds_lInfCoord`, `dualSol_inv_lInf_singularValue_bounds_linf`, `dualSol_inv_lInf_singularValue_bounds_l2`, `deltaBar_mul_minNorm_le`, `minNorm_le_true_plus_noise` | `Interpolators.lean` |
| `thm:advtraining-closeform-proj-linmap` (`734-741`) | `advtraining_closeform_proj_linmap`, `advRiskLinMap_nonneg`, `convexOn_advRiskLinMap` | `GeneralLoss.lean` |
| `thm:dual-minnormsol-linmap` (`743-753`) | `linMapDualConstraint_iff_exists`, `linMapDualConstraint_l2_iff`, `exists_minNormLinMapInterpolator_and_dualSol`, `exists_min_lInfCoord_linMapDualSol`, `isMinOn_advRiskLinMap_minNormInterpolator_iff`, `isMinOn_advRiskLinMap_l2_minNormInterpolator_iff` | Repaired variational constraint + $\ell^2$ projector case (`## Formalization Notes`) |
| `thm:proxy-paramshriking` (`805-827`) | `dotProduct_sign_residual_eq_l1Coord`, `convexOn_proxyAdvRisk`, `isMinOn_proxyAdvRisk_of_isMinOn_advRisk` | `Regularization.lean` |
| `thm:techincal-ineq` (`1004-1037`) | `zero_le_sq_add_four_mul`, `sq_le_sq_add_two_mul_of_sq_le_mul_add` | Holds unconditionally without $b, c \ge 0$ (`SparseRecovery.lean`) |
| `sec:high-dimensional-analysis` (`1039-1066`) | `highDim_lInf_X_transpose_noise_probReal`, `highDim_empirical_l1_noise_probReal`, `highDim_pivotal_cond_probReal`, `highDim_pivotal_adv_slowrate_probReal` | `SparseRecovery.lean` |
| `thm:rewriting-adv-error-linmap` (`1243-1251`) | `isGreatest_rewriting_adv_error_linmap`, `rewriting_adv_error_linmap` | `GeneralLoss.lean` |
| Appendix C.3 (`1254-1271`) | `l2Coord_sub_proj_sq`, `l2Coord_add_proj_sq`, `l2Coord_sub_dot_smul_sq`, `l2Coord_add_dot_smul_sq`, `rewriting_neg_sq_adv_error`, `isGreatest_neg_sq_adv_error_coord`, `rewriting_neg_sq_adv_error_coord`, `rewriting_neg_sq_adv_error_l2`, `not_convexOn_neg_sq`, `pca_plus_sign_and_formula_counterexample` | Amended sign, concavity, and $\max(0,\cdot)$ truncation (`## Formalization Notes`) |
