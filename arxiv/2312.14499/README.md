# Hutchinson Trace Estimation for High-Dimensional and High-Order Physics-Informed Neural Networks

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, propositions, theorems, and analytical benchmark constructions from *Hutchinson Trace Estimation for High-Dimensional and High-Order Physics-Informed Neural Networks* (`arXiv:2312.14499v2`).

## Formalization Notes

The following discrepancies in `main.tex` (`arXiv:2312.14499v2`) were identified during formalization and are accompanied by compiling counterexamples and amended statements in `Papers/arxiv_2312_14499/VarianceComparison.lean`.

### 1. Parenthesization of the SDGD Variance Formula (Theorem 3.2)

- **Source location**: `main.tex` Section 3.3.2, Theorem 3.2 (line 242) and Appendix A.2, Theorem A.2 (lines 671 and 685).
- **Note**: For a uniform random subset $I \subseteq \{1, \dots, d\}$ of cardinality $|I| = B$ ($1 \le B \le d$), the variance of the SDGD trace estimator $\hat{T}_{\mathrm{SDGD}}(I) = \frac{d}{B}\sum_{i \in I} A_{ii}$ is printed as
  $$\frac{1}{\binom{d}{B}}\left(\sum_{I:\,|I|=B} \frac{d}{B}\sum_{i \in I} A_{ii} - \sum_{i=1}^d A_{ii}\right)^2,$$
  with the square placed outside the sum over $I$ rather than around each summand. Because $\sum_{I:\,|I|=B} \frac{d}{B}\sum_{i \in I} A_{ii} = \binom{d}{B}\mathrm{Tr}(A)$, the printed expression evaluates to $\frac{(\binom{d}{B}-1)^2}{\binom{d}{B}}(\mathrm{Tr}(A))^2$ instead of the variance.
- **Counterexample and formalization**:
  - Counterexample (`Papers.arxiv_2312_14499.sdgdPaperFormula_counterexample`): for $d = 2$, $B = 1$, and $A = \mathrm{diag}(-2, 2)$, the true variance `sdgdVariance A 1` equals $16$, whereas the printed formula `sdgdPaperFormula A 1` evaluates to $0$.
  - Adjusted formulation (`Papers.arxiv_2312_14499.sdgdVariance_eq_variance` and `Papers.arxiv_2312_14499.sdgdVariance_eq_diagonal_spread`):
    $$\mathbb{V}\left[\frac{d}{B}\sum_{i \in I} A_{ii}\right] = \frac{1}{\binom{d}{B}} \sum_{I:\,|I|=B} \left(\frac{d}{B}\sum_{i \in I} A_{ii} - \sum_{i=1}^d A_{ii}\right)^2 = \frac{d(d-B)}{B(d-1)} \sum_{i=1}^d \left(A_{ii} - \frac{1}{d}\mathrm{Tr}(A)\right)^2$$
    (the latter closed form holding for $d \ge 2$ and $1 \le B \le d$).

### 2. Missing Transpose Cross-Term in Rademacher HTE Variance (Theorem 3.3)

- **Source location**: `main.tex` Section 3.3.2, Theorem 3.3 (line 260) and Appendix A.3, Theorem A.3 (lines 700, 716, 719, 724).
- **Note**: For $V$ independent $d$-dimensional Rademacher vectors $v_1, \dots, v_V \in \{\pm 1\}^d$, the variance of $\frac{1}{V}\sum_{k=1}^V v_k^{\mathsf{T}} A v_k$ is stated as $\frac{1}{V}\sum_{i \ne j} A_{ij}^2$. In Appendix A.3 (line 716), when expanding $\sum_{i \ne j}\sum_{k \ne l} A_{ij} A_{kl} \mathbb{E}[v_i v_j v_k v_l]$, only the case $(k, l) = (i, j)$ is retained, omitting the equally valid pairing $(k, l) = (j, i)$ (since $v_i v_j v_j v_i = v_i^2 v_j^2 = 1$). Consequently, the true variance has summand $A_{ij}^2 + A_{ij} A_{ji}$ (which equals $2 A_{ij}^2$ when $A$ is symmetric, such as a Hessian matrix).
- **Counterexample and formalization**:
  - Counterexample (`Papers.arxiv_2312_14499.htePaperFormula_counterexample`): for $d = 2$, $V = 1$, and $A = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}$ (the Hessian of $f(x, y) = xy$), the true variance is $4$, whereas `htePaperFormula A 1` ($= \sum_{i \ne j} A_{ij}^2$) evaluates to $2$.
  - Adjusted formulation (`Papers.arxiv_2312_14499.IsRademacherVector.variance_quadForm`, `Papers.arxiv_2312_14499.variance_hteTraceEst_rademacher`, and `Papers.arxiv_2312_14499.variance_hteTraceEst_rademacher_of_isSymm`):
    $$\mathbb{V}\left[\frac{1}{V}\sum_{k=1}^V v_k^{\mathsf{T}} A v_k\right] = \frac{1}{V}\sum_{i \ne j} \left(A_{ij}^2 + A_{ij} A_{ji}\right) = \frac{2}{V}\sum_{i \ne j} A_{ij}^2 \quad (\text{when } A^{\mathsf{T}} = A).$$

### 3. Scaling Factor in the 2D SDGD Comparison Examples (Section 3.3.2)

- **Source location**: `main.tex` Section 3.3.2, bullet items 1 and 3 (lines 277 and 279).
- **Note**: For $d = 2$ and batch size $B = 1$, the SDGD trace estimator is $\frac{d}{B} A_{ii} = 2 A_{ii}$. For $f_1(x, y) = -k x^2 + k y^2$ and $f_3(x, y) = k(-x^2 + y^2 + xy)$, the Hessian diagonal entries are $A_{11} = -2k$ and $A_{22} = 2k$, so the SDGD estimator takes values $\pm 4k$ with equal probability $1/2$ and has variance $16k^2$, rather than $4k^2$ (which is the variance of $A_{ii}$ without the $\frac{d}{B} = 2$ factor).
- **Formalization**: `Papers.arxiv_2312_14499.exampleSol1_laplacian_and_variances` and `Papers.arxiv_2312_14499.exampleSol3_laplacian_and_variances` prove the exact SDGD variance $16k^2$ alongside the exact Rademacher HTE variances $0$ (for $f_1$) and $4k^2$ (for $f_3$).

## Source & Attribution

- **Title**: *Hutchinson Trace Estimation for High-Dimensional and High-Order Physics-Informed Neural Networks*
- **Author(s)**: Zheyuan Hu, Zekun Shi, George Em Karniadakis, Kenji Kawaguchi
- **Copyright**: Copyright © 2023 Zheyuan Hu, Zekun Shi, George Em Karniadakis, Kenji Kawaguchi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.14499 (`arXiv:2312.14499v2`); DOI: https://doi.org/10.1016/j.cma.2024.116883; Computer Methods in Applied Mechanics and Engineering, Volume 424,   1 May 2024, 116883
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every formalizable mathematical definition, proposition, theorem, and analytical PDE benchmark construction in `main.tex` (Sections 3.1–3.5, Section 4 analytical solutions and loss functionals, and Appendix A) is formalized in `namespace Papers.arxiv_2312_14499` and proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.
- Empirical GPU timing, memory consumption, and neural-network training error tables in Section 4 (Tables 1–4) and JAX pseudocode listings (`code1.pdf`, `code2.pdf`) are computational benchmarks outside formal proof scope, while the exact Sine-Gordon and biharmonic benchmark solutions, hard-constraint boundary ansätze, and gPINN loss functionals are formalized.
- Statement discrepancies in the variance formulas of Theorems 3.2 and 3.3 and in the 2D SDGD variance evaluations of Section 3.3.2 are documented with compiling counterexamples and adjusted formulations in `## Formalization Notes`.

## Module Map

- [Papers/arxiv_2312_14499/](Papers/arxiv_2312_14499/): Public root module re-exporting all formalization components.
- [Papers/arxiv_2312_14499/Defs.lean](Papers/arxiv_2312_14499/Defs.lean): Quadratic forms $v^{\mathsf{T}} A v$, isotropic random vectors ($\mathbb{E}[v v^{\mathsf{T}}] = I_d$), Rademacher and standard Gaussian probe vectors, coordinate partial derivatives, Hessians, fourth-order derivative tensors, the biharmonic operator $\Delta^2 u = \Delta(\Delta u)$, PINN and HTE residual losses, SDGD probes, fourth-order tensor-vector products (TVPs), gPINN losses, and exact benchmark solutions.
- [Papers/arxiv_2312_14499/ParabolicHTE.lean](Papers/arxiv_2312_14499/ParabolicHTE.lean):
  - Hutchinson trace identity `IsIsotropicProbe.integral_quadForm_eq_trace` and Monte Carlo unbiasedness `hteTraceEst_unbiased`.
  - **Theorem 3.1**: Almost-sure convergence of the single-sample HTE loss `hteBiasedLoss_tendsto_ae` (`parabolic_hteBiasedLoss_tendsto_ae`) via the Strong Law of Large Numbers, and unbiasedness of the two-sample HTE loss `hteUnbiasedLoss_unbiased` (`parabolic_hteUnbiasedLoss_unbiased`).
  - **Section 3.2.2**: Exact bias identity `hteBiasedLoss_bias_eq_half_variance` and `hteBiasedLoss_bias_eq_div_two_mul_V` showing $\mathbb{E}[L_{\mathrm{HTE}}] - L_{\mathrm{PINN}} = \frac{1}{2}\mathbb{V}[\hat{r}_{\mathrm{HTE}}] = \frac{1}{2V}\mathbb{V}[v_0^{\mathsf{T}} A v_0]$.
  - **Section 3.5.1**: Deep Ritz gradient norm-squared identity `integral_sq_dotProduct_gradient` ($\mathbb{E}[(v^{\mathsf{T}} \nabla_x u(x))^2] = \|\nabla_x u(x)\|_2^2$).
  - **Section 4**: Unit-ball boundary vanishing (`ballAnsatz_eq_zero_of_norm_eq_one`, `twoBodyExactSol_eq_zero_of_norm_eq_one`, `threeBodyExactSol_eq_zero_of_norm_eq_one`) and nonnegativity/zero characterization of gPINN and HTE-gPINN losses (`gPinnLoss_nonneg`, `gPinnLoss_eq_zero_iff`, `hteGPinnLoss_nonneg`, `hteGPinnLoss_eq_zero_iff`).
- [Papers/arxiv_2312_14499/VarianceComparison.lean](Papers/arxiv_2312_14499/VarianceComparison.lean):
  - **Section 3.3.1**: SDGD scaled standard basis probes as isotropic probes (`sdgdBasisProbe_isIsotropicProbe`) and exact equality between HTE on distinct basis draws and the SDGD subset trace estimator (`hteTraceEst_sdgdBasisProbe_of_injective`).
  - **Theorem 3.2**: Unbiasedness of the without-replacement SDGD estimator (`sdgdMean_eq_trace`), repaired variance formula (`sdgdVariance_eq_variance`), closed-form diagonal-spread identity (`sdgdVariance_eq_diagonal_spread`), zero-variance characterization for constant-diagonal matrices (`sdgdVariance_eq_zero_of_const_diag`), and counterexample `sdgdPaperFormula_counterexample`.
  - **Theorem 3.3**: Exact variance of Rademacher HTE (`IsRademacherVector.variance_quadForm`, `variance_hteTraceEst_rademacher`), symmetric-matrix specialization (`variance_hteTraceEst_rademacher_of_isSymm`), diagonal zero-variance characterization (`variance_hteTraceEst_rademacher_eq_zero_of_diag`), and counterexample `htePaperFormula_counterexample`.
  - **Section 3.3.2**: Harmonicity and exact SDGD/HTE variances for the three 2D comparison functions (`exampleSol1_laplacian_and_variances`, `exampleSol2_laplacian_and_variances`, `exampleSol3_laplacian_and_variances`).
- [Papers/arxiv_2312_14499/BiharmonicHTE.lean](Papers/arxiv_2312_14499/BiharmonicHTE.lean):
  - **Section 3.4**: Coordinate expansion of the Laplacian and biharmonic operator (`laplacian_eq_sum_partialDeriv`, `biharmonic_eq_sum_fourthGrad`) and Schwarz symmetry of fourth-order coordinate derivatives (`fourthGrad_swap_12`, `fourthGrad_swap_23`, `fourthGrad_swap_34`).
  - **Theorem 3.4**: Unbiased estimation of the biharmonic operator via Gaussian fourth-order tensor-vector products (`IsStdGaussianVector.integral_fourthTensorVP_of_symm`, `IsStdGaussianVector.integral_hessianFourthTVP`, `biharmonicHTEEst_unbiased`) and almost-sure convergence as $V \to \infty$ (`biharmonicHTEEst_tendsto_ae`).
  - **Section 4.3**: Spherical-shell Dirichlet boundary conditions on $\{\|x\|_2 = 1\} \cup \{\|x\|_2 = 2\}$ (`annulusAnsatz_eq_zero_of_norm_eq_one`, `annulusAnsatz_eq_zero_of_norm_eq_two`, `biharmonicExactSol_eq_zero_of_norm_eq_one`, `biharmonicExactSol_eq_zero_of_norm_eq_two`).
