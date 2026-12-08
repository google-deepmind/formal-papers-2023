# Extremal Fitting CQs do not Generalize (`arXiv:2312.03407`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Extremal Fitting CQs do not Generalize* by Balder ten Cate, Maurice Funk,
Jean Christoph Jung, and Carsten Lutz.

## Source & Attribution

- **Title**: *Extremal Fitting CQs do not Generalize*
- **Author(s)**: Balder ten Cate, Maurice Funk, Jean Christoph Jung, Carsten Lutz
- **Copyright**: Copyright © 2023 Balder ten Cate, Maurice Funk, Jean Christoph Jung, Carsten Lutz (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.03407 (`arXiv:2312.03407v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Structure

Entrypoint module: `Papers/arxiv_2312_03407/` (`namespace Papers.arxiv_2312_03407`).

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2312_03407/Defs.lean` | Schemas (`Schema`, `Schema.size`), facts, database instances, data examples, safe CQs (`ConjunctiveQuery`), homomorphisms, Chandra–Merlin characterizations (`eval_iff_hom`, `contained_iff_hom`), labeled examples, and `Fits` |
| `Papers/arxiv_2312_03407/ExtremalFittings.lean` | Most-specific, strongly/weakly most-general fittings, bases of most-general fittings, finite direct products, relativized homomorphism dualities (Definition 2), Theorem 2, and Theorem 3 |
| `Papers/arxiv_2312_03407/PACLearning.lean` | PAC learning & sample-efficient PAC learning (Definition 1), fitting algorithm classes with non-vacuity witnesses, and Theorem 1 (Occam bound via `Cslib` & `CslibFrontier`) |
| `Papers/arxiv_2312_03407/PathDuality.lean` | Path instances (`PathPresentation`, `IsPathExample`) and Lemma 1 (`exists_path_hom_duality`) |
| `Papers/arxiv_2312_03407/PathDualityPolyTime.lean` | Multi-tape Turing-machine polynomial-time computability (`pathDualEncoded_computableInPolyTime`) and correctness (`lemma1_path_hom_duality_polyTime`) of Lemma 1 |
| `Papers/arxiv_2312_03407/MostGeneralNotPAC.lean` | Figure 1 example (`figure1_example`), Section 3 join-duality Claim (`mgJoin_isHomDuality`), and Theorem 4 (strongly and weakly most-general fitting algorithms are not sample-efficient PAC learners) |
| `Papers/arxiv_2312_03407/MostSpecificNotPAC.lean` | Theorem 5 (most-specific fitting algorithms are not sample-efficient PAC learners) |

## Mapping to Paper Claims

| Paper item (`main.tex`) | Lean declaration (`Papers.arxiv_2312_03407.*`) |
| :--- | :--- |
| Section 2.1 (Chandra–Merlin, fitting convexity) | `ConjunctiveQuery.eval_iff_hom`, `ConjunctiveQuery.contained_iff_hom`, `ConjunctiveQuery.Fits.of_contained_between` |
| Definition 1 (`def:efflearn`, sample-efficient PAC learning) | `IsPolyBoundedSampleSize`, `IsPACLearningAlgorithm`, `IsSampleEfficientPACLearningAlgorithm`, `IsSampleEfficientPACLearningAlgorithmAllArities` |
| Theorem 1 (IPL 2024: smallest fitting algorithms are sample-efficient PAC learners, for every arity `k`) | `smallest_fitting_is_sample_efficient_pac` |
| Section 2.2 (basis/weakly/strongly most-general & weak most-specific relations) | `weaklyMostSpecific_iff_mostSpecific`, `stronglyMostGeneral_singleton_basis`, `weaklyMostGeneral_of_minimal_basis`, `stronglyMostGeneral_equiv_weaklyMostGeneral`, `stronglyMostGeneral_of_weaklyMostGeneral_of_exists`, `fits_iff_between_mostSpecific_and_basis` |
| Theorem 2 (`thm:most-specific-fitting-chara`, PODS 2023) | `most_specific_fitting_iff`, `exists_mostSpecificFitting_of_exists_fitting` |
| Definition 2 (relativized homomorphism duality) | `IsHomDualityRelativeTo` |
| Theorem 3 (`thm:most-general-fitting-chara`, PODS 2023) | `basis_most_general_fitting_iff`, `strongly_most_general_fitting_iff`, `strongly_most_general_fitting_iff_of_pos_singleton` |
| Lemma 1 (`lem:path-dual`, path duality + poly-time) | `exists_path_hom_duality`, `pathDualEncoded_computableInPolyTime`, `lemma1_path_hom_duality_polyTime`, `length_encPath_le` |
| Figure 1 (`fig:example`, `n = 2` duality witness) | `figure1_example` |
| Section 3 Claim (join duality) | `mgJoin_isHomDuality`, `mgEmptyCQ_isHomDuality` |
| Theorem 4 (`thm:most-general-not-sample-efficient`) | `strongly_most_general_not_sample_efficient_pac`, `weakly_most_general_not_sample_efficient_pac`, `minimal_basis_most_general_not_sample_efficient_pac`, `strongly_most_general_not_sample_efficient_pac_all_arities`, `weakly_most_general_not_sample_efficient_pac_all_arities`, `minimal_basis_most_general_not_sample_efficient_pac_all_arities` |
| Theorem 5 (`thm:most-specific-is-not-sample-efficient`) | `most_specific_not_sample_efficient_pac`, `most_specific_not_sample_efficient_pac_all_arities` |

## Upstream Libraries Reused

- **Mathlib**: finite sets, finsets/fintypes, combinatorics (`Nat.choose_le_middle`, `Nat.sum_range_choose`), multivariate polynomials (`MvPolynomial`), probability mass functions (`PMF`), and measure theory (`MeasureTheory`).
- **Cslib**: `Cslib.MachineLearning.PACLearning.Defs` (`Cslib.MachineLearning.PACLearning.error`, `LabeledSample`).
- **CslibFrontier**: `CslibFrontier.MachineLearning.PACLearning.FiniteClass` (`measure_pi_exists_consistent_lt_error_le_card_mul_pow`, `natCast_mul_one_sub_ofReal_pow_le`) for Theorem 1, and `CslibFrontier.Computability.Machines.Turing.MultiTape.*` (`Turing.MultiTapeTM.ComputableInPolyTime`, `encList`, `encPair`, `encUnary`) for the polynomial-time computability clause of Lemma 1.

## Scope & Modeling Notes

- **Safe CQs and active-domain semantics**: Following Section 2.1 of the paper, every answer variable of a CQ occurs in its body (`ans_mem_adom`) and every distinguished tuple of a data example lies in the active domain (`tuple_mem_adom`). All edge cases under safe CQs—including the length-1 empty-unary case in Lemma 1 (`I = {R₁(a₀, a₁)}`) and the empty negative-sample case `S' = ∅` in Theorem 4 (handled via `mgEmptyCQ`, i.e., `q*(y₀) :- R(y₀, y₁)`)—are proved explicitly without extra hypotheses.
- **Schema encoding size**: `Schema.size` is defined as `∑ r : S.Rel, (S.arity r + 1)`, matching standard schema encoding size so that Theorem 1 holds unconditionally for arbitrary arities while `mgSchema.size = 7` and `msSchema.size = 5` remain constant in Theorems 4 and 5.
- **Non-vacuity witnesses**: `exists_smallestFittingAlg`, `exists_mostSpecificFittingAlg`, `exists_stronglyMostGeneralFittingAlg`, `exists_weaklyMostGeneralFittingAlg`, and `exists_minimalBasisMostGeneralFittingAlg` in `PACLearning.lean` verify that all five fitting-algorithm classes quantified over in Theorems 1, 4, and 5 are inhabited.
