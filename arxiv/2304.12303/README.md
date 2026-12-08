# Inoculation Strategies for Bounded Degree Graphs (`arXiv:2304.12303`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 (`v4.36.0`) formalization of Mason DiCicco, Henry Poskanzer, and Daniel Reichman,
*Inoculation strategies for bounded degree graphs* (`arXiv:2304.12303`). Every compiled
definition, theorem, lemma, corollary, and remark in `main.tex`
(Sections 1–4 and Appendix A) is proved unconditionally under standard Lean axioms, with zero
`sorry`, zero `admit`, zero `native_decide`, and zero megatheorem axioms.

## Source & Attribution

- **Title**: *Inoculation strategies for bounded degree graphs*
- **Author(s)**: Mason DiCicco, Henry Poskanzer, Daniel Reichman
- **Copyright**: Copyright © 2023 Mason DiCicco, Henry Poskanzer, Daniel Reichman (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.12303 (`arXiv:2304.12303v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Modules

- [`Papers/arxiv_2304_12303/`](Papers/arxiv_2304_12303/) — Umbrella module exporting all
  formalized components.
- [`Papers/arxiv_2304_12303/Defs.lean`](Papers/arxiv_2304_12303/Defs.lean) — Boolean `CostGame` PoA framework (built on
  `Cslib.GameTheory.CostGame`), inoculation game, attack graph, pure social cost (`th:costPure`),
  Nash equilibrium characterization (`th:nashchar`), `min{C, L} n` equilibrium upper bound
  (`cor:simpleNashUB`, `eq:poaUB`), and pure equilibria at `C ≥ L` and `C ≤ L / n`.
- [`Papers/arxiv_2304_12303/DegreeBounds.lean`](Papers/arxiv_2304_12303/DegreeBounds.lean) — Maximum-degree PoA upper
  bound `PoA(G) ≤ (√(n Δ + 1) + 1) / 2 ≤ √(n Δ)` (`th:poaDeltaUB`), matching hub-tree/path
  construction proving `PoA(G) = Ω(√(n Δ))` for all `Δ ≥ 2` and `n ≥ 4Δ - 2` (`th:largerDeltaLB`),
  and compiling `Δ = 1` counterexamples (`not_connected_of_maxDegree_le_one`,
  `inoculationPoA_le_two_of_maxDegree_le_one`).
- [`Papers/arxiv_2304_12303/FractionalNash.lean`](Papers/arxiv_2304_12303/FractionalNash.lean) — Cost-stability lemma
  (`main.tex:291-298`), fractional Nash equilibrium cost identity (`lem:mixedLB`), and existence
  of fractional Nash equilibria on stars (`th:starNash`) and connected vertex-transitive graphs
  (`th:vertexTransitiveNash`).
- [`Papers/arxiv_2304_12303/ThresholdTwo.lean`](Papers/arxiv_2304_12303/ThresholdTwo.lean) — Threshold-2 complex contagion
  inoculation game (reusing `SimpleGraph.neighborBootstrapSet` from
  `PaperLib.Combinatorics.SimpleGraph.BootstrapPercolation.Defs`), constant upper bound
  `PoA(K_{1, n-1}) ≤ 3 / 2` (`th:starthreshold`), and linear lower bound
  `PoA(biCenterStarGraph n) ≥ L n / (2(C + L))` (`th:poathresholdLB`).
- [`Papers/arxiv_2304_12303/PlanarCycleLemma.lean`](Papers/arxiv_2304_12303/PlanarCycleLemma.lean) — Triangulated planar
  map embedding and Lipton–Tarjan fundamental cycle separator lemma.
- [`Papers/arxiv_2304_12303/TopPlanarBridge.lean`](Papers/arxiv_2304_12303/TopPlanarBridge.lean) — Self-contained
  topological-to-Wagner planarity bridge via `PaperLib.Topology.JordanCurve.PlanarGraph.Kuratowski`
  and the `K₅`-minor dichotomy.
- [`Papers/arxiv_2304_12303/PlanarSeparator.lean`](Papers/arxiv_2304_12303/PlanarSeparator.lean) — Lipton–Tarjan planar
  separator theorem (`th:planarsep`) for Wagner-planar and topologically planar graphs.
- [`Papers/arxiv_2304_12303/PlanarAndTrees.lean`](Papers/arxiv_2304_12303/PlanarAndTrees.lean) — Planar graph PoA lower
  bound `Ω(n^{1/3})` (`th:planarLB`), Jordan tree centroid theorem (`th:jordanTree`, recalled 1:1
  from `PaperLib.Combinatorics.SimpleGraph.TreeSplitting`), tree splitting lemma (`lemma:trees`),
  and tree PoA lower bound `Ω(√n)` (`th:treeLB`).
- [`Papers/arxiv_2304_12303/Expanders.lean`](Papers/arxiv_2304_12303/Expanders.lean) — `α`-expander definition (reusing
  `SimpleGraph.extNeighborhood` from `PaperLib.Combinatorics.SimpleGraph.SublinearExpander`),
  dismantling resistance (`lemma:dismanteling` and linear-subgraph remark), and `O(1)` PoA bound
  (`lemma:PoA expanders`).
- [`Papers/arxiv_2304_12303/RandomGraphLaw.lean`](Papers/arxiv_2304_12303/RandomGraphLaw.lean) — Exact finite-sum law,
  monotonicity, and two-round sprinkling coupling for Mathlib's `SimpleGraph.binomialRandom`.
- [`Papers/arxiv_2304_12303/RandomGraphDFS.lean`](Papers/arxiv_2304_12303/RandomGraphDFS.lean) — Deterministic
  Krivelevich–Sudakov DFS query-tape bijection and Chernoff bound (via
  `Cslib.Probability.PMF.pi_sum_le_one_sub_mul`) proving exponential tail decay for the absence
  of a linear simple path in `G(n, (1 + ε₀/2)/n)`.
- [`Papers/arxiv_2304_12303/RandomGraphs.lean`](Papers/arxiv_2304_12303/RandomGraphs.lean) — Two-round sprinkling proof
  of `PoA(G(n, p)) = O(1)` w.h.p. for `p ≥ (1 + ε) / n` (`th:randomPOA`).
- [`Papers/arxiv_2304_12303/Witnesses.lean`](Papers/arxiv_2304_12303/Witnesses.lean) — Unconditional non-degenerate
  joint-hypothesis witnesses inhabiting every local predicate and headline theorem.

## Theorem Correspondence

All Lean declarations below live in `namespace Papers.arxiv_2304_12303`.

| Paper item (`main.tex`) | Lean declaration | Module |
|---|---|---|
| Def. Inoculation game (`main.tex:125-127`) | `inoculationGame` | `Defs.lean` |
| Def. Attack graph (`main.tex:146-151`) | `inoculatedSet`, `attackGraph`, `attackComponents` | `Defs.lean` |
| Theorem `th:costPure` (`main.tex:166-173`) | `socialCost_pure_eq` | `Defs.lean` |
| Def. `def:nash` (`main.tex:179-188`) | `Cslib.GameTheory.CostGame.IsMixedNash`, `isMixedNash_iff_forall_update_prob` | `Defs.lean` |
| Theorem `th:nashchar` (`main.tex:193-202`) | `isMixedNash_inoculationGame_iff` | `Defs.lean` |
| Corollary `cor:simpleNashUB` (`main.tex:207-215`) | `expectedSocialCost_le_min_mul_card_of_isMixedNash` | `Defs.lean` |
| Def. Price of Anarchy & Eq. `eq:poaUB` (`main.tex:224-237`) | `priceOfAnarchy`, `inoculationPoA`, `inoculationPoA_le_min_mul_card_div_optCost` | `Defs.lean` |
| Remark: pure optimum (`main.tex:400-402`) | `exists_pure_socialCost_eq_optCost` | `Defs.lean` |
| Pure NE at `C ≥ L`, `C ≤ L / n` (`main.tex:300`) | `isPureNash_allFalse_of_le`, `worstNashCost_eq_mul_card_of_connected_of_le`, `isPureNash_allTrue_of_le` | `Defs.lean` |
| Theorem `th:poaDeltaUB` (`main.tex:251-254, 404-424`) | `inoculationPoA_le_of_maxDegree`, `inoculationPoA_le_sqrt_mul_maxDegree` | `DegreeBounds.lean` |
| Theorem `th:largerDeltaLB` (`main.tex:272-275, 427-436`) | `exists_graph_inoculationPoA_ge_sqrt_mul_maxDegree` (`Δ ≥ 2`) | `DegreeBounds.lean` |
| Unnumbered Lemma (`main.tex:291-298`) | `inoculationPoA_ge_div_mul_of_exists_nash` | `FractionalNash.lean` |
| Def. fractional NE & Lemma `lem:mixedLB` (`main.tex:303-315`) | `IsFractionalNash`, `expectedSocialCost_eq_of_isFractionalNash` | `FractionalNash.lean` |
| Theorem `th:starNash` (`main.tex:319-327, 451-459`) | `exists_isFractionalNash_starGraph` | `FractionalNash.lean` |
| Def. vertex-transitive & Theorem `th:vertexTransitiveNash` (`main.tex:123, 332-340, 462-477`) | `IsVertexTransitive`, `exists_isFractionalNash_of_isVertexTransitive` | `FractionalNash.lean` |
| Theorem `th:starthreshold` (`main.tex:350-359, 485-498`) | `thresholdTwoPoA_starGraph_le` | `ThresholdTwo.lean` |
| Theorem `th:poathresholdLB` (`main.tex:363-372, 501-509`) | `biCenterStarGraph`, `thresholdTwoPoA_biCenterStarGraph_ge` | `ThresholdTwo.lean` |
| Theorem `th:planarsep` (`main.tex:561-569`) | `exists_planar_separator_of_isWagnerPlanar`, `exists_planar_separator_of_isTopologicallyPlanar` | `PlanarSeparator.lean` |
| Theorem `th:planarLB` (`main.tex:536-539, 572-584`) | `inoculationPoA_ge_of_isWagnerPlanar`, `inoculationPoA_ge_of_isTopologicallyPlanar` | `PlanarAndTrees.lean` |
| Theorem `th:jordanTree` (`main.tex:591-594`) | `exists_tree_centroid` | `PlanarAndTrees.lean` |
| Lemma `lemma:trees` (`main.tex:596-609`) | `exists_tree_split_sqrt` | `PlanarAndTrees.lean` |
| Theorem `th:treeLB` (`main.tex:544-547, 620-626`) | `inoculationPoA_ge_of_isTree` | `PlanarAndTrees.lean` |
| Def. `α`-expander (`main.tex:633-635`) | `IsAlphaExpander` | `Expanders.lean` |
| Lemma `lemma:dismanteling` (`main.tex:639-653`) | `isDismantlingResistant_of_isAlphaExpander` | `Expanders.lean` |
| Remark: linear `α`-expander subgraph (`main.tex:655-657`) | `isDismantlingResistant_of_subgraph_isAlphaExpander` | `Expanders.lean` |
| Lemma `lemma:PoA expanders` (`main.tex:660-678`) | `inoculationPoA_le_of_isDismantlingResistant` | `Expanders.lean` |
| Theorem `th:randomPOA` (`main.tex:551-554, 681-684`) | `tendsto_binomialRandom_inoculationPoA_le` | `RandomGraphs.lean` |

## Upstream Reuse

- **Mathlib**: `SimpleGraph` (connectivity, paths, cycles, trees, stars, `SimpleGraph.binomialRandom`), `MeasureTheory` (`Measure.real`, finite probability spaces), `Filter.Tendsto`, `Topology`.
- **CSLib & `cslib-frontier`**: `Cslib.GameTheory.CostGame` (`CslibFrontier.GameTheory.CostGame`), `Cslib.Probability.PMF.pi` and `Cslib.Probability.PMF.pi_sum_le_one_sub_mul` (`CslibFrontier.Probability.Chernoff`, `CslibFrontier.Probability.PMF.Event`), `SimpleGraph.instMeasurableSingletonClass` (`CslibFrontier.Foundations.MeasureTheory.Constructions.SimpleGraph`).
- **PaperLib**: `SimpleGraph.neighborBootstrapSet` (`PaperLib.Combinatorics.SimpleGraph.BootstrapPercolation.Defs`), `SimpleGraph.extNeighborhood` (`PaperLib.Combinatorics.SimpleGraph.SublinearExpander`), `SimpleGraph.IsTree.exists_centroid_branch_le_half` (`PaperLib.Combinatorics.SimpleGraph.TreeSplitting`), `SimpleGraph.IsWagnerPlanar` (`PaperLib.GroupTheory.GeometricGroupTheory.GraphMinor`), `SimpleGraph.IsTopologicallyPlanar` and `PaperLib.Topology.JordanCurve.PlanarGraph.Kuratowski`, and planar map triangulation/combinatorial maps (`PaperLib.Combinatorics.StructuralDecomposition.PlanarMap`, `PaperLib.Combinatorics.GraphMinor.PlanarTriangulation`).

## Formalization Notes

- **Side condition `Δ ≥ 2` in Theorem `th:largerDeltaLB` (`main.tex:272-275`, `arXiv:2304.12303`)**:
  The statement of Theorem `th:largerDeltaLB` asserts that for all `n ≥ 4Δ - 2` and `C ≥ L` there
  exists a (connected) `n`-vertex graph `G` of maximum degree `Δ` with `PoA(G) = Ω(√(n Δ))`,
  without explicitly excluding `Δ = 1`. When `Δ = 1`, no connected graph on `n ≥ 3` vertices has
  maximum degree at most `1` (`Papers.arxiv_2304_12303.not_connected_of_maxDegree_le_one`), and
  even without connectivity every graph of maximum degree at most `1` satisfies `PoA(G) ≤ 2`
  independent of `n` (`Papers.arxiv_2304_12303.inoculationPoA_le_two_of_maxDegree_le_one`;
  instantiated concretely in `Papers.arxiv_2304_12303.delta_one_counterexample_witness`). The
  sharp repaired theorem `Papers.arxiv_2304_12303.exists_graph_inoculationPoA_ge_sqrt_mul_maxDegree`
  proves the exact bound `PoA(G) ≥ (L / (2 C + 7 L)) * √(n Δ)` for all `Δ ≥ 2`, `n ≥ 4Δ - 2`,
  and `C ≥ L > 0`.
