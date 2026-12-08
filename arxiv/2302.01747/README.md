# Approximation by Egyptian Fractions and the Weak Greedy Algorithm

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All discrepancies below refer to the compiled LaTeX source of Hùng Việt Chu, *Approximation by Egyptian fractions and the weak greedy algorithm* (`arXiv:2302.01747`).

### 1. Subsection 5.3 (`arXiv:2302.01747`, lines 540–543): Initial Term $a_1 = F_2 = 1$

- **Source statement**: Subsection 5.3 sets $(a_n)_{n=1}^\infty = (F_{n+1})_{n=1}^\infty = (1, 2, 3, 5, 8, \dots)$ and $(b_n)_{n=1}^\infty = (3, 5, 7, 13, 20, \dots)$ (with $b_1 = 3$), and writes that the sequence $(b_n)_{n=1}^\infty$ satisfies `\eqref{e17}` and yields a weak greedy approximation of $\theta = \sum_{n=1}^\infty 1 / b_n$ with greedy denominators $a_n = G(\theta - \sum_{i=1}^{n-1} 1 / b_i)$.
- **Note**: For every $\theta \in (0, 1]$, the greedy denominator satisfies $G(\theta) = \lfloor 1/\theta \rfloor + 1 \ge 2$, whereas $a_1 = F_2 = 1$. Moreover, the upper bound $1 / (a_1 - 1) - 1 / (a_2 - 1)$ in `\eqref{e17}` has denominator $a_1 - 1 = 0$ at $n = 1$, and the lower bound in `\eqref{e17}` at $n = 1$ with $b_1 = 3$ evaluates to $1 / F_2 - 1 / F_3 = 1 - 1/2 = 1/2 \not< 1/3$.
- **Lean counterexample & amended statements** (`Papers/arxiv_2302_01747/Applications.lean`):
  - Counterexample: `fib_errata_n1_counterexample` proves `Nat.fib 2 = 1`, `∀ θ ∈ Set.Ioc (0 : ℝ) 1, greedyDenom θ ≠ Nat.fib 2`, and `¬ ((1 : ℝ) / Nat.fib 2 - (1 : ℝ) / Nat.fib 3 < (1 : ℝ) / 3)`.
  - Amended statements: `fib_tail_representation` proves that $\theta = \sum_{n=0}^\infty 1 / \mathrm{fibApproxSeq}(n) \in (5/6, 1)$, `fibApproxSeq` is a weak greedy approximation of $\theta$, and both `\eqref{e17}` and $F_{n+2} = G(\theta - \sum_{i < n} 1 / \mathrm{fibApproxSeq}(i))$ hold for every $n \ge 1$ (corresponding to $n \ge 2$ in 1-based indexing). Additionally, `fib_shifted_wgaa` proves that shifting to $a'_n = F_{n+3}$ (`0`-indexed, i.e., $a'_n = F_{n+2}$ in 1-based indexing, starting at $F_3 = 2$) with $b'_n = \mathrm{fibApproxSeq}(n + 1) = (5, 7, 13, 20, \dots)$ satisfies `\eqref{e17}` and yields a WGAA representation from the very first term onward.

### 2. Subsection 5.3 (`arXiv:2302.01747`, lines 545–548): Floor Formula at $n = 2$

- **Source statement**: For $n > 1$, Subsection 5.3 states that
  $$b_n = \left\lfloor \frac{F_{n+1} F_{n+2}}{F_n} \right\rfloor = \begin{cases} F_{n+3} & \text{if } n \text{ is even}, \\ F_{n+3} - 1 & \text{if } n \text{ is odd}. \end{cases}$$
- **Note**: At $n = 2$ (which is even with $n > 1$), $F_2 = 1$ and Cassini's identity gives $F_3 F_4 / F_2 = F_5 + (-1)^2 / F_2 = 5 + 1 = 6$, so $\lfloor F_3 F_4 / F_2 \rfloor = 6 = F_5 + 1 \ne F_5$. Furthermore, taking $b_2 = 6$ violates `\eqref{e17}` at $n = 2$ since $1 / F_3 - 1 / F_4 = 1/2 - 1/3 = 1/6 \not< 1/6$, whereas the parity branch $b_2 = F_5 = 5$ satisfies `\eqref{e17}` at $n = 2$. For all even $n \ge 4$, $F_n \ge F_4 = 3 > 1$, so $\lfloor F_{n+1} F_{n+2} / F_n \rfloor = F_{n+3}$ holds without exception.
- **Lean counterexample & amended statement** (`Papers/arxiv_2302_01747/Applications.lean`):
  - Counterexample: `fib_errata_n2_counterexample` proves `⌊((Nat.fib 3 : ℝ) * Nat.fib 4) / Nat.fib 2⌋₊ = 6`, `Nat.fib 5 = 5`, and `¬ ((1 : ℝ) / Nat.fib 3 - (1 : ℝ) / Nat.fib 4 < (1 : ℝ) / 6)`.
  - Amended statement: `fib_floor_formula` proves that for all $m \ge 2$, $\lfloor F_{m+1} F_{m+2} / F_m \rfloor$ equals $F_{m+3} - 1$ when $m$ is odd, $F_5 + 1 = 6$ when $m = 2$, and $F_{m+3}$ when $m \ge 4$ is even.

## Source & Attribution

- **Title**: *Approximation by Egyptian Fractions and the Weak Greedy Algorithm*
- **Author(s)**: Hung Viet Chu
- **Copyright**: Copyright © 2023 Hung Viet Chu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.01747 (`arXiv:2302.01747v2`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete formalization in Lean 4 of Sections 1–5 of Hùng Việt Chu's paper *Approximation by Egyptian fractions and the weak greedy algorithm* (`arXiv:2302.01747`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

All declarations live in `namespace Papers.arxiv_2302_01747` under `Papers/arxiv_2302_01747/`.

### Indexing Convention

In the paper, sequences $(a_n)_{n=1}^\infty$ and $(b_n)_{n=1}^\infty$ are indexed starting at $n = 1$, with partial remainders $\theta - \sum_{i=1}^{n-1} 1 / b_i$. In Lean, sequences are formalized as `0`-indexed functions `a b : ℕ → ℕ` (so `a 0` corresponds to $a_1$, `b 0` corresponds to $b_1$, and `partialInvSum b n = ∑ i ∈ Finset.range n, (1 : ℝ) / b i` corresponds to $\sum_{i=1}^{n-1} 1 / b_i$).

## Module Structure & Source Correspondence

| Module | Paper Section | Main Formalized Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2302_01747/Defs.lean` | Section 1 (`\label{intro}`, Definition 1.1) | `greedyDenom` ($G(\theta) = \lfloor 1/\theta \rfloor + 1$, via `PaperLib`'s `Real.egyptianGreedyStep`), `greedyDenom_eq_iff`, `partialInvSum`, `IsGreedyUnderapprox` (GUA), `isGreedyUnderapprox_iff_eq_egyptianGreedy`, `IsGreedyUnderapprox.step_sq_sub_add_one` (`\eqref{e1}`), `IsWgaa` ($(t, \Lambda)$-WGAA), `IsProducedByWgaa`, `IsWeakGreedyApprox` (Definition 1.1), `isWeakGreedyApprox_iff_hasSum` (`\eqref{e6}` superfluous) |
| `Papers/arxiv_2302_01747/Convergence.lean` | Section 2 (`\label{conv}`, Propositions 2.1–2.2) | `wgaa_inv_between` (`\eqref{e8}`), `IsWgaa.tendsto_a_atTop` and `IsWgaa.hasSum` (Proposition 2.1 / `\ref{p5}`), `IsSpecialWgaa` ($\mathcal{G}(t)$), `specialWgaa_four_thirds_outperforms_gua` ($1/3 + 1/17 < 1/4 + 1/7 < 19/48$), `IsSpecialWgaa.ratio_a_bounds` (`\eqref{e9}`–`\eqref{e10}`), `IsSpecialWgaa.ratio_b_one_ge`, `IsSpecialWgaa.tendsto_ratio_b`, and `IsSpecialWgaa.tendsto_ratio_b_one` (Proposition 2.2 / `\ref{p1}`) |
| `Papers/arxiv_2302_01747/Range.lean` | Section 3 (`\label{gen}`, Example 3.1, Propositions 3.2 & 3.5, Corollaries 3.3 & 3.6, Remarks 3.4 & 3.7) | `example_three_fourths_not_producedByWgaa` (Example 3.1 / `\ref{ex1}`), `not_producedByWgaa_iff_tendsto_ratio_one` (Proposition 3.2 / `\ref{p2}`), `producedByWgaa_iff_frequently_ratio_gt` (Corollary 3.3 / `\ref{c1}`), `strict_underapprox_ratio_tendsto_one` (Remark 3.4), `exists_theta_seq_of_monotone` (Theorem 3.5 / `\ref{m1}`), `exists_two_theta_seq_of_not_strictMono`, `exists_wgaa_iff_not_tendsto_ratio_one` (Corollary 3.6 / `\ref{c2}`), `e17_imp_e8` (Remark 3.7) |
| `Papers/arxiv_2302_01747/Uniqueness.lean` | Section 4 (`\label{unique}`, Propositions 4.1 & 4.3, Corollaries 4.2 & 4.4) | `SatisfiesE8`, `HasUniqueE8Step`, `unique_of_e8_iff` (Proposition 4.1 / `\ref{p3}`), `unique_representation_of_sufficient` (Corollary 4.2 / `\ref{c3}`), `necessary_of_unique_representation` (Proposition 4.3 / `\ref{p4}`), `necessary_divisibility_and_growth_of_unique` (Corollary 4.4) |
| `Papers/arxiv_2302_01747/Applications.lean` | Section 5 (`\label{seq}`, Subsections 5.1–5.3) | `representation_of_e17`, `geom_isProducedByWgaa`, `geom_dvd_wgaa`, `geom_not_dvd_wgaa`, `geom_concrete_examples`, `geom_two_three_theta_approx`, `geom_two_four_theta_approx` (Subsection 5.1); `arith_not_producedByWgaa`, `arith_dvd_approx`, `arith_two_one_closed_form`, `arith_not_dvd_approx`, `arith_three_two_closed_form` (Subsection 5.2); `fib_cassini_int`, `fib_floor_formula`, `fib_tail_representation`, `fib_shifted_wgaa`, `fib_errata_n1_counterexample`, `fib_errata_n2_counterexample` (Subsection 5.3) |
