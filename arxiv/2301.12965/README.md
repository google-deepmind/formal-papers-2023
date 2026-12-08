# Quadratic Matrix Factorization with Applications to Manifold Learning (`arXiv:2301.12965v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Zheng Zhai, Hengchao Chen, and Qiang Sun,
*Quadratic Matrix Factorization with Applications to Manifold Learning* (`arXiv:2301.12965v1`),
inside `namespace Papers.arxiv_2301_12965`.

## Formalization Notes

This section records statement discrepancies identified during the Lean 4 formalization of Zheng Zhai, Hengchao Chen, and Qiang Sun, *Quadratic Matrix Factorization with Applications to Manifold Learning* (`manuscript.tex`, `arXiv:2301.12965v1`). All Lean declarations referenced below are in `namespace Papers.arxiv_2301_12965`, and all theorem, proposition, and lemma numbers follow the compiled shared-counter numbering of `manuscript.tex` (**Proposition 1**, **Theorem 2**, **Theorem 3**, **Lemma 4**, **Proposition 5**, **Proposition 6**).

### 1. Off-Diagonal Hessian Singular-Value Bound Eq. (21) in the Proof of Theorem 2

- **Source location**: `manuscript.tex:1098,1120` (Eq. (21) inside the proof of **Theorem 2** in `arXiv:2301.12965v1`).
- **Source claim**: Assuming $\sigma_d(A) > 0$, $\alpha > 0$, $\tau, \eta \in \mathcal{S}_\alpha = \{v \in \mathbb{R}^d \mid \|v\|_2 \le \alpha\}$, and the curvature bound hypothesis of Theorem 2 (`manuscript.tex:1074`),
  $$(2\|x - c\|_1 + 4\alpha\|A\|_{2,1})\mathfrak{b} + 3 D \alpha^2 \mathfrak{b}^2 \le \frac{\sigma_d(A)^2}{4},$$
  the proof states (`manuscript.tex:1098,1119-1123`) as Eq. (21) that
  $$\sigma_1(H_{\eta\tau}) = \sigma_1(H_{\tau\eta}) \le (2\|x - c\|_1 + 4\alpha\|A\|_{2,1})\mathfrak{b} + 3 D \alpha^2 \mathfrak{b}^2 \le \frac{\sigma_d(A)^2}{4}.$$
- **Note**: By the off-diagonal Hessian formula (`manuscript.tex:1056-1058`),
  $$H_{\eta\tau} = -2\mathcal{B}^*(x - c - A(\tau + \eta)/2 - \mathcal{B}(\tau, \eta)) + \mathcal{B}_\eta^T(A + \mathcal{B}_\tau) + (A + \mathcal{B}_\eta)^T\mathcal{B}_\tau.$$
  Expanding the factor of $2$ in the first term contributes $2\mathcal{B}^*(\mathcal{B}(\tau, \eta))$, whose spectral norm is bounded by $2 D \alpha^2 \mathfrak{b}^2$ rather than $D \alpha^2 \mathfrak{b}^2$. Together with $\mathcal{B}_\eta^T\mathcal{B}_\tau$ and $\mathcal{B}_\eta^T\mathcal{B}_\tau$ (each bounded by $D \alpha^2 \mathfrak{b}^2$), the quadratic term in $\mathfrak{b}$ has sharp coefficient $4 D \alpha^2 \mathfrak{b}^2$ rather than $3 D \alpha^2 \mathfrak{b}^2$, and the curvature bound hypothesis of Theorem 2 alone does not imply Eq. (21).
- **Formalized counterexample**: `Papers.arxiv_2301_12965.erratum_equ35_counterexample` (`Papers/arxiv_2301_12965/QuadraticProjectionTheory.lean`) exhibits an explicit instance satisfying all standing and local hypotheses of Theorem 2: $D = 1$, $d = 1$, $x = c = [0]$, $A = [[84]]$ ($\sigma_1(A) = 84 > 0$), $B_0 = [[5]]$ ($\mathfrak{b} = 5$), $\alpha = 1$, and $\tau = \eta = [1]$. Here the curvature bound hypothesis holds ($4 \cdot 1 \cdot 84 \cdot 5 + 3 \cdot 1 \cdot 1^2 \cdot 5^2 = 1755 \le 1764 = 84^2 / 4$), whereas $H_{\eta\tau} = [[1780]]$ and $\sigma_1(H_{\eta\tau}) = 1780 > 1764$.
- **Repair and preservation of Theorem 2**:
  1. `Papers.arxiv_2301_12965.hessOffDiag_singularValue_le` (`Papers/arxiv_2301_12965/QuadraticProjectionTheory.lean`) proves the sharp bound
     $$\sigma_1(H_{\eta\tau}) \le (2\|x - c\|_1 + 4\alpha\|A\|_{2,1})\mathfrak{b} + 4 D \alpha^2 \mathfrak{b}^2.$$
  2. **Theorem 2** itself (`Papers.arxiv_2301_12965.theorem_1` in `Papers/arxiv_2301_12965/QuadraticProjectionConvergence.lean`) remains true verbatim under the original curvature bound hypothesis. Rather than bounding $H_{\eta\tau}$ separately via Eq. (21), `hessSurrogate_quadForm_ge` (`Papers/arxiv_2301_12965/QuadraticProjectionTheory.lean`) expands the full Hessian quadratic form $z^T H_g(\tau,\eta) z$ for $z = (u, v)$ and regroups the quadratic-tensor self-terms into $2\|\mathcal{B}(u,\eta) + \mathcal{B}(v,\tau)\|_2^2 \ge 0$, leaving only a $2 D \alpha^2 \mathfrak{b}^2$ error term (already bounded under the hypothesis of Theorem 2), yielding $z^T H_g(\tau,\eta) z \ge (\sigma_d(A)^2 / 4)\|z\|_2^2$, `posDef_hessSurrogate`, and `minSingularValue_hessSurrogate_ge`.

### 2. Regularity and Monotonicity at $\lambda = 0$ in Proposition 6

- **Source location**: `manuscript.tex:1487-1489` (**Proposition 6** in Section 3.1 of `arXiv:2301.12965v1`, together with evaluation on $\lambda \in [0, 0.1]$ and $-s'(0)$ at `manuscript.tex:1435,1462`).
- **Source claim**: For fixed $\Phi$ satisfying $\Phi\Phi^T = I_d$ and $\Phi\mathbf{1}_m = \mathbf{0}$, defining $\widetilde R(\lambda) = X T(\Phi)^T (T(\Phi) T(\Phi)^T + \lambda J J^T)^{-1}$ and $s(\lambda) = \|\widetilde R(\lambda) J\|_{\mathrm{F}}^2$, sentence 1 asserts $s'(\lambda) \le 0$ and $s''(\lambda) \ge 0$, reserving $\lambda > 0$ only for sentence 2 ($s'(\lambda) < 0$ and $s''(\lambda) > 0$ when $s(\lambda) > 0$ and $\lambda > 0$).
- **Note**: Even under nonnegative regularization $\lambda \ge 0$ (`manuscript.tex:1435`) and non-degenerate dimensions $0 < d, 0 < m$, the unregularized Gram matrix $T(\Phi)T(\Phi)^T$ can be singular at $\lambda = 0$—indeed it is necessarily singular whenever $d + 1 \le m < (2 + 3d + d^2)/2$ since $\mathrm{rank}(T(\Phi)) \le m < (2 + 3d + d^2)/2$. Whenever $T(\Phi)T(\Phi)^T$ is singular, the inverse $(T(\Phi)T(\Phi)^T)^{-1}$ does not exist at $\lambda = 0$, so $\widetilde R(0)$ and $s(0)$ are undefined without an additional invertibility / positive-definiteness assumption on $T(\Phi)T(\Phi)^T$ (or restriction to $\lambda > 0$). (Likewise, for unrestricted $\lambda < 0$, $s(\lambda)$ can have poles and $s'(\lambda) > 0$ below $-\lambda_{\min}$, and at $d = 0, m = 0$, $T(\Phi)T(\Phi)^T + \lambda J J^T$ is $0 \in \mathbb{R}^{1 \times 1}$.)
- **Formalized counterexample**: `Papers.arxiv_2301_12965.erratum_prop2_singular_zero_counterexample` (`Papers/arxiv_2301_12965/Tuning.lean`) exhibits $D = 1, d = 2, m = 4$ with
  $$\Phi = \frac{1}{2}\begin{bmatrix} 1 & 1 & -1 & -1 \\ 1 & -1 & 1 & -1 \end{bmatrix}, \qquad X = \begin{bmatrix} 1 & -1 & -1 & 1 \end{bmatrix},$$
  satisfying `IsFeasiblePhi Φ` ($\Phi\Phi^T = I_2$, $\Phi\mathbf{1}_4 = \mathbf{0}$), where `rqmfGram Φ 0` is singular (`¬ IsUnit (rqmfGram Φ 0)`, `¬ (rqmfGram Φ 0).PosDef`) while `sensitivity X Φ lam = (1 / (1 / 4 + lam)) ^ 2 > 0` for all $\lambda > 0$, showing that the closed-form solution $\widetilde R(\lambda)$ is undefined at $\lambda = 0$ under `IsFeasiblePhi` alone even when $s(\lambda)$ is nontrivial for $\lambda > 0$.
- **Formalization**:
  1. For $\lambda > 0$ with $0 < m$ or $0 < d$, **Lemma 4** yields positive definiteness (`rqmfGram_posDef` / `rqmfGram_posDef_of_pos_dim`), and `Papers.arxiv_2301_12965.proposition_3` (`proposition_3_of_pos_dim`) proves both the weak and strict inequalities.
  2. Across the full positive-definite locus (including $\lambda = 0$ whenever $T(\Phi)T(\Phi)^T \succ 0$), `Papers.arxiv_2301_12965.proposition_3_of_posDef` and `Papers.arxiv_2301_12965.proposition_3_of_zero_posDef` (`Papers/arxiv_2301_12965/Tuning.lean`) establish both $s'(\lambda) \le 0, s''(\lambda) \ge 0$ and the strict inequalities $s'(\lambda) < 0, s''(\lambda) > 0$ whenever $s(\lambda) > 0$.

## Source & Attribution

- **Title**: *Quadratic Matrix Factorization with Applications to Manifold Learning*
- **Author(s)**: Zheng Zhai, Hengchao Chen, Qiang Sun
- **Copyright**: Copyright © 2023 Zheng Zhai, Hengchao Chen, Qiang Sun (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.12965 (`arXiv:2301.12965v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Compiled source coverage**: Formalizes every compiled mathematical definition, representation, objective, algorithm, lemma, proposition, and theorem in Sections 1–5 of `manuscript.tex` (`arXiv:2301.12965v1`, lines 1–2579), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Sections 6 (*Numerical Experiments*) and 7 (*Concluding Remarks*) consist solely of empirical experiments, plots, tables, and discussion, and `appendix.tex` is not compiled in `manuscript.tex`.
- **Formalization notes**:
  1. An intermediate singular-value step (Eq. (21) in the proof of **Theorem 2**) does not hold as stated (`erratum_equ35_counterexample`), while the sharp off-diagonal bound (`hessOffDiag_singularValue_le`) and **Theorem 2** itself (`theorem_1`, proved directly via `hessSurrogate_quadForm_ge`) hold verbatim.
  2. **Proposition 6** (`manuscript.tex:1487-1489`) omits positive definiteness of `T(Φ) T(Φ)ᵀ` at `λ = 0` (`erratum_prop2_singular_zero_counterexample`), while `proposition_3_of_posDef` and `proposition_3_of_zero_posDef` prove it verbatim across the full positive-definite locus (including `λ = 0` when `T(Φ) T(Φ)ᵀ ≻ 0`), and `proposition_3` / `proposition_3_of_pos_dim` cover all `λ > 0`.
  See [Formalization Notes](#formalization-notes).

## Module Map

| Module | Contents & Main Declarations |
|:--- |:--- |
| `Papers/arxiv_2301_12965/` | Umbrella re-exporting all 12 leaf modules (`Papers.arxiv_2301_12965`) |
| `Papers/arxiv_2301_12965/Defs.lean` | `QuadIdx`, `FeatureIdx`, `psi`, `xi`, `IsSymTensor`, `tensorEval`, `tensorAction`, `tensorAdjoint` |
| `Papers/arxiv_2301_12965/Representations.lean` | `tensorToQuadMat`, `quadMatToTensor`, `quadMap`, `packR`, `unpackC`/`A`/`Q`/`B`, `liftT`, `regJ`, `existsUnique_R_quadMap` |
| `Papers/arxiv_2301_12965/Objectives.lean` | `frobNormSq`, `vecL2Norm`, `vecL1Norm`, `singularValue`, `minSingularValue`, `rowSpaceProj`, `qmfLoss`, `rqmfLoss`, `krqmfLoss`, `IsFeasiblePhi`, `IsLinearFactor`, `projObj`, `surrogateObj`, `gammaMat`, `zetaVec`, `hessOffDiag`, `hessSurrogate`, `IsAltMinSeq`, `centerMat`, `whitenMat`, `IsQMFAlgSeq`, `IsRQMFAlgSeq`, `sensitivity` |
| `Papers/arxiv_2301_12965/QuadraticProjection.lean` | `surrogateObj_eq_quad_tau`, `gammaMat_eq_half_transpose_mul_add`, `gammaMat_quadForm_ge`, `posDef_gammaMat`, `altMinUpdate`, `existsUnique_altMinSeq`, `sliceBoundThreshold`, `quadBound_iff_le_sliceBoundThreshold`, `singularValue_slice_le_rowL2Norm` |
| `Papers/arxiv_2301_12965/QuadraticProjectionTheory.lean` | `hasFDerivAt_surrogateObj`, `hasFDerivAt_gradSurrogate`, `hasFDerivAt_projObj_zero_of_surrogateObj`, `hessOffDiag_singularValue_le`, `erratum_equ35_counterexample`, `hessSurrogate_quadForm_ge`, `posDef_hessSurrogate`, `minSingularValue_hessSurrogate_ge` |
| `Papers/arxiv_2301_12965/QuadraticProjectionConvergence.lean` | `surrogateObj_strongConvex`, `surrogateObj_stationary_unique`, `theorem_1`, `nonvacuity_quadraticProjection_dim3_2` |
| `Papers/arxiv_2301_12965/Reformulation.lean` | `qmfLoss_eq_sum_projObj`, `qmfBestR_mul_liftT`, `qmfLoss_eq_add_frobNormSq`, `liftAffineMat`, `liftT_affine`, `proposition_1`, `isCompact_isFeasiblePhi`, `nonempty_isFeasiblePhi_iff`, `iInf_constrained_eq_iInf_qmfLoss` |
| `Papers/arxiv_2301_12965/Whitening.lean` | `posSemidef_centerCov`, `whitenMat_mul_center_idem`, `isFeasiblePhi_whitenMat_of_posDef`, `frobNormSq_whitenMat_le`, `qmfLoss_qmfBestR_whitenMat_eq`, `qmfLoss_seq_step`, `exists_tendsto_qmfLoss_seq` |
| `Papers/arxiv_2301_12965/RegularizedQMF.lean` | `rqmfGram`, `lemma_1`, `weighted_ridge_sub_opt`, `rqmfBestR_le`, `rqmfBestR_unique_min`, `proposition_2`, `exists_rqmf_global_min`, `exists_lmf_global_min` |
| `Papers/arxiv_2301_12965/Convergence.lean` | `liftTLinDeriv`, `qmfLossFDeriv`, `hasFDerivAt_qmfLoss`, `tendsto_qmfBestR_of_tendsto_of_minSingularValue_pos`, `theorem_2_subseq`, `theorem_2`, `theorem_2_parabolic_witness` |
| `Papers/arxiv_2301_12965/Tuning.lean` | `genGram`, `genSensitivity`, `hasDerivAt_genSensitivity`, `hasDerivAt_deriv_genSensitivity`, `strictMonoOn_deriv_genSensitivity_Ioi`, `tendsto_deriv_genSensitivity_atTop`, `existsUnique_tuning_param_of_genGram`, `proposition_3`, `proposition_3_of_posDef`, `proposition_3_of_zero_posDef`, `erratum_prop2_singular_zero_counterexample`, `existsUnique_tuning_param_of_pos`, `existsUnique_tuning_param_of_zero_posDef`, `tuning_nonvacuity_witness` |
| `Papers/arxiv_2301_12965/KernelRQMF.lean` | `krqmfWeightMat`, `krqmfGram`, `krqmfBestR`, `krqmfSensitivity`, `krqmfLoss_eq_trace_weighted`, `krqmfGram_posDef_of_ker`, `krqmfGram_posDef_of_pos`, `krqmfGram_posDef_of_feasible_subchart`, `krqmfBestR_le`, `krqmfBestR_unique_min`, `krqmfSensitivity_deriv`, `existsUnique_krqmf_tuning_param_of_pos`, `existsUnique_krqmf_tuning_param_of_zero_posDef`, `krqmf_nonvacuity_witness` |

## Source Correspondence

| Compiled Source (`manuscript.tex`) | Lean Declaration(s) |
|:--- |:--- |
| Notation & lifted features (Sec. 2, $\psi(\tau)$, $\xi(\tau)$, symmetric tensors $\mathcal{B}$) | `psi`, `xi`, `IsSymTensor`, `tensorEval`, `tensorAction`, `tensorAdjoint` |
| Quadratic form and matrix representations (unique packing/unpacking, $T(\Phi)$, $J$) | `existsUnique_quadMat_tensorEval`, `existsUnique_R_quadMap`, `liftT`, `regJ` |
| QMF objective, optimal $R(\Phi)$, and constrained reformulation | `qmfLoss_eq_sum_projObj`, `qmfLoss_qmfBestR_le`, `iInf_constrained_eq_iInf_qmfLoss` |
| **Proposition 1** (affine equivariance of QMF) | `proposition_1`, `iInf_qmfLoss_eq_of_rowSpaceProj_eq` |
| Algorithm 1 (alternating minimization for QMF, centering and whitening) | `IsQMFAlgSeq`, `whitenMat`, `isFeasiblePhi_whitenMat_of_posDef`, `frobNormSq_whitenMat_le` |
| Quadratic projection subproblem (Sec. 2.2, surrogate objective, alternating updates, slice-norm threshold $\mathfrak{b}_0$) | `altMinUpdate`, `existsUnique_altMinSeq`, `gammaMat_eq_half_transpose_mul_add`, `posDef_gammaMat`, `quadBound_iff_le_sliceBoundThreshold` |
| **Theorem 2** (local strong convexity and convergence of quadratic projection; see Eq. (21) note) | `posDef_hessSurrogate`, `minSingularValue_hessSurrogate_ge`, `surrogateObj_strongConvex`, `theorem_1`, `nonvacuity_quadraticProjection_dim3_2` |
| **Theorem 3** (subsequence KKT convergence of QMF) | `exists_tendsto_qmfLoss_seq`, `hasFDerivAt_qmfLoss`, `theorem_2_subseq`, `theorem_2`, `theorem_2_parabolic_witness` |
| Regularized QMF (Sec. 3, Algorithm 2, ridge objective and closed-form update) | `IsRQMFAlgSeq`, `rqmfBestR_le`, `rqmfBestR_unique_min`, `exists_rqmf_global_min` |
| **Lemma 4** (positive definiteness of regularized Gram matrix) | `rqmfGram_posDef`, `regJ_transpose_mul_inv_mul_regJ_posDef`, `lemma_1` |
| **Proposition 5** (RQMF vs. LMF reconstruction error comparison) | `proposition_2`, `proposition_2_unconstrained`, `exists_lmf_global_min` |
| Adaptive tuning (Sec. 3.1), **Proposition 6** (monotonicity and convexity of $s(\lambda)$), inverse tuning map $s'^{-1}(-\delta)$ | `proposition_3`, `proposition_3_of_posDef`, `proposition_3_of_zero_posDef`, `erratum_prop2_singular_zero_counterexample`, `strictMonoOn_deriv_sensitivity`, `tendsto_deriv_sensitivity_atTop`, `existsUnique_tuning_param_of_pos`, `existsUnique_tuning_param_of_zero_posDef`, `tuning_nonvacuity_witness` |
| Manifold learning application (Sec. 5), Kernel-weighted RQMF | `krqmfLoss_eq_trace_weighted`, `krqmfGram_posDef_of_pos`, `krqmfGram_posDef_of_feasible_subchart`, `krqmfBestR_le`, `krqmfSensitivity_deriv`, `existsUnique_krqmf_tuning_param_of_pos`, `krqmf_nonvacuity_witness` |

## Notation Notes

- At `manuscript.tex:947`, the whitening formula prints $\mathbf{1}_m^T \mathbf{1}_m / m$ inside $\widetilde\Phi_t (I_m - \mathbf{1}_m \mathbf{1}_m^T / m) \widetilde\Phi_t^T$; the accompanying centering matrix in Algorithm 1 (`manuscript.tex:926`) and `manuscript.tex:945` is $I_m - \mathbf{1}_m \mathbf{1}_m^T / m$ (`centerMat m`).
- At `manuscript.tex:1572`, the feasibility subscript in Kernel-weighted RQMF prints $\Phi \mathbf{1}_m^T = \mathbf{0}$; matching the QMF and RQMF constraints, the dimension-consistent centering condition is $\Phi \mathbf{1}_m = \mathbf{0}$ (`IsFeasiblePhi`).
- In `manuscript.tex`, theorems, propositions, and lemmas share a single sequential counter, producing the compiled labels **Proposition 1**, **Theorem 2**, **Theorem 3**, **Lemma 4**, **Proposition 5**, and **Proposition 6**. The Lean declaration names (`proposition_1`, `theorem_1`, `theorem_2`, `lemma_1`, `proposition_2`, `proposition_3`) use per-environment numbering corresponding respectively to Proposition 1, Theorem 2, Theorem 3, Lemma 4, Proposition 5, and Proposition 6.
