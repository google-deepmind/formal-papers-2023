# Formalization of `arXiv:2302.11668`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of *Graphs with minimum fractional domatic number* by Maximilien Gadouleau, Nathaniel Harms, George B. Mertzios, and Viktor Zamaraev.

## Source & Attribution

- **Title**: *Graphs with minimum fractional domatic number*
- **Author(s)**: Maximilien Gadouleau, Nathaniel Harms, George B. Mertzios, Viktor Zamaraev
- **Copyright**: Copyright © 2023 Maximilien Gadouleau, Nathaniel Harms, George B. Mertzios, Viktor Zamaraev (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.11668 (`arXiv:2302.11668v2`, `main-rev.tex`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Formalizes every definition, observation, lemma, theorem, and corollary in the compiled body of `main-rev.tex` (Sections 1–4, together with the open gap conjecture `FractionalDomaticGapConjecture` stated as a `Prop` predicate).
- **Note on `lem:H1H2dumbbell`**: `admitsConfig_of_isDumbbellSubgraphs` and `admitsConfig_of_isDumbbell` slightly generalize the paper statement by requiring minimum degree at least `2` only on the right plate `H₂`, as the degree assumption on `H₁` is not needed in the proof.

## Module Structure

- `Papers/arxiv_2302_11668/`: Public umbrella re-exporting the full formalization.
- `Papers/arxiv_2302_11668/Defs.lean`: `(k, s)`-configurations, `fracDomaticNumber`, linear-programming attainment (`exists_isConfig_fracDomaticNumber_eq`), Suomela schedule formulation (`fracDomaticNumber_eq_iSup_maxDomConfigCard`), Ore's complement property (`isDominatingSet_compl_of_minimal`), cycle formula (`fracDomaticNumber_cycleGraph`), disjoint-union formula (`fracDomaticNumber_sum`, `fracDomaticNumber_sigmaGraph`), additivity and `(2k + 1, k)`-extension (`exists_forall_admitsConfig_two_mul_add_one`), `(x, y)`-nice configurations (`IsXYNice`, `AdmitsXYNice`), binary paths (`IsBinaryPath`), and `FractionalDomaticGapConjecture`.
- `Papers/arxiv_2302_11668/EarExtension.lean`: Spanning monotonicity and isomorphism transfer for `(x, y)`-nice configurations, the binary-path ear extension lemma (`admitsConfig_of_admitsXYNice_of_isBinaryPath`, `admitsConfig_of_admitsXYNice_subgraph`), and the `(2k + 1, k)`-to-`(x, y)`-nice upgrade (`exists_admitsXYNice_of_admitsConfig`).
- `Papers/arxiv_2302_11668/Dumbbells.lean`: Dumbbell decompositions (`IsDumbbellHandle`, `IsDumbbellSubgraphs`, `IsDumbbell`, `IsDumbbellGraph`), balanced multiset partitions (`IsBalancedMultisetPartition`, `exists_isBalancedMultisetPartition`), and the minimum-degree-two decomposition into `2`-vertex-connected graphs and dumbbells (`isVertexConnected_two_or_exists_isDumbbellSubgraphs`).
- `Papers/arxiv_2302_11668/CycleDumbbells.lean`: Explicit `(7, 3)`-configurations for `(C₄, C₄)`-dumbbells (`admitsConfig_seven_three_of_isDumbbell_cycleGraph_four`) and `(2k + 1, k)` lifting for `(C₄, H)`-dumbbells with `k ≥ 3` (`admitsConfig_of_isDumbbell_cycleGraph_four_left`, `admitsConfig_of_isDumbbell_cycleGraph_four_right`).
- `Papers/arxiv_2302_11668/OpenEarBipartite.lean`: Whitney's open ear characterization (`isVertexConnected_two_iff_open_ear`), structure of `2`-connected graphs whose cycles all have length `4` (`nonempty_iso_completeBipartiteGraph_of_isVertexConnected_two`), and `(3p - 2, p)`-configurations on `K_{2, p}` (`admitsConfig_completeBipartiteGraph_two`, `fracDomaticNumber_completeBipartiteGraph_two_ge`).
- `Papers/arxiv_2302_11668/Main.lean`: General `(H₁, H₂)`-dumbbells (`admitsConfig_of_isDumbbellSubgraphs`, `admitsConfig_of_isDumbbell`), `2`-connected graphs distinct from `C₄` (`two_lt_fracDomaticNumber_of_isVertexConnected_two`), the main connected-graph theorem (`two_lt_fracDomaticNumber_of_connected_minDegree_ge_two`, `two_lt_fracDomaticNumber_of_connected_minDegree`), the characterization of fractional domatic number `2` (`fracDomaticNumber_eq_two_iff`, `fracDomaticNumber_eq_two_iff_degree`, `two_lt_fracDomaticNumber_iff`, `two_lt_fracDomaticNumber_iff_minDegree`), and concrete finite-graph witnesses.

## Source-to-Lean Correspondence

| Compiled source item (`main-rev.tex`) | Lean declaration(s) |
|:--- |:--- |
| Section 1 (Suomela formulation $f(G,s)/s$) | `maxDomConfigCard`, `fracDomaticNumber_eq_iSup_maxDomConfigCard` |
| Section 1 ($\mathrm{FD}(G)=1$ iff isolated vertex) | `fracDomaticNumber_eq_one_iff_exists_isIsolated` |
| Section 1 ($\delta(G)\ge 1 \implies \mathrm{FD}(G)\ge 2$) | `two_le_fracDomaticNumber_of_forall_not_isIsolated` |
| Theorem | `fracDomaticNumber_eq_two_iff`, `fracDomaticNumber_eq_two_iff_degree` |
| Section 1 Corollary ($\mathrm{FD}(G) > 2$ iff $\delta(G) \ge 2$ and no $C_4$ component) | `two_lt_fracDomaticNumber_iff`, `two_lt_fracDomaticNumber_iff_minDegree` |
| Observation | `isDominatingSet_compl_of_minimal` |
| Section 2 (`(k, s)`-config, $\mathrm{FD}(G)$ attainment) | `IsConfig`, `AdmitsConfig`, `fracDomaticNumber`, `exists_isConfig_fracDomaticNumber_eq` |
| Observation | `div_le_fracDomaticNumber_of_isConfig`, `AdmitsConfig.div_le_fracDomaticNumber` |
| Lemma | `fracDomaticNumber_cycleGraph`, `fracDomaticNumber_cycleGraph_four`, `two_lt_fracDomaticNumber_cycleGraph` |
| Lemma | `fracDomaticNumber_sum`, `fracDomaticNumber_sigmaGraph`, `fracDomaticNumber_eq_inf'_connectedComponents` |
| Section 2 (Binary paths and `(H₁, H₂)`-dumbbells) | `IsBinaryPath`, `IsDumbbellHandle`, `IsDumbbellSubgraphs`, `IsDumbbell`, `IsDumbbellGraph` |
| Lemma | `isVertexConnected_two_or_exists_isDumbbellSubgraphs`, `isVertexConnected_two_or_exists_isDumbbellSubgraphs_minDegree` |
| Theorem | `two_lt_fracDomaticNumber_of_connected_minDegree_ge_two`, `two_lt_fracDomaticNumber_of_connected_minDegree` |
| Observation | `IsConfig.add`, `AdmitsConfig.add` |
| Observation | `exists_forall_admitsConfig_two_mul_add_one` |
| Lemma | `admitsConfig_of_admitsXYNice_of_isBinaryPath`, `admitsConfig_of_admitsXYNice_subgraph` |
| Lemma (`\label{lem:C4C4dumbbell}` & `\label{tab:C4C4}`) | `admitsConfig_seven_three_of_isDumbbell_cycleGraph_four` |
| Lemma | `admitsConfig_of_isDumbbell_cycleGraph_four_left`, `admitsConfig_of_isDumbbell_cycleGraph_four_right` |
| Lemma | `admitsConfig_of_isDumbbellSubgraphs`, `admitsConfig_of_isDumbbell` |
| Theorem | `isVertexConnected_two_iff_open_ear` |
| Lemma | `nonempty_iso_completeBipartiteGraph_of_isVertexConnected_two` |
| Lemma | `admitsConfig_completeBipartiteGraph_two`, `fracDomaticNumber_completeBipartiteGraph_two_ge` |
| Observation | `IsConfig.nsmul_two_add_singleton` |
| Lemma | `exists_isXYNice_of_isConfig`, `exists_admitsXYNice_of_admitsConfig` |
| Theorem | `two_lt_fracDomaticNumber_of_isVertexConnected_two` |
| Section 4 Conjecture (Gap Conjecture $7/3$) | `FractionalDomaticGapConjecture` |
