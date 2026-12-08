# Distributionally Robust Infinite-Horizon Control (`arXiv:2312.07324`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Distributionally Robust Infinite-horizon Control: from a pool of samples to the design of dependable controllers* by Jean-Sébastien Brouillon, Andrea Martin, John Lygeros, Florian Dörfler, and Giancarlo Ferrari Trecate (`arXiv:2312.07324`).

All mathematical results are proved with zero `sorry`s under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external axiom extensions or conjecture hypotheses.

## Formalization Notes

### Formalization notes (`arXiv:2312.07324`)

All citations refer to the compiled source `main.tex` (`arXiv:2312.07324`). Each entry below records a compiled mathematical claim or proof step that fails under the paper's standing assumptions, together with the formalized counterexample and adjusted formulation.

### 1. Proposition 2: Strict Inequality vs. Non-Strict Lower Bound (`main.tex:851–863`, Appendix D `main.tex:1726–1772`)

- **Compiled claim**: Proposition 2 asserts that if the average squared distance from the empirical samples to the polytope boundary $\partial \bm{\Xi}$ satisfies $\frac{1}{N} \sum_{i \in [N]} \min_{\tilde{\bm{\xi}} \in \partial \bm{\Xi}} \|\bm{\xi}_T^{(i)} - \tilde{\bm{\xi}}\|_2^2 > \epsilon$, then the shadow cost $\lambda^\star(Q)$ is strictly greater than $\lambda_{\max}(Q)$ for every positive semidefinite $Q$. In Appendix D (`main.tex:1745`), the proof also uses the inclusion $\mathbb{B}_{\Delta\epsilon}(\mathbb{Q}^\star) \subseteq \mathbb{B}_{\epsilon + \Delta\epsilon}(\widehat{\mathbb{P}})$.
- **Note**:
  1. Strict inequality $\lambda^\star(Q) > \lambda_{\max}(Q)$ can fail even for a positive definite matrix $Q$: on $\bm{\Xi} = [-2, 2] \subset \mathbb{R}$ with $N = 1$, $\bm{\xi}_T^{(1)} = 0$, $\epsilon = 1 < 4 = \mathrm{dist}(0, \partial\bm{\Xi})^2$, and $Q = [1] \succ 0$, one has $\mathcal{R}_{\epsilon}(Q) = \epsilon$ for $\epsilon \in [0, 4]$ and hence $\lambda^\star(Q) = 1 = \lambda_{\max}(Q)$. Formalized in `Papers.arxiv_2312_07324.exists_counterexample_prop2_strict_gt` (`ShadowCost.lean`).
  2. For squared type-2 Wasserstein distance $W_2^2$, the triangle inequality holds for $W_2$ rather than $W_2^2$, so $\mathbb{B}_{\Delta\epsilon}(\mathbb{Q}^\star) \not\subseteq \mathbb{B}_{\epsilon + \Delta\epsilon}(\widehat{\mathbb{P}})$ in general.
- **Formalization**: Replacing strict $>$ with non-strict $\lambda^\star(Q) \ge \lambda_{\max}(Q)$ (which is the exact inequality used in Lemma 3) holds for all symmetric $Q$. `Papers.arxiv_2312_07324.prop2_shadowCost_ge_maxEigenvalue` (`ShadowCost.lean`) proves this directly via a uniform interior probability mass lower bound and symmetric $\pm t w_{\max}$ coupling perturbations (whose quadratic transport cost is additive by the parallelogram identity).

### 2. Lemma 6: Shared-$(\rho, \tau)$ LMI vs. Row-Wise Individual CVaR Constraints (`main.tex:1028–1055`, Appendix G `main.tex:2166–2196`)

- **Compiled claim**: Lemma 6 states that the row-wise individual CVaR constraints of Eq. (13) (requiring $\sup_{\mathbb{Q} \in \mathbb{B}_\epsilon} \operatorname{CVaR}_\gamma(G_j^\top \bm{\Phi} \bm{\xi}_T - g_j) \le 0$ for each $j \in [J]$) are equivalent to the single shared-$(\rho, \tau)$ LMI system Eq. (22).
- **Note**: Eq. (22) shares a single pair $(\rho, \tau)$ across all $j \in [J+1]$, which is strictly stronger than enforcing each row $j$ separately. On $\bm{\Xi} = [-20, 20]^2$, $N = 2$, $J = 2$, $\bm{\xi}_T^{(1)} = (1, -10)$, $\bm{\xi}_T^{(2)} = (-10, 1)$, $\gamma = 3/5$, $\epsilon = 1/100$, $\bm{\Phi} = I$, $G = [e_1, e_2]$, $g = (1/2, 1/2)$, every row-wise individual CVaR constraint holds, whereas both Eq. (22) and the joint CVaR constraint fail. Formalized in `Papers.arxiv_2312_07324.exists_counterexample_lemma6_individual_vs_joint` (`LinearDRO.lean`).
- **Formalization**:
  - `Papers.arxiv_2312_07324.lemma6_jointCVaRSafe_iff_sharedLMI` (`LinearDRO.lean`) proves exact equivalence between Eq. (22) and the joint CVaR safety constraint $\sup_{\mathbb{Q} \in \mathbb{B}_\epsilon} \operatorname{CVaR}_\gamma(\max_{j \in [J]} (G_j^\top \bm{\Phi} \bm{\xi}_T - g_j)) \le 0$.
  - `Papers.arxiv_2312_07324.lemma6_sharedLMI_implies_individualCVaRSafe` proves that Eq. (22) implies the row-wise constraints Eq. (13).
  - `Papers.arxiv_2312_07324.lemma6_individualCVaRSafe_iff_perRowLMI` proves exact equivalence between Eq. (13) and $J$ independent $J=1$ LMIs with row-specific $(\rho_j, \tau_j)$.
  - Accordingly, in Theorem 7 (`thm7_drinc_global_optimality`, `ControlDesign.lean`), global optimality of the DRInC SDP holds over all achievable FIR maps satisfying the joint CVaR constraint equivalent to Eq. (22), while every feasible solution also satisfies the individual CVaR constraints Eq. (13).

### 3. Proposition 1: Division by $4\lambda$ at $\lambda = 0$ (`main.tex:804–816`)

- **Compiled claim**: Eq. (15) writes the dual infimum over $\lambda \ge 0$ while dividing by $4\lambda$ in $\|a_j\|_2^2 / (4\lambda)$, $\kappa_{ij}^\top H H^\top \kappa_{ij} / (4\lambda)$, and $a_j^\top H^\top \kappa_{ij} / (2\lambda)$.
- **Note**: For sufficiently large $\epsilon$ on a bounded polytope, the dual infimum is attained strictly at $\lambda = 0$, where the literal $1/(4\lambda)$ expression is undefined, while restricting to $\lambda > 0$ yields a strictly larger value at every feasible point. On $\bm{\Xi} = [-1, 2] \times [-1, 3]$, $N = 2$, $\epsilon = 100$, $a_1 = (1, 2)$, $b_1 = 1/5$, the risk equals $41/5$, which is attained at $\lambda = 0$ in the Schur-complement LMI form but strictly exceeded for every $\lambda > 0$. Formalized in `Papers.arxiv_2312_07324.exists_counterexample_prop1_literal_lambda_zero` (`LinearDRO.lean`).
- **Formalization**: Expressing Eq. (15b) in Schur-complement LMI form (`PiecewiseLinearLMIFeasible`, matching the form subsequently used in Lemma 6) handles $\lambda = 0$ and $\lambda > 0$ uniformly and attains the exact risk (`Papers.arxiv_2312_07324.prop1_piecewiseLinearRisk_eq_sInf`, `LinearDRO.lean`).

### 4. Section 2.2: Closed-Loop $(2, 2)$ Transfer Block (`main.tex:505`)

- **Compiled claim**: In the displayed closed-loop transfer-function equation (`main.tex:505`), the $(2,2)$ block $\bm{\Phi}_{uv}(z)$ is printed as $\bm{\Phi}_{uw}(z) + z\bm{K}(z)$.
- **Note**: From $u = \bm{K}(C x + v)$ and $x = \bm{\Phi}_{xw} w + \bm{\Phi}_{xv} v$, one obtains $\bm{\Phi}_{uv}(z) = \bm{K}(z)(C \bm{\Phi}_{xv}(z) + I)$, which disagrees with $\bm{\Phi}_{uw}(z) + z\bm{K}(z)$ (for example, when $A = 0$ and $B = C = K = 1$). Formalized in `Papers.arxiv_2312_07324.exists_counterexample_L505_transfer` (`SLS.lean`).
- **Formalization**: `Papers.arxiv_2312_07324.closedLoop_uv_transfer_eq` (`SLS.lean`) proves that $\bm{\Phi}_{uv} = \bm{K}(C \bm{\Phi}_{xv} + I)$ reproduces the closed-loop input $u = \bm{\Phi}_{uw} w + \bm{\Phi}_{uv} v$ and satisfies the achievability identity $(zI - A)\bm{\Phi}_{xv} - B\bm{\Phi}_{uv} = 0$.

### 5. Proposition 8 & Assumption 3: Controller Output Timing and Handover Transient (`main.tex:700–702`, Appendix A `main.tex:1370–1424`)

- **Compiled claims**:
  1. Proposition 8 (`main.tex:1383–1386, 1423`) constructs matrices $(\bm{A}_K, \bm{B}_K, \bm{C}_K)$ with state buffer storing $\delta_{t-T+1}, \dots, \delta_t$ and $y_{t-T}, \dots, y_t$.
  2. Assumption 3 (`main.tex:700–702`) initializes the system with an external controller for $t < T$ and applies $\bm{\pi}(\bm{\Phi})$ for $t \ge T$ assuming the FIR map Eq. (10) holds for all $t \ge T$.
- **Discrepancies**:
  1. Because the state update $x_K(t+1) = \bm{A}_K x_K(t) + \bm{B}_K y_t$ loads the current measurement $y_t$ and computes $\delta_t$ into $x_K(t+1)$, using the strictly causal output law $u_t = \bm{C}_K x_K(t)$ fails to match Eq. (10) at $t = T$ even for an achievable $n = m = p = T = 1$ system (`Papers.arxiv_2312_07324.exists_counterexample_prop8_naive_output`, `SLSController.lean`).
  2. Handing over from an arbitrary external controller at $t = T$ with zeroed controller state $x_K(T) = 0$ can violate Eq. (10) at $t = T$ (`Papers.arxiv_2312_07324.exists_counterexample_assump3_handover`, `SLSController.lean`).
- **Adjusted formulations**:
  - `Papers.arxiv_2312_07324.prop8_closedLoop_eq_fir` (`SLSController.lean`) proves that with output law $u_t = \bm{C}_K x_K(t+1)$ and $x_K(0) = 0$, the closed-loop trajectory matches Eq. (10) for all $t \ge T$ (for arbitrary $x_0$).
  - `Papers.arxiv_2312_07324.prop8_handover_eq_fir_of_two_mul_T` (`SLSController.lean`) proves that after handover at $t = T$ with $x_K(T) = 0$, the closed-loop trajectory matches Eq. (10) for all $t \ge 2T$.

## Source & Attribution

- **Title**: *Distributionally Robust Infinite-horizon Control: from a pool of samples to the design of dependable controllers*
- **Author(s)**: Jean-Sébastien Brouillon, Andrea Martin, John Lygeros, Florian Dörfler, Giancarlo Ferrari Trecate
- **Copyright**: Copyright © 2023 Jean-Sébastien Brouillon, Andrea Martin, John Lygeros, Florian Dörfler, Giancarlo Ferrari Trecate (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.07324 (`arXiv:2312.07324v2`); arXiv math.OC
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Architecture

Every compiled definition, assumption, lemma, proposition, theorem, and corollary of `main.tex` is formalized inside `namespace Papers.arxiv_2312_07324`, built over canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (including the paper-independent quadratic Wasserstein strong duality module `PaperLib.Optimization.WassersteinDRO.QuadraticDualityExt`). Numerical simulation plots and empirical benchmark curves in Section 4 are not formal theorems and are outside formal proof scope, while the Section 4 double-integrator dynamical system itself is formalized and verified as an explicit joint non-vacuity witness for Theorem 7 (`exists_doubleIntegrator_drinc_witness`).

### Module Map

| Module | Contents |
|---|---|
| `Papers/arxiv_2312_07324/` | Top-level re-export of all paper modules |
| `Papers/arxiv_2312_07324/Defs.lean` | Polyhedral support `polyhedralSupport`, `polyBoundary`, `IsFullDimPolytope` (Assump. 2), empirical measure `empiricalNoiseMeasure`, squared type-2 Wasserstein ball `wassersteinBall`, `quadRisk`, `maxEigenvalue`, and block LMI / Schur-complement equivalences |
| `Papers/arxiv_2312_07324/SLS.lean` | FIR system-level synthesis responses (`FIRSystemResponse`), Laurent/coefficient/matrix achievability equivalence (Proposition 9), and closed-loop transfer-block identity (`closedLoop_uv_transfer_eq`) |
| `Papers/arxiv_2312_07324/SLSController.lean` | State-space controller realization `(A_K, B_K, C_K)` (Proposition 8), external-controller handover at $t \ge 2T$ (Assumption 3), and stationary Cesàro expected cost convergence (`stationary_cesaro_cost_tendsto`) |
| `Papers/arxiv_2312_07324/LinearDRO.lean` | Piecewise-linear Wasserstein DRO strong duality (Proposition 1) and distributionally robust CVaR safety constraint LMI reformulations (Lemma 6), with joint vs. individual CVaR separation witnesses |
| `Papers/arxiv_2312_07324/ShadowCost.lean` | Concavity of `quadRisk` in $\epsilon$, shadow cost `shadowCost` (Eq. (17)), and repaired lower bound $\lambda^\star(Q) \ge \lambda_{\max}(Q)$ (Proposition 2) with sharpness counterexample |
| `Papers/arxiv_2312_07324/QuadraticDRO.lean` | Semi-infinite dual upper bound and tightness (Proposition 10), SDP convex relaxation and exactness (Lemma 3), unbounded-support specialization (Corollary 4), and 2D non-vacuity witness |
| `Papers/arxiv_2312_07324/ControlDesign.lean` | Schur-complement epigraph and $\eta \to 0$ limit (Lemma 5), DRInC SDP achievability/safety/global optimality (Theorem 7), and Section 4 double-integrator joint witness |

### Theorem Correspondence

| Paper Result (`main.tex`) | Lean Declaration (`Papers.arxiv_2312_07324`) |
|---|---|
| Stationary infinite-horizon cost (Eq. (11), Assump. 1) | `stationary_cesaro_cost_tendsto` |
| Proposition 1 (`prop:cvar_original_deterministic_constraint_bounded_support`) | `prop1_piecewiseLinearRisk_eq_sInf`, `prop1_piecewiseLinearRisk_le_iff_exists_lmi` |
| Proposition 2 (`prop:lambda_is_big_enough_if_support_is`) | `prop2_shadowCost_ge_maxEigenvalue`, `exists_counterexample_prop2_strict_gt`, `exists_prop2_strict_gt_witness` |
| Lemma 3 (`coro:quad_dro_prob_is_limit_linear`) | `lemma3_quadRisk_le_sInf`, `lemma3_quadRisk_eq_sInf_of_dualOpt_ge`, `lemma3_quadRisk_eq_sInf_of_shadowCost_ge`, `lemma3_quadRisk_eq_sInf_of_avgBoundarySqDist` |
| Corollary 4 (`cor_drinc_cost`) | `cor4_unbounded_quadRisk_eq_sInf`, `cor4_sdpFeasible_iff_unbounded_of_zero` |
| Lemma 5 (`lem:drinc_cost`) | `lemma5_quadRisk_eq_sInf_Q`, `lemma5_tendsto_quadRisk_add_abs_eta`, `lemma5_drinc_cost_eq`, `lemma5_argmin_equiv` |
| Lemma 6 (`lem:drinc_constraints`) | `lemma6_jointCVaRSafe_iff_sharedLMI`, `lemma6_sharedLMI_implies_individualCVaRSafe`, `lemma6_individualCVaRSafe_iff_perRowLMI`, `exists_counterexample_lemma6_individual_vs_joint` |
| Theorem 7 (`thm:drinc`) | `thm7_drinc_achievable_safe_and_bound`, `thm7_drinc_controller_realization`, `thm7_drinc_global_optimality`, `thm7_drinc_global_optimality_of_avgBoundarySqDist`, `exists_doubleIntegrator_drinc_witness` |
| Proposition 8 (`prop:controller_implementation`, App. A) | `prop8_closedLoop_eq_fir`, `prop8_handover_eq_fir_of_two_mul_T` |
| Proposition 9 (App. B, `eq:achievability_constraints_matrix`) | `prop9_laurentAchievable_iff_coeffAchievable`, `prop9_matrixAchievable_iff_coeffAchievable`, `prop9_laurentAchievable_iff_matrixAchievable` |
| Proposition 10 (`prop:quad_dro_prob_is_limit_linear`, App. E) | `prop10_quadRisk_le_sInf`, `prop10_quadRisk_eq_sInf_of_dualOpt_ge`, `prop10_quadRisk_eq_sInf_of_shadowCost_ge` |

See `## Formalization Notes` for mathematical discrepancies identified in the source preprint together with their formalized counterexamples and adjusted formulations.
