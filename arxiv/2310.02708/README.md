# Formalization of `arXiv:2310.02708v3` (BD-RIS with Mutual Coupling)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Beyond Diagonal Reconfigurable Intelligent Surfaces with Mutual Coupling:
Modeling and Optimization* (`arXiv:2310.02708v3`, `FINAL_VERSION.tex`)
under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms,
zero `sorry`s, and zero imported external megatheorems.

## Source & Attribution

- **Title**: *Beyond Diagonal Reconfigurable Intelligent Surfaces with Mutual Coupling: Modeling and Optimization*
- **Author(s)**: Hongyu Li, Shanpu Shen, Matteo Nerini, Marco Di Renzo, Bruno Clerckx
- **Copyright**: Copyright © 2023 Hongyu Li, Shanpu Shen, Matteo Nerini, Marco Di Renzo, Bruno Clerckx (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.02708 (`arXiv:2310.02708v3`); arXiv eess.SP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Mathematical Notes

- **Formalized mathematical content (Sections II–III)**:
  All compiled definitions, multiport impedance/scattering equivalences, SISO optimization
  reformulations, duplication-matrix vectorization, closed-form triangle-inequality optimizer, and
  algorithmic convergence analysis from `FINAL_VERSION.tex` (`arXiv:2310.02708v3`) are proved under
  standard Lean axioms using shared `Mathlib`, `TauCeti`, and `PaperLib` carriers
  (`Matrix.fromBlocks3`, `Matrix.cayley`, `Matrix.duplicationLinearMap`, `NormedRing` Neumann
  series, and `L^∞` matrix operator norms).
- **Figure 1 topologies (`fig:architecture`, `fig/RIS_Architecture.pdf`)**:
  The `M = 4` single-, group-, and fully-connected topologies in Figure 1(a)–(c) are formalized as
  explicit joint non-vacuity witnesses (`fig1SingleBlock4`, `fig1GroupBlock4`, `fig1FullBlock4`,
  `jointNonVacuity_channel_witness`).
- **Section III.C.3 Case 1 erratum and repair**:
  The fixed-`δ` monotonicity claim in `FINAL_VERSION.tex:389–390` does not hold unconditionally for
  fixed `δ > 0`, and boundedness/invertibility requires strict passivity of `Z_II`. Concrete
  counterexamples (`surrogateGain_not_monotone_for_small_delta`,
  `iterCoeffA_sq_not_monotone_concrete`, and literal Algorithm S1–S6 corollaries) together with
  quantitative `O(δ^2)` approximate monotonicity, conditional monotonicity, small-step strict ascent,
  and adaptive decaying-step convergence repairs are formalized under standard Lean axioms. See
  [Formalization Notes](#formalization-notes).
- **Algebraic complexity remark & numerical plots (Sections III.C.2 and IV)**:
  Section III.C.2 (`FINAL_VERSION.tex:379`) notes informally that updating `a^l, b^l, c^l` uses an
  `M × M` matrix inversion per iteration (`O(I M^3)` complex multiplications); no asymptotic runtime
  model is formalized. Section IV (`FINAL_VERSION.tex:395–452`, `eq:z_model`, `fig:channel_gain_Iter`,
  `fig:channel_gain_M`) presents numerical simulation curves for thin-wire dipole arrays and is not
  a mathematical theorem target.

## Module Map

- [Papers/arxiv_2310_02708/](Papers/arxiv_2310_02708/) — Umbrella export module importing all
  seven sub-modules.
- [Defs.lean](Papers/arxiv_2310_02708/Defs.lean) — Port/group index equivalences (`portEquiv`, `groupEquiv`), multiport
  `reflectionCoeff`, `bdRisImpedance`, `IsSymmPureImag`, `IsGroupBDRISImpedance`, `generalChannel`,
  `unilateralScatteringChannel`, `unilateralImpedanceChannel`, SISO optimization quantities, binary
  duplication matrix (`symTriIndex`, `duplicationMatrix`), `optOmegaVec`, `bdRisIterSeq`, and
  Figure 1 `M = 4` non-vacuity witnesses.
- [ChannelModel.lean](Papers/arxiv_2310_02708/ChannelModel.lean) — Section II.A–II.B: Cayley unitarity & symmetry of
  `reflectionCoeff` (`reflectionCoeff_bdRis_props`), passivity invertibility (`IsPassive`,
  `IsStrictlyPassive`), block-matrix unilateral reduction (`result1_zero_blocks`, `result2_s2z`),
  end-to-end equivalence `generalChannel_eq_unilateralImpedanceChannel_of_passive`, quantitative
  unilateral perturbation bound (`reflectionCoeff_unilateral_approx`), and the coupled `M = 4`
  channel witness (`jointNonVacuity_channel_witness`).
- [Optimization.lean](Papers/arxiv_2310_02708/Optimization.lean) — Section III.A–III.B: SISO specialization (`eq:p0`),
  `bdRisUpdate` invariance (`Property 1`, `eq:update_Z`), `L^∞` Neumann series truncation (`eq:p1`
  to `eq:p2`, `O(δ^2)` error), Kronecker vectorization and `duplicationMatrix` /
  `Matrix.duplicationLinearMap` bridge (`eq:p`, `eq:p3`), and triangle-inequality global optimality
  of `optOmegaVec` / `optOmegaMatrix` (`eq:omega`).
- [Algorithm.lean](Papers/arxiv_2310_02708/Algorithm.lean) — Section II.A architecture equivalences (`G = 1` and `G = M`),
  matrix-typed SISO bridge, literal Algorithm S1–S6 state recursion (`bdRisAlgoPair`,
  `bdRisAlgoZ`), iterate passivity/invertibility invariants, exact trigonometric identity `(a)`
  (`surrogateGain_eq_trig`, `surrogateGain_eq_sq_add_sq`), and `C^l ≥ |a^l|^2`.
- [PassiveBounds.lean](Papers/arxiv_2310_02708/PassiveBounds.lean) — Section III.C.3 quantitative Step `(b)` `O(δ^2)` error
  (`surrogateGain_step_approx`), coercivity of strictly passive `Z_II`, uniform resolvent inverse
  bound (`uniform_bdRis_inv_bound_of_isStrictlyPassive`), and uniform upper bounds on `|a^l|^2` and
  `surrogateGain`.
- [Convergence.lean](Papers/arxiv_2310_02708/Convergence.lean) — Section III.C.3 repairs: `O(δ^2)` approximate
  monotonicity (`surrogateGain_sub_le_neumannErr`), conditional monotonicity
  (`surrogateGain_mono_of_ascent_margin`), small-step strict ascent
  (`exists_delta_iterCoeffA_sq_gt`), adaptive step-size global monotone convergence
  (`exists_adaptive_bdRisSeq_converges`), and joint non-vacuity witness
  (`jointNonVacuity_convergence_witness`).
- [ConvergenceCounterexamples.lean](Papers/arxiv_2310_02708/ConvergenceCounterexamples.lean) — Case 1 fixed-`δ`
  monotonicity counterexamples (`surrogateGain_not_monotone_for_small_delta`,
  `iterCoeffA_sq_not_monotone_concrete`, and literal Algorithm S1–S6 corollaries).

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2310_02708'
lake exe axioms --module 'Papers.arxiv_2310_02708'
```

## Formalization Notes

This document logs a statement discrepancy identified during formalization of
`arXiv:2310.02708v3` (*Beyond Diagonal Reconfigurable Intelligent Surfaces with Mutual Coupling:
Modeling and Optimization* by Hongyu Li, Shanpu Shen, Matteo Nerini, Marco Di Renzo, and
Bruno Clerckx) in `FINAL_VERSION.tex`, together with concrete
counterexamples and sharp repairs proved in Lean 4 under standard Lean axioms.

### 1. Section III.C.3 (`Convergence`, `FINAL_VERSION.tex:381–391`) — Fixed-`δ` Monotonicity and Boundedness

### Compiled statement discrepancy

In Section III.C.3 (`FINAL_VERSION.tex`, lines 383–390), the paper combines the exact
trigonometric expansion `(a)`, which yields
`C^l ≥ |a^l|^2`, with the first-order Neumann series approximation `(b)`, written as
`|a^l|^2 ≈ C^{l-1}`, and concludes at lines 389–390:

- *"Therefore, we have $C^l \ge |a^l|^2 \approx C^{l-1}$, which proves that the objective function $C^l$ is monotonically non-decreasing after each iteration."*
- *"Therefore, we conclude that the proposed algorithm converges since the value of the objective function $C^l$ is bounded from above."*

There are two gaps in this reasoning:

1. **Fixed-`δ` non-monotonicity (`FINAL_VERSION.tex:389`)**: Because `(b)` is an approximation
   `|a^l|^2 = C^{l-1} ± O(δ^2)` rather than an inequality `|a^l|^2 ≥ C^{l-1}`, a negative
   second-order Neumann residual of size `O(δ^2)` can outweigh a small or vanishing surrogate
   surplus `C^l - |a^l|^2`. Consequently, for **every** fixed step size `0 < δ ≤ 1/4`—even when
   the Neumann contraction condition `Mbar * δ * ‖(Z_II + Z_I^0)⁻¹‖_∞ < 1` is satisfied—both the
   surrogate sequence `C^l` and the true channel gain `|a^l|^2` can strictly decrease in a single
   update step.
2. **Passivity condition for invertibility and upper boundedness (`FINAL_VERSION.tex:390`)**:
   Invertibility of `Z_II + Z_I^l` at every step and uniform boundedness of `|a^l|^2` and `C^l`
   over all lossless reciprocal group-connected BD-RIS impedances `Z_I` do not follow without a
   passivity assumption on the RIS self/mutual-coupling impedance `Z_II` (such as strict passivity
   `Re(xᴴ Z_II x) > 0` for all `x ≠ 0`).

### Formalized counterexamples (standard Lean axioms)

In `Papers/arxiv_2310_02708/ConvergenceCounterexamples.lean`, both counterexamples are proved on
genuine strictly passive `2 × 2` coupled impedance matrices (`G = 2`, `Mbar = 1`,
`Z_II = [[1, 1/2], [1/2, 1]]`, `IsStrictlyPassive Z_II`, `Z_II 0 1 ≠ 0`) under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`):

- `Papers.arxiv_2310_02708.surrogateGain_not_monotone_for_small_delta` (and its literal
  Algorithm S1–S6 indexing corollary `surrogateGain_algo_not_monotone_for_small_delta`): for fixed
  `Z_II, z_RI, z_IT` and **every** `0 < δ ≤ 1/4`, there exist `z_RT : ℂ` and a lossless
  reciprocal group-connected initialization `Z_I^0` satisfying
  `Mbar * δ * ‖(Z_II + Z_I^0)⁻¹‖_∞ ≤ 7/12 < 1` such that `C^1 < C^0` (`C^2 < C^1` under S1
  `Ω^0 = 0`).
- `Papers.arxiv_2310_02708.iterCoeffA_sq_not_monotone_concrete` (and literal corollary
  `iterCoeffA_sq_algo_not_monotone_concrete`): with `δ = 1/100` and `Z_I^0 = 0` (so
  `Mbar * δ * ‖(Z_II + Z_I^0)⁻¹‖_∞ = 1/50 < 1`), the true channel gain strictly decreases:
  `|a^1|^2 < |a^0|^2 = 1` (`|a^2|^2 < |a^1|^2` under S1 `Ω^0 = 0`).

### Sharp formalized repairs

The quantitative corrections and adaptive convergence proof are formalized in
`Papers/arxiv_2310_02708/PassiveBounds.lean` and `Papers/arxiv_2310_02708/Convergence.lean`:

- **Step `(b)` error and uniform passive boundedness** (`PassiveBounds.lean`):
  - `Papers.arxiv_2310_02708.surrogateGain_step_approx` bounds
    `|(‖a(Z_I + j Im{Ω})‖^2) - surrogateGain(Z_I)| ≤ neumannStepError` at order `O(δ^2)`.
  - `Papers.arxiv_2310_02708.exists_coercive_bound_of_isStrictlyPassive` and
    `Papers.arxiv_2310_02708.uniform_bdRis_inv_bound_of_isStrictlyPassive` establish a uniform
    operator-norm bound on `(Z_II + Z_I)⁻¹` across all `IsGroupBDRISImpedance Z_I`, yielding
    uniform upper bounds on `|a^l|^2` (`iterCoeffA_sq_bounded_of_isStrictlyPassive`) and `C^l`
    (`surrogateGain_bounded_of_isStrictlyPassive`).
- **Approximate monotonicity, small-step strict ascent, and adaptive convergence** (`Convergence.lean`):
  - `Papers.arxiv_2310_02708.surrogateGain_sub_le_neumannErr` (and
    `surrogateGain_algo_sub_le_neumannErr`): `C^l - C^{l+1} ≤ neumannStepError = O(δ^2)`.
  - `Papers.arxiv_2310_02708.surrogateGain_mono_of_ascent_margin`: exact monotonicity
    `C^l ≤ C^{l+1}` whenever the next-step sine-squared surrogate surplus dominates the Neumann
    error.
  - `Papers.arxiv_2310_02708.exists_delta_iterCoeffA_sq_gt`: at every non-stationary iterate
    where `a ≠ 0` and the first-order sine-squared ascent coefficient is positive, there exists
    `δ₀ > 0` such that all `δ ∈ (0, δ₀]` strictly increase `|a|^2`.
  - `Papers.arxiv_2310_02708.exists_adaptive_bdRisSeq_converges`: under strict passivity of
    `Z_II` and an initial `IsGroupBDRISImpedance Z_I0`, there exists an adaptive decaying step-size
    sequence `δSeq l ≥ 0` with `δSeq l → 0` that preserves `IsGroupBDRISImpedance`, takes
    strictly positive ascending steps at every non-stationary iterate (`a^l ≠ 0`, `S^l > 0`),
    makes `|a^l|^2` monotonically non-decreasing, and ensures that both `|a^l|^2` and
    `surrogateGain` converge to a common finite limit `L`.
