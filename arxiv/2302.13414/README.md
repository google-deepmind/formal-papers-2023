# Newton-Type Algorithms for Inverse Optimization II: Weighted Span Objective

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`, `module` system) of the combinatorial Newton-type algorithm, min-max characterization, and complexity/correctness theory for minimum-cost inverse optimization under the weighted span objective.

## Formalization Notes

The notes below record nine mathematical discrepancies observed in the compiled source `main_part_2.tex` of Kristóf Bérczi, Lydia Mirabel Mendoza-Cadena, and Kitti Varga, *Newton-type algorithms for inverse optimization II: weighted span objective* (`arXiv:2302.13414`, submitted 2023-02-26).

Every discrepancy below is witnessed by a compiling theorem in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_13414/ErrataCounterexamples.lean) constructed on genuine ground-set carriers satisfying all standing assumptions of the paper (`F*` and `S \ F*` nonempty, `w > 0`, integer reciprocal weights `1/w(s) ∈ ℕ+`, `F* ∈ ℱ`, and `ℓ ≤ u`), paired with the amended theorem used in the formalization.

---

### 1. Section 3.1: Coordinate Bound Overwriting and Omitted Outer Intervals (, lines 335–364)

- **Source statement**: Lines 335–342 overwrite `w(s) · ℓ(s)` with `max_{t ∈ S} w(t) · ℓ(t)` for `s ∈ F*` and `w(s) · u(s)` with `min_{t ∈ S} w(t) · u(t)` for `s ∈ S \ F*`. Lines 346–363 define `I_Δ` and `I_{δ+Δ}` without the outer half-lines `(-∞, min_{S \ F*} wℓ]` and `[max_{F*} wu, +∞)`, and line 362 writes `ℓ(s_{i-1})` in place of `u(s_{i-1})` (while line 358 has index typo `s_{|F*|1}`).
- **Note**: On `Fin 2` with `F* = {0}`, `ℱ = {{0}, ∅}`, `w ≡ 1`, `ℓ = ![-10, 0]`, `u = ![-1, 10]`, `c = ![-2, 0]`:
  1. overwriting `w(0)ℓ(0)` by `max_s w(s)ℓ(s) = 0 > -1 = w(0)u(0)` or `w(1)u(1)` by `min_s w(s)u(s) = -1 < 0 = w(1)ℓ(1)` violates `ℓ ≤ u`;
  2. every optimal deviation vector `p` satisfies `min_s w(s)p(s) ∉ [0, 10]` and `max_s w(s)p(s) ∉ [-10, -1]`.
- **Lean witness**: `Papers.arxiv_2302_13414.erratum_sec31_guess_counterexample` (`ErrataCounterexamples.lean`).
- **Amended formalization**: `outerIntervals`, `innerIntervals`, `subproblemPairs`, `subS₀`, `subBounds`, `subCost`, `liftDev`, and `exists_subproblemPair_of_optimal` (`BoundsReduction.lean`), leaving `ℓ, u` unmutated, including the outer half-line intervals, using `wu` endpoints in `innerIntervals`, and shifting clamped coordinates via `subCost` and `liftDev`.

---

### 2. Section 3.2: Double Weight Scaling in `(SPEC-LU)` (`main_part_2.tex`, lines 396–398)

- **Source statement**: In the `(SPEC-LU)` box, lines 384–392 set `ℓ(s) = ℓ^in/w(s)` (or `ℓ^out/w(s)`) and `u(s) = u^in/w(s)` (or `u^out/w(s)`), while lines 396–398 state:
  - `(max_{s ∈ S \ F*} w(s)) · ℓ^out ≤ (min_{s ∈ F*} w(s)) · ℓ^in`, and
  - `(max_{s ∈ S \ F*} w(s)) · u^out ≤ (min_{s ∈ F*} w(s)) · u^in`.
- **Note**: Because `ℓ(s)` and `u(s)` already divide the parameters by `w(s)`, multiplying `ℓ^out, ℓ^in, u^out, u^in` by `w(s)` again permits `ℓ^out > ℓ^in` or `u^out > u^in`. On `Fin 2` with `F* = {0}`, `ℱ = {{0}, {1}}`, `w = ![1, 1/4]`, `ℓ^in = u^in = 1`, `ℓ^out = 2`, `u^out = 3`, and `c = ![2, 12]`, the printed inequalities (`IsPaperSpecLU`) hold and the problem is feasible (`p = ![1, 8]`), yet `u^out ≤ u^in` fails, initialization `(d₀, D₀) = (0, 3)` violates `d₀ + D₀ ≤ u^in`, and no `(δ, Δ)` satisfies `0 ≤ δ`, `ℓ^out ≤ Δ ≤ u^out`, and `ℓ^in ≤ δ + Δ ≤ u^in`.
- **Lean witness**: `Papers.arxiv_2302_13414.erratum_paper_specLU_counterexample` (`ErrataCounterexamples.lean`).
- **Amended formalization**: `IsSpecLU` (`Feasibility.lean`), enforcing the unweighted parameter inequalities `b.lout ≤ b.lin` and `b.uout ≤ b.uin` (`IsSpecInterval`).

---

### 3. Section 3.3: Lemma `\ref{lem:inv_min_cost_span_n&s_cond_for_infeas}`(d) Witness (`main_part_2.tex`, lines 448–458)

- **Source statement**: For `u^in = +∞` and `ℓ^out = -∞`, part (d) asserts that the `(SPEC-LU)` problem is feasible if and only if `p_{[m'_4 - m'_3, m'_3 | ℓ, u | w]}` is a feasible deviation vector.
- **Note**: When `m'_3 > 0` or `m'_4 < 0`, using `m'_4 - m'_3` and `m'_3` directly can yield `m'_4 - m'_3 < 0` or shift coordinates in the reversed direction. On `Bool` with `F* = {true}`, `ℱ = {{true}, {false}}`, `w ≡ 1`, `c(true) = 0`, `c(false) = 10`, and unconstrained bounds, `p = 0` is feasible, `m'_3 = 10`, and `m'_4 = -10`, yet `canonDev ... (m'_4 - m'_3) m'_3` maps `true ↦ -10` and `false ↦ 10`, making `{false}` strictly cheaper than `F*`.
- **Lean witness**: `Papers.arxiv_2302_13414.erratum_ns_cond_d_counterexample` (`ErrataCounterexamples.lean`).
- **Amended formalization**: `lem_inv_min_cost_span_ns_cond_d` and `lem_inv_min_cost_span_ns_cond_for_infeas` (`Feasibility.lean`) take `canonDev ... (max 0 m4' - min 0 m3') (min 0 m3')`.

---

### 4. Section 3.4: Algorithm 1 Case 1 Guard `F_i \ S₀ ≠ F* \ S₀` (, lines 612–625 vs line 574)

- **Source statement**: Algorithm 1 enters Case 1 whenever `μ(F_i) = μ(F*)` (with `c_i(F*) > c_i(F_i)`) and immediately evaluates `f₁(c_i, F_i) = (c_i(F*) - c_i(F_i)) / μ(F* \ F_i)`.
- **Note**: When `S₀ ≠ ∅`, it is possible to have `c_i(F*) > c_i(F_i)` and `μ(F_i) = μ(F*)` while `F_i \ S₀ = F* \ S₀` (so `μ(F* \ F_i) = 0`). On `Fin 2` with `F* = {0}`, `S₀ = {0}`, `ℱ = {{0}, ∅}`, `w ≡ 1`, `c = ![1, 0]`, and `b = ⟨{0}, 0, ⊥, ⊤, 0⟩`, `F₀ = ∅` gives `c₀(F₀) = 0 < 1 = c₀(F*)`, `μ(F₀) = μ(F*) = 0`, `F₀ \ S₀ = ∅ = F* \ S₀`, and the instance is infeasible because `p(0) = 0`.
- **Lean witness**: `Papers.arxiv_2302_13414.erratum_case1_eq_infeasible_counterexample` (`ErrataCounterexamples.lean`).
- **Amended formalization**: `AlgoCase.c1_eq_infeasible` in `stepCase1` (`AlgorithmDefs.lean`) and `algoStep` (`AlgorithmSpecs.lean`) checks `st.F \ b.S₀ = FStar \ b.S₀` and returns `.infeasible .c1_eq_infeasible`, proved sound in `Infeasibility.lean`.

---

### 5. Appendix A.2: Claim 18 Equality Conclusion (, lines 1848–1857)

- **Source statement**: Parts (a) and (b) of Claim 18 state that for `i₁ < i₂`, if `X_{i₁+1}, X_{i₂+1} ≠ *` and `μ(X_{i₁+1}) = μ(X_{i₂+1})` (resp. `Z`), then `μ(X_{i₁+1} ∩ F*) ≤ μ(X_{i₂+1} ∩ F*)`, "where equality implies `c(F_{i₁}) = c(F_{i₂})`".
- **Note**: The proof (lines 1915–1925) establishes `c(X_{i₁+1}) = c(X_{i₂+1})` (resp. `c(Z_{i₁+1}) = c(Z_{i₂+1})`). Because `X_{i+1}` can retain an earlier cached set `X_i` rather than resetting to `F_i`, `c(F_{i₁}) = c(F_{i₂})` need not hold in general. On `Fin 3` with `F* = {0, 1}`, `ℱ = {{0, 1}, {2}, {0, 1, 2}}`, `w ≡ 1`, `c = ![2, 2, 0]`, and unconstrained bounds, iterations `0` and `1` yield `st1.X = st2.X = some {2}` with `c(F₀) = c({2}) = 0 ≠ 4 = c({0, 1, 2}) = c(F₁)`.
- **Lean witness**: `Papers.arxiv_2302_13414.erratum_claim18_equality_counterexample` (`ErrataCounterexamples.lean`).
- **Amended formalization**: `claim_inv_min_cost_span_notsamesize` (`AlgorithmClaims.lean`) states the proved equality `setCost c X₁ = setCost c X₂` (and `setCost c Z₁ = setCost c Z₂`).

---

### 6. Appendix A.2: Claim 19 Missing Parameter-Interval Hypotheses (, lines 1930–1941)

- **Source statement**: Claim 19 states that for `F', F''' ∈ ℱ` with `μ(F') < μ(F*) < μ(F''')` and any `δ, Δ ∈ ℝ` with `δ ≥ f₇(c, F', F''')`, the modified cost `c' = c - p_{[δ, Δ | ℓ, u | w]}` satisfies neither `c'(F') < c'(F*) = c'(F''')` nor `c'(F') = c'(F*) > c'(F''')`, without assuming `ℓ^in ≤ δ + Δ ≤ u^in` and `ℓ^out ≤ Δ ≤ u^out`.
- **Note**: Lines 1950–1959 of the proof expand `c'(F*) - c'(F)` as `c(F*) - c(F) - δ · μ(F* \ F) - Δ · (μ(F*) - μ(F))`, which implicitly assumes `ℓ^in ≤ δ + Δ ≤ u^in` and `ℓ^out ≤ Δ ≤ u^out` (conditions that hold along Algorithm 1 by Lemma 9). Without these interval hypotheses, coordinatewise clamping in `p_{[δ, Δ | ℓ, u | w]}` can invalidate the conclusion: on `Fin 2` with `F* = {0}`, `F' = ∅`, `F''' = {0, 1}`, `ℱ = {F', F*, F'''}`, `w ≡ 1`, `c = ![1, 0]`, and `b = ⟨∅, 0, 0, 10, 10⟩`, the instance is feasible (`p = ![1, 0]`), `μ(F') = 0 < 1 = μ(F*) < 2 = μ(F''')`, and `f₇(c, F', F''') = 1 ≤ 2 = δ`, yet for `Δ = -10 < 0 = ℓ^out` clamping yields `c' = c`, so `c'(F') = 0 < 1 = c'(F*) = c'(F''')`.
- **Lean witness**: `Papers.arxiv_2302_13414.erratum_claim19_clamping_counterexample` (`ErrataCounterexamples.lean`).
- **Amended formalization**: `claim_inv_min_cost_span_pairs_corrected_once` (`AlgorithmClaims.lean`) includes `(hin : inBound b.lin b.uin (δ + Δ))` and `(hout : inBound b.lout b.uout Δ)`, paired with the unconstrained version `claim_inv_min_cost_span_pairs_corrected_once_unconstrained`.

---

### 7. Section 3.4 & Appendix A.5: Lemma 7 Non-Optimality Side Condition at Step `i + 1` (, lines 824–830, 2029–2046)

- **Source statement**: Lemma 7 states that if `μ(F_i), μ(F_{i+1}) < μ(F*)` and `Z_i = Z_{i+1} = *` (or `> μ(F*)` and `X_i = X_{i+1} = *`), then `μ(F_i) ≠ μ(F_{i+1})` or `μ(F_i ∩ F*) < μ(F_{i+1} ∩ F*)`.
- **Note**: If `F*` becomes minimum-cost at step `i + 1` (`c_{i+1}(F_{i+1}) = c_{i+1}(F*)`), an oracle breaking ties in favor of `F_i` can produce `F_{i+1} = F_i`. On `Fin 3` with `F* = {0, 1}`, `ℱ = {{0, 1}, ∅}`, `w ≡ 1`, `c = ![1, 1, 0]`, unconstrained bounds, and an oracle choosing `∅` on ties, step 0 is Case `2.1.1` giving `st0.Z = st1.Z = none` and `F₀ = F₁ = ∅`.
- **Lean witness**: `Papers.arxiv_2302_13414.erratum_lemma7_tiebreak_counterexample` (`ErrataCounterexamples.lean`).
- **Amended formalization**: `lemma_step3` (`AlgorithmClaims.lean`) explicitly includes `setCost (curCost b FStar c w st1.d st1.D) st1.F < setCost (curCost b FStar c w st1.d st1.D) FStar`, which holds at every continuing iteration in `RuntimeBound.lean`.

---

### 8. Appendix A.6: Proof Premise in Lemma 8 (, lines 2052–2056)

- **Source statement**: In the proof of Lemma 8 (line 2053), Corollary 2 (`cor:inv_min_cost_span_opt_dev_vector`) is invoked to produce optimal `δ', Δ'` satisfying `δ' + Δ' ≥ ℓ^in` and `Δ' ≤ u^out`.
- **Note**: Corollary 2 gives `δ' + Δ' ≥ max_{s ∈ S} w(s)ℓ(s)` and `Δ' ≤ min_{s ∈ S} w(s)u(s)`. When `(S \ F*) \ S₀ = ∅`, `u^out` does not constrain `u(s)` on any coordinate `s ∈ S` (similarly for `ℓ^in` when `F* \ S₀ = ∅`), so Corollary 2 can return `(δ', Δ')` with `Δ' > u^out`. On `Fin 2` with `F* = {0}`, `S₀ = {1}`, `ℱ = {{0}, {0, 1}}`, `w ≡ 1`, `c = ![0, 0]`, and `b = ⟨{1}, ⊥, ⊥, ⊤, -5⟩`, `(δ', Δ') = (0, 0)` satisfies all conclusions of Corollary 2 yet `Δ' = 0 > -5 = u^out`.
- **Lean witness**: `Papers.arxiv_2302_13414.erratum_lemma8_proof_counterexample` (`ErrataCounterexamples.lean`).
- **Amended proof**: The statement of Lemma 8 itself (`lines 834–836`) remains valid unconditionally: `lemma_inv_min_cost_span_opt_dev_vector_v2` (`Feasibility.lean`) directly clamps `Δ := clampBound b.lout b.uout Δ'` and `x := clampBound b.lin b.uin (δ' + Δ')` without assuming `Δ' ≤ u^out` or `ℓ^in ≤ δ' + Δ'`.

---

### 9. Section 3.4: Theorem 10 Weighted Span Optimality When `S₀ ≠ ∅` (, lines 846–848, 1046)

- **Source statement**: Theorem 10 states that Algorithm 1 returns an optimal deviation vector for every `(SPEC-LU)` instance, and line 1046 asserts `span_w(p_{[d_{q+1}, D_{q+1} | ℓ, u | w]}) = d_{q+1} = 0` when all steps are in Cases `2.1.1` and `4.1.1`.
- **Note**: Whenever `S₀ ≠ ∅`, `(SPEC-LU)` fixes `p(s) = 0` on `S₀`, so `weightedSpan w (canonDev ... d D)` equals `max(d + D, 0) - min(D, 0)` (assuming both `F* \ S₀` and `(S \ F*) \ S₀` are nonempty) rather than `d`. Because Algorithm 1 minimizes the shift parameter `d` (which may fail to minimize `max(d + D, 0) - min(D, 0)` unless `u^out ≤ 0 ≤ ℓ^in`):
  1. on `Fin 3` with `F* = {0, 1}`, `S₀ = {0}`, `ℱ = {{0, 1}, {2}}`, `w ≡ 1`, `c = ![0, 2, 1]`, `b = ⟨{0}, 2, 1, 10, 10⟩`, `algoTrace` exits at `.optimal 1 9` (`weightedSpan = 10`), whereas `canonDev ... 1 1` is feasible with `weightedSpan = 2`;
  2. on `Fin 3` with `F* = {0, 1}`, `S₀ = {0}`, `ℱ = {{0, 1}, {0}}`, `w ≡ 1`, `c = ![0, 1, 0]`, `b = ⟨{0}, 0, -10, ⊤, ⊤⟩`, `algoTrace` takes one Case `2.1.1` step to `.optimal 0 1` (`d₁ = 0`), where `weightedSpan w (canonDev ... 0 1) = 1 ≠ 0`.
- **Lean witness**: `Papers.arxiv_2302_13414.erratum_thm10_S0_nonempty_counterexample` (`ErrataCounterexamples.lean`).
- **Amended formalization**: `algoTrace_optimal_param` and `algoTrace_feasible_iff` (`Correctness.lean`) hold for every `IsSpecInterval b`, while `algoTrace_optimal_isOptimalDeviation` and `algoTrace_iff` assume `b.S₀ = ∅ ∨ (b.uout ≤ 0 ∧ 0 ≤ b.lin)`. The top-level general solver `solveWeightedSpan_spec` (`MainAlgorithm.lean`, Corollary 11) holds without restriction on `ℓ ≤ u` because `exists_subproblem_optimal_of_feasible` bounds `weightedSpan` of the reconstructed `liftDev` vector via `algoTrace_optimal_param`.

## Source & Attribution

- **Title**: *Newton-type algorithms for inverse optimization II: weighted span objective*
- **Author(s)**: Kristóf Bérczi, Lydia Mirabel Mendoza-Cadena, Kitti Varga
- **Copyright**: Copyright © 2023 Kristóf Bérczi, Lydia Mirabel Mendoza-Cadena, Kitti Varga (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.13414 (`arXiv:2302.13414v2`, submitted 2023-02-26); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Canonical carriers**: Ground sets and families are formalized on `Finset S` and `Set (Finset S)`, cost and deviation vectors on `S → ℝ` (and `J → S → ℝ` for multi-cost instances), and extended-real bounds on `WithBot ℝ` and `WithTop ℝ`.
- **Coverage**: Formalizes all mathematical definitions, structural lemmas, feasibility characterizations, update functions, the 28-branch Algorithm 1 transition system, polynomial-time oracle-call bounds, Theorem 10, Corollary 11, and the multi-cost min-max Theorem 12 + Figure 1 counterexample from `main_part_2.tex` (Sections 1–4 and Appendices A and C).
  - Section 5 (`sec:conclusions`) summarizes conclusions and open problems without numbered mathematical statements.
  - Appendix B (`sec:appendixb`, , lines 2393–3580) consists of TikZ toy illustrations of Algorithm 1 branches; concrete non-vacuity and trace witnesses on non-unit reciprocal weights (`w = ![1, 1/2, 1/3]`) and branch counterexamples are machine-checked in `MainAlgorithm.lean` and `ErrataCounterexamples.lean`.
  - Nine compiled-source statement/proof discrepancies are formally witnessed on genuine carriers and repaired in the library; see `## Formalization Notes`.

## Module Map

| Module | Contents & Main Declarations | Source Reference (`main_part_2.tex`) |
|:--- |:--- |:--- |
| [`Papers/arxiv_2302_13414/`](Papers/arxiv_2302_13414/) | Public barrel re-exporting all 15 modules | Entire paper |
| [`Defs.lean`](Papers/arxiv_2302_13414/Defs.lean) | Extended-real bounds (`WithBot ℝ`/`WithTop ℝ`), `setCost`, `invWeightSum`, `weightedSpan`, `IsFeasibleDeviation`, `IsOptimalDeviation`, `canonDev`, `IsMinOracle` | Section 1 (`sec:intro`), Section 2 (`sec:specdev`) |
| [`OptimalDeviation.lean`](Papers/arxiv_2302_13414/OptimalDeviation.lean) | Canonical two-parameter deviation vectors (`lem_inv_min_cost_span_deltas`, `cor_inv_min_cost_span_opt_dev_vector`, single- & multi-cost attainment) | Section 2 (Lemma 1, Corollary 2) |
| [`Feasibility.lean`](Papers/arxiv_2302_13414/Feasibility.lean) | `(SPEC-LU)` bounds (`SpecLUBounds`, `IsSpecLU`, `IsPaperSpecLU`), `mu`, feasibility characterization (`lem_inv_min_cost_span_ns_cond_for_infeas`), `lemma_inv_min_cost_span_opt_dev_vector_v2` | Sections 3.2–3.3 (Lemma 3), Section 3.4 & Appendix A.6 (Lemma 8) |
| [`BoundsReduction.lean`](Papers/arxiv_2302_13414/BoundsReduction.lean) | Interval partitioning (`outerIntervals`, `innerIntervals`, `subproblemPairs`), coordinate shift (`subS₀`, `subBounds`, `subCost`), unshifted reconstruction (`liftDev`) | Sections 3.1–3.2 (`sec:guess`, `sec:bounds`) |
| [`MinMax.lean`](Papers/arxiv_2302_13414/MinMax.lean) | Unconstrained multi-cost min-max formula (`omega1Set`, `omega2Set`, `minSpanFormula`, `thm_inv_min_cost_span_minmax`) and Figure 1 two-cost witness (`fig_multiple_counterexample`) | Section 4 (Theorem 12, Figure 1) |
| [`UpdateFunctions.lean`](Papers/arxiv_2302_13414/UpdateFunctions.lean) | Modified cost `curCost`, update functions `f1`–`f12`, denominator positivity, Claim 13 (`claim_inv_min_cost_span_reformulating_Delta_iplusone`) | Section 3.4 (lines 525–589), Appendix A.2 |
| [`AlgorithmDefs.lean`](Papers/arxiv_2302_13414/AlgorithmDefs.lean) | `AlgoCase` (28 leaves), `AlgoState`, `StepOutcome`, `AlgoRunState`, initialization `initDelta`/`initDeltaShift`, `stepCase1`–`stepCase5` specs | Section 3.4 (`algo:inv_min_cost_span`, lines 590–804) |
| [`AlgorithmSpecs.lean`](Papers/arxiv_2302_13414/AlgorithmSpecs.lean) | `algoInit`, `algoStep`, `algoTrace`, `algoOracleCalls`, exhaustive step outcome characterizations | Section 3.4 (`algo:inv_min_cost_span`) |
| [`Algorithm.lean`](Papers/arxiv_2302_13414/Algorithm.lean) | `AlgoStateInv`, `algoTrace_invariant`, `algoTrace_mono_d`, Lemma 4 (`lemma_inv_min_cost_span_correction`), Claims 14–16, Lemma 9 (`lemma_inv_min_cost_span_deltas_stay_in_the_intervals`) | Section 3.4, Appendices A.1, A.2, A.7 |
| [`Infeasibility.lean`](Papers/arxiv_2302_13414/Infeasibility.lean) | Exact infeasibility soundness across all 10 infeasible exit cases (`not_isFeasibleProblem_of_algoTrace_infeasible`) | Section 3.4 (`thm:inv_min_cost_span_correctness_of_algo`, infeasibility) |
| [`AlgorithmClaims.lean`](Papers/arxiv_2302_13414/AlgorithmClaims.lean) | Claims 17–19 and progress Lemmas 5–7 (`lemma_step1`, `lemma_step2`, `lemma_step3`) | Section 3.4, Appendices A.2, A.3–A.5 |
| [`RuntimeBound.lean`](Papers/arxiv_2302_13414/RuntimeBound.lean) | Explicit `algoIterBound` (`8 * (‖w‖₋₁ + 1)^6 + 1`) and polynomial-time termination (`algoTrace_terminates`) | Section 3.4 (`thm:inv_min_cost_span_correctness_of_algo`, complexity) |
| [`Correctness.lean`](Papers/arxiv_2302_13414/Correctness.lean) | Parameter optimality (`algoTrace_optimal_param`), feasibility equivalence (`algoTrace_feasible_iff`), Theorem 10 (`algoTrace_iff`) | Section 3.4 (`thm:inv_min_cost_span_correctness_of_algo`) |
| [`MainAlgorithm.lean`](Papers/arxiv_2302_13414/MainAlgorithm.lean) | General `solveWeightedSpan` solver (`solveWeightedSpan_spec`, Corollary 11) and concrete `w = ![1, 1/2, 1/3]` non-vacuity witnesses | Sections 3.1–3.2 & 3.4 (Corollary 11, lines 1244–1246) |
| [`ErrataCounterexamples.lean`](Papers/arxiv_2302_13414/ErrataCounterexamples.lean) | Nine compiling counterexamples witnessing compiled-source discrepancies under all standing assumptions | Sections 3.1–3.4, Appendices A.2, A.5, A.6 (see `## Formalization Notes`) |

## Source Section Mapping

1. **Section 1 (, lines 169–211)** → `Defs.lean`: single- and multi-cost minimum-cost inverse optimization formulations (`IsOptimalMember`, `IsFeasibleDeviation`, `IsMultiFeasibleDeviation`, `IsOptimalDeviation`, `IsMultiOptimalDeviation`, `weightedSpan`, `IsMinOracle`).
2. **Section 2 (, lines 225–306)** → `Defs.lean`, `OptimalDeviation.lean`: canonical deviation vector `canonDev`, Lemma 1 (`lem_inv_min_cost_span_deltas` and multi-cost generalization), and Corollary 2 (`cor_inv_min_cost_span_opt_dev_vector`).
3. **Sections 3.1–3.2 (, , lines 331–405)** → `Feasibility.lean`, `BoundsReduction.lean`: `(SPEC-LU)` normal form (`SpecLUBounds`, `IsSpecLU`, `mu`), interval partitioning (`subproblemPairs`), fixed-coordinate shift (`subS₀`, `subCost`), and unshifted deviation recovery (`liftDev`).
4. **Section 3.3 (, lines 412–514)** → `Feasibility.lean`: Lemma 3 (`lem_inv_min_cost_span_ns_cond_for_infeas`, parts `a`–`d`).
5. **Section 3.4 (, lines 515–1247)** → `UpdateFunctions.lean`, `AlgorithmDefs.lean`, `AlgorithmSpecs.lean`, `Algorithm.lean`, `Infeasibility.lean`, `AlgorithmClaims.lean`, `RuntimeBound.lean`, `Correctness.lean`, `MainAlgorithm.lean`: Algorithm 1, update functions `f1`–`f12`, Lemmas 4–9, Theorem 10 (`algoTrace_iff`), and Corollary 11 (`solveWeightedSpan_spec`).
6. **Section 4 (, lines 1249–1386)** → `MinMax.lean`: Theorem 12 (`thm_inv_min_cost_span_minmax`, `thm_inv_min_cost_span_minmax_fin`) and Figure 1 (`fig_multiple_counterexample`).
7. **Appendices A & C (, , lines 1416–2389, 3585–3681)** → `UpdateFunctions.lean`, `Algorithm.lean`, `AlgorithmClaims.lean`, `AlgorithmDefs.lean`, `AlgorithmSpecs.lean`, `Feasibility.lean`: deferred proofs of Claims 13–19 and Lemmas 4–9, plus the complete 28-leaf branch table (`AlgoCase`, `algoStep_cont_spec`, `algoStep_infeasible_spec`).
