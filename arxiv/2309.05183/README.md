# Data Summarization beyond Monotonicity: Non-monotone Two-Stage Submodular Maximization

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Shaojie Tang, *Data Summarization beyond Monotonicity:
Non-monotone Two-Stage Submodular Maximization* (`arXiv:2309.05183`), proved unconditionally
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Data Summarization beyond Monotonicity: Non-monotone Two-Stage Submodular Maximization*
- **Author(s)**: Shaojie Tang
- **Copyright**: Copyright © 2023 Shaojie Tang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.05183 (`arXiv:2309.05183`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

Given a finite ground set $\Omega$ and a finite family of nonnegative submodular set functions
$f_1, \dots, f_m : 2^\Omega \to \mathbb{R}_{\ge 0}$, the two-stage submodular maximization
problem seeks a reduced ground set $S \subseteq \Omega$ of size at most $l$ maximizing
$$F(S) = \sum_{i=1}^m \max_{A \subseteq S : |A| \le k} f_i(A).$$
Even when every $f_i$ is monotone and submodular, $F$ is not submodular in general.

This formalization covers all definitions, algorithms, lemmas, and approximation guarantees in
`main.tex` (generalizing the index set $[m]$ to an arbitrary finite
type `ι` and holding for all `k l : ℕ` without artificial positivity restrictions):

- **Algorithm 2 (`Trim`) and Lemma 1**: iterative removal of negative-marginal elements preserves
  monotonicity (`f B ≤ f (trim f B)`) and yields nonnegative reverse marginal contributions on all
  remaining elements.
- **Algorithm 1 (`Sampling-Greedy`)**: randomized local-search algorithm over the dummy-extended
  ground set `Ω ⊕ Fin l`, modeled as a finite probability mass function (`PMF`) using
  `Cslib.Probability.PMF.uniformOfFinset`.
- **Lemma 2 and Buchbinder et al. (2014) Lemma 2.2**: local-search gain lower bound via matching
  maps `π`, plus a self-contained elementary proof of the random-set lower bound
  `𝔼[g(R)] ≥ (1 - p) g(∅)` when `Pr[x ∈ R] ≤ p` for every element `x`.
- **Theorem 1 (Non-monotone case)**: `Sampling-Greedy` outputs a random set `S` with `|S| ≤ l`
  satisfying `𝔼[F(S)] ≥ (1 / (2e)) F(O)` for every feasible `O` with `|O| ≤ l` (and in particular
  any optimal solution `O`).
- **Section 3.2 (Enhanced monotone case)**: when each `f_i` is additionally monotone,
  `Sampling-Greedy` achieves `𝔼[F(S)] ≥ ((1 - 1 / e²) / 2) F(O)`.
- **Concrete witnesses**: non-degenerate joint witnesses on `Fin 4` inhabiting all hypotheses of
  the non-monotone theorem (using undirected edge-cut functions), the monotone theorem, and the
  non-submodularity observation for `F`.

## Upstream Libraries Used

- `TauCeti.Order.Lattice.Submodular`: `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.comp_latticeHom`,
  `TauCeti.IsSubmodular.add`, `TauCeti.isSubmodular_finsetSum`.
- `Cslib.Probability.PMF`: `Cslib.Probability.PMF.uniformOfFinset`, `uniformOfFinset_apply`.
- `CslibFrontier.Probability.PMF.Expect`: `Cslib.Probability.PMF.sum_toReal`, `sum_map_mul`,
  `sum_bind_mul`.

## Module Structure

- `Papers/arxiv_2309_05183/` — root entry point re-exporting all modules below.
- `Papers/arxiv_2309_05183/Defs.lean` — marginal gain, equivalence of `TauCeti.IsSubmodular` with
  diminishing returns, two-stage objective `F(S)` and optimum `O`, non-submodularity witness for
  `F`, local-search gains `swapGain`/`localGain`/`repSet`, dummy-item extension `Ω ⊕ Fin l`, and
  finite real-valued expectation `pmfExpect`.
- `Papers/arxiv_2309_05183/Algorithm.lean` — Algorithm 2 (`Trim`), Lemma 1 (`lemma_trim`),
  Algorithm 1 (`Sampling-Greedy`), state invariants (`IsValidState`), cardinality feasibility
  (`samplingGreedy_card_le`), and inclusion probability upper bound (`memSubSolProb_rounds_le`).
- `Papers/arxiv_2309_05183/Analysis.lean` — matching maps (`exists_matchingMap`), Lemma 2
  (`lemma_localGain_lower_bound`), Buchbinder et al. (2014) Lemma 2.2
  (`expect_submodular_ge_one_sub_max_prob`), recurrence bounds (`nonmonotone_recurrence`,
  `monotone_recurrence`), Theorem 1 (`theorem_samplingGreedy_nonmonotone`,
  `theorem_samplingGreedy_nonmonotone_opt`), Section 3.2 monotone bound
  (`theorem_samplingGreedy_monotone`, `theorem_samplingGreedy_monotone_opt`), and non-degenerate
  witnesses (`exists_nonmonotone_instance`, `exists_monotone_instance`).

## Source Correspondence (`main.tex`)

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2309_05183`) |
| :--- | :--- |
| Section 2, marginal gain & submodularity (`L116`) | `marginalGain`, `isSubmodular_iff_diminishingReturns` |
| Equation (1), two-stage objective `F(S)` (`L121`) | `feasibleSubsets`, `bestValue`, `twoStageObj` |
| Equation (2), optimal solution `O` (`L125`) | `twoStageOpt`, `IsOptimalSolution`, `exists_isOptimalSolution` |
| Section 2, non-submodularity of `F` (`L128`) | `not_isSubmodular_twoStageObj` |
| Section 3, `∇_i(x, y, A)`, Eq. (3) `∇_i(x, A)`, Eq. (4) `Rep_i(x, A)` (`L131–152`) | `swapGain`, `localGain`, `repSet`, `repSet_gain_eq`, `repSet_card_update_le` |
| Section 3, dummy items `Ω' = Ω ∪ Φ` (`L154, L232`) | `realItems`, `embedReal`, `extendDummy`, `marginalGain_extendDummy_dummy`, `localGain_extendDummy_dummy` |
| Algorithm 1 (`Sampling-Greedy`, `L166–183`) | `SamplingGreedyState`, `topLSet`, `updateState`, `samplingGreedyStep`, `samplingGreedyRounds`, `samplingGreedy` |
| Algorithm 2 (`Trim`, `L185–197`) | `trimStep`, `trimAlong`, `trim`, `IsTrimmed` |
| Lemma 1 (, `L199–202`) | `lemma_trim`, `trim_subset`, `le_trim`, `trim_isTrimmed` |
| Theorem 1 (non-monotone `1/(2e)` bound, `L207–212`) | `theorem_samplingGreedy_nonmonotone`, `theorem_samplingGreedy_nonmonotone_opt` |
| Lemma 2 (, `L235–240`) | `IsMatchingMap`, `exists_matchingMap`, `lemma_localGain_lower_bound` |
| Equations (4), (5), (7), (8), (16) (`L224–294`) | `submodular_sum_marginalGain_ge`, `submodular_sum_reverse_marginal_le`, `sum_localGain_ge_union_sub_two`, `round_topL_avg_gain_ge` |
| Inclusion probability & Buchbinder et al. Lemma 2.2 (`L304`) | `notMemProb_rounds_ge`, `memSubSolProb_rounds_le`, `expect_submodular_ge_one_sub_max_prob` |
| Recurrence & exponential bound (`L309–329`) | `inv_exp_one_le_one_sub_inv_pow`, `nonmonotone_recurrence` |
| Section 3.2 (enhanced monotone `(1 - 1/e²)/2` bound, `L331–344`) | `monotone_recurrence`, `theorem_samplingGreedy_monotone`, `theorem_samplingGreedy_monotone_opt` |
| Joint non-vacuity witnesses | `exists_nonmonotone_instance`, `exists_monotone_instance` |
