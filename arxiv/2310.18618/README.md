# Subspace Projection Regularization for Large-Scale Bayesian Linear Inverse Problems

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Haibo Li, *"Subspace projection regularization for large-scale Bayesian linear inverse problems"*, `arXiv:2310.18618v2` (`2023-10-28`).

## Formalization Notes

The notes below record four minor typographical and parameter-regime discrepancies encountered while formalizing Haibo Li, *"Subspace projection regularization for large-scale Bayesian linear inverse problems"*, `arXiv:2310.18618v2` (`2023-10-28`, `manuscript.tex`). None of these items affect the main qualitative conclusions or the statements of Theorems 4.1–4.3; each item below records the compiled source location in `arXiv:2310.18618v2`, the mathematical reason for the discrepancy, a compiling Lean counterexample satisfying the paper's standing assumptions, and the repaired Lean theorem.

---

### 1. Missing Square-Root Exponent in Step 2 of Algorithm 3.1

- **Source location**: Section 3.1, Algorithm 3.1, Step 2 (`manuscript.tex`, line 393, `arXiv:2310.18618v2`).
- **Note**: After setting $\bar{\boldsymbol{s}} = \boldsymbol{M}^{-1} \boldsymbol{b}$ in Step 1, Step 2 prints
  $$\beta_1 = \bar{\boldsymbol{s}}^\top \boldsymbol{b}, \qquad \boldsymbol{u}_1 = \boldsymbol{b} / \beta_1, \qquad \bar{\boldsymbol{u}}_1 = \bar{\boldsymbol{s}} / \beta_1,$$
  omitting the exponent $1/2$ on $\bar{\boldsymbol{s}}^\top \boldsymbol{b} = \|\boldsymbol{b}\|_{\boldsymbol{M}^{-1}}^2$. By contrast, the defining `gen-GKB` relation (3.2) (`manuscript.tex`, lines 361–365) requires $\beta_1 \boldsymbol{u}_1 = \boldsymbol{b}$ with unit weighted norm $\|\boldsymbol{u}_1\|_{\boldsymbol{M}^{-1}} = 1$ (consistent with Step 8 on line 399, which writes $\beta_{i+1} = (\boldsymbol{s}^\top \bar{\boldsymbol{s}})^{1/2}$). With the unrooted scalar $\beta_1 = \bar{\boldsymbol{s}}^\top \boldsymbol{b}$, the vector $\boldsymbol{u}_1 = \boldsymbol{b} / \beta_1$ has $\boldsymbol{M}^{-1}$-norm $\|\boldsymbol{b}\|_{\boldsymbol{M}^{-1}}^{-1}$, which differs from $1$ whenever $\|\boldsymbol{b}\|_{\boldsymbol{M}^{-1}} \neq 1$.
- **Lean counterexample**: `Papers.arxiv_2310_18618.weightedVecNorm_alg1LiteralU1` and `Papers.arxiv_2310_18618.erratum_alg1_step2_not_unit_norm` in `Papers/arxiv-2310.18618/GenGKB.lean` (exhibiting positive-definite $\boldsymbol{M} = \boldsymbol{I}_2$ and nonzero $\boldsymbol{b} = (2, 0)^\top$, where `alg1LiteralU1 b M` has $\boldsymbol{M}^{-1}$-norm $1/2 \neq 1$).
- **Amended Lean formulation**: `Papers.arxiv_2310_18618.genGkbIter`, `Papers.arxiv_2310_18618.genGkbBeta_zero`, and `Papers.arxiv_2310_18618.weightedVecNorm_genGkbU_zero` in `Papers/arxiv-2310.18618/GenGKB.lean` define $\beta_1 = (\boldsymbol{b}^\top \bar{\boldsymbol{s}})^{1/2} = \|\boldsymbol{b}\|_{\boldsymbol{M}^{-1}}$ so that $\|\boldsymbol{u}_1\|_{\boldsymbol{M}^{-1}} = 1$ whenever $\boldsymbol{b} \neq \boldsymbol{0}$.

---

### 2. Equality Sign in Place of Upper Bound in Equation (4.6)

- **Source location**: Section 4, Equation (4.6) (`manuscript.tex`, lines 762–765, `arXiv:2310.18618v2`).
- **Note**: Equation (4.6) writes
  $$\|\boldsymbol{\Delta}_k\|_2 \le \|\boldsymbol{D}_2\|_2 \|\boldsymbol{H}_{k2} \boldsymbol{H}_{k1}^{-1}\|_2 \|\boldsymbol{D}_1^{-1}\|_2 = \frac{\sigma_{k+1}}{\sigma_k} \frac{\max_{k+1 \le i \le r} |\boldsymbol{u}_{A,i}^\top \boldsymbol{L}_M \boldsymbol{b}|}{\min_{1 \le i \le k} |\boldsymbol{u}_{A,i}^\top \boldsymbol{L}_M \boldsymbol{b}|} \|\boldsymbol{H}_{k2} \boldsymbol{H}_{k1}^{-1}\|_2.$$
  Since $\boldsymbol{D}_2 = \mathrm{diag}(\sigma_{k+1} c_{k+1}, \dots, \sigma_r c_r)$ and $\boldsymbol{D}_1 = \mathrm{diag}(\sigma_1 c_1, \dots, \sigma_k c_k)$ with $c_i = \boldsymbol{u}_{A,i}^\top \boldsymbol{L}_M \boldsymbol{b}$ and $\sigma_1 \ge \cdots \ge \sigma_r > 0$, one has $\|\boldsymbol{D}_2\|_2 = \max_{k+1 \le i \le r} (\sigma_i |c_i|) \le \sigma_{k+1} \max_{k+1 \le i \le r} |c_i|$ and $\|\boldsymbol{D}_1^{-1}\|_2 = (\min_{1 \le i \le k} \sigma_i |c_i|)^{-1} \le (\sigma_k \min_{1 \le i \le k} |c_i|)^{-1}$. Whenever the singular values $\sigma_i$ and Fourier magnitudes $|c_i|$ attain their extrema at different indices, the second relation is a strict inequality $<$ rather than an equality $=$.
- **Lean counterexample**: `Papers.arxiv_2310_18618.erratum_fnorm_strict_lt` in `Papers/arxiv-2310.18618/LagrangeDecay.lean` and its full GSVD realization `Papers.arxiv_2310_18618.erratum_fnorm_normalizedPairGSVD` in `Papers/arxiv-2310.18618/SubspaceDistance.lean` ($r = 3$, $k = 1$, positive-definite $\boldsymbol{M} = 4 \boldsymbol{I}_3 \neq \boldsymbol{I}_3$ and $\boldsymbol{N} = 9 \boldsymbol{I}_3 \neq \boldsymbol{I}_3$, strictly decreasing $\sigma = (3/4, 1/2, 1/4)$, and nonzero Fourier coefficients $c = (1, 1, 3)$, giving $\|\boldsymbol{D}_2\|_2 \|\boldsymbol{D}_1^{-1}\|_2 = (3/4)(4/3) = 1 < 2 = (2/3)(3/1)$ while $\|\boldsymbol{H}_{k2} \boldsymbol{H}_{k1}^{-1}\|_2 > 0$).
- **Amended Lean formulation**: `Papers.arxiv_2310_18618.l2_opNorm_modeDiagBot_mul_inv_modeDiagTop_le` and `Papers.arxiv_2310_18618.l2_opNorm_subspaceDelta_le` in `Papers/arxiv-2310.18618/LagrangeDecay.lean` establish the sharp upper bound with $\le$ in place of $=$.

---

### 3. Decay-Rate Threshold $\alpha \ge \frac{\ln 2}{2}$ in the Asymptotic Lagrange Bound

- **Source location**: Section 4, unnumbered display following line 809 (`manuscript.tex`, lines 811–812, `arXiv:2310.18618v2`).
- **Note**: Under the exponential singular-value model $\sigma_i = \gamma_0 e^{-\alpha i}$ ($\alpha > 0$), lines 783–786 establish the exact identity
  $$|L_{i_0}^{(k)}(0)| = \left(\prod_{j=1}^{i_0 - 1} \frac{1}{1 - e^{-2 j \alpha}}\right) \left(\prod_{j=1}^{k - i_0} \frac{1}{e^{2 j \alpha} - 1}\right).$$
  Lines 811–812 then write $|L_{i_0}^{(k)}(0)| \le \prod_{j=1}^{i_0 - 1} \frac{1}{1 - e^{-2 j \alpha}}$ when $k - i_0$ remains bounded. At $i_0 = k$ the second product is empty and equality holds for every $\alpha > 0$, whereas for $i_0 < k$ dropping the second product requires $e^{2 j \alpha} - 1 \ge 1$ for $j \ge 1$, i.e., $e^{2\alpha} \ge 2$ ($\alpha \ge \frac{\ln 2}{2}$). When $0 < \alpha < \frac{\ln 2}{2}$ and $i_0 < k$, each factor with $e^{2 j \alpha} < 2$ satisfies $\frac{1}{e^{2 j \alpha} - 1} > 1$, reversing the inequality (while the asymptotic $k \to \infty$ growth conclusion for fixed $k - i_0$ remains valid up to the constant factor $\prod_{j=1}^{k - i_0} \frac{1}{e^{2 j \alpha} - 1}$).
- **Lean counterexample**: `Papers.arxiv_2310_18618.abs_lagrangeSqPoly_expDecay_gt_prod_of_lt_log_two_div_two` in `Papers/arxiv-2310.18618/LagrangeDecay.lean` and its full GSVD/DPC realization `Papers.arxiv_2310_18618.erratum_expDecay_lagrange_normalizedPairGSVD` in `Papers/arxiv-2310.18618/SubspaceDistance.lean` ($r = k = 2$, $\gamma_0 = 1/2$, $\alpha = 1/4 < \frac{\ln 2}{2}$, $\beta = 1$, and $1$-based index $i_0 = 1$, where $|L_1^{(2)}(0)| = \frac{1}{e^{1/2} - 1} > 1 = \prod_{j=1}^{0} \frac{1}{1 - e^{-2 j \alpha}}$).
- **Amended Lean formulation**: `Papers.arxiv_2310_18618.abs_lagrangeSqPoly_expDecay_eval_zero_le_prod` (under `Real.log 2 / 2 ≤ α`), `Papers.arxiv_2310_18618.abs_lagrangeSqPoly_expDecay_last_eval_zero_eq_prod` (exact equality at $i_0 = k$ for all $\alpha > 0$), and `Papers.arxiv_2310_18618.abs_lagrangeSqPoly_expDecay_eval_zero_le_exp` in `Papers/arxiv-2310.18618/LagrangeDecay.lean`.

---

### 4. Missing Inverse Exponent on $\boldsymbol{M}$ in Equation (4.14) of the Proof of Theorem 4.3

- **Source location**: Section 4, Proof of Theorem 4.3, lines 893–904 including Equation (4.14) (`manuscript.tex`, `arXiv:2310.18618v2`).
- **Note**: In transforming the generalized Lanczos starting vector $\alpha_1 \beta_1 \boldsymbol{v}_1 = \boldsymbol{N} \boldsymbol{A}^\top \boldsymbol{M}^{-1} \boldsymbol{b}$ (proved in Theorem 4.2, line 837) into whitened coordinates $\tilde{\boldsymbol{x}} = \boldsymbol{L}_N \boldsymbol{x}$ with $\boldsymbol{M}^{-1} = \boldsymbol{L}_M^\top \boldsymbol{L}_M$ and $\boldsymbol{N}^{-1} = \boldsymbol{L}_N^\top \boldsymbol{L}_N$, lines 893–904 write $\boldsymbol{L}_N^{-\top} \boldsymbol{A}^\top \boldsymbol{M} \boldsymbol{b}$ (with $\boldsymbol{M}$ in place of $\boldsymbol{M}^{-1}$) in Equation (4.14) and in the identity claiming $\boldsymbol{L}_N^{-\top} \boldsymbol{A}^\top \boldsymbol{M} \boldsymbol{b} = (\boldsymbol{L}_M \boldsymbol{A} \boldsymbol{L}_N^{-1})^\top \boldsymbol{L}_M \boldsymbol{b}$. Because $(\boldsymbol{L}_M \boldsymbol{A} \boldsymbol{L}_N^{-1})^\top \boldsymbol{L}_M \boldsymbol{b} = \boldsymbol{L}_N^{-\top} \boldsymbol{A}^\top (\boldsymbol{L}_M^\top \boldsymbol{L}_M) \boldsymbol{b} = \boldsymbol{L}_N^{-\top} \boldsymbol{A}^\top \boldsymbol{M}^{-1} \boldsymbol{b}$, the subsequent pseudoinverse simplification $(\boldsymbol{L}_M \boldsymbol{A} \boldsymbol{L}_N^{-1})^\dagger \boldsymbol{L}_M \boldsymbol{b}$ on line 905 uses the intended $\boldsymbol{M}^{-1}$ expression, so the statement of Theorem 4.3 holds without modification.
- **Lean counterexample**: `Papers.arxiv_2310_18618.erratum_nm_eq_rhs_exponent` in `Papers/arxiv-2310.18618/FilterFactors.lean` ($\boldsymbol{M} = \mathrm{diag}(4, 1)$, $\boldsymbol{L}_M = \mathrm{diag}(1/2, 1)$, $\boldsymbol{N} = \mathrm{diag}(9, 1)$, $\boldsymbol{L}_N = \mathrm{diag}(1/3, 1)$, $\boldsymbol{A} = \boldsymbol{I}_2$, and $\boldsymbol{b} = (2, 0)^\top$, where the $1$-step whitened CG solution $\boldsymbol{f}_1 = \boldsymbol{L}_N \boldsymbol{x}_1$ satisfies $(\boldsymbol{L}_N^{-\top} \boldsymbol{A}^\top \boldsymbol{M}^{-1} \boldsymbol{A} \boldsymbol{L}_N^{-1}) \boldsymbol{f}_1 = (3/2, 0)^\top = \boldsymbol{L}_N^{-\top} \boldsymbol{A}^\top \boldsymbol{M}^{-1} \boldsymbol{b} \neq (24, 0)^\top = \boldsymbol{L}_N^{-\top} \boldsymbol{A}^\top \boldsymbol{M} \boldsymbol{b}$).
- **Amended Lean formulation**: `Papers.arxiv_2310_18618.whitened_normalEq_rhs_eq`, `Papers.arxiv_2310_18618.spr_filtered_gsvd_expansion_normalized`, and `Papers.arxiv_2310_18618.spr_filtered_gsvd_expansion_standard` in `Papers/arxiv-2310.18618/FilterFactors.lean`.

## Source & Attribution

- **Title**: *Subspace projection regularization for large-scale Bayesian linear inverse problems*
- **Author(s)**: Haibo Li
- **Copyright**: Copyright © 2023 Haibo Li (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.18618 (`arXiv:2310.18618v2`, submitted 2023-10-28; arXiv `math.NA`, 2023; note that the staged source in the source archive is pinned to the `2023-10-28` `v1` e-print)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, iterative algorithms, lemmas, propositions, theorems, and remarks in Sections 1–4 of `arXiv:2310.18618v2` — together with the projected generalized hybrid Tikhonov equivalence (5.1) and isotropic/diagonal Gaussian noise expectation formulas in Section 5 — are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), using no external `megatheorem` axioms and no unproven conjecture assumptions. The empirical MATLAB benchmark experiments in Section 5 (`gravity`, `shaw`, `PRdiffusion`, and `PRspherical`, including quadrature/FEM discretizations and plotted reconstruction curves) are numerical illustrations and are not formalized.

All paper-specific declarations live in `namespace Papers.arxiv_2310_18618` and are exported through the top-level umbrella `Papers/arxiv_2310_18618/`.

## Mathematical Overview

Given a discrete linear inverse problem $b = A x + \epsilon$ with $A \in \mathbb{R}^{m \times n}$, Gaussian measurement noise $\epsilon \sim \mathcal{N}(0, M)$, and a Gaussian prior $x \sim \mathcal{N}(0, \lambda^{-1} N)$ with symmetric positive-definite covariance matrices $M$ and $N$, maximum a posteriori (MAP) estimation leads to the covariance-weighted Tikhonov variational problem

$$\min_{x \in \mathbb{R}^n} \left\{ \|A x - b\|_{M^{-1}}^2 + \lambda \|x\|_{N^{-1}}^2 \right\}.$$

Rather than computing precision factorizations $N^{-1} = L_N^\top L_N$ or solving projected hybrid Tikhonov subproblems at each step, the paper treats $A$ as a bounded linear operator between the finite-dimensional weighted Hilbert spaces $(\mathbb{R}^n, \langle \cdot, \cdot \rangle_{N^{-1}})$ and $(\mathbb{R}^m, \langle \cdot, \cdot \rangle_{M^{-1}})$, develops a matrix-free generalized Golub–Kahan bidiagonalization (`gen-GKB`) algorithm that avoids forming $N^{-1}$, and defines the iterative subspace projection regularization (`genGKB_SPR`) sequence

$$x_k = \operatorname*{arg\,min}_{x \in \mathcal{S}_k} \|x\|_{N^{-1}} \quad \text{subject to} \quad x \in \operatorname*{arg\,min}_{\tilde{x} \in \mathcal{S}_k} \|A \tilde{x} - b\|_{M^{-1}}, \qquad \mathcal{S}_k = \mathcal{K}_k(N A^\top M^{-1} A,\, N A^\top M^{-1} b).$$

The formalization covers:

1. **Bayesian MAP, GSVD, and SPR foundations** (Sections 1, 2, and 3 opening): Gaussian posterior-to-Tikhonov equivalence, unique MAP optimality, existence and rescaling of both unnormalized (`StandardPairGSVD`) and $N^{-1}$-orthonormal (`NormalizedPairGSVD`) generalized singular value decompositions for arbitrary matrix rank $r = \mathrm{rank}(A)$, closed-form spectral MAP and truncated GSVD (`tgsvdSol`) formulas, and existence/uniqueness of `IsSprSolution` over arbitrary subspaces with Remark 3.1 identifying `tgsvdSol` as the unique SPR solution on $\mathrm{span}\{z_1, \dots, z_k\}$.
2. **Generalized Golub–Kahan bidiagonalization and iterative Givens QR updates** (Sections 3.1–3.2): Hilbert-space adjoint $A^* = N A^\top M^{-1}$ (Lemma 3.1), constructive `gen-GKB` primal/dual recurrences (Algorithm 3.1), global $M^{-1}$- and $N^{-1}$-orthonormality and Krylov basis characterizations (Proposition 1), planar Givens QR reflections on $(B_k \mid \beta_1 e_1)$, and O($m + n$) LSQR-style updates for $x_k$, $\bar{x}_k = N^{-1} x_k$, residual norms $\bar{\varphi}_{k+1} = \|A x_k - b\|_{M^{-1}}$, and solution norms $\|x_k\|_{N^{-1}} = (x_k^\top \bar{x}_k)^{1/2}$ (Algorithm 3.2), including exact-recovery lucky breakdown.
3. **Noise whitening, early stopping rules, and hybrid comparison** (Sections 3.3 and 5): Bochner-integral proof that whitening $\bar{\epsilon} = L_M \epsilon$ yields identity covariance and $\mathbb{E}[\|\bar{\epsilon}\|_2^2] = m$ (along with $\mathbb{E}[\|\epsilon\|_2^2] = \mathrm{tr}(M)$), residual monotonicity, Morozov discrepancy principle stopping index, L-curve log-log coordinates, generalized cross-validation identity $\mathrm{tr}(L_M A A_k^\dagger) = k$ reducing GCV to $\bar{\varphi}_{k+1}^2 / (m - k)^2$ (Algorithm 3.3), and subspace equivalence of projected generalized hybrid Tikhonov regularization (5.1).
4. **Regularization properties of `genGKB_SPR`** (Section 4): odd-power GSVD Krylov structure of $\mathcal{S}_k$ (Lemma 4.1), $N^{-1}$-weighted canonical angles and orthogonal-complement spectral norm representation (Definition 2, Lemma 4.2), automatic `gen-GKB` non-breakdown and exact subspace distance $\mathrm{dist}(\mathcal{S}_k, \mathcal{Z}_k) = \|\Delta_k\|_2 / \sqrt{1 + \|\Delta_k\|_2^2}$ (Theorem 4.1), Vandermonde–Lagrange interpolation and exponential discrete Picard decay bounds, generalized Lanczos Ritz eigenvalue/eigenvector bounds, Cauchy interlacing, and finite-step exactness at the Krylov grade (Theorem 4.2), rank-deficient PSD Lanczos–CG polynomial identity (Lemma 4.3), and the closed-form polynomial filter-factor GSVD expansion of $x_k$ in both normalized and unnormalized GSVD coordinates (Theorem 4.3).

## Section-to-Module Mapping

| Source section (`manuscript.tex`) | Module | Principal formalized items |
|:--- |:--- |:--- |
| Sections 1, 2, 3.0 (Equations (1.1)–(3.1), Remark 3.1) | `Papers/arxiv-2310.18618/BayesianGSVD.lean` | Weighted inner products/norms, MAP estimator `mapEstimator`, `NormalizedPairGSVD` & `StandardPairGSVD` existence, `tgsvdSol`, `IsSprSolution`, Remark 3.1 |
| Sections 3.1–3.2, Lemma 4.3 (Equations (3.9)–(3.14), Algorithm 3.2) | `Papers/arxiv-2310.18618/BidiagonalQR.lean` | Lower bidiagonal `genGkbBidiagMat`, compact SVD `genGkbBidiagMat_compact_svd`, Givens QR (`givensQMat`, `givensRMat`, `givensSol`), rank-deficient CG identity `lanczos_cg_poly_pinv_eq` |
| Section 3.1 (Definition 1, Lemma 3.1, Algorithm 3.1, Proposition 1) | `Papers/arxiv-2310.18618/GenGKB.lean` | Lemma 3.1 (`weightedAdjoint`, `eq_weightedAdjoint_iff`), Algorithm 3.1 (`genGkbIter`), Proposition 1 (`genGkb_krylovSubspace_basis`), normal-equation Lanczos `genGkb_normalEq_lanczos` |
| Sections 3.2, 3.3, 5 (Algorithms 3.2–3.3, Equations (3.15)–(3.16) and (5.1)) | `Papers/arxiv-2310.18618/StoppingRules.lean` | Constructive `genGkbSprSol` & `genGkbSprPhiBar`, Bochner expectation `integral_whitened_noise_norm_sq`, discrepancy principle, L-curve, GCV (`sprGcvFunctional_eq_sprGcvScore`), projected hybrid Tikhonov |
| Section 4 (Definition 2, Lemma 4.2, Equation (4.5)) | `Papers/arxiv-2310.18618/CanonicalAngles.lean` | Definition 2 (`weightedMaxAngle`, `weightedSubspaceDist`), Lemma 4.2 (`weightedSubspaceDist_eq_opNorm`), graph-subspace distance `weightedSubspaceDist_firstCols_mul_graphLiftMat` |
| Section 4 (Equations (4.3)–(4.4), (4.6)–(4.7)) | `Papers/arxiv-2310.18618/LagrangeDecay.lean` | Vandermonde/mode blocks `subspaceDelta`, Lagrange basis `lagrangeSqPoly`, spectral/Frobenius bounds, exponential singular-value and DPC decay bounds |
| Section 4 (Lemma 4.1, Theorem 4.1) | `Papers/arxiv-2310.18618/SubspaceDistance.lean` | Lemma 4.1 (`range_genGkbVMat_eq_span_gsvd_odd_powers`), automatic non-breakdown `genGkb_pos_of_gsvd_prefix`, Theorem 4.1 (`weightedSubspaceDist_solutionSubspace_eq`), chained DPC bounds |
| Section 4 (Theorem 4.2, Theorem 4.3) | `Papers/arxiv-2310.18618/FilterFactors.lean` | Theorem 4.2 (`lanczos_ritz_eigenvalue_dist_le`, `lanczos_ritz_subspaceDist_le`, `lanczos_ritz_interlacing`, `lanczos_ritz_exact_eigenpair_at_grade`), Theorem 4.3 (`sprFilterFactor`, `spr_filtered_gsvd_expansion_normalized`, `spr_filtered_gsvd_expansion_standard`), `Fin 3` rank-deficient joint witness |
