# Formalization of *Maximum capacity path problem with loss factors* (`arXiv:2312.05881`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical theory, mixed 0–1 linear programming formulation, optimality conditions, and polynomial-time algorithms of **Adrian Marius Deaconu, Javad Tayyebi, and Mihai-Lucian Rîtan**, *Maximum capacity path problem with loss factors* (`arXiv:2312.05881`).

## Source & Attribution

- **Title**: *Maximum capacity path problem with loss factors*
- **Author(s)**: Adrian Marius Deaconu, Javad Tayyebi, Mihai-Lucian Rîtan
- **Copyright**: Copyright © 2023 Adrian Marius Deaconu, Javad Tayyebi, Mihai-Lucian Rîtan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.05881 (`arXiv:2312.05881v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification Summary

This package formalizes all mathematical definitions, reductions, formulations, remarks, optimality conditions, algorithms, and complexity theorems in Sections 1–3 of `arXiv:2312.05881` strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s.

- **Empirical section excluded from theorem proving**: Section 4 (*Experiments & Discussions*, Tables 1–2, Figure 1) reports empirical Visual C++ CPU and CUDA GPU timings on randomly generated networks and contains no mathematical claims to formalize.
- **Refinements documented with compiling counterexamples**: Three presentation/pseudocode discrepancies in Section 3 (unqualified optimality-condition equality on arbitrary optimal paths, simple-graph artificial-arc overwriting in Algorithm 1, and minimum- vs. maximum-label node selection in Algorithm 2) are formally analyzed, witnessed by compiling counterexample theorems under standard Lean axioms, and proved in repaired form; see [Formalization Notes](#formalization-notes).

## Module Structure

Package modules: [`Papers/arxiv_2312_05881/`](Papers/arxiv_2312_05881/) (`namespace Papers.arxiv_2312_05881`).

| Module | Contents |
| :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2312_05881/Defs.lean) | `GMCPNetwork`, walk flow `walkFlow` / `walkFlowFrom`, reliability `walkReliability`, MCP capacity `walkMCPCap` (bridged to `TauCeti.ArrowWalk.bottleneck`), MRP-to-SP log-length reduction `walkLogLength_le_iff_walkReliability`, last-saturated-arc characterization `exists_last_saturated_arc`, arc-replacement invariance `walkFlow_arc_replacement`, cycle elimination `exists_isPath_walkFlow_ge`, optimal value `optFlow`, simple-path attainment `exists_isPath_walkFlow_eq_optFlow`, and exact GMCP reductions to MCP and MRP. |
| [`Formulation.lean`](Papers/arxiv_2312_05881/Formulation.lean) | Mixed 0–1 linear programming Formulation (1a)–(1d) (`GMCPNetwork.FeasibleFlow`), arc-filtered flow-balance bridges, upper bound `FeasibleFlow.ofReal_vt_le_optFlow`, simple-path realization `FeasibleFlow.ofSimplePath`, exact equivalence `exists_optimal_feasibleFlow_eq_optFlow`, and Remark 1 (`remark1_cap_bound_iff`). |
| [`Optimality.lean`](Papers/arxiv_2312_05881/Optimality.lean) | Optimality condition `SatisfiesOptCond`, necessity `optFlow_satisfiesOptCond`, sufficiency `eq_optFlow_of_satisfiesOptCond` / `eq_optFlow_iff_satisfiesOptCond`, unsaturated/saturated dichotomy `optCond_eq_cases`, tight-walk optimality `walkFlow_eq_optFlow_of_isTightWalk`, sharp suffix tightness `isTightWalk_after_last_saturated`, and counterexample `counterexample_optimalPath_strict_optCond`. |
| [`Algorithm2.lean`](Papers/arxiv_2312_05881/Algorithm2.lean) | Repaired Dijkstra-style Algorithm 2 (`Alg2State`, `alg2Step`, `runAlg2`), exact label optimality `alg2_dist_eq_optFlow`, tight simple path reconstruction `exists_alg2_optimal_tight_isPath_of_finite`, exact operation counts `alg2_op_counts`, Theorem 2 (`theorem2_alg2_totalOps_le`, `theorem2_isBigO_sq`), Fibonacci-heap bound `theorem2_fibonacci_heap_bound`, and counterexample `counterexample_alg2_min_selection_fails`. |
| [`Algorithm1.lean`](Papers/arxiv_2312_05881/Algorithm1.lean) | Repaired shortest-path-reduction Algorithm 1 (`Alg1State`, `auxGraph`, nonnegative shifted lengths `auxShiftedLen`, `ShortestPathOracle`, canonical oracle `ShortestPathOracle.canonical`, `runAlg1`), correctness `alg1_correct`, Theorem 1 (`alg1_spCalls_le`, `theorem1_cost_le`, `theorem1_isBigO`), and counterexample `counterexample_alg1_overwrite_suboptimal`. |
| [`Witnesses.lean`](Papers/arxiv_2312_05881/Witnesses.lean) | Non-degenerate 4-vertex, 5-arc intended-domain network `sampleGMCPNetwork` with strictly interior loss factors `p_{ij} ∈ (0, 1)` and joint verification `sampleGMCPNetwork_joint_verification` exercising Formulation (1), optimality conditions, Algorithm 1, Algorithm 2, and Remark 1 simultaneously. |

## Formalized Results vs. Source

| Source Item (`paper.md`) | Lean Declaration(s) in `Papers.arxiv_2312_05881` |
| :--- | :--- |
| §1 MRP → SP conversion (`paper.md:20`) | `GMCPNetwork.walkLogLength`, `GMCPNetwork.walkLogLength_le_iff_walkReliability` |
| §1–2 MCP & MRP special cases (`paper.md:31, 42-50`) | `GMCPNetwork.walkMCPCap_eq_bottleneck`, `GMCPNetwork.optFlow_eq_mcp_of_loss_eq_one`, `GMCPNetwork.optFlow_eq_mrp_of_cap_const` |
| §3 Mixed 0–1 LP Formulation (1a)–(1d) (`paper.md:56-73`) | `GMCPNetwork.FeasibleFlow`, `GMCPNetwork.exists_optimal_feasibleFlow_eq_optFlow` |
| §3 Remark 1 (`paper.md:75`) | `remark1_cap_bound_iff` |
| §3 Last-saturated-arc & arc-replacement observations (`paper.md:81`) | `GMCPNetwork.exists_last_saturated_arc`, `GMCPNetwork.walkFlow_arc_replacement` |
| §3 Algorithm 1 & Theorem 1 (`paper.md:81-104`) | `GMCPNetwork.runAlg1`, `GMCPNetwork.ShortestPathOracle.canonical`, `GMCPNetwork.alg1_correct`, `GMCPNetwork.alg1_spCalls_le`, `GMCPNetwork.theorem1_cost_le`, `GMCPNetwork.theorem1_isBigO` |
| §3 Necessary & sufficient optimality conditions (`paper.md:109-118`) | `GMCPNetwork.SatisfiesOptCond`, `GMCPNetwork.optFlow_satisfiesOptCond`, `GMCPNetwork.eq_optFlow_iff_satisfiesOptCond`, `GMCPNetwork.optCond_eq_cases`, `GMCPNetwork.isTightWalk_after_last_saturated` |
| §3 Algorithm 2 & Theorem 2 (`paper.md:121-143`) | `GMCPNetwork.runAlg2`, `GMCPNetwork.alg2_dist_eq_optFlow`, `GMCPNetwork.exists_alg2_optimal_tight_isPath_of_finite`, `GMCPNetwork.alg2_op_counts`, `GMCPNetwork.theorem2_alg2_totalOps_le`, `GMCPNetwork.theorem2_isBigO_sq` |
| §3 Fibonacci-heap complexity remark (`paper.md:145`) | `GMCPNetwork.theorem2_fibonacci_heap_bound` |

## Upstream Libraries Reused

- **Mathlib**: `Digraph` (`Mathlib.Combinatorics.Digraph.Basic`), `ℝ≥0` / `ℝ≥0∞` (`Mathlib.Data.NNReal.Defs`, `Mathlib.Data.ENNReal.Basic`), `Real.log` (`Mathlib.Analysis.SpecialFunctions.Log.Basic`), `Asymptotics.IsBigO` (`Mathlib.Analysis.Asymptotics.Defs`), and `Fintype` / `Finset` combinatorics.
- **TauCeti**: `Digraph.AdjHom`, `TauCeti.ArrowWalk`, `ArrowWalk.IsPath`, and `ArrowWalk.bottleneck` (`TauCeti.Combinatorics.Digraph.ArrowWalk`).

## Formalization Notes

During formalization of `arXiv:2312.05881` (source transcription `paper.md`), three mathematical and algorithmic details in Section 3 required clarification and formal repair. Each is accompanied by a compiling counterexample theorem under standard Lean axioms and a proved sharp repair.

1. **Equality in the optimality condition along arbitrary optimal paths** (`paper.md:116`, `arXiv:2312.05881`):
   - *Observation*: The prose following the optimality inequality states that on an optimal path, the inequality holds in equality form on every arc. In fact, strict inequality $d_j > p_{ij} \min\{u_{ij}, d_i\}$ can hold on an arc strictly *before* the last saturated arc of a simple optimal path (because the downstream saturated arc discards excess capacity arriving at its tail).
   - *Counterexample*: `Papers.arxiv_2312_05881.counterexample_optimalPath_strict_optCond` constructs a 4-vertex network (`strictOptCondExampleNet`, all loss factors $1$) in which the simple path $0 \to 2 \to 1 \to 3$ achieves the optimal flow $10$, while arc $(2, 1)$ satisfies $p_{21} \min\{u_{21}, d_2\} = 2 < 10 = d_1$.
   - *Repairs*: (a) On *every* nonempty optimal walk, equality holds on the last saturated arc and on every arc strictly after it (`GMCPNetwork.isTightWalk_after_last_saturated`); (b) whenever $0 < d_v$, there always exists a simple optimal $s$-$v$ path satisfying equality on *every* arc, reconstructed from Algorithm 2's predecessor tree (`GMCPNetwork.exists_alg2_optimal_tight_isPath_of_finite`).

2. **Artificial-arc overwriting and control flow in Algorithm 1** (`paper.md:96-103`, `arXiv:2312.05881`):
   - *Observation*: In the pseudocode of Algorithm 1, adding the artificial arc $(s, j_P)$ sets $\bar{l}_{s j_P} = -\log(u_{i_P j_P} p_{i_P j_P})$ unconditionally, which in a simple graph can overwrite a pre-existing superior arc $(s, j_P)$ (including an original source arc or a previously added artificial arc). In addition, line 96 checks $P_{s j_P} \ne \emptyset$ before identifying the last saturated arc $(i_P, j_P)$, omits updating $P_{s j_P}$ upon adding $(s, j_P)$, and uses unshifted lengths $-\log(u_{ij} p_{ij})$ which can be negative when $u_{ij} p_{ij} > 1$ (so Dijkstra's algorithm requires a constant shift $+\log M$ on source arcs).
   - *Counterexample*: `Papers.arxiv_2312_05881.counterexample_alg1_overwrite_suboptimal` constructs a 4-vertex network (`overwriteCounterexampleNet`, optimal flow $10$ via $0 \to 2 \to 3$) where Iteration 1 finds $P_1 = 0 \to 1 \to 2 \to 3$ (initial product $100 > 10$, strictly shorter than $P_2 = 0 \to 2 \to 3$), whose last saturated arc is $(1, 2)$ with $u_{12} p_{12} = 1$. Removing $(1, 2)$ and overwriting the existing arc $(0, 2)$ of capacity $10$ with $1$ forces every remaining auxiliary $s$-$t$ walk to have product at most $1 < 10$.
   - *Repair*: `GMCPNetwork.runAlg1` updates `artCap j` using `max` (equivalently keeping the best parallel arc `(s, j)` without increasing the arc count above `m`), shifts source-arc lengths by `+\log M` (`auxShiftedLen ≥ 0`) so Dijkstra-class nonnegative shortest-path subroutines apply directly, records the corresponding `s`-to-`j` prefix in `artPath`, terminates when the suffix after the first arc is unsaturated, and loop-erases the resulting walk to a simple optimal path (`GMCPNetwork.alg1_correct`, `GMCPNetwork.alg1_spCalls_le`, `GMCPNetwork.theorem1_cost_le`).

3. **Node selection criterion in Algorithm 2** (`paper.md:123, 136-138`, `arXiv:2312.05881`):
   - *Observation*: The pseudocode of Algorithm 2 (lines 136–138) and the proof of Theorem 2 (line 123) choose the next node via $d(i) = \min\{d(j) : j \in S\}$ (also dropping the overline on $\bar{S}$). Because initialization sets $d(s) = +\infty$ and $d(j) = 0$ for all $j \ne s$, choosing a minimum-label unsettled node permanently settles non-source nodes with label $0$ before expanding from $s$.
   - *Counterexample*: `Papers.arxiv_2312_05881.counterexample_alg2_min_selection_fails` proves on a 3-vertex directed path (`minSelectionCounterexampleNet`, optimal flow $10$) that under *every* tie-breaking choice of unsettled minimizer, the literal minimum-selection loop terminates with $d(t) = 0 < 10$.
   - *Repair*: `GMCPNetwork.runAlg2` selects an unsettled vertex $i \in V \setminus S$ maximizing $d(i)$ (and maintains predecessor pointers for optimal path output), yielding exact optimality (`GMCPNetwork.alg2_dist_eq_optFlow`), tight simple path extraction (`GMCPNetwork.exists_alg2_optimal_tight_isPath_of_finite`), and the $O(n^2)$ and Fibonacci-heap $O(m + n \log n)$ complexity bounds (`GMCPNetwork.theorem2_alg2_totalOps_le`, `GMCPNetwork.theorem2_isBigO_sq`, `GMCPNetwork.theorem2_fibonacci_heap_bound`).
