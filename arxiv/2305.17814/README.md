# Formalization of `arXiv:2305.17814`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Richard Brewster, Kieka Mynhardt, and Laura Teshima,
*"The Realizability of Theta Graphs as Reconfiguration Graphs of Minimum Independent Dominating
Sets"* (`arXiv:2305.17814`).

All proofs are verified under **standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`) with zero `sorry`s and zero external axioms. Every sound theorem, proposition,
lemma, corollary, and construction of Sections 3–7 is formalized, including the complete
characterization of $i$-graph realizable theta graphs (Theorem 5.3), the characterization of line
graphs and claw-free $i$-graphs (Theorem 4.2 and Corollary 4.3), the sharp repair of Observation
5.1 (missing no-universal-vertex hypothesis), and the $i$-graph half plus sharp repair of Theorem
7.5. The literal $\alpha$-graph half of Theorem 7.5 is formally **refuted** by an explicit
14-vertex cubic $3$-connected bipartite planar counterexample (see
[Formalization Notes](#formalization-notes)).

## Source & Attribution

- **Title**: *The Realizability of Theta Graphs as Reconfiguration Graphs of Minimum Independent Dominating Sets*
- **Author(s)**: Richard Brewster, Kieka Mynhardt, Laura Teshima
- **Copyright**: Copyright © 2023 Richard Brewster, Kieka Mynhardt, Laura Teshima (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.17814 (`arXiv:2305.17814v1`); arXiv math.CO
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live in `namespace Papers.arxiv_2305_17814` and are re-exported by
`Papers/arxiv_2305_17814/`.

| Module | Paper Section(s) | Key Contents |
| --- | --- | --- |
| `Defs.lean` | §§2, 5 | `SlideAdj`, `ISet`, `iGraph`, `AlphaSet`, `alphaGraph`, `IsIGraph`, `IsAlphaGraph`, `privateNbr`, `extPrivateNbr`, `theta3`, `fanGraph`, `houseGraph`, `kappaGraph`, `nonThetaNonIGraph`, complement-triangle bridge |
| `PreviousResults.lean` | §3 | `obs_i_edge`, `obs_i_dist`, `lem_i_claw`, `obs_i_d2`, `lem_i_K1m`, `prop_i_C4struct`, `prop_i_diamond`, `prop_i_house`, `lem_i_cliqueRep`, `lem_i_inducedI`, `coro_i_notInduced` |
| `LineAndClawFree.lean` | §§4, 5, 5.1 | `lem_c_lineK3`, `thm_c_line`, `coro_c_clawfree`, `obs_i_eq_two_counterexample`, `obs_c_i3`, `obs_clique_four_no_iset`, `isIGraph_cycleGraph`, `lem_c_thet12k` |
| `ThetaWheelAndOne.lean` | §5.1 | `lem_c_wheel`, `lem_c_fan`, `seedCompl1kl`, `lem_c_thet1kl`, `isIGraph_theta3_one_of_three_le`, `isAlphaGraph_theta3_one_of_three_le` |
| `ThetaSmallCases.lean` | §§5.2–5.4 | `lem_c_thet244`, `lem_c_thet334`, `lem_c_thet335`, `lem_c_thet344`, `lem_c_thet355`, `lem_c_thet444`, `lem_c_thetjk5` |
| `ThetaFamilyGeneral.lean` | §§5.2–5.4 | `wheelPathCompl`, `lem_c_thet22l_ge_six`, `lem_c_thet23l_ge_six`, `lem_c_thet2kl`, `lem_c_thet33k`, `lem_c_thetjkl` |
| `ThetaFamilySpecial.lean` | §§5.2–5.3 | `seedCompl225`, `seedCompl2k5`, `lem_c_thet22l`, `lem_c_thet23k`, `lem_c_thet2k5`, `seedCompl34l`, `lem_c_thet34k` |
| `NonIGraphs.lean` | §§5, 6, 7.1 | `prop_c_thet224`, `prop_c_thet233`, `prop_c_thet234`, `prop_c_thet333`, `prop_c_nonThetnonI`, Main Theorem 5.3 (`thm_c_thetas`, `thm_c_thetas_of_isThetaParams`) |
| `PlanarDuality.lean` | §7.2 | `thm_c_ref_cub3con`, `thm_c_ref_3col`, `thm_c_ref_maxPlan`, `thm_c_3con_isIGraph`, `thm_c_3con_isAlphaGraph_repaired` |
| `PlanarDisproof.lean` | §7.2 | `counterexample14Graph`, `alphaGraph_Q3_minus_v_common_neighbor`, `not_isAlphaGraph_counterexample14Graph`, `thm_c_3con_alpha_disproof`, `thm_c_3con_hypotheses_nonvacuous` |

## Notes on Scope & Source Reading

- **Axioms**: Every declaration in `Papers.arxiv_2305_17814` depends solely on standard Lean
  axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Compiled source**: `Thetas.tex` (with `\input{LTthesisCmd.tex}`);
  the other `.tex` files in `arXiv:2305.17814` are un-`\input`ed companion thesis
  files and are not part of the compiled preprint.
- **Figure-clarified edge in `con:c:thet33k`**: The prose of Construction `con:c:thet33k`
  (`Thetas.tex:2490`) omits edge $w_2 v_1$, which is explicitly drawn in Figures `fig:c:thet336`
  and `fig:c:thet33k`; `wheelPathCompl 3 3 l` follows the figures.
- **Section 8 (Open Problems)**: Section 8 lists open research questions (`Thetas.tex:4052-4105`),
  which are not theorem claims.

## Formalization Notes

Source: Richard Brewster, Kieka Mynhardt, and Laura Teshima, *"The Realizability of Theta Graphs as
Reconfiguration Graphs of Minimum Independent Dominating Sets"*, `arXiv:2305.17814` (compiled source
`Thetas.tex`).

### 1. Observation 5.1 (`obs:c:i3`, `Thetas.tex:520-522`, `arXiv:2305.17814`) — Missing Hypothesis

- **Compiled statement**: *"A graph $G$ has $i(G) = 2$ if and only if $\overline{G}$ is nonempty and
  has an edge that does not lie on a triangle."*
- **Discrepancy**: The reverse direction fails when $G$ has a universal vertex (equivalently, when
  $\overline{G}$ has an isolated vertex), in which case $i(G) = 1$ even if $\overline{G}$ has an
  edge not lying on any triangle. For example, for $G = P_3$ (`pathGraph 3`), the complement
  $\overline{P_3} \cong K_2 \sqcup K_1$ is nonempty and has the edge $\{0, 2\}$ not lying on any
  triangle, yet $i(P_3) = 1 \neq 2$.
- **Formalization**:
  - Counterexample: `Papers.arxiv_2305_17814.obs_i_eq_two_counterexample`
    (`Papers/arxiv_2305_17814/LineAndClawFree.lean`).
  - Sharp repair: `Papers.arxiv_2305_17814.obs_c_i3`
    (`Papers/arxiv_2305_17814/LineAndClawFree.lean`), which adds the exact missing hypothesis that
    $G$ has no universal vertex ($\forall v \in V(G),\, \exists u \neq v,\, u \not\sim_G v$).
  - All downstream constructions in Section 5 satisfy this hypothesis and are formalized in full.

### 2. Theorem 7.5 (`thm:c:3con`, `Thetas.tex:4025-4027`, `arXiv:2305.17814`) — Refuted $\alpha$-Graph Half

- **Compiled statement**: *"Every cubic $3$-connected bipartite planar graph is an $i$-graph and an
  $\alpha$-graph."*
- **Discrepancy**:
  - The **$i$-graph half is true** and formalized as
    `Papers.arxiv_2305_17814.thm_c_3con_isIGraph` (`Papers/arxiv_2305_17814/PlanarDuality.lean`).
  - The **$\alpha$-graph half is false** in general. In the proof (`Thetas.tex:4047`), the dual
    $G^*$ is a $3$-colorable maximal planar graph whose complement $H = \overline{G^*}$ has
    $i(H) = \alpha(H) = 3$, so $\mathscr{I}(H) \cong \mathscr{A}(H)$ contains $G$ as an induced
    subgraph corresponding to the facial triangles of $G^*$. To eliminate extra vertices arising
    from non-facial (separating) triangles of $G^*$, the proof invokes the Deletion Lemma
    (`lem:i:inducedI`). While every nonempty induced subgraph of an $i$-graph is an $i$-graph, the
    analogous deletion property does not hold for $\alpha$-graphs.
  - **Counterexample**: Let $G_{14}$ (`Papers.arxiv_2305_17814.counterexample14Graph`) be the
    14-vertex graph formed by taking two copies of $Q_3 - v$ (each on 7 vertices) and joining their
    three degree-2 vertices by a planar 3-edge matching. Then $G_{14}$ is cubic
    (`counterexample14Graph_isRegularOfDegree_three`), $3$-vertex-connected
    (`counterexample14Graph_isVertexConnected_three`), bipartite
    (`counterexample14Graph_isBipartite`), and planar (`counterexample14Graph_isWagnerPlanar`,
    witnessed by an explicit genus-0 rotation system with 14 vertices, 21 edges, and 9 faces: six
    4-cycles and three 6-cycles). However, in any $\alpha$-graph $\mathscr{A}(H)$, an induced copy
    of $Q_3 - v$ forces the three degree-2 vertices to have a common neighbour completing $Q_3$
    (`alphaGraph_Q3_minus_v_common_neighbor`), whereas the three degree-2 vertices of each $Q_3 - v$
    in $G_{14}$ have no common neighbour. Thus $G_{14}$ is not an $\alpha$-graph
    (`not_isAlphaGraph_counterexample14Graph`).
- **Formalization**:
  - Public disproof (standard Lean axioms only):
    `Papers.arxiv_2305_17814.thm_c_3con_alpha_disproof`
    (`Papers/arxiv_2305_17814/PlanarDisproof.lean`).
  - Public non-vacuity of the standing hypotheses:
    `Papers.arxiv_2305_17814.thm_c_3con_hypotheses_nonvacuous`
    (`Papers/arxiv_2305_17814/PlanarDisproof.lean`).
  - True $i$-graph half: `Papers.arxiv_2305_17814.thm_c_3con_isIGraph`
    (`Papers/arxiv_2305_17814/PlanarDuality.lean`).
  - Sharp repair for the $\alpha$-graph half:
    `Papers.arxiv_2305_17814.thm_c_3con_isAlphaGraph_repaired`
    (`Papers/arxiv_2305_17814/PlanarDuality.lean`), proving that if the planar dual $G^*$ has no
    separating (non-facial) triangles, then $G \cong \mathscr{A}(\overline{G^*})$ is both an
    $\alpha$-graph and an $i$-graph.
  - Downstream results not formalized (depend on refuted Theorem 7.5): None.
