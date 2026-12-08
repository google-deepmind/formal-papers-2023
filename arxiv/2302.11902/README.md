# On Price-Induced Minmax Matchings (`arXiv:2302.11902`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of *On price-induced minmax matchings* by Christoph Dürr, Mathieu Mari, and Ulrike Schmidt-Kraepelin (`arXiv:2302.11902`).

All definitions, characterizations, upper-bound results, lower-bound results, examples, and counterexamples are proved with zero `sorry`s strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), reusing `Mathlib`'s `SimpleGraph`, `SimpleGraph.Subgraph.IsMatching`, and `SimpleGraph.Walk` together with `SimpleGraph.petersenGraph` from `PaperLib.Combinatorics.GraphMinor.Subdivision.Subcubic`. The literal unrestricted `(1/2 + 2/n)|M*|` lower bound stated in Section 4 Proposition 2 fails when `|M*|` is odd (including on the Petersen graph of Proposition 1 and on Figure 1); this package includes compiling counterexamples under standard Lean axioms alongside the sharp repaired statements (exact `(1/2 + 2/n)|M*|` for even `|M*|`, unconditional `(1/2 + 1/n)|M*|` for all parities, and universal `⌊|M*|/2⌋ + 1` for every graph with `|M*| > 0`).

## Source & Attribution

- **Title**: *On price-induced minmax matchings*
- **Author(s)**: Christoph Dürr, Mathieu Mari, Ulrike Schmidt-Kraepelin
- **Copyright**: Copyright © 2023 Christoph Dürr, Mathieu Mari, Ulrike Schmidt-Kraepelin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.11902 (`arXiv:2302.11902v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live inside `namespace Papers.arxiv_2302_11902` under `Papers/arxiv_2302_11902/`.

| Module | Contents |
| :--- | :--- |
| `Papers.arxiv_2302_11902.Defs` | Core definitions (`priceSubgraph`, `edgeSubgraph`, `IsKeepable`, `IsMaximalMatching`, `IsMaximumMatching`, `IsMinmaxMatching`, `matchingNumber`, `minmaxMatchingSize`, `minmaxRatio`, `competitiveRatio`, `IsAlternatingWalk`, `HasAlternatingWalk`, `IsOrderedPartition`, `EdgeLabel`, `refineStep`, `refineSeq`, `keptEdges`), matching API, and graph-isomorphism invariance |
| `Papers.arxiv_2302_11902.Keepable` | Section 2 characterizations of keepable edge sets: Lemma 1 (`lem:alternating`), complement symmetry, Corollary 1 (`cor:order`), Corollary 2 (`cor:partition`), empty-part simplification, and the Figure 1 (`fig:3-2`) example |
| `Papers.arxiv_2302_11902.Refinement` | Section 2 Lemma 2 (`lem:refinement`): iterative dynamic-label refinement characterization of keepable edge sets |
| `Papers.arxiv_2302_11902.UpperBound` | Section 3 Proposition 1 (`sec:upper`): Petersen graph upper bound (`matchingNumber = 5`, `minmaxMatchingSize = 3`, `petersenGraph_minmax_le_three`, `competitiveRatio = 3 / 5`) |
| `Papers.arxiv_2302_11902.LowerBound` | Section 4 Proposition 2 (`sec:P3`): refinement algorithm, universal `⌊|M*|/2⌋ + 1` bound, repaired even-`|M*|` `(1/2 + 2/n)|M*|` bound, unconditional `(1/2 + 1/n)|M*|` bound, counterexamples to the literal unrestricted statement, `pathThreeGraph` tightness witness, and Figure 7 (`fig:refine_too_much`) |

## Main Results

| Paper Item (`main.tex`) | Lean Declaration (`Papers.arxiv_2302_11902.*`) |
| :--- | :--- |
| Figure 1 (`fig:3-2`, lines 113–131) | `figOneGraph`, `not_isKeepable_figOneMatching`, `matchingNumber_figOneGraph`, `minmaxMatchingSize_figOneGraph`, `competitiveRatio_figOneGraph` |
| Lemma 1 (`lem:alternating`, lines 133–138) | `isKeepable_iff_not_hasAlternatingWalk`, `isKeepable_iff_exists_real_prices`, `isKeepable_iff_exists_nonneg_prices` |
| Complement symmetry remark (line 148) | `isKeepable_sdiff_iff` |
| Corollary 1 (`cor:order`, lines 150–156) | `isKeepable_iff_exists_order` |
| Corollary 2 (`cor:partition`, lines 158–168) | `isKeepable_iff_exists_orderedPartition`, `orderedPartition_merge_empty` |
| Lemma 2 (`lem:refinement`, lines 289–323) | `isKeepable_iff_exists_refinement` |
| Proposition 1 (`sec:upper`, lines 330–571) | `matchingNumber_petersenGraph`, `minmaxMatchingSize_petersenGraph`, `petersenGraph_minmax_le_three`, `competitiveRatio_petersenGraph`, `petersenGraph_upper_bound` |
| Section 4 refinement algorithm (lines 626–642) | `exists_refinement_minmaxMatchingSize_ge_div_two_add_one`, `exists_prices_minmaxMatchingSize_ge_div_two_add_one` |
| Proposition 2 — repaired for even `|M*|` (lines 585–588) | `exists_prices_minmaxMatchingSize_ge_half_add_two_div_card_of_even`, `half_add_two_div_card_le_competitiveRatio_of_even` |
| Proposition 2 — universal all-parity bound | `exists_prices_minmaxMatchingSize_ge_half_add_one_div_card`, `half_add_one_div_card_le_competitiveRatio` |
| Proposition 2 — counterexamples to unrestricted bound | `petersenGraph_refutes_literal_prop2`, `figOneGraph_refutes_literal_prop2`, `completeGraph_fin2_refutes_literal_prop2`, `not_forall_half_add_two_div_card` |
| Path of length 3 tightness example (line 582) | `pathThreeGraph`, `matchingNumber_pathThreeGraph`, `minmaxMatchingSize_pathThreeGraph`, `competitiveRatio_pathThreeGraph` |
| Figure 7 extended-refinement example (`fig:refine_too_much`, lines 645–678) | `figSevenGraph`, `matchingNumber_figSevenGraph`, `minmaxMatchingSize_figSevenGraph`, `minmaxMatchingSize_figSevenGraph_refined` |

## Formalization Notes

- **Parity condition in Section 4 Proposition 2 (`main.tex:585-588`, proof step `main.tex:639`, `arXiv:2302.11902`):** Proposition 2 states that for every graph $G = (V, E)$ on $n$ vertices with maximum matching $M^*$, there exist prices inducing a subgraph $G_p$ whose minmax matching size is at least $(1/2 + 2/n)|M^*|$. In the proof (`main.tex:631, 639`), the refinement algorithm stops once a minmax matching $M$ satisfies $|M| > |M^*|/2$, from which the text concludes $|M| \ge |M^*|/2 + 1 \ge (1/2 + 2/n)|M^*|$. Because $|M|$ is an integer, the implication $|M| > |M^*|/2 \implies |M| \ge |M^*|/2 + 1$ holds when $|M^*|$ is even, whereas for odd $|M^*|$ it yields only $|M| \ge (|M^*| + 1)/2 = |M^*|/2 + 1/2 \ge (1/2 + 1/n)|M^*|$. Consequently, the unrestricted $(1/2 + 2/n)|M^*|$ bound does not hold for odd $|M^*|$:
  - On the Petersen graph (`n = 10`, `|M*| = 5`), Proposition 1 shows every pricing achieves minmax matching size at most `3 < 7/2 = (1/2 + 2/10) * 5` (`Papers.arxiv_2302_11902.petersenGraph_refutes_literal_prop2`).
  - On Figure 1 (`n = 6`, `|M*| = 3`), every pricing achieves minmax matching size at most `2 < 5/2 = (1/2 + 2/6) * 3` (`Papers.arxiv_2302_11902.figOneGraph_refutes_literal_prop2`).
  - On the single-edge graph $K_2$ (`n = 2`, `|M*| = 1`), every pricing achieves minmax matching size at most `1 < 3/2 = (1/2 + 2/2) * 1` (`Papers.arxiv_2302_11902.completeGraph_fin2_refutes_literal_prop2`, yielding the universal negation `Papers.arxiv_2302_11902.not_forall_half_add_two_div_card`).
  - **Repaired theorems proved in `LowerBound.lean`:**
    1. For every finite graph with `0 < matchingNumber G`, `exists_prices_minmaxMatchingSize_ge_div_two_add_one` achieves integer minmax matching size at least `matchingNumber G / 2 + 1`.
    2. Assuming `Even (matchingNumber G)` and `0 < Fintype.card V` (witnessed non-trivially by `pathThreeGraph`), `exists_prices_minmaxMatchingSize_ge_half_add_two_div_card_of_even` and `half_add_two_div_card_le_competitiveRatio_of_even` recover the exact $(1/2 + 2/n)|M^*|$ bound.
    3. For every finite nonempty graph regardless of parity, `exists_prices_minmaxMatchingSize_ge_half_add_one_div_card` and `half_add_one_div_card_le_competitiveRatio` establish the tight universal bound $(1/2 + 1/n)|M^*|$ (attained on $K_2$, Figure 1, and the Petersen graph).

## Implementation Notes

- Propositions 1 and 2 (`main.tex:331, 586`) write $p : E \to [0, 1]$ where the problem definition (`main.tex:49, 67, 108`) uses vertex prices $p : V \to [0, 1]$ with $E_p = \{uv \in E : p(u) + p(v) \le 1\}$; the formalization uniformly uses vertex prices $p : V \to [0, 1]$ (`priceSubgraph`).
- The proof of Lemma 2 (`lem:refinement`, `main.tex:305-323`) pairs adjacent parts when doubling the partition from $2^k$ to $2^{k+1}$ blocks; `Refinement.lean` constructs the exact parent partition $A_{2i-1} = C_{4i-3} \cup C_{4i-1}$, $A_{2i} = C_{4i-2} \cup C_{4i}$ with refinement set $B = \bigcup_i (C_{4i-2} \cup C_{4i-1})$ so that the statement of Lemma 2 holds verbatim.
- For Proposition 1 (`UpperBound.lean`), rather than invoking an external LP solver, we formalize the $S_5$ automorphism group of `SimpleGraph.petersenGraph` to reduce any putative pricing with minmax matching size $\ge 4$ to two 4-edge matching orbits and certify infeasibility in both orbits via kernel-checked (`decide`) case-split refutation trees whose leaves are maximal matchings of size $3$ or closed even alternating walks (invoking Lemma 1).
