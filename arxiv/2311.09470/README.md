# Impact of a Block Structure on the Lotka-Volterra Model (`arXiv:2311.09470v4`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Impact of a block structure on the Lotka-Volterra model*
- **Author(s)**: Maxime Clenet, François Massol, Jamal Najim
- **Copyright**: Copyright © 2023 Maxime Clenet, François Massol, Jamal Najim (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.09470 (`arXiv:2311.09470v4`); arXiv q-bio.PE (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` documentation are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

Formalization in Lean 4 of the mathematical definitions, theorems, propositions, analytical heuristic
derivations, and appendix results in:

- Maxime Clenet, François Massol, and Jamal Najim,
  *Impact of a block structure on the Lotka-Volterra model*,
  `arXiv:2311.09470v4` (`Review2_main_maths.tex`).

All proved theorems, supporting probability and random-matrix lemmas, and counterexamples are
verified with zero `sorry`s strictly under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`).

**Scope**:
- **Proved rigorously**: Every theorem and proposition in Sections 1–2 (`Theorem 1`, repaired
  `Theorem 2`, `Remark 3`), Section 4 (`Theorem 3`, Section 4.1–4.4 `κ`/`γ`-ellipse domain
  characterizations and repaired `Remark 7` / Section 4.2 thresholds), Appendix A (`Proposition 4`
  Stieltjes inversion), Appendix D, and Appendix E.5 (`Theorem 5` `b`-block co-feasibility).
- **Heuristics 1–3 and open LCP convergence (`L1091`)**: Section 3 (`Heuristics 1–2`) and
  Appendix E.3 (`Heuristics 3`) conjecture random-matrix LCP convergence (`p̂_i → p_i^*`,
  `σ̂_i → σ_i^*`, and empirical abundance law convergence), which Section 5 (`L1091`) leaves as an
  open mathematical problem. Accordingly, `SurvivingSpecies.lean` proves all non-open analytical
  results (`(p^*, σ^*)` fixed-point existence and uniqueness, deterministic-`x` conditional Gaussian
  moments in Appendix C.1, empirical moment truncation identities, SLLN convergence for i.i.d.
  truncated-Gaussian surrogates, ecosystem aggregation, and the truncated-Gaussian density).
- **QVE iteration and numerical plots**: Appendix B.2 reduces the `n`-dimensional QVE to the
  `b`-block QVE across all `ℂ` and proves Banach contraction convergence and uniqueness of the
  iterative scheme in the large-imaginary-part regime `Im(z) > 2 √‖((s ⊙ s) + (s ⊙ s)ᵀ) diag(β)‖_∞`
  (within `‖m‖_∞ ≤ (Im(z) / 2)⁻¹`; full-`ℂ⁺` uniqueness and small-`Im(z)` numerics are outside
  this local contraction domain, while `Theorem 2` is proved directly via real/rectangular Gaussian
  spectral-edge bounds). Monte Carlo experiments and figures in Sections 3–4 and Appendix B are
  non-theorem numerical illustrations.

## Canonical Upstream Reuse

- Linear complementarity problems and P-matrices: `Complementarity.IsLCPSolution`
  (`PaperLib.Optimization.Complementarity.Basic`) and `Matrix.IsPMatrix.existsUnique_isLCPSolution`
  (`PaperLib.Optimization.Complementarity.PositivelyBounded`).
- Lyapunov diagonal stability and Takeuchi-Adachi global Lotka-Volterra stability:
  `Matrix.IsLyapunovDiagStable`, `ODE.generalizedLotkaVolterraField`, `ODE.lotkaVolterraSolution`,
  and `ODE.tendsto_lotkaVolterra_of_isLyapunovDiagStable`
  (`PaperLib.Analysis.ODE.LotkaVolterraStability`).
- Euclidean operator norm upper-tail bounds for real symmetric and non-symmetric Gaussian
  variance-profile random matrices:
  `PaperLib.Probability.RandomMatrixUniversality.RealGaussianNorm` and
  `PaperLib.Probability.RandomMatrixUniversality.RectGaussianNorm`.
- Gaussian Mills ratio bounds and Gaussian product Lipschitz log-Sobolev concentration:
  `PaperLib.Probability.GaussianTail.MillsRatio` and
  `PaperLib.Probability.LogSobolev.Gaussian`.
- Stieltjes resolvent transforms and inversion: `TauCeti.MeasureTheory.Measure.ResolventTransform`
  and `TauCeti.Analysis.Matrix.SpectralMeasure.Basic`.

## Module Map

| File | Coverage (`arXiv:2311.09470v4`) |
| :--- | :--- |
| `Papers/arxiv_2311_09470/` | Root umbrella re-exporting all paper modules |
| `Papers/arxiv_2311_09470/Defs.lean` | Section 1–4 & Appendix A–E canonical definitions (`blockInteractionMatrix`, `qveProfileMatrix`, `IsLVEquilibrium`, `IsFeasibleLVEquilibrium`, `IsNonInvadableEquilibrium`, `IsSurvivingHeuristicsSolution`, `critFeasThreshold`, `stieltjesTransform`, `IsQVESolution`, `IsReducedBlockQVESolution`) |
| `Papers/arxiv_2311_09470/Equilibrium.lean` | Section 1 macroscopic moment/norm bounds, Section 2 non-invadability limit and Theorem 1 (Takeuchi-Adachi), Theorem 2 (`2`-block and `b`-block unique globally stable equilibrium under repaired right scaling `diag(β)`), Remark 3 single-community threshold, and Gaussian counterexample to left scaling |
| `Papers/arxiv_2311_09470/StieltjesQVE.lean` | Appendix A Stieltjes transform properties, Proposition 4 inversion with point-mass counterexamples and sharp `y Im g(x + i y)` repair, Appendix B.2 block-constant QVE reduction and Banach contraction solver for `Im(z) > 2 √‖((s ⊙ s) + (s ⊙ s)ᵀ) diag(β)‖_∞` |
| `Papers/arxiv_2311_09470/SurvivingSpecies.lean` | Section 3 & Appendices C, E.3–E.4 surviving-species heuristics: unique fixed-point solution `(p^*, σ^*)`, conditional Gaussian moments under survival, SLLN convergence on i.i.d. surrogates, ecosystem aggregation, and truncated Gaussian abundance density |
| `Papers/arxiv_2311_09470/Feasibility.lean` | Appendix D / E.5 second-order Neumann expansion `(I - B)⁻¹ 1 = 1 + B 1 + B² (I - B)⁻¹ 1`, row-sum Gaussian independence, and log-Sobolev concentration bound for the remainder |
| `Papers/arxiv_2311_09470/CoFeasibility.lean` | Section 4 Theorem 3 (`2`-blocks) and Appendix E.5 Theorem 5 (`b`-blocks) sharp co-feasibility phase transitions at `‖(s ⊙ s) β‖_∞ ≶ (2 log n)⁻¹`, plus concrete unequal-proportion Gaussian product witness |
| `Papers/arxiv_2311_09470/PhaseDiagram.lean` | Section 4 `κ`-matrix equivalence (Eq. (25)), Remark 7 (`max` repair + `min` counterexample), Section 4.2 isolated thresholds (inside-`√` repair + counterexample), Section 4.3 community-size bounds, and Section 4.4 / Remark 9 variance-ellipse characterization |

### Reusable Mathematical Foundations Promoted to `PaperLib/`

- `PaperLib/Analysis/ODE/LotkaVolterraStability.lean`: Lyapunov diagonal stability, principal submatrices and P-matrices, the Volterra-Goh logarithmic Lyapunov function, and the Takeuchi-Adachi global asymptotic stability theorem for Lotka-Volterra systems.
- `PaperLib/Probability/RandomMatrixUniversality/RealGaussianNorm.lean`: superpolynomial macroscopic `L²` operator-norm tail bounds and Borel-Cantelli almost-sure asymptotic upper bounds for real symmetric Gaussian variance-profile matrices.
- `PaperLib/Probability/RandomMatrixUniversality/RectGaussianNorm.lean`: symmetric dilation `L²` operator-norm isometry and superpolynomial tail / Borel-Cantelli bounds for non-symmetric Gaussian variance-profile matrices.

## Formalization Notes

Four statement discrepancies in `arXiv:2311.09470v4` (`Review2_main_maths.tex`) are accompanied by formal counterexamples and sharp repairs verified in Lean 4 under standard Lean axioms:

### 1. Row Scaling vs. Column Scaling in Theorem 2 (`diag(β)` Order)

* **Source location**: Theorem 2 (Section 2.2, `Review2_main_maths.tex:366`–373), proof display (`Review2_main_maths.tex:445`–452), and Appendix E.2 (`Review2_main_maths.tex:1442`) of `arXiv:2311.09470v4`.
* **Compiled statement**: Assumes `‖diag(β) ((s ⊙ s) + (s ⊙ s)ᵀ)‖_∞ < 1`, equating this left-multiplied matrix norm with `‖S‖_∞` for the variance-profile matrix `S`.
* **Discrepancy**: Because the `n × n` variance-profile matrix `S` has block `(i, j)` of size `n_i × n_j` with common entry `(s_{ij}^2 + s_{ji}^2) / n`, the absolute sum of each row `k ∈ I_i` sums `n_j = β_j n` terms of value `(s_{ij}^2 + s_{ji}^2) / n`, yielding `∑_j (s_{ij}^2 + s_{ji}^2) β_j`, which is row `i` of `((s ⊙ s) + (s ⊙ s)ᵀ) diag(β)` (right multiplication by `diag(β)`), not `diag(β) ((s ⊙ s) + (s ⊙ s)ᵀ)`. Left multiplication instead scales row `i` by `β_i` and fails whenever community sizes are unequal (`β_1 ≠ β_2`).
* **Formal counterexample**: `Papers.arxiv_2311_09470.exists_counterexample_paperDiagBetaSymmSq_lt_one` in `Papers/arxiv_2311_09470/Equilibrium.lean` constructs an explicit two-community Gaussian random matrix sequence with `n₁(m) = m + 1`, `n₂(m) = 99(m + 1)` (`β = (1/100, 99/100)`), and positive interaction strengths `s = [[7, 1/√2], [1/√2, 1/100]]`, showing that `‖diag(β) ((s ⊙ s) + (s ⊙ s)ᵀ)‖_∞ = 495099/500000 < 1`, while almost surely eventually `(I - B_m) + (I - B_m)ᵀ` fails to be positive definite.
* **Sharp repair**: Replacing `diag(β) ((s ⊙ s) + (s ⊙ s)ᵀ)` with `((s ⊙ s) + (s ⊙ s)ᵀ) diag(β)` (`rightDiagBetaSymmSq` in `Defs.lean`) matches `‖S‖_∞` exactly (`linftyMatNorm_qveProfileMatrix_eq_rightDiagBetaSymmSq`) and yields the almost-sure unique globally stable equilibrium theorem for arbitrary community counts and proportions (`ae_eventually_unique_equilibrium_b_blocks`, `ae_eventually_unique_equilibrium_two_blocks`), while agreeing with the original expression when all community sizes are equal (`ae_eventually_unique_equilibrium_equal_two_blocks`).

### 2. Missing Factor `y` and Extraneous `1 / π` in Stieltjes Point-Mass Recovery

* **Source location**: Proposition 4 (Appendix A, `Review2_main_maths.tex:1178`) of `arXiv:2311.09470v4`.
* **Compiled statement**: States `ν({x}) = (1 / π) lim_{y → 0⁺} Im(g_ν(x + i y))` for every `x ∈ ℝ` and finite measure `ν`.
* **Discrepancy**: In the Stieltjes transform `g_ν(z) = ∫ (λ - z)⁻¹ dν(λ)`, the imaginary part is `∫ y / ((λ - x)² + y²) dν(λ)`. Multiplying by `y` (without `1 / π`) makes the integrand `y² / ((λ - x)² + y²)` converge boundedly to `1_{λ = x}`, giving `ν({x}) = lim_{y → 0⁺} y Im(g_ν(x + i y))`. Omitting the factor `y` and inserting `1 / π` fails both on measures with atoms and on smooth densities.
* **Formal counterexamples**: Verified in `Papers/arxiv_2311_09470/StieltjesQVE.lean`:
  - `Papers.arxiv_2311_09470.not_tendsto_unrepaired_stieltjes_atom_dirac_zero`: for `ν = δ₀` at `x = 0`, `π⁻¹ Im(g_{δ₀}(i y)) = (π y)⁻¹ → +∞` rather than `δ₀({0}) = 1`.
  - `Papers.arxiv_2311_09470.not_tendsto_unrepaired_stieltjes_atom_gaussianReal`: for the standard Gaussian probability measure `ν = N(0, 1)` at `x = 0`, `ν({0}) = 0`, whereas `π⁻¹ Im(g_ν(i y))` stays strictly bounded below by `π⁻¹ (2⁻¹ φ(1)) > 0` for all `y ∈ (0, 1]` and fails to converge to `0`.
* **Sharp repair**: `Papers.arxiv_2311_09470.tendsto_mul_im_stieltjesTransform` in `Papers/arxiv_2311_09470/StieltjesQVE.lean` proves `lim_{y → 0⁺} y Im(g_ν(x + i y)) = ν({x})` for every finite real measure `ν` and `x ∈ ℝ`.

### 3. `min` vs. `max` in the Symmetric-`κ` Intra-Community Co-Feasibility Threshold

* **Source location**: Remark 7 (`Review2_main_maths.tex:873`) of `arXiv:2311.09470v4`.
* **Compiled statement**: From `max(2 β₁ / ν₁² + 2 β₂ / ν₂², 2 β₁ / ν₂² + 2 β₂ / ν₁²) < 1`, infers `ν₁ > min(√(β₁ / (1/2 - β₂ / ν₂²)), √(β₂ / (1/2 - β₁ / ν₂²)))`.
* **Discrepancy**: For a maximum of two quantities to be strictly less than `1`, **both** quantities must be strictly less than `1`. Solving each inequality for `ν₁` requires `ν₁` to exceed the **maximum** of the two lower bounds rather than the minimum (which coincide only when `β₁ = β₂ = 1/2`, as in Figure 6).
* **Formal counterexample**: `Papers.arxiv_2311_09470.exists_counterexample_remark7_min` in `Papers/arxiv_2311_09470/PhaseDiagram.lean` exhibits `β = (1/4, 3/4)`, `ν₂ = 2`, and `ν₁ = 1`, where `min(√(4/5), √(12/7)) = √(4/5) < 1 = ν₁` holds, yet the second community violates co-feasibility (`2 β₁ / ν₂² + 2 β₂ / ν₁² = 13/8 > 1`).
* **Sharp repair**: `Papers.arxiv_2311_09470.coFeas_symm_kappa_iff_gt_max` in `Papers/arxiv_2311_09470/PhaseDiagram.lean` proves the exact equivalence with `max(...) < ν₁`.

### 4. Placement of `max(β₁, β₂)` in the Isolated Equal-Strength Co-Feasibility Bound

* **Source location**: Section 4.2 (`Review2_main_maths.tex:903`) of `arXiv:2311.09470v4`.
* **Compiled statement**: For isolated communities (`s₁₂ = s₂₁ = 0`) with equal intra-community strengths `s₁₁ = s₂₂ = s`, combines `s < 1 / √(2 β₁ log n)` and `s < 1 / √(2 β₂ log n)` into `s < 1 / (√(2 log n) max(β₁, β₂))`.
* **Discrepancy**: Since `β₁, β₂` appear under the square root in each individual bound, combining both bounds puts `max(β₁, β₂)` inside the square root: `s < 1 / √(2 max(β₁, β₂) log n)`. Placing `max(β₁, β₂) ∈ (0, 1)` outside the square root produces a strictly larger (weaker) threshold `1 / (√(2 log n) max(β₁, β₂)) > 1 / √(2 max(β₁, β₂) log n)`.
* **Formal counterexample**: `Papers.arxiv_2311_09470.exists_counterexample_isolated_equal_strength_outside_sqrt` in `Papers/arxiv_2311_09470/PhaseDiagram.lean` constructs `β = (1/2, 1/2)` and `s = 1 / √(log n)` for every `n ≥ 2`: here `s < √2 / √(log n) = 1 / (√(2 log n) max(1/2, 1/2))`, yet `‖(s ⊙ s) β‖_∞ = (2 log n)⁻¹ = (s_n^*)²`, violating co-feasibility.
* **Sharp repair**: `Papers.arxiv_2311_09470.coFeas_isolated_equal_strength_iff` in `Papers/arxiv_2311_09470/PhaseDiagram.lean` proves the exact equivalence `‖(s ⊙ s) β‖_∞ < (s_n^*)² ↔ s < 1 / √(2 max(β₁, β₂) log n)`.

## Verification

Build and inspect the formalization on a clean workspace with:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2311_09470
```

All modules compile cleanly under Lean `v4.36.0` with zero `sorry`s and depend only on
`[propext, Classical.choice, Quot.sound]`.
