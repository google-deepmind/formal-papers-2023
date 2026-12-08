# Faster identification of faster Formula 1 drivers via time-rank duality

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **arXiv:2312.14637v2** (`Papers.arxiv_2312_14637`).

## Formalization Notes

Source: John Fry, Tom Brighton, and Silvio Fanzon, *Faster identification of faster Formula 1 drivers via time-rank duality*, [arXiv:2312.14637v2](https://arxiv.org/abs/2312.14637) (*Economics Letters*, 237, 111671, 2024, [https://doi.org/10.1016/j.econlet.2024.111671](https://doi.org/10.1016/j.econlet.2024.111671)).

None. In the source paper, propositions and equations use separate compiled numbering: **Proposition 1** (Section 2) and **Proposition 2** (Appendix), alongside **Equation (1)** (Section 2 RSS objective), **Equations (2)–(4)** (Section 3 Gaussian rank model), and **Equation (5)** (Section 5 second-driver confidence interval).

## Source & Attribution

- **Title**: *Faster identification of faster Formula 1 drivers via time-rank duality*
- **Author(s)**: John Fry, Tom Brighton, and Silvio Fanzon (Centre for Mathematical Sciences, School of Natural Sciences, University of Hull)
- **Copyright**: Copyright © 2023–2024 John Fry, Tom Brighton, and Silvio Fanzon, retained under Creative Commons Attribution 4.0 International.
- **Source**: [arXiv:2312.14637v2](https://arxiv.org/abs/2312.14637) (`https://arxiv.org/abs/2312.14637`), submitted 2023-12-22, updated 2024-03-25 (`stat.AP`, `math.PR`); published in *Economics Letters*, 237, 111671, 2024 ([https://doi.org/10.1016/j.econlet.2024.111671](https://doi.org/10.1016/j.econlet.2024.111671)).
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Disclaimer of Warranties**: Both the original paper and this adaptation are provided on an "as-is" basis without warranties or representations of any kind, as set forth in Section 5 of CC BY 4.0 ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv_2312_14637/`, `Papers/arxiv_2312_14637/`, and `README.md` are an AI-generated formalization adapted from `arXiv:2312.14637v2`, translating and proving the mathematical statements in Lean 4. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview & Scope

All formalized definitions, propositions, and theorems are proved in **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero extra axioms.

- **Formalized scope**: Every formalizable mathematical definition, proposition, equation, and proof in Section 2 (Proposition 1, Residual Sum of Squares calibration Equation (1), fractional bookmakers' odds conversion and Štrumbelj renormalization), Section 3 (Gaussian rank win-probability model Equation (2), homoscedastic quantile inversion Equation (3), rank-sum conservation and implied regression parameters Equation (4), strict negativity of the standard normal quantile sum and positivity of the implied rank standard deviation $\hat{\sigma} > 0$ on the probability simplex for $n \ge 3$ cars, and forward/inverse time-rank duality), Section 5 (second-driver confidence interval Equation (5), pure car-ordered grid rank differences, and teammate implied-rank difference characterization), and the Appendix (Proposition 2 for rate-parameterized Weibull distributions with common shape parameter $k > 0$ and its specialization to Proposition 1 at $k = 1$).
- **Outside the formal scope**: Empirical R stepwise regression fitting on historical 2022 Formula 1 season rankings (Table 3) and numerical floating-point tables of 2023 Qatar Grand Prix betting data (Tables 1 and 2) are empirical data illustrations outside the deductive scope, except for their exact algebraic calibration formulas and the explicit Lewis Hamilton 25/1 odds conversion identity verified in `ExponentialRace.lean`.

## Module Correspondence

| Source section / label | Description | Lean module(s) | Key declarations |
|:--- |:--- |:--- |:--- |
| Appendix (Proposition 2, lines 297–336) | Rate-parameterized Weibull law $\mathrm{Weibull}(\lambda, k)$, survival $e^{-\lambda x^k}$, CDF $1 - e^{-\lambda x^k}$, density $k \lambda x^{k-1} e^{-\lambda x^k}$, $k = 1$ reduction to `expMeasure`, law of the minimum of independent Weibull times (Proposition 2(i)), pairwise ordering probability $\frac{\lambda_X}{\lambda_X + \lambda_Y}$ (Proposition 2(ii)), and race-winning probability $\frac{\lambda_j}{\sum_i \lambda_i}$ (Proposition 2(iii)) | [`WeibullRace.lean`](Papers/arxiv_2312_14637/WeibullRace.lean) | `rateWeibullMeasure`, `rateWeibullPDFReal`, `cdf_rateWeibullMeasure_eq`, `measureReal_Ici_rateWeibullMeasure`, `rateWeibullMeasure_one_eq_expMeasure`, `hasLaw_min_rateWeibullMeasure`, `measureReal_le_of_indepFun_rateWeibullMeasure`, `measureReal_forall_le_rateWeibullMeasure`, `rateWeibullRaceMeasure` |
| Section 2 (Proposition 1 & Equation (1), lines 86–120) | Law of the minimum of independent exponential times (Proposition 1(i)), pairwise exponential ordering probability (Proposition 1(ii)), exponential race-winning probability (Proposition 1(iii)), Residual Sum of Squares Equation (1) and zero-RSS characterization, fractional bookmakers' odds conversion (`25/1 -> 1/26`), and Štrumbelj renormalization | [`ExponentialRace.lean`](Papers/arxiv_2312_14637/ExponentialRace.lean) | `hasLaw_min_expMeasure`, `measureReal_le_of_indepFun_expMeasure`, `measureReal_forall_le_expMeasure`, `expRaceMeasure`, `raceWinProb`, `raceWinRSS`, `raceWinRSS_eq_zero_iff`, `oddsToRawProb`, `oddsToRawProb_twenty_five`, `oddsToImpliedProb`, `sum_oddsToImpliedProb` |
| Section 3 (Equations (2)–(4), lines 177–193) | Gaussian rank model $r_i \sim N(\mu_i, \sigma_i^2)$ and win probability $\Phi((1.5 - \mu_i)/\sigma_i)$, homoscedastic quantile inversion $\mu_i = 1.5 - \sigma \Phi^{-1}(p_i)$, rank-sum conservation $\sum_{i=1}^n \mu_i = n(n+1)/2$, universal negativity $\sum_{i=1}^n \Phi^{-1}(p_i) < 0$ and positivity $\hat{\sigma} > 0$ on the simplex for $n \ge 3$, uniqueness of $(\hat{\mu}, \hat{\sigma})$, and $n = 2$ boundary analysis | [`RankRegression.lean`](Papers/arxiv_2312_14637/RankRegression.lean) | `winRankThreshold`, `rankWinProb`, `measureReal_le_three_div_two_of_hasLaw_gaussianReal`, `rankMeanOfProb`, `rankWinProb_eq_iff`, `sum_Icc_ranks_eq`, `impliedRankStd`, `impliedRankMean`, `sum_quantile_gaussianReal_zero_one_neg`, `impliedRankStd_pos`, `sum_impliedRankMean_eq_of_simplex`, `rankWinProb_impliedRankMean`, `eq_impliedRankMean_and_std_iff` |
| Section 5 (Equation (5), lines 282–290) | Second-driver 95% confidence interval $(-0.581, 1.013)$, pure car-ordered grid rank spacing, and teammate implied-rank gap formula $\hat{\mu}_j - \hat{\mu}_i = \hat{\sigma}(\Phi^{-1}(p_i) - \Phi^{-1}(p_j))$ | [`RankRegression.lean`](Papers/arxiv_2312_14637/RankRegression.lean), [`TimeRankDuality.lean`](Papers/arxiv_2312_14637/TimeRankDuality.lean) | `secondDriverCIMin`, `secondDriverCIMax`, `one_lt_secondDriverCIMax`, `carOrderedLeadRank`, `carOrderedSecondRank`, `impliedRankMean_sub_impliedRankMean`, `lt_impliedRankMean_sub_iff`, `secondDriverCIMax_lt_dualRankMean_sub_iff` |
| Sections 2, 3, 5 & Appendix (Time-Rank Duality) | Equivalence between exponential/Weibull race-time parameterizations and homoscedastic Gaussian rank parameterizations, scale invariance, round-trip parameter recovery, and order reversal between finishing-time rates and implied rank means | [`TimeRankDuality.lean`](Papers/arxiv_2312_14637/TimeRankDuality.lean) | `dualRankStd`, `dualRankMean`, `dualRankStd_pos`, `sum_dualRankMean_eq`, `rankWinProb_dualRankMean`, `measureReal_rank_eq_measureReal_forall_le_rateWeibullMeasure`, `measureReal_rank_eq_measureReal_forall_le_expMeasure`, `dualTimeRate`, `dualRankMean_lt_dualRankMean_iff` |

## Verification

Built and checked under Lean `v4.36.0` (`Papers.arxiv_2312_14637`):

- Scoped build: `lake build`
- Linter: `lake exe runLinter --no-build`
- Module system: `lake exe module-system PaperLib Papers`
- Axioms: `lake exe axioms --module Papers.arxiv_2312_14637` (`propext`, `Classical.choice`, `Quot.sound` only)
