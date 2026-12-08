# Differentially Private Distributed Estimation and Learning (`arXiv:2306.15865v5`)

> This formalization is of v5 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Marios Papachristou and M. Amin Rahimian, *"Differentially Private
Distributed Estimation and Learning"* (`arXiv:2306.15865v5`), proved entirely under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Differentially Private Distributed Estimation and Learning*
- **Author(s)**: Marios Papachristou, M. Amin Rahimian
- **Copyright**: Copyright © 2023 Marios Papachristou, M. Amin Rahimian (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.15865 (`arXiv:2306.15865v5`); DOI: https://doi.org/10.1080/24725854.2024.2337068; IISE Transactions, 2024
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Theoretical coverage**: All compiled mathematical definitions, algorithms, theorems,
  corollaries, propositions, and formal remarks in `linear_updates.tex`
  (Sections 2--4 and Appendices A--C) are formalized on canonical `Mathlib`, `TauCeti`, and
  `PaperLib` carriers, together with genuine counterexamples and repaired statements for each
  source discrepancy documented in [Formalization Notes](#formalization-notes).
- **Empirical / numerical boundaries**: Section 5 and the accompanying
  dataset plots on the German Households (`milojkovic2018gem`) and US Power Grid
  (`watts1998collective`) datasets contain empirical simulations rather than mathematical theorems
  and are excluded as non-theorem experimental prose. Note that Section 3.1's Informal Theorem,
  Table 1, and Table 2 summarize the same main theorems formalized precisely in `MVUE.lean`,
  `MVUENetworkDP.lean`, `OnlineLearning.lean`, and `HeterogeneousBudgets.lean`.
- **Smooth sensitivity and dynamic/online hypotheses**: Laplace variance optimality is established
  under metric-shift indistinguishability (`IsMetricShiftIndistinguishable`) and log-Lipschitz
  differentiable densities (with a unit-step staircase counterexample in `LaplaceOptimality.lean`);
  Nissim--Raskhodnikova--Smith smooth sensitivity $(\varepsilon, \delta)$-DP is proved under an
  explicit $\gamma$-calibration condition; and dynamic/directed/heterogeneous extensions in
  Appendix C incorporate the sharp repairs verified in [Formalization Notes](#formalization-notes).

## Module Inventory

- **Umbrella**: `Papers/arxiv_2306_15865/` (`Papers.arxiv_2306_15865`) re-exports all eight
  paper modules.
- **Reusable prerequisite library module**:
  - `PaperLib/InformationTheory/DifferentialPrivacy/LaplaceOptimality.lean`: Metric-shift
    indistinguishability on $\mathbb{R}$, exponential tail lower bound, Koufogiannis--Han--Pappas
    scalar Laplace variance optimality ($2/\alpha^2$), differentiable log-Lipschitz density bridge
    (with smooth Cauchy witness), and unit-step staircase sharpness counterexample.
- **Paper modules (`namespace Papers.arxiv_2306_15865`)**:
  - `Papers/arxiv_2306_15865/Defs.lean`: One-parameter exponential families, centralized MVUE,
    graph-compatible symmetric doubly stochastic matrices, spectral gap $\beta^\star$, standard and
    modified Metropolis--Hastings weights, Signal/Network DP mechanisms and global/smooth
    sensitivities (including linearized log-normal sensitivity), Algorithms 1--5, Total Error /
    CoP / CoD triangle decomposition, and Appendix B Rizk et al. graph-homomorphic updates.
  - `Papers/arxiv_2306_15865/SpectralContraction.lean`: Orthogonal decomposition along
    $\frac{1}{\sqrt{n}}\mathbf{1}$, spectral contraction on $\mathbf{1}^\perp$, least-squares
    optimality of centralized MVUE (Appendix B), and non-private MVUE Cost of Decentralization and
    convergence time bounds.
  - `Papers/arxiv_2306_15865/MVUE.lean`: Theorem 3.1 (`mvue_cop_sq_bound`, `mvue_cop_bound`,
    `mvue_totalError_bound`, `mvue_totalError_bound_random`, `mvue_laplace_optimal_signalDP`,
    `mvue_laplace_optimal_signalDP_density`, `mvue_signalDP_totalError_laplace`,
    `mvue_signalDP_totalError_laplace_linear`, and joint non-vacuity witness
    `mvue_signalDP_joint_witness`).
  - `Papers/arxiv_2306_15865/MVUENetworkDP.lean`: Corollary 3.2 (`mvue_networkDP_totalError_laplace`),
    end-to-end joint Signal DP post-processing (`mvue_joint_postprocessing_signalDP`), repeated-noise
    MVUE divergence (`repeatedNoiseMVUE_tendsto_atTop`), smooth-sensitivity $(\varepsilon,
    \delta)$-DP (`laplace_smoothSensitivity_approxIndistinguishable`,
    `laplace_smoothSensitivity_approxIndistinguishable_explicit`), and counterexamples for Section
    A.2 (`erratum_secA2_network_dp_t1_fails`, `erratum_secA2_network_dp_t2_fails`,
    `erratum_secA2_marginal_inversion_false`), $K_n$ tightness
    (`erratum_mvue_tightness_complete_graph`), and unbounded exact log-normal smooth sensitivity
    (`not_bddAbove_smoothSensitivity_log`).
  - `Papers/arxiv_2306_15865/OnlineLearning.lean`: Algorithm 4 and 5 sensitivity analyses
    (`onlineSignalDP_step_isMetricSignalDP`, `alg4_network_sensitivity_bound`,
    `alg4_network_sensitivity_tendsto`, `onlineNetworkDP_step_isMetricNetworkDP`,
    `onlineNetworkDP_sensitivity_tendsto`), Theorems 4.1 and 4.2 (`onlineSignalDP_*`,
    `onlineNetworkDP_*`), non-constant initialization counterexample for Theorem 4.2(1)
    (`erratum_online_network_nonconstant_init`), and joint witness `online_learning_joint_witness`.
  - `Papers/arxiv_2306_15865/DynamicNetworks.lean`: Appendix C.1 Proposition C.1 counterexamples and
    repaired finite-time geometric convergence under `GraphSequenceBConnected`
    (`dynamic_mvue_finite_time_convergence`, `dynamic_mvue_finite_time_witness`), plus Appendix C.2
    directed-network stationary consensus (`directed_mvue_tendsto_stationary`,
    `directed_private_mvue_tendsto_stationary`, `directed_mvue_variance_ge_uniform`,
    `erratum_directed_left_vs_right_eigenvector`).
  - `Papers/arxiv_2306_15865/DynamicOnlineLearning.lean`: Appendix C.1 eq. `(supp:eq:time_varying)`
    harmonic divergence counterexample (`erratum_propC2_verbatim_diverges`), repaired Signal DP and
    Network DP dynamic online updates, almost-sure convergence via Robbins--Siegmund
    `IsAlmostSupermartingale` (`repairedDynamicOnline_ae_tendsto`,
    `repairedDynamicOnlineNetwork_ae_tendsto`), and infinite i.i.d. Rademacher witness
    `repairedDynamicOnline_ae_tendsto_witness`.
  - `Papers/arxiv_2306_15865/HeterogeneousBudgets.lean`: Appendix C.3 and Table 2 bounds for MVUE
    and online learning (`heterogeneous_mvue_totalError_laplace`,
    `heterogeneous_mvue_networkDP_totalError_laplace`, `erratum_table2_mvue_missing_sqrt_n`,
    `heterogeneous_onlineSignalDP_totalError_laplace`,
    `heterogeneous_onlineNetworkDP_totalError_laplace`), joint eavesdropper privacy
    (`heteroProductLaplace_isApproxIndistinguishable`), Proposition C.3 counterexamples and KKT
    water-filling optimality (`erratum_propC3_closed_form_suboptimal`,
    `erratum_propC3_ratio_le_one_fails`, `heteroBudget_waterfilling_existsUnique`,
    `heteroBudget_isMinOn_of_waterfilling`, `heteroBudget_isMinOn_of_sum_le`,
    `heteroBudget_lower_bound`, `heteroBudget_upper_bound_of_le_max`), convex local-neighborhood
    problem (`IsLocalHeteroBudgetFeasible`, `convexOn_heteroPrivacyObj`,
    `convex_isLocalHeteroBudgetFeasible`), and joint witness `heteroBudget_joint_witness`.

## Verification

On the frozen submission commit:

```bash
lake build --no-ansi -q PaperLib.InformationTheory.DifferentialPrivacy.LaplaceOptimality 'Papers.arxiv_2306_15865'
lake exe runLinter --no-build PaperLib.InformationTheory.DifferentialPrivacy.LaplaceOptimality 'Papers.arxiv_2306_15865'
lake exe module-system PaperLib.InformationTheory.DifferentialPrivacy.LaplaceOptimality 'Papers.arxiv_2306_15865'
lake exe axioms --module PaperLib.InformationTheory.DifferentialPrivacy.LaplaceOptimality
lake exe axioms --module 'Papers.arxiv_2306_15865'
```

## Formalization Notes

This document records mathematical discrepancies identified during the Lean 4 formalization of
Marios Papachristou and M. Amin Rahimian, *"Differentially Private Distributed Estimation and
Learning"* (`arXiv:2306.15865v5`, `linear_updates.tex`), together with the corresponding Lean
counterexamples and repaired formulations proved under standard Lean axioms.

1. **Unit-step vs. metric-shift differential privacy in Laplace variance optimality**
   (`Section 2.3.1`, lines 374--376; `Section 3.1`, Theorem 3.1(2), line 421; `Appendix A.1`,
   lines 703--725).
   - **Discrepancy**: Section 2.3.1 defines $\varepsilon$-Signal DP in terms of unit-step adjacent
     inputs $\|s_{i,t} - s'_{i,t}\|_1 \le 1$ (`IsUnitSignalDP`), whereas Appendix A.1 claims
     $\varepsilon$-DP is equivalent to the pointwise derivative constraint
     $|p'_{d_j}(u)| \le (\varepsilon/\Delta)p_{d_j}(u)$ and appeals to Koufogiannis, Han, and
     Pappas (2017) to conclude that $\mathrm{Lap}(\Delta/\varepsilon)$ minimizes noise variance
     among all $\varepsilon$-DP noise laws.
   - **Counterexample**: In
     `PaperLib/InformationTheory/DifferentialPrivacy/LaplaceOptimality.lean`,
     `InformationTheory.exists_unit_step_indistinguishable_variance_lt_laplace` and
     `InformationTheory.exists_unit_step_not_isMetricShiftIndistinguishable` construct an explicit
     centered continuous-density probability law satisfying unit-step
     $(\varepsilon, 0)$-shift indistinguishability for all $|u - v| \le 1$ (at $\varepsilon = 12$)
     whose variance is strictly smaller than $2/\varepsilon^2$ (cf. Geng and Viswanath 2016).
   - **Repair**: Laplace variance optimality ($2(\Delta/\varepsilon)^2 \le \mathrm{Var}(\mu)$) is
     proved in `InformationTheory.variance_laplaceMeasure_le_of_isMetricShiftIndistinguishable`,
     `mvue_laplace_optimal_signalDP`, `onlineSignalDP_laplace_optimal`, and
     `onlineNetworkDP_laplace_optimal` under metric-shift indistinguishability
     `InformationTheory.IsMetricShiftIndistinguishable (ε / Δ)`, as well as under the
     differentiable log-Lipschitz density condition $|p'(u)| \le (\varepsilon/\Delta)p(u)$ in
     `InformationTheory.two_div_sq_le_integral_sq_mul_of_abs_deriv_le` and
     `mvue_laplace_optimal_signalDP_density`.

2. **Exact smooth sensitivity of the log-normal sufficient statistic and $\gamma$-calibration**
   (`Section 3.1`, eq. `(9)`, lines 438--444; `Section 5`, line 595).
   - **Discrepancy**: Line 438 defines the exact $\gamma$-smooth sensitivity of $\xi(s)$ as
     $S^*_{\xi,\gamma}(s) = \max_{k>0} \{e^{-\gamma k} \max_{s': |s'-s|=k} |\xi(s') - \xi(s)|\}$,
     and eq. `(9)` (line 443) equates this for $\xi(s) = \log s$ ($s > 0$) to
     $\max_{k>0}\{e^{-\beta k}(k/s)\} = 1/(e\gamma s)$. When $s'$ ranges freely over $(0, \infty)$
     without a positive lower bound away from $0$, $k = s - s'$ remains bounded by $s$ as
     $s' \to 0^+$ while $|\log s' - \log s| \to +\infty$. Moreover, line 438 sets
     $\gamma = \varepsilon / (2\ln(2/\delta))$ with no upper bound on $\varepsilon$ (and Section 5,
     line 595 applies this at $\varepsilon = 10, \delta = 0.01$), whereas Nissim--Raskhodnikova--Smith
     (2007, Corollary 2.4) requires $\gamma$ to satisfy a small-$\gamma$ calibration constraint relative
     to $\varepsilon$ and $\ln(2/\delta)$ so that $\gamma + e^\gamma \varepsilon / 2 + (e^\gamma - 1)\ln(2/\delta) \le \varepsilon$.
   - **Counterexample**: In `Papers/arxiv_2306_15865/MVUENetworkDP.lean`,
     `not_bddAbove_smoothSensitivity_log` proves that for every $\gamma \in \mathbb{R}$ and every
     $s > 0$, the exact set $\{e^{-\gamma k}|\log s' - \log s| : k > 0, s' > 0, |s'-s|=k\}$ is not
     bounded above.
   - **Repair**: The closed form $1/(e\gamma s)$ holds for the linearized local-sensitivity
     surrogate `linearizedLogNormalSmoothSensitivity` (`linearizedLogNormalSmoothSensitivity_eq`,
     `linearizedLogNormalSmoothSensitivity_eps_delta` in `Defs.lean`). The Nissim--Raskhodnikova--Smith
     (2007, Corollary 2.4) $(\varepsilon, \delta)$-DP guarantee for scale $2 S(s)/\varepsilon$ is
     proved under explicit $\gamma$-calibration bounds in
     `laplace_smoothSensitivity_approxIndistinguishable`, and unconditionally for bounded budgets
     $\varepsilon, \delta \in (0, 1]$ in `laplace_smoothSensitivity_approxIndistinguishable_explicit`
     (with $\gamma = \varepsilon / (8(1 + \ln(2/\delta)))$).

3. **Round-wise Network DP preservation and marginal inversion for MVUE**
   (`Section 3.1` Remark, line 447; `Appendix A.2`, lines 738--760, unnumbered display at line 755).
   - **Discrepancy**: Appendix A.2 argues by induction on $t$ that `privateMVUE` preserves
     $\varepsilon$-Network DP with respect to $(s_i, \{\nu_{j,t-1}\}_{j \in \mathcal{N}_i})$ at
     every round $t \ge 1$ whenever $A$ is nonsingular, writing
     $\Pr[\nu_{i,t+1} = x_i] = \Pr[\nu_{i,t} = (A^{-1}\vec{x})_i]$ in the unnumbered display at
     line 755.
   - **Counterexamples**: In `Papers/arxiv_2306_15865/MVUENetworkDP.lean`, on the invertible
     symmetric doubly stochastic matrix $A = \begin{pmatrix} 1/4 & 3/4 \\ 3/4 & 1/4 \end{pmatrix}$
     with $\xi = \mathrm{id}$ ($\Delta = 1$, $\max_{j \neq i} a_{ij} = 3/4$, $\max\{a,\Delta\}=1$):
     - At $t = 1$ (`erratum_secA2_network_dp_t1_fails`), $\nu_{i,1} = a_{ii}\xi(s_i) +
       \sum_{j \in \mathcal{N}_i} a_{ij}\nu_{j,0} + a_{ii} d_i$ scales initial noise $d_i$ by
       $a_{ii} = 1/4$, violating `IsUnitNetworkDP` for all $\varepsilon < 3$.
     - At $t \ge 2$ (`erratum_secA2_network_dp_t2_fails`), the deterministic update adds zero fresh
       conditional noise (`Measure.dirac`), violating `IsUnitNetworkDP` for every
       $\varepsilon \in \mathbb{R}$.
     - The marginal inversion display at line 755 (`erratum_secA2_marginal_inversion_false`) is
       invalid because $(A^{-1}\vec{x})_0 = -\frac{1}{2}x_0 + \frac{3}{2}x_1$ depends on other
       coordinates $x_1$ and $A$ couples independent coordinate noise laws.
   - **Repair**: End-to-end joint $\varepsilon$-Signal DP of the round-$t$ vector $\vec{\nu}_t$ with
     respect to the initial signal vector $s$ holds for every $t \ge 0$ by post-processing immunity
     (`mvue_joint_postprocessing_signalDP`), and Corollary 3.2's Total Error bound
     (`mvue_networkDP_totalError_laplace`) holds unconditionally.

4. **Complete-graph tightness claim for MVUE Total Error**
   (`Section 3.1` "Tightness of Analysis", line 455; `Appendix A.1`, display `\label{supp:eq:mvue_total_bound}`, line 730).
   - **Discrepancy**: Line 455 asserts that on $K_n$ ($a_{ij} = 1/n$, $\beta^\star = 0$,
     $\xi = \mathrm{id}$, $\Delta = 1$), the Total Error converges to $1/\varepsilon$ as
     $n \to \infty$ and display `\label{supp:eq:mvue_total_bound}` (line 730) holds with equality.
   - **Counterexample**: In `Papers/arxiv_2306_15865/MVUENetworkDP.lean`,
     `erratum_mvue_tightness_complete_graph` shows that for $t \ge 1$ and independent
     $d_j \sim \mathrm{Lap}(0, 1/\varepsilon)$, $\beta^\star(K_n) = 0$
     (`spectralBeta_completeConsensus_eq_zero`), the exact MSE is $2/\varepsilon^2$, and
     $\mathrm{TE} \le \sqrt{2}/\varepsilon$ for all $n \ge 2$, whereas the
     `\label{supp:eq:mvue_total_bound}` (line 730) upper bound evaluates to
     $\sqrt{2n}/\varepsilon \to \infty$ as $n \to \infty$.

5. **Algorithm 4 Network DP sensitivity limit and Theorem 4.2(1) initialization condition**
   (`Section 4.1`, line 466; `Section 4.3`, Theorem 4.2(1), lines 532--537).
   - **Discrepancy**:
     - Line 466 states that the Network DP sensitivity of Algorithm 4 (`onlineSignalDP`),
       $\max\{\Delta/t, \frac{t-1}{t}\max_{j \in \mathcal{N}_i} a_{ij}\}$, approaches $1$ as
       $t \to \infty$. In fact, `alg4_network_sensitivity_tendsto` (`OnlineLearning.lean`) proves
       that this sensitivity converges to `maxNeighborWeight G A i` ($\max_{j \in \mathcal{N}_i}
       a_{ij}$), which can be strictly smaller than $1$ (for instance `1 / 4` in
       `online_learning_joint_witness`), though still non-vanishing whenever $A$ has a positive
       neighbor weight.
     - Theorem 4.2(1) (lines 532--537) omits any uniformity condition on the initial beliefs
       $\nu_0$. Unlike Algorithm 4, Algorithm 5 (`onlineNetworkDP`) has transition matrix
       $C(1) = B(1) - I = A - I$, which annihilates constant vectors $c_0 \mathbf{1}$
       (`onlineNetworkProd_zero_mulVec_const`) but need not annihilate non-constant $\nu_0$.
   - **Counterexample**: `erratum_online_network_nonconstant_init` (`OnlineLearning.lean`) constructs
     $A = \begin{pmatrix} 3/4 & 1/4 \\ 1/4 & 3/4 \end{pmatrix}$, zero signals and zero noise
     ($v = 0$, $d = 0$, $m = 0$), and $\nu_0 = (1, -1)^\top$, proving
     $0 < \|\vec{\nu}_t - \mathbf{1}m\|_2$ for all $t \ge 1$ ($\sqrt{2}/2$ at $t=1$), whereas the
     stated Theorem 4.2(1) bound evaluates to $0$.
   - **Repair**: Theorems 4.2(1) and 4.2(2) hold unconditionally under uniform initial beliefs
     $\nu_0 = c_0 \mathbf{1}$ (`onlineNetworkDP_totalError_bound`,
     `onlineNetworkDP_totalError_laplace`).

6. **Proposition C.1 (Dynamic MVUE): missing connectivity and zero-sum noise hypotheses**
   (`Appendix C.1`, lines 906--912).
   - **Discrepancy**: Proposition C.1 asserts that modified Metropolis--Hastings MVUE dynamics
     converge to $\hat{m}_\theta$ in finite time whenever $G_t$ contains no isolated nodes for all
     $t \in \mathbb{N}$.
   - **Counterexamples**: In `Papers/arxiv_2306_15865/DynamicNetworks.lean`:
     - `erratum_propC1_no_isolated_disconnected`: on $n = 4$ with the static 2-edge matching
       ($0 \sim 1$, $2 \sim 3$), every node has degree $1$, yet balanced initial values
       $x_0 = (1, 1, -1, -1)^\top$ remain stationary with constant error $2$ for all $t$.
     - `erratum_propC1_private_noise_offset`: even on connected $K_2$, nonzero-sum privacy noise
       $d = (1, 1)^\top$ shifts the stationary limit of `timeVaryingMVUE` to $\hat{m}_\theta + 1$
       with permanent error $\sqrt{2}$ for all $t \ge 1$.
   - **Repair**: Under uniform $B$-step union connectivity (`GraphSequenceBConnected G B`),
     modified Metropolis--Hastings dynamics converge geometrically in blocks of $B$ and reach
     $\rho$-accuracy in explicit finite time (`dynamic_mvue_finite_time_convergence`).

7. **Appendix C.1 display `\label{supp:eq:time_varying}` and Proposition C.2: divergence of verbatim update**
   (`Appendix C.1`, display `\label{supp:eq:time_varying}`, lines 919--921, and Proposition C.2, lines 925--927).
   - **Discrepancy**: Display `\label{supp:eq:time_varying}` (lines 919--921) writes
     $\vec{\nu}_t = \frac{t-1}{t}\vec{\nu}_{t-1} + \frac{1}{t}A(t)\vec{\nu}_{t-1} +
     \frac{1}{t}(\vec{\xi}_t + \vec{d}_t)$, whose coefficients on $\vec{\nu}_{t-1}$ and
     $A(t)\vec{\nu}_{t-1}$ sum to $1$ rather than $(t-1)/t$ (leaving the new signal contribution
     undiscounted relative to prior beliefs).
   - **Counterexample**: In `Papers/arxiv_2306_15865/DynamicOnlineLearning.lean`,
     `erratum_propC2_verbatim_diverges` proves that even on static connected $K_2$ (`B = 1`) with
     constant unit signals $\xi(s_{t,i}) = 1$ ($m_\theta = 1$) and zero noise from $\nu_0 = 0$, the
     verbatim update `paperDynamicOnline` equals $\sum_{k=0}^{t-1}\frac{1}{k+1}\mathbf{1}$ and
     diverges to $+\infty$.
   - **Repair**: Under the properly discounted Signal DP and Network DP updates
     (`repairedDynamicOnlineSignal`, `repairedDynamicOnlineNetwork`), uniform $B$-step connectivity
     `GraphSequenceBConnected G B`, and adapted $L^2$ martingale-difference innovations with
     bounded conditional second moments, almost-sure convergence to $m \mathbf{1}$ is proved in
     `repairedDynamicOnline_ae_tendsto` and `repairedDynamicOnlineNetwork_ae_tendsto`.

8. **Appendix C.2 (Directed Networks): left vs. right stationary eigenvector**
   (`Appendix C.2`, line 937).
   - **Discrepancy**: Line 937 defines the stationary distribution $\vec{q}_1$ of a row-stochastic
     directed adjacency/transition matrix $A$ by the right-eigenvector equation
     $A\vec{q}_1 = \vec{q}_1$ instead of the left-eigenvector equation
     $\vec{q}_1^\top A = \vec{q}_1^\top$.
   - **Counterexample**: In `Papers/arxiv_2306_15865/DynamicNetworks.lean`,
     `erratum_directed_left_vs_right_eigenvector` exhibits the primitive irreducible row-stochastic
     matrix $A = \begin{pmatrix} 1/2 & 1/2 \\ 1/4 & 3/4 \end{pmatrix}$ and stationary vector
     $\vec{q}_1 = (1/3, 2/3)^\top$, showing that $\vec{q}_1^\top A = \vec{q}_1^\top$ (`q₁ ᵥ* A =
     q₁`), `nonPrivateMVUE A id s t` converges to $\vec{q}_1^\top s$, and $A\vec{q}_1 \neq
     \vec{q}_1$.
   - **Repair**: Asymptotic consensus at $\vec{q}_1^\top \xi(s)$ (and $\vec{q}_1^\top (\xi(s) + d)$)
     under `q₁ ᵥ* A = q₁` is proved in `directed_mvue_tendsto_stationary` and
     `directed_private_mvue_tendsto_stationary`, together with strict variance loss relative to the
     uniform MVUE in `directed_mvue_variance_ge_uniform`.

9. **Appendix C.3 Proposition C.3(1): closed-form allocation suboptimality and missing ratio cap**
   (`Appendix C.3`, Proposition C.3, lines 1030--1038).
   - **Discrepancy**:
     - When $\sum_{i=1}^n \varepsilon_{i,\max} \ge n\varepsilon$, Proposition C.3(1) states the
       closed-form allocation $\varepsilon_i^\star = \min\{\varepsilon_{i,\max},
       \frac{n\varepsilon\sqrt{\Delta_i}}{\sum_j \sqrt{\Delta_j}}\}$. If any agent hits its cap
       $\varepsilon_{i,\max}$ while $\sum_i \varepsilon_i^\star < n\varepsilon$, this formula fails
       to reallocate the residual budget to uncapped agents.
     - Proposition C.3(1) also asserts
       $\frac{\sum_i \Delta_i / \varepsilon_i^\star}{\sum_i \Delta_i / \varepsilon} \le 1$ under
       only $\sum_{i=1}^n \varepsilon_{i,\max} \ge n\varepsilon$, without assuming
       $\varepsilon \le \varepsilon_{i,\max}$ for all $i$.
   - **Counterexamples**: In `Papers/arxiv_2306_15865/HeterogeneousBudgets.lean`:
     - `erratum_propC3_closed_form_suboptimal`: for $n=2$, $\varepsilon = 1$, $\Delta = (1, 1)$,
       and $\varepsilon_{\max} = (1/2, 2)$, `paperClosedFormBudget` gives $(1/2, 1)$ with
       objective $3$, whereas feasible $(1/2, 3/2)$ achieves $8/3 < 3$.
     - `erratum_propC3_ratio_le_one_fails`: for $n=2$, $\varepsilon = 1$, $\Delta = (100, 1)$, and
       $\varepsilon_{\max} = (1/10, 10)$, we have $\sum_i \varepsilon_{i,\max} \ge 2$ and nonempty
       feasibility, yet every feasible allocation $x$ satisfies
       $\frac{\sum_i \Delta_i / x_i}{\sum_i \Delta_i / 1} > 1$.
   - **Repair**: Exact unique global optimality holds for KKT water-filling `waterfillingBudget Δ
     ε_max lam` (`heteroBudget_waterfilling_existsUnique`,
     `heteroBudget_isMinOn_of_waterfilling`); the lower bound holds unconditionally
     (`heteroBudget_lower_bound`); the upper bound $\le 1$ holds whenever $\varepsilon \le
     \varepsilon_{i,\max}$ for all $i$ (`heteroBudget_upper_bound_of_le_max`); and Proposition
     C.3(2) extends to $\sum_{i=1}^n \varepsilon_{i,\max} \le n\varepsilon$
     (`heteroBudget_isMinOn_of_sum_le`).

10. **Table 2 (`\label{tab:detailed_bounds_heterogeneous}`, line 952, MVUE): omitted $\sqrt{n}$ factor on $(\beta^\star)^t M_n$**
    (`Appendix C.3`, Table 2, line 952).
    - **Discrepancy**: Table 2 writes the heterogeneous MVUE Total Error bound as
      $O\bigl((\beta^\star)^t M_n + (1 + (\beta^\star)^t)\sum_{i=1}^n \vec{\Delta}_i / \vec{\varepsilon}_i\bigr)$,
      omitting the $\sqrt{n}$ factor in the non-private consensus term $\sqrt{n}(\beta^\star)^t M_n$.
    - **Counterexample**: In `Papers/arxiv_2306_15865/HeterogeneousBudgets.lean`,
      `erratum_table2_mvue_missing_sqrt_n` constructs for every constant $C \in \mathbb{R}$ an
      explicit complete-graph instance $K_{2k}$ with $n = 2k > C^2$, a positive symmetric doubly
      stochastic matrix $A$ satisfying $\beta^\star(A) = 1/2$, initial signals $s$ with $M_n = 1$,
      and zero noise, proving that for all $t \in \mathbb{N}$ the exact Total Error equals
      $\sqrt{n}(\beta^\star)^t M_n > C (\beta^\star)^t M_n$.
    - **Repair**: `heterogeneous_mvue_totalError_laplace` and
      `heterogeneous_mvue_networkDP_totalError_laplace` prove the tight bound
      $\sqrt{n}(\beta^\star)^t M_n + \sqrt{2}(1 + (\beta^\star)^t)\sqrt{\sum_i (\Delta_i/\varepsilon_i)^2}$
      (together with the $\ell_1$ sum form with $\sum_i \Delta_i/\varepsilon_i$).
