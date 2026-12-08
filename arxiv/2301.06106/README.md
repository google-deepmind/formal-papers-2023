# Formalization of arXiv:2301.06106

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Peter Danchev, Esther García, and Miguel Gómez Lozano**,
*Decompositions of Matrices Into a Sum of Torsion Matrices and Matrices of Fixed Nilpotence*
(published as *Decompositions of endomorphisms into a sum of roots of the unity and nilpotent
endomorphisms of fixed nilpotence*, Linear Algebra and its Applications,
DOI: `10.1016/j.laa.2023.07.005`), `arXiv:2301.06106`.

## Scope

Every compiled definition, lemma, proposition, theorem, corollary, example, and remark in
`main.tex` is formalized and proved completely in
`namespace Papers.arxiv_2301_06106` under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`), with no additional axioms and no unproved placeholders.
The two explicitly open problems in the paper (Open Question 1 and Open Question 2) are
unproved conjectures noted in the source prose and carry no proof claim.

## Source & Attribution

- **Title**: *Decompositions of endomorphisms into a sum of roots of the unity and nilpotent endomorphisms of fixed nilpotence* (arXiv preprint title: *Decompositions of Matrices Into a Sum of Torsion Matrices and Matrices of Fixed Nilpotence*)
- **Author(s)**: Peter Danchev, Esther García, Miguel Gómez Lozano
- **Copyright**: Copyright © 2023 Peter Danchev, Esther García, Miguel Gómez Lozano (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.06106 (`arXiv:2301.06106v2`); DOI: https://doi.org/10.1016/j.laa.2023.07.005; Linear Algebra and its Applications
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2301_06106/` | Top-level export of all modules |
| `Papers/arxiv_2301_06106/Defs.lean` | `IsTorsionNilpotentDecomp`, 1-based matrix units `eOne`, elementary matrices, `singleJordanAndZeros`, and Definition 3.3 (`matN`, `matN'`, `matT`, `matT'`) |
| `Papers/arxiv_2301_06106/InvertibleNilpotent.lean` | Theorem 2.1: invertible + index-`k` nilpotent characterization by `n ≤ k * A.rank` |
| `Papers/arxiv_2301_06106/Section2Trace.lean` | Remark 2.2, Proposition 2.3, Corollary 2.4, and Remarks 2.5 and 2.6 |
| `Papers/arxiv_2301_06106/Section2PrimeChar.lean` | Lemma 2.7 and Theorem 2.8 in prime characteristic |
| `Papers/arxiv_2301_06106/SquareZeroAPI.lean` | Basis-action APIs for `matN`, `matN'`, `matT`, `matT'`, Proposition 3.4, and Examples 3.1 and 3.2 |
| `Papers/arxiv_2301_06106/ReductionLemmas.lean` | Descending similarity Lemmas 3.5 and 3.6 |
| `Papers/arxiv_2301_06106/CharpolyAndBaseCases.lean` | Remark 3.7, Lemmas 3.8 and 3.9, and Theorem 3.10 |
| `Papers/arxiv_2301_06106/MainTheorem.lean` | Corollaries 3.11, 3.12, and 3.13; block-pairing similarity; and Theorem 3.14 |
| `Papers/arxiv_2301_06106/DivisionRing.lean` | Nilpotent Jordan-chain bases and Jordan normal form with exact `Matrix.divRingRank` over division rings |
| `Papers/arxiv_2301_06106/DivisionRingMain.lean` | Necessary rank bound over division rings, Remark 3.15 extending Theorem 3.14 to division rings, and a non-vacuity witness over `ℍ[ℚ]` |

## Source Correspondence

| Source Item (`main.tex`) | Lean Declaration(s) (`Papers.arxiv_2301_06106.*`) |
|:--- |:--- |
| Section 1, torsion matrix properties (`main.tex:85`) | `IsTorsionNilpotentDecomp`, `isUnit_and_pow_succ_of_isOfFinOrder` |
| Theorem 2.1 (`main.tex:97-99`) | `isUnit_add_pow_eq_zero_iff` |
| Remark 2.2 (`main.tex:111-121`) | `trace_eq_of_isNilpotent_sub`, `minpoly_dvd_X_pow_sub_one`, `eigenvalue_pow_eq_one_of_pow_eq_one`, `isSemisimple_of_pow_eq_one_separable`, `isDiagonalizable_of_pow_eq_one_separable_splits`, `trace_isAlgebraic_primeSubfield_of_decomp`, `not_decomp_of_not_isAlgebraic_trace`, `transcendental_invertible_not_decomp_witness` |
| Proposition 2.3 (`main.tex:129-130`) | `companion_decomp_two_of_trace_eq_sum_distinct_rootsOfUnity`, `companion_decomp_two_of_trace_in_one_neg_one_zero` |
| Corollary 2.4 (`main.tex:166-167`) | `decomp_two_of_invariantFactors_trace_eq_sum_distinct_rootsOfUnity`, `decomp_two_of_elementaryDivisors_trace_eq_sum_distinct_rootsOfUnity` |
| Remark 2.5 (`main.tex:174-184`) | `scalar_not_decomp_two_of_not_isOfFinOrder`, `half_eye_fin_two_counterexample` |
| Remark 2.6 (`main.tex:186-203`) | `companion_not_decomp_two_of_trace_eq_nsmul_rootOfUnity`, `companion_X_sub_one_cube_not_decomp_two` |
| Lemma 2.7 (`main.tex:209-211`) | `decomp_of_algebraic_entries_charP` |
| Theorem 2.8 (`main.tex:219-221`) | `decomp_of_algebraic_charpoly_charP`, `decomp_of_isNilpotent_charP` |
| Example 3.1 (`main.tex:241-278`) | `example_3_1_decomp` |
| Example 3.2 (`main.tex:280-304`) | `example_3_2_decomp` |
| Definition 3.3 (`main.tex:308-321`) | `singleJordanAndZeros`, `matN`, `matN'`, `matT`, `matT'` |
| Proposition 3.4 (`main.tex:332-334`) | `matN_sq_eq_zero`, `matN'_sq_eq_zero`, `matN_ne_zero`, `matN'_ne_zero` |
| Lemma 3.5 (`main.tex:373-376`) | `conjMatP_conj_matT`, `isSimilar_matT_matT'_sub_three` |
| Lemma 3.6 (`main.tex:459-469`) | `conjMatP'_conj_matT'`, `isSimilar_matT'_matT_sub_three` |
| Remark 3.7 (`main.tex:473-475`) | `charpoly_matT_zero`, `charpoly_matT'_zero` |
| Lemma 3.8 (`main.tex:477-484`) | `charpoly_matT_one`, `charpoly_matT'_one` |
| Lemma 3.9 (`main.tex:568-575`) | `charpoly_matT_two`, `charpoly_matT'_two` |
| Theorem 3.10 (`main.tex:655-703`) | `charpoly_matT_three_mul`, `charpoly_matT'_three_mul`, `charpoly_matT_three_mul_add_one_even`, `charpoly_matT'_three_mul_add_one_even`, `charpoly_matT_three_mul_add_one_odd`, `charpoly_matT'_three_mul_add_one_odd`, `charpoly_matT_three_mul_add_two_even`, `charpoly_matT'_three_mul_add_two_even`, `charpoly_matT_three_mul_add_two_odd`, `charpoly_matT'_three_mul_add_two_odd` |
| Corollary 3.11 (`main.tex:718-720`) | `charpoly_matT_even`, `charpoly_matT'_even`, `matT_pow_eq_one_even`, `decomp_singleJordanAndZeros_even` |
| Corollary 3.12 (`main.tex:728-740`) | `charpoly_matT_odd_three_mul`, `charpoly_matT_four_mul_add_one_even`, `charpoly_matT'_four_mul_add_one_odd`, `charpoly_matT_four_mul_add_three_even`, `charpoly_matT'_four_mul_add_three_odd` |
| Corollary 3.13 (`main.tex:745-747`) | `exists_sq_zero_pow_eq_one_odd`, `decomp_singleJordanAndZeros_odd` |
| Theorem 3.14 (`main.tex:761-763`) | `isTorsionNilpotentDecomp_two_iff_of_isNilpotent` |
| Remark 3.15 (`main.tex:807-809`) | `exists_isSimilar_sigmaBlockDiag_singleJordanZero_of_divisionRing`, `isTorsionNilpotentDecomp_two_iff_of_isNilpotent_divisionRing`, `quaternion_nilpotent_decomp_witness` |
