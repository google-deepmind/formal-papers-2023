# Optimal Dynamic Fees for Blockchain Resources

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical model, dynamic programming theory, eigenresource
decomposition, fee-market implications, and empirical evaluation metrics from:

> Davide Crapis, Ciamac C. Moallemi, and Shouqiao Wang,
> *Optimal Dynamic Fees for Blockchain Resources*,
> `arXiv:2309.12735v1` (`https://arxiv.org/abs/2309.12735`).

## Formalization Notes

The notes below record statement discrepancies identified during the Lean 4 formalization of
Davide Crapis, Ciamac C. Moallemi, and Shouqiao Wang, *Optimal Dynamic Fees for Blockchain
Resources* (`arXiv:2309.12735v1`, `https://arxiv.org/abs/2309.12735`).

### 1. Double-negation sign discrepancy in the displayed $2 \times 2$ price-update formulas

- **Source location**: `implications.tex`, Section 5.2
  (*Bi-dimensional Resource and Ethereum Datagas*), displayed equations on lines 62–76, 79,
  and 118–127 (`arXiv:2309.12735v1`).
- **Note**: In Section 5.1, substituting $p_{k+1} = p_k + u_k$ into the myopic optimal
  policy $p_{k+1}^* = B^{-1}(t - a_{k+1})$ of Theorem 1 (,
  `optimal-policy.tex` line 99) yields
  $$u_k^* = -B^{-1}(a_{k+1} + B p_k - t) = -B^{-1}\Delta_k,$$
  where $\Delta_k = a_{k+1} + B p_k - t$, matching Eq. (10) (,
  `implications.tex` line 16) $u_k = -\beta^{-1}(a_{k+1} + \beta p_k - t)$ in one dimension.
  In Section 5.2 (`implications.tex` lines 62–76), when writing $-B^{-1}$ explicitly for the
  $2 \times 2$ sensitivity matrix
  $B = \begin{bmatrix} \beta_{11} & \beta_{12} \\ \beta_{21} & \beta_{22} \end{bmatrix}$,
  both the determinant denominator and the adjugate matrix entries were negated:
  $$\frac{1}{\beta_{12}\beta_{21} - \beta_{11}\beta_{22}}
    \begin{bmatrix} -\beta_{22} & \beta_{12} \\ \beta_{21} & -\beta_{11} \end{bmatrix}
    = \frac{1}{\beta_{11}\beta_{22} - \beta_{12}\beta_{21}}
    \begin{bmatrix} \beta_{22} & -\beta_{12} \\ -\beta_{21} & \beta_{11} \end{bmatrix}
    = +B^{-1}.$$
  Because the two negations cancel, the displayed matrix formula on lines 62–76 (as well as the
  componentwise Schur-complement expansion on line 79 and the datagas formula on lines 118–127)
  evaluates to $+B^{-1}\Delta_k$ instead of $-B^{-1}\Delta_k$. With $+B^{-1}\Delta_k$, the
  resulting price $p_k + B^{-1}\Delta_k$ gives expected demand deviation
  $a_{k+1} + B(p_k + B^{-1}\Delta_k) - t = 2\Delta_k$ rather than $0$, and reverses the signs of
  the comparative-statics discussion in Scenarios (i) and (ii) (lines 84–88). For instance, in
  Scenario (ii) ($\beta_{11}, \beta_{22} < 0$, $\beta_{21} = 0$, $\Delta_{k,2} > 0$), the paper's
  prose states that the price 1 update is adjusted downwards for complements ($\beta_{12} < 0$) and
  upwards for substitutes ($\beta_{12} > 0$), which matches the negated update $-B^{-1}\Delta_k$
  rather than $+B^{-1}\Delta_k$.
- **Lean counterexample**: `Papers.arxiv_2309_12735.exists_bidimPaperDisplayedUpdate_suboptimal_counterexample`
  in [ImplicationsAndEmpirical.lean](Papers/arxiv_2309_12735/ImplicationsAndEmpirical.lean) exhibits non-degenerate
  economic parameters ($\beta_{11} = \beta_{22} = -2 < 0$, $\beta_{12} = \beta_{21} = -1 < 0$,
  $\det B = 3 > 0$, positive prices $p_k = (2, 2)$, positive targets $t = (10, 10)$, and positive
  predicted base demands $a_{k+1} = (20, 20)$) for which `bidimOptimalUpdateVec` ($-B^{-1}\Delta_k$)
  achieves zero expected target deviation loss, whereas `bidimPaperDisplayedUpdateVec`
  ($+B^{-1}\Delta_k$) incurs strictly positive loss $4\|\Delta_k\|_2^2 > 0$.
- **Amended statements in Lean**:
  - `Papers.arxiv_2309_12735.bidimOptimalUpdateVec` ($-B^{-1}\Delta_k$), proven to clear expected
    next-period demand (`Papers.arxiv_2309_12735.bidimOptimalUpdateVec_clears_expected_demand`).
  - `Papers.arxiv_2309_12735.bidimOptimalUpdate1` ($-\frac{\Delta_{k,1} - \beta_{12}\beta_{22}^{-1}\Delta_{k,2}}{\beta_{11} - \beta_{21}\beta_{22}^{-1}\beta_{12}}$),
    shown to equal component `0` of `bidimOptimalUpdateVec`
    (`Papers.arxiv_2309_12735.bidimOptimalUpdateVec_zero_eq_bidimOptimalUpdate1`) and to satisfy
    the complement/substitute comparative statics of Scenarios (i) and (ii)
    (`Papers.arxiv_2309_12735.bidimOptimalUpdate1_zero_cross12`,
    `Papers.arxiv_2309_12735.bidimOptimalUpdate1_complement_lt`,
    `Papers.arxiv_2309_12735.bidimOptimalUpdate1_substitute_gt`).

### 2. Matrix product factor order in Theorem 2 Eq. (8) and asymmetry of $Z_s$

- **Source location**: `optimal-policy.tex`, Section 3.2, Theorem 2,
  Eq. (8) (, line 157) and weight-matrix description on line 159
  (`arXiv:2309.12735v1`).
- **Note**:
  1. *Non-commuting product order in Eq. (8)*: Iterating the one-step aim-price recursion derived in
     Appendix A (`appendix-a-proofs.tex` line 85),
     $$\mathrm{aim}_k = (I - Z_{k+1})\bar{p}_{k+1} + Z_{k+1}\,\mathbf{E}[\mathrm{aim}_{k+1} \mid I_k],$$
     yields the forward-ordered matrix products
     $$\mathrm{aim}_k = \sum_{s=k+1}^{\infty} Z_{k+1} Z_{k+2} \cdots Z_{s-1}(I - Z_s)\bar{p}_s,$$
     with weights satisfying $\sum_{s=k+1}^{\infty} Z_{k+1}\cdots Z_{s-1}(I - Z_s) = I$. In Eq. (8)
     (`optimal-policy.tex` lines 157 and 164), the factors are printed in reversed order
     $(I - Z_s) Z_{s-1} \cdots Z_{k+1}$. When $B_s \equiv B_0$ is constant (the stationary Riccati
     fixed point, or in dimension $n = 1$), the matrices $Z_s$ coincide and commute, so Eq. (8)
     holds verbatim. For time-varying non-commuting $B_s$ in dimension $n \ge 2$ satisfying
     Assumption 2 Eq. (6), however, the two matrix products differ.
  2. *Asymmetry of $Z_s$*: Line 159 describes $Z_s \triangleq (Q_s + B_s^\top B_s)^{-1} Q_s$ as a
     positive definite matrix. While $Q_s \succ 0$ and $(Q_s + B_s^\top B_s)^{-1} \succ 0$ are
     symmetric positive definite, their product $Z_s$ is generally not symmetric in dimension
     $n \ge 2$ (unless $Q_s$ and $B_s^\top B_s$ commute), and hence is not symmetric positive
     definite (`Matrix.PosDef`); it is instead similar to a symmetric positive definite matrix, and
     the congruent product $Q_s Z_s = Q_s (Q_s + B_s^\top B_s)^{-1} Q_s$ is always symmetric
     positive definite.
- **Lean counterexamples**:
  - `Papers.arxiv_2309_12735.exists_eq_aim_reversed_product_counterexample` in
    [AimPriceSeries.lean](Papers/arxiv_2309_12735/AimPriceSeries.lean) constructs an explicit `Fin 2` Assumption 2 Eq. (6)
    MPC sensitivity trajectory (`mpcSensitivityRollout` with nilpotent $A^B$, $A^d = \frac{1}{2} I$,
    $\lambda = 12 > 0$) and exact positive-definite infinite-horizon Riccati solution $(Q, R, \tau)$
    for which both infinite series converge (`HasSum`/`tsum`), the forward-ordered series equals
    `lindyAimFromCoeffs (Q 0) (R 0) (τ 0) aNext`, and the printed reversed-order series converges
    to a strictly different vector (a $-2/495$ discrepancy in coordinate `0`).
  - `Papers.arxiv_2309_12735.exists_lindyWeightZ_not_isSymm_counterexample` in
    [AimPriceSeries.lean](Papers/arxiv_2309_12735/AimPriceSeries.lean) exhibits $\lambda = 12 > 0$, $Q_s \succ 0$, and
    invertible $B_s \in \mathbb{R}^{2 \times 2}$ such that `lindyWeightZ Qs Bs` is neither symmetric
    nor `Matrix.PosDef`.
- **Amended statements in Lean**:
  - `Papers.arxiv_2309_12735.hasSum_lindyAimFromCoeffs` and `tsum_lindyAimFromCoeffs` (plus MPC
    rollout specializations `hasSum_lindyAimFromCoeffs_mpcRollout`,
    `tsum_lindyAimFromCoeffs_mpcRollout`) prove unconditional `HasSum`/`tsum` convergence of the
    forward-ordered aim-price series and its weight sum
    (`hasSum_aimForwardProd_lindyWeightZ_mul_one_sub`,
    `tsum_aimForwardProd_lindyWeightZ_mul_one_sub`).
  - `Papers.arxiv_2309_12735.hasSum_lindyAimFromCoeffs_stationary` and
    `tsum_lindyAimFromCoeffs_stationary` prove Eq. (8) verbatim with `aimPrefixProd` in the
    stationary constant-$B_0$ regime.
  - `Papers.arxiv_2309_12735.posDef_mul_lindyWeightZ` proves the sharp positive-definiteness
    property $(Q_s Z_s).\mathrm{PosDef}$ whenever $Q_s \succ 0$.

## Source & Attribution

- **Title**: Optimal Dynamic Fees for Blockchain Resources
- **Authors**: Davide Crapis (Robust Incentives Group, Ethereum Foundation), Ciamac C. Moallemi
  (Graduate School of Business, Columbia University), Shouqiao Wang (Graduate School of Business,
  Columbia University)
- **Copyright**: Copyright © 2023 the authors (retained under the Creative Commons Attribution 4.0
  International license).
- **Source**: `https://arxiv.org/abs/2309.12735` (`arXiv:2309.12735v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0),
  `https://creativecommons.org/licenses/by/4.0/`
  (legal code: `https://creativecommons.org/licenses/by/4.0/legalcode`).
- **Disclaimer of Warranties**: Under Section 5 of CC BY 4.0, the source paper and this adapted
  formalization are provided on an "as-is" and "as-available" basis without warranties of any kind.
- **Modifications / Adaptation Notice**: These Lean 4 modules, and `README.md` are an
  AI-generated formalization adapted from the source preprint (`arXiv:2309.12735v1`). Mathematical
  definitions, theorem statements, and proofs have been translated and verified in Lean 4, with two
  statement discrepancies (Section 5.2 and Section 3.2 Theorem 2 Eq. (8)) documented in
  `## Formalization Notes`. No endorsement by or affiliation with the original authors or copyright
  holders is implied.

## Scope

- **Formalized**:
  - **Section 2 (`model.tex`)**: Mean-reverting base demand dynamics (Eq. (1)), observed linear
    demand with stochastic price sensitivity (Eq. (2)), vectorized price-sensitivity dynamics
    (Eq. (3)), and stagewise / finite-horizon quadratic target deviation and price-fluctuation
    control objectives.
  - **Section 3 (`optimal-policy.tex`) & Appendix A (`appendix-a-proofs.tex`)**:
    - Joint hidden-state and price-dependent observation matrix reformulation (Eq. (4)), Kalman
      filter prediction and posterior updates (reusing `PaperLib.Probability.Filtering.KalmanRecursion`).
    - **Theorem 1**: Full filtered-probability-space (`Filtration`/`condExp`)
      formalization of Problem (5) under Assumption 1 ($\lambda = 0$) over $I_k$-adapted
      square-integrable policies, endogenously coupled to `demandStep`, `sensitivityStep`, and
      `observedDemand`, for both finite horizon $K$ and $\lim_{K \to \infty}$ long-term average
      cost (`StochasticTargetLoss.lean`), together with single-stage algebraic companions
      (`TargetLossAndEigen.lean`).
    - **Lemma 1 & Riccati limits**: Full $K$-step stochastic dynamic
      programming backward induction for $J_{k,K}$ on `(Ω, m0, P)` with filtration `I` and
      `condExp` (`RegularizedDP.lean`), finite-horizon backward Riccati recursion and Loewner
      monotonicity (`RiccatiRecursion.lean`), and $K \to \infty$ convergence $(Q_{k,K}, R_{k,K},
      \tau_{k,K}) \to (Q_k, R_k, \tau_k)$ with $Q_k \succ 0$ and uniform norm bounds
      (`RiccatiRecursion.lean`, `RiccatiLimits.lean`).
    - **Theorem 2 (, Eqs. (6)–(8))**: Regularized optimal price update
      Eq. (7), infinite-horizon Problem (5) optimality over $I$-adapted policies under Assumption 2
      deterministic $B_k$ and certainty-equivalent MPC sensitivity rollout (`RegularizedDP.lean`),
      `HasSum`/`tsum` infinite-series aim-price convergence (forward-ordered in general and verbatim
      Eq. (8) in the stationary regime), and compiling `Fin 2` counterexamples for Eq. (8) factor
      order and $Z_s$ asymmetry (`AimPriceSeries.lean`).
  - **Section 4 (`resource-design.tex`)**: Principal-component eigenresource factorization
    $B_k = U\,\mathrm{diag}(\delta_k)\,V^\intercal$ (Assumption 3) with mean-reverting sensitivity
    vector $\delta_k$, orthogonal transformations to eigendemand / eigenprice / eigentarget, $\ell_2$
    loss invariance (`TargetLossAndEigen.lean`), full filtration-adapted `condExp` and
    $\lim_{K \to \infty}$ Problem (5) optimality for **Theorem 3** coupled to
    `eigenSensitivityStep` and `demandStep`, plus a non-trivial filtration witness on
    `Bool × Bool` (`StochasticTargetLoss.lean`).
  - **Section 5 (`implications.tex`)**: Uni-dimensional optimal update (Eq. (10)), signal-to-noise
    ratio decomposition and comparative statics, EIP-1559 comparison (Eq. (11)) via target demand
    elasticity and adaptive step-size equivalence; bi-dimensional Schur-complement net sensitivity,
    independent/complement/substitute regimes, indirect feedback pathway (Figure 1), EIP-4844
    decoupled update comparison, and formal counterexample and sharp repair for the Section 5.2
    sign discrepancy (`ImplicationsAndEmpirical.lean`).
  - **Section 6 (`empirical-results.tex`) & Appendix B (`appendix-b-empirical-models.tex`)**:
    State-space equations for the EM framework, empirical metrics ($\mathbf{Bias}$, $\mathbf{SD}$,
    $\mathbf{RMSD}$, exceedance fraction $\phi_c$, $\mathbf{RMSU}$), the exact bias-variance
    identity $\mathbf{RMSD}(y, t) = \sqrt{\mathbf{Bias}(y, t)^2 + \mathbf{SD}(y)^2}$, and the
    bridge to the finite-horizon control objective (`Model.lean`, `ImplicationsAndEmpirical.lean`).
- **Outside the mathematical scope**:
  - The empirical EM estimation numerical output on the 99,547 historical Ethereum blocks (Table 1,
    Table 2, and Figures 2–4 in Section 6), and the informal remark in Section 4 noting that an
    omitted regularized analogue of Theorem 3 holds under Assumptions 2 and 3.

## Module Structure

| Paper section | Lean module | Main formalized content |
|:--- |:--- |:--- |
| Sections 2, 3 (setup), Appendix B | [Model.lean](Papers/arxiv_2309_12735/Model.lean) | `matVec`/`vecMat`, mean-reverting demand and sensitivity dynamics, `HiddenIdx`, `priceObsMatrix`, Kalman prediction/posterior updates, control loss functionals |
| Section 3.1, Section 4 (algebra) | [TargetLossAndEigen.lean](Papers/arxiv_2309_12735/TargetLossAndEigen.lean) | Single-stage `condGramMatrix`/`condTargetCross`/`optimalTargetLossPrice`, Section 4 eigenresource transforms, `optimalEigenPrice`, `Fin 2` witness |
| Section 3.1 (Thm 1), Section 4 (Thm 3), Appendix A | [StochasticTargetLoss.lean](Papers/arxiv_2309_12735/StochasticTargetLoss.lean) | `IsPolicyAdapted`, `obsDemandProcess`, `condExpOptimalTargetLossPrice`, `theorem_1_stateSpace_tendsto_longTermAvgCost_le`, `theorem_3_eigen_tendsto_longTermAvgCost_le`, non-trivial filtration witness |
| Section 3.2, Appendix A (algebra) | [RegularizedPolicy.lean](Papers/arxiv_2309_12735/RegularizedPolicy.lean) | `costToGoQuad`, `lindyHessian`, `lindyQStep`/`RStep`/`TauStep`, one-step Bellman completion-of-squares, `lindyRegularizedUpdate`, `lindyAimFromCoeffs`, `lindyWeightZ`, `mpcSensitivityRollout` |
| Section 3.2, Appendix A (Riccati $Q$) | [RiccatiRecursion.lean](Papers/arxiv_2309_12735/RiccatiRecursion.lean) | Finite-horizon backward Riccati coefficients `lindyQHorizon`/`RHorizon`/`TauHorizon`, Loewner monotonicity, `lindyQLimit`, `tendsto_lindyQHorizon`, `posDef_lindyQLimit` |
| Section 3.2, Appendix A (Riccati $R, \tau$) | [RiccatiLimits.lean](Papers/arxiv_2309_12735/RiccatiLimits.lean) | `lindyRLimit`, `lindyTauLimit`, `tendsto_lindyRHorizon`, `tendsto_lindyTauHorizon`, infinite-horizon Riccati step equations, uniform norm bounds |
| Section 3.2 (Thm 2 Eq. (8)), Appendix A | [AimPriceSeries.lean](Papers/arxiv_2309_12735/AimPriceSeries.lean) | `lindyGainM`, telescoping similarity, `hasSum_lindyAimFromCoeffs`/`tsum_lindyAimFromCoeffs`, stationary verbatim Eq. (8), MPC rollout, `posDef_mul_lindyWeightZ`, `Fin 2` counterexamples |
| Section 3.2 (Thm 2), Appendix A (Lemma 1) | [RegularizedDP.lean](Papers/arxiv_2309_12735/RegularizedDP.lean) | `lemma_1_finiteHorizon_dp_quadratic_costToGo`, `lemma_1_finiteHorizon_optimal_le`, `lindyInfiniteOptPolicy`, `theorem_2_infiniteHorizon_optimal_le`, `theorem_2_mpcRollout_optimal_le`, `Fin 2` filtration witness |
| Sections 5–6, Figure 1 | [ImplicationsAndEmpirical.lean](Papers/arxiv_2309_12735/ImplicationsAndEmpirical.lean) | 1D/2D optimal updates, EIP-1559 & EIP-4844 comparisons, complement/substitute & Figure 1 comparative statics, Section 5.2 counterexample, `gasUsedRMSD` bias-variance identity, `priceRMSU` bridge |
| Umbrella export | [Papers/arxiv_2309_12735/](Papers/arxiv_2309_12735/) | Public re-export of all nine paper modules |
