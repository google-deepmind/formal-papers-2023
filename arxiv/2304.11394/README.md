# Formalization of *Spin Statistics and Field Equations for any Spin*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Spin Statistics and Field Equations for any Spin*
- **Author(s)**: Zixuan Feng
- **Copyright**: Copyright © 2023 Zixuan Feng (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.11394 (`arXiv:2304.11394v1`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory formalizes Zixuan Feng, *Spin Statistics and Field Equations for any Spin*
(`arXiv:2304.11394v1`, compiled source `main.tex`) in Lean 4 inside
`namespace Papers.arxiv_2304_11394`, exported via `Papers/arxiv_2304_11394/`.

- **Axioms**: Every theorem in this formalization is proved under standard Lean axioms (`propext`,
  `Classical.choice`, `Quot.sound`), with zero additional axioms (see [Axioms](#axioms)).
- **Carriers**: Built on canonical `Mathlib` and `TauCeti` carriers (`TauCeti.minkowskiDual 3`,
  `TauCeti.pauli`, `TauCeti.SU2`, `TauCeti.SU2.symPower`, `TauCeti.SU2.weightBasis`,
  `TauCeti.SU2.isIrreducible_symPower`, `TauCeti.SU2.nonempty_clebschGordanEquiv`,
  `Matrix.SpecialLinearGroup (Fin 2) ℂ`, `SymmetricAlgebra ℂ H`, `ExteriorAlgebra ℂ H`,
  `MeasureTheory.Lp ℂ 2`, `PiLp 2`, `MvPolynomial (Fin 4) ℂ`, `MvPolynomial (Fin 3) ℂ`,
  `SchwartzMap` on `EuclideanSpace ℝ (Fin 3)` and `EuclideanSpace ℝ (Fin 4)`, and `deriv` /
  `ContDiff`).
- **Quantum fields & field equations**: `FockAlgebra.lean`, `FockFreeField.lean`, `PauliJordan.lean`,
  `EqualTimeLimit.lean`, and `SpinStatistics.lean` realize massive free fields on concrete
  bosonic/fermionic Fock space and verify Axiom 1 (Poincaré covariance), Axiom 2 (spacelike
  vanishing of the graded commutator), Theorem 3.2 (spin-statistics), and distributional operator
  field equations; `FieldEquations.lean`, `ExamplesWeylDirac.lean`, and `ExamplesProca.lean` also
  prove the coordinate-space PDEs for classical modes and finite wavepackets.
- **Source discrepancies**: Seven minor repairable discrepancies in `arXiv:2304.11394v1` (sign,
  normalization, and omitted-hypothesis issues in `L405`, `L579`, `L678–L679`, `L903`/`L934`/`L945`,
  `L1082–L1092`, `L1153`, and `L1195`) are accompanied by formal counterexamples in `Errata.lean`
  and `ExamplesProca.lean`, together with repaired statements and full proofs of all downstream
  results; see [Formalization Notes](#formalization-notes).
- **Concluding remarks**: Section 5 (`Conclusions`, `L1238–L1249`) is an informal summary and
  outlook mentioning future directions (explicit `ξ_K^{ABCD}` formulas, massless limit, and
  Rarita–Schwinger equations) with no new theorem statements.

## Module Architecture

| Module | Paper Coverage (`main.tex`) | Key Declarations (`Papers.arxiv_2304_11394.*`) |
|---|---|---|
| `FockAlgebra.lean` | Sec. 1 (`L148–L230`) | `gradedBracket`, `FockSpace`, `FockAlg`, `fockSign`, `isBosonOf`, `fockCreate`, `fockAnnihilate`, `gradedBracket_fockCreate_fockCreate`, `gradedBracket_fockAnnihilate_fockCreate`, `fockEquivUnit`, `nontrivial_fockAlg` |
| `Spacetime.lean` | Preliminaries (`L148–L220`, `L607–L620`) | `minkowskiMetric`, `OnMassShell`, `massShellVec`, `lorentzMatrix`, `pureBoost`, `wignerRotation`, `exists_lorentz_time_eq_zero_of_spacelike` |
| `SL2CRep.lean` | Preliminaries & Sec. 2–4 (`L275–L314`, `L884–L915`) | `repSpin`, `repSpinMatrix`, `repABMatrix`, `repABMatrix_toSL_unitary`, `swapIntertwiner`, `repABMatrix_conjTransposeInvSL_mul_swapIntertwiner`, `IsClebschGordanHalfInt`, `IsAdmissibleGammaDegree` |
| `GammaTensors.lean` | Sec. 2.1–2.2 (`L270–L425`) | `IsSymmetricTensor`, `IsMinkowskiTraceless`, `IsSpinSumCovariantTensor`, `IsGeneralizedGammaMatrix`, `evalCovariantPoly`, `sigma4Gamma`, `sigmaBar4Gamma`, `lorentzGenHalfZero_sesquilinear_sigma4` |
| `GammaBasis.lean` | Sec. 2.1 & Sec. 3 (`L305–L350`, `L557–L574`) | `gammaMatrix`, `isGeneralizedGammaMatrix_gammaMatrix`, `gammaMatrix_rest_ne_zero`, `su2InvariantMatrices`, `linearIndependent_gammaMatrix_rest`, `finrank_su2InvariantMatrices`, `span_gammaMatrix_rest_eq_su2InvariantMatrices`, `exists_unique_su2Invariant_expansion` |
| `CausalityAnalysis.lean` | Sec. 3 (`L623–L648`) | `massShellPolyEven`, `massShellPolyOdd`, `eval_eq_massShellPolyEven_add_two_mul_energy_mul_odd`, `parity_massShellPolyEven`, `parity_massShellPolyOdd`, `equalTimeCommutatorDist`, `equalTimeCommutatorDist_iff` |
| `SpinSum.lean` | Sec. 1 & Sec. 3 (`L173–L220`, `L430–L585`) | `IsRestIntertwiner`, `IsIsometricRestIntertwiner`, `exists_isometricRestIntertwiner`, `conjRestIntertwinerOf`, `boostedU`, `boostedV`, `spinSum`, `spinSum_lorentzMatrix`, `spinSumPoly`, `exists_spinSum_mvPolynomial` (Thm. 3.1), `exists_entry_massShellPolyEven_spinSumPoly_ne_zero` |
| `LorentzMeasure.lean` | Sec. 1 & Sec. 3 (`L162–L203`, `L607–L620`) | `spatialPosWavePairing`, `spatialNegWavePairing`, `spacetimePosWavePairing`, `spacetimeNegWavePairing`, `exists_bound_boostedU`, `memLp_boostedU_mul_spacetimePosWavePairing`, `integrable_boostedU_mul_conjTranspose_mul_spacetimeWavePairing`, `massShellBoostMap`, `det_fderiv_massShellBoostMap`, `integral_massShell_lorentzInv`, `eLpNorm_sqrt_jac_comp_massShellBoostMap` |
| `PauliJordanKernel.lean` | Sec. 1 & Sec. 3 (`L148–L212`, `L607–L642`) | `exists_su2_mulVec_spatial_eq_norm_e3`, `exists_su2_lorentzMatrix_spacelike_e3`, `pauliJordanPos`, `pauliJordanNeg`, `pauliJordan`, `poincareSchwartz`, `pauliJordan_poincare`, `schwartzEvalAdjDiffOp`, `tsupport_schwartzEvalAdjDiffOp_subset`, `spacetimePosWavePairing_schwartzEvalAdjDiffOp` |
| `PauliJordan.lean` | Sec. 3 (`L607–L642`) | `pauliJordan_eq_zero_of_spacelike` |
| `FieldEquations.lean` | Sec. 4.1 (`L749–L958`) | `twistedSpinSum` (Def. 4.1), `twistedSpinSum_lorentzMatrix` (Prop. 4.1), `twistedSpinSumPoly`, `exists_twistedSpinSum_mvPolynomial` (Thm. 4.1), `partialDeriv`, `covMomentumOp`, `evalDiffOp`, `evalMatrixDiffOp`, `field_equation_general` (Thm. 4.2), `field_equation_packet`, `kleinGordonPoly`, `evalDiffOp_mul_kleinGordonPoly_freeFieldMode`, `exists_unit_phase_swapIntertwiner_mul`, `twistedSpinSum_eq_phase_mul_spinSum_mul_swap` (repaired Prop. 4.2), `field_equation_via_spinSum` (repaired Thm. 4.3) |
| `FockFreeField.lean` | Sec. 1, Sec. 3 & Sec. 4.1 (`L148–L230`, `L847–L958`) | `OneParticleSpace`, `poincareOneParticleIso`, `poincareFockRep`, `lorentzFockRep`, `fockFreeField`, `fockFreeFieldAdjoint`, `fockFreeField_poincare`, `gradedBracket_fockFreeField_fockFreeFieldAdjoint_eq_pauliJordan`, `gradedBracket_fockFreeField_fockFreeFieldAdjoint_eq_zero_of_spacelike`, `distEvalMatrixDiffOp`, `fockFreeField_field_equation_general`, `fockFreeField_field_equation_via_spinSum`, `fockFreeField_kleinGordon` |
| `EqualTimeLimit.lean` | Sec. 3 (`L634–L648`) | `tensorSchwartz`, `spacetimePosWavePairing_tensorSchwartz`, `spacetimeNegWavePairing_tensorSchwartz`, `isSpacelike_tensorSchwartz_bump`, `integrable_fieldCommutatorEqualTimeDist`, `tendsto_fockCommutator_equalTime`, `spatialRescaleSchwartz`, `fieldCommutatorEqualTimeIntegral_eq_equalTimeCommutatorDist` |
| `SpinStatistics.lean` | Sec. 1 & Sec. 3 (`L148–L230`, `L604–L707`) | `IsLorentzCovariantField`, `IsPoincareCovariantField`, `lemma_3_1_equal_time_sufficient` (Lemma 3.1), `SatisfiesMicroscopicCausality` (Axiom 2), `fieldCommutatorEqualTimeDist`, `satisfiesEqualTimeCausality_iff`, `satisfiesMicroscopicCausality_iff`, `spin_statistics_theorem` (repaired Thm. 3.2), `spin_statistics_theorem_all_reps`, `example_massive_scalar_boson`, `example_massive_vector_boson_spin0`, `example_massive_vector_boson_spin1`, `example_massive_weyl_left_fermion`, `example_massive_weyl_right_fermion`, `canonical_normalization_satisfiesMicroscopicCausality`, `exists_causal_canonical_family` |
| `ExamplesWeylDirac.lean` | Sec. 4.2, Ex. 1 (`L985–L1054`, `L1241`) | `uHalfZero`, `uZeroHalf`, `spinSum_uHalfZero_uHalfZero`, `spinSum_uZeroHalf_uZeroHalf`, `spinSum_uHalfZero_uZeroHalf`, `spinSum_uZeroHalf_uHalfZero`, `weyl_trivial_eq_left`, `weyl_trivial_eq_right`, `massive_weyl_eq_left`, `massive_weyl_eq_right`, `diracGammaWeyl`, `diracGammaWeyl_anticomm`, `massive_dirac_eq` |
| `ExamplesProca.lean` | Sec. 4.2, Ex. 2 (`L1069–L1199`) | `vecToHalfHalf`, `halfHalfToVec`, `repABMatrix_one_one_intertwines_lorentzMatrix`, `spin1Jz`, `spin1JPlus`, `spin1JMinus`, `vecJz`, `vecJPlus`, `vecJMinus`, `uVec0`, `erratum_spin1_ladder_inconsistent`, `vecGamma2`, `vecGamma2_symm`, `vecGamma2_traceless`, `vecGamma2_covariant`, `vecSpinSumPoly_on_massShell`, `proca_lorenz_of_field_eq_and_kg`, `proca_iff_kg_and_lorenz` |
| `Errata.lean` | Verified source discrepancies (`L405`, `L579`, `L678–L679`, `L903`/`L934`/`L945`, `L1153`, `L1195`) | `erratum_lie_algebra_commutator_sigma4`, `erratum_spinSum_formula_missing_sign`, `erratum_spin_statistics_unimodular_required`, `erratum_spin_statistics_unimodular_equalTime_required`, `erratum_spin_statistics_unimodular_via_theorem`, `erratum_swapIntertwiner_all_singlet_intertwiners`, `erratum_prop_4_2_singlet_sign`, `erratum_raw_vec_T_not_symmetric`, `erratum_raw_vec_T_not_traceless`, `erratum_proca_plus_sign_fails` |

## Building & Checking

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2304_11394'
```

## Formalization Notes

This document logs verified mathematical discrepancies found in the compiled source
`main.tex` of Zixuan Feng, *Spin Statistics and Field Equations for
any Spin* (`arXiv:2304.11394v1`). Each discrepancy is minor and repairable: a formal counterexample
under standard Lean axioms is proved on the genuine paper carriers, together with the repaired
statement and all downstream proofs.

---

### 1. Lie-algebra transformation law for `σ^ρ` (`main.tex:405`)

- **Source statement**: `main.tex:405` writes the infinitesimal form of
  `D^{1/2,0}(Λ) σ^μ D^{1/2,0†}(Λ) = Λ_ν{}^μ σ^ν` as a commutator:
  `i [J^{μν}, σ^ρ] = -g^{ρμ} σ^ν + g^{ρν} σ^μ`, using the `(1/2, 0)` generators at `L409–L416`
  where `J^{01} = K_1 = -(i/2) σ^1`.
- **Counterexample**: At `(μ, ν) = (0, 1)` and `ρ = 0`, `σ^0 = I₂` commutes with `J^{01}`, so the
  left-hand side vanishes while the right-hand side is `-g^{00} σ^1 = +σ^1 ≠ 0`. Proved in
  `Papers.arxiv_2304_11394.erratum_lie_algebra_commutator_sigma4`.
- **Repair**: Because `D^{1/2,0}(Λ)` acts by congruence `M ↦ Λ M Λᴴ` rather than similarity,
  differentiating `exp(-i ω J) σ^ρ exp(-i ω J)ᴴ` yields the sesquilinear law
  `i (J^{μν} σ^ρ - σ^ρ (J^{μν})ᴴ) = -g^{ρμ} σ^ν + g^{ρν} σ^μ`, proved in
  `Papers.arxiv_2304_11394.lorentzGenHalfZero_sesquilinear_sigma4` and
  `Papers.arxiv_2304_11394.erratum_lie_algebra_commutator_sigma4_repair`.

### 2. Missing `(-1)^{2K}` sign in the mass-shell polynomial formula (`main.tex:579`)

- **Source statement**: Given the rest-frame expansion `π^{AB,CD}(0) = ∑_K ξ_K T^{0...0}`
  (`main.tex:559`), `main.tex:579` writes the boosted spin sum as
  `π^{AB,CD}(p) = ∑_K ξ_K T^{μ_1 ... μ_{2K}} m^{-2K} p_{μ_1} ... p_{μ_{2K}}`.
- **Counterexample**: Under the paper's metric `g = diag(-1, 1, 1, 1)`, the rest momentum
  `p = (m, 0, 0, 0)` has covariant component `p_0 = -m`, so `m^{-2K} p_0^{2K} = (-1)^{2K}`. For
  odd `2K` (half-integer `K`), such as `K = 1/2` with `T = σ`, evaluating `m^{-1} p_μ σ^μ` at rest
  yields `-σ^0 ≠ σ^0`. Proved in
  `Papers.arxiv_2304_11394.erratum_spinSum_formula_rest_value` and
  `Papers.arxiv_2304_11394.erratum_spinSum_formula_missing_sign`.
- **Repair**: Replacing `m^{-2K}` with `(-m)^{-2K}` (equivalently multiplying by `(-1)^{2K}`)
  matches the rest-frame normalization for all `2K`, as already used by the author in Section 4.2
  (`main.tex:1025`, `-2 p_μ σ^μ`). Proved in
  `Papers.arxiv_2304_11394.erratum_spinSum_formula_repaired` and used throughout
  `Papers.arxiv_2304_11394.evalCovariantPoly` and `Papers.arxiv_2304_11394.spinSumPoly`.

### 3. Omitted unimodularity `|c| = 1` (and "Axiom 1" typo) in Theorem 3.2 (`main.tex:678–679`)

- **Source statement**: Theorem 3.2 (`main.tex:674–680`) states that satisfying "Axiom 1" is
  equivalent to the spin-statistics relation together with `λ^{AB} = (-1)^{2B} κ^{AB} c` "where `c`
  is a constant independent of `A, B`".
- **Counterexample**: First, the causality condition proved in Section 3 is Axiom 2 (Microscopic
  causality, `main.tex:206`), not Axiom 1 (Lorentz transformation, `main.tex:148`). Second,
  omitting the constraint `|c| = 1` (established in the proof at `main.tex:662`, `|κ^{AB}|^2 =
  |λ^{AB}|^2`) makes the stated equivalence false: for the massive scalar field `(A, B) = (0, 0)`,
  `j = 0`, taking `κ = 1` and `c = 2` (so `λ = 2`) satisfies `main.tex:679` verbatim while
  violating microscopic causality (`SatisfiesMicroscopicCausality` on Fock free fields and
  `SatisfiesEqualTimeCausality`, `main.tex:206`, `647`). Proved in
  `Papers.arxiv_2304_11394.erratum_spin_statistics_unimodular_required`,
  `Papers.arxiv_2304_11394.erratum_spin_statistics_unimodular_equalTime_required`, and
  `Papers.arxiv_2304_11394.erratum_spin_statistics_unimodular_via_theorem`.
- **Repair**: Adding `‖c‖ = 1` (and referring to Axiom 2) yields an exact equivalence, proved in
  `Papers.arxiv_2304_11394.spin_statistics_theorem` and
  `Papers.arxiv_2304_11394.spin_statistics_theorem_all_reps`.

### 4. Missing exchange phase `η` in `Ω_{CD} u^{CD}(0) = u^{DC}(0)`, Proposition 4.2, and Theorem 4.3 (`main.tex:903`, `934`, `945`)

- **Source statement**: `main.tex:903` asserts `Ω_{CD} u^{CD}(0) = u^{DC}(0)` for the tensor-factor
  swap `Ω_{CD} : V^C ⊗ V^D → V^D ⊗ V^C`, and deduces Proposition 4.2 (`main.tex:934`,
  `Π^{AB,DC}(p) = (2m)^{-1} π^{AB,CD}(p) Ω_{CD}ᴴ`) and Theorem 4.3 (`main.tex:945`,
  `ψ^{AB}(x) = (2m)^{-1} π^{AB,DC}(-i∂) Ω_{DC}ᴴ ψ^{CD}(x)`).
- **Counterexample**: When `C = D = 1/2` and `j = 0`, the spin-0 singlet subspace of
  `V^{1/2} ⊗ V^{1/2}` is antisymmetric under `Ω_{1/2, 1/2}`. Every isometric `SU(2)`-intertwiner
  `u` for `(1/2, 1/2, 0)` (explicitly realized by `uSinglet`) satisfies `Ω_{1/2, 1/2} u = -u ≠ u`,
  so Proposition 4.2 fails by a sign at `p = 0`. Proved in
  `Papers.arxiv_2304_11394.erratum_swapIntertwiner_singlet_sign`,
  `Papers.arxiv_2304_11394.erratum_swapIntertwiner_all_singlet_intertwiners`, and
  `Papers.arxiv_2304_11394.erratum_prop_4_2_singlet_sign`.
- **Repair**: By multiplicity-free Clebsch–Gordan decomposition and Schur's lemma, any two
  isometric rest-frame intertwiners `u^{CD}(0)` and `u^{DC}(0)` are related by a unique unit phase
  `η ∈ ℂ` (`‖η‖ = 1`) satisfying `Ω_{CD} u^{CD}(0) = η u^{DC}(0)` (proved in
  `Papers.arxiv_2304_11394.exists_unit_phase_swapIntertwiner_mul`), so `Ω_{DC} u^{DC}(0) = η* u^{CD}(0)`.
  This yields `Π^{AB,DC}(p) = (η / (2m)) π^{AB,CD}(p) Ω_{CD}ᴴ` and
  `ψ^{AB}(x) = (η* / (2m)) π^{AB,DC}(-i∂) Ω_{DC}ᴴ ψ^{CD}(x)` (repaired Proposition 4.2 and
  Theorem 4.3 in `Papers.arxiv_2304_11394.twistedSpinSum_eq_phase_mul_spinSum_mul_swap` and
  `Papers.arxiv_2304_11394.field_equation_via_spinSum`, where the latter states the phase directly
  from `Ω_{DC} u^{DC}(0) = η' u^{CD}(0)` with `η' = η*`). When `C = 0` or `D = 0`, one can choose
  `u^{DC}(0) = Ω_{CD} u^{CD}(0)` so `η = 1` and the printed formulas hold verbatim.

### 5. `1/√2` normalization mismatch in the spin-1 ladder matrices (`main.tex:1082–1092`)

- **Source statement**: `main.tex:1082–1092` defines the 3 × 3 spin-1 ladder matrices `J_+`, `J_-`
  with entries `1/√2` (so `[J_+, J_-] = (1/2) J_z`), while `main.tex:1103–1108` defines the
  4-vector ladder matrices with `[J_+, J_-] = J_z` and `main.tex:1119–1140` builds the isometric
  intertwiner `u(0) = [e_+, e_0, e_-]` with `J_+ e_0 = e_+` and `J_- e_0 = e_-`.
- **Counterexample**: With the printed `1/√2` entries in `main.tex:1082–1086`, the intertwining
  relation `J_+^{(vec)} u(0) = u(0) J_+^{(1)}` fails by a factor of `1/√2`. Proved in
  `Papers.arxiv_2304_11394.erratum_spin1_ladder_inconsistent`.
- **Repair**: Using the matching `[J_+, J_-] = J_z` normalization (off-diagonal entries `1` in
  `Papers.arxiv_2304_11394.spin1JPlus` and `Papers.arxiv_2304_11394.spin1JMinus`) makes `u(0)`
  an exact isometric `su(2)`-intertwiner (`vecJz_mul_uVec0`, `vecJPlus_mul_uVec0`,
  `vecJMinus_mul_uVec0`).

### 6. Non-symmetric, non-traceless rank-2 vector tensor (`main.tex:1153`)

- **Source statement**: `main.tex:1153` writes the rank-2 generalized gamma matrix for the vector
  representation as `${}^{vec,vec}_1 (T^{μρ})^{νσ} = g^{μσ} g^{νρ}`.
- **Counterexample**: The tensor `g^{μσ} g^{νρ}` is neither symmetric in `(μ, ρ)` nor
  Minkowski-traceless in `(μ, ρ)`, violating the Section 2.1 definition of generalized gamma
  matrices. Proved in `Papers.arxiv_2304_11394.erratum_raw_vec_T_not_symmetric`,
  `Papers.arxiv_2304_11394.erratum_raw_vec_T_not_traceless`,
  `Papers.arxiv_2304_11394.erratum_raw_vec_T_not_symmetric_tensor`, and
  `Papers.arxiv_2304_11394.erratum_raw_vec_T_not_traceless_tensor`.
- **Repair**: The symmetric traceless projection
  `S^{μρ; ν}_σ = (1/2)(g^{μν} δ^ρ_σ + g^{ρν} δ^μ_σ) - (1/4) g^{μρ} δ^ν_σ`
  (`Papers.arxiv_2304_11394.vecGamma2`) satisfies symmetry, Minkowski-tracelessness, and Lorentz
  covariance (`vecGamma2_symm`, `vecGamma2_traceless`, `vecGamma2_covariant`), decomposes
  `diag(0, 1, 1, 1) = (3/4) I_4 + S^{00}` (`piVec0_decomp`), and differs from
  `δ^ν_σ + m^{-2} p^ν p_σ` only by a Klein–Gordon multiple (`vecSpinSumPoly_on_massShell`),
  yielding the same spin-1 field equation `∂^ν ∂_μ B^μ = 0`.

### 7. Sign of the mass term in the Proca equation (`main.tex:1195`)

- **Source statement**: `main.tex:1195` writes the Proca equation as
  `∂_μ (∂^μ B^ν - ∂^ν B^μ) + m² B^ν = 0`.
- **Counterexample**: Under the paper's standing metric `g = diag(-1, 1, 1, 1)` (`main.tex:210`,
  `1025`), an on-shell massive plane wave `e^{i p·x}` with `p_μ p^μ = -m²` satisfies
  `∂_μ ∂^μ e^{i p·x} = -p_μ p^μ e^{i p·x} = +m² e^{i p·x}`. A rest-frame transverse massive spin-1
  plane wave `B(x) = e^{-i m x^0} e_3` satisfies both the Lorenz condition and the massive
  Klein–Gordon equation yet yields `2 m² ≠ 0` in `main.tex:1195` at `x = 0, ν = 3`. Proved in
  `Papers.arxiv_2304_11394.erratum_proca_plus_sign_fails`.
- **Repair**: In `(-, +, +, +)` signature, the Proca equation is
  `∂_μ (∂^μ B^ν - ∂^ν B^μ) - m² B^ν = 0`, which is proved equivalent to Klein–Gordon plus the
  Lorenz condition for every smooth vector field in `Papers.arxiv_2304_11394.proca_iff_kg_and_lorenz`
  (and verified on the rest-frame transverse wave in
  `Papers.arxiv_2304_11394.restTransverseProcaWave_proca_repaired`).
