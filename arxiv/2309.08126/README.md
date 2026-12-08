# Analysis of a stochastic SIR model with media effects (`arXiv:2309.08126v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Section 2 (all theoretical results) of Jiaxun Li and Yanni Xiao,
*Analysis of a stochastic SIR model with media effects* (`arXiv:2309.08126v1`), proved
unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Analysis of a stochastic SIR model with media effects*
- **Author(s)**: Jiaxun Li, Yanni Xiao
- **Copyright**: Copyright © 2023 Jiaxun Li, Yanni Xiao (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.08126 (`arXiv:2309.08126v1`); arXiv q-bio.PE (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, auxiliary functions, lemmas, theorems, corollaries, and analytical remarks in
Section 2 of `LiXiao0131.tex` (`arXiv:2309.08126v1`) are formalized
and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no
extra axioms. Section 3 consists of stochastic Runge–Kutta numerical simulations and plots (which
contain no analytical theorems), and Section 4 summarizes the conclusions of Section 2.

## Module Map

- [`Papers/arxiv_2309_08126/`](Papers/arxiv_2309_08126/): root export module for
  `Papers.arxiv_2309_08126`.
- [`Papers/arxiv_2309_08126/Model.lean`](Papers/arxiv_2309_08126/Model.lean): parameter structure `StochasticSIRParams`
  (`Λ, μ, β, γ, α, σ > 0`), state-space domains (`positiveOctant`, `gammaBox`, `invariantSimplex`,
  `reducedDomainQ`, `reducedDomainQ0`), reproduction numbers `deterministicR0` (`R₀ᴰ`) and
  `stochasticR0` (`R₀ˢ`), Remark 1 (`stochasticR0_lt_one_of_large_noise`), Lyapunov and threshold
  functions (`lyapunovV`, `driftLogI`, `quadG`, `reducedH`, `reducedTildeF`, `diagR`, `timeAvg`),
  and strong Itô SDE solution predicate `IsStochasticSIRSolution`.
- [`Papers/arxiv_2309_08126/PathwiseCalculus.lean`](Papers/arxiv_2309_08126/PathwiseCalculus.lean): exact total population
  evolution `N(t) = S(t) + I(t) + R(t)`, forward invariance of `Γ` for positive solutions, Itô's
  formula for `ln I(t)`, strong law of large numbers for the stochastic integral in `ln I(t)`, and
  integrating-factor identity for `R(t)`.
- [`Papers/arxiv_2309_08126/TruncatedSIR.lean`](Papers/arxiv_2309_08126/TruncatedSIR.lean): globally Lipschitz, uniformly
  bounded box truncations on `Γ_k`, generator estimate `LV ≤ C V`, and integral Gronwall
  inequality.
- [`Papers/arxiv_2309_08126/PathwiseUniqueness.lean`](Papers/arxiv_2309_08126/PathwiseUniqueness.lean): pathwise uniqueness
  up to indistinguishability (`indist_of_ae_pos`), regular truncated solutions on `Γ_k`, exit
  stopping times `τ_k`, and sample-path bounds up to `τ_k`.
- [`Papers/arxiv_2309_08126/LyapunovExitBounds.lean`](Papers/arxiv_2309_08126/LyapunovExitBounds.lean): stopped reciprocal
  Lyapunov expectation estimate `𝔼[V(X_k(T ∧ τ_k))] ≤ V(S₀, I₀, R₀) e^{C T}`.
- [`Papers/arxiv_2309_08126/GlobalExistence.lean`](Papers/arxiv_2309_08126/GlobalExistence.lean): global existence and
  uniqueness of positive strong solutions on `ℝ₊³` (Theorem 2.1) and forward invariance of `Γ`
  (Corollary 2.2).
- [`Papers/arxiv_2309_08126/Extinction.lean`](Papers/arxiv_2309_08126/Extinction.lean): exponential extinction of `I(t)`,
  `R(t)`, and `Λ / μ - S(t)` under small noise (`R₀ˢ < 1` and `σ² < μ β / Λ`, Theorem 2.3), under
  large noise (`σ² > β² / (2 (μ + γ))`, Theorem 2.4), and on the full positive octant `ℝ₊³`
  (Remark 2).
- [`Papers/arxiv_2309_08126/Persistence.lean`](Papers/arxiv_2309_08126/Persistence.lean): root, sign, and monotonicity lemma
  on `Γ'₀` (Lemma 2.6, illustrated in Fig. 1 `\label{lemma3.8}`), almost-sure weak persistence when
  `R₀ˢ > 1` (Theorem 2.5), and almost-sure persistence in the mean when
  `R₀ˢ > 1 + α β Λ² / (4 μ² (μ + γ))` (Theorem 2.7).
- [`Papers/arxiv_2309_08126/Witnesses.lean`](Papers/arxiv_2309_08126/Witnesses.lean): construction of a non-trivial
  null-augmented filtered Wiener space and concrete parameter witnesses verifying joint
  satisfiability of all hypotheses.

Supporting general stochastic calculus results in `PaperLib/`:

- `PaperLib/Probability/StochasticCalculus/ItoIntegral/StrongLaw.lean`: strong law of large
  numbers for uniformly bounded predictable Brownian Itô integrals.
- `PaperLib/Probability/StochasticCalculus/LipschitzSDE.lean`: global strong existence and
  pathwise/stopped uniqueness for globally Lipschitz Brownian SDE systems.

## Theorem Correspondence

| Paper Result (`LiXiao0131.tex`) | Lean Declaration (`Papers.arxiv_2309_08126.*`) |
|:--- |:--- |
| System, `R₀ᴰ`, `R₀ˢ`, `Γ`, `Γ'`, `Γ'₀`, `V`, `f`, `g`, `h`, `f̃`, `r`, `⟨y⟩` | `StochasticSIRParams`, `IsStochasticSIRSolution`, `deterministicR0`, `stochasticR0`, `invariantSimplex`, `reducedDomainQ`, `reducedDomainQ0`, `lyapunovV`, `driftLogI`, `quadG`, `reducedH`, `reducedTildeF`, `diagR`, `timeAvg` |
| Theorem 2.1 | `thm_global_positive_solution` |
| Corollary 2.2 (Section 2.1) | `cor_invariant_simplex` |
| Theorem 2.3 | `IsStochasticSIRSolution.thm_extinction_small_noise` |
| Theorem 2.4 | `IsStochasticSIRSolution.thm_extinction_large_noise` |
| Remark 1 (Section 2.2, `LiXiao0131.tex:287-291`) | `StochasticSIRParams.stochasticR0_lt_one_of_large_noise` |
| Remark 2 (Section 2.2, `LiXiao0131.tex:292-294`) | `IsStochasticSIRSolution.remark_extinction_positive_octant` |
| Theorem 2.5 | `IsStochasticSIRSolution.thm_weak_persistence` |
| Lemma 2.6 (`LiXiao0131.tex:347-355`, Fig. 1 `\label{lemma3.8}`) | `StochasticSIRParams.lemma_persistence_aux` |
| Theorem 2.7 | `IsStochasticSIRSolution.thm_mean_persistence` |
