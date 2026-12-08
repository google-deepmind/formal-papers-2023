# DenseQMC: An Efficient Bit-Slice Implementation of the Quine-McCluskey Algorithm (`arXiv:2302.10083`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Aleksei Udovenko, *"DenseQMC: an efficient bit-slice implementation of the Quine-McCluskey algorithm"* (`arXiv:2302.10083`). Every formalizable definition, example, observation, algorithm, lemma, proposition, notation, remark, and theorem in `main.tex` is proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with four minor source-statement discrepancies documented with compiling counterexamples and sharp repairs in [Formalization Notes](#formalization-notes).

## Source & Attribution

- **Title**: *DenseQMC: an efficient bit-slice implementation of the Quine-McCluskey algorithm*
- **Author(s)**: Aleksei Udovenko
- **Copyright**: Copyright © 2023 Aleksei Udovenko (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.10083 (`arXiv:2302.10083v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Upstream Carriers Reused

The formalization builds directly on canonical `Mathlib`, `Cslib`, and `CslibFrontier` carriers:

- `Cslib.BitString`, `Cslib.BooleanFunction` (`Cslib.Foundations.Data.BitString`, `Cslib.Foundations.Data.BooleanFunction`) for Boolean truth tables and inputs.
- `Cslib.Logic.PL.Term` (`Cslib.Logics.PropositionalLogic.Syntax`) via `Minterm.toTerm` and `Minterm.eval_toTerm`.
- `Cslib.Circuits.Circuit`, `Cslib.Circuits.Boolean.signature`, `Cslib.Circuits.Boolean.interpretation` (`Cslib.Computability.Circuits.*`) for Algorithms 2–3, Theorem 1, and Proposition 2.
- `Cslib.WordRAM.{Program, Code, Data, Fits, InputFits, ExecWithin, ExecBounded, ExecutesList, outputList}` (`CslibFrontier.Computability.WordRAM.*`) for the uniform Word-RAM program and exact time/space bounds of Theorem 2.

## Module Overview

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2302_10083/` | Root umbrella re-exporting all submodules. |
| `Papers/arxiv_2302_10083/Defs.lean` | Ternary alphabet `Symbol`, `Minterm`, `Minterm.toTerm`, `IsImplicant`, `IsPrimeImplicant` (Defs 1–3), Observation 1, Examples 1–2, `mergeOp`/`reduceOp` (Def 4), base-3 equivalence `rho` (Notation 1). |
| `Papers/arxiv_2302_10083/ClassicQMC.lean` | Classic QMC (Alg 1), grouping `qmcGroup`, Proposition 1 (`Ω(6^n / n^3)` and sharp `Ω(9^n / n^2)`), Wegener neighbor bound, Section 5 2-bit encoding and first-wildcard uniqueness. |
| `Papers/arxiv_2302_10083/Circuits.lean` | Boolean circuit gate counters, Alg 2 (`qmcBoolCircuit`), Theorem 1 (`theorem1_qmc_boolean_circuit`), Remark 1, Lemma 1 (`lemma1_mergeAll_equiv`, `lemma1_reduceAll_equiv`, and counterexamples). |
| `Papers/arxiv_2302_10083/DimTransforms.lean` | Multidimensional transforms (Alg 3, `qmcDimCircuit`), Proposition 2 (`prop2_equiv_on_support`, `prop2_gate_counts_eq`, and unrestricted counterexample), coordinate-order invariance. |
| `Papers/arxiv_2302_10083/BitSlice.lean` | Two-layer representation (Example 3, Notation 2), bottom-layer masks `bottomMask` (Notation 3, closed form `bottomMask_eq_div_mul`, and literal-bounds counterexample), Alg 4 correctness (`bitsliceDenseQMC_correct`), Section 6 fusion (`bitsliceDenseQMC_fused_correct`). |
| `Papers/arxiv_2302_10083/InputExpansion.lean` | `O(h)`-step binary-to-ternary block expansion (`expandBlock`), block rotation (`rotBlock`), packed `w`-bit truth-table encoding (`encodeTruthTable`), load-phase bridge. |
| `Papers/arxiv_2302_10083/WordRAMSetup.lean` | Fixed 28-register layout, storage frontier `denseQMCStorageBound`, persistent invariant `ParamsHold`, Phase 0 (`setupCode_execBounded`). |
| `Papers/arxiv_2302_10083/WordRAMLoad.lean` | Phase 1 (`loadCode_execBounded`): packed truth-table slice extraction, `expandBlockCode`, and `binToTernCode`. |
| `Papers/arxiv_2302_10083/WordRAMTopPass.lean` | Phases 2 and 4 (`topPassCode_execBounded`): in-place top-layer `Merge` and `Reduce`. |
| `Papers/arxiv_2302_10083/WordRAM.lean` | Phases 3 and 5 (`bottomPassCode_execBounded`), uniform `denseQMCProgram`, Theorem 2 (`theorem2_denseqmc_wordram`, `theorem2_denseqmc_wordram_asymptotic`, `theorem2_word_width_sufficient`), and non-vacuity witness `theorem2_nonvacuity_majority3`. |

## Paper-to-Lean Correspondence

All declarations live in `namespace Papers.arxiv_2302_10083`.

| Paper item (`main.tex`) | Lean declaration(s) |
| :--- | :--- |
| Definition 1 (`main.tex:444-451`) | `Symbol`, `Minterm`, `Minterm.eval`, `Minterm.toTerm`, `Minterm.eval_toTerm`, `Minterm.weight`, `Minterm.degree`, `Minterm.Divides`, `Minterm.ProperDivisor` |
| Example 1 (`main.tex:459-461`) | `example_minterm_x1_not_x3` |
| Definition 2 (`main.tex:463-465`) | `IsImplicant` |
| Definition 3 (`main.tex:467-469`) | `IsPrimeImplicant`, `IsRedundantImplicant` |
| Observation 1 (`main.tex:479-481`) | `Minterm.eval_combineAt`, `IsImplicant.combineAt`, `exists_compatibleAt_of_isImplicant_weight_pos` |
| Example 2 (`main.tex:484-486`) | `example_combine` |
| Algorithm 1 (, `main.tex:492-521`) | `qmcLevel`, `qmcRedundant`, `qmcPrimeLevel`, `qmcOutput`, `mem_qmcOutput_iff` |
| Proposition 1 (`main.tex:536-567`) | `qmcGroup`, `card_qmcGroup_constTrue`, `trinomial_central_theta`, `prop1_inefficient_heuristic`, `prop1_inefficient_heuristic_sharp` |
| Neighbor bound (`main.tex:569-576`) | `card_compatible_left_le` |
| Definition 4 (`main.tex:600-608`) | `mergeOp`, `reduceOp` |
| Theorem 1 (`main.tex:611-619`) | `theorem1_qmc_boolean_circuit` |
| Algorithm 2 (, `main.tex:621-651`) & Remark 1 (`main.tex:653-655`) | `qmcBoolCircuit`, `qmcBoolCircuit_eval_support`, `qmcBoolCircuit_or_count`, `qmcBoolCircuit_not_count`, `qmcBoolCircuit_and_count`, `qmcBoolCircuit_const_count` |
| Lemma 1 (`main.tex:662-689`) | `mergeAllSpec`, `reduceAllSpec`, `lemma1_mergeAll_equiv`, `lemma1_reduceAll_equiv` (see Formalization Notes) |
| Algorithm 3 (, `main.tex:712-743`) | `dimMergeCircuit`, `dimReduceCircuit`, `mergeAllDimCircuit`, `reduceAllDimCircuit`, `qmcDimCircuit`, `qmcDimCircuit_eval_support` |
| Proposition 2 (`main.tex:745-747`) | `prop2_equiv_on_support`, `prop2_gate_counts_eq`, `mergeReduce_any_coord_order` (see Formalization Notes) |
| Notation 1 (`main.tex:766-768`) | `rhoVal`, `ofRhoVal`, `rho` |
| Example 3 (`main.tex:773-775`) | `example_block_sizes` |
| Notation 2 (`main.tex:777-783`) | `concatMinterm`, `splitTop`, `splitBottom`, `boolToTwoLayer`, `twoLayerToBool` |
| Notation 3 (`main.tex:819-824`) | `bottomMask`, `testBit_bottomMask`, `bottomMask_eq_div_mul`, `bottomMask_top` (see Formalization Notes) |
| Theorem 2 (`main.tex:830-832`) | `denseQMCProgram`, `theorem2_denseqmc_wordram`, `theorem2_denseqmc_wordram_asymptotic`, `theorem2_word_width_sufficient`, `theorem2_nonvacuity_majority3` |
| Algorithm 4 (, `main.tex:837-902`) | `wordMerge`, `wordReduce`, `bottomLayerStep`, `topLayerStep`, `topLayerPass`, `bottomLayerPass`, `bitsliceDenseQMC`, `bitsliceDenseQMC_correct`, `testBit_bitsliceDenseQMC` |
| Section 5 SparseQMC properties (`main.tex:907-932`) | `encode2Bit`, `existsUnique_firstWildcard_merge` |
| Section 6 bottom-layer fusion (`main.tex:936`) | `bitsliceDenseQMCFused`, `bitsliceDenseQMC_fused_correct` |

## Formalization Notes

During formalization of `arXiv:2302.10083` (`main.tex`), four minor discrepancies in intermediate statements were identified, verified by compiling counterexamples under standard Lean axioms, and repaired so that all downstream theorems (including Theorems 1 and 2) hold unconditionally:

1. **Lemma 1, formula for `ReduceAll` (`main.tex:670-672`, `arXiv:2302.10083`)**: The printed expression writes a conjunction over single-wildcard neighbors (`M(s) ∧ ¬(⋀_{t ∈ R(s)} M(t))`) rather than a disjunction (`M(s) ∧ ¬(⋁_{t ∈ R(s)} M(t))`). Under conjunction, any non-prime implicant that has at least one non-implicant single-wildcard neighbor is kept (and for `s = *^n` where `R(s) = ∅`, an empty conjunction evaluates to `true`, erroneously clearing `*^n`).
   - Counterexamples: `Papers.arxiv_2302_10083.lemma1_literal_and_counterexample` (`n = 2`, `f(x) = !(x₀ ∧ x₁)`, `s = (0, 1)`) and `Papers.arxiv_2302_10083.lemma1_literal_and_empty_counterexample` (`n = 2`, `f = constTrue 2`, `s = (*, *)`).
   - Sharp repair: `Papers.arxiv_2302_10083.reduceAllSpec` and `Papers.arxiv_2302_10083.lemma1_reduceAll_equiv`.

2. **Lemma 1(2), settling iteration index (`main.tex:681-684`, `arXiv:2302.10083`)**: The text states that in Algorithm 2 the value at a weight-`w` minterm `s` settles after iteration `w`. Because iteration `w` updates weight-`w` entries via `Reduce` using weight-`w+1` entries computed during iteration `w` (and `w` ranges over `0, …, n-1`), weight-`w` entries actually settle after the `w`-th `Reduce` pass (i.e., after `min (w + 1) n` iterations of the `0`-indexed loop, not after `w` iterations).
   - Counterexample: `Papers.arxiv_2302_10083.lemma1_iter_w_index_counterexample` (`n = 2`, `w = 1`, `f = constTrue 2`, `u = (0, *)`).
   - Sharp repair: `Papers.arxiv_2302_10083.qmcBoolPrefixCircuit_eval_support` and `Papers.arxiv_2302_10083.lemma1_reduceAll_equiv`.

3. **Proposition 2, input domain of circuit equivalence (`main.tex:745-747`, `arXiv:2302.10083`)**: The printed proposition states that Algorithms 2 and 3 describe the same circuit up to gate reordering, without restricting inputs to `supportIndicator f` (zero on all positive-weight minterms). On arbitrary inputs `I : Fin (3^n) → Bool` with nonzero positive-weight entries, interleaving `Merge` and `Reduce` by weight (Algorithm 2) can differ from running all `Merge` passes before all `Reduce` passes (Algorithm 3).
   - Counterexample: `Papers.arxiv_2302_10083.prop2_unrestricted_counterexample` (`n = 2`, input indicator equal to `1` on `(0, *), (1, 0), (1, 1)`, evaluated at `(*, *)`).
   - Sharp repair: `Papers.arxiv_2302_10083.prop2_equiv_on_support` (exact functional equivalence on every `supportIndicator f`) and `Papers.arxiv_2302_10083.prop2_gate_counts_eq` (exact equality of OR, NOT, AND, and constant gate counts for all `n`).

4. **Notation 3, summation upper bounds for `μ_i` (`main.tex:821`, `arXiv:2302.10083`)**: The printed double sum `∑_{b=0}^{3^h - i} ∑_{c=0}^{3^{i-1}} 2^{b·3^i + c}` omits the `-1` in the inner upper bound and writes `3^h - i` instead of `3^{h-i} - 1` in the outer upper bound, which overflows the `3^h`-bit block width and sets bits outside the intended mask.
   - Counterexample: `Papers.arxiv_2302_10083.notation3_literal_bounds_counterexample` (`h = 2`, `i = 1`, where `2^(3^2) ≤ bottomMaskLiteral 2 1` and `(bottomMaskLiteral 2 1).testBit 1 = true`).
   - Sharp repair: `Papers.arxiv_2302_10083.bottomMask` (`b < 3^{h-i}`, `c < 3^{i-1}`), verified to satisfy both the intended bit pattern (`Papers.arxiv_2302_10083.testBit_bottomMask`) and the closed-form Word-RAM formula `μ_i = ((2^{3^h} - 1) / (2^{3^i} - 1)) · (2^{3^{i-1}} - 1)` (`Papers.arxiv_2302_10083.bottomMask_eq_div_mul`, `Papers.arxiv_2302_10083.bottomMask_top`).
