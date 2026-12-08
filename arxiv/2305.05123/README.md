# Nonexpansive and Noncontractive Mappings on the Set of Quantum Pure States (`arXiv:2305.05123v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Michiya Mori and Peter Šemrl, *"Nonexpansive and noncontractive mappings on the set of quantum pure states"* (`arXiv:2305.05123v1`).

## Formalization Notes

None. All statements in `arXiv:2305.05123v1` are formalized directly as stated in the paper.

## Source & Attribution

- **Title**: *Nonexpansive and noncontractive mappings on the set of quantum pure states*
- **Author(s)**: Michiya Mori, Peter Šemrl
- **Copyright**: Copyright © 2024 Michiya Mori, Peter Šemrl (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.05123 (`arXiv:2305.05123`); DOI: https://doi.org/10.1017/prm.2023.133; Proceedings of the Royal Society of Edinburgh Section A: Mathematics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every compiled definition, lemma, proposition, theorem, corollary, remark, and optimality example in `main.tex` (`arXiv:2305.05123v1`, 919 lines) is formalized in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero external megatheorems, and zero open-conjecture assumptions. General operator-norm geometry of rank-one projections, projective-space topology, and Wigner's theorem for surjective isometries across all dimensions live in the reusable `PaperLib.Analysis.OperatorTransform.Wigner` module.

## Module Map

- `Papers.arxiv_2305_05123.Defs` (`Papers/arxiv_2305_05123/Defs.lean`): Core definitions for `PureState H`, `IsNonexpansive`, `IsNoncontractive`, `IsWignerSymmetry`, `IsOrthogonal`, `IsOSP`, `IsCOSP`, `diagAbsMap` (`Φ`), `IsDiagonalUnitary`, and the finite-dimensional matrix bridge (`pureStateMatrix`, `entryAbsMap`, `transposePureState`).
- `Papers.arxiv_2305_05123.MetricAndFiniteDim` (`Papers/arxiv_2305_05123/MetricAndFiniteDim.lean`): Compact metric characterizations (Theorem 1.1), finite-dimensional Wigner characterizations (Corollary 1.2), trace/distance identities (Lemma 2.2), COSP/ONB equivalences, OSP preimages and order inclusion (Lemma 2.3), and range-COSP equivalences (Corollary 2.4).
- `Papers.arxiv_2305_05123.DimTwoCircle` (`Papers/arxiv_2305_05123/DimTwoCircle.lean`): Rank-one `2 × 2` matrix parametrization (Lemma 2.1) and classification of nonexpansive maps and group homomorphisms on `S¹` (Lemma 2.5, Corollary 2.6).
- `Papers.arxiv_2305_05123.CircleAndDimTwo` (`Papers/arxiv_2305_05123/CircleAndDimTwo.lean`): Standard `2 × 2` nonexpansive maps (`stdTwoMap`), dimension-two characterizations (Propositions 2.7 and 2.8), and the block-decomposition Remark 2.9.
- `Papers.arxiv_2305_05123.FiniteDimDiagBase` (`Papers/arxiv_2305_05123/FiniteDimDiagBase.lean`): Diagonal unitary API, coordinate embeddings and permutations, and Remark 3.2 (uniqueness and mutual exclusivity).
- `Papers.arxiv_2305_05123.FiniteDimDiagonal` (`Papers/arxiv_2305_05123/FiniteDimDiagonal.lean`): Finite-dimensional diagonal classification for `n ≥ 3` (Proposition 3.1) and combined uniqueness/disjointness.
- `Papers.arxiv_2305_05123.PropThreeThree` (`Papers/arxiv_2305_05123/PropThreeThree.lean`): Subspace embedding and general-dimension characterization for nonexpansive maps carrying an OSP onto a COSP (Proposition 3.3).
- `Papers.arxiv_2305_05123.MainResults` (`Papers/arxiv_2305_05123/MainResults.lean`): Main theorems (Theorem 1.5, Theorem 1.4, Theorem 1.3) and joint non-vacuity checks.
- `Papers.arxiv_2305_05123.OptimalityExamples` (`Papers/arxiv_2305_05123/OptimalityExamples.lean`): Infinite-dimensional counterexamples (Examples 4.1, 4.2, and the proper-subspace extension example) and joint non-vacuity checks.
- `Papers.arxiv_2305_05123` (`Papers/arxiv_2305_05123/`): Root module re-exporting the full paper formalization.

## Result Correspondence

| Paper item (`arXiv:2305.05123v1`) | Lean declaration(s) |
|:--- |:--- |
| Pure states `P(H)`, Wigner theorem | `PureState`, `IsWignerSymmetry`, `isWignerSymmetry_of_surjective_isometry` (`Papers.arxiv_2305_05123.Defs`, wrapping `ContinuousLinearMap.exists_unitary_or_antiunitary_of_rankOneProjection_isometry` in `PaperLib.Analysis.OperatorTransform.Wigner`) |
| Theorem 1.1 | `surjective_isometry_of_noncontractive_of_compactSpace`, `bijective_isometry_of_surjective_nonexpansive_of_compactSpace` |
| Corollary 1.2 | `isWignerSymmetry_of_noncontractive_of_finiteDimensional`, `isWignerSymmetry_of_surjective_nonexpansive_of_finiteDimensional`, `isWignerSymmetry_of_injective_nonexpansive_of_finiteDimensional` |
| Theorem 1.3 | `isWignerSymmetry_of_surjective_noncontractive` |
| Theorem 1.4 | `isWignerSymmetry_of_surjective_nonexpansive` |
| COSP ↔ ONB (Section 1), `Φ` (Section 1) | `exists_hilbertBasis_of_isCOSP`, `diagAbsMap_hilbertBasis`, `isNonexpansive_diagAbsMap` |
| Theorem 1.5, Eq. (1)–(2) | `theorem_diagAbsMap_of_cosp_to_cosp`, `theorem_diagAbsMap_of_cosp_in_range_of_finiteDimensional`, `theorem_entryAbsMap_of_cosp_in_range` |
| Lemma 2.1 | `exists_rankOneTwoMatrix_of_pureState`, `exists_rankOneTwoProj_of_pureState` |
| Lemma 2.2 | `operatorTrace_pureStateVec_mul_pureStateVec`, `dist_pureStateVec_eq_sqrt` |
| Lemma 2.3 | `isOSP_preimage_of_isNonexpansive`, `le_sum_of_isNonexpansive_of_le_sum`, `le_sum_finset_of_isNonexpansive_of_le_sum` |
| Corollary 2.4 | `exists_isOSPSet_isCOSPSet_image_iff`, `exists_isOSP_isCOSP_comp_iff`, `exists_isCOSPSet_isCOSPSet_image_iff_of_finiteDimensional`, `exists_isCOSP_isCOSP_comp_iff_of_finiteDimensional` |
| Lemma 2.5 | `isNonexpansive_circle_cases` |
| Corollary 2.6 | `isNonexpansive_circle_hom_cases`, `isNonexpansive_circle_monoidHom_cases` |
| Standard `2 × 2` maps (Section 2, Eq. (6)) | `stdTwoMap`, `IsStandardTwoMap`, `isNonexpansive_stdTwoMap`, `stdTwoMap_isWignerSymmetry_of_linear`, `stdTwoMap_isWignerSymmetry_of_conj`, `stdTwoMap_not_inj_not_surj_of_halfCircle` |
| Proposition 2.7 | `dim_two_nonexpansive_of_cosp_subset_range`, `dim_two_nonexpansive_of_cospSet_subset_range` |
| Proposition 2.8 | `isStandardTwoMap_of_fix_stdProj` |
| Remark 2.9 | `block_decomp_pureStateMatrix`, `remark_additional_block_nonexpansive` |
| Proposition 3.1 | `prop_finite_dim_diagonal`, `prop_finite_dim_diagonal_unique_disjoint` |
| Remark 3.2 | `transposePureState_diagUnitary_eq_antiunitaryConj`, `diagonalUnitary_unique_of_eq`, `prop_diagonal_cases_disjoint` |
| Proposition 3.3 | `prop_nonexpansive_cosp_image`, `prop_nonexpansive_cosp_image_of_basis` |
| Example 4.1 | `example_noncontractive_not_isometry_of_infiniteDim` |
| Example 4.2 | `example_injective_nonexpansive_not_isometry_of_separable_infiniteDim` |
| Final Example (Section 4) | `example_proper_subspace_diagAbsMap_extension` |
