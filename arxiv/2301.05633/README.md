# Formalization of *Experimenting with the Dym-Luks Ball and Cell Game (almost) Sixty Years Later*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Under the paper's standing setup (`n ≥ 2` cells for non-degenerate games and large-`r` asymptotic regimes), every formalized mathematical formula, identity, inequality, and limit theorem in `main.tex` (`arXiv:2301.05633v1`) holds as stated when minor index conventions are read consistently:

- **Small-`r` regime of the pure-death rate `a(r)` and variance approximation**: At `n = 2` cells, `a(r) = r / 2^{r - 1} ≤ 1` holds for all `r ≥ 1` (`dymLuksApproxRate_two_le_one`), whereas for `n ≥ 3` cells and `r = 2` balls the asymptotic rate formula `a(2) = 2(n - 1)/n > 1` exceeds `1` (`dymLuksApproxRate_two_gt_one`) and the formal variance approximation gives `dymLuksVarianceApprox 3 2 = -3 / 16 < 0` (`dymLuksVarianceApprox_three_two_eq`, `dymLuksVarianceApprox_three_two_lt_zero`). Because `a(r) → 0` as `r → ∞` (`eventually_dymLuksApproxRate_mem_Ioc`), the pure-death transition interpretation (`0 < a(r) ≤ 1`) and ratio asymptotics (`M_n(r)/M_n^{approx}(r) → 1`, `Var_n(r)/Var_n^{approx}(r) → 1`) apply unconditionally in the large-`r` regime.
- **Minor notation typos in `main.tex`**: Line 103 writes `F_{n, r}'(1)` for `F_{r, n}'(1)` (while lines 107, 111, 185 consistently use `F_{r, n}`), and line 221 writes `M_r(n)` for `M_n(r)` (while lines 91, 94, 103, 183–208, 312–331 consistently use `M_n(r)`). The formalization follows the paper's standard `(n, r)` ordering.

## Source & Attribution

- **Title**: *Experimenting with the Dym-Luks Ball and Cell Game (almost) Sixty Years Later*
- **Author(s)**: Shalosh B. Ekhad, Doron Zeilberger
- **Copyright**: Copyright © 2023 Shalosh B. Ekhad, Doron Zeilberger (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.05633 (`arXiv:2301.05633v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization (`Papers.arxiv_2301_05633`) translates the mathematical definitions, exact formulas, Markov-chain constructions, generating-function identities, pure-death sojourn decompositions, limiting scaled moments, error bounds, and large-$r$ asymptotics from `main.tex` (`arXiv:2301.05633v1`) into Lean 4.

- **Scope notes**:
  - Where the paper displays explicit closed-form rational formulas (`F_{r, r}(x)`, `F_{r, n}(x)` for `1 ≤ r ≤ 5`, `M_n(r)` for `1 ≤ r ≤ 5`) and directs readers to external Maple output files for finite tables (`r ≤ 40`, `r ≤ 20`, or moments up to order `10`), the Lean formalization establishes all general recurrences for arbitrary `r` and proves all displayed explicit cases (`1 ≤ r ≤ 5` and limiting moments up to order `6`).
  - The informal narrative estimates and simulation checks (`|E_3(r)| ≤ 0.25` in general, existence of `lim_{r → ∞} E_n(r)` for fixed `n ≥ 2`, and the ratio convergence `M_n(r)/M_n^{approx}(r) → 1` and `Var_n(r)/Var_n^{approx}(r) → 1`) are proved as rigorous theorems (`abs_dymLuksError_three_le`, `exists_tendsto_dymLuksError`, `tendsto_dymLuksMean_div_approx`, `tendsto_dymLuksVariance_div_approx`). Decimal floating-point approximations for `lim_{r → ∞} E_n(r)` (`n = 3, 4, 5`), empirical simulation inequalities for `r ≤ 5n`, and Maple package procedures (`DymLuks.txt`) are computational/simulation commentary rather than symbolic theorems and are outside the formal theorem scope; see also `## Formalization Notes` for minor small-index notes.

## Module Overview

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2301_05633/` | Public umbrella importing all paper modules |
| `Papers/arxiv-2301.05633/Transition.lean` | Combinatorial capture counts, inclusion-exclusion `P_{r, r-t}(n)`, Markov chain `dymLuksChainLaw`, `n = 2` reduction, small-`r` cases |
| `Papers/arxiv-2301.05633/GeneratingFunction.lean` | Round distribution `durationRoundProb`, hitting-time law, formal and rational PGFs `F_{r, n}(x)`, explicit formulas for `1 ≤ r ≤ 5` |
| `Papers/arxiv-2301.05633/Moments.lean` | Super-unit radius of convergence, duration measure, Euler operator `(x d/dx)^m`, mean `M_n(r)`, central/scaled moments, `M_n(1..5)`, `lim_{n → ∞} M_n(r) = 1` |
| `Papers/arxiv-2301.05633/PureDeathProcess.lean` | General pure-death Markov process (`a(r)`), strong Markov renewal, geometric sojourn decomposition, mean, variance, geometric case `a(r) = α^r` and CV |
| `Papers/arxiv-2301.05633/GeometricLimitingMoments.lean` | Cumulant decomposition and limiting skewness, kurtosis, scaled fifth moment, and scaled sixth moment for `a(r) = α^r` |
| `Papers/arxiv-2301.05633/TransitionAsymptotics.lean` | Capture rate `a(r) = r((n-1)/n)^{r-1}`, second factorial moment, Bonferroni bounds, `O(β^r)` transition asymptotics, summability lemmas |
| `Papers/arxiv-2301.05633/ErrorBounds.lean` | Expectation and variance approximations, error `E_n(r)`, exact `E_2(r) = 0`, three-cell closed forms, monotonicity and `|E_3(r)| ≤ 1 / 4` |
| `Papers/arxiv-2301.05633/Asymptotics.lean` | Second raw moment recurrence, convergence of `E_n(r)`, `M_n(r) = M_n^{approx}(r) + O(1)`, and Stolz–Cesàro ratio limits for mean and variance |
