# Simple Approximation Algorithms for Minimizing the Total Weighted Completion Time of Precedence-Constrained Jobs (`arXiv:2309.12031`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Sven Jäger and Philipp Warode, *"Simple Approximation Algorithms for Minimizing the Total Weighted Completion Time of Precedence-Constrained Jobs"* (`arXiv:2309.12031`), verified completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero megatheorem axioms.

## Source & Attribution

- **Title**: *Simple Approximation Algorithms for Minimizing the Total Weighted Completion Time of Precedence-Constrained Jobs*
- **Author(s)**: Sven Jäger, Philipp Warode
- **Copyright**: Copyright © 2023 Sven Jäger, Philipp Warode (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.12031 (`arXiv:2309.12031v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Main Results

All declarations live in `namespace Papers.arxiv_2309_12031` under `Papers/arxiv_2309_12031/`. The formalization covers every algorithm, theorem, lemma, corollary, and worked example in `main.tex`, including a self-contained strongly polynomial `O(n³)` Gallo–Grigoriadis–Tarjan (GGT89) parametric maximum-flow solver on `ℚ` and McNaughton's wrap-around scheduler, proved under standard Lean axioms.

| Source item (`main.tex`) | Lean declaration(s) (`Papers.arxiv_2309_12031.*`) | Summary |
| :--- | :--- | :--- |
| Section 2 (`main.tex:178–187`) | `SchedulingInstance`, `FeasibleSchedule`, `SingleMachineSchedule`, `ParallelMachineSchedule`, `optFastSingle` | Precedence-constrained scheduling model, interval-integrable rates, precedence feasibility, fast-machine lower bound |
| Algorithm 1 (`alg1`, `main.tex:191–205`) | `dfsForest`, `IsPredecessorPartition`, `partitionRate`, `alg1Rule` | Single-machine non-clairvoyant DFS predecessor-partition rate rule |
| Example 1 (`exa:single machine non-clairvoyant`, `main.tex:207–233`) | `example1Instance`, `example1_completion_times` | Four-job single-machine instance with exact completion times `(10, 17, 14, 18)` |
| Theorem 3.1 (`thm:non-clrv-single`, `main.tex:235–260`) | `predecessorPartition_two_competitive`, `alg1_two_competitive` | Algorithm 1 is `2`-competitive on a single machine |
| Algorithm 2 (`alg2`, `main.tex:271–283`) | `flowCap`, `piStar`, `IsAlg2Rule`, `exists_alg2Rule`, `predecessorPartition_realizes_alg2_single` | Parallel-machine parametric max-flow rate rule and coincidence with Algorithm 1 when `m = 1` |
| Example 2 (`exa:non-clairvoyant`, `main.tex:285–350`) | `example2Instance`, `example2Flow`, `example2_piStar_and_flow`, `example2Alg2Rule`, `example2_virtual_completion_times` | Six-job, 3-machine instance with `π_0 = 9/2`, flow `x^0`, and virtual completion times `(9, 12, 18, 12, 21, 21)` |
| Lemma 4.2 (`lem:active-time`, `main.tex:369–441`) | `alg2_activeTime_le_two_mul_optFastSingle` | Total weighted active time bounded by `2 * optFastSingle m` |
| Theorem 4.1 (`thm:non-clrv-P`, `main.tex:357–367`) | `alg2_three_competitive` | Algorithm 2 is `3`-competitive on `m` identical parallel machines |
| Algorithm 3 (`alg3`, `main.tex:450–470`) | `alg3`, `alg3Schedule`, `staticDfsAlg3_not_two_approx`, `alg3Counterexample_exists_staticDfsRun` | Repaired `O(n²)` dynamic-predecessor-forest Algorithm 3; counterexample & non-vacuity witness for the literal static-DFS pseudocode (see Formalization Notes) |
| Example 3 (`main.tex:472–486`) | `example3_alg3` | Order `[0, 2, 1, 3]` with objective `59` vs feasible schedule `(2, 0, 1, 3)` with objective `56` |
| Corollary 5.1 (`main.tex:488–495`) | `alg3_two_approx`, `alg3_time_bound` | Repaired Algorithm 3 is a `2`-approximation running in `O(n²)` operations (`≤ 10 * (n + 1)²`) |
| Algorithm 4 (`alg4`, `main.tex:503–540`) | `ggtParametricSolver`, `ggtParametricSolver_spec`, `mcnaughtonInterval`, `mcnaughtonInterval_spec`, `alg4`, `alg4Schedule` | Clairvoyant parallel-machine virtual simulation + McNaughton wrap-around schedule |
| Example 4 (`main.tex:542–567`, Figure 5) | `example4Intervals`, `example4Order`, `example4_mcnaughton_segments` | Exact 12 machine segments produced by McNaughton's wrap-around rule on Example 2's virtual intervals |
| Corollary 5.2 (`main.tex:569–576`) | `alg4_three_approx`, `alg4_segments_le`, `alg4_time_bound`, `alg4_segments_stop_le_virtual` | Algorithm 4 is a `3`-approximation with `≤ 2 * n²` segments in `O(n⁴)` operations (`≤ 30 * (n + 4)⁴`) |
| Lemma A.1 (`apx:encoding_length`, `main.tex:596–609`) | `inputBitLength`, `ratBitLength`, `alg4_encoding_length_poly` | Every rational appearing during Algorithm 4 has binary encoding length `≤ 20 * (inputBitLength I m + 1)²` |

## Module Structure

- `Papers/arxiv_2309_12031/Defs.lean`: Core scheduling model (`SchedulingInstance`, `FeasibleSchedule`, `SingleMachineSchedule`, `ParallelMachineSchedule`, `PiecewiseSchedule`, `optFastSingle`).
- `Papers/arxiv_2309_12031/Simulation.lean`: Event-driven rate-rule simulation (`RateRule`, `nextEvent`, `simulateFrom`, `simulate`, `simulateSchedule`).
- `Papers/arxiv_2309_12031/SingleMachine.lean`: Predecessor partitions, DFS forest, Algorithm 1, Theorem 3.1 (`alg1_two_competitive`), and Example 1 (`example1_completion_times`).
- `Papers/arxiv_2309_12031/FlowNetwork.lean`: Max-flow min-cut duality (via `CslibFrontier.Foundations.LinearAlgebra.Matrix.LinearProgramming` and `Cslib.WeightedCut.minRealCutBetween`), parametric network `flowCap`, and threshold `piStar`.
- `Papers/arxiv_2309_12031/PathDecomp.lean`: Acyclic flow-path decomposition (`flow_routing_decomp`) and single-machine coincidence (`predecessorPartition_realizes_alg2_single`).
- `Papers/arxiv_2309_12031/ParallelMachines.lean`: Algorithm 2 (`IsAlg2Rule`, `exists_alg2Rule`), `maxChainRem`, Lemma 4.2 (`alg2_activeTime_le_two_mul_optFastSingle`), Theorem 4.1 (`alg2_three_competitive`), and Example 2's `t = 0` flow (`example2_piStar_and_flow`).
- `Papers/arxiv_2309_12031/Alg3Counterexample.lean`: Counterexample (`staticDfsAlg3_not_two_approx`) and non-vacuity witness (`alg3Counterexample_exists_staticDfsRun`) showing that the literal static-DFS pseudocode in `main.tex:455–467` does not preserve the `2`-approximation ratio.
- `Papers/arxiv_2309_12031/Alg3Core.lean`: Repaired Algorithm 3 (`alg3`) maintaining a dynamic predecessor partition in `O(n²)` operations (`alg3_time_bound`).
- `Papers/arxiv_2309_12031/ClairvoyantSingle.lean`: Non-preemptive schedule `alg3Schedule`, Corollary 5.1 (`alg3_two_approx`), and Example 3 (`example3_alg3`).
- `Papers/arxiv_2309_12031/ParametricFlowPrimitives.lean`: Rational preflow primitives, `RatDvdBound`, saturation potential, and `O(N²)` residual BFS (`qReachableCut`).
- `Papers/arxiv_2309_12031/ParametricFlowCore.lean`: Skew-symmetric rational Relabel-to-Front engine (`QPRState`, `qRTFPhase`, `qParamUpdate`, `qPRInv_counters_cubic`).
- `Papers/arxiv_2309_12031/ParametricFlow.lean`: `IntegralInstance`, `ratBitLength` (via `Cslib.RAM.bitLength`), GGT89 Newton loop (`ggtNewtonLoop`), integral cleanup via `Cslib.Algorithms.Lean.MaxFlow.relabelToFrontExact`, and `ggtParametricSolver_spec`.
- `Papers/arxiv_2309_12031/McNaughtonWrap.lean`: McNaughton wrap-around packer (`mcnaughtonInterval`, `mcnaughtonInterval_spec`) and `{0, 1}`-rate phase compilation (`intervalSegmentsToPhases`, `intervalSegmentsToPhases_spec`, `intervalSegmentsToPhases_contiguous`).
- `Papers/arxiv_2309_12031/Alg4Core.lean`: Reverse-BFS `posAvailDec`, `inputBitLength`, `Alg4PolyRatBound`, `alg4Rate`, `alg4VirtLoop`, `alg4WrapLoop`, `alg4`, and loop invariant `Alg4VirtInv`.
- `Papers/arxiv_2309_12031/ClairvoyantParallel.lean`: `alg4_core_spec`, `alg4Schedule`, Corollary 5.2 (`alg4_three_approx`, `alg4_segments_le`, `alg4_time_bound`), and Lemma A.1 (`alg4_encoding_length_poly`).
- `Papers/arxiv_2309_12031/ExamplesAndWitnesses.lean`: Example 2 full virtual schedule (`example2_virtual_completion_times`), Example 4 (`example4_mcnaughton_segments`), and non-degenerate joint-hypothesis witnesses for every headline theorem.

## Formalization Notes

- **Zero-weight jobs in Algorithm 2 and Algorithm 4 (`IsAlg2Rule`, `alg4Rate`)**: In `main.tex`, Algorithm 2 and Algorithm 4 branch on `|F_t| ≤ m`, where `F_t = available U_t` is the set of all available unfinished jobs. When zero-weight jobs (`w_j = 0`) are present, `|available U_t|` can exceed `m` while the subset `F^+(U_t) = posAvailable U_t` of available jobs with positive-weight reachability has size `≤ m`, in which case `piStar` would become undefined or zero. Accordingly, `Papers.arxiv_2309_12031.IsAlg2Rule` and `Papers.arxiv_2309_12031.alg4Rate` branch on `|posAvailable U| ≤ m` (`F^+(U)`) rather than `|available U| ≤ m` (`F(U)`), keeping `piStar` well-defined for arbitrary `w_j ≥ 0` while coinciding identically with `available U` whenever all job weights are positive (`posAvailable_eq_available_of_pos`).
- **Algorithm 3 static DFS forest (`main.tex:455–467`, `arXiv:2309.12031`)**: The pseudocode for Algorithm 3 (`main.tex:455–467`) computes a single DFS spanning forest `F` once before the `while` loop and assigns each available job `i ∈ F_t` the static subtree weight `W(i)` of `F` without re-attaching descendants whose DFS parent finishes while they still have another unfinished predecessor. When a high-weight job `j` has two available predecessors `a` and `b`, once the DFS parent `a` finishes, `j` remains blocked behind `b`, yet the literal static-DFS pseudocode never transfers `w_j` to `b`'s subtree; `b` then keeps only its own small weight and is delayed behind an unrelated medium-weight job.
  - Under standard Lean axioms, `Papers.arxiv_2309_12031.staticDfsAlg3_not_two_approx` proves on the four-job positive-integer DAG `alg3CounterexampleInstance` (`p = (100, 100, 1, 1000)`, `w = (1, 1, 10000, 100)`, precedences `0 → 2`, `1 → 2`) that **every** spanning forest `par` and resulting static-DFS run produces a list-schedule objective at least `12,112,300 > 2 · 2,130,400` (approximation ratio `> 5.68`). Non-vacuity of the run predicate on this instance is witnessed by `Papers.arxiv_2309_12031.alg3Counterexample_exists_staticDfsRun` and `Papers.arxiv_2309_12031.witness_staticDfsAlg3_counterexample`.
  - Repairing Algorithm 3 to maintain a valid predecessor partition of the currently unfinished DAG `G[U]` at each iteration—maintaining a dynamic predecessor forest with amortized `O(n²)` parent updates and `O(n)` topological weight aggregation per iteration (`Papers.arxiv_2309_12031.alg3`)—keeps the exact `O(n²)` running time (`Papers.arxiv_2309_12031.alg3_time_bound`) and restores the `2`-approximation guarantee of Corollary 5.1 (`Papers.arxiv_2309_12031.alg3_two_approx`), while matching Example 3 verbatim (`Papers.arxiv_2309_12031.example3_alg3`).
- **Parametric maximum-flow subroutine (`main.tex:352–354, 511, 575, 602`)**: Rather than axiomatizing the Gallo–Grigoriadis–Tarjan (1989) parametric maximum-flow algorithm, this formalization implements and verifies a complete rational preflow Relabel-to-Front Newton parametric solver (`Papers.arxiv_2309_12031.ggtParametricSolver_spec`) in `O(n³)` operations, paired with exact integral flow cleanup via `Cslib.Algorithms.Lean.MaxFlow.relabelToFrontExact`, so that Corollary 5.2 and Lemma A.1 hold unconditionally under standard Lean axioms.
- **Integrality assumption for Algorithm 4 (`IntegralInstance n`)**: Matching Lemma A.1's without-loss-of-generality integrality assumption (`main.tex:599`), `Papers.arxiv_2309_12031.alg4` and Corollary 5.2 (`alg4_three_approx`, `alg4_segments_le`, `alg4_time_bound`) are formalized over `IntegralInstance n` (natural-number processing times `p` and weights `w`), so that one computable `TimeM ℕ` algorithm serves both Corollary 5.2 and Lemma A.1 (`alg4_encoding_length_poly`).
