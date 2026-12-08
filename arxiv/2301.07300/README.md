# Two New Upper Bounds for the Maximum $k$-plex Problem (`arXiv:2301.07300`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, lemmas, algorithms, operation-count
complexity bounds, and illustrative/complementarity examples in *Two New Upper Bounds for
the Maximum $k$-plex Problem* by Jiongzhi Zheng, Mingming Jin, and Kun He
(`arXiv:2301.07300`), proved unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *Two New Upper Bounds for the Maximum k-plex Problem*
- **Author(s)**: Jiongzhi Zheng, Mingming Jin, Kun He
- **Copyright**: Copyright © 2023 Jiongzhi Zheng, Mingming Jin, Kun He (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.07300 (`arXiv:2301.07300v3`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, lemmas, algorithms, operation-count complexity bounds, and
worked examples in Sections 2–4 of `main.tex` are formalized
and verified unconditionally under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) using `SimpleGraph` and `SimpleGraph.IsIndepSet` / `SimpleGraph.IsClique` /
`SimpleGraph.Coloring` from Mathlib. Section 5 of the paper reports empirical C++ runtime
experiments on the 2nd DIMACS and Real-world graph benchmarks, which lie outside formal
proof scope.

## Module Structure

- `Papers/arxiv_2301_07300/` — root umbrella re-exporting all modules below.
- `Papers/arxiv_2301_07300/Defs.lean` — Section 2 preliminaries: graph density, $k$-plexes,
  $\delta(S, v)$, $\delta_k^-(S, v)$, $\omega_k(G, S)$, upper-bound predicate, valid
  candidate sets, branch-and-bound pruning soundness, and baseline Graph Color Bound (GCB).
- `Papers/arxiv_2301_07300/RelaxGCB.lean` — Section 3: Tighter Independent Set Upper Bound
  (TISUB, Lemma 1), dominance over GCB, sharpness, conflict and loose vertices
  (Definitions 1–2), Rules 1 and 2 (Lemmas 2–3), Algorithms 1 and 2 (`RelaxColoring` and
  `TryColor`), and their neighborhood-intersection complexity bounds.
- `Papers/arxiv_2301_07300/RelaxPUB.lean` — Section 4: DisePUB partition bound, `dise`
  metric, `SelectPartition` (Algorithm 3), `DisePUB`, `SelectUB` / RelaxPUB (Algorithm 4),
  and their operation-count complexity bounds.
- `Papers/arxiv_2301_07300/Examples.lean` — Section 3.3 12-vertex illustration (`fig1Graph`),
  Section 4.2 complementarity examples (`compGraphGCB`, `compGraphPUB`), and joint
  non-vacuity witnesses.

## Source Correspondence

All declarations live in `namespace Papers.arxiv_2301_07300`.

| Source item (`main.tex`) | Lean declaration(s) |
| :--- | :--- |
| §2.1 Density, $k$-plex, $\delta(S,v)$, $\delta_k^-(S,v)$, $\omega_k(G,S)$ (L271–276) | `graphDensity`, `IsKPlex`, `delta`, `deltaMinus`, `omegaK`, `isKPlex_one_iff_isClique`, `isKPlex_union_delta_le_deltaMinus` |
| §2.2 BnB pruning & baseline GCB (L194, L302, L306–314) | `IsValidCandidateSet`, `bnb_prune_of_upperBound`, `isUpperBoundFor_gcb`, `gcb_coloring_upperBound` |
| Lemma 1 / TISUB (`lemma-RelaxGCB1`, L326–346) | `tisub`, `tisub_eq_sorted_max`, `lemma_tisub`, `lemma_tisub_sorted`, `tisub_le_gcb`, `tisub_coloring_upperBound`, `tisub_sharp_of_budget` |
| Definition 1: Conflict Vertex (`definition-CV`, L358–361) | `IsConflictVertex`, `conflictVertices` |
| Definition 2: Loose Vertex (`definition-SV`, L363–366) | `IsLooseVertex`, `looseVertices`, `looseVertices_card_le_tisub` |
| Rule 1 & Lemma 2 (`lemma-R1`, L376–392, L412) | `Rule1Cond`, `lemma_rule1_general`, `lemma_rule1`, `rule1_added_card_le` |
| Rule 2 & Lemma 3 (`lemma-R2`, L395–408) | `Rule2Cond`, `rule2Cond_iff_sub`, `lemma_rule2` |
| §3.3 Illustration (`fig-bound`, L428–439) | `fig1Graph`, `fig1_greedyGCB`, `fig1_greedyTISUB`, `fig1_rule1_stage`, `fig1_relaxColoring`, `fig1_bound_chain` |
| Algorithm 1: `RelaxColoring` (`alg-RelaxColoring`, L447–460) | `relaxColoring`, `relaxColoring_sound`, `omegaK_le_relaxColoring` |
| Algorithm 2: `TryColor` (`alg-TryColor`, L463–491) | `tryColor`, `tryColor_subset`, `tryColor_nonempty`, `tryColor_sound`, `tryColor_ub_le_gcb` |
| §3.4 Complexity bounds (L497) | `tryColorIntersectOps_le`, `relaxColoringIntersectOps_le` |
| §4.1 Partition bound, `dise` metric, `DisePUB` (L506–515) | `isUpperBoundFor_nonNeighbors_of_mem`, `diseMetric`, `disePUB`, `disePUB_sound`, `omegaK_le_disePUB` |
| Algorithm 3: `SelectPartition` (`alg-SelectPartition`, L516–532) | `selectPartition`, `selectPartition_sound`, `selectPartition_optimal`, `selectPartition_eq_empty_iff` |
| §4.2 Complementarity examples (`fig-complementary`, L534–552) | `compGraphGCB`, `compGraphPUB`, `compGraphGCB_bounds`, `compGraphPUB_bounds`, `exists_gcb_pub_complementarity` |
| Algorithm 4: `SelectUB` / RelaxPUB (`alg-Seesawing`, L553–572) | `selectUB`, `selectUB_sound`, `omegaK_le_selectUB`, `selectUB_eq_relaxColoring_of_all_adj` |
| §4.3 Complexity bounds (L585) | `selectPartitionOps_le`, `selectUBOps_le` |

## Conventions and Implementation Notes

- **Order-independent TISUB**: `tisub` is defined order-independently as the largest
  $m \le |I|$ with at least $m$ vertices $v \in I$ satisfying $\delta_k^-(S, v) \ge m$, and
  `tisub_eq_sorted_max` proves exact equality with
  $\max \{ i \in \{1, \dots, |I|\} \mid \delta_k^-(S, v_i) \ge i \}$ for every non-ascending
  ordering of $I$ (returning $0$ when the set is empty).
- **Non-truncated Rule 2 arithmetic**: `Rule2Cond` states
  $|N(v) \cap I| + \delta_k^-(S, v) \le UB$, avoiding natural-number subtraction truncation
  when $\delta_k^-(S, v) > UB$; `rule2Cond_iff_sub` records equivalence with
  $|N(v) \cap I| \le UB - \delta_k^-(S, v)$ whenever $\delta_k^-(S, v) \le UB$ (in particular
  on Algorithm 2 line 13 where $\delta_k^-(S, v) < ub$).
- **Exact `dise` comparison in `SelectPartition` and `SelectUB`**: `betterExtraction`
  compares $|I_2| \cdot ub_1 < |I_1| \cdot ub_2$ (breaking ties by $|I_2| < |I_1|$), which
  avoids division by zero when `SelectPartition` returns $(\emptyset, 0)$ (the $\pi_0$ case)
  or when $ub_C = 0$, and is proved equivalent to rational `diseMetric` comparison in
  `betterExtraction_iff_diseMetric` for positive denominators. On Algorithm 4 line 5
  (`main.tex:564`), the tie-breaking comparison uses $|I_C| > |I_P|$ (resolving the
  typographical `I_R` for `I_P` in the LaTeX source).
