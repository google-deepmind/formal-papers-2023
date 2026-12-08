# Formalization of `arXiv:2303.06467`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Amrita Mandal and Bibhas Adhikari, *"A characterization of orthogonal permutative matrices of order 4"* (`arXiv:2303.06467`, *Linear Algebra and its Applications*, DOI `10.1016/j.laa.2022.08.032`).

## Scope

All definitions, constructions, classifications, group-chain theorems, subspace decompositions, amended statements, and counterexamples in the compiled TeX of `main.tex` are formalized inside `namespace Papers.arxiv_2303_06467` and proved unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero axioms beyond standard Lean axioms, and zero open-conjecture hypotheses. Several theorems in the compiled source admit counterexamples under their literal stated hypotheses; those discrepancies and their verified repairs are documented in `## Formalization Notes`.

## Module Map

### `Papers/arxiv-2303.06467/`

- [`Papers/arxiv_2303_06467/`](Papers/arxiv_2303_06467/) — root umbrella module re-exporting all submodules below.
- [`Defs.lean`](Papers/arxiv_2303_06467/Defs.lean) — named permutations in `Equiv.Perm (Fin 4)`, `permMatrices`, `onePlusPermThree`, `symbolicPermutativeFour`, block templates `opmBlock*`/`opmMat*`, parametric families `opmFourX`, `opmFourY`, `opmFourZ` and subfamilies `opmFour{X,Y,Z}_{1..4}`, and trigonometric families `opmFour{X,Y,Z}₁Trig`.
- [`PermSubspace.lean`](Papers/arxiv_2303_06467/PermSubspace.lean) — normalized `4 × 4` Hadamard matrix `hadamardFour`, six-fold Hadamard-orthogonal partition `permPartitionSix`, 10-element basis `permBasisB`, direct-sum decomposition `⨆ k : Fin 5, permSubspaceL R k = permSpan (Fin 4) R`, block direct sums `blockOneThree` and `blockTwoTwo`, exceptional orthogonal classes `opmClassC₁`/`opmClassC₂`/`opmClassCBar₁`/`opmClassCBar₂`, and Conclusion matrix `conclusionMatrixM`.
- [`SymbolicReduction.lean`](Papers/arxiv_2303_06467/SymbolicReduction.lean) — reduced four-permutation Latin-square patterns `matPatternK`/`matPatternX`/`matPatternY`/`matPatternZ`, commutative-ring backward soundness, polynomial varieties, marginal column-sum identities, and repeated-entry row reductions.
- [`ComplexClassification.lean`](Papers/arxiv_2303_06467/ComplexClassification.lean) — complete order-4 OPM classification over characteristic-zero fields and `ℂ` (`isOrthogonalPermutative_fin_four_iff`, `isOrthogonalPermutative_complex_iff`), determinant corollaries (`det_eq_one_of_mem_opmFourSub_zero_or_one`, `det_eq_neg_one_of_mem_opmFourSub_two_or_three`), four-permutation linear-combination characterizations (`mem_permSpan_of_isOrthogonalPermutative_fin_four`), and Grover-matrix deformation intersections (`groverMatrix_four_mem_opmFour_inter`).
- [`GroupChains.lean`](Papers/arxiv_2303_06467/GroupChains.lean) — 12 orthogonal subgroups in `Matrix.orthogonalGroup (Fin 4) R`, the six subgroup chains (`opmSubgroupChain{X,Y,Z}_{left,right}`, `opmSubgroupChains_{complex,real,rat}`), commutativity and cyclic-permutation polynomial representations of `P_{(34)} 𝒳_3`, `P_{(24)} 𝒴_3`, `P_{(23)} 𝒵_3`, and the witness `remarkOpmWitnessA * remarkOpmWitnessB` proving non-closure of order-4 OPMs under multiplication (`not_mul_closed_isOrthogonalPermutative_complex`).
- [`RealRational.lean`](Papers/arxiv_2303_06467/RealRational.lean) — real radical OPM characterization (`isOrthogonalPermutative_real_iff`), trigonometric parametrization equalities (`opmFour{X,Y,Z}₁Trig_eq_opmFour{X,Y,Z}₁`), stereographic-pole counterexample on `ℚ` (`counterexample_cor_rational_opm_pole`), and repaired rational `↔` characterizations (`rat_curve_plus_iff`, `rat_curve_minus_iff`, `isOrthogonalPermutative_rat_iff`).
- [`HadamardDecomposition.lean`](Papers/arxiv_2303_06467/HadamardDecomposition.lean) — opening `1 ⊕ G_3` non-permutative example in `O_4 ∩ L`, marginal row/column-sum necessity and Hadamard block-diagonalization, 6-fold span decomposition, `LS + P` perturbation counterexample (`counterexample_thm_ls_add_perm_unrepaired`) and amended theorem (`isOrthogonalPermutative_add_smul_permMatrix_real`), and two-permutation orthogonality rigidity (`not_exists_orthogonal_two_perm_nontrivial`).
- [`ThreePermutations.lean`](Papers/arxiv_2303_06467/ThreePermutations.lean) — order-1/2/3 OPM and permutation-span bridges, three-permutation orthogonality classification (`eq_signed_perm_or_blockOneThree_of_three_perm_orthogonal_real`), and `(1, 3)` / `(2, 2)` block-direct-sum characterizations and sharpness counterexamples (`counterexample_remark_blockOneThree_permutative`, `counterexample_remark_blockTwoTwo_not_permMatrix`).
- [`PairTripleSubspaces.lean`](Papers/arxiv_2303_06467/PairTripleSubspaces.lean) — unitary/orthogonal support equivalence up to order 4 (with zero-row counterexample `counterexample_prop_stronglyQuadrangular_zero_row` and repaired equivalence `supportsUnitary_iff_isStronglyQuadrangular_of_le_four`), pairwise subspaces `L_i ⊕ L_j`, non-exceptional triples `L_1 ⊕ L_i ⊕ L_j` (with ordered-pair counterexample `counterexample_thm1_3L_ordered_pairs` and unordered-pair theorem `isOrthogonalPermutative_of_mem_sup_permSubspaceL_zero_real`), triples among `L_2, …, L_5`, and sharp `(1, 3)` block dichotomies and counterexamples (`counterexample_subspace_L2_L3_L4`) on `L_2 ⊕ L_3 ⊕ L_4` and `L_2 ⊕ L_3 ⊕ L_4 ⊕ L_5`.
- [`ExceptionalSubspace.lean`](Papers/arxiv_2303_06467/ExceptionalSubspace.lean) — classification of orthogonal matrices in `L_1 ⊕ L_3 ⊕ L_4` via `opmClassC₁` and `opmClassC₂` (`mem_permSubspaceL_zero_two_three_orthogonal_iff`, `thm_subspace_L1_L3_L4`, `exists_mem_permSubspaceL_zero_two_three_not_opm_not_block`, plus sign counterexample `counterexample_thm_exceptional_sign_C₂`), Section 3 summary theorems (`subspace_summary_triple_real`, `subspace_summary_all_real`), and Conclusion proof (`conclusionMatrixM_no_combinatorial_structure`).

### Shared Library Modules Used

- `PaperLib.LinearAlgebra.Matrix.Permutative.Basic`: `Matrix.IsPermutative`, `Matrix.IsOrthogonalPermutative`, `Matrix.IsHadamardOrthogonal`, `Matrix.IsPairwiseHadamardOrthogonal`, `Matrix.permSpan`.
- `PaperLib.LinearAlgebra.Matrix.Permutative.Grover`: `Matrix.groverMatrix` and row/column-sum invariants.
- `PaperLib.LinearAlgebra.Matrix.Permutative.Quadrangular`: `Matrix.IsZeroOnePattern`, `Matrix.nonzeroPattern`, `Matrix.HasNoZeroRowOrCol`, `Matrix.IsQuadrangular`, `Matrix.IsStronglyQuadrangular`.
- `PaperLib.LinearAlgebra.Matrix.Permutative.UnitarySupport`: `Matrix.SupportsUnitary`, `Matrix.SupportsRealOrthogonal`, and Severini–Szöllősi support characterizations up to order 4.
- `PaperLib.LinearAlgebra.Matrix.Permutative.CirculantThree`: order-3 OPM parametric families `Matrix.opmThreeFamilyX₁`/`YNeg₁`/`Z₁`/`WNeg₁`.
- `PaperLib.LinearAlgebra.Matrix.Permutative.OrderThree`: complete order-3 OPM classification (`Matrix.isOrthogonalPermutative_fin_three_iff`, `O_3(K) ∩ permSpan (Fin 3) K = OPM_3(K)`).
- `Mathlib` and `TauCeti`: `Matrix.orthogonalGroup`, `Matrix.unitaryGroup`, `Equiv.Perm.permMatrix`, `Matrix.hadamard`, `Matrix.rowCirculant`.

## Formalization Notes

Discrepancies documented against the compiled TeX of Amrita Mandal and Bibhas Adhikari, *"A characterization of orthogonal permutative matrices of order 4"* (`arXiv:2303.06467`, `main.tex`, DOI `10.1016/j.laa.2022.08.032`). Each discrepancy below is accompanied by a compiling formal counterexample under all standing paper assumptions and a formal repair in `Papers/arxiv-2303.06467/`.

### 1. Rational parametrization pole (Corollary 2.7, `main.tex` lines 530–532)

- **Compiled claim**: Corollary 2.7 asserts that under the notations of Corollary 2.6, `A ∈ 𝒳 ∪ 𝒴 ∪ 𝒵` is a rational orthogonal permutative matrix if and only if `x = (r^2 - 1) / (2(r^2 + 1))` and `z = ±1/2 ± r / (r^2 + 1)` with `r ∈ ℚ`.
- **Note**: In lines 526–527 of `main.tex`, the stereographic substitution `X + 2Y = r`, `X - 2Y = 1/r` requires `1 - 4x^2 ≠ 0`, whereas the endpoint `x = 1/2` (where `1 - 4x^2 = 0`) is reached only in the limit `r → ∞` and never attained for finite `r ∈ ℚ` (note that `x = -1/2` is attained at `r = 0`). Consequently, `(x, z) = (1/2, 1/2)` on `x^2 + z^2 - z = 0` (`s = +`) and `(x, z) = (1/2, -1/2)` on `x^2 + z^2 + z = 0` (`s = -`) produce valid rational orthogonal permutative matrices omitted by the literal `x = (r^2 - 1) / (2(r^2 + 1))` formula.
- **Counterexample & repair** ([`RealRational.lean`](Papers/arxiv_2303_06467/RealRational.lean)):
  - `counterexample_cor_rational_opm_pole` proves that `opmMatMMinus (1 / 2) (-(1 / 2))` is a genuine rational orthogonal permutative matrix in `opmFourX₂ ℚ ⊆ opmFourX ℚ` lying outside `corRationalLiteralSet`.
  - `rat_curve_plus_iff`, `rat_curve_minus_iff`, `rat_curve_plus_iff_pm`, `rat_curve_minus_iff_pm`, `isOrthogonalPermutative_mul_*_rat_iff`, `mem_opmFour{X,Y,Z}_rat_iff`, and `isOrthogonalPermutative_rat_iff` restore the missing stereographic poles `(1/2, 1/2)` and `(1/2, -1/2)` (equivalently adding a `±` sign on `(r^2 - 1)/(2(r^2 + 1))`) to yield sharp `↔` characterizations.

### 2. Missing orthogonality hypothesis for `A + cP` (Theorem 3.3, `main.tex` lines 617–620)

- **Compiled claim**: Theorem 3.3 writes that if `A` is a linear combination of pairwise Hadamard-orthogonal permutation matrices and `P` is a permutation matrix, then `A + cP` is an orthogonal permutative matrix for any scalar `c`.
- **Note**: The proof in `main.tex` uses that `B = A + cP` has unit-norm rows, i.e., assumes `A + cP ∈ O_4(ℝ)`. Without this hypothesis, `A + cP` need not be orthogonal.
- **Counterexample & repair** ([`HadamardDecomposition.lean`](Papers/arxiv_2303_06467/HadamardDecomposition.lean)):
  - `counterexample_thm_ls_add_perm_unrepaired` refutes the unguarded statement via `S = {1}`, `A = 1`, `c = 1`, `P = 1`, where `1 + 1 • 1 = 2 • 1 ∉ Matrix.orthogonalGroup (Fin 4) ℝ`.
  - `isOrthogonalPermutative_add_smul_permMatrix`, `isOrthogonalPermutative_add_smul_permMatrix_fin_four`, and `isOrthogonalPermutative_add_smul_permMatrix_real` add the orthogonality hypothesis `A + c • P ∈ Matrix.orthogonalGroup n R` and prove permutativity over any integral domain with `2 ≠ 0`.

### 3. Unitary and orthogonal support of `(0, 1)`-matrices (Proposition 3.6, `main.tex` line 742)

- **Compiled claim**: Proposition 3.6 states that an `n × n` `(0, 1)`-matrix `B` of order `n ≤ 4` supports a unitary matrix if and only if `B` is strongly quadrangular.
- **Note**: Strongly quadrangular `(0, 1)`-matrices may contain an entire zero row or zero column, which prevents any supported matrix from being unitary or orthogonal (since every row and column of a unitary matrix is nonzero). The Severini–Szöllősi characterization holds for `(0, 1)`-matrices with no zero row or zero column.
- **Counterexample & repair** ([`PairTripleSubspaces.lean`](Papers/arxiv_2303_06467/PairTripleSubspaces.lean), `PaperLib/LinearAlgebra/Matrix/Permutative/UnitarySupport.lean`):
  - `counterexample_prop_stronglyQuadrangular_zero_row` proves that `allOnesPlusZero 3` (`J_3 ⊕ [0]`) is strongly quadrangular of order `4` yet supports neither a unitary matrix nor a real orthogonal matrix.
  - `supportsUnitary_iff_isStronglyQuadrangular_of_le_four` adds `HasNoZeroRowOrCol B` and proves equivalence for both `SupportsUnitary B` and `SupportsRealOrthogonal B`.

### 4. Symmetry of excluded pairs in `L_1 ⊕ L_i ⊕ L_j` (Theorem 3.8, `main.tex` lines 774–776)

- **Compiled claim**: Theorem 3.8 writes that for `i, j ∈ {2, 3, 4, 5}` with `(i, j) ∉ {(2, 5), (3, 4)}`, any orthogonal matrix in `L_1 ⊕ L_i ⊕ L_j` is an orthogonal permutative matrix.
- **Note**: Because subspace addition `L_1 ⊕ L_i ⊕ L_j` is symmetric in `i` and `j`, the ordered-pair exclusion `(i, j) ∉ {(2, 5), (3, 4)}` leaves the reversed pairs `(i, j) = (5, 2)` (`L_1 ⊕ L_5 ⊕ L_2`) and `(i, j) = (4, 3)` (`L_1 ⊕ L_4 ⊕ L_3`), both of which equal `L_1 ⊕ L_2 ⊕ L_5` and `L_1 ⊕ L_3 ⊕ L_4` respectively and admit non-permutative orthogonal matrices.
- **Counterexample & repair** ([`PairTripleSubspaces.lean`](Papers/arxiv_2303_06467/PairTripleSubspaces.lean)):
  - `counterexample_thm1_3L_ordered_pairs` exhibits explicit rational/real orthogonal matrices in `L_1 ⊕ L_5 ⊕ L_2` and `L_1 ⊕ L_4 ⊕ L_3` that are not orthogonal permutative matrices, while `((4, 1) : Fin 5 × Fin 5)` and `(3, 2)` lie outside `{(1, 4), (2, 3)}`.
  - `isOrthogonalPermutative_of_mem_sup_permSubspaceL_zero` and `isOrthogonalPermutative_of_mem_sup_permSubspaceL_zero_real` exclude the unordered pairs `{i, j} ≠ {1, 4}` and `{i, j} ≠ {2, 3}` (0-indexed `{L_2, L_5}` and `{L_3, L_4}`).

### 5. Non-permutative orthogonal matrix in `L_2 ⊕ L_3 ⊕ L_4` and `L_2 ⊕ L_3 ⊕ L_4 ⊕ L_5` (Theorem 3.9 and Theorem 3.10, `main.tex` lines 800–820)

- **Compiled claim**: Theorem 3.9 asserts that every orthogonal matrix in `L_i ⊕ L_j ⊕ L_k` (`i, j, k ∈ {2, 3, 4, 5}`) is an orthogonal permutative matrix, and Theorem 3.10 (lines 812–820) asserts the same for every orthogonal matrix in `L_2 ⊕ L_3 ⊕ L_4 ⊕ L_5`.
- **Note**: In `L_2 ⊕ L_3 ⊕ L_4` (and hence in `L_2 ⊕ L_3 ⊕ L_4 ⊕ L_5`), the matrix `-(1/3) P_{(12)(34)} + (2/3) P_{(124)} + (2/3) P_{(123)}` (obtained when the `P_{(23)}` and `P_{(234)}` coefficients vanish rather than forcing `d = 0` or `e = 0`) is orthogonal yet not permutative; right-multiplying by `P_{(12)}` yields `(±1) ⊕ B` for an order-`3` OPM `B`. The rigidity claim `A ∈ 𝒪𝒫_4` holds unconditionally on the remaining three triples `{L_2, L_3, L_5}`, `{L_2, L_4, L_5}`, and `{L_3, L_4, L_5}` (corresponding to lines 877–878 of the Section 3 summary, which already notes the `(1, 3)` block direct-sum possibility on `L_2 ⊕ L_3 ⊕ L_4 ⊕ L_5`).
- **Counterexample & repair** ([`PairTripleSubspaces.lean`](Papers/arxiv_2303_06467/PairTripleSubspaces.lean), [`ExceptionalSubspace.lean`](Papers/arxiv_2303_06467/ExceptionalSubspace.lean)):
  - `counterexample_subspace_L2_L3_L4` (and `subspaceL234Counterexample_props`, `counterexample_subspace_L2_L3_L4_rat`) proves that `subspaceL234Counterexample ℝ = -(1/3) P_{(12)(34)} + (2/3) P_{(124)} + (2/3) P_{(123)}` belongs to `L_2 ⊕ L_3 ⊕ L_4 ⊆ L_2 ⊕ L_3 ⊕ L_4 ⊕ L_5` and `Matrix.orthogonalGroup (Fin 4) ℝ`, yet is not permutative.
  - `isOrthogonalPermutative_of_mem_sup₃_permSubspaceL` proves permutative rigidity for `{L_2, L_3, L_5}`, `{L_2, L_4, L_5}`, and `{L_3, L_4, L_5}`.
  - `isOrthogonalPermutative_or_blockOneThree_of_mem_sup_one_two_three` and `isOrthogonalPermutative_or_blockOneThree_of_mem_sup₄_permSubspaceL` prove the sharp dichotomy `A.IsOrthogonalPermutative ∨ A * P_{(12)} = blockOneThree s B` (`s = ±1`, `B` an order-`3` OPM) on `L_2 ⊕ L_3 ⊕ L_4` and `L_2 ⊕ L_3 ⊕ L_4 ⊕ L_5`, preserving `subspace_summary_triple_real` and `subspace_summary_all_real`.

### 6. Sign in the `𝒞_2` Hadamard conjugate (Theorem 3.11, `main.tex` line 849) and unguarded claims in Remark 3.12 (`main.tex` lines 885–886)

- **Compiled claims**:
  - In the proof of Theorem 3.11 (`main.tex` line 849), the source prints `H N H = [1, 0; 0, N_2]` for `N ∈ 𝒞_2`.
  - In Remark 3.12 (`main.tex` lines 885–886), the source writes without qualification that `(1, 3)` block direct sums `1 ⊕ B` (`B ∈ \overline{\mathcal{X}}_1 ∪ \overline{\mathcal{Z}}_1`) and `(-1) ⊕ C` (`C ∈ \overline{\mathcal{Y}}_{-1} ∪ \overline{\mathcal{W}}_{-1}`) are never permutative, and that `(2, 2)` direct sums of two `2 × 2` permutative matrices in `O_4(ℝ) ∩ L` satisfy `A ∈ 𝒫_4`.
- **Discrepancies**:
  - Every row and column of `N ∈ 𝒞_2` has sum `-1`, so the `(0, 0)` entry of `H N H` is `-1`, giving `H N H = (-1) ⊕ N_2` rather than `1 ⊕ N_2` (which matches the `±1` block already stated in the theorem itself).
  - When `B = I_3 ∈ \overline{\mathcal{X}}_1`, `1 ⊕ I_3 = I_4` is permutative (similarly `-I_3 ∈ \overline{\mathcal{Y}}_{-1}` gives `(-1) ⊕ (-I_3) = -I_4`); and when `U = V = -I_2`, `(-I_2) ⊕ (-I_2) = -I_4 ∈ O_4(ℝ) ∩ L` satisfies `-A ∈ 𝒫_4` rather than `A ∈ 𝒫_4`.
- **Counterexamples & repairs** ([`ExceptionalSubspace.lean`](Papers/arxiv_2303_06467/ExceptionalSubspace.lean), [`ThreePermutations.lean`](Papers/arxiv_2303_06467/ThreePermutations.lean)):
  - `counterexample_thm_exceptional_sign_C₂` and `hadamardFour_conj_ne_blockOneThree_one_of_mem_opmClassC₂` prove `hadamardFour ℝ * N * hadamardFour ℝ ≠ blockOneThree 1 N₂` for every `N ∈ opmClassC₂` and every `N₂`, while `hadamardFour_conj_of_mem_opmClassC₂` establishes `hadamardFour ℝ * N * hadamardFour ℝ = blockOneThree (-1) N₂`.
  - `counterexample_remark_blockOneThree_permutative` exhibits `1 ⊕ I_3 = I_4` with `isPermutative_blockOneThree_one_iff_mem_permMatrices` and `isPermutative_blockOneThree_neg_one_iff_neg_mem_permMatrices` giving the exact permutativity thresholds `D ∈ 𝒫_3` and `-D ∈ 𝒫_3`.
  - `counterexample_remark_blockTwoTwo_not_permMatrix` exhibits `-I_2 ⊕ (-I_2) = -I_4 ∉ 𝒫_4`, and `eq_signed_perm_of_blockTwoTwo_mem_permSpan_orthogonalGroup` proves the sharp disjunction `A ∈ permMatrices (Fin 4) R ∨ -A ∈ permMatrices (Fin 4) R`.

## Source & Attribution

- **Title**: *A characterization of orthogonal permutative matrices of order 4*
- **Author(s)**: Amrita Mandal, Bibhas Adhikari
- **Copyright**: Copyright © 2022 Amrita Mandal, Bibhas Adhikari (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.06467v1 (`arXiv:2303.06467v1`); DOI: https://doi.org/10.1016/j.laa.2022.08.032; Linear Algebra and its Applications 654, 102–124 (2022)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
