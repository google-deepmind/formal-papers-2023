# Realizing Abstract Simplicial Complexes with Specified Edge Lengths (`arXiv:2312.05376v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, lemmas, theorems, and appendices of Matthew Ellison's preprint *Realizing abstract simplicial complexes with specified edge lengths* (`arXiv:2312.05376v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Realizing abstract simplicial complexes with specified edge lengths*
- **Author(s)**: Matthew Ellison
- **Copyright**: Copyright © 2023 Matthew Ellison (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.05376 (`arXiv:2312.05376v1`); arXiv math.GT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

All mathematical statements in Sections 2–4 and Appendices A–C of `arXiv:2312.05376v1` are formalized unconditionally under standard Lean axioms on canonical Mathlib and TauCeti carriers (`AbstractSimplicialComplex`, `AbstractSimplicialComplex.RealizationCell`, `EuclideanSpace ℝ (Fin d)`, `PiLp 2`, `convexHull ℝ`, `Geometry.SimplicialComplex`, `LinearMap.singularValues`, `Matrix.PosDef`, and `Matrix.PosSemidef`). Sections 5–6 and Section C.1 present Python execution logs of the companion `shape-existence` package rather than theorem statements; the non-degenerate 2-dimensional triangle case is additionally formalized as a concrete joint-satisfiability theorem (`exists_nonSelfIntersecting_triangle_perturbation`).

## Section-to-Module Mapping

| Paper Section / Appendix | Source Labels | Lean Module | Key Declarations |
|:--- |:--- |:--- |:--- |
| Section 2: Perturbing to obtain edge lengths | `\label{l2_jac_lemma}`, `\label{sol dist}` | `Papers/arxiv_2312_05376/EdgeLengthPerturbation.lean` | `minSingularValue`, `kerOrthogonalEquiv`, `gradient_norm_sub_sq_left`, `edgeSqLengthMap`, `edgeSqLengthDeriv`, `edgeSqLengthMap_add_sub`, `closedBall_subset_image_edgeSqLengthMap_closedBall`, `exists_realization_of_perturbation_bounds`, `exists_realization_norm_sub_le` |
| Section 3: Enforcing non-self-intersection | `\label{sec-self-intersection}`, `\label{main}` | `Papers/arxiv_2312_05376/NonSelfIntersection.lean` | `NonAdjacent`, `simplexImage`, `simplexDistance`, `collisionDistance`, `NonSelfIntersecting`, `toGeometrySimplicialComplex`, `collisionDistance_sub_norm_le_updateVertexConfig`, `nonSelfIntersecting_of_norm_sub_lt`, `exists_nonSelfIntersecting_realization`, `exists_nonSelfIntersecting_triangle_perturbation` |
| Section 4.3 & Appendices A–C | `\label{checking inequalities}`, `\label{convex distance}` | `Papers/arxiv_2312_05376/CertificateBounds.lean` | `exists_nonSelfIntersecting_realization_of_interval_bounds`, `minSingularValue_gt_of_posDef_transpose_mul_self_sub`, `minSingularValue_le_of_not_posDef_transpose_mul_self_sub`, `minSingularValue_gt_of_posDef_self_mul_transpose_sub`, `minSingularValue_le_of_not_posDef_self_mul_transpose_sub`, `sqrt_mem_Icc_of_sq_bounds`, `simplexPairGramMatrix`, `simplexPairGramMatrix_posSemidef`, `norm_sub_convexCombination_sq_eq_quadForm`, `not_disjoint_convexHull_range_iff` |
| Umbrella module | — | `Papers/arxiv_2312_05376/` | Re-exports all three submodules |
