# Computing matching statistics on Wheeler DFAs

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Computing matching statistics on Wheeler DFAs* (`arXiv:2301.05338`), proved unconditionally under standard Lean axioms in namespace `Papers.arxiv_2301_05338`.

## Source & Attribution

- **Title**: *Computing matching statistics on Wheeler DFAs*
- **Author(s)**: Alessio Conte, Nicola Cotumaccio, Travis Gagie, Giovanni Manzini, Nicola Prezza, Marinella Sciortino
- **Copyright**: Copyright © 2023 Alessio Conte, Nicola Cotumaccio, Travis Gagie, Giovanni Manzini, Nicola Prezza, Marinella Sciortino (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.05338 (`arXiv:2301.05338v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Layout

All definitions, lemmas, and theorems live in `namespace Papers.arxiv_2301_05338` under `Papers/arxiv_2301_05338/`.

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2301_05338/Defs.lean` | Input-consistent DFAs (`Cslib.LTS`), Wheeler orders & Wheeler DFAs (Definition 1), Alanko–Gagie forward equivalence & uniqueness, incoming infinite strings `I_u` (Definition 2), Lemma 3 (`lemma_suffixInterval`), forward search, path coherence, reach intervals `T(π)`, and matching statistics (`IsMatchingStat`). |
| `Papers/arxiv_2301_05338/LCPArray.lean` | Lexicographic extrema `min_i`/`max_i`, monotone interleaved sequence, Wheeler LCP array `LCP_𝒜` (Definition 4), range-minimum LCP identity, and the Fine–Wilf periodicity bound (`LCP_𝒜[t] = ⊤` or `< 2n < 3n`). |
| `Papers/arxiv_2301_05338/MatchingRecurrence.lean` | Longest strictly expanding suffix length `|π'|` (Equation (1)) and exact Case 1 / Case 2 endpoint and LCP recurrences. |
| `Papers/arxiv_2301_05338/RMQCore.lean` | Little-endian bit encoding/decoding, `2b`-bit monotone-stack Cartesian tree codes, and sparse-table range-minimum primitives. |
| `Papers/arxiv_2301_05338/RMQParams.lean` | Succinct block-decomposition parameters (`b = ⌊(log₂ n)/4⌋`, `k = (log₂ n)²`), flat `2n + o(n)`-bit encoded augmentation `rmqAugBits`, and bit-slice read specifications. |
| `Papers/arxiv_2301_05338/RMQ.lean` | `Cslib.FreeM` query programs (`rmqProg`, `psvProg`, `nsvProg` via `Cslib.Query.lowerBoundBy`) and Lemma 5 (`lemma_rmq`). |
| `Papers/arxiv_2301_05338/MatchingIndex.lean` | Sorted edge arrays (`edgeDst`, `edgeSrc`), bounded-width encoding `lcpEnc` of `LCP_𝒜`, concrete word-level index `WheelerMSIndex`, and the `O(|𝒜|)`-word bound (`exists_wordCount_linear`). |
| `Papers/arxiv_2301_05338/MatchingStats.lean` | Data-independent matching statistics query program (`matchingStatsProg`), Theorem 6 (`theorem_matchingStatistics`), and concrete 5-state cyclic branching witness (`exampleWheelerDFA_witness`). |

## Source Correspondence

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2301_05338` | Notes |
| :--- | :--- | :--- |
| Input-consistent DFA (`main.tex:126`) | `InputConsistentDFA` | Built on `Cslib.LTS Q α` + `Cslib.LTS.Deterministic`, sentinel `#` modeled as `⊥ : WithBot α`. |
| Definition 1 (`main.tex:179-191`) | `IsWheelerOrder`, `IsWheeler`, `WheelerDFA` | Total order on `Q` with `start` least, Axiom 1, and Axiom 2. |
| Forward equivalence & uniqueness (`main.tex:244`) | `IsForwardWheelerOrder`, `isWheelerOrder_iff_forward`, `isWheelerOrder_unique` | Equivalence to Alanko et al. (2020) and uniqueness of the Wheeler order on any Wheeler DFA. |
| Definition 2 (`main.tex:248-256`) | `WheelerDFA.InfString`, `WheelerDFA.incomingStrings` | Infinite backward-walk strings `I_u ⊆ (WithBot α)^ω` with conceptual `#`-loop at `start`. |
| Lemma 3 (`main.tex:261-267`) | `WheelerDFA.lemma_suffixInterval` | `u < v → γ ∈ I_u → δ ∈ I_v → γ ≤ δ` in lexicographic order `Lex (ℕ → WithBot α)`. |
| Forward search, `T(π)`, matching statistics (`main.tex:269-278`) | `WheelerDFA.forwardStep`, `WheelerDFA.forwardStep_isOrdConnected`, `WheelerDFA.reachSet`, `WheelerDFA.reachSet_isOrdConnected`, `WheelerDFA.mem_reachSet_iff_incoming`, `WheelerDFA.Occurs`, `WheelerDFA.IsMatchingStat` | Path coherence, interval structure of `T(π)`, and matching statistics `(ℓ_i, l_i, r_i)` for `0 ≤ i < |P|`. |
| Extrema `min_i`, `max_i` & monotonicity (`main.tex:292-297`) | `WheelerDFA.minStr`, `WheelerDFA.maxStr`, `WheelerDFA.isLeast_incomingStrings`, `WheelerDFA.isGreatest_incomingStrings`, `WheelerDFA.interleavedStr`, `WheelerDFA.monotone_interleavedStr` | `min_0 ≤ max_0 ≤ min_1 ≤ max_1 ≤ ⋯ ≤ min_{n-1} ≤ max_{n-1}`. |
| Definition 4 (`main.tex:301-303`) | `WheelerDFA.wheelerLCP`, `WheelerDFA.lcpInf_interleavedStr_eq_inf'` | `2n - 1` adjacent LCP entries in `ENat` (`∞` encoded as `⊤`). |
| Fine–Wilf bound (`main.tex:305`) | `fine_wilf_periodic`, `wheelerLCP_eq_top_or_lt_two_mul`, `wheelerLCP_eq_top_or_lt_three_mul` | Proves both the paper's `< 3n` bound and the sharper `< 2n` bound directly via Fine–Wilf. |
| Equation (1) (`main.tex:312-316`) | `WheelerDFA.nextSuffixLen`, `WheelerDFA.nextSuffixLen_eq`, `WheelerDFA.reachSet_ssubset_nextSuffix`, `WheelerDFA.reachSet_suffixOf_eq_of_gt` | Exact length `|π'|` of the longest suffix of `π` strictly enlarging `T(π)`. |
| Lemma 5 (`main.tex:322-328`) | `rmqAugBits`, `rmqExtraBits`, `rmqExtraBits_isLittleO`, `rmqProg`, `psvProg`, `nsvProg`, `lemma_rmq` | Succinct `2n + o(n)`-bit RMQ structure (Fischer–Heun 2-level Cartesian/sparse-table construction) answering RMQ in `≤ 25` queries and PSV/NSV in `≤ 26 (⌊log₂ n⌋ + 1)` queries. |
| Case 1 & Case 2 recurrences (`main.tex:343-368`) | `WheelerDFA.case1_left_step`, `WheelerDFA.case1a_left`, `WheelerDFA.case1b_left`, `WheelerDFA.case1_right_step`, `WheelerDFA.case1a_right`, `WheelerDFA.case1b_right`, `WheelerDFA.case2_left_endpoint_of_psv`, `WheelerDFA.case2_right_endpoint_of_nsv`, `WheelerDFA.case2a_left`, `WheelerDFA.case2b_left`, `WheelerDFA.case2a_right`, `WheelerDFA.case2b_right` | Exact updates for interval endpoints and `lcp(min_r, π^R)`, `lcp(π^R, max_s)` in both cases. |
| Theorem 6 (`main.tex:373-375`) | `WheelerMSIndex`, `buildMSIndex`, `exists_wordCount_linear`, `matchingStatsProg`, `eval_matchingStatsProg_spec`, `theorem_matchingStatistics` | Concrete `O(|𝒜|)`-word index and data-independent `O(|P| log |𝒜|)`-query algorithm computing exact matching statistics. |
| Non-vacuity witness | `exampleWheelerDFA`, `exampleWheelerDFA_witness` | 5-state cyclic branching Wheeler DFA (`Fin 2` alphabet, `Fin 5` states) instantiating `theorem_matchingStatistics` on `[0, 0, 1, 1, 1, 0]`. |

## Modeling Notes

- **Indexing convention**: The paper uses 1-based indices (`[1, n]`, `LCP_𝒜[2, 2n]`, `P[1..m]`), whereas Lean uses 0-based `Fin n`, `Fin (2 * n - 1)`, and `Fin P.length`. All bounds and endpoint formulas are translated consistently (`2 * r` corresponds to `2r - 1` in 1-based notation, and `(k* + 1) / 2` / `k** / 2` map `LCP_𝒜` indices back to state indices `r''` and `s''`).
- **Query and word-RAM model**: Both Lemma 5 (`lemma_rmq`) and Theorem 6 (`theorem_matchingStatistics`) model algorithms as data-independent query programs in `Cslib.FreeM` whose primitive operations read at most `w = Θ(log n)` contiguous bits from a concrete flat bitstring (`List Bool`), perform one array/key comparison, or read one word-sized entry from the concrete index `WheelerMSIndex`. Space is measured explicitly in bits (`(rmqAugBits A).length ≤ 2 * n + rmqExtraBits n` with `rmqExtraBits = o(n)`) for Lemma 5 and in `w`-bit machine words (`idx.wordCount ≤ C_space * (|Q| + |E|)`) for Theorem 6.
- **Minor harmless presentation conventions in the source**: In Lemma 5 (`main.tex:323`), `S[i..j]` refers to the array `A[i..j]`. In Case 1b (`main.tex:346`), `min_r ≺ π^R` need not be strict when `min_r` is prefixed by `π^R`; our `case1b_left` holds unconditionally without requiring strict inequality. In Case 2 (`main.tex:356`), the text writes `r''` for the PSV index in `LCP_𝒜[2, 2r - 1]` and then treats `r''` as the state index; the formalization explicitly converts the `LCP_𝒜` index `k*` to state index `(k* + 1) / 2` (and NSV index `k**` to `k** / 2`). Because every numbered statement in the paper is mathematically sound, no separate discrepancy section is needed.
