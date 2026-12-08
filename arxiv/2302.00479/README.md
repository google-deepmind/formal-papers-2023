# Characterising Solutions of Anomalous Cancellation (`arXiv:2302.00479v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All notes below refer to the compiled manuscript `sn-article.tex` (`arXiv:2302.00479v1`, *Characterising Solutions of Anomalous Cancellation*, by Satvik Saha, Sohom Gupta, Sayan Dutta, and Sourin Chatterjee).

### 1. Zero-Block Boundary Cases in `Lemma`  (`sn-article.tex:491-522`)

#### Source Claim

Lemma  (`sn-article.tex:491-500`) states:

> Let $N_k$ have property $P_k$ and at least one of the following hold.
> 1. $a = c$.
> 2. $a_i = b$ for all $1 \leq i \leq k$.
> 3. $c_i = b$ for all $1 \leq i \leq k$.
>
> Then, all the digits $a_i = c_i = b$, i.e.\ $N$ is a trivial solution for the $P_k$ problem.

Under the manuscript's Convention (`sn-article.tex:216-225`), a trivial solution of $P_{\ell; k}$ is either a repdigit $[dd\dots dd]$ ($a_i = c_i = b$) or a zero-block solution where any two of $a, b, c$ equal $0$.

#### Boundary Discrepancy and Counterexamples

The triviality conclusion ($\neg P^*_k$) holds unconditionally in all three cases. However, the proof (`sn-article.tex:507-520`) divides by $a$ in case (1) and by $b$ in cases (2) and (3), so the literal digit-equality clause $a_i = c_i = b$ does not hold on zero-block boundary solutions:

1. **Case (1) with $a = c = 0$ and $0 < b < B$**: In base $B = 10$ with $k = 1$, $(a, b, c) = (0, 1, 0)$ satisfies $P_1$ and $a = c = 0$, while $a_1 = 0 \neq 1 = b$ (`counterexample_trivial_2_case1` in `Papers/arxiv_2302_00479/Basic.lean`).
2. **Case (2) with $a = b = 0$ and $0 < c < B^k$**: In base $B = 10$ with $k = 1$, $(a, b, c) = (0, 0, 1)$ satisfies $P_1$ and $a_1 = 0 = b$, while $c_1 = 1 \neq 0 = b$ (`counterexample_trivial_2_case2` in `Papers/arxiv_2302_00479/Basic.lean`).
3. **Case (3) with $b = c = 0$ and $B^{k - 1} \leq a < B^k$**: Even with a nonzero leading digit $a_1 \neq 0$, in base $B = 10$ with $k = 1$, $(a, b, c) = (1, 0, 0)$ ($N_1 = 100$) satisfies $P_1$ and $c_1 = 0 = b$, while $a_1 = 1 \neq 0 = b$ (`counterexample_trivial_2_case3` in `Papers/arxiv_2302_00479/Basic.lean`).

#### Resolution in Lean

- `trivial_of_eq_or_const_of_hasPropP` (`Papers/arxiv_2302_00479/Basic.lean`) proves unconditionally under the exact hypotheses of Lemma  that $\neg\,\mathrm{HasPropPStar}\;B\;k\;k\;a\;b\;c$.
- `all_digits_eq_of_eq_or_const` (`Papers/arxiv_2302_00479/Basic.lean`) proves the digit equality $(\forall i,\; a_i = b) \land (\forall i,\; c_i = b)$ under the guards $b \neq 0$ and $(a = c \to a \neq 0)$.

### 2. Prime Even Base $B = 2$ in the Even-Base Maximal Solution (`sn-article.tex:289-292`)

#### Source Claim

Following Theorem , `sn-article.tex:289-292` observes:

> Theorem 2 guarantees that when the base $B$ is even, plugging in $b = B - 1$, $c_k = B - 2$ corresponds to the largest solution of $P^*_k$,
> $$a = \frac{1}{2}B^k - 1, \qquad b = B - 1, \qquad c = B^k - 2.$$

#### Boundary Discrepancy and Counterexample

Under the standing base assumption $B \geq 2$ (`sn-article.tex:187`), the smallest even base $B = 2$ ($B = 2m$ with $m = 1$) is prime, so by Theorem  (`sn-article.tex:297-299`) $P^*_k$ has no solutions in base $2$ (and $c_k = B - 2 = 0$, $a = 2^{k - 1} - 1 < 2^{k - 1}$). This is verified in `even_base_two_solutions_empty` (`Papers/arxiv_2302_00479/Structure.lean`).

#### Resolution in Lean

- `even_base_max_solution` (`Papers/arxiv_2302_00479/Structure.lean`) proves that for every composite even base $B = 2m$ with $m \geq 2$ and every $k \geq 1$, $N_{\max} = [mB^{k - 1} - 1,\; B - 1,\; B^k - 2]_B$ belongs to `solutionsPStar B k` and satisfies $N \leq N_{\max}$ for all $N \in \mathrm{solutionsPStar}\;B\;k$.

## Source & Attribution

- **Title**: *Characterising Solutions of Anomalous Cancellation*
- **Author(s)**: Satvik Saha, Sohom Gupta, Sayan Dutta, Sourin Chatterjee
- **Copyright**: Copyright © 2023 Satvik Saha, Sohom Gupta, Sayan Dutta, Sourin Chatterjee (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.00479 (`arXiv:2302.00479v1`); arXiv math.HO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, lemmas, propositions, theorems, corollaries, and worked base-$10$ and base-$3^2$ classifications from the compiled manuscript `sn-article.tex` (`arXiv:2302.00479v1`). All declarations live in `namespace Papers.arxiv_2302_00479`, are `sorry`-free, and depend only on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Layout

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2302_00479/`](Papers/arxiv_2302_00479/) | Public umbrella module re-exporting all five paper modules |
| [`Papers/arxiv_2302_00479/Basic.lean`](Papers/arxiv_2302_00479/Basic.lean) | Base-$B$ block concatenation (`concatBlocks`), properties $P_{\ell;k}$ (`HasPropP`) and $P^*_{\ell;k}$ (`HasPropPStar`), solution finset `solutionsPStar`, middle-digit extension (`extendNumber`, `extendNumberIter`), divisibility, and triviality lemmas |
| [`Papers/arxiv_2302_00479/UnevenBlocks.lean`](Papers/arxiv_2302_00479/UnevenBlocks.lean) | Trailing-zero reduction, block-size bound $\ell \le k$, non-vanishing last digit, ratio lower bound $bc/a \ge B$, and leading-digit bound $2a_1 < B$ |
| [`Papers/arxiv_2302_00479/Structure.lean`](Papers/arxiv_2302_00479/Structure.lean) | Trailing-block structure $c = [b \dots b\, c_k]$, closed-form formulas for $a$ and $c$, $\gcd$ constraints, the structure theorem, even-base maximal solution, prime-vs-composite criterion, and divisor lower bound |
| [`Papers/arxiv_2302_00479/Saturation.lean`](Papers/arxiv_2302_00479/Saturation.lean) | Quadratic upper bound $\frac{(B-2)(B-3)}{2}$, saturation threshold $k \ge \max\{5, 2\log_2(B-1)+2\}$, and complete classification of all base-$10$ solutions |
| [`Papers/arxiv_2302_00479/PrimePowers.lean`](Papers/arxiv_2302_00479/PrimePowers.lean) | Prime-power digit rigidity and reduction to $P^*_1$, prime-power saturation at $k = 1$, and complete classification of the base-$3^2$ family |

## Theorem Correspondence

| Source Reference (`sn-article.tex`) | Lean Declaration (`Papers.arxiv_2302_00479`) | Description |
|:--- |:--- |:--- |
| Definition 1 (`L201-214`) | `HasPropP`, `hasPropP_iff_digits`, `hasPropP_iff_rat_eq` | Property $P_{\ell;k}$: $(aB + b)c = a(bB^k + c)$ with $a < B^\ell, b < B, c < B^k$ |
| Definition 2 (`L226-229`) | `HasPropPStar`, `hasPropPStar_iff_digits`, `solutionsPStar` | Non-trivial property $P^*_{\ell;k}$: $P_{\ell;k}$ with $a \ge B^{\ell-1}$, $a,b,c > 0$, and not all digits equal |
| Proposition  (`L239-252`) | `hasPropP_extend_iff`, `hasPropPStar_extend_iff`, `extendNumber_mem_solutionsPStar_iff`, `card_solutionsPStar_le_succ` | Middle-digit extension $[a\,b\,c]_B \leftrightarrow [ab\,b\,bc]_B$ preserves $P_{\ell;k}$ and $P^*_{\ell;k}$ |
| Lemma  (`L463-480`) | `divisibility_of_hasPropP` | $a \mid bc$, $b \mid ac(B - 1)$, and $c \mid abB^k$ under $P_{\ell;k}$ |
| Lemma  (`L482-489`) | `trivial_of_zero_of_hasPropP`, `not_hasPropPStar_of_zero` | Any zero block among $a, b, c$ forces at least two of $a, b, c$ to be $0$ |
| Lemma  (`L491-522`) | `trivial_of_eq_or_const_of_hasPropP`, `all_digits_eq_of_eq_or_const`, `counterexample_trivial_2_case1`–`3` | Equality $a = c$ or constant $a$-digits $a_i = b$ or constant $c$-digits $c_i = b$ implies $\neg P^*_k$, and forces $a_i = c_i = b$ away from zero-block boundary cases (see `## Formalization Notes`) |
| Lemma  (`L558-572`) | `reduce_right_of_last_digit_zero`, `reduce_right_of_blockDigit_last_zero` | Trailing zero $c_k = 0$ reduces $P_{\ell;k}$ to $P_{\ell;k-1}$ |
| Corollary  (`L612-614`) | `trivial_ratio_ge_base` | $bc / a \ge B$ for every $P^*_{\ell;k}$ solution |
| Lemma  (`L574-597`) | `block_size_le` | Every $P^*_{\ell;k}$ solution satisfies $\ell \le k$ |
| Corollary  (`L599-610`) | `last_digit_ne_zero`, `blockDigit_last_ne_zero` | Every $P^*_k$ solution has $c_k \neq 0$ |
| Lemma  (`L619-660`) | `leading_block_lt_half`, `leading_block_lt_half_rat`, `leading_digit_lt_half`, `leading_digit_lt_half_rat` | Every $P^*_k$ solution satisfies $a < B^k / 2$ and $a_1 < B / 2$ |
| Lemma  (`L668-719`) | `last_block_digits`, `last_block_blockDigits` | Trailing block satisfies $c_k < b$ and $c_i = b$ for all $i < k - 1$ |
| Corollary  (`L721-748`) | `blocks_closed_form`, `blocks_closed_form_rat` | Closed-form expressions for $a$ and $c$ in terms of $(b, c_k)$ |
| Lemma  (`L754-809`) | `gcds_of_hasPropPStar` | $\gcd(c_k, B) > 1$, and $\gcd(a_k - b, B) > 1$ whenever $a_k \neq b$ |
| Theorem  (`L261-287`) | `structure_theorem` | Four-part digit characterization of $P^*_k$ solutions |
| Even-base maximum (`L289-293`) | `even_base_max_solution`, `even_base_two_solutions_empty`, `mem_4999998_solutionsPStar` | Maximal solution for composite even bases $B = 2m \ge 4$ (`4999998` for $B = 10, k = 3$; see `## Formalization Notes` for $B = 2$) |
| Theorem  (`L297-307`) | `composite_witness_hasPropPStar`, `exists_hasPropPStar_iff_composite`, `exists_solution_iff_composite` | $P^*_k$ has solutions if and only if $B$ is composite |
| Section 4 divisor bound (`L400-404`) | `card_nontrivial_divisors_le_card_solutionsPStar` | Number of non-trivial divisors $m \in [2, B - 1]$ of $B$ bounds `#solutionsPStar B k` from below |
| Proposition  (`L321-330`) | `card_solutionsPStar_le`, `card_solutionsPStar_le_rat` | `#solutionsPStar B k ≤ (B - 2) * (B - 3) / 2` |
| Base-$10$ generating list (`L335-346`) | `mem_164_solutionsPStar`, `mem_265_solutionsPStar`, `mem_195_solutionsPStar`, `mem_498_solutionsPStar`, `mem_21775_solutionsPStar`, `mem_24996_solutionsPStar`, `mem_1249992_solutionsPStar`, `mem_340277776_solutionsPStar`, `mem_solutionsPStar_ten_iff`, `card_solutionsPStar_ten` | Complete classification of all base-$10$ $P^*_k$ solutions as extensions of the eight generating solutions |
| Theorem  (`L350-355`, `L836-911`) | `exists_extendNumber_of_ge_saturationPoint`, `card_solutionsPStar_eq_pred_of_ge_saturationPoint`, `card_solutionsPStar_eq_of_ge_saturationPoint`, `card_solutionsPStar_eq_of_ge_saturationPoint_real` | Solution count stabilizes beyond $k = \max\{5, 2\log_2(B - 1) + 2\}$ |
| Lemma  (`L957-1005`) | `pn_extension_digits`, `pn_extension_leading_digit` | For $B = p^n$ ($p$ prime, $n \ge 2$), every $P^*_k$ solution has $a_{i \neq 1} = b = c_{i \neq k}$, $p \mid c_k$, and reduces to $P^*_1$ |
| Theorem  (`L372-382`) | `solutionsPStar_prime_pow_eq_image`, `base_pn_all_extensions`, `base_pn_all_extensions_of_one_le`, `base_pn_all_extensions_of_eq_pow` | For $B = p^n$ ($p$ prime), all solutions of $P^*_k$ are $(k - 1)$-fold extensions of $P^*_1$ |
| Base-$3^2$ family (`L384-386`) | `mem_base9_143_solutionsPStar`, `mem_base9_286_solutionsPStar`, `mem_base9_14443_solutionsPStar`, `mem_base9_28886_solutionsPStar`, `solutionsPStar_nine_one`, `base9_solution_family`, `mem_solutionsPStar_nine_iff`, `card_solutionsPStar_nine` | Complete classification of solutions in base $B = 9$: $[1\,4\dots 4\,3]_9$ and $[2\,8\dots 8\,6]_9$ |
