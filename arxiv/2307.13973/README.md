# Generalizing Weighted Path Orders (`arXiv:2307.13973`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Teppei Saito and Nao Hirokawa, *Generalizing Weighted Path Orders* (`arXiv:2307.13973`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Generalizing Weighted Path Orders*
- **Author(s)**: Teppei Saito, Nao Hirokawa
- **Copyright**: Copyright © 2023 Teppei Saito and Nao Hirokawa
- **Source**: https://arxiv.org/abs/2307.13973 (`arXiv:2307.13973v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Overview

This formalization proves every mathematical definition, lemma, proposition, theorem, corollary, worked example, and counterexample in `main.tex` under standard Lean axioms. Empirical benchmark measurements on 1511 TRSs from TPDB 11.3 (`Table 1`, `main.tex:620-684`, produced by running an external prototype with Z3) and the informal discussion in Section 5 (`Future Work`) are non-theorem experimental/discussion content and are outside the formal scope.

First-order signatures, terms, algebras, substitutions, and term evaluation reuse Mathlib's `FirstOrder.Language`, `FirstOrder.Language.Term`, `FirstOrder.Language.Structure`, `FirstOrder.Language.LHom`, `FirstOrder.Language.Term.subst`, and `FirstOrder.Language.Term.realize`, along with substitution laws from `TauCeti.ModelTheory.Term.Substitution`. Termination is expressed via Cslib's `Relation.Terminating` (`Cslib.Foundations.Relation.Termination`), and lexicographic tuple comparison connects directly to Mathlib's `List.Lex`.

## Module Structure

- `Papers/arxiv_2307_13973/Defs.lean`: Core definitions — `FuncSym`, `NonVarTerm` (with root marking `markRoot` into `L.sum L`), rewrite preorders/orders, reduction and simplification orders, `RewriteStep`, `IsTerminatingTRS`, `IsSimplyTerminating`, `LexExt`/`LexFin`, `OrderedAlgebra`, `Precedence`, `WPO`, `OrderPair`, `SPO`, `IsReductionTriple`, `MSPO`, `wpoOrderPair`, `gwpoOrderPair`, and `GWPO`.
- `Papers/arxiv_2307_13973/SPO.lean`: TRS termination characterization (`terminating_iff_exists_reductionOrder`), bounded-length lexicographic termination (`terminating_lexExt_bounded`), `SPO` transitivity, stability, and termination, and Theorem `thm:mspo` (`mspo_isReductionOrder`).
- `Papers/arxiv_2307_13973/WPO.lean`: Simulation of WPOs by SPOs/MSPOs — stability and well-foundedness of `(⊐∼, ⊐)` (`wpoOrderPair_isStable_and_wf`), reduction-triple soundness (`wpo_isReductionTriple`), coincidence `>_{wpo} = >_{spo} = >_{mspo}` on simple algebras (`wpo_eq_spo_eq_mspo`), WPO soundness (`wpo_isReductionOrder`), and the simplification-order property (`wpo_isSimplificationOrder`).
- `Papers/arxiv_2307_13973/GWPO.lean`: Generalized weighted path orders via marked signatures — reduction-triple soundness (`gwpo_isReductionTriple`), reduction-order soundness (`gwpo_isReductionOrder`), coincidence with `WPO` when `A` is simple and `f_A = f♯_A` (`gwpo_eq_wpo`), and linear / max-plus interpretation classes over `ℕ` (including `linearWPO_not_orient_duplicating`).
- `Papers/arxiv_2307_13973/Examples.lean`: All five worked examples (`ex:wpo`, Example 10, `ex:spo`, `ex:div`, `ex:bits`), direct non-simple-termination proofs for `ex:div` and `ex:bits`, and Footnote 1 (`exInt_gwpo_not_terminating`).
- `Papers/arxiv_2307_13973/`: Root re-export module.

## Paper-to-Lean Correspondence

| Paper Item (`main.tex`) | Lean Declaration (`Papers.arxiv_2307_13973.*`) |
| :--- | :--- |
| Definition `def:wpo` (`main.tex:229-254`) | `WPO`, `WPOGe` |
| Theorem `thm:wpo` (`main.tex:256-260`) | `wpo_isReductionOrder` |
| TRS termination characterization (`main.tex:262-264`) | `terminating_iff_exists_reductionOrder` |
| Example `ex:wpo` (`main.tex:266-295`) | `exWpo_rule1_wpo`, `exWpo_rule2_wpo`, `exWpo_terminating` |
| Simplification-order property of WPO (`main.tex:297-301`) | `wpo_isSimplificationOrder` |
| Definition `def:spo` (`main.tex:325-344`) | `SPO`, `SPOGe` |
| Reduction triple definition (`main.tex:351-364`) | `IsReductionTriple`, `HasHarmony` |
| MSPO definition (`main.tex:366-371`) | `MSPO` |
| Theorem `thm:mspo` (`main.tex:373-376`) | `mspo_isReductionOrder` |
| Lemma on `(⊐∼, ⊐)` (`main.tex:386-390`) | `wpoOrderPair_isStable_and_wf` |
| Lemma `lem:quasi-reduction-triple` (`main.tex:392-396`) | `wpo_isReductionTriple` |
| Strict-part counterexample (`main.tex:402-413`) | `exDouble_not_strict_part` |
| Theorem `thm:WPO-MSPO` (`main.tex:419-424`) | `wpo_eq_spo_eq_mspo`, `wpo_iff_spo`, `spo_iff_mspo` |
| Example `ex:spo` (`main.tex:426-452`) | `exSpo_rule1_spo`, `exSpo_orients_trs` |
| Proposition on GWPO triple (`main.tex:479-482`) | `gwpo_isReductionTriple` |
| Definition `def:gwpo` (`main.tex:484-489`) | `GWPO`, `gwpoOrderPair`, `gwpoWeak` |
| Corollary `cor:gwpo` (`main.tex:491-495`) | `gwpo_isReductionOrder` |
| Corollary on GWPO–WPO coincidence (`main.tex:497-501`) | `gwpo_eq_wpo` |
| Example `ex:div` (`main.tex:508-541`) | `exDiv_orients_all_rules`, `exDiv_terminating`, `exDiv_not_simplyTerminating` |
| Example `ex:bits` (`main.tex:543-579`) | `exBits_orients_all_rules`, `exBits_terminating`, `exBits_not_simplyTerminating` |
| Linear & max/plus classes (`main.tex:591-618, 635-639`) | `LinearInterp`, `MaxPlusInterp`, `linearWPO_not_orient_duplicating` |
| Footnote 1 over `ℤ` (`main.tex:595-600`) | `exInt_gwpo_chain`, `exInt_gwpo_not_terminating` |

## Formalization Notes

- **Standing universal-algebra assumptions**: Following standard term-rewriting conventions and `main.tex:192`, ordered algebras carry a nonempty domain (`[Nonempty M]`) and signatures in well-foundedness results are finite (`[Finite (FuncSym L)]`). For `SPO` and `MSPO`, `SPO.terminating_of_boundedArity` and `mspo_isReductionOrder_of_boundedArity` also isolate the exact uniform arity-bound condition needed for variable-length lexicographic well-foundedness.
- **Terminology in `lem:quasi-reduction-triple`**: In `main.tex:394`, the lemma states that `(≥_A, ⊐∼, ⊐)` forms a "quasi-reduction triple", referring to the notion defined as "reduction triple" on `main.tex:352` and cited as "reduction triples" on `main.tex:459`. Both are formalized uniformly by `IsReductionTriple`.
