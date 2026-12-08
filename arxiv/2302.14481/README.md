# Dumont–Thomas Complement Numeration Systems for $\mathbb{Z}$

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Sébastien Labbé and Jana Lepšová, *Dumont--Thomas complement numeration systems for $\mathbb{Z}$*, `arXiv:2302.14481` (Integers 2024 #A112, DOI `10.5281/zenodo.14340125`).

## Source & Attribution

- **Title**: *Dumont-Thomas complement numeration systems for $\mathbb{Z}$*
- **Author(s)**: Sébastien Labbé, Jana Lepšová
- **Copyright**: Copyright © 2023 Sébastien Labbé, Jana Lepšová (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.14481 (`arXiv:2302.14481v4`); DOI: https://doi.org/10.5281/zenodo.14340125; Integers (2024) #A112 (27 pages)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled definitions, constructions, lemmas, propositions, theorems, worked examples, and tables from `main.tex` are formalized under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no external megatheorems or conjecture axioms.

The concluding open problem (Question 9.3, `main.tex:2387-2394`, asking for a closed-form value-map description of $\mathrm{rep}_{\delta}$ for the Fibonacci period-`2` word $\delta$ with seed `a|a`) is explicitly left open in the source paper; the distinctness of $\gamma$ and $\delta$ (`gammaFib_ne_deltaFib`) and the Table 1 values of $\mathrm{rep}_{\delta}(n)$ for `n ∈ [-10..10]` (`rep_deltaFib_table`) are formalized.

## Module Map

### Shared Library Prerequisite

* `PaperLib.Combinatorics.Words.DumontThomas` (`PaperLib/Combinatorics/Words/DumontThomas.lean`) — paper-independent Dumont–Thomas (1989) theory on `WordMorphism`: non-erasing, growing-letter, substitution, primitivity, and uniformity predicates; `maxImageLen`; admissible and `a`-admissible sequences (`IsAdmissibleSeq`, `IsLetterAdmissibleSeq`, `admissibleWord`, `admissibleLengthSum`); strict length domination (`admissibleLengthSum_lt`); uniqueness by expanded length (`eq_of_isLetterAdmissibleSeq_sum_eq`); prefix recursion (`exists_prefix_decomp_pow`); right-infinite substitution action (`expandRight`, `IsRightFixed`); and the Dumont–Thomas representation theorem for $\mathbb{N}$ (`IsSubstitution.existsUnique_dumontThomas`).

### Paper Formalization (`Papers.arxiv_2302_14481`)

* `Papers.arxiv_2302_14481` (`Papers/arxiv_2302_14481/`) — root export module.
* `Papers.arxiv_2302_14481.Defs` (`Papers/arxiv_2302_14481/Defs.lean`) — digit alphabet `Fin η.maxImageLen`, `digitZero`, `digitOne`, automata `letterAutomaton` ($\mathcal{A}_{\eta,a}$) and `twoSidedAutomaton` ($\mathcal{A}_{\eta,b|a}$), left/two-sided actions (`expandLeft`, `expandTwoSided`), periodic points (`IsRightPeriod`, `IsLeftPeriod`, `IsTwoSidedPeriod`, minimal period `twoSidedPeriod`), `IsGrowingSeed`, and `existsUnique_twoSidedPeriod_of_seed` (Sections 2 & 6).
* `Papers.arxiv_2302_14481.AutomatonTail` (`Papers/arxiv_2302_14481/AutomatonTail.lean`) — `admissibleDigits`, Lemmas 3.6, 3.8, and 3.9 (`admissibleSeq_eval_take`, `exists_isLetterAdmissibleSeq_of_mem_accepts`, `existsUnique_admissibleSeq_prefix_iterWord`), `\tail` (`tailSeq`, `tail`), and Lemmas 3.11–3.12 (`letterAutomaton_eval_tail`, `tail_eq_iff`, `tail_lex_iff_lt`) (Section 3.1).
* `Papers.arxiv_2302_14481.PeriodicDT` (`Papers/arxiv_2302_14481/PeriodicDT.lean`) — generalized Dumont–Thomas theorems for right-infinite and left-infinite periodic points (Theorems 4.1–4.2: `existsUnique_dumontThomas_right_period`, `existsUnique_dumontThomas_left_period`).
* `Papers.arxiv_2302_14481.ComplementRep` (`Papers/arxiv_2302_14481/ComplementRep.lean`) — complement representations `repWithPeriod` / `rep` (Definition 4.3), `u`-quotient and `u`-remainder (`uQuotientWithPeriod`, `uRemainderWithPeriod`, `uQuotient`, `uRemainder`, Definition 4.7), Euclidean identification for `d`-uniform substitutions (`uQuotientWithPeriod_of_isUniform`), and recurrence identity (`repWithPeriod_recurrence`, `rep_recurrence`, Lemma 4.9).
* `Papers.arxiv_2302_14481.AutomaticAndZd` (`Papers/arxiv_2302_14481/AutomaticAndZd.lean`) — automaticity of two-sided periodic points (`twoSidedAutomaton_eval_rep`, Theorem 6.1), neutral words (`wMin`, `wMax`, `twoSidedAutomaton_eval_neutral_insert`, Lemma 7.1), padding (`pad`), and multidimensional $\mathbb{Z}^d$ systems (`repZdWithPeriod`, `repZd`, Definition 7.2).
* `Papers.arxiv_2302_14481.TotalOrder` (`Papers/arxiv_2302_14481/TotalOrder.lean`) — complement order `complementLT` ($\prec$, Definition 8.1), strict monotonicity (`rep_strictMono`, Proposition 8.2), image characterization (`mem_range_rep_iff`, Lemma 8.3), and uniqueness characterization (`eq_rep_of_strictMono_range_zero`, Theorem 8.4).
* `Papers.arxiv_2302_14481.ExampleCheckers` (`Papers/arxiv_2302_14481/ExampleCheckers.lean`) — decomposition criteria and decidable checkers (`checkTailNat`, `checkRepNat`) certifying concrete `tail` and `rep` evaluations directly against Theorems 4.1–4.2 and Definition 4.3.
* `Papers.arxiv_2302_14481.PeriodicWitnesses` (`Papers/arxiv_2302_14481/PeriodicWitnesses.lean`) — six concrete substitutions (`thueMorseWordMorphism`, `twoUniformMorphism`, `WordMorphism.fibonacci`, `List.tribMorphism`, `introMorphism`, `nonPrimMorphism` with `not_isPrimitive_nonPrimMorphism`), seven periodic points (`alphaTM`, `betaTwoUnif`, `gammaFib`, `deltaFib` with `gammaFib_ne_deltaFib`, `tauTrib`, `chiIntro`, `xiNonPrim`), and joint non-vacuity witness `nonvacuity_all_sections`.
* `Papers.arxiv_2302_14481.Examples` (`Papers/arxiv_2302_14481/Examples.lean`) — Figure `fig:intro-tree` (`tail_intro_two_table`), Example 3.10 (`tail_trib_{one,two,three}_table`), Example 4.6 and Section 5 Table 1 across all seven systems for `n ∈ [-10..10]` plus closed forms `rep_xiNonPrim_pos` and `rep_xiNonPrim_neg`, and Example 7.4 (`wMin_trib`, `wMax_trib`, `pad_tauTrib_table`, `repZd_tauTrib_neg1_8`).
* `Papers.arxiv_2302_14481.TwosComplement` (`Papers/arxiv_2302_14481/TwosComplement.lean`) — two's complement numeration system (`valTwoC`, `langTwoC`, `repTwoC`, strict monotonicity, uniqueness) and Proposition 9.1 (`rep_eq_repTwoC_of_twoUniform`).
* `Papers.arxiv_2302_14481.FibonacciComplement` (`Papers/arxiv_2302_14481/FibonacciComplement.lean`) — Fibonacci complement numeration system (`fibVal`, `valFc`, `langFc`, `repFc`, uniqueness, strict monotonicity) via Zeckendorf encodings.
* `Papers.arxiv_2302_14481.FibonacciDumontThomas` (`Papers/arxiv_2302_14481/FibonacciDumontThomas.lean`) — Fibonacci automaton language characterization (`accepts_twoSidedAutomaton_fibonacci`), neutral words (`wMin_fibonacci`, `wMax_fibonacci`), and Proposition 9.2 (`rep_gammaFib_eq_repFc`).
