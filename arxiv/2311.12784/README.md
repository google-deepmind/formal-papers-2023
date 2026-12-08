# Formalization of *Optimality in Mean Estimation: Beyond Worst-Case, Beyond Sub-Gaussian, and Beyond $1+\alpha$ Moments*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All references below are to the compiled source `arXiv-main.tex`
(`arXiv:2311.12784`, publication date `2023-11-21` per `SOURCE_LICENSE.txt`,
with no separate `arxiv_metadata.json` version tag). Each item records a discrepancy under the literal
assumptions stated in the paper, together with a formal counterexample in
[`ErrataCounterexamples.lean`](Papers/arxiv_2311_12784/ErrataCounterexamples.lean) and the sharp version proved in the
main development.

### 1. Atomlessness requirement in `\label{def:trimmed}`, and `\label{lem:MoMopt}`

- **Compiled location**: `arXiv-main.tex:257-264`, `270-284`,
  `581-587`, `622-630`.
- **Note**: While `\label{def:trimmed}` mentions "(continuous)" parenthetically, and `\label{lem:MoMopt}` are stated for "any distribution $p$ with a
  finite mean" (or "any distribution $p$"). On distributions with atoms, a symmetric interval
  $[\mu_p - r, \mu_p + r]$ need not capture exact probability mass $1 - t$, and a point-mass
  distribution admits no distinct probability measure $q \neq p$ satisfying $\frac{\mathrm{d}q}{\mathrm{d}p} \le 2$
  (or even $q \ll p$). Note also that `\label{def:trimmed}` writes $t \in [0, 1]$, whereas at $t = 0$
  unbounded continuous distributions admit no finite radius catching mass $1$ (`trimmingRadius`
  evaluates to `sInf ∅ = 0`) and at $t = 1$ conditioning on $\{\mu_p\}$ gives the zero measure;
  accordingly all downstream trimming theorems restrict to `t ∈ Ioo 0 1`.
- **Counterexamples**:
  - `dirac_no_distinct_dominated_probMeasure`: for `Measure.dirac 0 ∈ finiteMeanDistSet`,
    `errorFn n δ (Measure.dirac 0) = 0` and any probability measure `q` satisfying
    `q ≤ ENNReal.ofReal 2 • Measure.dirac 0` (or `q ≪ Measure.dirac 0`) equals `Measure.dirac 0`.
  - `symmetric_twoPoint_no_exact_trimming_mass`: for the non-degenerate two-point mixture
    `symmetricTwoPointDist` (unit variance, mean `0`), no radius `r ≥ 0` captures exact mass
    `1 - t` for any `t ∈ (0, 1)`.
- **Resolution**: Formalize `\label{def:trimmed}`, and `\label{thm:MoMopt}` under `IsAtomlessFiniteMeanDist p`
  (`IsProbabilityMeasure p ∧ NullSingletonClass p ∧ Integrable id p`).

### 2. Case 2 shift factor `1 / 8` vs. lower-bound constant `1 / 32`

- **Compiled location**: `arXiv-main.tex:404`, `495-505`,
  `277`, `627`.
- **Note**: Case 2 of `\label{def:q}` chooses $a > 0$ so that the unnormalized first-moment
  shift of $q^+$ equals $\frac{1}{8}\sigma_{p^*_n}\sqrt{\frac{\log(1/\delta)}{n}}$. After
  downscaling by $b \in [\frac{1}{2}, 1]$, the proof of `\label{lem:mean-shift-bound-case-small}`
  yields $|\mu_q - \mu_p| \ge \frac{1}{16}\sigma_{p^*_n}\sqrt{\frac{\log(1/\delta)}{n}}$, while in
  Case 2 one only has $\varepsilon_{n,\delta}(p) \le 2\sigma_{p^*_n}\sqrt{4.5\frac{\log(1/\delta)}{n}}$.
  The extra factor $\sqrt{4.5}$ reduces the guaranteed ratio from $\frac{1}{32}$ to
  $\frac{1}{32\sqrt{4.5}} \approx \frac{1}{67.88} < \frac{1}{32}$.
- **Counterexamples**:
  - `exists_caseTwo_mean_shift_lt_one_div_32`: exhibits an atomless finite-mean two-piece uniform
    mixture `p` at `n = 2000`, `δ = Real.exp (-2)` in Case 2 (`¬ isLargeMeanShiftCase p n δ`) with
    `|distMean (caseTwoPartner p n δ (1 / 8)) - distMean p| < (1 / 32) * errorFn n δ p`.
  - `not_exists_small_const_caseTwo_one_div_32`: proves that no threshold `c > 0` on `δ ≤ c` and
    `log (1 / δ) / n ≤ c` makes the `1 / 32` bound hold under target factor `1 / 8`.
- **Resolution**: Parameterize Case 2 by `target ∈ (0, 0.45]`. We prove both the literal `1 / 8`
  construction (`main_indistinguishability_one_eighth`, achieving `1 / (32 * √4.5) ≥ 1 / 68`, and
  `lem_momOpt_one_eighth`) and the adjusted `1 / 3` construction (`main_indistinguishability`,
  `exists_indistinguishable_partner`, `lem_momOpt`), which lies within the `(0, 0.45]` range of
  `\label{lem:a_asym}` and attains the exact `1 / 32` constant in `\label{thm:main}` and
  `\label{lem:MoMopt}` (as well as `log (1 - InformationTheory.sqHellingerDist p q) ≥ (1 / (2 * n)) * log (4 * δ)`
  via `target / 2 = 1 / 6`).

### 3. Omitted trimmed-mean offset in `\label{lem:q-one-interval-vs-true-interval}`, first bullet

- **Compiled location**: `arXiv-main.tex:1144` (statement), `1154-1155` (proof).
- **Note**: Assuming $\mu_p = 0$, trimming radius $r_p = 1$, $\frac{\mathrm{d}q}{\mathrm{d}p} \le 2$,
  $|\mu_q| \le \frac{1}{4}$, and $[\mu_q - r_q, \mu_q + r_q] \subseteq [-1, 1]$, the first bullet
  states the upper bound $|\mu_p - \mu_q| + \sqrt{\frac{3}{5}}\sigma_{p^*_n}\sqrt{\frac{4.5\log(1/\delta)}{n}}$,
  because line 1155 bounds $\int_{[-1,1]} (x - \mu_p)^2\,\mathrm{d}p$ by $\sigma_{p^*_n}^2$
  instead of $\sigma_{p^*_n}^2 + (\mu_{p^*_n} - \mu_p)^2$.
- **Counterexamples**:
  - `exists_q_one_interval_bullet_one_counterexample`: exhibits atomless distributions `p, q` with
    `q = p`, `distMean p = 0`, `trimmingRadius p (stdTrimLevel n δ) = 1`, and
    `[μ_q - r_q, μ_q + r_q] ⊆ [-1, 1]` where the integral difference strictly exceeds
    `|μ_p - μ_q| + √(3 / 5) * σ_{p^*_n} * √(4.5 * log (1 / δ) / n)`.
  - `not_exists_small_const_q_one_interval_bullet_one`: shows no upper threshold `c > 0` on
    `δ ≤ c` and `log (1 / δ) / n ≤ c` restores the omitted-offset inequality.
- **Resolution**: `q_one_interval_vs_true_interval_subset` proves the bound with
  `(σ_{p^*_n} + |μ_p - μ_{p^*_n}|)` in place of `σ_{p^*_n}`. Since `√(4.5 * log (1 / δ) / n) ≤ 1`,
  `(σ_{p^*_n} + |μ_p - μ_{p^*_n}|) * √(2 * realTrimLevel (n / 3) δ) ≤ errorFn n δ p`, leaving
  `q_mean_shift_bound` (`≤ 50 * errorFn n δ p`) intact.

### 4. Second inequality in `\label{lem:q-one-interval-vs-true-interval}`, second bullet

- **Compiled location**: `arXiv-main.tex:1145` (statement), `1171-1174` (proof).
- **Note**: Under the hypotheses of `\label{lem:q-one-interval-vs-true-interval}` when
  $[\mu_q - r_q, \mu_q + r_q] \not\subseteq [-1, 1]$, the second bullet states
  $\frac{2.8125\log(1/\delta)}{n} \le 2\varepsilon_{n,\delta}(p)$ (whose proof at line 1171 also
  contains an uninstantiated symbol $c$). Because $\mathbb{E}_{p^*_n}[X^2]$ is only lower-bounded
  by $\Omega(\frac{\log(1/\delta)}{n})$, $\sigma_{p^*_n}$ scales as
  $\Omega(\sqrt{\frac{\log(1/\delta)}{n}})$, making $\varepsilon_{n,\delta}(p)$ as small as
  $\Omega(\frac{\log(1/\delta)}{n})$ with a constant strictly smaller than $2.8125 / 2$.
- **Counterexamples**:
  - `exists_q_one_interval_bullet_two_second_ineq_counterexample`: constructs an explicit
    four-interval uniform mixture pair `(p, q)` at `n = 2000`, `δ = Real.exp (-2)` satisfying all
    hypotheses with `[μ_q - r_q, μ_q + r_q] ⊈ [-1, 1]` and
    `2 * errorFn n δ p < 2.8125 * log (1 / δ) / n`.
  - `not_exists_small_const_q_one_interval_bullet_two_second_ineq`: proves this failure persists
    for arbitrarily small thresholds `c > 0` on `δ ≤ c` and `log (1 / δ) / n ≤ c`.
- **Resolution**: `q_one_interval_vs_true_interval_not_subset` proves the corrected bound
  `2.8125 * log (1 / δ) / n ≤ 6 * errorFn n δ p` (via `log (1 / δ) / n ≤ 2 * errorFn n δ p`),
  preserving `q_mean_shift_bound` (`|μ_q - μ_{q^*_{n/3}}| ≤ 50 * errorFn n δ p`).

## Source & Attribution

- **Title**: *Optimality in Mean Estimation: Beyond Worst-Case, Beyond Sub-Gaussian, and Beyond $1+\alpha$ Moments*
- **Author(s)**: Trung Dang, Jasper C. H. Lee, Maoyuan Song, Paul Valiant
- **Copyright**: Copyright © 2023 Trung Dang, Jasper C. H. Lee, Maoyuan Song, Paul Valiant (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.12784 (`arXiv:2311.12784v1`, submitted 2023-11-21); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a formalization in Lean 4 of the definitions, lemmas, propositions,
theorems, corollaries, and Median-of-Means analysis in `arXiv-main.tex`
(`arXiv:2311.12784`, publication date `2023-11-21` per `SOURCE_LICENSE.txt`;
no separate `arxiv_metadata.json` version tag is supplied in source), built on `Mathlib`, `TauCeti`,
and `PaperLib` carriers and proved entirely under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external `megatheorem` axioms.

Every declaration lives inside `namespace Papers.arxiv_2311_12784`. Real distributions are
modeled as Borel measures `Measure ℝ` with `IsProbabilityMeasure`, `Integrable id p`, and
(where exact symmetric trimming mass $1 - t$ is required) `NullSingletonClass p` (`IsAtomlessFiniteMeanDist`);
randomized estimators and distinguishers are modeled as Markov kernels `Kernel (Fin n → ℝ) ℝ`
and `Kernel (Fin n → ℝ) Bool` over product measures `Measure.pi`. Downstream trimming theorems
restrict the trimming level to $t \in (0, 1)$ (`t ∈ Ioo 0 1`) rather than $[0, 1]$ to avoid
degenerate boundary behavior at $t = 0$ (where unbounded distributions admit no finite radius and
`trimmingRadius p 0 = sInf ∅ = 0`) and $t = 1$ (conditioning on $\{\mu_p\}$ gives zero measure);
likewise, neighborhood and optimality theorems explicitly require $0 < n$ and $0 < \delta$ where
$\log(1/\delta)/n$ and $\log(4\delta)$ appear.

Four mathematical statement discrepancies identified in `arXiv:2311.12784` (atomlessness for
exact trimming and dominated partners, the Case 2 target factor `1 / 8` vs. `1 / 32`, the
omitted trimmed-mean offset in the interior interval comparison, and the constant in the exterior
interval comparison) are documented in `## Formalization Notes` and backed by compiling
counterexamples in [ErrataCounterexamples.lean](Papers/arxiv_2311_12784/ErrataCounterexamples.lean). In addition, for the
Median-of-Means upper bound, both the literal
exact-divisibility case (`4.5 * log (1 / δ)` integer groups of equal size `b`, constant `3`,
`momEstimatorWith_error_exact`) and the general unrounded case for arbitrary `n` and `δ`
(`momEstimator` with `momGroups δ = max 1 ⌈4.5 * log (1 / δ)⌉₊`, constant `4`,
`momEstimator_error_general`) are formalized.

## Module Map

Package modules: [`Papers/arxiv_2311_12784/`](Papers/arxiv_2311_12784/) (`Papers.arxiv_2311_12784`).

| Module | Contents & Source Correspondence |
|:--- |:--- |
| [`Trimmed.lean`](Papers/arxiv_2311_12784/Trimmed.lean) | `IsFiniteMeanDist`, `IsAtomlessFiniteMeanDist`, `trimmingRadius`, `trimmedDist`, `stdTrimmed`, `errorFn`, `realErrorFn`, affine invariance. |
| [`HellingerTesting.lean`](Papers/arxiv_2311_12784/HellingerTesting.lean) | Bridges and density formulas for `InformationTheory.sqHellingerDist` (`PaperLib`), extended scaling monotonicity `sqHellingerDist_smul_le`, Hellinger tensorization, and product-measure indistinguishability. |
| [`PairConstruction.lean`](Papers/arxiv_2311_12784/PairConstruction.lean) | `caseOnePartner`, `skewedMeasure`, tilt parameter existence `exists_skewParam`, `caseTwoPartner`, `indistinguishablePartner`, and density bound `≤ 2`. |
| [`NeighborhoodOptimality.lean`](Papers/arxiv_2311_12784/NeighborhoodOptimality.lean) | `NeighborhoodParetoBound`, `IsNeighborhoodOptimal`, indistinguishability reduction, monotonicity, `IsInstanceOptimal`, `IsAdmissible`, and local minimax comparison. |
| [`MedianOfMeansUpperBound.lean`](Papers/arxiv_2311_12784/MedianOfMeansUpperBound.lean) | `momEstimatorWith`, `momEstimator`, single-group bound, Chernoff majority bound, exact-divisibility and general MoM error bounds. |
| [`MainTheorem.lean`](Papers/arxiv_2311_12784/MainTheorem.lean) | Case 1/2 Hellinger bounds (`\label{lem:hellinger-distance-case-1}`, `sqrt_mul_add_sqrt_ge_exp`), mean-shift lower bounds, variance preservation, `main_indistinguishability` / `exists_indistinguishable_partner`, and estimator impossibility corollaries. |
| [`NeighborhoodContainment.lean`](Papers/arxiv_2311_12784/NeighborhoodContainment.lean) | Case 1/2 mean-shift upper bounds, interval comparisons, exterior tail bounds, `q_mean_shift_bound`, `sigma_q_star_bound`, and `ε_{n/3,δ}(q) ≤ 100 ε_{n,δ}(p)`. |
| [`MoMOptimality.lean`](Papers/arxiv_2311_12784/MoMOptimality.lean) | `momNeighborhood`, hardcoded constant impossibility, partner containment `lem_momOpt`, and `(4 * 3232, 3)`-neighborhood optimality `momEstimator_isNeighborhoodOptimal`. |
| [`ErrataCounterexamples.lean`](Papers/arxiv_2311_12784/ErrataCounterexamples.lean) | Concrete `Measure ℝ` counterexample witnesses and asymptotic negations for the four source discrepancies documented in `## Formalization Notes`. |
