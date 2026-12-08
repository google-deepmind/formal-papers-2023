# A New ParaDiag Time-Parallel Time Integration Method (`arXiv:2304.12597`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Martin J. Gander and Davide Palitta, *A New ParaDiag Time-Parallel Time Integration Method* (`arXiv:2304.12597`, revised source `paper_revisionI.tex` dated 2024-03-06, published in *SIAM Journal on Scientific Computing*, DOI `10.1137/23m1568028`).

All declarations sit inside `namespace Papers.arxiv_2304_12597` and are verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no custom or external axiomatized pillars.

## Formalization Notes

This document records mathematical statement and proof discrepancies observed while formalizing Martin J. Gander and Davide Palitta, *A New ParaDiag Time-Parallel Time Integration Method* (`arXiv:2304.12597`, `paper_revisionI.tex`, dated 2024-03-06). Every numbered item below is paired with the repaired Lean theorem and a compiling counterexample satisfying all standing assumptions of the paper in `Papers/arxiv_2304_12597/ErrataWitnesses.lean` (or `Papers/arxiv_2304_12597/KrylovGalerkin.lean` for Section 3).

Theorem 3.1 (equation (3.6)) itself holds unconditionally for every symmetric positive definite `K`, `τ > 0`, and `ℓ ≥ 1`, and is proved directly via unitary diagonalization in `Papers/arxiv_2304_12597/InnerSpectral.lean`.

### Section 2: All-at-Once System

1. **Omitted `τ` on source terms in equation (2.2) (`paper_revisionI.tex`, line 218)**
   - **Printed formula**: `(I + τ K) U - U C₁ᵀ + U e_ℓ e₁ᵀ = [u₀ + f₁, ..., f_ℓ]`, omitting the time-step factor `τ` on `f₁, ..., f_ℓ` (contrast equation (1.2) at line 162 and equation (2.3) at line 229).
   - **Amended form**: `[u₀ + τ f₁, τ f₂, ..., τ f_ℓ]` (`beRhs u0 f τ`, `beAllAtOnce_circulant_rankOne`).
   - **Counterexample**: `erratum_sec2_discrete_prob_II_counterexample` (`n = 1, ℓ = 2, K = 1, τ = 2, u₀ = 0, f = 1`).

### Section 3: Krylov–Galerkin Projection & Algorithm 3.1

2. **Omitted `τ` on `t_{m+1,m}` in the shifted Arnoldi, Galerkin, and residual formulas (`paper_revisionI.tex`, lines 450, 458–459 equation (3.3), 468–470, 477 equation (3.4), 484 equation (3.5), 523, 526)**
   - **Printed formula**: Shifting `K V_m = V_m T_m + t_{m+1,m} v_{m+1} e_mᵀ` (equation (3.2)) to `(1 - π_i) I + τ K` omits the scaling factor `τ` on `t_{m+1,m}` (line 455 also prints `(1 - π_i I_m)` for `(1 - π_i) I_m`).
   - **Amended form**: Every appearance of `t_{m+1,m}` in the shifted Arnoldi, Galerkin, and residual formulas carries `τ` (`τ * t_sub` in `shifted_arnoldi_rel`, `shifted_arnoldi_inv_rel`, `fomReducedOp`, `fom_galerkin_iff`, `fom_residual_norm_eq_of_galerkin`).
   - **Counterexample**: `fom_tau_erratum_counterexample` (`KrylovGalerkin.lean`, `n = 2, m = 1, ℓ = 2, τ = 1/2`).

3. **Algorithm 3.1 index typo and omitted weights (`paper_revisionI.tex`, lines 523 and 526)**
   - **Printed formula**: Line 523 writes an undefined index `j` in `t_{m+1,j}` and `e_jᵀ` (also missing `τ`), and line 526 writes `|t_{m+1,m}| · ‖(I - V_m V_mᵀ) ∑_{i=1}^ℓ h_i e_mᵀ S_i y_m‖`, omitting `γ_i` (and `τ`) relative to equation (3.5) at line 484.
   - **Amended form**: Index `m`, weights `γ_i`, and factor `|τ * t_{m+1,m}|` (`fomGalerkinStep`, `fomGalerkinStep_of_dvd`).
   - **Counterexample**: `fom_galerkin_fin_two_witness` (`KrylovGalerkin.lean`, `n = 2, m = 1, ℓ = 2, τ = 1`) proves the unweighted norm strictly disagrees with `‖r_m‖`.

### Section 4: `α`-Acceleration

4. **Omitted leading minus sign in `vec(U₂)` (`paper_revisionI.tex`, line 673)**
   - **Printed formula**: Line 673 writes `vec(U₂) = α^{1/ℓ} (D_α⁻¹ F⁻¹ ⊗ I) P⁻¹ M (I + α^{1/ℓ} Nᵀ P⁻¹ M)⁻¹ Nᵀ P⁻¹ vec(...)` with a `+` sign, conflicting with equation (4.2) (line 664), Algorithm 4.1 line 10 (line 747), and line 1208.
   - **Amended form**: `alphaU2 W α = -(α^{1/ℓ} • (W * (fourierMat ℓ)⁻¹ᵀ * (alphaScaleDiagC ℓ α)⁻¹))` (`alpha_beAllAtOnce_smw_U`).
   - **Counterexample**: `erratum_sec4_u2_sign_counterexample` (`n = 1, ℓ = 2, K = 1, τ = 1, α = 1/4`) verifies `U₁ + U₂` solves the system while `U₁ - U₂` does not.

5. **Unscaled `π_i` in equation (4.3) (`paper_revisionI.tex`, line 685)**
   - **Printed formula**: Line 685 writes `I + α^{1/ℓ} ∑_{i=1}^ℓ γ_i ((1 - π_i) I_{\bar n} + τ K)⁻¹` while referencing Section 2 notation where `π_i` denotes the unscaled circulant eigenvalues (`α^{1/ℓ} π_i` is explicitly constructed in Algorithm 4.1 line 1, line 719).
   - **Amended form**: `alphaInnerOperator` uses `alphaEig ℓ α i = α^{1/ℓ} π_i` inside `alphaShiftedBlock`.
   - **Counterexample**: `erratum_sec4_innersystem_alpha_counterexample` (`ℓ = 2, n = 1, K = 1, τ = 1, α = 1/4`, yielding `7/6 ≠ 16/15`).

### Section 5: Higher-Order BDFs

6. **Row 2 entry of `\boldsymbol{α}_s` (`paper_revisionI.tex`, line 834)**
   - **Printed formula**: The second row of `\boldsymbol{α}_s` ends with `α₁` instead of `α₂` (the general `(i, k)` entry for `i ≤ k` in 0-based indexing is `α_{s + i - k}`).
   - **Amended form**: `bdfAlphaMat s α i k = if i ≤ k then α (s + i - k) else 0`.
   - **Counterexample**: `erratum_sec5_bdfAlphaMat_row2_counterexample` (`s = 3, ℓ = 4` for BDF3).

7. **Implicit step-count restriction `s ≤ ℓ` in `Σ_s = C_s - E_{top} \boldsymbol{α}_s E_{bot}ᵀ` (`paper_revisionI.tex`, line 832)**
   - **Printed formula**: Written without stating `s ≤ ℓ`; when `s > ℓ`, powers `C₁^m` with `m > ℓ` wrap around into entries absent from `Σ_s`.
   - **Amended form**: Explicit hypothesis `s ≤ ℓ` in `bdfSubdiagOp_eq_circulant_sub` (which holds for all `s ≤ ℓ`, including `s = ℓ`).
   - **Counterexample**: `erratum_sec5_bdfSubdiag_gt_counterexample` (`s = 3, ℓ = 2`, entry `(0, 1)` gives `0 ≠ 2/11`).

8. **Inverted DFT order in `C_s := F Π_s F⁻¹` (`paper_revisionI.tex`, line 844)**
   - **Printed formula**: Writes `C_s := F Π_s F⁻¹` (compare Section 2 at line 223, where `Π₁ = F C₁ F⁻¹`).
   - **Amended form**: `Π_s = F C_s F⁻¹` and `C_s = F⁻¹ Π_s F` (`fourierMat_mul_bdfCirculantOp_mul_inv`, `bdfCirculantOp_eq_inv_fourierMat_mul`).
   - **Counterexample**: `erratum_sec5_dft_order_counterexample` (`ℓ = 3, s = 1`).

9. **Missing transpose on `\boldsymbol{α}_s` in `γ^{(i)}` (and omitted `⊗ I_{\bar n}` in `N`) (`paper_revisionI.tex`, lines 846 and 867)**
   - **Printed formula**: Line 846 writes `N := F⁻ᵀ [e_{ℓ-s+1}, ..., e_ℓ] \boldsymbol{α}_sᵀ` without `⊗ I_{\bar n}`, and line 867 writes `F⁻ᵀ [e_{ℓ-s+1}, ..., e_ℓ] \boldsymbol{α}_s e_i` omitting the transpose on `\boldsymbol{α}_s` (contrast lines 846 and 853).
   - **Amended form**: `bdfN` includes `⊗ I_{\bar n}` and `bdfGamma` uses `(bdfAlphaMat s α)ᵀ`.
   - **Counterexample**: `erratum_sec5_gamma_missing_transpose_counterexample` (`s = 2, ℓ = 3`).

10. **Dimension and `τ β` typos in equation (5.6) and Proposition 5.1 (`paper_revisionI.tex`, lines 925, 942–943, and Proposition 5.1 at lines 954–994)**
    - **Printed formula**: Line 925 writes `ℝ^{n × sm}` for `ℝ^{\bar n × sm}`. Lines 942–943 (equation (5.6)) and line 957 write `I_m` instead of `I_{sm}` in `((1 - π_i) I_{sm} + τ β T_m)⁻¹` and omit the scalar factor `τ β` on `t_{m+1,m}`. In Proposition 5.1 (lines 954–994), `V₁` is written for the first block `𝒱₁ ∈ ℝ^{\bar n × s}`, `\mathcal{T}_m` and `\mathcal{S}_m` are written in `ℝ^{ms × ms}` with `I_{sm}` (whereas `(I_s ⊗ V_m)` has `s² m` columns, so `\mathcal{T}_m ∈ ℝ^{s²m × s²m}`, `\mathcal{S}_m ∈ ℝ^{s \bar n × s²m}`, and the identity block is `I_{s²m}`), `(e₁ ⊗ I_s) β` lacks vectorization `vec(...)` (matching `y_m ∈ ℝ^{s²m}` and `B^{(s)} = 𝒱₁ \hat{β}`), and line 981 writes `r_m ⊥ \mathcal{K}_m^□` for `(I_s ⊗ V_mᵀ) r_m = 0`.
    - **Amended form**: `blockShiftedArnoldi_inv`, `blockProjT_m`, `blockProjS_m`, `blockProj_residual_eq`, `blockProj_galerkin_iff`, and `blockProj_residual_norm_eq_of_galerkin` (`HigherOrderBDF.lean`).
    - **Counterexample**: `erratum_sec5_blockshifted_tau_beta_counterexample` (`n = 4, s = 2, m = 1, ℓ = 2, τ = 1/2, β = 2/3` on `heat2DKFin 2`).

### Appendix: Intermediate Proof Steps of Theorem 3.1

While Theorem 3.1 (equation (3.6)) is unconditionally true, the Appendix proof (`paper_revisionI.tex`, lines 1465–1617) contains notation slips—lines 1491–1497 write `(1/ℓ) [1, π₁, ..., π_ℓ]ᵀ` (prepending an extra `1` to `[π₁, ..., π_ℓ]`, whereas `inv_transpose_fourierMat_mulVec_single_last` gives `γ_i = π_i / ℓ` on `Fin ℓ`), and lines 1507, 1514, 1595–1598, and 1605–1608 write `z ∈ ℂ^ℓ` for `z ∈ ℂ^{\bar n}`—together with three false intermediate inequalities:

11. **Rayleigh-quotient real-part minimum identity (`paper_revisionI.tex`, lines 1514–1515)**
    - **Printed formula**: Claims `min_{‖z‖=1} Re(z^* J_ℓ z) = 1 + (1/ℓ) ∑_{i=1}^ℓ Re(π_i) / (1 - Re(π_i) + τ λ_max(K))`. At `n = 1, K = [1], τ = 1, ℓ = 3`, `J₃ = (8/7) I₁` gives `Re(z^* J₃ z) = 8/7`, while the right-hand sum equals `6/5`.
    - **Counterexample**: `erratum_appendix_re_inv_formula_counterexample`.

12. **Weight lower bound (`paper_revisionI.tex`, lines 1556 and 1573)**
    - **Printed formula**: Claims `min_{j ∈ 𝔍} \hat{w}(π_j) ≥ 1 / (ℓ τ λ_max(K))`, where `\hat{w}(π_j) = 1 / (ℓ (1 - Re(π_j) + τ λ_max(K)))` and `𝔍 = {j : Re(π_j) ≥ 0}`. Whenever `𝔍` contains an index `j` with `0 ≤ Re(π_j) < 1` (e.g., `j = 1` at `ℓ = 4`, where `Re(π₁) = 0`), `1 - Re(π_j) > 0` implies `1 / (ℓ (1 - Re(π_j) + τ λ_max(K))) < 1 / (ℓ τ λ_max(K))`.
    - **Counterexample**: `erratum_appendix_w_hat_min_bound_counterexample` (`ℓ = 4, τ = 1, λ_max = 1`).

13. **Denominator lower bound and intermediate `κ(J_ℓ)` inequality (`paper_revisionI.tex`, lines 1604–1609)**
    - **Printed formula**: Estimates `1 + |∑_{i=1}^ℓ γ_i z^* ((1 - π_i) I_{\bar n} + τ K)⁻¹ z| ≥ 1 + ℓ min_i |z^* ((1 - π_i) I_{\bar n} + τ K)⁻¹ z|` (omitting cancellation in `∑ γ_i ...` and replacing `|γ_i| = 1/ℓ` by `1`) and concludes `κ(J_ℓ) ≤ (1 + 1/(τ λ_min(K))) / (1 + ℓ / (2 + τ λ_max(K)))`. Both inequalities fail even for `n = 1, K = [1], τ = 1`: at `ℓ = 2`, the denominator bound asserts `4/3 ≥ 5/3`; at `ℓ = 4`, `κ(J₄) = 1` exceeds `(1 + 1) / (1 + 4/3) = 6/7`.
    - **Counterexample**: `erratum_appendix_denom_sum_lower_bound_counterexample` and `erratum_appendix_cond_ratio_step_counterexample` (while Theorem 3.1 itself is proved soundly in `InnerSpectral.lean` via the diagonalizing unitary transform and Bernoulli's inequality).

## Source & Attribution

- **Title**: *A New ParaDiag Time-Parallel Time Integration Method*
- **Author(s)**: Martin J. Gander, Davide Palitta
- **Copyright**: Copyright © 2023 Martin J. Gander, Davide Palitta (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.12597 (`arXiv:2304.12597v2`, `paper_revisionI.tex`, dated 2024-03-06); DOI: https://doi.org/10.1137/23m1568028; *SIAM Journal on Scientific Computing*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Summary

This formalization covers all analytical results, algebraic decompositions, algorithms, spectral bounds, and higher-order extensions in Sections 1–5, Section 6.1, Section 6.2 (`U = U₁ + U₂` and `O(α)` residual scaling), and the Appendix of `paper_revisionI.tex`:

1. **Unnormalized DFT & Resolvent Calculus (`FourierDFT.lean`)**: unnormalized discrete Fourier matrix `F = √ℓ · dftMatrix ℓ`, exact inverse `F⁻¹ = ℓ⁻¹ • Fᴴ`, diagonalization of cyclic shifts `C₁` and circulant polynomials `C_s`, and the roots-of-unity partial-fraction identity `1 + ∑ γ_i / (1 - π_i + x) = 1 + 1 / ((1 + x)^ℓ - 1)` for `x > 0`.
2. **All-at-Once Backward Euler & SMW Reduction (`ParaDiagSMW.lean`)**: `Σ₁ = C₁ - e₀ e_{ℓ-1}ᵀ` splitting, Kronecker equivalence `(P + M Nᵀ) vec(U Fᵀ) = vec(R Fᵀ)`, Woodbury capacitance reduction `J_ℓ = I + ∑ γ_i ((1 - π_i) I + τ K)⁻¹`, Algorithm 2.1 exactness/uniqueness (`paradiag_smw_exact`, `paradiag_smw_exact_real`), and the rank-one residual identity `paradiag_smw_residual`.
3. **Inner-Operator Spectrum & 2D Heat Equation (`InnerSpectral.lean`)**: unitary diagonalization of `J_ℓ`, real symmetric positive definiteness (`innerOperatorReal_posDef`), exact spectrum and extremal eigenvalues `1 + 1 / ((1 + τ λ_{max/min}(K))^ℓ - 1)`, Theorem 3.1 condition bound `κ(J_ℓ) ≤ 1 + 1 / (τ λ_min(K))` proved directly under standard Lean axioms, and Section 6.1 2D Dirichlet Laplacian stiffness matrix `heat2DK` / `heat2DKFin`.
4. **FOM-like Krylov–Galerkin Method (`KrylovGalerkin.lean`)**: polynomial Krylov subspace `paradiagKrylovSubspace`, shifted Arnoldi identity (with the repaired `τ` factor on `t_{m+1,m}`), Galerkin reduction (equation (3.4)), residual norm (equation (3.5)), `J_ℓ`-energy-norm optimality via Ritz projection for SPD `K`, and Algorithm 3.1 (`fomGalerkinStep`, `fomGalerkinApprox`).
5. **`α`-Acceleration (`AlphaAcceleration.lean`)**: `α`-circulant split `Σ₁ = C_α - α e₀ e_{ℓ-1}ᵀ`, scaled DFT diagonalization `C_α = D_α⁻¹ F⁻¹ Π_α F D_α`, exact Euclidean condition number `κ₂(F D_α) = α^{1/ℓ - 1}` for `0 < α ≤ 1`, `O(α)` residual scaling of `U₁`, and Algorithm 4.1 exactness/uniqueness (`alpha_paradiag_exact`, `alpha_paradiag_exact_real`).
6. **Higher-Order BDFs (`HigherOrderBDF.lean`)**: Table 5.1 coefficients (`1 ≤ s ≤ 6`) matched to `LinearMultistep`, repaired rank-`s` splitting `Σ_s = C_s - E_top α_s E_botᵀ` (`s ≤ ℓ`), Kronecker SMW reduction for `J_ℓ^{(s)}`, block shifted Arnoldi relation, and the repaired block Galerkin projection Proposition 5.1.
7. **Non-Vacuity Witnesses & Formalization Notes Counterexamples (`ErrataWitnesses.lean`, `KrylovGalerkin.lean`)**: joint-hypothesis witnesses on the non-diagonal `4 × 4` 2D Dirichlet Laplacian `heat2DKFin 2` (for both backward Euler and BDF2) and compiling counterexamples for the mathematical discrepancies documented in `## Formalization Notes`.

**Outside formal theorem scope**: Empirical numerical experiments, finite-precision MATLAB iteration/loop counts, and plotted convergence curves in Section 6 (Tables 6.1–6.3, Figure 6.1, and the finite-difference advection-diffusion numerical test (6.2)) are experimental measurements rather than mathematical theorems; exact algebraic identities referenced in Section 6.1–6.2 are proved in `InnerSpectral.lean` and `AlphaAcceleration.lean`.

## Module Map

- `Papers/arxiv_2304_12597/`: root umbrella importing all modules below.
- `Papers/arxiv_2304_12597/FourierDFT.lean`: DFT identities, circulant diagonalization, and roots-of-unity resolvent identities.
- `Papers/arxiv_2304_12597/ParaDiagSMW.lean`: Sections 1–2 backward Euler all-at-once system, SMW reduction, and Algorithm 2.1.
- `Papers/arxiv_2304_12597/InnerSpectral.lean`: Theorem 3.1, spectral bounds on `J_ℓ`, and Section 6.1 2D Dirichlet heat-equation application.
- `Papers/arxiv_2304_12597/KrylovGalerkin.lean`: Section 3 Krylov–Galerkin projection, `J_ℓ`-energy-norm optimality, Algorithm 3.1, and Section 3 counterexamples.
- `Papers/arxiv_2304_12597/AlphaAcceleration.lean`: Section 4 `α`-circulant acceleration, conditioning of `F D_α`, `O(α)` residual scaling, and Algorithm 4.1.
- `Papers/arxiv_2304_12597/HigherOrderBDF.lean`: Section 5 BDF1–BDF6 formulations, SMW reduction, and block shifted Arnoldi Galerkin projection (Proposition 5.1).
- `Papers/arxiv_2304_12597/ErrataWitnesses.lean`: `heat2DKFin 2` non-vacuity witnesses and compiling formalization notes counterexamples for Sections 2, 4, 5, and the Appendix.
