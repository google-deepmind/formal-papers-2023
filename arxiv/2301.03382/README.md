# Personnel Scheduling and Testing Strategy during Pandemics: The case of COVID-19

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical models, trajectory dynamics, order-concave dominance
theorems, combinatorial feasibility reductions, linear Taylor relaxation, canonical genetic
algorithm solver theory, and empirical scenario analyses from Mansoor Davoodi, Ana Batista,
Abhishek Senapati, and Justin M. Calabrese, *Personnel Scheduling and Testing Strategy during
Pandemics: The case of COVID-19* (`arXiv:2301.03382v1`,
`template.tex`).

## Scope & Correspondence Notes

This formalization covers all mathematical formulations, structural theorems, Karp feasibility
reductions, deterministic schedule verifications (Tables 1 and 2), complexity accounting, and exact
error/dominance analyses in Sections 3–5 and Subsection 5.4 parameter schedules, with zero `sorry`s
and unconditional non-degenerate witnesses for all headline hypotheses. Tables 3–7 of Section 5
report proprietary commercial solver benchmarks (`APOPT`/`GEKKO` and `Gurobi` Python runtimes) and
30-run empirical Monte Carlo simulation averages rather than mathematical theorems; for those
subsections, the formalization proves the underlying contact-preprocessing laws, occupancy-band
lower-boundary attainment and monotonicity, monotone quantile coupling, sublinear density scaling,
and GA hyperparameter monotonicity analytically.

## Formalization Notes

This document records the statement discrepancies identified during the Lean 4 formalization of
Mansoor Davoodi, Ana Batista, Abhishek Senapati, and Justin M. Calabrese,
*Personnel Scheduling and Testing Strategy during Pandemics: The case of COVID-19*
(`arXiv:2301.03382v1`, `template.tex`).

### 1. Remote-Presence Gating in Equations (5) and (12) and Morning Home Testing

- **Source locations**:
  - Section 3.1, Equation (5) (,
    `template.tex` line 330), compared with the surrounding derivation on lines 321 and 334 and
    with Table 2 (, `template.tex` line 564) in
    `arXiv:2301.03382v1`.
  - Section 3.2 (Relaxation paragraph), Equation (12) (,
    `template.tex` line 421) in `arXiv:2301.03382v1`.
- **Note**:
  1. In the prose preceding Equation (4) (`template.tex` line 321), pairwise workplace contact
     transmission from employee $e_j$ to employee $e_i$ on day $d$ is conditioned on $e_i$ coming
     to the workplace ($x_i^d = 1$) as well as $e_j$ being present ($x_j^d = 1$), and line 334
     states that working from home is free of workplace infection risk. However, both the displayed
     all-contacts product in Equation (5) (, line 330),
     $$PI_i^d = 1 - \Bigl[(1 - PI_i^{\prime d}) \times \prod_{j=1 \,\&\, j \ne i}^{n}
       (1 - p_{ij} \times \beta_i \times x_j^d \times PI_j^{\prime d})\Bigr],$$
     and its first-order Taylor linearization in Equation (12)
     (, line 421),
     $$PI_i^d = 1 - \Bigl[(1 - PI_i^{\prime d}) \times \Bigl(1 - \sum_{j=1 \,\&\, j \ne i}^{n}
       (p_{ij} \times \beta_i \times x_j^d \times PI_j^{\prime d})\Bigr)\Bigr],$$
     gate each contact term by $x_j^d$ without gating by $x_i^d$. Evaluated literally
     (`Papers.arxiv_2301_03382.literalDisplayedContactUpdate` and
     `Papers.arxiv_2301_03382.literalLinearContactUpdate`), a remote employee ($x_i^d = 0$) still
     incurs positive workplace transmission risk from any on-site colleague $e_j$ ($x_j^d = 1$)
     with $p_{ij} > 0$, $\beta_i > 0$, and $PI_j^{\prime d} > 0$.
  2. Conversely, the informal summary on line 334 writing $PI_i^d = PI_i^{d-1}$ whenever $e_i$
     does not come to the workplace ($x_i^d = 0$) omits the morning testing update
     (Equations (2)–(3),  and ) prior to staying
     home, whereas Table 2 (, line 564: *"Note that it is
     possible an employee stays at home but does a test"*, e.g. employees 1–3 on Monday with
     `0 ; 1`) explicitly relies on morning testing at home ($x_i^d = 0, t_i^d = 1$) to reduce
     post-weekend infection probability.
- **Lean counterexamples on admissible carriers (under standard Lean axioms)**:
  In `Papers/arxiv_2301_03382/InfectionDynamics.lean`, `Papers.arxiv_2301_03382.erratum1Graph`
  defines a two-employee workplace contact network with $p_{01} = p_{10} = 1/2$,
  $p_{00} = p_{11} = 0$, $\beta_0 = \beta_1 = 1/10$, $FN = 1/5$, and $br = 1/1000$, verified to
  satisfy every standing admissibility condition
  (`Papers.arxiv_2301_03382.WorkplaceGraph.IsAdmissible`) by
  `Papers.arxiv_2301_03382.erratum1Graph_isAdmissible`, initialized at
  $PI^0 = \{\beta_1 br, \beta_2 br\}$ (`Papers.arxiv_2301_03382.scaledInitRisk`):
  - `Papers.arxiv_2301_03382.erratum1_literal_contact_infects_remote` (`InfectionDynamics.lean`)
    proves that when employee `0` works from home and employee `1` works on-site without morning
    testing (`x = ![0, 1]`, `t = ![0, 0]`), `Papers.arxiv_2301_03382.literalDisplayedContactUpdate`
    strictly increases employee `0`'s infection probability above $PI_0^0$, whereas
    `Papers.arxiv_2301_03382.contactGraphUpdate` leaves $PI_0^0$ unchanged.
  - `Papers.arxiv_2301_03382.erratum1_literal_linear_contact_infects_remote`
    (`LinearRelaxation.lean`) proves the exact same discrepancy for Equation (12): under
    `x = ![0, 1]` and `t = ![0, 0]`, `Papers.arxiv_2301_03382.literalLinearContactUpdate` strictly
    increases remote employee `0`'s infection probability above $PI_0^0$, whereas
    `Papers.arxiv_2301_03382.linearContactGraphUpdate` leaves $PI_0^0$ unchanged.
  - `Papers.arxiv_2301_03382.erratum1_home_test_strict_reduction` (`InfectionDynamics.lean`)
    proves that when remote employee `0` performs a morning test at home (`x = ![0, 1]`,
    `t = ![1, 0]`), `Papers.arxiv_2301_03382.contactGraphUpdate` composed with
    `Papers.arxiv_2301_03382.applyScheduledTest` reduces employee `0`'s end-of-day infection
    probability to $FN \cdot PI_0^0 < PI_0^0$, consistent with Table 2.
- **Formalized statements**:
  Both `Papers.arxiv_2301_03382.contactGraphUpdate` (Equation 5) and
  `Papers.arxiv_2301_03382.linearContactGraphUpdate` (Equation 12) gate each pairwise workplace
  contact term by the joint presence product $x_i^d x_j^d$:
  $$PI_i^d = 1 - (1 - PI_i^{\prime d}) \prod_{j \ne i}
    (1 - p_{ij} \beta_i x_i^d x_j^d PI_j^{\prime d}), \qquad
    PI_i^{d,\mathrm{lin}} = 1 - (1 - PI_i^{\prime d})\Bigl(1 - \sum_{j \ne i}
    p_{ij} \beta_i x_i^d x_j^d PI_j^{\prime d}\Bigr).$$
  When employee $e_i$ attends the workplace ($x_i^d = 1$), these coincide identically with the
  literal Equations (5) and (12)
  (`Papers.arxiv_2301_03382.contactGraphUpdate_eq_literal_of_onsite` and
  `Papers.arxiv_2301_03382.linearContactGraphUpdate_eq_literal_of_onsite`); when $e_i$ works
  remotely ($x_i^d = 0$), both preserve the post-test infection probability $PI_i^{\prime d}$
  (`Papers.arxiv_2301_03382.contactGraphUpdate_of_remote` and
  `Papers.arxiv_2301_03382.linearContactGraphUpdate_of_remote`), reconciling Equations (5) and
  (12), line 334, and Table 2.

## Source & Attribution

- **Title**: Personnel Scheduling and Testing Strategy during Pandemics: The case of COVID-19
- **Authors**: Mansoor Davoodi, Ana Batista, Abhishek Senapati, and Justin M. Calabrese
- **Source**: [https://arxiv.org/abs/2301.03382](https://arxiv.org/abs/2301.03382) (`arXiv:2301.03382v1`,
  `math.OC`, 2023-01-06)
- **Copyright**: Copyright © 2023 the author(s), retained under the source license.
- **License**: Creative Commons Attribution 4.0 International
  ([CC BY 4.0](https://creativecommons.org/licenses/by/4.0/); full legal text at
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Warranty Disclaimer**: Provided as-is without warranties of any kind (see CC BY 4.0 Legal Code,
  Section 5).
- **Modifications / Adaptation**: This repository (`Papers/arxiv_2301_03382/`,
  `Papers/arxiv_2301_03382/*.lean`, `Papers/arxiv_2301_03382/README.md`, and
  `## Formalization Notes`) is an AI-generated Lean 4 formalization adapted from the
  original LaTeX source preprint, formalized under Apache-2.0.
- **Non-Endorsement**: No endorsement by or affiliation with the original authors or copyright
  holders is implied.

## Module Overview & Source Correspondence

| Module | Source Location (`template.tex`) | Mathematical Content |
|:--- |:--- |:--- |
| `Papers.arxiv_2301_03382.InfectionDynamics` | Section 3, Subsection 3.1 (, Eqs. 1–7), Section 5 (weekend/vaccine formulas) | `WorkplaceGraph`, admissibility, uniform/scaled/weekend/vaccinated risks, scheduled & random morning testing, presence-gated `contactGraphUpdate`, Eq. (5) remote-presence discrepancy witnesses, multi-day trajectories, and expected infection objective |
| `Papers.arxiv_2301_03382.OrderConcave` | Subsection 3.1–3.2 (structural convexity/concavity engine for  vs ) | `IsOrderConcaveMap` on `[0, 1]^n`, closure under scaling, testing, contact updates, composition, and trajectories, plus the arbitrary-weight two-stage T-transform inequality (`IsOrderConcaveMap.tTransform_le`) |
| `Papers.arxiv_2301_03382.SchedulingModels` | Subsection 3.2 (Eqs. 8–11, , ), Section 5 (`minDays` sensitivity) | Binary schedules, `TaskRequirement`, `RoomLimit`, `MeetsMinPresence`, `MeetsTestCapacity`, Model 1 & Model 2 optimization problems, feasibility equivalence, global minimum attainment, budget saturation, comparative statics, uniform-capacity dominance (`model1OptVal ≤ model2OptVal`), strict 2-day improvement, and heterogeneous-capacity sharpness |
| `Papers.arxiv_2301_03382.FeasibilityComplexity` | Subsection 3.2 (line 414 NP-hardness and constraint-feasibility intractability) | Polynomial-size Karp reductions from canonical 3-SAT (`Computability.ThreeSATInstance` / `Computability.threeSATLanguage`) and general CNF satisfiability (`Computability.ThreeSATLiteral`) to Model 1 & Model 2 feasibility, with satisfiable/unsatisfiable witnesses |
| `Papers.arxiv_2301_03382.LinearRelaxation` | Subsection 3.2 (Relaxation paragraph, Eq. 12 ), Section 4 (line 438) | Presence-gated `linearContactGraphUpdate`, Eq. (12) remote-presence discrepancy witness (`erratum1_literal_linear_contact_infects_remote`), `IsSubunitExposure` & `IsRowSubunit`, 3-employee overflow witness, two-sided Bonferroni bounds, linearized MINLP dominance, multi-day quadratic error bounds, 5-day Base Case precision (`< 7×10⁻⁹`), and joint-hypothesis non-vacuity witness |
| `Papers.arxiv_2301_03382.GeneticSolver` | Section 4 (, lines 443–455), Subsection 5.4 (, line 710) | Model 1 & Model 2 binary chromosome equivalences, single-point crossover & swap-mutation conservation, finite violation-count penalization, feasibility-first separation (`< 1` detector), global constrained-minimizer equivalence, elitist GA trajectories, positive joint-hypothesis witness, unit-boundary sharpness, `O(n·D·M)` complexity scaling, and Subsection 5.4 hyperparameter schedules |
| `Papers.arxiv_2301_03382.EmpiricalScenarios` | Section 5, Subsections 5.1–5.3 (Tables 1–2, , real & random graph setups) | 20-employee Base Case parameters & exact feasibility/headcount/budget verification of Tables 1 & 2, calibrated dominance chains across `TC ∈ {1,2,3}`, SocioPatterns contact-count preprocessing (`empiricalContactProb`) with concrete interior/boundary witness, lower-boundary attainment & non-nested occupancy-band monotonicity (`[30%,70%]` vs `[40%,80%]`), sparse/dense quantile coupling, and one-step sublinear density scaling |

For the presence-gating discrepancy noted in Equation (5) and
Equation (12) and their reconciliation with Table 2, see
`## Formalization Notes`.

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2301_03382'
```
