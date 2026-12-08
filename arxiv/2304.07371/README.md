# Nonergodic Brownian Oscillator: High-Frequency Response (`arXiv:2304.07371v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of
Alex V. Plyukhin, *"Nonergodic Brownian oscillator: High-frequency response"*, `arXiv:2304.07371v1`
(Phys. Rev. E 107, 044107, 2023).

## Source & Attribution

- **Title**: *Nonergodic Brownian oscillator: High-frequency response*
- **Author(s)**: Alex V. Plyukhin
- **Copyright**: Copyright © 2023 Alex V. Plyukhin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.07371 (`arXiv:2304.07371v1`); DOI: https://doi.org/10.1103/PhysRevE.107.044107; Phys. Rev. E 107, 044107 (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized mathematical scope**: All analytical definitions, integral identities, Laplace
  transforms, integro-differential equation existence and uniqueness theorems, special-configuration
  closed forms and Hankel large-time asymptotics, general ergodic ($\omega \le \omega_c$) and
  nonergodic ($\omega > \omega_c$) high-frequency ($\Omega \ge \omega_0$) response decompositions,
  monotonicity/positivity properties, asymptotic limits, and Appendix partial-fraction derivations
  across Sections 2–6 and the Appendix of `arXiv:2304.07371v1` are formalized.
- **Descriptive remarks outside formal scope**: Numerical simulation plots (Figs. 1–3) and the
  qualitative concluding remark in Section 7 regarding Cauchy principal value extensions to low
  driving frequencies ($\Omega < \omega_0$) are illustrative/future-work commentary rather than
  proved statements in the source paper.

## Formalization Notes

Three minor typographical slips in the compiled LaTeX source `paper.tex`
(`arXiv:2304.07371v1`) were identified during formalization and are verified with compiling
counterexamples and sharp repairs:

1. **Green's function Bessel argument at $\omega = \omega_c$ (`paper.tex:364`, Section 3)**:
   - *Source expression*: $G(t) = \frac{2}{\omega_0}\,J_1(\omega t)$ (where $\omega = \omega_c = \omega_0 / \sqrt{2}$).
   - *Verification & repair*: According to Eq. (15) (`paper.tex:341`), the critical Green's function is $G(t) = \frac{2}{\omega_0}\,J_1(\omega_0 t)$, which is used consistently in Eq. (18) (`paper.tex:373-378`). At $(\omega_0, t) = (1, 1)$, $J_1(1/\sqrt{2}) < J_1(1)$, so $\frac{2}{\omega_0}J_1(\omega_c t) \neq G(t)$.
   - *Lean declarations*: `Papers.arxiv_2304_07371.critical_green_besselJ_omega_ne` refutes the printed $\omega t$ expression at $(\omega_0, t) = (1, 1)$; `Papers.arxiv_2304_07371.ergodicGreen_special_critical` and `Papers.arxiv_2304_07371.avgDisplacement_quasiResonance` prove the sharp critical Green's function and downstream quasi-resonance response.

2. **Green's function Bessel identity at $\omega = \omega_0 / 2$ (Eq. (19), `paper.tex:427`, Section 4)**:
   - *Source expression*: $G(t) = G_e(t) = \frac{2}{\omega_0}\bigl[J_1(\omega_0 t) + J_2(\omega_0 t)\bigr] = \frac{8}{\omega_0^2 t} J_2(\omega_0 t)$.
   - *Verification & repair*: By the Bessel recurrence $J_{\nu-1}(z) + J_{\nu+1}(z) = \frac{2\nu}{z} J_\nu(z)$ at $\nu = 2$, $z = \omega_0 t$ ($t \neq 0$), the second term inside the bracket is $J_3(\omega_0 t)$ rather than $J_2(\omega_0 t)$, matching the $J_3$ convolution integral evaluated immediately afterward (`paper.tex:435-444`):
     $$G(t) = \frac{2}{\omega_0}\bigl[J_1(\omega_0 t) + J_3(\omega_0 t)\bigr] = \frac{8}{\omega_0^2 t} J_2(\omega_0 t).$$
   - *Lean declarations*: `Papers.arxiv_2304_07371.erratum_aux2_counterexample` and `Papers.arxiv_2304_07371.erratum_aux2_greenFn_counterexample` refute the printed identity at $(\omega_0, t) = (1, 1)$; `Papers.arxiv_2304_07371.ergodicGreen_special_half_all` and `Papers.arxiv_2304_07371.special_half_green_besselJ_one_add_three` prove the sharp identity, and the downstream response Eq. (22) (`avgDisplacement_special_half`) holds unchanged.

3. **Apparent singularity in the nonergodic steady-state amplitude (Eqs. (32)–(33), `paper.tex:678-685`, Section 6)**:
   - *Source expression* (Eq. (32)):
     $$A = \frac{2(4\lambda^2 - 1)\bigl(\Lambda^2 - \Lambda\sqrt{\Lambda^2 - 1}\bigr) - 4\lambda^2}{(4\lambda^2 - 1)(4\lambda^4 - 4\lambda^2\Lambda^2 + \Lambda^2)},$$
     together with the surrounding prose remark that both the numerator and denominator vanish at $\Lambda = \Lambda_0 = \frac{4\lambda^4}{4\lambda^2 - 1}$ (`paper.tex:678`).
   - *Verification & repair*: Rewriting the second factor in the denominator of Eq. (32) as $4\lambda^4 - (4\lambda^2 - 1)\Lambda^2$, its positive root for $\lambda > \lambda_c = 1/\sqrt{2}$ is $\Lambda_0 = \omega_*/\omega_0 = \frac{2\lambda^2}{\sqrt{4\lambda^2 - 1}}$ rather than its square $\frac{4\lambda^4}{4\lambda^2 - 1}$ (which omits the square root in the denominator; e.g., at $\lambda = 1$, neither factor vanishes at $\Lambda = 4/3$, whereas both vanish at $\Lambda_0 = 2/\sqrt{3}$). At $\Lambda = \Lambda_0$, the singularity is removable with finite positive limit (Eq. (33)):
     $$A(\lambda, \Lambda_0) = \lim_{\Lambda \to \Lambda_0} A(\lambda, \Lambda) = \frac{1}{2\lambda^2(4\lambda^2 - 1)(2\lambda^2 - 1)}.$$
   - *Lean declarations*: `Papers.arxiv_2304_07371.steadyAmplitude_eq_of_gt_critical_ne`, `Papers.arxiv_2304_07371.steadyAmplitude_eq_of_gt_critical_critDriveRatio`, `Papers.arxiv_2304_07371.tendsto_steadyAmplitude_critDriveRatio`, `Papers.arxiv_2304_07371.steadyAmplitude_strictAntiOn_of_gt_critical`, and `Papers.arxiv_2304_07371.erratum_amp4_nonsingular_at_sq_ratio` (in `NonergodicAmplitude.lean`).

## Module Map

| Module | Contents |
| :--- | :--- |
| [`Papers/arxiv_2304_07371/`](Papers/arxiv_2304_07371/) | Umbrella module re-exporting all formalization submodules. |
| [`Papers/arxiv_2304_07371/Defs.lean`](Papers/arxiv_2304_07371/Defs.lean) | Characteristic frequencies ($\omega_c, \lambda, \lambda_c, \Lambda$), dissipation kernel $K(t)$, spectral density $\rho(\nu)$, Laplace transforms, Green's function $G(t)$, localized mode $(G_0, \omega_*)$, response functionals $q_e, q_{ne}, q$, steady amplitude $A$, transient $\varphi$, and `SatisfiesAveragedGLE`. |
| [`Papers/arxiv_2304_07371/Prelims.lean`](Papers/arxiv_2304_07371/Prelims.lean) | Dimensionless frequency comparisons, piecewise spectral density evaluations, localized-mode positivity and cutoff inequalities, and response decompositions. |
| [`Papers/arxiv_2304_07371/KernelAndGreen.lean`](Papers/arxiv_2304_07371/KernelAndGreen.lean) | Bessel and Poisson cosine representations of $K(t)$, global maximum $|K(t)| \le K(0)$, $O(t^{-3/2})$ decay, special closed forms of $G(t)$ at $\omega = \omega_0 / 2$ and $\omega = \omega_c$, and Riemann–Lebesgue decay $G_e(t) \to 0$. |
| [`Papers/arxiv_2304_07371/GreenRegularity.lean`](Papers/arxiv_2304_07371/GreenRegularity.lean) | Ergodic denominator positivity, continuity and boundedness of $G_e(t)$, and $C^2$ regularity with derivative bounds for $G(t)$. |
| [`Papers/arxiv_2304_07371/GreenRegularityAndSpectral.lean`](Papers/arxiv_2304_07371/GreenRegularityAndSpectral.lean) | Cosine transform $\int_0^\infty K(t)\cos(\nu t)\,dt = \rho(\nu)$ (Eq. (3)). |
| [`Papers/arxiv_2304_07371/LaplaceAndSpectral.lean`](Papers/arxiv_2304_07371/LaplaceAndSpectral.lean) | Laplace transforms $\tilde K(s)$, $\tilde G(s)$, drive transform, and $\tilde q(s)$ (Eqs. (5), (6), (9)). |
| [`Papers/arxiv_2304_07371/GreenHomogGLE.lean`](Papers/arxiv_2304_07371/GreenHomogGLE.lean) | Causal convolution Leibniz differentiation rule, parity symmetries, $\dot G(0) = 1$, and homogeneous generalized Langevin equation for $G(t)$. |
| [`Papers/arxiv_2304_07371/AveragedGLE.lean`](Papers/arxiv_2304_07371/AveragedGLE.lean) | Proof that $q(t)$ solves the deterministic averaged GLE (Eq. (4)), exponential growth bounds on $(q, \dot q, \ddot q)$, and Laplace uniqueness on $[0, \infty)$. |
| [`Papers/arxiv_2304_07371/SpecialResponses.lean`](Papers/arxiv_2304_07371/SpecialResponses.lean) | Kapteyn and Bailey Bessel convolution integrals, Appendix Laplace partial fractions, quasi-resonance $O(\sqrt{t})$ bound, Hankel asymptotics, and unboundedness at $(\omega_c, \omega_0)$, incipient localized mode limit $\omega_* \to \omega_0$, and special ergodic response at $(\omega_0 / 2, \omega_0)$. |
| [`Papers/arxiv_2304_07371/ErgodicAmplitude.lean`](Papers/arxiv_2304_07371/ErgodicAmplitude.lean) | Ergodic ($\omega \le \omega_c$, $\Omega \ge \omega_0$) integrability/critical divergence, closed-form evaluation of $A(\lambda, \Lambda)$, positivity, and $A(1/2, 1) = 4$. |
| [`Papers/arxiv_2304_07371/ErgodicResponse.lean`](Papers/arxiv_2304_07371/ErgodicResponse.lean) | Transient $\varphi(t)$ integrability and critical divergence, ergodic decomposition into $A(\lambda, \Lambda)$ and $\varphi(t)$, recovery of $(\lambda = 1/2, \Lambda = 1)$, and convergence to $\pi$-phase-shifted steady state. |
| [`Papers/arxiv_2304_07371/NonergodicAmplitude.lean`](Papers/arxiv_2304_07371/NonergodicAmplitude.lean) | Nonergodic ($\omega > \omega_c$, $\Omega \ge \omega_0$) closed form of $A(\lambda, \Lambda)$ and continuous extension at $\Lambda_0 = 2\lambda^2/\sqrt{4\lambda^2 - 1}$, positivity, and strict monotonicity in $\Lambda$. |
| [`Papers/arxiv_2304_07371/NonergodicResponse.lean`](Papers/arxiv_2304_07371/NonergodicResponse.lean) | Nonergodic decomposition $q = q_e + q_{ne}$, off-resonance uniform boundedness of $q_{ne}$ and total $q$, transient decay $q_e(t) - q_{st}(t) \to 0$, and unbounded linear-in-$t$ resonance at $\Omega = \omega_*$. |

## Paper-to-Lean Correspondence

- **Model & Green's function (Section 2, `paper.tex:118-348`)**:
  - Dissipation kernel (Eq. (2)): `dissipationKernel`, `dissipationKernel_zero`,
    `dissipationKernel_eq_besselJ_one_div`, `dissipationKernel_eq_poisson`,
    `abs_dissipationKernel_le_zero`, `exists_abs_dissipationKernel_le_rpow`,
    `kernelLaplace_eq_integral`.
  - Spectral density (Eq. (3)): `spectralDensity`, `spectralDensity_eq_of_le`,
    `spectralDensity_eq_zero_of_gt`, `spectralDensity_eq_integral_dissipationKernel_mul_cos`.
  - Averaged GLE & Laplace transforms (Eqs. (4)–(7), (9)): `SatisfiesAveragedGLE`, `greenLaplace_eq`,
    `greenLaplace_eq_integral`, `greenFn_deriv_zero`, `greenFn_satisfies_homog_gle`,
    `avgDisplacement_satisfiesAveragedGLE`, `realLaplaceTransform_eq_responseLaplace_of_satisfiesAveragedGLE`,
    `eqOn_Ici_avgDisplacement_of_satisfiesAveragedGLE`, `exists_satisfiesAveragedGLE_exp_growth`.
  - Green's function & localized mode (Eqs. (11)–(15)): `criticalFreq`, `ergodicGreen`, `locModeAmp`,
    `locModeFreq`, `greenFn`, `locModeAmp_pos`, `locModeFreq_gt_cutoff`,
    `tendsto_ergodicGreen_atTop`, `ergodicGreen_special_half_all`, `ergodicGreen_special_critical`.
- **Critical configuration: Quasi-resonance & Appendix (Section 3 & Appendix, `paper.tex:351-417, 879-916`)**:
  - Kapteyn's integral & Appendix (Eq. (17), Eqs. (A1), (A3), (A4)):
    `kapteyn_integral_besselJ_one`, `appendix_laplace_besselJ_zero`, `appendix_laplace_besselJ_one`,
    `appendix_laplace_kapteyn`, `appendix_laplace_partial_fraction`,
    `hasDerivAt_inv_sqrt_one_add_sq`.
  - Quasi-resonance response (Eq. (18), `paper.tex:364`): `avgDisplacement_quasiResonance`,
    `exists_abs_avgDisplacement_quasiResonance_le_sqrt`,
    `exists_abs_avgDisplacement_quasiResonance_sub_cos_asymptotic_le`, `unbounded_quasiResonance`,
    `tendsto_locModeFreq_nhdsGT_criticalFreq`, `critical_green_besselJ_omega_ne`.
- **Special ergodic configuration (Section 4, `paper.tex:419-462`)**:
  - Bailey's integral & response (Eqs. (19), (22)):
    `bailey_integral_besselJ_three`, `bailey_integral_besselJ_three_eq_besselJ_two`,
    `avgDisplacement_special_half`, `tendsto_avgDisplacement_special_half_sub_steady`,
    `special_half_green_besselJ_one_add_three`, `erratum_aux2_counterexample`,
    `erratum_aux2_greenFn_counterexample`.
- **General ergodic configurations (Section 5, `paper.tex:467-615`)**:
  - Integrability & decomposition (Eqs. (23), (28)):
    `steadyAmplitude_integrable_of_le_critical`, `steadyAmplitude_not_integrable_critical`,
    `transientTerm_integrable_of_le_critical`, `transientTerm_not_integrable_critical`,
    `transientTerm_not_integrable_critical_witness`,
    `ergodicResponse_eq_steady_add_transient`, `avgDisplacement_eq_steady_pi_shift_of_le_critical`.
  - Amplitude & asymptotics (Eqs. (27), (29)):
    `steadyAmplitude_eq_of_le_critical`, `steadyAmplitude_pos_of_le_critical`,
    `steadyAmplitude_half_one`, `transientTerm_half_one`,
    `ergodicResponse_half_one_recovers_special`,
    `tendsto_transientTerm_atTop_of_le_critical`, `tendsto_transientTerm_atTop_of_lt_critical`,
    `tendsto_avgDisplacement_sub_steady_atTop_of_le_critical`,
    `tendsto_avgDisplacement_sub_steady_atTop_of_lt_critical`.
- **Nonergodic configurations (Section 6, `paper.tex:629-788`)**:
  - Ergodic part & removable singularity (Eqs. (30)–(33)):
    `ergodicResponse_eq_steady_add_transient_of_gt_critical`,
    `avgDisplacement_eq_steady_add_transient_add_nonergodic_of_gt_critical`,
    `steadyAmplitude_eq_of_gt_critical_ne`, `steadyAmplitude_eq_of_gt_critical_critDriveRatio`,
    `tendsto_steadyAmplitude_critDriveRatio`, `steadyAmplitude_pos_of_gt_critical`,
    `steadyAmplitude_strictAntiOn_of_gt_critical`, `tendsto_transientTerm_atTop_of_gt_critical`,
    `tendsto_ergodicResponse_sub_steady_atTop_of_gt_critical`,
    `erratum_amp4_nonsingular_at_sq_ratio`.
  - Nonergodic localized-mode response & resonance (Eqs. (34)–(35)):
    `nonergodicResponse_eq_of_ne`, `bddAbove_range_abs_nonergodicResponse_of_ne`,
    `bddAbove_range_abs_avgDisplacement_of_ne`,
    `nonergodicResponse_eq_of_eq`, `unbounded_resonance_at_locModeFreq`.
