# Formalization of `arXiv:2304.06407`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of **Graph-theoretic insights on the constructability of complex entangled states** by L. Sunil Chandran and Rishikesh Gajjala (`arXiv:2304.06407`), proved completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external axioms.

## Source & Attribution

- **Title**: *Graph-theoretic insights on the constructability of complex entangled states*
- **Author(s)**: L. Sunil Chandran, Rishikesh Gajjala
- **Copyright**: Copyright © 2023 L. Sunil Chandran and Rishikesh Gajjala (retained by the authors under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2304.06407 (`arXiv:2304.06407`); DOI: https://doi.org/10.22331/q-2024-07-03-1396
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

The paper studies simple edge-colored, edge-weighted graphs representing quantum optical experiments for generating high-dimensional multi-particle GHZ states, allowing both **bi-chromatic edges** (whose two half-edges carry distinct natural-number colors) and **complex nonzero edge weights** (allowing destructive interference). The main theorem proves that no valid simple experiment graph on $n > 4$ vertices can achieve dimension $\mu(G) \ge n / \sqrt{2}$, even when bi-chromatic edges and destructive interference are permitted.

Every definition, conjecture statement, observation, lemma, and theorem in the compiled source `main.tex` is formalized in `namespace Papers.arxiv_2304_06407`:

- **`Papers/arxiv_2304_06407/Defs.lean`**: Core definitions (`ExperimentGraph`, `colorAt`, `IsMonoEdgeOfColor`, `IsMonochromaticEdge`, `IsBichromaticEdge`, `colorDegree`, `IsPerfectMatching`, `matchingWeight`, `InducesColoring`, `IsFeasibleColoring`, `coloringWeight`, `IsValid`, `dimension`, `IsEdgeMinimum`, `IsMatchingCovered`, `IsColorIsolated`, `QuantumConjecture`) and vertex-reindexing invariance. Reuses Mathlib's `SimpleGraph`, `SimpleGraph.Dart`, `SimpleGraph.Subgraph.IsPerfectMatching`, and `PaperLib`'s `Graph.IsMonochromaticColoring` (`PaperLib.Combinatorics.SimpleGraph.Ghz.Basic`).
- **`Papers/arxiv_2304_06407/EdgePruning.lean`**: Section 3 — matching-coveredness of edge-minimum valid experiment graphs, existence of incident monochromatic edges, half-edge color feasibility in edge-minimum graphs, vertex-pruning validity, and the color-isolated edge lemma.
- **`Papers/arxiv_2304_06407/LargeMatching.lean`**: Section 4.2 and the vertex partition $R \cup U$ — lower bound on color-degree-1 colors, lower bound on total color-isolated edges, averaging existence of a large monochromatic isolated matching, size bounds on $|R|$ and $|U|$, and $|R| \ge 4$ when $n > 4$ and $\mu > n / \sqrt{2}$.
- **`Papers/arxiv_2304_06407/SparseSubgraph.lean`**: Section 4.3 and Theorem 1 — construction of the representative sparse graph $\chi = \chi_u \cup \chi_v$, the sum bound $2\mu \le 2|U| + |E(\chi)| + 1$, the coloring-weight ratio identity, the cross-edge bound, $|E(\chi)| \le |R| - 1$, and the main theorem $\mu(G) < n / \sqrt{2}$ (`not_dimension_ge_div_sqrt_two`).
- **`Papers/arxiv_2304_06407/Examples.lean`**: Concrete intended-domain witnesses and upstream bridge:
  - `figureOneGraph` (Figure 1): 6-vertex valid experiment graph with genuine bi-chromatic edges (`s(3, 5)`, `s(2, 4)`), destructive interference `(-1) + 1 = 0` on the feasible non-monochromatic coloring `111001`, and `dimension = 2`.
  - `cycleSixGraph`: 6-vertex edge-minimum valid experiment graph with `dimension = 2` and `edgeCount = 6`, establishing joint non-vacuity of all standing hypotheses in Sections 3 and 4.
  - `completeFourGraph`: 4-vertex valid experiment graph ($K_4$) with `dimension = 3 ≥ 4 / √2`, proving that the hypothesis $n > 4$ in Theorem 1 is sharp.
  - `simpleGraph_matchingIndex_lt_div_sqrt_two`: bridge corollary applying Theorem 1 to `SimpleGraph.matchingIndex` from `PaperLib.Combinatorics.SimpleGraph.Ghz.Basic`.
- **`Papers/arxiv_2304_06407/`**: Package root re-exporting all five submodules.

## Statement Correspondence (`main.tex` to Lean 4)

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2304_06407.*`) |
| :--- | :--- |
| Definition 1 (`main.tex:171-173`): matching weight $w(P)$ | `ExperimentGraph.matchingWeight` |
| Definition 2 (`main.tex:177-179`): coloring weight $w(vc)$ | `ExperimentGraph.coloringWeight` |
| Definition 3 (`main.tex:182-188`): valid experiment graph | `ExperimentGraph.IsValid` |
| Definition 4 (`main.tex:194-196`): dimension $\mu(G)$ | `ExperimentGraph.dimension` |
| Conjecture 1 (`\label{quantumconjecture}`, `main.tex:211-214`) | `QuantumConjecture`, `quantumConjecture_iff_forall` |
| Theorem 1 (`\label{main_thm}`, `main.tex:221-224`, `198`) | `ExperimentGraph.not_dimension_ge_div_sqrt_two`, `dimension_lt_div_sqrt_two`, `dimension_le_div_sqrt_two` |
| Observation (`main.tex:239-244`): edge-minimum $\Rightarrow$ matching covered | `ExperimentGraph.isEdgeMinimum_isMatchingCovered` |
| Observation (`\label{obs:monoedge}`, `main.tex:247-253`) | `ExperimentGraph.exists_monochromatic_edge_of_mem_feasibleMonoColors` |
| Definition (`main.tex:255`): color-isolated edge | `ExperimentGraph.IsColorIsolatedOfColor`, `IsColorIsolated` |
| Lemma (`\label{c_isolated_edges}`, `main.tex:257-281`) | `ExperimentGraph.isColorIsolated_of_colorDegree_eq_one` |
| Observation (`main.tex:265-278`): pruned subgraph $G'$ is valid | `ExperimentGraph.pruneAtVertex_isValid`, `pruneAtVertex_dimension` |
| Observation (`\label{deg_obs}`, `main.tex:302-308`) | `ExperimentGraph.card_unitDegreeColors_ge` |
| Observation (`\label{large_col_iso_edges}`, `main.tex:311-318`) | `ExperimentGraph.card_colorIsolatedEdges_ge`, `two_mul_card_colorIsolatedEdges_ge` |
| Theorem (`\label{large_red_matching}`, `main.tex:320-326`) | `ExperimentGraph.exists_color_card_colorIsolatedEdges_ge` |
| Observation (`main.tex:355-360`): bounds on $|R|$ and $|U|$ | `ExperimentGraph.card_unitColorVertices_ge_and_multiColorVertices_le` |
| Lemma (`\label{lem:sumoftwo}`, `main.tex:373-380`) | `ExperimentGraph.two_mul_dimension_le_sum` |
| Observation (`main.tex:393-408`): weight ratio $w(vc)/w(vc')$ | `ExperimentGraph.coloringWeight_ratio_eq` |
| Lemma (`\label{struct_lemma}`, `main.tex:383-413`) | `ExperimentGraph.card_inter_repSparseEdges_le_two` |
| Lemma (`\label{lem:boundchi}`, `main.tex:415-421`) | `ExperimentGraph.card_repSparseEdges_le` |
| Theorem (`main.tex:423-436`): $\mu \le n / \sqrt{2}$ (edge-minimum) | `ExperimentGraph.dimension_le_div_sqrt_two_of_isEdgeMinimum` |
| Figure 1 (`\label{fig:main_example}`, `main.tex:117-162`) | `figureOneGraph`, `figureOneGraph_isValid`, `figureOneGraph_dimension`, `figureOneGraph_has_bichromatic` |

## Formalization Notes

- In `main.tex`, the $\mu(G)$ feasible monochromatic colors of a valid experiment graph are conventionally indexed by $[\mu(G)] = \{1, \dots, \mu(G)\}$ without loss of generality (and the color attaining Theorem `\label{large_red_matching}` is conventionally called color $1$). The formalization works directly with the finite set `G.feasibleMonoColors : Finset ℕ` of feasible monochromatic colors without requiring any relabeling of colors.
- In `main.tex:221-224`, Theorem 1 states that no $n > 4$ vertex valid experiment graph has dimension $d \ge n / \sqrt{2}$, while `main.tex:198` and `main.tex:423-436` state $\mu(G) \le n / \sqrt{2}$. Because $n > 4$ is a positive integer, $\mu(G) \in \mathbb{N}$, and $\sqrt{2}$ is irrational (`irrational_sqrt_two`), the two statements are mathematically equivalent; the formalization proves all three forms (`dimension_le_div_sqrt_two`, `dimension_lt_div_sqrt_two`, and `not_dimension_ge_div_sqrt_two`).
- In `main.tex:238`, "matching covered" is defined as every edge belonging to at least one perfect matching (without requiring connectedness or nonemptiness of the edge set, which can fail for $\mu(G) \le 1$). `ExperimentGraph.IsMatchingCovered` formalizes this exact definition.
