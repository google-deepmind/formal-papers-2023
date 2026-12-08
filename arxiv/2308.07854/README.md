# Model Predictive Control with Dynamic Move Blocking (`arXiv:2308.07854v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Model predictive control with dynamic move blocking*
- **Author(s)**: Valentina Breschi, Simone Formentin, Alberto Leva
- **Copyright**: Copyright © 2023 Valentina Breschi, Simone Formentin, Alberto Leva (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.07854 (`arXiv:2308.07854v1`); arXiv eess.SY (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope

This formalization covers all sound theoretical definitions, lemmas, propositions, and theorems in
Sections 2–3 of `arXiv:2308.07854v1`, together with the 2D LTI plant of Section 4, proved with
zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Four
unguarded claims in `arXiv:2308.07854v1` fail as stated and are negated by compiling counterexamples
(see `## Formalization Notes` below): three are proved in sharp repaired forms, while the second
inequality of Lemma 3 (eq. (21)) and its dependent Remark 3 (eq. (24)) do not hold in general for
fixed finite `N`, so Remark 3 is omitted as a positive theorem.

- **Infinite-horizon costs & analytical DMB model**: `infCost`, `infOptValue`, `closedLoopInfCost`,
  and `dmbInfCost` are valued in `ℝ≥0∞` (`ENNReal`) so divergent series evaluate to `⊤` rather than
  `0`, with finiteness and summability proved directly from the Lyapunov decrease inequalities.
  `dmbInfCost` models the paper's analytical eq. (20b) (one blocked prefix of length `N_B` followed
  by the reduced-horizon feedback law `μ_{N - N_B}`), matching the analytical arguments of
  Section 3.1 rather than the repeated re-blocking loop sketched in Algorithm 1.
- **Asymptotic stability**: `thm_asymptotic_stability` proves global attractivity to a compact
  target set `A` from positive definiteness of `ℓ` (`hpd`) and Lyapunov stability under the
  standard Grüne–Rantzer (2008) continuity/vanishing condition (`hcont`) on `V_{N - N_B}` at `A`.
- **Remarks 1–5 & Algorithm 1**: Remark 1 (`N_B ≤ N` and full-horizon blocking `dmbOptValue_self`)
  and Remark 4 (`N_OP ≤ N_B ≤ N - 2`) are reflected in theorem hypotheses and `dmbOptValue_self`;
  Algorithm 1 is formalized via first-action Bellman optimality extraction
  (`isMinOn_first_of_isMinOn_finiteCost_succ`) and the applied `(N_B + 1)`-step control sequence
  (`dmbAlgAppliedControl`, `dmbAlgAppliedControl_eq_dmbControlSeq`); Remark 2 holds under prefix
  alignment (`dmbOptValue_mono_of_prefix_eq`) and fails for fixed `u_tilde`
  (`counterexample_remark2`); Remark 3 (eq. (24)) fails alongside the second inequality of Lemma 3
  (eq. (21)) (`counterexample_lemma_ranking`) and is omitted as a positive theorem; Remark 5
  (`sections/03-DMB-MPC.tex:272-278`, Grüne & Rantzer 2008 Proposition 4.7) is proved in
  `gruneValueBound_of_controllability`.
- **Section 4 numerical example**: The 2D LTI plant (`section4A`, `section4B`, `section4Step`,
  `section4Step_eq_mulVec`, `section4Output`, equivalence with `Matrix.controlTrajectory`), input
  constraint set `[-1, 1]` (`Section4Input`), positive-definite coercive quadratic stage cost
  (`section4Q`, `posDef_section4Q`, `section4Cost`, `section4Cost_eq_quadForm`,
  `section4Cost_coercive`), initial condition `(1, -1)ᵀ`, horizons `N = 6`, `N_B = 3`, and
  instantiations of Lemmas 1 and 2 are formalized in `Section4Plant.lean`. The empirical simulation
  plots and RMSE table (`Figure 1`, `Table I`) are simulation outputs rather than formal theorems.

## Formalization Notes

All items below refer to the compiled LaTeX source of `arXiv:2308.07854v1`
(`arXiv:2308.07854`). Each discrepancy is accompanied by a compiling
counterexample under standard Lean axioms on a controllable 1D linear time-invariant system with
strictly positive-definite, proper quadratic stage cost and compact target `A = {0}` in
`Papers/arxiv_2308_07854/Counterexamples.lean` (including an explicit previous-step optimality
witness for `u_tilde` whenever `u_tilde` enters the claim), together with the sharp repaired
statement in `DMBProperties.lean` or `PerformanceBounds.lean`.

1. **Monotonicity in the blocking horizon `N_B` for fixed `u_tilde` (Remark 2,
   `sections/03-DMB-MPC.tex:167-173`, `arXiv:2308.07854v1`, eq. (18))**: Under eqs. (6d) and (12c),
   the blocked prefix is the length-`N_B` suffix `k ↦ u_tilde(N - N_B + k)` of `u_tilde`. Varying
   `N_B` with fixed `u_tilde` shifts the starting index `N - N_B`, so the `N_B^{(1)}`-step blocked
   prefix need not match the first `N_B^{(1)}` actions of the `N_B^{(2)}`-step prefix. In
   `Papers.arxiv_2308_07854.counterexample_remark2`, on `x(t + 1) = (1/2) x(t) + u(t)` with
   `ℓ(x, u) = x² + u²`, `N = 3`, `N_B^{(1)} = 1`, `N_B^{(2)} = 2`, `x = 2`, and
   `u_tilde = [-9/2, -1, 0, ...]` (exact 3-step optimal from `x_prev = 17`),
   `V_3^{DMB,(2)}(2) = 5 < 41/8 = V_3^{DMB,(1)}(2)`. Monotonicity holds along any shared prefix
   (`prefixOptValue_mono`) and under prefix alignment in
   `Papers.arxiv_2308_07854.dmbOptValue_mono_of_prefix_eq`.
2. **Ranking of infinite-horizon closed-loop costs (Lemma 3, `sections/03-DMB-MPC.tex:188-203`,
   eq. (21), and Remark 3, `sections/03-DMB-MPC.tex:204-209`, eq. (24), `arXiv:2308.07854v1`)**:
   Passing to `N → ∞` in `V_N(x) ≤ V_N^{DMB}(x)` compares `V_∞(x)` against `δ(x) + V_∞(x_{N_B})`
   rather than `V_∞^{μ_N}(x)` against `V_∞^{μ_N^{DMB}}(x)` for fixed finite `N`. In
   `Papers.arxiv_2308_07854.counterexample_lemma_ranking`, on `x(t + 1) = 3 x(t) + u(t)` with
   `ℓ(x, u) = x² + (x + u)² + 2 u²`, `N = 3`, `N_B = 1`, `x = 1`, and
   `u_tilde = [-303/16, -27/4, -3, 0, ...]` (exact 3-step optimal from `x_prev = 129/16`),
   `V_∞^{μ_3}(1) = 5123/213` while `V_∞^{μ_3^{DMB}}(1) = 23 < 5123/213` (for both `μ_2` and `μ_3`
   tails), negating both the second inequality of Lemma 3 (eq. (21)) and its relative-suboptimality
   corollary in Remark 3 (eq. (24)). The unconditional lower bounds of Lemma 3
   (`Papers.arxiv_2308_07854.infOptValue_le_rh_infCost` and
   `Papers.arxiv_2308_07854.infOptValue_le_dmb_infCost`) hold as stated.
3. **Exponent in the value-function shrinking factor (Proposition 2,
   `sections/03-DMB-MPC.tex:254-264`, `arXiv:2308.07854v1`, eqs. (31)–(32))**: Under Assumption 1
   for `M` stages, Grüne and Rantzer (2008, Proposition 4.4) gives `γ^{M - 1}` in the denominator of
   `η` (`γ^{N - N_B - 1}` rather than `γ^{N - N_B}`). For `γ ≥ 1`, `γ^{M - 1} ≤ γ^M` and the stated
   formula is recovered verbatim (`Papers.arxiv_2308_07854.prop_value_function_shrinking_of_one_le`,
   `prop_value_function_shrinking_dmb_of_one_le`); for `0 < γ < 1`,
   `Papers.arxiv_2308_07854.counterexample_proposition2` (`x(t + 1) = (1/2) x(t) + u(t)`,
   `ℓ(x, u) = x² + u²`, `N = 4`, `N_B = 2`, `γ = 1/8`, `x = 4`, `u_tilde ≡ 0` optimal from
   `x_prev = 0`) gives `η(1/8, 2) V_2(1) = 72/65 > 1 = V_1(1)`. The sharp bound `etaSharp` holds for
   all `γ > 0` (`Papers.arxiv_2308_07854.prop_value_function_shrinking_etaSharp`,
   `prop_value_function_shrinking_dmb`), and Theorem 1 remains valid for all `γ > 0` via the extra
   factor of `γ` in `delta_optValue_succ_le`.
4. **Overall DMB suboptimality bound (Theorem 2, `sections/03-DMB-MPC.tex:323-352`,
   `arXiv:2308.07854v1`, eq. (39))**: Lines 338–343 deduce `V_∞(x_{N_B}) ≤ V_∞(x)` by dropping the
   first `N_B` nonnegative terms, but `x_{N_B}` follows the fixed blocked controls `u_tilde` whereas
   `V_∞(x)` minimizes over unconstrained controls from `x`. In
   `Papers.arxiv_2308_07854.counterexample_theorem2`, on `x(t + 1) = (1/2) x(t) + u(t)` with
   `ℓ(x, u) = x² + u²`, `N = 4`, `N_B = 2`, `γ = 1/3`, `x = 1/10`, and
   `u_tilde = [77/4, 9/2, 1, 0, ...]` (exact 4-step optimal from `x_prev = -145/2`), all hypotheses
   of Theorem 2 hold and `1/100 ≤ V_∞(1/10) ≤ 1/75`, yet `x_2 = 21/40` gives
   `V_∞^{μ_2}(x_2) ≥ 1/4`, violating eq. (39). We prove the unconditional bound
   `Papers.arxiv_2308_07854.thm_dmb_suboptimality_unconditional` and recover eq. (39) verbatim under
   `V_∞(x_{N_B}) ≤ V_∞(x)` in
   `Papers.arxiv_2308_07854.thm_dmb_suboptimality_of_value_nonincreasing`.

Downstream results not formalized (depend on the second inequality of Lemma 3, eq. (21)):
Remark 3 (eq. (24), `sections/03-DMB-MPC.tex:204-209`).

## Section-to-Module Mapping

| Paper section / result (`arXiv:2308.07854v1`) | Lean module | Main declarations |
| :--- | :--- | :--- |
| Section 2: Nonlinear dynamics, finite/infinite costs, `V_N`, Bellman principle, `μ_N` | `Defs.lean` | `openLoopState`, `closedLoopState`, `finiteCost`, `optValue`, `optValue_succ`, `IsRHFeedback`, `infCost`, `infOptValue`, `closedLoopInfCost` |
| Section 3: Blocked MPC, `x_{N_B}`, `δ(x)`, `V_N^{DMB}`, `V_∞^{μ_N^{DMB}}`, Assumption 1 | `Defs.lean` | `blockedPrefix`, `IsBlockedControl`, `predictedState`, `blockedCost`, `dmbOptValue`, `dmbInfCost`, `GruneValueBound` |
| Section 3.1, Remark 1, Lemma 1 & Algorithm 1 (Reduced-horizon equivalence & step) | `DMBProperties.lean` | `dmbOptValue_self`, `finiteCost_blocked_eq`, `isMinOn_blocked_iff_reduced`, `isMinOn_blocked_iff_reduced_of_isBlocked`, `sInf_blocked_eq_dmbOptValue`, `isMinOn_first_of_isMinOn_finiteCost_succ`, `dmbAlgAppliedControl`, `dmbAlgAppliedControl_eq_dmbControlSeq` |
| Section 3.1, Lemma 2 & Remark 2 (repaired/disproved) | `DMBProperties.lean`, `Counterexamples.lean` | `optValue_le_prefix_add_optValue`, `optValue_le_dmbOptValue`, `prefixOptValue_mono`, `dmbOptValue_mono_of_prefix_eq`, `counterexample_remark2` |
| Section 3.1, Lemma 3 (eq. (21)) & Remark 3 (eq. (24), disproved) | `DMBProperties.lean`, `Counterexamples.lean` | `infOptValue_le_rh_infCost`, `infOptValue_le_dmb_infCost`, `counterexample_lemma_ranking` |
| Section 3.1, Proposition 1 (Grüne & Rantzer 2008) | `PerformanceBounds.lean` | `prop_grune_lyapunov_bound`, `prop_grune_lyapunov_bound_real` |
| Section 3.1, Lemma 4 | `PerformanceBounds.lean` | `lemma_infinite_vs_reduced_horizon` |
| Section 3.1, Proposition 2 (repaired/disproved) & Remark 5 | `PerformanceBounds.lean`, `Counterexamples.lean` | `prop_value_function_shrinking_sharp`, `prop_value_function_shrinking_etaSharp`, `prop_value_function_shrinking_of_one_le`, `prop_value_function_shrinking_dmb`, `gruneValueBound_of_controllability`, `counterexample_proposition2` |
| Section 3.1, Theorem 1 & asymptotic stability | `PerformanceBounds.lean` | `delta_optValue_succ_le`, `thm_reduced_horizon_suboptimality`, `thm_reduced_horizon_relative_bound`, `thm_asymptotic_stability`, `thm_isDiscreteSetAsympStableOn` |
| Section 3.1, Lemma 5 (Logarithmic bound on `N_B`) | `PerformanceBounds.lean` | `lemma_blocking_horizon_upper_bound` |
| Section 3.1, Theorem 2 (repaired/disproved) | `PerformanceBounds.lean`, `Counterexamples.lean` | `thm_dmb_suboptimality_unconditional`, `thm_dmb_suboptimality_of_value_nonincreasing`, `counterexample_theorem2` |
| Non-vacuity witness & Section 4 2D LTI plant | `Section4Plant.lean` | `nonvacuity_witness_theorems`, `section4A`, `section4B`, `section4Step`, `section4Step_eq_mulVec`, `section4Output`, `section4Q`, `posDef_section4Q`, `section4Cost`, `section4Cost_eq_quadForm`, `section4Cost_coercive`, `section4_origin_equilibrium`, `section4_sInf_blocked_eq_dmbOptValue`, `section4_optValue_le_dmbOptValue` |

## Entry Point

Import `Papers.arxiv_2308_07854` (defined in `Papers/arxiv_2308_07854/`), which re-exports
all five submodules inside `namespace Papers.arxiv_2308_07854`.
