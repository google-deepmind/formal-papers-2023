# Analysis of Dynamic Voronoi Diagrams in the Hilbert Metric (`arXiv:2304.02745`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of
Madeline Bumpus, Xufeng Caesar Dai, Auguste H. Gezalyan, Sam Munoz, Renita Santhoshkumar,
Songyu Ye, and David M. Mount, *"Analysis of Dynamic Voronoi Diagrams in the Hilbert Metric"*
(`arXiv:2304.02745`).

**Scope**: Every sound definition, theorem, observation, lemma, and Table 1 example in the
compiled source (`main.tex`) is formalized with zero `sorry`s under
standard Lean axioms. Lemma 1 (`4EdgeHyperbola`, `main.tex:282-288`) does not hold as stated for
general convex polygons (and its $k = 1$ boundary case in the unit square is linear rather than
parabolic); it is refuted via an explicit counterexample (`kitePolygon`) alongside the exact
unit-square and parallelogram classifications, with zero downstream results depending on it. Three
additional lemmas carry sharp refinements accompanied by compiling counterexamples in
[Formalization Notes](#formalization-notes).

## Source & Attribution

- **Title**: *Analysis of Dynamic Voronoi Diagrams in the Hilbert Metric*
- **Author(s)**: Madeline Bumpus, Xufeng Caesar Dai, Auguste H. Gezalyan, Sam Munoz, Renita Santhoshkumar, Songyu Ye, David M. Mount
- **Copyright**: Copyright © 2023 Madeline Bumpus, Xufeng Caesar Dai, Auguste H. Gezalyan, Sam Munoz, Renita Santhoshkumar, Songyu Ye, David M. Mount (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.02745 (`arXiv:2304.02745v4`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Layout

All declarations live in `namespace Papers.arxiv_2304_02745` and are exported by
`Papers/arxiv_2304_02745/`. Upstream shared carriers reused directly include
`Mathlib.Analysis.Convex.Body` (`ConvexBody`), `Mathlib.Analysis.Convex.Hull` (`convexHull`),
`Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace` (`MeasureTheory.volume`), and
`PaperLib.Geometry.Euclidean.ProjectiveConic` (`EuclideanGeometry.affineToProj`,
`EuclideanGeometry.IsOnConic`, `EuclideanGeometry.det_affineToProj`,
`EuclideanGeometry.affineToProj_det_eq_zero_iff_collinear`,
`EuclideanGeometry.det_eq_zero_of_concurrent_affine`).

- `Papers/arxiv_2304_02745/Defs.lean`: cross ratios, `FullConvexBody`, ray exit times/points,
  `funkDist`, `hilbertDist`, `HilbertPoint`, Hilbert balls/spheres/bisectors/Voronoi cells,
  H-representation `ConvexPolygon`, `ConicCoeffs`, `sectorBisectorCoeffs`, and canonical witness
  polygons (`unitSquarePolygon`, `unitSimplexPolygon`, `kitePolygon`).
- `Papers/arxiv_2304_02745/HilbertMetric.lean`: cross-ratio parametrization independence and
  projective invariance, Funk and Hilbert metric axioms, `MetricSpace (HilbertPoint Ω)`, projective
  invariance of the Hilbert metric, and topological equivalence with the Euclidean topology on
  $\mathrm{int}(\Omega)$.
- `Papers/arxiv_2304_02745/PolygonHilbert.lean`: non-concurrency of distinct polygon edge lines,
  exact polygonal Funk/Hilbert max-ratio formulas, and open-sector characterizations.
- `Papers/arxiv_2304_02745/BisectorConics.lean`: Theorem 1 (`GeneralEquation`), Observation 1
  (`4EdgeProjection` and the $8 \times 8$ system $M V = Q$), unit-square and parallelogram 4-edge
  classifications, and the disproof of Lemma 1 (`4EdgeHyperbola`).
- `Papers/arxiv_2304_02745/ThreeEdgeConics.lean`: Observation 2 (`3edgeProjection`), Lemma
  `3edgeLine` (shared edge in front or behind), and the general algebraic classification of Lemma
  `lem:3edgeAllConics` (unit simplex and general-polygon normal-cone separator).
- `Papers/arxiv_2304_02745/ThreeEdgeTwoEdge.lean`: all four Table 1 witnesses, normal-cone
  counterexamples (`unitSquarePolygon` and `hyperbolaQuadPolygon`), and the unlabelled two-edge
  linear bisector lemma.
- `Papers/arxiv_2304_02745/TwoDBisectors.lean`: Lemma `lem:2DBisectors` — disproof of the printed
  reversed-sector order and proof of the sharp matching-orientation iff.
- `Papers/arxiv_2304_02745/VoronoiZone.lean`: Lemma `lem: voronoi vertex` under general position
  (strictly convex quadrilateral zone of positive 2D Lebesgue measure avoiding every Hilbert sphere
  through $s$ and $t$), joint non-vacuity witness, and dynamic Voronoi cell insertion identity.
- `Papers/arxiv_2304_02745/VoronoiCounterexample.lean`: proof that general position is necessary
  for Lemma `lem: voronoi vertex` via an explicit continuous bisector curve in `unitSquarePolygon`.

## Main Results & Source Correspondence

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2304_02745` | Status |
| :--- | :--- | :--- |
| Definition 1 (`def:cross-ratio`, `L112-120`) | `realCrossRatio`, `signedCrossRatio`, `signedCrossRatio_of_ordered`, `signedCrossRatio_projApply` | Formalized |
| Definition 2 (`def:hilbert-metric`, `L124-140`) | `funkDist`, `hilbertDist`, `HilbertPoint`, `HilbertPoint.instMetricSpace`, `hilbertDist_eq_half_funk`, `hilbertDist_projApply` | Formalized |
| Section 2.3 sectors & Voronoi (`L142-157`) | `ConvexPolygon`, `ConvexPolygon.sector`, `ConvexPolygon.openSector`, `hilbertBisector`, `hilbertVoronoiCell`, `ConvexPolygon.exp_two_hilbertDist_eq_sup` | Formalized |
| Theorem 1 (`GeneralEquation`, `L166-203`) | `sector_bisector_eq_zero_iff`, `sector_bisector_symmetry` | Formalized |
| Observation 1 (`4EdgeProjection`, `L212-278`) | `fourEdge_projective_to_unitSquare`, `homographyMatrix_mulVec_iff` | Formalized |
| Lemma 1 (`4EdgeHyperbola`, `L282-288`) | `fourEdge_bisector_ellipse_counterexample`, `unitSquare_fourEdge_bisector_classification`, `unitSquare_fourEdge_linear_witness`, `parallelogram_fourEdge_discr_nonneg` | Refuted as stated (see below) |
| Observation 2 (`3edgeProjection`, `L292-307`) | `triangleAffineMatrix_inv_maps_vertices`, `threeEdge_projective_to_unitSimplex` | Formalized |
| Lemma (`3edgeLine`, `L309-322`) | `threeEdge_sharedFront_bisector_line`, `threeEdge_sharedFront_ray_mem_bisector`, `threeEdge_sharedBehind_bisector_line` | Formalized |
| Lemma (`lem:3edgeAllConics`, `L325-333`) | `threeEdge_mixed_discr_eq`, `threeEdge_mixed_isNondegenerate`, `unitSimplex_threeEdge_allConics`, `threeEdge_mixed_separating_line`, `threeEdge_mixed_unitSquare_always_ellipse`, `threeEdge_mixed_quad_always_hyperbola` | Repaired (see Formalization Notes) |
| Table 1 (`tab:3edgeAllConics`, `L342-359`) | `table1_ellipse_witness`, `table1_hyperbola_witness`, `table1_circle_witness`, `table1_parabola_witness` | Formalized |
| Two-edge Lemma (`L367-374`) | `twoEdge_bisector_linear`, `twoEdge_sector_bisector_linear`, `twoEdge_sector_bisector_witness` | Formalized |
| Lemma (`lem:2DBisectors`, `L387-398`) | `twoDBisector_literal_sector_empty`, `twoDBisector_literal_iff_false`, `twoDBisector_iff` | Repaired (see Formalization Notes) |
| Lemma (`lem: voronoi vertex`, `L411-425`) | `voronoiZoneClosed`, `voronoiZoneOpen`, `voronoiVertex_empty_quadrilateral_zone`, `voronoiVertex_generalPosition_witness`, `voronoiVertex_degenerate_counterexample` | Repaired (see Formalization Notes) |
| Section 5 dynamic update (`L439`) | `hilbertVoronoiCell_insert` | Formalized |

## Formalization Notes

1. **Lemma 1 (`4EdgeHyperbola`, `main.tex:282-288`, `arXiv:2304.02745`)**: The proof in
   `main.tex:287` applies Observation 1 (`4EdgeProjection`) to map an arbitrary four-edge sector
   projectively to the unit square, where the discriminant is $(1 - k)^2 \ge 0$, and concludes
   that the original four-edge bisector is a hyperbola or parabola. However, projective
   transformations do not preserve affine conic classification (the line at infinity can move
   relative to the conic). In `Papers.arxiv_2304_02745.fourEdge_bisector_ellipse_counterexample`,
   the strictly convex kite `kitePolygon` (vertices $(0, 10)$, $(-10, 0)$, $(0, -10/3)$, $(10, 0)$,
   pairwise non-parallel edges) with general-position interior sites $s = (-2, 4)$ and
   $t = (-2, 0)$ yields a nonempty open four-edge sector containing $(0, 2)$ whose bisector is
   $3x^2 + 5y^2 + 140y - 300 = 0$, a non-degenerate ellipse (discriminant $-60 < 0$, matrix
   determinant $-19200 \ne 0$) containing a smooth open arc inside the sector. Furthermore, even
   inside the unit square, `Papers.arxiv_2304_02745.unitSquare_fourEdge_bisector_classification`
   and `Papers.arxiv_2304_02745.unitSquare_fourEdge_linear_witness` show that $k = 1$ gives the
   straight line $y = x$ (a degenerate conic) rather than a non-degenerate parabola. When opposite
   edges are parallel (parallelograms, including the unit square), the discriminant is indeed
   nonnegative (`Papers.arxiv_2304_02745.parallelogram_fourEdge_discr_nonneg`). No subsequent
   observation, lemma, or theorem in `main.tex` cites or depends on `4EdgeHyperbola`.

2. **Lemma `lem:3edgeAllConics` (`main.tex:325-333`, `arXiv:2304.02745`)**:
   - In the proof at `main.tex:332`, the separating linear function is printed as
     $(s_x + s_y - 1)(t_x + t_y - 1) - 4 s_x t_x$, whereas the preceding formula
     $k = \frac{(s_x + s_y - 1)(t_x + t_y - 1)}{s_y t_x}$ on `main.tex:331` gives
     $(1 - s_x - s_y)(1 - t_x - t_y) - 4 s_y t_x$ (which is linear in $t$ for fixed $s$ and linear
     in $s$ for fixed $t$). `Papers.arxiv_2304_02745.unitSimplex_threeEdge_allConics` proves the
     exact unit-simplex classification with this corrected separator, and all four rows of Table 1
     (`main.tex:342-359`) match this formula (`table1_ellipse_witness`, `table1_hyperbola_witness`,
     `table1_circle_witness`, `table1_parabola_witness`).
   - Because Observation 2 (`3edgeProjection`) is projective when applied to non-triangular
     polygons, the ability to realize all three conic types in the original polygon requires the
     normal-cone condition $\Delta(l_A, l_D) \ne 0 \land \Delta(l_B, l_A)\Delta(l_B, l_D) < 0$
     (automatic for triangles), established in
     `Papers.arxiv_2304_02745.threeEdge_mixed_separating_line`. Without this condition, a mixed
     three-edge sector can be always elliptical (e.g. parallel non-shared edges in the unit square:
     `Papers.arxiv_2304_02745.threeEdge_mixed_unitSquare_always_ellipse`) or always hyperbolic
     even with pairwise non-parallel edges
     (`Papers.arxiv_2304_02745.threeEdge_mixed_quad_always_hyperbola`).

3. **Lemma `lem:2DBisectors` (`main.tex:387-398`, `arXiv:2304.02745`)**: The statement and proof
   at `main.tex:387, 391` write the sector tuple as $S(s, t, E_A, E_B, E_B, E_A)$. Whenever $s$
   and $t$ lie on a line through the vanishing point of $E_A$ and $E_B$, the ray inequalities for
   $S(s, t, E_A, E_B, E_B, E_A)$ force $L_A(s) < L_A(t)$ and $L_B(t) < L_B(s)$, contradicting
   $L_A(s) L_B(t) = L_A(t) L_B(s)$; thus the printed sector is always empty
   (`Papers.arxiv_2304_02745.twoDBisector_literal_sector_empty`,
   `Papers.arxiv_2304_02745.twoDBisector_literal_iff_false`). Replacing it by the
   matching-orientation sector $S^\circ(s, t, E_A, E_B, E_A, E_B)$ yields the exact
   necessary-and-sufficient characterization (`Papers.arxiv_2304_02745.twoDBisector_iff`), which
   also covers parallel edges via the projective vanishing point condition `OnVanishingLine`.

4. **Lemma `lem: voronoi vertex` (`main.tex:411-425`, `arXiv:2304.02745`)**: The lemma statement
   at `main.tex:411` omits the standing general-position hypothesis (`main.tex:148, 408`, and
   implicitly noted at `main.tex:418` where $Z$ collapses to the segment $st$ when $s, t$ lie on a
   vanishing line). General position is necessary: in
   `Papers.arxiv_2304_02745.voronoiVertex_degenerate_counterexample`, for $s = (1/8, 1/8)$ and
   $t = (1/4, 1/4)$ in `unitSquarePolygon`, every point $r \in (1/8, 1/4)^2$ admits a Hilbert ball
   whose boundary passes through $r$, $s$, and $t$. Under `ConvexPolygon.SitesInGeneralPosition s t`,
   `Papers.arxiv_2304_02745.voronoiVertex_empty_quadrilateral_zone` proves the full result: $Z$
   is the interior of a strictly convex quadrilateral inside `P.strictInt`, contains the open
   segment $(s, t)$, has positive 2D Lebesgue measure, and lies strictly inside every closed
   Hilbert ball containing $s$ and $t$.
