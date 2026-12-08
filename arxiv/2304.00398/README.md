# Monomial Codes Under a Linear-Algebra Point of View

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2304.00398v1` (*Monomial codes under linear algebra point of
view*) inside `namespace Papers.arxiv_2304_00398`, verified strictly under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All items below refer strictly to `Manuscript.tex`
(`arXiv:2304.00398v1`, El Mahdi Mouloua, Mustapha Najmeddine, Maria Isabel Garcia-Planas, and
Hassan Ouazzou, *Monomial codes under linear algebra point of view*). Every counterexample in
`Papers/arxiv_2304_00398/Errata.lean` satisfies the paper's standing assumptions (`gcd(q, n) = 1`
and nonzero diagonal weights `a_i ≠ 0`) and is proved under standard Lean axioms.

### 1. Proposition 1 item 3: printed similarity matrix `S` (`Manuscript.tex:188-196`)

- **Source statement**: Proposition 1 asserts that a simple monomial matrix `A` with nonzero
  entries `a_0, …, a_{n-1}` is similar to the companion matrix `A_a` (`a = ∏_{i=0}^{n-1} a_i`),
  displaying the conjugation matrix `S` with `(0, n - 1)` entry `∏_{i=0}^{n-1} a_i`, subdiagonal
  entries `a_1`, `a_1 a_2`, ..., and `(n - 1, n - 2)` entry `∏_{i=0}^{n-2} a_i`.
- **Note**: The displayed matrix mixes 1-based prefix products (`a_1`, `a_1 a_2`) with
  0-based products (`∏_{i=0}^{n-2} a_i`), so neither `A * S = S * A_a` nor `S⁻¹ * A * S = A_a`
  holds in general.
- **Counterexamples**: `erratum1_prop1_n3` (`n = 3`, `F = ZMod 5`, `a = (2, 3, 4)`) and
  `erratum1_prop1_n4` (`n = 4`, `F = ZMod 5`, `a = (2, 3, 4, 2)`) in `Errata.lean`.
- **Amended formalization**: `MonomialMatrices.lean` verifies similarity `A ~ A_a` using both the
  diagonal intertwiner `similarityDiagMatrix a = diag(1, a_0, a_0 a_1, …, ∏_{i < n-1} a_i)`
  (`simpleMonomialMatrix_mul_similarityDiagMatrix`,
  `exists_conj_simpleMonomialMatrix_eq_companionSimpleMonomial`) and the corrected 0-based shifted
  matrix `similarityShiftMatrix a = similarityDiagMatrix a * A_a`
  (`simpleMonomialMatrix_mul_similarityShiftMatrix`).

### 2. Section 2 Example 1: weights and basis vectors (`Manuscript.tex:454-476`)

- **Source statement**: Example 1 specifies `n = 4`, `q = 5`, and `a = (1, 1, 1, 3)`, displays a
  `4 × 4` simple monomial matrix `A` with `P_A(t) = t^4 + 4 = (t+1)(t+2)(t+3)(t+4)`, and sets
  `C = ker(A + I) ⊕ ker(A + 2I) = ⟨(1, 2, 2, 4)⟩ ⊕ ⟨(1, 1, 3, 3)⟩ = ker(A^2 + 3A + 2I)` while
  writing `= ⟨(1, 3, 2, 1), (0, 4, 1, 1)⟩` on the last line.
- **Note**:
  1. The displayed matrix `A` (`example1Matrix`) has weights `(3, 4, 3, 1)` (whose product is
     `1 mod 5`, matching `charpoly = t^4 - 1 = t^4 + 4`), whereas `a = (1, 1, 1, 3)` produces a
     different matrix with characteristic polynomial `t^4 - 3 ≠ t^4 - 1`.
  2. For the displayed matrix `A`, neither `(1, 3, 2, 1)` nor `(0, 4, 1, 1)` lies in
     `ker(A^2 + 3A + 2I)`.
- **Counterexample**: `erratum2_example1` in `Errata.lean`.
- **Amended formalization**: `example1_charpoly` and `example1_code_eq` in `MonomialCodes.lean`
  verify `example1Matrix.charpoly = (X + 1)(X + 2)(X + 3)(X + 4)` and
  `ker(A^2 + 3A + 2I) = ker(A + I) ⊔ ker(A + 2I) = span {(1, 2, 2, 4), (1, 1, 3, 3)}` of dimension
  `2`.

### 3. Section 4 Proposition `PP.1` item 2: minimal polynomial of `σ` (`Manuscript.tex:611, 622-623`)

- **Source statement**: For a permutation `σ = σ_1 … σ_r` factored into disjoint `n_i`-cycles,
  Proposition `PP.1` item 2 states `m_σ(x) = x^{lcm(n_1, …, n_r)} - 1`, arguing via
  `lcm_{1 ≤ i ≤ r} (x^{n_i} - 1) = x^{lcm(n_1, …, n_r)} - 1`.
- **Note**: Over any field, `lcm_i (x^{n_i} - 1)` is generally a strict divisor of
  `x^{lcm(n_1, …, n_r)} - 1` whenever more than one cycle shares the factor `x - 1` (or higher
  common cyclotomic factors). For instance, `σ = (0 1)(2 3 4) ∈ S_5` over `ZMod 7` (`gcd(7, 5) = 1`)
  has `lcm(2, 3) = 6`, whereas `permMinpoly (ZMod 7) σ = lcm(x^2 - 1, x^3 - 1) = x^4 + x^3 - x - 1`
  has degree `4 < 6`.
- **Counterexample**: `erratum3_permMinpoly` in `Errata.lean`.
- **Amended formalization**: `OrbitDecomposition.lean` establishes the exact minimal polynomial as
  `permMinpoly_eq_lcm` (`permMinpoly F σ = Finset.univ.lcm fun o ↦ X ^ orbitLen σ o - 1`) and
  records `permMinpoly_dvd_iff` and `permMinpoly_dvd_X_pow_lcm_sub_one`.

### 4. Section 4 Theorem `TT.2`: cycle-block decomposition (`Manuscript.tex:628-637`)

- **Source statement**: Theorem `TT.2` asserts that for any monomial code `C ⊆ F_q^n` (with
  permutation `σ = σ_1 … σ_r` of disjoint `n_i`-cycles), `C` decomposes as a direct sum
  `C = C_1 ⊕ … ⊕ C_r` of monomial subcodes supported on the cycle orbits, deducing
  `F_q^n = ⨁ ker(m_i(σ))` in its proof.
- **Note**: Both the proof step `F_q^n = ⨁ ker(m_i(σ))` and the theorem statement fail when
  cycle-block characteristic polynomials are not pairwise coprime:
  1. For `σ = (0 1)(2 3 4) ∈ S_5` over `ZMod 7`, the all-ones vector `(1, 1, 1, 1, 1)` belongs to
     both `ker(A^2 - I)` and `ker(A^3 - I)`, so the cycle-order kernels are not independent.
  2. For the `6 × 6` generalized monomial matrix `A` from Section 4 Example 2 over `ZMod 5`
     (`gcd(5, 6) = 1`), both `3`-cycle blocks have characteristic polynomial `x^3 - 1`. The
     `1`-dimensional `A`-invariant code `C = span {(1, 2, 1, 1, 2, 1)}` has trivial intersection
     with every orbit coordinate subspace `orbitSubspace err4Perm o`, so
     `⨆ o, (C ⊓ orbitSubspace err4Perm o) = ⊥ ≠ C`.
- **Counterexamples**: `erratum4_decomposition` and `erratum4_perm_kernels` in `Errata.lean`.
- **Amended formalization**: `monomialCodeFor_biSup_orbitSubspace_eq` in
  `OrbitDecomposition.lean` proves the orbit direct-sum decomposition
  `C = ⨆ o, (C ⊓ orbitSubspace σ o)` under the hypothesis that the orbit characteristic
  polynomials `orbitCharpoly σ b o` are pairwise coprime.

## Source & Attribution

- **Title**: *Monomial codes under linear algebra point of view*
- **Author(s)**: El Mahdi Mouloua, Mustapha Najmeddine, Maria Isabel Garcia-Planas, Hassan Ouazzou
- **Copyright**: Copyright © 2023 El Mahdi Mouloua, Mustapha Najmeddine, Maria Isabel Garcia-Planas, Hassan Ouazzou (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.00398 (`arXiv:2304.00398v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification

- **Source version**: `arXiv:2304.00398v1` (`Manuscript.tex`).
- **Axioms**: Standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`); no external
  axioms or custom hypotheses are used.
- **Formalization notes & repairs**: Four statement/display discrepancies in `arXiv:2304.00398v1` (Proposition 1
  item 3 similarity matrix, Section 2 Example 1 weights/basis, Section 4 Proposition `PP.1` item 2
  minimal polynomial formula, and Section 4 Theorem `TT.2` pairwise-coprimality hypothesis) are
  refuted by explicit finite-field counterexamples in `Papers/arxiv_2304_00398/Errata.lean`,
  documented in `## Formalization Notes`, and proved in amended form in
  `MonomialMatrices.lean`, `MonomialCodes.lean`, and `OrbitDecomposition.lean`.

## Module Map

| Module | Paper Coverage | Main Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2304_00398/` | Umbrella export | Public re-export of all 7 modules |
| `MonomialMatrices.lean` | Section 2 (Def 1, Remark, Lemma 2, Eq. (1), Prop 1, charpoly, Prop 3) | `permMat`, `IsMonomialMatrix`, `monomialMatrixSubgroup`, `simpleMonomialMatrix`, `companionSimpleMonomial`, `similarityDiagMatrix`, `similarityShiftMatrix`, `signedMatrixCharpoly`, `eigenvectorVec`, `isCyclicVector_simpleMonomialLin_zero`, `minpoly_simpleMonomialLin` |
| `MonomialCodes.lean` | Section 1 shifts; Section 2 (Def 2, Prop 2, Prop 4, Thm 1, Prop 5, Thm 2, repaired Ex 1) | `IsMonomialCode`, `isMonomialCode_one_iff_isCyclicCode`, `isMonomialCode_update_last_iff_isConstacyclicCode`, `isMonomialCode_iff_mem_invtSubmodule`, `minimalInvariantSubspace`, `monomialIrreducibleFactors_spec`, `codeAnnihilatorPoly`, `isMonomialCode_biSup_codeIrreducibleFactors`, `monomialCode_eq_ker_aeval`, `rank_aeval_monomialCode_poly`, `example1_charpoly`, `example1_code_eq` |
| `CharacteristicSubspaces.lean` | Section 3 (Defs, Remark, Centralizer Prop, Cors 1–2, Eigenspace/Kernel Prop, Thm 3) | `IsCharacteristicSubspace`, `IsHyperinvariantSubspace`, `mem_invtSubmodule_map_of_commute`, `map_inv_mem_invtSubmodule_conj_iff`, `mem_centralizer_companionSimpleMonomial_iff`, `companionCentralizerSum_apply`, `mem_centralizer_conj_iff`, `isHyperinvariantSubspace_krylovSubmodule_simpleMonomialLin`, `isMonomialCode_iff_isCharacteristicSubspace`, `isMonomialCode_iff_isHyperinvariantSubspace` |
| `CycleBlocks.lean` | Section 4 (Disjoint simple monomial block decomposition & charpoly multiplicativity) | `CycleOrbit`, `orbitOf`, `orbitFinset`, `orbitLen`, `orbitEquiv`, `reindex_permMat_mul_diagonal_eq_blockDiagonal'`, `orbitBlockFactor`, `prod_orbitBlockFactor_eq`, `charpoly_permMat_mul_diagonal`, `signedMatrixCharpoly_permMat_mul_diagonal` |
| `GeneralizedMonomial.lean` | Section 4 (Def `GMC`, Ex 2, block-diagonal centralizers & cross-block vanishing) | `IsMatrixMonomialCode`, `IsGeneralizedMonomialCode`, `eq_bot_or_eq_top_of_forall_isMonomialMatrix_invtSubmodule`, `example2_spec`, `mem_centralizer_blockDiagonal'_iff`, `mul_eq_mul_eq_zero_of_isCoprime_charpoly`, `mul_eq_mul_eq_zero_of_simpleMonomialMatrix`, `mem_centralizer_blockDiagonal'_iff_of_pairwise_isCoprime_charpoly` |
| `OrbitDecomposition.lean` | Section 4 (Def of `m_σ`, Prop `PP.1`, repaired Thm `TT.2`) | `permMinpoly`, `permMinpoly_of_isCycle`, `permMinpoly_dvd_iff`, `permMinpoly_eq_lcm`, `permMinpoly_dvd_X_pow_lcm_sub_one`, `orbitSubspace`, `orbitLift`, `orbitCodeSlice`, `orbitCharpoly`, `ker_aeval_orbitCharpoly_eq_orbitSubspace`, `monomialCodeFor_biSup_orbitSubspace_eq` |
| `Errata.lean` | Finite-field counterexamples to `arXiv:2304.00398v1` formalization notes | `erratum1_prop1_n3`, `erratum1_prop1_n4`, `erratum2_example1`, `erratum3_permMinpoly`, `erratum4_decomposition`, `erratum4_perm_kernels` |
