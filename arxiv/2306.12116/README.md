# Mean square exponential stability of numerical methods for stochastic differential delay equations (`arXiv:2306.12116v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Guangqiang Lan and Qi Liu, *"Mean square exponential stability of numerical methods for stochastic differential delay equations"*, [`arXiv:2306.12116v1`](https://arxiv.org/abs/2306.12116).

## Overview

This package formalizes all definitions, assumptions, numerical schemes, theorems, remarks, and 2D stochastic examples from `main.tex` inside `namespace Papers.arxiv_2306_12116`, backed by general continuous-time multidimensional delay SDE foundations in `PaperLib/Probability/StochasticCalculus/` (clamped delay paths, predictable delay sampling, running-supremum `L²` estimates, Picard existence, pathwise uniqueness, radial truncation, and Khasminskii non-explosion).

All proofs are verified by Lean 4 (`v4.36.0`) under the standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and no megatheorem axioms. As detailed in [Formalization Notes](#formalization-notes), several compiled statements in `arXiv:2306.12116v1` omit auxiliary hypotheses (vanishing at the origin in Lemma 4.2, matrix stability and smallness of stepsize in Theorem 4.4, diagonal positivity for large stepsizes in the proof of Theorem 4.4, diagonal one-sided Lipschitz continuity when `τ((k + 1)Δ) < Δ`, and a row-2 inequality violation for `p = (500, 1)` in Examples 1–2); concrete counterexamples on canonical Euclidean and Wiener spaces are proved in `Counterexamples.lean` and `Examples.lean`, together with sharp repaired theorems covering all downstream results.

## Module Inventory

### Paper Modules (`Papers/arxiv_2306_12116/`)

- `Papers/arxiv_2306_12116/` — root export module for `Papers.arxiv_2306_12116`.
- `Papers/arxiv_2306_12116/Defs.lean` — bounded delays (`BoundedDelay`, `StrictlyPosBoundedDelay`), `BoundedInitialHistory`, Assumption 2.1 (`Assumption21`), Assumption 2.2 (`AssumptionDanbian`), `DiagonalOneSidedLipschitz`, componentwise Khasminskii matrices / Assumption 2.3 (`ComponentwiseKhasminskiiMatrix`, `Assumption22`), matrix stability criteria (`ConditionChangshu`, `ConditionChangshu3`), `LinearGrowthDrift`, `KhasminskiiLinearGrowth`, `KhasminskiiStabilityCond`, discrete `θ`-EM and MTEM schemes (`IsThetaEulerScheme`, `modifiedTruncatedFun`, `IsMTEMTruncationRate`, `mtemScheme`), and stability predicates (`IsContinuousMSES`, `IsDiscreteMSES`, `erealLogAbsDiv`, `IsDiscreteASES`).
- `Papers/arxiv_2306_12116/ExactSolution.lean` — growth inequality `(2.8)` (`khasminskiiLinearGrowthConst`, `componentwiseKhasminskiiMatrix_khasminskiiLinearGrowth`), diagonal negativity (`ComponentwiseKhasminskiiMatrix.diag_neg`), exponential perturbation `(2.10)` (`exists_beta_of_conditionChangshu`), and Theorem 2.4 (`theorem1_exists_unique`, `theorem1_mses`, `theorem1`).
- `Papers/arxiv_2306_12116/MTEMStability.lean` — discrete MSES-to-ASES (`isDiscreteASES_of_isDiscreteMSES`), existence of MTEM truncation rates (`Assumption21.exists_monotone_lipschitz_bound`, `exists_isMTEMTruncationRate`), Lemma 4.1 (`lemma1`), Lemma 4.2 (`lemma2_of_zero`, `assumption21_assumption22_eval_zero`, `lemma2_of_assumption22`), and Theorem 4.4 (`theorem2`, `theorem2_of_assumption21`).
- `Papers/arxiv_2306_12116/ThetaEulerScheme.lean` — implicit step bijectivity via Browder–Minty (`thetaEuler_step_bijective`, `thetaEuler_diag_step_bijective`), unique solvability of `θ`-EM (`existsUnique_isThetaEulerScheme_of_delayLowerBound`, `existsUnique_isThetaEulerScheme_of_diagonalOneSided`), auxiliary process `thetaEulerAux`, Remark 3.2 (`conditionChangshu3_implies_conditionChangshu`, `remark_r1`), and `exists_changshu3_margin`.
- `Papers/arxiv_2306_12116/ThetaEulerCore.lean` — discrete `L²` integrability, martingale second-moment step identities, and exponential induction for `θ`-EM (`thetaEuler_recovery_constants`, `thetaEuler_mses_of_step_bound`).
- `Papers/arxiv_2306_12116/ThetaEulerStability.lean` — Theorem 3.1 for `θ ∈ (1/2, 1]` (`theorem21_of_scheme`, `theorem21`, `theorem21_of_diagonalOneSided`) and Theorem 3.3 for `θ ∈ [0, 1/2]` (`theorem_num1_of_scheme`, `theorem_num1`, `theorem_num1_of_diagonalOneSided`).
- `Papers/arxiv_2306_12116/Examples.lean` — Section 1 comparison remark (`not_khasminskiiStabilityCond_of_col_sums`, `not_khasminskiiStabilityCond_of_quad_ge`), Section 5 Examples 1 and 2 on `MultiWienerSpace (Fin 2)` with nonzero initial history, and joint non-vacuity witnesses (`theorem21_joint_nonvacuity`, `theorem_num1_joint_nonvacuity`).
- `Papers/arxiv_2306_12116/Counterexamples.lean` — concrete counterexamples (`lemma2_requires_eval_zero`, `theorem2_requires_conditionChangshu`, `mtem_diag_pos_large_delta_false`, `assumptionDanbian_insufficient_without_diagonal`, `examples_delay_not_strictlyPos`).

### Supporting `PaperLib/` Modules

- `PaperLib/Probability/StochasticCalculus/DelayPath.lean` — `clampDelayTime`, `extendedDelayPath`, `delayPredictableSample`, and local Brownian / pathwise integrability of continuous delay compositions.
- `PaperLib/Probability/StochasticCalculus/DelaySupremumL2.lean` — `runningSupDelay`, iterated integral Grönwall estimate, and `L²` Doob maximal estimates for delay Itô integrals.
- `PaperLib/Probability/StochasticCalculus/DelaySDE/Basic.lean` — `IsMultiLipschitzDelaySDECoeff`, `IsMultiLipschitzBoundDelaySDECoeff`, `IsMultiBrownianDelaySDESolution`.
- `PaperLib/Probability/StochasticCalculus/DelaySDE/PicardExistence.lean` — global strong existence for bounded globally Lipschitz delay SDEs.
- `PaperLib/Probability/StochasticCalculus/DelaySDE/PathwiseUniqueness.lean` — stopped local uniqueness and global pathwise uniqueness for Lipschitz delay SDEs.
- `PaperLib/Probability/StochasticCalculus/DelaySDE/LocalLipschitz.lean` — `radialBallProj`, `IsLocallyLipschitzDelaySDECoeff`, `gatedBallExitTime`, and pathwise uniqueness for locally Lipschitz delay SDEs.
- `PaperLib/Probability/StochasticCalculus/DelaySDE/KhasminskiiBound.lean` — `HasKhasminskiiDelayGrowth` and stopped `L²` Grönwall bounds.
- `PaperLib/Probability/StochasticCalculus/DelaySDE/Khasminskii.lean` — global strong existence and finite-horizon `L²` bounds under Khasminskii linear growth.

## Correspondence with `main.tex`

| Paper Item | Location (`main.tex`) | Lean Declaration(s) (`Papers.arxiv_2306_12116.*`) |
| --- | --- | --- |
| SDDE `(1.1)`, `(2.1)`, `(2.2)` | `main.tex:51-54, 90-102` | `BoundedDelay`, `StrictlyPosBoundedDelay`, `BoundedInitialHistory`, `ProbabilityTheory.IsMultiBrownianDelaySDESolution` |
| Khasminskii condition `(1.2)` & comparison remark | `main.tex:57-60, 73-76` | `KhasminskiiStabilityCond`, `not_khasminskiiStabilityCond_of_col_sums`, `not_khasminskiiStabilityCond_of_quad_ge` |
| Assumption 2.1 (`(2.3)`) | `main.tex:105-111` | `Assumption21` |
| `θ`-EM scheme `(2.4)` & Assumption 2.2 (`(2.5)`) | `main.tex:115-136` | `IsThetaEulerScheme`, `AssumptionDanbian`, `DiagonalOneSidedLipschitz`, `existsUnique_isThetaEulerScheme_of_delayLowerBound`, `existsUnique_isThetaEulerScheme_of_diagonalOneSided` |
| MTEM rate `h(Δ)`, `f_Δ`, `g_Δ`, scheme `(2.6)` | `main.tex:140-166` | `IsMTEMTruncationRate`, `exists_isMTEMTruncationRate`, `modifiedTruncatedFun`, `mtemScheme` |
| Assumption 2.3 (`(2.7)`) & `(2.8)` | `main.tex:169-183` | `ComponentwiseKhasminskiiMatrix`, `Assumption22`, `KhasminskiiLinearGrowth`, `componentwiseKhasminskiiMatrix_khasminskiiLinearGrowth` |
| Theorem 2.4 (`(2.9)`), diag negativity, `(2.10)` | `main.tex:189-207` | `ConditionChangshu`, `ComponentwiseKhasminskiiMatrix.diag_neg`, `exists_beta_of_conditionChangshu`, `theorem1_exists_unique`, `theorem1_mses`, `theorem1` |
| Theorem 3.1 (`(3.1)`) | `main.tex:213-218, 230-360` | `ConditionChangshu3`, `theorem21_of_scheme`, `theorem21`, `theorem21_of_diagonalOneSided` |
| Remark 3.2 (`(3.2)`) | `main.tex:220-226` | `conditionChangshu3_implies_conditionChangshu`, `remark_r1` |
| Theorem 3.3 (`(3.10)`) | `main.tex:364-424` | `LinearGrowthDrift`, `theorem_num1_of_scheme`, `theorem_num1`, `theorem_num1_of_diagonalOneSided` |
| Lemma 4.1 (`(4.1)`) | `main.tex:432-453` | `lemma1` |
| Lemma 4.2 (`(4.2)`) | `main.tex:455-467` | `lemma2_of_zero`, `assumption21_assumption22_eval_zero`, `lemma2_of_assumption22` |
| Theorem 4.4 | `main.tex:475-578` | `theorem2`, `theorem2_of_assumption21` |
| Example 1 (`(5.1)`) | `main.tex:585-673` | `ex1_boundedDelay`, `ex1_assumption21`, `ex1_assumptionDanbian`, `ex1_diagonalOneSided`, `ex1_componentwise`, `ex1_conditionChangshu3`, `ex1_not_khasminskiiStabilityCond`, `ex1_theorem1`, `ex1_theorem2`, `ex1_theorem21` |
| Example 2 (`(5.4)`) | `main.tex:677-715` | `ex2_boundedDelay`, `ex2_linearGrowthDrift`, `ex2_assumption21`, `ex2_assumptionDanbian`, `ex2_diagonalOneSided`, `ex2_componentwise`, `ex2_not_khasminskiiStabilityCond`, `ex2_theorem1`, `ex2_theorem2`, `ex2_theorem_num1` |

## Formalization Notes

1. **Origin vanishing in Lemma 4.2 (`main.tex:455-466`, `arXiv:2306.12116v1`):** The compiled statement of Lemma 4.2 assumes only Assumption 2.1, while its proof uses `f(0, 0) = 0` and `g(0, 0) = 0`. Without vanishing at the origin, Assumption 2.1 does not imply linear growth of the modified truncated function (proved for constant drift `f_ce1` in `Papers.arxiv_2306_12116.lemma2_requires_eval_zero`). Under both Assumption 2.1 and Assumption 2.3, `assumption21_assumption22_eval_zero` proves `f 0 0 = 0` and `g 0 0 l = 0`, establishing Lemma 4.2 in `lemma2_of_assumption22` (and in `lemma2_of_zero` under explicit origin vanishing).
2. **Omitted stability and stepsize/rate hypotheses in Theorem 4.4 (`main.tex:475-477`, `arXiv:2306.12116v1`):** The compiled statement of Theorem 4.4 lists only Assumption 2.1 and Assumption 2.3, omitting the matrix stability criterion `(2.9)` (`ConditionChangshu`), a valid truncation rate `h(Δ)` (`IsMTEMTruncationRate`), and smallness of the stepsize `Δ > 0`. Without `ConditionChangshu`, Assumption 2.1 and Assumption 2.3 together with a valid truncation rate allow exponential divergence of the MTEM scheme (proved on `MultiWienerSpace (Fin 1)` in `Papers.arxiv_2306_12116.theorem2_requires_conditionChangshu`). Adding `ConditionChangshu`, `IsMTEMTruncationRate`, and sufficiently small `Δ` restores mean-square and almost-sure exponential stability in `theorem2` and `theorem2_of_assumption21`.
3. **Diagonal positivity for large stepsizes (`main.tex:535`, `arXiv:2306.12116v1`):** The proof of Theorem 4.4 asserts `1 - exp(-α Δ) + (a_{ii} + 2 L_{h(Δ)}^2 Δ) Δ > 0` for any `Δ > 0` whenever `α > max_i |a_{ii}| ∨ β`, without invoking any lower bound coupling `L_{h(Δ)}` to `|a_{ii}|`. For unconstrained `L_h > 0`, `α > max(|a_{ii}|, β)` (`β > 0`), and `Δ > 0`, this inequality fails for large `Δ` when `a_{ii} < 0` and `L_h` is small (proved for `a_{ii} = -1`, `α = 2`, `β = 1`, `L_h = 1 / 10 > 0`, `Δ = 2` in `Papers.arxiv_2306_12116.mtem_diag_pos_large_delta_false`). Requiring `Δ ≤ 2 / α^2` with `α > max_i |a_{ii}| + β` yields the inequality directly for any `L_h ≥ 0` in `theorem2`.
4. **Diagonal implicit solvability in `θ`-EM when `τ((k + 1)Δ) < Δ` (`main.tex:135, 213-218, 364-368`, Assumption 2.2, Theorem 3.1, Theorem 3.3, `arXiv:2306.12116v1`):** Section 2 states that Assumption 2.2 (`L θ Δ < 1`) makes the `θ`-EM scheme well defined, and Theorem 3.1 and Theorem 3.3 rely on this while Theorem 3.1 also omits explicit smallness of `Δ > 0` in its statement. When `τ((k + 1)Δ) < Δ`, the delayed index at step `k + 1` equals `k + 1`, so implicit solvability requires bijectivity of `x ↦ x - θ Δ f(x, x)`. Assumption 2.2 with `L θ Δ < 1` does not guarantee injectivity or bijectivity of this diagonal map (proved in `Papers.arxiv_2306_12116.assumptionDanbian_insufficient_without_diagonal`). The formalization establishes unique solvability and stability under either a uniform delay lower bound `0 < τ₀ ≤ τf t` (`existsUnique_isThetaEulerScheme_of_delayLowerBound`, `theorem21`, `theorem_num1`) or `DiagonalOneSidedLipschitz f` (`existsUnique_isThetaEulerScheme_of_diagonalOneSided`, `theorem21_of_diagonalOneSided`, `theorem_num1_of_diagonalOneSided`).
5. **Matrix stability weights in Examples 1 and 2 (`main.tex:634-639, 708`, `arXiv:2306.12116v1`):** Examples 1 and 2 take `p₁ = 500`, `p₂ = 1` with `ε = 499 / 1000`, `a₂₁ = 1 / 5^6`, `a₂₂ = -399 / 5000`, and `b₂₁ = b₂₂ = 1 / 10^4`, which makes row `i = 2` strictly positive (`0.0422798 > 0` in `(3.1)` and `0.0023 > 0` in `(2.9)`), proved in `Papers.arxiv_2306_12116.ex1_paper_p_not_conditionChangshu3` and `Papers.arxiv_2306_12116.ex1_paper_p_not_conditionChangshu`. Using `ex1_p = ![100, 1]` satisfies both matrix conditions (`ex1_conditionChangshu3`, `ex1_conditionChangshu`) for Examples 1 and 2.
6. **Zero-hitting delays in Examples 1 and 2 (`main.tex:54, 593, 685`, `arXiv:2306.12116v1`):** Section 1 specifies `0 < τ(t) ≤ τ`, whereas Example 1's `0.1(1 - |sin t|)` vanishes at `t = π / 2` and Example 2's `0.1 |sin t|` vanishes at `t = 0` (`Papers.arxiv_2306_12116.examples_delay_not_strictlyPos`). All theorems in the formalization use the nonnegative bound `BoundedDelay τ τf` (`0 ≤ τf t ≤ τ`), and Examples 1 and 2 invoke the `DiagonalOneSidedLipschitz` variants of Theorem 3.1 and Theorem 3.3.

## Source & Attribution

- **Title**: *Mean square exponential stability of numerical methods for stochastic differential delay equations*
- **Author(s)**: Guangqiang Lan, Qi Liu
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2306.12116 (`arXiv:2306.12116v1`); arXiv math.NA (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
