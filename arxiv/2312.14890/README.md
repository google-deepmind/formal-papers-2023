# NPHardEval: Dynamic Benchmark on Reasoning Ability of Large Language Models via Complexity Classes (`arXiv:2312.14890`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the computational-complexity foundations, the nine benchmark
decision and optimization problems across `P`, `NP-complete`, and `NP-hard`, the graph-synthesis
progression schedule, and the benchmark evaluation metrics from Lizhou Fan, Wenyue Hua, Lingyao Li,
Haoyang Ling, and Yongfeng Zhang, *NPHardEval: Dynamic Benchmark on Reasoning Ability of Large
Language Models via Complexity Classes* (`arXiv:2312.14890`).

## Source & Attribution

- **Title**: *NPHardEval: Dynamic Benchmark on Reasoning Ability of Large Language Models via Complexity Classes*
- **Author(s)**: Lizhou Fan, Wenyue Hua, Lingyao Li, Haoyang Ling, Yongfeng Zhang
- **Copyright**: Copyright © 2023 Lizhou Fan, Wenyue Hua, Lingyao Li, Haoyang Ling, Yongfeng Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.14890 (`arXiv:2312.14890v4`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Formalization Code License**: Apache License 2.0 (`Apache-2.0`).
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Explicit complexity-separation hypotheses (not kernel axioms):** `Papers.arxiv_2312_14890.PNeNPConjecture`, `Papers.arxiv_2312_14890.NPNeCoNPConjecture`.

Definitions and theorems are formulated on deterministic and nondeterministic multi-tape Turing machines (`Turing.MultiTapeTM` and `Cslib.Complexity` from `CslibFrontier`). Complexity separations (`P ≠ NP` in Figure 1, `paper.tex:209`, and `NP ≠ coNP` in Section 3.1.3, `paper.tex:310`) are passed strictly as explicit `Prop` hypotheses (`PNeNPConjecture` and `NPNeCoNPConjecture`) where invoked.

## Module Overview

- `Papers/arxiv_2312_14890/` — Root export umbrella importing all six benchmark modules.
- `Papers/arxiv_2312_14890/Defs.lean` — Problem instance structures, binary encodings (`encSAS`,
  `encEDP`, `encSPP`, `encGCPD`, `encKSPOpt`, `encTSPOpt`, `encMSP`, `encMSPBudgeted`,
  `encMSPConflict`), objective functions, decision languages, and separation hypotheses.
- `Papers/arxiv_2312_14890/ComplexityHierarchy.lean` — Section 3.1 and Figure 1 (`paper.tex:207-212,
  241-311`) inclusions (`pClass_subset_npClass`, `npComplete_eq_np_inter_npHard`), polynomial-time
  collapse theorems (`p_eq_np_of_npHard_mem_p`, `not_mem_p_iff_pNeNP_of_npComplete`), conditional
  disjointness (`disjoint_p_npComplete_of_pNeNP`, `disjoint_p_npHard_of_pNeNP`), unconditional
  separation of `NP-hard` from `NP` via `haltingOrThreeColoring` (`exists_npHard_not_mem_np`), and
  general optimization-to-decision bridges.
- `Papers/arxiv_2312_14890/PolyTimeTasks.lean` — Section 3.1.1 (`paper.tex:251-277`) and Appendix
  A.1 (`paper.tex:650-676`) proofs for the three `P` tasks:
  - **Sorted Array Search (`SAS`)**: `computableInPolyTime_sasSearch`, `sasDecision_mem_p`,
    `sasBinarySearch_spec`, and `sasBinarySearch_query_bound` (`⌊log₂ n⌋ + 1` queries).
  - **Edit Distance Problem (`EDP`)**: `isLeast_edpDistance`, `edpScriptCost_eq_nonIdOpCount`,
    polynomial-time Wagner–Fischer dynamic programming (`computableInPolyTime_edpDistance`),
    `edpDecision_mem_p`, and worked example `appendix_a1_edp_cef_ccb`.
  - **Shortest Path Problem (`SPP`)**: cycle removal (`exists_short_sppWalk`), polynomial-time
    Bellman–Ford relaxation (`computableInPolyTime_sppSolveDist`, `sppOptionToENat_sppSolveDist`),
    `sppDecision_mem_p`, and equivalence with `Cslib.Algorithms.Dijkstra.ListInstance.dist`
    (`sppDist_eq_dijkstraDist`).
- `Papers/arxiv_2312_14890/NPCompleteTasks.lean` — Section 3.1.2 (`paper.tex:288-300`) proofs for
  the three `NP-complete` tasks: `tspDecision_npComplete`, uniform `(G, k)` `gcpDecision_npComplete`
  (with `k` encoded in binary), `kspDecision_npComplete`, `kspOptValue_spec`,
  `mem_kspDecision_iff_le_kspOptValue`, and `p_eq_np_of_computableInPolyTime_kspOptValue`.
- `Papers/arxiv_2312_14890/NPHardTasks.lean` — Section 3.1.3 (`paper.tex:308-320`) and Appendix A.2
  (`paper.tex:678-708`) proofs for `TSP-O`, exact-optimality `coNP`-hardness (`KSPExactValue`),
  `GCP-O` (literal unconstrained and palette-minimizing repairs, plus Appendix A.2 analysis), and
  `MSP` (literal unconstrained submodular maximization and budgeted / conflict-free `NP-complete`
  repairs).
- `Papers/arxiv_2312_14890/BenchmarkMetrics.lean` — Sections 3.2, 3.3, 4.4, 5.1, and 6.1
  (`paper.tex:326, 336, 413-419, 450, 615`): simple-graph synthesis feasibility across all 10
  difficulty levels (`exists_simpleGraph_at_gcpDifficulty`), Weighted Accuracy (`WA`) and Failure
  Rate (`FR`) bounds, Chebyshev performance-decay inequality
  (`weightedAccuracy_le_meanAccuracy_of_antitone` with witness
  `nonvacuity_weightedAccuracy_strict_lt_meanAccuracy`), and binary-decision random-guessing score
  inflation (`weightedAccuracy_binaryRandomGuess`).

## Formalization Notes

1. **Graph Coloring Optimization (`GCP-O`, `paper.tex:315-317`) and Appendix A.2 (`paper.tex:682-706`, `arXiv:2312.14890`)**:
   In Section 3.1.3 (`paper.tex:316`), the symbolic specification of `GCP-O` asks for a coloring
   `c : V → C` satisfying `c(u) ≠ c(v)` for every `(u, v) ∈ E` without stating a palette-size
   minimization objective `min |c(V)|` or an upper bound `|C| < |V|`. On loopless simple graphs, the
   identity assignment `c(v) = v` satisfies that unconstrained condition on every graph in
   polynomial time (`Papers.arxiv_2312_14890.isProperVertexColoring_id` and
   `Papers.arxiv_2312_14890.computableInPolyTime_unconstrainedGraphColoring`). Following the
   surrounding optimization discussion (`paper.tex:309-315`), we formalize the standard
   palette-minimizing optimization problem (`Papers.arxiv_2312_14890.IsOptimalGraphColoring` and
   `Papers.arxiv_2312_14890.gcpChromaticNumber`) and prove that computing either the chromatic
   number or an optimal proper coloring in polynomial time implies `P = NP`
   (`Papers.arxiv_2312_14890.p_eq_np_of_computableInPolyTime_gcpChromaticNumber` and
   `Papers.arxiv_2312_14890.p_eq_np_of_computableInPolyTime_optimalGraphColoring`). In addition,
   for the 6-vertex graph in Appendix A.2 (`paper.tex:682-688`), we prove that its chromatic number
   is `2` (`Papers.arxiv_2312_14890.gcpChromaticNumber_appendixA2Graph_eq_two`), whereas the
   sample output `{1:'A', 2:'A', 3:'B', 4:'B', 5:'C', 6:'A'}` printed at `paper.tex:699-705` assigns
   identical colors across edges `(1, 6)`, `(2, 6)`, and `(3, 4)`
   (`Papers.arxiv_2312_14890.appendixA2_illustrativeColoring_not_proper`).

2. **Meeting Scheduling Problem (`MSP`, `paper.tex:318-320`, `arXiv:2312.14890`)**:
   In Section 3.1.3 (`paper.tex:319`), the symbolic formula
   `max_{S ⊆ T} |{a_i ∈ A | S_i ∩ S ≠ ∅}|` omits a cardinality budget `|S| ≤ k` on selected time
   slots (or non-overlap constraints across multiple required meetings `m_i` mentioned in the
   preceding prose at `paper.tex:318`). Because the attendance count is monotone in `S` (and
   submodular, `Papers.arxiv_2312_14890.isSubmodular_mspAttendingCount`), choosing `S = T`
   (`x.slots`) achieves the global maximum on every instance in polynomial time
   (`Papers.arxiv_2312_14890.mspAttendingCount_le_allSlots` and
   `Papers.arxiv_2312_14890.computableInPolyTime_unconstrainedMSPSolver`). We formalize both
   natural `NP-hard` repairs suggested by `paper.tex:318-319`:
   - **Budgeted Maximum Coverage (`|S| ≤ k`)**: `Papers.arxiv_2312_14890.MSPBudgetedDecision` and
     `Papers.arxiv_2312_14890.mspBudgetedOpt`, proved `NP-complete` via reduction from
     `VertexCover` (`Papers.arxiv_2312_14890.mspBudgetedDecision_npComplete` and
     `Papers.arxiv_2312_14890.p_eq_np_of_computableInPolyTime_mspBudgetedOpt`, with strict gap
     witness `Papers.arxiv_2312_14890.nonvacuity_msp_budget_strict_gap`).
   - **Conflict-Free Multi-Meeting Scheduling**: `Papers.arxiv_2312_14890.MSPConflictDecision`,
     incorporating per-participant required meetings `m_i` without slot overlaps, proved
     `NP-complete` via reduction from `ThreeColoring`
     (`Papers.arxiv_2312_14890.mspConflictDecision_npComplete`).

3. **0-1 Knapsack Formulation (`KSP`, `paper.tex:288-300, 310`, `arXiv:2312.14890`)**:
   Section 3.1.2 (`paper.tex:288, 299`) places `KSP` in the `NP-complete` category while writing the
   maximization objective `max ∑ v_i x_i` subject to `∑ w_i x_i ≤ W`. Because `NP-complete` is a
   class of decision problems, we formalize both the `NP-complete` threshold decision language
   `Papers.arxiv_2312_14890.KSPDecision` (`Papers.arxiv_2312_14890.kspDecision_npComplete`) and
   the optimization objective `Papers.arxiv_2312_14890.kspOptValue`, proving their equivalence
   (`Papers.arxiv_2312_14890.mem_kspDecision_iff_le_kspOptValue`) and also proving via a
   parity-doubling reduction from `SubsetSumᶜ` that verifying whether a candidate value equals the
   *exact* optimum (`Papers.arxiv_2312_14890.KSPExactValue`) is `coNP`-hard
   (`Papers.arxiv_2312_14890.kspExactValue_coNPHard`), substantiating Section 3.1.3's observation
   (`paper.tex:310`) that optimization optimality cannot be verified in polynomial time unless
   `NP = coNP` (`Papers.arxiv_2312_14890.not_polyTimeReducible_kspExactValue_npComplete_of_npNeCoNP`).
