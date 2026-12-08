# High Probability Convergence of Stochastic Gradient Methods (`arXiv:2302.14843`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *High Probability Convergence of Stochastic Gradient Methods* (`arXiv:2302.14843v1`, submitted 2023-02-28) by Zijian Liu, Ta Duy Nguyen, Thien H. Nguyen, Alina Ene, and Huy L. Nguyen.

## Source & Attribution

- **Title**: *High Probability Convergence of Stochastic Gradient Methods*
- **Author(s)**: Zijian Liu, Ta Duy Nguyen, Thien H. Nguyen, Alina Ene, Huy L. Nguyen
- **Copyright**: Copyright © 2023 Zijian Liu, Ta Duy Nguyen, Thien H. Nguyen, Alina Ene, Huy L. Nguyen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.14843 (`arXiv:2302.14843v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All 40 compiled definitions, algorithms, intermediate lemmas, propositions, theorems, and corollaries (`1` definition, `5` algorithms, `19` lemmas, `8` theorems, `7` corollaries, plus the inline Bregman divergence, Equation (1), and smoothness bounds) in `arXiv:2302.14843v1` are formalized inside `namespace Papers.arxiv_2302_14843` **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry` and zero external axioms. Every main convergence theorem is also paired with a concrete non-vacuity theorem instantiating all hypotheses simultaneously on a non-trivial Rademacher product filtration (`rademacherProdMeasure T`) and non-constant objective.

Four local statement discrepancies in the AdaGrad-Norm and coordinate-wise AdaGrad appendix lemmas (Lemma D.5, Lemma D.6, Lemma D.1, and Lemma E.3) are formally refuted by explicit standard-Lean-axioms counterexamples under all standing and local paper hypotheses and repaired in `AdaGradNormConvergence.lean` and `AdaGradCoordConvergence.lean` so that all downstream results (Theorem 4.5 and Theorem 4.6) hold unconditionally with explicit polylogarithmic constants. See [Formalization Notes](#formalization-notes) for full details.

## Shared Upstream Carriers Reused

- **Sub-Gaussian vectors**: `ProbabilityTheory.HasNormSubgaussian` (`PaperLib.Probability.NormSubgaussianVector.Basic`), bridged via `isSubgaussian_iff_hasNormSubgaussian` and `isSubgaussian_norm_iff_hasNormSubgaussian`.
- **Ville maximal inequality**: `MeasureTheory.Supermartingale.measureReal_exists_one_div_le_le` (`PaperLib.Statistics.Sequential.Ville`), used for uniform-in-time prefix error bounds.
- **Bregman divergence & mirror maps**: `bregmanDivergence` and `le_add_fderiv_add_div_two` (`PaperLib.Analysis.FormalizedPaper.BregmanDivergence`), alongside `Optimization.bregmanProxObj`, `Optimization.bregman_prox_mirror_step_le`, `Optimization.bregman_three_point_prox_le`, `Optimization.bregmanDivergence_ge_half_mul_norm_sq`, `Optimization.bregmanProx_eq_of_isMinOn`, `Optimization.bregmanProx_zero`, `Optimization.isMinOn_bregmanProxObj_half_norm_sq_iff`, `Optimization.strongConvexOn_half_norm_sq`, and `convexOn_iff_tangent_le_of_hasFDerivWithinAt` (`PaperLib.Optimization.FirstOrder.BregmanProximal`).
- **Adaptive AdaGrad partial sums**: `Optimization.sum_range_div_add_partialSum_le_log` and `Optimization.sum_inv_succ_le_log` (`PaperLib.Optimization.FirstOrder.AdaptiveStepsize`).
- **Mathlib spaces & filtrations**: `StrongDual ℝ E` on general `[NormedAddCommGroup E] [NormedSpace ℝ E]` (convex mirror descent), real Hilbert space `[InnerProductSpace ℝ H] [CompleteSpace H]` (non-convex SGD and AdaGrad-Norm), `EuclideanSpace ℝ (Fin d)` with `[NeZero d]` (coordinate-wise AdaGrad), `MeasureTheory.Filtration`, and `ProbabilityTheory.condExpKernel`.

## Module Map

| Module | Key Declarations | Source Correspondence |
| :--- | :--- | :--- |
| [`Papers/arxiv_2302_14843/`](Papers/arxiv_2302_14843/) | Umbrella `public import` of all 11 modules | `main.tex` |
| [`SubgaussianHelpers.lean`](Papers/arxiv_2302_14843/SubgaussianHelpers.lean) | `IsSubgaussian`, `measureReal_max_norm_le_of_isSubgaussian`, `helper_taylor*`, `helper_taylor_vector_*` | Definition 2.1, Lemma A.1, Lemma 2.2 |
| [`CondSubgaussianMartingale.lean`](Papers/arxiv_2302_14843/CondSubgaussianMartingale.lean) | `IsCondSubgaussian`, `ae_const_condExpKernel`, `condExp_exp_*_le`, `condExp_exp_sum_Icc_le`, `measureReal_forall_prefix_sum_le`, `rademacherProdMeasure`, `rademacherFiltration`, `rademacherNoise` | Conditional sub-Gaussian & martingale concentration tools, Lemma D.4 |
| [`MirrorDescent.lean`](Papers/arxiv_2302_14843/MirrorDescent.lean) | `backwardWeightSeq`, `IsSMDSequence`, `smd_basic_analysis`, `smd_concentration_subgaussian`, `smd_convergence_of_weights` | Algorithm 1, Lemma 3.2, Theorem 3.3, Corollary 3.4 |
| [`MirrorDescentConvergence.lean`](Papers/arxiv_2302_14843/MirrorDescentConvergence.lean) | `smd_convergence_constant_stepsize`, `smd_convergence_varying_stepsize`, `smd_convergence`, `smd_rademacher_witness` | Corollary B.1, Corollary B.2, Theorem 3.1 |
| [`AcceleratedMirrorDescent.lean`](Papers/arxiv_2302_14843/AcceleratedMirrorDescent.lean) | `asmdAlpha`, `IsASMDSequence`, `asmd_basic_analysis`, `asmd_concentration_subgaussian`, `asmd_convergence_of_weights`, `asmd_backward_weight_bound` | Algorithm 2, Lemma 3.5, Theorem 3.6, Corollary 3.7 |
| [`AcceleratedMirrorDescentConvergence.lean`](Papers/arxiv_2302_14843/AcceleratedMirrorDescentConvergence.lean) | `asmd_convergence_constant`, `asmd_convergence_varying`, `asmd_convergence`, `asmd_rademacher_witness` | Corollary B.4, Corollary B.5, Theorem B.3 |
| [`NonconvexSGD.lean`](Papers/arxiv_2302_14843/NonconvexSGD.lean) | `sgd_smooth_quad_bound`, `sgd_basic_inequality`, `sgd_moment_inequality`, `sgd_general_guarantee`, `sgd_convergence_const_step`, `sgd_convergence_decay_step`, `sgd_convergence`, `sgd_convergence_rademacher_witness` | Smoothness inequality, Algorithm 3, Lemma 4.2, Theorem 4.3, Corollary 4.4, Theorem 4.1 |
| [`AdaGradNorm.lean`](Papers/arxiv_2302_14843/AdaGradNorm.lean) | `adaGradNormB`, `adaGradNormProxy`, `adagrad_proxy_difference`, `adagrad_basics`, `adagrad_upperbound_on_error`, `adagrad_sum_error_naive_bound`, `adagrad_martingale_dif_error_term` | Algorithm 4, Lemma D.2, Lemma 4.7, Lemma D.3, Lemma D.4, Lemma 4.8 |
| [`AdaGradNormConvergence.lean`](Papers/arxiv_2302_14843/AdaGradNormConvergence.lean) | `adagrad_bound_on_eps_sq_by_bt` (+ `*_literal_false`), `adagrad_bound_on_eps_sq_by_bt_sq` (+ `*_literal_false`), `adagrad_bound_on_bT` (+ `*_literal_false`), `adaGradNormBUpper`, `adaGradNormErrorSqUpper`, `adaGradNormGradFactor`, `adagrad_nonconvex`, `adagrad_nonconvex_rademacher_witness` | Lemma D.5, Lemma D.6, Lemma D.1, Theorem 4.5 |
| [`AdaGradCoord.lean`](Papers/arxiv_2302_14843/AdaGradCoord.lean) | `adaGradCoordB`, `adaGradCoordProxy`, `adagrad_coord_basics`, `adagrad_bound_on_xit_coord`, `adagrad_bound_on_xit_coord_naive`, `adagrad_xit_sq_bt_and_bt_sq_coord`, `adagrad_xit_sq_bt_coord`, `adagrad_xit_sq_bt_sq_coord`, `adagrad_per_coord_martingale_dif` | Algorithm 5, Lemma E.1, Lemma E.4, Lemma E.5, Lemma E.6, Lemma E.2 |
| [`AdaGradCoordConvergence.lean`](Papers/arxiv_2302_14843/AdaGradCoordConvergence.lean) | `adagrad_coord_bT_norm_det_le`, `adagrad_coord_bound_on_bT_norm_sharp`, `adagrad_coord_bound_on_bT_norm`, `adaGradCoordR`, `adaGradCoordG`, `adagrad_coord_nonconvex`, `adagrad_coord_bound_on_bT_literal_false`, `adagrad_coord_nonconvex_witness` | Lemma E.3 (`adagrad-coord-nonconvex-analysis.tex:144-150`), Theorem 4.6 |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2302_14843
lake exe axioms --module Papers.arxiv_2302_14843
```

## Formalization Notes

Formalization notes on minor hypothesis clarifications and statement discrepancies observed while formalizing *High Probability Convergence of Stochastic Gradient Methods* (`arXiv:2302.14843v1`, submitted 2023-02-28).

### Hypothesis Clarifications & Sharp Constants

- **Lemma A.1 & Lemma 2.2** (`preliminaries.tex:43-54`, `appendix.tex:6-55`): alongside the paper's `b = 0` bound `exp(2 ‖a‖_*^2 σ^2)` (`helper_taylor_zero`, `helper_taylor_vector_dual_zero`, `helper_taylor_vector_inner_zero`), we prove the sharp constant-`1` bound `exp(‖a‖_*^2 σ^2)` (`helper_taylor_zero_sharp`, `helper_taylor_vector_dual_zero_sharp`, `helper_taylor_vector_inner_zero_sharp`), which recovers the exact constants stated in Lemma D.3 and Lemma 4.8.
- **Corollary 3.7** (`convex.tex:255-264`): the printed statement omits the backward weight recurrence `w_t + 6 σ^2 η_t^2 w_t^2 ≤ w_{t-1}` that is explicitly invoked in its proof at `appendix.tex:438` (and stated explicitly at `appendix.tex:475` and `appendix.tex:604`). `asmd_convergence_of_weights` makes this hypothesis explicit.
- **Corollary B.4** (`appendix.tex:455-581`): the statement at `appendix.tex:458` prints `w_T = 1 / (3 σ^2 η^2 T (T + 1) (2 T + 1))`, whereas the proof at `appendix.tex:492` defines `w_T = 1 / (2 σ^2 η^2 T (T + 1) (2 T + 1)) = 1 / (2 C)` (with `3 C = 18 σ^2 η^2 T^3` at `T = 1`, which would exceed the stated constant `12`). `asmd_convergence_constant` uses the proof's `w_T = 1 / (2 C)` formula.

### AdaGrad Appendix Lemma Discrepancies & Formal Counterexamples

Each discrepancy below is verified by a compiling counterexample theorem proved under standard Lean axioms on `rademacherProdMeasure` satisfying all standing and local assumptions of the paper, paired with a sharp repaired lemma used to prove the downstream convergence theorems (Theorem 4.5 and Theorem 4.6) in full.

1. **Lemma D.5 (`adagrad-norm-nonconvex-analysis.tex:228-235`, `arXiv:2302.14843v1`)**:
   - **Printed statement**:
     $$\sum_{t=1}^{T} \frac{\|\xi_t\|^2}{b_t} \le \frac{8}{b_0}\sigma^2 \ln\!\left(\frac{2}{\delta}\right) - b_0 + 4\sigma\sqrt{T + \log\frac{2}{\delta}}.$$
   - **Discrepancy**: The proof defines $C = 4\sigma^2 \ln(1/\delta) - b_0^2$ and bounds the prefix sum by $2C/b_0 = \frac{8}{b_0}\sigma^2 \ln(1/\delta) - 2b_0$, which is then relaxed asymmetrically when combining terms. When $b_0$ is large relative to $\sigma$ and $T$, subtracting $b_0$ makes the right-hand side strictly negative while the left-hand side $\sum_{t=1}^T \|\xi_t\|^2 / b_t \ge 0$ is nonnegative.
   - **Formal counterexample**: `Papers.arxiv_2302_14843.adagrad_bound_on_eps_sq_by_bt_literal_false` (`AdaGradNormConvergence.lean`) constructs a trajectory on `H = ℝ` with $f \equiv 0$, $L = 1$, $\eta = 1$, $b_0 = 100$, $\sigma = 1$, $T = 1$, $\delta = 1/2$ under `rademacherProdMeasure 1` satisfying every standing and local hypothesis, where the printed event is empty and has probability $0 < 1 - \delta = 1/2$.
   - **Repaired formalization**: `Papers.arxiv_2302_14843.adagrad_bound_on_eps_sq_by_bt` drops the $-b_0$ term and proves
     $$\sum_{t=1}^{T} \frac{\|\xi_t\|^2}{b_t} \le \frac{8}{b_0}\sigma^2 \log\!\left(\frac{2}{\delta}\right) + 4\sigma\sqrt{T + \log\frac{2}{\delta}}$$
     with probability at least $1 - \delta$.

2. **Lemma D.6 (`adagrad-norm-nonconvex-analysis.tex:270-279`, `arXiv:2302.14843v1`)**:
   - **Printed statement**:
     $$\sum_{t=1}^{T} \frac{\|\xi_t\|^2}{b_t^2} \le \frac{4\sigma^2}{b_0^2}\log\!\left(\frac{2}{\delta}\right) + 2\log\!\left(1 + \sigma^2 T + \sigma^2 \log\frac{2}{\delta}\right).$$
   - **Discrepancy**: In the proof, $2C / b_0^2 \le (8\sigma^2 / b_0^2)\log(1/\delta)$ carries factor $8$ rather than $4$, and the denominator lower bound $b_t^2 \ge \frac{1}{2}\sum_{i=1}^t \|\xi_i\|^2$ for $t > \tau$ gives $\sum_{t=\tau+1}^T \|\xi_t\|^2 / b_t^2 \le 2\log\!\left(1 + \frac{\sigma^2 T + \sigma^2\log(2/\delta)}{2 b_0^2}\right)$ (missing the $1/(2b_0^2)$ scaling inside the logarithm when $b_0 < 1/\sqrt{2}$).
   - **Formal counterexample**: `Papers.arxiv_2302_14843.adagrad_bound_on_eps_sq_by_bt_sq_literal_false` (`AdaGradNormConvergence.lean`) uses `H = ℝ`, $f \equiv 0$, $L = 1$, $\eta = 1$, $b_0 = 10^{-4}$, $\sigma = 10^{-4}$, $T = 1022$, $\delta = 1/2$ on `rademacherProdMeasure 1022`. Every sample path gives $\sum_{t=1}^{1022} \|\xi_t\|^2 / b_t^2 = \sum_{t=1}^{1022} 1/(t+1) \ge 9\log 2$, strictly exceeding the printed right-hand side, so the literal event has probability $0 < 1/2$.
   - **Repaired formalization**: `Papers.arxiv_2302_14843.adagrad_bound_on_eps_sq_by_bt_sq` restores factor $8\sigma^2 / b_0^2$ and scales the logarithmic argument by $1/(2b_0^2)$, feeding `adaGradNormErrorSqUpper` in `adagrad_nonconvex`.

3. **Lemma D.1 (`adagrad-norm-nonconvex-analysis.tex:76-84`, `arXiv:2302.14843v1`)**:
   - **Printed statement**:
     $$b_T \le 4 b_0 + 4\frac{\Delta_1}{\eta} + \frac{32}{\eta^2 b_0}\sigma^2\ln\!\left(\frac{2}{\delta}\right) + \frac{16\sigma}{\eta^2}\sqrt{T + \log\frac{2}{\delta}} + 4 L\eta \log\frac{L\eta}{b_0}.$$
   - **Discrepancy**: Line 103 of `adagrad-norm-nonconvex-analysis.tex` introduces a spurious $1/\eta$ factor via $\frac{1}{b_t}\langle\widehat\nabla f(x_t), \xi_t\rangle \le \frac{\|\xi_t\|^2}{\eta b_t} + \frac{\eta\|\widehat\nabla f(x_t)\|^2}{4 b_t}$ (where $b_t$ already carries gradient scale), and dividing line 109 by $\eta$ then produces $\frac{1}{\eta^2}\sum_{t=1}^T \frac{\|\xi_t\|^2}{b_t}$. Applying Cauchy--Schwarz as $\frac{1}{b_t}\langle \widehat\nabla f(x_t) - \nabla f(x_t), \widehat\nabla f(x_t)\rangle \le \frac{\|\xi_t\|^2}{b_t} + \frac{\|\widehat\nabla f(x_t)\|^2}{4 b_t}$ eliminates the spurious $1/\eta^2$ scaling on both noise terms. Moreover, when $L\eta < b_0$, $\log(L\eta / b_0) < 0$ whereas the mixed-stepsize sum $\sum_{t=1}^T (\frac{L\eta}{2 b_t^2} - \frac{1}{2 b_t})\|\widehat\nabla f(x_t)\|^2$ is only bounded above by $L\eta \max(0, \log(L\eta / b_0))$. Note also that the leading term $b_0$ holds with coefficient $1$ (and hence also $4$).
   - **Formal counterexample**: `Papers.arxiv_2302_14843.adagrad_bound_on_bT_literal_false` (`AdaGradNormConvergence.lean`) takes `H = ℝ`, $f \equiv 0$, $L = 1/10$, $\eta = 10$, $b_0 = 1$, $\sigma = 1$, $T = 10000$, $\delta = 1/2$ on `rademacherProdMeasure 10000`, where $b_{10000}(\omega) > 100$ on every path while the printed right-hand side is strictly smaller than $100$.
   - **Repaired formalization**: `Papers.arxiv_2302_14843.adagrad_bound_on_bT` (and `adaGradNormBUpper` in `adagrad_nonconvex`) removes the $1/\eta^2$ scaling on the two noise terms and replaces $\log(L\eta/b_0)$ by $\max(0, \log(L\eta/b_0))$.

4. **Lemma E.3 — Coordinate-wise AdaGrad $\|b_T\|_1$ bound (`adagrad-coord-nonconvex-analysis.tex:144-150`, `arXiv:2302.14843v1`)**:
   - **Printed statement**:
     $$\|b_T\|_1 \le 2\|b_0\|_1 + \frac{4\Delta_1}{\eta} + \log\!\left(\frac{2}{\delta}\right)\sum_{i=1}^d \frac{8\sigma_i^2}{b_{0,i}} + 4\sum_{i=1}^d \sqrt{\sigma_i^2 T + \sigma_i^2\log\frac{2}{\delta}} + 4\eta^2 L\sum_{i=1}^d \log\frac{4\eta^2 L}{b_{0,i}}.$$
   - **Discrepancy**: After dividing `adagrad-coord-nonconvex-analysis.tex:158` by $\eta / 2$, the third right-hand term scales as $\eta L$ rather than $\eta^2 L$, yielding $4\eta L\sum_{i=1}^d \max(0, \log(4\eta L / b_{0,i}))$ instead of $4\eta^2 L\sum_{i=1}^d \log(4\eta^2 L / b_{0,i})$ (and clamping at $0$ when $4\eta L < b_{0,i}$).
   - **Formal counterexample**: `Papers.arxiv_2302_14843.adagrad_coord_bound_on_bT_literal_false` (`AdaGradCoordConvergence.lean`) takes $d = 1$ on `EuclideanSpace ℝ (Fin 1)` with $f(z) = \frac{L}{2}\|z\|^2$, $T = 2$, $L = 10^6$, $\eta = 1/100$, $b_{0,1} = 1$, $\sigma_1 = 10^{-3}$, $x_1 = 10^{-3}$, $\delta = 1/4$ on `rademacherProdMeasure 2`. Every sample path yields $\|b_2(\omega)\|_1 \ge 8899 > 3500 > \text{printed RHS}$, giving probability $0 < 1 - 2d\delta = 1/2$.
   - **Repaired formalization**: `Papers.arxiv_2302_14843.adagrad_coord_bT_norm_det_le`, `Papers.arxiv_2302_14843.adagrad_coord_bound_on_bT_norm_sharp`, and `Papers.arxiv_2302_14843.adagrad_coord_bound_on_bT_norm` (and `adaGradCoordR` feeding `adagrad_coord_nonconvex`) replace $4\eta^2 L$ with $4\eta L$ and clamp the logarithm at $0$.
