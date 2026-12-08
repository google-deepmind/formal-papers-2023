# Improved Complexity Analysis of the Sinkhorn and Greenkhorn Algorithms for Optimal Transport

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jianzhou Luo, Dingchuan Yang, and Ke Wei, *Improved Complexity Analysis of the Sinkhorn and Greenkhorn Algorithms for Optimal Transport* (`arXiv:2305.14939v2`), built on canonical matrix scaling and Sinkhorn carriers from `TauCeti` and `Mathlib` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record minor discrepancies between the compiled LaTeX source (`paper.tex`, `arXiv:2305.14939v2`) and the mathematically valid statements formalized in `Papers/arxiv_2305_14939/`. Each item is accompanied by a concrete, machine-checked `2 × 2` counterexample in [`Examples.lean`](Papers/arxiv_2305_14939/Examples.lean).

### 1. Column-Scaling Condition in Algorithm 2

- **Source location**: `paper.tex`, line 402 (Algorithm 2, second `for` loop).
- **Source statement**: After forming the row-scaled matrix $\mathbf{P}' \leftarrow \mathbf{X}\mathbf{P}$, Algorithm 2 writes:
  > **if** $(\mathbf{P}^{\mathsf{T}}\boldsymbol{1}_n)_j > \mathbf{b}_j$ **then** $\mathbf{y}_j = \frac{\mathbf{b}_j}{(\mathbf{P}^{\mathsf{T}}\boldsymbol{1}_n)_j}$; **else** $\mathbf{y}_j = 1$.
- **Note**: The column sums in the second loop must be computed on the row-scaled matrix $\mathbf{P}'$, i.e., $(\mathbf{P}'^{\mathsf{T}}\boldsymbol{1}_n)_j > \mathbf{b}_j$ and $\mathbf{y}_j = \mathbf{b}_j / (\mathbf{P}'^{\mathsf{T}}\boldsymbol{1}_n)_j$ (as written in the proof in Appendix A, `paper.tex` line 995, and in Altschuler–Weed–Rigollet 2017, Algorithm 2). Using $\mathbf{P}^{\mathsf{T}}\boldsymbol{1}_n$ can over-shrink columns whose mass already dropped below $\mathbf{b}_j$ during row scaling, making $\Delta_{\mathbf{b}} = \mathbf{b} - \mathbf{P}''^{\mathsf{T}}\boldsymbol{1}_n$ fail to be nonnegative.
- **Counterexample (`Examples.lean`)**: `Papers.arxiv_2305_14939.roundColScale_lit_counterexample` constructs $\mathbf{P} = \begin{pmatrix} 2 & 2 \\ 0 & 0 \end{pmatrix}$ and $\mathbf{a} = \mathbf{b} = (1, 1)^{\mathsf{T}}$, where $(\mathbf{P}^{\mathsf{T}}\boldsymbol{1}_2)_0 = 2 > 1 = \mathbf{b}_0$, whereas $(\mathbf{P}'^{\mathsf{T}}\boldsymbol{1}_2)_0 = 1/2 \le 1 = \mathbf{b}_0$.
- **Formalization**: `roundColScale` and `roundStepTwo` in [`Defs.lean`](Papers/arxiv_2305_14939/Defs.lean) use `colSums (roundStepOne P a) j`, and `roundMatrix_isTransportPlan` in [`RoundingAndCostBounds.lean`](Papers/arxiv_2305_14939/RoundingAndCostBounds.lean) proves $\widehat{\mathbf{P}} \in \mathbf{\Pi}(\mathbf{a}, \mathbf{b})$.

### 2. Iteration Count Bound in Theorem 2.12

- **Source location**: `paper.tex`, lines 637–640 (statement of Theorem 2.12) and lines 676–679 (final inequality in its proof).
- **Source statement**: Theorem 2.12 states that Algorithm 1 outputs $\mathbf{P}_k$ with $\|\mathbf{a} - \mathbf{P}_k\boldsymbol{1}_n\|_1 + \|\mathbf{b} - \mathbf{P}_k^{\mathsf{T}}\boldsymbol{1}_n\|_1 \le \delta$ in **less than** $\lceil \frac{4\|\mathbf{C}\|_\infty}{\gamma\delta} \rceil + 2$ iterations, via the bound $k_0 + \lceil \frac{2\|\mathbf{C}\|_\infty}{\gamma\delta} \rceil = 2 + 2\lceil \frac{2\|\mathbf{C}\|_\infty}{\gamma\delta} \rceil$.
- **Discrepancies**:
  1. **Zero-cost edge case (`‖C‖_∞ = 0`)**: When $\mathbf{C} = \mathbf{0}$, $\lceil 4\|\mathbf{C}\|_\infty / (\gamma\delta) \rceil + 2 = 2$, so strict inequality $k < 2$ requires termination at $k \in \{0, 1\}$. For arbitrary positive initial vectors $\mathbf{u}_0, \mathbf{v}_0 > 0$ (allowed by Algorithm 1 and Corollary 2.9), $\mathbf{P}_0$ and $\mathbf{P}_1$ need not be normalized to total mass $1$, whereas $\mathbf{P}_2$ already has exact marginals $\mathbf{a}$ and $\mathbf{b}$ (error $0 \le \delta$).
  2. **Ceiling-rounding inequality**: The proof implicitly bounds $2 + 2\lceil 2x \rceil \le \lceil 4x \rceil + 2$ for $x = \|\mathbf{C}\|_\infty / (\gamma\delta)$. Whenever $2x$ has fractional part in $(1/2, 1)$, we have $2\lceil 2x \rceil = \lceil 4x \rceil + 1$, so $2 + 2\lceil 2x \rceil = \lceil 4x \rceil + 3$ rather than $\lceil 4x \rceil + 2$.
- **Counterexamples (`Examples.lean`)**:
  - `Papers.arxiv_2305_14939.sinkhorn_zero_cost_strict_lt_counterexample` exhibits $\mathbf{C} = \mathbf{0}$, $\mathbf{a} = \mathbf{b} = (1/2, 1/2)^{\mathsf{T}}$, $\gamma = 1$, $\delta = 1/4$, $\mathbf{u}_0 = (1, 1)^{\mathsf{T}}$, $\mathbf{v}_0 = (1, 3)^{\mathsf{T}}$, where $\lceil 4\|\mathbf{C}\|_\infty / (\gamma\delta) \rceil + 2 = 2$, the marginal errors at $k = 0$ and $k = 1$ are $14$ and $1/2$ (both $> \delta$), and error $0 \le \delta$ is first reached at $k = 2$.
  - `Papers.arxiv_2305_14939.sinkhorn_ceil_gap_witness` verifies that at $x = 11/20$, $2 + 2\lceil 2x \rceil = 6 > 5 = \lceil 4x \rceil + 2$.
- **Formalization**: `sinkhorn_iteration_bound` in [`SinkhornComplexity.lean`](Papers/arxiv_2305_14939/SinkhornComplexity.lean) proves termination at an iterate $k \le 2 + 2\lceil 2\|\mathbf{C}\|_\infty / (\gamma\delta) \rceil \le \lceil 4\|\mathbf{C}\|_\infty / (\gamma\delta) \rceil + 3$ (and at $k = 2$ when $\|\mathbf{C}\|_\infty = 0$), preserving the asymptotic $O(n^2 \|\mathbf{C}\|_\infty^2 \log n / \varepsilon^2)$ complexity in `sinkhorn_eps_complexity`.

### 3. Sign of the Gibbs Kernel Exponent in Lemma 3.1

- **Source location**: `paper.tex`, line 770 (statement of Lemma 3.1).
- **Source statement**: Lemma 3.1 defines $\mathbf{K} \in \mathbb{R}^{n \times n}$ by $\mathbf{K} = \exp(\frac{\mathbf{C}}{\gamma})$.
- **Note**: Throughout the paper (Equation (3), Algorithm 1, Algorithm 3, and the Appendix proof of Lemma 3.1 on line 1044), the Gibbs kernel is $\mathbf{K} = \exp(-\mathbf{C}/\gamma)$ with a negative exponent; writing $+\mathbf{C}/\gamma$ is a typographical sign slip.
- **Counterexample (`Examples.lean`)**: `Papers.arxiv_2305_14939.greenkhorn_positive_exp_counterexample` evaluates $\mathbf{K}_+ = \exp(+\mathbf{C}/\gamma)$ on $\mathbf{a} = \mathbf{b} = (1/2, 1/2)^{\mathsf{T}}$, $\gamma = 1$, $\mathbf{C} = \begin{pmatrix} 0 & 10 \\ 10 & 0 \end{pmatrix}$, showing that the row sums of $\operatorname{diag}(\mathbf{a})\mathbf{K}_+\operatorname{diag}(\mathbf{b})$ exceed $250$, whereas the true Gibbs kernel `gibbsKernel C γ` satisfies $\mathbf{K}_{0,1} = e^{-10} < 1$.
- **Formalization**: `greenkhorn_rounding_cost_bound` in [`RoundingAndCostBounds.lean`](Papers/arxiv_2305_14939/RoundingAndCostBounds.lean) uses `gibbsKernel C γ` with entries $\exp(-\mathbf{C}_{i,j}/\gamma)$.

### 4. Strict Inequality at `‖C‖_∞ = 0` in Theorem 3.8

- **Source location**: `paper.tex`, lines 895–899 (statement of Theorem 3.8).
- **Source statement**: Theorem 3.8 states that Algorithm 3 initialized at $(\mathbf{u}_0, \mathbf{v}_0) = (\mathbf{a}, \mathbf{b})$ outputs $\mathbf{P}_k$ with $\|\mathbf{a} - \mathbf{P}_k\boldsymbol{1}_n\|_1 + \|\mathbf{b} - \mathbf{P}_k^{\mathsf{T}}\boldsymbol{1}_n\|_1 \le \delta$ in **less than** $2\lceil \frac{56 n \|\mathbf{C}\|_\infty}{\gamma\delta} \rceil + 2\lceil \frac{4 n \|\mathbf{C}\|_\infty}{\gamma} \rceil$ iterations.
- **Note**: When $\mathbf{C} = \mathbf{0}$, both ceiling terms vanish, so the right-hand side equals $0$ and there is no natural number $k < 0$. Instead, the initial iterate $k = 0$ already satisfies $\mathbf{P}_0 = \operatorname{diag}(\mathbf{a})\mathbf{1}\mathbf{1}^{\mathsf{T}}\operatorname{diag}(\mathbf{b}) = \mathbf{a}\mathbf{b}^{\mathsf{T}}$, which has exact marginals $\mathbf{a}$ and $\mathbf{b}$ (error $0 \le \delta$).
- **Counterexample (`Examples.lean`)**: `Papers.arxiv_2305_14939.greenkhorn_zero_cost_strict_lt_counterexample` constructs $\mathbf{C} = \mathbf{0}$, $\mathbf{a} = \mathbf{b} = (1/2, 1/2)^{\mathsf{T}}$, $\gamma = 1$, $\delta = 1/4$, verifying that the bound evaluates to $0$ (so no $k < 0$ exists) while `marginalError` at $k = 0$ equals $0$.
- **Formalization**: `greenkhorn_iteration_bound` in [`GreenkhornComplexity.lean`](Papers/arxiv_2305_14939/GreenkhornComplexity.lean) proves explicitly that when $\|\mathbf{C}\|_\infty = 0$ the error at $k = 0$ is $0$, and when $\|\mathbf{C}\|_\infty > 0$ there exists $k < 2\lceil \frac{56 n \|\mathbf{C}\|_\infty}{\gamma\delta} \rceil + 2\lceil \frac{4 n \|\mathbf{C}\|_\infty}{\gamma} \rceil$ with marginal error at most $\delta$.

## Source & Attribution

- **Title**: *Improved Complexity Analysis of the Sinkhorn and Greenkhorn Algorithms for Optimal Transport*
- **Author(s)**: Jianzhou Luo, Dingchuan Yang, Ke Wei
- **Copyright**: Copyright © 2023 Jianzhou Luo, Dingchuan Yang, Ke Wei (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.14939 (`arXiv:2305.14939v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- All mathematical definitions, algorithms, lemmas, remarks, and main complexity theorems in Sections 1–3 and the Appendix of `paper.tex` are formalized inside `namespace Papers.arxiv_2305_14939` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms.
- Four minor slips in `paper.tex` (an unprimed matrix symbol in Algorithm 2, strict `<` instead of `≤` at `‖C‖_∞ = 0` and a ceiling-rounding step in Theorem 2.12, the sign in the Gibbs kernel exponent in Lemma 3.1, and strict `<` at `‖C‖_∞ = 0` in Theorem 3.8) are documented with compiling `2 × 2` counterexamples and amended statements in `## Formalization Notes`.
- Numerical plot remarks (Figures 1–4) report empirical experiments rather than mathematical theorems and are out of scope.

## Module Map

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2305_14939/`](Papers/arxiv_2305_14939/) | Top-level entry point re-exporting all submodules. |
| [`Defs.lean`](Papers/arxiv_2305_14939/Defs.lean) | Probability vectors, transport polytope, Kantorovich optimality, Shannon entropy, primal/dual entropic OT objectives, `(C, γ)`-transforms, KL divergences, `roundMatrix` (Algorithm 2), Sinkhorn (Algorithm 1), and Greenkhorn (Algorithm 3). |
| [`KantorovichAndPinsker.lean`](Papers/arxiv_2305_14939/KantorovichAndPinsker.lean) | Existence of Kantorovich optimal plans, bridge to `TauCeti.Data.Matrix.Scaling.Basic` (`relEntropy`, `relEntropyDual`, `IsDiagonalScaling`), primal/dual entropic optimality, and Pinsker's inequality. |
| [`RoundingAndCostBounds.lean`](Papers/arxiv_2305_14939/RoundingAndCostBounds.lean) | Transport polytope membership and `ℓ₁` error of `roundMatrix` (Lemma 2.1), suboptimality bounds for Sinkhorn (Lemma 2.2, Remark 2.3) and Greenkhorn (Lemma 3.1, Remark 3.2). |
| [`DualTransformsAndEquicontinuity.lean`](Papers/arxiv_2305_14939/DualTransformsAndEquicontinuity.lean) | Partial maximization properties of `(C, γ)`-transforms, discrete equicontinuity oscillation bound `‖C‖_∞` (Lemma 2.6), tightness witness (Remark 2.7), continuous metric-space extension (Remark 2.8), and dual iterate oscillation (Corollary 2.9). |
| [`SinkhornOneStepAndGap.lean`](Papers/arxiv_2305_14939/SinkhornOneStepAndGap.lean) | Unit-sum preservation of Sinkhorn plans, one-step dual ascent bound (Lemma 2.4), and linear dual optimality gap bound `T_k ≤ ‖C‖_∞ err_k` (Lemma 2.10). |
| [`SinkhornComplexity.lean`](Papers/arxiv_2305_14939/SinkhornComplexity.lean) | Comparison with the Dvurechensky–Gasnikov–Kroshnin marginal-lifting bound (Remark 2.11) and `O(n² ‖C‖_∞² log n / ε²)` iteration and arithmetic complexity of vanilla Sinkhorn (Theorem 2.12). |
| [`SinkhornZeroMarginals.lean`](Papers/arxiv_2305_14939/SinkhornZeroMarginals.lean) | Support reduction and `O(n² ‖C‖_∞² log n / ε²)` complexity of vanilla Sinkhorn when `a` and `b` contain zero entries (Remark 2.13). |
| [`GreenkhornOneStep.lean`](Papers/arxiv_2305_14939/GreenkhornOneStep.lean) | Generalized Pinsker inequality for unnormalized vectors, Greenkhorn one-step dual ascent in small- and large-divergence regimes (Lemma 3.3), and `ℓ_∞` dual error monotonicity (Lemma 3.4). |
| [`GreenkhornComplexity.lean`](Papers/arxiv_2305_14939/GreenkhornComplexity.lean) | Existence of a `2 ‖C‖_∞`-bounded dual solution (Lemma 3.5), dual gap bounds `T_k` and `T_0` (Lemmas 3.6–3.7), and `O(n² ‖C‖_∞² log n / ε²)` complexity of vanilla Greenkhorn (Theorem 3.8). |
| [`GreenkhornZeroMarginals.lean`](Papers/arxiv_2305_14939/GreenkhornZeroMarginals.lean) | Support reduction and `O(n² ‖C‖_∞² log n / ε²)` complexity of vanilla Greenkhorn when `a` and `b` contain zero entries (Remark 3.9). |
| [`Examples.lean`](Papers/arxiv_2305_14939/Examples.lean) | Non-vacuity witnesses for the main Sinkhorn and Greenkhorn complexity theorems, tightness witness for Remark 2.7, and concrete `2 × 2` counterexamples for all four items in `## Formalization Notes`. |

## Source-to-Lean Correspondence

| Paper Item (`paper.tex`) | Lean Declaration(s) |
|:--- |:--- |
| Kantorovich OT problem (Eq. (1), L274–281) | `IsTransportPlan`, `IsKantorovichOptimal`, `exists_kantorovichOptimal` |
| Entropic primal & dual problems (Eqs. (2)–(5), L287–368) | `discreteEntropy`, `entropicPrimalObj`, `gibbsKernel`, `entropicDualObj`, `exists_unique_entropicPrimalOptimal`, `exists_entropicDualOptimal` |
| Algorithm 1 (Sinkhorn, L314–335) | `sinkhornUV`, `sinkhornPlanAt`, `sinkhornDualAt`, `sinkhornDualAt_succ_even`, `sinkhornDualAt_succ_odd` |
| Algorithm 2 (`Round`, L390–409) | `roundRowScale`, `roundStepOne`, `roundColScale`, `roundStepTwo`, `roundMatrix` |
| Lemma 2.1 (L421–426) | `roundMatrix_isTransportPlan`, `roundMatrix_l1_error` |
| Lemma 2.2 (Eq. (6), L428–433) | `diagScaling_isMin_entropicPrimalObj`, `diagScaling_rounding_cost_bound_rect`, `sinkhorn_rounding_cost_bound` |
| Remark 2.3 (L434–440) | `sinkhorn_eps_accuracy_params` |
| Lemma 2.4 (L442–447) | `two_mul_klDivVec_ge_sq_l1NormVec`, `sinkhornPlanAt_total_sum_eq_one`, `sinkhorn_dual_one_step_improve` |
| Definition 2.5 (L451–460) | `cTransform`, `cBarTransform`, `entropicDualObj_le_cTransform`, `entropicDualObj_le_cBarTransform` |
| Lemma 2.6 (L478–485) | `cTransform_oscillation_le`, `cBarTransform_oscillation_le` |
| Remark 2.7 (L505–513) | `cTransform_oscillation_tight`, `cTransform_oscillation_tight_witness` |
| Remark 2.8 (continuous KL-regularized OT, including Eq. (8), L514–551) | `continuousCTransform`, `continuousCTransform_apply`, `continuousCTransform_isMax`, `continuousCTransform_modulus_of_compact`, `continuous_kl_dual_eq_entropicDualObj` |
| Corollary 2.9 (L555–566) | `sinkhorn_dual_oscillation_le`, `optimal_dual_oscillation_le` |
| Lemma 2.10 (L569–576) | `entropicDualObj_sub_le_linear`, `sinkhorn_dual_gap_le` |
| Remark 2.11 (L609–633) | `lifted_marginals_bounds` |
| Theorem 2.12 (L636–642) | `sinkhorn_iteration_bound`, `sinkhorn_eps_complexity_rect`, `sinkhorn_eps_complexity` |
| Remark 2.13 (L683–692) | `sinkhorn_zero_marginal_reduction`, `sinkhorn_zero_marginal_kantorovich_iff`, `roundMatrix_zero_support_eq`, `sinkhorn_zero_marginal_complexity` |
| Algorithm 3 (Greenkhorn, L708–730) | `greenkhornRowIdx`, `greenkhornColIdx`, `greenkhornStep`, `greenkhornUV`, `greenkhornPlanAt`, `greenkhornDualAt` |
| Lemma 3.1 (L769–774) | `greenkhorn_rounding_cost_bound` |
| Remark 3.2 (L777–783) | `greenkhorn_eps_accuracy_params` |
| Lemma 3.3 (L785–794) | `generalized_pinsker_scalarKL`, `greenkhorn_dual_one_step_improve_le_one`, `greenkhorn_dual_one_step_improve_gt_one` |
| Lemma 3.4 (L797–802) | `greenkhorn_linfty_nonincreasing` |
| Lemma 3.5 (L807–812) | `exists_bounded_optimal_dual` |
| Lemma 3.6 (L853–858) | `greenkhorn_dual_gap_le` |
| Lemma 3.7 (L872–877) | `greenkhorn_initial_dual_gap_le` |
| Theorem 3.8 (L894–903) | `greenkhornSeq_iteration_bound`, `greenkhorn_iteration_bound`, `greenkhorn_eps_complexity` |
| Remark 3.9 (L940–942) | `greenkhorn_zero_marginal_reduction`, `greenkhorn_zero_marginal_complexity` |
