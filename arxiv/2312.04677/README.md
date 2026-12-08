# Higher Jacobian matrix of weighted homogeneous polynomials and derivation algebras

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Wágner Badilla-Céspedes, Abel Castorena, and Daniel Duarte, *Higher Jacobian matrix of weighted homogeneous polynomials and derivation algebras* (`arXiv:2312.04677`).

## Source & Attribution

- **Title**: *Higher Jacobian matrix of weighted homogeneous polynomials and derivation algebras*
- **Author(s)**: Wágner Badilla-Céspedes, Abel Castorena, Daniel Duarte
- **Copyright**: Copyright © 2025 Wágner Badilla-Céspedes, Abel Castorena, Daniel Duarte (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.04677 (`arXiv:2312.04677v2`); arXiv math.AG (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, examples, lemmas, propositions, theorems, corollaries, and supporting remarks of the compiled paper `arXiv:2312.04677`, including all five cited literature results across four papers invoked in Section 2 (Duarte 2017 Corollary 2.2, Xu–Yau 1996 Lemmas 2.1 and 2.5, Yau–Zuo 2016 Theorem 2.2, and Chen–Xu–Yau 1995 Lemma 2.1). Every theorem is proved completely without `sorry`, strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external axioms or unproven hypotheses.

All theorems and polynomial-quotient constructions are stated on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (`MvPolynomial`, `MvPolynomial.IsWeightedHomogeneous`, `MvPolynomial.weightedHomogeneousSubmodule`, `MvPolynomial.weightedGradedAlgebra`, `Derivation`, `GradedAlgebra`, `TauCeti.GradedAlgebra.quotientPiece`, `MvPolynomial.zeroLocus`, and `MvPolynomial.tjurinaIdeal`). In Definitions 1.3 and 2.1, the paper introduces the higher-order Jacobian matrix and higher Nash blowup local algebra over convergent power series `ℂ{x_1, ..., x_s}` while stating all theorems, propositions, lemmas, corollaries, and examples for weighted homogeneous polynomials `f ∈ ℂ[x_1, ..., x_s]` and the polynomial quotient `ℂ[x_1, ..., x_s] / ⟨f, 𝒥_n(f)⟩`; accordingly, the formalization models all results on `MvPolynomial (Fin s) ℂ` and its quotient `HigherNashAlgebra n f`.

## Module Map

All declarations live inside `namespace Papers.arxiv_2312_04677` under `Papers/arxiv_2312_04677/`.

| Module | Contents | Paper correspondence |
| :--- | :--- | :--- |
| `HigherJacobian.lean` | Multi-index sets `B, B_1, A, A_1, C_n` and binomial cardinalities; iterated partial derivatives `iteratedPDeriv`, higher-order Jacobian matrix `higherJacMatrix`, maximal minors `higherJacMinor`, minor ideal `higherJacIdeal`; explicit cusp matrix `example_cusp_higherJacMatrix`; weighted homogeneity of every maximal minor and of `𝒥_n(f)` (`higherJacMinor_isWeightedHomogeneous`, `higherJacIdeal_isWeightedHomogeneous`) | Theorem A (`theorem-main-1`), Notation 1.1 (`nota`), Remark 1.2 (`card`), Definition 1.3 (`Jacn`), Example 1.5 (`e3-1`), Conjecture 1.6 (`conjecture:Tjurina-graded`), Theorem 1.7 (`theorem:Tjurina-graded`) |
| `HomogeneousBounds.lean` | Homogeneous degree-defect bound `homogeneous_degree_bound` (`s M ≥ c + s`) and homogeneous minor degree lower bound `homogeneous_maximalMinor_degree_ge`; two-variable weight sum `sum_weight_multiIdxC_two` (`∑_{α ∈ C_n} α · w = |w| M`), worked example `example_n3_weight_bounds`, and subset-reduction bounds `general_sets_bound_case1`–`case3` | Section 1.1: Lemma 1.8 (`lemma:degree-homogeneous`), Corollary 1.9 (`coro homog`); Section 1.2: Lemma 1.10 (`lemma:combinatorics`), Example 1.11 (`n = 3`), Lemma 1.12 (`lemma:general-sets`) |
| `WeightedBounds.lean` | Index set `I_j`, cardinality bounds `card_sdiff_multiIdxC_bounds`, exact defect in the special configuration `special_case_eq` (`c = w_1 M`), off-special bounds `special_case_ne` and `non_special_case_bound`, weighted degree lower bound `weighted_maximalMinor_degree_ge` for `n ≥ 3`, and vanishing of low-degree homogeneous components in ideals generated in degrees `≥ d` | Section 1.2: Remark 1.13 (`remark:degree`), Proposition 1.14 (`lemma:special-case`), Proposition 1.15 (`lemma:degree`), Corollary 1.16 (`coro:s=2`) |
| `GradedDerivations.lean` | Higher Tjurina ideal `higherTjurinaIdeal`, higher Nash blowup local algebra `HigherNashAlgebra`, derivation Lie algebra `HigherNashDerivations`, and quotient grading `weightedQuotientGrading`; `(∂f/∂x_j)^M ∈ ⟨f, 𝒥_n(f)⟩` and zero-locus coincidence `zeroLocus_higherTjurinaIdeal_eq_tjurinaIdeal`; Artinian, local, and boundedly graded structure for isolated singularities; internal `ℤ`-grading on `Der(A)` (`isInternal_gradedDerivationSubmodule`, `isInternal_gradedDerivationSubmodule_Icc`); homogeneous lifting of quotient derivations (`exists_homogeneous_lift_derivation`) and maximal-ideal invariance (`derivation_maps_maximalIdeal_of_isArtinianRing`) | Section 2: Definition 2.1 (`Tjurina`), Remark 2.3 (and Duarte 2017 Cor. 2.2), Lemma 2.4 (`der graded`, Xu–Yau 1996 Lemma 2.1), Yau–Zuo 2016 Thm. 2.2, Xu–Yau 1996 Lemma 2.5 |
| `Derivations.lean` | Bivariate isolated-singularity normal form (`bivariate_isolated_singularity_normal_form`, `pderiv_zero_ne_zero_of_isolated_singularity`); non-existence of negative-weight derivations (`higherNashDerivations_neg_eq_bot`) and non-negative `ℕ`-grading (`higherNashDerivations_nonnegGraded`) for `s = 2, n ≥ 3`; automatic bound `d ≥ 2 w_1` for `f ∈ ⟨x_1, x_2⟩^3` (`degree_ge_two_weight_of_mem_cube`); concrete non-vacuity check on `x_1^3 + x_2^4` (`example_E6_nonnegGraded`) | Theorem B (`theorem-main-2`), Section 2: Chen–Xu–Yau 1995 Lemma 2.1, Theorem 2.6 (`theorem-derivation`), Remark 2.7 |

## Building

```bash
lake build
```

## Formalization Notes

Source paper: Wágner Badilla-Céspedes, Abel Castorena, Daniel Duarte, *Higher Jacobian matrix of weighted homogeneous polynomials and derivation algebras* (`arXiv:2312.04677`, staged source dated 2025-07-24).
