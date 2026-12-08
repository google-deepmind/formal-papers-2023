# Formalization of `arXiv:2301.11473`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

- In Section 4's simultaneous induction (`LowerBoundRec.lean`), four minor exposition slips in the
  informal proof text of `kraw4.tex` are handled directly inside our Lean proofs while keeping all
  theorem statements unchanged: (1) Case 1b (`kraw4.tex:582`) uses $a_0(n/2) = 4$ when
  $n/2 \in B \setminus J$; (2) Case 2c (`kraw4.tex:618-621`) reduces $(n+3)/4 \in J$ via
  `cRec_eq1` on $4J - 3$ rather than $4J + 3$; (3) Case 3a (`kraw4.tex:664`) uses $i \bmod 3$ and
  integrality of $c(n)$ to cross from $(4/3)n + 5$ to $(4n + 16)/3$; (4) Case 3d (`kraw4.tex:682`)
  deduces $n = 2^{2k} - 1 \in A$ (rather than $B$), and Theorem 8's $\Longleftarrow$ proof cites
  Lemma 6 (iv) (`kraw4.tex:719`).

The notes below record statement discrepancies identified during formalization of
Jeffrey Shallit, *"Proof of a conjecture of Krawchuk and Rampersad"*, `arXiv:2301.11473v1`
(`kraw4.tex`), together with Lean 4 counterexamples and sharp
repairs proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### Summary of Statement Discrepancies

#### 1. Lower bound on `k` in Eq. `(2km7)` (Proposition 1)

- **Source location**: `kraw4.tex:177` (Proposition 1, Eq. `(2km7)`),
  `arXiv:2301.11473v1`.
- **Source statement**:
  $$c(2^k - 7) = \frac{3}{2} \cdot 2^k - (-1)^k - 9 \qquad (k \ge 3).$$
- **Discrepancy and Lean counterexamples**: The formula fails at `k = 3` and `k = 4`:
  - At `k = 3`, $2^3 - 7 = 1$ and $c(1) = 2$, whereas the right-hand side evaluates to
    $\frac{3}{2} \cdot 8 - (-1)^3 - 9 = 4$.
    Formally verified in `Papers.arxiv_2301_11473.c_two_pow_sub_seven_counterexample_three`
    (and `Papers.arxiv_2301_11473.cRec_two_pow_sub_seven_counterexample_three`), with direct
    negation of the `k ≥ 3` universal claim in
    `Papers.arxiv_2301_11473.not_c_two_pow_sub_seven_ge_three`.
  - At `k = 4`, $2^4 - 7 = 9$ and $c(9) = 8$, whereas the right-hand side evaluates to
    $\frac{3}{2} \cdot 16 - (-1)^4 - 9 = 14$.
    Formally verified in `Papers.arxiv_2301_11473.c_two_pow_sub_seven_counterexample_four`
    (and `Papers.arxiv_2301_11473.cRec_two_pow_sub_seven_counterexample_four`).
- **Adjusted formulation and downstream impact**:
  - The identity holds sharply for all $k \ge 5$, as proved in
    `Papers.arxiv_2301_11473.c_two_pow_sub_seven` (and included in
    `Papers.arxiv_2301_11473.proposition_one`).
  - The paper's only downstream invocation of Eq. `(2km7)` (`kraw4.tex:627`, Case 2d of the proof
    of Theorem 5 for $n \ge 191$) explicitly uses the $k \ge 5$ regime (in fact $k \ge 8$), so
    Theorem 3, Corollary 4, Theorem 5, Lemma 6, Corollary 7, and Theorem 8 all remain true and
    unconditional.

## Source & Attribution

- **Title**: *Proof of a conjecture of Krawchuk and Rampersad*
- **Author(s)**: Jeffrey Shallit
- **Copyright**: Copyright © 2023 Jeffrey Shallit (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.11473v1 (`arXiv:2301.11473v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete formalization of all theorems, propositions, lemmas,
corollaries, Table 1, DFAOs, and Section 5 bounds from Jeffrey Shallit's paper
*"Proof of a conjecture of Krawchuk and Rampersad"* (`arXiv:2301.11473v1`, source
`kraw4.tex`, submitted 2023-01-26), establishing the exact
extremal behavior of the cyclic complexity $c(n) = c_{\mathbf{t}}(n)$ of the Thue–Morse word
$\mathbf{t}$:

- $c(n) \le 2n - 4$ for all $n \ge 3$ and $\limsup_{n \to \infty} c(n)/n = 2$;
- $c(n) \ge \frac{4}{3}n - 4$ for all $n \ge 0$, $\liminf_{n \to \infty} c(n)/n = \frac{4}{3}$,
  and $c(n) = \frac{4}{3}n - 4$ if and only if $n \in J$;
- $c_{\mathbf{p}}(2^n) = n + 2$ and $c_{\mathbf{p}}(n) = O(\log n)$ for the characteristic word
  $\mathbf{p}$ of the powers of $2$ (Section 5's informal remark citing `[Shallit:2021h]` that
  $k$-synchronized sequences cannot realize this growth rate is not formalized as a separate theorem).

All declarations live inside `namespace Papers.arxiv_2301_11473` and are proved under
**standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) using the shared Thue–Morse,
DFAO/automatic-sequence, and cyclic-complexity definitions from `TauCeti` and
`PaperLib.Combinatorics.Words.CyclicComplexity`.

One minor domain bound discrepancy in the source paper — Proposition 1, Eq. `(2km7)`
(`kraw4.tex:177`), stated for $k \ge 3$ — fails at $k = 3$ ($c(1) = 2 \ne 4$) and $k = 4$
($c(9) = 8 \ne 14$) and holds sharply for $k \ge 5$; see `## Formalization Notes` for Lean
counterexamples, refutation, and repair. All downstream results (Theorems 3, 5, 8; Corollaries 4, 7;
Lemma 6; and Section 5 bounds) hold unconditionally.

## Module Structure

| Module | Summary |
|:--- |:--- |
| [`Papers/arxiv_2301_11473/`](Papers/arxiv_2301_11473/) | Umbrella module exporting all paper files |
| [`Defs.lean`](Papers/arxiv_2301_11473/Defs.lean) | `c`, sets `powTwoSet`, `setA`, `setB`, `setD`, `setJ`, DFAOs `aut0`/`aut1`/`aut3`, `a₀`/`a₁`/`a₃`, recurrences `pRec`/`dRec`/`seEoRec`/`cRec`, and 16-tuple invariant `closedTupleList` |
| [`ExceptionalSets.lean`](Papers/arxiv_2301_11473/ExceptionalSets.lean) | Decidable Boolean predicates and reflection lemmas for `powTwoSet`, `setA`, `setB`, `setD`, `setJ` |
| [`ThueMorseFactors.lean`](Papers/arxiv_2301_11473/ThueMorseFactors.lean) | Factor-language parity decomposition (`tmLEven`, `tmLOdd`) and recurrence identities for `pCount`, `dCount`, `seCount`, `eoCount` |
| [`AutomataInvariant.lean`](Papers/arxiv_2301_11473/AutomataInvariant.lean) | Closed 16-tuple automaton invariant verification (`stateTupleAt_mem_closedTupleList`) proving `cRec_eq0`, `cRec_eq1`, `cRec_eq3`, `a₀`/`a₁`/`a₃` bounds, and `a₁_eq_zero_iff` |
| [`ThueMorseCyclic.lean`](Papers/arxiv_2301_11473/ThueMorseCyclic.lean) | Necklace rotation classification on `TauCeti.thueMorse`, proving `c = cRec` and Lemma 2 (`c_eq0`, `c_eq1`, `c_eq3`, `lemma_two`) |
| [`ClosedForms.lean`](Papers/arxiv_2301_11473/ClosedForms.lean) | Closed-form recurrences on `cRec` for Proposition 1 and Lemma 6 (iv)–(vii) |
| [`Preliminary.lean`](Papers/arxiv_2301_11473/Preliminary.lean) | Table 1 (`c_table1`), Proposition 1 (`proposition_one`), `(2km7)` counterexamples/refutation, and `a₀` value sets |
| [`UpperBoundRec.lean`](Papers/arxiv_2301_11473/UpperBoundRec.lean) | Proof of `(induc1)` and Theorem 3 on `cRec` |
| [`UpperBound.lean`](Papers/arxiv_2301_11473/UpperBound.lean) | `(induc1)` (`c_le_two_mul_sub_seven`), Theorem 3 (`theorem_three`), and Corollary 4 (`corollary_four`) on `c` |
| [`LowerBoundRec.lean`](Papers/arxiv_2301_11473/LowerBoundRec.lean) | Lemma 6 (i)–(iii), inequality corollaries on `4J+3`, `2J+3`, `2J-5`, and simultaneous induction (`lower_bound_sim_cRec`) on `cRec` |
| [`LowerBound.lean`](Papers/arxiv_2301_11473/LowerBound.lean) | Lemma 6 (`lemma_six`), `lower_bound_sim`, Theorem 5 (`theorem_five`), Corollary 7 (`corollary_seven`), and Theorem 8 (`theorem_eight`) on `c` |
| [`FinalRemarks.lean`](Papers/arxiv_2301_11473/FinalRemarks.lean) | Section 5 characteristic word `pWord` and bounds (`pWord_prefix_eight`, `cyclicComplexity_pWord_two_pow`, `cyclicComplexity_pWord_le`, `cyclicComplexity_pWord_isBigO`) |

## Source Correspondence

| Source item (`kraw4.tex`) | Lean declaration (`Papers.arxiv_2301_11473.*`) | Notes |
|:--- |:--- |:--- |
| Sec. 1, $c_{\mathbf{t}}(n)$ (`kraw4.tex:111-160`) | `c` | Uses `InfiniteWord.cyclicComplexity TauCeti.thueMorse` |
| Table 1 (`kraw4.tex:127-137`) | `table1Values`, `c_table1`, `c_table1_getElem` | Exact values for $0 \le n < 20$ |
| Prop. 1 (`kraw4.tex:162-185`) | `c_two_pow`, `c_two_pow_add_three`, `c_two_pow_add_one`, `c_two_pow_sub_three`, `c_two_pow_sub_one`, `c_two_pow_sub_five`, `c_two_pow_sub_seven`, `c_twelve_mul_two_pow_sub_three`, `proposition_one` | Eq. `(2km7)` repaired to `5 ≤ k`; `k = 3, 4` counterexamples in `## Formalization Notes` |
| Lemma 2 & Figs. 1–3 (`kraw4.tex:195-339`) | `aut0`, `aut1`, `aut3`, `a₀`, `a₁`, `a₃`, `a₀_isAutomatic`, `a₁_isAutomatic`, `a₃_isAutomatic`, `c_eq0`, `c_eq1`, `c_eq3`, `lemma_two`, `a₀_mem_range_all`, `a₀_mem_range_ge_three` | Instead of `Walnut` linear representations, `c = cRec` is proved from overlap-freeness and the 16-tuple invariant |
| Assertion `(induc1)` (`kraw4.tex:354`) | `c_le_two_mul_sub_seven` | Inductive bound $c(n) \le 2n - 7$ for $n \ge 12$, $n \notin P_2$ |
| Theorem 3 (`kraw4.tex:344-346`) | `theorem_three` | $c(n) \le 2n - 4$ for all $n \ge 3$ |
| Corollary 4 (`kraw4.tex:461-463`) | `corollary_four` | $\limsup_{n \to \infty} c(n)/n = 2$ |
| Sets $A, B, D, J$ (`kraw4.tex:481-487`) | `setA`, `setB`, `setD`, `setJ` | Exceptional index sets |
| Theorem 5 (`kraw4.tex:470-473`) | `theorem_five` | $c(n) \ge \frac{4}{3}n - 4$ for all $n \ge 0$ |
| Lemma 6 (i)–(vii) (`kraw4.tex:489-513`) | `c_setA_ge`, `c_setB_ge`, `c_setD_eq`, `c_setJ_eq`, `c_setJ_closed`, `c_four_setJ_add_three_eq`, `c_four_setJ_add_three_ge`, `c_two_setJ_add_three_eq`, `c_two_setJ_sub_five_eq`, `lemma_six` | Full 7-part exceptional-set lemma |
| Simultaneous induction (`kraw4.tex:554-562`) | `lower_bound_sim` | 3-part strong induction on $n$ |
| Corollary 7 (`kraw4.tex:709-711`) | `corollary_seven` | $\liminf_{n \to \infty} c(n)/n = \frac{4}{3}$ |
| Theorem 8 (`kraw4.tex:714-716`) | `theorem_eight` | $c(n) = \frac{4}{3}n - 4 \iff n \in J$ |
| Sec. 5, $\mathbf{p}$ (`kraw4.tex:753-756`) | `pWord`, `pWord_prefix_eight`, `cyclicComplexity_pWord_two_pow`, `cyclicComplexity_pWord_le`, `cyclicComplexity_pWord_isBigO` | Prefix `11010001...`, $c_{\mathbf{p}}(2^n) = n + 2$, and $c_{\mathbf{p}}(n) = O(\log n)$ |
