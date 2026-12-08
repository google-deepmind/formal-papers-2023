# Best Complete Approximations of Preference Relations (`arXiv:2311.06641v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Hiroki Nishimura and Efe A. Ok, *"Best Complete Approximations of
Preference Relations"*, `arXiv:2311.06641v1`.

## Source & Attribution

- **Title**: *Best Complete Approximations of Preference Relations*
- **Author(s)**: Hiroki Nishimura, Efe A. Ok
- **Copyright**: Copyright © 2023 Hiroki Nishimura, Efe A. Ok (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.06641 (`arXiv:2311.06641v1`); arXiv econ.TH (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every compiled definition, proposition, theorem, lemma, example, and application in
`main.tex` (`arXiv:2311.06641v1`) is formalized inside
`namespace Papers.arxiv_2311_06641` and proved **under standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`), building on `Mathlib`,
[`PaperLib.Order.Extension.PreferenceContour`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Order/Extension/PreferenceContour.lean),
and [`PaperLib.Order.Extension.ForestPoset`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Order/Extension/ForestPoset.lean).

Three local statement discrepancies discovered during formalization—maximal-completion
uniqueness in Example 6 (`main.tex:1065–1068`, disproved by
`Papers.arxiv_2311_06641.ex6Fence_not_unique_maximalCompletion` and
`Papers.arxiv_2311_06641.ex6Crown_not_unique_maximalCompletion`), the maximal-completion count in
Example 8 (`main.tex:1588–1590`, disproved by
`Papers.arxiv_2311_06641.ex8_not_only_three_maximalCompletions` and classified in
`Papers.arxiv_2311_06641.ex8_isMaximalCompletion_iff`), and the parameter range of the reverse
word-order remark after Example 9 (`main.tex:2080–2085`, disproved by
`Papers.arxiv_2311_06641.flipWordOrder_not_bca_seven_two` and
`Papers.arxiv_2311_06641.flipWordOrder_conditionStar_one_two`)—are formally disproved under
standard Lean axioms and sharply repaired under `## Formalization Notes` below; all downstream
claims of the paper remain valid and proved.

## Formalization Notes

During formal verification of `main.tex` (`arXiv:2311.06641v1`),
three local statements in examples and remarks were found not to hold as written under all
standing assumptions. Each is formally disproved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with an explicit non-degenerate witness and paired with a sharp
repaired characterization; every downstream theorem and application in the paper remains valid and
proved.

### 1. Non-uniqueness of maximal completions in Example 6 (`main.tex:1065–1068`, `arXiv:2311.06641v1`)

- **Compiled claim**: After presenting the $6$-fence $\succsim_1$, the $6$-crown $\succsim_2$, and
  the two-tier completion $\succsim_3$ in Figure 6, the text states: *"The only maximal completion
  of either $\succsim_1$ or $\succsim_2$ is the preorder $\succsim_3$ whose Hasse diagram is shown
  in the right-most part of Figure 6."*
- **Counterexample**: Index $X = \{x_1, \dots, x_6\}$ by `Fin 6` (`0`–`5`). The three-tier total
  preorder `Papers.arxiv_2311_06641.ex6AltMax` defined by
  $\{x_2, x_4\} \succ \{x_3, x_6\} \succ \{x_1, x_5\}$ is a completion of both the $6$-fence
  (`ex6Fence`) and the $6$-crown (`ex6Crown`) that is maximal and distinct from `ex6Canon`
  ($\succsim_3$). Indeed, merging $\{x_2, x_4\}$ with $\{x_3, x_6\}$ creates $x_4 \sim x_3$
  (violating $x_4 \succ_1 x_3$), and merging $\{x_3, x_6\}$ with $\{x_1, x_5\}$ creates
  $x_6 \sim x_5$ (violating $x_6 \succ_1 x_5$); any proper coarsening therefore violates strict
  preference preservation.
- **Formalization & non-vacuity** (`Papers/arxiv_2311_06641/ExampleSix.lean`):
  - Standing/local hypotheses hold on nonempty `Fin 6`:
    `Papers.arxiv_2311_06641.ex6Fence_isPartialOrder`,
    `Papers.arxiv_2311_06641.ex6Crown_isPartialOrder`,
    `Papers.arxiv_2311_06641.ex6Canon_isPreferenceRel`.
  - Witness and disproofs:
    `Papers.arxiv_2311_06641.ex6AltMax_isMaximalCompletion_ex6Fence`,
    `Papers.arxiv_2311_06641.ex6AltMax_isMaximalCompletion_ex6Crown`,
    `Papers.arxiv_2311_06641.ex6AltMax_ne_ex6Canon`,
    `Papers.arxiv_2311_06641.ex6Fence_not_unique_maximalCompletion`,
    `Papers.arxiv_2311_06641.ex6Crown_not_unique_maximalCompletion`.
- **Downstream impact**: The main conclusion of Example 6—that $\mathrm{bca}(\succsim_1) =
  \mathrm{bca}(\succsim_2) = \{\succsim_3\}$—holds unconditionally. It is proved via Condition
  $(*)$ and Theorem 5 (`ex6Fence_satisfiesConditionStar`, `ex6Crown_satisfiesConditionStar`,
  `bcaSet_ex6Fence`, `bcaSet_ex6Crown`); moreover,
  `completeIndex ex6AltMax = 168 < 216 = completeIndex ex6Canon`
  (`completeIndex_ex6AltMax_lt_ex6Canon`).

### 2. Number of maximal completions in Example 8 (`main.tex:1588–1590`, `arXiv:2311.06641v1`)

- **Compiled claim**: In Example 8 ($X = \{\alpha, a, b, c, d, x, y\}$), after displaying
  $\succsim_0, \succsim_1, \succsim_2$ in Figure 8, the text states: *"Reasoning as in the
  previous example, one can show that $\succsim$ has exactly three maximal completions
  $\succsim_0$, $\succsim_1$ and $\succsim_2$ whose Hasse diagrams are also presented in Figure 8."*
- **Counterexample & repaired classification**: Encode $X$ on `Fin 7` (`0=α, 1=a, 2=b, 3=c, 4=d,
  5=x, 6=y`). For every nonempty proper subset $S \subset \{b, c, d\}$, the four-tier total
  preorder `Papers.arxiv_2311_06641.ex8CompSplit S` given by
  $\{\alpha\} \succ \{a\} \succ S \cup \{x\} \succ (\{b, c, d\} \setminus S) \cup \{y\}$ is a
  maximal completion of `ex8R` distinct from `ex8Comp₀`, `ex8Comp₁`, and `ex8Comp₂` (while
  $S = \{b, c, d\}$ coincides with `ex8Comp₁`). Thus `ex8R` has $9$ maximal completions rather than
  $3$ (because $x$ and $y$ need not fall outside the entire $\{b, c, d\}$ layer whenever $x$ lies
  below $a$ and $y$ lies below all of $S$).
- **Formalization, repair & non-vacuity** (`Papers/arxiv_2311_06641/ExamplesDual.lean`):
  - Standing/local hypotheses hold on nonempty `Fin 7`:
    `Papers.arxiv_2311_06641.ex8R_isPartialOrder`,
    `Papers.arxiv_2311_06641.ex8Comp₀_isMaximalCompletion`,
    `Papers.arxiv_2311_06641.ex8Comp₁_isMaximalCompletion`,
    `Papers.arxiv_2311_06641.ex8Comp₂_isMaximalCompletion`,
    `Papers.arxiv_2311_06641.ex8CompSplit_isMaximalCompletion`.
  - Disproof and sharp classification:
    `Papers.arxiv_2311_06641.ex8_not_only_three_maximalCompletions` (witnessed by
    `ex8CompSplit {2}`), `Papers.arxiv_2311_06641.ex8_isMaximalCompletion_iff` (exact
    $9$-completion characterization).
- **Downstream impact**: Every split completion has strictly smaller index than $\succsim_1$
  (`completeIndex_ex8CompSplit_lt` proves
  `completeIndex (ex8CompSplit S) < 322 = completeIndex ex8Comp₁`), while the three displayed
  indices `320, 322, 280` are confirmed in `completeIndex_ex8Comp₀`, `completeIndex_ex8Comp₁`,
  `completeIndex_ex8Comp₂`. Hence $\mathrm{bca}(\succsim) = \{\succsim_1\}$
  (`Papers.arxiv_2311_06641.bcaSet_ex8R`) remains valid.

### 3. Scope of the remark after Example 9 on the reverse word-order (`main.tex:2080–2085`, `arXiv:2311.06641v1`)

- **Compiled claim**: For an alphabet $\mathbb{A}$ of cardinality $n \ge 1$ and $k \in \mathbb{N}$,
  considering the reverse word-order $\precsim$ on $\Sigma^k = \mathbb{A} \cup \dots \cup
  \mathbb{A}^k$ (shortest words ranked highest), the remark states: *"In the context of Example 9,
  the unique best complete approximation of $\precsim$ is its canonical completion as well. But
  $\precsim$ does not satisfy Condition $(*)$, unless $k=1$."*
- **Counterexamples under all standing assumptions ($2 \le |\Sigma^k|$)**:
  1. **Large alphabet ($|\mathbb{A}| = 7, k = 2$, $|\Sigma^2| = 56 \ge 2$)**: The canonical
     completion of `flip (wordOrder (Fin 7) 2)` places all $7$ length-$1$ words in tier $0$ and
     all $49$ length-$2$ words in tier $1$, giving index
     $7 \cdot 2^{56} + 49 \cdot 2^{49} = 531987705983139840$. Demoting the $6$ length-$1$ words
     other than `[0]` to share tier $1$ with the $7$ length-$2$ extensions of `[0]` produces a
     valid completion with strictly larger index
     $1 \cdot 2^{56} + 13 \cdot 2^{55} + 42 \cdot 2^{42} = 540616673237925888$. By Theorem 4,
     the canonical completion does not belong to $\mathrm{bca}(\precsim)$.
  2. **Singleton alphabet ($|\mathbb{A}| = 1, k = 2$, $|\Sigma^2| = 2 \ge 2$)**: On
     `WordUpTo (Fin 1) 2 = {[0], [0, 0]}`, `flip (wordOrder (Fin 1) 2)` is a linear order
     (`[0] ≻ [0, 0]`) and therefore vacuously satisfies Condition $(*)$ even though $k = 2 \ne 1$.
- **Formalization, non-vacuity & valid regime** (`Papers/arxiv_2311_06641/ApplicationsOrders.lean`):
  - Disproofs:
    `Papers.arxiv_2311_06641.flipWordOrder_not_bca_seven_two`,
    `Papers.arxiv_2311_06641.flipWordOrder_conditionStar_one_two`.
  - Valid regimes:
    `Papers.arxiv_2311_06641.flipWordOrder_one_satisfiesConditionStar` and
    `Papers.arxiv_2311_06641.flipWordOrder_one_bcaSet` ($k = 1$), and
    `Papers.arxiv_2311_06641.flipWordOrder_two_two_bcaSet` together with
    `Papers.arxiv_2311_06641.flipWordOrder_two_two_not_conditionStar` ($|\mathbb{A}| = 2,
    k = 2$) confirm that the canonical completion is the unique best complete approximation of
    $\precsim$ while Condition $(*)$ fails, preserving the remark's conclusion that Condition
    $(*)$ is sufficient but not necessary for $\mathrm{bca}(R) = \{\mathrm{canonical}(R)\}$.

## Module Map

- [Papers/arxiv_2311_06641/](Papers/arxiv_2311_06641/) — Umbrella module re-exporting all
  twelve submodules.
- [Defs.lean](Papers/arxiv_2311_06641/Defs.lean) — Preference relations, completions, strict and maximal completions,
  maximal/maximum elements, $d_{\mathrm{KSB}}$, top-difference semimetric $D$, `bcaSet`,
  Proposition 1, down-sets/up-sets, score, index $\mathbb{I}$, Equation (1) bounds, and extremal
  index formulas.
- [MaximalCompletion.lean](Papers/arxiv_2311_06641/MaximalCompletion.lean) — Lemma A.1 (strict preference preservation).
- [CompletionTheorem.lean](Papers/arxiv_2311_06641/CompletionTheorem.lean) — Lemma A.2 (indifference preservation) and
  Theorem 2 (`bca` elements are maximal completions).
- [DualityCore.lean](Papers/arxiv_2311_06641/DualityCore.lean) — Lemma 3 (closed-form formula for $D$), duality
  identities between $D$ and $\mathbb{I}$, and a chain-cover bound on preorder index.
- [Duality.lean](Papers/arxiv_2311_06641/Duality.lean) — Theorem 4 (duality characterization of `bcaSet`).
- [CanonicalLayers.lean](Papers/arxiv_2311_06641/CanonicalLayers.lean) — Layered maximal sets $M_i^R$, canonical
  completion $R^*$, Condition $(*)$, weak Condition $(*)$, and the real-valued $\Psi$ / layer-weight
  calculus.
- [CanonicalCompletion.lean](Papers/arxiv_2311_06641/CanonicalCompletion.lean) — Theorem 5 (uniqueness of canonical
  completion under Condition $(*)$) and its weak Condition $(*)$ refinement.
- [ExamplesIntro.lean](Papers/arxiv_2311_06641/ExamplesIntro.lean) — Examples 1–5 (including Example 2 $d_{\mathrm{KSB}}$
  minimizers) and the Remark after Example 5 (`Fin 10` example and general existence of a finite
  preorder with $|\mathrm{bca}(R)| = k$ for every $k \ge 1$).
- [ExampleSix.lean](Papers/arxiv_2311_06641/ExampleSix.lean) — Example 6 ($6$-fence and $6$-crown), counterexample to
  maximal-completion uniqueness, Condition $(*)$ verification, and unique `bca`.
- [ExamplesDual.lean](Papers/arxiv_2311_06641/ExamplesDual.lean) — Examples 7 and 8 (including the remark on strict
  inclusion of maximum elements vs. maximal elements, and the $9$-completion classification and
  unique `bca` of Example 8).
- [ApplicationsSetsPartitions.lean](Papers/arxiv_2311_06641/ApplicationsSetsPartitions.lean) — Containment order on $2^Z$
  (Proposition 6, Lemma 7, $d_{\mathrm{KSB}}$ remark on $2^{\mathrm{Fin}\ 2}$) and partition
  refinement order on `Finpartition Finset.univ` (Proposition 8 and non-modularity for $|Z| \ge 4$).
- [ApplicationsOrders.lean](Papers/arxiv_2311_06641/ApplicationsOrders.lean) — Prefix orders (Lemma 9, Proposition 10),
  Example 9 (word-order), reverse word-order ($k = 1$ and `Fin 2, 2` confirmations, `Fin 7, 2` /
  `Fin 1, 2` counterexamples), non-lattice witness, and coordinatewise ordering (Proposition 11).

## Correspondence with the Source Paper

| Paper Item (`main.tex`) | Lean Declaration(s) |
| :--- | :--- |
| §2.1 Completions, strict/maximal completions, maxima | `Comparable`, `IsCompletion`, `IsStrictCompletion`, `IsMaximalCompletion`, `exists_isCompletion`, `isCompletion_eq_iff_isPreferenceRel`, `isMaximalCompletion_eq_iff_topRel`, `maximalElements`, `maximumElements`, `maximumElements_eq_maximalElements_of_card_eq_one` |
| §2.2 Metrics $d_{\mathrm{KSB}}$, $\Delta_S$, $D$; Example 1 | `ksbDist`, `topDiffOn`, `topDiffDist`, `topDiffDist_eq_zero_iff_strictPart_eq`, `topDiffDist_eq_zero_iff_eq_of_isPreferenceRel`, `topDiffDist_eq_zero_iff_eq_of_isPartialOrder`, `ex1_ksbDist_one`, `ex1_ksbDist_two`, `ex1_choiceDiff_ncard_one`, `ex1_choiceDiff_ncard_two`, `ex1_topDiffDist_one`, `ex1_topDiffDist_two` |
| §3.1 Best complete approximation & $\mathrm{bca}(R)$ | `IsBestCompleteApprox`, `bcaSet`, `bcaSet_nonempty`, `isBestCompleteApprox_iff_eq_of_isPreferenceRel` |
| §3.2 Examples 2–5 & Remark after Example 5 | `ex2_bcaSet`, `ex3_bcaSet`, `ex4_bcaSet`, `ex5_bcaSet`, `ex5Rem_bcaSet`, `exists_preorder_card_bcaSet_eq` |
| §3.3 Example 6 & Proposition 1 ($d_{\mathrm{KSB}}$) | `strictCompletion_minimizes_ksbDist`, `ex2_ksbMinimizer_iff`, `ex6Fence_not_unique_maximalCompletion`, `ex6Crown_not_unique_maximalCompletion`, `bcaSet_ex6Fence`, `bcaSet_ex6Crown` |
| §4.1, §7.1 Lemma A.1, Lemma A.2, Theorem 2 | `strictPart_le_of_isBestCompleteApprox`, `antisymmRel_le_of_isBestCompleteApprox`, `IsBestCompleteApprox.isCompletion`, `IsBestCompleteApprox.isMaximalCompletion` |
| §4.2 Index $\mathbb{I}$, Equation (1), Lemma 3 | `downSet`, `upSet`, `strictUpSet`, `score`, `completeIndex`, `completeIndex_topRel`, `completeIndex_of_isLinearOrder`, `preorderIndex`, `preorderIndex_bounds`, `preorderIndex_eq_rel`, `topDiffDist_eq_sum_strictUpSet` |
| §4.3 Theorem 4, Example 7 & Remark, Example 8 | `isBestCompleteApprox_iff_isMaximalCompletion_and_completeIndex_eq`, `bcaSet_eq_maximalCompletion_index`, `bcaSet_ex7R_two`, `bcaSet_ex7R_of_three_le`, `ex7_bca_maximumElements_ssubset`, `ex8_not_only_three_maximalCompletions`, `ex8_isMaximalCompletion_iff`, `bcaSet_ex8R` |
| §5.1, §7.3 Canonical completion, Condition $(*)$, Theorem 5 | `layerSet`, `canonicalCompletion`, `canonicalCompletion_isMaximalCompletion`, `SatisfiesConditionStar`, `SatisfiesWeakConditionStar`, `canonicalCompletion_mem_bcaSet_of_weakConditionStar`, `bcaSet_eq_singleton_canonicalCompletion_of_conditionStar` |
| §5.2 Containment order (Prop 6, Remark, Lemma 7) | `containmentRel`, `cardOrder`, `containmentRel_satisfiesConditionStar`, `bcaSet_containmentRel`, `containmentRel_ksbMinimizer_iff`, `cardOrder_ne_containmentKSB` |
| §5.3 Partition refinement (Prop 8, non-modularity) | `refinementRel`, `refinementCardOrder`, `refinementRel_satisfiesConditionStar`, `bcaSet_refinementRel`, `finpartition_fin4_not_modularLattice`, `finpartition_not_modularLattice_of_four_le_card` |
| §5.4 Prefix orders (Lemma 9, Prop 10, Ex. 9, Remarks) | `IsPrefixOrder`, `isPrefixOrder_iff_isForestPoset_flip`, `IsPrefixOrder.satisfiesConditionStar`, `bcaSet_of_isPrefixOrder`, `WordUpTo`, `wordOrder`, `wordLengthOrder`, `bcaSet_wordOrder`, `flipWordOrder_one_satisfiesConditionStar`, `flipWordOrder_one_bcaSet`, `flipWordOrder_two_two_bcaSet`, `flipWordOrder_two_two_not_conditionStar`, `flipWordOrder_not_bca_seven_two`, `flipWordOrder_conditionStar_one_two`, `wordOrder_not_lattice` |
| §5.5 Coordinatewise order (Proposition 11) | `coordRel`, `utilitarianRel`, `coordRel_satisfiesConditionStar`, `bcaSet_coordRel` |
