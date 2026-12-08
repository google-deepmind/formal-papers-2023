# Log-Concavity of Multinomial Likelihood Functions Under Interval Censoring Constraints on Frequencies or Their Partial Sums

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Bruce Levin and Erik Learned-Miller, *Log-Concavity of Multinomial Likelihood Functions Under Interval Censoring Constraints on Frequencies or Their Partial Sums* (`arXiv:2311.02763`).

## Formalization Notes

Source checked: compiled `main.tex` of Bruce Levin and Erik Learned-Miller, *Log-Concavity of Multinomial Likelihood Functions Under Interval Censoring Constraints on Frequencies or Their Partial Sums* (`arXiv:2311.02763`).

### 1. Intermediate index range in Lemma 3.3, Case (c), step `(C1)` (`main.tex`, Section 3)

- **Source statement**: In the proof of Lemma 3.3, Case (c) assumes $1 < i < m$ with $\alpha_i > \beta_i$ and that there is no feasible index $j < i$. At step `(C1)`, the paper asserts that $S_k(\alpha) \ge S_k(\beta)$ holds for *all* $1 \le k < i$, arguing by reverse induction from $k = i - 1$ down to $k = 1$ that every $1 \le k < i$ satisfies either $S_k(\alpha) = u_k$ or $\alpha_k \ge \beta_k$.
- **Mathematical issue**: When $S_t(\alpha) = u_t$ holds at an intermediate index $1 < t < i$, an earlier index $1 \le k < t$ can satisfy $S_k(\alpha) < u_k$ and $\alpha_k < \beta_k$ simultaneously, causing $S_k(\alpha) < S_k(\beta)$.
- **Formalized counterexample**: Theorem `Papers.arxiv_2311_02763.errata_case_c_step_C1_counterexample` in [`PartialSumMConvex.lean`](Papers/arxiv_2311_02763/PartialSumMConvex.lean) verifies under all standing assumptions that for $m = 4$, $n = 5$, valid bounds $l = (0, 0, 0)$ and $u = (2, 2, 5)$, $\alpha = (0, 2, 3, 0) \in W_{4,5}(l, u)$, $\beta = (1, 1, 2, 1) \in W_{4,5}(l, u)$, and Case (c) index $i = 3$ (in $1$-based indexing; `2 : Fin 4`), we have $\alpha_3 = 3 > 2 = \beta_3$ and no feasible index $j < 3$ (since $S_2(\alpha) = 2 = u_2$ prevents $j = 1$ and $\alpha_2 = 2 \not< 1 = \beta_2$ prevents $j = 2$), yet $S_1(\alpha) = 0 < 1 = S_1(\beta)$.
- **Formalization**: The inequality $S_k(\alpha) \ge S_k(\beta)$ holds for all $k < i$ at or above the largest $t < i$ with $S_t(\alpha) = u_t$ (and for all $k < i$ when no such $t < i$ exists), formalized in `partialSum_ge_of_no_feasible_lt`. Taking $k = i - 1$ yields $S_{i-1}(\alpha) \ge S_{i-1}(\beta)$ unconditionally ($S_2(\alpha) = 2 \ge 2 = S_2(\beta)$ in the example above), so steps `(C2)`–`(C6)`, Lemma 3.3 (`exists_feasibleIndex`), and Theorem 3.2 (`isMConvex_partialSumFinset`) remain completely valid.

### 2. Minor index and inequality typos in proof prose (`main.tex`, Section 3)

- **Feasibility upper bound subscript in Theorem 3.1 (`main.tex`, Section 3)**: In the proof of Theorem 3.1, the source writes $l_j \le \alpha_j + 1 \le u_i$ where the upper bound at index $j$ is $u_j$. Formalized with $u_j$ in `isMConvex_rectFinset`.
- **Upper bound subscript in Lemma 3.3, Case (b) (`main.tex`, Section 3)**: For $i = m$, Case (b) of Lemma 3.3 writes $S_{m-1}(\alpha) < u_1$ where the upper bound at index $m - 1$ is $u_{m-1}$. Formalized with $u_{m-1}$ in `exists_feasibleIndex_last`.
- **Slack inequality direction in Remark 3.6 (`main.tex`, Section 3)**: Discussing the symmetric case $j < i$ (where $\alpha'_i = \alpha_i - 1$ and $\alpha'_j = \alpha_j + 1$), Remark 3.6 writes $S_i(\alpha) > u_i$ in place of $S_i(\alpha) < u_i$ (whereas $S_i(\alpha') = S_i(\alpha)$ is unchanged, so $S_i(\alpha) = u_i$ is already allowed without needing $S_i(\alpha) < u_i$). Formalized accurately in `partialSum_eq_lower_or_upper_feasible_examples`.

## Source & Attribution

- **Title**: *Log-Concavity of Multinomial Likelihood Functions Under Interval Censoring Constraints on Frequencies or Their Partial Sums*
- **Author(s)**: Bruce Levin, Erik Learned-Miller
- **Copyright**: Copyright © 2023 Bruce Levin, Erik Learned-Miller (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.02763 (`arXiv:2311.02763v1`); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

All declarations live in `namespace Papers.arxiv_2311_02763` under [`Papers/arxiv_2311_02763/`](Papers/arxiv_2311_02763/):

- [`Papers/arxiv_2311_02763/Defs.lean`](Papers/arxiv_2311_02763/Defs.lean):
  - Discrete simplex $\Omega_{m,n}$ (`discreteSimplex`), rectangular censoring subsets $R_{m,n}(l, u)$ (`rectFinset`), prefix partial sums $S_k(x)$ (`partialSum`), and partial-sum interval censoring subsets $W_{m,n}(l, u)$ (`partialSumFinset`, including nonemptiness `partialSumFinset_nonempty`).
  - Bridge between `Finset (Fin m → ℕ)` and M-convexity `IsMConvex` on `Fin m →₀ ℕ` (`toFinsuppFinset`, `isMConvex_toFinsuppFinset_iff`).
  - Censored multinomial likelihood $L(p \mid C)$ (`censoredLikelihood`) built on `TauCeti.Probability.multinomialMeasure`, its homogeneous degree-$n$ likelihood generating polynomial $g_C(w)$ (`censoredLikelihoodPoly`), polynomial evaluation identity (`censoredLikelihood_eq_eval_poly`, Eqs. 1–2), and iterated product-of-sums identity over rectangles (`censoredLikelihood_rectFinset_eq_pi_sum`).
- [`Papers/arxiv_2311_02763/RectangleMConvex.lean`](Papers/arxiv_2311_02763/RectangleMConvex.lean):
  - Theorem 3.1 (`isMConvex_rectFinset`): M-convexity of every rectangular subset $R_{m,n}(l, u) \subseteq \Omega_{m,n}$.
  - Dimensional comparisons between $R_{m,n}(l, u)$ and $W_{m,n}(l, u)$: exact equivalence for $m = 2$ (`partialSumFinset_eq_rectFinset_two`, `rectFinset_eq_partialSumFinset_two`), strict inclusion $R_{3,n}(l, u) \subsetneq W_{3,n}(l', u')$ for $m = 3$ (`partialSumFinset_eq_rectFinset_three`, `rectFinset_three_strict_subset_partialSumFinset`), and incomparability for $m \ge 4$ (`partialSumFinset_four_strict_subset_rectFinset`).
- [`Papers/arxiv_2311_02763/PartialSumMConvex.lean`](Papers/arxiv_2311_02763/PartialSumMConvex.lean):
  - Definition 1 (`IsFeasibleIndex`) and Lemma 3.3 (`exists_feasibleIndex`): existence of a feasible exchange index $j \ne i$ whenever $\alpha, \beta \in W_{m,n}(l, u)$ satisfy $\alpha_i > \beta_i$.
  - Lemma 3.4 (`mem_partialSumFinset_exchange`): preservation of membership in $W_{m,n}(l, u)$ under the exchange $\alpha' = \alpha - e_i + e_j$ when $\alpha_i > \beta_i$ and $\alpha_j < \beta_j$ (and symmetrically $\beta' = \beta - e_j + e_i$ when $\beta_j > \alpha_j$ and $\beta_i < \alpha_i$).
  - Theorem 3.2 (`isMConvex_partialSumFinset`): M-convexity of every partial-sum rectangle $W_{m,n}(l, u) \subseteq \Omega_{m,n}$.
  - Remarks 3.5 and 3.6 (`not_feasible_gt_of_partialSum_eq_lower`, `not_feasible_lt_of_partialSum_eq_upper`, `partialSum_eq_lower_or_upper_feasible_examples`) and a formal counterexample (`errata_case_c_step_C1_counterexample`) documenting a minor intermediate-range inaccuracy in Lemma 3.3 Case (c) step `(C1)` (see `## Formalization Notes`).
- [`Papers/arxiv_2311_02763/LogConcavity.lean`](Papers/arxiv_2311_02763/LogConcavity.lean):
  - Complete log-concavity (`IsCompletelyLogConcave`), strong log-concavity (`MvPolynomial.IsStronglyLogConcave`), and the Lorentzian characterization of homogeneous polynomials (`isLorentzian_iff_isCompletelyLogConcave`, `lorentzian_equivalences`, Brändén–Huh Theorem 2.30).
  - Equivalence between M-convexity of $C \subseteq \Omega_{m,n}$ and the Lorentzian property of $g_C(w)$ (`isLorentzian_censoredLikelihoodPoly_iff`, Brändén–Huh Theorem 3.10), yielding strong/complete log-concavity of $g_C$ and log-concavity of $p \mapsto L(p \mid C)$ on the positive continuous simplex $\{p \in \Delta_m : p_j > 0\}$ (`log_concave_censoredLikelihood_of_isMConvex`).
  - Main results for rectangular censoring (`isLorentzian_censoredLikelihoodPoly_rectFinset`, `isStronglyLogConcave_censoredLikelihoodPoly_rectFinset`, `isCompletelyLogConcave_censoredLikelihoodPoly_rectFinset`, `log_concave_censoredLikelihood_rectFinset`) and partial-sum censoring (`isLorentzian_censoredLikelihoodPoly_partialSumFinset`, `isStronglyLogConcave_censoredLikelihoodPoly_partialSumFinset`, `isCompletelyLogConcave_censoredLikelihoodPoly_partialSumFinset`, `log_concave_censoredLikelihood_partialSumFinset`), plus a jointly inhabited intended-domain witness (`main_theorems_intended_domain_witness`).

## Scope & Verification

Every compiled definition, lemma, proposition, theorem, and remark in `arXiv:2311.02763` is formalized completely with zero `sorry` placeholders and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). See `## Formalization Notes` for minor mathematical discrepancies identified in the source text during formalization.
