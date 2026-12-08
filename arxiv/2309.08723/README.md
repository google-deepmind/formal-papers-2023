# Sweeping Permutation Automata (`arXiv:2309.08723`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Maria Radionova and Alexander Okhotin, *Sweeping Permutation Automata* (`arXiv:2309.08723`, EPTCS 388, 2023), proved unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *Sweeping Permutation Automata*
- **Author(s)**: Maria Radionova, Alexander Okhotin
- **Copyright**: Copyright © 2023 Maria Radionova, Alexander Okhotin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.08723 (`arXiv:2309.08723v1`); DOI: https://doi.org/10.4204/EPTCS.388.11
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

A *sweeping permutation automaton* (2PerFA) is a two-way deterministic finite automaton that turns only at the tape end-markers (`⊢` and `⊣`), acts bijectively on its right-moving states `Q_+` and left-moving states `Q_-` for each input symbol, and acts injectively (as partial maps) on the end-markers.

This formalization covers all definitions, claims, lemmas, theorems, corollaries, and exact small-$n$ values in `main.tex` (reusing Mathlib's `DFA`, `Language`, `Equiv.Perm`, symmetric-group generation `Equiv.Perm.closure_cycle_adjacent_swap`, and `Stirling` bounds), proving unconditionally under standard Lean axioms that:

1. Every 2PerFA never loops (`SweepingPermAutomaton.runSteps_inj`) and is equivalent to a one-way permutation automaton (1PerFA) on `Q_+` when `Q_- = ∅`.
2. Every 2PerFA with `|Q_+| = k`, `|Q_-| = ℓ`, and `m` left-moving states undefined at `⊢` transforms into an equivalent 1PerFA with `G(k, ℓ, m) = k · C(ℓ, m) · C(k - 1, ℓ - m) · (ℓ - m)!` states (Lemma 1, Claims 1–3, Theorem 1), hence at most (and exactly) `F(n)` states for an `n`-state 2PerFA (Corollary 1).
3. For all `k > ℓ > 0` and `ℓ ≥ m > 0`, there is a 4-letter 2PerFA with parameters `(k, ℓ, m)` for which every equivalent 1DFA requires at least `G(k, ℓ, m)` states (Theorem 2).
4. The maximum `F(n)` is achieved at `k > ℓ`, and for `n ≥ 8` at `k = ⌊(n + 2) / 2⌋`, `ℓ = ⌈(n - 2) / 2⌉`, and the explicit ceiling-square-root formula for `m` (Lemma 2), giving the sharp state complexity `F(n)` for every `n ≥ 1` (Theorem 3) and matching Table 1 for `1 ≤ n ≤ 12`.
5. `F(n) = n^(n/2 - ((1 + ln 2) / 2) · (n / ln n) · (1 + o(1)))` (Theorem 4).
6. Generalized 2PerFAs allowing acceptance at both end-markers (`F ⊆ Q_+ ∪ Q_-`) also transform into 1PerFAs with `k · C(ℓ, m) · C(m, e) · C(k - 1, ℓ - m) · (ℓ - m)!` states when `m` counts all states in `Q_-` without a `⊢`-transition (repaired Theorem 5; see Formalization Notes below).

## Modules and Main Declarations

All declarations live in `namespace Papers.arxiv_2309_08723` under `Papers/arxiv_2309_08723/`.

| Module | Source reference (`main.tex`) | Key Lean declarations |
| :--- | :--- | :--- |
| `Defs.lean` | §2 (`L191-268`), `L483`, `L636-641` | `IsPermDFA`, `SweepingPermAutomaton`, `SweepingPermAutomaton.accepts`, `runSteps_inj`, `exists_runSteps_none`, `accepts_ofPermDFA`, `exists_permDFA_of_isEmpty_QMinus`, `G`, `F` |
| `Transformation.lean` | §3 (`L271-488`) | `SimState`, `reachable_states_claim` (Claim 1), `prefix_behavior_claim` (Claim 2), `toOneWayDFA_isPermDFA` (Claim 3), `lemma_2PerFA_to_1PerFA` (Lemma 1), `card_simState_eq_G`, `upper_bound_theorem` (Theorem 1), `upper_bound_corollary` (Corollary 1) |
| `LowerBound.lean` | §4 (`L494-628`), §5 (`L697-709`) | `lowerBoundAutomaton`, `lower_bound_theorem` (Theorem 2), `cyclicWitnessAutomaton_lower_bound`, `witnessN4`, `witnessN4_lower_bound`, `witnessN4_literal_accepts_univ` |
| `Optimization.lean` | §5 (`L631-709`, `L743-766`) | `kOpt`, `lOpt`, `mOpt`, `exists_max_gt`, `F_maximum_lemma` (Lemma 2), `F_table_values` (Table 1), `state_complexity_theorem` (Theorem 3) |
| `Asymptotics.lean` | §5 (`L711-720`) | `factorial_kOpt_le_F`, `F_le_factorial_kOpt_mul_exp`, `tendsto_log_F_asymptotic`, `F_n_asymptotics_theorem` (Theorem 4) |
| `GeneralDefinition.lean` | §6 (`L769-814`) | `GenSweepingPermAutomaton`, `GenOutcome`, `GenSimState`, `card_genSimState`, `toOneWayDFA_isPermDFA`, `toOneWayDFA_accepts`, `general_definition_upper_bound_theorem` (Theorem 5), `general_definition_upper_bound_literal_false`, `sweepingPermAutomaton_nonvacuous`, `genSweepingPermAutomaton_nonvacuous` |

## Formalization Notes

1. **Definition of `Q_-^×` in Theorem 5 (`general_definition_upper_bound_theorem`, `main.tex:806-814`, `arXiv:2309.08723`)**:
   In `main.tex:809`, `Q_-^×` is described as "the set of rejecting states from which there is no transition by `⊢`", whereas the state-count formula at `main.tex:811` is
   `k · C(ℓ, m) · C(m, e) · C(k - 1, ℓ - m) · (ℓ - m)!`,
   where `e = |F ∩ Q_-|`. Under the literal reading restricting `Q_-^×` to *rejecting* states (`m = m_rej`), any generalized 2PerFA with `m_rej < e` yields `C(m_rej, e) = 0`, making the upper bound `0`, which no 1PerFA can satisfy. `Papers.arxiv_2309_08723.general_definition_upper_bound_literal_false` proves this counterexample under standard Lean axioms on the 5-state generalized 2PerFA `genWitnessAutomaton` (`k = 3`, `ℓ = 2`, `e = 1`, `m_rej = 0`). Defining `Q_-^× = {r ∈ Q_- | δ_⊢(r) is undefined}` to include all states in `Q_-` without a `⊢`-transition (both accepting and rejecting, matching Lemma 1 and Theorem 1 so that `F ∩ Q_- ⊆ Q_-^×` and `m = m_rej + e`) repairs the statement with the exact state count of `main.tex:811`, proved in `Papers.arxiv_2309_08723.general_definition_upper_bound_theorem`.

2. **Accepting set for the `n = 4` witness in the proof of Theorem 3 (`main.tex:702-706`, `arXiv:2309.08723`)**:
   In the proof of Theorem 3 for `n = 4` (`k = 3`, `ℓ = 1`, `m = 0`), `main.tex:704-706` notes that the same automaton as in Theorem 2 provides the lower bound `F(4) = 6`. Applying Theorem 2's literal accepting set `F = {q_1, q_2}` at `(k, ℓ, m) = (3, 1, 0)` causes every string to be accepted (since `q_0` turns via `r_0` to a state distinct from `q_0`, hence in `{q_1, q_2}`), proved in `Papers.arxiv_2309_08723.witnessN4_literal_accepts_univ`. Taking `F = {q_1}` (with `q_2` rejecting at `⊣`) keeps `(k, ℓ, m) = (3, 1, 0)` and yields a 4-state 2PerFA whose minimal 1DFA has `6 = F(4)` states (`Papers.arxiv_2309_08723.witnessN4`, `Papers.arxiv_2309_08723.witnessN4_lower_bound`), so Theorem 3 itself holds verbatim.
