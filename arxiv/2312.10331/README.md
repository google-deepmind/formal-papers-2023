# Gambling under Unknown Probabilities as a Proxy for Real World Decisions under Uncertainty (`arXiv:2312.10331`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of David J. Aldous and F. Thomas Bruss, *Gambling under unknown probabilities as a proxy for real world decisions under uncertainty* (`arXiv:2312.10331`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All references are to the staged source `paper_Nov.tex` (dated December 8, 2020; `arXiv:2312.10331v1`, David J. Aldous and F. Thomas Bruss, *Gambling under unknown probabilities as a proxy for real world decisions under uncertainty*).

### 1. Normalization Exponent in the Prediction Tournament Score Difference (Section 8.1, Eq. (22))

- **Source location**: `paper_Nov.tex`, Section 8.1, Eq. (22) (lines 839–847).
- **Note**: For an $n$-question binary prediction tournament with unknown true probabilities $(p_i)_{i=1}^n$ and two contestants' predicted probabilities $(q_i)_{i=1}^n$ and $(\hat{q}_i)_{i=1}^n$, the expected Brier scores satisfy
  $$\mathbb{E} S = \sum_{i=1}^n p_i(1 - p_i) + \sum_{i=1}^n (q_i - p_i)^2, \qquad \mathbb{E}\hat{S} = \sum_{i=1}^n p_i(1 - p_i) + \sum_{i=1}^n (\hat{q}_i - p_i)^2,$$
  and the root-mean-square probability errors are
  $$\sigma := \sqrt{n^{-1} \sum_{i=1}^n (q_i - p_i)^2}, \qquad \hat{\sigma} := \sqrt{n^{-1} \sum_{i=1}^n (\hat{q}_i - p_i)^2}.$$
  Subtracting the two expectations gives $\mathbb{E} S - \mathbb{E}\hat{S} = n(\sigma^2 - \hat{\sigma}^2)$, so
  $$n^{-1}(\mathbb{E} S - \mathbb{E}\hat{S}) = \sigma^2 - \hat{\sigma}^2,$$
  whereas Eq. (22) prints the leading scaling factor as $n^{-1/2}$ instead of $n^{-1}$.
- **Counterexample in Lean**: `Papers.arxiv_2312_10331.exists_tournament_inv_sqrt_counterexample` in `Papers/arxiv-2312.10331/PredictionAndNature.lean` constructs explicit interior probability vectors $p, q, \hat{q} \in (0, 1)^4$ ($n = 4$) for which $4^{-1/2}(\mathbb{E} S - \mathbb{E}\hat{S}) = 2(\sigma^2 - \hat{\sigma}^2) \neq \sigma^2 - \hat{\sigma}^2$.
- **Amended statement in Lean**: `Papers.arxiv_2312_10331.inv_mul_tournamentExpectedScore_sub_eq` in `Papers/arxiv-2312.10331/PredictionAndNature.lean` proves that for every $n \neq 0$ and all $p, q, \hat{q} : \mathrm{Fin}\,n \to \mathbb{R}$,
  $$n^{-1}(\mathbb{E} S - \mathbb{E}\hat{S}) = \sigma^2 - \hat{\sigma}^2.$$

## Source & Attribution

- **Title**: *Gambling under unknown probabilities as a proxy for real world decisions under uncertainty*
- **Author(s)**: David J. Aldous, F. Thomas Bruss
- **Copyright**: Copyright © 2023 David J. Aldous, F. Thomas Bruss (retained under CC BY 4.0). Formalization authored by Google DeepMind under Apache-2.0.
- **Source**: https://arxiv.org/abs/2312.10331 (`arXiv:2312.10331v1`, submitted December 16, 2023; staged draft `paper_Nov.tex` dated December 8, 2020; final version published in *Amer. Math. Monthly* 130 (2023), 303–320)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

The formalization covers all mathematical models and analytical results in Sections 2–8 of `paper_Nov.tex` inside `namespace Papers.arxiv_2312_10331`, built on `Mathlib`, `TauCeti`, and `PaperLib` probability, point-process, and scoring-rule libraries:

1. **A gentleman's bet (Section 2)**: midpoint contract pricing, buying/selling symmetry, zero-sum antisymmetry, and expected gain $\frac{1}{4}\kappa(\mathrm{Var}[q_B] - \mathrm{Var}[q_A])$ for unbiased square-integrable (possibly dependent) perceived probabilities (`GentlemansBet.lean`).
2. **The bookmaker's dilemma (Section 3)**: integral and closed-form mean gain under uniform gambler perceptions, optimal spread intervals for known $p_{\mathrm{true}}$ and $p_{\mathrm{gamb}}$-centered spreads, the symmetry reduction showing symmetric spreads $[p_{\mathrm{book}} - y, p_{\mathrm{book}} + y]$ dominate asymmetric spreads $[p_{\mathrm{book}} - y_1, p_{\mathrm{book}} + y_2]$, the allowance principle under symmetric $L^3$ bookmaker error $p_{\mathrm{book}} = p_{\mathrm{true}} + \xi$ (with an explicit bounded uniform error witness satisfying consistency a.s.), optimal half-width $y^*$, allowance factor $h(u)$ with $h'(0) = -1/2$, and the biased-gamblers extension $h^*(u, r)$ (`BookmakersDilemma.lean`).
3. **Bradley–Terry games under unknown skills (Section 4)**: logistic win probability $L(u) = e^u/(1 + e^u)$, no-bet equilibrium under known skills, willingness-to-bet equivalence under additive perception noise, fixed-skill-difference expected gain, integrated gain rate over $u \in \mathbb{R}$, antisymmetry, positivity when $\sigma_A < \sigma_B$, and the $\sigma^2$ upper bound and small-noise asymptotic (`BradleyTerry.lean`).
4. **Kelly rules (Section 5)**: exact logarithmic growth rate and second-order approximation $2a\delta - a^2/2$, optimality at $a = \max(0, 2\delta)$, piecewise perceived growth, standard normal tail second moment $S(y) = y\phi(y) + \Phi(-y)$, and the closed-form Gaussian expected growth formula (`KellyRules.lean`).
5. **Pistols at dawn (Section 6)**: minimax firing-distance equilibrium $p_A(x^*) + p_B(x^*) = 1$, hyperbolic accuracy model $p(x) = \min(\rho/x, 1)$ with $x^* = \rho_A + \rho_B$ and Bradley–Terry equivalence, first-order $O(\sigma)$ scaling under unknown opponent accuracy, and mis-representation monotonicity (`PistolsAtDawn.lean`).
6. **Choosing the best item & auctions (Section 7)**:
   - Inhomogeneous Poisson utility process with intensity $\lambda(x) = e^{-x}$, Gumbel law of $X_{(1)}$, expected top-two gap $\mathbb{E}[X_{(1)} - X_{(2)}] = 1$, shift invariance, bivariate marked Poisson process $\lambda_2(x, y) = e^{-x}\phi_\sigma(y - x)$, and interval-maximum survival/density formulas (`BestItemChoosing.lean`).
   - Closed-form triple-integral evaluation $\mathbb{E}[X_{(1)} - Y] = \sigma^2 / 2$ for all $\sigma > 0$, together with its $\sigma \to 0^+$ limit $0$ (`BestItemMeanCost.lean`).
   - Sealed-bid first-price auction expected profit $-\sigma^2$, Vickrey second-price auction expected profit $1 - \sigma^2$, and exact constant protocol difference $1$ for all $\sigma > 0$ (with $\sigma \to 0^+$ limits and exact-knowledge $\sigma = 0$ benchmark), proved both via explicit 2D/3D joint density integrals and directly on any bivariate Gumbel–Poisson random measure via the Mecke formula, which also yields $\mathbb{E}[X_{(1)} - X_{i^*}] = \sigma^2 / 2$ directly on the point process (`BestItemAuction.lean`).
7. **Prediction tournaments, calibration vs. unbiasedness & bets against nature (Section 8)**: expected quadratic Brier tournament score, uncertainty–calibration decomposition, RMS probability error $\sigma$, repaired $n^{-1}$ score-difference scaling (`## Formalization Notes`), conditional-expectation calibration vs. unbiasedness, general smooth quadratic action cost scaling, and the wedding-venue binary decision example (`PredictionAndNature.lean`).

## Section-to-Module Mapping

| Paper Section | Module | Summary |
|:--- |:--- |:--- |
| Sections 2–8 (umbrella) | [`Papers/arxiv_2312_10331/`](Papers/arxiv_2312_10331/) | Public re-export of all nine section modules |
| Section 2 | [`Papers/arxiv-2312.10331/GentlemansBet.lean`](Papers/arxiv_2312_10331/GentlemansBet.lean) | Two-person midpoint contract bet and $\frac{1}{4}\kappa(\sigma_B^2 - \sigma_A^2)$ gain |
| Section 3 | [`Papers/arxiv-2312.10331/BookmakersDilemma.lean`](Papers/arxiv_2312_10331/BookmakersDilemma.lean) | Bid–ask spread optimization and allowance principle $h(u), h^*(u, r)$ |
| Section 4 | [`Papers/arxiv-2312.10331/BradleyTerry.lean`](Papers/arxiv_2312_10331/BradleyTerry.lean) | Logistic win probability, willingness to bet, and $\sigma^2$ gain rate |
| Section 5 | [`Papers/arxiv-2312.10331/KellyRules.lean`](Papers/arxiv_2312_10331/KellyRules.lean) | Near-even-odds Kelly growth and Gaussian expected growth formula |
| Section 6 | [`Papers/arxiv-2312.10331/PistolsAtDawn.lean`](Papers/arxiv_2312_10331/PistolsAtDawn.lean) | Duel firing equilibrium, $O(\sigma)$ cusp scaling, and mis-representation |
| Section 7.1 | [`Papers/arxiv-2312.10331/BestItemChoosing.lean`](Papers/arxiv_2312_10331/BestItemChoosing.lean) | Gumbel–Poisson utility process, top-two gap, and interval maxima |
| Section 7.1 | [`Papers/arxiv-2312.10331/BestItemMeanCost.lean`](Papers/arxiv_2312_10331/BestItemMeanCost.lean) | Triple-integral evaluation $\mathbb{E}[X_{(1)} - Y] = \sigma^2 / 2$ |
| Section 7.2 | [`Papers/arxiv-2312.10331/BestItemAuction.lean`](Papers/arxiv_2312_10331/BestItemAuction.lean) | First-price ($-\sigma^2$) vs. Vickrey ($1 - \sigma^2$) auction gains |
| Section 8 | [`Papers/arxiv-2312.10331/PredictionAndNature.lean`](Papers/arxiv_2312_10331/PredictionAndNature.lean) | Prediction tournaments, calibration vs. unbiasedness, and bets against nature |
