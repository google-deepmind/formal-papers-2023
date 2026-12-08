# Sharp threshold for embedding balanced spanning trees in random geometric graphs (`arXiv:2303.14229`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Sharp threshold for embedding balanced spanning trees in random geometric
graphs* by Alberto Espuny Díaz, Lyuben Lichev, Dieter Mitsche, and Alexandra Wesolek.

Every formalized definition, auxiliary lemma, intermediate claim, deterministic embedding theorem,
concentration bound, simultaneous threshold theorem, sharp threshold theorem, and bounded-degree
tree corollary is proved completely (`0` `sorry`s) under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`), with zero extra axioms and zero external megatheorems.

## Source & Attribution

- **Title**: *Sharp threshold for embedding balanced spanning trees in random geometric graphs*
- **Author(s)**: Alberto Espuny Díaz, Lyuben Lichev, Dieter Mitsche, Alexandra Wesolek
- **Copyright**: Copyright © 2024 Alberto Espuny Díaz, Lyuben Lichev, Dieter Mitsche, Alexandra Wesolek (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.14229 (`arXiv:2303.14229v1`); DOI: https://doi.org/10.1002/jgt.23106; Journal of Graph Theory (Rank #106)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Notes

- **Complete coverage under standard Lean axioms**: Formalizes every mathematical theorem, lemma,
  corollary, and proof claim in `main.tex` (`thm:treev1`,
  `thm:treev2`, `lem:Chernoff`, `thm:hall`, `cor:hall`, `thm:tree` items `(i)` and `(ii)`,
  `thm:deterministic`, `Claim lem:nb of steps`, `Claim lem:last generations`, `Claim claim:tree1`,
  and the Section 4.4 `Corollary` for bounded-degree trees $T_h^s$).
- **Open conjectures & non-theorem remarks**: The two open conjectures proposed in Sections 4.3
  and 4.4 are formalized as explicit `Prop` definitions (`PreBalancedSAryTreeConjecture` and
  `BoundedDegreeSpanningTreeConjecture`). Algorithmic polynomial-time remarks (`rem:polynomial`
  and the remark following `thm:deterministic`) and the informal extension/open-problem discussion
  in Sections 4.1–4.2 are prose remarks with no theorem claims.
- **Constructive cube-walk threshold adjustment**: Inside the internal greedy cube-walk loop
  (`CubeWalk.lean`, corresponding to `main.tex` L752 vs. L760–761), stopping at distance
  `(1 + 13ε/16) r*` instead of `(1 + 7ε/8) r*` ensures both `w ∈ [c(p_i), c(φ_ℓ(p))]` and
  `‖c(p_{t-1}) - c(p_t)‖ ≤ (1 + 7ε/8) r*` hold for all dimensions `d ≥ 1` and all branching
  factors `s ≥ 2`. All stated theorems and claims in the paper hold unconditionally as stated.

## Module Structure & Source Mapping

All declarations live in `namespace Papers.arxiv_2303_14229` (`Papers/arxiv_2303_14229/`).

| Module | Contents & Main Declarations | Source Location |
|:--- |:--- |:--- |
| `Papers/arxiv_2303_14229/Basic.lean` | Balanced $M$-trees (`IsBalancedMTree`, `balancedTreeOrder`, `constBranchVec`, `degreeBoundedBranchVec`), level-sum & diameter bounds, unit cube, RGG sequence/sample bridge (`rggSeqGraph`, `rggSampleGraph`, `measureReal_isContained_rggSample_eq_seq`), `rStar`, `IsLittleOHDivLog`, `IsBalancedTreeThreshold` | Sections 1.1, 1.3, 3, 4.4 |
| `Papers/arxiv_2303_14229/Auxiliary.lean` | Two-sided multiplicative Chernoff bound (`chernoff_abs_ge_le`, `chernoff_abs_gt_le`), Hall's marriage theorem (`hall_bipartite_matching_iff`), $k$-star partition (`IsKStarPartition`, `hall_star_partition_iff`, `isKStarPartition_copy_completeBipartite`) | Section 2 (`lem:Chernoff`, `thm:hall`, `cor:hall`) |
| `Papers/arxiv_2303_14229/Tessellation.lean` | Depth parameter `kParam`, prefix `mPrime`, pigeonhole branch `chosenBranch`, grid cubes `GridCube`, boundaries `tessellationBoundary`/`gridBoundary`, central subcubes `sigmaCube`/`sigmaFinset`, enlarged cubes `enlargedBox` & grid-expansion (`exists_adj_cube_not_mem`) | Section 3 (`k_s`, `W_s`, `m'`, `s(T)`, `S_ℓ`, `σ_j`, `\hat{q}`) |
| `Papers/arxiv_2303_14229/CubeWalk.lean` | Homothety `phiImage`, diagonal bounds, greedy transition (`exists_next_cube_step`), uniform-length cube walk (`exists_cubeWalk`), total step bound (`totalBlockWalkSteps_le`) | Section 3 (`φ_ℓ`, `(P1)`–`(P3)`, Figure `fig 2`, `Claim lem:nb of steps`) |
| `Papers/arxiv_2303_14229/DeterministicEmbedding.lean` | Asymptotic threshold bundle (`eventually_deterministic_thresholds`), Subroutines 1–2 cube assignment, greedy prefix embedding, `claim_last_generations`, `deterministic_embedding_balancedTree`, `deterministic_embedding` | Section 3 (`thm:deterministic`, `Claim lem:last generations`) |
| `Papers/arxiv_2303_14229/Concentration.lean` | Box probabilities, a.s. injectivity & boundary avoidance (`ae_rggPointSet_card_and_subset`), corner-cube hitting bound (`tendsto_cornerHittingEvent`), Chernoff union bound (`claimTree1Event`, `tendsto_claimTree1Event`) | Section 3 (`Claim claim:tree1`, proof of `thm:tree`) |
| `Papers/arxiv_2303_14229/MainTheorems.lean` | Events `balancedTreeContainedEvent`/`noBalancedTreeContainedEvent` + arbitrary-universe bridges, `thm_tree_lower`, `thm_tree_upper`, `thm_tree`, `thm_treev2`, `thm_treev1`, `boundedDegreeTree_threshold_corollary`, `PreBalancedSAryTreeConjecture`, `BoundedDegreeSpanningTreeConjecture`, `exists_nondegenerate_balancedMTree_witness` | `thm:tree`, `thm:treev2`, `thm:treev1`, Section 4.4 `Corollary`, Section 4.3–4.4 conjectures |
