# Ruin probability for renewal risk models with neutral net profit condition (`arXiv:2306.01502`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Ruin probability for renewal risk models with neutral net profit condition* by Andrius Grigutis, Arvydas Karbonskis, and Jonas Šiaulys (`arXiv:2306.01502`).

## Formalization Notes

Compiled source: `sample.tex` (`arXiv:2306.01502`, DOI `10.15388/namc.2023.28.33507`). Unless noted otherwise, Lean declarations below use zero-based seasonal indexing `j ∈ {0, …, N - 1}` corresponding to `j ∈ {1, …, N}` in the source text.

### 1. Section 3, lines 314–318: Single-coordinate support claims in the `N`-seasonal perturbation

In the `N`-seasonal discrete-time risk model (with integer premium rate `c ≥ 1`, period `N ≥ 1`, and `S_N = ∑_{j=0}^{N-1} X_j` under the standing assumptions `cN - 𝔼[S_N] = 0` and `ℙ(S_N = cN) < 1`), lines 314–318 state:

> *"In such a case we can choose any random variable from $\{X_1, X_2, \ldots, X_N\}$ and define the random vector $(X_j^*, X_j)$ such that $\mathbb{P}(X_j^* \leqslant X_j) = 1$ where $j \in \{1, 2, \ldots, N\}$ is some fixed number. ... Note that conditions $\mathbb{P}(X_j \geqslant c) = 1$ and $\mathbb{P}(S_N = cN) < 1$ imply the estimate $cN - \mathbb{E}S_N < 0$ which is not the case under consideration. Hence, always there exists at least one value in the set $\{0, 1, \ldots, c-1\}$ for r.v. $X_j$ which we can choose to enlarge its probability defining $X_j^*$."*

Both component claims hold for `N = 1`, but do not hold as stated when `N ≥ 2`:

#### 1a. An arbitrary coordinate `j` need not take values in `{0, …, c - 1}`

For `N ≥ 2`, fixing an arbitrary coordinate `j ∈ {0, …, N - 1}` and assuming `ℙ(X_j ≥ c) = 1` and `ℙ(S_N = cN) < 1` does **not** contradict `cN - 𝔼[S_N] = 0`, because another seasonal coordinate can have mean strictly below `c`.

- **Counterexample (`Papers.arxiv_2306_01502.erratum_seasonal_min_counterexample` in [DiscreteModel.lean](Papers/arxiv_2306_01502/DiscreteModel.lean))**: Let `c = 2`, `N = 2`, `X_0 ≡ 3`, and `X_1 ~ (1/2) δ_0 + (1/2) δ_2`. All standing and local hypotheses of Theorem 1 hold: `cN - 𝔼[S_2] = 4 - (3 + 1) = 0` and `ℙ(S_2 = 4) = 0 < 1`. Yet for `j = 0`, `ℙ(X_0 ≥ 2) = 1` and `ℙ(X_0 < 2) = 0`.
- **Adjusted formulation (`Papers.arxiv_2306_01502.exists_coord_lt_premium_of_seasonal_net_profit` in [DiscreteModel.lean](Papers/arxiv_2306_01502/DiscreteModel.lean))**: Under `c > 0`, `N > 0`, `cN - 𝔼[S_N] = 0`, and `ℙ(S_N = cN) < 1`, there exists *some* coordinate `j ∈ {0, …, N - 1}` and *some* `k < c` with `ℙ(X_j = k) > 0` (equivalently, `ℙ(X_j ≥ c) = 1` for **all** `j ∈ {0, …, N - 1}` together with `ℙ(S_N = cN) < 1` forces `cN - 𝔼[S_N] < 0`).

#### 1b. A coordinate taking a value in `{0, …, c - 1}` need not be non-degenerate

Even if one restricts attention to a coordinate `j` satisfying `ℙ(X_j < c) > 0`, that coordinate can be deterministic at a single value in `{0, …, c - 1}`, leaving no strictly larger support value `l > k` in `X_j` from which to transfer mass to `k ∈ {0, …, c - 1}` (as needed to define a non-negative coupled variable `X_j^* ≤ X_j` with `𝔼[X_j^*] < 𝔼[X_j]`).

- **Counterexample (`Papers.arxiv_2306_01502.erratum_seasonal_nondegenerate_counterexample` in [DiscreteModel.lean](Papers/arxiv_2306_01502/DiscreteModel.lean))**: Let `c = 2`, `N = 2`, `X_0 ≡ 1`, and `X_1 ~ (1/2) δ_2 + (1/2) δ_4`. All hypotheses of Theorem 1 hold (`4 - 𝔼[S_2] = 0`, `ℙ(S_2 = 4) = 0 < 1`), yet **neither** coordinate `j ∈ {0, 1}` simultaneously satisfies `ℙ(X_j < 2) > 0` and takes at least two distinct values with positive probability (`X_0` is degenerate at `1 < 2`, while `X_1 ≥ 2` almost surely).
- **Adjusted formulation (`Papers.arxiv_2306_01502.exists_nondegenerate_coord_pair_of_seasonal_net_profit` in [DiscreteModel.lean](Papers/arxiv_2306_01502/DiscreteModel.lean))**: Under `cN - 𝔼[S_N] = 0` and `ℙ(S_N = cN) < 1`, there exists *some* coordinate `j ∈ {0, …, N - 1}` taking at least two distinct values `0 ≤ k < l` with positive probability (`0 < ℙ(X_j = k)` and `0 < ℙ(X_j = l)`), which suffices to form a downward mass-transfer coupling `(X_j^*, X_j)` on `ℕ_0` even though `k` need not lie below `c` (for instance `j = 1`, `k = 2`, `l = 4` in the example above).

## Source & Attribution

- **Title**: *Ruin probability for renewal risk models with neutral net profit condition*
- **Author(s)**: Andrius Grigutis, Arvydas Karbonskis, Jonas Šiaulys
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2306.01502 (`arXiv:2306.01502v1`); DOI: https://doi.org/10.15388/namc.2023.28.33507; Published (math.PR, DOI 10.15388/namc.2023.28.33507)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Compiled theorem coverage**: All formalizable main theorems and lemmas of `sample.tex` (`arXiv:2306.01502`) are formalized unconditionally inside `namespace Papers.arxiv_2306_01502`:
  - Section 1 (Eqs. (1), (2)): general E. Sparre Andersen surplus process, ruin time, ultimate ruin and survival probabilities, and running-supremum representation (`ruinProb_eq_prob_supWalkGain_gt`).
  - Section 2 (Lemma 4): concentration inequality for sums of nonnegative i.i.d. random variables (`lem_concentration`, `lem_concentration_of_nonneg`) together with uniform Markov–Laplace geometric bounds on convolution powers (`tsum_convolutionPower_Iic_le_of_tail_ge`).
  - Section 3 (Eqs. (4)–(12)) and Theorem 1: discrete-time `N`-seasonal risk model definitions, homogeneous (`c = 1, N = 1`) downward coupling, generating-function derivative bounds, recurrence, and `thm_discrete_unit`, plus the general `N`-seasonal recurrence (`discreteSurvivalProb_seasonal_recurrence`) and Theorem 1 (`thm_discrete` for all `c ≥ 1, N ≥ 1`).
  - Section 4 (Theorem 2): classical Cramér–Lundberg risk model under neutral net profit condition (`thm_classical`), proved via downward claim perturbation (`pertClaim`) and the Pollaczek–Khinchine series.
  - Section 5 (Theorem 3): general E. Sparre Andersen renewal risk model under neutral net profit condition (`thm_andersen`), proved via downward claim perturbation, the ascending-ladder Pollaczek–Khinchine representation, the uniform Markov–Laplace tail bound, and Spitzer series divergence.
- **Explicit scope note on Section 3's matrix system (Eq. (14))**: As noted in Section 3 of the preprint (lines 358–360), nonsingularity of the `cN \times cN` root-related linear system matrix `M_{cN \times cN}` in Eq. (14) is not established in general. Accordingly, the conditional matrix remarks (Eqs. (13)–(14) and lines 370–404) are not formalized; instead, `thm_discrete` is proved unconditionally for all `c ≥ 1, N ≥ 1` via the `N`-block random-walk reduction (`discreteRuinProb_block_le`) and mean-zero random walk recurrence. Section 3's coordinate-support remarks (lines 314–318) contain two small discrepancies for `N ≥ 2`, documented with compiling counterexamples and adjusted formulations in `## Formalization Notes`.

## Module Overview

| Section / `.tex` reference | Lean module | Key declarations |
|:--- |:--- |:--- |
| Umbrella export | [Papers/arxiv_2306_01502/](Papers/arxiv_2306_01502/) | Re-exports all seven modules |
| Sec. 1 (Eqs. (1), (2)), Sec. 3 (Eqs. (4)–(8)) | [Defs.lean](Papers/arxiv_2306_01502/Defs.lean) | `arrivalTime`, `andersenCounting`, `andersenSurplus`, `ruinTime`, `ruinProb`, `survivalProb`, `supWalkGain`, `ruinProb_eq_prob_supWalkGain_gt`, `discreteSurplus`, `discreteRuinTime`, `supDiscreteGain`, `discreteRuinProb`, `discreteSurvivalProb`, `discreteStrictSurvivalProb`, `discreteSurvivalProb_eq_discreteStrictSurvivalProb_succ` |
| Sec. 2 (Lemma 4) | [Concentration.lean](Papers/arxiv_2306_01502/Concentration.lean) | `integral_exp_neg_le_of_tail_ge`, `measureReal_convolutionPower_Iic_le_of_tail_ge`, `tsum_convolutionPower_Iic_le_of_tail_ge`, `lem_concentration`, `lem_concentration_of_nonneg` |
| Sec. 3 (Eqs. (11), (12), lines 277–308) | [DiscreteRecurrence.lean](Papers/arxiv_2306_01502/DiscreteRecurrence.lean) | `discretePMF`, `pgfNat`, `survGenFun`, `discreteSurvivalCoeff`, `hasFPowerSeriesOnBall_pgfNat`, `splitNat`, `infinitePi_eq_map_splitNat`, `discreteSurvivalProb_unit_convolution`, `discreteSurvivalProb_unit_rec`, `survGenFun_eq_div_pgfNat_sub` |
| Sec. 3 (Eqs. (9), (10), `c = 1, N = 1` proof of Theorem 1) | [DiscreteCoupling.lean](Papers/arxiv_2306_01502/DiscreteCoupling.lean) | `coupledDiscretePairLaw`, `coupledDiscretePairLaw_properties`, `coupledDiscrete_sum_le_and_surv_le`, `discreteSurvivalProb_unit_le_iteratedDeriv`, `thm_discrete_unit` |
| Sec. 3 (Theorem 1, lines 314–368) | [DiscreteModel.lean](Papers/arxiv_2306_01502/DiscreteModel.lean) | `discreteSurvivalProb_seasonal_recurrence`, `discreteRuinProb_block_le`, `thm_discrete`, `erratum_seasonal_min_counterexample`, `erratum_seasonal_nondegenerate_counterexample`, `exists_coord_lt_premium_of_seasonal_net_profit`, `exists_nondegenerate_coord_pair_of_seasonal_net_profit` |
| Sec. 4 (Theorem 2) | [ClassicalModel.lean](Papers/arxiv_2306_01502/ClassicalModel.lean) | `pertClaim`, `thm_classical` |
| Sec. 5 (Theorem 3) | [AndersenModel.lean](Papers/arxiv_2306_01502/AndersenModel.lean) | `thm_andersen` |
