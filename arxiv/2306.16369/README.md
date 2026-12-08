# Complete Equational Theories for the Sum-Over-Paths with Unbalanced Amplitudes

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Matthew Amy's paper *Complete Equational Theories for the Sum-Over-Paths with Unbalanced Amplitudes* (`arXiv:2306.16369`, DOI `10.4204/EPTCS.384.8`).

## Source & Attribution

- **Title**: *Complete Equational Theories for the Sum-Over-Paths with Unbalanced Amplitudes*
- **Author(s)**: Matthew Amy
- **Copyright**: Copyright © 2023 Matthew Amy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.16369 (`arXiv:2306.16369v2`); DOI: https://doi.org/10.4204/EPTCS.384.8
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

The paper introduces a concrete symbolic representation for *unbalanced* sum-over-paths over an arbitrary commutative ring `R` and over a field `F`, and proves completeness of two equational theories:

1. **`≡_ℛ` (`REquiv`)** for unbalanced sum-over-paths with ring-valued amplitude expressions (`RExpr R`, supporting both multiplication and addition), reduced to unique normal forms via an `ℛ`-expression normalization procedure (Proposition 3.10) and variable elimination (Theorem 3.11).
2. **`≡_ℱ` (`FEquiv`)** for purely multiplicative sum-over-paths (`MultSOP F n` with amplitude expressions `FExpr F` without ring addition), reduced to unique normal forms via `ℱ`-expression normalization (Proposition 4.2) and ortho/average elimination (Theorem 4.3).

All definitions, intermediate lemmas, main results, worked examples, sharp counterexamples, and non-degenerate intended-domain witnesses are proved without `sorry` under standard Lean axioms.

## Module Structure

All declarations live under `namespace Papers.arxiv_2306_16369` under `Papers/arxiv_2306_16369/`.

| Module | Contents |
| --- | --- |
| `Papers/arxiv_2306_16369/BoolExpr.lean` | Boolean expression syntax, symbolic ring lifting (`main.tex:181-185`), bitwise equality `bitEq` (`main.tex:341-343`), and soundness & completeness of `BoolEquiv` (`fig:beqs`, `main.tex:414-442`). |
| `Papers/arxiv_2306_16369/RExpr.lean` | `ℛ`-expressions, normal forms (`def:nf`, `main.tex:490-495`), repaired `RExprEquiv` (`fig:reqs`), Proposition 3.10 (`rexpr_normalization`, Appendix A), completeness, and counterexamples to the literal `main.tex:462` and `main.tex:466` rules. |
| `Papers/arxiv_2306_16369/UnbalancedSOP.lean` | Unbalanced sum-over-paths (Definition 3.2, `main.tex:327-335`), universality (Proposition 3.3), unique normal forms (Proposition 3.8), and `REquiv` (`fig:seqs`) soundness. |
| `Papers/arxiv_2306_16369/UnbalancedComplete.lean` | Normalization `REquiv.to_normalForm`, Theorem 3.11 (`unbalanced_complete`) under `IsUnit (2 : R)`, and sharp incompleteness results whenever `¬ IsUnit (2 : R)` (including `ℤ` and `ZMod 2`). |
| `Papers/arxiv_2306_16369/FExpr.lean` | Multiplicative `ℱ`-expressions, normal forms, repaired `FExprEquiv` (`fig:feqs`), Proposition 4.2 (`fexpr_normalization`), completeness, and counterexample to the unguarded `a^{-2}` rule (`main.tex:557`). |
| `Papers/arxiv_2306_16369/MultiplicativeSOP.lean` | Multiplicative sum-over-paths (Definition 4.1, `main.tex:529-536`), universality, unique normal forms, equivalence with unbalanced sums (`main.tex:538`), and `FEquiv` (`fig:rewrite2`) soundness. |
| `Papers/arxiv_2306_16369/MultiplicativeComplete.lean` | Inductive ortho/average elimination (`main.tex:600-606`), Theorem 4.3 (`multiplicative_complete`) under `(2 : F) ≠ 0`, and sharp characteristic-2 counterexamples (`literal_ruleA_unsound_char_two`, `multiplicative_incomplete_zmod2`). |
| `Papers/arxiv_2306_16369/BalancedSOP.lean` | Balanced sum-over-paths over `ℂ` (Definition 2.1, `main.tex:167-173`), soundness of Clifford (`fig:cliffrewrite`) and Toffoli+Hadamard (`fig:threwrite`) rules, worked examples (`X`/`T`/`TX`, `Λ(H)`, ZX Hadamard, ZH `H`-box), and non-degenerate witnesses. |

## Paper-to-Lean Mapping

| Paper Reference (`arXiv:2306.16369`) | Lean Declaration (`Papers.arxiv_2306_16369.*`) |
| --- | --- |
| Def. 2.1 (`main.tex:167-173`) | `BalancedSOP`, `BalancedSOP.eval`, `BalancedSOP.toLinearMap` |
| Boolean lifting (`main.tex:181-185`) | `BoolExpr.lift`, `BoolExpr.lift_eq_eval`, `liftRExpr`, `eval_liftRExpr_eq_lift` |
| Example `ex:cliffordt2` (`main.tex:191-202`) | `xGateSOP`, `tGateSOP`, `txGateSOP`, `txGate_comp_eq` |
| Example `Λ(H)` balanced (`main.tex:206-218`) | `controlledHadamardMat`, `balancedControlledHadamard`, `balancedControlledHadamard_toLinearMap` |
| Example ZX Hadamard (`main.tex:231`) | `zxHadamard`, `zxHadamard_eval` |
| Fig. 1 (`fig:cliffrewrite`, `main.tex:247-255`) | `BalancedSOP.ruleE_sound`, `BalancedSOP.ruleH_sound`, `BalancedSOP.ruleOmega_sound` |
| Variable change (`main.tex:262`) | `BalancedSOP.variable_change_sound` |
| Fig. 2 (`fig:threwrite`, `main.tex:293-301`) | `BalancedSOP.ruleHgen_sound`, `BalancedSOP.ruleHrel_sound`, `BalancedSOP.ruleZ_sound` |
| Def. 3.2 (`eq:unbalanced`, `main.tex:327-335`) | `BoolExpr`, `RExpr`, `UnbalancedSOP` |
| Prop. 3.3 (`main.tex:350-352`) | `unbalanced_universality` |
| Example `Λ(H)` unbalanced (`main.tex:354-359`) | `unbalancedControlledHadamard`, `unbalancedControlledHadamard_toLinearMap`, `balancedControlledHadamard_eq_unbalanced` |
| Example ZH `H`-box (`main.tex:380`) | `zhHBox`, `zhHBox_entry` |
| Def. 3.6 (`main.tex:386-391`) & `Λ(H)` NF (`main.tex:393-399`) | `UnbalancedSOP.normalForm`, `UnbalancedSOP.IsNormalForm`, `normalFormControlledHadamard`, `normalFormControlledHadamard_entries` |
| Prop. 3.8 (`prop:unique`, `main.tex:402-404`) | `unique_normal_form`, `normalFormWith_coeff_unique` |
| Fig. 3a–3c (`fig:beqs`, `fig:reqs`, `fig:seqs`, `main.tex:414-488`) | `BoolEquiv`, `BoolEquiv.complete`, `RExprEquiv`, `RExprEquiv.sound`, `REquiv`, `REquiv.sound` |
| Def. 3.9 (`def:nf`, `main.tex:490-495`) | `RExpr.normalForm`, `RExpr.IsNormalForm` |
| Prop. 3.10 (`prop:rexp`, `main.tex:497-499`, App. A `main.tex:653-706`) | `RExprEquiv.rexpr_normalization`, `RExprEquiv.complete` |
| Thm. 3.11 (`thm:complete`, `main.tex:504-516`) | `REquiv.to_normalForm`, `unbalanced_complete`, `unbalanced_complete_iff_isUnit_two` |
| Def. 4.1 (`main.tex:529-536`) & equivalence (`main.tex:538`) | `FExpr`, `MultSOP`, `mult_universality`, `mult_unique_normal_form`, `unbalanced_equiv_multiplicative` |
| Fig. 4 (`fig:feqs`, `main.tex:546-561`) | `FExprEquiv`, `FExprEquiv.sound`, `FExprEquiv.pow_xor_split`, `FExprEquiv.const_pow_xor_of_ne_zero` |
| Fig. 5 (`fig:rewrite2`, `main.tex:566-578`) | `FEquiv`, `FEquiv.sound`, `FEquiv.sound_denote` |
| Prop. 4.2 (`prop:fexp`, `main.tex:580-585`) | `FExprEquiv.fexpr_normalization`, `FExprEquiv.complete` |
| Thm. 4.3 (`thm:complete2`, `main.tex:609-618`) | `FEquiv.to_normalForm`, `multiplicative_complete`, `multiplicative_complete_iff_two_ne_zero` |

## Formalization Notes

During formalization of `main.tex` (`arXiv:2306.16369`), five minor precision adjustments were identified and resolved with sharp repairs and compiling counterexample theorems under standard Lean axioms:

1. **XOR-power rule in `fig:reqs` (`main.tex:462`, `arXiv:2306.16369`)**: The printed rule states `r^{f₁ ⊕ f₂} ≡ r^{f₁} + r^{f₂} - (2r)^{f₁·f₂}`. Evaluating at `f₁ = f₂ = 1` gives `r^0 = 1` on the left-hand side and `r + r - 2r = 0` on the right-hand side (`Papers.arxiv_2306_16369.literal_xor_pow_rule_unsound`), which would collapse `RExprEquiv` over any nontrivial ring. Replacing `(2r)^{f₁·f₂}` with `(2r - 1)^{f₁·f₂}` (`RExprEquiv.pow_xor`) is sound over every commutative ring and preserves Proposition 3.10.
2. **Sum-of-powers rule in `fig:reqs` (`main.tex:466`, `arXiv:2306.16369`)**: The printed rule states `r₁^f + r₂^f ≡ (r₁ + r₂)^f + 0^{¬f}`. Evaluating at `f = 0` gives `1 + 1 = 2` on the left-hand side and `1 + 0 = 1` on the right-hand side (`Papers.arxiv_2306_16369.literal_add_pow_rule_unsound`; in Appendix A at `main.tex:681`, an opposite sign in the rewrite cancelled this discrepancy). Replacing `+ 0^{¬f}` with `+ 0^f` (`RExprEquiv.add_pow`) yields `1 + 1 = 2` at `f = 0` and `r₁ + r₂ + 0 = r₁ + r₂` at `f = 1`, restoring soundness over every commutative ring and proving Proposition 3.10 unconditionally.
3. **Invertibility of `2` in Theorem 3.11 (`thm:complete`, `main.tex:504-516`, and channel-state cap `main.tex:384`, `arXiv:2306.16369`)**: Theorem 3.11 is stated for an arbitrary commutative ring `R`, and the normalization step at `main.tex:511` applies Rule `(H)` in reverse without the factor `2⁻¹` (similarly, the cap at `main.tex:384` uses `1/2`). Whenever `2` is not a unit in `R` (for instance `R = ℤ` or `R = ZMod 2`), `REquiv` preserves a quotient invariant in `R ⧸ Ideal.span {2}` that separates `1 |0⋯0⟩` from its canonical normal form for every `n ≥ 1`, so `REquiv` is incomplete (`Papers.arxiv_2306_16369.unbalanced_incomplete_of_not_isUnit_two`, `unbalanced_incomplete_int`, `unbalanced_incomplete_zmod2`). Adding `IsUnit (2 : R)` makes Theorem 3.11 both sound and sharp: for every `n ≥ 1`, completeness of `REquiv` over `R` is equivalent to `IsUnit (2 : R)` (`Papers.arxiv_2306_16369.unbalanced_complete`, `unbalanced_complete_iff_isUnit_two`).
4. **Unguarded inverse in `fig:feqs` (`main.tex:557`, `arXiv:2306.16369`)**: The printed rule states `a^{f₁ ⊕ f₂} ≡ a^{f₁} a^{f₂} (a^{-2})^{f₁·f₂}` without excluding `a = 0`. At `a = 0` and `f₁ = f₂ = 1`, the left-hand side evaluates to `0^0 = 1` whereas `0 · 0 · c = 0` for every scalar `c` (`Papers.arxiv_2306_16369.literal_fexpr_xor_pow_rule_unsound`). Omitting this unguarded rule leaves `FExprEquiv` sound over every commutative ring; both the split rule `a^{f₁ ⊕ f₂} ≡ a^{f₁·¬f₂} a^{¬f₁·f₂}` (`FExprEquiv.pow_xor_split`, valid for all `a` including `0`) and the nonzero-scalar rule (`FExprEquiv.const_pow_xor_of_ne_zero`, for `α ≠ 0`) are derivable from the remaining rules, and Proposition 4.2 (`FExprEquiv.fexpr_normalization`) holds unconditionally over any commutative ring.
5. **Characteristic `≠ 2` in Rule `(A)` (`main.tex:571`) and Theorem 4.3 (`thm:complete2`, `main.tex:609-618`, `arXiv:2306.16369`)**: Theorem 4.3 is stated for an arbitrary field `F`, but Rule `(A)` introduces `((α + β)/2)^f` and multiplies by `2`. Over any field of characteristic `2`, the unguarded literal Rule `(A)` is unsound for every choice of replacement scalar (`Papers.arxiv_2306_16369.literal_ruleA_unsound_char_two`), and with Rule `(A)` guarded by `(2 : F) ≠ 0`, `FEquiv` is incomplete for every `n ≥ 1` (`Papers.arxiv_2306_16369.multiplicative_incomplete_of_two_eq_zero`, `multiplicative_incomplete_zmod2`). Adding `(2 : F) ≠ 0` gives an exact characterization for `n ≥ 1`: completeness of `FEquiv` over `F` is equivalent to `(2 : F) ≠ 0` (`Papers.arxiv_2306_16369.multiplicative_complete`, `multiplicative_complete_iff_two_ne_zero`).
