# `arxiv-2302.10562` — Renewable Energy Expansion under Taxes and Subsidies: A Transmission Operator's Perspective

> This formalization is of v5 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of:

> Nikita Belyak, Steven A. Gabriel, Nikolay Khabarov, and Fabricio Oliveira, *Renewable Energy Expansion under Taxes and Subsidies: A Transmission Operator's Perspective*, `arXiv:2302.10562v5` (2024-04-02, `main.tex`, DOI `10.1016/j.jclepro.2024.141955`; initial `v1` 2023-02-21 title *Optimal transmission expansion planning in the context of renewable energy integration policies*).

All declarations reside in `namespace Papers.arxiv_2302_10562` and reuse `TauCeti.IsConvexPolyhedron` as well as Frank–Wolfe quadratic attainment (`Optimization.exists_isMinOn_quad_of_isConvexPolyhedron`) and convex QP KKT necessity (`Optimization.exists_isQPKKT_of_isQPPrimalOpt`) from `PaperLib.Optimization.NonlinearProgramming`.

## Formalization Notes

Source file: `main.tex` (Nikita Belyak, Steven A. Gabriel, Nikolay Khabarov, and Fabricio Oliveira, *Renewable Energy Expansion under Taxes and Subsidies: A Transmission Operator's Perspective*, `arXiv:2302.10562v5`, 2024-04-02, DOI `10.1016/j.jclepro.2024.141955`).

All counterexamples below are constructed on genuine `MarketParams` instances satisfying every standing assumption bundled in `Papers.arxiv_2302_10562.IsStandingParams` (`HasPosProbs`, `HasPositiveHours`, `HasPosDemandSlope`, `HasNonnegMarketCosts`, `HasNonnegInitCaps`, `HasSymmetricLines`, `HasUnitIntervalVREAvail`, `HasNonnegRampRates`, `HasNonnegBudgets`, and `IsProbDist params.prob`).

---

### Note 1: Missing Period-Duration Divisor $T_t$ in the Upper-Level Objective (`\eqref{ulm: objective}`)

1. **Source location and verbatim quote (`main.tex`, `arXiv:2302.10562v5`, Section 2.3, line 354)**:
   > `\max_{l^+_{n,m}} \sum_{n \in N} \Bigg( \sum_{t \in T} \sum_{s \in S} P_s \Bigg[ D^{int}_{s,t,n} q_{s,t,n} - \frac{1}{2} D^{slp}_{s,t,n} q_{s,t,n}^2 &`

2. **Note**:
   Both the centralized objective `\eqref{slm: objective}` (line 279) and the lower-level objective `\eqref{llm: objective}` (line 339) scale the quadratic consumer-surplus term by $1/T_t$:
   $$D^{int}_{s,t,n} q_{s,t,n} - \frac{1}{2} D^{slp}_{s,t,n} \frac{q_{s,t,n}^2}{T_t}.$$
   Omitting `/ T_t` in `\eqref{ulm: objective}` breaks the equivalence between upper-level social welfare and centralized social welfare whenever $T_t \ne 1$. In particular, on a two-node network with $T_0 = 10$, $D^{int}_{0,0,1} = 20$, $D^{slp} = 1$, $q_1 = 100$ at the optimal transmission expansion $l^+_{0,1} = 10$, the true centralized/upper-level welfare is $1490 > 0$, whereas the unscaled literal formula gives $20 \cdot 100 - \frac{1}{2} \cdot 100^2 - 10 = -3010 < 0$ and prefers $l^+ = 0$ (welfare $0$).

3. **Compiling Lean counterexample (`Papers/arxiv_2302_10562/Errata.lean`)**:
   - `Papers.arxiv_2302_10562.literalUpperWelfare`, `Papers.arxiv_2302_10562.IsLiteralBilevelOptimal`
   - `Papers.arxiv_2302_10562.erratum1_literalUpperWelfare_diverges_from_central_fin2`: constructs a two-node `IsStandingParams` instance and proves `IsCentralOptimal params uStar varsStar`, `IsBilevelOptimal params uStar varsStar`, `literalUpperWelfare params uStar varsStar < literalUpperWelfare params 0 0`, and `¬ IsLiteralBilevelOptimal params uStar varsStar`.

4. **Sharp amended definitions and theorems (`Papers/arxiv_2302_10562/MarketParams.lean`, `Papers/arxiv_2302_10562/BilevelMPEC.lean`)**:
   - `Papers.arxiv_2302_10562.upperWelfare` (via `demandSurplus` with `/ params.hours t`)
   - `Papers.arxiv_2302_10562.upperWelfare_eq_centralWelfare` and `Papers.arxiv_2302_10562.isCentralOptimal_iff_isBilevelOptimal`.

---

### Note 2: Maximization-Sign Objective Gradients in Section 3 KKT Stationarity

1. **Source location and verbatim quote (`main.tex`, `arXiv:2302.10562v5`, Section 3, lines 376–380)**:
   > `\nabla_{g^e_{s,t,n,i}} \eqref{llm: objective} + \theta_{s,t,n} \nabla_{g^e_{s,t,n,i}} \eqref{slm: balance} + \dots - \lambda^e_{s,t,n,i} = 0`
   > `\nabla_{q_{s,t,n}} \eqref{llm: objective} + \theta_{s,t,n} \nabla_{q_{s,t,n}} \eqref{slm: balance} = 0`
   > `\nabla_{\overline{g}^{e+}_{n,i}} \eqref{llm: objective} + \beta^{g+}_i \nabla_{\overline{g}^{e+}_{n,i}} \eqref{slm: gen_exp_budget} + \dots - \lambda^{e+}_{n,i} = 0`

2. **Note**:
   Since `\eqref{llm: objective}` is maximized while inequality constraints $g(x) \le 0$ and nonnegativity conditions $-x \le 0$ carry nonnegative multipliers $\beta \ge 0$ and $\lambda \ge 0$ (`0 \le \beta \perp g \le 0`, `0 \le \lambda \perp -x \le 0`, lines 383–393), minimizing $-\eqref{llm: objective}$ requires $-\nabla \eqref{llm: objective}$ in stationarity (equivalently flipping the signs of $\beta$ and $\lambda$). Using $+\nabla \eqref{llm: objective}$ with $+\beta \nabla g - \lambda = 0$ makes the KKT system unsatisfiable on any instance with a slack generation budget ($\beta^{g+}_i = 0$) and positive maintenance or investment costs ($M^e_{n,i} + I^e_{n,i} > 0$), because the capacity-expansion stationarity equation forces $-(M^e_{n,i} + I^e_{n,i}) - \sum_{s,t} (\dots) - \lambda^{e+}_{n,i} = 0$ with all nonnegative terms on the right.

3. **Compiling Lean counterexample (`Papers/arxiv_2302_10562/Errata.lean`)**:
   - `Papers.arxiv_2302_10562.IsLiteralSignLowerStat`
   - `Papers.arxiv_2302_10562.erratum2_literal_plus_obj_grad_kkt_unsatisfiable`: constructs a single-node `IsStandingParams` instance where `0` is `IsLowerOptimal`, yet no dual vector satisfies `IsLowerFeasible ∧ IsDualNonneg ∧ IsLowerCompSlack ∧ IsLiteralSignLowerStat`.

4. **Sharp amended definitions and theorems (`Papers/arxiv_2302_10562/LowerLevelKKT.lean`, `Papers/arxiv_2302_10562/LowerLevelQP.lean`)**:
   - `Papers.arxiv_2302_10562.IsLowerStat` and `Papers.arxiv_2302_10562.IsLowerKKT` (written for minimizing `-lowerWelfare`)
   - `Papers.arxiv_2302_10562.IsLowerKKT.isLowerOptimal`, `Papers.arxiv_2302_10562.exists_isLowerKKT_of_isLowerOptimal`, and `Papers.arxiv_2302_10562.isLowerOptimal_iff_exists_isLowerKKT`.

---

### Note 3: Omitted Period-$(t + 1)$ Adjoint Ramping Terms in Conventional Generation Stationarity

1. **Source location and verbatim quote (`main.tex`, `arXiv:2302.10562v5`, Section 3, line 376)**:
   > `\nabla_{g^e_{s,t,n,i}} \eqref{llm: objective} + \theta_{s,t,n} \nabla_{g^e_{s,t,n,i}} \eqref{slm: balance} + \beta^{e}_{s,t,n,i} \nabla_{g^e_{s,t,n,i}} \eqref{slm: conv_gen_bounds} + \beta^{up,e}_{s,t,n,i} \nabla_{g^e_{s,t,n,i}} \eqref{slm: ramp-up} + \beta^{down,e}_{s,t,n,i} \nabla_{g^e_{s,t,n,i}} \eqref{slm: ramp-down} - \lambda^e_{s,t,n,i} = 0`

2. **Note**:
   Because $g^e_{s,t,n,i}$ appears both at period $t$ and as $g^e_{s,(t+1)-1,n,i}$ in the period-$(t+1)$ ramping constraints `\eqref{slm: ramp-up}` and `\eqref{slm: ramp-down}`, differentiating the Lagrangian with respect to $g^e_{s,t,n,i}$ requires the future-period adjoint terms $-\beta^{up,e}_{s,t+1,n,i} + \beta^{down,e}_{s,t+1,n,i}$ whenever $t + 1 < |T|$. Without these adjoint terms, KKT necessity fails on two-period instances where a binding ramp-up constraint between $t = 0$ and $t = 1$ induces positive generation at $t = 0$ despite a negative nodal price $D^{int}_{0,0,0} - D^{slp}_{0,0,0} q_{0,0,0} < 0$.

3. **Compiling Lean counterexample (`Papers/arxiv_2302_10562/Errata.lean`)**:
   - `Papers.arxiv_2302_10562.IsNoNextRampLowerStat`
   - `Papers.arxiv_2302_10562.erratum3_no_next_ramp_kkt_unsatisfiable`: constructs a two-period single-node `IsStandingParams` instance with unique lower-level optimum `(g_0, g_1) = (8, 13)` (ramp-up limit `5` binding, capacity `20` slack) and proves no dual vector satisfies `IsNoNextRampLowerStat`.

4. **Sharp amended definitions and theorems (`Papers/arxiv_2302_10562/LowerLevelKKT.lean`, `Papers/arxiv_2302_10562/LowerLevelQP.lean`)**:
   - `Papers.arxiv_2302_10562.IsLowerStat` (including the `t.val + 1 < nT` adjoint terms), `Papers.arxiv_2302_10562.sum_ramp_telescoping`, and `Papers.arxiv_2302_10562.exists_isLowerKKT_of_isLowerOptimal`.

---

### Note 4: Omitted Demand Nonnegativity Multiplier $\lambda^q_{s,t,n}$

1. **Source location and verbatim quotes (`main.tex`, `arXiv:2302.10562v5`, Section 3, lines 378 and 390–393; Appendix C, `Dual variables` table, lines 958–977)**:
   - Line 378:
     > `\nabla_{q_{s,t,n}} \eqref{llm: objective} + \theta_{s,t,n} \nabla_{q_{s,t,n}} \eqref{slm: balance} = 0, \quad \forall s \in S, t \in T, n \in N`
   - Lines 390–393 list complementarity multipliers for `\eqref{slm: ge+_non-negativity}`–`\eqref{slm: gr_non-negativity}` while omitting $q_{s,t,n} \ge 0$, and Appendix C's `Dual variables` table (lines 958–977) likewise omits a multiplier for $q_{s,t,n} \ge 0$.

2. **Note**:
   Omitting the nonnegativity multiplier $\lambda^q_{s,t,n} \ge 0$ (`0 \le \lambda^q_{s,t,n} \perp -q_{s,t,n} \le 0`) forces the nodal shadow price $\theta_{s,t,n}$ to equal $P_s (D^{int}_{s,t,n} - D^{slp}_{s,t,n} q_{s,t,n} / T_t)$ even when $q_{s,t,n} = 0$ lies on the boundary. On any connected two-node network where low-intercept node $0$ ($D^{int}_0 = 1$) exports all its generation over an uncongested line to high-intercept node $1$ ($D^{int}_1 = 100$), optimal dispatch sets $q_0 = 0$ while uncongested line stationarity equates $\theta_0 = \theta_1 = 90 > 1 = D^{int}_0$, rendering demand stationarity without $\lambda^q_{0} \ge 0$ unsatisfiable.

3. **Compiling Lean counterexample (`Papers/arxiv_2302_10562/Errata.lean`)**:
   - `Papers.arxiv_2302_10562.IsNoLamDemandLowerStat`
   - `Papers.arxiv_2302_10562.erratum4_no_lamDemand_kkt_unsatisfiable`: constructs a two-node `IsStandingParams` instance where `q_0 = 0`, `q_1 = 10`, `f_{0,1} = 10` is `IsLowerOptimal`, yet no dual vector satisfies `IsNoLamDemandLowerStat`.

4. **Sharp amended definitions and theorems (`Papers/arxiv_2302_10562/MarketParams.lean`, `Papers/arxiv_2302_10562/LowerLevelKKT.lean`, `Papers/arxiv_2302_10562/LowerLevelQP.lean`)**:
   - `Papers.arxiv_2302_10562.MarketDuals.lamDemand`, `Papers.arxiv_2302_10562.IsLowerStat.stat_demand`, `Papers.arxiv_2302_10562.IsLowerCompSlack.comp_demand`, and `Papers.arxiv_2302_10562.exists_isLowerKKT_of_isLowerOptimal`.

---

### Note 5: Flow Stationarity Quantified Only Over $m \le n$

1. **Source location and verbatim quote (`main.tex`, `arXiv:2302.10562v5`, Section 3, lines 381–382)**:
   > `\theta_{s,t,n} \nabla_{f^{s,t,n,m}_{n,i}} \eqref{slm: balance} + \beta^{f_1}_{s,t,n,m} \nabla_{f^{s,t,n,m}_{n,i}} \eqref{slm: flow_bounds_1} + \beta^{f_2}_{s,t,n,m} \nabla_{f^{s,t,n,m}_{n,i}} \eqref{slm: flow_bounds_2} + \lambda^f_{s,t,n,m} \nabla_{f^{s,t,n,m}_{n,i}} \eqref{slm: flow_primal_feas} = 0, \quad \forall s \in S, t \in T, n \in N, m \in N : m \le n`

2. **Note**:
   In `\eqref{slm: flow_primal_feas}` (line 323), the equality constraint $f_{s,t,n,m} = 0$ applies precisely when $m \le n$, whereas active transmission flow variables live on ordered pairs $n < m$ (where `\eqref{slm: balance}` contributes $\theta_{s,t,n} - \theta_{s,t,m}$ and `\eqref{slm: flow_primal_feas}` does not apply). Restricting flow stationarity to $m \le n$ drops all dual optimality conditions on active flows $n < m$, breaking KKT sufficiency: a suboptimal zero-flow dispatch $f_{0,1} = 0$ between nodes with unequal marginal values ($\theta_0 = 0 < 100 = \theta_1$) satisfies every remaining KKT condition.

3. **Compiling Lean counterexample (`Papers/arxiv_2302_10562/Errata.lean`)**:
   - `Papers.arxiv_2302_10562.IsFlowGeOnlyLowerStat`
   - `Papers.arxiv_2302_10562.erratum5_flow_ge_only_kkt_not_sufficient`: constructs a two-node `IsStandingParams` instance and explicit primal-dual pair `(varsBad, dBad)` with zero flow satisfying `IsLowerFeasible ∧ IsDualNonneg ∧ IsLowerCompSlack ∧ IsFlowGeOnlyLowerStat` while failing `IsLowerOptimal`.

4. **Sharp amended definitions and theorems (`Papers/arxiv_2302_10562/LowerLevelKKT.lean`)**:
   - `Papers.arxiv_2302_10562.IsLowerStat.stat_flow_lt` (for $n < m$, without `lamFlowZero`) and `Papers.arxiv_2302_10562.IsLowerStat.stat_flow_ge` (for $m \le n$), and `Papers.arxiv_2302_10562.IsLowerKKT.isLowerOptimal`.

---

### Minor Typographical and Notational Notes

The following minor typographical slips in `main.tex` (`arXiv:2302.10562v5`) do not affect the formal statements once read in context:

1. **Line 287**: The prose refers to $(D^{int}_{s,t,n} - \frac{1}{2} D^{slp}_{s,t,n} \frac{q_{s,t,n}}{T_t}) q_{s,t,n}$ as "the revenue" and its first factor as "the energy price"; economically, the quantity is gross consumer surplus ($\int_0^q p(u)\,du$) and the inverse-demand energy price is $D^{int}_{s,t,n} - D^{slp}_{s,t,n} \frac{q_{s,t,n}}{T_t}$.
2. **Line 294 vs. lines 274, 282, 342, 357 (`{INC}_n` budget convention)**: In `v5`, `\eqref{slm: objective}`, `\eqref{llm: objective}`, and `\eqref{ulm: objective}` explicitly write $(1 - \frac{{INC}_n}{100}) I^r_{n,i} \overline{g}^{r+}_{n,i}$ while `\eqref{slm: gen_exp_budget}` retains $I^r_{n,i} \overline{g}^{r+}_{n,i}$; consistent with the prose on line 274 ("GenCos will have to pay 90\% of the investment costs") and Figure `illustrative_example_incentive_var_centralised.pdf` (where the `10M, 10M` curve matches `1B, 1B` at `100%` incentive), `applyVREIncentive` and `applyVREIncentivePct` apply `(1 - INC_n / 100)` to `vreInvCost` uniformly across objectives and budget constraints.
3. **Line 318**: The prose writes "$f_{s,t,n,m} > 0$ if node $n$ supplies energy to node $m$, and $f_{s,t,n,m} = 0$ otherwise", whereas `\eqref{slm: flow_bounds_1}`–`\eqref{slm: flow_primal_feas}` (lines 321–323) permit signed flows $f_{s,t,n,m} \in [-T_t(\overline{L}_{n,m} + l^+_{n,m}), T_t(\overline{L}_{n,m} + l^+_{n,m})]$ for $n < m$ and zero out $f_{s,t,n,m}$ for $m \le n$.
4. **Lines 360 and 370**: The `\arg\max` variable lists omit $f_{s,t,n,m}$ (and line 360 also omits $g^r_{s,t,n,i}$), which are included among lower-level variables in Section 2.2 and Section 3.
5. **Lines 379–382 and 392**: Minor indexing/macro typos: `\forall n \in N, I \in I` (for `i \in I`, lines 379–380), missing `\eqref{slm: ramp-down}` reference on `\nabla_{\overline{g}^{e+}_{n,i}}` (line 379), `\sum_i` in front of `\beta^{g+}_i` (line 380, differentiating the $i'$-indexed budget constraints across $i' \in I$), subscript `f^{s,t,n,m}_{n,i}` instead of `f_{s,t,n,m}` (lines 381–382), and omitted `\forall s \in S, t \in T` quantifier (line 392).
6. **Appendix C (`General parameters` table, line 855)**: Writes $D^{slp}_{s,n,t}$ instead of $D^{slp}_{s,t,n}$ (matching line 279).

## Source & Attribution

- **Title**: *Renewable Energy Expansion under Taxes and Subsidies: A Transmission Operator's Perspective*
- **Author(s)**: Nikita Belyak, Steven A. Gabriel, Nikolay Khabarov, Fabricio Oliveira
- **Copyright**: Copyright © 2023 Nikita Belyak, Steven A. Gabriel, Nikolay Khabarov, Fabricio Oliveira (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.10562 (`arXiv:2302.10562v5`); DOI: https://doi.org/10.1016/j.jclepro.2024.141955
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source article. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Limitations

- **Formalized under standard Lean axioms**: Complete mathematical models, feasibility/optimality predicates, convexity/concavity identities, Frank–Wolfe attainment, first-order KKT necessity and sufficiency, bi-level ↔ MPEC and centralized ↔ bi-level equivalences, uniqueness of equilibrium nodal demand and inverse-demand prices, uncongested network-wide nodal price equalization, carbon-tax shutdown and stability, comparative statics for expansion budgets, carbon taxes, and fractional/percentage VRE incentives, discrete enumeration lower-bound theory, and structural parameter verification for the Sections 4–5 setups (`arXiv:2302.10562v5`, Sections 2–5 and Appendices A, C, and D). Five mathematical discrepancies in the `arXiv:2302.10562v5` equations are amended in the main modules and refuted on `IsStandingParams` instances in `Errata.lean`.
- **Out of scope**: The external Julia / `BilevelJuMP.jl` / Gurobi / CPLEX numerical solver computations and external datasets (`[belyak_ill_2022, belyak_nor_2022]`) reported in Sections 4–5 are computational experiments not embedded in `main.tex` and are not re-executed in Lean.

## Module Architecture

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2302_10562/` | Public re-export umbrella for all 7 modules. |
| `MarketParams.lean` | 20-field `MarketParams`, `TransmPlan`, `MarketVars`, `MarketDuals` (`AddCommGroup`, `Module ℝ`), policy transformations (`applyVREIncentive`, `applyVREIncentivePct`, `withCarbonTax`, `withBudgets`), `SimpleGraph` line topology (`installedLineGraph`, `expandedLineGraph`), `netOutflow` divergence theorem, demand surplus, welfare objectives (`lowerWelfare`, `centralWelfare`, `upperWelfare`), standing predicates, and `Fin 3` witnesses. |
| `CentralPlanning.lean` | Section 2.1 centralized constraints and `IsCentralOptimal`, conservation `totalDemand_eq_totalGen_of_isLowerFeasible`, polyhedrality & convexity (`convex_isCentralFeasible`), Frank–Wolfe attainment (`exists_isLowerMax_of_feasible`, `exists_isCentralOptimal`), budget monotonicity, carbon-tax suppression bound, and `Fin 2` expansion-gain witness. |
| `LowerLevelKKT.lean` | Lower-level optimality `IsLowerOptimal`, amended first-order KKT predicates (`IsDualNonneg`, `IsLowerCompSlack`, `IsLowerStat`, `IsLowerKKT`), ramping telescoping (`sum_ramp_telescoping`), and direct KKT sufficiency (`IsLowerKKT.isLowerOptimal`). |
| `LowerLevelQP.lean` | Polyhedral QP embedding (`lowerA`, `lowerB`, `lowerE`), first-order KKT necessity (`exists_isLowerKKT_of_isLowerOptimal`), and exact KKT equivalence (`isLowerOptimal_iff_exists_isLowerKKT`). |
| `BilevelMPEC.lean` | Bi-level and MPEC predicates (`IsBilevelFeasible`, `IsBilevelOptimal`, `IsMPECFeasible`, `IsMPECOptimal`), exact equivalences (`isBilevelOptimal_iff_exists_isMPECOptimal`, `isCentralOptimal_iff_isBilevelOptimal`), uniqueness of equilibrium demand and prices, existence (`exists_isBilevelOptimal`, `exists_isMPECOptimal`), nodal clearing & uncongested equalization, carbon-tax shutdown (`convGen_eq_zero_of_carbonTax_gt_intercept`), carbon-tax stability, budget monotonicity, and `Fin 2` witness. |
| `PolicyAndExperiments.lean` | Connected-network uncongested uniform nodal pricing (`invDemandPrice_eq_of_expandedLineGraph_connected_uncongested`), fractional/percentage VRE incentive comparative statics (`upperWelfare_le_of_vreIncentive_mono`, `upperWelfare_le_of_vreIncentivePct_mono`, `sum_vreIncentive_diff_vreExp_le`), carbon-tax comparative statics (`upperWelfare_le_of_carbonTax_anti`, `sum_prob_carbonTax_diff_convGen_antitone_bilevel`, `expectedConvGen_le_of_uniform_carbonTax_lt`), discrete grid lower bound (`upperWelfare_grid_le_isBilevelOptimal`), `4^10 = 1,048,576` Nordic grid cardinality (`card_nordicDiscreteGrid`), Nordic cluster weights (`isProbDist_nordicClusterWeights`), Nordic $\mathrm{CO}_2$ emission factors and per-ton carbon tax scaling (`nordicEmissionFactors`, `nordicCarbonTax`), and three-node setup (`illustrativeThreeNodeParams_standing_and_optima`). |
| `Errata.lean` | `IsStandingParams` bundle and five compiling Lean counterexamples demonstrating the literal Section 2.3 objective and Section 3 KKT equations (`erratum1`–`erratum5`). |

## Source Correspondence Table

| Source location (`main.tex`) | Lean declaration(s) (`Papers.arxiv_2302_10562.*`) | Summary |
|:--- |:--- |:--- |
| Sec. 2.1 (`\label{section: centralised_market}`, ll. 271–330) | `MarketParams`, `TransmPlan`, `MarketVars`, `centralWelfare`, `IsUpperFeasible`, `IsLowerFeasible`, `IsCentralFeasible`, `IsCentralOptimal`, `applyVREIncentive`, `applyVREIncentivePct`, `withCarbonTax`, `withBudgets` | Centralized objective `\eqref{slm: objective}`, constraints `\eqref{slm: lines_invest_primal_feas_1}`–`\eqref{slm: flow_primal_feas}`, and policy parameterizations (`1 - {INC}_n / 100`, $D^e$, budgets). |
| Sec. 2.1, polyhedral structure & attainment | `convex_isUpperFeasible`, `convex_isLowerFeasible`, `convex_isCentralFeasible`, `exists_isLowerMax_of_feasible`, `exists_isCentralOptimal`, `totalDemand_eq_totalGen_of_isLowerFeasible` | Convexity, demand-generation balance, and global existence via Frank–Wolfe attainment. |
| Sec. 2.2 (`\eqref{llm: objective}`, ll. 332–346) | `lowerWelfare`, `IsLowerOptimal`, `exists_isLowerOptimal` | Lower-level perfectly competitive power market operations problem. |
| Sec. 2.3 (amended `\eqref{ulm: objective}`, ll. 349–361) | `upperWelfare`, `upperWelfare_eq_centralWelfare`, `IsBilevelFeasible`, `IsBilevelOptimal`, `isCentralOptimal_iff_isBilevelOptimal` | Upper-level transmission planning problem and exact equivalence with centralized planning (Note 1). |
| Sec. 3 (`\label{sec: mppdc}`, ll. 363–399) | `MarketDuals`, `IsDualNonneg`, `IsLowerCompSlack`, `IsLowerStat`, `IsLowerKKT`, `IsLowerKKT.isLowerOptimal`, `exists_isLowerKKT_of_isLowerOptimal`, `isLowerOptimal_iff_exists_isLowerKKT`, `IsMPECFeasible`, `IsMPECOptimal`, `isBilevelOptimal_iff_exists_isMPECOptimal` | Amended lower-level KKT necessity and sufficiency, and exact equivalence between bi-level optimization and single-level MPEC `\eqref{bi_level_formulation}` (Notes 2–5). |
| Sec. 2–3, equilibrium uniqueness & pricing | `demand_eq_of_isLowerOptimal`, `invDemandPrice_eq_of_isLowerOptimal`, `demand_eq_of_isBilevelOptimal`, `invDemandPrice_eq_of_isBilevelOptimal`, `invDemandPrice_eq_theta_div_of_isLowerKKT_of_demand_pos`, `invDemandPrice_eq_of_uncongested_lt_of_isLowerKKT`, `invDemandPrice_eq_of_expandedLineGraph_connected_uncongested` | Strict quadratic surplus uniqueness of nodal demand and prices, nodal clearing, and uncongested uniform pricing. |
| Sec. 4, `Table 1`, `Figure 1` (ll. 402–461) | `illustrativeThreeNodeParams`, `illustrativeThreeNodeParams_standing_and_optima`, `exists_central_optimal_and_expansion_gain_fin2`, `exists_bilevel_mpec_optimal_witness_fin2` | Illustrative three-node setup and concrete `Fin 2` witnesses with positive expansion, flows, and MPEC optimality. |
| Sec. 4.2–4.4 (ll. 476–594) | `centralWelfare_le_of_budget_mono`, `upperWelfare_le_of_budget_mono`, `upperWelfare_le_of_vreIncentive_mono`, `upperWelfare_le_of_vreIncentivePct_mono`, `sum_vreIncentive_diff_vreExp_le`, `convGen_eq_zero_of_carbonTax_gt_intercept`, `optimal_stable_above_zero_convGen_carbonTax`, `upperWelfare_le_of_carbonTax_anti`, `expectedConvGen_le_of_uniform_carbonTax_lt` | Budget monotonicity, VRE subsidy welfare/investment comparative statics, carbon-tax shutdown threshold, and carbon-tax comparative statics. |
| Sec. 5 & Apps. A, D (`Table 3`, ll. 597–643, 758–786, 1001–1012) | `upperWelfare_grid_le_isBilevelOptimal`, `UpperEdgeIdx`, `symmetricPlanOfEdges`, `card_upperEdgeIdx_fin5`, `card_nordicDiscreteGrid`, `nordicClusterWeights`, `isProbDist_nordicClusterWeights`, `nordicEmissionFactors`, `nordicCarbonTax` | Discrete upper-level grid lower bound, $4^{10} = 1{,}048{,}576$ enumeration count, Nordic scenario cluster probability distribution, and `v5` per-ton $\mathrm{CO}_2$ carbon-tax parametrization. |
| App. C (`\label{appendix: list of nomenclature}`, ll. 838–997) | `MarketParams`, `TransmPlan`, `MarketVars`, `MarketDuals`, `Errata.lean` | Full nomenclature coverage (with `lamDemand` added for $q_{s,t,n} \ge 0$). |
