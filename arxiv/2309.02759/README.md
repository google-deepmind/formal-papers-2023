# Formalization of `arXiv:2309.02759`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Benedek Nagy, *"State-deterministic Finite Automata with Translucent Letters and Finite Automata with Nondeterministically Translucent Letters"* (`arXiv:2309.02759`, EPTCS 386, DOI: `10.4204/EPTCS.386.14`).

## Source & Attribution

- **Title**: *State-deterministic Finite Automata with Translucent Letters and Finite Automata with Nondeterministically Translucent Letters*
- **Author(s)**: Benedek Nagy
- **Copyright**: Copyright © 2023 Benedek Nagy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.02759 (`arXiv:2309.02759v1`); DOI: https://doi.org/10.4204/EPTCS.386.14
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview and Upstream Reuse

All automaton models, language classes, separation witnesses, closure properties, and hierarchy theorems from `main.tex` are formalized under `namespace Papers.arxiv_2309_02759`, reusing canonical carriers from Mathlib and Cslib / CslibFrontier:

- **Mathlib**: `Language`, `DFA`, `NFA`, `Language.IsRegular`, `ContextFreeGrammar`, `Language.IsContextFree`, `DyckWord`, `DyckStep`.
- **Cslib / CslibFrontier**: `Cslib.Automata.DPDA`, `Cslib.Automata.Acceptor`, `Cslib.Language.IsDeterministicContextFree`.

Because the figure graphic `RATtraceAUTOMATON` referenced at `main.tex:564` is not included in the arXiv LaTeX bundle, Figure 1 (`main.tex:559-566`) is formalized via the explicit 14-state DFAwntl `Papers.arxiv_2309_02759.fig1Automaton` accepting the exact language specified in the caption, together with a complete proof that no DFAwtl accepts it.

## Module Layout

- `Papers/arxiv_2309_02759/` — Root entry module re-exporting all submodules.
- `Papers/arxiv_2309_02759/Defs.lean` — `FAwntl`, structural predicates (`IsNFAwtl`, `IsDFAwtl`, `IsSFAwtl`, `IsDFAwntl`), configuration steps, accepted languages, `DFA` embedding, inclusions, `LetterEquiv`, `IsSemilinear`, `IsLinearContextFree`, `IsDetLinear`, and `IsTwoDetLin`.
- `Papers/arxiv_2309_02759/RegularSublanguage.lean` — Letter-equivalent regular and NFAwtl/DFAwtl sublanguages, semi-linearity, and union closure for NFAwntl and NFAwtl.
- `Papers/arxiv_2309_02759/ContextFreeTools.lean` — Intersection of context-free and regular languages (`isContextFree_inf_regular`) and Bar-Hillel pumping lemma (`cfg_pumping_lemma`).
- `Papers/arxiv_2309_02759/DPDAToCFG.lean` — `2detLIN ⊆ LinCFL` (`isLinearContextFree_of_isTwoDetLin`) and `DCFL ⊆ CFL` (`isContextFree_of_isDeterministicContextFree`).
- `Papers/arxiv_2309_02759/BenchmarkLanguages.lean` — Finite alphabets `Bit`, `Letter2`, `Letter3`, `Letter4` and full classification of `{a^n b^n | n ≥ 0}` and `{a^n d^n c^n b^n | n ≥ 0}`.
- `Papers/arxiv_2309_02759/StateDeterministicExamples.lean` — Section 3: Example 2 (Dyck language bridged to `DyckWord`), Example 3 (non-context-free 4-state SFAwtl), and Proposition 1.
- `Papers/arxiv_2309_02759/StateDeterministicClosure.lean` — Section 3: small SFAwtl examples, Example 4 counterexample (`a^* + b^*`) and sharp repair (`a^+ + b^+`), and Propositions 2–5.
- `Papers/arxiv_2309_02759/Example5Separation.lean` — Section 4: Example 5 (`ex-DFAwntl`), Proposition 7 (`NFAwtl ⊊ NFAwntl`, `DFAwtl ⊊ DFAwntl`), Theorem 1, and Proposition 9.
- `Papers/arxiv_2309_02759/Examples1And6.lean` — Example 1 (`exa:nmkj`) and Example 6 (`exa6`), including the 19-state DFAwntl for `L^{ab} ∪ L^{ac} ∪ L^{ad}` and unified non-DFAwtl proofs.
- `Papers/arxiv_2309_02759/Figure1.lean` — Figure 1 (`figure:Hier`): explicit 14-state DFAwntl and non-DFAwtl separation for `{w ∈ {a, b}^* | |w|_a = |w|_b ∨ 2|w|_a = |w|_b}`.

## Source-to-Lean Correspondence

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2309_02759.*`) |
| --- | --- |
| Models NFAwtl / DFAwtl / SFAwtl / DFAwntl / NFAwntl (`L177-272`, `L383-425`) | `FAwntl`, `FAwntl.IsNFAwtl`, `FAwntl.IsDFAwtl`, `FAwntl.IsSFAwtl`, `FAwntl.IsDFAwntl`, `FAwntl.Step`, `FAwntl.language` |
| Regular languages ⊆ DFAwtl (`L223`) | `isDFAwtlLanguage_of_isRegular` |
| Example 1 (`exa:nmkj`, `L228-248`) | `ex1Automaton`, `ex1Automaton_language`, `langAB_isDFAwtlLanguage`, `langAC_isDFAwtlLanguage`, `langAB_add_langAC_isNFAwtlLanguage`, `langAB_add_langAC_not_isDFAwtlLanguage` |
| Example 2 (`L277-287`, Dyck language) | `dyckLang`, `mem_dyckLang_iff_exists_dyckWord`, `dyckAutomaton`, `dyckAutomaton_language`, `dyckLang_isSFAwtlLanguage` |
| Example 3 (`L289-303`) | `ex3Automaton`, `adcbStarLang`, `ex3Automaton_language_inf_adcbStar`, `ex3Automaton_language_not_isContextFree` |
| Proposition 1 (`L307-309`) | `sfawtl_not_closed_under_inter_regular` |
| Small SFAwtl examples (`L314-316`) | `aStarLang_isSFAwtlLanguage`, `bStarLang_isSFAwtlLanguage`, `aOrAAALang_isSFAwtlLanguage`, `abOrBALang_isSFAwtlLanguage` |
| Example 4 (`L321-323`) | Counterexample: `star_union_star_isSFAwtlLanguage`; sharp repair: `plus_union_plus_isRegular`, `plus_union_plus_not_isSFAwtlLanguage` (see below) |
| Proposition 2 (`L327-329`) | `sfawtl_not_closed_under_union` |
| Proposition 3 (`L333-336`) | `proposition_sfawtl_hierarchy` |
| Proposition 4 (`L343-357`) | `dyckLang_compl_not_isSFAwtlLanguage`, `sfawtl_not_closed_under_compl` |
| Proposition 5 (`L360-377`) | `abOrAAABLang_not_isSFAwtlLanguage`, `sfawtl_not_closed_under_concat` |
| Example 5 (`ex-DFAwntl`, `L430-460`) | `ex5Automaton`, `ex5Automaton_language_counts`, `ex5Automaton_language_le_length`, `ex5Automaton_language_eq_length_iff`, `ex5Automaton_language_not_isNFAwtlLanguage` |
| Proposition 6 (`L469-471`) | `proposition_inclusions` |
| Proposition 7 (`L475-478`) | `proposition_strict_hierarchy` |
| Lemma 1 (`L487-500`) | `exists_nfawtl_sublanguage_letterEquiv`, `exists_dfawtl_sublanguage_letterEquiv` |
| Lemma 2 (`L503-505`) | `exists_regular_sublanguage_letterEquiv` |
| Corollary 1 (`L508-510`) | `isSemilinear_of_isNFAwntlLanguage` |
| Benchmark `{a^n b^n}` (`L514-515`) | `anbnLang_isDetLinear`, `anbnLang_isTwoDetLin`, `anbnLang_isLinearContextFree`, `anbnLang_isDeterministicContextFree`, `anbnLang_isContextFree`, `anbnLang_not_isNFAwntlLanguage` |
| Theorem 1 (`L517-520`) | `theorem_hierarchy_and_incomparability` |
| Example 6 (`exa6`, `L530-555`) | `ex6Automaton`, `ex6Automaton_language`, `langAB_add_langAC_add_langAD_isDFAwntlLanguage`, `langAB_add_langAC_add_langAD_not_isDFAwtlLanguage` |
| Figure 1 (`figure:Hier`, `L559-566`) | `fig1Lang`, `fig1Automaton`, `fig1Automaton_language`, `fig1Lang_isDFAwntlLanguage`, `fig1Lang_not_isDFAwtlLanguage` |
| Proposition 8 (`L570-589`) | `FAwntl.union`, `isNFAwntlLanguage_add`, `isNFAwtlLanguage_add` |
| Proposition 9 (`L599-601`) | `proposition_not_closed_under_inter` (proved for NFAwntl, DFAwntl, and DFAwtl) |

## Formalization Notes

- **Example 4 (`main.tex:321-323`, `arXiv:2309.02759`)**: The paper claims that the regular language $a^* + b^*$ over $\{a, b\}$ is not accepted by any SFAwtl. Under the paper's definition of SFAwtl, however, $a^* + b^*$ is accepted by a 2-state SFAwtl (`Papers.arxiv_2309_02759.starUnionStarAutomaton`): set $Q = \{q_0, q_1\}$, $I = \{q_0\}$, $F = \{q_0, q_1\}$, $\tau(q_0) = \{a\}$, $\delta(q_0, b) = \{q_1\}$, $\tau(q_1) = \emptyset$, and $\delta(q_1, b) = \{q_1\}$ (with all other transitions empty). Every word in $a^*$ halts immediately and accepts in $q_0 \in F$, while any word containing $b$ skips leading $a$'s, erases the first $b$, transitions to $q_1$, and is then accepted if and only if no $a$'s remain (i.e., the original word lies in $b^+$). This counterexample is formalized in `Papers.arxiv_2309_02759.star_union_star_isSFAwtlLanguage`.
  - **Sharp repair**: Replacing $a^* + b^*$ by $a^+ + b^+$ avoids empty-word acceptance at the initial state and recovers the exact intended separation: $a^+ + b^+$ is regular (`Papers.arxiv_2309_02759.plus_union_plus_isRegular`), is the union of the two SFAwtl languages $a^+$ and $b^+$ (`Papers.arxiv_2309_02759.aPlusLang_isSFAwtlLanguage`, `Papers.arxiv_2309_02759.bPlusLang_isSFAwtlLanguage`), and is not accepted by any SFAwtl (`Papers.arxiv_2309_02759.plus_union_plus_not_isSFAwtlLanguage`). Both downstream results — Proposition 2 (`Papers.arxiv_2309_02759.sfawtl_not_closed_under_union`) and Proposition 3 (`Papers.arxiv_2309_02759.proposition_sfawtl_hierarchy`) — therefore hold as stated.
