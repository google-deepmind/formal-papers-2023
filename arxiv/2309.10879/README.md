# On integration with respect to filter (`arXiv:2309.10879v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Dmytro Seliutin's paper *On integration with respect to filter* (`arXiv:2309.10879v1`, submitted 19 September 2023; `main.tex`).

## Formalization Notes

The notes below record typographical discrepancies and boundary conventions in Dmytro Seliutin's *On integration with respect to filter* (`arXiv:2309.10879v1`, `main.tex`) encountered during formalization in `Papers.arxiv_2309_10879`.

### 1. Sign Typo in the Definition of `ρ`-Dominance (Section 3, `main.tex`, line 265)

- **Source text**: The definition of `ρ`-dominance (`\F_2 \succ_{\rho} \F_1`) states: *"if for every `\varepsilon < 0` and for each `A_1 \in \F_1` there exists `A_2 \in \F_2` such that for all `(\Pi_2, T_2) \in A_2` there is `(\Pi_1, T_1) \in A_1` such that `\rho((\Pi_1, T_1), (\Pi_2, T_2)) < \varepsilon`."*
- **Note**: Since `ρ` is a metric (`ρ ≥ 0`), requiring `ρ((Π₁, T₁), (Π₂, T₂)) < ε` for `ε < 0` cannot be satisfied for any pair of partitions, rendering the condition false for every proper filter `F₂` (`F₂.NeBot`). In the proof of the immediately following proposition (`main.tex`, line 273), the author writes *"Consider an arbitrary `\varepsilon > 0`"*, confirming that `\varepsilon < 0` is a sign typo for `\varepsilon > 0`.
- **Formalization**:
  - `Papers.arxiv_2309_10879.RhoDominates` (`Papers/arxiv_2309_10879/FilterComparison.lean`) uses `∀ ε : ℝ, 0 < ε → ...`.
  - `Papers.arxiv_2309_10879.not_rhoDominates_neg_eps` (`Papers/arxiv_2309_10879/FilterComparison.lean`) formally proves that for any `a < b` and any filters `F₁, F₂` with `[F₂.NeBot]`, the literal `ε < 0` formulation fails.

### 2. Subsegment Restriction Set-Builder Formulas and Boundary Cases (Section 5, `main.tex`, lines 392–421)

- **Source text**: Given `[α, β] ⊆ [0, 1]` and `(Π, T) ∈ TP[0, 1]` with `T ∩ (α, β) ≠ ∅`, Section 5 distinguishes four inequalities comparing `min(T ∩ (α, β))` and `max(T ∩ (α, β))` against `min(Π ∩ (α, β))`, `max(Π ∩ (α, β))`, `max(Π ∩ (0, α))`, and `min(Π ∩ (β, 1))`, and defines `Π_k` (`k = 1, 2, 3, 4`) by set difference and union with `{α, β}`.
- **Discrepancies & boundary conventions**:
  1. **Typographical omissions in `Π_3` and `Π_4` (`main.tex`, lines 416 and 419)**: In Case 3 (`line 416`), `\min\{\Pi \cap (\alpha)\}` omits `, \beta` for `\min\{\Pi \cap (\alpha, \beta)\}`. In Cases 3 and 4 (`lines 416, 419`), `\Pi \cap [\beta, 1)` excludes the right endpoint `1` whereas Cases 1 and 2 (`lines 410, 413`) write `(\beta, 1)` (excluding `1`, which is only re-added when `β = 1`).
  2. **Empty extrema when `α = 0`, `β = 1`, or `Π ∩ (α, β) = ∅`**: When `α = 0` (respectively `β = 1`), the open interval `(0, α)` (respectively `(β, 1)`) is empty, so `\max\{\Pi \cap (0, α)\}` (respectively `\min\{\Pi \cap (β, 1)\}`) is undefined unless `0` (respectively `1`) is included. Likewise, when `Π` has no nodes inside `(α, β)` (for example, when `Π = {0, 1}` is the trivial partition), `\min\{\Pi \cap (α, β)\}` and `\max\{\Pi \cap (α, β)\}` are empty; the unique tag `t ∈ T ∩ (α, β)` already lies in `[α, β]`, giving `Π_{[α, β]} = {α, β}`.
- **Formalization**:
  - `Papers.arxiv_2309_10879.restrictPartition` (`Papers/arxiv_2309_10879/Subsegment.lean`) constructs the restricted partition directly from the strictly increasing list of indices `k` with `tₖ ∈ (α, β)`: its nodes are `α < t_{k₁} < ⋯ < t_{k_{m-1}} < β` (`m` subintervals) and its tags are `t_{k₁} < ⋯ < t_{k_m}`, which satisfies `t_{k_r} ∈ [ξ'_{r-1}, ξ'_r]` unconditionally without requiring `Π ∩ (α, β) ≠ ∅`, `0 < α`, or `β < 1`.
  - `Papers.arxiv_2309_10879.restrictPartition_interior_node_of_separated_tags` verifies that every interior partition node of `Π` separated by tags in `(α, β)` appears as an interior node of `restrictPartition`, matching the four-case construction whenever the extrema exist.

### 3. Gluing Separation and Degenerate Subsegment Cases (Section 5, `main.tex`, lines 423–446)

- **Source text**: Definition of `[α, β]`-complementedness (`lines 425–433`) forms `(\Pi^*, T^*) \cup (\Pi_1, T_1) \cup (\Pi^{**}, T^{**})` for `(\Pi^*, T^*) \in TP[0, α]` and `(\Pi^{**}, T^{**}) \in TP[β, 1]`, and the subsegment integrability theorem (`lines 437–439`) quantifies over all `[α, β] ⊂ [0, 1]`.
- **Formalization notes**:
  - Because `TaggedPartition` requires strictly increasing tags (`t₁ < ⋯ < tₙ`), concatenating partitions across `α` and `β` requires `t_{\max}(T^*) < t_{\min}(T_1)` and `t_{\max}(T_1) < t_{\min}(T^{**})`. Because every partition in `A_α^β` has all its tags in the open interval `(α, β)` (`restrictSet_tags_mem_Ioo`), while `T^* ⊆ [a, α]` and `T^{**} ⊆ [β, b]`, strict tag separation holds automatically.
  - When `α = a` (respectively `β = b`), the left interval `[a, α]` (respectively right interval `[β, b]`) is degenerate and admits no non-degenerate partition; `glueSubsegment` (`Papers/arxiv_2309_10879/Subsegment.lean`) takes dependent pieces `pL : a < α → TaggedPartition a α` and `pR : β < b → TaggedPartition β b`, omitting the left or right piece at the endpoints.
  - When there exists `A ∈ F` containing no partition with a tag in `(α, β)`, the restricted set `A_α^β` is empty and `subsegmentFilter` equals `⊥`, for which `FilterIntegrable` holds vacuously (`filterIntegrable_subsegment`); when every `A ∈ F` has such a partition, `subsegmentFilter_neBot` guarantees that `F_{[α, β]}` is a proper filter.

## Source & Attribution

- **Title**: *On integration with respect to filter*
- **Author(s)**: Dmytro Seliutin
- **Copyright**: Copyright © 2023 Dmytro Seliutin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.10879 (`arXiv:2309.10879v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Formalizes all definitions, lemmas, propositions, and theorems across Sections 1–5 of `main.tex` on an arbitrary non-degenerate closed interval `[a, b]` (`a < b`, specializing to `[0, 1]` as used in Sections 2–5 of the paper).

## Module Overview

All declarations live in `namespace Papers.arxiv_2309_10879` under `Papers/arxiv_2309_10879/`:

1. **`Papers/arxiv_2309_10879/Partition.lean`** (Sections 1–4 notation)
   - `TaggedPartition a b`: tagged partition `(Π, T)` of `[a, b]` with strictly increasing nodes `a = ξ₀ < ξ₁ < ⋯ < ξₙ = b` and strictly increasing tags `t₁ < ⋯ < tₙ` satisfying `tₖ ∈ [ξₖ₋₁, ξₖ]`.
   - `TaggedPartition.subLength`, `TaggedPartition.diam`: subinterval lengths `Δₖ = ξₖ - ξₖ₋₁` and mesh diameter `d(Π) = maxₖ Δₖ`.
   - `TaggedPartition.lengthAt`: pointwise tag length `ℓ(Π, T, τ)` (Section 4).
   - `riemannSum`: vector-valued and scalar Riemann sums `S(f, Π, T) = ∑ₖ Δₖ • f(tₖ)`.
   - `singleIntervalPartition`, `uniformPartition`: concrete partition constructors.

2. **`Papers/arxiv_2309_10879/FilterIntegral.lean`** (Section 2)
   - `FilterIntegrableAt`, `FilterIntegrable`, `filterIntegral`: `F`-integrability and the filter integral `∫ f dF = Filter.limUnder F (riemannSum f)` (`Definition main_def`).
   - `riemannFilterBasis`, `riemannFilter`: the Riemann mesh filter base `{P_{<δ} : δ > 0}` and generated filter `F_{<δ}`.
   - `FilterBounded`, `filterBounded_of_tendsto`: `F`-boundedness and boundedness of filter-convergent functions (`Lemma lemma_bounded`).
   - `FilterIntegrable.riemannSum_filterBounded`: Riemann sums of an `F`-integrable function are `F`-bounded.
   - `bounded_of_riemannFilterIntegrable`, `bounded_of_filterIntegrable_of_le_riemannFilter`: uniform boundedness of functions integrable with respect to `F_{<δ}` (`Theorem bound`) or any filter `F ≤ F_{<δ}`.
   - `tendsto_add_of_filter`, `tendsto_const_mul_of_filter`, `FilterIntegrable.linear_comb`, `filterIntegral_linear_comb`: linearity of filter limits and of the filter integral (`Lemmas sum`, `mult`, and `Theorem add_mult`).

3. **`Papers/arxiv_2309_10879/FilterComparison.lean`** (Section 3)
   - `basisVec`, `partitionDist`, `partitionDist_eq_sum`, `instMetricSpaceTaggedPartition`: canonical embedding `𝔽 : [a, b] → ℓ¹([a, b], ℝ)`, the metric `ρ((Π₁, T₁), (Π₂, T₂)) = ‖S(𝔽, Π₁, T₁) - S(𝔽, Π₂, T₂)‖`, its explicit sum formula over `T₁ ∩ T₂`, `T₁ \ T₂`, and `T₂ \ T₁`, and the `MetricSpace (TaggedPartition a b)` instance.
   - `RhoDominates`, `rhoDominates_of_le`: `ρ`-dominance `F₂ ≻_ρ F₁` (with `ε > 0`; see `## Formalization Notes`) and implication from filter inclusion `F₂ ≤ F₁`.
   - `FilterIntegrable.mono_filter`: monotonicity of `F`-integrability under `F₂ ≤ F₁`.
   - `FilterIntegrableAt.of_rhoDominates`, `FilterIntegrable.of_rhoDominates`: invariance of filter integrability and integral value for bounded functions under `ρ`-dominance.
   - `not_rhoDominates_neg_eps`: verification that the `ε < 0` variant in the source text is unsatisfiable for every proper filter.

4. **`Papers/arxiv_2309_10879/ExactlyTagged.lean`** (Section 4)
   - `IsExactlyTaggedBasis`, `IsExactlyTagged`, `isExactlyTagged_iff`: exactly tagged filter bases and filters avoiding a strictly decreasing sequence in `[a, b]`.
   - `exists_unbounded_filterIntegrable_of_isExactlyTagged`: every exactly tagged filter admits an unbounded `F`-integrable function.
   - `isExactlyTagged_principal_right_endpoint`: concrete witness showing the hypotheses are inhabited.
   - `exists_unbounded_nonneg_riemannSum_filterBounded_iff`: equivalence (`Theorem th`) between existence of an unbounded non-negative function with `F`-bounded Riemann sums and existence of an injective sequence `(tₙ)` in `[a, b]` with `∑' n, n * ℓ(Π, T, tₙ) < 1` eventually along `F`.

5. **`Papers/arxiv_2309_10879/Subsegment.lean`** (Section 5)
   - `HasInteriorTag`, `restrictPartition`, `restrictPartition_interior_node_of_separated_tags`: restriction `(Π_{[α, β]}, T_{[α, β]}) ∈ TP[α, β]` of a tagged partition with `T ∩ (α, β) ≠ ∅` and agreement with the four-case interior-node construction.
   - `appendPartition`, `riemannSum_appendPartition`, `glueSubsegment`, `riemannSum_glueSubsegment_sub`: concatenation and three-piece gluing of tagged partitions with additive splitting of Riemann sums.
   - `restrictSet`, `subsegmentFilter`, `subsegmentFilter_neBot`, `IsSubsegmentComplemented`: restricted sets `A_α^β`, induced subsegment filter `F_{[α, β]}`, and `[α, β]`-complementedness.
   - `filterIntegrable_subsegment`: if `F` is `[α, β]`-complemented for every `[α, β] ⊆ [a, b]` (`a ≤ α < β ≤ b`) and `f` is `F`-integrable on `[a, b]`, then `f` is `F_{[α, β]}`-integrable on every `[α, β] ⊆ [a, b]`.
