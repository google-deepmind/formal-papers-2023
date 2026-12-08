# Formalization of `arXiv:2301.10580`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical theory from Stefano Benati, Justo Puerto, Antonio M.
Rodríguez-Chía, and Francisco Temprano, *"A Mathematical Programming approach to Overlapping
community detection by cluster's Shapley value"* (`arXiv:2301.10580v1`, compiled source
`templateArxiv.tex`).

## Formalization Notes

Source checked: `templateArxiv.tex` (`arXiv:2301.10580v1`).

### 1. Subscript discrepancy in the Swap move objective increment (Algorithm 1, `templateArxiv.tex:862`)

- **Compiled location**: Section 3, Algorithm 1 ("Local stability exploration algorithm"), line 20
  (`templateArxiv.tex:862`).
- **Source statement**: For a Swap move $(i, k, i', k', 3)$ exchanging node $i \in S_k$ and node
  $i' \in S_{k'}$ between communities $k$ and $k'$, line 20 writes
  $$
  \delta_{i k i' k' 3}
  = \sum_{\substack{j \in S_{k'} \setminus \{i'\} \\ C_i \cap C_j = \emptyset}} W^*_{ij}
  - \sum_{\substack{j \in S_k \setminus (S_{k'} \cup \{i\}) \\ |C_i \cap C_j| = 1}} W^*_{ij}
  + \sum_{\substack{j \in S_k \setminus \{i\} \\ C_{i'} \cap C_j = \emptyset}} W^*_{ij}
  - \sum_{\substack{j \in S_{k'} \setminus (S_k \cup \{i'\}) \\ |C_{i'} \cap C_j| = 1}} W^*_{ij},
  $$
  using $W^*_{ij}$ instead of $W^*_{i'j}$ in the third and fourth sums (which account for pairs
  incident to $i'$).
- **Counterexample**: Consider $V = \{0, 1, 2, 3\}$, $n_c = 2$, $p = 1$, symmetric weights
  $W^*_{02} = W^*_{13} = 3$, $W^*_{03} = W^*_{12} = 4$, $W^*_{01} = W^*_{23} = -2$ (and $0$ on the
  diagonal), initial communities $S_0 = \{0, 2\}$, $S_1 = \{1, 3\}$, and the swap of $i = 0 \in S_0$
  with $i' = 1 \in S_1$ giving $S'_0 = \{1, 2\}$, $S'_1 = \{0, 3\}$. Both the initial and swapped
  covers satisfy all standing feasibility conditions (covering, no inclusion, $p = 1$, and
  coalition stability). The true objective change is
  $f^*(\Pi') - f^*(\Pi) = (4 + 4) - (3 + 3) = 2$, whereas the literal expression with $W^*_{ij}$
  in all four sums evaluates to $4 - 3 + 3 - 4 = 0$.
  Formalized in `Papers/arxiv_2301_10580/LocalSearch.lean` as
  `Papers.arxiv_2301_10580.swapDeltaSource_ne_true_diff`.
- **Amended formula**: Replacing $W^*_{ij}$ with $W^*_{i'j}$ in the third and fourth sums yields
  the exact objective increment `Papers.arxiv_2301_10580.swapDelta`, proved equal to
  $f^*(\Pi') - f^*(\Pi)$ for every symmetric weight matrix and every swap with $k \neq k'$,
  $i \in S_k \setminus S_{k'}$, and $i' \in S_{k'} \setminus S_k$ in
  `Papers.arxiv_2301_10580.coverObjective_swapMove_sub`.

## Source & Attribution

- **Title**: *A Mathematical Programming approach to Overlapping community detection by cluster's Shapley value*
- **Author(s)**: Stefano Benati, Justo Puerto, Antonio M. Rodríguez-Chía, Francisco Temprano
- **Copyright**: Copyright © 2023 Stefano Benati, Justo Puerto, Antonio M. Rodríguez-Chía, Francisco Temprano (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.10580 (`arXiv:2301.10580v1`); arXiv math.OC
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalized definitions, lemmas, propositions, and theorems are proved under **standard Lean
axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no external axioms or `sorry`s, built
on canonical `SimpleGraph`, `GameTheory.CooperativeGame`, `GameTheory.shapleyValue`, and
`ProbabilityTheory.ConfigurationModel.Configuration` carriers.

Formalized mathematical content covers all theoretical sections of `templateArxiv.tex`:

- **Section 2 (Weighted Graph Community game & stability)**: characteristic function (Equation (1)),
  Shapley value derivation for restricted WGC games, coalition stability (Equation (2)) and
  stricter internal stability (Equation (3)), Jonnalagadda–Kuppusamy weights (Equation (4)),
  convexity for non-negative weights, non-convexity for signed modularity weights (Equations (21)
  and (35)), and the exact MILP formulation `F_{Sh-JK}` (objective in Equation (12) and
  constraints in Equations (5)–(10) and (13)–(19)).
- **Subsection 2.1 (Exact configuration-model probabilities & expected weights)**: stub-matching
  probability (Equation (25)), expected edge count `k_i k_j / (2m - 1)`,
  **Proposition 1** (exact adjacency, common-neighbor, and triangle probabilities in Equations
  (22)–(24)), and **Theorem 1** (expected Jonnalagadda–Kuppusamy edge weights in Equations
  (31)–(32)), together with concrete non-vacuity checks including the 3-node triangle
  configuration model of Figure 2.
- **Subsection 2.2 (Modularity MILP formulations `F_{Sh-Mod}^*` and `F_{Sh-Mod}'`)**: signed
  stability linearization (Equation (37)), continuous-relaxation integrality for `y_{ij}`
  (Equations (39)–(41)), objective (Equation (36)) equivalence with the community-cover objective,
  proper-inclusion invariance, and joint feasibility witnesses.
- **Section 3 (Local Stability Exploration, Algorithm 1)**: exact objective increments for Add
  (`d = 1`), Remove (`d = 2`), and Swap (`d = 3`, with a compiling counterexample to the literal
  `W^*_{ij}` subscript in `templateArxiv.tex:862` and proof of the repaired `W^*_{i'j}` formula;
  see `## Formalization Notes`), plus finite termination of strictly improving LSE local search at
  a local optimum.

**Outside formal proof scope**: Empirical case studies on real networks (Zachary's karate club,
zebra, highland tribes, windsurfers; Figures 1 and 3–8), synthetic computational benchmarks and
statistical evaluation plots (Section 4, Tables 1–4, Figures 9–20), and the randomized overlapping
LFR benchmark graph generator pseudocode (Appendix, Algorithm 2) are computational/empirical
experiments without mathematical theorems to prove.

## Module Map

All declarations live inside `namespace Papers.arxiv_2301_10580` and are re-exported by
`Papers/arxiv_2301_10580/`:

| Module | Main declarations | Source reference |
|:--- |:--- |:--- |
| `Papers/arxiv_2301_10580/Defs.lean` | `wgcGame`, `wgcGameRestrict`, `wgcShapleyPayoff`, `IsStableCoalition`, `IsStrictlyStableCoalition`, `jkWeight`, `newmanModularity`, `newmanModularityWeight`, `pAdjacency`, `pCommonNeighbour`, `pTriangle`, `configJKWeight`, `expectedConfigWeight`, `exactModularityWeight` | Section 2, Subsections 2.1–2.2 (characteristic function, stability, JK and modularity weights, configuration probabilities; Equations (1)–(4), (20)–(24), (35)) |
| `Papers/arxiv_2301_10580/CooperativeGame.lean` | `wgcCharFun_eq_sum_lt`, `shapleyValue_wgcGameRestrict`, `isStableCoalition_iff_two_mul`, `isStrictlyStableCoalition_iff_of_nonneg`, `jkWeight_symm`, `jkWeight_nonneg`, `isConvexGame_wgcGame_of_nonneg`, `isConvexGame_wgcGame_jkWeight`, `not_isConvexGame_wgcGame_of_neg`, `sum_newmanModularityWeight_eq_zero`, `exists_neg_newmanModularityWeight_and_nonconvex` | Section 2 (WGC game, Shapley value, stability, convexity, and modularity weights; `templateArxiv.tex:125–165, 269–274, 302–325`) |
| `Papers/arxiv_2301_10580/ConfigurationModel.lean` | `configProb_stubIndicator_eq`, `expected_edgeCount_eq`, `configProb_adj_eq_pAdjacency`, `configProb_commonNeighbour_eq_pCommonNeighbour`, `configProb_triangle_eq_pTriangle`, `expectedConfigWeight_eq_of_deg_one`, `expectedConfigWeight_eq_of_one_lt_deg`, `expectedConfigWeight_simpleGraph_eq_of_deg_one`, `expectedConfigWeight_simpleGraph_eq_of_one_lt_deg`, `triangle_configModel_example`, `deg_one_configModel_example` | Subsection 2.1: Proposition 1 (adjacency, common-neighbor, and triangle probabilities; Equations (22)–(24)), Theorem 1 (expected JK weights; Equations (31)–(32)), Figure 2 |
| `Papers/arxiv_2301_10580/Formulations.lean` | `z_linearization_iff`, `h_linearization_iff`, `y_linearization_iff`, `quadStability_iff_isStableCoalition`, `linearStabilityJK_iff_isStableCoalition`, `linearStabilityMod_iff_isStableCoalition`, `linearStabilityJK_not_equiv_of_neg`, `nonInclusion_iff`, `no_mutual_inclusion_of_nonInclusion_and_order`, `IsFeasibleShJK`, `IsFeasibleShMod`, `objShJK_eq_sum_wgcCharFun`, `objShMod_eq_coverObjective`, `coverObjective_erase_subset`, `exists_feasibleShJK_example`, `exists_feasibleShMod_example` | Section 2 (`F_{Sh-JK}`, Equations (5)–(10) and (12)–(19)) and Subsection 2.2 (`F_{Sh-Mod}^*`, Equations (36)–(41)) |
| `Papers/arxiv_2301_10580/LocalSearch.lean` | `IsFeasibleCover`, `coverObjective_eq_commIndices`, `coverObjective_addMove_sub`, `coverObjective_removeMove_sub`, `swapDeltaSource`, `swapDelta`, `swapDeltaSource_ne_true_diff`, `coverObjective_swapMove_sub`, `IsLSELocalOptimum`, `lseImprovingStep_wf`, `exists_lseLocalOptimum_reachable`, `exists_lseLocalOptimum_of_feasible` | Section 3, Algorithm 1 ("Local stability exploration algorithm", `templateArxiv.tex:825–892`) |
