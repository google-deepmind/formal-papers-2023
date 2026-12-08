# Bounded-Diameter Tree-Decompositions (`arXiv:2306.13282v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of Eli Berger and Paul Seymour's *Bounded-diameter tree-decompositions* (`main.tex`, `arXiv:2306.13282v3`). All paper declarations live strictly in `namespace Papers.arxiv_2306_13282`.

## Source & Attribution

- **Title**: *Bounded diameter tree-decompositions*
- **Author(s)**: Eli Berger, Paul Seymour
- **Copyright**: Copyright © 2023 Eli Berger, Paul Seymour (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.13282 (`arXiv:2306.13282v3`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Reusable `PaperLib` Infrastructure

Reusable tree-decomposition and diameter-width infrastructure in `PaperLib/Combinatorics/StructuralDecomposition/`:

- [`TreeMedian.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/StructuralDecomposition/TreeMedian.lean):
  tree-decomposition pullbacks (`comap_embedding`), arbitrary-universe `Small.{u}` reindexing (`exists_small_subtree_of_map`, `exists_small_index`), nonempty-bag pruning (`exists_nonempty_bags`), path interception (`exists_mem_bag_of_walk_of_mem_path`), and unique tree medians (`IsTree.median` and full API).
- [`TreeLength.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/StructuralDecomposition/TreeLength.lean):
  `outerDiameter`, `innerDiameter`, `HasOuterDiameterWidthLe`, `HasInnerDiameterWidthLe`, `odw`, `idw` in `ℕ∞`, `odw_le_idw`, graph isomorphism and isometric-embedding laws, exact connected-component `iSup` and disjoint-sum laws (`odw_eq_iSup_connectedComponent`, `odw_sum`, `idw_sum`), exact characterizations on `⊥`, `⊤`, trees, and finite chordal graphs (`odw_le_one_iff_isChordal`, `idw_le_one_iff_isChordal`), and separation witnesses on `cycleGraph 4` and `cycleGraph 6` (`odw = 2 < 3 = idw`).

## Paper Modules & Architecture (`Papers/arxiv_2306_13282/`)

Package modules: [`Papers/arxiv_2306_13282/`](Papers/arxiv_2306_13282/).

1. [`Basic.lean`](Papers/arxiv_2306_13282/Basic.lean) — Cycle vertex sets `cycleVerts`, arcs `IsCycleArc`, two-arc decomposition, cycle distance `cycleDist`, geodesic cycles `IsGeodesicCycle`, loaded cycles `IsLoadedCycle`, `loadedCycleDist`, `IsGeodesicLoadedCycle`, and `glc` in `ℕ∞`.
2. [`Metric.lean`](Papers/arxiv_2306_13282/Metric.lean) — Additive distortion `ad`, graph quasi-isometries `IsGraphQuasiIsometry`, bottleneck constant `bottleneckConstant`, McCarty-width `mcw`, and spanning-tree cycle-distortion `cycleDistortion`.
3. [`BFSTreeDecomposition.lean`](Papers/arxiv_2306_13282/BFSTreeDecomposition.lean) — BFS distance-layer equivalence classes `BFSLayerComponent`, BFS tree `bfsTree`, and refined BFS bags `bfsBag` (`isTreeDecomposition_bfsBag`).
4. [`CycleDecomposition.lean`](Papers/arxiv_2306_13282/CycleDecomposition.lean) — `\label{intercept}` recall (`exists_mem_bag_of_walk_of_mem_path`), `idw ≤ 2 * odw`, cycle decomposition, and `glc ≤ 3 * odw`.
5. [`TriangularGrid.lean`](Papers/arxiv_2306_13282/TriangularGrid.lean) — Finite triangular lattice `triangularGridGraph n`, exact $L^\infty$-difference metric `triDist`, unique geodesic grid lines, and proof that every geodesic cycle has length `3`.
6. [`TriangularGridPerimeter.lean`](Papers/arxiv_2306_13282/TriangularGridPerimeter.lean) — Perimeter geodesic loaded cycle of load `n` on `triangularGridGraph n`, establishing `n / 3 ≤ odw`.
7. [`MainTheorem.lean`](Papers/arxiv_2306_13282/MainTheorem.lean) — BFS-based lower bound `\label{mainthm3}` (`exists_isGeodesicLoadedCycle_of_le_odw`, `exists_isGeodesicLoadedCycle_odw_div_two`) and full `\label{mainthm}` (`odw - 1 ≤ glc ≤ 3 * odw`).
8. [`TreeMetricContraction.lean`](Papers/arxiv_2306_13282/TreeMetricContraction.lean) — Quotient-free tree-metric contraction and edge subdivision proving `\label{kerr2}` (`(1, 6 * odw.toNat)`-quasi-isometry onto a tree and `ad ≤ 6 * odw`).
9. [`QuasiIsometry.lean`](Papers/arxiv_2306_13282/QuasiIsometry.lean) — Repaired `\label{quasitobags}` / `\label{quasitobags0}` (`G.Connected` and `odw ≤ ⌊L * (L + 2 * C + 1)⌋`), `(1, C)` vs `ad ≤ ⌊C⌋`, `\label{kerrapp}` (`(odw - 1) / 2 ≤ ad ≤ 6 * odw + 1`), and constructive `\label{kerr}`.
10. [`Bottleneck.lean`](Papers/arxiv_2306_13282/Bottleneck.lean) — `\label{bottle}` (`2 * bottleneckConstant ≤ glc`), `\label{tomanning}` (`odw ≤ 4 * bottleneckConstant + 3` unconditionally and `(1, 24 * Δ + 18)`-quasi-isometry when connected), and `\label{manning2}`.
11. [`McCartyWidth.lean`](Papers/arxiv_2306_13282/McCartyWidth.lean) — `\label{mccarty0}` / `\label{mccarty}` (`(odw - 3) / 6 ≤ mcw ≤ odw`).
12. [`SpanningTreeDistortion.lean`](Papers/arxiv_2306_13282/SpanningTreeDistortion.lean) — `idw ≤ 2 * cycleDistortion` and finite recursive chordal Farey graphs `fareyGraph d` (`\label{counterex}`, `idw = 1` yet every spanning tree has distortion `≥ d + 2`).
13. [`Counterexamples.lean`](Papers/arxiv_2306_13282/Counterexamples.lean) — Standard Lean axioms formal counterexamples for the three source-statement divergences in `main.tex`.

## Source Correspondence Table

| `main.tex` label / lines | Mathematical statement | Lean declaration(s) (in `Papers.arxiv_2306_13282` unless noted) | Module |
| :--- | :--- | :--- | :--- |
| `\label{RS5}` (`116–119`) | Background: Robertson–Seymour grid-minor theorem | Historical motivation only (unused in paper proofs) | — |
| `\label{diestel}` (`128–131`) | Background: Diestel–Müller connected tree-width theorem | Historical motivation only (unused in paper proofs) | — |
| `\label{uncle}` (`146–150`) | Background: Seymour tree-chromatic / chordal-diameter theorem | Historical motivation only (unused in paper proofs) | — |
| Defs (`165–183`) | Geodesic/loaded cycles & `glc(G)` | `cycleVerts`, `IsCycleArc`, `cycleDist`, `IsGeodesicCycle`, `IsLoadedCycle`, `loadedCycleDist`, `IsGeodesicLoadedCycle`, `glc` | [`Basic.lean`](Papers/arxiv_2306_13282/Basic.lean) |
| Defs (`184–192`) | `idw(G)` and `odw(G)` | `SimpleGraph.outerDiameter`, `SimpleGraph.innerDiameter`, `SimpleGraph.odw`, `SimpleGraph.idw`, `SimpleGraph.odw_le_idw` | [`TreeLength.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/StructuralDecomposition/TreeLength.lean) |
| `\label{onetotwo0}`, `\label{onetotwo}` (`198–200`, `284–318`) | `odw(G) ≤ idw(G) ≤ 2 * odw(G)` | `hasInnerDiameterWidthLe_two_mul_of_hasOuterDiameterWidthLe`, `idw_le_two_mul_odw`, `odw_le_idw_and_idw_le_two_mul_odw` | [`CycleDecomposition.lean`](Papers/arxiv_2306_13282/CycleDecomposition.lean) |
| `\label{mainthm}` (`201–203`) | `odw(G) - 1 ≤ glc(G) ≤ 3 * odw(G)` | `odw_le_glc_add_one`, `odw_sub_one_le_glc`, `odw_le_glc_add_one_and_glc_le_three_mul_odw`, `odw_sub_one_le_glc_and_glc_le_three_mul_odw`, `odw_ne_top_iff_glc_ne_top` | [`MainTheorem.lean`](Papers/arxiv_2306_13282/MainTheorem.lean) |
| Defs (`210–216`) | Additive distortion `ad(G)` | `edistNatDiff`, `additiveDistortion`, `ad` | [`Metric.lean`](Papers/arxiv_2306_13282/Metric.lean) |
| `\label{kerrapp}` (`217–219`) | `(odw(G) - 1) / 2 ≤ ad(G) ≤ 6 * odw(G) + 1` (connected `G`) | `odw_le_two_mul_ad_add_one`, `odw_sub_one_le_two_mul_ad`, `odw_sub_one_le_two_mul_ad_and_ad_le_of_connected`, `odw_ne_top_iff_ad_ne_top_of_connected`, `odw_toNat_sub_one_div_two_le_ad_toNat_of_connected` | [`QuasiIsometry.lean`](Papers/arxiv_2306_13282/QuasiIsometry.lean) |
| Defs & Equiv (`225–235`) | `(L, C)`-quasi-isometry & `(1, C)` vs `ad` | `IsGraphQuasiIsometry` ([`Metric.lean`](Papers/arxiv_2306_13282/Metric.lean)); `ad_le_floor_of_isGraphQuasiIsometry_one`, `ad_le_natCast_iff_exists_isGraphQuasiIsometry_one`, `ad_le_floor_iff_exists_isGraphQuasiIsometry_one` | [`QuasiIsometry.lean`](Papers/arxiv_2306_13282/QuasiIsometry.lean) |
| `\label{kerr}` (`238–241`) | Constructive Kerr's theorem for graphs | `kerr_for_graphs` | [`QuasiIsometry.lean`](Papers/arxiv_2306_13282/QuasiIsometry.lean) |
| `\label{quasitobags0}`, `\label{quasitobags}` (`244–247`, `647–660`) | Quasi-isometry iff connected & finite `odw`; repaired bound `odw ≤ ⌊L(L + 2C + 1)⌋` | `IsGraphQuasiIsometry.connected_and_odw_le`, `IsGraphQuasiIsometry.odw_ne_top_and_toNat_le`, `quasitobags0`, `exists_isGraphQuasiIsometry_iff_connected_and_odw_ne_top` | [`QuasiIsometry.lean`](Papers/arxiv_2306_13282/QuasiIsometry.lean) |
| Defs & `\label{mccarty0}`, `\label{mccarty}` (`250–260`, `720–753`) | `(odw(G) - 3) / 6 ≤ mcw(G) ≤ odw(G)` | `SeparatesInCompl`, `HasMcCartyWidthLe`, `mcw` ([`Metric.lean`](Papers/arxiv_2306_13282/Metric.lean)); `HasOuterDiameterWidthLe.hasMcCartyWidthLe`, `mcw_le_odw`, `glc_le_six_mul_mcw_add_two`, `odw_le_six_mul_mcw_add_three`, `odw_sub_three_le_six_mul_mcw_and_mcw_le_odw`, `odw_ne_top_iff_mcw_ne_top` | [`McCartyWidth.lean`](Papers/arxiv_2306_13282/McCartyWidth.lean) |
| `\label{intercept}` (`274–280`) | Tree-decomposition path interception | `SimpleGraph.IsTreeDecomposition.exists_mem_bag_of_walk_of_mem_path` ([`TreeMedian.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/StructuralDecomposition/TreeMedian.lean)), `exists_mem_bag_of_walk_of_mem_path` | [`CycleDecomposition.lean`](Papers/arxiv_2306_13282/CycleDecomposition.lean) |
| `\label{cycledecomp}` (`322–362`) | Bag hitting cycle at loaded distance `≥ |F|/3` | `exists_mem_bag_three_mul_loadedCycleDist`, `exists_mem_bag_three_mul_cycleDist` | [`CycleDecomposition.lean`](Papers/arxiv_2306_13282/CycleDecomposition.lean) |
| `\label{mainthm1}` (`367–376`) | `glc(G) ≤ 3 * odw(G)` & geodesic cycle length | `glc_le_three_mul_odw`, `IsGeodesicCycle.length_le_three_mul_odw` | [`CycleDecomposition.lean`](Papers/arxiv_2306_13282/CycleDecomposition.lean) |
| `\label{geodesic}` (`381–407`) | Triangular grid: geodesic cycles length `3`, large `odw` | `TriangularGridVertex`, `triangularGridGraph`, `triangularGridGraphIso`, `length_eq_three_of_geodesic_triangularGridGraph`, `length_eq_three_of_geodesic_canonicalTriangularGridGraph` ([`TriangularGrid.lean`](Papers/arxiv_2306_13282/TriangularGrid.lean)); `exists_isGeodesicLoadedCycle_triangularGridGraph`, `le_glc_triangularGridGraph`, `div_three_le_odw_triangularGridGraph`, `div_three_le_odw_canonicalTriangularGridGraph`, `exists_finite_odw_ge_and_forall_isGeodesic_length_eq_three` | [`TriangularGridPerimeter.lean`](Papers/arxiv_2306_13282/TriangularGridPerimeter.lean) |
| `\label{mainthm3}` (`416–503`) | BFS tree decomposition & `2⌊odw(G)/2⌋ ≤ glc(G)` | `BFSLayerComponent`, `bfsTree`, `bfsBag`, `isTreeDecomposition_bfsBag` ([`BFSTreeDecomposition.lean`](Papers/arxiv_2306_13282/BFSTreeDecomposition.lean)); `exists_isGeodesicLoadedCycle_of_le_odw_of_connected`, `exists_isGeodesicLoadedCycle_of_le_odw`, `two_mul_div_two_le_glc_of_le_odw`, `glc_eq_top_of_odw_eq_top`, `two_mul_odw_toNat_div_two_le_glc`, `exists_isGeodesicLoadedCycle_odw_div_two` | [`MainTheorem.lean`](Papers/arxiv_2306_13282/MainTheorem.lean) |
| `\label{kerr2}` (`551–643`) | `(1, 6 * odw(G))`-quasi-isometry to a tree & `ad ≤ 6 * odw` | `exists_isGraphQuasiIsometry_one_six_mul_odw`, `ad_le_six_mul_odw` | [`TreeMetricContraction.lean`](Papers/arxiv_2306_13282/TreeMetricContraction.lean) |
| Defs & `\label{manning2}` (`663–672`) | Bottleneck constant & Manning's bottleneck criterion | `HasBottleneckConstantLe`, `bottleneckConstant` ([`Metric.lean`](Papers/arxiv_2306_13282/Metric.lean)); `IsGraphQuasiIsometry.hasBottleneckConstantLe`, `hasBottleneckConstantLe_of_isGraphQuasiIsometry`, `exists_isGraphQuasiIsometry_of_hasBottleneckConstantLe`, `manning_graph_criterion`, `exists_isGraphQuasiIsometry_iff_connected_and_bottleneckConstant_ne_top` | [`Bottleneck.lean`](Papers/arxiv_2306_13282/Bottleneck.lean) |
| `\label{bottle}` (`674–688`) | `2 * Δ(G) ≤ glc(G)` | `exists_isGeodesicLoadedCycle_of_not_hasBottleneckConstantLe`, `two_mul_add_one_le_glc_of_not_hasBottleneckConstantLe`, `two_mul_bottleneckConstant_le_glc`, `two_mul_le_glc_of_bottleneckConstant_eq`, `hasBottleneckConstantLe_div_two_of_glc_le` | [`Bottleneck.lean`](Papers/arxiv_2306_13282/Bottleneck.lean) |
| `\label{tomanning}` (`698–712`) | `odw(G) ≤ 4 * Δ + 3` & `(1, 24Δ + 18)`-quasi-isometry | `odw_le_four_mul_add_three_of_hasBottleneckConstantLe`, `odw_le_four_mul_bottleneckConstant_add_three`, `Connected.exists_isGraphQuasiIsometry_of_hasBottleneckConstantLe`, `Connected.odw_le_and_exists_isGraphQuasiIsometry_of_hasBottleneckConstantLe` | [`Bottleneck.lean`](Papers/arxiv_2306_13282/Bottleneck.lean) |
| Defs & bound (`758–765`) | `idw(G) ≤ 2 * cycleDistortion(G, T)` | `IsSpanningSubtree`, `cycleDistortion` ([`Metric.lean`](Papers/arxiv_2306_13282/Metric.lean)); `hasInnerDiameterWidthLe_two_mul_of_isSpanningSubtree`, `idw_le_two_mul_cycleDistortion` | [`SpanningTreeDistortion.lean`](Papers/arxiv_2306_13282/SpanningTreeDistortion.lean) |
| `\label{counterex}` (`263–269`, `768–798`) | Finite Farey graphs with `idw = 1` & distortion `≥ d + 2` | `FareyWingInterior`, `FareyGraphVertex`, `wingGraph`, `fareyGraph`, `fareyGraph_connected`, `fareyGraph_isChordal`, `fareyGraph_idw_eq_one`, `add_two_le_cycleDistortion_fareyGraph`, `exists_finite_connected_idw_eq_one_le_cycleDistortion` | [`SpanningTreeDistortion.lean`](Papers/arxiv_2306_13282/SpanningTreeDistortion.lean) |
| Counterexamples (`245, 417–420, 524, 648, 667–672, 698–712`) | Literal-statement counterexamples for divergences 1–3 | `infiniteCycleSumGraph`, `mainthm3_infinite_odw_counterexample`, `starArmGraph`, `cycleToStarArm`, `quasitobags_missing_factor_counterexample`, `manning_disconnected_counterexample` | [`Counterexamples.lean`](Papers/arxiv_2306_13282/Counterexamples.lean) |

## Formalization Notes

Three minor source-statement divergences in `main.tex` (`arXiv:2306.13282v3`) are backed by explicit counterexamples under standard Lean axioms in [`Counterexamples.lean`](Papers/arxiv_2306_13282/Counterexamples.lean) alongside sharp repaired theorems throughout the main modules:

1. **Infinite `odw(G)` guard in constructive `\label{mainthm3}` (`main.tex:416–420`)**:
   - The scalar inequality $\mathrm{glc}(G) \ge 2 \lfloor \mathrm{odw}(G) / 2 \rfloor$ holds in $\mathbb{N}_\infty$ for all graphs (`two_mul_div_two_le_glc_of_le_odw`, `glc_eq_top_of_odw_eq_top`). However, a simple graph with cycles and $\mathrm{odw}(G) = \top$ cannot contain a finite simple cycle with finite paths of length $\lfloor \mathrm{odw}(G) / 2 \rfloor = \infty$ (and when $G$ is non-acyclic with $\mathrm{odw}(G) = 1$, $\lfloor \mathrm{odw}(G)/2 \rfloor = 0$ yields length-$0$ walks rather than non-nil `IsCycleArc` paths).
   - **Witness**: `Papers.arxiv_2306_13282.mainthm3_infinite_odw_counterexample` on $G = \bigsqcup_{n \ge 0} C_{n+3}$ (`infiniteCycleSumGraph`), proving `¬ infiniteCycleSumGraph.IsAcyclic`, `infiniteCycleSumGraph.odw = ⊤`, `glc infiniteCycleSumGraph = ⊤`, and that every simple cycle `C` and every arc `P` of `C` satisfies `(C.length : ℕ∞) < infiniteCycleSumGraph.odw` and `(P.length : ℕ∞) < infiniteCycleSumGraph.odw`.
   - **Sharp repair**: [`MainTheorem.lean`](Papers/arxiv_2306_13282/MainTheorem.lean) proves `exists_isGeodesicLoadedCycle_of_le_odw` unconditionally for every finite $d \ge 2$ with `(d : ℕ∞) ≤ G.odw`, and `exists_isGeodesicLoadedCycle_odw_div_two` under `hfin : G.odw ≠ ⊤`.

2. **Missing factor of $L$ on $C$ in `\label{quasitobags}` and `\label{quasitobags0}` (`main.tex:245, 524, 648, 660`)**:
   - The source writes $\mathrm{odw}(G) \le L(L + C + 1) + C$. In `main.tex:660`, solving $\frac{1}{L} d_G(u,v) - C \le L + C + 1$ for $d_G(u,v)$ multiplies $C$ by $L$, giving $L(L + 2C + 1)$.
   - **Witness**: `Papers.arxiv_2306_13282.quasitobags_missing_factor_counterexample` constructs a $(5, 21)$-quasi-isometry `cycleToStarArm` from `cycleGraph 471` onto the subdivided $5$-star tree `starArmGraph 5 13`, while `⌊5 * (5 + 21 + 1) + 21⌋ = 156 < 157 ≤ (cycleGraph 471).odw`.
   - **Sharp repair**: [`QuasiIsometry.lean`](Papers/arxiv_2306_13282/QuasiIsometry.lean) (`IsGraphQuasiIsometry.connected_and_odw_le`, `quasitobags0`, `kerr_for_graphs`) and [`Bottleneck.lean`](Papers/arxiv_2306_13282/Bottleneck.lean) (`IsGraphQuasiIsometry.hasBottleneckConstantLe`) prove the sharp bound `⌊L * (L + 2 * C + 1)⌋`.

3. **Missing `G.Connected` hypothesis in `\label{manning2}` and `\label{tomanning}` (`main.tex:667–672, 698–712`)**:
   - Any $(L, C)$-quasi-isometry from $G$ to a tree forces $G$ to be connected (`IsGraphQuasiIsometry.connected_of_isTree`), whereas disconnected graphs can have bottleneck constant $0$ and finite $\mathrm{odw}$.
   - **Witness**: `Papers.arxiv_2306_13282.manning_disconnected_counterexample` on `pathGraph 2 ⊕g pathGraph 2` (and `bottleneck_witness_bot_fin_two` in [`Bottleneck.lean`](Papers/arxiv_2306_13282/Bottleneck.lean) on `⊥ : SimpleGraph (Fin 2)`), showing `bottleneckConstant = 0` and finite `odw`, yet disconnected with no quasi-isometry to any tree.
   - **Sharp repair**: [`Bottleneck.lean`](Papers/arxiv_2306_13282/Bottleneck.lean) proves `odw_le_four_mul_bottleneckConstant_add_three` unconditionally for all graphs, and proves all quasi-isometry conclusions (`Connected.odw_le_and_exists_isGraphQuasiIsometry_of_hasBottleneckConstantLe`, `exists_isGraphQuasiIsometry_of_hasBottleneckConstantLe`, `manning_graph_criterion`) with the minimal `G.Connected` hypothesis.

4. **Additional proof-level details handled in Lean**:
   - In `\label{mainthm3}` (`main.tex:456–498`), Claim (2) yields $d_G(u,v) \ge d - 1$ inside one BFS class, whereas line `496` uses $d_G(u,v) \ge 2k$. [`BFSTreeDecomposition.lean`](Papers/arxiv_2306_13282/BFSTreeDecomposition.lean) and [`MainTheorem.lean`](Papers/arxiv_2306_13282/MainTheorem.lean) close this off-by-one gap directly via refined bags `bfsBag` (`A ∪ {u ∈ parent A | ∃ w ∈ A, H.Adj u w}`).
   - In `\label{cycledecomp}` (`main.tex:326–362`), only `|F| ≥ 2` is needed (`exists_mem_bag_three_mul_loadedCycleDist`), Claim (1) is restricted to bags with `(cycleVerts C ∩ X t).Nontrivial`, and maximizing `P.length` avoids assuming uniqueness of $P_t$.
   - In `\label{mccarty}` (`main.tex:750`), the source has the minor typo `"$P_u, P_v, P_u$"` for `"$P_u, P_v, P_w$"`, corrected in [`McCartyWidth.lean`](Papers/arxiv_2306_13282/McCartyWidth.lean).
   - For non-integer `C : ℝ`, `(1, C)`-quasi-isometry to a tree is equivalent (for connected `G`) to `ad G ≤ ⌊C⌋` (`ad_le_floor_iff_exists_isGraphQuasiIsometry_one`, using `T.subtreeHull (Set.range φ)` and `Small.{u}` reindexing).
   - In `\label{kerrapp}` and `\label{kerr2}` (`main.tex:217–219, 558–560`), `G.odw - 1 ≤ 2 * ad G` holds unconditionally (`odw_sub_one_le_two_mul_ad`, since disconnected graphs have `ad G = ⊤`), while `ad G ≤ 6 * G.odw` requires `G.Connected`, which in turn yields `Nonempty V` so nonempty-bag pruning (`IsTreeDecomposition.exists_nonempty_bags` in [`TreeMedian.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/StructuralDecomposition/TreeMedian.lean)) applies directly in [`TreeMetricContraction.lean`](Papers/arxiv_2306_13282/TreeMetricContraction.lean).

## Files

| File | Lines | Scope |
| :--- | :---: | :--- |
| [`PaperLib/Combinatorics/StructuralDecomposition/TreeMedian.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/StructuralDecomposition/TreeMedian.lean) | 427 | `Small` reindexing, nonempty bags, `IsTree.median` |
| [`PaperLib/Combinatorics/StructuralDecomposition/TreeLength.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/StructuralDecomposition/TreeLength.lean) | 1283 | `odw`, `idw`, component/sum laws, chordal graphs, `C₄`/`C₆` witnesses |
| [`Papers/arxiv_2306_13282/`](Papers/arxiv_2306_13282/) | 164 | Top-level paper umbrella |
| [`Basic.lean`](Papers/arxiv_2306_13282/Basic.lean) | 1059 | Cycle arcs, geodesic cycles, loaded cycles, `glc` |
| [`Metric.lean`](Papers/arxiv_2306_13282/Metric.lean) | 1095 | `ad`, `IsGraphQuasiIsometry`, `bottleneckConstant`, `mcw`, `cycleDistortion` |
| [`BFSTreeDecomposition.lean`](Papers/arxiv_2306_13282/BFSTreeDecomposition.lean) | 515 | `BFSLayerComponent`, `bfsTree`, refined `bfsBag` |
| [`CycleDecomposition.lean`](Papers/arxiv_2306_13282/CycleDecomposition.lean) | 1038 | `\label{intercept}`, `\label{mainthm1}` |
| [`TriangularGrid.lean`](Papers/arxiv_2306_13282/TriangularGrid.lean) | 1107 | `triangularGridGraph n` metric, `triangularGridGraphIso`, geodesic-cycle length `3` |
| [`TriangularGridPerimeter.lean`](Papers/arxiv_2306_13282/TriangularGridPerimeter.lean) | 611 | Triangular grid perimeter loaded cycle and `n / 3 ≤ odw` |
| [`MainTheorem.lean`](Papers/arxiv_2306_13282/MainTheorem.lean) | 1294 | `\label{mainthm3}`, `\label{mainthm}` |
| [`TreeMetricContraction.lean`](Papers/arxiv_2306_13282/TreeMetricContraction.lean) | 817 | `\label{kerr2}` (quotient-free contraction/subdivision) |
| [`QuasiIsometry.lean`](Papers/arxiv_2306_13282/QuasiIsometry.lean) | 787 | `\label{quasitobags}`, `\label{kerr}` |
| [`Bottleneck.lean`](Papers/arxiv_2306_13282/Bottleneck.lean) | 959 | `\label{bottle}`, `\label{manning2}` |
| [`McCartyWidth.lean`](Papers/arxiv_2306_13282/McCartyWidth.lean) | 659 | `\label{mccarty0}`, `\label{mccarty}` |
| [`SpanningTreeDistortion.lean`](Papers/arxiv_2306_13282/SpanningTreeDistortion.lean) | 1450 | `idw ≤ 2 * cycleDistortion`, `\label{counterex}` (`fareyGraph`) |
| [`Counterexamples.lean`](Papers/arxiv_2306_13282/Counterexamples.lean) | 766 | Counterexamples for source-statement divergences 1–3 |
