# Disjointness Graphs of Segments in $\mathbb{R}^2$ Are Almost All Hamiltonian

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the paper:

> **J. Leaños, Christophe Ndjatchi, and L. M. Ríos-Castro**, *Disjointness graphs of segments in $\mathbb{R}^2$ are almost all hamiltonian*, `arXiv:2303.16700v2` (2023).

## Source & Attribution

- **Title**: *Disjointness graphs of segments in $\mathbb{R}^2$ are almost all hamiltonian*
- **Authors**: J. Leaños, Christophe Ndjatchi, and L. M. Ríos-Castro
- **Source**: https://arxiv.org/abs/2303.16700 (`arXiv:2303.16700v2`, submitted 29 March 2023)
- **Copyright**: Copyright © 2023 J. Leaños, Christophe Ndjatchi, and L. M. Ríos-Castro, retained under the Creative Commons Attribution 4.0 International license.
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Pursuant to Section 5 of `CC BY 4.0`, the original work is provided "as-is" and "as-available", without representations or warranties of any kind.
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2303_16700/`, the umbrella module `Papers/arxiv_2303_16700/`, and the accompanying `README.md` (`## Formalization Notes`) are an AI-generated formalization adapted from the `arXiv:2303.16700v2` preprint. No endorsement by, or affiliation with, the original authors is implied.

## Mathematical Scope & Verification Status

All definitions, propositions, observations, lemmas, theorems, and corollaries in the compiled source of `arXiv:2303.16700v2` are formalized strictly inside `namespace Papers.arxiv_2303_16700` and verified under standard Lean axioms (`propext`, `Classical.choice`, and `Quot.sound`), with zero `sorry`s, zero megatheorem axioms, and zero conditional or open-conjecture hypotheses:

1. **Geometric carriers and spanning cycles**:
   Planar point sets $P \subset \mathbb{R}^2$ are modeled directly as `Finset (EuclideanSpace ℝ (Fin 2))` satisfying `IsInGeneralPosition P`, defined directly via `EuclideanSpace.InAffineGeneralPosition` (equivalent to no three points collinear). Closed straight-line segments with endpoints in $P$ form the subtype `SegmentOf P` of genuine Euclidean segments `segment ℝ x y`, and two segments are adjacent in `segmentDisjointnessGraph P` ($D(P)$) if and only if they are disjoint as subsets of $\mathbb{R}^2$. Because the paper defines a cycle to have length at least $3$ (excluding $1$-vertex graphs, whereas Mathlib's `SimpleGraph.IsHamiltonian` treats $1$-vertex graphs as vacuously Hamiltonian), we provide `HasSpanningCycle` alongside equivalences and corollaries for `SimpleGraph.IsHamiltonian` whenever $|P| \geq 3$.
2. **Main characterization and the $8$ non-Hamiltonian order types (`Theorem 1` & `Corollary 2`)**:
   - `hasSpanningCycle_segmentDisjointnessGraph_iff`: for any finite set $P \subset \mathbb{R}^2$ of $n \geq 2$ points in general position, $D(P)$ admits a spanning cycle if and only if $n \geq 6$ and $P \not\sim C_6$ (`¬ SameOrderType P convexHexagon`, with companion theorems for `SameOrientedOrderType` and `IsInConvexPosition`).
   - `natCard_nonHamiltonianPlanarOrderTypes` and `nonHamiltonianOrderTypeEquiv`: up to order-type equivalence (both unoriented and oriented), there are $8$ planar order types on $n \geq 2$ general-position points whose segment disjointness graph is not Hamiltonian ($1$ for $n = 2$, $1$ for $n = 3$, $2$ for $n = 4$, $3$ for $n = 5$, and $C_6$ for $n = 6$).
3. **Large point sets $n \geq 9$ (`Section 2.1`)**:
   We prove from scratch in Lean both cited external results used in Section 2.1:
   - Kupitz's thrackle bound (`maxThrackleCard_eq_sub_one_or_eq`, `Proposition 4`), yielding $\alpha(D(P)) \in \{n - 1, n\}$ (`Corollary 6`);
   - the Leaños–Ndjatchi–Ríos-Castro vertex-connectivity lower bound $\kappa(D(P)) \geq \binom{\lfloor (n-2)/2 \rfloor}{2} + \binom{\lceil (n-2)/2 \rceil}{2}$ (`connectivityLowerBound_le_vertexConnectivity`, `Theorem 7`);
   - the Chvátal–Erdős cycle theorem (`SimpleGraph.isHamiltonian_of_indepNum_le_vertexConnectivity` in `PaperLib/Combinatorics/SimpleGraph/Toughness/ChvatalErdos.lean` and `hasSpanningCycle_of_indepNum_le_vertexConnectivity`, `Theorem 8`), establishing Hamiltonicity for all $n \geq 9$ (`Lemma 9`).
4. **Negative cases (`Section 2.2`) and universal $n \in \{6, 7, 8\}$ certificates (`Section 2.3`)**:
   - `NonHamiltonianCases.lean` proves `Lemma 10` for all $n \in \{2, 3, 4, 5\}$ and convex $n = 6$ ($C_6$).
   - Where Section 2.3 of `arXiv:2303.16700v2` verifies `Lemma 11` by running Mathematica on the $3{,}465$ integer-coordinate order-type representatives in Aichholzer's database for $n \in \{6, 7, 8\} \setminus \{C_6\}$, `RadialSort.lean`, `ConvexOrderType.lean`, `SignTreeEval.lean`, `SignTreeSoundness.lean`, `SmallSixSeven.lean`, `SmallEightOuterA1.lean`, `SmallEightPartA.lean`, and `SmallEight.lean` prove `Lemma 11` directly over *all* general-position planar point sets $P \subset \mathbb{R}^2$ with $|P| \in \{6, 7, 8\}$ and $P \not\sim C_6$, using counterclockwise radial sorting around the bottom-leftmost vertex, radial reflection symmetry, explicit spanning-cycle certificates, and $5$-point Grassmann–Plücker realizability refutations. Consequently, external enumeration tables for $\#\mathrm{ot}(6) = 16$, $\#\mathrm{ot}(7) = 135$, and $\#\mathrm{ot}(8) = 3{,}315$ are not needed to establish either `Theorem 1` or `Corollary 2` (for which $\#\mathrm{ot}(2) = 1$, $\#\mathrm{ot}(3) = 1$, $\#\mathrm{ot}(4) = 2$, $\#\mathrm{ot}(5) = 3$, and uniqueness of $C_6$ are proved in `OrderTypeQuotients.lean`, `SmallCardFour.lean`, `SmallCardFive.lean`, and `ConvexOrderType.lean`).
5. **Counterexample to Plotnikov's Hamiltonicity criterion (`Section 3`)**:
   `PlotnikovCriterion.lean` and `PlotnikovCounterexample.lean` formalize $\mathbf{P}(X)$, Plotnikov separators, vertex cuts, Plotnikov's claimed criterion (`Statement 12`), the faithful $9$-vertex, $15$-edge $2$-connected non-Hamiltonian graph $H$ from Figure 2 (`plotnikovGraph`) refuting it (`Theorem 13`), and the explicit $9$-bag realization of $H$ as a canonical `SimpleGraph.IsMinor`, `SimpleGraph.IsStepMinor`, and spanning `deleteEdges`/`quotientGraph` contraction minor of $D(C_6)$.

## Formalization Notes

Three boundary-case statement notes were observed while formalizing `Hamiltonicity.tex` (`arXiv:2303.16700v2`). None affects Theorem 1, Corollary 2, or Theorem 13. All paper declarations cited below live inside `namespace Papers.arxiv_2303_16700`.

1. **Singleton disjointness graph at $n = 2$ in Proposition 3 (`\label{p:ge5}`, `Hamiltonicity.tex:314–316`, `arXiv:2303.16700v2`)**:
   Under the Section 2 standing hypothesis $n = |P| \geq 2$, Proposition 3 states that "$D(P)$ is connected if and only if $n \geq 5$" (also invoked at `Hamiltonicity.tex:382` for $n \in \{2, 3, 4\}$). When $n = 2$, $D(P)$ has $\binom{2}{2} = 1$ vertex ($K_1$) and is connected under the standard graph-theoretic definition (`twoPointSet`, `isInGeneralPosition_twoPointSet`, `card_twoPointSet`, `connected_segmentDisjointnessGraph_twoPointSet`, `not_five_le_card_twoPointSet` in `ConnectivityAndLargeN.lean`). We prove both the full $n \geq 2$ characterization `connected_segmentDisjointnessGraph_iff` ($D(P)$ connected $\iff n = 2 \lor n \geq 5$) and the $n \geq 3$ form `connected_segmentDisjointnessGraph_iff_of_three_le` ($D(P)$ connected $\iff n \geq 5$). Non-Hamiltonicity at $n = 2$ holds directly because a $1$-vertex graph has no spanning cycle of length $\geq 3$.
2. **Order guard $|V(G)| \geq 3$ in Theorem 8 (`\label{t:upbounindep}`, `Hamiltonicity.tex:352–354`, `arXiv:2303.16700v2`)**:
   Theorem 8 quotes Chvátal–Erdős (1972) as "If $\alpha(G) \leq \kappa(G)$ for a graph $G$, then $G$ is hamiltonian", omitting the standard order hypothesis $|V(G)| \geq 3$. The $2$-vertex complete graph $K_2$ satisfies $\alpha(K_2) = 1 \leq 1 = \kappa(K_2)$ yet admits no spanning cycle (`not_hasSpanningCycle_top_fin_two` in `ConnectivityAndLargeN.lean`). Both `SimpleGraph.isHamiltonian_of_indepNum_le_vertexConnectivity` (`PaperLib/Combinatorics/SimpleGraph/Toughness/ChvatalErdos.lean`) and `hasSpanningCycle_of_indepNum_le_vertexConnectivity` (`ConnectivityAndLargeN.lean`) explicitly assume `3 ≤ Fintype.card V`, which holds automatically in Lemma 9 where $n \geq 9$ gives $|V(D(P))| = \binom{n}{2} \geq 36$.
3. **Singleton independent sets ($|X| = 1$) in Section 3 (`\label{s:plotnikov}` and `\label{th:wrong}`, `Hamiltonicity.tex:465–472`, `arXiv:2303.16700v2`)**:
   Lines 465–467 introduce separators for any nonempty independent set $X \neq \emptyset$ and remark that every separator of $X$ is a vertex cut of $H$, while Statement 12 (`\label{th:wrong}`, reproduced from Plotnikov, 1998) quantifies over all independent sets $X \subset V(H)$. For $|X| = 1$ (e.g., $X = \{0\}$ in the connected Hamiltonian $3$-cycle $C_3$), $\mathbf{P}(X) \setminus X = \emptyset$ so $U = \emptyset$ is the unique separator: $C_3 \setminus U = C_3$ remains connected and $\min_U |U| = 0 < 1 = |X|$ (`hasSpanningCycle_cycleGraph_three`, `not_card_le_plotnikovSeparator_cycleGraph_three_singleton` in `PlotnikovCriterion.lean`). Restricting to $2 \leq |X|$ in `isVertexCut_of_isPlotnikovSeparator`, `SatisfiesPlotnikovBound`, and `PlotnikovCriterion` matches the intended nontrivial domain of the proof of Theorem 13 (`Hamiltonicity.tex:481–482`), and `plotnikovGraph_counterexample` / `not_plotnikovCriterion_fin_nine` (`PlotnikovCounterexample.lean`) refute Plotnikov's sufficiency direction on all independent sets with $2 \leq |X|$.

## Module Guide

All paper declarations live inside `namespace Papers.arxiv_2303_16700`.

| Paper section | Module | Summary of formalized content |
| :--- | :--- | :--- |
| Section 1 (core geometry) | `Papers/arxiv_2303_16700/Defs.lean` | `HasSpanningCycle`, `orientDet`, `tripleOrientation`, `IsInGeneralPosition` (bridged to `EuclideanSpace.InAffineGeneralPosition`), `convexHullBoundary`, `boundaryPoints`, `IsInConvexPosition`, Grassmann–Plücker identity |
| Section 1 ($D(P)$ and crossings) | `Papers/arxiv_2303_16700/SegmentGraphs.lean` | `pointSegments`, `SegmentOf`, `segmentDisjointnessGraph`, `SegmentsCrossProperly`, orientation-sign crossing characterization, four-point crossing exclusion |
| Section 1 (order types & $C_6$) | `Papers/arxiv_2303_16700/OrderTypes.lean` | `SameOrientedOrderType`, `SameOrderType`, induced graph isomorphism $D(P) \cong D(Q)$, canonical convex hexagon `convexHexagon` ($C_6$), `PlanarSignTree` AST |
| Section 1 (radial sort) | `Papers/arxiv_2303_16700/RadialSort.lean` | Bottom-leftmost pivot `bottomLeftPoint`, strict radial order `radialLt`, counterclockwise radial bijection `radialOrderEquiv` |
| Section 1 (convex order types) | `Papers/arxiv_2303_16700/ConvexOrderType.lean` | Consecutive-turn characterization of `IsInConvexPosition`, uniqueness of convex order types, `sameOrderType_convexHexagon_iff` |
| Section 1 (order-type quotients) | `Papers/arxiv_2303_16700/OrderTypeQuotients.lean` | `PlanarOrderType`, `PlanarOrderTypeCard`, universal finiteness via chirotope injection, `numOrderTypes`, `numOrientedOrderTypes` |
| Section 1 (`#ot(2..4)`) | `Papers/arxiv_2303_16700/SmallCardFour.lean` | Integer-coordinate chirotope helpers, exact classifications `#ot(2) = 1`, `#ot(3) = 1`, `#ot(4) = 2` |
| Section 1 (`#ot(5)` & coincidence) | `Papers/arxiv_2303_16700/SmallCardFive.lean` | Exact classification `#ot(5) = 3`, coincidence of oriented and unoriented order types for $n \leq 5$, total count $7$ for $2 \leq n \leq 5$ |
| Section 2.1 (thrackles & degree) | `Papers/arxiv_2303_16700/Thrackles.lean` | `IsSegmentThrackle`, `maxThrackleCard`, $\alpha(D(P)) \in \{n - 1, n\}$, `connectivityLowerBound`, minimum-degree bound |
| Section 2.1 (grid inequality) | `Papers/arxiv_2303_16700/GridInequality.lean` | Segment bipartition lemma `exists_bipartition_of_not_isIndepSet`, grid-corner crossing inequality `card_compl_union_ge_of_isGridPart` |
| Section 2 & 2.1 (connectivity & $n \geq 9$) | `Papers/arxiv_2303_16700/ConnectivityAndLargeN.lean` (with `PaperLib/Combinatorics/SimpleGraph/Toughness/ChvatalErdos.lean`) | Vertex-connectivity lower bound `connectivityLowerBound_le_vertexConnectivity`, connectedness characterization (`twoPointSet` witness), Chvátal–Erdős bridge, Hamiltonicity for $n \geq 9$ |
| Section 2.2 (cycle obstructions) | `Papers/arxiv_2303_16700/CycleSubgraphObstructions.lean` | Spanning-cycle $2$-regular subgraph reduction and $5$-/$8$-cycle component obstruction lemmas |
| Section 2.2 (Lem 10) | `Papers/arxiv_2303_16700/NonHamiltonianCases.lean` | Non-existence of spanning cycles in $D(P)$ for $n \leq 4$, $n = 5$ (via $4$-point convex crossing diagonals), and convex $n = 6$ ($C_6$) |
| Section 2.3 (evaluator) | `Papers/arxiv_2303_16700/SignTreeEval.lean` | Radial reflection `radialReflect` and pure `List`-based `evalPlanarSignTree` evaluator |
| Section 2.3 (soundness) | `Papers/arxiv_2303_16700/SignTreeSoundness.lean` | Universal soundness `hasSpanningCycle_of_evalPlanarSignTree` over positive and reflected radial orientations |
| Section 2.3 (Lem 11 for $n \in \{6, 7\}$) | `Papers/arxiv_2303_16700/SmallSixSeven.lean` | Spanning cycles and Hamiltonicity of $D(P)$ for all general-position $P$ with $|P| = 6$ ($P \not\sim C_6$) and $|P| = 7$ |
| Section 2.3 (Lem 11 for $n = 8$) | `Papers/arxiv_2303_16700/SmallEightOuterA1.lean`, `Papers/arxiv_2303_16700/SmallEightPartA.lean`, `Papers/arxiv_2303_16700/SmallEight.lean` | Spanning cycles and Hamiltonicity of $D(P)$ for all general-position $P$ with $|P| = 8$ (outer-turn, inner-turn, and convex $8$-gon regimes) |
| Section 1 & 2.3 (Lem 11, Thm 1, Cor 2) | `Papers/arxiv_2303_16700/MainTheorem.lean` | Combined `Lemma 11`, `Theorem 1` (`hasSpanningCycle_segmentDisjointnessGraph_iff`), `Corollary 2` (`natCard_nonHamiltonianPlanarOrderTypes = 8`, `nonHamiltonianOrderTypeEquiv`), non-convex $6$-point positive witness `interiorHexagon` |
| Section 3 (Stat 12 & cuts) | `Papers/arxiv_2303_16700/PlotnikovCriterion.lean` | `pathEndpointsVertexSet`, `IsPlotnikovSeparator`, `SatisfiesPlotnikovBound`, `PlotnikovCriterion`, $C_3$ singleton boundary witness, sufficiency criterion |
| Section 3 (Thm 13 & $D(C_6)$ minor) | `Papers/arxiv_2303_16700/PlotnikovCounterexample.lean` (with `GraphMinor` & `Contraction`) | Faithful $9$-vertex, $15$-edge Figure 2 counterexample `plotnikovGraph`, `not_plotnikovCriterion_fin_nine`, $9$-bag `IsMinorModel`/`IsMinor`/`IsStepMinor` and spanning `deleteEdges`/`quotientGraph` minor of $D(C_6)$ |
| Umbrella export | `Papers/arxiv_2303_16700/` | Re-exports all modules of the formalization |
