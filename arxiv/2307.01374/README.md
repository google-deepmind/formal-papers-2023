# On Restricted Intersections and the Sunflower Problem (`arXiv:2307.01374`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jeremy Chizewer, *On Restricted Intersections and the Sunflower Problem*
(`arXiv:2307.01374v2`, 2023; published in *Graphs and Combinatorics*, 2024, DOI
`10.1007/s00373-024-02760-1`).

All results in this formalization (including the cited external lemmas of Deza, Alweiss–Lovett–Wu–Zhang,
and Rao) are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`), with no custom axioms or unproved external hypotheses.

## Source & Attribution

- **Title**: *On Restricted Intersections and the Sunflower Problem*
- **Author(s)**: Jeremy Chizewer
- **Copyright**: Copyright © 2023 Jeremy Chizewer (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.01374 (`arXiv:2307.01374v2`, 2023); published in *Graphs and Combinatorics* (2024), DOI: https://doi.org/10.1007/s00373-024-02760-1
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All paper-specific declarations live in `namespace Papers.arxiv_2307_01374` and are exported by
`Papers/arxiv_2307_01374/`:

- [`Papers/arxiv_2307_01374/Defs.lean`](Papers/arxiv_2307_01374/Defs.lean): Core definitions (`HasRSunflower`,
  `IsRSunflowerFree`, `IsDIntersecting`, `IsKappaSpread`, `IsWeightFunction`, `WeightProfile`,
  `IsProfileSpread`, `IsFamilyProfileSpread`, `IsSatisfying`, `IsProfileSatisfying`, `IsGoodPair`,
  `IsBadPair`, `badMembers`, `ErdosRadoSunflowerConjectureAt`, `LinearIntersectionQuestion`),
  built on canonical `Set.IsSunflower`, `Set.IsIntersectingOf`, `Finset.linkAt`, `Finset.starAt`,
  `BooleanFunction.pBiasedMeasure`, and `BooleanFunction.upperClosureFamily`.
- [`Papers/arxiv_2307_01374/LIntersecting.lean`](Papers/arxiv_2307_01374/LIntersecting.lean): Section 2 gap-list and
  multinomial factorial bounds, Claim 2.3 (`hasRSunflower_of_lIntersecting_claim`),
  and Theorem 1.4 (`hasRSunflower_of_lIntersecting`).
- [`Papers/arxiv_2307_01374/DIntersecting.lean`](Papers/arxiv_2307_01374/DIntersecting.lean): Section 3 bad-pair encoding
  bounds (`expected_card_badMembers_le`, `card_badPairs_fixed_size`), Lemma 3.7
  (`isSatisfying_of_dIntersecting_profileSpread`), Theorem 1.5
  (`hasRSunflower_of_dIntersecting`), and Corollary 1.6
  (`exists_large_inter_of_isRSunflowerFree`).
- [`Papers/arxiv_2307_01374/Discussion.lean`](Papers/arxiv_2307_01374/Discussion.lean): Equivalence of Question 1.7
  and Conjecture 1.2 (`linearIntersectionQuestion_iff_erdosRadoSunflowerConjectureAt`),
  the Section 4 direct Erdős–Rado bound for `d`-intersecting families
  (`hasRSunflower_of_dIntersecting_erdosRado`), and the Section 4 asymptotic comparison
  (`erdosRado_bound_ge_dIntersecting_bound`).

### Reusable Library Prerequisites

Paper-independent combinatorial prerequisites proved unconditionally under standard Lean axioms in
`PaperLib/`:

- `PaperLib.Combinatorics.SetFamily.DezaSunflower`: Deza's (1974) exact-intersection sunflower
  theorem (`Finset.isSunflower_of_sized_isIntersectingOf_singleton`,
  `Finset.exists_isSunflowerWithCore_of_sized_isIntersectingOf_singleton`) and Fano-plane sharpness
  at `n = 3, t = 1` (`Finset.deza_bound_sharp_three`).
- `PaperLib.Combinatorics.SetFamily.SpreadSatisfaction`: ALWZ Lemma 1.6 pairwise-disjointness
  criterion (`BooleanFunction.exists_pairwise_disjoint_of_pBiasedMeasure_gt`) with sharpness
  witnesses, and Rao's Lemma 4 spread-satisfaction theorem
  (`BooleanFunction.rao_spread_measure_satisfaction`,
  `BooleanFunction.rao_weighted_spread_satisfaction`,
  `BooleanFunction.rao_spread_family_satisfaction`).

## Main Results Correspondence

| Paper Result (`main.tex`) | Lean Declaration |
| --- | --- |
| Lemma 2.1 (Deza 1974) | `Finset.isSunflower_of_sized_isIntersectingOf_singleton` |
| Claim 2.3, Eq. (1) | `Papers.arxiv_2307_01374.hasRSunflower_of_lIntersecting_claim` |
| Theorem 1.4 | `Papers.arxiv_2307_01374.hasRSunflower_of_lIntersecting` |
| Lemma 3.5 (ALWZ Lemma 1.6) | `BooleanFunction.exists_pairwise_disjoint_of_pBiasedMeasure_gt` |
| Lemma 3.6 (Rao Lemma 4) | `BooleanFunction.rao_weighted_spread_satisfaction` |
| Lemma 3.7 | `Papers.arxiv_2307_01374.isSatisfying_of_dIntersecting_profileSpread` |
| Theorem 1.5 | `Papers.arxiv_2307_01374.hasRSunflower_of_dIntersecting` |
| Corollary 1.6 | `Papers.arxiv_2307_01374.exists_large_inter_of_isRSunflowerFree` |
| Equivalence of Question 1.7 and Conjecture 1.2 | `Papers.arxiv_2307_01374.linearIntersectionQuestion_iff_erdosRadoSunflowerConjectureAt` |
| Section 4 Erdős–Rado `d`-intersecting bound | `Papers.arxiv_2307_01374.hasRSunflower_of_dIntersecting_erdosRado` |
| Section 4 asymptotic comparison | `Papers.arxiv_2307_01374.erdosRado_bound_ge_dIntersecting_bound` |

## Formalization Notes

The formalization follows the preprint closely, making a few implicit conventions and minor
notational clarifications explicit:

- **Lemma 2.1 (Deza 1974)**: In the source preprint, the size hypothesis is printed as
  `ℱ ≥ n^2 - n + 2` without cardinality bars; the formalization states the intended cardinality
  bound `#ℱ ≥ n^2 - n + 2` (`Finset.isSunflower_of_sized_isIntersectingOf_singleton`).
- **Theorem 1.4 (`hasRSunflower_of_lIntersecting`)**: The formalization keeps the source hypothesis
  `1 ≤ #L` and accommodates arbitrary finite `L : Finset ℕ` (including elements `≥ n`) by
  filtering to `L.filter (· < n)`.
- **Lemma 3.6 (`BooleanFunction.rao_weighted_spread_satisfaction`, Rao Lemma 4)**: The
  formalization generalizes from `n`-uniform multiset families to real-weighted families of sets of
  size at most `n`, and makes the implicit hypothesis `1 ≤ n` explicit (ensuring `log(n / β) > 0`).
- **Lemma 3.7 (`isSatisfying_of_dIntersecting_profileSpread`) and spread definitions**: The
  formalization makes several implicit hypotheses from Section 3 explicit:
  - `p < 1`, `δ < 1`, and `β' + (2 / p)^n / (δ * #ℱ) < 1`, matching `0 < α, β < 1` in
    Definition 3.4 and `(1 - δ) * #ℱ ≥ 0`;
  - nonnegative weights `∀ F ∈ ℱ, 0 ≤ σ F` in `IsFamilyProfileSpread` (matching multiset weights);
  - nonempty subsets `1 ≤ #T ≤ s.width` in `IsProfileSpread` (with the `T = ∅` condition handled by
    `s.bound 0 ≤ ∑ F ∈ ℱ, σ F`).
  - To avoid integrality assumptions on `p * |X|`, the proof of Lemma 3.7 uses the `p`-biased
    product distribution directly (`expected_card_badMembers_le`), while the fixed-size subset
    encoding bound (`card_badPairs_fixed_size`) is also proved.
- **Corollary 1.6 (`exists_large_inter_of_isRSunflowerFree`)**: Distinctness `F₁ ≠ F₂` is stated
  explicitly as intended, and the constant `c > 0` depends only on `C > 1` (independent of `r`).
- **Section 4 asymptotic comparison (`erdosRado_bound_ge_dIntersecting_bound`)**: The formalization
  makes the implicit regime hypotheses `3 ≤ r ≤ log n` and `d ≤ n` explicit so that `(n - d)!` and
  the asymptotic comparison with Corollary 1.6 are well-defined.

Source: Jeremy Chizewer, *On Restricted Intersections and the Sunflower Problem*
(`arXiv:2307.01374v2`, 2023; *Graphs and Combinatorics*, 2024, DOI `10.1007/s00373-024-02760-1`,
`main.tex`).
