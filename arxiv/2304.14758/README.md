# Formalization of `arXiv:2304.14758v1`: *Spectral interactions between strings in the Higgs background*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Spectral interactions between strings in the Higgs background*
- **Author(s)**: Arkadiusz Bochniak, Andrzej Sitarz
- **Copyright**: Copyright © 2023 Arkadiusz Bochniak, Andrzej Sitarz (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.14758 (`arXiv:2304.14758v1`); DOI: https://doi.org/10.1140/epjs/s11734-023-00832-6; Published (math-ph, DOI 10.1140/epjs/s11734-023-00832-6)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source paper. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All declarations in `Papers/arxiv-2304.14758/` are formalized under standard Lean axioms with zero `sorry`s.

- **Section 1 & Section 2 (Symbol Calculus, Parametrix, and Traces — `Symbols.lean`)**: Formalizes the derivative-free doubled Dirac operator symbol `𝒟(ξ)` on two two-dimensional worldsheets coupled by a constant Higgs scalar `Φ` (`sn-article.tex:57–113`), using `TauCeti.pauli` for `σᵃ` (`a = 0, 1`) and `σ = χ σ³`; verifies the squared symbol decomposition `𝒟(ξ)² = 𝔞₂ + 𝔞₁ + 𝔞₀` (`sn-article.tex:103–112`), the parametrix identity `(𝔞₂ + 1 + 𝔞₁ + 𝔞₀)(𝔟₀ + 𝔟₁ + 𝔟₂) = 1 + R_{≤ -3}` (`sn-article.tex:117–120`), and all discrete-plus-Clifford trace formulas (`sn-article.tex:124–173`), explicitly separating the matrix-vector norm `vecNormSq M ξ = ‖M *ᵥ ξ‖²` from the inverse-metric covector norm `frameNormSq M ξ = ‖Mᵀ *ᵥ ξ‖²`.
- **Section 2 (Momentum Integrals & Coordinate Reduction — `Integrals.lean`)**: Formalizes the two-dimensional Lebesgue linear change-of-variables formula (`|P.det|` Jacobian), evaluates the cosmological-constant and `𝔞₀` integrals (`sn-article.tex:131–146`), proves the closed-form real-valued `arcsin` evaluation of `I₁(a, b, c, d)` on its real branch `0 < a < c`, `0 < d < b` (`sn-article.tex:214–221`), proves the unconditional symmetric sum `I₁(1, 1, Λ₁, Λ₂) + I₁(Λ₁, Λ₂, 1, 1) = π / ((Λ₁ + Λ₂) Λ₁)` for all `0 < Λ₁, 0 < Λ₂` (`sn-article.tex:223–228`), and executes the orthogonal coordinate change `ξ = (K⁻¹ S) *ᵥ η`, parity elimination, and `V₁` trace reduction (`sn-article.tex:175–241`).
- **Section 2 (Matrix Square-Root Invariants & `V_int` — `Invariants.lean`)**: Proves positive-definiteness and orthogonal diagonalization of `Xᵀ X` via `Matrix.IsHermitian.eigenvectorUnitary`, establishes the polar-factor trace identities using `CFC.sqrt` and `Matrix.PosDef.invSqrt`, derives Levinger's `2 × 2` square-root and inverse square-root formulas via `Matrix.PosSemidef.sqrt_fin_two` (`sn-article.tex:242–343`), proves vanishing of `V_int` when `det(X) < 0` and exact cosmological volume cancellation leaving `V_int` when `det(X) > 0` (`sn-article.tex:345–366`), verifies the Cayley–Hamilton determinant formula and full `K ↔ L` (`X ↔ X⁻¹`) symmetry.
- **Sections 2.1, 3, and 3.1 (Diagonal Zweibeins, Metrics, and End-to-End Wiring — `Metrics.lean`)**: Wires the integrated `𝔟₂` trace directly to `interactionPotential Kᵀ Lᵀ Φ κ` (and to `0` when `(L * K⁻¹).det < 0`), evaluates diagonal constant zweibeins (`sn-article.tex:371–385`), formulates `g⁻¹ = K Kᵀ` and `g = (K Kᵀ)⁻¹` (`sn-article.tex:386–441`), constructs the principal matrix square root `metricProdSqrt` of `g * h⁻¹` verifying `|det X| = √(det(g h⁻¹)) = det(√(g h⁻¹))` (`sn-article.tex:431–436`), exhibits explicit positively oriented isometric zweibeins `L₁, L₂` with identical metrics `g(L₁) = g(L₂)` yet distinct interaction potentials (`interactionPotential K L₁ 1 1 ≠ interactionPotential K L₂ 1 1`), and derives the diagonal metric square-root formulas via `CFC.sqrt (g⁻¹ h)` and `CFC.sqrt (h⁻¹ g)` (`sn-article.tex:442–453`).
- **Section 1 Prose & Section 4 (`sn-article.tex:44–76, 454–463`)**: General noncommutative-geometry background in Section 1 and the qualitative Lorentzian Wick-rotation / bimetric outlook in Section 4 are informal physical motivation and discussion containing no additional equations or theorems; all concrete mathematical derivations and formulas in Sections 1–3.1 are formalized (see [Formalization Notes](#formalization-notes) for compiled sign and transpose discrepancies with Lean counterexamples).

## Module Map

| File | Scope | Key Declarations |
| :--- | :--- | :--- |
| [Papers/arxiv_2304_14758/](Papers/arxiv_2304_14758/) | Public umbrella | Re-exports all four sub-modules |
| [Symbols.lean](Papers/arxiv_2304_14758/Symbols.lean) | Symbol calculus & traces | `diracSymbol_sq_eq`, `parametrix_expansion`, `trace_symbolB0_sq`, `trace_neg_symbolB0_symbolA0_symbolB0`, `trace_symbolB0_symbolA1_symbolB0_symbolA1_symbolB0`, `trace_symbolB2` |
| [Integrals.lean](Papers/arxiv_2304_14758/Integrals.lean) | 2D Lebesgue integrals | `integral_comp_mulVec_abs_det`, `integral_inv_vecNormSq_add_one_sq`, `integral_inv_frameNormSq_add_one_sq`, `integralI1_eq_arcsin`, `integralI1_symm_add`, `potentialV1Vec_eq_trace` |
| [Invariants.lean](Papers/arxiv_2304_14758/Invariants.lean) | `2 × 2` matrix invariants | `exists_orthogonal_diag_transpose_mul_self`, `sqrt_posDef_fin_two`, `polar_trace_ratio_eq_sign`, `interactionPotential_of_det_neg`, `interactionPotential_of_det_pos`, `interactionPotential_comm` |
| [Metrics.lean](Papers/arxiv_2304_14758/Metrics.lean) | Wiring, diagonal & metrics | `integral_trace_symbolB2_eq_interactionPotential_transpose`, `integral_trace_symbolB2_eq_zero_of_det_neg`, `interactionPotential_diagonal_of_det_pos`, `metricProdSqrt`, `det_zweibein_ratio_eq_det_sqrt_metric_of_pos`, `interactionPotential_transpose_eq_metric_of_det_pos`, `exists_isometric_zweibeins_interactionPotential_ne`, `interactionPotential_diagonal_metric_g_of_det_pos` |
| [Formalization Notes](#formalization-notes) | Formalization notes | Compiled statement discrepancies & counterexamples |

## Formalization Notes

The formalization of Arkadiusz Bochniak and Andrzej Sitarz, *Spectral interactions between strings in the Higgs background* (`arXiv:2304.14758v1`, `sn-article.tex`), uncovered four places where the compiled formulas omit orientation signs (`|det K|` vs. `det K`, `|det X|` vs. `det X`, or positive-definite square-root signs) or transpose the zweibein matrix acting on momentum covectors `ξ`. Every item below is documented with a verified standard-Lean-axioms counterexample in Lean 4 and resolved in the general theorems while preserving exact matches on the positively oriented / symmetric sub-domains.

### 1. Covector contraction `(Kᵀ ξ)² = ξᵀ (K Kᵀ) ξ` vs. matrix-vector action `(K ξ)²`

- **Compiled source location**: `sn-article.tex:79`, `105–108`, `162–172`, `403–406`.
- **Discrepancy**: With `K^μ_a = e^μ_a` and inverse metric `g^{μν} = e^μ_a e^ν_b δ^{ab} = (K Kᵀ)^{μν}` (`sn-article.tex:79`, `403–406`), the principal symbol `‖ξ‖_g² = ∑_a (∑_μ e^μ_a ξ_μ)²` equals `frameNormSq K ξ = vecNormSq Kᵀ ξ = ξ ⬝ᵥ ((K * Kᵀ) *ᵥ ξ)`, whereas the literal matrix-vector product `vecNormSq K ξ = (K *ᵥ ξ) ⬝ᵥ (K *ᵥ ξ)` corresponds to `Kᵀ K` instead of `K Kᵀ`. The paper writes `(K ξ)²` in the symbol and integral formulas (`sn-article.tex:106, 127, 162, 169`) and subsequently performs the coordinate change `ξ = (K⁻¹ S) η` (`sn-article.tex:183`) matching the matrix-vector convention `K ξ`, which agrees with the metric convention `Kᵀ ξ` when `K` and `L` are symmetric (`Kᵀ = K`, `Lᵀ = L`), such as diagonal zweibeins, but differs in general.
- **Witness & repair**: `Papers.arxiv_2304_14758.exists_zweibein_vecNormSq_ne_frameNormSq` (`Symbols.lean`) exhibits `K = Matrix.of ![![1, 2], ![0, 1]]` (`det K = 1 > 0`) and `ξ = ![1, 0]` with `vecNormSq K ξ ≠ frameNormSq K ξ`. End-to-end on `K = diag(1, 2)` and `L = Matrix.of ![![1, 1], ![0, 1]]`, `Papers.arxiv_2304_14758.exists_zweibeins_potentialIntegralFrame_ne_potentialIntegralVec` (`Metrics.lean`) proves `potentialIntegralFrame K L ≠ potentialIntegralVec K L` and `interactionPotential Kᵀ Lᵀ 1 1 ≠ interactionPotential K L 1 1`. Both conventions and their exact transpose bridge (`frameNormSq_eq_vecNormSq_transpose`, `integral_trace_symbolB2_eq_interactionPotential_transpose`, `integral_trace_symbolB2_eq_interactionPotential_of_isSymm`) are formalized.

### 2. Missing absolute values on Jacobian and metric determinants `|det K|`, `|det L|`, `|det(K⁻¹ S)|`, and `|det X|`

- **Compiled source location**: `sn-article.tex:132, 135, 143, 186, 238–240, 349, 358, 420, 425, 433–434`.
- **Discrepancy**: In the two-dimensional Lebesgue change of variables `ξ = K⁻¹ η` (`sn-article.tex:132`), `ξ = (K⁻¹ S) η` (`sn-article.tex:186`), the metric relation `det K = √(det g⁻¹)` (`sn-article.tex:420`), and the ratio identity `det X = √(det(g h⁻¹)) = det(√(g h⁻¹))` (`sn-article.tex:433–434`), the Jacobian factor is `|(K⁻¹ S).det| = |K.det|⁻¹` (since `S ∈ O(2)` can have `det S = -1`), `√(det g⁻¹) = |det K|`, and `√(det(g h⁻¹)) = det(√(g h⁻¹)) = |det X|` rather than signed `det K` or `det X`. Without orientation hypotheses (`0 < det K`, `0 < det L`, or `0 < det X`), signed `det K` makes the positive cosmological integral negative for negatively oriented zweibeins, reverses the sign of `V_int` when `det K < 0` and `0 < det(L * K⁻¹)`, and makes `det X < 0` disagree with the positive quantity `√(det(g h⁻¹)) = det(√(g h⁻¹))`.
- **Witness & repair**:
  - `Papers.arxiv_2304_14758.exists_zweibein_det_neg_integral_ne_pi_div_det` (`Integrals.lean`): `K = Matrix.of ![![(-1 : ℝ), 0], ![0, 1]]` satisfies `(∫ ξ, ((vecNormSq K ξ + 1) ^ 2)⁻¹) = π ≠ -π = π / K.det`.
  - `Papers.arxiv_2304_14758.exists_orthogonal_det_inv_mul_ne_inv_det` (`Integrals.lean`): `K = 1` and reflection `S = Matrix.of ![![1, 0], ![0, -1]] ∈ O(2)` give `(K⁻¹ * S).det = -1 ≠ 1 = K.det⁻¹`.
  - `Papers.arxiv_2304_14758.exists_zweibein_det_ne_sqrt_det_invMetric` (`Metrics.lean`): `K = diagonal ![-1, 1]` satisfies `K.det = -1 ≠ 1 = √(det (zweibeinInvMetric K))`.
  - `Papers.arxiv_2304_14758.exists_opposite_orientation_det_ratio_ne_sqrt_metric` (`Metrics.lean`): `K = 1` and `L = diagonal ![-1, 1]` satisfy `(L * K⁻¹).det = -1 ≠ 1 = √(det (zweibeinMetric K * zweibeinInvMetric L)) = (metricProdSqrt (zweibeinMetric K) (zweibeinInvMetric L) _).det`.
  - All general theorems use `|K.det|`, `|L.det|`, `|(L * K⁻¹).det|`, and `Real.sign K.det`, while dedicated corollaries (`*_of_det_pos` / `*_of_pos`) recover the paper's exact signed expressions when `0 < K.det`, `0 < L.det`, or `0 < (L * K⁻¹).det`.

### 3. Sign of `V_int` for diagonal zweibeins when `a₁ * b₁ < 0`

- **Compiled source location**: `sn-article.tex:381–384`.
- **Discrepancy**: For `K = diag(a₁, b₁)` and `L = diag(a₂, b₂)`, assuming only `det X = (a₂ b₂) / (a₁ b₁) > 0` (`sn-article.tex:381`) allows `a₁ b₁ < 0` and `a₂ b₂ < 0`, in which case `|det K| = -(a₁ b₁)` and the exact interaction potential carries a factor `Real.sign (a₁ * b₁) = -1` relative to `-8 π κ |Φ|² / (a₁ b₂ + a₂ b₁)`.
- **Witness & repair**: `Papers.arxiv_2304_14758.exists_neg_det_diagonal_zweibeins_sign_discrepancy` (`Metrics.lean`) exhibits `(a₁, b₁, a₂, b₂) = (-2, 3, -5, 7)` with `0 < det(L * K⁻¹)` yet `interactionPotential K L 1 1 ≠ -8 * π * (a₁ * b₂ + a₂ * b₁)⁻¹`. The general identity `interactionPotential_diagonal_of_det_pos` includes `Real.sign (a₁ * b₁)`, and `interactionPotential_diagonal_of_pos_dets` recovers `sn-article.tex:383` under `0 < a₁ * b₁` and `0 < a₂ * b₂`.

### 4. Sign of the positive-definite metric square root `√(g⁻¹ h)` in Section 3.1

- **Compiled source location**: `sn-article.tex:444–451`.
- **Discrepancy**: For `K = diag(a₁, b₁)` and `L = diag(a₂, b₂)` with `g⁻¹ = diag(a₁², b₁²)` and `h = diag(a₂⁻², b₂⁻²)`, the positive-definite square root `√(g⁻¹ h)` has positive eigenvalues `|a₁ / a₂|` and `|b₁ / b₂|` rather than signed `a₁ / a₂` and `b₁ / b₂`. Even when `det K > 0`, `det L > 0`, and `det(L K⁻¹) > 0`, having `a₁ / a₂ < 0` and `b₁ / b₂ < 0` flips the sign of `V(√(g⁻¹ h))` relative to `V_int`.
- **Witness & repair**: `Papers.arxiv_2304_14758.exists_pos_det_diagonal_zweibeins_metric_sqrt_sign` (`Metrics.lean`) exhibits `(a₁, b₁, a₂, b₂) = (-2, -3, 5, 7)` satisfying `0 < det K`, `0 < det L`, `0 < det(L * K⁻¹)`, and `√(det g) = (a₁ b₁)⁻¹`, yet `CFC.sqrt (g⁻¹ h) ≠ diag(a₁ / a₂, b₁ / b₂)` and `interactionPotential K L 1 1` differs in sign from `-8 π √(det g) V(√(g⁻¹ h))`. The general theorems `interactionPotential_diagonal_metric_{g,h}_of_det_pos` include `Real.sign (a₁ / a₂)`, and `interactionPotential_diagonal_metric_{g,h}_of_pos_ratios` recover the exact `sn-article.tex:449–450` formulas when `0 < a₁ / a₂` and `0 < b₁ / b₂`.
