# On the connection between least squares, regularization, and classical shadows

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Zhihui Zhu, Joseph M. Lukens, and Brian T. Kirby**, *"On the connection between least squares, regularization, and classical shadows"*, `arXiv:2310.16921v4` (*Quantum* 8, 1455 (2024)), verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record two minor boundary and parameter-scaling discrepancies encountered while formalizing Zhihui Zhu, Joseph M. Lukens, and Brian T. Kirby, *"On the connection between least squares, regularization, and classical shadows"*, `arXiv:2310.16921v4` (`ClassicalShadow-LS-RevTeX_arXivV2.tex`), together with the repaired Lean 4 statements and machine-checked counterexamples on concrete single-qubit (`Fin 2`, `D = 2`) POVMs.

---

### 1. Strict Positivity `μ > 0` for Regularized Least Squares Invertibility (Section 3.1, Eq. 12)

- **Source location (`arXiv:2310.16921v4`)**: Section 3.1 ("RLS Estimation"), Equation (12) (lines 675–682 of `ClassicalShadow-LS-RevTeX_arXivV2.tex`).
- **Source statement**: For a given `μ ≥ 0`,
  `ρ̂ = argmin_{ρ'} { ‖p̂ - 𝒜(ρ')‖₂² + μ ‖ρ'‖_F² } = (𝒜† 𝒜 + μ I)⁻¹ 𝒜†(p̂)`,
  accompanied by the remark that *"With the introduced ℓ₂ regularization, 𝒜† 𝒜 + μ I is invertible"*.
- **Note**: At the boundary value `μ = 0` in the underdetermined regime (`rank(𝒜) < D²`, which is the primary regime studied in Section 3), `𝒜† 𝒜 + 0 · I = 𝒜† 𝒜` is rank-deficient and non-invertible, and the objective `‖p̂ - 𝒜(ρ')‖₂²` has an affine subspace of infinitely many global minimizers rather than a unique `argmin` (recovering the unregularized problem of Section 2.2, where the pseudoinverse `(𝒜† 𝒜)⁺` is required to select the minimum-norm solution).
- **Lean repair & counterexample**:
  - **Amended theorems (`LeastSquares.lean`)**: Invertibility (`isUnit_rlsGramOp`), the inverse equivalence (`rlsGramEquiv`), the RLS estimator and shadows (`rlsEstimator`, `rlsShadow`, `mean_rlsShadow_eq_rlsEstimator`), and unique global optimality (`rlsEstimator_isLeast_rlsObjective`) require strict positivity `(hμ : 0 < μ)`. As `μ → 0⁺`, `tendsto_rlsEstimator_nhdsWithin_zero` proves that `rlsEstimator A hμ p` converges to the minimum-norm pseudoinverse estimator `lsEstimator A p`.
  - **Machine-checked counterexample (`HaarShadows.lean`, `erratum_eq12_mu_zero_noninvertible`)**: On `Fin 2` (`D = 2`) with `M = 1` computational-basis rank-1 orthonormal POVM (`K = 2`, satisfying `Matrix.IsPOVM`), `¬ IsUnit (rlsGramOp A 0)` holds and `rlsObjective A 0 p (lsEstimator A p + c • E_{0,1}) = rlsObjective A 0 p (lsEstimator A p)` for every `c : ℂ`.

---

### 2. Regularization Parameter Scaling Under Multishot POVM Duplication (Section 4.4)

- **Source location (`arXiv:2310.16921v4`)**: Section 4.4 ("Feature 3: Multishot Measurements", lines 1023–1024 of `ClassicalShadow-LS-RevTeX_arXivV2.tex`).
- **Source statement**: *"In the context of multishot measurements, where empirical frequencies are computed by averaging across all outcomes [Eq. (2)], the shadows in Eqs. (12, 14) could always be viewed as single-shot results but duplicated POVMs, by converting L and M to effective values L_eff = 1 and M_eff = M L."*
- **Note**: Duplicating each of the `M` POVMs `L` times (`M_eff = M L`) multiplies both the unnormalized Gram operator `𝒜† 𝒜` and the adjoint sum `𝒜†(p̂)` by `L` (`𝒜_dup† 𝒜_dup = L · 𝒜† 𝒜` and `𝒜_dup†(e_dup) = L · 𝒜†(p̂)`). For CS (`Eq. 14`, where `ℳ` is an expectation independent of `M`) and unregularized LS (`Eq. 10`), the factor of `L` cancels identically. For RLS (`Eq. 12`) with `μ > 0`, however, `(𝒜_dup† 𝒜_dup + μ I)⁻¹ 𝒜_dup†(e_dup) = (L 𝒜† 𝒜 + μ I)⁻¹ (L 𝒜†(p̂)) = (𝒜† 𝒜 + (μ / L) I)⁻¹ 𝒜†(p̂)`, so exact equivalence with the multishot RLS estimator `(𝒜† 𝒜 + μ I)⁻¹ 𝒜†(p̂)` requires scaling the regularization parameter to `μ_eff = L μ` (leaving `μ` unscaled changes the effective regularization penalty from `μ` to `μ / L`).
- **Lean repair & counterexample**:
  - **Amended theorems (`ClassicalShadows.lean`)**: `csEstimator_dup_eq` and `lsEstimator_dup_eq` prove exact equality under duplication for CS and LS; `rlsEstimator_dup_eq` proves exact equality for RLS when `μ` is scaled to `L * μ`; and `rlsEstimator_dup_unscaled_eq` proves that unscaled `μ` equals the multishot RLS estimator at parameter `μ / L`.
  - **Machine-checked counterexample (`HaarShadows.lean`, `erratum_sec44_rls_duplication_ne`)**: On `Fin 2` (`D = 2`) with `M = 1` computational-basis rank-1 POVM, `L = 2` shots both yielding outcome `0`, and `μ = 1 > 0`, the unscaled duplicated single-shot RLS estimator `(2/3) E_{0,0}` strictly differs from the multishot RLS estimator `(1/2) E_{0,0}`.

## Source & Attribution

- **Title**: *On the connection between least squares, regularization, and classical shadows*
- **Author(s)**: Zhihui Zhu, Joseph M. Lukens, Brian T. Kirby
- **Copyright**: Copyright © 2023 Zhihui Zhu, Joseph M. Lukens, Brian T. Kirby (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.16921 (`arXiv:2310.16921v4`); DOI: https://doi.org/10.22331/q-2024-08-29-1455; Quantum 8, 1455 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification

All mathematical definitions, equations, lemmas, and theorems in `arXiv:2310.16921v4` are formalized inside `namespace Papers.arxiv_2310_16921` and proved unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms or external megatheorems:

- **Section 2.1 — POVM Measurements & Linear Measurement Operators (`Defs.lean`)**:
  - Quantum states and measurements are stated directly on canonical shared carriers (`Matrix.IsDensityMatrix`, `Matrix.IsPOVM`, `Matrix.IsEffect`, `Matrix.frobeniusInnerProductSpace`, `Convexity.StdSimplex`, `TauCeti.Probability.multinomialMeasure`, `Matrix.unitaryGroup`).
  - Born-rule probabilities (`bornProb`, `bornStdSimplex`, Eq. 1), empirical frequencies from `L`-shot counts and single-shot (`L = 1`) indicator characterization (`empiricalFreq`, `empiricalFreq_one_shot`, Eq. 2), matrix vectorization and matrix-vector representation (`matVecEquiv`, `povmOpMatrix`, `povmOp_eq_conjTranspose_mulVec`, Eq. 5), stacked `M`-POVM measurement operators, adjoints, and normal operators (`povmOp`, `povmAdjoint`, `ensembleOp`, `ensembleAdjoint`, `ensembleGramOp`, Eqs. 4, 6, 9), tomographic informational completeness equivalences (`IsInformationallyComplete`, `isInformationallyComplete_def`, `isInformationallyComplete_iff_injective`, `isInformationallyComplete_iff_isUnit_ensembleGramOp`, `isInformationallyComplete_iff_span_eq_top`), and rank-1 orthonormal POVMs generated by unitary matrices (`rankOnePOVMOfUnitary`, `bornProb_rankOnePOVMOfUnitary`, `povmAdjoint_oneHot_rankOne`, Eqs. 3, 11).
- **Section 2.2 & Section 3.1 — Least Squares, Lemma 1, and Regularized Least Squares (`LeastSquares.lean`)**:
  - Minimum-norm least-squares (LS) estimator via the Moore–Penrose pseudoinverse (`LinearMap.moorePenroseInverse`), normal equations, least-squares and minimum-Frobenius-norm optimality, reduction to the ordinary inverse under informational completeness, and decomposition as an average of LS shadows (`lsEstimator`, `lsShadow`, `mean_lsShadow_eq_lsEstimator`, `ensembleGramOp_lsEstimator`, `norm_sub_ensembleOp_lsEstimator_le`, `norm_lsEstimator_le_of_isLeastSquares`, `lsEstimator_eq_of_isInformationallyComplete`, Eqs. 7–10).
  - **Lemma 1**: every LS estimator for Hermitian POVM elements and real outcome frequencies is Hermitian (`isHermitian_lsEstimator`), and whenever a normalized frequency vector `p̂` (`∑_k p̂_{m,k} = 1` for each `m`) lies in the range of `𝒜`, the LS estimator has trace `1` (`trace_lsEstimator_eq_one_of_mem_range`, `trace_lsEstimator_empiricalFreq_eq_one`).
  - Regularized least-squares (RLS / ridge-regression) estimator and RLS shadows for `0 < μ` (`rlsGramOp`, `isUnit_rlsGramOp`, `rlsEstimator`, `rlsShadow`, `mean_rlsShadow_eq_rlsEstimator`, Eq. 12), unique global optimality for the Tikhonov objective `‖p̂ - 𝒜(ρ')‖₂² + μ ‖ρ'‖_F²` (`rlsEstimator_isLeast_rlsObjective`), Hermitianness (`isHermitian_rlsEstimator`), regularization bias decomposition (`rlsGramEquiv_symm_ensembleGramOp`), spectral condition-number monotonicity in `μ` (`gramEigenvalues`, `hasEigenvalue_gramEigenvalues`, `exists_gramEigenvalues_eq`, `rlsConditionNumber_anti`, `rlsConditionNumber_strictAnti`), and right-limit convergence to `lsEstimator` as `μ → 0⁺` (`tendsto_rlsEstimator_nhdsWithin_zero`).
- **Section 3.2, Section 4.3 & Section 4.4 — Classical Shadows, Distribution Mismatch & Multishot Duplication (`ClassicalShadows.lean`)**:
  - Expected quantum shadow channel `ℳ(ρ) = 𝔼_{A ~ P}[∑_k ⟨A_k, ρ⟩ A_k]` (`shadowChannel`, `shadowChannel_eq_integral_ensembleGramOp`, Eq. 13), self-adjointness and Hermiticity preservation (`inner_shadowChannel_comm`, `isHermitian_shadowChannelEquiv_symm`), CS shadows and estimator (`csShadow`, `csEstimator`, Eq. 14).
  - Genuine two-stage probability law combining random POVM selection `P` with the Born-rule multinomial shot kernel (`shotKernel`, `singleRoundMeasure`, `ensembleMeasure`), proving independence across rounds (`iIndepFun_csShadow_ensemble`) and exact unbiasedness `𝔼[ρ̂_m] = ρ` and `𝔼[ρ̂] = ρ` (`integral_csShadow_singleRound`, `integral_csEstimator_ensemble`, Eq. 15).
  - Section 4.3 distribution-mismatch analysis: exact bias formula `𝔼[ρ̂] - ρ = η • (ℳ_P⁻¹(ℳ_Q(ρ)) - ρ)` when POVMs are drawn from a mixture `(1 - η) P + η Q` while inverted with `ℳ_P⁻¹` (`mixtureMeasure`, `integral_csEstimator_mixture_bias`), contrasted with the conditional expectation `(𝒜† 𝒜 + μ I)⁻¹(𝒜† 𝒜(ρ)) = ρ - μ (𝒜† 𝒜 + μ I)⁻¹(ρ)` of `rlsEstimator` given realized POVMs `A` (`integral_rlsEstimator_shotPiMeasure`).
  - Section 4.4 multishot duplication (`L_eff = 1`, `M_eff = M L`): exact equivalence for CS and LS (`csEstimator_dup_eq`, `lsEstimator_dup_eq`) and scaled-regularization identity for RLS (`rlsEstimator_dup_eq`, `rlsEstimator_dup_unscaled_eq`).
- **Section 4.4 — Theorem 1: Multishot Classical Shadows Mean Squared Error (`MultishotMSE.lean`)**:
  - Conditional multinomial empirical frequency second moments (`integral_empiricalFreq_sq_shotKernel`, `integral_empiricalFreq_mul_shotKernel_of_ne`, Eqs. 21–22) and single-round observable second moments (`integral_trace_mul_csShadow_sq_shotKernel`, `integral_trace_mul_csShadow_sq_singleRound`, Eq. 23).
  - **Theorem 1** (Eq. 19): exact `M`-POVM, `L`-shot observable MSE formula proved both in `ℂ` for arbitrary linear operators `Λ` (`integral_trace_csEstimator_sub_sq`) and in `ℝ` for Hermitian observables (`integral_re_trace_csEstimator_sub_sq`), together with its single-shot (`L = 1`) reduction to the self-adjoint shadow-norm variance formula of Huang–Kueng–Preskill Lemma S1 (`integral_trace_csEstimator_sub_sq_one_shot`, `integral_trace_csEstimator_sub_sq_one_shot_selfAdjoint`).
- **Section 3.2 & Section 4.4 — Haar Rank-1 Unitary Classical Shadows, Spectrum & Witnesses (`HaarShadows.lean`)**:
  - Elementary Haar-equivariance derivation on `Matrix.unitaryGroup d ℂ` (`TauCeti.haarProb`) of the depolarizing shadow channel `ℳ(X) = (D + 1)⁻¹ • X + (tr(X) / (D + 1)) • I` (`haarShadowChannel_eq`, Eq. 16) and its closed-form inverse `ℳ⁻¹(X) = (D + 1) • X - tr(X) • I` (`haarShadowChannelInverse`, `isUnit_haarShadowChannel`, `haarShadowChannelEquiv_symm_eq`, Eq. 17).
  - Single-shot Haar CS shadow `ρ̂_m = (D + 1)(U_m† p̂_m)(U_m† p̂_m)† - I` (`haarSingleShotShadow_eq`, Eq. 18), trace-`1` identity (`trace_haarSingleShotShadow_eq_one`), exact sorted eigenvalue spectrum `(D, -1, …, -1)` (`eigenvalues₀_haarSingleShotShadow`), and single-shot Haar MSE specialization (`integral_trace_haar_csEstimator_sub_sq_one_shot`).
  - Concrete intended-domain single-qubit (`Fin 2`, `D = 2`) density-matrix and strict condition-number decrease witnesses (`qubitZeroState`, `qubitZeroState_def`, `rlsConditionNumber_strictAnti_computationalBasis`, `qubitIntendedDomain_joint_witness`) and formal counterexamples for the two minor boundary/scaling statement discrepancies noted in `## Formalization Notes` (`erratum_eq12_mu_zero_noninvertible`, `erratum_sec44_rls_duplication_ne`).

Numerical Monte Carlo simulation plots for `n = 5` qubits in Figures 2–6 illustrate empirical performance curves rather than additional analytical theorems and are outside the scope of deductive formalization.

## Module Layout

| File | Description |
|:--- |:--- |
| `Papers/arxiv_2310_16921/` | Root module re-exporting all formalization leaves |
| `Papers/arxiv-2310.16921/Defs.lean` | POVMs, Born probabilities, empirical frequencies, measurement maps, vectorization, informational completeness, rank-1 orthonormal POVMs |
| `Papers/arxiv-2310.16921/LeastSquares.lean` | LS estimator & shadows, Lemma 1, RLS estimator & shadows, Tikhonov optimality, condition-number monotonicity, `μ → 0⁺` limit |
| `Papers/arxiv-2310.16921/ClassicalShadows.lean` | Shadow channel `ℳ`, CS estimator, two-stage random-POVM + multinomial law, unbiasedness, distribution mismatch, multishot duplication |
| `Papers/arxiv-2310.16921/MultishotMSE.lean` | Multinomial second moments, Theorem 1 (multishot CS MSE), real-valued Hermitian specialization, `L = 1` shadow-norm reduction |
| `Papers/arxiv-2310.16921/HaarShadows.lean` | Haar unitary rank-1 shadow channel & inverse (Eqs. 16–18), spectrum `{D, -1, …, -1}`, Haar `L = 1` MSE, intended-domain qubit witnesses & formalization notes counterexamples |
| `## Formalization Notes` | Formalization notes and verified counterexamples for two minor boundary/scaling discrepancies in `arXiv:2310.16921v4` |
