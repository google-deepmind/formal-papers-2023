# Prefixes of the Fibonacci word (`arXiv:2302.04640v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of Jeffrey Shallit's paper
*"Prefixes of the Fibonacci word"* (`arXiv:2302.04640v2`), proved under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record minor statement discrepancies identified while formalizing Jeffrey Shallit,
*"Prefixes of the Fibonacci word"* (`arXiv:2302.04640v2`).

### 1. Negative-Index Lucas Reflection Sign (Section 2, line 141 of `mprop6.tex` in `arXiv:2302.04640v2`)

- **Source location**: Section 2, p. 2 (`mprop6.tex`, lines 138–142 of `arXiv:2302.04640v2`).
- **Source statement**: After recalling the Binet formulas $F_n = (\alpha^n - \beta^n)/\sqrt{5}$ and
  $L_n = \alpha^n + \beta^n$ (where $\alpha = (1 + \sqrt{5})/2$ and $\beta = (1 - \sqrt{5})/2$),
  lines 138–142 write:
  > $L_n = \alpha^n + \beta^n$, which also serve to define $F_n$ and $L_n$ for negative indices.
  > Note that $F_{-n} = (-1)^{n+1} F_n$ and $L_{-n} = (-1)^{n+1} L_n$ for all integers $n$.
- **Note**: Because $\alpha \beta = -1$, we have $\alpha^{-n} = (-1)^n \beta^n$ and
  $\beta^{-n} = (-1)^n \alpha^n$. Subtracting gives $F_{-n} = (-1)^{n+1} F_n$
  (`Int.fib_neg_natCast`, `Papers.arxiv_2302_04640.coe_intFib_neg`), whereas adding gives
  $$L_{-n} = \alpha^{-n} + \beta^{-n} = (-1)^n (\beta^n + \alpha^n) = (-1)^n L_n,$$
  with exponent $n$ rather than $n + 1$. Since $L_n \ne 0$ for every $n \in \mathbb{Z}$, the
  expression $(-1)^{n+1} L_n$ has the opposite sign for every integer $n$ (for instance, at $n = 0$
  it gives $-L_0 = -2$ rather than $L_0 = 2$). The paper's own derivations in Section 3 (lines 434
  and 463 of `mprop6.tex`) use the Binet reflection sign $L_{-k} = (-1)^k L_k$.
- **Lean 4 counterexamples and amended statements** (`Papers/arxiv_2302_04640/FibonacciEstimates.lean`):
  - Counterexamples to $(-1)^{n+1} L_n$:
    `Papers.arxiv_2302_04640.intLucas_zero_ne_neg` ($n = 0$) and
    `Papers.arxiv_2302_04640.coe_intLucas_neg_ne_neg_one_zpow_add_one` (for all $n \in \mathbb{Z}$).
  - Amended statements:
    `Int.lucas_neg_natCast` ($L_{-n} = (-1)^n L_n$ for all $n \in \mathbb{N}$) and
    `Papers.arxiv_2302_04640.coe_intLucas_neg` ($L_{-n} = (-1)^n L_n$ for all $n \in \mathbb{Z}$).

### 2. Case 2 Crossover Threshold at $i = 7$ (Section 3, line 423 of `mprop6.tex` in `arXiv:2302.04640v2`)

- **Source location**: Section 3, proof of Theorem 5, Case 2 (`mprop6.tex`, lines 422–425 of
  `arXiv:2302.04640v2`).
- **Source statement**: After proving $\rho(2k + 2, k + 1) \ge \rho(2k + 1, k + 1) > 0$ for
  $k \ge 4$ and $\rho(2k + 1, k + 2) \le \rho(2k + 2, k + 2) < 0$ for $k \ge 1$, lines 422–425
  write:
  > Set $j' = \lceil i / 2 \rceil$. Hence $g(i, j') - f(i, j') \ge 0$ for $i \ge 6$ and
  > $g(i, j' + 1) - f(i, j' + 1) < 0$ for $i \ge 0$. It follows that if $n \in B_1$, and
  > $n = F_i - F_j - 1$ for some $i \ge 8$, then $e(n) \ge \min(g(i, j'), f(i, j' + 1))$.
- **Note**: At $i = 7$ ($j' = \lceil 7 / 2 \rceil = 4$), we have
  $g(7, 4) = (F_7 - F_4 - 1) / F_5 = (13 - 3 - 1) / 5 = 9 / 5$ and
  $f(7, 4) = (F_4 - 1) / F_2 = (3 - 1) / 1 = 2$, so $g(7, 4) - f(7, 4) = -1 / 5 < 0$. Thus
  $g(i, j') - f(i, j') \ge 0$ holds for $i = 6$ and for all $i \ge 8$, rather than for all
  $i \ge 6$. This does not affect the proof of Theorem 5: the very next sentence (line 425)
  restricts to $i \ge 8$, and the lower bound
  $\min(g(i, j'), f(i, j' + 1)) \le \max(f(i, j), g(i, j))$ holds for all $i \ge 3$ directly from
  monotonicity of $f$ and antitonicity of $g$.
- **Lean 4 counterexample and amended statements** (`Papers/arxiv_2302_04640/Case2Bounds.lean`):
  - Counterexample at $i = 7, j' = 4$:
    `Papers.arxiv_2302_04640.case2G_seven_four_lt_case2F` ($g(7, 4) < f(7, 4)$).
  - Exact valid domain ($i = 6$ and $i \ge 8$) and monotonicity crossover bound ($i \ge 3$):
    `Papers.arxiv_2302_04640.case2F_six_three_le_case2G`,
    `Papers.arxiv_2302_04640.case2F_ceil_half_le_case2G`, and
    `Papers.arxiv_2302_04640.min_case2_ceil_half_le_max`.

### 3. Strict vs. Non-Strict Inequality in `largest_index` (Section 4, lines 626–631 of `mprop6.tex` in `arXiv:2302.04640v2`)

- **Source location**: Section 4 (*Final remarks*), p. 9 (`mprop6.tex`, lines 626–631 of
  `arXiv:2302.04640v2`).
- **Source statement**: Lines 626–631 write:
  > Given a rational number $p/q < \alpha^2$, `Walnut` can also determine the largest $n$ for which
  > $e(n) < p/q$, as follows:
  > ```
  > def has_suff "?msd_fib Ex,y $suff(n,x,y) & p*y<q*x":
  > def largest_index "?msd_fib (~$has_suff(n)) & Am (m>n) => $has_suff(m)":
  > ```
- **Note**: The predicate `has_suff(n)` tests the strict inequality $p y < q x$, which holds
  if and only if $e(n) > p/q$ (`Papers.arxiv_2302_04640.lt_maxSuffixExponent_div_iff_walnut`).
  Consequently, its negation `~$has_suff(n)` asserts $e(n) \le p/q$ rather than $e(n) < p/q$, so
  `largest_index` determines the largest $n$ for which $e(n) \le p/q$
  (`Papers.arxiv_2302_04640.largest_index_le_div_iff_walnut`). Whenever the rational value
  $p/q < \alpha^2$ is attained as $e(m) = p/q$ for some $m$ exceeding the last index with
  $e(n) < p/q$, the two indices differ: for example, at $p = 2, q = 1$ ($2/1 < \alpha^2$), we have
  $e(5) = 5/3 < 2$ and $e(m) \ge 2$ for every $m \ge 6$, so $n = 5$ is the largest index with
  $e(n) < 2/1$, whereas $e(6) = 2$ causes `largest_index` to be false at $n = 5$.
- **Lean 4 counterexample and amended statement** (`Papers/arxiv_2302_04640/Main.lean`):
  - Counterexample at $p = 2, q = 1$:
    `Papers.arxiv_2302_04640.maxSuffixExponent_five_lt_two`,
    `Papers.arxiv_2302_04640.two_le_maxSuffixExponent_of_six_le`,
    `Papers.arxiv_2302_04640.maxSuffixExponent_six_eq_two`, and
    `Papers.arxiv_2302_04640.not_largest_index_walnut_five_two_one`.
  - Characterization of printed `largest_index` ($e(n) \le p/q$):
    `Papers.arxiv_2302_04640.largest_index_le_div_iff_walnut`.
  - Amended formula using `emmpq` ($p y \le q x$) for $e(n) < p/q$:
    `Papers.arxiv_2302_04640.largest_index_lt_div_iff_walnut`.

## Source & Attribution

- **Title**: *Prefixes of the Fibonacci word*
- **Author(s)**: Jeffrey Shallit (School of Computer Science, University of Waterloo)
- **Copyright**: Copyright © 2023 Jeffrey Shallit (retained under CC BY 4.0).
- **Source**: <https://arxiv.org/abs/2302.04640> (formalized version: `arXiv:2302.04640v2`, submitted 9 February 2023, updated 10 February 2023; arXiv `cs.FL`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) (<https://creativecommons.org/licenses/by/4.0/>, legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: The original work is provided on an "as-is" and "as-available" basis without warranties of any kind, as set forth in Section 5 of the `CC BY 4.0` legal code (<https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2302_04640/` and `Papers/arxiv_2302_04640/*.lean`) and companion documentation (`README.md`) are an AI-generated mathematical formalization adapted from `arXiv:2302.04640v2`. Mathematical definitions, automaton-assisted claims, lemmas, and theorems have been translated into machine-checked Lean 4 proofs. No endorsement by or affiliation with the original author or copyright holder is implied.

## Mathematical Overview and Scope

Let $\mathbf{f}[0..\infty) = 01001010\cdots$ be the infinite Fibonacci word (`List.fibonacciWord`),
the limit of the finite Fibonacci words $(X_i)_{i \ge 1}$ (`fibWordSeq`) with $X_1 = 1$, $X_2 = 0$,
and $X_n = X_{n-1} X_{n-2}$ for $n \ge 3$. For a nonempty finite word $x$, its minimal period is
$\mathrm{per}(x)$ (`List.minimalPeriod x`) and its exponent is $\exp(x) = |x| / \mathrm{per}(x)$
(`wordExponent x`). For each prefix length $n \ge 1$, let

$$e(n) = \max \{\exp(s) \mid s \ne \varepsilon \text{ is a suffix of } \mathbf{f}[0..n-1]\}$$

(`maxSuffixExponent n`), and for $\gamma \in \mathbb{R}$ let
$M_\gamma = \{n \ge 1 \mid e(n) \ge \gamma\}$ (`thresholdSet γ`). Writing
$\alpha = (1 + \sqrt{5})/2$ (`Real.goldenRatio`), the paper establishes two principal results:

1. **Exact characterization and Fibonacci automaton for $G = M_{\alpha^2}$ (Section 2 & Figure 1)**:
   For $n \ge 2$, the prefix $\mathbf{f}[0..n-1]$ (`fibPrefix n`) has a suffix of exponent strictly
   exceeding $\alpha^2$ (equivalently $\ge \alpha^2$, by irrationality of $\alpha^2$,
   `goodSet_eq_thresholdSet`) if and only if $n$ belongs to neither of the two explicit Fibonacci
   difference sets
   $$B_1 = \{F_i - F_j - 1 \mid i \ge 5,\; 3 \le j \le i - 2\}, \qquad
     B_2 = \{F_i - F_{2j+1} \mid i \ge 5,\; 1 \le j \le (i - 3)/2\}.$$
   Every step verified in the paper using the `Walnut` theorem prover — the prefix minimal-period
   theorem of Currie and Saari [Cor. 4], the first-order predicates (`isfib`, `evenfib`, `oddfib`,
   `adjfib`, `ffactoreq`, `suff`, `shift`, `phi2n`, `good`, `b1`, `b2`), the 12-state `msd_fib`
   deterministic finite automaton in Figure 1 (`good.pdf`), Lemmas 1 and 2, and the partition
   $G = \mathbb{N}_{\ge 2} \setminus (B_1 \cup B_2)$ — is proved under standard Lean axioms via
   finite Fibonacci word combinatorics, Zeckendorf numeration (`Nat.zeckendorf`, `Nat.fibSuccShift`),
   and singular word obstructions (`singularFibWord`, `tailFibWord`).
2. **Quantitative lower bound on $e(n)$ (Section 3, Theorem 5)**:
   For every $n \ge 1$,
   $$e(n) \ge \alpha^2 - 3 n^{-1/2},$$
   established by combining Binet identities on `Nat.fib`, `Nat.lucas`, `Int.fib`, and `Int.lucas`
   with crossover analyses of $(f(i, j), g(i, j))$ on $B_1$ and $(r(i, j), s(i, j))$ on $B_2$. This
   yields an explicit quantitative bound `(3 / ε)^2 ≤ n → n ∈ M_{α^2 - ε}` recovering Proposition 2
   of Mignosi, Restivo, and Salemi (1998) that $M_{\alpha^2 - \epsilon}$ contains all but finitely
   many natural numbers (`finite_compl_thresholdSet_goldenRatio_sq_sub`).

Figures 2 and 3 (`fig3a.png`, `fig3.png`) are illustrative plots of the crossover curves at $i = 20$
and $i = 30$; the general crossover inequalities they illustrate are proved for all $i, j$ in
`Case2Bounds.lean` and `Case3Bounds.lean`. Section 4's rational-threshold `Walnut` characterizations
(`emmpq`, `has_suff`, `largest_index`) are formalized in `Main.lean` (the closing sentence of
Section 4 suggesting a potential future formula for $(F_{k+1} - 1)/F_{k-1}$ is an open remark rather
than a proved result of the paper). Minor statement discrepancies in Section 2 (line 141), Section 3
(line 423), and Section 4 (lines 626–631) are documented with machine-checked counterexamples and
amended statements in `## Formalization Notes`.

## Section-to-Module Mapping

| Paper Section | Content | Lean 4 Module | Key Declarations |
|:--- |:--- |:--- |:--- |
| **Section 1** | Infinite & finite Fibonacci words, minimal periods, word exponents, $\alpha$-powers, $e(n)$, $M_\gamma$ | `Papers/arxiv_2302_04640/Defs.lean` | `wordExponent`, `IsAlphaPower`, `ententeWord`, `underfundWord`, `fibWordSeq`, `fibPrefix`, `HasPeriodicSuffix`, `maxSuffixExponent`, `thresholdSet`, `goodSet`, `goodSet_eq_thresholdSet`, `badSet1`, `badSet2`, `mem_badSet1_iff_walnut`, `mem_badSet2_iff_walnut` |
| **Section 2** | Currie–Saari prefix periods, Lemmas 1 & 2, sufficiency for $G$ | `Papers/arxiv_2302_04640/Prefixes.lean` | `minimalPeriod_fibPrefix_eq_fib`, `exists_minimalPeriod_fibPrefix_eq_fib`, `hasPeriod_and_hasPeriodicSuffix_of_badSet1`, `hasPeriodicSuffix_and_of_badSet1`, `hasPeriod_or_hasPeriodicSuffix_of_badSet1`, `hasPeriod_of_badSet2`, `hasPeriodicSuffix_self_of_badSet2`, `hasPeriodicSuffix_of_badSet2`, `mem_goodSet_of_not_mem_badSet1_of_not_mem_badSet2` |
| **Section 2** | Singular Fibonacci words, necessity on $B_1$ & $B_2$, partition of $G$, initial elements | `Papers/arxiv_2302_04640/GoodSet.lean` | `singularFibWord`, `not_hasPeriod_singularFibWord_of_lt`, `tailFibWord`, `not_hasPeriod_tailFibWord_of_lt`, `not_mem_goodSet_of_mem_badSet1`, `not_mem_goodSet_of_mem_badSet2`, `mem_goodSet_iff_not_mem_badSet`, `not_mem_goodSet_iff_walnut`, `initial_elements_badSet1`, `initial_elements_badSet2`, `initial_elements_goodSet` |
| **Section 2 & Fig. 1** | First-order `Walnut` predicates and 12-state `msd_fib` `DFA` (`good.pdf`) | `Papers/arxiv_2302_04640/Automaton.lean` | `IsEvenFibPos`, `IsAdjFib`, `FibFactorEq`, `hasPeriodicSuffix_iff_walnut`, `WalnutPhi2n`, `walnutPhi2n_iff_eq_floor`, `WalnutGood`, `walnutGood_iff_mem_goodSet`, `IsValidMsdFib`, `msdFibVal`, `zeckendorfToMsdFib`, `goodDfa`, `goodDfaAccepts`, `goodDfaAccepts_iff_not_mem_badSet`, `mem_goodDfa_accepts_iff_valid_and_not_mem_badSet`, `goodDfaAccepts_zeckendorfToMsdFib_iff` |
| **Sections 2–3** | Real Binet formulas, negative-index reflection laws, Eq. (1), Lemmas 3 & 4 | `Papers/arxiv_2302_04640/FibonacciEstimates.lean` | `coe_natLucas_eq_binet`, `coe_intFib_eq_binet`, `coe_intLucas_eq_binet`, `coe_intFib_neg`, `coe_intLucas_neg`, `intFib_mul_add_two_sub`, `goldenRatio_sq_add_lt_fib_add_two_div`, `fib_add_two_div_lt_goldenRatio_sq_add`, `goldenRatio_sq_add_lt_fib_odd_add_one_div`, `fib_odd_add_one_div_lt_goldenRatio_sq_add`, `fib_add_one_add_one_sq_le`, `hundred_mul_fib_le_fib_sq`, `fib_two_mul_add_two_le`, `eight_mul_fib_le_fib_sq`, `ten_thousand_mul_fib_le_fib_sq`, `fib_sq_mul_fib_le`, `four_mul_fib_le_fib_sq` |
| **Section 3** | Case 2 (`B_1`) crossover functions $f, g, \rho$ and lower bound | `Papers/arxiv_2302_04640/Case2Bounds.lean` | `case2F`, `case2G`, `case2Rho`, `five_mul_case2Rho_odd`, `five_mul_case2Rho_even`, `case2F_six_three_le_case2G`, `case2G_seven_four_lt_case2F`, `min_case2_ceil_half_le_max`, `case2_odd_subcase_identity`, `case2_even_subcase_identity`, `case2_bound` |
| **Section 3** | Case 3 (`B_2`) crossover functions $r, s, \psi$, Eq. (4), and lower bounds | `Papers/arxiv_2302_04640/Case3Bounds.lean` | `case3R`, `case3S`, `case3Psi`, `case3Psi_add_one_sub`, `five_mul_case3Psi_six_mul`, `five_mul_case3Psi_six_mul_add_five`, `min_case3_div_six_le_max`, `case3_subcase_a0_identity`, `case3_subcase_a1_identity`, `case3_subcase_a2_identity`, `case3_subcase_a3_identity`, `case3_bound_one`, `case3_bound_ge_two` |
| **Sections 1–4** | Figure 1 `DFA`–`goodSet` bridge & regularity, Theorem 5, cofiniteness of $M_{\alpha^2 - \epsilon}$, Section 4 Final Remarks | `Papers/arxiv_2302_04640/Main.lean` | `goodDfaAccepts_iff_mem_goodSet`, `goodDfaAccepts_zeckendorfToMsdFib_iff_mem_goodSet`, `mem_goodDfa_accepts_iff`, `zeckendorfToMsdFib_mem_goodDfa_accepts_iff`, `isRegular_goodSet_msdFib`, `goldenRatio_sq_sub_three_div_sqrt_le_maxSuffixExponent`, `goldenRatio_sq_sub_three_mul_rpow_le_maxSuffixExponent`, `exists_suffix_wordExponent_ge_goldenRatio_sq_sub`, `mem_thresholdSet_goldenRatio_sq_sub_of_le`, `eventually_mem_thresholdSet_goldenRatio_sq_sub`, `finite_compl_thresholdSet_goldenRatio_sq_sub`, `mem_thresholdSet_div_iff_walnut`, `lt_maxSuffixExponent_div_iff_walnut`, `largest_index_le_div_iff_walnut`, `largest_index_lt_div_iff_walnut` |
