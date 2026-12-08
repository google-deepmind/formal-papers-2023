# Evaluating Lebesgue Constants by Chebyshev Polynomial Meshes on Cube, Simplex and Ball (`arXiv:2311.18656v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of L. Białas-Cież, D. J. Kenne, A. Sommariva, and M. Vianello,
*Evaluating Lebesgue constants by Chebyshev polynomial meshes on cube, simplex and ball*
(`arXiv:2311.18656v1`, submitted `2023-11-30`), proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

None; see `## Formalization Notes`.

## Source & Attribution

- **Title**: *Evaluating Lebesgue constants by Chebyshev polynomial meshes on cube, simplex and ball*
- **Author(s)**: L. Białas-Cież, D. J. Kenne, A. Sommariva, M. Vianello
- **Copyright**: Copyright © 2023 L. Białas-Cież, D. J. Kenne, A. Sommariva, M. Vianello (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.18656 (`arXiv:2311.18656v1`, submitted `2023-11-30`, `main.tex`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2311_18656/` and `Papers/arxiv_2311_18656/*.lean`) and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint `arXiv:2311.18656v1`. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every mathematical definition, lemma, proposition, analytical remark, matrix identity, error bound,
and measure-compression result in the compiled manuscript (`main.tex`, Sections 1, 2.1–2.4, 3.1,
and 3.6) is formalized under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`),
with zero `sorry` declarations, zero external megatheorem axioms, and zero unproven conjecture
hypotheses.

- **Shared polynomial mesh & subperiodic trigonometric foundations (`PaperLib.NumericalAnalysis.Approximation.PolynomialMesh.*`)**:
  Polynomially determining sets and $\dim(\mathbb{P}_n(K)) = \binom{n+d}{n}$, polynomial norming
  sets, admissible and optimal polynomial meshes, affine invariance, finite unions, power-degree
  sharpening, Tietze-extension Lebesgue constant operator-norm identity, Szegő's differential
  inequality and product Chebyshev cube norming, and Videnskii's subperiodic trigonometric
  differential inequality and subperiodic Chebyshev mesh norming.
- **Empirical benchmark subsections (`main.tex`, Subsections 3.2–3.5 & Figures 1–9)**:
  Subsections 3.2–3.5 (*Univariate interpolation points*, *Comparing interpolation points on the
  square*, *Waldron points on the simplex*, and *Approximate Fekete and Leja points*) and the
  MATLAB benchmark plots in Section 3 report empirical numerical comparisons and literature review
  remarks without stating new mathematical theorems, propositions, or lemmas; all theoretical
  identities and bounds stated in Subsections 3.1 and 3.6 (QR Vandermonde matrix $\infty$-norm
  formula, Table 1 $< 10\%$ midpoint relative-error bounds, mesh cardinalities, Calvi–Levenberg
  least-squares bound, and Carathéodory discrete measure compression) are formalized in full.

## Section-to-Module Mapping

| Source Section (`main.tex`) | Module | Main Declarations |
|:--- |:--- |:--- |
| Section 1 (Eqs. `dim`, `pmesh`, optimal meshes) | `Papers/arxiv_2311_18656/Cube.lean` (+ `PolynomialMesh.Basic`) | `finrank_polyRestrictionSubmodule_cube`, `isOptimalPolyMesh_cubeChebyshevGrid`, `isOptimalPolyMesh_cubeChebyshevLobattoGrid`, `NumericalAnalysis.finrank_polyRestrictionSubmodule_eq_choose`, `NumericalAnalysis.choose_le_card_of_isPolyNormingSet` |
| Section 2.1 (Lemma 1 & box affine transfer) | `Papers/arxiv_2311_18656/Cube.lean` | `chebyshevPoints`, `chebyshevLobattoPoints`, `cubeChebyshevGrid`, `cubeChebyshevLobattoGrid`, `card_cubeChebyshevGrid`, `admissiblePolyMesh_cubeChebyshevGrid`, `admissiblePolyMesh_cubeChebyshevLobattoGrid`, `affine_image_cube_mesh`, `boxSet`, `admissiblePolyMesh_box` |
| Section 2.1 (Proposition 1, Eqs. `Ln`, `lebest`) | `Papers/arxiv_2311_18656/Cube.lean` | `lebesgueConstant_eq_norm_cube`, `lebesgueConstant_bounds_cube`, `lebesgueConstant_bounds_cube_lobatto`, `lebesgueConstant_bounds_cube_of_span`, `lebesgueConstant_bounds_cube_lobatto_of_span` |
| Section 2.1 (Remark 1, Eqs. `asymptotic`, `midpoint`) | `Papers/arxiv_2311_18656/Cube.lean` | `tendsto_lebesgueMeshNorm_cube`, `tendsto_lebesgueMeshNorm_cube_lobatto`, `relError_lebesgue_cube`, `asymptotic_chebyshevConstant_sub_one`, `absError_lebesgue_cube`, `midpointApprox_cube`, `midpointRelError_lebesgue_cube` |
| Section 2.1 (Remark 2, Eqs. `interp`, `ls`) | `Papers/arxiv_2311_18656/Cube.lean` | `vandermondeMatrix`, `lagrangeCardinal`, `lagrangeCardinals_eq_vandermonde_ratio`, `lagrangeBasis`, `discreteWeightedInner`, `reproducingKernel`, `weightedLeastSquaresCLM`, `weightedLeastSquares_eq_reproducingKernel`, `span_weightedLeastSquaresWeights`, `not_linearIndependent_weightedLeastSquaresWeights_of_lt`, `weightedLeastSquaresCLM_eq_lagrange_of_isUnit_vandermonde`, `fourierProjectionCLM`, `hyperinterpolationCLM`, `hyperinterpolation_eq_weightedLeastSquares` |
| Section 2.2 (Eqs. `simplex`, `duffy`, Lemma 2) | `Papers/arxiv_2311_18656/Simplex.lean` | `duffyMap`, `duffyMap_surjOn`, `duffyMap_image_unitCube`, `simplexChebyshevGrid`, `simplexChebyshevLobattoGrid`, `card_simplexChebyshevGrid`, `supNormOn_unitSimplex_le_of_isChebyshevAngleNet`, `admissiblePolyMesh_simplexChebyshevGrid`, `admissiblePolyMesh_simplexChebyshevLobattoGrid` |
| Section 2.2 (Proposition 2, Remarks 3 & 4) | `Papers/arxiv_2311_18656/Simplex.lean` | `lebesgueConstant_eq_norm_simplex`, `lebesgueConstant_bounds_simplex`, `lebesgueConstant_bounds_lagrange_simplex`, `weightedLeastSquares_bounds_simplex`, `hyperinterpolation_bounds_simplex`, `tendsto_lebesgueMeshNorm_simplex`, `relError_lebesgue_simplex`, `relError_lebesgue_simplex_le_sum`, `absError_lebesgue_simplex`, `midpointApprox_simplex`, `midpointRelError_lebesgue_simplex`, `chebyshevConstant_pow_sub_one_le`, `tendsto_chebyshevConstant_pow_sub_one_mul_sq`, `affine_image_simplex_mesh`, `isAdmissiblePolyMesh_biUnion_simplices`, `lebesgueConstant_bounds_biUnion_simplices` |
| Section 2.3 (Eqs. `sphcoord`, `sigmatrig`, `trigmesh`, Lemma 3, Remark 5) | `Papers/arxiv_2311_18656/Ball.lean` | `sigmaTrigMap`, `subperiodicTrigMesh_bound`, `subperiodicTrigMesh_lobatto_bound`, `sigmaTrigMap_equispaced_periodic`, `sigmaTrigMap_subperiodic_endpoint_clustering`, `sphericalMap`, `sphericalCoordBox`, `sphericalMap_surjOn` |
| Section 2.3 (Eq. `comptrasf`, Lemma 4, Proposition 3, ball unions & asymptotics) | `Papers/arxiv_2311_18656/Ball.lean` | `ballAngleLift`, `ballSphereChebMap`, `ballSphereChebMap_image_unitCube`, `ballChebyshevGrid`, `ballChebyshevLobattoGrid`, `card_ballChebyshevGrid`, `isPolyNormingSet_ballGrid`, `admissiblePolyMesh_ballChebyshevGrid`, `admissiblePolyMesh_ballChebyshevLobattoGrid`, `admissiblePolyMesh_closedBall`, `isAdmissiblePolyMesh_biUnion_balls`, `lebesgueConstant_bounds_biUnion_balls`, `lebesgueConstant_eq_norm_ball`, `lebesgueConstant_bounds_ball`, `weightedLeastSquares_bounds_ball`, `hyperinterpolation_bounds_ball`, `tendsto_lebesgueMeshNorm_ball`, `relError_lebesgue_ball`, `relError_lebesgue_ball_le_sum`, `asymptotic_chebyshevConstant_pow_sub_one`, `absError_lebesgue_ball`, `midpointApprox_ball`, `midpointRelError_lebesgue_ball` |
| Section 2.4 (Proposition 4, Remark 6) | `Papers/arxiv_2311_18656/GeneralMesh.lean` | `isPolyNormingSet_pow_root_general`, `lebesgueConstant_bounds_general`, `weightedLeastSquares_bounds_general`, `hyperinterpolation_bounds_general`, `tendsto_c_pow_one_div`, `tendsto_lebesgueMeshNorm_general`, `rpow_one_div_sub_one_le`, `relError_lebesgue_general`, `absError_lebesgue_general`, `midpointApprox_general`, `midpointRelError_lebesgue_general` |
| Section 3.1 (Eqs. `vand`, `matrixleb`, `qr`, `orth` & Table 1) | `Papers/arxiv_2311_18656/GeneralMesh.lean` | `weightedOrthonormalVandermonde`, `discreteWeightedOrthonormal_of_qr`, `matrixInftyNorm`, `lebesgueMeshNorm_weightedLeastSquares_eq_matrix_infty`, `lebesgueMeshNorm_weightedLeastSquares_eq_sup'_reproducingKernel`, `weightedLeastSquares_bounds_general_of_qr`, `chebyshevConstant_three_midpointRelError_bounds`, `chebyshevConstant_four_sq_midpointRelError_bounds`, `chebyshevConstant_five_cube_midpointRelError_bounds` |
| Section 3.6 (Calvi–Levenberg bound & Carathéodory compression) | `Papers/arxiv_2311_18656/GeneralMesh.lean` | `norm_standardLeastSquares_le_mul_sqrt`, `momentMatching_iff_vandermonde_transpose`, `discreteWeightedOrthonormal_of_momentMatching`, `compressedWeightedLeastSquares_proj_eq`, `compressedWeightedLeastSquares_eq_support`, `compressedWeightedLeastSquares_eq_hyperinterpolation`, `exists_compressed_weights_of_momentMatching` |
