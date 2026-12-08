# Dynamical Properties of Coarse-Grained Linear SDEs (`arXiv:2302.06535v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Thomas Hudson and Xingjie Helen Li, *Dynamical properties of coarse-grained
linear SDEs* (`arXiv:2302.06535v2`, 2023-02-13), strictly inside `namespace Papers.arxiv_2302_06535`
under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

> **Important Scope Notice (Refuted Multi-Dimensional Claims):** Three multi-dimensional claims in
> Section 4 of `arXiv:2302.06535v2` — **Theorem 4.1**, **Theorem 4.2**, and **Corollary 1** — are
> mathematically false as stated when the coarse-grained dimension satisfies `n ≥ 2`. Rather than
> weakening statements or adding false hypotheses, all sound upstream theory and Sections 2–5 are
> formalized in full, explicit standing-hypothesis non-vacuity witnesses and universal
> standard-Lean-axiom disproof theorems are proved for the refuted multi-dimensional statements,
> and valid scalar (`n = 1` / `d = 1`), trace, MSD, spectral-order (`eigenvaluesInc`),
> `(1 - C).PosDef`, conditional, and invariant-subspace forms are formalized in their place. See
> [Formalization Notes](#formalization-notes).

## Source & Attribution

- **Title**: *Dynamical properties of coarse-grained linear SDEs*
- **Author(s)**: Thomas Hudson, Xingjie Helen Li
- **Copyright**: Copyright © 2023 Thomas Hudson, Xingjie Helen Li (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.06535 (`arXiv:2302.06535v2`, 2023-02-13); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0;
  see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes)
  are an AI-generated mathematical formalization adapted from the source preprint. No endorsement
  by or affiliation with the original authors or copyright holders is implied.

## Module Map

- `Papers/arxiv_2302_06535/`: Root aggregator exporting all eight paper modules.
- `Papers/arxiv_2302_06535/Basic.lean`: Coarse-graining projections (`HasOrthonormalRows`,
  `cgNormalize`, `IsOrthogonalComplementRows`), block submatrices (`cgDirectDrift`, `cgOrthDrift`,
  `cgCoupling`), effective drift `B` (`cgEffectiveDrift`) and rescaling `C` (`cgRescaling`), Schur
  identities, Loewner orderings (`B ≤ A₀`, `C ≤ 1`), exponential intertwining, Frobenius monotonicity,
  and statistical observables (`cgAutocovFull`, `cgAutocovApp1`, `cgAutocovApp2`, `cgMSDFullZero`,
  `cgMSDApp1`, `cgMSDApp2`).
- `Papers/arxiv_2302_06535/Equilibrium.lean`: Pathwise Mori–Zwanzig elimination (`cgBlock_from_fullSDE`,
  `cgMoriZwanzig_elimination`), improper kernel integrals (`integral_Ici_cg{Memory,Noise}Kernel_*`),
  Approach 2 split/merged noise Gaussian law equivalence (`cgApp2_noiseLaw_eq`), Hurwitz stability
  and Lyapunov identities, exact equivalence Lemma 1 (`thm_equivalenceLemma`), and Proposition 1
  ergodicity and Gaussian equilibrium pushforward agreement (`tendsto_app*_equilibrium`,
  `app*EquilibriumMeasure_eq_map_fullEquilibriumMeasure*`).
- `Papers/arxiv_2302_06535/Autocovariance.lean`: Hilbert-space MSD/covariance identities
  (`meanSqDisplacement_eq_norm_sq_add_trace_covMatrix`), finite-time Ornstein–Uhlenbeck two-time
  covariances (`ouTwoTimeCov_full_eq`, `ouTwoTimeCov_app{1,2}_eq`), stationary `t → +∞` limits
  (Table 1), and short-time Taylor expansions (Eq. (4.6)).
- `Papers/arxiv_2302_06535/MatrixJensen.lean`: Theorem 4.1 — operator-convex
  (Hansen–Pedersen), scalar `n = 1`, Rayleigh, Peierls–Bogoliubov trace, and spectral-order
  (Antezana–Massey–Stojanoff) forms, plus the `N = 3, n = 2` counterexample and disproofs.
- `Papers/arxiv_2302_06535/TwoDimensional.lean`: Pointwise and `L¹` Frobenius error metrics
  (`cgAbsError`, `cgRelError`, `cgL1MeanAbsError`, `cgL1MeanRelError`), non-vanishing denominator
  guards, and closed-form 2D drift/projection/autocovariance formulas (`drift2D`, `proj2D`, `B2D`,
  `C2D`, `R2D`, `R1_2D`, `R2_2D`).
- `Papers/arxiv_2302_06535/TwoDimensionalAsymptotics.lean`: Theorem 5.1 (`λ → +∞`, plus repaired
  Appendix A.4 `O(λ⁻³)` expansion `R2_2D_longtime_expansion_order3` and
  `appendixA4_coeff_ne_true_coeff`), `shortTimeRegimeFilter`, Theorem 5.2 (`τ ≪ λ⁻¹ ≪ 1`), and
  Section 5.3 summary bounds.
- `Papers/arxiv_2302_06535/GlobalBounds.lean`: Theorem 4.2 — valid scalar `n = 1`, trace, MSD
  (`cgMSDFullZero_le_cgMSDApp1`), spectral-order (`eigenvaluesInc`), and `(1 - C).PosDef`
  small-lag nonpositivity bounds, plus the `N = 3, n = 2` counterexamples and disproofs.
- `Papers/arxiv_2302_06535/GlobalCoarsening.lean`: Corollary 1 — tower identities, stationary
  `limUnder` bridges, valid `d = 1`, trace, spectral-order, conditional Loewner-chain, and
  `RowsSpanEigenvectors` results, plus the `N = 3, n = 2, d = 1` spectral-decay counterexamples
  and disproofs.

## Verification

All definitions, positive theorems, repaired asymptotics, non-vacuity witnesses, and universal
disproofs in `Papers/arxiv_2302_06535/` compile cleanly under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`) using canonical shared carriers from `Mathlib`,
`TauCeti`, and `PaperLib` (`PaperLib.Analysis.Matrix.{Loewner.Basic,PosSemidefProjection,Interlacing,HurwitzLyapunov}`,
`PaperLib.Analysis.ODE.RouthHurwitz`).

## Formalization Notes

This note documents source-paper discrepancies observed during the Lean 4 formalization of:
Thomas Hudson and Xingjie Helen Li, *Dynamical properties of coarse-grained linear SDEs*,
`arXiv:2302.06535v2` (2023-02-13), compiled LaTeX source
`LinearCG_MMS_accepted.tex`.

---

### Refuted Multi-Dimensional Claims (Section 4)

### 1. Theorem 4.1 (Section 4.5, `LinearCG_MMS_accepted.tex:509-533`)
- **Source statement**: Asserts that for any monotone convex function `f : (0, +∞) → ℝ`,
  symmetric positive definite `A ∈ ℝ^{N × N}`, and `Φ ∈ ℝ^{n × N}` with `Φ Φ* = I_n` (and
  general full-row-rank `Φ` with `Σ = √(Φ Φ*)`),
  `f(Φ A Φ*) ≤ Φ f(A) Φ*` and `Σ* f(Σ⁻¹ Φ A Φ* (Σ*)⁻¹) Σ ≤ Φ f(A) Φ*` in the Loewner order.
- **Disproof**: The proof cites Proposition 5.2(1) of Antezana–Massey–Stojanoff (2007), which gives
  eigenvalue majorization / spectral order (`eigenvaluesInc`) rather than the Loewner order when
  `n ≥ 2`. Scalar monotonicity and convexity do not imply operator convexity. For `N = 3`, `n = 2`,
  `tridiagCounterexampleA = [[2, 1, 0], [1, 2, 1], [0, 1, 2]]`, `coordProj23 = [[1, 0, 0], [0, 1, 0]]`,
  and strictly monotone convex `f(x) = x ^ 3` on `(0, +∞)`, testing `v = ![4, -1]` gives quadratic
  form `-2 < 0` on `Φ f(A) Φᵀ - f(Φ A Φᵀ)`:
  - `Papers.arxiv_2302_06535.not_loewner_jensen_pow_three` (and strict PD form
    `Papers.arxiv_2302_06535.not_posDef_jensen_pow_three`)
  - `Papers.arxiv_2302_06535.not_isPosDefOperatorConvexOn_pow_three`
  - Universal literal disproofs under all Section 2 and Theorem 4.1 hypotheses:
    `Papers.arxiv_2302_06535.not_th_jensen_orthonormal` and
    `Papers.arxiv_2302_06535.not_th_jensen_normalized`
  - Standing-hypothesis non-vacuity witness:
    `Papers.arxiv_2302_06535.exists_th_jensen_standing_witness`
- **Formalized valid replacements** (`Papers/arxiv_2302_06535/MatrixJensen.lean`):
  - Hansen–Pedersen (2003) operator-convex Loewner inequalities:
    `cfc_conj_le_of_isPosDefOperatorConvexOn`, `cfc_sqrt_conj_le_of_isPosDefOperatorConvexOn`
  - Scalar (`n = 1`, `[Subsingleton κ]`) Loewner inequalities:
    `cfc_conj_le_of_subsingleton`, `cfc_sqrt_conj_le_of_subsingleton`
  - Rayleigh-quotient and Peierls–Bogoliubov trace inequalities:
    `cfc_conj_rayleigh_le`, `trace_cfc_conj_le_of_convexOn`
  - Antezana–Massey–Stojanoff spectral-order (`eigenvaluesInc`) inequalities:
    `eigenvaluesInc_cfc_conj_le_of_monotoneOn_convexOn`,
    `eigenvaluesInc_cfc_conj_le_of_antitoneOn_convexOn`

### 2. Theorem 4.2 (Section 4.6, `LinearCG_MMS_accepted.tex:539-555`, Appendix A.2 `1017-1072`)
- **Source statement**: Asserts four global (`τ > 0`) Loewner inequalities between `R(τ)` and
  `R₁(τ)` / `R₂(τ)`, plus a `∃ τ* > 0` small-lag sandwich `[0, τ*]` for `R(τ) - R₂(τ)`, in general
  dimensions `n < N`.
- **Disproof**: Appendix A.2 applies the general Loewner claim of Theorem 4.1 in `n ≥ 2` to non
  operator-convex kernels (moreover `g(x) = ½ τ² / x - x e⁻(τ/x)` at `LinearCG_MMS_accepted.tex:1029`
  is antitone rather than monotone increasing), assumes `C` and `B` commute (`C B⁻¹ C = B⁻¹`,
  falsified by `Papers.arxiv_2302_06535.rescaling_mul_inv_drift_mul_rescaling_ne`), assumes
  conjugation by `C^{1/2}` preserves Loewner order against non-commuting matrices (`1048–1050`),
  and assumes `R(τ) - R₂(τ) ≤ 0` on `[0, τ*]` even when `1 - C` is singular (`1068–1071`). On
  `(tridiagCounterexampleA, coordProj23)` (`N = 3, n = 2`), all four global Loewner inequalities,
  the small-lag sandwich, and small-lag Approach 2 nonpositivity fail near `τ = 0`:
  - `Papers.arxiv_2302_06535.not_loewner_ndError_app1_lower`
  - `Papers.arxiv_2302_06535.not_loewner_ndError_app1_upper`
  - `Papers.arxiv_2302_06535.not_loewner_ndError_app2_lower`
  - `Papers.arxiv_2302_06535.not_loewner_ndError_app2_upper`
  - `Papers.arxiv_2302_06535.not_loewner_ndError_app2_small_time`
  - `Papers.arxiv_2302_06535.not_loewner_ndError_app2_nonpos_singular`
  - Universal literal disproofs under all Section 2 and Theorem 4.2 hypotheses:
    `Papers.arxiv_2302_06535.not_thm_ndError_app1_lower`,
    `Papers.arxiv_2302_06535.not_thm_ndError_app1_upper`,
    `Papers.arxiv_2302_06535.not_thm_ndError_app2_lower`,
    `Papers.arxiv_2302_06535.not_thm_ndError_app2_upper`, and
    `Papers.arxiv_2302_06535.not_thm_ndError_app2_small_time`
  - Standing-hypothesis non-vacuity witness:
    `Papers.arxiv_2302_06535.exists_ndError_standing_witness`
- **Formalized valid replacements** (`Papers/arxiv_2302_06535/GlobalBounds.lean`):
  - Scalar (`n = 1`, `[Subsingleton κ]`) Loewner bounds:
    `cgAutocovApp1_le_cgAutocovFull_of_subsingleton`,
    `cgAutocovFull_sub_cgAutocovApp1_le_of_subsingleton`,
    `smul_cgRescaling_sub_one_le_cgAutocovFull_sub_cgAutocovApp2_of_subsingleton`,
    `cgAutocovFull_sub_cgAutocovApp2_le_of_subsingleton`,
    `cgAutocovFull_sub_cgAutocovApp2_small_time_of_subsingleton`
  - Arbitrary-dimension trace, MSD (`D ≤ D₁`), and spectral-order (`eigenvaluesInc`) bounds:
    `trace_cgAutocovApp1_le_cgAutocovFull`, `trace_cgAutocovFull_sub_cgAutocovApp1_le`,
    `cgMSDFullZero_le_cgMSDApp1`, `eigenvaluesInc_cgAutocovApp1_le_cgAutocovFull`,
    `eigenvaluesInc_cgAutocovApp1_upper_le`
  - Arbitrary-dimension small-lag Approach 2 nonpositivity and upper sandwich under `(1 - C).PosDef`:
    `exists_small_tau_cgAutocovFull_sub_cgAutocovApp2_le_zero` (with non-vacuity witness
    `exists_posDef_one_sub_cgRescaling_witness`).

### 3. Corollary 1 (Section 4.7, `LinearCG_MMS_accepted.tex:580-599`, Appendix A.3 `1075-1106`)
- **Source statement**: Claims progressive coarse-graining Frobenius monotonicity
  Eq. (4.7) (`lim_t ‖Y R_full Y* - X R₁(Φ) X*‖_F ≤ lim_t ‖Y R_full Y* - R₁(Y)‖_F`)
  and Eq. (4.8) (`lim_t ‖X R₁(Φ) X* - R₁(Y)‖_F ≤ lim_t ‖Y R_full Y* - R₁(Y)‖_F`)
  for `Y = X Φ` with `X X* = I_d`, `Φ Φ* = I_n`, `d < n < N`.
- **Disproof**: Appendix A.3 relies on the multi-dimensional `n ≥ 2` Loewner step
  `X R₁(Φ, τ) X* ≤ R(X Φ, τ)`. Because an intermediate `n = 2` projection can retain an eigenvalue
  strictly below the decay rate of the coarsest `1`-dimensional projection, we construct
  `coarseningCounterexampleA = Q * diag(1, 10, 30) * Qᵀ`, `coordProj23`, and
  `coarseningCounterexampleX = !![1 / √5, -2 / √5]` (`N = 3, n = 2, d = 1`) where the intermediate
  covariance decays slower than `e^(-(9/5) τ)` while both full and coarsest covariances decay at
  least as fast as `e^(-10 τ)`, reversing both inequalities for large lag `τ`:
  - `Papers.arxiv_2302_06535.not_cor_coarsening_intermediate_le_full`
  - `Papers.arxiv_2302_06535.not_cor_coarsening_upper_bound_coarest`
  - `Papers.arxiv_2302_06535.not_cor_coarsening_coarest_vs_intermediate`
  - Stationary `limUnder atTop` forms:
    `Papers.arxiv_2302_06535.not_cor_coarsening_limUnder_upper_bound_coarest`,
    `Papers.arxiv_2302_06535.not_cor_coarsening_limUnder_coarest_vs_intermediate`
  - Universal literal disproofs under all Section 2 and Corollary 1 hypotheses:
    `Papers.arxiv_2302_06535.not_cor_coarsening_upper_bound_coarest_universal` and
    `Papers.arxiv_2302_06535.not_cor_coarsening_coarest_vs_intermediate_universal`
  - Standing-hypothesis non-vacuity witness:
    `Papers.arxiv_2302_06535.exists_cor_coarsening_standing_witness`
- **Formalized valid replacements** (`Papers/arxiv_2302_06535/GlobalCoarsening.lean`):
  - `d = 1` coarsest-vs-intermediate Loewner bound (`cgAutocovApp1_comp_le_conj_of_subsingleton`),
    trace and `eigenvaluesInc` bounds (`trace_cgAutocovApp1_comp_le_*`,
    `eigenvaluesInc_cgAutocovApp1_comp_le_*`)
  - Conditional Loewner-chain monotonicity (`cor_coarsening_of_loewner_chain`,
    `cor_coarsening_limUnder_of_loewner_chain`, non-vacuity witness
    `exists_cor_coarsening_loewner_chain_witness`)
  - Invariant-subspace collapse (`cor_coarsening_of_rowsSpanEigenvectors`,
    `cor_coarsening_limUnder_of_rowsSpanEigenvectors`)

Downstream results not formalized (depend on refuted Theorem 4.1, Theorem 4.2, and Corollary 1):
The refuted multi-dimensional (`n ≥ 2`) Loewner inequalities of Theorem 4.1 and Theorem 4.2, as
well as the general progressive-coarsening Frobenius/Loewner monotonicity claims of Corollary 1,
are falsified and therefore omitted as positive theorems (replaced by the disproofs and valid
regimes above); additionally, the empirical numerical simulations in Section 6 and Conclusion prose
in Section 7 lie outside deductive theorem-proving scope (while the Section 6.2 tridiagonal
structure underlies the `N = 3` counterexample).

---

### Repairable Discrepancies and Minor Source Typos

### 4. Appendix A.4 `λ⁻²` Coefficient in `β R₂(τ)` (`LinearCG_MMS_accepted.tex:1150`)
- **Discrepancy**: Line `1150` displays the `λ⁻²` numerator as `1 + (τ - 1/2) tan² θ`, whereas
  expanding `(cos² θ + λ⁻¹ sin² θ) exp(-τ - (τ/λ - τ/λ²) tan² θ)` yields `1 + (τ/2 - 1) tan² θ`
  (`Papers.arxiv_2302_06535.appendixA4_coeff_ne_true_coeff`). At `τ = 1`, `1 - 1/2 = -(1/2 - 1) = 1/2`,
  so the absolute value in Eq. (5.10) (`LinearCG_MMS_accepted.tex:706`) has the true factor
  `|1 - ½ tan² θ|`.
- **Resolution**: Formalized with the true coefficient `(τ / 2 - 1)` in
  `Papers.arxiv_2302_06535.R2_2D_longtime_expansion_order3` and downstream Theorem 5.1 results
  (`TwoDimensionalAsymptotics.lean`).

### 5. Section 5.3 Summary Eq. (5.16) (`LinearCG_MMS_accepted.tex:761`)
- **Discrepancy**: Omits `+ O(λ⁻³)` on Approach 2 relative error at `τ = 1` (present in
  Eq. (5.10) at line `706`).
- **Resolution**: Formalized with `+ O(λ⁻³)` in `thm_2Derror_longtime_app2_rel_lag1` and
  `thm_2Derror_longtime_app2_cgRelError_lag1`.

### 6. Appendix A.5 Intermediate Step Note (`LinearCG_MMS_accepted.tex:1173`)
- **Discrepancy**: Appendix A.5 (`1173`) writes `R(τ)⁻¹ = β sec² θ + O(τ) + O(λ τ²)`, omitting
  the `O(λ⁻¹)` contribution from `(λ⁻¹ sin² θ) e^(-λ τ)`. In the final relative-error formula of
  Theorem 5.2 (Eq. (5.12), `LinearCG_MMS_accepted.tex:728`), multiplying the leading
  `O((λ - 1) τ²)` numerator by `O(λ⁻¹)` is absorbed into `O(τ²)`, so Theorem 5.2 itself holds as
  stated along `τ ≪ λ⁻¹ ≪ 1` (`θ ∈ (-π/2, π/2)`).
- **Resolution**: Formalized directly in `TwoDimensionalAsymptotics.lean` along
  `shortTimeRegimeFilter` (`thm_2Derror_shorttime_app1_*`, `thm_2Derror_shorttime_app2_*`).

### 7. Minor Typographical Notes (`LinearCG_MMS_accepted.tex`)
- **Line `258`**: Improper integral `I₁` prints `A⁻¹` instead of `A₁⁻¹` (formalized with
  `cgOrthDrift` `A₁⁻¹` in `integral_Ici_cgMemoryKernel_zero`).
- **Lines `457, 484`**: Displayed definitions of `D₁(t)` and `D₂(t)` omit `tr[...]` (included in
  Table 1 lines `494-495` and formalized with `trace` in `cgMSDApp1`, `cgMSDApp2`).
- **Line `507`**: Loewner `A ≤ B` prose says "positive definite" rather than positive semidefinite
  (our Theorem 4.1 counterexample refutes both `PosSemidef` and `PosDef`).
- **Lines `1031, 1045, 1082, 1103`**: Typographical substitutions of `t` for `τ` (`1031, 1045, 1082`),
  a misplaced inverse exponent at `1031`, and an omitted transpose `*` on `Y` at `1103`.
