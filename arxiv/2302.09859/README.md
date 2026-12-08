# The Evolutionary Advantage of Guilt: Co-evolution of Social and Non-Social Guilt in Structured Populations (`arXiv:2302.09859v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the analytical models, equations, and evolutionary game theory results of
**Theodor Cimpeanu, Luís Moniz Pereira, and The Anh Han**, *"The evolutionary advantage of guilt:
co-evolution of social and non-social guilt in structured populations"*, `arXiv:2302.09859v2`,
verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

1. **Section 3.1 (`jri-main.tex`) — Upper bound on social cost $\gamma_s$ for simultaneous risk-dominance of `DGCS` against all defective strategies (`D`, `DGDN`, `DGDS`)**:
   - **Source text**: After noting that for `DGCS` to be risk-dominant against all defective strategies (`D`, `DGDN`, and `DGDS`) the guilt cost $\gamma$ must be at least the cost of cooperation $c$, Section 3.1 writes: *"The upper bound of this cost is $\frac{(\Omega-1)(b-c)}{\Omega+1}$."*
   - **Mathematical detail**: Evaluating Equation (9) ($\gamma + (\Omega + 1)\gamma_s < (\Omega - 1)(b - c)$) at $\gamma = 0$ yields the necessary bound $\gamma_s < \frac{(\Omega - 1)(b - c)}{\Omega + 1}$ whenever $\gamma \ge 0$ (`gamma_s_lt_bound_of_all_defective_nonneg_gamma`). However, simultaneous risk-dominance against `DGDN` (Equation (8), $(\Omega - 1)\gamma - \gamma_s > (\Omega - 1)c$) requires $\gamma > c + \frac{\gamma_s}{\Omega - 1}$. Combining the lower bound $\gamma > c + \frac{\gamma_s}{\Omega - 1}$ with the upper bound $\gamma < (\Omega - 1)(b - c) - (\Omega + 1)\gamma_s$ shows that a valid $\gamma \in \mathbb{R}$ exists if and only if
     \[
       \Omega^2 \gamma_s < (\Omega - 1)\bigl((\Omega - 1)(b - c) - c\bigr),
       \qquad\text{i.e.,}\qquad
       \gamma_s < \frac{\Omega - 1}{\Omega^2}\bigl((\Omega - 1)(b - c) - c\bigr).
     \]
   - **Counterexample & sharp characterization in Lean**: `Papers.arxiv_2302_09859.counterexample_loose_gamma_s_bound` (in `RiskDominance.lean`) exhibits the Donation game parameters $b = 3$, $c = 1$, $\Omega = 2$, and $\gamma_s = \frac{1}{2}$, which satisfy all standing IPD hypotheses ($0 < c < b$, $\Omega \ge 2$, $\gamma_s \ge 0$) and satisfy $\gamma_s = \frac{1}{2} < \frac{2}{3} = \frac{(\Omega - 1)(b - c)}{\Omega + 1}$, yet admit no $\gamma \in \mathbb{R}$ for which `DGCS` simultaneously risk-dominates `D`, `DGDN`, and `DGDS` (since Equation (8) requires $\gamma > \frac{3}{2}$ whereas Equation (9) requires $\gamma < \frac{1}{2}$). Both the relaxed $\gamma \ge 0$ necessary bound (`gamma_s_lt_bound_of_all_defective_nonneg_gamma`) and the exact necessary-and-sufficient characterization (`exists_gamma_riskDominates_DGCS_all_defective_iff`) are formalized in `RiskDominance.lean`.

2. **Section 2.4 (`jri-main.tex`, Equation (6)) — Finite-$N$ fixation comparison vs large-$N$ risk-dominance**:
   - **Mathematical detail**: In Section 2.4, Equation (6) ($\pi_{A,A} + \pi_{A,B} > \pi_{B,A} + \pi_{B,B}$) is stated in the large-$N$ limit (`moranFermiFixationProb_eventually_gt_of_riskDominates`), which holds as stated. For completeness, `PaperLib.Optimization.EvolutionaryGame.FixationDynamics` also proves the exact finite-$N$ reversible fixation-ratio equivalence (`moranFermiFixationProb_gt_iff`): $(N - 2)\pi_{A,A} + N\pi_{A,B} > N\pi_{B,A} + (N - 2)\pi_{B,B}$ for all $N \ge 2$ and $\beta > 0$.

## Source & Attribution

- **Title**: *The evolutionary advantage of guilt: co-evolution of social and non-social guilt in structured populations*
- **Author(s)**: Theodor Cimpeanu, Luís Moniz Pereira, The Anh Han
- **Copyright**: Copyright © 2023–2025 Theodor Cimpeanu, Luís Moniz Pereira, The Anh Han (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.09859 (`arXiv:2302.09859v2`); arXiv cs.MA (2023; v2, 2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All declarations are proved under **standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`) with zero `megatheorem` or open-conjecture assumptions:

- **Stage Prisoner's Dilemma, Iterated Prisoner's Dilemma, and Donation game (`Defs.lean`,
  Section 2.1)**: formalizes stage payoffs `(R, S, T, P)` under `T > R > P > S` and `2R > T + S`,
  single-round strict dominance of defection, and the Donation game parameterization `(T, R, P, S)
  = (b, b - c, 0, -c)` for `0 < c < b`.
- **Operational guilt dynamics and Equation (1) (`Defs.lean`, Sections 2.2–2.3)**: formalizes the
  guilt threshold (`G = 0` vs `G = +∞`), behavioural adaptation (`D → C`), social vs non-social
  guilt monitoring, the six co-present pure strategies (`C`, `D`, `DGDN`, `DGCN`, `DGDS`, `DGCS`),
  Footnote 1 payoff equivalence of noiseless emotional cooperators with `C`, and the exact theorem
  `operationalAvgPayoff_eq_payoffMatrix` deriving all 36 entries of the six-strategy payoff matrix
  in Equation (1) from round-by-round IPD execution over `Ω ≥ 1` rounds.
- **Analytical risk-dominance conditions (`RiskDominance.lean`, Section 3.1)**: proves the exact
  iff characterizations for `DGCS` vs `DGDS` (Equation (7)), `DGCS` vs `C` (reverse of Equation
  (7)), `DGCS` vs `DGDN` (Equation (8), its subsumption of Equation (7), and the necessary lower
  bound `γ > c`), `DGCS` vs `D` (Equation (9) and monotonicity in benefit `b`), `DGCN` vs `DGCS`
  (`γ_s > 0` and neutrality at `γ_s = 0`), unconditional dominance of `D` over `DGCN` for `Ω ≥ 2`,
  the rock-paper-scissors risk-dominance cycle `DGCS ≻ D ≻ DGCN ≻ DGCS`, and simultaneous
  risk-dominance of `DGCS` against all defective strategies (`D`, `DGDN`, `DGDS`) — including both
  the relaxed `γ ≥ 0` social-cost bound and the exact feasibility threshold (see
  `## Formalization Notes`).
- **Well-mixed fixation dynamics, structured topologies, and spatial clustering
  (`PopulationDynamics.lean`, Sections 2.4–2.5 & 3.2–3.3)**: builds on the reusable module
  `PaperLib.Optimization.EvolutionaryGame.FixationDynamics` (`GameTheory.RiskDominates`,
  `GameTheory.fermiProb`, `GameTheory.moranFermiFixationProb`,
  `GameTheory.smallMutationTransitionMatrix`) to prove finite-`N` eradication of `DGCN` by `D` for
  all `N ≥ 2`, the exact `N = 100, Ω = 10` Markov transition-direction theorems matching Figure 2,
  4-regularity of the periodic `L × L` square lattice (`ZMod L × ZMod L`, instantiated at `L = 30`,
  `N = 900`), the Barabási–Albert average connectivity relation `z = 2m`, and the analytical
  spatial clustering inequality showing how cooperative/adaptive neighbourhoods allow `DGCN` to
  strictly outperform adjacent `D` exploiters on structured graphs.
- **Empirical simulation boundary**: Monte Carlo frequency curves in Figures 3–6 obtained by
  averaging `10^6`-step agent-based computer simulations over random seeds (`Sections 2.5.2,
  3.2–3.3`) are numerical experiments rather than mathematical theorems; their underlying graph
  topologies, Fermi update rules, and analytical clustering mechanism are formalized in
  `PopulationDynamics.lean`.

## Module Map

| File | Contents |
|:--- |:--- |
| `Papers/arxiv_2302_09859/Defs.lean` | Stage PD & Donation game, six guilt strategies, operational IPD round payoffs, derivation of Equation (1) (`payoffMatrix`) |
| `Papers/arxiv_2302_09859/RiskDominance.lean` | Section 3.1 pairwise risk-dominance conditions (Equations (7)–(9)), cyclic dominance `DGCS ≻ D ≻ DGCN ≻ DGCS`, simultaneous dominance over defective strategies |
| `Papers/arxiv_2302_09859/PopulationDynamics.lean` | Well-mixed Moran–Fermi fixation & Figure 2 Markov transitions, periodic `L × L` square lattice & Barabási–Albert connectivity, network clustering protection of `DGCN` |
| `Papers/arxiv_2302_09859/` | Umbrella import re-exporting `Defs`, `RiskDominance`, and `PopulationDynamics` |
