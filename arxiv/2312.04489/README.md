# Formalization of *Surfaces associated with first-order ODEs* (`arXiv:2312.04489v4`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

During the formalization of Antonio J. Pan-Collantes and José A. Álvarez-García, *"Surfaces associated with first-order ODEs"* (`arXiv:2312.04489v4`, source file `04_resubmissionMJM.tex`), three implicit hypotheses / edge-case clarifications were identified and made explicit in the Lean 4 formalization under standard Lean axioms.

### 1. Remark 3.4: Omitted nondegeneracy hypothesis $\phi_u \neq 0$ for uniqueness of $A$

- **Source location**: `04_resubmissionMJM.tex` (Remark 3.4, §3).
- **Note**: Remark 3.4 remarks on Proposition 3.3 (where $\phi_u \neq 0$ is assumed) and states unconditionally that $A$ is the only geodesic vector field $V$ on $\mathcal{S}$ satisfying $i_{\partial_x} V = 1$. Without the assumption $\phi_u \neq 0$, uniqueness fails.
- **Lean witness**: `geodesicVecField_dxForm_eq_one_ne_odeVecField_when_phi_zero` in [`AssociatedGeodesics.lean`](Papers/arxiv_2312_04489/AssociatedGeodesics.lean) takes $U = \mathbb{R}^2$ and $\phi(x, u) = 0$ (flat Euclidean metric $g = dx^2 + du^2$), proving that $V = \partial_x + \partial_u$ lifts to a geodesic vector field on $\mathcal{S}$ with $dx(V) = 1$ and $g(\partial_x, V) = 1$ everywhere, yet $V \neq A = \partial_x$.
- **Amended formalization**: `eq_odeVecField_of_isGeodesicVecField_dxForm_eq_one` in [`AssociatedGeodesics.lean`](Papers/arxiv_2312_04489/AssociatedGeodesics.lean) proves uniqueness of $A$ under the added hypothesis $\phi_u \neq 0$ on $U$.

### 2. Theorem 3.6 (Proof): Degeneracy of $\phi(x, u) - \Psi(x) = C$ when $\phi_u = 0$

- **Source location**: `04_resubmissionMJM.tex` (proof of Theorem 3.6, §3).
- **Note**: Theorem 3.6 itself holds unconditionally: if the associated surface $\mathcal{S}$ has zero Gaussian curvature, then the ODE integrates locally by quadratures. However, the proof's conclusion that the general solution is given implicitly by $\phi(x, u) - \Psi(x) = C$ (where $\Psi'(x) = A(\phi)$) requires $\phi_u \neq 0$. When $\phi_u = 0$, the expression $F(x, u) = \phi(x, u) - \Psi(x)$ can be identically constant, so $\phi(x, f(x)) - \Psi(x) = C$ holds for functions $f$ that do not solve $du/dx = \phi(x, u)$.
- **Lean witness**: `flatAssoc_phi_sub_psi_const_counterexample` in [`AssociatedSymmetries.lean`](Papers/arxiv_2312_04489/AssociatedSymmetries.lean) sets $U = \mathbb{R}^2$, $\phi(x, u) = x$ (so $\mathcal{K} = 0$ everywhere), and $\Psi(x) = x$ (so $\Psi'(x) = 1 = A(\phi)$). Then $\phi(x, u) - \Psi(x) = 0$ identically, so $f(x) = 0$ satisfies $\phi(x, f(x)) - \Psi(x) = 0$ on $\mathbb{R}$ while failing to solve $du/dx = x$.
- **Amended formalization**: `isODESolution_iff_phi_sub_antideriv_eq_const` in [`AssociatedSymmetries.lean`](Papers/arxiv_2312_04489/AssociatedSymmetries.lean) establishes the implicit characterization $\phi(x, f(x)) - \Psi(x) = C$ under $\phi_u \neq 0$, while `exists_nhds_quadrature_of_gaussianCurvature_assoc_eq_zero` proves Theorem 3.6 unconditionally around every $p_0 \in U$ via the nowhere-vanishing integrating factor $\mu(x, u) = c_0 - \phi_u(x, u)(1 + c_0(x - x_0))$ with $c_0 = \phi_u(p_0) + 1$.

### 3. Theorem 4.8 (Proof, Case 2: $\delta = 0$): Connectedness hypothesis on $U$

- **Source location**: `04_resubmissionMJM.tex` (Theorem 4.8, §4).
- **Note**: In `04_resubmissionMJM.tex`, the authors define all tangential affine fields $J = (ax + b)A$ ($a, b \in \mathbb{R}$) as trivial Jacobi fields relative to $A$ right before Theorem 4.8 (see `IsTangentialAffineJacobiField` and `coordX_smul_deformedVecA_counterexample` in [`DeformedJacobiIntegration.lean`](Papers/arxiv_2312_04489/DeformedJacobiIntegration.lean)). In Case 2 ($\delta = 0$), deducing that a first integral $F$ whose differential vanishes identically on $U$ is constant on $U$ requires $U$ to be connected (`IsPreconnected (U : Set Plane)`).
- **Formalization**: `integration_of_isRelativeJacobiField_deformed` in [`DeformedJacobiIntegration.lean`](Papers/arxiv_2312_04489/DeformedJacobiIntegration.lean) proves Theorem 4.8 on any connected open set $U \subseteq \mathbb{R}^2$ (`IsPreconnected (U : Set Plane)`) excluding `IsTangentialAffineJacobiField` ($J = (c_1 + c_2 x) A$), while `integration_of_isRelativeJacobiField_deformed_of_delta_ne_zero` handles the normal case ($\delta(p_0) \neq 0$) without connectedness or tangential exclusions.

## Source & Attribution

- **Title**: *Surfaces associated with first-order ODEs*
- **Author(s)**: Antonio J. Pan-Collantes, José A. Álvarez-García
- **Copyright**: Copyright © 2023 Antonio J. Pan-Collantes, José A. Álvarez-García (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.04489v4 (`arXiv:2312.04489v4`); *Mediterranean Journal of Mathematics*, 2025 (publication date 2025-06-04)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers every compiled definition, lemma, proposition, theorem, corollary, example, and mathematical remark in `04_resubmissionMJM.tex` (`arXiv:2312.04489v4`), proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry` placeholders and zero custom axioms or external axiomatizations.

All declarations live inside `namespace Papers.arxiv_2312_04489`, built directly over canonical shared manifolds, differential forms, flows, Levi-Civita connections, geodesics, Jacobi fields, Riemannian matrix metrics, and Lambert-$W$ foundations from `Mathlib`, `TauCeti`, and `PaperLib`. Three clarifications/adjustments made explicit during formalization are documented in `## Formalization Notes`.

## Module Map

- [`Papers/arxiv_2312_04489/`](Papers/arxiv_2312_04489/): umbrella module re-exporting all 10 formalization leaves.
- [`Preliminaries.lean`](Papers/arxiv_2312_04489/Preliminaries.lean): planar coordinates on `EuclideanSpace ℝ (Fin 2)`, ODE vector field $A = \partial_x + \phi \partial_u$, graph solutions, first integrals, area form $\Omega = dx \wedge du$, characteristic 1-form $\omega = -\phi\,dx + du$, integrating factors, Poincaré-lemma local quadrature, Lie point symmetries, and symmetrizing factors.
- [`FlowBox.lean`](Papers/arxiv_2312_04489/FlowBox.lean): local flow-box / straightening theorem for pairs of commuting planar vector fields (Theorem 2.6).
- [`ODESymmetries.lean`](Papers/arxiv_2312_04489/ODESymmetries.lean): integral-curve reparametrization onto graph solutions, exactness $dF = \mu\omega$, flow invariance of Lie point symmetries, and $\partial_u$-symmetrizing factor PDEs.
- [`SurfaceGeometry.lean`](Papers/arxiv_2312_04489/SurfaceGeometry.lean): smooth `2 × 2` matrix Riemannian metrics on open subsets of $\mathbb{R}^2$, global orthonormal moving frames $\{e_1, e_2\}$, Koszul covariant derivative formulas, Gauss equation $\mathcal{K} = d\Theta^1_2(e_1, e_2)$, pregeodesics and arc-length reparametrization, Jacobi fields and geodesic variations, and relative Jacobi fields (Definition 2.4, Remark 2.5).
- [`AssociatedMetric.lean`](Papers/arxiv_2312_04489/AssociatedMetric.lean): associated Riemannian metric $g$ (Definition 3.1) and deformed metrics $g_\varepsilon$, global orthonormal frames $\{A, e^{-\varepsilon}\partial_u\}$ and $\{A, \partial_u\}$ (Remark 3.2), parallel transport of the frame along $A$, geodesic property of $A$ (Proposition 4.3), Remark 4.2 ($g_0 = g$), and Gaussian curvature formulas $K = -\partial_u(A(\phi))$ (Proposition 3.5) and $K_\varepsilon = -A(\Delta_\varepsilon) - \Delta_\varepsilon^2$ (Proposition 4.4).
- [`AssociatedGeodesics.lean`](Papers/arxiv_2312_04489/AssociatedGeodesics.lean): velocity and covariant acceleration of lifted graph curves $\gamma_f(t) = (t, f(t))$, geodesic characterization under $\phi_u \neq 0$ (Proposition 3.3), uniqueness of $A$ among geodesic vector fields with $dx(V)=1$ (Remark 3.4), and supplementary pregeodesic / arc-length reparametrization results.
- [`AssociatedSymmetries.lean`](Papers/arxiv_2312_04489/AssociatedSymmetries.lean): orthogonal symmetry projection $V^\perp = V - g(V,A)A$, Jacobi characterization of Lie point symmetries via $A(\rho)=0$, symmetrizing-factor PDE $A^2(\delta)+K\delta=0$, spherical and hyperbolic nonlinear ODE examples, integrability for flat associated surfaces (Theorem 3.6), and the explicit Lambert-$W$ ODE example (Example 3.7).
- [`SurfaceDeformation.lean`](Papers/arxiv_2312_04489/SurfaceDeformation.lean): deformation family $\mathcal{G}$ (Proposition 4.1), auxiliary operators $\mathfrak{T}_\varepsilon = A + \Delta_\varepsilon$ and $\mathfrak{S}_\varepsilon = A - \Delta_\varepsilon$ (Definition 4.5), characterization of integrating factors (Lemma 4.6), operator identity $\mathfrak{T}_\varepsilon \circ \mathfrak{S}_\varepsilon = A^2 + \mathcal{K}_\varepsilon$ (Lemma 4.7), and open-domain quadrature helpers.
- [`DeformedJacobiIntegration.lean`](Papers/arxiv_2312_04489/DeformedJacobiIntegration.lean): frame decomposition of relative Jacobi fields on $\mathcal{S}_\varepsilon$, PDE characterization $A^2(\sigma)=0$ and $A^2(\delta)+\mathcal{K}_\varepsilon\delta=0$, integration by quadratures for $\delta \neq 0$, trivial tangential affine fields $J = (ax + b)A$, and Theorem 4.8.
- [`ConstantCurvatureDeformation.lean`](Papers/arxiv_2312_04489/ConstantCurvatureDeformation.lean): quadrature integration from constant-curvature deformations (Theorem 4.9, Corollary 4.12), worked deformations to $K_\varepsilon = 1$ for $du/dx = u^2$ (Example 4.10) and $K_\varepsilon = -1$ for $du/dx = (1 - 3xu)/x^2$ (Example 4.11), zero-curvature integrating-factor deformation $\varepsilon = \ln\mu$ (Proposition 4.13), and volume-form invariance $\mathcal{L}_A \mathbf{\Omega}_\varepsilon = 0$.
