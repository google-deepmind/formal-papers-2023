# Shallower CNOT Circuits on Realistic Quantum Hardware (`arXiv:2303.07302`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Shallower CNOT circuits on realistic quantum hardware*
- **Author(s)**: Timothée Goubault de Brugière, Simon Martiel
- **Copyright**: Copyright © 2023 Timothée Goubault de Brugière, Simon Martiel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.07302 (`arXiv:2303.07302v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This package formalizes Timothée Goubault de Brugière and Simon Martiel's paper
*"Shallower CNOT circuits on realistic quantum hardware"* (`arXiv:2303.07302`) in Lean 4 under
standard Lean axioms. Every declaration lives in `namespace Papers.arxiv_2303_07302`.

**Formalized results (`0` `sorry`, standard Lean axioms):**

- **Section 2.1 (Quantum Circuit Semantics):** `CNOTCircuit` over `SimpleGraph V` and its exact
  unitary embedding into `Cslib.Quantum.Circuit` (`CslibFrontier.Computability.Circuit.Quantum`),
  proving `|x⟩ ↦ |C.toMatrix *ᵥ x⟩` (`QuantumBridge.lean`).
- **Section 2.2 (Theorem 1):** Kutin–Moulton–Smithline LNN CNOT synthesis in depth `≤ 5n` on
  `SimpleGraph.pathGraph n`, plus all-to-all synthesis in depth `≤ 2n + 6` on `⊤` (`KutinLNN.lean`,
  `SortingNetwork.lean`, `UPLDecomposition.lean`).
- **Section 3 (Algorithms 1 & 2):** Tuned `UPL` decomposition (`exists_upl_decomposition`,
  `exists_upw_decomposition`) and the general block synthesis algorithm achieving depth
  `≤ m * (d₁ + d₂) + d*` (`BlockFramework.lean`).
- **Section 4.1 (Small-Block Exhaustive Bounds):** Column-operation invariance
  (`solvesProblem1_of_mul_right`, `solvesProblem2_iff_canonical`) and kernel-verified exact
  Problem 1–3 bounds for the topologies used in the paper's propositions and grid results:
  - `Width-2 ladder` (`width2LadderPair`): Problem 1 `≤ 4`, Problem 2 `≤ 4`, Problem 3 `≤ 3`
    (`SmallBlocksBase.lean`).
  - `Width-2 ladder + diagonals` (`width2LadderDiagPair`): Problem 1 `≤ 3`, Problem 2 `≤ 4`
    (`SmallBlocks4Q.lean`).
  - `Grid` (`grid2x4Pair`): Problem 1 `≤ 7` (`SmallBlocksGrid.lean`), Problem 2 `≤ 9`
    (`SmallBlocksP2.lean`), Problem 3 `≤ 20` (`SmallBlocksBase.lean`).
  - `Grid + diagonals` (`grid2x4DiagPair`): Problem 1 `≤ 6` (`SmallBlocksDiag.lean`),
    Problem 2 `≤ 9` (`SmallBlocksP2.lean`), Problem 3 `≤ 14` (`KutinLNN.lean`).
  - Altered-grid vertical strip-turn (`alteredGridDiagTurnPair`): Problem 1 `≤ 6`
    (`SmallBlocksTurn.lean`).
  - *(Note on Table 2 / Table 3 auxiliary rows: the six intermediate benchmark architectures
    Width-3 ladder, Width-3 ladder + diagonals, 3-qubit all-to-all, Width-4 ladder, Width-4 ladder
    + diagonals, and 4-qubit all-to-all are empirical small-block rows not invoked by any numbered
    Theorem, Proposition, or Property; the general `p`-qubit all-to-all architecture for all `p` is
    formalized unconditionally in Properties 1–4 and Theorems 2–3.)*
- **Section 4.2 (Propositions 1, 2, and 3):** General layout-combining theorem
  (`block_combined_synthesis_depth`, `CombinedLayouts.lean`), **Proposition 1** (`≤ 15n/4 + 23` on
  `2 × 2L` grid), **Proposition 2** (`≤ 15n/4 + 23` on altered `2L × 2K` grid with `2L - 2` extra
  edges), and **Proposition 3** (`≤ 7n/2 + 17` on altered `2L × 2K` grid with strip diagonals and
  `2L - 2` extra edges), plus Table 3 grid/ladder bounds and non-degenerate witnesses
  (`GridLayouts.lean`).
- **Section 4.3 (Properties 1–4 and Theorems 2–3):** Steinitz depth-1 pivot selection, Kőnig
  bipartite matching decomposition, Maslov–Yang half-weight balancing, **Properties 1–4**, and
  **Theorems 2–3** (`AllToAllZeroing.lean`, `AllToAllBlocks.lean`).

## Module Map

| Module | Role |
| :--- | :--- |
| `Papers/arxiv_2303_07302/Defs.lean` | `CNOTGate`, `CNOTLayer`, `CNOTCircuit`, `Synthesizes`, `SolvesProblem1/2/3`, hardware graphs |
| `Papers/arxiv_2303_07302/QuantumBridge.lean` | Unitary semantics bridge to `Cslib.Quantum.Circuit` (`CslibFrontier`) |
| `Papers/arxiv_2303_07302/UPLDecomposition.lean` | Algorithm 2 (`exists_upl_decomposition`, `exists_upw_decomposition`) |
| `Papers/arxiv_2303_07302/SortingNetwork.lean` | Odd-even transposition sorting network (`permSort_eq_id`, `blockSort_eq_blockFinset`) |
| `Papers/arxiv_2303_07302/KutinLNN.lean` | Theorem 1 (`kutin_lnn_depth`) and all-to-all `2n + 6` synthesis (`solvesProblem3_top`) |
| `Papers/arxiv_2303_07302/BlockFramework.lean` | Algorithm 1 (`block_synthesis_depth`), Invariants 3–4, column invariance |
| `Papers/arxiv_2303_07302/CombinedLayouts.lean` | Section 4.2 layout-combining theorem (`block_combined_synthesis_depth`) |
| `Papers/arxiv_2303_07302/AllToAllZeroing.lean` | Depth-1 Steinitz, Kőnig matching, Maslov–Yang matrix balancing |
| `Papers/arxiv_2303_07302/AllToAllBlocks.lean` | Section 4.3 Properties 1–4 and Theorems 2–3 |
| `Papers/arxiv_2303_07302/SmallBlocksBase.lean` | `grid2x2Graph`, `width2LadderPair` P1/P2, `solvesProblem3_complete2`, `solvesProblem3_grid2x2` |
| `Papers/arxiv_2303_07302/SmallBlocks4Q.lean` | `width2LadderDiagPair` P1/P2, `CNOTCircuit.flipGates`, `M4`/`R4` reflection engine |
| `Papers/arxiv_2303_07302/SmallBlocksP2.lean` | `grid2x4Pair_solvesProblem2`, `grid2x4DiagPair_solvesProblem2` (`≤ 9`; table in `SmallBlocksP2Data.lean`) |
| `Papers/arxiv_2303_07302/SmallBlocksP1Base.lean` | `M8` pure-`Nat` engine, `IsRCEF8`, `solvesP1At_of_opCodeList` (internal) |
| `Papers/arxiv_2303_07302/SmallBlocksP1Split.lean` | `SplitSpec`, depth-2 `H_top × H_bot` circuit, `exists_h_reduce_rcef8`, pair-swap lemmas (internal) |
| `Papers/arxiv_2303_07302/SmallBlocksP1Engine.lean` | Shared packed-stream verifier and `solvesProblem1_of_p1Engine` (internal) |
| `Papers/arxiv_2303_07302/SmallBlocksTurn.lean` | `alteredGridDiagTurnPair_solvesProblem1` (`≤ 6`; shards `SmallBlocksTurn{Common,Data0..2,S0..S3}.lean`) |
| `Papers/arxiv_2303_07302/SmallBlocksGrid.lean` | `grid2x4Pair_solvesProblem1` (`≤ 7`; shards `SmallBlocksGrid{Common,Data0..2,S0..S3}.lean`) |
| `Papers/arxiv_2303_07302/SmallBlocksDiag.lean` | `grid2x4DiagPair_solvesProblem1` (`≤ 6`; shards `SmallBlocksDiag{Common,Data0..1,S0..S3}.lean`) |
| `Papers/arxiv_2303_07302/GridLayouts.lean` | Propositions 1–3, Table 3 grid/ladder bounds, non-degenerate witnesses |
| `Papers/arxiv_2303_07302/` | Public umbrella exporting all mathematical modules |

## Fidelity Table

| Source label (file:line) | Lean declaration(s) | Hypotheses: source vs Lean | Conclusion: source vs Lean | Definitions used | Fidelity rules checked | Verdict |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Section 2.1 (`main.tex:137-199`) | `CNOTCircuit.toQuantumCircuit_eval_ket`, `CNOTCircuit.toQuantumCircuit_run`, `Synthesizes.exists_quantumCircuit` | Source: any connectivity-constrained CNOT circuit on `n` qubits and basis state `x`. Lean: `{n : ℕ} {G : SimpleGraph (Fin n)} (C : CNOTCircuit G) (x : Fin n → Bool)`. Exact 1:1 match. | Source: quantum CNOT circuit maps computational basis state `\|x⟩` to `\|Ax⟩` where `A` is the `GF(2)` linear operator. Lean: `eval C.toQuantumCircuit (ket x) = ket (vecToBool (C.toMatrix *ᵥ boolToVec x))` and `IsOver {⟨2, Gate.cnot⟩}`. | Canonical `Cslib.Quantum.Circuit`, `Cslib.Quantum.Gate.cnot`, `Cslib.Quantum.ket`, `Matrix (Fin n) (Fin n) (ZMod 2)`. | Verified genuine unitary matrix semantics from `CslibFrontier` with zero surrogate gates; standard Lean axioms. | `FAITHFUL` |
| Theorem 1 (`main.tex:338-340`) | `kutin_lnn_depth` | Source: any `n`-qubit linear reversible operator on LNN (`n : ℕ`). Lean: `(n : ℕ) (A : Matrix (Fin n) (Fin n) (ZMod 2)) (hA : IsUnit A)`. Exact 1:1 match. | Source: executable in CNOT depth at most `5n` on LNN. Lean: `Synthesizes (SimpleGraph.pathGraph n) (5 * n) A`. | Canonical `SimpleGraph.pathGraph`, `Matrix`, `IsUnit`, `ZMod 2`, `CNOTCircuit`, `Synthesizes`. | Verified 0 smuggled binders, handles `n = 0` cleanly, uses Invariants 1–2 and odd-even sorting network (`SortingNetwork.lean`). | `FAITHFUL` |
| Algorithm 1 & Sec. 3 (`main.tex:349-660`) | `block_synthesis_depth` | Source: `m` blocks of `p` qubits supporting Problems 1, 2, 3 in depths `d₁, d₂, d*`, invertible `A`. Lean: `{m p d₁ d₂ dStar : ℕ} {G : SimpleGraph (Fin m × Fin p)}`, `HasPairProblem1 G d₁`, `HasPairProblem2 G d₂`, `HasBlockProblem3 G dStar`, `IsUnit A`. | Source: depth at most `m (d₁ + d₂) + d*`. Lean: `Synthesizes G (m * (d₁ + d₂) + dStar) A`. | `HasPairProblem1`, `HasPairProblem2`, `HasBlockProblem3`, `BlockInvariant3`, `BlockInvariant4`, `Synthesizes`. | Verified per-pair embedding generality (covers both uniform and snake-turn hardware), zero smuggled hypotheses, handles `m = 0`. | `FAITHFUL` |
| Algorithm 2 (`main.tex:662-717`) | `exists_upl_decomposition`, `exists_upw_decomposition` | Source: `n > 0`, `A ∈ GL_n(𝔽₂)`. Lean: `{n : ℕ} (A : Matrix (Fin n) (Fin n) (ZMod 2)) (hA : IsUnit A)` (generalizes to `n = 0`). | Source: `A = U P L` (`U` unit upper, `P` permutation, `L` unit lower) and `A = (U P') W` (`W` unit NW triangular). Lean: exact existential factorization over `ZMod 2`. | `IsUnitUpperTriangular`, `IsUnitLowerTriangular`, `IsUnitNWTriangular`, `permMatrix`. | Verified holds for all `n : ℕ` including `n = 0`, constructive Gaussian elimination over `ZMod 2`. | `GENERALIZES` |
| Table 2–3 Width-2 ladder (`main.tex:856, 929`) | `width2LadderPair_solvesProblem1`, `width2LadderPair_solvesProblem2`, `width2Ladder_depth`, `width2Ladder_depth_real` | Source: `2 × m` grid (`n = 2m`), invertible `A`. Lean: `(m : ℕ) (A : Matrix (Fin 2 × Fin m) (Fin 2 × Fin m) (ZMod 2)) (hA : IsUnit A)`. | Source: Problem 1 `≤ 4`, Problem 2 `≤ 4`, total depth `≤ 4n + O(1)`. Lean: exact `8 * m + 3` and `(C.depth : ℝ) ≤ 4 * (2 * m) + 3`. | `gridGraph`, `width2LadderPair`, `SolvesProblem1`, `SolvesProblem2`, `SolvesProblem3`. | Kernel-verified exhaustive search on all `4 × 2` RCEF and `2 × 2` canonical instances; explicit constant `3`. | `FAITHFUL` |
| Table 2–3 Width-2 ladder + diag (`main.tex:861, 931`) | `width2LadderDiagPair_solvesProblem1`, `width2LadderDiagPair_solvesProblem2`, `width2LadderDiag_depth`, `width2LadderDiag_depth_real` | Source: `2 × m` grid with diagonals (`n = 2m`), invertible `A`. Lean: `(m : ℕ) (A : Matrix (Fin 2 × Fin m) (Fin 2 × Fin m) (ZMod 2)) (hA : IsUnit A)`. | Source: Problem 1 `≤ 3`, Problem 2 `≤ 4`, total depth `≤ 7n/2 + O(1)`. Lean: exact `7 * m + 3` and `(C.depth : ℝ) ≤ (7 / 2) * (2 * m) + 3`. | `gridDiagGraph`, `width2LadderDiagPair`. | Derived from `allToAll_solvesProblem1_linear 2` and `allToAll_solvesProblem2_linear 2`; explicit constant `3`. | `FAITHFUL` |
| Table 2–3 Grid (`main.tex:892, 944`) | `grid2x4Pair_solvesProblem1`, `grid2x4Pair_solvesProblem2`, `grid_depth`, `grid_depth_real` | Source: `2L × 2K` grid (`n = 4LK`), invertible `A`. Lean: `(L K : ℕ)`, `IsUnit A` on `Fin (2 * L) × Fin (2 * K)`. | Source: Problem 1 `≤ 7`, Problem 2 `≤ 9`, total depth `≤ 4n + O(1)`. Lean: exact `16 * L * K + 20` and `(C.depth : ℝ) ≤ 4 * (4 * L * K) + 20`. | `gridGraph`, `grid2x4Pair`, `grid2x2Graph`, `gridSnakeEquiv`. | Kernel-verified across all `200,787` Problem 1 subspaces and `65,536` Problem 2 matrices; explicit constant `20`. | `FAITHFUL` |
| Table 2–3 Grid + diag (`main.tex:897, 946`) | `grid2x4DiagPair_solvesProblem1`, `grid2x4DiagPair_solvesProblem2`, `gridDiag_depth`, `gridDiag_depth_real` | Source: `2L × 2K` grid with diagonals (`n = 4LK`), invertible `A`. Lean: `(L K : ℕ)`, `IsUnit A` on `Fin (2 * L) × Fin (2 * K)`. | Source: Problem 1 `≤ 6`, Problem 2 `≤ 9`, total depth `≤ 15n/4 + O(1)`. Lean: exact `15 * L * K + 14` and `(C.depth : ℝ) ≤ (15 / 4) * (4 * L * K) + 14`. | `gridDiagGraph`, `grid2x4DiagPair`, `gridSnakeEquiv`. | Kernel-verified across all `200,787` Problem 1 subspaces (with pair-swap symmetry) and `65,536` Problem 2 matrices; explicit constant `14`. | `FAITHFUL` |
| Proposition 1 (`main.tex:977-979`, `prop:ladder_2`) | `proposition1_ladder2_depth`, `proposition1_ladder2_depth_real`, `witness_proposition1_nondegenerate` | Source: `2 × 2L` grid (`n = 4L`), any `n`-qubit linear reversible operator. Lean: `(L : ℕ)`, `A : Matrix (Fin 2 × Fin (2 * L)) (Fin 2 × Fin (2 * L)) (ZMod 2)`, `hA : IsUnit A`. | Source: depth `≤ 15n/4 + O(1)`. Lean: exact `15 * L + 23` and `(C.depth : ℝ) ≤ (15 / 4) * (4 * L) + 23`. | `gridGraph`, `block_combined_synthesis_depth`, `grid2x4Pair_solvesProblem1`, `width2LadderPair_solvesProblem2`. | Verified non-degenerate 8-qubit witness `witness_proposition1_nondegenerate`; exact constant `23 = 20 + 3`. | `FAITHFUL` |
| Proposition 2 (`main.tex:1072-1074`) | `proposition2_alteredGrid_depth`, `proposition2_alteredGrid_depth_real`, `witness_proposition2_nondegenerate` | Source: `2L × 2K` grid (`n = 4LK`) with `2L - 2` additional strip-turn edges (`fig:extra_edges`), invertible `A`. Lean: `(L K : ℕ)`, `IsUnit A` on `alteredGridGraph L K`. | Source: depth `≤ 15n/4 + O(1)`. Lean: exact `15 * L * K + 23` and `(C.depth : ℝ) ≤ (15 / 4) * (4 * L * K) + 23`. | `alteredGridGraph`, `gridSnakeEquiv`, `block_combined_synthesis_depth`. | Verified exact `2L - 2` edge geometry matching TikZ `fig:extra_edges`, non-degenerate 16-qubit witness `witness_proposition2_nondegenerate`. | `FAITHFUL` |
| Proposition 3 (`main.tex:1077-1079`) | `proposition3_alteredGridDiag_depth`, `proposition3_alteredGridDiag_depth_real`, `alteredGridDiagTurnPair_solvesProblem1`, `witness_proposition3_nondegenerate` | Source: `2L × 2K` grid (`n = 4LK`) with strip diagonals and `2L - 2` additional edges (`fig:extra_edges`), invertible `A`. Lean: `(L K : ℕ)`, `IsUnit A` on `alteredGridDiagGraph L K`. | Source: depth `≤ 7n/2 + O(1)`. Lean: exact `14 * L * K + 17` and `(C.depth : ℝ) ≤ (7 / 2) * (4 * L * K) + 17`. | `alteredGridDiagGraph`, `alteredGridDiagTurnPair`, `grid2x4DiagPair`, `block_combined_synthesis_depth`. | Verified vertical strip-turn topology `alteredGridDiagTurnPair` (`≤ 6`) alongside horizontal `grid2x4DiagPair` (`≤ 6`), non-degenerate 16-qubit witness `witness_proposition3_nondegenerate`. | `FAITHFUL` |
| Property 1 (`main.tex:1108-1109`) | `allToAll_solvesProblem1_linear` | Source: `2p` qubits with all-to-all connectivity (`p : ℕ`). Lean: `(p : ℕ)`. | Source: Problem 1 solved in depth `≤ 1 + p`. Lean: `SolvesProblem1 (⊤ : SimpleGraph (Fin p ⊕ Fin p)) (1 + p)`. | `SolvesProblem1`, `⊤`, Steinitz depth-1 pivot + Kőnig matching (`AllToAllZeroing.lean`). | Verified for all `p : ℕ` including `p = 0`; zero totalization issues. | `FAITHFUL` |
| Property 2 (`main.tex:1117-1118`) | `allToAll_solvesProblem1_improved` | Source: `2p` qubits with all-to-all connectivity (`p : ℕ`). Lean: `(p : ℕ)`. | Source: Problem 1 solved in depth `≤ 3 + ⌊p/2⌋ + ⌈log₂ p⌉`. Lean: `SolvesProblem1 (⊤ : SimpleGraph (Fin p ⊕ Fin p)) (3 + p / 2 + Nat.clog 2 p)`. | `SolvesProblem1`, `Nat.clog`, Maslov–Yang balancing (`AllToAllZeroing.lean`). | Verified exact `Nat.clog 2 p = ⌈log₂ p⌉` for all `p : ℕ` (including `p = 0, 1`), matching `main.tex:1117`. | `FAITHFUL` |
| Property 3 (`main.tex:1129-1130`) | `allToAll_solvesProblem2_linear` | Source: `2p` qubits with all-to-all connectivity (`p : ℕ`). Lean: `(p : ℕ)`. | Source: Problem 2 solved in depth `≤ 2 + p`. Lean: `SolvesProblem2 (⊤ : SimpleGraph (Fin p ⊕ Fin p)) (2 + p)`. | `SolvesProblem2`, `⊤`. | Verified for all `p : ℕ` via canonical block-diagonalization and Kőnig matching. | `FAITHFUL` |
| Property 4 (`main.tex:1132-1133`) | `allToAll_solvesProblem2_improved` | Source: `2p` qubits with all-to-all connectivity (`p : ℕ`). Lean: `(p : ℕ)`. | Source: Problem 2 solved in depth `≤ 4 + ⌊p/2⌋ + ⌈log₂ p⌉`. Lean: `SolvesProblem2 (⊤ : SimpleGraph (Fin p ⊕ Fin p)) (4 + p / 2 + Nat.clog 2 p)`. | `SolvesProblem2`, `Nat.clog`, Maslov–Yang balancing. | Verified exact bound for all `p : ℕ` with zero junk values. | `FAITHFUL` |
| Theorem 2 (`main.tex:1141-1142`) | `allToAll_blockLine_depth_linear`, `allToAll_blockLine_depth_linear_real` | Source: `m` blocks of `p` qubits on a line (`n = m p`, `p > 0`), invertible `A`. Lean: integer form for all `m p : ℕ`, real form adds `hp : 0 < p` (guarding `3 / p`). | Source: depth `≤ (2 + 3/p) n + 2p + 6`. Lean: `≤ m * (2 * p + 3) + 2 * p + 6` and `(C.depth : ℝ) ≤ (2 + 3 / p) * (m * p) + 2 * p + 6`. | `allToAllBlockLineGraph`, `block_synthesis_depth`, `solvesProblem3_top`. | Verified `hp : 0 < p` guards `3 / p` division by zero; integer form holds unconditionally for all `m, p`. | `FAITHFUL` |
| Theorem 3 (`main.tex:1149-1150`) | `allToAll_blockLine_depth_improved`, `allToAll_blockLine_depth_improved_real` | Source: `m` blocks of `p` qubits on a line (`n = m p`, `p > 0`), invertible `A`. Lean: integer form for all `m p : ℕ`, real form adds `hp : 0 < p` (guarding `/ p`). | Source: depth `≤ (1 + 7/p + 2⌈log₂ p⌉/p) n + 2p + 6`. Lean: `≤ m * (7 + 2 * (p / 2) + 2 * Nat.clog 2 p) + 2 * p + 6` and real asymptotic form. | `allToAllBlockLineGraph`, `block_synthesis_depth`, `Nat.clog`, `solvesProblem3_top`. | Verified `2 * (p / 2) ≤ p` relaxation cleanly connects integer and real forms; `hp : 0 < p` guards `/ p`. | `FAITHFUL` |
