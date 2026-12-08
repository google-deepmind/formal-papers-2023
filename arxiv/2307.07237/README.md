# Formalization of `arXiv:2307.07237`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Norbert Hegyvári, *"ON arithmetic sums of Cantor-type sequences of
integers"* (`arXiv:2307.07237v1`, submitted 2023-07-14).

## Formalization Notes

Record of statement discrepancies, proof-construction fixes, and proof-step formalization notes
observed when formalizing Norbert Hegyvári, *"ON arithmetic sums of Cantor-type sequences of
integers"*, `arXiv:2307.07237v1` (2023-07-14), strictly from the compiled text
`main.tex` (lines 52–247 prior to `\end{document}`).

Section 2's main results (**Theorem 2.1**, **Lemma 2.2**, **Lemma 2.3**, and **Theorem 2.4**) all
hold unconditionally as stated. All discrepancies requiring statement repairs occur in
**Proposition 1.1** and its proof in Section 1 / end of the paper; three additional minor index/bound
adjustments in the proofs of Lemma 2.3 and Theorem 2.1 are recorded below.

---

### 1. Statement Discrepancies in Proposition 1.1

#### 1.1 Proposition 1.1 (forward direction, `main.tex` lines 92–93)

- **Source location**: `main.tex` (`arXiv:2307.07237`, lines 92–93
  and proof sketch lines 184–188).
- **Note**: Proposition 1.1 asserts that every Cantor-type sequence `A ⊆ ℕ` with some prefix
  `P₁, P₂, P₃`, or `P₄` is of the form `A = FS(B)` for some `B = {b₁ < b₂ < ...} ⊆ ℕ`. Even when
  `A` is piecewise shift invariant, `0, 1 ∈ A`, `2 ∉ A`, `3 ∈ A` (prefix matching `P₁`), and
  every integer outside `A` lies in a nonempty open gap, `A` need not equal the finite subset sums
  `FS(B)` of any subset `B ⊆ ℕ`. The proof sketch (lines 184–188) uses the reverse identity
  `FS(b₁, ..., bₙ) = FS(b₁, ..., b_{n-1}) + {0, bₙ}`, which does not by itself imply that every
  piecewise shift invariant set `A` arises as `FS(B)`.
- **Counterexample (`CantorSequence.lean`)**:
  - `counterexampleA : Set ℕ := {n | n % 10 ∈ ({0, 1, 3, 4, 6, 7} : Finset ℕ)}`
  - `counterexampleA_prefix_P1` proves `0, 1 ∈ counterexampleA`, `2 ∉ counterexampleA`,
    `3 ∈ counterexampleA`, and `∀ n ≤ 2, n ∈ counterexampleA ↔ n ∈ prefixSet1`.
  - `isPiecewiseShiftInvariant_counterexampleA` and `isCantorTypeSeq_counterexampleA` verify that
    `counterexampleA` is a genuine Cantor-type sequence of integers (complement of the disjoint
    open gaps `(10q + 1, 10q + 3)`, `(10q + 4, 10q + 6)`, and `(10q + 7, 10q + 10)`).
  - `not_exists_setSubsetSums_eq_counterexampleA` proves `¬ ∃ B : Set ℕ, setSubsetSums B = counterexampleA`:
    any generating `B` would require `1 ∈ B` (since `1 ∈ A`), `2 ∉ B` (since `2 ∉ A`), `3 ∈ B`,
    `4 ∉ B` (since `1 + 4 = 5 ∉ A`), and hence `6 ∈ B`, forcing `3 + 6 = 9 ∈ FS(B) = A`,
    contradicting `9 ∉ counterexampleA`.

#### 1.2 Proposition 1.1 (converse direction, `main.tex` line 94)

- **Source location**: `main.tex` (`arXiv:2307.07237`, line 94).
- **Note**: Proposition 1.1 asserts that for *any* strictly increasing sequence
  `B = {1 = b₁ < b₂ < ...} ⊆ ℕ` satisfying `b_{i+1} > b₁ + ... + b_i` for all `i`, `FS(B)` is a
  Cantor-type sequence of integers. This fails when the gap lengths `d_i := b_{i+1} - ∑_{j ≤ i} b_j`
  are not nondecreasing, because adding a larger generator can move elements inside `[α, x]` into a
  subsequent larger gap rather than into `FS(B)`.
- **Counterexample (`CantorSequence.lean`)**:
  - `counterexampleB := [1, 3, 5, 27, 81, ...]` (`3^k` for `k ≥ 3`).
  - `counterexampleB_strictMono` and `counterexampleB_superincreasing` verify `b 0 = 1`, strict
    monotonicity, and `∑ j ∈ Finset.range (i + 1), b j < b (i + 1)` for every `i : ℕ`.
  - `not_isPiecewiseShiftInvariant_subsetSums_counterexampleB` and
    `not_isCantorTypeSeq_subsetSums_counterexampleB` prove that `Nat.subsetSums counterexampleB`
    fails piecewise shift invariance: `(6, 8)` is a maximal gap of length `2` (the gap `{7}`) and
    `(1, 3)` is a preceding maximal gap of length `2`, so the largest left-adjacent interval free
    of gaps of length `≥ 2` is `[3, 6]`; shifting by `t = 8 - 3 = 5` sends `5 ∈ Nat.subsetSums counterexampleB`
    to `5 + 5 = 10 ∉ Nat.subsetSums counterexampleB`.
- **Amended Statement (`CantorSequence.lean`)**:
  - `isCantorTypeSeq_subsetSums` proves that if `b 0 = 1`, `∀ i, ∑ j ∈ Finset.range (i + 1), b j < b (i + 1)`,
    and the gap lengths `i ↦ b (i + 1) - ∑ j ∈ Finset.range (i + 1), b j` are monotone
    nondecreasing, then `Nat.subsetSums b` is a Cantor-type sequence of integers.

---

### 2. Proof-Construction Discrepancies for Prefix Realizations (`main.tex`, lines 174–182)

- **Source location**: `main.tex` (`arXiv:2307.07237`, Proof of
  Proposition 1.1, lines 174–182).
- **Discrepancies and repairs (`CantorSequence.lean`)**:
  1. **`B₂` output typo (line 174)**: For `B₂ = {0, 1, 2} ∪ {k : k > 4}`, the text writes
     `FS(B₂) = {0, 1, 2, 3, k; k > 2}` instead of `{0, 1, 2, 3, k; k > 4} = P₂`. The construction
     `B₂` itself is valid (`setSubsetSums_prefixWitness2`).
  2. **`B₃` threshold (line 175)**: The text sets `B₃ = {0, 1, 2, 4, k; k > 7}` and claims
     `FS(B₃) = P₃ = {0, 1, ..., 7, k; k > 8}`. Because `8 > 7`, `8 ∈ B₃ ⊆ FS(B₃)`, yielding
     `FS(B₃) = ℕ` (`setSubsetSums_prefixWitness3_verbatim_eq_univ`). Replacing `k > 7` by `k > 8`
     gives `FS(B₃') = P₃` (`setSubsetSums_prefixWitness3`).
  3. **`B₄` construction at `r = 14` (lines 175–182)**: For `r ≥ 10` with
     `C(n + 1, 2) ≤ r < C(n + 2, 2)` and `s = r - C(n + 1, 2)`, the text defines
     `B₄ = {0, 1, ..., n - 1, n + s, k; k > r + 1}` and writes the sufficiency condition
     `C(n + 1, 2) - n ≥ C(n + 2, 2) - C(n + 1, 2)` (which holds for `n ≥ 4`). However,
     `FS({0, 1, ..., n - 1}) = [0, C(n, 2)]`, so covering `[0, r]` without a gap requires
     `n + s ≤ C(n, 2) + 1` rather than `n + s ≤ C(n + 1, 2)`. At `r = 14` (`n = 4`, `s = 4`),
     `n + s = 8 > 7 = C(4, 2) + 1`, so `7 ∉ FS(B₄)` (`p4_r14_construction_counterexample`). The
     `B₄` formula holds whenever `n ≥ 5` (`setSubsetSums_p4_formula_of_ge_five`) and for
     `10 ≤ r ≤ 13`; for `r = 14`, `{0, 1, 2, 4, 7} ∪ {k > 15}` achieves `P₄(14)`, proving
     `exists_setSubsetSums_eq_prefixSet4` for all `r ≥ 10`.

---

### 3. Formalization Notes on Proofs in Section 2 (`main.tex`, lines 110, 126, 136)

All theorem and lemma statements in Section 2 (**Theorem 2.1**, **Lemma 2.2**, **Lemma 2.3**, and
**Theorem 2.4**) hold as stated. The following three minor adjustments were made to the proof steps
during formalization (`BoundedGapAP.lean`):

1. **Interval indexing in the proof of Lemma 2.3 (`main.tex`, line 136)**: After shifting so that
   `z₁ = 0`, the proof considers `K, 2K, ..., ⌊m / K⌋ K` (`1 ≤ i ≤ ⌊m / K⌋`) and states
   `Z ∩ [iK, (i + 1)K) ≠ ∅`. When `z_s = s - 1` and `K ∣ m`, the top interval
   `[⌊m / K⌋ K, (⌊m / K⌋ + 1)K)` lies strictly above `z_m = m - 1` and is empty
   (`lemma23_top_interval_empty_witness` at `m = 4, K = 2`). Indexing by `0 ≤ i < ⌊m / K⌋` avoids
   the empty top interval and proves Lemma 2.3 cleanly (`hasArithProgIn_range_of_bounded_step`).
2. **Complement index formula in the proof of Theorem 2.1 (`main.tex`, line 126)**: The proof writes
   `sₙ - (x_k - (p - 1) s_{k-1}) = x_m + (p - 1) s_{k-1} = sₙ - 1 - ∑_{i=0}^{k-1} ηᵢ`, which omits
   `η_k` and double-counts `η₀ = 1`. By Lemma 2.2 (`Δ_k = ∑_{i=0}^k η_i`), the identity is
   `sₙ - Δ_k = sₙ - 1 - ∑_{i=1}^k η_i` (`theorem21_complement_index_witness` at `p = 3, α = 5 / 3,
   n = 1, k = 1`), and successive terms differ by `Δ_{k+1} - Δ_k = η_{k+1}` (`cantorDelta_succ`).
3. **Lower bound on `n` from `sₙ ≤ N < s_{n+1}` (`main.tex`, line 110)**: Choosing `n` with
   `sₙ ≤ N < s_{n+1}` does not imply `n ≥ log N / log p` when `sₙ > pⁿ` (for example `p = 2`,
   `α = 3 / 2`, `N = 2` gives `s₀ = 1 ≤ 2 < 4 = s₁`, so `n = 0 < 1 = log 2 / log 2`, witnessed
   in `theorem21_prefix_log_witness`). Setting `n := ⌊log N / log p⌋ - 1` guarantees `sₙ ≤ N`
   (`cantorPrefixSum_le_of_floor_div`), preserving Theorem 2.1 in full.

## Source & Attribution

- **Title**: *On arithmetic sums of Cantor-type sequences of integers*
- **Author(s)**: Norbert Hegyvári
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2307.07237 (`arXiv:2307.07237v1`, 2023-07-14); arXiv math.CO (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Compiled source coverage**: Covers all mathematical definitions, lemmas, propositions, and
  theorems in the compiled body of `main.tex` (`arXiv:2307.07237`,
  lines 52–247 up to `\end{document}`). Uncompiled trailing text after `\end{document}` and
  commented lines are excluded.
- **Scope and faithfulness notes**:
  - **Theorem 2.1, Lemma 2.2, Lemma 2.3, and Theorem 2.4** hold unconditionally as stated:
    - In Theorem 2.1, `(p - 1) C_{p, α}` denotes the integer dilation
      `{ (p - 1) * x | x ∈ C_{p, α} }` as defined in Section 2 of the paper (`main.tex` line
      102), formalized as `((p - 1) * ·) '' cantorSumsetSet p α`.
    - `w(s, N)` denotes the inverse van der Waerden function formalized in
      `PaperLib.Combinatorics.InverseVanDerWaerden` (`Nat.inverseVanDerWaerden`), whose
      logarithmic lower bound via the Lovász Local Lemma is proved from first principles in
      `Nat.inverseVanDerWaerden_lt_of_pow_ge`.
    - Using greedy base-`p` digits `Real.digits (Int.fract α) p`, Lemma 2.2 and Theorem 2.4 hold
      for every `α ∈ [1, 2)` and `α ∈ (1, 2)`, respectively, including dyadic/base-`p` rationals.
  - **Proposition 1.1** fails in both directions as originally stated (`counterexampleA` and
    `counterexampleB`). Both counterexamples, the repaired superincreasing converse under monotone
    gap lengths (`isCantorTypeSeq_subsetSums`), and repairs for the `B_3` and `B_4` prefix
    constructions are formalized and documented in `## Formalization Notes`.

## Section-to-Module Mapping

| Source location (`main.tex`) | Mathematical content | Lean module | Main declarations |
|:--- |:--- |:--- |:--- |
| Section 1 (lines 84–88) | Maximal gaps, largest no-longer-gap prefix, piecewise shift invariance, Cantor-type sequences | [`CantorSequence.lean`](Papers/arxiv_2307_07237/CantorSequence.lean) | `IsMaxGap`, `IsLargestNoLongerGapPrefix`, `IsPiecewiseShiftInvariant`, `IsCantorTypeSeq` |
| Section 1 (line 89) & Proof of Prop. 1.1 (lines 172–183) | Prefixes `P_1`–`P_4`, witness sets `B_1`–`B_4`, `B_3` and `B_4` (`r = 14`) fixes | [`CantorSequence.lean`](Papers/arxiv_2307_07237/CantorSequence.lean) | `prefixSet1`–`prefixSet4`, `setSubsetSums_prefixWitness1`–`3`, `p4_r14_construction_counterexample`, `exists_setSubsetSums_eq_prefixSet4` |
| Section 1 (lines 92–94) | Proposition 1.1 forward & converse counterexamples and repaired converse | [`CantorSequence.lean`](Papers/arxiv_2307_07237/CantorSequence.lean) | `counterexampleA`, `isCantorTypeSeq_counterexampleA`, `not_exists_setSubsetSums_eq_counterexampleA`, `counterexampleB`, `not_isCantorTypeSeq_subsetSums_counterexampleB`, `isCantorTypeSeq_subsetSums` |
| Section 2 (line 98) | Floor-scaled sequence `xₙ = ⌊pⁿ α⌋`, subset sums `C_{p, α}`, prefix sums `sₙ` | [`SumsetBinary.lean`](Papers/arxiv_2307_07237/SumsetBinary.lean) | `cantorFloorSeq`, `cantorSumsetSet`, `cantorPrefixSum`, `cantorPrefixSum_sub_mem_prefixSubsetSums` |
| Section 2 (lines 112–123) | Base-`p` digits `ηᵢ`, difference sequence `Δₖ`, Lemma 2.2 (`Δₙ = ∑_{i=0}^n ηᵢ`) | [`SumsetBinary.lean`](Papers/arxiv_2307_07237/SumsetBinary.lean) | `baseDigit`, `cantorDelta`, `cantorFloorSeq_succ`, `cantorDelta_int_eq`, `cantorDelta_eq_sum_baseDigit` |
| Section 2 (lines 144–159) | Theorem 2.4: `C₂ + C₂ = ℕ` for every `1 < α < 2` | [`SumsetBinary.lean`](Papers/arxiv_2307_07237/SumsetBinary.lean) | `Iic_cantorPrefixSum_subset_prefixSubsetSums_add`, `forall_exists_add_eq_cantorSumsetSet`, `sumset_binary_eq_univ` |
| Section 2 (line 104) | Inverse van der Waerden function `w(s, N)` and LLL lower bound | `PaperLib.Combinatorics.InverseVanDerWaerden` | `Nat.inverseVanDerWaerden`, `Nat.isArithProgRamsey_inverseVanDerWaerden`, `Nat.inverseVanDerWaerden_lt_of_pow_ge` |
| Section 2 (lines 133–136) | Lemma 2.3: bounded-gap sequences contain APs of length `w(K, ⌊m / K⌋)` | [`BoundedGapAP.lean`](Papers/arxiv_2307_07237/BoundedGapAP.lean) | `HasArithProgIn`, `HasArithProgUpTo`, `hasArithProgIn_range_of_bounded_step`, `hasArithProgUpTo_range_of_bounded_step_nat` |
| Section 2 (lines 106–139) | Theorem 2.1: quantitative a.e. APs in `C_{p, α} + (p - 1) C_{p, α}` for `p > 1` | [`BoundedGapAP.lean`](Papers/arxiv_2307_07237/BoundedGapAP.lean) | `mem_cantorSumsetSet_add_dilate_iff`, `cantorPrefixSum_sub_cantorDelta_mem`, `cantorSumset_arithProg_ae`, `cantorSumset_arithProg_ae_const` |
| Complete-sequence foundations | Subset sums, `prefixSubsetSums`, Brown's criterion, floor-scaled sequences | `PaperLib.NumberTheory.CompleteSequence` | `Nat.subsetSums`, `Nat.prefixSubsetSums`, `Nat.floorScaleSeq`, `Nat.isStronglyCompleteSeq_iff_brown` |
| Umbrella export | Re-exports all paper modules under `Papers.arxiv_2307_07237` | [`Papers/arxiv_2307_07237/`](Papers/arxiv_2307_07237/) | All declarations above |

## Verification

```bash
lake build PaperLib.Combinatorics.InverseVanDerWaerden
lake exe runLinter --no-build PaperLib.Combinatorics.InverseVanDerWaerden
lake exe module-system Papers.arxiv_2307_07237 PaperLib.Combinatorics.InverseVanDerWaerden
lake exe axioms --module Papers.arxiv_2307_07237
lake exe axioms --module PaperLib.Combinatorics.InverseVanDerWaerden
```
