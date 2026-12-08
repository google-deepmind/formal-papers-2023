# A Solution to the Ill-Conditioning of Gradient-Enhanced Covariance Matrices for Gaussian Processes (`arXiv:2307.05855v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of André L. Marchildon and David W. Zingg,
*"A Solution to the Ill-Conditioning of Gradient-Enhanced Covariance Matrices for Gaussian Processes"*
(`arXiv:2307.05855v1`).

## Formalization Notes

The notes below record minor statement and formula discrepancies encountered while formalizing
André L. Marchildon and David W. Zingg, *"A Solution to the Ill-Conditioning of Gradient-Enhanced
Covariance Matrices for Gaussian Processes"*, `arXiv:2307.05855v1` (`https://arxiv.org/abs/2307.05855`).
Each item cites the exact compiled TeX location in `Sections/paper_core.tex`,
explains the discrepancy in standard mathematical terms, points to a compiling Lean counterexample
witness on genuine carriers satisfying the paper's standing assumptions, and points to the repaired
statement proved in Lean under `namespace Papers.arxiv_2307_05855`.

---

### 1. Normalization Preconditioner Inverse in Section 3 (`Sections/paper_core.tex`, lines 229–231)

- **Source statement (`arXiv:2307.05855v1`, `Sections/paper_core.tex`, lines 229–231)**:
  For $\Sigma_\nabla = \sigma_K^2 \mathsf{K}_\nabla$ and $\mathsf{P} = \mathrm{diag}(\mathbf{1}_{n_x}, \gamma_1 \mathbf{1}_{n_x}, \dots, \gamma_d \mathbf{1}_{n_x})$, the paper writes
  $$\tilde{\mathsf{K}}_\nabla = \left(\frac{1}{\sigma_K} \mathsf{P}^{-1}\right)^{-1} \Sigma_\nabla \left(\frac{1}{\sigma_K} \mathsf{P}^{-1}\right)^{-1} = \mathsf{P}^{-1} \mathsf{K}_\nabla \mathsf{P}^{-1}.$$
- **Note**:
  Taking the outer inverse of $\frac{1}{\sigma_K} \mathsf{P}^{-1}$ gives $\sigma_K \mathsf{P}$, so the middle expression evaluates to $(\sigma_K \mathsf{P})(\sigma_K^2 \mathsf{K}_\nabla)(\sigma_K \mathsf{P}) = \sigma_K^4 \mathsf{P} \mathsf{K}_\nabla \mathsf{P}$ rather than $\mathsf{P}^{-1} \mathsf{K}_\nabla \mathsf{P}^{-1}$. Either $\left(\sigma_K \mathsf{P}\right)^{-1}$ or $\frac{1}{\sigma_K} \mathsf{P}^{-1}$ (without the outer $^{-1}$) was intended.
- **Lean counterexample witness**:
  `Papers.arxiv_2307_05855.errata_sec3_outer_inv_counterexample` (`ConditioningAndCholesky.lean`)
  verifies for $n_x = 1, d = 1$, $\mathsf{X} = [0]$, $\gamma = [2] > 0$, and $\sigma_K = 1 > 0$ that
  $\left((1 / \sigma_K) \mathsf{P}^{-1}\right)^{-1} \Sigma_\nabla \left((1 / \sigma_K) \mathsf{P}^{-1}\right)^{-1} \neq \tilde{\mathsf{K}}_\nabla$
  (its gradient diagonal entry is $16$, whereas $\tilde{\mathsf{K}}_\nabla$ has unit diagonal $1$).
- **Formalized statement**:
  `Papers.arxiv_2307_05855.gradCovMatrix_precond_identity` and `Papers.arxiv_2307_05855.precond_conj_gradKernelMatrix`
  (`KernelDefs.lean`) prove
  $$(\sigma_K \mathsf{P})^{-1} \Sigma_\nabla (\sigma_K \mathsf{P})^{-1} = \mathsf{P}^{-1} \mathsf{K}_\nabla \mathsf{P}^{-1} = \tilde{\mathsf{K}}_\nabla$$
  for all $\sigma_K \neq 0$ and $\gamma_j \neq 0$.

---

### 2. Missing Inverse Exponent on $\mathsf{L}\mathsf{L}^\top$ After Algorithm 1 (`Sections/paper_core.tex`, lines 484–495)

- **Source statement (`arXiv:2307.05855v1`, `Sections/paper_core.tex`, Algorithm `\label{Alg_Stable_Cho}` lines 484–485 and unnumbered display lines 491–495)**:
  Algorithm 1 defines $\tilde{\mathsf{L}} \tilde{\mathsf{L}}^\top = \tilde{\mathsf{K}}_\nabla + \eta_{\tilde{\mathsf{K}}_\nabla} \mathsf{I}$ and $\mathsf{L} = \mathsf{P} \tilde{\mathsf{L}}$, and lines 491–495 write
  $$\mathsf{L} \mathsf{L}^\top = \left(\mathsf{K}_\nabla + \eta_{\tilde{\mathsf{K}}_\nabla} \mathsf{P} \mathsf{P}\right)^{-1} = \mathsf{P}^{-1} \left(\tilde{\mathsf{K}}_\nabla + \eta_{\tilde{\mathsf{K}}_\nabla} \mathsf{I}\right)^{-1} \mathsf{P}^{-1}.$$
- **Note**:
  Since $\mathsf{L} = \mathsf{P} \tilde{\mathsf{L}}$ and $\mathsf{P}$ is symmetric, $\mathsf{L} \mathsf{L}^\top = \mathsf{P} \tilde{\mathsf{L}} \tilde{\mathsf{L}}^\top \mathsf{P} = \mathsf{P} (\tilde{\mathsf{K}}_\nabla + \eta_{\tilde{\mathsf{K}}_\nabla} \mathsf{I}) \mathsf{P} = \mathsf{K}_\nabla + \eta_{\tilde{\mathsf{K}}_\nabla} \mathsf{P} \mathsf{P}$. The right-hand expressions equal $(\mathsf{L} \mathsf{L}^\top)^{-1}$, i.e., the exponent $^{-1}$ on $\mathsf{L} \mathsf{L}^\top$ was omitted on line 492.
- **Lean counterexample witness**:
  `Papers.arxiv_2307_05855.errata_sec5_cholesky_inv_counterexample` (`ConditioningAndCholesky.lean`)
  verifies for $n_x = 1, d = 1$, $\mathsf{X} = [0]$, $\gamma = [2] > 0$, and $\eta = 1 > 0$ that
  $\mathsf{L} \mathsf{L}^\top \neq (\mathsf{K}_\nabla + \eta \mathsf{P} \mathsf{P})^{-1}$ (their $(1, 1)$ entries are $2$ and $1/2$, respectively).
- **Amended statements**:
  `Papers.arxiv_2307_05855.gradCholeskyFactor_mul_transpose` and
  `Papers.arxiv_2307_05855.gradCholeskyFactor_inv_mul_transpose` (`ConditioningAndCholesky.lean`)
  prove both
  $$\mathsf{L} \mathsf{L}^\top = \mathsf{K}_\nabla + \eta \mathsf{P} \mathsf{P} \qquad \text{and} \qquad (\mathsf{L} \mathsf{L}^\top)^{-1} = (\mathsf{K}_\nabla + \eta \mathsf{P} \mathsf{P})^{-1} = \mathsf{P}^{-1} (\tilde{\mathsf{K}}_\nabla + \eta \mathsf{I})^{-1} \mathsf{P}^{-1}.$$

---

### 3. Omitted Factor $1/2$ in Lemma `\label{Lem_g1_max_d1}` (`Sections/paper_core.tex`, line 771)

- **Source statement (`arXiv:2307.05855v1`, `Sections/paper_core.tex`, lines 767–772)**:
  $$(n_x - 1) \max_{\nu \geq 0, \alpha \geq 0} g_1(\nu, \alpha; d = 1) = u_{\mathrm{G}}(n_x, d = 1) = (n_x - 1)(1 + \sqrt{5}) e^{-\frac{3 - \sqrt{5}}{4}}.$$
- **Note**:
  Substituting $d = 1$ into Equation `\label{Eq_ub_Kgtil_G}` ($u_{\mathrm{G}}(n_x, d) = (n_x - 1) \frac{1 + \sqrt{1 + 4d}}{2} e^{-\frac{1 + 2d - \sqrt{1 + 4d}}{4d}}$) and evaluating $g_1(\nu^*_{d=1}, \alpha; 1) = (\nu^*_{d=1} + 1) e^{-(\nu^*_{d=1})^2 / 2}$ at $\nu^*_{d=1} = \frac{-1 + \sqrt{5}}{2}$ both give $\frac{1 + \sqrt{5}}{2} e^{-\frac{3 - \sqrt{5}}{4}}$, with a factor of $1/2$ omitted on the right-hand side of `\label{Eq_urb_d1}`.
- **Lean counterexample witness**:
  `Papers.arxiv_2307_05855.errata_apx_eq_urb_d1_missing_half` (`ConditioningAndCholesky.lean`)
  proves $u_{\mathrm{G}}(2, 1) \neq (2 - 1)(1 + \sqrt{5}) e^{-(3 - \sqrt{5}) / 4}$.
- **Amended statements**:
  `Papers.arxiv_2307_05855.uGFactor_one`, `Papers.arxiv_2307_05855.g1_d1_le_uGFactor`, and
  `Papers.arxiv_2307_05855.g1_d1_eq_uGFactor_at_opt` (`RowSumOptimization.lean`)
  prove that $\max_{\nu \geq 0} g_1(\nu, \alpha; 1) = u_{\mathrm{G}}(2, 1) = \frac{1 + \sqrt{5}}{2} e^{-\frac{3 - \sqrt{5}}{4}}$.

---

### 4. Boundary Case $n_x = 1$ in `Prop_urb` and `Lem_trend_etaKgtil`, and Appendix A.1 Intermediate Steps (`Sections/paper_core.tex`, lines 442, 458–461, 745–765, 798–828, 876–884, 922–956)

- **Source statements (`arXiv:2307.05855v1`, `Sections/paper_core.tex`)**:
  1. Proposition `\label{Prop_urb}` (line 442), Lemma `\label{Lem_trend_etaKgtil}` (lines 458–461),
     Lemma `\label{Lem_g3_geq_g2}` (line 923), and Lemma `\label{Lem_g4_geq_g2}` (line 955) state strict
     inequalities ($<$) quantified over $n_x, d \in \mathbb{Z}^+$.
  2. In Appendix A.1, lines 745–752 write the off-diagonal row sum up to $n_x$ instead of $n_x(d+1)$ and
     the inner sum up to $n_x$ instead of $d$, line 750 bounds $|1 - (\tilde{x}_{mp} - \tilde{x}_{ip})^2| \leq 1$
     by appealing to $\tilde{\mathsf{K}}_\nabla$ being a correlation matrix, and line 765 reduces `Prop_urb` to
     showing $(n_x - 1) g_1(\nu, \alpha; d) < u_{\mathrm{G}}(n_x, d)$ for $d \in \mathbb{Z}^+$, while Lemmas
     `\label{Lem_g2_geq_g1}` (lines 799, 823) and `\label{Lem_ub_h2}` (line 878) evaluate $h_2(\nu; d)$ at
     $\nu = 0$ (and $d \in \mathbb{Z}^+$ in `Lem_ub_h2`) where $4 \nu^2 (d - 1)$ appears in the denominator.
- **Note**:
  1. When $n_x = 1 \in \mathbb{Z}^+$, the factor $n_x - 1$ equals $0$: every off-diagonal gradient row sum of
     $\tilde{\mathsf{K}}_\nabla$ vanishes (all entries at $i = m$ with $j \neq p$ are $0$), so both sides of
     `Prop_urb`, `Lem_g3_geq_g2`, and `Lem_g4_geq_g2` equal $0$, and both sides of `Lem_trend_etaKgtil`
     equal $1 / (\kappa_{\max} - 1)$. Thus strict $<$ holds iff $n_x \geq 2$, while $\leq$ holds for all $n_x \geq 1$.
  2. In Appendix A.1, the correlation-matrix bound gives $|(1 - \nu^2) e^{-\|\tilde{\mathbf{r}}\|_2^2 / 2}| \leq 1$
     rather than $|1 - \nu^2| \leq 1$ when $\nu > \sqrt{2}$, and for $d = 1$ Lemma `Lem_g1_max_d1` gives equality
     $\max g_1 = u_{\mathrm{G}} / (n_x - 1)$ rather than strict inequality; nevertheless, the actual summand
     $(\nu + |1 - \nu^2| + \nu \sum_{j \neq p} w_j) e^{-\|\mathbf{w}\|_2^2 / 2}$ is **strictly** smaller than
     $u_{\mathrm{G}}(2, d)$ for every $d \geq 1$ and $\mathbf{w} \geq 0$ (at $d = 1$, $|1 - \nu^2| < 1$ on
     $(0, \sqrt{2})$ and $\sqrt{2} \neq \nu^*_{d=1}$), so `Prop_urb` itself holds with strict $<$ for all
     $n_x \geq 2$ and $d \geq 1$. Likewise, $h_2(\nu; d)$ is defined for $d \geq 2$ and $\nu > 0$, with
     $h_2(\nu; d) < 0$ on $(0, \infty)$ and $\lim_{\nu \to 0^+} h_2(\nu; d) = 0$.
- **Lean counterexample witness**:
  `Papers.arxiv_2307_05855.errata_nx_one_strict_ineq_counterexample` (`ConditioningAndCholesky.lean`)
  proves that at $n_x = 1, d = 1$, neither the strict inequality of `Prop_urb` nor the strict inequality of
  `Lem_trend_etaKgtil` holds, nor does strict inequality hold at $n_x = 1$ in `Lem_g3_geq_g2`/`Lem_g4_geq_g2`
  or at $\nu^*_{d=1}$ in $g_1(\nu, 0; 1) < u_{\mathrm{G}}(2, 1)$.
- **Amended statements**:
  - `Papers.arxiv_2307_05855.precondGradKernelMatrix_offDiagRowSum_inr_lt` ($n_x \geq 2, d \geq 1$, strict $<$) and
    `Papers.arxiv_2307_05855.precondGradKernelMatrix_offDiagRowSum_inr_le` ($n_x \geq 1, d \geq 1$, non-strict $\leq$)
    in `ConditioningAndCholesky.lean`, powered by `Papers.arxiv_2307_05855.grad_row_term_lt_uGFactor`
    (`AppendixBounds.lean`) covering both $\nu \leq \sqrt{2}$ and $\nu > \sqrt{2}$ for all $d \geq 1$.
  - `Papers.arxiv_2307_05855.etaKgtil_lt_sqrt_bound` ($n_x \geq 2, d \geq 1$, strict $<$) and
    `Papers.arxiv_2307_05855.etaKgtil_le_sqrt_bound` ($n_x \geq 1, d \geq 1$, non-strict $\leq$) in
    `AppendixBounds.lean`.
  - `Papers.arxiv_2307_05855.h2_neg_of_pos`, `Papers.arxiv_2307_05855.strictAntiOn_h2`, and
    `Papers.arxiv_2307_05855.tendsto_h2_zero` ($d \geq 2, \nu > 0$) in `RowSumOptimization.lean`.

## Source & Attribution

- **Title**: *A Solution to the Ill-Conditioning of Gradient-Enhanced Covariance Matrices for Gaussian Processes*
- **Authors**: André L. Marchildon and David W. Zingg (University of Toronto Institute for Aerospace Studies)
- **Copyright**: Copyright © 2023 André L. Marchildon and David W. Zingg, retained under the Creative Commons Attribution 4.0 International license.
- **Source**: [https://arxiv.org/abs/2307.05855](https://arxiv.org/abs/2307.05855) (`arXiv:2307.05855v1`, `math.OC`, 11 July 2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (full legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source work is provided "as-is" without warranties or representations of any kind, as set forth in Section 5 of `CC BY 4.0` ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: `Papers/arxiv_2307_05855/`, the Lean 4 modules in `Papers/arxiv_2307_05855/`, and `README.md` constitute an AI-generated formalization adapted from `arXiv:2307.05855v1`, translating the paper's definitions, propositions, lemmas, algorithms, and proofs into Lean 4. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All mathematical definitions, propositions, lemmas, matrix-conditioning bounds, and Cholesky factorization
identities in Sections 2–5, Sections 6.1–6.2, and Appendix A of `arXiv:2307.05855v1` are proved under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external
megatheorems.

- **Formalized in full**:
  - Real correlation matrices (`IsCorrelationMatrix`, Definition 1) and equivalence with `Matrix.PosSemidef ∧ Matrix.IsStandardized` (`Matrix.elliptope`), together with spectral, Gershgorin, and trace `ℓ₂` condition-number bounds (`Matrix.l2CondNumber`).
  - Anisotropic Gaussian kernel $k(\mathbf{x}, \mathbf{y}; \boldsymbol{\gamma})$ and exact analytic verification (`HasDerivAt`) of its first partials, mixed second partials, and dimensionless-coordinate chain rule (`Eq_grad_xtil`, Sections 2.1–2.2 & 3).
  - Symmetric positive semidefiniteness of the gradient-free Gaussian kernel matrix $\mathsf{K}$, the gradient-enhanced kernel matrix $\mathsf{K}_\nabla$, and the diagonally preconditioned matrix $\tilde{\mathsf{K}}_\nabla = \mathsf{P}^{-1} \mathsf{K}_\nabla \mathsf{P}^{-1}$ via multidimensional real Hermite-monomial series expansions, proving $\mathsf{K}$ and $\tilde{\mathsf{K}}_\nabla$ are correlation matrices for all evaluation sets $\mathsf{X}$ and all $\boldsymbol{\gamma}$ while $\mathsf{K}_\nabla$ is a correlation matrix (for $n_x \geq 1, \boldsymbol{\gamma} > 0$) iff $\boldsymbol{\gamma} = \mathbf{1}_d$ (Sections 2–3).
  - Trace-based nuggets $\eta_{\mathsf{K}}$, $\eta_{\mathsf{K}_\nabla}(\boldsymbol{\gamma})$, and $\eta_{\tilde{\mathsf{K}}_\nabla}^{\mathrm{tr}} = n_x(d + 1)/(\kappa_{\max} - 1)$, unconditional feasibility of the baseline constrained problem (both $\boldsymbol{\gamma} = \mathbf{0}$ and $\exists \boldsymbol{\gamma} > \mathbf{0}$), and isotropic rescaling distance/gradient-scaling formulas (`v_{min,set}`, `η_{K_∇}`, Sections 4.1–4.2).
  - Propositions 1 and 2 (`Prop_ura`, `Prop_urb`), all six Appendix A lemmas (`Lem_g1_max_d1`, `Lem_g2_geq_g1`, `Lem_ub_h1`, `Lem_ub_h2`, `Lem_g3_geq_g2`, `Lem_g4_geq_g2`), the Gershgorin eigenvalue bound $\lambda_{\max}(\tilde{\mathsf{K}}_\nabla) \leq 1 + u_{\mathrm{G}}(n_x, d)$, the uniform condition-number guarantee $\kappa_2(\tilde{\Sigma}_\nabla(\mathsf{X}; \boldsymbol{\gamma}, \eta_{\tilde{\mathsf{K}}_\nabla})) \leq \kappa_{\max}$ for all $\mathsf{X}$ and $\boldsymbol{\gamma}$, and Lemma 1 (`Lem_trend_etaKgtil`) proving $\eta_{\tilde{\mathsf{K}}_\nabla}(n_x, d) = \mathcal{O}(n_x \sqrt{d})$ (Section 4.3 & Appendix A).
  - Algorithm 1 (`Alg_Stable_Cho`): positive definiteness of $\tilde{\mathsf{K}}_\nabla + \eta \mathsf{I}$, lower-triangular positive-diagonal Cholesky factorizations $\tilde{\mathsf{L}} \tilde{\mathsf{L}}^\top = \tilde{\mathsf{K}}_\nabla + \eta \mathsf{I}$ and $\mathsf{L} = \mathsf{P} \tilde{\mathsf{L}}$, and the exact factorization and inverse identities $\mathsf{L} \mathsf{L}^\top = \mathsf{K}_\nabla + \eta \mathsf{P} \mathsf{P}$ and $(\mathsf{L} \mathsf{L}^\top)^{-1} = \mathsf{P}^{-1} (\tilde{\mathsf{K}}_\nabla + \eta \mathsf{I})^{-1} \mathsf{P}^{-1}$ (Section 5).
  - Posterior GP mean $\mu_f(\mathbf{x})$ and variance $\sigma_f^2(\mathbf{x})$, exact zero-nugget function and gradient interpolation at all training points, nonnegativity of regularized posterior variance, equivalence of covariance and factored marginal likelihoods, closed-form MLE $\beta^*$ and $\sigma_K^{2*}$ with joint global log-likelihood optimality, Matérn $5/2$ (bridged to `Real.maternProfile (5/2)`) and rational quadratic (bridged to `gammaMeasure` MGF) kernels with analytic derivatives, Gaussian/Gamma scale-mixture positivity, and $O(n_x d)$ conditioning bounds, Rosenbrock objective with unique minimizer `(1, …, 1)`, upper-confidence acquisition function, and quantitative verification of the 10-point benchmark dataset $\mathsf{X}$ (`v_min = √2 / 500`, `etaKgtil 10 2 (10¹⁰) ≈ 1.5 × 10⁻⁹`) (Sections 2.3 & 6.1–6.3).
- **Outside formal scope**:
  - Empirical floating-point condition-number heatmaps and SciPy SLSQP trust-region Bayesian-optimization convergence trajectories in Sections 6.1–6.3 (reproduced numerically via `GpGradPy`).

See `## Formalization Notes` for four minor statement/formula discrepancies in `arXiv:2307.05855v1`
together with their compiling Lean counterexample witnesses and amended theorems.

## Module Structure & Source Mapping

All declarations below reside in namespace `Papers.arxiv_2307_05855`.

| Module | Paper Sections | Key Declarations |
|:--- |:--- |:--- |
| [`SpectralConditioning.lean`](Papers/arxiv_2307_05855/SpectralConditioning.lean) | Sec. 2.1, Sec. 4.1, Sec. 4.3, Sec. 6.2 | `IsCorrelationMatrix`, `isCorrelationMatrix_iff_mem_elliptope`, `l2_opNorm_le_of_gershgorin_psd`, `l2CondNumber_add_smul_one_eq_maxEigenvalue_div_minEigenvalue`, `l2CondNumber_add_smul_one_le_opNorm`, `l2CondNumber_sq_smul_add_smul_one_le_trace`, `l2CondNumber_correlationMatrix_le` |
| [`KernelDefs.lean`](Papers/arxiv_2307_05855/KernelDefs.lean) | Sec. 2.1–2.2, Sec. 3 | `gaussianKernel`, `gaussianKernel_hasDerivAt_left`, `gaussianKernel_hasDerivAt_right`, `gaussianKernelDerivLeft_hasDerivAt_right`, `gaussianKernel_hasDerivAt_scaled`, `GradIdx`, `coordDiffMatrix`, `gradKernelMatrix`, `precondMatrix`, `precondGradKernelMatrix`, `precond_conj_gradKernelMatrix`, `gradCovMatrix_precond_identity` |
| [`KernelPositivity.lean`](Papers/arxiv_2307_05855/KernelPositivity.lean) | Sec. 2.1–2.2, Sec. 3, Sec. 4.1 | `posSemidef_precondGradKernelMatrix`, `posSemidef_gradKernelMatrix`, `posSemidef_gaussianKernelMatrix`, `isCorrelationMatrix_precondGradKernelMatrix`, `isCorrelationMatrix_gradKernelMatrix_iff`, `etaK`, `etaKgTrace`, `etaKgtilTrace`, `l2CondNumber_regCovMatrix_le`, `l2CondNumber_gradCovMatrix_le`, `l2CondNumber_precondGradCovMatrix_le_of_trace` |
| [`RowSumOptimization.lean`](Papers/arxiv_2307_05855/RowSumOptimization.lean) | Sec. 4.3, Appendix A.1 | `uGFactor`, `uG`, `etaKgtil`, `one_add_sum_mul_exp_le_uGFactor`, `one_add_sum_mul_exp_eq_uGFactor_at_opt`, `g1_d1_le_uGFactor`, `g1_le_g2`, `sqrt_h1_le_h3`, `continuous_h3`, `h2_neg_of_pos`, `strictAntiOn_h2`, `tendsto_h2_zero` |
| [`AppendixBounds.lean`](Papers/arxiv_2307_05855/AppendixBounds.lean) | Sec. 4.3, Appendix A.1–A.2 | `g2_lt_uGFactor_of_Ioc`, `mul_g2_lt_uG_of_Ioc`, `g2_lt_uGFactor_of_ge_one`, `mul_g2_lt_uG_of_ge_one`, `exists_urb_max_le_g1`, `grad_row_term_lt_uGFactor`, `strictAntiOn_uGExponent`, `etaKgtil_lt_sqrt_bound`, `etaKgtil_le_sqrt_bound` |
| [`ConditioningAndCholesky.lean`](Papers/arxiv_2307_05855/ConditioningAndCholesky.lean) | Sec. 4.3, Sec. 5 | `offDiagRowSum_precondGradKernelMatrix_inl`, `offDiagRowSum_precondGradKernelMatrix_inr`, `precondGradKernelMatrix_offDiagRowSum_inl_le`, `precondGradKernelMatrix_offDiagRowSum_inr_lt`, `l2_opNorm_precondGradKernelMatrix_le`, `l2CondNumber_precondGradCovMatrix_le`, `precondCholeskyFactor_spec`, `gradCholeskyFactor_triangular_and_diag_pos`, `gradCholeskyFactor_mul_transpose`, `gradCholeskyFactor_inv_mul_transpose`, `intended_domain_joint_witness` |
| [`GPInference.lean`](Papers/arxiv_2307_05855/GPInference.lean) | Sec. 2.3, Sec. 4.1–4.2, Sec. 6.3 | `gpMean`, `gpVariance`, `gpMean_eval_at_sample`, `gpMean_hasDerivAt_at_sample`, `gpVariance_nonneg`, `gpMarginalLikelihoodCov_eq`, `gpOptBeta_minimizes_quadratic`, `log_gpMarginalLikelihood_at_opt_eq`, `log_gpMarginalLikelihood_le_at_opt`, `surrogateTestFunc1D`, `gpUpperConfidence`, `l2_opNorm_gradKernelMatrix_le_of_abs_le_one`, `baseline_feasible_of_small_gamma`, `exists_pos_gamma_baseline_feasible`, `rescaleMinDist`, `rescaleNugget`, `rescale_minDist_achieved`, `hasDerivAt_rescaled_input` |
| [`RadialKernelMixtures.lean`](Papers/arxiv_2307_05855/RadialKernelMixtures.lean) | Sec. 6.2 | `radialGradMatrix`, `isSymm_radialGradMatrix`, `precond_conj_radialGradMatrix`, `precondMatrix_eq_sqrt_diag_of`, `posSemidef_radialGradMatrix_of_mixture`, `l2CondNumber_gradIdx_correlationMatrix_le` |
| [`Matern52Kernel.lean`](Papers/arxiv_2307_05855/Matern52Kernel.lean) | Sec. 6.2 | `matern52Kernel`, `matern52Kernel_eq_maternProfile`, `matern52Kernel_hasDerivAt_left`, `matern52Kernel_hasDerivAt_right`, `matern52KernelDerivLeft_hasDerivAt_right`, `posSemidef_matern52GradKernelMatrix`, `isCorrelationMatrix_matern52PrecondGradKernelMatrix`, `l2CondNumber_matern52PrecondGradCovMatrix_le` |
| [`RationalQuadraticAndBenchmarks.lean`](Papers/arxiv_2307_05855/RationalQuadraticAndBenchmarks.lean) | Sec. 6.1–6.2 | `rationalQuadraticKernel`, `rationalQuadraticKernel_eq_mgf_gammaMeasure`, `rationalQuadraticKernel_hasDerivAt_left`, `posSemidef_rationalQuadraticGradKernelMatrix`, `l2CondNumber_rationalQuadraticPrecondGradCovMatrix_le`, `rosenbrock`, `rosenbrock_eq_zero_iff`, `paperDatasetX`, `paperDatasetX_minPairwiseDist`, `etaKgtil_paperDataset_bounds` |
| [`Papers/arxiv_2307_05855/`](Papers/arxiv_2307_05855/) | Umbrella | Re-exports all ten modules above |
