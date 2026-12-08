# Sparse Joint Shift in Multinomial Classification (`arXiv:2303.16971v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Dirk Tasche, *"Sparse joint shift in multinomial classification"*,
using canonical measure-theoretic, conditional-expectation, matrix-rank, and Kullback–Leibler
divergence interfaces from `Mathlib`, `TauCeti`, and `PaperLib`.

## Formalization Notes

- **Paper**: Dirk Tasche, *"Sparse joint shift in multinomial classification"*, `arXiv:2303.16971v3`
  (*Foundations of Data Science*, 2024, 6(3): 251–277, DOI `10.3934/fods.2024012`).
- **Source file**: `SparseJointShift.tex`.

During formalization under standard Lean axioms, three mathematical discrepancies in compiled
statements or worked examples of `arXiv:2303.16971v3` were identified. Each item below cites the
exact location in `SparseJointShift.tex` (`arXiv:2303.16971v3`), explains the discrepancy, points
to a compiling finite-probability counterexample in `Papers/arxiv_2303_16971/Errata.lean` satisfying
all standing assumptions (`IsProbabilityMeasure` and `IsAbsContSetting`), and gives the sharp
amended statement proved in this formalization.

---

### 1. Converse Direction of Lemma 4.8 for Non-Trivial `G = σ(F ∪ F')`

- **Source location**: Section 4.2, Lemma 4.8 (Eq. (4.8b)) and Appendix B, Proof of Lemma 4.8
  in `arXiv:2303.16971v3`.
- **Statement in source**: For `ℓ = 2`, `G = σ(F ∪ F')`, and `X_i = P[A_i | H]`, Lemma 4.8 asserts
  that the full-rank condition Eq. (4.6), namely `P[rank(R(P, G, 2)) = 2] = 1`, holds
  if and only if Eq. (4.8b), namely `P[P[A_1 | H] = P[A_1 | G]] < 1`, holds.
- **Explanation**: The determinant identity in the Appendix B proof accurately shows that pointwise
  `P`-almost surely (where `P[A_j | G] > 0`), `rank(R) = 2` is equivalent to
  `Var_P[P[A_1 | H] | G] > 0`. Taking probabilities, however, `P[P[A_1 | H] = P[A_1 | G]] < 1` is
  equivalent to `P[Var_P[P[A_1 | H] | G] > 0] > 0` (i.e. `P[rank(R) = 2] > 0`), rather than
  `P[rank(R) = 2] = 1`. Whenever `G` is non-trivial, `Var_P[P[A_1 | H] | G]` is `G`-measurable
  rather than constant: it can be strictly positive on one `G`-event of positive probability and
  equal to `0` on a complementary `G`-event of positive probability, in which case
  `P[P[A_1 | H] = P[A_1 | G]] < 1` holds while `P[rank(R) = 2] < 1`. When `G = {∅, Ω}` (`⊥`, prior
  probability shift), `Var_P[P[A_1 | H] | G]` is constant and the stated `= 1` equivalence holds
  verbatim.
- **Lean counterexample**: `Papers.arxiv_2303_16971.exists_counterexample_lemma_binary_converse`
  (`Papers/arxiv_2303_16971/Errata.lean`) constructs probability measures `P ≠ Q` on
  `Bool × Bool × Bool` (`(Y, X₁, X₂)`) with `F = F' = σ(X₁)`, `G = F ⊔ F'`, and `H = σ(X₁, X₂)`
  satisfying `IsAbsContSetting`, `IsSparseJointShift`, `0 < P[A_1 | H] < 1` everywhere, and
  `0 < P[A_j | G]` everywhere, for which `P[P[A_1 | H] = P[A_1 | G]] = 1 / 2 < 1` while
  `P[rank(R) = 2] = 1 / 2 ≠ 1`.
- **Amended statements**: `Papers/arxiv_2303_16971/Identifiability.lean` proves:
  - `condExpBayesMatrix_rank_eq_two_ae_iff_condVar_pos` and
    `condExpMatrix_rank_eq_two_ae_iff_condVar_pos` (`P`-a.s. equivalence between `rank(R) = 2` and
    `0 < Var_P[P[A_1 | H] | G]`),
  - `prob_condExpBayesMatrix_rank_eq_two_pos_iff` and `prob_condExpMatrix_rank_eq_two_pos_iff`
    (`0 < P[rank(R) = 2]` iff `P[P[A_1 | H] = P[A_1 | G]] < 1` for arbitrary `G ≤ H`),
  - `prob_condExpBayesMatrix_rank_eq_two_eq_one_imp` and
    `prob_condExpMatrix_rank_eq_two_eq_one_imp` (forward implication `P[rank(R) = 2] = 1 →
    P[P[A_1 | H] = P[A_1 | G]] < 1`), and
  - `prob_condExpMatrix_rank_eq_two_eq_one_iff_of_bot` (exact `P[rank(R) = 2] = 1` equivalence when
    `G = ⊥`).

---

### 2. Example 4.17: Conditional Distribution Invariance Without SJS

- **Source location**: Section 4.3, Example 4.17 in `arXiv:2303.16971v3`.
- **Statement in source**: For `ℓ = 2`, given `Q|_H` with an `F`-measurable density `f` with respect
  to `P|_H` and `Q[A_1 | H] = (P[A_1 | H])^2`, Example 4.17 invokes Lemma 4.8 and
  Theorem 4.16 (i) to conclude that `Q` and `P` cannot be related through `F`-SJS whenever `F` is
  not statistically sufficient for `H` with respect to `A` under `P`.
- **Explanation**: First, if `P[A_1 | H] ∈ {0, 1}` almost surely, then `(P[A_1 | H])^2 = P[A_1 | H]`
  and `Q = P` when `f = 1`, which satisfies both `H`-covariate shift and `F`-SJS even when `F` is
  not sufficient for `H`. Second, even when `0 < P {0 < P[A_1 | H] < 1}` so that `H`-covariate shift
  fails, non-sufficiency of `F` only yields `0 < P {Var_P[P[A_1 | H] | F] > 0}` (Item 1 above)
  rather than `P[rank(R) = 2] = 1`. When the region `{Var_P[P[A_1 | H] | F] > 0}` is supported where
  `P[A_1 | H] ∈ {0, 1}` while the complementary `F`-region has constant `P[A_1 | H] ∈ (0, 1)`, `P`
  and `Q` satisfy `F`-CDI, `Q[A_1 | H] = (P[A_1 | H])^2`, non-sufficiency of `F`, and failure of
  `H`-covariate shift, yet still satisfy `F`-SJS.
- **Lean counterexample**: `Papers.arxiv_2303_16971.exists_counterexample_example_cdi_not_sjs`
  (`Papers/arxiv_2303_16971/Errata.lean`) constructs probability measures `P, Q` on
  `Bool × Bool × Bool` satisfying `IsAbsContSetting`, `Q|_H = P|_H` (`f = 1`),
  `IsCondDistInvariant P Q boolSigmaX1 boolSigmaX12`, `Q[A_1 | H] = (P[A_1 | H])^2` everywhere,
  `¬ IsStatSufficient P boolSigmaX1 boolSigmaX12 (labelSigma boolClassEvents)`, and
  `¬ IsCovariateShift P Q boolSigmaX12 boolSigmaX12 boolClassEvents`, while
  `IsSparseJointShift P Q boolSigmaX1 boolSigmaX12 boolClassEvents` holds.
- **Amended statements**: `Papers/arxiv_2303_16971/CovariateShift.lean` proves the sharp exclusion
  of both `H`-covariate shift and `F`-SJS under `0 < Q {0 < Var_P[P[A_1 | H] | F] ∧
  0 < P[A_1 | H] < 1}` (`not_isSparseJointShift_of_sq_posterior_of_condVar_pos`), as well as under
  the full-rank hypothesis `P[rank(R) = 2] = 1` paired with `0 < Q {0 < P[A_1 | H] < 1}`
  (`not_isSparseJointShift_of_sq_posterior_of_rank_eq_two` and
  `not_isSparseJointShift_of_sq_posterior_of_posterior_rank_eq_two`), instantiated on a concrete
  `Bool × Bool × Bool` model in `Papers/arxiv_2303_16971/Examples.lean`.

---

### 3. Numerical Parameters in Example 4.14 (Section 4.3)

- **Source location**: Section 4.3, Example 4.14 *"Covariate shift and SJS are not mutually
  exclusive"* in `arXiv:2303.16971v3`.
- **Statement in source**: On `{0, 1}`-valued `(Y, X₁, X₂)` with `X₁ ⊥ X₂ | Y`, `P[Y = 1] = 1 / 2`,
  `P[X₁ = 1 | Y = 1] = 0.6`, `P[X₁ = 1 | Y = 0] = 0.4`, `Q[Y = 1] = 0.6`, `Q[X₁ = 1 | Y = 1] =
  1 / 2`, and `Q[X₁ = 1 | Y = 0] = 1 / 2`, the example asserts that `Q[A_1 | F] = 0.6 · 1_{X₁ = 1}
  + 0.4 · 1_{X₁ = 0} = P[A_1 | F]` (`F`-covariate shift) and hence `Q[A_1 | H] = P[A_1 | H]`
  (`H`-covariate shift).
- **Explanation**: With `Q[Y = 1] = 0.6` and `Q[X₁ = 1 | Y = 1] = Q[X₁ = 1 | Y = 0] = 1 / 2`,
  `X₁` is independent of `Y` under `Q`, so `Q[Y = 1 | X₁ = 1] = 0.6` and
  `Q[Y = 1 | X₁ = 0] = 0.6 ≠ 0.4 = P[Y = 1 | X₁ = 0]`. Moreover, for fixed `Q[Y = 1] = 0.6` and
  `Q[X₁ = 1 | Y = 1] = 1 / 2`, matching `Q[Y = 1 | X₁ = 1] = 0.6` forces `q₀ = Q[X₁ = 1 | Y = 0] =
  1 / 2`, whereas matching `Q[Y = 1 | X₁ = 0] = 0.4` would require `q₀ = -1 / 8 ∉ [0, 1]`; hence no
  choice of `q₀ ∈ [0, 1]` satisfies `F`-covariate shift with `Q[Y = 1] = 0.6` and
  `Q[X₁ = 1 | Y = 1] = 1 / 2`. Choosing instead `Q[Y = 1] = 11 / 20`,
  `Q[X₁ = 1 | Y = 1] = 9 / 11`, and `Q[X₁ = 1 | Y = 0] = 2 / 3` (keeping `P` and the `X₂`
  conditionals unchanged) yields `Q[Y = 1 | X₁ = 1] = 3 / 5` and `Q[Y = 1 | X₁ = 0] = 2 / 5`,
  recovering all qualitative conclusions of the example (`F`-SJS, non-prior-probability shift,
  `F`-covariate shift, and `H`-covariate shift).
- **Lean counterexample**: `Papers.arxiv_2303_16971.counterexample_example_sjs_covshift_params`
  and `Papers.arxiv_2303_16971.not_isCovariateShift_sjsCovShiftExampleP_of_target_marginals`
  (`Papers/arxiv_2303_16971/Errata.lean`) formalize the specified distributions `sjsCovShiftExampleP`
  and `sjsCovShiftExampleQ` on `Bool × Bool × Bool` and prove `Q[A_1 | F] = 3 / 5 ≠ 2 / 5 =
  P[A_1 | F]` on `{X₁ = false}`, failure of both `F`- and `H`-covariate shift, and non-existence of
  any `q₀ ∈ [0, 1]` satisfying both Bayes identities for `Q[Y = 1] = 3 / 5` and
  `Q[X₁ = 1 | Y = 1] = 1 / 2`.
- **Formalized statement**: `Papers.arxiv_2303_16971.repaired_example_sjs_covshift`
  (`Papers/arxiv_2303_16971/Examples.lean`) defines `sjsCovShiftRepairedQ` with
  `Q[Y = 1] = 11 / 20`, `Q[X₁ = 1 | Y = 1] = 9 / 11`, and `Q[X₁ = 1 | Y = 0] = 2 / 3`, proving
  `IsAbsContSetting`, `IsSparseJointShift`, `¬ IsPriorProbShift`, `IsCovariateShift` on both `F` and
  `H`, and `IsCondDistInvariant`.

## Source & Attribution

- **Title**: *Sparse joint shift in multinomial classification*
- **Author(s)**: Dirk Tasche
- **Copyright**: Copyright © 2023 Dirk Tasche (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.16971 (`arXiv:2303.16971v3`); DOI:
  https://doi.org/10.3934/fods.2024012; *Foundations of Data Science*, 2024, 6(3): 251–277
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification

- **Axioms**: Every theorem in `Papers.arxiv_2303_16971` is proved **under standard Lean axioms**
  (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry` and zero extra axioms.
- **Source version**: Compiled from `SparseJointShift.tex`
  (`arXiv:2303.16971v3`, no external figures).
- **Coverage & Formalization notes**: All definitions, assumptions, lemmas, propositions, theorems, corollaries,
  and formalizable remarks/examples in Sections 3–5 and Appendices B–C are formalized inside
  `namespace Papers.arxiv_2303_16971`. Three mathematical discrepancies identified in
  `arXiv:2303.16971v3`—the converse direction of Lemma 4.8 for non-trivial `G`, the sufficiency vs.
  support-overlap hypothesis in Example 4.17, and the numerical parameters of Example 4.14 (Section
  4.3)—are documented with compiling finite-probability counterexamples on `Bool × Bool × Bool` and
  amended statements in `## Formalization Notes`, [`Errata.lean`](Papers/arxiv_2303_16971/Errata.lean), and
  [`Examples.lean`](Papers/arxiv_2303_16971/Examples.lean).

## Module Map

- [`Papers/arxiv_2303_16971/`](Papers/arxiv_2303_16971/) — Umbrella export for
  `Papers.arxiv_2303_16971`.
- [`Defs.lean`](Papers/arxiv_2303_16971/Defs.lean) — Label `σ`-algebra `labelSigma`, measurable-set characterizations
  (Eqs. (3.1a), (3.1b)), `IsClassificationSetting` (Assumption 3.1),
  `IsAbsContSetting` (Assumption 3.7), `IsSparseJointShift` (Definition 3.4),
  `IsPriorProbShift`, `IsStatSufficient` (Definition 4.9), `IsCondDistInvariant`
  (Definition 4.11), and `IsCovariateShift` (Definition 4.13).
- [`MeasureHelpers.lean`](Papers/arxiv_2303_16971/MeasureHelpers.lean) — Trimmed-measure absolute continuity transfer,
  conditional-expectation characterizations, class-conditional Bayes quotient rules, and the
  generalized Bayes formula (Eq. (3.4b)).
- [`Factorizable.lean`](Papers/arxiv_2303_16971/Factorizable.lean) — Class-conditional absolute continuity, factorizable
  joint density representation on `σ(H ∪ A)` (Eq. (4.1b)), sub-`σ`-algebra marginalization,
  and posterior-ratio identities.
- [`Characterization.lean`](Papers/arxiv_2303_16971/Characterization.lean) — Sub-`σ`-algebra monotonicity and boundary
  cases, equivalence with `σ(F ∪ A)` conditional invariance (Eq. (3.4a)), feature-partition
  reconciliation (Remark 3.6), density measurability (Lemma 4.2), π-system
  and functional characterizations (Proposition 3.8), full density equivalences
  (Theorem 4.1), feature monotonicity (Corollary 4.3), leave-one-out reduction
  (Remark 4.4), and the conditional posterior correction formula (Proposition 4.5).
- [`Identifiability.lean`](Papers/arxiv_2303_16971/Identifiability.lean) — Random matrices `condExpMatrix` and
  `condExpBayesMatrix` (Eq. (4.5a)), law of total conditional expectation
  (Lemma 4.6, Eq. (4.5b)), identifiability (Theorem 4.7), crisp classifiers
  `IsCrispClassifier` (Eq. (4.7)), binary conditional-variance rank identities
  (Lemma 4.8 + repaired general-`G` / `G = ⊥` statements), statistical sufficiency
  equivalences and rank `≤ 1` obstruction (Proposition 4.10), and inheritance of
  conditional distribution invariance and target sufficiency (Proposition 4.12).
- [`Estimation.lean`](Papers/arxiv_2303_16971/Estimation.lean) — Marginal density families `S(F)` (Eq. (5.1a)) and
  `S(F, H')`, trimmed-density marginalization (Eq. (5.1b)), Kullback–Leibler divergence bridges
  (Definition 5.1), SEES-c objective bounds (Eqs. (5.3a), (5.3c), (5.4)), exact zero-divergence
  recovery under `F`-SJS, and SEES-d coarsening / apples-to-pears behavior (Remark 5.2).
- [`DiscreteEstimation.lean`](Papers/arxiv_2303_16971/DiscreteEstimation.lean) — Discrete refined partitions
  `IsDiscreteRefinedPartition`, cell-wise and series formulas for class
  posteriors and densities, discrete density difference, linear
  systems (confusion matrix and discrete posterior correction), and
  crisp-classifier linear systems from Appendix C.
- [`CovariateShift.lean`](Papers/arxiv_2303_16971/CovariateShift.lean) — Conditional-expectation and density
  characterizations of covariate shift and CDI, posterior transfer, Lemma B.1,
  Theorem 4.16, Example 4.15, Remark 4.18 (sparse covariate shift), and repaired
  sufficiency/overlap formulations of Example 4.17.
- [`Errata.lean`](Papers/arxiv_2303_16971/Errata.lean) — Compiling finite-probability counterexamples on `Bool × Bool × Bool`
  substantiating the three entries in `## Formalization Notes`.
- [`Examples.lean`](Papers/arxiv_2303_16971/Examples.lean) — Repaired Example 4.14 (`sjsCovShiftRepairedQ`,
  `repaired_example_sjs_covshift`), Remark 5.2 comparison-reversal witness, and concrete joint
  non-vacuity witnesses on `Bool × Bool × Bool`.
- `## Formalization Notes` — Detailed mathematical descriptions, counterexamples, and repaired
  formulations for the three discrepancies in `arXiv:2303.16971v3`.

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2303_16971
lake exe axioms --module Papers.arxiv_2303_16971
```
