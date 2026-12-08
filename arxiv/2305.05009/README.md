# A New Lagrangian-Based First-Order Method for Nonconvex Constrained Optimization (`arXiv:2305.05009`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Jong Gwang Kim, *A New Lagrangian-Based First-Order Method for Nonconvex Constrained Optimization* (`arXiv:2305.05009v1`, `orl_main.tex`, submitted 2023-05-08), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Notes on mathematical discrepancies observed while formalizing Jong Gwang Kim, *A New Lagrangian-Based First-Order Method for Nonconvex Constrained Optimization* (`arXiv:2305.05009v1`, `orl_main.tex`, dated 2023-05-08).

### 1. Theorem 2 and Remark 1: Unconditional Feasibility `c(x̄) = 0` and Asymptotic `z`-Bound

- **Source location**: `orl_main.tex` (`arXiv:2305.05009v1`), Remark 1 (label `remark1`, lines 282–288) and Theorem 2 (label `thm_sub_convergence`, lines 504–541).
- **Note**:
  1. Remark 1 asserts that there exists a large enough $\alpha > 0$ such that $\|z_{k+1}\| \le \alpha \|z_{k+1} - z_k\|$ for all $k \ge 0$.
  2. Theorem 2 asserts that under Assumptions (A1)–(A4) and the existence of a KKT point $(x^\ast, \lambda^\ast)$, any limit point $(\bar{x}, \bar{z}, \bar{\lambda}, \bar{\mu})$ of Algorithm 1 satisfies $c(\bar{x}) = 0$ and the KKT conditions. Its proof invokes Remark 1 (lines 525–530) to deduce $\|c(x_{k+1})\| \to 0$ from $\|x_{k+1} - x_k\| \to 0$.
- **Why the unconditional claim fails**: Even when all standing assumptions hold, $X$ is compact, LICQ holds, and $\eta > L_p + 2\rho L_c^2$, the dual auxiliary iterate $\mu_k$ is bounded by Lemma 1 (uniformly in $\alpha$ once $\delta_0, r$ are fixed), and $\rho = \alpha / (1 + \alpha\beta) < \beta^{-1}$ is bounded above by $\beta^{-1}$ for every $\alpha > 0$. Consequently, $\lambda_k = \mu_k + \rho c(x_k)$ remains uniformly bounded on bounded $X$ for *all* $\alpha > 0$. If $\nabla f$ pushes the projected gradient step against a boundary of $X$ where $c \neq 0$ more strongly than $\nabla c(x)^* \lambda_k$ can counteract, the iterates freeze at a boundary point with $c(x_k) \neq 0$, making $z_k$ a nonzero constant so $\|z_{k+1} - z_k\| = 0 < \|z_{k+1}\|$.
- **Compiling Lean counterexample** (`Papers/arxiv-2305.05009/ExamplesAndErrata.lean`):
  - `counterexample_thm2_not_kkt` and `counterexample_remark1_z_bound` take $X = [-1, 1] \subset \mathbb{R}$, $f(x) = -10x$, $c(x) = x$, $(x_0, z_0, \lambda_0, \mu_0, \delta_0) = (0, 0, 0, 0, 1)$, $\beta = 1/2$, $r = 1/2$, $\eta = 10$, and *any* $\alpha > 0$.
  - Here $L_{\nabla f} = 0$, $L_{\nabla c} = 0$, $L_c = 1$, $X$ is compact, $(x^\ast, \lambda^\ast) = (0, 10)$ is a KKT point satisfying LICQ, and $\eta = 10 > 0 + 2\rho L_c^2$ (since $\rho < 2$). Yet $x_k = 1$ and $z_k = \rho/\alpha > 0$ for all $k \ge 1$, so every limit point has $\bar{x} = 1$, $c(\bar{x}) = 1 \neq 0$, failing KKT, and $\|z_2\| = \rho/\alpha > 0 = C\|z_2 - z_1\|$ for every $C \in \mathbb{R}$.
- **Repaired formalization** (`Papers/arxiv-2305.05009/Convergence.lean`):
  - `thm_sub_convergence` and `thm_sub_convergence_of_isBounded` (via `limitPoint_stationary_of_pLagIter`) prove the sharp unconditional result: convergent subsequences exist, and every limit point $(\bar{x}, \bar{z}, \bar{\lambda}, \bar{\mu})$ satisfies $\bar{x} \in X$, the normal-cone inclusion $-(\nabla f(\bar{x}) + (Dc(\bar{x}))^\ast \bar{\lambda}) \in \mathcal{N}_X(\bar{x})$, $\bar{\lambda} - \bar{\mu} = \rho c(\bar{x})$, and $\bar{z} = \hat{z}(\bar{\lambda}, \bar{\mu})$.
  - `limitPoint_isKKTPoint_iff` establishes the equivalence `IsKKTPoint X f c x̄ λ̄ ↔ c(x̄) = 0 ↔ z̄ = 0 ↔ λ̄ = μ̄`.
  - `thm_sub_convergence_of_zBound` and `thm_sub_convergence_of_zBound_of_isBounded` (via `limitPoint_isKKTPoint_of_zBound`) recover full KKT convergence under the explicit asymptotic hypothesis `∃ C, ∀ k, ‖z_{k+1}‖ ≤ C * ‖z_{k+1} - z_k‖`.

### 2. Lemma 4 and Theorem 1: Non-Uniform Gradient Lipschitzness on Unbounded `X` and `k = 0` Initialization

- **Source location**: `orl_main.tex` (`arXiv:2305.05009v1`), Algorithm 1 (label `algorithm1`, lines 204–206), Lemma 2 (label `lem_descent`, lines 300–305), Lemma 3 (label `lem_iter_rel`, lines 311–334), Lemma 4 (label `thm_sufficient_decrease`, lines 365–438), and Theorem 1 (label `lem_Lagrangian_converge`, lines 441–465).
- **Note**:
  1. **Dependence of $L_p$ on $\lambda_k$**: Since $\nabla_x \mathcal{L}_\beta(x, z, \lambda, \mu) = \nabla f(x) + \nabla c(x)\lambda$, its Lipschitz constant on $X$ is $L_{\nabla f} + \|\lambda\| L_{\nabla c}$ (`lipschitzOnWith_grad_pLagrangian`). When $X$ is unbounded and $L_{\nabla c} > 0$, $\|\lambda_k\| = \|\mu_k + \rho c(x_k)\|$ depends on $x_k$ (and hence on $x_0$), so no single step parameter $\eta$ independent of the initialization $x_0$ can satisfy $\eta > L_p + 2\rho L_c^2$ uniformly across all initializations under Assumptions (A1)–(A4) and KKT existence alone.
  2. **Initialization at $k = 0$**: Algorithm 1 initializes $(x_0, z_0, \lambda_0, \mu_0)$ without enforcing $x_0 \in X$, $\lambda_0 = \mu_0 + \rho c(x_0)$, or $z_0 = \alpha^{-1}(\lambda_0 - \mu_0)$, whereas the proofs of Lemma 3(2) and Lemma 4 substitute these relations for every $k \in \mathbb{N}$ (they hold automatically for all $k \ge 1$).
- **Compiling Lean counterexamples** (`Papers/arxiv-2305.05009/ExamplesAndErrata.lean`):
  - `counterexample_lem4_unbounded_nonuniform_Lp` takes $X = \mathbb{R}$, $f(x) = \sqrt{1 + x^2}$, $c(x) = x/2 + \sin x$, $\alpha = 40$, $\beta = 1/40 \in (0, 1)$ ($\rho = 20$), $\delta_0 = 1$, and $r = 1/2$. All standing assumptions hold globally ($L_{\nabla f} = 1$, $L_{\nabla c} = 1$, $L_c = 3/2$, $f \ge 1$ coercive, and $(x^\ast, \lambda^\ast) = (0, 0)$ satisfies the KKT conditions). Yet for every fixed $\eta > 2\rho L_c^2 = 90$, there exists a consistent initialization $(x_0, z_0, \lambda_0, \mu_0, \delta_0)$ with $x_0 \in X$, $\lambda_0 = \hat{\lambda}(x_0, \mu_0)$, $z_0 = \hat{z}(\lambda_0, \mu_0)$ such that $\mathcal{L}_\beta(x_1, z_1, \lambda_1, \mu_1) > \mathcal{L}_\beta(x_0, z_0, \lambda_0, \mu_0) + 2\delta_0 / \rho$, strictly violating Lemma 4's inequality.
  - `counterexample_lem3_lem4_init_k0` takes $X = [-1, 1] \subset \mathbb{R}$, $f = 0$, $c = 0$ ($L_p = 1 > 0$, $L_c = 0$), $\alpha = 20$, $\beta = 1/2$, $\eta = 10$, $r = 1/2$, and $s_0 = (0, 0, 10, 0, 1)$, yielding $\|\lambda_1 - \lambda_0\|^2 = 1000000/10201 > 2 = 2\rho^2 L_c^2 \|x_1 - x_0\|^2 + 2\delta_0$ and $\mathcal{L}_\beta(s_1) > \mathcal{L}_\beta(s_0) + 2\delta_0/\rho$ at $k = 0$.
- **Repaired formalization** (`Papers/arxiv-2305.05009/Convergence.lean`):
  - `pLagrangian_sufficient_decrease` (Lemma 4) and `norm_lamIter_succ_sub_sq_le` (Lemma 3(2)) record the explicit $k$-step hypotheses (`x_k ∈ X`, `λ_k = λ̂(x_k, μ_k)`, `z_k = ẑ(λ_k, μ_k)`, and step-$k$ Lipschitz constant `L_p`), which hold automatically for `k ≥ 1`.
  - `pLagrangian_tendsto_and_bounded` (Theorem 1) assumes a uniform `L_p` along iterates `k ≥ 1`, and `pLagrangian_tendsto_and_bounded_of_isBounded` proves this uniform `L_p` hypothesis automatically whenever `X` is bounded.

### 3. Normal-Cone Ambient Space Notation in Eq. `(1.2)`

- **Source location**: `orl_main.tex` (`arXiv:2305.05009v1`), Eq. `(1.2)` (label `eq:def_FOC`, line 147).
- **Note**: The source writes $\mathcal{N}_X(x^\ast) = \{v \in X \mid \langle v, x - x^\ast \rangle \le 0,\ \forall x \in X\}$, requiring $v \in X$ rather than ambient $v \in \mathbb{R}^n$.
- **Compiling Lean witness** (`Papers/arxiv-2305.05009/ExamplesAndErrata.lean`):
  - `ex2_neg_grad_not_mem_ex2Set` verifies in Example 2 ($X = \{x \in \mathbb{R}^3 \mid x_1, x_2 \ge 0\}$, $x^\ast = (0, 0, 8)$, $\lambda^\ast = 0$) that `-(gradient ex2Obj ex2Star) = (-4, -2, 0) ∉ ex2Set`, even though `IsKKTPoint ex2Set ex2Obj ex2Constr ex2Star 0` holds and Rockafellar–Wets Theorem 6.12 (cited at lines 520–524) uses the ambient normal cone.
- **Resolution**: `IsKKTPoint` in `Papers/arxiv-2305.05009/PLagrangian.lean` uses the standard ambient-space normal cone `Optimization.normalCone X xStar`.

## Source & Attribution

- **Title**: *A New Lagrangian-Based First-Order Method for Nonconvex Constrained Optimization*
- **Author(s)**: Jong Gwang Kim
- **Copyright**: Copyright © 2023 Jong Gwang Kim (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.05009 (`arXiv:2305.05009v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers Sections 1–5 of `orl_main.tex` in real Hilbert spaces `E` and `F` (specialized to `EuclideanSpace ℝ (Fin d)` and `ℝ` in the Section 5 test problems and counterexamples):

- **Sections 1–2**: the equality-constrained problem over a nonempty closed convex set `X`, KKT stationarity (`IsKKTPoint`) with normal-cone and projected-gradient characterizations, the perturbation reformulation with `z = 0`, the Proximal-Perturbed Lagrangian (`pLagrangian`), the reduced P-Lagrangian (`reducedPLagrangian`), the unique partial optimizers `zHat` and `lambdaHat`, and partial gradient formulas.
- **Section 3**: the proximal linearized approximation (`approxPLagrangian`), equivalence between constrained subproblem minimization and projected gradient descent, Algorithm 1 (`PLagState`, `pLagStep`, `pLagIter`), step identities, and Lemma 1 (boundedness of `{μ_k}`).
- **Section 4**: Lemma 2 (gradient Lipschitzness and descent inequality for `pLagrangian`), Lemma 3 (iterate difference relations), Lemma 4 (approximate sufficient decrease), Theorem 1 (convergence of `{L_β(x_k, z_k, λ_k, μ_k)}` and boundedness of `{(x_k, z_k, λ_k, μ_k)}`), Lemma 5 (square-summability and asymptotic regularity), and Theorem 2 (subsequential convergence, primal stationarity, limit-point multiplier relations, and KKT convergence).
- **Section 5**: analytical verification of the three non-LICQ test instances (Examples 1–3) — unique feasibility, LICQ failure, unbounded or explicit KKT multipliers, and joint satisfaction of Theorem 1 on Example 1. (The numerical convergence trajectories plotted in Figures 1–3 are not re-executed.)

**Scope boundaries and statement repairs**:

- For Theorem 1 (`pLagrangian_tendsto_and_bounded`) and Lemma 5, the general statement takes an explicit uniform gradient-Lipschitz constant `L_p` along iterates `k ≥ 1`; when `X` is bounded, `pLagrangian_tendsto_and_bounded_of_isBounded` derives this uniform constant and objective lower bound directly from Assumptions (A1)–(A3) and Lemma 1. On unbounded `X`, `counterexample_lem4_unbounded_nonuniform_Lp` shows that no fixed step parameter `η > 90` independent of `x_0` satisfies Lemma 4 globally under Assumptions (A1)–(A4) and KKT existence alone, and `counterexample_lem3_lem4_init_k0` shows that arbitrary `(x_0, z_0, λ_0, μ_0)` initialization does not preserve Lemma 3(2) or Lemma 4 at `k = 0`.
- For Theorem 2, `thm_sub_convergence` (together with `thm_sub_convergence_of_isBounded`, `limitPoint_stationary_of_pLagIter`) proves existence of convergent subsequences and unconditional primal normal-cone stationarity plus `λ̄ - μ̄ = ρ • c(x̄)` and `z̄ = ẑ(λ̄, μ̄)` for every limit point, while `thm_sub_convergence_of_zBound` (`thm_sub_convergence_of_zBound_of_isBounded`, `limitPoint_isKKTPoint_of_zBound`) proves full KKT convergence under the explicit asymptotic feasibility hypothesis `∃ C, ∀ k, ‖z_{k+1}‖ ≤ C * ‖z_{k+1} - z_k‖` from Remark 1. Both Remark 1's unconditional bound and Theorem 2's unconditional `c(x̄) = 0` claim fail on compact linear-constrained examples (`counterexample_thm2_not_kkt`, `counterexample_remark1_z_bound`). See `## Formalization Notes`.

## Module Map

| Source Section | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Umbrella | `Papers/arxiv_2305_05009/` | Re-exports all four paper modules |
| Sections 1–2 | `Papers/arxiv-2305.05009/PLagrangian.lean` | `IsKKTPoint`, `isKKTPoint_iff_metricProj`, `extended_isMinOn_iff`, `rhoParam`, `pLagrangian`, `zHat`, `reducedPLagrangian`, `lambdaHat`, `isMinOn_pLagrangian_z`, `isMaxOn_reducedPLagrangian_lam`, `gradient_pLagrangian_x`, `gradient_pLagrangian_mu_at_zHat` |
| Section 3 (Lemma 1) | `Papers/arxiv-2305.05009/Algorithm.lean` | `approxPLagrangian`, `isMinOn_approxPLagrangian_iff_metricProj`, `PLagState`, `gammaStep`, `pLagStep`, `pLagIter`, `xIter_succ_eq`, `muIter_succ_eq`, `norm_muIter_le`, `isBounded_range_muIter` |
| Section 4 (Lemmas 2–5, Theorems 1–2) | `Papers/arxiv-2305.05009/Convergence.lean` | `lipschitzOnWith_grad_pLagrangian`, `pLagrangian_descent`, `norm_muIter_succ_sub_sq_le`, `norm_lamIter_succ_sub_sq_le`, `norm_muIter_succ_sub_lam_sq_eq`, `pLagrangian_sufficient_decrease`, `pLagrangian_tendsto_and_bounded`, `pLagrangian_tendsto_and_bounded_of_isBounded`, `summable_and_tendsto_norm_iter_succ_sub_zero`, `thm_sub_convergence`, `thm_sub_convergence_of_zBound`, `thm_sub_convergence_of_isBounded`, `thm_sub_convergence_of_zBound_of_isBounded`, `limitPoint_isKKTPoint_iff` |
| Section 5 & Counterexamples | `Papers/arxiv-2305.05009/ExamplesAndErrata.lean` | `ex1_unique_feasible`, `ex1_isKKTPoint_unbounded_multipliers`, `ex1_satisfies_thm1`, `ex2_unique_feasible`, `ex2_licq_fails_and_kkt`, `ex2_neg_grad_not_mem_ex2Set`, `ex3_unique_feasible`, `ex3_isKKTPoint`, `counterexample_thm2_not_kkt`, `counterexample_remark1_z_bound`, `counterexample_lem3_lem4_init_k0`, `counterexample_lem4_unbounded_nonuniform_Lp` |
