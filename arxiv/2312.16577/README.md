# Formalization of `arXiv:2312.16577v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of G. N. Koutsokostas, S. Sypsas, O. Evnin, T. P. Horikis, and D. J.
Frantzeskakis, *Nonlinear instability and solitons in a self-gravitating fluid*,
`arXiv:2312.16577v1` (`fluid14.tex`), proved under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The items below record typographical and algebraic discrepancies identified in the compiled source
`fluid14.tex` (`arXiv:2312.16577v1`) during formal verification,
together with the corresponding counterexample theorems and repaired declarations in
`Papers/arxiv_2312_16577/`.

1. **Second-harmonic coefficient of $\Phi_2$ (`fluid14.tex`, Eq. `\label{10c}`, line 728)**
   - **Printed formula**: The second-harmonic part of the second-order gravitational potential
     $\Phi_2$ is printed with prefactor $\frac{1}{6} k^4 (2k^2 - 3)$:
     $$\Phi_{2,\mathrm{paper}} = \frac{1}{6} k^4 (2k^2 - 3) A^2 e^{2i\theta} + \frac{2i}{k} \frac{\partial A}{\partial R} e^{i\theta} + \mathrm{c.c.}$$
   - **Note**: Substituting $\rho_2 = -\frac{2}{3} k^4 (2k^2 - 3) A^2 e^{2i\theta} + \mathrm{c.c.}$
     (`Eq. \label{10a}`, line 721) and $\Phi_{2,\mathrm{paper}}$ into the $j = 2$ Poisson equation
     $\partial_r^2 \Phi_2 - \rho_2 = h_2$ (`Eq. \label{7c}`, line 635) leaves a nonzero residual
     $-\frac{2}{3} k^4 (k^2 - 1)(2k^2 - 3) A^2 e^{2i\theta} + \mathrm{c.c.}$ whenever $k^2 \ne 1$,
     $2k^2 \ne 3$, and $A \ne 0$. Differentiating $e^{2i\theta}$ twice brings down $(2ik)^2 = -4k^2$,
     so matching $\rho_2$ requires dividing by $-4k^2$, giving prefactor $\frac{1}{6} k^2 (2k^2 - 3)$.
   - **Formalization**: `Papers.arxiv_2312_16577.erratum_eq_10c_poisson_residual` (`SecondOrderAndForcing.lean`)
     proves the exact nonzero Poisson residual of `paperSecondOrderPhi`, and `secondOrderPhi` /
     `secondOrder_solves_hierarchy` establish that the corrected coefficient $\frac{1}{6} k^2 (2k^2 - 3)$
     satisfies the full $j = 2$ perturbation system (`7a`)–(`7c`) and matches the reported cubic
     nonlinearity $\gamma(k)$ in `Eq. \label{gama}` (`SphericalNLSDerivation.lean`).

2. **Omitted term $-\rho_2 \partial_t u_1$ in the $O(\epsilon^3)$ momentum forcing $g_3$ (`fluid14.tex`, line 754)**
   - **Printed formula**: In the expansion of the Euler momentum equation at order $O(\epsilon^3)$,
     the right-hand side $g_3$ lists $-\rho_1 \partial_{T_1} u_1 - \rho_1 \partial_t u_2$ from
     $-\rho \partial_t u$, omitting $-\rho_2 \partial_t u_1$.
   - **Note**: Without $-\rho_2 \partial_t u_1$, removing $e^{i\theta}$ secular terms yields
     a shifted cubic nonlinearity coefficient whose numerator polynomial is $4k^4 - 11k^2 + 6$ instead
     of the printed $8k^4 - 21k^2 + 12$ in `Eq. \label{gama}` (line 777), differing by
     $-\frac{1}{3} k^4 (k^2 - 1)(2k^2 - 3) / \omega$.
   - **Formalization**: `Papers.arxiv_2312_16577.erratum_g3_missing_term_residual` (`SphericalNLSDerivation.lean`)
     proves that `paperThirdOrderForcingG` (`SecondOrderAndForcing.lean`) produces the shifted
     coefficient `paperGammaCoeff` and nonzero difference from `gammaCoeff`, whereas
     `thirdOrderForcingG` (including $-\rho_2 \partial_t u_1$) recovers the exact spherical NLS
     equation (`Eq. \label{NLS}`) with $\gamma(k)$ from `Eq. \label{gama}`
     (`thirdOrder_secular_coeff_eq_nls`).

3. **Temporal phase sign of the 1D bright $\mathrm{sech}$ soliton (`fluid14.tex`, Eq. `\label{sol1d}`, line 1182)**
   - **Printed formula**:
     $$A_{\mathrm{sol}}(R, T_2) = \sqrt{\frac{|\omega''|}{|\gamma|}} \eta\,\mathrm{sech}[\eta(R - R_0)] \exp(i\eta^2|\omega''|T_2).$$
   - **Note**: In the focusing regime $\omega'' < 0, \gamma < 0$, substituting
     $A_{\mathrm{sol}}$ into the 1D NLS equation $i\partial_{T_2} A + \frac{1}{2}\omega''\partial_R^2 A + \gamma |A|^2 A = 0$
     leaves a nonzero residual $-\frac{3}{2}\eta^2|\omega''|A_{\mathrm{sol}}$. The exact solution
     carries the phase $\exp(-\frac{i}{2}\eta^2|\omega''|T_2)$. (Consequently, the short-time damped
     profile in Eq. `\label{sol1ds}`, line 1282, also inherits the constant initial phase
     $\exp(i\eta^2|\omega''|T_0)$ from `sol1d` rather than $\exp(-\frac{i}{2}\eta^2|\omega''|T_0)$,
     though any fixed spatial profile $F(R)$ satisfies $\partial_{T_2}A + \frac{1}{T_2}A = 0$.)
   - **Formalization**: `Papers.arxiv_2312_16577.erratum_eq_sol1d_phase_residual` (`ExactSolitons1D.lean`)
     proves the nonzero residual of `paperBrightSoliton1D`, and `brightSoliton1D_solves_nls1D` verifies
     that `brightSoliton1D` solves the 1D NLS equation identically.

4. **Phase and numerator signs of the 1D Peregrine rational rogue wave (`fluid14.tex`, Eq. `\label{RW}`, lines 1199–1201)**
   - **Printed formula**:
     $$A_{\mathrm{RW}}(R, T_2) = \sqrt{\frac{|\omega''|}{|\gamma|}}\eta \left[1 - \frac{4(1 + 2i\eta^2|\omega''|T_2)}{1 + 4\eta^2(R - R_0)^2 + 4\eta^4|\omega''|^2 T_2^2}\right]\exp(i\eta^2|\omega''|T_2).$$
   - **Note**: With $\omega'' < 0, \gamma < 0$, the printed signs $+2i\eta^2|\omega''|T_2$ and
     $\exp(+i\eta^2|\omega''|T_2)$ yield a nonzero 1D NLS residual equal to
     $22\eta^3|\omega''|\sqrt{|\omega''|/|\gamma|} \ne 0$ at $(R, T_2) = (R_0, 0)$ for $\eta \ne 0$.
     The exact Peregrine solution uses $-2i\eta^2|\omega''|T_2$ and $\exp(-i\eta^2|\omega''|T_2)$.
   - **Formalization**: `Papers.arxiv_2312_16577.erratum_eq_rw_signs_residual` (`ExactSolitons1D.lean`)
     proves the nonzero residual of `paperPeregrineSoliton1D` at $(R_0, 0)$, and
     `peregrineSoliton1D_solves_nls1D` verifies that `peregrineSoliton1D` solves the 1D NLS equation
     everywhere.

5. **Dummy integration variable and phase factor in the adiabatic soliton (`fluid14.tex`, Eq. `\label{sol3d}`, line 1319)**
   - **Printed formula**:
     $$\exp\left\{i|\omega''| \int_{T_0}^{T_2} \eta_0^2 \left(\frac{T_0}{T_2}\right)^4 dT_2'\right\}.$$
   - **Discrepancies**:
     (a) The integrand writes the upper limit $T_2$ rather than the dummy variable $T_2'$. Evaluating
     the integral literally with $T_2$ held constant gives $|\omega''|(T_2 - T_0)\eta_0^2(T_0/T_2)^4$,
     which differs strictly from $|\omega''|\int_{T_0}^{T_2} \eta_0^2(T_0/T_2')^4\,dT_2'$ for
     $0 < T_0 < T_2$.
     (b) Inheriting the $+i|\omega''|$ phase convention of Eq. `\label{sol1d}`, the prefactor
     $+i|\omega''|$ has the opposite sign and twice the magnitude of the exact adiabatic phase rate
     $-\frac{i}{2}|\omega''|\eta(T_2)^2$, whose FTC primitive on $[T_0, T_2]$ is
     `adiabaticPhase` $= -\frac{1}{6}|\omega''|\eta_0^2 T_0(1 - (T_0/T_2)^3)$.
   - **Formalization**: `Papers.arxiv_2312_16577.erratum_eq_sol3d_phase_factor` (`SphericalSolitonDecay.lean`)
     proves both discrepancies on `paperAdiabaticPhase`, while `adiabaticPhase_hasDerivAt`,
     `adiabaticPhase_eq_integral`, and `adiabaticSphericalSoliton` formalize the exact FTC phase
     and long-time adiabatic soliton evolution.

## Source & Attribution

- **Title**: *Nonlinear instability and solitons in a self-gravitating fluid*
- **Author(s)**: G. N. Koutsokostas, S. Sypsas, O. Evnin, T. P. Horikis, D. J. Frantzeskakis
- **Copyright**: Copyright © 2023 G. N. Koutsokostas, S. Sypsas, O. Evnin, T. P. Horikis, D. J. Frantzeskakis (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.16577 (`arXiv:2312.16577v1`); DOI: https://doi.org/10.1002/mma.9912; Math. Meth. Appl. Sci. (2024), 1-17
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Formalizes all analytical models, multiscale perturbation derivations, dispersion and
  modulational instability criteria, growth-rate integrals, and exact/asymptotic soliton and rogue
  wave solutions in Sections 1–5 of `fluid14.tex` (`arXiv:2312.16577v1`), proved unconditionally
  under standard Lean axioms.
- Numerical plot illustrations in Figures 1–5 (`imomegagas.eps`, `omegadotdotgammagas.eps`,
  `imOmega2gas_3.eps`, `growthrategas.eps`, `omegadotdotovergammagas.eps`) are formalized
  analytically through the exact functional formulas, monotonicity, critical-point bounds, and
  asymptotic limits of $\mathrm{Im}\,\omega(k)$, $\omega''(k)$, $\gamma(k)$,
  $\mathrm{Im}\,\Omega(K, T_2)$, $F(w)$, and $|\omega''(k)/\gamma(k)|$.
- Verified source discrepancies in Equations `10c`, `g_3`, `sol1d`, `RW`, and `sol3d` (together
  with the inherited initial phase in `sol1ds`) are documented with compiling counterexamples and
  repaired declarations in `## Formalization Notes`.

## Module Map

| Module | Paper Section | Summary |
|:--- |:--- |:--- |
| `Papers/arxiv_2312_16577/` | Root umbrella | Re-exports all eleven paper modules under `Papers.arxiv_2312_16577`. |
| `Papers/arxiv_2312_16577/Model1DRiemann.lean` | Section 1 | 1D Euler–Poisson equations, conservation form, Riemann invariants, polytropic sound speed/density inversion, and 1D Jeans dispersion. |
| `Papers/arxiv_2312_16577/Model3DEquations.lean` | Sections 2–3 | Dimensional and dimensionless 3D isothermal Euler–Poisson equations (`1o`–`4o`, `1`–`4`), uniform equilibrium, linearization (`4a`–`4c`), and spherical radial operators (`P-r`). |
| `Papers/arxiv_2312_16577/Model3DJeans.lean` | Section 2 | Linearized 3D wave PDE (`leq`), dispersion $\omega^2 = \|\mathbf{k}\|^2 - 1$ (`ldrj`), Jeans growth rate $\mathrm{Im}\,\omega(k)$ (`Jgr`, `Fig. imoF`), and growing modes. |
| `Papers/arxiv_2312_16577/MultiscaleCoords.lean` | Section 3 | Slow multiscale coordinates (`var`), chain rules, radial curvature expansion, and order-by-order perturbation hierarchy (`7a`–`7c`, `eqrho`). |
| `Papers/arxiv_2312_16577/FirstOrderWaves.lean` | Section 3 | $O(\epsilon)$ carrier wave (`8a`–`8c`), $O(\epsilon^2)$ forcing (`9a`–`9c`), and group velocity $V = k/\omega = \omega'(k)$ (`vg`). |
| `Papers/arxiv_2312_16577/SecondOrderAndForcing.lean` | Section 3 | $O(\epsilon^2)$ harmonic fields (`10a`–`10c`) and $O(\epsilon^3)$ forcing terms (`f_3`, `g_3`, `h_3`) matched directly from the multiscale expansions. |
| `Papers/arxiv_2312_16577/SphericalNLSDerivation.lean` | Section 3 | Secular-term removal to the spherical NLS (`NLS`), dispersion $\omega''(k) = -1/\omega^3$ (`omdis`), nonlinearity $\gamma(k)$ (`gama`), and threshold $\alpha = \frac{1}{4}\sqrt{21+\sqrt{57}}$ (`Fig. omgamo`). |
| `Papers/arxiv_2312_16577/ModulationalInstability.lean` | Section 4 | Conformal reduction to `1DNLSb`, continuous-wave background (`bg`–`dtheta`), linearization (`dpsi`–`tdB`), mode ODE (`2ndovc`–`igr`), and band $1 < |k| < \alpha$ (`extens`). |
| `Papers/arxiv_2312_16577/ModulationalGrowth.lean` | Section 4 | Time-dependent growth rate $\mathrm{Im}(\Omega)$ (`ngr`, `Fig. imo2`), arrest time $T_2^{(c)}$, FTC integrated amplification $F(w)$ (`Fofw`), critical point $w_c \in (11.9, 12.1)$ (`Fig. gr`), $\lim_{w\to\infty} F(w) = 0$, and $k_{\mathrm{MI}}(k)$. |
| `Papers/arxiv_2312_16577/ExactSolitons1D.lean` | Section 5 | Focusing balance $|\omega''(k)/\gamma(k)|$ (`Fig. omgam`), 1D bright $\mathrm{sech}$ soliton (`sol1d`) with exponential decay, and Peregrine rogue wave (`RW`) with $3\times$ peak and algebraic localization. |
| `Papers/arxiv_2312_16577/SphericalSolitonDecay.lean` | Section 5 | Curvature residual on 1D solitons, short-/long-time term scaling, short-time $O(T_2^{-1})$ reduction (`AB`–`damp`, `sol1ds`), spherical $L^2$-mass balance, and long-time $O(T_2^{-2})$ adiabatic soliton (`sol3d`). |
