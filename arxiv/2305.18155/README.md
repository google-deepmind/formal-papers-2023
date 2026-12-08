# Dynamical Symmetries in the Non-Equilibrium Dynamics of the Directed Spherical Model

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

- **Title**: *Dynamical symmetries in the non-equilibrium dynamics of the directed spherical model*
- **Authors**: Malte Henkel and Stoimen Stoimenov
- **Preprint / Journal**: [`arXiv:2305.18155v2`](https://arxiv.org/abs/2305.18155) (`cond-mat.stat-mech`, `hep-th`, `math-ph`, `math.MP`), published in *Nuclear Physics B* **997**, 116379 (2023), DOI [`10.1016/j.nuclphysb.2023.116379`](https://doi.org/10.1016/j.nuclphysb.2023.116379)

All Lean declarations in `Papers/arxiv_2305_18155/` live strictly inside `namespace Papers.arxiv_2305_18155` under [`Papers/arxiv_2305_18155/`](Papers/arxiv_2305_18155/).

## Source & Attribution

- **Title**: *Dynamical symmetries in the non-equilibrium dynamics of the directed spherical model*
- **Author(s)**: Malte Henkel, Stoimen Stoimenov
- **Copyright**: Copyright © 2023 Malte Henkel, Stoimen Stoimenov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.18155 (`arXiv:2305.18155v2`); DOI: https://doi.org/10.1016/j.nuclphysb.2023.116379; Nucl. Phys. B997, 116379 (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Inventory

This formalization covers all mathematical constructions, asymptotic derivations, Fourier-space Lie representations, two-point Ward identities, scaling regimes, and symmetry comparisons in `stoimenov12b_spherical.tex` (`arXiv:2305.18155v2`):

1. **Core Definitions (`Defs.lean`)**:
   - Directed lattice dispersion `dispOmega`, symmetric dispersion `dispOmegaSymm`, preferred-direction bias `preferredBias`, and low-momentum expansion `lowMomentumOmega` (`eqs. (5), (18)`).
   - Long-range initial correlator `initCorrSpace`, 1D Brillouin-zone Fourier transform `initCorrFourier1D`, small-momentum form `initCorrSmallMom`, and Kummer prefactor `kummerInitCoeff` (`eqs. (10), (A.4)–(A.5)`).
   - Spherical constraint Volterra equation `IsVolterraSol`, auxiliary functions `auxF`, `auxA` and Brillouin integrals `brillouinAuxF`, `brillouinAuxA`, moments `momentF`, `momentA`, critical temperature `criticalTemp`, magnetisation squared `magnetisationSq`, and scaling exponent `digammaExp` (`eqs. (7)–(12), (A.3), (A.7), (A.10)–(A.15)`, Tables A1–A2).
   - Scaling forms `mcRespFourier`, `msRespFourier`, `msAutoResp`, `corrInitFourier`, `corrThermFourier`, relevance condition `isInitialNoiseRelevant`, Figure 2 shaded region `fig2ShadedRegion`, and differential Ward operators `mcGenOp`, `msGenOp`.

2. **Spherical Constraint & Appendix A Asymptotics (`BrillouinIntegrals.lean`, `MomentsAndBounds.lean`, `VolterraEquation.lean`, `SmallPLaplace.lean`, `SupercriticalPole.lean`, `RenewalTheory.lean`, `SubcriticalAsymptotics.lean`, `RenewalAndSubcritical.lean`, `CriticalAsymptotics*.lean`)**:
   - Modified Bessel and confluent hypergeometric representations `brillouinAuxF_eq_auxF`, `brillouinAuxA_eq_auxA`, and initial correlator Fourier inversion `initCorrFourier_eq_initCorrSpace` (`eqs. (9), (A.4)–(A.6)`).
   - Global existence, uniqueness, positivity, and exponential bounds `existsUnique_volterraSol`, `volterraSol_bounds`, equivalence with the Brillouin-zone spherical constraint `sphericalConstraint_iff_volterra`, and Laplace identity `realLaplaceTransform_volterra` (`eqs. (8), (10), (A.1)`).
   - Small-$p$ Laplace expansions for $\overline{f}(p)$ and $\overline{A}(p)$ across all dimensional regimes $d > 2$, $-1 < \alpha < 0$ (`SmallPLaplace.lean`, `Table A1`).
   - Supercritical simple pole $p_0 > 0$ (`existsUnique_supercritical_pole`, `tendsto_supercritical_pole_residue`, `tendsto_exp_neg_mul_volterra_atTop`, `eqs. (A.8)–(A.9)`), subcritical algebraic decay `tendsto_volterra_below_tc` (`eq. (A.14)`), mean-field critical limit `tendsto_volterra_tc_high_dim` for $d > 4$ via continuous key renewal theory `renewal_limit_of_volterra`, and Abate–Whitt / Dini–Fourier contour inversion with Hardy–Littlewood Tauberian asymptotics `tendsto_volterra_tc_low_dim` ($2 < d < 2 - \alpha$) and `tendsto_volterra_tc_mid_dim` ($2 - \alpha < d < 4$) (`eq. (A.12)`, `Table A2`).

3. **Time-Space Responses, Correlators & Scaling Limits (`ScalingLimitsResponse.lean`, `ResponseFourierInversion.lean`, `CorrelatorFourierTransform.lean`, `CorrelatorRelevance.lean`, `ScalingLimits.lean`)**:
   - Momentum-space meta-conformal and meta-Schrödinger response limits `tendsto_twoTimeResp_metaConformal_*`, `tendsto_twoTimeResp_metaSchrodinger_*` (`eqs. (19), (21)`) and direct-space Schwartz Fourier inversions `mcRespFourier_schwartz_pairing`, `msRespFourier_schwartz_pairing` (`eqs. (20), (22)`).
   - Distributional Fourier transform `schwartz_rpow_abs_fourier_pairing` and positivity `corrInitDirectNormConst_pos` for $C_{(0)}$ (`eqs. (29)–(30)`).
   - Thermal-noise Kummer integral `integral_exp_mul_rpow_eq_confluentHypergeometric` (`eq. (23)`), relevance classification across $T \le T_c(d)$, Figure 2 shaded region equivalence `mem_fig2ShadedRegion_iff_relevant` (`eq. (24)`), initial-noise scaling limits `tendsto_twoTimeCorr_initRelevant_metaConformal` and `tendsto_twoTimeCorr_initRelevant_metaSchrodinger` (`eqs. (28)–(31)`), and thermal-noise scaling limits `tendsto_twoTimeCorr_thermRelevant_metaSchrodinger` and `tendsto_confluentHypergeometric_metaConformal` (`eq. (32)`).

4. **Dynamical Lie Representations, Ward Identities & Symmetry Comparison (`TranslationFourier.lean`, `WardOperators.lean`, `MetaConformalWard.lean`, `MetaSchrodingerWard.lean`, `LieRepresentations.lean`, `TableOneOperators.lean`, `SymmetryComparison.lean`, `Errata.lean`)**:
   - Table 1 coordinate groups, invariant Schrödinger operators, Galilean covariance, and continuum spherical equation of motion (`TableOneOperators.lean`).
   - 1D Fourier correspondence rules on Schwartz space (`LieRepresentations.lean`), spatial translation delta identity `spatialTranslation_fourier_delta` (`TranslationFourier.lean`), abstract 6D meta-conformal `MetaConformalAlg` and 9D meta-Schrödinger `MetaSchrodingerAlg` Lie algebras, ageing similarity conjugation `ageingScale2` / `ageingScale3`, and faithful Lie homomorphisms `mcRepHom`, `msRepHom` (`eqs. (33)–(36)`).
   - Complete two-point Ward PDE reductions and uniqueness (`mcTwoPtWard_ageingFinal_covariant`, `mcTwoPtWard_stdFinal_covariant`, `msTwoPtWardRadial_covariant`, `msTwoPtWard_covariant`, `eqs. (37)–(49)`).
   - Symmetry comparison (`SymmetryComparison.lean`): meta-Schrödinger covariance and parameter uniqueness for the two-time response (`msRespFourier_satisfies_msTwoPtWardRadial`, `msResp_params_unique`, `Sec. 5.1`), meta-conformal covariance and parameter uniqueness for the initial-noise correlator (`corrInitFourier_satisfies_mcTwoPtWard`, `corrInit_params_unique`, `Sec. 5.2`), no-go theorem for meta-conformal covariance of the thermal correlator with identical scaling operators (`corrThermFourier_not_mcIdentical`, `corrThermFourier_tc_not_mcIdentical`), and the three Figure 1 momentum-scaling regimes (`fig1_diffusive_zeroBias`, `fig1_diffusive_nonzeroBias_im_bound`, `fig1_metaSchrodinger_regime`, `fig1_metaConformal_regime`, `Sec. 6`).

## Formalization Notes

During formal verification of `stoimenov12b_spherical.tex` (`arXiv:2305.18155v2`), nine minor local algebraic/analytic discrepancies were identified in the source text. In each case, `Papers/arxiv_2305_18155/Errata.lean` (and the corresponding upstream modules) provides both a formal counterexample to the literal printed expression and a verified sharp repair preserving all downstream results:

1. **Meta-Schrödinger direct-space response prefactor (`stoimenov12b_spherical.tex:492`, eq. (22))**:
   - *Printed*: $\frac{\pi^{1/2}}{v} R^{[\mathrm{ms}]}(t, s)$.
   - *Formalization*: Integrating $\frac{1}{2\pi} \int_{\mathbb{R}} dq_1\, e^{\mathrm{i} q_1 (r_1 - 2v(t-s))} = \frac{1}{2v(t-s)} \delta\!\left(\frac{r_1}{2v(t-s)} - 1\right)$ against the $(d-1)$-dimensional transverse Gaussian $(4\pi(t-s))^{-(d-1)/2} e^{-\vec{r}_\perp^2/(4(t-s))}$ while $R^{[\mathrm{ms}]}(t,s) = (4\pi s)^{-(d+1)/2} (t/s - 1)^{-(d+1)/2} (t/s)^{-\digamma/2}$ carries an extra factor $(4\pi(t-s))^{-1}$ yields the exact prefactor $\frac{2\pi}{v}$. Proved in `Papers.arxiv_2305_18155.erratum1_eq22_counterexample` and `Papers.arxiv_2305_18155.erratum1_eq22_repair` (see also `Papers.arxiv_2305_18155.msRespFourier_schwartz_pairing`).

2. **Convergence domain of the thermal-noise Kummer integral (`stoimenov12b_spherical.tex:504-515`, eq. (23))**:
   - *Printed*: $\int_0^s d\tau\, e^{2\vec{q}_\perp^2 \tau} \tau^\digamma = \frac{s^{1+\digamma}}{1+\digamma} {}_1\mathrm{F}_1(1+\digamma, 2+\digamma; 2\vec{q}_\perp^2 s)$ is written without restricting $1 + \digamma > 0$.
   - *Formalization*: At criticality $T = T_c(d)$ ($d > 2$, $-1 < \alpha < 0$), $1 + \digamma > 0$ holds across all regimes (`Papers.arxiv_2305_18155.one_add_digammaExp_tc_pos`), whereas in the ordered phase $T < T_c(d)$ one has $\digamma = -(d+\alpha)/2$, so for $d + \alpha \ge 2$ (e.g., $d = 3, \alpha = -1/2, T = 0$, where $1 + \digamma = -1/4$) the integral diverges at $\tau = 0$. Proved in `Papers.arxiv_2305_18155.erratum2_eq23_kummer_divergent_counterexample` and `Papers.arxiv_2305_18155.erratum2_eq23_kummer_repair`.

3. **Non-degeneracy hypothesis for special conformal Ward constraints (`stoimenov12b_spherical.tex:756-757`, eq. (38))**:
   - *Printed*: Covariance under $X_1$ and $Y_1$ unconditionally forces $\delta_a = \delta_b$ and $\gamma_a = \gamma_b$.
   - *Formalization*: The special conformal Ward equations yield $(\gamma_a + \gamma_b - \beta)(\delta_a - \delta_b) = 0$ and $(\gamma_a + \gamma_b - \beta)(\gamma_a - \gamma_b) = 0$, which imply $\delta_a = \delta_b$ and $\gamma_a = \gamma_b$ provided $\gamma_a + \gamma_b \ne \beta$; along $\gamma_a + \gamma_b = \beta$, unequal operators (such as $\beta = 2$, $(\delta_a, \gamma_a, \xi_a) = (1, 2, 0)$, $(\delta_b, \gamma_b, \xi_b) = (0, 0, 0)$) satisfy all Ward identities. Proved in `Papers.arxiv_2305_18155.erratum3_condx1_counterexample` and `Papers.arxiv_2305_18155.erratum3_condx1_repair`.

4. **Sign in the meta-Schrödinger dilatation Ward identity (`stoimenov12b_spherical.tex:807`, eq. (42))**:
   - *Printed*: $\bigl(\tau\partial_\tau - q_a\partial_{q_a} - \frac{p_a}{2}\partial_{p_a} + \delta_a + \delta_b + \frac{3}{2}\bigr) f(\tau, q_a, p_a) = 0$.
   - *Formalization*: Summing $X_0 = -t\partial_t + q\partial_q + \frac{p}{2}\partial_p - \delta + \frac{3}{2}$ over two fields and integrating out $q_b, p_b$ against $\delta(q_a+q_b)\delta(p_a+p_b)$ flips the constant term from $+\frac{3}{2}$ to $-\frac{3}{2}$, matching the exact exponent $-\delta_a - \delta_b + (\gamma_a + \gamma_b)/\beta + \frac{1}{2}$ in eq. (46). Proved in `Papers.arxiv_2305_18155.erratum4_dynmetasch_counterexample` and `Papers.arxiv_2305_18155.erratum4_dynmetasch_repair`.

5. **Sign of $\xi_1 = -\xi_2$ in the meta-Schrödinger response comparison (`stoimenov12b_spherical.tex:876`, eq. (50))**:
   - *Printed*: $\xi_1 = -\xi_2 = \frac{\digamma}{2}$.
   - *Formalization*: Matching $(s/t)^{\digamma/2}$ in eq. (21) with $t_a^{\xi_1} t_b^{\xi_2}$ ($t_a = t, t_b = s$) requires $\xi_1 = -\xi_2 = -\frac{\digamma}{2}$, in agreement with Section 6 eq. (56) (`stoimenov12b_spherical.tex:972`). Proved in `Papers.arxiv_2305_18155.erratum5_sec51_xi_sign_counterexample` and `Papers.arxiv_2305_18155.erratum5_sec51_xi_sign_repair`.

6. **Scaling dimension $\delta$ for the subcritical meta-conformal correlator (`stoimenov12b_spherical.tex:984`, eq. (57))**:
   - *Printed*: $\delta = \frac{1 + \aleph}{4}$ for $T < T_c(d)$ with $\aleph = \alpha + 1 \in (0, 1)$.
   - *Formalization*: Matching Section 5.2 eq. (53) (`stoimenov12b_spherical.tex:908`), $\delta = \frac{1 + \alpha}{2} = \frac{\aleph}{2}$ so that $-2\delta + 2\gamma/\beta = 0$. Proved in `Papers.arxiv_2305_18155.erratum6_sec6_delta_counterexample`, `Papers.arxiv_2305_18155.erratum6_sec6_delta_counterexample_half`, and `Papers.arxiv_2305_18155.erratum6_sec6_delta_repair`.

7. **Dimension exponent in the algebraic amplitude of $\overline{f}(p)$ (`stoimenov12b_spherical.tex:1140, 1143`, Table A1)**:
   - *Printed*: $(8\pi)^{-1/2} \Gamma(1 - d/2) p^{d/2 - 1}$ for $2 < d < 4$.
   - *Formalization*: Retaining the $d$-dimensional factor from eq. (A.3) (`stoimenov12b_spherical.tex:1061`), the coefficient is $(8\pi)^{-d/2} \Gamma(1 - d/2) p^{d/2 - 1}$. Proved in `Papers.arxiv_2305_18155.erratum7_tableA1_ampF_counterexample` and `Papers.arxiv_2305_18155.erratum7_tableA1_ampF_repair`.

8. **Gamma denominators in the critical Laplace inversion (`stoimenov12b_spherical.tex:1198-1199`, eq. (A.12))**:
   - *Printed*: $\Gamma(1 + \alpha/2)$ for $2 < d < 2 - \alpha$ and $\Gamma(2 - d/2)$ for $2 - \alpha < d < 4$.
   - *Formalization*: From $\mathcal{L}\{t^{\nu - 1}\}(p) = \Gamma(\nu) p^{-\nu}$, inverting $p^{\alpha/2} = p^{-(-\alpha/2)}$ gives denominator $\Gamma(-\alpha/2)$ and inverting $p^{1 - d/2} = p^{-(d/2 - 1)}$ gives denominator $\Gamma(d/2 - 1)$. Proved in `Papers.arxiv_2305_18155.erratum8_eqA12_low_gamma_counterexample`, `Papers.arxiv_2305_18155.erratum8_eqA12_mid_gamma_counterexample`, `Papers.arxiv_2305_18155.erratum8_eqA12_low_laplace_repair`, and `Papers.arxiv_2305_18155.erratum8_eqA12_mid_laplace_repair`.

9. **Gamma denominator in the subcritical Laplace inversion (`stoimenov12b_spherical.tex:1217`, eq. (A.14))**:
   - *Printed*: $\frac{a_\alpha}{M^2 \Gamma(1 + (d+\alpha)/2)} t^{-(d+\alpha)/2}$.
   - *Formalization*: Inverting $p^{(d+\alpha)/2 - 1} = p^{-(1 - (d+\alpha)/2)}$ yields denominator $\Gamma(1 - (d+\alpha)/2)$, which is negative (giving a strictly positive amplitude since $a_\alpha < 0$), whereas $\Gamma(1 + (d+\alpha)/2) > 0$ would make the amplitude negative. Proved in `Papers.arxiv_2305_18155.erratum9_eqA14_gamma_counterexample` and `Papers.arxiv_2305_18155.erratum9_eqA14_gamma_repair`.

In addition, `Papers/arxiv_2305_18155/Errata.lean` establishes unconditional joint-hypothesis non-vacuity witnesses across all three temperature regimes in $d = 3$: `Papers.arxiv_2305_18155.nonvacuity_volterra_critical_3d`, `Papers.arxiv_2305_18155.nonvacuity_volterra_subcritical_3d`, and `Papers.arxiv_2305_18155.nonvacuity_volterra_supercritical_3d`.
