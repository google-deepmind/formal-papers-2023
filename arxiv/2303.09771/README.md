# Formalization of *"The spread of an epidemic: a game-theoretic approach"*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *The spread of an epidemic: a game-theoretic approach*
- **Author(s)**: Sayar Karmakar, Moumanti Podder, Souvik Roy, Soumyarup Sadhukhan
- **Copyright**: Copyright © 2023 Sayar Karmakar, Moumanti Podder, Souvik Roy, Soumyarup Sadhukhan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.09771 (`arXiv:2303.09771v1`, submitted 2023-03-17); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all mathematical definitions, observations, lemmas, claims, remarks, and theorems in Sections 2 and 3 and Appendices A–E of `diseasepaper.tex` (`arXiv:2303.09771v1`, `2572` compiled lines).

- **Excluded non-theorem sections**: Section 4 (`Table 1`, finite 10-epoch numerical enumerations), Section 5 (`Conclusion`), and commented draft fragments (`% \ignore{...}`) in `diseasepaper.tex` are outside scope.
- **Indexing convention**: Agents $N = \{1, \ldots, n\}$ in the preprint are indexed by `Fin n` (`0 : Fin n` represents initial infected agent $1$).
- **Repaired statements**: Three statement discrepancies identified in the compiled preprint—concerning `\label{rem_0.25}`(ii) and `\label{lem_2}`, the $n = 2$ case of Theorems `\label{theo_1.5}`, and `\label{thm_ac_5}`, and the $|N_1| = n - 2$ boundary case when $\bar{\alpha} \le \tilde{\alpha} = n - 1$ in Claim `\label{cl_2}`, Theorem `\label{theo_3}`, and Theorem `\label{thm_ac_4}`—are documented with formal counterexamples and sharp repairs under [Formalization Notes](#formalization-notes) below. For those theorems, the formalization provides both the general repaired statements and the exact guarded statements matching the paper's hypotheses.
- **Routine conventions**: The scaling remark in Section 3 (`diseasepaper.tex:391-393`) assumes a nonzero off-diagonal coupling $c \neq 0$ (`dvspLimInfected_const_offDiag_eq`), and `prob_limAction_initialAction_gt_tau` follows the interval $m \in [\tilde{\beta}, \tilde{\alpha}]$ in the statement of Theorem `\label{thm_ac_4}` (`diseasepaper.tex:875`) rather than the proof display `[\bar{\beta}, \bar{\alpha}]` (`diseasepaper.tex:2409`).

## Canonical Carriers

All statements live inside `namespace Papers.arxiv_2303_09771` and are built on canonical shared carriers:

- **Agent set & actions**: `Fin n` (`[NeZero n]`) and `unitInterval` ($[0, 1]$), with action profiles `Fin n → unitInterval`.
- **Best responses**: `GameTheory.IsBestResponse` (`PaperLib.Optimization.GameTheory.Basic`).
- **Random agent schedules**: `MeasureTheory.Measure.infinitePi (fun _ ↦ ProbabilityTheory.uniformOn Set.univ)` on `ℕ → Fin n`, restricted via subtype comap to `infiniteSchedules n` ($N_\infty$).
- **Stirling combinatorics**: `Nat.stirlingSecond` (`Mathlib.Combinatorics.Enumerative.Stirling`) and surjective finite-function counting `Finset.card_filter_surjective` (`PaperLib.Combinatorics.Enumerative.Twelvefold`).

## Module Map

| Module | Source section / labels | Key declarations |
| :--- | :--- | :--- |
| [`Papers/arxiv_2303_09771/`](Papers/arxiv_2303_09771/) | Full paper export | Root export of all 13 submodules |
| [`Schedule.lean`](Papers/arxiv_2303_09771/Schedule.lean) | §2 (`\label{rem_3}`, $t_i$, $N_1$) | `infiniteSchedules`, `measurableSet_infiniteSchedules`, `firstMoveTime`, `priorAgents` |
| [`Model.lean`](Papers/arxiv_2303_09771/Model.lean) | §2, App. A | `EpidemicState`, `viralExposure`, `agentUtility`, `bestResponseSet_eq_singleton`, `dvsp`, `dvspMidAt`, `dvsp_perm` |
| [`Dynamics.lean`](Papers/arxiv_2303_09771/Dynamics.lean) | §2, App. A–B (`\label{rem_0.25}`–`\label{obs_4}`, `\label{lem_1}`–`\label{lem_4}`) | `dvspMidAt_eq_dvsp_of_bestResponse_eq`, `dvsp_succ_eq_dvsp_of_bestResponse_eq`, `counterexample_obs_two_and_lemma_b1`, `tendsto_dvsp_infected`, `tendsto_dvsp_action`, `IsInfectedAbsorbing`, `infected_eq_singleton_zero_of_lt_move`, `dvspLimInfected_eq_of_action_one_and_le_tau` |
| [`AgentMeasure.lean`](Papers/arxiv_2303_09771/AgentMeasure.lean) | §2 | `agentSeqMeasure`, `agentSeqMeasure_infiniteSchedules`, `infiniteSchedulesMeasure`, `agentSeqMeasure_map_perm` |
| [`LimitingAction.lean`](Papers/arxiv_2303_09771/LimitingAction.lean) | §3, App. D ($A_m$) | `actionProfileClass`, `profileOfInfected`, `ncard_actionProfileClass`, `action_dvspMidAt_ge_of_infected_stabilized`, `dvspLimAction_eq_one_of_mem_limInfected`, `coe_dvspLimAction_of_lt_card_limInfected`, `dvspLimAction_mem_actionProfileClass_of_lt` |
| [`StirlingLaw.lean`](Papers/arxiv_2303_09771/StirlingLaw.lean) | §2, §3.4 (`\label{lem_5}`, $\eta$) | `tsum_stirlingSecond_div_pow`, `agentSeqMeasure_real_card_priorAgents_eq`, `infiniteSchedulesMeasure_real_card_priorAgents_eq`, `stirlingEta`, `repairedEta` |
| [`DistributionBridge.lean`](Papers/arxiv_2303_09771/DistributionBridge.lean) | §3 ($g_{ij} = c$ remark, symmetry bridges) | `dvspLimInfected_const_offDiag_eq`, `infiniteSchedulesMeasure_real_limInfected_eq_div_choose`, `infiniteSchedulesMeasure_real_limAction_eq_of_mem_actionProfileClass` |
| [`ZeroInitialAction.lean`](Papers/arxiv_2303_09771/ZeroInitialAction.lean) | §3.1, App. C, E | `alpha`, `beta`, `dvspLimInfected_initialAction_zero`, `prob_limInfected_initialAction_zero`, `prob_limAction_initialAction_zero_ge`, `prob_limAction_initialAction_zero_lt` |
| [`UnitInitialAction.lean`](Papers/arxiv_2303_09771/UnitInitialAction.lean) | §3.2, App. C, E | `prob_limInfected_initialAction_one_repaired`, `prob_limInfected_initialAction_one`, `prob_limAction_initialAction_one_repaired`, `prob_limAction_initialAction_one`, `counterexample_theo_1_5_n2`, `counterexample_thm_ac_1_5_n2` |
| [`SubcriticalAction.lean`](Papers/arxiv_2303_09771/SubcriticalAction.lean) | §3.3, App. C, E (`\label{halpha}`, remark) | `hatAlpha`, `hatBeta`, `prob_limInfected_initialAction_le_tau`, `prob_limAction_initialAction_le_tau`, `theo_2_at_zero_eq_theo_1`, `thm_ac_3_at_zero_eq_thm_ac_1` |
| [`SupercriticalDynamics.lean`](Papers/arxiv_2303_09771/SupercriticalDynamics.lean) | §3.4, App. C (`\label{talpha_balpha}`, `:1678`) | `talpha`, `balpha`, `tbeta`, `bbeta`, `infected_eq_singleton_zero_of_lt_move_super`, `action_dvspMidAt_k1_succ_ge_of_lt_balpha`, `action_dvspMidAt_k1_succ_between_of_lt_sub`, `counterexample_cl_2_boundary`, `dvspLimInfected_initialAction_gt_tau` |
| [`SupercriticalAction.lean`](Papers/arxiv_2303_09771/SupercriticalAction.lean) | §3.4, App. C, E | `prob_limInfected_initialAction_gt_tau_repaired`, `prob_limInfected_initialAction_gt_tau`, `prob_limAction_initialAction_gt_tau_repaired`, `prob_limAction_initialAction_gt_tau`, `counterexample_theo_3_boundary`, `counterexample_thm_ac_4_boundary` |
| [`LowImmunityRegime.lean`](Papers/arxiv_2303_09771/LowImmunityRegime.lean) | §3.4, App. C, E | `prob_limInfected_lowImmunity_repaired`, `prob_limInfected_lowImmunity`, `prob_limAction_lowImmunity_repaired`, `prob_limAction_lowImmunity`, `counterexample_theo_4_n2`, `counterexample_thm_ac_5_n2` |

## Formalization Notes

All notes below refer to the compiled LaTeX source `diseasepaper.tex` (`arXiv:2303.09771v1`, submitted 2023-03-17), with zero-based agent indexing (`0 : Fin n` represents initial infected agent $1$). Each statement discrepancy is substantiated by a Lean counterexample proved under the standing assumptions of the relevant section and is paired with a sharp repair proved under standard Lean axioms.

### 1. Observation `\label{rem_0.25}`(ii) and First Branch of Lemma `\label{lem_2}`

- **Compiled source**: `diseasepaper.tex`, Observation `\label{rem_0.25}`(ii) (line 252) and Lemma `\label{lem_2}` / proof (lines 1253, 1290), `arXiv:2303.09771v1`.
- **Statement discrepancy**: Observation `\label{rem_0.25}`(ii) asserts that for every $t \in \mathbb{N}_0$, if $b_{\undertilde{v}_t}(S_t) = a_{\undertilde{v}_t}(S_t)$ then $S_t = \hat{S}_t = S_{t+1}$. While $S_t = \hat{S}_t$ holds unconditionally (`dvspMidAt_eq_dvsp_of_bestResponse_eq`), $\hat{S}_t = S_{t+1}$ fails when an infection occurred at epoch $t - 1$, leaving some uninfected agent $j \notin I(S_t)$ with $a_j(\hat{S}_t) r_j(\hat{S}_t) > \tau(j)$. Consequently, the first branch of Lemma `\label{lem_2}` (`diseasepaper.tex:1253`), which concludes $I(S_{\bar{t}}) = I(S_{\bar{t}+1})$ from $\undertilde{v}_{\bar{t}} \in I(S_{\bar{t}})$ and $a_{\undertilde{v}_{\bar{t}}}(S_{\bar{t}}) = 1$ via Observation `\label{rem_0.25}`(ii), does not hold without requiring previous-step infected-set stability.
- **Formal counterexample**: `Papers.arxiv_2303_09771.counterexample_obs_two_and_lemma_b1` in [`Dynamics.lean`](Papers/arxiv_2303_09771/Dynamics.lean). Under the homogeneous Section 3 setup on $n = 4$ agents ($g_{ij} = 1$ for $i \neq j$, constant immunity $\tau = 19/50 \in (0, 1)$, initial state $I(S_0) = \{0\}$, $a_i(S_0) = 1/2$) and a schedule $v \in N_\infty$ beginning $(1, 0, 0, \dots)$, at $t = 2$ we have $I(S_2) = \{0, 1\}$, $v_2 = 0 \in I(S_2)$, and $b_0(S_2) = a_0(S_2) = 1$, yet agent $2$ becomes infected at epoch $2$, so $I(S_2) \neq I(S_3)$ and $\hat{S}_2 \neq S_3$.
- **Repaired formulation**: Requiring $t \ge 1$ and $I(S_{t-1}) = I(S_t)$ yields both `dvsp_succ_eq_dvsp_of_bestResponse_eq` and `infected_succ_eq_of_mem_action_one_of_prev_eq` in [`Dynamics.lean`](Papers/arxiv_2303_09771/Dynamics.lean); this additional condition is satisfied whenever Lemma `\label{lem_2}` is invoked in Appendices B–E.

### 2. Two-Agent Case ($n = 2$) in Theorems `\label{theo_1.5}`, and `\label{thm_ac_5}`

- **Compiled source**: `diseasepaper.tex`, Theorem `\label{theo_1.5}` and Theorem `\label{thm_ac_1.5}` (lines 590–620, proof line 1473, line 2239), and Theorem `\label{theo_4}` and Theorem `\label{thm_ac_5}` (lines 929–960, proof line 1949, line 2502), `arXiv:2303.09771v1`.
- **Statement discrepancy**: In the sub-threshold regimes $\tau < 1/(n-1)$ (when $a = 1$) and $\tau < a/(n-1)$ (when $\tau < a < 1$), Case 2.2 of the proofs argues that when $\undertilde{v}_0 = i \neq 1$ and $\undertilde{v}_1 \neq i$, the first mover's updated action satisfies $a_i(\hat{S}_1) = (n - 1)\tau > \tau$, causing agent $i$ to become infected at epoch $1$ since $r_i(\hat{S}_1) = 1$. When $n = 2$, however, $(n - 1)\tau = \tau$, so $a_i(\hat{S}_1) r_i(\hat{S}_1) = \tau \ngtr \tau$ and agent $i$ remains uninfected regardless of $\undertilde{v}_1$. Thus, for $n = 2$, both $I(S_\infty) = \{0\}$ (corresponding to $a_N(S_\infty) \in A_1$) and $I(S_\infty) = \{0, 1\}$ ($a_N(S_\infty) = \vec{1}$) occur with probability $1/2$ rather than $1/4$ and $3/4$.
- **Formal counterexamples**:
  - `Papers.arxiv_2303_09771.counterexample_theo_1_5_n2` and `Papers.arxiv_2303_09771.counterexample_thm_ac_1_5_n2` in [`UnitInitialAction.lean`](Papers/arxiv_2303_09771/UnitInitialAction.lean) at $n = 2$, $a = 1$, $\tau = 1/2$.
  - `Papers.arxiv_2303_09771.counterexample_theo_4_n2` and `Papers.arxiv_2303_09771.counterexample_thm_ac_5_n2` in [`LowImmunityRegime.lean`](Papers/arxiv_2303_09771/LowImmunityRegime.lean) at $n = 2$, $a = 3/4$, $\tau = 1/2$.
- **Repaired formulation**: The general $n \ge 2$ theorems (`prob_limInfected_initialAction_one_repaired`, `prob_limAction_initialAction_one_repaired`, `prob_limInfected_lowImmunity_repaired`, and `prob_limAction_lowImmunity_repaired`) incorporate the $n = 2$ values $1/2$, while the paper's stated formulas hold unconditionally for all $n \ge 3$ (`prob_limInfected_initialAction_one`, `prob_limAction_initialAction_one`, `prob_limInfected_lowImmunity`, and `prob_limAction_lowImmunity`).

### 3. Single-Survivor Boundary $|N_1(\undertilde{v})| = n - 2$ when $\bar{\alpha} \le \tilde{\alpha} = n - 1$ in Claim `\label{cl_2}`, Theorem `\label{theo_3}`, and Theorem `\label{thm_ac_4}`

- **Compiled source**: `diseasepaper.tex`, Theorem `\label{theo_3}` (lines 800–810, 858, 1755–1788, 1850–1858) and Theorem `\label{thm_ac_4}` (lines 904–915, 2462–2472), `arXiv:2303.09771v1`.
- **Statement discrepancy**: Under $(n - 1)^{-1} \le \tau < a < 1$ and $\bar{\alpha} < \tilde{\alpha} + 1$, when $w = |N_1(\undertilde{v})| \in [\bar{\alpha} - 1, \tilde{\alpha} - 1]$ and $\undertilde{v}_{k_1+1} = i \notin N_1(\undertilde{v}) \cup \{1\}$, Claim `\label{cl_2}` (`diseasepaper.tex:1756`) states $\tau < a_i(\hat{S}_{k_1+1}) < a$ by asserting $r_i(S_{k_1+1}) < 1$. When $\bar{\alpha} \le \tilde{\alpha} = n - 1$ and $w = n - 2$, agent $i$ is the unique uninfected agent at epoch $k_1 + 1$, giving $r_i(S_{k_1+1}) = 1$ and $a_i(\hat{S}_{k_1+1}) = \tau$. Hence $I(S_{k_1+2}) = N \setminus \{i\}$ already stabilizes without requiring $\undertilde{v}_{k_1+2} = i$. As a result, the $w = n - 2$ summand contributes $1/n^2$ rather than $1/n^3$ to $\mathbb{P}(|I(S_\infty)| = n - 1)$, adding $(n - 1)/n^3$ to `stirlingEta` (giving `repairedEta` in [`StirlingLaw.lean`](Papers/arxiv_2303_09771/StirlingLaw.lean)). This boundary increment is also visible in the 10-epoch exact enumerations of Table 1 (`diseasepaper.tex:1084, 1085, 1093, 1101, 1108`) for $n = 5$, where the empirical fourth entries (`0.086`, `0.062`) reflect the higher repaired probability (`2/25 = 0.080` vs. `6/125 = 0.048`, and `7/125 = 0.056` vs. `3/125 = 0.024`).
- **Formal counterexamples**:
  - `Papers.arxiv_2303_09771.counterexample_cl_2_boundary` in [`SupercriticalDynamics.lean`](Papers/arxiv_2303_09771/SupercriticalDynamics.lean) at $(n, a, \tau) = (5, 1/2, 1/4)$ ($\bar{\alpha} = 2 \le \tilde{\alpha} = 4 = n - 1$, $w = 3$), where $a_4(\hat{S}_{k_1+1}) = \tau$.
  - `Papers.arxiv_2303_09771.counterexample_theo_3_boundary` and `Papers.arxiv_2303_09771.counterexample_thm_ac_4_boundary` in [`SupercriticalAction.lean`](Papers/arxiv_2303_09771/SupercriticalAction.lean) at $(n, a, \tau) = (5, 1/2, 1/4)$, where `stirlingEta 4 2 5 = 6/125`, `repairedEta 4 2 5 = 2/25`, $\mathbb{P}(I(S_\infty) = \{0, 1, 2, 3\}) = 1/50 \neq 3/250$, $\mathbb{P}(I(S_\infty) = N) = 13/25 \neq 69/125$, and the corresponding action-profile probabilities differ analogously.
- **Repaired formulation**: `action_dvspMidAt_k1_succ_between_of_lt_sub` adds $w < n - 2$ to Claim `\label{cl_2}`; `prob_limInfected_initialAction_gt_tau_repaired` and `prob_limAction_initialAction_gt_tau_repaired` replace `stirlingEta` by `repairedEta` unconditionally for all $n \ge 2$; and `prob_limInfected_initialAction_gt_tau` and `prob_limAction_initialAction_gt_tau` retain the original `stirlingEta` formulas under the exact boundary guard $\bar{\alpha} \le \tilde{\alpha} \implies \tilde{\alpha} < n - 1$.

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2303_09771'
```
