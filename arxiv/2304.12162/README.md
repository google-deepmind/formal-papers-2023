# `arxiv-2304.12162`: *Preconditioner Design via the Bregman Divergence*

> This formalization is of v7 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of *Preconditioner Design via the Bregman
Divergence* (`arXiv:2304.12162v7`) by Andreas Bock and Martin S. Andersen, checked with zero
`sorry`s under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) and zero
megatheorems.

## Source & Attribution

- **Title**: *Preconditioner Design via the Bregman Divergence*
- **Author(s)**: Andreas Bock, Martin S. Andersen
- **Copyright**: Copyright © 2023 Andreas Bock, Martin S. Andersen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.12162 (`arXiv:2304.12162v7`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and the [Formalization Notes](#formalization-notes) section are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every formalizable compiled mathematical definition, lemma, proposition, theorem, corollary,
remark, and structural construction in `arXiv:2304.12162v7` (`main.tex` through `appendix.tex`,
covering Definitions 1–2, Lemmas 1–2, Corollaries 1–5, Propositions 1–5, Theorems 1–6, Remarks 1–2,
and Sections 1.2, 2, 3.1, 3.2, 4, 5, 6.1, and 6.3) is formalized inside
`namespace Papers.arxiv_2304_12162` under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`), with zero megatheorems.

Nine statement/proof discrepancies discovered in the compiled source text are refuted by explicit
counterexample theorems in Lean and paired with sharp repaired statements (plus minor typographical
slips noted cleanly); see [Formalization Notes](#formalization-notes). Empirical runtime/iteration benchmark tables and
visualization plots computed in MATLAB/Python (`numerical_results.tex` Tables 1–3, Section 6.2
Figures 2–3 heatmaps, `var.tex` Table 4, Figures 1–6, `appendix.tex` eigenvalue plots, and
Section 7 future-work outlook) are observational numerical reporting rather than proved
mathematical theorems; the underlying synthetic spectrum definitions, algebraic preconditioners
(`partialCholeskyPrecond`, `sgsPrecond`), and 4D-VAR heat-equation matrix constructions and
optimality properties are formalized mathematically in `SplittingAndExperiments.lean`.

## Module Structure

### Paper Formalization (`Papers/arxiv_2304_12162/`)

| Module | Mathematical scope |
| :--- | :--- |
| [Papers/arxiv_2304_12162/](Papers/arxiv_2304_12162/) | Root export importing all nine paper modules |
| [Defs.lean](Papers/arxiv_2304_12162/Defs.lean) | Matrix cones, `cond2`, `weightedNormSq`, scaled/unscaled preconditioners, splitting/block-Jacobi definitions, range-finder/Nyström/single-pass approximants, algebraic preconditioners, 4D-VAR blocks |
| [Spectral.lean](Papers/arxiv_2304_12162/Spectral.lean) | Cone interior (Def. 1), condition number formulas (Def. 2), Lemma 1, Section 2 `6 × 6` diagonal example & erratum, Corollary 1 & unitary tie-breaking erratum, Woodbury identity |
| [BregmanOptimality.lean](Papers/arxiv_2304_12162/BregmanOptimality.lean) | Bregman properties, Corollary 2 + complex/real counterexamples, Proposition 1, Theorem 1 (`thm:whSS_minimiser`), Proposition 2, Remark 1, Corollary 3 |
| [ConditionNumber.lean](Papers/arxiv_2304_12162/ConditionNumber.lean) | Theorem 2 (`thm:kappa2_minimisation`), full-rank `G` condition-number lower bound & erratum, lifted preconditioner (`eq:fullrankG`) |
| [IterativePCG.lean](Papers/arxiv_2304_12162/IterativePCG.lean) | Theorem 3 (PCG energy-norm bounds), Theorem 4 (`thm:I+B_rankr`), Corollary 4 (`cor:pcg_scaled`) & full-rank `eq:pcg:bound2` erratum |
| [MatrixNearnessNystrom.lean](Papers/arxiv_2304_12162/MatrixNearnessNystrom.lean) | Proposition 3 (`prop:scaled:frobenius`), Proposition 4 (`prop:frob_minimiser`), Proposition 5 (`prop:Nystrom:bregman`), Corollary 5 (QR invariance), Remark 2 (`remark:partial_LDL`) & Schur erratum |
| [RandomizedPreconditioning.lean](Papers/arxiv_2304_12162/RandomizedPreconditioning.lean) | Deterministic range-projector spectral bounds, orthogonal Frobenius identities, and rank-sum / square-root-rank Bregman suboptimality bounds |
| [RandomizedBounds.lean](Papers/arxiv_2304_12162/RandomizedBounds.lean) | Gaussian measurability/integrability, Theorem 5 (`thm:expectation_of_sr`), Theorem 6 (`thm:point_probability_of_sr`), `rsvd.tex` errata, power-range Nyström identity, Lemma 2 (single-pass equivalence) |
| [SplittingAndExperiments.lean](Papers/arxiv_2304_12162/SplittingAndExperiments.lean) | Section 3.1 splittings, Section 3.2 block-Jacobi optimality, Section 6.1 synthetic spectra & `partialCholeskyPrecond`/`sgsPrecond`, Section 6.3 4D-VAR Hessian, heat-equation model & rank-bound erratum |

### Supporting Paper-Independent `PaperLib` Modules

- `PaperLib/Analysis/Matrix/LogDetDivergenceExt.lean` — extends
  `PaperLib.Analysis.LogDetDivergence.Basic` (`Matrix.logDetDiv`) with the extended-real LogDet
  barrier `Matrix.logDetDivEReal`, `Matrix.vonNeumannDiv` and its Umegaki relative-entropy bridge,
  von Neumann and Frobenius eigenvector-overlap spectral formulas, general invertible congruence and
  inversion identities, `[RCLike 𝕜]` left-argument strict convexity, and block-diagonal Pythagorean
  and block-Jacobi uniqueness theorems.
- `PaperLib/Analysis/Matrix/RuheTrace.lean` — extends
  `PaperLib.Analysis.LogDetDivergence.HermitianTrace` and Mathlib's `doublyStochastic` with
  doubly stochastic inverse Abel summation bounds, two-sided Hermitian inverse-trace Ruhe
  sandwiches, Schur compression inverse Loewner and trace bounds, and `Fin 2` strictness witnesses.
- `PaperLib/LinearAlgebra/Matrix/PseudoinverseComplement.lean` — extends
  `PaperLib.LinearAlgebra.Matrix.PseudoinverseProj` (`Matrix.pinvProjLeft`) with algebraic
  identities and Loewner monotonicity for `1 - A.pinvProjLeft`, full-row-rank Gram pseudoinverse
  formulas, left-unitary invariance, `fromRows 1 F` block Loewner bounds, Borel measurability of
  `Matrix.pinv` and `1 - Matrix.pinvProjLeft` over `ℝ`, and a `Fin 2` witness.
- `PaperLib/NumericalAnalysis/LinearAlgebra/GaussianRangeFinder.lean` — standard Gaussian matrix
  rank/PD preservation, deterministic range-projector contraction and Borel
  measurability/integrability, Halko–Martinsson–Tropp expected and split tail Frobenius projection
  error bounds, and a `Fin 2` non-vacuity witness.

## Statement Map (`arXiv:2304.12162` → Lean)

| Source item (`file.tex:line`) | Main Lean declaration(s) |
| :--- | :--- |
| Def. 1 (`introduction.tex:107-110`) | `hermitianSet`, `posSemidefSet`, `posDefSet`, `coe_selfAdjoint_posDef_eq_interior` |
| Def. 2 (`introduction.tex:112-120`) | `cond2`, `cond2_eq_div_singularValues`, `cond2_eq_div_eigenvalues₀` |
| Lemma 1 (`preconditioning.tex:12-32`) | `rayleigh_nonscaled_mem_Icc`, `rayleigh_scaled_mem_Icc`, `spectrum_nonscaledPrecond_inv_mul_mem_Icc`, `spectrum_scaledPrecond_inv_mul_mem_Icc` |
| Sec. 2 diagonal example (`preconditioning.tex:44-137`) | `diagExample_precond_eigenvalues₀_comparison`, `scaledPrecond_diagExampleRev_eq_nonscaledPrecond`, `erratum_preconditioning_line113_counterexample` |
| Cor. 1 (`preconditioning.tex:139-147`) | `scaledPrecond_eq_nonscaledPrecond_of_smul_one`, `scaledPrecond_eq_nonscaledPrecond_of_eq_sqrt_smul_one`, `truncSvdTol_scaledMat_sqrt_smul_one`, `scaledPrecond_eq_nonscaledPrecond_of_eq_one`, `cor1_counterexample_unitary` |
| Bregman properties (`preconditioning.tex:205-222`) | `logDetDiv_nonneg`, `logDetDiv_eq_zero_iff`, `strictConvexOn_logDetDiv_left`, `convexOn_logDetDiv_left`, `vonNeumannDiv_nonneg`, `vonNeumannDiv_eq_zero_iff`, `convexOn_vonNeumannDiv_left`, `frobenius_norm_sub_sq_nonneg`, `frobenius_norm_sub_sq_eq_zero_iff`, `convexOn_frobenius_norm_sub_sq_left` |
| Cor. 2 (`preconditioning.tex:224-239`) | `cor_divergence_scalar_eigs_logDet`, `cor_divergence_scalar_eigs_vonNeumann`, `cor_divergence_scalar_eigs_frobenius`, `finTwo_complex_divergence_overlap_counterexample`, `finThree_real_divergence_overlap_counterexample` |
| Prop. 1 (`preconditioning.tex:241-254`) | `prop_bregman_invariance`, `logDetDiv_precondFromFactor_eq`, `scaled_invariance_property` |
| Thm. 1 (`preconditioning.tex:271-318`) | `thm_whSS_minimiser`, `logDetDiv_scaledPrecond_eq`, `precondCongruence_scaledPrecond_eigenvalues₀`, `roots_count_one_charpoly_scaledPrecond_inv_mul_of_le` |
| Prop. 2 (`preconditioning.tex:324-354`) | `topEigenvectors`, `prop_subspace_projected_optimality_vonNeumann`, `prop_subspace_projected_optimality_logDet` |
| Remark 1 (`preconditioning.tex:359-397`) | `logDetDiv_nonscaledPrecond_eq_sum_eigenvalues` |
| Cor. 3 (`preconditioning.tex:399-401`) | `corr_BregGeq` |
| Thm. 2 & full-rank lifted `P` (`preconditioning.tex:415-486`) | `thm_kappa2_minimisation`, `cond2_precondCongruence_ge_fullRank`, `exists_fullRank_cond2_le_counterexample`, `cond2_liftedPrecond_eq`, `roots_count_one_charpoly_liftedPrecond_inv_mul_eq_add_one` |
| Woodbury identity (`preconditioning.tex:500-507`) | `one_add_mul_conjTranspose_inv_eq_woodbury`, `scaledPrecond_inv_woodbury` |
| Sec. 3.1 splitting heuristics (`preconditioning.tex:527-587`) | `unconstrained_splitting_minimiser`, `fixed_splitting_minimiser`, `posDef_add_smul_one_of_neg_eigenvalues₀_lt`, `sparse_lowRank_split_eq`, `modified_cholesky_split_eq`, `perturbation_split_eq` |
| Sec. 3.2 block-Jacobi (`preconditioning.tex:589-625`) | `blockDiagPrecond_posDef`, `logDetDiv_inv_blockDiagPrecond_eq`, `min_bregman_block_diag`, `eq_submatrix_of_min_bregman_block_diag` |
| Thm. 3 (`preconditioning.tex:670-680`) | `pcg_energyNorm_eq_sInf_residualPolySet`, `pcg_energyNorm_le_sInf_spectrum`, `pcg_energyNorm_le_chebyshev_inv_mul` |
| Thm. 4 (`preconditioning.tex:683-686`) | `thm_I_add_Z_cg_terminates`, `thm_I_add_Z_cg_terminates_of_le` |
| Cor. 4 (`preconditioning.tex:691-711`) | `cor_pcg_scaled_termination`, `cor_pcg_scaled_bound1`, `cor_pcg_scaled_chebyshev_universal`, `cor_pcg_scaled_bound2_of_rank_lt_or_zero`, `not_cor_pcg_scaled_bound2_fullRank_fin_two` |
| Prop. 3 (`preconditioning.tex:737-758`) | `isMinOn_scaledPrecond_l2_opNorm_sq`, `isMinOn_scaledPrecond_frobenius_sq` |
| Prop. 4 (`preconditioning.tex:789-811`) | `nystrom_frobenius_sq_le`, `isMinOn_nystrom_hermitianSet_frobenius_sq` |
| Prop. 5 (`preconditioning.tex:872-906`) | `isMinOn_nystromApprox_bregman`, `isMinOn_nystromApprox_range_bregman`, `eq_nystromApprox_of_isMinOn_range_bregman`, `isMinOn_nystrom_twoSided_bregman` |
| Cor. 5 (`preconditioning.tex:913-920`) | `nystromApprox_eq_of_qr`, `nystromApprox_eq_of_qr_of_posDef` |
| Remark 2 (`preconditioning.tex:949-1031`) | `partialLDL_factorization`, `partialLDL_truncation_eq`, `sub_nystromApprox_eq_conj_schur`, `sub_nystromApprox_eq_schur_ambient`, `remark2_literal_schur_counterexample` |
| Deterministic rSVD (`rsvd.tex:1-50, 70-115`) | `posDef_scaledRandPrecond`, `logDetDiv_scaledRandPrecond_sub_le`, `logDetDiv_scaledRandPrecond_sub_le_rankSum`, `logDetDiv_scaledRandPrecond_sub_le_sqrtRank` |
| Thm. 5 (`rsvd.tex:51-68, 70-129`) | `thm_expectation_of_sr_absolute`, `thm_expectation_of_sr_relative`, `thm_expectation_of_sr_relative_rank`, `erratum_rsvd_line85_counterexample`, `erratum_rsvd_line85_expectation_counterexample`, `erratum_rsvd_line123_counterexample` |
| Thm. 6 (`rsvd.tex:139-155`) | `thm_point_probability_of_sr`, `erratum_rsvd_line146_counterexample` |
| Power-range Nyström (`rsvd.tex:175-176`) | `powerRangeNystrom_eq`, `nystromApprox_eq_powerRangeNystrom` |
| Lemma 2 (`rsvd.tex:217-236`) | `singlePassApprox_eq_nystromApprox`, `singlePassApprox_eq_nystromApprox_of_posSemidef`, `exists_singlePass_powerRange_witness_fin_two` |
| Sec. 6.1 synthetic spectra & algebraic PCs (`numerical_results.tex:27-106`) | `syntheticSpectrumA_posDef`, `syntheticSpectrumB_posSemidef`, `partialCholeskyPrecond_eq_schur_factorization`, `partialCholeskyPrecond_posDef`, `posDef_sgsPrecond` |
| Sec. 6.3 4D-VAR Hessian & heat equation (`var.tex:59-206`) | `fourDVarHessian_posDef`, `fourDVarHessian_eq_scaled_form`, `rank_scaledMat_fourDVar_lt_card`, `fourDVar_scaledPrecond_bregman_minimiser`, `fourDVar_scaledPrecond_cond2_minimiser`, `heat_fourDVar_bregman_minimiser`, `heat_fourDVar_cond2_minimiser`, `heat_fourDVar_paper_params`, `heat_fourDVar_concrete_witness`, `erratum_var_line150_counterexample` |

## Formalization Notes

This section records the nine mathematical statement and proof discrepancies observed while
formalizing Andreas Bock and Martin S. Andersen, *Preconditioner Design via the Bregman
Divergence* (`arXiv:2304.12162v7`), together with the corresponding counterexample theorems and
sharp repaired statements formalized in Lean 4 under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), followed by minor typographical slips in compiled displays.

### 1. Diagonal Example Strict Inequality (`preconditioning.tex:113`)

- **Source text (`arXiv:2304.12162`, `preconditioning.tex:113`)**: For the `6 × 6` diagonal example
  with `A = diag(1.1, 1.05, 0.375, 0.05, 0.05, 0.05)`, `B = diag(1, 0.5, 0.25, 0.1, 0, 0)`, and
  truncation rank `r = 2`, the display writes
  `1 ≤ λ_i(\widehat{S}_r^{-1} S) < λ_i(\tilde{S}_r^{-1} S)` for `i = 1, ..., n`.
- **Observation**: Because `rank(B) = 4` and `rank(G_2) = rank(B_2) = 2`, the last four eigenvalues
  of both `\widehat{S}_2^{-1} S` and `\tilde{S}_2^{-1} S` equal `1` (at indices `i = 3, 4, 5, 6`
  in 1-based indexing). Thus strict `<` fails for `i = 3, ..., 6`, while weak `≤` holds everywhere
  and strict `<` holds on the top two eigenvalues `i = 1, 2`.
- **Lean disproofs (`Papers/arxiv_2304_12162/Spectral.lean`)**:
  - `Papers.arxiv_2304_12162.erratum_preconditioning_line113_diagonal_example`
  - `Papers.arxiv_2304_12162.erratum_preconditioning_line113_counterexample` (jointly exhibiting
    all standing hypotheses `A.PosDef`, `B.PosSemidef`, `IsUnit Q`, `Q * Qᴴ = A`, `r < B.rank`)
- **Sharp repair**: `Papers.arxiv_2304_12162.diagExample_precond_eigenvalues₀_comparison` proves
  `1 ≤ λ_i(\widehat{S}_2^{-1} S) ≤ λ_i(\tilde{S}_2^{-1} S)` for all `i : Fin 6`, strict `<` for
  `i = 0, 1`, and equality `= 1` for `2 ≤ i`.

### 2. Tie-Breaking and General Matrix Square Roots in Corollary 1 (`preconditioning.tex:139-147`)

- **Source text (`arXiv:2304.12162`, `preconditioning.tex:139-147`, Corollary 1 `cor:scaled_equals_nonscaled`)**:
  States `\widehat{S}_r = \tilde{S}_r` when `A = α I` (`α > 0`), under the standing setup
  (`introduction.tex:4-5`) allowing any invertible factor `Q` with `Q Q^* = A`.
- **Observation**:
  1. For an arbitrary factor `Q` satisfying `Q Q^* = α I` (i.e., `Q = α^{1/2} U` with `U`
     unitary/orthogonal), when the singular value at the cutoff `r` is repeated
     (`σ_r(B) = σ_{r-1}(B)` with `1 ≤ r < rank(B)`), truncating `G = α^{-1} U^* B U` to rank `r`
     can select a different rank-`r` singular subspace than `B_r`, so `\widehat{S}_r = \tilde{S}_r`
     fails in general. For example, at `α = 1`, `B = I_2`, `r = 1`, and `Q = !![0, -1; 1, 0]`, any
     rank-`1` SVD truncation `P = B_1` has `tr(P) = 1` and `det(P) = 0`, whereas
     `Q (I + G_1) Q^* = I + B_1` forces `Q P Q^* = P`, leaving no symmetric rank-`1` solution.
  2. Even for the symmetric square-root factor `Q = α^{1/2} I`, any deterministic rank-`r`
     truncated SVD selector (`Matrix.truncatedSVD`) must impose a spectral-gap condition
     (`r = 0 ∨ B.rank ≤ r ∨ σ_r(B) < σ_{r-1}(B)`) so that the rank-`r` SVD subspace is unique,
     whereas a tolerance-cutoff SVD (`Matrix.truncSvdTol`) is unconditionally equivariant at the
     scaled cutoff `α^{-1} tol` across tied singular values (and at `Q = I`, `α = 1`,
     `\widehat{S}_r = \tilde{S}_r` holds unconditionally).
- **Lean disproof (`Papers/arxiv_2304_12162/Spectral.lean`)**:
  - `Papers.arxiv_2304_12162.cor1_counterexample_unitary` (exhibits `α = 1`, `Q = !![0, -1; 1, 0]`,
    `B = 1`, `r = 1` satisfying `0 < α`, `IsUnit Q`, `B.PosSemidef`, `Q * Qᴴ = α • 1`, and
    `scaledPrecond Q B r ≠ nonscaledPrecond (α • 1) B r`)
- **Sharp repairs (`Papers/arxiv_2304_12162/Spectral.lean`)**:
  - `Papers.arxiv_2304_12162.scaledPrecond_eq_nonscaledPrecond_of_smul_one` (under spectral-gap
    uniqueness at cutoff `r`)
  - `Papers.arxiv_2304_12162.scaledPrecond_eq_nonscaledPrecond_of_eq_sqrt_smul_one` (for
    `Q = √α • 1` under the same cutoff gap condition)
  - `Papers.arxiv_2304_12162.truncSvdTol_scaledMat_sqrt_smul_one` (unconditional tolerance-cutoff
    equivariance across tied singular values)
  - `Papers.arxiv_2304_12162.scaledPrecond_eq_nonscaledPrecond_of_eq_one` (unconditional equality
    for `Q = 1`)

### 3. Squared Overlap Factor in `eq:divergence` and `eq:Bregman_tildeS` (`preconditioning.tex:234-236, 387`)

- **Source text (`arXiv:2304.12162`, `preconditioning.tex:234-236`, Corollary 2 `cor:divergence_scalar_eigs`, and `preconditioning.tex:387`, Remark 1 `eq:Bregman_tildeS`)**:
  For eigendecompositions `X = U diag(λ) U^*` and `Y = V diag(θ) V^*`, the displays write
  `(v_i^* u_j)^2` (and `(\tilde{u}_i^* u_j)^2` in `eq:Bregman_tildeS`) rather than the squared
  modulus `|u_i^* v_j|^2` (equivalently `|v_j^* u_i|^2`), pairing `λ_i` with `u_i` and `θ_j` with
  `v_j`.
- **Observation**:
  1. Over `ℂ`, the overlap `(v_i^* u_j)^2` is in general non-real (with `im ≠ 0`) or strictly
     negative, so the resulting sum does not match the real-valued Bregman divergences.
  2. Even over `ℝ`, `(v_i^T u_j)^2` transposes the non-symmetric doubly stochastic overlap matrix
     `W_{ij} = (u_i^T v_j)^2`, swapping the roles of `u_i ↔ λ_i` and `v_j ↔ θ_j`.
- **Lean disproofs (`Papers/arxiv_2304_12162/BregmanOptimality.lean`)**:
  - `Papers.arxiv_2304_12162.finTwo_complex_divergence_overlap_counterexample` (exhibits `2 × 2`
    complex positive definite `X, Y` where `(v_0^* u_0)^2` has nonzero imaginary part and all
    three literal sums differ from `logDetDiv X Y`, `vonNeumannDiv X Y`, and `‖X - Y‖ ^ 2`,
    plus unitary `U', V'` with `(v'_0^* u'_1)^2 < 0`).
  - `Papers.arxiv_2304_12162.finThree_real_divergence_overlap_counterexample` (exhibits `3 × 3`
    real orthogonal/positive definite `X, Y` with non-symmetric doubly stochastic overlap
    `W ≠ Wᵀ` where all three literal real sums fail).
- **Sharp repairs**: `Papers.arxiv_2304_12162.cor_divergence_scalar_eigs_logDet`,
  `Papers.arxiv_2304_12162.cor_divergence_scalar_eigs_vonNeumann`,
  `Papers.arxiv_2304_12162.cor_divergence_scalar_eigs_frobenius`, and
  `Papers.arxiv_2304_12162.logDetDiv_nonscaledPrecond_eq_sum_eigenvalues` establish the
  formulas with `‖⟪u_i, v_j⟫‖ ^ 2`.

### 4. Inequality Direction in the Full-Rank `G` Condition-Number Bound (`preconditioning.tex:466`)

- **Source text (`arXiv:2304.12162`, `preconditioning.tex:466`)**: When `G` has full rank, the
  text deduces from `λ_n(P^{-1} S) ≤ 1 + λ_n(G)` (`preconditioning.tex:462`) that
  `κ_2(P^{-1} S) ≤ (1 + λ_{r+1}(G)) / (1 + λ_n(G))`.
- **Observation**: Combining `λ_1(P^{-1} S) ≥ 1 + λ_{r+1}(G)` (`preconditioning.tex:436`) with
  `0 < λ_n(P^{-1} S) ≤ 1 + λ_n(G)` yields the opposite inequality
  `κ_2(P^{-1} S) ≥ (1 + λ_{r+1}(G)) / (1 + λ_n(G))`, matching the paper's subsequent calculation
  `1 + λ_{r+1}(G) = κ_2(\widehat{S}_r^{-1} S) ≥ (1 + λ_{r+1}(G)) / (1 + λ_n(G))` at lines
  469–470.
- **Lean disproof (`Papers/arxiv_2304_12162/ConditionNumber.lean`)**:
  - `Papers.arxiv_2304_12162.exists_fullRank_cond2_le_counterexample` (`Q = 1`, `B = diag(2, 1)`,
    `r = 1`, `X = B.truncatedSVD 1`: both `cond2 ((precondFromFactor Q X)⁻¹ * S)` and
    `cond2 (precondCongruence Q X S)` equal `2`, while the right-hand bound equals `1`).
- **Sharp repairs**: `Papers.arxiv_2304_12162.cond2_precondCongruence_ge_fullRank` and
  `Papers.arxiv_2304_12162.cond2_precondFromFactor_inv_mul_ge_fullRank` prove the lower bound,
  and `Papers.arxiv_2304_12162.cond2_liftedPrecond_eq` establishes the condition number of the
  lifted preconditioner (`eq:fullrankG`).

### 5. Chebyshev Ratio in `eq:pcg:bound2` at Full Rank (`preconditioning.tex:700`)

- **Source text (`arXiv:2304.12162`, `preconditioning.tex:700`, Corollary 4 `cor:pcg_scaled`)**:
  States for general `r < rank(B)` that the `k`-th PCG iterate using `\widehat{S}_r` satisfies
  `‖x - x_k‖_S ≤ 2 ((√κ - 1)/(√κ + 1))^k ‖x - x_0‖_S` with `κ = (1 + λ_{r+1}(G)) / (1 + λ_n(G))`.
- **Observation**: By Theorem 1 (`thm:whSS_minimiser`), when `rank(B) = n` and `r ≥ 1`, the
  smallest eigenvalue of `\widehat{S}_r^{-1} S` is `1` (occurring with multiplicity `r`), not
  `1 + λ_n(G) > 1`. Consequently `κ_2(\widehat{S}_r^{-1} S) = 1 + λ_{r+1}(G)`. In particular, for
  `Q = I`, `B = diag(2, 1)`, `r = 1`, `k = 1`, `eq:pcg:bound2` evaluates to `κ = 1` and predicts zero
  error after `1` step even though `\widehat{S}_1^{-1} S = diag(1, 2)` has `2` distinct
  eigenvalues and `1`-step PCG does not reach the exact solution for `b = (1, 1)`, `x_0 = 0`.
- **Lean disproof (`Papers/arxiv_2304_12162/IterativePCG.lean`)**:
  - `Papers.arxiv_2304_12162.not_cor_pcg_scaled_bound2_fullRank_fin_two`
- **Sharp repairs (`Papers/arxiv_2304_12162/IterativePCG.lean`)**:
  - `Papers.arxiv_2304_12162.cor_pcg_scaled_chebyshev_universal` proves the valid universal
    Chebyshev bound with `κ = 1 + λ_{r+1}(G)` for all `r`.
  - `Papers.arxiv_2304_12162.cor_pcg_scaled_bound2_of_rank_lt_or_zero` and
    `Papers.arxiv_2304_12162.cor_pcg_scaled_bound2_of_rank_lt` prove `eq:pcg:bound2` verbatim
    whenever `B.rank < n` or `r = 0`.

### 6. Missing Unitary Conjugation in Remark 2 Schur Error Identity (`preconditioning.tex:1017`)

- **Source text (`arXiv:2304.12162`, `preconditioning.tex:1017`, Remark 2 `remark:partial_LDL`)**:
  Writes `U^* H U - H^{\mathrm{Nys}}\langle U_1\rangle = \begin{bmatrix} 0 & 0 \\ 0 & D_2 \end{bmatrix}`
  immediately after showing `H^{\mathrm{Nys}}\langle U_1\rangle = U L D_1 L^* U^*` (line 1011).
- **Observation**: The second term on the left-hand side omits the congruence `U^* (·) U`; the exact
  identity is `U^* (H - H^{\mathrm{Nys}}\langle U_1\rangle) U = \mathrm{diag}(0, D_2)`,
  equivalently `H - H^{\mathrm{Nys}}\langle U_1\rangle = U \mathrm{diag}(0, D_2) U^*`.
- **Lean disproofs (`Papers/arxiv_2304_12162/MatrixNearnessNystrom.lean`)**:
  - `Papers.arxiv_2304_12162.remark2_literal_schur_counterexample` (over any `[RCLike 𝕜]` on
    `Fin 1 ⊕ Fin 1`)
  - `Papers.arxiv_2304_12162.remark2_literal_schur_counterexample_finTwo` (`Fin 2`)
- **Sharp repairs**: `Papers.arxiv_2304_12162.sub_nystromApprox_eq_conj_schur` and
  `Papers.arxiv_2304_12162.sub_nystromApprox_eq_schur_ambient`.

### 7. Intermediate Proof Inequalities in Theorem 5 (`rsvd.tex:85, 123`)

- **Source text (`arXiv:2304.12162`, `rsvd.tex:85, 123`, proof of Theorem 5 `thm:expectation_of_sr`)**:
  1. Line 85 bounds `‖G⟨Ω⟩ - G_r‖_F` above by `‖G⟨Ω⟩ - G‖_F` in the `T_1` estimate.
  2. Line 123 asserts
     `\mathcal{D}_{\mathrm{LD}}(\widehat{S}_r, S) ≥ (n - r) f(λ_{\rank(B)}(G))` where
     `f(x) = 1/(1+x) - \log(1/(1+x)) - 1`, in order to prove the relative bound at `rsvd.tex:66`.
- **Observation**:
  1. Because `G_r` is the best rank-`r` Frobenius approximation to `G`, the inequality at line 85
     fails in general: for `n = 3`, `r = 1`, `p = 2`, `G = diag(2, 1, 1)`, and `Ω = I` (or almost
     every Gaussian `Ω`), `G⟨Ω⟩ = G` so `‖G⟨Ω⟩ - G‖_F = 0 < ‖G - G_1‖_F = ‖G⟨Ω⟩ - G_1‖_F`.
  2. When `rank(B) < n`, eigenvalues `λ_j(G)` with `j > rank(B)` vanish (`f(0) = 0`), so
     `\mathcal{D}_{\mathrm{LD}}(\widehat{S}_r, S)` has only `rank(B) - r` nonzero summands. Thus
     `(n - r) f(λ_{\rank(B)}(G))` at line 123 overcounts by `n - rank(B)` terms even under all
     hypotheses of Theorem 5 (`p ≥ 2`, `r + p ≤ rank(B)`), e.g., at `n = 3`, `r = 0`, `p = 2`,
     `Q = I`, `B = diag(1, 1, 0)`.
  3. **Both final bounds stated in Theorem 5 (`rsvd.tex:55-67`) nonetheless hold unconditionally**
     for all `2 ≤ p` and `r + p ≤ rank(B)`: orthogonal trace splitting preserves the literal
     `2 ε c_r` absolute bound (`thm_expectation_of_sr_absolute`), and combining the rank-sum bound
     (`logDetDiv_scaledRandPrecond_sub_le_rankSum`) with the square-root rank bound
     (`logDetDiv_scaledRandPrecond_sub_le_sqrtRank`) proves the literal `(n - r)` relative
     expectation bound (`thm_expectation_of_sr_relative`) unconditionally alongside the sharper
     `(rank(B) - r)` relative bound (`thm_expectation_of_sr_relative_rank`).
- **Lean disproofs (`Papers/arxiv_2304_12162/RandomizedBounds.lean`)**:
  - `Papers.arxiv_2304_12162.erratum_rsvd_line85_counterexample`
  - `Papers.arxiv_2304_12162.erratum_rsvd_line85_expectation_counterexample`
  - `Papers.arxiv_2304_12162.erratum_rsvd_line123_counterexample` (`Fin 3`, `Q = 1`,
    `B = diag(1, 1, 0)`, `r = 0`, `p = 2`, verifying `2 ≤ p ∧ r + p ≤ B.rank ∧ 0 < B.rank ∧ B.rank < 3`)
- **Sharp proofs (`Papers/arxiv_2304_12162/RandomizedPreconditioning.lean`, `Papers/arxiv_2304_12162/RandomizedBounds.lean`)**:
  - `Papers.arxiv_2304_12162.logDetDiv_scaledRandPrecond_sub_le_rankSum`,
    `Papers.arxiv_2304_12162.logDetDiv_scaledRandPrecond_sub_le`, and
    `Papers.arxiv_2304_12162.logDetDiv_scaledRandPrecond_sub_le_sqrtRank`
  - `Papers.arxiv_2304_12162.thm_expectation_of_sr_absolute` (literal `2 ε c_r`)
  - `Papers.arxiv_2304_12162.thm_expectation_of_sr_relative` (literal `n - r` unconditionally)
  - `Papers.arxiv_2304_12162.thm_expectation_of_sr_relative_rank` (tighter `B.rank - r`)

### 8. Tail Probability Sign Typo in Theorem 6 (`rsvd.tex:146, 154`)

- **Source text (`arXiv:2304.12162`, `rsvd.tex:146, 154`, Theorem 6 `thm:point_probability_of_sr`)**:
  States that the suboptimality bound holds with probability `1 - 2 t^{-p} + e^{-u^2 / 2}` for
  `u, t ≥ 1`.
- **Observation**: The `+` before `e^{-u^2 / 2}` is a sign typo; e.g. at `t = 2, p = 4, u = 1`,
  `1 - 2 t^{-p} + e^{-u^2 / 2} > 1`. Applying the union bound to Halko–Martinsson–Tropp
  [Theorem 10.7] yields the valid probability lower bound `1 - 2 t^{-p} - e^{-u^2 / 2}`.
- **Lean disproof (`Papers/arxiv_2304_12162/RandomizedBounds.lean`)**:
  - `Papers.arxiv_2304_12162.erratum_rsvd_line146_counterexample`
- **Sharp repair**: `Papers.arxiv_2304_12162.thm_point_probability_of_sr` proves the high-probability
  bound with `1 - 2 * t ^ (-(p : ℝ)) - Real.exp (-u ^ 2 / 2)` for all `1 ≤ t`, `0 ≤ u` (in
  particular `u ≥ 1`).

### 9. Single-Step vs. Stacked State Dimension in 4D-VAR Rank Bound (`var.tex:150`)

- **Source text (`arXiv:2304.12162`, `var.tex:149-151`)**: Writes "Since the number of observations
  is always smaller than the state space, `rank(G) < n` so by Theorem 2,
  the preconditioner `\widehat{S}_r` minimises the condition number...".
- **Observation**: In the 4D-VAR Gauss–Newton system (`eq:boldmatrices`, `eq:var:scaled`), `G` is
  an `s × s` matrix with stacked dimension `s = (N + 1) n`, whereas `n` is the single-step spatial
  state dimension and `m < n` is the per-step observation count. Thus `m < n` yields
  `rank(G) ≤ (N + 1) m < (N + 1) n = s` (which is the condition needed to invoke Theorem 2 on the
  `s × s` system), whereas `rank(G) < n` fails whenever `(N + 1) m ≥ n` — both in the paper's
  heat-equation setup (`N = 99, m = 500, n = 1000`, where `(N + 1) m = 50000 ≥ 1000`) and in small
  instances such as `N = 1, m = 1, n = 2` (`rank(G) = 2 = n < 4 = s`).
- **Lean disproof (`Papers/arxiv_2304_12162/SplittingAndExperiments.lean`)**:
  - `Papers.arxiv_2304_12162.erratum_var_line150_counterexample` (exhibits `N = 1, m = 1, n = 2`
    satisfying `m < n`, `B.PosDef`, `∀ k, (Q k).PosDef`, `∀ k, (R k).PosDef`, `IsUnit Q_var`,
    `B_var.PosSemidef`, `¬ (scaledMat Q_var B_var).rank < 2`, and
    `(scaledMat Q_var B_var).rank < Fintype.card (Fin 2 × Fin 2)`)
- **Sharp repairs (`Papers/arxiv_2304_12162/SplittingAndExperiments.lean`)**:
  - `Papers.arxiv_2304_12162.rank_scaledMat_fourDVar_lt_card` (proves
    `(scaledMat Q_var B_var).rank ≤ (N + 1) * m < (N + 1) * n = Fintype.card (Fin (N + 1) × Fin n)`)
  - `Papers.arxiv_2304_12162.fourDVar_scaledPrecond_cond2_minimiser`,
    `Papers.arxiv_2304_12162.heat_fourDVar_cond2_minimiser`, and
    `Papers.arxiv_2304_12162.heat_fourDVar_paper_params`

### Minor Display & Notation Typos

In addition to the nine mathematical discrepancies above, the compiled LaTeX contains minor
non-blocking typographical slips handled cleanly in the formalization:

- `preconditioning.tex:714`: writes the supremum in `eq:pcg:bound1` is over `λ_{j+r}(G)` and `0`
  instead of `1 + λ_{j+r}(G)` and `1` (`cor_pcg_scaled_bound1_tail`).
- `preconditioning.tex:1005`: writes `= L D_1 L` omitting `^*` on the rightmost factor `L^*`
  (`partialLDL_truncation_eq`).
- `rsvd.tex:100`: in Horn's inequality (`eq:horn_ineq`), prints `λ_1(X) + λ_j(X)` instead of
  `λ_1(X) + λ_j(Y)`.
- `numerical_results.tex:93`: writes `F_{11}` instead of `F_{11}^*` in the rightmost upper
  triangular factor of `P_{pchol}` (`partialCholeskyPrecond` uses `F₁₁ᴴ`).
- `numerical_results.tex:123, 125`: Table 1 has an unbalanced `)` in the definition of the
  nonscaled randomized preconditioner (`\tilde{S}\langle\Omega\rangle := A + \widehat{B}\langle\Omega\rangle)`)
  and a missing `)` in the parenthetical reference to the nonscaled Nyström preconditioner equation
  (`eq:nonscaledNys` in Section 5.1).
- `var.tex:220`: describes `c = 0.005` in `eq:rank_variation` as `0.05%` instead of `0.5%`.
