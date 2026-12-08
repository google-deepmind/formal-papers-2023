# Linear Quadratic Dual Control (`arXiv:2312.06014`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Anders Rantzer, *Linear Quadratic Dual Control* (`arXiv:2312.06014v2`, updated 2024-05-31, source `main.tex`).

## Scope

- All definitions, intermediate lemmas, main theorems, remarks, parameter-selection bounds, intended-domain non-vacuity witnesses, and formalization notes counterexamples are formalized in Lean 4 under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero additional axioms.
- Every formalizable mathematical definition, lemma, proposition, theorem, corollary, and remark in Sections 2–6 and the Appendix of `main.tex` is covered:
  - **Section 2 (`Notation`)**: weighted quadratic forms $|x|_A^2 = x^\top A x$ (`quadForm`) and block-matrix Schur-complement / quadratic gain minimization (`schurComplementBlock`, `blockQuadGain`, `optimalBlockGain`).
  - **Section 3 (`A Data-driven Riccati Equation`)**: standard discrete-time algebraic Riccati equation (`IsStandardDARE`), Q-function Riccati equation (`IsQRiccatiSol`), their algebraic equivalence and uniqueness, empirical state-input and cross-covariance matrices (`empCov`, `empCrossCov`), the data-driven Riccati equation (`IsDataDrivenRiccatiSol`), and its equivalence with the certainty-equivalence Q-Riccati equation (`isDataDrivenRiccatiSol_iff_isQRiccatiSol`).
  - **Section 4 (`Problem formulation`)**: recursive covariance updates (`empCov_succ`, `empCrossCov_succ`), positive definiteness of $\Sigma_t$ (`posDef_empCov`), the stabilizable cost-bounded model class $\mathcal{M}_\beta$ (`InModelClass`), and the disturbance-covariance matrix $\begin{bmatrix} \Sigma_t^{wx} & \Sigma_t^{wu} \end{bmatrix}$ (`empDistCov`, `empDistCov_eq_sub`).
  - **Section 5 (`Main Results`)**:
    - **Theorem 1 (`thm:dataRic`)**: `dataDriven_riccati_single_step_bound` — existence of a solution $Q_t \succeq I$ to the data-driven Riccati equation with minimizer $K_t = -(Q_t^{uu})^{-1} Q_t^{ux}$ and single-step Bellman bound $I + K_t^\top K_t + (A + B K_t)^\top P (A + B K_t) \preceq [1 - 2\beta^2 \rho(\rho+2)]^{-1} P$.
    - **Remark 1**: `norm_model_error_iff_norm_distCov` — equivalence between $\|\begin{bmatrix} A & B \end{bmatrix} - \hat\Sigma_t \Sigma_t^{-1}\| \le \rho$ and $\|\begin{bmatrix} \Sigma_t^{wx} & \Sigma_t^{wu} \end{bmatrix} \Sigma_t^{-1}\| \le \rho$.
    - **Remark 2**: `optimalGain_lyapunov_eq`, `certaintyEquivalence_lyapunov_eq`, and `dataDriven_riccati_exact_limit_at_zero` — closed-loop Lyapunov equations for $\bar K$ and $K_t$, and exact recovery of the optimal Riccati identity at $\rho = 0$.
    - **Corollary 2 (`thm:main`)**: `adaptive_lqr_single_step_dissipation` and `adaptive_lqr_finite_l2_gain` — finite $\ell_2$-gain bound $\sum_{t=t_0}^{T-1}(|x_t|^2 + |K_t x_t|^2) \le \alpha^{-1}|x_{t_0}|_P^2 + \frac{\gamma^2}{\alpha}\sum_{t=t_0}^{T-1}|B\epsilon_t + w_t|^2$ under the repaired regime hypotheses $\beta < \gamma$, $2\beta^2\rho(\rho+2) < 1$, $t_0 \le T$, and $\alpha > 0$ (see `## Formalization Notes`).
  - **Section 6 (`Concluding remarks`)**: `exists_robust_gain_parameters` — existence of $\rho > 0$ and $\gamma > \beta$ achieving $[1 - 2\beta^2 \rho(\rho+2)]^{-1} < 1 + \beta^{-2}$ and $\alpha(\beta, \rho, \gamma) > 0$ for every $\beta > 1$.
  - **Appendix (`Proofs`)**:
    - **Lemma 3 (`lem:Ricpert0`)**: `riccati_perturbation_bound` (with the required $P \preceq \beta^2 I$ hypothesis; see `## Formalization Notes`) and `tildeSigma_transpose_mul_self_le`.
    - **Lemma 4 (`lem:Ricsol`)**: `existsUnique_qRiccatiSol_of_matrix_ineq` — existence and uniqueness of a solution $I \preceq Q \preceq \bar Q$ to the Q-Riccati equation from a stabilizing matrix inequality.

## Module Structure

| Module | Contents |
| --- | --- |
| [`Papers/arxiv_2312_06014/`](Papers/arxiv_2312_06014/) | Public root module re-exporting all formalization submodules. |
| [`Papers/arxiv_2312_06014/Defs.lean`](Papers/arxiv_2312_06014/Defs.lean) | Quadratic forms, Schur complements, standard and Q-Riccati equations, model class $\mathcal{M}_\beta$, empirical covariances, and data-driven Riccati equation. |
| [`Papers/arxiv_2312_06014/RiccatiPerturbation.lean`](Papers/arxiv_2312_06014/RiccatiPerturbation.lean) | Appendix Lemma 3 (`riccati_perturbation_bound`), spectral-norm covariance bound (`tildeSigma_transpose_mul_self_le`), and Appendix Lemma 4 (`existsUnique_qRiccatiSol_of_matrix_ineq`). |
| [`Papers/arxiv_2312_06014/MainResults.lean`](Papers/arxiv_2312_06014/MainResults.lean) | Theorem 1 (`dataDriven_riccati_single_step_bound`), Remarks 1–2, Corollary 2 (`adaptive_lqr_finite_l2_gain`), and Section 6 parameter existence (`exists_robust_gain_parameters`). |
| [`Papers/arxiv_2312_06014/CounterexamplesAndWitnesses.lean`](Papers/arxiv_2312_06014/CounterexamplesAndWitnesses.lean) | Non-vacuity witness on a 2-state 1-input system in $\mathcal{M}_2$ and compiling counterexamples for the two items in `## Formalization Notes`. |
| `## Formalization Notes` | Documentation of two omitted hypotheses in `main.tex`, with formal counterexamples and amended statements. |

## Formalization Notes

The notes below record discrepancies identified while formalizing Anders Rantzer, *Linear Quadratic Dual Control* (`arXiv:2312.06014v2`, source `main.tex`).

### 1. Omitted upper bound $P \preceq \beta^2 I$ in Lemma 3 (`lem:Ricpert0`)

- **Source location**: `main.tex`, Appendix, Lemma 3 (`lem:Ricpert0`, lines 459–475).
- **Note**: The statement of Lemma 3 assumes $\beta, \rho > 0$, positive semidefinite matrices $\Sigma, P, Q$ with $I \preceq Q \preceq \beta^2 I$, $(\hat\Sigma - \tilde\Sigma)^\top P (\hat\Sigma - \tilde\Sigma) = \Sigma(Q - I)\Sigma$, and $\tilde\Sigma^\top \tilde\Sigma \preceq \rho^2 \Sigma^2$, and concludes
  $$\hat\Sigma^\top P \hat\Sigma \preceq \Sigma Q \Sigma + \bigl(\beta^2 \rho(\rho + 2) - 1\bigr)\Sigma^2.$$
  No upper bound is placed on $P$ in the lemma statement, even though line 474 of the proof explicitly invokes $P \preceq \beta^2 I$ (which holds in Theorem 1 because $P$ is the Riccati solution for $(A, B) \in \mathcal{M}_\beta$, but does not follow from the hypotheses stated in Lemma 3 alone).
- **Counterexample**: Take $n = m = 1$, $\beta = 2$, $\rho = 1$, $\Sigma = I_2$, $Q = I_2$, $\hat\Sigma = \tilde\Sigma = \begin{bmatrix} 1 & 0 \end{bmatrix}$, and $P = [100]$. Every stated hypothesis of Lemma 3 holds: $\Sigma, P, Q \succeq 0$, $I_2 \preceq Q \preceq 4 I_2$, $(\hat\Sigma - \tilde\Sigma)^\top P (\hat\Sigma - \tilde\Sigma) = 0 = \Sigma(Q - I_2)\Sigma$, and $\tilde\Sigma^\top \tilde\Sigma = \mathrm{diag}(1, 0) \preceq I_2 = \rho^2 \Sigma^2$. However,
  $$\hat\Sigma^\top P \hat\Sigma = \begin{bmatrix} 100 & 0 \\ 0 & 0 \end{bmatrix} \npreceq \begin{bmatrix} 12 & 0 \\ 0 & 12 \end{bmatrix} = \Sigma Q \Sigma + \bigl(2^2 \cdot 1 \cdot 3 - 1\bigr)\Sigma^2.$$
  Formalized in [`counterexample_riccati_perturbation_without_P_upper_bound`](Papers/arxiv_2312_06014/CounterexamplesAndWitnesses.lean).
- **Formalized statement**: Adding the hypothesis $P \preceq \beta^2 I$ yields the true inequality, formalized in [`riccati_perturbation_bound`](Papers/arxiv_2312_06014/RiccatiPerturbation.lean).

### 2. Omitted regime constraint $\gamma > \beta$ in Corollary 2 (`thm:main`)

- **Source location**: `main.tex`, Section 5, Corollary 2 (`thm:main`, lines 264–282, proof lines 552–565).
- **Note**: Corollary 2 states that if $(A, B) \in \mathcal{M}_\beta$, $\beta, \rho, \gamma > 0$, $\|\begin{bmatrix} A & B \end{bmatrix} - \hat\Sigma_t \Sigma_t^{-1}\| \le \rho$ for $t \ge t_0$, and
  $$\alpha := \beta^2 + \frac{1}{1 - \beta^2/\gamma^2}\left(1 - \frac{\beta^2}{1 - 2\beta^2 \rho(\rho + 2)}\right) > 0,$$
  then
  $$\sum_{t=t_0}^{T-1} \bigl(|x_t|^2 + |K_t x_t|^2\bigr) \le \alpha^{-1}|x_{t_0}|_P^2 + \frac{\gamma^2}{\alpha}\sum_{t=t_0}^{T-1}|B\epsilon_t + w_t|^2.$$
  The proof (line 557) bounds $(I - \gamma^{-2} P)^{-1} \preceq (1 - \beta^2 / \gamma^2)^{-1} I$, which requires $\gamma > \beta$ (as well as $2\beta^2 \rho(\rho + 2) < 1$ from Theorem 1 and $t_0 \le T$). When $0 < \gamma < \beta$, both $1 - \beta^2/\gamma^2 < 0$ and $1 - \beta^2/[1 - 2\beta^2\rho(\rho+2)] < 0$, so their product is positive and $\alpha > 0$ still holds while the $\ell_2$-gain bound fails.
- **Counterexample**: Take $n = m = 1$, $A = [0]$, $B = [0]$, $\beta = 3$, $P = [1]$, $\rho = 0$, $\gamma = 1/2$, $\lambda = 1/2$, $\Sigma_0 = I_2$, $t_0 = 0$, $T = 1$, $x_0 = [1]$, and $x_t = u_t = \epsilon_t = w_t = [0]$ for $t \ge 1$ (with $u_0 = \epsilon_0 = w_0 = [0]$ and $Q_t = I_2$). Then $(A, B) \in \mathcal{M}_3$ with $1 \preceq Q_t \preceq 9 I_2$, $\hat\Sigma_t = 0$ for all $t$, $\|\begin{bmatrix} A & B \end{bmatrix} - \hat\Sigma_t \Sigma_t^{-1}\| = 0 \le \rho$, and $\alpha = 9 + \frac{1}{-35}(-8) = \frac{323}{35} > 0$, yet
  $$\sum_{t=0}^{0}\bigl(|x_t|^2 + |K_t x_t|^2\bigr) = 1 > \frac{35}{323} = \alpha^{-1}|x_0|_P^2 + \frac{\gamma^2}{\alpha}\sum_{t=0}^{0}|B\epsilon_t + w_t|^2.$$
  Formalized in [`counterexample_adaptive_lqr_gain_without_gamma_gt_beta`](Papers/arxiv_2312_06014/CounterexamplesAndWitnesses.lean).
- **Formalized statement**: Adding $\beta < \gamma$, $2\beta^2 \rho(\rho + 2) < 1$, and $t_0 \le T$ yields the true $\ell_2$-gain bound, formalized in [`adaptive_lqr_finite_l2_gain`](Papers/arxiv_2312_06014/MainResults.lean).

## Source & Attribution

- **Title**: *Linear Quadratic Dual Control*
- **Author(s)**: Anders Rantzer
- **Copyright**: Copyright © 2023 Anders Rantzer (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.06014v2 (`arXiv:2312.06014v2`); arXiv math.OC (submitted 2023-12-10, updated 2024-05-31)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
