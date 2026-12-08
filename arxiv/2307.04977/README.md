# Formalization of `arXiv:2307.04977v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Lei Xie, Hengtao He, Shenghui Song, and Yonina C. Eldar, *Model-Driven
Sensing-Node Selection and Power Allocation for Tracking Maneuvering Targets in Perceptive Mobile
Networks*, [`arXiv:2307.04977v2`](https://arxiv.org/abs/2307.04977) (`main.tex`).

## Formalization Notes

This document records mathematical discrepancies identified during the Lean 4 formalization of
Lei Xie, Hengtao He, Shenghui Song, and Yonina C. Eldar, *Model-Driven Sensing-Node Selection and
Power Allocation for Tracking Maneuvering Targets in Perceptive Mobile Networks*,
[`arXiv:2307.04977v2`](https://arxiv.org/abs/2307.04977) (`main.tex`).
Every counterexample, disproof, non-vacuity witness, and adjusted formulation below is proved in Lean 4
under standard Lean axioms.

---

### 1. Theorem 1 & Appendix A (`main.tex:1190-1257, 1725-2095`)

### 1a. Penalized MM Regret Bound (`main.tex:1190-1257`)

- **Compiled claim**: Theorem 1 (Section III-B, `main.tex:1190-1205`) states that for
  any DAN sequence `{u^(k,l)}_{l=1}^L` satisfying `φ_{l,i}^{-1} ≤ φ_{l-1,i}^{-1}`, the regret
  `R_L = ∑_{l=1}^L (𝒢(u^(k,l)) - 𝒢(u^(k,⋆)))` on the MM surrogate cost
  `𝒢(u) = F_u(u) + ρ P_γ(u)` (`mmCost`) satisfies the regret bound `R_L ≤ C₁ √L + C₂`
  (`main.tex:1194, 1249-1254`).
- **Mathematical cause**: First, `mmCost` includes the *concave* exponential `l₀` penalty
  `ρ P_γ(u)` (`ρ > 0`), so the first-order convexity inequality
  `𝒢(u) - 𝒢(u⋆) ≤ ⟨d_u, u - u⋆⟩` claimed in Appendix A (`main.tex:1731-1737`) does not
  hold for `𝒢`. Second, the DAN preconditioner `Φ_l` and gradient `d_u` do not penalize interior
  fractional vectors against sparse boundary vectors, so a stationary trajectory can remain fixed at
  a strictly suboptimal point.
- **Formal refutation & non-vacuity**:
  - `Papers.arxiv_2307_04977.isMinOn_mmCost_uOneZero` proves that `u⋆ = ![1, 0]` is a binary
    global minimizer on `snSimplexSet 2 1` of `mmCost 1 ncvTwoSensorM 1000 100`.
  - `Papers.arxiv_2307_04977.theorem1_nonvacuity_witness` constructs a 4D NCV + 2-SN instance
    (`JP = 1`, `M = ncvTwoSensorM`, `N = 2`, `Nmax = 1`, `ρ = 1000`, `γ = 100`, `L = 20`,
    `β₁ = 1/2 < 2/3 = √β₂`) satisfying **all** §II, §III, and Theorem 1 hypotheses jointly
    (including `T ≻ 0`, full inner ADMM fixed points `danInnerStep` for both `danDStar` and
    `admmLinearTermRepaired`, `φ_{l,i}^{-1} ≤ φ_{l-1,i}^{-1}`, and exact `IsGreatest` maxima for
    `Du1`, `Dφ`, `Db1`, `Db2`, `DΔ`, `DΔu2`).
  - `Papers.arxiv_2307_04977.theorem1_refuted_penalized` and
    `Papers.arxiv_2307_04977.theorem1_universal_false` prove that the fixed trajectory
    `uSeq _ = ![1/2, 1/2]` satisfies `R_L ≥ 990 * L`, yielding `C₁ √20 + C₂ < 1660 < 19800 ≤ R_20`
    and giving a counterexample to the universally quantified Theorem 1 statement.

### 1b. Missing Hypothesis `β₁ < √β₂` in the Convex Regime (`ρ = 0`, `main.tex:1190-1257`)

- **Note**: Even when restricting the objective to the convex log-det PCRLB cost
  `logDetCost` (`ρ = 0`), Theorem 1 (`main.tex:1190-1205`) omits the condition `β₁ < √β₂` (which
  is used at `main.tex:1915` to sum the geometric series in `β₁ / √β₂`). When `β₁ > √β₂`, the
  factor `(1 - β₁ / √β₂)` in the denominator of `C₂` (`main.tex:1249`) is negative.
- **Counterexample and formalization**: `Papers.arxiv_2307_04977.theorem1_refuted_convex_missing_hypotheses`
  exhibits a concrete convex instance (`β₁ = 1/2 > 1/3 = √(1/9) = √β₂`, `α₁⁺ = 2000`,
  `uSeq _ = u⋆ = ![1/2, 1/2]`) satisfying every stated Theorem 1 hypothesis while giving
  `C₁ √20 + C₂ < 0 = R_20`.

### 1c. Four Independent Step Errors in Appendix A (`main.tex:1813-1999`)

1. **Unbounded telescoping sum (`main.tex:1879`)**: Appendix A asserts
   `∑_{l=2}^L (φ_{l,i} - φ_{l-1,i}) ≤ 2 D_φ`, where `D_φ = max_{l,i} φ_{l,i}^{-1}`. In fact
   `φ_{l,i} ~ √(l |v̂_{l,i}|) / αbar_l` grows as `Ω(√l)` while `φ_{l,i}^{-1} ≤ 1 = D_φ` decreases;
   `Papers.arxiv_2307_04977.appendixA_term1_L1879_false` proves `2 D_φ < ∑_{l=2}^L (φ_{l,0} - φ_{l-1,0})`
   for all `L ≥ 9` with asymptotic growth `> 2 √L · (7/8) - 13/8`.
2. **Product bound at `p = l` (`main.tex:1893, 1899`)**: Step (a) of the momentum bound in
   Appendix A uses `∏_{q=1}^{l-p} β_{1, l-q+1} ≤ β₁^{l-p} η₁^l`. For `p = l ≥ 1`, the empty product
   equals `1`, strictly exceeding `η₁^l` whenever `η₁ ∈ (0, 1)`
   (`Papers.arxiv_2307_04977.appendixA_term2_L1893_false`).
3. **Missing dimension factor `N` (`main.tex:1999`)**: Appendix A bounds
   `‖Φ_l^{-1/2} 1‖^2 = ∑_{i=1}^N φ_{l,i}^{-1}` by `D_φ` instead of `N * D_φ`
   (`Papers.arxiv_2307_04977.appendixA_term4_L1999_false`).
4. **Unsigned multiplication by `ν_l` (`main.tex:1774, 1813`)**: Appendix A multiplies a one-sided
   Young upper bound for `⟨1, Δu⟩` by `ν_l` (`danNu`) without requiring `ν_l ≥ 0`. Whenever
   `ν_l < 0`, the resulting bound is strictly negative while `ν_l ⟨1, Δu⟩ = 0` on `snSimplexSet`
   (`Papers.arxiv_2307_04977.appendixA_nu_sign_L1813_false`).

### 1d. Sharp Repaired Positive Theorem in the Convex Regime (`ρ = 0`, `β₁ < √β₂`)

- **Formalization**: Restricting to the convex objective `logDetCost` (`ρ = 0`), restoring `β₁ < √β₂`
  (with `0 ≤ β₁`, `0 < β₂ < 1`, `0 ≤ η₁ < 1`, `0 ≤ ηa < 1`, `0 ≤ ρa`,
  `0 < α₁Minus ≤ αbar l ≤ α₁Plus`, `0 < φ_{l,i}`, and `φ_{l,i}^{-1} ≤ φ_{l-1,i}^{-1}`), and
  replacing the four affected Appendix A bounds with exact bounds (including the orthogonal simplex
  projection inequality `Papers.arxiv_2307_04977.sum_phiInv_mul_dStar_sub_nu_sq_le` and explicit
  telescoping up to `φ_L`) yields the verified `O(√L)` bound
  `danRegret (logDetCost JP M) uSeq uStar L ≤ danRepairedCSqrt N β₁ β₂ α₁Minus α₁Plus Du1 DΔ * √L + danRepairedCConst N β₁ η₁ ρa ηa Du1 DΔ Db2`
  (`Papers.arxiv_2307_04977.dan_convex_regret_le_repaired`,
  `Papers.arxiv_2307_04977.dan_convex_regret_le_repaired_of_rhoa_pos`, and joint non-vacuity
  witness `Papers.arxiv_2307_04977.dan_convex_regret_repaired_nonvacuity`).
- **Downstream results not formalized**: No general non-convex (`ρ > 0`) `O(√L)` regret or
  convergence guarantee (`main.tex:1190-1209`) is formalized for `mmCost`, as it depends on
  Theorem 1.

---

### 2. Local / Repairable Discrepancies in Sections II and III

1. **Joint non-convexity of Problem (15) (`main.tex:599`)**:
   - The prose at `main.tex:599` remarks informally that the logarithmic transformation renders
     Problem (15) convex. Beyond the discrete constraint `U ∈ {0, 1}^{N × Q}` (`snBinarySet`),
     `log det C_q(p, u)` is convex separately in `u` for fixed `p ≥ 0`
     (`Papers.arxiv_2307_04977.convexOn_u_log_det_pcrlbMatrix`) and in `p` for fixed `u ≥ 0`
     (`Papers.arxiv_2307_04977.convexOn_p_log_det_pcrlbMatrix`), as used by alternating
     optimization, but `(p, u) ↦ -log det (J_P + ∑_n p u_n M_n)` is not jointly convex on
     `{p ≥ 0} × {u ≥ 0}` (`Papers.arxiv_2307_04977.not_convexOn_joint_pu_neg_log_det_totalFIM`).

2. **Note 1 — Hessian formula & single-point majorization (Section III-A, `main.tex:808, 817`)**:
   - At `main.tex:817`, the Hessian entry of `F_u` is written as `tr(M_m J(u)^{-2} M_n)`
     (`paperHessianLogDetCost`), whereas differentiating `d_{u,n}(u) = -tr(J(u)^{-1} M_n)` gives
     `trueHessianLogDetCost` entry `tr(J(u)^{-1} M_m J(u)^{-1} M_n)`
     (`Papers.arxiv_2307_04977.hasDerivAt_gradLogDetCost_update`). On non-commuting 2×2 matrices
     these differ (`Papers.arxiv_2307_04977.paperHessianLogDetCost_ne_trueHessian`).
   - At `main.tex:808`, requiring `T ⪰ H_u(uCur)` only at the current iterate `uCur` is
     insufficient for global quadratic majorization on `snSimplexSet`
     (`Papers.arxiv_2307_04977.not_isMajorizerOn_quadLogDetSurr_of_local_hessian_le`). Uniform
     dominance `T ⪰ H_u(u)` across `snSimplexSet` suffices
     (`Papers.arxiv_2307_04977.isMajorizerOn_quadLogDetSurr_of_hessian_le`,
     `Papers.arxiv_2307_04977.isMajorizerOn_mmSurrogate_of_hessian_le`).

3. **Note 2 — Missing proximal term `+ ρ_a u^{(k,l)}` in ADMM `u`-update (Section III-A, `main.tex:887`)**:
   - At `main.tex:887`, the paper defines `d_m = d_u - ρ_a (v_m - z_m)` (`admmLinearTermPaper`).
     Expanding the quadratic surrogate `(1/2)(u - uCur)ᵀ T (u - uCur)` together with
     `(ρ_a / 2) ‖u - v_m + z_m‖^2` around `uCur` yields `admmLinearTermRepaired`:
     `d_u + ρ_a (uCur - v_m + z_m)`.
   - `Papers.arxiv_2307_04977.isMinOn_uUpdateClosedForm` proves exact global optimality of
     `uUpdateClosedForm` with `admmLinearTermRepaired`, while
     `Papers.arxiv_2307_04977.admmLinearTermPaper_not_isMinOn` proves that using
     `admmLinearTermPaper` when `ρ_a > 0` fails to minimize `admmAugLag` over `{∑ u_n = 1}`.

4. **Note 3 — Non-monotonicity in Remark 1 (`main.tex:966-968, 1143`)**:
   - Remark 1 asserts that the cost function is non-increasing along the ADMM iteration loop.
     Without dual-ascent safeguarding of `z_m`, one ADMM cycle can strictly increase the MM
     surrogate cost under the repaired update
     (`Papers.arxiv_2307_04977.remark1_admm_cost_increases_repaired`) as well as the augmented
     Lagrangian under the literal paper update
     (`Papers.arxiv_2307_04977.remark1_admm_augLag_increases_paper`).

5. **Note 4 — Power-allocation Lagrangian sign (`main.tex:1300`), missing dimension factor `d` in the FP-WF fixed-point equation (`main.tex:1307`), and boundary water-level non-uniqueness (`main.tex:1328`)**:
   - For `ℒ_pa(p) = ∑_q ℱ_pa(p_q) + λ_pa (P_T - ∑_q p_q)` (`paLagrangian`, `main.tex:1286-1292`),
     the partial derivative w.r.t. `p_q` is `-tr(J_q^{-1} Σ̃_q) - λ_pa`
     (`Papers.arxiv_2307_04977.hasDerivAt_paLagrangian`), whereas `main.tex:1300` writes
     `+tr(J_q^{-1} Σ̃_q) - λ_pa` (`Papers.arxiv_2307_04977.paLagrangian_sign_discrepancy`).
   - By `tr(J_q^{-1} J_{P,q}) + p_q tr(J_q^{-1} Σ̃_q) = d` (`Papers.arxiv_2307_04977.dim_trace_identity`),
     stationarity `tr(J_q^{-1} Σ̃_q) = λ_pa` gives the repaired fixed-point identity
     `p_q = d / λ_pa - tr(J_q^{-1} J_{P,q}) / tr(J_q^{-1} Σ̃_q)`
     (`Papers.arxiv_2307_04977.wffixpoint_repaired_iff`), where `d = Fintype.card δ` is the state
     dimension. The FP-WF fixed-point equation (`main.tex:1307`) omits the factor `d`, matching the
     exact condition only when `d = 1` (`Papers.arxiv_2307_04977.wffixpoint_dim_one_iff`,
     `Papers.arxiv_2307_04977.wffixpoint_fin_one_iff`) and failing for the paper's 4D NCV model
     (`Papers.arxiv_2307_04977.wffixpoint_false_dim_four`,
     `Papers.arxiv_2307_04977.not_forall_wffixpoint_dim_four`).
   - At `main.tex:1328`, the fixed-ratio water-level equation `∑_q max(P_min, μ - η_q) = P_T` has a
     unique solution when `Q * P_min < P_T` (`Papers.arxiv_2307_04977.existsUnique_waterLevel_of_fixedRatio`),
     whereas uniqueness fails at the boundary `Q * P_min = P_T`
     (`Papers.arxiv_2307_04977.not_existsUnique_waterLevel_of_eq_budget`).

## Source & Attribution

- **Title**: *Model-Driven Sensing-Node Selection and Power Allocation for Tracking Maneuvering Targets in Perceptive Mobile Networks*
- **Author(s)**: Lei Xie, Hengtao He, Shenghui Song, Yonina C. Eldar
- **Copyright**: Copyright © 2023 Lei Xie, Hengtao He, Shenghui Song, Yonina C. Eldar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.04977 (`arXiv:2307.04977v2`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization is proved entirely under **standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`).

All sound definitions, constructions, intermediate lemmas, propositions, and remarks from Sections II
and III of `arXiv:2307.04977v2` are formalized inside `namespace Papers.arxiv_2307_04977` on
canonical shared carriers from `Mathlib`, `TauCeti`, and `PaperLib` (`Matrix.PosDef`,
`Matrix.PosSemidef`, `ConvexOn`, `ConcaveOn`, `BoxProjection.{boxSimplexSet, uniformBoxSimplexSet,
waterFillVec}`, `IsMajorizerOn`, `admmAugLagrangian`, `posSemidefRpow`, `CramerRao`). Several
repairable local discrepancies in Sections II–III are paired with counterexamples and adjusted formulations
(`## Formalization Notes`), while the main convergence claim of Section III-B (Theorem 1) and four
steps of its Appendix A proof are formally refuted under all stated hypotheses and replaced by a
sharp repaired convex `O(√L)` convergence theorem (`DANConvergence.lean`).

Sections IV (`Simulation`: Monte-Carlo/PyTorch/MATLAB/CVX benchmarks, Tables I–III, Figs. 3–8) and
V (`Conclusion`) consist of numerical experiments and prose commentary with no mathematical
theorems.

## Module Map

- [Papers/arxiv_2307_04977/](Papers/arxiv_2307_04977/) — Umbrella module exporting all six
  paper modules.
- [Papers/arxiv_2307_04977/SystemModel.lean](Papers/arxiv_2307_04977/SystemModel.lean) — NCV motion model `ncvTransitionMatrix` / `ncvProcessCov`,
  sensing measurement model (`aoaMeas`, `delayMeas`, `dopplerMeas`, `basebandEcho`, `measCov`),
  recursive `priorFIM`, `dataFIM`, `totalFIM`, PCRLB matrix `pcrlbMatrix`, Cramér–Rao Loewner
  comparison `pcrlb_cramerRao_loewner`, `snSimplexSet` (defined via
  `BoxProjection.uniformBoxSimplexSet`, with `snSimplexSet_eq_preimage_boxSimplexSet` and
  `convex_snSimplexSet`), `problem0Obj`, separate convexities in `u` and `p`, and joint
  non-convexity `not_convexOn_joint_pu_neg_log_det_totalFIM`.
- [Papers/arxiv_2307_04977/MMSurrogate.lean](Papers/arxiv_2307_04977/MMSurrogate.lean) — Concave `l₀` approximation `l0Approx` and majorizer
  `l0ApproxSurr`, log-det derivatives and Hessians (`gradLogDetCost`, `trueHessianLogDetCost`,
  `paperHessianLogDetCost`), Note 1 (`paperHessianLogDetCost_ne_trueHessian`,
  `not_isMajorizerOn_quadLogDetSurr_of_local_hessian_le`), repaired global majorization
  (`isMajorizerOn_mmSurrogate_of_hessian_le`), ADMM updates (`uUpdateClosedForm`,
  `vUpdateClosedForm` bridged to `BoxProjection.waterFillVec`, `zUpdate`), Note 2
  (`isMinOn_uUpdateClosedForm` vs `admmLinearTermPaper_not_isMinOn`), Remark 2
  (`uUpdateClosedForm_diagonal_eq`), and Note 3 (`remark1_admm_cost_increases_repaired`,
  `remark1_admm_augLag_increases_paper`).
- [Papers/arxiv_2307_04977/PowerAllocation.lean](Papers/arxiv_2307_04977/PowerAllocation.lean) — Convex power-allocation subproblem (Section III-C) and
  SDP equivalence `prob0p_equiv_prob0pasdp`, Lagrangian derivative `hasDerivAt_paLagrangian` and
  Note 4 (`dim_trace_identity`, `wffixpoint_repaired_iff`, `wffixpoint_dim_one_iff`,
  `wffixpoint_false_dim_four`), water-level existence/uniqueness
  (`existsUnique_waterLevel_of_fixedRatio`, `not_existsUnique_waterLevel_of_eq_budget`), and
  Remark 3 generalized Rayleigh-quotient eigenvalue sandwich (`eigenvalue_inv_mul_iff_eigenvalue_conj`,
  `remark3_rayleigh_ratio_sandwich`).
- [Papers/arxiv_2307_04977/DANDefs.lean](Papers/arxiv_2307_04977/DANDefs.lean) — Alternating optimization target decoupling and monotone descent
  (`problem0Obj_eq_sum_target`, `ao_target_decouple`, `ao_step_monotone`), DAN layer and inner
  ADMM definitions (`danMomentum1`, `danMomentum2`, `danPhiDiag`, `danPhiInv`, `danDStar`, `danNu`,
  `danUpdate`, `danInnerStep`, `danRegret`, `danC1`, `danC2`), recurrence/series lemmas, and the 4D
  NCV + 2-SN instance (`ncvTwoSensorM`).
- [Papers/arxiv_2307_04977/Theorem1Refutation.lean](Papers/arxiv_2307_04977/Theorem1Refutation.lean) — Non-vacuity witness
  `theorem1_nonvacuity_witness`, formal refutations of Theorem 1 (`theorem1_refuted_penalized`,
  `theorem1_universal_false`, `theorem1_refuted_convex_missing_hypotheses`), and Appendix A
  counterexamples (`appendixA_term1_L1879_false`, `appendixA_term2_L1893_false`,
  `appendixA_term4_L1999_false`, `appendixA_nu_sign_L1813_false`).
- [Papers/arxiv_2307_04977/DANConvergence.lean](Papers/arxiv_2307_04977/DANConvergence.lean) — Sharp repaired convex (`ρ = 0`, `β₁ < √β₂`) `O(√L)`
  regret theorems (`dan_convex_regret_le_repaired`, `dan_convex_regret_le_repaired_of_rhoa_pos`)
  and joint non-vacuity witness (`dan_convex_regret_repaired_nonvacuity`).
- [Formalization Notes](#formalization-notes) — Detailed list of all verified mathematical discrepancies, disproofs, and
  repairs.
