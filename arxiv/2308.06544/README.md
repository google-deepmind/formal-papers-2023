# Formalization of `arXiv:2308.06544v1`: Greedily-Defined Integer Recurrences via Automata Theory

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of Jeffrey Shallit's paper *Proving properties of
some greedily-defined integer recurrences via automata theory* (`arXiv:2308.06544v1`), verified
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). All declarations in
`Papers/arxiv_2308_06544/` reside inside `namespace Papers.arxiv_2308_06544` and are exported
through `Papers/arxiv_2308_06544/`.

## Source & Attribution

- **Title**: *Proving properties of some greedily-defined integer recurrences via automata theory*
- **Author(s)**: Jeffrey Shallit
- **Copyright**: Copyright © 2024 Jeffrey Shallit (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.06544 (`arXiv:2308.06544v1`); DOI: https://doi.org/10.1016/j.tcs.2023.114363; Theoretical Computer Science
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All definitions, propositions, theorems, corollaries, remarks, tables, and automata in the compiled
source `venkat2.tex` (`arXiv:2308.06544v1`) are formalized under
standard Lean axioms:

1. **Genuine Greedy and Mutual Recurrences**:
   - Venkatachala's sequence `venkatachalaF` (`OEIS A019444`) and mean sequence `venkatachalaH`
     (`OEIS A019446`), together with Neretin's greedy distinct-differences sequence `neretinF`
     (Remark 1).
   - Avdispahić and Zejnulahi's greedy sequence `azZ` (`OEIS A340510`) and quotient sequence `azM`
     (`OEIS A005379`).
   - Hofstadter's coupled married sequences `hofstadterA` (`OEIS A005378`) and `hofstadterB`
     (`OEIS A005379`), defined directly from the mutual recurrence `b(n) = n - a(b(n - 1))`,
     `a(n) = n - b(a(n - 1))` with non-truncation guards and exact `ℤ`-cast recurrence identities.
   - Avdispahić's parameterized greedy family `paramGreedySeq k n` (`A_k(n)` for `k ≥ -1`) and
     Quet's sequence `quetA` (`OEIS A125147`, shifted) with mean sequence `quetB`.
2. **Main Theorems and Closed Forms**:
   - **Theorem 2 `(a)`–`(q)`** (`Venkatachala.lean`): monotonicity, step dichotomy, involutivity
     `venkatachalaF (venkatachalaF n) = n`, golden-ratio floor formula for `venkatachalaH`,
     surjectivity, injectivity, bundled permutation `venkatachalaFPerm`, and non-adjacency laws.
   - **Remark 1** (`Venkatachala.lean`): pointwise equality `neretinF n = venkatachalaF n` for
     `n ≥ 1` and global lexicographic minimality among positive sequences with distinct values and
     distinct differences `g(i) - i`.
   - **Theorem 3 `(a)`–`(h)`** (`AvdispahicZejnulahi.lean`): Fibonacci and shifted-Fibonacci
     evaluations, lower and upper golden-ratio Wythoff formulas (in both `ℕ`-floor and `ℤ`-floor
     forms), greedy step dichotomy, and bijectivity (`azZPerm`), with boundary counterexamples
     accounting for the one-step Fibonacci index shift documented in `## Formalization Notes`.
   - **Theorem 4 & Corollary 5** (`Venkatachala.lean`): exact two-branch golden-ratio Beatty formula
     and linear bounds for `venkatachalaF` (in both `ℕ` and `ℤ` forms).
   - **Theorem 6 & Remark 7** (`SequenceComparison.lean`, `SequenceComparisonAutomata.lean`):
     four-value relation `azZ n ∈ {f(n), f(n) + n, f(n) + 1, f(n) - n}`, closed-form Fibonacci and
     Wythoff characterizations of all four index sets, explicit minimal `4`-, `5`-, `7`-, and
     `9`-state incomplete unary Zeckendorf DFAs (`5`-, `6`-, `8`-, and `10`-state complete DFAs)
     with regularity proofs, and Myhill–Nerode lower-bound counterexamples refuting the `6`-state
     claim for Case 3 (`## Formalization Notes` §5).
   - **Section 1, Section 6.1 & Theorem 8** (`HofstadterMarried.lean`, `SequenceComparison.lean`):
     Stoll's closed-form formulas for `hofstadterA` and `hofstadterB` via Fibonacci indicator
     corrections `stollEps1` and `stollEps2`, pointwise equality `azM = hofstadterB`, and equality
     of their synchronized automata `azMpDFA = hofstadterHbDFA`.
   - **Theorems 9 & 10** (`QuetSequence.lean`): bijectivity of Quet's sequence `quetA`
     (`quetAPerm : Equiv.Perm ℕ`) and the identity `quetB n = hofstadterA (n - 2) + 2` for `n ≥ 2`.
3. **Synchronized Fibonacci Automata and Initial Tables**:
   - Explicit `Automata.PartialFinDFA (Bool × Bool)` models and full correctness proofs
     (`Automata.PartialFinDFA.ComputesZeckendorfFun`) for all eight Walnut automata in
     Figures 1–7: `venkatachalaFpDFA` (`8` states), `venkatachalaHpDFA` (`8` states),
     `azZpDFA` (`18` states), `azMpDFA` (`8` states), `hofstadterHaDFA` (`11` states),
     `hofstadterHbDFA` (`8` states), `quetADFA` (`29` states), and `quetBDFA` (`17` states), plus
     verified initial-value tables matching Tables 1, 2, 3, 4, and 5.

## Shared `PaperLib` Prerequisites

Paper-independent foundations used across these modules live in concrete `PaperLib` leaf modules:

- `PaperLib.Data.Nat.Zeckendorf`: canonical Zeckendorf representations `Nat.zeckendorf` and
  Fibonacci shift `Nat.fibSuccShift`.
- `PaperLib.NumberTheory.Beatty.Basic`, `PaperLib.NumberTheory.Beatty.Wythoff`, and
  `PaperLib.NumberTheory.Beatty.Zeckendorf`: Beatty sequences `Beatty.natSeq`, inverse Fibonacci
  shift `Nat.fibPredShift`, and golden-ratio Wythoff–Zeckendorf identities linking `⌊n φ⌋₊`,
  `⌊n φ^2⌋₊`, and Zeckendorf digit endings.
- `PaperLib.Computability.Automata.Recognisable` and
  `PaperLib.Computability.Automata.Synchronized`: finite deterministic and incomplete automata
  (`FinDFA`, `Automata.PartialFinDFA`), parallel most-significant-digit Zeckendorf encodings
  (`Nat.zeckendorfPairWord`), and invariant-based verification
  (`Automata.PartialFinDFA.computesZeckendorfFun_of_cert_of_invariant`).

## Module Map

| File | Paper Sections | Highlights |
| :--- | :--- | :--- |
| `Venkatachala.lean` | Sections 1–3; Section 5 (Thm. 4, Cor. 5) | `venkatachalaF`, `venkatachalaH`, `neretinF`, Thm. 2 `(a)`–`(q)`, `venkatachalaFpDFA`, `venkatachalaHpDFA` |
| `AvdispahicZejnulahi.lean` | Section 1; Section 4 (Thm. 3) | `azZ`, `azM`, Thm. 3 `(a)`–`(h)`, `azZPerm`, `azZpDFA`, `azMpDFA`, Table 2 |
| `HofstadterMarried.lean` | Section 6.1 (Thm. 8) | `hofstadterA`, `hofstadterB`, `stollEps1`, `stollEps2`, `hofstadterHaDFA`, `hofstadterHbDFA`, Table 3 |
| `SequenceComparison.lean` | Section 1; Section 5 (Thm. 6, Rem. 7); Section 6.1 | `azM_eq_hofstadterB`, `azMpDFA_eq_hofstadterHbDFA`, `azZ_eq_or_venkatachalaF`, four-branch characterizations |
| `SequenceComparisonAutomata.lean` | Section 5 (Remark 7) | `4`-, `5`-, `7`-, and `9`-state unary Zeckendorf DFAs, `isRegular_accepts_*`, Case 3 lower bounds |
| `QuetSequence.lean` | Sections 6.2–6.3 (Thms. 9, 10) | `quetA`, `quetB`, `paramGreedySeq`, Tables 4–5, `quetA_bijective`, Thm. 10 |
| `QuetAutomata.lean` | Section 6.2 (Figs. 6, 7) | `29`-state `quetADFA` (`queta.pdf`) and `17`-state `quetBDFA` (`quetb.pdf`) correctness theorems |

## Formalization Notes

This section records five typographical, indexing, and automaton-state-count discrepancies
encountered while formalizing the compiled TeX source `venkat2.tex`
of Jeffrey Shallit, *Proving properties of some greedily-defined integer recurrences via automata
theory* (`arXiv:2308.06544v1`). None of these items affects the validity of the paper's main
results; each is accompanied by a compiling counterexample to the literal text and the corresponding
repaired statement inside `namespace Papers.arxiv_2308_06544`.

### 1. Transposed `f'` and `h'` in Prose Display (`Section 2`, `venkat2.tex:297`)

- **Compiled source (`venkat2.tex`, line 297, `arXiv:2308.06544v1`)**: In verifying Eq. (1)
  (line 262: `(n+1) h'(n+1) - n h'(n) = f'(n+1)`, written on line 267 as
  `(n+1) h'(n+1) - n h'(n) - f'(n+1)`), line 297 writes
  `$(n+1) f'(n+1) - nf'(n) - h'(n+1)$`, transposing `f'` and `h'`.
- **Counterexample**: Since `f' = f` and `h' = h`, evaluating the transposed expression at `n = 1`
  yields `2 * f(2) - 1 * f(1) - h(2) = 2 * 3 - 1 - 2 = 3 ≠ 0`, proved in
  `Papers.arxiv_2308_06544.two_mul_venkatachalaF_sub_counterexample` (`Venkatachala.lean`).
- **Formalization**: The intended telescoping identity `(n + 1) * h(n + 1) - n * h(n) = f(n + 1)`
  (Eq. (1)) and sum identity `n * h(n) = ∑_{1 ≤ i ≤ n} f(i)` (Eq. (2), line 305) are
  proved in `venkatachalaF_succ_eq_sub`, `venkatachalaF_succ_intCast_eq_sub`, and
  `mul_venkatachalaH` (`Venkatachala.lean`).

### 2. One-Step Fibonacci Index Shift in Theorem 3 `(a)`, `(b)`, `(d)` (`Section 4`, `venkat2.tex:467–476`)

- **Compiled source (`venkat2.tex`, lines 193 and 467–476, `arXiv:2308.06544v1`)**: Section 2
  (line 193) adopts the Fibonacci indexing `F_0 = 0, F_1 = 1, F_n = F_{n-1} + F_{n-2}` (matching
  `Nat.fib`), whereas Avdispahić and Zejnulahi (*Math. Inequal. Appl.*, 2020) index Fibonacci
  numbers starting from `f_1 = 1, f_2 = 2` (`f_k = F_{k+1}`). Restating their bounds `k ≥ 2`,
  `k ≥ 4`, and `i > 2` directly in terms of `F_k` shifts the lower boundary by one index in parts
  `(a)`, `(b)`, and `(d)` (whereas the Walnut proof queries on lines 491–496 test the intended
  value conditions `x >= 2`, `y >= 5`, and `~$isfib(n)`):
  1. **Part `(a)` (line 467)** writes: if `n = F_k` for `k ≥ 2`, then `z(n) = F_{k+1}`. At `k = 2`,
     `F_2 = 1` and `z(F_2) = z(1) = 1 ≠ 2 = F_3`
     (`Papers.arxiv_2308_06544.azZ_fib_two_counterexample`).
  2. **Part `(b)` (line 468)** writes: if `n = F_k - 1` for `k ≥ 4`, then `z(n) = F_{k-1} - 1`. At
     `k = 4`, `F_4 - 1 = 2` and `z(2) = 3 ≠ 1 = F_3 - 1`
     (`Papers.arxiv_2308_06544.azZ_fib_four_sub_one_counterexample`).
  3. **Part `(d)` (lines 474–476)** writes: if `n = ⌊k τ⌋`, `n ≠ F_i` for `i > 2`, and
     `n ≠ F_i - 1` for `i > 4`, then `z(n) = ⌊k τ^2⌋`. At `k = 1`, `n = ⌊1 · τ⌋ = 1 = F_2` avoids
     `F_i` for all `i > 2` (`F_i ≥ 2`) and `F_i - 1` for all `i > 4` (`F_i - 1 ≥ 4`), yet
     `z(1) = 1 ≠ 2 = ⌊1 · τ^2⌋`
     (`Papers.arxiv_2308_06544.azZ_floor_goldenRatio_one_counterexample`).
- **Formalization**: In `AvdispahicZejnulahi.lean`, `azZ_fib` proves part `(a)` for all `k ≥ 3`
  (matching `F_k ≥ 2`), `azZ_fib_sub_one` proves part `(b)` for all `k ≥ 5` (matching `F_k ≥ 5`),
  and `azZ_of_eq_floor_goldenRatio` / `azZ_intCast_of_eq_intFloor_goldenRatio` prove part `(d)`
  under `∀ i ≥ 2, n ≠ Nat.fib i` (matching `~$isfib(n)` on line 495).

### 3. Summand Index and Modulus in the Parameterized Family `A_k` (`Section 6.2`, `venkat2.tex:654–657`)

- **Compiled source (`venkat2.tex`, lines 654–657, `arXiv:2308.06544v1`)**: For `k ≥ -1`, lines
  654–657 set `A_k(n) = n` for `0 ≤ n ≤ k`, and for `n ≥ k` define `A_k(n+1)` as the least natural
  number outside `{A_k(0), ..., A_k(n)}` satisfying
  `$\sum_{k+1 \leq i \leq n+1} A_k(n) \equiv 0 \pmod{n+k}$`. Here the summand writes `A_k(n)` in
  place of `A_k(i)` and the modulus writes `n + k` in place of `(n + 1) + k` at index `m = n + 1`
  (with initial values `A_{-1}(0) = 0, A_{-1}(1) = 1` when `k = -1`, where modulus `(0 + 1) - 1 = 0`
  at `m = 1` is replaced by starting the greedy congruence at `m = 2` with modulus `m - 1`).
- **Counterexample**: At `k = 0, n = 1` (computing `A_0(2)`), the literal modulus `n + k = 1` holds
  for every candidate, so the least unused natural number outside `{A_0(0), A_0(1)} = {0, 1}` is
  `2 ≠ 3 = venkatachalaF 2`, which disagrees with both `A_0(n) = f(n)` (line 678) and Table 4
  (line 667). This is verified in
  `Papers.arxiv_2308_06544.paramGreedySeq_literal_modulus_counterexample` (`QuetSequence.lean`).
- **Formalization**: `Papers.arxiv_2308_06544.paramGreedySeq` (`QuetSequence.lean`) sums
  `A_k(i)` over `k + 1 ≤ i ≤ m` modulo `m + k` at step `m > max(k, 0)` (with `A_{-1}(0) = 0`,
  `A_{-1}(1) = 1` at `k = -1`), recovering `paramGreedySeq_neg_one_eq_quetA`,
  `paramGreedySeq_zero_eq_venkatachalaF`, `paramGreedySeq_one_eq_azZ`, and all six rows of Table 4
  (`paramGreedySeq_table6_neg_one` through `paramGreedySeq_table6_four`).

### 4. Upper Summation Limit in Eq. (3) for `B_{-1}` (`Section 6.2`, `venkat2.tex:693`)

- **Compiled source (`venkat2.tex`, line 693, `arXiv:2308.06544v1`)**: Eq. (3) writes
  `$B_{-1}(n+1) = \frac{1}{n} \left(\sum_{0 \leq i \leq n} A_{-1}(i)\right)$`
  for `n ≥ 1`, with upper summation limit `n` instead of `n + 1`.
- **Counterexample**: Since `A_{-1}(0) = 0, A_{-1}(1) = 1, A_{-1}(2) = 2`, at `n = 2` the sum
  `∑_{0 ≤ i ≤ 2} A_{-1}(i) = 3` is not divisible by `2`, and at `n = 1` the quotient
  `(∑_{0 ≤ i ≤ 1} A_{-1}(i)) / 1 = 1` disagrees with `B_{-1}(2) = 3` in Table 5 (line 704) and
  with the telescoping identity on line 742
  (`A'_{-1}(n+3) = (n+2) B'_{-1}(n+3) - (n+1) B'_{-1}(n+2)`). Both facts are proved in
  `Papers.arxiv_2308_06544.quetB_literal_sum_counterexample` (`QuetSequence.lean`).
- **Formalization**: `Papers.arxiv_2308_06544.quetB` defines `B_{-1}(n + 1)` using the sum over
  `0 ≤ i ≤ n + 1` (`quetB m = (∑_{0 ≤ i ≤ m} quetA i) / (m - 1)` for `m ≥ 2`), matching Table 5
  (`quetB_table7_values`), line 742 (`quetA_add_three_eq_sub`), Figure 7
  (`computesZeckendorfFun_quetBDFA`), and Theorem 10 (`quetB_eq_hofstadterA_sub_two_add_two`).

### 5. Minimal Automaton State Counts in Remark 7 (`Section 5`, `venkat2.tex:551–556`)

- **Compiled source (`venkat2.tex`, lines 553–556, `arXiv:2308.06544v1`)**: Remark 7 asserts that the
  sets of `n` satisfying `z(n) = f(n)`, `z(n) = f(n) + n`, `z(n) = f(n) + 1`, and `z(n) = f(n) - n`
  are accepted by automata of **`7`, `5`, `6`, and `9` states**, respectively.
- **Discrepancy and lower-bound counterexample**: By Myhill–Nerode minimization, the minimal
  `(live incomplete PartialFinDFA, complete FinDFA)` state counts for these four MSD Zeckendorf
  languages (identical both for all valid Zeckendorf words `{w | w.IsZeckendorfWord ∧ P w.fibEval}`
  and for canonical leading-`1` words `{zeckendorfDigits n | P n}`) are **`(4, 5)`, `(5, 6)`,
  `(7, 8)`, and `(9, 10)`**:
  - Case 1 (`z(n) = f(n)`) requires only `4` live (`5` complete) states (`azEqVenkatachalaDFA`).
  - Case 3 (`z(n) = f(n) + 1`) admits **no** `6`-state automaton: the seven prefixes `[]`, `[true]`,
    `[true, false]`, `[true, false, false]`, `[true, false, false, false]`,
    `[true, false, false, true]`, and `[true, false, false, false, true]` (evaluating to
    `0, 1, 2, 3, 5, 6, 9`) all extend to accepting words and are pairwise distinguished in both
    languages by suffixes from `{[], [false, true], [true, false, true], [false, false, true],
    [false, false, false, true]}`. Thus any incomplete `PartialFinDFA Bool` requires at least `7`
    live states (both on all valid Zeckendorf words and on canonical leading-`1` representations) and
    any complete `FinDFA Bool` requires at least `8` states.
  This is proved in `Papers.arxiv_2308_06544.no_partialFinDFA_le_six_azEqVenkatachalaAddOne`,
  `Papers.arxiv_2308_06544.no_partialFinDFA_le_six_canon_azEqVenkatachalaAddOne`, and
  `Papers.arxiv_2308_06544.no_finDFA_le_seven_azEqVenkatachalaAddOne`
  (`SequenceComparisonAutomata.lean`).
- **Formalization**: `SequenceComparisonAutomata.lean` constructs minimal live incomplete automata
  (`Automata.PartialFinDFA Bool`) of `4`, `5`, `7`, and `9` states (`5`, `6`, `8`, and `10`
  complete states via `.toFinDFA`) and proves their exact acceptance languages and regularity.
