# Energy Translation Symmetries and Dynamics of Separable Autonomous Two-Dimensional ODEs

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2302.10053v2` by Johannes G. Borgqvist, Fredrik Ohlsson, and Ruth E. Baker. Every definition, theorem, proposition, analytical application, and proof is verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero additional axioms or unproven hypotheses; one printed sign discrepancy in Equation (3.27) (`eq:SIR_I_lift`) is refuted for the printed expression (`sirLiftIPrinted`) and repaired (`sirLiftI`) under `## Formalization Notes` below.

## Source & Attribution

- **Title**: *Energy translation symmetries and dynamics of separable autonomous two-dimensional ODEs*
- **Author(s)**: Johannes G. Borgqvist, Fredrik Ohlsson, Ruth E. Baker
- **Copyright**: Copyright © 2023 Johannes G. Borgqvist, Fredrik Ohlsson, Ruth E. Baker (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.10053 (`arXiv:2302.10053v2`, submitted 2023-02-20, revised 2023-08-15); arXiv `physics.bio-ph` / `math.DS` (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

The notes below record the statement discrepancy encountered while formalizing `arXiv:2302.10053v2` (*"Energy translation symmetries and dynamics of separable autonomous two-dimensional ODEs"* by Johannes G. Borgqvist, Fredrik Ohlsson, and Ruth E. Baker, revised 2023-08-15).

### 1. Overall Sign in Equation (3.27) (`eq:SIR_I_lift`, `Input/applications.tex:178`)

In Section 3.3 (`arXiv:2302.10053v2`, `Input/applications.tex:178`), the lifted time-domain generator for $Y_I^{\mathrm{SIR}} = \partial_I$ is printed with a leading minus sign:

$$
X_I^{\mathrm{SIR}} = -\left(\int_{I_0}^I \frac{\mathrm{d}z}{\rho z^2 \left(1 + W\!\left[-\frac{1}{\rho}\exp\!\left(\frac{1}{\rho}(z - H_{\mathrm{SIR}})\right)\right]\right)}\right)\partial_t + \partial_I.
$$

For the SIR system $\omega_S(S, I) = -S I$, $\omega_I(S, I) = I(S - \rho)$ with separable factorization $f_S(S) = -S$, $g_S(I) = I$, $f_I(S) = S - \rho$, $g_I(I) = I$, and $h(S, I) = 1$, the simplified lifting condition (`Input/phase_plane_symmetries.tex:134`) for $Y_I^{\mathrm{SIR}} = \partial_I$ ($\zeta_S = 0$, $\zeta_I = 1$) requires

$$
(\partial_t + \omega_S \partial_S + \omega_I \partial_I)\xi_I = g_I(I)\,\partial_I\!\left(\frac{1}{g_S(I)}\right) = I \cdot \left(-\frac{1}{I^2}\right) = -\frac{1}{I}.
$$

Along the real branch $W \in \{W_0, W_{-1}\}$ corresponding to $S = -\rho W\!\left[-\frac{1}{\rho}\exp\!\left(\frac{1}{\rho}(I - H_{\mathrm{SIR}})\right)\right]$ (with $W = W_0$ for $0 < S < \rho$ and $W = W_{-1}$ for $S > \rho$), one has $1 + W[\cdots] = 1 - S/\rho = (\rho - S)/\rho = -(S - \rho)/\rho$. Since $H_{\mathrm{SIR}}(S, I) = I + S - \rho \ln S$ is a first integral of $(\omega_S, \omega_I)$, differentiating $\xi_I(S, I) = \Psi(I, H_{\mathrm{SIR}}(S, I))$ along trajectories yields $\omega_I(S, I)\,\partial_1 \Psi(I, H_{\mathrm{SIR}}(S, I))$. Evaluating on the printed negative integral gives

$$
I(S - \rho) \cdot \left(-\frac{1}{\rho I^2 \left(-(S - \rho)/\rho\right)}\right) = +\frac{1}{I} \neq -\frac{1}{I} \quad (I > 0,\; S \neq \rho).
$$

Omitting the leading minus sign,

$$
\xi_I^{\mathrm{SIR}}(S, I) = +\int_{I_0}^I \frac{\mathrm{d}z}{\rho z^2 \left(1 + W\!\left[-\frac{1}{\rho}\exp\!\left(\frac{1}{\rho}(z - H_{\mathrm{SIR}}(S, I))\right)\right]\right)},
$$

gives $\omega_I(S, I)\,\partial_1 \Psi(I, H_{\mathrm{SIR}}(S, I)) = -1/I$ and satisfies both the lifting condition and the linearized time-domain symmetry condition.

#### Lean Declarations (`Papers/arxiv-2302.10053/SIRModel.lean`)

- **Printed formula and disproofs**: `Papers.arxiv_2302_10053.sirLiftIPrinted`, `Papers.arxiv_2302_10053.not_isLiftingSolutionAt_sirLiftIPrinted_lambertW`, `Papers.arxiv_2302_10053.not_isTimeDomainSymmetryAt_sirLiftIPrinted_lambertW`, `Papers.arxiv_2302_10053.not_isLiftingSolutionAt_sirLiftIPrinted_lambertWNeg`, `Papers.arxiv_2302_10053.not_isTimeDomainSymmetryAt_sirLiftIPrinted_lambertWNeg`, and concrete witness `Papers.arxiv_2302_10053.fig3_lift_and_erratum_witnesses` ($\rho = 1$, $S = 2$, $I = 1$, $I_0 = 1/2$).
- **Corrected formula and proofs**: `Papers.arxiv_2302_10053.sirLiftI`, `Papers.arxiv_2302_10053.isLiftingSolutionAt_sirLiftI_lambertW`, `Papers.arxiv_2302_10053.isTimeDomainSymmetryAt_sirLiftI_lambertW`, `Papers.arxiv_2302_10053.isLiftingSolutionAt_sirLiftI_lambertWNeg`, and `Papers.arxiv_2302_10053.isTimeDomainSymmetryAt_sirLiftI_lambertWNeg`.

## Mathematical Scope

This formalization covers all sections (Sections 2–4) and mathematical content of Figures 1–3 of `arXiv:2302.10053v2` inside `namespace Papers.arxiv_2302_10053`, built on Mathlib's ordinary differential equation (`IsIntegralCurve`, `IsIntegralCurveOn`, `IsIntegralCurveAt`), polar-coordinate (`polarCoord`), and parametric interval-integral libraries together with the real Lambert $W$ branches `Real.lambertW` ($W_0$) and `Real.lambertWNeg` ($W_{-1}$):

1. **Autonomous Planar ODEs and Lie Symmetries (`PlanarODE.lean`, `LieSymmetry.lean`)**:
   - Autonomous two-state systems $\dot{u} = \omega_u(u, v)$, $\dot{v} = \omega_v(u, v)$ (`eq:sys_auto`), equivalence with `IsIntegralCurve` on $\mathbb{R} \times \mathbb{R}$, and reduction to the phase-plane ODE $v'(u) = \omega_v(u, v)/\omega_u(u, v)$ (`eq:sys_phase_plane`).
   - First-prolongation linearized symmetry conditions in the $(t, u, v)$ time domain (`eqn:sym_con_ODE`, `eqn:prolonged_vector_J5`, `eqn:prolonged_infinitessimals`), autonomous time-translation symmetry $X = \partial_t$ and reparameterization invariance (Section 4), and first-prolongation linearized symmetry conditions in the $(u, v)$ phase plane (`eq:sym_con_phase`, `eqn:sym_con_phase_comp`).
   - Canonical coordinates $(s, r)$ satisfying $Y(s) = 1$, $Y(r) = 0$ with additive flow $(s, r) \mapsto (s + \varepsilon, r)$ (`eq:symmetry_canonical`), and the Ohlsson et al. lifting condition (`eq:lifting_condition`) proving that $X = \xi(t, u, v)\partial_t + \zeta_u(u, v)\partial_u + \zeta_v(u, v)\partial_v$ is a time-domain Lie symmetry of an autonomous planar system with phase-plane symmetry $Y$ if and only if $\xi$ solves the lifting PDE.

2. **Orthogonal Energy-Translation Symmetries of Separable Systems (`SeparableSymmetries.lean`)**:
   - Separable reaction systems $\omega_u = f_u(u) g_u(v) h(u, v)$, $\omega_v = f_v(u) g_v(v) h(u, v)$ (`eq:sep_reac`) and conservation of internal energy $H(u, v) = s_v(v) - s_u(u)$ (`eq:internal_energy`, `eq:internal_energy_canonical`) along both time-domain and phase-plane trajectories.
   - **Theorem 1 (`thm:separable`)**: $Y_u = (f_u(u)/f_v(u))\partial_u$ (`eq:Y_u`), $Y_v = (g_v(v)/g_u(v))\partial_v$ (`eq:Y_v`), and every constant-coefficient linear combination satisfy the linearized phase-plane symmetry condition wherever $f_v(u) \neq 0$ and $g_u(v) \neq 0$, and $Y_u \cdot Y_v = 0$.
   - **Theorem 2 (`thm:interpretation_separable_symmetries`)**: canonical coordinates $(s_u(u), v)$ and $(s_v(v), u)$, infinitesimal and finite energy-translation laws $\Gamma_{2,\varepsilon}^u : H \mapsto H - \varepsilon$ and $\Gamma_{2,\varepsilon}^v : H \mapsto H + \varepsilon$ (`eq:Gamma_u_v`), disjointness of distinct energy level sets (non-triviality on solution curves), invariance of phase-plane solution trajectories under canonical-coordinate shifts, and Section 4 transitivity across internal-energy values in the range of $s_u$ or $s_v$.
   - Simplified $h(u, v) = 1$ lifting equation (`Input/phase_plane_symmetries.tex:134`) and general first-integral lift theorems for $\xi(t, u, v) = \Phi(u, H(u, v))$ and $\xi(t, u, v) = \Psi(v, H(u, v))$.

3. **Three Biological Models and Figures 1–3 (`BiologicalOscillator.lean`, `LotkaVolterra.lean`, `LotkaVolterraLifts.lean`, `SIRModel.lean`)**:
   - **Canonical biological oscillator (Section 3.1, Figure 1)**: Cartesian-to-polar equivalence via `polarCoord.symm` (`eq:biological_oscillator`, `eq:polar_coordinates`, `eq:oscillator`), closed-form trajectories and unit-circle limit cycle, conserved internal energy $H_{\mathrm{Osc}} = \ln \sigma - \ln \lvert 1 - \sigma \rvert - \theta/\lambda$, orthogonal generators $Y_\theta^{\mathrm{Osc}} = \lambda \partial_\theta$ and $Y_\sigma = \sigma(1-\sigma)\partial_\sigma$ (`eq:oscillator_symmetries`), explicit finite flows $\Gamma_{2,\varepsilon}^{\mathrm{Osc},\theta}$ and $\Gamma_{2,\varepsilon}^{\mathrm{Osc},\sigma}$, arbitrary differentiable time-domain lifts $X_\theta^{\mathrm{Osc}}$ and $X_\sigma^{\mathrm{Osc}}$ (`eq:osc_lift_angle`, `eq:osc_lift_radius`), and Figure 1 trajectory/symmetry witnesses ($\lambda = 1$, $\varepsilon = \pi/6$ and $\varepsilon = 3/4$).
   - **Lotka–Volterra predator–prey model (Section 3.2, Figure 2)**: positive internal energy $H_{\mathrm{LV}}(u, v) = \alpha(u - \ln u) + v - \ln v \ge 1 + \alpha$ and reversed energy shifts (Footnote 1), orthogonal generators $Y_u^{\mathrm{LV}}$ and $Y_v^{\mathrm{LV}}$ (`eq:Y_LV`), Lambert $W_0$ and $W_{-1}$ point transformations (`eq:Gamma_u_LV`, `eq:Gamma_v_LV`) together with singularity domain bounds at $u = 1$ and $v = 1$, species extrema $(u_{\min}, u_{\max}, v_{\min}, v_{\max})$ and their strict monotonicity in $H_{\mathrm{LV}}$, parametric-integral time-domain lifts $X_u^{\mathrm{LV}}$ and $X_v^{\mathrm{LV}}$ on both real Lambert-$W$ branches, and Figure 2 witnesses ($\alpha = 1$, $\varepsilon = 1/2$).
   - **SIR epidemic model (Section 3.3, Figure 3)**: conserved internal energy $H_{\mathrm{SIR}}(S, I) = I + S - \rho \ln S$, orthogonal generators $Y_S^{\mathrm{SIR}} = \frac{S}{\rho - S}\partial_S$ and $Y_I^{\mathrm{SIR}} = \partial_I$ (`eq:SIR_symmetries`), Lambert $W_0$ and $W_{-1}$ flows (`eq:Gamma_S_SIR`, `eq:Gamma_I_SIR`), peak-infection and final/initial susceptible observables $(I_{\max}, S_{\min}, S_{\max})$, time-domain lifts $X_S^{\mathrm{SIR}}$ and $X_I^{\mathrm{SIR}}$ (with the sign correction for `eq:SIR_I_lift` documented in `## Formalization Notes`), and Figure 3 witnesses ($\rho = 1$, $\varepsilon = 1/2$).

## File Layout

| File | Contents |
| :--- | :--- |
| `Papers/arxiv_2302_10053/` | Root entry point re-exporting all seven submodules |
| `Papers/arxiv-2302.10053/PlanarODE.lean` | Autonomous two-state ODEs, `IsIntegralCurve` bridge, phase-plane ODE, parametric interval integrals |
| `Papers/arxiv-2302.10053/LieSymmetry.lean` | Time-domain and phase-plane prolongations, linearized symmetry conditions, canonical coordinates, lifting condition |
| `Papers/arxiv-2302.10053/SeparableSymmetries.lean` | Separable internal energy, Theorem 1 (`thm:separable`), Theorem 2 (`thm:interpretation_separable_symmetries`), $h = 1$ lifting |
| `Papers/arxiv-2302.10053/BiologicalOscillator.lean` | Section 3.1 & Figure 1 canonical biological oscillator in Cartesian and polar coordinates |
| `Papers/arxiv-2302.10053/LotkaVolterra.lean` | Section 3.2 Lotka–Volterra predator–prey symmetries, Lambert-$W$ flows, and extrema |
| `Papers/arxiv-2302.10053/LotkaVolterraLifts.lean` | Section 3.2 & Figure 2 Lotka–Volterra parametric-integral time-domain symmetry lifts and witnesses |
| `Papers/arxiv-2302.10053/SIRModel.lean` | Section 3.3 & Figure 3 SIR epidemic symmetries, observables, time lifts, and `eq:SIR_I_lift` sign note |
| `Papers/arxiv-2302.10053/formalization.yaml` | Machine-readable package metadata (`v0.4`) |

## Verification

Build and audit under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2302_10053'
```
