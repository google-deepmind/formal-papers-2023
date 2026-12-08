# Bounds for Greedy $B_h$-Sets (`arXiv:2312.10910`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source: Kevin O'Bryant, *Bounds for Greedy $B_h$-Sets*, `arXiv:2312.10910` (staged TeX corresponding to *The Electronic Journal of Combinatorics* 32(2), 2025, Paper #P2.36, DOI `10.37236/12977`).

1. **Translated interval endpoints in Lemma 2.2 (`\label{lem:greedy forbiddens}`, `main.tex` line 167)**
   - **Source statement**: For a finite $B_h$-set $\mathcal{A} = \{a_0 < a_1 < \dots < a_k\}$, the second sentence of Lemma 2.2 states that all integers $f > a_k$ for which $\mathcal{A} \cup \{f\}$ is not a $B_h$-set lie in $[h a_0, h a_k]$.
   - **Analysis**: In the proof (`main.tex` lines 171 and 182), translation invariance is used to reduce to $a_0 = 0$, giving $f - a_0 \in [0, h(a_k - a_0)]$. Translating back to general $a_0$ yields $f \in [a_0, h a_k - (h - 1) a_0]$ (and hence $f \in [a_k + 1, h a_k - (h - 1) a_0] \subseteq [a_0, h a_k]$), which coincides with $[h a_0, h a_k]$ when $a_0 = 0$ (in particular for greedy $B_h$-sets where $\gamma_0 = 0$), whereas for $a_0 > 0$ a forbidden integer $f > a_k$ can satisfy $f < h a_0$.
   - **Counterexample & formalized repair**: `Papers.arxiv_2312_10910.greedyBhForbidden_interval_counterexample` (`Bounds.lean`) exhibits $h = 2$, $\mathcal{A} = \{10, 11, 13\}$ (a $B_2$-set in $\mathbb{N}$), and $f = 14 > 13$ (forbidden since $10 + 14 = 11 + 13$), where $14 \notin [20, 26] = [h a_0, h a_k]$. `Papers.arxiv_2312_10910.mem_Icc_of_not_isAddSidonOfOrder_insert` proves $f \in [a_0, h a_k - (h - 1) a_0]$ in general, and `Papers.arxiv_2312_10910.mem_Icc_zero_of_not_isAddSidonOfOrder_insert` recovers $f \in [h a_0, h a_k]$ when $a_0 = 0$.

2. **Additive recurrence term $\alpha_k / 2$ in Theorem 1.1 (`\label{thm:upper bound}`, `main.tex` line 137) and Abstract (`main.tex` line 90)**
   - **Source statement**: For $k \ge 7$, the Abstract (`main.tex` line 90) and Theorem 1.1 (`main.tex` line 137) display $\alpha_{k+1} \coloneqq \frac{1}{2^k k!} \sum_{j=0}^{k-1} \binom{k-1}{j}\binom{k}{j} 2^j = \frac{1}{2^k k!} \, {}_2F_1(1 - k, -k; 1; 2)$, whereas the proof and subsequent decay estimate in Section 6 (`main.tex` lines 463, 495–499, and 503–506) derive and use the recurrence $\alpha_{k+1} = \frac{\alpha_k}{2} + \frac{1}{2^k k!} \sum_{j=0}^{k-1} \binom{k-1}{j}\binom{k}{j} 2^j$.
   - **Analysis**: In Section 6, $\gamma_{k+1}(h) \le \alpha_{k+1} h^k + O(h^{k-1})$ is deduced from constraint `\eqref{eq:constraint}` (`main.tex` line 463), $\beta_k + \sum_{j=0}^{k-1} \binom{k-1}{j} \frac{(1 - \beta_k/\alpha_k)^{k-j}}{j!(k-j)!} \le \alpha_{k+1}$ with $\beta_k \in [\alpha_k / 2, \alpha_k]$. Evaluating at $\beta_k = \alpha_k / 2$ produces the additive $\alpha_k / 2$ term on line 499; without it, constraint `\eqref{eq:constraint}` fails for every admissible $\beta_k \in [\alpha_k / 2, \alpha_k]$ when $k \ge 7$.
   - **Counterexample & formalized repair**: `Papers.arxiv_2312_10910.greedyBhAlphaStep_lt_constraint_lhs` and `Papers.arxiv_2312_10910.greedyBhAlpha_lt_of_missing_half_term` (`UpperBound.lean`) prove that for every $k \ge 7$ and every $\beta \in [\alpha_k / 2, \alpha_k]$, the left-hand side of `\eqref{eq:constraint}` is strictly greater than the standalone sum `greedyBhAlphaStep k`. `Papers.arxiv_2312_10910.greedyBhAlpha` follows the Section 6 recurrence $\alpha_{k+1} = \alpha_k / 2 + \mathrm{greedyBhAlphaStep}(k)$, `Papers.arxiv_2312_10910.greedyBhAlphaStep_eq_ordinaryHypergeometric` proves the ${}_2F_1(1 - k, -k; 1; 2)$ identity for `greedyBhAlphaStep k`, and `Papers.arxiv_2312_10910.greedyBhSeq_upper_bound` establishes $\gamma_k(h) \le \alpha_k h^{k-1} + O_k(h^{k-2})$.

3. **Upper bound on $\varepsilon$ in the Section 6 decay remark (`main.tex` line 507)**
   - **Source statement**: From $\alpha_{k+1} \le \frac{\alpha_k}{2} + \frac{4^k}{2k \cdot k!}$, Section 6 (`main.tex` line 507) remarks that $(2 - \varepsilon)^k \alpha_k = o(1)$ "for every $\varepsilon > 0$".
   - **Analysis**: Because $\alpha_{k+1} = \frac{\alpha_k}{2} + \mathrm{greedyBhAlphaStep}(k) > \frac{\alpha_k}{2}$ and $\alpha_7 = 0.269877 > 0$, one has $2^k \alpha_k \ge 2^7 \alpha_7 > 0$ for all $k \ge 7$. When $\varepsilon \ge 4$, $|2 - \varepsilon| = \varepsilon - 2 \ge 2$, so $|(2 - \varepsilon)^k \alpha_k| \ge 2^k \alpha_k \ge 2^7 \alpha_7 > 0$ for all $k \ge 7$, preventing convergence to $0$.
   - **Counterexample & formalized repair**: `Papers.arxiv_2312_10910.not_tendsto_greedyBhAlpha_decay_of_four_le` (`UpperBound.lean`) proves that $(2 - \varepsilon)^k \alpha_k$ does not converge to $0$ as $k \to \infty$ for any $\varepsilon \ge 4$, `Papers.arxiv_2312_10910.greedyBhAlpha_decay` proves $(2 - \varepsilon)^k \alpha_k \to 0$ for all $0 < \varepsilon < 4$, and `Papers.arxiv_2312_10910.tendsto_greedyBhAlpha_decay_iff` shows that for $\varepsilon > 0$, $(2 - \varepsilon)^k \alpha_k \to 0$ holds if and only if $\varepsilon < 4$.

## Source & Attribution

- **Title**: *Bounds for Greedy $B_h$-Sets*
- **Author(s)**: Kevin O'Bryant
- **Copyright**: Copyright © 2025 Kevin O'Bryant (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.10910 (`arXiv:2312.10910v3`, staged TeX corresponding to the June 6, 2025 journal revision); DOI: https://doi.org/10.37236/12977; *The Electronic Journal of Combinatorics* 32(2) (2025), Paper #P2.36
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every proved theorem, lemma, and derivation in `main.tex` is formalized in `namespace Papers.arxiv_2312_10910` under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems:

- **Canonical shared carriers**:
  - `Set.IsAddSidonOfOrder S h 1` (`PaperLib.Combinatorics.Additive.HigherSidon`) for $B_h$-sets, bridged to the multiset $h$-fold sum equation `(1)` via `isAddSidonOfOrder_one_iff_ofFn_eq`.
  - `Nat.mianChowlaSeq` (`PaperLib.Combinatorics.Additive.GreedySidon`) for the Mian–Chowla greedy $B_2$-sequence, bridged via `greedyBhSeq_two_add_one_eq_mianChowlaSeq` ($\gamma_k(2) + 1 = \mathrm{mianChowlaSeq}(k)$).
  - `ordinaryHypergeometric` (`Mathlib.Analysis.SpecialFunctions.OrdinaryHypergeometric`) for the ${}_2F_1(1 - k, -k; 1; 2)$ representation in Theorem 1.1 (`greedyBhAlphaStep_eq_ordinaryHypergeometric`).
  - `Asymptotics.IsBigO` (`Mathlib.Analysis.Asymptotics.Defs`) alongside explicit uniform-constant inequalities for asymptotic bounds as $h \to \infty$ (fixed $k$) and $k \to \infty$ (fixed $h$).
- **Open conjecture & narrative boundaries**:
  - Section 4's open conjectural quasi-polynomial formula for $\gamma_5(h)$ (Conjecture 4.1, OEIS A369818) is formalized as the `Prop` definition `GreedyBhFiveConjecture` (together with unconditional integrality `exists_nat_eq_greedyBhFiveConjecturalFormula`, base-case verifications at $h = 1, 2$, and the conditional remark `greedyBhSeq_five_asymptotic_of_conjecture` taking `(hConj : GreedyBhFiveConjecture)` explicitly). None of the paper's proved lemmas or theorems depend on `GreedyBhFiveConjecture`.
  - Section 4's empirical table of computed values of $\gamma_6(h)$ for $1 \le h \le 33$ (attributed to personal communication from Paul Voutier, OEIS A369819) and Section 7's survey of open problems are narrative/computational background rather than proved theorems.

## Module Overview

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2312_10910/Defs.lean` | Sections 1 & 3: multiset characterization of $B_h$-sets (`isAddSidonOfOrder_one_iff_ofFn_eq`), integer-set diameter `intDiam`, minimal excluded nonnegative integer (`setMex`, `ratMex`), inductive construction of `greedyBhSeq` ($\gamma_k(h)$) and `greedyBhSet` ($\mathcal{G}(h)$), strict monotonicity, lexicographic minimality (`greedyBhSeq_lex_min`), Mian–Chowla bridge (`greedyBhSeq_two_add_one_eq_mianChowlaSeq`), forbidden sets $F_r^{(k)}$ and $F^{(k)}$, and Lemma 3.1 (`greedyBhSeq_succ_eq_mex`, `greedyBhSeq_succ_eq_ratMex`). |
| `Papers/arxiv_2312_10910/Formulas.lean` | Sections 2, 4 & Appendix A: odometer-mex proofs of $\gamma_2(h) = h + 1$ (`greedyBhSeq_two`), $\gamma_3(h) = h^2 + h + 1$ (`greedyBhSeq_three`), and $\gamma_4(h) = h^2 \lfloor (h + 3) / 2 \rfloor + \lfloor (3h + 2) / 2 \rfloor$ (`greedyBhSeq_four`), certified $h = 2$ values up to $k = 9$, and Conjecture 4.1 (`greedyBhFiveConjecturalFormula`, `GreedyBhFiveConjecture`). |
| `Papers/arxiv_2312_10910/Bounds.lean` | Section 2: combinatorial lower bound Lemma 2.1 (`isAddSidonOfOrder_combinatorial_lower_bound`, `isAddSidonOfOrder_combinatorial_lower_bound_real`, `isAddSidonOfOrder_combinatorial_lower_bound_intDiam`), forbidden-element count and interval bound Lemma 2.2 (`ncard_not_isAddSidonOfOrder_insert_le`, `mem_Icc_of_not_isAddSidonOfOrder_insert`, `greedyBhForbiddenCount_eq_tsum`), greedy lower bounds Lemma 2.3 (`greedyBhSeq_combinatorial_lower_bound`, `greedyBhSeq_asymptotic_lower_fixed_k`, `greedyBhSeq_asymptotic_lower_fixed_h`), and fixed-$h$ upper bounds (`greedyBhSeq_succ_le_mul_add_one`, `greedyBhSeq_upper_h2`, `greedyBhSeq_upper_h3`, `greedyBhSeq_upper_asymptotic_fixed_h`). |
| `Papers/arxiv_2312_10910/LowerBound5.lean` | Section 5 & Appendix B: odometer coefficient set $\Delta \subseteq \mathbb{Z}^4$ (`greedyBhDelta5`), four-case consecutive step bound $\le 1$, interval coverage (`greedyBhDelta5_image_cover`), and Theorem 1.2 (`greedyBhSeq_five_lower`: $\gamma_5(h) \ge \frac{1}{8} h^4 + \frac{1}{2} h^3$). |
| `Papers/arxiv_2312_10910/UpperBound.lean` | Section 6: sequences $\alpha_k$ (`greedyBhAlpha`), $\beta_k$ (`greedyBhBeta`), and `greedyBhAlphaStep`, hypergeometric identity (`greedyBhAlphaStep_eq_ordinaryHypergeometric`), monotonicity and convergence to zero (`greedyBhAlpha_antitone`, `tendsto_greedyBhAlpha_nhds_zero`), stratified stars-and-bars bound and Theorem 1.1 (`greedyBhSeq_upper_bound`, `greedyBhSeq_upper_bound_isBigO`), and factorial-exponential decay (`greedyBhAlpha_succ_le_centralBinom`, `greedyBhAlpha_succ_le_four_pow`, `greedyBhAlpha_decay`, `tendsto_greedyBhAlpha_decay_iff`). |
| `Papers/arxiv_2312_10910/` | Top-level umbrella re-exporting all modules above. |

See `## Formalization Notes` for formalization notes on three minor statement discrepancies in the source text.
