# Formalization of *On the numerical stability of discretised Optimal Control Problems* (`arXiv:2302.02464v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the analytical theory, continuous and time-discretised Hamiltonian
boundary-value problems, first-variation stationarity, spectral and oscillation criteria,
phase-boundary comparisons, nonlinear inverted elastic pendulum formulation, and $\Theta(\Delta t^2)$
conservative stability scaling of Ashutosh Bijalwan and José J Muñoz (`arXiv:2302.02464v1`). All
paper declarations live strictly inside `namespace Papers.arxiv_2302_02464`.

## Source & Attribution

- **Title**: *On the numerical stability of discretised Optimal Control Problems*
- **Author(s)**: Ashutosh Bijalwan and José J Muñoz
- **Source**: https://arxiv.org/abs/2302.02464 (`arXiv:2302.02464v1`, submitted 2023-02-05;
  published in Springer IUTAM Bookseries, DOI: `10.1007/978-3-031-50000-8_13`)
- **Copyright**: Copyright © 2023 Ashutosh Bijalwan and José J Muñoz, retained under the source
  license.
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`,
  https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Pursuant to Section 5 of CC BY 4.0, the source work is provided
  "as-is" and "as-available", without warranties of any kind.
- **Modifications**: The Lean 4 modules (`Papers/arxiv_2302_02464/` and
  `Papers/arxiv_2302_02464/*.lean`) and companion documentation (`README.md`) are an
  AI-generated formalization adapted from the source preprint `arXiv:2302.02464v1`.
- **Non-Endorsement**: No endorsement of this adaptation by the original authors or licensors is
  implied.

## Analytical vs. Empirical Scope

Every analytical definition, variational derivation (both sufficiency and necessity of the
first-order Euler–Lagrange HBVP), closed-form continuous solution and non-oscillation,
time-stepping matrix reduction, eigenvalue and spectral-radius formula, symplectic/non-symplectic
transition property, oscillation threshold, benchmark value, nonlinear inverted-pendulum
Hamiltonian boundary-value problem, and $\Theta(\Delta t^2)$ small-step scaling across Sections 2–5
is formalized. Numerical trajectory plots and empirical phase envelopes in Figures 1–4 (including
the numerical nonlinear solver trajectories plotted in Figure 4 of Section 4) are empirical
illustrations rather than analytical theorem statements.

## Module Architecture & Source Mapping

| Paper Section (`BijalwanMunoz_IUTAM.tex`) | Lean Module | Mathematical Contents |
| :--- | :--- | :--- |
| Section 2 (`\label{sec:2}`, lines 92–148) | `Papers/arxiv_2302_02464/IndirectMethod.lean` | Continuous quadratic-cost OCP, augmented Lagrangian, integration-by-parts identity, Control Hamiltonian, coordinate gradients and Jacobians (delegating `coordGrad` and `coordJacobian` directly to `AdjointSensitivity.coordGrad` and `AdjointSensitivity.coordJacobian`), Euler–Lagrange HBVP, uniform-step $\tau$-family time discretisation, and non-constant state-IVP / discrete-HBVP witness. |
| Section 2 (`\label{sec:2}`, lines 123–135) | `Papers/arxiv_2302_02464/VariationalStationarity.lean` | Exact first-variation formula for the augmented Lagrangian, equivalence (`↔`) between vanishing first variation and the Euler–Lagrange HBVP with $\boldsymbol{\xi} = -\boldsymbol{\lambda}(0)$, autonomous Control Hamiltonian conservation along HBVP trajectories, and joint non-vacuity witness (`variationalStationarity_nonvacuity_witness`). |
| Section 3 (`\label{sec:3}`, lines 154–189) | `Papers/arxiv_2302_02464/LinearContinuous.lean` | Propelled-body linear dynamics, quadratic tracking cost, closed-form trajectory $(v, \lambda, u)$ with characteristic rate $\gamma > 0$, non-oscillation (at most one critical point on $\mathbb{R}$), exact quadratic cost-difference identity, global optimality and uniqueness on $[0, T]$, and benchmark counterexample for the printed sign in `\label{e:10}`. |
| Section 3.1 (`\label{subsec:3}`, lines 192–270) | `Papers/arxiv_2302_02464/MidpointScheme.lean` | Scalar HBVP bridge to Section 2, mid-point ($\tau = 1/2$) discrete HBVP and two-variable reduction, transition matrix $\mathbf{A}$, particular equilibrium fixed point, $\det \mathbf{A} = 1$ and preservation of `TauCeti.stdSymplecticForm`, `spectrum ℝ` and `spectralRadius ℝ` formulas, unconditional $1 < \rho(\mathbf{A})$, far-from-singularity spectral-radius bound, oscillation threshold $\alpha_{th,MP}$, modal coordinate sign-alternation vs. sign-preservation theorems (`mpModalPlus`, `mpModalMinus`), and multi-step benchmark witnesses (`exists_isMidpointHBVP_benchmark_one`, `exists_isMidpointHBVP_benchmark_two_oscillatory_and_monotone`). |
| Section 3.2 (`\label{subsec:3b}`, lines 274–364) | `Papers/arxiv_2302_02464/ImplicitEulerScheme.lean` | Implicit Euler ($\tau = 0$) discrete HBVP and reduction, transition matrix $\mathbf{B}$, non-symplecticity ($\det \mathbf{B} \neq 1$, with benchmark witness `not_isSymplecticLinear_ieMatrix_benchmark`), `spectrum ℝ` and `spectralRadius ℝ` formulas, forward-marching stability $\rho(\mathbf{B}) \le 1 \iff \gamma \ge 2/\Delta t$, oscillation threshold $\alpha_{th,iE}$, modal coordinate sign-alternation equivalence (`ieModalFirst`, `ieModalSecond`), non-degenerate two-step witness (`exists_isImplicitEulerHBVP_benchmark_two`), and four-step oscillatory benchmark witness (`exists_isImplicitEulerHBVP_benchmark_four_oscillatory`). |
| Section 4 (`\label{sec:4}`, lines 374–402) | `Papers/arxiv_2302_02464/InvertedPendulum.lean` | Two-mass planar elastic inverted pendulum on $\mathbb{R}^2 \times \mathbb{R}^2$, Euclidean spring length and Hookean potential (`TauCeti.springPotential`), exact four-coordinate gradient (`TauCeti.springForce`), unconstrained and rail-constrained state systems (`\label{e:25}`, with `exists_isPendulumStateSystem_and_isStateIVP_equilibrium`), quadratic objective (`\label{e:26}`, including the $\mathbf{u} = \mathbf{v}$ reduction `pendulumObjective_self_eq_scalar`), continuous and midpoint HBVP specialisations, Hamiltonian conservation, upright equilibrium with exact linearized Jacobians (`coordJacobian_pendulumRailStateDrift_state_upright`), and smoothness at $(0, 0), (0.3, 1)$. |
| Sections 3.2, 4 & 5 (lines 365–368, 393, 410) | `Papers/arxiv_2302_02464/SchemeComparison.lean` | Threshold ordering $0 < \alpha_{th,MP} < \alpha_{th,iE}$, $(\alpha, \Delta t)$ phase-boundary identity $\Delta t_{MP}(\alpha) = 2 \Delta t_{iE}(\alpha)$, joint instability region, exact benchmark evaluation $\alpha_{th,MP} = 1/399$ and $\alpha_{th,iE} = 1/99$ with multi-step three-regime and intermediate-regime comparison witnesses (`benchmark_three_regimes_witness`, `benchmark_intermediate_regimes_comparison_witness`), linearized upright pendulum Jacobian witness (`pendulum_benchmark_upright_jacobian_witness`), and $\Theta(\Delta t^2)$ conservative stability scaling as $\Delta t \to 0^+$. |
| Paper Umbrella | `Papers/arxiv_2302_02464/` | Top-level export and complete source-to-Lean correspondence index. |

## Formalization Notes

1. **Sign of the Closed-Form Optimal Control $u(t)$ in Section 3 (`BijalwanMunoz_IUTAM.tex:177`, `arXiv:2302.02464v1`)**:
   - Under the multiplier convention $\mathcal{L} = \mathcal{J} + \int_0^T \lambda (f(v, u) - \dot{v}) \, dt + \xi (v(0) - v_o)$ (`\label{e:3}`, line 114) and $f(v, u) = -\frac{b}{m} v + \frac{u}{m} - a$ (`\label{e:8}`, lines 160–165), Hamiltonian stationarity $0 = \nabla_u \mathcal{H} = \alpha u + \frac{1}{m}\lambda$ (`\label{e:5}`, line 129; matching `\label{e:6}`, and `\label{e:19Lc}`) yields $u(t) = -\frac{\lambda(t)}{\alpha m}$, whereas display `\label{e:10}` (line 177) prints $+\frac{\lambda(t)}{\alpha m}$.
   - **Counterexample (`LinearContinuous.lean`, `MidpointScheme.lean`)**: On the positive benchmark parameters $(m, b, a, v_o, v_t, \alpha, T) = (1, 1, 1, 0, 20, 1, 10)$ (line 365 with $\alpha = 1$), `Papers.arxiv_2302_02464.propelledOptAdjoint_benchmark_zero_neg` proves $\lambda(0) < 0$, and `Papers.arxiv_2302_02464.not_hasDerivAt_propelledPrintedControl_benchmark`, `Papers.arxiv_2302_02464.not_isPropelledStateIVP_propelledPrintedControl_benchmark`, and `Papers.arxiv_2302_02464.not_isContinuousHBVP_propelledPrintedControl_benchmark` establish that pairing `Papers.arxiv_2302_02464.propelledOptState` with `Papers.arxiv_2302_02464.propelledPrintedControl` violates the state ODE and continuous HBVP at $t = 0$.
   - **Repaired statements & dependents (`LinearContinuous.lean`, `MidpointScheme.lean`)**: Defining `Papers.arxiv_2302_02464.propelledOptControl` as $-\frac{\lambda(t)}{\alpha m}$, `Papers.arxiv_2302_02464.isPropelledStateIVP_propelledOpt`, `Papers.arxiv_2302_02464.isContinuousHBVP_propelledOpt`, `Papers.arxiv_2302_02464.propelledCost_propelledOpt_le`, `Papers.arxiv_2302_02464.propelledCost_eq_propelledOpt_iff`, and `Papers.arxiv_2302_02464.propelledOptControl_eq_const_of_deriv_eq_zero` verify HBVP stationarity, non-oscillation, and unique global minimization on $[0, T]$.

2. **Subcritical Step-Size Domain $b \Delta t < 2 m$ and $b \Delta t < m$ in Sections 3.1 and 3.2 (`BijalwanMunoz_IUTAM.tex:259–270`; `BijalwanMunoz_IUTAM.tex:352–363`, `arXiv:2302.02464v1`)**:
   - Rewriting $\gamma^2 - \frac{4}{\Delta t^2} < 0$ (MP) and $\frac{1}{1 - \gamma \Delta t} > 0$ (iE) in terms of $\alpha > \alpha_{th,MP} := \frac{\Delta t^2}{4 m^2 - b^2 \Delta t^2}$ and $\alpha > \alpha_{th,iE} := \frac{\Delta t^2}{m^2 - b^2 \Delta t^2}$ requires positive denominators $4 m^2 - b^2 \Delta t^2 > 0$ ($b \Delta t < 2 m$) and $m^2 - b^2 \Delta t^2 > 0$ ($b \Delta t < m$). Whenever $b \Delta t \ge 2 m$ (MP) or $b \Delta t \ge m$ (iE) under $m, b, \alpha, \Delta t > 0$, drag forces $\gamma > \frac{b}{m}$ so the eigenvalues remain strictly negative for every $\alpha > 0$ even when $\alpha_{th} < 0 < \alpha$.
   - **Counterexamples (`MidpointScheme.lean`, `ImplicitEulerScheme.lean`)**: On strictly positive parameters $(m, b, \alpha, \Delta t) = (1, 1, 1, 3)$ (MP) and $(1, 1, 1, 2)$ (iE) with all denominators nonzero, `Papers.arxiv_2302_02464.mpEig_counterexample_supercritical_step` proves $\alpha_{th,MP} = -\frac{9}{5} < 1 = \alpha$ while both eigenvalues in `spectrum ℝ (mpMatrix 1 1 1 3)` are strictly negative, and `Papers.arxiv_2302_02464.ieEigSecond_counterexample_supercritical_step` proves $\alpha_{th,iE} = -\frac{4}{3} < 1 = \alpha$ while `ieEigSecond 1 1 1 2 < 0` in `spectrum ℝ (ieMatrix 1 1 1 2)`.
   - **Repaired statements & dependents (`MidpointScheme.lean`, `ImplicitEulerScheme.lean`, `SchemeComparison.lean`)**: Unconditional $\gamma$- and critical-step equivalences (`mpEig_neg_iff_gamma`, `mpEig_pos_iff_gamma`, `ieEigSecond_neg_iff_gamma`, `ieEigSecond_pos_iff_gamma`, `mpEig_pos_iff_lt_mpCriticalStep`, `ieEigSecond_pos_iff_lt_ieCriticalStep`), sharp subcritical equivalences (`mpEig_neg_iff_lt_mpAlphaThreshold`, `mpEig_pos_iff_gt_mpAlphaThreshold` for $b \Delta t < 2 m$; `ieEigSecond_neg_iff_lt_ieAlphaThreshold`, `ieEigSecond_pos_iff_gt_ieAlphaThreshold` for $b \Delta t < m$), modal trajectory sign-alternation equivalences (`mpModal_alternates_of_lt_mpAlphaThreshold`, `ieModalSecond_alternates_iff_lt_ieAlphaThreshold`), supercritical negativity (`mpEig_neg_of_two_mul_m_le_b_mul_dt`, `ieEigSecond_neg_of_m_le_b_mul_dt`), and all downstream comparison and $\Theta(\Delta t^2)$ scaling results in `SchemeComparison.lean`.

3. **Non-Symplecticity of the Implicit Euler Scheme (`BijalwanMunoz_IUTAM.tex:84`, Section 1, `arXiv:2302.02464v1`)**:
   - Section 1 (`BijalwanMunoz_IUTAM.tex:84`) refers to implicit Euler (iE) alongside Mid-Point (MP) as a symplectic integrator. On the linear HBVP, the one-step transition matrix $\mathbf{B}$ satisfies $\det \mathbf{B} = \frac{1}{1 - \gamma^2 \Delta t^2} \neq 1$ and does not preserve `TauCeti.stdSymplecticForm` for any positive $(m, \alpha, \Delta t)$ with $\gamma \Delta t \neq 1$ (`Papers.arxiv_2302_02464.det_ieMatrix`, `Papers.arxiv_2302_02464.det_ieMatrix_ne_one`, `Papers.arxiv_2302_02464.not_isSymplecticLinear_ieMatrix`, `Papers.arxiv_2302_02464.not_stdSymplecticForm_ieMatrix`, `Papers.arxiv_2302_02464.not_isSymplecticLinear_ieMatrix_benchmark`, `Papers.arxiv_2302_02464.symplectic_mpMatrix_and_not_ieMatrix`), in contrast to the Mid-Point matrix $\mathbf{A}$ which has $\det \mathbf{A} = 1$ and preserves `TauCeti.stdSymplecticForm` (`Papers.arxiv_2302_02464.det_mpMatrix`, `Papers.arxiv_2302_02464.isSymplecticLinear_mpMatrix`, `Papers.arxiv_2302_02464.stdSymplecticForm_mpMatrix`).

4. **Objective Notation (`BijalwanMunoz_IUTAM.tex:98`) and Inverted Pendulum Dynamics (`BijalwanMunoz_IUTAM.tex:376–391`, `arXiv:2302.02464v1`)**:
   - Display `\label{e:1}` (`BijalwanMunoz_IUTAM.tex:98`) typesets `\max` where the surrounding prose (lines 95, 165, and 386) specifies minimization of $\mathcal{J}(\mathbf{x}, \mathbf{u})$.
   - In Section 4 (`BijalwanMunoz_IUTAM.tex:376–391`), the prose constrains mass $m_1$ to move horizontally along the $x$-axis under velocity control $u = v_1$, whereas display `\label{e:25}` writes the unconstrained acceleration $\mathbf{f}(\mathbf{x}, \mathbf{u}) = -\mathbf{M}^{-1}(\nabla_{\mathbf{x}} U + \mathbf{a})$ with $\mathbf{a} = \{0, a, 0, a\}^\mathsf{T}$. Without the vertical rail reaction on $m_1$, internal spring forces cancel vertically ($m_1 f_1 + m_2 f_3 = -2 a$), so no static equilibrium exists at non-colliding configurations when $a \neq 0$ (`Papers.arxiv_2302_02464.pendulumAccel_ne_zero_of_ne`, `Papers.arxiv_2302_02464.pendulumAccel_benchmark_upright_ne_zero`). `InvertedPendulum.lean` formalizes both the literally printed unconstrained vector field (`Papers.arxiv_2302_02464.pendulumAccel`, `Papers.arxiv_2302_02464.pendulumStateDrift`) and the rail-constrained velocity-controlled formulation matching the prose (`Papers.arxiv_2302_02464.pendulumRailAccel`, `Papers.arxiv_2302_02464.pendulumRailStateDrift`, `Papers.arxiv_2302_02464.isContinuousHBVP_and_isTauDiscreteHBVP_pendulumRail_upright`).

## Verification

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2302_02464'
```
