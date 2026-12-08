# Formalization of arXiv:2312.07644

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Approximation algorithms for k-median problems on complex networks: theory and practice*
- **Author(s)**: Roldan Pozo
- **Copyright**: Copyright © 2023 Roldan Pozo (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.07644 (`arXiv:2312.07644v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This package formalizes in Lean 4 (`v4.36.0`) the mathematical framework, definitions, identities,
approximation algorithms, and probabilistic/structural results of Roldan Pozo's preprint
*Approximation algorithms for k-median problems on complex networks: theory and practice*
(`arXiv:2312.07644`), proved strictly under standard Lean axioms.

### Scope

Sections 2, 3, and 6 of `arXiv:2312.07644` develop the mathematical formulation of the graph
$k$-median problem, its discrete and continuous equivalence to deterministic Susceptible-Infected
(SI) epidemic propagation, seven deterministic centrality-based ordering heuristics (`degree`,
`degree+`, `PRank`, `VRank`/VoteRank, `core`, `core+`, `H-index`), the uniform random baseline
`E*(k)` and its Monte Carlo estimator `E(k)` (including mean, standard deviation, Strong Law of
Large Numbers, and Central Limit Theorem), and the amalgamated super-algorithm. All of these
definitions, identities, algorithms, and limit theorems are formalized in full below. Sections 4
and 5 of the source preprint report empirical C++ timing and accuracy measurements on 32 external
real-world network datasets (SNAP, KONECT, UCI) whose raw graph files and plots are not included in
the TeX source and lie outside formal proof; in addition to the general theory, this formalization
proves exact analytical formulas on complete and star graphs as well as concrete 7-vertex
connected-network theorems mathematically demonstrating the paper's key comparison phenomena (hub
neighborhood overlap, VoteRank outperforming neighborhood-sum heuristics, and centrality heuristics
performing strictly worse than uniform random guessing).

### Notation and Algorithm Conventions

- **`argmax[k]` distinctness (`eq:argmaxk`, `main.tex:165-168`)**: `argmaxK k S f` is defined over
  injective `k`-tuples in `S` whose `i`-th entry maximizes `f` over `S \ {x_1, …, x_{i-1}}`,
  capturing the top-`k` subset selection intended at `main.tex:160, 171` (`argmaxK_image_card`,
  `argmaxK_antitone`).
- **VoteRank selected-vertex exclusion (`algo:VoteRank`, `main.tex:267, 285-295`)**: Following the
  prose specification at `main.tex:267` ("effectively taking it out of future voting in subsequent
  rounds"), `VoteRankStep` restricts each round's `argmax` to unselected vertices and sets
  `voteRankScore = 0` on already-selected vertices, ensuring `k` pairwise distinct selections
  (`voteRankRun_invariants`, `voteRankStep_exists`, `voteRankRun_exists`).

## Module Organization

All declarations live inside `namespace Papers.arxiv_2312_07644` and are re-exported by
[`Papers/arxiv_2312_07644/`](Papers/arxiv_2312_07644/):

- [`Defs.lean`](Papers/arxiv_2312_07644/Defs.lean) — Section 2 (`main.tex:107-172`): vertex-to-set distance `vertexSetDist`,
  farness `farness` (`eqn:farness`), average distance `avgDist` (`eq:avgdist`), $k$-median
  solutions `IsKMedianSolution` (`def:kmedian`), optimal value `optimalKMedian` (`eq:optimal`),
  relative error `relativeError`, equivalence of minimizing `F` and `A`
  (`isKMedianSolution_iff_avgDist_le`, `isKMedianSolution_iff_avgDist_eq_optimal`,
  `isKMedianSolution_iff_mem_argminSet`), dominating-set characterization
  `avgDist_eq_one_iff_isDominatingSet`, neighborhood shells `setShell`, shell-decomposition
  identity `farness_eq_sum_card_setShell` (`eqn:FSp`), and `argmaxSet`/`argminSet`/
  `argmaxK`/`argminK` (`eq:argmax`, `eq:argmaxk`).
- [`EpidemicEquivalence.lean`](Papers/arxiv_2312_07644/EpidemicEquivalence.lean) — Section 3 (`main.tex:182-207`):
  unit-transmission deterministic SI contagion (`siStep`, `siInfected`, `siCount`), closed-ball
  characterization `siInfected_eq_filter_dist_le`, shell recurrence `card_setShell_eq_siCount_sub`
  (`main.tex:187`), exact discrete summation by parts `farness_add_sum_siCount` and
  `farness_cast_eq_card_mul_diam_sub_sum_siCount`, discrete SI–$k$-median equivalence
  `isKMedianSolution_iff_maximizes_sum_siCount`, and continuous integration-by-parts theorems
  `continuous_farness_integration_by_parts`, `continuous_farness_eq_card_mul_diam_sub_integral`,
  and `continuous_farness_le_iff_integral_ge` (`eqn:FSV1`–`eqn:FSV3`).
- [`CentralityMethods.lean`](Papers/arxiv_2312_07644/CentralityMethods.lean) — Sections 3.1–3.7 (`main.tex:227-349`):
  - Closeness bridge (`unnormalizedClosenessCentrality_eq_inv_farness`,
    `isKMedianSolution_one_iff_mem_argmax_closeness`);
  - Degree ordering (`degreeTopK`, `degreeTopK_eq_degreeCentrality_argmaxK`,
    `card_setShell_one_le_sum_degree`);
  - Extended degree ordering (`extendedDegree`, `extendedDegreeTopK`,
    `sum_extendedDegree_eq_sum_sq_degree`, `degree_le_extendedDegree`,
    `extendedDegree_le_mul_maxDegree`, `extendedDegree_iso`);
  - PageRank ordering (`pozoPageRankStep`, `pozoPageRank`, `pageRankTopK`,
    `pozoPageRank_fixedPoint`, `pozoPageRank_unique_fixedPoint`,
    `l1_dist_iterate_pozoPageRankStep_le`, `pozoPageRank_pos`, `one_sub_le_pozoPageRank`,
    `sum_pozoPageRank`, `pozoPageRank_of_isRegularOfDegree`, `pozoPageRank_pathGraph_three`,
    `pozoPageRank_pathGraph_three_damping85`, `pozoPageRankStep_one_fixedPoint_mul_degree`,
    `pozoPageRankStep_one_pathGraph_three_period_two`);
  - VoteRank ordering / Algorithm 1 (`avgDegree`, `avgDegree_eq_twice_edges_div_card`,
    `defaultVoteRankPenalty`, `VoteRankState`, `voteRankScore`, `VoteRankStep`, `VoteRankRun`,
    `voteRankRun_invariants`, `voteRankStep_votingAbility_antitone`, `voteRankScore_bounds`,
    `voteRank_first_step_mem_argmax_degree`, `voteRankStep_exists`, `voteRankRun_exists`);
  - Coreness and extended coreness (`corePeelStep`, `kCoreVertices`, `coreNumber`,
    `mem_kCoreVertices_iff_le_coreNumber`, `sup'_coreNumber_eq_degeneracy`, `coreCentrality`,
    `extendedCoreCentrality`, `coreCentrality_le_extendedDegree`,
    `coreCentrality_eq_degree_of_isTree`, `extendedCoreCentrality_eq_extendedDegree_of_isTree`,
    `sum_extendedCoreCentrality`);
  - H-index ordering (`hirschIndex`, `le_hirschIndex_iff`, `hirschIndex_paper_example`,
    `hirschSet`, `vertexHIndex`, `le_vertexHIndex_iff`, `coreNumber_le_vertexHIndex`,
    `vertexHIndex_le_degree`, `vertexHIndex_of_isRegularOfDegree`).
- [`RandomAndBounds.lean`](Papers/arxiv_2312_07644/RandomAndBounds.lean) — Section 3.8 (`main.tex:350-366`), Section 6
  (`main.tex:913, 931`), and exact graph families:
  - Exact expected average distance `expectedAvgDist` (`eq:expvalue`), sample average
    `sampleAvgDist` (`eqn:Ek`), bounds `1 ≤ M*(k) ≤ E*(k) ≤ diam(G)`, and the $k = 1$ average
    pairwise distance identity `expectedAvgDist_one_eq_avg_pairwise_dist` (`main.tex:913`);
  - Uniform sampling space `KSubset` and `uniformKSubsetMeasure` (built on
    `Cslib.Probability.PMF.uniformOfFintype`), proving `integral_avgDist_uniform`,
    `sampleAvgDist_expectation` (`μ* = μ`), `sampleAvgDist_variance` (`Var[E(k)] = Var[A]/N`),
    `sampleAvgDist_stdDev` (`σ* = σ / √N`), `sampleAvgDist_chebyshev`,
    `sampleAvgDist_strong_law` (Strong Law of Large Numbers via `TauCeti`), and
    `sampleAvgDist_central_limit` (Central Limit Theorem via `Mathlib`);
  - Amalgamated super-algorithm `superAlgorithmVal` (`main.tex:931`);
  - Exact analytical formulas on complete graphs (`optimalKMedian_and_expectedAvgDist_top`) and
    star graphs (`optimalKMedian_and_expectedAvgDist_starGraph_one`, showing
    `E*(1) = 2 - 2/|V| < 2 · M*(1)` for all `|V| ≥ 3`).
- [`SeparationWitnesses.lean`](Papers/arxiv_2312_07644/SeparationWitnesses.lean) — Concrete 7-vertex connected-network
  witnesses `lollipopGraph` (`lollipopGraph_connected`, `lollipopGraph_neighborhood_overlap`,
  `lollipopGraph_heuristics_worse_than_random`) and `broomGraph` (`broomGraph_connected`,
  `broomGraph_voteRank_beats_heuristics`).

## Upstream Libraries Reused

- **Mathlib**: `SimpleGraph`, `SimpleGraph.dist`, `SimpleGraph.diam`, `SimpleGraph.IsTree`,
  `SimpleGraph.starGraph`, `SimpleGraph.pathGraph`, `PiLp`, `ContractingWith.fixedPoint`,
  `intervalIntegral.integral_mul_deriv_eq_deriv_mul`, `Measure.pi`, `Measure.infinitePi`,
  `ProbabilityTheory.variance`, `ProbabilityTheory.variance_sum_pi`,
  `ProbabilityTheory.meas_ge_le_variance_div_sq`,
  `ProbabilityTheory.tendstoInDistribution_inv_sqrt_mul_sum_sub`.
- **TauCeti**: `TauCeti.Probability.strong_law_ae_infinitePi` (`TauCeti.Probability.StrongLaw`)
  and `MeasureTheory.Measure.identDistrib_eval_infinitePi`
  (`TauCeti.Probability.Independence.InfinitePi`).
- **Cslib**: `Cslib.Probability.PMF.uniformOfFintype` and `Cslib.Probability.PMF.uniformOfFintype_apply`.
- **CslibFrontier**: `SimpleGraph.IsDominatingSet` and `SimpleGraph.isDominatingSet_iff`
  (`CslibFrontier.Foundations.Combinatorics.SimpleGraph.DominatingSet`).
- **PaperLib**: `SimpleGraph.degreeCentrality` (`PaperLib.Combinatorics.SimpleGraph.Centrality.Basic`),
  `SimpleGraph.unnormalizedClosenessCentrality` (`PaperLib.Combinatorics.SimpleGraph.Centrality.Distance`),
  and `SimpleGraph.degeneracy` / `SimpleGraph.IsSubgraphDegenerate`
  (`PaperLib.Combinatorics.SimpleGraph.Degeneracy`).

## Formalization Notes

- **Neighborhood-overlap comparison direction (§3.1, `main.tex:234`, `arXiv:2312.07644`)**:
  In discussing neighborhood overlap among top-degree hubs, `main.tex:234` states that
  `|N(a_i)| + |N(a_2)| + … + |N(a_k)|` can be significantly smaller than
  `|N({a_1, …, a_k})|`. By subadditivity of finite set cardinality, the reverse inequality always
  holds: `Papers.arxiv_2312_07644.card_setShell_one_le_sum_degree` proves
  `|N^{(1)}(S)| ≤ ∑_{a ∈ S} deg(a)` for every nonempty vertex subset `S` of a connected finite
  simple graph, and `Papers.arxiv_2312_07644.lollipopGraph_neighborhood_overlap` (on the
  connected 7-vertex graph `lollipopGraph`, `lollipopGraph_connected`) proves the strict overlap
  witness `|N^{(1)}({3, 0})| = 3 < 7 = deg(3) + deg(0)`.
- **PageRank damping boundary `δ = 1` (§3.3, `main.tex:254-258`, `arXiv:2312.07644`)**:
  While `main.tex:254` states `0 ≤ δ ≤ 1` for the convergence of the PageRank iteration (noting
  `δ = 0.85` in practice), at the endpoint `δ = 1` the equation becomes homogeneous:
  `Papers.arxiv_2312_07644.pozoPageRankStep_one_fixedPoint_mul_degree` proves that on every
  connected graph with `|V| ≥ 2` every scalar multiple `v ↦ c · deg(v)` is a fixed point (so
  uniqueness fails), and `Papers.arxiv_2312_07644.pozoPageRankStep_one_pathGraph_three_period_two`
  proves that on the connected 3-vertex path graph `P_3` the iteration oscillates with period `2`
  between `![1, 0, 1]` and `![0, 2, 0]` (so convergence fails). For the damped regime `0 ≤ δ < 1`,
  `pozoPageRank_fixedPoint`, `pozoPageRank_unique_fixedPoint`, and
  `l1_dist_iterate_pozoPageRankStep_le` establish existence, uniqueness, and geometric `ℓ¹`
  convergence, including `δ = 17/20 = 0.85` (`pozoPageRank_pathGraph_three_damping85`).
