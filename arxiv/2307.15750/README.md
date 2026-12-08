# Biderivations of Complete Lie Algebras (`arXiv:2307.15750`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Alfonso Di Bartolo and Gianmarco La Rosa, *Biderivations of complete Lie
algebras* (`arXiv:2307.15750`).

## Scope

Every compiled definition, proposition, lemma, theorem, corollary, and example in
`Biderivations_of_complete_Lie_algebras.tex` is formalized under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no external axiomatized
results. In particular, Tang's theorem characterizing biderivations of finite-dimensional simple
Lie algebras over an algebraically closed field of characteristic zero (cited as Theorem 3.3 in
the source paper) is proved directly from Cartan subalgebras and root-space decompositions in the
reusable library module `PaperLib.Algebra.Lie.SimpleBiderivation`.

Three statement-level discrepancies in the source preprint (misprinted index in Proposition 2.3,
untransposed column-stack matrix in Proposition 2.4, and omitted `char(F) ≠ 2` hypothesis in
Corollary 4.3) are documented with formal counterexamples and proved adjusted formulations in
[Formalization Notes](#formalization-notes).

## Module Map

- [`Papers/arxiv_2307_15750/`](Papers/arxiv_2307_15750/): top-level umbrella module.
- [`Defs.lean`](Papers/arxiv_2307_15750/Defs.lean): Lie biderivation bridges, alternative derivation characterization,
  biderivation submodule `BiDer(L)`, basis coordinate bilinear forms, coordinate matrices,
  structure constants, symmetric/skew-symmetric parts, and two-step nilpotent characterization.
- [`Matricial.lean`](Papers/arxiv_2307_15750/Matricial.lean): injectivity of `F : BiDer(L) → M_n(R)^n`, structure-constant
  and row/column-stack derivation characterizations, Example 2.4.1 and counterexamples on `L_{2,2}`,
  transferred Lie algebra structure on `BiDer(L)`, and biderivations of two-step nilpotent Lie
  algebras.
- [`CompleteSemisimple.lean`](Papers/arxiv_2307_15750/CompleteSemisimple.lean): endomorphism-pair characterization for
  complete Lie algebras, scalar-multiple equality lemma, Tang's theorem, classification of
  biderivations of complex semisimple Lie algebras, matricial direct-sum decomposition
  `V = V⁺ ⊕ V⁻`, specialization `BiDer(L) ≃ V⁻ ≃ ℂᵗ` for complex semisimple Lie algebras, and a
  concrete witness on `sl₂(ℂ) × sl₂(ℂ)`.
- [`Symmetry.lean`](Papers/arxiv_2307_15750/Symmetry.lean): matricial symmetry characterizations, Proposition 4.1,
  Corollaries 4.2 and 4.3, completeness of `L_{2,2}` over any field, and the characteristic-`2`
  counterexample on `L_{2,2}(𝔽₂)`.
- `PaperLib.Algebra.Lie.SimpleBiderivation`: completeness of finite-dimensional Killing and
  semisimple Lie algebras, commuting and skew-commuting linear maps, vanishing of skew-commuting
  maps on Killing Lie algebras, scalar rigidity of commuting maps on simple Lie algebras, and
  Tang's theorem over any algebraically closed field of characteristic zero.

## Correspondence with the Source Paper

| Source item | Lean declaration(s) |
|:--- |:--- |
| Definition 1.1 (Lie biderivation) | `LieAlgebra.IsBiderivation`, `Papers.arxiv_2307_15750.isBiderivation_iff_cond1_cond2` |
| Definition 1.2 (alternative definition) | `Papers.arxiv_2307_15750.IsBiderivationAlt`, `Papers.arxiv_2307_15750.isBiderivation_iff_alt` |
| Proposition 2.1 (`BiDer(L)` is a subspace) | `Papers.arxiv_2307_15750.biderivationSubmodule` |
| Proposition 2.2 (`F` is a monomorphism) | `Papers.arxiv_2307_15750.biderMatrixMap`, `Papers.arxiv_2307_15750.biderMatrixMap_injective` |
| Proposition 2.3 (structure constants; see `## Formalization Notes`) | `Papers.arxiv_2307_15750.isBiderivation_iff_structureConst`, `Papers.arxiv_2307_15750.prop_2_3_literal_counterexample` |
| Proposition 2.4 (derivation matrices; see `## Formalization Notes`) | `Papers.arxiv_2307_15750.isBiderivation_iff_row_col_derivations`, `Papers.arxiv_2307_15750.prop_2_4_literal_counterexample` |
| Example 2.4.1 (non-image pair on `L_{2,2}`) | `Papers.arxiv_2307_15750.L22`, `Papers.arxiv_2307_15750.example_2_4_1_not_mem_range` |
| Proposition 2.5 (transferred Lie bracket on `BiDer(L)`) | `Papers.arxiv_2307_15750.biderLieRing`, `Papers.arxiv_2307_15750.biderLieAlgebra`, `Papers.arxiv_2307_15750.biderBracket`, `Papers.arxiv_2307_15750.biderMatrixMap_biderBracket` |
| Proposition 2.6 (two-step nilpotent invariance) | `Papers.arxiv_2307_15750.prop_2_6_two_step_nilpotent` |
| Corollary 2.7 (vanishing on `L' × L'`) | `Papers.arxiv_2307_15750.cor_2_7_two_step_nilpotent_zero` |
| Proposition 3.1 (endomorphism pairs on complete `L`) | `Papers.arxiv_2307_15750.prop_3_1_complete_biderivation_iff` |
| Lemma 3.2 (scalar `φ` implies `φ = ψ`) | `Papers.arxiv_2307_15750.lem_3_2_complete_scalar_eq` |
| Theorem 3.3 (Tang 2018, complex simple `L`) | `LieAlgebra.IsSimple.isBiderivation_iff_exists_innerBiderivation`, `Papers.arxiv_2307_15750.thm_3_3_tang` |
| Theorem 3.4 (complex semisimple `L`) | `Papers.arxiv_2307_15750.thm_3_4_semisimple_biderivations`, `Papers.arxiv_2307_15750.exists_internalDirectSum_isSimple_of_isSemisimple` |
| Theorem 3.5 (`V = V⁺ ⊕ V⁻` for complete `L`) | `Papers.arxiv_2307_15750.biderEquivMatrixSpace`, `Papers.arxiv_2307_15750.thm_3_5_matrix_space_decomp` |
| Proposition 3.6 (`BiDer(L) ≃ V⁻ ≃ ℂᵗ`) | `Papers.arxiv_2307_15750.prop_3_6_matrix_space_eq_minus`, `Papers.arxiv_2307_15750.prop_3_6_matrix_space_plus_eq_bot`, `Papers.arxiv_2307_15750.semisimpleBiderEquivMatrixMinus`, `Papers.arxiv_2307_15750.semisimpleBiderEquivPi`, `Papers.arxiv_2307_15750.semisimpleMatrixMinusEquivPi` |
| Proposition 4.1 (`φ = -ψ` / `φ = ψ` for symmetric / skew-symmetric `B`) | `Papers.arxiv_2307_15750.prop_4_1_symmetric_end_eq_neg`, `Papers.arxiv_2307_15750.prop_4_1_skewSymmetric_end_eq` |
| Corollary 4.2 (symmetric biderivations ↔ skew-commuting `φ`) | `Papers.arxiv_2307_15750.cor_4_2_symmetric_biderivation_iff` |
| Corollary 4.3 (skew-symmetric biderivations ↔ commuting `φ`; see `## Formalization Notes`) | `Papers.arxiv_2307_15750.cor_4_3_skewSymmetric_biderivation_iff`, `Papers.arxiv_2307_15750.cor_4_3_alternating_biderivation_iff`, `Papers.arxiv_2307_15750.cor_4_3_char_two_counterexample` |

## Formalization Notes

Source: Alfonso Di Bartolo and Gianmarco La Rosa, *Biderivations of complete Lie algebras*
(`arXiv:2307.15750`, compiled source
`Biderivations_of_complete_Lie_algebras.tex`).

All counterexamples and amended statements below are formalized under standard Lean axioms in
`Papers/arxiv_2307_15750/`.

### 1. Proposition 2.3 (`Biderivations_of_complete_Lie_algebras.tex:205-211`)

- **Source statement**: In line 208, the second structure-constant identity is printed as
  $$\sum_{t=1}^{n} c_{ij}^t b_{tk}^r = \sum_{t=1}^{n}\left(c_{tj}^r b_{ik}^t + c_{jt}^r b_{jk}^t\right),$$
  with `c_{jt}^r` in the second term on the right-hand side instead of `c_{it}^r`. The paper's own
  proof at line 221 derives `c_{it}^r b_{jk}^t`.
- **Counterexample**: `Papers.arxiv_2307_15750.prop_2_3_literal_counterexample`
  (`Papers/arxiv_2307_15750/Matricial.lean`) shows that over any field `F`, the inner biderivation
  `B(x, y) = [x, y]` on the two-dimensional non-abelian Lie algebra `L_{2,2}` (`[e₁, e₂] = e₁`)
  violates the printed equation at `(i, j, k, r) = (1, 0, 1, 0)` (0-indexed).
- **Formalization**: `Papers.arxiv_2307_15750.isBiderivation_iff_structureConst` replaces `c_{jt}^r` by
  `c_{it}^r`, matching line 221 of the proof, and proves the equivalence.

### 2. Proposition 2.4 (`Biderivations_of_complete_Lie_algebras.tex:228-246`)

- **Source statement**: In lines 239–241, the second matrix associated to the right-argument
  derivation `δ_{e_i} = B(-, e_i)` is displayed untransposed as
  $$\begin{pmatrix} (B_1)_i & (B_2)_i & \cdots & (B_n)_i \end{pmatrix},$$
  whose columns are the `i`-th columns of `B_1, …, B_n`. However, as shown in the paper's own proof
  at line 261, the `r`-th *row* of the matrix of `δ_{e_i}` is the transpose of `(B_r)_i`, i.e., the
  matrix of `δ_{e_i}` is the transpose of the displayed matrix.
- **Counterexample**: `Papers.arxiv_2307_15750.prop_2_4_literal_counterexample`
  (`Papers/arxiv_2307_15750/Matricial.lean`) shows that over any field `F`, for the inner
  biderivation `B(x, y) = [x, y]` on `L_{2,2}`, the untransposed column-stack matrix at `i = 0`
  does not represent any Lie derivation of `L_{2,2}`.
- **Formalization**: `Papers.arxiv_2307_15750.isBiderivation_iff_row_col_derivations` replaces the second
  matrix by its transpose `(colStackMatrix b B i)ᵀ`, matching line 261 of the proof, and proves the
  equivalence.

### 3. Corollary 4.3 (`Biderivations_of_complete_Lie_algebras.tex:491-494`)

- **Source statement**: Lines 491–494 state for a complete Lie algebra `L` (over a field `F`,
  without explicitly repeating the `char(F) ≠ 2` hypothesis noted in the preceding paragraph at
  line 484) that `B` is a skew-symmetric biderivation (`B(x, y) = -B(y, x)`) if and only if there
  exists a unique commuting linear map `φ ∈ End(L)` (`[x, φ(x)] = 0`) such that
  `B(x, y) = [φ(x), y]`.
- **Counterexample**: `Papers.arxiv_2307_15750.cor_4_3_char_two_counterexample`
  (`Papers/arxiv_2307_15750/Symmetry.lean`) shows that over `𝔽₂ = ZMod 2`, the Lie algebra
  `L_{2,2}` is complete (`Papers.arxiv_2307_15750.isComplete_l22`), and the bilinear map
  `B(x, y) = [φ₀(x), y]` with `φ₀(x₁, x₂) = (0, x₁)` is a skew-symmetric biderivation, yet no
  commuting linear map represents `B` (since `φ₀` is unique by completeness and
  `[e₁, φ₀(e₁)] = e₁ ≠ 0`).
- **Formalization**: `Papers.arxiv_2307_15750.cor_4_3_skewSymmetric_biderivation_iff` makes the
  characteristic hypothesis `(2 : F) ≠ 0` explicit, and
  `Papers.arxiv_2307_15750.cor_4_3_alternating_biderivation_iff` establishes the
  characteristic-free equivalence for alternating biderivations (`B(x, x) = 0`).

## Source & Attribution

- **Title**: *Biderivations of complete Lie algebras*
- **Author(s)**: Alfonso Di Bartolo, Gianmarco La Rosa
- **Copyright**: Copyright © 2023 Alfonso Di Bartolo, Gianmarco La Rosa (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.15750 (`arXiv:2307.15750v1`); DOI: https://doi.org/10.1142/s0219498825500161; Journal of Algebra and Its Applications (Rank #238)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
