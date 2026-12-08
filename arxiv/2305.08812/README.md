# Slow Down, Move Over: Formal Verification, Refinement, and Compilation of RSS (`arXiv:2305.08812`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Slow Down, Move Over: A Case Study in Formal Verification, Refinement, and Testing of the Responsibility-Sensitive Safety Model for Self-Driving Cars*
- **Author(s)**: Megan Strauss, Stefan Mitsch
- **Copyright**: Copyright © 2023 Megan Strauss, Stefan Mitsch (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.08812 (`arXiv:2305.08812v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This package formalizes the formal verification, optimality, controller refinement, Python
compilation soundness, and ModelPlex runtime monitor results of Megan Strauss and Stefan
Mitsch (`arXiv:2305.08812`) in Lean 4 (`v4.36.0`) under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

Continuous evolutions `{x' = f(x) & Q}` of differential dynamic logic (`dL`) are formalized
using `HasDerivWithinAt` on closed intervals `[0, r]`, and the closed-form quadratic kinematic
trajectories are proved from Mathlib's Mean Value Theorem rather than assumed. Both `dL`
hybrid-program transitions and the restricted Python small-step operational semantics are
packaged as `Cslib.LTS` labeled transition systems.

Several printed equations in `main.tex` contain minor typographical discrepancies relative to
the underlying RSS definitions and prose; for each discrepancy we commit compiling
counterexample theorems against the literal printed formulas alongside sharp repaired theorems
(detailed under **Formalization Notes** below). The empirical simulation plots and case-study
traces in Section 5.2 (Figures 3--4) are illustrative evaluations outside theorem scope.

## Modules

- `Papers/arxiv_2305_08812/`: top-level re-export umbrella.
- `Papers/arxiv_2305_08812/DynamicLogic.lean`: `dL` terms, formulas, hybrid programs with
  `HasDerivWithinAt` ODE semantics, `dLLTS` (`Cslib.LTS`), loop invariant (`LI`) rule, `dRL`
  refinement calculus, safety transfer, and ModelPlex monitor specification soundness.
- `Papers/arxiv_2305_08812/RSSModels.lean`: `RSSVar`, kinematic ODE equivalence
  (`evalHP_kinematicsODE_iff`), Model 1 and Model 2 templates, and literal/repaired RSS
  safe distances, controllers, and evolution domain constraints (Eqs. (1)--(8)).
- `Papers/arxiv_2305_08812/Safety.lean`: Theorems 1 and 2 (`same_longitudinal_safety`,
  `opp_longitudinal_safety`), literal-formula counterexamples, and non-degenerate witnesses.
- `Papers/arxiv_2305_08812/Optimality.lean`: Theorems 3 and 4 (`same_longitudinal_optimality`,
  `same_longitudinal_optimality_unconditional`, `opp_longitudinal_optimality`), literal and
  single-ODE counterexamples, and non-degenerate witnesses.
- `Papers/arxiv_2305_08812/Compilation.lean`: `det-HP` syntax and `dL` embedding, restricted
  Python syntax and small-step operational semantics (`pyLTS` via `Cslib.LTS`), `Py(·)`
  compilation rules (Fig. 2), Lemmas 1--2, Theorem 6, and Fig. 1 safety preservation and
  counterexample transfer.
- `Papers/arxiv_2305_08812/Refinement.lean`: Theorem 5 (`freeDrivingDet_refines_freeDrivingSame`),
  end-to-end `dRL` safety transfer and Python execution witness, Section 5.1 ModelPlex discrete
  controller monitor equivalence (`sameCtrlMonitor_iff_evalHP`), and a full `det-HP` `while`/`ite`
  compilation witness.

## Source Mapping

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2305_08812` | Status |
| :--- | :--- | :--- |
| Section 2.2--2.3 `dL`/`dRL` semantics & `LI` rule (`L225--275, L371`) | `Term`, `Formula`, `HP`, `evalFormula`, `evalHP`, `dLLTS`, `loop_invariant_rule`, `HP.RefinesUnder`, `safety_transfer_under` | Formalized |
| Section 2.4 ModelPlex soundness (`L277--286`) | `modelPlex_safety_transfer`, `modelPlex_monitorSpec_iff` | Formalized |
| Model 1 (`model:safetyProofTemplate`, `L302--331`) | `safetyTemplate`, `safetyTemplateLiteral`, `evalHP_kinematicsODE_iff` | Clarified (`x₂ - x₁`; see notes) |
| Theorem 1 (`thm:rsssame`, `L366--376`) | `same_longitudinal_safety`, `same_longitudinal_safety_literal_false`, `same_longitudinal_safety_literal_eq1_false` | Repaired with counterexamples |
| Theorem 2 (`thm:rssopp`, `L398--405`) | `opp_longitudinal_safety`, `opp_longitudinal_safety_literal_init_vacuous`, `opp_longitudinal_safety_literal_eq5_false` | Repaired with counterexamples |
| Model 2 (`model:minDistSame`, `L418--442`) | `minDistTemplate`, `minDistTemplateHorizonLoop`, `minDist_literal_init_unsatisfiable` | Clarified (see notes) |
| Theorem 3 (Same Longitudinal Optimality, `L444--457`) | `same_longitudinal_optimality`, `same_longitudinal_optimality_unconditional`, `same_longitudinal_optimality_literal_eq1_false`, `same_longitudinal_optimality_literal_eq3_false`, `same_longitudinal_optimality_single_ode_false` | Repaired with counterexamples |
| Theorem 4 (Opposite Longitudinal Optimality, `L459--465`) | `opp_longitudinal_optimality`, `opp_longitudinal_optimality_literal_eq5` | Repaired (`safeDist_o`) & literal |
| Theorem 5 (Refinement, `L494--520`) | `freeDrivingDet_refines_freeDrivingSame`, `freeDrivingDet_loop_refines_same`, `rss_same_refinement_safety_transfer` | Formalized |
| Lemma 1 (`lem:terms`, `L566--581`) | `term_compilation_correct`, `pyEval_compileTerm_iff` | Formalized |
| Lemma 2 (`lem:formulas`, `L583--596`) | `formula_compilation_correct`, `pyBoolEval_compileFormula_iff` | Formalized |
| Theorem 6 (`thm:compilationcorrectness`, `L598--662`) | `detHP_compilation_correct`, `safety_preservation_dL_to_python`, `counterexample_transfer_python_to_dL` | Formalized |
| Section 5.1 ModelPlex discrete monitor (`L674--685`) | `sameCtrlMonitor`, `sameCtrlMonitor_iff_evalHP`, `sameCtrlMonitor_literal_rejects_valid_braking` | Repaired (`a₂⁺ ≥ -a_maxBrake`) |

## Formalization Notes

During formalization of `arXiv:2305.08812` (`main.tex`), we identified the following
statement-level discrepancies between the printed LaTeX formulas and the intended RSS model;
each is documented with a compiling counterexample under standard Lean axioms together with the
corresponding sharp repair.

1. **Model 1 initial separation order (`main.tex:308`)**: Line 1 of Model 1 writes
   `safeDist(v₁, v₂) ≤ x₁ - x₂` alongside `x₁ ≤ x₂`, whereas the controller guards on lines
   `318` and `320` (and Model 2 on line `424`) write `x₂ - x₁`. In the opposite-direction
   case, `safeDist_o^{lit} > 0` makes the literal precondition unsatisfiable
   (`Papers.arxiv_2305_08812.opp_longitudinal_safety_literal_init_vacuous`), while in the
   same-direction case it restricts to `x₁ = x₂` and `safeDist_s = 0` (which still admits a
   collision under literal Eq. (1)). Replacing `x₁ - x₂` by `x₂ - x₁` in `safetyInit` restores
   the intended initial separation condition.

2. **Missing `ρ²` factor in same-direction safe distance Eq. (1) (`main.tex:351`)**: Equation
   (1) prints `v₁ ρ + (1/2) a_maxAccel + ...` without `ρ²` multiplying `(1/2) a_maxAccel`
   (the same omission appears in the proof-cut display on `main.tex:820, 826`). For `ρ > 1`,
   the literal formula underestimates the reaction-horizon distance and violates safety:
   `Papers.arxiv_2305_08812.same_longitudinal_safety_literal_false` refutes literal Theorem 1
   under all literal printed equations (`a_minBrake = 2, a_maxBrake = 3, a_maxAccel = 2, ρ = 2,
   x₁ = x₂ = 0, v₁ = 0, v₂ = 6` reaches `x₁ = 8 > 6 = x₂` in two iterations), and
   `Papers.arxiv_2305_08812.same_longitudinal_safety_literal_eq1_false` shows the same failure
   after fixing Model 1 and Eq. (3). Conversely, for `ρ < 1`, literal Eq. (1) overestimates the
   safe distance and violates optimality (`Papers.arxiv_2305_08812.same_longitudinal_optimality_literal_eq1_false`,
   with `ρ = 1/2`). Restoring `(1/2) a_maxAccel ρ²` in `safeDistSameTerm` validates both
   `same_longitudinal_safety` and `same_longitudinal_optimality`.

3. **Missing minus sign on lead-car braking in Eq. (3) and Section 5.1 monitor
   (`main.tex:361, 683`)**: Equation (3) prints `a₂ ≥ a_maxBrake` (and the discrete monitor on
   line `683` prints `a₂⁺ ≥ a_maxBrake`), whereas the prose on `main.tex:356` and `main.tex:834`
   specifies `a₂ ≥ -a_maxBrake`. Under literal Eq. (3), a moving lead car (`v₂ > 0`) must
   accelerate forward during proper response, refuting same-direction optimality even with the
   repaired safe distance (`Papers.arxiv_2305_08812.same_longitudinal_optimality_literal_eq3_false`),
   and the literal monitor rejects valid lead-car emergency braking
   (`Papers.arxiv_2305_08812.sameCtrlMonitor_literal_rejects_valid_braking`). Restoring
   `a₂ ≥ -a_maxBrake` validates `same_longitudinal_safety`, `same_longitudinal_optimality`, and
   `sameCtrlMonitor_iff_evalHP`.

4. **Missing absolute value in opposite-direction safe distance Eq. (5) (`main.tex:385`)**:
   Equation (5) prints `(v₂ + v_{2,ρ})/2 · ρ` where `v₂ ≤ 0` and `v_{2,ρ} = |v₂| + ρ a_maxAccel`,
   causing `v₂` and `|v₂|` to cancel and omitting `|v₂| ρ`. After fixing Model 1's `x₂ - x₁`,
   `Papers.arxiv_2305_08812.opp_longitudinal_safety_literal_eq5_false` refutes opposite-direction
   safety (`a_minBrake = 1, a_maxBrake = 2, a_maxAccel = 1, ρ = 2, x₁ = 0, x₂ = 21/2, v₁ = 0,
   v₂ = -1` reaches `x₁ = 4 > 5/2 = x₂` in two iterations). Replacing `v₂ + v_{2,ρ}` by
   `|v₂| + v_{2,ρ}` in `safeDistOppTerm` validates `opp_longitudinal_safety` and
   `opp_longitudinal_optimality`.

5. **Model 2 precondition and single-ODE `worst case` boundary (`main.tex:422--431`)**:
   - Line 1 of Model 2 ("`init` per Model 1") cannot retain Model 1's safe-distance inequality
     alongside `ε > 0 ∧ safeDist - ε = x₂ - x₁` (`Papers.arxiv_2305_08812.minDist_literal_init_unsatisfiable`);
     `minDistInit` retains Model 1's parameter bounds and `edc` together with `ε > 0` and
     `safeDist - ε = x₂ - x₁`.
   - Even with repaired Eq. (1) and Eq. (3), Model 2's single-ODE `worst case` block
     (`main.tex:429--431`) holds `a₂` constant across `[0, ρ]`, so when `0 < v₂ < ρ · a_maxBrake`
     car 2 cannot brake at `-a_maxBrake` to a full stop and then remain at `a₂ = 0` while car 1
     finishes accelerating up to `ρ`. `Papers.arxiv_2305_08812.same_longitudinal_optimality_single_ode_false`
     proves that no run of Model 2 reaches `x₁ > x₂` from `a_minBrake = 1, a_maxBrake = 2,
     a_maxAccel = 1, ρ = 2, v₁ = 0, v₂ = 1, ε = 1/2, x₁ = 0, x₂ = 13/4`. We prove both the
     sharp repair for Model 2 under `v₂ = 0 ∨ ρ · a_maxBrake ≤ v₂`
     (`Papers.arxiv_2305_08812.same_longitudinal_optimality`) and full unconditional physical
     minimality for all `v₁ ≥ 0, v₂ ≥ 0` when horizon-bounded switching within `t ≤ ρ` is
     permitted (`Papers.arxiv_2305_08812.same_longitudinal_optimality_unconditional`).

6. **Minor proof-prose typographical notes**: The loop invariant display in the proof of
   Theorem 1 (`main.tex:370, 782`) writes `v₁²/(2 a_maxBrake)` on the right-hand side instead
   of `v₂²/(2 a_maxBrake)` (corrected in `sameLoopInv`, matching `main.tex:811`); the proof
   sketch of Theorem 3 (`main.tex:450`) writes `a₂ = -a_minBrake` where `-a_maxBrake` is meant;
   and Figure 2 (`main.tex:535--561`) omits the sequential composition compilation rule
   `Py(α; β) ▷ Py(α); Py(β)` that is explicitly used in the proof of Theorem 6 (`main.tex:629`).
