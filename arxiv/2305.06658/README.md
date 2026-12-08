# Linear System Analysis and Optimal Control of Natural Gas Dynamics in Pipeline Networks

> This formalization is of v6 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Luke S. Baker, Sachin Shivakumar, Dieter Armbruster,
Rodrigo B. Platte, and Anatoly Zlotnik, *Linear System Analysis and Optimal Control of Natural Gas
Dynamics in Pipeline Networks* (`arXiv:2305.06658v6`, 2025-07-24), verified under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Linear System Analysis and Optimal Control of Natural Gas Dynamics in Pipeline Networks*
- **Author(s)**: Luke S. Baker, Sachin Shivakumar, Dieter Armbruster, Rodrigo B. Platte, Anatoly Zlotnik
- **Copyright**: Copyright © 2023–2025 Luke S. Baker, Sachin Shivakumar, Dieter Armbruster, Rodrigo B. Platte, Anatoly Zlotnik (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.06658 (`arXiv:2305.06658v6`, 2025-07-24); arXiv math.OC (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every mathematical definition, PDE/ODE/DAE formulation, transfer-matrix derivation, spectral and
Hurwitz stability theorem, finite-dimensional ODE IVP existence and uniqueness theorem,
variation-of-constants error bound, model-predictive control (MPC) and full-horizon optimal
control (OC) formulation and trajectory existence theorem, interior-point complexity scaling
theorem, and benchmark network model in `arXiv:2305.06658v6` (Sections 2–9, including
Propositions 1–3 and Theorems 1–4) is formalized and proved in `namespace Papers.arxiv_2305_06658`
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). The `v6` revision
(`2025-07-24`) preserves every formalized equation, proposition, and theorem unchanged while
adding clarifying remarks in Section 8.1 (`autosam.tex:677`, confirming the operational box
constraints and noting hyperplane approximations of nonlinear compressor envelopes as an
extension) and Section 10 (`autosam.tex:846`, noting the linearization error of the isothermal
Euler equations (Eq. (1)) as an open problem). Numerical PDE/ODE/MATLAB R2023a
trajectory simulations and empirical solver wall-clock timings reported in Figures 1–6 (including
Figures 5–6 and Tables 1–2 of Section 9) are computational experiments outside the scope of
symbolic theorem proving, while the exact 5-node cyclic and 25-node tree benchmark topologies, the
refined 5-node $95 \times 95$ state space and decision-variable counts, equilibrium optimality and
receding-horizon MPC/OC witnesses, and the 25-node tree refinement parity theorem ($\ne 137$) are
formally verified.

## Module Structure

- **`Papers/arxiv_2305_06658/`**: Root umbrella module re-exporting all ten submodules below.
- **`Papers/arxiv_2305_06658/Defs.lean`** (Sections 3, 4, 5):
  - Directed pipeline network carrier `GasNetwork`, admissibility predicates
    `GasNetwork.HasIncomingAtWithdrawals` and `GasNetwork.IsAdmissibleCompressor`, and incidence
    matrices (`lengthMatrix`, `frictionMatrix`, `areaMatrix`, `weightedIncidence`,
    `supplyIncidence`, `withdrawalIncidence`, `signedIncidence`, `posIncidence`, `negIncidence`).
  - Lumped-element DAE trajectory `GasNetwork.IsDiscretizedDAETrajectory` and **Proposition 1**
    (`GasNetwork.massMatrix`, `GasNetwork.massMatrix_eq_diagonal`,
    `GasNetwork.posDef_massMatrix_iff`, `GasNetwork.exists_gasNetwork_massMatrix_diag_eq_zero`).
  - Nonlinear inertial/friction-dominated network ODE systems
    (`GasNetwork.IsInertialNonlinearODESolution`, `GasNetwork.IsFrictionDominatedNonlinearODESolution`),
    adaptive linearized state matrix `GasNetwork.stateMatrix`, offset `GasNetwork.nominalOffset`, and
    exact Fréchet differentiability (`GasNetwork.hasFDerivAt_nonlinearStateRhs`).
- **`Papers/arxiv_2305_06658/TransferMatrix.lean`** (Sections 2 and 6.2):
  - Single-pipeline parameters `GasNetwork.PipeParams` (including the 5 km benchmark pipe
    `GasNetwork.fig1ShortPipe` of Figure 1), isothermal Euler PDE
    `GasNetwork.IsIsothermalEulerSolution`, simplified PDE `GasNetwork.IsSimplifiedPipeSolution`,
    and exact Darcy-Weisbach friction Fréchet derivative `GasNetwork.hasFDerivAt_darcyFriction`.
  - Frequency-domain linearized ODE propagation (`GasNetwork.IsLinearFreqDomainSolution`,
    `GasNetwork.seriesImpedance`, `GasNetwork.boundary_eval_of_isLinearFreqDomainSolution`,
    `GasNetwork.isLinearFreqDomainSolution_linearFreqSol`), $2 \times 2$ input-to-output transfer
    matrix `GasNetwork.pipeTransferMatrix`, $\alpha = 0$ hyperbolic reduction
    `GasNetwork.pipeTransferMatrix_alpha_zero_eq`, closed-form poles `GasNetwork.pipeTransferPole`,
    left-half-plane stability `GasNetwork.re_pipeTransferPole_neg`, asymptote limit
    `GasNetwork.tendsto_re_pipeTransferPole`, and frequency equivalence `GasNetwork.AreFreqApproxEquiv`.
- **`Papers/arxiv_2305_06658/Discretization.lean`** (Sections 3, 4, and 9.1):
  - Continuous network initial-boundary-value problem `GasNetwork.IsContinuousNetworkIBVP` and
    subsonic specialization `GasNetwork.IsSubsonicContinuousNetworkIBVP`.
  - Subsonic steady-state continuous PDE counterexample
    `GasNetwork.exists_subsonic_steady_ibvp_massMatrix_diag_eq_zero`, spatial FTC integration
    `GasNetwork.spatial_integral_simplified_pde`, lumped-element DAE derivation
    `GasNetwork.isDiscretizedDAETrajectory_of_lumped_quadrature`, topological edge subdivision
    `GasNetwork.refineGasNetwork`, and the 5-node cyclic benchmark network
    `GasNetwork.fiveNodeCyclicRefined` (`GasNetwork.card_fiveNodeCyclic_stateSpace` $= 95$).
- **`Papers/arxiv_2305_06658/Eigenvalues.lean`** (Section 6):
  - **Proposition 2** (`GasNetwork.stateEigenvalues`, `GasNetwork.sum_stateEigenvalues_eq`,
    `GasNetwork.eigenvalueCenterOfGravity`, `GasNetwork.eigenvalueCenterOfGravity_neg`).
  - **Theorem 1** (`GasNetwork.pipeConductanceScale`, `GasNetwork.simplifiedStateMatrix`,
    `GasNetwork.simplifiedStateMatrix_eigenvalues_real_and_neg`,
    `GasNetwork.isHurwitzStable_simplifiedStateMatrix`, and sharpness
    `GasNetwork.not_isHurwitzStable_simplifiedStateMatrix_sinkSource`).
  - **Proposition 3** (`GasNetwork.singlePipe_poleAsymptote_eq_eigenvalueCenterOfGravity`), network
    transfer matrix `GasNetwork.networkTransferMatrix`, poles `GasNetwork.networkTransferPole`,
    asymptote separation `GasNetwork.abs_edgePoleAsymptote_sub_of_uniform`, and the 3-pipe
    gunbarrel cascade network `GasNetwork.gunbarrelCascadeNetwork`.
- **`Papers/arxiv_2305_06658/ErrorDynamics.lean`** (Section 7):
  - Duhamel variation-of-constants formula `GasNetwork.duhamel_integral_eq`, operator-norm bound
    `GasNetwork.norm_duhamel_le`, $L^\infty$ operator-norm exponential decay
    `GasNetwork.exists_linfty_opNorm_exp_decay_of_isHurwitzStable`, and Mean-Value-Theorem
    intermediate Jacobian representation `GasNetwork.exists_mvt_stateMatrix_representation`.
- **`Papers/arxiv_2305_06658/ErrorAnalysis.lean`** (Section 7):
  - **Theorem 2** (`GasNetwork.stateError_norm_le_uniform`,
    `GasNetwork.exists_pos_constants_stateError_le_uniform`, `GasNetwork.uniformErrorBound`,
    `GasNetwork.monotoneOn_uniformErrorBound`, `GasNetwork.rel_stateError_norm_le_uniformErrorBound`,
    `GasNetwork.tendsto_uniformErrorBound_atTop`).
  - **Theorem 3** (`GasNetwork.stateError_norm_le_timeVarying`,
    `GasNetwork.stateError_norm_le_timeVarying_shifted`,
    `GasNetwork.exists_pos_constant_stateError_le_timeVarying`, `GasNetwork.sinusoidalVariation`,
    `GasNetwork.timeVaryingErrorBound`, `GasNetwork.rel_stateError_norm_le_timeVaryingErrorBound`,
    `GasNetwork.timeVaryingErrorBound_le_uniformErrorBound`), plus concrete subsonic Hurwitz-stable
    non-vacuity witness `GasNetwork.unitSubsonicPipe_joint_error_bounds`.
- **`Papers/arxiv_2305_06658/ODEExistence.lean`** (Sections 4, 5, and 7):
  - Global IVP existence and uniqueness for the adaptive linearized network ODE
    (`GasNetwork.exists_isInertialLinearODESolution`,
    `GasNetwork.isInertialLinearODESolution_unique_Icc`,
    `GasNetwork.existsUnique_isInertialLinearODESolution`).
  - Local Picard–Lindelöf IVP existence and uniqueness for the inertial nonlinear network ODE on
    arbitrary finite networks (`GasNetwork.exists_isInertialNonlinearODESolution_local`,
    `GasNetwork.exists_isInertialNonlinearODESolution_Icc`,
    `GasNetwork.isInertialNonlinearODESolution_unique_Icc`).
  - General-network non-equilibrium instantiations of Theorems 2 and 3
    (`GasNetwork.exists_ivp_solutions_stateError_norm_le_uniform`,
    `GasNetwork.exists_ivp_solutions_stateError_norm_le_timeVarying`) and concrete time-varying
    forcing witnesses (`GasNetwork.unitSubsonicPipe_timeVarying_ivp_witness`,
    `GasNetwork.unitSubsonicPipe_timeVarying_envelope_ivp_witness`).
- **`Papers/arxiv_2305_06658/ErrorCounterexample.lean`** (Section 7):
  - Compiling counterexample on `unitSubsonicPipeNetwork`
    (`GasNetwork.exists_counterexample_literal_timeVarying_error_bound`) refuting the literal
    unreversed `exp (τ • A)` convolution kernel in Eq. (33) and Eq. (35) under all standing and
    local hypotheses of Theorems 2 and 3.
- **`Papers/arxiv_2305_06658/ModelPredictiveControl.lean`** (Section 8.1):
  - Compressor energy objectives `GasNetwork.nonlinearStepCost` and `GasNetwork.linearStepCost`,
    exact Fréchet Taylor derivative `GasNetwork.hasFDerivAt_nonlinearStepCost`, operational box
    constraints `GasNetwork.InOperationalBounds`, implicit backward-Euler steps
    `GasNetwork.IsNonlinearEulerStep` and `GasNetwork.IsLinearEulerStep`, single-step and
    recursive MPC (`GasNetwork.IsNonlinearMPCStepOptimal`, `GasNetwork.IsLinearMPCStepOptimal`,
    `GasNetwork.IsNonlinearMPCTrajectory`, `GasNetwork.IsLinearMPCTrajectory`), compactness and
    global minimizer existence for both nonlinear and linear MPC subproblems
    (`GasNetwork.isCompact_nonlinearMPCStepFeasibleSet`,
    `GasNetwork.exists_isNonlinearMPCStepOptimal`, `GasNetwork.exists_isLinearMPCStepOptimal`,
    `GasNetwork.isLinearMPCStepOptimal_of_isLocalMinOn`), and general receding-horizon trajectory
    existence and steady-state producers (`GasNetwork.exists_isNonlinearMPCTrajectory`,
    `GasNetwork.exists_isLinearMPCTrajectory`, `GasNetwork.isNonlinearMPCTrajectory_of_steady`,
    `GasNetwork.isLinearMPCTrajectory_of_steady`).
- **`Papers/arxiv_2305_06658/OptimalControl.lean`** (Sections 8.2 and 9):
  - Full-horizon optimal control (`GasNetwork.IsNonlinearOCOptimal`, `GasNetwork.IsLinearOCOptimal`,
    `GasNetwork.isCompact_nonlinearOCFeasibleSet`, `GasNetwork.exists_isNonlinearOCOptimal`,
    `GasNetwork.exists_isLinearOCOptimal`), MPC suboptimality
    (`GasNetwork.cumulativeNonlinearCost_oc_le_mpc`), **Theorem 4**
    (`GasNetwork.singleStepVarCount`, `GasNetwork.ocVarCount`,
    `GasNetwork.linearOCScale_div_linearMPCScale`,
    `GasNetwork.isTheta_linearOCScale_mul_linearMPCScale`,
    `GasNetwork.twentyFour_rpow_three_halves_gt_hundred`), symmetric relative error metrics
    `GasNetwork.maxSymmetricRelError`, formal verification of the 5-node cyclic network
    ($98$ single-step variables, $2352$ 24-hour OC variables, equilibrium feasibility, global
    optimality, and receding-horizon MPC/OC comparison witnesses
    `GasNetwork.fiveNodeCyclicRefined_isNonlinearMPCTrajectory_equilibrium`,
    `GasNetwork.fiveNodeCyclicRefined_isLinearMPCTrajectory_equilibrium`,
    `GasNetwork.fiveNodeCyclicRefined_isNonlinearOCOptimal_equilibrium`,
    `GasNetwork.fiveNodeCyclicRefined_cumulativeNonlinearCost_oc_le_mpc`), and the 25-node tree
    network topology from Figure 6 (`GasNetwork.twentyFiveNodeTreeNetwork`,
    `GasNetwork.card_compressorFinset_twentyFiveNodeTreeNetwork`,
    `GasNetwork.sum_length_twentyFiveNodeTreeNetwork`,
    `GasNetwork.refined_stateSpace_even_of_card_vw_eq_card_edge`,
    `GasNetwork.twentyFiveNodeTreeRefined_parity_and_varCounts`).

## Formalization Notes

Seven localized statement discrepancies were identified between the compiled LaTeX source of
`arXiv:2305.06658v6` (`autosam.tex`) and the exact mathematical
statements; all six substantive discrepancies (items 1–4, 6, and 7) are verified by compiling
counterexamples or disproofs on genuine carriers satisfying all standing hypotheses of the paper,
item 5 is an undefined stray matrix symbol, and all seven are accompanied by the exact repaired
statements and all downstream proofs.

1. **Density Jacobian exponent in Eq. (4) (Section 2.2, `autosam.tex:173`)**:
   The compiled source prints $\alpha = \frac{\lambda \overline{\varphi}|\overline{\varphi}|}{2 D \overline{\rho}}$
   with first power of $\overline{\rho}$ in the denominator, whereas differentiating
   $f(\rho, \varphi) = -\frac{\lambda}{2 D} \frac{\varphi |\varphi|}{\rho}$ with respect to
   $\rho > 0$ gives $\alpha = -\frac{\partial f}{\partial \rho}(\overline{\rho}, \overline{\varphi})
   = \frac{\lambda \overline{\varphi}|\overline{\varphi}|}{2 D \overline{\rho}^2}$.
   `GasNetwork.pipeJacobianAlpha` uses the exact $\overline{\rho}^2$ denominator (verified in
   `GasNetwork.hasFDerivAt_darcyFriction`, `TransferMatrix.lean`), and
   `GasNetwork.paperAlphaFormula_ne_deriv_darcyFriction_fig1` proves that the printed formula
   `GasNetwork.paperAlphaFormula` disagrees with the true partial derivative on the 5 km benchmark
   pipe `GasNetwork.fig1ShortPipe` ($\overline{\rho} = 35\ \mathrm{kg/m^3}$).

2. **Series impedance sign in Section 2.2 prose (`autosam.tex:176`)**:
   Following Eq. (3), the prose writes $z(s) = \delta s - \beta$
   (`GasNetwork.paperSeriesImpedance`), whereas taking the Laplace transform of
   Eq. (3b) gives $z(s) = \delta s + \beta$ (`GasNetwork.seriesImpedance`), which
   is required for boundary propagation (`GasNetwork.boundary_eval_of_isLinearFreqDomainSolution`,
   `GasNetwork.isLinearFreqDomainSolution_linearFreqSol`) and left-half-plane poles
   (`GasNetwork.re_pipeTransferPole_neg`, `TransferMatrix.lean`).
   `GasNetwork.paperSeriesImpedance_counterexample_fig1` proves on `GasNetwork.fig1ShortPipe`
   ($\overline{\rho} = 35$, $\overline{\varphi} = 300$, $\alpha = 0$, $\delta = 1$, $P^0 = 0$,
   $\Phi^0 = 1$) that the unique frequency-domain ODE solution at $s = 0$ satisfies
   $P_0(\ell) = -\beta \ell / \sigma^2$, whereas substituting `GasNetwork.paperSeriesImpedance`
   into Eq. (5a) (`GasNetwork.paperOutletDensityUnitFlux`) converges to the
   opposite sign $+\beta \ell / \sigma^2 \ne -\beta \ell / \sigma^2$ as $s \to 0$ ($s \ne 0$).

3. **Positive definiteness of $\Lambda = Q_\ell^T X L Q_\ell$ in Proposition 1 and edge subscript
   in Theorem 1 (Sections 4 and 6.1, `autosam.tex:315, 420`)**:
   Proposition 1 asserts unconditionally for any connected, loopless, supply-outgoing network that
   $\Lambda = Q_\ell^T X L Q_\ell \succ 0$, and Theorem 1 invokes $\Lambda^{-1}$ while omitting the
   edge subscript $k$ on $|\overline{\varphi}_k|$ in $R_{kk}$. Under connectedness, looplessness,
   and supply-outgoing orientation alone, a withdrawal node $j \in V_w$ can have only outgoing pipes
   (carrying negative signed flux), yielding ${}_{\mapsto} j = \emptyset$ and $\Lambda_{j,j} = 0$
   even for an exact subsonic steady-state continuous IBVP solution with $\mu \equiv 1$ and
   $w_j > 0$. `GasNetwork.massMatrix_eq_diagonal` proves the diagonal formula unconditionally,
   `GasNetwork.exists_gasNetwork_massMatrix_diag_eq_zero` (`Defs.lean`) and
   `GasNetwork.exists_subsonic_steady_ibvp_massMatrix_diag_eq_zero` (`Discretization.lean`)
   construct the counterexamples, and `GasNetwork.posDef_massMatrix_iff` (`Defs.lean`) establishes
   the sharp necessary and sufficient criterion $\Lambda \succ 0 \iff
   \text{GasNetwork.HasIncomingAtWithdrawals}$ (implied automatically by positive inlet fluxes
   balancing nonnegative withdrawals: `GasNetwork.hasIncomingAtWithdrawals_of_pos_flux_balance` and
   `GasNetwork.hasIncomingAtWithdrawals_of_isContinuousNetworkIBVP_pos_inlet_flux`). Theorem 1 is
   proved with the edge-indexed conductance scale $R_{kk}$ under `HasIncomingAtWithdrawals`
   (`GasNetwork.simplifiedStateMatrix_eigenvalues_real_and_neg`,
   `GasNetwork.isHurwitzStable_simplifiedStateMatrix`, `Eigenvalues.lean`), with sharpness witness
   `GasNetwork.not_isHurwitzStable_simplifiedStateMatrix_sinkSource`.

4. **Flux-sign cancellation in Section 6.3 pole-asymptote separation prose (`autosam.tex:486`)**:
   Section 6.3 states that the separation $|c_{k_1} - c_{k_2}|$ between real-part asymptotes
   $c_k = -\beta_k / 2 = -\lambda_k |\overline{\varphi}_k| / (2 D_k \overline{\rho}_k)$ is
   proportional to $|\overline{\varphi}_{k_1} - \overline{\varphi}_{k_2}|$. For matching
   $(\lambda, D, \overline{\rho})$, the exact identity is
   $|c_{k_1} - c_{k_2}| = \frac{\lambda}{2 D \overline{\rho}} \bigl||\overline{\varphi}_{k_1}| -
   |\overline{\varphi}_{k_2}|\bigr|$ (`GasNetwork.abs_edgePoleAsymptote_sub_of_uniform`), which
   equals $|\overline{\varphi}_{k_1} - \overline{\varphi}_{k_2}|$ when
   $\overline{\varphi}_{k_1}, \overline{\varphi}_{k_2} \ge 0$
   (`GasNetwork.abs_edgePoleAsymptote_sub_of_uniform_nonneg`) but vanishes when
   $\overline{\varphi}_{k_1} = -\overline{\varphi}_{k_2} \ne 0$
   (`GasNetwork.abs_edgePoleAsymptote_sub_eq_zero_of_eq_neg`, `Eigenvalues.lean`).

5. **Stray matrix symbol in Eq. (34) (Section 7, `autosam.tex:599`)**:
   Eq. (34) prints $\|e^{\overline{A} P \tau}\|$ with an undefined matrix
   $P$, whereas Eq. (28) and the sinusoidal time-varying error bound in Section 7 use
   $\|e^{\overline{A} \tau}\|$.
   `GasNetwork.uniformErrorBound` (`ErrorAnalysis.lean`) uses
   `‖NormedSpace.exp (τ • G.stateMatrix ρBar φBar μBar)‖`, matching Eq. (28) in
   `GasNetwork.rel_stateError_norm_le_uniformErrorBound`.

6. **Convolution time argument in Eq. (33), Eq. (35), and the sinusoidal time-varying error bound
   (Section 7, `autosam.tex:569, 606, 617, 627`)**:
   For $\dot{\bm{e}}(\tau) = \overline{A}\bm{e}(\tau) + \bm{r}(\tau)$ with $\bm{e}(0) = 0$, the
   exact Duhamel integral is $\bm{e}(t) = \int_0^t e^{\overline{A}(t - \tau)} \bm{r}(\tau)\,d\tau$
   (`GasNetwork.duhamel_integral_eq`, `ErrorDynamics.lean`). For constant envelopes (Theorem 2),
   the substitution $\tau \mapsto t - \tau$ yields Eq. (28) unchanged; for time-varying
   envelopes $\gamma(\tau)$ (Theorem 3), the valid bound is
   $\|\bm{e}(t)\|_\infty \le c \int_0^t \gamma^2(\tau) \|e^{\overline{A}(t - \tau)}\|_\infty\,d\tau
   = c \int_0^t \gamma^2(t - \tau) \|e^{\overline{A}\tau}\|_\infty\,d\tau$
   (`GasNetwork.norm_duhamel_le`, `GasNetwork.stateError_norm_le_timeVarying`,
   `GasNetwork.stateError_norm_le_timeVarying_shifted`,
   `GasNetwork.rel_stateError_norm_le_timeVaryingErrorBound`, `ErrorAnalysis.lean`).
   `GasNetwork.exists_counterexample_literal_timeVarying_error_bound` (`ErrorCounterexample.lean`)
   proves on `GasNetwork.unitSubsonicPipeNetwork` that for every fixed constant $c > 0$ (including
   the explicit constant $c = a / (1 - \gamma_{\max})^2 + b / (1 - \gamma_{\max})$ of
   `autosam.tex:617`), there exists a continuous withdrawal profile, exact nonlinear and linearized
   ODE solutions starting at the nominal subsonic state, and a nonnegative variation envelope
   $0 \le \gamma(\tau) \le 1/4$ strictly violating both the literal unreversed
   `exp (τ • stateMatrix)` integral of Eq. (33) and the literal unreversed Eq. (35).

7. **State-matrix dimension parity for the 25-node tree network (Section 9.2, `autosam.tex:833`)**:
   Section 9.2 specifies a 25-node tree with one supply node (`|V_s| = 1`, `|V_w| = 24`) and 24
   edges (`|E| = 24`, Figure 6), refined into edge segments with $\ell_k \le 10$ km, and states
   that the resulting state matrix $\overline{A}$ has size $137 \times 137$. Under Section 4's
   edge-subdivision refinement (`GasNetwork.refineGasNetwork`, `Discretization.lean`), every
   network with $|V_w| = |E|$ satisfies $|\hat{V}_w| = |\hat{E}|$, so the state-space dimension
   $|\hat{V}_w| + |\hat{E}| = 2 |\hat{E}|$ is always even and can never equal $137$ (whereas
   counting the supply node alongside 68 refined edges gives $69 + 68 = 137$).
   `GasNetwork.refined_stateSpace_even_of_card_vw_eq_card_edge` proves this parity identity for
   any network with $|V_w| = |E|$, and `GasNetwork.twentyFiveNodeTreeRefined_parity_and_varCounts`
   instantiates it on the explicit Figure 6 topology `GasNetwork.twentyFiveNodeTreeNetwork`
   (`OptimalControl.lean`), giving the exact even dimension $2 |\hat{E}| \ne 137$, single-step
   variable count $2 |\hat{E}| + 5$, and 24-hour OC variable count $24 (2 |\hat{E}| + 5)$.
