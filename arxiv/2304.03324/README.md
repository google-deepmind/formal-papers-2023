# Functional Donoho–Stark–Elad–Bruckstein–Ricaud–Torrésani Uncertainty Principle

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of K. Mahesh Krishna, *Functional Donoho-Stark-Elad-Bruckstein-Ricaud-Torrésani Uncertainty Principle* (`arXiv:2304.03324v2`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Functional Donoho-Stark-Elad-Bruckstein-Ricaud-Torrésani Uncertainty Principle*
- **Author(s)**: K. Mahesh Krishna
- **Copyright**: Copyright © 2023 K. Mahesh Krishna (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.03324 (`arXiv:2304.03324v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

- **Theorem `\label{APP}` (`DONOHO-STARK.tex:127-136`, `arXiv:2304.03324v2`)**: The stated version of the Elad–Bruckstein synthesis uncertainty principle omits the nonzero condition `h ≠ 0` and writes `h = \theta_\tau^* u = \theta_\tau^* v` with `\theta_\tau^*` repeated in place of `\theta_\omega^* v`. Under this literal formulation, the lower bound fails both at `h = 0`, `u = v = 0` (`Papers.arxiv_2304_03324.app_verbatim_false_at_zero`, universal refutation `Papers.arxiv_2304_03324.not_app_verbatim`) and on nonzero vectors such as `h = u = v = e₀` for the standard and discrete Fourier orthonormal bases of `ℂ²` (`Papers.arxiv_2304_03324.app_verbatim_false_nonzero`, universal refutation `Papers.arxiv_2304_03324.not_app_verbatim_of_ne_zero`). In `Papers/arxiv_2304_03324/Applications.lean`, we prove these counterexamples under standard Lean axioms together with the sharp repaired statement assuming `h ≠ 0` and `h = \theta_\tau^* u = \theta_\omega^* v` (`Papers.arxiv_2304_03324.elad_bruckstein_synthesis_uncertainty`, `elad_bruckstein_synthesis_uncertainty_same_index`, and `elad_bruckstein_synthesis_uncertainty_fin_fun`), deduced from Theorem `\label{EB}` (`elad_bruckstein_uncertainty`).

## Scope & Overview

This formalization covers all definitions, theorems, and corollaries in `DONOHO-STARK.tex` (`arXiv:2304.03324v2`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Finite `p`-Schauder Frames (`Papers/arxiv_2304_03324/Defs.lean`)**:
   - `IsPSchauderFrame` (Definition `\label{PSF}`, lines 157–169): pairs `(f, τ)` with `f : ι → StrongDual 𝕜 X` and `τ : ι → X` satisfying `1 < p`, `‖x‖ ^ p = ∑ j : ι, ‖f j x‖ ^ p`, and `x = ∑ j : ι, f j x • τ j` for all `x : X`, together with `IsPSchauderFrame.finiteDimensional` and `IsPSchauderFrame.completeSpace`.
   - `analysisOp` (`θ_f : X →L[𝕜] PiLp (ENNReal.ofReal p) (fun _ : ι ↦ 𝕜)`), `isometry_analysisOp_iff_norm_rpow_eq_sum`, `stdBasisLp` (`δ_j`), `coordFunctionalLp` (`ζ_j`), `supportCard` (`‖θ_f x‖₀`), and `crossCoherence` (`max_{j, k} ‖f j (ω k)‖`, strictly positive for `x ≠ 0` by `IsPSchauderFrame.crossCoherence_pos`).

2. **Holub-Type Operator Characterization & Parseval Frame Bridges (`Papers/arxiv_2304_03324/Characterization.lean`)**:
   - `isPSchauderFrame_iff_exists_isometry_leftInverse` and `isPSchauderFrame_iff_exists_linear_isometry_leftInverse` (and `Fin n` specializations, Theorem `\label{THAFSCHAR}`, lines 175–181): `(f, τ)` is a `p`-Schauder frame (`1 < p`) if and only if `f j = ζ_j ∘ U` and `τ j = V δ_j` for linear (equivalently continuous linear) operators `U : X →ₗ[𝕜] PiLp (ENNReal.ofReal p) _` and `V : PiLp (ENNReal.ofReal p) _ →ₗ[𝕜] X` such that `V ∘ U = id` and `Isometry U`.
   - `isPSchauderFrame_of_isParseval` and `isPSchauderFrame_of_orthonormalBasis`: canonical embeddings of finite Parseval frames (`FiniteFrame.IsParseval`) and orthonormal bases (`OrthonormalBasis`) as `2`-Schauder frames via `parsevalDualFrame 𝕜 τ j = innerSL 𝕜 (τ j)`. (Mathlib's inner product `⟪τ j, h⟫_𝕜` is conjugate-linear in the first slot and linear in the second, matching the preprint's linear-first `⟨h, τ_j⟩` with identical support cardinalities and mutual coherence.)

3. **Main Uncertainty Principle & Classical Specializations (`Papers/arxiv_2304_03324/Uncertainty.lean`)**:
   - `functional_donoho_stark`, `functional_donoho_stark_fin`, and `functional_donoho_stark_conjExponent` (Theorem `\label{FDS}`, Equation `\label{FDSUNCE}`, lines 183–188): for two `p`-Schauder frames `(f, τ)` and `(g, ω)` (`1 < p`, Hölder conjugate exponent `q`) and any `x ≠ 0`,
     `1 / crossCoherence f ω ≤ ‖θ_f x‖₀^(1/p) * ‖θ_g x‖₀^(1/q)` and
     `1 / crossCoherence g τ ≤ ‖θ_g x‖₀^(1/p) * ‖θ_f x‖₀^(1/q)`.
   - `ricaud_torresani_uncertainty` and `ricaud_torresani_uncertainty_same_index` (Corollary at lines 224–236 and Theorem `\label{RT}`, lines 120–125): Ricaud–Torrésani uncertainty principle for finite Parseval frames on a Hilbert space, deduced directly from `functional_donoho_stark` at `p = q = 2`.
   - `elad_bruckstein_uncertainty`, `elad_bruckstein_uncertainty_fin`, and `elad_bruckstein_uncertainty_same_index` (Theorem `\label{EB}`, lines 113–118): Elad–Bruckstein uncertainty principle for finite orthonormal bases, deduced from `ricaud_torresani_uncertainty`.
   - `donoho_stark_uncertainty_zmod`, `donoho_stark_uncertainty`, and `donoho_stark_uncertainty_dft` (Theorem `\label{DS}`, Equation `\label{DSE}`, lines 103–108): Donoho–Stark uncertainty principle `d ≤ ‖h‖₀ * ‖ĥ‖₀ ≤ ((‖h‖₀ + ‖ĥ‖₀) / 2)^2` on `ℂ^d`, deduced from `elad_bruckstein_uncertainty` via the unitary discrete Fourier orthonormal basis.

4. **Synthesis Uncertainty for Orthonormal and `p`-Orthonormal Bases (`Papers/arxiv_2304_03324/Applications.lean`)**:
   - Repaired Theorem `\label{APP}` (`elad_bruckstein_synthesis_uncertainty`, `elad_bruckstein_synthesis_uncertainty_same_index`, `elad_bruckstein_synthesis_uncertainty_fin_fun`) and literal-statement disproofs (`app_verbatim_false_at_zero`, `app_verbatim_false_nonzero`, `not_app_verbatim`, `not_app_verbatim_of_ne_zero`), together with the non-vacuity witness `elad_bruckstein_synthesis_uncertainty_witness`.
   - Finite `p`-orthonormal bases (Definition `\label{PONB}`, lines 242–251) represented via the canonical shared carrier `NormedSpace.IsFinitePOrthonormalBasis` (`PaperLib.Analysis.PFrame.FiniteOrthonormal`), `p`-Schauder frame embedding (`isPSchauderFrame_of_isFinitePOrthonormalBasis`), synthesis operators `synthesisOp` (`θ_τ`) and `synthesisOpLp`, biorthogonal inversion `analysisOp_comp_synthesisOpLp_eq_id` (`θ_f θ_τ = I`), and the Banach-space synthesis uncertainty theorems (`pOrthonormalBasis_synthesis_uncertainty`, `pOrthonormalBasis_synthesis_uncertainty_fin`, `pOrthonormalBasis_synthesis_uncertainty_conjExponent`, `pOrthonormalBasis_synthesis_uncertainty_lp`, lines 252–280; with `Fin n` and general `[Fintype ι] [Fintype κ]` index sets replacing the stray index label `m` in line 259) plus a non-Hilbert (`p = 3 ≠ 2`) witness (`pOrthonormalBasis_synthesis_uncertainty_witness`).

5. **Additive Donoho–Stark & Tao Prime-Order Uncertainty Principles (`Papers/arxiv_2304_03324/PrimeUncertainty.lean`)**:
   - `donoho_stark_add_uncertainty_zmod`, `donoho_stark_add_uncertainty`, and `donoho_stark_add_uncertainty_dft` (Equation `\label{DSUPI}`, lines 283–286): `2 * Real.sqrt d ≤ ‖h‖₀ + ‖ĥ‖₀` for all `d : ℕ` and `h ≠ 0`.
   - `tao_uncertainty_zmod`, `tao_uncertainty_zmod_real`, `tao_uncertainty_dft_nat`, `tao_uncertainty_dft`, and `tao_uncertainty` (Theorem `(Tao Uncertainty Principle)`, lines 288–293): `2 * Real.sqrt p ≤ p + 1 ≤ ‖h‖₀ + ‖ĥ‖₀` for prime `p : ℕ` and nonzero `h`, transported from `ZMod.tao_uncertainty_prime` (`PaperLib.Analysis.Fourier.PrimeUncertainty`), together with the `p = 5` saturation witness `tao_uncertainty_witness_fin_five`. (Lines 294–297 pose an open problem on Banach-space analogues.)

6. **Non-Vacuity & Sharpness Witnesses (`Papers/arxiv_2304_03324/Examples.lean`)**:
   - `isPSchauderFrame_mercedesBenzFrame`, `norm_mercedesBenzFrame_zero_ne_one`, `mercedesBenz_and_basisFun_uncertainty`, and `mercedesBenz_concrete_uncertainty_witness`: genuinely non-orthonormal redundant `2`-Schauder frame of cardinality `3` in `ℝ²` paired with the standard basis of cardinality `2`.
   - `nonHilbert_three_schauder_frame_witness` and `redundant_three_schauder_frame_witness`: non-Hilbert `3`-Schauder frame witnesses on `ℓ³(Fin 3)` and on `ℓ³(Fin 2)` with unequal cardinalities (`n = 4 > dim = 2` paired with `m = 2`, `q = 3 / 2`).
   - `equality_witness_basisFun_zero`: concrete equality witness (`e₀ ∈ ℂ^d`, `1 * d = d`) addressing the open equality characterization question posed in Section 2 (`DONOHO-STARK.tex`, lines 238–240).

## Module Map

- `Papers/arxiv_2304_03324/`: root module importing all six submodules.
- `Papers/arxiv_2304_03324/Defs.lean`: `IsPSchauderFrame`, `analysisOp`, `stdBasisLp`, `coordFunctionalLp`, `supportCard`, and `crossCoherence`.
- `Papers/arxiv_2304_03324/Characterization.lean`: Holub-type characterization (`Theorem \label{THAFSCHAR}`) and Parseval frame / orthonormal basis bridges.
- `Papers/arxiv_2304_03324/Uncertainty.lean`: `functional_donoho_stark`, `ricaud_torresani_uncertainty`, `elad_bruckstein_uncertainty`, and `donoho_stark_uncertainty`.
- `Papers/arxiv_2304_03324/Applications.lean`: Theorem `\label{APP}` disproofs and repaired synthesis uncertainty principle, plus `Definition \label{PONB}` (`NormedSpace.IsFinitePOrthonormalBasis`) and Banach-space synthesis uncertainty.
- `Papers/arxiv_2304_03324/PrimeUncertainty.lean`: additive Donoho–Stark inequality and Tao's prime-order uncertainty principle.
- `Papers/arxiv_2304_03324/Examples.lean`: non-vacuity and sharpness witnesses.
