# Longer cycles in vertex transitive graphs (`arXiv:2302.04255`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Matt DeVos, *Longer cycles in vertex transitive graphs*
(`arXiv:2302.04255`). Every compiled theorem and lemma in `main.tex`
is proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)
inside `namespace Papers.arxiv_2302_04255`, using canonical `Mathlib`, `TauCeti`, and
`PaperLib` graph-theory carriers (`SimpleGraph`, `SimpleGraph.Walk`, `SimpleGraph.Walk.IsCycle`,
`SimpleGraph.IsVertexConnected`, `SimpleGraph.IsVertexTransitive`, `SimpleGraph.HasCycleOfLength`,
`SimpleGraph.circumference`, and Menger's theorem `SimpleGraph.exists_paths_setSeparator_card_eq`).

## Result Correspondence

| Paper item (`main.tex`) | Lean declaration (`Papers.arxiv_2302_04255.*`) | Module |
| --- | --- | --- |
| Theorem 1 (Babai, L75–78, L95) | `babai_theorem`, `sqrt_three_mul_natCard_le_circumference`, `three_mul_natCard_le_circumference_sq_of_isVertexTransitive` | `LongestCycleHitting` |
| Lemma 2 (`\label{thelemma}`, L84–91) | `card_mul_card_ge_of_forall_inter_smul_ge`, `card_mul_card_ge_of_forall_inter_inv_smul_ge`, `ncard_mul_ncard_ge_of_forall_inter_smul_ge` | `DoubleCounting` |
| Hitting-set bound (L93) | `mul_natCard_le_card_mul_circumference_of_isLongestCycleHittingSet`, `div_le_circumference_of_isLongestCycleHittingSet` | `DoubleCounting` |
| Mader–Watkins dichotomy (L95) | `isVertexConnected_three_or_regular_two_of_isVertexTransitive`, `isVertexConnected_three_or_circumference_eq_natCard_of_isVertexTransitive` | `VertexTransitiveConnectivity` |
| 2-connectivity of connected vertex-transitive graphs (L114) | `isVertexConnected_two_of_isVertexTransitive` | `VertexTransitiveConnectivity` |
| Longest-cycle intersection in 2-/3-connected graphs (L95, L104) | `two_le_card_inter_of_isVertexConnected_two`, `nonempty_inter_of_isVertexConnected_two`, `three_le_card_inter_of_isVertexConnected_three` | `LongestCycleHitting` |
| Lemma 3 (L99–105) | `exists_hittingSet_card_le_sq_add` | `LongestCycleHitting` |
| Theorem 4 (L109–115) | `main_theorem`, `main_theorem_eps`, `exists_cycle_length_ge_one_sub_rpow_mul_rpow`, `one_sub_rpow_mul_rpow_le_circumference`, `natCard_cube_le_circumference_pow_five_add` | `MainTheorem` |

## Module Map

- `Papers/arxiv_2302_04255/`: root umbrella importing all five modules.
- `Papers/arxiv_2302_04255/DoubleCounting.lean`: Lemma 2 via double counting on
  $S = \{(g, y) \in G \times V \mid y \in B \cap g \cdot C\}$ and the Orbit–Stabilizer Theorem,
  automorphism-group action on `SimpleGraph V`, longest-cycle hitting sets, and the bound
  $|B| \cdot c(X) \ge k |V|$.
- `Papers/arxiv_2302_04255/VertexTransitiveConnectivity.lean`: spanning-tree maximum-distance leaf
  non-cut-vertex argument for $2$-connectivity, Hamiltonicity of finite connected $2$-regular
  graphs, and a self-contained proof of the Mader–Watkins dichotomy for finite connected
  vertex-transitive graphs.
- `Papers/arxiv_2302_04255/CycleRerouting.lean`: cycle rotation and arc decomposition,
  four-segment cycle gluing, two-path avoiding-arc rerouting, predecessor-anchor mapping for
  components of $C \setminus I$, and single-path rerouting for $|V(C_1) \cap V(C_2)| = 2$.
- `Papers/arxiv_2302_04255/LongestCycleHitting.lean`: Menger-based proofs that any two longest
  cycles intersect in $\ge 2$ (resp. $\ge 3$) vertices in a $2$-connected (resp. $3$-connected)
  graph, Babai's $\sqrt{3n}$ theorem (Theorem 1), and Lemma 3's $(k^2 + k)$-vertex hitting set.
- `Papers/arxiv_2302_04255/MainTheorem.lean`: the minimum-intersection tradeoff
  $c(X) \ge \max\{\sqrt{kn}, n/(k^2+k)\}$, the eliminated polynomial bound
  $n^3 \le c(X)^5 + n c(X)^3$, the explicit universal bound $(1 - n^{-1/5}) n^{3/5} \le c(X)$,
  both $o(1)$-function and $\varepsilon$-$N$ forms of Theorem 4, and non-vacuity / formalization note
  witnesses.

## Scope

- Every theorem in `Papers/arxiv_2302_04255/` is proved unconditionally under standard Lean
  axioms (`propext`, `Classical.choice`, `Quot.sound`) with no external axioms or unproven
  hypotheses.
- A minor vertex-vs-edge-count typo in the proof text of Lemma 3 (`main.tex:104`) is documented in
  `## Formalization Notes`; it does not affect the statement of Lemma 3 or Theorem 4.

## Formalization Notes

1. **Proof of Lemma 3 (`main.tex:104`, `arXiv:2302.04255`) — vertex count vs. edge length in the two-path cycle rerouting identity**:
   - **Printed formula**: The proof states that the two rerouted cycles $C_1', C_2'$ formed from $C_1, C_2$ and two internally disjoint paths $P, P'$ between components $H_1 \subseteq C_1 \setminus V(C_2)$ and $H_2 \subseteq C_2 \setminus V(C_1)$ satisfy
     $$|V(C_1')| + |V(C_2')| = |V(C_1)| + |V(C_2)| + 2|V(P)| + 2|V(P')|.$$
   - **Note**: Because the endpoints of $P$ and $P'$ already lie in $V(C_1) \cup V(C_2)$ and every simple path $P$ satisfies $|V(P)| = |E(P)| + 1$, the actual sum of vertex counts (equivalently edge lengths) of $C_1'$ and $C_2'$ is
     $$|V(C_1')| + |V(C_2')| = |V(C_1)| + |V(C_2)| + 2|E(P)| + 2|E(P')| = |V(C_1)| + |V(C_2)| + 2|V(P)| + 2|V(P')| - 4,$$
     differing by $4$ from the printed right-hand side.
   - **Formal verification**:
     - Exact amended identity: `Papers.arxiv_2302_04255.exists_two_cycles_of_two_paths_rerouting` (`Papers/arxiv_2302_04255/CycleRerouting.lean`).
     - General off-by-4 discrepancy: `Papers.arxiv_2302_04255.two_path_rerouting_vertex_vs_edge_discrepancy` (`Papers/arxiv_2302_04255/CycleRerouting.lean`).
     - Concrete 5-vertex witness (two triangles $(0,1,2)$ and $(0,3,4)$ joined by single-edge paths $P=(1,3)$ and $P'=(2,4)$, where $|V(C_1')| + |V(C_2')| = 10 \ne 14$): `Papers.arxiv_2302_04255.erratum_lemma3_rerouting_sum_witness` (`Papers/arxiv_2302_04255/MainTheorem.lean`).
   - **Impact on paper results**: None. Because $P$ and $P'$ connect the disjoint sets $V(C_1) \setminus V(C_2)$ and $V(C_2) \setminus V(C_1)$, each has edge length $|E(P)| \ge 1$, so $2|E(P)| + 2|E(P')| \ge 4 > 0$ still contradicts the maximality of $C_1$ and $C_2$. Lemma 3 (`exists_hittingSet_card_le_sq_add`) and Theorem 4 (`main_theorem`) hold verbatim as stated.

## Source & Attribution

- **Title**: *Longer cycles in vertex transitive graphs*
- **Author(s)**: Matt DeVos
- **Copyright**: Copyright © 2023 Matt DeVos (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.04255 (`arXiv:2302.04255v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
