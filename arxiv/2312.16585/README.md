# Formalization of *A highly efficient asymptotic preserving IMEX method for the quantum BGK equation* (`arXiv:2312.16585v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A highly efficient asymptotic preserving IMEX method for the quantum BGK equation*
- **Author(s)**: Ruo Li, Yixiao Lu, Yanli Wang
- **Copyright**: Copyright © 2023 Ruo Li, Yixiao Lu, Yanli Wang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.16585 (`arXiv:2312.16585v1`, formalized version `arXiv:2312.16585v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This repository formalizes the mathematical definitions, equations, derivations, lemmas, algorithms, and theoretical properties of Ruo Li, Yixiao Lu, and Yanli Wang, *A highly efficient asymptotic preserving IMEX method for the quantum BGK equation* (`arXiv:2312.16585v1`) inside `namespace Papers.arxiv_2312_16585`.

- **Formalized Mathematical Content**: Sections 1–5 and Appendix B of the compiled LaTeX source (`main.tex` through `\end{document}`), covering the Uehling–Uhlenbeck quantum Boltzmann and quantum BGK collision operators, conservation laws, $H$-theorem, Bose–Einstein condensation steady states, polylogarithm velocity moments and rescaled Gauss–Hermite quadrature, Bose/Fermi nonlinear $(z, T)$ system and Lemma 1 Pauli saturation bound, multivariate Hermite expansion and macroscopic recovery, moment closure and convection matrices, convection eigenspectrum and exact spectral radius, IMEX1 / `ARS(1,1,1)` / IMEX2 time stepping and asymptotic-preserving relaxation, multi-dimensional finite-volume HLL discretization, cell-wise macroscopic recovery and full-regime `Algorithm 1` across classical, Fermi, Bose, and BEC regimes, quantum Maxwell wall boundary solvability and adjusted critical Bose boundary conditions, and the analytical setups for all benchmark problems and the Appendix B homogeneous mixture source problem.
- **Non-Theorem Empirical Benchmarks**: Numerical simulation figures (Figs. 1–11), HSM-vs-DVM runtime data (Table 1), MATLAB `polylog` wall-clock timings (Table 2, Fig. 12), and floating-point Newton iteration counts (Fig. 13) in Section 5 and Appendix A–B are empirical runtime outputs rather than mathematical theorems; the analytical initial data, boundary equations, parameter bounds, solvability theorems, CFL condition, and discrete HLL/IMEX conservation and AP properties underlying those tests are proved mathematically, together with concrete equilibrium and non-equilibrium shear-relaxation witnesses across all four statistical regimes.
- **Source Discrepancies**: Seven minor formula or notation discrepancies confirmed in `arXiv:2312.16585v1` are documented in [Formalization Notes](#formalization-notes), each accompanied by a verified counterexample on genuine mathematical carriers and a proved sharp repair.

## Module Guide

All modules live under [`Papers/arxiv_2312_16585/`](.) under [`Papers/arxiv_2312_16585/`](Papers/arxiv_2312_16585/).

| Module | Compiled Source | Summary |
| :--- | :--- | :--- |
| [`QuantumBGK.lean`](Papers/arxiv_2312_16585/QuantumBGK.lean) | Sec. 2 (`article_ansatz.tex`) | $\sigma$-collision geometry, quantum/classical Boltzmann & BGK operators, Pauli exclusion bound, macroscopic moments, equilibria, BGK conservation & $H$-theorem |
| [`BoltzmannSymmetrization.lean`](Papers/arxiv_2312_16585/BoltzmannSymmetrization.lean) | Sec. 2.1 (`article_ansatz.tex`) | Rotation- and exchange-invariant kernels, spherical surface identification, Carleman–Villani swap, Darrozès–Guiraud symmetrization, Uehling–Uhlenbeck conservation & $H$-theorem |
| [`PolylogQuadrature.lean`](Papers/arxiv_2312_16585/PolylogQuadrature.lean) | Sec. 4.1 (`article_model.tex`) | 1D Hermite Rodrigues & double-factorial expansions, quantum Maxwellian monomial moments, polylogarithm reduction, $\theta_0 \to 0$ limit, general-$D$ & 3D Gaussian integrals (plus $D = 2$ discrepancy counterexample), rescaled Gauss–Hermite quadrature with $\beta(y)$ |
| [`BoseCondensation.lean`](Papers/arxiv_2312_16585/BoseCondensation.lean) | Sec. 2.2 (`article_ansatz.tex`) | Critical Bose Maxwellian integrability ($D \ge 3$), measure-valued BEC steady state, repaired $(T, m_0)$ parameters, `\eqref{eq:BE_deg_T}` counterexample, BEC conservation, $H$-theorem, and non-vacuity |
| [`NonlinearSystem.lean`](Papers/arxiv_2312_16585/NonlinearSystem.lean) | Sec. 4.2 (`article_model.tex`) | General-$D$ & 3D $(z, T)$ polylogarithm system, $\mathcal{B}(y)$ and $\mathcal{F}(y)$ monotonicity and Sommerfeld limit, Lemma 1 Pauli saturation bound, unique solvability, Newton iteration step |
| [`HermiteExpansion.lean`](Papers/arxiv_2312_16585/HermiteExpansion.lean) | Sec. 3.1, 4.1 (`article_model.tex`) | Multivariate Hermite basis, Rodrigues formula, orthogonality, shift expansion, $\mathcal{M}_{q,\alpha}$ formula (repaired + counterexample), macroscopic recovery for $\rho, u_k, e_0, p_{kl}, q_k$ (repaired + counterexamples) |
| [`MomentSystem.lean`](Papers/arxiv_2312_16585/MomentSystem.lean) | Sec. 2, 3.1 (`article_ansatz.tex`, `article_model.tex`) | Transport PDE operator, Hermite velocity recurrence (repaired + counterexample), Grad closure, convection matrix $\mathbf{A}_d$, Galerkin & pointwise moment systems |
| [`MaxwellBoundary.lean`](Papers/arxiv_2312_16585/MaxwellBoundary.lean) | Sec. 5.4 (`article_experiment.tex`) | Quantum Maxwell wall boundary operator, incoming/outgoing half-space normal fluxes, Householder rotational reduction, general-$D$ & 3D polylogarithm normal flux |
| [`MaxwellBoundarySolvability.lean`](Papers/arxiv_2312_16585/MaxwellBoundarySolvability.lean) | Sec. 5.4 (`article_experiment.tex`) | Fermi unique wall fugacity solvability, Bose subcritical/critical threshold dichotomy, repaired adjusted critical Bose boundary condition & reversed-branch counterexamples |
| [`NumericalSetups.lean`](Papers/arxiv_2312_16585/NumericalSetups.lean) | Sec. 5.1–5.3, App. B (`article_experiment.tex`, `article_appendix.tex`) | Initial data, bounds, spatial averages, variable Knudsen number monotonicity, homogeneous Gaussian source, and fugacity solvability for the AP, Sod, mixing-regime, and Appendix B Newton setups |
| [`ConvectionSpectrum.lean`](Papers/arxiv_2312_16585/ConvectionSpectrum.lean) | Sec. 3.1–3.2 (`article_model.tex`) | Factorial diagonal symmetrization of $\mathbf{A}_d$, 1D Jacobi eigenvectors, multi-index fiber eigenbasis, real/complex spectrum, exact CFL spectral radius $|\overline{u}_d| + \sqrt{\overline{T}} \xi_{\max}^{(M+1)}$ |
| [`IMEXScheme.lean`](Papers/arxiv_2312_16585/IMEXScheme.lean) | Sec. 3.2 (`article_model.tex`) | First-order IMEX scheme, convection–collision splitting, explicit collision solution, `ars111Tableau` identification, Pauli preservation, AP limit $\varepsilon \to 0^+$, collisional equilibrium invariance, second-order IMEX2 |
| [`FiniteVolumeIMEX.lean`](Papers/arxiv_2312_16585/FiniteVolumeIMEX.lean) | Sec. 3.2 (`article_model.tex`) | Directional CFL number and `SatisfiesCFLCondition`, multi-D HLL finite-volume update (`hllFlux`), box-sum telescoping conservation, and cell-wise collision step |
| [`CellRecovery.lean`](Papers/arxiv_2312_16585/CellRecovery.lean) | Sec. 3.1–3.2 (`article_model.tex`) | Truncated Hermite cell distribution, Step 2.3 macroscopic recovery (`\eqref{eq:exp-macro}`), and critical Bose, BEC measure, and classical Maxwellian Hermite moments |
| [`Algorithm.lean`](Papers/arxiv_2312_16585/Algorithm.lean) | Sec. 3.2 (`article_model.tex`) | Full-regime single-step verification of `Algorithm 1` across classical, Fermi–Dirac, subcritical/critical Bose, and Bose–Einstein condensate regimes |
| [`AlgorithmWitnesses.lean`](Papers/arxiv_2312_16585/AlgorithmWitnesses.lean) | Sec. 3.2, 4.2 (`article_model.tex`) | Joint non-vacuity witnesses for `Algorithm 1` across classical, Fermi, subcritical Bose, BEC, and non-equilibrium anisotropic shear Riemann relaxation states |

## Shared Mathematical Foundations Used

The paper formalization builds directly on canonical types and theorems from `Mathlib`, `TauCeti`, and `PaperLib`, including:
- `PaperLib.Analysis.SpecialFunctions.BoseEinsteinAsymptotics` (real-weight Appel–Jonquière integral `Real.boseEinsteinIntegral`, Dirichlet series, zeta boundary values, two-sided Gaussian integrals, Euler derivative law, half-integer log-convexity, and Sommerfeld asymptotics; extending `PolylogIntegral`)
- `PaperLib.Analysis.NonlinearKineticDecoupling.BoltzmannCollision` (`MeasureTheory.sphereSurfaceMeasure`)
- `PaperLib.Analysis.OrthogonalPolynomials.HermiteZeros` (`Polynomial.probabilistsHermiteLargestZero`, roots, and Christoffel quadrature weights)
- `PaperLib.Probability.Malliavin.HermiteIBP` (`ProbabilityTheory.hermiteProd`, `multiCoordPartial`)
- `PaperLib.NumericalAnalysis.TimeIntegration.IMEXRungeKutta` (`IMEXButcherTableau`, `ars111Tableau`)
- `PaperLib.NumericalAnalysis.FiniteVolume.RiemannSolver` (`hllFlux`, `laxFriedrichsFlux`, `conservativeUpdate`, `cflTimeStep`, `SatisfiesCFLCondition`)
- `PaperLib.Optimization.FirstOrder.ExactLineSearch`

## Formalization Notes

This document records verified mathematical statement discrepancies identified during the formalization of Ruo Li, Yixiao Lu, and Yanli Wang, *A highly efficient asymptotic preserving IMEX method for the quantum BGK equation* (`arXiv:2312.16585v1`), together with Lean 4 counterexamples on genuine carriers and the proved repairs used in [`Papers/arxiv_2312_16585/`](.). Every counterexample satisfies all standing assumptions of the paper and compiles under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Condensate Temperature Formula `\eqref{eq:BE_deg_T}` (`article_ansatz.tex:124`)

- **Compiled source statement** (Section 2.2, `article_ansatz.tex:122–125`):
  $$T = \frac{2 \zeta\left(\frac{D}{2}\right)}{D \zeta\left(\frac{D+2}{2}\right)} e_0, \qquad m_0 = \rho - \frac{(2\pi T)^{D/2}}{|\theta_0|} \zeta\left(\frac{D}{2}\right).$$
- **Discrepancy**: In the Bose–Einstein condensate measure $\tilde{\mathcal{M}}_q(\mathbf{v}) = m_0 \delta_{\mathbf{u}}(\mathbf{v}) + \frac{1}{|\theta_0|^{-1} \exp(|\mathbf{v}-\mathbf{u}|^2/(2T)) + \theta_0}$, the condensate point mass $m_0 \delta_{\mathbf{u}}$ contributes $m_0$ to the total density $\rho$ while contributing $0$ to the centered second velocity moment $\int_{\mathbb{R}^D} |\mathbf{v}-\mathbf{u}|^2\,\mathrm{d}\tilde{\mathcal{M}}_q = 2\rho e_0$. Equating the thermal-cloud energy integral $\frac{(2\pi T)^{D/2}}{|\theta_0|} \cdot D T \zeta\left(\frac{D+2}{2}\right)$ to $2\rho e_0$ uses $\rho = (\rho - m_0) + m_0$, whereas dividing by $\rho - m_0 = \frac{(2\pi T)^{D/2}}{|\theta_0|} \zeta\left(\frac{D}{2}\right)$ gives $\frac{2}{D} \frac{\rho}{\rho - m_0} e_0 \cdot \frac{\zeta(D/2)}{\zeta((D+2)/2)}$, which differs from $T$ above whenever $m_0 > 0$. Solving directly for $T$ yields
  $$T = \left(\frac{2 |\theta_0| \rho e_0}{D (2\pi)^{D/2} \zeta\left(\frac{D+2}{2}\right)}\right)^{\frac{2}{D+2}}.$$
- **Lean counterexample**: `Papers.arxiv_2312_16585.paperBoseCondensateTemp_counterexample_three` in [`BoseCondensation.lean`](Papers/arxiv_2312_16585/BoseCondensation.lean). At $D = 3$, $\theta_0 = -1$, $e_0 = 1$, and $\rho = 100$, the paper formula gives `T_pap > 0` and `m₀_pap > 0` matching total mass $100$ while strictly failing kinetic energy conservation ($\int |\mathbf{v}-\mathbf{u}|^2\,\mathrm{d}\tilde{\mathcal{M}}_q \ne 2\rho e_0$).
- **Proved repair**: `boseCondensateTemp`, `boseCondensateMass`, `boseCondensateMeasure_moments_iff`, and `boseCondensate_existsUnique` in [`BoseCondensation.lean`](Papers/arxiv_2312_16585/BoseCondensation.lean).

---

### 2. Internal Energy Expansion `\eqref{eq:exp-macro}` (`article_model.tex:61`)

- **Compiled source statement** (Section 3.1, `article_model.tex:61`):
  $$e_0 = \frac{\overline{T}}{\rho}\sum_{k=1}^{D} f_{2e_k} + \frac{D}{2}\overline{T} - \frac{1}{2\rho}|\mathbf{u} - \overline{\mathbf{u}}|^2.$$
- **Discrepancy**: Expanding $\int_{\mathbb{R}^D} |\mathbf{v} - \mathbf{u}|^2 f(\mathbf{v})\,\mathrm{d}\mathbf{v} = 2\rho e_0$ around the expansion center $\overline{\mathbf{u}}$ produces $\int_{\mathbb{R}^D} |\mathbf{v} - \overline{\mathbf{u}}|^2 f(\mathbf{v})\,\mathrm{d}\mathbf{v} - \rho |\mathbf{u} - \overline{\mathbf{u}}|^2$. Dividing the entire equation by $2\rho$ cancels $\rho$ in the final term, giving $-\frac{1}{2}|\mathbf{u} - \overline{\mathbf{u}}|^2$ rather than $-\frac{1}{2\rho}|\mathbf{u} - \overline{\mathbf{u}}|^2$.
- **Lean counterexample**: `Papers.arxiv_2312_16585.macroInternalEnergy_paper_erratum_counterexample` in [`HermiteExpansion.lean`](Papers/arxiv_2312_16585/HermiteExpansion.lean). For $D = 1$, `f = classicalMaxwellian 2 u 1` with $\rho = 2 \ne 1$, $\mathbf{u} = e_0$, $\overline{\mathbf{u}} = 0$, and $\overline{T} = 1$, the paper formula disagrees strictly with `macroInternalEnergy f`.
- **Proved repair**: `macroInternalEnergy_eq_hermiteCoeff` in [`HermiteExpansion.lean`](Papers/arxiv_2312_16585/HermiteExpansion.lean).

---

### 3. Stress Tensor Expansion `\eqref{eq:exp-macro}` (`article_model.tex:62`)

- **Compiled source statement** (Section 3.1, `article_model.tex:62`):
  $$p_{kl} = (1 + \delta_{kl}) \overline{T} f_{e_i + e_j} + \delta_{kl} \rho (\overline{T} - \theta) - \rho (\overline{u}_k - u_k)(\overline{u}_l - u_l).$$
- **Discrepancy**: Two notation/variable issues appear in this display:
  1. The Hermite coefficient is printed as $f_{e_i + e_j}$ with free indices $i, j$ instead of $f_{e_k + e_l}$.
  2. The symbol $\theta$ is not defined in `\eqref{eq:exp-macro}`; in the 3D stress definition `\eqref{eq:P_q}` ($p_{kl} = \int ((v_k - u_k)(v_l - u_l) - \frac{1}{3}|\mathbf{v}-\mathbf{u}|^2 \delta_{kl}) f\,\mathrm{d}\mathbf{v}$), the coefficient multiplying $\delta_{kl}\rho$ is $\overline{T} - \frac{2}{3} e_0$. Identifying $\theta$ with the quantum Maxwellian parameter $T$ fails whenever $\theta_0 \ne 0$, because $\frac{2}{3} e_0 = T \frac{\mathrm{Li}_{5/2}(-z\theta_0)}{\mathrm{Li}_{3/2}(-z\theta_0)} \ne T$.
- **Lean counterexample**: `Papers.arxiv_2312_16585.macroStressTensor_paper_erratum_counterexample` in [`HermiteExpansion.lean`](Papers/arxiv_2312_16585/HermiteExpansion.lean). On $D = 3$ with Fermi–Dirac equilibrium `f = quantumMaxwellian (1 / 2) 0 1 1` ($\overline{\mathbf{u}} = 0$, $\overline{T} = T = 1$), $\frac{2}{3} e_0 > 1 = T$, so substituting $\theta = T = 1$ yields a nonzero `(0, 0)` entry while `macroStressTensor f 0 0 = 0`, and $f_{e_0 + e_1} = 0 \ne f_{2e_0}$.
- **Proved repair**: `macroStressTensor_eq_hermiteCoeff` in [`HermiteExpansion.lean`](Papers/arxiv_2312_16585/HermiteExpansion.lean).

---

### 4. Hermite Polynomial Recurrence `\eqref{eq:recur}` (`article_model.tex:85`)

- **Compiled source statement** (Section 3.1, `article_model.tex:85`):
  $$v_d H_\alpha^{\overline{\mathbf{u}}, \overline{T}} = \sqrt{\overline{T}} H_{\alpha + e_d}^{\overline{\mathbf{u}}, \overline{T}} + u_d H_\alpha^{\overline{\mathbf{u}}, \overline{T}} + \alpha_d \sqrt{\overline{T}} H_{\alpha - e_d}^{\overline{\mathbf{u}}, \overline{T}}.$$
- **Discrepancy**: The middle coefficient is printed as the macroscopic velocity $u_d$ instead of the fixed expansion center $\overline{u}_d$ (the resulting moment equation `\eqref{eq:moment}` at `article_model.tex:73` correctly uses $\overline{u}_d$).
- **Lean counterexample**: `Papers.arxiv_2312_16585.hermitePolyMV_mul_coord_paper_erratum_counterexample` in [`MomentSystem.lean`](Papers/arxiv_2312_16585/MomentSystem.lean). In $D = 1$ with `f = classicalMaxwellian 1 u 1`, $\mathbf{u} = e_0$, $\overline{\mathbf{u}} = 0$, $\overline{T} = 1$, $\alpha = 0$, and $\mathbf{v} = 0$, `macroVelocity f 0 = 1 ≠ 0 = uBar 0` and inserting `macroVelocity f 0` breaks the identity.
- **Proved repair**: `coord_mul_hermitePolyMV` in [`MomentSystem.lean`](Papers/arxiv_2312_16585/MomentSystem.lean).

---

### 5. Missing Normalization Factor in `\eqref{eq:M_q_q}` (`article_model.tex:223`)

- **Compiled source statement** (Section 4.1, `article_model.tex:223`):
  $$\mathcal{M}_{q,\alpha} = \sum_{\beta \in \mathbb{N}^D:\; \beta_i \le \alpha_i} \mathcal{C}^{[\overline{\mathbf{u}}, \overline{T}]}(\alpha, \beta) \mathcal{M}_\beta, \qquad |\alpha| \le M.$$
- **Discrepancy**: Substituting the polynomial expansion `\eqref{eq:form_Hermite}` of $H_\alpha^{\overline{\mathbf{u}},\overline{T}}$ into the coefficient integral $\mathcal{M}_{q,\alpha} = \frac{1}{\alpha!} \int_{\mathbb{R}^D} \mathcal{M}_q(\mathbf{v}) H_\alpha^{\overline{\mathbf{u}},\overline{T}}(\mathbf{v})\,\mathrm{d}\mathbf{v}$ (`\eqref{eq:Malpha}`, `article_model.tex:52`) retains the factor $(\alpha!)^{-1} = (\prod_{d=1}^D \alpha_d!)^{-1}$, which is omitted in `\eqref{eq:M_q_q}`.
- **Lean counterexample**: `Papers.arxiv_2312_16585.hermiteCoeff_quantumMaxwellian_ne_unscaled_sum` in [`HermiteExpansion.lean`](Papers/arxiv_2312_16585/HermiteExpansion.lean). For $D = 1$, $\alpha = (2)$, $\overline{\mathbf{u}} = 0$, $\overline{T} = 1$, $\theta_0 = 0$, $\rho = 1$, $T = 2$, `hermiteCoeff` equals $1/2$ while the unscaled sum equals $1$.
- **Proved repair**: `hermiteCoeff_quantumMaxwellian_eq_sum_monomialMoment` and `hermiteCoeff_quantumMaxwellian` in [`HermiteExpansion.lean`](Papers/arxiv_2312_16585/HermiteExpansion.lean).

---

### 6. Dimension Specialization in Polylogarithm Integral `\eqref{eq:algo-Li}` (`article_model.tex:341`)

- **Compiled source statement** (Section 4.1, `article_model.tex:341`):
  $$\mathrm{Li}_s(y) = \frac{2^{-s} y}{\Gamma(s)} \int_{\mathbb{R}} \frac{x^{2n+2}}{\exp\left(\frac{x^2}{2}\right) - y}\,\mathrm{d}x, \qquad s = \frac{2n + D}{2}, \quad n \in \mathbb{N}, \quad y \in (-\infty, 1].$$
- **Discrepancy**: By `\eqref{eq:rela-Li}` (`article_model.tex:335`), matching $\frac{m + 1}{2} = s = \frac{2n + D}{2}$ requires exponent $m = 2s - 1 = 2n + D - 1$ inside $|x|^m$. Setting the exponent to $2n + 2$ specializes $D = 3$, and omitting absolute values fails when $2n + D - 1$ is odd (even $D$).
- **Lean counterexample**: `Papers.arxiv_2312_16585.polylog_two_dim_ne_paper_algo_integral` in [`PolylogQuadrature.lean`](Papers/arxiv_2312_16585/PolylogQuadrature.lean). At $D = 2$, $n = 0$ ($s = 1$), $y = 1/2$, $\mathrm{Li}_1(1/2) = \ln 2 < 7/10$, whereas the `x^2` right-hand side equals $\sqrt{\pi / 2}\,\mathrm{Li}_{3/2}(1/2) > 7/10$.
- **Proved repair**: `polylog_general_dim_eq_integral_abs_pow` (for general $D \ge 1$ using $|x|^{2n+D-1}$) and `polylog_three_dim_eq_integral_pow` (for $D = 3$) in [`PolylogQuadrature.lean`](Papers/arxiv_2312_16585/PolylogQuadrature.lean).

---

### 7. Reversed Half-Space Inequality in Adjusted Bose Boundary `\eqref{eq:ad_BC}` (`article_experiment.tex:310`)

- **Compiled source statement** (Section 5.4, `article_experiment.tex:310`):
  $$f^w(t, \mathbf{x}_0, \mathbf{v}) = C^w \mathcal{M}_q^w(t, \mathbf{x}_0, \mathbf{v}), \qquad z^w = -\frac{1}{\theta_0}, \qquad (\mathbf{v} - \mathbf{u}^w) \cdot \mathbf{n}_0 \ge 0,$$
  where $\mathbf{n}_0$ is the outer unit normal and $C^w > 0$ is chosen to satisfy the zero normal mass flux condition `\eqref{eq:zeroflux}`.
- **Discrepancy**: In `\eqref{eq:Boundary}` (`article_experiment.tex:296–300`), the wall equilibrium $\mathcal{M}_q^w$ is prescribed on the *incoming* half-space $(\mathbf{v} - \mathbf{u}^w) \cdot \mathbf{n}_0 \le 0$, while the interior solution $f$ is used on the *outgoing* half-space $(\mathbf{v} - \mathbf{u}^w) \cdot \mathbf{n}_0 > 0$. Display `\eqref{eq:ad_BC}` reverses the inequality to $(\mathbf{v} - \mathbf{u}^w) \cdot \mathbf{n}_0 \ge 0$.
- **Lean counterexamples** (`Papers.arxiv_2312_16585`, [`MaxwellBoundarySolvability.lean`](Papers/arxiv_2312_16585/MaxwellBoundarySolvability.lean)):
  - `paperAdjustedBoundary_literal_halfspace_flux_pos`: assigning $C^w \mathcal{M}_q^w$ on $\{(\mathbf{v}-\mathbf{u}^w)\cdot\mathbf{n}_0 \ge 0\}$ (with $0$ elsewhere) gives boundary normal mass flux $C^w \frac{\pi^3 (T^w)^2}{3 |\theta_0|} > 0$ for every $C^w > 0$, so `\eqref{eq:zeroflux}` has no solution $C^w > 0$.
  - `paperAdjustedBoundary_outgoing_branch_forces_unit_scale`: substituting $C^w \mathcal{M}_q^w$ into the outgoing branch $(\mathbf{v}-\mathbf{u}^w)\cdot\mathbf{n}_0 \ge 0$ while retaining $\mathcal{M}_q^w$ on incoming velocities gives net flux $(C^w - 1)\,\mathrm{criticalBoseWallFlux}$, forcing $C^w = 1$ in `\eqref{eq:zeroflux}` and leaving supercritical interior fluxes unmatched.
- **Proved repair**: `adjustedQuantumMaxwellBoundary` (rescaling $\mathcal{M}_q^w$ by $C^w > 0$ on $(\mathbf{v} - \mathbf{u}^w)\cdot\mathbf{n}_0 \le 0$ and keeping $f$ on $(\mathbf{v} - \mathbf{u}^w)\cdot\mathbf{n}_0 > 0$) and `existsUnique_adjusted_bose_wall_scale` in [`MaxwellBoundarySolvability.lean`](Papers/arxiv_2312_16585/MaxwellBoundarySolvability.lean).
