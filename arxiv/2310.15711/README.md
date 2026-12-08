# Efficient Online String Matching through Linked Weak Factors (`arXiv:2310.15711`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Efficient Online String Matching through Linked Weak Factors* by
Matthew N. Palmer, Simone Faro, and Stefano Scafiti (`arXiv:2310.15711`).

## Source & Attribution

- **Title**: *Efficient Online String Matching through Linked Weak Factors*
- **Author(s)**: Matthew N. Palmer, Simone Faro, Stefano Scafiti
- **Copyright**: Copyright © 2023 Matthew N. Palmer, Simone Faro, Stefano Scafiti (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.15711 (`arXiv:2310.15711v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all mathematical definitions, hash functions, $q$-gram chain
combinatorics, preprocessing invariants, weak-factor recognition properties, all three
optimisations, exact string-matching correctness, and worst-case time and space complexity
claims in Sections 1–3 of `arXiv:2310.15711` (`main.tex`), proved
entirely under standard Lean axioms. Section 4 of the preprint reports empirical C runtime
benchmarks on Pizza&Chilli datasets, which are experimental measurements outside the scope of
formal mathematical proof.

All algorithms are formalized universe-polymorphically over an arbitrary alphabet `(A : Type*)`
with `[DecidableEq A]` and character encoding `code : A → ℕ`, reusing canonical upstream
specifications from `Cslib` and `CslibFrontier`:

- Exact string-matching occurrence predicate `Cslib.Algorithms.Lean.KMP.IsMatchAt` and reference
  matcher `Cslib.Algorithms.Lean.KMP.kmpMatches` (`CslibFrontier.Algorithms.Lean.KMP.Search`).
- Monadic operation-cost accounting `Cslib.Algorithms.Lean.TimeM` (`Cslib.Algorithms.Lean.TimeM`).

All declarations live inside `namespace Papers.arxiv_2310_15711`.

## Module Structure

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2310_15711/Hashing.lean` | Shift-then-add hash (`hashRec`, `hashPseudocode`), link hash (`linkHash`, `linkHashPseudocode`), $q$-gram chains; equivalence of Eq. (3), Fig. 1 `Hash`, and closed-form polynomial summation; Eq. (5) / Fig. 1 `LinkHash` equivalence for power-of-two word widths; $q$-gram chain length, count, and partition theorems; concrete chain examples ($m = 13, q = 3$ and $m = 16, q = 4$). |
| `Papers/arxiv_2310_15711/Preprocessing.lean` | Extended Bloom filter preprocessing (`preprocess`, `preprocessUnopt`), weak recognition predicates, exact bit-level characterization of chain linking and first-$q$ marking, $2^\alpha$ filter space invariant, factor non-emptiness and adjacent-link invariants, weak recognition soundness and strict-superset witness, and Optimisation 1 bit-minimality and strict-improvement witness. |
| `Papers/arxiv_2310_15711/Search.lean` | `HC` and `SHC` exact string matching algorithms (repaired and literal Fig. 2 variants), shift safety for empty buckets and unlinked pairs, Optimisation 2 ($v = H_v$) soundness and false-positive pruning witness, Optimisation 3 sentinel fast-skip termination and in-bounds safety, exact string-matching correctness and equality with `kmpMatches` for `HC` and `SHC`, non-vacuity witness over `Fin 4`, and Case-1 Fig. 2 counterexamples. |
| `Papers/arxiv_2310_15711/Complexity.lean` | `TimeM ℕ`-instrumented implementations, return-value equivalence with pure functions, $O(2^\alpha + m \cdot q)$ preprocessing time, $O(2^\alpha)$ filter space, and $O(nm)$ worst-case searching-phase time bounds for `HC` and `SHC`. |
| `Papers/arxiv_2310_15711/` | Top-level re-export umbrella for `Papers.arxiv_2310_15711`. |

## Source Correspondence (`arXiv:2310.15711`, `main.tex`)

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2310_15711` |
| :--- | :--- |
| Weak recognition (§1, L103) | `WeaklyRecognizesGram`, `WeaklyRecognizesChain`, `weakRecognition_gram_of_factor`, `weakRecognition_chain_of_factors`, `weakRecognition_strict_superset` |
| Chain update Eq. (1) & Eq. (2) (§3.1, L138–154) | `setWordOr`, `linkChainAux`, `preprocessLinks`, `preprocessUnopt`, `getLsbD_preprocessLinks_iff` |
| $q$-gram chains & counts (§3.1, L157–166) | `qGramChainEnds`, `qGramChainStarts`, `nonEmptyChains`, `length_qGramChainEnds`, `length_nonEmptyChains`, `length_nonEmptyChains_of_lt`, `length_nonEmptyChains_of_ge`, `nonEmptyChains_of_eq`, `mem_flatten_nonEmptyChains_iff`, `nodup_flatten_nonEmptyChains`, `length_flatten_nonEmptyChains`, `example_chains_m13_q3`, `example_chains_m16_q4` |
| Hash $h$, shift $s$, bitmask Eq. (3)–(4) & Fig. 1 (§3.2, L174–213) | `bitShift`, `filterMask`, `hashRec`, `hashPseudocode`, `and_filterMask_eq_mod`, `hashPseudocode_lt`, `hashPseudocode_eq_hashRec`, `hashPseudocode_eq_sum_mod`, `hashPseudocode_congr_extract` |
| Link hash $\lambda$ Eq. (5) & Fig. 1 (§3.2, L190–218) | `linkHash`, `linkHashPseudocode`, `linkHashPseudocode_eq_linkHash`, `linkHash_toNat`, `linkHash_ne_zero`, `getLsbD_linkHash`, `and_linkHash_ne_zero_iff` |
| `Preprocessing` Fig. 1 & $O(m \cdot q)$ (§3.2, L227–259) | `Preprocessed`, `preprocess`, `size_filter_preprocess`, `firstChainHash_preprocess`, `preprocess_factor_ne_zero`, `preprocess_adjacent_link`, `ret_preprocessT`, `time_preprocessT_le`, `time_preprocessT_le_linear`, `space_preprocess` |
| Shift safety (§3.3, L265–270) | `no_match_of_filter_eq_zero`, `no_match_of_link_eq_zero`, `hcScanChain_spec` |
| `HC` Fig. 2 correctness & $O(nm)$ / $O(2^\alpha)$ (§3.3, L276–309) | `hcSearch`, `hcSearch_spec`, `mem_hcSearch_iff`, `pairwise_lt_hcSearch`, `nodup_hcSearch`, `hcSearch_eq_kmpMatches`, `ret_hcSearchT`, `hcSearchPhaseT_spec`, `time_hcSearchPhaseT_le_mul`, `time_hcSearchT_le` |
| Optimisation 1: conditional first-$q$ marking (§3.4, L371–376) | `preprocess_and_unopt_eq`, `preprocess_ne_zero_iff_unopt`, `preprocess_totalBits_le_unopt`, `weakRecognition_chain_opt_imp_unopt`, `optimisation1_strict_improvement` |
| Optimisation 2: $v = H_v$ check (§3.4, L378–382) | `optimisation2_hash_matches_on_occurrence`, `optimisation2_prunes_false_positive` |
| Optimisation 3: `SHC` sentinel Fig. 2 & $O(nm)$ (§3.4, L317–347, L383–388) | `shcFastSkip`, `shcSearch`, `shcFastSkip_spec`, `shcSearch_spec`, `mem_shcSearch_iff`, `pairwise_lt_shcSearch`, `nodup_shcSearch`, `shcSearch_eq_hcSearch`, `shcSearch_eq_kmpMatches`, `ret_shcSearchT`, `shcSearchPhaseT_spec`, `time_shcSearchPhaseT_le_mul`, `time_shcSearchT_le` |
| Intended-domain DNA witness | `hc_shc_dna_nonvacuity_witness` |

## Formalization Notes

1. **Verification and output index in Fig. 2 (`main.tex:307-308`, `main.tex:344-345`, `arXiv:2310.15711`)**:
   In Figure 2, for a search window starting at position $p$ and ending at $j_0 = p + m - 1$,
   `HC` line 7 (and `SHC` line 11) sets $i \leftarrow j_0 - m + 2q = p + 2q - 1$, and after the
   inner loop completes, `HC` line 15 (and `SHC` line 19) resets $j \leftarrow i - q = p + q - 1$
   so that line 18 (resp. line 22) advances $j \leftarrow j + m - q + 1 = p + m = j_0 + 1$
   (shifting the window by one, as explained at `main.tex:272`). At that point, the window start
   is $j - q + 1 = p$, whereas lines 16–17 of `HC` and lines 20–21 of `SHC` write `j - q`
   (which evaluates to $p - 1$, and $-1$ when $p = 0$).

   - **Verified counterexamples**: `Papers.arxiv_2310_15711.fig2_literal_index_eq_sub_one`
     establishes the exact integer identity $j_{\mathrm{reset}} - q = p - 1$ alongside
     $j_{\mathrm{reset}} - q + 1 = p$. On pattern `x = #[1, 2]` and text `y = #[3, 1, 2]` with
     $q = 1, \alpha = 3, w = 8$, `Papers.arxiv_2310_15711.fig2_literal_hc_misses_match` and
     `Papers.arxiv_2310_15711.fig2_literal_shc_misses_match` prove that `IsMatchAt x y 1`
     holds and the repaired algorithms return `[1]`, whereas literal `j - q` indexing
     (`hcSearchLiteral` and `shcSearchLiteral`) returns `[]`.
   - **Sharp repair**: Replacing `j - q` with `j - q + 1` in the verification and output lines
     yields exact string-matching soundness and completeness for all $1 \le q \le m$ and
     $1 \le w$ (`hcSearch_spec`, `shcSearch_spec`, `hcSearch_eq_kmpMatches`,
     `shcSearch_eq_kmpMatches`).

2. **Filter zero-initialization cost in preprocessing (`main.tex:231-232, 259`)**:
   Section 3.2 reports the preprocessing complexity as $O(m \cdot q)$ based on hashing the
   $m - q + 1$ $q$-grams of the pattern plus the first $\min(q, m - q + 1)$ $q$-grams (treating
   the table size $2^\alpha$ as a fixed parameter, e.g., $8 \le \alpha \le 12$ in Section 4).
   In `Complexity.lean`, `time_preprocessT_le` and `time_preprocessT_le_linear` explicitly
   retain the $2^\alpha$ array-initialization term alongside the hashing work, proving
   `(preprocessT code x q α w).time ≤ 2 ^ α + (m + 1) * (q + 2) ≤ 2 ^ α + 6 * m * q`.
