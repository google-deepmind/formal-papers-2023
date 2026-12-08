# Gibbs Properties of the Bernoulli Field on Inhomogeneous Trees Under the Removal of Isolated Sites

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`) of *Gibbs properties of the Bernoulli field on inhomogeneous trees under the removal of isolated sites* by Florian Henning, Christof Külske, and Niklas Schubert (`arXiv:2304.03102`).

All declarations in `Papers/arxiv_2304_03102/` live in `namespace Papers.arxiv_2304_03102` and are proved strictly **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero `sorry`s, and zero external megatheorems. Two Section 4 statement discrepancies (Definition 1 part (b) and Definition 2) are documented in `## Formalization Notes` with machine-checked counterexample theorems and amended definitions under standard Lean axioms, enabling full proofs of all downstream results including `thm_nonGibbsGeneral`.

## Formalization Notes

The notes below record statement discrepancies observed while formalizing `main.tex` (`arXiv:2304.03102`, *Gibbs properties of the Bernoulli field on inhomogeneous trees under the removal of isolated sites*, Florian Henning, Christof Külske, Niklas Schubert). Each discrepancy is verified with a formal counterexample and a repaired formalization strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Definition 1 part (b) (`main.tex:1034`) — Leaf-parity vs. parity-saturated cutsets

- **Source text (`main.tex:1034`)**:
  > "A subset $\vec{L} \subset \vec{E}$ is called a type-changing cutset of type $0/1$ iff it is the cutset for a finite subtree $\Lambda \Subset V$ with root $\rho$ such that every leaf of $\Lambda$ has an **even/odd** distance to the root."
- **Note**: Requiring parity only at leaves of $\Lambda$ (vertices of $\Lambda$ having no children in $\Lambda$) does not exclude an internal vertex $x \in \Lambda$ at distance of parity $1 - s$ from $\rho$ having some children inside $\Lambda$ (so $x$ is not a leaf of $\Lambda$) and another child $w \notin \Lambda$. In that situation the outgoing cutset edge $\langle x, w \rangle \in \vec{L}(\Lambda)$ originates at parity $1 - s$ rather than $s$, contradicting the statement in the proof of Lemma 2 (`main.tex:1899`: "all children of $y$ are starting points of cutset edges") and preventing `Λ` from being obtained by pushout operations (`main.tex:1907`).
- **Machine-checked counterexample**: `Papers.arxiv_2304_03102.exists_literalType0_counterexample_of_degree_ge_three` (`Papers/arxiv_2304_03102/CutsetDefs.lean`) constructs, on **every** locally finite tree `(G, ρ)` whose vertices all have degree at least `3` (including `SimpleGraph.regularTree 3`), a finite rooted subtree `Λ` satisfying the literal leaf-parity condition `IsLiteralTypeChangingSubtree hG ρ 0 Λ` (all leaves of `Λ` sit at distance `2`) that nevertheless has an outgoing cutset edge at distance `1`, fails `IsTypeChangingSubtree hG ρ 0 Λ`, and satisfies `∀ n, ¬ PushoutDerives hG ρ 0 n Λ`.
- **Formalization**: Formalize parity saturation `Papers.arxiv_2304_03102.IsTypeChangingSubtree`: every vertex $x \in \Lambda$ with `G.dist o x % 2 ≠ s.val` must include all its children (`hG.childrenFinset o x ⊆ Λ`), equivalently every cutset edge `(x, y) ∈ cutsetEdges hG o Λ` satisfies `G.dist o x % 2 = s.val` (`isTypeChangingSubtree_iff_cutset_parity`). Under this condition, `isTypeChangingSubtree_implies_literal` holds on trees without terminal vertices, and `lem_pushoutAlgorithm`, `pushout_card_and_netReplacements`, `pushoutDerives_card_and_netReplacements_bounds`, `constrainedFirstLayerMeasure_adapted_le`, `prop_wrong_occupied_site`, and `thm_nonGibbsGeneral` all hold unconditionally.

### 2. Definition 2 (`main.tex:1794–1796`) — Product vs. sum for pushout cutset-edge count

- **Source text (`main.tex:1795`)**:
  > "Here, $\Vec{L}'$ emerges by removing the cutset edge $\langle x,y \rangle$ from $\Vec{L}$ and replacing it by the $\prod_{i=1}^{d} d_{z_i}$ edges $\langle z_i,v_{ij} \rangle$ (see Figure 4(b))."
- **Note**: For distinct children $z_1, \dots, z_d$ of $y$, the sets of edges $\{\langle z_i, v_{ij}\rangle : 1 \le j \le d_{z_i}\}$ are pairwise disjoint, so pushing out $\langle x, y \rangle$ adds the **sum** $\sum_{i=1}^d d_{z_i}$ of edges rather than the product $\prod_{i=1}^d d_{z_i}$.
- **Machine-checked counterexample**: `Papers.arxiv_2304_03102.exists_pushout_cutsetEdges_prod_ne` (`Papers/arxiv_2304_03102/PushoutBounds.lean`) instantiates the `4`-regular Cayley tree `SimpleGraph.regularTree 4` (every vertex has degree `4 ∈ [3, 4]`), takes the initial type-`0` cutset `Λ₀ = {ρ}` (`4` outgoing cutset edges), and pushes out any root child `y` (`3` children, each with `3` children). The resulting cutset has `4 - 1 + (3 + 3 + 3) = 12` cutset edges, whereas the printed product formula gives `4 - 1 + 3 * 3 * 3 = 30 ≠ 12`.
- **Formalization**: `Papers.arxiv_2304_03102.pushout_cutsetEdges_card` proves the exact additive edge count `(cutsetEdges hG o (pushoutSubtree hG o Λ y)).card + 1 = (cutsetEdges hG o Λ).card + ∑ z ∈ hG.childrenFinset o y, (hG.childrenFinset o z).card`. All downstream pushout bounds (Lemma 3 and Equation (4.4)) use interior vertex counts and net replacements (`pushout_card_and_netReplacements`), which are unaffected by this edge-count typo.

## Source & Attribution

- **Title**: *Gibbs Properties of the Bernoulli field on inhomogeneous trees under the removal of isolated sites*
- **Author(s)**: Florian Henning, Christof Külske, Niklas Schubert
- **Copyright**: Copyright © 2023 Florian Henning, Christof Külske, Niklas Schubert (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.03102 (`arXiv:2304.03102v2`); DOI: https://doi.org/10.61102/1024-2953-mprf.2023.29.5.002; Markov Processes Relat. Fields, Vol. 29, Issue 5, pp. 641-659 (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Summary

Given a locally finite tree $G = (V, E)$ (automatically countably infinite when every vertex has degree at least $3$) with bounded vertex degrees $3 \le \deg_G(x) \le d_{\max} + 1$ ($2 \le d_{\max}$), let $\mu_p = \mathrm{Ber}(p)^{\otimes V}$ be the i.i.d. Bernoulli-$p$ field on $\{0,1\}^V$ and let $T : \{0,1\}^V \to \{0,1\}^V$ remove all isolated occupied sites:

$$(T\omega)_x = \begin{cases} 1 & \text{if } \omega_x = 1 \text{ and } \exists y \sim x,\ \omega_y = 1, \\ 0 & \text{otherwise.} \end{cases}$$

Writing $\Omega' = T(\Omega)$ and $\mu'_p = \mu_p \circ T^{-1}$ for the transformed second-layer measure, the formalization proves explicit thresholds

$$0 < p_1(d_{\max}) := \frac{1}{2(d_{\max}+1)} \le \frac{1}{2} < p_2(d_{\max}) := 1 - \frac{1}{4(d_{\max}+1)^{2(d_{\max}+1)} + 1} < 1$$

such that:

1. **Small-$p$ Gibbsian regime** (`p ∈ (0, p1Threshold dMax)`): `secondLayerMeasure G p` is quasilocally Gibbs on `secondLayerSpace G` via finite-volume conditional kernels `approxVolKernel`, single-site Dobrushin contraction (`abs_integral_sub_integral_le_of_eq_siteKernel_on_finset_of_cylinderEvents`), and weak-$*$ convergence to a quasilocal Georgii specification `limVolKernel`.
2. **Large-$p$ non-Gibbsian regime** (`p ∈ (p2Threshold dMax, 1)`): the all-zero configuration $0' \in \Omega'$ is an essential discontinuity for any Georgii specification compatible with $\mu'_p$, established via the exact two-layer conditional ratio (`relation_first_second_layer`), uniform positive lower bound (`bR_ge_const`), and Peierls cutset spin-flipping estimates (`prop_wrong_occupied_site`) on parity-saturated type-changing cutsets (`IsTypeChangingSubtree`, `lem_pushoutAlgorithm`).

## Module Layout

### Paper Modules (`Papers.arxiv_2304_03102`)

- [Papers/arxiv_2304_03102/](Papers/arxiv_2304_03102/) — Root module exporting all paper modules.
- [Model.lean](Papers/arxiv_2304_03102/Model.lean) — Tree degree/ball bounds (`countable_of_boundedTree`, `infinite_of_degree_ge_three`, `dMin`, `card_ballFinset_two_le`), `bernoulliField`, `removeIsolated`, `secondLayerSpace`, `secondLayerMeasure`, alternating ground states `groundState0`/`groundState1`, `omegaStar`, `constrainedFirstLayerMeasure`, and `constrainedPartition`.
- [SmallPKernels.lean](Papers/arxiv_2304_03102/SmallPKernels.lean) — Threshold `p1Threshold`, tree-ball/cylinder-event lemmas, and finite-volume conditional kernels `approxVolKernel`.
- [SmallPSiteKernel.lean](Papers/arxiv_2304_03102/SmallPSiteKernel.lean) — Decoupled conditioning measure `baseCondMeasure` and four-branch single-site kernel `baseSiteKernel` with Dobrushin contraction and site-DLR identity.
- [SmallPComparison.lean](Papers/arxiv_2304_03102/SmallPComparison.lean) — Decoupling numerator/denominator estimates and exponential Dobrushin Lyapunov bound `approxVolKernel_integral_sub_le`.
- [SmallPLimit.lean](Papers/arxiv_2304_03102/SmallPLimit.lean) — Weak-$*$ limit specification `limVolKernel`, Georgii specification verification, and `smallP_quasilocallyGibbs` (Theorem 1(a)).
- [TwoLayerEvents.lean](Papers/arxiv_2304_03102/TwoLayerEvents.lean) — Second-layer cylinder events (`twoBallEvent`, `zeroOneShellEvent`, `zeroBandEvent`), measurability, and positivity.
- [TwoLayerBridge.lean](Papers/arxiv_2304_03102/TwoLayerBridge.lean) — First/second-layer measure relation (`relation_first_second_layer`, `relation_first_second_layer_twoShell`).
- [NonGibbsCriteria.lean](Papers/arxiv_2304_03102/NonGibbsCriteria.lean) — Extremal bounds `aR`/`bR`, DLR sandwiches, Appendix lower bound `bR_ge_const`, quasilocal limit `tendsto_aR_div_bR_eq_one`, and `not_isQuasilocallyGibbsOn_of_firstLayer_bound`.
- [CutsetDefs.lean](Papers/arxiv_2304_03102/CutsetDefs.lean) — Literal (`IsLiteralTypeChangingSubtree`) vs. repaired parity-saturated (`IsTypeChangingSubtree`) cutsets, `exists_literalType0_counterexample_of_degree_ge_three`, `IsAdaptedToCutset`, `pushoutSubtree`, and `lem_pushoutAlgorithm`.
- [PushoutBounds.lean](Papers/arxiv_2304_03102/PushoutBounds.lean) — `netReplacements`, repaired `pushout_cutsetEdges_card`, counterexample `exists_pushout_cutsetEdges_prod_ne`, `pushout_card_and_netReplacements`, `pushoutDerives_card_and_netReplacements_bounds`, `card_connectedFinset_eq_edgeCard_add_one`, and `card_pushoutDerives_le`.
- [Peierls.lean](Papers/arxiv_2304_03102/Peierls.lean) — Cutset extraction, Peierls spin-flipping bound `constrainedFirstLayerMeasure_adapted_le`, `p2Threshold`, `epsilonCutset`, `tendsto_epsilonCutset`, and `prop_wrong_occupied_site` / `prop_wrong_occupied_site_sSup`.
- [MainTheorem.lean](Papers/arxiv_2304_03102/MainTheorem.lean) — `thm_nonGibbsGeneral`, `thm_nonGibbsGeneral_explicit`, `thm_nonGibbsGeneral_uniform`, and concrete non-vacuity witness `regularTree_three_nonGibbs_witness` on `SimpleGraph.regularTree 3`.

### Reusable Shared Modules (`PaperLib/`)

- [PaperLib/Combinatorics/SimpleGraph/ConnectedSubgraphEntropy.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SimpleGraph/ConnectedSubgraphEntropy.lean) — Friedli–Velenik Lemma 3.38: depth-first closed spanning walks and exponential bounds (`≤ D ^ (2 * k)` and `≤ D ^ (2 * M)`) on rooted finite connected subgraphs and vertex subsets in bounded-degree locally finite graphs.
- [PaperLib/Probability/StatisticalMechanics/QuasilocalSpecification.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/StatisticalMechanics/QuasilocalSpecification.lean) — Georgii specifications on configuration subsets (`IsProperVolKernelOn`, `IsConsistentVolKernelOn`, `IsExteriorMeasurableVolKernelOn`, `IsSpecificationOn`, `IsQuasilocalVolKernelOn`, `IsVolDLRCompatibleOn`, `IsQuasilocallyGibbsOn`) and finite-range infinite-volume Dobrushin comparison (`abs_integral_sub_integral_le_of_eq_siteKernel_on_finset_of_cylinderEvents`).

## Source Correspondence

| Source item (`main.tex`) | Lean declaration(s) | Notes |
|:--- |:--- |:--- |
| Equation (2.2) (L199) | `removeIsolated`, `removeIsolatedMap` | Deterministic non-isolation projection |
| Theorem 1 (L814) | `thm_nonGibbsGeneral`, `thm_nonGibbsGeneral_explicit`, `thm_nonGibbsGeneral_uniform`, `smallP_quasilocallyGibbs`, `largeP_not_quasilocallyGibbs` | Countability and infiniteness derived in `countable_and_infinite_of_tree_degree_ge_three` |
| Equation (3.1) (L843) | `groundState0`, `groundState1` | Alternating checkerboard configurations |
| Proposition 1 (L866) | `prop_wrong_occupied_site`, `prop_wrong_occupied_site_sSup`, `tendsto_epsilonCutset` | Uniform & `sSup` bounds on `B_2(ρ)` |
| Lemma 1 / Equation (3.2) (L980) | `relation_first_second_layer`, `relation_first_second_layer_twoShell` | Exact ratio for $R \ge 1$ |
| Remark 2 (L1014) & Appendix (L1968) | `bR_ge_const` | Uniform positive constant independent of `R`, `γ` |
| Definition 1 (L1030) | `IsLiteralTypeChangingSubtree`, `IsTypeChangingSubtree`, `cutsetEdges`, `cutsetBdy`, `cutsetClosure`, `IsAdaptedToCutset` | Part (b) repaired; see `## Formalization Notes` |
| Definition 2 (L1794) | `initialCutsetSubtree`, `pushoutSubtree`, `pushout_cutsetEdges_card` | Product-to-sum typo repaired; see `## Formalization Notes` |
| Lemma 2 (L1889) | `PushoutDerives`, `lem_pushoutAlgorithm` | Characterization of repaired cutsets |
| Section 4 remark on pushout quantities (L1907) | `netReplacements`, `pushout_card_and_netReplacements` | Interior cardinality & net replacement increments |
| Lemma 3 (L1915) | `pushoutDerives_card_le`, `pushoutDerives_card_and_netReplacements_bounds` | Linear bounds in pushout steps `n + s` |
| Lemma 4 (L1932) | `SimpleGraph.ncard_connectedSubgraph_le` (`PaperLib`) | Proved from first principles via spanning walks |
| Section 4 remark on edges and bonds (L1941) | `card_connectedFinset_eq_edgeCard_add_one` | Finite tree identity $\|W\| = \|E(G[W])\| + 1$ |
| Equation (4.4) (L1946) | `card_pushoutDerives_le` | Exponential bound on `n`-step pushout subtrees |

## Non-Vacuity Verification

- `regularTree_three_tree_hypotheses` and `regularTree_three_nonGibbs_witness` verify all hypotheses and conclusions of `thm_nonGibbsGeneral` on the `3`-regular Cayley tree `SimpleGraph.regularTree 3` (`dMax = 2`), exhibiting quasilocal Gibbsness at $p = 1/12$ and non-Gibbsianness at $p = 2999/3000$.
- `exists_literalType0_counterexample_of_degree_ge_three` (any locally finite tree with minimum degree $\ge 3$) and `exists_pushout_cutsetEdges_prod_ne` (`SimpleGraph.regularTree 4`) witness both Section 4 formalization notes on genuine intended-domain trees.
