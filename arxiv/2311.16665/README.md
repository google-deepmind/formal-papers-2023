# Recognizing Trees From Incomplete Decks (`arXiv:2311.16665`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Gabriëlle Zwaneveld, *"Recognizing Trees From Incomplete Decks"*,
`arXiv:2311.16665v2` (2023; published in *Journal of Graph Theory*, 2025,
`https://doi.org/10.1002/jgt.23274`), under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Recognizing Trees From Incomplete Decks*
- **Author(s)**: Gabriëlle Zwaneveld
- **Copyright**: Copyright © 2023–2025 Gabriëlle Zwaneveld (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.16665v2 (`arXiv:2311.16665v2`, 2023); published in *Journal of Graph Theory* (2025), DOI: https://doi.org/10.1002/jgt.23274
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** Open conjectures from Sections 1 and 7 (`SimpleGraph.ReconstructionConjecture` imported from `PaperLib`, plus `BowlerBrownFennerTreeConjecture`, `GirthOverlapConjecture`, and `BipartiteOverlapConjecture` defined locally as standalone `Prop` predicates in `Papers/arxiv_2311_16665/Defs.lean` under `Papers.arxiv_2311_16665` rather than in `PaperLib/`) are formalized as `Prop` definitions without introducing conjecture axioms or invoking them as hypotheses in any proof.

## Scope

All definitions, intermediate lemmas, propositions, theorems, corollaries, lower-bound witnesses,
and threshold repairs across Sections 1–7 and Appendices A.1–A.2 of
`main.tex` are proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with the following explicit scope notes:

- **Omitted background/open-question items:** The Section 1 historical background Conjecture 2
  (`main.tex:122-124`, Bowler–Brown–Fenner 2010 characterization referring to the external pair
  constructed in Theorem 3.6 of `[bowler2010families]`, whose definition is not given in
  `main.tex`) and the open-ended Section 7 Question 41 (`main.tex:720-722`, asking to classify all
  bipartite/non-bipartite families with `⌊n / 2⌋ + 1` common cards) are omitted.
- **Open conjectures:** `SimpleGraph.ReconstructionConjecture` (Conjecture 1, `main.tex:105-108`)
  is imported from `PaperLib`, whereas `BowlerBrownFennerTreeConjecture` (Conjecture 3,
  `main.tex:126-128`), `GirthOverlapConjecture` (Conjecture 39, `main.tex:710-712`), and
  `BipartiteOverlapConjecture` (Conjecture 40, `main.tex:714-716`) are kept locally as `Prop`
  definitions in `Papers/arxiv_2311_16665/Defs.lean`.
- **Appendix A.1 sharpness Remark 43 (`main.tex:751-753`):**
  `Papers.arxiv_2311_16665.exists_connected_component_iso_sharp` holds without an `r ≥ 3`
  cycle-length restriction for every connected finite graph `H` and every `n` with `2 * |V(H)| < n`
  (including the `r = 2` boundary cases `n = 3, |V(H)| = 1` and `n = 2 * |V(H)| + 2`, where
  `cycleGraph 2 = ⊤` serves as `K_2`).

## Module Map

- `PaperLib/Combinatorics/SimpleGraph/DeckReconstruction.lean`: paper-independent graph-deck,
  common-card, component-count, and Myrvold connectivity foundation.
- `Papers/arxiv_2311_16665/`: root re-export module (`Papers.arxiv_2311_16665`).
- `Papers/arxiv_2311_16665/Defs.lean`: shared graph invariants (`leafCount`, `maxPathEdges`,
  `maxPathVerts`, `maxCompSize`, `starOf`, `starOfMinusLeaf`, `IsCycleEdgeSet`,
  `HasAtLeastTwoCycles`) and Section 1 & 7 conjectures (Conjectures 3, 39, and 40).
- `Papers/arxiv_2311_16665/UnicyclicStructure.lean`: Lemma 8
  (`ncard_isAcyclic_deleteVertex_le_two_of_hasAtLeastTwoCycles`,
  `isUnicyclic_of_isTree_hasCommonCards`), canonical cycle projection (`cycRoot`, `branchSet`,
  `branchNonRoot`, `branchHeight`, `branchDeg2At`), and Observation 10 path bounds on cards.
- `Papers/arxiv_2311_16665/PathLengthBound.lean`: Observation 9, Lemma 11
  (`exists_commonCard_leaf`), Lemma 12 (`four_mul_leafCount_add_four_ge`), Observation 13,
  and Lemma 14 (`maxPathEdges_tree_le_cycleLen_add_three`,
  `maxPathVerts_tree_le_cycleLen_add_four`).
- `Papers/arxiv_2311_16665/CycleLengthBounds.lean`: Lemma 15
  (`two_mul_cycleLen_le_card_add_39`), Corollary 16
  (`card_cycleSet_sdiff_commonCards_le_18`), Corollary 17 (`branchHeight_le_14`),
  and Corollary 18 (`path_outside_largest_comp_le_27`).
- `Papers/arxiv_2311_16665/GreenVertices.lean`: intrinsic green-vertex characterization
  (`IsLongComp`, `IsIntrinsicGreen`), heavy-spine decomposition (`IsHeavySpine`), and depth API
  (`compDepth`).
- `Papers/arxiv_2311_16665/TreeGapAnalysis.lean`: at most 3 cards of `T` with
  `maxCompSize (T - v) = n - 1 - K` (`card_maxCompSize_deleteVertex_tree_le_three`), cyclic
  green-vertex gap (`exists_cyclic_green_gap`), and outer depth analysis (`mG_intrinsic_and_outer`).
- `Papers/arxiv_2311_16665/TreeRecognition.lean`: Theorem 4
  (`isTree_isRecognizableFromCards`, `not_hasCommonCards_isTree_not_isTree`) for `n ≥ 5000` from
  `⌊n / 2⌋ + 2` cards, plus Remark 19 threshold arithmetic
  (`remark_tree_sqrt_threshold_counterexample`, `remark_tree_sqrt_threshold_sharp`).
- `Papers/arxiv_2311_16665/ForestRecognition.lean`: Definition 20 (`starOf`/`starOfMinusLeaf` API),
  Observation 21 (`family1`–`family3` attaining `⌊n / 2⌋ + 1` common cards),
  Appendix A.1 Lemma 42, Remark 43, & Corollary 44
  (`component_iso_cards_le`, `component_card_eq_cards_le`, `exists_connected_component_iso_sharp`
  for all `2 * |V(H)| < n`), Lemma 23 (`card_connectedComponent_forest_le_add_one`),
  and component spectrum machinery.
- `Papers/arxiv_2311_16665/ForestMain.lean`: Theorem 5
  (`isAcyclic_isRecognizableFromCards`, `not_hasCommonCards_isAcyclic_not_isAcyclic_half`) for
  `n ≥ 5000` from `⌊n / 2⌋ + 2` cards, and the Remark 24 reduction
  (`isAcyclic_isRecognizableFromCards_of_tree_bound`,
  `not_hasCommonCards_isAcyclic_not_isAcyclic_of_tree_bound`).
- `Papers/arxiv_2311_16665/GirthRecognition.lean`: Lemma 25
  (`not_hasAtLeastTwoCycles_of_egirth_ge`), Lemma 26
  (`not_hasCommonCards_of_isAcyclic_not_isAcyclic`, `_ceil`, `_dvd_three`), and the `n = 4`
  counterexample `hasCommonCards_forest_nonForest_fin4`.
- `Papers/arxiv_2311_16665/GirthMain.lean`: Theorem 6
  (`egirth_eq_of_hasCommonCards`, `girth_eq_of_hasCommonCards`, `egirth_isRecognizableFromCards`,
  `girth_isRecognizableFromCards`) from `⌈2n / 3⌉ + 1` cards.
- `Papers/arxiv_2311_16665/BipartiteStructure.lean`: Observation 27, Observation 28, Lemma 29
  (`two_mul_add_twelve_le_three_mul_deg_two_cards`), and Lemma 30
  (`card_edgeFinset_eq_of_bipartite_commonCards`).
- `Papers/arxiv_2311_16665/BipartiteLargeCycle.lean`: Lemma 31, Corollary 32, Corollary 33,
  Corollary 34, and Lemma 35 (large cycle existence in `G`,
  `exists_large_isCycle_of_bipartite_commonCards`).
- `Papers/arxiv_2311_16665/BipartiteWitness.lean`: connected cyclic diamond lower-bound family
  from Section 6 (`main.tex:692-698`; `diamondBipartite`, `diamondNonBipartite`,
  `hasCommonCards_diamondBipartite_diamondNonBipartite`,
  `not_isBipartite_isRecognizableFromCards_half_add_one`).
- `Papers/arxiv_2311_16665/BipartiteRecognition.lean`: Lemma 36, Corollary 37, Lemma 38, and
  Theorem 7 (`not_hasCommonCards_isBipartite_not_isBipartite`,
  `isBipartite_isRecognizableFromCards`) from `⌈5n / 6⌉ + 2` cards.

## Formalization Notes

- **Section 4, Case 3b (`main.tex:452`, `arXiv:2311.16665v2`)**: When `κ_F + 1 = κ_G` and
  `M_F > M_G - 1`, `main.tex` invokes Lemma 42 assuming
  `h₀ < M_F / 2`; if `M_F ≤ 2 * h₀`, this hypothesis can fail while `h₀ ≤ ⌈n / 2⌉ - 2` holds
  (e.g. `n = 5000`, `M_F = 2503`, `h₀ = 2498`). `ForestMain.lean` closes the `M_F ≤ 2 * h₀` branch
  directly via `card_deleteVertex_component_card_eq_le_of_two_mul_ge`, yielding `4 * k ≤ n`.
- **Lemma 26 (`main.tex:528-530` and Appendix A.2 `main.tex:760-776`,
  `arXiv:2311.16665v2`)**: The prose statement claims that forests and non-forests have at most
  `2n / 3` common cards. At `n = 4`, the forest `2 K_2`
  (`Papers.arxiv_2311_16665.forestCounterexample4`) and the cyclic graph `K_3 ⊔ K_1`
  (`Papers.arxiv_2311_16665.nonForestCounterexample4`) share `3` common cards isomorphic to
  `K_2 ⊔ K_1`, whereas `2 * 4 / 3 = 8 / 3 < 3`
  (`Papers.arxiv_2311_16665.hasCommonCards_forest_nonForest_fin4` in
  `GirthRecognition.lean`). Appendix A.2's proof begins by assuming at least `2n / 3 + 1` common
  cards (`2 * n + 3 ≤ 3 * k`), establishing the sharp upper bound `⌈2n / 3⌉ = (2 * n + 2) / 3`
  (and `2n / 3` when `3 ∣ n`) in `Papers.arxiv_2311_16665.not_hasCommonCards_of_isAcyclic_not_isAcyclic`,
  `not_hasCommonCards_of_isAcyclic_not_isAcyclic_ceil`, and
  `not_hasCommonCards_of_isAcyclic_not_isAcyclic_dvd_three`. Since Theorem 6
  (`main.tex:536`) requires `k ≥ 2n / 3 + 1`, all downstream girth-recognition theorems hold as
  stated.
- **Remark 19 (after Theorem 4, `main.tex:355-357`, `arXiv:2311.16665v2`)**:
  The Remark asserts that `n > 6000 * k^2 + 24000 * k + 24000` holds for `k = √n / 80` whenever
  `n > 70000`. At `n = 78400 > 70000`, `k = √78400 / 80 = 3.5` yields
  `6000 * k^2 + 24000 * k + 24000 = 181500 ≥ 78400`
  (`Papers.arxiv_2311_16665.remark_tree_sqrt_threshold_counterexample` in `TreeRecognition.lean`).
  Solving `6000 * (√n / 80)^2 + 24000 * (√n / 80) + 24000 < n` over `n : ℕ` gives the sharp
  threshold `23801805 ≤ n` (`Papers.arxiv_2311_16665.remark_tree_sqrt_threshold_sharp`).
