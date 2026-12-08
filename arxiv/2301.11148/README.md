# Formalization of `arXiv:2301.11148`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All references below refer to the compiled LaTeX source `main.tex`
(`arXiv:2301.11148`; published version DOI `10.5802/crmath.530`, *Comptes Rendus. Mathématique*,
2024). Each item is accompanied by an explicit compiling counterexample and its sharp repaired
theorem in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Missing Maximum-Exponent Bound in Lemma 2.2 (lines 135–140)

- **Compiled source text (`main.tex`, lines 135–140)**:
  > *Let $w_1, \ldots, w_s$ be $s$ distinct nonnegative integers. If*
  > $$\sum_{i=1}^s 2^{w_i} \equiv \sum_{j=1}^t 2^{x_j} \pmod{2^{w_s+1}},$$
  > *where $0 \le x_1, \ldots, x_t < w_s + 1$ are integers that not necessarily distinct, then
  > there exist nonempty disjoint sets $J_1, \ldots, J_s$ of $\{1, 2, \ldots, t\}$ such that
  > $2^{w_i} = \sum_{j \in J_i} 2^{x_j}$ for $i = 1, \ldots, s$.*

- **Note**: In Nathanson (*Minimal bases and powers of $2$*, *Acta Arith.* 49 (1988),
  525–532, Lemma 2), the exponents satisfy $w_1 < w_2 < \cdots < w_s$ (or at least
  $w_i \le w_s$ for all $i$). When $w_1, \ldots, w_s$ are merely assumed distinct without
  $w_i \le w_s$, any exponent $w_i \ge w_s + 1$ contributes $2^{w_i} \equiv 0 \pmod{2^{w_s+1}}$ and
  cannot be recovered from $\{x_1, \ldots, x_t\}$.

- **Counterexample (`Papers.arxiv_2301_11148.not_forall_exists_disjoint_nonempty_fin_sum_two_pow_eq_of_modEq`)**:
  Take $s = 2$ (indexed by `Fin 2`), $t = 1$, $w = (1, 0)$, and $x = (0)$. Then $w$ is injective,
  $0 \le x_0 = 0 < 1 = w_1 + 1$, and
  $$2^1 + 2^0 = 3 \equiv 1 = 2^0 \pmod{2^{0+1}},$$
  yet $\{0\}$ does not admit two disjoint nonempty subsets.

- **Formalization**: Requiring $\forall i,\ w_i \le w_s$ (or working directly with any finite set
  $S \subset [0, M-1]$ modulo $2^M$) gives the valid, proof-verified statements
  `Papers.arxiv_2301_11148.exists_disjoint_nonempty_fin_sum_two_pow_eq_of_modEq` and
  `Papers.arxiv_2301_11148.exists_disjoint_nonempty_subset_sum_two_pow_eq_of_modEq` in
  `Papers/arxiv-2301.11148/Lemmas.lean` (which also drop the unneeded upper bound $x_j < w_s + 1$).

---

### 2. Simultaneous vs. Pointwise Quantifier Order in Theorem 1.2 (line 119 vs. Section 3)

- **Compiled source text (`main.tex`, line 119)**:
  > *Let $h \ge 2$ be an integer and $\mathbb{N} = W_1 \cup \cdots \cup W_h$ be a partition such that
  > each set $W_j~(1 \le j \le h)$ satisfying $|W_j(ht - 1)| = t$ for infinitely many integers $t$.
  > Then $A = A(W_1) \cup \cdots \cup A(W_h)$ is a minimal asymptotic basis of order $h$.*

  (Note also the minor typographic doubling `|W_j(ht - 1)| = t`, whereas line 117 defines
  $W(x) = |\{n \in W : n \le x\}|$ already as a cardinality.)

- **Note**: The English wording *"each set $W_j$ ... for infinitely many integers $t$"* reads
  literally as the pointwise quantifier order
  $$\forall j \in \{1, \ldots, h\},\quad \exists^\infty t,\quad |\{n \in W_j : n \le ht - 1\}| = t,$$
  allowing the balanced scale $t$ to depend on $j$. By contrast, Section 3 (lines 164, 175, 184)
  extracts a single scale $t_{n+1}$ satisfying $|\{n \in W_j : n \le ht_{n+1} - 1\}| = t_{n+1}$
  simultaneously for all $1 \le j \le h$:
  $$\exists^\infty t,\quad \forall j \in \{1, \ldots, h\},\quad |\{n \in W_j : n \le ht - 1\}| = t.$$

- **Order-$2$ coincidence and order-$3$ counterexample (`Papers/arxiv-2301.11148/PointwiseBalanceCounterexample.lean`)**:
  - For $h = 2$, $|W_0 \cap [0, 2t - 1]| + |W_1 \cap [0, 2t - 1]| = 2t$, so the pointwise and
    simultaneous conditions are logically equivalent (`infinite_simultaneous_Iic_card_two_iff`,
    `infinite_int_simultaneous_prefix_card_two_iff`).
  - For $h = 3$, the literal pointwise condition fails. Define the ultimately $12$-periodic coloring
    `pointwiseColor : ℕ → Fin 3` by prefix `[0, 1, 0, 0, 1, 2]` on $\{0, \ldots, 5\}$ and repeating
    period `[1, 2, 1, 2, 1, 2, 0, 0, 0, 0, 1, 2]` for $n \ge 6$, with fiber partition
    `pointwisePartition j := {n | pointwiseColor n = j}` into three infinite disjoint sets:
    - $|W_0 \cap [0, 3(4m+3)-1]| = 4m+3$, $|W_1 \cap [0, 3(4m+2)-1]| = 4m+2$, and
      $|W_2 \cap [0, 3(4m+4)-1]| = 4m+4$ for every $m \ge 0$
      (`infinite_pointwise_prefix_card_pointwisePartition`,
      `infinite_int_pointwise_prefix_card_pointwisePartition`),
    - yet $0, 2, 3 \in W_0$, $1 \in W_1$, and every $w \in W_2$ satisfies $w \ge 5$ and
      $w - 1 \in W_1$, forcing the essential sumset of $4 = 2^2 \in A(W_0)$ in $3A$ to lie in
      $[0, 36]$ (`essentialSumset_three_four_subset_Iic_of_pred_mem`), so $A$ is not minimal of
      order $3$ (`not_isMinimalAsymptoticAddBasisOfOrder_pointwisePartition`,
      `not_forall_isMinimalAsymptoticAddBasisOfOrder_of_pointwise_prefix_card`,
      `not_forall_isMinimalAsymptoticAddBasisOfOrder_of_int_pointwise_prefix_card`).

- **Formalization**: Theorem 1.2 holds under the simultaneous quantifier order used in Section 3 and
  is formalized unconditionally in `Papers/arxiv-2301.11148/BalancedPrefixTheorem.lean`
  (`isMinimalAsymptoticAddBasisOfOrder_of_infinite_simultaneous_prefix_card`,
  `isMinimalAsymptoticAddBasisOfOrder_of_infinite_int_simultaneous_prefix_card`).

## Source & Attribution

- **Title**: *On a problem of Nathanson related to minimal asymptotic bases of order $h$*
- **Author(s)**: Shi-Qiang Chen, Csaba Sándor, Quan-Hui Yang
- **Copyright**: Copyright © 2024 Shi-Qiang Chen, Csaba Sándor, Quan-Hui Yang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.11148 (`arXiv:2301.11148v1`); DOI: https://doi.org/10.5802/crmath.530; Comptes Rendus. Mathématique (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Scope

All definitions, intermediate lemmas, theorems, corollaries, and counterexamples in
`Papers/arxiv-2301.11148/` are formalized completely and `sorry`-free **under standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`), with no custom axioms and no extra hypotheses beyond
the two verified source clarifications documented in `## Formalization Notes`. Problem 1.1
(Nathanson's open problem asking for a complete characterization of partitions
$\mathbb{N} = W_1 \cup \cdots \cup W_h$ yielding a minimal asymptotic basis of order $h$) is the
motivating open classification question of the paper rather than a proved claim.

Foundational concepts (`Set.IsAsymptoticAddBasisOfOrder`, `Set.IsMinimalAsymptoticAddBasisOfOrder`,
`Set.essentialSumset`, `Nat.bitSupport`, and `Set.binaryPowerBasis`) are reused directly from
`PaperLib.NumberTheory.AsymptoticBasis.*`.

---

## Module Map

| File | Mathematical content |
|:--- |:--- |
| [`Papers/arxiv_2301_11148/`](Papers/arxiv_2301_11148/) | Top-level module re-exporting the paper modules |
| [`Lemmas.lean`](Papers/arxiv_2301_11148/Lemmas.lean) | Lemma 2.1 covering criterion, Lemma 2.2 dyadic modular carry decomposition (amended statement + Note 1 disproof), and Remark 1.4 ceiling base-`2` logarithm characterizations |
| [`BinarySums.lean`](Papers/arxiv_2301_11148/BinarySums.lean) | Parity characterizations of `Set.binaryPowerBasis`, decidability-free truncated dyadic sums `binaryTruncSum`, and binary complement summand rigidity |
| [`BalancedPrefixTheorem.lean`](Papers/arxiv_2301_11148/BalancedPrefixTheorem.lean) | Theorem 1.2 (simultaneous prefix-balance criterion in `ℕ` and `ℤ` forms) and deductions of Theorem D, Theorem A, and Theorem C |
| [`PointwiseBalanceCounterexample.lean`](Papers/arxiv_2301_11148/PointwiseBalanceCounterexample.lean) | Order-`2` equivalence between pointwise and simultaneous prefix balance, plus the ultimately `12`-periodic order-`3` counterexample disproving the pointwise reading of Theorem 1.2 (Note 2) |
| [`ConsecutiveBlockTheorem.lean`](Papers/arxiv_2301_11148/ConsecutiveBlockTheorem.lean) | Theorem 1.3 (consecutive-block criterion), Remark 1.4 in `Real.log / Real.log 2` form, Theorem E, explicit `h = 3` strict-generalization witness, and complete order-`2` iff Theorem B |

---

## Source-to-Lean Correspondence

| Paper item (`main.tex`) | Lean declaration(s) in `namespace Papers.arxiv_2301_11148` | Notes |
|:--- |:--- |:--- |
| Theorem A (L87–90) | `isMinimalAsymptoticAddBasisOfOrder_modPartition` | Deduced from Theorem D (`t = 1`) |
| Theorem B (L97–98) | `isMinimalAsymptoticAddBasisOfOrder_two_iff` | Complete `↔` via `not_isMinimalAsymptoticAddBasisOfOrder_two_of_consecutive`, `eq_even_odd_of_zero_mem_of_no_consecutive`, `isMinimalAsymptoticAddBasisOfOrder_two_of_zero_mem_and_consecutive_right`, and Theorem A at `h = 2` |
| Theorem C (L100–101) | `isMinimalAsymptoticAddBasisOfOrder_three_modSix` | Generalized from `i ∈ {0..5}` to all `i : ℕ`, deduced from Theorem 1.2 |
| Theorem D (L104–107) | `isMinimalAsymptoticAddBasisOfOrder_periodicBlock` | Deduced from Theorem 1.2 |
| Theorem E (L111–113) | `isMinimalAsymptoticAddBasisOfOrder_of_nat_isLeast_consecutive`, `isMinimalAsymptoticAddBasisOfOrder_of_int_isLeast_consecutive` | Deduced from Theorem 1.3 and Remark 1.4 |
| Theorem 1.2 (L119–120; Section 3, L161–195) | `isMinimalAsymptoticAddBasisOfOrder_of_infinite_simultaneous_prefix_card`, `isMinimalAsymptoticAddBasisOfOrder_of_infinite_simultaneous_Iio_card`, `isMinimalAsymptoticAddBasisOfOrder_of_infinite_int_simultaneous_prefix_card` | Proved under simultaneous quantifier order; literal pointwise reading refuted for `h = 3` in `PointwiseBalanceCounterexample.lean` (equivalent when `h = 2`) |
| Theorem 1.3 (L124–126; Section 4, L197–236) | `isMinimalAsymptoticAddBasisOfOrder_of_zero_mem_first_and_consecutive`, `isMinimalAsymptoticAddBasisOfOrder_of_zero_mem_first_and_int_consecutive`, `isMinimalAsymptoticAddBasisOfOrder_of_zero_mem_and_consecutive` | Strict generalization of Theorem E witnessed by `exists_partition_minimal_not_all_consecutive` |
| Remark 1.4 (L127–128) | `int_isLeast_logb_two_lt_ceil_add_one`, `nat_isLeast_logb_two_lt_ceil_add_one`, `int_isLeast_log_div_log_lt_ceil_add_one`, `nat_isLeast_log_div_log_lt_ceil_add_one` | `IsLeast` characterizations in `ℤ` and `ℕ` |
| Lemma 2.1 (L131–133) | `isAsymptoticAddBasisOfOrder_iUnion_binaryPowerBasis` | Generalized to arbitrary `h` and arbitrary coverings |
| Lemma 2.2 (L135–156) | `exists_disjoint_nonempty_fin_sum_two_pow_eq_of_modEq`, `exists_disjoint_nonempty_subset_sum_two_pow_eq_of_modEq`, `not_forall_exists_disjoint_nonempty_fin_sum_two_pow_eq_of_modEq` | Adjusted formulation adding `∀ i, w i ≤ w (Fin.last s)` plus literal disproof in `## Formalization Notes` |
