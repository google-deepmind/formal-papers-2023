# Characterizing First Arrival Position Channels: Noise Distribution and Capacity Analysis (`arXiv:2306.08353v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical discrepancies identified in the compiled LaTeX source of Yen-Chi
Lee, Yun-Feng Lo, Jen-Ming Wu, and Min-Hsiu Hsieh, *"Characterizing First Arrival Position
Channels: Noise Distribution and Capacity Analysis"* (`arXiv:2306.08353v3`), together with their
formal counterexamples and amended statements in `namespace Papers.arxiv_2306_08353`.

### 1. Outward Vertical Drift (`u_D > 0`) Yields a Sub-Probability Hitting Kernel

- **Source location**: `section2-2.tex`, lines 88–98 (general $D$-dimensional FAP density in
  Section II-B), and `Appendix0.tex`, lines 202–214 and lines 306–315 (2D/3D Green-function
  derivations in Appendix D).
- **Statement in `arXiv:2306.08353v3`**: Section II-B (and its 2D/3D Green-function derivations in
  Appendix D) states that for nonzero normalized drift
  $\mathbf{u} = [u_1, \dots, u_D]^\top \in \mathbb{R}^D \setminus \{\mathbf{0}\}$ and receiver
  distance $\lambda > 0$,
  $$f_{\mathbf{N}}(\mathbf{n}) = \frac{2\lambda}{(2\pi)^{D/2}} \left(\frac{\|\mathbf{u}\|}{\sqrt{\lambda^2 + \|\mathbf{n}\|^2}}\right)^{D/2} K_{D/2}\!\left(\|\mathbf{u}\|\sqrt{\lambda^2 + \|\mathbf{n}\|^2}\right) \exp(\langle \mathbf{u}_{\parallel}, \mathbf{n}\rangle - u_D \lambda)$$
  is the probability density function of the FAP noise on $\mathbb{R}^{D-1}$, without restricting
  the sign of the vertical drift component $u_D$ relative to the absorbing hyperplane $x_D = 0$
  when starting from $x_D = \lambda > 0$.
- **Note**: Integrating $f_{\mathbf{N}}(\mathbf{n})$ over $\mathbb{R}^{D-1}$
  via the hitting-time Gaussian mixture yields total mass $\exp(-(u_D + |u_D|)\lambda)$, which
  equals $1$ when $u_D \le 0$ (drift toward or parallel to the hyperplane $x_D = 0$), but equals
  $\exp(-2 u_D \lambda) < 1$ when $u_D > 0$ (drift away from the hyperplane, where Brownian motion
  escapes to $+\infty$ with positive probability $1 - \exp(-2 u_D \lambda)$).
- **Formal counterexamples and repair (`Defs.lean`)**:
  - Exact integral for all $\mathbf{u} \ne \mathbf{0}$ and $\lambda > 0$:
    `Papers.arxiv_2306_08353.integral_fapDensity` proves
    `∫ n, fapDensity d u lam n = Real.exp (-(verticalPart u + |verticalPart u|) * lam)`.
  - Concrete counterexamples for $d \in \{1, 2\}$ with $\mathbf{u} = (0, \dots, 0, 1)$ and
    $\lambda = 1$:
    `Papers.arxiv_2306_08353.not_isProbabilityDensity_fapDensity_outward_one` and
    `Papers.arxiv_2306_08353.not_isProbabilityDensity_fapDensity_outward_two`.
  - Sharp characterization:
    `Papers.arxiv_2306_08353.isProbabilityDensity_fapDensity_iff` proves
    `IsProbabilityDensity (fapDensity d u lam) ↔ verticalPart u ≤ 0` for all $u \ne 0$ and
    $\lambda > 0$. Note that for the VDFAP model (`section2-2.tex`, line 149, Section II-C),
    the paper's convention $\mathbf{v} = [0, \dots, 0, -v]^\top$ together with $|u|$ in the
    exponential factor corresponds to $u_D = -|u| < 0$, which integrates to $1$ unconditionally for
    all $u \ne 0$ (`Papers.arxiv_2306_08353.isProbabilityDensity_vdfapPDF`).

### 2. Reflected Radial Distance Typo in the 2D Modified Helmholtz Green Kernel

- **Source location**: `Appendix0.tex`, line 121 (2D modified Helmholtz Green kernel in Appendix D).
- **Statement in `arXiv:2306.08353v3`**: In the 2D method-of-images Green kernel
  $\tilde{G}(\mathbf{x}; \boldsymbol{\xi}) = \frac{1}{2\pi}(K_0(k \rho_1) - K_0(k \rho_2))$ on the
  upper half-plane $\{(\xi, \eta) : \eta > 0\}$, line 121 defines the reflected radial distance as
  $\rho_2 := \sqrt{(x_2 - \xi)^2 + (x_2 + \eta)^2}$, writing $x_2 - \xi$ in the first squared term
  instead of $x_1 - \xi$.
- **Note**: On the absorbing boundary $\eta = 0$ with $x_1 \ne x_2$ (or
  $\xi \ne 0$), $\sqrt{(x_2 - \xi)^2 + x_2^2} \ne \sqrt{(x_1 - \xi)^2 + x_2^2} = \rho_1$, so the
  literal expression fails the Dirichlet boundary condition $\tilde{G}(\mathbf{x}; (\xi, 0)) = 0$.
- **Formal counterexample and repair (`HelmholtzGreen.lean`)**:
  - Literal definition and counterexample at $\mathbf{x} = (0, 1)$, $\boldsymbol{\xi} = (0, 0) \in
    \partial\mathbb{R}^2_+$ with $k = 1$:
    `Papers.arxiv_2306_08353.helmholtzGreen2DLiteralRho2` and
    `Papers.arxiv_2306_08353.helmholtzGreen2DLiteralRho2_counterexample`.
  - Adjusted formulation using the mirror reflection `planarReflectedPoint` ($\rho_2 = \sqrt{(x_1 - \xi)^2 +
    (x_2 + \eta)^2}$): `Papers.arxiv_2306_08353.helmholtzGreen2D`, boundary vanishing
    `Papers.arxiv_2306_08353.helmholtzGreen2D_eq_zero_on_rxHyperplane`, and exact FAP normal
    derivative identity
    `Papers.arxiv_2306_08353.abs_greenNormalDeriv_driftDiffusionGreen2D_eq_fapDensity`.

### 3. Sub-Unit Total Hitting Mass for the Zero-Drift 3D Exterior Spherical Receiver

- **Source location**: `Appendix0.tex`, lines 354–364 (exterior spherical Laplace Poisson integral
  in Appendix D).
- **Statement in `arXiv:2306.08353v3`**: Lines 354–362 compute the exterior spherical Laplace
  Poisson integral $\phi(r, \theta, \varphi)$ on $\{\mathbf{x} \in \mathbb{R}^3: \|\mathbf{x}\| =
  r > R\}$ using the surface-area normal-derivative kernel
  $$K_{\mathrm{surf}}(\mathbf{x}, \mathbf{y}) = \frac{r^2 - R^2}{4\pi R \|\mathbf{x} - \mathbf{y}\|^3} = \frac{r^2 - R^2}{4\pi R (r^2 + R^2 - 2 R r \cos\gamma)^{3/2}}$$
  integrated against the spherical surface-area element $dS_{\mathbf{y}} = R^2 \sin\theta_0 \, d\theta_0 \, d\varphi_0$ on $\|\mathbf{y}\| = R$, which yields the unit-sphere angular kernel
  $$K_{\mathrm{ang}}(\mathbf{x}, \mathbf{y}) = \frac{R(r^2 - R^2)}{4\pi \|\mathbf{x} - \mathbf{y}\|^3} = \frac{R(r^2 - R^2)}{4\pi (r^2 + R^2 - 2 R r \cos\gamma)^{3/2}}$$
  integrated against $\sin\theta_0 \, d\theta_0 \, d\varphi_0$, and conclude that this kernel gives
  the probability density function of the hitting position via the normal-derivative FAP density
  formula in Section III-B.
- **Note**: Zero-drift Brownian motion in $\mathbb{R}^3$ is transient, so
  starting at radius $r > R$ it hits the sphere $\{\|\mathbf{y}\| = R\}$ with total probability
  $R / r < 1$ rather than $1$. Integrating $K_{\mathrm{surf}}(\mathbf{x}, \mathbf{y})$ over the
  sphere of radius $R$ against $R^2 \sin\theta_0 \, d\theta_0 \, d\varphi_0$ (equivalently,
  integrating $K_{\mathrm{ang}}(\mathbf{x}, \mathbf{y})$ against $\sin\theta_0 \, d\theta_0 \, d\varphi_0$,
  i.e., evaluating $\phi$ at constant boundary data $g \equiv 1$) equals $R / r < 1$.
- **Formal counterexample and repair (`SphericalReceiver.lean`)**:
  - Exact surface integral for all $0 < R < r$:
    `Papers.arxiv_2306_08353.exteriorSphereLaplaceSol_const_one` proves
    `exteriorSphereLaplaceSol R (fun _ _ ↦ 1) r θ φ = R / r`.
  - Concrete counterexample at $R = 1$, $r = 2$:
    `Papers.arxiv_2306_08353.exteriorSphereLaplaceSol_one_two_ne_one` proves the total mass is
    $1 / 2 \ne 1$.
  - Adjusted formulation (conditional angular density on $[0, \pi] \times [0, 2\pi]$ obtained by dividing
    by $R / r$): `Papers.arxiv_2306_08353.exteriorSphereConditionalAngularDensity`, nonnegativity
    `Papers.arxiv_2306_08353.exteriorSphereConditionalAngularDensity_nonneg`, and unit-mass
    normalization `Papers.arxiv_2306_08353.integral_exteriorSphereConditionalAngularDensity_eq_one`.

## Source & Attribution

- **Title**: *Characterizing First Arrival Position Channels: Noise Distribution and Capacity Analysis*
- **Author(s)**: Yen-Chi Lee, Yun-Feng Lo, Jen-Ming Wu, Min-Hsiu Hsieh
- **Copyright**: Copyright © 2023 Yen-Chi Lee, Yun-Feng Lo, Jen-Ming Wu, Min-Hsiu Hsieh (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.08353 (`arXiv:2306.08353v3`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This directory formalizes the mathematical definitions, constructions, intermediate lemmas,
propositions, theorems, corollaries, and analytical appendices of `arXiv:2306.08353v3` inside
`namespace Papers.arxiv_2306_08353` (exported via `Papers/arxiv_2306_08353/`).

- **Version**: Formalized against `arXiv:2306.08353v3` (compiled root `main.tex`
  and its active `\input` files `header.tex`, `abstract.tex`, `section1.tex`, `section2-1.tex`,
  `section2-2.tex`, `section3.tex`, `section4.tex`, `section5.tex`, `section6.tex`, `section7.tex`,
  `Appendix1.tex`, `Appendix2.tex`, `Appendix3.tex`, and `Appendix0.tex`).
- **Numerical simulation figures (Section VI)**: Section VI (`section6.tex`) includes Monte Carlo
  simulation descriptions and empirical density/capacity plots (Figures 3–5), which are non-theorem numerical
  illustrations; all analytical properties stated in Section VI-B (zero-drift divergence,
  monotonicity in transmit power `P`, antitonicity in transmitter–receiver distance `λ`, strict
  positivity, and two-sided operating-point bounds) are proved in `CapacityBounds.lean` and
  `MomentsStability.lean`.

## Module Map

| Module | Source Sections | Key Formalized Results |
|:--- |:--- |:--- |
| `SystemModel.lean` | Section II-A (`section2-1.tex`) | `SolvesAdvectionDiffusion`, `IsTimeHomogeneousItoDiffusion`, `driftedIsotropicBrownian`, `isTimeHomogeneousItoDiffusion_driftedIsotropicBrownian`, `isTimeHomogeneousItoDiffusion_multiWiener`, `fokkerPlanckRHS`, `fokkerPlanckRHS_isotropic_eq`, `solvesAdvectionDiffusion_iff_solvesFokkerPlanck`, `SolvesAdvectionDiffusion.const_mul` |
| `Defs.lean` | Sections II-B & II-C (`section2-2.tex`) | `fapDensity`, `vdfapPDF`, `vdfapMeasure`, `besselK_three_halves_elementary`, `fapDensity_eq_hittingTime_mixture`, `integral_fapDensity`, `isProbabilityDensity_fapDensity_iff`, `tendsto_fapDensity_zero_drift`, `isProbabilityMeasure_vdfapMeasure` |
| `DiffusionGenerator.lean` | Section III-A (`section3.tex`) | `itoDiffusionOp`, `itoDiffusionOp_eq_inner_gradient_add_trace_hessian`, `isotropicDiffusionOp`, `diffusionSemigroup`, `diffusionSemigroup_add`, `integral_driftedIsotropicBrownian_sub_eq`, `tendsto_driftedIsotropicBrownian_generator` |
| `DynkinFormula.lean` | Section III-B (`section3.tex`) | `integral_stopped_le_driftedIsotropicBrownian_eq`, `integral_stopped_driftedIsotropicBrownian_eq`, `integrable_firstExitTime_driftedIsotropicBrownian_of_isBounded`, `integral_stopped_eq_of_solvesEllipticDirichletBVP_of_isBounded` |
| `GreenFramework.lean` | Section III-B (`section3.tex`) | `integral_stopped_ball_eq_of_solvesEllipticDirichletBVP`, `ae_firstExitTime_channelHalfSpace_lt_top`, `integral_firstExitTime_channelHalfSpace`, `integral_stopped_channelHalfSpace_eq_fapDensity`, `eq_of_forall_integral_contDiff_hasCompactSupport_eq` |
| `HelmholtzGreen.lean` | Appendix D (`Appendix0.tex`, lines 10–316) | `solvesEllipticDirichletBVP_iff_solvesHelmholtzDirichletBVP`, `helmholtzGreen2D`, `driftDiffusionGreen2D`, `abs_greenNormalDeriv_driftDiffusionGreen2D_eq_fapDensity`, `helmholtzGreen3D`, `driftDiffusionGreen3D`, `abs_greenNormalDeriv_driftDiffusionGreen3D_eq_fapDensity` |
| `OpenDomainBVP.lean` | Section III-B (`section3.tex`, lines 231–281) | `integral_stopped_eq_of_solvesEllipticDirichletBVP`, `fapDensity_eq_abs_greenNormalDeriv` |
| `Green3DPoissonExt.lean` | Appendix D (`Appendix0.tex`, lines 246–315) | `driftDiffusionGreen3DPoissonExt`, `green3DKernelFormula`, `contDiffOn_green3DKernelFormula`, `contDiffOn_and_pde_green3DIntegral` |
| `HalfSpaceGreenBVP.lean` | Section III-B & Appendix D (`section3.tex`, `Appendix0.tex`) | `solvesEllipticDirichletBVP_driftDiffusionGreen3DPoissonExt`, `fapDensity_two_eq_abs_greenNormalDeriv_via_bvp` |
| `SphericalReceiver.lean` | Appendix D (`Appendix0.tex`, lines 319–364) | `exteriorSphereGreen3D`, `abs_greenNormalDeriv_exteriorSphereGreen3D`, `harmonicAt_exteriorSpherePoissonKernel`, `exteriorSphereLaplaceSol_const_one`, `integral_exteriorSphereConditionalAngularDensity_eq_one` |
| `CharacteristicFunction.lean` | Section IV-A & Appendix A (`section4.tex`, `Appendix1.tex`) | `besselK_studentT_fourier_pair`, `vdfapPDF_eq_fourier_integral`, `charFun_centralCauchyMeasure`, `charFun_vdfapMeasure`, `charFun_vdfapMeasure_eq_exp`, `tendsto_charFun_vdfapMeasure_zero_drift_eq_centralCauchy` |
| `MomentsStability.lean` | Sections IV-B & IV-C (`section4.tex`) | `densityFirstMoment_vdfapPDF`, `corrMatrix_vdfapMeasure`, `densitySecondMoment_vdfapPDF`, `tendsto_densitySecondMoment_vdfapPDF_zero_drift`, `covariance_coord_vdfapMeasure`, `not_indepFun_coord_vdfapMeasure`, `map_smul_vdfapMeasure`, `not_affine_stable_vdfapMeasure`, `vdfapMeasure_conv`, `indepFun_add_vdfapMeasure` |
| `DifferentialEntropy.lean` | Section V & Appendices B–C (`section5.tex`, `Appendix2.tex`, `Appendix3.tex`) | `integrable_mul_log_vdfapPDF`, `shannonDiffEntropy_vdfapPDF_two`, `vdfapAncillaryH0`, `hasDerivAt_vdfapAncillaryH0`, `luke_cauchyExpIntegral_bounds`, `strictMonoOn_vdfapAncillaryH0` |
| `ChannelMutualInfo.lean` | Section V (`section5.tex`) | `vdfapChannelKernel`, `vdfapInputConstraintSet`, `vdfapCapacity`, `densitySecondMoment_vdfapOutputPDF`, `toReal_channelMutualInfo_vdfapChannelKernel`, `toReal_mutualInfoRV_add_vdfapMeasure` |
| `CapacityBounds.lean` | Sections V & VI-B (`section5.tex`, `section6.tex`) | `sSup_shannonDiffEntropy_vdfapOutputConstraintSet`, `vdfapCapacity_le_upperBound`, `vdfapCapacity_two_le_upperBoundTwo`, `tendsto_vdfapCapacityUpperBoundTwo_zero_drift`, `lowerBound_le_vdfapCapacity`, `vdfapCapacityLowerBoundTwo_le_vdfapCapacity`, `vdfapCapacityLowerBoundTwo_pos`, `vdfapCapacity_mono_power`, `vdfapCapacity_anti_distance` |
