# Final Sentential Forms (`arXiv:2309.08719`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete, `sorry`-free Lean 4 formalization of Tomáš Kožár, Zbyněk Křivka,
and Alexander Meduna, *"Final Sentential Forms"* (`arXiv:2309.08719`, DOI `10.4204/EPTCS.388.6`),
verified strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Final Sentential Forms*
- **Author(s)**: Tomáš Kožár, Zbyněk Křivka, Alexander Meduna
- **Copyright**: Copyright © 2023 Tomáš Kožár, Zbyněk Křivka, Alexander Meduna (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.08719 (`arXiv:2309.08719v1`); DOI: https://doi.org/10.4204/EPTCS.388.6
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Structure

All declarations live inside `namespace Papers.arxiv_2309_08719` and are re-exported from
`Papers/arxiv_2309_08719/`:

| Module | Contents |
| :--- | :--- |
| `Defs.lean` | Weak identities (`weakId`, `weakIdT`, `weakIdNonW`), propagating/linear/minimal-linear/palindromial grammars, final sentential forms $\phi(G, F)$ and finalized languages $L(G, F)$, families $\mathbf{PAL}, \mathbf{LIN}, \mathbf{RE}, \mathbf{CF_{REG}}, \mathbf{CF_{PAL}}$, Section 2 hierarchy results, and queue / left-extended queue grammars. |
| `RegularFinalization.lean` | Bar-Hillel triple construction, Lemma 1 (`lm:context-free`), and Theorem 2 (`theorem:regular`, $\mathbf{CF_{REG}} = \mathbf{CF}$). |
| `QueueNormalForm.lean` | Phase-separated strong normal form (`StrongQueueGrammar`), Claim 2 (`claim:2`), and Lemma 2 (`Lemma:2`). |
| `PalindromeSimulation.lean` | Fixed-length `11`-free binary block encoding, Claims 1 & 3 (`claim:1`, `claim:3`), and Lemma 3 (`lemma:3`) for $\{w\#w^R \mid w \in \{0, 1\}^*\}$. |
| `EvenPalindromeSimulation.lean` | Markerless simulation for $\{ww^R \mid w \in \{0, 1\}^*\}$ (Corollary 11) and compiling counterexamples for the construction details documented in `## Formalization Notes`. |
| `QueueFromTM0.lean` | Cyclic-tape simulation of an arbitrary finite-state `TM0.Machine` by a left-extended queue grammar (`queueOfTM0`, completeness). |
| `QueueFromRE.lean` | Soundness invariant for `queueOfTM0`, unary-delimited binary word encoding, and Lemma 1 (`lemma:1`, $\mathbf{RE} \subseteq \mathcal{L}(\text{LEQG})$) compiling `REPred` through `ToPartrec` → `PartrecToTM2` → `TM2to1` → `TM1to0` → `TM0.restrict`. |
| `MainTheorems.lean` | Converse RE proof via finite-alphabet derivation-trace verification, Theorem 9 (`theorem:RE`), Corollary 10 (`corollary:re`, $\mathbf{RE} = \mathbf{CF_{PAL}}$), and Corollary 11. |
| `Examples.lean` | Example 1 (`main.tex:96-119`, consonant–vowel schemes with English-alphabet witnesses) and unconditional non-degenerate joint non-vacuity witnesses for all headline theorems. |
| `BinaryComparisonExample.lean` | Example 2 (`main.tex:155-181`, equal-length binary integer comparison $\{u\#v \mid i(u) > i(v),\, |u| = |v|\}$ with `1010#1001` / `1001#1010` witnesses). |

## Source-to-Lean Correspondence

| Paper item (`main.tex`) | Lean declaration (`Papers.arxiv_2309_08719.*`) |
| :--- | :--- |
| Example 1 (`main.tex:96-119`) | `ex1Lang`, `ex1Grammar`, `ex1W`, `ex1F`, `isPalindromial_ex1F`, `isPropagating_ex1Grammar`, `finalizedLanguage_ex1Grammar_eq`, `english_the_110_mem`, `english_the_100_notMem`, `english_the_1100_notMem` |
| §2 Observations: $\mathbf{REG} \cap \mathbf{PAL} = \emptyset$ and $\mathbf{REG} \cup \mathbf{PAL} \subsetneq \mathbf{LIN}$ (`main.tex:146`) | `disjoint_isRegular_isPalindromial`, `isRegular_union_isPalindromial_ssubset_isLinear` |
| Example 2 (`main.tex:155-181`) | `binVal`, `ex2Lang`, `ex2Grammar`, `ex2W`, `ex2F`, `isPalindromial_ex2F`, `isPropagating_ex2Grammar`, `finalizedLanguage_ex2Grammar_eq`, `isCFPal_ex2Lang`, `ex2_1010_1001_mem`, `ex2_1001_1010_notMem` |
| Queue vs. left-extended queue language equivalence (`main.tex:183-184`) | `QueueGrammar.language_eq_leftExtended` |
| Lemma 1 (`lm:context-free`, `main.tex:193-305`): $L(G, F) \in \mathbf{CF}$ for regular $F$ | `lemma_contextFree` |
| Theorem 2 (`theorem:regular`, `main.tex:306-314`): $\mathbf{CF_{REG}} = \mathbf{CF}$ | `isCFReg_iff_isContextFree`, `theorem_cfReg_eq_cf` |
| Lemma 1 (`lemma:1`, `main.tex:318-327`): every $L \in \mathbf{RE}$ is generated by a left-extended queue grammar | `lemma1_re_exists_leftExtendedQueueGrammar` |
| Lemma 2 (`Lemma:2`, `main.tex:330-338`): normal form for left-extended queue grammars | `lemma2_leftExtendedQueueGrammar_normalForm` |
| Lemma 3 (`lemma:3`, `main.tex:340-343`) & Claims 1–3 (`main.tex:403-469`) | `claim1_derivation_form`, `claim2_queue_derivation_form`, `claim3_finalizedLanguage_eq`, `lemma3_leftExtendedQueueGrammar_eq_finalized` |
| Theorem 9 (`theorem:RE`, `main.tex:471-479`): $L \in \mathbf{RE} \iff L = L(G, \{w\#w^R \mid w \in \{0,1\}^*\})$ for propagating CFG $G$ | `theorem_re_iff_propagating_centerPalindrome` |
| Corollary 10 (`corollary:re`, `main.tex:481-484`): $\mathbf{RE} = \mathbf{CF_{PAL}}$ | `isRecursivelyEnumerable_iff_isCFPal`, `corollary_re_eq_cfPal` |
| Corollary 11 (`main.tex:487-492`): characterization using $\{ww^R \mid w \in \{0, 1\}^*\} \notin \mathbf{PAL}$ | `not_isPalindromial_evenPalindromeLang`, `lemma3_evenPalindrome_eq_finalized`, `corollary_re_iff_propagating_evenPalindrome` |

## Upstream Dependencies Reused

This formalization builds directly on canonical `Mathlib` and `CslibFrontier` definitions and
lemmas without duplicating them:

- `Mathlib.Computability.ContextFreeGrammar`: `ContextFreeGrammar`, `ContextFreeRule`, `Produces`,
  `Derives`, `Generates`, `language`, `Language.IsContextFree`, `Symbol`.
- `Mathlib.Computability.DFA`: `DFA`, `DFA.accepts`, `Language.IsRegular`, `DFA.pumping_lemma`.
- `Mathlib.Computability.RE` & `Mathlib.Computability.TMToPartrec`: `REPred`, `ComputablePred`,
  `ToPartrec.Code.exists_code`, `TM2`, `TM1`, `TM0`, `TM2to1`, `TM1to0`.
- `CslibFrontier.Foundations.Computability.ContextFreeGrammar`: `Derives.append_split`,
  `Derives.append`, `derives_map_terminal_iff`, `produces_nonterminal_iff`.
- `CslibFrontier.Foundations.Computability.ComputablePred`: `ComputablePred.{and,or,imp,comp,nat_lt,forall_lt,exists_lt,rePred_exists}`.
- `CslibFrontier.Computability.Machines.Turing.SingleTape.TM0Restrict`: `TM0.cfgOf`, `TM0.init_eq`,
  `TM0.step_of_eq_*`, `TM0.Halts`, `TM0.eval_dom_iff`, `TM0.restrict`, `TM0.eval_restrict_dom`.
- `CslibFrontier.Computability.Machines.Turing.TM2.PartrecToTM2`: `fintypeK'`, `trNat_eq_map_bits`,
  `primrec_bits`.

## Formalization Notes

Every main theorem, lemma, corollary, and worked example in `arXiv:2309.08719` holds as stated and
is proved unconditionally under standard Lean axioms. During formalization, two localized
construction details in the proof of Lemma 3 (`main.tex`) required
sharpening to make the simulation exact:

1. **Rule-encoding synchronization in the proof of Lemma 3 (`main.tex:353-370`, `arXiv:2309.08719`)**:
   In the printed construction of $G$ from a Lemma-2 normal-form left-extended queue grammar $Q$,
   rules (1), (2), and (4) replace the popped symbol with an arbitrary $v \in \mu(p)$ independent of
   the popped symbol $a$, and rule (5) omits the popped-symbol encoding altogether. As a result, the
   literal grammar $G_{\mathrm{lit}}$ can fail to match $L(Q)$ regardless of which binary encoding
   $\iota : V \times U \to \{0, 1\}^*$ is chosen. This is witnessed under standard Lean axioms by
   `Papers.arxiv_2309_08719.literal_lemma3_construction_counterexample` (on the 2-rule Lemma-2
   normal-form grammar `literalLemma3CounterexampleQueue`). In the formalization, we first refine
   Lemma 2 to a phase-separated strong normal form (`StrongQueueGrammar`, ensuring non-empty Phase-1
   pushes via a ghost symbol and disjoint state sets $U_1, U_2, \{f\}$) and define `cfgOfStrongQueue`
   so that every Phase-1 and Phase-2 rule emits the exact reversed codeword of its popped symbol,
   yielding an exact proof of `lemma3_leftExtendedQueueGrammar_eq_finalized` (and its markerless
   analogue `lemma3_evenPalindrome_eq_finalized`).

2. **Step-count lower bound in Claim 2 (`main.tex:416-446`, `arXiv:2309.08719`)**:
   Claim 2 states that every accepting derivation of a Lemma-2 normal-form left-extended queue
   grammar decomposes into $k \ge 1$ additional Phase-1 steps followed by $m \ge 1$ Phase-2 steps.
   When a Lemma-2 normal-form grammar accepts in a single transition from the initial configuration,
   $k = 0$ additional Phase-1 steps occur; this is witnessed under standard Lean axioms by
   `Papers.arxiv_2309_08719.literal_claim2_counterexample` (on `literalClaim2CounterexampleQueue`).
   Using `StrongQueueGrammar.ValidRun` ($k \ge 0$ additional Phase-1 steps, so at least one Phase-1
   step and $m \ge 1$ Phase-2 steps in total), `claim2_queue_derivation_form` and
   `claim3_finalizedLanguage_eq` hold without restriction and yield Lemma 3 in full generality.

3. **Minor notational adjustments in prose and examples**:
   - In the proof of Lemma 1 (`lm:context-free`, `main.tex:211`), the text writes $n \ge 1$; the
     Bar-Hillel triple construction in `RegularFinalization.lean` uniformly handles all $n \ge 0$.
   - In the preamble to Corollary 11 (`main.tex:486`), the language $\{ww^R \mid w \in \{0, 1\}^*\}$
     is described as lying outside $\mathbf{CF_{PAL}}$ where $\mathbf{PAL}$ is intended (since
     $\mathbf{CF_{PAL}} = \mathbf{RE}$); we formalize `not_isPalindromial_evenPalindromeLang`
     ($\{ww^R\} \notin \mathbf{PAL}$) alongside `corollary_re_iff_propagating_evenPalindrome`.
   - In Example 1 (`main.tex:116`), the terminal set is written $T = \Sigma \cup \{0, 1\}$, omitting
     the separator `#` which is treated as a terminal in `main.tex:105, 111`; our formalization
     uses $\Sigma \oplus \{0, 1, \#\}$.
   - In Example 2 (`main.tex:175-176`), the illustrative trace prints an extra intermediate step
     `1001\overline{Y}DCBA`; the grammar rules of `main.tex:164-170` themselves are exact and
     generate $L$ directly (`finalizedLanguage_ex2Grammar_eq`, `ex2_1010_1001_mem`).
