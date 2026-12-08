# Formalization of *A Greedy Sensor Selection Algorithm for Hyperparameterized Linear Bayesian Inverse Problems* (`arXiv:2301.12019`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical theory, algorithms, and geophysical model from *A Greedy Sensor Selection Algorithm for Hyperparameterized Linear Bayesian Inverse Problems* (`arXiv:2301.12019`, submitted `2023-01-27`). All declarations live inside `namespace Papers.arxiv_2301_12019` and are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Scope & Mathematical Coverage

- **Complete coverage of Sections 2–4**: Formalizes the hyperparameterized linear Bayesian inverse problem setting (weighted inner products, prior and likelihood Gaussian densities, posterior precision/covariance/mean, completion of the square, and Bayes' theorem), parameter-to-observable and state observability coefficients (`β_G(θ)`, `β_{L|W}(θ)`), uniform E-OED posterior eigenvalue bounds, parameter-restriction monotonicity, surrogate observability perturbation and sensitivity estimates (Propositions 1–3), incremental Cholesky factorization and rank-one observability gain updates (Algorithms 1–2), generalized eigenvalue characterizations via Rayleigh quotients (Remark 4, Algorithm 3), and greedy sensor selection (`greedyRun`, Algorithm 4) including permutation invariance, sensor-library monotonicity, Löwner posterior covariance antitonicity, surrogate-certified E-OED bounds, and full-order solve counts.
- **Section 5 (Perth Basin geophysical model)**: Formalizes the 3D polyhedral Perth Basin domain, three geological strata, piecewise-constant thermal conductivity field, compact parameter box, $L^2(\Gamma_{\mathrm{In}})$-orthonormal quadratic basal heat-flux basis, diagonal prior covariance, repaired 3D spherical variogram covariance kernel (with positive semidefiniteness via 3D ball-intersection Lebesgue measure, strict positive definiteness for distinct horizontal drilling locations, and borehole-pairing singularity), mixed-Dirichlet Sobolev state space $H^1(\Omega, \Gamma_{\mathrm{Dir}})$, Poincaré inequality, uniformly coercive integral energy bilinear form, basal boundary trace load, Lax–Milgram continuous forward PDE operator, conforming Galerkin discretization with Céa quasi-optimality, point-evaluation sensors, and `greedyRun` instantiations on the default 5-borehole and $5 \times 5$ restricted sensor libraries.
- **Computational experiment boundaries**: External GemPy/MOOSE mesh generation (`132,651` degrees of freedom) and large-scale empirical Monte Carlo benchmark plots (Section 5.2–5.3 A/D/E-OED curves across random parameter draws and unrestricted sensor grids) are outside the scope of the Lean formalization; instead, the Galerkin formulation is proved for general conforming finite-dimensional subspaces `PerthFEMSpace` (instantiated with an explicit quadratic polynomial basis) and the greedy sensor selection guarantees hold uniformly for arbitrary finite sensor libraries.
- **Formalization notes**: Seven typographical and normalization discrepancies identified in the source LaTeX (and documented in `## Formalization Notes`) are accompanied by compiling counterexamples on canonical carriers in [`SourceErrata.lean`](Papers/arxiv_2301_12019/SourceErrata.lean) and sharp amended formulations in the main modules.

## Module Map

| Source Section / Files | Lean Module | Main Contents |
|:--- |:--- |:--- |
| Root re-export | [`Papers/arxiv_2301_12019/`](Papers/arxiv_2301_12019/) | Public re-export of all modules in `Papers.arxiv_2301_12019` |
| Section 2 (`20_problem.tex`) | [`ProblemSetting.lean`](Papers/arxiv_2301_12019/ProblemSetting.lean) | Weighted norms, Gaussian prior/likelihood densities, forward map, sensor noise covariance, posterior formulas, Bayes' theorem |
| Sections 3.1–3.2 (`623_eigenvalues.tex`, `625_parameterreduction.tex`) | [`Observability.lean`](Papers/arxiv_2301_12019/Observability.lean) | Observability coefficients `β_G(θ)` and `β_{L|W}(θ)`, uniform E-OED eigenvalue bounds, parameter-restriction monotonicity |
| Section 3.3 (`624_surrogate.tex`) | [`SurrogateBounds.lean`](Papers/arxiv_2301_12019/SurrogateBounds.lean) | Surrogate observability coefficients `β̃_G(θ)` and `β̃_{L|W}(θ)`, perturbation bounds, argument-substitution sensitivity (Props. 1–3) |
| Section 4.1 (`631_cholesky.tex`) | [`CholeskyGain.lean`](Papers/arxiv_2301_12019/CholeskyGain.lean) | Incremental Cholesky factorization (`choleskyExpand`, Alg. 1) and rank-one observability gain updates (`observabilityGain`, Alg. 2) |
| Section 4.2 (`632_obsComp.tex`) | [`EigenComputation.lean`](Papers/arxiv_2301_12019/EigenComputation.lean) | Generalized eigenvalue characterization of `β_G(θ)`, `β_{L|W}(θ)`, and `β̃_G(θ)` via Rayleigh quotients (Remark 4, Alg. 3) |
| Section 4.3 (`633_algorithm.tex`) | [`GreedyAlgorithm.lean`](Papers/arxiv_2301_12019/GreedyAlgorithm.lean) | Greedy sensor selection (`greedyRun`, Alg. 4), permutation invariance, library monotonicity, Löwner antitonicity, E-OED certificates, solve counts |
| Section 5.1 (`641_model.tex`) | [`PerthDomain.lean`](Papers/arxiv_2301_12019/PerthDomain.lean) | 3D polyhedral Perth Basin domain, three geological layers, thermal conductivity, parameter box, basal flux basis, prior covariance |
| Sections 5.1–5.3 (`641_model.tex`–`643_unrestricted.tex`) | [`PerthVariogram.lean`](Papers/arxiv_2301_12019/PerthVariogram.lean) | Repaired 3D spherical variogram, ball-intersection PSD, strict PD for distinct horizontal locations, co-located depth singularity |
| Section 5.1 (`641_model.tex`) | [`PerthWeakForm.lean`](Papers/arxiv_2301_12019/PerthWeakForm.lean) | Mixed-Dirichlet Sobolev space `PerthH1State`, Poincaré inequality, coercive integral energy form, basal trace load, Lax–Milgram PDE operator |
| Sections 5.1–5.3 (`641_model.tex`–`643_seedComparison.tex`) | [`PerthBasinModel.lean`](Papers/arxiv_2301_12019/PerthBasinModel.lean) | Conforming Galerkin discretization, Céa's lemma, point sensors, default 5-sensor E-OED bound, $5 \times 5$ restricted `greedyRun` |
| Formalization notes counterexamples | [`SourceErrata.lean`](Papers/arxiv_2301_12019/SourceErrata.lean) | Compiling counterexamples on canonical carriers for all seven discrepancies in `## Formalization Notes` |

## Formalization Notes

The notes below record typographical and normalization discrepancies identified in the compiled LaTeX source of *A Greedy Sensor Selection Algorithm for Hyperparameterized Linear Bayesian Inverse Problems* by Nicole Aretz, Peng Chen, Denise Degen, and Karen Veroy (`arXiv:2301.12019`, submitted `2023-01-27`). Every entry below is accompanied by a compiling counterexample on canonical carriers in [`Papers/arxiv_2301_12019/SourceErrata.lean`](Papers/arxiv_2301_12019/SourceErrata.lean) and the sharp repaired formalization in the corresponding module.

---

### 1. Prior Inner Product Argument Typo (`20_problem.tex`, line 43)

- **Source location**: Section 2 (`20_problem.tex`, line 43).
- **Printed formula**:
  $$\langle \mathbf{u}, \mathbf{v} \rangle_{\Sigma_{\mathrm{pr}}^{-1}} := \mathbf{u}^T \Sigma_{\mathrm{pr}}^{-1} \tilde{\mathbf{u}}$$
  with $\tilde{\mathbf{u}}$ (or $\mathbf{u}$) in place of the second argument $\mathbf{v}$.
- **Note**: With $\mathbf{u}^T \Sigma_{\mathrm{pr}}^{-1} \mathbf{u}$, the expression ignores $\mathbf{v}$ and fails symmetry (and bilinearity) whenever $\mathbf{u}^T \Sigma_{\mathrm{pr}}^{-1} \mathbf{u} \ne \mathbf{v}^T \Sigma_{\mathrm{pr}}^{-1} \mathbf{v}$.
- **Counterexample and formalization**: [`priorInnerBuggy_not_symmetric`](Papers/arxiv_2301_12019/SourceErrata.lean) exhibits $\Sigma_{\mathrm{pr}} = I_2$, $\mathbf{u} = (1, 0)$, $\mathbf{v} = (0, 0)$ where the literal expression is asymmetric (`1 ≠ 0`). [`priorInner`](Papers/arxiv_2301_12019/ProblemSetting.lean) defines $\langle \mathbf{u}, \mathbf{v} \rangle_{\Sigma_{\mathrm{pr}}^{-1}} := \mathbf{u}^T \Sigma_{\mathrm{pr}}^{-1} \mathbf{v}$.

---

### 2. Gaussian Likelihood Normalization Constant (`20_problem.tex`, line 100)

- **Source location**: Section 2 (`20_problem.tex`, line 100).
- **Printed formula**:
  $$\Phi_L(\mathbf{u}; \mathbf{d}, \theta) := \frac{1}{\sqrt{2^K \det \Sigma_L}} \exp\!\left( -\frac{1}{2\sigma^2} \|\mathbf{d} - G_{L,\theta}(\mathbf{u})\|_{\Sigma_L^{-1}}^2 \right).$$
- **Note**: Because the quadratic exponent carries $-\frac{1}{2\sigma^2}(\mathbf{d} - G_{L,\theta}(\mathbf{u}))^T \Sigma_L^{-1} (\mathbf{d} - G_{L,\theta}(\mathbf{u}))$, the covariance of the $K$-dimensional Gaussian noise is $\sigma^2 \Sigma_L$, whose normalization factor is $\sqrt{(2\pi \sigma^2)^K \det \Sigma_L} = \sqrt{(2\pi)^K \det(\sigma^2 \Sigma_L)}$. Omitting $(\pi \sigma^2)^K$ leaves an integral over $\mathbf{d} \in \mathbb{R}^K$ equal to $(\pi \sigma^2)^{K/2} \ne 1$.
- **Counterexample and formalization**: [`likelihoodBuggy_integral_ne_one`](Papers/arxiv_2301_12019/SourceErrata.lean) proves for $K = 1$, $\Sigma_L = I_1$, $\sigma^2 = 1$, $G_{L,\theta}(\mathbf{u}) = 0$ that $\int_{\mathbb{R}} \frac{1}{\sqrt{2}} e^{-d^2/2}\,dd = \sqrt{\pi} \ne 1$. [`likelihood`](Papers/arxiv_2301_12019/ProblemSetting.lean) uses $\sqrt{(2\pi \sigma^2)^K \det \Sigma_L}$.

---

### 3. Posterior Normalization Constant Convention (`20_problem.tex`, lines 108 and 113)

- **Source location**: Section 2 (`20_problem.tex`, lines 108 and 113).
- **Printed formula**:
  $$\pi_{\mathrm{post}}^{L,\theta}(\mathbf{u} \mid \mathbf{d}) = \frac{1}{Z(\theta)} \exp\!\left(-\frac{1}{2\sigma^2}\|\mathbf{d}-G_{L,\theta}(\mathbf{u})\|_{\Sigma_L^{-1}}^2 - \frac{1}{2}\|\mathbf{u}-\mathbf{u}_{\mathrm{pr}}\|_{\Sigma_{\mathrm{pr}}^{-1}}^2\right), \quad Z(\theta) := \int_{\mathbb{R}^p} \exp\!\left(-\frac{1}{2\sigma^2}\|\mathbf{d}-G_{L,\theta}(\mathbf{u})\|_{\Sigma_L^{-1}}^2\right) d\mu_{\mathrm{pr}}(\mathbf{u})$$
  (also writing $\mathbb{R}^p$ in place of $\mathbb{R}^M$ for the parameter domain).
- **Note**: Since $d\mu_{\mathrm{pr}}(\mathbf{u}) = \pi_{\mathrm{pr}}(\mathbf{u})\,d\mathbf{u}$ already includes the prior normalization factor $((2\pi)^M \det \Sigma_{\mathrm{pr}})^{-1/2}$, dividing the unnormalized numerator of line 108 by $Z(\theta)$ leaves a density integrating to $\sqrt{(2\pi)^M \det \Sigma_{\mathrm{pr}}}$ rather than $1$.
- **Counterexample and formalization**: [`posteriorBuggyNorm_integral_ne_one`](Papers/arxiv_2301_12019/SourceErrata.lean) proves for $M = 1$, $\Sigma_{\mathrm{pr}} = I_1$, $G = 0$, $\mathbf{d} = 0$, $\sigma^2 = 1$ that $Z_{\mathrm{buggy}} = 1$ while the resulting density integrates to $\sqrt{2\pi} \ne 1$. [`posteriorPdf`](Papers/arxiv_2301_12019/ProblemSetting.lean) and [`posteriorPdf_eq_gaussian`](Papers/arxiv_2301_12019/ProblemSetting.lean) normalize with respect to Lebesgue measure on $\mathbb{R}^M$.

---

### 4. Missing Square Root in Incremental Cholesky Expansion (`631_cholesky.tex`, Algorithm 1, line 59)

- **Source location**: Section 4.1, Algorithm 1 (`CholeskyExpand`, `631_cholesky.tex`, line 59).
- **Printed formula**:
  $$c \leftarrow s - \mathbf{w}^T \mathbf{w}$$
  when forming the new lower-right diagonal entry of the Cholesky factor $\mathbf{C}_{K+1}$.
- **Note**: For $\mathbf{C}_{K+1} = \begin{pmatrix} \mathbf{C}_K & 0 \\ \mathbf{w}^T & c \end{pmatrix}$ to satisfy $\mathbf{C}_{K+1}\mathbf{C}_{K+1}^T = \begin{pmatrix} \Sigma_K & \mathbf{v} \\ \mathbf{v}^T & s \end{pmatrix}$, the diagonal entry must satisfy $c^2 + \mathbf{w}^T \mathbf{w} = s$, i.e., $c = \sqrt{s - \mathbf{w}^T \mathbf{w}}$. Without the square root, $(\mathbf{C}_{K+1}\mathbf{C}_{K+1}^T)_{K+1,K+1} = \mathbf{w}^T\mathbf{w} + (s - \mathbf{w}^T\mathbf{w})^2 \ne s$.
- **Counterexample and formalization**: [`choleskyExpandNoSqrt_not_factor`](Papers/arxiv_2301_12019/SourceErrata.lean) proves for $\Sigma = \mathrm{diag}(1, 4)$ that omitting the square root yields $(\mathbf{C}\mathbf{C}^T)_{2,2} = 16 \ne 4$. [`choleskyExpand`](Papers/arxiv_2301_12019/CholeskyGain.lean) uses $c = \sqrt{s - \mathbf{w}^T\mathbf{w}}$ and proves [`choleskyExpand_mul_transpose`](Papers/arxiv_2301_12019/CholeskyGain.lean).

---

### 5. Eigenvector Matrix Transpose Convention in Prior Spectral Decomposition (`632_obsComp.tex`, line 6 & `633_algorithm.tex`, line 21)

- **Source location**: Section 4.2 (`632_obsComp.tex`, line 6) and Section 4.3, Algorithm 4 (`633_algorithm.tex`, line 21).
- **Printed formula**:
  $$\Sigma_{\mathrm{pr}} = \mathbf{U}^T \mathbf{D}_{\mathrm{pr}} \mathbf{U}$$
  where $\mathbf{U} = [\psi_1, \dots, \psi_M]$ has the orthonormal eigenvectors $\psi_i$ of $\Sigma_{\mathrm{pr}}$ as its *columns*.
- **Note**: When the columns of an orthogonal matrix $\mathbf{U}$ are eigenvectors of $\Sigma_{\mathrm{pr}}$ ($\Sigma_{\mathrm{pr}} \mathbf{U} = \mathbf{U} \mathbf{D}_{\mathrm{pr}}$), right-multiplying by $\mathbf{U}^T$ gives $\Sigma_{\mathrm{pr}} = \mathbf{U} \mathbf{D}_{\mathrm{pr}} \mathbf{U}^T$, whereas $\mathbf{U}^T \mathbf{D}_{\mathrm{pr}} \mathbf{U}$ coincides with $\Sigma_{\mathrm{pr}}$ only when $\mathbf{U}$ is symmetric.
- **Counterexample and formalization**: [`priorSpectralBuggy_ne_self`](Papers/arxiv_2301_12019/SourceErrata.lean) constructs an explicit $2 \times 2$ rotation $\mathbf{U}$ and $\mathbf{D}_{\mathrm{pr}} = \mathrm{diag}(2, 1)$ where $\Sigma_{\mathrm{pr}} = \mathbf{U}\mathbf{D}_{\mathrm{pr}}\mathbf{U}^T$ is symmetric positive definite with eigenpairs $(\mathbf{D}_{\mathrm{pr},jj}, \mathbf{U}_{\cdot,j})$, yet $\mathbf{U}^T \mathbf{D}_{\mathrm{pr}} \mathbf{U} \ne \Sigma_{\mathrm{pr}}$. [`EigenComputation.lean`](Papers/arxiv_2301_12019/EigenComputation.lean) uses the column-eigenvector convention $\Sigma_{\mathrm{pr}} = \mathbf{U}\mathbf{D}_{\mathrm{pr}}\mathbf{U}^T$.

---

### 6. Right-Hand Side Matrix in Restricted Surrogate Observability Computation (`632_obsComp.tex`, Algorithm 3, lines 46–52)

- **Source location**: Section 4.2, Algorithm 3 (`632_obsComp.tex`, lines 46–52).
- **Printed formula**: Algorithm 3 assembles the restricted full-order state Gram matrix $\mathbf{S}_{i,j} = \langle x_\theta(\psi_i), x_\theta(\psi_j) \rangle_{\mathcal{X}}$ and solves the generalized eigenvalue problem $\tilde{\mathbf{M}}_\theta^T \Sigma_L^{-1} \tilde{\mathbf{M}}_\theta \mathbf{c} = \lambda \mathbf{S} \mathbf{c}$ (returning $\sqrt{\lambda^{\min}}$) when computing $\tilde{\beta}_G(\theta)$ (or $\tilde{\beta}_{L|\mathcal{W}}(\theta)$).
- **Note**: In the definition of the parameter-to-observable surrogate observability coefficient $\tilde{\beta}_G(\theta) = \inf_{\mathbf{u} \in \mathcal{U}_N \setminus \{0\}} \|\Sigma_L^{-1/2}\tilde{G}_{L,\theta}(\mathbf{u})\|_2 / \|\mathbf{u}\|_{\Sigma_{\mathrm{pr}}^{-1}}$, the denominator is the prior norm $\|\mathbf{u}\|_{\Sigma_{\mathrm{pr}}^{-1}}^2 = \mathbf{c}^T \mathbf{D}_N^{-1} \mathbf{c}$, not the full-order state norm $\|x_\theta(\mathbf{u})\|_{\mathcal{X}}^2 = \mathbf{c}^T \mathbf{S} \mathbf{c}$ (which instead characterizes the state observability coefficient $\tilde{\beta}_{L|\mathcal{W}}(\theta)$).
- **Counterexample and formalization**: [`alg3Buggy_ne_paramObsCoef`](Papers/arxiv_2301_12019/SourceErrata.lean) proves for $\Sigma_L = I_2$, $\Sigma_{\mathrm{pr}} = I_2$, and $x_\theta(\mathbf{u}) = 2\mathbf{u}$ that solving with $\mathbf{S}$ on the right-hand side returns $1 = \beta_G(\theta)/2 \ne 2 = \beta_G(\theta)$ even when the surrogate is exact ($\tilde{x}_\theta = x_\theta$). [`surrogateParamObsVal`](Papers/arxiv_2301_12019/EigenComputation.lean) and [`surrogateParamObsVal_eq_full`](Papers/arxiv_2301_12019/EigenComputation.lean) use $\mathbf{D}_N^{-1}$ on the right-hand side.

---

### 7. Spherical Variogram Covariance Formula (`641_model.tex`, lines 88–94 and 103)

- **Source location**: Section 5.1 (`641_model.tex`, lines 88–94 and 103).
- **Printed formula**:
  $$\mathrm{Cov}(\ell_\chi, \ell_{\tilde{\chi}}) := a + b - y(h), \qquad y(h) := a + (b - a)\!\left(\frac{3}{2}\max\!\left\{\frac{h}{c}, 1\right\} - \frac{1}{2}\max\!\left\{\frac{h}{c}, 1\right\}^3\right)$$
  with sill $a = 2.2054073480730403$, nugget $b = 1.6850672040263555$, and range $c = 20.606782733391228$, followed on line 103 by the claim that the associated noise covariance matrix is positive definite whenever sensors occupy distinct horizontal drilling locations.
- **Note**: On the entire Perth Basin domain $\Omega = (0, 0.2714) \times (0, 0.9) \times (0, 1)$, the horizontal distance satisfies $h \le \sqrt{0.9^2 + 1^2} < 1.35 < c$, so $\max\{h/c, 1\} \equiv 1$, $y(h) \equiv b$, and $a + b - y(h) \equiv a$ identically, rendering every $K \times K$ covariance matrix ($K \ge 2$) rank-1 and singular ($\det = 0$). Furthermore, replacing $\max$ by $\min$ without inverting $a + b - y(h)$ yields an off-diagonal entry $b + (a - b)(\frac{3}{2}\frac{h}{c} - \frac{1}{2}(\frac{h}{c})^3) > b$ exceeding the diagonal variance $b$, giving $\det < 0$ for two distinct points in $\Omega$. The standard 3D spherical covariance kernel with sill $a$, nugget $b$, and range $c$ is
  $$C(h) = b\,\mathbf{1}_{h=0} + (a - b)\!\left(1 - \frac{3}{2}\min\!\left\{\frac{h}{c}, 1\right\} + \frac{1}{2}\min\!\left\{\frac{h}{c}, 1\right\}^3\right).$$
- **Counterexample and formalization**: [`perthLiteralCov_const_on_domain`](Papers/arxiv_2301_12019/SourceErrata.lean), [`perthLiteralCov_not_posDef`](Papers/arxiv_2301_12019/SourceErrata.lean), and [`perthMinOnlyCov_not_posDef`](Papers/arxiv_2301_12019/SourceErrata.lean) verify both failure modes on points in $\Omega$, while [`perthSphericalCov`](Papers/arxiv_2301_12019/PerthVariogram.lean) and [`perthPointCov_posDef`](Papers/arxiv_2301_12019/PerthVariogram.lean) prove strict positive definiteness for arbitrary finite sensor families at distinct horizontal drilling locations.

## Source & Attribution

- **Title**: *A Greedy Sensor Selection Algorithm for Hyperparameterized Linear Bayesian Inverse Problems*
- **Author(s)**: Nicole Aretz, Peng Chen, Denise Degen, Karen Veroy
- **Copyright**: Copyright © 2023 Nicole Aretz, Peng Chen, Denise Degen, Karen Veroy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.12019 (`arXiv:2301.12019v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
