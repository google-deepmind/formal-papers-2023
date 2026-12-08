# Tridiagonal Matrix Decomposition for Hamiltonian Simulation on a Quantum Computer (`arXiv:2310.00121`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical results of Boris Arseniev, Dmitry Guskov, Richik Sengupta, Jacob Biamonte, and Igor Zacharov, proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Tridiagonal matrix decomposition for Hamiltonian simulation on a quantum computer*
- **Author(s)**: Boris Arseniev, Dmitry Guskov, Richik Sengupta, Jacob Biamonte, Igor Zacharov
- **Copyright**: Copyright © 2023 Boris Arseniev, Dmitry Guskov, Richik Sengupta, Jacob Biamonte, Igor Zacharov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.00121 (`arXiv:2310.00121`); DOI: https://doi.org/10.1103/PhysRevA.109.052629
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview and Module Structure

All declarations live in `namespace Papers.arxiv_2310_00121` and build directly on canonical `Mathlib` matrices/exponentials and `CslibFrontier` bit-string and quantum Pauli operators (`Cslib.BitString.equivFin`, `Cslib.Quantum.pauliX`, `Cslib.Quantum.pauliY`, `Cslib.Quantum.pauliZ`, `Cslib.Quantum.pauliXPow`, `Cslib.Quantum.pauliZPow`, `Cslib.Quantum.pauliString`, `Cslib.Quantum.ket`).

| Module | Scope |
| :--- | :--- |
| `Papers/arxiv_2310_00121/Defs.lean` | Section 2: bit arithmetic, `BIN`, single-qubit & `n`-qubit Walsh–Pauli operators `Ŵ(x, z)`, ket actions, trace orthogonality, Pauli basis decomposition, transpose/reality/symmetry laws |
| `Papers/arxiv_2310_00121/Commutation.lean` | Section 3.1 & 3.3, Appendix A.2: commutation criterion, `Y`-count parity corollary, selector strings `V_m^n`, commuting sets `S_{m, ±}^n`, cardinalities, `P = P_D ⊗ P_A` factorization |
| `Papers/arxiv_2310_00121/Tridiagonal.lean` | Section 3.1–3.2, Appendices A.1–A.3: upper `l`-diagonal Lemma 1, binary carry lemma, Theorems 1–2, Corollary 2, diagonal and off-diagonal weight formulae |
| `Papers/arxiv_2310_00121/Symmetrized.lean` | Section 4, Appendix A.3: symmetrized matrix `H = [[0, B], [B†, 0]]`, Kronecker Pauli expansion, exact `(n+1)`-qubit coefficients, term-count equality, Corollary 3 |
| `Papers/arxiv_2310_00121/Simulation.lean` | Section 5: Clifford gates, explicit simultaneous diagonalization unitaries for all `S_{m, ±}^n`, matrix exponential diagonalization & commuting factorization, concrete verification of Table 2 (`D_1`–`D_4`) |
| `Papers/arxiv_2310_00121/WaveEquation.lean` | Section 6: 1D variable-speed wave equation matrix `B`, discrete Laplacian `-B B^T`, exact Pauli coefficients, operator-norm bound `‖H‖ ≤ \|2 c_max / h\|`, concrete non-vacuity witnesses |
| `Papers/arxiv_2310_00121/` | Umbrella module re-exporting the full formalization |

## Formalized Results

Every theorem, lemma, corollary, and core algebraic/analytic identity in `main.tex` is formalized in full:

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2310_00121.*`) |
| :--- | :--- |
| Ket actions `\label{eq:action_Z_on_ket}`, `\label{eq:action_X_on_ket}` (L142–145) | `pauliZPow_mulVec_ket`, `pauliXPow_mulVec_ket` |
| Walsh tensor factorization & bijectivity (L147–152) | `walshOp_apply_eq_prod`, `walshOp_injective`, `walshMatrix_injective` |
| Pauli basis decomposition & trace coefficients `\label{eq: decomposition}`, `\label{eq: decomp_coef}` (L153–155, L577–593) | `pauli_decomposition`, `pauliCoeff_eq_sum`, `pauliCoeff_unique` |
| Theorem 1 (`\label{theor: sets}`, L184–202): arbitrary complex tridiagonal matrix | `theorem_decomposition_arbitrary_tridiagonal` |
| Lemma (`\label{lem: lemma_commutation}`, L234–240): commutativity criterion | `walshOp_commute_iff`, `walshMatrix_commute_iff`, `walshOp_mul_comm_phase` |
| Corollary (`\label{cor: pauli commutation}`, L241–244): equal `Y`-parity commutativity | `numY_eq_natDot`, `walshMatrix_commute_of_numY_parity` |
| Theorem 2 (`\label{theor: real_tridiag_mat}`, L250–253): real tridiagonal matrix | `theorem_real_tridiagonal_matrix` |
| Corollary (`\label{real_sym_decomposition}`, L257–259): real symmetric tridiagonal matrix | `corollary_real_symmetric_tridiagonal` |
| Decomposition weights `\label{eq:alpha_diag_B}`, `\label{eq:alpha_off_B}` (L266–280) | `pauliCoeff_diag_eq`, `pauliCoeff_offDiag_eq` |
| Diagonal × anti-diagonal factorization `\label{Pauli_as_DandA}` (L305–309) | `walshMatrix_selector_eq_kronecker_diag_antiDiag` |
| Corollary (`\label{lemma_Hermitian}`, L324–333): symmetrized `H` | `corollary_symmetrized_real_tridiagonal`, `card_pauliSupport_symmetrizedMatrix_real` |
| Symmetrized Pauli expansion `\label{eq:alpha_H}`, `\label{proof_H_terms}` (L336–339, L797–810) | `symmetrizedMatrix_reindex_pauli_expansion`, `symmetrizedMatrix_reindex_pauli_expansion_Y`, `pauliCoeff_symmetrizedMatrix_snoc` |
| Table 2 (`\label{tab:diagonal_ops}`, L373–392) & general simultaneous diagonalization | `table2DiagOp_mem_unitaryGroup`, `table2DiagOp_diagonalizes`, `diagUnitary_mem_unitaryGroup`, `diagUnitary_diagonalizes_even`, `diagUnitary_diagonalizes_odd` |
| Exponential diagonalization `\label{eq:product_groups}` & commuting factorization (L400–405, L416) | `exp_sum_commuting_diag`, `isDiag_smul_sum_of_isDiag`, `exp_sum_of_pairwise_commute` |
| Wave equation matrix, Laplacian `-B B^T`, coefficients `\label{eq:alpha_B_wave}`, and norm bound (L442–490) | `waveMatrix_isTridiagonal`, `waveMatrix_laplacian_interior`, `pauliCoeff_waveMatrix_zero`, `pauliCoeff_waveMatrix_selector`, `waveHamiltonian_opNorm_le` |
| Appendix Lemma 1 (`\label{lem: lem 1}`, L557–564): upper `l`-diagonal necessary condition | `pauliCoeff_of_isUpperLDiagonal`, `exists_binEncode_add_eq_xor_of_pauliCoeff_ne_zero` |
| Concrete intended-domain non-vacuity witnesses (`n = 2`) | `witness_tridiag_nonvacuous`, `witness_symTridiag_nonvacuous`, `witness_wave_nonvacuous` |

## Conventions and Scope

- **Indexing conventions**: The paper uses 1-based indexing in `\label{B_tridiag}` (`c_1, …, c_N`, `a_1, …, a_{N-1}`, `b_1, …, b_{N-1}`) and `\label{eq: V_m^n}` (`j = 1, …, n`), and 0-based indexing in `\label{eq:alpha_diag_B}`, and `\label{lem: lem 1}` (`p = 0, …, 2^n - 1`). In Lean, matrix indices lie in `Fin (2 ^ n)` and bit positions in `Fin n` with index `0` as the least significant bit, matching `main.tex:139` and `Cslib.BitString.equivFin`.
- **Natural-number subtraction guard in Corollary 2 (`\label{real_sym_decomposition}`, `main.tex:258`)**: The paper states the union cardinality for a real symmetric `2^n × 2^n` tridiagonal matrix as `(n + 2) 2^(n - 1)`. Because natural-number subtraction truncates `0 - 1 = 0`, `corollary_real_symmetric_tridiagonal` assumes `1 ≤ n` (while `two_mul_card_symTridiagPauliSet` establishes `2 * (symTridiagPauliSet n).card = (n + 2) * 2 ^ n` for all `n : ℕ`).
- **Bit-power notation (`main.tex:105` vs `main.tex:281`)**: Following the explicit definition `x^p = x ⊕ p̄ = x ⊕ p ⊕ 1` at `main.tex:105` and the ket-action and proof identities at `main.tex:144`, `561`, and `612`, `p̄^x = p ⊕ x` (bitwise XOR of `p` and `x`, formalized as `bitStringPow_not_eq_add`). The prose remark at `main.tex:281` informally describes this as XOR with inverted `p`, which is inconsistent with `main.tex:105` and `612`; our formalization follows the formal definition `main.tex:105`.
- **Table 2 gate ordering (`\label{tab:diagonal_ops}`, `main.tex:373-392`)**: The gate lists for `D_1, …, D_4` in Table 2 are read in left-to-right quantum circuit application order (applying `HHHI`, then the `CX`/`CZ` gates, then `HHHH`), so that `D_k P D_k†` is diagonal for every `P ∈ S_{k, +}^4` (`table2DiagOp_diagonalizes`), matching the conjugation identity `\label{eq:product_groups}` (`main.tex:404`).
- **Scope of numerical/asymptotic remarks**: Numerical gate-count plots (Figure 3, `main.tex:493–500`) and external literature Trotter-error scaling formulas cited from Berry et al. (2007) and Childs et al. (2021) (`\label{resulted_gates}`, `main.tex:410–414`) are outside the paper's self-contained mathematical statements and are not formalized as empirical benchmarks. All mathematical theorems, lemmas, corollaries, coefficient formulae, diagonalization circuits, and the wave-equation Laplacian and operator-norm estimates are proved unconditionally under standard Lean axioms.
