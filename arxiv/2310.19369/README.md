# Formalization of *Enhancing Time Series Aggregation For Power System Optimization Models: Incorporating Network and Ramping Constraints* (`arXiv:2310.19369v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record statement and numerical discrepancies identified during the Lean 4
formalization of David Cardona-Vasquez, Thomas Klatzer, and Sonja Wogrin, *"Enhancing Time Series
Aggregation For Power System Optimization Models: Incorporating Network and Ramping Constraints"*
(`arXiv:2310.19369v1`, compiled source `bare_jrnl.tex`, stopping at
`\end{document}` on line 1222). Every item below cites the exact compiled source location in
`arXiv:2310.19369v1`, states the mathematical discrepancy, points to a compiling Lean disproof or
verification (under standard Lean axioms) on genuine models satisfying the paper's standing
assumptions, and gives the amended statement.

---

### Note 1 — Missing cluster weight $W_r$ on generation cost in `(2a)`

- **Compiled source location (`arXiv:2310.19369v1`)**: `bare_jrnl.tex`, Section II-A, Equation `(2a)` (`\label{eqn:ED_AggrObj}`, line 676).
- **Note**: The printed aggregated Economic Dispatch objective is
  $$\min \sum_{g,r} C_g p_{g,r} + \sum_r C^{nsp} nsp_r W_r,$$
  where the cluster weight $W_r$ multiplies only the non-supplied-power penalty $C^{nsp} nsp_r$ and
  is omitted from the generator production cost $\sum_g C_g p_{g,r}$ (whereas line 662 states that
  $W_r$ weights each representative period $r$ so that the aggregated model represents the full
  year). Because multi-hour clusters ($W_r > 1$) undercount generation costs relative to the full
  objective `(1a)` (`\label{eqn:ED_FullObj}`, line 668), exact Basis-Oriented aggregation fails
  under the printed objective `(2a)`, even on a stationary two-hour system whose hours share an
  identical optimal dual solution.
- **Lean 4 counterexample and formalization**: [`Papers.arxiv_2310_19369.edAggPrintedObj_ne_edFullObj_counterexample`](Papers/arxiv_2310_19369/BasisAggregation.lean#L209-L265)
  in [`BasisAggregation.lean`](Papers/arxiv_2310_19369/BasisAggregation.lean)
  constructs a two-hour wind–thermal system (`C = ![3, 24]`, `cNsp = 5000`, `D = ![200, 200]`,
  `pMin = ![0, 0]`, `pMax = fun g _ ↦ ![100, 1000] g`) clustered into one representative period
  with `W 0 = 2`. Both hours share the dual-optimal multiplier `(24, ![0, 0], ![21, 0])` and the
  full model attains `5400`, whereas every optimal solution of `Papers.arxiv_2310_19369.edAggPrintedObj`
  attains `2700 ≠ 5400`.
- **Formalized statement**: Weight the entire representative-period objective by `W r`,
  $$\min \sum_r W_r \Bigl(\sum_g C_g p_{g,r} + C^{nsp} nsp_r\Bigr),$$
  formalized as `Papers.arxiv_2310_19369.edAggWeightedObj`. This restores `5400` on the two-hour
  benchmark and yields the general Zipkin lower bound
  (`Papers.arxiv_2310_19369.edAggWeighted_opt_le_edFull_opt`) and exact zero-error Basis-Oriented
  aggregation theorems (`Papers.arxiv_2310_19369.edAggWeighted_exact_of_shared_dual`,
  `Papers.arxiv_2310_19369.basisOriented_ed_zero_error`).

---

### Note 2 — Printed `|r| = 3` cluster count in Section II-B and Table I

- **Compiled source location (`arXiv:2310.19369v1`)**: `bare_jrnl.tex`, Section II-B, line 694 and Table I (`\label{tab_minUnique}`, row `|r| = 3`, line
  708).
- **Note**: Line 694 states *"From the 8526 ways to organize the original data into
  3 clusters..."* and Table I prints `3 & 8 526 & 1` under *Possible Clusterings*. The Stirling
  number of the second kind is $S(12, 3) = \frac{1}{6}(3^{12} - 3 \cdot 2^{12} + 3) = 86{,}526$, not
  `8,526`. Summing the 12 rows of Table I with `86,526` recovers the exact Bell number
  $B_{12} = 4{,}213{,}597$ reported on line 693 (whereas replacing `86,526` by `8,526` sums to
  `4,135,597`).
- **Lean verification**: [`Papers.arxiv_2310_19369.tableOneThreeClusters_ne_printed_erratum`](Papers/arxiv_2310_19369/TwelveHourTable.lean#L122-L125),
  [`Papers.arxiv_2310_19369.tableOnePossibleClusterings_eq`](Papers/arxiv_2310_19369/TwelveHourTable.lean#L104-L119),
  and [`Papers.arxiv_2310_19369.twelveHourTotalPartitions_eq`](Papers/arxiv_2310_19369/TwelveHourTable.lean#L97-L101)
  in [`TwelveHourTable.lean`](Papers/arxiv_2310_19369/TwelveHourTable.lean)
  prove `#{P : Finpartition (Finset.univ : Finset (Fin 12)) | #P.parts = 3} = 86526`,
  `≠ 8526`, all 12 rows of *Possible Clusterings*, and total count `4213597`.

---

### Note 3 — Table II Period 3 ramp-up value (`95.0` vs. `100.0`)

- **Compiled source location (`arXiv:2310.19369v1`)**: `bare_jrnl.tex`, Section III-C, Table II (`\label{tab_mc_example:no_ramp}`, line 808).
- **Note**: Table II reports unconstrained thermal generation of `171.0` MWh in
  Period 2 and `266.0` MWh in Period 3, whose consecutive ramp-up is $266.0 - 171.0 = 95.0$ MW, but
  prints `100.0` in the Period 3 *Ramp-Up* column (while Period 4 prints `371.0 - 266.0 = 105.0`).
- **Lean verification**: [`Papers.arxiv_2310_19369.fourHourNoRamp_optimal`](Papers/arxiv_2310_19369/MarginalCostChains.lean#L426-L462)
  in [`MarginalCostChains.lean`](Papers/arxiv_2310_19369/MarginalCostChains.lean)
  certifies optimality of the Table II dispatch under unconstrained ramping and proves
  `fourHourNoRampPT () 2 - fourHourNoRampPT () 1 = 95.0` and `≠ 100.0` (while Period 4 has ramp-up
  `105.0`).

---

### Note 4 — Table III marginal cost vector (`[24, 24, 45, 66]` vs. optimal dual family)

- **Compiled source location (`arXiv:2310.19369v1`)**: `bare_jrnl.tex`, Section III-C, line 796 and Table III (`\label{tab_mc_example}`, lines 818–823).
- **Note**: Table III pairs the optimal primal dispatch under a `100` MW/h ramp limit
  (`pT = [130.2, 171.0, 271.0, 371.0]`, `pW = [40.0, 5.0, 10.7, 20.0]` with wind availability
  `[40.0, 5.0, 15.7, 20.0]`) with the marginal cost vector `MC = [24, 24, 45, 66]`. However, Period 3
  wind generation `10.7` is strictly interior ($0 < 10.7 < 15.7$), so complementary slackness of
  `(4)` forces `MC_3 = VC_w = 3` (not `45`), and telescoping the interior thermal stationarity
  conditions over Periods 1–4 forces $\sum_{k=1}^4 MC_k = 4 \cdot VC_t = 96$ (whereas
  $24 + 24 + 45 + 66 = 159$). Thus `[24, 24, 45, 66]` is not a dual-optimal multiplier vector.
- **Lean disproof and repaired characterization**:
  [`Papers.arxiv_2310_19369.fourHourRmp_paperMC_not_dualOptimal`](Papers/arxiv_2310_19369/MarginalCostChains.lean#L538-L545)
  proves that no ramping/bound multipliers extend `fourHourPaperMC = ![24, 24, 45, 66]` to an
  `IsRmpDualOptimal` solution of `(4)`. [`Papers.arxiv_2310_19369.fourHourRmp_dualOptimal_mc_eq`](Papers/arxiv_2310_19369/MarginalCostChains.lean#L508-L535)
  proves `mc 2 = 3 ∧ ∑ k, mc k = 96` for every dual-optimal solution, and
  [`Papers.arxiv_2310_19369.fourHourRmp_dualOptimal_family`](Papers/arxiv_2310_19369/MarginalCostChains.lean#L465-L497)
  exhibits the exact dual-optimal segment `![24, 24 - 21 * θ, 3, 45 + 21 * θ]` for `0 ≤ θ ≤ 1`. At
  `θ = 1`, `mc = ![24, 3, 3, 66]`, and
  [`Papers.arxiv_2310_19369.fourHourRmp_demand_perturb_period4`](Papers/arxiv_2310_19369/MarginalCostChains.lean#L549-L593)
  confirms that `66` is the exact right-hand Period-4 demand sensitivity (`66 * δ` for `0 ≤ δ ≤ 5`,
  explained on line 796 via thermal substitution in Periods 2–4 displacing wind in Periods 2–3).

---

### Note 5 — Case A objective reduction percentage (`18.00%` vs. `22%`)

- **Compiled source location (`arXiv:2310.19369v1`)**: `bare_jrnl.tex`, Section IV-B1, line 957 and Table VII (`\label{tab_SNR}`, line 965).
- **Note**: Line 957 describes Case A (53 hourly bases out of 8,736 hours, a
  `99.39%` variable reduction) as *"obtaining an objective function value that is 22% lower than
  the full model"*, while Table VII lists `61 722 846` € for the Aggregated Model and
  `75 269 408` € for the Complete Model. Measured relative to the full model objective,
  $$\frac{75{,}269{,}408 - 61{,}722{,}846}{75{,}269{,}408} \approx 18.00\% < 19\% \neq 22\%,$$
  whereas `21.95% ≈ 22%` is the reverse relative difference $(75{,}269{,}408 - 61{,}722{,}846) /
  61{,}722{,}846$ normalized by the aggregated objective.
- **Lean verification**: [`Papers.arxiv_2310_19369.tableVII_caseA_arithmetic`](Papers/arxiv_2310_19369/RampingAggregation.lean#L208-L216)
  in [`RampingAggregation.lean`](Papers/arxiv_2310_19369/RampingAggregation.lean)
  proves the exact rational bounds `(9939/10000) < (8736 - 53)/8736 < (9940/10000)`,
  `(fullObj - aggObj) / fullObj ≠ 22/100` (indeed in `(179/1000, 181/1000)`), and
  `(fullObj - aggObj) / aggObj ∈ (219/1000, 220/1000)`.

---

### Note 6 — Case B Table VIII subset and basis counts (`489` vs. `6,877` / `487`, `70` vs. `72`)

- **Compiled source location (`arXiv:2310.19369v1`)**: `bare_jrnl.tex`, Section IV-B2
  (`\label{sssec:CaseB}`, lines 977 and 1014), Table VIII (`\label{tab_agg1}`, lines 986–1011), and
  Table IX (`\label{tab_summ_all}`, line 1034).
- **Note**:
  1. Line 977 states that Step 1 produces *"489 subsets with lengths ranging from 1 to 53 hours"*.
     Summing the `# of Subsets 1st Step` column of Table VIII gives `6,877` total subsets (`6,390` of
     length 1 and `487` of length $\ge 2$, matching `8,736` total hours); neither `6,877` nor `487`
     equals `489`.
  2. Line 1014 and Table IX (line 1034) state *"70 bases in total"* and *"In total, those 70 bases
     represent 681 hours out of the full 8736"*. Summing `# of Bases 2nd Step` in Table VIII gives
     `72` total bases (`2` of length 1 and `70` of length $\ge 2$). The weighted sum of representative
     hours $\sum \text{length} \times (\text{\# bases}) = 681$ sums all `72` bases (the `70`
     multi-hour bases alone sum to `679` hours).
- **Lean verification**: [`Papers.arxiv_2310_19369.tableVIII_tableIX_arithmetic`](Papers/arxiv_2310_19369/RampingAggregation.lean#L676-L691)
  in [`RampingAggregation.lean`](Papers/arxiv_2310_19369/RampingAggregation.lean)
  verifies `subsets.sum = 6877`, `(subsets.drop 1).sum = 487` (both `≠ 489`), `bases.sum = 72`,
  `(bases.drop 1).sum = 70`, weighted hour sums `8736` and `681`, `681 + 59 = 740`, and the
  Table IX variable-reduction percentages (`99.94%`, `92.20%`, `91.53%`).

---

### Note 7 — Closest-multiple thermal chain length heuristic in Algorithm 1

- **Compiled source location (`arXiv:2310.19369v1`)**: `bare_jrnl.tex`, Section III-C line 833,
  Section IV-B Table VI (`\label{tab_decomp}`, line 946), and Appendix A Algorithm 1
  (`\label{alg:cap}`, lines 1084, 1101–1103).
- **Note**: Line 833 and Algorithm 1 (`Lengths[mc] <- Multiple of VC_t closest to mc`)
  propose recovering the thermal multiplier $b$ in `(5)` ($MC_k = a\,VC_{nsp} + b\,VC_t + c\,VC_w$) by
  rounding $MC_k / VC_t$ to the nearest integer. Along a wind–thermal ramping chain (`a = 0`,
  `c = -(b - 1)`), equation `(5)` gives $MC_k = b\,VC_t - (b - 1)\,VC_w$, whose offset
  $(b - 1)\,VC_w$ from $b\,VC_t$ grows linearly with $b$. Under Table VI's unit costs (`VC_w = 3`,
  `VC_t = 24`), at `b = 6` (`MC = 129`, line 946), `129 / 24 = 5.375` rounds to `5` rather than `6`
  (and at `b = 5`, `MC = 108 = 4.5 * 24` hits the half-integer rounding tie).
- **Lean verification and repaired inversion**:
  [`Papers.arxiv_2310_19369.alg1_closestMultiple_tableVI_comparison`](Papers/arxiv_2310_19369/DualPartitionAlg.lean#L182-L194)
  proves `closestThermalMultiplier 24 129 = 5 ≠ 6`, whereas whenever $VC_t \ne VC_w$,
  [`Papers.arxiv_2310_19369.exactThermalCoeff`](Papers/arxiv_2310_19369/DualPartitionAlg.lean#L155)
  defined as `(mc - vcW) / (vcT - vcW)` recovers `b = m + 1` identically
  ([`Papers.arxiv_2310_19369.exactThermalCoeff_eq_succ`](Papers/arxiv_2310_19369/DualPartitionAlg.lean#L173-L179)),
  [`Papers.arxiv_2310_19369.rmp_mc_ne_vcT_implies_active_ramping`](Papers/arxiv_2310_19369/DualPartitionAlg.lean#L113-L143)
  proves that interior thermal marginal-cost deviations `mc k ≠ vcT t` imply active adjacent
  ramping multipliers, and
  [`Papers.arxiv_2310_19369.alg1_flags_of_dual_decouples`](Papers/arxiv_2310_19369/DualPartitionAlg.lean#L306-L335)
  establishes exact contiguous block decoupling directly from vanishing inter-block ramping duals.

---

### Formalization notes (non-formalization notes source conventions)

- **Missing `images/*.png` files in `arXiv:2310.19369v1`**: `bare_jrnl.tex` references five image
  paths (`images/three_basis.png`, `images/four_basis.png`, `images/agg_steps.png`,
  `images/three_node.png`, `images/three_buses_noramp_input_basis.png`) that were not uploaded to
  the arXiv `v1` source tarball. All mathematical objects depicted in Figs. 1–4 are explicitly
  specified in the compiled text, tables, and captions and formalized in `TwelveHourTable.lean`,
  `ThreeBusBenchmark.lean`, `RampingAggregation.lean`, and `DualPartitionAlg.lean`.
- **Section IV-A line 926 prose label**: `bare_jrnl.tex` line 926 writes *"while basis 5 are hours
  where L1 is at its limit"* immediately before *"finally, basis 5 correspond to hours where both L1
  and L2 are at their limit"*; the first occurrence refers to Basis 4
  (`Papers.arxiv_2310_19369.threeBusBasis4`).
- **Explicit LP domain & boundary conventions**: Nonnegativity `0 ≤ nsp` and `0 ≤ f` are stated
  explicitly in all dispatch feasibility predicates; ramping horizons use `Fin (N + 1)` periods with
  consecutive transitions indexed by `Fin N` (`j.castSucc → j.succ`); and Algorithm 1's `[VC_t, VC_w]`
  membership interval (`VC_t = 24 > VC_w = 3`) is treated through the mathematical dual-decoupling
  criterion (`muUp t j = 0 ∧ muDn t j = 0`) and interior stationarity (`nuLoT t k = 0 = nuHiT t k`).

## Source & Attribution

- **Title**: *Enhancing Time Series Aggregation For Power System Optimization Models: Incorporating Network and Ramping Constraints*
- **Author(s)**: David Cardona-Vasquez, Thomas Klatzer, and Sonja Wogrin
- **Copyright**: Copyright © 2023 David Cardona-Vasquez, Thomas Klatzer, Sonja Wogrin (retained under CC BY 4.0)
- **Source**: [https://arxiv.org/abs/2310.19369](https://arxiv.org/abs/2310.19369) (`arXiv:2310.19369v1`, submitted 2023-10-30; LaTeX source `bare_jrnl.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: Provided "as is" without warranties of any kind; see Section 5 of the CC BY 4.0 legal code ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation & Non-Endorsement Notice**: This directory (`Papers/arxiv_2310_19369/`, `Papers/arxiv_2310_19369/*.lean`, and `README.md`) is an AI-generated Lean 4 formalization adapted from `arXiv:2310.19369v1` (with definitions, optimization models, LP strong-duality proofs, combinatorial refinement counts, benchmark witnesses, and errata repairs translated and verified in Lean 4). No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Overview & Scope

This formalization covers the compiled mathematical content of `bare_jrnl.tex` (`arXiv:2310.19369v1`, stopping at `\end{document}` on line 1222). Every declaration resides in `namespace Papers.arxiv_2310_19369`.

- **Axioms and completeness**: All Lean declarations compile with zero `sorry`s **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero megatheorems or open conjectures assumed.
- **External dataset & missing `images/*.png` files**: Both the external `[BasisGithub]` 8,736-hour empirical dataset (referenced via URL in `bare_jrnl.bbl`) and the five `images/*.png` files referenced by `\includegraphics` (`images/three_basis.png`, `images/four_basis.png`, `images/agg_steps.png`, `images/three_node.png`, `images/three_buses_noramp_input_basis.png`) are absent from the source archive. Their mathematical content (3-bus triangle topology, generator/demand bus assignments, basis regions in `(cf, D)` space, 3-cluster vs. 4-cluster 12-hour partitions, and 2-step ramping aggregation workflow) is fully specified in the compiled equations, captions, tables, and prose, and is formalized via:
  1. General arbitrary-horizon, arbitrary-network LP strong duality, contiguous block decoupling, and exact zero-error Basis-Oriented TSA theorems;
  2. Concrete multi-period benchmark systems demonstrating every qualitative phenomenon (6-hour three-regime ED, 12-hour Table I partition counts with explicit 3-, 4-, and 2-cluster partitions, 3-bus network with Bases 1–5 for `0 ≤ cN`, non-linear separability in `(cf, D)`, 10-hour 5-basis exact network aggregation, 4-hour ramping benchmarks in Tables II–III, negative marginal costs, strict Case A relaxation error, concrete 4-period single-bus 2-block ramping aggregation, and 4-period 3-bus combined network-and-ramping exact aggregation); and
  3. Exact rational/integer verification of the printed summary tables (Tables I, V, VI, VII, VIII, IX).
- **Explicit mathematical conventions**: LP nonnegativity constraints `0 ≤ nsp` and `0 ≤ f` are made explicit; ramping formulations use discrete `Fin (N + 1)` horizons with `Fin N` consecutive transitions (`j.castSucc → j.succ`); the uniqueness characterization in Section II-B assumes strict open-cone inputs `(D < wMax`, `wMax < D < wMax + capT`, or `wMax + capT < D)`; network flow limits in `(6)` generalize `\overline{F_l}` to bus-indexed export/import bounds `fMaxOut`/`fMaxIn` (while `(3)` enforces per-line `lineCap` with arbitrary `0 ≤ cN`); and Algorithm 1 is formalized through its interior dual-stationarity active-ramping criterion, exact dual-decoupling condition, and exact chain-length inversion.

---

## Module Architecture

| Module | Paper Coverage | Core Declarations (`Papers.arxiv_2310_19369.*`) |
|:--- |:--- |:--- |
| `Papers/arxiv_2310_19369/` | Root umbrella export | Re-exports all 17 submodules |
| [`EconomicDispatch.lean`](Papers/arxiv_2310_19369/EconomicDispatch.lean) | §II-A `(1a)–(1c)`, LP bridge & strong duality | `edFullObj`, `IsEdFullOptimal`, `isEdFullOptimal_iff_forall_hourly`, `edHourly_complementary_slackness_iff`, `exists_edHourlyDualOptimal_of_isEdHourlyOptimal` |
| [`BasisAggregation.lean`](Papers/arxiv_2310_19369/BasisAggregation.lean) | §II-A `(2a)–(2c)`, Note 1, `Finpartition` TSA, 6h benchmark | `edAggWeightedObj`, `edAggPrintedObj_ne_edFullObj_counterexample`, `edAggWeighted_opt_le_edFull_opt`, `edAggWeighted_exact_of_shared_dual`, `basisOriented_ed_zero_error`, `edAggWeighted_lt_edFull_across_regimes` |
| [`ThreeRegimeCost.lean`](Papers/arxiv_2310_19369/ThreeRegimeCost.lean) | §II-B 3-regime piecewise-linear cost & `(1)`/`(2)` LP bridge | `threeRegimeHourlyCost`, `aggregatedThreeRegimeCost_le_fullThreeRegimeCost`, `threeRegime_cluster_zero_error_iff`, `edFullObj_eq_fullThreeRegimeCost_of_isEdFullOptimal`, `edAggWeightedObj_eq_aggregatedThreeRegimeCost` |
| [`MinimalPartition.lean`](Papers/arxiv_2310_19369/MinimalPartition.lean) | §II-B minimality, uniqueness (`|r| = 3`), refinement counts | `basisRegimePartition`, `zero_aggregation_error_iff_le_basisRegimePartition`, `three_le_card_parts_of_zero_error`, `existsUnique_zero_error_card_three`, `existsUnique_edAggWeighted_zero_error_card_three`, `threePartRefinement_card_filter_eq` |
| [`TwelveHourTable.lean`](Papers/arxiv_2310_19369/TwelveHourTable.lean) | §II-B Table I, Figs. 1a–1b, Note 2 | `twelveHourTotalPartitions_eq`, `tableOnePossibleClusterings_eq`, `tableOneThreeClusters_ne_printed_erratum`, `twelveHour_existsUnique_zero_error_card_three`, `tableOneNoErrorClusterings_eq`, `twelveHourFourCluster_spec`, `twelveHourTwoCluster_strict_error` |
| [`NodalNetwork.lean`](Papers/arxiv_2310_19369/NodalNetwork.lean) | §III-A `(3a)–(3f)` primal & dual formulation | `NodalNetwork`, `NwHourlyDispatch`, `NwHourlyDual`, `IsNwHourlyOptimal`, `IsNwFullOptimal`, `IsNwHourlyDualOptimal` |
| [`NetworkDuality.lean`](Papers/arxiv_2310_19369/NetworkDuality.lean) | §III-A hourly decoupling, CS & strong LP duality | `isNwFullOptimal_iff_forall_isNwHourlyOptimal`, `nwHourly_weak_duality`, `nwHourly_complementary_slackness_iff`, `exists_nwHourlyDualOptimal_of_isNwHourlyOptimal` |
| [`NetworkAggregation.lean`](Papers/arxiv_2310_19369/NetworkAggregation.lean) | §III-A centroid network TSA & exact zero-error theorems | `nwAggObj`, `IsNwAggOptimal`, `nwAgg_opt_le_nwFull_opt`, `nwAgg_exact_of_shared_dual`, `basisOriented_nw_zero_error` |
| [`ThreeBusBenchmark.lean`](Papers/arxiv_2310_19369/ThreeBusBenchmark.lean) | §IV-A 3-bus system (`0 ≤ cN`), Tables IV–V, Figs. 3–4 | `threeBusNetwork`, `threeBusBasis1_optimal`–`5_optimal`, `threeBusBasis5_contains_high_and_low_demand`, `not_linearlySeparable_threeBus_bases`, `threeBus_tableV_reduction`, `threeBus_fiveBasis_exact_aggregation` |
| [`RampingDispatch.lean`](Papers/arxiv_2310_19369/RampingDispatch.lean) | §III-B `(4a)–(4e)` formulation, block gap & CS | `rmpFullObj`, `IsRmpFullOptimal`, `IsRmpDualOptimal`, `rmpFinset_gap_eq`, `rmp_weak_duality`, `rmp_complementary_slackness_iff` |
| [`RampingDuality.lean`](Papers/arxiv_2310_19369/RampingDuality.lean) | §III-B `(4a)–(4e)` strong LP duality | `exists_rmpDualFeasible`, `exists_rmpDualOptimal_of_isRmpFullOptimal`, `rmp_duality_eq_of_optimal` |
| [`MarginalCostChains.lean`](Papers/arxiv_2310_19369/MarginalCostChains.lean) | §III-C `(5)`, Table VI, Tables II–III, Formalization notes 3–4 | `marginalCostCombo`, `rmp_rampUpChain_of_kkt`, `rmp_rampDownChain_of_kkt`, `exists_rmpDualOptimal_neg_mc`, `tableVI_marginalCost_rows`, `fourHourNoRamp_optimal`, `fourHourRmp_dualOptimal_family`, `fourHourRmp_paperMC_not_dualOptimal` |
| [`RampingAggregation.lean`](Papers/arxiv_2310_19369/RampingAggregation.lean) | §IV-B Case A & Case B, Tables VII–IX, Formalization notes 5–6 | `rmpHourlyBasisAgg_le_full`, `caseA_hourlyAgg_strict_gap`, `tableVII_caseA_arithmetic`, `rmpFull_decouples_of_optimal`, `rmpVariableLength_basisAgg_zero_error`, `rmpBlockAgg_zero_error`, `rmp_twoBlock_concrete_exact`, `tableVIII_tableIX_arithmetic` |
| [`NetworkRampingDispatch.lean`](Papers/arxiv_2310_19369/NetworkRampingDispatch.lean) | §III-D `(6a)–(6h)` formulation, block gap & CS | `rmpNwFullObj`, `IsRmpNwFullOptimal`, `IsRmpNwDualOptimal`, `rmpNwFinset_gap_eq`, `rmpNw_weak_duality`, `rmpNw_complementary_slackness_iff` |
| [`NetworkRampingDuality.lean`](Papers/arxiv_2310_19369/NetworkRampingDuality.lean) | §III-D `(6a)–(6h)` strong LP duality | `exists_rmpNwDualFeasible`, `exists_rmpNwDualOptimal_of_isRmpNwFullOptimal`, `rmpNw_duality_eq_of_optimal` |
| [`NetworkRampingAggregation.lean`](Papers/arxiv_2310_19369/NetworkRampingAggregation.lean) | §III-D & §IV-C `(6)` decoupling & variable-length TSA | `rmpNwFull_decouples_of_zero_boundary_duals`, `rmpNwFull_decouples_of_optimal`, `rmpNwVariableLength_basisAgg_zero_error`, `rmpNw_twoBlock_concrete_exact` |
| [`DualPartitionAlg.lean`](Papers/arxiv_2310_19369/DualPartitionAlg.lean) | Appendix A Algorithm 1, Note 7, interval flags | `rmp_mc_ne_vcT_implies_active_ramping`, `closestThermalMultiplier`, `exactThermalCoeff_eq_succ`, `alg1_closestMultiple_tableVI_comparison`, `intervalPartitionOfFlags`, `alg1_flags_of_dual_decouples`, `alg1_tableIII_decouples` |

---

## Source Correspondence

| Compiled Source Section / Label | Line(s) | Lean Verification (`Papers.arxiv_2310_19369.*`) |
|:--- |:--- |:--- |
| §II-A, Full ED `(1a)–(1c)` & Aggregated ED `(2a)–(2c)` | 666–680 | `EconomicDispatch.lean` (`edFullObj`, `IsEdFullOptimal`, `exists_edHourlyDualOptimal_of_isEdHourlyOptimal`); `BasisAggregation.lean` (`edAggWeightedObj`, `edAggWeighted_exact_of_shared_dual`, `basisOriented_ed_zero_error`) |
| §II-B, Minimal cardinality & uniqueness | 688–696 | `ThreeRegimeCost.lean` (`threeRegimeHourlyCost`, `threeRegime_cluster_zero_error_iff`); `MinimalPartition.lean` (`zero_aggregation_error_iff_le_basisRegimePartition`, `three_le_card_parts_of_zero_error`, `existsUnique_zero_error_card_three`, `existsUnique_edAggWeighted_zero_error_card_three`, `threePartRefinement_card_filter_eq`) |
| Table I & Figs. 1a–1b | 699–738 | `TwelveHourTable.lean` (`twelveHourTotalPartitions_eq`, `tableOnePossibleClusterings_eq`, `tableOneThreeClusters_ne_printed_erratum`, `twelveHour_existsUnique_zero_error_card_three`, `tableOneNoErrorClusterings_eq`, `twelveHourFourCluster_spec`, `twelveHourTwoCluster_strict_error`) |
| §III-A, Network ED `(3a)–(3f)` & exact network TSA | 750–763 | `NodalNetwork.lean`, `NetworkDuality.lean` (`exists_nwHourlyDualOptimal_of_isNwHourlyOptimal`), `NetworkAggregation.lean` (`nwAgg_opt_le_nwFull_opt`, `nwAgg_exact_of_shared_dual`, `basisOriented_nw_zero_error`) |
| §III-B, Ramping ED `(4a)–(4e)` | 768–785 | `RampingDispatch.lean` (`IsRmpFullOptimal`, `rmp_complementary_slackness_iff`), `RampingDuality.lean` (`exists_rmpDualOptimal_of_isRmpFullOptimal`, `rmp_duality_eq_of_optimal`) |
| §III-C, Marginal cost `(5)`, Fig. 2 & Tables II–III | 790–846 | `MarginalCostChains.lean` (`marginalCostCombo`, `rmp_rampUpChain_of_kkt`, `rmp_rampDownChain_of_kkt`, `rmp_nspRampUpChain_duals`, `exists_rmpDualOptimal_neg_mc`, `fourHourNoRamp_optimal`, `fourHourRmp_dualOptimal_family`, `fourHourRmp_dualOptimal_mc_eq`, `fourHourRmp_paperMC_not_dualOptimal`, `fourHourRmp_demand_perturb_period4`) |
| §III-D & §IV-C, Network + Ramping `(6a)–(6h)` | 850–868, 1042–1055 | `NetworkRampingDispatch.lean`, `NetworkRampingDuality.lean` (`exists_rmpNwDualOptimal_of_isRmpNwFullOptimal`), `NetworkRampingAggregation.lean` (`rmpNwFull_decouples_of_optimal`, `rmpNwVariableLength_basisAgg_zero_error`, `rmpNw_twoBlock_concrete_exact`) |
| §IV-A, 3-Bus system, Table V, Fig. 4 | 871–928 | `ThreeBusBenchmark.lean` (`threeBusNetwork`, `threeBusBasis1_optimal`–`5_optimal`, `threeBusBasis5_contains_high_and_low_demand`, `not_linearlySeparable_threeBus_bases`, `singleBus_regimes_linearlySeparable`, `threeBus_tableV_reduction`, `threeBus_fiveBasis_exact_aggregation`) |
| §IV-B, Table VI, Case A, Case B, Table IX | 930–1041 | `MarginalCostChains.lean` (`tableVI_marginalCost_rows`); `RampingAggregation.lean` (`rmpHourlyBasisAgg_le_full`, `caseA_hourlyAgg_strict_gap`, `tableVII_caseA_arithmetic`, `rmpFull_decouples_of_optimal`, `rmpVariableLength_basisAgg_zero_error`, `rmpBlockAgg_zero_error`, `rmp_twoBlock_concrete_exact`, `tableVIII_tableIX_arithmetic`) |
| Appendix A, Algorithm 1 | 1081–1132 | `DualPartitionAlg.lean` (`rmp_mc_ne_vcT_implies_active_ramping`, `closestThermalMultiplier`, `exactThermalCoeff_eq_succ`, `alg1_closestMultiple_tableVI_comparison`, `intervalPartitionOfFlags`, `card_parts_intervalPartitionOfFlags`, `alg1_flags_of_dual_decouples`, `alg1_tableIII_decouples`) |

Note on `bare_jrnl.tex` line 926: the prose sentence *"for basis 1 ... while basis 5 are hours where L1 is at its limit"* refers to Basis 4 (`Papers.arxiv_2310_19369.threeBusBasis4`), preceding *"finally, basis 5 correspond to hours where both L1 and L2 are at their limit"*.

---

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2310_19369'
lake exe axioms --module 'Papers.arxiv_2310_19369'
```
