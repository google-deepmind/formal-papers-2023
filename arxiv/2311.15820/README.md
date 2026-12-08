# Meeting Energy Needs by Balancing Cost and Sustainability through Linear Programming

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the linear programming models, primal–dual optimality certificates,
feasibility thresholds, polyhedral extreme-point characterizations, and parametric sensitivity
theorems of Daria Soboleva, Alice Hoover, and Melinda Koelling (`arXiv:2311.15820v1`).

## Formalization Notes

The notes below record four mathematical statement and parameter discrepancies encountered while
formalizing Daria Soboleva, Alice Hoover, and Melinda Koelling, *"Meeting Energy Needs by
Balancing Cost and Sustainability through Linear Programming"* (`arXiv:2311.15820v1`, compiled
from `main.tex`). In each case, both the exact behavior of the printed formulation and the
amended statement capturing the paper's intended optimization conclusion are formalized in
`namespace Papers.arxiv_2311_15820`.

---

### 1. Mandatory SMR Lower Bound vs. Zero-Nuclear Optimality (Section 7.2–7.3)

- **Compiled source location (`arXiv:2311.15820v1`)**: `main.tex`, Section 7.2, Inequality (39)
  (line 721: $2{,}628{,}000 \le x_3$) and Section 7.3 (line 728: *"First, we ran the linear
  program as it is shown in the subsection 7.2. Given these constraints, the result that minimized
  the objective function was the same as in section 6.2. In other words, the program suggests to
  only use wind and solar systems to cover the energy needs."*).
- **Note**: Subsection 7.1.1 motivates the threshold $2{,}628{,}000$ MWh
  conditionally (*"If we choose to use nuclear power, the smallest unit of system we can
  construct is one reactor"*), but Subsection 7.2 encodes it as the unconditional linear
  constraint $2{,}628{,}000 \le x_3$. Under that unconditional constraint, $x_3 = 0$ is
  infeasible, and the unique primal optimal solution of Subsection 7.2 as printed has
  $x_3^* = 2{,}628{,}000 > 0$ and optimal cost $\frac{2{,}564{,}006{,}797{,}499{,}600}{1{,}973{,}661}
  \approx 1{,}299{,}112{,}054.96$ USD, strictly above the Section 6 wind–solar minimum
  $\frac{2{,}287{,}088{,}995{,}700{,}000}{1{,}973{,}661} \approx 1{,}158{,}805{,}385.37$ USD.
- **Lean counterexample and amended theorems (`Papers.arxiv_2311_15820.NuclearGeothermalModels`)**:
  - `model7Printed_nuclear_pos` and `isIneqPrimalOptimal_model7Printed_iff` prove that every
    feasible vector of the printed Subsection 7.2 linear program satisfies $2{,}628{,}000 \le x_3$
    ($x_3 \ne 0$) and that its unique optimum is `model7PrintedOpt`, with strict cost increase
    verified in `diurnal_clean_models_cost_hierarchy` (`SensitivityModels.lean`).
  - `isIneqPrimalOptimal_model7Relaxed_iff` and `model7Disjunctive_optimal_iff` prove that under
    either the optional-nuclear bound $0 \le x_3$ or the semi-continuous disjunctive reactor
    constraint $x_3 = 0 \lor 2{,}628{,}000 \le x_3$, the unique global minimizer at the baseline
    land limit $S = 50{,}589{,}860{,}000$ is `model7RelaxedOpt` with $x_3^* = 0$, matching
    `model6Opt` (`model7RelaxedOpt_eq_snoc_model6Opt`).

---

### 2. Printed Objective Coefficients vs. Levelized Costs in the Geothermal Model (Section 8.2–8.3)

- **Compiled source location (`arXiv:2311.15820v1`)**: `main.tex`, Section 8.2, Equation (41)
  (line 807: $C(x_1, x_2, x_4) = 73.7 x_1 + 55.8 x_2 + 39.61 x_4$) versus Table 1 (lines 81–84:
  `37.80` wind, `58.62` solar, `39.61` geothermal), Abstract (line 28), Section 8.3, Table 12
  (lines 849–871), and Section 9 (lines 911–913).
- **Note**: Under the objective $73.7 x_1 + 55.8 x_2 + 39.61 x_4$ printed on
  line 807 subject to Inequalities (42)–(47),
  geothermal energy strictly dominates wind and solar at the binding evening demand constraint
  ($0.21 x_4 \ge 6{,}006{,}000 \implies x_4 \ge 28{,}600{,}000$, which already satisfies morning
  and daytime demand on its own). Consequently, the unique optimal solution of the printed
  Section 8.2 linear program is exclusively geothermal, $(x_1, x_2, x_4) = (0, 0, 28{,}600{,}000)$
  with cost $1{,}132{,}846{,}000$ USD, rather than a positive combination of wind and geothermal.
  By contrast, Table 12 evaluates the wind objective row as
  $37.80 \times 5{,}695{,}821 \approx 215{,}302{,}048$ USD, confirming that the intended objective
  retains Table 1's levelized cost coefficients $(37.80, 58.62, 39.61)$.
- **Lean counterexample and amended theorems (`Papers.arxiv_2311_15820.NuclearGeothermalModels`)**:
  - `isIneqPrimalOptimal_model8Printed_iff` proves that `model8PrintedOpt = (0, 0, 28600000)` is
    the unique primal optimal solution under `model8PrintedCost = (73.7, 55.8, 39.61)`, so no
    optimal solution of the printed objective has positive wind generation.
  - `isIneqPrimalOptimal_model8_iff`, `model8Opt_mix_properties`, and
    `model8Opt_comparison_model7RelaxedOpt` (together with `isIneqPrimalOptimal_model8EveningProse_iff`
    for the unrounded `0.2083` evening coefficient) prove that under Table 1's levelized cost
    vector `model8Cost = (37.80, 58.62, 39.61)`, the unique primal optimal solution is
    `model8Opt = (9307200000 / 1741, 0, 38907608000 / 1741)`, using a strictly positive
    combination of wind and geothermal with zero solar and achieving the lowest total cost
    ($\frac{1{,}892{,}942{,}512{,}880}{1{,}741} \approx 1{,}087{,}273{,}126.30$ USD) among all
    diurnal models.

---

### 3. Corner Points `A` and `C` vs. the Capital Budget Constraint (Appendix A.1–A.2)

- **Compiled source location (`arXiv:2311.15820v1`)**: `main.tex`, Appendix A.1 (line 973:
  *"The constraints will be the same as in the previous model: (23, 24, 25, 26, 27, 28)"*,
  corresponding to Equations (24)–(29)) and Appendix A.2 (lines 989–1025: listing corner points
  $A = (21{,}812{,}415,\; 77{,}102{,}051)$, $B = (24{,}862{,}479,\; 3{,}900{,}512)$,
  $C = (45{,}223{,}754,\; 74{,}516{,}399)$, and $D = (47{,}475{,}469,\; 0)$).
- **Note**: Under the capital budget constraint Inequality (28)
  ($27.45 x_1 + 39.12 x_2 \le 2 \times 10^9$) cited on line 973, neither $A$
  ($27.45 x_1 + 39.12 x_2 = 3{,}614{,}983{,}026.87 > 2 \times 10^9$) nor $C$
  ($27.45 x_1 + 39.12 x_2 = 4{,}156{,}473{,}576.18 > 2 \times 10^9$, which also exceeds the
  shared land-space constraint Inequality (29)) belongs to the feasible region (point $A$
  instead lies near the intersection of evening demand and the unbudgeted
  $3.578 \times 10^{12}$ g $\mathrm{CO}_2$ emissions line). The feasible polyhedron of
  Inequalities (24)–(29) is a compact convex pentagon with five extreme points.
- **Lean counterexample and amended theorems (`Papers.arxiv_2311_15820.SensitivityModels`)**:
  - `not_isIneqPrimalFeasible_appendixAPointA` and `not_isIneqPrimalFeasible_appendixAPointC`
    prove that `appendixAPointA` and `appendixAPointC` are infeasible for `(model6Matrix, model6Rhs)`
    (and `not_isIneqPrimalFeasible_unbudgeted_appendixAPointC` shows `C` remains infeasible even
    without the budget constraint).
  - `extremePoints_model6Feasible_eq` characterizes the exact five-element set of extreme points
    of `{x | IsIneqPrimalFeasible model6Matrix model6Rhs x}`, and `isIneqPrimalOptimal_modelAOm_iff`
    together with `isIneqPrimalOptimal_modelAUnbudgeted_om_iff` proves that both the full LCOE
    objective `(37.80, 58.62)` and the operation-and-maintenance objective `(10.35, 19.51)` attain
    their unique global minimum at `model6Opt`, whether the capital budget constraint is included
    or omitted.

---

### 4. Parameter Synchronization Between Displayed Inequalities and Numerical Tables (Sections 4–7)

- **Compiled source location (`arXiv:2311.15820v1`)**: `main.tex`, Section 4.3 (Table 6),
  Section 5.4 (line 555: *"less than 5% of our upper limit"*), Section 6.2 (line 648:
  *"decreased by over $\$150$ million"*), and Section 7.3 (Inequality (40), line 734 vs. Table 11,
  lines 754–756).
- **Parameter synchronization note**: Several numerical result tables reflect an earlier script
  parameterization using wind diurnal shares `(0.38, 0.3769, 0.24)` and direct turbine footprint
  `7.46` $\mathrm{ft}^2/\mathrm{MWh}$ rather than total project-site area `1065.6`
  $\mathrm{ft}^2/\mathrm{MWh}$. In particular:
  1. In Section 7.3, Table 11 reports
     `table9Vec = (25821247, 2190438, 2628000)` with wind space `192,626,502` $\mathrm{ft}^2$
     ($\approx 7.46 \times 25{,}821{,}247$); under printed Inequality (40)
     with coefficient `1065.6` and offset `10,279,088`,
     `table9Vec` requires $25{,}869{,}480{,}318.2 > 205{,}898{,}600$ $\mathrm{ft}^2$ and is
     infeasible, whereas the printed reduced-space LP has unique optimal solution
     `model7ReducedOpt = (58159345020000 / 27872839, 0, 729144456652800 / 27872839)`.
  2. In Section 5.4, optimal emissions at `model5Opt` equal $\frac{27{,}897{,}549{,}222{,}360}{151}$
     g $\mathrm{CO}_2$, which is $\approx 5.164\%$ (strictly between $5\%$ and $5.2\%$, rather
     than $< 5\%$) of the $3.578 \times 10^{12}$ g $\mathrm{CO}_2$ bound (`10^12` written without
     braces in raw TeX on lines 501 and 824).
  3. In Section 6.2, the exact optimal objective reduction from Section 5 to Section 6 is
     $\frac{221{,}319{,}681{,}195{,}278{,}342}{1{,}490{,}114{,}055} \approx 148{,}525{,}329.62$
     USD (strictly between $\$148$ million and $\$150$ million; `$140,929,973` in Tables 9–10).
  4. In Section 4.3, Table 6 displays integer-truncated dollar figures for pure-wind capital cost
     (`703,298,069` for $27.45 \times 25{,}621{,}059 = 703{,}298{,}069.55 = 14{,}065{,}961{,}391 / 20$)
     and objective cost (`968,476,030` for
     $37.80 \times 25{,}621{,}059 = 968{,}476{,}030.20 = 4{,}842{,}380{,}151 / 5$), and reports
     direct turbine footprint space (`191,133,100` $\mathrm{ft}^2$ via `7.46`
     $\mathrm{ft}^2/\mathrm{MWh}$) whereas Inequality (3) bounds total wind project site area via
     `1065.6` $\mathrm{ft}^2/\mathrm{MWh}$.
- **Lean counterexamples and exact bounds (`BaselineModels.lean`, `TimeOfDayModels.lean`, `NuclearGeothermalModels.lean`)**:
  - `table9Vec_not_feasible_model7Reduced`, `table9Vec_direct_footprint_bounds`, and
    `isIneqPrimalOptimal_model7Reduced_iff` formalize both the infeasibility of `table9Vec` under
    `1065.6`, its feasibility under the `7.46` direct-footprint bound, and the exact optimum
    `model7ReducedOpt` of the printed reduced-space LP.
  - `model5Opt_emissions_bounds` and `model6_cost_saving_bounds` establish the exact rational
    values and tight numerical enclosures for Section 5 emissions and Section 6 cost savings.
  - `natFloor_model4Opt_capital`, `natFloor_model4Opt_cost`, and
    `natFloor_model4Opt_direct_footprint` verify the integer-truncated Table 6 values against the
    exact rational values at `model4Opt`.

## Source & Attribution

- **Title**: *Meeting Energy Needs by Balancing Cost and Sustainability through Linear Programming*
- **Author(s)**: Daria Soboleva, Alice Hoover, Melinda Koelling
- **Copyright**: Copyright © 2023 Daria Soboleva, Alice Hoover, Melinda Koelling (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.15820 (`arXiv:2311.15820v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All definitions, lemmas, and theorems are formalized in `namespace Papers.arxiv_2311_15820` and
verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), without
external axiomatized pillars or unproven hypotheses. Each optimization problem in
`arXiv:2311.15820v1` is modeled on real vector and matrix carriers (`Fin n → ℝ`,
`Matrix (Fin m) (Fin n) ℝ`) using `LinearProgramming.IsIneqPrimalFeasible`,
`LinearProgramming.IsIneqPrimalOptimal`, `LinearProgramming.IsIneqDualFeasible`,
`LinearProgramming.IsIneqDualOptimal`, `TauCeti.polyhedron`, `TauCeti.IsConvexPolyhedron`, and
`Set.extremePoints`.

Four minor statement and parameter-synchronization discrepancies in `arXiv:2311.15820v1` are
documented in `## Formalization Notes`; for each one, the formalization proves both the exact mathematical
behavior of the printed equations and the sharp amended statement corresponding to the paper's
intended model. Qualitative background prose (historical context, Python/PuLP software notes, and
material-recycling commentary in Sections 1, 2, A.3, and C) contains no mathematical theorems.

## Section-to-Module Mapping

| Source section (`arXiv:2311.15820v1`) | Lean module | Main formalized results |
|:--- |:--- |:--- |
| Section 3 | `Papers/arxiv_2311_15820/BaselineModels.lean` | Six-source cost minimization (`isIneqPrimalOptimal_model3_iff`, `sInf_model3_eq`): unique optimality of natural-gas-only generation `gasOnlyPlan E` for all `0 ≤ E`, plus lifecycle emissions comparisons (`table2CleanEmissions_lt_naturalGas`). |
| Section 4 | `Papers/arxiv_2311_15820/BaselineModels.lean` | Annual wind–solar LP (`isIneqPrimalOptimal_model4_iff`, `sInf_model4_eq`): unique pure-wind optimum `model4Opt = ![25621059, 0]`, land-area floor derivations, minimum capital-budget feasibility threshold `14065961391 / 20` USD (`exists_isIneqPrimalFeasible_model4WithBudget_iff`, geothermal exception `geothermal_capital_lt_wind_min_budget`), and project-wide clean-emissions minimum `127336663230` g $\mathrm{CO}_2$ (`four_source_emissions_ge_min_of_demand`). |
| Section 5 | `Papers/arxiv_2311_15820/TimeOfDayModels.lean` | Three-period diurnal wind–solar LP with rooftop cap (`isIneqPrimalOptimal_model5_iff`, `sInf_model5_eq`): unique mixed wind–solar optimum `model5Opt = ![5141640588 / 151, 344900]` with active rooftop solar cap, strict overproduction, and invariance under Table 7 diurnal percentages (`isIneqPrimalOptimal_model5Table5_iff`). |
| Section 6 | `Papers/arxiv_2311_15820/TimeOfDayModels.lean` | Shared ground-plus-rooftop wind–solar LP (`isIneqPrimalOptimal_model6_iff`, `sInf_model6_eq`): unique optimum `model6Opt = ![143803955000000 / 5920983, 24317255000000 / 5920983]`, invariance under `344,900` rooftop offset, over tenfold solar increase, reduced wind and annual overproduction, persistent early-morning overproduction, and exact cost savings (`model6_cost_saving_eq`). |
| Section 7 | `Papers/arxiv_2311_15820/NuclearGeothermalModels.lean` | Nuclear three-source LPs: printed mandatory-reactor optimum (`isIneqPrimalOptimal_model7Printed_iff`), optional and semi-continuous disjunctive SMR optima recovering `x₃* = 0` (`isIneqPrimalOptimal_model7Relaxed_iff`, `model7Disjunctive_optimal_iff`), zero-nuclear infeasibility and unique optimum `model7ReducedOpt` at reduced space `S = 205,898,600` (`model7Reduced_infeasible_of_nuclear_zero`, `isIneqPrimalOptimal_model7Reduced_iff`), and full parametric space sensitivity `model7ParamOpt S` across all `0 ≤ S` (`isIneqPrimalOptimal_model7Param_iff`, `monotoneOn_model7ParamOpt_wind`, `monotoneOn_model7ParamOpt_solar`, `strictAntiOn_model7ParamOpt_nuclear`). |
| Section 8 | `Papers/arxiv_2311_15820/NuclearGeothermalModels.lean` | Geothermal three-source LPs: printed-coefficient pure-geothermal optimum (`isIneqPrimalOptimal_model8Printed_iff`) and Table 1 levelized-cost unique optimum `model8Opt = ![9307200000 / 1741, 0, 38907608000 / 1741]` (`isIneqPrimalOptimal_model8_iff`, `sInf_model8_eq`, plus unrounded `0.2083` evening variant) achieving a positive wind–geothermal mix with zero solar and lowest diurnal cost. |
| Section 9 & Appendices A–B | `Papers/arxiv_2311_15820/SensitivityModels.lean` | Krein–Milman extreme-point attainment on bounded LP polyhedra (`exists_mem_extremePoints_isIneqPrimalOptimal_of_bddAbove`), exact five-vertex characterization `extremePoints_model6Feasible_eq`, O&M objective invariance (`isIneqPrimalOptimal_modelAOm_iff`, `isIneqPrimalOptimal_modelAUnbudgeted_om_iff`), emissions-minimization pure-wind and tight-space wind–nuclear optima (`isIneqPrimalOptimal_modelB_iff`, `isIneqPrimalOptimal_model7Reduced_emissions_iff`), and cross-model cost, overproduction, and emissions trade-off synthesis (`diurnal_clean_models_cost_hierarchy`, `geothermal_overproduction_and_emissions_tradeoff`). |
| Paper umbrella | `Papers/arxiv_2311_15820/` | Re-exports all four modules under `Papers.arxiv_2311_15820`. |
