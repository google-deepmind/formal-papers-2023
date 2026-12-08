# GM-Rule and Its Applications to Impartial Games

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization (under standard Lean axioms: `propext`, `Classical.choice`, `Quot.sound`) of Vladimir Gurvich and Mariya Naumova, *"GM-rule and its applications to impartial games"* (`arXiv:2311.03257v1`, 2023-11-06).

## Formalization Notes

The notes below record statement discrepancies identified while formalizing Vladimir Gurvich and Mariya Naumova, *"GM-rule and its applications to impartial games"*, `arXiv:2311.03257` (`arXiv:2311.03257v1`, 2023-11-06; `main.tex`). Every item below affects the compiled text prior to `\end{document}` under the paper's standing assumptions (`n ≥ 1`, `ℓ ≥ 2`, monotone `x`, and `HasMultipleOf ℓ x` except in Remark 1 where multiple-free vectors are explicitly discussed) and is paired with a compiling counterexample and a sharp amended theorem in `namespace Papers.arxiv_2311_03257`.

---

### 1. Remark 1 (`main.tex` lines 212–227): Fallback Dimension Guard `2 ≤ n` and Predecessors for `ℓ ≥ 3`

- **Source statement (`arXiv:2311.03257v1`, `main.tex` lines 212–227)**: Discussing monotone vectors `x` with no entry divisible by `ℓ`, Remark 1 proposes either keeping `x_n` or reducing each entry by `1`, stating (`main.tex` lines 217–222): *"In any case, such vector `x` is irreturnable, since, obviously, no GM-move can enter it. Furthermore, after at most `ℓ - 1` GM-moves from `x` the GM-sequence `S(x)` comes to a vector `x'` that has an enty [sic] which is a multiple of `ℓ`."*
- **Note**:
  1. Under the fallback rule that keeps `x_n` unchanged (`gmMove ℓ`), reaching an entry divisible by `ℓ` within `ℓ - 1` moves and forward irreturnability both require `2 ≤ n`: when `n = 1` and `ℓ = 2`, `x = (1)` keeps its unique coordinate at every step (`gmSeq 2 ![1] k = ![1]` for all `k`). By contrast, the reduce-all fallback (`gmMoveReduceAll ℓ`) reaches a multiple of `ℓ` within `ℓ - 1` moves and is forward-irreturnable for all `n ≥ 1`.
  2. Regarding *"no GM-move can enter it"*: no move from a vector already containing a multiple of `ℓ` can ever produce a multiple-free vector (`not_gmMove_eq_of_hasMultipleOf`, `not_gmMoveReduceAll_eq_of_hasMultipleOf`), and at `ℓ = 2` no move from *any* vector `y` can enter a multiple-free vector `x` (`not_gmMove_two_eq_of_not_hasMultipleOf` for `2 ≤ n`, `not_gmMoveReduceAll_two_eq_of_not_hasMultipleOf` for `1 ≤ n`). For `ℓ ≥ 3`, however, a fallback step from another multiple-free monotone vector `y` can enter `x` (e.g., at `n = 2, ℓ = 3`, `gmMove 3 ![2, 4] = ![1, 4]` and `gmMoveReduceAll 3 ![2, 5] = ![1, 4]`).
- **Lean counterexamples**: `Papers.arxiv_2311_03257.remark1_keep_last_n_eq_one_counterexample` and `Papers.arxiv_2311_03257.remark1_predecessor_ell_three_counterexample` (`Papers/arxiv-2311.03257/Basic.lean`).
- **Amended Lean theorems**: `exists_le_pred_hasMultipleOf_gmSeq`, `exists_le_pred_hasMultipleOf_gmMoveReduceAll`, `gmSeq_ne_self_of_two_le`, `iterate_gmMoveReduceAll_ne_self`, `not_gmMove_eq_of_hasMultipleOf`, `not_gmMove_two_eq_of_not_hasMultipleOf`, and `not_gmMoveReduceAll_two_eq_of_not_hasMultipleOf` (`Papers/arxiv-2311.03257/Basic.lean`).

---

### 2. Theorem 1(2) (`main.tex` lines 400–406, 420–423): Common Period `n * ℓ` vs. Minimal Period

- **Source statement (`arXiv:2311.03257v1`, `main.tex` lines 400–403 and 420–423)**: When introducing periodic words in `{s, r}`, lines 400–403 specify *"By default we assume that `p` is minimal. Any interval `P` of `p` successive symbols will be called a period. We will say that `p = |P|` is its length"*, and Theorem 1(2) states that *"All infinite words `W_i, i ∈ [n],` are equivalent and periodic; their common period `P` is of length `p = n ℓ`."*
- **Note**: Under `vecRange x ≤ ℓ`, `n * ℓ` is always a common period of every column word `W_i`, and every window of length `n * ℓ` contains `ℓ` occurrences of `s` and `(n - 1) * ℓ` occurrences of `r`; however, the common **minimal** period divides `n * ℓ` and can be strictly smaller than `n * ℓ`. For instance, in the paper's Section 2.5 trajectory at `n = 5, ℓ = 2`, the state `x^5 = (14, 14, 15, 15, 16)` has period word `W(P) = (s, r^4, s, r^4)` of minimal period `5 < 10 = 5 * 2`.
- **Lean counterexample**: `Papers.arxiv_2311_03257.theorem1_part2_minWordPeriod_lt_period_counterexample` (`Papers/arxiv-2311.03257/MainTheorem.lean`) on `halfPeriodVec = ![14, 14, 15, 15, 16]` (`n = 5, ℓ = 2`).
- **Amended Lean theorems**: `isWordPeriodicWith_gmWord`, `areWordsEquivalentAt_gmWord`, `minWordPeriod_gmWord_eq`, `minWordPeriod_gmWord_dvd`, `areWordsEquivalentAt_minWordPeriod_gmWord`, `count_s_wordWindow_gmWord`, and `count_r_wordWindow_gmWord` (`Papers/arxiv-2311.03257/MainTheorem.lean`).

---

### 3. Theorem 1(3) (`main.tex` lines 425–426): Initial Prefix `r`-Runs vs. Internal/Periodic `r`-Runs

- **Source statement (`arXiv:2311.03257v1`, `main.tex` lines 425–426)**: *"The length of a maximal sequence of successive `r`'s in `W_i` is a multiple of `ℓ`."*
- **Note**: In the one-sided infinite word `W_i = (l(i, j))_{j ≥ 0}`, any maximal run of `r`'s bounded on both sides by `s` (as well as any maximal run of `r`'s inside an `n * ℓ` period window anchored at an occurrence of `s`) has length divisible by `ℓ`. However, an **initial prefix** run of `r`'s starting at `j = 0` — before coordinate `i` has first served as pivot — can have length not divisible by `ℓ`. In Table 1, subtable 1 (`main.tex` lines 496–498, `x^0 = (15, 15, 17, 18)` with `n = 4, ℓ = 3`), the third coordinate (`2 : Fin 4` in `0`-based indexing) begins with `r, r, s`, a maximal initial `r`-run of length `2`, which is not a multiple of `3`.
- **Lean counterexample**: `Papers.arxiv_2311_03257.theorem1_part3_initial_r_run_counterexample` (`Papers/arxiv-2311.03257/MainTheorem.lean`) on `benchmarkVec = ![15, 15, 17, 18]` (`n = 4, ℓ = 3`).
- **Amended Lean theorems**: `ell_dvd_internalRRun_gmWord` and `ell_dvd_rRun_in_anchored_periodWindow` (`Papers/arxiv-2311.03257/MainTheorem.lean`).

---

### 4. Theorem 1(4) (`main.tex` lines 428–430, 439–442): Boundary Case `n = 1`

- **Source statement (`arXiv:2311.03257v1`, `main.tex` lines 428–430 and 439–442)**: Theorem 1(4) states *"The length of a maximal sequence of successive `s`' in `W_i` is at most `ℓ`"*, and line 439 remarks *"Note that Theorem 1 holds even for `n = 1`."*
- **Note**: When `n = 1`, the unique coordinate is pivotal at every step `j ≥ 0`, so `W_1 = (s, s, s, …)` consists entirely of `s` symbols and has arbitrarily long contiguous `s`-runs exceeding `ℓ`. For all `n ≥ 2`, the Left Shift Lemma moves the pivot cyclically by `-1 mod n` (which has no fixed points for `n ≥ 2`), ensuring that every contiguous run of `s`'s in `W_i` has length at most `ℓ`.
- **Lean counterexample**: `Papers.arxiv_2311_03257.theorem1_part4_n_eq_one_counterexample` (`Papers/arxiv-2311.03257/MainTheorem.lean`) on `![0] : Fin 1 → ℤ` (`n = 1, ℓ = 2`).
- **Amended Lean theorem**: `s_run_length_le_ell_of_two_le` (`Papers/arxiv-2311.03257/MainTheorem.lean`).

---

### 5. Table 1 (`main.tex` lines 532 and 563): Single-Cell Typographical Slips in Subtables 2 and 3

- **Source statements (`arXiv:2311.03257v1`, `main.tex` lines 532 and 563)**:
  1. Subtable 2 (`x^0 = (15, 16, 17, 17)`, line 532) prints the eighth row (`x^7`) as `10 & 10 & 12 & 13 & 4`.
  2. Subtable 3 (`x^0 = (15, 17, 17, 18)`, line 563) prints the eleventh row (`x^{10}`) as `9 & 9 & 10 & 10 & 2`.
- **Note**:
  1. In subtable 2, `x^6 = (11, 11, 12, 13)` has pivot `3` (`12`), so `x^7 = (10, 10, 12, 12)` (`13` in column 4 is a single-digit slip; the subsequent rows `x^8 = (9, 9, 11, 12)` through `x^{12} = (6, 7, 8, 8)` in the table match `x^7 = (10, 10, 12, 12)`).
  2. In subtable 3, `x^9 = (9, 9, 11, 11)` has pivot `2` (`9`), so `x^{10} = (8, 9, 10, 10)` (`9` in column 1 is a single-digit slip; the subsequent rows `x^{11} = (7, 9, 9, 9)` and `x^{12} = (6, 8, 8, 9)` match `x^{10} = (8, 9, 10, 10)`).
- **Lean verifications**: `benchmarkVec_period_and_word`, `subtable2Vec_period_and_word`, `subtable3Vec_period_and_word`, and `subtable4Vec_period_and_word` (`Papers/arxiv-2311.03257/MainTheorem.lean`).

---

### 6. Lemma 3 (`main.tex` lines 728–763): Off-by-One Return Row `j + c * ℓ + 1`

- **Source statement (`arXiv:2311.03257v1`, `main.tex` lines 728–733)**: *"Let `i` be the pivot in row `j` but not in row `j + 1`. Then, `i` becomes the pivot again after `c ℓ` GM-moves, that is, in row `j + c ℓ`."*
- **Note**: Because `i` is kept unchanged during the move `x^j → x^{j+1}`, `x_i^{j+1}` is still the same multiple `a * ℓ` and is first decremented during `x^{j+1} → x^{j+2}`. Reaching `(a - c) * ℓ` (`c ≥ 1`) therefore requires `c * ℓ` moves starting from row `j + 1`, so `i` first becomes pivotal again at row `j + c * ℓ + 1` (after `c * ℓ` consecutive `r`'s in rows `j + 1, …, j + c * ℓ`), as calculated in the paper's proof (`main.tex` lines 759–762, writing `x_i^{j + j' + 1} = (a - c) ℓ` with `j' = c ℓ`) and exhibited by the paper's own `n = 5, ℓ = 7` example `(5, 5, 7, 8, 9)` (`main.tex` lines 739–741), where coordinate `3` is pivotal at row `0` and next pivotal at the ninth vector `x^8 = (-3, 0, 0, 1, 4)` (`8 = 0 + 1 * 7 + 1`).
- **Lean counterexample**: `Papers.arxiv_2311_03257.lemma3_row_off_by_one_counterexample` (`Papers/arxiv-2311.03257/MainTheorem.lean`) on `returnExampleVec = ![5, 5, 7, 8, 9]` (`n = 5, ℓ = 7`).
- **Amended Lean theorems**: `exists_c_eq_add_mul_ell_add_one_of_first_return`, `exists_first_return_gmPivot_of_le` (`Papers/arxiv-2311.03257/MainTheorem.lean`), and the unconditional version `exists_first_return_gmPivot` (`Papers/arxiv-2311.03257/Racing.lean`).

---

### 7. Section 2.5 (`main.tex` lines 773–832): Worked Trajectory Values on `x^0 = (16, 17, 20, 20, 21)`

- **Source statements (`arXiv:2311.03257v1`, `main.tex` lines 783–784, 792–793, 802–804)**:
  1. For `ℓ = 2` (lines 783–784): *"respectively, `x^{7+10} = x^{17} = (6, 6, 7, 7, 8)`; `x^5 - x^{17} = (n - 1) ℓ e = 8 e`."*
  2. For `ℓ = 3` (lines 792–793): *"the ranges of vectors `x^j, j ∈ [6]`, are `4, 5, 5, 5, 5, 4`."*
  3. For `ℓ = 4` (lines 802–804): *"`ℓ = 4, N = 1, range(x^1) = range(x^0) = 5 > 4 = ℓ`; `x^2 = (15, 16, 18, 18, 19)` is the first vector of range at most 4."*
- **Note**:
  1. For `ℓ = 2`, `(6, 6, 7, 7, 8)` is `x^{5 + 10} = x^{15}` (satisfying `x^5 - x^{15} = 8 e`), whereas `x^{17} = (4, 5, 5, 6, 6)`.
  2. For `ℓ = 3`, `x^0 = (16, 17, 20, 20, 21)` has pivot `5` (`21 = 7 * 3`), so `x^1 = (15, 16, 19, 19, 21)` has range `21 - 15 = 6` rather than `4` (all `x^1, …, x^6` still have range `> 3`, and `x^7 = (12, 13, 13, 13, 15)` is indeed the first vector of range `≤ 3`).
  3. For `ℓ = 4`, `x^0 = (16, 17, 20, 20, 21)` has pivot `1` (`16 = 4 * 4`), so `x^1 = (16, 16, 19, 19, 20)` already has range `20 - 16 = 4 ≤ 4`; thus the first vector of range at most `4` is `x^1` (`N = 0`), while `x^2 = (15, 16, 18, 18, 19)` and `x^{22} = (-1, 0, 2, 2, 3)` remain related by `x^2 - x^{22} = 16 e`. (All five period words `W(P)` in Section 2.5 match the paper verbatim.)
- **Lean trajectory & period-word verifications**: `sec25Vec_ell_two`, `sec25Vec_ell_three`, `sec25Vec_ell_four`, and `sec25Vec_ell_five_and_seven` (`Papers/arxiv-2311.03257/MainTheorem.lean`).

---

### 8. Section 2.6 (`main.tex` lines 850–853, 896–904): Leader-Join Step Bound and `S_∞` Entry Overshoot

- **Source statement (`arXiv:2311.03257v1`, `main.tex` lines 850–852 and 896–904)**: Lines 850–852 describe *"an algorithm computing `N + 1` and `x^{N+1}` (the first vector of `S_∞`)"*, and lines 896–899 state *"Hence, in `m ℓ ⌊(x_{m+1} - x_m) / ℓ⌋` GM-moves, the distance between them will be at most `ℓ` and in the next `ℓ` GM-moves, entry `m + 1`, perhaps with some others, will join the leaders."* (Line 903 also contains a typographical `≤` for `>` when writing *"the last vector `x^N` such that `range(x^N) ≤ ℓ`, that is, the last vector of `S_0`"*, compare lines 848–849.)
- **Note**:
  1. After `q * (m * ℓ)` moves with `q = ⌊(x_{m+1} - x_m) / ℓ⌋`, the gap `z_{m+1} - z_m` is strictly less than `ℓ`, giving `z_{m+1} - z_1 ≤ 2 * ℓ - 1`. However, while `m ≥ 2` leaders share pivots across `m * ℓ` moves, `z_1` can remain fixed during `ℓ`-move sub-blocks in which coordinate `1` is pivotal, so `z_{m+1} - z_1` need not drop to `≤ ℓ` within `ℓ` moves; instead, coordinate `m + 1` is guaranteed to join the leader set within at most `m * ℓ` moves. On `x^0 = (2, 3, 5, 7)` (`n = 4, ℓ = 3, m = 3, q = 0`), `x^3 = (0, 2, 2, 4)` still has `m = 3` (`range(x^3) = 4 > 3`), and coordinate `4` joins the leaders at move `4 ≤ m * ℓ = 9`.
  2. Furthermore, the leader-block jump of `q * (m * ℓ)` moves can step strictly past the exact first index `N + 1` of `S_∞` (while remaining inside the absorbing tail `S_∞`). On `x^0 = (0, 9)` (`n = 2, ℓ = 3, m = 1, q = 3`), `N + 1 = 6` (`x^6 = (0, 3)`), whereas `q * (m * ℓ) = 9` lands at `x^9 = (0, 0)`. (Using up to `n - 1` leader expansions yields the explicit upper bound `lastLargeRangeStep ℓ x ≤ (n - 1) * (vecRange x).toNat + 2 * n^2 * ℓ`, which is linear in `vecRange x` and `ℓ` for fixed `n` and polynomial in `n, ℓ, vecRange x` jointly.)
- **Lean counterexamples**: `sec26_leader_join_exceeds_ell_steps_counterexample` and `sec26_block_jump_overshoots_entry_counterexample` (`Papers/arxiv-2311.03257/Racing.lean`).
- **Amended Lean theorems**: `gmSeq_mul_leader_block`, `leaderCount_add_one_le_after_block`, `exists_le_vecRange_gmSeq_le`, `existsUnique_lastLargeRangeStep`, and `lastLargeRangeStep_le` (`Papers/arxiv-2311.03257/Racing.lean`).

---

### 9. Section 2.7 (`main.tex` lines 909–935): Finish-Line Dimension Guard `2 ≤ n`, `N_1` vs. `N_2` Branch Swap, and Per-Block Drop `Δ`

- **Source statement (`arXiv:2311.03257v1`, `main.tex` lines 909–935)**: Fixing `0 < d ≤ n` and stopping as soon as at least `d` coordinates become nonpositive, lines 925–934 compare `N_1 = m ℓ ⌊x_d / ℓ⌋` and `N_2 = m ℓ ⌊(x_{m+1} - x_m) / ℓ⌋` and state: *"(j) If `N_1 ≥ N_2`, we compute `x^{N_2}` and proceed further with at most `ℓ` steps to finish the GM-sequence; (jj) If `N_1 < N_2`, we expand the set of leaders and proceed with obtained `m' > m`."* (Line 920 also contains a clerical *"non-negative"* for *"non-positive"*.)
- **Note**:
  1. Reaching `d` nonpositive coordinates from an arbitrary unfinished vector requires `2 ≤ n`: for `n = d = 1` and `ℓ = 2`, `x^0 = (2)` is pivotal at every move (`x^j = (2)` for all `j`) and never becomes nonpositive.
  2. In lines 929–934, the branch inequalities comparing the finish estimate against the catch-up estimate `N_2` are interchanged: when the finish quotient is smaller than the catch-up quotient, finishing occurs before leader expansion, whereas when the catch-up quotient is at most the finish quotient, `N_2` leader-block moves advance toward leader expansion. On `x^0 = (0, 2, 10)` (`n = 3, ℓ = 2, d = 2, m = 2`), `N_1 = 4 < 16 = N_2`, and the GM-sequence finishes at step `2 ≤ N_1` while `x^{N_1} = (-2, 0, 6)` still has leader count `2`.
  3. Over each `m * ℓ` block (before leader expansion), coordinate `x_d` decreases by `Δ = (m - 1) * ℓ` when `d ≤ m` and `Δ = m * ℓ` when `d > m` (rather than `ℓ` per block as in `N_1 = m * ℓ * ⌊x_d / ℓ⌋`, which coincides with `Δ` only when `d ≤ m = 2` or `d > m = 1`), so the safe block count prior to finishing is `q_1 = ⌊(x_d - c - 1) / Δ⌋` (when `Δ > 0`, with the `d = m = 1` case handled by `gmFinishSteps_leader_block_of_one`), and the remaining number of moves after `q_1 * (m * ℓ)` is bounded by `m * ℓ` rather than `ℓ`. On `x^0 = (2, 4, 4, 100)` (`n = 4, ℓ = 2, d = 2, c = 0, m = 3`), `m * ℓ * ⌊x_2 / ℓ⌋ = 12` overshoots `gmFinishSteps 2 2 0 x^0 = 4`, and from `q_1 * (m * ℓ) = 0` the sequence takes `4 > 2 = ℓ` steps (`4 ≤ m * ℓ = 6`) to finish.
- **Lean counterexamples**: `sec27_finish_never_reached_n_eq_one_counterexample`, `sec27_branch_swap_counterexample`, and `sec27_finish_block_drop_and_rem_counterexample` (`Papers/arxiv-2311.03257/Racing.lean`).
- **Amended Lean theorems**: `exists_hasFinishCount_gmSeq`, `gmFinishSteps_period_jump`, `gmFinishSteps_leader_block_dichotomy`, and `gmFinishSteps_leader_block_of_one` (`Papers/arxiv-2311.03257/Racing.lean`).

## Source & Attribution

- **Title**: *GM-rule and its applications to impartial games*
- **Author(s)**: Vladimir Gurvich, Mariya Naumova
- **Copyright**: Copyright © 2023 Vladimir Gurvich, Mariya Naumova (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.03257 (`arXiv:2311.03257`, `arXiv:2311.03257v1`, 2023-11-06); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Given integers `n ≥ 1` (`[NeZero n]`) and `ℓ ≥ 2`, together with a monotone integer vector `x : Fin n → ℤ` possessing an entry divisible by `ℓ`, the **GM-rule** keeps the rightmost minimal multiple of `ℓ` unchanged (`gmPivot ℓ x`) and decrements all remaining `n - 1` coordinates by `1` (`gmMove ℓ x`), generating an infinite deterministic sequence `gmSeq ℓ x : ℕ → Fin n → ℤ`.

All definitions, lemmas, theorems, worked trajectory examples, and multiplayer game analyses originating in `arXiv:2311.03257v1` are formalized under standard Lean axioms inside `namespace Papers.arxiv_2311_03257`, with zero custom axioms or imported megatheorems:

- **Carriers**: Integer vectors `Fin n → ℤ`, stone-count vectors `Fin n → ℕ`, cyclic index arithmetic on `Fin n` bridged to `ZMod n`, impartial normal-play game digraphs `Digraph (Fin n → ℕ)` with `Digraph.height`, `Digraph.remoteness`, `Digraph.IsPPosition`, and `Digraph.IsNPosition`, and multiplayer normal-form equilibria via `GameTheory.IsNashEquilibrium`.
- **Scope disclosures**:
  1. Complexity remarks in the preprint ("in time linear in `n`, `ℓ`, `log j`, and `ω(x)`") are formalized via the exact arithmetic quotient-remainder and leader-block jump formulas (`gmSeq_eq_mod_period_sub`, `gmSeq_mul_leader_block`, `gmFinishSteps_period_jump`, `gmFinishSteps_leader_block_dichotomy`) together with explicit upper bounds on transient steps (`lastLargeRangeStep_le`, linear in `vecRange x` and `ℓ` for fixed `n` and polynomial in `n, ℓ, vecRange x`), rather than an explicit bit-level machine cost model.
  2. The external background result `R(x) = M(x)` for Exact Slow NIM `NIM(n, n - 1)` cited from Gurvich, Martynov, Maximchuk, and Vyalyi (`arXiv:2304.06498`) in Sections 1 and 3.2 (and its two-player equilibrium consequence noted after Conjecture 1) is not reproved for arbitrary `n ≥ 2` here; instead, we prove the general closed-form remoteness formulas for `NIM(n, 1)` and `NIM(n, n)`, verify `R(x) = M(x)` on concrete `NIM(3, 2)` P- and N-positions (`![0, 2, 2]` and `![1, 2, 3]`), prove the exact stopping-time identity `mRuleSteps x = gmFinishSteps 2 2 0 (natToIntVec x)` for all `n ≥ 2`, prove the `n = 2` uniform GM Nash equilibrium theorem for all `ℓ ≥ 2`, and construct explicit counterexamples refuting Conjecture 1 in general at `n = 3, ℓ = 3` (`x₀ = ![4, 4, 5]` and `x₀ = ![5, 5, 6]`).

## Section-to-Module Mapping

| Paper section (`arXiv:2311.03257v1`) | Lean module | Principal declarations |
|:--- |:--- |:--- |
| Section 1, Remark 1, Section 2.1 Lemma 1 | `Papers/arxiv-2311.03257/Basic.lean` | `firstIdx`, `lastIdx`, `vecRange`, `cyclicPredEquiv`, `HasMultipleOf`, `gmPivot`, `gmPivotalEntry`, `gmMove`, `gmSeq`, `monotone_gmSeq`, `hasMultipleOf_gmSeq`, `exists_le_pred_hasMultipleOf_gmSeq`, `gmMoveReduceAll`, `gmSeq_ne_self_of_two_le`, `iterate_gmMoveReduceAll_ne_self`, `not_gmMove_two_eq_of_not_hasMultipleOf`, `vecRange_gmSeq_le_of_le`, `vecRange_gmSeq_sub_le`, `exists_vecRange_sub_vecRange_gmSeq_ge` |
| Section 2.2 Theorem 1, Section 2.3 Lemma 2 & Table 1, Section 2.4 & Lemma 3, Section 2.5 | `Papers/arxiv-2311.03257/MainTheorem.lean` | `gmPivot_gmSeq_add_ell`, `zmod_gmPivot_sub_gmPivot_add_ell`, `gmPivot_gmSeq_add_period`, `GMLetter`, `gmWord`, `minWordPeriod`, `AreWordsEquivalentAt`, `gmSeq_sub_gmSeq_add_period`, `gmSeq_eq_mod_period_sub`, `isWordPeriodicWith_gmWord`, `areWordsEquivalentAt_gmWord`, `minWordPeriod_gmWord_dvd`, `count_s_wordWindow_gmWord`, `count_r_wordWindow_gmWord`, `exists_c_eq_add_mul_ell_add_one_of_first_return`, `ell_dvd_internalRRun_gmWord`, `ell_dvd_rRun_in_anchored_periodWindow`, `s_run_length_le_ell_of_two_le`, `benchmarkVec_period_and_word`, `subtable2Vec_period_and_word`, `subtable3Vec_period_and_word`, `subtable4Vec_period_and_word`, `sec25Vec_ell_two`, `sec25Vec_ell_three`, `sec25Vec_ell_four`, `sec25Vec_ell_five_and_seven` |
| Section 1(iv), Section 2.6, Section 2.7 (Finish line) | `Papers/arxiv-2311.03257/Racing.lean` | `IsLeader`, `maxLeader`, `leaderCount`, `HasLeaderMultipleOf`, `exists_le_pred_hasLeaderMultipleOf_gmSeq`, `leaderCount_gmSeq_mono`, `prefixVec_gmSeq_and_tail_eq`, `gmSeq_mul_leader_block`, `leaderCount_add_one_le_after_block`, `firstSmallRangeStep`, `lastLargeRangeStep`, `existsUnique_lastLargeRangeStep`, `lastLargeRangeStep_le`, `exists_first_return_gmPivot`, `HasFinishCount`, `gmFinishSteps`, `gmFinishSteps_period_jump`, `gmFinishSteps_leader_block_dichotomy`, `mRuleSteps_eq_gmFinishSteps` |
| Section 3 (Exact Slow NIM, `n = k + 1`, Conjecture 1), Section 4 | `Papers/arxiv-2311.03257/Games.lean` | `exactSlowNimDigraph`, `exactSlowNimPermIso`, `remoteness_exactSlowNim_one`, `remoteness_exactSlowNim_self`, `IsNimSubOneTerminal`, `mRulePivot`, `mRuleMove`, `mRuleSteps`, `mRulePivot_eq_gmPivot`, `natToIntVec_mRuleMove_iterate`, `isNimSubOneTerminal_gmSeq_iff_mRuleSteps_le`, `gmPivot_add_const`, `gmSeq_two_add_even_invariance`, `MultiplayerStrategy`, `gmMultiplayerStrategy`, `multiplayerPayoff`, `GMUniformNashConjecture`, `isGMUniformNashAt_two`, `not_isGMUniformNashAt_three_three`, `not_gmUniformNashConjecture` |
| Umbrella re-export | `Papers/arxiv_2311_03257/` | Re-exports `Basic`, `MainTheorem`, `Games`, and `Racing` |

## Formalization Notes and Resolution of Conjecture 1

- **Conjecture 1**: Section 3.4 conjectures that for `ℓ ≥ 2` players cycling turns in `NIM(n, n - 1)`, the `ℓ` uniform GM-strategies form a pure Nash equilibrium. In `Games.lean`, we prove this unconditionally for `n = 2` and all `ℓ ≥ 2` (`isGMUniformNashAt_two`), and show that the conjecture does not hold for all `(n, ℓ)` by exhibiting explicit profitable unilateral deviations at `n = 3, ℓ = 3` from `![4, 4, 5]` (turning a losing play into a winning play, `exists_profitable_deviation_four_four_five`) and from `![5, 5, 6]` (a position already containing a multiple of `3`, shortening a winning play from `8` moves to `7`, `exists_profitable_deviation_five_five_six`), yielding `not_gmUniformNashConjecture`.
- **Statement discrepancies**: Several boundary refinements and index corrections noticed during formalization (in Remark 1, Theorem 1(2, 3, 4), Table 1, Lemma 3, Section 2.5 worked trajectories, Section 2.6, and Section 2.7) are documented alongside compiling counterexamples and sharp amended statements in `## Formalization Notes`.
