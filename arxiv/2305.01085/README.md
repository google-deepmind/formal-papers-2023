# Formalization of *Serial Exchanges in Random Bases*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Sean McGuinness, *Serial Exchanges in Random Bases*
(`arXiv:2305.01085v1`), proved entirely under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Serial Exchanges in Random Bases*
- **Author(s)**: Sean McGuinness
- **Copyright**: Copyright © 2023 Sean McGuinness (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.01085 (`arXiv:2305.01085v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Formalizes all compiled definitions, lemmas, observations, conjectures, and main
  theorems of `main.tex` (`arXiv:2305.01085v1`):
  - Section 1: Basis replacement and symmetric/serial subset exchange relations, the
    Greene–Woodall multiple symmetric basis exchange theorem, the
    Kotlar–Ziv and Gabow–Cordovil–Moreira conjectures
    together with the cyclic base ordering equivalence and implication from Kotlar–Ziv, and the
    asymptotic main theorem for finite-field vector spaces of order `q > 2`
    and block sizes `k(n) ≤ ln n` (plus coordinate-free finite-dimensional vector spaces).
  - Section 2: Uniform probability spaces on ordered basis pairs (`GL(n, 𝔽) × GL(n, 𝔽)`) and on
    unordered basis/subset triples `(B₁, B₂, X)`, and the exact constant-fiber (`k! * (n - k)! * n!`)
    symmetry reduction between the two models.
  - Section 3: Matrix nonsingularity counts and probability $\alpha_k$, Euler's pentagonal product
    bound $\alpha > 1 - q^{-1} - q^{-2}$ ($\alpha > 5/9$ for $q > 2$), sequential full rank
    enumeration $\beta_k = (1 - q^{-1})^k$, forward and reverse block-exchange
    conditioning bounds, strict two-sided and lower-tail
    multiplicative Chernoff inequalities,
    sequential binomial stochastic domination, bilateral intersection concentration
    and linear growth, compatible one-sided serial orderings,
    and the lower-Borel coset proof of the serial-exchange conditional failure bound completing the proof of Theorem 1.5.

## Section-to-Module Mapping

| Source section / label | Lean module | Main declarations |
|:--- |:--- |:--- |
| §1, , , , §3  | [`Exchange.lean`](Papers/arxiv_2305_01085/Exchange.lean) | `exchangeSet`, `CanExchangeInto`, `CanExchangeFrom`, `IsSymmExchangeableSet`, `greene_woodall`, `IsSeriallyExchangeable`, `HasSerialExchangeProp`, `KotlarZivConjecture`, `GabowCordovilMoreiraConjecture`, `KotlarZivConjecture.gabowCordovilMoreiraConjecture`, `CanExchangeInto.exists_serial_ordering` |
| §3 , Euler bound,  | [`MatrixRank.lean`](Papers/arxiv_2305_01085/MatrixRank.lean) | `nonsingularProb`, `eulerAlpha`, `eulerAlpha_gt`, `five_ninths_lt_eulerAlpha`, `eulerAlpha_lt_nonsingularProb`, `seqFullRankProb`, `natCard_nonsingular`, `uniformOn_nonsingular`, `HasSeqFullRank`, `natCard_hasSeqFullRank`, `uniformOn_hasSeqFullRank` |
| §3.1 , , ,  | [`Concentration.lean`](Papers/arxiv_2305_01085/Concentration.lean) | `hasLaw_sum_binomial_of_iIndepFun_zero_or_one`, `measureReal_abs_sum_sub_gt_lt_two_mul_exp_of_iIndepFun`, `measureReal_gt_one_sub_mul_gt_one_sub_two_mul_exp_of_hasLaw_binomial`, `binomial_real_ge_le_measureReal_sum_ge`, `tendsto_measureReal_sum_ge_one_sub_mul_eq_one`, `exists_pos_tendsto_measureReal_sum_inter_ge_mul_div_eq_one` |
| §2–§3 (`spaceMatroid`, indicators, submatrix criteria) | [`OrderedBases.lean`](Papers/arxiv_2305_01085/OrderedBases.lean) | `spaceMatroid`, `orderedBasisSet`, `firstBlockSet`, `blockBasisSet`, `indX`, `indY`, `indZ`, `indZPrime`, `canExchangeInto_iff_isUnit_submatrix`, `canExchangeFrom_iff_isUnit_submatrix`, `isSeriallyExchangeable_iff_exists_perm_hasSeqFullRank` |
| §3 ,  | [`BlockCountingBounds.lean`](Papers/arxiv_2305_01085/BlockCountingBounds.lean) | `firstKCols`, `natCard_firstKCols_fiber`, `natCard_indX_prefix_ge`, `TotalExt`, `GoodExt`, `natCard_goodExt_ge`, `natCard_indY_prefix_ge` |
| §3  (algebraic counting) | [`RandomBasesAlgebra.lean`](Papers/arxiv_2305_01085/RandomBasesAlgebra.lean) | `exists_perm_col_hasSeqFullRank`, `LowerBorel`, `natCard_lowerBorel_mul_right_hasSeqFullRank_ge`, `card_good_block_ge_seqFullRankProb`, `blockDiagGL`, `natCard_indZPrime_eq_zero_on_finset_le`, `natCard_sum_indZPrime_eq_zero_of_sum_indZ_eq_le` |
| §1 , §2, §3.1–§3.2 | [`RandomBases.lean`](Papers/arxiv_2305_01085/RandomBases.lean) | `OrderedBasisSample`, `orderedBasesMeasure`, `RandomBasisChoice`, `randomBasisMeasure`, `measurePreserving_toRandomBasisChoice`, `randomBasisMeasure_seriallyExchangeable_eq`, `cond_orderedBasesMeasure_indX_ge`, `cond_orderedBasesMeasure_indY_ge`, `orderedBasesMeasure_sum_indZ_ge_gt`, `cond_orderedBasesMeasure_sum_indZPrime_eq_zero_le`, `tendsto_randomBases_seriallyExchangeable`, `tendsto_randomBases_vectorSpace_seriallyExchangeable`, `nonvacuous_tendsto_zmod3_floor_log` |
| Umbrella module | [`Papers/arxiv_2305_01085/`](Papers/arxiv_2305_01085/) | Re-exports all seven modules |
