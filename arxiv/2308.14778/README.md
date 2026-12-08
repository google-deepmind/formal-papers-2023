# A Precise Condition for Independent Transversals in Bipartite Covers (`arXiv:2308.14778v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Stijn Cambie, Penny Haxell, Ross J. Kang, and Ronen Wdowinski, *A Precise Condition for Independent Transversals in Bipartite Covers*.

## Source & Attribution

- **Title**: *A Precise Condition for Independent Transversals in Bipartite Covers*
- **Author(s)**: Stijn Cambie, Penny Haxell, Ross J. Kang, Ronen Wdowinski
- **Copyright**: Copyright © 2023 Stijn Cambie, Penny Haxell, Ross J. Kang, Ronen Wdowinski (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.14778 (`arXiv:2308.14778v2`, updated 2024-02-19; initially submitted 2023-08-28); DOI: https://doi.org/10.1137/23m1600384; SIAM Journal on Discrete Mathematics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) documentation are an AI-generated mathematical formalization adapted from the source manuscript. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Explicit conjecture hypotheses (not kernel axioms):** Results concerning open conjectures (Conjecture 1.1, Conjecture 1.1 redux, Conjecture 1.8, and Theorem 1.9 with its $1 + o(1)$ variant) take the canonical `SimpleGraph.AlonKrivelevichConjecture`, `SimpleGraph.AlonKrivelevichConjectureWith`, `SimpleGraph.AlonKrivelevichAsymptoticConjecture`, `SimpleGraph.AlonKrivelevichAsymptoticWith`, `SimpleGraph.AlonKrivelevichReduxConjecture`, `SimpleGraph.AlonKrivelevichColourDegreeConjecture`, `SimpleGraph.AlonKrivelevichColourDegreeConjectureWith`, and `SimpleGraph.AlonKrivelevichColourDegreeAsymptoticConjecture` `Prop` definitions from `PaperLib.Combinatorics.SimpleGraph.BipartiteListColoring` as explicit hypotheses. All other results—including Problem 1.2, Theorem 1.3, Theorem 1.4, Corollary 1.5, Theorem 1.6, Proposition 1.7, Theorem 2.1, Lemma 3.1, Observation 3.2, Phases I–III (Lemmas 3.3 and 3.4), Proposition 4.1, and both TikZ graph constructions (Figures 1 and 2)—are unconditional under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Map

- [Papers/arxiv_2308_14778/](Papers/arxiv_2308_14778/) — root export importing all submodules (namespace `Papers.arxiv_2308_14778`).
- [GraphJoining.lean](Papers/arxiv_2308_14778/GraphJoining.lean) — disjoint vertex-partitioned graph joining (Lemma 3.1), $(k_A, k_B, D_A, D_B)$-graphs (`KBDAGraph`), deficits, and class-distribution/shrinking/degree-weakening operations.
- [SufficientCondition.lean](Papers/arxiv_2308_14778/SufficientCondition.lean) — Haxell's minimal total-domination lemma (Theorem 2.1), sufficient condition $D_B / k_A + D_A / k_B \le 1$ (Theorem 1.3), positive half of Corollary 1.5, and non-vacuity witnesses.
- [SharpnessConstruction.lean](Papers/arxiv_2308_14778/SharpnessConstruction.lean) — parameter normalization (Observation 3.2), Phases I–III (Lemma 3.3, Phase I Claim, Lemma 3.4), sharpness construction (Theorem 1.4), symmetric characterization (Corollary 1.5), and full `↔` resolution of Problem 1.2.
- [AsymmetricAndListCovers.lean](Papers/arxiv_2308_14778/AsymmetricAndListCovers.lean) — Alon–Krivelevich conjecture equivalences and colour-degree implications (Conjecture 1.1, Conjecture 1.1 redux, Conjecture 1.8, Theorem 1.9), correspondence-cover threshold (Theorem 1.6), and asymmetric $(2D^2, 2)$ / $(2D^2 - 1, 2)$ results (Proposition 1.7, auxiliary pair graph $H'(J)$, and Proposition 4.1).
- [FigureWitnesses.lean](Papers/arxiv_2308_14778/FigureWitnesses.lean) — explicit TikZ witnesses for parameters $(5, 5, 3, 3)$ (Figure 1) and $(5, 6, 3, 3)$ (Figure 2) and their induced subgraph embedding.

## Statement Correspondence

| Source item (`bihaxell.tex`) | Lean declaration(s) |
| :--- | :--- |
| Conjecture 1.1 & Conjecture 1.1 redux | `conjAlKr_iff_redux` |
| Problem 1.2 | `problemCaKa22_iff`, `problemCaKa22_exact_maxDegree_iff` |
| Theorem 1.3 | `hasIndepTransversal_of_ratio_le_one`, `thm_main_exact_maxDegree`, `exists_asymmetric_bipartiteCover_hasIndepTransversal` |
| Theorem 1.4 | `thm_sharp`, `thm_sharp_exact_maxDegree`, `exists_sharpness_witness_5_6_3_3` |
| Corollary 1.5 | `hasIndepTransversal_of_ge_two_mul_degree`, `hasIndepTransversal_two_mul_degree`, `hasIndepTransversal_two_mul_maxDegree`, `hasIndepTransversal_two_mul_exact_maxDegree`, `cor_symmetric_neg`, `cor_symmetric`, `exists_symmetric_bipartiteCover_hasIndepTransversal` |
| Figure 1 | `fig1Graph`, `fig1Part`, `fig1_witness` |
| Theorem 1.6 | `thm_coupon_upper`, `thm_coupon_lower`, `thm_coupon` |
| Proposition 1.7 | `prop_caka22`, `exists_caka22_witness` |
| Conjecture 1.8 | `conjAlKrcolourdegree_def` |
| Theorem 1.9 | `alonKrivelevich_implies_colourDegree_paper_bound`, `alonKrivelevich_implies_colourDegree`, `alonKrivelevichAsymptoticWith_implies_colourDegree_ge`, `alonKrivelevichAsymptoticWith_implies_colourDegree`, `alonKrivelevich_asymptotic_implies_colourDegree`, `thm_alonKrivelevich_colourDegree`, `conjAlKr_iff_colourDegree`, `conjAlKr_asymptotic_iff_colourDegree` |
| Theorem 2.1 | `minimal_it_lemma`, `exists_minimal_it_witness` |
| Lemma 3.1 | `join_bipartite_not_hasIndepTransversal`, `join_bipartite_card_parts`, `KBDAGraph.joinDistributeA`, `KBDAGraph.joinDistributeA_not_hasIndepTransversal`, `KBDAGraph.joinDistributeB`, `KBDAGraph.joinDistributeB_not_hasIndepTransversal` |
| Figure 2 | `fig2Graph`, `fig2Part`, `fig2_witness`, `fig1ToFig2`, `fig1_subgraph_fig2` |
| Observation 3.2 | `exists_ratio_excess_pos`, `ReducedParams`, `reduceParams`, `liftFullKBDAGraph` |
| Lemma 3.3 | `PhaseIState`, `phaseI_props` |
| Claim (Section 3, Phase I, unnumbered) | `phaseI_claim_nat`, `phaseI_claim` |
| Lemma 3.4 | `phaseII_props` |
| Section 3, Phase III | `exists_full_kbda_of_reduced`, `exists_full_kbda` |
| Proposition 4.1 | `pairAuxGraph`, `prop_caka22sharp` |
| Claim 1 (Section 4, Proof of Proposition 4.1, unnumbered) | `caka22UnitGraph`, `caka22UnitPair`, `caka22UnitPairAuxIso`, `caka22_claim1` |
| Claim 2 (Section 4, Proof of Proposition 4.1, unnumbered) | `caka22CopiesGraph`, `caka22CopiesPair`, `caka22CopiesPairAuxIso`, `caka22_claim2` |

## Formalization Notes

None.
