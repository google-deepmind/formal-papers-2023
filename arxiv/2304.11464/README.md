# Formalization of arXiv:2304.11464v2

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Hashmi, Pougkakiotis, and Kalogerias,
*"Model-Free Learning of Two-Stage Beamformers for Passive IRS-Aided Network Design"*
(`arXiv:2304.11464v2`, compiled source `zosga_arxiv_revision_1.tex`).

All definitions, intermediate lemmas, main convergence theorems, repaired complexity bounds,
sumrate case-study properties, Case 1 Appendix B regularity derivations, repaired general-`(F, H)`
envelope regularity theorems, non-vacuity witnesses, and formal counterexamples/refutations are
verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero
`sorry`s. Five mathematical discrepancies in the preprint — including the refuted Remark 3
uniform-in-`S` `O(√S ε^{-4})` complexity scaling and the refuted Appendix B Case 2 SSOSC
specialization to `(2SSRM)` — together with sharp repairs and formal counterexamples are documented
in [Formalization Notes](#formalization-notes).

## Source & Attribution

- **Title**: *Model-Free Learning of Two-Stage Beamformers for Passive IRS-Aided Network Design*
- **Author(s)**: Hassaan Hashmi, Spyridon Pougkakiotis, Dionysios S. Kalogerias
- **Copyright**: Copyright © 2023 Hassaan Hashmi, Spyridon Pougkakiotis, Dionysios S. Kalogerias (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.11464 (`arXiv:2304.11464v2`); arXiv eess.SY (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

### Paper Formalization (`Papers/arxiv_2304_11464/`)

- [`Papers/arxiv_2304_11464/`](Papers/arxiv_2304_11464/): Root entry point importing all twelve
  paper modules.
- [`Defs.lean`](Papers/arxiv_2304_11464/Defs.lean): Two-stage stochastic problem `(2SP)` / `(SSP)` / `(FSP)`, Wirtinger
  cogradient `wirtingerCograd`, compositional gradient `compWirtingerGrad`, central Gaussian
  channel approximation `zoChannelGradApprox`, compositional approximation `zoCompGradApprox`,
  sample estimator `zoSampleGradEst`, projected ZoSGA trajectory `zoSGATraj`, standing assumptions
  (`AssumptionA`, repaired `AssumptionAExtended`, global `AssumptionAZO`, and `AssumptionB`),
  constants `zosgaC1` / `zosgaC2`, and Section IV MISO downlink sumrate definitions (`sumrateSINR`,
  `sumrateUtility`, `powerBall`, `ssrmLagrangian`, `ssrmLagrangianWrongSign`).
- [`PreliminaryResults.lean`](Papers/arxiv_2304_11464/PreliminaryResults.lean): Section II.C–D and Appendix A, covering
  Lemma 1 (`hasGradientAt_secondStageObj`, `wirtingerDeriv_comp_secondStageObj_eq`), Lemma 2
  (`exists_bound_wirtingerCograd_of_assumptionA`, `norm_compWirtingerGrad_le`), Lemma 3
  (`exists_isWeaklyConvexOn_secondStageVal_of_assumptionAExtended`), Theorem 4
  (`firstStageObj_regularity_and_gradient_of_assumptionAExtended` and interior-point variant
  `firstStageObj_regularity_and_gradient_interior_of_assumptionA`), and zeroth-order channel/chain
  bridges (`zoChannelGradApprox_eq_integral_centralGaussianDiff`,
  `norm_zoCompGradApprox_sub_compWirtingerGrad_le`,
  `norm_zoCompGradApprox_sub_compWirtingerGrad_le_mul`).
- [`MoreauMcShaneBridge.lean`](Papers/arxiv_2304_11464/MoreauMcShaneBridge.lean): Global Lipschitz continuity of
  `firstStageObj` on `Θ`, convex McShane extension `firstStageGlobalNegExt`, and composite
  Moreau-envelope / proximal calculus (`proxMapPhi_mem`, `moreauEnvPhi_eq_add_div`,
  `moreauEnvPhi_add_le`, `hasGradientAt_moreauEnvPhi`, `gradient_moreauEnvPhi`,
  `lipschitzWith_gradient_moreauEnvPhi`, `le_moreauEnvPhi`).
- [`ZoSGAMomentBias.lean`](Papers/arxiv_2304_11464/ZoSGAMomentBias.lean): Lemma 5 sample gradient second-moment bound
  (`norm_zoSampleGradEst_le`, `integral_norm_zoSampleGradEst_sq_le`,
  `integral_norm_zoSampleGradEst_sq_le_two_mul_zosgaC2`) and Lemma 6 Fubini expectation bridge and
  `O(|μ|)` bias bounds (`integral_zoSampleGradEst_eq_expected_zoCompGradApprox`,
  `norm_expected_zoCompGradApprox_sub_grad_le_sharp`, `norm_expected_zoCompGradApprox_sub_grad_le`).
- [`ConvergenceAnalysis.lean`](Papers/arxiv_2304_11464/ConvergenceAnalysis.lean): Theorem 7 one-step expected
  Moreau-envelope descent (`moreauEnvPhi_step_descent`), arbitrary-stepsize convergence Eq. `(7)`
  (`zosga_moreau_convergence`), and constant-stepsize convergence Eq. `(8)`
  (`zosga_moreau_convergence_const_step`).
- [`ComplexityRate.lean`](Papers/arxiv_2304_11464/ComplexityRate.lean): Remark 3 explicit `ε`-stationarity thresholds
  (`zosga_eps_stationarity_of_params`) and repaired dimension-uniform `O(S^2 ε^{-4})` rate
  corollary (`zosga_complexity_uniform_dims`).
- [`SumrateCaseStudy.lean`](Papers/arxiv_2304_11464/SumrateCaseStudy.lean): Section IV `(2SSRM)` regularity and KKT
  properties (`contDiff_sumrateUtility`, `sumrate_bounded_on_powerBall`,
  `sumrate_satisfies_A1_A2_A5`, `norm_sq_eq_of_isMaxOn_sumrateUtility`,
  `sumrate_strict_complementarity`, `sumrate_existsUnique_kkt_multiplier`).
- [`WeakConcavityConditions.lean`](Papers/arxiv_2304_11464/WeakConcavityConditions.lean): Appendix B (`SecondStageSSOSC`,
  `SecondStageSSOSCLiteral`, bordered KKT Jacobian `kktBorderedMap`, Case 1 implicit-function `C²`
  regularity `case1_secondStageVal_contDiff_and_weaklyConcave`, Lemma 8
  `secondStageArgmax_nonempty_isCompact`, Berge value continuity `continuousOn_secondStageVal_of_compact`,
  and repaired general-`(F, H)` `UniformHolderErrorBound` selection/differentiability/weak-concavity
  theorems corresponding to Lemmas 9–10 and Theorem 11:
  `exists_tendsto_selection_of_holderErrorBound`,
  `hasFDerivAt_secondStageVal_of_holderErrorBound`,
  `holderErrorBound_secondStageVal_lipschitzGrad_and_weaklyConcave`).
- [`ErrataAndWitnesses.lean`](Papers/arxiv_2304_11464/ErrataAndWitnesses.lean): Formal counterexamples witnessing Errata
  1–3 (`erratum1_boundary_nondiff_counterexample`, `erratum2_local_A3_zo_bias_counterexample`,
  `erratum3_lagrangian_wrong_sign_counterexample`, `erratum3_sumrate_wrong_sign_counterexample`)
  and explicit joint non-vacuity witnesses (`joint_standing_hypotheses_nonvacuous`,
  `case1_ssosc_witness`).
- [`ComplexityErratum.lean`](Papers/arxiv_2304_11464/ComplexityErratum.lean): Erratum 4 counterexample refuting Remark 3's
  uniform-in-`S` `O(√S ε^{-4})` complexity claim (`erratum4_remark2_sqrtS_scaling_counterexample`).
- [`SumratePhaseRefutation.lean`](Papers/arxiv_2304_11464/SumratePhaseRefutation.lean): `U(1)` phase singularity and
  unconditional refutation of Appendix B Case 2 SSOSC on `(2SSRM)` (`sumrate_phase_singularity`,
  `case2_sumrate_ssosc_refuted`, `case2_sumrate_ssosc_refuted_nonvacuous`).
- [`AppendixErrataAndWitnesses.lean`](Papers/arxiv_2304_11464/AppendixErrataAndWitnesses.lean): Erratum 5 bidirectional
  inequivalence between `SecondStageSSOSC` and `SecondStageSSOSCLiteral`
  (`erratum5_ssosc_vs_literal_inequivalence`) and non-vacuity witness for the repaired
  general-`(F, H)` multi-maximizer theory (`repaired_holder_ssosc_nonunique_witness`).

### Reusable Mathematical Foundations (`PaperLib/`)

- `PaperLib.Optimization.NonsmoothOptimization.WeaklyConvexRegularity`: `C²` Hessian-bound weak
  convexity, Rockafellar lower-`C²` parametric envelopes, Vial's `C¹` theorem for doubly weakly
  convex functions, Danskin supporting-envelope gradient equality, and Bochner integral
  preservation of weak convexity/concavity.
- `PaperLib.Optimization.GaussianSmoothing.CentralDifference`: Symmetric central two-point
  Gaussian finite-difference Jacobian estimator `Optimization.centralGaussianDiff`, Banach-valued
  Stein unbiasedness, `|μ| L₁ √d` bias bound, and second-moment bound.

## Formalization Notes

- **Theorem 4 and `M_U` / `L442`**: Lemma 3 constructs a deterministic weak-convexity constant
  `rho_hat > 0`, making Remark 2 (integrability of `rho_hat`) immediate. Undeclared `M` in
  Lemma 6 (`zosga_arxiv_revision_1.tex:346`) and Theorem 7 (`zosga_arxiv_revision_1.tex:378`) is
  parameterized consistently as `M_U`, and Theorem 7 uses the constant-stepsize formula from its
  statement (`zosga_arxiv_revision_1.tex:385`, correcting the omitted `ρ` in the proof recap at
  `zosga_arxiv_revision_1.tex:442`).
- **Appendix B Case 2 unrefereed preprint citation**: In `zosga_arxiv_revision_1.tex:791–797`,
  the preprint derives a real-analytic Łojasiewicz inequality via Bolte–Daniilidis–Lewis (2007)
  and the unrefereed preprint `[denkowska2018upc]` (`arXiv:1804.10567`). Rather than axiomatizing
  an unrefereed preprint, [`WeakConcavityConditions.lean`](Papers/arxiv_2304_11464/WeakConcavityConditions.lean) assumes the
  explicit structural condition `UniformHolderErrorBound` for general `C²` `(F, H)`.
- **Descriptive & empirical sections**: Section IV.A (arithmetic operation counts comparing ZoSGA
  against WMMSE/TTS-SSCO), Section V (empirical wireless channel simulations), Section VI
  (conclusions), Appendix B Case 3 (informal literature summary citing Shapiro's connected-solution-set
  analysis), and Figures 1–3 contain no theorem-level mathematical claims.

Below we record the five mathematical discrepancies identified in the source preprint
(`arXiv:2304.11464v2`, compiled source `zosga_arxiv_revision_1.tex`), together with the formal
counterexamples, refutations, and sharp repairs proved under **standard Lean axioms** across
[`Defs.lean`](Papers/arxiv_2304_11464/Defs.lean), [`PreliminaryResults.lean`](Papers/arxiv_2304_11464/PreliminaryResults.lean),
[`ZoSGAMomentBias.lean`](Papers/arxiv_2304_11464/ZoSGAMomentBias.lean), [`ComplexityRate.lean`](Papers/arxiv_2304_11464/ComplexityRate.lean),
[`WeakConcavityConditions.lean`](Papers/arxiv_2304_11464/WeakConcavityConditions.lean),
[`ErrataAndWitnesses.lean`](Papers/arxiv_2304_11464/ErrataAndWitnesses.lean),
[`ComplexityErratum.lean`](Papers/arxiv_2304_11464/ComplexityErratum.lean),
[`SumratePhaseRefutation.lean`](Papers/arxiv_2304_11464/SumratePhaseRefutation.lean), and
[`AppendixErrataAndWitnesses.lean`](Papers/arxiv_2304_11464/AppendixErrataAndWitnesses.lean).

### 1. Closed Domain Boundary Non-Differentiability Under Literal Assumption A

- **Source location**: Assumption A, condition `(A3)`–`(A4)`, Lemma 3, and Theorem 4
  (`zosga_arxiv_revision_1.tex:187–196, 232–255`, `arXiv:2304.11464v2`).
- **Discrepancy**: In Assumption A (`(A3)` and `(A4)`), `H(·, ω)` is assumed `C²` on an open set
  `𝒰 ⊃ Θ`, while the uniform Lipschitz-gradient bounds `(L_{H,0}, L_{H,1})` and the weak-concavity
  property `(A4)` of the sample second-stage value function are stated only on the compact convex set
  `Θ`. Because a compact convex set `Θ` need not be open, boundary points of `Θ` can fail to admit
  an open neighborhood on which the envelope `θ ↦ max_{W ∈ 𝒲} F(W, H(θ, ω))` and its expectation
  `f` are simultaneously weakly convex and weakly concave, so Vial's `C¹` regularity theorem does not
  apply at boundary points of `Θ`, and `f` may fail to be differentiable there (with multiple
  second-stage maximizers giving distinct compositional Wirtinger gradients).
- **Counterexample (`Papers.arxiv_2304_11464.erratum1_boundary_nondiff_counterexample`)**: Taking
  `S = 1`, `M_U = 1`, `P = Measure.dirac ()`, `Θ = {θ | θ 0 ∈ [0, 1]}`, `𝒰 = Set.univ`,
  `Wset = Metric.closedBall 0 1`, `F W z = (W 0).re * (z 0).re`, and `H θ _ = -θ 0` satisfies every
  clause of literal `AssumptionA`, yet `firstStageObj θ = |θ 0|` is non-differentiable at `0 ∈ Θ`,
  where both `W₁ = 1` and `W₂ = -1` belong to `secondStageArgmax` with distinct compositional
  gradients.
- **Formalized repair**: `AssumptionAExtended` (`Defs.lean`) lifts the `(A3)` bounds and `(A4)` weak
  concavity to an intermediate open convex neighborhood `Θ'` satisfying `Θ ⊆ Θ' ⊆ 𝒰`, yielding full
  `C¹` regularity and Danskin's integral gradient formula on `Θ'` (and hence on all of `Θ`) in
  `firstStageObj_regularity_and_gradient_of_assumptionAExtended`. Under literal `AssumptionA`,
  `firstStageObj_regularity_and_gradient_interior_of_assumptionA` also proves the exact statement on
  `interior Θ` whenever `interior Θ` is convex.

### 2. Local `(A3)` Regularity Does Not Control the Global Gaussian Smoothing Moment or Bias

- **Source location**: Zeroth-order channel approximation Eq. `(3)` and Lemmas 5–6
  (`zosga_arxiv_revision_1.tex:264–276, 322–368`, `arXiv:2304.11464v2`).
- **Discrepancy**: For any `μ > 0`, the central two-point Gaussian estimator
  `zoChannelGradApprox` integrates `(2 μ)⁻¹ (H(θ + μ U, ω) - H(θ - μ U, ω)) Uᵀ` against the standard
  Gaussian measure `N(0, I_S)`, which has full support on `ℝ^S`. However, condition `(A3)`
  (`zosga_arxiv_revision_1.tex:192`) only imposes `(L_{H,0}, L_{H,1})` Lipschitz continuity and
  `C²` smoothness on `Θ` (or an open set `𝒰 ⊃ Θ`), leaving `H(θ ± μ U, ω)` unconstrained outside `𝒰`.
  Consequently, neither `AssumptionA` nor `AssumptionAExtended` suffices for Lemma 5 (`L_{H,0}`) or
  Lemma 6 (`L_{H,1}`): even if `H` vanishes identically on an open neighborhood `Θ' = 𝒰 ⊃ Θ` with
  `L_{H,0} = L_{H,1} = 0`, variations of `H` outside `𝒰` create strictly positive second moment
  and strictly positive zeroth-order bias.
- **Counterexample (`Papers.arxiv_2304_11464.erratum2_local_A3_zo_bias_counterexample`)**: On
  `S = 1`, `M_U = 1`, `Θ = closedBall 0 1`, `Θ' = 𝒰 = ball 0 2`, `Wset = {0}`, `F _ z = (z 0).re`,
  and `H θ _ = θ 0 * Real.smoothTransition (‖θ‖ ^ 2 - 4)`, all conditions of
  `AssumptionAExtended` and exact-oracle `AssumptionB` hold with `L_{H,0} = L_{H,1} = 0` on `Θ'`
  (`zosgaC1 Δ_Θ 1 0 1 1 = 0`, `zosgaC2 1 0 1 = 0`) and `∇ firstStageObj 0 = 0`, yet for every
  `μ > 0`, both `‖zoCompGradApprox F μ H 0 () 0 - ∇ firstStageObj 0‖ > 0` and
  `E[‖zoSampleGradEst F μ H 0 (ω ξ) u (WOracle 0 (ω ξ))‖ ^ 2] > 0`, contradicting both Lemma 6
  and Lemma 5 under local `(A3)`.
- **Formalized repair**: `AssumptionAZO` (`Defs.lean`), incorporated into `AssumptionB`, requires
  joint measurability of `(θ, ξ) ↦ H θ (ω ξ)` together with global `C²` regularity and global
  `(L_{H,0}, L_{H,1})` Lipschitz bounds on `ℝ^S` `P`-a.e., under which Lemma 5
  (`integral_norm_zoSampleGradEst_sq_le`, `integral_norm_zoSampleGradEst_sq_le_two_mul_zosgaC2`),
  Lemma 6 (`norm_expected_zoCompGradApprox_sub_grad_le` and the sharper
  `norm_expected_zoCompGradApprox_sub_grad_le_sharp`), and Theorem 7 (`zosga_moreau_convergence`)
  hold rigorously.

### 3. Sign of the Multiplier Term in the Appendix B Second-Stage Lagrangian

- **Source location**: Appendix B, second-stage Lagrangian definition
  (`zosga_arxiv_revision_1.tex:787–790`, `arXiv:2304.11464v2`).
- **Discrepancy**: For the maximization second-stage problem `max_{‖W‖² ≤ P} F(W, H(θ, ω))` with
  nonnegative multiplier `λ ≥ 0`, the source writes
  `L(W, λ; θ, ω) = F(W, H(θ, ω)) + λ (‖W‖² - P)` (`zosga_arxiv_revision_1.tex:788`). When the
  power constraint `‖W‖² ≤ P` is active at a maximizer `W*` where `F(·, H)` increases radially
  outward (such as the `(2SSRM)` sumrate utility), first-order KKT stationarity for maximization
  requires `∇_W F + (-λ) ∇_W(‖W‖² - P) = 0` with `λ ≥ 0`, i.e. the penalized Lagrangian must subtract
  the constraint violation: `L(W, λ; θ, ω) = F(W, H(θ, ω)) - λ (‖W‖² - P)`. With the printed `+`
  sign and `λ ≥ 0`, the gradient with respect to `W` cannot vanish at boundary maximizers.
- **Counterexamples (`erratum3_lagrangian_wrong_sign_counterexample`,
  `erratum3_sumrate_wrong_sign_counterexample` in `ErrataAndWitnesses.lean`)**: Both on a radial
  norm-squared problem `F W _ = ‖W‖²` and on an explicit Section IV `(2SSRM)` sumrate utility
  instance (`M = 1`, `K = 1`, `P = 1`, `α ≡ 1`, `σ² ≡ 1`), the boundary maximizer `W*` (`‖W*‖² = 1`)
  admits a strictly positive KKT multiplier `λ > 0` making `fderiv` of the repaired Lagrangian
  `ssrmLagrangian` vanish at `W*`, whereas `fderiv` of the source-printed `ssrmLagrangianWrongSign` is
  nonzero at `W*` for every `λ ≥ 0`.
- **Formalized repair**: `ssrmLagrangian` (`Defs.lean`) uses the corrected sign
  `F W (H θ w₀) - lam * (‖W‖ ^ 2 - P)`, under which `sumrate_strict_complementarity` and
  `sumrate_existsUnique_kkt_multiplier` (`SumrateCaseStudy.lean`) and Case 1 weak concavity
  (`WeakConcavityConditions.lean`) hold. (Note also that `sumrate_strict_complementarity` makes
  explicit the tacit non-degeneracy hypothesis `∃ k₀, 0 < α k₀ ∧ userSlice Hvec k₀ ≠ 0`, without
  which `sumrateUtility ≡ 0` admits `λ = 0` at `‖W*‖² = P`.)

### 4. Uniform-in-`S` Iteration Complexity in Remark 3 (`O(√S ε⁻⁴)` vs `O(S² ε⁻⁴)`)

- **Source location**: Abstract, Introduction, and Remark 3
  (`zosga_arxiv_revision_1.tex:120, 153, 445–453`, `arXiv:2304.11464v2`).
- **Discrepancy**: Remark 3 (`zosga_arxiv_revision_1.tex:445–453`), echoed in the Abstract (`L120`) and
  Introduction (`L153`), asserts that choosing `μ = O(1 / √(M T))` makes
  `E[‖∇ φ^{1/(2ρ)}(θ_{t*})‖] ≤ ε` after `O(√S ε⁻⁴)` iterations, where `S` is the number of IRS
  design variables. However, in Theorem 7 Eq. `(8)`, `C₂ = 2 B_F² L_{H,0}² (S² + 2 S)` scales
  quadratically in `S` and `C₁ = 2 B_F L_{H,1} √(M_U S) Δ_Θ` scales as `√(M_U S)`, so Eq. `(8)`
  requires `T + 1 = Ω(S² ε⁻⁴)` (and even the bias term with `μ = (M_U (T + 1))^{-1/2}` requires
  `Ω(S ε⁻⁴)`). Moreover, even on the actual `zoSGATraj` trajectory with the constant stepsize of
  Theorem 7 (`zosga_arxiv_revision_1.tex:385`), `η_t = √(Δ_f / (2 C₂ ρ (T + 1)))`, for any uniform
  constant `C > 0` independent of `S`, taking `T = ⌊C √S / ε⁴⌋` makes
  `E[‖θ_t‖] = O(√((T+1)/S)) → 0` as `S → ∞`, keeping the expected Moreau-envelope gradient norm
  strictly above `ε = 1/2`.
- **Counterexample (`Papers.arxiv_2304_11464.erratum4_remark2_sqrtS_scaling_counterexample` in
  [`ComplexityErratum.lean`](Papers/arxiv_2304_11464/ComplexityErratum.lean))**: For every `C > 0` independent of `S`, there exist `S > 0` and
  `T = ⌊C √S / ε⁴⌋` with `ε = 1/2`, `μ = 1 / √(M_U (T + 1))`, `M_U = 1`, `Θ = closedBall 0 1 ⊂ ℝ^S`,
  `Wset = {0}`, `F _ z = (z 0).re`, `H θ _ = (θ 0) • e₀`, `B_F = 1/2`, `B_H = 2`, `L_{H,0} = 1`,
  `L_{H,1} = 0`, `ρ = 2`, `Δ_f = 2`, and `Δ_Θ = 2` satisfying all hypotheses of Theorem 7 and Remark 3,
  yet BOTH Theorem 7 Eq. `(8)`'s RHS strictly exceeds `ε²` AND the weighted expected Moreau-envelope
  gradient norm of `zoSGATraj` strictly exceeds `ε`.
- **Formalized repair**: `zosga_eps_stationarity_of_params` and the dimension-uniform corollary
  `Papers.arxiv_2304_11464.zosga_complexity_uniform_dims` ([`ComplexityRate.lean`](Papers/arxiv_2304_11464/ComplexityRate.lean)) prove the sharp `O(S² ε⁻⁴)` stationarity
  rate with a universal constant `C > 0` quantified before `(S, M_U)` and all problem data.

### 5. Appendix B SSOSC Formulation and `U(1)` Phase Singularity Refuting Case 2 on `(2SSRM)`

- **Source location**: Appendix B SSOSC definition and Case 2, including Theorem 11
  (`zosga_arxiv_revision_1.tex:789, 791, 918–953`, `arXiv:2304.11464v2`).
- **Discrepancy 5A (Literal full-Hessian SSOSC vs tangential negative definiteness)**: Source `L789`
  states the second-order sufficient condition for `max_{‖W‖² ≤ P} F(W, H(θ, ω))` as strict
  complementarity together with nonsingularity of the full unconstrained Lagrangian Hessian
  `∇²_W L(W*, λ*)` (`SecondStageSSOSCLiteral`). Classical implicit-function KKT sensitivity at a
  sphere boundary `‖W*‖² = P` instead requires strict complementarity (`λ* > 0`) plus tangential
  negative definiteness of `∇²_W L(W*, λ*)` on the tangent space `{v | ⟪W*, v⟫_ℝ = 0}`
  (`SecondStageSSOSC`), which implies invertibility of the bordered KKT Jacobian `kktBorderedMap`
  (`isInvertible_kktBorderedMap_of_tangential_neg`). As formalized in
  `Papers.arxiv_2304_11464.erratum5_ssosc_vs_literal_inequivalence`
  (`AppendixErrataAndWitnesses.lean`), `SecondStageSSOSCLiteral` and `SecondStageSSOSC` (as well as
  bordered KKT invertibility) are inequivalent in both directions on explicit smooth polynomial
  problems over `powerBall 1 1 1` with unique maximizers:
  - `F₁ W _ = (W 0).re^3 - 2 (W 0).re^2 + 3 (W 0).re` at `W* = 1, λ* = 1` satisfies
    `SecondStageSSOSC` and bordered KKT invertibility while violating `SecondStageSSOSCLiteral`;
  - `F₂ W _ = -2((W 0).re - 1)^2 + ((W 0).re - 1)(W 0).im + (1/2)(W 0).im^3 + (‖W‖^2 - 1)` at
    `W* = 1, λ* = 1` satisfies `SecondStageSSOSCLiteral` while violating both `SecondStageSSOSC`
    and bordered KKT invertibility.
- **Appendix B Case 2 SSOSC specialization on `(2SSRM)` (`Papers.arxiv_2304_11464.sumrate_phase_singularity`,
  `Papers.arxiv_2304_11464.case2_sumrate_ssosc_refuted`, and non-vacuity witness
  `Papers.arxiv_2304_11464.case2_sumrate_ssosc_refuted_nonvacuous` in
  [`SumratePhaseRefutation.lean`](Papers/arxiv_2304_11464/SumratePhaseRefutation.lean))**: Source Appendix B Case 2 (`zosga_arxiv_revision_1.tex:791, 918–953`)
  specializes to `(2SSRM)` (`F = sumrateUtility`) and invokes SSOSC (`L924`) to apply the implicit
  function theorem to every optimal branch. However, both `sumrateUtility` and `powerBall M K P` are
  invariant under global `U(1)` phase rotation `W ↦ e^{i t} • W`. Consequently, at any nonzero
  stationary point `W*` (and in particular at every `(2SSRM)` maximizer `W* ∈ powerBall M K P` for
  all `0 < M`, `0 < K`, `0 < P`, `0 ≤ α`, `0 < σ²`, any channel `H`, and any multiplier `λ`),
  the nonzero tangent vector `Complex.I • W*` (`⟪W*, Complex.I • W*⟫_ℝ = 0`) lies in `ker(∇²_W L(W*, λ*))`,
  so BOTH `SecondStageSSOSC` and `SecondStageSSOSCLiteral` fail unconditionally across all `M, K, P > 0`.
  (In the degenerate zero-channel / zero-weight regime where `sumrateUtility ≡ 0`, the Hessian
  vanishes identically when `‖W*‖² < P` and boundary stationarity fails when `‖W*‖² = P` with
  `λ > 0`.) Accordingly, the `(2SSRM)`-specialized Case 2 weak-concavity theorem (Theorem 11,
  `zosga_arxiv_revision_1.tex:791, 918–953`) depends on this hypothesis and was not formalized;
  Lemma 8 (`zosga_arxiv_revision_1.tex:798–803`, `secondStageArgmax_nonempty_isCompact`), which
  is SSOSC-independent, is formalized faithfully in [`WeakConcavityConditions.lean`](Papers/arxiv_2304_11464/WeakConcavityConditions.lean).
- **Repaired general-`(F, H)` Case 2 theory ([`WeakConcavityConditions.lean`](Papers/arxiv_2304_11464/WeakConcavityConditions.lean),
  [`AppendixErrataAndWitnesses.lean`](Papers/arxiv_2304_11464/AppendixErrataAndWitnesses.lean))**: For general `C²` `(F, H)` (not `(2SSRM)`), replacing the
  unrefereed preprint citation `[denkowska2018upc]` (`arXiv:1804.10567`) + real-analyticity setup
  with the explicit structural condition `UniformHolderErrorBound` + `SecondStageSSOSC`, [`WeakConcavityConditions.lean`](Papers/arxiv_2304_11464/WeakConcavityConditions.lean)
  proves selection continuity (`exists_selection_within_nhds_of_holderErrorBound`,
  `exists_tendsto_selection_of_holderErrorBound`; Lemma 9), envelope differentiability
  (`hasFDerivAt_secondStageVal_of_holderErrorBound`; Lemma 10), and global Lipschitz gradient / weak
  convexity and concavity (`holderErrorBound_secondStageVal_lipschitzGrad_and_weaklyConcave`;
  repaired Theorem 11), witnessed non-vacuously on a concrete discrete multi-maximizer problem in
  `repaired_holder_ssosc_nonunique_witness` (`AppendixErrataAndWitnesses.lean`).

### Additional Proof-Text Notes

- **Theorem 7 proof constant-stepsize display (`zosga_arxiv_revision_1.tex:385, 442`)**: The
  constant-stepsize display in the statement of Theorem 7 (`zosga_arxiv_revision_1.tex:385`) prints
  `η_t = √(Δ_f / (2 C₂ ρ (T + 1)))`, whereas the recap in the proof at line 442 omits `ρ` under the
  radical (`√(Δ_f / (2 C₂ (T + 1)))`). Formalizing Theorem 7 with the statement's stepsize
  (`zosga_arxiv_revision_1.tex:385`) yields Eq. `(8)` directly (`zosga_moreau_convergence_const_step`).
- **Undeclared dimension symbol `M` in Sections II–III (`zosga_arxiv_revision_1.tex:346, 378`)**:
  The unnumbered displays in Lemma 6 (`zosga_arxiv_revision_1.tex:346`) and Theorem 7
  (`zosga_arxiv_revision_1.tex:378`) write `M` for the real dimension matching the complex channel
  vector codomain dimension `M_U` (`2 * M` vs `M_U`); `Defs.lean`, `ZoSGAMomentBias.lean`,
  `ConvergenceAnalysis.lean`, and `ComplexityRate.lean` consistently parameterize by `M_U`.
