# Formalization of `arXiv:2310.05013v3`

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Xiang Li, Hanxiang Shen, Weiguo Gao, and Yingzhou Li,
*Resource Efficient Boolean Function Solver on Quantum Computer* (`arXiv:2310.05013v3`,
Quantum 8, 1500, 2024; DOI `10.22331/q-2024-10-10-1500`), inside `namespace Papers.arxiv_2310_05013`.

## Formalization Notes

The following discrepancies in `main.tex` (`arXiv:2310.05013v3`)
were identified during formalization under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`). Each entry cites the compiled source location, states the amended statement proved
in Lean, and references a compiling counterexample demonstrating the discrepancy under the paper's
standing assumptions.

### 1. Section 3.2, Corollary `cor:oracledepth` (`main.tex`, lines 1095–1107): Saturation Threshold `ℓ ≥ m - 1` vs. `ℓ ≥ m`

- **Source statement**: Corollary `cor:oracledepth` gives the closed-form count of
  function-controlled gates $G_m^{(\ell)}$ on $m$ ancilla qubits with saturation branch $\ell \ge
  m - 1 \implies G_m^{(\ell)} = 2 \cdot 3^{m-1}$.
- **Formalization note**: By definition $G_m^{(\ell)} = K_{m+1}^{(\ell)}$, so the saturation
  threshold inherited from Theorem `thm:Udepth` (`thm_Udepth`) is $\ell \ge (m + 1) - 1 = m$
  rather than $m - 1$. Unlike the capacity formula in Corollary `cor:oraclecapacity`—where
  $\sum_{j=0}^{m-1} \binom{m-1}{j} = 2^{m-1}$ causes the two branches to agree at $\ell = m -
  1$—at the boundary $\ell = m - 1$ ($m \ge 2$) the exact count is $G_m^{(m-1)} = 2 \cdot 3^{m-1} -
  2^{m-1} < 2 \cdot 3^{m-1}$.
- **Counterexamples and repair (`Combinatorics.lean`)**:
  - `oracleFuncGateCount_boundary`: proves $G_m^{(m-1)} = 2 \cdot 3^{m-1} - 2^{m-1}$ for all $m \ge
    2$.
  - `cor_oracledepth_counterexample_1_2`: proves $G_2^{(1)} = 4 \ne 6 = 2 \cdot 3^{2-1}$ and
    `oracleFuncGateCount 1 2 < 2 * 3 ^ (2 - 1)`.
  - `cor_oracledepth_counterexample_2_3`: proves $G_3^{(2)} = 14 \ne 18 = 2 \cdot 3^{3-1}$ and
    `oracleFuncGateCount 2 3 < 2 * 3 ^ (3 - 1)` (matching Figure 10's 14 function-controlled
    blocks in `fig10_wCycleOracle_two_three_block_count`).
  - `cor_oracledepth_repaired`: proves the full closed-form formula under the amended threshold
    $\ell \ge m$.

### 2. Section 3.2, Algorithm 2 Prose (`main.tex`, lines 823–826): Empty-Queue `f(x) ≡ 0` Padding Gate

- **Source statement**: In the discussion following Algorithm 2 (`alg:oraclecircuit`), when the
  equation queue is empty, popping returns the trivial equation $f(x) \equiv 0$, and the text
  remarks: *"The $f$-controlled-gate, in this case, is empty, and no quantum gate is appended to
  the circuit."*
- **Formalization note**: Because every input $x \in \{0,1\}^n$ satisfies $0 = 0$, a
  function-controlled-`NOT` gate controlled by the zero polynomial $f(x) \equiv 0$ (`0: MvPolynomial
  (Fin n) (ZMod 2)`) evaluates to an unconditional `NOT` (`X`) gate on its target ancilla qubit
  (`funcCtrlNotGates n m 0 targ = [ancillaNotGate n m targ]`). Omitting this `NOT` gate when
  padding an empty queue leaves unused ancilla wires in $\ket{0}$, preventing the central
  all-ancilla `MCZ` gate from flipping the phase of true solutions whenever $R < F_m^{(\ell)}$.
- **Counterexample and repair (`WCycleExamples.lean`, `WCycleOracle.lean`)**:
  - `emptyPadding_counterexample`: for $n = 1$, $m = 2$, $\ell = 1$, and $f_1(x) = x_0$ ($R = 1 <
    2 = F_2^{(1)}$), `emptyPaddingOracle` (omitting the empty-queue `NOT` gate) leaves the unique
    solution $\ket{0}\ket{00}$ with phase $+1$ instead of $-1$, contradicting the phase-oracle
    specification, whereas retaining `[ancillaNotGate]` for $0 \equiv 0$ yields `-1` in
    `wCycleOracle_correct`.

### 3. Section 4, Introduction (`main.tex`, lines 1247–1249): Grover Optimal Iteration Counts `K` for `M = 1`

- **Source statement**: *"As an example, for $M = 1$ and $N = 2^{20}, 2^{25},$ and $2^{30}$, $K$
  are $568$, $3217$, and $12198$, respectively."*
- **Formalization note**: Evaluating $K = \mathrm{round}(\arccos(\sqrt{M/N}) / (2 \arcsin(\sqrt{M/N})))$
  (Eq. (7), `groverOptimalIters`) for $M = 1$ yields $\approx \frac{\pi}{4}\sqrt{N}$, giving
  $804$, $4549$, and $25735$, respectively.
- **Counterexamples (`Integration.lean`)**:
  - `groverOptimalIters_20_one`: proves `groverOptimalIters 20 1 = 804` and `≠ 568`.
  - `groverOptimalIters_25_one`: proves `groverOptimalIters 25 1 = 4549` and `≠ 3217`.
  - `groverOptimalIters_30_one`: proves `groverOptimalIters 30 1 = 25735` and `≠ 12198`.

### 4. Section 4.1, Alternating Two-Equation Counterexample (`main.tex`, lines 1363–1381): Global Sign after Four Steps

- **Source statement**: For the 2-variable system `eq:simple-two-eq-bad-example` ($f_1 = x_1 \oplus
  1$, $f_2 = x_2 \oplus 1$) alternating between $\{f_1\}$ and $\{f_2\}$, the unnumbered state
  display writes $G_4 (G_3 G_2 G_1 \ket{\psi}) = \frac{1}{2}(1, 1, 1, 1)^T = \ket{\psi}$.
- **Formalization note**: Under the diffusion operator $W = 2\ket{\psi}\langle\psi| - I$
  (`eq:householder-action`), the fourth iterate is $-\frac{1}{2}(1, 1, 1, 1)^T = -\ket{\psi}$
  (differing by a global phase of $-1$). The state vector cycles with period 4 up to the global
  sign $(-1)^{\lfloor k/4 \rfloor}$ (strict state-vector period 8), and every Born measurement
  probability remains $1/4$ at all steps, preserving the paper's failure conclusion.
- **Counterexample (`RandomizedGrover.lean`)**:
  - `counterexample_step_four`, `randomizedGroverProd_alternatingTwoEqSeq`, and
    `bornProb_alternatingTwoEqSeq`: formally compute all four cycle states, show $G_4 G_3 G_2 G_1
    \ket{\psi} = -\ket{\psi}$, and prove constant probability $1/4$ for all $k \in \mathbb{N}$.

### 5. Section 6, Conclusion (`main.tex`, lines 1819–1822): Maximum W-Cycle Capacity `2^m` vs. `2^(m - 1)`

- **Source statement**: *"Given $m$ ancilla qubits, ... our W-cycle oracle construction could at
  most encode $2^m$ boolean equations at the cost of deeper circuits."*
- **Formalization note**: By Corollary `cor:oraclecapacity` (`cor_oraclecapacity`) and Table 1
  (`table1_full_verified`), the capacity on $m \ge 1$ ancilla qubits is bounded above by
  $F_m^{(\ell)} \le \sum_{j=0}^{m-1} \binom{m-1}{j} = 2^{m-1} < 2^m$ for every recursion level
  $\ell \in \mathbb{N}$, attaining equality $2^{m-1}$ whenever $\ell \ge m - 1$ (since one ancilla
  qubit serves as the uncomputed phase-flip target for the central `MCZ`).
- **Counterexample (`Integration.lean`)**:
  - `oracleCapacity_max_erratum`: proves `oracleCapacity ℓ m ≤ 2 ^ (m - 1)` and `2 ^ (m - 1) <
    2 ^ m` for all $m \ge 1$ and all $\ell \in \mathbb{N}$.

## Source & Attribution

- **Title**: *Resource Efficient Boolean Function Solver on Quantum Computer*
- **Author(s)**: Xiang Li, Hanxiang Shen, Weiguo Gao, Yingzhou Li
- **Copyright**: Copyright © 2023 Xiang Li, Hanxiang Shen, Weiguo Gao, Yingzhou Li (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.05013 (`arXiv:2310.05013v3`); DOI: https://doi.org/10.22331/q-2024-10-10-1500; Quantum 8, 1500 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, circuit constructions, theorems, corollaries, concrete circuit examples, and
asymptotic scaling bounds are proved **under standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`) with zero `sorry`s and zero custom axioms.

- **Covered mathematical scope**: multi-qubit registers and elementary gates (Section 2.1), Grover
  search equations (2)–(7) and overshooting (Section 2.2), basic/product-reduction/vanilla-stack
  oracles and Figures 5–6 (Section 3.1), W-cycle recursive Algorithms 1–2, exact unitary semantics,
  Theorems `thm:Ucapacity`/`thm:Udepth`, amended Corollary `cor:oracledepth`, Table 1 (`10 × 10`),
  `O(R^{1/ℓ})` ancilla scaling, `G_m^{(ℓ)} / F_m^{(ℓ)} → 2^ℓ`, and Figures 7–10 (Section 3.2),
  greedy oracle compression Algorithm 3, parallel depth bounds, and Figure 11 (Section 3.3),
  randomized Grover framework, alternating 2-equation counterexample, uniform `q`-subset sampling,
  i.i.d. diagonal oracle expectation reduction to `2 × 2` blocks, Jensen gap, and multi-shot
  constraints (Section 4), BQE term counts, Table 2 parameter capacities, the 25-qubit 20-variable
  21-equation configuration, and the Section 5.2 `< 16`-shot ceiling for an `80%` success threshold
  (Section 5), and end-to-end 4-variable BQE verification.
- **Experimental simulation benchmarks**: empirical Qiskit state-vector timing/heatmap experiments
  (Figures 1, 13–15, and the measured pre-/post-compression circuit depths in Table 2) are
  experimental measurements rather than mathematical theorems and are outside the formalization
  scope beyond their exact parameter configurations and theoretical bounds.
- **Discrepancies documented in `## Formalization Notes`**:
  1. Section 3.2 (`cor:oracledepth`): saturation threshold repaired from $\ell \ge m - 1$ to
     $\ell \ge m$, with boundary formula and counterexamples at $(1, 2)$ and $(2, 3)$.
  2. Section 3.2 (Algorithm 2 prose): empty-queue `f(x) ≡ 0` padding requires `[ancillaNotGate]`
     rather than emitting no gate, proved via an explicit counterexample (`emptyPadding_counterexample`).
  3. Section 4: optimal Grover iteration counts for $M = 1$ and $N = 2^{20}, 2^{25}, 2^{30}$ are
     `804`, `4549`, and `25735` rather than `568`, `3217`, and `12198`.
  4. Section 4.1 (`eq:simple-two-eq-bad-example`): the 4th alternating iterate equals `-|ψ⟩`
     rather than `|ψ⟩` (period 4 up to global sign `(-1)^{⌊k/4⌋}`, constant probability `1/4`).
  5. Section 6: maximum W-cycle capacity on $m \ge 1$ ancilla qubits is $2^{m-1} < 2^m$.

## Module Map

- [Papers/arxiv_2310_05013/](Papers/arxiv_2310_05013/) — root export importing all 12 modules.
- [Combinatorics.lean](Papers/arxiv_2310_05013/Combinatorics.lean) — recursive capacities $N_m^{(\ell)}$, $F_m^{(\ell)}$,
  gate counts $K_m^{(\ell)}$, $G_m^{(\ell)}$, and amended threshold $\ell \ge m$.
- [QuantumGates.lean](Papers/arxiv_2310_05013/QuantumGates.lean) — multi-qubit registers, `NOT`/`CNOT`/`MCX`/`Z`/`MCZ`/`H`,
  Bell entanglement, and Figure 2 trace.
- [GroverFramework.lean](Papers/arxiv_2310_05013/GroverFramework.lean) — Boolean equation systems on `MvPolynomial (Fin n)
  (ZMod 2)`, Grover equations (2)–(7), ancilla invariance, and optimal iteration bound.
- [BasicOracles.lean](Papers/arxiv_2310_05013/BasicOracles.lean) — gate-list carrier `OracleGate`, ASAP depth, variable-to-ancilla
  `MCX` commutativity, `funcCtrlNotGates`, Figure 5, product reduction (Eq. (8)), and vanilla stack
  oracle (Figure 6).
- [WCycleConstruction.lean](Papers/arxiv_2310_05013/WCycleConstruction.lean) — Algorithms 1–2 builders (`uCircuit`,
  `wCycleOracle`) and queue-length invariants.
- [WCycleOracle.lean](Papers/arxiv_2310_05013/WCycleOracle.lean) — W-cycle gate counts, support invariants, involution, exact
  phase-oracle correctness, and level-1 equivalence with the vanilla stack oracle.
- [WCycleExamples.lean](Papers/arxiv_2310_05013/WCycleExamples.lean) — Figures 7–10 expansions, non-commutativity witness,
  and empty-queue `f(x) ≡ 0` padding counterexample.
- [OracleCompression.lean](Papers/arxiv_2310_05013/OracleCompression.lean) — Algorithm 3 greedy compression (`sortGates`,
  `cancelAdjPairs`, `greedyLayers`, `greedyCompress`, `compressOracleSegments`), conflict-degree
  and `1/m` parallelization bounds, and Figure 11 verification.
- [RandomizedGrover.lean](Papers/arxiv_2310_05013/RandomizedGrover.lean) — inhomogeneous Grover products, 2-variable
  alternating counterexample, and multi-shot feasibility/ceiling bounds.
- [RandomizedGroverModel.lean](Papers/arxiv_2310_05013/RandomizedGroverModel.lean) — i.i.d. diagonal oracle distribution,
  expectation reduction to `2 × 2` blocks, heuristic estimator, Jensen gap, and variance identity.
- [ResourceAnalysis.lean](Papers/arxiv_2310_05013/ResourceAnalysis.lean) — `2 × 2` gate matrices, Grover overshooting,
  complete `10 × 10` Table 1 verification, `minRequiredAncilla`, `O(R^{1/ℓ})` scaling, and
  `G_m^{(ℓ)} / F_m^{(ℓ)} → 2^ℓ`.
- [Integration.lean](Papers/arxiv_2310_05013/Integration.lean) — `M = 1` iteration counts, uniform `q`-subset sampling,
  BQE term counts, Table 2 parameter checks, Section 5.2 shot ceiling, Section 6 `2^{m-1}` bound,
  and end-to-end compressed W-cycle Grover solver verification.
- `## Formalization Notes` — detailed statement discrepancies and counterexamples.
