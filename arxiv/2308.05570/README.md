# Intercept Function and Quantity Bidding in Two-stage Electricity Market with Market Power Mitigation (`arXiv:2308.05570`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Intercept Function and Quantity Bidding in Two-stage Electricity Market with Market Power Mitigation* by Rajni Kant Bansal, Yue Chen, Pengcheng You, and Enrique Mallada (`arXiv:2308.05570`), isolated inside `namespace Papers.arxiv_2308_05570` and proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record three statement discrepancies identified while formalizing the compiled manuscript (`arXiv:2308.05570`), together with compiling Lean 4 counterexamples on objects satisfying all standing assumptions of the paper and the corresponding repaired or impossibility theorems.

### 1. Day-Ahead MPM Competitive Equilibrium (Theorem 6, Table 1)

#### Note
1. **Real-time vs. day-ahead intercept bid**: Under the day-ahead MPM policy, generators are dispatched truthfully in day ahead via $g_j^d = c_j^{-1} \lambda^d$ (Equation (28)) and submit intercept bids $\beta_j^r$ in the real-time market (Equation (30) and Appendix F). Equation (31a) instead states $\beta_j^d = \frac{b^d}{\sum_{k \in \mathcal{G}} c_k^{-1}} d$; the actual competitive equilibrium condition governs the real-time intercept $\beta_j^r = \frac{b^r}{\sum_{k \in \mathcal{G}} c_k^{-1}} d$.
2. **Non-uniqueness of individual load allocations**: The prose following Theorem 6 and Table 1 describe the DA-MPM competitive equilibrium as unique. While clearing prices $\lambda^d = \lambda^r = \frac{d}{\sum_k c_k^{-1}}$, generator dispatches $g_j^d = g_j^*$, $g_j^r = 0$, bids $\beta_j^r = b^r \lambda^*$, and *aggregate* day-ahead load $d^d = \sum_{l \in \mathcal{L}} d_l^d = d$ ($d^r = 0$) are unique, any individual load allocation $(d_l^d)_{l \in \mathcal{L}}$ summing to $d$ forms a valid competitive equilibrium whenever $\lvert \mathcal{L} \rvert \ge 2$.

#### Lean Counterexamples and Repair
- **Counterexamples** (`Papers/arxiv_2308_05570/DayAheadMPM.lean`):
  - `daMPMCompetitiveEquilibrium_erratum_betaD_mismatch`: on $\lvert \mathcal{G} \rvert = 2$, $\lvert \mathcal{L} \rvert = 1$, $c_j = 1$, $d_1 = 1$, $b^d = 2$, $b^r = 1$, the source expression evaluates to $1$, whereas the equilibrium real-time intercept is $1/2$ and substituting $1$ for $\beta_j^r$ violates `IsDayAheadMPMCompetitiveEquilibrium`.
  - `daMPMCompetitiveEquilibrium_nonunique_load_alloc`: for any $c_j > 0$, $b^r \in \mathbb{R}$, and $d : \mathrm{Fin}\ 2 \to \mathbb{R}$ with $\sum_l d_l \ne 0$, $(d, 0)$ and $(0, d)$ both satisfy `IsDayAheadMPMCompetitiveEquilibrium`.
- **Amended theorems**: `isDayAheadMPMCompetitiveEquilibrium_iff`, `exists_isDayAheadMPMCompetitiveEquilibrium`, and `daMPMCompetitiveEquilibrium_socialPlanner_alignment`.

### 2. Day-Ahead MPM Nash Equilibrium Intercept Formula (Theorem 7)

#### Note
Equation (32c) gives a formula labeled $\beta_j^d$ involving $b^d$ and omitting the $+\frac{1}{|\mathcal{L}|+1}$ term in $\lambda^r = \lambda^d + \frac{1}{|\mathcal{L}|+1}\frac{d}{\sum_k c_k^{-1}}$. Under the DA-MPM model, generators submit real-time intercepts $\beta_j^r$, and $g_j^r = b^r \lambda^r - \beta_j^r$ uniquely yields
$$\beta_j^r = \left(b^r\left(1 + \frac{1}{\lvert \mathcal{L} \rvert + 1} - \frac{\sum_{k \in \mathcal{G}} C_k^{-1}}{(\lvert \mathcal{L} \rvert + 1)\sum_{k \in \mathcal{G}} c_k^{-1}}\right) - \frac{C_j^{-1}}{\lvert \mathcal{L} \rvert + 1}\right)\frac{d}{\sum_{k \in \mathcal{G}} c_k^{-1}}.$$

#### Counterexample and Formalization
- **Counterexample** (`Papers/arxiv_2308_05570/DayAheadMPM.lean`):
  - `daMPMNash_erratum_betaD_mismatch`: on $\lvert \mathcal{G} \rvert = 2$, $\lvert \mathcal{L} \rvert = 1$, $c_j = 1$, $d_1 = 1$, $b^d = 1$, $b^r = 1$, the true equilibrium real-time intercept `daMPMNashBetaR` equals $1/2$, whereas the source expression (32c) evaluates to $1/4 \ne 1/2$.
- **Amended theorems**: `daMPMNashBetaR`, `isDayAheadMPMNash_iff`, `existsUnique_isDayAheadMPMNash`, and `daMPMNash_bounds`.

### 3. Two-Stage Slope-Bidding Nash Equilibrium (Theorem 9)

#### Note
Theorem 9 (citing Proposition 4 of the prior supply-function bidding study) states that for homogeneous strategic generators ($c_j = c > 0$) with $\lvert \mathcal{G} \rvert \ge 3$, a unique symmetric Nash equilibrium exists and is given by the claimed equilibrium equations of Theorem 9 (the paper also prints $\hat{b}_j^v := \hat{b}_j^v$). The claimed profile fails to satisfy Nash best-response optimality under both simultaneous and two-stage sequential formulations:
1. **Simultaneous slope game (`IsSlopeSimultaneousNash`)**: load first-order optimality forces equal stage clearing prices $\lambda^d = \lambda^r$, whereas the claimed price equation of Theorem 9 has $\lambda^d = \frac{\lvert \mathcal{L} \rvert}{\lvert \mathcal{L} \rvert + 1}\lambda^r < \lambda^r$.
2. **Sequential slope game (`IsSlopeSequentialNash`)**: for any symmetric interior profile ($\hat{b}^d > 0$, $0 < \sum_l d_l^d < d$) when $\lvert \mathcal{G} \rvert \ge 3$, $\lvert \mathcal{L} \rvert \ge 1$, $c > 0$, and $d > 0$, Stage-1 load optimality still forces $\lambda^d = \frac{\lvert \mathcal{L} \rvert}{\lvert \mathcal{L} \rvert + 1}\lambda^r < \lambda^r$, giving any individual generator a strictly positive first-order profit gain from reducing its day-ahead slope along the Stage-2 equilibrium curve. Thus no symmetric interior sequential slope Nash equilibrium exists for any valid Stage-2 solver.

#### Lean Counterexamples and Impossibility Theorems
- **Simultaneous refutations** (`Papers/arxiv_2308_05570/SlopeComparison.lean`):
  - `slopeNash_claimed_not_simultaneous`: for $\lvert \mathcal{G} \rvert = 3, \lvert \mathcal{L} \rvert = 1, c_j = 1, d_1 = 1$, load `0` improves utility from $-5/12$ to $-8/21$ by deviating to $d_0^d = 6/7$.
  - `slopeNash_claimed_not_simultaneous_general`: refutes the claimed profile for all $\lvert \mathcal{G} \rvert > 2$, nonempty $\mathcal{L}$, $c > 0$, and $d \ne 0$.
- **Sequential counterexample and impossibility** (`Papers/arxiv_2308_05570/SlopeComparison.lean`, `Papers/arxiv_2308_05570/SlopeImpossibility.lean`):
  - `slopeNash_claimed_sequential_counterexample`: on $\lvert \mathcal{G} \rvert = 3, \lvert \mathcal{L} \rvert = 1, c_j = 1, d_1 = 1$, for every Stage-2 equilibrium solver `(rtSlope, rtPrice)`, generator `0` raises its two-stage profit from $1/12$ to $9091/96100$ by deviating to $\hat{b}_0^d = 13/43$.
  - `slopeSequential_no_symmetric_interior_nash` and `slopeNash_claimed_not_sequential`: prove nonexistence of any symmetric interior sequential slope Nash equilibrium (and refute the claimed profile) for all $\lvert \mathcal{G} \rvert > 2$, nonempty $\mathcal{L}$, $c > 0$, and $d > 0$.

## Source & Attribution

- **Title**: *Intercept Function and Quantity Bidding in Two-stage Electricity Market with Market Power Mitigation*
- **Author(s)**: Rajni Kant Bansal, Yue Chen, Pengcheng You, Enrique Mallada
- **Copyright**: Copyright © 2023 Rajni Kant Bansal, Yue Chen, Pengcheng You, Enrique Mallada (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.05570 (`arXiv:2308.05570v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers every compiled definition, theorem, corollary, table identity, monotonicity claim, numerical study, and appendix proof in the paper under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). It builds on canonical upstream types and equilibrium/KKT predicates from `PaperLib.Optimization.GameTheory.{Basic,SymmetricGame}`, `PaperLib.Optimization.NonlinearProgramming.KarushKuhnTucker`, and `Mathlib.Analysis.InnerProductSpace.PiL2` (`EuclideanSpace ℝ G`).

Three compiled source statements exhibit mathematical discrepancies relative to the underlying market equations and optimization conditions and are formalized in repaired or refuted form with explicit compiling counterexamples in `## Formalization Notes`:
1. Day-ahead MPM competitive equilibrium intercept variable ($\beta_j^r$ vs. $\beta_j^d$) and non-uniqueness of individual load allocations when $\lvert \mathcal{L} \rvert \ge 2$ (Theorem 6, Table 1).
2. Day-ahead MPM strategic Nash equilibrium real-time intercept formula (Theorem 7).
3. Non-equilibrium and general sequential impossibility of the symmetric two-stage slope-bidding Nash profile claimed in Section 6 (Theorem 9).

## Module Map

| Module | Source Section | Summary of Formalized Content |
|:--- |:--- |:--- |
| `Papers/arxiv_2308_05570/` | Umbrella | Public root module importing all 9 formalization leaves |
| [`MarketModel.lean`](Papers/arxiv_2308_05570/MarketModel.lean) | Section 2 | Social planner problem (`socialPlannerProgram`), KKT optimality on `EuclideanSpace ℝ G`, intercept clearing, payoffs, `IsCompetitiveEquilibrium`, `IsRealTimeSubgameNash`, `IsTwoStageNash`, `IsSymmetricBids` |
| [`StandardMarket.lean`](Papers/arxiv_2308_05570/StandardMarket.lean) | Section 3.1 & Apps. A–B | Standard CE existence/characterization (Theorem 1), augmented real-time subgame convex program `augProgram` and unique equilibrium (Theorem 2), and single-generator nonexistence |
| [`StandardNash.lean`](Papers/arxiv_2308_05570/StandardNash.lean) | Section 3.2 & App. C | Closed-form symmetric standard Nash equilibrium, existence/uniqueness (Theorem 3), day-ahead vs. real-time threshold (Corollary 1), single-generator two-stage nonexistence |
| [`RealTimeMPM.lean`](Papers/arxiv_2308_05570/RealTimeMPM.lean) | Section 4.1 & Apps. D–E | Real-time MPM competitive equilibrium (Theorem 4) and unique two-stage Nash equilibrium shifting all demand to real time (Theorem 5) |
| [`DayAheadMPM.lean`](Papers/arxiv_2308_05570/DayAheadMPM.lean) | Section 4.2 & Apps. F–G | Day-ahead MPM competitive equilibrium (Theorem 6, repaired $\beta_j^r$ and CE load non-uniqueness), Stackelberg–Nash equilibrium and bounds (Theorem 7, Corollary 2), counterexamples |
| [`MarketAnalysis.lean`](Papers/arxiv_2308_05570/MarketAnalysis.lean) | Section 5 | Heterogeneity measure $\Delta \ge 0$, Table 2 welfare/profit/payment identities, Corollaries 3–4, ratio monotonicity under DA-MPM and unit-slope standard markets (Figure 1) |
| [`SlopeMarket.lean`](Papers/arxiv_2308_05570/SlopeMarket.lean) | Section 6 (Part I) | Slope-bidding competitive equilibrium characterization and social-planner alignment (Theorem 8), real-time slope subgame Nash uniqueness and symmetric formula, Theorem 9 definitions |
| [`SlopeImpossibility.lean`](Papers/arxiv_2308_05570/SlopeImpossibility.lean) | Section 6 (Part II) | Parameterized Stage-2 deviation curve, general impossibility of symmetric interior sequential slope Nash equilibria (`slopeSequential_no_symmetric_interior_nash`), general sequential refutation (`slopeNash_claimed_not_sequential`) |
| [`SlopeComparison.lean`](Papers/arxiv_2308_05570/SlopeComparison.lean) | Section 6 (Part III) | Simultaneous and concrete `Fin 3` sequential counterexamples to Theorem 9, PJM/IEEE 300-bus numerical study (`pjm_ieee300_comparison`), and joint intended-domain non-vacuity (`intendedDomain_nonvacuity`) |
