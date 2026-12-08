# Formalization of *Traveling phase interfaces in viscous forward-backward diffusion equations*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record discrepancies identified in the compiled LaTeX source of Carina Geldhauser,
Michael Herrmann, and Dirk Janßen, *Traveling phase interfaces in viscous forward-backward diffusion
equations* (`arXiv:2311.11573v1`, `paper.tex`, DOI
`10.1007/s10884-024-10382-7`) that do not hold as stated under the paper's standing
assumptions, together with the amended statements and compiling Lean 4 counterexamples formalized in
`Papers.arxiv_2311_11573.Classification`.

---

### 1. Space of Distributional Solutions to the $\kappa = 0$ Inhomogeneous Linear ODE (`paper.tex`, lines 1393–1399)

- **Source location**: `paper.tex`, Section 3 (*Convergence
  of traveling waves*), lines 1393–1399, immediately following the proof of Theorem 5.
- **Printed claim**: The paper states that the one-parameter limit formula from Theorem 5,
  $$U_0(X; \eta) = \frac{\eta}{\lambda_+}\bigl(\exp(\lambda_+ X) - 1\bigr) + \mathbf{1}_{X \ge 0}\,\frac{2}{\sqrt{1 + 4\nu^2 S^2}}\bigl(\exp(\lambda_+ X) - \exp(\lambda_- X)\bigr),$$
  *"covers all distributional solutions to the linear but inhomogeneous ODE"*
  $$S\frac{\mathrm{d}}{\mathrm{d}X}U(X) - \nu^2 S\frac{\mathrm{d}^3}{\mathrm{d}X^3}U(X) = \frac{\mathrm{d}^2}{\mathrm{d}X^2}\bigl(U(X) - \mathrm{sgn}(X)\bigr).$$
- **Note**: Because the homogeneous linear operator $L U := S U' - \nu^2 S U''' - U''$
  on $\mathcal{D}'(\mathbb{R})$ has a three-dimensional kernel spanned by $\{1,\, e^{\lambda_- X},\,
  e^{\lambda_+ X}\}$, the full space of distributional solutions to $L U = -(\mathrm{sgn})''$ is a
  three-parameter affine family
  $$U(X) = U_0(X; 0) + c_0 + c_- \exp(\lambda_- X) + c_+ \exp(\lambda_+ X), \qquad (c_0, c_-, c_+) \in \mathbb{R}^3,$$
  whereas `bilinearLimitProfile ν S η` forms only the one-parameter affine subfamily
  $(c_0, c_-, c_+) = (-\eta/\lambda_+,\, 0,\, \eta/\lambda_+)$. Even if one restricts to continuous,
  strictly increasing profiles normalized by $U(0) = 0$ (which already implies $\mathrm{sgn}(U(X)) =
  \mathrm{sgn}(X)$ everywhere, so $U$ also solves the nonlinear $\kappa = 0$ traveling-wave ODE
  $S U' - \nu^2 S U''' = (\Phi'_0(U))''$), solutions with $c_- > 0$ remain outside the
  one-parameter `bilinearLimitProfile` family because they grow exponentially like $c_- e^{\lambda_- X}$
  as $X \to -\infty$.
- **Compiling Lean 4 counterexample & adjusted formulation**:
  - At $(\nu, S) = (1, 1)$, [`bilinearCounterexampleProfile`](Papers/arxiv_2311_11573/Classification.lean) defined by
    $$U_{\mathrm{ce}}(X) := U_0(X; 1) + \frac{1 - \exp(\lambda_-(1, 1)\,X)}{-\lambda_-(1, 1)}$$
    is proved in [`bilinearInhomogODE_counterexample`](Papers/arxiv_2311_11573/Classification.lean) to be continuous and
    strictly increasing on $\mathbb{R}$, to satisfy $U_{\mathrm{ce}}(0) = 0$ and
    $\mathrm{sgn}(U_{\mathrm{ce}}(X)) = \mathrm{sgn}(X)$ for all $X \in \mathbb{R}$, and to solve
    both [`IsBilinearInhomogODESol`](Papers/arxiv_2311_11573/Classification.lean) and the nonlinear $\kappa = 0$
    distributional ODE $S U' - \nu^2 S U''' = (\Phi'_0(U))''$, while satisfying
    `bilinearCounterexampleProfile ∉ Set.range (bilinearLimitProfile 1 1)`.
  - [`isBilinearInhomogODESol_iff`](Papers/arxiv_2311_11573/Classification.lean) and
    [`existsUnique_bilinearGeneralSol_of_isBilinearInhomogODESol`](Papers/arxiv_2311_11573/Classification.lean) establish
    the exact three-parameter characterization via [`bilinearGeneralSol`](Papers/arxiv_2311_11573/Classification.lean), and
    [`isBilinearInhomogODESol_eq_bilinearLimitProfile_iff`](Papers/arxiv_2311_11573/Classification.lean) proves that for
    $\nu > 0$, $S > 0$, and $\eta > 0$, a distributional solution $U$ equals `bilinearLimitProfile ν S η`
    if and only if $U(0) = 0$, $U$ is bounded on $(-\infty, 0]$, and $U$ has left-hand derivative
    $\eta$ at $0$.

---

### 2. Numerator Typo in Eq. (50) and Reversed Integration Limits in the Proof of Theorem 5 (`paper.tex`, lines 1331–1332 and 1382–1387)

- **Source location**: `paper.tex`, Section 3, proof of
  Theorem 5, Eq. (50) (lines 1331–1332) and the concluding
  integral display (lines 1382–1387).
- **Printed claims**:
  1. Eq. (50) is printed as
     $$2 = \frac{D_-}{\kappa \mu_-}\bigl(\exp(2\mu_- \Xi) - 1\bigr) + \frac{D_-}{\kappa \mu_+}\bigl(\exp(2\mu_+ \Xi) - 1\bigr),$$
     with $D_-$ in the numerator of the second fraction instead of $D_+$.
  2. For $X < -\Xi$, the profile reconstruction display at lines 1382–1387 is printed as
     $$U(X) = -\kappa + \int_X^{-\Xi} V(Y)\,\mathrm{d}Y \;\xrightarrow{\kappa \to 0}\; \int_X^0 \eta \exp(\lambda_+ X)\,\mathrm{d}Y = \eta \lambda_+^{-1}\bigl(\exp(\lambda_+ X) - 1\bigr),$$
     with reversed integration limits $\int_X^{-\Xi}$ (instead of $\int_{-\Xi}^X$, or $-\int_X^{-\Xi}$)
     and dummy integration variable $X$ inside $\mathrm{d}Y$.
- **Note**:
  1. Since $\nu > 0$, $0 < \kappa < 1$, $S > 0$, and $\eta > 0$ imply $D_- < 0 < D_+$ (Eq. (35))
     and $\mu_+ > 0$, $\Xi > 0$, replacing $D_+$ by $D_-$ strictly decreases the second term, so the
     printed right-hand side of Eq. (50) is strictly less than $2$ for all parameter values,
     whereas the true identity from Eq. (36) has $D_+$ in the second numerator.
  2. Since $V(Y) > 0$ everywhere and $X < -\Xi$, the printed expression $-\kappa + \int_X^{-\Xi} V(Y)\,\mathrm{d}Y$
     is strictly greater than $-\kappa$, contradicting the left-phase constraint $U(X) < -\kappa$
     for $X \in I_-$ (Eq. (14)); the true primitive formula is
     $U(X) = -\kappa + \int_{-\Xi}^X V(Y)\,\mathrm{d}Y = -\kappa - \int_X^{-\Xi} V(Y)\,\mathrm{d}Y$.
- **Compiling Lean 4 counterexample & adjusted formulation**:
  - [`thmConv2_proof_display_counterexample`](Papers/arxiv_2311_11573/Classification.lean) evaluates both expressions at
    $(\nu, \kappa, S, \eta) = (1, 1/2, 1, 1)$ and $X = -2 < -\Xi$, proving that the repaired
    $D_+$ identity equals $2$ while the printed $D_-$ expression is strictly less than $2$, and
    that `relevantWaveProfile 1 (1/2) 1 1 (-2)` equals $-\kappa + \int_{-\Xi}^{-2} V(Y)\,\mathrm{d}Y < -\kappa$
    whereas the printed $-\kappa + \int_{-2}^{-\Xi} V(Y)\,\mathrm{d}Y$ is strictly greater than $-\kappa$.
  - The amended identities are used throughout [`BilinearLimit.lean`](Papers/arxiv_2311_11573/BilinearLimit.lean)
    (`exp_two_muPlus_relevantXi_asymp_kappa` and `tendsto_relevantWaveProfile_kappa`).

## Source & Attribution

- **Title**: *Traveling phase interfaces in viscous forward-backward diffusion equations*
- **Author(s)**: Carina Geldhauser, Michael Herrmann, Dirk Janßen
- **Copyright**: Copyright © 2024 Carina Geldhauser, Michael Herrmann, Dirk Janßen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.11573 (`arXiv:2311.11573v1`); DOI: https://doi.org/10.1007/s10884-024-10382-7; Journal of Dynamics and Differential Equations (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Scope

This directory contains a complete Lean 4 formalization of all definitions, intermediate lemmas,
main theorems, symmetry families, and asymptotic limits in Carina Geldhauser, Michael Herrmann, and
Dirk Janßen, *Traveling phase interfaces in viscous forward-backward diffusion equations*
(`arXiv:2311.11573v1`, `paper.tex`), proved **under standard Lean
axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external
megatheorems.

- **Compiled source coverage**: All formalizable mathematical statements and proofs in the
  compiled LaTeX source (`paper.tex`, lines 1–1460 up to
  `\end{document}`, plus `mh_macros.tex`) are formalized in `namespace Papers.arxiv_2311_11573`
  and re-exported by [`Papers/arxiv_2311_11573/`](Papers/arxiv_2311_11573/). Numerical
  simulation figures (Figures 2–4) illustrate PDE trajectories
  rather than stating mathematical theorems and are not formalized as numerical simulations, while
  the piecewise-affine initial data (Eq. (11)) and all analytical schematics
  (Figure 1, Figures 5–8) are formalized.
- **Formalization notes**: Two discrepancies in the compiled source (`paper.tex` lines 1331–1332,
  1382–1387, and 1393–1399) are documented with adjusted formulations and compiling Lean 4 counterexamples
  in `## Formalization Notes`.

---

## Module Architecture (`namespace Papers.arxiv_2311_11573`)

| Module | Source sections / labels | Key declarations |
|:--- |:--- |:--- |
| [`Rates.lean`](Papers/arxiv_2311_11573/Rates.lean) | Eqs. (19)–(20), Eqs. (23)–(24), Lemma 1, Eq. (42), Eq. (47) | `lambdaMinus`, `lambdaPlus`, `muMinus`, `muPlus`, `tauMM`, `tauMP`, `tauPM`, `tauPP`, `tau_signs`, small-$\nu$ and small-$\kappa$ expansions |
| [`Model.lean`](Papers/arxiv_2311_11573/Model.lean) | Eq. (1), Eq. (3), Eq. (4), Eq. (12), Eq. (15), Eq. (14), Eqs. (6)–(8), Eq. (11) | `sgnKappa`, `trilinPhiPrime`, `trilinPhi`, `IsViscousDiffusionSol` (and `.reflectSpace`, `.negValue`, `.reflectBoth`, `.shift`), `IsSingleInterface`, `travelingWave`, `SatisfiesProfileConstraints`, `IsTravelingWaveProfileSol`, `isViscousDiffusionSol_travelingWave_iff`, `IsHystereticSharpInterfaceSol`, `piecewiseAffineIni` |
| [`WaveODE.lean`](Papers/arxiv_2311_11573/WaveODE.lean) | Eq. (13), Eq. (17), Eq. (16), Eq. (26), Eq. (25), Eq. (27) | `intervalMinus`, `intervalZero`, `intervalPlus`, `sgnKappaDerivCoeff`, `IsWeakTravelingWaveDerivSol`, `IsTravelingWaveDerivSol`, `SatisfiesMatchingJumpConditions`, `waveDerivAnsatz`, `coeffAMinus`, `coeffAPlus`, `coeffCMinus`, `coeffCPlus`, `waveDerivProfile`, `isTravelingWaveDerivSol_iff_exists_waveDerivProfile` |
| [`Existence.lean`](Papers/arxiv_2311_11573/Existence.lean) | Eq. (18), Theorem 2, Eqs. (29)–(30), Eq. (32), Theorem 3, Eqs. (34)–(36) | `SatisfiesDerivConstraints`, `waveProfileOfDeriv`, `sigmaLowerBound`, `sigmaUpperBound`, `waveBPlus`, `travelingWaveDeriv`, `travelingWaveProfile`, `existsUnique_travelingWaveDeriv_of_mem_sigmaInterval`, `isTravelingWaveDerivSol_and_constraints_iff`, `coeffDMinus`, `coeffDPlus`, `interfaceIntegralFun`, `relevantXi`, `relevantSigma`, `relevantWaveDeriv`, `relevantWaveProfile`, `existsUnique_relevantTravelingWave` |
| [`ProfileBridge.lean`](Papers/arxiv_2311_11573/ProfileBridge.lean) | Eq. (15) ↔ Eq. (16), Theorem 2, Theorem 3, Figure 7 | `satisfiesProfileConstraints_iff_deriv`, `isTravelingWaveProfileSol_iff_deriv`, `isViscousDiffusionSol_travelingWaveProfile`, `isViscousDiffusionSol_relevantWaveProfile`, `isViscousDiffusionSol_and_constraints_iff`, `existsUnique_sigma_of_isViscousDiffusionSol`, `tendsto_travelingWaveProfile_atBot_atBot`, `tendsto_relevantWaveProfile_atBot`, Klein-four reflected traveling-wave theorems |
| [`VanishingViscosity.lean`](Papers/arxiv_2311_11573/VanishingViscosity.lean) | Theorem 4, Eqs. (37)–(38), `Main result` part 2 | `relevantXi_asymp_nu`, `vanishingViscosityLimitDeriv`, `tendsto_integral_relevantWaveDeriv_mul`, `vanishingViscosityLimitProfile`, `vanishingViscosity_limit_relevantWave`, `vanishingViscosityLimitPressure`, `isHystereticSharpInterfaceSol_vanishingViscosityLimit`, `isHystereticSharpInterfaceSol_reflectBoth_vanishingViscosityLimit` |
| [`BilinearLimit.lean`](Papers/arxiv_2311_11573/BilinearLimit.lean) | Theorem 5, Eq. (45), Eq. (51), $\kappa = 0$ sharp interface | `relevantXi_asymp_kappa`, `relevantXi_asymp_kappa_rel`, `bilinearLimitProfile`, `bilinearLimit_relevantWave`, `hasSpatialJump_deriv_bilinearLimitProfile`, `not_contDiff_one_bilinearLimitProfile`, `bilinearLimitProfile_distributional_ode`, `isViscousDiffusionSol_bilinearLimitProfile` |
| [`Classification.lean`](Papers/arxiv_2311_11573/Classification.lean) | `Main result` parts 1–2, line 337 ($\nu = 0$ PDE), lines 1393–1399 ($\kappa = 0$ ODE), `## Formalization Notes` | `travelingWaveProfile_injective_xi_sigma`, `existsUnique_xi_sigma_of_isViscousDiffusionSol`, `existsUnique_shift_xi_sigma_of_isViscousDiffusionSol`, `isViscousDiffusionSol_monotone_penetrating_iff`, `vanishingViscosityLimitProfile_distributional_ode`, `isViscousDiffusionSol_zero_vanishingViscosityLimit`, `vanishingViscosity_limit_reflectBoth`, `vanishingViscosity_limit_negValue`, `vanishingViscosity_limit_reflectSpace`, `IsBilinearInhomogODESol`, `bilinearGeneralSol`, `isBilinearInhomogODESol_iff`, `isBilinearInhomogODESol_eq_bilinearLimitProfile_iff`, `concrete_viscous_and_sharp_witness`, `bilinearInhomogODE_counterexample`, `thmConv2_proof_display_counterexample` |
