# The Minmin Coalition Number in Graphs

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of the preprint *"The minmin coalition number in graphs"* by Davood Bakhshesh and Michael A. Henning (`arXiv:2307.01222v1`, submitted 2023-07-02, compiled source `Minimum_coalition_number-of-graphs-30-June-2023.tex`).

## Formalization Notes

The notes below record verified mathematical statement discrepancies identified while formalizing Davood Bakhshesh and Michael A. Henning, *"The minmin coalition number in graphs"* (`arXiv:2307.01222v1`, 2023-07-02 preprint, compiled source `Minimum_coalition_number-of-graphs-30-June-2023.tex`).

---

### 1. Petersen Graph Minmin Coalition Number (Section 4, Figure 2(b) discussion)

- **Source location**: Section 4 (*Graphs with small minmin coalition number*), paragraph following Corollary 3 (Figure 2(b)).
- **Source claim**: Referring to the 14-vertex Heawood graph and the 10-vertex Petersen graph, the paper writes: *"Since neither graph has a vertex whose closed neighborhood is a dominating set, we infer from Corollary 3 that the minmin coalition number is equal to $2$ for both the Heawood graph and the Petersen graph."*
- **Note**: While no vertex in the Heawood graph $H$ has a dominating closed neighborhood (so $c_{\min}(H) = 2$ holds), every vertex $v$ in the Petersen graph $P$ **does** have a dominating closed neighborhood $N_P[v]$. Specifically, $P$ has $10$ vertices, is $3$-regular (hence has no universal vertex), and has diameter $2$: any vertex $u \notin N_P[v]$ has distance $2$ from $v$, so $u$ shares a common neighbor with $v$, which lies in $N_P(v) \subseteq N_P[v]$. Consequently, $N_P[v]$ dominates $P$ for every $v \in V(P)$, so the characterization of $c_{\min}(G) \ge 3$ implies $c_{\min}(P) \ge 3$. Moreover, partitioning $V(P)$ into $\{P_1, P_2, V(P) \setminus N_P[u]\}$ where $\{P_1, P_2\}$ is a $2$-part partition of $N_P[u]$ (for instance, for $u = (0, \mathrm{false})$, $P_1 = \{(0, \mathrm{false}), (1, \mathrm{false})\}$ and $P_2 = \{(4, \mathrm{false}), (0, \mathrm{true})\}$) yields a valid coalition partition of cardinality $3$, giving the exact value
  $$c_{\min}(P) = 3 \ne 2.$$
- **Lean formalization (`Papers/arxiv_2307_01222/SmallValues.lean`)**:
  - Verified Heawood graph result: `heawoodGraph_not_isDominatingSet_closedNeighborSet` and `heawoodGraph_minCoalitionNumber_eq_two` ($c_{\min}(H) = 2$).
  - Petersen graph counterexample on `SimpleGraph.petersenGraph` (which satisfies all standing hypotheses of the paper):
    - `petersenGraph_not_isUniversal`: no vertex of `petersenGraph` is universal;
    - `petersenGraph_closedNeighborSet_isDominatingSet`: `∀ v, petersenGraph.IsDominatingSet (petersenGraph.closedNeighborSet v)`;
    - `petersenGraph_minCoalitionNumber_eq_three`: `minCoalitionNumber petersenGraph = 3`;
    - `petersenGraph_minCoalitionNumber_ne_two`: `minCoalitionNumber petersenGraph ≠ 2`.

---

### 2. Missing Isolate-Free Hypothesis in the Characterization of $c_{\min}(G) \ge 4$ (Section 4, Theorem 5)

- **Source location**: Section 4 (*Graphs with small minmin coalition number*), Theorem 5.
- **Source statement**: *"If $G$ is a graph that does not contain a universal vertex, then $c_{\min}(G) \ge 4$ if and only if for every vertex $v \in V$ and every partition $\{P, Q\}$ of $N[v]$, at least one of $P$ or $Q$ is a dominating set of $G$."*
- **Note**: The backward implication does not hold when $G$ contains an isolated vertex ($\deg_G(v) = 0$). By the paper's definition of a partition (requiring each part to be nonempty), if $v \in V(G)$ is an isolated vertex, then $N_G[v] = \{v\}$ has cardinality $1$ and admits **no** $2$-part partition $\{P, Q\}$ into nonempty subsets. For example, let $G = \overline{K}_3$ be the edgeless graph on $3$ vertices:
  1. $G$ is a finite, nonempty simple graph with no universal vertex;
  2. For every vertex $v \in V(G)$, $N_G[v] = \{v\}$ has no $2$-part partition $\{P, Q\}$, so the condition *"for every vertex $v \in V$ and every partition $\{P, Q\}$ of $N[v]$, at least one of $P$ or $Q$ is a dominating set of $G$"* holds vacuously;
  3. However, $\{\{v_1\}, \{v_2, v_3\}\}$ is a coalition partition of $\overline{K}_3$, so $c_{\min}(\overline{K}_3) = 2 < 4$.
  In the proof of Theorem 5, when $c_{\min}(G) = 2$, Corollary 3 produces a vertex $v$ such that $N_G[v]$ is not a dominating set, and the proof then considers a partition $\{P, Q\}$ of $N_G[v]$. Such a partition exists if and only if $|N_G[v]| \ge 2$, i.e., $\deg_G(v) \ge 1$.
- **Lean formalization (`Papers/arxiv_2307_01222/CharacterizationAndAlgorithm.lean`)**:
  - Counterexample on `G = (⊥ : SimpleGraph (Fin 3))` (satisfying all standing assumptions of the paper):
    - `emptyGraphThree_not_isUniversal`: `∀ v : Fin 3, ¬ (⊥ : SimpleGraph (Fin 3)).IsUniversal v`;
    - `emptyGraphThree_vacuous_closedNeighbor_partition`: for every `v : Fin 3` and every $2$-part partition `{P, Q}` of `(⊥ : SimpleGraph (Fin 3)).closedNeighborFinset v`, `P` or `Q` dominates `G`;
    - `emptyGraphThree_minCoalitionNumber_eq_two` and `emptyGraphThree_not_four_le_minCoalitionNumber`: `minCoalitionNumber (⊥ : SimpleGraph (Fin 3)) = 2` and `¬ (4 ≤ minCoalitionNumber (⊥ : SimpleGraph (Fin 3)))`.
  - Amended theorems:
    - `four_le_minCoalitionNumber_iff_of_isolateFree`: adds the isolate-free hypothesis `∀ v : V, 0 < G.degree v` (and `four_le_minCoalitionNumber_iff_of_one_le_minDegree` with `1 ≤ G.minDegree`), establishing the exact equivalence;
    - `four_le_minCoalitionNumber_iff`: proves the unconditional equivalence `4 ≤ minCoalitionNumber G ↔ (∀ v : V, 0 < G.degree v) ∧ ...` for any nonempty finite graph without universal vertices.

## Source & Attribution

- **Title**: *The minmin coalition number in graphs*
- **Author(s)**: Davood Bakhshesh, Michael A. Henning
- **Copyright**: Copyright © 2023 Davood Bakhshesh, Michael A. Henning (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.01222 (`arXiv:2307.01222v1`, 2023-07-02 preprint `Minimum_coalition_number-of-graphs-30-June-2023.tex`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification Summary

All definitions and theorems are formalized in `namespace Papers.arxiv_2307_01222` on canonical `SimpleGraph`, `Finpartition`, and multi-stack Turing machine (`Computability.InP`) carriers, proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axioms.

Every formalizable definition, observation, proposition, lemma, theorem, corollary, and concrete graph example from the compiled source is included, together with two verified source discrepancies documented in `## Formalization Notes`:

1. **Petersen graph remark (Section 4, Figure 2(b))**: The text states that neither the Heawood graph nor the Petersen graph has a vertex whose closed neighborhood is a dominating set, concluding $c_{\min}(G) = 2$ for both. While $c_{\min}(H) = 2$ holds for the 14-vertex Heawood graph, the 10-vertex Petersen graph $P$ has diameter $2$, so every vertex's closed neighborhood dominates $P$ and $c_{\min}(P) = 3$.
2. **Characterization of $c_{\min}(G) \ge 4$ (Section 4, Theorem 5)**: The equivalence between $c_{\min}(G) \ge 4$ and the property that every $2$-part partition $\{P, Q\}$ of $N[v]$ contains a dominating set requires $G$ to be isolate-free ($\delta(G) \ge 1$). For graphs with isolated vertices such as $\overline{K}_3$, each isolated vertex has $|N[v]| = 1$, which admits no $2$-part partition $\{P, Q\}$, so the closed-neighborhood condition holds vacuously while $c_{\min}(\overline{K}_3) = 2$. Adding the isolate-free hypothesis repairs the equivalence.

## Module Organization

| Paper Section | Lean Module | Main Declarations |
|:--- |:--- |:--- |
| Umbrella export | [`Papers/arxiv_2307_01222/`](Papers/arxiv_2307_01222/) | Re-exports all four modules in `Papers.arxiv_2307_01222` |
| Sections 1–2 (Definitions, Observation 1, Propositions 1–2, Corollary 1) | [`Defs.lean`](Papers/arxiv_2307_01222/Defs.lean) | `IsMinimalCoalitionPartition`, `minCoalitionNumber`, `IsMinMinCoalitionPartition`, `isCoalitionPartition_mergeParts`, `minCoalitionNumber_le_card_parts`, `minCoalitionNumber_le_coalitionNumber`, `minCoalitionNumber_eq_deleteUniversalVerts_add`, `two_le_minCoalitionNumber` |
| Section 2 (Theorem 1 sharpness) & Section 3 (Family $\mathcal{M}$, Proposition 3, Theorem 2) | [`Bounds.lean`](Papers/arxiv_2307_01222/Bounds.lean) | `minCoalitionNumber_bounds`, `minCoalitionNumber_pathGraph`, `minCoalitionNumber_completeMultipartiteGraph_two`, `InFamilyM`, `HasPairwiseNonUniversalDomination`, `InFamilyM.minCoalitionNumber_eq`, `minCoalitionNumber_eq_card_iff_inFamilyM` |
| Section 4 Part 1 (Lemma 1, Corollaries 2–4, Theorem 3, Heawood & Petersen graphs) | [`SmallValues.lean`](Papers/arxiv_2307_01222/SmallValues.lean) | `minCoalitionNumber_eq_two_of_minDegree_eq_one`, `minCoalitionNumber_star`, `IsTree.minCoalitionNumber_eq_two_iff`, `three_le_minCoalitionNumber_iff`, `minCoalitionNumber_eq_two_iff`, `minCoalitionNumber_cycleGraph`, `heawoodGraph_minCoalitionNumber_eq_two`, `petersenGraph_minCoalitionNumber_eq_three` |
| Section 4 Part 2 (Theorem 4, Theorem 5 repair, Family $\mathcal{F}$, Theorem 6) | [`CharacterizationAndAlgorithm.lean`](Papers/arxiv_2307_01222/CharacterizationAndAlgorithm.lean) | `minCoalitionEqTwoNoUnivLanguage_inP`, `exists_polyTime_decider_minCoalitionNumber_eq_two`, `emptyGraphThree_minCoalitionNumber_eq_two`, `four_le_minCoalitionNumber_iff_of_isolateFree`, `InFamilyF`, `minCoalitionNumber_eq_four_iff_inFamilyF` |
