# Indirect Adaptive Optimal Control in the Presence of Input Saturation (`arXiv:2303.06221`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization (under standard Lean axioms: `propext`, `Classical.choice`, `Quot.sound`) of:

- **Title**: *Indirect Adaptive Optimal Control in the Presence of Input Saturation*
- **Authors**: Sunbochen Tang and Anuradha M. Annaswamy
- **Source**: [`arXiv:2303.06221v1`](https://arxiv.org/abs/2303.06221v1) (`math.OC`, 2023-03-10)

## Scope

This formalization covers all compiled mathematical definitions, assumptions, propositions,
theorems, corollaries, and benchmark system properties in Sections II–V of `arXiv:2303.06221`
(`main.tex`, compiled lines 1–586 up to `\end{document}`) under standard Lean axioms, with zero
`sorry`s and zero additional axioms:

- **Section II (Problem Formulation)**: Radial Euclidean ball input saturation `ballSat` on
  `admissibleBall n_u u_max`, global 1-Lipschitz nonexpansiveness, uncertain LTI plant vector fields
  `plantRHS` and `linearPlantRHS`, quadratic tracking Bolza cost `lqtCost`, isotropic control
  weighting `IsIsotropicControlWeight` (`Assumption 1`), and known exogenous reference trajectory
  `x_d` and derivative (`Assumption 2`).
- **Section III.A (Linear Feedback Policy Evaluation & Unconstrained LQT)**: Backward Riccati,
  linear, and scalar policy-evaluation ODEs `IsPolicyEvalSol` (`Proposition 1`), global existence
  and symmetry of policy-evaluation and unconstrained LQT Riccati/adjoint ODE solutions
  (`exists_isPolicyEvalSol`, `exists_isUnconstrainedLQTSol`), unconstrained optimal LQT feedback
  `ucOptControl` via completion of squares (`Remark 1`), `O(δ)` perturbation bounds for arbitrary
  affine feedback policies (`policyEval_sensitivity_bounds`), and sharp `O(δ^2)` value suboptimality
  around the unconstrained optimal gains (`lqtCost_sub_quadValue_le_sq_of_gain_bound`,
  `quadValue_sub_quadValue_uc_le_sq`, addressing `Proposition 2`).
- **Section III.B (Input-Constrained LQT)**: Pontryagin Maximum Principle Hamiltonian minimization,
  global Bolza sufficiency (`pmp_optControl_eq_weightedProj`,
  `lqtCost_sub_lqtCost_ge_of_isAdjointSol`), and first-order Pontryagin necessity
  (`isAdjointSol_and_weightedProj_of_isMinOn_lqtCost`, with degenerate-horizon sharpness witness
  `not_weightedProj_of_isMinOn_lqtCost_degenerate_horizon`) characterizing constrained optimal
  controls as `R`-weighted metric projections onto `U` (`Theorem 1`), and specialization under
  `Assumption 1` on a Euclidean ball to closed-form radial ball saturation (`Corollary 1`:
  `weightedProj_admissibleBall_eq_ballSat`, `constrainedOptControl_eq_of_norm_gt`, and
  `ballSat_ucOptControl_eq_linearFeedback`).
- **Section IV.A (MSAC: Adapt and Learn)**: Hurwitz reference model tracking (`referenceInput`,
  `norm_refTrackingError_le_exp`, `tendsto_refTrackingError_zero`), Magnitude Saturated Adaptive
  Control (`msacControl`) with block-masked High-Order Tuner adaptation laws (`IsMSACHOTSol`),
  global closed-loop trajectory existence (`exists_isMSACHOTClosedLoopSol`,
  `exists_isMSACHOTClosedLoopSol_of_gains`), composite Lyapunov function `msacLyapunov` with
  non-positive derivative (`deriv_msacLyapunov_le_zero`), Barbalat asymptotic convergence
  (`tendsto_augError_and_hotDiff_zero`), closed-loop state boundedness and saturation-order
  tracking-error bounds (`Theorem 2`: `norm_state_lt_xMax`,
  `norm_trackingError_le_sup_satDiscrepancy`, `msac_stability`, `msac_stability_with_barbalat`),
  integral and subinterval persistent excitation (`Definition 1`: `IsPersistentlyExciting`;
  `Definition 2`: `IsPersistentlyExcitingSubinterval`), their equivalence
  (`isPersistentlyExciting_iff_subinterval`), closed-loop MSAC-to-HOT bridge
  (`isHOTPESystem_of_msac`, `isHOTPESystem_of_msac_closedLoop`), finite-time parameter accuracy
  (`Lemma 1`: `exists_frobNormSq_augParamErr_le_of_pe`,
  `exists_frobNormSq_msac_augParamErr_le_of_peSubinterval`), and uniform asymptotic stability of the
  High-Order Tuner error origin (in error coordinates `(e_u, Ξ_a - Θ_a, Θ̃_a) = (0, 0, 0)`,
  printed in Theorem 3 as `e_u = 0, Ξ_a = 0, Θ_a = 0`) under persistent excitation (`Theorem 3`:
  `isUniformlyAsymptoticallyStable_msac_origin`,
  `isUniformlyAsymptoticallyStable_msac_augOrigin_of_peSubinterval`).
- **Section IV.B (MPC: Optimize After Parameter Learning)**: Certainty-equivalent plant parameter
  reconstruction (`estLambda`, `estPlantA`), `O(δ)` estimation error bounds (`norm_estLambda_sub_le`,
  `norm_estPlantA_sub_le`), Riccati/adjoint gain sensitivity (`unconstrainedLQTGain_sensitivity_bounds`),
  and end-to-end `O(δ^2)` MPC cost-to-go optimality gap bounds (`mpc_optGap_le_sq`,
  `mpc_optGap_le_sq_of_param_bound`, `mpc_optGap_le_sq_plantRHS_of_unsaturated`).
- **Section V (Numerical Example) and Joint Non-Vacuity Witnesses**: Open-loop instability of the
  second-order two-input plant (`benchAp`, `benchBp`, `benchLam`), exact model matching with the
  Hurwitz reference model (`benchAm`, `benchBm`), explicit Hurwitz Lyapunov certificate
  (`benchLyapP`, `benchLyapQ`), first-principles Parseval verification of persistent excitation for
  the 7-frequency sinusoidal trajectory `benchXd` (`benchRefRegressor_isPersistentlyExciting` and
  `benchRefRegressor_isPersistentlyExcitingSubinterval`), joint Section V witnesses
  (`bench_constrainedLQT_and_mpc_gap`, `bench_msac_stability_witness`, `bench_hot_pe_convergence`,
  and `bench_msac_closedLoop_witness`), and full concrete non-degenerate witnesses across Sections
  II–V in [`NonVacuityWitnesses.lean`](Papers/arxiv_2303_06221/NonVacuityWitnesses.lean) (`witness_msac_stability_and_barbalat`,
  `witness_policyEval_and_quadValue_sensitivity`, `witness_constrainedLQT_necessity_saturated`,
  `witness_mpc_optGap_plantRHS_of_unsaturated`, and
  `witness_hot_finiteTime_paramErr_peSubinterval`). (The time-domain numerical integration plots
  in Figures 2–6 are simulation illustrations rather than mathematical theorems.)

Nine minor statement discrepancies in `arXiv:2303.06221` are documented with compiling
counterexamples in `## Formalization Notes`.

## Module Map

- [`Papers/arxiv_2303_06221/`](Papers/arxiv_2303_06221/) — Root module exporting all fourteen
  formalization modules.
- [`Papers/arxiv_2303_06221/ProblemFormulation.lean`](Papers/arxiv_2303_06221/ProblemFormulation.lean) — Section II and
  Section III.A: radial ball saturation, plant dynamics, Bolza LQT cost, `Assumption 1`,
  `Proposition 1` (Eqs. (7a)–(7c)), `Remark 1`, and counterexamples for Eq. (2),
  Proposition 1, and Remark 1.
- [`Papers/arxiv_2303_06221/PolicyEvalExistence.lean`](Papers/arxiv_2303_06221/PolicyEvalExistence.lean) — Section III.A:
  global existence and symmetry of backward policy-evaluation and unconstrained LQT Riccati/adjoint
  ODE solutions (`exists_isPolicyEvalSol`, `exists_isUnconstrainedLQTSol`).
- [`Papers/arxiv_2303_06221/ConstrainedLQTOptimality.lean`](Papers/arxiv_2303_06221/ConstrainedLQTOptimality.lean) —
  Section III.B and Section IV.B: Pontryagin Maximum Principle Hamiltonian minimization and Bolza
  sufficiency (`Theorem 1`), radial ball saturation (`Corollary 1`) with interior-ball witness,
  Riccati gain sensitivity, and end-to-end MPC `O(δ^2)` optimality gaps.
- [`Papers/arxiv_2303_06221/ConstrainedLQTNecessity.lean`](Papers/arxiv_2303_06221/ConstrainedLQTNecessity.lean) —
  Section III.B: Pontryagin Maximum Principle first-order necessity
  (`isAdjointSol_and_weightedProj_of_isMinOn_lqtCost`) and degenerate-horizon sharpness witness.
- [`Papers/arxiv_2303_06221/ConstrainedLQT.lean`](Papers/arxiv_2303_06221/ConstrainedLQT.lean) — Section III.A:
  policy-evaluation `O(δ)` sensitivity bounds, `O(δ^2)` value suboptimality around unconstrained
  optimal gains, and counterexample for Proposition 2.
- [`Papers/arxiv_2303_06221/PersistentExcitation.lean`](Papers/arxiv_2303_06221/PersistentExcitation.lean) — Section IV.A.3:
  `Definition 1` and `Definition 2` persistent excitation, quantifier-order counterexamples for
  Definition 2 (Eq. (18)), equivalence for bounded-derivative signals, and block-weighted Frobenius
  Lyapunov geometry.
- [`Papers/arxiv_2303_06221/MSACStability.lean`](Papers/arxiv_2303_06221/MSACStability.lean) — Section IV.A.1 and
  Section IV.A.2: reference model exponential tracking, MSAC High-Order Tuner adaptation laws,
  support-mask counterexample for Eqs. (13a)–(13c), normalization-gain counterexample for
  Eq. (13c), composite Lyapunov non-increase, and Barbalat convergence.
- [`Papers/arxiv_2303_06221/MSACBoundedness.lean`](Papers/arxiv_2303_06221/MSACBoundedness.lean) — Section IV.A.2:
  `Theorem 2` closed-loop state boundedness, saturation-order tracking-error bounds, unified
  stability with Barbalat decay, and counterexample for condition (2) of Theorem 2.
- [`Papers/arxiv_2303_06221/MSACExistenceFlow.lean`](Papers/arxiv_2303_06221/MSACExistenceFlow.lean) — Section IV.A.1–2:
  clamped global ODE flow, uniqueness, and block-mask invariance for closed-loop MSAC-HOT systems.
- [`Papers/arxiv_2303_06221/MSACExistence.lean`](Papers/arxiv_2303_06221/MSACExistence.lean) — Section IV.A.1–2:
  global closed-loop MSAC-HOT trajectory existence (`exists_isMSACHOTClosedLoopSol`,
  `exists_isMSACHOTClosedLoopSol_of_gains`) and unstable-plant satisfiability witness.
- [`Papers/arxiv_2303_06221/ParameterConvergence.lean`](Papers/arxiv_2303_06221/ParameterConvergence.lean) — Section IV.A.3:
  block-weighted High-Order Tuner PE error system (`IsHOTPESystem`), Lyapunov bounds, and
  finite-time Lyapunov decay.
- [`Papers/arxiv_2303_06221/HOTStability.lean`](Papers/arxiv_2303_06221/HOTStability.lean) — Section IV.A.3: closed-loop
  MSAC-to-HOT bridge, `Lemma 1` finite-time parameter accuracy, `Theorem 3` uniform asymptotic
  stability under integral and subinterval persistent excitation, and the unshifted-origin
  discrepancy witness `printedTheorem3Origin_not_equilibrium_fin1`.
- [`Papers/arxiv_2303_06221/NumericalBenchmark.lean`](Papers/arxiv_2303_06221/NumericalBenchmark.lean) — Section V: concrete
  `Fin 2` unstable benchmark, 7-frequency Parseval persistent excitation proof, and joint
  non-vacuity synthesis.
- [`Papers/arxiv_2303_06221/NonVacuityWitnesses.lean`](Papers/arxiv_2303_06221/NonVacuityWitnesses.lean) — End-to-end
  non-degenerate joint witnesses across Sections II–V instantiating `IsKnownDesiredTrajectory`,
  `exists_isPolicyEvalSol`, `exists_isUnconstrainedLQTSol`, `quadValue_sub_quadValue_uc_le_sq`,
  `isAdjointSol_and_weightedProj_of_isMinOn_lqtCost`, `mpc_optGap_le_sq_plantRHS_of_unsaturated`,
  `msac_stability`, `msac_stability_with_barbalat`,
  `exists_frobNormSq_msac_augParamErr_le_of_peSubinterval`, and
  `isUniformlyAsymptoticallyStable_msac_augOrigin_of_peSubinterval`.

## Formalization Notes

During formalization of Sunbochen Tang and Anuradha M. Annaswamy, *Indirect Adaptive Optimal
Control in the Presence of Input Saturation*, `arXiv:2303.06221v1` (`main.tex`, compiled lines
1–586), nine minor statement discrepancies were identified and verified with compiling Lean 4
counterexamples (under standard Lean axioms) in `namespace Papers.arxiv_2303_06221`, together
with their repaired statements and downstream proofs:

1. **Reciprocal scaling factor in the radial saturation formula (Eq. (2), Section II, `main.tex:103–109`)**
   - **Printed statement**: For $\|u\| > u_{\max}$, the saturation map is printed as
     $B_{\mathrm{sat}}(u) = \frac{\|u\|}{u_{\max}} u$.
   - **Note**: When $\|u\| > u_{\max} > 0$, multiplying $u$ by $\|u\| / u_{\max} > 1$ gives
     $\|B_{\mathrm{sat}}(u)\| = \|u\|^2 / u_{\max} > u_{\max}$, mapping $u$ outside the admissible
     ball $U = \{u \in \mathbb{R}^{n_u} : \|u\| \le u_{\max}\}$. Radial projection onto $U$ requires
     the reciprocal factor $\frac{u_{\max}}{\|u\|} u$ (`ballSat` in `ProblemFormulation.lean`),
     which agrees with Corollary 1 (`main.tex:221`).
   - **Formal counterexample**: `Papers.arxiv_2303_06221.printedInputSat_notMem_admissibleBall_fin2`
     in [`ProblemFormulation.lean`](Papers/arxiv_2303_06221/ProblemFormulation.lean) constructs $u \in \mathbb{R}^2$ with
     $\|u\| > u_{\max} > 0$ such that `printedInputSat u_max u ∉ admissibleBall 2 u_max`.

2. **Missing control-effectiveness factor $B_p \Lambda$ in $K_0^\pi$ terms of the policy-evaluation ODEs and Remark 1 (Proposition 1, Eqs. (7a)–(7c), and Remark 1, Section III.A, `main.tex:164–176`)**
   - **Printed statement**: Proposition 1 prints
     $\dot{S}_1^\pi = Q x_d - [S_2^\pi K_0^\pi + (A_p + B_p \Lambda K_1^\pi)^T S_1^\pi + {K_1^\pi}^T R K_0^\pi]$
     (Eq. (7b)) and $\dot{S}_0^\pi = -x_d^T Q x_d - 2 S_1^\pi K_0^\pi - {K_0^\pi}^T R K_0^\pi$
     (Eq. (7c)), and Remark 1 prints $K_0^\pi = -R^{-1} B^T S_1^{uc}$.
   - **Note**: Substituting $u = K_1^\pi x + K_0^\pi$ into the Hamilton–Jacobi–Bellman policy
     evaluation equation (Eq. (6)),
     $l(x, u, \tau) + \frac{\partial V^\pi}{\partial x}(A_p x + B_p \Lambda u) + \frac{\partial V^\pi}{\partial \tau} = 0$,
     yields $B_p \Lambda K_0^\pi$ (rather than $K_0^\pi$) in both the $S_2^\pi$ term of $\dot{S}_1^\pi$
     and the $S_1^\pi$ term of $\dot{S}_0^\pi$, and Remark 1 requires
     $K_0^\pi = -R^{-1}(B_p \Lambda)^T S_1^{uc}$ (matching Eq. (5a), `main.tex:146`).
   - **Formal counterexamples and repair**:
     `Papers.arxiv_2303_06221.printedPolicyEval_ne_lqtCost_fin2` and
     `Papers.arxiv_2303_06221.unconstrainedLQT_noLam_suboptimal_fin1` in
     [`ProblemFormulation.lean`](Papers/arxiv_2303_06221/ProblemFormulation.lean) show, respectively, a `Fin 2` plant
     ($\Lambda = 2 I_2$, $B_p = I_2$, $K_0^\pi = (1, 0)^T$) where the printed policy-evaluation
     ODEs yield $V^\pi(0, 0) = 2 \ne 5 = J$, and a `Fin 1` plant ($\Lambda = 2$, $B_p = 1$,
     $Q_f = R = 1$, $Q = 0$, $x_d \equiv 1$) where omitting $\Lambda$ in Remark 1 incurs strictly
     suboptimal Bolza cost $2/5 > 1/5$. Replacing $K_0^\pi$ with $B_p \Lambda K_0^\pi$
     (`policyEvalS1RHS`, `policyEvalS0RHS`, `ucGainK0`) restores exact equality
     $J = V^\pi(x(t_0), t_0)$ (`lqtCost_eq_quadValue_of_isPolicyEvalSol`) and global unconstrained
     optimality (`lqtCost_ucOptControl_eq_quadValue`).

3. **Order of value sensitivity around arbitrary non-optimal linear policies (Proposition 2, Section III.A, `main.tex:179–185`)**
   - **Printed statement**: Proposition 2 states that for any two linear feedback laws
     $\pi_i(x, \tau) = K_1^{\pi_i}(\tau) x(\tau) + K_0^{\pi_i}(\tau)$ ($i = 1, 2$) satisfying
     $\max_j \sup_{\tau \in [t_0, t_1]} \|K_j^{\pi_1} - K_j^{\pi_2}\| \le \delta$, the corresponding
     cost-to-go functions satisfy $|V^{\pi_1} - V^{\pi_2}| \le O(\delta^2)$.
   - **Note**: Around an arbitrary non-optimal baseline policy $\pi_2$, $V^\pi$ has non-vanishing
     first-order Fréchet derivative in $(K_1^\pi, K_0^\pi)$, so $|V^{\pi_1} - V^{\pi_2}|$ is
     $O(\delta)$ in general (`policyEval_sensitivity_bounds` in
     [`ConstrainedLQT.lean`](Papers/arxiv_2303_06221/ConstrainedLQT.lean)). The quadratic bound $O(\delta^2)$ holds when
     $\pi_2$ is the unconstrained optimal LQT feedback policy $u_{uc}^*$, where first-order
     stationarity cancels the linear term (`lqtCost_sub_quadValue_le_sq_of_gain_bound`,
     `quadValue_sub_quadValue_uc_le_sq`, and `mpc_optGap_le_sq`).
   - **Formal counterexample**: `Papers.arxiv_2303_06221.printedProp2_not_quadratic_fin1` in
     [`ConstrainedLQT.lean`](Papers/arxiv_2303_06221/ConstrainedLQT.lean) shows on $\mathbb{R}^1$ ($A_p = 0$, $B_p = 1$,
     $\Lambda = 1$, $Q_f = Q = 0$, $R = 1$, $x_d = 0$, $K_1^{\pi_1} = K_1^{\pi_2} = 0$,
     $K_0^{\pi_2} = 1$, $K_0^{\pi_1} = 1 + \delta$) that
     $|V^{\pi_1}(0, 0) - V^{\pi_2}(0, 0)| = 2\delta + \delta^2$, exceeding $C \delta^2$ for every
     $C > 0$ whenever $0 < \delta < 2 / C$.

4. **Unconditional boundary-rescaling formula in Corollary 1 (Section III.B, `main.tex:220–222`)**
   - **Printed statement**: Corollary 1 prints $u^* = u_{uc}^* \frac{u_{\max}}{\|u_{uc}^*\|}$ for
     $U = \{u \in \mathbb{R}^{n_u} : \|u\|^2 \le u_{\max}\}$ (note also the norm-squared typo vs.
     $\|u\| \le u_{\max}$ in Eq. (4e), `main.tex:125`).
   - **Note**: Metric projection onto the closed Euclidean ball $\{u : \|u\| \le u_{\max}\}$ equals
     $u_{uc}^* \frac{u_{\max}}{\|u_{uc}^*\|}$ only when $\|u_{uc}^*\| > u_{\max}$
     (`constrainedOptControl_eq_of_norm_gt`), while for $\|u_{uc}^*\| \le u_{\max}$ it equals
     $u_{uc}^*$ itself, i.e., `ballSat u_max u_uc` (`weightedProj_admissibleBall_eq_ballSat` in
     [`ConstrainedLQTOptimality.lean`](Papers/arxiv_2303_06221/ConstrainedLQTOptimality.lean)). Note also that under
     saturation ($\|u_{uc}^*\| > u_{\max}$), `ballSat u_max (ucOptControl ...)` is state-dependent
     nonlinear via `satScale` and the constrained Pontryagin costate $p$ generally differs from
     $2(S_1^{uc} + S_2^{uc} x^*)$. Likewise, Section IV.B's claim (`main.tex:437`) that $u^{MPC}$
     is a linear feedback controller $\hat{K}_1 x_p + \hat{K}_0$ (using $\hat{\Lambda}$ rather than
     $\Lambda$) and the quadratic gap in Proposition 2 hold in the unsaturated regime
     $\|u_{uc}^*\| \le u_{\max}$ (`mpc_optGap_le_sq_plantRHS_of_unsaturated`).
   - **Formal counterexample**:
     `Papers.arxiv_2303_06221.weightedProj_admissibleBall_ne_rescaled_fin2` in
     [`ConstrainedLQTOptimality.lean`](Papers/arxiv_2303_06221/ConstrainedLQTOptimality.lean) exhibits $R = I_2$,
     $u_{\max} = 2$, and $u_{uc}^* = (1, 0)^T$ where the true weighted projection is $u_{uc}^*$
     (norm $1$) whereas $(u_{\max} / \|u_{uc}^*\|) u_{uc}^*$ has norm $2 \ne 1$.

5. **Active parameter support mask in the High-Order Tuner adaptation ODE (Eqs. (13a)–(13c), Section IV.A.1, `main.tex:290–297`)**
   - **Printed statement**: Equations (13a)–(13c) write the matrix adaptation ODEs
     $\dot{\Xi}_a = -\gamma B_p^T P e_u \Phi_a^T$ and
     $\dot{\widehat{\Theta}}_a = -\beta (\widehat{\Theta}_a - \Xi_a) \mathcal{N}_t$ for
     $\widehat{\Theta}_a = [\widehat{\Theta}, \operatorname{diag}(\hat{\lambda})]$.
   - **Note**: Because off-diagonal entries of the $\operatorname{diag}(\hat{\lambda})$ block of
     $\widehat{\Theta}_a$ vanish identically, the unrestricted full-matrix ODE cannot hold for
     $n_u \ge 2$ whenever $e_u(t_0) \ne 0$ and $\Delta u(t_0) \ne 0$. Restricting the adaptation
     ODEs to the active parameter entries `[K_x, K_r, diag(λ)]` (`augParamMask i j = true`, with
     off-diagonal entries of the `diag(λ)` block zero) yields `IsMSACHOTSol`, which preserves the
     exact Lyapunov derivative, Barbalat convergence, and global closed-loop trajectory existence
     (`exists_isMSACHOTClosedLoopSol`).
   - **Formal counterexample**:
     `Papers.arxiv_2303_06221.printedFullMatrixHOT_unsat_augParamEst_fin2` in
     [`MSACStability.lean`](Papers/arxiv_2303_06221/MSACStability.lean) proves the unrestricted full-matrix ODE is
     unsatisfiable on `Fin 1 × Fin 2` whenever $e_u(t_0) \ne 0$ and $\Delta u(t_0) \ne 0$, whereas
     `isMSACHOTSol_sat_augParamEst_fin2` witnesses satisfiability of the masked law `IsMSACHOTSol`.

6. **Initial Lyapunov sublevel-set constant in Theorem 2 condition (2) (Section IV.A.2, `main.tex:377`)**
   - **Printed statement**: Condition (2) of Theorem 2 prints
     $\sqrt{V(t_0)} < \bar{K}_{\max} \sqrt{\lambda_{\min} / \gamma_{\max}}$ to ensure
     $\|\widetilde{\Theta}_a(t)\| \le \bar{K}_{\max}$ for $t \ge t_0$.
   - **Note**: The High-Order Tuner Lyapunov function in Eq. (15) sums two quadratic
     parameter terms $\frac{1}{\gamma}\operatorname{Tr}[(\Xi_a - \Theta_a)^T \Lambda_a (\Xi_a - \Theta_a)]$
     and $\frac{1}{\gamma}\operatorname{Tr}[(\widehat{\Theta}_a - \Xi_a)^T \Lambda_a (\widehat{\Theta}_a - \Xi_a)]$,
     where $\Lambda_a$ assigns weight $\lambda_i$ to the $(K_x, K_r)$ block and weight $1$ to the
     $\operatorname{diag}(\hat{\lambda})$ block. Controlling $\|\widehat{\Theta}_a - \Theta_a\|_F^2 \le 2(\|\Xi_a - \Theta_a\|_F^2 + \|\widehat{\Theta}_a - \Xi_a\|_F^2)$
     therefore requires the factor $2$ and minimum weight $\min(\lambda_{\min}, 1)$, giving the
     repaired condition $V(t_0) \le \frac{\min(\lambda_{\min}, 1)}{2\gamma} K_{\max}^2$ alongside
     the explicit margin hypothesis `hKmax_lt : K_max < msacKBarMax ...`
     (`norm_gainErr_le_of_initial_lyapunov`, `msac_stability`, and `msac_stability_with_barbalat` in
     [`MSACBoundedness.lean`](Papers/arxiv_2303_06221/MSACBoundedness.lean)). In addition, the tracking-error bound at
     `main.tex:381` ($\|e\| = O[\sup_{\tau \le t} \|\Delta u(\tau)\|]$) omits the decaying initial
     filter and Barbalat transients ($\|e_u(t)\|$ and $\rho \|e_\Delta(t_0)\| e^{-\lambda_0(t - t_0)}$),
     both made explicit in `norm_trackingError_le_exp_add_sup_satDiscrepancy`, `msac_stability`,
     and `msac_stability_with_barbalat`.
   - **Formal counterexample**: `Papers.arxiv_2303_06221.printedTheorem2LyapCond_insufficient` in
     [`MSACBoundedness.lean`](Papers/arxiv_2303_06221/MSACBoundedness.lean) constructs a `Fin 1 × Fin 1` state with
     $\lambda_{\min} = 4$, $\gamma = 1$, $P = 1$, $e_u = 0$, $\bar{K}_{\max} = 1$, and
     $\Xi_a = (\widehat{\Theta}_a + \Theta_a)/2$ where $\sqrt{V} = \sqrt{2} < 2 = \bar{K}_{\max}\sqrt{\lambda_{\min}/\gamma}$
     holds yet $\|\widehat{\Theta}_a - \Theta_a\|_F = 2 > \bar{K}_{\max}$.

7. **Quantifier order in the subinterval persistent excitation definition (Definition 2, Eq. (18), Section IV.A.3, `main.tex:399–404`)**
   - **Printed statement**: Definition 2 states that $\Phi$ is persistently exciting if "there exists
     an $\epsilon > 0$, a $t_2$ and a sub-interval $[t_2, t_2 + \delta_0] \subset [t, t+T]$ such that
     for all unit vectors $\omega \in \mathbb{R}^{n_u}$,
     $\frac{1}{T}\lvert \int_{t_2}^{t_2+\delta_0} \Phi(\tau)^T \omega\, d\tau \rvert \ge \epsilon$,
     $\forall t \ge t_0$."
   - **Note**: In dimension $n_u \ge 2$, placing $\exists t_2$ before $\forall \omega$ ($\|\omega\| = 1$)
     renders the condition unsatisfiable for every integrable signal $\Phi$: for any fixed
     $t_2, \delta_0$, the vector $v = \int_{t_2}^{t_2+\delta_0} \Phi(\tau)\, d\tau \in \mathbb{R}^{n_u}$
     admits a unit vector $\omega \perp v$ with $\int_{t_2}^{t_2+\delta_0} \Phi(\tau)^T \omega\, d\tau = 0$.
     The standard subinterval persistent excitation condition quantifies
     $\forall t \ge t_0, \forall \omega \text{ with } \|\omega\| = 1, \exists t_2 \in [t, t + T - \delta_0]$
     (`IsPersistentlyExcitingSubinterval` in [`PersistentExcitation.lean`](Papers/arxiv_2303_06221/PersistentExcitation.lean)),
     which is equivalent to `Definition 1` for bounded-derivative signals
     (`isPersistentlyExciting_iff_subinterval`).
   - **Formal counterexamples**: `Papers.arxiv_2303_06221.printedPEQuantifierOrder_unsat_fin2` and
     `Papers.arxiv_2303_06221.not_printedPEQuantifierOrder_pe_fin2` in
     [`PersistentExcitation.lean`](Papers/arxiv_2303_06221/PersistentExcitation.lean) prove that for every
     interval-integrable $\Phi : \mathbb{R} \to \mathbb{R}^2$ and every $t_2, \delta_0 \in \mathbb{R}$,
     there exists a unit vector $\omega \in \mathbb{R}^2$ with
     $\int_{t_2}^{t_2+\delta_0} \langle \Phi(\tau), \omega \rangle\, d\tau = 0$, and exhibit a
     concrete persistently exciting signal in $\mathbb{R}^2$ refuting the printed quantifier order.

8. **High-Order Tuner normalization gain threshold (Eq. (13c), Section IV.A.1–IV.A.2, `main.tex:295, 339–345`)**
   - **Printed statement**: Eq. (13c) prints the normalization gain condition as
     $\mu \ge \frac{2\gamma}{\beta}\|P B_p\|_F^2$ (while the Lyapunov calculation on lines 339–345
     also substitutes $2 \|e_u\|^2$ for $e_u^T Q e_u$ and mixes $\|P B_p \Lambda\|_F$ with $\|P B_p\|_F$).
   - **Note**: Because $\Lambda_a$ weights the $(K_x, K_r)$ block by $\lambda_i \le \lambda_{\max}$
     and the $\operatorname{diag}(\hat{\lambda})$ block by $1$, and the cross-term completion of
     squares divides by $q_{\min}$, Lyapunov non-increase ($\dot{V} \le 0$) holds under the
     repaired condition
     `2 * γ * max(λ_max, 1) * ‖B_pᵀ P‖_op^2 / (β * q_min) ≤ μ` (`msacLyapunov_le_initial`,
     `norm_gainErr_le_of_initial_lyapunov`, and `msac_stability`), while strict quadratic
     dissipation ($\dot{V} \le -\frac{q_{\min}}{2}\|e_u\|^2 - \frac{2\beta \min(\lambda_{\min}, 1)}{\gamma}\|\widehat{\Theta}_a - \Xi_a\|_F^2$)
     for Barbalat convergence, global trajectory existence, and uniform asymptotic stability uses
     factor `4`, `4 * γ * max(λ_max, 1) * ‖B_pᵀ P‖_op^2 / (β * q_min) ≤ μ`
     (`deriv_msacLyapunov_le_zero`, `tendsto_augError_and_hotDiff_zero`,
     `msac_stability_with_barbalat`, and `exists_isMSACHOTClosedLoopSol`).
   - **Formal counterexample**:
     `Papers.arxiv_2303_06221.printedHotNormGain_insufficient_fin1` in
     [`MSACStability.lean`](Papers/arxiv_2303_06221/MSACStability.lean) constructs a `Fin 1 × Fin 1` counterexample where
     the printed gain bound $\mu \ge \frac{2\gamma}{\beta}\|P B_p\|_F^2$ holds yet $\dot{V} > 0$.

9. **Shifted error-coordinate origin in Theorem 3, explicit hypotheses in Lemma 1, and minor notation/proof typos (`main.tex:214–216, 287, 406–411, 429–440`)**
   - **Printed statements**: Theorem 3 (`main.tex:411`) prints the equilibrium
     origin of Eqs. (13a)–(13c) as $e_u = 0, \Xi_a = 0, \Theta_a = 0$; Lemma 1
     (`main.tex:406–408`) states finite-time convergence for $z(t) = [e_u(t)^T, \widetilde{\Theta}_a(t)^T]^T$
     on $[t, t + T]$ without repeating $\dot{\Phi}_a$ boundedness or $B_p$ full column rank;
     the proof of Theorem 1 (`main.tex:214–216`) prints $\dot{p}(\tau) = p(\tau)^T A_p - 2 Q(x(\tau) - x_d(\tau))$,
     $p(t_1) = 2 Q (x(t_1) - x_d(t_1))$, and the free-terminal-time condition $0 = l(t_1) + p(t_1)^T(A_p x(t_1) + B_p \Lambda u(t_1))$;
     Eq. (12) (`main.tex:287`) drops the minus sign on $\operatorname{diag}(\tilde{\lambda})\Delta u$;
     and Section IV.B (`main.tex:429, 437, 440`) prints $x(t_0) = x_0$ (rather than $x(t_i)$ at the
     MPC horizon start), $\Lambda$ (rather than $\hat{\Lambda}$), and $\|\widehat{\Theta}_a\| \le \delta$
     (rather than $\|\widetilde{\Theta}_a\| \le \delta$).
   - **Note and formal witness**:
     - Because $\Theta_a = [K_x, K_r, \Lambda]$ is the constant unknown true parameter matrix (e.g.,
       nonzero in Section V), Eqs. (13a)–(13c) and Eq. (12) have their
       equilibrium in shifted error coordinates $(e_u, \Xi_a - \Theta_a, \widetilde{\Theta}_a) = (0, 0, 0)$
       (formalized in `IsHOTPESystem`, `IsUniformlyAsymptoticallyStableOrigin`, and
       `isUniformlyAsymptoticallyStable_msac_origin`).
       `Papers.arxiv_2303_06221.printedTheorem3Origin_not_equilibrium_fin1` in
       [`HOTStability.lean`](Papers/arxiv_2303_06221/HOTStability.lean) witnesses on `Fin 1 × Fin 1` that `Θ_a ≠ 0` and
       that `(e_u, Ξ_a, Θ̂_a) ≡ (0, 0, 0)` satisfies `IsMSACHOTSol` yet violates Eq. (12).
     - In `Lemma 1` (`exists_time_hotLyapunov_le`, `exists_frobNormSq_augParamErr_le_of_pe`), the
       formalization makes explicit boundedness of $\dot{\Phi}_a$ (`hΦ'`), full column rank of
       $B_p$ (`hBp`, deduced from `B_m` full column rank and `IsPlantMatched` in
       `exists_isFullColumnRank_sv`), inclusion of the auxiliary parameter error $\Xi_a - \Theta_a$
       in the initial error norm at $t_1$, and the time interval $[t_1, t_1 + T]$.
     - `hasDerivAt_augError` matches `main.tex:290, 325` with $-\operatorname{diag}(\tilde{\lambda})\Delta u$;
       in the proof of `Theorem 1` (`main.tex:214–216`), the displayed adjoint/transversality lines
       contain proof-only typos (`p(τ)ᵀ A_p` missing the minus sign for `-A_pᵀ p(τ)`, `2 Q` instead
       of `2 Q_f` in `p(t₁)`, and the free-terminal-time equation `H(t₁) = 0` on fixed `[t₀, t₁]`),
       whereas `IsAdjointSol` in [`ConstrainedLQTOptimality.lean`](Papers/arxiv_2303_06221/ConstrainedLQTOptimality.lean)
       uses the exact fixed-horizon adjoint ODE and terminal matrix $Q_f$; and Section IV.B
       (`mpc_optGap_le_sq_plantRHS_of_unsaturated`) starts at $x(t_{1,\mathrm{mpc}})$ with
       $\hat{\Lambda}$ in `ucOptControl` and estimation error bounds on
       $\widehat{K}_x - K_x$, $\hat{\lambda} - \lambda$.

## Source & Attribution

- **Original Work**: *Indirect Adaptive Optimal Control in the Presence of Input Saturation* by
  Sunbochen Tang and Anuradha M. Annaswamy (`arXiv:2303.06221v1`,
  <https://arxiv.org/abs/2303.06221v1>).
- **Copyright**: Copyright © 2023 Sunbochen Tang and Anuradha M. Annaswamy.
- **License**: Licensed under the Creative Commons Attribution 4.0 International License
  (`CC BY 4.0`), <https://creativecommons.org/licenses/by/4.0/> (legal code:
  <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Warranty Disclaimer**: As provided under Section 5 of `CC BY 4.0`, the original material and
  this adapted work are provided without warranties or representations of any kind.
- **Adaptation & Modification Notice**: This repository directory contains an AI-generated Lean 4
  formalization and accompanying documentation adapted from `arXiv:2303.06221`, translating the
  mathematical definitions, lemmas, propositions, theorems, corollaries, and proofs into Lean 4 and
  recording nine minor statement discrepancies in `## Formalization Notes`.
- **No Endorsement**: No endorsement of this formalization by the original authors or licensors is
  implied.
