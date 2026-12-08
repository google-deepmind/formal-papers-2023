# Formalization of *On the Optimal Placement of Electric Vehicle Charging Stations* (`arXiv:2306.11069`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of the
mathematical models and analytical results in Johnny Tiu, Shankar Ramharack, and Patrick Hosein,
*On the Optimal Placement of Electric Vehicle Charging Stations* (`arXiv:2306.11069`, submitted
2023-06-19; source metadata records `arXiv:2306.11069` without an explicit `vN` suffix).

## Formalization Notes

All mathematical definitions, constraints, asymptotic limits, and LP relaxation lower-bound
statements in Johnny Tiu, Shankar Ramharack, and Patrick Hosein, *On the Optimal Placement of
Electric Vehicle Charging Stations* (`arXiv:2306.11069v1`, submitted 2023-06-19), hold under their
standard domain assumptions. In Equation `(4)` of `evdemand.tex`, the denominator
`\sum_j \frac{1}{1 + d_{jk})^\kappa}` omits the opening parenthesis before `1 + d_{jk}`; the
formalization uses the intended weight `(1 + d_{jk})^{-\kappa}` (`wnaWeight`).

## Source & Attribution

- **Title**: *On the Optimal Placement of Electric Vehicle Charging Stations*
- **Author(s)**: Johnny Tiu, Shankar Ramharack, Patrick Hosein
- **Copyright**: Copyright © 2023 Johnny Tiu, Shankar Ramharack, Patrick Hosein (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.11069 (`arXiv:2306.11069`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

The source preprint presents its demand estimation and placement optimization models in prose and
equations `(1)`–`(11)` rather than numbered theorem environments. This formalization captures all
mathematical definitions, constraints, and analytical claims under standard Lean axioms:

- **Formalized mathematical content**:
  - Planar Euclidean spatial model (`ChargingStationNetwork` over `EuclideanSpace ℝ (Fin 2)`),
    benchmark parameters ($\alpha = 1$, $\beta = 25$, $\gamma = 600$, $r = 3/2$,
    $\Gamma_{\mathrm{scs}} = 200$, $\Gamma_{\mathrm{fcs}} = 400$, $\kappa = 4.7$,
    $\varepsilon = 10^{-4}$), and the three objective functionals (`customerDissatisfaction`,
    `demandMismatch`, `infrastructureCost`) plus placement objective `placementObjective`
    (Equations `(1)`–`(3)`, `(5)`).
  - Weighted Neighborhood Averaging (`wnaWeight`, `wnaDemand`, Equation `(4)`): exact arithmetic
    mean identity at $\kappa = 0$ (`wnaDemand_zero_eq_avg`), exact point-recovery limit
    $\tilde{D}_k(\kappa) \to D_k$ as $\kappa \to \infty$ (`tendsto_wnaDemand_atTop_self`,
    `tendsto_wnaDemand_atTop_euclid`), linearity, constant preservation, convex-combination
    range bounds, Cauchy–Schwarz inequality relating demand mismatch and MSE
    (`demandMismatch_sq_le_card_mul_mse`), and existence of ordinary least-squares cubic
    polynomial regression fits (`exists_cubicPoly_leastSquares`).
  - Mixed-Integer Linear Programming (MILP) placement model and continuous Linear Programming (LP)
    relaxation (Equations `(6)`–`(11)`): feasibility necessary conditions, existence of a global
    MILP optimal solution (`exists_isMilpOptimal_of_feasible`), LP relaxation lower bound
    (`lpRelaxOptVal_le_milpOptVal`), strong LP duality bridge (`exists_isLpRelaxOptimal_and_dual_of_feasible`),
    $\varepsilon$-near-optimality and $0.01\%$ gap certificates (`milp_eps_optimal_of_lp_bound`,
    `milp_pointZeroOnePercent_optimal`), and bipartite network flow equivalence
    (`isMilpFeasible_iff_bipartiteFlow`).
  - Concrete planar Euclidean instantiations on a $64 \times 64$ demand lattice with $100$
    supply sites (`hackathonGridNetwork`) and a $2$-node network (`strictGapNetwork`) with
    strict integrality gap $450 < 1100$.
- **Outside deductive scope**:
  - Empirical evaluation on the proprietary Shell.ai Hackathon 2022 dataset, numerical grid search
    yielding $\kappa = 4.7$, and Julia Branch-and-Cut MIP solver execution.
  - Two figure files referenced in `evdemand.tex` (`chargeheatmap.png` and `net.tikz`) are not
    present in the source archive; the bipartite network flow model is formalized directly from the
    constraints in Section 3.2. In Equation `(4)` of `evdemand.tex`, the denominator
    `\sum_j \frac{1}{1 + d_{jk})^\kappa}` omits the opening parenthesis before `1 + d_{jk}` and
    is formalized with the intended `(1 + d_{jk})^\kappa` weight.

## Module Structure

| Source Section | Lean Module | Main Declarations |
|:--- |:--- |:--- |
| Sections 2.1–2.3, 3.1–3.2 (Defs) | [`Papers/arxiv_2306_11069/Defs.lean`](Papers/arxiv_2306_11069/Defs.lean) | `ChargingStationNetwork`, `customerDissatisfaction`, `demandMismatch`, `infrastructureCost`, `placementObjective`, `wnaDemand`, `meanSquareError`, `IsCubicPoly`, `IsMilpFeasible`, `IsLpRelaxFeasible` |
| Section 3.1 (Demand Prediction) | [`Papers/arxiv_2306_11069/DemandPrediction.lean`](Papers/arxiv_2306_11069/DemandPrediction.lean) | `wnaDemand_zero_eq_avg`, `tendsto_wnaDemand_atTop_self`, `tendsto_wnaDemand_atTop_euclid`, `demandMismatch_sq_le_card_mul_mse`, `exists_cubicPoly_leastSquares` |
| Sections 2.3, 3.2, 4 (Placement Optimization) | [`Papers/arxiv_2306_11069/PlacementOptimization.lean`](Papers/arxiv_2306_11069/PlacementOptimization.lean) | `exists_isMilpOptimal_of_feasible`, `lpLowerBound_le_milp`, `milp_eps_optimal_of_lp_bound`, `milp_pointZeroOnePercent_optimal`, `exists_isLpRelaxOptimal_and_dual_of_feasible`, `isMilpFeasible_iff_bipartiteFlow` |
| Sections 2.1, 3.1, 3.2 (Witnesses) | [`Papers/arxiv_2306_11069/Instances.lean`](Papers/arxiv_2306_11069/Instances.lean) | `hackathonGridNetwork`, `hackathonGridNetwork_exists_optimal`, `strictGapNetwork`, `strictGapNetwork_lp_lt_milp`, `strictGapNetwork_eps_optimal_witness` |
| Umbrella Export | [`Papers/arxiv_2306_11069/`](Papers/arxiv_2306_11069/) | Re-exports all four modules above |
