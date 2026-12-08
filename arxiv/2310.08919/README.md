# Formalization of *Elementary Constructions of conic sections* (`arXiv:2310.08919v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ákos G. Horváth, *Elementary Constructions of conic sections* (`arXiv:2310.08919v1`), proving all definitions, equivalence results, inversion/Apollonius constructions, affine constructions, van Yzeren's proof of Pascal's theorem, and the five-point conic construction under standard Lean axioms.

## Source & Attribution

- **Title**: *Elementary Constructions of conic sections*
- **Author(s)**: Ákos G. Horváth
- **Copyright**: Copyright © 2023 Ákos G. Horváth (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.08919 (`arXiv:2310.08919v1`); arXiv math.HO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Modules

- `Papers/arxiv_2310_08919/`: Umbrella re-export module (`Papers.arxiv_2310_08919`).
- `Papers/arxiv_2310_08919/Defs.lean`: Canonical Euclidean plane (`EuclideanSpace ℝ (Fin 2)`) and space (`EuclideanSpace ℝ (Fin 3)`) carriers, affine lines, orthogonal affinities, and the four conic definitions (`def:fociandsemiaxes`, `def:focusandleadingcircle`, `def:focusandleadingline`, `def:budden`).
- `Papers/arxiv_2310_08919/DefinitionsEquiv.lean`: Equivalences among the focus-foci, focus-leading-circle, focus-directrix, and Budden metric/affine definitions, including the affine derivation of the ellipse equation (`fig:affineequation`).
- `Papers/arxiv_2310_08919/InversionConstructions.lean`: Circle and line inversion properties and construction of a conic from a focus and three points (`fig:threepoints`).
- `Papers/arxiv_2310_08919/GergonneConstruction.lean`: Gergonne's radical-center orthogonal inversion, external similitude-center antisimilitude inversion, and pole-polar collinearity construction (`fig:gergonne`).
- `Papers/arxiv_2310_08919/ApolloniusConstructions.lean`: Focal reflection tangent characterizations, construction of a central conic or parabola from a focus, two points, and a tangent (`fig:twopointsandatangent`), elementary LLL tritangent circle construction (incircle + three excircles), and Apollonius PLL homothety construction.
- `Papers/arxiv_2310_08919/ApolloniusReductions.lean`: Apollonius PLC, PPC, and all-sign CCC reductions by inversion and concentric radius shifting, together with the standard-Lean-axioms counterexample to the line-164 inversion-at-line-point remark.
- `Papers/arxiv_2310_08919/AffineConstructions.lean`: Constructions of an ellipse from its axis line and two points (`subsec:ellipse`, `fig:ellipsefromaxes`), a hyperbola from its asymptotes and one point (`subsec:hyperbola`, `fig:hyperbolafromasymptotes`), and a parabola from its axis and two points (`subsec:parabola`, `fig:parabolafromaxis`).
- `Papers/arxiv_2310_08919/BuddenConstructions.lean`: Budden's central conic vertex construction from a diameter, a point, and the conjugate diameter direction (`fig:buddenratioconstr`, `fig:buddenconstr`), with concrete rational witness.
- `Papers/arxiv_2310_08919/QuadraticConicDefs.lean`: General bivariate quadratic conic carrier `QuadraticConic`, discriminant, non-degeneracy, center, diameters, conjugate directions, asymptotes, symmetry axes, and general axial (skew) affinities.
- `Papers/arxiv_2310_08919/PascalTheorem.lean`: Van Yzeren's similarity proof of Pascal's theorem for a circle, central projection of a circular cone slice (`fig:centralprojectofcircle`), isometric realization of ellipses, parabolas, and hyperbolas as plane sections of a right circular cone, and Pascal's theorem for arbitrary non-degenerate quadratic conics.
- `Papers/arxiv_2310_08919/FivePointConic.lean`: Construction of two pairs of parallel chords from five points on a conic via Pascal's theorem (`fig:paralelchords`), with concrete rational witnesses.
- `Papers/arxiv_2310_08919/FivePointParabola.lean`: Midpoint diameters, parallel diameters of a parabola vs. center intersection of a central conic (`fig:paralelchords`), and symmetry axis construction for a five-point parabola (`fig:axisoftheparabola`).
- `Papers/arxiv_2310_08919/FivePointCentral.lean`: Cross-product sign classification of central conics from two pairs of conjugate diameters and construction of the principal axes of an ellipse via Thales circles and skew-affinity (`fig:axesoftheellipse`).
- `Papers/arxiv_2310_08919/FivePointAsymptotes.lean`: Construction of the asymptotes of a hyperbola from three points and its center via shear orthogonalization and triangle circumcircle intersection (`fig:asymptotesofthehyperbola`).

## Source-to-Lean Map

| Paper Item (`hardconicconstructions_basic.tex`) | Lean Declaration(s) (`Papers.arxiv_2310_08919.*`) |
| --- | --- |
| §2 `def:fociandsemiaxes` (L84–86) | `ellipseFociLocus`, `hyperbolaFociLocus`, `parabolaFocusLineLocus` |
| §2 `def:focusandleadingcircle` (L88–90) | `leadingCircleConicLocus`, `leadingLineConicLocus` |
| §2 `def:focusandleadingline` (L92–94) | `focusDirectrixLocus` |
| §2 `def:budden` & `fig:affineequation` (L98–123) | `buddenCentralLocus`, `buddenParabolaLocus`, `ellipse_affine_budden_derivation`, `buddenCentralLocus_eq_*`, `buddenParabolaLocus_eq_*`, `buddenCentralLocus_is_ellipse`, `buddenCentralLocus_is_hyperbola`, `buddenParabolaLocus_is_parabola` |
| §2 Equivalence of classical definitions (L96) | `*_eq_leadingCircleConicLocus`, `*_eq_leadingLineConicLocus`, `*_eq_focusDirectrixLocus` |
| §3.1 Focus + 3 points (`fig:threepoints`, L129–139) | `conic_from_focus_and_three_points_circle`, `conic_from_focus_and_three_points_line`, `inversion_contact_point_circle`, `inversion_contact_point_line`, `apollonius_lll_four_circles` |
| §3.1 Remark: Gergonne (`fig:gergonne`, L141–151) | `inversion_leaves_circle_invariant_of_orthogonal`, `gergonne_inversion_exchanges_solutions`, `gergonne_similitude_inversion`, `gergonne_pole_collinearity` |
| §3.2 Focus + 2 points + tangent (`fig:twopointsandatangent`, L153–161) | `tangent_leadingCircleConic_iff_reflection_mem`, `tangent_leadingLineConic_iff_reflection_mem`, `conic_from_focus_two_points_and_tangent`, `conic_from_focus_two_points_and_tangent_line`, `homothety_preserves_line_and_tangency`, `apollonius_pll_homothety`, `apollonius_pll_intersecting` |
| §3.2 Remark & Apollonius reductions (L163–175) | `apollonius_lll_four_circles`, `apollonius_plc_on_line`, `apollonius_plc_inversion_on_line_counterexample`, `apollonius_plc_reduction`, `apollonius_ppc_on_circle_to_plc_on_line`, `apollonius_ppc_reduction`, `apollonius_ppc_to_plc_reduction`, `apollonius_ccc_reduction` |
| §4.1 `subsec:ellipse` (`fig:ellipsefromaxes`, L180–188) | `ellipse_from_axis_and_two_points` |
| §4.2 `subsec:hyperbola` (`fig:hyperbolafromasymptotes`, L189–197) | `hyperbola_from_asymptotes_and_point` |
| §4.3 `subsec:parabola` (`fig:parabolafromaxis`, L198–206) | `parabola_from_axis_and_two_points` |
| §4.4 Central conic from diameter (`fig:buddenratioconstr`, `fig:buddenconstr`, L208–242) | `thales_chord_ratio_and_axis`, `central_conic_from_diameter_point_direction` |
| §5.1 Pascal's theorem (`fig:centralprojectofcircle`, L247–256) | `van_yzeren_pascal_circle`, `pascal_cone_central_projection`, `cone_slice_realizes_conic`, `pascal_quadratic_conic` |
| §5.2 Five-point parallel chords & center (`fig:paralelchords`, L258–268) | `parallel_chord_P6_via_pascal`, `parallel_chord_Q6_via_pascal`, `diameter_eq_lineThrough_midpoints`, `central_conic_diameters_inter_center` |
| §5.2 Five-point parabola axis (`fig:axisoftheparabola`, L275–276) | `parabola_diameters_parallel`, `parabola_axis_from_five_points` |
| §5.2 Central conic classification & ellipse axes (`fig:axesoftheellipse`, L277–287) | `central_conic_type_from_conjugate_diameters`, `ellipse_axes_from_thales_center`, `ellipse_axes_from_conjugate_diameters` |
| §5.2 Five-point hyperbola asymptotes (`fig:asymptotesofthehyperbola`, L288–294) | `hyperbola_asymptotes_from_three_points_and_center` |

## Formalization Notes

- **Section 3.2 Remark (`hardconicconstructions_basic.tex:164`, `arXiv:2310.08919v1`)**: The second sentence states that inverting with respect to a circle centered on the given line `t` and passing through `P` transforms the PLC problem into two circles with `P` lying on the first circle. Because an inversion centered at `O ∈ t` leaves the line `t` invariant as a line rather than mapping it to a circle (and fixes `P` when `P ∉ t` and `r = dist O P`), this transformation does not yield two circles; see the concrete counterexample `Papers.arxiv_2310_08919.apollonius_plc_inversion_on_line_counterexample`. The formalization provides both the general PLC reduction via inversion centered at `P` (`Papers.arxiv_2310_08919.apollonius_plc_reduction`, reducing to common tangents of `invertLine P r t` and `invertCircle P r k`) and the reduction from two circles with `P ∈ c₁` to the center-on-line construction (`Papers.arxiv_2310_08919.apollonius_ppc_on_circle_to_plc_on_line` and `Papers.arxiv_2310_08919.apollonius_plc_on_line`).
- **Section 4.4 (`hardconicconstructions_basic.tex:221, 223, 227`, `arXiv:2310.08919v1`)**: Line 221 states the chord ratio in prose as `R'W : RW = ν`, whereas `fig:buddenratioconstr` and line 223 (`WR² / (WR · WR') = ν`) use `RW / R'W = ν`; the formalization follows the figure and line 223, using signed `-ν` in `buddenCentralLocus Q Q' v (-ν)` to match `def:budden`'s negative-`ν` ellipse convention, and formalizes the construction in the ellipse case shown in `fig:buddenratioconstr` and `fig:buddenconstr`. On line 227, the displayed fraction `EO / OE` is a typographical slip for `OE / OQ` (matching line 229, `EM · OQ = QA · OE`).
- **Section 5.1 (`hardconicconstructions_basic.tex:249`, `arXiv:2310.08919v1`)**: One sentence swaps the labels `R` and `Q` when introducing the intersections of the auxiliary circle with lines `P₃A₆` and `P₃A₄`; the formalization follows `fig:centralprojectofcircle` and the immediately following sentences (`Q ∈ P₃A₆`, `R ∈ P₃A₄`).
