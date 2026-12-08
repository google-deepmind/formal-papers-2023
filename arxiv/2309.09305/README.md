# Connectivity of Random Geometric Hypergraphs (`arXiv:2309.09305v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Connectivity of Random Geometric Hypergraphs** by Henry-Louis de Kergorlay and Desmond John Higham (`arXiv:2309.09305v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) — zero `sorry`s, zero custom axioms, and zero external axiom pillars.

## Formalization Notes

All source references below are to the compiled LaTeX source `RandomGeomHypergraph.tex` (`arXiv:2309.09305v1`, prior to `\end{document}` at line 516). All counterexamples are formally proved on genuine Euclidean domains and Poisson point-process laws in [`Errata.lean`](Papers/arxiv_2309_09305/Errata.lean), and the sharp amended results are proved in [`LipschitzCubeCover.lean`](Papers/arxiv_2309_09305/LipschitzCubeCover.lean), [`CoverageLemmas.lean`](Papers/arxiv_2309_09305/CoverageLemmas.lean), and [`ConnectivityTheorem.lean`](Papers/arxiv_2309_09305/ConnectivityTheorem.lean).

### 1. Empty Boundary-Adjacent Cells $Q_{i,n}$ Inside $D$

- **Source location**: `RandomGeomHypergraph.tex` (`arXiv:2309.09305v1`), Section 3, lines 372–375, line 387, Lemma 3.1 (lines 388–402), and Lemma 3.2 (lines 429–442).
- **Note**:
  For $S_n := \{i \mid C_{i,n} \subset D\}$, the paper defines
  $$Q_{i,n} := \bigcup_{j \in \mathcal{I}(i,n)} (C_{j,n} \cap D), \qquad \mathcal{I}(i,n) := \{j \notin S_n \mid C_{j,n}\text{ is adjacent to } C_{i,n}\}.$$
  Because $\mathcal{I}(i,n)$ excludes both the center cube $i \in S_n$ and all adjacent interior cubes $j \in S_n$, whenever an interior cube $C_{i,n}$ is surrounded entirely by other interior cubes in $S_n$, we have $\mathcal{I}(i,n) = \emptyset$ and hence $Q_{i,n} = \emptyset$. This refutes $\nu(Q_{i,n}) \ge \nu(C_{i,n})$ (line 387) as well as both Lemma 3.1 and Lemma 3.2 as literally stated, since the all-cell hitting probability $\mathbb{P}(\forall i \in S_n,\; \mathcal{P}_m \cap Q_{i,n} \neq \emptyset)$ becomes $0$ once $h_n := \gamma r_n$ is small enough that $S_n$ contains at least one strictly interior cube.
- **Formal counterexample (`Errata.lean`)**:
  On the open unit disk $D = B(0, 1) \subset \mathbb{R}^2$ (`isBoundedLipschitzDomain_ball`, `isConnected_ball`) with uniform probability density `MeasureTheory.ballUniformDensity` ($\equiv \mathrm{vol}(B(0, 1))^{-1}$):
  - `MeasureTheory.zero_mem_interiorCubeFinset_unitBall` and `MeasureTheory.paperCell_unitBall_zero_eq_empty` prove that for every $0 < h \le 1/3$, index $0 \in S_n$ while `paperCell D h 0 = ∅`.
  - `MeasureTheory.densityMeasure_paperCell_lt_gridCube_unitBall_zero` proves $\nu(Q_{0,n}) = 0 < \nu(C_{0,n})$.
  - `ProbabilityTheory.erratum1_poisson_coverage_prob_eventually_zero`, `erratum1_eventual_coverage_eq_empty`, and `erratum1_explicit_sequence_counterexample` construct an explicit scaling sequence $r_n = ((\log^2 n + 1)/n)^{1/2}$ satisfying all hypotheses of Lemma 3.1 and Lemma 3.2 (both (3) and (4)) for which the `paperCell` hitting probability is eventually $0$ and the eventual coverage event is $\emptyset$.
- **Formalized statement**:
  Replaced `paperCell` with closed balls `MeasureTheory.repCell` ($D \cap \overline{B}(c_i, (2M + 3)\sqrt{d}\,h)$) centered at interior cube centers $c_i$, which contain $C_{i,n}$ (`MeasureTheory.gridCube_subset_repCell`) and yield the amended Lemmas 3.1–3.2 in [`CoverageLemmas.lean`](Papers/arxiv_2309_09305/CoverageLemmas.lean).

### 2. Boundary Coverage Gaps and Disconnected Interior-Cube Grid Graphs

- **Source location**: `RandomGeomHypergraph.tex` (`arXiv:2309.09305v1`), Section 3, line 423 (ball-covering inclusion) and line 473 (proof of Theorem 3.3).
- **Statement discrepancies**:
  1. **Line 423 (boundary tips omitted even with $C_{i,n}$ restored)**:
     Even if `paperCell` is augmented with its center cube $C_{i,n}$ (`MeasureTheory.paperCellWithCenter`), a bounded connected Lipschitz domain with a sharp apex can prevent interior cubes $C_{i,n} \subset D$ from approaching boundary corners within one grid step (or within the $3\times 3$ cell diameter radius $r_n$). Thus $\bigcup_{i \in S_n} Q'_{i,n}$ can fail to cover $D$, and hitting every $Q'_{i,n}$ ($i \in S_n$) need not yield an $r_n$-ball cover of $D$.
  2. **Line 473 (grid-adjacency disconnectedness of $S_n$)**:
     The proof of Theorem 3.3 asserts that for any $x, y \in \mathcal{P}_{n_1}$ one can find a path of grid-adjacent cubes in $S_n$. However, for a connected bounded Lipschitz domain $D$ containing narrow oblique strips, the grid-adjacency graph `SimpleGraph.gridAdjGraph` on $S_n$ can remain disconnected for arbitrarily small grid widths $h \to 0$ (even when $S_n$ has multiple interior cubes).
- **Formal counterexamples (`Errata.lean`)**:
  - **Line 423 (`MeasureTheory.wedgeDomain`)**: `MeasureTheory.isBoundedLipschitzDomain_wedgeDomain` and `isConnected_wedgeDomain` (via the general convex Lipschitz regularity theorem `MeasureTheory.isBoundedLipschitzDomain_of_convex`) verify that `wedgeDomain s = {(x, y) ∈ ℝ² | s |x| < y ∧ y < 1}` is a connected bounded Lipschitz domain for $s > 0$. `MeasureTheory.erratum2a_wedge4_uncovered` shows $(0, h/2) \in \mathrm{wedgeDomain}\;4$ lies outside $\bigcup_{i \in S_n} \mathrm{paperCellWithCenter}$ for every $0 < h < 1$, and `MeasureTheory.erratum2a_wedge10_ball_cover_counterexample` shows at $h = r/5$ on $\mathrm{wedgeDomain}\;10$ that all cells have diameter $< r$ and are hit by $P \subset \mathrm{wedgeDomain}\;10$, yet $(0, r/10) \notin \bigcup_{x \in P} B(x, r)$.
  - **Line 473 (`MeasureTheory.obliqueTriangle`)**: `MeasureTheory.isBoundedLipschitzDomain_obliqueTriangle` and `isConnected_obliqueTriangle` verify that
    $$T = \{(x, y) \in \mathbb{R}^2 : |x - \tfrac{1}{2} - 2y| < \tfrac{1}{100}(2(x - \tfrac{1}{2}) + y) \land 0 < 2(x - \tfrac{1}{2}) + y < 100\}$$
    is a connected bounded Lipschitz domain. `MeasureTheory.not_connected_gridAdjGraph_obliqueTriangle` and `exists_not_connected_gridAdjGraph_obliqueTriangle` prove that for every $k \ge 5$ and $h = (2k + 1)^{-1}$, the interior cube `![83 + k, 41]` lies in $S_n$ with zero grid-adjacent neighbors in $S_n$, while `![183 + k, 91]` also lies in $S_n$, rendering `SimpleGraph.gridAdjGraph` on $S_n$ disconnected for arbitrarily small $h > 0$.
- **Formalized statement**:
  [`LipschitzCubeCover.lean`](Papers/arxiv_2309_09305/LipschitzCubeCover.lean) uses the interior ball-lifting corkscrew lemma (`MeasureTheory.exists_ball_subset_of_hasLipschitzBoundary`) to prove that `MeasureTheory.repCell` with radius $(2M + 3)\sqrt{d}\,h$ covers all of $D$, has diameter $< r$, and forms a connected cell-overlap graph `MeasureTheory.cellOverlapGraph` (`MeasureTheory.exists_repCell_cover_of_hasLipschitzBoundary`). Alternating paths along `cellOverlapGraph` then prove `SimpleGraph.connected_bipartite_of_cell_cover` and Theorem 3.3 in [`ConnectivityTheorem.lean`](Papers/arxiv_2309_09305/ConnectivityTheorem.lean).

## Source & Attribution

- **Title**: *Connectivity of Random Geometric Hypergraphs*
- **Authors**: Henry-Louis de Kergorlay and Desmond John Higham (attribution also noting `Desmond J. Higham` per the source archive license record)
- **Copyright**: Copyright © 2023 Henry-Louis de Kergorlay and Desmond John Higham (retained under CC BY 4.0; no explicit copyright banner is printed in `RandomGeomHypergraph.tex`)
- **Source**: <https://arxiv.org/abs/2309.09305> (`arXiv:2309.09305v1`, `math.PR`, 2023-09-17; compiled source `RandomGeomHypergraph.tex`)
- **Source Paper License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source work and this formalization are provided as-is without warranties, as specified in Section 5 of the [CC BY 4.0 legalcode](https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2309_09305/`, `Papers/arxiv-2309.09305/*.lean`) and accompanying documentation (`README.md`) are an AI-generated adaptation translated and formalized from `arXiv:2309.09305v1`. Repaired covering cells (`repCell`) and explicit domain/density regularity hypotheses are used in place of the literal boundary-cell and grid-adjacency constructions noted in `## Formalization Notes`. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Overview

This formalization covers all formalizable mathematical definitions, lemmas, and theorems in Sections 2 and 3 of `RandomGeomHypergraph.tex` (compiled text up to `\end{document}`):

- **Section 2**:
  - Formalizes the bipartite-graph/hypergraph equivalence (`SimpleGraph.bipartiteGraph`, `Hypergraph.ofBipartiteRel`, `MultiHypergraph.ofBipartiteRel`) and proves exact equivalence of connectivity under the non-empty hyperedge condition (`SimpleGraph.connected_bipartiteGraph_iff_isConnected_ofBipartiteRel`), as well as the one-way implication without extra hypotheses (`Hypergraph.isConnected_ofBipartiteRel_of_connected_bipartiteGraph`).
  - Formalizes the concrete hypergraph of Figure 1 (`Hypergraph.fig1BipartiteGraph`, `Hypergraph.fig1Hypergraph`, `Hypergraph.fig1Hypergraph_edgeSet`) and proves its disconnectedness.
  - The numerical bisection experiments illustrated in Figures 2–4 and the informal future-work discussion in Section 4 are outside the formal scope; however, the parameter regimes $d = 2, 4, 10$ with $n_1 = \lfloor 4n/5 \rfloor$, $n_2 = n - n_1$ ($n_1/n_2 = \Theta(1)$) and radius scaling $(\log n / n)^{1/d}$ are instantiated and jointly verified against Theorem 3.3 on Euclidean unit balls (`ProbabilityTheory.joint_connectivity_ball_2d`, `joint_connectivity_ball_4d`, `joint_connectivity_ball_10d`).
- **Section 3**:
  - **Definition 1**: Formalizes the geometric bipartite graph `SimpleGraph.geomBipartiteGraph`, induced geometric hypergraph `Hypergraph.geomInducedHypergraph`, continuous density measure `MeasureTheory.densityMeasure`, and the random model `ProbabilityTheory.randomGeomHypergraphLaw` as the independent product `(poissonConfigMeasure n₁ ν).prod (poissonConfigMeasure n₂ ν)` on `PointConfig (EuclideanSpace ℝ (Fin d))`, together with measurability and null-measurability of connectedness events.
  - **Lipschitz Cube Cover & Repairs**: Formalizes the cubic grid partition (`MeasureTheory.gridCube`, `interiorCubeFinset`) and repaired covering cells `MeasureTheory.repCell` ($D \cap \overline{B}(c_i, (2M + 3)\sqrt{d}\,h)$), proves the interior ball-lifting corkscrew lemma (`MeasureTheory.exists_ball_subset_of_hasLipschitzBoundary`), full domain coverage and connectedness of the cell-overlap graph (`MeasureTheory.exists_repCell_cover_of_hasLipschitzBoundary`), and the alternating-path bipartite connectivity reduction (`SimpleGraph.connected_bipartite_of_cell_cover`).
  - **Lemmas 3.1–3.2 & Theorem 3.3**: Proves both the asymptotic-in-probability coverage/connectivity statements (probability tending to $1$ as $n \to \infty$) and the almost-sure eventual coverage/connectivity statements via Borel–Cantelli, both over arbitrary coupled probability spaces $(\Omega, P)$ (`HasLaw`) and canonically on the infinite product space `Measure.infinitePi`. Explicit scaling hypotheses ($f_{\min} > 0$, $r_n > 0$ eventually, $n_1 \ge n/K$ and $n_2 \ge n/K$ eventually for $n \ge 2$) are stated directly.

## Section-to-Module Mapping

All paper declarations live inside `namespace Papers.arxiv_2309_09305`.

| Source section (`RandomGeomHypergraph.tex`, `arXiv:2309.09305v1`) | Lean module | Main declarations (under `Papers.arxiv_2309_09305`) |
|:--- |:--- |:--- |
| Section 2, Figure 1, Section 3 Def. 1 | [`HypergraphModel.lean`](Papers/arxiv_2309_09305/HypergraphModel.lean) | `SimpleGraph.bipartiteGraph`, `Hypergraph.ofBipartiteRel`, `MultiHypergraph.ofBipartiteRel`, `SimpleGraph.connected_bipartiteGraph_iff_isConnected_ofBipartiteRel`, `Hypergraph.fig1Hypergraph`, `SimpleGraph.geomBipartiteGraph`, `Hypergraph.geomInducedHypergraph`, `MeasureTheory.densityMeasure`, `ProbabilityTheory.randomGeomHypergraphLaw`, `ProbabilityTheory.nullMeasurableSet_connected_geomBipartiteGraph`, `ProbabilityTheory.nullMeasurableSet_isConnected_geomInducedHypergraph` |
| Section 3 grid partition, ball cover & alternating paths | [`LipschitzCubeCover.lean`](Papers/arxiv_2309_09305/LipschitzCubeCover.lean) | `MeasureTheory.gridCube`, `MeasureTheory.interiorCubeFinset`, `MeasureTheory.paperCell`, `MeasureTheory.paperCellWithCenter`, `MeasureTheory.repCell`, `MeasureTheory.cellOverlapGraph`, `MeasureTheory.exists_ball_subset_of_hasLipschitzBoundary`, `MeasureTheory.exists_repCell_cover_of_hasLipschitzBoundary`, `SimpleGraph.connected_bipartite_of_cell_cover`, `MeasureTheory.isBoundedLipschitzDomain_ball` |
| Section 3 Lemma 3.1, Lemma 3.2 | [`CoverageLemmas.lean`](Papers/arxiv_2309_09305/CoverageLemmas.lean) | `summable_inv_nat_mul_log_rpow`, `eventually_half_log_le_log_sub_log_log`, `MeasureTheory.integrableOn_of_continuousOn_bdd`, `ProbabilityTheory.poissonConfigMeasure_exists_repCell_empty_le`, `ProbabilityTheory.asymptotic_coverage_of_hasLipschitzBoundary`, `ProbabilityTheory.asymptotic_coverage`, `ProbabilityTheory.nonasymptotic_coverage_of_hasLipschitzBoundary`, `ProbabilityTheory.nonasymptotic_coverage`, `ProbabilityTheory.nonasymptotic_coverage_infinitePi` |
| Section 3 Theorem 3.3 & Section 2 regimes ($d = 2, 4, 10$) | [`ConnectivityTheorem.lean`](Papers/arxiv_2309_09305/ConnectivityTheorem.lean) | `ProbabilityTheory.asymptotic_connectivity_of_hasLipschitzBoundary`, `ProbabilityTheory.asymptotic_connectivity`, `ProbabilityTheory.asymptotic_connectivity_of_ratio`, `ProbabilityTheory.nonasymptotic_connectivity_of_hasLipschitzBoundary`, `ProbabilityTheory.nonasymptotic_connectivity`, `ProbabilityTheory.nonasymptotic_connectivity_of_ratio`, `ProbabilityTheory.nonasymptotic_connectivity_infinitePi`, `ProbabilityTheory.exists_joint_connectivity_ball`, `ProbabilityTheory.joint_connectivity_ball_2d`, `ProbabilityTheory.joint_connectivity_ball_4d`, `ProbabilityTheory.joint_connectivity_ball_10d` |
| Section 3 statement-discrepancy counterexamples | [`Errata.lean`](Papers/arxiv_2309_09305/Errata.lean) | `MeasureTheory.hasLipschitzBoundary_of_convex`, `MeasureTheory.isBoundedLipschitzDomain_of_convex`, `MeasureTheory.paperCell_unitBall_zero_eq_empty`, `ProbabilityTheory.erratum1_explicit_sequence_counterexample`, `MeasureTheory.erratum2a_wedge4_uncovered`, `MeasureTheory.erratum2a_wedge10_ball_cover_counterexample`, `MeasureTheory.not_connected_gridAdjGraph_obliqueTriangle`, `MeasureTheory.exists_not_connected_gridAdjGraph_obliqueTriangle` |
| Umbrella export | [`Papers/arxiv_2309_09305/`](Papers/arxiv_2309_09305/) | Re-exports all five modules |

See `## Formalization Notes` for the statement discrepancies identified in `arXiv:2309.09305v1` and their formal counterexamples and repairs.
