# Classifying weak phase retrieval

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record the four statement discrepancies identified while formalizing the compiled source
`main.tex` of P. G. Casazza and F. Akrami, *Classifying weak phase
retrieval* (`arXiv:2301.03520`, 2023-01-09). Each entry cites the exact compiled source location,
explains the mathematical discrepancy under the paper's standing assumptions, and names both the
compiling Lean counterexample and the sharp amended theorem.

---

### 1. Proposition 1 (Section 3, `main.tex` lines 223–227)

- **Source statement**: For `x = (a₁, …, aₙ), y = (b₁, …, bₙ) ∈ ℝⁿ`, the proposition asserts
  equivalence between:
  1. `sgn(aᵢ aⱼ) = sgn(bᵢ bⱼ)` for all `1 ≤ i ≠ j ≤ n`; and
  2. `x` and `y` weakly have the same sign or weakly have opposite signs.
- **Note**: With `sgn(t) = 1` for `t > 0`, `sgn(t) = -1` for `t < 0`, and `sgn(0) = 0`,
  implication `(1) ⇒ (2)` holds, whereas `(2) ⇒ (1)` fails when a coordinate vanishes in one
  vector while being nonzero in the other. Specifically, for `x = (1, 1)` and `y = (1, 0)` in `ℝ²`,
  index `0` is the unique coordinate where both entries are nonzero and `sgn(x₀) = sgn(y₀) = 1`, so
  `x` and `y` weakly have the same sign; yet `sgn(a₀ a₁) = 1 ≠ 0 = sgn(b₀ b₁)`.
- **Lean counterexample**: `Papers.arxiv_2301_03520.erratum_prop_pp_zero_counterexample` in
  [`WeakPhaseBasics.lean`](Papers/arxiv_2301_03520/WeakPhaseBasics.lean).
- **Formalized statement**: Restricting condition `(1)` to distinct index pairs `i ≠ j` satisfying
  `aᵢ ≠ 0`, `aⱼ ≠ 0`, `bᵢ ≠ 0`, and `bⱼ ≠ 0` gives the exact equivalence `(1) ↔ (2)`, formalized
  as `Papers.arxiv_2301_03520.weaklySameSign_or_weaklyOppositeSign_iff_realSgn_mul_eq` in
  [`WeakPhaseBasics.lean`](Papers/arxiv_2301_03520/WeakPhaseBasics.lean).

---

### 2. Lemma 2 (Section 5, `main.tex` lines 376–404)

- **Source statement**: Let `{xᵢ}_{i=1}^n` be a basis for `ℝⁿ` with unconditional basis constant
  `B`, and suppose `yᵢ ∈ ℝⁿ` satisfies `∑_{i=1}^n ‖xᵢ - yᵢ‖ < ε`. The lemma asserts that
  `{yᵢ}_{i=1}^n` is a basis for `ℝⁿ` that is `(1 + ε B)`-equivalent to `{xᵢ}_{i=1}^n` and has
  unconditional basis constant `B (1 + ε B)^2` (written `B (1 + ε B)` at the end of the proof on
  line 402).
- **Note**:
  1. *Missing smallness condition `ε B < 1`*: When `ε B ≥ 1`, `{yᵢ}` need not remain a basis
     (for `n = 1`, taking the orthonormal basis `x₀ = e₀` with `B = 1`, `y₀ = 0`, and `ε = 2` gives
     `∑ ‖xᵢ - yᵢ‖ = 1 < ε`, yet `{y₀}` is linearly dependent). Even when `y` remains nonzero, at
     `ε B = 1` the lower comparison `(1 + ε B)⁻¹` fails (`x₀ = 1/2`, `y₀ = 1/8`, `ε = 1/2`, `B = 2`).
  2. *Missing coordinate-functional / lower-norm bound*: In the proof (line 388), estimating
     `sup |aᵢ| ≤ B ‖∑ aᵢ xᵢ‖` requires either `‖xᵢ‖ ≥ 1` or encoding the coordinate bound
     `|aᵢ| ≤ B ‖∑ aⱼ xⱼ‖` directly into the unconditional constant definition (formalized in
     `HasUnconditionalBasisConst`), since under the sign-flip inequality alone `x₀ = 1/2` in `ℝ¹`
     has sign-flip constant `1` while `|a₀| = 2 ‖a₀ x₀‖`.
  3. *Incorrect equivalence factor and unconditional constant even on orthonormal bases with
     `ε B < 1`*: For `ε B < 1`, the triangle inequality yields
     `(1 - ε B) ‖∑ aᵢ xᵢ‖ ≤ ‖∑ aᵢ yᵢ‖ ≤ (1 + ε B) ‖∑ aᵢ xᵢ‖`, so `‖∑ aᵢ xᵢ‖` is bounded above by
     `(1 - ε B)⁻¹ ‖∑ aᵢ yᵢ‖`, not `(1 + ε B) ‖∑ aᵢ yᵢ‖`. For the standard orthonormal basis
     `x = ![e₀]` of `ℝ¹` (`B = 1`) and `ε = 11 / 20` (`ε B < 1`), `y = ![(1 / 2) e₀]` satisfies
     `‖x₀‖ = 1 > (1 + ε) ‖y₀‖ = 31 / 40`. Similarly, for the standard orthonormal basis
     `x = ![e₀, e₁]` of `ℝ²` (`B = 1`) and `ε = 9 / 10`, perturbing `y₀ = (3 / 10, 11 / 20)` and
     `y₁ = (0, 1)` gives `∑ ‖xᵢ - yᵢ‖ = √(317 / 400) < 9 / 10`, yet `a = (20, -11)` and
     `σ = (1, -1)` yield `‖∑ σᵢ aᵢ yᵢ‖ = √520 > (19 / 10)^2 · 6 = B (1 + ε B)^2 ‖∑ aᵢ yᵢ‖`
     (hence also violating `B (1 + ε B)`).
- **Lean counterexamples** (all in [`NonDensity.lean`](Papers/arxiv_2301_03520/NonDensity.lean)):
  - `Papers.arxiv_2301_03520.erratum_lemma_L3_not_basis_of_ge_one`
  - `Papers.arxiv_2301_03520.erratum_lemma_L3_short_vector_counterexample`
  - `Papers.arxiv_2301_03520.erratum_lemma_L3_orthonormal_equiv_counterexample`
  - `Papers.arxiv_2301_03520.erratum_lemma_L3_orthonormal_const_counterexample`
- **Formalized statement**: `Papers.arxiv_2301_03520.exists_basis_equiv_of_sum_norm_sub_lt` in
  [`NonDensity.lean`](Papers/arxiv_2301_03520/NonDensity.lean) proves that under `HasUnconditionalBasisConst x B` and
  `ε * B < 1`, `{yᵢ}` is a basis of `ℝⁿ` satisfying
  `(1 - ε * B) * ‖∑ i, a i • x i‖ ≤ ‖∑ i, a i • y i‖ ≤ (1 + ε * B) * ‖∑ i, a i • x i‖` and
  `HasUnconditionalBasisConst y (B * (1 + ε * B) / (1 - ε * B))`.

---

### 3. Theorem 6 (Section 5 Non-Density Theorem, `main.tex` lines 406–437 and Abstract lines 93–94)

- **Source statement**: Both Theorem 6 in Section 5 (lines 406–408) and item `(1)` of the abstract
  (lines 93–94) assert that `m`-element weak phase retrievable frames are not dense in the set of
  `m`-element frames in `ℝⁿ` "for all `m ≥ 2n - 2`".
- **Note**: For `n = 1` (and any `m ≥ 1`), every frame in `ℝ¹` does phase retrieval and hence
  weak phase retrieval. For every `n ≥ 1` and `m ≥ 2n - 1`, full-spark families are dense in all
  `m`-element families and every `m`-element full-spark family with `m ≥ 2n - 1` is a frame doing
  phase retrieval, hence weak phase retrieval. Thus weak phase retrievable frames are dense in all
  `m`-element frames whenever `n = 1` or `m ≥ 2n - 1`. (In the proof on line 411, repeating vectors
  from a `(2n - 2)`-element construction does not remain stable against perturbation when
  `m ≥ 2n - 1`, because arbitrarily small perturbations separate repeated vectors into a full-spark
  frame.) Non-density holds strictly at `m = 2n - 2` for `n ≥ 2`.
- **Lean refutations for `n = 1` and `m ≥ 2n - 1`**:
  - `Papers.arxiv_2301_03520.isFrame_implies_doesWeakPhaseRetrieval_finOne` in
    [`NonDensity.lean`](Papers/arxiv_2301_03520/NonDensity.lean) (`n = 1`)
  - `Papers.arxiv_2301_03520.exists_isFrame_doesWeakPhaseRetrieval_within_of_two_mul_sub_one_le`
    in [`NonDensity.lean`](Papers/arxiv_2301_03520/NonDensity.lean) (`n ≥ 1`, `m ≥ 2n - 1`)
- **Formalized statement**: `Papers.arxiv_2301_03520.exists_frame_openBall_not_doesWeakPhaseRetrieval`
  in [`NonDensity.lean`](Papers/arxiv_2301_03520/NonDensity.lean) proves non-density at `m = 2n - 2` for every `n ≥ 2`.

---

### 4. Corollary 2 (Section 6 Coordinate-Projection Corollary, `main.tex` lines 603–615)

- **Source statement**: Assumes `{xᵢ}_{i=1}^{2n-2}` does weak phase retrieval in `ℝⁿ` and "for
  every `J ⊂ [n]`, `{P_J xᵢ}_{i=1}^{2n-2}` does phase retrieval". Concludes that whenever
  `x, y ∈ ℝⁿ` satisfy `|⟨x, xᵢ⟩| = |⟨y, xᵢ⟩|` for all `i ∈ [2n - 2]`, there exists `J ⊂ [n]` such
  that `x(j) ≠ 0, y(j) = 0` for `j ∈ J` and `x(j) = 0, y(j) ≠ 0` for `j ∈ Jᶜ`.
- **Note**:
  1. *Vacuity when `J = [n]` is allowed*: For `n ≥ 2`, `P_{[n]} = I`, so `{P_{[n]} xᵢ}_{i=1}^{2n-2}`
     cannot do phase retrieval because `2n - 2 < 2n - 1`.
  2. *Failure of disjoint nonzero supports under proper-subset projections `|J| < n`*: Even after
     restricting the projection hypothesis to proper subsets `J` (`|J| < n`), the disjoint-support
     conclusion fails unless one rules out `x = ±y` and additionally assumes `⟨x, y⟩ = 0` (with
     `x ≠ 0 ∨ y ≠ 0`). On the unit-norm orthonormal frame
     `x₀ = (1/√2, 1/√2), x₁ = (1/√2, -1/√2)` in `ℝ²` (which does weak phase retrieval and whose
     proper coordinate projections all do phase retrieval), both `u₁ = v₁ = (1, 0)` and the
     non-proportional pair `u₂ = (2, 3), v₂ = (3, 2)` (`u₂ ≠ ±v₂`) have equal measurement
     magnitudes `|⟨u, xᵢ⟩| = |⟨v, xᵢ⟩|` for `i = 0, 1`, yet neither pair has disjoint nonzero
     supports.
- **Lean counterexamples** (in [`Classification.lean`](Papers/arxiv_2301_03520/Classification.lean)):
  - `Papers.arxiv_2301_03520.erratum_sec6_cor_all_subsets_false`
  - `Papers.arxiv_2301_03520.erratum_sec6_cor_counterexample`
- **Amended theorems** (in [`Classification.lean`](Papers/arxiv_2301_03520/Classification.lean)):
  - `Papers.arxiv_2301_03520.forall_coord_ne_zero_of_doesWeakPhaseRetrieval_of_coordProj`: under
    proper-subset projection phase retrieval (`|J| < n`) and `DoesWeakPhaseRetrieval x`, if
    `|⟨u, xᵢ⟩| = |⟨v, xᵢ⟩|` for all `i` and `u ≠ ±v`, then `u j ≠ 0 ∨ v j ≠ 0` for every
    coordinate `j` (so the shared-zero block `I₃` in `WeakPhasePartition` is empty).
  - `Papers.arxiv_2301_03520.exists_disjointSupport_partition_of_inner_eq_zero`: when
    additionally `⟨u, v⟩ = 0` and `u ≠ 0 ∨ v ≠ 0`, `u` and `v` have complementary disjoint nonzero
    supports.

## Source & Attribution

- **Title**: *Classifying weak phase retrieval*
- **Author(s)**: P. G. Casazza, F. Akrami
- **Copyright**: Copyright © 2023 P. G. Casazza, F. Akrami (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.03520 (`arXiv:2301.03520v2`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a Lean 4 formalization of P. G. Casazza and F. Akrami, *Classifying weak
phase retrieval* (`arXiv:2301.03520`, submitted 2023-01-09), based on the compiled LaTeX source
`main.tex` (Sections 1–6 before `\end{document}`). All
paper-specific definitions, theorems, examples, and counterexamples reside in
`namespace Papers.arxiv_2301_03520` and are re-exported from [`Papers.arxiv_2301_03520`](Papers/arxiv_2301_03520/).

## Scope

- **Compiled source coverage**: All formalizable definitions, theorems, propositions, lemmas,
  corollaries, remarks, and explicit examples in Sections 2–6 of `main.tex` are covered.
- **Statement discrepancies and repairs**: Four compiled statements in `main.tex` require
  hypotheses or corrected bounds (Proposition 1, Lemma 2, Theorem 6 on the Section 5
  non-density cardinality threshold, and Corollary 2 on coordinate projections in Section 6). For each
  discrepancy, both a compiling counterexample on genuine Euclidean frames/vectors and a sharp
  amended theorem are provided; see `## Formalization Notes` for full details.

## Section-to-Module Map

| Source section | Lean module | Main formalized results |
|:--- |:--- |:--- |
| Sections 2 & 3 (Preliminaries & weak phase defs) | [`Preliminaries.lean`](Papers/arxiv_2301_03520/Preliminaries.lean) | Bridges to `FiniteFrame.IsFrame` and `InnerProductSpace.{IsHilbertFrame,IsRieszSequence,IsRieszBasis}`, `DoesPhaseRetrieval`, `DoesNormRetrieval`, `HasComplementProperty`, `doesPhaseRetrieval_iff_hasComplementProperty`, `IsFullSparkFamily`, `card_ge_two_mul_sub_one_of_doesPhaseRetrieval`, `doesPhaseRetrieval_iff_isFullSparkFamily_of_eq`, `WeaklySameSign`, `WeaklyOppositeSign`, `WeaklySamePhase`, `DoesWeakPhaseRetrieval`, `DisjointSupport`, `disjointSupport_add_sub_of_doesWeakPhaseRetrieval`, `remarkS18Frame`, `stdTwoFrame` |
| Sections 3 & 4 (Basics & canonical basis vectors) | [`WeakPhaseBasics.lean`](Papers/arxiv_2301_03520/WeakPhaseBasics.lean) | `weaklySameSign_or_weaklyOppositeSign_iff_realSgn_mul_eq` (repaired) & `erratum_prop_pp_zero_counterexample`, `card_ge_two_mul_sub_two_of_doesWeakPhaseRetrieval`, `isFullSparkFamily_of_doesWeakPhaseRetrieval_of_eq`, `exists_fullSpark_not_doesWeakPhaseRetrieval_finTwo`, `doesPhaseRetrieval_continuousLinearEquiv`, `exists_unitary_not_preserving_doesWeakPhaseRetrieval`, `not_doesWeakPhaseRetrieval_of_mem_canonicalBasis`, `stdTwoFrame_contains_canonicalBasis_and_doesWeakPhaseRetrieval`, `sec4ExampleFrame`, `doesWeakPhaseRetrieval_sec4ExampleFrame_proj`, `exists_empty_doesWeakPhaseRetrieval_finOne` |
| Section 5 (Orthonormal full-spark continuation) | [`FullSparkContinuation.lean`](Papers/arxiv_2301_03520/FullSparkContinuation.lean) | `exists_orthonormal_tail_isFullSparkFamily` (`n ≥ 2` Gram–Schmidt polynomial minor continuation), `exists_fullSparkFamily_within` (`ℓ¹`-dense full-spark perturbations) |
| Section 5 (Non-density of weak phase retrieval) | [`NonDensity.lean`](Papers/arxiv_2301_03520/NonDensity.lean) | `not_doesWeakPhaseRetrieval_of_two_perp_splits`, `subspaceSphere`, `subspaceDist`, `hyperplaneNormalClose_of_subspaceDist_lt_sqrtTwo`, `hyperplaneNormalClose_of_subspaceDist_lt`, `HasBasisBounds`, `subspaceDist_lt_of_sum_norm_sub_lt`, `HasUnconditionalBasisConst`, `exists_basis_equiv_of_sum_norm_sub_lt` (amended Lemma 2), `exists_frame_openBall_not_doesWeakPhaseRetrieval` (sharp non-density at `m = 2n - 2, n ≥ 2`), `isFrame_implies_doesWeakPhaseRetrieval_finOne`, `exists_isFrame_doesWeakPhaseRetrieval_within_of_two_mul_sub_one_le`, Lemma 2 counterexamples |
| Section 6 (Classification & coordinate projections) | [`Classification.lean`](Papers/arxiv_2301_03520/Classification.lean) | `not_weaklySamePhase_of_inner_eq_zero_of_mul_ne_zero`, `WeakPhasePartition`, `doesWeakPhaseRetrieval_iff_forall_weakPhasePartition`, `doesPhaseRetrieval_iff_forall_weakPhasePartition_phase`, `remarkS18_partition_basis_example`, `remarkS18_partition_ratio_example`, `coordSubspace`, `coordProj`, `orthogonalProjection_preserves_doesPhaseRetrieval`, `tfae_coordProj_doesPhaseRetrieval`, `remarkS18_proj_fails_doesPhaseRetrieval`, Corollary 2 counterexamples & adjusted formulations (`forall_coord_ne_zero_of_doesWeakPhaseRetrieval_of_coordProj`, `exists_disjointSupport_partition_of_inner_eq_zero`), `exists_forall_coordProj_isFullSparkFamily`, `not_coordProj_fullSpark_of_coord_eq_zero` |
| Umbrella export | [`Papers/arxiv_2301_03520/`](Papers/arxiv_2301_03520/) | Re-exports all five modules under `Papers.arxiv_2301_03520` |
