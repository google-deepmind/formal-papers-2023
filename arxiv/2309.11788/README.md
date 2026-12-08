# Formalization of `arxiv-2309.11788`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *New combinatorial perspectives on MVP parking functions and their outcome map* by Thomas Selig and Haoyue Zhu (`arXiv:2309.11788`, `MVP_article.tex`).

## Scope

Every definition, construction, lemma, proposition, theorem, corollary, algorithm, remark, and concrete example in `MVP_article.tex` is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external axiom extensions. Open Conjecture 6.1 is formalized as the named proposition `Combinatorics.MvpLargestFibreConjecture : Prop` in `PaperLib/Combinatorics/ParkingFunction/MvpOutcome.lean`, with its conditional consequence proved in `Papers/arxiv_2309_11788/BoundsEnumeration.lean` together with the small-$n$ sharpness witness at $n = 3$.

All declarations specific to the paper live inside `namespace Papers.arxiv_2309_11788` under `Papers/arxiv_2309_11788/`. General paper-independent definitions and properties of the classical and MVP parking outcome maps, their fibres, decreasing/split permutations, and `Combinatorics.MvpLargestFibreConjecture` live in `PaperLib/Combinatorics/ParkingFunction/MvpOutcome.lean`.

## Module Map

- **`PaperLib/Combinatorics/ParkingFunction/MvpOutcome.lean`** (reusable library module): Classical and MVP parking processes, outcome permutations (`Combinatorics.classicalOutcomePerm`, `Combinatorics.mvpOutcome`), upstream `Combinatorics.parkPerm?` / `Combinatorics.parkingPerm` bridges, outcome fibres (`Combinatorics.classicalFibre`, `Combinatorics.mvpFibre`), collision/swap invariance lemmas, `Combinatorics.decPerm`, `Combinatorics.splitRightPerm`, `Combinatorics.splitRightTwoPerm`, and `Combinatorics.MvpLargestFibreConjecture`.
- **`Papers/arxiv_2309_11788/`**: Umbrella module re-exporting all paper modules.
- **`Papers/arxiv_2309_11788/Defs.lean`**: Inversion sets, left-inversion sets, inversion-set bridges for `SimpleGraph.inversionGraph` (`PaperLib.Combinatorics.Words.DeletionDistance`), `1`-subgraphs (`IsOneSubgraph`, `oneSubgraphs`), maps `pfToSub` and `subToPF`, valid `1`-subgraphs (`IsValidOneSubgraph`, `validOneSubgraphs`), and Examples 1.1, 2.1, 2.4.
- **`Papers/arxiv_2309_11788/Subgraphs.lean`**: Bijection between MVP fibres and valid `1`-subgraphs (Theorem 2.5), Harris upper bound (Corollary 2.7), Examples 2.9–2.10, displacement sum formula (Proposition 2.11), $\overrightarrow{P_2}$-free upper bound (Proposition 2.12), and horizontally separated (HS) lower bound (Proposition 2.13).
- **`Papers/arxiv_2309_11788/PatternAvoidance.lean`**: Equivalence between acyclicity of $G_\pi$, avoidance of patterns $321$ and $3412$, and all $1$-subgraphs of $G_\pi$ being valid (Theorem 2.8), plus star-graph fibre enumerations ($m = 1$ and $n = 1$ cases of $\mathrm{bipart}^{m,n}$).
- **`Papers/arxiv_2309_11788/NonCrossing.lean`**: Non-crossing matchings (`IsNonCrossingMatching`, `nonCrossingMatchings`) and their bijection with Motzkin paths (`nonCrossingEquivMotzkinPath`, cardinality `Nat.motzkin n`).
- **`Papers/arxiv_2309_11788/NonCrossingBijection.lean`**: Characterization of valid `1`-subgraphs of $\mathrm{dec}^n$ as non-crossing matchings and bijection $\Psi_{\mathrm{Sub}\to\mathrm{PF}}$ onto the decreasing MVP fibre (Theorem 3.6), Example 3.7, and Remarks 3.8–3.9.
- **`Papers/arxiv_2309_11788/MotzkinPaths.lean`**: Motzkin parking functions (`IsMotzkinParkingFunction`, `motzkinParkingFunctions`), path characterization (Theorem 3.2), Example 3.3, quotient bijection with Motzkin paths (Theorem 3.4), and unique decreasing-outcome representative per equivalence class (Theorem 3.5).
- **`Papers/arxiv_2309_11788/BipartiteShift.lean`**: Complete bipartite permutations `bipartPerm m n`, graph isomorphism $G_{\mathrm{bipart}^{m,n}} \cong K_{m,n}$, Example 4.1, and the shift bijection for valid `1`-subgraphs omitting vertex $1$ (Lemma 4.3, Example 4.4).
- **`Papers/arxiv_2309_11788/CompleteBipartite.lean`**: Case analysis of valid `1`-subgraphs of $G_{\mathrm{bipart}^{m,2}}$ incident to vertex $1$ (Lemmas 4.5–4.8) and the closed-form enumeration $|\mathcal{O}^{-1}_{\mathrm{MVP}_{m+2}}(\mathrm{bipart}^{m,2})| = m + 1 + \lfloor (m+1)^2 / 2 \rfloor$ (Theorem 4.2).
- **`Papers/arxiv_2309_11788/Sandpile.lean`**: Abelian sandpile model on $K_{n+1}$ (specializing `PaperLib.Combinatorics.Sandpile.Abelian` on `⊤ : SimpleGraph (Option (Fin n))`), topplings, recurrent configurations and Dhar's burning theorem (Theorem 5.1), minimal recurrent configurations as permutations and canonical toppling order (Proposition 5.2, Example 5.3), and the Cori–Rossin bijection with parking functions (Theorem 5.4).
- **`Papers/arxiv_2309_11788/SandpileAlgorithm.lean`**: Algorithm 5.5 (`minrec`), termination (Remark 5.6), Example 5.7, minimal-recurrent output property (Proposition 5.8), outcome preservation (Lemma 5.10), minimal-recurrent canonical toppling outcome (Lemma 5.11), main sandpile-MVP theorem (Theorem 5.9), and the classical parking-function counterpart (Remark 5.12).
- **`Papers/arxiv_2309_11788/BoundsEnumeration.lean`**: $2^{n-1}$ bijection for HS `1`-subgraphs of $\mathrm{dec}^n$, Bell-number bijection (`Nat.bell n`) between $\overrightarrow{P_2}$-free `1`-subgraphs and `Finpartition`s, chain of bounds for $\mathrm{dec}^n$, complete split permutations (`splitLeftPerm`, `splitLeftTwoPerm`), non-matching valid subgraph example for $3421$, and Conjecture 6.1 consequence.
- **`Papers/arxiv_2309_11788/SplitPermutationMap.lean`**: Piecewise shift map `psiNearDec`, forward validity (`psiNearDec_mem_validOneSubgraphs`), and Example 6.2 (`example_dec_split_8`, showing the image parking function is not Motzkin).
- **`Papers/arxiv_2309_11788/SplitPermutation.lean`**: Bijectivity of `psiNearDec` (`psiNearDecEquiv`) and Motzkin enumeration for $\overline{\mathrm{split}}^{2, n-2}$ (Theorem 6.3).

## Key Paper Results

| Paper Item | Source Label | Lean Declaration (`Papers.arxiv_2309_11788.*`) |
| --- | --- | --- |
| Theorem 2.5 | `thm:MVPPF_subgraphs` | `mvpFibreEquivValidOneSubgraphs`, `subToPF_pfToSub`, `pfToSub_subToPF_of_isOneSubgraph` |
| Corollary 2.7 | `cor:Harris_bound` | `card_mvpFibre_eq_card_validOneSubgraphs`, `card_mvpFibre_le_prod_leftInv` |
| Theorem 2.8 | `thm:MVPPF_perm_patterns` | `all_oneSubgraphs_valid_iff_avoids`, `all_oneSubgraphs_valid_iff_isAcyclic`, `isAcyclic_inversionGraph_iff_avoids` |
| Proposition 2.11 | `pro:disp` | `mvpDisplacement_eq_sum_pfToSub` |
| Proposition 2.12 | `pro:upper_bound` | `isP2Free_of_isValidOneSubgraph`, `card_mvpFibre_le_card_p2Free` |
| Proposition 2.13 | `pro:lower_bound` | `isValidOneSubgraph_of_isHorizSeparated`, `card_horizSeparated_le_card_mvpFibre` |
| Theorem 3.2 | `thm:MotzPF_characterisation` | `isMotzkinParkingFunction_iff_isMotzkinStepSeq` |
| Theorem 3.4 | `thm:bij_MotzPFequiv_Motz` | `phiQuotEquivMotzkin` |
| Theorem 3.5 | `thm:bij_prefConfig_Motzkin` | `existsUnique_mvpFibre_decPerm_equiv` |
| Theorem 3.6 | `thm:nonCrossing_dec` | `validOneSubgraphs_decPerm_eq`, `nonCrossingEquivMvpFibreDec`, `card_mvpFibre_decPerm` |
| Theorem 4.2 | `thm:enum_m_2` | `card_mvpFibre_bipartPerm_two` |
| Lemmas 4.3, 4.5–4.8 | `lem:addfirst_valid`, `lem:twoedges_*` | `addFirstValidEquiv`, `isValidOneSubgraph_bipartPerm_two_*` |
| Theorem 5.1 | `thm:characterisation_rec_configs` | `isRecurrentConfig_iff_burning`, `stab_add_allOnesConfig_of_isRecurrentConfig` |
| Proposition 5.2 | `pro:minrec_perm` | `isMinRecurrentConfig_iff`, `isTopplingSeq_add_allOnesConfig_iff_eq_canonTopp` |
| Theorem 5.4 | `thm:bij_rec_pf` | `coriRossinEquiv` |
| Algorithm 5.5 & Prop. 5.8 | `algo:c-minrec`, `pro:c_single_minrec` | `minrec`, `isMinRecurrentConfig_minrec` |
| Theorem 5.9 & Lemmas 5.10–5.11 | `thm:minrec_outcome_CanonTopp`, `lem:algo_outcome_unchanged`, `lem:minrec_CanonTopp_outcome` | `mvpOutcome_coriRossinPF_eq_canonTopp_minrec`, `mvpOutcome?_coriRossinPF_minrecStep`, `mvpOutcome_coriRossinPF_of_isMinRecurrentConfig` |
| Section 6 bounds | `table:bound_comparison` | `card_horizSeparatedOneSubgraphs_decPerm`, `card_p2FreeOneSubgraphs_decPerm`, `card_mvpFibre_decPerm_bounds` |
| Conjecture 6.1 | `conj:largest_fibre` | `Combinatorics.MvpLargestFibreConjecture`, `card_mvpFibre_decPerm_le_splitRightTwoPerm_of_conjecture` |
| Theorem 6.3 | `thm:neardec_Motzkin` | `psiNearDecEquiv`, `card_mvpFibre_splitLeftTwoPerm`, `card_mvpFibre_splitLeftTwoPerm_eq_motzkin` |

## Source & Attribution

- **Title**: *New combinatorial perspectives on MVP parking functions and their outcome map*
- **Author(s)**: Thomas Selig, Haoyue Zhu
- **Copyright**: Copyright © 2023 Thomas Selig, Haoyue Zhu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.11788 (`arXiv:2309.11788v2`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

Source: Thomas Selig and Haoyue Zhu, *New combinatorial perspectives on MVP parking functions and their outcome map*, `arXiv:2309.11788` (`MVP_article.tex`).

All definitions and results are formalized using 0-indexed `Fin n` coordinates under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no substantive divergences from the source paper.
