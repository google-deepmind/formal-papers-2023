# On Singleton Self-Loop Removal for Termination of LCTRSs with Bit-Vector Arithmetic (`arXiv:2307.14094`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Ayuka Matsumi, Naoki Nishida, Misaki Kojima, and Donghoon Shin, *On Singleton Self-Loop Removal for Termination of LCTRSs with Bit-Vector Arithmetic* (`arXiv:2307.14094v1`). All theorems, counterexamples, and running examples are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s.

## Source & Attribution

- **Title**: *On Singleton Self-Loop Removal for Termination of LCTRSs with Bit-Vector Arithmetic*
- **Author(s)**: Ayuka Matsumi, Naoki Nishida, Misaki Kojima, Donghoon Shin
- **Copyright**: © 2023 Ayuka Matsumi, Naoki Nishida, Misaki Kojima, and Donghoon Shin
- **Source**: https://arxiv.org/abs/2307.14094 (`arXiv:2307.14094v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Upstream Reuse

The formalization builds directly on canonical upstream abstractions in `Cslib` and `Mathlib`:

- Termination, strong normalization, acyclicity, and normal forms use `Cslib.Foundations.Relation.Defs` (`Relation.Terminating`, `Relation.SN`, `Relation.Acyclic`, `Relation.Normal`) and `Cslib.Foundations.Relation.Termination`.
- Dependency graphs and finite bit-vector projection graphs use `Mathlib.Combinatorics.Digraph.Basic` (`Digraph`).
- Fixed-width bit-vector arithmetic uses `Mathlib.Data.BitVec` (`BitVec`, `BitVec.ult`, `BitVec.ule`, `BitVec.slt`, `BitVec.sle`) and `Mathlib.Logic.Relation` (`Relation.ReflTransGen`, `Relation.TransGen`).

All declarations in this paper live under `namespace Papers.arxiv_2307_14094` under `Papers/arxiv_2307_14094/`.

## Module Structure

| Module | Contents |
| :--- | :--- |
| `Papers.arxiv_2307_14094.Theory` | Theory sorts (`bool`, `bv w`), semantic values, extensible `TheorySym`, `TheoryTerm`, valuations, evaluation, variable sets, and substitution lemmas. |
| `Papers.arxiv_2307_14094.Defs` | BV-LCTRS signatures, `Term`, `MarkedTerm`, `Rule`, `LCTRS`, `Step` (user rules, calculation rules, congruence), `MarkedStep`, `DP`, `dpSet`, chains, `DPProcessor`, `depGraph`, `IsCyclicSCC`, and `procDG`. |
| `Papers.arxiv_2307_14094.DPFramework` | Theorem 1 (`terminating_iff_dpSet_chainFree`), Theorem 2 (`procDG_isSound_finite`), and the acyclic graph projection principle (`chainFree_of_acyclic_projection`). |
| `Papers.arxiv_2307_14094.SelfLoopRemoval` | Bit-vector modular coset/cyclic-interval lemmas, `SingletonRule`, constraint preservation, literal and sharply repaired hypotheses for Theorems 3 and 4, `theorem_teiri2_repaired`, `theorem_teiri3_repaired`, and Definition 1 (`procSSR`, `procSSR_isSound`). |
| `Papers.arxiv_2307_14094.Counterexamples` | Compiling counterexamples to the literal statements of Theorems 3 and 4, plus an even-step (`a = 1`) non-vacuity witness for `theorem_teiri2_repaired`. |
| `Papers.arxiv_2307_14094.Examples` | Running BV-LCTRS `R_1` (Example 1), `DP(R_1)` and `DG(DP(R_1))` (Example 2), acyclic graph (Figure 1), Example 3 literal-bound analysis and repair, Example 4, and end-to-end termination `R1_terminating`. |

## Formalized Results

| Paper Reference (`main.tex`) | Lean Declaration (`Papers.arxiv_2307_14094.*`) | Status |
| :--- | :--- | :--- |
| Section 2 (`main.tex:120-254`): BV-LCTRSs & reduction `→_R` | `TheorySym`, `TheoryTerm`, `BVSignature`, `Term`, `Rule`, `LCTRS`, `Step`, `LCTRS.Terminating` | Faithful |
| Example 1 (`main.tex:257-290`) | `R1`, `example1_reduction_sequence` | Faithful |
| Theorem 1 (`main.tex:323-326`) | `terminating_iff_dpSet_chainFree` | Faithful |
| Theorem 2 (`main.tex:355-361`) | `procDG_isSound_finite`, `isCyclicSCC_iff_maximal`, `chainFree_of_proc_empty` | Faithful (finite DP problems) |
| Example 2 (`main.tex:363-404`) | `dp1`, `dp2`, `P1`, `dpSet_R1`, `depGraph_R1_edges`, `procDG_R1` | Faithful |
| Section 4 (`main.tex:435`) & Figure 1 (`main.tex:454-467`) | `terminating_of_finite_acyclic`, `chainFree_of_acyclic_projection`, `fig1Graph`, `fig1Graph_acyclic`, `example_fig1_chainFree` | Faithful |
| Theorem 3 (`main.tex:473-564`) | `theorem_teiri2_repaired` (repaired); `counterexample_teiri2_extra_var`, `counterexample_teiri2_nonconstraint_var` (literal disproofs); `nonvacuity_teiri2_even_step` | Repaired (see Formalization Notes) |
| Example 3 (`main.tex:584-597`) | `example3_literal_uv_fails` (literal `u, v` disproof); `example3_repaired_teiri2` (repaired `u = x`, `v = x + #b0001`) | Repaired (see Formalization Notes) |
| Theorem 4 (`main.tex:664-703`) | `theorem_teiri3_repaired`, `theorem_teiri3_repaired_no_extra_vars` (repaired); `counterexample_teiri3_extra_var`, `counterexample_teiri3_nonconstraint_var`, `counterexample_teiri3_loop_var_in_other_arg` (literal disproofs) | Repaired (see Formalization Notes) |
| Example 4 (`main.tex:710-714`) & termination of `R_1` | `example4_repaired_teiri3`, `R1_terminating` | Faithful |
| Definition 1 & soundness of `Proc_SSR` (`main.tex:717-722`) | `procSSR`, `procSSR_eq_empty_of_teiri2`, `procSSR_eq_empty_of_teiri3`, `procSSR_isSound` | Faithful (on repaired criteria) |

## Formalization Notes

During formalization of `arXiv:2307.14094`, we identified three missing variable-scoping hypotheses in the literal statements of Theorem 3 and Theorem 4, as well as a bound discrepancy in Example 3. Each literal discrepancy is witnessed by a compiling counterexample proved under standard Lean axioms satisfying all standing and local assumptions of the paper, and each theorem is proved in full under the sharp repaired hypotheses.

### 1. Extra Logical Variables `Var(φ) \ {x₁, ..., xₙ}` in Theorems 3 and 4 (`main.tex:430, 513, 557-560, 700`)

The paper explicitly allows extra logical variables `{y₁, ..., yₘ} = Var(φ) \ {x₁, ..., xₙ}` (`main.tex:430`) and allows `u, v ∈ T(Σ_theory, Var(φ))` in Theorem 3 (`main.tex:513`), while writing condition `(6')` of Theorem 4 as unsatisfiability of `∀ x_i. φ` (`main.tex:700`). Because extra variables outside `{x₁, ..., xₙ}` do not appear in the left-hand side `f#(x₁, ..., xₙ)`, a dependency chain may re-instantiate them freely at every step, preventing `u`, `v`, or the forbidden value of `x_i` from remaining invariant across steps.

- **Counterexample (literal Theorems 3 and 4):** On the 1-rule 4-bit BV-LCTRS `f(x₁) → f(x₁ + #b0001) [x₁ ≠ y]` (with `u = y`, `v = y + #b0001`, `a = 0`), all standing assumptions (`srA.toDP ∈ dpSet lctrsA`, `IsSingletonSelfLoop`), `RhsConstraintVarsClosed`, `LiteralTeiri2Hyp`, and `LiteralTeiri3Hyp` hold, yet `γ_k(x₁) = k mod 16`, `γ_k(y) = (k + 1) mod 16` forms an infinite chain:
  - `Papers.arxiv_2307_14094.counterexample_teiri2_extra_var`
  - `Papers.arxiv_2307_14094.counterexample_teiri3_extra_var`
- **Sharp repair:** In `RepairedTeiri2Hyp`, restrict `u` and `v` to left-hand side constraint variables (`u.vars, v.vars ⊆ Var(φ) ∩ {x₁, ..., xₙ}`). In `RepairedTeiri3Hyp`, strengthen `(6')` to unsatisfiability of `∀ x_i. ∃ y₁, ..., yₘ. φ` (which collapses to literal `(6')` whenever `Var(φ) ⊆ {x₁, ..., xₙ}`, formalized in `Papers.arxiv_2307_14094.theorem_teiri3_repaired_no_extra_vars`).

### 2. Non-Constraint Rule Variables in Right-Hand Side Arguments `t_j` (`main.tex:427, 473-564, 664-703`)

Condition `(2)` of constraint preservation (`main.tex:427`) requires `t_j ∈ T(Σ_theory, V)` for each `x_j ∈ Var(φ)`, which allows `t_j` to contain a non-constraint left-hand side variable `x_m ∈ {x₁, ..., xₙ} \ Var(φ)`. Under the LCTRS DP-chain semantics (`main.tex:314`), a respecting substitution `γ` only needs to map `Var(φ) ∪ (Var(r) \ Var(l))` to values `Val`; therefore `γ(x_m)` may be a non-value term with multiple distinct value reducts, invalidating theory-level identities such as `x_m - x_m = 0`.

- **Counterexample (literal Theorems 3 and 4, even with zero extra variables and constant `u, v`):** On the 3-rule 4-bit BV-LCTRS `{ g → #b0000, g → #b0001, f(x₁, x₂) → f((x₁ + #b0001) + (x₂ - x₂), x₂) [x₁ <_U #b0100] }`, `srB.extraConstraintVars = ∅` and all hypotheses of literal Theorem 3 (with constant `u = #b0100`, `v = #b0000`, `a = 0`) and literal Theorem 4 hold, yet `γ_k(x₁) = #b0000`, `γ_k(x₂) = g` forms an infinite chain because `g - g →* #b0000 - #b0001 → #b1111`:
  - `Papers.arxiv_2307_14094.counterexample_teiri2_nonconstraint_var`
  - `Papers.arxiv_2307_14094.counterexample_teiri3_nonconstraint_var`
- **Sharp repair:** Add `SingletonRule.RhsConstraintVarsClosed`: for every `j` with `x_j ∈ Var(φ)`, `Var(t_j) ∩ {x₁, ..., xₙ} ⊆ Var(φ)`, ensuring every variable occurring in `t_j` is mapped to a value in `Val` by any respecting substitution.

### 3. Loop Variable `x_i` Occurring in Other Constraint Arguments `t_j` (`j ≠ i`) in Theorem 4 (`main.tex:664-703`)

Theorem 4 simplifies Theorem 3 for `a = 0` by dropping `(6a)` and replacing `(6b)` with unsatisfiability of `∀ x_i. φ`. However, dropping `(6a)` removes invariance of the other constraint variables: even when `φ` is preserved w.r.t. `{1, ..., n} \ {i}` and there are zero extra variables, an argument `t_j` (`j ≠ i`) that depends on the loop variable `x_i` can shift the forbidden value of `x_i` at every step so that `x_i` never hits it.

- **Counterexample (literal Theorem 4, 1-rule deterministic, confluent, regular BV-LCTRS):** On `f(x₁, x₂) → f(x₁ + #b0001, ((x₂ + x₂) + x₂) - (x₁ + x₁)) [x₁ ≠ x₂]`, we have `extraConstraintVars = ∅`, `RhsConstraintVarsClosed`, `IsSingletonSelfLoop`, and `LiteralTeiri3Hyp` (since `(x₁ ≠ 3x₂ - 2x₁) ↔ (x₁ ≠ x₂)` over `BitVec 4` as `3` is invertible mod `16`), yet starting from `(0, 1)` the difference `d_k = x₂^(k) - x₁^(k)` satisfies `d_{k+1} = 3 d_k - 1 (mod 16)` and remains congruent to `1` or `2 (mod 4)`, never reaching `0`:
  - `Papers.arxiv_2307_14094.counterexample_teiri3_loop_var_in_other_arg`
- **Sharp repair:** In `RepairedTeiri3Hyp`, add the non-dependence condition `x_i ∉ Var(t_j)` for every `j ≠ i` with `x_j ∈ Var(φ)`. Together with constraint preservation w.r.t. `{j | j ≠ i}`, this keeps the satisfiable set `{b | (∃ y⃗. φ)[x_i ↦ b]}` invariant along any chain, closing the proof of `Papers.arxiv_2307_14094.theorem_teiri3_repaired`.

### 4. Choice of Bounds `u, v` in Example 3 (`main.tex:588-595`)

For `P_1 = { u_1#(x, i, z) → u_1#(x, i + #b0001, z + #b0001) [i <_S x] }`, Example 3 proposes `u = x + #b1000` and `v = x + #b1001` (`main.tex:588`) and writes `(x + #b1001) - x =_{bv_4} #b0001` (`main.tex:590`). At `x = #b0000` and `i = #b1000` (signed `-8`), the constraint `i <_S x` holds while `i = u = #b1000 ∈ [u, v)`, so both disjuncts of `(6b)` fail; moreover `(x + #b1001) - x = #b1001 ≠ #b0001`.

- **Disproof of literal Example 3 bounds:** `Papers.arxiv_2307_14094.example3_literal_uv_fails`
- **Repaired Example 3:** Taking `u = x` and `v = x + #b0001` satisfies all conditions of `RepairedTeiri2Hyp` and yields `ChainFree R1 P1` (`Papers.arxiv_2307_14094.example3_repaired_teiri2`).

*(Note on standing conventions: in Theorem 3 `(5)` (`main.tex:506`), writing `c ∈ {0, 1}^{l-a-1}` implicitly requires `a < l`, and in Theorem 2 (`main.tex:355-361`) soundness of `Proc_DG` is formalized for finite DP problems `P.Finite`, which covers all finite LCTRSs including `R_1`.)*
