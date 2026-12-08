# Lean 4 Formalization of `arXiv:2303.07175`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Non-equilibrium steady states as saddle points and EDP-convergence for slow-fast gradient systems*
- **Author(s)**: Alexander Mielke
- **Copyright**: Copyright © 2023 Alexander Mielke (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.07175 (`arXiv:2303.07175v2`); DOI: https://doi.org/10.1063/5.0149910; Journal of Mathematical Physics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete Lean 4 formalization (zero `sorry`s, proved strictly under
standard Lean axioms `propext`, `Classical.choice`, and `Quot.sound`) of Alexander Mielke,
*"Non-equilibrium steady states as saddle points and EDP-convergence for slow-fast gradient
systems"* (`arXiv:2303.07175v2`, dated 9 March 2023 and revised 10 October 2023; compiled source
`NESS_saddle20231005.ltx`).

## Scope & Source Figures

All declarations live in `namespace Papers.arxiv_2303_07175`, built on canonical carriers and
theories from `Mathlib`, `TauCeti`, and `PaperLib` (`PaperLib.Optimization.Minimax.SaddlePoint`,
`PaperLib.Optimization.Convex.FenchelRockafellar`, `PaperLib.Analysis.ODE.Sturm`, and
`PaperLib.Analysis.Variational.InfimalConvolution`).

### Source Figures

- **Figure 1** (§4.2, `NESS_saddle20231005.ltx:1815`, TikZ): depicts the two fast binary
  mass-action reactions `A + B ⇌ D` (rate `κ₁/ε`), `A + D ⇌ C` (rate `κ₂/ε`), and the effective
  ternary reaction `2A + B ⇌ C` (rate `κ_eff`), formalized in `CoshStructure.lean` and
  `SlowFastApplications.lean`.
- **Figure 2** (§5.1, `NESS_saddle20231005.ltx:2048`, TikZ): depicts the piecewise-affine
  coordinate maps `ψ_ε : [-2, 2] ↔ [-1 - ε, 1 + ε]` and `ϕ_ε = ψ_ε⁻¹` and the rescaled diffusion
  tensor `K_ε`, formalized in `MembraneMaps.lean` and `MembranePDE.lean`.
- **Figure 3** (§5.1, `NESS_saddle20231005.ltx:2171–2184`, `pic/MembraneEPS01.pdf` and
  `pic/MembraneEPS00.pdf`): empirical numerical PDE solution plots comparing `ε = 0.1` against the
  `ε → 0` transmission limit.

## Module Structure

- [`Papers/arxiv_2303_07175/`](Papers/arxiv_2303_07175/): root umbrella exporting all modules
  below.
- [`Basic.lean`](Papers/arxiv_2303_07175/Basic.lean) (§§1.1, 2.1–2.3): dissipation potentials `IsDissipPotential`, Fenchel
  conjugate `dissipConj`, dissipation rate `dissipRate`, port gradient flows `IsPortGradFlow`,
  NESS `IsNESSEqn` / `IsNESS`, B-functions `bFun`, slope hulls `slopeHull`, global saddle points
  `IsGlobalSaddle`, estimates `estimSP_a` / `estimSP_b`, repaired unconstrained saddle
  characterizations `saddleNESS_mp` / `saddleNESS_mpr_of_forall_zero` / `saddleNESS_part_b` /
  `saddleNESS_part_c`, and constrained saddle problems `IsConstrainedSaddle` /
  `IsNullConstrainedSaddle`.
- [`SaddleExamples.lean`](Papers/arxiv_2303_07175/SaddleExamples.lean) (§2.2 & Appendix A): quadratic and plasticity saddle
  examples (`bQuad`, `plasticityR`, `exists_multiple_saddle_plasticity`), Euler–Lagrange equations
  (`bFun_hasFDerivAt_of_neg_deriv`, `eulerLagrange_neg_deriv_iff`), repaired perturbed gradient
  systems (`bPerturbed`, `perturbed_eulerLagrange`), Appendix A minimax and reflexive Banach
  existence/uniqueness theorems (`saddles_minmax_le`, `saddle_minmax_eq`,
  `saddle_duality_gap_example_tanh`, `no_saddle_with_zero_gap_example`, `saddle_segment_constancy`,
  `exists_saddleOn_reflexive_banach`, `exists_saddle_reflexive_banach`,
  `existsUnique_saddle_reflexive_banach`), and formalization-note counterexamples.
- [`ConstrainedSaddle.lean`](Papers/arxiv_2303_07175/ConstrainedSaddle.lean) (§§2.1, 2.3): qualified Maas–Mielke duality
  `maasMielke_duality` (plus qualification counterexample `maasMielke_qualification_counterexample`),
  port-relation characterization `dissipConj_portPrimalDissip_eq_sInf`, null-saddle characterization
  `isNESSEqn_of_isConstrainedSaddle_neg_deriv`, and constrained saddle existence
  `existsUnique_isConstrainedSaddle`, `isNullConstrainedSaddle_of_surjective_deriv`,
  `isNESSEqn_of_surjective_deriv`.
- [`BERStructure.lean`](Papers/arxiv_2303_07175/BERStructure.lean) (§§2.4–2.5): NESS minimization `nessMinObjective`,
  repaired equivalence `isConstrainedSaddle_of_argmin_outer` and
  `isConstrainedSaddle_of_isMinOn_nessMinObjective` (plus counterexamples
  `minNess_sign_mismatch_counterexample` and `minNess_forward_counterexample`), BER duality
  structures `HasBERStructure`, and reduced B-function structure theorem `hasBERStructure_bFunRed`.
- [`CoshStructure.lean`](Papers/arxiv_2303_07175/CoshStructure.lean) (§§4.2, 5.2–5.3): Boltzmann function `lambdaB`, cosh
  dual dissipation `coshDissip` (including `coshDissip_log_eq`), binary-to-ternary effective rate
  `kappaEff`, algebraic elimination `binaryReactionAlgebraicElim_iff`, two-cosh inner infimum
  `isLeast_coshDissip_add`, and reaction B-function reduction `sSup_sInf_reactFastB_eq` /
  `hasGradientAt_reactEffRStar_neg_grad_eq`.
- [`MembraneMaps.lean`](Papers/arxiv_2303_07175/MembraneMaps.lean) (§§5.1, 5.3): piecewise-affine coordinate maps
  `psiEps` / `phiEps`, bijectivity `bijOn_phiEps_Ioo`, harmonic mean tensor `harmonicMeanMatrix`,
  derivative `hasDerivAt_phiEps_rds`, and RDS coefficient scaling counterexample
  `rds_coeff_scaling_counterexample`.
- [`MembranePDE.lean`](Papers/arxiv_2303_07175/MembranePDE.lean) (§§5.1–5.2): linear diffusion membrane energy pullback
  `membrane_energy_pullback_eq` (with scaling counterexample
  `membrane_pullback_scaling_counterexample`), dissipation pullback `membrane_dissip_pullback_eq`,
  mass conservation `membrane_mass_conservation`, static fast minimization
  `sInf_membraneQuadFastRStar_eq`, and Otto-structure membrane saddle-point and minimax theorem
  `membrane_formula_saddle_and_minimax`.
- [`MembraneRDS.lean`](Papers/arxiv_2303_07175/MembraneRDS.lean) (§5.3): Sturm–Liouville basis `(H_-, H_+)` existence,
  positivity, bounds, and quasi-Wronskian identity; reaction-diffusion membrane saddle-point and
  minimax theorem `membrane_rds_saddle_and_minimax`; constant-coefficient formulas
  `membRDS_const_coeffs`; and `M_eff` counterexample `membRDS_const_Meff_counterexample`.
- [`SlowFastReduction.lean`](Papers/arxiv_2303_07175/SlowFastReduction.lean) (§§1.2, 3.1–3.2): dual gradient-flow and
  EDP equivalences (`gradFlow_iff_dual`, `gradFlow_curve_edp_equiv`, `edi_of_dual_edi_red`),
  abstract Case-1 slow-fast reduction (`case1_hasBERStructure`), and abstract Case-2 factored
  subspace slow-fast reduction (`case2FactoredSubspace`, `case2_hasBERStructure`,
  `case2_effGradFlow_flux_hasFDerivAt`).
- [`SlowFastApplications.lean`](Papers/arxiv_2303_07175/SlowFastApplications.lean) (§§4.1–4.2): quadratic slow-fast
  Schur complement and Case-1 BER reduction (`quadBlock_schur_identity`, `quad_ness_iff`,
  `quad_bFunRed_eq_bQuad`, `quadEnergy_factor_two_counterexample`) and 4D binary-to-ternary
  reaction gradient-flow BER reduction (`react_case1_bFun_red_eq_ber`, `react_gradFlow_elim_eq`).
- [`MembraneApplications.lean`](Papers/arxiv_2303_07175/MembraneApplications.lean) (§§5.1–5.3): dual-to-primal dissipation
  reconstruction (`dualToPrimalDissip`, `hasBERStructure_of_dual`) and Case-2 BER reductions for the
  quadratic diffusive membrane (`membraneQuad_case2_reduction`, `membraneQuad_case2_flux_hasFDerivAt`),
  Otto membrane (`ottoMembrane_case2_reduction`), and reaction-diffusion membrane
  (`rdsReduced_case2_reduction`).
- [`NonVacuityWitnesses.lean`](Papers/arxiv_2303_07175/NonVacuityWitnesses.lean): unconditional non-degenerate joint-hypothesis
  witnesses on concrete Euclidean and non-constant membrane spaces (`pgs_ness_nonvacuity_witness`,
  `constrainedSaddle_existence_nonvacuity_witness`, `ber_and_slowfast_nonvacuity_witness`,
  `membrane_nonvacuity_witness`), plus public admissibility producers `isAdmRDSDensity_rdsSaddle`
  and `isAdmRDSForce_rdsSaddle`.

## Verification

Verified on frozen `HEAD` via scoped `lake build`,
scoped `lake exe runLinter --no-build`,
scoped `lake exe module-system Papers.arxiv_2303_07175`,
and `lake exe axioms --module Papers.arxiv_2303_07175`.

## Formalization Notes

Source reference: Alexander Mielke, *"Non-equilibrium steady states as saddle points and
EDP-convergence for slow-fast gradient systems"*, `arXiv:2303.07175v2` (dated 9 March 2023,
revised 10 October 2023; `NESS_saddle20231005.ltx`).

Each entry below documents a minor discrepancy between a compiled formula or statement in
`NESS_saddle20231005.ltx` and the sharp mathematical statement that holds on genuine canonical
carriers, together with its formalized counterexample theorem and repaired formalization in
`Papers.arxiv_2303_07175` (all proved under standard Lean axioms `propext`, `Classical.choice`,
and `Quot.sound`).

1. **Unconstrained saddle-point characterization (§2.2, part (a); `NESS_saddle20231005.ltx:764–769`)**
   - *Discrepancy*: The stated equivalence between `(uBar, ξBar)` being a global saddle point of
     `B_{E,R}` and `R*(uBar, ξBar) = 0 ∧ R*(uBar, -DE(uBar)) = min_u R*(u, -DE(u))` requires
     additional hypotheses in both directions:
     - (`⇒`): If `R*(u, -DE(u)) = +∞` for all `u`, then `B_{E,R} ≡ -∞` everywhere and every pair is
       a global saddle point regardless of `R*(uBar, ξBar)`. Witnessed by
       `Papers.arxiv_2303_07175.saddleNESS_degenerate_top_counterexample` (`SaddleExamples.lean`).
     - (`⇐`): When `R` is state-dependent, `R*(uBar, ξBar) = 0` at a single `uBar` does not ensure
       `R*(u, ξBar) = 0` at `u ≠ uBar`, allowing `B(u, ξBar) > 0` for `u ≠ uBar`. Witnessed by
       `Papers.arxiv_2303_07175.saddleNESS_state_dep_counterexample` (`SaddleExamples.lean`)
       using `R(u, v) = |v| / (1 + u²) + v² / 2` and `E ≡ 0`.
   - *Repair*: `Papers.arxiv_2303_07175.saddleNESS_mp` (`Basic.lean`) proves `⇒` assuming
     `∃ u₀, dissipConj R u₀ (-DE u₀) ≠ ⊤`; `Papers.arxiv_2303_07175.saddleNESS_mpr_of_forall_zero`
     proves `⇐` assuming `∀ u, dissipConj R u ξBar = 0`, yielding the exact equivalence
     `Papers.arxiv_2303_07175.saddleNESS_iff_of_stateIndep` for state-independent dissipation.

2. **Perturbed gradient systems (§2.2; `NESS_saddle20231005.ltx:842–843, 855`)**
   - *Discrepancy*: The displayed perturbed B-function at `NESS_saddle20231005.ltx:842–843`
     writes `R*(u, ξ) - ⟨ξ, V(u)⟩ - R*(u, -DE(u)) - ⟨DE(u), V(u)⟩`, whose linear terms in `V(u)`
     have opposite signs relative to the Euler–Lagrange equation `V(u_*) + D_ξ R*(u_*, -DE(u_*)) = 0`
     (and line 855 prints `V(q)` for `V(u)`). Witnessed by
     `Papers.arxiv_2303_07175.perturbed_sign_mismatch_counterexample` (`SaddleExamples.lean`).
   - *Repair*: `Papers.arxiv_2303_07175.bPerturbed` uses `+ ⟨ξ, V(u)⟩ + ⟨DE(u), V(u)⟩`, under
     which `Papers.arxiv_2303_07175.perturbed_eulerLagrange` (`SaddleExamples.lean`) proves the
     stated stationarity at steady states of the perturbed flow.

3. **Constrained Fenchel duality (Maas–Mielke lemma, §2.4; `NESS_saddle20231005.ltx:1147–1155`)**
   - *Discrepancy*: The equality `inf_{B ξ = z} Ψ*(ξ) = sup_{Λ} (⟨Λ, z⟩ - Ψ(B* Λ))` is stated
     for lower semicontinuous convex `Ψ : X → ℝ_∞` without a properness or qualification hypothesis.
     On `X = ℝ²`, a proper convex lower semicontinuous dissipation potential can have primal
     infimum `⊤` and dual supremum `0`, witnessed by
     `Papers.arxiv_2303_07175.maasMielke_qualification_counterexample` (`ConstrainedSaddle.lean`).
   - *Repair*: `Papers.arxiv_2303_07175.maasMielke_duality` (`ConstrainedSaddle.lean`) establishes
     strong duality under reflexivity, convexity, `Ψ ≠ ⊥`, and continuity qualification (local
     upper boundedness of `Ψ`) at a point in `range(B*)`.

4. **NESS minimization formulation (§2.4; `NESS_saddle20231005.ltx:1078–1141`)**
   - *Discrepancies*:
     - Lines 1085–1086 and 1129–1130 print `+ ⟨η, y⟩_Y` instead of `- ⟨η, y⟩_Y` in the
       minimization objective (contradicting the Legendre sign at line 1126). With `+ ⟨η, y⟩_Y`, the
       objective can be strictly negative even at feasible points; witnessed by
       `Papers.arxiv_2303_07175.minNess_sign_mismatch_counterexample` (`BERStructure.lean`).
     - Even with the `- ⟨η, y⟩_Y` sign repaired, when `R` is state-dependent, a unique global
       minimizer (or null-minimizer) paired with the inner dual optimizer `ξBar` need not satisfy
       the outer saddle inequality `B(uBar, ξBar) ≤ B(u, ξBar)`. Witnessed by
       `Papers.arxiv_2303_07175.minNess_forward_counterexample` (`BERStructure.lean`).
   - *Repair*: `Papers.arxiv_2303_07175.nessMinObjective` uses `- ⟨η, y⟩_Y`;
     `Papers.arxiv_2303_07175.isConstrainedSaddle_of_argmin_outer` recovers constrained saddle
     points under the explicit outer saddle condition, and
     `Papers.arxiv_2303_07175.isConstrainedSaddle_of_isMinOn_nessMinObjective` recovers the full
     forward implication for state-independent dissipation (`BERStructure.lean`).

5. **Quadratic slow-fast energy (§4.1; `NESS_saddle20231005.ltx:1700–1703`)**
   - *Discrepancy*: The printed energies `E(U) = (1/2) ⟨A_s U - μ_s, U⟩` and
     `e(w) = (1/2) ⟨A_f w - μ_f, w⟩` apply the factor `1/2` to the linear source terms `μ_s`, `μ_f`,
     whereas the subsequent gradient-flow and Schur-complement formulas use `DE(U) = A_s U - μ_s`
     and `De(w) = A_f w - μ_f`. Witnessed by
     `Papers.arxiv_2303_07175.quadEnergy_factor_two_counterexample` (`SlowFastApplications.lean`).
   - *Repair*: `Papers.arxiv_2303_07175.quadEnergy` defines `(1/2) ⟨A x, x⟩ - ⟨μ, x⟩`, giving
     the exact derivatives and Schur-complement BER reduction (`SlowFastApplications.lean`).

6. **Linear diffusion membrane coordinate transformation and port order (§5.1;
   `NESS_saddle20231005.ltx:2081–2085, 2206–2210`)**
   - *Discrepancy*: Line 2083 writes the energy pullback with a reciprocal derivative factor
     `ρ(y) = (ϕ'_ε(y))⁻¹ u(ϕ_ε(y))`, which introduces an extra `ε²` factor inside the membrane and
     yields `9/8 ≠ 3/2` for constant unit data at `ε = 1/2`. Witnessed by
     `Papers.arxiv_2303_07175.membrane_pullback_scaling_counterexample` (`MembranePDE.lean`).
   - *Repair*: Using the direct density pullback `ρ = u ∘ ϕ_ε` restores the exact energy pullback
     in `Papers.arxiv_2303_07175.membrane_energy_pullback_eq` (`MembranePDE.lean`).
   - *Port ordering note*: At `NESS_saddle20231005.ltx:2206–2210`, `R_Y(η(-1), η(1))` is written
     with port order `(-1, 1)` while `P(η(1), η(-1))` reverses the input pair;
     `Papers.arxiv_2303_07175.hasFDerivAt_membraneQuadRStarY` (`MembraneApplications.lean`) states
     the exact Fréchet derivative in consistent `(η(-1), η(1))` port coordinates.

7. **Reaction-diffusion membrane coefficient scaling (§5.3; `NESS_saddle20231005.ltx:2467–2471`)**
   - *Discrepancy*: The displayed scaling prints `A_ε(y) = Ā(ψ_ε(y))` (using `ψ_ε` instead of
     `ϕ_ε`) and `K_ε(y) = (ϕ_ε(y))⁻¹ K̄(ϕ_ε(y))` (dividing by `ϕ_ε(y)` instead of `ϕ'_ε(y)`, which
     is negative for `y < 0` and vanishes/undefined at `y = 0`). Witnessed by
     `Papers.arxiv_2303_07175.rds_coeff_scaling_counterexample` (`MembraneMaps.lean`).
   - *Repair*: `A_ε(y) = Ā(ϕ_ε(y))` and `K_ε(y) = (ϕ'_ε(y))⁻¹ K̄(ϕ_ε(y))` restore positivity on
     `(-1 - ε, 1 + ε)` and the transformed fast-slow structure (`MembraneMaps.lean`, `MembraneRDS.lean`).

8. **Cosh-logarithmic identity (§5.3; `NESS_saddle20231005.ltx:2550–2551`)**
   - *Discrepancy*: Line 2550–2551 writes `C*(log α) = (α^{1/4} - α^{-1/4})²`, omitting a factor
     of `2`; the subsequent reaction-diffusion membrane dissipation formula uses the true value
     `2 (α^{1/4} - α^{-1/4})²`.
   - *Verification*: Proved as `Papers.arxiv_2303_07175.coshDissip_log_eq` (`CoshStructure.lean`).

9. **Constant-coefficient effective permeability (§5.3, reaction-diffusion membrane theorem;
   `NESS_saddle20231005.ltx:2531–2535`)**
   - *Discrepancy*: For constant coefficients `K̄, Ā, B̄ > 0` with `σ² = Ā^{1/2} B̄ / K̄`, the
     printed formula `M_eff = (K̄ / Ā) σ cosh(2σ) / sinh(2σ)` equals `H'_+(1) K̄ / Ā = M_eff + M_+`
     rather than `M_eff = H'_+(-1) K̄ / Ā = (K̄ / Ā) σ / sinh(2σ)`. Witnessed by
     `Papers.arxiv_2303_07175.membRDS_const_Meff_counterexample` (`MembraneRDS.lean`).
   - *Repair*: `Papers.arxiv_2303_07175.membRDS_const_coeffs` (`MembraneRDS.lean`) derives the
     exact hyperbolic basis `(H_-, H_+)` and proves `M_eff = (K̄ / Ā) (σ / sinh(2σ))`,
     `M_+ = M_- = (B̄ / √Ā) ((cosh(2σ) - 1) / (σ sinh(2σ)))`, and `H₁_+(1) = M_eff + M_+`.
