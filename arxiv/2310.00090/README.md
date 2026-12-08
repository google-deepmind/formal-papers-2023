# On the Counting of Involutory MDS Matrices (`arXiv:2310.00090v4`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of Susanta Samanta, *On the Counting of Involutory MDS Matrices* (`arXiv:2310.00090v4`).

## Formalization Notes

Source: Susanta Samanta, *On the Counting of Involutory MDS Matrices*, `arXiv:2310.00090v4` (DOI: `10.1007/s12095-024-00756-5`), `IMDS.tex`.

### 1. Nonsingularity of NMDS Hadamard Matrices (`Theorem 4`, Section 5)

- **Source statement (`arXiv:2310.00090v4`, Theorem 4)**:
  > An NMDS Hadamard matrix over $\mathbb{F}_{2^r}$ is always nonsingular.
- **Note**:
  The proof writes $\operatorname{adj}(M) = M^{n - 1} = M^{n - 2} M = c^{n - 2} M$ where $c = a_1 + \cdots + a_n$ and $n = 2^m$, concluding that every $(n - 1) \times (n - 1)$ minor has a factor of $c^{n - 2}$ and therefore vanishes when $c = 0$. That step requires $n - 2 > 0$, i.e., $n = 2^m \ge 4$ ($m \ge 2$). When $m = 1$ ($n = 2$), $c^{n - 2} = c^0 = 1$, and the $2 \times 2$ Hadamard matrix $\operatorname{Hada}(1, 1) = \begin{bmatrix} 1 & 1 \\ 1 & 1 \end{bmatrix}$ over $\mathbb{F}_{2^r}$ is singular yet Near-MDS (every $1 \times 2$ and $2 \times 1$ submatrix has rank $1$).
- **Lean counterexample & amended theorem**:
  - Counterexample (`Papers/arxiv_2310_00090/Errata.lean`): `Papers.arxiv_2310_00090.erratum_theorem5_hadamard_singular_n2_counterexample` exhibits `ffHadamard (![1, 1])` over `GaloisField 2 1` ($n = 2$), proving both `¬ IsUnit M` and `IsNMDSMatrix M`.
  - Amended statement (`Papers/arxiv_2310_00090/NearMDS.lean`): `Papers.arxiv_2310_00090.isUnit_of_ffHadamard_isNMDSMatrix` proves that every NMDS Finite Field Hadamard matrix of order $n = 2^m \ge 4$ ($m \ge 2$) over $\mathbb{F}_{2^r}$ is nonsingular.

### 2. Non-existence of Even-Order Type-II Circulant-Like NMDS Matrices (`Theorem 5`, Section 5)

- **Source statement (`arXiv:2310.00090v4`, Theorem 5)**:
  > Any $2n \times 2n$ Type-II circulant-like matrix over $\mathbb{F}_{2^r}$ can never be an NMDS matrix for even values of $n$.
- **Note**:
  Writing $n = 2d$, the proof forms a $(d + 2) \times (d + 1)$ submatrix from rows $R_{2d}, R_{2d+1}, \dots, R_{3d+1}$ of the $4d \times 4d$ matrix $M$. Selecting $d + 2$ distinct rows starting at index $2d$ requires $3d + 1 < 4d$, i.e., $d \ge 2$ ($n = 2d \ge 4$). When $n = 2$ ($d = 1$, giving a $4 \times 4$ matrix), no $(d + 2) \times (d + 1) = 3 \times 2$ submatrix exists inside the bottom $2 \times 4$ block, and for any $\alpha \in \mathbb{F}_{2^2} \setminus \{0, 1\}$, $M = \operatorname{TypeII}(\operatorname{Circ}(1, \alpha))$ is a $4 \times 4$ Type-II circulant-like NMDS matrix over $\mathbb{F}_{2^2}$.
- **Lean counterexample & amended theorem**:
  - Counterexample (`Papers/arxiv_2310_00090/Errata.lean`): `Papers.arxiv_2310_00090.erratum_theorem9_typeII_nmds_n2_counterexample` proves that over `GaloisField 2 2`, for $\alpha \notin \{0, 1\}$, `Matrix.rowCirculant (![1, α])` is nonsingular and `typeIICirculantLike (![1, α])` ($n = 2$, order $4$) satisfies `IsNMDSMatrix`.
  - Amended statement (`Papers/arxiv_2310_00090/NearMDS.lean`): `Papers.arxiv_2310_00090.not_isNMDSMatrix_typeIICirculantLike_of_even` proves that for every even $n = 2d \ge 4$ ($d \ge 2$) and every $n \times n$ Type-II circulant-like matrix over a field of characteristic $2$, `typeIICirculantLike a` is not an NMDS matrix.

### 3. Implicit Conventions in `Definition 6` and `Proposition 1`

- **Type-I circulant-like entries (`Definition 6` and `Proposition 5`, Section 5)**:
  Definition 6 states $a, a_i \notin \{0, 1\}$ as in the MDS literature, whereas Proposition 5 exhibits the two orthogonal $4 \times 4$ Type-I circulant-like NMDS matrices with $a = 0$ and $(a_1, a_2) \in \{(0, 1), (1, 0)\}$. Accordingly, `typeICirculantLike` in `Papers/arxiv_2310_00090/Defs.lean` permits arbitrary field entries without excluding $0$ or $1$, while Lemma 10 (`not_isInvolutory_typeICirculantLike`) retains the $a \notin \{0, 1\}$ hypothesis.
- **Distinct indices in `Proposition 1` (Section 3)**:
  Proposition 1 states $a_i \neq a_j$ for $i, j = 1, \ldots, n$, implicitly intending distinct indices $i \neq j$. In `Papers/arxiv_2310_00090/SubmatrixCharacterization.lean`, `ffHadamard_injective_of_isMDSMatrix` formalizes this as `Function.Injective a`.
- **Count of $2 \times 2$ MDS matrices (`Lemma 6`, Section 4)**:
  In `arXiv:2310.00090v4`, Lemma 6 already states the exact formula $(2^r - 1)^3(2^r - 2)$ (correcting a typographical slip $(2^r - 3)$ in `v1`), formalized directly in `card_mds2`. `Errata.lean` retains `erratum_lemma7_mds2_count_counterexample` verifying that over `GaloisField 2 2` ($r = 2$) the count is $54 \neq 27$.

## Source & Attribution

- **Title**: *On the Counting of Involutory MDS Matrices*
- **Author(s)**: Susanta Samanta
- **Copyright**: Copyright © 2023 Susanta Samanta (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.00090 (`arXiv:2310.00090v4`); DOI: https://doi.org/10.1007/s12095-024-00756-5; arXiv cs.CR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, structural characterizations, enumeration formulas, upper bounds, Near-MDS (NMDS) results, and numerical table values from Sections 2–5 of `IMDS.tex` (`arXiv:2310.00090v4`) and Figure 1 (`Count.png`), formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Section 2 (Definitions and Preliminaries)**: Systematic generator matrices `[I_n | M]` over `TauCeti.LinearCode` and `TauCeti.IsMDS`, MDS and Near-MDS matrices (`IsMDSMatrix`, `IsNMDS`, `IsNMDSMatrix`), involutory matrices (`IsInvolutory`), circulant matrices (`Matrix.rowCirculant`), recursive Finite Field Hadamard matrices (`ffHadamard`) with their XOR entry formula and characteristic-2 involution characterization, submatrix characterizations of MDS and NMDS codes/matrices (Theorem 1, Fact 1, Lemma 1), and invariance under nonsingular diagonal and permutation multiplications (Lemma 2, Corollary 1, Lemma 3).
- **Section 3 (Enumeration of 4 × 4 Hadamard MDS Matrices)**: Algebraic MDS conditions for `4 × 4` Finite Field Hadamard matrices (Lemma 4), exact count `(2^r - 1)(2^r - 2)(2^r - 4)(2^r - 7)` of `4 × 4` Hadamard MDS matrices over `𝔽_{2^r}` following Figure 1's case split on roots of `x^3 = 1` (Theorem 2), exact counts `(2^r - 2)(2^r - 4)(2^r - 7)` and `(2^r - 2)^2(2^r - 4)(2^r - 7)` of involutory and non-involutory `4 × 4` Hadamard MDS matrices (Theorem 3, Corollary 2), Table 1 numerical counts for `r = 3, ..., 8`, and entry distinctness in Hadamard MDS matrices (Proposition 1).
- **Section 4 (2n × 2n Involutory MDS Matrices)**: Block decomposition `M = D H D⁻¹` for `2n × 2n` involutory MDS matrices over fields of characteristic 2 (Lemma 5), exact count `(2^r - 1)^3(2^r - 2)` of `2 × 2` MDS matrices (Lemma 6), exact count `(2^r - 1)(2^r - 2)` of `2 × 2` involutory MDS matrices (Lemma 7), and upper bound `2^r(2^r - 1)^3(2^r - 2)^2(2^r - 3)(2^r - 4)` on `4 × 4` involutory MDS matrices (Proposition 2).
- **Section 5 (Some Results on Near-MDS Matrices)**: Nonsingularity of NMDS Hadamard matrices of order `2^m ≥ 4` (Theorem 4, repaired), characterization and counting of `4 × 4` Hadamard and involutory Hadamard NMDS matrices with one zero per row (`4(2^r - 1)(2^{2r} - 3·2^r + 3)` and `4(2^{2r} - 3·2^r + 3)`, Lemma 8, Proposition 3, Corollaries 3–4), `4 × 4` circulant NMDS matrices with one zero per row (`4(2^r - 1)^3`, Lemma 9, Proposition 4, Corollary 5, Remark 3), Type-I and Type-II circulant-like matrices (`typeICirculantLike`, `typeIICirculantLike`, Lemma 10), classification of the unique two `4 × 4` orthogonal Type-I circulant-like NMDS matrices (Proposition 5), and non-existence of even-order `2n × 2n` (`n = 2d ≥ 4`) Type-II circulant-like NMDS matrices (Theorem 5, repaired).

Note that Table 2 (comparing experimental counts of `4 × 4` Hadamard and circulant MDS matrices for `r = 3, ..., 8`) is an empirical experimental table explicitly contrasted in Section 3 with the lack of a closed-form formula for circulant MDS matrices.

## Module Structure

| Module | Paper Section | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2310_00090/` | Root export | Re-exports all modules in `Papers.arxiv_2310_00090` |
| `Papers/arxiv_2310_00090/Defs.lean` | Sections 2 & 5 (Defs 1–7) | `IsMDSMatrix`, `IsNMDS`, `IsNMDSMatrix`, `IsInvolutory`, `rowCirculant_mul`, `ffHadamard`, `ffHadamard_sq`, `ffHadamard_isInvolutory_iff`, `typeICirculantLike`, `typeIICirculantLike`, `isInvolutory_typeIICirculantLike` |
| `Papers/arxiv_2310_00090/SubmatrixCharacterization.lean` | Sections 2 & 3 | `isMDS_fromCols_one_iff_forall_submatrix_isUnit` (Thm 1), `isMDSMatrix_iff_forall_submatrix_isUnit` (Fact 1), `isNMDSMatrix_iff_forall_submatrix` (Lem 1), `isMDSMatrix_diagonal_mul_diagonal_iff` & `isNMDSMatrix_diagonal_mul_diagonal_iff` (Lem 2), `isInvolutory_mds_conj_diagonal_iff` & `isInvolutory_nmds_conj_diagonal_iff` (Cor 1), `isMDSMatrix_permMatrix_mul_permMatrix_iff` & `isNMDSMatrix_permMatrix_mul_permMatrix_iff` (Lem 3), `ffHadamard_injective_of_isMDSMatrix` (Prop 1) |
| `Papers/arxiv_2310_00090/HadamardMDS4.lean` | Section 3 & Figure 1 | `isMDSMatrix_ffHadamard4_iff` (Lem 4), `card_ffHadamard4_isMDSMatrix` (Thm 2), `card_ffHadamard4_isInvolutory_isMDSMatrix` (Thm 3), `card_ffHadamard4_not_isInvolutory_isMDSMatrix` (Cor 2), `table1_hadamard_counts_r3` .. `table1_hadamard_counts_r8` (Table 1) |
| `Papers/arxiv_2310_00090/InvolutoryMDS2n.lean` | Section 4 | `involutory_mds_block_form` (Lem 5), `card_mds2` (Lem 6), `card_involutory_mds2` (Lem 7), `card_involutory_mds4_le` (Prop 2) |
| `Papers/arxiv_2310_00090/NearMDS.lean` | Section 5 | `isUnit_of_ffHadamard_isNMDSMatrix` (Thm 4, repaired), `isNMDSMatrix_ffHadamard4_zero_first` (Lem 8), `isNMDSMatrix_ffHadamard4_one_zero` (Prop 3), `card_ffHadamard4_one_zero_isNMDSMatrix` (Cor 3), `card_ffHadamard4_one_zero_isInvolutory_isNMDSMatrix` (Cor 4), `isNMDSMatrix_rowCirculant4_zero_first` (Lem 9), `isNMDSMatrix_rowCirculant4_one_zero` (Prop 4), `card_rowCirculant4_one_zero_isNMDSMatrix` (Cor 5), `midori_skinny_nmds_witness` (Rem 3), `not_isInvolutory_typeICirculantLike` (Lem 10), `existsUnique_two_orthogonal_typeICirculantLike4_isNMDSMatrix` (Prop 5), `not_isNMDSMatrix_typeIICirculantLike_of_even` (Thm 5, repaired) |
| `Papers/arxiv_2310_00090/Errata.lean` | Sections 4 & 5 counterexamples | `erratum_lemma7_mds2_count_counterexample`, `erratum_theorem5_hadamard_singular_n2_counterexample`, `erratum_theorem9_typeII_nmds_n2_counterexample` |
