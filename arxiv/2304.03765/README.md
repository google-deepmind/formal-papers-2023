# Markov Decision Process Design: A Framework for Integrating Strategic and Operational Decisions

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`, `module` system) of the mathematical framework, theorems,
and applications from:

- **Title**: *Markov Decision Process Design: A Framework for Integrating Strategic and Operational Decisions*
- **Authors**: Seth Brown, Saumya Sinha, and Andrew Schaefer (`Andrew J Schaefer` in source license metadata)
- **Source**: `arXiv:2304.03765v4` (`2023-04-07`, [https://arxiv.org/abs/2304.03765](https://arxiv.org/abs/2304.03765)), compiled LaTeX source `main-notemplate.tex`

## Source & Attribution

- **Original Work**: *Markov Decision Process Design: A Framework for Integrating Strategic and Operational Decisions*, by Seth Brown, Saumya Sinha, and Andrew Schaefer (`Andrew J Schaefer`), `arXiv:2304.03765v4` (`arXiv:2304.03765v4`, `2023-04-07`), [https://arxiv.org/abs/2304.03765](https://arxiv.org/abs/2304.03765).
- **Copyright Notice**: Copyright © 2023 Seth Brown, Saumya Sinha, and Andrew J. Schaefer (retained under the Creative Commons license; `arXiv:2304.03765v4`, `2023-04-07`).
- **License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Disclaimer of Warranties**: The original work and this adaptation are provided on an "as-is" basis without warranties of any kind (see Section 5 of the CC BY 4.0 legal code at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Adaptation / Modification Notice**: These Lean 4 modules (`Papers/arxiv_2304_03765/` and `Papers/arxiv_2304_03765/*.lean`) and companion documentation (`README.md`) constitute an AI-generated Lean 4 formalization adapted from the source preprint (with the Lean 4 code licensed under Apache-2.0), including verified repairs and formal counterexamples for three statement discrepancies documented under `## Formalization Notes` below.
- **Non-Endorsement Notice**: No endorsement by the original authors or arXiv is implied.

## Scope & Source Coverage

- **Completeness**: Every formalizable compiled mathematical claim in Sections 2, 2.1, 2.2, and 3 (`\label{sec:model}`, `\eqref{eqn:LPdual}`, `\eqref{eqn:mip_reform}`, and `\label{sec:examples}` Subsections 3.1–3.3) of `main-notemplate.tex` is formalized in `namespace Papers.arxiv_2304_03765` with zero `sorry`s.
- **Empirical/prose portions**: Section 4 (`\label{sec:numerics}`, random instance generation and MibS solve-time tables/plots, including missing empirical plot `plotting.png`) and Section 5 (`Conclusion`) report computational benchmarks and qualitative discussion rather than mathematical theorems; uncompiled `\iffalse...\fi` and `%`-commented draft fragments in `main-notemplate.tex` are excluded.
- **Statement discrepancies**: Three minor repairable mathematical discrepancies in compiled Sections 2.2 and 3.2 are documented under `## Formalization Notes` below, together with compiling Lean counterexamples on genuine well-formed instances and repaired statements.

## Module Structure

| Module | Source Section | Mathematical Contents |
| :--- | :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2304_03765/Defs.lean) | Sec. 2 | `MdpDesignProgram`, `.WellFormed`, `immediateCost`, `immediateCostAff`, `policyValue`, `optValue`, `scenarioRecourse`, `designObjective`, `IsBellmanLPFeasible`, `bellmanLPArgmax`, `IsDualMdpLPFeasible` |
| [`DesignModel.lean`](Papers/arxiv_2304_03765/DesignModel.lean) | Sec. 2 (`\eqref{eqn:val_policy}`, `\eqref{eqn:LP}`) | Resolvent identity, componentwise & positive-weight deterministic policy minimization, Bellman LP attainment and singleton argmax, `Optimization.twoStageObjective` bridge, piecewise-linear concavity/continuity, general concave costs, and `-2 * \|x\|` non-convexity witnesses |
| [`BilevelFormulation.lean`](Papers/arxiv_2304_03765/BilevelFormulation.lean) | Sec. 2.1 (`\label{sec:bilevel}`, `\eqref{eqn:bilevel}`) | Multi-follower bilevel program, equivalence with `IsDesignOptimal`, optimistic = pessimistic coincidence despite non-unique optimal policies, and single-follower reformulation (`singleFollowerOptimisticObj`, `singleFollowerPessimisticObj`) |
| [`DualBellmanLP.lean`](Papers/arxiv_2304_03765/DualBellmanLP.lean) | Sec. 2.2 (`\eqref{eqn:LPdual}`, l. 353) | Dual Bellman LP weak/strong duality, complementary slackness, occupancy flow bounds (`stateMaxVisitBound` $M_{s,k}$, `unweightedStateMaxVisitBound`, $1 / (1 - \lambda_k)$), and outcome bounds (`stateMaxOutcomeBound` $M'_{s,k}$, `stateMinOutcomeBound` $m'_{s,k}$) |
| [`MipReformulation.lean`](Papers/arxiv_2304_03765/MipReformulation.lean) | Sec. 2.2 (`\eqref{eqn:mip_reform}`, l. 353) | Nonlinear complementary-slackness and Big-$M$ MIP reformulations, `Optimization.BigMUpper` / `IndUpper` bridges, unconditional forward soundness, equivalences for state-dependent, signed, and nonnegative Big-$M$ parameters, and Section 2.2 discrepancy counterexamples |
| [`Reliability.lean`](Papers/arxiv_2304_03765/Reliability.lean) | Sec. 3.1 | `ReliabilityDesign`, `SeriesReliabilitySystem`, component-product transition kernel (`reliabilityProductTransition`, `isMDPTransitionKernel_reliabilityProductTransition`), bilevel equivalence, optimistic/pessimistic coincidence, concavity/continuity, and witnesses |
| [`Inventory.lean`](Papers/arxiv_2304_03765/Inventory.lean) | Sec. 3.2 | `InventoryDesign`, `InventoryComponentCosts` ($\mathbf{f}^k, \mathbf{o}_{s,a}^k, \mathbf{h}_{s,a}^k, \mathbf{p}_{s,a}^k, \mathbf{r}_{s,a}^k$), design-only objective bridge, big-$M$ ordering linearization, order suppression, and repaired Item 1 convex, piecewise-linear, and primal-suppressing excess penalties |
| [`InventoryDual.lean`](Papers/arxiv_2304_03765/InventoryDual.lean) | Sec. 3.2 Item 2 (l. 462) | Decoupling of uncoupled inequality- and equality-constrained dual LP auxiliary penalties (`uncoupledPenaltyDual_invariant_argmin`, `uncoupledEqPenaltyDual_invariant_argmin`), strong LP duality, and order/state violation occupancy suppression under multiplicative dual coupling |
| [`InventoryWitnesses.lean`](Papers/arxiv_2304_03765/InventoryWitnesses.lean) | Sec. 3.2 (ll. 458, 462) | `sampleInventoryDesign` witness, Section 3.2 Item 1 state/order penalty sign-reversal and Item 2 uncoupled-dual counterexamples, and joint-hypothesis witnesses for coupled dual suppression |
| [`Queue.lean`](Papers/arxiv_2304_03765/Queue.lean) | Sec. 3.3 | `QueueDesign`, `QueueState`, `MulticlassQueueModel`, server-operating/service-reward/overflow affine decomposition (`immediateCost_eq_queueAssignmentImmediateCost`), convex server-excess penalty (`augmentedQueueCost`), bilevel equivalence, concavity/continuity, and witnesses |
| [`Witnesses.lean`](Papers/arxiv_2304_03765/Witnesses.lean) | Secs. 2, 2.1, 2.2 | Non-degenerate mixed-integer witness evaluations (`sampleMixedIntProgram` at `sampleFeasiblePoint = (3 / 2, 1)`) across design, two-stage, bilevel, and Big-$M$ MIP formulations |
| [`Papers/arxiv_2304_03765/`](Papers/arxiv_2304_03765/) | Umbrella | Re-exports all eleven modules above |

## Key Formalized Results

1. **Resolvent, Bellman LP, Two-Stage Recourse, and Concavity (`DesignModel.lean`)**:
   - `Papers.arxiv_2304_03765.MdpDesignProgram.policyValue_eq_inv_mulVec`: exact resolvent formula $v_{d^k}(x) = (I - \lambda_k P_{d^k})^{-1} h_{d^k}(x)$ on finite-state row-stochastic MDPs.
   - `Papers.arxiv_2304_03765.MdpDesignProgram.optValue_isGreatest_bellmanLP` and `Papers.arxiv_2304_03765.MdpDesignProgram.bellmanLPArgmax_eq_singleton`: attainment and strict-weight uniqueness $\{v^k(x)\}$ of the unweighted Bellman LP `\eqref{eqn:LP}`.
   - `Papers.arxiv_2304_03765.MdpDesignProgram.designObjective_eq_twoStageObjective` and `Papers.arxiv_2304_03765.MdpDesignProgram.sInf_designObjective_eq_recourseOptVal`: exact identification of `\eqref{eqn:design}` with `Optimization.twoStageObjective` and `Optimization.recourseOptVal`.
   - `Papers.arxiv_2304_03765.MdpDesignProgram.concaveOn_optValue`, `Papers.arxiv_2304_03765.MdpDesignProgram.optValue_eq_inf'_affineMap`, `Papers.arxiv_2304_03765.MdpDesignProgram.concaveOn_designObjective`, `Papers.arxiv_2304_03765.concaveOn_general_optValue`, `Papers.arxiv_2304_03765.exists_wellFormed_not_convexOn_optValue`, and `Papers.arxiv_2304_03765.exists_wellFormed_not_convexOn_designObjective`: piecewise-linear concavity of $v^k(x)$ and the integrated objective, extension to general concave immediate costs, and failure of convexity.
2. **Bilevel Equivalence and Optimistic/Pessimistic Coincidence (`BilevelFormulation.lean`)**:
   - `Papers.arxiv_2304_03765.MdpDesignProgram.isBilevelOptimal_iff_isDesignOptimal` and `Papers.arxiv_2304_03765.MdpDesignProgram.sInf_bilevelObj_eq_sInf_designObjective`: exact equivalence between `\eqref{eqn:bilevel}` and `\eqref{eqn:design}`.
   - `Papers.arxiv_2304_03765.MdpDesignProgram.optimisticBilevelObj_eq_pessimisticBilevelObj` and `Papers.arxiv_2304_03765.exists_nonunique_optimal_policy_unique_bellmanLPArgmax`: optimistic and pessimistic bilevel objectives coincide identically even when multiple distinct deterministic policies are optimal.
   - `Papers.arxiv_2304_03765.MdpDesignProgram.isSingleFollowerBilevelOptimal_iff_isDesignOptimal`, `Papers.arxiv_2304_03765.MdpDesignProgram.exists_isSingleFollowerBilevelOptimal_iff_exists_isBilevelOptimal`, and `Papers.arxiv_2304_03765.MdpDesignProgram.singleFollowerOptimisticObj_eq_pessimisticObj`: exact equivalence and optimistic/pessimistic coincidence for the single-follower reformulation with $v = \sum_k q_k (\alpha^k)^\top v^k$.
3. **Dual LP and Single-Level Big-$M$ MIP (`DualBellmanLP.lean`, `MipReformulation.lean`)**:
   - `Papers.arxiv_2304_03765.MdpDesignProgram.dualLP_strong_duality`, `Papers.arxiv_2304_03765.MdpDesignProgram.IsDualMdpLPFeasible.le_stateMaxVisitBound`, `Papers.arxiv_2304_03765.MdpDesignProgram.IsDualMdpLPFeasible.le_unweightedStateMaxVisitBound`, and `Papers.arxiv_2304_03765.MdpDesignProgram.IsDualMdpLPFeasible.le_one_div_one_sub`: strong LP duality for `\eqref{eqn:LPdual}` and occupancy flow bounds $M_{s,k} = q_k M_{s,k}^{\mathrm{unw}} \le 1 / (1 - \lambda_k)$.
   - `Papers.arxiv_2304_03765.MdpDesignProgram.isNonlinearMipOptimal_iff_isDesignOptimal`, `Papers.arxiv_2304_03765.MdpDesignProgram.isMipReformFeasible_iff_bigMUpper`, `Papers.arxiv_2304_03765.MdpDesignProgram.isMipReformOptimal_iff_isDesignOptimal_of_nonneg`, `Papers.arxiv_2304_03765.MdpDesignProgram.isMipReformOptimal_iff_isDesignOptimal_of_stateMaxOutcomeBound_of_nonneg`, `Papers.arxiv_2304_03765.MdpDesignProgram.isMipReformOptimal_iff_isDesignOptimal_of_stateMinMaxOutcomeBound`, and `Papers.arxiv_2304_03765.MdpDesignProgram.isMipReformOptimal_iff_isDesignOptimal`: equivalence between design optimality, nonlinear complementary-slackness MIP optimality, and Big-$M$ MIP optimality for nonnegative costs (`M'_k = t^k / (1 - \lambda_k)` and `M'_{s,k}`) and general signed costs (`M'_{s,k} - m'_{s,k}` and `(c_{\max}^k - c_{\min}^k) / (1 - \lambda_k)`).
4. **Domain Applications (`Reliability.lean`, `Inventory.lean`, `InventoryDual.lean`, `InventoryWitnesses.lean`, `Queue.lean`)**:
   - `Papers.arxiv_2304_03765.isMDPTransitionKernel_reliabilityProductTransition`, `Papers.arxiv_2304_03765.SeriesReliabilitySystem.WellFormed.toReliabilityDesign`, `Papers.arxiv_2304_03765.isReliabilityBilevelOptimal_iff_isDesignOptimal`, `Papers.arxiv_2304_03765.MulticlassQueueModel.WellFormed.toQueueDesign`, `Papers.arxiv_2304_03765.MulticlassQueueModel.immediateCost_eq_queueAssignmentImmediateCost`, `Papers.arxiv_2304_03765.MulticlassQueueModel.convexOn_augmentedQueueCost`, and `Papers.arxiv_2304_03765.isQueueBilevelOptimal_iff_isDesignOptimal`: component-product transition kernels, series reliability and finite-capacity multiclass queue models, bilevel equivalences, and concavity/continuity for reliability design (Section 3.1) and queue server design (Section 3.3).
   - `Papers.arxiv_2304_03765.inventoryOrderCost_linearization`, `Papers.arxiv_2304_03765.inventory_componentCosts_immediateCost_eq`, `Papers.arxiv_2304_03765.inventory_order_strictly_suboptimal_of_not_selected`, `Papers.arxiv_2304_03765.convexOn_augmentedInventoryCost`, `Papers.arxiv_2304_03765.augmentedInventoryCost_eq_sup'_affineMap`, `Papers.arxiv_2304_03765.augmentedInventory_order_strictly_suboptimal`, `Papers.arxiv_2304_03765.augmentedInventory_state_violation_avoided`, `Papers.arxiv_2304_03765.coupledPenaltyDual_eq_zero_of_order_violation`, and `Papers.arxiv_2304_03765.coupledPenaltyDual_eq_zero_of_state_violation`: Section 3.2 affine ordering linearization and cost decomposition, order suppression at unselected locations, convex piecewise-linear and primal-suppressing capacity-excess penalties, and coupled dual penalty occupancy suppression.

## Formalization Notes

Three minor repairable statement discrepancies were identified in the compiled LaTeX source
`main-notemplate.tex` (`arXiv:2304.03765v4`, `2023-04-07`). Each is
verified by a compiling standard-Lean-axioms counterexample on a well-formed instance of the
paper's own structures, together with its sharp repaired formalization:

1. **Swapped occupancy-flow index in `\eqref{eqn:mip_reform}` (`main-notemplate.tex:322`, `arXiv:2304.03765v4`)**:
   - In the inflow sum over predecessor states $j \in \mathcal{S}^k$, the source writes
     $\sum_{a \in \mathcal{A}^k} [\gamma_{s,a,k} - \lambda_k \sum_{j \in \mathcal{S}^k} \gamma_{a,j,k} p^k(s \mid j, a)] = q^k \alpha_s^k$,
     transposing $\gamma_{j,a,k}$ to $\gamma_{a,j,k}$ (contrast `\eqref{eqn:LPdual}` at line 270,
     which sums $\gamma_{s',a}^k p^k(s \mid s', a)$). For $\mathcal{S}^k \neq \mathcal{A}^k$ the
     literal subscripting is ill-typed; even when $\mathcal{S}^k = \mathcal{A}^k$, transposing the
     indices invalidates equivalence with `\eqref{eqn:design}`.
   - **Counterexample**: `Papers.arxiv_2304_03765.exists_swappedDualFlow_mip_invalid`
     ([`MipReformulation.lean`](Papers/arxiv_2304_03765/MipReformulation.lean)) constructs a well-formed single-scenario,
     two-state (`Fin 2`), two-action (`Fin 2`) `MdpDesignProgram` with nonnegative immediate costs
     in $\{0, 10\}$, $\lambda = 1/2$, $\alpha = (1, 0)$, $M_k = 1/(1-\lambda) = 2$, and
     $M'_k = 10/(1-\lambda) = 20$. At the design-optimal point $x = 0$ (`P.designObjective 0 = 0`),
     the swapped-index constraint admits $v = (-1, -2)$ with MIP objective $-1 < 0$.
   - **Repair**: `Papers.arxiv_2304_03765.MdpDesignProgram.IsDualMdpLPFeasible` ([`Defs.lean`](Papers/arxiv_2304_03765/Defs.lean))
     and `Papers.arxiv_2304_03765.MdpDesignProgram.IsMipReformFeasible` ([`MipReformulation.lean`](Papers/arxiv_2304_03765/MipReformulation.lean))
     use the flow balance with $\gamma_{j,a,k} p^k(s \mid j, a)$, recovering full optimality
     equivalence (`Papers.arxiv_2304_03765.MdpDesignProgram.isMipReformOptimal_iff_isDesignOptimal`).

2. **Big-$M$ parameter $M'_k = t^k / (1 - \lambda_k)$ and $M'_{s,k}$ under signed immediate costs (`main-notemplate.tex:353`, `arXiv:2304.03765v4`)**:
   - Line 353 sets $M'_k = M'_{s,k}$ (the most costly possible outcome starting in state $s$ for any
     feasible $x$) or $M'_k = t^k / (1 - \lambda_k)$ (where $t^k$ is the maximum immediate cost).
     While valid whenever all immediate costs are nonnegative (so $v^k(x) \ge 0$), Section 2 allows
     arbitrary signed immediate costs (and Section 4 Table 2 samples $f_{s,a}^k \in [-1, 1]$). When
     immediate costs can be negative, the Bellman slack of a suboptimal action can exceed both
     $t^k / (1 - \lambda_k)$ and $M'_{s,k}$, rendering `\eqref{eqn:mip_reform}` infeasible at a
     design-feasible $x$.
   - **Counterexample**: `Papers.arxiv_2304_03765.exists_wellFormed_mipReform_infeasible_of_paperBigM`
     ([`MipReformulation.lean`](Papers/arxiv_2304_03765/MipReformulation.lean)) constructs a well-formed one-scenario,
     one-state, two-action `MdpDesignProgram` with $\lambda = 1/4$ and immediate costs $-2$ and $2$
     (so $t^k = 2$ and `P.stateMaxOutcomeBound 0 0 = 8 / 3`), for which no MIP-feasible
     $(v, \gamma, \delta)$ exists at $x = 0$ under either $(1/(1-\lambda_k), t^k/(1-\lambda_k))$
     or $(M_{s,k}, M'_{s,k})$, whereas $(M_{s,k}, M'_{s,k} - m'_{s,k})$ and
     $(c_{\max}^k - c_{\min}^k)/(1 - \lambda_k) = 16/3$ are feasible.
   - **Repair**: Exact equivalences are proved both under explicit nonnegativity with the paper's
     bounds (`isMipReformOptimal_iff_isDesignOptimal_of_nonneg` and
     `isMipReformOptimal_iff_isDesignOptimal_of_stateMaxOutcomeBound_of_nonneg`) and for general
     signed costs (`isMipReformOptimal_iff_isDesignOptimal_of_stateMinMaxOutcomeBound` with
     $M'_{s,k} - m'_{s,k}$ and `isMipReformOptimal_iff_isDesignOptimal` with
     $(c_{\max}^k - c_{\min}^k)/(1 - \lambda_k)$).

3. **Section 3.2 inventory capacity-violation penalty signs and uncoupled dual augmentation (`main-notemplate.tex:458`, `main-notemplate.tex:462`, `arXiv:2304.03765v4`)**:
   - **Penalty sign reversal (line 458)**: To enforce $s_i \le m_i x_i$ and $s_i + a_i \le m_i x_i$,
     Item 1 writes $M_1 (m_i x_i - s_i)^+$ and $M_2 (m_i x_i - s - a)^+$ (also dropping subscript
     $i$ on $s, a$), which vanish on over-capacity states/actions and penalize strictly feasible
     ones. `Papers.arxiv_2304_03765.exists_inventory_paper_sign_penalty_reversed` and
     `Papers.arxiv_2304_03765.exists_inventory_paper_order_sign_penalty_reversed`
     ([`InventoryWitnesses.lean`](Papers/arxiv_2304_03765/InventoryWitnesses.lean)) witness both reversals on
     `sampleInventoryDesign`. The repaired terms `inventoryStateExcess s_i m_i x_i = (s_i - m_i x_i)^+`
     and `inventoryOrderExcess s_i a_i m_i x_i = (s_i + a_i - m_i x_i)^+` ([`Inventory.lean`](Papers/arxiv_2304_03765/Inventory.lean))
     preserve global convexity (`convexOn_augmentedInventoryCost`) and finite-affine piecewise
     linearity (`augmentedInventoryCost_eq_sup'_affineMap`), match unpenalized immediate costs on
     feasible pairs (`augmentedInventoryCost_eq_of_feasible`), and suppress violations in optimal
     policies (`augmentedInventory_order_strictly_suboptimal`,
     `augmentedInventory_state_violation_avoided`).
   - **Uncoupled auxiliary penalties in the dual LP (line 462)**: Adding $M_1 \rho_s + M_2 \mu_{s,a}$
     to `\eqref{eqn:LPdual}` without multiplying or constraining the occupancy variables $\gamma$
     leaves optimal dual flows identical to those of the unpenalized dual LP at fixed $(x, u)$,
     both under inequality constraints (`uncoupledPenaltyDual_invariant_argmin`) and under exact
     equality constraints (`uncoupledEqPenaltyDual_invariant_argmin` in
     [`InventoryDual.lean`](Papers/arxiv_2304_03765/InventoryDual.lean)).
     `Papers.arxiv_2304_03765.exists_inventory_uncoupled_dual_permits_forbidden_order` and
     `Papers.arxiv_2304_03765.exists_inventory_uncoupled_eq_dual_permits_forbidden_order`
     ([`InventoryWitnesses.lean`](Papers/arxiv_2304_03765/InventoryWitnesses.lean)) construct a well-formed two-location
     `InventoryDesign` where every uncoupled dual-optimal $(\gamma, \rho, \mu)$ puts strictly
     positive mass $\gamma(0, 1) > 0$ on a forbidden order at an unselected location.
     Multiplicative coupling (`coupledPenaltyDualObj`) restores strong LP duality
     (`coupledPenaltyDual_strong_lp_duality`) and suppresses both order and state violations
     (`coupledPenaltyDual_eq_zero_of_order_violation`, `coupledPenaltyDual_eq_zero_of_state_violation`,
     witnessed by `witness_coupledPenaltyDual_order_violation` and
     `witness_coupledPenaltyDual_state_violation`).
