# Improved upper bound on the Frank number of $3$-edge-connected graphs (`arXiv:2305.19050v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the paper by János Barát and Zoltán L. Blázsik proving that every finite $3$-edge-connected simple graph has Frank number at most $5$.

## Formalization Notes

None. All definitions, lemmas, theorems, tables, and lower-bound arguments in János Barát and Zoltán L. Blázsik, *"Improved upper bound on the Frank number of $3$-edge-connected graphs"* (`arXiv:2305.19050v1`), hold as stated under the paper's standing hypotheses (finite simple graphs; and edge-connectivity `3` in Theorem 2.2 as set out at the end of Section 1).

## Source & Attribution

- **Title**: *Improved upper bound on the Frank number of $3$-edge-connected graphs*
- **Author(s)**: János Barát, Zoltán L. Blázsik
- **Copyright**: Copyright © 2023 János Barát, Zoltán L. Blázsik (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.19050 (`arXiv:2305.19050v1`); published in *European Journal of Combinatorics* (2024), DOI: https://doi.org/10.1016/j.ejc.2023.103913
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Conditional Hypotheses

- **Conditional statements**: Consequences of Tutte's $4$-flow conjecture (`frankNumber_le_two_of_tutteFourFlowConjecture`, `frankNumber_eq_two_of_tutteFourFlowConjecture`, `isMinor_petersenGraph_of_tutteFourFlowConjecture_of_three_le_frankNumber`) take `SimpleGraph.TutteFourFlowConjecture` explicitly as a `Prop` hypothesis.
- **Standing assumptions and open problem**: Theorem 2.2 (`frankNumber_eq_two_of_isNowhereZeroKFlow_four`) follows the paper's standing edge-connectivity $3$ restriction from Section 1 (`G.edgeConnectivity = 3`), while `frankNumber_le_two_of_isNowhereZeroKFlow_four` proves `frankNumber G ≤ 2` for all finite $3$-edge-connected graphs admitting a nowhere-zero $4$-flow. The Discussion section's concluding open question (asking whether a group other than $(\mathbb{Z}/2\mathbb{Z})^m$ yields a better bound via the same flow-superposition method) is left open as in the paper.

## Module Map

### Paper Formalization (`namespace Papers.arxiv_2305_19050`)

- `Papers/arxiv_2305_19050/`: umbrella entry point importing all five submodules.
- `Papers/arxiv-2305.19050/Defs.lean`: dart/graph orientation bridges, `IsStronglyConnectedOrientation`, `IsKArcConnectedOrientation`, `IsDeletable`, `IsFrankFamily`, `HasFrankFamily`, `frankNumber : ℕ∞`, Robbins' and Nash–Williams's theorems, cut-of-size-at-most-$2$ obstruction, `F(G) = 1 ↔ G.IsEdgeConnected 4`, integer/group flow definitions, and initial witnesses on $K_5$, $C_4$, and $K_4$.
- `Papers/arxiv-2305.19050/Flows.lean`: sign-flip to all-positive flows (`toAllPositiveOrientation`, `toAllPositiveVal`), cut balance, absence of directed cuts and strong connectivity (Remark 3.1), value-$1$ deletability (Lemma 2.1), Jaeger's $8$-flow and Seymour's $6$-flow bridges, direct proof of Theorem 2.2 ($F(G) = 2$ for nowhere-zero $4$-flows), conditional Tutte $4$-flow conjecture corollaries, and $F(K_4) = 2$.
- `Papers/arxiv-2305.19050/Superposition.lean`: coordinate subgraphs and Eulerian orientations of $(\mathbb{Z}/2\mathbb{Z})^m$-flows, positive weighted superposition `(superposeOrientation, superposeFlowVal)` (including Footnote 1), `(O_1, f_1)`, and complete Table 1 (`table1_complete`, `flowValO1_eq_one_iff`).
- `Papers/arxiv-2305.19050/Discussion.lean`: symbolic $(\mathbb{Z}/2\mathbb{Z})^m$ arc types `SymArcType m`, weight classes $A_k$, $|A_1| = m$, $|A_2| = 2\binom{m}{2}$, lower bounds $m \le r$ and $\binom{m}{2} \le r$ (disjoint unit-difference pairs and $A_4$ obstruction), exact optimality of $5$ orientations for $m = 3$ and $2$ for $m = 2$.
- `Papers/arxiv-2305.19050/Main.lean`: remaining all-positive flows `(O_2, f_2)`..`(O_5, f_5)`, complete Table 2 (`table2_complete`), Remark 3.2 (`exists_five_allPositiveKFlows_covering_one`), Theorem 1.3 (`frankNumber_le_five`), singleton-deletion $5$-partition (`exists_partition_five_isDeletable`), and non-vacuity witnesses including $2 \le F(\text{Petersen}) \le 5$.

### Supporting Library Modules (`PaperLib`)

- `PaperLib/Combinatorics/EdgeConnectivity/SplittingOff.lean`: Mader's lemma and Lovász's even-degree splitting-off on symmetric weights.
- `PaperLib/Combinatorics/EdgeConnectivity/Orientation.lean`: cut characterizations and Nash–Williams's $k$-arc-connected orientation theorem for finite multigraphs and simple graphs.
- `PaperLib/Combinatorics/NowhereZeroFlow/EightFlow.lean`: Jaeger's $8$-flow theorem, Tait–Tutte $3$-edge-coloring equivalence, `SimpleGraph.TutteFourFlowConjecture`, $K_4$ positive witness, and Petersen graph $3$-edge-connectivity and non-$4$-flowability sharpness witness.
