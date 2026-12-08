# Operations on Boolean and Alternating Finite Automata

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A complete, `sorry`-free Lean 4 formalization of Galina Jirásková's paper *"Operations on Boolean and Alternating Finite Automata"* (`arXiv:2309.02748`), proved unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero external or megatheorem axioms.

## Source & Attribution

- **Title**: *Operations on Boolean and Alternating Finite Automata*
- **Author(s)**: Galina Jirásková
- **Copyright**: Copyright © 2023 Galina Jirásková (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.02748 (`arXiv:2309.02748v1`); DOI: https://doi.org/10.4204/EPTCS.386.1
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Structure

All declarations live in `namespace Papers.arxiv_2309_02748` and build directly on Mathlib's `DFA`, `NFA`, `Language`, and `Language.leftQuotient` (`MyhillNerode`) APIs.

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2309_02748/` | Root module re-exporting the full formalization |
| `Papers/arxiv_2309_02748/Defs.lean` | `BFA`, `IsAFA`, `IsMNFA`, `IsNFA`, `IsDFA`, `HasBFA`, `HasAFA`, `HasMNFA`, `HasNFA`, `HasDFA`, `HasDFAWithFinal`, `bsc`, `asc`, and Example 1 (`exampleBFA`) |
| `Papers/arxiv_2309_02748/Simulations.lean` | Propositions 2 & 5, Corollaries 3, 4, 6 & 7, Myhill–Nerode / fooling-set lower bounds, Proposition 8 upper bound, Theorem 9 upper bound, tightness (`2 ≤ n`), and `n = 1` boundary theorem |
| `Papers/arxiv_2309_02748/RevMaxWitness.lean` | Maximal-reversal binary DFA `revMaxDFA` and tightness of Proposition 8 and reversal |
| `Papers/arxiv_2309_02748/Operations.lean` | Proposition 13 (complement), upper bounds for Theorems 10, 11, 12, 14, reversal, and remaining Boolean operations, plus `m = 1` concatenation AFA and unary `(1, 1)` union AFA boundary theorems |
| `Papers/arxiv_2309_02748/StarWitness.lean` | Palmovský's binary DFA `palDFA` and tightness of Theorem 12 (Kleene star) |
| `Papers/arxiv_2309_02748/BooleanWitness.lean` | Tightness of Theorem 14 (union) and intersection, difference, and symmetric difference on BFAs and AFAs |
| `Papers/arxiv_2309_02748/ConcatWitness.lean` | Binary tightness witness for Theorem 11 (`2 ≤ m`, `1 ≤ n`, AFAs and BFAs) |
| `Papers/arxiv_2309_02748/ConcatOneWitness.lean` | Binary `m = 1` witness completing Theorem 10 tightness (`1 ≤ m`, `1 ≤ n`, BFAs) |

## Main Results

| Paper Result (`main.tex`) | Lean Declaration(s) (`Papers.arxiv_2309_02748.*`) |
| :--- | :--- |
| Example 1 (`main.tex:180-200`) | `exampleBFA`, `exampleBFA_eval_ab`, `exampleBFA_accepts_ab`, `exampleBFA_rejects_nil` |
| Proposition 2 (`main.tex:228-235`) | `prop_bfa_to_mnfa` |
| Corollary 3 (`main.tex:254-258`) | `co_bfa_to_dfa` |
| Corollary 4 (`main.tex:265-269`) | `co_afa_to_dfa` |
| Proposition 5 (`main.tex:274-281`) | `prop_mnfa_to_bfa` |
| Corollary 6 (`main.tex:296-299`) | `co_dfa_to_bfa` |
| Corollary 7 (`main.tex:303-308`) | `co_dfa_to_afa` |
| Proposition 8 (`main.tex:314-322`) | `prop_bfa_to_dfa_upper`, `prop_bfa_to_dfa_tight` |
| Theorem 9 (`main.tex:342-354`) | `thm_bfa_to_nfa_upper`, `thm_bfa_to_nfa_tight` (`2 ≤ n`), `thm_bfa_to_nfa_one_state_bound` (`n = 1`) |
| Theorem 10 (`main.tex:430-453`) | `thm_concat_bfa_upper`, `thm_concat_bfa_tight` (`1 ≤ m`, `1 ≤ n`) |
| Theorem 11 (`main.tex:579-604`) | `thm_concat_afa_upper`, `thm_concat_afa_tight` (`2 ≤ m`, `1 ≤ n`), `thm_concat_afa_one_state_bound` (`m = 1`) |
| Theorem 12 (`main.tex:612-663`) | `thm_star_bfa_to_afa_upper`, `thm_star_afa_to_bfa_tight` (`1 ≤ n`) |
| Reversal (`main.tex:674-677`) | `thm_reversal_bfa_to_afa_upper`, `thm_reversal_afa_to_bfa_tight` (`1 ≤ n`) |
| Proposition 13 (`main.tex:683-687`) | `hasBFA_compl`, `hasAFA_compl`, `prop_complement_bsc`, `prop_complement_asc` |
| Theorem 14 (`main.tex:708-740`) | `thm_union_afa_upper`, `thm_union_afa_tight` (`|Σ| ≥ 1`, `2 ≤ m ∨ 2 ≤ n`), `thm_union_afa_tight_binary` (`|Σ| ≥ 2`, `1 ≤ m, n`), `thm_union_afa_one_one_unary_bound` (`|Σ| = 1`, `m = n = 1`) |
| Other Boolean operations (`main.tex:742-748`) | `thm_union_bfa_upper`, `thm_union_bfa_tight`, `thm_inter_bfa_upper`, `thm_inter_bfa_tight`, `thm_inter_afa_upper`, `thm_inter_afa_tight`, `thm_inter_afa_tight_binary`, `thm_sdiff_bfa_upper`, `thm_sdiff_bfa_tight`, `thm_sdiff_afa_upper`, `thm_sdiff_afa_tight`, `thm_sdiff_afa_tight_binary`, `thm_symmDiff_bfa_upper`, `thm_symmDiff_afa_upper`, `thm_symmDiff_bfa_tight` |

## Formalization Notes

During formalization of `arXiv:2309.02748`, we identified and formalized three sharp small-parameter boundary cases (each proved unconditionally under standard Lean axioms) as well as two minor proof details:

1. **Theorem 9 at `n = 1` (`main.tex:342-354`, `arXiv:2309.02748`)**: The stated tightness lower bound `2^n + 1` for converting an `n`-state BFA to a single-initial-state NFA holds for every `n ≥ 2` (`thm_bfa_to_nfa_tight`), whereas at `n = 1` every `1`-state BFA accepts a language whose reversal has a `2`-state DFA (`≤ 2` states), so `2 < 3 = 2^1 + 1` NFA states always suffice (`thm_bfa_to_nfa_one_state_bound`).
2. **Theorem 10 construction when `ε ∈ L` (`main.tex:443`, `arXiv:2309.02748`)**: In the concatenation BFA `C` built from an MNFA `M` for `K` and a BFA `B` for `L`, setting `F_C = F_B` rejects words in `K` when `ε ∈ L`; taking `F_C = F_M ∪ F_B` when `ε ∈ L` (and `F_B` otherwise), as implemented in `concatBFA`, ensures `concatBFA_accepts` holds for all languages `K` and `L`.
3. **Theorem 11 at `m = 1` (`main.tex:579-604`, `arXiv:2309.02748`)**: The tightness lower bound `2^m + n + 1` for concatenation of an `m`-state AFA and an `n`-state AFA holds for all `m ≥ 2` and `n ≥ 1` (`thm_concat_afa_tight`). At `m = 1`, the reverse-DFA subset construction for `(K * L)^R` has at most `2^(n + 1) = 2^(2^1 + n - 1)` accepting states, so `2^1 + n` AFA states always suffice over any alphabet (`thm_concat_afa_one_state_bound`).
4. **Theorem 14 at `m = n = 1` over a unary alphabet (`main.tex:708-740`, `arXiv:2309.02748`)**: Over a unary alphabet (`|Σ| = 1`), the `m + n + 1` tightness bound for union (and likewise intersection and difference) of AFAs holds whenever `m ≥ 2 ∨ n ≥ 2` (`thm_union_afa_tight`, `thm_inter_afa_tight`, `thm_sdiff_afa_tight`), whereas at `m = n = 1` over `|Σ| = 1` every `1`-state AFA language is one of four explicit length-based languages and every pairwise union has a `2`-state AFA (`thm_union_afa_one_one_unary_bound`). Over a binary alphabet (`|Σ| ≥ 2`), `m + n + 1 = 3` is tight at `m = n = 1` as well (`thm_union_afa_tight_binary`, `thm_inter_afa_tight_binary`, `thm_sdiff_afa_tight_binary`). In addition, the proof text at `main.tex:731-737` writes `2^{m-1}`/`2^m` where `2^{n-1}`/`2^n` is meant and `2^{m+n+1}` where `2^{m+n-1}` is meant; our proof in `BooleanWitness.lean` uses the intended quantities.
