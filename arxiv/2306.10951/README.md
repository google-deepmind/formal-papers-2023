# A Conic Model for Electrolyzer Scheduling (`arXiv:2306.10951v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical models, convex and second-order cone structure, exactness
and inexactness theorems, repaired boundary conditions, and multi-step operating-regime witnesses
from Enrica Raheli, Yannick Werner, and Jalal Kazempour, *"A Conic Model for Electrolyzer
Scheduling"* (`arXiv:2306.10951v2`, updated 2023-09-13; originally submitted 2023-06-19).

## Formalization Notes

Statement discrepancies identified during the Lean 4 formalization of Enrica Raheli, Yannick Werner,
and Jalal Kazempour, *"A Conic Model for Electrolyzer Scheduling"* (`arXiv:2306.10951v2`, updated
2023-09-13). Every item below refers strictly to compiled source files in
the `arXiv:2306.10951v2` source archive (`main_elsevier.tex` and its included sections) under all
standing assumptions of the paper ($\chi > 0$, $A < 0$, $B > 0$, $C < 0$, realistic positive
operating bounds $0 < P^{\mathrm{sb}} < P^{\mathrm{min}} < P^{\mathrm{max}}$, and a strictly
increasing concave quadratic production curve on $[P^{\mathrm{min}}, P^{\mathrm{max}}]$ with
positive output at minimum load), and is accompanied by a compiling genuine-carrier counterexample
in `Papers/arxiv_2306_10951/Witnesses.lean` together with sharp amended theorems proved under
standard Lean axioms in `Papers/arxiv_2306_10951/Tightness.lean` and
`Papers/arxiv_2306_10951/NegativePrices.lean`.

---

### 1. Theorem 2 (Section 4, `03A_Tightness.tex:15–17`; Appendix A.2, `Appendix_proofs.tex:32–47`)

- **Compiled statement**: Suppose the maximum total hydrogen production constraint
  ($\sum_{t \in \mathcal{H}_n} h_t \le D_n^{\mathrm{max}}$) is binding at optimum for sub-period
  $n$. If the electricity prices are strictly positive ($\lambda_t > 0$ for all
  $t \in \mathcal{H}_n$), then the conic relaxation `(8a)` is exact on $\mathcal{H}_n$.
- **Boundary discrepancy**: In the proof (`Appendix_proofs.tex:34–45`), reducing electrolyzer power
  at an active step $\tau \in \mathcal{H}_n$ ($z_\tau^{\mathrm{on}} = 1$) while preserving hydrogen
  output $h_\tau^*$ (or equivalently constructing an exact on-state baseline with
  $h_\tau^* = q(p_\tau^*)$) requires room within the feasible on-state interval
  $[P^{\mathrm{min}}, P^{\mathrm{max}}]$ of constraint `(8b)`. When the sub-period hydrogen cap
  satisfies $0 < D_n^{\mathrm{max}} < A (P^{\mathrm{min}})^2 + B P^{\mathrm{min}} + C$ and hydrogen
  revenue exceeds the opportunity cost of grid sales at minimum load, the global (and fixed-mode)
  `HYP-SOC` optimum turns the electrolyzer on at $\widetilde{p}_\tau^* = P^{\mathrm{min}}$ and
  produces $h_\tau^* = D_n^{\mathrm{max}} < A (P^{\mathrm{min}})^2 + B P^{\mathrm{min}} + C$, so
  the conic relaxation is strictly inexact despite strictly positive electricity prices and binding
  demand.
- **Counterexample (`Witnesses.lean`)**: `lowDemandPosPrice_counterexample` (on
  `lowDemandPosPricePlant` and `refCurve`, $q(p) = -4p^2 + 24p - 1$, $P^{\mathrm{min}} = 3/20$,
  $q(P^{\mathrm{min}}) = 251/100$, $\lambda_0 = 1 > 0$, $D_0^{\mathrm{max}} = 1$) proves both global
  `IsHypSocOptimal` and fixed-mode `IsHypSocOptimalFixedMode` with binding demand and
  `¬ IsSocExactOn`.
- **Amended theorems (`Tightness.lean`)**:
  - `isSocExactOn_of_pos_price_of_minPower_lt` (and `_fixedMode`): exactness holds whenever every
    active step $t \in \mathcal{H}_n$ operates strictly above minimum load
    ($z_t^{\mathrm{on}} = 1 \implies P^{\mathrm{min}} < \widetilde{p}_t$).
  - `isSocExactOn_of_demand_eq_of_pos_price_of_minLoad_le` and mode-independent
    `isSocExactOn_of_demand_eq_of_pos_price_of_card_minLoad_le`: exactness holds under binding
    demand whenever the active (or total sub-period) minimum-load hydrogen output does not exceed
    $D_n^{\mathrm{max}}$ (matching the case-study regime of Section 5).

---

### 2. Theorem 3 (Section 4, `03A_Tightness.tex:24–26`; Appendix A.3, `Appendix_proofs.tex:49–52`)

- **Compiled statement**: Let $\mathcal{T}_n^- \subseteq \mathcal{H}_n$ be the subset of hours in
  sub-period $n$ with $\lambda_t \le 0$. If $\sum_{t \in \mathcal{T}_n^-} h_t = D_n^{\mathrm{max}}$
  at optimum, then there exists at least one $t \in \mathcal{T}_n^-$ at which the conic relaxation
  `(8a)` is inexact.
- **Boundary discrepancies**:
  1. *Exact capacity saturation*: When $D_n^{\mathrm{max}}$ equals the exact maximum feasible active
     curve output $\sum_{t \in \mathcal{T}_n^-,\, z_t^{\mathrm{on}} = 1} q(\overline{P}_t)$ (with
     $\overline{P}_t = \min\{W_t, P^{\mathrm{max}}\}$), every active step already operates at
     $\widetilde{p}_t^* = \overline{P}_t$ with zero relaxation gap $h_t^* = q(\overline{P}_t)$, so
     the perturbation $\widetilde{p}_\tau^* + \epsilon$ in `Appendix_proofs.tex:51–52` violates
     $\widetilde{p}_\tau \le \overline{P}_\tau$ and the optimum is exact.
  2. *Zero vs. strictly negative electricity price*: `03A_Tightness.tex:25` defines
     $\mathcal{T}_n^-$ via $\lambda_t \le 0$, whereas the proof (`Appendix_proofs.tex:52`) explicitly
     invokes $\lambda_\tau < 0$ so that reducing grid export $f_\tau$ strictly increases profit. At
     $\lambda_t = 0$, reducing $f_t$ leaves the objective unchanged, so an exact interior dispatch
     $h_t^* = q(\widetilde{p}_t^*) = D_n^{\mathrm{max}} < q(\overline{P}_t)$ is already globally
     optimal.
- **Counterexamples (`Witnesses.lean`)**:
  - `satCapNegPrice_counterexample`: $\lambda_0 = -1 < 0$, $W_0 = 1$,
    $D_0^{\mathrm{max}} = q(1) = 19$, proving global `IsHypSocOptimal`, binding negative-price
    demand, and `IsSocExact`.
  - `zeroPrice_counterexample`: $\lambda_0 = 0 \le 0$, $W_0 = 1$,
    $D_0^{\mathrm{max}} = q(1/2) = 10 < 19 = q(\overline{P}_0)$, proving global `IsHypSocOptimal`,
    binding $\mathcal{T}_n^-$ demand strictly below capacity, and `IsSocExact`.
- **Amended theorems (`NegativePrices.lean`)**: `exists_not_isSocExactAt_of_neg_price` and
  `exists_not_isSocExactAt_of_demand_eq_neg_price` (plus `_fixedMode` counterparts) establish both
  upper-bound power saturation (`onPower_eq_powerCap_of_neg_price`) and strict conic inexactness on
  any subset $T_{\mathrm{neg}} \subseteq \mathcal{H}_n$ with strictly negative prices
  ($\lambda_t < 0$) and strict capacity slack
  $D_n^{\mathrm{max}} < \sum_{t \in T_{\mathrm{neg}},\, z_t^{\mathrm{on}} = 1} q(\overline{P}_t)$.

---

### 3. Equation (9) A Priori Exactness Heuristic (Section 4, `03A_Tightness.tex:35–39`)

- **Compiled statement**: Equation `(9)` tests whether
  $\sum_{t \in \mathcal{T}_n^-} (A \overline{P}_t^2 + B \overline{P}_t + C) \ge D_n^{\mathrm{max}}$
  with $\overline{P}_t = \min\{W_t, P^{\mathrm{max}}\}$, stating (`03A_Tightness.tex:39`): *"It
  follows from Theorem 3 that if condition (9) is not fulfilled, then the relaxation is exact."*
- **Note**: Because $C < 0$, any non-positive-price hour $t \in \mathcal{T}_n^-$ with low or
  zero wind ($W_t = 0$, so $\overline{P}_t = 0$) contributes a negative summand
  $A \overline{P}_t^2 + B \overline{P}_t + C = C < 0$ to the raw sum in Equation `(9)`, whereas the
  electrolyzer turns off or enters standby at hour $t$ and produces $h_t = 0 > C$. That negative
  summand can pull the unclipped sum strictly below $D_n^{\mathrm{max}}$ even while another
  negative-price hour in $\mathcal{T}_n^-$ has abundant wind and saturates $D_n^{\mathrm{max}}$
  with a strict relaxation gap. (In addition, when positive-price hours are also active at binding
  demand, the minimum-load condition from Item 1 applies.)
- **Counterexample (`Witnesses.lean`)**: `unclippedHeuristic_counterexample` and
  `unclippedHeuristic_forall_optimal_not_exact` ($T = 2$, $\lambda = (-1, -1)$, $W = (1, 0)$,
  $D_0^{\mathrm{max}} = 37/2 = 18.5$): the unclipped sum is
  `aPrioriRawNegProd = 19 + (-1) = 18 < 18.5` (so Equation `(9)` is strictly not fulfilled), yet
  **every** global `HYP-SOC` optimum is strictly conic-inexact (`¬ IsSocExactOn`).
- **Amended definitions and theorems (`NegativePrices.lean`)**: `aPrioriMaxNegProd` clips each
  hourly summand at zero ($\sum_{t \in \mathcal{T}_n^-} \max\{0, q(\overline{P}_t)\}$, dominating
  `aPrioriRawNegProd` via `aPrioriRawNegProd_le_aPrioriMaxNegProd`), and
  `isSocExactOn_of_aPrioriMaxNegProd_lt`, `isSocExactOn_of_aPrioriMaxNegProd_add_minLoad_le`, and
  mode-independent `isSocExactOn_of_aPrioriMaxNegProd_add_card_minLoad_le` prove sub-period
  exactness under standard Lean axioms.

## Source & Attribution

- **Title**: *A Conic Model for Electrolyzer Scheduling*
- **Author(s)**: Enrica Raheli, Yannick Werner, Jalal Kazempour
- **Copyright**: Copyright © 2023 Enrica Raheli, Yannick Werner, Jalal Kazempour (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.10951 (`arXiv:2306.10951`, version `arXiv:2306.10951v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Canonical carriers**: Binary operational-state indicators use `Optimization.IsBinary` from
  `PaperLib.Optimization.BigM.IntervalIndicator`; the second-order cone reformulation of
  constraint `(8a)` is stated on `ProperCone.rotatedSecondOrderCone` and
  `ProperCone.secondOrderCone` via `ProperCone.rotatedSecondOrderEquiv` from
  `PaperLib.Optimization.Conic.SecondOrderCone`; concavity, hypograph convexity, and global
  optimality use `StrictConcaveOn`, `ConcaveOn`, `Convex`, and `IsMaxOn` from `Mathlib`.
- **Statement boundary repairs**: Three boundary discrepancies in the compiled statements of
  Theorem 2, Theorem 3, and the a priori test in Equation `(9)` (minimum-load clamping when
  $0 < D_n^{\mathrm{max}} < q(P^{\mathrm{min}})$, exact capacity saturation and $\lambda_t = 0$ vs.
  $\lambda_t < 0$, and negative $C < 0$ summands at low-wind hours) are documented in
  `## Formalization Notes`, paired with compiling counterexamples on realistic hybrid
  power plant parameters in `Witnesses.lean`, and accompanied by sharp amended theorems in
  `Tightness.lean` and `NegativePrices.lean`.
- **Empirical vs. analytical content in Section 5**: Historical 2019 DK2 electricity price series,
  Renewable.ninja wind time series, and Gurobi solver wall-clock plots/tables in Section 5
  (`04_Results.tex`) are empirical case-study benchmarks rather than mathematical theorems; the
  four analytical operating regimes of Section 5.1 (Cases (a)–(d)) are formalized as concrete
  multi-step (`T = 2`) hybrid-plant instances in `Witnesses.lean` jointly inhabiting the hypotheses
  of the exactness and inexactness theorems. Uncompiled companion files in the source archive not
  included by `main_elsevier.tex` are outside compiled scope.

## Module Structure

All declarations live in `namespace Papers.arxiv_2306_10951` and are exported by
`Papers/arxiv_2306_10951/`:

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2306_10951/Defs.lean` | `HybridPlant`, `QuadraticCurve`, `PiecewiseCurve`, `PlantDispatch` (`AddCommGroup`, `Module ℝ`), `ElectrolyzerModes`, `PwlDispatch`, `profit`, feasibility predicates and sets (`IsPlantFeasible`, `IsModeFeasible`, `IsHypMilFeasible`, `IsHypLFeasible`, `IsHypSocFeasible`), global and fixed-mode optimality (`IsHypMilOptimal`, `IsHypLOptimal`, `IsHypSocOptimal`), and relaxation exactness (`IsSocExact*`, `IsLinearExact*`). |
| `Papers/arxiv_2306_10951/Models.lean` | Trivial all-off feasible baseline (`offDispatch`, `offModes`), `QuadraticCurve` strict concavity, hypograph convexity, and unique peak-efficiency power $P^{\eta,\mathrm{max}} = \sqrt{C/A}$, rotated and standard Lorentz cone equivalence (`socVector`, `isHypSocFeasible_iff_rotatedSecondOrderCone`, `isSocExactAt_iff_not_mem_interior_rotatedSecondOrderCone`), fixed-mode problem convexity, `HYP-MIL` unique active segment and `[Unique S]` binary elimination, `HYP-L` exactness theorems, and exact equivalence between `HYP-L` and `HYP-MIL` (`isHypMilOptimal_of_isHypLOptimal_of_isLinearExact`) with a two-segment envelope witness (`twoSegmentCurve`). |
| `Papers/arxiv_2306_10951/Tightness.lean` | Dispatch perturbation lemmas, strict monotonicity propagation on concave quadratics, Lemma 1 (`isSocExactAt_of_sb_add_off_eq_one`), Theorem 1 (`isSocExactOn_of_demand_lt`, `isSocExact_of_forall_demand_lt`), and amended Theorem 2 (`isSocExactOn_of_pos_price_of_minPower_lt`, `isSocExactOn_of_demand_eq_of_pos_price_of_minLoad_le`, `isSocExactOn_of_demand_eq_of_pos_price_of_card_minLoad_le`). |
| `Papers/arxiv_2306_10951/NegativePrices.lean` | Optimal upper-bound saturation at strictly negative electricity prices (`onPower_eq_powerCap_of_neg_price`), amended Theorem 3 (`exists_not_isSocExactAt_of_neg_price`, `exists_not_isSocExactAt_of_demand_eq_neg_price`), clipped a priori bound `aPrioriMaxNegProd`, and amended Equation `(9)` exactness criteria (`isSocExactOn_of_aPrioriMaxNegProd_lt`, `isSocExactOn_of_aPrioriMaxNegProd_add_minLoad_le`, `isSocExactOn_of_aPrioriMaxNegProd_add_card_minLoad_le`). |
| `Papers/arxiv_2306_10951/Witnesses.lean` | Genuine-carrier counterexamples (`lowDemandPosPrice_counterexample`, `satCapNegPrice_counterexample`, `zeroPrice_counterexample`, `unclippedHeuristic_counterexample`, `unclippedHeuristic_forall_optimal_not_exact`) and multi-step (`T = 2`) Section 5.1 Case (a)–(d) witnesses (`negPriceLowWind_witness`, `posPriceHighWind_witness`, `mixedPriceHighWind_witness`, `negPriceHighWind_witness`). |
