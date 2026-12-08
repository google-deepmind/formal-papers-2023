# Formalization of `arXiv:2306.04208v1` (TiBASAP)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Chenzheng Guo and Jing Zhao, *Two-step inertial Bregman alternating structure-adapted proximal gradient descent algorithm for nonconvex and nonsmooth problems* (`arXiv:2306.04208v1`, `ABPLM.tex`).

## Formalization Notes

The notes below record mathematical statement discrepancies identified in the compiled LaTeX source `ABPLM.tex` (`arXiv:2306.04208v1`) during Lean 4 formalization, together with compiling genuine-carrier counterexamples and amended theorems in [`Papers/arxiv_2306_04208/Errata.lean`](Papers/arxiv_2306_04208/Errata.lean).

### 1. Backtracking Stopping Criterion Right-Hand Side (Section 3.1, Eq. (3.12), line 601)

- **Compiled statement (`ABPLM.tex`, lines 599–602)**: The backtracking loop for the $x$-subproblem terminates when
  $$Q(x_{k+1}, \hat{y}_k) + f(x_{k+1}) \le Q(\hat{x}_k, \hat{y}_k) + f(\hat{y}_k) - \frac{\delta}{2}\|x_{k+1} - \hat{x}_k\|_2^2.$$
- **Note**: Here $f : \mathbb{R}^n \to \mathbb{R}$ and $\hat{y}_k \in \mathbb{R}^m$. Even when $n = m$, evaluating $f$ at $\hat{y}_k$ rather than $\hat{x}_k$ alters the descent-lemma bound (Remark 3.5, line 605): whenever $f(\hat{y}_k) < f(\hat{x}_k)$, the inequality may not hold for any stepsize $t_k > 0$, so the backtracking loop need not terminate.
- **Counterexample (`Errata.lean`)**: `errata1_backtracking_rhs_typo_general` and `errata1_backtracking_rhs_typo` construct an instance on $\mathbb{R}^1 \times \mathbb{R}^1$ satisfying full Assumption 3.1 (`IsBregmanSplitting` with $f(x) = \frac{1}{4}\|x\|^2$, $Q \equiv 0$, $g \equiv 0$, $\phi_1(x) = \frac{1}{2}\|x\|^2$, $\hat{x}_k = e_0$, $\hat{y}_k = 0$)—as well as $f(x) = \|x\|^2$—where for every $\delta > 0$ and every $t > 0$, the unique subproblem minimizer $x_{k+1}$ violates the literal line-601 inequality.
- **Amended statement (`Errata.lean`, `Algorithms.lean`)**: Replacing $f(\hat{y}_k)$ with $f(\hat{x}_k)$ yields
  $$Q(x_{k+1}, \hat{y}_k) + f(x_{k+1}) \le Q(\hat{x}_k, \hat{y}_k) + f(\hat{x}_k) - \frac{\delta}{2}\|x_{k+1} - \hat{x}_k\|_2^2,$$
  which holds whenever $L_{\nabla f} + \delta \le t \theta_1$ (`errata1_backtracking_repaired`, `backtracking_x_sufficient_decrease`) and terminates in finitely many steps (`exists_backtracking_power_x`).

### 2. Iterate Stationarity When $\theta = 1$ Under Nonzero Inertia (Theorem 3.1, line 930; Theorem 3.2(i), line 1077)

- **Compiled statement (`ABPLM.tex`, lines 930 and 1077)**: In the proof of Theorem 3.1 (line 930), the text asserts that $L(z_{\hat{k}}) = L(\hat{z})$ and Lemma 3.1 imply $z_{\hat{k}+1} = z_{\hat{k}}$, and Theorem 3.2(i) (line 1077) states that when the KŁ desingularizing function has exponent $\theta = 1$, Algorithm 1 terminates in finite steps (i.e., $z_{k+1} = z_k$ eventually).
- **Note**: Lemma 3.1 (Eq. (3.13)) bounds $L(z_k) - L(z_{k+1})$ below by $\rho \|z_{k+1} - \omega_k\|^2$, not $\rho \|z_{k+1} - z_k\|^2$. Consequently, $L(z_k) = L^*$ implies $z_{k+1} = \omega_k$ and $z_{k+1} \in \mathrm{crit}\,L$, whereas nonzero inertial extrapolation weights $(\alpha_k, \beta_k)$ can continue moving $\omega_k$ and $z_{k+1}$ along a flat optimal set without $z_{k+1} = z_k$.
- **Counterexample (`Errata.lean`)**: `errata2_th32i_nonstationary_iterates` constructs an explicit trajectory on $\mathbb{R}^1 \times \mathbb{R}^1$ with $f \equiv 0$, $g \equiv 0$, $Q(x, y) = \max(0, \|x\| - 1) + \|y\|$, $\phi_1(x) = \phi_2(x) = \frac{1}{2}\|x\|^2$, $\alpha_k \equiv \frac{1}{2}$, $\beta_k \equiv 0$, and $x_0 = -\frac{3}{2} e_0$. All standing assumptions (`IsBregmanSplitting`, `IsRegularCoupledSplitting`, `IsSubdiffKLFun`, and uniform $\theta = 1, C = 2$ KŁ inequality on $\mathbb{R}^1 \times \mathbb{R}^1$) hold, and $L(z_k) = 0$ for all $k \ge 1$, yet $x_k = (-\frac{1}{2} - 2^{-k}) e_0$ satisfies $z_{k+1} \ne z_k$ for every $k \in \mathbb{N}$.
- **Amended statement (`Convergence.lean`)**: For general $\alpha_k \in [0, \alpha_{\max}]$, $\beta_k \in [0, \beta_{\max}]$ ($\alpha_{\max} + \beta_{\max} < 1$) and $\theta = 1$, there exists $k_0 \in \mathbb{N}$ such that $L(z_k) = L^*$, $z_{k+1} = \omega_k$, and $z_{k+1} \in \mathrm{crit}\,L$ for all $k \ge k_0$ (`tiBASAP_rate_theta_eq_one`); exact iterate stationarity $z_{k+1} = z_k$ holds when $\alpha_k = \beta_k = 0$ eventually (`tiBASAP_iterates_stationary_theta_eq_one_of_zero_extrap`).

### 3. Global Strong Convexity of the Itakura–Saito Potential (Section 4(i), line 1160)

- **Compiled statement (`ABPLM.tex`, lines 1151–1160)**: For $\varphi_1(x) = -\gamma \sum_{i=1}^m \ln x_i$ on $\mathrm{dom}\,\varphi_1 = \mathbb{R}_{++}^m$ and $\varphi_2(x) = \frac{\gamma}{2}\|x\|^2$ on $\mathbb{R}^m$ ($\gamma > 0$), line 1160 states: *"It is clear that $\varphi_i$ is $\gamma$-strongly convex ($i = 1, 2$)."*
- **Note**: While $\varphi_2$ is globally $\gamma$-strongly convex on $\mathbb{R}^m$ (`strongConvexOn_sqEuclideanPotential`), the Hessian $\nabla^2 \varphi_1(x) = \mathrm{diag}(\gamma / x_1^2, \dots, \gamma / x_m^2)$ approaches $0$ as $\min_i x_i \to +\infty$, so $\varphi_1$ is not globally $\theta$-strongly convex on $\mathbb{R}_{++}^m$ for any $\theta > 0$.
- **Counterexample (`Errata.lean`)**: `errata3_not_isExtendedStrongConvex_itakuraSaito` and `errata3_not_isExtendedStrongConvex_gamma_itakuraSaito` prove that for every $m \ge 1$, $\gamma > 0$, and $\theta > 0$, `itakuraSaitoPotential γ` violates the $\theta$-strong convexity inequality on $\mathbb{R}_{++}^m$.
- **Amended statement (`Applications.lean`)**: On every bounded positive box $(0, R]^m$ ($R > 0$), $\varphi_1$ is $(\gamma / R^2)$-strongly convex (`strongConvexOn_itakuraSaitoPotential_box`), and in particular $\gamma$-strongly convex on $(0, 1]^m$ (`strongConvexOn_itakuraSaitoPotential_unitBox`).

### 4. Unconditional Coercivity of Sparse Capped-$\ell_1$ Logistic Regression (Section 4.2, line 1308)

- **Compiled statement (`ABPLM.tex`, lines 1296–1308)**: For the penalized capped-$\ell_1$ logistic regression objective `(4.6)`–`(4.7)`,
  $$L(x, y) = \frac{1}{n}\sum_{i=1}^n \log(1 + \exp(-b_i a_i^T x)) + \lambda \sum_{j=1}^d \min(|y_j|, \theta) + \frac{\mu}{2}\|x - y\|^2,$$
  with $b_i \in \{-1, 1\}$, $\lambda \ge 0$, $\theta \ge 0$, $\mu > 0$, line 1308 states: *"It is easy to verify that all the functions satisfy the assumptions."*
- **Note**: Assumption 3.2(i) requires $L$ to be coercive. Because the capped-$\ell_1$ term is bounded above by $\lambda d \theta$, $L$ fails to be coercive whenever there exists a nonzero vector $v \in \mathbb{R}^d$ satisfying $b_i \langle a_i, v \rangle \ge 0$ for all $i = 1, \dots, n$ (for instance, on any linearly separable dataset).
- **Counterexample (`Errata.lean`)**: `errata4_not_isCoercive_sparseLogistic` exhibits $n = d = 1$, $a_0 = e_0$, $b_0 = 1 \in \{-1, 1\}$, where $L(t e_0, t e_0) \le \ln 2 + \lambda \theta$ for all $t \ge 0$ and $L$ is not coercive.
- **Amended statement (`LogisticRegression.lean`)**: `isCoercive_sparseLogisticObjective_iff` proves that $L$ is coercive if and only if for every nonzero $v \in \mathbb{R}^d$ there exists $i \in \{1, \dots, n\}$ with $b_i \langle a_i, v \rangle < 0$, under which full Assumption 3.2 (`isRegularCoupledSplitting_sparseLogistic`) holds.

### Additional Notation & Statement Clarifications

- **Theorem 3.2(ii) (line 1082)**: The displayed bound $\mathcal{O}(\exp(-\omega / \varrho))$ omits the iteration factor $(k - k_0)$ in the exponent; `tiBASAP_rate_theta_mem_Ico` proves both `Optimization.ConvergesRLinearlyTo` and the explicit bound $L(z_k) - L^* \le M \exp(-(\omega / \varrho)(k - k_0))$ for $k > k_0$.
- **Squared Euclidean gradient (Section 4(ii), line 1158)**: For $\varphi_2(x) = \frac{\gamma}{2}\|x\|^2$, line 1158 prints $\nabla \varphi_2(x) = x$ (omitting $\gamma$); `gradient_sqEuclideanPotential` proves $\nabla \varphi_2(x) = \gamma x$.
- **Remark 3.6(iii) (line 631)**: Sequential convergence $L(x_k, y_k) \to L(\bar{x}, \bar{y})$ holds for sequences $(x_k, y_k) \in \mathrm{dom}\,Q$ (`tendsto_realObjectiveL_of_tendsto_mem_effDom`), which is satisfied automatically by all Algorithm 1 and Algorithm 2 iterates (`IsTiBASAPTrace.mem_effDom`).

## Source & Attribution

- **Title**: *Two-step inertial Bregman alternating structure-adapted proximal gradient descent algorithm for nonconvex and nonsmooth problems*
- **Author(s)**: Chenzheng Guo, Jing Zhao
- **Copyright**: Copyright © 2023 Chenzheng Guo, Jing Zhao (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.04208 (`arXiv:2306.04208v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All theorems are proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero additional axioms and zero `sorry`s, using canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (`EuclideanSpace ℝ (Fin d)`, `WithLp 2 (EuclideanSpace ℝ (Fin n) × EuclideanSpace ℝ (Fin m))`, `VariationalAnalysis.innerFrechetSubdiff`, `VariationalAnalysis.innerLimitingSubdiff`, `VariationalAnalysis.HasLocalSubdiffKLAt`, `VariationalAnalysis.IsSubdiffKLFun`, `bregmanDivergence`, `Optimization.erealBregmanDiv`, `Optimization.clusterSet`, and `Optimization.ConvergesRLinearlyTo`):

- **Section 1 & Section 2 (`Basic.lean`, `Defs.lean`)**: Nonconvex, nonsmooth, nonseparable composite problem `(1.1)` (`L(x, y) = f(x) + Q(x, y) + g(y)`), baseline Euclidean algorithms `ASAP` `(1.5)` and `aASAP` `(1.8)`, Fréchet and limiting subdifferentials (Definition 2.1, Remark 2.1), Fermat's rule (Lemma 2.1), the gradient-Lipschitz descent lemma (Lemma 2.2, Eq. (2.1)), the Kurdyka–Łojasiewicz (KŁ) property (Definition 2.2), the uniformized KŁ property on compact sets (Lemma 2.3), convexity and `θ`-strong convexity, and Bregman distances (Section 2.3, Definition 2.4, Eq. (2.2)).
- **Section 3.1 (`Defs.lean`, `Traces.lean`, `Algorithms.lean`)**: Standing Assumption 3.1 (`IsBregmanSplitting`, Eq. (3.1)), Algorithm 1 (`TiBASAP`, Eqs. (3.2)–(3.5)), Algorithm 2 (`Adaptive TiBASAP`, Eqs. (3.8)–(3.11)), global subproblem minimizer attainment and constructive trajectory existence for Algorithms 1 and 2, Remark 3.1 reductions to Eq. (3.6), `aASAP`, and `ASAP`, Remark 3.2 objective monotonicity, dynamic FISTA extrapolation weights (Eq. (3.7)), and Barzilai–Borwein initialization with backtracking line search and finite-step termination (Remarks 3.4–3.5, Eq. (3.12)).
- **Section 3.2 (`Defs.lean`, `Traces.lean`, `Subgradient.lean`, `Convergence.lean`)**: Standing Assumption 3.2 (`IsRegularCoupledSplitting`), Remark 3.6 structural consequences (sublevel and iterate boundedness, partial subdifferential product inclusion, continuity of `L` on `dom Q`), Lemma 3.1 (sufficient decrease, Eq. (3.13), and square-summability of `‖(x_{k+1} - x̂_k, y_{k+1} - ŷ_k)‖`), Lemma 3.2 (explicit subgradient construction and relative error bound), Lemma 3.3 (compactness, constancy of `L`, and criticality of the cluster-point set `ℒ(z_0)`), Theorem 3.1 (finite trajectory length `∑_k ‖z_{k+1} - z_k‖ < ∞` and global convergence of the full sequence to a critical point under the KŁ property), Theorem 3.2 (finite-step optimality for `θ = 1`, R-linear / exponential rate for `θ ∈ [1/2, 1)`, and sublinear polynomial rate `O(((k - k_0)/ϱ)^(-1/(1 - 2θ)))` for `θ ∈ (0, 1/2)`), and the corresponding convergence and rate corollaries for Algorithm 2.
- **Section 4 (`Applications.lean`, `LogisticRegression.lean`)**: Analytical properties of the Itakura–Saito and squared Euclidean Bregman potentials, reformulation, subproblem closed forms, Assumptions 3.1–3.2, and a concrete joint non-vacuity and semialgebraic KŁ witness on `ℝ² × ℝ²` for ball-constrained nonconvex quadratic programming `(4.1)`–`(4.3)`, together with reformulation, exact coercivity characterization, Assumptions 3.1–3.2, and the componentwise closed-form proximal minimizer for sparse capped-`ℓ₁` logistic regression `(4.4)`–`(4.9)`.

The empirical numerical experiments in Section 4 (Tables 1–3 and Figures 1–3 reporting iteration counts, CPU runtimes, and extrapolation counts on randomly generated Gaussian test instances) are empirical benchmarks outside formal mathematical scope.

Four mathematical statement discrepancies in `ABPLM.tex` (`arXiv:2306.04208v1`) are documented with compiling genuine-carrier counterexamples and sharp amended theorems in `## Formalization Notes` and [`Errata.lean`](Papers/arxiv_2306_04208/Errata.lean).

## Module Map

- [`Papers/arxiv_2306_04208/`](Papers/arxiv_2306_04208/): Root umbrella module re-exporting all submodules below.
- [`Papers/arxiv_2306_04208/Basic.lean`](Papers/arxiv_2306_04208/Basic.lean): Euclidean $\ell_2$ product helpers, effective domains, Fréchet/limiting subdifferentials, Fermat's rule, descent lemma, and uniformized KŁ calculus (Section 2.1–2.2).
- [`Papers/arxiv_2306_04208/Defs.lean`](Papers/arxiv_2306_04208/Defs.lean): Strong convexity, Bregman distances, Problem `(1.1)`, and Assumptions 3.1–3.2 (Section 2.3, Section 3).
- [`Papers/arxiv_2306_04208/Traces.lean`](Papers/arxiv_2306_04208/Traces.lean): Remark 3.6 consequences, subproblem objectives, and Algorithm 1–2 trace predicates.
- [`Papers/arxiv_2306_04208/Algorithms.lean`](Papers/arxiv_2306_04208/Algorithms.lean): Subproblem well-posedness, Algorithm 1–2 trajectory existence, Remark 3.1 reductions (Eq. (3.6), `aASAP`, `ASAP`), Remark 3.2 monotonicity, FISTA schedule, and BB backtracking termination.
- [`Papers/arxiv_2306_04208/Subgradient.lean`](Papers/arxiv_2306_04208/Subgradient.lean): Remark 3.6(i) iterate boundedness, Lemma 3.1 sufficient decrease, Lemma 3.2 subgradient relative error, and Lemma 3.3 cluster-point criticality.
- [`Papers/arxiv_2306_04208/Convergence.lean`](Papers/arxiv_2306_04208/Convergence.lean): Theorem 3.1 finite trajectory length and global convergence, Theorem 3.2 KŁ convergence rates, and Algorithm 2 corollaries.
- [`Papers/arxiv_2306_04208/Applications.lean`](Papers/arxiv_2306_04208/Applications.lean): Itakura–Saito and squared Euclidean Bregman potentials, Section 4.1 nonconvex QP `(4.1)`–`(4.3)`, and `ℝ² × ℝ²` semialgebraic KŁ witness.
- [`Papers/arxiv_2306_04208/LogisticRegression.lean`](Papers/arxiv_2306_04208/LogisticRegression.lean): Section 4.2 sparse capped-`ℓ₁` logistic regression `(4.4)`–`(4.9)`, exact coercivity criterion, and closed-form proximal operator.
- [`Papers/arxiv_2306_04208/Errata.lean`](Papers/arxiv_2306_04208/Errata.lean): Compiling genuine-carrier counterexamples and adjusted formulations for the source discrepancies in `## Formalization Notes`.
