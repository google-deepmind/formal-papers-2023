# Multi/Single-Stage Structured Zero-Gradient-Sum Approach for Prescribed-Time Optimization

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Shuaiyu Zhou, Yiheng Wei, Jinde Cao, and Yang Liu, *"Multi/Single-stage structured zero-gradient-sum approach for prescribed-time optimization"*, `arXiv:2310.18915v1` (2023).

## Formalization Notes

All entries below refer to the compiled LaTeX source of Zhou, Wei, Cao, and Liu, *"Multi/Single-stage structured zero-gradient-sum approach for prescribed-time optimization"*, `arXiv:2310.18915v1` (`root.tex`).

1. **Lemma 1 post-deadline closed-form formula (`arXiv:2310.18915v1`, Section II-A, line 115, Lemma 1)**
   - **Source statement**: Lemma 1 states that if $\dot{V}(x, t) = -\left(\kappa + 2 \frac{\dot{\varrho}(t; t_0, T)}{\varrho(t; t_0, T)}\right) V(x, t)$ for $t \in [t_0, +\infty)$, then
     $$V(x, t) = \varrho^{-2}(t; t_0, T) e^{-\kappa(t - t_0)} V(x(t_0), t_0), \qquad t \in [t_0, +\infty),$$
     and $V$ satisfies Eq. (3) ($V(x, t) \equiv 0$ on $[t_0 + T, \infty)$).
   - **Note**: Definition 1 defines $\varrho(t; t_0, T) = 1$ for $t \ge t_0 + T$. Consequently, on $[t_0 + T, \infty)$ the right-hand side evaluates to $e^{-\kappa(t - t_0)} V(x(t_0), t_0) > 0$ whenever $V(x(t_0), t_0) > 0$, rather than vanishing identically.
   - **Lean counterexample**: [`lemma1_post_deadline_formula_counterexample`](Papers/arxiv_2310_18915/PrescribedTime.lean) proves under all standing parameter hypotheses ($0 \le t_0$, $0 < T$, $0 < h$, $0 < \kappa$, $0 < V_0$) that $\varrho(t; t_0, T)^{-2} e^{-\kappa(t - t_0)} V_0 > 0$ for every $t \ge t_0 + T$, and hence does not satisfy `IsPrescribedTimeStable t₀ T`.
   - **Formalized statement**: [`prescribedTimeStable_of_deriv_eq`](Papers/arxiv_2310_18915/PrescribedTime.lean) proves the closed-form identity on $[t_0, t_0 + T)$, deduces $W(t_0 + T) = 0$ by continuity and $W(t) = 0$ on $[t_0 + T, \infty)$ via two-sided Gronwall bounds (without assuming nonnegativity of $W$), and establishes `IsPrescribedTimeStable t₀ T W`.

2. **Theorem 1 Stage 2 Lyapunov reference time (`arXiv:2310.18915v1`, Section III-C, line 451, Theorem 1)**
   - **Source statement**: At the conclusion of the Stage 2 Lyapunov estimate in the proof of Theorem 1, the paper writes
     $$V_M(t) \le V_M(t_0)\varrho_2^{-\alpha_1}(t)$$
     over Stage 2, referencing the initial time $t_0$ rather than the Stage 2 start time $t_1 = t_0 + T_1$.
   - **Note**: Because $\dot{\phi}_i(t) = 0$ on $[t_0, t_1)$ and $\phi_i(t_0) = 0$, we have $\phi_i(t_1) = 0$ while Stage 1 enforces $s_i(t_1) = \nabla f_i(x_i(t_1)) + c \phi_i(t_1) = 0$, driving each agent's state $x_i(t_1)$ to the local minimizer of $f_i$. Initializing at the global minimizer $x_0(i) = x^*$ gives $V_M(t_0) = 0$, whereas whenever local minimizers differ from $x^*$, $V_M(t_1) > 0 = V_M(t_0) \varrho_2^{-\alpha_1}(t_1)$.
   - **Lean counterexample**: [`not_msPTZGS_bregmanSum_le_initial`](Papers/arxiv_2310_18915/Simulation.lean) constructs an explicit `IsMSPTZGSTrajectory` on `simSampleGraph6`, `simObjectives`, and `simMSParams` initialized at `fun _ ↦ simGlobalMinimizer` and proves $\neg(V_M(t_1) \le V_M(t_0) \varrho_2(t_1)^{-\alpha})$ for every $\alpha \in \mathbb{R}$.
   - **Formalized statement**: [`msPTZGS_bregmanSum_prescribedTimeStable`](Papers/arxiv_2310_18915/MultiStage.lean) proves $V_M(t) \le V_M(t_1) \varrho_2(t)^{-\alpha_1}$ for $t \in [t_1, t_2)$ and $V_M(t) = 0$ for $t \ge t_2 = t_0 + T_1 + T_2$.

3. **Theorem 2 off-hyperplane Rayleigh quotient step (`arXiv:2310.18915v1`, Section III-D, Eq. (29), lines 555–563, Theorem 2)**
   - **Source statement**: In the proof of Theorem 2 (Eq. (29)), the term $-c (\boldsymbol{x} - \boldsymbol{x}^*)^\top (L \otimes I_n) (\boldsymbol{x} - \boldsymbol{x}^*)$ from Eq. (28) is upper-bounded by $-c \lambda_2(L) \|\boldsymbol{x} - \boldsymbol{x}^*\|^2$.
   - **Note**: The vector $\boldsymbol{x} - \boldsymbol{x}^*$ need not lie in the zero-mean subspace $\ker(\mathbf{1}_N^\top \otimes I_n)$. Since $(L \otimes I_n)(\mathbf{1}_N \otimes (\bar{x} - x^*)) = 0$, any uniform nonzero shift $x_i - x^* = v \ne 0$ satisfies $(\boldsymbol{x} - \boldsymbol{x}^*)^\top (L \otimes I_n) (\boldsymbol{x} - \boldsymbol{x}^*) = 0 < \lambda_2(L) \sum_i \|v\|^2$.
   - **Lean counterexample**: [`not_forall_vecLap_ge_algebraicConnectivity_norm_sub_opt`](Papers/arxiv_2310_18915/SingleStage.lean) proves for every connected undirected graph on `Fin 2` and every $v \ne 0$ that $\neg(\lambda_2(L) \sum_i \|v\|^2 \le \sum_i \langle v, (L \otimes I_1)(\mathbf{1}_2 \otimes v)_i \rangle)$.
   - **Formalized statement**: [`ssPTZGS_bregmanSlidingLyapunov_prescribedTimeStable`](Papers/arxiv_2310_18915/SingleStage.lean) and [`ssPTZGS_prescribedTime_convergence`](Papers/arxiv_2310_18915/SingleStage.lean) prove Theorem 2 cleanly by applying the Rayleigh bound to the consensus deviation $\boldsymbol{x} - (\mathbf{1}_N \otimes \bar{x})$ and bounding $\|\bar{x} - x^*\|$ via $\sum_i \nabla f_i(x_i) = \sum_i s_i$ and strong convexity of $\sum_i f_i$, holding for all $N \ge 1$ and all positive `SSPTZGSParams` without auxiliary tuning inequalities.

## Source & Attribution

- **Title**: *Multi/Single-stage structured zero-gradient-sum approach for prescribed-time optimization*
- **Author(s)**: Shuaiyu Zhou, Yiheng Wei, Jinde Cao, Yang Liu
- **Copyright**: Copyright © 2023 Shuaiyu Zhou, Yiheng Wei, Jinde Cao, Yang Liu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.18915 (`arXiv:2310.18915v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All theorems in this formalization are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

- **Preliminaries (Section II)**: Time-varying scaling functions $\varrho_1, \varrho_2$, prescribed-time stability (Eq. (3)), scalar comparison results (Lemma 1), weighted undirected graph Laplacian spectral theory (Assumption 1, Lemmas 2, 3, and 4), `C²` strong-convexity/smoothness Hessian characterizations (Lemma 5), global inverse gradients, and the distributed optimization problem (Eqs. (4)–(5), Assumption 2).
- **Multi-stage & Single-stage ZGS Algorithms (Section III)**: Abstract multi/single-stage and ZGS invariants (Eqs. (6)–(10)), the multi-stage algorithm MS-PTZGS (Eq. (11), Theorem 1), the single-stage algorithm SS-PTZGS (Eq. (24), Theorem 2), global forward trajectory existence (`exists_msPTZGSTrajectory`, `exists_ssPTZGSTrajectory`), and end-to-end existence-plus-convergence (`exists_msPTZGS_convergent_trajectory`, `exists_ssPTZGS_convergent_trajectory`) for arbitrary initial conditions `x₀ : V → EuclideanSpace ℝ (Fin n)`. Both convergence theorems are established for every finite nonempty vertex set (`N = 1` as well as `N ≥ 2`), and Theorem 2 (`ssPTZGS_prescribedTime_convergence`) holds for all positive tuning parameters `SSPTZGSParams` without auxiliary tuning restrictions.
- **Simulation Benchmark (Section IV)**: Formalization of the six 2-variable quadratic objective functions (`simObjectives`), verification of `LocalObjectiveAssumptions`, computation of `simGlobalMinimizer = (1, 3 / 2)`, Table II tuning parameters (`simMSParams`, `simSSParams`), and instantiated convergence (`simMS_convergence`, `simSS_convergence`). Because the external figure file `fig1-eps-converted-to.pdf` is absent from the staged LaTeX directory (the source archive), the Section IV convergence theorems are proved universally over all connected undirected 6-agent graphs `A : Matrix (Fin 6) (Fin 6) ℝ` and illustrated on the concrete 6-agent connected graph witness `simSampleGraph6` (`K₆`).
- **Minor notation clarifications**: In Lemma 2(2), the source lists the `N` eigenvalues as `[0, λ₁(L), ..., λ_N(L)]` (where the `N - 1` remaining eigenvalues are `λ₂(L) ≤ ⋯ ≤ λ_N(L)`). In Eq. (13), line 368 prints `c κ₁` instead of `c κ₂` matching Eq. (11b) and line 371. In Theorems 1 and 2, dividing by `λ₂(L)` silently assumes `N ≥ 2`; the formalization covers both `N = 1` and `N ≥ 2`. See `## Formalization Notes` for mathematical discrepancies backed by Lean counterexamples.

## Module Structure

| Module | Source Section | Key Declarations |
| --- | --- | --- |
| [`Papers/arxiv_2310_18915/`](Papers/arxiv_2310_18915/) | Umbrella export | Exports all modules of the formalization |
| [`PrescribedTime.lean`](Papers/arxiv_2310_18915/PrescribedTime.lean) | II-A (Definitions 1–2, Lemma 1) | `prescribedTimeScale`, `IsPrescribedTimeStable`, `prescribedTimeStable_of_deriv_eq`, `prescribedTimeStable_of_deriv_le_scale'` |
| [`WeightedGraph.lean`](Papers/arxiv_2310_18915/WeightedGraph.lean) | II-B (Assumption 1, Lemmas 2–4) | `IsConnectedUndirectedGraph`, `secondWeightedLapEigenvalue_pos`, `weightedVecLap`, `loewner_completeLaplacian_le_card_smul_outLaplacian`, `secondWeightedLapEigenvalue_mul_sum_norm_sub_mean_sq_le` |
| [`ConvexProblem.lean`](Papers/arxiv_2310_18915/ConvexProblem.lean) | II-C, II-D (Lemma 5, Eqs. (4)–(5), Assumption 2) | `Optimization.hessianMatrix`, `strongConvexOn_tfae_of_contDiff`, `invGradient`, `LocalObjectiveAssumptions`, `globalMinimizer`, `bregmanSum` |
| [`MultiStage.lean`](Papers/arxiv_2310_18915/MultiStage.lean) | III-A, III-B, III-C (Eqs. (6)–(10), Eq. (11), Theorem 1) | `ZGSProtocol.sum_gradient_invariant`, `msPTZGSMultiStageProtocol`, `hasDerivWithinAt_msPTZGSMultiStageProtocol`, `msPTZGS_stage2_zgs_trajectory`, `IsMSPTZGSTrajectory`, `msPTZGS_prescribedTime_convergence` |
| [`MultiStageExistence.lean`](Papers/arxiv_2310_18915/MultiStageExistence.lean) | III-C (Eq. (11), Theorem 1) | `exists_msPTZGSTrajectory`, `exists_msPTZGS_convergent_trajectory` |
| [`SingleStage.lean`](Papers/arxiv_2310_18915/SingleStage.lean) | III-D (Eq. (24), Theorem 2) | `ssPTZGSAuxIntegral`, `ssPTZGSSlidingSurface`, `IsSSPTZGSTrajectory`, `ssPTZGSSingleStageProtocol`, `ssPTZGS_singleStageProtocol_trajectory`, `ssPTZGS_slidingSurface_prescribedTimeStable`, `ssPTZGS_bregmanSlidingLyapunov_prescribedTimeStable`, `ssPTZGS_prescribedTime_convergence` |
| [`SingleStageExistence.lean`](Papers/arxiv_2310_18915/SingleStageExistence.lean) | III-D (Eq. (24), Theorem 2) | `exists_ssPTZGSTrajectory`, `exists_ssPTZGS_convergent_trajectory` |
| [`Simulation.lean`](Papers/arxiv_2310_18915/Simulation.lean) | IV (Section IV) | `simObjectives`, `simGlobalMinimizer`, `localObjectiveAssumptions_simObjectives`, `globalMinimizer_simObjectives`, `simMS_convergence`, `simSS_convergence` |
