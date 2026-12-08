# On the Pythagoras Number for Polynomials of Degree 4 in 5 Variables

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Santiago Laplagne's paper *On the Pythagoras number for polynomials of degree 4 in 5 variables* (`arXiv:2306.05959v1`).

## Source & Attribution

- **Title**: *On the Pythagoras number for polynomials of degree 4 in 5 variables*
- **Author(s)**: Santiago Laplagne
- **Copyright**: Copyright © 2023 Santiago Laplagne (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.05959 (`arXiv:2306.05959v1`); arXiv math.AG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every compiled definition, example, remark, lemma, proposition, and theorem of `arXiv:2306.05959v1` (`pitagorasNumber-arXiv.tex`, lines 185–384, stopping at `\end{document}`) is formalized and proved over `Mathlib`, `TauCeti`, and `PaperLib` under standard Lean axioms.

In particular, the formalization proves:
- General properties of the Pythagoras number $p(n, m)$ (`pythagorasNumber n m`), including least-bound attainment (`isLeast_pythagorasNumber`), odd-degree vanishing (`pythagorasNumber_of_odd`), and the monomial-space dimension upper bound $p(n, 2d) \le \binom{n + d - 1}{d}$ (`pythagorasNumber_two_mul_le_multichoose`, giving $p(5, 4) \le 15$).
- Convexity and compactness of the Gram spectrahedron (`convex_gramSpectrahedron`, `isCompact_gramSpectrahedron`), positive-semidefiniteness duality (`dualSOSCone`, defined via `PointedCone.dual`, `mem_dualSOSCone_iff_isPosSemidef`, `mem_dualSOSCone_iff_posSemidef_toMatrix`), Hahn–Banach boundary support (`exists_mem_dualSOSCone_ne_zero_of_mem_frontier`), and kernel annihilation (`toMatrix_sosDualBilinForm_mulVec_eq_zero_of_sum_sq_eq`).
- Triangular sum-of-squares reduction via real QR factorization (`exists_triangular_sum_sq`, `exists_upperTrapezoidal_sum_sq`).
- Strict positivity on $\mathbb{R}^4 \setminus \{0\}$ (`laplagneG4_eval_pos`), SOS-cone boundary membership (`laplagneG4Hom_mem_frontier_homogeneousSOSCone`), uniqueness of the $4$-square decomposition up to orthogonal transformations (`orthogonalGroup_of_four_sum_sq_eq`, `not_hasSOSLengthAtMost_three_laplagneG4`), and singleton Gram spectrahedron (`existsUnique_mem_gramSpectrahedron_laplagneG4`) for the four-variable quartic form $g_4 = \sum_{i=1}^4 p_i^2$.
- Exact classification and dimension of the supporting dual annihilator spaces in 4 and 5 variables (`laplagneDualAnnihilator4_eq_span`, `finrank_laplagneDualAnnihilator4`, `laplagneDualAnnihilator5_eq_span`, `finrank_laplagneDualAnnihilator5`), the 2-dimensional matrix space $E = \{\Qmat(t_1, t_2) : t_1, t_2 \in \mathbb{R}\}$ (`mem_laplagneMatrixSpaceE_iff`, `finrank_laplagneMatrixSpaceE`), and exact kernel dimensions $\dim \ker A = 4$ and $\dim \ker \Qmat(1, 1) = 8$ (`finrank_ker_laplagneMatrixA`, `finrank_ker_laplagneMatrixQ_one_one`).
- Impossibility of decomposing the five-variable quartic form $g = \sum_{i=1}^8 p_i^2$ as a sum of $7$ squares (`not_hasSOSLengthAtMost_seven_laplagneG5`), the main lower bound $p(5, 4) \ge 8$ (`eight_le_pythagorasNumber_five_four`), uniqueness of the $8$-square decomposition up to orthogonal transformations (`orthogonalGroup_of_eight_sum_sq_eq`), and singleton rank-$8$ Gram spectrahedron rigidity (`gramSpectrahedron_laplagneG5Hom_eq_singleton`, `existsUnique_mem_gramSpectrahedron_laplagneG5`, `not_exists_mem_gramSpectrahedron_rank_le_seven_laplagneG5`, `rank_eq_eight_of_mem_gramSpectrahedron_laplagneG5`).

## Module Map

| Source section / item | Lean module | Key declarations |
|:--- |:--- |:--- |
| Abstract & Section 1 | `Papers/arxiv_2306_05959/PythagorasNumber.lean` | `HasSOSLengthAtMost`, `pythagorasNumber`, `isLeast_pythagorasNumber`, `le_pythagorasNumber_of_not_hasSOSLengthAtMost`, `pythagorasNumber_of_odd`, `pythagorasNumber_two_mul_le_multichoose` |
| Subsection 1.1.1 | `Papers/arxiv_2306_05959/PythagorasNumber.lean` | `homogeneousSOSCone`, `homogeneousNonnegCone`, `homogeneousSOSCone_le_homogeneousNonnegCone`, `isHomogeneous_of_sum_sq_eq`, `span_homogeneousSOSCone`, `interior_homogeneousSOSCone_nonempty` |
| Subsections 1.1.2 & 1.1.3 | `Papers/arxiv_2306_05959/GramDualCone.lean` | `homogeneousGramMap`, `gramSpectrahedron`, `exists_mem_gramSpectrahedron_rank_le_iff`, `convex_gramSpectrahedron`, `isCompact_gramSpectrahedron`, `dualSOSCone`, `sosDualBilinForm`, `exists_mem_dualSOSCone_ne_zero_of_mem_frontier`, `toMatrix_sosDualBilinForm_mulVec_eq_zero_of_sum_sq_eq` |
| Section 2, Lemma 2.4 | `Papers/arxiv_2306_05959/TriangularSOS.lean` | `IsTriangularIn`, `isTriangularIn_iff_exists_upperTrapezoidal`, `exists_triangular_sum_sq`, `exists_padded_triangular_sum_sq`, `exists_upperTrapezoidal_sum_sq` |
| Section 2, Example 2.1 & matrix $A$ | `Papers/arxiv_2306_05959/FourVarForm.lean` | `basis42`, `laplagneP4`, `laplagneG4`, `linearIndependent_laplagneP4`, `laplagneG4_eval_pos`, `laplagneMatrixA`, `laplagneMatrixA_posSemidef`, `laplagneMatrixA_mulVec_eq_zero_iff`, `laplagneDualForm4`, `laplagneG4Hom_mem_frontier_homogeneousSOSCone`, `orthogonalGroup_of_four_sum_sq_eq`, `not_hasSOSLengthAtMost_three_laplagneG4`, `existsUnique_mem_gramSpectrahedron_laplagneG4` |
| Section 2, Example 2.2, Remark 2.3 & $\Qmat(t_1, t_2)$ | `Papers/arxiv_2306_05959/FiveVarForm.lean` | `basis52`, `laplagneP5`, `laplagneG5`, `linearIndependent_laplagneP5`, `coeff_x5_pow_four_laplagneG5`, `coeff_x5_sq_eq_zero_of_sum_sq_eq`, `laplagneMatrixQ`, `laplagneDualForm5`, `laplagneMatrixQ_one_one_mulVec_eq_zero_iff`, `mem_span_laplagneP5_of_sum_sq_eq` |
| Section 2, Proposition 2.5 (dual annihilator $E$ & kernel dimensions) | `Papers/arxiv_2306_05959/DualSpaceClassification.lean` | `laplagneDualAnnihilator4`, `finrank_laplagneDualAnnihilator4`, `laplagneDualAnnihilator5`, `finrank_laplagneDualAnnihilator5`, `laplagneMatrixSpaceE`, `mem_laplagneMatrixSpaceE_iff`, `finrank_laplagneMatrixSpaceE`, `finrank_ker_laplagneMatrixA`, `finrank_ker_laplagneMatrixQ_one_one` |
| Section 2, Proposition 2.5, Remark 2.6 & Main Theorem | `Papers/arxiv_2306_05959/Pythagoras54.lean` | `eq_zero_of_sum_mul_laplagneP5_eq_zero`, `transpose_mul_self_eq_one_of_sum_sq_laplagneG5`, `no_upperTrapezoidal_seven_sum_sq_laplagneG5`, `not_hasSOSLengthAtMost_seven_laplagneG5`, `eight_le_pythagorasNumber_five_four`, `orthogonalGroup_of_eight_sum_sq_eq`, `laplagneGramMatrix5`, `gramSpectrahedron_laplagneG5Hom_eq_singleton`, `existsUnique_mem_gramSpectrahedron_laplagneG5`, `not_exists_mem_gramSpectrahedron_rank_le_seven_laplagneG5`, `rank_eq_eight_of_mem_gramSpectrahedron_laplagneG5` |
| Umbrella re-export | `Papers/arxiv_2306_05959/` | Re-exports all seven modules above under `namespace Papers.arxiv_2306_05959` |
