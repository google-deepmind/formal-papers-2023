# Canonical Forms for Pairs of Commuting Nilpotent $4 \times 4$ Matrices under Simultaneous Similarity (`arXiv:2303.15862v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Jiuzhao Hua, *Canonical forms for pairs of commuting nilpotent $4 \times 4$ matrices under simultaneous similarity* (`arXiv:2303.15862v1`).

## Source & Attribution

- **Title**: *Canonical forms for pairs of commuting nilpotent $4 \times 4$ matrices under simultaneous similarity*
- **Author**: Jiuzhao Hua
- **Copyright**: Copyright © 2023 Jiuzhao Hua (retained under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2303.15862 — formalized version: `arXiv:2303.15862v1` (`main.tex`, dated 2023-03-28)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Pursuant to Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode), the original work is provided "as-is" and "as-available", without representations or warranties of any kind.
- **Modifications / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv_2303_15862/` (and `Papers/arxiv_2303_15862/`) together with `README.md` constitute an AI-generated formal mathematical adaptation and translation of the preprint into Lean 4. No endorsement by, or affiliation with, the original author is implied.

## Scope & Carriers

- **Mathematical scope**: Complete, unconditional formalization of the entire compiled paper (`main.tex`, Sections 1 and 2, including all five Jordan-type cases, all nine canonical form families `(1.1)`–`(5.1)`, all indecomposability proofs left as exercises to the reader, global uniqueness of canonical representatives, and the concluding affine cell decomposition of indecomposable orbits).
- **Carriers**: Modeled directly on `Matrix (Fin n) (Fin n) F`, `Matrix (Fin 4) (Fin 4) F`, `Matrix.GeneralLinearGroup (Fin n) F`, and `Submodule F (Fin n → F)` from `Mathlib`, using Jordan-chain conjugacy infrastructure from `TauCeti` (`TauCeti.LinearAlgebra.End.JordanChain` and `TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Conjugation`).
- **Formalization notes**: Theorem 2.1 holds verbatim as stated; three minor typographical slips in intermediate proof displays are documented with counterexamples and repaired lemmas in `## Formalization Notes` below.

## Section-to-Module Mapping

- **Package modules**: [`Papers/arxiv_2303_15862/`](Papers/arxiv_2303_15862/)
- [`Defs.lean`](Papers/arxiv_2303_15862/Defs.lean) — **Section 1 definitions & orbit reduction** (`main.tex` lines 33–76):
  - Simultaneous similarity `Papers.arxiv_2303_15862.IsSimSimilarPair` and setoid `Papers.arxiv_2303_15862.simSimilarPairSetoid`.
  - Block-diagonal decomposability `Papers.arxiv_2303_15862.IsDecomposablePair` and indecomposability `Papers.arxiv_2303_15862.IsIndecomposablePair`.
  - Commuting nilpotent pairs `Papers.arxiv_2303_15862.IsCommNilpotentPair`, centralizer subgroup `Papers.arxiv_2303_15862.matrixStab` in $\mathrm{GL}(n, R)$, nilpotent commutator `Papers.arxiv_2303_15862.nilC`, conjugation `MulAction (matrixStab A)ᵐᵒᵖ (nilC A)`, and orbit-reduction equivalence `Papers.arxiv_2303_15862.isSimSimilarPair_same_fst_iff`.
- [`Decomposability.lean`](Papers/arxiv_2303_15862/Decomposability.lean) — **Section 1 invariant-subspace decomposability criteria** (`main.tex` lines 35–52):
  - Complementary common invariant-subspace equivalence `Papers.arxiv_2303_15862.isDecomposablePair_iff_exists_isCompl_invariant`, index-set partition criterion `Papers.arxiv_2303_15862.isDecomposablePair_of_finset_partition`, $3 + 1$ invariant splitting `Papers.arxiv_2303_15862.exists_compl_three_one_of_isDecomposablePair_of_sq_ne_zero`, and common kernel-vector lemma `Papers.arxiv_2303_15862.exists_common_ker_of_isDecomposablePair`.
- [`CanonicalForms.lean`](Papers/arxiv_2303_15862/CanonicalForms.lean) — **Section 2 canonical matrices & affine cells** (`main.tex` lines 79–332, 1572–1573):
  - The five $4 \times 4$ nilpotent Jordan representatives (`Papers.arxiv_2303_15862.jordanFourOne`–`Papers.arxiv_2303_15862.jordanFourFive`), the nine canonical pair families (`Papers.arxiv_2303_15862.canonicalPair11`–`Papers.arxiv_2303_15862.canonicalPair51`), `Papers.arxiv_2303_15862.canonicalForms4`, parameter type `Papers.arxiv_2303_15862.CanonicalParam4`, injectivity `Papers.arxiv_2303_15862.toCanonicalPair4_injective`, and cell equivalence `Papers.arxiv_2303_15862.canonicalParam4EquivCells`.
- [`JordanNormalForm.lean`](Papers/arxiv_2303_15862/JordanNormalForm.lean) — **Section 2 Jordan normal form reductions** (`main.tex` lines 288–332, 662, 847, 1020, 1558):
  - Nilpotent $2 \times 2$ Jordan normal form over an arbitrary field (`Papers.arxiv_2303_15862.exists_conj_fin_two_of_sq_eq_zero`) and $\mathrm{GL}(2, F)$ row/column reduction lemmas.
  - General $2 \times 2$ Jordan normal form over an algebraically closed field (`Papers.arxiv_2303_15862.exists_conj_fin_two_isAlgClosed`) and Jordan-block scalar uniqueness (`Papers.arxiv_2303_15862.eq_of_conj_smul_one_add_single_fin_two`).
  - Nilpotent $4 \times 4$ Jordan normal form (`Papers.arxiv_2303_15862.exists_conj_fin_four_of_pow_four_eq_zero`) and kernel-dimension conjugation invariants (`Papers.arxiv_2303_15862.finrank_ker_toLin'_pair_conj`).
- [`CasesOneTwoFive.lean`](Papers/arxiv_2303_15862/CasesOneTwoFive.lean) — **Section 2, Cases 1, 2, and 5** (`main.tex` lines 334–499, 1545–1570):
  - Explicit $\mathrm{Stab}(A)$ and $\mathrm{NilC}(A)$ characterizations, orbit reductions, indecomposability proofs, and parameter uniqueness for forms `(1.1)`, `(2.1)`, `(2.2)`, and `(5.1)`.
- [`CaseThree.lean`](Papers/arxiv_2303_15862/CaseThree.lean) — **Section 2, Case 3** (`main.tex` lines 500–896):
  - Permutation conjugation $A' = T^{-1} A T$, $2 \times 2$ block upper-triangular descriptions of $\mathrm{Stab}(A')$ and $\mathrm{NilC}(A')$, reductions to `(3.1)` and `(3.2)` over an algebraically closed field, indecomposability proofs, and uniqueness.
- [`CaseFourStab.lean`](Papers/arxiv_2303_15862/CaseFourStab.lean) & [`CaseFour.lean`](Papers/arxiv_2303_15862/CaseFour.lean) — **Section 2, Case 4** (`main.tex` lines 897–1544):
  - Explicit descriptions of $\mathrm{Stab}(A)$ and $\mathrm{NilC}(A)$ for the rank-$1$ nilpotent Jordan matrix, reductions of both $M = J_2$ and $M = 0$ branches to `(4.1)`, `(4.2)`, and `(4.3)` (with elimination of all decomposable subbranches), indecomposability proofs, and uniqueness.
- [`Classification.lean`](Papers/arxiv_2303_15862/Classification.lean) — **Section 2, Main Theorem 2.1 & Affine Cell Decomposition** (`main.tex` lines 79–285, 1572–1573):
  - Main existence-and-uniqueness theorems `Papers.arxiv_2303_15862.existsUnique_canonicalForms4`, `Papers.arxiv_2303_15862.existsUnique_canonicalForms4_of_isNilpotent`, and `Papers.arxiv_2303_15862.existsUnique_canonicalParam4`.
  - Converse soundness (`Papers.arxiv_2303_15862.isCommNilpotentPair_of_mem_canonicalForms4`, `Papers.arxiv_2303_15862.isIndecomposablePair_of_mem_canonicalForms4`) and global cross-family uniqueness (`Papers.arxiv_2303_15862.eq_of_mem_canonicalForms4_of_isSimSimilarPair`).
  - Quotient bijection onto the disjoint union of affine cells $\mathbb{F}^3 \sqcup \mathbb{F}^2 \sqcup \mathbb{F} \sqcup \mathbb{F}^2 \sqcup \mathbb{F} \sqcup \mathbb{F} \sqcup \mathbb{F}^0 \sqcup \mathbb{F}^0 \sqcup \mathbb{F}^0$ (`Papers.arxiv_2303_15862.indecomposableOrbitEquivCells`), plus concrete non-canonical benchmark verification over $\mathbb{C}$.

## Formalization Notes

Theorem 2.1 (`main.tex`, lines 79–285, `arXiv:2303.15862v1`) holds verbatim without modification (`Papers.arxiv_2303_15862.existsUnique_canonicalForms4`, `Papers.arxiv_2303_15862.existsUnique_canonicalForms4_of_isNilpotent`) together with the affine cell decomposition remark (`main.tex` lines 1572–1573, `Papers.arxiv_2303_15862.indecomposableOrbitEquivCells`). Three minor typographical slips appear in intermediate proof displays, none affecting the proof's conclusion:

1. **Transposed $\mathrm{Stab}(A')$ and $\mathrm{NilC}(A')$ membership labels in Case 3 (`main.tex:599-618`, `arXiv:2303.15862v1`).**
   After correctly determining $\mathrm{Stab}(A')$ (`lines 542–566`) and $\mathrm{NilC}(A')$ (`lines 570–593`) for $A' = T^{-1} A T$, the notation display writes $B \in \mathrm{Stab}(A')$ (`line 607`) for a matrix $B$ with nilpotent diagonal block and $X \in \mathrm{NilC}(A')$ (`line 618`) for a stabilizer matrix $X$ with invertible diagonal block, transposing the two set names.
   - *Counterexamples*: over any field $F$ (in particular $\mathbb{C}$), setting all entries to zero in $B$ gives the non-invertible zero matrix (`Papers.arxiv_2303_15862.not_isUnit_caseThreeBlockUpper_zero`), and taking $G = I_2, H = 0$ in $X$ gives $I_4 \notin \mathrm{NilC}(A')$ since $I_4^4 = I_4 \neq 0$ (`Papers.arxiv_2303_15862.caseThreeBlockUpper_one_zero_notMem_nilC_jordanFourThreePrime` in `CaseThree.lean`).
   - *Repaired statements*: the characterizations $X \in \mathrm{Stab}(A')$ and $B \in \mathrm{NilC}(A')$ (`Papers.arxiv_2303_15862.mem_matrixStab_jordanFourThreePrime_iff`, `Papers.arxiv_2303_15862.mem_nilC_jordanFourThreePrime_iff`) and subsequent conjugation reduction (`Papers.arxiv_2303_15862.caseThreeBlockUpperGL_conj`) are proved in `CaseThree.lean`.

2. **Entry $(2, 2)$ in the displayed inverse $X^{-1}$ in Case 4 (`main.tex:1075`, `arXiv:2303.15862v1`).**
   For the upper-triangular stabilizer matrix $X$ normalized with $x = 1$ (`lines 1058–1068`), the displayed formula for $X^{-1}$ (`lines 1071–1080`) prints `0` in the $(2, 2)$ entry (`0`-indexed `(1, 1)`), whereas the second row of $X$ is $(0, 1, 0, 0)$ so $(X^{-1})_{2,2} = 1$. The immediately following conjugate $X^{-1} B X$ (`lines 1085–1096`) already reflects the true inverse with $(X^{-1})_{2,2} = 1$.
   - *Counterexample & repair*: for every choice of parameters $(y, s, t, p, q, z, u)$ over a field $F$ with $z \neq 0$, `Papers.arxiv_2303_15862.exists_gl_caseFourStabMatrix` inhabits $X \in \mathrm{Stab}(A_4)$ and `Papers.arxiv_2303_15862.inv_caseFourStabMatrix_one_apply_one_one` proves $(X^{-1})_{1,1} = 1 \neq 0$, while `Papers.arxiv_2303_15862.conj_caseFourNilCMatrix_single_eq` verifies the exact conjugate $X^{-1} B X$ from lines 1085–1096 (`CaseFourStab.lean`).

3. **Nilpotent commutator $\mathrm{NilC}(0)$ in Case 5 (`main.tex:1557`, `arXiv:2303.15862v1`).**
   For $A = 0_{4 \times 4}$, line 1557 writes $\mathrm{NilC}(A) = \mathrm{Mat}(4, \mathbb{F})$, whereas by the definition $\mathrm{NilC}(A) = \{B \in \mathrm{Mat}(n, \mathbb{F}) : B^n = 0, A B = B A\}$ (`line 65`), $\mathrm{NilC}(0)$ consists only of the nilpotent $4 \times 4$ matrices $\{B \in \mathrm{Mat}(4, \mathbb{F}) : B^4 = 0\}$ (used implicitly in the next sentence on lines 1557–1568 when applying the nilpotent Jordan normal form to $B$).
   - *Counterexample & repair*: over $\mathbb{C}$ (and any nontrivial semiring), $I_4 \notin \mathrm{NilC}(0)$ (`Papers.arxiv_2303_15862.one_notMem_nilC_jordanFourFive_complex`), so $\mathrm{NilC}(0) \neq \mathrm{Mat}(4, \mathbb{C})$ (`Papers.arxiv_2303_15862.nilC_jordanFourFive_complex_ne_univ`). `Papers.arxiv_2303_15862.mem_nilC_jordanFourFive_iff` proves $B \in \mathrm{NilC}(0) \leftrightarrow B^4 = 0$, and `Papers.arxiv_2303_15862.exists_canonicalPair_of_jordanFourFive` completes Case 5 (`CasesOneTwoFive.lean`).
