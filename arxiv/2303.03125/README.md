# A Simple 2-Approximation for Maximum-Leaf Spanning Tree (`arXiv:2303.03125v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 (`v4.36.0`) formalization of I-Cheng Liao and Hsueh-I Lu, *"A Simple 2-Approximation for Maximum-Leaf Spanning Tree"* (`arXiv:2303.03125v1`, DOI: `10.1142/S0129054123420029`), covering both the graph-theoretic 2-approximation analysis (Sections 2–3, including Lemmas 1–4, Equations (1)–(3), and the Figure 4 tightness construction) and the linear-time $O(m)$ Word RAM implementation (Section 4 and Theorem 1), verified unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *A Simple 2-Approximation for Maximum-Leaf Spanning Tree*
- **Author(s)**: I-Cheng Liao, Hsueh-I Lu
- **Copyright**: Copyright © 2023 I-Cheng Liao, Hsueh-I Lu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.03125v1 (`arXiv:2303.03125v1`, March 2023); DOI: https://doi.org/10.1142/S0129054123420029
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Main Results & 1:1 Correspondence

Every declaration lives in `namespace Papers.arxiv_2303_03125` and is exported by `Papers/arxiv_2303_03125/`.

| Paper item (`main.tex`) | Lean declaration (`Papers.arxiv_2303_03125.*`) | Module |
| :--- | :--- | :--- |
| **Theorem 1** (`main.tex:109-113`): $O(m)$-time 2-approximation algorithm | `theorem1_linear_time_two_approx`, `mlstProg_spec` | `LinearTimeCorrectness.lean` |
| **Theorem 1 (approximation ratio, arbitrary finite `V`)** (`main.tex:109-113`) | `exists_two_approx_spanningTree_all`, `TreeAlgoTrace.two_approx_of_trace`, `TreeAlgoTrace.two_approx_strict_of_trace` | `ApproxRatio.lean` |
| **Algorithm `tree(G)`** (Section 2, Figure 1, `main.tex:199-236`) | `W2`, `W1`, `W0`, `expandSubgraph`, `TreeAlgoTrace`, `TreeAlgoTrace.isSpanningTree_outputTree`, `exists_treeAlgoTrace` | `Defs.lean`, `ApproxRatio.lean` |
| **Vertex rank $r(v)$, unique-rank set $U$, forest $F$, component count $k$** (`main.tex:267-386`) | `TreeAlgoTrace.rank`, `TreeAlgoTrace.uniqueRankSet`, `TreeAlgoTrace.rankForest`, `TreeAlgoTrace.largeCompCount`, `TreeAlgoTrace.parent` | `Defs.lean` |
| **Rank-characterization equivalences** (`main.tex:296-304`) | `TreeAlgoTrace.mem_W2_iff_rank_eq`, `TreeAlgoTrace.mem_W1_iff_rank_lt_not_mem_U`, `TreeAlgoTrace.mem_W0_iff_rank_lt_mem_U` | `RankLemmas.lean` |
| **Lemma 1** (`main.tex:305-310`): path $uvw$, $\{u,v\} \subseteq U$, $r(u)<r(v)<r(w) \Rightarrow d_G(v)=2$ | `TreeAlgoTrace.lemma1_deg_eq_two` | `RankLemmas.lean` |
| **Lemma 2 & Equation (1)** (`main.tex:322-347`): at most one higher-rank neighbor | `TreeAlgoTrace.lemma2_at_most_one_higher_neighbor` | `RankLemmas.lean` |
| **Lemma 3** (`main.tex:352-360`): $uv \in E(G)$, $u \in V_2(F) \Rightarrow r(u) \ge r(v)$ | `TreeAlgoTrace.lemma3_rank_ge_of_mem_V2` | `RankLemmas.lean` |
| **Lemma 4** (`main.tex:362-375`): $uv \in E(G)$, $u \in U$, $v \in L(F) \Rightarrow r(u) > r(v)$ | `TreeAlgoTrace.lemma4_rank_gt_of_mem_U_of_mem_leaf` | `RankLemmas.lean` |
| **Forest $F$ bounds & $n - \lvert U\rvert \le 2\lvert L(T)\rvert + k - 2$** (`main.tex:386-407`) | `TreeAlgoTrace.rankForest_comp_ncard_eq_one_or_ge_three`, `TreeAlgoTrace.ncard_leafSet_rankForest_add_one`, `TreeAlgoTrace.ncard_largeComp_le_two_mul_leaves`, `TreeAlgoTrace.card_verts_sub_U_bound` | `ForestBounds.lean` |
| **Equation (3) (repaired)** (`main.tex:430-438`; see Formalization Notes) | `TreeAlgoTrace.repaired_equation3`, `counterexample_equation3_literal` | `ApproxRatio.lean`, `Examples.lean` |
| **Equation (2)** (`main.tex:410-413`): $\lvert L(R)\rvert \le n - \lvert U\rvert - k + 1$ | `TreeAlgoTrace.equation2_leaf_bound`, `TreeAlgoTrace.no_two_leaves_on_distinct_rank_path` | `ApproxRatio.lean` |
| **Tightness family & Figure 4** (`main.tex:566-571`): $\lvert L(R)\rvert = 2\lvert L(T)\rvert - 2$ | `tightGraph`, `tightness_family`, `tightness_figure4` | `Examples.lean` |
| **Section 4 linear-time Word RAM implementation** (`main.tex:573-613`) | `mlstProg`, `mlstProg_realizes`, `validHistory_mlstProg`, `mainStepProg_spec`, `mlstProg_spec` | `LinearTimeOps.lean`–`LinearTimeCorrectness.lean` |
| **Unconditional cyclic non-vacuity witness for Theorem 1** | `nonvacuity_theorem1` | `LinearTimeCorrectness.lean` |

## Module Structure

- `Papers/arxiv_2303_03125/` — Top-level entry point re-exporting all 12 submodules.
- `Papers/arxiv_2303_03125/Defs.lean` — Degree classes (`leafSet`, `internalSet`, `isolatedSet`), outside neighbors, `expandSubgraph`, priority sets `W2`/`W1`/`W0`, `TreeAlgoTrace`, vertex ranks, `uniqueRankSet`, `rankForest`, `largeCompCount`, and `parent`.
- `Papers/arxiv_2303_03125/RankLemmas.lean` — Rank monotonicity, expansion-order characterizations, and Lemmas 1–4.
- `Papers/arxiv_2303_03125/ForestBounds.lean` — Acyclic edge/component counting, connected-component characterization of `rankForest`, $|L(F)| + 1 = |L(T)| + k$, $|V(F_i)| + 1 \le 2|L(F_i)|$, and $n + 2 \le 2|L(T)| + |U| + k$.
- `Papers/arxiv_2303_03125/ApproxRatio.lean` — Distinct-rank path leaf exclusion (Cases 1, 2, 3a–3c), repaired Equation (3), minimal connecting forest $S$, Equation (2), $|L(R)| + 1 \le 2|L(T)|$, and existence of `TreeAlgoTrace` on every connected finite graph.
- `Papers/arxiv_2303_03125/Examples.lean` — Star graphs, infinite tightness family `tightGraph k` ($|L(R)| = 2|L(T)| - 2$), concrete Figure 4 ($k = 5$, $|L(T)| = 6$, $|L(R)| = 10$), and concrete witnesses for the Formalization Notes below.
- `Papers/arxiv_2303_03125/LinearTimeOps.lean` — Word RAM memory layout (`WramCtx`, `scratchSize`) and low-level verified subroutines (`fillRange`, `initGraphProg`, `findRootProg`, `unlinkHalfEdgeProg`, `adjUnlinkLoop`, `addVertexProg`) with `Realizes .exact` (zero local work) and `ValidHistory`.
- `Papers/arxiv_2303_03125/LinearTimeProg.lean` — High-level Word RAM programs (`expandProg`, `mainStepProg`, `mainLoop`, `mlstProg`), safety predicates (`MlstSafe`), `mlstProg_realizes`, and `validHistory_mlstProg`.
- `Papers/arxiv_2303_03125/LinearTimeInit.lean` — Graph edge-list input encoding (`GraphInput`, `encodeGraphInput`), half-edge specifications, linked-list invariants (`StaticGraphInv`, `DynUInv`), and correctness of `initGraphProg` and `findRootProg`.
- `Papers/arxiv_2303_03125/LinearTimeLists.lean` — Doubly-linked-list unlinking (`unlinkHalfEdgeProg_spec`, `adjUnlink_loop_spec`), `addVertexProg_spec`, and `expandProg_spec`.
- `Papers/arxiv_2303_03125/LinearTimeState.lean` — `decodeParent`, `PartialTrace`, main-loop invariant `LoopState`, termination rank `LoopState.rank`, amortized potential `LoopState.pot`, and Case 1 (`W2` nonempty) step proof `mainStepProg_spec_w2`.
- `Papers/arxiv_2303_03125/LinearTimeStep.lean` — Cases 2–4 (`W1`, `W0`, termination) step proof `mainStepProg_spec_w1_w0` and unified `mainStepProg_spec`.
- `Papers/arxiv_2303_03125/LinearTimeCorrectness.lean` — Main-loop induction, degenerate $n \le 2$ handler, `mlstProg_spec` (`memoryCost ≤ 129 * (m + 1)`), headline **Theorem 1** (`theorem1_linear_time_two_approx`), and concrete cyclic witness `nonvacuity_theorem1` (`tightGraph 2`, `Fin 5`, `7` edges, word width `w = 8`).

## Upstream Dependencies

This formalization builds directly on canonical upstream graph-theory and Word RAM libraries without duplicating them:

- **`Mathlib`**: `SimpleGraph`, `SimpleGraph.Connected`, `SimpleGraph.IsTree`, `SimpleGraph.IsAcyclic`, `SimpleGraph.Subgraph`, `SimpleGraph.Walk`, `SimpleGraph.ConnectedComponent`, `SimpleGraph.sum_degrees_eq_twice_card_edges`, `Set.ncard`.
- **`CslibFrontier` (`Foundations.Combinatorics.SimpleGraph.*`)**: `SimpleGraph.IsSpanningTree`, `SimpleGraph.IsTree.parent`, `SimpleGraph.Subgraph.IsSubtree`, `SimpleGraph.subtreeHull`, `SimpleGraph.leaves`, `SimpleGraph.parentGraph`, `SimpleGraph.parentGraph_adj`.
- **`Cslib` & `CslibFrontier` (`Computability.WordRAM.*`)**: `Cslib.WordRAM.Program`, `Cslib.WordRAM.Runs`, `Cslib.WordRAM.step`, `Cslib.WordRAM.State.init`, `Cslib.WordRAM.Realization.Realizes`, `Cslib.WordRAM.Realization.Memory`, `Cslib.WordRAM.Realization.memoryCost`, `Cslib.WordRAM.Realization.boundedWhile`, and `Realizes.exists_standard_basis_init_program_state_from_words` (standard-basis width-blind Word RAM compilation).

## Formalization Notes

Three localized points in `main.tex` (`arXiv:2303.03125v1`) required minor clarifications or repairs during formalization; none affect Theorem 1, Lemmas 1–4, or Equation (2):

1. **Equation (3) (`main.tex:435-438`)**: The text establishes $L(R') \cap L(F) = \varnothing$ and $L(R) \cap V(R') \subseteq L(R')$ (`main.tex:432-434`), and then writes $L(R) \cap L(F) = \varnothing$ in Equation (3) (`main.tex:435-438`). Taken literally without intersecting with $V(R')$, the identity can fail whenever a leaf of $F$ is also a leaf of $R$ outside $V(R')$ (for instance on the 3-vertex star graph `starGraph 0` on `Fin 3`, where `T = R = F` has `1 ∈ L(R) ∩ L(F)`). This is witnessed by the standard-axiom counterexample `Papers.arxiv_2303_03125.counterexample_equation3_literal`. What follows from `main.tex:432-434` is the sharpened identity $L(R) \cap V(R') \cap L(F) = \varnothing$, proved as `Papers.arxiv_2303_03125.TreeAlgoTrace.repaired_equation3`, which is all that the remainder of the proof of Equation (2) (`Papers.arxiv_2303_03125.TreeAlgoTrace.equation2_leaf_bound`) uses because $V(S) \subseteq V(R')$.
2. **Section 4, Case 3 waiting-list name (`main.tex:598-599`)**: In the case $W_2 = W_1 = \varnothing$ and $W_0 \neq \varnothing$, `main.tex:598-599` writes "Delete a vertex $u$ from the bottom of $W_2$." This is a typographical slip for $W_0$, as confirmed by the surrounding condition $W_2 = W_1 = \varnothing, W_0 \neq \varnothing$ and the stack-order discussion at `main.tex:608-611`. In `Papers.arxiv_2303_03125.mainStepProg`, Case 3 pops $u$ from the most recently inserted end of $W_0$.
3. **Section 4, Case 2 outside-degree guards (`main.tex:593-596`)**: In Case 2 ($W_2 = \varnothing, W_1 \neq \varnothing$), `main.tex:594-596` tests the literal equality $\lvert V_{T \cup E_T(u)}(v_T(u))\rvert = 1$ before inserting $u$ into $W_0$ and otherwise expands $T$ at $u$. However, when $u \in W_0(T)$ has $\lvert V_T(u)\rvert = 1$ and its unique outside neighbor $v_T(u)$ has **zero** remaining outside neighbors ($\lvert V_{T \cup E_T(u)}(v_T(u))\rvert = 0$), a literal $= 1$ test would prematurely expand $u \in W_0(T)$ ahead of vertices in $W_1(T)$; this situation is witnessed on a concrete 7-vertex graph by `Papers.arxiv_2303_03125.witness_section4_case2_zero_outside_deg`. In addition, earlier expansions may reduce $\lvert V_T(u)\rvert$ to $0$ before $u$ is popped from $W_1$, so $v_T(u)$ may no longer exist. `Papers.arxiv_2303_03125.mainStepProg` guards Case 2 with $\lvert V_T(u)\rvert = 1$ (skipping $u$ if $\lvert V_T(u)\rvert = 0$) and uses the $\le 1$ test matching Figure 1 (`main.tex:205-206`) before deferring $u$ to $W_0$.
