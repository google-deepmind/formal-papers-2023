# Multi-Objective Near-Optimal Necessary Conditions for Multi-Sectoral Planning

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical methodology, algorithms, multi-sectoral linear
programming formulation, and analytical benchmarks of `arXiv:2302.12654` under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record statement discrepancies identified while formalizing Antoine Dubois, Jonathan
Dumas, Paolo Thiran, Gauthier Limpens, and Damien Ernst, *"Multi-objective near-optimal necessary
conditions for multi-sectoral planning"*, `arXiv:2302.12654` (2023-02-24), together with compiling
counterexamples on the paper's canonical carriers and the sharp amended statements proved under
standard Lean axioms.

---

### 1. Appendix A (, `main.tex` lines 1706–1718): Extreme-Point Formula for the Two-Objective $\boldsymbol{\epsilon}$-Optimal Space

- **Source location**: `main.tex`, Appendix A, subsection
  *"Two-dimensional epsilon-optimal space"*, lines 1706–1718 (`arXiv:2302.12654`).
- **Source statement**: For $\mathcal{X} = \mathbb{R}_+$, $f_1(x) = 10(2x - 0.75)^2 + 2$,
  $f_2(x) = 10(x - 0.75)^2 + 1.5$, Pareto front $\mathcal{P}_{\mathcal{X}} = [0.375, 0.75]$, and
  suboptimality vector $\boldsymbol{\epsilon} = (\epsilon_1, \epsilon_2) = (0.25, 0.6)$, the text
  states that the lower and upper bounds of the full multi-objective $\boldsymbol{\epsilon}$-optimal
  space $\mathcal{X}^{\boldsymbol{\epsilon}}$ can be computed solely from the individual optima
  $x_1^\star = 0.375$ and $x_2^\star = 0.75$ by taking the preimages of
  $(1 + \epsilon_1) f_1(x_1^\star) = 2.5$ (giving $\{0.263, 0.487\}$) and
  $(1 + \epsilon_2) f_2(x_2^\star) = 2.4$ (giving $\{0.45, 1.05\}$), concluding that
  $\mathcal{X}^{\boldsymbol{\epsilon}} = [0.263, 1.05]$ (exact form
  $[3/8 - \sqrt{1/20}/2,\; 21/20]$).
- **Note**: By Definition `\ref{equ:epsilon-space-multi-criteria-def2}`
  (`main.tex` lines 638–648), a decision $x \in \mathcal{X}$ belongs to
  $\mathcal{X}^{\boldsymbol{\epsilon}}$ if and only if there exists a *single* Pareto-efficient
  reference point $\hat{x} \in \mathcal{P}_{\mathcal{X}} = [3/8, 3/4]$ satisfying *both*
  $f_1(x) \le (1 + \epsilon_1) f_1(\hat{x})$ and $f_2(x) \le (1 + \epsilon_2) f_2(\hat{x})$
  simultaneously. Evaluating the two single-objective preimages independently at the extreme points
  $x_1^\star$ and $x_2^\star$ disagrees with $\mathcal{X}^{\boldsymbol{\epsilon}}$ at both ends:
  1. **Upper endpoint ($1.05 \notin \mathcal{X}^{\boldsymbol{\epsilon}}$)**: For every
     $\hat{x} \in [3/8, 3/4]$, $f_1(\hat{x}) \le f_1(3/4) = 61/8$, so
     $(1 + \epsilon_1) f_1(\hat{x}) \le (5/4)(61/8) = 305/32 = 9.53125$. Every
     $x \in \mathcal{X}^{\boldsymbol{\epsilon}}$ must therefore satisfy $f_1(x) \le 305/32$, which
     bounds $x \le 3/8 + \sqrt{241/320}/2 \approx 0.80891$. At $x = 21/20 = 1.05$, the second
     constraint $f_2(1.05) = 2.4 = (1 + \epsilon_2) f_2(3/4)$ holds, but
     $f_1(1.05) = 809/40 = 20.225 > 305/32$, so no $\hat{x} \in \mathcal{P}_{\mathcal{X}}$ can
     witness $1.05 \in \mathcal{X}^{\boldsymbol{\epsilon}}$.
  2. **Lower endpoint ($0.25 \in \mathcal{X}^{\boldsymbol{\epsilon}}$, below $0.263$)**: At
     $\hat{x} = x_1^\star = 3/8$, the second objective constraint
     $f_2(x) \le (8/5) f_2(3/8) = 93/20 = 4.65$ has slack at
     $x = 3/8 - \sqrt{1/20}/2 \approx 0.2632$ (where $f_2(x) \approx 3.87 < 4.65$). Moving $\hat{x}$
     slightly into the interior of $[3/8, 3/4]$ increases $(1 + \epsilon_1) f_1(\hat{x})$ before
     $(1 + \epsilon_2) f_2(\hat{x})$ binds: at $\hat{x} = 17/40 = 0.425 \in [3/8, 3/4]$, the point
     $x = 1/4 = 0.25 < 0.263 < 3/8 - \sqrt{1/20}/2$ satisfies
     $f_1(1/4) = 21/8 = (5/4) f_1(17/40)$ and $f_2(1/4) = 4 \le 409/100 = (8/5) f_2(17/40)$, so
     $1/4 \in \mathcal{X}^{\boldsymbol{\epsilon}}$.
- **Lean counterexamples**:
  - `Papers.arxiv_2302_12654.twenty_one_twentieths_notMem_multiEpsOptimalSpace`
    (`Papers/arxiv_2302_12654/QuadraticExample.lean`): proves both $21/20 \notin
    \mathcal{X}^{\boldsymbol{\epsilon}}$ and $81/100 \notin \mathcal{X}^{\boldsymbol{\epsilon}}$.
  - `Papers.arxiv_2302_12654.one_fourth_mem_multiEpsOptimalSpace`
    (`Papers/arxiv_2302_12654/QuadraticExample.lean`): proves $1/4 \in
    \mathcal{X}^{\boldsymbol{\epsilon}}$ and $1/4 < 3/8 - \sqrt{1/20}/2$.
  - `Papers.arxiv_2302_12654.multiEpsOptimalSpace_quadBiObj_ne_extremeShortcut`
    (`Papers/arxiv_2302_12654/QuadraticExample.lean`): proves neither inclusion holds between
    $\mathcal{X}^{\boldsymbol{\epsilon}}$ and $[3/8 - \sqrt{1/20}/2,\; 21/20]$.
- **Sharp amended statement**:
  - `Papers.arxiv_2302_12654.multiEpsOptimalSpace_quadBiObj_eq_Icc`,
    `Papers.arxiv_2302_12654.quadMin_bounds`, `Papers.arxiv_2302_12654.quadMax_bounds`, and
    `Papers.arxiv_2302_12654.existsUnique_coupled_active_pareto_at_quadMin`
    (`Papers/arxiv_2302_12654/QuadraticExample.lean`): prove
    $\mathcal{X}^{\boldsymbol{\epsilon}} = [\mathrm{quadMin}, \mathrm{quadMax}]$ where
    $\mathrm{quadMax} = 3/8 + \sqrt{241/320}/2 \in (0.8089, 0.809)$ is attained at $\hat{x} = 3/4$
    and $\mathrm{quadMin} \in (0.246, 0.247)$ is determined by the unique interior Pareto point
    $\hat{x}_{\min} \in (3/8, 3/4)$ satisfying both $f_1(\mathrm{quadMin}) = (5/4) f_1(\hat{x}_{\min})$
    and $f_2(\mathrm{quadMin}) = (8/5) f_2(\hat{x}_{\min})$.

---

### 2. Section 3.5 (, `main.tex` lines 1119 & 1134): Inline Relative $\epsilon$-Constraint Formula and Active Parameter Interval

- **Source location**: `main.tex`, Section 3.5 (*"Pareto front"*),
  lines 1119–1135 (`arXiv:2302.12654`).
- **Source statement**: Line 1119 introduces the modified $\epsilon$-constraint problem in prose
  with the inequality $C_{\mathrm{tot}} \le \epsilon(1 + C^\star_{\mathrm{tot}})$ before displaying
  Equation `\ref{equ:results-method-epsilon-constraint}` (line 1124) as
  $C_{\mathrm{tot}} \le (1 + \epsilon) C^\star_{\mathrm{tot}}$, and line 1134 states that to obtain
  points over the Pareto front, the problem is solved for $\epsilon \in
  ]0, C^e_{\mathrm{tot}} / C^\star_{\mathrm{tot}}[$ where $C^e_{\mathrm{tot}}$ is the system cost
  at the $E_{\mathrm{in}}$ optimum and $C^\star_{\mathrm{tot}}$ is the optimal cost.
- **Note**:
  1. For small relative tolerances $\epsilon \in (0, 1)$ (such as the $1\%$, $5\%$, and $10\%$
     examples on line 1132 or the $0.25\%$–$7.5\%$ grid in Section 4.2, line 1453) and optimal cost
     $C^\star_{\mathrm{tot}} = 52.8 > 1$, the inline prose expression
     $\epsilon(1 + C^\star_{\mathrm{tot}})$ is strictly smaller than $C^\star_{\mathrm{tot}}$
     (for $\epsilon = 0.05$, $0.05 \times 53.8 = 2.69 < 52.8$), rendering the problem infeasible;
     the displayed Equation `\ref{equ:results-method-epsilon-constraint}`
     ($C_{\mathrm{tot}} \le (1 + \epsilon) C^\star_{\mathrm{tot}}$) is the intended constraint.
  2. For $C^\star_{\mathrm{tot}} > 0$, a feasible solution $x$ satisfies
     $C_{\mathrm{tot}}(x) \le (1 + \epsilon) C^\star_{\mathrm{tot}}$ if and only if its relative
     cost deviation satisfies $C_{\mathrm{tot}}(x) / C^\star_{\mathrm{tot}} - 1 \le \epsilon$ (as
     written in Figure 5's caption at line 1426 and Section 4.2 at line 1457). Consequently, as soon
     as $\epsilon \ge C^e_{\mathrm{tot}} / C^\star_{\mathrm{tot}} - 1$ (which equals
     $56.8 / 52.8 - 1 \approx 0.0758$, whereas the unshifted ratio is
     $C^e_{\mathrm{tot}} / C^\star_{\mathrm{tot}} \approx 1.0758$), the unconstrained
     $E_{\mathrm{in}}$ optimum is already feasible for Equation
     `\ref{equ:results-method-epsilon-constraint}`, so the cost constraint becomes redundant on the
     subinterval $[C^e_{\mathrm{tot}} / C^\star_{\mathrm{tot}} - 1,\;
     C^e_{\mathrm{tot}} / C^\star_{\mathrm{tot}})$ and non-unique minimizers of $E_{\mathrm{in}}$
     with higher cost need not be Pareto efficient.
- **Lean counterexample**:
  - `Papers.arxiv_2302_12654.relEpsConstraint_redundant_in_unshifted_interval_table3`
    (`Papers/arxiv_2302_12654/EnergyScopeModel.lean`): on a concrete linear program
    $A\mathbf{x} \ge \mathbf{b}$ whose individual optima match Table 3
    ($(C^\star_{\mathrm{tot}}, E_{\mathrm{in}}) = (52.8, 74)$ and
    $(C^e_{\mathrm{tot}}, E^\star_{\mathrm{in}}) = (56.8, 61)$), proves that at $\epsilon = 0.05$
    the inline set $\{x \in \mathcal{X} \mid C_{\mathrm{tot}}(x) \le \epsilon(1 + C^\star_{\mathrm{tot}})\}$
    is empty while `relEpsConstraintFeasible` is nonempty, and that at
    $\epsilon = 1/2 \in (0, C^e_{\mathrm{tot}} / C^\star_{\mathrm{tot}})$ (since
    $1/2 > C^e_{\mathrm{tot}} / C^\star_{\mathrm{tot}} - 1$), the feasible vector $(60, 61)$
    minimizes $E_{\mathrm{in}}$ subject to $C_{\mathrm{tot}} \le (1 + \epsilon) C^\star_{\mathrm{tot}}$
    without belonging to the Pareto front $\mathcal{P}_{\mathcal{X}}$.
- **Sharp amended statement**:
  - `Papers.arxiv_2302_12654.relEpsConstraintFeasible`,
    `Papers.arxiv_2302_12654.relEpsConstraintFeasible_eq_epsilonConstraintSet`,
    `Papers.arxiv_2302_12654.isEfficient_of_obj_unique_isMinOn_relEpsConstraint`,
    `Papers.arxiv_2302_12654.isEfficient_of_unique_isMinOn_relEpsConstraint`, and
    `Papers.arxiv_2302_12654.mem_relEpsConstraintFeasible_iff_rel_dev_le`
    (`Papers/arxiv_2302_12654/EnergyScopeModel.lean`): formalize displayed Equation
    `\ref{equ:results-method-epsilon-constraint}` ($C_{\mathrm{tot}}(x) \le (1 + \epsilon)
    C^\star_{\mathrm{tot}}$), bridge it to `Multiobjective.epsilonConstraintSet`, prove Pareto
    efficiency under unique or objective-unique minimization of $E_{\mathrm{in}}$, and prove the
    exact relative-deviation equivalence
    $x \in \mathrm{relEpsConstraintFeasible}\;\mathcal{X}\;C_{\mathrm{tot}}\;C^\star_{\mathrm{tot}}\;\epsilon
    \iff x \in \mathcal{X} \wedge C_{\mathrm{tot}}(x) / C^\star_{\mathrm{tot}} - 1 \le \epsilon$ for
    $C^\star_{\mathrm{tot}} > 0$.

## Source & Attribution

- **Title**: *Multi-objective near-optimal necessary conditions for multi-sectoral planning*
- **Author(s)**: Antoine Dubois, Jonathan Dumas, Paolo Thiran, Gauthier Limpens, Damien Ernst
- **Copyright**: Copyright © 2023 Antoine Dubois, Jonathan Dumas, Paolo Thiran, Gauthier Limpens, Damien Ernst (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.12654 (`arXiv:2302.12654v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All mathematical definitions, characterizations, algorithmic bounds, linear programming structures,
and analytical examples in `arXiv:2302.12654` are proved under standard Lean axioms, with no
imported megatheorems or unproven conjecture hypotheses:

- **Single-objective near-optimality and boolean condition spaces** (Section 2.1): global minimizer
  sets $\arg\min_{x \in \mathcal{X}} f(x)$ (`Optimization.argminOn`), single-objective
  $\epsilon$-optimal spaces $\mathcal{X}^\epsilon = \{x \in \mathcal{X} \mid f(x) \le
  (1 + \epsilon) f(x^\star)\}$, collapse to `Optimization.argminOn` at $\epsilon = 0$ and when
  $f(x^\star) = 0$, boolean conditions $\phi : \mathcal{X} \to \{0, 1\}$, truth spaces
  $\mathcal{I}_\phi$, implication indicators $\psi(\phi_1 \mid \phi_2)$, necessary and non-implied
  necessary conditions, the worked $[0, 1]$ threshold family on $\mathbb{R}$, two-condition
  Venn-diagram classification, constrained linear sums $\mathbf{d}^\top \mathbf{x} \ge c$ over
  `Optimization.IsBinaryVec` (for both $c \in \mathbb{R}$ and $c \in \mathbb{R}_+$), and
  Algorithm 1 uniqueness of the non-implied necessary condition $\phi_{\mathbf{d}}^{c^\star}$.
- **Multi-objective near-optimality, Pareto approximations, and Algorithm 2** (Section 2.2):
  objective images $\mathcal{Y} = \mathbf{f}(\mathcal{X})$, decision- and objective-space Pareto
  fronts $\mathcal{P}_{\mathcal{X}}$ and $\mathcal{P}_{\mathcal{Y}}$ (`Multiobjective.paretoSet`
  and `Multiobjective.paretoFront`), finite $m$-point approximate Pareto fronts
  $\mathcal{P}_{\mathcal{X}, m}$, weighted-sum (`Multiobjective.weightedObj`) and
  $\epsilon$-constraint (`Multiobjective.epsilonConstraintSet`) scalarization theorems,
  multi-criteria $\boldsymbol{\epsilon}$-optimal spaces $\mathcal{X}^{\boldsymbol{\epsilon}}$ and
  finite approximations $\mathcal{X}^{\boldsymbol{\epsilon}}_m$, multi-objective boolean condition
  sets $\Phi^{\mathcal{X}^{\boldsymbol{\epsilon}}}$, Algorithm 2 min-of-minima thresholds
  $\tilde{c} \ge c^\star$, monotone tightening under Pareto-subset refinement, and an explicit
  bi-objective counterexample showing that $\mathbf{d}^\top \mathbf{x} \ge \tilde{c}$ need not hold
  on $\mathcal{X}^{\boldsymbol{\epsilon}} \setminus \mathcal{X}^{\boldsymbol{\epsilon}}_m$.
- **EnergyScope TD multi-sectoral linear programming model and resource-group conditions**
  (Sections 3, 4, and Appendix B): unrestricted-inequality LP polyhedra $A\mathbf{x} \ge \mathbf{b}$
  (`LinearProgramming.IsUnrestrictedIneqPrimalFeasible`), typical-day temporal clustering
  $\mathrm{THTD}$, greenhouse-gas budget $GWP_{\mathrm{tot}} \le 35$ and its 2035 linear
  interpolation, total annual cost $C_{\mathrm{tot}}$, invested energy $E_{\mathrm{in}}$,
  constant-FEC equivalence vs. variable-FEC non-equivalence with
  $\mathrm{EROI} = E_{\mathrm{out}} / E_{\mathrm{in}}$, relative $\epsilon$-constraint scalarization
  (`Multiobjective.epsilonConstraintSet`), the 22-resource Belgian endogenous/exogenous partition
  and 2035 resource and end-use demand tables, superadditivity of near-optimal resource-group
  thresholds, and a concrete combined `EstDecisionVar` multi-sector LP instance demonstrating
  positive group threshold for imported resources alongside zero threshold for every individual
  resource. Note on empirical scope: the numerical solver outputs reported in Section 4 for the full
  external EnergyScope TD AMPL/GLPK dataset are formalized via the exact mathematical LP equations,
  parameter tables, superadditivity theorems, and a self-contained multi-sector LP witness rather
  than re-running the external LP solver dataset inside Lean.
- **Analytical quadratic benchmark** (Appendix A and Figures 2–4): exact closed-form analysis on
  $\mathcal{X} = \mathbb{R}_+$ of $f_1(x) = 10(2x - 3/4)^2 + 2$ and
  $f_2(x) = 10(x - 3/4)^2 + 3/2$, individual optima, one-dimensional $\epsilon_1$-optimal interval,
  Pareto front $[3/8, 3/4]$, single-point fiber at $\hat{x} = 3/5$, compiling counterexamples and
  sharp repaired characterization $[\mathrm{quadMin}, \mathrm{quadMax}]$ for
  $\mathcal{X}^{\boldsymbol{\epsilon}}$ at $\boldsymbol{\epsilon} = (1/4, 3/5)$, and strict
  ordering of the three finite approximate Pareto fronts ($m = 3$ well-spread, $m = 11$ clustered,
  $m = 11$ well-spread).

## Section-to-Module Mapping

| Paper section | Lean module | Main contents |
|:--- |:--- |:--- |
| Umbrella | `Papers/arxiv_2302_12654/` | Public re-export of all paper modules |
| Section 2.1, Algorithm 1 | `Papers/arxiv_2302_12654/SingleObjective.lean` | `Optimization.argminOn`, `epsOptimalSpace`, `Condition`, `truthSpace`, `implicationFn`, `IsNecessaryOn`, `IsNonImpliedNecessaryOn`, `thresholdCond`, `Optimization.IsBinaryVec`, `linearSumCond`, `nonnegLinearSumCondSet`, `alg1Threshold` |
| Section 2.2, Algorithm 2 | `Papers/arxiv_2302_12654/MultiObjective.lean` | `IsNonnegObjectives`, `objectiveImage`, `paretoFrontObj`, `IsApproxParetoFront`, `Multiobjective.epsilonConstraintSet`, `pointEpsOptimalSpace`, `multiEpsOptimalSpace`, `approxMultiEpsOptimalSpace`, `IsMultiNecessary`, `multiNonImpliedNecessaryConditions`, `multiOptimalThreshold`, `alg2Threshold` |
| Sections 3, 4, Appendix B | `Papers/arxiv_2302_12654/EnergyScopeModel.lean` | `lpFeasibleSpace`, `typicalDayWeight`, `gwpTot`, `systemCost`, `investedEnergy`, `EstDecisionVar`, `EnergyScopeTechRates`, `estCostVec`, `estEnergyVec`, `estGwpVec`, `estResourceGroupVec`, `eroi`, `relEpsConstraintFeasible`, `BelgianResource`, `EndUseDemandType`, `estdDemo_exogenous_group_necessary_individual_optional` |
| Appendix A, Figures 2–4 | `Papers/arxiv_2302_12654/QuadraticExample.lean` | `quadFeasibleSpace`, `quadObj1`, `quadObj2`, `quadBiObj`, `paretoSet_quadBiObj`, `pointEpsOptimalSpace_quadBiObj_three_fifths`, `multiEpsOptimalSpace_quadBiObj_eq_Icc`, `alg2Threshold_quadApproxGrid_strict_chain` |

See `## Formalization Notes` for documented statement discrepancies in Appendix A and
Section 3.5 together with their Lean counterexamples and amended statements.
