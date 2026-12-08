# Metric Viscosity Solutions and Distance-Like Functions on the Wasserstein Space

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Huajian Jiang and Xiaojun Cui, *Metric viscosity solutions and distance-like functions on the Wasserstein space*, `arXiv:2311.10618` (2023 preprint; published in *Differential Geometry and its Applications*, 2026).

## Source & Attribution

- **Title**: *Metric viscosity solutions and distance-like functions on the Wasserstein space*
- **Author(s)**: Huajian Jiang, Xiaojun Cui
- **Copyright**: Copyright © 2023 Huajian Jiang, Xiaojun Cui (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.10618 (`arXiv:2311.10618v4`, 2023); DOI: https://doi.org/10.1016/j.difgeo.2026.102387 (*Differential Geometry and its Applications*, 2026)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: All formalizable definitions, lemmas, propositions, theorems, corollaries, remarks, and examples from the compiled manuscript `main.tex` are formalized inside `namespace Papers.arxiv_2311_10618`.
- **Canonical shared carriers**: Statements are typed directly on shared `Mathlib`, `TauCeti`, and `PaperLib` carriers, including `TauCeti.WassersteinSpace`, `TauCeti.IsLengthSpace`, `TauCeti.IsGeodesicSpace`, `TauCeti.IsCoupling`, `TauCeti.IsDisplacementInterpolation`, `TauCeti.IsOptimalCoupling`, `TauCeti.geodesicPaths`, `Dynamics.IsStationaryHJSolution`, `Metric.IsIsometricRay`, `Metric.busemannRay`, and `TauCeti.IsLengthSpace.hopf_rinow`.
- **Standing conventions and discrepancies**:
  - Finite Wasserstein exponents `1 ≤ p < ∞` (or `1 < p < ∞`) are explicitly recorded via `[Fact (1 ≤ p)]`, `hp1 : 1 < p`, and `hp : p ≠ ∞`, matching Section 2 of the manuscript.
  - Sequences `ω_n` indexed over `n ≥ 1` with `1 / n^p` weights (Example 2 and Example 5) are shifted by `+ 1` (`1 / (n + 1)^2` and `1 / (n + 1)^p`) over Lean's `0`-indexed `ℕ`.
  - Five statement/proof/example discrepancies discovered during formalization are documented with compiling counterexamples and repaired formulations in [Formalization Notes](#formalization-notes).

## Module Directory

- [`Papers/arxiv_2311_10618/`](Papers/arxiv_2311_10618/): Root umbrella importing all seven modules below.
- [`Defs.lean`](Papers/arxiv_2311_10618/Defs.lean): Local and global metric slopes, metric viscosity solutions, `dl_C`- and `dl_G`-functions, rectifiable and regular curves, rays, unit-speed geodesics, `(ε-)`negative gradient curves, strong metric viscosity solutions, the `δ`-slope partial order `⪰_δ`, `(CS)` conditions (both subsequence and relative-compactness readings and closed-set `(CS)`), and co-rays.
- [`MetricTools.lean`](Papers/arxiv_2311_10618/MetricTools.lean): Ascoli–Arzelà compactness (Theorem 2.9), localized and global sphere-infimum monotonicity (Lemma 3.1, Corollary 3.6), Zorn's Lemma chain construction and `dl_G` equivalence (Lemma 3.4, Lemma 3.5), localized viscosity characterization (Lemma 3.7), full equivalence on complete unbounded length spaces (Theorem 1.5, Corollary 3.8), global `ε`-negative gradient curves (Theorem 1.7), and strong viscosity ray characterizations.
- [`WassersteinTools.lean`](Papers/arxiv_2311_10618/WassersteinTools.lean): Dirac embedding `diracWasserstein`, Prokhorov tightness characterization (Theorem 2.6), bounded weak precompactness (Lemma 2.7), `W_p`-convergence criteria (Theorem 2.8, Lemma 4.2), Wasserstein geodesics (Lemma 2.5), arbitrary-coupling scaling invariance and `(CS)` invariance in `P_p(X)` (Lemma 4.3), and non-branching transfer between `X` and `P_p(X)` (Villani, *Optimal Transport*, Corollary 7.32).
- [`MetricProperties.lean`](Papers/arxiv_2311_10618/MetricProperties.lean): Pointwise infimum stability (Proposition 3.12), bounded global-slope equivalence (Proposition 3.13), stability under locally uniform and locally compact pointwise convergence (Proposition 3.14, Section 3), locally compact sphere attainment, strong viscosity and `(CS)` in locally compact length spaces (Section 3, Remark 1.10), `dl_C ↔ dl_G` (Remark 1.4), equivalence with Crandall–Lions Riemannian eikonal viscosity solutions (Corollary 3.9), and punctured distance functions (Remark 1.14).
- [`WassersteinSolutions.lean`](Papers/arxiv_2311_10618/WassersteinSolutions.lean): Co-ray equivalence (Lemma 4.4), strong metric viscosity solutions from closed-set `(CS)` `dl_C`-functions (Theorem 1.12), unit-speed drop criterion (Lemma 4.5), Wasserstein expectation lift `liftWasserstein` (Theorem 1.13), Weak KAM subray uniqueness (Proposition 4.6), and Busemann representation (Proposition 4.8).
- [`MetricExamples.lean`](Papers/arxiv_2311_10618/MetricExamples.lean): Concrete metric-space examples and counterexamples (Example 1 and sign-flipped repair `-max x 0`, disconnected and exterior-sphere counterexamples for Lemma 3.7 and Proposition 3.13, connected slit square in `WithLp 1 (ℝ × ℝ)`, and infimum non-vacuity witness `-|x|`).
- [`WassersteinExamples.lean`](Papers/arxiv_2311_10618/WassersteinExamples.lean): Concrete Wasserstein examples, `(CS)` witnesses and counterexamples (Example 2, Example 3, Example 4, Example 5, Example 6 and shifted Dirac spheres), non-vacuity witnesses on `P_2(ℝ)` for Theorem 1.12, Theorem 1.13, Proposition 4.6, and Proposition 4.8, and a `P_2(ℝ²)` non-uniqueness witness for Lemma 4.3.

## Paper-to-Lean Index

| Source item (`main.tex`) | Lean declaration(s) |
| :--- | :--- |
| Metric slope / Def. 1.1 (Metric Viscosity Solution) | `ennrealLocalSlopeOn`, `IsMetricViscositySolutionOn`, `IsMetricViscositySolution` |
| Def. 1.2 (`Dl_C`-function) | `IsInfinityDivergingSets`, `IsDlCFunction` |
| Def. 1.3 (`Dl_G`-function) | `IsDlGFunction`, `isDlGFunction_iff` |
| Remark 1.4 (`dl_C` vs `dl_G`) | `IsDlCFunction.lipschitzWith_one`, `IsDlGFunction.lipschitzWith_one`, `isDlCFunction_iff_isDlGFunction_of_locallyCompactSpace` |
| Theorem 1.5 | `isMetricViscositySolution_tfae`, `isMetricViscositySolution_iff_isDlGFunction`, `isMetricViscositySolution_iff_forall_eq_iInf_sphere` |
| Def. 1.6 (`ε`-Negative Gradient Curve) | `IsEpsNegativeGradientCurveOn` |
| Theorem 1.7 | `exists_regular_epsNegativeGradientCurve` |
| Def. 1.8 (Strong Metric Viscosity Solution) | `IsStrongMetricViscositySolutionOn`, `IsStrongMetricViscositySolution`, `isStrongMetricViscositySolution_iff_exists_unitSpeedNegativeGradientRay` |
| Def. 1.9 (`(CS)` Condition) | `SatisfiesCSCondition`, `SatisfiesRelCompactCSCondition` |
| Remark 1.10 (`(CS)` invariance & locally compact case) | `satisfiesRelCompactCSCondition_of_locallyCompactSpace`, `satisfiesCSCondition_of_locallyCompactSpace` |
| Def. 1.11 (`(CS)` Condition for Closed Sets) | `SatisfiesClosedSetCSCondition` |
| Theorem 1.12 | `isStrongMetricViscositySolution_dlC_of_closedSetCSCondition` |
| Theorem 1.13 | `liftWasserstein`, `lipschitzWith_one_liftWasserstein`, `isStrongMetricViscositySolution_liftWasserstein` |
| Remark 1.14 (distance functions on length vs geodesic spaces) | `isMetricViscositySolutionOn_dist_compl`, `exists_not_isStrongMetricViscositySolutionOn_dist_compl_of_not_isGeodesicSpace`, `isStrongMetricViscositySolutionOn_dist_sub_const_of_isGeodesicSpace` |
| Def. 2.1, Def. 2.2, Def. 2.3 | `IsRectifiableOn`, `IsRegularCurveOn`, `IsRay`, `IsUnitSpeedRay`, `IsNegativeGradientCurveOn`, `IsNegativeGradientRay`, `IsUnitSpeedNegativeGradientRay` |
| Lemma 2.5 | `isUnitSpeedGeodesic_wassersteinSpace_iff`, `exists_isUnitSpeedGeodesic_wassersteinSpace` |
| Theorem 2.6 (Prokhorov) | `prokhorov_iff_isCompact_closure` |
| Lemma 2.7 | `exists_subseq_weak_tendsto_of_isBounded` |
| Theorem 2.8 | `tendsto_wasserstein_iff_weak_and_limsup_tail`, `tendsto_wasserstein_iff_weak_and_tail` |
| Theorem 2.9 (Ascoli–Arzelà) | `ascoli_arzela_compact_uniform_seq`, `ascoli_arzela_compact_uniform` |
| Lemma 3.1 | `eq_iInf_sphere_mono_on`, `eq_iInf_sphere_mono_univ` |
| Def. 3.3 (`⪰_δ`), Lemma 3.4 | `deltaGe`, `exists_chain_deltaGe_tendsto` |
| Lemma 3.5, Corollary 3.6 | `isDlGFunction_of_eq_iInf_sphere`, `eq_iInf_sphere_forall` |
| Lemma 3.7 | `isMetricViscositySolutionOn_iff_locally_1lip_and_sphere`, `isMetricViscositySolution_iff_lipschitzWith_and_sphere` |
| Corollary 3.8 | `isDlCFunction_of_isDlGFunction`, `IsMetricViscositySolution.isDlCFunction` |
| Corollary 3.9 (Riemannian equivalence) | `IsRiemannianEikonalViscositySolutionOn`, `isMetricViscositySolutionOn_iff_riemannianEikonal` |
| Proposition 3.12 (infimum of MVS) | `isMetricViscositySolutionOn_iInf`, `isMetricViscositySolution_neg_abs` |
| Global slope & Example 1 | `globalSlopeOn`, `exL617Fun`, `repairedExL617Fun` |
| Proposition 3.13 (Eq. (3.6)) | `isMetricViscositySolutionOn_of_forall_globalSlopeOn_eq_one`, `isMetricViscositySolutionOn_and_lipschitzOnWith_iff_globalSlopeOn` |
| Example 2 | `ex3Seq`, `tendsto_ex3_sub_eq_zero`, `isDlCFunction_zero_wassersteinSpace`, `not_isDlGFunction_zero_wassersteinSpace`, `not_isMetricViscositySolutionOn_zero_wassersteinSpace` |
| Stability (locally compact pointwise & Prop. 3.14) | `isMetricViscositySolutionOn_of_tendsto_locallyCompactSpace`, `isMetricViscositySolutionOn_of_tendstoLocallyUniformly` |
| Def. 4.1 (Co-ray), Lemma 4.2 | `IsUnitSpeedCorayTo`, `IsCorayTo`, `tendsto_wasserstein_iff_weak_and_coupling_tail` |
| Lemma 4.3 | `coupling_tail_scaling_invariant`, `satisfiesRelCompactCSCondition_wasserstein_invariant`, `satisfiesCSCondition_wasserstein_invariant`, `exists_ne_endpointLaw_isUnitSpeedGeodesic_wassersteinSpace` |
| Examples 3, 4, 5 | `satisfiesCSCondition_of_mem_isRay`, `satisfiesCSCondition_nat_diracWasserstein`, `satisfiesCSCondition_diracWasserstein`, `ex5Seq`, `not_satisfiesCSCondition_ex5Seq` |
| Lemma 4.4 | `exists_unitSpeedCorayTo_iff_satisfiesCSCondition`, `exists_coray_iff_satisfiesCSCondition` |
| Example 6 (closed-set `(CS)`) | `not_satisfiesClosedSetCSCondition_ex855Sets`, `ex856Sets_empty`, `repairedDiracLevelSets`, `satisfiesClosedSetCSCondition_repairedDiracLevelSets` |
| Lemma 4.5 | `isUnitSpeedNegativeGradientRay_of_unitSpeedCurve`, `isUnitSpeedNegativeGradientRay_of_eVariationOn_le` |
| Villani Cor. 7.32 & Proposition 4.6 (Weak KAM Property) | `isNonbranchingGeodesics_wassersteinSpace_iff`, `unique_subray_of_isStrongMetricViscositySolution` |
| Def. 4.7 & Proposition 4.8 | `Metric.busemannRay`, `isStrongMetricViscositySolution_eq_iInf_busemannRay` |

## Formalization Notes

All references below are to the compiled manuscript `main.tex` (`arXiv:2311.10618`, 2023 preprint, Huajian Jiang and Xiaojun Cui, *Metric viscosity solutions and distance-like functions on the Wasserstein space*; published in *Differential Geometry and its Applications*, 2026). Every note below is accompanied by a compiling counterexample and a repaired Lean 4 formulation in `Papers.arxiv_2311_10618`.

### 1. Localization Hypothesis in Lemma 3.7 (and Lemma 3.1)

- **Source (Lemma 3.7; cf. Lemma 3.1)**: Lemma 3.7 states that on an open subset `Ω` of a complete length space `Y`, `u : Ω → ℝ` is a metric viscosity solution if and only if:
  1. `u` is `1`-Lipschitz (written globally rather than locally inside `Ω`), and
  2. for every `y ∈ Ω`, there exists `r > 0` such that `u(y) = inf_{x ∈ ∂B_r(y)} (u(x) + d(x, y))` (without requiring `B_r(y) ⊆ Ω`).
- **Discrepancy**: Even on an open interval `(0, 1) ⊂ ℝ` or on a connected bounded open slit square in `ℓ¹(ℝ²)`, a metric viscosity solution need only be *locally* `1`-Lipschitz on balls strictly inside `Ω`, and the sphere-infimum identity need only hold for radii `r < R` with `B_R(y) ⊆ Ω`. Without this localization, a `1`-Lipschitz metric viscosity solution on `(0, 1)` can violate the sphere-infimum identity for large spheres `∂B_r(y)` intersecting `Ωᶜ`, and a metric viscosity solution on a bounded connected non-convex domain can fail both global `1`-Lipschitzness on `Ω` and the unlocalized sphere identity.
- **Compiling counterexamples** (`MetricExamples.lean`):
  - `exteriorSpikeFun` (`x` on `(0, 1)` and `100` outside): `isMetricViscositySolutionOn_exteriorSpikeFun` proves it is a metric viscosity solution on `(0, 1)` that is `1`-Lipschitz on `(0, 1)`, while `exteriorSpikeFun_sphere_ne` proves the sphere-infimum equality fails at `y = 1 / 2` for `r = 2`.
  - `slitSquareFun` on the connected bounded open slit square `slitSquare ⊂ WithLp 1 (ℝ × ℝ)`: `isMetricViscositySolutionOn_slitSquareFun` proves it is a metric viscosity solution, while `not_lipschitzOnWith_slitSquareFun` and `slitSquareFun_sphere_ne` prove it is not globally `1`-Lipschitz on `slitSquare` and violates the unit-sphere infimum at `(1, -1 / 2)`.
- **Repaired formalization** (`MetricTools.lean`):
  - `isMetricViscositySolutionOn_iff_locally_1lip_and_sphere` replaces `(i)` by `LocallyLipschitzWithOneOn u Ω` and `(ii)` by `∃ R > 0, Metric.ball y R ⊆ Ω ∧ ∀ r ∈ Ioo 0 R, ...`.
  - `eq_iInf_sphere_mono_on` localizes Lemma 3.1 using `hr₀R : r₀ < R` and `LipschitzOnWith 1 u (Metric.ball y₀ R)`.

### 2. Sign Discrepancy in Global-Slope Example (Example 1)

- **Source (Example 1)**: Defines `u(x) = 0` for `x ∈ (-∞, 0]` and `u(x) = x` for `x ∈ (0, ∞)` (i.e. `u(x) = max x 0`), claiming `l_u(x) = 1` for all `x ∈ ℝ` while `u` is not a metric viscosity solution on `ℝ`.
- **Discrepancy**: For `x ≤ 0` and any `y ∈ ℝ`, `u(x) = 0 ≤ u(y)`, so `(u(x) - u(y))^+ = 0` and the global slope is `l_u(x) = 0 ≠ 1` on `(-∞, 0]`. The intended counterexample is the negated function `-max x 0` (`0` on `(-∞, 0]`, `-x` on `(0, ∞)`).
- **Compiling disproof and repaired example** (`MetricExamples.lean`):
  - `globalSlopeOn_exL617Fun_eq_zero` proves `globalSlopeOn exL617Fun Set.univ x = 0` for all `x ≤ 0`.
  - `repairedExL617Fun x := -max x 0` satisfies `globalSlopeOn_repairedExL617Fun_eq_one` for every `x : ℝ`, while `ennrealLocalSlopeOn_repairedExL617Fun_neg_one` and `not_isMetricViscositySolution_repairedExL617Fun` verify that its local slope vanishes at `-1` and it is not a metric viscosity solution.

### 3. Global `1`-Lipschitz Hypothesis in Bounded Global-Slope Characterization (Proposition 3.13)

- **Source (Proposition 3.13, Eq. (3.6))**: Proposition 3.13 states that for a continuous function `u : Ω → ℝ` on a bounded open subset `Ω` of a complete length space `Y`, `u` is a metric viscosity solution if and only if `l_u(y) = 1` for all `y ∈ Ω`.
- **Discrepancy**: While `∀ y ∈ Ω, l_u(y) = 1` implies `u` is globally `1`-Lipschitz on `Ω` (and hence a metric viscosity solution on `Ω`), the converse direction fails without assuming `u` is globally `1`-Lipschitz on `Ω`: on disconnected open sets (from separated components) and even on bounded connected non-convex open sets (whose intrinsic path distance exceeds ambient `d(x, y)`), a metric viscosity solution need not be globally `1`-Lipschitz and can satisfy `l_u(y) > 1`.
- **Compiling counterexamples** (`MetricExamples.lean`):
  - `disconnectedViscosityFun` on bounded open `disconnectedOpenInterval = (0, 1) ∪ (2, 3)`: `isMetricViscositySolutionOn_disconnectedViscosityFun`, `not_lipschitzOnWith_disconnectedViscosityFun`, and `globalSlopeOn_disconnectedViscosityFun_ne_one`.
  - `slitSquareFun` on bounded connected open `slitSquare ⊂ WithLp 1 (ℝ × ℝ)`: `isConnected_slitSquare`, `isMetricViscositySolutionOn_slitSquareFun`, `not_lipschitzOnWith_slitSquareFun`, and `globalSlopeOn_slitSquareFun_ne_one`.
- **Repaired formalization** (`MetricProperties.lean`):
  - `isMetricViscositySolutionOn_and_lipschitzOnWith_iff_globalSlopeOn` and `isMetricViscositySolutionOn_iff_globalSlopeOn_of_lipschitz` establish exact equivalence between `(IsMetricViscositySolutionOn u Ω ∧ LipschitzOnWith 1 u Ω)` and `(ContinuousOn u Ω ∧ ∀ y ∈ Ω, globalSlopeOn u Ω y = 1)`.

### 4. Optimal-Coupling Identification Step in Proof of Lemma 4.3

- **Source (Lemma 4.3)**: The statement of Lemma 4.3—that the `(CS)` condition on `P_p(X)` (`p > 1`) is independent of `σ > 0`, basepoint `ω₀`, and unit-speed geodesics `{μ^n}`—is true. However, in the proof, after taking arbitrary dynamic geodesic plans `α^n` and `β^n` for two unit-speed geodesics `ν^n` and `ρ^n` connecting `ω₀` to `ω_n`, the proof identifies `(e_0, e_{L_n})_# α^n` with `(e_0, e_{L_n})_# β^n`, which assumes uniqueness of the optimal coupling between `ω₀` and `ω_n`.
- **Discrepancy**: Even on a complete, separable, locally compact, non-compact, strictly convex geodesic space with `p = 2 > 1` (e.g. `ℝ²`), optimal couplings and geodesic endpoint plans between two measures need not be unique.
- **Compiling counterexample** (`WassersteinExamples.lean`):
  - `exists_ne_endpointLaw_isUnitSpeedGeodesic_wassersteinSpace` exhibits `μ = (1/2)δ_{(0,0)} + (1/2)δ_{(1,1)}` and `ν = (1/2)δ_{(0,1)} + (1/2)δ_{(1,0)}` in `P_2(EuclideanSpace ℝ (Fin 2))` joined by two distinct unit-speed geodesics `γ₁ ≠ γ₂` and dynamic geodesic plans `α₁, α₂` whose endpoint laws `α₁.endpointLaw ≠ α₂.endpointLaw` are two distinct optimal couplings.
- **Repaired proof** (`WassersteinTools.lean`):
  - `coupling_tail_scaling_invariant` and `coupling_tail_scaling_invariant_limsup` express the rescaled tail vanishing condition for any coupling `π^n` between `ω₀` and `ω_n` equivalently in terms of the marginal tail of `ω_n` alone, yielding `satisfiesRelCompactCSCondition_wasserstein_invariant` and `satisfiesCSCondition_wasserstein_invariant` without assuming uniqueness of optimal couplings.

### 5. Nonemptiness Guard in Closed-Set `(CS)` Dirac-Sphere Example (Example 6)

- **Source (Example 6)**: For an arbitrary reference measure `ω₀ ∈ P_p(X)`, defines `K_n = {δ_x : x ∈ X, W_p(δ_x, ω₀) = n}` and asserts `{K_n}` satisfies the closed-set `(CS)` condition (yielding a `dl_C`-function).
- **Discrepancy**: `IsInfinityDivergingSets` (Definition 1.2) requires each `K_n` to be nonempty. If `inf_{x ∈ X} W_p(δ_x, ω₀) > n`, then `K_n = ∅`.
- **Compiling counterexample and repaired construction** (`WassersteinExamples.lean`):
  - `ex856Sets_empty` proves that for `ω₀ = (1/2)δ_0 + (1/2)δ_4 ∈ P_2(ℝ)`, `W_2(δ_x, ω₀) ≥ 2` for every `x : ℝ`, so `K_0 = ∅` and `K_1 = ∅`.
  - `repairedDiracLevelSets p ω₀ x₀ n := {δ_x | W_p(δ_x, ω₀) = n + W_p(δ_{x₀}, ω₀)}` shifts the radius by `W_p(δ_{x₀}, ω₀)`, and `satisfiesClosedSetCSCondition_repairedDiracLevelSets` proves that over any complete separable locally compact unbounded length space `X`, `{repairedDiracLevelSets p ω₀ x₀ n}` is nonempty, closed (compact), diverges to infinity, and satisfies `SatisfiesClosedSetCSCondition`.
