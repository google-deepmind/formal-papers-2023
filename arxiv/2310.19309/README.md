# Formalization of "A simple quantum algorithm to efficiently prepare sparse states" (`arXiv:2310.19309`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the algorithms, correctness proofs, gate decompositions, and
quantum/classical complexity bounds in *A simple quantum algorithm to efficiently prepare sparse
states* (`arXiv:2310.19309`) by Debora Ramacciotti, Andreea-Iulia Lefterovici, and Antonio F.
Rotundo.

All theoretical results in Sections 2, 3, 4, Appendix A, and Appendix B are formalized
unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on top
of `CslibFrontier`'s quantum circuit framework (`Cslib.Quantum.Qubits`, `Cslib.Quantum.Gate`,
`Cslib.Quantum.Circuit`, `Cslib.Quantum.embedState`, `Cslib.Quantum.Circuit.mapWires`) and
`Mathlib`. Empirical Monte Carlo plots (Figs. 3–5 and 7 in `main.tex`) are numerical benchmarks
outside formal proof scope.

## Source & Attribution

- **Title**: *A simple quantum algorithm to efficiently prepare sparse states*
- **Author(s)**: Debora Ramacciotti, Andreea-Iulia Lefterovici, Antonio F. Rotundo
- **Copyright**: Copyright © 2023 Debora Ramacciotti, Andreea-Iulia Lefterovici, Antonio F. Rotundo (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.19309 (`arXiv:2310.19309v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live in `namespace Papers.arxiv_2310_19309` and are re-exported by
[`Papers/arxiv_2310_19309/`](Papers/arxiv_2310_19309/):

- [`Gates.lean`](Papers/arxiv_2310_19309/Gates.lean): MSB-first binary indexing (`bitsToNat`, `natToBits`, `bitsEquivFin`),
  Hamming weight (`hammingWeight`), standard single-qubit gates (`gateRy`, `gateRz`, `gatePhase`,
  `gatePhaseRy`), Footnote 3 non-unitarity witness (`footnote3RyMatrix_not_mem_unitaryGroup`),
  elementary gate set (`ElementaryGateSet = {1-qubit, CNOT, Toffoli}`) and counters
  (`oneQubitCount`, `cnotCount`, `toffoliCount`, `weightedCost`), and the exact 2-CNOT / 4-1-qubit
  decomposition `ctrlPhaseRyCircuit`.
- [`MultiControlled.lean`](Papers/arxiv_2310_19309/MultiControlled.lean): clean ancilla-assisted `k`-controlled
  `P(φ) · R_y(θ)` (`multiCtrlPhaseRyCircuit`) and `C^k X` (`multiCtrlNotCircuit`) circuit
  decompositions with exact Toffoli, CNOT, and 1-qubit gate counts (`main.tex:299-301, 607-609`).
- [`GroverRudolph.lean`](Papers/arxiv_2310_19309/GroverRudolph.lean): Section 2 coarse-graining (`coarseGrain`), angle and
  phase formulas (`grAngle`, `grPhase`), dictionary-driven Grover–Rudolph circuit
  (`groverRudolphCircuit`), universal correctness (`groverRudolphCircuit_eval_zero`), dense
  `FindAngles` (`O(n 2^n)` quantum / `O(2^n)` classical), and the worked 3-qubit example
  (`examplePsi_groverRudolph_prepares`).
- [`SparseGR.lean`](Papers/arxiv_2310_19309/SparseGR.lean): Section 3 sorted sparse vectors (`SparseVector`), linear-time
  `FindSparseAngles` (`sparseCoarseStep`, `findSparseAnglesLayer`), sparsity preservation
  (`d_k ≤ d`), `O(d n)` classical preprocessing (`findSparseAngles_classicalOps_le`), and `O(d n^2)`
  quantum gate complexity (`sparseGroverRudolph_correct`, `sparseGroverRudolph_length_le`).
- [`CycleCircuit.lean`](Papers/arxiv_2310_19309/CycleCircuit.lean): Appendix B cycle-implementation circuits (`alg:cycle`,
  Eq. (11) / `eq:cost_perm`), literal `M`-step ancilla-entanglement counterexample
  (`cycleCircuitLiteral_leaves_ancilla_one`, `cycleCircuitLiteral_fig8_counterexample`), repaired
  `(M + 1)`-step `cycleCircuit`, exact gate counts bounded by Eq. (11) (`eq:cost_perm`), and `O(M n)` scaling.
- [`PermutationGR.lean`](Papers/arxiv_2310_19309/PermutationGR.lean): Section 4 `SparsePerm` (`sparsePermCycles`),
  disjointness and exact mapping `i ↦ λ_i` (`permOfCycles_sparsePermCycles_apply`), total
  cycle-length bound `∑ M_k ≤ 2 d` with exact equality characterization
  (`sparsePermCycles_sum_lengths_le`, `sparsePermCycles_sum_lengths_eq_two_mul_iff`), and
  `PermGR` (`permGRCircuit`) correctness with `O(d n)` quantum and classical complexity
  (`permGRCircuit_correct`, `permGRCircuit_length_le`, `permGR_classicalWork_le`).
- [`OptimizeAngles.lean`](Papers/arxiv_2310_19309/OptimizeAngles.lean): Appendix A ternary control patterns
  (`ControlPattern`), unitary soundness of gate merging (`patternCtrlUnitary_merge`), literal
  Algorithm 6 counterexample (`optimizeAnglesLiteral_iters_eq_sub`,
  `optimizeAnglesLiteral_counterexample_cube2`), and the level-by-level batched repair
  (`optimizeAnglesBatched`) achieving `≤ ⌊log₂ d⌋` rounds and `O(d n^2)` work.

## Formalized Results

| Source reference (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2310_19309` | Summary |
| :--- | :--- | :--- |
| Sec. 2, Eq. (2)–(5), Alg. 1–2 (`L78-171`) | `coarseGrain`, `grAngle`, `grPhase`, `groverRudolphCircuit_eval_zero`, `denseGroverRudolph_correct`, `denseGroverRudolph_length_le`, `findAngles_totalEntries` | Exact state preparation `(e^{iθ}/‖ψ‖)|ψ⟩` with `O(n 2^n)` gates and `2^n - 1` classical entries |
| Sec. 2, Worked example (`L177-229`) | `examplePsi`, `examplePsi_norm`, `examplePsi_groverRudolph_prepares` | Exact preparation of `√(1/3)\|001⟩ + √(2/3)\|110⟩` with `θ^{(0)} = 2 arccos(√(1/3))` |
| Sec. 3, Controlled gate counts (`L299-301`) | `multiCtrlPhaseRyCircuit_eval_ket`, `multiCtrlPhaseRyCircuit_toffoliCount`, `multiCtrlPhaseRyCircuit_cnotCount`, `multiCtrlPhaseRyCircuit_oneQubitCount` | `k - 1` clean ancillas, `2(k - 1)` Toffoli, `2` CNOT, `4 + 2(k - \|p\|)` 1-qubit gates |
| Sec. 3, Alg. 3 (`L231-285`) | `SparseVector`, `sparseCoarseVector_sparsity_le`, `findSparseAngles_classicalOps_le`, `sparseGroverRudolph_correct`, `sparseGroverRudolph_toffoliCount_le`, `sparseGroverRudolph_length_le` | Sparsity `d_k ≤ d`, `O(d n)` classical work, exact preparation with `≤ d(2n^2 + 6n)` (`O(dn^2)`) gates |
| Sec. 4, Alg. 4 (`L330-367`) | `sparsePermCycles`, `sparsePermCycles_disjoint`, `permOfCycles_sparsePermCycles_apply`, `sparsePermCycles_sum_lengths_le`, `sparsePermCycles_sum_lengths_eq_two_mul_iff` | Disjoint cycles mapping `i ↦ λ_i`, `∑ M_k ≤ 2d` with equality iff `∀ i < d, d ≤ λ_i` |
| Sec. 4, Alg. 5 (`L372-394`) | `permGRCircuit`, `permGRCircuit_isOver`, `permGRCircuit_correct`, `permGRCircuit_length_le`, `permGR_classicalWork_le` | Exact preparation using `≤ 38 d n` (`O(d n)`) elementary gates and `≤ 7 d n` (`O(d n)`) classical steps |
| App. A, Alg. 6 (`L444-516`) | `patternCtrlUnitary_merge`, `optimizeAnglesLiteral_preserves_unitary`, `optimizeAnglesLiteral_counterexample_cube2`, `optimizeAnglesBatched_preserves_unitary`, `optimizeAnglesBatched_rounds_le_log`, `optimizeAnglesBatched_ops_le` | Merging unitary soundness; `3 > ⌊log₂ 4⌋` single-merge counterexample; batched repair in `≤ ⌊log₂ d⌋` rounds and `≤ 2 d k^2` work |
| App. B, Alg. 7, Eq. (11) (`L564-627`) | `cycleCircuitLiteral_fig8_counterexample`, `cycleCircuit_eval_ket`, `cycleCircuit_eval_embedState`, `cycleCircuit_toffoliCount`, `cycleCircuit_weightedCost_le_eq8`, `cycleCostEq8_le_linear`, `cycleCircuit_length_le` | Literal `M`-step ancilla witness; repaired `(M + 1)`-step cycle circuit matching Eq. (11) (`eq:cost_perm`; named `cycleCostEq8` in Lean) and `O(M n)` scaling |

## Formalization Notes

During formalization of `arXiv:2310.19309`, the following minor discrepancies between prose,
pseudocode, and equations in `main.tex` were clarified and accompanied by compiling Lean 4
witnesses and repairs under standard Lean axioms:

1. **Single-qubit `R_y(θ)` convention (Footnote 3, `main.tex:109`), half-angle notation (`main.tex:95`), and example typo (`main.tex:219`)**:
   Footnote 3 states `R_y(θ)|0⟩ = cos(θ/2)|0⟩ + i sin(θ/2)|1⟩` and
   `R_y(θ)|1⟩ = cos(θ/2)|0⟩ - i sin(θ/2)|1⟩`. The witness
   `Papers.arxiv_2310_19309.footnote3RyMatrix_not_mem_unitaryGroup` verifies that this matrix is
   not unitary (at `θ = 0`, the `(0, 0)` entry of `M M†` is `2 ≠ 1`). Using the standard unitary
   `R_y(θ) = [[cos(θ/2), -sin(θ/2)], [sin(θ/2), cos(θ/2)]]` (`gateRy`) reconciles `eq:recursion`
   (with half-angle `θ/2`), `eq:angles_phases` (`θ = 2 arccos(…)`), `eq:layer_k`, and the worked
   3-qubit example (`main.tex:219` prints `2 cos(1/√3)` for `2 arccos(1/√3)`, verified in
   `examplePsi_groverRudolph_prepares`). Likewise, `eq:coarse_grained_state` (`main.tex:87`) uses
   `arg(z)` for the unit complex phase `exp(i arg(z))` whereas `eq:angles_phases` (`main.tex:103`)
   uses the real phase angle `arg(z)`.
2. **Loop bounds and odd-only branch in `FindAngles` / `FindSparseAngles` (`main.tex:148, 260, 272-279, 300`)**:
   Algorithms 2 and 3 (`main.tex:148, 260`) write `k = n - 1, …, 1`, omitting the `k = 0` layer
   used by Algorithm 1 (`main.tex:120, 128`); our formalization includes `k = 0`. In Algorithm 3
   (`main.tex:272-278`), when a lone odd entry `2p + 1` occurs without `2p`, forwarding the complex
   amplitude `φ^{(k+1)}_l` verbatim while also evaluating `eq:angles_phases` would apply its phase
   twice; `sparseCoarseStep` follows `eq:coarse_grained_state` (`ψ^{(k)}_p = ‖v‖`, `θ = π`,
   `φ = arg(v)`), yielding exact agreement with `coarseGrain` (`sparseCoarseVector_toState`). At
   `main.tex:300`, the 1-qubit gate count for a `k`-controlled gate is `4 + 2(k - |x|)` (printed
   as `4 + 2(n - |x|)`), proved in `multiCtrlPhaseRyCircuit_oneQubitCount`.
3. **Final ancilla-uncomputation step in Algorithm 7 (`alg:cycle`, `main.tex:585-604` vs. `main.tex:609, 621`)**:
   The `for` loop in Algorithm 7 (`k = 0, …, M - 1`) executes `M` ancilla flips and omits the
   `(M + 1)`-th ancilla flip on `x_M ≡ x_0` needed to reset the flag ancilla for the last cycle
   element `x_{M-1}`. Both `cycleCircuitLiteral_leaves_ancilla_one` and the concrete Fig. 8 witness
   `cycleCircuitLiteral_fig8_counterexample` (`n = 3, c = (0, 1, 2)`) prove that the literal
   `M`-step loop leaves `|x_{M-1}, 0⟩ ↦ |x_0, 1⟩`. Adding the `(M + 1)`-th ancilla flip on `x_0`
   — which is already counted in `main.tex:609` ("There will be `M + 1` of these terms") and
   Eq. (11) (`eq:cost_perm`, `main.tex:621`) — produces `cycleCircuit`, proved exact on all basis states and
   superpositions (`cycleCircuit_eval_ket`, `cycleCircuit_eval_embedState`) with cost bounded by
   Eq. (11) (`eq:cost_perm`, `cycleCircuit_weightedCost_le_eq8`).
4. **While-loop iteration count in Algorithm 6 (`alg:optimize_angles`, `main.tex:473-516`)**:
   In the literal pseudocode of `Mergeable` (`main.tex:485-502`), `Return True` exits immediately
   after a single merge, reducing `|D|` by `1` per `while`-loop iteration
   (`optimizeAnglesLiteral_iters_eq_sub`). Consequently, the claim at `main.tex:513-515` that the
   `while` loop takes at most `log d` repetitions does not hold for the literal single-merge loop:
   `optimizeAnglesLiteral_counterexample_cube2` proves that on the 4-entry 2-qubit cube
   `{00, 01, 10, 11}` with equal angles, literal Algorithm 6 requires `3 > ⌊log₂ 4⌋ = 2` iterations.
   Formalizing the level-by-level greedy batch pass suggested by the prose halving argument at
   `main.tex:513-515` (`batchMergePass`, `optimizeAnglesBatched`) preserves the exact layer unitary
   (`optimizeAnglesBatched_preserves_unitary`) while strictly halving the active dictionary each
   round, proving the `≤ ⌊log₂ d⌋` round bound (`optimizeAnglesBatched_rounds_le_log`) and an
   `O(d n^2)` classical work bound (`optimizeAnglesBatched_ops_le`).
5. **Minor indexing/notation notes in Algorithm 4 (`main.tex:321-357`)**:
   Locations lie in `{0, …, N - 1}` (printed `{0, …, N}` at `main.tex:321`), and line 350 writes
   `C` for the cycle list `P`. Strict increasing order of `λ` (`main.tex:322`) guarantees
   `i ≤ λ_i` (`self_le_getElem_of_pairwise_lt`) and ensures termination of the cycle-tracing loop.
