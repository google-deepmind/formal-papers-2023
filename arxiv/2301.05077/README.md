# Incorporating Time-Dependent Demand Patterns in the Optimal Location of Capacitated Charging Stations

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of the mathematical optimization formulations, worst-case theoretical analysis, Euclidean urban testbed models, and three-stage demand reallocation procedure from `arXiv:2301.05077v1`.

## Formalization Notes

Formalization notes for Carlo Filippi, Gianfranco Guastaroba, Lorenzo Peirano, and M. Grazia Speranza, *"Incorporating time-dependent demand patterns in the optimal location of capacitated charging stations"* (`arXiv:2301.05077v1`).

None.

## Source & Attribution

- **Title**: *Incorporating time-dependent demand patterns in the optimal location of capacitated charging stations*
- **Author(s)**: Carlo Filippi, Gianfranco Guastaroba, Lorenzo Peirano, M. Grazia Speranza
- **Copyright**: Copyright © 2023 Carlo Filippi, Gianfranco Guastaroba, Lorenzo Peirano, M. Grazia Speranza (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.05077 (`arXiv:2301.05077v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Verification Scope

All definitions, constructions, and theorems are proved unconditionally **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`, zero custom axioms, and all declarations isolated inside `namespace Papers.arxiv_2301_05077`.

- **Covered mathematical content (`arXiv:2301.05077v1`)**:
  - **Section 3 (`SP-CFL` and `MP-CFL`)**: Capacitated network parameters, zone charger-share constraints, single-period MILP `SP-CFL`, redundancy of variable upper bounds `x_{ijk} ≤ y_{jk}` under positive demand (and failure at zero demand), strict continuous LP relaxation tightening, multi-period MILP `MP-CFL` with rolling active-charger windows and throughput relation `p_k = T / R_k`, demand-weighted time aggregation under `R_k ∣ T` (plus `R_k ∤ T` sharpness), and exact equivalence under temporally uniform demand.
  - **Section 4 (Worst-Case Analysis, Theorem 1)**: Aggregate capacity inequality, sequential greedy charger occupancy without foreknowledge, the universal `1 - 1 / T` upper bound on unserved demand fraction for every feasible and optimal `SP-CFL` solution, single-period spike-demand tightness across both greedy execution and arbitrary partial reallocations, and multi-node, multi-station negligible-travel-distance saturation and tightness (with concrete multi-station non-vacuity).
  - **Section 5.1 (Euclidean Urban Models & Testbed)**: Burgess concentric-ring (`COR`) and Hoyt sector (`SEC`) partitions of the radius-`3000` study disk on `EuclideanSpace ℝ (Fin 2)`, normalized nearest-integer rounded hourly demand profiles (`|∑_t d_i^t - 10| ≤ T / 2`), `24`-hour quick/fast charger testbed parameterization, and concrete `3`-zone, `2`-charger-class Euclidean non-vacuity witnesses.
  - **Section 5.3 (Three-Stage Reallocation & Loss Metrics)**: Sequential three-stage greedy reallocation across originally assigned pools, same-station alternative charger types (descending vacancy), and other stations (ascending distance, descending vacancy), exact node-period demand conservation, partial-allocation feasibility embedding, `Lost% ≤ Max Lost%`, the universal `100 * (1 - 1 / T)` bound on `Lost%`, and a two-station, two-charger-type witness demonstrating strict loss reduction over non-reallocated greedy execution.
- **Empirical benchmark tables**: CPLEX solver runtimes, optimality gaps, and aggregate statistics reported in Sections 5.2–5.3 on randomly generated instances are empirical computational outputs rather than mathematical theorem statements.

## Module Map

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2301_05077/`](Papers/arxiv_2301_05077/) | Top-level re-export module for all nine leaf modules |
| [`Defs.lean`](Papers/arxiv_2301_05077/Defs.lean) | `ChargingNetwork`, zone partitions, deployment feasibility, `SP-CFL`, and LP relaxation comparison |
| [`MultiPeriod.lean`](Papers/arxiv_2301_05077/MultiPeriod.lean) | `spThroughput`, rolling `activeWindow`/`activeChargerLoad`, and `MP-CFL` feasibility and optimality |
| [`TimeAggregation.lean`](Papers/arxiv_2301_05077/TimeAggregation.lean) | `timeAggAssignment`, `R_k ∣ T` relaxation bound, `R_k ∤ T` sharpness, and uniform-demand equivalence |
| [`PartialAllocation.lean`](Papers/arxiv_2301_05077/PartialAllocation.lean) | Installed charger lower bounds, `IsMPPartialAllocation`, and `scaledSPAssignment` guarantee |
| [`GreedyService.lean`](Papers/arxiv_2301_05077/GreedyService.lean) | Sequential greedy charger occupancy `greedyPoolServed` and universal `1 - 1 / T` upper bound |
| [`WorstCase.lean`](Papers/arxiv_2301_05077/WorstCase.lean) | Spike-demand construction, negligible-travel-distance saturation, multi-station witness, and main theorem |
| [`UrbanModels.lean`](Papers/arxiv_2301_05077/UrbanModels.lean) | `COR` and `SEC` Euclidean zone partitions, `normalizedRoundedDemand`, testbed parameters, and witnesses |
| [`Reallocation.lean`](Papers/arxiv_2301_05077/Reallocation.lean) | Three-stage greedy reallocation operators, `Pairwise` priority order proofs, and `Reall%`/`Lost%`/`Max Lost%` |
| [`ReallocationAnalysis.lean`](Papers/arxiv_2301_05077/ReallocationAnalysis.lean) | Demand conservation, partial-allocation embedding, `Lost% ≤ Max Lost%`, `Lost% ≤ 100*(1 - 1/T)`, and witness |
