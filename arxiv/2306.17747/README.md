# Formalization of `arXiv:2306.17747v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Four algebraic/typographical discrepancies appear in the compiled LaTeX source of `arXiv:2306.17747v2`. Each discrepancy is formalized and refuted on genuine Prisoner's Dilemma parameters in `Papers/arxiv_2306_17747/Errata.lean`, while the main analytical modules (`Defs.lean`, `FinitePopulation.lean`, `InfinitePopulation.lean`) use the mathematically consistent formulas.

1. **Upward transition rate prefactor in Eq. (6) (`sections/models_and_methods.tex:118`)**
   - **Printed formula**: $T^+(k) = \frac{N-k}{k} \frac{k + (1-\delta_{AI,IR})\delta_{AI,C} M}{N+M} [1 + e^{-\beta(\Pi_C - \Pi_D)}]^{-1}$, with denominator $k$ in the first factor.
   - **Discrepancy & repair**: The probability of selecting one of the $N - k$ human defectors among the $N$ humans is $\frac{N-k}{N}$ (as used in the step ratios of `sections/results.tex:36, 63, 92` and in `sections/formulas.tex:5`). Dividing by $k$ instead of $N$ breaks step-ratio cancellation and can violate $T^+(k) + T^-(k) \le 1$ (e.g., at $N = 5, M = 3, k = 1, \beta = 0, AI = C$, the printed expression evaluates to $1$ so $T^+(1) + T^-(1) > 1$). Formalized in `printedTransPlusEq6` and `erratum_eq6_counterexample`.

2. **Malicious-AI structural factor $G_D(N, M)$ (`sections/results.tex:29, 71`)**
   - **Printed formula**: $G_D(N, M) = \prod_{k=1}^{N-1} \frac{N-k}{N-k+M} = \frac{(N-1)!(M+1)!}{(N-1+M)!}$.
   - **Discrepancy & repair**: Reindexing $j = N - k \in \{1, \dots, N-1\}$ gives $\prod_{j=1}^{N-1} \frac{j}{j+M} = \frac{(N-1)! M!}{(N-1+M)!} = G_C(N, M)^{-1}$; the printed formula carries an extraneous factor of $M + 1$ (yielding $G_D(2, 1) = 1$ instead of $\frac{1}{2}$). Formalized in `printedRoleModelFactorGD`, `printedRoleModelFactorGD_eq_succ_mul`, and `erratum_GD_counterexample`.

3. **Equal-tolerance critical AI fraction $\alpha_c$ (`sections/results.tex:159`)**
   - **Printed formula**: For $\beta_{AI} = \beta_H = \beta$, $\alpha_c = \frac{e^{-\frac{\beta}{2}(T-R)}}{e^{\frac{\beta}{2}(T-R)} + e^{-\frac{\beta}{2}(T-R)}}$.
   - **Discrepancy & repair**: Substituting $\beta_{AI} = \beta_H = \beta$ into the general threshold $\alpha_c = \big(1 + \big[(1 + e^{\beta_{AI}(T-R)})\tanh(\frac{\beta_H}{2}(T-R))\big]^{-1}\big)^{-1}$ (`sections/results.tex:155`) uses $(1 + e^{\beta u})\tanh(\frac{\beta}{2} u) = e^{\beta u} - 1$, yielding $\alpha_c = 1 - e^{-\beta(T-R)} = \frac{e^{\beta(T-R)} - 1}{e^{\beta(T-R)}}$ (which vanishes as $\beta \to 0^+$ rather than approaching $1/2$). Formalized in `printedAlphaCritEqual` and `erratum_alphaCrit_counterexample`.

4. **Heterogeneous-tolerance downward transition rate $T^-(k)$ in Appendix A (`sections/formulas.tex:9`)**
   - **Printed formula**: $T^-(k) = \frac{N-k}{N}\big[\frac{k}{N+M} p_+(\beta_H) + \frac{\delta \cdot M}{N+M} p_+(\beta_{AI})\big]$.
   - **Discrepancy & repair**: Decreasing $k$ requires selecting one of the $k$ human cooperators (probability $\frac{k}{N}$) to imitate one of the $N - k$ human defectors (with intensity $\beta_H$) or one of the $(1 - \delta_{AI,IR})(1 - \delta_{AI,C})M$ defective AI agents (with intensity $\beta_{AI}$), matching `sections/models_and_methods.tex:119` when $\beta_H = \beta_{AI} = \beta$. Formalized in `printedTransMinusHetero` and `erratum_appendix_transMinus_counterexample`.

## Source & Attribution

- **Title**: *Discriminatory or Samaritan -- which AI is needed for humanity? An Evolutionary Game Theory Analysis of Hybrid Human-AI populations*
- **Author(s)**: Tim Booker, Manuel Miranda, Jesús A. Moreno López, José María Ramos Fernández, Max Reddel, Valeria Widler, Filippo Zimmaro, Alberto Antonioni, The Anh Han
- **Copyright**: Copyright © 2023 Tim Booker, Manuel Miranda, Jesús A. Moreno López, José María Ramos Fernández, Max Reddel, Valeria Widler, Filippo Zimmaro, Alberto Antonioni, The Anh Han (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.17747 (`arXiv:2306.17747v2`); arXiv cs.MA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This Lean 4 formalization proves all analytical results in Sections 2.1, 2.3, 3.1, 3.3, and Appendix A of `arXiv:2306.17747v2` under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`):

- **Model & Fermi Imitation Dynamics** (`sections/models_and_methods.tex`, `sections/formulas.tex`): Symmetric two-player Prisoner's Dilemma payoff matrix (`S < P < R < T`), donation game specialization (`T = b`, `R = b - c`, `P = 0`, `S = -c`), three AI strategies (`C` for Samaritan AI, `D` for Malicious AI, `IR` for Discriminatory / Intention-Recognition AI), Fermi pairwise comparison probability `p_{A, B} = (1 + exp(-β(f_B - f_A)))⁻¹`, finite-population payoffs `Π_C(k)` and `Π_D(k)`, and birth-death transition rates `T^+(k)` and `T^-(k)` for both homogeneous (`β`) and heterogeneous (`β_H, β_{AI}`) selection intensities.
- **Finite Well-Mixed Populations** (`sections/results.tex` §3.1): Telescoping birth-death fixation probability ratio `r = ρ_{D, C} / ρ_{C, D} = ∏_{k=1}^{N-1} T^+(k) / T^-(k)`, stationary cooperation probability `r / (1 + r)` of the two-state small-mutation Markov chain, closed-form factorization `r = G_{AI}(N, M) exp(β F_{AI}(N, M))`, risk-dominance equivalence `r > 1 ↔ H_{AI}(N, M) > 0`, structural and payoff orderings (`G_C > G_{IR} = 1 > G_D` and `F_{IR} > F_C`, `F_{IR} > F_D`), and the selection-intensity regime-switching threshold `β*` showing that Samaritan AI promotes higher cooperation for weak selection (`β < β*`) whereas Discriminatory AI dominates for strong selection (`β > β*`).
- **Infinite Populations & Replicator Dynamics** (`sections/models_and_methods.tex` §2.3, `sections/results.tex` §3.3): Finite-to-infinite scaling identities (`O(1 / (N + M - 1))` convergence of `Δf_{AI}(k)` to `Δf_{AI}(x)`), strict negativity `Δf_C(x) < 0` for Samaritan AI, hyperbolic-tangent replicator equation `dx/dt = (1 - x) h(x)`, full-cooperation boundary equilibrium `x* = 1`, Intermediate Value Theorem existence of an interior equilibrium `x* ∈ (0, 1)` whenever `0 < α < α_c`, equal-tolerance simplification `α_c = 1 - exp(-β(T - R))`, and fixed-point classification for Discriminatory AI.
- **Simulation & Plotting Sections**: Agent-based Monte Carlo simulations on square lattices and Barabási–Albert scale-free networks (`sections/models_and_methods.tex` §2.2, `sections/results.tex` §3.2, §3.4) and numerical parameter-sweep plots (`sections/results.tex` Figs. 1–3, `sections/appendix.tex` Figs. A.1–A.2) are numerical/empirical sections outside the analytical formalization.

## Module Map

- `Papers/arxiv_2306_17747/`: Root export module importing all formalization components.
- `Papers/arxiv_2306_17747/Defs.lean`: Core definitions for Prisoner's Dilemma payoffs, AI policies, Fermi imitation probabilities, finite-population birth-death transition rates, fixation probabilities, decomposition factors `G_{AI}(N, M)` and `F_{AI}(N, M)`, risk dominance `H_{AI}(N, M)`, and infinite-population replicator quantities.
- `Papers/arxiv_2306_17747/FinitePopulation.lean`: Proofs of finite-population payoff expansions, birth-death fixation ratio decomposition, stationary distribution, risk dominance, selection-intensity regime switching, and concrete donation-game non-vacuity checks.
- `Papers/arxiv_2306_17747/InfinitePopulation.lean`: Proofs of infinite-population replicator vector-field identities, finite-to-infinite scaling bounds, boundary sign criteria, Intermediate Value Theorem interior equilibrium existence, and Discriminatory AI fixed-point analysis.
- `Papers/arxiv_2306_17747/Errata.lean`: Formal statements and concrete Prisoner's Dilemma counterexamples documenting four algebraic discrepancies in `arXiv:2306.17747v2` (detailed in `## Formalization Notes`).
