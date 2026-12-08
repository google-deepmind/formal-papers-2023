# On the Spectral Radius Properties of a Key Matrix in Periodic Impulse Control

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (with standard axioms `propext`, `Classical.choice`, `Quot.sound`) of the paper *"On the spectral radius properties of a key matrix in periodic impulse control"* by Swati Patel and Patrick De Leenheer (`arXiv:2310.07616`).

## Formalization Notes

All references below are to the compiled text of `Manuscript_arXiv.tex` (`arXiv:2310.07616`).

### 1. Overlapping Piecewise Intervals in Section 2.1

- **Location**: `Manuscript_arXiv.tex`, Section 2.1, lines 128–137 (definition of the periodic matrix `B(t)`).
- **Note**: The manuscript defines
  $$B(t) = \begin{cases} \ln(D), & t \in [n\tau, n\tau + 1), \\ A, & t \in [n\tau + 1, (n + 1)\tau + 1) \end{cases}$$
  for all non-negative integers `n`, while stating that `B(t)` has period `τ + 1` and describes the `D`-evolution on subintervals of length `1` followed by the `A`-evolution on subintervals of length `τ`. Because the starting times use `n τ` instead of `n (τ + 1)`, for every `τ > 0` the `n = 0` `A`-interval `[1, τ + 1)` and the `n = 1` `ln(D)`-interval `[τ, τ + 1)` intersect on `(max 1 τ, τ + 1)`.
- **Counterexample witness**: `Papers.arxiv_2310_07616.sourcePeriodicIntervals_overlap` in [SpectralRadius.lean](Papers/arxiv_2310_07616/SpectralRadius.lean) proves that for every `τ > 0`, `t = (max 1 τ + (τ + 1)) / 2` lies simultaneously in `[0 * τ + 1, 1 * τ + 1)` and `[1 * τ, 1 * τ + 1)`.
- **Amended formalization**: `Papers.arxiv_2310_07616.repairedPeriodicGenerator` in [SpectralRadius.lean](Papers/arxiv_2310_07616/SpectralRadius.lean) shifts the period partition to `[n(τ + 1), n(τ + 1) + 1)` and `[n(τ + 1) + 1, (n + 1)(τ + 1))`, and `repairedPeriodicGenerator_periodic`, `principalFundMatrix_one`, `principalFundMatrix_monodromy`, and `hasDerivAt_principalFundMatrix` establish `(τ + 1)`-periodicity, matching at `t = 1`, the monodromy matrix `exp (τ • A) * D`, and the differential equation `φ'(t) = B(t) φ(t)`.

### 2. Omitted `cos τ` Factors and Derivative Bound in Section 3

- **Location**: `Manuscript_arXiv.tex`, Section 3, Remark and Claim proof, lines 404–426 (`D = diag(1, d)` with `d > 0` and `A = !![0, -1; 1, 0]`).
- **Statement discrepancies**:
  1. **Eigenvalue formula (lines 406–409)**: The matrix `D exp(τ A) = !![cos τ, -sin τ; d sin τ, d cos τ]` has characteristic polynomial `λ² - (1 + d)(cos τ) λ + d`. The manuscript replaces the real-part factor `cos τ` by `1` in both discriminant branches, writing `((1 + d) / 2)(1 ± √(cos² τ - 4d / (d + 1)²))` and `((1 + d) / 2)(1 ± i √(4d / (d + 1)² - cos² τ))`.
  2. **Spectral radius formula (lines 413–417)**: In the real-root branch (`4d / (d + 1)² ≤ cos² τ`), the factor `|cos τ|` is replaced by `1`. In the complex-conjugate branch (`cos² τ < 4d / (d + 1)²`), the printed value `((1 + d) / 2) √(sin² τ + 4d / (1 + d)²)` evaluates `(1 + d)/2` times `√(1 - cos² τ + 4d/(1+d)²)` rather than the constant modulus `√d` of the conjugate roots `((1 + d)/2)(cos τ ± i √(4d/(d+1)² - cos² τ))`.
  3. **Derivative lower bound in Claim proof (line 426)**: With `g(τ) = cos² τ - 4d / (d + 1)²` and `f(x) = ((1 + d) / 2)(1 + √x)` for `x ∈ [g(p), g(0)]`, the manuscript writes `f'(x) = (1 + d) / (4 √x) ≥ (1 + d) / (4 g(p))`. Because `0 < g(p) < g(0) = ((d - 1)/(d + 1))² < 1` for every `d > 0` (`d ≠ 1`) and `p` satisfying the Claim hypotheses, `g(p) < √(g(p))` and hence the reverse strict inequality `f'(g(p)) < (1 + d) / (4 g(p))` holds. (The Claim itself — strong concavity on `[0, p]` and non-convexity on `[0, ∞)` — remains true using the actual spectral radius `τ ↦ ((1 + d) / 2)(cos τ + √(g τ))` and `f'(x) > 0`, `f''(x) < 0` together with the concavity of `cos τ`.)
- **Counterexample witnesses**:
  - `Papers.arxiv_2310_07616.sourceRemark_branch1_eigenvalue_and_specrad_counterexample` in [SpectralRadiusConvexity.lean](Papers/arxiv_2310_07616/SpectralRadiusConvexity.lean) proves for `d = 1 / 9` that at `τ₁ = arccos (4 / 5)` (in the branch `4d / (d + 1)² ≤ cos² τ₁`), the true spectral radius differs from `(1 + d) / 2 * (1 + √(cos² τ₁ - 4d / (d + 1)²))`, and at `τ₂ = π`, `-1` belongs to `spectrum ℂ` while differing from both printed values `(1 + d) / 2 * (1 ± √(cos² π - 4d / (d + 1)²))`.
  - `Papers.arxiv_2310_07616.sourceRemark_branch2_eigenvalue_and_specrad_counterexample` in [SpectralRadiusConvexity.lean](Papers/arxiv_2310_07616/SpectralRadiusConvexity.lean) proves at `d = 1`, `τ = π / 2` (in the branch `cos² τ < 4d / (d + 1)²`) that `r(D exp ((π/2) A)) = 1 ≠ √2` and `i` belongs to `spectrum ℂ` whereas `1 ± i` do not.
  - `Papers.arxiv_2310_07616.sourceClaim_proof_bound_counterexample` in [SpectralRadiusConvexity.lean](Papers/arxiv_2310_07616/SpectralRadiusConvexity.lean) proves for every `d > 0`, `d ≠ 1`, and `p ∈ (0, π / 4)` with `p < arccos (2 √d / (d + 1))` that `0 < g(p) < 1` and `deriv f (g(p)) < (1 + d) / (4 g(p))`.
- **Amended formalization**: `spectrum_complex_diag_mul_exp_smul_rot_real_branch`, `spectrum_complex_diag_mul_exp_smul_rot_imag_branch`, `matSpectralRadius_diag_mul_exp_smul_rot_of_le`, `matSpectralRadius_diag_mul_exp_smul_rot_of_lt`, `strongConvexOn_neg_matSpectralRadius_rot`, and `not_convexOn_matSpectralRadius_rot` in [SpectralRadiusConvexity.lean](Papers/arxiv_2310_07616/SpectralRadiusConvexity.lean).

## Source & Attribution

- **Title**: *On the spectral radius properties of a key matrix in periodic impulse control*
- **Author(s)**: Swati Patel, Patrick De Leenheer
- **Copyright**: Copyright © 2023 Swati Patel, Patrick De Leenheer (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.07616 (`arXiv:2310.07616v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Source coverage**: All formalizable definitions, propositions, lemmas, theorems, remarks, concrete examples, and soil-transmitted helminth (STH) model parameterizations appearing in the compiled manuscript `Manuscript_arXiv.tex` are formalized faithfully under `namespace Papers.arxiv_2310_07616`.
- **Source figures and formalization notes**: The auxiliary figure PDFs (`Figure_specrad.pdf`, `Figure_STH.pdf`) cited by the LaTeX manuscript are not distributed in the source archive. All concrete parameter matrices printed in the Figure 1 caption and Section 5.2.2 text are formalized and verified in Lean, whereas approximate numbers read visually from `Figure_STH.pdf` in Section 5.2.3 prose (such as "around every 40 days") are narrative estimates rather than symbolic theorems. Two source-text discrepancies in Section 2.1 and Section 3 are documented with compiling counterexamples and repaired proofs in `## Formalization Notes`.

## Module Map

| Module | Paper Sections | Key Contents |
|:--- |:--- |:--- |
| [ConvexAppendix.lean](Papers/arxiv_2310_07616/ConvexAppendix.lean) | §2.2 (Def 4), Appendix (Def 5, Thms 4–8) | Convexity, strict convexity, strong convexity (`x`, `x^4`), tangent-plane and Hessian criteria, pointwise suprema (`(x^2 - 1)/n` counterexample), minimizer uniqueness |
| [DiagonallySymmetrizable.lean](Papers/arxiv_2310_07616/DiagonallySymmetrizable.lean) | §2.2 (Defs 1–3, Prop 1, Cor 1) | Diagonally symmetrizable matrices, positivity reduction, detailed balance, sign symmetry, McKee–Smyth cycle characterization, tridiagonal corollary, openness of strict cooperativity/competitiveness, `2 × 2` and `3 × 3` genericity, spectral reality and `largestEigenvalue` |
| [SpectralRadius.lean](Papers/arxiv_2310_07616/SpectralRadius.lean) | §2.1, §3 (Rayleigh), §6 | Spectral radius, cyclic-product invariance `r(AB) = r(BA)`, Rayleigh quotient formula, Schur decay, impulsive trajectories, repaired `(τ + 1)`-periodic Floquet reformulation, monodromy matrix, and §2.1 interval-overlap witness |
| [NearZeroPerturbation.lean](Papers/arxiv_2310_07616/NearZeroPerturbation.lean) | §4 (Lemma `\ref{near-zero}`), §5.1, §5.2 | Implicit-function perturbation of the dominant eigenvalue near `τ = 0` with derivative `D_{kk} A_{kk}`, 1D population dynamics, two-class STH model and exact parameter verifications (`A₁, D₁`, `A₂, D₂`, `A₃, D₃`) |
| [SpectralRadiusConvexity.lean](Papers/arxiv_2310_07616/SpectralRadiusConvexity.lean) | §3 (Thm `\ref{main}`, Remark & Claim), §4 (Lemma `\ref{near-infinity}`), §6 | Ellipsoid Rayleigh quotient representation, global convexity and compact-interval strong convexity of `τ ↦ r(D exp (τ A))`, scalar-`D` special case, `±∞` asymptotics, `2 × 2` rotation counterexample with Section 3 formalization notes disproofs and amended Claim, triangular non-necessity counterexample |
| [StabilityAndApplications.lean](Papers/arxiv_2310_07616/StabilityAndApplications.lean) | §4 (Thm `\ref{main-stability}`, Remark, Lemma `\ref{all-neg}`, Thm `\ref{main-stability2}`, Fig. 1), §5.2.3 | Unique stability threshold `τ_s` and optimal period `τ_m` when `A_{kk} < 0`, strict increase and threshold when `A_{kk} > 0`, negative diagonal entries and strict decrease for stable systems, Figure 1 matrix behaviors, STH threshold/optimal-period theorems |
| [Papers/arxiv_2310_07616/](Papers/arxiv_2310_07616/) | Umbrella | Top-level module re-exporting all six submodules |

## Build & Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2310_07616'
lake exe axioms --module 'Papers.arxiv_2310_07616'
```
