# Eigenvalues of Real Matrices with Prescribed Principal Minors Sign and Descartes Law of Signs

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Laureano González-Vega, J. Rafael Sendra, and Juana Sendra, *Eigenvalues of Real Matrices with Prescribed Principal Minors Sign and Descartes Law of Signs* (`arXiv:2305.08861v1`).

## Source & Attribution

- **Title**: *Eigenvalues of Real Matrices with Prescribed Principal Minors Sign and Descartes Law of Signs*
- **Author(s)**: Laureano González-Vega, J. Rafael Sendra, Juana Sendra
- **Copyright**: Copyright © 2023 Laureano González-Vega, J. Rafael Sendra, Juana Sendra (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.08861 (`arXiv:2305.08861v1`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification

All definitions, propositions, remarks, theorems, and corollaries of `arXiv:2305.08861v1` are formalized inside `namespace Papers.arxiv_2305_08861` and verified with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Section 1.1 (Descartes Law of Signs)** — [`Papers/arxiv_2305_08861/Descartes.lean`](Papers/arxiv_2305_08861/Descartes.lean):
  - Sign function (`realSign`), sequence sign variations (`seqSignVariations`), and polynomial sign variations (`polySignVariations`).
  - Descartes' law of signs parity bound (`descartes_law_of_signs`, `descartes_law_of_signs_neg`), exact equality for real-rooted polynomials (`descartes_splits_pos_roots`, `descartes_splits_neg_roots`), and consequences for variation `0`, `1`, `≤ 1`, and `2` (`descartes_pos_eq_one_of_var_eq_one`, `descartes_pos_eq_zero_of_var_eq_zero`, `descartes_neg_eq_one_of_var_neg_eq_one`, `descartes_neg_eq_zero_of_var_neg_eq_zero`, etc.).
- **Section 1.2 (Type of Matrices)** — [`Papers/arxiv_2305_08861/MatrixClasses.lean`](Papers/arxiv_2305_08861/MatrixClasses.lean):
  - Definitions of all `24` matrix classes (`P`, `N`, `PN`, `Q`, `R`, `QR` and their *almost*, *weak*, and *sub-zero* variants) built on `Matrix.principalMinor`, `Matrix.principalMinorSum`, `Matrix.IsPMatrix`, `Matrix.IsP0Matrix`, and `Matrix.IsNMatrix`, together with `SignType.sign` characterizations (`isPNMatrix_iff_sign`–`isQR0Matrix_iff_sign`).
  - Jacobi complementary principal minor identity (`det_mul_inv_principalMinor_eq_compl`), inverse duality between almost `P`-matrices and `N`-matrices (`isAlmostPMatrix_iff_inv_isNMatrix`), and the inclusions `P ⊆ Q`, `N ⊆ R`, and `PN ⊆ QR` across all four variants.
- **Section 2 (Characteristic Polynomial & Eigenvalue Counts)** — [`Papers/arxiv_2305_08861/CharPoly.lean`](Papers/arxiv_2305_08861/CharPoly.lean), [`Papers/arxiv_2305_08861/Eigenvalues.lean`](Papers/arxiv_2305_08861/Eigenvalues.lean), and [`Papers/arxiv_2305_08861/EigenvaluesQR.lean`](Papers/arxiv_2305_08861/EigenvaluesQR.lean):
  - Characteristic polynomial coefficient formulas via principal minor sums (`charPoly_coeff_sub_eq`, `charPoly_comp_neg_X_coeff_sub_eq`) and spectral bridges for symmetric real matrices.
  - Complete proofs of the real eigenvalue counts (with algebraic multiplicity) for general and symmetric real matrices across all `24` classes: `descartesQ_one`–`descartesQ_five` and `descartesP_one`–`descartesP_five`, `descartesR_one`–`descartesR_six` and `descartesN_one`–`descartesN_six` in [`Eigenvalues.lean`](Papers/arxiv_2305_08861/Eigenvalues.lean), and `descartesQR_one`–`descartesQR_six` and `descartesPN_one`–`descartesPN_six` in [`EigenvaluesQR.lean`](Papers/arxiv_2305_08861/EigenvaluesQR.lean).
- **Intended-Domain Non-Vacuity Witnesses** — [`Papers/arxiv_2305_08861/Witnesses.lean`](Papers/arxiv_2305_08861/Witnesses.lean):
  - Unconditional non-degenerate (`Fin 1`, `Fin 2`, and `Fin 3`) real matrix witnesses inhabiting all `24` matrix classes (`exists_witness_p_family`–`exists_witness_qr_family`), Remark `\label{obs1}` (1) inverse duality (`exists_witness_obs1_inv`), strict class separations (`exists_witness_q_not_p`–`exists_witness_symm_almostQR_not_almostPN`), symmetric joint-hypothesis witnesses (`exists_witness_descartesP`–`exists_witness_descartesQR`), both `0`- and `2`-eigenvalue disjunctive branches (`exists_witness_descartesR_almost_branches`, `exists_witness_descartesQR_almost_branches`), and literal-wording counterexamples (`exists_counterexample_literal_p0_def`, `exists_counterexample_literal_n0_def`, `exists_counterexample_literal_qr_def`).
- **Root Export** — [`Papers/arxiv_2305_08861/`](Papers/arxiv_2305_08861/).

## Formalization Notes

- **Minor Case-1 source-text typographical clarifications (`arXiv:2305.08861v1`)**:
  1. **Definition `Case P-matrix (4)` (`main.tex:134`) — `P₀`-matrices**: The source text reads *"all other principal minors are non negative"* (repeated from item (3) for weak `P`-matrices), whereas `Corollary \label{DescartesP}` (1) and (4) and standard usage require all nonempty principal minors (including `\det(A)`) to be nonnegative (`IsP0Matrix` / `Matrix.IsP0Matrix`). Under the literal proper-minor reading, `!![0, 1; 1, 0]` (`matSwap2`) would qualify while having negative eigenvalue `-1` (`exists_counterexample_literal_p0_def`).
  2. **Definition `Case N-matrix (4)` (`main.tex:144`) — `N₀`-matrices**: Symmetrically, the source text reads *"all other principal minors are non positive"*, whereas `Corollary \label{DescartesN}` (2) and (5) and standard usage require all nonempty principal minors (including `\det(A)`) to be nonpositive (`IsN0Matrix`). Under the literal proper-minor reading, `diag(-1, -1)` would qualify while having two negative eigenvalues (`exists_counterexample_literal_n0_def`).
  3. **Definition `Case QR-matrix (1)` (`main.tex:183`) — `QR`-matrices**: The source text reads *"the sum of all `k × k` principal minors is `(-1)^{k-1}`"*, omitting *"the sign of"* (whereas the proof of `Theorem \label{DescartesQR}` (1) at `main.tex:352` explicitly uses `sign(E_k(A)) = (-1)^{k-1}`). Under the literal value equality `E_k(A) = (-1)^{k-1}`, `diag(2, -1)` would be excluded despite being a valid `QR`-matrix with one positive eigenvalue (`exists_counterexample_literal_qr_def`); `IsQRMatrix` formalizes the intended sign condition `0 < (-1)^{k-1} E_k(A)` (`isQRMatrix_iff_sign`).
  4. **Definition `Case QR-matrix (2)` (`main.tex:184`) — almost `QR`-matrices**: The source text reads *"for `k ∈ {1, ..., n-1}`, the sign of each `k × k` principal minor, is `(-1)^{k-1}`"*, omitting *"the sum of all"* (which would reduce the class to almost `PN`-matrices). The proof of `Theorem \label{DescartesQR}` (3) at `main.tex:359–362` explicitly uses `sign(a_k) = -1` for `k ∈ {1, ..., n-1}`, i.e., `sign(E_k(A)) = (-1)^{k-1}` (`IsAlmostQRMatrix` / `isAlmostQRMatrix_iff_sign`), under which `AlmostPN ⊊ AlmostQR` is strict (`exists_witness_symm_almostQR_not_almostPN`).
  5. **Remark `\label{obs1}` (4) (`main.tex:198`) — `(PN)₀ ⊆ (QR)₀`**: The source text omits `, (PN)₀-matrix` in the parenthetical list on the left-hand side before `is a QR-matrix (resp. almost QR-matrix, weak QR-matrix, (QR)₀-matrix)`, while using `(PN)₀ ⊆ (QR)₀` in `Corollary \label{DescartesPN}` (2) and (5); both the intended inclusion (`IsPN0Matrix.isQR0Matrix`) and all four `PN → QR` inclusions are formalized.
