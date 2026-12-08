# Bayesian Learning for Dynamic Inference (`arXiv:2301.00032v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Bayesian Learning for Dynamic Inference* (`arXiv:2301.00032v1`) by Aolin Xu and Peng Guan.

## Source & Attribution

- **Title**: *Bayesian Learning for Dynamic Inference*
- **Author(s)**: Aolin Xu, Peng Guan
- **Copyright**: Copyright © 2022 Aolin Xu, Peng Guan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.00032 (`arXiv:2301.00032v1`); arXiv cs.LG (2022)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) section are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every compiled definition, construction, lemma, remark, theorem, and corollary from `BL_DI_v1.tex` (Sections 2–4, Definitions 1–2, Lemmas 1–10, Remark, Theorems 1–6, Corollaries 1–2, and Appendices A–N) is formalized inside `namespace Papers.arxiv_2301_00032` with zero `sorry`s, under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

Two repairable mathematical discrepancies identified in the preprint—(1) non-attainment of `\min` and `\argmin` over non-compact estimate spaces $\widehat{\mathsf{Y}}$ in Lemma 3, Theorems 2, 3, 5, and 6, Corollaries 1–2, and Section 2, and (2) non-stationary round-indexed $(K_{Y_i|X_i})_{i=1}^n$ at `BL_DI_v1.tex:172` versus the single round-independent $\bar{\ell}(x, \hat y)$ formulation of Section 2.2 (`BL_DI_v1.tex:197-229`)—are accompanied by explicit counterexamples on $\mathbb{R}$ (`Counterexamples.lean` and `KnownModelDP.lean`) and sharp verified formulations. Standard measure-theoretic regularity hypotheses (measurability, boundedness or integrability, nonemptiness, standard Borel and countably generated space assumptions, almost-everywhere conditional expectations, and nonzero-probability guards in Lemma 8) are incorporated directly into the theorem statements; see [Formalization Notes](#formalization-notes).

## Canonical Carriers & Bayesian Network Formalization

- **State, observation, quantity, estimate, and sample spaces**: Arbitrary `[MeasurableSpace ...]` types `W` (model parameter), `Z` (offline data), `X` (observations), `Y` (latent target quantities), and `YHat` (estimates), with `[StandardBorelSpace ...]` / `[Countable YHat]` / `[Fintype YHat]` added only where regular conditional distributions, measurable selection, or discrete infimum attainment require them.
- **Belief space ($\Delta$)**: `MeasureTheory.ProbabilityMeasure W`, equipped with the Giry $\sigma$-algebra.
- **Stochastic kernels & conditioning**: `ProbabilityTheory.Kernel`, `ProbabilityTheory.posterior` ($P_{Z^m \mid W}^\dagger P_W$), `ProbabilityTheory.condDistrib`, `ProbabilityTheory.Kernel.probabilityMeasure`, and `ProbabilityTheory.CondIndepFun`.
- **Bayesian quantile reduction (Lemma 3)**: `MeasureTheory.Measure.quantile` (from `TauCeti.Probability.Quantile`) for measurable reduction from general spaces to $[0, 1]$.
- **Bayesian networks (`BN_DI_1.png`, `BN_LDI_1.png`, `BN_onLDI_1.png`)**: Formalized directly via iterated `Kernel.compProd` chains (`knownStepKernel`, `offlineStepKernel`, `onlineStepKernel`) matching the exact conditional dependencies depicted in Figs. 1–3 of `BL_DI_v1.tex`.

## Module Map

All modules live under [Papers/arxiv_2301_00032/](Papers/arxiv_2301_00032/):

| Module | Contents |
| :--- | :--- |
| [Defs.lean](Papers/arxiv_2301_00032/Defs.lean) | Posterior expected loss $\tilde{\ell}$ (`posteriorExpectedLoss`), Definition 1 (`OfflineStrategy`, `MarkovOfflineStrategy`), offline posterior $\pi_m$, joint law `offlineMeasure`, `offlineInferenceLoss`, `offlineReducedLoss` |
| [OnlineDefs.lean](Papers/arxiv_2301_00032/OnlineDefs.lean) | Definition 2 (`OnlineStrategy`, `MarkovOnlineStrategy`), `jointYWKernel`, measurable Bayes-update map `bayesUpdate`, recursive belief `onlineBelief`, joint law `onlineMeasure`, `onlineCondPosterior`, `onlinePi`, `onlineInferenceLoss`, `onlineReducedLoss` |
| [BellmanDefs.lean](Papers/arxiv_2301_00032/BellmanDefs.lean) | Tail kernels (`remKernels`, `subproblemKernels`), offline Bellman operators (`offlineOptQ`, `offlineOptV`, `IsOfflineBellmanOptimal`, `offlineLossToGo`), belief-observation transition kernels (`onlineBeliefNextKernel`, `onlineBeliefObsKernel`), online Bellman operators (`onlineOptQ`, `onlineOptV`, `IsOnlineBellmanOptimal`, `onlineLossToGo`) |
| [Blackwell.lean](Papers/arxiv_2301_00032/Blackwell.lean) | Lemma 3 (`lm:gen_Blackwell`: infimum equality, attained minimum equivalence, and measurable reduction via `Measure.quantile`) and Remark (classical Blackwell principle) |
| [MarkovChainConditioning.lean](Papers/arxiv_2301_00032/MarkovChainConditioning.lean) | Giry singleton measurability (`measurableSingletonClass_probabilityMeasure`), Lemma 8 (`lm:cond_P`: conditional expectation, kernel disintegration, and non-null elementary conditional probability) |
| [OfflineMDP.lean](Papers/arxiv_2301_00032/OfflineMDP.lean) | Lemma 1 (`lm:cond_ind_W_LDI`), Theorem 1 (`th:loss_LDI`), and Lemma 2 (`lm:controlled_MC_LDI`) |
| [OfflineMarkov.lean](Papers/arxiv_2301_00032/OfflineMarkov.lean) | Lemma 4 (`lm:last_round`), Lemma 5 (`lm:i-1th_round`), and Theorem 2 (`th:Markov_LDI`) |
| [OnlineMDP.lean](Papers/arxiv_2301_00032/OnlineMDP.lean) | Lemma 6 (`lm:cond_ind_W_onLDI`), `onlinePi_ae_eq_onlineCondPosterior`, and Theorem 4 (`th:loss_onLDI`) |
| [OnlineControlledMarkov.lean](Papers/arxiv_2301_00032/OnlineControlledMarkov.lean) | Lemma 7 (`lm:controlled_MC_onLDI`: `online_controlled_markov_kernel_ae_eq`, `online_controlled_markov_condExp_ae_eq`) |
| [OnlineMarkov.lean](Papers/arxiv_2301_00032/OnlineMarkov.lean) | Lemma 9 (`lm:last_round_on`), Lemma 10 (`lm:i-1th_round_on`), and Theorem 5 (`th:Markov_onLDI`) |
| [Counterexamples.lean](Papers/arxiv_2301_00032/Counterexamples.lean) | Non-attainment counterexamples on $\mathbb{R}$ for unguarded `\min`/`\argmin` using $\ell(x,y,\hat y) = (1 + e^{\hat y})^{-1}$, plus 2-round continuous active-steering non-vacuity models |
| [OfflineDP.lean](Papers/arxiv_2301_00032/OfflineDP.lean) | Theorem 3 (`th:opt_dp_LDI`), Corollary 1 (`BL_DI_v1.tex:549-555`), countable measurability, and finite-$\widehat{\mathsf{Y}}$ optimal policy existence |
| [OnlineDP.lean](Papers/arxiv_2301_00032/OnlineDP.lean) | Theorem 6 (`th:opt_dp_onLDI`), Corollary 2 (`BL_DI_v1.tex:891-897`), countable measurability, and finite-$\widehat{\mathsf{Y}}$ optimal policy existence |
| [KnownModelDP.lean](Papers/arxiv_2301_00032/KnownModelDP.lean) | Section 2 (`sec:overview_di`, `BN_DI_1.png`): known-kernel dynamic inference, reduction to trivial-prior `OfflineDP`, Bellman optimality, finite-$\widehat{\mathsf{Y}}$ existence, 2-round known-model active steering, and non-stationary $K_{Y_i \mid X_i}$ counterexample (`nonstationary_knownBarEll_counterexample`) |

## Item-to-Lean Correspondence

| Paper Item (`BL_DI_v1.tex`) | Lean Declaration(s) (`Papers.arxiv_2301_00032.*`) |
| :--- | :--- |
| Sec. 2 (`sec:overview_di`, Eqs. 1–4, `BN_DI_1.png`) | `KnownStrategy`, `MarkovKnownStrategy`, `knownMeasure`, `knownInferenceLoss`, `knownBarEll`, `knownReducedLoss`, `knownInferenceLoss_eq_knownReducedLoss_of_bdd`, `exists_markov_knownInferenceLoss_le`, `knownOptQ`, `knownOptV`, `IsKnownBellmanOptimal`, `isLeast_knownInferenceLoss_of_bellmanOptimal`, `corollary_isLeast_knownTailLoss`, `exists_knownBellmanOptimal_of_finite`, `knownSteering_active_steering`, `knownNonstationaryMeasure`, `knownNonstationaryInferenceLoss`, `nonstationary_knownBarEll_counterexample` |
| Def. 1 (`BL_DI_v1.tex:256-258`, `BN_LDI_1.png`) | `OfflineStrategy`, `MarkovOfflineStrategy`, `offlinePosterior`, `offlineMeasure` |
| Eq. `eq:problem_LDI` (`277`), `eq:def_tilde_ell` (`292`), `eq:def_inf_loss` (`315`) | `offlineInferenceLoss`, `posteriorExpectedLoss`, `offlineReducedLoss` |
| Lemma 1 (`lm:cond_ind_W_LDI`, `269-271`) | `offline_condIndepFun_W_obsEst`, `offline_condIndepFun_W_obs_est` |
| Theorem 1 (`th:loss_LDI`, `285-294`, App. A) | `offlineInferenceLoss_eq_offlineReducedLoss`, `offlineInferenceLoss_eq_offlineReducedLoss_of_bdd` |
| Lemma 2 (`lm:controlled_MC_LDI`, `327-333`, App. B) | `compProd_offline_stateAction_nextObs`, `offline_controlled_markov_kernel_ae_eq`, `offline_controlled_markov_condExp_ae_eq` |
| Lemma 3 (`lm:gen_Blackwell`, `352-357`, App. C) & Remark (`358-363`) | `exists_measurable_comp_expectation_le`, `generalized_blackwell_sInf_eq`, `generalized_blackwell_iInf_eq`, `generalized_blackwell_min_iff`, `generalized_blackwell_isLeast_of_selector`, `blackwell_irrelevant_info_sInf_eq`, `blackwell_irrelevant_info_min_iff` |
| Lemma 4 (`lm:last_round`, `380-385`, App. D) | `exists_markov_last_round_offlineReducedLoss_le`, `exists_markov_last_round_offlineInferenceLoss_le` |
| Lemma 5 (`lm:i-1th_round`, `403-408`, App. E) | `exists_markov_prev_round_offlineReducedLoss_le`, `exists_markov_prev_round_offlineInferenceLoss_le` |
| Theorem 2 (`th:Markov_LDI`, `452-455`, App. F) | `exists_markov_offlineInferenceLoss_le`, `sInf_markov_offlineInferenceLoss_eq`, `iInf_markov_offlineInferenceLoss_eq`, `isLeast_markov_offlineInferenceLoss_iff` |
| Eqs. `eq:dp_LDI_V`–`eq:def_Vmi` (`483-495`) | `offlineOptQ`, `offlineOptV`, `IsOfflineBellmanOptimal`, `offlineLossToGo` |
| Theorem 3 (`th:opt_dp_LDI`, `500-508`, App. G) | `offlineOptV_le_offlineLossToGo`, `offlineLossToGo_eq_offlineOptV_of_eq`, `isLeast_offlineInferenceLoss_of_bellmanOptimal`, `exists_offlineBellmanOptimal_of_finite` |
| Corollary 1 (`BL_DI_v1.tex:549-555`) | `corollary1_isLeast_offlineTailLoss`, `corollary_finite_offlineBellmanOptimal_isLeast` |
| Def. 2 (`BL_DI_v1.tex:566-568`, `BN_onLDI_1.png`) | `OnlineStrategy`, `MarkovOnlineStrategy`, `onlineMeasure`, `onlineCondPosterior`, `onlinePi`, `onlineInferenceLoss`, `onlineReducedLoss` |
| Lemma 6 (`lm:cond_ind_W_onLDI`, `585-587`) | `online_condIndepFun_W_prefix_obs_est`, `online_condIndepFun_W_obs_est` |
| Theorem 4 (`th:loss_onLDI`, `602-611`, App. H) | `onlineInferenceLoss_eq_onlineReducedLoss`, `onlineInferenceLoss_eq_onlineReducedLoss_of_bdd`, `onlineInferenceLoss_eq_condPosterior_loss` |
| Lemma 7 (`lm:controlled_MC_onLDI`, `643-650`, App. I) | `bayesUpdate`, `measurable_bayesUpdate`, `compProd_online_stateAction_nextState`, `online_controlled_markov_kernel_ae_eq`, `online_controlled_markov_condExp_ae_eq` |
| Lemma 8 (`lm:cond_P`, `652-658`, App. J) | `condExp_markovChain_kernel_ae_eq`, `condExp_markovChain_posterior_ae_eq`, `cond_markovChain_kernel_eq`, `cond_markovChain_posterior_eq` |
| Lemma 9 (`lm:last_round_on`, `708-713`, App. K) | `exists_markov_last_round_onlineReducedLoss_le`, `exists_markov_last_round_onlineInferenceLoss_le` |
| Lemma 10 (`lm:i-1th_round_on`, `731-736`, App. L) | `exists_markov_prev_round_onlineReducedLoss_le`, `exists_markov_prev_round_onlineInferenceLoss_le` |
| Theorem 5 (`th:Markov_onLDI`, `780-783`, App. M) | `exists_markov_onlineInferenceLoss_le`, `sInf_markov_onlineInferenceLoss_eq`, `iInf_markov_onlineInferenceLoss_eq`, `isLeast_markov_onlineInferenceLoss_iff` |
| Eqs. `eq:dp_onLDI_V`–`eq:def_Vi_on` (`811-823`) | `onlineBeliefNextKernel`, `onlineBeliefObsKernel`, `onlineOptQ`, `onlineOptV`, `IsOnlineBellmanOptimal`, `onlineLossToGo` |
| Theorem 6 (`th:opt_dp_onLDI`, `828-836`, App. N) | `onlineOptV_le_onlineLossToGo`, `onlineLossToGo_eq_onlineOptV_of_eq`, `isLeast_onlineInferenceLoss_of_bellmanOptimal`, `exists_onlineBellmanOptimal_of_finite` |
| Corollary 2 (`BL_DI_v1.tex:891-897`) | `corollary2_isLeast_onlineTailLoss`, `corollary2_prod_isLeast_markovTailLoss`, `corollary2_isLeast_prefixTailLoss`, `corollary_finite_onlineBellmanOptimal_isLeast` |

## Formalization Notes

**Source**: Aolin Xu, Peng Guan, *Bayesian Learning for Dynamic Inference*, `arXiv:2301.00032v1` (`BL_DI_v1.tex`).

Both discrepancies documented below are repairable gaps: for each item, the Lean 4 formalization supplies explicit counterexamples on $\mathbb{R}$ under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) together with the sharp verified formulations and all downstream results inside `namespace Papers.arxiv_2301_00032`. Standard regularity hypotheses left implicit in the manuscript (measurability, boundedness or integrability of $\ell$, nonemptiness of action/parameter spaces, $0 < n$, standard Borel and countably generated space assumptions for regular conditional distributions and Giry singleton measurability, almost-everywhere conditional-expectation equality, and nonzero-probability guards in elementary ratios $P[\cdot \mid \cdot]$) are incorporated directly into the theorem statements.

### 1. Non-Attainment of `\min` and `\argmin` over Non-Compact Action Spaces $\widehat{\mathsf{Y}}$

- **Source locations**:
  - Section 2 (`sec:overview_di`), `BL_DI_v1.tex:218, 228, 234` (known-model $V^*_i$, $\psi^*_i$, and tail minimum)
  - Section 3.1, Lemma 3 (`lm:gen_Blackwell`, `BL_DI_v1.tex:352-357`) and Remark (`BL_DI_v1.tex:358-363`)
  - Section 3.1, Theorem 2 (`th:Markov_LDI`, `BL_DI_v1.tex:452-455`)
  - Section 3.2, Eqs. `eq:dp_LDI_V`–`eq:dp_LDI_policy` (`BL_DI_v1.tex:483-489`), Theorem 3 (`th:opt_dp_LDI`, `500-508`), and Corollary 1 (`549-555`)
  - Section 4.1, Theorem 5 (`th:Markov_onLDI`, `BL_DI_v1.tex:780-783`)
  - Section 4.2, Eqs. `eq:dp_onLDI_V`–`eq:dp_onLDI_policy` (`BL_DI_v1.tex:811-817`), Theorem 6 (`th:opt_dp_onLDI`, `828-836`), and Corollary 2 (`891-897`)
- **Issue**: Without compactness or attainment assumptions on the action/estimate space $\widehat{\mathsf{Y}}$ and loss $\ell$, pointwise and policywise infima of expected losses need not be attained. Consequently, literal `\min` and `\argmin` expressions in Lemma 3, Theorems 2, 3, 5, and 6, Corollaries 1 and 2, and Section 2 do not exist in general.
- **Counterexamples & Repairs**:
  - `Counterexamples.lean` instantiates the strictly positive bounded measurable logistic tail loss $\ell(x, y, \hat y) = (1 + e^{\hat y})^{-1}$ on $\widehat{\mathsf{Y}} = \mathbb{R}$ and proves non-existence of an attaining minimum or Bellman-optimal strategy for generalized Blackwell (`not_exists_isLeast_blackwell_logistic`), offline Bellman optimality (`not_exists_offlineBellmanOptimal_logistic`), online Bellman optimality (`not_exists_onlineBellmanOptimal_logistic`), offline/online inference loss minimization (`not_exists_isLeast_offlineInferenceLoss_logistic`, `not_exists_isLeast_onlineInferenceLoss_logistic`), and a combined 2-round continuous example (`logistic_nonattainment_twoRound_real`).
  - `Blackwell.lean`, `OfflineMarkov.lean`, and `OnlineMarkov.lean` prove the exact `sInf`/`iInf` identities without attainment assumptions (`generalized_blackwell_sInf_eq`, `sInf_markov_offlineInferenceLoss_eq`, `sInf_markov_onlineInferenceLoss_eq`) together with exact `min`/`IsLeast` characterizations when an attaining estimator exists (`generalized_blackwell_min_iff`, `isLeast_markov_offlineInferenceLoss_iff`, `isLeast_markov_onlineInferenceLoss_iff`).
  - `OfflineDP.lean`, `OnlineDP.lean`, and `KnownModelDP.lean` characterize optimal policies via pointwise `IsOfflineBellmanOptimal` / `IsOnlineBellmanOptimal` / `IsKnownBellmanOptimal` attainment (`isLeast_offlineInferenceLoss_of_bellmanOptimal`, `isLeast_onlineInferenceLoss_of_bellmanOptimal`, `isLeast_knownInferenceLoss_of_bellmanOptimal`, plus Corollaries 1–2) and prove existence of optimal Bellman strategies without external attainment assumptions whenever $\widehat{\mathsf{Y}}$ is finite (`exists_offlineBellmanOptimal_of_finite`, `exists_onlineBellmanOptimal_of_finite`, `exists_knownBellmanOptimal_of_finite`).

### 2. Stationary Observation-to-Quantity Kernel Specialization in Section 2 (`sec:overview_di`)

- **Source locations**: Section 2 (`sec:overview_di`, `BL_DI_v1.tex:172` vs. `197-229` and Sections 3–4 `247, 563`).
- **Issue**: Line 172 introduces round-indexed quantity kernels $(K_{Y_i|X_i})_{i=1}^n$, whereas lines 197–229 formulate the MDP reformulation $\E[\sum_{i=1}^n \ell(X_i, Y_i, \widehat{Y}_i)] = \E[\sum_{i=1}^n \bar{\ell}(X_i, \widehat{Y}_i)]$ (`eq:di_mdp`), the single effective loss $\bar{\ell}(x, \hat y) = \mathbb{E}[\ell(x, Y, \hat y) \mid X = x]$, and the Bellman recursions $Q^*_i, V^*_i$ using a single time-homogeneous kernel $K_{Y|X}$ (matching the shared $P_{Y|X,W}$ assumption of Sections 3–4). Without time-homogeneity of $K_{Y_i|X_i}$, no single round-independent function $\bar{\ell} : \mathsf{X} \times \widehat{\mathsf{Y}} \to \mathbb{R}$ represents the conditional stage loss across rounds.
- **Counterexample & Repair** (`KnownModelDP.lean`):
  - `knownNonstationaryMeasure` and `knownNonstationaryInferenceLoss` formalize the two-round and general $n$-round known-model inference law for arbitrary round-indexed kernels `K_Y : Fin n → Kernel X Y` (agreeing with `knownMeasure` whenever `K_Y` is constant, `knownNonstationaryMeasure_const`).
  - `nonstationary_knownBarEll_counterexample` exhibits bounded continuous loss $\ell(x, y, \hat y) = \min(1, (y - \hat y)^2)$ on $\mathsf{X} = \mathsf{Y} = \widehat{\mathsf{Y}} = \mathbb{R}$ with $K_{Y_1|X_1} = \delta_0$ and $K_{Y_2|X_2} = \delta_1$, proving that no round-independent $\bar{\ell} : \mathbb{R} \times \mathbb{R} \to \mathbb{R}$ satisfies $\bar{\ell}(x, \hat y) = \int \ell(x, y, \hat y)\, K_{Y_i|X_i}(\mathrm{d}y \mid x)$ in both rounds or satisfies Eq. `eq:di_mdp` across all two-round strategies.
  - `KnownModelDP.lean` formalizes the Section 2.2 MDP equivalence and Bellman optimality theorems cleanly under a stationary quantity kernel `K_Y : Kernel X Y` (`knownBarEll`, `knownOptQ`, `knownOptV`, `IsKnownBellmanOptimal`) and bridges them directly to the Section 3 offline framework at `W := Unit`, `Z := Unit`, `m := 0`.
