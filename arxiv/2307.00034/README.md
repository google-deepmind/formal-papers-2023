# A Fundamental Property of the Fermat–Torricelli Point for Tetrahedra in $\mathbb{R}^3$

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2307.00034v1` by Anastasios N. Zachos, proved in Lean with standard
axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

### 1. Half-Space Sign in Section 3, Lemma 2 (Eq. (3.1))

- **Source location**: `arXiv:2307.00034v1` (`main.tex`,
  Section 3, Lemma 2, equations (3.1) and (3.2), lines 327–352; citing
  Zachos (2020), Proposition 1), together with its
  specialization in the proof of Theorem 2 (lines 358–360).
- **Statement note**: Equation (3.1) expresses $\cos\alpha_{304}$ for four segments $A_i A_0$
  meeting at $A_0$ in $\mathbb{R}^3$ in terms of the five angles
  $\alpha_{102}, \alpha_{103}, \alpha_{104}, \alpha_{203}, \alpha_{204}$ as
  $$\cos\alpha_{304} = \frac{1}{4}\bigl[4\cos\alpha_{103}(\cos\alpha_{104}-\cos\alpha_{102}\cos\alpha_{204}) + 2\bigl(b + 2\cos\alpha_{203}(-\cos\alpha_{102}\cos\alpha_{104}+\cos\alpha_{204})\bigr)\bigr]\csc^2\alpha_{102},$$
  where $b = \sqrt{F_3 F_4} \ge 0$ in equation (3.2) has factors
  $F_i = 1 + \cos(2\alpha_{102}) + \cos(2\alpha_{10i}) + \cos(2\alpha_{20i}) - 4\cos\alpha_{102}\cos\alpha_{10i}\cos\alpha_{20i} = -2\det\mathrm{Gram}(\vec{u}_1,\vec{u}_2,\vec{u}_i) \le 0$.
  Because $\sqrt{F_3 F_4} \ge 0$ is always nonnegative, the $+b$ sign holds when $A_3$ and $A_4$
  lie in the same closed half-space bounded by the plane $A_1 A_0 A_2$, whereas when $A_3$ and
  $A_4$ lie in opposite closed half-spaces bounded by the plane $A_1 A_0 A_2$, the product of their
  signed distances to that plane is nonpositive and the formula requires $-b$ in place of $+b$.
  At the interior Fermat–Torricelli point $A_0$ of any non-coplanar tetrahedron $A_1 A_2 A_3 A_4$
  in Case (I), the unit-vector balancing identity $\sum_{i=1}^4 \vec{u}(A_0, A_i) = \vec{0}$ forces
  $A_3$ and $A_4$ to lie on strictly opposite sides of the plane $A_1 A_0 A_2$, so the $-b$ branch
  applies.
- **Counterexample under all standing assumptions**: On the regular tetrahedron
  `EuclideanGeometry.regularTetrahedron` with vertices
  $(1,1,1), (1,-1,-1), (-1,1,-1), (-1,-1,1) \in \mathbb{R}^3$ and interior Fermat–Torricelli point
  $A_0 = (0,0,0)$, all standing assumptions hold (`IsFermatTorricelliCase`, $\sin\alpha_{102} \neq 0$,
  and strictly positive radicand $F_3 F_4 = 1024/729 > 0$). Every apex angle satisfies
  $\cos\alpha_{i0j} = -1/3$, whereas the $+b$ right-hand side of equation (3.1) evaluates to $+1 \neq -1/3$.
  This is verified in `Papers.arxiv_2307_00034.regularTetrahedron_counterexample_angle304_plus`
  (`Papers/arxiv_2307_00034/FundamentalProperty.lean`).
- **Amended statements and proof of Theorem 2**:
  - In `Papers/arxiv_2307_00034/FundamentalProperty.lean`, both half-space branches are proved in
    full generality: `cos_angle304_eq_plus_of_sameSide` ($+b$ when $A_3, A_4$ lie on the same
    closed side of plane $A_1 A_0 A_2$), `cos_angle304_eq_minus_of_oppositeSide` ($-b$ when they
    lie on opposite closed sides), `cos_angle304_eq_plus_or_minus` (unconditional disjunction), and
    `cos_apexAngle_23_eq_angle304MinusRHS` ($-b$ at the Fermat–Torricelli point of every
    tetrahedron in Case (I)).
  - Note also that when $\alpha_{304} = \alpha_{102}$, $\alpha_{104} = \alpha_{203}$, and
    $\alpha_{103} = \alpha_{204}$ are substituted into the $-b$ relation as in the proof sketch of
    Theorem 2 (lines 358–360), $F_3 = F_4$ eliminates the square root and reduces the relation to
    $(1 + \cos\alpha_{102})^2 = (\cos\alpha_{103} + \cos\alpha_{203})^2$, which is already implied
    by Lemma 1's linear identity $1 + \cos\alpha_{102} + \cos\alpha_{103} + \cos\alpha_{104} = 0$.
    Theorem 2 itself holds unconditionally as stated and is
    proved in `EuclideanConstruction.lean` and `Unsolvability.lean` via the 3D Wantzel
    quadratic-tower degree bound and an explicit integer-coordinate tetrahedron in Case (I) whose
    Fermat–Torricelli point generates a cubic extension of $\mathbb{Q}$.

## Source & Attribution

- **Title**: *A fundamental property of the Fermat-Torricelli point for tetrahedra in the three dimensional Euclidean Space*
- **Author(s)**: Anastasios N. Zachos
- **Copyright**: Copyright © 2023 Anastasios N. Zachos (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.00034 (`arXiv:2307.00034`, `arXiv:2307.00034v1`, submitted 2023-06-30); arXiv math.MG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every theorem, lemma, problem formulation, and characterization in `arXiv:2307.00034v1` is
formalized on three-dimensional Euclidean simplices
`Affine.Simplex ℝ (EuclideanSpace ℝ (Fin 3)) 3` and proved under standard Lean axioms, with zero
external axioms:

1. **Fermat problem, uniqueness, and Sturm–Lindelöf / Kupitz–Martini characterization (Section 1)**:
   the Euclidean distance-sum objective (`Metric.fermatSteinerSum` and its coordinate square-root
   identity `fermatSteinerSum_eq_sum_sqrt`), strict convexity on $\mathbb{R}^3$ for non-collinear
   configurations, existence and uniqueness of `fermatPoint s`, rigid-motion and vertex-reindexing
   equivariance, equivalence between the vertex-force threshold
   $\|\sum_{j \neq i} \vec{u}(A_j, A_i)\| \le 1$ and the Fermat–Cavallieri vertex solution
   `fermatPoint s = s.points i`, and equivalence between the strict Case (I) condition
   $\forall i,\; \|\sum_{j \neq i} \vec{u}(A_j, A_i)\| > 1$ and the interior Fermat–Torricelli
   balancing equation $\sum_{i=1}^4 \vec{u}(A_0, A_i) = 0$ with strictly positive barycentric
   weights inside `interior (convexHull ℝ (Set.range s.points))`.
2. **Opposite-edge angles and orthogonal bisecting lines at the Fermat–Torricelli point
   (Section 2)**: equality of cosines and angles subtended at $A_0$ by opposite edges of the
   tetrahedron ($\alpha_{102} = \alpha_{304}$, $\alpha_{203} = \alpha_{104}$,
   $\alpha_{103} = \alpha_{204}$), the cosine-sum identity
   $1 + \cos\alpha_{102} + \cos\alpha_{103} + \cos\alpha_{104} = 0$ (`lemma_sum_cosines`), genuine
   angle bisection and sight-line equidistance of `bisectorLine s i j`, coincidence of opposite
   angle-bisector rays into three affine lines through $A_0$, and Theorem 1
   (`fundamental_property_bisecting_lines`, `orthonormal_unitBisectorFrame`) proving that the three
   bisecting lines are 1-dimensional, meet strictly at $\{A_0\}$, and have pairwise orthogonal
   direction subspaces forming an orthonormal frame of $\mathbb{R}^3$.
3. **Four-ray angle formula and Euclidean unsolvability for tetrahedra (Section 3)**:
   sign-resolved proof of the four-ray spherical cosine formula (`cos_angle304_eq_plus_of_sameSide`,
   `cos_angle304_eq_minus_of_oppositeSide`, and `cos_apexAngle_23_eq_angle304MinusRHS`; see
   `## Formalization Notes` regarding the half-space sign in Lemma 2), coordinate-free three-dimensional
   straightedge-and-compass constructibility (`rulerLine3`, `rulerPlane3`, `compassSphere3`,
   `compassCircle3`, `IsEuclideanConstructible`) together with positive edge-midpoint
   constructibility on every tetrahedron and the 3D Wantzel quadratic-tower degree obstruction
   `[ℚ(x_i) : ℚ] ∣ 2^m`, and Theorem 2 (`unsolvability_fermatTorricelli_tetrahedron`) proved via
   the integer-coordinate tetrahedron $(1,0,0), (0,0,2), (0,1,0), (0,-1,0)$ whose Fermat–Torricelli
   point has first coordinate generating a degree-3 field extension of $\mathbb{Q}$ with minimal
   polynomial $X^3 - 12 X^2 + 37 X - 32$ for $4 x_0$.

## Section-to-Module Mapping

| Paper section & results | Lean module | Key declarations |
|:--- |:--- |:--- |
| Section 1 (Problem 1, Eq. (1.1), Cases I & II) | `Papers/arxiv_2307_00034/FermatPoint.lean` | `fermatSteinerSum_eq_sum_sqrt`, `fermatPoint`, `fermatTorricelli_characterization`, `fermatPoint_eq_vertex_iff`, `fermatPoint_mem_interior_convexHull`, `isFermatTorricelliCase_regularTetrahedron`, `isFermatCavallieriVertex_obtuseCavallieriTetrahedron` |
| Section 2, Lemma 1 | `Papers/arxiv_2307_00034/FundamentalProperty.lean` | `apexAngle`, `lemma_sum_cosines` |
| Section 2, Theorem 1 | `Papers/arxiv_2307_00034/FundamentalProperty.lean` | `bisectorVec`, `bisectorLine`, `bisectorLine_01_eq_23`, `orthonormal_unitBisectorFrame`, `fundamental_property_bisecting_lines` |
| Section 3, Lemma 2 (Eqs. (3.1)–(3.2)) | `Papers/arxiv_2307_00034/FundamentalProperty.lean` | `cos_angle304_eq_plus_of_sameSide`, `cos_angle304_eq_minus_of_oppositeSide`, `cos_apexAngle_23_eq_angle304MinusRHS`, `regularTetrahedron_counterexample_angle304_plus` |
| Section 3 (3D Euclidean constructibility & Wantzel obstruction) | `Papers/arxiv_2307_00034/EuclideanConstruction.lean` | `rulerLine3`, `rulerPlane3`, `compassSphere3`, `compassCircle3`, `IsEuclideanConstructible`, `isEuclideanConstructible_image_iff`, `isEuclideanConstructible_midpoint_tetrahedron`, `exists_isQuadraticTower_of_isEuclideanConstructible`, `exists_finrank_dvd_two_pow_of_isEuclideanConstructible` |
| Section 3, Theorem 2 | `Papers/arxiv_2307_00034/Unsolvability.lean` | `unsolvableTetrahedron`, `isFermatTorricelliCase_unsolvableTetrahedron`, `cubic_fermatPoint_unsolvableTetrahedron`, `irreducible_unsolvableCubic`, `finrank_rat_adjoin_fermatPoint_unsolvableTetrahedron`, `unsolvability_fermatTorricelli_tetrahedron`, `exists_tetrahedron_not_isEuclideanConstructible_fermatPoint` |
| Paper umbrella | `Papers/arxiv_2307_00034/` | Re-exports all four modules above |
