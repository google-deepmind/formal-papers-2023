# Lucky Cars and the Quicksort Algorithm

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Lucky Cars and the Quicksort Algorithm* (`arXiv:2306.13065v1`).

## Source & Attribution

- **Title**: *Lucky Cars and the Quicksort Algorithm*
- **Author(s)**: Pamela E. Harris, Jan Kretschmann, J. Carlos Martínez Mori
- **Copyright**: Copyright © 2023 Pamela E. Harris, Jan Kretschmann, J. Carlos Martínez Mori (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.13065 (`arXiv:2306.13065v1`, submitted 2023-06-22); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All definitions, theorems, corollaries, recurrences, asymptotic bounds, figure examples, and cited
enumeration formulas in `arXiv:2306.13065v1` are formalized unconditionally in Lean with standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external
megatheorems (see `## Formalization Notes` for two minor source discrepancies formalized with
counterexamples and repairs):

- **Divide-and-conquer `Quicksort` and comparison counts**: executable sorting (`quicksortWith`,
  `quicksort`) and exact pivot comparison counts (`quicksortComparisonsWith`,
  `quicksortComparisons`), permutation and sortedness guarantees, worst-case bound
  $\frac{n(n - 1)}{2} = O(n^2)$, invariance of uniform-random expected comparisons $Q_n$ and total
  comparisons $A_n = \sum_{\sigma \in S_n} \mathrm{comparisons}(\sigma)$ across position-based pivot
  strategies, the recursive relation
  $$Q_n = (n - 1) + \frac{1}{n} \sum_{k=1}^n (Q_{k-1} + Q_{n-k}),$$
  the closed forms $Q_n = 2(n + 1) H_n - 4n = O(n \log n)$ and
  $A_n = n! Q_n = n! [2(n + 1) H_n - 4n]$ (using Mathlib's `harmonic`), and the second-order
  recurrence $f_n = 2n f_{n-1} - n(n - 1) f_{n-2} + 2(n - 1)!$ with $f_0 = f_1 = 0$.
- **Preference-list parking, lucky cars, and Gessel–Seo polynomial**: sequential greedy parking on
  arbitrary preference lists `Fin n → Fin n` where cars unable to find an unoccupied spot exit
  while subsequent cars continue parking (`occupiedPrefix`, `parkPrefCar?`), compatibility with
  `Combinatorics.IsParkingFunction` and Konheim–Weiss enumeration
  `Combinatorics.card_parkingFunctions`, the lucky statistic `luckyCount`, Pollak's circular-parking
  proof of the Gessel–Seo generating function
  $$\sum_{\alpha \in \mathrm{PF}_n} q^{\mathrm{Lucky}(\alpha)} = q \prod_{i=1}^{n-1} (i + (n - i + 1) q),$$
  and the set $\mathcal{L}_n$ (`nearlyLuckyPrefs n`) of preference lists with $n - 1$ lucky cars.
- **Both proofs of the main theorem $L_n = A_n = n! Q_n$ ($n \ge 2$)**:
  1. *Competing-car recurrence proof*: uniqueness of the competing preference pair and undesired
     spot for $\alpha \in \mathcal{L}_n$, decomposition $\mathcal{L}_n = N_n \sqcup M_n$ with
     $|N_n| = n L_{n-1}$ and $|M_n| = n |M_{n-1}| + 2(n - 1)!$, second-order recurrence for $L_n$,
     and matching recurrence for $A_n$.
  2. *Stratified binomial–harmonic proof*: direct combinatorial enumeration of
     $\mathcal{L}_n \setminus \mathrm{PF}_n$ and $\mathcal{L}_n \cap \mathrm{PF}_n$ stratified by
     the unique unlucky car $i$ and the end-of-street contiguous occupied block length $\ell$,
     yielding
     $$L_n = 2 \sum_{i=2}^n \sum_{\ell=0}^{i-1} \ell (n - i + 1) \frac{(i - 1)! (n - \ell - 1)!}{(i - 1 - \ell)!},$$
     the half-count split
     $\frac{L_n}{2} = |\mathcal{L}_n \setminus \mathrm{PF}_n| = |\mathcal{L}_n \cap \mathrm{PF}_n|$,
     the binomial identity $\sum_{\ell=0}^{i-1} \ell \binom{n - \ell - 1}{i - \ell - 1} = \binom{n}{i - 2}$,
     and an independent reduction to $n! [2(n + 1) H_n - 4n]$.

## Formalization Notes

Two minor source discrepancies in `arXiv:2306.13065v1` (`arxivVersion.tex`)
are formalized with standard-Lean-axioms counterexamples and repairs; neither affects the validity of
the paper's main theorems or corollaries:

1. **Upper product index in the cited Gessel–Seo generating function**
   (`arxivVersion.tex:283-288`, `arXiv:2306.13065v1`, Section 2, Equation (4) `\label{gessel seo poly}`):
   The preprint prints the cited Gessel–Seo (2006, Theorem 10.1) identity as
   $\sum_{\alpha \in \mathrm{PF}_n} q^{\mathrm{Lucky}(\alpha)} = q \prod_{i=1}^n (i + (n - i + 1)q)$
   with upper product limit $n$ rather than $n - 1$. With upper limit $n$, the right-hand side has
   degree $n + 1$ and evaluates at $q = 1$ to $(n + 1)^n$ rather than $|\mathrm{PF}_n| = (n + 1)^{n-1}$
   (e.g., at $n = 2$, $q + 2q^2 \neq q(1 + 2q)(2 + q) = 2q + 5q^2 + 2q^3$). Equation (4) is cited
   for background context and is not used in Theorem 1, Theorem 3, or Corollary 4.
   - Counterexample at $n = 2$: `Papers.arxiv_2306_13065.gesselSeo_printed_upper_limit_false_two`
     (`Papers/arxiv_2306_13065/ParkingLucky.lean`).
   - General disproof for all $n \ge 1$: `Papers.arxiv_2306_13065.gesselSeo_printed_upper_limit_false`
     (`Papers/arxiv_2306_13065/ParkingLucky.lean`).
   - Repaired unconditional proof with upper limit $n - 1$ for all $n \ge 1$:
     `Papers.arxiv_2306_13065.gesselSeo_lucky_generating_function` and
     `Papers.arxiv_2306_13065.sum_pow_luckyCount` (`Papers/arxiv_2306_13065/ParkingLucky.lean`,
     via `PaperLib.Combinatorics.ParkingFunction.LuckyCar`).
2. **Per-$k$ vs. summed fiber count in the $j = 2$, $a_1 = a_2 = k < n$ subcase of $M_n$**
   (`arxivVersion.tex:355-356`, `arXiv:2306.13065v1`, Section 2, proof of Theorem 1 `\label{thm:equal}`):
   For $a_1 = a_2 = k < n$, the preprint writes that cars $3, 4, \ldots, n$ have pairwise distinct
   preferences among the "$n - 1$ parking spots $\{1, 2, \ldots, k - 1, k + 2, \ldots, n\}$" and
   hence "$(n - 1)!$ possibilities". Excluding both $k$ and $k + 1$ from $[n]$ leaves $n - 2$ spots
   and $(n - 2)!$ assignments for each fixed $k \in \{1, \ldots, n - 1\}$ (for instance, $(1, 1, 3)$
   is the unique such list at $n = 3, k = 1$, giving $1! = 1 \neq (3 - 1)! = 2$). Summing
   $(n - 2)!$ over the $n - 1$ choices $k \in \{1, \ldots, n - 1\}$ yields
   $(n - 1)(n - 2)! = (n - 1)!$ for the event $a_1 = a_2 < n$; combining with the $(n - 1)!$ lists
   having $a_1 = a_2 = n$ recovers the exact total $2(n - 1)!$, so Equation (8) and
   Theorem 1 hold without modification.
   - Disproofs of $(n - 1)!$ for fixed $k < n$:
     `Papers.arxiv_2306_13065.card_firstCompeting_eq_second_three_zero_ne` ($n = 3, k = 0$) and
     `Papers.arxiv_2306_13065.card_firstCompeting_eq_second_ne_pred_factorial` (all $n \ge 3$)
     (`Papers/arxiv_2306_13065/RecurrenceProof.lean`).
   - Exact fixed-$k$ count $(n - 2)!$:
     `Papers.arxiv_2306_13065.card_firstCompeting_eq_second_of_lt`
     (`Papers/arxiv_2306_13065/RecurrenceProof.lean`).
   - Exact combined $j = 2$ count $2(n - 1)!$ and Equation (8) recurrence:
     `Papers.arxiv_2306_13065.card_firstCompeting_eq_second` and
     `Papers.arxiv_2306_13065.card_firstCompetingPrefs`
     (`Papers/arxiv_2306_13065/RecurrenceProof.lean`).

## Module Structure

| Paper section / library home | Lean module | Main contents |
| :--- | :--- | :--- |
| Umbrella | `Papers/arxiv_2306_13065/` | Re-exports all paper modules under `Papers.arxiv_2306_13065` |
| Shared `PaperLib` leaf | `PaperLib/Combinatorics/ParkingFunction/LuckyCar.lean` | Classical lucky cars on rectangular tuples, bridge to `Combinatorics.IsParkingFunction`, Pollak circular-parking proof of the Gessel–Seo generating function |
| Section 1 (`Quicksort` & Figure 1) | `Papers/arxiv_2306_13065/Quicksort.lean` | Executable `quicksortWith` / `quicksort`, Figure 1 trace, worst-case bound $n(n - 1)/2 = O(n^2)$ |
| Section 1 (Equations 1–3) & Section 2 (Equation 5) | `Papers/arxiv_2306_13065/QuicksortAnalysis.lean` | Pivot-strategy invariance, uniform expectation $Q_n$, harmonic closed form $O(n \log n)$, $A_n = n! Q_n$, `SatisfiesMainRecurrence` and uniqueness |
| Section 2 (Preliminaries & Equation 4) | `Papers/arxiv_2306_13065/ParkingLucky.lean` | Preference-list sequential parking, lucky cars, `Fin.succAbove` lifting lemmas, Figure 2 examples, Gessel–Seo Equation (4) counterexample and repaired recall, `nearlyLuckyPrefs` ($\mathcal{L}_n$) |
| Section 2 (Equations 6–7) | `Papers/arxiv_2306_13065/CompetingCars.lean` | Competing cars and undesired spots, decomposition $\mathcal{L}_n = N_n \sqcup M_n$, bijection for $|N_n| = n L_{n-1}$ |
| Section 2 (Theorem 1, Equations 8–9 & 5) | `Papers/arxiv_2306_13065/RecurrenceProof.lean` | Enumeration of $M_n$ ($|M_n| = n |M_{n-1}| + 2(n - 1)!$), fixed-$k$ subcase counterexamples and combined $2(n - 1)!$ count, second-order recurrence for $L_n$, Theorem 1 ($L_n = A_n = n! Q_n$) |
| Section 3 (Equations 11–12) | `Papers/arxiv_2306_13065/StratifiedEnumeration.lean` | Partition $\mathcal{L}_n = (\mathcal{L}_n \setminus \mathrm{PF}_n) \sqcup (\mathcal{L}_n \cap \mathrm{PF}_n)$ and stratified enumeration by unlucky car $i$ and end-of-street block length $\ell$ |
| Section 3 (Theorem 3, Corollary 4, Equations 13–14) | `Papers/arxiv_2306_13065/AlternativeProof.lean` | Double-sum formula (Equation 10), half-count equinumerosity $L_n / 2$, binomial identity (Equation 13), harmonic alternative proof of Theorem 1 |
