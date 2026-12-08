# Efficient Calculation of the Number of Sum-Triple Partitions (`arXiv:2307.00303`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Christian Hercher and Frank Niedermeyer, *Efficient Calculation the Number of Partitions of the Set $\{1, 2, \ldots, 3n\}$ into Subsets $\{x, y, z\}$ Satisfying $x + y = z$*, proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The following statement discrepancies were identified in `arXiv:2307.00303` (`main.tex`; note that no separate version metadata file is present in the source archive):

1. **Section 2, improvement bullet 4 (`main.tex` line 230)**:
   - **Compiled statement**: *"If $b_1+b_i>b_{3m}$ for some $i\geq 2m+1$, then by Condition 4 of Theorem 2, we can use the reduced function for further calculating, since we have $S_1=S_2$."*
   - **Note**: Theorem 2, item 4 (Condition 4, `main.tex` line 210) assumes the condition $b_1 + b_{2m+1} > b_{3m}$ (i.e., $i = 2m+1$). For $m \geq 3$ and $2m + 2 \leq i \leq 3m - 1$, having $b_1 + b_i > b_{3m}$ does not imply $S_1 = S_2$ and does not preserve the partition count under the reduced tight-sum search.
   - **Lean counterexample**: `Papers.arxiv_2307_00303.exists_counterexample_first_add_ge_twoMul_add_one_gt_last` in `Papers/arxiv_2307_00303/Pruning.lean` constructs the reachable $m = 3$ remainder $S = \{2, 3, 4, 5, 8, 9, 10, 11, 12\} \subseteq \{1, \ldots, 12\}$ together with the sum-triple partition $\{\{2, 10, 12\}, \{3, 8, 11\}, \{4, 5, 9\}\}$: here $b_1 + b_8 = 2 + 11 = 13 > 12 = b_9$ (with $8 \geq 2 \cdot 3 + 1$), yet $S_1 = 31 < 33 = S_2$.
   - **Formalized statement**: Restrict the tight-sum switch to $i = 2m + 1$ ($b_1 + b_{2m+1} > b_{3m}$), formalized in `Papers.arxiv_2307_00303.IsSumTriplePartition.lowerTwoThirdsSum_eq_upperOneThirdSum_of_first_add_next_gt` (`Papers/arxiv_2307_00303/Pruning.lean`) and used in `Papers.arxiv_2307_00303.countPartitionsImproved` (`Papers/arxiv_2307_00303/Algorithms.lean`).

2. **Section 3, Sedl\'{a}\v{c}ek–Guy subproblem divisibility condition (`main.tex` line 249)**:
   - **Compiled statement**: *"By excluding the right quantity of numbers from $\{1,\ldots, n\}$ such that the remaining set has a multiple of $3$ elements and their sum is divisible by $4$, we construct subproblems which can be solved with our methods."*
   - **Note**: For a general subset $T \subseteq \{1, \ldots, n\}$ of cardinality $3k$ to admit a sum-triple partition $\{x_j, y_j, z_j\}$ ($j = 1, \ldots, k$), the identity $\sum_{a \in T} a = 2 \sum_{j=1}^k z_j$ requires only that $\sum_{a \in T} a$ be **even** ($2 \mid \sum_{a \in T} a$), not divisible by $4$. (Divisibility by $4$ of $\sum_{a \in T} a$ is not required even on $\{1, \ldots, 3n\}$, where $\sum_{r=1}^{3n} r = \frac{3n(3n+1)}{2}$ must merely be even—i.e. $4 \mid 3n(3n+1)$, yielding $n \equiv 0, 1 \pmod 4$—and indeed $\sum_{r=1}^{3} r = 6 \equiv 2 \pmod 4$ and $\sum_{r=1}^{12} r = 78 \equiv 2 \pmod 4$.) Filtering $3k$-element subproblems by $4 \mid \sum_{a \in T} a$ undercounts OEIS A002849 already at $n = 3$ ($k = 1$, returning $0$ instead of $1$) and $n = 7$ ($k = 2$, returning $1$ instead of $3$).
   - **Lean counterexample**: `Papers.arxiv_2307_00303.exists_disjointSumTriplePacking_sum_mod_four_eq_two` in `Papers/arxiv_2307_00303/Packings.lean` exhibits both $(n = 3, k = 1)$ via $\{\{1, 2, 3\}\}$ (sum $6 \equiv 2 \pmod 4$) and $(n = 7, k = 2)$ via $\{\{1, 5, 6\}, \{3, 4, 7\}\}$ (sum $26 \equiv 2 \pmod 4$).
   - **Formalized statement**: Filter $3k$-element subsets $T \subseteq \{1, \ldots, n\}$ by even sum $2 \mid \sum_{a \in T} a$, proved exact in `Papers.arxiv_2307_00303.card_disjointSumTriplePackings_eq_sum_subproblems` (`Papers/arxiv_2307_00303/Packings.lean`).

## Source & Attribution

- **Title**: Efficient Calculation the Number of Partitions of the Set $\{1, 2, \ldots, 3n\}$ into Subsets $\{x, y, z\}$ Satisfying $x + y = z$
- **Authors**: Christian Hercher, Frank Niedermeyer
- **Copyright**: Copyright © 2023 Christian Hercher and Frank Niedermeyer (retained under CC BY 4.0)
- **Source**: [https://arxiv.org/abs/2307.00303](https://arxiv.org/abs/2307.00303) (`arXiv:2307.00303v1`; published in *Mathematics Open* 2024, DOI `10.1142/S2811007224500056`; note that no separate version metadata file is present in the source archive)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source work and this adaptation are provided as-is and without warranties of any kind (see Section 5 of CC BY 4.0 at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2307_00303/`, `Papers/arxiv_2307_00303/`, and this `README.md` are an AI-generated formalization adapted from the source preprint, translating its definitions, theorems, algorithms, and proofs into machine-checked Lean 4. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers the theoretical results, structural pruning criteria, recursive counting algorithms, and exact small values of `arXiv:2307.00303` (`main.tex`), proved under standard Lean axioms only (no external axioms or custom postulates), with two source-statement repairs documented in `## Formalization Notes`:

- **Formalized**:
  - Core sum-triple partition definitions on canonical `Finpartition S` carriers and order-statistic sums `S₁, S₂` over general linearly ordered cancellative additive commutative monoids (`ℕ`, `ℤ`, `ℝ`, etc.).
  - Section 1 necessary congruence condition `n ≡ 0, 1 (mod 4)`, the map from Nickerson sequences to sum-triple partitions of `{1, ..., 3n}`, the `n = 4` witness `1, 1, 4, 2, 3, 2, 4, 3`, and a constructive proof that the converse fails (`n = 5`).
  - Section 2 Theorem 1 (`S₁ ≤ S₂`), Theorem 2 items (1)–(4), recursive persistence of `S₁ = S₂`, loop-monotonicity properties (Section 2 bullets 2–3), a counterexample to the Section 2 bullet 4 overstatement (`i ≥ 2m + 2`), exactness of all three branches of the `O(1)` incremental update formulas for `S₁', S₂'` over `ℕ` (`[OrderedSub]`), `[AddCommGroup]` (`ℤ`, `ℝ`), and general additive monoids, and exactness proofs for Algorithm 1 (naive search), Algorithm 2 (stateful `(S, S₁, S₂)` search using the incremental updates and Theorem 1 pruning), the reduced tight-regime search (`S₁ = S₂`), and the improved algorithm incorporating Theorem 2(1)–(4).
  - Exact small values of OEIS A108235: `a₁ = 1`, `a₂ = 0`, `a₃ = 0`, `a₄ = 8`, `a₅ = 21`.
  - Section 3 Theorem 3 (six-element reduction at `m = 2`, exact four-case partition classification, sharpness witness `{1, 2, 3, 4, 5, 9}`), the `{1, ..., 3n}` recursive algorithm `countPartitionsWithSixCheck` maintaining the `Disjoint S (Icc 1 (n - S.card / 3))` invariant and executing the four-case check at `S.card = 6`, the Sedl\'{a}\v{c}ek–Guy parity obstruction for `n ≡ 6, 9 (mod 12)`, and the exact decomposition of disjoint `k`-packings into even-sum `3k`-element subproblems (with Lean counterexamples disproving `4 ∣ ∑ T`).
- **Out of scope**:
  - Cited background existence theorems (Nowakowski's existence theorem for `{1, ..., 3n}` when `n ≡ 0, 1 (mod 4)` and Guy's existence theorem for Sedl\'{a}\v{c}ek's conjecture) are not re-proved.
  - The large-scale enumerations `a₁₆ = 142664107305`, `a₁₇ = 1836652173363` (OEIS A108235), `a₄₃ = 16852166906`, `a₄₄ = 270947059160` (OEIS A002849), and the hardware runtime / recursive-call-count benchmarks (Tables 1 and 2, requiring over `5 × 10¹²` C++ recursive calls) are outside in-kernel computation.

## Section-to-Module Map

| Source section | Lean module | Key declarations (in `Papers.arxiv_2307_00303`) |
|:--- |:--- |:--- |
| §1 Introduction, Nickerson sequences, mod-4 condition; §2 Theorem 1 | `Papers/arxiv_2307_00303/Basic.lean` | `IsSumTriple`, `IsSumTriplePartition`, `sumTriplePartitionCount`, `lowerTwoThirdsSum`, `upperOneThirdSum`, `IsSumTriplePartition.mod_four_eq_zero_or_one_Icc`, `IsNickersonSeq.toSumTriplePartition`, `nickerson_n4_witness`, `exists_sumTriplePartition_not_from_nickerson`, `IsSumTriplePartition.lowerTwoThirdsSum_le_upperOneThirdSum` |
| §2 Theorem 2(1)–(4), improvement bullets 1–4; §3 Theorem 3 | `Papers/arxiv_2307_00303/Pruning.lean` | `IsSumTriplePartition.lowerTwoThirdsSum_eq_upperOneThirdSum_iff`, `IsSumTriplePartition.first_add_twoMul_le_last`, `IsSumTriplePartition.mem_parts_and_eq_of_first_add_twoMul_eq_last`, `IsSumTriplePartition.lowerTwoThirdsSum_eq_upperOneThirdSum_of_first_add_next_gt`, `IsSumTriplePartition.lowerTwoThirdsSum_eq_upperOneThirdSum_sdiff`, `first_add_gt_of_le_of_lt`, `first_add_notMem_of_gt_last`, `exists_counterexample_first_add_ge_twoMul_add_one_gt_last`, `IsSumTriplePartition.parts_eq_four_cases_of_card_six`, `IsSumTriplePartition.lowerTwoThirdsSum_eq_upperOneThirdSum_of_card_six`, `exists_sumTriplePartition_six_element_not_tight` |
| §2 Algorithm 2 incremental updates (`S₁', S₂'`) | `Papers/arxiv_2307_00303/IncrementalUpdates.lean` | `lowerTwoThirdsSum_and_upperOneThirdSum_sdiff_add_case1`–`3`, `lowerTwoThirdsSum_and_upperOneThirdSum_sdiff_case1`–`3`, `lowerTwoThirdsSum_and_upperOneThirdSum_sdiff_group_case1`–`3` |
| §2 Algorithms 1 & 2, improved search, exact small OEIS A108235 values | `Papers/arxiv_2307_00303/Algorithms.lean` | `sumTriplePartitionCount_eq_sum_partners`, `countPartitionsNaive_eq`, `countPartitionsBasic`, `countPartitionsBasic_eq`, `countPartitionsTight_eq`, `countPartitionsImproved_eq`, `sumTriplePartitionCount_Icc_one`–`five` |
| §3 Theorem 3 six-element search & Sedl\'{a}\v{c}ek–Guy variation | `Papers/arxiv_2307_00303/Packings.lean` | `countSixCases`, `countSixCases_eq`, `countPartitionsIccAux`, `countPartitionsWithSixCheck`, `countPartitionsWithSixCheck_eq`, `not_exists_disjoint_sumTriples_card_div_three`, `card_disjointSumTriplePackings_eq_sum_subproblems`, `exists_disjointSumTriplePacking_sum_mod_four_eq_two` |
| Umbrella export | `Papers/arxiv_2307_00303/` | Re-exports all five modules |
