# An Information-Collecting Drone Management Problem for Wildfire Mitigation

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical framework, belief-state update theorems, approximate
sampling and fire-spread models, heuristic policies, and multi-stage direct lookahead optimization
reductions from:

> Lawrence Thul and Warren B. Powell, *An Information-Collecting Drone Management Problem for
> Wildfire Mitigation*, `arXiv:2301.07013v1` (2023).

## Source & Attribution

- **Title**: *An Information-Collecting Drone Management Problem for Wildfire Mitigation*
- **Author(s)**: Lawrence Thul, Warren B Powell
- **Copyright**: Copyright © 2023 Lawrence Thul, Warren B Powell (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.07013 (`arXiv:2301.07013v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Namespace**: All declarations live strictly inside `namespace Papers.arxiv_2301_07013`.
- **Mathematical coverage**: Every mathematical definition, lemma, corollary, and proof derivation
  in Sections 3–5 and Appendices A.1–A.3 of `WF_Belief.tex` (`arXiv:2301.07013v1`) is formalized on
  canonical `Mathlib` and `TauCeti` carriers (Euclidean space, multinomial measures, Gaussian and
  multivariate Gaussian measures, log-normal and exponential measures, matrices, and finite sets).
  Four compiled-source statement discrepancies identified during formalization are documented with
  compiling Lean counterexamples and repaired theorems under `## Formalization Notes` below.
- **Simulation context**: Empirical Python simulation plots and hyperparameter tables in Section 6
  (Figures 3–6 and Table 1) are numerical simulator outputs rather than mathematical claims; the
  Siskiyou County mathematical configuration (`siskiyouCaseStudyConfig`) and exact spatial radius
  boundary checks on `GridZone 54 54` are formalized. Following Appendix A.2 of the paper, the
  physical rate-of-spread sub-equations of Andrews (2018) are kept parametric via the spread-rate
  function `ros` (`f^R(·)`).

## Formalization Notes

All citations below refer to the compiled LaTeX source
`WF_Belief.tex` of `arXiv:2301.07013v1`.

1. **Missing `1 / η_z` normalization in unobserved healthy-fuel belief update** (Section 4.2.1,
   Lemma , , `WF_Belief.tex:833`, and Appendix
   A.3, `WF_Belief.tex:1766`): The source writes
   $\bar{p}_{t+1,z}^{H} = \bar{p}_{tz}^{H} - \lambda_z(\eta_z - 1)\bar{p}_{tz}^{Q}\bar{p}_{tz}^{H}\bar{p}_{t+1,z}^{burn} - Q_z^{init}\bar{p}_{t+1,z}^{start}$,
   omitting division by the zone fuel capacity $\eta_z$ on $Q_z^{init}\bar{p}_{t+1,z}^{start}$
   (unlike  at `WF_Belief.tex:828` and the derivation at line 1759).
   Whenever $\eta_z > 1$, $Q_z^{init} > 0$, and $\bar{p}_{t+1,z}^{start} > 0$, the literal formula
   breaks multinomial simplex conservation and differs from $\mathbb{E}_t[H_{t+1,z}/\eta_z]$.
   - *Counterexample*: `Papers.arxiv_2301_07013.unobsNextBelief_paperLiteral_counterexample`
     (`Papers/arxiv_2301_07013/FuelBeliefUpdates.lean`) exhibits a 10-particulate three-state
     product probability space (`pBurn = 1 / 2`, `pStart = 1 / 4`) witnessing both failures for
     `unobsNextBeliefHPaperLiteral`.
   - *Repaired formalization*: `Papers.arxiv_2301_07013.unobsNextBeliefH` restores
     `- (qInit / η) * pStart`, with `unobsNextBelief_sum_eq`, `unobsNextBelief_mem_Icc`,
     `integral_nextFuelH_div_eq_unobsNextBeliefH`, and `fuelBelief_product_witness`.
   - *Typographical notes in the same lemma*: `WF_Belief.tex:819` and `WF_Belief.tex:1730` label
     the second posterior-split equation $\bar{p}_{t+1,z}^{start}$ where $\bar{p}_{t+1,z}^{burn}$
     is intended; lines 818–819, 821, and 1729–1732 write $f_{t,t+1,z}$ for $f_{t,t+1,z}^K$; and
     Appendix A.3 (`WF_Belief.tex:1746,1757–1770`) writes the prior $\bar{p}_{tz}^{K,x}$ in place
     of the posterior $\bar{p}_{t+1,z}^{burn}$ used in lines 828, 833, and 838.

2. **Lookahead reachability constraint indexing and variable count** (Section 5.2.2, Lemma
   , –,
   `WF_Belief.tex:1064–1070`; Section 5.2.3, Lemma ,
   –, `WF_Belief.tex:1122–1128`; Appendix
   A.3, `WF_Belief.tex:1797,1826`): The stated constraints require
   $\mathbf{V}\tilde{\mathbf{R}}_{tt} - \tilde{\mathbf{x}}_{t,t+1} \ge 0$ and
   $\mathbf{V}\tilde{\mathbf{x}}_{tt'} - \tilde{\mathbf{x}}_{t,t'+1} \ge 0$ for
   $t' \in \{t+1, \dots, t+H-1\}$, leaving the initial decision $\tilde{\mathbf{x}}_{tt}^{drone}$
   unconstrained in travel distance from $\tilde{\mathbf{R}}_{tt}^{drone}$ and linking
   $\tilde{\mathbf{x}}_{t,t+1}^{drone}$ to $\tilde{\mathbf{R}}_{tt}^{drone}$ instead of
   $\tilde{\mathbf{x}}_{tt}^{drone}$. Furthermore, indexing $t' \in \{t, \dots, t+H\}$ yields
   $(H+1)|\mathcal{Z}|$ binary variables rather than $H|\mathcal{Z}|$.
   - *Counterexample*: `Papers.arxiv_2301_07013.lookaheadConstraints_paperLiteral_counterexample`
     (`Papers/arxiv_2301_07013/LookaheadPrograms.lean`) constructs a trajectory on the Siskiyou
     `GridZone 54 54` (`dMax = 360 m`) satisfying `IsLookaheadFeasiblePaperLiteral` while jumping
     `1500 m` from `⟨0, 0⟩` to `⟨0, 50⟩` at stage `t' = t`.
   - *Repaired formalization*: `Papers.arxiv_2301_07013.IsLookaheadFeasible` enforces
     $\mathbf{V}\tilde{\mathbf{R}}_{tt} - \tilde{\mathbf{x}}_{tt} \ge 0$ and
     $\mathbf{V}\tilde{\mathbf{x}}_{t,t+k} - \tilde{\mathbf{x}}_{t,t+k+1} \ge 0$ for
     $k \in \{0, \dots, H-1\}$ (`isLookaheadFeasible_iff_stepwise`, `isLookaheadFeasible_iff_path`),
     with exact variable count `card_lookahead_vars`.

3. **Entrywise subtraction of battery-failure penalty in `TS-DLA` vectorization** (Section 5.2.2,
   Lemma , `WF_Belief.tex:1057`, and Appendix A.3,
   `WF_Belief.tex:1783–1785`): Subtracting the scalar penalty $c^{fail}\mathbb{I}_{tt'}$
   entrywise from $\tilde{\mathbf{c}}_{tt'}$ before multiplying by $\mathbf{M}\tilde{\mathbf{x}}_{tt'}^{drone}$
   deducts $|\mathcal{Z}_{tt'}^{obs}(\tilde{\mathbf{x}}_{tt'}^{drone})| \cdot c^{fail}\mathbb{I}_{tt'}$
   instead of $c^{fail}\mathbb{I}_{tt'}$.
   - *Counterexample*: `Papers.arxiv_2301_07013.tsSinglePeriod_paperLiteral_counterexample`
     (`Papers/arxiv_2301_07013/LookaheadPrograms.lean`) on `GridZone 2 2` (`ρObs = 180 m`,
     `cFail = 100`, `batt = 0`, non-home zone `⟨0, 1⟩`) proves `tsSinglePeriodPaperLiteral = -360`
     while `tsSinglePeriodContrib = -60`.
   - *Repaired formalization*: `Papers.arxiv_2301_07013.batteryFailVec` places the penalty
     directly on $\tilde{\mathbf{x}}_{tt'}^{drone}$ (`batteryFailVec_dotProduct_oneHot`), yielding
     `tsDlaObjective_eq_sum_linear`, `tsDlaObjective_eq_ilp_dotProduct`, and
     `tsDlaObjective_eq_paper_form_of_no_fail`.

4. **`IE-DLA` QIP objective sense, omitted `θ^{IE}` factor, and standard-deviation scaling**
   (Section 5.2.3, `WF_Belief.tex:1101,1109`; Lemma , ,
   `WF_Belief.tex:1118`; Appendix A.3, `WF_Belief.tex:1826`):
   - `WF_Belief.tex:1118` writes $\arg\min$ instead of $\arg\max$ (contrary to 
     at line 1109 and Appendix A.3 lines 1805–1819).
   - Both lines 1109 and 1118 omit the factor $\theta^{IE}$ on the quadratic overlap-deduction
     term derived in Appendix A.3 (lines 1809–1819); line 1118 also indexes
     $\mathbf{x}_{t,t'-1}^{drone}$ at $t' = t$ where $\tilde{\mathbf{R}}_{tt}^{drone}$ is used in
     line 1819, and line 1826 repeats the ILP closing sentences of Lemma .
   - `WF_Belief.tex:1101` defines $\tilde{\sigma}_{tt'z} = r_z\sqrt{\tilde{\mathbb{E}}[(\Delta Q)^2] - \tilde{\mu}_{tt'z}^2}$
     with $\tilde{\mu}_{tt'z} = \tilde{\mathbb{E}}[r_z \Delta Q]$, mixing the cost-scaled mean
     with the unscaled second moment.
   - *Counterexamples*: `Papers.arxiv_2301_07013.ieDla_paperLiteral_counterexample` (`GridZone 2 2`,
     `ρObs = dMax = 30 m`, `θIE = 1/2`) shows both `-3 ≠ 3` from omitting `θIE` and `3 < 9` from
     minimizing instead of maximizing; `Papers.arxiv_2301_07013.ieLookaheadStd_paperLiteral_counterexample`
     (`fuelMultinomialMeasure 10 p`, `p = (1/2, 1/2, 0)`, `r = 2`) shows the literal line-1101
     radicand is `-145 / 2 < 0` while `ieLookaheadStd = √(Var[r * ΔQ]) > 0`.
   - *Repaired formalization*: `Papers.arxiv_2301_07013.ieLookaheadMean`,
     `Papers.arxiv_2301_07013.ieLookaheadStd`, `ieLookaheadStd_eq_sqrt_variance_mul`,
     `ieQuadSinglePeriodContrib`, `ieDlaObjective_eq_boundary_add_sum`,
     `ieDlaObjective_eq_stacked_qip`, and `exists_isIeDlaOptimal`.

## Section-to-Module Mapping

| Paper Section / Result | Lean Module | Key Declarations |
| :--- | :--- | :--- |
| Sec. 3, 4.1, 4.2.1 (Lemma ), 4.2.2–4.3 states | `Papers/arxiv_2301_07013/Environment.lean` | `GridZone`, `gridEmbed`, `FuelCompartment`, `fuelMultinomialMeasure`, `IsOneHotDecision`, `heliExtinguishSet`, `droneObsSet`, `fovMask`, `reachMask`, `spreadAdjMatrix`, `nextIgnitionIndicator`, `ignitionRollout`, `postFuel_sum_eq`, `nextFuel_comp_sum_eq`, `EnvState`, `BeliefState`, `DroneState`, `HeliState`, `nextBattery`, `batteryFailIndicator`, `oneStepCost` |
| Sec. 4.2.1 (Lemma , Corollary , , , , wind laws), App. A.3 | `Papers/arxiv_2301_07013/IgnitionForecast.lean` | `postIgnitionBelief`, `ignitionForecast`, `measureReal_iUnion_ignition_spread_eq_ignitionForecast`, `directionalSpreadRate`, `paramIgnitionForecast`, `measureReal_iUnion_ignition_spread_eq_paramIgnitionForecast`, `normalCdfPdfRatio`, `llTestIndicator`, `logit`, `rbfCovMatrix`, `posDef_rbfCovMatrix`, `gpLatentPrior`, `mackayKappa`, `gpcPosteriorBelief`, `windSpeedMeasure`, `windDirStepMeasure` |
| Sec. 4.2.1 (Lemma , –), App. A.3 | `Papers/arxiv_2301_07013/FuelBeliefUpdates.lean` | `IsFuelPartition`, `mmseBurningEstimate`, `integral_mmseBurningEstimate_eq`, `obsNextBeliefQ`, `obsNextBeliefH`, `obsNextBeliefD`, `priorStartProb`, `priorBurnProb`, `measureReal_start_burn_eq`, `postBurnProb`, `postStartProb`, `eq_postBurnProb_postStartProb_of_bayesRatio`, `unobsNextBeliefQ`, `unobsNextBeliefH`, `unobsNextBeliefD`, `integral_nextFuelQ_div_eq_unobsNextBeliefQ`, `integral_nextFuelH_div_eq_unobsNextBeliefH`, `integral_nextFuelD_div_eq_unobsNextBeliefD`, `updateBeliefState`, `fuelBelief_product_witness`, `unobsNextBelief_paperLiteral_counterexample` |
| Sec. 6 (`siskiyouCaseStudyConfig`), App. A.1, App. A.2 | `Papers/arxiv_2301_07013/SamplingAndSimulation.lean` | `gpPriorPrecision`, `logisticHessianMatrix`, `laplacePostPrecision`, `laplacePostCov`, `posDef_laplacePostCov`, `gpPosteriorSampleMeasure`, `sampledIgnitionIndicator`, `sampledFuelLaw`, `ae_sum_eq_sampledFuelLaw`, `RothermelFuelParams`, `heteroFuelAvg`, `rothermelAdjMatrix`, `spottingJumpMeasure`, `integral_id_spottingJumpMeasure`, `siskiyouCaseStudyConfig`, `siskiyou_two_two_sampling_witness` |
| Sec. 4.2.2–4.3 transitions/objectives, Sec. 5.1 (`DLA-1`, `CFA-DLA`), Sec. 5.2.1 (Myopic `PFA-CFA`, multinomial IE metric) | `Papers/arxiv_2301_07013/AgentPolicies.lean` | `droneStateTransition`, `heliStateTransition`, `cumulativeCost`, `expectedCumulativeCost`, `heliDla1Score`, `exists_isHeliDla1Decision`, `heliCfaDlaScore`, `integral_heliCfaDla_eq_score`, `exists_isHeliCfaDlaDecision`, `IsFeasibleDroneDecision`, `ieMean`, `ieStd`, `ieMetric`, `integral_cost_burning_eq_ieMean`, `cost_mul_sqrt_second_moment_sub_sq_eq_ieStd`, `dronePfaReturnHome`, `droneCfaScore`, `IsFeasibleZoneProjection`, `droneHybridRaw`, `exists_isDroneHybridDecision` |
| Sec. 5.2.2 (Lemma  `TS-DLA` ILP), Sec. 5.2.3 (Lemma  `IE-DLA` QIP), App. A.3 | `Papers/arxiv_2301_07013/LookaheadPrograms.lean` | `lookaheadPos`, `flattenLookahead`, `card_lookahead_vars`, `IsLookaheadFeasible`, `isLookaheadFeasible_iff_stepwise`, `isLookaheadFeasible_iff_path`, `exists_lookahead_maximizer`, `tsDlaObjective`, `tsDlaObjective_eq_split`, `batteryFailVec`, `tsIlpCostVec`, `tsDlaObjective_eq_ilp_dotProduct`, `exists_isTsDlaOptimal`, `ieLookaheadMean`, `ieLookaheadStd`, `ieLookaheadStd_eq_sqrt_variance_mul`, `ieMaskedSinglePeriodContrib_eq_hadamard`, `ieHadamardSinglePeriodContrib_eq_quad`, `ieDlaObjective_eq_boundary_add_sum`, `ieDlaObjective_eq_stacked_qip`, `exists_isIeDlaOptimal`, `lookaheadConstraints_paperLiteral_counterexample`, `tsSinglePeriod_paperLiteral_counterexample`, `ieDla_paperLiteral_counterexample`, `ieLookaheadStd_paperLiteral_counterexample`, `lookahead_two_two_joint_witness` |
| Umbrella export | `Papers/arxiv_2301_07013/` | Re-exports all six modules above |

## Verification

Build and check this formalization with:

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2301_07013'
```
