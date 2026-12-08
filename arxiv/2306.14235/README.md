# Formalization of Goyal & Lamperski (`arXiv:2306.14235`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete, `sorry`-free Lean 4 formalization under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) of Akshit Goyal and Andrew Lamperski's paper *An algorithm for bilevel optimization with traffic equilibrium constraints: convergence rate analysis* (`arXiv:2306.14235v1`, `2023-06-25`).

## Source & Attribution

- **Title**: *An algorithm for bilevel optimization with traffic equilibrium constraints: convergence rate analysis*
- **Author(s)**: Akshit Goyal, Andrew Lamperski
- **Copyright**: Copyright © 2023 Akshit Goyal, Andrew Lamperski (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.14235v1 (`arXiv:2306.14235v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: Formalizes every mathematical definition, assumption (`(U1)–(U2)`, `(L1)–(L6)`), algorithm definition (`alg:Bilevel_ITD`), lemma (Lemmas 1–24), remark (Remarks 1–7), main convergence theorem (Theorems 1 and 2), example application (Sections 4.1–4.3 and Example 1), and non-vacuity witness on genuine canonical carriers (`EuclideanSpace ℝ ...`, `Convexity.StdSimplex`, `Matrix.spectralNorm`, `Optimization.metricProj`, `Optimization.normalCone`, `ContDiffAt.implicitFunction`).
- **Source Discrepancies & Repairs**: Four minor mathematical/typographical discrepancies in the preprint were identified, disproved by public standard-Lean-axiom counterexamples in `ErrataWitnesses.lean`, and sharply repaired so all main theorems stand unconditionally on `ProblemData`. See [Formalization Notes](#formalization-notes).
- **Empirical Evaluation Note**: Section 4.4 (Sioux Falls benchmark plots in Figures 1–2 and runtime Table 1) and the numerical plots in Figure 3 (Example 1, Appendix D.2) are empirical computations and numerical visualizations rather than mathematical theorem statements.

## Module Map

All declarations live in `namespace Papers.arxiv_2306_14235` under `Papers/arxiv_2306_14235/`:

- `SpacesAndSimplices.lean`: Lower-level (`LowerSpace`, `BlockSpace`), upper-level (`UpperSpace`), and joint (`JointSpace`) Euclidean spaces; simplex product `simplexProd`, interior simplex `interiorSimplexProd` with uniform bound `nuMin = exp(-2Ω_g/η) / d_ℓ^{max}`, Shannon negative entropy `prodNegEntropy`, KL divergence `klDivProd`, global KL bound `klMaxBound`, and partial gradients/Hessians (`gradH`, `gradY`, `hessianH`, `crossHessianYH`).
- `ProblemSetup.lean`: Complete `ProblemData` bundle (`(U1)–(U2)`, `(L1)–(L6)`, `C¹`/`C²` regularity, lower-level convexity), regularized lower objective `gEta`, equilibrium map `hStar`, bilevel objective `FObj`, matrices `BBlock`, `BMat`, `diagInv`, `MMat`, `UMat`, Algorithm 1 steps (`pmdStep`, `jacStep`, `hyperGrad`, `algoY`, `algoH`, `algoR`, `algoGradHat`), step-size thresholds (`ProblemData.tildeAlpha`, `ProblemData.barAlpha`), `ProblemData.C0Const`, and errors (`errH`, `errR`).
- `EntropyAndMirrorDescent.lean`: Appendix B strong convexity and Bregman/KL three-point identities, Pinsker bound, PMD variational characterization, `h*(y)` optimality and uniqueness, `ℋ̃` invariance, global KL bound, and Lipschitz continuity of `∇_h g^η` (Lemmas 1–2, Lemmas 12–14, Remark 4).
- `MatrixFactorizations.lean`: Symmetric positive semidefiniteness of `∇²_h g`, `B(h)` and `diag(1/h)` Lipschitz bounds, `B = Λ Λᵀ` orthonormal factorizations, similarity transformation `M̂`, spectral interval `[1 - (L_g + η)α, 1 - ηα]`, and invertibility of `I - M` (Lemmas 17–19, Remark 5(b), Lemmas 23–24).
- `LowerLevelConvergence.lean`: Contractive KL convergence of lower-level iterates `h^{k,t}`, `C¹` implicit-function differentiability of `h*(y)` on `P.Uy`, exact chain-rule Jacobian dynamics `R_{k,t+1} = M_{k,t} R_{k,t} + U_{k,t}`, and fixed-point formula `R_*(y) = (I - M_*(y))⁻¹ U_*(y)` (Lemmas 3, 15–16, 19, Remark 5(a)).
- `RobustStabilityLMI.lean`: Quadratic Lyapunov matrix `P = C^P diag(1/h*)`, Schur-complement LMI for robust `Q`-stability, and exponential power bound `‖M_*^n‖ ≤ λ^{n/2} / √ν^{min}` (Lemma 20).
- `TrafficApplications.lean`: Traffic equilibrium routing potential `routingPotential` and convexity via link-cost monotonicity (Section 4.1), BPR network design `networkDesignObj`/`networkDesignSet` (Section 4.2), traffic signal control `trafficControlObj`/`trafficControlSet` (Section 4.3), and Example 1 (`toyExampleC`, `toyExampleG`) with exact derivatives and Lipschitz/norm bounds.
- `JacobianBounds.lean`: Uniform bound `‖R_*(y)‖ ≤ C₀`, `C₀`-Lipschitz continuity of `h*(y)`, and exponential decay of perturbation `Δ_{k,t}` and forcing `W_{k,t}` (Lemmas 5, 21, Remark 1).
- `HypergradSmoothness.lean`: Exact hypergradient identity `∇F(y) = ∇_y f(h*(y), y) + R_*(y)ᵀ ∇_h f(h*(y), y)`, sharp Lipschitz bound `ProblemData.LRStarConst` for `R_*(y)` incorporating the `B(h*(y))` variation in `U_*(y)`, and `L_F`-Lipschitz smoothness of `∇F` (Lemmas 6–7).
- `JacobianConvergence.lean`: Transient horizon `T_k^0`, piecewise stability bounds on `X_{k,t} = R_{k,t} - R_{k,*}`, and geometric Jacobian convergence rate `ε_R^{k,t} ≤ λ_k^t (Γ_{1k} + Γ_{2k} ε_h^{k,0})` for `t ≥ T_k^0` (Lemmas 4, 22, Remarks 6–7).
- `GradientErrorBounds.lean`: Hypergradient error bound (`C_{1k}^D + C_{2k}^D ε_h^{k,0}`), normal-cone residual `zNormal`, threshold `D^0`, outer-loop `ε_h^{k,0}` bound with sharp `1 - (1 - γ/4)^k` bias factor, and constant-step gradient error bound (Lemmas 8–10, Remark 2).
- `MainConvergence.lean`: Smooth descent inequality and `O(1/K) + O(λ^D)` global non-asymptotic convergence rates for both unconstrained and closed-convex constrained Algorithm 1 (Lemma 11, Remark 3, Theorems 1–2).
- `UnconstrainedWitness.lean`: Explicit non-trivial `ProblemData` witness (`unconstrainedData`) with non-convex trigonometric upper- and lower-level objectives and `unconstrained_convergence_nonvacuous` instantiating Theorem 1.
- `ConstrainedWitness.lean`: Strictly constrained two-link BPR network design `ProblemData` witness (`bprData`, `𝒞 = [0, 1]² ≠ ℝ²`) with `constrained_convergence_nonvacuous` instantiating Theorem 2, plus `nonempty_trafficControlSet` for Section 4.3.
- `ErrataWitnesses.lean`: Standard-Lean-axiom counterexamples and discrepancy witnesses (`lemma9_paper_bound_counterexample`, `lemma9_paper_bound_false`, `lemma6_proof_UStar_bound_false`, `toyExample_crossHessianYH_transpose_false`, `remark5b_transpose_mismatch`).

## Source-to-Lean Correspondence

| Paper Item | Lean Declaration(s) (`Papers.arxiv_2306_14235`) | Status / Notes |
| :--- | :--- | :--- |
| Sec. 2 & Assumptions `(U1)–(U2)`, `(L1)–(L6)` | `ProblemData`, `gEta`, `IsLowerOpt`, `hStar`, `FObj` | Regularity & orthant convexity explicit in `ProblemData` |
| Algorithm 1 (`alg:Bilevel_ITD`, Sec. 3.2) & `ℋ̃` | `pmdStep`, `jacStep`, `hyperGrad`, `algoY`, `algoH`, `algoR`, `algoGradHat`, `interiorSimplexProd` | `ℋ̃` invariance via `algoH_mem_interiorSimplexProd` |
| Theorem 1 (Sec. 3.3) | `unconstrained_convergence`, `unconstrained_convergence_explicit`, `unconstrained_convergence_nonvacuous` | Explicit constants `c₁, c₂, λ, D^0, ᾱ, β̲, β̄` |
| Theorem 2 (Sec. 3.3) | `constrained_convergence`, `constrained_convergence_explicit`, `constrained_convergence_nonvacuous` | Strictly constrained BPR witness `bprData` (`𝒞 = [0, 1]²`) |
| Sec. 4.1 Traffic Equilibrium | `weightedIncidence`, `totalLinkFlow`, `routingPotential`, `gradH_routingPotential`, `hessianH_routingPotential_posSemidef`, `convexOn_nonnegOrthant_routingPotential_of_deriv_nonneg` | Exact potential gradient, PSD Hessian, convexity |
| Sec. 4.2 Network Design | `networkDesignObj`, `networkDesignSet`, `bprLinkCost`, `contDiffOn_bprLinkCost`, `bprData` | Closed convex box constraints & BPR smoothness |
| Sec. 4.3 Traffic Signal Control | `SignalIndex`, `trafficControlObj`, `trafficControlSet`, `isClosed_trafficControlSet`, `convex_trafficControlSet`, `nonempty_trafficControlSet` | Includes cycle-feasibility nonemptiness proof |
| Sec. 4.4 Numerical Experiments | Empirical evaluation only (Sioux Falls plots Figs. 1–2, Table 1) | Outside theorem obligations |
| Lemma 1 (Sec. 5.1.1) | `klDivProd_le_klMaxBound`, `errH_zero_le_klMaxBound` | Global KL initialization bound |
| Lemma 2 (Sec. 5.1.1) | `gradLog_lipschitzOn_interiorSimplexProd`, `gradGEta_lipschitzOn_interiorSimplexProd` | `1/ν^{min}` and `L_g^η` Lipschitz constants |
| Lemma 3 (Sec. 5.1.2) | `klDivProd_hStar_innerH_le`, `errH_le` | Pinsker + `(1 - η α_k)^t` geometric KL contraction |
| Lemma 4 (Sec. 5.1.2) | `Gamma1Const`, `Gamma2Const`, `errR_le` | Geometric Jacobian error decay for `t ≥ T_k^0` |
| Remark 1 (Sec. 5.1.2) | `ProblemData.barAlpha`, `0 < α_k ≤ P.barAlpha` in `JacobianBounds`–`MainConvergence` | Step-size restriction `0 < α_k ≤ ᾱ` |
| Lemma 5 (Sec. 5.2) | `spectralNorm_inv_one_sub_MMat_le`, `spectralNorm_RStar_le`, `norm_hStar_sub_le` | `‖R_*(y)‖ ≤ C₀` and `C₀`-Lipschitz `h*(y)` |
| Lemma 6 (Sec. 5.2) | `ProblemData.LRStarConst`, `spectralNorm_UStar_sub_le`, `spectralNorm_RStar_sub_le`, `lemma6_proof_UStar_bound_false` | Statement true; proof bound repaired (`+ 3 Λ_g^{yh} C₀`) |
| Lemma 7 (Sec. 5.2) | `gradient_FObj_eq_hyperGrad`, `ProblemData.LFObjConst`, `gradient_FObj_lipschitzOn_C` | `L_F = L_{R_*} Ω_f + L_f (1 + C₀)²` |
| Lemma 8 (Sec. 5.3) | `C1DConst`, `C2DConst`, `norm_sq_algoGradHat_sub_gradient_le` | Gradient estimation bound for `D ≥ T_k^0` |
| Remark 2 (Sec. 5.3) | `lambdaRate P aStep`, `T0Nat P aStep`, `C1DConst P D aStep`, `C2DConst P D aStep` | Constants independent of `k` when `α_k = α` |
| Lemma 9 (Sec. 5.3) | `errH_zero_outer_step_le`, `errH_zero_outer_le`, `lemma9_paper_bound_counterexample`, `lemma9_paper_bound_false` | Disproved printed `(1 - γ/4)^k`; repaired `1 - (1 - γ/4)^k` |
| Lemma 10 (Sec. 5.3) | `norm_sq_algoGradHat_sub_gradient_const_le` | Constant step sizes `(α, β)` error bound |
| Remark 3 (Sec. 5.3) | Constant `0 < aStep ≤ P.barAlpha` scope in `pre_convgRate`, `unconstrained_convergence`, `constrained_convergence` | Constant-`α` restriction for Lemma 11 & Theorems 1–2 |
| Lemma 11 (Sec. 5.4, Eq. (12)) | `overlineBeta`, `pre_convgRate`, `pre_convgRate_unconstrained` | Average normal-cone residual inequality |
| Lemma 12 (Appendix C.1) | `pmdStep_variational`, `pmdStep_isMinOn`, `eq_pmdStep_of_isMinOn` | Closed-form entropic mirror descent step |
| Lemma 13 (Appendix C.1) | `isLowerOpt_iff_variational`, `hStar_isFixedPoint_pmdStep`, `eq_hStar_of_fixedPoint_posSimplexProd` | Interior fixed point equivalence |
| Lemma 14 (Appendix C.1) | `hStar_mem_interiorSimplexProd`, `pmdStep_mem_interiorSimplexProd`, `algoH_mem_interiorSimplexProd` | Uniform lower margin `ν^{min}` |
| Remark 4 (Appendix C.1) | `hStar`, `hStar_isMin_unique`, `eq_hStar_of_fixedPoint_posSimplexProd` | Unique interior fixed point independent of `α_k` |
| Lemma 15 (Appendix C.2) | `hasFDerivAt_pmdStep`, `hasFDerivAt_innerH`, `fderiv_innerH_eq_innerR` | Chain-rule differentiation of PMD iterates |
| Lemma 16 (Appendix C.2) | `contDiffAt_hStar`, `hasFDerivAt_hStar`, `RStar_eq_jacStep` | `C¹` implicit function theorem & fixed point |
| Lemma 17 (Appendix C.2) | `exists_factor_BBlock`, `exists_factor_BMat`, `spectralNorm_BMat_le_one` | Orthonormal-complement factorization `B = Λ Λᵀ` |
| Remark 5(a) (Appendix C.2) | `RStar`, `RStar_eq_jacStep`, `RStar_eq_inv_one_sub_MStar_mul_UStar` | `R_*(y)` independent of `α_k` |
| Remark 5(b) (Appendix C.2) | `exists_factor_BMat`, `MMat_eq_factor`, `remark5b_transpose_mismatch` | Proves `B = Λ Λᵀ`; witnesses Remark 5(b) typo |
| Lemma 18 (Appendix C.2) | `MHat_spectral_bounds`, `charpoly_MMat_eq`, `MMat_mulVec_eigenvalue_bounds` | Similarity to symmetric `M̂` and eigenvalues |
| Lemma 19 (Appendix C.2) | `isUnit_one_sub_MMat_of_pos`, `eq_inv_one_sub_MMat_mul_iff`, `RStar_eq_inv_one_sub_MStar_mul_UStar` | Unique fixed point `(I - M_*)⁻¹ U_*` |
| Lemma 20 (Appendix D.1) | `PMat`, `posSemidef_LMI_eps`, `robust_Q_stability_quad` | Robust control LMI & quadratic Lyapunov bound |
| Remark 6 (Appendix D.1) | `ProblemData.barAlpha`, `0 < α_k ≤ P.barAlpha` in `JacobianBounds` & `JacobianConvergence` | Recalls `ᾱ = min{α̃, 1/(2L_g²/η + 2η)}` |
| Lemma 21 (Appendix D.2) | `CUConst`, `CDeltaConst`, `spectralNorm_DeltaMat_le`, `spectralNorm_WMat_le` | Exponential decay of `Δ_{k,t}` and `W_{k,t}` |
| Lemma 22 (Appendix D.2) | `epsJacobian`, `T0Nat`, `XMat_sq_norm_ge_T0`, `XMat_sq_norm_le_T0` | Transient and post-`T_k^0` norm bounds |
| Remark 7 (Appendix D.2) | `tlambdaRate_pos`, `lambdaRate_lt_one`, `XMat_sq_norm_le_T0`, `XMat_sq_norm_ge_T0` | Pre-`T_k^0` `λ̃_k` instability vs post-`T_k^0` decay |
| Example 1 (Appendix D.2) | `toyExampleC`, `toyExampleG`, `gradH_toyExampleG`, `hessianH_toyExampleG`, `crossHessianYH_toyExampleG`, `norm_gradH_toyExampleG_le`, `toyExample_crossHessianYH_transpose_false` | Corrects `y hᵀ` rank-one term; proves `√N` & `N=1` bounds |
| Lemmas 23 & 24 (Appendix G) | `spectralNorm_BMat_sub_le`, `spectralNorm_diagInv_sub_le_interior` | `L_B = 3` and `L_{1/h} = 1/(ν^{min})²` |

## Verification

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2306_14235
lake exe axioms --module Papers.arxiv_2306_14235
```

## Formalization Notes

Source checked: Akshit Goyal and Andrew Lamperski, *An algorithm for bilevel optimization with traffic equilibrium constraints: convergence rate analysis*, `arXiv:2306.14235v1` (`2023-06-25`).

Four minor mathematical and typographical discrepancies in the preprint were encountered and formalized with explicit standard-Lean-axiom counterexamples in `ErrataWitnesses.lean` together with sharp repairs so that all main theorems remain valid.

### 1. Lemma 9 (Section 5.3 & Appendix A) — Unrolled Geometric Bias Factor

- **Compiled source claim**: In Lemma 9 (Section 5.3) and Appendix A, unrolling the one-step outer recurrence (Appendix A) is written as
  `ε_h^{k,0} ≤ (1 - γ/4)^k ε_h^{0,0} + C_1^D (1 - γ/4)^k + (γ/4) ∑_{ℓ=0}^{k-1} (1 - γ/4)^{k-1-ℓ} ‖∇F(y^ℓ) + z^{ℓ+1}‖^2`.
- **Discrepancy**: Because the constant term `(γ/4) C_1^D` is added at every outer step `ℓ = 0, …, k - 1`, unrolling the recurrence yields the geometric series `(γ/4) ∑_{ℓ=0}^{k-1} (1 - γ/4)^{k-1-ℓ} C_1^D = C_1^D (1 - (1 - γ/4)^k)`, which increases from `0` at `k = 0` to `C_1^D` as `k → ∞`, whereas `(1 - γ/4)^k → 0`.
- **Formal counterexample**: `Papers.arxiv_2306_14235.lemma9_paper_bound_counterexample` and the general universal refutation `Papers.arxiv_2306_14235.lemma9_paper_bound_false` (`ErrataWitnesses.lean`), instantiated under all standing `ProblemData` hypotheses and Lemma 9 step-size conditions on `Papers.arxiv_2306_14235.unconstrainedData` (`UnconstrainedWitness.lean`). Along the constant-stepsize trajectory starting at `y^0 = 0`, `F ≡ 0` makes `∇F ≡ 0` and `z^{ℓ+1} = 0`, while `‖h*(y^{k+1}) - h*(y^k)‖` stays bounded away from `0` under the printed decaying `C_1^D (1 - γ/4)^k` bound.
- **Sharp repair & downstream impact**: `Papers.arxiv_2306_14235.errH_zero_outer_le` (`GradientErrorBounds.lean`) proves the exact unrolled bound with `+ C_1^D (1 - (1 - γ/4)^k)`. In Lemma 10 (Section 5.3), using `1 - (1 - γ/4)^k ≤ 1` replaces `(1 - γ/4)^k ≤ 1` to recover the identical constant term `C_1^D C_2^D` (`Papers.arxiv_2306_14235.norm_sq_algoGradHat_sub_gradient_const_le`). Consequently, Lemma 11 and Theorems 1–2 hold without change.

### 2. Lemma 6 Proof (Appendix F) — Omitted `B(h*(y))` Variation in `U_*(y)`

- **Compiled source proof step**: In Appendix F, the proof of Lemma 6 bounds `‖U_*(y₁) - U_*(y₂)‖` by `ᾱ (τ_g^y + τ_g^h C_0) ‖y₁ - y₂‖`, omitting the dependence of `B(h*(y))` inside `U_*(y) = -ᾱ B(h*(y)) ∇_y ∇_h g(h*(y), y)`.
- **Discrepancy**: Even when `τ_g^h = τ_g^y = 0`, `U_*(y)` varies with `y` through `B(h*(y))`, contributing the extra Lipschitz term `3 ᾱ Λ_g^{yh} C_0` (since `L_B = 3` by Lemma 23 and `‖∇_y ∇_h g‖ ≤ Λ_g^{yh}` by `(L5)`).
- **Formal counterexample**: `Papers.arxiv_2306_14235.bilinearData` and `Papers.arxiv_2306_14235.lemma6_proof_UStar_bound_false` (`ErrataWitnesses.lean`) construct a bilinear `ProblemData` instance with `τ_g^h = τ_g^y = 0`, `y_1 = 0`, `y_2 = 1` where `ᾱ (τ_g^y + τ_g^h C_0) ‖y_1 - y_2‖ = 0 < ‖U_*(y_1) - U_*(y_2)‖`.
- **Sharp repair**: The statement of Lemma 6 (Section 5.2, asserting existence of a Lipschitz constant `L_{R_*}`) remains valid and is proved in `Papers.arxiv_2306_14235.spectralNorm_RStar_sub_le` (`HypergradSmoothness.lean`) with the repaired bound `Papers.arxiv_2306_14235.spectralNorm_UStar_sub_le` and explicit constant `Papers.arxiv_2306_14235.ProblemData.LRStarConst`.

### 3. Example 1 (Appendix D.2) — Cross-Hessian Transpose & Multi-Population `Ω_g`

- **Compiled source display**: In Example 1 (Appendix D.2), for `g(h, y) = (1/2) (hᵀ y)^2`, the cross-Hessian is written as `∇_y ∇_h g(h, y) = yᵀ h · I + h yᵀ`, and the gradient bound is written as `‖∇_h g(h, y)‖ ≤ ‖y‖^2 · ‖h‖ ≤ 1` (`Ω_g = 1`).
- **Discrepancy**: Differentiating `∇_h g(h, y) = (yᵀ h) y` with respect to `y` gives `(yᵀ h) I + y hᵀ` (with `y hᵀ` rather than `h yᵀ`). In addition, for `N` simplex blocks `h = (h_1, …, h_N) ∈ ℋ`, `‖h‖ ≤ √N` (`1` when `N = 1`, and strictly larger than `1` for `N ≥ 2`), so the general bound on `ℋ × 𝒞` is `‖∇_h g(h, y)‖ ≤ √N`.
- **Formal witness & proved bounds**: `Papers.arxiv_2306_14235.crossHessianYH_toyExampleG` (`TrafficApplications.lean`) proves the exact formula `(yᵀ h) I + y hᵀ`, and `Papers.arxiv_2306_14235.toyExample_crossHessianYH_transpose_false` (`ErrataWitnesses.lean`) verifies the mismatch against `(yᵀ h) I + h yᵀ` at `h = (1/3, 2/3)`, `y = (1, 0)`. The gradient bounds are formalized both for general `N` (`Papers.arxiv_2306_14235.norm_gradH_toyExampleG_le`, giving `√N`) and for single-population instances `N = 1` (`Papers.arxiv_2306_14235.norm_gradH_toyExampleG_le_one_of_card_eq_one`, giving `Ω_g = 1`).

### 4. Remark 5(b) (Appendix C.2) — Matrix Transpose Typo

- **Compiled source display**: In Remark 5(b) (Appendix C.2), the display prints `B_{k,*}^i = (Λ_{k,*}^i)^T Λ_{k,*}^i` for `Λ_{k,*}^i = diag(√h^{k,*}_i) V_{k,*}^i ∈ ℝ^{d_ℓ^i × (d_ℓ^i - 1)}`, whereas Lemma 17 and the following equation in Remark 5(b) write `B = Λ Λᵀ`.
- **Discrepancy**: `B^i = Λ^i (Λ^i)ᵀ` is singular of size `d_ℓ^i × d_ℓ^i`, whereas `(Λ^i)ᵀ Λ^i` has dimension `(d_ℓ^i - 1) × (d_ℓ^i - 1)` and is positive definite on `intr(ℋ_i)`.
- **Formal witness & proved factorization**: `Papers.arxiv_2306_14235.exists_factor_BBlock` and `Papers.arxiv_2306_14235.exists_factor_BMat` (`MatrixFactorizations.lean`) establish the valid `Λ Λᵀ` factorization; `Papers.arxiv_2306_14235.remark5b_transpose_mismatch` (`ErrataWitnesses.lean`) witnesses the dimension and invertibility distinction for `p = (1/2, 1/2)`.

### Formalization Notes (Standing Hypotheses & Conventions)

- **Regularity and strict positivity conventions in `ProblemData`**: `ProblemData` (`ProblemSetup.lean`) makes explicit the standing assumptions implicit in Section 2 for the implicit function theorem and spectral-norm bounds: `U_h × U_y` is an open neighborhood of `ℋ × 𝒞`, `f` is differentiable on `U_h × U_y`, `g` is `C²` on `U_h × U_y` and convex in `h` on the nonnegative orthant for each `y ∈ U_y`, `C` is nonempty closed convex, and `η, L_f, Ω_g, Λ_g^{yh} > 0` (while `Ω_f, L_g, τ_g^h, τ_g^y, ρ_g^h, ρ_g^y ≥ 0`).
- **Lower-boundedness of `F` in Theorems 1–2 and Lemma 11**: `unconstrained_convergence`, `constrained_convergence`, `unconstrained_convergence_explicit`, `constrained_convergence_explicit`, and `pre_convgRate` (`MainConvergence.lean`) make explicit the lower-boundedness hypothesis `∀ y ∈ P.C, FInf ≤ FObj P y` for a finite lower bound `FInf : ℝ`, which is implicit in Lemma 11 (Eq. (12)) and Theorems 1–2 via the `inf_y F(y)` term.
- **Zero-eigenvalue disjunction in Lemma 18(c)**: In `MMat_mulVec_eigenvalue_bounds` (`MatrixFactorizations.lean`), Lemma 18(c) clarifies that `0 ∈ spectrum ℝ (MMat P αk h h y)` always holds (corresponding to the `N` simplex-constraint directions in the `B(h) = Λ Λᵀ` factorization), while every eigenvalue `μ ∈ spectrum ℝ (MMat P αk h h y)` satisfies `μ = 0 ∨ (1 - (P.Lg + P.η) * αk ≤ μ ∧ μ ≤ 1 - P.η * αk)` for `0 < α_k ≤ 1 / (L_g + η)` (matching the paper's Appendix C.2 proof bounding the eigenvalues of `M̂`).
- **Two-link vs. multi-link traffic instances**: `bprData` (`ConstrainedWitness.lean`) gives a complete `ProblemData` instance for two-link BPR network design (`𝒞 = [0, 1]²`) verifying Theorem 2 non-vacuously; Section 4.3 nonemptiness (`nonempty_trafficControlSet`) is verified under cyclic phase ordering and cycle-feasibility of minimum green and clearance times.
