# Formalization of `arXiv:2306.01946v3`

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 (`v4.36.0`, `module` system) formalization inside `namespace Papers.arxiv_2306_01946` of:

> Dirk A. Lorenz, Felix Schneppe, and Lionel Tondji, *Linearly convergent adjoint free solution of least squares problems by random descent*, `arXiv:2306.01946v3` (`ip_article.tex`).

## Formalization Notes

Source: `ip_article.tex` (`arXiv:2306.01946v3`, *Linearly convergent adjoint free solution of least squares problems by random descent*, D. A. Lorenz, F. Schneppe, L. Tondji).

Every mathematical repair hypothesis added in `Papers/arxiv_2306_01946/` (`namespace Papers.arxiv_2306_01946`) corresponds to a statement discrepancy in the source text as written, documented below with its exact source location, counterexample, compiling Lean disproof satisfying all remaining original hypotheses, and amended theorem.

---

### Note 1 — General isotropic bounds on $M$ and $A M A^\top$

1. **Source location**: `ip_article.tex` (`arXiv:2306.01946v3`), Proposition 3.11 (lines 774–784) and its proof (lines 785–792).
2. **Discrepancy & counterexample**:
   - **Unit-direction isotropy omitted**: The proof (line 790) states $\mathbb{E}[x x^\top / \|x\|^2] = \frac{1}{d} I_d$ for every isotropic random vector ($\mathbb{E}[x x^\top] = I_d$). This fails even under both second-order and fourth-order isotropy (`IsIsotropicSampling μ 3`) with $\mathbb{P}(x = 0) = 0$. Taking the 6-point distribution $\mu$ in $\mathbb{R}^2$ supported on $(\pm\sqrt{3}, 0)$ with probability $1/6$ each, $(0, \pm 1)$ with probability $3/10$ each, and $(0, \pm\sqrt{6})$ with probability $1/30$ each yields $\mathbb{E}[x x^\top] = I_2$ and $\mathbb{E}[x x^\top \|x\|^2] = 3 I_2$, yet $(\mathbb{E}[x x^\top / \|x\|^2])_{0,0} = \frac{1}{3} < \frac{1}{2}$. For $A = I_2$ ($d = m = 2$, injective), $(2 \|A\|^2)^{-1} I_2 = \frac{1}{2} I_2 \not\preceq M = \mathbb{E}[x x^\top / \|A x\|^2]$ and $\frac{1}{2} A A^\top \not\preceq A M A^\top$.
   - **Full column rank ($\operatorname{rank}(A) = d$) omitted for the upper bound**: Even when $x$ is unit-direction isotropic (`rademacherVecMeasure 2`) and $M$ exists without division by zero, taking rank-deficient $A = \operatorname{diag}(1, 0) \in \mathbb{R}^{2 \times 2}$ ($d \le m$) gives $\|A x\|^2 = x_0^2 = 1 > 0$ almost surely, $M = I_2$, and smallest positive singular value $\sigma_{\min}^+(A) = 1 > 0$ (`ip_article.tex:281`), giving a counterexample to the upper Loewner bound $M \preceq (2 \sigma_{\min}^+(A)^2)^{-1} I_2 = \frac{1}{2} I_2$.
   - **Dimension typo**: Line 781 writes $\frac{1}{d}\kappa^2 I_d$ as an upper bound for the $m \times m$ matrix $A M A^\top$; the ambient identity is $I_m$ (and the sharper bound $\frac{1}{d}\kappa I_m$ also holds since $\sigma_{\max}(A)^2 / \sigma_{\min}(A)^2 = \kappa$).
3. **Lean 4 counterexample and formalization**:
   - `Papers.arxiv_2306_01946.not_isUnitDirectionIsotropic_nonUnitIsotropicMeasure` (`Papers/arxiv_2306_01946/Sampling/DiscreteLaws.lean`)
   - `Papers.arxiv_2306_01946.erratum_prop_expectation_M_AMA_non_unit_isotropic` (`Papers/arxiv_2306_01946/Errata/PrecondAndSingularVec.lean`)
   - `Papers.arxiv_2306_01946.erratum_prop_expectation_M_AMA_rank_deficient` (`Papers/arxiv_2306_01946/Errata/PrecondAndSingularVec.lean`)
4. **Amended theorems**:
   - `Papers.arxiv_2306_01946.rdPrecondMatrix_sandwich_of_isUnitDirectionIsotropic` and `Papers.arxiv_2306_01946.mul_rdPrecondMatrix_transpose_sandwich_of_isUnitDirectionIsotropic` (`Papers/arxiv_2306_01946/SpectralEstimates/IsotropicAndDiag.lean`), requiring `[NeZero d]`, `[IsUnitDirectionIsotropic μ]`, and `Function.Injective A.toEuclideanLin` (under which $\sigma_{\min}(A) = \sigma_{\min}^+(A)$), and using `(1 : Matrix (Fin m) (Fin m) ℝ)` (`I_m`).

---

### Note 2 — Singular-vector convergence for Random Descent

1. **Source location**: `ip_article.tex` (`arXiv:2306.01946v3`), Theorem 4.2 (lines 995–1002).
2. **Discrepancy & counterexample**:
   - **Single-step vs. full-trajectory expectation**: Line 1001 states that the expectation is taken with respect to the random choice of $x$ in the $k$-th step alone while asserting the closed form in terms of the deterministic initial vector $v^0$. For $A = \operatorname{diag}(1, 2)$, $\mu = \mathrm{rademacherVecMeasure}\ 2$ ($M = \frac{1}{5} I_2$), $b = (1, 1)$, $\hat{v} = (1, 1/2)$, $v^0 = 0$, $r = 0$, $u = e_0$ ($\sigma = 1$, $\mu_{\mathrm{eig}} = 1/5$), and $k = 2$, the closed-form RHS equals $-16/25$, whereas conditioning only on $X_1$ (for any support point $x_0 \in \{\pm 1\}^2$) yields $-8/25$ when $x_{0,0} x_{0,1} = 1$ and $-24/25$ when $x_{0,0} x_{0,1} = -1$.
   - **Omitted eigenvector alignment $M u_i = \mu_i u_i$**: For $A = \begin{pmatrix} 1 & 1 \\ 0 & 2 \end{pmatrix}$ and $\mu = \mathrm{coordVecMeasure}\ 2$, $M = \operatorname{diag}(1/2, 1/10)$ does not preserve the right singular basis $(u_0, u_1)$ of $A^\top A$. With $v^0 = 0$, $r = 0$, and $\hat{v} = u_1$, the RHS of Theorem 4.2 vanishes for every $\mu_0 \in \mathbb{R}$, while the $k = 1$ expectation equals $\sigma_1^2 \langle u_1, M u_0 \rangle \neq 0$.
   - **Omitted preconditioner existence & dimension typo**: Existence (entrywise integrability) of $M$ is omitted, and line 997 writes $A \in \mathbb{R}^{d \times m}$ instead of $A \in \mathbb{R}^{m \times d}$ (matching $b \in \mathbb{R}^m$, $\hat{v} \in \mathbb{R}^d$).
3. **Lean 4 counterexample and formalization**:
   - `Papers.arxiv_2306_01946.erratum_thm_conv_singvec_rd_single_step_vs_full` (`Papers/arxiv_2306_01946/Errata/PrecondAndSingularVec.lean`)
   - `Papers.arxiv_2306_01946.erratum_thm_conv_singvec_rd_alignment` (`Papers/arxiv_2306_01946/Errata/PrecondAndSingularVec.lean`)
4. **Amended theorems**:
   - `Papers.arxiv_2306_01946.integral_inner_rdStep_sub_eq_svd`, `Papers.arxiv_2306_01946.integral_inner_rdIter_sub_eq`, `Papers.arxiv_2306_01946.integral_inner_rdIter_sub_eq_of_sigma_eq_zero`, and `Papers.arxiv_2306_01946.exists_svd_fin_integral_inner_rdIter_sub_eq` (`Papers/arxiv_2306_01946/Comparison/SingularVectorRD.lean`), taking full-trajectory expectation over `P` for an i.i.d. process `(X, P)` with law `μ`, entrywise integrability `hM_int`, `A : Matrix (Fin m) (Fin d) ℝ`, nonzero singular value `σ ≠ 0` on the divided form (with invariant nullspace branch `σ = 0`), and explicit alignment `(rdPrecondMatrix A μ).toEuclideanLin u = μ_eig • u`.

---

### Note 3 — Missing expectation in refined sublinear normal-residual bound

1. **Source location**: `ip_article.tex` (`arXiv:2306.01946v3`), Theorem 3.10 Part 2, Equation (3.3) (lines 728–731).
2. **Discrepancy & counterexample**: Line 730 writes $\min_{0 \le k \le N-1} \|A^\top (A v^k - b)\|^2 \le \frac{\|b\|^2}{\lambda_{\min}(M) N}$ pointwise without $\mathbb{E}$ on the LHS, whereas the proof (lines 752–756) bounds $\mathbb{E}[\|A^\top (A v^k - b)\|^2]$. Taking $A = 2 I_2$, $\mu = \mathrm{coordVecMeasure}\ 2$ ($M = \frac{1}{8} I_2$, $\lambda_{\min}(M) = 1/8 > 0$), $b = (1, 0)$, $v^0 = 0$, and $N = 3$, the event $\{X_0 = X_1 = X_2 = \sqrt{2} e_1\}$ has probability $1/8 > 0$ and satisfies $v^0 = v^1 = v^2 = 0$, hence $\min_{0 \le k < 3} \|A^\top (A v^k - b)\|^2 = 4 > 8/3 = \frac{\|b\|^2}{\lambda_{\min}(M) \cdot 3}$.
3. **Lean 4 counterexample and formalization**:
   - `Papers.arxiv_2306_01946.erratum_thm_conv_rd_refined_pointwise_missing_expectation` (`Papers/arxiv_2306_01946/Errata/RatesAndNormalEigen.lean`)
4. **Formalized statement**:
   - `Papers.arxiv_2306_01946.inf'_range_integral_sq_normal_residual_rdIter_le_of_minEigenvalue_pos` (`Papers/arxiv_2306_01946/RandomDescent/RefinedConvergence.lean`), taking expectations inside the infimum over `0 ≤ k < N`.

---

### Note 4 — Consistency guard $b \in \operatorname{rg}(A)$ and sharp $0 \le \beta$ for residual linear convergence

1. **Source location**: `ip_article.tex` (`arXiv:2306.01946v3`), Theorem 3.6 (lines 587–608), Corollary 3.7 (lines 636–648), Theorem 3.10 Part 3a, Equation (3.4) (lines 732–735), and the Frobenius-weighted coordinate example (Example 3.2, lines 898–912, rate formula at line 909).
2. **Discrepancy & counterexample**:
   - **Inconsistent systems fail linear residual decay to $0$**: All four statements omit $b \in \operatorname{rg}(A)$, yet rely on the coercivity $\sigma_{\min}(A) \|A v^k - b\| \le \|A^\top (A v^k - b)\|$ (lines 624, 758), which requires $A v^k - b \in \ker(A^\top)^\bot = \operatorname{rg}(A)$. For full-column-rank $A = \begin{pmatrix} 1 & 0 \\ 0 & 1 \\ 0 & 0 \end{pmatrix}$, $\mu = \mathrm{coordVecMeasure}\ 2 = \mathrm{weightedCoordVecMeasure}\ (\mathrm{frobeniusWeightedCoordPMF}\ A)$, $b = (0, 0, 1) \notin \operatorname{rg}(A)$, $v^0 = 0$, and $\tau = 1/2$, we have $\sigma_{\min}^+(A) = 1 > 0$, $\|A\|_F^2 = 2$, $\lambda_{\min}(M) = 1/2 > 0$, and contraction factor $\beta = 1 - \sigma_{\min}^+(A)^2 / \|A\|_F^2 = 1/2$ for SGDAS, general RD, and Frobenius-weighted Leventhal–Lewis RD alike, yet $A^\top b = 0$ freezes $v^1 = 0$ so $\mathbb{E}[\|A v^1 - b\|^2] = 1 > 1/2 = \beta \|A v^0 - b\|^2$.
   - **Strict positivity $0 < \beta$ fails in general**: Line 603 asserts $0 < \beta < 1$ whenever $\sigma_{\min}(A) > 0$. For $d = m = 1$, $A = I_1$, $\mu = \mathrm{coordVecMeasure}\ 1$ ($c = 1$), and $\tau = 1 / (c \|A\|^2) = 1 \in (0, 2)$, we have $\sigma_{\min}(A) = 1 > 0$ yet $\beta = 1 - 1 \cdot 1^2 (2 - 1 \cdot 1 \cdot 1^2) = 0$. The sharp range is $0 \le \beta < 1$.
3. **Lean 4 counterexample and formalization**:
   - `Papers.arxiv_2306_01946.erratum_inconsistent_residual_linear_conv` (`Papers/arxiv_2306_01946/Errata/RatesAndNormalEigen.lean`)
   - `Papers.arxiv_2306_01946.erratum_linearconvergenceresidual_beta_zero` (`Papers/arxiv_2306_01946/Errata/RatesAndNormalEigen.lean`)
4. **Amended theorems**:
   - `Papers.arxiv_2306_01946.sgdasResidualFactor_mem_Ico`, `Papers.arxiv_2306_01946.integral_sq_residual_sgdasStep_le_of_mem_range`, `Papers.arxiv_2306_01946.integral_sq_residual_sgdasIter_const_le_of_mem_range`, `Papers.arxiv_2306_01946.integral_sq_residual_sgdasIter_opt_le_of_mem_range` (`Papers/arxiv_2306_01946/SGDAS/ResidualConvergence.lean`)
   - `Papers.arxiv_2306_01946.one_sub_minEigenvalue_mul_sq_minPosSingularValue_nonneg`, `Papers.arxiv_2306_01946.integral_norm_toEuclideanLin_rdStep_sub_sq_le_of_mem_range`, `Papers.arxiv_2306_01946.integral_sq_residual_rdIter_le_of_mem_range` (`Papers/arxiv_2306_01946/RandomDescent/RefinedConvergence.lean`), and `Papers.arxiv_2306_01946.integral_norm_toEuclideanLin_rdStep_sub_sq_le_frobeniusWeighted`, `Papers.arxiv_2306_01946.integral_sq_residual_rdIter_le_frobeniusWeighted` (`Papers/arxiv_2306_01946/SpectralEstimates/Coordinate.lean`), all requiring `b ∈ LinearMap.range A.toEuclideanLin` (with `A ≠ 0` guarding `‖A‖_F²` in the Frobenius-weighted bounds) and establishing `0 ≤ β ∧ β < 1`.

---

### Note 5 — Non-strict monotonicity in SGDAS descent theorems

1. **Source location**: `ip_article.tex` (`arXiv:2306.01946v3`), Theorem 3.1 (line 335) and Theorem 3.4 (line 533).
2. **Discrepancy & counterexample**: Both theorems assert that the sequence of expectations is *strictly decreasing* when $0 < \tau_k < 2/(c \|A\|^2)$. Even starting at Algorithm 1.1's initialization $v^0 = 0$ with strictly positive initial error/residual:
   - For Theorem 3.1, taking $d = m = 1$, $A = I_1$, $\mu = \mathrm{coordVecMeasure}\ 1$ ($c = 1$), $b = \hat{v} = (1)$, $v^0 = 0$ ($\|v^0 - \hat{v}\|^2 = 1 > 0$), and $\tau_k = 1 \in (0, 2)$ hits $v^1 = \hat{v}$ almost surely, yielding expected squared distances $1, 0, 0, \dots$ (`Antitone`, not `StrictAnti`).
   - For Theorem 3.4, taking $d = m = 2$, $A = \operatorname{diag}(1, 0)$, $\mu = \mathrm{coordVecMeasure}\ 2$ ($c = 2$), $b = (0, 1)$, $v^0 = 0$ ($\|A v^0 - b\|^2 = 1 > 0$), and $\tau_k = 1/4 \in (0, 1)$ gives $A^\top(A v^0 - b) = 0$, freezing $v^k = 0$ and keeping $\mathbb{E}[\|A v^k - b\|^2] = 1$ for all $k$ (`Antitone`, not `StrictAnti`).
3. **Lean 4 counterexample and formalization**:
   - `Papers.arxiv_2306_01946.erratum_thm_taubound_not_strictly_decreasing` (`Papers/arxiv_2306_01946/Errata/RatesAndNormalEigen.lean`)
   - `Papers.arxiv_2306_01946.erratum_thm_rangeconvergence_not_strictly_decreasing` (`Papers/arxiv_2306_01946/Errata/RatesAndNormalEigen.lean`)
4. **Amended theorems**:
   - `Papers.arxiv_2306_01946.antitone_and_tendsto_integral_sq_sub_sgdasIter` (`Papers/arxiv_2306_01946/SGDAS/IterateConvergence.lean`) and `Papers.arxiv_2306_01946.antitone_and_tendsto_integral_sq_residual_sgdasIter` (`Papers/arxiv_2306_01946/SGDAS/ResidualConvergence.lean`), proving `Antitone` and `Tendsto` to a nonnegative limit `L`.

---

### Note 6 — Omitted $I_d$ factor and zero-column formula in Section 3.2 coordinate sampling

1. **Source location**: `ip_article.tex` (`arXiv:2306.01946v3`), Lemma 3.13 (line 884) and the Frobenius-weighted coordinate example (Example 3.2, lines 898–912, identity $M = \frac{1}{\|A\|_F^2} I_d$ at line 905).
2. **Discrepancy & counterexample**:
   - **Omitted $I_d$ factor at line 884**: The upper Loewner bound in Lemma 3.13 writes $M \preceq (2 \min_j \|a_j\|^2)^{-1}$ without the identity matrix $I_d$ (under Remark 3.2's standing condition $a_j \neq 0$, line 768, that $M$ exists).
   - **Zero columns in Frobenius-weighted $M = \|A\|_F^{-2} I_d$ (line 905)**: For nonzero $A = \operatorname{diag}(1, 0) \neq 0$, Frobenius-weighted coordinate sampling $p_k = \|a_k\|^2 / \|A\|_F^2$ assigns $p = (1, 0)$, so $\mathbb{P}(A x = 0) = 0$ and $M$ exists without division by zero, yet $M = \operatorname{diag}(1, 0) \neq \|A\|_F^{-2} I_2 = I_2$ whenever any column vanishes (whereas the Leventhal–Lewis contraction inequality at line 909 still holds without column nonvanishing under `A ≠ 0` and `b ∈ rg A`, since $(A^\top r)_j = \langle a_j, r\rangle = 0$ on zero columns).
3. **Lean 4 counterexample and formalization**:
   - `Papers.arxiv_2306_01946.erratum_frobenius_weighted_zero_col` (`Papers/arxiv_2306_01946/Errata/RatesAndNormalEigen.lean`)
4. **Amended theorems**:
   - `Papers.arxiv_2306_01946.rdPrecondMatrix_coordVecMeasure`, `Papers.arxiv_2306_01946.rdPrecondMatrix_coordVecMeasure_sandwich`, `Papers.arxiv_2306_01946.rdPrecondMatrix_weightedCoordVecMeasure`, and `Papers.arxiv_2306_01946.rdPrecondMatrix_frobeniusWeightedCoordPMF` (`Papers/arxiv_2306_01946/SpectralEstimates/Coordinate.lean`), restoring `I_d` on the upper bound RHS and guarding all coordinate diagonal/sandwich and Frobenius-weighted `M = (∑ j, ‖a_j‖²)⁻¹ • I_d` formulas with `∀ j : Fin d, WithLp.toLp 2 (A.col j) ≠ 0` (with `Papers.arxiv_2306_01946.rdPrecondMatrix_weightedCoordVecMeasure_eq_ite` handling unsupported zero columns where `p j = 0`), while `Papers.arxiv_2306_01946.integral_norm_toEuclideanLin_rdStep_sub_sq_le_frobeniusWeighted` and `Papers.arxiv_2306_01946.integral_sq_residual_rdIter_le_frobeniusWeighted` hold under `A ≠ 0` and `b ∈ LinearMap.range A.toEuclideanLin` without requiring every column to be nonzero.

## Source & Attribution

- **Source paper**: Dirk A. Lorenz, Felix Schneppe, and Lionel Tondji, *Linearly convergent adjoint free solution of least squares problems by random descent*, `arXiv:2306.01946v3` (<https://arxiv.org/abs/2306.01946>), *Inverse Problems* (2023), DOI: <https://doi.org/10.1088/1361-6420/ad08ed>.
- **Source license**: Public domain dedication under CC0 1.0 (<https://creativecommons.org/publicdomain/zero/1.0/>; legal code: <https://creativecommons.org/publicdomain/zero/1.0/legalcode>), provided without warranties per Section 4(b) of CC0 1.0.
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2306_01946/` and `Papers/arxiv_2306_01946/**`) together with `README.md` are an AI-generated formalization adapted from `arXiv:2306.01946v3`. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Architecture

| Module | Scope & Key Contents |
|:--- |:--- |
| `Papers/arxiv_2306_01946/` | Umbrella module re-exporting all 22 leaf modules inside `namespace Papers.arxiv_2306_01946`. |
| `Papers/arxiv_2306_01946/StochasticIter.lean` | Prefix trajectories (`trajRec`, `seqIter`), i.i.d. Fubini disintegration, inductive `L²` integrability (`memLp_two_seqIter_of_sq_bound`), and scalar telescoping/contraction lemmas. |
| `Papers/arxiv_2306_01946/Sampling/Defs.lean` | Adjoint-sampling unbiasedness (Lemma 1.1), standing assumption `IsIsotropicSampling` (Assumption 3.1), `IsUnitDirectionIsotropic`, and unit-direction second-moment formulas. |
| `Papers/arxiv_2306_01946/Sampling/ContinuousLaws.lean` | Continuous sampling laws `scaledSphereMeasure` and `stdGaussian` with `IsIsotropicSampling` and `IsUnitDirectionIsotropic` instances. |
| `Papers/arxiv_2306_01946/Sampling/DiscreteLaws.lean` | Discrete sampling laws `rademacherVecMeasure`, `weightedCoordVecMeasure`, `coordVecMeasure`, and the finite separation witness `nonUnitIsotropicMeasure`. |
| `Papers/arxiv_2306_01946/Spectral/Loewner.lean` | Entrywise matrix expectation (`entryIntegral`), Loewner order and spectral radius bridges, and SGDAS step-matrix contraction bounds. |
| `Papers/arxiv_2306_01946/Spectral/GramCoercivity.lean` | Range/kernel coercivity, positive-singular-value bounds (`minPosSingularValue`), congruence monotonicity, and diagonalization helpers. |
| `Papers/arxiv_2306_01946/Spectral/SVDTools.lean` | Rectangular SVD bases (`exists_svd_bases`, `exists_svd_fin`) and one-step/closed-form singular-vector recurrences. |
| `Papers/arxiv_2306_01946/SGDAS/Algorithm.lean` | Algorithm 1 (`sgdasStep`, `sgdasIter`, `sgdasStepMatrix`), minimax optimal stepsize (`sgdasOptStepsize`), and `L²` integrability. |
| `Papers/arxiv_2306_01946/SGDAS/IterateConvergence.lean` | Monotone energy decay (Theorem 3.1), linear convergence (Theorem 3.2), and inconsistent-system semiconvergence (Theorem 3.3). |
| `Papers/arxiv_2306_01946/SGDAS/ResidualConvergence.lean` | Residual descent (Theorem 3.4), `O(1 / N)` normal-residual decay (Theorem 3.5), linear residual convergence (Theorem 3.6, Corollary 3.7), and joint witness. |
| `Papers/arxiv_2306_01946/RandomDescent/Algorithm.lean` | Algorithm 2 (`rdStepsize`, `rdStep`, `rdIter`), exact line-search optimality (Lemma 3.8), and Fubini disintegration (`integral_sq_residual_rdIter_succ`). |
| `Papers/arxiv_2306_01946/RandomDescent/CoreConvergence.lean` | Core RD convergence (Theorem 3.9) and preconditioning matrix `rdPrecondMatrix` (Equation (3.2)). |
| `Papers/arxiv_2306_01946/RandomDescent/RefinedConvergence.lean` | Refined RD convergence (Theorem 3.10), regime analysis (Remark 3.2), and joint witness. |
| `Papers/arxiv_2306_01946/SpectralEstimates/IsotropicAndDiag.lean` | General unit-direction isotropic Loewner bounds (Proposition 3.11) and simultaneous diagonalization of `rdPrecondMatrix`. |
| `Papers/arxiv_2306_01946/SpectralEstimates/NormalAndSphere.lean` | Gamma-function eigenvalue bounds for Gaussian and uniform-sphere vectors (Lemma 3.12). |
| `Papers/arxiv_2306_01946/SpectralEstimates/Coordinate.lean` | Coordinate sampling preconditioner bounds (Lemma 3.13), `frobeniusWeightedCoordPMF` Leventhal–Lewis rate, and joint witness. |
| `Papers/arxiv_2306_01946/Comparison/LandweberAndEmbeddings.lean` | Landweber singular-vector semiconvergence (Theorem 4.1), under-/overdetermined square embeddings, and `invIntegrationMatrix`. |
| `Papers/arxiv_2306_01946/Comparison/SingularVectorRD.lean` | Random Descent singular-vector semiconvergence (Theorem 4.2) and speed comparison against Landweber. |
| `Papers/arxiv_2306_01946/Comparison/SolversAndWitnesses.lean` | Pointwise RD vs. SGDAS dominance, spherical-vs-normal law equivalence (Section 5.1), and joint non-vacuity witnesses. |
| `Papers/arxiv_2306_01946/Errata/PrecondAndSingularVec.lean` | Compiling Lean disproofs for Note 1 (Proposition 3.11) and Note 2 (Theorem 4.2). |
| `Papers/arxiv_2306_01946/Errata/RatesAndNormalEigen.lean` | Compiling Lean disproofs for Formalization notes 3–6 (Theorem 3.10, Theorem 3.6, Theorem 3.1, Theorem 3.4, and Frobenius-weighted coordinate sampling). |
| `Papers/arxiv_2306_01946/Errata/RepairedWitnesses.lean` | Joint intended-domain consistency witnesses (`witness_repaired_sgdas_and_rd_overdetermined`, `witness_repaired_conv_singvec_rd`, `witness_repaired_normal_ev_nondeg`). |

## Verification

- Detailed formalization notes analysis, counterexamples, compiling Lean disproofs, and amended theorem references are recorded in `## Formalization Notes`.
- Every main theorem family includes concrete non-diagonal intended-domain joint consistency witnesses (`sgdas_joint_convergence_witness`, `rd_joint_convergence_witness`, `spectralEstimates_joint_witness`, `comparison_joint_singvec_rademacher_witness`, `comparison_joint_singvec_coord_witness`, and `witness_repaired_*`).
