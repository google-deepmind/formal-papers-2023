# EFX Allocations for Indivisible Chores: Matching-Based Approach (`arXiv:2305.04168`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 (`v4.36.0`) formalization of all definitions, examples, observations, lemmas,
corollaries, claims, algorithms, and theorems from Yusuke Kobayashi, Ryoga Mahara, and Souta
Sakamoto, *EFX Allocations for Indivisible Chores: Matching-Based Approach* (`arXiv:2305.04168v1`).
All results are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) with zero `sorry`s and zero external megatheorem axioms.

## Source & Attribution

- **Title**: *EFX Allocations for Indivisible Chores: Matching-Based Approach*
- **Author(s)**: Yusuke Kobayashi, Ryoga Mahara, Souta Sakamoto
- **Copyright**: Copyright © 2023 Yusuke Kobayashi, Ryoga Mahara, Souta Sakamoto (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.04168 (`arXiv:2305.04168v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

All declarations live inside `namespace Papers.arxiv_2305_04168` and are re-exported by
[`Papers/arxiv_2305_04168/`](Papers/arxiv_2305_04168/).

| Module | Source section | Contents |
| :--- | :--- | :--- |
| [`Basic.lean`](Papers/arxiv_2305_04168/Basic.lean) | Section 2 | Chore envy, EFX, EFX-graph $G_A$, minimum-cost edge set $E_A^{\min}$, computable matching extraction, Example 2.1, Observations 2.2–2.3, Lemma 2.4, Corollary 2.5 |
| [`AtMostTwoN.lean`](Papers/arxiv_2305_04168/AtMostTwoN.lean) | Section 3 | Computable Algorithm 1 (`alg1`, `alg1Timed`), Claim 3.2, Theorem 3.1 ($m \le 2n$; summarized as Result 1.1) |
| [`IdenticalOrdering.lean`](Papers/arxiv_2305_04168/IdenticalOrdering.lean) | Section 4 | Identical ordering costs, Lemma 4.2, computable Algorithm 2 (`alg2`, `alg2Timed`), Theorem 4.1 ($n - 1$ identical ordering + Section 4 general monotone remark; summarized as Result 1.2) |
| [`RoundRobin.lean`](Papers/arxiv_2305_04168/RoundRobin.lean) | Section 5 | Computable Round-Robin algorithm (`roundRobinChores`, `roundRobinChoresTimed`), last-round indices $r_i$, Lemma 5.2, 3-agent last-round ordering construction |
| [`Bivalued.lean`](Papers/arxiv_2305_04168/Bivalued.lean) | Section 5 | Personalized bi-valued costs, computable normalization, 4-way chore classification, computable recursive EFX algorithm (`alg3`, `alg3Timed`), Theorem 5.1 (summarized as Result 1.3) |
| [`Witnesses.lean`](Papers/arxiv_2305_04168/Witnesses.lean) | Non-vacuity witnesses | Concrete non-degenerate intended-domain instantiations of Theorems 3.1, 4.1 (additive and non-additive), 5.1 (exercising all 4 chore types over $\mathbb{Q}$), and Lemma 5.2 |

## Upstream Reuse (`Cslib`, `CslibFrontier`, `Mathlib`)

This formalization builds directly on canonical upstream carriers and verified algorithms:

- `CslibFrontier.GameTheory.FairDivision.Indivisible.Basic`:
  `BundleAllocation`, `MonotoneValuation`, `AdditiveValuation` (and `giveGood`, `relabel`,
  `IsComplete`, `allocatedGoods`).
- `CslibFrontier.Algorithms.Lean.MaxFlow.BipartiteMatching` and
  `CslibFrontier.Computability.Circuit.BipartiteMatching`:
  `HasPerfectMatching`, computable `bipartiteMatching`, `decidePerfectMatching`, and the verified
  Edmonds–Karp augmentation bound `edmondsKarpDense_correct`.
- `CslibFrontier.Foundations.Combinatorics.FunctionalGraph`:
  `exists_iterate_mem_periodicPts`, `exists_first_visit`, and `iterate_add_mod_sub` for the
  cycle-rotation arguments in Observation 2.2 (iii) and Lemma 4.2.
- `Cslib.Algorithms.Lean.TimeM`:
  `TimeM ℕ` monad for formalizing explicit polynomial arithmetic/comparison operation-count bounds.

## Correspondence with the Source Paper

All numbered definitions, examples, observations, lemmas, corollaries, claims, algorithms, and
theorems in `arXiv:2305.04168v1` are formalized faithfully. Sections 2–4 generalize over any ordered
cancellative commutative monoid `[AddCommMonoid R] [LinearOrder R] [IsOrderedCancelAddMonoid R]`
(covering $\mathbb{R}$, $\mathbb{R}_{\ge 0}$, $\mathbb{Q}$, $\mathbb{N}$, $\mathbb{Z}$), and
Section 5 generalizes over any linearly ordered field `[Field R] [LinearOrder R]
[IsStrictOrderedRing R]` (covering $\mathbb{R}$ and $\mathbb{Q}$).

| Source item | Lean declaration(s) in `Papers.arxiv_2305_04168` |
| :--- | :--- |
| Result 1.1 (Section 1.1; proved as Theorem 3.1) | `exists_isChoreEFX_of_le_two_mul`, `alg1_isComplete_and_isChoreEFX`, `alg1Timed_spec` |
| Result 1.2 (Section 1.1; proved as Theorem 4.1) | `exists_isChoreEFX_of_identicalOrdering`, `exists_isChoreEFX_of_identicalOrdering_generalLast`, `alg2_isComplete_and_isChoreEFX`, `alg2Timed_spec` |
| Result 1.3 (Section 1.1; proved as Theorem 5.1) | `exists_isChoreEFX_of_personalizedBivalued`, `alg3_isComplete_and_isChoreEFX`, `alg3Timed_spec` |
| Section 2 definitions (EFX, $G_A$, $E_A^{\min}$) | `choreEnvies`, `choreStronglyEnvies`, `IsChoreEFX`, `efxEdge`, `efxGraph`, `efxMinEdge` |
| Example 2.1 (Table 1 & Figure 1) | `exampleCost`, `exampleAlloc`, `example1_verified` |
| Observation 2.2 | `efxEdge_of_card_le_one`, `exists_efxMinEdge`, `exists_perfectMatching_with_efxMinEdge` |
| Observation 2.3 | `isChoreEFX_relabel_of_matching`, `exists_isChoreEFX_of_hasPerfectMatching`, `efxFromMatching`, `efxFromMatchingTimed_spec` |
| Lemma 2.4 | `efxEdge_giveGood_of_ne`, `efxEdge_giveGood_self_of_min`, `efxEdge_giveGood_self_of_min_additive`, `lemma_basic` |
| Corollary 2.5 | `perfectMatching_giveGood_of_efxMinEdge`, `perfectMatching_giveGood_of_efxMinEdge_additive` |
| Theorem 3.1 (Section 3) | `exists_isChoreEFX_of_le_two_mul`, `alg1_isComplete_and_isChoreEFX`, `alg1Timed_spec` |
| Algorithm 1 (Section 3) | `alg1Rem`, `alg1Held`, `alg1Init`, `alg1Round`, `alg1`, `alg1Timed` |
| Claim 3.2 (Section 3, Eq. (1)) | `claim_induction` |
| Theorem 4.1 (Section 4) | `exists_isChoreEFX_of_identicalOrdering`, `alg2_isComplete_and_isChoreEFX`, `alg2Timed_spec` |
| Section 4 remark (general monotone remaining agent $i_0$) | `exists_isChoreEFX_of_identicalOrdering_generalLast`, `alg2_isComplete_and_isChoreEFX`, `alg2Timed_spec` |
| Algorithm 2 (Section 4) | `sortChoresDesc`, `alg2InsertSlot`, `alg2PreAlloc`, `alg2`, `alg2Timed` |
| Lemma 4.2 (Section 4, Eq. (2)) | `exists_giveGood_hasPerfectMatching_of_le_except`, `lemma_add` |
| Theorem 5.1 (Section 5) | `exists_isChoreEFX_of_personalizedBivalued`, `alg3_isComplete_and_isChoreEFX`, `alg3Timed_spec` |
| Round-Robin Algorithm (Section 5) | `roundRobinChores`, `roundRobinChoresTimed`, `roundRobinChores_allocatedGoods`, `roundRobinChores_card_le_add_one` |
| Lemma 5.2 (Section 5) | `lastRound`, `lastRound_eq`, `lemma_ef1` |
| Section 5 normalization & 4 chore categories | `IsPersonalizedBivalued`, `IsNormalizedBivalued`, `normalizeBivalued`, `isChoreEFX_normalizeBivalued_iff`, `isNormalizedBivalued_normalizeBivalued`, `IsConsistentlyLarge`, `IsConsistentlySmall`, `IsLargeOnlyFor`, `IsSmallOnlyFor`, `chore_four_cases`, `orderForLastRounds`, `orderForLastRounds_spec` |
| Bi-valued EFX Algorithm (Section 5, Tables 2–4) | `alg3Aux`, `alg3Aux_isChoreEFX`, `alg3`, `alg3Timed` |

## Algorithmic Computability and Cost Model

All four algorithms in the paper (`efxFromMatching`, `alg1`, `alg2`, `roundRobinChores`, `alg3`)
are implemented as computable Lean 4 functions using `CslibFrontier`'s verified Edmonds–Karp
bipartite matching solver (`bipartiteMatching`, `decidePerfectMatching`). Their polynomial-time
guarantees (`efxFromMatchingTimed_spec`, `alg1Timed_spec`, `alg2Timed_spec`, `alg3Timed_spec`)
are formalized via `Cslib.Algorithms.Lean.TimeM ℕ` in the arithmetic/comparison operation-count
model over arbitrary linearly ordered monoids/fields `R` (charging explicit costs for value
comparisons, sorting, EFX-graph construction, Edmonds–Karp augmenting-path iterations bounded by
`bipartiteMatching_augmentations_le`, and bundle relabeling), faithfully matching the real-RAM /
value-oracle complexity model of the paper.
