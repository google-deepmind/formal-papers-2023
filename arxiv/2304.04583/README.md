# Ranking and Unranking $k$-Subsequence Universal Words

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Duncan Adamson, *"Ranking and Unranking k-subsequence universal words"* (`arXiv:2304.04583v1`).

## Formalization Notes

The notes below record four mathematical statement discrepancies identified while formalizing Duncan Adamson, *"Ranking and Unranking k-subsequence universal words"* (`arXiv:2304.04583v1`, compiled source `main_DAC.tex`), together with the sharp amended statements and compiling counterexamples on finite words (`List ℕ` over $\Sigma = \{1, \dots, \sigma\}$) in `Papers/arxiv-2304.04583/Errata.lean`.

### 1. Zero-Subsequence Universal Word Count (Lemma 2, lines 242–259)

- **Compiled statement**: Lemma 2 states that the number of $n$-length $0$-subsequence universal words over $\Sigma = \{1, \dots, \sigma\}$ is
  $$\sum_{i \in [1, \sigma]} (-1)^{i + 1} \binom{\sigma}{i} (\sigma - i)^n.$$
- **Note**: Under Definition 1 (line 133), every word $w \in \Sigma^n$ is $0$-subsequence universal because the unique word of length $0$ is the empty word $\varepsilon$, which is a subsequence of every word; hence $|\mathcal{U}(n, 0, \sigma)| = \sigma^n$. The alternating inclusion-exclusion sum in Lemma 2 instead counts words that omit at least one symbol of $\Sigma$, i.e., words of subsequence universality index $0$ ($\Sigma^n \setminus \mathcal{U}(n, 1, \sigma)$). For example, at $(n, \sigma) = (2, 2)$, $|\mathcal{U}(2, 0, 2)| = 4$ whereas the alternating sum evaluates to $2$.
- **Counterexample & repair (`Errata.lean`, `Counting.lean`)**: `erratum1_lem0_counterexample` exhibits the discrepancy at $(n, \sigma) \in \{(2, 2), (3, 2)\}$ (and notes the accidental coincidences $1 = 1$ at $(0, 1)$ and $2 = 2$ at $(1, 2)$). `card_universalWords_zero` establishes $|\mathcal{U}(n, 0, \sigma)| = \sigma^n$, while `card_not_oneUniversal_int` and `erratum1_lem0_repaired` verify that the alternating sum equals $|\Sigma^n \setminus \mathcal{U}(n, 1, \sigma)|$.

### 2. Suffix-Counting Recurrence $\mathrm{CS}(q, m, c)$ and Free-Symbol Count (Lemma 3, lines 303–335 & 352)

- **Compiled statement**: Lines 304–309 define
  $$\mathrm{CS}(q, m, c) = \begin{cases} (\sigma - q)! (\sigma!)^{c - 1} & m = 0 \\ \sigma^m & c = 0 \\ \sigma \mathrm{CS}(1, m, c - 1) & q = \sigma, m > 0, c > 0 \\ (\sigma - q)\mathrm{CS}(q + 1, m, c) + q\mathrm{CS}(q, m - 1, c) & q > 0, m > 0, c > 0, \end{cases}$$
  and Lemma 3 (line 316) sets $m = n - (|v| + \sigma(k - \ell - 1))$ where $q$ is the number of unique symbols in the incomplete suffix $v'$.
- **Discrepancies**:
  1. Ordering $m = 0$ before $c = 0$ evaluates $\mathrm{CS}(q, 0, 0)$ to $(\sigma - q)!(\sigma!)^{-1}$ (e.g. $(3 - 1)!/3! = 1/3$ at $(\sigma, q, m, c) = (3, 1, 0, 0)$), whereas there is $1 = \sigma^0$ empty suffix when $c = 0$ and line 326 asserts both base branches vanish.
  2. When $q = \sigma$ and $m > 0, c > 0$, the active arch has just been completed and the next symbol is the first symbol of the next arch (chosen freely from all $\sigma$ letters, leaving $q = 1$ unique symbol in the new arch and $c - 1$ remaining arches), so $\mathrm{CS}(\sigma, m, c) = \mathrm{CS}(0, m, c - 1) = \sigma\,\mathrm{CS}(1, m, c - 1)$ holds *only* when $q = 0$ is included in the recurrence; transitioning from $q = \sigma$ directly to $\sigma\,\mathrm{CS}(1, m, c - 1)$ overcounts by a factor of $\sigma$ whenever $c = 1$ (e.g. at $(n, k, \sigma) = (3, 1, 2)$, $2\,\mathrm{CS}(1, 1, 1) = 10$ instead of $|\mathcal{U}(3, 1, 2)| = 6$).
  3. The fourth branch (line 308) writes $q > 0, m > 0, c > 0$ instead of $0 \le q < \sigma, m > 0, c > 0$, overlapping with $q = \sigma$ (line 307) and omitting $q = 0$.
  4. When $q > 0$ symbols of the active arch already appear in $v'$, completing that arch requires $\sigma - q$ additional symbols, so the number of free symbols in $u$ is $m = n - (|v| + (\sigma - q) + \sigma(k - \ell - 1))$ rather than $n - (|v| + \sigma(k - \ell - 1))$ (for instance, at $(n, k, \sigma) = (2, 1, 2)$ and $v = [1]$, $m = 0$ gives $|\mathcal{S}([1])| = 1$, whereas $n - (|v| + \sigma(k - \ell - 1)) = 1$ gives $3$).
- **Counterexamples & repair (`Defs.lean`, `Counting.lean`, `Errata.lean`)**: `erratum2_cs_overlap_counterexample`, `erratum2_cs_boundary_counterexample`, and `erratum2_suffix_m_counterexample` witness these discrepancies on concrete instances. `countSuffixesDP` places $c = 0$ before $m = 0$, includes $0 \le q < \sigma$, transitions at $q = \sigma$ to `countSuffixesDP σ 0 (m + 1) c`, and `card_suffixSet_eq_countSuffixesFromPrefix` proves exact equality with $|\mathcal{S}(v)|$.

### 3. Ranking Branch Formula $|\mathcal{R}(i)|$ and Rank Indexing Base (Section 4, Theorem 3, lines 406–417)

- **Compiled statement**: Lines 406–416 state
  $$|\mathcal{R}(i)| = \sum_{x \in [1, w[i + 1] - 1]} \begin{cases} \mathrm{CS}(\Delta(w, A_\ell, i) + 1, m[i], k + 1 - \ell) & x \in l[i] \\ \mathrm{CS}(\Delta(w, A_\ell, i), m[i] - 1, k + 1 - \ell) & x \notin l[i] \end{cases}$$
  and $\mathrm{rank}(w) = \sum_{i \in [0, n - 1]} |\mathcal{R}(i)|$.
- **Discrepancies**:
  1. When $x \in l[i]$, $x$ has already appeared in the current incomplete arch, so appending $x$ keeps $q = \Delta(w, A_\ell, i)$ unchanged and consumes one free symbol ($m \mapsto m - 1$); conversely, when $x \notin l[i]$, $x$ is a new symbol in the current arch, so $q \mapsto \Delta(w, A_\ell, i) + 1$ and $m$ is unchanged. Lines 408–409 swap the two branches.
  2. Lines 376, 400, and 408–409 use 1-based $\ell \in [1, k]$ via $A_\ell \le i < A_{\ell+1}$ with remaining arch count $k + 1 - \ell$, whereas the proof at lines 426 & 429 drops $+ 1$ and writes $k - \ell$ (which applies only to the 0-based count of completed arches); furthermore, $m[i]$ in line 380 counts free symbols in the suffix of $w$ rather than $n - (i + (\sigma - q') + \sigma(c - 1))$ for the modified prefix $w[1, i] x$.
  3. Line 416 sums $|\mathcal{R}(i)|$ to produce a $0$-based rank (in $\{0, \dots, |\mathcal{U}(n, k, \sigma)| - 1\}$), whereas Section 5 (lines 454 and 470) indexes ranks from $1$ to $|\mathcal{U}(n, k, \sigma)|$.
- **Counterexample & repair (`Errata.lean`, `LinearAlgorithms.lean`, `Ranking.lean`)**: `erratum3_ranking_branch_counterexample` and `erratum3_rank_index_shift_counterexample` witness both discrepancies in $\mathcal{U}(5, 2, 2)$ (using 1-based $\ell = 2$ since $A_2 = 3 \le 3 < 5 = A_3$), and `rankElem_universalWords_eq`, `rankElem_universalWords_eq_of_isWordOver`, and `ranking_wordRAM` establish the exact $1$-based rank formula and Word-RAM algorithm.

### 4. Unranking Strict-Inequality Stopping Condition (Section 5, Theorem 4, lines 443–444)

- **Compiled statement**: Lines 443–444 state that $x$ is incremented until the cumulative number of words with prefix smaller than or equal to $w[1, j - 1] x$ is strictly greater than $i$, and then $w[j]$ is set to $x - 1$.
- **Note**: For $1$-based rank $i \in [1, |\mathcal{U}(n, k, \sigma)|]$, each symbol $x \in [1, \sigma]$ owns the half-open rank interval $(C_{x-1}, C_x]$ where $C_x = \sum_{y = 1}^x |\mathcal{S}(w[1, j - 1] y)|$ (as correctly written in the proof at lines 455 and 462). Stopping when $C_x > i$ and returning $x - 1$ fails when $i = |\mathcal{U}(n, k, \sigma)|$ (since $C_\sigma = i$ is never strictly greater than $i$, so the loop exhausts $\Sigma$) and returns $x - 1 = 0 \notin \Sigma$ whenever $i \le C_1$ (e.g. at $i = 1$).
- **Counterexample & repair (`Errata.lean`, `LinearAlgorithms.lean`, `Unranking.lean`)**: `erratum4_unranking_prose_counterexample` demonstrates failure at $i = 2$ in $\mathcal{U}(2, 1, 2) = \{[1, 2], [2, 1]\}$, while `unrankElem_universalWords_eq` and `unranking_wordRAM` formalize the repaired weak-inequality rule $i \le C_x$ returning $x$.

## Source & Attribution

- **Title**: *Ranking and Unranking k-subsequence universal words*
- **Author(s)**: Duncan Adamson
- **Copyright**: Copyright © 2023 Duncan Adamson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.04583 (`arXiv:2304.04583v1`); arXiv cs.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- All definitions, combinatorial identities, lexicographic ranking/unranking formulas, bounded-word RAM programs, and asymptotic step-count bounds in Sections 1–5 of `main_DAC.tex` (`arXiv:2304.04583v1`) are formalized with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- Reusable $k$-subsequence universality, arch, and Hebrard arch-factorisation theory over arbitrary finite alphabets is developed in `PaperLib.Combinatorics.Words.SubsequenceUniversal` (`PaperLib/Combinatorics/Words/SubsequenceUniversal.lean`), paired with `PaperLib.Combinatorics.Words.Unranking` for finite-set 1-based lexicographic ranking/unranking and `TauCeti.WordRAM` (`PaperLib.Combinatorics.Network.ArborescencePacking.Defs`) for bounded-word RAM execution.
- Four statement discrepancies in the source preprint (zero-subsequence universal word count, the suffix-counting recurrence $\mathrm{CS}(q, m, c)$ and free-symbol parameter, the ranking branch formula $|\mathcal{R}(i)|$ and rank base, and the unranking strict-inequality stopping condition) are documented with compiling counterexamples and amended statements in `## Formalization Notes` and `Papers/arxiv-2304.04583/Errata.lean`.

## Module Map

- `Papers/arxiv_2304_04583/`: Root export module importing all paper components.
- `Papers/arxiv-2304.04583/Defs.lean`: Alphabet $\Sigma = \{1, \dots, \sigma\}$, fixed-length word sets $\Sigma^n$, $k$-subsequence universality $\mathcal{U}(n, k, \sigma)$ (Definition 1), arches (Definition 2), greedy arch factorisation (Definition 3, Theorem 1), universal subsequence indices, free symbol counts, factor distinct-symbol counts $\Delta(w, i, j)$ (Lemma 1), Figure 1 arch-factorisation examples, and the repaired suffix-counting recurrence `countSuffixesDP`.
- `Papers/arxiv-2304.04583/Counting.lean`: Exact combinatorial counts for $0$-subsequence universal words, non-$1$-universal words (repaired Lemma 2), $1$-subsequence universal words (Corollary 1), length-$n$ arches (Corollary 2), prefix-conditioned suffix sets $\mathcal{S}(v)$ (Lemma 3), and $|\mathcal{U}(n, k, \sigma)| = \mathrm{CS}(0, n - k\sigma, k) = \sigma\,\mathrm{CS}(1, n - k\sigma, k)$ (Theorem 2).
- `Papers/arxiv-2304.04583/WordRAM.lean`: Word-size bit-width bound $O(n \log \sigma)$ (`clog_wordSizeBound_le`), structured imperative statement combinators over `TauCeti.WordRAM`, Section 4 arch-prefix universality characterizations, and the $O(1)$-step streaming arch transition gadget `archStepStmt`.
- `Papers/arxiv-2304.04583/LinearAlgorithms.lean`: Closed-form state-based prefix counts, 1-based lexicographic rank/unrank theorems (`rankElem_universalWords_eq`, `unrankElem_universalWords_eq`), and $O(n)$-step Word-RAM programs for arch factorisation (Theorem 1) and distinct-symbol prefix tables (Lemma 1, Observation 1).
- `Papers/arxiv-2304.04583/DPTable.lean`: Row-major DP indexing `tableAddr`, `countingWordBound`, and reusable `countSuffixesTableStmt` Word-RAM DP table builder subroutine (Lemma 4).
- `Papers/arxiv-2304.04583/Lookup.lean`: Standalone Word-RAM DP builder `countSuffixesTableProgram` (Lemma 4) and counting algorithm `countingProgram` (Theorem 2), Section 2 order and arch-index characterizations (`lex_iff_exists_prefix_eq`, `universalityIndex`, `archUniversalIndices_spec` for Definition 2), `fullWordBound` ($O(n \log \sigma)$ bit-width), and the $O(1)$-step DP lookup gadget `evalNextSuffixCountStmt`.
- `Papers/arxiv-2304.04583/Ranking.lean`: Position-by-position rank decomposition generalized to all $w \in \Sigma^n$ (`rankingPosSet`, `rankElem_universalWords_eq_of_isWordOver`, `rankElem_universalWords_le_pow`), $O(n\sigma)$ table-based ranking `rankingFromTableStmt`, and standalone $O(nk\sigma)$ Word-RAM ranking program `rankingProgram` (Section 4, Theorem 3, lines 419–421).
- `Papers/arxiv-2304.04583/Unranking.lean`: Prefix-rank interval decomposition, $O(n\sigma)$ table-based unranking `unrankingFromTableStmt`, standalone $O(nk\sigma + n\sigma)$ Word-RAM unranking program `unrankingProgram` (Theorem 4), reusable `whileLt_trace` loop-trace combinator, and lexicographic enumeration program `enumerationProgram` (Section 5, Corollary 3, lines 465–467, verified $O(n\sigma)$ delay after $O(nk\sigma)$ preprocessing).
- `Papers/arxiv-2304.04583/Errata.lean`: Compiling counterexamples and adjusted formulations for the four discrepancies catalogued in `## Formalization Notes`.
