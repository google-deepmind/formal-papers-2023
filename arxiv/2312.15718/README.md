# Formalization of Wu–Pan–Yang (`arXiv:2312.15718v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All line references below refer to the compiled LaTeX source `main.tex` (`arXiv:2312.15718v1`, submitted 2023-12-25) of Wu, Pan, and Yang, *An Inexact Projected Regularized Newton Method for Fused Zero-norms Regularization Problems*. Every counterexample and adjusted formulation listed here is proved in Lean 4 inside `namespace Papers.arxiv_2312_15718` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), retaining all standing and local hypotheses of the paper.

### 1. Proof parameter degeneracy at `\bar{v} = 0` in Lemma 3.1 (`main.tex:275`)

- **Source location**: `main.tex:275` (proof of Lemma 3.1, Section 3.1).
- **Note**: The proof chooses `\varepsilon \in (0, \min\{\lambda, \|\bar{v}\|, \lambda / (5 \|\bar{v}\|)\})`. When `\bar{v} = 0` (for example, at any stationary point `0 \in \partial g(\bar{x})`), this upper bound vanishes and division by `5 \|\bar{v}\|` degenerates.
- **Resolution**: The statement of Lemma 3.1 holds unconditionally without adding hypotheses. In `Papers.arxiv_2312_15718.regFun_isProxRegularAt` (`Papers/arxiv_2312_15718/Stationarity.lean`), we formalize the proof uniformly using `\|\bar{v}\| + 1` in place of `\|\bar{v}\|`.

### 2. Composite Hessian condition `\nabla^2 f(x^k) \succeq 0 \implies G_k^1 = G_k^2` (`main.tex:560`)

- **Source location**: `main.tex:560` (Section 4, discussion of Eqs. (34)–(35) at `main.tex:553-559` for `f(x) = h(Ax - b)`).
- **Note**: `main.tex:560` states that `\nabla^2 f(x^k) \succeq 0` implies `G_k^1 = G_k^2`. Because `\nabla^2 f(x^k) = A^\top \nabla^2 h(Ax^k - b) A`, positive semidefiniteness of `\nabla^2 f(x^k)` does not prevent negative eigenvalues of `\nabla^2 h(Ax^k - b)` orthogonal to `\mathrm{ran}(A)`, which trigger different regularizations in `G_k^1` (`hessApprox1`) and `G_k^2` (`hessApprox2`).
- **Counterexample**: `Papers.arxiv_2312_15718.exists_hessMat_posSemidef_hessApprox1_ne_hessApprox2` (`Papers/arxiv_2312_15718/AlgorithmHessian.lean`) constructs `n = 1, m = 2`, `A = (1, 1)^\top`, `b = 0`, and separable quadratic `h(y_1, y_2) = \frac{1}{2} y_1^2 - \frac{1}{4} y_2^2`, so `\nabla^2 f(x) = !![1/2] \succeq 0` everywhere while `hessApprox1 ≠ hessApprox2` for every `b_2 \ge 1`.
- **Formalization**: `Papers.arxiv_2312_15718.hessApprox1_eq_hessApprox2_of_hess_h_posSemidef` (`Papers/arxiv_2312_15718/AlgorithmHessian.lean`) proves `G_k^1 = G_k^2` under the sharp sufficient condition `\nabla^2 h(Ax^k - b) \succeq 0`.

### 3. Unqualified upper bound `\bar{\mu}_k < \tau(L_1 + \alpha)` in Remark 4.1(iv) (`main.tex:621`)

- **Source location**: `main.tex:621` (Remark 4.1(iv), Section 4; also cited at `main.tex:700` in Proposition 4.1(ii)).
- **Note**: Remark 4.1(iv) infers `\bar{\mu}_k < \tilde{\mu} := \tau(L_1 + \alpha)` for every `k \in \mathbb{N}` from the backtracking threshold `\mu_k \tau^m \ge L_1 + \alpha`. However, when `\mu_{\max} \ge \tau(L_1 + \alpha)` and step `(1a)` of Algorithm 2 (`main.tex:576`) selects `\mu_k \in [\tau(L_1 + \alpha), \mu_{\max}]`, the line search terminates immediately at `m_k = 0` with `\bar{\mu}_k = \mu_k \ge \tau(L_1 + \alpha)`.
- **Counterexample**: `Papers.arxiv_2312_15718.remark_hybrid_iv_counterexample` (`Papers/arxiv_2312_15718/Algorithm.lean`) exhibits a valid `PGiPNParam` instance (`n = 1`) terminating at `m_k = 0` with `\bar{\mu}_k = 5 \ge \tau(L_1 + \alpha) = 4`.
- **Formalization**: `Papers.arxiv_2312_15718.pg_lineSearch_muBar_sharp_bound` (`Papers/arxiv_2312_15718/Algorithm.lean`) proves the sharp disjunction `(m_k = 0 ∧ \bar{\mu}_k \le \mu_{\max}) ∨ (1 \le m_k ∧ \bar{\mu}_k < \tau(L_1 + \alpha))`, giving the uniform bound `\bar{\mu}_k \le \max\{\mu_{\max}, \tau(L_1 + \alpha)\}` used throughout `Algorithm.lean` and downstream Section 5 convergence theorems.

### 4. Sign typo in `\partial \Theta_k` inclusion in Lemma 4.1(i) (`main.tex:651`)

- **Source location**: `main.tex:651` (proof of Lemma 4.1(i), Section 4).
- **Note**: From `0 \in G_k(y - x^k) + \nabla f(x^k) - R_k(y) + \mathcal{N}_{\Pi_k}(y - \bar{\mu}_k^{-1} R_k(y))` (`main.tex:648`), substituting `y = (y - \bar{\mu}_k^{-1} R_k(y)) + \bar{\mu}_k^{-1} R_k(y)` yields `R_k(y) - \bar{\mu}_k^{-1} G_k R_k(y) \in \partial \Theta_k(y - \bar{\mu}_k^{-1} R_k(y))`. Line `651` writes `+\bar{\mu}_k^{-1} G_k R_k(y) + R_k(y)` instead of `R_k(y) - \bar{\mu}_k^{-1} G_k R_k(y)`.
- **Resolution**: Both expressions vanish continuously at `\hat{y}^k` (`R_k(\hat{y}^k) = 0`). Lemma 4.1(i) holds literally as stated and is proved with the exact vector `R_k(y) - \bar{\mu}_k^{-1} G_k R_k(y)` in `Papers.arxiv_2312_15718.well_defined_i` (`Papers/arxiv_2312_15718/Algorithm.lean`).

### 5. Omitted `\varphi` in the `\Delta_k - \Delta_{k+1}` display of Theorem 5.1 (`main.tex:924`)

- **Source location**: `main.tex:924` (proof of Theorem 5.1, Section 5).
- **Note**: With `\Delta_k := \varphi(\phi(x^k) - \phi(x^*))`, line `924` writes `\Delta_k - \Delta_{k+1} = \phi(x^k) - \phi(x^{k+1}) \ge \varphi'(\phi(x^k) - \phi(x^*))(\phi(x^k) - \phi(x^{k+1}))`, omitting `\varphi` around the difference in the first equality.
- **Resolution**: Concavity of `\varphi` on `[0, \eta)` gives `\Delta_k - \Delta_{k+1} \ge \varphi'(\phi(x^k) - \phi(x^*))(\phi(x^k) - \phi(x^{k+1}))` directly (`TauCeti.IsDesingularizingOn.mul_sub_le_sub`), so Theorem 5.1 holds unconditionally as stated in `Papers.arxiv_2312_15718.gconverge` (`Papers/arxiv_2312_15718/GlobalConvergence.lean`).

### 6. Hessian error bound Eq. (51) and Theorem 5.2 for `G_k^1` and `G_k^2` (`main.tex:960-968`)

- **Source location**: `main.tex:960-968` (Eq. (51) at `main.tex:961` and Theorem 5.2, Section 5).
- **Note**:
  1. For `G_k^3` (`hessApprox3`), `\Lambda_k^3 = b_2 [-\lambda_{\min}(\nabla^2 f(x^k))]_+ I` is a scalar multiple of the identity, so both `\|\Lambda_k^3\| = \lambda_{\min}(\Lambda_k^3) = O(\mathrm{dist}(x^k, \mathcal{X}^*))` and superlinear convergence of order `q(1 + \sigma)` hold unconditionally under Assumptions 5.1 and 5.4 (`Papers.arxiv_2312_15718.hessApprox3_error_eq_O_dist`, `Papers.arxiv_2312_15718.slconverge_hessApprox3`).
  2. For `G_k^1` (`hessApprox1`) and `G_k^2` (`hessApprox2`) when `f(x) = h(Ax - b)`, `main.tex:960-968` applies Eq. (51) (`\max\{\lambda_{\min}(\Lambda_k^1), \lambda_{\min}(\Lambda_k^2), \lambda_{\min}(\Lambda_k^3)\} = O(\mathrm{dist}(x^k, \mathcal{X}^*))`) and Liu et al. Theorem 4.3 (which requires spectral-norm control `\|\Lambda_k\| = O(\mathrm{dist}(x^k, \mathcal{X}^*))`) under Assumptions 5.1 and 5.4 alone. Because `\nabla^2 f(z) = A^\top \nabla^2 h(Az - b) A \succeq 0` does not force `\nabla^2 h(Az - b) \succeq 0` (see item 2), and local Lipschitzness of `\nabla^2 f` does not constrain `\nabla^2 h` orthogonal to `\mathrm{ran}(A)`, neither `\lambda_{\min}(\Lambda_k^i)` nor `\|\Lambda_k^i\|` need be `O(\mathrm{dist}(x^k, \mathcal{X}^*))` for `i ∈ \{1, 2\}`, and the iterates can fail Q-superlinear convergence.
- **Counterexamples**: In `Papers/arxiv_2312_15718/SuperlinearCounterexample.lean`, `Papers.arxiv_2312_15718.hessApprox2_regterm_and_slconverge_counterexample` and `Papers.arxiv_2312_15718.hessApprox1_regterm_and_slconverge_counterexample` exhibit explicit `n = 1, m = 2, p = 1` `PGiPN` sequences with `h(y_1, y_2) = \frac{1}{2} y_1^2 - \frac{1}{2} y_2^2`, `A = (2, 1)^\top`, `b = (2, 1)^\top` (`f(x) = \frac{3}{2}(x - 1)^2`), satisfying all standing assumptions, `HessianLipAssm f x`, and `IsHolderErrorBoundAt f (PiMap B l u x*) x* q` for every `q ∈ (1/(1 + \sigma), 1]`, for which `\Lambda_k^2 = !![1]` and `\Lambda_k^1 = !![5]` remain constant while `\mathrm{dist}(x^k, \mathcal{X}^*) \to 0`, and the iterates converge only Q-linearly (failing `Optimization.ConvergesQSuperlinearlyTo` and every order `q(1 + \sigma)`).
- **Adjusted formulations**: `Papers.arxiv_2312_15718.hessApprox1_error_eq_O_dist`, `Papers.arxiv_2312_15718.hessApprox2_error_eq_O_dist`, `Papers.arxiv_2312_15718.slconverge_hessApprox1`, and `Papers.arxiv_2312_15718.slconverge_hessApprox2` (`Papers/arxiv_2312_15718/SuperlinearConvergence.lean`) prove the full spectral-norm bound `\|\Lambda_k^i\| = O(\mathrm{dist}(x^k, \mathcal{X}^*))` and superlinear convergence of order `q(1 + \sigma)` under the sharp additional hypotheses that `\nabla^2 h` is locally Lipschitz at `Ax^* - b` and `(hessMat h (matMulLin A z - b)).PosSemidef` holds for `z ∈ secondOrderStatSet f \Pi_* \cap \overline{\mathbb{B}}(x^*, \delta_0)`.

### 7. Experimental parameter `\sigma = 1/2` outside `(0, 1/2)` (`main.tex:1027`)

- **Source location**: `main.tex:1027` (compiled Section 6.1.3, labeled `sec7.1.4` in the LaTeX source).
- **Note**: Algorithm 2 (`main.tex:571`, `PGiPNParam`) requires `\sigma \in (0, 1/2)`, whereas Section 6.1.3 (`main.tex:1027`) chooses `\sigma = 1/2` in the numerical experiments.
- **Verification**: `Papers.arxiv_2312_15718.sec613_sigma_violates_PGiPNParam` (`Papers/arxiv_2312_15718/SubspaceReduction.lean`) verifies that `\sigma = 1/2` violates `PGiPNParam`, while `Papers.arxiv_2312_15718.sec613_param_valid_of_sigma_lt_half` shows that every `\sigma \in (0, 1/2)` together with the remaining Section 6.1.3 parameters satisfies `PGiPNParam`.

## Source & Attribution

- **Title**: *An Inexact Projected Regularized Newton Method for Fused Zero-norms Regularization Problems*
- **Author(s)**: Yuqia Wu, Shaohua Pan, Xiaoqi Yang
- **Copyright**: Copyright © 2023 Yuqia Wu, Shaohua Pan, Xiaoqi Yang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.15718 (`arXiv:2312.15718v1`); arXiv math.OC
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This directory formalizes the mathematical definitions, constructions, lemmas, propositions, theorems, algorithms, and formalizable remarks of Yuqia Wu, Shaohua Pan, and Xiaoqi Yang (`main.tex`, `arXiv:2312.15718v1`, submitted 2023-12-25) inside `namespace Papers.arxiv_2312_15718`.

- **Canonical carriers**: Built directly over `Mathlib`, `TauCeti`, and `PaperLib` carriers, including `EuclideanSpace ℝ (Fin n)`, `EuclideanSpace.l0Norm`, `VariationalAnalysis.{innerLimitingSubdiff,innerFrechetSubdiff,innerLimitingNormalCone,innerHorizonSubdiff,IsProxRegularAt,IsProxRegularAtFor,charIndicator,IsSubdiffKLFun}`, `TauCeti.{moreauYosida,isConvexPolyhedron_box,exists_hoffman_bound_inter_affine,IsDesingularizingOn}`, `Optimization.{metricProj,projectedGradient,PolyhedralRep,clusterSet,ConvergesQSuperlinearlyTo}`, `Matrix.PosSemidef`, `Matrix.IsHermitian.minEigenvalue`, and `Matrix.cfc`.
- **Formalization notes & adjusted formulations**: Several unqualified statements and proof slips in `main.tex` are logged in `## Formalization Notes` with formal counterexamples and sharp amended theorems. In particular:
  - In `main.tex:560`, `\nabla^2 f(x^k) \succeq 0` does not imply `G_k^1 = G_k^2` when `f(x) = h(Ax - b)` and `\nabla^2 h(Ax^k - b) \not\succeq 0` (`exists_hessMat_posSemidef_hessApprox1_ne_hessApprox2`); the sharp sufficient condition `\nabla^2 h(Ax^k - b) \succeq 0` is proved in `hessApprox1_eq_hessApprox2_of_hess_h_posSemidef`.
  - In `main.tex:621` (Remark 4.1(iv)), `\bar{\mu}_k < \tau(L_1 + \alpha)` fails when `m_k = 0` and `\mu_{\max} \ge \tau(L_1 + \alpha)` (`remark_hybrid_iv_counterexample`); the sharp disjunction `m_k = 0 ∧ \bar{\mu}_k \le \mu_{\max}` or `m_k \ge 1 ∧ \bar{\mu}_k < \tau(L_1 + \alpha)` is proved in `pg_lineSearch_muBar_sharp_bound` and propagated cleanly through Section 4 and Section 5.
  - In `main.tex:960-968`, the unqualified Hessian perturbation bound Eq. (51) (`main.tex:961`) and Theorem 5.2 hold unconditionally for `G_k^3` (`hessApprox3_error_eq_O_dist`, `slconverge_hessApprox3`), but fail for `G_k^1` and `G_k^2` under Assumptions 5.1 and 5.4 alone (`hessApprox1_regterm_and_slconverge_counterexample`, `hessApprox2_regterm_and_slconverge_counterexample`). The sharp amended statements assuming local Lipschitz continuity and local positive semidefiniteness of `\nabla^2 h` near `Ax^* - b` are proved in `hessApprox{1,2}_error_eq_O_dist` and `slconverge_hessApprox{1,2}`.
- **Compiled section numbering & out-of-scope numerical material**: In `main.tex`, the "Numerical experiments" section (`main.tex:971`, labeled `sec7` in the LaTeX source) compiles as **Section 6** (with Sections `6.1`–`6.3` labeled `sec7.1`–`sec7.3`; there is no `sec7.1.2`, so `sec7.1.3` compiles as **Section 6.1.2** and `sec7.1.4` compiles as **Section 6.1.3**), the "Proximal mapping..." subsection (`main.tex:361`, labeled `sec3.2` in the LaTeX source) compiles as **Section 3.3**, and the "Conclusions" section (`main.tex:1186`, labeled `sec7.0` in the LaTeX source) compiles as **Section 7**. The mathematical results of Sections 6.1.1, 6.1.2, and 6.1.3 (Lemma 6.1, the relaxed switch condition of Section 6.1.2, and the `\sigma = 1/2` parameter check of Section 6.1.3) are formalized in `SubspaceReduction.lean` and `GlobalConvergence.lean`. Empirical datasets (prostate regression, TIMIT speech, cameraman image deblurring), solver benchmarks (MATLAB, Gurobi, SSNAL, PGilbfgs, ZeroFPR), tables, and plots (Sections 6.2–6.3 and prose in Section 7) are outside the formal mathematical scope. The DP worst-case piece-count complexity bound for Algorithm 1 is formalized in `dpRecPStar_pieces_le` and `dpRecPStar_pieces_asymptotic`.

## Module Map

| Module | Source Scope (`main.tex`) | Key Declarations (`Papers.arxiv_2312_15718.*`) |
|:--- |:--- |:--- |
| `Defs.lean` | §§1–4 definitions & notation | `matMulLin`, `gradMap`, `hessMat`, `minEig`, `posPartMat`, `stackBI`, `fusedDiffMat`, `boxSet`, `regFun`, `objFun`, `proxMap`, `IsStationary`, `IsLStationary`, `PiMap`, `SwitchCond`, `ThetaFun`, `KKTResidual`, `SubpKKTResidual`, `hessApprox{1,2,3}`, `PGiPNParam`, `IsPGiPNSeq` |
| `Stationarity.lean` | §§2.2, 3.1, 3.2 (Lem. 3.2) | `IsProxBounded`, `isStationary_of_isLStationary`, `isLStationary_iff_isStationary_of_proxRegular`, `innerLimitingSubdiff_objFun_eq`, `isStationary_of_subproblem_stationary`, `cq_counterexample_fused_l0`, `regFun_isProxRegularAt`, `isStationary_objFun_iff_isLStationary`, `exists_lower_bound_proxMap` |
| `DynamicProgrammingPieces.lean` | §3.3 (`abab`-free DS2 & DP pieces) | `ds2_length_le`, `quad_no_max_three`, `ordConnected_quad_min_pieces_split_zero_le`, `omegaTerm`, `dpFullObj`, `mem_proxMap_fused_iff_isMinOn`, `dpPrefixObj`, `dpH`, `dpP` |
| `DynamicProgramming.lean` | §3.3 (Lem. 3.3, Prop. 3.1, Alg. 1, Lem. 3.4) | `dp_cand_argmin`, `dpH_eq_iInf_dpP`, `dpPStar`, `dpRecPStar`, `dpPartition`, `dpAlg1`, `dpAlg1_isMinOn_dpFullObj`, `dpAlg1_mem_proxMap`, `dpRecPStar_pieces_le`, `dpRecPStar_pieces_asymptotic` |
| `AlgorithmHessian.lean` | §2.2 Eq. (16) & §4 Eqs. (34)–(36) | `hessMat_isSymm`, `hessMat_comp_affine`, `exists_lipschitzGrad_on_boxSet`, `descent_on_boxSet`, `hessApprox{1,2,3}_cond`, `hessApprox1_ge_hessApprox2`, `hessApprox1_eq_hessApprox2_of_hess_h_posSemidef`, `exists_hessMat_posSemidef_hessApprox1_ne_hessApprox2`, `exists_norm_bound_hessApprox123` |
| `Algorithm.lean` | §4 (Alg. 2, Rem. 4.1(ii)–(iv), Lem. 4.1, Prop. 4.1) | `proxMap_regFun_nonempty`, `remark_hybrid_ii`, `remark_hybrid_iii`, `pg_lineSearch_wellDefined`, `pg_lineSearch_muBar_sharp_bound`, `remark_hybrid_iv_counterexample`, `well_defined_{i,ii,iii}`, `exists_PGiPN_execution`, `xk_prop_{i,ii,iii}`, `exists_hessApprox_norm_bound` |
| `SubspaceReduction.lean` | §§6.1.1, 6.1.2, 6.1.3 (`sec7.1.*`) | `subspaceInject`, `subspaceProj`, `reducedMat`, `reducedGrad`, `reducedPi`, `reducedTheta`, `lemma_subspace_obj_eq`, `lemma_subspace_infDist_eq`, `lemma_subspace_inexact_iff`, `lemma_subspace_isInexactNewtonCond_iff`, `RelaxedSwitchCond`, `relaxedSwitchCond_iff_switchCond_of_lt`, `exists_k0_relaxedSwitchCond_eq`, `sec613_sigma_violates_PGiPNParam`, `sec613_param_valid_of_sigma_lt_half` |
| `SupportIdentification.lean` | §5 (Lem. 5.1, Prop. 5.1, Rem. 4.1(i), Assum. 5.1, Lem. 5.2) | `stablePi`, `lemma_Fxk_{i,ii,iii}`, `prop_supp`, `HessianLipAssm`, `unit_step`, `unit_step_hessApprox{1,2,3}` |
| `ActiveSetIdentification.lean` | §5 (Assum. 5.2, Lem. 5.3) | `activeBoxSet`, `piPolyhedralRep`, `carrier_piPolyhedralRep`, `NonDegenerateClusterAssm`, `tendsto_projectedGradient_stablePi_zero`, `tendsto_infDist_subdiff_stablePi_zero`, `actset_stable`, `actset_stable_hessApprox{1,2,3}` |
| `GlobalConvergence.lean` | §2.3 (Def. 2.3 KL), §5 (Assum. 5.3, Thm. 5.1) & §6.1.2 | `subproblemPhi`, `AngleRatioAssm`, `angleRatioAssm_of_n_eq_one`, `gconverge`, `gconverge_hessApprox{1,2,3}`, `IsRelaxedPGiPNSeq`, `exists_k0_isPGiPNSeq_of_isRelaxedPGiPNSeq`, `gconverge_relaxedSwitch` |
| `SuperlinearConvergence.lean` | §5 (Assum. 5.4, Hölderian error bound, Eq. (51), Thm. 5.2) | `secondOrderStatSet`, `naturalResidual`, `IsHolderErrorBoundAt`, `kktResidual_le_of_muBar_mem`, `eventually_infDist_secondOrderStatSet_le_kktResidual`, `hessErrorTerm`, `hessApprox3_error_eq_O_dist`, `hessApprox{1,2}_error_eq_O_dist`, `slconverge_of_hessErrorBound`, `slconverge_hessApprox{1,2,3}` |
| `SuperlinearCounterexample.lean` | §5 (Eq. (51) & Thm. 5.2 counterexamples) | `hessApprox2_regterm_and_slconverge_counterexample`, `hessApprox1_regterm_and_slconverge_counterexample` |
| `Papers/arxiv_2312_15718/` | Root umbrella | Imports and re-exports all 12 submodules above |
