# Weighted Twisted Inhomogeneous Diophantine Approximation (`arXiv:2307.13210`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

### 1. Theorem 3: Missing `min {τ₁, τ₂} ≤ m` Hypothesis When `τ₁ ≠ τ₂`

- **Source location**: `main.tex`, Theorem 3
  (lines 427–440), following Remark (lines 441–444), and Section 3.3 proof (lines 854–881) in
  `arXiv:2307.13210`.

- **Note**: For `n = 2`, weight vectors `v = (v₁, v₂)` and `α`, `A ∈ Bad_α(v)`,
  `ψ_i(r) = r^{-τ_i}` with `τ_i ≥ v_i m / 2`, and the side condition (1.3)
  (`main.tex:433-435`), Theorem 3 asserts
  $$\dim_H W_A(\Psi) = \frac{m + \max\{\tau_1, \tau_2\} - \min\{\tau_1, \tau_2\}}{\max\{\tau_1, \tau_2\}}.$$
  The Remark immediately following (`main.tex:443`) states that (1.3) holds
  automatically whenever `min{τ₁, τ₂} ≥ m`.

  When `min{τ₁, τ₂} > m` and `τ₁ ≠ τ₂`, the difference `m - min{τ₁, τ₂}` is strictly negative.
  Writing `τ_min := min{τ₁, τ₂}` and `τ_max := max{τ₁, τ₂}`, comparing the two candidate values
  gives
  $$\frac{m}{\tau_{\min}} = 1 + \frac{m - \tau_{\min}}{\tau_{\min}} < 1 + \frac{m - \tau_{\min}}{\tau_{\max}} = \frac{m + \tau_{\max} - \tau_{\min}}{\tau_{\max}}.$$
  In the proof (`main.tex:860, 869, 874`), after computing `d(τ₁) = 1 + (m - τ₁) / τ₁ = m / τ₁` and
  `d(τ₂) = 1 + (m - τ₁) / τ₂` in the case `τ₁ < τ₂`, the term `(m - τ₁) / τ₁` is omitted from
  `min d(A)` on line 874, which is only valid when `m - τ₁ ≥ 0` (that is, `τ₁ ≤ m`). In fact,
  both the covering upper bound (`main.tex:793`) and the Wang–Wu lower bound yield
  $$\dim_H W_A(\Psi) = \min\left\{\frac{m}{\min\{\tau_1, \tau_2\}},\; \frac{m + \max\{\tau_1, \tau_2\} - \min\{\tau_1, \tau_2\}}{\max\{\tau_1, \tau_2\}}\right\},$$
  which equals `m / min{τ₁, τ₂}` whenever `min{τ₁, τ₂} > m` and `τ₁ ≠ τ₂`.

- **Formal counterexample**:
  `Papers.arxiv_2307_13210.dim_result_2_counterexample`
  (`Papers/arxiv_2307_13210/HausdorffDimension.lean`) proves that for `n = m = 2`,
  `v = α = ![3 / 4, 5 / 4]`, `A = Matrix.diagonal (fun _ : Fin 2 ↦ √2)`, and `τ = ![3, 4]`:
  - `IsWeightVec v` and `IsWeightVec α`,
  - `IsWeightedBadlyApproximable v α A`,
  - `τ i ≥ v i * (2 / 2)` for `i ∈ Fin 2`, `min (τ 0) (τ 1) = 3 ≥ 2`, and (1.3) holds,
  - yet `dimH (twistedApproxSet A α (fun i r ↦ r ^ (-τ i))) = ENNReal.ofReal (2 / 3) ≠ ENNReal.ofReal (3 / 4)`.

- **Amended formal statements**:
  - `Papers.arxiv_2307_13210.dimH_twistedApproxSet_finTwo_repaired`: sharp formula
    `dimH W_A(Ψ) = min (m / min τ₀ τ₁) ((m + max τ₀ τ₁ - min τ₀ τ₁) / max τ₀ τ₁)` under the exact
    stated hypotheses of Theorem 3.
  - `Papers.arxiv_2307_13210.dimH_twistedApproxSet_finTwo_eq_of_min_le`: the original expression
    `(m + max τ₀ τ₁ - min τ₀ τ₁) / max τ₀ τ₁` with the missing condition `min (τ 0) (τ 1) ≤ m`
    restored.

## Source & Attribution

- **Title**: *Weighted twisted inhomogeneous diophantine approximation*
- **Author(s)**: Mumtaz Hussain, Benjamin Ward
- **Copyright**: Copyright © 2023 Mumtaz Hussain, Benjamin Ward (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.13210 (`arXiv:2307.13210v1`); DOI: https://doi.org/10.1088/1361-6544/ad871b; Nonlinearity
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, preliminary lemmas, propositions, and main theorems
(Theorems 1–3, Corollary 1, Section 2.1–2.2 equivalences and transference results, and the
Section 3.1 ubiquity proposition) of `main.tex` (`arXiv:2307.13210`),
verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) inside
`namespace Papers.arxiv_2307_13210`.

- **Theorem 3 boundary**: As detailed in `## Formalization Notes`, the
  equality asserted in Theorem 3 (`main.tex:438`) omits the threshold `min {τ₁, τ₂} ≤ m` when
  `τ₁ ≠ τ₂`. The formalization establishes the sharp dimension formula
  `min (m / min τ₀ τ₁) ((m + max τ₀ τ₁ - min τ₀ τ₁) / max τ₀ τ₁)`
  (`dimH_twistedApproxSet_finTwo_repaired`), recovers the paper's exact formula under the
  hypothesis `min τ₀ τ₁ ≤ m` (`dimH_twistedApproxSet_finTwo_eq_of_min_le`), and gives an explicit
  compiling counterexample (`dim_result_2_counterexample`) satisfying every standing and local
  hypothesis of Theorem 3.

## Mathematical Overview & Main Declarations

1. **Weighted norms, approximation sets, and singular/badly approximable matrices**
   (`Defs.lean`):
   - `IsWeightVec`, `weightedSupNorm`, `weightedIntSupNorm`, and lattice-point bounds
     (`card_weightedIntSupNorm_le_bound`, `ncard_weightedIntSupNorm_le_mul_pow`).
   - Twisted inhomogeneous `Ψ`-approximable set `W_A(Ψ)` (`twistedApproxSet`,
     `mem_twistedApproxSet_iff_infinite_q`, `measurableSet_twistedApproxSet`).
   - Weighted `(v, α)`-singular matrices (`IsWeightedSingular`, `isWeightedSingular_iff_tendsto`),
     `(v, α)`-badly approximable matrices (`IsWeightedBadlyApproximable`,
     `isWeightedBadlyApproximable_iff_forall_ne_zero`), return level sets `L_α(v, A, ε)`
     (`returnLevelSet`), Lemma 1
     (`isWeightedSingular_iff_forall_finite_returnLevelSet`), Lemma 2
     (`isWeightedBadlyApproximable_iff_exists_ici_subset_returnLevelSet`), and
     `IsWeightedBadlyApproximable.not_isWeightedSingular`.
2. **Kronecker criterion and weighted Weyl equidistribution** (`WeylEquidistribution.lean`):
   - Fractional part map `fractVec` and the transpose criterion
     (`transpose_mulVec_notMem_int_of_approx`, `transpose_mulVec_notMem_int_of_denseRange`).
   - Weighted lattice box `weightedIntBall`, asymptotic box count
     (`tendsto_card_weightedIntBall_div_two_pow`), exponential-sum cancellation
     (`tendsto_weylSum_weightedIntBall_eq_zero`), and Lemma 4
     (`tendsto_card_fractVec_mulVec_mem_ball_div_card`,
     `tendsto_card_fractVec_mulVec_mem_ball_div_two_pow`).
3. **Weighted inhomogeneous transference and twisted Dirichlet corollary** (`Transference.lean`):
   - Lemma 3 (`transferenceConst`,
     `exists_int_abs_mulVec_sub_lt_of_forall_ne_zero`,
     `exists_int_weightedSupNorm_sub_lt_of_forall_ne_zero`).
   - Corollary 2 (`dirichletTransferenceConst`,
     `twisted_dirichlet_of_mem_returnLevelSet`, `exists_returnLevelSet_infinite_dirichlet`,
     `twisted_dirichlet`) and non-singular equidistribution
     (`approx_of_not_isWeightedSingular`,
     `tendsto_card_fractVec_mulVec_mem_ball_div_two_pow_of_not_isWeightedSingular`).
4. **Weighted local rectangle ubiquity** (`WeightedUbiquity.lean`):
   - Section 3.1 Proposition 1 (`localUbiquitous_twisted_returnLevels_half`,
     `localUbiquitousRect_twisted_returnLevels`) and dyadic-separation pairwise-disjoint ubiquity
     (`dyadicSeparationConst`, `localUbiquitous_twisted_dyadic_separation`).
5. **Lebesgue measure dichotomy (Theorem 1 and Corollary 1)** (`MeasureDichotomy.lean`):
   - Theorem 1:
     `volume_twistedApproxSet_eq_one_of_not_isWeightedSingular`.
   - Borel–Cantelli convergence theorem: `volume_twistedApproxSet_eq_zero_of_summable`.
   - Corollary 1:
     `volume_twistedApproxSet_eq_one_of_isWeightedBadlyApproximable`,
     `volume_twistedApproxSet_zero_one_of_isWeightedBadlyApproximable`.
6. **Hausdorff dimension and measure (Theorems 2 and 3)** (`HausdorffDimension.lean`):
   - Section 3.3 covering upper bound (`weightedJarnikDim_div_eq`,
     `dimH_twistedApproxSet_rpow_le`) and Wang–Wu mass-transference lower bounds
     (`hausdorffMeasure_ball_inter_twistedApproxSet_eq_top_of_lt`,
     `le_dimH_ball_inter_twistedApproxSet_rpow`, `le_dimH_twistedApproxSet_rpow`).
   - Theorem 2: `dimH_twistedApproxSet_unweighted_eq`.
   - Theorem 3 and Remark on (1.3):
     `wangWuDim_finTwo_eq_min`, `dimH_twistedApproxSet_finTwo_repaired`,
     `dimH_twistedApproxSet_finTwo_eq_of_min_le`, `annoying_condition_of_min_ge`, and
     `dim_result_2_counterexample`.
7. **Non-vacuity witnesses**:
   Explicit witnesses on `A = Matrix.diagonal (fun _ : Fin 2 ↦ √2)` (both equal weights `![1, 1]`
   and unequal weights `![3 / 4, 5 / 4]`) verify joint hypothesis satisfiability across
   `Defs.lean`, `WeylEquidistribution.lean`, `Transference.lean`, `MeasureDichotomy.lean`, and
   `HausdorffDimension.lean`, using `TauCeti.badlyApproximable_sqrt_two` from
   `TauCeti.NumberTheory.DiophantineApproximation.BadlyApproximable` and the shared
   inhomogeneous-transference, rectangle-ubiquity, and Wang–Wu mass-transference libraries.

## Module Structure & Source Mapping

| Lean file | Source sections / labels (`main.tex`) |
|:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2307_13210/Defs.lean) | Section 1.1 ((1.1), (1.2)), Section 2.1 (Lemmas 1, 2) |
| [`WeylEquidistribution.lean`](Papers/arxiv_2307_13210/WeylEquidistribution.lean) | Section 2.2 (Kronecker criterion, Lemma 4) |
| [`Transference.lean`](Papers/arxiv_2307_13210/Transference.lean) | Section 2.2 (Lemma 3, Corollary 2, non-singular Lemma 4) |
| [`WeightedUbiquity.lean`](Papers/arxiv_2307_13210/WeightedUbiquity.lean) | Section 2.3 & Section 3.1 (Proposition 1, dyadic separation) |
| [`MeasureDichotomy.lean`](Papers/arxiv_2307_13210/MeasureDichotomy.lean) | Section 1.1 & Section 3.2 (Theorem 1, Corollary 1, Borel–Cantelli proof) |
| [`HausdorffDimension.lean`](Papers/arxiv_2307_13210/HausdorffDimension.lean) | Section 1.1 & Section 3.3 (Covering upper bound, Theorem 2, Theorem 3, Remark, counterexample) |
| [`Papers/arxiv_2307_13210/`](Papers/arxiv_2307_13210/) | Top-level umbrella module exporting the complete `Papers.arxiv_2307_13210` library |
