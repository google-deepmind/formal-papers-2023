# A Mixed-Integer Approximation of Robust Optimization Problems with Mixed-Integer Adjustments

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Jan Kronqvist, Boda Li, and Jan Rolfes, *"A mixed-integer approximation
of robust optimization problems with mixed-integer adjustments"*, `arXiv:2302.13962v2` (published in
*Optimization and Engineering*, DOI: `10.1007/s11081-023-09843-7`).

## Source & Attribution

- **Title**: *A mixed-integer approximation of robust optimization problems with mixed-integer adjustments*
- **Author(s)**: Jan Kronqvist, Boda Li, Jan Rolfes
- **Copyright**: Copyright © 2023 Jan Kronqvist, Boda Li, Jan Rolfes (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.13962 (`arXiv:2302.13962v2`); DOI: https://doi.org/10.1007/s11081-023-09843-7; Springer Mathematics Journals (Rank #176)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Notes

All definitions, intermediate lemmas, theorems, corollaries, and counterexamples in this directory
are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero custom
axioms or megatheorems. Empirical solver runtime benchmarks and sensitivity plots from Section 4
(`computational_results.tex`) are outside theorem scope, while the 5-bus network topology and 3am
operating point (`Fig: 5-bus_system`, `computational_results.tex:8-39`) and the monotonicity of the
renewable ambiguity set $\Omega(R)$ in the forecast-error parameter $R$ are formalized in
`Papers/arxiv_2302_13962/PowerSystemsWitnesses.lean` and
`Papers/arxiv_2302_13962/PowerSystemsModel.lean`.

### Formalization Notes

1. **Nonnegativity normalization $h \geq 0$ and coordinate shift in Theorems 1 and 2 (`Ass: bounds_on_h_and_beta`, `math_theory.tex:42-46,77,80`, `arXiv:2302.13962v2`)**:
   Assumption 1 (`Ass: bounds_on_h_and_beta`, `math_theory.tex:42-46`) places general box bounds
   $h^- \leq h \leq h^+$ on $\Omega$ without restricting the sign of $h$, whereas the bounded
   second-level reformulation Eq. (6) (`Obj: second-level_with_beta_bounds`, `math_theory.tex:77,80`)
   imposes $h \geq 0$ and notes the w.l.o.g. substitution $h \mapsto h - h^-$ (adjusting $b_0$ and
   $b_\Omega$). Without that coordinate shift, if $h$ takes negative values, the unshifted Eq. (5)
   can admit a feasible objective strictly below the worst-case third-level value
   (`Papers.arxiv_2302_13962.unshifted_eq5_fails_negative_h_counterexample`). The unshifted
   Theorems 1 and 2 (`Papers.arxiv_2302_13962.thm_linear_single_level_approximation_general`,
   `Papers.arxiv_2302_13962.sSup_sInf_thirdLevel_le_singleLevelMcCormickObj`,
   `Papers.arxiv_2302_13962.iSup_iInf_thirdLevel_le_singleLevelMcCormickObj`,
   `Papers.arxiv_2302_13962.thm_single_level_MIP_general`,
   `Papers.arxiv_2302_13962.triLevelWorstCaseValue_le_singleLevelMcCormickObj`, and
   `Papers.arxiv_2302_13962.triLevelRobustOptValue_le_singleLevelMcCormickObj`) therefore carry the
   explicit hypothesis `∀ h ∈ ambiguityPolytope AΩ BΩ bΩ, ∀ i, 0 ≤ h i` (which holds
   automatically in Section 3 via `Papers.arxiv_2302_13962.powerSystemAmbiguitySet_nonneg` and
   `Papers.arxiv_2302_13962.powerSystemAmbiguitySet_nonneg_of_rep` from Eq. (10),
   `powersystems_theory.tex:44-47`), while
   `Papers.arxiv_2302_13962.thm_linear_single_level_approximation_general_shifted`,
   `Papers.arxiv_2302_13962.thm_single_level_MIP_general_shifted`, and
   `Papers.arxiv_2302_13962.triLevelRobustOptValue_le_singleLevelMcCormickObj_shifted` formalize the
   coordinate-shifted reduction ($h \mapsto h - h^-$, $b_0 \mapsto b_0 + B_h^\top h^-$,
   $b_\Omega \mapsto b_\Omega - A_\Omega^\top h^-$, $h^- \mapsto 0$, $h^+ \mapsto h^+ - h^-$) for
   arbitrary signed $h \in \Omega$.
2. **Summed McCormick dual constraint (5c) and (8c) (`math_theory.tex:56,111`, `arXiv:2302.13962v2`)**:
   In the single-level McCormick LP relaxation (`Prob: McCormick_relaxation_three_level_program`,
   Eq. (5c)) and single-level MIP relaxation (`Prob: single_level_MIP_general`, Eq. (8c)), the dual
   constraint corresponding to $\beta \in \mathbb{R}^J$ in the McCormick-relaxed second-level LP
   (Eq. (7), `math_theory.tex:84-94`) sums the envelope terms over $i \in I$:
   $$B y + u_\beta^+ + u_\beta^- - \sum_{i \in I} \left(h_i^- \mathrm{env}_i^1 + h_i^+ \mathrm{env}_i^2 + h_i^+ \mathrm{env}_i^3 + h_i^- \mathrm{env}_i^4\right) \geq B_x x + b_0.$$
   When $|I| = 1$, the pointwise un-summed inequality is equivalent to the summed constraint
   (`Papers.arxiv_2302_13962.isSingleLevelMcCormickLPFeasibleUnsummed_iff_of_unique`), whereas for
   $|I| \geq 2$ the un-summed inequality is strictly stronger on dual variables and can drop the
   single-level LP objective below the second-level value
   (`Papers.arxiv_2302_13962.unsummed_constraint_5c_not_upper_bound_counterexample`). The summed
   constraint is used in `Papers.arxiv_2302_13962.thm_linear_single_level_approximation_general`
   and `Papers.arxiv_2302_13962.thm_single_level_MIP_general`.
3. **Upper-bound inequality $(*)$ vs. Ky Fan minimax remark (`math_theory.tex:140-147`, `arXiv:2302.13962v2`)**:
   In the proof of Theorem 2 (`Thm: single_level_MIP_general`), the headline upper bound
   $\min_{y' \in \{0,1\}^l} \max_{h \in \Omega} \min_{y \in \mathcal{Y}(x,h,y')} c^\top y \geq
   \max_{h \in \Omega} \min_{y \in \mathcal{Y}(x,h)} c^\top y$ holds unconditionally by the max-min
   inequality (`Papers.arxiv_2302_13962.max_min_binarySlice_le_min_max`,
   `Papers.arxiv_2302_13962.thm_single_level_MIP_general`). The supplemental remark applying Ky
   Fan's minimax theorem (`math_theory.tex:142-147`) to assert equality in $(*)$ holds when
   $\{0, 1\}^l$ is replaced by a convex domain (`Papers.arxiv_2302_13962.convexified_binarySlice_minimax_eq`),
   whereas over the non-convex discrete set $\{0, 1\}^l$ strict inequality can occur
   (`Papers.arxiv_2302_13962.discrete_binary_minimax_gap_counterexample` and
   `Papers.arxiv_2302_13962.weaklyConnected_discrete_minimax_gap_counterexample`).
4. **Lemma 1 dual multiplier bounds (`Lemma: betabounds_powerflow`, `powersystems_theory.tex:135-182`, `arXiv:2302.13962v2`)**:
   - **(a) Generator indexing across $\mathcal{N}_G$ and $\mathcal{N}_{DG}$**: In
     `powersystems_theory.tex:136,149`, $\beta_{i,t}^+$ is written with $r_i^{+, t}, r_i^{-, t}$
     sharing the index $i$ with $f_i^+, f_i^-$, whereas conventional generators $\mathcal{N}_G$ and
     distributed generators $\mathcal{N}_{DG}$ are distinct index sets in general (for instance,
     $\mathcal{N}_G = \{1, 4\}$ and $\mathcal{N}_{DG} = \{1, 5\}$ in `case5.m`, `Fig: 5-bus_system`,
     `computational_results.tex:6`). Accordingly, `Papers.arxiv_2302_13962.powerBetaUpperBound`
     defines $\beta_{i, t}^+ = \max(\{p_{sl}^t\} \cup \{r_g^{+, t}, r_g^{-, t} : g \in
     \mathcal{N}_G\}) - \min\{f_i^+, f_i^-\}$ via an `Option N_G` supremum, accommodating both
     $\mathcal{N}_G = \emptyset$ and $\mathcal{N}_G \neq \mathcal{N}_{DG}$.
   - **(b) Root-bus lower bound on Eq. (17) and congested-branch boundary**: The ray shift
     $P_{DG_k}^{t'} \mapsto P_{DG_k}^{t'} + \mu$, $P_{sl}^{t'} \mapsto P_{sl}^{t'} - \mu$
     (`powersystems_theory.tex:166-170`) preserves DC power flow balance and branch thermal limits
     when distributed generator $k$ sits at the root bus
     (`Papers.arxiv_2302_13962.rootBus_ray_shift_preserves_feasibility`,
     `Papers.arxiv_2302_13962.powerRootBus_recessionRay`), establishing the direct lower bound
     $p_{sl}^t - f_i^+ \leq \beta_{DG_i, t}$ for every dual-feasible point of Eq. (17)
     (`Papers.arxiv_2302_13962.powerThirdLevelDual_rootBus_lowerBound` and
     `Papers.arxiv_2302_13962.lemma_betabounds_powerflow`), alongside the penalized LP (19) and
     two-sided bounded LP (20) statements. When distributed generator $k$ sits at a non-root bus
     separated from the root bus by a thermally congested branch ($s_{e, \max} < P_{DG_k,
     \max}^{t'}$), $\beta_{DG_k, t'}^*$ can vanish and violate $p_{sl}^{t'} - f_k^+ \leq
     \beta_{DG_k, t'}^*$ (`Papers.arxiv_2302_13962.lemma_betabounds_congested_branch_counterexample`
     on concrete Section 3 matrices `powerA'`, `poweraDG`, `powerb`, `powerc`).
   - **(c) Direct Eq. (16)/(17) root-bus bounds via complementary slackness and upper-bound boundaries**:
     In `powersystems_theory.tex:152-181`, the upper bound $\beta_{DG} \leq \beta^+$ holds
     tautologically inside the modified LPs (19)–(20) via $\beta_{DG} + \gamma = \beta^+$. Directly
     on the original third-level primal/dual LPs (16)–(17),
     `Papers.arxiv_2302_13962.powerThirdLevelDual_rootBus_bounds_of_zeroGap` proves both
     $\beta_{i, t}^- \leq \beta_{DG_i, t}^* \leq \beta_{i, t}^+$ via zero-gap complementary slackness
     (`Papers.arxiv_2302_13962.powerThirdLevel_complementary_slackness`) whenever
     `dgBus i = rootBus`, $P_{DG_i, \min}^t < P_{DG_i, \max}^t$, and $0 \leq \beta_{i, t}^+$.
     Two concrete counterexamples on Eq. (16)–(17) demonstrate the necessity of these conditions for
     the unpenalized upper bound: when $\beta_{i, t}^+ < 0$, dual nonnegativity can force
     $\beta_{DG_i, t}^* = 0 > \beta_{i, t}^+$
     (`Papers.arxiv_2302_13962.lemma_betabounds_upper_neg_counterexample`), and at a non-root bus
     even when $0 \leq \beta_{i, t}^+$ and $P_{DG_i, \min}^t < P_{DG_i, \max}^t$, intertemporal
     battery storage coupling across periods can force $\beta_{DG_i, t}^* > \beta_{i, t}^+$
     (`Papers.arxiv_2302_13962.lemma_betabounds_upper_storage_counterexample`).
5. **5-bus benchmark rounding residual (`Fig: 5-bus_system`, `computational_results.tex:8-39`, `arXiv:2302.13962v2`)**:
   In Figure 1, the 2-decimal displayed branch flow $p_{14} = 1.53$ leaves a $0.01$ nodal balance
   residual at buses $b_1$ and $b_4$ (exact nodal balance holds across all five buses with
   $p_{14} = 1.54$; verified in `Papers.arxiv_2302_13962.case5_network_power_balance_witness`).

## Module Structure

- `Papers/arxiv_2302_13962/`: top-level umbrella module exporting all modules in
  `namespace Papers.arxiv_2302_13962`.
- `Papers/arxiv_2302_13962/Defs.lean`: Section 2 (`math_theory.tex`) problem formulations and
  building blocks (`triLevelWorstCaseValue`, `triLevelRobustOptValue`, `ambiguityPolytope`,
  `exists_box_bounds_of_isCompact`, `weaklyConnectedSet`, `weaklyConnectedFixedSlice`,
  `binaryFixingMatrix`, `isUnrestrictedIneqPrimalFeasible_affineDecisionRule_iff`, third-level
  primal/dual LPs, `SatisfiesHAndBetaBounds`, `IsBoundedSecondLevelFeasible`, and
  `IsMcCormickSlackWitness`).
- `Papers/arxiv_2302_13962/GeneralApproximation.lean`: Section 2 (`math_theory.tex`) single-level
  McCormick LP and MIP relaxations (`IsSingleLevelMcCormickLPFeasible`, `IsSingleLevelMIPFeasible`,
  `thm_linear_single_level_approximation_general`, `sSup_sInf_thirdLevel_le_singleLevelMcCormickObj`,
  `iSup_iInf_thirdLevel_le_singleLevelMcCormickObj`,
  `thm_linear_single_level_approximation_general_shifted`, `thm_single_level_MIP_general`,
  `triLevelWorstCaseValue_le_singleLevelMcCormickObj`,
  `triLevelRobustOptValue_le_singleLevelMcCormickObj`, `thm_single_level_MIP_general_shifted`,
  `triLevelRobustOptValue_le_singleLevelMcCormickObj_shifted`,
  `convexified_binarySlice_minimax_eq`, counterexamples
  `unsummed_constraint_5c_not_upper_bound_counterexample` /
  `unshifted_eq5_fails_negative_h_counterexample` /
  `weaklyConnected_discrete_minimax_gap_counterexample`, and `nonvacuity_generalApproximation`).
- `Papers/arxiv_2302_13962/PowerSystemsModel.lean`: Section 3 (`powersystems_theory.tex`) day-ahead
  scheduling (`IsDayAheadFeasible`, `dayAheadFeasibleSet`, `dayAheadObj`), renewable capacity
  ambiguity set (`IsPowerSystemAmbiguityMember`, `powerSystemAmbiguitySet`,
  `powerSystemAmbiguitySet_antitone_R`, `powerAmbiguityAΩ`, `powerAmbiguityBΩ`, `powerAmbiguitybΩ`,
  `mem_powerSystemAmbiguitySet_iff_ambiguityPolytope`), and intra-day DC power flow and storage
  constraints (11a)–(15g) (`IntraDaySchedule`, `IsIntraDayFeasible`, `IsIntraDayLPFeasible`,
  `intraDayObj`).
- `Papers/arxiv_2302_13962/PowerSystemsDuality.lean`: Section 3 third-level primal and dual LPs
  (`IsPowerThirdLevelPrimalFeasible`, `IsPowerThirdLevelDualFeasible`, `powerThirdLevelDualObj`,
  `IsPowerThirdLevelDualOptimal`, `powerThirdLevel_weak_duality`,
  `powerThirdLevel_complementary_slackness`), Lemma 1 bounds and penalized LP (18)–(20)
  (`powerBetaLowerBound`, `powerBetaUpperBound`, `isPenalizedPowerDualFeasible_empty_of_ray`,
  `penalizedPowerPrimalObj_ray_shift`, `rootBus_ray_shift_preserves_feasibility`,
  `lemma_betabounds_powerflow`), Remark 1 (`remark_powerBetaBounds_eq`), and single-level LP/MIP
  formulations (`IsPowerSingleLevelLPFeasible`, `powerSingleLevelObj`,
  `IsPowerSingleLevelMIPFeasible`).
- `Papers/arxiv_2302_13962/PowerSystemsMatrices.lean`, `PowerSystemsMulVec.lean`, and
  `PowerSystemsEquiv.lean`: concrete Section 3 constraint matrices (`powerA'`, `poweraDG`,
  `powerb`, `powerBx`, `powerb0`, `powerc`), schedule embeddings (`powerY'OfIntraDay`,
  `intraDayOfPowerY'`), exact row-wise evaluation (`powerA'_mulVec_add_poweraDG_mulVec`),
  schedule equivalences (`isPowerThirdLevelPrimalFeasible_power_iff_lpFeasible`,
  `isPowerThirdLevelFixedBinary_iff_intraDay`), and direct Eq. (16)/(17) root-bus Lemma 1 bounds
  (`powerThirdLevelDual_rootBus_lowerBound`, `powerThirdLevelDual_rootBus_bounds_of_zeroGap`).
- `Papers/arxiv_2302_13962/PowerSystemsBridges.lean`: bridges between Section 3 matrices/schedules
  and Section 2 (`powerSystemAmbiguitySet_nonneg_of_rep`, `powerSystemAmbiguitySet_nonneg`,
  `mem_weaklyConnectedSet_powerSec2_iff`, `mem_weaklyConnectedFixedSlice_powerSec2_iff`,
  `SatisfiesPowerLPAssumption1`, `SatisfiesPowerMIPAssumption1`, `powerRootBusRecessionRay`,
  `powerRootBus_recessionRay`, `triLevelPowerLPWorstCaseValue`, `triLevelPowerWorstCaseValue`,
  `triLevelPowerLPRobustOptValue`, `triLevelPowerRobustOptValue`).
- `Papers/arxiv_2302_13962/PowerSystemsWitnesses.lean`: Remark 1 exactness
  (`cor_powerSingleLevel_exact_of_remark`), concrete Lemma 1 counterexamples
  (`lemma_betabounds_congested_branch_counterexample`, `lemma_betabounds_upper_neg_counterexample`,
  `lemma_betabounds_upper_storage_counterexample`), and Section 4.1 5-bus case study verification
  (`case5_network_power_balance_witness`).
- `Papers/arxiv_2302_13962/PowerSystems.lean`: Section 3 umbrella exporting all Section 3
  modules together with Corollary 1 (`Cor: linear_single_level_approximation`,
  `cor_linear_single_level_approximation`, `cor_linear_single_level_approximation_robustOpt`),
  Corollary 2 (`Cor: single_level_MIP`, `cor_single_level_MIP_worstCase`, `cor_single_level_MIP`),
  and the 13-conjunct unconditional non-degenerate witness `nonvacuity_powerSystem` (explicitly
  instantiating `powerThirdLevelDual_rootBus_bounds_of_zeroGap` alongside
  `lemma_betabounds_powerflow`).
