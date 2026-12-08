# Single Sample Prophet Inequality for Uniform Matroids of Rank 2

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Kanstantsin Pashkovich and Alice Sayutina, *"Single Sample Prophet
Inequality for Uniform Matroids of Rank 2"* (`arXiv:2306.17716v1`).

## Source & Attribution

- **Title**: Single Sample Prophet Inequality for Uniform Matroids of Rank 2
- **Authors**: Kanstantsin Pashkovich, Alice Sayutina
- **Copyright**: Copyright © 2023 the authors (retained under CC BY 4.0)
- **Source**: [arXiv:2306.17716v1](https://arxiv.org/abs/2306.17716) (`https://arxiv.org/abs/2306.17716`, `arXiv:2306.17716v1`, categories `cs.GT`, `math.OC`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), canonical URL `https://creativecommons.org/licenses/by/4.0/`, full legal code `https://creativecommons.org/licenses/by/4.0/legalcode`
- **Disclaimer of Warranties**: The original work and this adaptation are provided without warranties of any kind (see Section 5 of CC BY 4.0 at `https://creativecommons.org/licenses/by/4.0/legalcode`).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2306_17716/` and `Papers/arxiv_2306_17716/*.lean`) and companion documentation (`README.md`) are an AI-generated Lean 4 formalization adapted from `arXiv:2306.17716v1`. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized version**: `arXiv:2306.17716v1` (`version3.tex`).
- **Mathematical scope**: Every theorem, lemma, claim, algorithm, and lower-bound construction in the compiled source is formalized inside `namespace Papers.arxiv_2306_17716`:
  - **Algorithm 1**: offline selection `prophetSelect` on `Matroid.unif k n`, single-sample threshold `algThreshold` (`k`-th largest sample when `1 ≤ k ≤ n`, `dflt` otherwise), greedy sequential selection `onlineThresholdSelect`, causal deterministic online mechanism interface `onlineAcceptedSet` / `algorithmOneRule`, and adversarial arrival-order minimization at `Tuple.sort r`.
  - **Section 1.2 ("Bad Example")**: impossibility of achieving competitive ratio strictly below `2` by any causal deterministic rank-2 mechanism across independent nonnegative product distributions (`no_deterministic_sspi_better_than_two`).
  - **Section 1.3 ("Model")**: two-point coin-flip model (`twoPointSample`, `twoPointRealization`, `twoPointMeasure`), strictly descending order `w_1 > ... > w_{2n}` (`twoPointWeightSeq`), `Y`/`Z` and `S`/`R` classifications, first two `Z`-element indices `j^*`, `k^*` and paired `Y`-element indices `j^y`, `k^y`, and exact cylinder-counting probability formula (`uniformOn_twoPoint_prefix_family`).
  - **Section 1.4 ("Expected Gain of Prophet", Lemma 1.1 `\label{lm:prophet_prob}`)**: exact acceptance probabilities `p_j` (`twoPoint_prophet_accept_prob`) and expected prophet gain (`twoPoint_expected_prophet_gain`).
  - **Section 1.5 ("Expected Gain of Gambler", Lemma 1.2 `\label{lm:gambler_prob}`)**: case-by-case lower bounds `q_j` (`twoPoint_gambler_accept_prob_ge`) and expected gambler gain lower bound (`twoPoint_expected_gambler_gain_ge`).
  - **Tie-breaking and symmetry reduction**: lexicographic `[0, 1]` tie-breaking (`tieBreakLex`, `unitTieBreakMeasure`), measurability, a.e. distinctness for atomless (`NullSingletonClass`) distributions, and coordinate-wise flip-symmetry reduction (`lintegral_flipCfg_prophet_le_two_gambler`).
  - **Section 1.6 ("Putting Everything Together", Theorem 1.1 `\label{thm:main}`)**: Claims 1–3, prefix-sum inequality, discrete Abel summation, two-point Theorem 1.1 (`twoPoint_prophet_le_two_gambler`, `twoPoint_prophet_le_two_algorithmOneRule`), extended-real (`ℝ≥0∞`) `2`-competitiveness without finite-mean assumptions (`lintegral_pointwise_sspi_rank_two_competitive`, `lintegral_sspi_rank_two_competitive`, `lintegral_sspi_rank_two_competitive_of_nullSingletonClass`, `lintegral_algorithmOneRule_rank_two_competitive_of_nullSingletonClass`), and Bochner real-valued (`∫`, guarded by `Integrable`) pointwise/correlated SSPI (`pointwise_sspi_rank_two_competitive`), general independent nonnegative SSPI with `[0, 1]` tie-breaking (`sspi_rank_two_competitive`), and tie-breaker-free SSPI for atomless (`NullSingletonClass`) distributions (`sspi_rank_two_competitive_of_nullSingletonClass`, `algorithmOneRule_rank_two_competitive_of_nullSingletonClass`).

## Section-to-Module Mapping

| Source Section / Label | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 1, Algorithm 1 | `Papers/arxiv_2306_17716/Algorithm.lean` | `prophetSelect`, `algThreshold`, `onlineThresholdSelect`, `onlineAcceptedSet`, `algorithmOneRule`, `sum_onlineThresholdSelect_sort_le` |
| Section 1.2 ("Bad Example") | `Papers/arxiv_2306_17716/BadExample.lean` | `badExampleDetMeasure`, `badExampleRandMeasure`, `badExample_case_le_one`, `badExample_case_eq_two`, `no_deterministic_sspi_better_than_two` |
| Section 1.3 ("Model") | `Papers/arxiv_2306_17716/TwoPointModel.lean` | `twoPointSample`, `twoPointRealization`, `twoPointMeasure`, `twoPointWeightSeq`, `twoPointFirstZ`, `twoPointSecondZ`, `uniformOn_twoPoint_prefix_family` |
| Section 1.4, Lemma 1.1 | `Papers/arxiv_2306_17716/Formulas.lean`, `Papers/arxiv_2306_17716/TwoPointProphet.lean` | `prophetAcceptProb`, `twoPoint_prophet_accept_prob`, `twoPoint_expected_prophet_gain` |
| Section 1.5, Lemma 1.2 | `Papers/arxiv_2306_17716/Formulas.lean`, `Papers/arxiv_2306_17716/TwoPointGambler.lean` | `gamblerAcceptLowerBound`, `twoPoint_gambler_accept_prob_ge`, `twoPoint_expected_gambler_gain_ge` |
| Section 1.6, Claims 1–3 & `\eqref{eq:main}` | `Papers/arxiv_2306_17716/Comparison.lean` | `prophet_vs_gambler_claim1`, `prophet_vs_gambler_claim2`, `prophet_vs_gambler_claim3`, `prefix_prophet_le_two_gambler`, `weighted_prophet_le_two_gambler_fin` |
| Section 1 & 1.6, `[0, 1]` tie-breaking & symmetry | `Papers/arxiv_2306_17716/TieBreak.lean` | `tieBreakLex`, `unitTieBreakMeasure`, `sum_onlineThresholdSelect_tieBreakLex_eq_of_injective`, `lintegral_flipCfg_prophet_le_two_gambler` |
| Section 1 & 1.6, Theorem 1.1 | `Papers/arxiv_2306_17716/MainTheorem.lean` | `twoPoint_prophet_le_two_gambler`, `lintegral_sspi_rank_two_competitive`, `lintegral_algorithmOneRule_rank_two_competitive_of_nullSingletonClass`, `pointwise_sspi_rank_two_competitive`, `sspi_rank_two_competitive`, `algorithmOneRule_rank_two_competitive_of_nullSingletonClass` |
| Umbrella re-export | `Papers/arxiv_2306_17716/` | Re-exports all modules above |
