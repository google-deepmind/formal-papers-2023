# Exact Methods for the Longest Induced Cycle Problem (`arXiv:2311.15899`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical formulations, valid inequalities, lazy-cut
algorithms, and isometric-cycle characterizations in *Exact Methods for the Longest Induced Cycle
Problem* (`arXiv:2311.15899v1`) by Ahmad T. Anaqreh, Boglárka G. -Tóth, and Tamás Vinkó.

All mathematical results from Sections 1–3 of `main.tex` (`arXiv:2311.15899v1`) are proved
unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero
`sorry`s. Section 4 (`main.tex:459–710`) consists of empirical computational benchmarks (Julia,
Gurobi, and Python runtimes on random and DIMACS graphs) and is outside the scope of mathematical
proof formalization, while the mathematical lower bound used there to warm-start `cec2` and
`ILP_cut2` from the longest isometric cycle (`main.tex:498`) is formally proved.

## Source & Attribution

- **Title**: *Exact Methods for the Longest Induced Cycle Problem*
- **Author(s)**: Ahmad T. Anaqreh, Boglárka G. -Tóth, Tamás Vinkó
- **Copyright**: Copyright © 2023 Ahmad T. Anaqreh, Boglárka G. -Tóth, Tamás Vinkó (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.15899v1 (`arXiv:2311.15899v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

All declarations live in `namespace Papers.arxiv_2311_15899` and are re-exported by
`Papers/arxiv_2311_15899/`. Upstream carriers and lemmas reused directly include
`Mathlib.Combinatorics.SimpleGraph.{Acyclic,Clique,CycleGraph,Dart,DegreeSum,Metric,Walk.Chord}`,
`PaperLib.Combinatorics.SimpleGraph.SmallInducedCycle` (`SimpleGraph.HasInducedCycle`), and
`CslibFrontier.Foundations.Combinatorics.SimpleGraph.Metric` (`SimpleGraph.Adj.edist_le_edist_add_one`).

| Module | Paper Section | Key Declarations |
| :--- | :--- | :--- |
| `Papers/arxiv_2311_15899/Defs.lean` | Sections 1, 2.1 | `outDarts`, `inDarts`, `incDarts`, `outDartsDart`, `cutDartsSet`, `cutEdges`, `cliqueEdges`, `IsInducedCycleVerts`, `IsHoleVerts`, `IsInducedCycleUnion`, `IsIsometricCycle`, `longestInducedCycleLen`, `longestHoleLen`, `longestIsometricCycleLen` |
| `Papers/arxiv_2311_15899/CycleStructure.lean` | Sections 1, 2.1, 3.3 | `isInducedCycleVerts_iff_connected_twoRegular`, `hasInducedCycle_iff_exists_isInducedCycleVerts`, `isInducedCycleVerts_iff_exists_chordless_cycle`, `eq_of_cycle_subset_isInducedCycleVerts`, `two_le_card_cutEdges_of_isInducedCycleVerts`, `exists_inducedCycleComponent_of_isInducedCycleUnion`, `isChordless_of_isIsometricCycle`, `longestIsometricCycleLen_le_longestInducedCycleLen`, `longestIsometricCycleLen_eq_zero_of_isAcyclic` |
| `Papers/arxiv_2311_15899/OrderModel.lean` | Section 2.2 (`LIC`, `LIC2`) | `LICRelaxFeasible`, `LICFeasible`, `LIC2RelaxFeasible`, `LIC2Feasible`, `licRelaxFeasible_iff_lic2RelaxFeasible`, `licFeasible_iff_lic2Feasible`, `LICFeasible.y_binary`, `LICFeasible.isInducedCycleVerts`, `lic_exact_opt`, `lic2_exact_opt`, `lic_nonvacuity_cycleGraph_five` |
| `Papers/arxiv_2311_15899/SubtourModel.lean` | Section 2.3 (`ILP_cut`) | `ILPCutLiteralRelaxed`, `ILPCutRelaxedFeasible`, `ILPCutCut`, `literal_ilp_c2_tautology`, `literal_ilp_c3_degree_le_one`, `literal_ilp_c3_refuted_on_cycleGraph_three`, `ilpCutRelaxedFeasible_iff`, `ilpCutObj_dartIndicator`, `ilpCut_c4_all_cycles_only_zero`, `ilpCut_c4_valid_for_other_induced_cycle`, `ilpCut_c4_cuts_component`, `ilpCut_nonvacuity_cycleGraph_five` |
| `Papers/arxiv_2311_15899/CycleEliminationModel.lean` | Sections 2.4 (`cec`), 2.5 (`CCP`, `BC1`–`BC3`) | `CECRelaxedFeasible`, `CECCut`, `cecRelaxedFeasible_iff`, `cec_c4_all_cycles_only_zero`, `cec_c4_valid_for_other_induced_cycle`, `cec_c4_cuts_subset`, `CCPFeasible`, `ccp_c1_redundant`, `ccpFeasible_iff`, `ccp_exact_opt`, `bc1_valid`, `bc1_strictly_stronger_lp`, `bc2_clique_vertex_valid`, `bc2_clique_vertex_fails_on_triangle`, `bc2_clique_edge_valid`, `bc2_clique_at_most_one_edge`, `ccp_nonvacuity_cycleGraph_five` |
| `Papers/arxiv_2311_15899/CutGeneration.lean` | Section 3.2 (Algorithms 1 & 2) | `softCounterexampleGraph`, `softCounterexample_longestInducedCycleLen`, `softCounterexample_unique_relaxed_opt`, `alg1_soft_fails_single_component`, `alg1_soft_fails_all_components`, `CutGen1RepairedStep`, `cutGen1Repaired_terminates_exact`, `CutGen2Step`, `cutGen2Step_preserves_inv`, `cutGen2Step_strict_progress`, `cutGen2_exact_from_zero`, `cutGen2_exact_from_lisc`, `cutGen2_exact_on_softCounterexample` |
| `Papers/arxiv_2311_15899/IsometricCycle.lean` | Section 3.3 (Algorithm 3) | `lokshtanovVert`, `lokshtanovGraph`, `lokshtanovTargetSet`, `Alg3ProseCond`, `Alg3LiteralCond`, `LokshtanovOddCond`, `hasIsometricCycle_two_mul_iff`, `hasIsometricCycle_two_mul_add_one_iff`, `hasIsometricCycle_iff_lokshtanov`, `alg3_prose_mk_typo_false`, `alg3_literal_false_of_bipartite`, `alg3_literal_false_negative_cycleGraph_four`, `chordedC5`, `alg3_literal_false_positive_chorded_c5`, `lokshtanov_nonvacuity_even_and_odd` |

## Formalization Notes

During formalization of `main.tex` (`arXiv:2311.15899v1`), several printed formulations and
pseudocode steps differed slightly from their intended mathematical statements. Each item below is
accompanied by a compiling theorem under standard Lean axioms documenting the literal printed form
together with its sharp mathematical repair.

1. **Reverse-arc exclusion in `ILP_cut` constraints (13) and (14) (`ilp:c2`, `main.tex:182`; `ilp:c3`, `main.tex:186`)**:
   - In the printed equation (13), summing over all `g ∈ δ⁻(i)` includes the reverse dart
     `ē = (j, i)`. Under constraint (12) (`x_e = x_{ē}`), this makes (13) identically true for
     all nonnegative `x` (`Papers.arxiv_2311_15899.literal_ilp_c2_tautology`).
   - In the printed equation (14), summing over all `δ⁻(i)` and `δ⁺(j)` counts `ē` twice whenever
     `x_e = 1`, forcing every binary solution to have degree at most `1` at every vertex
     (`Papers.arxiv_2311_15899.literal_ilp_c3_degree_le_one`) and excluding every cycle (for
     example, the indicator of `cycleGraph 3` is excluded by
     `Papers.arxiv_2311_15899.literal_ilp_c3_refuted_on_cycleGraph_three`).
   - *Repair*: Excluding `ē` from `δ⁻(i)` and `δ⁺(j)` (`Papers.arxiv_2311_15899.ILPCutRelaxedFeasible`)
     yields the intended exact characterization of `2`-regular induced subgraphs
     (`Papers.arxiv_2311_15899.ilpCutRelaxedFeasible_iff`, objective
     `Papers.arxiv_2311_15899.ilpCutObj_dartIndicator`).

2. **Dynamic vs. static quantification of cycle cuts in `ilp:c4` (`main.tex:172, 190`) and `$cec$:c4` (`main.tex:210, 215`)**:
   - Enforcing (15) (`ilp:c4`) or (20) (`$cec$:c4`) statically for every cycle `C ∈ 𝒞` eliminates
     every cycle of `G`, leaving only the all-zero solution
     (`Papers.arxiv_2311_15899.ilpCut_c4_all_cycles_only_zero`,
     `Papers.arxiv_2311_15899.cec_c4_all_cycles_only_zero`).
   - *Repair*: As used in Section 3.2 (Algorithm 2), these cuts are added lazily for discovered
     induced cycles `C`; each such cut separates every `2`-regular induced subgraph containing `C`
     as a component (`Papers.arxiv_2311_15899.ilpCut_c4_cuts_component`,
     `Papers.arxiv_2311_15899.cec_c4_cuts_subset`) while remaining valid for every other induced
     cycle (`Papers.arxiv_2311_15899.ilpCut_c4_valid_for_other_induced_cycle`,
     `Papers.arxiv_2311_15899.cec_c4_valid_for_other_induced_cycle`).

3. **Prose wording for constraint `BC:c2` (`main.tex:238, 255`)**:
   - Equation (24) (`BC:c2`, `main.tex:238`) requires `∑_{i ∈ V} y_i ≥ 4` (holes), whereas the
     explanatory prose at `main.tex:255` writes "at most four vertices". The formalization follows
     equation (24) (`Papers.arxiv_2311_15899.CCPFeasible`, `Papers.arxiv_2311_15899.ccpFeasible_iff`,
     `Papers.arxiv_2311_15899.ccp_exact_opt`); moreover,
     `Papers.arxiv_2311_15899.bc2_clique_vertex_fails_on_triangle` confirms that the clique-vertex
     inequality `BC:c14` (`main.tex:271`) requires `|S| ≥ 4` and does not hold on triangles (`K₃`).

4. **Omitted cuts on disconnected solutions in Algorithm 1 (`Cut_Generation1`, `main.tex:335–366`)**:
   - In `Cut_Generation1`, when DFS extracts a cycle `C` with `|C| > best`, the algorithm updates
     `best := |C|` without adding a cut. On the `10`-vertex simple graph
     `Papers.arxiv_2311_15899.softCounterexampleGraph` (`C₃ ∪ C₄` joined by an induced `C₅`
     meeting each component at a single vertex), `longestInducedCycleLen = 5`
     (`Papers.arxiv_2311_15899.softCounterexample_longestInducedCycleLen`), while the unique
     maximum relaxed solution is `S* = C₃ ∪ C₄` of objective `7`
     (`Papers.arxiv_2311_15899.softCounterexample_unique_relaxed_opt`). Both single-component and
     all-components callbacks add zero cuts on `S*` and terminate with `best ≤ 4 < 5`
     (`Papers.arxiv_2311_15899.alg1_soft_fails_single_component`,
     `Papers.arxiv_2311_15899.alg1_soft_fails_all_components`).
   - *Repair*: Adding a cut whenever `S` is disconnected yields an exact terminating algorithm
     (`Papers.arxiv_2311_15899.cutGen1Repaired_terminates_exact`), while Algorithm 2
     (`Cut_Generation2`, `main.tex:372–400`) is unconditionally exact as stated for both `cec2`
     and repaired `ILP_cut2`, both from `best = 0` (`Papers.arxiv_2311_15899.cutGen2_exact_from_zero`)
     and warm-started from `longestIsometricCycleLen G`
     (`Papers.arxiv_2311_15899.cutGen2_exact_from_lisc`).

5. **Target-set indexing and parity handling in Algorithm 3 (`alg:LIC`, `main.tex:408, 449`)**:
   - The prose at `main.tex:408` defines `M_k(u, v) = {(u, x) ∈ V(G_k) : (v, x) ∈ E(G)}` and tests
     `(v, x) ∈ M_k(u, v)`, which forces `v = u` and cannot hold for any graph `G` and `k ≥ 2`
     (`Papers.arxiv_2311_15899.alg3_prose_mk_typo_false`).
   - The pseudocode at `main.tex:449` tests `(v, x) ∈ M_k(v, u)` (i.e. `d(v, x) = ⌊k/2⌋` and
     `(u, x) ∈ E(G)`), which cannot hold for any even `k = 2r` in any bipartite graph
     (`Papers.arxiv_2311_15899.alg3_literal_false_of_bipartite`), causing a false negative on
     `cycleGraph 4` (`Papers.arxiv_2311_15899.alg3_literal_false_negative_cycleGraph_four`).
   - For odd `k = 5`, the pseudocode condition at `main.tex:449` produces a false positive on
     `Papers.arxiv_2311_15899.chordedC5` (`cycleGraph 5` with chord `{0, 3}`), accepting
     `(u, v, x) = (0, 2, 4)` even though `chordedC5` contains no induced or isometric `5`-cycle
     (`Papers.arxiv_2311_15899.alg3_literal_false_positive_chorded_c5`).
   - *Repair*: Lokshtanov's exact parity-separated characterizations are proved for all `k ≥ 3`:
     `d_{G_{2r}}((u, v), (v, u)) = r` for even `k = 2r` (`r ≥ 2`,
     `Papers.arxiv_2311_15899.hasIsometricCycle_two_mul_iff`) and closed length-`r` chains of
     antipodal vertex-edge triples (`Papers.arxiv_2311_15899.LokshtanovOddCond`) for odd
     `k = 2r + 1` (`r ≥ 1`, `Papers.arxiv_2311_15899.hasIsometricCycle_two_mul_add_one_iff`),
     unified in `Papers.arxiv_2311_15899.hasIsometricCycle_iff_lokshtanov`.
