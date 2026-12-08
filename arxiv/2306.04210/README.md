# Universal First-Order Quantification over Automata

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Universal First-Order Quantification over Automata*
- **Author(s)**: Bernard Boigelot, Pascal Fontaine, Baptiste Vergain
- **Copyright**: Copyright © 2023 Bernard Boigelot, Pascal Fontaine, Baptiste Vergain (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.04210 (`arXiv:2306.04210v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This package formalizes Bernard Boigelot, Pascal Fontaine, and Baptiste Vergain, *Universal First-Order Quantification over Automata* (`arXiv:2306.04210`), in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), building directly on `Mathlib` and `Cslib` (`Cslib.Automata.εNA`, `Cslib.Automata.εNA.FinAcc`, `Cslib.Automata.NA.Buchi`, `Cslib.ωSequence`, `Cslib.ωLanguage`, and `Cslib.ωLanguage.IsRegular`).

The formalization covers all definitions, constructions, worked illustrations, correctness proofs, and the exponential state-space lower bound:

- **Section 2–3**: Büchi automata with `ε`-transitions (`εBuchi`), ultimately periodic words, McNaughton's characterization of `ω`-regular languages (`eq_of_ultimatelyPeriodic_iff`), first-order/second-order logic over `(ℕ, R₁, R₂, …)`, unary interpretation encodings, model-language identities, and `ω`-regularity preservation.
- **Section 4.1–4.5**: The subset automaton `subsetAutomaton` (`A'`), Steps 1–6 (`cycleAutomaton`, `pairProjAutomaton`, `automatonU`, `automatonU'`, `widgetOfFinAcc`, `attachWidgets`), the paper's literal construction `universalAutomaton` (`A''`), a repaired finite-state construction `repairedUniversalAutomaton`, and the full Section 4.5 illustration on Figures 1(a) and 1(b).
- **Section 4.6**: A formal counterexample refuting literal Theorem 1 (`main.tex:917-928`) and literal language equality (`main.tex:797-798`) for `universalAutomaton`, paired with full proofs of Repaired Theorem 1, Repaired Theorem 2, Literal Theorem 2 (`main.tex:1002-1013`), and exact language equality `L(A''_repaired) = L_{∀ x_i φ}` (see `## Formalization Notes` below).
- **Section 4.7**: Theorem 3 (`main.tex:1130-1135`) constructing linear-size (`2n + 2`-state) automata `shiftAutomaton n` for `φ_n` in `(ℕ, succ)` and proving that every finite-state Büchi `ε`-automaton recognizing `L_{∀ x₁ φ_n}` has at least `2^n` states.

## Main Results

| Source section / claim (`main.tex`) | Lean declaration(s) (`Papers.arxiv_2306_04210.*`) | Notes |
| :--- | :--- | :--- |
| §2.2 Büchi `ε`-automata & `ω`-regularity (`main.tex:210-262`) | `εBuchi`, `εBuchi.language_isRegular`, `eq_of_ultimatelyPeriodic_iff` | Built on `Cslib.Automata.εNA` & `Cslib.ωLanguage.IsRegular` |
| §3.1–3.3 Encodings & model-language identities (`main.tex:263-486`) | `encodeInterp`, `validEncodingLang`, `modelLang_and`, `modelLang_or`, `modelLang_not`, `modelLang_existsFO`, `modelLang_forallFO_compl`, `modelLang_isRegular` | Includes `(ℕ, <)` and `(ℕ, succ)` regularity |
| §4.1 Infinite intersection formulation (`main.tex:490-505`) | `modelSliceLang`, `modelLang_forallFO_eq_iInf` | Exact slice characterization |
| §4.2 Subset automaton `A'` (`main.tex:561-605`) | `subsetAutomaton`, `subsetAutomaton_mTr_lift`, `subsetAutomaton_eps_mTr` | Full `ε`-transition simulation proved |
| §4.4 Steps 1–6 & widgets (`main.tex:742-798`) | `cycleAutomaton`, `pairProjAutomaton`, `automatonU`, `automatonU'`, `widgetOfFinAcc`, `attachWidgets`, `universalAutomaton`, `repairedUniversalAutomaton` | Both literal `A''` and repaired `A''_repaired` |
| §4.5 Illustration & Figures 1–4 (`main.tex:323-379, 800-899`) | `fig1aAutomaton_language_eq`, `fig1bAutomaton_language_eq`, `illustration_step1`–`illustration_step4`, `fig1b_repairedUniversalAutomaton_language_eq`, `fig1b_universalAutomaton_language_eq`, `main_theorems_nonvacuous_witness` | Exact language computations + joint non-vacuity witness |
| §4.6 Literal Theorem 1 & `L(A'') = L_{∀ x_i φ}` (`main.tex:797-798, 917-928`) | `counterexampleAutomaton_language_eq`, `not_theorem_one_literal`, `not_universalAutomaton_language_eq_literal` | Disproved for literal `universalAutomaton`; see `## Formalization Notes` |
| §4.6 Repaired Theorem 1 & Language Equality (`main.tex:797-798, 917-928`) | `theorem_one_repaired`, `theorem_one_repaired_ultimatelyPeriodic`, `repairedUniversalAutomaton_language_eq` | Holds for all accepted words on `repairedUniversalAutomaton` |
| §4.6 Theorem 2 (`main.tex:1002-1013`) | `theorem_two_repaired`, `theorem_two_literal` | Proved under standing `AtMostOneOnTape A i` |
| §4.7 Theorem 3 (`main.tex:1130-1135`) | `shiftFormula`, `shiftAutomaton`, `card_shiftState`, `shiftAutomaton_language_eq`, `card_states_ge_two_pow_of_shiftFormula`, `theorem_three_complexity_lower_bound` | `2n + 2` states vs. `2^n` lower bound |

## Formalization Notes

1. **Order of union and `ω`-power in Section 4.4 / Theorem 1 (`main.tex:762-798, 917-928, 992-994`, `arXiv:2306.04210`)**:
   In Section 4.4 Steps 3–6, the paper defines
   $U_q = \bigcup_{r \in Q} (\Pi_{\neq i}(L(\mathcal{A}, q, r)) \cap L(\mathcal{A}_r))$ and
   $U'_{q'} = L(\mathcal{A}', q', q') \cap \bigcap_{q \in q'} U_q$, attaching a single widget
   accepting $(U'_{q'})^\omega$ to each state $q'$ with $q' \cap F \neq \emptyset$. In the proof
   of Theorem 1 (`main.tex:992-994`), the paper deduces from $u_3 \in (U_{q_i})^*$ that
   $\mathcal{A}$ accepts from $q_i$ a word $v$ projecting to $(u_3)^\omega$. However, because the
   union over target cycle states $r \in Q$ sits inside the Kleene/$\omega$-power, $U_q$ is not
   closed under concatenation: a widget run in $(U'_{q'})^\omega$ can alternate between words
   witnessing incompatible accepting cycle states $r_0 \neq r_1$.

   - **Counterexample (`Papers.arxiv_2306_04210.Counterexample`)**: Consider the formula
     $\varphi(x_1, X_1) \equiv (\exists y, \forall z, y < z \to \neg X_1(z)) \vee (\exists y, \forall z, y < z \to X_1(z))$
     ("`X₁` is eventually constant") in $(\mathbb{N}, <)$ (`eventuallyConstFormula`), recognized by
     the 5-state `ε`-free Büchi automaton `counterexampleAutomaton` satisfying every standing
     hypothesis (`counterexampleAutomaton_language_eq`, `counterexampleAutomaton_eps_free`,
     `counterexampleAutomaton_reachable`, `counterexampleAutomaton_coaccessible`,
     `counterexampleAutomaton_fo_acyclic`). For $q' = \{q_0, q_1, q_2\}$ (which contains the
     accepting state $q_1$), both $0$ and $111$ belong to $U'_{q'}$ (using cycle states
     $q_1, r_0$ for $0$ and $r_1$ for $111$), so the ultimately periodic word
     `counterexampleWord` $= 01(0111)^\omega$ is accepted by `universalAutomaton`
     (`counterexampleWord_mem_universalAutomaton`), even though $01(0111)^\omega$ contains
     infinitely many $0$s and $1$s and admits no accepting run of `counterexampleAutomaton` on any
     lift (`counterexampleWord_not_hasRunAt`). This formally refutes literal Theorem 1
     (`Papers.arxiv_2306_04210.not_theorem_one_literal`) and literal language equality
     (`Papers.arxiv_2306_04210.not_universalAutomaton_language_eq_literal`).
   - **Sharp repair (`Papers.arxiv_2306_04210.repairedUniversalAutomaton`)**: Moving the finite
     choice of target cycle states $f : Q \to Q$ outside the widget's $\omega$-power — attaching
     one widget per pair $(q', f)$ with $q' \cap F \neq \emptyset$ for the language
     $W_{q', f} = L(\mathcal{A}', q', q') \cap \bigcap_{q \in q'} (\Pi_{\neq i}(L(\mathcal{A}, q, f(q))) \cap L(\mathcal{A}_{f(q)}))$
     — preserves the direct complementation-free finite-state construction and restores full
     soundness (`theorem_one_repaired`, valid for all accepted words), completeness
     (`theorem_two_repaired`), and exact language equality
     (`repairedUniversalAutomaton_language_eq`). On Figure 1(b) (Section 4.5), only $q_2$ has a
     nonempty cycle language, so `universalAutomaton` and `repairedUniversalAutomaton` coincide
     there (`fig1b_universalAutomaton_language_eq`).

## Module Layout

- `Papers/arxiv_2306_04210/`: top-level public re-export of all modules.
- `Papers/arxiv_2306_04210/Automata.lean`: `εBuchi`, ultimately periodic words, `ReadsWord`,
  `ω`-regularity of finite-state `εBuchi`, McNaughton's theorem (`eq_of_ultimatelyPeriodic_iff`),
  and Step 5 widgets (`widgetOfFinAcc`).
- `Papers/arxiv_2306_04210/Logic.lean`: `RelStructure`, `Formula`, `Interp`, `TapeSymbol`,
  `encodeInterp`, `validEncodingLang`, `modelLang`, Section 3.3 / 4.1 identities, and
  `modelLang_isRegular`.
- `Papers/arxiv_2306_04210/Construction.lean`: finite `ε`-automaton combinators, `attachWidgets`,
  `subsetAutomaton` (`A'`), Steps 1–4 (`cycleAutomaton`, `pairProjAutomaton`, `automatonU`,
  `automatonU'`), literal `universalAutomaton`, and `repairedUniversalAutomaton`.
- `Papers/arxiv_2306_04210/Correctness.lean`: `theorem_one_repaired`,
  `theorem_one_repaired_ultimatelyPeriodic`, `theorem_two_repaired`, `theorem_two_literal`, and
  `repairedUniversalAutomaton_language_eq`.
- `Papers/arxiv_2306_04210/Counterexample.lean`: `eventuallyConstFormula`,
  `counterexampleAutomaton`, `counterexampleWord`, `not_theorem_one_literal`, and
  `not_universalAutomaton_language_eq_literal`.
- `Papers/arxiv_2306_04210/Examples.lean`: Figures 1(a) and 1(b), Section 4.5 illustration
  (Steps 1–4), and `main_theorems_nonvacuous_witness`.
- `Papers/arxiv_2306_04210/Complexity.lean`: `shiftFormula`, `shiftAutomaton`, `card_shiftState`,
  `card_states_ge_two_pow_of_shiftFormula`, and `theorem_three_complexity_lower_bound`.
