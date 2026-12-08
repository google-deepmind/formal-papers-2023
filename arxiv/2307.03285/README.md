# A Network Flow Approach to a Common Generalization of Clar and Fries Numbers

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Erika Bérczi-Kovács and András Frank, *"A network flow approach to a common generalization of Clar and Fries numbers"* (`arXiv:2307.03285v2`, updated 2024-06-11; DOI: https://doi.org/10.1016/j.disc.2024.114145, *Discrete Mathematics*, 2024).

All theorems are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external megatheorems, inside `namespace Papers.arxiv_2307_03285`.

## Formalization Notes

The notes below record two statement/proof discrepancies encountered while formalizing Erika Bérczi-Kovács and András Frank, *"A network flow approach to a common generalization of Clar and Fries numbers"*, `arXiv:2307.03285v2` (updated 2024-06-11; DOI: https://doi.org/10.1016/j.disc.2024.114145, *Discrete Mathematics*, 2024). Each note cites the paper section and theorem, explains the mathematical discrepancy, points to a compiling Lean counterexample satisfying all standing assumptions of the paper, and gives the repaired Lean statements proved in this formalization.

---

### 1. Section 3, Theorem 3.3

#### Source location and statement

In Section 3, the paragraph immediately preceding Theorem 3.3 introduces $Y_{\mathrm{o}}, Y_{\mathrm{i}} \subseteq V$ as **disjoint stable sets**, defines an arc $e \in A$ to be *incorrect* if it enters $Y_{\mathrm{o}}$ or leaves $Y_{\mathrm{i}}$, *correct* if it leaves $Y_{\mathrm{o}}$ or enters $Y_{\mathrm{i}}$, and *neutral* otherwise, and then states Theorem 3.3 for arbitrary *"disjoint node-sets $Y_{\mathrm{o}} \subseteq V$, $Y_{\mathrm{i}} \subseteq V$ of digraph $D = (V, A)$"*:

- **(A)** $(Y_{\mathrm{o}}, Y_{\mathrm{i}})$ is a so-si pair.
- **(B)** There is a small-dropping potential $\pi$ on $V$ with $\Delta_\pi(e) = 1$ if $e \in A$ is incorrect and $\Delta_\pi(e) = 0$ if $e \in A$ is correct (Equation (2)).
- **(C)** For every circuit of $D$, the number of incorrect arcs in one direction is at most the total number of **correct arcs and neutral arcs** in the other direction.

The proof sets $R$ to the set of incorrect arcs and $F$ to the set of correct arcs and invokes Claim 3.2.

#### Discrepancies

Two slight transcription slips occur between Claim 3.2 / the preceding paragraph and the displayed text of Theorem 3.3:

1. **Omission of node-set stability for `(C) ⇒ (A)`**: Claim 3.2 requires $R$ and $F$ to be **disjoint** subsets of $A$. When $Y_{\mathrm{o}}$ is not stable—say $e = u v \in A$ has both endpoints $u, v \in Y_{\mathrm{o}}$—the arc $e$ both enters $Y_{\mathrm{o}}$ (incorrect) and leaves $Y_{\mathrm{o}}$ (correct), so $R \cap F \neq \emptyset$. In every reorientation of $D$, the arc between $u$ and $v$ enters $Y_{\mathrm{o}}$ at one endpoint, so $(Y_{\mathrm{o}}, Y_{\mathrm{i}})$ cannot be a so-si pair (and Condition **(B)** simultaneously requires $\Delta_\pi(e) = 1$ and $\Delta_\pi(e) = 0$, so **(A) $\Leftrightarrow$ (B)** still holds unconditionally). However, Condition **(C)** can hold on every circuit of $D$ even when $Y_{\mathrm{o}}$ is not stable.
2. **`correctArcs ∪ neutralArcs` vs. `incorrectArcs ∪ neutralArcs` in `(C)`**: Claim 3.2 (Condition **(C)** and its proof) states that on every circuit $C$, the number of $R$-arcs in one direction is at most the number of **$(R \cup N)$-arcs** in the opposite direction, where $N = A - (R \cup F)$. Specializing Claim 3.2 to $R = \text{incorrect arcs}$ and $F = \text{correct arcs}$ therefore places **incorrect arcs and neutral arcs** ($R \cup N$)—rather than *correct arcs and neutral arcs* ($F \cup N$)—on the right-hand side of Condition **(C)**. Indeed, when $(Y_{\mathrm{o}}, Y_{\mathrm{i}})$ partitions $V$ on an alternating bipartite 4-cycle so that every arc leaves $Y_{\mathrm{i}}$ and enters $Y_{\mathrm{o}}$, every arc is incorrect ($R = A$, $F = N = \emptyset$), $(Y_{\mathrm{o}}, Y_{\mathrm{i}})$ is a valid so-si pair (reversing all arcs of the alternating 4-cycle yields a dicut-equivalent reorientation), yet around the 4-cycle there are $2$ incorrect arcs in each direction and $0$ arcs in $F \cup N$.

#### Compiling counterexamples (satisfying all standing assumptions)

In [`Papers/arxiv_2307_03285/Defs.lean`](Papers/arxiv_2307_03285/Defs.lean):

- `soSiCounterexampleHom` and `soSiCounterexample_not_isSoSiPair_of_circuit_bound`: On the loopless weakly connected 2-connected bipartite planar 4-cycle on `Fin 4` with arcs $0 \to 1$, $0 \to 2$, $2 \to 3$, $1 \to 3$ and disjoint subsets $Y_{\mathrm{o}} = \{0, 1\}$, $Y_{\mathrm{i}} = \emptyset$, both the $(R \cup N)$ and $(F \cup N)$ circuit bounds hold on every circuit, yet $\neg\,\mathrm{IsSoSiPair}\;\mathrm{soSiCounterexampleHom}\;\{0, 1\}\;\emptyset$ because $0 \to 1$ has both endpoints in $Y_{\mathrm{o}}$.
- `soSiAlternatingFourCycleHom` and `soSiAlternatingFourCycle_isSoSiPair_and_not_correct_bound`: On the loopless weakly connected alternating 2-connected bipartite planar 4-cycle on `Fin 4` with arcs $0 \to 1$, $2 \to 1$, $2 \to 3$, $0 \to 3$, the sets $Y_{\mathrm{o}} = \{1, 3\}$ and $Y_{\mathrm{i}} = \{0, 2\}$ are disjoint **stable** sets forming a valid source-sink pair (`IsSoSiPair`), yet the printed $(F \cup N)$ bound fails on the 4-cycle circuit ($2 \not\le 0$).

#### Repaired Lean theorems

In [`Papers/arxiv_2307_03285/Defs.lean`](Papers/arxiv_2307_03285/Defs.lean):

- `isSoSiPair_iff_exists_smallDropping`: proves **(A) $\Leftrightarrow$ (B)** unconditionally for arbitrary disjoint subsets $Y_{\mathrm{o}}, Y_{\mathrm{i}} \subseteq V$.
- `tfae_isSoSiPair_of_isStableSet`: proves the full three-way equivalence **(A) $\Leftrightarrow$ (B) $\Leftrightarrow$ (C)** for disjoint stable sets $Y_{\mathrm{o}}, Y_{\mathrm{i}} \subseteq V$ with `incorrectArcs Q Y_o Y_i ∪ neutralArcs Q Y_o Y_i` on the right-hand side of **(C)**.
- `isSoSiPair_iff_isStableSet_and_circuit_bound`: characterizes `IsSoSiPair Q Y_o Y_i` for arbitrary disjoint subsets of a loopless digraph as `IsStableSet Q Y_o ∧ IsStableSet Q Y_i` together with the $(R \cup N)$ circuit inequality.

---

### 2. Section 4.4 & Section 5.2, Corollary 5.4

#### Source location and statement

In the three-layer auxiliary digraph $D^* = (V^*, A^*)$ (Section 4.2, Figure 1), the restriction of $D^*$ to the middle vertex set $V$ is $\overleftrightarrow{D} = (V, \overleftrightarrow{A})$, containing middle-layer arcs for **both** original arcs $u v \in A$ (with $c^*(u v) = 1$) and reverse copies $u v \in \overleftarrow{A}$ (with $c^*(u v) = 0$).

In Section 4.4, given an optimal primal circulation $z^*$ of the primal linear program (Equation (8)), the text states that one may assume $z^*(u v) = 0$ *"for every arc $u v \in A$"* by rerouting $\alpha = z^*(u v) > 0$ along $u \to v_{\mathrm{i}} \to v$ (decreasing $z^*(u v)$ to $0$ and increasing both $z^*(u v_{\mathrm{i}})$ and $z^*(v_{\mathrm{i}} v)$ by $\alpha$), and then defines:

$$z_{\mathrm{o}}(u v) := z^*(u_{\mathrm{o}} v) \quad\text{and}\quad z_{\mathrm{i}}(u v) := z^*(u v_{\mathrm{i}}) \qquad (u v \in \overleftrightarrow{A}),$$

concluding that $(z_{\mathrm{o}}, z_{\mathrm{i}})$ arises from $z^*$ by deleting the arcs in $A$ and contracting $v_{\mathrm{o}} v$ and $v_{\mathrm{i}} v$, so $z_{\mathrm{o}} + z_{\mathrm{i}}$ is a circulation in $\overleftrightarrow{D}$ of cost $c^* z^*$. Subsequently, Corollary 5.4 states that for an arbitrary optimal solution $z^*$ of Equation (8), the pair $(z_{\mathrm{o}}, z_{\mathrm{i}})$ associated with $z^*$ directly via the display above is a minimum $c$-cost circular cover of $(w_{\mathrm{o}}, w_{\mathrm{i}})$.

#### Note

Because the middle layer of $D^*$ has arc set $\overleftrightarrow{A} = A \cup \overleftarrow{A}$ and every reverse middle-layer arc $u v \in \overleftarrow{A}$ has lower bound $f^*(u v) = 0$ and cost $c^*(u v) = 0$, an optimal primal circulation $z^*$ can carry positive flow on a reverse middle-layer arc $u v \in \overleftarrow{A}$ even when $z^*(e) = 0$ holds for every $e \in A$ (and an unrerouted optimal $z^*$ in Corollary 5.4 can also carry positive flow on $u v \in A$). Applying the raw Section 4.4 projection formula drops all middle-layer flow on $\overleftrightarrow{A}$ while retaining the flow on `fromOut` ($u_{\mathrm{o}} v$) and `toIn` ($u v_{\mathrm{i}}$) arcs, which violates flow conservation of $z_{\mathrm{o}} + z_{\mathrm{i}}$ whenever the middle-layer flow has nonzero net excess at a vertex of $V$.

Note that Theorem 4.1 itself is unaffected and holds unconditionally as stated: because $c^*(u v) = c^*(u v_{\mathrm{i}}) + c^*(v_{\mathrm{i}} v)$ holds for **every** $u v \in \overleftrightarrow{A}$ ($1 = 1 + 0$ for $u v \in A$, and $0 = 0 + 0$ for $u v \in \overleftarrow{A}$), rerouting $z^*(u v)$ along $u \to v_{\mathrm{i}} \to v$ for all $u v \in \overleftrightarrow{A}$ (not only $u v \in A$) preserves $f^*$-feasibility, integrality, and $c^*$-cost, and produces a valid circular cover via the Section 4.4 projection formula.

#### Compiling counterexample (satisfying all standing assumptions)

In [`Papers/arxiv_2307_03285/AuxiliaryNetwork.lean`](Papers/arxiv_2307_03285/AuxiliaryNetwork.lean):

- `twoNodeArcHom`, `twoNodeUnreroutedPrimal`, and `twoNodeRawCover_counterexample`: On the loopless weakly connected 2-vertex digraph `0 → 1` on `Fin 2` with non-negative integral weights $w_{\mathrm{o}} = (1, 0)$ and $w_{\mathrm{i}} = (0, 1)$, `twoNodeUnreroutedPrimal` sends $1$ unit along $0 \to 0_{\mathrm{o}} \to 1 \to 0$ and $1$ unit along $0 \to 1_{\mathrm{i}} \to 1 \to 0$ using $2$ units on the $0$-cost reverse middle arc $1 \to 0 \in \overleftarrow{A}$. It is an integral feasible primal circulation of minimum $c^*$-cost $2$ satisfying $z^*(u v) = 0$ for every original arc $u v \in A$, yet `(rawCoverOfPrimal (twoNodeUnreroutedPrimal K))` fails flow conservation at vertex $0$ and is neither a circulation nor a circular cover in $\overleftrightarrow{D}$.

#### Repaired Lean constructions and theorems

In [`Papers/arxiv_2307_03285/AuxiliaryNetwork.lean`](Papers/arxiv_2307_03285/AuxiliaryNetwork.lean) and [`Papers/arxiv_2307_03285/MinMax.lean`](Papers/arxiv_2307_03285/MinMax.lean):

- `reroutePrimalCirculation` and `absorbedCoverOfPrimal` (`= rawCoverOfPrimal ∘ reroutePrimalCirculation`): reroute flow on **all** middle-layer arcs $u v \in \overleftrightarrow{A}$ through $u \to v_{\mathrm{i}} \to v$, preserving feasibility (`isPrimalCirculation_reroute`), integrality (`reroutePrimalCirculation_mem_range_intCast`), and $c^*$-cost (`assignmentCost_starCost_reroute`), so `absorbedCoverOfPrimal zStar` is a circular cover of cost $c^* z^*$ for every feasible primal circulation $z^*$ (`isCircularCover_absorbedCoverOfPrimal`, `circularCoverCost_absorbedCoverOfPrimal`).
- `minmax_soSiPair_circularCover` and `minmax_soSiPair_int_circularCover`: prove Theorem 4.1 unconditionally as stated.
- `optimal_primal_dual_absorbedCover_soSi` and `optimal_int_primal_dual_absorbedCover_soSi`: prove Corollary 5.4 unconditionally for any optimal primal solution $z^*$ via `absorbedCoverOfPrimal zStar`.
- `optimal_primal_dual_rawCover_soSi` and `optimal_int_primal_dual_rawCover_soSi`: prove Corollary 5.4 for the raw Section 4.4 projection formula (`rawCoverOfPrimal zStar`) whenever $z^*$ vanishes on all middle-layer arcs in $\overleftrightarrow{A}$.

## Source & Attribution

- **Title**: *A network flow approach to a common generalization of Clar and Fries numbers*
- **Author(s)**: Erika Bérczi-Kovács, András Frank
- **Copyright**: Copyright © 2023 Erika Bérczi-Kovács, András Frank (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.03285v2 (`arXiv:2307.03285v2`, updated 2024-06-11; first submitted 2023-07-06); DOI: https://doi.org/10.1016/j.disc.2024.114145 (*Discrete Mathematics*, 2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` form an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers the mathematical definitions, claims, lemmas, theorems, corollaries, concrete figure constructions, and mathematical consequences in Sections 1.1, 2, 2.1, 3, 4.1–4.4, 5.1, 5.2, and 5.4 of `arXiv:2307.03285v2`:

- **Planar bipartite graphs and dual reduction (§2, §2.1)**: 2-connected plane bipartite graphs modeled topologically as genus-0 `TauCeti.RibbonGraph` embeddings (`PlaneBipartiteGraph`), perfect matchings, clockwise and anti-clockwise alternating faces, Clar sets, Fries sets, Clar and Fries numbers, planar `1`-cochain coboundary exactness (`exists_vertexPotential_iff_forall_dartFaceSum_eq_zero`, `exists_facePotential_iff_forall_vertexSum_eq_zero`), the left-to-right planar dual digraph $D_M$ (`PlaneBipartiteGraph.dualHom`), the exact bijection between perfect matchings of $G$ and dicut-equivalent reorientations of $D_M$ (`perfectMatchingEquivDicutEquivReorientation`), and Claim 2.1 reducing the double-weighted Clar–Fries problem (Problem 1) to the double-weighted source-sink pair problem (Problem 2, `doubleWeightedClarFries_eq_soSi_max`).
- **Source-sink pair characterizations (§1.1, §3)**: Circulations, integer tensions, small-dropping potentials, di-circuit- and dicut-equivalent reorientations, sink-stable and source-stable sets, source-sink (so-si) pairs, resonant sets, Erdős–Frank–Kun Lemma 3.1 (`isDisjointDicutUnion_iff_exists_potential`), Claim 3.1 (`isDicutEquivReorientation_iff_exists_nat_potential`), the extended Gallai tension lemma (`exists_feasible_potential_iff_forall_isCircuitWalk`), Claim 3.2 (`tfae_partition_dicutEquiv`), and Theorem 3.3 (`isSoSiPair_iff_exists_smallDropping`, `tfae_isSoSiPair_of_isStableSet`, `isSoSiPair_iff_isStableSet_and_circuit_bound`).
- **Three-layer auxiliary network $D^*$ and min-max duality (§4.1–4.4, §5.1–5.2)**: Doubled digraph $\overleftrightarrow{D}$, in-covers, out-covers, circular covers, dicut-reorientation cost invariance (Claim 5.1 & Remark 5.2), weak duality (Claim 5.3, `soSiWeight_le_circularCoverCost`), the auxiliary digraph $D^* = (V^*, A^*)$ with $|V^*| = 3|V|$ and $|A^*| = 2|V| + 6|A|$ (`StarNode`, `StarHom`, Figure 1), total unimodularity of its incidence matrix $Q^*$ (`isTotallyUnimodular_starIncMatrix`), extraction of source-sink pairs from integral dual solutions (Claims 4.2–4.3 & Lemma 4.4), rerouting and projection of primal circulations to circular covers (`reroutePrimalCirculation`, `absorbedCoverOfPrimal`), Theorem 4.1 (`minmax_soSiPair_circularCover`, `minmax_soSiPair_int_circularCover`), and Corollary 5.4 (`optimal_primal_dual_absorbedCover_soSi`, `optimal_primal_dual_rawCover_soSi`).
- **Specializations, plane Clar–Fries min-max corollaries, primal-cut Clar min-max formula, and circuit-characterization impossibility (§5.4)**: Weighted sink-stable sets and covering families of one-way circuits (Theorem 5.5, `minmax_sinkStable_int_diCircuitFamily`), primal cut and minimal primal cut (bond) min-max formulas for the Clar number of a perfectly matchable plane bipartite graph (Remark 5.6, `clarNumber_eq_min_primalCutCover`, `clarNumber_eq_min_minimalPrimalCutCover`), weighted resonant sets (Theorem 5.7, `minmax_resonant_circularCover`, `minmax_resonant_int_circularCover`), subset source-sink pairs and resonant subsets (Theorem 5.8, `minmax_subset_soSiPair`; Corollary 5.9, `minmax_resonant_subset`, `isResonant_iff_forall_setCircularCover_ge_card`), end-to-end Clar–Fries min-max corollaries on `PlaneBipartiteGraph` (`minmax_doubleWeightedClarFries`, `friesNumber_eq_min_setCircularCover`, `clarNumber_eq_min_diCircuitFamily`), and the 7-vertex, 8-arc counterexample of Figure 2 and Remark 5.10 (`no_circuit_only_resonant_characterization`).

*Scope notes on prose literature commentary*: Section 5.3 is qualitative complexity commentary observing that the $(0, 1)$-cost circulation problem on $D^*$ can be solved in strongly polynomial time by classical minimum-cost flow algorithms (Ford–Fulkerson with Dinitz, Edmonds–Karp, or Goldberg–Tarjan maximum-flow subroutines); runtime complexity models and imperative flow algorithms are outside the scope of this formalization, while the structural LP reductions, total unimodularity of $Q^*$, integral primal–dual attainment, and Corollary 5.4 optimizer extractions cited in Section 5.3 are proved in `AuxiliaryNetwork.lean` and `MinMax.lean`. Likewise, in Remark 5.6, the primal cut and minimal-cut Clar number min-max formulas implied by Theorem 5.5 are proved in full in `ClarCut.lean`, whereas the external Abeledo–Atkinson (`[3, Theorem 8]`) / Erdős–Frank–Kun (`[7, Theorem 5.4]`) thin-edge cut sharpening mentioned *"without going into details"* is external literature commentary.

## Module Mapping

| Source Section | Module | Key Declarations |
|:--- |:--- |:--- |
| §1.1 & §3 (Claims 3.1–3.2, Theorem 3.3) | [`Papers/arxiv_2307_03285/Defs.lean`](Papers/arxiv_2307_03285/Defs.lean) | `IsLoopless`, `IsWeaklyConnected`, `IsFeasibleCirculation`, `IsSmallDropping`, `IsCircuitWalk`, `IsDiCircuitWalk`, `IsDicutEquivReorientation`, `IsSinkStable`, `IsSoSiPair`, `IsResonant`, `isDisjointDicutUnion_iff_exists_potential`, `isDicutEquivReorientation_iff_exists_nat_potential`, `exists_feasible_potential_iff_forall_isCircuitWalk`, `tfae_partition_dicutEquiv`, `isSoSiPair_iff_exists_smallDropping`, `tfae_isSoSiPair_of_isStableSet`, `isSoSiPair_iff_isStableSet_and_circuit_bound` |
| §2 & §2.1 (Problem 1) + planar `1`-cochain exactness | [`Papers/arxiv_2307_03285/PlanarCohomology.lean`](Papers/arxiv_2307_03285/PlanarCohomology.lean) | `exists_vertexPotential_iff_forall_dartFaceSum_eq_zero`, `exists_facePotential_iff_forall_vertexSum_eq_zero`, `PlaneBipartiteGraph`, `IsPerfectMatching`, `IsAlternatingFace`, `IsClockwiseFace`, `IsAntiClockwiseFace`, `IsClarSet`, `IsFriesSet`, `clarNumber`, `friesNumber`, `doubleWeightedClarFriesObj`, `dominoPlaneGraph` |
| §2.1 (Problem 2, Claim 2.1) | [`Papers/arxiv_2307_03285/DualReduction.lean`](Papers/arxiv_2307_03285/DualReduction.lean) | `PlaneBipartiteGraph.primalHom`, `PlaneBipartiteGraph.dualHom`, `PlaneBipartiteGraph.perfectMatchingEquivDicutEquivReorientation`, `PlaneBipartiteGraph.isSoSiPair_dualHom_iff`, `PlaneBipartiteGraph.isSinkStable_dualHom_iff_isClarSet`, `PlaneBipartiteGraph.isResonant_dualHom_iff_isFriesSet`, `PlaneBipartiteGraph.isGreatest_doubleWeightedClarFriesObj_iff_soSi`, `PlaneBipartiteGraph.doubleWeightedClarFries_eq_soSi_max` |
| §4.1–4.4 (Figure 1, Claims 4.2–4.3, Lemma 4.4) & §5.1 (Claims 5.1, 5.3, Remark 5.2) | [`Papers/arxiv_2307_03285/AuxiliaryNetwork.lean`](Papers/arxiv_2307_03285/AuxiliaryNetwork.lean) | `IsCircularCover`, `circularCoverCost`, `reorientedArcCost_eq_sub_potentialDiff`, `assignmentCost_arcCost_eq_reorientedArcCost`, `soSiWeight_le_circularCoverCost`, `StarNode`, `StarHom`, `starIncMatrix`, `isTotallyUnimodular_starIncMatrix`, `IsPrimalCirculation`, `IsDualSolution`, `isSmallDropping_mid_of_isDualSolution`, `yStar_vert_sum_eq_zero_or_one`, `isSoSiPair_of_int_isDualSolution`, `reroutePrimalCirculation`, `absorbedCoverOfPrimal`, `isCircularCover_absorbedCoverOfPrimal` |
| §4.1 (Theorem 4.1), §5.2 (Corollary 5.4) & §5.4 (Theorems 5.5, 5.7, 5.8, Corollary 5.9) | [`Papers/arxiv_2307_03285/MinMax.lean`](Papers/arxiv_2307_03285/MinMax.lean) | `exists_int_isOptimalDualSolution_real`, `exists_int_isOptimalPrimalCirculation`, `minmax_soSiPair_circularCover`, `minmax_soSiPair_int_circularCover`, `optimal_primal_dual_absorbedCover_soSi`, `optimal_primal_dual_rawCover_soSi`, `minmax_sinkStable_diCircuitFamily`, `minmax_sinkStable_int_diCircuitFamily`, `minmax_resonant_circularCover`, `minmax_resonant_int_circularCover`, `minmax_subset_soSiPair`, `minmax_resonant_subset`, `isResonant_iff_forall_setCircularCover_ge_card`, `PlaneBipartiteGraph.minmax_doubleWeightedClarFries`, `PlaneBipartiteGraph.friesNumber_eq_min_setCircularCover`, `PlaneBipartiteGraph.clarNumber_eq_min_diCircuitFamily` |
| §5.4 Remark 5.6 (primal-cut Clar min-max formula) | [`Papers/arxiv_2307_03285/ClarCut.lean`](Papers/arxiv_2307_03285/ClarCut.lean) | `PlaneBipartiteGraph.cutEdges`, `PlaneBipartiteGraph.CutIntersectsFace`, `PlaneBipartiteGraph.IsMinimalPrimalCut`, `PlaneBipartiteGraph.primalCutFamilyValue`, `PlaneBipartiteGraph.inDegreeSet_primalHom_eq_of_isPerfectMatching`, `PlaneBipartiteGraph.exists_minimalPrimalCut_decomposition`, `PlaneBipartiteGraph.clarNumberWithin_eq_min_primalCutCover`, `PlaneBipartiteGraph.clarNumberWithin_eq_min_minimalPrimalCutCover`, `PlaneBipartiteGraph.clarNumber_eq_min_primalCutCover`, `PlaneBipartiteGraph.clarNumber_eq_min_minimalPrimalCutCover`, `dominoPlaneGraph_clarNumber_primalCut` |
| §5.4 Figure 2 & Remark 5.10 | [`Papers/arxiv_2307_03285/ResonantCounterexample.lean`](Papers/arxiv_2307_03285/ResonantCounterexample.lean) | `Fig2Node`, `Fig2Hom`, `isResonant_fig2ResonantFour`, `isCircularCover_fig2Covers`, `circularCoverCost_fig2Covers`, `not_isResonant_fig2TargetSet`, `circuitWalk_fig2Hom_eq_left_or_right`, `isResonant_induceHom_fig2TargetSet_of_isCircuitWalk`, `no_circuit_only_resonant_characterization` |
| Umbrella export | [`Papers/arxiv_2307_03285/`](Papers/arxiv_2307_03285/) | Re-exports all seven modules above |

## Concrete Benchmarks

- **`dominoPlaneGraph`** (`PlanarCohomology.lean`, `DualReduction.lean`, `MinMax.lean`, `ClarCut.lean`): Concrete 6-vertex, 7-edge, 3-face 2-connected plane bipartite domino graph ($K_{2,3}$-type ladder of two 4-cycles sharing an interior edge) instantiating `PlaneBipartiteGraph` with 3 perfect matchings (`card_perfectMatchings_dominoPlaneGraph`), strict separation `clarNumber_dominoPlaneGraph = 1 < 2 = friesNumber_dominoPlaneGraph`, asymmetric double-weighted optima (`dominoPlaneGraph_doubleWeighted_asymmetric`), and verified dual circular-cover and primal minimal-cut min-max values (`dominoPlaneGraph_clar_fries_minmax`, `dominoPlaneGraph_clarNumber_primalCut`).
- **`acyclicTriangleHom`** (`Defs.lean`): Transitive tournament on 3 vertices witnessing directional asymmetry `(Y_o, Y_i)` vs. `(Y_i, Y_o)` of source-sink pairs (`acyclicTriangle_soSi_asymmetric`).
- **`Fig2Hom`** (`ResonantCounterexample.lean`): Concrete 7-vertex, 8-arc loopless weakly connected digraph from Figure 2 with two 4-cycles sharing vertex `x`, witnessing a 4-element resonant set `{a2, a3, b1, b2}` and a 3-element set `U = {a1, b1, x}` that is resonant on every circuit of `Fig2Hom` yet non-resonant in `Fig2Hom` (`no_circuit_only_resonant_characterization`).

## Formalization & Source Notes

Two minor statement/proof discrepancies in `arXiv:2307.03285v2` (concerning Theorem 3.3 and the middle-layer rerouting step between Section 4.4 and Corollary 5.4) are documented with compiling counterexamples and sharp amended theorems in `## Formalization Notes`.
