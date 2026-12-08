# A Feasibility-Preserved Quantum Approximate Solver for the Capacitated Vehicle Routing Problem (`arXiv:2308.08785`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical theory, algorithms, reversible quantum circuits, mixers, and resource bounds in:

* Ningyi Xie, Xinwei Lee, Dongsheng Cai, Yoshiyuki Saito, Nobuyoshi Asai, and Hoong Chuin Lau, *A Feasibility-Preserved Quantum Approximate Solver for the Capacitated Vehicle Routing Problem*, `arXiv:2308.08785` (2023).

All definitions and theorems live in `namespace Papers.arxiv_2308_08785`, live under [`Papers/arxiv_2308_08785/`](Papers/arxiv_2308_08785/), and are proved unconditionally under the standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`, zero `admit`, zero `native_decide`, and zero `megatheorem` axioms. Five typographical or algebraic discrepancies in the compiled preprint (`arXiv:2308.08785`) are formally documented with compiling counterexample theorems and repaired formulations in [`## Formalization Notes`](#formalization-notes).

## Source & Attribution

- **Title**: *A Feasibility-Preserved Quantum Approximate Solver for the Capacitated Vehicle Routing Problem*
- **Author(s)**: Ningyi Xie, Xinwei Lee, Dongsheng Cai, Yoshiyuki Saito, Nobuyoshi Asai, Hoong Chuin Lau
- **Copyright**: Copyright © 2023 Ningyi Xie, Xinwei Lee, Dongsheng Cai, Yoshiyuki Saito, Nobuyoshi Asai, Hoong Chuin Lau (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.08785 (`arXiv:2308.08785v3`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Upstream Declarations Reused

The formalization builds directly on canonical `CslibFrontier` (`Cslib.Quantum`) and `Mathlib` carriers rather than re-inventing quantum state or linear-algebra foundations:

* **`CslibFrontier` (`Cslib.Quantum`)**:
  * `Cslib.Quantum.ket`, `Cslib.Quantum.ket_apply`, `Cslib.Quantum.norm_ket` (computational-basis states)
  * `Cslib.Quantum.measureProb` (Born-rule measurement probabilities for feasibility and optimality ratios)
  * `Cslib.Quantum.pauliX`, `Cslib.Quantum.pauliY`, `Cslib.Quantum.pauliZ` and their Hermiticity/unitarity API (`pauliX_isHermitian`, `pauliY_isHermitian`, `pauliZ_isHermitian`)
  * `Cslib.Quantum.unitaryEquiv` (unitary action on `EuclideanSpace ℂ ι` Hilbert spaces)
  * `Cslib.Quantum.Circuit`, `Cslib.Quantum.PlacedGate`, `Cslib.Quantum.Gate.hadamard` (explicit multi-qubit Hadamard circuit for uniform decision-bit preparation)
* **`Mathlib`**:
  * `Matrix.unitaryGroup`, `Matrix.IsHermitian`, `Matrix.kroneckerMap`, `Matrix.fromBlocks`, `NormedSpace.exp` (`Matrix.exp_conjTranspose`, `Matrix.exp_add_of_commute`, `NormedSpace.exp_mem`)
  * `EuclideanSpace ℂ ι`, `Equiv.Perm`, `Finset`, `Nat.clog`, `List.Perm`

## Module Structure

| Module | Summary |
| :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2308_08785/Defs.lean) | CVRP instance (`CVRPInstance`), routes, costs, feasibility (`IsFeasibleSolution`), binary encoding (`PermBits`, `DecisionBits`, `Encoding`), feasible spaces `feasibleX`/`feasibleY`/`feasibleSet`, `permMatrixEquivPerm`, cardinalities ($N!$, $2^{N-1}$, $N! \cdot 2^{N-1}$), and demand register width $K = \lceil \log_2(Q + \max(q) + 1) \rceil$. |
| [`Decoding.lean`](Papers/arxiv_2308_08785/Decoding.lean) | Algorithm 1 (`decodeRoutes`, `decodeEdges`, `encodingCost`), feasibility preservation (`decodeRoutes_feasible`) and surjectivity (`decodeRoutes_surjective`), Algorithm 2 (`conditionEncode`, `conditionEncode_eq_decodeReturns`, `conditionEncode_demand_bounds`), repaired reformulated cost (`reformulatedCost`, `reformulatedCostQuad`), Figure 2 witness, and counterexamples for `eqn:cx1` and `eqn:cx3`. |
| [`ConditionGates.lean`](Papers/arxiv_2308_08785/ConditionGates.lean) | Permutation unitaries (`permUnitary`), modular adders $[+q]_n$ and inverses $[-q]_n = [+q]_n^\dagger$, binary decomposition (`modAddMatrix_binary_decomp`), block & Kronecker factorization $[+2^k]_n = [+1]_{n-k} \otimes I_{2^k}$, threshold comparator $[> Q]$ (`gtComparatorUnitary_eval_ket`), double-flip prevention (`cnot_then_controlled_gtComparator`), MCX count bound (`gtComparator_mcx_count_le`), and Figure 4 ($Q = 9, K = 5$) witness. |
| [`ConditionCircuit.lean`](Papers/arxiv_2308_08785/ConditionCircuit.lean) | Six-register state `UEState N K`, reversible condition-encoding circuit $U_E$ (`uePerm`, `ueUnitary`), exact register correctness (`uePerm_correct`, `ueUnitary_eval_ket_feasible`), diagonal cost Hamiltonian $H_{\mathcal{C}}$ (`costHamiltonianUE`), and conjugated phase-separation operator $U_P(\gamma) = U_E^\dagger e^{-i\gamma H_{\mathcal{C}}} U_E$ (`phaseSepUE_eval_ket_feasible`, `conjugatedCostHamiltonian_diag_feasible`). |
| [`AOA.lean`](Papers/arxiv_2308_08785/AOA.lean) | Matrix-exponential Hamiltonian evolution (`hamiltonianEvolution`), feasibility-preservation algebra (`PreservesFeasible`), Pauli-$Z$ bit indicators (`bitIndicatorOp`), uniform feasible state preparation (`hadamardCircuit_run_zero`, `prepCVRPUnitary_eval_zero`, `exists_permPrepUnitary`), Grover Mixer (`groverMixer_eq_reflection`, `groverMixer_eq_conj_zero_phase`, `groverMixer_preserves_feasible`, `groverAOA_equal_cost_equal_prob`), depth-$p$ AOA states, evaluation metrics (`feasibilityRatio`, `optimalityRatio`, `optimalityGap`), and 6-register end-to-end correctness (`cvrpUE_groverAOA_end_to_end`). |
| [`Mixers.lean`](Papers/arxiv_2308_08785/Mixers.lean) | Pauli ladder operators (`pauliPlus`/`pauliMinus` and normalized `sigmaPlus`/`sigmaMinus`), partial-swap Hamiltonians (`normPartialSwapHamiltonian_mulVec_ket`, `partialSwapHamiltonian_mulVec_ket`, `partialSwapHamiltonian_discrepancy_self`), Complete/Ring/X/Partialized Mixers, Trotterized Partialized Mixer (`trotterPartializedMixer`, `trotterSwapPairs_length_le`), and 6-register feasibility preservation (`cvrpUE_partializedAOA_feasibilityRatio_eq_one`, `cvrpUE_trotterPartializedAOA_feasibilityRatio_eq_one`). |
| [`Resources.lean`](Papers/arxiv_2308_08785/Resources.lean) | Exact 6-register qubit count (`totalQubits_eq_ge_three`, `card_ueState_eq_two_pow_totalQubits`), disproof of the literal sign error (`literalQubitFormula_discrepancy`), exact 3-body Pauli-$Z$ Fourier coefficients $w_{i, j} / 8$ (`costThreeBodyFourierCoeff_eq`) and cubic lower bound (`threeBodyTerms_exceed_quadratic`), circuit gate-complexity bounds (`modAdd_binary_factor_count_le`, `totalCircuitGateCostModel_bound`), non-degenerate joint witness (`joint_witness_nondegenerate_3`), and 4-customer fixed-vehicle-count obstruction (`p1Style_three_routes_beat_two_routes`). |

## Claim-to-Theorem Correspondence

All Lean declarations below live in `namespace Papers.arxiv_2308_08785`.

| Paper section / item (`main.tex`) | Lean declaration(s) |
| :--- | :--- |
| §1 CVRP definition, routes, capacity & cost (`main.tex:121-135`) | `CVRPInstance`, `routeEdges`, `routeDemand`, `IsFeasibleSolution`, `solutionCost`, `routeEdges_head_eq_depot`, `routeEdges_getLast_eq_depot` |
| §2 General AOA ansatz & Pauli-$Z$ substitution (`main.tex:243-248, 271`) | `aoaState`, `phaseSepDiag`, `hamiltonianEvolution`, `pauliZOn`, `bitIndicatorOp_eq_diagonal`, `bitIndicatorOp_mulVec_ket` |
| §3.1 Algorithm 1 decoding (`alg:algorithm`, `main.tex:314-338`) | `decodeRoutes`, `decodeEdges`, `encodingCost`, `decodeRoutes_feasible`, `decodeRoutes_surjective`, `decodeEdges_eq_solutionEdges`, `encodingCost_eq_solutionCost` |
| §3.1 Feasible spaces $F_x, F_y, F$ & sizes (`main.tex:346-423`) | `IsPermMatrix`, `feasibleX`, `feasibleY`, `feasibleSet`, `permMatrixEquivPerm`, `card_feasibleX`, `card_feasibleY`, `card_feasibleSet` |
| §3.1 Figure 2 worked decoding example (`main.tex:365-392`) | `figure2_decoding_witness` |
| §3.2 Initial state preparation $U_S = U_x \otimes H^{\otimes(N-1)}$ (`main.tex:411-430`) | `uniformFeasibleState`, `hadamardCircuit`, `hadamardCircuit_run_zero`, `prepCVRPUnitary_eval_zero`, `exists_permPrepUnitary` |
| §3.3 Algorithm 2 condition encoding (`alg:algorithm2`, `main.tex:434-487`) | `conditionEncode`, `conditionEncode_eq_decodeReturns`, `conditionEncode_apply_iff`, `conditionEncode_demand_bounds` |
| §3.3 Reformulated cost `eqn:cx` (`main.tex:505-511`) | `reformulatedCost`, `reformulatedCostQuad`, `reformulatedCost_eq_encodingCost`, `reformulatedCostQuad_eq_reformulatedCost`, `literalReformulatedCost_discrepancy_last_step`, `literalReformulatedCost_discrepancy_double_sum` |
| §3.3 Phase separation $U_P(\gamma) = U_E^\dagger e^{-i\gamma H_{\mathcal{C}}} U_E$ (`main.tex:518-525, 645`) | `costHamiltonianUE`, `costPhaseUnitaryUE`, `phaseSepUE`, `phaseSepUE_eval_ket_feasible`, `conjugatedCostHamiltonian_diag_feasible` |
| §3.3 Modular adders $[+q]_n$, binary/block/Kronecker decomp & inverse (`main.tex:576-588, 660`) | `modAddUnitary`, `modSubUnitary`, `modSubUnitary_eq_conjTranspose`, `modAddMatrix_binary_decomp`, `modAddPowTwo_eq_blockMatrix`, `modAddPowTwo_eq_kronecker`, `modAdd_binary_factor_count_le` |
| §3.3 Threshold comparator $[> Q]$, double-flip guard & Fig. 4 (`eqn:dq`, `main.tex:594-618`) | `gtComparatorUnitary`, `gtComparatorUnitary_eval_ket`, `cnot_then_controlled_gtComparator`, `gtComparator_mcx_count_le`, `figure4_gtComparator_nine` |
| §3.3 Full 6-register circuit $U_E$ & overflow width $K$ (`main.tex:534, 650-692`) | `UEState`, `uePerm`, `ueUnitary`, `uePerm_correct`, `ueUnitary_eval_ket_feasible`, `capacity_add_maxDemand_lt_two_pow`, `demandQubits_le_iff` |
| §3.4 Partialized & Trotterized Mixers (`main.tex:709-746`) | `normPartialSwapHamiltonian_mulVec_ket`, `partialSwapHamiltonian_mulVec_ket`, `partialSwapHamiltonian_discrepancy_self`, `completeMixerHamiltonian`, `ringMixerHamiltonian`, `partializedMixer_preserves_feasible`, `trotterPartializedMixer_preserves_feasible`, `trotterSwapPairs_length_le`, `cvrpUE_partializedAOA_feasibilityRatio_eq_one`, `cvrpUE_trotterPartializedAOA_feasibilityRatio_eq_one` |
| §3.4 Grover Mixer & equal-cost symmetry (`main.tex:702, 749-766`) | `groverMixer`, `groverMixer_eq_reflection`, `groverMixer_eq_conj_zero_phase`, `groverMixer_preserves_feasible`, `groverAOA_equal_cost_equal_amplitude`, `groverAOA_equal_cost_equal_prob`, `cvrpUE_groverAOA_end_to_end` |
| §3.5 Qubit & gate complexity (`main.tex:190, 527, 773-778`) | `totalQubits_eq_ge_three`, `card_ueState_eq_two_pow_totalQubits`, `literalQubitFormula_discrepancy`, `card_threeBodyTerms`, `costThreeBodyFourierCoeff_eq`, `threeBodyTerms_exceed_quadratic`, `totalCircuitGateCostModel_bound` |
| §4 Evaluation metrics & $P1$ vehicle-count obstruction (`main.tex:697, 804-869`) | `feasibilityRatio`, `aoaState_feasibilityRatio_eq_one`, `expectedEnergy`, `optimalityRatio`, `optimalityGap`, `optimalityGap_nonneg`, `optimalityGap_eq_zero_iff_optimalityRatio_eq_one`, `p1Style_three_routes_beat_two_routes`, `joint_witness_nondegenerate_3` |

## Formalization Notes

During formalization of `arXiv:2308.08785`, five localized formula discrepancies were identified in the compiled LaTeX source (`main.tex`). In each case the underlying algorithm and main conclusions remain valid once the local notation or typo is repaired; we provide both a compiling counterexample theorem for the literal printed expression (under the standard Lean axioms) and the repaired formalization used downstream.

1. **Final-return index in `eqn:cx1` (`main.tex:507`, `arXiv:2308.08785`)**:
   * The printed equation writes the final return-to-depot term as $\sum_{i=1}^N w_{i0} x_{N-1, i}$ (using the penultimate time step $N - 1$ instead of the final time step $N$).
   * **Counterexample**: `Papers.arxiv_2308_08785.literalReformulatedCost_discrepancy_last_step` exhibits a concrete 2-customer instance and feasible encoding where the literal formula differs from Algorithm 1's cost `encodingCost` (while the double-sum issue below does not yet trigger at $N = 2$).
   * **Repair**: `Papers.arxiv_2308_08785.reformulatedCost` uses the final step $N$ (`⟨N - 1, _⟩` in 0-based indexing) and agrees identically with Algorithm 1 (`Papers.arxiv_2308_08785.reformulatedCost_eq_encodingCost`).

2. **Double sum in depot-return term `eqn:cx3` (`main.tex:509`, `arXiv:2308.08785`)**:
   * The printed equation writes $a_t \sum_{i, j = 1;\, i \neq j}^N (w_{i0} x_{t-1, i} + w_{0j} x_{t, j})$, which sums $w_{i0} x_{t-1, i}$ over all $N - 1$ choices of $j \neq i$ (and symmetrically $w_{0j} x_{t, j}$ over all $N - 1$ choices of $i \neq j$), multiplying every intermediate depot-return cost by $N - 1$ for $N \ge 3$.
   * **Counterexample**: `Papers.arxiv_2308_08785.literalReformulatedCost_discrepancy_double_sum` exhibits a concrete 3-customer unit-weight instance where every depot-return term is overcounted by a factor of $N - 1 = 2$.
   * **Repair**: Both the single-sum form `reformulatedCost` and the quadratic product form `reformulatedCostQuad` (multiplying by $x_{t-1, i} x_{t, j}$) eliminate the factor of $N - 1$ and match `encodingCost` identically (`reformulatedCostQuad_eq_reformulatedCost`, `reformulatedCost_eq_encodingCost`).

3. **Partial-swap action and ladder-operator normalization (`main.tex:717, 724`, `arXiv:2308.08785`)**:
   * Line 717 writes $H_{PS, \{i, j\}} |x_i, x_j\rangle = |x_i, x_j\rangle$ (missing the swapped ket $|x_j, x_i\rangle$), and line 724 defines $S^\pm = X \pm i Y$ without the standard factor of $\frac{1}{2}$, which rescales the 4-operator product $S^+ S^+ S^- S^-$ by $2^4 = 16$.
   * **Counterexample / exact evaluation**: `Papers.arxiv_2308_08785.partialSwapHamiltonian_mulVec_ket` and `Papers.arxiv_2308_08785.partialSwapHamiltonian_discrepancy_self` prove that for every $N \ge 2$, distinct rows $i \neq j$, and $x \in F_x$, the literal operator sends $|x\rangle$ to $16\,|\mathrm{swapRows}(x, i, j)\rangle \neq |x\rangle$.
   * **Repair**: `Papers.arxiv_2308_08785.normPartialSwapHamiltonian` uses the normalized ladder operators $\sigma^\pm = \frac{1}{2}(X \pm iY)$ and satisfies `normPartialSwapHamiltonian_mulVec_ket` ($H^{\mathrm{norm}}_{PS, \{i, j\}} |x\rangle = |\mathrm{swapRows}(x, i, j)\rangle$). Both the literal and normalized operators preserve the feasible subspace $F_x$ (`partialSwapHamiltonian_preserves_feasibleX`, `partializedMixer_preserves_feasible`).

4. **Sign before $K$ in the total qubit count formula (`main.tex:773`, `arXiv:2308.08785`)**:
   * Line 773 prints the 6-register qubit total as $2N^2 - \lceil \log_2(Q + \max(q) + 1) \rceil - 2$, subtracting the demand register width $K$ instead of adding it to the remaining registers $N^2 + (N - 1) + (N - 1) + N(N - 2) = 2N^2 - 2$.
   * **Counterexample**: `Papers.arxiv_2308_08785.literalQubitFormula_discrepancy` proves that for every $N \ge 3$ and every `CVRPInstance N`, the actual 6-register sum `totalQubits inst` exceeds `literalQubitFormula N inst` by $2K$ (and concretely $18$ vs. $14$ on a 3-customer unit-demand instance with $Q = 1, K = 2$).
   * **Repair**: `Papers.arxiv_2308_08785.totalQubits_eq_ge_three` establishes the exact total $2N^2 + K - 2$, and `card_ueState_eq_two_pow_totalQubits` certifies $|\mathrm{UEState}\; N\; K| = 2^{2N^2 + K - 2}$.

5. **Cubic 3-body Pauli-$Z$ term count in $e^{-i\gamma H_{\mathcal{C}}}$ (`main.tex:527, 778`, `arXiv:2308.08785`)**:
   * Line 527 states that $e^{-i\gamma H_{\mathcal{C}}}$ decomposes into $\mathcal{O}(N^2)$ gates (and line 778 bounds the phase-separation layer by $\mathcal{O}(N^2 (\log_2 Q)^2)$). However, substituting $b = \frac{1}{2}(I - Z)$ into `eqn:cx2` (`main.tex:508`) generates $N(N - 1)^2 = \Theta(N^3)$ distinct 3-body Pauli-$Z$ strings $Z_{a_m} Z_{x_{m, i}} Z_{x_{m+1, j}}$ ($0 \le m \le N - 2$, $i \neq j$).
   * **Counterexample / exact Fourier proof**: `Papers.arxiv_2308_08785.costThreeBodyFourierCoeff_eq` proves that every one of the $N(N - 1)^2$ 3-body strings has exact Walsh–Hadamard coefficient $w_{i, j} / 8$, and `Papers.arxiv_2308_08785.threeBodyTerms_exceed_quadratic` proves that all $N(N - 1)^2$ coefficients are strictly positive whenever inter-customer weights are positive and exceed $C N^2$ for every constant $C$ at $N = C + 3$.
   * **Preservation of overall complexity**: Because the mixer already contributes $\mathcal{O}(N^3)$ gates, the combined depth-$p$ circuit complexity $\mathcal{O}(p N^2 (N + K^2))$ stated in the abstract (`main.tex:190`) remains valid (`Papers.arxiv_2308_08785.totalCircuitGateCostModel_bound`).
