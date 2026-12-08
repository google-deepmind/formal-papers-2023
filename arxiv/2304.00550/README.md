# Formalization of `arXiv:2304.00550v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Daniil A. Ilyukhin, *"The Fermat--Torricelli problem in normed spaces"* (`arXiv:2304.00550v1`).

## Formalization Notes

1. **Proposition 2.8 (Section 2, even-cardinality collinear case)**:
   - **Original claim (`arXiv:2304.00550v1`)**: *"Let in space the points of the set $A = \{x_1, \dots, x_{2k+1}\}$ be located on one straight line in the order of their numbering. Then $\operatorname{ft}(A) = \{x_{k+1}\}$. If $A = \{x_1, \dots, x_{2k}\}$, then $\operatorname{ft}(A) = \overline{x_k x_{k+1}}$."*
   - **Mathematical issue**: While $\overline{x_k x_{k+1}} \subseteq \operatorname{ft}(A)$ holds in every normed space, equality $\operatorname{ft}(A) = \overline{x_k x_{k+1}}$ fails whenever the unit sphere contains a non-trivial line segment (i.e., when the normed space is not strictly convex). For instance, in $\ell_\infty^2 = (\mathrm{Fin}\;2 \to \mathbb{R})$ with the supremum norm, taking $k = 1$, $x_1 = (0, -1)$, and $x_2 = (0, 1)$, the point $(1, 0)$ satisfies $\|(1, 0) - (0, -1)\|_\infty + \|(1, 0) - (0, 1)\|_\infty = 1 + 1 = 2 = \|x_1 - x_2\|_\infty$, so $(1, 0) \in \operatorname{ft}(A) \setminus \overline{x_1 x_2}$.
   - **Formal counterexample & repair**:
     - Public disproof in `namespace Papers.arxiv_2304_00550`: `Papers.arxiv_2304_00550.exists_even_collinear_fermatTorricelliSet_ne_segment` in `Papers/arxiv_2304_00550/Section2.lean` (recalling `NormedSpace.exists_not_fermatTorricelliSet_eq_segment_fin_two` in `PaperLib/Geometry/FermatTorricelli/Basic.lean`), proved under standard Lean axioms.
     - Sharp equivalence: `Papers.arxiv_2304_00550.forall_even_collinear_eq_segment_iff_strictConvexSpace` in `Papers/arxiv_2304_00550/Faces.lean` proves that for any $k > 0$, $\operatorname{ft}(p) = \mathrm{segment}\;\mathbb{R}\;p_{k-1}\;p_k$ holds for every strictly ordered collinear $2k$-tuple $p$ in a normed space $X$ if and only if `StrictConvexSpace ℝ X` holds (`Papers.arxiv_2304_00550.fermatTorricelliSet_even_collinear_eq_segment_of_strictConvex` / `NormedSpace.fermatTorricelliSet_even_collinear_of_strictConvexSpace`).

## Source & Attribution

- **Title**: *The Fermat-Torricelli problem in normed spaces*
- **Author(s)**: Daniil A. Ilyukhin
- **Copyright**: Copyright © 2023 Daniil A. Ilyukhin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.00550 (`arXiv:2304.00550v1`); arXiv math.MG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- All definitions, lemmas, propositions, theorems, and remarks from `arXiv:2304.00550v1` are formalized in Lean 4 with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- General Fermat--Torricelli definitions, compactness/convexity (Proposition 2.2), Durier--Michelot norming-functional and cone characterizations (Theorem 2.4; Theorem 2.6; Remark 2.7), and collinear uniqueness/segment criteria (Proposition 2.8) are proved in `PaperLib/Geometry/FermatTorricelli/Basic.lean` and recalled 1-to-1 inside `Papers/arxiv_2304_00550/Section2.lean`.
- Unit-sphere face definitions, uniqueness criteria in arbitrary finite dimension, normed planes, and 3-dimensional normed spaces, polyhedral case studies (cube, octahedron, prism, regular dodecahedron using Mathlib's `Real.goldenRatio`), and unconditional non-vacuity witnesses are formalized in `Papers/arxiv_2304_00550/`.
- In Proposition 2.8 (Section 2), the paper states that for `2k` points ordered along a line the Fermat--Torricelli locus equals the closed segment between the two middle points; this holds in general if and only if the normed space is strictly convex, as documented with an explicit counterexample and sharp equivalence in `## Formalization Notes`.

## Module Map

- **`PaperLib/Geometry/FermatTorricelli/Basic.lean`**:
  - Core definitions: `NormedSpace.fermatTorricelliObjective`, `NormedSpace.fermatTorricelliSet`, `NormedSpace.fermatTorricelliFinset`, `NormedSpace.IsNormingFunctional`, `NormedSpace.fermatCone`.
  - Section 2 results: `NormedSpace.isCompact_fermatTorricelliSet` and `NormedSpace.convex_fermatTorricelliSet` (Proposition 2.2); `NormedSpace.mem_fermatTorricelliSet_iff_exists_norming` (Theorem 2.4); `NormedSpace.fermatTorricelliSet_eq_iInter_fermatCone` (Theorem 2.6); `NormedSpace.iInter_fermatCone_eq_iInter_fermatCone` (Remark 2.7); `NormedSpace.fermatTorricelliSet_odd_collinear`, `NormedSpace.fermatTorricelliSet_even_collinear_of_strictConvexSpace`, and `NormedSpace.exists_not_fermatTorricelliSet_eq_segment_fin_two` (Proposition 2.8).
- **`Papers/arxiv_2304_00550/Section2.lean`**:
  - 1-to-1 recalls inside `namespace Papers.arxiv_2304_00550` of all Section 2 definitions and results: `ftObjective`, `ftSet`, `ftFinset`, `IsNorming`, `ftCone`, `ftCone_eq_sub`; Proposition 2.2 (`fermatTorricelliSet_nonempty_isCompact_convex`, `fermatTorricelliFinset_nonempty_isCompact_convex`); Theorem 2.4 (`mem_fermatTorricelliSet_iff_exists_norming_functional`, `mem_fermatTorricelliFinset_iff_exists_norming_functional`); Theorem 2.6 (`fermatTorricelliSet_eq_iInter_fermatCone_of_mem`, `fermatTorricelliFinset_eq_biInter_fermatCone_of_mem`); Remark 2.7 (`fermatTorricelli_iInter_fermatCone_independent`); Proposition 2.8 (`fermatTorricelliSet_odd_collinear_eq_median`, `fermatTorricelliSet_even_collinear_eq_segment_of_strictConvex`), plus the public disproof `exists_even_collinear_fermatTorricelliSet_ne_segment` for the even collinear case of Proposition 2.8.
- **`Papers/arxiv_2304_00550/Faces.lean`**:
  - Unit-sphere faces (Definitions 3.1–3.2): `IsUnitSphereFace`, `IsDimUnitSphereFace`, `IsPointFace`, `IsSegmentFace`, `IsMaximalUnitSphereFace`, `IsNondegenerateSegment`, `IsNondegeneratePolygon`, `IsConsistentFaceFamily`.
  - Pairwise disjointness for `n = 3` (Lemma 4.2): `pairwise_disjoint_of_isConsistentFaceFamily_fin_three`.
  - General finite-dimensional uniqueness criteria (Theorem 3.3): `exists_tuple_not_subsingleton_fermatTorricelli_odd_iff`, `exists_finset_not_subsingleton_fermatTorricelli_odd_iff`, `forall_tuple_subsingleton_fermatTorricelli_even_iff`, `forall_finset_subsingleton_fermatTorricelli_even_iff`.
  - Reduction to non-maximal faces (Remark 3.4): `iInf_span_eq_iInf_nonmaximal`, `exists_line_of_forall_isMaximalUnitSphereFace`.
  - Sharp strict-convexity equivalence for `2k` collinear points (Proposition 2.8): `forall_even_collinear_eq_segment_iff_strictConvexSpace`.
- **`Papers/arxiv_2304_00550/PlaneCriteria.lean`**:
  - Two-dimensional consistent face conditions: Proposition 3.5 (`exists_isNondegeneratePolygon_of_consistent_segmentFaces`, `exists_finset_isNondegeneratePolygon_of_consistent_segmentFaces`); Proposition 3.6 (`exists_isNondegenerateSegment_of_consistent_one_pointFace`, `exists_finset_isNondegenerateSegment_of_consistent_one_pointFace`); Proposition 3.7 (`exists_isNondegenerateSegment_of_consistent_collinear_pointFaces`, `exists_finset_isNondegenerateSegment_of_consistent_collinear_pointFaces`, `exists_isNondegenerateSegment_of_consistent_k_pointFaces`, `exists_finset_isNondegenerateSegment_of_consistent_k_pointFaces`, including both the `k`-flattening and `k`-point-face forms).
  - Normed-plane uniqueness theorem (Theorem 3.8): `forall_tuple_subsingleton_fermatTorricelli_plane_odd_iff`, `forall_finset_subsingleton_fermatTorricelli_plane_odd_iff`, `forall_tuple_subsingleton_fermatTorricelli_plane_even_iff`, `forall_finset_subsingleton_fermatTorricelli_plane_even_iff`.
- **`Papers/arxiv_2304_00550/SpaceCriteria.lean`**:
  - Three-dimensional uniqueness criteria (Theorem 3.9): `exists_tuple_not_subsingleton_fermatTorricelli_threeDim_odd_iff`, `exists_finset_not_subsingleton_fermatTorricelli_threeDim_odd_iff`, `exists_tuple_not_subsingleton_fermatTorricelli_threeDim_odd_iInf_iff`, `exists_finset_not_subsingleton_fermatTorricelli_threeDim_odd_iInf_iff`, `forall_tuple_subsingleton_fermatTorricelli_threeDim_even_iff`, `forall_finset_subsingleton_fermatTorricelli_threeDim_even_iff`.
- **`Papers/arxiv_2304_00550/CubeOctahedronPrism.lean`**:
  - Section 4 polyhedral norms: 3-dimensional cube `PiLp ⊤ (fun _ : Fin 3 ↦ ℝ)` (Proposition 4.3: `exists_injective_not_subsingleton_fermatTorricelli_cube_three`, `exists_not_subsingleton_fermatTorricelli_cube_three`, `isNondegenerateSegment_of_not_subsingleton_fermatTorricelli_cube_three`, `isNondegenerateSegment_fermatTorricelliFinset_of_not_subsingleton_cube_three`); regular octahedron `PiLp 1 (fun _ : Fin 3 ↦ ℝ)` (Proposition 4.4: `subsingleton_fermatTorricelli_piLp_one_odd`, `subsingleton_fermatTorricelli_octahedron_three`, `subsingleton_fermatTorricelliFinset_octahedron_three`); three-dimensional prism norms (Proposition 4.6: `exists_injective_not_subsingleton_fermatTorricelli_prism`, `exists_not_subsingleton_fermatTorricelli_prism`, and coordinate-free linear-isometry corollaries `exists_injective_not_subsingleton_fermatTorricelli_of_isometric_prism`, `exists_not_subsingleton_fermatTorricelliFinset_of_isometric_prism`).
- **`Papers/arxiv_2304_00550/DodecahedronNorm.lean`**, **`Papers/arxiv_2304_00550/DodecahedronFaces.lean`**, **`Papers/arxiv_2304_00550/Dodecahedron.lean`**:
  - Regular dodecahedron normed space `DodecahedronSpace` (Proposition 4.5, built on Mathlib's `Real.goldenRatio`, with facet-norm certification `norm_dodecahedronNormalDual_eq_one` and `dodecahedronNormal_euclidSq_eq`), explicit three-point non-uniqueness (`exists_injective_not_subsingleton_fermatTorricelli_dodecahedron_three`, `exists_not_subsingleton_fermatTorricelli_dodecahedron_three`, `exists_not_subsingleton_fermatTorricelliFinset_dodecahedron_three`), and segment rigidity for three points (`isNondegenerateSegment_of_not_subsingleton_fermatTorricelli_dodecahedron_three`, `isNondegenerateSegment_fermatTorricelliFinset_of_not_subsingleton_dodecahedron_three`).
- **`Papers/arxiv_2304_00550/Witnesses.lean`**:
  - Unconditional non-degenerate joint-hypothesis witness theorems (`witness_consistent_segmentFaces_plane_four`, `witness_consistent_collinear_pointFaces_plane_four`, `witness_consistent_one_pointFace_plane_three`, `witness_threeDim_criterion_cube_three`) verifying non-vacuity of the planar and three-dimensional face-family criteria.
- **`Papers/arxiv_2304_00550/`**:
  - Top-level umbrella importing all modules above.
