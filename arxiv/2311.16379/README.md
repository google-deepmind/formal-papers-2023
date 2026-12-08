# Formalization of `arXiv:2311.16379`

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Enhanced Fractional Fourier Transform (FRFT) scheme based on closed Newton-Cotes rules*
- **Author(s)**: A. H. Nzokem
- **Copyright**: Copyright © 2025 A. H. Nzokem (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.16379 (`arXiv:2311.16379v3`); arXiv math.NA
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification

This Lean 4 formalization covers the compiled mathematical content of A. H. Nzokem, *"Enhanced Fractional Fourier Transform (FRFT) scheme based on closed Newton-Cotes rules"* (`arXiv:2311.16379`, compiled source `Enhanced_FRFT.tex`, dated `2025-04-13`; the duplicate subdirectory `Enhanced_FRFT/Enhanced_FRFT.tex` is uncompiled and excluded). Every compiled definition, equation `(1)`–`(39)`, Proposition 1.1–1.2, and parameter table (`Table 1`–`Table 3`) across Sections 2, 3, and 4 is formalized in `namespace Papers.arxiv_2311_16379` on shared `Mathlib`, `TauCeti`, and `PaperLib` carriers, with zero `sorry`s and **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) — no extra axioms or `megatheorem`s are used.

Where the literal printed equations or table entries in `Enhanced_FRFT.tex` exhibit sign, prefactor, phase, endpoint-indexing, sector-boundary, or rounding discrepancies, both an explicit counterexample theorem on canonical carriers and the sharp repaired theorem are formalized and proved; see [Formalization Notes](#formalization-notes) for exact equation references, `.tex` line numbers, and theorem names. Figures 1–5 in the source PDF are empirical approximation-error and probability-density plots and introduce no additional mathematical definitions or theorems.

## Module Architecture

### Paper Modules (`Papers.arxiv_2311_16379`)

- [`Papers/arxiv_2311_16379/`](Papers/arxiv_2311_16379/): Umbrella module re-exporting all seven paper modules below.
- [`Quadrature.lean`](Papers/arxiv_2311_16379/Quadrature.lean) (Section 2, Eqs. `(1)`–`(8)`, Propositions 1.1–1.2, Table 1): Panel nodes and Lagrange basis `paperPanelBasis`, panel integral identity `integral_eq_sum_panels`, exact weight monomial formula `prop1_2_weight_coeff`, Vandermonde system and uniqueness (`eqp111_vandermonde_system`, `eqp111_vandermonde_uniqueness`), refutation and `-`-sign repair of Proposition 1.1 (`prop1_1_literal_plus_false`, `prop1_1_repaired`, `prop1_1_error_bound`, `prop1_1_simpson`), and verification of Table 1 (`Q = 1..6` exact vs. `Q = 7..12` rounded discrepancies).
- [`CompositeFRFT.lean`](Papers/arxiv_2311_16379/CompositeFRFT.lean) (Section 3, Eqs. `(9)`–`(26)`): FRFT bridge `eq_l31_frft`, refutation and repair of `eq:l4` (`eq_l4_literal_false`, `eq_l4_repaired`), Bailey–Swarztrauber `2M` cyclic convolution and DFT factorization (`eq_l5_frftInput_eq`, `eq_l5_frftKernel_eq`, `eq_l6_bailey_swarztrauber`), DFT and non-weighted FRFT errata and repairs (`eq_l7_dft_literal_inv_false`, `eq_l7_dft_repaired`, `eq_l7_second_gamma_prefactor_false`, `nonWeightedFRFTSum_eq_frft`), `(Q + 1) × N` composite Fourier sum `compositeWeightedFT` linked to `Quadrature.compositeNewtonCotes`, double-FRFT decompositions and commutativity (`tildeF_QN_eq_tildeF_NQ`, `tildeF_QN_eq_tildeF_NQ_witness`), folded-weight length-`QN` repair (`eq_l11_length_QN_truncation_false`, `compositeWeightedFT_folded_eq_frft`), and `M * δ` phase repairs for `eq:l116` and `eq:l121`.
- [`VarianceGammaBessel.lean`](Papers/arxiv_2311_16379/VarianceGammaBessel.lean) (Section 4.1, Eqs. `(30)`–`(31)`): Boundary disproof at `z = exp(i π / 4)` (`not_integrableOn_bassetIntegrand_exp_pi_div_four`), integrability and analyticity of `bassetIntegral` on the open sector `|arg z| < π / 4` (`abs_arg_lt_pi_div_four_iff`, `analyticOnNhd_bassetIntegral`), analytic continuation identifying `Complex.besselK` with `bassetIntegral` (`complex_besselK_eq_basset_integral_of_abs_arg_lt`), and the modified Bessel ODE (`eq_l04a_bessel_ode`, `eq_l04a_basset_ode`).
- [`VarianceGammaDensity.lean`](Papers/arxiv_2311_16379/VarianceGammaDensity.lean) (Section 4.1, Eqs. `(27)`–`(29)`, `(32)`–`(34)`): Five-parameter `VGParams` and canonical 1D generalized asymmetric Laplace (`GAL`) law `vgMeasure` on `EuclideanSpace ℝ (Fin 1)`, Table 2 admissibility (`table2VG_isValid`, `table2VGStar_isValid`), exponent completion (`vg_exponent_completion`), Gamma-normal mixing to Bessel-`K` density equivalence (`vg_integral_eq_l03`, `vg_integral_eq_besselK_formula`, `vg_besselK_eq_bassetIntegral`, `vg_pdf_eq_gal_pdf`, `vgMeasure_eq_withDensity`), closed-form density at the mean (`vg_pdf_at_mu`), closed-form characteristic function (`vg_charFun_eq`, MCC bridge `vg_charFun_eq_pureJumpCharFun_vgLevyMeasure_mcc`), and Bochner Fourier inversion (`charFunDensity_vgMeasure_eq_vgDensityBessel`).
- [`VarianceGammaTable2.lean`](Papers/arxiv_2311_16379/VarianceGammaTable2.lean) (Section 4.1, Table 2): Rigorous hypergeometric/Beta-integral enclosures establishing `0.8540 < vgDensityAtMu table2VG < 0.8545` (disproving `0.8552` via `table2_vg_density_at_mu_ne_paper`) and confirming `|vgDensityAtMu table2VGStar - 2.5949| < 0.0005` (`table2_vgStar_density_at_mu_approx`).
- [`VarianceGamma.lean`](Papers/arxiv_2311_16379/VarianceGamma.lean) (Section 4.1, Eqs. `(35)`–`(37)`): Refutations and sharp repairs of the VG composite Newton–Cotes integral approximation `eq:l002`, non-weighted FRFT `eq:l003`, and double-FRFT `eq:l004` (`eq_l002_disproof`, `eq_l002_repair`, `eq_l002_folded_nodes_eq`, `eq_l003_disproof_N_vs_M`, `eq_l003_disproof_gamma_vs_beta`, `eq_l003_repair`, `eq_l004_disproof`, `eq_l004_repair`).
- [`TemperedStable.lean`](Papers/arxiv_2311_16379/TemperedStable.lean) (Section 4.2, Eqs. `(38)`–`(39)`, Table 3): Admissibility and regularity of Table 3 `GTS` / `GTS*` parameters (`table3GTS_isInterior`, `table3GTSStar_isInterior`, `gts_interior_activity_variation_moments`), refutation of literal `eq:l27` missing `i` (`eq_l27_literal_missing_i_false`, `eq_l27_table3GTS_false`, `eq_l27_table3GTSStar_false`), Hermitian symmetry repair (`eq_l27_repaired_hermitian`), independent subordinator decomposition (`gts_subordinator_decomposition`), marginal time-scaling to `t = 0.8` (`gtsMeasure_eq_scale_one`, `table3GTSStar_riskNeutral_hasPDF`), Bochner Fourier inversion (`gts_hasPDF_and_fourier_inversion`), and composite FRFT factorization (`gts_compositeFRFT_factorization`).

### Reusable Library Extensions

To support Section 2 and Section 3 on canonical shared types, the following paper-independent `PaperLib` modules were added alongside existing `PaperLib` special-function and Lévy-process modules (`ModifiedBessel.SecondKind`, `ComplexBesselK`, `GaussHypergeomSum`, `MultivariateAsymmetricLaplace`, `TemperedStable`, `GeneralizedTemperedStable.{Basic,CharExp,Tails}`) and `TauCeti.Analysis.Bochner.CharFun.Inversion`:

- [`PaperLib/NumericalAnalysis/FastFourier/DiscreteFractional.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumericalAnalysis/FastFourier/DiscreteFractional.lean) (`namespace FastFourier`): General complex fractional Fourier transform `FastFourier.frft`, chirp identity `frft_eq_chirp_sum`, Bailey–Swarztrauber `2M` cyclic convolution and `ZMod.dft` / `ZMod.dft.symm` algorithm (`frft_eq_chirp_mul_cyclicConv`, `frft_eq_chirp_mul_invDFT_dft`), and exact DFT bridges.
- [`PaperLib/NumericalAnalysis/Quadrature/NewtonCotesWeights.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumericalAnalysis/Quadrature/NewtonCotesWeights.lean) (`namespace Quadrature`): Closed Newton–Cotes Lagrange polynomials `newtonCotesPoly`, unnormalized weights `newtonCotesWeight`, Vandermonde uniqueness (`newtonCotesPoly_coeff_unique`), exact weights for `Q = 1..6`, composite rule `compositeNewtonCotes`, and exactness on polynomials of degree `≤ Q`.
- [`PaperLib/NumericalAnalysis/Quadrature/SteffensenKernel.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumericalAnalysis/Quadrature/SteffensenKernel.lean) (`namespace Quadrature`): Node polynomial `newtonCotesNodePoly` and Steffensen error kernel `newtonCotesErrorKernel`, symmetry, and positivity on `(0, Q)` for even `Q ≥ 2`.
- [`PaperLib/NumericalAnalysis/Quadrature/CompositeNewtonCotes.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumericalAnalysis/Quadrature/CompositeNewtonCotes.lean) (`namespace Quadrature`): Peano/Steffensen remainder theorem `exists_integral_sub_compositeNewtonCotes_eq`, `O(h^{Q+3})` error bound `abs_integral_sub_compositeNewtonCotes_le`, and Simpson error specialization `compositeNewtonCotes_two_error`.

## Formalization Notes

All items below refer to the compiled source `Enhanced_FRFT.tex` (`arXiv:2311.16379`, dated `2025-04-13`). Every counterexample and sharp repair theorem below lives in `namespace Papers.arxiv_2311_16379` and is verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Proposition 1.1 (`eqp10`, Eq. (6), `Enhanced_FRFT.tex:187–193`)

- **Source statement**: Eq. (6) writes a `+` sign before the Steffensen remainder term:
  `∫_a^b f(x) dx = ((b - a)/M) ∑_{p=0}^{M/Q-1} ∑_{j=0}^Q W_j f(x_{Qp+j}) + h^{Q+3} (N f^{(Q+2)}(η) / (Q+2)!) ∫_0^Q ∫_0^y ∏_{i=0}^Q (a - i) da dy`.
- **Discrepancy**: For every even `Q ≥ 2`, `∫_0^Q ∫_0^y ∏_{i=0}^Q (a - i) da dy > 0` (`Quadrature.integral_newtonCotesErrorKernel_pos`, equal to `4/15` at `Q = 2`), so the remainder carries a `-` sign.
- **Counterexample & standing non-vacuity**: `Papers.arxiv_2311_16379.prop1_1_literal_plus_false` (with joint standing-hypothesis witness `prop1_1_standing_nonvacuous`) refutes the literal `+`-sign universal statement at `Q = 2`, `N = 1`, `[a, b] = [0, 2]`, `f(x) = x^4`, where `∫_0^2 x^4 dx = 32/5`, the composite Simpson approximation is `20/3`, and `20/3 + 4/15 = 104/15 ≠ 32/5`.
- **Sharp repair**: `Papers.arxiv_2311_16379.prop1_1_repaired` (and `prop1_1_simpson`, `prop1_1_error_bound`).

### 2. Table 1 Weights (`tab1`, `Enhanced_FRFT.tex:216, 266–281`)

- **Source statement**: Line 216 states *"For `Q ≤ 13`, Table 1 provides the values of weights `{W_j}_{0 ≤ j ≤ Q}` in equation (7)"*, and Table 1 lists rational entries for `Q = 1..12`.
- **Discrepancies**:
  1. Table 1 stops at `Q = 12` rather than `Q = 13`.
  2. Rows `Q = 1..6` match exact closed Newton–Cotes weights (`table1_exact_one` through `table1_exact_six`), whereas rows `Q = 7..12` print low-denominator rational approximations whose row sums fail `∑_{j=0}^Q W_j = Q` and whose entries differ from `Quadrature.newtonCotesWeight Q j` (for example, `W_0` at `Q = 7` is printed as `108/355` rather than `5257/17280`).
- **Counterexamples**: `Papers.arxiv_2311_16379.table1_sum_ne_order`, `table1_exists_weight_ne`, and `table1_weight_zero_ne` (verified against exact rational values `newtonCotesWeight_seven_zero` through `newtonCotesWeight_twelve_zero`).
- **Sharp repair**: Exact symbolic weights `Quadrature.newtonCotesWeight Q j` for every `Q`, satisfying `Quadrature.sum_newtonCotesWeight` and `Papers.arxiv_2311_16379.prop1_2_weight_coeff`.

### 3. Eq. (10) (`eq:l4`, `Enhanced_FRFT.tex:303`)

- **Source statement**: The final equality in Eq. (10) prints `e^{-π i (k + s)^2} ∑_{j=0}^{M-1} y_j z_{k-j}`.
- **Discrepancy**: The discretization parameter `δ` is missing from the outer chirp exponent `e^{-π i (k + s)^2 δ}`.
- **Counterexample**: `Papers.arxiv_2311_16379.eq_l4_literal_false` at `M = 1`, `x = ![1]`, `k = 0`, `s = 1`, `δ = 1/2`.
- **Sharp repair**: `Papers.arxiv_2311_16379.eq_l4_repaired`.

### 4. First Eq. (12) (`eq:l7`, `Enhanced_FRFT.tex:324`)

- **Source statement**: `DFT_k(z) = ∑_{j=0}^{M-1} z_j e^{-(2π/M) j k}` and `DFT^{-1}_k(z) = (1/(M - 1)) ∑_{j=0}^{M-1} z_j e^{(2π/M) j k}`.
- **Discrepancy**: Both exponentials omit the imaginary unit `i`, and `DFT^{-1}` divides by `M - 1` rather than `M`.
- **Counterexample**: `Papers.arxiv_2311_16379.eq_l7_dft_literal_inv_false` at `M = 2` and `z = (1, 1)`.
- **Sharp repair**: `Papers.arxiv_2311_16379.eq_l7_dft_repaired` via `ZMod.dft`, `ZMod.dft.symm`, and `FastFourier.frft`.

### 5. Second Eq. (13) (`eq:l7`, `Enhanced_FRFT.tex:333, 339–341`)

- **Source statement**: Eq. (13) (which also reuses `\label{eq:l7}`) prints prefactor `γ / (2π)` in front of the non-weighted FRFT approximation `f̃(x_{k+s})`.
- **Discrepancy**: Because the integral `∫_{-a/2}^{a/2} F[f](y) e^{i x_{k+s} y} dy` is discretized at the input nodes `y_j` of step size `β = a/M`, the quadrature step size prefactor is `β / (2π)` rather than `γ / (2π)`.
- **Counterexample**: `Papers.arxiv_2311_16379.eq_l7_second_gamma_prefactor_false` (general mismatch whenever `β ≠ γ` with nonzero sum, plus compactly supported continuous witness `F(y) = max 0 (1 - |y|)` vanishing outside `(-1, 1)` at `M = 2`, `a = 2`, `β = 1`, `γ = 2`, `u = 1/2`).
- **Sharp repair**: `Papers.arxiv_2311_16379.nonWeightedFRFTSum_eq_frft`.

### 6. Endpoint Indexing & Phase Factors in Eq. (17) (`eq:l11`, `L374–378`), Eq. (21) (`eq:l116`, `L429`), and Eq. (26) (`eq:l121`, `L509`)

- **Discrepancy A (`0 ≤ j < Q` endpoint truncation)**: `Enhanced_FRFT.tex:378` (and prose at `L476`) indexes the `QN`-long sequence over `0 ≤ j < Q, 0 ≤ p < N`, dropping the panel right-endpoint index `j = Q` without folding shared panel-boundary weights `W_0 + W_Q` at interior knots `k = Qp` (`0 < p < N`).
  - **Counterexample**: `Papers.arxiv_2311_16379.eq_l11_length_QN_truncation_false` (`Q = 2, N = 2, β = 1/2, γ = 2π, l = f = s = 0` on compactly supported continuous `F(y) = max 0 (1 - |y|)` vanishing outside `(-1, 1)` with `F(y_{QN}) = F(1) = 0`, yielding `5/(12π)` vs. `1/(2π)`).
  - **Sharp repair**: `Papers.arxiv_2311_16379.compositeWeightedFT_folded_eq_frft` using `foldedWeight` on length `QN` under boundary vanishing `F(y_{QN}) = 0`.
- **Discrepancy B (`N δ` vs. `M δ` phase)**: Eq. (21) (`L429`) and Eq. (26) (`L509`) write `e^{-π i (j + Qp) N δ}` on the left-hand side instead of `e^{-π i (j + Qp) M δ}` (`M = Q N`).
  - **Counterexamples**: `Papers.arxiv_2311_16379.eq_l116_ndelta_false` and `eq_l121_ndelta_false` (`Q = 2, N = 1, δ = 1/2`).
  - **Sharp repairs**: `Papers.arxiv_2311_16379.eq_l116_repaired` and `eq_l121_repaired` (plus exact `(Q + 1) × N` identities `tildeF_QN_eq_compositeWeightedFT`, `tildeF_NQ_eq_compositeWeightedFT`, and `tildeF_QN_eq_tildeF_NQ`).

### 7. Eq. (30) (`eq:l04`, `Enhanced_FRFT.tex:564`)

- **Source statement**: The Basset integral representation for `k_α(z)` is stated for `|arg(z)| ≤ π / 4`.
- **Discrepancy**: On the boundary ray `|arg(z)| = π / 4` (e.g. `z = exp(i π / 4)`, where `z^2 = i` has `Re(z^2) = 0`), the integrand `exp(-t - z^2 / (4t)) t^{-(α+1)}` fails to be Lebesgue integrable near `t = 0^+` whenever `α ≥ 0`.
- **Counterexamples**: `Papers.arxiv_2311_16379.basset_boundary_point_props` and `not_integrableOn_bassetIntegrand_exp_pi_div_four`.
- **Sharp repair**: `Papers.arxiv_2311_16379.basset_integrableOn_of_abs_arg_lt` and `complex_besselK_eq_basset_integral_of_abs_arg_lt` on the open sector `|arg(z)| < π / 4`.

### 8. Section 4.1 Value `f(μ̂)` for Table 2 `VG` (`Enhanced_FRFT.tex:602`)

- **Source statement**: Line 602 reports `f(μ̂) ≈ 0.8552` for the `VG` parameter row of Table 2 (`L594`).
- **Discrepancy**: Exact evaluation of Eq. (33) (`vgDensityAtMu table2VG`) gives approximately `0.85427`, strictly inside `(0.8540, 0.8545)` and differing from `0.8552` by more than `0.0007`. (The `VG*` value `2.5949` in line 602 is confirmed within `0.0005` by `table2_vgStar_density_at_mu_approx`.)
- **Counterexamples**: `Papers.arxiv_2311_16379.table2_vg_density_at_mu_gt`, `table2_vg_density_at_mu_lt`, and `table2_vg_density_at_mu_ne_paper`.

### 9. Eqs. (35)–(37) (`eq:l002`–`eq:l004`, `Enhanced_FRFT.tex:615–617`)

- **Eq. (35) (`eq:l002`, `L615`)**: Prints prefactor `β / M` instead of `β / (2π)` (`eq_l002_disproof` at `Q = 2, N = 1, a = 2, γ = 1, k = 1` on compactly supported continuous `F(y) = max 0 (1 - |y|)` vanishing outside `(-1, 1)`, yielding `2/3` vs. `2/(3π)`; also `eq_l002_unfolded_drop_disproof` regarding unfolded `j < Q` truncation at `Q = 2, N = 2`). Repaired in `eq_l002_repair` and `eq_l002_folded_nodes_eq`.
- **Eq. (36) (`eq:l003`, `L616`)**: Prints prefactor `γ / (2π)` instead of `β / (2π)` and writes `N` instead of `M = Q N` in both phase exponents (`eq_l003_disproof_N_vs_M` at `Q = 2, N = 1, a = 2, γ = 1, k = 0` and `eq_l003_disproof_gamma_vs_beta` at `Q = 1, N = 2, a = 2, γ = 2, k = 1`, both on `F(y) = max 0 (1 - |y|)` vanishing outside `(-1, 1)`). Repaired in `eq_l003_repair`.
- **Eq. (37) (`eq:l004`, `L617`)**: Writes `-α_2` (`+δ`) instead of `α_2` (`-δ`), omits `+ s` from the outer chirp `Ql + f - M/2`, and inherits the `j < Q` truncation (`eq_l004_disproof`, `eq_l004_disproof_sign`, `eq_l004_disproof_truncation` at `Q = 2, N = 2, a = 2, γ = 2π, l = f = s = 0` with `F(y_{QN}) = 0`, and `eq_l004_disproof_shift`, all on compactly supported continuous `F(y) = max 0 (1 - |y|)` vanishing outside `(-1, 1)`). Repaired in `eq_l004_repair`.

### 10. Eq. (38) (`eq:l27`, `Enhanced_FRFT.tex:656`) and Section 4.2 Labeling Notes

- **Source statement**: Eq. (38) prints `(λ_- + ξ)^{β_-} - λ_-^{β_-}` in the negative-jump term of `Ψ(ξ)`.
- **Discrepancy**: The imaginary unit `i` is omitted from `(λ_- + i ξ)^{β_-} - λ_-^{β_-}`. For every interior parameter vector `p` (`GTSParameters.IsInterior`), the real part of the literal expression at `± λ_- / 2` is not even, violating Hermitian symmetry of both `Ψ` and `exp ∘ Ψ`, so `exp(literalGtsCharExp p)` cannot be the characteristic function of any probability measure on `ℝ`.
- **Counterexamples**: `Papers.arxiv_2311_16379.eq_l27_literal_missing_i_false`, `eq_l27_table3GTS_false`, and `eq_l27_table3GTSStar_false`.
- **Sharp repair**: `Papers.arxiv_2311_16379.eq_l27_repaired_hermitian` (using canonical `gtsCharExp`) and `gts_hasPDF_and_fourier_inversion`.
- **Minor cross-reference and tuple notes**: `Enhanced_FRFT.tex:654` writes four arguments `TS(β_+, α_+, λ_+, λ_-)` / `TS(β_-, α_-, λ_-, λ_-)`; `L659` calls the 6-tuple `(β_+, β_-, α_+, α_-, λ_+, λ_-)` seven parameters and `L659, L676` cite `"Table 2"` in place of `"Table 3"`; `L684` cites `(35)` in place of `(36)` for `f̄`; and `\label{fig21}`, `\label{fig23}` (`L442–536`) and `\label{fig52}` (`L700, L707`) are duplicated.
