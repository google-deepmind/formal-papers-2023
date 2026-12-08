# Molecular Communication for Quorum Sensing Inspired Cooperative Drug Delivery

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical model, diffusive channel responses, point-process Laplace functionals, and aggregate drug absorption formulas in Yuting Fang, Stuart T. Johnston, Matt Faria, Xinyu Huang, Andrew W. Eckford, and Jamie Evans, *Molecular Communication for Quorum Sensing Inspired Cooperative Drug Delivery* (`arXiv:2303.08015v1`).

## Formalization Notes

All citations below refer to the compiled source `QS_drugDelivery_Final_arXiv.tex` of `arXiv:2303.08015v1`.

### 1. Exterior Domain Hypothesis in Theorem 3 (Eq. (3))

- **Source location**: Section III, Theorem 3 (Eq. (3)) and Appendix B (inline absorbing-receiver hitting-rate density).
- **Note**: Theorem 3 states the steady-state hitting rate of drug molecules at an absorbing sphere of radius $R_{\mathrm{ab}}$ centered at $\vec{x}_{\mathrm{ab}}$ due to continuous point emission at rate $q_{\mathrm{D}}$ from $\vec{x}_i$ as
  $$\overline{h}(\vec{x}_{\mathrm{ab}} \mid \vec{x}_i) = \exp\!\left(\sqrt{\frac{k_{\mathrm{D}}}{D_{\mathrm{D}}}}(R_{\mathrm{ab}} - |\vec{x}_{\mathrm{ab}} - \vec{x}_i|)\right)\frac{q_{\mathrm{D}} R_{\mathrm{ab}}}{|\vec{x}_{\mathrm{ab}} - \vec{x}_i|}$$
  under the hypothesis $|\vec{x}_{\mathrm{ab}} - \vec{x}_i| \neq 0$. Integrating the inline first-passage hitting-rate density of Appendix B over $t \in (0, \infty)$ yields this expression when the point transmitter lies strictly outside the absorbing sphere ($R_{\mathrm{ab}} < \|\vec{x}_{\mathrm{ab}} - \vec{x}_i\|$). For an interior nonzero point source ($0 < \|\vec{x}_{\mathrm{ab}} - \vec{x}_i\| < R_{\mathrm{ab}}$), the integral evaluates instead to
  $$-\exp\!\left(\sqrt{\frac{k_{\mathrm{D}}}{D_{\mathrm{D}}}}(\|\vec{x}_{\mathrm{ab}} - \vec{x}_i\| - R_{\mathrm{ab}})\right)\frac{q_{\mathrm{D}} R_{\mathrm{ab}}}{\|\vec{x}_{\mathrm{ab}} - \vec{x}_i\|} < 0,$$
  while Eq. (3) exceeds the emission rate $q_{\mathrm{D}}$ when $k_{\mathrm{D}} = 0$. Similarly, in Theorem 4 (Eq. (8)), interpreting the absorbing kernel as the physical steady-state hitting rate requires the tumor sphere $\overline{B}(\vec{x}_{\mathrm{ab}}, R_{\mathrm{ab}})$ to be disjoint from the B-NM region $B(0, R_1)$ ($R_1 + R_{\mathrm{ab}} < \|\vec{x}_{\mathrm{ab}}\|$).
- **Lean counterexample and amended statement**:
  - Counterexample on `EuclideanSpace ℝ (Fin 3)` (`R_ab = 1`, `x_ab = 0`, `x_i = (1 / 2) • e₀`, `q_D = 1`, `D_D = 1`, `k_D = 0`, where `‖x_ab - x_i‖ = 1 / 2 ≠ 0` yet the integral is `-2` and Eq. (3) evaluates to `2 > q_D`): `Papers.arxiv_2303_08015.absorbingImpulseHittingRate_interior_counterexample` in `Papers/arxiv_2303_08015/ChannelResponse.lean`.
  - Repaired exterior statements: `Papers.arxiv_2303_08015.absorbingContinuousKernel_eq_integral` (with `R_ab < ‖x_ab - x_i‖`) in `Papers/arxiv_2303_08015/ChannelResponse.lean`, `Papers.arxiv_2303_08015.absorbingImpulseHittingRate_integral_interior` (for `0 < ‖x_ab - x_i‖ < R_ab`), and `Papers.arxiv_2303_08015.expectedAggAbsorptionRate_eq_timeIntegral_shotNoise` (with `R₁ + R_ab < ‖x_ab‖`) in `Papers/arxiv_2303_08015/AggregateAbsorption.lean`.

### 2. Minor Typographical Notes in Section IV and Appendix B

- **Section IV, Eq. (9)**: The factor $\mathcal{F}(\vec{x}, \vec{x}_{\mathrm{ab}}, \alpha, \beta)$ writes $\Lambda(\vec{x}, \vec{x}_{\mathrm{ab}})$ with two arguments in place of the four-argument distance function $\Lambda(\vec{x}, \vec{x}_{\mathrm{ab}}, \alpha, \beta)$ defined inline immediately after Eq. (9).
- **Appendix B**: The section heading duplicates "Theorem 1" in place of "Theorem 2" ("Proof of Theorem 1, Theorem 1, and Theorem 3"), and the concluding sentence writes $k_{\mathrm{QS}}$ and $q_{\mathrm{QS}}$ in place of $k_{\mathrm{D}}$ and $q_{\mathrm{D}}$.

## Source & Attribution

- **Title**: *Molecular Communication for Quorum Sensing Inspired Cooperative Drug Delivery*
- **Author(s)**: Yuting Fang, Stuart T. Johnston, Matt Faria, Xinyu Huang, Andrew W. Eckford, Jamie Evans
- **Copyright**: Copyright © 2023 Yuting Fang, Stuart T. Johnston, Matt Faria, Xinyu Huang, Andrew W. Eckford, Jamie Evans (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.08015 (`arXiv:2303.08015v1`); arXiv q-bio.QM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations in `Papers.arxiv_2303_08015` are proved completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

- **Formalized analytical results**:
  - **Section III & Appendix B (Continuous-Emission Channel Responses)**: Closed-form inverse-Gaussian Laplace integral (`integral_rpow_neg_three_halves_exp`), steady-state off-diagonal passive spherical receiver response under the uniform concentration assumption (`passiveContinuousKernel_eq_integral_uca`, Theorem 1, Eq. (1)), self-emission passive receiver limit and 3D screened Yukawa ball integral (`passiveSelfResponse_eq`, `tendsto_passiveInteriorSteady_nhdsGT_zero`, `passiveSelfResponse_eq_ball_integral`, Theorem 2, Eq. (2) and Appendix B Eqs. (B.1)–(B.3)), and exterior absorbing spherical receiver hitting rate (`absorbingContinuousKernel_eq_integral`, Theorem 3, Eq. (3)) with the sharp exterior separation hypothesis `R_ab < ‖x_ab - x_i‖` (see `## Formalization Notes`).
  - **Section IV & Appendix C (Quorum-Sensing Activation Probability)**: Effective residual spatial density `effectiveDensity`, upper Poisson tail `poissonTail`, probability generating functional (PGFL) Laplace transform on 3D Euclidean balls (`aggObsLaplace_eq_expectation`, Eq. (6) and Appendix C Eqs. (C.1)–(C.7)), and differentiation under the integral sign yielding the expected activation probability (`lem_prob_expectedActivationProb`, Lemma 1, Eq. (5)), along with `[0, 1]` bounds and threshold antitonicity.
  - **Section IV & Appendix D (Aggregate Drug Absorption Rate)**: Measurability of the expected activation probability (`measurable_expectedActivationProb`), Campbell's theorem evaluation of the uncoupled QS-activated drug shot noise (`the_AggDrug_expectedAggAbsorptionRate`, Theorem 4, Eqs. (7)–(9) and Appendix D Eq. (D.1)), 3D spherical-coordinate evaluation (`integral_ball_absorbing_mul_expectedActivationProb_eq_spherical`), and end-to-end synthesis with time-integrated hitting rates (`expectedAggAbsorptionRate_eq_timeIntegral_shotNoise`).
- **Modeling scope**: Following Section IV of `arXiv:2303.08015v1`, Lemma 1 evaluates the activation probability under the paper's Poisson instantaneous molecule-count approximation, and Theorem 4 evaluates the aggregate absorption rate under the paper's mean-field uncoupling of individual B-NM activation probabilities. Particle-based numerical simulations in Section V and Appendix A are not formalized, while joint satisfiability of the biophysical parameter regime of Table I is verified in `table1_biophysical_parameters_joint_satisfiability`.

## Module Overview

| Source Section | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Sections IV & Appendices C–D (3D Spherical Geometry) | `Papers/arxiv_2303_08015/SphericalCoordinates3D.lean` | `sphericalPoint3D`, `sphericalDist3D`, `integral_ball_eq_spherical`, `integral_ball_eq_spherical_alpha_r_beta`, `integral_ball_radial_offset_eq_spherical` |
| Section III & Appendix B (Theorems 1–3) | `Papers/arxiv_2303_08015/ChannelResponse.lean` | `integral_rpow_neg_three_halves_exp`, `passiveContinuousKernel_eq_integral_uca`, `passiveSelfResponse_eq`, `tendsto_passiveInteriorSteady_nhdsGT_zero`, `passiveSelfResponse_eq_ball_integral`, `absorbingContinuousKernel_eq_integral`, `absorbingImpulseHittingRate_interior_counterexample` |
| Section IV & Appendix C (Lemma 1) | `Papers/arxiv_2303_08015/ActivationProbability.lean` | `effectiveDensity`, `poissonTail`, `hasLaw_poissonMeasure_prob_ge`, `aggMeanObs`, `aggObsLaplace_eq_expectation`, `lem_prob_expectedActivationProb` |
| Section IV & Appendix D (Measurability) | `Papers/arxiv_2303_08015/ActivationMeasurability.lean` | `measurable_expectedActivationProb` |
| Section IV, Appendix D & Section V Table I (Theorem 4) | `Papers/arxiv_2303_08015/AggregateAbsorption.lean` | `sphericalTumorDist`, `aggAbsorptionSphericalFactor`, `expectedAggAbsorptionRate`, `the_AggDrug_expectedAggAbsorptionRate`, `expectedAggAbsorptionRate_eq_timeIntegral_shotNoise`, `table1_biophysical_parameters_joint_satisfiability` |
| Root Export | `Papers/arxiv_2303_08015/` | Re-exports all five modules above |
