# Total Torsion of Three-Dimensional Lines of Curvature (`arXiv:2308.12684`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Total torsion of three-dimensional lines of curvature*
- **Author(s)**: Matteo Raffaelli
- **Copyright**: Copyright © 2023 Matteo Raffaelli (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.12684 (`arXiv:2308.12684v1`); DOI: https://doi.org/10.1007/s10711-023-00833-8; Geom. Dedicata 217 (2023), no. 6, Paper No. 96 (Rank #176)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory formalizes Matteo Raffaelli, *Total torsion of three-dimensional lines of curvature* (`arXiv:2308.12684`, dated August 24, 2023; `manuscript.tex`), establishing the generalization of the classical total torsion theorem for spherical curves and the Qin–Li theorem for lines of curvature on surfaces in $\mathbb{R}^3$ to three-dimensional curves and parallel normal rotations in arbitrary Riemannian manifolds.

All theorems, definitions, sharp repairs, joint non-vacuity witnesses, and counterexamples in `Papers.arxiv_2308_12684` are proved strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no custom axioms or external axiomatized theorems.

Every compiled theorem, corollary, lemma, definition, and remark of `manuscript.tex` is formalized. Three statement discrepancies discovered during formalization—regarding (1) the arc-length speed factor for arbitrary regular parametrizations in Theorem 1.1, (2) periodicity of the rotation axis in Remark 1.7(2) when $\dim M \ge 4$, and (3) ambient orientability in the closed-curve converse of Theorem 1.3 (and rotated-normal / co-oriented realizations in Theorem 1.8) when $\dim M \ge 4$, whereas Theorem 1.8 itself holds unconditionally via one-sided orientable hypersurfaces—are proved via explicit counterexamples on genuine Riemannian manifolds and paired with sharp theorems (see [Formalization Notes](#formalization-notes)).

## Module Structure

All public declarations live in `namespace Papers.arxiv_2308_12684` under `Papers/arxiv_2308_12684/`:

| Module | Contents |
| :--- | :--- |
| `AngleLifts.lean` | Continuous and $C^\infty$ angle lifts modulo $2\pi\mathbb{Z}$ for $S^1$-valued maps and vanishing of angle differences when $\cos\theta \neq 0$. |
| `Preliminaries.lean` | Section 2: distributions along curves, orthogonal complements, tangential and normal projections, induced connections, and `orthoComplSpan`. |
| `ParallelTransport.lean` | Global existence and uniqueness of parallel transport in `orthoComplSpan` along smooth curves and global smooth orthonormal frame extensions. |
| `DarbouxCurvatures.lean` | Section 3: horizontal distribution $\mathcal{H}(N)$, Darboux curvature vectors ($K_g, K_n, T_g$) and scalar functions ($\kappa_n, \kappa_g, \tau_g$), Frenet curves, Remark 3.1, oriented/immersed hypersurfaces, lines of curvature, Lemma 3.2, and Remark 3.3 (second geodesic torsion). |
| `RotatingNormal.lean` | Section 4: normal rotations $N(\theta)$, Definition 1.6 (parallel and closed rotations), Remark 1.7(1)–(2), Lemma 4.1, and Remark 1.9. |
| `TubularHypersurface.lean` | Section 5 normal exponential tube immersion $\sigma(t, u) = \exp_{\gamma(t)}(\sum_j u^j V_j(t))$ on an open neighborhood of $\mathbb{R} \times \{0\}$. |
| `ClosedTube.lean` | Periodic parallel-frame holonomy ($\det = \pm 1$), $\det = +1$ holonomy on orientable ambient manifolds, $(-1)$-eigenvector splitting for $\det = -1$ holonomy, and descent of equivariant tubes to orientable mapping tori (`TauCeti.SmoothMappingTorus`). |
| `ParallelRotation.lean` | Section 5: forward direction and unconditional converse of Theorem 1.8 for open and closed curves (including one-sided orientable hypersurfaces when complementary holonomy has $\det = -1$, plus the orientable-ambient rotated-normal specialization), and the flat $\mathbb{R}^4$ counterexample for Remark 1.7(2). |
| `ThreeDimCurves.lean` | Section 6: well-positioned Frenet curves, Definition 6.1, convexity via `TauCeti.Manifold.manifoldSecondFundamentalForm`, Theorem 1.3, Corollary 1.4, Remark 1.5, and Remark 1.9. |
| `SphericalCurves.lean` | Theorem 1.1 for regular (weighted) and unit-speed closed spherical curves in $\mathbb{R}^3$, plus the non-unit-speed reparametrized Viviani curve counterexample. |
| `EuclideanThreeSpace.lean` | Extrinsic–intrinsic Frenet–Serret bridge on $\mathbb{R}^3$ (`EuclideanSpace ℝ (Fin 3)`) and Theorem 1.2 (`\label{surfaceTHM}`, Qin–Li) with globally oriented surface converse. |
| `ConvexSphereWitness.lean` | Curved convex spherical patches on $\mathbb{S}^2 \subset \mathbb{R}^3$ and a closed latitude circle ($N_S \neq \pm P$) jointly witnessing all main predicates and theorems. |
| `NonOrientableCounterexample.lean` | Flat non-orientable $4$-manifold $M_4$ (mapping torus of a reflection on $\mathbb{R}^3$) and a closed $2$-periodic three-dimensional helix with total torsion $2\pi$. |
| `NonOrientableObstruction.lean` | Obstruction to closed well-positioned, periodic-normal, or two-sided orientable hypersurfaces along `helix4` in $M_4$ (for Theorem 1.3), paired with the explicit one-sided orientable hypersurface realizing Theorem 1.8 along `helix4`. |

## Mapping to Source Statements

- **Theorem 1.1 (`\label{TotalTorsionTHM}`, `manuscript.tex:99–104`)**:
  - `integral_frenetTorsion_mul_norm_deriv_eq_zero_of_mem_sphere` (arbitrary regular closed spherical curve, arc-length weighted)
  - `integral_frenetTorsion_eq_zero_of_unitSpeed_of_mem_sphere` (unit-speed closed spherical curve)
  - `exists_regular_closed_spherical_curve_integral_frenetTorsion_ne_zero` (reparametrized Viviani curve counterexample without unit speed)
- **Theorem 1.2 (`\label{surfaceTHM}`, Qin–Li, `manuscript.tex:110–112`)**:
  - `totalFrenetTorsion_eq_two_mul_int_mul_pi_of_lineOfCurvature_euclidean3`, `totalFrenetTorsion_eq_two_mul_int_mul_pi_of_orientedSurface_euclidean3`
  - `totalFrenetTorsion_eq_zero_of_convex_orientedSurface_euclidean3`
  - `exists_oriented_surface_lineOfCurvature_euclidean3`
- **Theorem 1.3 (`\label{mainCOR}`, `manuscript.tex:122–124`)**:
  - `totalTorsion_eq_two_mul_int_mul_pi_of_wellPositioned_lineOfCurvature` (forward, $2\pi\mathbb{Z}$)
  - `totalTorsion_eq_zero_of_convex_wellPositioned_lineOfCurvature` (forward, convex hypersurface)
  - `exists_orientable_hypersurface_wellPositioned_lineOfCurvature_open` (converse, open curve)
  - `exists_orientable_hypersurface_wellPositioned_lineOfCurvature_closed` (converse, closed curve on orientable $M$)
  - `exists_orientable_hypersurface_wellPositioned_lineOfCurvature_closed_dim_three` (converse, closed curve in $\dim M = 3$ without ambient orientability)
  - `helix4_counterexample_summary`, `not_exists_orientable_hypersurface_wellPositioned_lineOfCurvature_helix4`, `not_exists_orientedHypersurface_wellPositioned_lineOfCurvature_helix4`, `not_exists_immersedHypersurface_periodic_normal_helix4`, `not_exists_orientedHypersurface_closed_helix4` (counterexample in non-orientable $4$-manifold $M_4$)
- **Corollary 1.4 (`manuscript.tex:128–130`)**:
  - `totalTorsion_eq_two_mul_int_mul_pi_dim_three`, `totalTorsion_eq_zero_of_convex_dim_three`, `exists_orientable_surface_lineOfCurvature_dim_three`
- **Remark 1.5 (`manuscript.tex:132–134`)**: `isFrenetCurve_of_finrank_eq_three`
- **Definition 1.6 (`manuscript.tex:151–153`)**: `IsParallelRotationWith`, `IsClosedRotationAngle`
- **Remark 1.7 (`manuscript.tex:155–161`)**:
  - (1) `isParallelRotation_of_finrank_eq_three`
  - (2) `isClosedRotationAngle_of_periodic` (with periodic axis $H$) and `exists_closed_curve_nonclosed_rotation_fin_four` (flat $\mathbb{R}^4$ counterexample without axis periodicity)
- **Theorem 1.8 (`\label{mainTHM}`, `manuscript.tex:163–166`)**:
  - `totalGeodesicTorsion_eq_two_mul_int_mul_pi_of_lineOfCurvature`, `totalGeodesicTorsion_eq_two_mul_int_mul_pi_of_sign_witness` (forward)
  - `exists_orientable_hypersurface_lineOfCurvature_open` (converse, open curve)
  - `exists_orientable_hypersurface_lineOfCurvature_closed` (unconditional converse, closed curve in arbitrary dimension $\ge 3$, without ambient orientability)
  - `exists_orientable_hypersurface_lineOfCurvature_closed_of_orientable` (converse on orientable $M$ with rotated unit normal $N(\theta)$)
  - `exists_orientable_hypersurface_lineOfCurvature_closed_dim_three` (converse, closed curve in $\dim M = 3$ with rotated unit normal $N(\theta)$)
  - `exists_orientable_hypersurface_lineOfCurvature_helix4` (explicit one-sided orientable hypersurface witness in non-orientable $4$-manifold $M_4$)
- **Remark 1.9 (`manuscript.tex:168–170`)**: `isParallelInDistribution_rotatedAxis_of_lineOfCurvature`, `isThreeDimensionalCurveWith_of_lineOfCurvature_of_parallelRotation`
- **Section 2 (`\label{Preliminaries}`, `manuscript.tex:175–199`)**: `IsDistributionAlong`, `orthDistribution`, `tangentialProj`, `normalProj`, `inducedCovDeriv`, `IsParallelInDistribution`, `orthoComplSpan`
- **Section 3 (`\label{DarbouxCurvatures}`, `manuscript.tex:201–263`)**:
  - Curvature vectors and functions: `horDistribution`, `geodesicCurvatureVec`, `normalCurvatureVec`, `geodesicTorsionVec`, `normalCurvature`, `geodesicCurvature`, `geodesicTorsion`, `ambientCurvature`, `frenetPrincipalNormal`, `torsionVec`, `frenetCurveTorsion`
  - **Remark 3.1 (`manuscript.tex:245–247`)**: `normalCurvature_frenetPrincipalNormal_eq`, `geodesicCurvatureVec_frenetPrincipalNormal_eq_zero`
  - **Lemma 3.2 (`manuscript.tex:253–255`)**: `isLineOfCurvature_iff_geodesicTorsionVec_eq_zero`
  - **Remark 3.3 (`manuscript.tex:257–263`)**: `secondHorDistribution`, `secondGeodesicTorsionVec`, `secondGeodesicTorsion`
- **Section 4 (`\label{RotatingNormal}`, `manuscript.tex:266–294`)**:
  - **Lemma 4.1 (`\label{FrameRotationLM}`, `manuscript.tex:286–294`)**: `frameRotation_curvatureVecs`
- **Section 6 (`\label{3DCurves}`, `manuscript.tex:341–374`)**:
  - **Definition 6.1 (`\label{3DcurveDEF}`, `manuscript.tex:345–353`)**: `IsThreeDimensionalCurveWith`, `IsThreeDimensionalCurve`, `isThreeDimensionalCurveWith_iff_isParallelInDistribution`
- **Curved Joint Witness**: `convex_sphere_joint_witness` (`ConvexSphereWitness.lean`)

## Formalization Notes

Source: Matteo Raffaelli, *Total torsion of three-dimensional lines of curvature*, `arXiv:2308.12684` (`manuscript.tex`, dated August 24, 2023; published in *Geom. Dedicata* 217 (2023), no. 6, Paper No. 96, DOI `10.1007/s10711-023-00833-8`).

All counterexamples and repaired theorems below are proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Theorem 1.1 (`\label{TotalTorsionTHM}`, `manuscript.tex:99–104`): Arc-length differential for non-unit-speed regular curves

### Statement discrepancy

Theorem 1.1 (`manuscript.tex:99–104`) assumes that $\gamma \colon [0, \ell] \to \mathbb{R}^3$ is a smooth *regular* closed spherical curve ($\gamma(I) \subset \mathbb{S}^2$) and states $\int_0^\ell \tau \, dt = 0$, without requiring unit speed ($\|\gamma'(t)\| = 1$) or inserting the arc-length differential $ds = \|\gamma'(t)\|\,dt$. (Sections 2–6 adopt a standing unit-speed convention, whereas Theorem 1.1 is stated in the introduction for an arbitrary regular curve.)

Because the Frenet torsion $\tau_\gamma$ is invariant under smooth orientation-preserving reparametrizations (`frenetTorsion_comp_of_deriv_pos`), the unweighted integral $\int_0^\ell \tau_\gamma(t)\,dt$ depends on the parametrization speed and need not vanish for a non-unit-speed regular closed spherical curve.

### Formal counterexample

In `Papers/arxiv_2308_12684/SphericalCurves.lean`:
- `Papers.arxiv_2308_12684.vivianiCurve`: Viviani's spherical curve $\gamma_0(s) = (\cos^2 s, \sin s \cos s, \sin s) \in \mathbb{S}^2$.
- `Papers.arxiv_2308_12684.reparamVivianiCurve`: smooth, everywhere regular, $2\pi$-periodic spherical curve $\gamma(t) = \gamma_0(t + \tfrac{1}{2}\sin t)$.
- `Papers.arxiv_2308_12684.integral_frenetTorsion_reparamVivianiCurve_lt_zero` and `Papers.arxiv_2308_12684.exists_regular_closed_spherical_curve_integral_frenetTorsion_ne_zero`: proves that $\int_0^{2\pi} \tau_\gamma(t)\,dt < 0$, hence nonzero.

### Sharp repair

In `Papers/arxiv_2308_12684/SphericalCurves.lean`:
- `Papers.arxiv_2308_12684.integral_frenetTorsion_mul_norm_deriv_eq_zero_of_mem_sphere`: for every smooth regular closed spherical curve $\gamma \colon \mathbb{R} \to \mathbb{R}^3$, $\int_0^\ell \tau_\gamma(t)\|\gamma'(t)\|\,dt = 0$.
- `Papers.arxiv_2308_12684.integral_frenetTorsion_eq_zero_of_unitSpeed_of_mem_sphere`: under unit speed $\|\gamma'(t)\| = 1$, the unweighted formula $\int_0^\ell \tau_\gamma(t)\,dt = 0$ holds verbatim.

---

### 2. Remark 1.7(2) (`manuscript.tex:155–161`): Periodicity of the rotation axis $H(N, Z)$ in dimension $m \ge 4$

### Statement discrepancy

Remark 1.7(2) (`manuscript.tex:159`) states that if $\gamma$ is closed, then any rotation $Z = N(\theta) = -\sin(\theta)H + \cos(\theta)N$ of a unit normal $N$ is closed, i.e., $\theta(\ell) - \theta(0) = 2n\pi$ for some $n \in \mathbb{Z}$.

When $\dim M \ge 4$, the horizontal distribution $\mathcal{H}(N) = (\gamma' \oplus N)^\perp$ has rank $m - 2 \ge 2$, so a continuous (or even smooth) unit axis field $H \in \Gamma(\mathcal{H}(N))$ along $[0, \ell]$ may reverse sign after one period ($H(\ell) = -H(0)$) while $N$, $Z$, and $\gamma$ are all $\ell$-periodic. In that case $\theta(\ell) - \theta(0)$ can be an odd multiple of $\pi$.

### Formal counterexample

In `Papers/arxiv_2308_12684/ParallelRotation.lean`:
- `Papers.arxiv_2308_12684.exists_closed_curve_nonclosed_rotation_fin_four`: constructs a smooth unit-speed $2\pi$-periodic circle $\gamma$ in flat $\mathbb{R}^4$ with $2\pi$-periodic unit normals $N$ and $Z$, a smooth unit axis $H \in \Gamma(\mathcal{H}(N))$ satisfying $H(t + 2\pi) = -H(t)$, and smooth rotation angle $\theta(t) = (\pi/2)\cos(t/2)$ such that $Z = N(\theta)$ everywhere, yet $\theta(2\pi) - \theta(0) = -\pi \notin 2\pi\mathbb{Z}$.

### Sharp repair

In `Papers/arxiv_2308_12684/RotatingNormal.lean`:
- `Papers.arxiv_2308_12684.isClosedRotationAngle_of_periodic`: if $\gamma$ is $\ell$-periodic and $N$, $Z$, and the axis field $H$ are all $\ell$-periodic along $\gamma$, then $\theta(\ell) - \theta(0) \in 2\pi\mathbb{Z}$. (In Theorem 1.3 this hypothesis is automatic because the axis is the globally periodic torsion witness $W(P)$.)

---

### 3. Theorem 1.3 (`\label{mainCOR}`, `manuscript.tex:122–124`) and co-oriented realizations in Theorem 1.8 (`\label{mainTHM}`, `manuscript.tex:163–166`): Ambient orientability for closed well-positioned / periodic-normal realizations in $\dim M \ge 4$

### Statement discrepancy

The closed-curve converse of Theorem 1.3 (`manuscript.tex:123`) is stated for an arbitrary Riemannian manifold $M$ without an orientability assumption on $M$. In the Section 5 proof (`manuscript.tex:317–339`), the normal exponential hypersurface $\sigma(t, u) = \exp_{\gamma(t)}(u^1 H_1(\theta)(t) + u^2 H_2(t) + \dots + u^{m-2} H_{m-2}(t))$ closes up around a periodic curve $\gamma$ via the parallel-transport holonomy of the complementary rank-$(m - 3)$ distribution $(E \oplus N \oplus W)^\perp$, using the rotated unit normal $N(\theta)$.

When $\dim M = 3$, this complementary distribution has rank $0$, so the closed hypersurface is orientable regardless of whether $M$ is orientable. When $\dim M \ge 4$ and $M$ is non-orientable, however, the loop $\gamma$ can be orientation-reversing in $M$ while $E$, $P$, and $W(P)$ are all periodic (complementary holonomy determinant $-1$). For Theorem 1.3 (which requires the hypersurface normal $N_S$ to be coplanar with $P$ and $W(P)$) or for any realization with a periodic unit normal $N_S$ (in particular any two-sided `OrientedHypersurface` or any rotated-normal realization $N_S = N(\theta)$), the normal bundle along $\gamma$ is trivial, forcing the tangent bundle of the hypersurface to reverse orientation around $\gamma$, so no orientable immersed hypersurface of that kind can exist.

By contrast, the unaugmented closed-curve converse of **Theorem 1.8 still holds without ambient orientability**: when the complementary holonomy in $(E \oplus N \oplus W)^\perp$ has determinant $-1$, choosing a unit $(-1)$-eigenvector $G_0$ of the holonomy produces an anti-periodic unit normal along $\gamma$ with vanishing geodesic torsion $T_g(G_0) = 0$, while the remaining frame $(N, W, G_{\mathrm{tail}})$ has holonomy determinant $+1$, yielding a closed one-sided **orientable** immersed hypersurface (`Papers.arxiv_2308_12684.exists_orientable_hypersurface_lineOfCurvature_closed`).

### Formal counterexample and one-sided witness

In `Papers/arxiv_2308_12684/NonOrientableCounterexample.lean` and `Papers/arxiv_2308_12684/NonOrientableObstruction.lean`:
- `Papers.arxiv_2308_12684.NonOrientableFlatFourManifold`: the flat non-orientable $4$-manifold $M_4$ obtained as the smooth mapping torus of the reflection $(y, z, w) \mapsto (y, z, -w)$ on $\mathbb{R}^3$ (`finrank_nonOrientableFlatFourModel`, `not_orientable_nonOrientableFlatFourManifold`).
- `Papers.arxiv_2308_12684.helix4` and `Papers.arxiv_2308_12684.helix4TorsionWitness`: a smooth unit-speed $2$-periodic three-dimensional helix in $M_4$ with constant curvature $\sqrt{3}\pi$, constant torsion $\tau \equiv \pi$, $2$-periodic torsion witness, and total torsion $\int_0^2 \tau(t)\,dt = 2\pi$.
- `Papers.arxiv_2308_12684.not_exists_orientable_hypersurface_wellPositioned_lineOfCurvature_helix4`, `Papers.arxiv_2308_12684.not_exists_orientedHypersurface_wellPositioned_lineOfCurvature_helix4`, `Papers.arxiv_2308_12684.not_exists_immersedHypersurface_periodic_normal_helix4`, `Papers.arxiv_2308_12684.not_exists_orientedHypersurface_closed_helix4`, and `Papers.arxiv_2308_12684.helix4_counterexample_summary`: proves that no orientable smooth $3$-manifold $S$ admits a smooth hypersurface immersion $\sigma \colon S \to M_4$ realizing `helix4` as a closed ($2$-periodic lift) well-positioned line of curvature, nor any realization with $2$-periodic unit normal (nor any closed two-sided `OrientedHypersurface` realization).
- `Papers.arxiv_2308_12684.exists_orientable_hypersurface_lineOfCurvature_helix4`: proves that `helix4` nevertheless satisfies Theorem 1.8 via the explicit one-sided orientable hypersurface $S_0 \cong S^1 \times \mathbb{R}^2 \to M_4$ (`{x_2 = 0}`) with anti-periodic unit normal `helix4FourthAxis` and vanishing shape operator (`shapeOpCurveVelocity σ t = 0`).

### Sharp repair and unconditional Theorem 1.8

- **Unconditional closed-curve converse of Theorem 1.8 in arbitrary dimension $m \ge 3$ (without `Orientable I M`)**:
  - `Papers.arxiv_2308_12684.exists_orientable_hypersurface_lineOfCurvature_closed` (`ParallelRotation.lean`)
- **Arbitrary dimension $m \ge 3$ with orientable ambient manifold $M$ (`Orientable I M`, giving rotated normal $N(\theta)$ and well-positioned Theorem 1.3 realization)**:
  - `Papers.arxiv_2308_12684.exists_orientable_hypersurface_lineOfCurvature_closed_of_orientable` (`ParallelRotation.lean`)
  - `Papers.arxiv_2308_12684.exists_orientable_hypersurface_wellPositioned_lineOfCurvature_closed` (`ThreeDimCurves.lean`)
- **Dimension $\dim M = 3$ without ambient orientability**:
  - `Papers.arxiv_2308_12684.exists_orientable_hypersurface_lineOfCurvature_closed_dim_three` (`ParallelRotation.lean`)
  - `Papers.arxiv_2308_12684.exists_orientable_hypersurface_wellPositioned_lineOfCurvature_closed_dim_three` and `Papers.arxiv_2308_12684.exists_orientable_surface_lineOfCurvature_dim_three` (`ThreeDimCurves.lean`)
- **Open curves in arbitrary dimension without ambient orientability**:
  - `Papers.arxiv_2308_12684.exists_orientable_hypersurface_lineOfCurvature_open` (`ParallelRotation.lean`)
  - `Papers.arxiv_2308_12684.exists_orientable_hypersurface_wellPositioned_lineOfCurvature_open` (`ThreeDimCurves.lean`)
