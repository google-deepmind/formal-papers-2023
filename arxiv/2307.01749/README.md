# Formalization of `arXiv:2307.01749`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Geoffrey Beck, David Lannes, and Lisl Weynans, *"A numerical method for wave-structure interactions in the Boussinesq regime"* (`arXiv:2307.01749`).

All declarations reside in `namespace Papers.arxiv_2307_01749`, live under `Papers/arxiv_2307_01749/`, and are proved completely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external axioms.

## Source & Attribution

- **Title**: *A numerical method for wave-structure interactions in the Boussinesq regime*
- **Author(s)**: Geoffrey Beck, David Lannes, Lisl Weynans
- **Copyright**: Copyright © 2023 Geoffrey Beck, David Lannes, Lisl Weynans (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.01749 (`arXiv:2307.01749v1`); arXiv math.NA
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Correspondence

Every compiled mathematical definition, proposition, algebraic/matrix derivation, exact analytical solution, and numerical discretization property in `beck_lannes_weynans.tex` is formalized. Section 4's empirical convergence plots and mesh-refinement figures (`Figures 3–22`) are numerical experiments and carry no additional theorem obligations; all analytical benchmark formulas used in Section 4 (solitary wave ODE and speed formula, Bessel $J_1$ Laplace transform for linear return to equilibrium, and Proposition 4.1 periodic solutions) are formally proved.

Minor typographical discrepancies identified in the source preprint are documented with formal counterexamples and repairs in [Formalization Notes](#formalization-notes).

## Module Map

| Module | Paper Sections / Items | Key Declarations (`Papers.arxiv_2307_01749.*`) |
| --- | --- | --- |
| `Defs.lean` | §1.3, §2.1, App. A.1 | `exteriorDomain`, `jump`, `avg`, `waterDepth`, `swFlux`, `swFlux_eq_paper_form`, `interior_discharge_of_mass_conservation`, `objectMass`, `alphaCoeff`, `betaCoeff`, `tauKappaSq`, `hasDerivAt_alphaCoeff`, `dispersiveTerm`, `dispersiveTerm_trace` |
| `ResolventOperators.lean` | §2.2 ($R_0, R_1$) | `dirichletResolvent`, `neumannResolvent`, `helmholtz_dirichletResolventRight`, `helmholtz_neumannResolventRight`, `helmholtz_homog_unique_right`, `helmholtz_homog_unique_left`, `dirichletResolventRight_deriv_eq_deriv_neumannResolventRight`, `dirichletResolventLeft_deriv_eq_deriv_neumannResolventLeft` |
| `TraceEquations.lean` | §2.2, Proposition 2.1 (`prop1`) | `boussinesq_reduced_momentum_right`, `boussinesq_reduced_momentum_left`, `trace_equation_right`, `trace_equation_left`, `proposition_trace_equations`, `trace_equations_nonvacuous` |
| `AugmentedSystem.lean` | §2.3, App. A.2–A.4, Remark A.3 | `couplingMatrix`, `elimMatrix`, `couplingMatrixTilde`, `couplingDetD`, `couplingDetD_neg`, `couplingMatrixTildeInv`, `couplingMatrixTilde_mul_inv`, `elimMatrix_transforms_system`, `original_system_iff_coupling_ode`, `augmentedVectorField`, `augmentedVectorField_iff_coupling_ode`, `forcedMatrixTilde_mul_inv`, `forced_control_force_iff`, `symMatrix_mul_inv`, `augmented_reduces_to_symmetric` |
| `IVPEquivalence.lean` | §2.4, Proposition 2.2 (`propIVP`), §4.1 | `propIVP_forward_right`, `propIVP_forward_left`, `propIVP_forward`, `propIVP_converse_momentum_right`, `propIVP_converse_momentum_left`, `propIVP_converse_transmission`, `propIVP_converse`, `secondOrderTraceODE_unique`, `propIVP_trace_coincidence_of_transmission`, `propIVP_trace_coincidence`, `waveGeneration_ivp_forward`, `waveGeneration_ivp_converse` |
| `ExplicitSolutions.lean` | §4.1, §4.2.1, §4.3.1 (Prop. 4.1) | `solitaryWave_ode_of_boussinesq`, `solitaryWave_speed_sq_formula`, `besselKernel`, `realLaplaceTransform_besselJ_zero`, `laplaceTransform_besselKernel`, `returnToEquilibrium_denom_ne_zero`, `returnToEquilibrium_laplace`, `proposition_fixed_linear_periodic_solution` |
| `NumericalSchemes.lean` | §3.1–§3.3, §4.1 Remark | `discreteHelmholtzMatrix`, `discreteNeumannTrace`, `neumann_stencil_from_extrapolation`, `discreteHelmholtz_max_principle`, `discreteHelmholtz_det_ne_zero`, `discreteNeumannTrace_taylor_error`, `centered_second_diff_taylor_error`, `lfFlux_eq_canonical`, `lfStep_preserves_symmetry`, `mcStep_preserves_symmetry`, `heunCorrectTheta_eq_heunStep`, `heun_local_truncation_order_two`, `artificialViscosityTerm_eq_second_diff`, `artificialViscosity_coeff_order_two` |
| `Errata.lean` | App. A.2, App. A.3, §4.3.1 | `erratum_quadVec_sign_counterexample`, `erratum_quadVec_contradicts_trace_ode`, `erratum_remcontrol_tilde_counterexample`, `erratum_prop41_shift_counterexample` |

## Formalization Notes

The following minor typographical discrepancies were identified in the compiled LaTeX source `beck_lannes_weynans.tex` (`arXiv:2307.01749`). Each discrepancy is locally repairable without affecting any downstream results in the paper; formal counterexamples to the literal printed expressions are proved under standard Lean axioms in `Papers/arxiv_2307_01749/Errata.lean`, and the corrected expressions are proved in `AugmentedSystem.lean` and `ExplicitSolutions.lean`.

### 1. Sign of $\frac{1}{2}\underline{\zeta}_\pm^2$ in $\mathfrak{Q}_\pm$ (Appendix A.2, `beck_lannes_weynans.tex:1249-1250`)

- **Compiled text**: Appendix A.2 prints
  $$\mathfrak{Q}_+ = +\frac{1}{2}\underline{\zeta}_+^2 - \frac{1}{\underline{h}_+}(-\ell\dot\delta + \langle q_{\mathrm{i}}\rangle)^2, \qquad \mathfrak{Q}_- = +\frac{1}{2}\underline{\zeta}_-^2 - \frac{1}{\underline{h}_-}(\ell\dot\delta + \langle q_{\mathrm{i}}\rangle)^2.$$
- **Discrepancy**: Comparing with the contact-point trace equations in Proposition 2.1 (`beck_lannes_weynans.tex:392-393`) and with the eliminated quadratic terms $\widetilde{\mathfrak{Q}}_\pm$ (`beck_lannes_weynans.tex:1299-1303`), the sign of the $\frac{1}{2}\underline{\zeta}_\pm^2$ term must be negative ($-\frac{1}{2}\underline{\zeta}_\pm^2$). Left-multiplying the literal expression by the elimination matrix $E$ (`beck_lannes_weynans.tex:1254`) yields $-\frac{3}{4\ell}\llbracket \underline{\zeta}^2 / \underline{h}\rrbracket$ in the first component instead of the paper's $-\frac{1}{4\ell}\llbracket \underline{\zeta}^2 / \underline{h}\rrbracket$ (`beck_lannes_weynans.tex:1287`).
- **Formal witness & repair**: `Papers.arxiv_2307_01749.erratum_quadVec_sign_counterexample` and `Papers.arxiv_2307_01749.erratum_quadVec_contradicts_trace_ode` in `Errata.lean`; repaired in `quadVec` and verified in `elimMatrix_transforms_system` (`AugmentedSystem.lean`).

### 2. Missing tildes on $\widetilde{\mathfrak{Q}}_\delta, \widetilde{\mathfrak{Q}}_{\mathrm{i}}$ in Remark A.3 (Appendix A.3, `beck_lannes_weynans.tex:1415,1417`)

- **Compiled text**: Remark `remcontrol` writes the external control force $F_{\mathrm{ext}}$ in terms of $\mathfrak{Q}_\delta$ and $\mathfrak{Q}_{\mathrm{i}}$ (without tildes) rather than the eliminated quadratic terms $\widetilde{\mathfrak{Q}}_\delta$ and $\widetilde{\mathfrak{Q}}_{\mathrm{i}}$ from eq. (A.2) (`beck_lannes_weynans.tex:1287-1294`).
- **Discrepancy**: Substituting the untilded $\mathfrak{Q}_\delta, \mathfrak{Q}_{\mathrm{i}}$ fails to satisfy the second component of the eliminated ODE system (A.2) whenever $\varepsilon \neq 0$ and $\underline{\zeta}_\pm$ or $q_\pm$ is nonzero.
- **Formal witness & repair**: `Papers.arxiv_2307_01749.erratum_remcontrol_tilde_counterexample` in `Errata.lean`; repaired in `forcedControlForce` and proved equivalent in `forced_control_force_iff` (`AugmentedSystem.lean`).

### 3. Spatial argument shift in Proposition 4.1 (Section 4.3.1, `beck_lannes_weynans.tex:994,997`)

- **Compiled text**: Proposition 4.1 writes $\zeta(x \mp \ell, t)$ and $q(x \mp \ell, t)$ on the left-hand sides of lines 994 and 997 while writing $\zeta^{\mathrm{in}}(x \pm \ell)$ and $q^{\mathrm{in}}(x \pm \ell)$ for the initial data at $t = 0$ on lines 1005 and 1007.
- **Discrepancy**: On $\mathcal{E}_\pm = \pm(\ell, \infty)$, the contact point is $y = \pm\ell$, corresponding to local coordinate $X = y \mp \ell = 0$ (i.e. $y = X \pm \ell$). Evaluating the literal shifted formula at $y = \pm\ell$ via $X = y \pm \ell = \pm 2\ell$ introduces a nonzero phase $\pm 2k\ell$ and violates the transmission condition $\llbracket q \rrbracket = 0$ (eq. `linfix2`, `beck_lannes_weynans.tex:978`).
- **Formal witness & repair**: `Papers.arxiv_2307_01749.erratum_prop41_shift_counterexample` in `Errata.lean`; repaired using $X = x \mp \ell$ in `fixedLinearZeta`, `fixedLinearQ`, and `proposition_fixed_linear_periodic_solution` (`ExplicitSolutions.lean`).

### Minor Notation Misprints Noted in Passing

- `beck_lannes_weynans.tex:328` prints $\langle f \rangle = \frac{1}{2}(f(\ell) - f(-\ell))$ with a minus sign instead of the plus sign defined at lines 237 and 1227.
- `beck_lannes_weynans.tex:515` writes $q|_{x=\pm\ell} = \mp \ell \delta + \langle q_{\mathrm{i}} \rangle$ omitting the time derivative dot on $\dot\delta$.
- `beck_lannes_weynans.tex:775` writes the wave-generation compatibility condition as $q^{\mathrm{in}}(x = 0) = g(t = 0)$ rather than at the boundary $x = \ell$ (`beck_lannes_weynans.tex:763,767`).
- `beck_lannes_weynans.tex:1465` prints "for $\mathfrak{Q}_\delta$ and $\mathfrak{Q}_\delta$" omitting the tildes and repeating $\mathfrak{Q}_\delta$ instead of $\widetilde{\mathfrak{Q}}_\delta$ and $\widetilde{\mathfrak{Q}}_+$.
