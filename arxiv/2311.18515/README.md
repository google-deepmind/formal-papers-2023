# The Euler-Glaisher Theorem over Totally Real Number Fields

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *The Euler-Glaisher Theorem over Totally Real Number Fields* by Se Wook
Jang, Byeong Moon Kim, and Kwang Hoon Kim (`arXiv:2311.18515v1`), proved in Lean with standard
axioms (`propext`, `Classical.choice`, `Quot.sound`) and zero additional axiom assumptions.

## Formalization Notes

Formalization notes for Se Wook Jang, Byeong Moon Kim, and Kwang Hoon Kim, *"The Euler-Glaisher
Theorem over Totally Real Number Fields"*, `arXiv:2311.18515v1` (`main.tex`,
lines 1–336). None of the items below affect the paper's main partition, generating-function,
Euler-Glaisher, or chain-partition theorems.

### 1. Degree Hypothesis $n \ge 2$ in Lemma 2.3

- **Source location**: `main.tex`, lines 66–75 (`arXiv:2311.18515v1`,
  Section 2, Lemma 2.3 `\label{ndissol}`).
- **Note**: Lemma 2.3 states that for $n, a_1, a_2, \ldots, a_n \in \mathbb{Z}^+$,
  there are finitely many $a_0 \in \mathbb{Z}^+$ such that $a_n x^n - a_{n-1} x^{n-1} + \cdots +
  (-1)^n a_0 = 0$ has $n$ distinct positive solutions. Its proof (lines 70–75) invokes Rolle's
  theorem to choose the smallest positive root $\alpha$ of $f'(x) = 0$ among $n - 1$ positive
  roots, which requires $n \ge 2$. When $n = 1$ and $a_1 = 1$, $f'(x) = 1$ has no roots and the
  linear equation $x - a_0 = 0$ has the unique positive solution $x = a_0$ for every
  $a_0 \in \mathbb{Z}^+$.
- **Counterexample witness**: `Papers.arxiv_2311_18515.infinite_pos_const_has_one_pos_root_deg_one`
  (`Papers/arxiv_2311_18515/BasicDefinitions.lean`) proves that at $n = 1$ and $a_1 = 1$, the set of
  $a_0 \in \mathbb{Z}^+$ for which `altSignPoly 1 (fun _ ↦ 1) a₀` has $1$ positive real root equals
  $\mathbb{Z}^+$ and is infinite.
- **Formalized statement**: `Papers.arxiv_2311_18515.finite_pos_const_of_n_distinct_pos_roots`
  (`Papers/arxiv_2311_18515/BasicDefinitions.lean`) proves Lemma 2.3 under the sharp hypothesis
  $2 \le n$. The unlabelled corollary immediately following Lemma 2.3 (`main.tex`, lines 77–82)
  holds for all $n \ge 1$ without modification (`finite_totallyPosAlgInt_natDegree_eq_trace_lt`), as
  its $n = 1$ case is bounded directly by $\mathrm{tr}(\alpha) = a_0 < M$ and its inductive step
  applies Lemma 2.3 only to derivatives $f^{(r)}$ of degree $n - r \ge 2$.

### 2. Cumulative vs. Exact-Length Counts in Example 4

- **Source location**: `main.tex`, lines 311–321 (`arXiv:2311.18515v1`,
  Section 5, Example 4).
- **Notation discrepancy**: Section 5 (line 258) defines $p(\succeq, m, \delta)$ as the number of
  chain partitions of $\delta$ with *at most* $m$ parts, matching Theorem 5.1 (where $x_i \succeq 0$
  allows $x_m = 0$ and $\lim_{m \to \infty} p(\succeq, m, \delta) = p(\succeq, \delta)$). In
  Example 4 over $K = \mathbb{Q}(\sqrt{3})$ at $\delta = 7 + 2\sqrt{3}$, lines 314–319 write
  $p(\succeq, 1, 7 + 2\sqrt{3}) = 1$, $p(\succeq, 2, 7 + 2\sqrt{3}) = 3$, and
  $p(\succeq, 3, 7 + 2\sqrt{3}) = 2$, tabulating the chain partitions of *exact* length $m$ (and
  correspondingly solutions with $x_m \ne 0$).
- **Verified values**: On the canonical model `QSqrt3` ($\mathbb{Q}(\sqrt{3})$) in
  `Papers/arxiv_2311_18515/ChainPartitions.lean`, the cumulative at-most-$m$-part counts
  `chainPartCountLe QSqrt3 m delta4` for $m = 1, 2, 3$ are $1, 4, 6$
  (`chainPartCountLe_delta4_one`, `chainPartCountLe_delta4_two`, `chainPartCountLe_delta4_three`),
  while the exact-$m$-part counts `chainPartCountEq QSqrt3 m delta4` are $1, 3, 2$
  (`chainPartCountEq_delta4_one`, `chainPartCountEq_delta4_two`, `chainPartCountEq_delta4_three`).

### 3. Hand-Computed Counts in the Closing Remark on $\mathbb{Q}(\sqrt{3})$

- **Source location**: `main.tex`, lines 323–325 (`arXiv:2311.18515v1`,
  Section 5, closing unnumbered Remark).
- **Calculation discrepancy**: Over $K = \mathbb{Q}(\sqrt{3})$, the closing Remark compares the
  number of chain partitions of $\delta$ into distinct parts with the number of chain partitions of
  $\delta$ whose parts lie outside the prime ideal $(1 + \sqrt{3})$ above $2$ (characterized by
  $a + b$ odd for $a + b\sqrt{3} \in \mathbb{Z}[\sqrt{3}]$), reporting $(4, 4)$ at
  $\delta = 7 + 2\sqrt{3}$ and $(7, 5)$ at $\delta = 9 + 2\sqrt{3}$. Among the six chain partitions
  of $7 + 2\sqrt{3}$, four have distinct parts, while only two — $(7 + 2\sqrt{3})$ and
  $(1, 1, 5 + 2\sqrt{3})$ — have all parts outside $(1 + \sqrt{3})$ (since $6 + 2\sqrt{3}$,
  $5 + \sqrt{3}$, and $3 + \sqrt{3}$ each have $a + b$ even). At $9 + 2\sqrt{3}$, eight chain
  partitions have distinct parts and five avoid $(1 + \sqrt{3})$.
- **Verified values and qualitative conclusion**: In `Papers/arxiv_2311_18515/ChainPartitions.lean`,
  `distinctChainPartCount_delta4` ($= 4$), `avoidingIdealChainPartCount_delta4` ($= 2$),
  `distinctChainPartCount_delta5` ($= 8$), and `avoidingIdealChainPartCount_delta5` ($= 5$) certify
  the exact counts on `QSqrt3`, and `distinct_ne_avoiding_idealOneAddSqrt3_delta4` and
  `distinct_ne_avoiding_idealOneAddSqrt3_delta5` confirm at both elements the Remark's conclusion
  that Euler's partition theorem does not hold when restricted to chain partitions.

## Source & Attribution

- **Title**: *The Euler-Glaisher Theorem over Totally Real Number Fields*
- **Author(s)**: Se Wook Jang, Byeong Moon Kim, Kwang Hoon Kim
- **Copyright**: Copyright © 2023 Se Wook Jang, Byeong Moon Kim, Kwang Hoon Kim (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.18515 (`arXiv:2311.18515v1`, version `arXiv:2311.18515v1`, submitted 2023-11-30); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all compiled mathematical content in Sections 2–5 of
`main.tex` (stopping at `\end{document}` on line 336) in Lean with
standard axioms:

- **Canonical number-field carriers**: Totally real number fields are modeled via
  `[Field K] [NumberField K] [NumberField.IsTotallyReal K]` with ring of integers `𝓞 K`, ideals
  `Ideal (𝓞 K)`, and totally positive cone `totallyPosIntegers K` defined via
  `NumberField.IsTotallyPositive`.
- **Finiteness and partition foundations (Section 2)**: Classical Euler and Glaisher partition
  identities over $\mathbb{Z}^+$, root-bound finiteness for alternating-sign real polynomials of
  degree $n \ge 2$, finiteness of totally positive algebraic integers with
  fixed degree and bounded trace, finiteness of $\alpha \in \mathcal{O}_K^+$ with bounded field
  trace, finiteness of additive decompositions $\delta = \alpha + \beta$, and finiteness of unordered partitions and ordered decompositions of any
  $\delta \in \mathcal{O}_K^+$.
- **Analytic $q$-series and formal power $q$-sums (Section 3)**: Analytic infinite-product
  generating functions for $|q| < 1$ over $H \subseteq \mathbb{Z}^+$, the
  commutative topological ring `FormalQSum K` ($\mathbb{R}[[q]]_{\mathcal{O}_K^+ \cup \{0\}}$) and
  restricted substructures ($\mathbb{R}[[q]]_H$), coefficientwise infinite sums and stabilizing
  infinite products, and the formal infinite-product generating functions for unrestricted and
  multiplicity-bounded partitions over $K$.
- **Ideal partitions and the Euler-Glaisher theorem over $K$ (Section 4)**: The $\mathfrak{p}$-adic
  valuation $\nu_{\mathfrak{p}}(\delta)$ on $\mathcal{O}_K \setminus \{0\}$, joint prime-ideal
  factorization of $(d)$ and $\mathfrak{a}$ for $d \in \mathbb{Z}^+ \cap \mathfrak{a}$, the ideal
  partition set $S = \mathcal{O}_K^+ \setminus \bigcup_{j=0}^\infty (\mathfrak{a}(d^j) \setminus
  (d^{j+1}))$, the formal product and partition count identity $p(''\mathcal{O}_K^+ \setminus
  \mathfrak{a}'', \delta) = p(''S''(\le d - 1), \delta)$ (Theorem 4.1), the Euler-Glaisher theorem
  $p(''\mathcal{O}_{K,d}^+'', \delta) = p(''\mathcal{O}_K^+''(\le d - 1), \delta)$ (Corollary 4.2), and worked instantiations on $K = \mathbb{Q}(\sqrt{2})$ (Examples 1–3).
- **Chain partitions (Section 5)**: The cone partial order $\alpha \succeq 0$ on $\mathcal{O}_K$,
  uniqueness of sorted chain representatives, the explicit bijection $\phi \leftrightarrow \psi$
  between chain partitions of $\delta$ with at most $m$ parts and solutions to $\delta = x_1 + 2x_2
  + \cdots + m x_m$ ($x_i \succeq 0$), the infinite product identity
  $\sum_{\delta \in \mathcal{O}_K^+ \cup \{0\}} p(\succeq, \delta) q^\delta = \prod_{m=1}^\infty
  \sum_{\alpha \in \mathcal{O}_K^+ \cup \{0\}} q^{m\alpha}$ (Theorem 5.1), and worked benchmarks on
  $K = \mathbb{Q}(\sqrt{3})$ (Example 4 and closing Remark).

## Section-to-Module Mapping

| Paper Section | Module | Main Formalized Content |
|:--- |:--- |:--- |
| Section 2 (`main.tex`, lines 48–95) | `Papers/arxiv_2311_18515/BasicDefinitions.lean` | `totallyPosIntegers`, `Partition`, `partCount`, `partCountSub`, `euler_partition`, `glaisher_partition`, `finite_pos_const_of_n_distinct_pos_roots`, `finite_totallyPosAlgInt_natDegree_eq_trace_lt`, `finite_totallyPosIntegers_trace_le`, `finite_add_eq_totallyPosIntegers`, `finite_partitions_sum_eq` |
| Section 3 (`main.tex`, lines 96–175) | `Papers/arxiv_2311_18515/FormalQSums.lean` | `tsum_natPartCountIn_eq_tprod`, `tsum_natPartCountInLe_eq_tprod_geomSum`, `FormalQSum`, `qPow`, `formalQSumAddSubgroup`, `formalQSumSubring`, `multipliable_of_finite_coeff_ne`, `partGenFun_eq_tprod`, `partGenFunLe_eq_tprod_geomSum`, `partGenFunLe_eq_tprod_div` |
| Section 4 (`main.tex`, lines 176–255) | `Papers/arxiv_2311_18515/IdealPartitions.lean` | `padicOrderIdeal`, `idealPartitionSet`, `idealPartitionRayEquiv`, `tprod_sdiff_ideal_eq_tprod_idealPartitionSet`, `partCountSub_sdiff_ideal_eq_idealPartitionSet`, `euler_glaisher_totallyReal`, `QSqrt2` Examples 1–3 |
| Section 5 (`main.tex`, lines 257–326) | `Papers/arxiv_2311_18515/ChainPartitions.lean` | `TotallyNonnegInt`, `chainPartitions`, `chainPartitionsLe`, `weightedChainSolutions`, `chainPartitionWeightedSolEquiv`, `chainPartCountLe_eq_ncard_weightedChainSolutions`, `tsum_chainPartCount_eq_tprod`, `QSqrt3` Example 4 & Remark |
| Umbrella | `Papers/arxiv_2311_18515/` | Re-exports all four modules above |
