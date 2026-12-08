# Formalization of arXiv:2302.13710v1 — *Global Algorithms for Mean-Variance Optimization in Markov Decision Processes*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Paper**: Li Xia and Shuai Ma, *Global Algorithms for Mean-Variance Optimization in Markov Decision Processes* ([arXiv:2302.13710v1](https://arxiv.org/abs/2302.13710); published in *Mathematics of Operations Research*, DOI: [10.1287/moor.2023.0176](https://doi.org/10.1287/moor.2023.0176))
- **Source**: `Global_MV_MDP_v12.tex`
- **Package modules**: `Papers/arxiv_2302_13710/` (`Papers.arxiv_2302_13710`)
- **Reusable `PaperLib` Foundations**:
  - `PaperLib.Probability.MarkovChain.{Unichain,FundamentalMatrix}`
  - `PaperLib.Probability.Decision.MarkovDecisionProcess.{UnichainAverageCost,UnichainLP,ParametricLP}`
  - `PaperLib.Probability.Decision.RiskMeasure`
- **Verification**: `0` errors, `0` warnings, `0` `sorry`s, standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Global Algorithms for Mean-Variance Optimization in Markov Decision Processes*
- **Author(s)**: Li Xia, Shuai Ma
- **Copyright**: Copyright © 2023 Li Xia, Shuai Ma (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.13710 (`arXiv:2302.13710v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Highlights & Architectural Design

1. **Steady-State Mean-Variance Foundations & Bilevel Equivalence (`MeanVarianceMDP.lean`)**:
   - Formalized long-run mean $\mu^\pi, \mu^d$ (`mvStochMean`, `mvMean`) and variance $\sigma^\pi, \sigma^d$ (`mvStochVar`, `mvVar`), unconditional Cesàro ergodic limits (`tendsto_cesaro_mvMean`, `tendsto_cesaro_mvVar`), and non-Cesàro time-marginal ergodic limits under closed-class or global aperiodicity (`tendsto_timeMarginal_mvMean_of_isAperiodic_on_closedClass`, `tendsto_timeMarginal_mvVar_of_isAperiodic_on_closedClass`).
   - Formalized the combined objective `(P0)` (`mvObj`, `mvOptVal`), Pareto efficiency (`isParetoEfficient_of_mvObj_eq_mvOptVal`), supporting tangent lines of slope $\beta$ (`mvMean_sub_mul_mvVar_le_of_mvObj_eq_mvOptVal`), pseudo-variance distortion $\tilde{\sigma}^d(y) - \sigma^d = (y - \mu^d)^2$ (`mvPseudoVar_sub_mvVar`), the Rockafellar–Uryasev variational formula on the induced stationary reward law (`mvRewardMeasure`, `isLeast_range_rockafellarUryasevObj_mvRewardMeasure`), bilevel MDP equivalence over $\mathbb{R}$, $[\underline{r}, \overline{r}]$, and $\{\mu^d : d \in \mathcal{D}\}$ (`isLeast_range_mvPseudoOptVal`, `isLeast_image_mvPseudoOptVal_Icc`, `isLeast_image_mvPseudoOptVal_meanRange`, `bilevel_minimizer_spec`), deterministic policy optimality over randomized stationary policies (`isLeast_mvStochObj_of_nonneg`), and augmented occupancy LP equivalence (`isLeast_mvObj_unichainOccupancyLP`).
2. **Parametric LP Sensitivity, Piecewise Quadratic Value & Fixed Points (`Sensitivity.lean`)**:
   - Reduced the auxiliary MDP $\mathcal{M}(y)$ to the parametric LP `(c₀ + y • c₁) + β y²` (`mvPseudoOptVal_sub_sq_eq_paramLPVal`), proved fundamental-matrix / Poisson multiplier formulas (`mvPotential_base_eq_fundamental_mulVec`, `mvPotential_slope_eq_fundamental_mulVec`) and Remark 2 advantage duality $\zeta = -\tilde{A}^d$ (`unichainReducedCost_mvAuxCost_eq_neg_advantage`), characterized critical-point endpoints (`unichainParamLower_mvCost_eq_coe`, `unichainParamUpper_mvCost_eq_coe`) and finite critical-point partitions (Lemma 2), established continuity, per-piece convex quadraticity, and global concavity of $\tilde{\eta}^*(y) - \beta y^2$ (`continuous_mvPseudoOptVal`, `convexOn_mvPseudoOptVal_Icc_piece`, `exists_critical_intervals_mvPseudoOptVal_convex_quadratic_Icc`, `concaveOn_mvPseudoOptVal_sub_sq`), proved the fixed-point necessary condition (`eq_mvMean_of_isLocalMin_mvPseudoOptVal`) and non-local-minimum critical-point behavior (`not_isLocalMin_of_critical_left_fixedPoint`, `invertedTriangle_fixedPoint_not_localMin`), and proved a compiling `Fin 2 × Bool` counterexample to literal global convexity in Lemma 3 (`not_convexOn_mvPseudoOptVal_nonConvexCurve`).
3. **Policy Dominance, Fixed-Point Iteration & Large-`β` Limit (`PolicyDominance.lean`)**:
   - Proved weak and strict square-area dominance (Lemma 4, including $\beta = 0$ at $w = 1$ and pure variance $\beta = 1, w = 0$), half-plane slope-$\beta$ dominance (Lemma 5, including `mvObj_le_of_mvMean_mem_Iic` and `mvObj_le_iff_mem_dominatedHalfPlane`) with sharpness counterexamples for $\beta \le 0$ and $w = 0$, monotone descent and $\le |\mathrm{range}\,\mu|$-step fixed-point convergence of Remark 3 (`exists_mvFixedPointSeq_fixed_le_card_image`) alongside a suboptimal local-optimum trap witness (`localOptTrap_witness`), and exact finite-threshold variance minimization for sufficiently large $\beta$ (`exists_mvVar_eq_min_of_large_beta`, `tendsto_mvOptVal_div_atTop`).
4. **Bounded-Interval Domain Shrinking & Global Algorithms 1 & 1-Plus (`DomainShrinking.lean`, `GlobalAlgorithm.lean`)**:
   - Formalized exact bounded-interval domain arithmetic (`MVInterval`, `MVDomain`) and proved strict descent of the interval-and-mean potential `activeCount` (`D.intervals.length + 2 * |(image μ) ∩ D|`).
   - Proved global optimality (`Theorem 1`: `mvAlgo1_correct`, `mvAlgo1_greedy_correct`), $\le 2 |\mathrm{image}\,\mu| + 1 \le 2 |\mathcal{D}| + 1$ finite convergence (`Corollary 1`: `mvAlgo1_steps_le_card_image`, `mvAlgo1_steps_le`), pure-variance `Remark 4` specialization (`mvAlgo1Var`, `mvAlgo1Var_correct`), `Algorithm 1-Plus` (Eq. (26): `mvAlgo1Plus`, `mvAlgo1Plus_correct`, `mvAlgo1Plus_greedy_correct`), an exact $5$-step worst-case `Fig. 4` witness (`fig4_worstCase_witness`), and a $3 < 5$ speedup witness for `Algorithm 1-Plus` (`fig4_algo1Plus_speedup_witness`).
5. **Pure-Variance Sensitivity, General `(β, w)` Fixed Points & Witnesses (`VarianceAndWitnesses.lean`)**:
   - Proved the period-$2$ unichain counterexample to non-Cesàro time-marginal convergence without aperiodicity (`not_tendsto_timeMarginal_periodicUnichainMDP`) and the $\beta = 0$ fixed-point sharpness witness (`posMvMDP_beta_zero_fixedPoint_sharpness`).
   - Extended critical-interval sensitivity, continuity, per-piece convexity, quadratic-subtracted concavity, local-minimum fixed points, and $\le |\mathrm{range}\,\mu|$-step fixed-point termination to general $(\beta, w)$ (`mvPseudoGenOptVal`, `mvPseudoGenFixedPointSeq`) and pure steady-state variance ($\beta = 1, w = 0$, `Remark 4`).
6. **Multi-Period Binomial Inventory Control Experiment (`InventoryExperiment.lean`)**:
   - Modeled the capacity-$C$ multi-period binomial inventory control MDP directly on Mathlib's `ProbabilityTheory.binomial`, proved `IsUnichainMDP` and closed-class aperiodicity via one-step Doeblin minorization at state $0$ under $0 < p$ (and sharpness at $p = 0$), computed the exact admissible policy count $(C + 1)!$ (`fintype_card_inventoryAdmissiblePolicy`), proved order-clamping equivalence to `mvOptVal` (`mvOptVal_inventory_eq_min_admissible`), verified the default $C = 4, p = 3/5$ instance (`120` admissible policies, optimal policy $d^* = (2, 0, 2, 1, 0)$ with $\eta^* \approx 4.500$ and $y^* \approx -3.891$ in `mvOptVal_inventoryDefault_eq` and `inventoryDefault_optPolicy_witness`), and proved reward-scaling invariance (`r' = k r`, `β' = β / k`).

## Source-to-Lean Correspondence

| Paper Item (`arXiv:2302.13710v1`) | Primary Lean Module(s) | Key Declarations (`Papers.arxiv_2302_13710.*`) |
| :--- | :--- | :--- |
| Sec. 2 (Eqs. (3)–(4), Fig. 1) | `MeanVarianceMDP.lean`, `VarianceAndWitnesses.lean` | `mvMean`, `mvVar`, `tendsto_cesaro_mvMean`, `tendsto_cesaro_mvVar`, `tendsto_timeMarginal_mvMean_of_isAperiodic_on_closedClass`, `not_tendsto_timeMarginal_periodicUnichainMDP`, `mvObj`, `mvOptVal`, `isParetoEfficient_of_mvObj_eq_mvOptVal`, `mvMean_sub_mul_mvVar_le_of_mvObj_eq_mvOptVal` |
| Sec. 3 (Eqs. (5)–(7), `Remark 1`) | `MeanVarianceMDP.lean` | `mvPseudoVar`, `mvPseudoVar_sub_mvVar`, `isLeast_range_mvPseudoVar`, `mvRewardMeasure`, `isLeast_range_rockafellarUryasevObj_mvRewardMeasure` |
| Sec. 3 (`Lemma 1`, Eqs. (8)–(10)) | `MeanVarianceMDP.lean` | `mvAuxCost`, `mvPseudoOptVal`, `isLeast_range_mvPseudoOptVal`, `isLeast_image_mvPseudoOptVal_Icc`, `isLeast_image_mvPseudoOptVal_meanRange`, `bilevel_minimizer_spec`, `isLeast_mvStochObj_of_nonneg`, `isLeast_mvObj_unichainOccupancyLP` |
| Sec. 3 (`Lemma 2`, Eqs. (11)–(19), `Remark 2`) | `Sensitivity.lean` | `mvPseudoOptVal_sub_sq_eq_paramLPVal`, `isDualFeasible_mvAuxCost_iff`, `unichainParamLower_mvCost_eq_coe`, `unichainParamUpper_mvCost_eq_coe`, `exists_critical_intervals_mvPseudoOptVal_Icc`, `exists_critical_intervals_mvPseudoOptVal_ereal` |
| Sec. 3 (Eq. (20), `Lemma 3`, Eq. (21), Fig. 2) | `Sensitivity.lean`, `VarianceAndWitnesses.lean` | `mvPseudoOptVal_eq_inf'_quadratic`, `continuous_mvPseudoOptVal`, `convexOn_mvPseudoOptVal_Icc_piece`, `exists_critical_intervals_mvPseudoOptVal_convex_quadratic_Icc`, `concaveOn_mvPseudoOptVal_sub_sq`, `not_convexOn_mvPseudoOptVal_nonConvexCurve`, `eq_mvMean_of_isLocalMin_mvPseudoOptVal`, `not_isLocalMin_of_critical_left_fixedPoint`, `invertedTriangle_fixedPoint_not_localMin`, `posMvMDP_beta_zero_fixedPoint_sharpness` |
| Sec. 3 (`Lemma 4`, `Remark 3`, `Lemma 5`, Figs. 3 & 5) | `PolicyDominance.lean` | `mvObj_le_of_optimal_mvPseudoObj`, `mvObj_lt_of_optimal_mvPseudoObj`, `mvObj_le_of_mvMean_le_sub_mul_mvVar`, `mvObj_le_of_mvMean_mem_Iic`, `mvObj_le_of_mvVar_add_div_le`, `mvObj_le_iff_mem_dominatedHalfPlane`, `mvFixedPointSeq`, `exists_mvFixedPointSeq_fixed_le_card`, `localOptTrap_witness` |
| Sec. 3 (`Algorithm 1`, `Theorem 1`, `Corollary 1`, Fig. 4, Eq. (26), `Remark 4`) | `DomainShrinking.lean`, `GlobalAlgorithm.lean`, `PolicyDominance.lean`, `VarianceAndWitnesses.lean` | `MVInterval`, `MVDomain`, `mvAlgo1`, `mvAlgo1Var`, `mvAlgo1Plus`, `mvAlgo1_correct`, `mvAlgo1_greedy_correct`, `mvAlgo1_steps_le`, `mvAlgo1Plus_correct`, `mvAlgo1Plus_greedy_correct`, `fig4_worstCase_witness`, `fig4_algo1Plus_speedup_witness`, `exists_mvVar_eq_min_of_large_beta`, `exists_critical_intervals_mvVar_Icc`, `exists_mvVarFixedPointSeq_fixed_le_card_image` |
| Sec. 4 (default $C = 4$, $(C + 1)!$, scaling) | `InventoryExperiment.lean` | `inventoryKernel`, `isUnichainMDP_inventoryKernel`, `isAperiodic_inventoryKernel_closedClass`, `inventoryReward`, `fintype_card_inventoryAdmissiblePolicy`, `mvOptVal_inventory_eq_min_admissible`, `inventoryDefault_witness`, `inventoryDefaultOptPolicy`, `mvOptVal_inventoryDefault_eq`, `inventoryDefault_optPolicy_witness`, `mvOptVal_div_const_mul`, `mvObj_div_const_mul_eq_mvOptVal_iff` |

## Module Breakdown

| Module | Lines |
| :--- | ---: |
| `Papers/arxiv_2302_13710/` | 162 |
| `Papers/arxiv_2302_13710/MeanVarianceMDP.lean` | 1,483 |
| `Papers/arxiv_2302_13710/Sensitivity.lean` | 1,346 |
| `Papers/arxiv_2302_13710/PolicyDominance.lean` | 1,191 |
| `Papers/arxiv_2302_13710/DomainShrinking.lean` | 583 |
| `Papers/arxiv_2302_13710/GlobalAlgorithm.lean` | 990 |
| `Papers/arxiv_2302_13710/VarianceAndWitnesses.lean` | 640 |
| `Papers/arxiv_2302_13710/InventoryExperiment.lean` | 1,412 |
| **Total (`Papers/arxiv_2302_13710`)** | **7,807** |

## Formalization Notes

1. **Global non-convexity of $\tilde{\eta}^*(y)$ in Lemma 3 (`Global_MV_MDP_v12.tex:616-620`, also `Global_MV_MDP_v12.tex:155-158`, `arXiv:2302.13710v1`)**:
   The text states that $\tilde{\eta}^*(y)$ is globally a "convex piecewise quadratic function and continuous in $y$". By equation (20), $\tilde{\eta}^*(y) = \min_{d \in \mathcal{D}} \{\eta^d + \beta (y - \mu^d)^2\}$ is the pointwise minimum (not maximum) of convex quadratics with distinct centers, so it is not globally convex on $\mathbb{R}$ in general even under all standing hypotheses ($\beta \ge 0$ and a finite unichain MDP), as verified by `Papers.arxiv_2302_13710.not_convexOn_mvPseudoOptVal_nonConvexCurve` (on `negMvMDP` on `Fin 2 × Bool` with `nonConvexCurveReward` and $\beta = 1$, where $\tilde{\eta}^*(0) = 0$, $\tilde{\eta}^*(1) = -1$, yet $\tilde{\eta}^*(1/2) = 1/4 > -1/2$). Sharp repairs proved in `Sensitivity.lean`: global continuity (`Papers.arxiv_2302_13710.continuous_mvPseudoOptVal`), per-piece convex quadraticity on every critical-point interval $[y^c_{k-1}, y^c_k]$ when $0 \le \beta$ (`Papers.arxiv_2302_13710.convexOn_mvPseudoOptVal_Icc_piece`, `Papers.arxiv_2302_13710.exists_critical_intervals_mvPseudoOptVal_convex_quadratic_Icc`), and global concavity of $y \mapsto \tilde{\eta}^*(y) - \beta y^2$ (`Papers.arxiv_2302_13710.concaveOn_mvPseudoOptVal_sub_sq`). All downstream theorems are independent of global convexity and remain formalized.
2. **Non-Cesàro time-marginal limits without aperiodicity (`Global_MV_MDP_v12.tex:242-251`, `arXiv:2302.13710v1`)**:
   Section 2 states that for a finite unichain Markov chain, $\mu^d = \lim_{t \to \infty} \mathbb{E}[r(X_t, A_t)]$ and $\sigma^d = \lim_{t \to \infty} \mathbb{VAR}[r(X_t, A_t)]$. Without aperiodicity on the closed communicating class, these time-marginal limits need not exist, as verified by `Papers.arxiv_2302_13710.not_tendsto_timeMarginal_periodicUnichainMDP` (on the period-$2$ unichain MDP `periodicUnichainMDP` on `Fin 2 × Bool` started at state $0$). Sharp repairs: unconditional Cesàro ergodic limits hold for every finite unichain MDP (`Papers.arxiv_2302_13710.tendsto_cesaro_mvMean`, `Papers.arxiv_2302_13710.tendsto_cesaro_mvVar`), and time-marginal limits hold under closed-class or global aperiodicity (`Papers.arxiv_2302_13710.tendsto_timeMarginal_mvMean_of_isAperiodic_on_closedClass`, `Papers.arxiv_2302_13710.tendsto_timeMarginal_mvVar_of_isAperiodic_on_closedClass`).
