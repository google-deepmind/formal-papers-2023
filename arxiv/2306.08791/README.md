# A Two-Player Resource-Sharing Game with Asymmetric Information (`arXiv:2306.08791v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Mevan Wijewardena and Michael J. Neely, *"A Two-Player Resource-Sharing Game
with Asymmetric Information"* (`arXiv:2306.08791v3`), verified under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record three statement discrepancies encountered while formalizing Mevan Wijewardena and
Michael J. Neely, *"A Two-Player Resource-Sharing Game with Asymmetric Information"*,
`arXiv:2306.08791v3` (`main_v3.tex`), together with the machine-checked
counterexamples in `Papers/arxiv-2306.08791/Errata.lean` and the corresponding adjustments in the
formalized proofs.

---

### 1. Point-Mass Conditional Strategy Function Under Continuous Rewards (`arXiv:2306.08791v3`, Appendix B & Appendix I)

- **Source location**: Appendix B (Eq. (44), `main_v3.tex` lines 1085–1110, proving Theorem 3) and
  Appendix I (`main_v3.tex` lines 1517–1524, proving Lemma 17).
- **Note**: Equation `(44)` defines the strategy
  function $P^A : \mathbb{R}^{a+d} \to \mathbb{R}^n$ via point-mass conditioning:
  $$P^A_k(\boldsymbol{x}, \boldsymbol{z}) = \begin{cases} \Pr\{\alpha^A = k \mid \boldsymbol{X} = \boldsymbol{x}, \boldsymbol{Z} = \boldsymbol{z}\} & \text{if } \Pr\{\boldsymbol{X} = \boldsymbol{x}, \boldsymbol{Z} = \boldsymbol{z}\} > 0, \\ 0 & \text{otherwise}, \end{cases}$$
  and line 1098 asserts $\alpha_k = \mathbb{E}\{P^{A,1}_k(\boldsymbol{X}, \boldsymbol{Z}) \mid \boldsymbol{Z}\}$
  and $\psi_l = \mathbb{E}\{W_l P^{A,1}_l(\boldsymbol{X}, \boldsymbol{Z}) \mid \boldsymbol{Z}\}$.
  Appendix I (lines 1517–1522) reuses the same definition under the
  explicit assumption that $W_1$ has a continuous cumulative distribution function. Because Section 2
  allows general nonnegative finite-variance real-valued reward vectors $(W_1, \dots, W_n)$ (and
  Section 5 as well as Appendix H.2 work with continuous exponential and continuous-CDF rewards),
  $\Pr\{\boldsymbol{X} = \boldsymbol{x}, \boldsymbol{Z} = \boldsymbol{z}\} = 0$ for every
  $(\boldsymbol{x}, \boldsymbol{z}) \in \mathbb{R}^{a+d}$ whenever $\boldsymbol{X}$ has an atomless
  distribution. In that setting $P^A_k$ vanishes identically, so its conditional expectation is $0$
  rather than $p^A_k$.
- **Machine-checked counterexample**: `Papers.arxiv_2306_08791.appendixB_pointMass_counterexample`
  in `Papers/arxiv-2306.08791/Errata.lean` constructs a single-resource model ($a = 1$, $b = c = d = 0$)
  on `CexSpace` with product uniform measure `cexMeasure`, nonnegative bounded reward
  $W_0 \sim \mathrm{Unif}[0, 1)$ (`cexW`), independent randomization variables
  $U^A, U^B \sim \mathrm{Unif}[0, 1)$ (`cexUA`, `cexUB`), and the constant pure strategy
  `cexStrategyA`, verifying all standing hypotheses of Section 2 while proving
  `pointMassStrategyFun ... = 0` everywhere (`cex_pointMassStrategyFun_eq_zero`),
  $\int P^A_0(X, Z)\,d\mu = 0$, and `probA ... = 1` (`cex_probA_cexStrategyA_eq_one`).
- **Resolution in formalization**: Both Theorem 3 and Lemma 17
  hold as stated without modification to their hypotheses or conclusions:
  - In `Papers/arxiv-2306.08791/WorstCaseConvex.lean`, `convex_achievableSet` proves convexity of
    $\mathcal{G}^A$ directly by splitting the randomization interval $U^A \in [0, 1)$ at $\lambda$ and
    rescaling $[0, \lambda)$ and $[\lambda, 1)$ onto $[0, 1)$ (`mixStrategyA`), which preserves the
    Lebesgue integral identities `probA_mixStrategyA` and `rewardMassA_mixStrategyA` for arbitrary
    discrete, continuous, or mixed reward distributions.
  - In `Papers/arxiv-2306.08791/SinglePrivateInfo.lean`, `rewardMassA_le_condTailMass` proves Lemma 17
    directly from the integral definitions of `probA` and `rewardMassA` and the
    pointwise threshold inequality around the upper $(1 - p_1)$-quantile `ProbabilityTheory.upperInvCdf`.

---

### 2. Omitted Convexity of $\mathcal{C}$ in the Bregman Push-Back Lemma (`arXiv:2306.08791v3`, Section 4.2)

- **Source location**: Section 4.2, Lemma 5 (`main_v3.tex`
  lines 417–436).
- **Note**: Lemma 5 states that if
  $\mathcal{G} \subset \mathbb{R}^n$ is convex with nonempty interior $\mathcal{G}^0$,
  $\mathcal{C} \subset \mathcal{G}$ intersects $\mathcal{G}^0$ (with
  $\mathcal{C}^0 = \mathcal{C} \cap \mathcal{G}^0$), $\omega : \mathcal{G} \to \mathbb{R}$ is
  continuously differentiable on $\mathcal{G}^0$, $g : \mathcal{G} \to \mathbb{R}$ is convex,
  $\alpha > 0$, $\boldsymbol{y} \in \mathcal{C}^0$, and
  $\boldsymbol{x}^* \in \arg\min_{\boldsymbol{x} \in \mathcal{C}} \big(g(\boldsymbol{x}) + \alpha D_\omega(\boldsymbol{x} \Vert \boldsymbol{y})\big)$
  also lies in $\mathcal{C}^0$, then
  $$g(\boldsymbol{x}^*) + \alpha D_\omega(\boldsymbol{x}^* \Vert \boldsymbol{y}) \leq g(\boldsymbol{z}) + \alpha D_\omega(\boldsymbol{z} \Vert \boldsymbol{y}) - \alpha D_\omega(\boldsymbol{z} \Vert \boldsymbol{x}^*)$$
  for all $\boldsymbol{z} \in \mathcal{C}$. The statement omits the hypothesis that the constraint set
  $\mathcal{C}$ is convex (present in the cited reference Wei, Yu, and Neely, 2020). Without convexity
  of $\mathcal{C}$, variations $(1 - t)\boldsymbol{x}^* + t\boldsymbol{z}$ leave $\mathcal{C}$ and the
  variational inequality can fail.
- **Machine-checked counterexample**: `Papers.arxiv_2306_08791.pushBack_nonconvex_counterexample`
  and `Papers.arxiv_2306_08791.exists_pushBack_nonconvex_counterexample` in
  `Papers/arxiv-2306.08791/Errata.lean` take $\mathcal{G} = \mathbb{R}$,
  $\mathcal{C} = \{1, 3\} \subset \mathbb{R}$, $\omega(x) = x^2$ (so
  $D_\omega(x \Vert y) = (x - y)^2$ by `bregmanDivergence_sq_real`), $g(x) = 3x$, $\alpha = 1$,
  $y = 3$, $x^* = 1$, and $z = 3$. Every stated hypothesis of Lemma 5
  holds ($1 \in \arg\min_{x \in \{1, 3\}} (3x + (x - 3)^2)$ since $7 < 9$), whereas the left-hand side
  equals $7$ and the right-hand side equals $5$.
- **Resolution in formalization**:
  - In `Papers/arxiv-2306.08791/AlgorithmOne.lean`, `bregmanPushBack` and `bregmanPushBack_interior`
    include the explicit convexity hypothesis `Convex ℝ C`. Both downstream applications in the paper
    use convex constraint sets — the coordinate box $\mathcal{K}$ (`boxSet`) in problem `(P3)`
    (`p3Obj_pushBack_le`) and the probability simplex $\mathcal{I}$ (`probSimplexSet n`) in Appendix
    H.1 (`mdStep_pushBack_le`, alongside `probSimplexSet_inter_interior_nonneg_eq_positiveSimplexSet`
    and `bregmanDivergence_negEntropy_eq_discreteKLDiv`) — so Theorem 4
    and Lemma 14 require no extra assumptions.

---

### 3. Monotonicity Direction of the Upper-Tail Reward Mass in Appendix H.2 (`arXiv:2306.08791v3`, Appendix H.2)

- **Source location**: Appendix H.2 (`main_v3.tex` line 1507,
  immediately after problem `(P5)`).
- **Note**: Line 1507 states: *"It can be shown that
  $\mathbb{E}\{W_1 \mid F_{W_1}(W_1) \geq 1 - p_1\}p_1$ is concave and non-increasing in $p_1$. Hence
  (P5) is also a convex optimization problem since $f$ is entry-wise, non-decreasing, and concave."*
  While the conditional average $\mathbb{E}\{W_1 \mid F_{W_1}(W_1) \geq 1 - p_1\}$ is non-increasing
  in $p_1 \in (0, 1]$, multiplying by $p_1$ yields the upper-tail integral
  $\int_{\{F_{W_1}(W_1) \geq 1 - p_1\}} W_1 \, d\mu$, which is **non-decreasing** (`MonotoneOn`) in
  $p_1 \in [0, 1]$ whenever $W_1 \geq 0$ (and strictly increasing whenever $\mathbb{E}[W_1] > 0$).
- **Machine-checked counterexample**: `Papers.arxiv_2306_08791.condTailMass_not_antitoneOn_cex` in
  `Papers/arxiv-2306.08791/Errata.lean` verifies on `(CexSpace, cexMeasure, cexW)` with
  $W_0 \sim \mathrm{Unif}[0, 1)$ that $W_0$ has a continuous CDF (`continuous_cdf_cexW_zero`),
  `condTailMass cexMeasure cexW 0 0 = 0`, and `condTailMass cexMeasure cexW 0 1 = 1 / 2`, refuting
  `AntitoneOn (condTailMass cexMeasure cexW 0) (Set.Icc 0 1)`.
- **Resolution in formalization**: In `Papers/arxiv-2306.08791/SinglePrivateInfo.lean`,
  `monotoneOn_condTailMass` proves `MonotoneOn (condTailMass μ W k₁) (Set.Icc 0 1)` under $W_{k_1} \geq 0$,
  `concaveOn_condTailMass` proves `ConcaveOn ℝ (Set.Icc 0 1) (condTailMass μ W k₁)`, and
  `concaveOn_worstCaseObj_p5` combines concavity of `condTailMass` with coordinatewise monotonicity
  and concavity of `worstCaseObj` (Theorem 2) to establish concavity of the `(P5)` objective on
  `probSimplexSet n`.

## Source & Attribution

- **Title**: *A Two-Player Resource-Sharing Game with Asymmetric Information*
- **Author(s)**: Mevan Wijewardena, Michael J. Neely
- **Copyright**: Copyright © 2023 Mevan Wijewardena, Michael J. Neely (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.08791 (`arXiv:2306.08791v3`, `main_v3.tex`); arXiv cs.GT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized version**: `arXiv:2306.08791v3` (`main_v3.tex`, lines 1–1534).
- **Coverage**: Every mathematical definition, lemma, theorem, corollary, algorithm, and proof appendix in Sections 2–4 and Appendices A–J of `arXiv:2306.08791v3` is formalized inside `namespace Papers.arxiv_2306_08791`. Section 5 consists purely of numerical simulation plots and contains no mathematical statements to formalize.
- **Statement discrepancies**: Three statement discrepancies in the preprint (the point-mass conditional strategy function in Appendices B and I under continuous reward distributions, the omitted convexity assumption on $\mathcal{C}$ in Lemma 5, and the monotonicity sign slip for $\mathbb{E}\{W_1 \mid F_{W_1}(W_1) \geq 1 - p_1\}p_1$ in Appendix H.2) are documented with compiling counterexamples in `## Formalization Notes` and `Papers/arxiv-2306.08791/Errata.lean`, alongside proofs of the paper's main theorems on general probability spaces.

## Shared Mathematical Carriers

The formalization states its definitions and theorems directly on shared library carriers:

- **Measure & probability theory (`Mathlib`, `TauCeti`, `PaperLib`)**: `MeasureTheory.Measure`, `MeasureTheory.IsProbabilityMeasure`, `MeasureTheory.condExp`, `ProbabilityTheory.iIndepFun`, `ProbabilityTheory.IndepFun`, `MeasureTheory.Measure.infinitePi`, `ProbabilityTheory.IsProbDist`, `ProbabilityTheory.cdf`, `ProbabilityTheory.genInvCdf`, `ProbabilityTheory.upperInvCdf`, and `MeasureTheory.NullSingletonClass`.
- **Game theory (`PaperLib.Optimization.GameTheory`)**: `GameTheory.IsBestResponse`, `GameTheory.IsEpsNashEquilibriumOn`, and `GameTheory.IsExactPotential`.
- **Convex & Bregman optimization (`Mathlib`, `PaperLib.Optimization`, `TauCeti.InformationTheory`)**: `ConvexOn`, `ConcaveOn`, `IsMinOn`, `IsMaxOn`, `Set.projIcc`, `BoxProjection.extendedScalarBoxProj`, `BoxProjection.extendedEuclideanBoxProj`, `bregmanDivergence`, `Optimization.bregmanProxObj`, and `InformationTheory.klDiv` (with Pinsker's inequality `TauCeti.two_mul_sq_measureReal_sub_le_klDiv`).

## Module Architecture

All declarations live in `namespace Papers.arxiv_2306_08791` under `Papers/arxiv_2306_08791/`:

| Module | Source Coverage (`main_v3.tex`) | Key Contents |
|:--- |:--- |:--- |
| `Defs.lean` | Section 2 & Section 4 setup | `ResourcePartition`, `StrategyA`/`StrategyB`, `argMaxFin`, `utilityA`/`utilityB`, `condUtilityA`/`condUtilityB`, `worstCaseObj`, `probSimplexSet`, `achievableSet` |
| `PotentialGame.lean` | Section 2 (Eqs. 118, 122) & Section 3 (lines 124–181) | Conditional utility disintegrations, `bestResponseA`/`bestResponseB` (`lemma:best_response`), exact potential `potentialFun` (`thm:pot_f`), iterative best-response $\epsilon$-Nash convergence |
| `WorstCaseConvex.lean` | Section 4 (lines 182–281), Appendices A & B | `worstCaseStrategyB` (`lemma:worst_case_strategy`), concavity/monotonicity/Lipschitz properties of `worstCaseObj` (`lemma:obj_cvx`), convexity and $a = 0$ characterization of `achievableSet` (`lemma:4`) |
| `ExplicitZeroInfo.lean` | Section 4.1 & Appendix C | Explicit water-filling solution `explicitSol` for $a = b = d = 0$ (`lemma:a0b0explicit`, `lemma:a0b0_1`–`lemma:a0b0_3`) and non-uniqueness example |
| `AlgorithmOne.lean` | Section 4.2, `(P3)`, Appendices E, F, G | `thresholdStrategy`, `onlineObj`/`onlineSubgrad`, box projection `p3Sol`, repaired `bregmanPushBack`, Algorithm 1 recursion (`algo1Q`, `algo1Gamma`), `bound_on_nabla`, `max_avg_algo1Gamma_sub_algo1XVec_le`, `algo1Q_le` |
| `RolloutDrift.lean` | Section 4.2 & Appendix D | Stochastic rollout trajectories (`algo1RolloutQ`, `algo1RolloutGamma`, `algo1RolloutXVec`), constants `algo1D1`–`algo1D3`, filtration independence, quadratic Lyapunov drift `lyapunovDrift_le` (`lemma:drf_prf`) |
| `DriftPlusPenalty.lean` | Section 4.2 (lines 376–551) | Mixture strategy `algo1MixedStrategy`, Eq. (395) (`worstCaseObj_avg_expectedXVec_eq`), `worstCaseObj_avg_gamma_le` (`lemma:final_step`), main guarantee `algo1_worstCase_perf_eval` (`lemma:perf_eval`), and $O(\epsilon)$ scaling `algo1_eps_optimal_of_params` |
| `MirrorDescentZeroInfo.lean` | Appendix H.1 (lines 1360–1481) | Entropic mirror descent `mdStep`/`mdTraj` (Algorithm 2), KL divergence `InformationTheory.discreteKLDiv` and Pinsker bound `sq_l1_le_two_mul_discreteKLDiv`, `mdStep_objective_ge` (`lemma:bound_on_left`), `expected_sup_sq_mdSubgrad_le` (`lemma:bound_grad`), `mdTraj_avg_worstCaseObj_ge` and `mdTraj_eps_optimal_of_params` (`lemma:bregman_a_0`) |
| `SinglePrivateInfo.lean` | Appendices H.2, I, J (lines 1482–1531) | Upper-tail reward mass `condTailMass`, `rewardMassA_le_condTailMass` (`col:3_1`), `tailThresholdStrategyA` and `condTailMass_mem_achievableSet` (`col:3_2`), equivalence to `(P5)` (`isMaxOn_worstCaseObj_p5_iff`) |
| `Errata.lean` | Appendices B & I, Lemma `lemma:push_back`, Appendix H.2 | Counterexamples `appendixB_pointMass_counterexample`, `pushBack_nonconvex_counterexample`, and `condTailMass_not_antitoneOn_cex` |
| `CanonicalRollout.lean` | Sections 3–4 & Appendix H | Infinite-product rollout instantiations (`algo1_worstCase_perf_eval_canonical`, `mdTraj_avg_worstCaseObj_ge_canonical`) and joint continuous-reward non-vacuity (`fourClassGame_joint_nonvacuity`, `zeroPrivateInfo_md_nonvacuity`, `singlePrivateInfo_cdf_nonvacuity`) |

## Source-to-Lean Declaration Map

| Source Item (`main_v3.tex`) | Lean Declaration(s) |
|:--- |:--- |
| Section 2 conditional utilities (Eqs. 118, 122) | `integral_pluggedUtilityA_eq_condUtilityA`, `integral_pluggedUtilityB_eq_condUtilityB`, `condExp_utilityA_ae_eq`, `condExp_utilityB_ae_eq` |
| Lemma 1 | `isBestResponse_bestResponseA`, `isBestResponse_bestResponseB`, `condUtilityA_le_bestResponseA`, `condUtilityB_le_bestResponseB` |
| Theorem 1 & $\epsilon$-Nash convergence (line 181) | `potentialFun_eq_condUtilityA_add`, `potentialFun_eq_condUtilityB_add`, `isExactPotential_potentialFun`, `potentialFun_le`, `iterBestResponseSeq_reaches_isEpsNashEquilibriumOn`, `iterBestResponseSeq_isEpsNashEquilibriumOn_floor` |
| Lemma 2 | `condUtilityA_eq_worstCase`, `isPureStrategyB_worstCaseStrategyB`, `condUtilityA_worstCaseStrategyB_eq_worstCaseObj`, `condUtilityA_worstCaseStrategyB_le` |
| Theorem 2 (Appendix A) | `concaveOn_worstCaseObj`, `worstCaseObj_monotone`, `abs_worstCaseObj_sub_le` |
| Theorem 3 (Appendix B) | `convex_achievableSet`, `snd_image_achievableSet_eq_probSimplexSet`, `achievableSet_eq_univ_prod_probSimplexSet_of_A_eq_empty` |
| Lemma 3 & Lemmas 10–12 | `isMaxOn_p2Obj_explicitSol`, `explicitSol_mem_probSimplexSet`, `isMaxOn_p2Obj_of_p2_1`, `isMaxOn_p2_1_of_p2_2`, `explicitMu_nonneg`, `sum_explicitMu`, `explicitSol_nonunique_finTwo` |
| Algorithm 1 & Subproblem `(P3)` closed-form projection | `algo1Q`, `algo1Gamma`, `algo1Action`, `algo1XVec`, `p3Sol_eq_extendedScalarBoxProj`, `p3Sol_eq_extendedEuclideanBoxProj`, `isMinOn_p3Obj_p3Sol`, `p3Obj_eq_bregmanProxObj_half_norm_sq` |
| Lemma 4 (Appendix D) | `lyapunovDrift_le` |
| Lemma 5 | `bregmanPushBack`, `euclideanPushBack_le`, `p3Obj_pushBack_le` (see `## Formalization Notes`) |
| Lemma 6 (Appendix E) | `bound_on_nabla` |
| Lemma 7 | `worstCaseObj_avg_gamma_le` |
| Lemma 8 (Appendix F) | `sum_algo1Gamma_sub_algo1XVec_le`, `max_avg_algo1Gamma_sub_algo1XVec_le`, `max_avg_expected_algo1RolloutGamma_sub_XVec_le` |
| Lemma 9 & Lemma 13 (Appendix G) | `algo1Q_succ_le_add`, `algo1Gamma_succ_eq_zero_or_le`, `algo1Gamma_eq_zero_of_algo1Q_ge`, `algo1Q_le` |
| Theorem 4 & $O(\epsilon)$ choice | `algo1_worstCase_perf_eval`, `algo1_eps_optimal_of_params`, `algo1_worstCase_perf_eval_canonical`, `algo1_eps_optimal_canonical` |
| Algorithm 2 & Lemmas 14–16 | `mdStep_mem_positiveSimplexSet`, `isMinOn_mdStep`, `mdStep_pushBack_le`, `mdStep_objective_ge`, `expected_sup_sq_mdSubgrad_le`, `mdTraj_avg_worstCaseObj_ge`, `mdTraj_eps_optimal_of_params`, `mdTraj_avg_worstCaseObj_ge_canonical`, `mdTraj_eps_optimal_canonical` |
| Lemmas 17–18 & Problem `(P5)` (Appendix H.2) | `rewardMassA_le_condTailMass`, `condTailMass_mem_achievableSet`, `worstCaseObj_mergedMoment_le_condTailMass`, `isMaxOn_worstCaseObj_p5_iff` |
