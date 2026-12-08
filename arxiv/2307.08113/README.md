# On the Singular Pebbling Number of a Graph (`arXiv:2307.08113v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Harmony Morris, *On the singular pebbling number of a graph* (`arXiv:2307.08113v1`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *On the singular pebbling number of a graph*
- **Author(s)**: Harmony Morris
- **Copyright**: Copyright © 2023 Harmony Morris (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.08113 (`arXiv:2307.08113v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All definitions, facts, main theorem, and examples from `main.tex` are formalized faithfully on canonical `SimpleGraph` and `PaperLib.Combinatorics.GraphPebbling` carriers (`SimpleGraph.PebblingStep`, `SimpleGraph.PebblingSteps`, `SimpleGraph.PebblingReachable`, and `SimpleGraph.pebblingNumber`):

- **Definitions (Section 1)**:
  - `SimpleGraph.pebblingNumber` ($\pi(G)$) and its blocking-configuration supremum characterization (`SimpleGraph.pebblingNumber_eq_sSup_blocking_add_one`), reused from `PaperLib.Combinatorics.GraphPebbling.PebblingNumber`.
  - `Papers.arxiv_2307_08113.SingularReachable`, `IsSingularBlocking`, `IsSingularUniversal`, and `singularPebblingNumber` ($\pi_s(G)$), together with the threshold Galois connection, blocking-supremum formula (`singularPebblingNumber_eq_sSup_blocking_add_one`), and inequality $\pi(G) \le \pi_s(G)$.
- **Preliminary Results (Section 2)**:
  - **Fact 2.1**: `singularReachable_of_three_le_of_adj`, `singularReachable_of_three_le_of_not_isIsolated`, and `lt_three_of_isSingularBlocking_of_not_isIsolated`.
  - **Fact 2.2**: `singularReachable_iff_pebblingReachable_of_eq_zero`, `eq_two_or_isIsolated_of_isSingularBlocking_of_pebblingNumber_le`, `exists_isSingularBlocking_of_singularPebblingNumber_ne`, `exists_optimal_isSingularBlocking_of_ne`, and `singularPebblingNumber_eq_pebblingNumber_of_forall_blocking_zero`.
  - **Fact 2.3**: `singularReachable_of_eq_two_of_adj_pos`, `singularReachable_add_two_of_pebblingReachable_adj`, and `not_pebblingReachable_adj_of_isSingularBlocking_add_two`.
- **Main Results (Section 3)**:
  - **Theorem 3.1**: `singularPebblingNumber_eq_pebblingNumber` ($\pi_s(G) = \pi(G)$ for every finite graph on $\ge 3$ vertices and every disconnected graph on $2$ vertices), decomposed via `singularPebblingNumber_eq_pebblingNumber_of_not_connected`, `singularPebblingNumber_eq_pebblingNumber_of_two_le_minDegree`, `exists_dist_two_of_degree_eq_one`, `singularPebblingNumber_eq_pebblingNumber_of_three_le_card`, and `singularPebblingNumber_eq_pebblingNumber_of_two_disconnected`.
  - **Example 3.2**: `pebblingNumber_complete_one_of_unique` ($\pi(K_1) = 1$) and `singularPebblingNumber_complete_one_of_unique` ($\pi_s(K_1) = \infty$), plus `Fin 1` specializations.
  - **Example 3.3**: `pebblingNumber_complete_two_of_card` ($\pi(K_2) = 2$) and `singularPebblingNumber_complete_two_of_card` ($\pi_s(K_2) = 3$), plus `Fin 2` specializations.
  - **Small-graph evaluations**: `singularPebblingNumber_small_graphs` across $K_1$, $K_2$, $\overline{K}_2$, $K_3$, and $P_3$ (`pathThreeGraph`, with `pathThreeGraph.minDegree = 1`).

## Module Layout

| File | Contents |
|:--- |:--- |
| `Papers/arxiv_2307_08113/` | Umbrella re-exporting all modules for the paper |
| `Papers/arxiv_2307_08113/SingularPebbling.lean` | Section 1 definitions and Section 2 preliminary facts (Facts 2.1–2.3) |
| `Papers/arxiv_2307_08113/MainResults.lean` | Section 3 results (Theorem 3.1, Examples 3.2–3.3, small-graph evaluations) |
| `## Formalization Notes` | Formalization notes record (`None.`) |
