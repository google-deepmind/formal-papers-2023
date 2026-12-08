# Formalization of *Liminf approximation sets for abstract rationals*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All references below are to the compiled LaTeX source `liminf_approximation.tex` of Mumtaz Hussain and Benjamin Ward, *"Liminf approximation sets for abstract rationals"* (`arXiv:2309.13338v1`, DOI `10.1007/s00209-025-03841-4`). Every discrepancy listed below is witnessed by a compiling Lean 4 counterexample in [`Errata.lean`](Papers/arxiv_2309_13338/Errata.lean) on canonical carriers satisfying the stated standing assumptions, paired with the amended theorem in the main development.

---

### 1. `liminf` instead of `limsup` in the cumulative log-ratio exponent `α_S`

- **Source location**: Theorem 1.6 (main dimension theorem, lines 264–269), Theorem 1.9 (eventual-liminf corollary, lines 288–293), and Sections 3.2–3.3 (lines 837–841, 941–948, 1073–1077); propagated to Theorems 2.1, 2.3, 2.4, 2.5, 2.6, and 2.7.
- **Note**: The source defines
  $$\alpha_S = \liminf_{j \to \infty} \frac{\sum_{i=1}^{j-1} \log \beta(q_i)}{\log \beta(q_j)}.$$
  Because `(∑_{i < j} log β(q_i)) / log β(q_j)` appears with a negative coefficient in the Hausdorff dimension formula (while `τ_i > 1`), the upper bound covering argument selects a subsequence realizing `liminf_{j → ∞}` of the covering exponent—which corresponds to the `limsup` of the cumulative log-ratio—and the lower bound requires `(∑_{i < k} log β(q_i)) / log β(q_k) ≤ α_S + ε` for all sufficiently large `k`, which again holds for `α_S = limsup` rather than `liminf`. When the cumulative log-ratio fails to converge, the dimension equals the formula evaluated at `Filter.limsup`, strictly below the formula evaluated at `Filter.liminf`.
- **Counterexample**: [`erratum_liminf_vs_limsup_counterexample`](Papers/arxiv_2309_13338/Errata.lean) takes `F = [0, 1]` with `unitIntervalRatGrid` (`β(q) = q`), `τ = 3 / 2`, and `S j = 2 ^ (8 ^ ⌊j / 2⌋ · (if 2 ∣ j then 1 else 2))`. This satisfies `growthRatio (β ∘ S) j ≥ 2`, `Filter.liminf (cumLogRatio (β ∘ S)) atTop = 3 / 7 < 5 / 7 = Filter.limsup ...`, and `dimH (liminfApproxSet ...) ≤ dimH (eventuallyLiminfApproxSet ...) ≤ 3 / 7 < 11 / 21`, where `11 / 21` is the formula evaluated at `liminf`.
- **Amended theorems**: [`UpperBound.lean`](Papers/arxiv_2309_13338/UpperBound.lean), [`LowerBound.lean`](Papers/arxiv_2309_13338/LowerBound.lean), and [`MainTheorems.lean`](Papers/arxiv_2309_13338/MainTheorems.lean) use `Filter.limsup (cumLogRatio (β ∘ S)) Filter.atTop` (and specialize to `1 / (k - 1)` when `growthRatio` converges).

---

### 2. Missing initial-layer / alignment conditions for non-eventual `Λ_Q^S(τ)`

- **Source location**: Theorem 1.6 (main dimension theorem, lines 261–270) and Section 3.3.1 (lines 870–886).
- **Note**: Theorem 1.6 assumes only the global growth infimum `inf_j log β(q_j) / log β(q_{j-1}) = h_S > τ_i > 1` on an arbitrary abstract rational system `P(q)` in `F`. Without an alignment or initial-scale nesting hypothesis linking the early layers `P(q_1), P(q_2), ...`, early approximation neighborhoods can be pairwise disjoint even when `1 < β(q_1)` and `growthRatio` is constant. In Section 3.3.1 (line 885), the lower-bound estimate `(c_1 / c_2) 2^{-2δ} β(q_2)^δ β(q_1)^{-∑ τ_i δ_i}` can also be strictly less than `1` at small `q_1`, so integrality of cardinality does not ensure at least one child rectangle (`0` satisfies integrality).
- **Counterexample**: [`erratum_empty_liminfApproxSet_abstract_rationals`](Papers/arxiv_2309_13338/Errata.lean) constructs a maximal abstract rational system on `[0, 1]` with `β(j) = 4 ^ (2 ^ j)` (`growthRatio = 2`, `cumLogRatio → 1`, `1 < τ < 2`), where the dimension formula is strictly positive, yet levels `j = 0, 1, 2` have empty intersection (`liminfApproxSet = ∅` and `dimH = 0`).
- **Amended theorems**: For `\widehat{Λ}_Q^S(τ)` (`eventuallyLiminfApproxSet`), the dimension theorem (`dimH_eventuallyLiminfApproxSet_eq`) requires no initial-layer assumption. For non-eventual `Λ_Q^S(τ)` (`liminfApproxSet`), [`MainTheorems.lean`](Papers/arxiv_2309_13338/MainTheorems.lean) proves the exact dimension under any of: a frequent seed rectangle (`dimH_liminfApproxSet_eq_of_seed`), a common rational center (`dimH_liminfApproxSet_eq_of_isAbstractRationalSystem_of_common_center`), or global step-wise nesting (`dimH_liminfApproxSet_eq_of_forall_nested`), together with `1 < β(S 0)`.

---

### 3. Omitted Ahlfors scale horizon `r₀` in the volume-counting bounds

- **Source location**: Lemma 3.2 (volume-counting bounds, lines 737–758); see also Lemma 3.3 (exponential growth decay lemma, lines 760–780).
- **Note**: Lemma 3.2 states both upper and lower bounds for `# {p ∈ P_i(q) : p ∈ B_i(x_i, r)}` for all `r > β(q)⁻¹` without requiring `r` (specifically `(3 / 2) * r < r₀` for the upper bound, and `r / 2 < r₀`, `β(q)⁻¹ < r₀` or `2 * β(q)⁻¹ < r₀` for the lower bound) to lie within the Ahlfors regularity scale horizon `r₀` of line 192. In addition, the upper-bound proof divides `μ_i(B_i(x_i, r))` by `μ_i(B_i(p, β(q)⁻¹ / 2))` even though balls `B_i(p, β(q)⁻¹ / 2)` for `p ∈ B_i(x_i, r)` need not lie in `B_i(x_i, r)` (only in `B_i(x_i, 3 / 2 * r)` when `β(q)⁻¹ < r`).
- **Counterexample**: [`erratum_volArg_missing_scale_horizon`](Papers/arxiv_2309_13338/Errata.lean) uses `unitInterval` (`[0, 1]`) with `(volume : Measure unitInterval)` (`c₁ = 1 / 2`, `c₂ = 2`, `δ = 1`, `r₀ = 1`) and `P = unitIntervalRatGrid 2 = {0, 1 / 2, 1}` (`β = 2`): at `x = 1 / 2` and `r = 100 > 1 / 2`, `# (P ∩ B(x, r)) = 3 < 25 = (c₁ / c₂) 2^{-δ} (r β)^δ`.
- **Amended declarations**: [`Defs.lean`](Papers/arxiv_2309_13338/Defs.lean) formalizes `ncard_inter_ball_le_of_isSeparatedBy_ahlfors`, `le_ncard_inter_ball_of_isMaximalSeparatedSet_ahlfors`, and `le_ncard_inter_ball_of_isWeakMaximalSeparatedSet_ahlfors` with explicit `r₀` horizon bounds, and handles the boundary case `ρ < r ≤ 2 * ρ` (or `4 * ρ`) directly via maximality (`≥ 1`). (For Lemma 3.3, `1 < β(q_1)` is likewise included explicitly so `0 < log β(q_1)`.)

---

### 4. Non-eventual `W_n^S(τ)` written instead of `\widehat{W}_n^S(τ)` under a `liminf` growth condition

- **Source location**: Theorem 2.3 (real approximation under `liminf` growth, lines 366–375).
- **Note**: Theorem 2.3 applies Theorem 1.9 (which concerns `\widehat{Λ}_Q^S(τ)` under a `liminf` growth condition) to real approximation, but writes `W_n^S(τ)` (`realLiminfApproxSet`, approximating at every `j ∈ ℕ`) in its conclusion instead of `\widehat{W}_n^S(τ)` (`eventuallyRealLiminfApproxSet`). As noted already in Remark 1.7, a `liminf` growth condition permits finitely many initial terms violating `h_S > τ_i + 1` or creating disjoint initial layers.
- **Counterexample**: [`erratum_realCorollary2_nonEventual_empty`](Papers/arxiv_2309_13338/Errata.lean) takes `S 0 = 2`, `S (j + 1) = 3 ^ (5 ^ j)` (`growthRatio → 5`, `cumLogRatio → 1 / 4`), constant shift `θ = 1 / 2`, and `τ = 3` (`0 < 3 < 5 - 1`, abstract-rational exponent `4`): the claimed dimension is `1 / 16 > 0`, whereas both `liminfApproxSet` and `realLiminfApproxSet` (`W_1^S(3)`) are empty (`dimH = 0`) because `q₀ = 2` and `q₁ = 3` have disjoint `(1 / 2)`-shifted approximation intervals.
- **Formalized statement**: `dimH_eventuallyRealLiminfApproxSet_eq` in [`RealApprox.lean`](Papers/arxiv_2309_13338/RealApprox.lean) establishes the dimension formula for `eventuallyRealLiminfApproxSet` under the `liminf` growth hypothesis (while `dimH_realLiminfApproxSet_eq` establishes it for `realLiminfApproxSet` under the global infimum condition `1 < S 0` and `∀ j, h_S ≤ growthRatio ... j`).

---

### 5. `p`-adic weighted exponent hypothesis `h_S > τ_i + 1 > 0` instead of `h_S > τ_i > 1`

- **Source location**: Theorem 2.5 (Section 2.2, lines 438–447; specifically line 443).
- **Note**: In the weighted `p`-adic theorem, line 443 requires `h_S > τ_i + 1 > 0` (matching the shifted real exponent condition in Section 2.1). However, `\mathcal{W}_{\mathbb{Z}_p^n}^S(\tau)` uses radius `p^{-k_j τ_i}` with abstract-rational exponent `τ_i` directly (not `τ_i + 1`), so Theorem 1.6 requires `h_S > τ_i > 1` (just as in the 1D `p`-adic Theorem 2.4 at line 422). Permitting `0 < τ_i ≤ 1` (or `-1 < τ_i ≤ 0`) makes the claimed dimension exceed the dimension of the ambient space `ℤ_[p]^n`. Additionally, `P(p^k) = {a / (p^k - 1) : 1 ≤ a ≤ p^k}` satisfies weak maximality (`|x - p|_p ≤ p^{-k}`) rather than strict `< p^{-k}`, because in `ℤ_[p]` every open ball of radius `p^{-k}` has Haar measure `p^{-(k+1)}`, so `p^k` balls cover only measure `p^{-1}` (`not_isMaximalSeparatedSet_padicRatSet_two_one` at `p = 2, k = 1, x = 3`).
- **Counterexample**: [`erratum_padic_exponent_condition_counterexample`](Papers/arxiv_2309_13338/Errata.lean) exhibits `p = 2`, `S j = 2 ^ (3 ^ j)` (`h_S = 3`, `α_S = 1 / 2`), and `τ = 1 / 2` (satisfying `3 > 1 / 2 + 1 > 0`): the dimension formula evaluates to `5 / 2 > 1 ≥ dimH (Set.univ : Set ℤ_[2])`.
- **Amended theorems**: `dimH_weightedPadicLiminfApproxSet_eq` and `dimH_eventuallyWeightedPadicLiminfApproxSet_eq` in [`PadicApprox.lean`](Papers/arxiv_2309_13338/PadicApprox.lean) require `∀ i, 1 < τ i` and `∀ i, τ i < h_S`, using `IsWeakMaximalSeparatedSet`.

---

### 6. Complex Gaussian approximation: norm weight, truncated maximality, and exponent range

- **Source location**: Section 2.3 and Theorem 2.6 (lines 503–519).
- **Note**:
  1. Line 503 defines `β(a + bi) = ‖a + bi‖_2 = a^2 + b^2`, equating the Euclidean norm with its square. Under `β(q) = a^2 + b^2`, `P(q)` is not maximal `β(q)⁻¹`-separated (`erratum_complex_squared_norm_not_maximal` at `q = 2`, where `β_sq = 4` and every point of `P(2)` has distance at least `1 / 4` from `1 / 4`).
  2. Even with the Euclidean norm `β(q) = ‖q‖_2`, restricting `P(q) = {p / q : p ∈ ℤ[i], p / q ∈ [-1/2, 1/2]^2}` truncates points outside the fundamental square, causing even weak `‖q‖⁻¹`-maximality to fail near edges/corners (`erratum_complex_euclidean_not_weak_maximal` at `q = 10 + i`, `z = -1 / 2 - i / 10`). Uniform covering instead holds with factor `κ = 2` (`exists_mem_gaussianRatSet_dist_le`).
  3. Because `\mathfrak{W}_{\mathbb{C}}^S(\tau)` (line 511) uses radius `‖q_j‖^{-(τ + 1)}`, its abstract-rational exponent is `τ + 1` rather than `τ` (as written on line 513), requiring `0 < τ` and `τ + 1 < h_S` rather than `1 < τ < h_S`. Under `1 < τ < h_S`, `α_S τ` can exceed `1`, turning `(2 / (τ + 1)) (1 - α_S τ)` negative (`erratum_complex_exponent_formula_negative` at `q_j = 2 ^ (2 ^ j)` and `τ = 3 / 2`, yielding `-2 / 5 < 0`).
- **Amended theorems**: `dimH_complexLiminfApproxSet_eq` and `dimH_eventuallyComplexLiminfApproxSet_eq` in [`ComplexApprox.lean`](Papers/arxiv_2309_13338/ComplexApprox.lean) use `β(q) = ‖(q : ℂ)‖`, the `κ = 2` covering theorem `dimH_liminfApproxSet_eq_of_cover_of_common_center` (with `p₀ = 0`), and hypotheses `0 < τ` and `τ + 1 < h_S`.

---

### 7. Missing-digit rational sets satisfy weak maximality (`≤ b⁻ᵏ`) rather than strict `< b⁻ᵏ`

- **Source location**: Section 2.4 and Theorem 2.7 (lines 553–587; specifically line 574).
- **Note**: Line 574 bounds `|f_{(i_1,...,i_k)}(z) - x| ≤ b⁻ᵏ` and concludes that `P(k)` is maximal `b⁻ᵏ`-separated in `C(b, J)`. Strict maximality requires `< b⁻ᵏ` (line 215), which can fail at boundary points of the cylinder sets.
- **Counterexample**: [`erratum_missingDigits_not_strictly_maximal`](Papers/arxiv_2309_13338/Errata.lean) verifies on the middle-third Cantor set `C(3, {0, 2})` with `z = 0` and `k = 1` that `P(1) = {0, 2 / 3}` satisfies `IsWeakMaximalSeparatedSet (3⁻¹) P(1)` yet fails `IsMaximalSeparatedSet (3⁻¹) P(1)` at `x = 1` (`|1 - 2 / 3| = 1 / 3`).
- **Amended declarations**: [`MissingDigitsApprox.lean`](Papers/arxiv_2309_13338/MissingDigitsApprox.lean) proves `isWeakMaximalSeparatedSet_missingDigitRatSet`, constructs nested seed balls directly via `missingDigit_nested_ball_step`, and applies `dimH_liminfApproxSet_eq_of_isWeakMaximal_of_seed` (requiring `1 ≤ S 0`, and holding for all `2 ≤ #J`, even without `#J < b`).

---

### 8. Missing completeness / compactness hypothesis on the ambient metric factors

- **Source location**: Section 1.1 (line 192), Theorem 1.6 (main dimension theorem, lines 261–270), Theorem 1.9 (eventual-liminf corollary, lines 285–294), and Section 3.3.
- **Note**: Section 1.1 assumes each `(F_i, d_i, μ_i)` is a non-empty, totally bounded metric space with an Ahlfors-regular measure supported on `F_i`, without assuming completeness (or compactness). In an incomplete totally bounded Ahlfors-regular metric space, nested shrinking Cantor intersections `L_∞^S` can fail to capture limit points lying in the metric completion `F̄ \ F`, causing both `Λ_Q^S(τ)` and `\widehat{Λ}_Q^S(τ)` to have Hausdorff dimension `0` while the dimension formula is strictly positive.
- **Counterexample**: [`erratum_missing_completeness_counterexample`](Papers/arxiv_2309_13338/Errata.lean) removes a Lebesgue-null non-rational subset `B = E \ Q_all` from `[0, 1]`, producing a nonempty, totally bounded, open-ball Ahlfors `(1, 2)`-regular subspace `F` with an abstract rational system, `growthRatio = 2`, `cumLogRatio → 1`, `τ = 3 / 2 ∈ (1, 2)`, nonempty `liminfApproxSet` (containing `0`), and dimension formula `1 / 3 > 0`, while `dimH (eventuallyLiminfApproxSet ...) = 0`.
- **Amended declarations**: [`CantorMeasure.lean`](Papers/arxiv_2309_13338/CantorMeasure.lean), [`LowerBound.lean`](Papers/arxiv_2309_13338/LowerBound.lean), and [`MainTheorems.lean`](Papers/arxiv_2309_13338/MainTheorems.lean) assume `[∀ i, CompleteSpace (F i)]`, which holds in every application (`[0, 1]`, `ℤ_[p]`, `[-1 / 2, 1 / 2]^2`, and `C(b, J)`).

## Source & Attribution

- **Title**: *Liminf approximation sets for abstract rationals*
- **Author(s)**: Mumtaz Hussain, Benjamin Ward
- **Copyright**: Copyright © 2023 Mumtaz Hussain, Benjamin Ward (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.13338 (`arXiv:2309.13338v1`); DOI: https://doi.org/10.1007/s00209-025-03841-4; Mathematische Zeitschrift
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all formalizable compiled definitions, lemmas, propositions, theorems, and remarks of `liminf_approximation.tex` (up to `\end{document}` at line 1151, excluding the `%`-commented draft blocks on lines 452–486 and 599–668). All declarations live in `namespace Papers.arxiv_2309_13338` and are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`, zero custom axioms, and zero external megatheorems.

Eight mathematical statement discrepancies in the compiled source are documented with compiling counterexamples in `## Formalization Notes` and [`Errata.lean`](Papers/arxiv_2309_13338/Errata.lean), and repaired in the main and application theorems:

1. **Cumulative log-ratio exponent**: `α_S` uses `Filter.limsup` rather than `Filter.liminf` of `(∑_{i < j} log β(q_i)) / log β(q_j)`.
2. **Initial-layer conditions (`Λ_Q^S`)**: the eventually-liminf dimension theorem (`\widehat{Λ}_Q^S`) holds unconditionally on initial layers, while non-eventual `Λ_Q^S` is proved under explicit initial/nesting hypotheses (frequent seed rectangle, common rational center, or step-wise nesting) and `1 < β(S 0)`.
3. **Ahlfors regularity scale horizon**: the volume-counting bounds include explicit upper scale-horizon hypotheses `r < r₀` (`3 / 2 * r < r₀` / `r / 2 < r₀`) and handle the boundary separation regime cleanly.
4. **Eventually-liminf real theorem**: the `liminf` growth-rate real theorem holds for `\widehat{W}_n^S(τ)` rather than non-eventual `W_n^S(τ)`.
5. **`p`-adic weighted exponents**: requires `1 < τ_i < h_S` (rather than `0 < τ_i + 1 < h_S`) and weak maximality `dist p x ≤ p⁻ᵏ`.
6. **Complex Gaussian approximation**: uses the Euclidean norm `β(q) = ‖q‖` (rather than squared norm `a² + b²`), uniform covering with factor `κ = 2` on the truncated fundamental square, and exponent range `0 < τ` with `τ + 1 < h_S`.
7. **Missing-digit sets**: `P(k) = {f_w(z) : w ∈ J^k}` is weakly maximal (`dist p x ≤ b⁻ᵏ`) rather than strictly maximal (`< b⁻ᵏ`), and the dimension theorem holds for all `2 ≤ #J` (without requiring `#J < b`) and `1 ≤ S 0`.
8. **Completeness**: lower bounds require `[∀ i, CompleteSpace (F i)]` alongside total boundedness and open-ball Ahlfors regularity.

Theorem 1.1 (Rynne 1998) and Remark 1.4 summarize prior results from the literature and are not re-proved here.

## Section-to-Module Mapping

| Compiled TeX section / items | Lean module | Main formalized declarations |
|:--- |:--- |:--- |
| §1.1–1.2, §3.1 (Lemmas 3.2 and 3.3), §3.5 | [`Defs.lean`](Papers/arxiv_2309_13338/Defs.lean) | `IsMaximalSeparatedSet`, `IsWeakMaximalSeparatedSet`, `IsAbstractRationalSystem`, `IsWeakAbstractRationalSystem` (on `Metric.IsSeparatedBy`), `liminfApproxSet`, `eventuallyLiminfApproxSet`, `growthRatio`, `cumLogRatio`, `liminfDimFormula`, Ahlfors counting bounds |
| §3.2 (Upper bound of Theorem 1.6) | [`UpperBound.lean`](Papers/arxiv_2309_13338/UpperBound.lean) | `dimH_liminfApproxSet_shift_le`, `dimH_liminfApproxSet_le`, `dimH_eventuallyLiminfApproxSet_le` |
| §3.3 (Cantor tree `L_∞^S`, measure `ν`, Hölder bound) | [`CantorMeasure.lean`](Papers/arxiv_2309_13338/CantorMeasure.lean) | `exists_tail_lower_params`, `dimH_rect_inter_liminfApproxSet_ge_of_tail` |
| §3.3–3.4 (Lower bound of Theorems 1.6 & 1.9) | [`LowerBound.lean`](Papers/arxiv_2309_13338/LowerBound.lean) | `dimH_eventuallyLiminfApproxSet_ge_of_cover`, `dimH_liminfApproxSet_ge_of_cover_of_seed`, `forall_seed_of_nested_step` |
| §1.3 (Theorems 1.6 & 1.9) | [`MainTheorems.lean`](Papers/arxiv_2309_13338/MainTheorems.lean) | `dimH_eventuallyLiminfApproxSet_eq*`, `dimH_liminfApproxSet_eq_of_seed`, `*_of_common_center`, `*_of_forall_nested` |
| §1 (Theorem 1.2, Remark 1.3), §2.1 (Theorems 2.1, 2.3, Remark 2.2) | [`RealApprox.lean`](Papers/arxiv_2309_13338/RealApprox.lean) | `isOpenBallAhlforsRegularWith_unitInterval`, `shiftedUnitIntervalRatGrid`, `realLiminfApproxSet`, `eventuallyRealLiminfApproxSet`, `dimH_realLiminfApproxSet_eq`, `dimH_eventuallyRealLiminfApproxSet_eq`, `dimH_eventuallyRealLiminfApproxSet_homogeneous_tendsto`, `dimH_iUnion_doubleExp_eventuallyRealLiminfApproxSet` |
| §2.2 (Theorems 2.4 & 2.5) | [`PadicApprox.lean`](Papers/arxiv_2309_13338/PadicApprox.lean) | `padicHaarMeasure`, `padicRatSet`, `weightedPadicLiminfApproxSet`, `padicLiminfApproxSet`, `dimH_weightedPadicLiminfApproxSet_eq`, `dimH_padicLiminfApproxSet_eq` |
| §2.3 (Theorem 2.6) | [`ComplexApprox.lean`](Papers/arxiv_2309_13338/ComplexApprox.lean) | `complexUnitSquare`, `complexSquareMeasure`, `gaussianRatSet`, `complexLiminfApproxSet`, `eventuallyComplexLiminfApproxSet`, `dimH_complexLiminfApproxSet_eq`, `dimH_eventuallyComplexLiminfApproxSet_eq` |
| §2.4 (Theorem 2.7) | [`MissingDigitsApprox.lean`](Papers/arxiv_2309_13338/MissingDigitsApprox.lean) | `missingDigitIFS`, `satisfiesOSC_missingDigitIFS`, `missingDigitSet`, `missingDigitMeasure`, `missingDigitRatSet`, `dimH_missingDigitLiminfApproxSet_eq`, `dimH_image_missingDigitLiminfApproxSet_eq` |
| Counterexamples for formalization notes | [`Errata.lean`](Papers/arxiv_2309_13338/Errata.lean) | `erratum_*` counterexamples (see `## Formalization Notes`) |
| Root re-export umbrella | [`Papers/arxiv_2309_13338/`](Papers/arxiv_2309_13338/) | Re-exports all 10 submodules above |

## Reused Carriers and Upstream Foundations

- **Separated nets, metric & Ahlfors regularity**: `Metric.IsSeparatedBy`, `Metric.exists_maximal_isSeparatedBy`, and `Metric.exists_superset_maximal_isSeparatedBy` (`PaperLib.Topology.MetricSpace.SeparatedSet`), `IsOpenBallAhlforsRegularWith` (`PaperLib.MeasureTheory.Geometric.VitaliPacking`), Hausdorff dimension and Frostman mass distribution (`PaperLib.MeasureTheory.Geometric.PointwiseFrostman`, `PaperLib.Dynamics.IntervalMap.AffineCantorSet`).
- **Real & complex Diophantine approximation**: `unitInterval` and `(volume : Measure unitInterval)` (`Mathlib.MeasureTheory.Constructions.UnitInterval`), `Real.distToInt` (`PaperLib.Analysis.Convex.TakagiFunction`), Hurwitz fundamental square and Gaussian-integer rounding `HurwitzContFract` (`PaperLib.Algebra.ContinuedFractions.Hurwitz.Basic`), `GaussianInt`, and `Measure.volume` on `ℝ` and `ℂ`.
- **$p$-adic integers & Haar measure**: `ℤ_[p]`, `ℚ_[p]`, `Measure.addHaarMeasure` (`Mathlib.NumberTheory.Padics.*`, `Mathlib.MeasureTheory.Measure.Haar.Basic`).
- **Missing-digit iterated function systems**: `Dynamics.affineSimIFS`, `Dynamics.SatisfiesOSC`, `Dynamics.naturalSelfSimilarMeasure`, and upper/lower Ahlfors bounds (`PaperLib.Dynamics.IteratedFunctionSystem.OpenSetCondition.StoppingWords`).
