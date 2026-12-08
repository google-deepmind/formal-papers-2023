# State estimation for control: an approach for output-feedback stochastic MPC

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Mohammad S. Ramadan, Robert R. Bitmead, and Ke Huang**, *State estimation for control: an approach for output-feedback stochastic MPC*, `arXiv:2303.00873v1` (2023).

## Overview and Scope

This formalization covers all mathematical definitions, propositions, lemmas, theorems, corollaries, and proofs in `SE4MPC.tex` (`arXiv:2303.00873v1`), together with exact parameter and feasibility verifications for the paper's numerical examples and formal counterexamples for three mathematical discrepancies in Section 5.2 (detailed in [Formalization Notes](#formalization-notes)). All results are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no `sorry`s and no additional axioms.

The closed-loop Monte Carlo trajectories, gridded value-iteration approximations, and simulation plots in Section 6 (Examples 1–2 and the closed-loop Kalman-filter simulation figures in Example 3) are empirical numerical experiments rather than mathematical theorems; the analytical sample-complexity verification (`M = 135` for `L = 400`, `ε = 0.3`, `α = 0.1`, `δ = 0.01`) and the DC-DC converter model and tightened polyhedral feasibility check in Example 3 are formalized.

## Module Map

All declarations live inside `namespace Papers.arxiv_2303_00873` under [`Papers/arxiv_2303_00873/`](Papers/arxiv_2303_00873/):

- [`Papers/arxiv-2303.00873/CandidateState.lean`](Papers/arxiv_2303_00873/CandidateState.lean) — **Sections 2–3**: discrete-time closed-loop (`x'_k`) and open-loop-controlled (`x''_k`) state rollouts, finite-horizon trajectory cost `J`, empirical constraint satisfaction rates (`\hat{\beta}_k`, `\hat{\lambda}_k`) and empirical cost `J_c^M`, expected candidacy cost `J_c(x'_0)` with its Fubini product factorization, feasible particle set `\mathbb{X}_0^\epsilon`, optimal candidate state `x_0^\star`, full-state causal design cost `J_{\mathrm{des}}` over integrable causal policies, Compiled Proposition 1 (sample-mean comparison), Compiled Proposition 2 (`J_{\mathrm{des}}(z) \le J_c^\star` for a point-mass initial distribution), and Compiled Proposition 3 (`J_{\mathrm{des}}(z) = J_c^\star` in the deterministic zero-disturbance regime).
- [`Papers/arxiv-2303.00873/SampleComplexity.lean`](Papers/arxiv_2303_00873/SampleComplexity.lean) — **Section 4**: finite-sample feasible set `\mathbb{X}_0^{\alpha,M}`, unified event-family formulation `G_k(x'_0, \Lambda)`, Compiled Lemma 1 (Hoeffding's concentration inequality), Compiled Theorem 1 (showing `M \ge \frac{1}{2(\epsilon-\alpha)^2}\log(L/\delta)` guarantees `\mathbb{P}(\mathbb{X}_0^{\alpha,M} \subseteq \mathbb{X}_0^\epsilon) \ge 1 - \delta`), and verification of `M = 135`.
- [`Papers/arxiv-2303.00873/LinearTrajectories.lean`](Papers/arxiv_2303_00873/LinearTrajectories.lean) — **Section 5.1**: linear state-space dynamics `x_{k+1} = F x_k + G u_k + w_k`, closed-loop matrix `F_K = F + G K`, impulse-response matrix `\Psi_{k-1}`, explicit affine trajectory expansions for `x'_k` and `x''_k`, mean-error decomposition (`\hat{x}'_k, \hat{x}''_k` and zero-mean `\tilde{x}'_k, \tilde{x}''_k`), and integrability/expectation identities.
- [`Papers/arxiv-2303.00873/LinearQuadratic.lean`](Papers/arxiv_2303_00873/LinearQuadratic.lean) — **Section 5.1 & Appendix**: quadratic stage cost, weighting matrices `\mathcal{A}_1` and `\mathcal{A}_2`, symmetry and positive semidefiniteness of `\mathcal{A}_1`, and the quadratic candidacy cost reduction `J_c(x'_0) = (x'_0)^T \mathcal{A}_1 x'_0 + (\hat{x}''_0)^T \mathcal{A}_2 x'_0 + C_1`.
- [`Papers/arxiv-2303.00873/LinearQuadraticLQR.lean`](Papers/arxiv_2303_00873/LinearQuadraticLQR.lean) — **Section 5.1 (Compiled Corollary 1)**: time-varying unconstrained finite-horizon LQR feedback gain `K_k`, proof that the conditional mean `\hat{x}''_0` globally minimizes `J_c(x'_0)` when `Q \succeq 0`, `R \succ 0`, and `Q_N \succeq 0`, and uniqueness of `\hat{x}''_0` under non-degeneracy of `\{K_k F^k\}_{k < N}`.
- [`Papers/arxiv-2303.00873/CovarianceRecursions.lean`](Papers/arxiv_2303_00873/CovarianceRecursions.lean) — **Section 5.2**: prediction covariance recursions `\Sigma'_k`, `\Sigma''_k`, cross-covariance `C_k`, exact open-loop covariance `\Sigma''^{\mathrm{exact}}_k` (agreeing with `\Sigma''_k` for `k \le 2`), one-step-ahead covariances `\Sigma'_1 = \Sigma_w` and `\Sigma''_1 = F \Sigma_0 F^T + \Sigma_w`, quadratic-form nonnegativity, and scalar projection variance identities.
- [`Papers/arxiv-2303.00873/ChanceConstraints.lean`](Papers/arxiv_2303_00873/ChanceConstraints.lean) — **Section 5.2**: Compiled Lemma 2 (Cantelli's one-sided inequality), Compiled Lemma 3 (row-wise Cantelli chance-constraint bound), Compiled Lemma 4 (finite intersection union bound), Compiled Proposition 4, multi-step chance-constraint satisfaction under exact and one-step-ahead covariances, and the polyhedral QP constraint reformulation.
- [`Papers/arxiv-2303.00873/DCDCConverter.lean`](Papers/arxiv_2303_00873/DCDCConverter.lean) — **Section 6 (Example 3)**: DC-DC converter model parameters, positive (semi)definiteness of `Q` and `R`, exact one-step-ahead covariance `(T \Sigma''_1 T^T)_{0,0}`, feasibility witness for `qpPolyhedralFeasible` at `N = 8` and `\epsilon = 0.1`, and numerical verification of `\mathcal{A}_1` and `\mathcal{A}_2`.
- [`Papers/arxiv-2303.00873/ErrataCounterexamples.lean`](Papers/arxiv_2303_00873/ErrataCounterexamples.lean) — Formal counterexamples demonstrating the three mathematical discrepancies documented in [Formalization Notes](#formalization-notes).

## Source & Attribution

- **Title**: *State estimation for control: an approach for output-feedback stochastic MPC*
- **Author(s)**: Mohammad S. Ramadan, Robert R. Bitmead, Ke Huang
- **Copyright**: Copyright © 2023 Mohammad S. Ramadan, Robert R. Bitmead, Ke Huang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.00873 (`arXiv:2303.00873v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

This document records three mathematical discrepancies identified in the compiled LaTeX source `SE4MPC.tex` (`arXiv:2303.00873v1`), together with formal counterexamples in [`ErrataCounterexamples.lean`](Papers/arxiv_2303_00873/ErrataCounterexamples.lean) and the corrected statements formalized in [`ChanceConstraints.lean`](Papers/arxiv_2303_00873/ChanceConstraints.lean) and [`CovarianceRecursions.lean`](Papers/arxiv_2303_00873/CovarianceRecursions.lean).

### 1. Reversed Inequality Direction in Compiled Lemma 3 (`SE4MPC.tex:498`)

- **Source statement (`SE4MPC.tex`, Compiled Lemma 3, line 498)**: For $j = 1, \dots, t$, the lemma states that the probabilistic constraints
  $$\mathbb{P}\big(T(j) x''_k \le \bar{x}(j)\big) \le 1 - \frac{\epsilon}{t}$$
  are satisfied if
  $$T(j) \hat{x}''_k \le \bar{x}(j) - \sqrt{\frac{t - \epsilon}{\epsilon}} \sqrt{T(j) \Sigma''_k T(j)^T}.$$
- **Mathematical issue**: The inequality direction $\le 1 - \epsilon/t$ is reversed; it should be $\ge 1 - \epsilon/t$. The paper's own proof (`SE4MPC.tex`, lines 504–524) upper-bounds the complementary upper-tail probability $\mathbb{P}(T(j) x''_k \ge \bar{x}(j)) \le \epsilon / t$ via Cantelli's inequality, and Compiled Proposition 4 (`SE4MPC.tex`, line 536) explicitly invokes the lower bound $\mathbb{P}(T(j) x''_k \le \bar{x}(j)) \ge 1 - \epsilon / t$.
- **Counterexample (`Papers.arxiv_2303_00873.errata_lemmaSets_direction_counterexample`)**: On the infinite product probability space $\Omega = (\mathrm{Fin}\, 3 \times \mathbb{N}) \to \{0, 1\}$ with i.i.d. uniform Rademacher coordinates driving $x''_0$, $\{w'_s\}$, and $\{w''_s\}$, taking $k = 1$, $t = 1$, $\epsilon = 1/4$, $F = G = K = [1]$, $T = [1]$ ($\mathrm{rank}(T) = 1$), $\bar{x} = [10]$, $\hat{x}_0 = x'_0 = [0]$, $\Sigma_0 = [1] \succ 0$, and $\Sigma_w = [1] \succ 0$, we have $\Sigma''_1 = [2] \succ 0$ and the tightened linear constraint holds ($T \hat{x}''_1 = 0 \le 10 - \sqrt{6}$), whereas $x''_1 \in \{-2, 0, 2\}$ everywhere and thus $\mathbb{P}(T x''_1 \le \bar{x}) = 1 > 3/4 = 1 - \epsilon / t$.
- **Corrected formalization**: `Papers.arxiv_2303_00873.cantelli_row_upperBound` and `Papers.arxiv_2303_00873.prob_row_mulVec_le_of_tightened` in [`ChanceConstraints.lean`](Papers/arxiv_2303_00873/ChanceConstraints.lean) prove the corrected lower bound $1 - \epsilon / t \le \mathbb{P}(\gamma \le b)$.

### 2. Missing Transpose in Closed-Loop State Covariance Recursion (`SE4MPC.tex:463`)

- **Source statement (`SE4MPC.tex`, Section 5.2, line 463)**: The closed-loop prediction covariance recursion is printed as
  $$\Sigma'_{k+1} = (F + G K)\Sigma'_k(F + G K) + \Sigma_w, \quad \Sigma'_0 = 0.$$
- **Mathematical issue**: The right-hand factor $(F + G K)$ is missing its matrix transpose; for $x'_{k+1} = (F + G K) x'_k + w'_k$ with independent zero-mean noise $w'_k$ of covariance $\Sigma_w$, the covariance recursion is
  $$\Sigma'_{k+1} = (F + G K)\Sigma'_k(F + G K)^T + \Sigma_w$$
  (compare the open-loop covariance recursion on line 467, which carries the transposes $F \Sigma''_k F^T + G K \Sigma'_k K^T G^T + \Sigma_w$). When $F + G K$ is non-symmetric, $(F + G K)\Sigma'_k(F + G K) + \Sigma_w$ need not even be symmetric or equal to the true covariance of $x'_{k+1}$.
- **Counterexample (`Papers.arxiv_2303_00873.errata_covX'_transpose_counterexample`)**: On $\Omega = (\mathrm{Fin}\, 2 \times \mathbb{N}) \to \{0, 1\}$ with i.i.d. uniform Rademacher noise $\{w'_t\}$, $F = \begin{pmatrix} 0 & 1 \\ 0 & 0 \end{pmatrix}$, $G = 0$, $K = 0$, $x'_0 = 0$, and $\Sigma_w = I_2 \succ 0$, the printed formula $(F + G K)\Sigma'_1(F + G K) + \Sigma_w = I_2$ disagrees with $\Sigma'_2 = (F + G K)\Sigma'_1(F + G K)^T + \Sigma_w = \mathrm{diag}(2, 1)$: for $c = (1, 0)^T$, $\mathrm{Var}(c^T x'_2) = 2 = c^T \Sigma'_2 c \ne 1 = c^T ((F + G K)\Sigma'_1(F + G K) + \Sigma_w) c$.
- **Corrected formalization**: `Papers.arxiv_2303_00873.covClosedLoopState` and `Papers.arxiv_2303_00873.variance_dotProduct_closedLoopState_eq` in [`CovarianceRecursions.lean`](Papers/arxiv_2303_00873/CovarianceRecursions.lean) use $(F + G K)\Sigma'_k(F + G K)^T + \Sigma_w$ and verify that $\mathrm{Var}(c^T x'_k) = c^T \Sigma'_k c$.

### 3. Omitted Cross-Covariance Term in Open-Loop State Covariance Recursion (`SE4MPC.tex:467`)

- **Source statement (`SE4MPC.tex`, Section 5.2, line 467)**: The open-loop state prediction covariance recursion is printed as
  $$\Sigma''_{k+1} = F \Sigma''_k F^T + G K \Sigma'_k K^T G^T + \Sigma_w, \quad \Sigma''_0 = \Sigma_0.$$
- **Mathematical issue**: For $x''_{k+1} = F x''_k + G K x'_k + w''_k$, the prediction errors satisfy $\tilde{x}''_{k+1} = F \tilde{x}''_k + G K \tilde{x}'_k + w''_k$. Because $x''_k$ depends on $\{x'_0, \dots, x'_{k-1}\}$ through the open-loop control inputs $u''_t = K x'_t$ ($t < k$), $\tilde{x}''_k$ and $\tilde{x}'_k$ are correlated for $k \ge 2$ with cross-covariance $C_k = \mathbb{E}[\tilde{x}''_k (\tilde{x}'_k)^T]$ satisfying $C_0 = C_1 = 0$ and $C_{k+1} = F C_k (F + G K)^T + G K \Sigma'_k (F + G K)^T$. The exact covariance recursion is
  $$\Sigma''^{\mathrm{exact}}_{k+1} = F \Sigma''^{\mathrm{exact}}_k F^T + G K \Sigma'_k K^T G^T + F C_k K^T G^T + G K C_k^T F^T + \Sigma_w.$$
  While $\Sigma''_k = \Sigma''^{\mathrm{exact}}_k$ for $k \le 2$ (including the one-step-ahead covariance $\Sigma''_1 = F \Sigma_0 F^T + \Sigma_w$ in the one-step-ahead prediction equation), for $k \ge 3$ the printed recursion omits $F C_k K^T G^T + G K C_k^T F^T$ and can underpredict $\mathrm{Var}(c^T x''_k)$.
- **Counterexample (`Papers.arxiv_2303_00873.errata_covX''_crossTerm_counterexample`)**: On $\Omega = (\mathrm{Fin}\, 3 \times \mathbb{N}) \to \{0, 1\}$ with i.i.d. uniform Rademacher coordinates driving $x''_0$, $\{w'_t\}$, and $\{w''_t\}$ for $F = G = K = [1]$, $\hat{x}_0 = x'_0 = [0]$, $\Sigma_0 = [1] \succ 0$, and $\Sigma_w = [1] \succ 0$, we have $x''_3 = x''_0 + w''_2 + w''_1 + w''_0 + 3 w'_0 + w'_1$, so $\mathrm{Var}(x''_3) = 14$ (matching `covOpenLoopStateExact` $= 14$), whereas the printed recursion gives $\Sigma''_3 = 10 \ne 14$.
- **Corrected formalization**: `Papers.arxiv_2303_00873.crossCovOpenClosed`, `Papers.arxiv_2303_00873.covOpenLoopStateExact`, `Papers.arxiv_2303_00873.covOpenLoopStateExact_eq_of_le_two`, and `Papers.arxiv_2303_00873.variance_dotProduct_openLoopState_eq_exact` in [`CovarianceRecursions.lean`](Papers/arxiv_2303_00873/CovarianceRecursions.lean) formalize both the paper's recursion $\Sigma''_k$ (matching Compiled Proposition 4 for the one-step-ahead reduction) and the exact cross-covariance-corrected recursion $\Sigma''^{\mathrm{exact}}_k$ with $\mathrm{Var}(c^T x''_k) = c^T \Sigma''^{\mathrm{exact}}_k c$.
