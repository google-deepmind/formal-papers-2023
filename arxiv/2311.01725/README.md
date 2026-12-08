# Quantum Recursive Programming with Quantum Case Statements (`arXiv:2311.01725`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Mingsheng Ying and Zhicheng Zhang, *Quantum Recursive Programming with Quantum Case Statements* (`arXiv:2311.01725`), built unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on top of `Mathlib`, `Cslib`, and `CslibFrontier`.

## Source & Attribution

- **Title**: *Quantum Recursive Programming with Quantum Case Statements*
- **Author(s)**: Mingsheng Ying, Zhicheng Zhang
- **Copyright**: Copyright © 2023 Mingsheng Ying, Zhicheng Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.01725 (`arXiv:2311.01725v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Upstream Declarations Reused

This formalization builds directly on canonical `Mathlib`, `Cslib`, and `CslibFrontier` carriers rather than re-declaring quantum or transition-system foundations:

- **`CslibFrontier.Foundations.Quantum.Measurement`**: `Cslib.Quantum.ket`, `ket_apply`, `norm_ket`, `sum_smul_ket`.
- **`CslibFrontier.Computability.Circuit.Quantum.Basic`**: `Cslib.Quantum.Qubits`, `unitaryEquiv`, `unitaryEquiv_apply`, `unitaryEquiv_one`, `unitaryEquiv_mul`, `Gate`, `Gate.hadamard`, `Gate.hadamard_apply`, `Gate.not`, `Gate.cnot`, `Gate.toffoli`, `Gate.ofPerm`, `Gate.ofInvolutive`.
- **`CslibFrontier.Computability.Circuit.Quantum.PhaseGates`**: `Gate.pauliZ`, `Gate.pauliZ_apply`.
- **`CslibFrontier.Computability.Circuit.Quantum.GateMatrix`**: `Gate.cnot_apply`, `Gate.not_apply`.
- **`Cslib.Foundations.Relation.RelatesInSteps`**: `Relation.RelatesInSteps`, `Relation.ReflTransGen.relatesInSteps`, `Relation.RelatesInSteps.reflTransGen`.

## Module Structure

Root export: [`Papers/arxiv_2311_01725/`](Papers/arxiv_2311_01725/) (`namespace Papers.arxiv_2311_01725`).

| Module | Paper Coverage | Key Definitions & Theorems |
| --- | --- | --- |
| [`QuantumArrays.lean`](Papers/arxiv_2311_01725/QuantumArrays.lean) | Section 2, Example 2.1, Def. 2.1 | `QubitSpace`, `TensorPower`, `tensorProductState`, `ghzState`, `ghzState_not_product`, `QVarAddr`, `QVarExpr`, `evalQVar_ty`, `section2_subscript_example`, `splitConfig`, `embedProd`, `sliceState`, `liftUnitary`, `liftSubUnitary`, `multiplexorUnitary`, `multiplexorRawMatrix_blockDiag` |
| [`QC.lean`](Papers/arxiv_2311_01725/QC.lean) | Section 3.1–3.2, Def. 3.1–3.2, Table 1, Eq. (6) | `QCircuit`, `QCircuit.qv`, `QCircuit.WellFormed`, `QCStep`, `QCMultiStep`, `qcMultiStep_iff_exists_relatesInSteps`, `denoteQC`, `denoteQC_qif_eq_multiplexor`, `denoteQC_qif_blockDiag`, `qcMultiStep_iff_denoteQC`, `qcStep_deterministic`, `denoteQC_seq_comm_of_disjoint`, `QCircuitEquiv`, `qCircuitMultiEquiv_iff_denoteQC` |
| [`QCExamples.lean`](Papers/arxiv_2311_01725/QCExamples.lean) | Section 3.3, Examples 3.1 & 3.2 | `cnotCircuit`, `denoteQC_cnotCircuit_eq_cnot`, `toffoliCircuit`, `denoteQC_toffoliCircuit_eq_toffoli`, `deutschCircuit`, `deutschCircuit_pi_div_two_eq_toffoli`, `deutschPaperCircuit_pi_div_two_ne_toffoli`, `swapCircuit`, `denoteQC_swapCircuit_apply`, `fredkinCircuit`, `denoteQC_fredkinCircuit_apply`, `ex32LiteralRHS_not_wellFormed`, `ex32Repaired_equiv` |
| [`RQC.lean`](Papers/arxiv_2311_01725/RQC.lean) | Sections 4, 5.1–5.2, 6.1–6.2, Tables 2, 3, 5 | `Store`, `updateSimul`, `TypedQVarExpr`, `RQCProg`, `QCPlus`, `RQCPlus`, `RQCPlusPlus`, `ProcEnv`, `CallMode`, `RQCStep`, `RQCMultiStep`, `RQCUnitEval`, `rqcUnitEval_deterministic`, `rqcMultiStep_iff_unitEval`, `rqcMultiStep_unitary_soundness`, `rqcMultiStep_term_deterministic`, `rqcMultiStep_embedQC_iff`, `empty_block_multiStep_iff`, `arity_zero_multiStep_cr_iff_rc` |
| [`ControlledUnitary.lean`](Papers/arxiv_2311_01725/ControlledUnitary.lean) | Sections 5.3.1, 6.3.1, Examples 5.1, 6.1, Remark 6.1 | `multiCtrlUnitary`, `unitaryEquiv_multiCtrlUnitary_ket_all_true`, `unitaryEquiv_multiCtrlUnitary_ket_exists_false`, `ctrlUEnv`, `example51_ctrlU_multiStep`, `paramCtrlUEnv`, `example61_paramCtrlU_multiStep`, `kCoinMultiplexorUnitary`, `multiCoinEnv`, `remark61_multiCoin_multiStep` |
| [`QFT.lean`](Papers/arxiv_2311_01725/QFT.lean) | Section 5.3.2, Eqs. (11)–(12), Table 4 | `qftBitEquiv`, `qftUnitary`, `qftUnitary_eq_binaryFrac_prod`, `qftUnitary_ket_eq_tensorProduct`, `phaseR`, `swapGate`, `qftSectionUnitary`, `rotateUnitary`, `qftBodyUnitary`, `reverseUnitary`, `reverseUnitary_mul_qftBodyUnitary`, `qftBodyUnitary_step`, `rotateUnitary_step`, `reverseUnitary_step` |
| [`QFTProgram.lean`](Papers/arxiv_2311_01725/QFTProgram.lean) | Section 5.3.2, Example 5.2 | `litRotateEnv`, `example52_literal_rotate_nonterminating`, `example52_literal_phase_index_ne`, `example52_literal_nested_reverse_ne`, `qftRepairedEnv`, `example52_repaired_qft_unitEval`, `example52_repaired_qft_multiStep` |
| [`QSP.lean`](Papers/arxiv_2311_01725/QSP.lean) | Section 6.3.2, Example 6.2 | `qspSubSum`, `qspGamma`, `qspBeta`, `qspGate`, `qspGate_apply_zero`, `qspTargetState`, `qspLiteral2Env`, `example62_literal_qsp_ne_target`, `qspTreeEnv`, `example62_repaired_qsp_multiStep`, `example62_repaired_qsp_exact_of_theta_zero` |
| [`QRAM.lean`](Papers/arxiv_2311_01725/QRAM.lean) | Section 6.3.3, Eq. (17), Example 6.3 | `permUnitary`, `qramTreePerm`, `qramEqShiftPerm`, `qramLiteralEnv`, `example63_literal_qram_multiStep`, `example63_literal_qram_slot0_readout`, `example63_literal_qram_agrees_zero_one`, `example63_literal_qram_ne_eq_qram`, `qramRepairedEnv`, `example63_repaired_qram_multiStep` |

## Source-to-Lean Mapping

| Paper Item (`main.tex`) | Lean Declaration(s) |
| --- | --- |
| Section 2.1, `ℋ_2`, tensor power, sections (`main.tex:111–118`) | `QubitSpace`, `TensorPower`, `tensorProductState`, `QubitSection` |
| Example 2.1, GHZ entanglement on `q[k:l]` (`main.tex:119–121`) | `ghzState`, `norm_ghzState`, `IsProductAcross`, `ghzState_not_product` |
| Section 2.2, Def. 2.1, subscripted quantum variables (`main.tex:123–128`) | `QVarAddr`, `QVarExpr`, `evalQVar`, `evalQVar_ty`, `section2_subscript_example` |
| Section 3.1, Def. 3.1, `QC` syntax & coin disjointness (`main.tex:134–151`) | `QCircuit`, `QCircuit.qv`, `QCircuit.WellFormed` |
| Section 3.1 (i), parallel composition & commutativity (`main.tex:153–154`) | `denoteQC_eq_liftSubUnitary`, `denoteQC_seq_eq_tensor_of_disjoint`, `denoteQC_seq_comm_of_disjoint` |
| Section 3.2, Def. 3.2, Table 1, Eq. (6), block-diagonal form (`main.tex:161–187`) | `QCStep`, `QCMultiStep`, `denoteQC`, `denoteQC_qif_eq_multiplexor`, `denoteQC_qif_blockDiag`, `qcMultiStep_iff_denoteQC`, `qcStep_deterministic` |
| Section 3.3, circuit equivalence & Examples 3.1–3.2 (`main.tex:188–215`) | `QCircuitEquiv`, `QCircuitMultiEquiv`, `denoteQC_cnotCircuit_eq_cnot`, `denoteQC_toffoliCircuit_eq_toffoli`, `deutschCircuit_pi_div_two_eq_toffoli`, `denoteQC_swapCircuit_apply`, `denoteQC_fredkinCircuit_apply`, `ex32Repaired_equiv` |
| Section 4, Def. 4.1–4.2, Tables 2–3, `QC⁺` & local blocks (`main.tex:221–276`) | `Store`, `updateSimul`, `RQCProg`, `QCPlus`, `RQCProg.qvAt`, `RQCProg.iteSkip`, `RQCStep`, `RQCMultiStep`, `RQCUnitEval`, `rqcMultiStep_embedQC_iff`, `empty_block_multiStep_iff` |
| Section 5.1–5.2, `RQC⁺` & copy rule `(CR)` (`main.tex:282–288`) | `RQCPlus`, `CallMode.copy`, `RQCStep.cr`, `rqcMultiStep_iff_unitEval`, `rqcMultiStep_unitary_soundness`, `rqcMultiStep_term_deterministic` |
| Section 5.3.1, Example 5.1, parameterless `C^{(*)}(U)` (`main.tex:292–306`) | `multiCtrlUnitary`, `ctrlUEnv`, `example51_ctrlU_unitEval`, `example51_ctrlU_multiStep` |
| Section 5.3.2, Eqs. (11)–(12), Table 4, Example 5.2, `QFT` (`main.tex:308–340`) | `qftUnitary`, `qftUnitary_eq_binaryFrac_prod`, `qftUnitary_ket_eq_tensorProduct`, `reverseUnitary_mul_qftBodyUnitary`, `qftRepairedEnv`, `example52_repaired_qft_multiStep` |
| Section 6.1–6.2, Table 5, `RQC⁺⁺` & call rule `(RC)` (`main.tex:346–359`) | `RQCPlusPlus`, `CallMode.param`, `RQCStep.rc`, `arity_zero_multiStep_cr_iff_rc` |
| Section 6.3.1, Example 6.1, parameterized `C^{(*)}(U)(m, n)` (`main.tex:363–371`) | `paramCtrlUEnv`, `example61_paramCtrlU_unitEval`, `example61_paramCtrlU_multiStep` |
| Remark 6.1, single-coin reduction of `k`-coin `qif` (`main.tex:373–376`) | `kCoinMultiplexorUnitary`, `multiCoinEnv`, `remark61_multiCoin_unitEval`, `remark61_multiCoin_multiStep` |
| Section 6.3.2, Example 6.2, recursive `QSP` (`main.tex:378–405`) | `qspSubSum`, `qspGamma`, `qspBeta`, `qspGate`, `qspTargetState`, `qspTreeEnv`, `example62_repaired_qsp_multiStep`, `example62_repaired_qsp_exact_of_theta_zero` |
| Section 6.3.3, Eq. (17), Example 6.3, recursive `QRAM` (`main.tex:406–426`) | `qramTreePerm`, `qramEqShiftPerm`, `qramLiteralEnv`, `example63_literal_qram_multiStep`, `example63_literal_qram_slot0_readout`, `qramRepairedEnv`, `example63_repaired_qram_multiStep` |

## Formalization Notes

During formalization of `main.tex` (`arXiv:2311.01725`), five mathematical discrepancies in the literal formulas/programs of the preprint were identified, verified by compiling counterexample theorems under standard Lean axioms, and paired with sharp repaired formalizations:

1. **Example 3.1 (3), Deutsch gate `R_x` definition (`main.tex:190–191,204`, `arXiv:2311.01725`)**:
   - Line 191 prints $R_x(\theta) = \begin{pmatrix} i\cos(\theta/2) & \sin(\theta/2) \\ \sin(\theta/2) & i\cos(\theta/2) \end{pmatrix}$ (already containing the factor $i$), while line 190 defines $\overline{R}_x(\theta) = i R_x(2\theta)$. Applying the factor $i$ twice yields $\overline{R}_x(\pi/2) = i X \neq X$, so the resulting gate disagrees with Toffoli on $|110\rangle$ (`rxBarPaper_pi_div_two_ne_gateX`, `deutschPaperCircuit_pi_div_two_ne_toffoli`).
   - **Repair**: Using the standard rotation $R_x(\theta) = \begin{pmatrix} \cos(\theta/2) & -i\sin(\theta/2) \\ -i\sin(\theta/2) & \cos(\theta/2) \end{pmatrix}$ gives $\overline{R}_x(\theta) = i R_x(2\theta) = \begin{pmatrix} i\cos\theta & \sin\theta \\ \sin\theta & i\cos\theta \end{pmatrix}$, recovering $\mathrm{Deutsch}(\pi/2) = \mathrm{Toffoli}$ (`rxBar_pi_div_two`, `deutschCircuit_pi_div_two_eq_toffoli`).

2. **Example 3.2, Hadamard-basis `qif` target qubit (`main.tex:212–213`, `arXiv:2311.01725`)**:
   - Line 213 writes $\mathbf{qif}[q_2]\ (|0\rangle \to I[q_1] \square |1\rangle \to X[q_2])\ \mathbf{fiq}$, applying $X$ to the coin qubit $q_2$ itself and violating the coin-disjointness condition $\overline{q} \cap \bigcup_i \mathit{qv}(C_i) = \emptyset$ of Definition 3.1 (3) (`ex32LiteralRHS_not_wellFormed`).
   - **Repair**: Replacing $X[q_2]$ with $X[q_1]$ restores well-formedness and yields exact one-step operational and denotational equivalence with $\mathbf{qif}[q_1]\ (|+\rangle \to I[q_2] \square |-\rangle \to Z[q_2])\ \mathbf{fiq}$ (`denoteQC_ex32LHS_eq_repairedRHS`, `ex32Repaired_equiv`).

3. **Example 5.2, recursive `QFT` (`main.tex:326–340`, `arXiv:2311.01725`)**:
   - In addition to printing parameterized `(m, n)` calls inside Section 5 (which requires the parameterized `RQC⁺⁺` semantics of Section 6) and a summation-bound typo $\sum_{k=0}^n$ at line 309 (intended $\sum_{k=0}^{2^n-1}$), the literal program contains three semantic discrepancies:
     - **Unguarded `Rotate(m, n)` (line 333)**: `Rotate(m, n) <= Rotate(m, n-1); qif ...` lacks a base-case guard `if m < n`, so it never terminates under `RQCMultiStep` for any inputs (`example52_literal_rotate_nonterminating`).
     - **Phase-gate index (line 334)**: line 334 applies $R_n[q[m]]$ instead of $R_{n-m+1}[q[m]]$, disagreeing with Table 4 already at $m = 2, n = 3$ since $R_3 \neq R_2$ (`example52_literal_phase_index_ne`).
     - **Nested `Reverse(m, n)` inside recursive `QFT(m, n)` (lines 328–331)**: invoking `Reverse(m, n)` at every recursion level composes `Reverse(1, 3)` after `Reverse(2, 3)` at $n = 3$, yielding a cyclic permutation of $(1, 2, 3)$ rather than a reversal (`example52_literal_nested_reverse_ne`).
   - **Repair**: Guarding `Rotate(m, n)` with `if m < n`, indexing $R_{n-m+1}$, and factoring recursive `QFTBody(m, n)` prior to a single top-level `Reverse(m, n)` (`qftRepairedEnv`) realizes `QFT(n)` exactly on every section $q[m:n]$ with $m \le n$ (`example52_repaired_qft_multiStep`).

4. **Example 6.2, recursive `QSP` (`main.tex:380–405`, `arXiv:2311.01725`)**:
   - Line 395 writes `if k = 0 then U_{0,0}[q[1]] else if 1 ≤ k < n then ...`, so calling `QSP(0, n)` executes only `U_{0,0}[q[1]]` and stops without recursing to `k = 1`, leaving qubits $q[2], \dots, q[n]$ unchanged. For $n = 2$ and target $|01\rangle$ (`a = (0, 1, 0, 0)`, $\theta = 0$), literal `QSP(0, 2)` outputs $|00\rangle$, disagreeing with the target up to any global phase (`example62_literal_qsp_ne_target`). Additionally, line 397 nests `QSP(k+1, n)` inside `qif[q[1:k]]` despite `QSP(k+1, n)` using $q[1:k]$ as coins, line 389 writes $0 \le x < 2^k - 1$ instead of $0 \le x < 2^k$, and the relative phases $\beta_x = \theta_w - \theta_u$ telescope to $e^{i(\theta_j - \theta_0)/2}$ (introducing a global phase $e^{-i\theta_0/2}$ unless $\theta_0 = 0$).
   - **Repair**: Using the single-coin binary-tree recursion `QSP_tree(k, x)` (`qspTreeEnv`, aligned with Remark 6.1) preserves strict coin disjointness at every level, handles zero-weight subtrees cleanly, and prepares $e^{-i\theta_0/2} \cdot \mathrm{qspTargetState}(n, a, \theta)$ for every $n \ge 0$ and every $a$ with $\sum_j |a_j| > 0$ (`example62_repaired_qsp_multiStep`, `example62_repaired_qsp_exact_of_theta_zero`).

5. **Example 6.3, divide-and-conquer `QRAM` (`main.tex:406–424`, `arXiv:2311.01725`)**:
   - Equation (17) (`\label{eq:QRAM}`, line 408) specifies the cyclic prefix shift $|j\rangle|D[0:N]\rangle \mapsto |j\rangle|D[j]\rangle|D[0:j-1]\rangle|D[j+1:N]\rangle$, whereas the literal recursive program $U(l, r, k)$ (lines 414–424) performs a single pairwise swap $\mathrm{SWAP}[q_D[l], q_D[m+1]]$ on each $|1\rangle$-branch. For $n = 2, j = 2$, literal $U(0, 3, 1)$ maps $|2\rangle|1, 0, 0, 0\rangle \mapsto |2\rangle|0, 0, 1, 0\rangle$ rather than $|2\rangle|0, 1, 0, 0\rangle$ (`example63_literal_qram_ne_eq_qram`).
   - **Characterization & Repair**: We prove that for every $n \ge 0$, literal $U(0, 2^n - 1, 1)$ terminates, preserves the classical store, implements the exact tree-swap permutation `qramTreePerm 0 n j`, always places the addressed datum $D[j]$ in slot $q_D[0]$ (`example63_literal_qram_multiStep`, `example63_literal_qram_slot0_readout`), and agrees with Equation (17) for $j \in \{0, 1\}$ (`example63_literal_qram_agrees_zero_one`). Replacing $\mathrm{SWAP}[q_D[l], q_D[m+1]]$ by a recursive cyclic right-shift `ShiftRight(l, m + 1)` (`qramRepairedEnv`) literally satisfies Equation (17) for all $n \ge 0$ and all $0 \le j < 2^n$ (`example63_repaired_qram_multiStep`).

## Non-Vacuity

All definitions and theorems are grounded on concrete, non-degenerate finite-dimensional Hilbert spaces (`EuclideanSpace ℂ (QConfig tyOf B X)`) and witnessed on explicit nontrivial inputs, including `section2_subscript_example`, `ghzState_not_product` (genuine entanglement across every nontrivial bipartition for `k < l`), concrete `CNOT`/`Toffoli`/`Deutsch`/`SWAP`/`Fredkin` evaluations in `QCExamples`, and all recursive program instantiations (`example51_ctrlU_multiStep`, `example61_paramCtrlU_multiStep`, `remark61_multiCoin_multiStep`, `example52_repaired_qft_multiStep`, `example62_repaired_qsp_multiStep`, `example63_literal_qram_multiStep`, `example63_repaired_qram_multiStep`).
