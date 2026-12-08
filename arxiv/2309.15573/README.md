# The Maximum Cover with Rotating Field of View (`arXiv:2309.15573v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Igor Potapov, Jason Ralph, and Theofilos Triommatis, *The Maximum Cover with Rotating Field of View* (`arXiv:2309.15573v1`), built entirely on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers and proved strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no custom axioms, no megatheorem axioms, and no conjecture axioms.

**Scope note**: All sound definitions, structural lemmas, analytical formulas, and global maximum existence results from `arXiv:2309.15573v1` are proved in full, together with amended versions of the sector-area formulas, vertex partitioning, LMR breakpoint partitioning, per-section edge selection, and global cell reduction. Several literal statements and algorithmic claims in the source preprint do not hold as stated (detailed in `## Formalization Notes`): each is shown not to hold as stated via counterexample theorem under standard Lean axioms, and strictly dependent runtime/approximation guarantees are omitted without conditional wrappers.

## Formalization Notes

All notes below concern `archive.tex` (`arXiv:2309.15573v1`, *The Maximum Cover with Rotating Field of View* by Igor Potapov, Jason Ralph, and Theofilos Triommatis). Every counterexample and disproof below is proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) on canonical geometric carriers satisfying all standing hypotheses of the source preprint (jointly verified in `Papers.arxiv_2309_15573.standing_hypotheses_nonvacuous`).

Standard formalization conventions—making tacit domain assumptions explicit (`0 < φ < π`, strictly positively convex polygons with `n ≥ 3`, `C ∉ poly.hull ℝ`, `cos ≠ 0` on non-vertical lines) and noting Lebesgue null boundaries (`a.e.` equality between open and closed sectors)—are handled directly in the Lean statements and are not listed below.

---

### 1. Two-Sector Area Formula (`lemma:General_Case2`, `archive.tex:1777-1813`)

- **Compiled source**: `eq:General_Case_Alt_lemma` writes `+` between the two trigonometric terms (`d₁ * ... + d₂ * ...`), writes `d₁ = sign(x₀ - x_k) (tan ω (x₀ - x_d) + y_d - y₀)²` and `d₂ = sign(x_k - x₀) (tan β (x₀ - x_b) + y_b - y₀)²`, omits ray-entry positivity along directions `θ` and `θ + φ`, and sets `θ_min = ω`, `θ_max = \hat{CK}` when `x₀ > x_k`.
- **Note**: Splitting solely on `x₀ > x_k` vs. `x₀ < x_k` fails to distinguish whether `C` lies below or above the static sector `S(K, β, ω - β)` (the statement does not assume `C` lies below `ε₂`), and omits ray-entry positivity. On `K = (0, 0)`, `β = arctan(1/4)`, `ω = π/4`, `C = (2, 3)` (`x₀ > x_k`, lying above `ε₁`), `θ ∈ (ω, \hat{CK} - φ)` makes `S(C, θ, φ)` disjoint from `S(K, β, ω - β)` (`interArea = 0`) while `paperLemma7Formula` evaluates to `147 / 247` (and because `d₁ > 0, d₂ < 0`, the `+`-combined expression also has the opposite sign for the `C`-above configuration).
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_15573.lemmaGeneralCase2_false` and `Papers.arxiv_2309_15573.lemmaGeneralCase2_false_witness` (`TwoSectorArea.lean`).
- **Formalization**: Proved for both the below (`Papers.arxiv_2309_15573.repaired_quad_interArea_below`) and above (`Papers.arxiv_2309_15573.repaired_quad_interArea_above`) configurations with explicit ray-entry positivity.

### 2. Analytical Area Theorem (`theor:Analytical_Area`, `archive.tex:463-479`)

- **Compiled source**: `eq:General_Case_Alt` defines `d₁ = sign(x_C - x_K) |CE|²` and `d₂ = sign(x_K - x_C) |CE'|²` where `E'` meets the left ray (`θ_K + φ_K`) and `E` meets the right ray (`θ_K`), and subtracts the `d₂` term from the `d₁` term.
- **Note**: `E` and `E'` are swapped between `d₁` and `d₂` relative to `cos²(θ_K + φ_K)` and `cos²(θ_K)`, and `sign(x_C - x_K)` vs. `sign(x_K - x_C)` assigns opposite signs to the two terms while `eq:General_Case_Alt` already subtracts them (resulting in addition instead of difference). Ray-entry positivity is also omitted. On `K = (0, 0)`, `θ_K = 0`, `φ_K = π/4`, `C = (2, -1)`, `θ = arctan 2`, `θ + φ = arctan 3`, the true area is `13 / 6` while the literal formula evaluates to `1` (and `7 / 3` even after unswapping `E, E'`).
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_15573.theorAnalyticalArea_false` and `Papers.arxiv_2309_15573.theorAnalyticalArea_false_witness` (`TwoSectorArea.lean`).
- **Formalization**: Proved in `Papers.arxiv_2309_15573.repaired_analytical_area_below` and `Papers.arxiv_2309_15573.repaired_analytical_area_above`.

### 3. Parallel-Line Corollary (`eq:Parallel`, `archive.tex:597-604`)

- **Compiled source**: Sets `φ_K = 0` in `eq:General_Case_Alt` with `(d₁ - d₂)` in the numerator over `R = (θ_K, π + θ_K - φ) × (0, π)`.
- **Note**: Inheriting `d₁` and `d₂` from `archive.tex:479` gives them opposite signs (`d₁ - d₂` becomes the sum of squared offsets instead of their difference), and `R` omits strip-side and ray-entry conditions (allowing empty intersection with negative formula value `-(3/2)`).
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_15573.eqParallel_literal_signs_false` (`TwoSectorArea.lean`).
- **Formalization**: Proved in `Papers.arxiv_2309_15573.repaired_parallel_strip_interArea` and `Papers.arxiv_2309_15573.repaired_parallel_strip_interArea_above`.

### 4. Sign Factor in Radical Representation (`archive.tex:2093-2118`, `proposition:difcil_Ath`)

- **Compiled source**: In the proof of `proposition:difcil_Ath`, line `2093` sets `x = sin θ` and writes `cos θ = √(1 - x²)` unconditionally.
- **Note**: `cos θ = s * √(1 - sin² θ)` where `s = if 0 ≤ cos θ then 1 else -1`; equality without the sign factor fails whenever `cos θ < 0` (e.g., `θ = π`).
- **Lean witness & repair**: `Papers.arxiv_2309_15573.exists_theta_cos_ne_sqrt_one_sub_sin_sq`, `Papers.arxiv_2309_15573.cos_eq_sign_mul_sqrt_one_sub_sin_sq`, and `Papers.arxiv_2309_15573.two_term_area_eq_radical_rational` / `Papers.arxiv_2309_15573.proposition_difcil_Ath` (`TwoSectorArea.lean`).

### 5. Principal Branch in Derivative Roots (`lemma:Der_Phi_Roots`, `archive.tex:729-752`)

- **Compiled source**: Writes `φ₁, φ₂` using bare `arctan(...)`, whose range is `(-π / 2, π / 2)` rather than `(0, π)`.
- **Discrepancy & repair**: Negative ratios map outside `(0, π)`, and vertical denominators vanish; `Papers.arxiv_2309_15573.rootAngle` maps positive ratios into `(0, π / 2)`, zero denominators to `π / 2`, and negative ratios to `π / 2 + ... ∈ (π / 2, π)`, under which `Papers.arxiv_2309_15573.eq_phiRoot₁_or_phiRoot₂_of_deriv_eq_zero`, `atMostTwoLocalExtrema_phi`, and `isLocalExtr_twoSectorAreaFormula_phi_ncard_le_two` (`DerivativeAndApproximation.lean`) hold unconditionally.

### 6. Critical-Point Isolation and Runtime Claim (`lemma:A_decomp_AL_AR`, `archive.tex:873-932`)

- **Compiled source**: Expresses `A_φ(θ) = A(θ₀, φ) + A^L_θ(θ - θ₀) - A^R_θ(θ - θ₀)` (`eq:A_L_N_A_R`) and claims that partitioning `[θ₀, θ₀ + φ]` at the roots of `f_L = dA^L/dψ` and `f_R = dA^R/dψ` isolates at most one local extremum in intervals where `f_L * f_R < 0` (also writing `f_L + f_R` at line `931`), yielding `O(log ε)` approximation.
- **Note**: While `eq:A_L_N_A_R` is exact (`Papers.arxiv_2309_15573.interArea_decomp_AL_AR`), local extrema of `A_φ` occur at roots of `dA_φ/dθ = f_L - f_R = 0`, which lie where `f_L` and `f_R` have the *same* sign (`f_L * f_R > 0`), not opposite signs (`f_L * f_R < 0`). Moreover, `f_L` and `f_R` having no roots on a subinterval does not prevent `f_L - f_R` from changing sign multiple times. On an explicit rotated two-sector configuration (`δ = arctan 2`, `β = arctan (2/11)`, `ω = arctan (1/2)`, `φ = arctan (4/3)`), both `f_L > 0` and `f_R > 0` everywhere on `[0, θ₁ - θ₀]` (so `f_L * f_R > 0` everywhere and the paper's `f_L * f_R < 0` criterion selects zero intervals), yet `dA_φ/dθ` changes sign twice (`-`, `+`, `-`) with two distinct interior critical points `r₁ < r₂` (a strict local minimum and a strict local maximum) inside `[θ₀, θ₁] ⊆ [θ₀, θ₀ + φ]`.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_15573.lemmaA_decomp_AL_AR_refutation` (`DerivativeAndApproximation.lean`).
- **Dependent claims omitted**: The `O(log ε)` Newton–Raphson convergence and `ε`-approximation claim of `lemma:A_decomp_AL_AR` (`archive.tex:880, 927-932`), the `ε`-approximation correctness and `O((z log ε)/φ)` runtime claim of `Theor:Inter_Two_Sectors` (`archive.tex:935-945`), and the Case 2 / Case 3 sub-algorithm convergence and `O(n(log n + log ε / φ))` runtime claim of Theorem 3 (`archive.tex:1568-1616`).

### 7. Missing Boundedness Hypothesis (`Theor:Inter_Two_Sectors`, `archive.tex:935-939`)

- **Compiled source**: States `Theor:Inter_Two_Sectors` for arbitrary `[a, b] ⊆ [0, π]` and sectors `S', S(C, θ, φ)` without requiring `S' ∩ S(C, θ, φ)` to be bounded.
- **Note**: When `S(C, θ, φ) ⊆ S'`, the intersection has infinite Lebesgue measure (`⊤`) for every `θ ∈ [a, b]`, so finite area and `ε`-approximation cannot hold as stated.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_15573.theorInterTwoSectors_false` (`MainExistenceAndAlgorithms.lean`) and `Papers.arxiv_2309_15573.theorInterTwoSectors_unbounded_without_restriction` (`DerivativeAndApproximation.lean`).
- **Dependent claims omitted**: `Theor:Inter_Two_Sectors` `ε`-approximation correctness and `O((z log ε)/φ)` complexity claim (`archive.tex:938-945`), and Case 2 / Case 3 of Theorem 3 (`archive.tex:1606-1616`).

### 8. Swapped Semi-Lines in Vertex Partitioning (`Definition 4`, `archive.tex:1170-1176`)

- **Compiled source**: Defines `S_i = S[C, CP_{k_{i+1}}, CP_{k_i}] ∩ P`, placing the larger angle `CP_{k_{i+1}}` in the right semi-line argument and `CP_{k_i}` in the left argument.
- **Note**: Because the counterclockwise sweep goes from the first semi-line to the second, swapping `CP_{k_{i+1}}` and `CP_{k_i}` sweeps through angle `2π - (ψ_{i+1} - ψ_i) > π`, producing a wedge disjoint from the intended open sector (empty on `unitSquarePolygon` with `C = (-2, 1/2)`).
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_15573.swapped_sector_disjoint_openSector` and `Papers.arxiv_2309_15573.swappedVertexSection_empty_witness` (`VertexPartition.lean`).
- **Formalization**: `Papers.arxiv_2309_15573.closedVertexSection` and `Papers.arxiv_2309_15573.openVertexSection` (`VertexPartition.lean`).

### 9. Literal `ℒℳℛ` Relation, `remark:M_equal`, `lemma:LMR_Families_eq`, Corollaries 2–3 (`archive.tex:1413-1449`)

- **Compiled source**: `def:LMR_Famillies` defines `K₁ ~ K₂` iff `j < i` and both `L₁, L₂ ⊆ S_i` (with one contained in the other, or both `∅`) and `R₁, R₂ ⊆ S_j` (with one contained in the other, or both `∅`). `remark:M_equal` infers `M₁ = M₂ = ⋃_{k=j+1}^{i-1} S_k`; `lemma:LMR_Families_eq` asserts `ℒℳℛ` is an equivalence relation; Corollaries 2–3 conclude that `ℒℳℛ` partitions intersections into `Q ≤ 2n` cells matching breakpoint intervals.
- **Discrepancies**:
  1. `def:LMR_Famillies` quantifies `∃ i, j` (`j < i`) over `L` and `R` independently of the minimum/maximum hit indices (`min H`, `max H`), allowing unrelated middle sections `M₁ ≠ M₂` with unequal Lebesgue areas (`Papers.arxiv_2309_15573.remark_M_equal_false_under_lmrRelated` on `closedVertexSection`, `Papers.arxiv_2309_15573.remark_M_equal_false_under_lmrRelated_open` on `openVertexSection`). Even within a single angular breakpoint cell, closed sections overlap on boundary rays so `S_k ⊆ M` fails set-theoretically, holding only for `openVertexSection` and Lebesgue areas (`remark_M_equal_on_open_cell`).
  2. When rotating across a section with `|H| = 1`, `L₁ = K₁ ⊆ K₂ = L₂` and `L₃ = K₃ ⊆ K₂ = L₂` can hold simultaneously while `K₁` and `K₃` are incomparable (`K₁ ⊈ K₃` and `K₃ ⊈ K₁`), violating transitivity (`Papers.arxiv_2309_15573.lmrRelated_not_transitive`, `Papers.arxiv_2309_15573.lmrRelated_closed_not_transitive`).
  3. Any open interval of rotating sectors lying entirely inside a single section `S_2` of `pentagon` gives continuum-many pairwise incomparable subsets `K_θ`, so `ℒℳℛ` has uncountably many unrelated pairs rather than `Q ≤ 2n` equivalence classes (`Papers.arxiv_2309_15573.lmrRelated_infinite_unrelated_in_section`).
- **Lean 4 counterexample and formalization**: `LMRDisproofs.lean` (`Papers.arxiv_2309_15573.lmrRelated_not_transitive`, `Papers.arxiv_2309_15573.lmrRelated_closed_not_transitive`, `Papers.arxiv_2309_15573.remark_M_equal_false_under_lmrRelated`, `Papers.arxiv_2309_15573.remark_M_equal_false_under_lmrRelated_open`, `Papers.arxiv_2309_15573.lmrRelated_infinite_unrelated_in_section`).
- **Formalization**: Partitioning the rotation domain `lmrDomain` directly by `Papers.arxiv_2309_15573.sortedLMRBreakpoints` (`≤ 2n` breakpoints) makes `hitIndices` and `volume.real (lmrMiddle ...)` constant on every open cell (`LMRPartition.lean`).

### 10. Flat Lists and Wrap-Around Step in `Alg:Upper_Lower` (`archive.tex:1514-1534`)

- **Compiled source**: Returns two vertex sets `upper_Edges` and `lower_Edges` via a single `for j = 2 to n` loop updating `k_j + 1` or `k_j - 1`.
- **Discrepancies**: Produces flat vertex lists rather than a per-section `(lowerEdge, upperEdge)` map; omits handling of collinear vertices with `C` (which yield fewer than `n - 1` sections); and at `j = n` advances past the extremal vertex `P_{k_n}` onto the opposite boundary chain (appending `P_0` to `upper_Edges` on `unitSquarePolygon` with `C = (-2, -1)` and on `pentagon` with `C = (0, 0)`).
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_15573.paperAlgUpperLower_unitSquare_spurious_upper`, `Papers.arxiv_2309_15573.paperAlgUpperLower_unitSquare_collinear`, and `Papers.arxiv_2309_15573.paperAlgUpperLower_pentagon_spurious_upper` (`GlobalObjectiveAndEdges.lean`).
- **Formalization**: Unique per-section edges `Papers.arxiv_2309_15573.sectionLowerEdge` and `Papers.arxiv_2309_15573.sectionUpperEdge` (`SectionEdges.lean`).

### 11. Line 8 (`max`) and Theorem 3 Case 1 in `Alg:Max_Inter_Dir_theta` (`archive.tex:1539-1616`)

- **Compiled source**: Line 8 sets `θ_max = max(local_max_i)`; Theorem 3 Case 1 (`archive.tex:1604-1605`) writes `If S(C, θ, φ) contains P (i.e. φ > θ_Q - θ_1) ... In this case, we can return θ_1`.
- **Discrepancies**:
  1. Since `θ_Q - θ_1 = (ψ_max - ψ_min) + φ` and `ψ_max > ψ_min`, we always have `φ < θ_Q - θ_1`, so `φ > θ_Q - θ_1` never holds (`Papers.arxiv_2309_15573.case1_condition_impossible`). Moreover, at `θ_1 = \hat{CP}_{k_1} - φ`, the open sector does not intersect the polygon, giving intersection area `0` (`Papers.arxiv_2309_15573.case1_theta1_zero_area`).
  2. Line 8 computes `max` of the candidate angles `local_max_i = θ_i + r_i` instead of `argmax f(local_max_i)`, forcing `θ_max` into the last cell `[θ_{Q-1}, θ_Q]` (`Papers.arxiv_2309_15573.paperAlgMaxInterDirTheta_mem_last_cell`). On `pentagon` (`C = (0, 0)`, `φ = arctan (1/2)`), every direction in `[θ_{Q-1}, θ_Q]` has intersection area `≤ 4`, whereas `θ = π / 4` achieves area `≥ 5`, leaving a permanent error gap `≥ 1` (`Papers.arxiv_2309_15573.paperAlgMaxInterDirTheta_pentagon_disproof`).
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_15573.case1_condition_impossible`, `Papers.arxiv_2309_15573.case1_theta1_zero_area`, `Papers.arxiv_2309_15573.paperAlgMaxInterDirTheta_mem_last_cell`, and `Papers.arxiv_2309_15573.paperAlgMaxInterDirTheta_pentagon_disproof` (`MainExistenceAndAlgorithms.lean`).
- **Repairs**: `Papers.arxiv_2309_15573.case1_repaired_containment` (using `ang.last - ang[0] ≤ φ` and returning `θ' = θ₀ + ang[0]`) and `Papers.arxiv_2309_15573.repaired_maxIntersection_cell_reduction` (`MainExistenceAndAlgorithms.lean`).
- **Dependent claims omitted**: Theorem 3 `ε`-approximation accuracy and `O(n(log n + log ε / φ))` running-time claims (`archive.tex:1568-1616`), and the informal non-convex polygon remarks in the Conclusion (`archive.tex:1619-1620`).

All sound results of the paper — Definitions 1–2, Problem 1 existence (`exists_maxIntersectionDirection`), `lemma:Shoelace`, `proposition:difcil_Ath` (`proposition_difcil_Ath`), `lemma:Der_Phi_Roots` (`atMostTwoLocalExtrema_phi`, `isLocalExtr_twoSectorAreaFormula_phi_ncard_le_two`), `eq:A_L_N_A_R` (`interArea_decomp_AL_AR`), Definition 3 (`IsSetPartition`), `Notation` (`sortedVertexAngles`), `def:LMR_ex`, `lemma:LMR_exist`, open-cell `remark:M_equal`, repaired finite `≤ 2n` cell partition, repaired `eq:Func_whole` (`eq_Func_whole_analytical`), `lemma:Exstance_Max` (`exists_max_on_lmrDomain`), and joint non-vacuity (`standing_hypotheses_nonvacuous`) — are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *The Maximum Cover with Rotating Field of View*
- **Author(s)**: Igor Potapov, Jason Ralph, Theofilos Triommatis
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2309.15573 (`arXiv:2309.15573v1`); arXiv cs.CG, cs.CV, math.AG (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Architecture

| Module | Coverage (`archive.tex`) | Key Declarations (`Papers.arxiv_2309_15573.*`) |
|:--- |:--- |:--- |
| `Papers/arxiv_2309_15573/` | Root umbrella | Publicly re-exports all 10 modules |
| `Defs.lean` | §2 Definitions 1–2, `prob:Max_Inter_Prob`, §7 `lemma:Shoelace` | `openRay`, `closedRay`, `sectorFromRays`, `openSector`, `closedSector`, `interArea`, `sectorContainsPolygon`, `sectorFullyIntersectsPolygon`, `sectorPartiallyIntersectsPolygon`, `sectorNoBoundaryIntersection`, `IsMaxIntersectionDirection`, `shoelace_hull_volume_eq_coord_sum` |
| `TwoSectorArea.lean` | §3 `theor:Analytical_Area`, `eq:Parallel`, `proposition:difcil_Ath`, §7 `lemma:General_Case2` | `repaired_quad_interArea_below`, `repaired_quad_interArea_above`, `repaired_analytical_area_below`, `repaired_analytical_area_above`, `repaired_parallel_strip_interArea`, `proposition_difcil_Ath`, `lemmaGeneralCase2_false`, `theorAnalyticalArea_false`, `eqParallel_literal_signs_false`, `exists_theta_cos_ne_sqrt_one_sub_sin_sq` |
| `DerivativeAndApproximation.lean` | §3 `lemma:Der_Phi_Roots`, §3.1 `lemma:A_decomp_AL_AR` (`eq:A_L_N_A_R`), `Theor:Inter_Two_Sectors` | `twoSectorAreaFormula`, `hasDerivAt_twoSectorAreaFormula`, `phiRoot₁`, `phiRoot₂`, `atMostTwoLocalExtrema_phi`, `isLocalExtr_twoSectorAreaFormula_phi_ncard_le_two`, `interArea_decomp_AL_AR`, `lemmaA_decomp_AL_AR_refutation`, `theorInterTwoSectors_unbounded_without_restriction` |
| `VertexPartition.lean` | §4 Definition 3, `Notation`, `Definition 4` (vertex sections) | `IsSetPartition`, `exteriorRefAngle`, `sortedVertexAngles`, `swappedVertexSection_empty_witness`, `closedVertexSection`, `openVertexSection`, `iUnion_closedVertexSection_eq`, `volume_real_hull_eq_sum_sections` |
| `LMRPartition.lean` | §4 `def:LMR_ex`, `lemma:LMR_exist`, `remark:M_equal` (repaired), Corollaries 2–3 (repaired) | `hitIndices`, `lmrLeft`, `lmrRight`, `lmrMiddle`, `IsLMRDecomposition`, `lmr_existence_and_uniqueness`, `interArea_eq_lmr_sum`, `remark_M_equal_on_open_cell`, `sortedLMRBreakpoints`, `hitIndices_const_on_open_cell`, `lmrMiddle_volume_const_on_open_cell` |
| `LMRDisproofs.lean` | §4 `def:LMR_Famillies`, `remark:M_equal`, `lemma:LMR_Families_eq`, Corollaries 2–3 | `lmrRelated`, `lmrRelatedLe`, `pentagon`, `lmrRelated_not_transitive`, `lmrRelated_closed_not_transitive`, `remark_M_equal_false_under_lmrRelated`, `remark_M_equal_false_under_lmrRelated_open`, `lmrRelated_infinite_unrelated_in_section` |
| `GlobalObjectiveAndEdges.lean` | §3.3 `eq:Func_whole`, §5 `Alg:Upper_Lower`, edge geometry | `lmrDomain`, `isCompact_lmrDomain`, `nonempty_lmrDomain`, `eq_Func_whole_piecewise`, `paperAlgUpperLower`, `paperAlgUpperLower_unitSquare_spurious_upper`, `paperAlgUpperLower_unitSquare_collinear`, `paperAlgUpperLower_pentagon_spurious_upper`, `edgeAngle`, `edgeNormalDist` |
| `SectionEdges.lean` | §4 `Definition 4` + §5 repaired `Alg:Upper_Lower` | `IsSectionUpperEdge`, `IsSectionLowerEdge`, `existsUnique_sectionUpperEdge`, `existsUnique_sectionLowerEdge`, `sectionLowerEdge`, `sectionUpperEdge`, `section_ray_params`, `closedVertexSection_eq_inter_closedEdgeHalfPlanes` |
| `SectionAreaFormula.lean` | §3.3 `eq:Func_whole` analytical formula, §5 closed subsector area | `interArea_closedVertexSection_subsector`, `interArea_closedVertexSection_eq_twoSectorAreaFormula`, `eq_Func_whole_analytical` |
| `MainExistenceAndAlgorithms.lean` | §2 `prob:Max_Inter_Prob`, §5 `Alg:Max_Inter_Dir_theta`, Theorem 3, `lemma:Exstance_Max`, Case 1 | `continuous_interArea`, `exists_max_on_lmrDomain`, `exists_maxIntersectionDirection`, `repaired_maxIntersection_cell_reduction`, `case1_condition_impossible`, `case1_theta1_zero_area`, `case1_repaired_containment`, `paperAlgMaxInterDirTheta_mem_last_cell`, `paperAlgMaxInterDirTheta_pentagon_disproof`, `standing_hypotheses_nonvacuous`, `theorInterTwoSectors_false` |

## Verification

- `lake build`
- `lake exe runLinter --no-build`
- `lake exe module-system Papers.arxiv_2309_15573`
- `lake exe axioms --module Papers.arxiv_2309_15573`
