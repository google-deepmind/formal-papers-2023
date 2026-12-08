# Extending Isabelle/HOL's Code Generator with Support for the Go Programming Language (`arXiv:2310.02704`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Extending Isabelle/HOL's Code Generator with support for the Go programming language*
- **Author(s)**: Terru Stübinger, Lars Hupel
- **Copyright**: Copyright © 2023 Terru Stübinger, Lars Hupel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.02704 (`arXiv:2310.02704`); DOI: https://doi.org/10.1007/978-3-031-71177-0_1
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a complete, `sorry`-free Lean 4 formalization of the technical content of Stübinger and Hupel (`arXiv:2310.02704`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Every declaration lives in `namespace Papers.arxiv_2310_02704` and is re-exported by [`Papers/arxiv_2310_02704/`](Papers/arxiv_2310_02704/).

The formalization models both the source intermediate language **Thingol** (big-step call-by-value evaluation and non-deterministic higher-order rewrite system semantics) and the target **functional fragment of Go** (Appendix A together with the statements, closures, equality checks, conjunction, destructuring, and `panic` used in §§3–4), implements the full translation scheme (§4.1–4.5), proves its structural and semantic soundness theorems, validates the Figure 1 and Appendix B red-black tree examples, and provides compiling counterexamples for the subtle presentation discrepancies noted below.

## Module Structure

| Module | Summary |
| :--- | :--- |
| [`Papers/arxiv_2310_02704/`](Papers/arxiv_2310_02704/) | Top-level umbrella re-exporting all eight submodules |
| [`Thingol.lean`](Papers/arxiv_2310_02704/Thingol.lean) | Thingol AST, fresh name generation, pattern matching, substitution, big-step CBV semantics, and structural fuel evaluator |
| [`ThingolHRS.lean`](Papers/arxiv_2310_02704/ThingolHRS.lean) | Evaluation determinism, fuel soundness, non-deterministic HRS relation via `Cslib.LTS`, congruences, and data normal forms |
| [`GoSyntax.lean`](Papers/arxiv_2310_02704/GoSyntax.lean) | Functional Go AST, static typing (`GoExprHasType`, `GoMultiCallWellTyped`), big-step semantics, determinism, `AlwaysReturns`, and §3.4 `if`/`else` equivalence |
| [`Translation.lean`](Papers/arxiv_2310_02704/Translation.lean) | Full §4.1–4.5 translation scheme: types, datatypes, destructors, dictionaries, Go interface incompatibility, unoptimized & nullary-optimized pattern compilation, expressions, statements, functions, and instances |
| [`Equivalences.lean`](Papers/arxiv_2310_02704/Equivalences.lean) | `WellFormedProg`, §4.1 statement/expression round-trips, §4.2 destructor round-trip & faux sum type panic theorems, value relation `ValRel`, and §4.3 nullary equality-guard equivalence |
| [`PatternSoundness.lean`](Papers/arxiv_2310_02704/PatternSoundness.lean) | Type translation injectivity and full soundness (match, non-match, branch dispatch, exhaustion panic) for arbitrary nested patterns |
| [`Soundness.lean`](Papers/arxiv_2310_02704/Soundness.lean) | Nullary constant thunking (§4.4), eta-expansion/currying (§4.1), type-substitution commutation, full dictionary soundness (§4.5), and §2 HRS-vs-Go non-totality (`hrs_not_total_under_go`) |
| [`Examples.lean`](Papers/arxiv_2310_02704/Examples.lean) | End-to-end verification of Figure 1 (`fig1Prog`) and Appendix B (`rbtProg`), plus compiling standard-Lean-axiom witnesses for all Formalization Notes |

## Main Results

| Source section (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2310_02704` |
| :--- | :--- |
| §2 Thingol syntax, CBV & HRS semantics (`main.tex:116-175`) | `ThingolTy`, `ThingolPat`, `DictExpr`, `ThingolTerm`, `ThingolProg`, `ThingolEval`, `DictEval`, `HrsStep`, `hrsLTS`, `HrsMulti`, `hrsMulti_iff_reflTransGen`, `thingolEval_deterministic`, `wellArityDataVal_hrs_normal`, `wellArityDataVal_hrsMulti_eq` |
| §2 Partial correctness / non-totality under strict Go (`main.tex:166-175`) | `cbnWitnessProg`, `cbnWitnessTerm`, `cbnWitnessProg_wellFormed`, `cbnWitnessTerm_hrs_reduces_zero`, `hrs_not_total_under_go` |
| §3 & Appendix A Functional Go syntax, typing & semantics (`main.tex:176-343, 891-928`) | `GoTy`, `GoDecl`, `GoExpr`, `GoStmt`, `GoExprHasType`, `GoMultiCallWellTyped`, `GoExprEval`, `GoStmtEval`, `goExprEval_deterministic`, `goStmtEval_deterministic` |
| §3.4 `if`/`else` equivalence under returning branches (`main.tex:327-334`) | `GoStmt.AlwaysReturns`, `alwaysReturns_no_fallthrough`, `ifSeq_equiv_ifElse_of_noFallthrough`, `ifSeq_equiv_ifElse_of_alwaysReturns` |
| §4.1 Types, expression/statement embedding, currying & eta-expansion (`main.tex:356-428`) | `translateType`, `translateType_subst`, `translateType_injective`, `translateExpr`, `translateStmt`, `stmt_equiv_return_expr`, `expr_equiv_iife_stmt`, `mkGoCurriedCalls_step`, `mkGoEtaWrap_eval_cons` |
| §4.2 Datatypes, faux sum types & destructors (`main.tex:429-500`) | `translateCtor`, `translateDatatype`, `translateDatatype_single_no_iface`, `translateDatatype_multi_has_iface`, `translateCtor_nullary_no_dest`, `translateCtor_nonnullary_has_dest`, `destructor_roundtrip`, `faux_sum_type_nil_panics`, `faux_sum_type_foreign_panics` |
| §4.3 Pattern compilation, nesting depth & nullary optimization (`main.tex:501-621`) | `translatePat`, `translatePats`, `ifDepth_translatePat_eq`, `ifDepth_translatePats_eq`, `translatePatOpt`, `translatePatsOpt`, `ifDepth_translatePatOpt_le`, `ifDepth_translatePatsOpt_le`, `nullary_pat_opt_equiv`, `translatePat_sound_match`, `translatePat_sound_nomatch`, `translateBranches_sound_match`, `translateBranches_exhausted_panics` |
| §4.4 Top-level functions & nullary constants (`main.tex:622-677`) | `translateFunDecl`, `translateConst_nullary_sound` |
| §4.5 Go interface incompatibility & dictionary construction (`main.tex:678-748`) | `GoInterfaceClassCompatible`, `classFooExample`, `classBarExample`, `goInterface_rejects_foo`, `goInterface_rejects_bar`, `translateClassDecl`, `translateInstanceDecl`, `translateDictExpr`, `translateDict_super_sound`, `translateClassOp_fieldSel_sound`, `translateDict_sound`, `translateDictList_sound` |
| Figure 1 & §4.2–4.5 worked examples (`main.tex:132-160, 456-460, 594-615, 658-661, 729-746`) | `fig1Prog`, `fig1Prog_wellFormed`, `fig1Prog_instancesSaturated`, `fig1_twoConst_eval_agree`, `fig1_hd2_equiv_hd2'_samples`, `fig1_sum_and_dict_sound`, `fig1_pair_semigroup_sound` |
| Appendix B Red-black tree `baliL` example (`main.tex:930-1265`) | `rbtProg`, `rbtProg_wellFormed`, `rbt_prod_no_interface`, `rbt_nullary_opt_depth_reduction`, `rbt_baliL_three_clauses` |

## Upstream Reuse

- `Cslib.Foundations.Semantics.LTS.Basic` and `Cslib.Foundations.Semantics.LTS.Relation`: the Thingol higher-order rewrite system `HrsStep` is packaged as a labeled transition system `hrsLTS : Cslib.LTS ThingolTerm Unit`, and its reflexive-transitive closure `HrsMulti` is linked to `Cslib.LTS.MTr` via `hrsMulti_iff_reflTransGen`.
- Standard `Mathlib` list, natural-number, and relation infrastructure (`Relation.ReflTransGen`, `List.Nodup`, `List.lookup`).

## Formalization Notes

During formalization of `main.tex` (`arXiv:2310.02704`), five minor presentation discrepancies between the paper's schematic equations/prose and its concrete Go code listings were encountered and reconciled. Each behavioral point is accompanied by a compiling theorem proved strictly under standard Lean axioms in [`Examples.lean`](Papers/arxiv_2310_02704/Examples.lean):

1. **Destructor call argument in pattern-translation equations (`main.tex:553, 564` vs. `main.tex:600, 1061`)**:
   The displayed pattern-compilation equations write `A₁, ..., Aₖ := f_dest(t)` using the interface-typed scrutinee `t` rather than the downcasted struct variable `q` bound by `q, m := t.(f[τ̄ᵢ])`. In Go, `f_dest` expects the concrete struct type `f[τ̄ᵢ]`, and the paper's actual generated Go listings (`Hd2` at `main.tex:600` and `BaliL` at `main.tex:1061`) emit `Cons_dest(q)` and `Node_dest(q)`. Our translator emits `f_dest(q)`, and `Papers.arxiv_2310_02704.destructor_scrutinee_illtyped` formally witnesses that calling `Cons_dest[Nat](t)` on `t : List[Nat]` is ill-typed (`¬ GoMultiCallWellTyped`) whereas calling `Cons_dest[Nat](q)` on `q : Cons[Nat]` is well-typed.

2. **`AlwaysReturns` side condition for the §3.4 `if`/`else` equivalence (`main.tex:327-334` vs. `main.tex:598-615`)**:
   Section 3.4 states that `if (e) { s₁ }; s₂` is semantically equivalent to `if (e) { s₁ } else { s₂ }` because all statements end in `return`. We prove this equivalence whenever `s₁` cannot fall through (`Papers.arxiv_2310_02704.ifSeq_equiv_ifElse_of_noFallthrough` and `Papers.arxiv_2310_02704.ifSeq_equiv_ifElse_of_alwaysReturns`). In nested pattern compilation (`Hd2`, `main.tex:598-613`), however, the body of an outer `if (m)` can fall through when an inner pattern test fails, so rewriting the sequential clauses into `if ... else ...` changes evaluation: `Papers.arxiv_2310_02704.nested_if_else_counterexample` proves that on `x0 = [1, 2]`, the sequential form returns `Some 2` whereas the `if`/`else` rewrite falls through and misses the third clause.

3. **Placement of `panic("Match failed")` in nested patterns (`main.tex:535, 567` vs. `main.tex:598-615`)**:
   Equation `main.tex:535` appends `panic("Match failed")` to every `stmt(case ...)`, while `main.tex:567` writes the inner sub-pattern translation as nested `stmt(case Aᵢ of sᵢ -> ...)`. Substituting `main.tex:535` literally into `main.tex:567` would place an inner `panic` inside the second clause of `Hd2` and abort on `[1, 2]` before reaching the third clause; the actual Go listings (`Hd2` at `main.tex:598-615` and `BaliL` at `main.tex:1057-1261`) emit `panic` only once at the end of the outermost `case`. Our `translatePat` emits `panic` only at the outermost `translateStmt (.case_ ...)` level, and `Papers.arxiv_2310_02704.nested_inner_panic_counterexample` proves that an inner `panic` prematurely aborts `Hd2([1, 2])`.

4. **Extra argument in the third `hd2'` equation (`main.tex:661`)**:
   Line 661 prints `hd2' (Cons x (Cons y xs) ys) = Some y`, supplying three arguments to the binary constructor `Cons`. Dropping the extraneous `ys` gives the well-typed clause `hd2' (Cons x (Cons y xs)) = Some y`, which is semantically equivalent to `hd2` as verified on concrete lists in `Papers.arxiv_2310_02704.fig1_hd2_equiv_hd2'_samples`.

5. **Appendix A grammar vs. §§3–4 Go features (`main.tex:895-928` vs. `main.tex:278-343, 501-752`)**:
   The condensed BNF in Appendix A omits several Go constructs explicitly described and used in §§3–4 (function types `func(...) ...`, `bool`, `any`, closure calls, equality `==`, boolean conjunction `&&`, multi-return destructuring `x₁, ..., xₖ := f_dest(q)`, lexical clause blocks `{ s₁ }; s₂`, and `panic`). [`GoSyntax.lean`](Papers/arxiv_2310_02704/GoSyntax.lean) faithfully models the full union of Appendix A and §§3–4.
