# The Many Routes to the Ubiquitous Bradley–Terry Model (`arXiv:2312.13619v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 (`v4.36.0`) formalization under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) of Ian Hamilton, Nicholas Tawn, and David Firth,
*The many routes to the ubiquitous Bradley-Terry model* (`arXiv:2312.13619v2`, `2025-08-07` revision).

## Formalization Notes

The notes below record statement discrepancies and minor expositional notes encountered while
formalizing `Bradley-Terry.tex` (`arXiv:2312.13619v2`, `2025-08-07`
revision) in Lean 4 under standard Lean axioms.

### 1. Primitivity vs. Irreducibility for Non-Averaged Power Limits (§§7.3–7.4, `Bradley-Terry.tex`)

- **Source text**: In §7.3, for a competition matrix $C$ assumed only to be
  irreducible (§1), the text states that by the Perron–Frobenius theorem both
  $\lim_{k \to \infty} (C / \rho)^k \boldsymbol{e}$ and $\lim_{k \to \infty} \hat{C}^k \boldsymbol{e}$
  (where $\hat{C} = D^{-1} C$) converge to the leading eigenvector. In §7.4, the
  Cesàro average $\lim_{r \to \infty} \frac{1}{r} \sum_{k=1}^r \hat{C}^k \boldsymbol{e}$ is equated
  directly to the unaveraged limit $\lim_{k \to \infty} \hat{C}^k \boldsymbol{e}$.
- **Mathematical note**: Because competition matrices satisfy $c_{ii} = 0$ for all $i$ (§1),
  any two-competitor tournament (or bipartite match graph) is irreducible with period $2$ rather
  than primitive (aperiodic). On a periodic irreducible competition matrix, the unaveraged power
  sequences $(C / \rho)^k \boldsymbol{e}$ and $\hat{C}^k \boldsymbol{e}$ oscillate and do not
  converge, whereas the Cesàro average $\frac{1}{r} \sum_{k=1}^r \hat{C}^k \boldsymbol{e}$ converges
  for every irreducible competition matrix.
- **Formalization & compiling counterexample** (`QuasiSymmetryEstimators.lean`):
  - Unaveraged convergence is proved under `C.IsPrimitive` (`tendsto_weiKendall_of_isPrimitive` and
    `tendsto_weiKendall_scroogeMatrix_of_isPrimitive`), while Cesàro convergence is proved for all
    irreducible competition matrices (`tendsto_cesaroScroogeAvg_of_isIrreducible`).
  - Concrete counterexample `periodicIrrCounterexample : Matrix (Fin 2) (Fin 2) ℝ := ![![0, 1], ![2, 0]]`:
    satisfies `IsCompetitionMatrix`, `Matrix.IsIrreducible`, and `IsQuasiSymmetric` (with rating
    vector `a = ![1, 2]`), fails `Matrix.IsPrimitive` (`not_isPrimitive_periodicIrrCounterexample`),
    and has oscillating unaveraged iterates `![1 / 2, 2]` (odd $k$) and `![1, 1]` (even $k \ge 2$)
    (`not_tendsto_weiKendall_scrooge_periodicIrrCounterexample`), whereas its Cesàro average
    converges to `![3 / 4, 3 / 2] = (3 / 4) • ![1, 2]`
    (`tendsto_cesaroScroogeAvg_periodicIrrCounterexample`).

### 2. Transition Probability Index Orientation in "Winner Stays On" / Barker's Algorithm (§7.5, `Bradley-Terry.tex`)

- **Source text**: In §7.5 (matching §1), $p_{ij}$ is defined as the probability that
  player $i$ beats player $j$,
  $$p_{ij} = \frac{\pi_i \phi_{ij}}{\pi_i \phi_{ij} + \pi_j \phi_{ji}},$$
  while §7.5 writes that when player $i$ is the current reigning champion and next opponent
  $j$ is proposed with probability $\phi_{ij}$, the transition probability of switching reigning
  champion from $i$ to $j$ is $\phi_{ij} p_{ij}$.
- **Mathematical note**: For the challenger $j$ to replace the reigning champion $i$, challenger
  $j$ must defeat $i$, which occurs with probability $p_{ji}$ rather than $p_{ij}$ (matching the
  standard Barker MCMC acceptance probability $\alpha(i, j) = \frac{\pi_j \phi_{ji}}{\pi_j \phi_{ji} + \pi_i \phi_{ij}} = p_{ji}$).
  With off-diagonal transition probability $\phi_{ij} p_{ji}$, detailed balance
  $\pi_i (\phi_{ij} p_{ji}) = \pi_j (\phi_{ji} p_{ij})$ holds and the normalized strength vector
  $\pi / \sum_k \pi_k$ is reversible and stationary; using $\phi_{ij} p_{ij}$ instead inverts the
  stationary odds to $\pi_i^{-1}$.
- **Formalization & compiling counterexample** (`QuasiSymmetryEstimators.lean`):
  - `barkerChampionMatrix` uses off-diagonal transition rates $\phi_{ij} p_{ji}$, for which
    `isReversibleMeasure_barkerChampionMatrix`, `isStationaryMeasure_barkerChampionMatrix`, and
    `tendsto_cesaro_barkerChampionMatrix` establish reversibility, stationarity, and Cesàro
    convergence to $\pi_j / \sum_k \pi_k$.
  - Concrete counterexample `barkerLiteralSwapMatrix`: for $\pi = (2, 1)$ and symmetric uniform
    proposal $\phi_{ij} = 1/2$ on `Fin 2`, off-diagonal transitions $\phi_{ij} p_{ij}$ fail
    stationarity for the target normalized strength $(2/3, 1/3)$
    (`not_isStationaryMeasure_barkerLiteralSwapMatrix`, which proves both non-stationarity of
    `![2 / 3, 1 / 3]` and stationarity of `![1 / 3, 2 / 3]`).

### 3. Continuity of the Base Distribution in Lehmann's Power Family (§4.2, `Bradley-Terry.tex`)

- **Source text**: In §4.2, for any distribution function $G(x)$ and independent
  random variables $X_i, X_j$ with $\mathbb{P}(X_k \le x) = G^{\pi_k}(x)$ ($\pi_k > 0$), the paper
  states $\mathbb{P}(X_i > X_j) = \pi_i / (\pi_i + \pi_j)$ ($i \neq j$).
- **Mathematical note**: The identity $\int_{x_i > x_j} \mathrm{d}G^{\pi_i}(x_i)\,\mathrm{d}G^{\pi_j}(x_j) = \pi_i / (\pi_i + \pi_j)$
  requires $G$ to be continuous (atom-free), so that ties $\{X_i = X_j\}$ have zero probability. If
  $G$ has jump discontinuities — for instance, the fair-Bernoulli base CDF on $\{0, 1\}$ with
  $G(x) = 0$ on $(-\infty, 0)$, $1/2$ on $[0, 1)$, and $1$ on $[1, \infty)$ — then each power law
  $G(x)^{\pi_k}$ ($\pi_k > 0$) is a non-degenerate distribution on $\{0, 1\}$ placing mass
  $(1/2)^{\pi_k} \in (0, 1)$ at $0$ and $1 - (1/2)^{\pi_k} \in (0, 1)$ at $1$, yet positive tie
  probability at $\{0, 1\}$ gives $\mathbb{P}(X_0 > X_1) = (1 - (1/2)^{\pi_0})(1/2)^{\pi_1} < \pi_0 / (\pi_0 + \pi_1)$
  for all $\pi_0, \pi_1 > 0$ (e.g., $1/4 \neq 1/2$ when $\pi_0 = \pi_1 = 1$).
- **Formalization & compiling counterexample** (`DiscriminalProcesses.lean`):
  - `integral_cdf_lehmann` and `lehmann_discriminal_btProb` take `(hGc : Continuous G)` alongside
    the standard CDF monotonicity and tail-limit hypotheses `Monotone G`,
    `Tendsto G atBot (𝓝 0)`, and `Tendsto G atTop (𝓝 1)`.
  - Non-degenerate discrete counterexample `lehmann_bernoulli_counterexample` (using
    `lehmannBernoulliBaseCDF` and `lehmannBernoulliMeasure`): verifies that for every
    $\pi_0 > 0, \pi_1 > 0$, `lehmannBernoulliMeasure (π k)` is a probability measure on $\mathbb{R}$
    with strictly positive masses in $(0, 1)$ at both $0$ and $1$ satisfying
    `cdf (lehmannBernoulliMeasure (π k)) x = lehmannBernoulliBaseCDF x ^ π k` for all $x$, while
    `((lehmannBernoulliMeasure (π 0)).prod (lehmannBernoulliMeasure (π 1))).real {q | q.2 < q.1}`
    equals `(1 - (1 / 2) ^ π 0) * (1 / 2) ^ π 1 < btProb π 0 1`.

### 4. Minor Expositional & Numerical Table Notes

- **§2.4 Fisher–Neyman base factor in pairwise Binomial sufficiency (`Bradley-Terry.tex`, §2.4)**:
  In §2.4, sufficiency of the wins vector $\boldsymbol{w}$ (given match counts $M$) is
  described informally as making the full Binomial table likelihoods
  $\prod_{i<j} \binom{m_{ij}}{c_{ij}} p_{ij}^{c_{ij}}(1 - p_{ij})^{m_{ij} - c_{ij}}$ identical for
  two competition matrices $C, C'$ sharing $M$ and $\boldsymbol{w}$, before passing immediately to
  the log-likelihood up to an additive constant. By Fisher–Neyman factorization,
  $(M, \boldsymbol{w})$ determines the parameter-dependent kernel `btPairwiseKernel C p`
  (`btPairwiseLikelihood C p / btPairwiseBinomFactor C`, equivalently `btPairwiseLogLikelihood`)
  rather than the parameter-free multiplicity `btPairwiseBinomFactor C`
  (`likelihood_wins_sufficient_iff_exists_btProb` and `btPairwiseLikelihood_btProb_fisherNeyman` in
  `Axiomatic.lean`); for $m_{ij} = 2$ on `Fin 3`, `btPairwiseLikelihood_cycleSwap_ne_counterexample`
  shows that a 3-cycle swap preserves $M$, $\boldsymbol{w}$, and `btPairwiseKernel _ (btProb π)`
  while multiplying `btPairwiseLikelihood _ (btProb π)` by $2^3 = 8$.
- **§4.1 Typographical sign in intermediate display (`Bradley-Terry.tex`, §4.1)**: In the second line
  of the exponential-comparison display, the integrand prints $(1 - \mathrm{e}^{x/\pi_j})$
  for $(1 - \mathrm{e}^{-x/\pi_j})$; both the CDF definition and the subsequent lines
  use the negative exponent $-x/\pi_j$, and `integral_cdf_expMeasure_mul_pdf` in
  `DiscriminalProcesses.lean` proves the display with $-x/\pi_j$.
- **§7.1 Table 4(b) numerical PageRank entries (`Bradley-Terry.tex`, §7.1 Table 4(b))**: For the three-team
  tournament $C_b = \begin{psmallmatrix} 0 & 10 & 72 \\ 5 & 0 & 60 \\ 18 & 30 & 0 \end{psmallmatrix}$
  in Table 2(b), Table 4(b) reports undamped PageRank ratings `0.98(2), 0.86(3), 1(1)` with $H$
  standardized to $1$. Solving $C_b D_b^{-1} \boldsymbol{\alpha} = \boldsymbol{\alpha}$ with column
  loss totals $D_b = \mathrm{diag}(23, 40, 132)$ and $\alpha_H = 1$ yields the unique exact vector
  $(23/33, 20/33, 1) \approx (0.70, 0.61, 1)$ (`table2bPageRank_unique`, `table2bPageRank_zero_ne`
  in `BenchmarkTournaments.lean`), which preserves the qualitative ranking reversal $H > F > G$
  (`table2bPageRank_order`). (The printed values `0.98, 0.86, 1` are close to the leading eigenvector of
  $C_b D_a^{-1} \approx (0.9813, 0.8533, 1)$ — which rounds to `0.98, 0.85, 1` — obtained when the diagonal $D_a = \mathrm{diag}(8, 15, 22)$
  from Table 2(a) is not updated to $D_b$.)
- **§7.3 Wei–Kendall intermediate iterate ordering (`Bradley-Terry.tex`, §7.3)**: Following the
  exact vectors ${}_3\boldsymbol{\alpha}_{\mathrm{WK}}$ through ${}_7\boldsymbol{\alpha}_{\mathrm{WK}}$
  for Table 1, the text remarks "Note that $E$ continues to be ranked higher than $D$ and $C$."
  As verified in `weiKendallIter_table1Competition_rank_D` and `weiKendallIter_table1Competition_rank_C`
  (`BenchmarkTournaments.lean`), $E$ strictly outranks $D$ at every step $k = 2, \dots, 7$ and
  strictly outranks $C$ at $k = 2, 3, 6, 7$ as well as in the Perron–Frobenius limit
  (`table1WeiKendallLimit_order`), while transiently satisfying $C > E > D$ ($9 > 7 > 6$) at $k = 4$
  and tying $E = C > D$ ($13 = 13 > 7$) at $k = 5$.

## Source & Attribution

- **Title**: *The many routes to the ubiquitous Bradley-Terry model*
- **Author(s)**: Ian Hamilton, Nicholas Tawn (Nick Tawn), David Firth
- **Copyright**: Copyright © 2025 Ian Hamilton, Nicholas Tawn, David Firth (retained under
  CC BY 4.0).
- **Source**: <https://arxiv.org/abs/2312.13619> (`arXiv:2312.13619v2`, `2025-08-07` revision; arXiv
  `math.ST`, 2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0),
  <https://creativecommons.org/licenses/by/4.0/> (legal code:
  <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: The source work and this adapted formalization are provided as-is,
  without warranties or representations of any kind (see Section 5 of CC BY 4.0,
  <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: This directory (`Papers/arxiv_2312_13619/`, `README.md`,
  `## Formalization Notes`) and `Papers/arxiv_2312_13619/` are an AI-generated Lean 4 mathematical
  formalization adapted from `Bradley-Terry.tex`, translating the
  axiomatic, variational, discriminal-process, statistical-model, game-theoretic, quasi-symmetric
  spectral/MCMC, exponential-family, and benchmark-tournament derivations into Lean 4. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope and Module Structure

- Package modules: [`Papers/arxiv_2312_13619/`](Papers/arxiv_2312_13619/)
  (`Papers.arxiv_2312_13619`, all declarations in `namespace Papers.arxiv_2312_13619`).
- Every formalizable definition, derivation, characterization, estimator, exponential-family
  identity, and tournament example in `Bradley-Terry.tex` is proved
  under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and
  zero external axioms.

| Module | Source section (`Bradley-Terry.tex`) | Key Lean declarations (`namespace Papers.arxiv_2312_13619`) |
|:--- |:--- |:--- |
| [`Basic.lean`](Papers/arxiv_2312_13619/Basic.lean) | §1, §3.1, §3.3 | `btProb`, `btLogProb`, `btLogProb_eq_sigmoid`, `matchMatrix`, `rowWins`, `colLosses`, `totalMatches`, `IsCompetitionMatrix`, `IsFordConnected`, `isIrreducible_iff_isFordConnected`, `retrodictiveCriterion`, `expectedBTMatrix`, `sum_fin_lt_add_swap`, `sum_fin_lt_eq_half_sum`, `mcCullaghVec`, `norm_mcCullaghVec` |
| [`Axiomatic.lean`](Papers/arxiv_2312_13619/Axiomatic.lean) | §2.1–§2.4 | `SatisfiesOddsTransitivity`, `SatisfiesProductRule`, `prob_lt_of_oddsTransitivity`, `jech_indirect_odds`, `cocycle_eq_sub`, `exists_btProb_of_satisfiesProductRule`, `IsCompleteChoiceSystem`, `SatisfiesLuceChoiceAxiom`, `satisfiesLuceChoiceAxiom_iff_exists_strength`, `SatisfiesReciprocity`, `reversible_stochasticMatrix_tfae`, `btPairwiseLikelihood`, `btPairwiseKernel`, `cycleSwapMatrix`, `wins_sufficient_iff_exists_btProb`, `likelihood_wins_sufficient_iff_exists_btProb` |
| [`OptimizationObjectives.lean`](Papers/arxiv_2312_13619/OptimizationObjectives.lean) | §3.1–§3.3 | `avgWinProb`, `effectiveMatches`, `retrodictiveCriterion_iff_avgWinProb_eq_div_effectiveMatches`, `btEntropy`, `btEntropyLagrangian`, `hasDerivAt_btEntropyLagrangian_zero_iff`, `btEntropy_le_of_retrodictiveCriterion`, `btLogLikelihood`, `eq_btLogProb_of_hasDerivAt_logistic`, `btLogLikelihood_btLogProb_le_of_retrodictiveCriterion`, `sum_mul_sq_norm_sub_mcCullaghVec` |
| [`DefinitionalSimplicity.lean`](Papers/arxiv_2312_13619/DefinitionalSimplicity.lean) | §3.4–§3.5 | `ArithOp`, `Expr2`, `Expr1`, `SatisfiesSimplicityCriteria2`, `not_satisfiesSimplicityCriteria2_of_flops_le_one`, `eval_eq_bt_of_flops_le_two`, `eval_eq_bt_of_flops_le_two_of_crit_one_two_five`, `SatisfiesSimplicityCriteria1`, `not_satisfiesSimplicityCriteria1_of_flops_le_one`, `eval_eq_div_one_add_of_flops_le_two` |
| [`DiscriminalProcesses.lean`](Papers/arxiv_2312_13619/DiscriminalProcesses.lean) | §4.1–§4.2.3 | `measureReal_lt_of_indepFun`, `exp_discriminal_btProb`, `map_lehmann_eq_betaMeasure`, `lehmann_discriminal_btProb`, `lehmann_bernoulli_counterexample`, `gumbel_discriminal_btProb`, `gumbel_discriminal_btProb_mean`, `weibull_discriminal_btProb`, `frechet_discriminal_btProb` |
| [`StandardModels.lean`](Papers/arxiv_2312_13619/StandardModels.lean) | §5.1–§5.5 | `rasch_cond_eq_btLogProb`, `stdRankVec`, `norm_stdRankVec`, `stdRankVec_benchmark_example`, `mallows_pair_ratio_eq_btLogProb`, `mcCullaghVec_ne_stdRankVec`, `mcCullaghSphereVec`, `vmf_pair_ratio_eq_btLogProb`, `cox_discriminal_btProb`, `cox_smooth_hazard_integral`, `cox_stratified_match_factor`, `network_cond_eq_btLogProb` |
| [`GameScenarios.lean`](Papers/arxiv_2312_13619/GameScenarios.lean) | §6.1–§6.4 | `poisson_scoring_btProb`, `poisson_cond_binomial`, `gamma_one_rate_discriminal_btProb`, `tsum_suddenDeathRoundProb_eq_btProb`, `diffContestMatrix`, `diffContest_hitBeforeProb_mid_eq_btProb`, `accWinProb_eq_btProb`, `btProcessGenerator`, `exp_smul_btProcessGenerator`, `tendsto_exp_smul_btProcessGenerator_btProb` |
| [`QuasiSymmetryEstimators.lean`](Papers/arxiv_2312_13619/QuasiSymmetryEstimators.lean) | §7.0–§7.5 | `IsQuasiSymmetric`, `isQuasiSymmetric_iff_caussinus`, `isQuasiSymmetric_expectedBTMatrix`, `pageRankColMatrix`, `scroogeMatrix`, `scrooge_consistent_of_quasiSymmetric`, `IsFairBetsRating`, `fairBets_reducedTournament_consistent`, `weiKendallIter`, `tendsto_weiKendall_of_isPrimitive`, `rpiVec`, `tendsto_cesaroScroogeAvg_of_isIrreducible`, `barkerChampionMatrix`, `isReversibleMeasure_barkerChampionMatrix`, `tendsto_cesaro_barkerChampionMatrix` |
| [`DiscussionExpFamily.lean`](Papers/arxiv_2312_13619/DiscussionExpFamily.lean) | §8.1–§8.2 | `expFamilyLogLik`, `expFamily_stationary_iff`, `pairwiseExpFamilyLogLik_eq_canon`, `submodelLogLik_eq`, `btSubmodelLogLik`, `hasDerivAt_btSubmodelLogLik_zero_iff_retrodictive`, `integral_tilted_id_bernoulliBaseMeasure`, `pointsTotal_cycleSwapMatrix`, `raceResultVec`, `norm_raceResultVec`, `raceResultVec_pair_eq_mcCullaghVec` |
| [`BenchmarkTournaments.lean`](Papers/arxiv_2312_13619/BenchmarkTournaments.lean) | §7 Tables 1–4 | `table1Competition`, `table1PageRank`, `table1Scroogefactor`, `weiKendallIter` steps 1–7, `table2aCompetition`, `table2bCompetition`, `table2BTStrength`, `table2aPageRank`, `table2bPageRank` |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2312_13619
lake exe axioms --module Papers.arxiv_2312_13619
```
