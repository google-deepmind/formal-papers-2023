# Solving the recoverable robust shortest path problem in DAGs (`arXiv:2309.02816`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A Lean 4 formalization of all definitions, equivalences, reductions, dynamic programming
algorithms, correctness proofs, and asymptotic running-time bounds in Marcel Jackiewicz, Adam
Kasperski, and Pawel Zielinski, *"Solving the recoverable robust shortest path problem in DAGs"*
(`arXiv:2309.02816`), verified under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`).

## Source & Attribution

- **Title**: *Solving the recoverable robust shortest path problem in DAGs*
- **Author(s)**: Marcel Jackiewicz, Adam Kasperski, Pawel Zielinski
- **Copyright**: Copyright © 2023 Marcel Jackiewicz, Adam Kasperski, Pawel Zielinski (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.02816 (`arXiv:2309.02816v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live inside `namespace Papers.arxiv_2309_02816` and are exported via the
top-level umbrella `Papers/arxiv_2309_02816/`:

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2309_02816/Defs.lean` | `Multidigraph`, `IsDipath`, `IsAcyclic`, `IsMinCost`, `Rob Rec SP` (eq. 1), `Rec SP` (eq. 2), `CSP`, interval-uncertainty minimax simplification, `k = 0` reduction, and acyclic segment decomposition. |
| `Papers/arxiv_2309_02816/CSPDAG.lean` | Adjacency-list representation (`IsAdjRep`), topological sorting (`topologicalSortDAG`), `O(|V| + |A|T)` DAG `CSP` solver (`cspDAG`), and `O(|V| + |A|)` shortest-path + predecessor reconstruction (`spDAGParent`, `reconstructPath`). |
| `Papers/arxiv_2309_02816/Reduction.lean` | Shared `ReducedArc` adjacency-list graph carrier (`adjListGraph`) and `O(|V| + |A|)` `e^{(0)}` minimum parallel-arc table builder (`buildMinEdgeTable`). |
| `Papers/arxiv_2309_02816/Layered.lean` | `Multidigraph.IsLayered` (bridged to `Cslib.LayeredDigraph`), `layeredDiffM`, layered reduction (`layered_reduction_iff`), `solveRecSPLayered`, and **Theorem 1** (`O(|A||V| + |V|^2 k)`). |
| `Papers/arxiv_2309_02816/GeneralDAG.lean` | General DAG `k + 1`-type reduced graph construction, `dag_reduction_iff`, `solveRecSPDAG`, and **Theorem 2** (`O(|V|^2 |A| k^2)`). |
| `Papers/arxiv_2309_02816/ASPTree.lean` | Binary decomposition tree `ASPTree` for arc series-parallel (ASP) multidigraphs, realization `toMultidigraph`, `ASPTree.isAcyclic`, and exact path characterizations for leaf, parallel, and series nodes. |
| `Papers/arxiv_2309_02816/ASP.lean` | Equations (3)–(5) (`IsLocost`, `IsUpcost`, `IsOptcost`), leaf initialization, **Algorithm 1** (`aspParallelStep`), **Algorithm 2** (`aspSeriesStep`), `solveRecSPASP`, and **Theorem 3** (`O(|A| k^2)`). |
| `Papers/arxiv_2309_02816/Witnesses.lean` | Non-degenerate joint-hypothesis witnesses for `k = 0`, Theorem 1 (layered with parallel arcs), Theorem 2 (non-layered DAG with negative arc cost), and Theorem 3 (composite 5-arc ASP tree). |

## Formalized Results

Every declaration below is in `namespace Papers.arxiv_2309_02816`:

| Source item (`main.tex`) | Lean declaration(s) |
| :--- | :--- |
| Section 1–2 definitions (`SP`, `Rob Rec SP` eq. 1 `\label{rrsp}`, `Rec SP` eq. 2 `\label{rsp}`, `Φ(X, k)`, `U`) (lines 108–166) | `Multidigraph`, `Multidigraph.IsMinSPCost`, `Multidigraph.InNeighborhood`, `Multidigraph.IntervalScenarioSet`, `Multidigraph.IsMinRobRecSPCost`, `Multidigraph.IsMinRecSPCost` |
| Section 2 minimax simplification: `max_{S ∈ U} min_{Y ∈ Φ(X, k)} ∑ c_e^S = min_{Y ∈ Φ(X, k)} ∑ (cHat_e + delta_e)` (lines 157–158) | `Multidigraph.isWorstCaseSecondStage_iff_isSecondStageMin_upper` |
| Section 2 equivalence `Rob Rec SP` ↔ `Rec SP` with `cBar = cHat + delta` (lines 159–166) | `Multidigraph.robRecSP_le_iff_recSP_le`, `Multidigraph.isMinRobRecSPCost_iff_isMinRecSPCost` |
| Section 1 `k = 0` reduction of `Rob Rec SP` to `SP` under `C + cHat + delta` (lines 148–150) | `Multidigraph.isMinRobRecSPCost_zero_iff_isMinSPCost` |
| Section 2.1 `CSP` in DAGs in `O(|A|T)` time (lines 190–195, citing Hassin [H92]) | `Multidigraph.IsMinCSPCost`, `cspDAG`, `cspDAG_correct`, `cspDAG_time` |
| Section 2.1 layered multidigraph definition (lines 180–182) | `Multidigraph.IsLayered`, `Multidigraph.IsLayered.toLayeredDigraph`, `Multidigraph.IsLayered.isAcyclic` |
| Section 2.1 **Theorem 1** (`\label{tred}`, lines 183–219): `Rec SP` (and `Rob Rec SP`) in layered multidigraphs in `O(|A||V| + |V|^2 k)` time | `layered_reduction_iff`, `solveRecSPLayered`, `theorem_layered_recSP`, `theorem_layered_recSP_isBigO`, `theorem_layered_robRecSP` |
| Section 2.2 **Theorem 2** (lines 224–253): `Rec SP` (and `Rob Rec SP`) in general acyclic multidigraphs in `O(|V|^2 |A| k^2)` time | `dag_reduction_iff`, `solveRecSPDAG`, `theorem_dag_recSP`, `theorem_dag_recSP_isBigO`, `theorem_dag_robRecSP` |
| Section 2.3 ASP binary decomposition tree `𝒯` & equations (3)–(5) (`\label{locost}`, lines 264–304) | `ASPTree`, `ASPTree.toMultidigraph`, `ASPTree.isAcyclic`, `ASPTree.IsLocost`, `ASPTree.IsUpcost`, `ASPTree.IsOptcost`, `ASPTree.ASPTable`, `ASPTree.IsValidTable` |
| Section 2.3 leaf initialization, **Algorithm 1** (`\label{parallel}`, lines 327–345), **Algorithm 2** (`\label{series}`, lines 346–362) | `ASPTree.aspLeafInit`, `ASPTree.aspLeafInit_correct`, `ASPTree.aspParallelStep`, `ASPTree.aspParallelStep_correct`, `ASPTree.aspSeriesStep`, `ASPTree.aspSeriesStep_correct` |
| Section 2.3 **Theorem 3** (lines 365–434): `Rec SP` (and `Rob Rec SP`) in ASP multidigraphs in `O(|A| k^2)` time | `ASPTree.aspDP`, `ASPTree.aspDP_correct`, `ASPTree.solveRecSPASP`, `ASPTree.theorem_asp_recSP`, `ASPTree.theorem_asp_recSP_isBigO`, `ASPTree.theorem_asp_robRecSP` |
| Joint-hypothesis non-vacuity & exact optimality witnesses | `layeredWitness_theorem1`, `layeredWitness_zero_recovery`, `dagWitness_theorem2`, `aspWitness_theorem3` |

## Upstream Library Reuse

This formalization directly builds on canonical carriers and complexity primitives from `Mathlib`,
`Cslib`, and `CslibFrontier`:

- **Multidigraphs & paths**: `Cslib.Multidigraph.toDigraph`, `Cslib.Multidigraph.IsDipath`,
  `Cslib.Multidigraph.IsDipath.nodup`, `Cslib.Multidigraph.IsDipath.reflTransGen_toDigraph`
  (`CslibFrontier.Foundations.Combinatorics.Multidigraph.{Basic,Connectivity}`).
- **Layered digraphs & acyclicity**: `Cslib.LayeredDigraph`
  (`CslibFrontier.Foundations.Combinatorics.Digraph.Layered`), `Relation.Acyclic`, and
  `Relation.acyclic_of_rank` (`Cslib.Foundations.Relation.Defs`,
  `CslibFrontier.Foundations.Relation.Acyclic`).
- **Topological sorting**: `Cslib.Algorithms.Lean.DFS.topologicalSort`,
  `Cslib.Algorithms.Lean.DFS.IsTopologicalOrder`, and
  `Cslib.Algorithms.Lean.DFS.isTopologicalOrder_topologicalSort_iff`
  (`CslibFrontier.Algorithms.Lean.DFS.{Basic,TopologicalSort}`).
- **Running-time analysis**: `Cslib.Algorithms.Lean.TimeM` (`Cslib.Algorithms.Lean.TimeM`) and
  `Cslib.CostIsBigO` (`CslibFrontier.Foundations.Analysis.Asymptotics.CostBound`).

## Formalization Notes

Every mathematical claim in `arXiv:2309.02816` (`main.tex`) is valid
as stated and is proved unconditionally under standard Lean axioms; no mathematical statement
repairs or counterexamples were required. The following notes record modeling conventions and minor
typographical slips in the source LaTeX:

1. **Running-time model and asymptotic bounds**: All algorithms (`topologicalSortDAG`, `cspDAG`,
   `spDAGParent`, `buildMinEdgeTable`, `solveRecSPLayered`, `solveRecSPDAG`, `aspParallelStep`,
   `aspSeriesStep`, `solveRecSPASP`) are written in the `Cslib` step-counting monad `TimeM ℕ`,
   charging one unit per elementary graph/table inspection, arithmetic addition, or comparison over
   an arbitrary linearly ordered commutative monoid `W`. Each headline theorem gives both an
   explicit non-asymptotic elementary-operation upper bound and a `Cslib.CostIsBigO` asymptotic
   bound (`theorem_layered_recSP_isBigO`, `theorem_dag_recSP_isBigO`, `theorem_asp_recSP_isBigO`).
   In Theorem 2, `solveRecSPDAG` runs a single `O(|V| + |A|k)` `cspDAG` pass per source vertex `i`
   (simultaneously obtaining shortest `≤ l`-arc paths for all `j` and `1 ≤ l ≤ k`), yielding the
   tighter elementary-operation bound `O(|V||A|k + |V|^2 k^2) ⊆ O(|V|^2 |A| k^2)` and implying the
   paper's `O(|V|^2 |A| k^2)` bound on all non-empty graphs (`|V|, |A|, k ≥ 1`).
2. **Binary decomposition tree representation in Theorem 3**: Following Section 2.3 (`main.tex`,
   lines 264–273 and 427–428), which cites Valdes, Tarjan, and Lawler [VTL82] for linear-time
   `O(|A|)` recognition of the binary decomposition tree `𝒯` of an ASP multidigraph, Theorem 3 is
   stated and proved directly on the binary decomposition tree carrier `ASPTree` (whose realized
   multidigraph `t.toMultidigraph` has `Fintype.card t.Arc = t.numArcs` arcs and is proved acyclic
   in `ASPTree.isAcyclic`). The `O(|A|)` graph-to-tree recognition algorithm of [VTL82] is not
   re-formalized; all `O(|A| k^2)` bottom-up DP steps (leaf initialization, Algorithm 1,
   Algorithm 2, and final minimization) are fully proved.
3. **General arc costs and recovery budget `k`**: Consistent with `main.tex` line 176 (dropping
   cost nonnegativity for acyclic multidigraphs), all `Rec SP` theorems allow arbitrary costs in any
   `[LinearOrder W] [AddCommMonoid W] [IsOrderedAddMonoid W]` (including negative real costs, as
   witnessed in `dagWitness_theorem2` and `aspWitness_theorem3`), and all `Rob Rec SP` theorems over
   `ℝ` require only `∀ e, 0 ≤ delta e` (so every uncertainty interval `[cHat e, cHat e + delta e]`
   is nonempty). All theorems hold for arbitrary `k : ℕ`, including `k = 0` and `k ≥ |V|`.
4. **Minor typographical slips in `main.tex` (no mathematical impact)**:
   - On `main.tex` lines 392–393 (Theorem 3 proof, parallel case), the text writes
     `Φ_{G_σ} = Φ_{left(σ)} ∪ Φ_{G_{left(σ)}}` with `Φ_{G_{left(σ)}} ∩ Φ_{G_{left(σ)}} = ∅`; the
     second summand is clearly `Φ_{G_{right(σ)}}`, matching `ASPTree.isDipath_parallel_iff`.
   - In the captions of Algorithm 1 (`main.tex`, line 342) and Algorithm 2 (`main.tex`, line 359),
     `C_{G_{left(σ)}}` is omitted from the argument list even though both algorithms read it on
     lines 332, 336, and 353. Our `aspParallelStep` and `aspSeriesStep` take complete `ASPTable`
     values for both children.
