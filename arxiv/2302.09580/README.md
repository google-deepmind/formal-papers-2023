# Formalization of `arXiv:2302.09580`

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of the mathematical definitions, lemmas, propositions, theorems,
corollaries, and analytical kernel properties in Dionissios T. Hristopulos, *Non-Separable
Covariance Kernels for Spatiotemporal Gaussian Processes Based on a Hybrid Spectral Method and the
Harmonic Oscillator* (`arXiv:2302.09580`, published in *IEEE Transactions on Information Theory*,
2024).

## Source & Attribution

- **Title**: *Non-Separable Covariance Kernels for Spatiotemporal Gaussian Processes Based on a Hybrid Spectral Method and the Harmonic Oscillator*
- **Author(s)**: Dionissios T. Hristopulos
- **Copyright**: Copyright © 2024 Dionissios T. Hristopulos
- **Source**: https://arxiv.org/abs/2302.09580 (`arXiv:2302.09580v3`); DOI: https://doi.org/10.1109/tit.2023.3321215; IEEE Transactions on Information Theory (2024-02-01)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. Nine local source-formula typographical discrepancies are documented with formal counterexamples and sharp repairs under `## Formalization Notes` below. No endorsement by or affiliation with the original author or copyright holders is implied.

## Scope

- **Compiled TeX coverage**: Covers all mathematical results across Sections II–VII, Appendices A–B,
  and Supplements S1–S4 of `IEEE-IT-22-0886-Final_Eprint.tex`,
  including the deep-hole phenomenon illustrated in Figure 3 and the
  interaction/prediction ratio behaviors in Supplement S2. Purely
  empirical synthetic-data MATLAB estimation experiments in Supplement S1
  have no additional theorem obligations beyond the theoretical semi-variogram formulas formalized in
  [`KernelProperties.lean`](Papers/arxiv_2302_09580/KernelProperties.lean).
- **Repaired source discrepancies**: All nine minor source typographical/sign/missing-factor
  discrepancies in `IEEE-IT-22-0886-Final_Eprint.tex` are logged under `## Formalization Notes` below, proved
  via explicit counterexample theorems in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_09580/ErrataCounterexamples.lean),
  and sharply repaired throughout the main derivations.

## Formalization Notes

All nine discrepancies listed below are local and repairable under the paper's standing
hypotheses (`IEEE-IT-22-0886-Final_Eprint.tex`, `arXiv:2302.09580`). In each case, the Lean 4
formalization establishes the sharp Fourier- or ODE-exact statement across all downstream theorems,
proves formal counterexample theorems in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_09580/ErrataCounterexamples.lean)
strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), and provides
nine standing-hypothesis non-vacuity witnesses (`nonvacuity_ldhoQuadUnder`,
`nonvacuity_ldhoQuadOver`, `nonvacuity_ldhoQuadCrit`, `nonvacuity_ldhoQuadVLRT`,
`nonvacuity_ldhoLinUnder`, `nonvacuity_ldhoLinOver`, `nonvacuity_ldhoLinCrit`,
`nonvacuity_ouQuadKernel`, and `nonvacuity_ouLinKernel`).

### 1. Generative-ODE lower summation index (`p = 1` vs `p = 0`)

- **Source location**: `IEEE-IT-22-0886-Final_Eprint.tex:498`.
- **Discrepancy**: Equation `\eqref{eq:cov-ode-bfk}` writes the $\mathbf{k}$-dependent generative
  differential operator as $\tilde{\mathcal{L}}_\tau = \sum_{p=1}^P \tilde{c}_p(\mathbf{k}; \boldsymbol{\theta}) \frac{\mathrm{d}^{2p}}{\mathrm{d}\tau^{2p}}$,
  starting at $p = 1$ rather than $p = 0$ as in `\eqref{eq:cov-ode}` (`L464`) and the
  characteristic polynomial `\eqref{eq:char-poly-dispersion}` (`L488`).
- **Repair**: Start the summation at $p = 0$ in `evenGenerativeODEOp` (`Defs.lean`), matching
  `\eqref{eq:cov-ode}` and `\eqref{eq:char-poly-dispersion}`, under which the temporal LDHO kernels
  satisfy the fourth-order Green's function identity (`ldhoTemporalUnder_greens_ode`,
  `ldhoTemporalOver_greens_ode`, `ldhoTemporalCrit_greens_ode`).
- **Formal disproofs**:
  - `Papers.arxiv_2302_09580.evenGenerativeODEOp_sub_ico_one` (exact missing zeroth-order term
    `c 0 * C τ`).
  - `Papers.arxiv_2302_09580.not_greens_ode_ico_one` (disproving the $p = 1$ Green's equation
    for `ldhoTemporalUnder` for all $\sigma \neq 0$, $\tau_c > 0$, $\omega_0 \tau_c > 1/2$).

### 2. Appendix A natural-frequency inversion ($1/\omega_0^2$ for $\omega_0^2$) and omitted $\sigma_\eta^2$

- **Source location**: `IEEE-IT-22-0886-Final_Eprint.tex:1196, 1202, 1213-1215, 1235-1236`.
- **Discrepancy**: Appendix A prints $1/\omega_0^2$ in place of $\omega_0^2 = \kappa / m$ in the
  expectation ODE (`L1196`, `L1202`), the nine-term product expansion (`L1213-1215`, with $1/\omega_0^4$
  in place of $\omega_0^4$), and the reduced expectation identity (`L1235-1236`), and also omits
  the noise-variance factor $\sigma_\eta^2$ on the right-hand side of `\eqref{eq:eom-ldho-cov}`
  (`L1236`), whereas `\eqref{eq:ldho-cov-ode}` (`L339`) prints the exact $\omega_0^2$, $\omega_0^4$,
  and $\sigma_\eta^2 \delta(\tau)$.
- **Repair**: Use $\omega_0^2 = \kappa/m$ and right-hand side $\sigma_\eta^2 \delta(\tau)$ in
  `TemporalLDHO.lean` (`ldhoMean_ode`, `ldhoHomogeneousSol_ode`, `ldhoSampleOp`,
  `covariance_ldhoSampleOp_eq_evenGenerativeODEOp`, `ldhoODECoeffs`) and
  `TemporalLDHOInversion.lean` (`ldhoTemporalUnder_greens_ode`).
- **Formal disproofs**:
  - `Papers.arxiv_2302_09580.ldhoHomogeneousSol_not_appA_mean_ode`
  - `Papers.arxiv_2302_09580.evenCharPoly_ldhoODECoeffs_inv_ne`
  - `Papers.arxiv_2302_09580.ldhoTemporalUnder_not_appA_greens_ode`
  - `Papers.arxiv_2302_09580.ldhoTemporalUnder_not_appA_greens_ode_inv_omega0`
  - `Papers.arxiv_2302_09580.ldhoTemporalUnder_not_appA_greens_ode_missing_sigma_eta`

### 3. Quadratic-dispersion underdamped $g_{\mathrm{im}}$ sign and temporal marginal phase

- **Source location**: `IEEE-IT-22-0886-Final_Eprint.tex:661-663, 789-791, 984, 1285-1334`.
- **Discrepancy**: In Appendix B.1 (`L1285-1313`), writing
  $\tilde{I}_\pm(k) = \exp(-(a_r \pm \mathrm{i} b \tilde{\omega}_d |\tau|) k^2)$, the Euler
  expansion (`L1285-1287`) splits $\cos(\tilde{\omega}_d|\tau| + b\tilde{\omega}_d|\tau|k^2)$ and
  $\sin(\tilde{\omega}_d|\tau| + b\tilde{\omega}_d|\tau|k^2)$ into
  $\mathrm{e}^{+\mathrm{i}\tilde{\omega}_d|\tau|} \tilde{I}_-(k) \pm \mathrm{e}^{-\mathrm{i}\tilde{\omega}_d|\tau|} \tilde{I}_+(k)$,
  because $+\mathrm{i} b\tilde{\omega}_d|\tau| k^2$ corresponds to $\tilde{I}_-(k)$. However,
  `L1293-1295` mistakenly pairs $\mathrm{e}^{\mathrm{i}\tilde{\omega}_d|\tau|}$ with
  $\tilde{I}_+(k)$ (and `L1298-1313` expresses $\tilde{F}_1, \tilde{F}_2$ using
  $\mathrm{e}^{\mathrm{i}\tilde{\omega}_d|\tau|} \tilde{I}_+(k)$ rather than
  $\mathrm{e}^{\mathrm{i}\tilde{\omega}_d|\tau|} \tilde{I}_-(k)$). Because `\eqref{eq:Iplus}` (`L1341`,
  `L1361`) evaluates $I_+(r) = \mathrm{IFT}_{\mathbf{k}}[\tilde{I}_+(k)] = g_{\mathrm{re}}(r) + \mathrm{i} g_{\mathrm{im}}(r)$
  with phase $+\kappa^2 r^2 + d\phi/2$ (`L1390-1392`, where $\phi = \tan^{-1}(-b\tilde{\omega}_d|\tau|/a_r) < 0$),
  the true conjugate factor $I_-(r) = I_+(r)^\dagger = g_{\mathrm{re}}(r) - \mathrm{i} g_{\mathrm{im}}(r)$
  reverses the sign of $g_{\mathrm{im}}$: `F_1` requires `+ sin(...) g_im` and `F_2` requires
  `- cos(...) g_im` (giving phase $\tilde{\omega}_d|\tau| - d\phi/2$ in the temporal marginal
  `\eqref{eq:ldho-under-marginal-t}`, matching `\eqref{eq:ldho-kernel-st-under-tauc-infty}` once
  Item 4 is fixed). At the Figure 3 parameters (`L984`, $d = 2$,
  $\tilde{\omega}_d = 3\pi/2$, $\tilde{\tau}_c = 3$, $b = 0.4$, $\epsilon = 3$), the reported value
  $C(0, 0.7538) = -0.7853$ reflects the printed formula `ldhoQuadUnderPaper` (normalized value
  $-0.785328\dots$), whereas the Fourier-exact kernel `ldhoQuadUnder` evaluates to
  $-0.541804\dots \, C(0, 0)$ at $\tau = 0.7538$ and attains a strictly deeper negative hole
  ($< -\frac{3}{4} C(0,0)$ and strictly below `ldhoQuadUnderPaper` at $\tau = 2/3$, proved in
  `ldhoQuadUnder_fig3_deep_hole` and `ldhoQuadUnder_fig3_lt_paper`).
- **Repair**: Formalize the Fourier-exact expression `ldhoQuadUnder` in `Defs.lean`, proving
  `spacetimeIFT_ldhoQuadSpectral_under`, `isCovarianceKernel_ldhoQuadUnder`,
  `isPosDefinite_ldhoQuadUnder`, `ldhoQuadUnder_temporalMarginal` (phase `ω̃_d |τ| - d φ / 2`), and
  convergence `tendsto_ldhoQuadUnder_atTop` in `QuadraticDispersion.lean`, plus the deep-hole
  theorem `ldhoQuadUnder_fig3_deep_hole` in `KernelProperties.lean`.
- **Formal disproofs**:
  - `Papers.arxiv_2302_09580.ldhoQuadUnder_sub_ldhoQuadUnderPaper`
  - `Papers.arxiv_2302_09580.ldhoQuadUnderPaper_ne_ldhoQuadUnder_at_pi_div`
  - `Papers.arxiv_2302_09580.ldhoQuadUnderPaper_temporalMarginal_ne`
  - `Papers.arxiv_2302_09580.ldhoQuadUnderPaper_ne_spacetimeIFT`
  - `Papers.arxiv_2302_09580.ldhoQuadUnder_fig3_lt_paper`

### 4. Quadratic-dispersion underdamped VLRT ($\tilde{\tau}_c \to \infty$) phase signs

- **Source location**: `IEEE-IT-22-0886-Final_Eprint.tex:810`.
- **Discrepancy**: The printed VLRT limit $C_*(r, \tau)$ in `\eqref{eq:ldho-kernel-st-under-tauc-infty}`
  omits absolute value on $\tilde{\omega}_0 \tau$ and carries `+ κ₀² r² + d φ₀ / 2` inside
  `cos(...)` (`ldhoQuadVLRTPaper`), instead of $\tilde{\omega}_0 |\tau| - \kappa_0^2 r^2 - d\phi_0/2$.
  Because $\phi_0 < 0$ for $\tau \neq 0$, the signed $\tilde{\omega}_0 \tau$ combined with a nonzero
  phase offset breaks temporal symmetry $C_*(0, -\tau) = C_*(0, \tau)$, full symmetry, covariance
  admissibility, and agreement with $\lim_{\tilde{\tau}_c \to \infty} C(r, \tau)$.
- **Repair**: Formalize the symmetric limit `ldhoQuadVLRT` (`cos(ω̃₀ |τ| - κ₀² r² - d φ₀ / 2)`) and
  prove `tendsto_ldhoQuadUnder_atTop`, `isCovarianceKernel_ldhoQuadVLRT`, and
  `isFullySymmetric_ldhoQuadVLRT` in `QuadraticDispersion.lean` and `KernelProperties.lean`.
- **Formal disproofs**:
  - `Papers.arxiv_2302_09580.ldhoQuadVLRTPaper_neg_ne`
  - `Papers.arxiv_2302_09580.not_isFullySymmetric_ldhoQuadVLRTPaper`
  - `Papers.arxiv_2302_09580.not_isCovarianceKernel_ldhoQuadVLRTPaper`
  - `Papers.arxiv_2302_09580.ldhoQuadVLRTPaper_ne_ldhoQuadVLRT`
  - `Papers.arxiv_2302_09580.not_tendsto_ldhoQuadUnder_ldhoQuadVLRTPaper`

### 5. Linear-dispersion underdamped signed $\tau$ in the trigonometric argument

- **Source location**: `IEEE-IT-22-0886-Final_Eprint.tex:1042-1044, 2349-2352, 2417`.
- **Discrepancy**: While the temporal Fourier modes (`L2171`), the $(g_{\mathrm{re}}, g_{\mathrm{im}})$
  formulation in Supplement S3 (`theo:ldho-kernel-st-under-lin`, `L2185-2193`), and the
  derivations (`L2230-2270`) correctly use $\tilde{\omega}_d |\tau|$, the main-text theorem
  (`L1042-1044`), `\eqref{eq:F1-2}` (`L2349-2352`), and the temporal marginal
  `\eqref{eq:C-r0-tau-under-marginal-r-ok}` (`L2417`) print $\tilde{\omega}_d \tau$ inside
  $\cos(\tilde{\omega}_d \tau + (d+1)\gamma/2 - \phi)$ and
  $\sin(\tilde{\omega}_d \tau + (d+1)\gamma/2 - \phi)$ (`ldhoLinUnderPaper`). Since
  $(d+1)\gamma/2 - \phi$ is even in $\tau$ and generally nonzero, dropping $|\cdot|$ makes
  $C(0, -\tau) \neq C(0, \tau)$ and violates symmetry and Bochner admissibility. (In addition,
  `L2396` transiently refers to the spatial Cauchy marginal `\eqref{eq:ldho-under-marginal-r-ok}` as
  a "square exponential kernel".)
- **Repair**: Formalize the Fourier-exact symmetric expression `ldhoLinUnder` using
  $\tilde{\omega}_d |\tau|$ (`LinearDefs.lean`), proving `spacetimeIFT_ldhoLinSpectral_under`,
  `ldhoLinUnder_spatialMarginal`, `ldhoLinUnder_temporalMarginal`, `isCovarianceKernel_ldhoLinUnder`,
  and `isPosDefinite_ldhoLinUnder` in `LinearDispersionAndOU.lean`.
- **Formal disproofs**:
  - `Papers.arxiv_2302_09580.ldhoLinUnderPaper_sub_neg_zero`
  - `Papers.arxiv_2302_09580.exists_tau_ldhoLinUnderPaper_neg_ne`
  - `Papers.arxiv_2302_09580.not_isFullySymmetric_ldhoLinUnderPaper`
  - `Papers.arxiv_2302_09580.not_isCovarianceKernel_ldhoLinUnderPaper`
  - `Papers.arxiv_2302_09580.exists_tau_ldhoLinUnderPaper_ne_spacetimeIFT`

### 6. Linear-dispersion overdamped missing $a_s, a_f$ numerator factors

- **Source location**: `IEEE-IT-22-0886-Final_Eprint.tex:1066-1068, 2449, 2495, 2517, 2522`.
- **Discrepancy**: In passing from `\eqref{eq:I-linear-over}` (`L2487`, which carries the factor
  $2 a_j$ from `[Gradshteyn-Ryzhik 6.623.2]`) to `\eqref{eq:Cj-r-over-lin}` (`L2495`), the numerator
  factor $a_j = \frac{\xi \beta_j |\tau|}{2\tilde{\tau}_c} + \epsilon$ was dropped (leaving `1`
  instead of $a_j$). That omission propagates into `\eqref{eq:ldho-kernel-st-over-linear}`
  (`L1066-1068`), `L2449`, and the spatial and temporal marginals (`L2517`, `L2522`). At $\tau = 0$,
  the printed expression differs from the exact overdamped kernel (and from the underdamped
  marginal `\eqref{eq:ldho-under-marginal-r-ok}` mentioned on `L2525`) by a missing factor of
  $\epsilon$.
- **Repair**: Include the exact factors $a_s$ and $a_f$ in `ldhoLinOver` (`LinearDefs.lean`),
  proving `spacetimeIFT_ldhoLinSpectral_over`, `ldhoLinOver_spatialMarginal` (matching
  `ldhoLinUnder_spatialMarginal`), `ldhoLinOver_temporalMarginal`, and
  `tendsto_ldhoLinOver_nhdsGT_zero` in `LinearDispersionAndOU.lean`.
- **Formal disproofs**:
  - `Papers.arxiv_2302_09580.ldhoLinOver_tau_zero_eq_eps_mul_paper`
  - `Papers.arxiv_2302_09580.ldhoLinOverPaper_ne_ldhoLinOver_tau_zero`
  - `Papers.arxiv_2302_09580.ldhoLinOverPaper_ne_spacetimeIFT_tau_zero`
  - `Papers.arxiv_2302_09580.ldhoLinOverPaper_spatialMarginal_ne`
  - `Papers.arxiv_2302_09580.fourierPhysInv_exp_neg_mul_norm_ne_linOver_paper`

### 7. Linear-dispersion critically damped $C_1$, $C_2$, and $-\xi k$ discrepancies

- **Source location**: `IEEE-IT-22-0886-Final_Eprint.tex:1084-1086, 2566, 2592, 2607, 2624, 2628`
  (`\label{theo:ldho-kernel-st-crtical-linear}`, `L2566`).
- **Discrepancy**: Four related typographical errors occur in the critically damped
  linear-dispersion derivation:
  1. `\eqref{eq:C1-crit-ift-linear}` (`L1084`, `L2592`) and `\eqref{eq:ldho-crit-marginal-r-linear}`
     (`L2624`) omit the numerator factor $a_{\Re}$ (respectively $\epsilon$ at $\tau = 0$).
  2. Differentiating the exact $C_1(r, \tau) = \frac{\Gamma((d+1)/2)}{\pi^{(d+1)/2}} \frac{a_{\Re}}{(r^2 + a_{\Re}^2)^{(d+1)/2}}$
     yields $C_2(r, \tau) = -\frac{\partial C_1}{\partial a_{\Re}} = \frac{\Gamma((d+1)/2)}{\pi^{(d+1)/2}} \frac{d a_{\Re}^2 - r^2}{(r^2 + a_{\Re}^2)^{(d+3)/2}}$,
     which changes sign when $r^2 > d a_{\Re}^2$, whereas `\eqref{eq:C2-crit-ift-linear}` (`L1086`,
     `L2607`) and `\eqref{eq:ldho-crit-marginal-t-linear}` (`L2628`) differentiate the $a_{\Re}$-omitted
     expression, keeping $C_2$ strictly positive and losing the factor $d a_{\Re}^2 - r^2$.
  3. Line `2566` misprints $\exp(-\xi k)$ for $\exp(-\epsilon k)$ in the exponential prefactor of
     $\tilde{C}_{-\omega}(k, \tau)$.
- **Repair**: Formalize the exact `ldhoLinCritC1`, `ldhoLinCritC2`, and `ldhoLinCrit`
  (`LinearDefs.lean`), proving `hasDerivAt_ldhoLinCritC1`, `spacetimeIFT_ldhoLinSpectral_crit`,
  `ldhoLinCrit_spatialMarginal`, `ldhoLinCrit_temporalMarginal`, and the critical-damping limit
  `tendsto_ldhoLinOver_nhdsGT_zero` in `LinearDispersionAndOU.lean`.
- **Formal disproofs**:
  - `Papers.arxiv_2302_09580.ldhoLinCritC1_paper_ne_exact`
  - `Papers.arxiv_2302_09580.ldhoLinCritC2_lt_zero_of_lt`
  - `Papers.arxiv_2302_09580.ldhoLinCritC2_paper_ne_exact`
  - `Papers.arxiv_2302_09580.ldhoLinCritPaper_ne_ldhoLinCrit_tau_zero`
  - `Papers.arxiv_2302_09580.ldhoLinCritPaper_ne_ldhoLinCrit_unit_aRe`
  - `Papers.arxiv_2302_09580.ldhoLinCritPaper_ne_spacetimeIFT`
  - `Papers.arxiv_2302_09580.ldhoLinCrit_spatialMarginal_ne_paper`
  - `Papers.arxiv_2302_09580.ldhoLinCrit_temporalMarginal_ne_paper`
  - `Papers.arxiv_2302_09580.ldhoLinCrit_mode_paper_L2566_ne`

### 8. Supplement S1 temporal marginal variogram

- **Source location**: `IEEE-IT-22-0886-Final_Eprint.tex:2001-2004`.
- **Discrepancy**: The printed temporal marginal variogram places the entire `1 - ...` inside the
  numerator over the dispersion denominator
  $D(\tau) = \bigl[(b|\tau|/(2\tilde{\tau}_c \epsilon) + 1)^2 + (b\tilde{\omega}_d |\tau|/\epsilon)^2\bigr]^{d/4}$
  and writes `+ d\phi/2` instead of `- d\phi/2` (propagating Item 3). Because $D(\tau) \to \infty$
  as $\tau \to \infty$ for $d \ge 1, b > 0$, the printed theoretical model term decays to `0`
  instead of converging to the sill $c_1 = C(0, 0)$.
- **Repair**: Formalize the exact identity
  $C(0, 0) - C_T(\tau) = c_1 \bigl(1 - \exp(-|\tau|/(2\tilde{\tau}_c))[\cos(\tilde{\omega}_d|\tau| - d\phi/2) + \dots]/D(\tau)\bigr)$
  in `ldhoQuadUnder_marginalVariogram_t_exact` (`KernelProperties.lean`).
- **Formal disproofs**:
  - `Papers.arxiv_2302_09580.tendsto_ldhoQuadUnder_marginalVariogram_t_exact`
  - `Papers.arxiv_2302_09580.tendsto_ldhoQuadUnder_marginalVariogram_t_paper`
  - `Papers.arxiv_2302_09580.exists_tau_ldhoQuadUnder_marginalVariogram_t_paper_ne`

### 9. Appendix B.3 critical-damping `C₂` normalizing factor

- **Source location**: `IEEE-IT-22-0886-Final_Eprint.tex:1527-1530`.
- **Discrepancy**: In Appendix B.3, `C₁(r, τ)` (`\label{eq:C1-crit}`, `L1497`) carries the prefactor
  $(\tilde{\tau}_c / (2\pi (b|\tau| + 2\epsilon \tilde{\tau}_c)))^{d/2}$, and `L1502`, `L1525`
  identify $C_2(r, \tau) = -\nabla^2 C_1(r, \tau)$, whereas `\eqref{eq:C2-crit}` (`L1527-1530`)
  omits that prefactor (though `\eqref{eq:ldho-kernel-st-crit}` at `L921-924` restores it).
- **Repair**: Formalize the exact $-\Delta C_1 = \mathrm{IFT}[k^2 \mathrm{e}^{-a k^2}]$ identity
  `neg_laplacian_critGaussian_eq` and `spacetimeIFT_ldhoQuadSpectral_crit` in
  `QuadraticDispersion.lean`.
- **Formal disproof**:
  - `Papers.arxiv_2302_09580.ldhoQuadCrit_C2_paper_ne_neg_laplacian_C1`

## Module Structure

### Paper modules (`namespace Papers.arxiv_2302_09580`)

- [`Papers/arxiv_2302_09580/`](Papers/arxiv_2302_09580/): Umbrella export importing all nine leaf
  modules below.
- [`Defs.lean`](Papers/arxiv_2302_09580/Defs.lean): Stationary covariance kernels (`IsNonnegDefinite`, `IsPosDefinite`,
  `kernelGramMatrix`), physics-normalized space-time Fourier transform (`spacetimeFT`,
  `spacetimeIFT`), temporal Fourier modes (`temporalFourierMode`), radial/marginal predicates,
  even-order generative ODE and characteristic polynomial operators, temporal LDHO parameters and
  kernels, quadratic-dispersion LDHO kernels (exact and printed variants), full symmetry, frozen-field
  advection, Gneiting kernels, and `interactionRatio`.
- [`LinearDefs.lean`](Papers/arxiv_2302_09580/LinearDefs.lean): Linear-dispersion LDHO kernels across all three damping
  regimes (exact and printed variants) and Ornstein–Uhlenbeck hybrid spectral kernels (`ouTemporalKernel`,
  `ouTemporalMode`, `ouQuadKernel`, `ouLinKernel`).
- [`SpectralMethod.lean`](Papers/arxiv_2302_09580/SpectralMethod.lean): Gram-matrix / `ProbabilityTheory.IsCovarianceKernel`
  / `Matrix.IsStrictlyPosDef` / `TauCeti.IsPositiveDefiniteSub` / `TauCeti.IsStrictlyPositiveDefiniteSub`
  / Gaussian process realization bridges, `L¹` Bochner admissibility and
  strict positive definiteness, radial Fourier factorization, even-order Green's ODE spectral theorem,
  and harmonic-oscillator dispersion scaling identities.
- [`TemporalLDHO.lean`](Papers/arxiv_2302_09580/TemporalLDHO.lean): Temporal LDHO damping-regime equivalences, RLC circuit
  identities, expectation ODE and zero-initial-data uniqueness, mean-square derivative covariance
  identities (`lemma:derivs`), 9-term sample-path bilinear expansion, fourth-order characteristic
  polynomial, distributional Fourier-ODE spectral density theorem (`corol:spd-ode`), and rational PSD
  integrability.
- [`TemporalLDHOInversion.lean`](Papers/arxiv_2302_09580/TemporalLDHOInversion.lean): Exact temporal Fourier inversions
  across all three regimes, strict positive definiteness, fourth-order Green's ODE (`corol:green-ldho`),
  overdamped difference-of-exponentials admissibility, variance integral identity, and equivalence of
  the critically damped temporal LDHO kernel with the Matérn `ν = 3 / 2` kernel.
- [`QuadraticDispersion.lean`](Papers/arxiv_2302_09580/QuadraticDispersion.lean): Spectral admissibility, radial
  Hankel–Bessel and Gaussian inversions (`lemma:Jnu-integral`, `lemma:Gaussian`, `lemma:nabla2-C1`),
  exact space-time inversions for `ldhoQuadUnder`, `ldhoQuadOver`, and `ldhoQuadCrit`, VLRT limit
  (`tendsto_ldhoQuadUnder_atTop`), critical-damping limit (`tendsto_ldhoQuadOver_nhdsGT_zero`),
  marginals, `b = 0` separable reductions, and strict positive definiteness.
- [`LinearDispersionAndOU.lean`](Papers/arxiv_2302_09580/LinearDispersionAndOU.lean): Spectral admissibility, complex
  exponential Hankel integral (`lemma:Jnu-integral-ok`), exact inversions, marginals, critical-damping
  limit, and strict positive definiteness for `ldhoLinUnder`, `ldhoLinOver`, and `ldhoLinCrit`, plus
  temporal/spatiotemporal Ornstein–Uhlenbeck theory (`ouTemporalKernel_eq_matern_one_half`,
  `ouQuadKernel_eq_spacetimeIFT`, `ouLinKernel_eq_spacetimeIFT`).
- [`KernelProperties.lean`](Papers/arxiv_2302_09580/KernelProperties.lean): Full reflection symmetry, frozen-field and
  advected-LDHO symmetry breaking, Taylor frozen-field violation, Adler isotropic lower bound,
  Schoenberg and Gneiting nonnegativity, negative hole-effect witnesses and Figure 3 deep hole
  (`ldhoQuadUnder_fig3_deep_hole`), MacKay periodicity and VLRT `b = 0` periodicity, `O(r^{-(d+1)})`
  spatial decay and exponential temporal decay bounds, S1 semi-variograms, and S2 interaction and
  prediction ratios (including `\label{fig:Qint-under}`).
- [`ErrataCounterexamples.lean`](Papers/arxiv_2302_09580/ErrataCounterexamples.lean): Nine standing-hypothesis non-vacuity
  witnesses and formal counterexample theorems for all nine source discrepancies documented under
  `## Formalization Notes`.

### Reusable library modules added

- `PaperLib/Analysis/Fourier/RadialEuclidean.lean`: Physics-normalized Euclidean Fourier transforms
  on finite-dimensional real inner product spaces, Householder radial invariance, `d = 1` vs `d ≥ 2`
  Hankel–Bessel radial formulas, `L¹`-Bochner strict positive definiteness, Gaussian and exponential-norm
  inverse Fourier transforms, Laplacians, regular simplices, and Adler's isotropic lower bound.
- `PaperLib/Analysis/Fourier/BesselHankel/ComplexIntegrals.lean`: Complex-order Poisson Bessel
  integral representation, uniform polynomial growth bounds, and complex-parameter Gaussian and
  exponential Hankel integrals.
- `PaperLib/Probability/StochasticProcess/MeanSquareCalculus.lean`: Hilbert-space (`L²(P)`)
  mean-square calculus, expectation/covariance differentiation, `IsWeaklyStationaryReal` derivative
  covariance formulas, and nontrivial stationary harmonic-oscillator / Brownian counterexample witnesses.

## Verification

Run on the root repository checkout:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2302_09580'
```
