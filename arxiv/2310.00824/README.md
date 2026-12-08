# Formalization of `arxiv-2310.00824`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source: Dianming Hou, Lili Ju, and Zhonghua Qiao, *Energy-Dissipative Spectral Renormalization
Exponential Integrator Method for Gradient Flow Problems*, `arXiv:2310.00824`, DOI:
`https://doi.org/10.1137/23m158190x`, *SIAM Journal on Scientific Computing* (2024)
(`ETD-TDSR.tex`).

For each compiled statement discrepancy below, we record the exact location in `ETD-TDSR.tex`, the
mathematical mechanism, a compiling counterexample under the paper's standing assumptions, and the
sharp amended formulation formalized in `Papers/arxiv_2310_00824/`.

---

### 1. Scalar Gauge Non-Uniqueness of the Unenforced ($\theta = 0$) Continuous TDSR System

1. **Compiled location**: `ETD-TDSR.tex` (`arXiv:2310.00824`),
   Section 2.1, `\eqref{prob1}` (lines 132–139). After introducing the coupled PDE–ODE system
   $$\begin{cases}
   \dfrac{\partial (R\psi)}{\partial t} = \varepsilon^2 \Delta (R\psi) - f(R\psi), &
     (\mathbf{x}, t) \in \Omega \times (0, T], \\[4pt]
   \dfrac{\mathrm{d} E[R\psi]}{\mathrm{d} t} = -\|\mu(R\psi)\|^2, & t \in (0, T],
   \end{cases}$$
   with initial data $R(0) = R_0$ and $\psi(\mathbf{x}, 0) = \phi_0(\mathbf{x}) / R_0$, line 139
   states:
   > *"It is easy to see that if $R_0 = 1$, then the coupled system \eqref{prob1} has a unique
   > solution of $R(t) \equiv 1$ and $\psi(\mathbf{x}, t) = \phi(\mathbf{x}, t)$, where
   > $\phi(\mathbf{x}, t)$ is the solution of the $L^2$ gradient flow equation \eqref{prob}."*

2. **Mathematical analysis**: Both equations in `\eqref{prob1}` depend on the pair $(R, \psi)$
   solely through the product $\phi(t) := R(t)\psi(t)$. Whenever $\phi$ solves the $L^2$ gradient
   flow `\eqref{prob}`, the energy equation in `\eqref{prob1}` holds automatically, leaving a
   continuous one-parameter scalar gauge freedom: for every differentiable nowhere-vanishing scalar
   profile $R : \mathbb{R} \to \mathbb{R}$ with $R(0) = 1$, the pair $(R(t), R(t)^{-1}\phi(t))$
   satisfies both equations of `\eqref{prob1}` and the initial condition $(1, \phi_0)$. For
   instance, on $[0, 2\pi]^2$ with $\varepsilon = 1$, $F(u) = u^2 / 2$, $f(u) = u$, and
   $\phi(x, y, t) = 2 e^{-2t} \cos x$, both $(1, \phi)$ and $(e^t, e^{-t}\phi)$ solve `\eqref{prob1}`
   with initial data $(1, \phi_0)$ while $R_2(1/2) = e^{1/2} \ne 1$ and
   $\psi_2(1/2) \ne \psi_1(1/2)$. (At lines 264–279, the authors introduce the enforcing term
   $\theta \frac{\mathrm{d}(R^2)}{\mathrm{d}t}$ in `\eqref{prob12}` precisely to fix $R(t)$ near
   $1$.)

3. **Compiling Lean counterexamples**:
   - `Papers.arxiv_2310_00824.isContinuousTDSRSolution_zero_gauge`
     (`Papers/arxiv_2310_00824/ContinuousTDSR.lean`): general multiplicative scalar gauge invariance
     at $\theta = 0$ for arbitrary nowhere-vanishing scalar profiles $R$ with $R(0) = 1$.
   - `Papers.arxiv_2310_00824.erratum1_theta_zero_nonuniqueness_counterexample`
     (`Papers/arxiv_2310_00824/ContinuousTDSR.lean`): constructs $(R_1, \psi_1) = (1, \phi)$ and
     $(R_2, \psi_2) = (e^t, e^{-t}\phi)$ on `UnitAddTorus.PeriodicSobolev 2 (2 * Real.pi) 2`,
     verifies both satisfy `IsContinuousTDSRSolution` at $\theta = 0$ together with the $L^2$
     Allen–Cahn PDE and `ginzburgLandauEnergy` dissipation law on $(0, 1)$, and proves
     `R₂ (1 / 2) ≠ R₁ (1 / 2) ∧ ψ₂ (1 / 2) ≠ ψ₁ (1 / 2)`.

4. **Amended theorems**:
   - `Papers.arxiv_2310_00824.hasDerivAt_sq_factor_zero_of_hasVariationalGradOn`,
     `Papers.arxiv_2310_00824.factor_eq_of_hasVariationalGradOn`, and
     `Papers.arxiv_2310_00824.tdsr_unique_of_hasFDerivAt_and_oneSidedLipschitz`
     (`Papers/arxiv_2310_00824/ContinuousTDSR.lean`): for the $\theta$-enforced system
     `\eqref{prob12}` / `\eqref{prob22}` with **$\theta \ne 0$** (in particular $\theta > 0$),
     subtracting the intrinsic variational energy law of $R\psi$ forces
     $\frac{\mathrm{d}}{\mathrm{d}t}(R(t)^2) = 0$, hence $R(t) = 1$ and $\psi(t) = \phi(t)$
     uniquely on $[0, T]$.
   - `Papers.arxiv_2310_00824.allenCahn_tdsr_unique_of_theta_pos`
     (`Papers/arxiv_2310_00824/ContinuousTDSR.lean`),
     `Papers.arxiv_2310_00824.mbeSlope_tdsr_unique_of_theta_ne_zero`, and
     `Papers.arxiv_2310_00824.mbeNoSlope_tdsr_unique_of_theta_ne_zero`
     (`Papers/arxiv_2310_00824/MBEScheme.lean`): concrete instantiations for periodic Allen–Cahn and
     MBE gradient flows.

---

### 2. Sign of $\beta^{2, 1}$ and Active Clamping at $r = 2$

1. **Compiled location**: `ETD-TDSR.tex` (`arXiv:2310.00824`),
   Section 2.1, lines 246–247 (following `\eqref{full-ds2}`). After defining the $(r + 1)$-point
   Adams–Moulton quadrature weights $\beta^{r, j}$ (lines 221–228) and clamping
   $\max\{\mathcal{I}^{\mu, r}_{2, n+1}, 0\}$ in `\eqref{full-ds2}`, lines 246–247 state:
   > *"Furthermore, when $r=1$ and $2$, it is easy to verify that $\beta^{r,j}>0$ for
   > $j=-1,\cdots,r-1$ and thus $\max\{\mathcal{I}^{\mu,r}_{2,n+1},0\}=\mathcal{I}^{\mu,r}_{2,n+1}$."*

2. **Mathematical analysis**: For $r = 0$ ($\beta^{0, -1} = \Delta t_{n+1} > 0$) and $r = 1$
   ($\beta^{1, -1} = \beta^{1, 0} = \frac{1}{2}\Delta t_{n+1} > 0$), all scalar Adams–Moulton
   weights are indeed strictly positive (corresponding to 1st- and 2nd-order schemes). At
   **$r = 2$** (the 3rd-order 3-point Adams–Moulton stencil at $t_{n+1}, t_n, t_{n-1}$ with step
   ratio $\gamma_{n+1} = \Delta t_{n+1} / \Delta t_n > 0$), line 226 gives the tail weight
   $$\beta^{2, 1} = -\frac{\gamma_{n+1}^2 \Delta t_{n+1}}{6(1 + \gamma_{n+1})} < 0$$
   for all $\Delta t_n, \Delta t_{n+1} > 0$. Moreover, along the smooth 2D periodic Allen–Cahn
   trajectory $\phi(x, y, t) = 2 e^{-2t} \cos x$ on $[0, 2\pi]^2$ ($\varepsilon = 1$,
   $F(u) = u^2/2$, $f(u) = u$) with uniform steps $\Delta t_0 = \Delta t_1 = 1$ at $t_1 = 1$,
   $\|\mu(\phi(t))\|_{L^2}^2 = 4 e^{-4t} \|\phi_0\|_{L^2}^2$ yields
   $$\mathcal{I}^{\mu, 2}_{2, 2}
     = \frac{\|\phi_0\|_{L^2}^2}{3}\bigl(5 e^{-8} + 8 e^{-4} - 1\bigr) < 0,$$
   so $\max\{\mathcal{I}^{\mu, 2}_{2, 2}, 0\} = 0 \ne \mathcal{I}^{\mu, 2}_{2, 2}$, showing that
   the $\max\{\cdot, 0\}$ guard in `\eqref{full-ds2}` and `\eqref{full-ds-enf2}` is genuinely
   active at $r = 2$.

3. **Compiling Lean counterexamples**:
   - `NumericalAnalysis.lagrangeQuadWeight_etdAMNodes2_two_neg`
     (`PaperLib/NumericalAnalysis/TimeIntegration/ExponentialIntegrator/AdamsMoulton.lean`):
     proves $\beta^{2, 1} < 0$ for all $\Delta t_0, \Delta t_1 > 0$.
   - `Papers.arxiv_2310_00824.erratum2_r2_beta_neg_and_clamping_counterexample`
     (`Papers/arxiv_2310_00824/PeriodicDuhamel.lean`): proves universal negativity of
     `lagrangeQuadWeight tₙ (tₙ + τ₁) (etdAMNodes2 tₙ τ₀ τ₁) 2` for all $\tau_0, \tau_1 > 0$ and
     proves `etdScalarQuad 1 2 (etdAMNodes2 1 1 1) d < 0` and
     `max (etdScalarQuad 1 2 (etdAMNodes2 1 1 1) d) 0 ≠ etdScalarQuad 1 2 (etdAMNodes2 1 1 1) d`
     along `allenCahnTrajectory`.

4. **Amended theorems**:
   - `Papers.arxiv_2310_00824.etdScalarQuad_etdAMNodes0_nonneg_and_max` and
     `Papers.arxiv_2310_00824.etdScalarQuad_etdAMNodes1_nonneg_and_max`
     (`Papers/arxiv_2310_00824/PeriodicDuhamel.lean`): prove strict weight positivity and
     $\max\{\mathcal{I}^{\mu, r}_{2, n+1}, 0\} = \mathcal{I}^{\mu, r}_{2, n+1}$ for $r = 0$ and
     $r = 1$ whenever nodal dissipation values are nonnegative.
   - `Papers.arxiv_2310_00824.abs_max_etdScalarQuad_sub_integral_le` (`PeriodicDuhamel.lean`) and
     `Papers.arxiv_2310_00824.modifiedTDSREnergy_le_of_isPeriodicTDSRETDStep`
     (`PeriodicScheme.lean`): retain $\max\{\cdot, 0\}$ for all $r \in \mathbb{N}$ (including
     $r = 2$), preserving both unconditional modified energy dissipation and $(r + 1)$-th order
     local consistency via $|a^+ - b| \le |a - b|$ for $b \ge 0$.

---

### 3. Constant-Mode Stiffness $S_{0, 0} = \lambda_0 = 0$ and $M$-Orthonormal Congruence in Shen's Neumann Basis

1. **Compiled location**: `ETD-TDSR.tex` (`arXiv:2310.00824`),
   Section 2.2, lines 364–379 (`\eqref{EG}`, `\eqref{222111}`). For Jie Shen's homogeneous-Neumann
   Legendre basis $h_k(x) = L_k(2x/L - 1) - \frac{k(k+1)}{(k+2)(k+3)} L_{k+2}(2x/L - 1)$
   ($0 \le k \le N - 2$) with mass matrix $M_{k, l} = (h_l, h_k)$ and stiffness matrix
   $S_{k, l} = (h_l', h_k')$:
   - Line 365 states *"the stiffness matrix $S$ is diagonal with positive elements"*, and line 374
     writes *"diagonal elements are $\{\lambda_k > 0\}_{k=0}^{N-2}$"*.
   - Lines 374–379 state that $P$ is an orthonormal eigenvector matrix of $M^{-1} S$ satisfying
     $P^T M^{-1} S P = \Lambda$ (`\eqref{EG}`) and define $\overline{\Psi}(t) = P^T \widehat{\Psi}(t) P$
     alongside $\widehat{\Psi} = P \overline{\Psi} P^T$ (line 406).

2. **Mathematical analysis**:
   - **Zero constant mode ($k = 0$)**: Since $h_0(x) = L_0(2x/L - 1) = 1$, $h_0' \equiv 0$, giving
     $S_{0, 0} = 0$ and $\lambda_0 = 0$ (which is in fact what yields the discrete mass conservation
     stated at line 438), while $S_{k, k} > 0$ and $\lambda_k > 0$ hold for $k \ge 1$.
   - **Non-symmetry of $M^{-1} S$ for $N \ge 5$ ($m + 1 \ge 4$)**: Although $M$ is symmetric
     positive definite and pentadiagonal and $S$ is diagonal, at modal size $m + 1 = 4$ ($N = 5$)
     they do not commute: $M_{1, 3} = -L / 42 \ne 0$ whereas
     $S_{1, 1} = 10 / (3 L) \ne 72 / (5 L) = S_{3, 3}$, so $(M S)_{1, 3} \ne (S M)_{1, 3}$ and
     $M^{-1} S \ne (M^{-1} S)^T$. Because any matrix satisfying $P^T A P = \Lambda$ with
     $P^T P = I$ satisfies $A = P \Lambda P^T = A^T$, no Euclidean-orthogonal matrix $P$ can
     diagonalize $M^{-1} S$ by congruence for $N \ge 5$.

3. **Compiling Lean counterexamples**:
   - `Approximation.shenNeumannMass_mul_stiff_ne_stiff_mul_mass`,
     `Approximation.not_isSymm_inv_shenNeumannMass_mul_stiff`, and
     `Approximation.not_exists_orthogonal_diag_inv_shenNeumannMass_mul_stiff`
     (`PaperLib/NumericalAnalysis/Approximation/ShenLegendre.lean`).
   - `Papers.arxiv_2310_00824.erratum3_shen_neumann_spectral_counterexample` and
     `Papers.arxiv_2310_00824.erratum3_neumannEigenMatrix1D_not_orthogonal`
     (`Papers/arxiv_2310_00824/NeumannGalerkin.lean`): for every $L > 0$ at $m + 1 = 4$ ($N = 5$),
     prove `neumannStiff1D L 3 0 0 = 0`, `neumannEigenvalues1D L 3 0 = 0`,
     `¬ ((neumannMass1D L 3)⁻¹ * neumannStiff1D L 3).IsSymm`, and non-existence of `(P, eig)` with
     `Pᵀ * P = 1` and `Pᵀ * (M⁻¹ * S) * P = Matrix.diagonal eig`.

4. **Amended theorems**:
   - `Papers.arxiv_2310_00824.transpose_neumannEigenMatrix1D_mul_mass_mul`,
     `Papers.arxiv_2310_00824.transpose_neumannEigenMatrix1D_mul_stiff_mul`, and
     `Papers.arxiv_2310_00824.inv_neumannMass1D_mul_stiff_eq` (`NeumannGalerkin.lean`): construct
     the $M$-orthonormal generalized eigenmatrix $P$ satisfying $P^T M P = I$ and
     $P^T S P = \Lambda$ ($\lambda_0 = 0$, $\lambda_k > 0$ for $k \ge 1$), so
     $M^{-1} S = P \Lambda P^T M$ and $P^{-1} (M^{-1} S) P = \Lambda$.
   - `Papers.arxiv_2310_00824.isNeumannCHWeakSemidiscrete_iff_modal`,
     `Papers.arxiv_2310_00824.duhamel_of_isNeumannCHWeakSemidiscrete`,
     `Papers.arxiv_2310_00824.neumannModifiedEnergy_le_of_step`, and
     `Papers.arxiv_2310_00824.neumann_integral_eq_initial_of_steps` (`NeumannScheme.lean`): pair
     physical reconstruction $\widehat{\Psi} = P \overline{\Psi} P^T$ (`neumannModalToPhys`) with
     the dual $M$-orthonormal modal map $\overline{\Psi} = P^T M \widehat{\Psi} M P$
     (`neumannPhysToModal`) and load transform $H = (M P)^{-1} \widehat{\mathcal{N}} (M P)^{-T}$ to
     prove exact equivalence between the weak Galerkin problem `\eqref{sem-lp}`, the matrix ODE
     `\eqref{sem-lp1}`, and the decoupled modal ODEs `\eqref{eq3-1}`, together with unconditional
     modified energy dissipation and multi-step mass conservation.

---

### 4. $L^2$ vs. $H^{-1}$ Dissipation Quadrature Norm in the Discrete PFC Scheme

1. **Compiled location**: `ETD-TDSR.tex` (`arXiv:2310.00824`),
   Section 3.2, line 566 (following `\eqref{full-ds-pfc2}`). For the conserved $H^{-1}$ Phase-Field
   Crystal (PFC) gradient flow `\eqref{PFC}`–`\eqref{PFC1}`, the continuous modified energy law
   (`\eqref{PFC1}`, line 544) is
   $$\frac{\mathrm{d}}{\mathrm{d} t}\bigl(E_p[R\psi] + \theta R^2\bigr)
     = -\bigl\|\nabla \mu_p(R\psi)\bigr\|^2, \qquad
     \mu_p(\phi) = (\Delta + \sigma)^2 \phi + \phi^3 - \delta \phi.$$
   When discretizing `\eqref{PFC1}` in `\eqref{full-ds-pfc2}` (line 556), line 566 defines the
   quadrature term as
   $$\mathcal{I}^{\mu_M, r}_{2, n+1} := \sum_{j = -1}^{r - 1} \beta^{(r, j)}
     \bigl\|\mu_p(R^{n - j}\psi_N^{n - j})\bigr\|^2,$$
   retaining the MBE superscript $\mu_M$ and $L^2$ norm $\|\mu_p\|^2$ from line 509 rather than the
   $H^{-1}$ Dirichlet seminorm $\|\nabla \mu_p\|^2$.

2. **Mathematical analysis**: On $[0, L]^d$ with periodic boundary conditions, every spatially
   constant state $\phi \equiv c \in \mathbb{R}$ satisfies $\nabla c = 0$,
   $(\Delta + \sigma)^2 c = \sigma^2 c$, and
   $$\mu_p(c) = c(\sigma^2 - \delta + c^2), \qquad \nabla \mu_p(c) = 0, \qquad
     \Delta \mu_p(c) = 0.$$
   Hence $(R(t), \psi(\cdot, t)) \equiv (1, c)$ is an exact stationary equilibrium of both
   `\eqref{PFC}` and `\eqref{PFC1}`. Under the standing PFC assumption $0 < \delta < \sigma^2$
   (line 528), any nonzero constant $c \ne 0$ has $\sigma^2 - \delta + c^2 > 0$, so
   $\|\mu_p(c)\|_{L^2([0, L]^d)}^2 = L^d c^2 (\sigma^2 - \delta + c^2)^2 > 0$. Since
   $\sum_j \beta^{(r, j)} = \Delta t_{n+1} > 0$, the line-566 quadrature evaluates on $(1, c)$ to
   $\Delta t_{n+1} L^d c^2 (\sigma^2 - \delta + c^2)^2 > 0$ rather than $0$, violating stationary
   equilibrium preservation and $(r + 1)$-th order consistency; moreover, at
   $\theta = 0, N = 0, r = 0$, the mode-$0$ equation forces $R^{n+1}\psi_0^{n+1} \equiv c$, leaving
   no solution $(R^{n+1}, \psi_0^{n+1})$ to `\eqref{full-ds-pfc}`.

3. **Compiling Lean counterexamples**:
   - `Papers.arxiv_2310_00824.erratum4_pfc_l2_dissipation_stationary_counterexample`
     (`Papers/arxiv_2310_00824/PFCScheme.lean`): for any $d \le 3$, $L > 0$, $N, r \in \mathbb{N}$,
     $\delta < \sigma^2$, $\tau_1 > 0$, $c \ne 0$, and injective quadrature nodes, proves that
     $(1, c)$ solves the repaired scheme `IsPFCTDSRETDStep`, evaluates the line-566 $L^2$
     quadrature to $\tau_1 L^d (c(\sigma^2 - \delta + c^2))^2 > 0$, and refutes
     `IsPFCTDSRETDStepL2Bug` at $(1, c)$.
   - `Papers.arxiv_2310_00824.erratum4_pfc_l2_dissipation_no_solution`
     (`Papers/arxiv_2310_00824/PFCScheme.lean`): proves non-existence of any step solution
     `(R_next, ψ_next)` to `IsPFCTDSRETDStepL2Bug` from `(1, c)` at $\theta = 0, N = 0, r = 0$
     whenever $\delta < \sigma^2$, $\tau_1 > 0$, and $c \ne 0$.

4. **Amended theorems**:
   - `Papers.arxiv_2310_00824.pfcDiscreteDissipation`,
     `Papers.arxiv_2310_00824.IsPFCTDSRETDStep`,
     `Papers.arxiv_2310_00824.isPFCTDSRETDStep_const_equilibrium`,
     `Papers.arxiv_2310_00824.pfc_modifiedEnergy_le_of_step`,
     `Papers.arxiv_2310_00824.pfc_factor_sq_le_of_steps`, and
     `Papers.arxiv_2310_00824.pfc_integral_eq_initial_of_steps`
     (`Papers/arxiv_2310_00824/PFCScheme.lean`): replacing $\|\mu_p\|^2$ at line 566 with the
     Dirichlet gradient energy $\|\nabla \mu_p\|^2$ (`periodicGradEnergy`) restores exact
     preservation of all spatially constant equilibria, $(r + 1)$-th order consistency with
     `\eqref{PFC1}`, unconditional modified energy dissipation, uniform $(R^n)^2$ bounds, and exact
     multi-step mass conservation.

## Source & Attribution

- **Title**: *Energy-Dissipative Spectral Renormalization Exponential Integrator Method for Gradient Flow Problems*
- **Author(s)**: Dianming Hou, Lili Ju, Zhonghua Qiao
- **Copyright**: Copyright © 2024 Dianming Hou, Lili Ju, Zhonghua Qiao (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.00824 (`arXiv:2310.00824v1`); DOI: https://doi.org/10.1137/23m158190x; *SIAM Journal on Scientific Computing* (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## 1. Scope

All mathematical definitions, PDE variational structures, spatial spectral and Galerkin
discretizations, variable-step Exponential Time Differencing Adams–Moulton (ETD-AM) time
integrators, Picard decoupling iterations, adaptive time-stepping formulas, concrete phase-field
models (Allen–Cahn, periodic and homogeneous-Neumann Cahn–Hilliard, Molecular Beam Epitaxy with and
without slope selection, and Phase-Field Crystal), counterexamples, and amended theorems are
formalized **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero
external megatheorems and zero conditional conjecture hypotheses.

In Section 4 (*Numerical experiments*), the analytical PDE formulations, parameter regimes, and
initial profiles of Examples 4.1–4.3 (`example41AllenCahnInitMode`, `example41NeumannInit`,
`example41NeumannInitShifted` relating $(-1, 1)^2$ to Section 2.2's $(0, 2)^2$ coordinates via
$(x - 1, y - 1)$, `mbeExample42InitMode`, and `pfcExample43InitMode`) as well as the
energy-variation adaptive time-step selector `\eqref{adp}` (`adaptiveTimeStep`) are formalized;
empirical floating-point convergence curves, Picard iteration-count histories, pseudo-random
coarsening snapshots, and 2D/3D iso-surface renders (Figures 1–12) are computational illustrations
rather than deductive theorems.

---

## 2. Module Map

### Shared `PaperLib` Prerequisites

| Module | Mathematical Content |
|:--- |:--- |
| `PaperLib.NumericalAnalysis.TimeIntegration.ExponentialIntegrator.AdamsMoulton` | Rescaled exponential $\varphi$-moments $M_m(\tau, L) = m!\,\tau\,\varphi_{m+1}(\tau L)$, variable-step Lagrange ETD-AM and scalar quadrature weights, closed-form stencils and sign laws for $r = 0, 1, 2$, clamping contraction, and $(r + 1)$-th order Taylor local error bounds. |
| `PaperLib.NumericalAnalysis.Approximation.ShenLegendre` | Jie Shen's compact homogeneous-Neumann Legendre–Galerkin polynomial basis on $[-1, 1]$ and $[0, L]$, polynomial trial-space completeness, closed-form diagonal stiffness and pentadiagonal symmetric positive-definite mass matrices, the $m = 4$ non-commutation and non-symmetry barrier for $M^{-1} S$, and $M$-orthonormal generalized eigenvector & 2D Sylvester diagonalization. |

### Paper Modules (`namespace Papers.arxiv_2310_00824`)

| Module | Paper Sections Covered |
|:--- |:--- |
| `Papers/arxiv_2310_00824/GradientFlow.lean` | Sections 1, 2 & 4.1: Hilbert-space gradient flows, energy dissipation, Grönwall trajectory uniqueness, quartic double-well potential, periodic Ginzburg–Landau energy, chemical potential, linear stabilization splitting, and $L^2$/$H^{-1}$ mobilities. |
| `Papers/arxiv_2310_00824/ContinuousTDSR.lean` | Sections 2.1 & 2.2: continuous TDSR coupled PDE–ODE systems, scalar gauge non-uniqueness counterexample at $\theta = 0$ (Discrepancy 1), callback-free $\theta \ne 0$ Hilbert uniqueness, and concrete 2D periodic Allen–Cahn instantiation. |
| `Papers/arxiv_2310_00824/PeriodicDuhamel.lean` | Sections 2.1, 4.1 & 4.2.1: Fourier hypercube projections, spatially semi-discrete periodic TDSR system `\eqref{sem-d1}`, exact modewise Duhamel representation, ETD-AM quadratures ($r = 0, 1, 2$) with $(r + 1)$-th order consistency bounds, $r = 0, 1$ positivity, $r = 2$ tail-weight negativity / active clamping counterexample (Discrepancy 2), and Example 4.1 periodic Allen–Cahn initial profile. |
| `Papers/arxiv_2310_00824/PeriodicScheme.lean` | Sections 2.1 & 4.2: fully discrete periodic TDSR-ETD schemes ($L^2$ Allen–Cahn and $H^{-1}$ Cahn–Hilliard), modified discrete energy dissipation, boundedness equivalence, $(R^n)^2$ coercivity, discrete mass conservation, Algorithm 1 Picard iteration solvability, and adaptive time-step selector `\eqref{adp}`. |
| `Papers/arxiv_2310_00824/NeumannGalerkin.lean` | Section 2.2: 2D Shen–Legendre homogeneous-Neumann trial fields on $(0, L)^2$, tensor-product Lagrange interpolation, weak-to-matrix Galerkin equivalence, and $N = 5$ non-symmetry / Euclidean non-congruence counterexample for $M^{-1} S$ (Discrepancy 3). |
| `Papers/arxiv_2310_00824/NeumannScheme.lean` | Section 2.2 & Example 4.1: $M$-orthonormal Sylvester modal decoupling equivalence, variation-of-constants Duhamel formula, discrete homogeneous-Neumann Cahn–Hilliard TDSR-ETD scheme (general and quartic double-well), modified energy dissipation, mass conservation, Picard solvability, and Example 4.1 Neumann initial profiles. |
| `Papers/arxiv_2310_00824/MBEEnergy.lean` | Section 3.1: spectral $\partial_{x_j}$, $\nabla$, $\nabla \cdot$, Hessian, and $\Delta^2$ operators, MBE potentials and Fréchet fluxes with and without slope selection, flux monotonicity, and global free-energy coercivity bounds. |
| `Papers/arxiv_2310_00824/MBEVariational.lean` | Section 3.1: concrete parameter-free $H^4_{\mathrm{per}} \to L^2$ MBE nonlinear variational derivatives ($d \le 3$), weak integration-by-parts identities, Fréchet Riesz derivatives of `mbeFreeEnergy`, continuous dissipation laws, and global one-sided monotonicity bounds. |
| `Papers/arxiv_2310_00824/MBEScheme.lean` | Section 3.1 & Example 4.2: callback-free $\theta \ne 0$ continuous MBE TDSR uniqueness, stabilized MBE Fourier symbol and operator splitting, fully discrete MBE TDSR-ETD schemes, modified energy dissipation, mass conservation, Picard solvability, and Example 4.2 initial datum. |
| `Papers/arxiv_2310_00824/PFCEnergy.lean` | Sections 2.1, 3.2, 4.1 & 4.2: $H^1_{\mathrm{per}} \hookrightarrow L^6$ cubic superposition ($d \le 3$), concrete double-well Allen–Cahn and periodic Cahn–Hilliard schemes, shifted $(\Delta + \sigma)$ and $(\Delta + \sigma)^2$ operators, and continuous Swift–Hohenberg / PFC free energy, Fréchet derivative, dissipation, mass conservation, and $\theta \ne 0$ factor conservation. |
| `Papers/arxiv_2310_00824/PFCScheme.lean` | Section 3.2 & Example 4.3: discrete spectral PFC TDSR-ETD scheme, stationary consistency counterexample and $\theta = 0$ step non-existence for the line-566 $L^2$ quadrature formula (Discrepancy 4), repaired $H^{-1}$ Dirichlet-gradient scheme preserving all constant equilibria, energy dissipation, mass conservation, Picard solvability, and Example 4.3 initial datum. |
| `Papers/arxiv_2310_00824/` | Top-level umbrella module re-exporting all 11 paper modules. |

---

## 3. Section-by-Section Source Correspondence

| Source Section & Labels (`ETD-TDSR.tex`) | Key Declarations (`Papers.arxiv_2310_00824`) |
|:--- |:--- |
| **§1 Introduction** (`\label{prob0}`, lines 59–72) | `IsGradientFlowOn`, `HasVariationalGradOn`, `hasVariationalGradOn_of_hasFDerivAt`, `hasDerivAt_energy_of_isGradientFlowOn`, `deriv_energy_nonpos_of_isGradientFlowOn`, `energy_le_of_isGradientFlowOn`, `gradientFlow_unique_of_oneSidedLipschitz` |
| **§2 Free Energy & Mobilities** (`\label{EF}`, lines 91–116, 140–143) | `doubleWellPotential`, `ginzburgLandauEnergy`, `ginzburgLandauEnergy_lower_bound`, `chemicalPotentialL2`, `inner_chemicalPotentialL2_toL2`, `linearStabilization_splitting`, `MobilityKind`, `mobilityAction`, `periodicHMinusOneInner_periodicLaplacianL_self`, `periodicMean_eq_of_cahnHilliard_trajectory` |
| **§2.1 Continuous TDSR** (`\label{ttt}`, lines 118–139, 264–280) | `IsContinuousTDSRSolution`, `product_solves_of_isContinuousTDSRSolution`, `isContinuousTDSRSolution_zero_gauge`, `erratum1_theta_zero_nonuniqueness_counterexample`, `tdsr_unique_of_hasFDerivAt_and_oneSidedLipschitz`, `allenCahn_tdsr_unique_of_theta_pos` |
| **§2.1 Periodic Spectral Semi-Discretization & Duhamel** (`\label{scase1}`, lines 145–185) | `fourierBoxModes`, `fourierBoxProj`, `allenCahnSymbol`, `cahnHilliardSymbol`, `stabilizedBulkTerm`, `IsPeriodicSemidiscreteTDSR`, `modewise_duhamel_formula`, `energy_ode_integral_formula`, `duhamel_of_isPeriodicSemidiscreteTDSR` |
| **§2.1 ETD-AM Quadratures ($r = 0, 1, 2$)** (`\label{int_num}`, lines 187–248) | `etdModeQuad`, `etdScalarQuad`, `etdModeQuad_etdAMNodes0`, `etdModeQuad_etdAMNodes1`, `etdModeQuad_etdAMNodes2`, `etdScalarQuad_etdAMNodes0`, `etdScalarQuad_etdAMNodes1`, `etdScalarQuad_etdAMNodes2`, `abs_integral_sub_etdModeQuad_le`, `abs_max_etdScalarQuad_sub_integral_le`, `etdScalarQuad_etdAMNodes0_nonneg_and_max`, `etdScalarQuad_etdAMNodes1_nonneg_and_max`, `erratum2_r2_beta_neg_and_clamping_counterexample` |
| **§2.1 Discrete Periodic TDSR-ETD, Picard & §4.2 Adaptive Step** (`\label{full-ds}`–`\label{equ1}`, Algorithm 1) | `modifiedTDSREnergy`, `IsPeriodicTDSRETDStep`, `IsAllenCahnTDSRETDStep`, `IsPeriodicCahnHilliardTDSRETDStep`, `energy_le_of_isPeriodicTDSRETDStep_zero`, `modifiedTDSREnergy_le_of_isPeriodicTDSRETDStep`, `factor_sq_le_of_dissipative`, `IsPicardStep`, `isPicardStep_self_iff_isPeriodicTDSRETDStep`, `exists_nonneg_picardScalarRoot_of_theta_pos`, `existsUnique_picardModeStep_of_ne_zero`, `adaptiveTimeStep`, `example41AllenCahnInitMode`, `IsDoubleWellAllenCahnStep`, `IsDoubleWellPeriodicCHStep` |
| **§2.2 Homogeneous Neumann $H^{-1}$ Cahn–Hilliard** (`\label{case_II}`–`\label{full-Ne3}`, lines 313–440, 584–607) | `neumannGalerkinField`, `tensorLagrangeInterp2D`, `isNeumannCHWeakSemidiscrete_iff_matrix`, `erratum3_shen_neumann_spectral_counterexample`, `isNeumannCHWeakSemidiscrete_iff_modal`, `duhamel_of_isNeumannCHWeakSemidiscrete`, `IsNeumannTDSRETDStep`, `IsDoubleWellNeumannTDSRETDStep`, `neumannModifiedEnergy_le_of_step`, `neumann_integral_eq_initial_of_steps`, `IsNeumannPicardStep`, `example41NeumannInit`, `example41NeumannInitShifted` |
| **§3.1 MBE Model & Example 4.2** (`\label{EF2}`–`\label{full-ds-mbe2}`, lines 442–516, 659–675) | `periodicPartialDerivL`, `periodicGradVec`, `periodicDivL`, `periodicBiharmonicL`, `mbeSlopePotential`, `mbeNoSlopePotential`, `mbeFreeEnergy`, `mbeFreeEnergy_slope_nonneg`, `mbeFreeEnergy_noSlope_lower_bound`, `mbeSlopeVarDerivL2`, `mbeNoSlopeVarDerivL2`, `hasFDerivAt_mbeSlopeFreeEnergy`, `hasFDerivAt_mbeNoSlopeFreeEnergy`, `mbeSlope_tdsr_unique_of_theta_ne_zero`, `mbeNoSlope_tdsr_unique_of_theta_ne_zero`, `IsMBETDSRETDStep`, `IsMBESlopeTDSRETDStep`, `IsMBENoSlopeTDSRETDStep`, `mbe_modifiedEnergy_le_of_isMBETDSRETDStep`, `mbe_integral_eq_of_isMBETDSRETDStep`, `mbeExample42InitMode` |
| **§3.2 PFC Model & Example 4.3** (`\label{PFC}`–`\label{full-ds-pfc2}`, lines 517–573, 690–706) | `periodicShiftedHelmholtzL`, `periodicShiftedBiharmonicL`, `pfcFreeEnergy`, `pfcFreeEnergy_lower_bound`, `pfcChemicalPotentialL2`, `hasFDerivAt_pfcFreeEnergy`, `pfcStabilizedSplitting`, `pfc_factor_eq_one_of_tdsr`, `IsPFCTDSRETDStep`, `erratum4_pfc_l2_dissipation_stationary_counterexample`, `erratum4_pfc_l2_dissipation_no_solution`, `isPFCTDSRETDStep_const_equilibrium`, `pfc_modifiedEnergy_le_of_step`, `pfc_integral_eq_initial_of_steps`, `pfcExample43InitMode` |

---

## 5. Verification Commands

Run from the repository root:

```bash
lake build --no-ansi -q \
  PaperLib.NumericalAnalysis.TimeIntegration.ExponentialIntegrator.AdamsMoulton \
  PaperLib.NumericalAnalysis.Approximation.ShenLegendre \
  'Papers.arxiv_2310_00824'
lake exe runLinter --no-build \
  PaperLib.NumericalAnalysis.TimeIntegration.ExponentialIntegrator.AdamsMoulton \
  PaperLib.NumericalAnalysis.Approximation.ShenLegendre \
  'Papers.arxiv_2310_00824'
lake exe module-system \
  PaperLib.NumericalAnalysis.TimeIntegration.ExponentialIntegrator.AdamsMoulton \
  PaperLib.NumericalAnalysis.Approximation.ShenLegendre \
  'Papers.arxiv_2310_00824'
lake exe axioms --module 'Papers.arxiv_2310_00824'
```
