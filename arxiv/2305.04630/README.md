# Federated Learning in Wireless Networks via Over-the-Air Computations (`arXiv:2305.04630v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Federated Learning in Wireless Networks via Over-the-Air Computations*
- **Author(s)**: Halil Yigit Oksuz, Fabio Molinari, Henning Sprekeler, Jörg Raisch
- **Copyright**: Copyright © 2023 Halil Yigit Oksuz, Fabio Molinari, Henning Sprekeler, Jörg Raisch (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.04630 (`arXiv:2305.04630v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Overview

This directory contains a complete Lean 4 formalization of the mathematical model, convergence
analysis, and regularized logistic regression application in `arXiv:2305.04630v1`. All declarations
live inside `namespace Papers.arxiv_2305_04630`.

## Mathematical Scope

- **System & Optimization Model** (`Model.lean`): $N \ge 1$ agents optimize the global average
  objective $\mathcal{L}(\theta) = \frac{1}{N} \sum_{i=1}^N f_i(\theta)$ over a nonempty compact
  convex constraint set $\Theta \subset \mathbb{R}^m$ (`EuclideanSpace ℝ (Fin m)`).
- **Over-the-Air Aggregation & FedCOTA Iteration** (`Model.lean`): Given independent, identically
  distributed positive wireless channel gains $\alpha_i(k) > 0$, each round forms normalized gains
  $h_i(k) = \alpha_i(k) / \sum_{j=1}^N \alpha_j(k)$, performs local gradient steps
  $\theta_i(k) = \theta(k) - \eta(k)\nabla f_i(\theta(k))$ with diminishing Polyak-type step size
  $\eta(k) = \eta_c / \sqrt{k + 1}$, aggregates weighted updates over two wireless communication
  slots (while preserving non-identifiability of individual local vectors from the received
  superposition), and projects onto $\Theta$ via Hilbert projection
  (`GameTheory.hilbertProjection`).
- **Mean-Square Convergence** (`Preliminaries.lean`, `Convergence.lean`): Under strong convexity
  and gradient Lipschitz continuity of the local costs and $\eta_c \le 1/L$ (where
  $L = \frac{1}{N}\sum_{i=1}^N L_i$), the formalization establishes uniqueness of the constrained
  minimizer $\theta^* \in \Theta^*$, $\mathbb{E}[h_i(k)] = 1/N$, vanishing of the contraction
  products $\prod_{t=0}^k (1 - \eta(t)\mu) \to 0$ and the weighted residual sum
  $\sum_{t=0}^{k-2}(\prod_{l=t+1}^{k-1} C_l)\eta^2(t) + \eta^2(k-1) \to 0$, the one-step expected
  squared distance recursion, and $\lim_{k \to \infty} \mathbb{E}[\|\theta(k) - \theta^*\|^2] = 0$.
- **Regularized Binary Logistic Regression Application** (`LogisticRegression.lean`): Instantiates
  the convergence theorem on the $L_2$-regularized binary cross-entropy loss over closed Euclidean
  balls `Metric.closedBall 0 R`, including the Section IV simulation configuration
  ($N = 10, |D_i| = 100, m = 3, R = 15, \lambda = 0.0001, \eta_c = 1$) and an intended-domain joint
  non-vacuity witness on $\mathbb{R}^{m+1}$.

---

## Module Architecture

| Module | Role |
| :--- | :--- |
| [`Papers/arxiv_2305_04630/`](Papers/arxiv_2305_04630/) | Top-level aggregator re-exporting all submodules |
| [`Model.lean`](Papers/arxiv_2305_04630/Model.lean) | Cost functions, optimal set, diminishing step size, normalized channels, WMAC non-identifiability, FedCOTA step/iterate, measurability, and stochastic independence |
| [`Preliminaries.lean`](Papers/arxiv_2305_04630/Preliminaries.lean) | Compactness diameter bound, global $C^1$/strong-convexity/smoothness properties, minimizer uniqueness, descent inequality, $\mu \le L$, and $\mathbb{E}[h_i(k)] = 1/N$ |
| [`Convergence.lean`](Papers/arxiv_2305_04630/Convergence.lean) | Contraction factors $C_k$, asymptotic product decay, weighted step-size sum decay, one-step and unrolled error bounds, and main convergence theorem |
| [`LogisticRegression.lean`](Papers/arxiv_2305_04630/LogisticRegression.lean) | Sigmoid and cross-entropy calculus, strong convexity and Lipschitz gradient bounds, logistic regression convergence, Section IV simulation instantiation, non-vacuity witness, and errata counterexamples |
| [Formalization Notes](#formalization-notes) | Detailed record of minor statement and proof discrepancies in `arXiv:2305.04630v1` |

---

## Source-to-Lean Correspondence

| Source Reference (`main.tex`) | Lean Declaration(s) in `Papers.arxiv_2305_04630` |
| :--- | :--- |
| Local cost  | `empiricalLocalCost` |
| Global cost  | `globalCost` |
| Constrained optimization  | `optimalValue`, `optimalSet`, `exists_mem_optimalSet`, `existsUnique_mem_optimalSet_of_strongConvexOn` |
| WMAC superposition  | `fedCotaServerReceivedParam`, `fedCotaServerReceivedWeight`, `wmac_superposition_nonidentifiable` |
| Step size ,  | `polyakStepSize`, `polyakStepSize_strictAnti`, `tendsto_polyakStepSize_zero`, `not_summable_polyakStepSize`, `tendsto_sum_polyakStepSize_atTop` |
| Normalized channel  | `normalizedChannel`, `sum_normalizedChannel_eq_one` |
| FedCOTA algorithm ,  | `fedCotaLocalUpdate`, `fedCotaLocalWeight`, `fedCotaServerReceivedParam`, `fedCotaServerReceivedWeight`, `fedCotaStep`, `fedCotaStep_eq_weighted_sum`, `fedCotaIterate`, `fedCotaIterate_mem`, `measurable_fedCotaIterate`, `fedCotaIterate_indep_normalizedChannel` |
| Constraint set  | `isClosed_and_isBounded_of_isCompact`, `exists_diam_bound_on_isCompact` |
| Smoothness & strong convexity ,  | `contDiff_globalCost`, `gradient_globalCost`, `strongConvexOn_globalCost`, `lipschitzOn_gradient_globalCost`, `exists_gradient_bound_on_isCompact`, `norm_gradient_globalCost_le_of_bound` |
| Descent inequality  | `descent_lemma_of_convexOn_lipschitzGradient` |
| Parameter inequality  | `strongConvex_le_lipschitz_gradient`, `stepSize_const_le_inv_strongConvex` |
| Expected channel weight  | `integral_normalizedChannel_eq_inv_card` |
| Contraction factor  | `contractionFactor`, `contractionFactor_nonneg`, `contractionFactor_lt_one`, `contractionFactor_strictMono` |
| Contraction power limit  | `tendsto_contractionFactor_pow_self_zero` |
| Infinite contraction product  | `tendsto_prod_contractionFactor_zero` |
| Weighted step-size sum  & Appendix | `weightedStepSizeSqSum`, `tendsto_weightedStepSizeSqSum_zero`, `errata_lemma5_nonzero_limit_counterexample` |
| Main convergence theorem  | `norm_fedCotaStep_sub_sq_le`, `integral_norm_fedCotaIterate_succ_sub_sq_le`, `integral_norm_fedCotaIterate_sub_sq_le_unrolled`, `tendsto_integral_norm_fedCotaIterate_sub_sq_zero` |
| Regularized logistic regression , ,  | `sigmoid`, `binaryLogisticSampleLoss`, `logisticCrossEntropyLoss`, `globalLogisticCrossEntropyLoss`, `contDiff_logisticCrossEntropyLoss`, `gradient_logisticCrossEntropyLoss`, `strongConvexOn_logisticCrossEntropyLoss`, `lipschitz_gradient_logisticCrossEntropyLoss`, `fedCota_logistic_regression_converges`, `fedCota_section4_simulation_converges`, `fedCota_canonical_nonvacuity_witness` |

---

## Formalization Notes

Four minor mathematical and notational discrepancies identified during formalization of
`arXiv:2305.04630v1` are documented in [Formalization Notes](#formalization-notes), together with compiling
counterexample witnesses in [`LogisticRegression.lean`](Papers/arxiv_2305_04630/LogisticRegression.lean).

All references below are to the compiled LaTeX source (`main.tex`) of Halil Yigit Oksuz, Fabio
Molinari, Henning Sprekeler, and Jörg Raisch, *Federated Learning in Wireless Networks via
Over-the-Air Computations*, `arXiv:2305.04630v1` (2023).

---

### 1. Limit Value in Lemma  (`main.tex:438`)

- **Source statement**: Lemma `\ref{lem:last_term_aux_2_try}` (`main.tex:438`) states that under
  Assumption `\ref{ass:step_size_TV}`, as $k \to \infty$,
  $$\sum_{t=0}^{k-2} \left(\prod_{l=t+1}^{k-1} C_l\right) \eta^2(t) + \eta^2(k-1)$$
  "converges to an arbitrarily small positive value $\epsilon$."
- **Discrepancy & resolution**: A deterministic sequence of real numbers cannot converge
  simultaneously to every positive $\epsilon > 0$; for any $\epsilon > 0$, $\epsilon$ itself is a
  counterexample to the literal limit being $\epsilon$ because the sequence converges to $0$
  (`errata_lemma5_nonzero_limit_counterexample` in `Convergence.lean`). This matches the Appendix
  (`main.tex:676–679`), which bounds the limit by $\epsilon / \mu$ for an arbitrary $\epsilon > 0$.
  In `Convergence.lean`, `tendsto_weightedStepSizeSqSum_zero` states and proves the exact limit
  `Tendsto (weightedStepSizeSqSum η_c μ) atTop (nhds 0)`.

---

### 2. Index Typos and Monotonicity Direction in the Appendix Proof (`main.tex:631, 667, 676`)

- **Source proof**: In the Appendix (`main.tex:619–679`), after choosing $k_0 > 0$ such that
  $\eta(k) \le \epsilon$ for all $k \ge k_0$ and deriving
  $$\eta^2(k) < \frac{(1 - C_{k-1})\epsilon}{\mu} \qquad (\text{Eq. } \eqref{eq:lr_extra},\ \text{main.tex:631}),$$
  Equation `\eqref{eq:Lem_theta_k1_ext_3}` (`main.tex:667`) writes $\eta^2(k)$ inside the sum over
  $t \in \{k_0 + 1, \dots, k - 1\}$ in place of $\eta^2(t)$, and Equation `\eqref{eq:lim_c_2}`
  (`main.tex:676`) writes $\eta(t)$ in place of $\eta^2(t)$. Moreover, bounding $\eta^2(t)$ above
  by $\eta^2(k)$ for $t \le k - 1$ reverses the decreasing monotonicity of $\eta$: since
  $\eta(t) = \eta_c / \sqrt{t + 1}$ is strictly decreasing, $\eta^2(t) > \eta^2(k)$ whenever
  $t < k$ (verified in `LogisticRegression.lean` by
  `errata_appendix_stepSize_monotonicity_counterexample`, showing `polyakStepSize η_c 3 ^ 2 <
  polyakStepSize η_c 2 ^ 2` for every $\eta_c > 0$).
- **Resolution**: In `Convergence.lean` (`tendsto_weightedStepSizeSqSum_zero`), the sum over
  $0 \le t \le k - 1$ is split at $m = k / 2$ rather than a fixed $k_0$. For $0 \le t < k / 2$,
  each term is bounded by $\eta_c^2 (C_{k-1})^{k - 1 - k/2}$ and vanishes as $k \to \infty$ by
  `tendsto_contractionFactor_pow_self_zero`; for $k / 2 \le t \le k - 1$, we have
  $k \le 2(t + 1)$ and hence $\eta^2(t) = \eta_c^2 / (t + 1) \le 2\eta_c^2 / k = 2\eta^2(k - 1) =
  2(1 - C_{k-1})\eta(k - 1)/\mu$, so the geometric sum is bounded by $(2/\mu)\eta(k - 1) \to 0$.

---

### 3. Non-Degeneracy Condition in Remark  (`main.tex:347`)

- **Source statement**: Remark `\ref{rem:L}` (`main.tex:347`) deduces $\mu \le L$ for every
  continuously differentiable, $\mu$-strongly convex function with $L$-Lipschitz continuous
  gradient on $\Theta$.
- **Discrepancy & resolution**: On a degenerate singleton constraint set $\Theta = \{\theta_0\}$
  (which is nonempty, compact, and convex), any $\mu > 0$ satisfies the strong convexity inequality
  on $\Theta$ vacuously, so $\mu \le L$ need not hold. A compiling counterexample on $\Theta = \{0\}$
  with $f(\theta) = \frac{1}{2}\|\theta\|^2$, $\mu = 2$, and $L = 1$ is formalized in
  `LogisticRegression.lean` (`errata_remark_L_singleton_counterexample`). Whenever $\Theta$
  contains at least two distinct points $\theta_1 \neq \theta_2$, the inequality $\mu \le L$ holds
  unconditionally (`strongConvex_le_lipschitz_gradient` in `Preliminaries.lean`), and the main
  convergence theorem (`tendsto_integral_norm_fedCotaIterate_sub_sq_zero`) holds for all nonempty
  compact convex $\Theta$ without needing $\mu \le L$ as a separate hypothesis (since
  $\eta_c \le 1/L$ is assumed directly).

---

### 4. Notational Abuses in Section IV (`main.tex:580, 592`)

- **Source text**: In Section IV (`main.tex:580`), the constraint set is written as
  $\Theta = \{\theta \in \mathbb{R}^3 \mid \|\theta(k)\| \le 15,\ \forall k \ge 0\}$ rather than
  the static Euclidean ball $\{\theta \in \mathbb{R}^3 \mid \|\theta\| \le 15\}$, and in
  `main.tex:592` the scalar logarithmic error metric is written with vector division
  $\epsilon(k) = \log_{10}((\theta(k) - \theta_d) / (\theta(0) - \theta_d))$.
- **Resolution**: In `LogisticRegression.lean`, the constraint set is formalized directly as the
  closed Euclidean ball `Metric.closedBall 0 R` (`fedCota_logistic_regression_converges`).
