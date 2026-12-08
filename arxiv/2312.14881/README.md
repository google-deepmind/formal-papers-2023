# On the Interval Coloring Impropriety of Graphs (`arXiv:2312.14881v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source paper: MacKenzie Carr, Eun-Kyung Cho, Nicholas Crawford, Vesna Iršič, Leilani Pai, and Rebecca Robinson, *On the interval coloring impropriety of graphs*, `arXiv:2312.14881v2` (https://arxiv.org/abs/2312.14881).

None.

## Source & Attribution

- **Title**: *On the interval coloring impropriety of graphs*
- **Author(s)**: MacKenzie Carr, Eun-Kyung Cho, Nicholas Crawford, Vesna Iršič, Leilani Pai, Rebecca Robinson
- **Copyright**: Copyright © 2023 MacKenzie Carr, Eun-Kyung Cho, Nicholas Crawford, Vesna Iršič, Leilani Pai, Rebecca Robinson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.14881 (`arXiv:2312.14881v2`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- Open conjectures (Conjecture 9, Conjecture 13, Conjecture 18) are formalized as `Prop` definitions (`SimpleGraph.MultipartiteImproperIntervalConjecture`, `SimpleGraph.TwoTreeImproperIntervalConjecture`, `SimpleGraph.OuterplanarImproperIntervalConjecture`) with conditional deduction theorems and sharpness witnesses.
- Open problems in Sections 6–7 (`May_30_Interval_Coloring.tex:1267-1300`) are formalized as `Prop` definitions (`CoronaImproprietyQuestion`, `KTreeBoundedImproprietyQuestion`, `IsTwoDegenerate`, `TwoDegenerateImproprietyQuestion`).

## Module Overview

| File | Description |
|:--- |:--- |
| `Papers/arxiv_2312_14881/` | Umbrella module exporting all paper submodules |
| `Papers/arxiv_2312_14881/Defs.lean` | `ℤ`-valued improper interval coloring helpers and degree-`2` vertex attachments |
| `Papers/arxiv_2312_14881/Preliminaries.lean` | Section 2: Vizing, König, Asratian–Kamalian, regular Class 1/2, `Δ ≤ 5`, forests, wheels |
| `Papers/arxiv_2312_14881/Multipartite.lean` | Section 3: `⌈r/2⌉` multipartite bound, `K_{s,t,s,t}`, and `2^ℓ`-part `K_{s,t,...,s,t}` |
| `Papers/arxiv_2312_14881/TwoTrees.lean` | Section 4.1: diamond graph, `2`-trees (`⌈Δ/3⌉`), `P_n^2` (`n ≥ 4`), and `2`-paths (`≤ 2`) |
| `Papers/arxiv_2312_14881/IteratedTriangulations.lean` | Section 4.2: iterated triangulations `Tr(n)` (`⌈Δ/3⌉` for `n ≥ 1`, `Tr(0)` sharpness) |
| `Papers/arxiv_2312_14881/Outerplanar.lean` | Section 5: light `2`-vertices, `2`-connected reduction, `⌈Δ/5⌉` for `Δ ≥ 6`, `⌈Δ/4⌉ + 1` |
| `Papers/arxiv_2312_14881/CoronaBounds.lean` | Sections 6–7: general corona gluing, `|V(H)|` and `⌈|V(H)|/3⌉` bounds, `C_3 ⊙ P_2`, open questions |
| `Papers/arxiv_2312_14881/CoronaProducts.lean` | Section 6: corona products with paths, cycles, stars, spiders (`≤ 4` legs), and caterpillars |
| `Papers/arxiv_2312_14881/StrongProduct.lean` | Section 7: strong product `G ⊠ H` impropriety bound |

## Source Correspondence (`May_30_Interval_Coloring.tex`)

| Paper Item | Location in `.tex` | Lean Declaration(s) (`namespace Papers.arxiv_2312_14881`) |
|:--- |:--- |:--- |
| Theorem 1 (Vizing's Theorem) | L158–160 | `vizing_chromaticNumber_lineGraph`, `isEdgeClassOne_or_isEdgeClassTwo` |
| Theorem 2 (König's Edge Coloring Theorem) | L164–166 | `konig_isEdgeClassOne_of_isBipartite` |
| Theorem 3 (Asratian–Kamalian Class-1 Theorem) | L170–174 | `isEdgeClassOne_of_isIntervalColorable`, `two_le_intervalColoringImpropriety_of_isEdgeClassTwo` |
| Theorem 4 (Regular Class `i ∈ {1, 2}`) | L176–180 | `intervalColoringImpropriety_eq_one_of_isRegularOfDegree_isEdgeClassOne`, `intervalColoringImpropriety_eq_two_of_isRegularOfDegree_isEdgeClassTwo` |
| Theorem 5 (`Δ(G) ≤ 5`) | L184–187 | `intervalColoringImpropriety_le_two_of_maxDegree_le_five_prelim` |
| Theorem 6 (Forests) | L192–195 | `isIntervalColorable_of_isAcyclic`, `intervalColoringImpropriety_eq_one_of_isAcyclic` |
| Theorem 7 (Wheels `n ≥ 4`) | L197–201 | `intervalColoringImpropriety_wheelGraph_order_eq_one_iff` |
| Theorem 8 (Complete multipartite `⌈r/2⌉` bound) | L208–211 | `intervalColoringImpropriety_completeMultipartite_le_ceil_half` |
| Conjecture 9 (Complete multipartite `μ_int(G) ≤ 2`) | L213–216 | `SimpleGraph.MultipartiteImproperIntervalConjecture`, `intervalColoringImpropriety_le_two_of_multipartiteConjecture` |
| Lemma 10 (`K_{s,t,s,t}`) | L250–285 | `isIntervalColorable_completeMultipartite_four_alternating`, `intervalColoringImpropriety_completeMultipartite_four_alternating` |
| Theorem 11 (`m = 2^ℓ` alternating multipartite) | L287–428 | `isIntervalColorable_alternatingCompleteMultipartite_two_pow`, `intervalColoringImpropriety_alternatingCompleteMultipartite_two_pow` |
| Theorem 12 (`2`-trees, `Δ ≥ 3`) | L448–499 | `isIntervalColorable_diamondGraph`, `intervalColoringImpropriety_le_ceil_third_of_isTwoTree` |
| Conjecture 13 (`2`-trees `μ_int(G) ≤ 2`) | L503–506 | `SimpleGraph.TwoTreeImproperIntervalConjecture`, `sharpness_twoTree_maxDegree_two` |
| Proposition 14 (`P_n^2`, `n ≥ 4`) | L512–626 | `intervalColoringImpropriety_pathGraph_graphPower_two`, `isIntervalColorable_pathGraph_graphPower_two` |
| Proposition 15 (`2`-paths) | L694–704 | `intervalColoringImpropriety_twoPathGraph_le_two`, `intervalColoringImpropriety_le_two_of_isTwoPath` |
| Theorem 16 (Iterated triangulations `Tr(n)`, `n ≥ 1`) | L767–790 | `intervalColoringImpropriety_iteratedTriangulation_le`, `sharpness_iteratedTriangulation_zero` |
| Theorem 17 (Outerplanar `⌈Δ/4⌉ + 1`) | L798–800 | `intervalColoringImpropriety_le_ceil_fourth_add_one_of_isOuterplanar` |
| Conjecture 18 (Outerplanar `μ_int(G) ≤ 2`) | L804–806 | `SimpleGraph.OuterplanarImproperIntervalConjecture`, `sharpness_outerplanarConjecture_odd_cycle` |
| Lemma 19 (`2`-connected outerplanar degree-`2` vertex) | L812–823 | `exists_deg_two_adj_deg_le_four_of_isOuterplanar`, `exists_deg_two_triangle_deg_le_four_of_isOuterplanar` |
| Theorem 20 (Outerplanar `⌈Δ/5⌉`, `Δ ≥ 6`) | L825–887 | `intervalColoringImpropriety_le_ceil_fifth_of_isOuterplanar`, `intervalColoringImpropriety_le_two_of_isOuterplanar_of_maxDegree_le_ten` |
| Claim 1 (`2`-connectedness of minimal counterexample in Theorem 20) | L825–887 (within Theorem 20) | `intervalColoringImpropriety_le_of_not_isVertexConnected_two` |
| Theorem 21 (Universal-vertex corona `K_1 ⊙ H`) | L946–1128 | `intervalColoringImpropriety_unit_corona_{pathGraph,cycleGraph,starGraph,spiderGraph}_le_two` |
| Corollary 22 (Corona product `G ⊙ H`) | L1133–1152 | `intervalColoringImpropriety_corona_le_max`, `intervalColoringImpropriety_corona_{pathGraph,cycleGraph,starGraph,spiderGraph}_le` |
| Example 1 (`C_3 ⊙ P_2`) | L1156–1198 | `not_isIntervalColorable_cycleThree_corona_pathTwo`, `intervalColoringImpropriety_cycleThree_corona_pathTwo` |
| Theorem 23 (Caterpillar corona `G ⊙ C`) | L1205–1221 | `intervalColoringImpropriety_unit_corona_caterpillarGraph_le_two`, `intervalColoringImpropriety_corona_le_max_two_of_isCaterpillar` |
| Theorem 24 (General corona upper bound) | L1225–1238 | `intervalColoringImpropriety_corona_le_max_card` |
| Theorem 25 (Corona bound for `|V(H)| ≥ 3`) | L1245–1263 | `intervalColoringImpropriety_corona_le_max_ceil_third` |
| Strong product bound (`G ⊠ H`, Section 7) | L1290–1297 | `isImproperIntervalColoring_strongProd`, `intervalColoringImpropriety_strongProd_le` |
| Open Problems (Sections 6–7) | L1267–1300 | `CoronaImproprietyQuestion`, `KTreeBoundedImproprietyQuestion`, `TwoDegenerateImproprietyQuestion` |
