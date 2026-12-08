# `arxiv-2309.01205` — Generalized Sphere Packings on 3-Dimensional Manifolds with Boundary

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Xu Xu and Chao Zheng**, *Rigidity and deformation of generalized sphere
packings on 3-dimensional manifolds with boundary* (`arXiv:2309.01205`,
`tangential_sphere_packing.tex`).

- **Umbrella target**: `Papers.arxiv_2309_01205` ([`Papers/arxiv_2309_01205/`](Papers/arxiv_2309_01205/))
- **Namespace**: `Papers.arxiv_2309_01205`
- **Axioms**: Standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound` — zero `sorry`, zero custom or megatheorem axioms)

---

## Formalization Notes

Source: Xu Xu and Chao Zheng, *Rigidity and deformation of generalized sphere packings on
3-dimensional manifolds with boundary* (`tangential_sphere_packing.tex`).

All repair hypotheses below follow the formalization notes: exact source location,
mathematical explanation, compiling Lean counterexample satisfying all remaining original hypotheses,
and sharp amended theorem alongside valid general cases.

---

### Note 1: Smooth-Embedding Claim in Lemma 4.1

1. **Exact source location**: `tangential_sphere_packing.tex`,
   Section 4, lines 785–789 (Lemma 4.1):
   > *"If $f:\Omega \rightarrow \mathbb{R}$ is a $C^1$-smooth strictly convex function on an open
   > convex set $\Omega \subset \mathbb{R}^n$, then its gradient $\nabla f:\Omega \rightarrow
   > \mathbb{R}^n$ is injective. Furthermore, $\nabla f$ is a smooth embedding."*

2. **Mathematical counterexample**:
   The first sentence ($\nabla f$ is injective on $\Omega$) is valid for every differentiable
   strictly convex function on any convex set, and is the only part needed for the global rigidity
   conclusion of Theorem 1.3. However, the second sentence (*"$\nabla f$
   is a smooth embedding"*) does not hold even when $f$ is $C^\infty$:
   on the open convex set $\Omega = \mathbb{R}^1$, the quartic potential $f(x) = x^4$ is $C^\infty$
   and strictly convex on $\mathbb{R}$, with smooth gradient $\nabla f(x) = 4x^3$, yet
   $D(\nabla f)(0) = 0$ is singular (so $\nabla f$ fails to be an immersion at $0$) and its inverse
   $y \mapsto (y/4)^{1/3}$ is not differentiable at $0$ (so $\nabla f$ is not a smooth embedding).
   In the paper's setting of $G$ on $\Omega = \mathbb{R}_{>0}^N$, Corollary 3.9
   proves $\mathrm{Hess}_r G = -\Lambda(r) > 0$ everywhere on $\Omega$,
   supplying the omitted nonsingular-Hessian hypothesis.

3. **Compiling Lean counterexample**:
   `Papers.arxiv_2309_01205.quartic_counterexample_lem_analysis` in
   `Papers/arxiv-2309.01205/ConvexAnalysis.lean` proves on `EuclideanSpace ℝ (Fin 1)` that
   `quarticPotential x = (x 0) ^ 4` satisfies `IsOpen Set.univ`, `Convex ℝ Set.univ`,
   `ContDiff ℝ (⊤ : ℕ∞) quarticPotential`, `StrictConvexOn ℝ Set.univ quarticPotential`, and
   `∀ x, HasGradientAt quarticPotential (quarticGrad x) x`, while
   `¬ Function.Injective (fderiv ℝ quarticGrad 0)` and
   `∀ inv, (∀ x, inv (quarticGrad x) = x) → ¬ DifferentiableAt ℝ inv 0`.

4. **Sharp amended theorem alongside valid general cases**:
   - **Valid general first sentence** (no extra hypotheses; proved on arbitrary real normed / inner
     product spaces): `Papers.arxiv_2309_01205.strictConvexOn_fderiv_injOn`,
     `Papers.arxiv_2309_01205.strictConvexOn_grad_injOn`, and
     `Papers.arxiv_2309_01205.strictConvexOn_coordGrad_injOn` (`ConvexAnalysis.lean`), giving
     unconditional global rigidity `Papers.arxiv_2309_01205.eq_of_scalarCurvature_eq`
     (`Rigidity.lean`).
   - **Sharp repaired second sentence** (adding injectivity/bijectivity of the derivative of
     $\nabla f$, or positive definiteness of the Hessian):
     `Papers.arxiv_2309_01205.smooth_openEmbedding_of_injOn_bijective_fderiv`,
     `Papers.arxiv_2309_01205.smooth_openEmbedding_grad_of_nonsingular_hessian`, and
     `Papers.arxiv_2309_01205.smooth_openEmbedding_grad_of_hessian_posDef` (`ConvexAnalysis.lean`),
     yielding `Papers.arxiv_2309_01205.smooth_openEmbedding_scalarCurvature` (`Rigidity.lean`) on
     $\Omega$ via `neg_curvatureJacobian_posDef`.

---

### Note 2: Ambient vs. Interior Convergence in Theorem 1.6 and Theorem 5.1

1. **Exact source location**: `tangential_sphere_packing.tex`,
   Section 1, line 225 (Theorem 1.6) and Section 5, lines 813–814
   (Theorem 5.1):
   > *"If the solution of the combinatorial Ricci flow (Eq. (1)) or the combinatorial Calabi
   > flow (Eq. (2)) converges, there exists a non-degenerate generalized sphere packing metric
   > $\overline{r}$ with combinatorial scalar curvature $\overline{K}$."*

   (Compare Section 5, line 819 of the proof: *"If $\overline{r}:= r(+\infty) =
   \lim_{t\rightarrow +\infty} r(t)$ exists in $\Omega$, then $K(\overline{r}) =
   \lim_{t\rightarrow +\infty} K(r(t))$ exists..."*)

2. **Mathematical counterexample**:
   If "converges" is read in the ambient Euclidean space $\mathbb{R}^N$ without requiring the limit
   to belong to the open admissible space $\Omega = \mathbb{R}_{>0}^N$, the statement is false for
   **both** the combinatorial Ricci flow and the combinatorial Calabi flow. On any ideal 3-manifold
   triangulation $(\Sigma, \mathcal{T})$, every metric $r \in \Omega$ has positive dihedral angles,
   so every vertex triangle has area strictly less than $\pi$ and
   $K_i(r) = 2\pi\chi(\Sigma_i) + \mathrm{Area}(\Sigma_i)(r) < 2\pi\chi(\Sigma_i) + d_i\pi$.
   On $K_0 = \partial\Delta^4$ (`Fin 5`, where $\chi(\Sigma_i) = 2$ and $d_i = 4$), every
   $r \in \Omega(K_0)$ satisfies $K_i(r) < 8\pi$; thus $\overline{K} = (8\pi, \dots, 8\pi)$ admits
   **no** non-degenerate generalized sphere packing metric. Yet along equal positive radii
   $r(t) = (u(t), \dots, u(t))$ with $g(u) = \arcsin(\tanh u / \sqrt{1 + 3\tanh^2 u})$, the Ricci
   and Calabi flow vector fields reduce to $-24 g(u)$ and $-576 g'(u) g(u)$, both of which are
   $C^\infty$ on $\mathbb{R}$ with linearly stable equilibrium $u = 0$ ($g(0) = 0$, $g'(0) = 1$).
   Hence for small $u_0 > 0$, both flows exist globally in $\Omega(K_0) = (0, \infty)^5$ for all
   $t \in [0, \infty)$ and converge exponentially in $\mathbb{R}^5$ to
   $(0, \dots, 0) \in \partial\Omega(K_0)$, while no $\overline{r} \in \Omega(K_0)$ realizes
   $\overline{K}$.

3. **Compiling Lean counterexample**:
   `Papers.arxiv_2309_01205.ricci_and_calabi_ambient_tendsto_counterexample` (supported by
   `Papers.arxiv_2309_01205.scalarCurvature_lt_two_pi_eulerChar_add_deg_pi` and
   `Papers.arxiv_2309_01205.not_exists_metric_eight_pi_standardFourSimplexBoundary`) in
   `Papers/arxiv-2309.01205/BoundaryDegeneration.lean`.

4. **Sharp amended theorem**:
   Requiring convergence to a limit in $\Omega = \mathrm{admissibleSpace}\, K$ (matching line 819 of
   the paper's proof), `Papers.arxiv_2309_01205.exists_metric_of_ricciFlow_tendsto` and
   `Papers.arxiv_2309_01205.exists_metric_of_calabiFlow_tendsto` (`CurvatureFlows.lean`), together
   with their existential forms
   `Papers.arxiv_2309_01205.exists_metric_of_ricciFlow_converges_in_admissibleSpace` and
   `Papers.arxiv_2309_01205.exists_metric_of_calabiFlow_converges_in_admissibleSpace`
   (`BoundaryDegeneration.lean`), prove that the limit is a non-degenerate generalized sphere
   packing metric with combinatorial scalar curvature $\overline{K}$.

---

### Proof-Level Technical Clarifications (No Added Theorem Hypotheses)

1. **Interior basepoint for the energy potential $G$ (Section 4, line 777)**:
   Line 777 writes $G = -\int_0^r \sum_{i=1}^N K_i\,dr_i$, where the lower integration limit
   $0 \notin \Omega = \mathbb{R}_{>0}^N$ lies on the boundary. Integrating along straight segments
   in $\Omega$ from the interior unit basepoint $r_0 = (1, \dots, 1) \in \Omega$
   (`Papers.arxiv_2309_01205.energyPotential` in `Rigidity.lean`) yields a globally well-defined
   $C^\infty$ strictly convex potential on $\Omega$ satisfying $\nabla_r G = -K$ and
   $\mathrm{Hess}_r G = -\Lambda > 0$ identically, proving Theorem 1.3
   without any extra hypothesis.

2. **Sharp vs. strict constant $\mathcal{C}_1(M)$ in Lemma 5.2 (lines 851 & 877–884)**:
   Lemma 5.2 asserts the existence of $\mathcal{C}_1(M) > 0$ with strict inequality
   $\mathrm{Area}(\triangle_i) > \mathcal{C}_1(M)$ on $(0, M]^4$ and
   $\mathrm{Area}(\triangle_i) > \mathcal{C}_2(M, c) > \mathcal{C}_1(M)$ for $r_i < c$, whereas its
   proof defines $\mathcal{C}_1^{\mathrm{sharp}}(M) = \pi - 3\arccos((1+\tanh^2 M)/(1+3\tanh^2 M))$
   and obtains the non-strict inequality $\mathrm{Area}(\triangle_i) \geq
   \mathcal{C}_1^{\mathrm{sharp}}(M)$ (attained with equality at $r = (M, M, M, M)$). Both versions
   are proved in `Jacobian.lean`: `spVertexTriangleArea_const_eq` and
   `spVertexTriangleArea_ge_areaLowerBoundSharp` establish the sharp formula, while
   `exists_pos_lt_spVertexTriangleArea_and_collar` proves the verbatim strict existential statement
   using $\mathcal{C}_1(M) = \mathcal{C}_1^{\mathrm{sharp}}(M + 1) < \mathcal{C}_1^{\mathrm{sharp}}(M)
   < \mathcal{C}_2(M, c)$.

3. **Incident-tetrahedra area sum and automatic lower collar bound in Theorem 1.5
   (lines 219 & 960–974)**:
   Line 961 writes $\mathrm{Area}(\Sigma_i) = d_i\,\mathrm{Area}(\triangle_i)$ as though all $d_i$
   incident vertex triangles had equal area, whereas
   $\mathrm{Area}(\Sigma_i) = \sum_{\sigma \ni i} \mathrm{Area}(\triangle_{\sigma, i})$. Summing the
   per-tetrahedron bounds over all $d_i$ tetrahedra containing $i$ yields the exact global bounds
   $K_i \geq 2\pi\chi(\Sigma_i) + d_i\mathcal{C}_1^{\mathrm{sharp}}(M)$ and
   $K_i > 2\pi\chi(\Sigma_i) + d_i\mathcal{C}_2(M, c)$
   (`ricciLowerCurvatureBound_le_scalarCurvature` and
   `ricciUpperCurvatureBound_lt_scalarCurvature_of_lt` in `CurvatureFlows.lean`). Furthermore,
   `ricciFlow_global_expConv_of_curvature_le_collarBound` requires only the upper collar bound
   $\overline{K}_i \leq C_2$ (generalizing $\overline{K}_i \in (C_1, C_2]$), while
   `exists_upperBound_and_collar_ricciFlow_global_expConv` (`BoundaryDegeneration.lean`) packages
   parts (a) and (b) of Theorem 1.5 verbatim with $C_1 < \overline{K}_i$ established automatically.

## Source & Attribution

- **Title**: *Rigidity and deformation of generalized sphere packings on 3-dimensional manifolds with boundary*
- **Author(s)**: Xu Xu, Chao Zheng
- **Copyright**: Copyright © 2023 Xu Xu, Chao Zheng (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.01205 (`arXiv:2309.01205v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview & Metrics

| Module | Lines | Scope |
|:--- | ---: |:--- |
| [`ConvexAnalysis.lean`](Papers/arxiv_2309_01205/ConvexAnalysis.lean) | 1,372 | Chow–Luo diagonal dominance (Lemma 3.8), strict-convexity gradient injectivity, quartic counterexample and sharp smooth open-embedding repairs (Lemma 4.1), Poincaré line-integral potentials, sublevel coercivity, ODE equilibrium limit lemmas |
| [`IdealTriangulation.lean`](Papers/arxiv_2309_01205/IdealTriangulation.lean) | 1,234 | Ideal 3-manifold triangulations over `TauCeti`'s `AbstractSimplicialComplex` and `IsCombinatorialSphere`, vertex boundary links, face incidence (`2|E_i| = 3|F_i|`), CW realization Euler characteristic, discrete Gauss–Bonnet (Definition 1.2), $\partial\Delta^4$ and solid 3-simplex witnesses |
| [`HyperidealTetrahedron.lean`](Papers/arxiv_2309_01205/HyperidealTetrahedron.lean) | 1,496 | Lorentzian Gram matrices and hyper-ideal tetrahedra in $\mathbb{R}^{1,3}$ over `TauCeti.Hyperboloid` and `PaperLib.Topology.LowDimensional.HyperbolicHexagon`, constructive Luo–Yang characterization (Proposition 2.1), `tetraQ1` (Eq. (4)), `tetraQ2` (Eq. (5)), $\Omega_{ijkh} = \mathbb{R}_{>0}^4$ (Theorem 2.2), dihedral angle cosine law (Eq. (7)) |
| [`DihedralVariation.lean`](Papers/arxiv_2309_01205/DihedralVariation.lean) | 706 | Sphere-packing dihedral-angle cosine (Proposition 3.1, Eq. (6)), pure-`tanh` form (Eq. (15)), sine (Eq. (8), Eq. (9)), $C^\infty$ smoothness, and partial derivatives (Propositions 3.2–3.3, Remark 3.4, Eq. (10)–(12)) |
| [`Jacobian.lean`](Papers/arxiv_2309_01205/Jacobian.lean) | 981 | Vertex-triangle area variations (Lemma 3.5, Eq. (13)), monotonicity (Remark 3.6), strict diagonal dominance (Eq. (14)), negative-definite single-tetrahedron Jacobian (Theorem 3.7), sharp and strict collar area bounds (Lemma 5.2) |
| [`Rigidity.lean`](Papers/arxiv_2309_01205/Rigidity.lean) | 947 | Global generalized sphere packing metrics (Definition 1.1), openness/convexity/simple connectivity of $\Omega = \mathbb{R}_{>0}^N$ (Corollary 2.3), combinatorial curvatures (Definition 1.2), negative-definite global Jacobian (Corollary 3.9), energy potential $G$, global rigidity (Theorem 1.3), smooth open embedding |
| [`CurvatureFlows.lean`](Papers/arxiv_2309_01205/CurvatureFlows.lean) | 1,241 | Combinatorial Ricci and Calabi flows (Definition 1.4, Eq. (1), Eq. (2)), maximal local existence & uniqueness, local exponential stability (Theorem 5.1, Theorem 1.6), shifted potential $\widetilde{G}$, uniform upper bounds & collar global Ricci flow convergence (Theorem 1.5), joint non-stationary witness on $\partial\Delta^4$ |
| [`BoundaryDegeneration.lean`](Papers/arxiv_2309_01205/BoundaryDegeneration.lean) | 530 | Existential-form repaired limit theorems in $\Omega$, universal scalar-curvature upper bound $K_i < 2\pi\chi(\Sigma_i) + d_i\pi$, compiling boundary-degeneration counterexample on $\partial\Delta^4$ (Theorem 1.6, Theorem 5.1), combined existential packaging of Theorem 1.5(a)–(b) |
| **Total (8 content modules)** | **8,507** | Complete formalization + compiling formalization notes counterexamples + domain-authentic witnesses |

---

## Source-to-Lean Correspondence

| Source item (`tangential_sphere_packing.tex`) | Lean declarations (`Papers.arxiv_2309_01205.*`) |
|:--- |:--- |
| Section 1 ideal triangulation $(\Sigma, \mathcal{T})$ (lines 101–129) | `boundaryLink`, `IsIdealThreeManifoldTriangulation`, `tetrahedra`, `vertexTetraDegree`, `boundaryEulerChar`, `boundarySurfaceComplex`, `eulerChar_realization_boundarySurfaceComplex` |
| Definition 1.1 | `IsGeneralizedSpherePackingMetric`, `admissibleSpace`, `tetraAdmissibleSpace`, `IsHyperidealTetrahedron` |
| Definition 1.2 | `edgeRicciCurvature`, `boundaryArea`, `scalarCurvature`, `scalarCurvature_eq_two_pi_eulerChar_add_area`, `discrete_gauss_bonnet_identity` |
| Theorem 1.3 | `eq_of_scalarCurvature_eq`, `scalarCurvature_injOn_admissibleSpace`, `smooth_openEmbedding_scalarCurvature` |
| Definition 1.4, Eq. (1)–(2) | `ricciFlowField`, `calabiFlowField`, `IsRicciFlowSolutionOn`, `IsCalabiFlowSolutionOn`, `exists_maximal_ricciFlow`, `exists_maximal_calabiFlow` |
| Theorem 1.5(a)–(b) | `exists_upperBound_of_ricciFlow`, `ricciLowerCurvatureBound`, `ricciUpperCurvatureBound`, `ricciFlow_global_expConv_of_curvature_le_collarBound`, `exists_upperBound_and_collar_ricciFlow_global_expConv` |
| Theorem 1.6 | `exists_metric_of_calabiFlow_tendsto`, `exists_metric_of_calabiFlow_converges_in_admissibleSpace`, `ricci_and_calabi_ambient_tendsto_counterexample`, `exists_delta_calabiFlow_global_expConv` |
| Proposition 2.1 | `isHyperidealTetrahedron_fin4_iff_tetraQ1_pos`, `isHyperidealTetrahedron_iff_vertexTriangles` |
| Eq. (3)–(5) | `vertexEdgeLength`, `cosh_vertexEdgeLength`, `tetraQ1`, `tetraQ1_eq_sinh_form`, `det_tetrahedronGram_fin4_eq_neg_tetraQ1`, `tetraQ2`, `tetraQ1_spherePacking_eq`, `tetraQ2_pos` |
| Theorem 2.2 & Corollary 2.3 | `tetraAdmissibleSpace_eq_posOrthant`, `simplyConnectedSpace_tetraAdmissibleSpace`, `admissibleSpace_eq_posOrthant`, `simplyConnectedSpace_admissibleSpace` |
| Proposition 3.1 & Eq. (6)–(9) | `cos_dihedralAngle`, `cos_spDihedralAngle`, `tetraQ3`, `sin_spDihedralAngle_eq_sqrt_tetraQ3`, `sin_spDihedralAngle` |
| Propositions 3.2–3.3, Remark 3.4 & Eq. (10)–(12) | `hasDerivAt_spDihedralAngle_third`, `hasDerivAt_spDihedralAngle_fourth`, `polyH`, `polyH_pos`, `hasDerivAt_spDihedralAngle_first`, `hasDerivAt_spDihedralAngle_second`, `deriv_spDihedralAngle_first_pos`, `deriv_spDihedralAngle_first_eq_second` |
| Lemma 3.5, Remark 3.6 & Eq. (13) | `polyO`, `polyO_pos`, `hasDerivAt_spVertexTriangleArea_first`, `hasDerivAt_spVertexTriangleArea_second`, `deriv_spVertexTriangleArea_comm`, `strictAntiOn_spVertexTriangleArea_first`, `spVertexTriangleArea_le_of_le` |
| Theorem 3.7, Lemma 3.8, Corollary 3.9 & Eq. (14) | `spAreaPartialOffDiag_sum_sub_diag_pos`, `posDef_of_isSymm_strictDiagDominant`, `neg_posDef_of_isSymm_strictNegDiagDominant`, `tetraAreaJacobian_isSymm`, `neg_tetraAreaJacobian_posDef`, `curvatureJacobian_isSymm`, `neg_curvatureJacobian_posDef` |
| Section 4 & Lemma 4.1 | `energyPotential`, `hasFDerivAt_energyPotential`, `strictConvexOn_energyPotential`, `strictConvexOn_grad_injOn`, `quartic_counterexample_lem_analysis`, `smooth_openEmbedding_of_injOn_bijective_fderiv`, `smooth_openEmbedding_grad_of_nonsingular_hessian` |
| Theorem 5.1 | `exists_metric_of_ricciFlow_tendsto`, `exists_metric_of_ricciFlow_converges_in_admissibleSpace`, `exists_delta_ricci_and_calabi_global_expConv`, `exists_delta_ricci_and_calabi_global_expConv_l2` |
| Lemma 5.2 & Eq. (15) | `cos_spDihedralAngle_tanh_form`, `spVertexTriangleArea_ge_areaLowerBoundSharp`, `areaLowerBoundSharp_lt_areaLowerBoundCollar`, `spVertexTriangleArea_gt_areaLowerBoundCollar`, `exists_pos_lt_spVertexTriangleArea_and_collar` |

See `## Formalization Notes` for detailed documentation of formalization notes and compiling Lean
counterexamples.
