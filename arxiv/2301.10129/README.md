# Formalization of `arXiv:2301.10129`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of István Tomon, *Coloring lines and Delaunay graphs with respect to boxes*
(`arXiv:2301.10129`), proved completely under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) with zero external megatheorems and zero `sorry`s.

## Scope

- **Source file**: `main.tex` (`arXiv:2301.10129`, published in
  *Random Structures & Algorithms*, 2023, DOI `10.1002/rsa.21193`).
- **Coverage**: 100% of compiled definitions, theorems (`Theorem 1.1`, `Theorem 1.2`,
  `Theorem 1.4`), corollaries (`Corollary 1.3`), lemmas (`Lemmas 2.1–2.8`, `Lemma 3.1`,
  `Lemmas 4.1–4.3`), and open conjectures (Section 5, formalized as named `Prop` definitions with
  equivalences and sanity checks) are formalized inside `namespace Papers.arxiv_2301_10129`.

## Module Map

- [`Papers/arxiv_2301_10129/`](Papers/arxiv_2301_10129/): Umbrella module re-exporting all
  ten submodules.
- [`Defs.lean`](Papers/arxiv_2301_10129/Defs.lean): Affine and projective line intersection graphs
  (`lineIntersectionGraph`, `projLineIntersectionGraph`), closed axis-parallel boxes (`AxisBox`,
  `AxisBox.span`, `boxIntersectionGraph`), point–set and point–box incidence graphs
  (`pointSetIncidenceGraph`, `boxIncidenceGraph`), average degree (`avgDegree`), separation
  dimension (`HasBoxSeparatingEmbedding`, `separationDimension`), box-Delaunay graphs
  (`delaunayGraph`, `boxDelaunayGraph`), and conflict-free colorings (`IsConflictFreeColoring`).
- [`IndependentVectors.lean`](Papers/arxiv_2301_10129/IndependentVectors.lean): Finite-field moment-curve construction of
  $\Omega(N^{3/2})$ indivisible vectors in $[\lceil \varepsilon N \rceil, N]^3$ any three of which
  are $\mathbb{R}$-linearly independent (`exists_indivisible_linearIndependent_vectors`).
- [`LinePlanes.lean`](Papers/arxiv_2301_10129/LinePlanes.lean): Grid-heavy line family `lineFamily`, spanning planes
  `planeFamilyUV` and `planeFamily`, lower bound on $|\mathcal{L}|$ (`card_lineFamily_ge`),
  upper bound on $|\mathcal{H}_{u,v}|$ (`card_planeFamilyUV_le`), triangle upper bound
  (`card_cliqueFinset_three_lineIntersectionGraph_le`), and maximal independent set bound
  (`card_maxIndepSets_lineIntersectionGraph_le`).
- [`BernoulliSampling.lean`](Papers/arxiv_2301_10129/BernoulliSampling.lean): Multiplicative Chernoff upper and lower
  tail bounds (`measureReal_sum_ge_le_exp_neg_div_six`,
  `measureReal_sum_le_half_le_exp_neg_div_eight`) and homogeneous Bernoulli sampling helpers.
- [`ColoringLines.lean`](Papers/arxiv_2301_10129/ColoringLines.lean): High-probability concentration for Bernoulli-sampled
  line subgraphs (`random_line_subgraph_properties`), triangle deletion
  (`exists_triangleFree_line_subfamily`), independence-number bound
  (`exists_triangleFree_lineIntersectionGraph_indepNum_le`), and polynomial chromatic-number
  bound (`exists_triangleFree_lineIntersectionGraph_chromaticNumber_ge`).
- [`GridBlocks.lean`](Papers/arxiv_2301_10129/GridBlocks.lean): Base-$s$ grid blocks (`blockFamily`, `subBlockFamily`),
  uniform cube measure (`cubeUnifMeasure`), and probabilistic generic point sets
  (`exists_pointset_blocks`).
- [`ZarankiewiczBoxes.lean`](Papers/arxiv_2301_10129/ZarankiewiczBoxes.lean): Chazelle's $K_{2,2}$-free point–box
  incidence construction (`chazelle_box_zarankiewicz`), Tomon–Zakharov separation-dimension
  embedding (`separationDimension_boxIncidenceGraph_le_two_mul`), and separation-dimension
  average-degree lower bound (`exists_graph_separationDimension_le_two_mul_avgDegree_ge`).
- [`DelaunayBoxes.lean`](Papers/arxiv_2301_10129/DelaunayBoxes.lean): Block graph supersaturation
  (`exists_deg_ge_of_card_ge`), Kleitman–Winston / Sapozhenko graph containers
  (`exists_container_family`), random sparsification independence-number bound
  (`prob_indepNum_le_alpha_ge`), and box-Delaunay independence upper bound for $d \ge 3$
  (`exists_pointSet_boxDelaunayGraph_indepNum_le`).
- [`PosetsAndBenchmarks.lean`](Papers/arxiv_2301_10129/PosetsAndBenchmarks.lean): Coordinatewise point posets
  (`PointPoset`), Hasse-diagram inclusion in box-Delaunay graphs
  (`PointPoset.hasse_isContained_boxDelaunayGraph`), order dimension (`HasOrderDimensionLE`), chromatic–
  independence bounds, and concrete non-vacuity benchmarks.
- [`Conjectures.lean`](Papers/arxiv_2301_10129/Conjectures.lean): Section 5 open conjectures
  (`girthLineChromaticPolyConjecture`, `projLineTriangleFreeChromaticPolyConjecture`,
  `boxTriangleFreeSmallIndepConjecture`, `posetHasseSmallIndepConjecture`,
  `cpstBoundedDimHasseIndepConjecture`), Dushnik–Miller realization equivalences, and sanity
  checks.

## Source Correspondence

| Paper item (`main.tex`) | Lean declaration (`Papers.arxiv_2301_10129.*`) |
| :--- | :--- |
| Theorem 1.1 (, L77–79) | `exists_triangleFree_lineIntersectionGraph_chromaticNumber_ge`, `exists_triangleFree_lineIntersectionGraph_indepNum_le` |
| Theorem 1.2 (, L91–93) | `chazelle_box_zarankiewicz` |
| Corollary 1.3 (, L103–105) | `separationDimension_boxIncidenceGraph_le_two_mul`, `exists_graph_separationDimension_le_two_mul_avgDegree_ge` |
| Theorem 1.4 (, L117–119) | `exists_pointSet_boxDelaunayGraph_indepNum_le` |
| Lemma 2.1 (, L133–135) | `exists_indivisible_linearIndependent_vectors` |
| Lemma 2.2 (, L160–162) | `card_lineFamily_ge` |
| Lemma 2.3 (, L178–180) | `card_planeFamilyUV_le` |
| Lemma 2.4 (, L197–199) | `card_cliqueFinset_three_lineIntersectionGraph_le` |
| Lemma 2.5 (, L209–211) | `card_maxIndepSets_lineIntersectionGraph_le` |
| Lemma 2.6 (, L225–229) | `measureReal_sum_ge_le_exp_neg_div_six`, `measureReal_sum_le_half_le_exp_neg_div_eight` |
| Lemma 2.7 (, L233–242) | `random_line_subgraph_properties` |
| Lemma 2.8 (, L263–269) | `exists_triangleFree_line_subfamily` |
| Lemma 3.1 (, L305–307) | `exists_pointset_blocks` |
| Lemma 4.1 (, L358–360) | `exists_deg_ge_of_card_ge` |
| Lemma 4.2 (, L372–379) | `exists_container_family` |
| Lemma 4.3 (unlabeled, L410–412) | `prob_indepNum_le_alpha_ge` |
| Section 5 Conjectures 1–5 (L431–465) | `girthLineChromaticPolyConjecture`, `projLineTriangleFreeChromaticPolyConjecture`, `boxTriangleFreeSmallIndepConjecture`, `posetHasseSmallIndepConjecture`, `cpstBoundedDimHasseIndepConjecture` |

## Source & Attribution

- **Title**: *Coloring lines and Delaunay graphs with respect to boxes*
- **Author(s)**: István Tomon
- **Copyright**: Copyright © 2023 István Tomon (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.10129 (`arXiv:2301.10129v2`); DOI: https://doi.org/10.1002/rsa.21193; Random Structures & Algorithms
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

All compiled theorems, corollaries, and lemmas in István Tomon, *Coloring lines and Delaunay
graphs with respect to boxes* (`arXiv:2301.10129`, `main.tex`)
hold as stated and are formalized under standard Lean axioms.
