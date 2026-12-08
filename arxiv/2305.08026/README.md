# Magnetic Fields with General Omnigenity (`arXiv:2305.08026v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical model, coordinate transformations, exact omnigenity
proofs, parameter-space dimension scaling, and confinement error metrics in *Magnetic Fields with
General Omnigenity* by Daniel W. Dudt, Alan G. Goodman, Rory Conlin, Dario Panici, and Egemen
Kolemen.

## Source & Attribution

- **Title**: *Magnetic Fields with General Omnigenity*
- **Author(s)**: Daniel W. Dudt, Alan G. Goodman, Rory Conlin, Dario Panici, Egemen Kolemen
- **Copyright**: Copyright © 2023 Daniel W. Dudt, Alan G. Goodman, Rory Conlin, Dario Panici, Egemen Kolemen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.08026 (`arXiv:2305.08026v3`); DOI: https://doi.org/10.1017/S0022377824000151; Journal of Plasma Physics 90, no. 1 (2024): 905900120
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Formalizes all analytical definitions, coordinate systems, boundary-condition characterizations,
exact omnigenity (bounce-distance invariance) derivations, single-valuedness amplitude criteria,
parameter-space dimension and asymptotic scaling results, optimization residuals and confinement
error metrics, and concrete OP/OH/OT target configurations from Sections 1–3 of `arXiv:2305.08026v3`.
The numerical DESC/NEO/SIMPLE equilibrium optimizations, Table 1 metrics, and Figures 3–4
simulation plots in Section 3 are empirical software runs and are outside the scope of deductive
proof.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2305_08026/` | Public umbrella exporting all three submodules. |
| `Papers/arxiv-2305.08026/Defs.lean` | Helicity `(M, N)` and contour trichotomy, Boozer field line label $\alpha$ (Eq. 2.1), bounce distance $\delta$, magnetic well predicate `IsMagneticWellShape` (Eqs. 2.2–2.3) with concrete analytical well witness `fig2MagneticWell`, mirror ratio $\Delta$ (Eq. 3.4), Boozer helicity coordinate $h(\theta_B, \zeta_B)$ (Eq. 2.6), functional axisymmetry and quasi-symmetry predicates (`IsAxisymmetricField`, `IsQuasiSymmetricField`), Chebyshev-Fourier expansion $h(\rho, \eta, \alpha)$ (Eqs. 2.7–2.8), and linear even-mode boundary constraint (Eq. 2.9). |
| `Papers/arxiv-2305.08026/CoordinateMap.lean` | Necessary and sufficient equivalence (`compHelicityCoord_boundary_iff`) between the linear even-mode constraint (Eq. 2.9) and the $B_{\max}$ boundary conditions $h(\rho, -\pi/2, \alpha) = 0$ and $h(\rho, \pi/2, \alpha) = 2\pi$; two-sided $2 \times 2$ matrix inversions and Boozer-to-computational coordinate bijections across poloidal, toroidal, and helical classes (Eqs. 2.11a–c, 2.12a–c); contour-closure periodicity under non-resonance $N - M\iotabar \neq 0$ (`modelBoozerCoords_shift_two_pi_alpha`); straight $B_{\max}$ contour theorem; and single-valuedness bijection (`compHelicityCoord_bijOn_Icc`) under the amplitude bound $\sum_{l,m,n} m \lvert x_{lmn}\rvert < 2$. |
| `Papers/arxiv-2305.08026/Omnigenity.lean` | Exact bounce-difference cancellation $\Delta h = 4\eta$ (Eqs. 2.13a–c), closed-form Boozer bounce distances across all three helicity classes, field-line invariance (`modelBounceDistance_independent_of_alpha`, `hasDerivAt_modelBounceDistance_alpha`), parameter count $(L_\rho + 1)(M_\eta + 1)(2N_\alpha + 1)$ and exact $\Theta(M_\eta^3)$ vs $\Theta(M_\eta^2)$ asymptotic scaling, quasi-symmetry factorization $B = \tilde{B}(\rho, h)$ at $N_\alpha = 0$, optimization residuals and confinement error metrics (Eqs. 2.10, 3.1–3.3), and verification of the Figure 2 OP, Section 3.2 OH, and Section 3.3 OT non-quasi-symmetric target configurations showing strict separation $\mathrm{QS} \subsetneq \mathrm{Omnigenity}$. |

## Key Formalized Results

- `Papers.arxiv_2305_08026.fieldLineLabel_shift_closed_contour`: $\alpha$ increases by $2\pi$ along one closed constant-$B$ contour of helicity $(M, N)$ (Section 2, Eq. 2.1).
- `Papers.arxiv_2305_08026.fig2MagneticWell_isMagneticWellShape`: non-vacuity instantiation of `IsMagneticWellShape` using the concrete analytical well profile $B(\rho, \eta) = 1 - \frac{1}{5}\cos(2\eta)$ (qualitatively modeling the Figure 2 left-panel profile, where `main.tex` uses a monotonic spline without specifying analytic knot values), with strict monotonicity, four evaluated knots at `wellKnot 3 j`, mirror ratio $\Delta = 1/5$, and unique conjugate bounce points `IsMagneticWellShape.unique_bounce_points`.
- `Papers.arxiv_2305_08026.IsAxisymmetricField.isQuasiSymmetric_toroidal`: every axisymmetric field is quasi-axisymmetric (Figure 1, Section 1).
- `Papers.arxiv_2305_08026.compHelicityCoord_boundary_iff`: necessary and sufficient characterization of $h(\rho, -\pi/2, \alpha) = 0$ and $h(\rho, \pi/2, \alpha) = 2\pi$ via the linear even-mode constraint (Section 2.2, Eq. 2.9).
- `Papers.arxiv_2305_08026.computationalToBoozer_iff` and `forwardMatrix*_mul_inverseMatrix*`: exact coordinate bijection and two-sided matrix inversion across all three helicity regimes (Section 2.3, Eqs. 2.11–2.12).
- `Papers.arxiv_2305_08026.compHelicityCoord_bijOn_Icc`: single-valuedness bijection $\eta \mapsto h(\rho, \eta, \alpha) : [-\pi/2, \pi/2] \to [0, 2\pi]$ under the explicit amplitude bound $\sum m \lvert x_{lmn}\rvert < 2$ (Section 2.4, line 318).
- `Papers.arxiv_2305_08026.compHelicityCoord_bounce_diff`, `modelBounceDistance_{poloidal,toroidal,helical}`, and `hasDerivAt_modelBounceDistance_alpha`: exact bounce-distance cancellation $\Delta h = 4\eta$, closed-form bounce distances, and $\partial\delta / \partial\alpha = 0$ (Section 2.4, Eqs. 2.13a–c; Section 3).
- `Papers.arxiv_2305_08026.card_paramIndexSet`, `paramCount_isTheta_cubic_and_quadratic`, and `quasiSymmetric_target_factors_through_h`: $(L_\rho + 1)(M_\eta + 1)(2N_\alpha + 1)$ parameter count, $\Theta(M_\eta^3)$ vs $\Theta(M_\eta^2)$ scaling, and quasi-symmetry factorization at $N_\alpha = 0$ (Section 2.4).
- `Papers.arxiv_2305_08026.concrete_configurations_amplitude_bounds` and `concrete_configurations_omnigenous_and_non_quasiSymmetric`: verification of the Figure 2 OP, Section 3.2 OH, and Section 3.3 OT target configurations and strict separation of general omnigenity from quasi-symmetry.
