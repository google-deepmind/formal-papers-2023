# Wasserstein Distributionally Robust Regret-Optimal Control under Partial Observability (`arXiv:2307.04966v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Formalized source: Joudi Hajar, Taylan Kargin, and Babak Hassibi, *"Wasserstein Distributionally
Robust Regret-Optimal Control under Partial Observability"*, `arXiv:2307.04966v1` (`2023-07-10`,
`main.tex`).

Below we document five minor statement discrepancies in `main.tex`
(`arXiv:2307.04966v1`, `2023-07-10`) encountered during formalization, together with their exact
amended formulations and machine-checked counterexamples in `namespace Papers.arxiv_2307_04966`.

---

### 1. Non-Causality of the Optimal Frobenius Benchmark Controller $K_0$ (`main.tex:155`, `arXiv:2307.04966v1`)

- **Compiled source (`arXiv:2307.04966v1`, `2023-07-10`, `main.tex:155`)**: Section II-D writes
  *"Given a noncausal controller $K_0 \!\in\! \cal K$, we define the regret as:"*, placing $K_0$
  inside the causal (block lower triangular) controller space $\mathcal{K}$.
- **Note**: As Section II-D (`main.tex:165`) and Section III (`main.tex:195–198`) explain,
  $K_0 = (I + E_0 J)^{-1} E_0$ with $E_0 = -T^{-1} F^T G L^T U^{-1}$ is a **non-causal** hindsight
  benchmark that has access to future disturbances; in general $K_0 \notin \mathcal{K}$ (and
  moreover $I + E_0 J$ need not be invertible without a smallness or causal-invertibility
  condition, whereas the benchmark transfer operator $T_{K_0} = T(E_0)$ in `main.tex:201` is always
  well-defined).
- **Formalization & Counterexample**:
  - `benchmarkTransferOp F G L` (`YoulaRegret.lean`) defines $T_{K_0} = T(E_0)$ unconditionally
    for all $(F, G, L)$, and `transferOp_noncausalK0_eq_benchmark` proves $T(K_0) = T_{K_0}$
    whenever `IsUnit (1 + noncausalE0 F G L * J)`.
  - `noncausalK0_not_causal_counterexample` (`FlightControl.lean`) exhibits the concrete strictly
    causal scalar state-space system $A = [1], B = [1], C = [1]$ on horizon $N = 2$ ($n = m = p =
    1$), proving `IsUnit (1 + noncausalE0 F G L * J)`, `noncausalK0 F G J L (0, 0) (1, 0) = -1/3`,
    and `¬ IsCausalController (noncausalK0 F G J L)`.

---

### 2. Ambient Dimension & Finite Second Moment in Theorem IV.1 (`thm::SDQO`, `main.tex:236`, `arXiv:2307.04966v1`)

- **Compiled source (`arXiv:2307.04966v1`, `2023-07-10`, `main.tex:236`)**: Theorem IV.1
  (`thm::SDQO`) states *"Suppose $P_0$ is absolutely continuous with respect to the Lebesgue measure
  on $\mathbb{R}^N$ and $[w_0; v_0] \sim P_0$..."* without explicitly stating
  $\mathbb{E}_{P_0}[\|w_0\|^2 + \|v_0\|^2] < \infty$.
- **Note**:
  1. The joint disturbance $[w_0; v_0]$ lives in $\mathbb{R}^{N(n+p)}$ (`main.tex:185, 245`), not
     $\mathbb{R}^N$.
  2. Absolute continuity $P_0 \ll \mathrm{Lebesgue}$ alone does not imply finiteness of the second
     moment matrix $M_0 = \mathbb{E}_{P_0}[z z^T]$ (`main.tex:250`) or finiteness of the
     2-Wasserstein transport cost (`TauCeti.HasFiniteMoment 2 P₀`, which is a standing assumption in
     Theorems 2 and 3 of the cited Yan et al. paper `\cite{DRORO}`).
- **Formalization & Counterexample**:
  - `sdqo_duality_of_maxEigenvalue_pos` (`QuadraticDuality.lean`) is stated over general finite-index
    `EuclideanSpace ℝ ι` (specializing directly to `DistSpace N n p` of dimension $N(n+p)$ in
    `drRoMfWorstCase_eq_sdqoDualVal`) with explicit hypothesis `TauCeti.HasFiniteMoment 2 P₀`.
  - `sdqo_counterexample_infinite_secondMoment` (`QuadraticDualityRemarks.lean`) proves that the
    standard 1D Cauchy distribution `cauchyMeasureOne` on `EuclideanSpace ℝ (Fin 1)` is a
    probability measure satisfying `cauchyMeasureOne ≪ volume`, yet fails both
    `TauCeti.HasFiniteMoment 2 cauchyMeasureOne` and integrability of $z \mapsto \|z\|^2$.

---

### 3. Eigenvalue Sign Condition $\lambda_{\max}(\mathcal{C}_K) > 0$ vs. $\lambda_{\max}(\mathcal{C}_K) \neq 0$ (`thm::SDQO`, `main.tex:245`, `arXiv:2307.04966v1`)

- **Compiled source (`arXiv:2307.04966v1`, `2023-07-10`, `main.tex:245, 255–258`)**: Theorem IV.1
  (`thm::SDQO`) assumes general symmetric $\mathcal{C}_K \in \mathbb{S}^{N(n+p)}$ with
  $\lambda_{\max}(\mathcal{C}_K) \neq 0$ and asserts existence of an optimal $\gamma^\ast \ge 0$
  with $\gamma^\ast I \succ \mathcal{C}_K$ solving the algebraic transport-gap equation
  $\mathrm{Tr}((\gamma(\gamma I - \mathcal{C}_K)^{-1} - I)^2 M_0) = r^2$ (`eq. (257)`).
- **Note**: For general symmetric matrices $C$ with $\lambda_{\max}(C) < 0$ (so
  $\lambda_{\max}(C) \neq 0$ holds), the left-hand side of `(257)` is bounded above on $[0, \infty)$
  by its value at $\gamma = 0$ and cannot reach $r^2$ for large radii $r > 0$. By contrast, for the
  paper's actual regret matrix $\mathcal{C}_K = T_K^T T_K - T_{K_0}^T T_{K_0}$, we prove
  `0 ≤ (isHermitian_regretMat F G J L K).maxEigenvalue` unconditionally
  (`maxEigenvalue_regretMat_nonneg`), so $\lambda_{\max}(\mathcal{C}_K) \neq 0$ and
  $\lambda_{\max}(\mathcal{C}_K) > 0$ coincide on $\mathcal{C}_K$.
- **Formalization & Counterexample**:
  - `sdqo_duality_of_maxEigenvalue_pos` (`QuadraticDuality.lean`) proves full primal/dual attainment
    and unique solvability of `(257)` under `0 < hC.maxEigenvalue` and `0 < r`; meanwhile,
    `sdqo_duality_of_maxEigenvalue_nonpos` and `sdqo_duality_zero_radius`
    (`QuadraticDualityExtensions.lean`) prove strong duality `sSup = sdqoDualVal` even when
    $\lambda_{\max}(C) \le 0$ or $r = 0$.
  - `sdqo_counterexample_neg_maxEigenvalue` (`QuadraticDualityRemarks.lean`) instantiates
    $P_0 = \mathcal{N}(0, 1)$ on `EuclideanSpace ℝ (Fin 1)` (`P₀ ≪ volume`, `IsProbabilityMeasure P₀`,
    `HasFiniteMoment 2 P₀`, `secondMomentMatrix P₀ id = 1`), $C = -I_1$, and $r = 2$, proving
    $\lambda_{\max}(C) = -1 \neq 0$ while `sdqoTransportGap C (secondMomentMatrix P₀ id) γ =
    1 / (γ + 1)^2 ≠ 2^2` for every $\gamma \ge 0$.

---

### 4. Strict vs. Non-Strict Nehari Contraction Bound (`thm::ROMF`, `main.tex:365, 404, 421`, `arXiv:2307.04966v1`)

- **Compiled source (`arXiv:2307.04966v1`, `2023-07-10`, `main.tex:365, 404, 421`)**: Lemma IV.2(2)
  (`eq::nehari`) writes $\gamma I - \bar{\mathcal{C}}_K \succ 0 \iff \|Y - W_{-,\gamma}\|_2 \le 1$,
  and intermediate programs `(394)` and `(410)` likewise write $\|Y - W_{-,\gamma}\|_2 \le 1$,
  whereas Theorem IV.3 (`eq::finalpb`, `main.tex:446–449`) writes the strict LMI
  $\begin{bmatrix} I & (Y - W_{-,\gamma})^T \\ Y - W_{-,\gamma} & I \end{bmatrix} \succ 0$.
- **Note**: Strict positive definiteness $\gamma I - \bar{\mathcal{C}}_K \succ 0$ is
  equivalent to the **strict** operator-norm inequality $\|Y - W_{-,\gamma}\|_2 < 1$ (matching the
  strict LMI in `eq::finalpb`), whereas equality $\|Y - W_{-,\gamma}\|_2 = 1$ makes
  $\gamma I - \bar{\mathcal{C}}_K$ positive semidefinite with a nontrivial kernel.
- **Formalization & Counterexample**:
  - `posDef_gamma_sub_transformedRegretMat_iff` and `posDef_nehariContractionLmi_iff`
    (`NehariReduction.lean`) prove the exact equivalences
    $\gamma I - \bar{\mathcal{C}}_K \succ 0 \iff \|Y - W_{-,\gamma}\|_2 < 1 \iff
    \mathrm{nehariContractionLmi} \succ 0$ for all $\gamma > 0$.
  - `nehari_boundary_norm_eq_one_counterexample` (`NehariReduction.lean`) exhibits $N = n = m = p =
    1$, $F = G = J = L = 0$, $\gamma = 1$, and causal $K = 1$, where $\|Y - W_{-,1}\|_2 = 1 \le 1$
    holds while $\gamma I - \bar{\mathcal{C}}_K$ is not positive definite.

---

### 5. Constant Benchmark Value Offset at $r = 0$ (`sub::special`, `main.tex:468`, `arXiv:2307.04966v1`)

- **Compiled source (`arXiv:2307.04966v1`, `2023-07-10`, `main.tex:466–469`)**: Section IV-C writes
  that as $r \to 0$, the DR-RO-MF problem simplifies into the nominal LQG problem
  $\inf_{K \in \mathcal{K}} \mathbb{E}_{P_0}[J(K, w, v)]$.
- **Note**: At $r = 0$, $\mathcal{P} = \{P_0\}$, so expected regret equals
  $\mathbb{E}_{P_0}[J(K, w, v) - J(K_0, w, v)] = \mathbb{E}_{P_0}[J(K, w, v)] -
  \mathrm{Tr}(T_{K_0}^T T_{K_0} M_0)$. Thus optimizing over $K \in \mathcal{K}$ has the exact same
  minimizers as nominal LQG, while the optimal objective value differs by the controller-independent
  constant $-\mathrm{Tr}(T_{K_0}^T T_{K_0} M_0)$.
- **Formalization & Counterexample**:
  - `expected_regret_eq_closedLoopCost_sub_benchmark`, `drRoMfValue_zero_radius_eq_lqg_sub_benchmark`,
    and `tendsto_drRoMfValue_nhdsWithin_zero` (`SpecialRegimes.lean`) prove exact $r = 0$ and
    $r \to 0^+$ value equivalence up to $-\mathrm{Tr}(T_{K_0}^T T_{K_0} M_0)$.
  - `drRoMfValue_zero_radius_ne_lqg_counterexample` (`SpecialRegimes.lean`) instantiates the strictly
    causal scalar LTI system $A = [1], B = [0], C = [0]$ on $N = 2$ with standard Gaussian nominal
    distribution $P_0 = \mathcal{N}(0, I_4)$, proving $\mathrm{Tr}(T_{K_0}^T T_{K_0} M_0) = 1 > 0$
    and `drRoMfValue F G J L P₀ 0 ≠ sInf { val | ∃ K causal, val = ∫ J(K, w, v) ∂P₀ }`.

## Source & Attribution

- **Title**: *Wasserstein Distributionally Robust Regret-Optimal Control under Partial Observability*
- **Author(s)**: Joudi Hajar, Taylan Kargin, Babak Hassibi
- **Copyright**: Copyright © 2023 Joudi Hajar, Taylan Kargin, Babak Hassibi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.04966v1 (`arXiv:2307.04966v1`, latest version on arXiv); arXiv math.OC (2023), submitted 2023-07-10.
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from `arXiv:2307.04966v1`. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Scope & Formalization Notes

This directory contains a complete, `sorry`-free Lean 4 formalization of `arXiv:2307.04966v1`
(`2023-07-10`) inside `namespace Papers.arxiv_2307_04966` (exported via
`Papers/arxiv_2307_04966/`), verified entirely **under standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`) with **zero** external megatheorems and **zero** conditional
conjecture hypotheses.

Both cited external pillars adapted by the authors without proof in `main.tex` — Wasserstein-2
strong quadratic duality (Theorem IV.1, `thm::SDQO`, adapted from Yan et al.) and the
Hassibi–Sayed–Kailath unitary factorization / level-1 Nehari contraction reduction (Lemma IV.2,
`thm::ROMF`, adapted from Goel & Hassibi) — are proved from first principles on canonical
`Mathlib`, `TauCeti`, and `PaperLib` carriers (`TauCeti.wassersteinEDist`,
`TauCeti.HasFiniteMoment`, `ChanceConstrained.wassersteinAmbiguityBall`,
`ProbabilityTheory.secondMomentMatrix`, `ProbabilityTheory.multivariateGaussian`,
`Matrix.IsBlockLowerTriangular`, `Matrix.PosSemidef.minimalCholesky`).

- **Simulation figures vs. mathematical results**: Numerical MATLAB/CVX plots and percentages in
  Figures 1–2 and Table I (`main.tex:569–586, 659–673`) are empirical simulation outputs; all
  mathematical definitions, state-space matrices (`boeing747A/B/C`), radius grid, joint
  well-posedness, and Section V-B adversarial minimax inequalities are formalized in
  `FlightControl.lean`.
- **Standard domain & scaling conventions**: In `eq::finalpb` (`main.tex:435`), `IsTractableSdpFeasible`
  includes the standard domain guard `0 < γ` ensuring that $M_\gamma = (\gamma^{-1} I + \gamma^{-2}
  P^T P)^{1/2}$ is well-defined without division by zero (`main.tex:256` already enforces
  $\gamma I \succ \mathcal{C}_K$ with $\lambda_{\max}(\mathcal{C}_K) \ge 0$). In Remark 1
  (`main.tex:266`) and Section IV-C (`main.tex:470`), as $r \to \infty$ the quadratic Wasserstein
  penalty scales as $r^2$, so $\gamma^\ast(r) \to \|\mathcal{C}_K\|_2$ while the unscaled objective
  grows quadratically; positive rescaling by $r^{-2}$ preserves causal controller minimizers and
  yields exact convergence of `drRoMfWorstCase ... r K / r ^ 2` to `‖regretMat ... K‖` and of
  `drRoMfValue ... r / r ^ 2` to `roMfValue`.
- **Statement discrepancies**: Five minor statement discrepancies in `main.tex` (`arXiv:2307.04966v1`)
  and their machine-checked counterexamples are documented in `## Formalization Notes`.

---

## Module Architecture

| Module | Lines | Mathematical Content |
|:--- |:---: |:--- |
| `SystemDynamics.lean` | 522 | Joint disturbance space `DistSpace N n p`, lifted strictly causal block-Toeplitz operators `(F, G, J, L)`, `stateSpace_iff_operatorForm` (`eq::ss` ↔ `eq::of`), and LQR weight normalization (`eq::LQRcost1` ↔ `eq::LQRcost2`). |
| `YoulaRegret.lean` | 673 | Causal controller algebra `IsCausalController`, Youla bijection (`youlaE`, `youlaK`), closed-loop transfer operator `transferOp`, Frobenius benchmark `(gramT, gramU, noncausalE0, noncausalK0, benchmarkTransferOp)`, `regretMat`, `wassersteinBall`, `roMfValue`, and `drRoMfValue`. |
| `QuadraticDualityWeak.lean` | 413 | Dual objective `sdqoDualObj`, transport gap `sdqoTransportGap`, optimal pushforward `sdqoPushforward`, strict positivity of $M_0$ under $P_0 \ll \mathrm{vol}$, and Wasserstein-2 weak duality (`quadForm_integral_le_sdqoDualObj`). |
| `QuadraticDuality.lean` | 650 | Spectral expansion of dual objective and transport gap, unique positive root `sdqoOptimalGamma` of `(257)`, optimal pushforward feasibility/attainment, and Theorem IV.1 (`sdqo_duality_of_maxEigenvalue_pos`, `drRoMfWorstCase_eq_sdqoDualVal`). |
| `QuadraticDualityExtensions.lean` | 629 | Boundary strong duality at $r = 0$ (`sdqo_duality_zero_radius`) and when $\lambda_{\max}(C) \le 0$ (`sdqo_duality_of_maxEigenvalue_nonpos`). |
| `QuadraticDualityRemarks.lean` | 556 | Remark 1 ($M_0$-only dependence, `r → ∞` limits of $\gamma^\ast(r)$ and $r^{-2}$-normalized worst-case cost), Remark 2 (Gaussian pushforward stability and white-noise correlation witness), and Cauchy / negative-$\lambda_{\max}$ counterexamples. |
| `UnitaryReduction.lean` | 619 | Block-triangular Cholesky factors `(factorS, factorT, factorU, factorV)`, unitary matrices `unitaryTheta` ($\Theta$) and `unitaryPsi` ($\Psi$), Nehari matrices `(nehariW, nehariP, nehariZ)`, and `transformedTransferOp_eq_fromBlocks`. |
| `RegretSpectralNorm.lean` | 622 | Global Frobenius optimality of `noncausalE0`, Lemma IV.2(1) (`gamma_sub_transformedRegretMat_eq_fromBlocks`), and spectral identities $\lambda_{\max}(\mathcal{C}_K) \ge 0$, $\|\mathcal{C}_K\|_2 = \lambda_{\max}(\mathcal{C}_K)$, and `regretMat_eq_zero_of_nehariZ_eq_zero`. |
| `NehariReduction.lean` | 727 | Causal/strict-anticausal projections, $M_\gamma$ Cholesky factor `nehariFactorM`, Lemma IV.2(2)–(4) (`isCausalController_nehariY_iff`, `posDef_nehariContractionLmi_iff`, `posDef_gamma_sub_transformedRegretMat_iff`), and the $\|Y - W_{-,\gamma}\|_2 = 1$ boundary counterexample. |
| `TractableFormulation.lean` | 714 | Unitary trace invariance (`newpb` ↔ `newpb2`), epigraph Schur complement (`eq::getX`), $5 \times 5$ Schur linearization (`case::1`), controller recovery (`tractableSdp_controller_recovery_le`), and Theorem IV.3 (`drRoMfValue_eq_tractableSdp`, `eq::finalpb`). |
| `SpecialRegimes.lean` | 798 | Fixed-$\gamma$ joint SDP convexity (`subsec::subopt`), $r = 0$ and $r \to 0^+$ LQG reduction (`drRoMfValue_zero_radius_eq_lqg_sub_benchmark`, `tendsto_drRoMfValue_nhdsWithin_zero`, `drRoMfValue_zero_radius_ne_lqg_counterexample`), and $r \to \infty$ RO-MF reduction (`tendsto_drRoMfWorstCase_div_sq_atTop`, `tendsto_drRoMfValue_div_sq_atTop`). |
| `FlightControl.lean` | 759 | Boeing-747 longitudinal flight model ($N = 10$), intended-domain joint non-vacuity (`boeing747_drRoMf_wellPosed`), Section V-B adversarial saddle-point inequalities (`adversarial_regret_saddle_inequalities`, `adversarial_empirical_dominance_implies_gap`), and `noncausalK0_not_causal_counterexample`. |

---

## Fidelity Mapping (`main.tex`)

| Source label (file:line) | Lean declaration(s) | Hypotheses: source vs Lean | Conclusion: source vs Lean | Definitions used | Fidelity rules checked | Verdict |
|:--- |:--- |:--- |:--- |:--- |:--- |:--- |
| `eq::ss`, `eq::of` (`main.tex:88–106`) | `stateDisturbanceOp`, `stateInputOp`, `measDisturbanceOp`, `measInputOp`, `isStrictBlockLowerTriangular_*`, `stateSpace_iff_operatorForm` | Arbitrary horizon `N : ℕ`, dimensions `n m p : ℕ`, state-space matrices `(A, B, C)`, trajectories `(x, u, y, w, v)` with zero initial state `x 0 = 0`; zero extra typeclasses. | Exact logical equivalence between the step-by-step recursion `x_{t+1} = A x_t + B u_t + w_t`, `y_t = C x_t + v_t` (`x_0 = 0`) and stacked operator equations `x = F u + G w`, `y = J u + L w + v`, plus strict block-lower-triangularity of `(F, G, J, L)`. | Canonical `Matrix (Fin N × Fin _) (Fin N × Fin _) ℝ`, `Matrix.stackVec`, and `Matrix.IsStrictBlockLowerTriangular` (`PaperLib.Optimization.Control.QParameterization`). | Instantiated on the non-degenerate $N = 10$ Boeing-747 system in `boeing747_operators_strictlyCausal_and_nontrivial`; `N = 0` guarded via `∀ t : Fin N, t.val = 0 → x t = 0`. | `FAITHFUL` |
| `eq::LQRcost1`, `eq::LQRcost2` (`main.tex:109–115`) | `weightedLqrCost`, `weightedLqrCost_eq_norm_sq` | Symmetric positive-definite weight matrices `hQ : Q.PosDef`, `hR : R.PosDef` on stacked state and input spaces. | Weighted quadratic cost `xᵀ Q x + uᵀ R u` equals squared Euclidean norm `‖Q^{1/2} x‖² + ‖R^{1/2} u‖²` under positive-definite square-root coordinate change. | `Matrix.PosDef`, `CFC.sqrt`, `EuclideanSpace ℝ (Fin N × Fin _)`. | Positive definiteness guarantees `CFC.sqrt Q` is symmetric with `(CFC.sqrt Q)² = Q`; zero junk square-root values on `PosDef` matrices. | `FAITHFUL` |
| `eq::E1`, `eq::controller`, `(120)–(152)` (`main.tex:118–152`) | `IsCausalController`, `youlaE`, `youlaK`, `youlaK_youlaE`, `youlaE_youlaK`, `closedLoop_eq_youla`, `transferOp`, `closedLoopCost_eq_quadForm` | Strictly causal `hJ : J.IsStrictBlockLowerTriangular` and causal `hK : IsCausalController K` (or `hE : IsCausalController E`), matching `main.tex:106, 122`. | `(I - J K)` and `(I + E J)` are units, `youlaE` and `youlaK` form an exact causality-preserving bijection on `IsCausalController`, closed-loop signals satisfy `y = (I - J K)⁻¹ (L w + v)` and `(x, u) = T_K (w, v)`, and `J(K, w, v) = [w; v]ᵀ T_Kᵀ T_K [w; v]`. | `Matrix.IsBlockLowerTriangular`, `Matrix.fromBlocks`, `EuclideanSpace` norm and inner product. | Matrix inverses `(1 - J * K)⁻¹` and `(1 + E * J)⁻¹` are guarded by proved unit lemmas `isUnit_one_sub_mul_of_causal` and `isUnit_one_add_causal_mul`. | `FAITHFUL` |
| `sec::ROMF`, `eq::regret`, `eq::ROMF`, `sec::pb`, `eq::DROcost`–`eq::U` (`main.tex:155–210`) | `gramT`, `gramU`, `noncausalE0`, `noncausalK0`, `benchmarkTransferOp`, `transferOp_noncausalK0_eq_benchmark`, `regret`, `regretMat`, `roMfValue`, `wassersteinBall`, `drRoMfWorstCase`, `drRoMfValue`, `isLeast_frobenius_norm_transferOpOfYoula_noncausalE0` | General `(F, G, J, L)` for `benchmarkTransferOp`, `regret`, `roMfValue`, `drRoMfValue`; `IsUnit (1 + noncausalE0 F G L * J)` for controller realization `transferOp_noncausalK0_eq_benchmark` (`main.tex:155` places $K_0 \in \mathcal{K}$ inside $\mathcal{K}$ by typo). | $E_0 = -T^{-1} F^T G L^T U^{-1}$ uniquely minimizes $\|T(E)\|_F$ over all (causal or noncausal) $E$, $R(K, w, v) = [w; v]^T \mathcal{C}_K [w; v]$, and RO-MF / DR-RO-MF minimax problems match `(167)`, `(177)`, `(191)`, `(225)`. | `ChanceConstrained.wassersteinAmbiguityBall`, `TauCeti.wassersteinEDist`, Frobenius norm `‖·‖` (`Matrix.Norms.Frobenius`). | `gramT` and `gramU` are unconditionally `PosDef` (`gramT_posDef`, `gramU_posDef`); `noncausalK0_not_causal_counterexample` disproves $K_0 \in \mathcal{K}$ on $N = 2$. | `SOURCE_ERRATA_REPAIRED (with counterexample in `## Formalization Notes`)` |
| Theorem IV.1 `thm::SDQO` (`main.tex:234–262`) | `sdqo_duality_of_maxEigenvalue_pos`, `drRoMfWorstCase_eq_sdqoDualVal`, `sdqo_duality_zero_radius`, `sdqo_duality_of_maxEigenvalue_nonpos` | `[Nonempty ι]`, `hac : P₀ ≪ volume`, `[IsProbabilityMeasure P₀]`, repaired finite second moment `hfin : TauCeti.HasFiniteMoment 2 P₀` (`main.tex:236`), Hermitian `hC` with repaired `0 < hC.maxEigenvalue` (`main.tex:245`, automatically equivalent to $\lambda_{\max} \neq 0$ on $\mathcal{C}_K$), and `0 < r`. | Strong primal-dual equality `sSup = sdqoDualVal`, unique positive root `γ* = sdqoOptimalGamma` of `(257)` with `γ* I - C ≻ 0`, and worst-case attainment by `P* = sdqoPushforward C γ* P₀` in the Wasserstein-2 ball; boundary cases $r = 0$ and $\lambda_{\max} \le 0$ also proved. | `TauCeti.wassersteinEDist`, `TauCeti.HasFiniteMoment`, `ProbabilityTheory.secondMomentMatrix`, `Matrix.IsHermitian.maxEigenvalue`. | Jointly inhabited (including `0 < λ_max(C_0)`) on `boeing747NominalDist = multivariateGaussian 0 1`; `sdqo_counterexample_infinite_secondMoment` (Cauchy) and `sdqo_counterexample_neg_maxEigenvalue` ($P_0 = \mathcal{N}(0, 1), C = -I_1, r = 2$) verify necessity of both repairs. | `SOURCE_ERRATA_REPAIRED (with counterexample in `## Formalization Notes`)` |
| Remarks 1 & 2 (`main.tex:266–268`) | `sdqo_depends_only_on_secondMoment`, `tendsto_sdqoOptimalGamma_atTop`, `tendsto_sdqoWorstCase_div_sq_atTop`, `sdqoPushforward_multivariateGaussian`, `covMatrix_sdqoPushforward_multivariateGaussian_one`, `sdqo_whiteNoise_becomes_correlated_fin_two` | Same standing hypotheses as Theorem IV.1 (`P₀ ≪ volume`, `HasFiniteMoment 2 P₀`, `0 < hC.maxEigenvalue`) for Remark 1 limits; `S₀.PosSemidef` and `multivariateGaussian m S₀` for Remark 2. | Dual/primal value depends on $P_0$ solely via $M_0$; $\gamma^\ast(r) \to \lambda_{\max}(C)$ and $r^{-2} \sup_{P \in \mathcal{P}} \mathbb{E}_P[z^T C z] \to \lambda_{\max}(C)$ as $r \to \infty$; Gaussian nominal distributions push forward to Gaussians and white noise $\mathcal{N}(0, I_2)$ becomes strictly correlated. | `ProbabilityTheory.multivariateGaussian`, `TauCeti.covMatrix`, `Filter.Tendsto`, `atTop`. | Concrete `Fin 2` witness `sdqo_whiteNoise_becomes_correlated_fin_two` proves `0 < covMatrix P* 0 1` under standard Gaussian white noise. | `FAITHFUL` |
| Unitary & Schur chain `newpb`, `newpb2`, `eq::getX`, `(394)`, `case::1` (`main.tex:284–338, 391–425`) | `unitaryTheta_mem_unitaryGroup`, `unitaryPsi_mem_unitaryGroup`, `drRoMfDualNominalObj_eq_transformed`, `posSemidef_epigraph_iff_schur`, `isLeast_trace_epigraph`, `posSemidef_drRoMfLmi5_iff_epigraph` | General `(F, G, J, L, K)` and $\gamma$ with `(γ • 1 - regretMat ...).PosDef` for epigraph Schur equivalence; arbitrary `(P, Z, γ, X)` for the $5 \times 5$ Schur equivalence `case::1`. | $\Theta$ and $\Psi$ are orthogonal/unitary; $\gamma I - \mathcal{C}_K \succ 0 \iff \gamma I - \bar{\mathcal{C}}_K \succ 0$ with equal inverse traces; `X ⪰ γ² (γ I - C̄_K)⁻¹` iff the $4 \times 4$ epigraph LMI holds iff the $5 \times 5$ LMI `drRoMfLmi5` holds, with minimum trace attained at equality. | `Matrix.PosSemidef.minimalCholesky`, `Matrix.unitaryGroup`, `Matrix.fromBlocks`, Schur complement lemmas. | Block Cholesky factors `(factorS, factorT, factorU, factorV)` have strictly positive diagonals (`isUnit_factor*`), guarding all matrix inversions. | `FAITHFUL` |
| Lemma IV.2 `thm::ROMF` Parts 1–4 (`main.tex:342–388`) | `gamma_sub_transformedRegretMat_eq_fromBlocks`, `l2_opNorm_regretMat_eq_maxEigenvalue`, `nehariFactorM_transpose_mul`, `isCausalController_nehariY_iff`, `isCausalController_youlaOfNehari_iff`, `youlaOfNehari_nehariY`, `nehariY_youlaOfNehari`, `posDef_gamma_sub_transformedRegretMat_iff`, `posDef_nehariContractionLmi_iff` | General `(F, G, J, L, K)` for Part 1; `hγ : 0 < γ` for Parts 2–4 where $M_\gamma = (\gamma^{-1} I + \gamma^{-2} P^T P)^{1/2}$ is defined; repaired strict `< 1` bound in `eq::nehari` (`main.tex:365`). | Exact block identity `(348)` for $\gamma I - \bar{\mathcal{C}}_K$; exact causality equivalence $Y \in \mathcal{K} \iff E \in \mathcal{K}$ and mutually inverse maps `(372)`/`(379)` between causal $Y$ and causal $E$, approximating strictly anticausal $W_{-,\gamma}$ by causal $Y$; and $\gamma I - \bar{\mathcal{C}}_K \succ 0 \iff \|Y - W_{-,\gamma}\|_2 < 1 \iff \text{LMI}(446) \succ 0$. | `Matrix.IsBlockLowerTriangular`, `Matrix.Norms.L2Operator`, `causalPart`, `strictAnticausalPart`. | `nehari_boundary_norm_eq_one_counterexample` proves that equality $\|Y - W_{-,\gamma}\|_2 = 1$ fails $\gamma I - \bar{\mathcal{C}}_K \succ 0$; `hγ : 0 < γ` guards $\gamma^{-1}$ and $\gamma^{-2}$. | `SOURCE_ERRATA_REPAIRED (with counterexample in `## Formalization Notes`)` |
| Theorem IV.3 `eq::finalpb` (`main.tex:430–453`) | `drRoMfValue_eq_tractableSdp`, `tractableSdp_controller_recovery_le`, `exists_tractableSdpFeasible_of_posDef` | `[Nonempty (JointIdx N n p)]`, strictly causal `hJ : J.IsStrictBlockLowerTriangular`, `hac : P₀ ≪ volume`, `[IsProbabilityMeasure P₀]`, repaired `hfin : TauCeti.HasFiniteMoment 2 P₀` (inherited from `thm::SDQO`), nominal covariance `hmom : secondMomentMatrix P₀ id = 1` (`main.tex:275`), and `hr : 0 < r` (`main.tex:185`), with domain guard `0 < γ` inside `IsTractableSdpFeasible`. | Optimal DR-RO-MF value `drRoMfValue F G J L P₀ r` equals `tractableSdpValue F G L r`, and every feasible SDP tuple `(Y, γ, X)` recovers an explicit causal controller `K = youlaK J (youlaOfNehari F G L hγ Y)` achieving worst-case expected regret `≤ drRoMfEpigraphObj N n p r γ X`. | `drRoMfValue`, `tractableSdpValue`, `IsTractableSdpFeasible`, `tractableSdpLmi`, `nehariContractionLmi`. | Jointly instantiated on the $N = 10, n = 4, m = 2, p = 2$ Boeing-747 system and $P_0 = \mathcal{N}(0, I_{60})$ in `boeing747_drRoMf_wellPosed` (including nonempty feasible set). | `SOURCE_ERRATA_REPAIRED (with counterexample in `## Formalization Notes`)` |
| `subsec::subopt`, `sub::special` (`main.tex:455–471`) | `convex_fixedGamma_tractableSdpFeasible`, `convexOn_fixedGamma_drRoMfEpigraphObj`, `expected_regret_eq_closedLoopCost_sub_benchmark`, `drRoMfValue_zero_radius_eq_lqg_sub_benchmark`, `tendsto_drRoMfValue_nhdsWithin_zero`, `drRoMfValue_zero_radius_ne_lqg_counterexample`, `roMfWorstCase_eq_l2_opNorm_regretMat`, `roMfValue_eq_sInf_l2_opNorm_regretMat`, `tendsto_drRoMfWorstCase_div_sq_atTop`, `tendsto_drRoMfValue_div_sq_atTop` | Fixed `hγ : 0 < γ` for joint `(Y, X)` SDP convexity; `[IsProbabilityMeasure P₀]` and `HasFiniteMoment 2 P₀` (`[Nonempty (JointIdx N n p)]` for `r → 0⁺` and `r → ∞`, plus `P₀ ≪ volume` for `r → ∞`). | Fixed-$\gamma$ feasible `(Y, X)` set and objective are convex over `ℝ`; at $r = 0$ and as $r \to 0^+$, `drRoMfValue` converges to and equals nominal LQG infimum minus $-\mathrm{Tr}(T_{K_0}^T T_{K_0} M_0)$; as $r \to \infty$, $r^{-2} \mathrm{drRoMfWorstCase}(K) \to \|\mathcal{C}_K\|_2$ and $r^{-2} \mathrm{drRoMfValue}(r) \to \mathrm{roMfValue}$. | `Convex`, `ConvexOn`, `Filter.Tendsto`, `nhdsWithin`, `Matrix.Norms.L2Operator`. | Verified on Boeing 747 (`r = 0`, `r → 0⁺`, and `r → ∞`) in `boeing747_drRoMf_wellPosed`; `drRoMfValue_zero_radius_ne_lqg_counterexample` proves nonzero offset at $r = 0$. | `SOURCE_ERRATA_REPAIRED (with counterexample in `## Formalization Notes`)` |
| `sec::exp`, `subsec::flight`, `(598)–(634)` (`main.tex:537–634`) | `boeing747A`, `boeing747B`, `boeing747C`, `boeing747_drRoMf_wellPosed`, `boeing747_radiusGrid_instantiation`, `exists_worstCase_adversarial_dist`, `adversarial_regret_saddle_inequalities`, `adversarial_empirical_dominance_implies_gap`, `relativeRegretReductionPct_nonneg` | Concrete Boeing-747 matrices ($N = 10, n = 4, m = 2, p = 2$) and $P_0 = \mathcal{N}(0, I_{60})$ in Section V-A; causal comparator $K_c$, worst-case adversarial distributions $P_c, P_{\mathrm{dr}} \in \mathcal{P}$, and empirical dominance `(615)` in Section V-B. | Full well-posedness (`0 < λ_max(C_0)`), SDP equivalence across `boeing747RadiusGrid`, and `r → 0⁺` / `r → ∞` limits; existence of $P_c \in \mathcal{P}$ (`eq:adversarial`); 4-step minimax chain `(605)–(609)`; validation of `(620)` and `(625)` from `(615)`; and nonnegativity of `eq::perc`. | `ProbabilityTheory.multivariateGaussian`, `IsWorstCaseAdversarialDist`, `relativeRegretReductionPct`. | Denominator in `relativeRegretReductionPct_nonneg` explicitly guarded by `0 < ∫ z, regret ... Kc ... ∂Pc`; exact rational entries of `boeing747A/B/C` match `main.tex:541–556`. | `FAITHFUL` |
