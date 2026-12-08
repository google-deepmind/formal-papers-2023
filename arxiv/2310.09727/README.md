# Provably Fast Convergence of Independent Natural Policy Gradient for Markov Potential Games (`arXiv:2310.09727v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Youbang Sun, Tao Liu, Ruida Zhou, P. R. Kumar, Shahin Shahrampour
- **Preprint**: [arXiv:2310.09727v2](https://arxiv.org/abs/2310.09727) (`cs.LG`, `math.OC`, 2023)
- **Root Module**: `Papers.arxiv_2310_09727` (`Papers/arxiv_2310_09727/`)

## Source & Attribution

- **Title**: *Provably Fast Convergence of Independent Natural Policy Gradient for Markov Potential Games*
- **Author(s)**: Youbang Sun, Tao Liu, Ruida Zhou, P. R. Kumar, Shahin Shahrampour
- **Copyright**: Copyright © 2023 Youbang Sun, Tao Liu, Ruida Zhou, P. R. Kumar, Shahin Shahrampour (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.09727 (`arXiv:2310.09727v2`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This package formalizes in Lean 4 (`v4.36.0`) the mathematical definitions, assumptions, lemmas, propositions, theorems, and corollaries of Sun, Liu, Zhou, Kumar, and Shahrampour (*Provably Fast Convergence of Independent Natural Policy Gradient for Markov Potential Games*, `arXiv:2310.09727v2`), proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). (Section 4 and Appendix E figures in the source preprint are empirical convergence plots illustrating the theoretical bounds rather than formal mathematical claims; the $2 \times 2$ matrix game of Appendix E is formalized in `PotentialGames.lean`.)

In addition to all main theoretical results—the $\mathcal{O}(1/K)$ ergodic Nash-equilibrium gap convergence rates for static potential games (`pg_thm`), Markov potential games (`npg_thm`), asymptotically positive suboptimality gaps (`npg_thm_lim`, `npg_thm_lim_of_isolated`), and the general Markov potential game formulation (`thm_gen_mpg`, `thm_gen_mpg_of_isolated`) together with explicit $\mathcal{O}(1/\varepsilon)$ iteration complexities—this formalization includes:
- Unconditional non-degenerate intended-domain joint non-vacuity witnesses (`witnessGame` and `witnessInitPolicy` in `Papers/arxiv_2310_09727/Witnesses.lean`), verifying that all hypotheses of `npg_thm`, `npg_thm_lim_of_isolated`, and `thm_gen_mpg_of_isolated` are simultaneously inhabited on a multi-state, non-identical-reward, nontrivial-transition Markov potential game initialized at an interior non-equilibrium policy.
- Formalized counterexamples, sharp repairs, and boundary sharpness lemmas for two minor Case-1 statement discrepancies documented under `## Formalization Notes` below.

## Module Structure

| Module | Description |
| :--- | :--- |
| `Papers/arxiv_2310_09727/` | Top-level umbrella re-exporting all submodules below. |
| `Papers/arxiv_2310_09727/Defs.lean` | Stochastic games, decentralized product policies, softmax parameterization, value / action-value / advantage and marginalized functions, state visitation distributions, infinite-horizon trajectory series, performance difference lemmas, Markov potential games (`IsMarkovPotentialGame`, `IsGeneralMarkovPotentialGame`), Nash and $\varepsilon$-Nash policies, NE-gap upper bounds, and distribution mismatch bounds. |
| `Papers/arxiv_2310_09727/RatioBounds.lean` | Two-level exponential-tilt ratio lower bound (`weightedExpRatio_ge_two_level`, `weightedExpRatio_ge_two_level_of_antitone`, Appendix D), `argmaxActions`, suboptimality gap `actionSuboptGap`, exponential-tilt updates (`expTiltPMF`), symmetrized KL identity for multiplicative weights, Pinsker and product-PMF KL tensorization, and single-agent exponential-tilt improvement and $\alpha \to \infty$ limit. |
| `Papers/arxiv_2310_09727/PotentialGames.lean` | Section 3.1 & Appendix A: marginalized reward total-variation Lipschitz bound (`bound_TV`), potential ascent under independent NPG (`phi_diff`), gap-dependent lower bound (`lem:upper`), $\mathcal{O}(1/K)$ ergodic NE-gap convergence (`pg_thm`), affine coset and `finrank` characterization of the potential-game reward class (`lem:potential-func`), and the Appendix E $2 \times 2$ parameterized matrix game. |
| `Papers/arxiv_2310_09727/MarkovPotentialGames.lean` | Section 3.2 & Appendix B: stationary policies (`IsStationaryPolicy`, `HasIsolatedStationaryPolicies`), asymptotic suboptimality gap (`HasAsymptoticSuboptGap`), residual advantage invariance (`lem:mpg-prop`), exploration assumption (`HasExploration`) and distribution mismatch coefficient `mismatchCoeff`, potential ascent under independent MPG NPG (`lem:phi_diff_mpg`), MPG exponential-tilt lower bound (`lem:appendix_f`), and $\mathcal{O}(1/K)$ ergodic NE-gap convergence (`npg_thm`). |
| `Papers/arxiv_2310_09727/SuboptimalityGap.lean` | Section 3.3 & Appendix B Corollary: $\omega$-limit connectedness and unconditional proof of asymptotic policy convergence (`prop:asym`), automatic positivity $c > 0$, relaxed $\mathcal{O}(1/K)$ convergence (`npg_thm_lim`, `npg_thm_lim_of_isolated`), and $\mathcal{O}(1/\varepsilon)$ complexity (`exists_isEpsNashPolicy_of_npg_thm_lim`). |
| `Papers/arxiv_2310_09727/GeneralMPG.lean` | Appendix C: second-order telescoping decomposition (`lem:perf_diff_ding`), two-player/pairwise second-order performance difference bound (`lem:2nd_ord_perf_diff_ding`), and one-step general potential ascent bound (`lem:general_perf_bound`). |
| `Papers/arxiv_2310_09727/GeneralMPGConvergence.lean` | Appendix C: asymptotic policy convergence and $\mathcal{O}(1/K)$ / $\mathcal{O}(1/\varepsilon)$ ergodic NE-gap convergence (`thm_gen_mpg`, `thm_gen_mpg_of_isolated`, `exists_isEpsNashPolicy_of_thm_gen_mpg`) under the general MPG formulation (`def_general_MPG`). |
| `Papers/arxiv_2310_09727/Witnesses.lean` | Unconditional non-degenerate joint non-vacuity witnesses (`witnessGame`, `witnessInitPolicy`) for all main theorems, mixed best-response NE-gap bound (`StochasticGame.neGap_le_sum_of_isBestResponse`), Case-1 counterexamples (`not_zero_mem_potentialRewardClass_scaledAppendixEPotential`, `exists_mpgMinSuboptGap_gt_one`), and boundary sharpness lemmas for $c \in (0, 1)$. |

## TeX-to-Lean Correspondence

All declarations below live inside `namespace Papers.arxiv_2310_09727`.

| Source Label (`neurips_2023.tex`) | Lean Declaration(s) | Module |
| :--- | :--- | :--- |
| Section 2 (`\label{formulation}`, Eq. `eqn:Q_V_def`, `marginalized_Q_A`) | `StochasticGame`, `DecentralizedPolicy`, `softmaxPolicy`, `StochasticGame.valueFn`, `StochasticGame.qFn`, `StochasticGame.advFn`, `StochasticGame.marginalQFn`, `StochasticGame.marginalAdvFn`, `StochasticGame.stateVisitation` | `Defs.lean` |
| Definition 1 (`\label{MPG_formulation}`, L315–322) | `StochasticGame.IsMarkovPotentialGame`, `StochasticGame.potentialValue_nonneg`, `StochasticGame.potentialValue_le` | `Defs.lean` |
| Definition 2 & Eq. `ne-gap-upperbound` (L334–349) | `StochasticGame.IsNashPolicy`, `StochasticGame.neGap`, `StochasticGame.IsEpsNashPolicy`, `StochasticGame.neGap_le_sum_bestResponse`, `StochasticGame.neGap_le_sum_max_marginalAdvFn`, `StochasticGame.neGap_le_sum_of_isBestResponse` | `Defs.lean`, `Witnesses.lean` |
| Section 3.1 (`\label{PG-NPG}`, Eq. `f_function`, `delta_def`) | `pgNpgStep`, `pgNpgTrajectory`, `pgF`, `pgFInfty`, `pgBestActionMass`, `pgInfBestActionMass`, `pgSuboptGap`, `pgMinSuboptGap` | `PotentialGames.lean` |
| Lemma 1 (`\label{phi_diff}`, L397–402, L972–1016) | `staticExpectedPotential_pgNpgStep_sub_ge`, `staticExpectedPotential_le_pgNpgStep` | `PotentialGames.lean` |
| Lemma 2 (`\label{lem:upper}`, L428–434, L1023–1051) | `pgF_ge_pgFInfty_mul` | `PotentialGames.lean` |
| Theorem 1 (`\label{PG_thm}`, L438–452) | `pg_thm` | `PotentialGames.lean` |
| Section 3.2 (`\label{MPG-NPG}`, L476–480) | `StochasticGame.mpgNpgStep`, `StochasticGame.mpgNpgTrajectory` | `MarkovPotentialGames.lean` |
| Lemma 3 (`\label{lem:mpg-prop}`, L489–495, L1079–1103) | `StochasticGame.sum_sub_mul_residual_marginalAdvFn_eq_zero`, `StochasticGame.residual_marginalAdvFn_eq_zero`, `StochasticGame.marginalAdvFn_eq_potential_marginalAdvFn` | `MarkovPotentialGames.lean` |
| Assumption 1 (`\label{ass:explor}`, L498–501) | `StochasticGame.HasExploration`, `StochasticGame.mismatchCoeff`, `StochasticGame.mismatchCoeff_pos` | `Defs.lean` |
| Lemma 4 (`\label{lem:phi_diff_mpg}`, L513–518, L1108–1165) | `StochasticGame.expectedPotential_mpgNpgStep_sub_ge`, `StochasticGame.expectedPotential_mpgNpgStep_ge` | `MarkovPotentialGames.lean` |
| Theorem 2 (`\label{NPG_thm}`, L521–536, L1201–1225) | `StochasticGame.npg_thm` | `MarkovPotentialGames.lean` |
| Proposition 1 (`\label{prop:asym}`, L569–572) | `StochasticGame.IsStationaryPolicy`, `StochasticGame.HasIsolatedStationaryPolicies`, `StochasticGame.exists_nash_tendsto_mpgNpgTrajectory` | `MarkovPotentialGames.lean`, `SuboptimalityGap.lean` |
| Assumption 2 (`\label{ass:lim}`, L577–580) | `StochasticGame.HasAsymptoticSuboptGap`, `StochasticGame.HasAsymptoticSuboptGap.exists_threshold_ge_half` | `MarkovPotentialGames.lean` |
| Corollary 1 (`\label{NPG_thm_lim}`, L584–590, L1228–1257) | `StochasticGame.npg_thm_lim`, `StochasticGame.npg_thm_lim_of_isolated`, `StochasticGame.exists_isEpsNashPolicy_of_npg_thm_lim` | `SuboptimalityGap.lean` |
| Lemma 5 (`\label{bound_TV}`, L955–967) | `abs_staticMarginalReward_sub_le_two_mul_pmfTvDist`, `norm_staticMarginalReward_sub_le_two_mul_pmfTvDist` | `PotentialGames.lean` |
| Lemma 6 (`\label{lem:potential-func}`, L1057–1067) | `potentialRewardClass`, `isExactPotential_iff_forall_mem_potentialRewardClass`, `mem_potentialRewardClass_iff_sub_mem_dummyRewardSubspace`, `finrank_dummyRewardSubspace`, `finrank_quotient_dummyRewardSubspace` | `PotentialGames.lean` |
| Lemma 7 (`\label{lem:appendix_f}`, L1171–1196) | `StochasticGame.mpgF`, `StochasticGame.mpgFInfty`, `StochasticGame.mpgF_ge_mpgFInfty_mul` | `MarkovPotentialGames.lean` |
| Definition 3 (`\label{def_general_MPG}`, L1265–1271) | `StochasticGame.IsGeneralMarkovPotentialGame` | `Defs.lean` |
| Lemma 8 (`\label{lem:perf_diff_ding}`, L1277–1286) | `sub_eq_sum_single_add_sum_pairs` | `GeneralMPG.lean` |
| Lemma 9 (`\label{lem:2nd_ord_perf_diff_ding}`, L1288–1298) | `StochasticGame.abs_secondOrderPerfDiff_valueFn_le`, `StochasticGame.secondOrderPerfDiff_twoPlayer` | `GeneralMPG.lean` |
| Lemma 10 (`\label{lem:general_perf_bound}`, L1303–1308) | `StochasticGame.expectedGeneralPotential_mpgNpgStep_sub_ge`, `StochasticGame.expectedGeneralPotential_mpgNpgStep_ge` | `GeneralMPG.lean` |
| Theorem 3 (`\label{thm:gen-mpg}`, L1317–1325) | `StochasticGame.thm_gen_mpg`, `StochasticGame.thm_gen_mpg_of_isolated`, `StochasticGame.exists_isEpsNashPolicy_of_thm_gen_mpg` | `GeneralMPGConvergence.lean` |
| Lemma 11 (`\label{lem:ratio}`, L1330–1369) | `weightedExpRatio_ge_two_level`, `weightedExpRatio_ge_two_level_of_antitone` | `RatioBounds.lean` |
| Appendix E (`\label{app:addition-exp}`, L1373–1400) | `appendixEPotential`, `appendixEMatrixPayoff`, `isNashEquilibrium_and_pgSuboptGap_appendixEMatrixPayoff`, `nonvacuity_pg_thm` | `PotentialGames.lean` |

## Formalization Notes

Two minor Case-1 mathematical discrepancies encountered in `neurips_2023.tex` (`arXiv:2310.09727v2`) were formalized via concrete counterexamples under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and sharply repaired:

### 1. Affine vs. Linear Structure in the Proof of Lemma 6

- **Location**: `neurips_2023.tex:1057-1067` (`\label{lem:potential-func}`, Appendix A).
- **Original Statement & Proof**: The lemma states that for a fixed potential function $\phi$, the set of compatible agent-$i$ reward functions is
  $$\mathcal{R}_i = \left\{\phi(a_i, a_{-i}) + g_i(a_{-i}) : \forall g_i : \prod_{j \neq i} \mathcal{A}_j \to \mathbb{R}\right\} \subset \mathbb{R}^{\prod_j |\mathcal{A}_j|},$$
  and the proof states: *"Since $\mathcal{R}_i$ is a linear space with dimension $\prod_{j \neq i}|\mathcal{A}_j|$, $\mathcal{R}_i$ is the space of valid reward functions for potential games."*
- **Discrepancy**: The set-builder expression for $\mathcal{R}_i(\phi)$ is exact, and its underlying translation space $W_i = \{g_i \circ \mathrm{otherAction}_i : g_i : \mathcal{A}_{-i} \to \mathbb{R}\}$ is indeed a linear subspace of dimension $\prod_{j \neq i} |\mathcal{A}_j|$. However, when $\phi$ depends non-trivially on agent $i$'s action $a_i$, the zero reward function does not belong to $\mathcal{R}_i(\phi)$, so $\mathcal{R}_i(\phi)$ is an *affine coset* $\phi + W_i$ rather than a linear subspace.
- **Formalized Counterexample & Repair**:
  - Counterexample: `Papers.arxiv_2310_09727.not_zero_mem_potentialRewardClass_scaledAppendixEPotential` (`Papers/arxiv_2310_09727/Witnesses.lean`), proving that $0 \notin \mathcal{R}_0(\phi)$ for the scaled Appendix E potential `scaledAppendixEPotential`.
  - Sharp repair: `Papers.arxiv_2310_09727.mem_potentialRewardClass_iff_sub_mem_dummyRewardSubspace`, `Papers.arxiv_2310_09727.finrank_dummyRewardSubspace`, and `Papers.arxiv_2310_09727.finrank_quotient_dummyRewardSubspace` (`Papers/arxiv_2310_09727/PotentialGames.lean`), characterizing $\mathcal{R}_i(\phi)$ as the affine translate $\phi + \mathrm{dummyRewardSubspace}\ A\ i$ and proving $\dim(\mathrm{dummyRewardSubspace}\ A\ i) = \prod_{j \neq i} |\mathcal{A}_j|$.

### 2. Upper Range Annotation $\delta^k, \delta_K \in (0, 1)$ in Theorem 2

- **Location**: `neurips_2023.tex:533` (`\label{NPG_thm}`, Section 3.2).
- **Original Statement**: Theorem 2 writes
  $$\delta^k := \min_{i \in [n],\, s \in \mathcal{S}} \left[\bar{A}_i^{\pi^k}(s, a_{i_p}^k) - \bar{A}_i^{\pi^k}(s, a_{i_q}^k)\right], \qquad \delta_K = \min_{0 \le k \le K-1} \delta^k \in (0, 1).$$
- **Discrepancy**: While single-step rewards satisfy $r_i(s, \mathbf{a}) \in [0, 1]$, in discounted multi-state Markov potential games ($\gamma \in (0, 1)$) the discounted value and marginalized advantage functions take values in $[0, \frac{1}{1-\gamma}]$ and $[-\frac{1}{1-\gamma}, \frac{1}{1-\gamma}]$. Consequently, even when **all** standing and local hypotheses of Theorem 2 (`IsMarkovPotentialGame`, $0 \le \phi \le \phi_{\max}$, `HasExploration`, `HasIsolatedStationaryPolicies`, softmax interiority `IsInteriorPolicy`, and $0 < \text{NE-gap}(\pi^0)$) hold simultaneously, the suboptimality gap $\delta^k$ and $\delta_K$ can strictly exceed $1$.
- **Formalized Counterexample & Repair**:
  - Counterexample: `Papers.arxiv_2310_09727.exists_mpgMinSuboptGap_gt_one` (`Papers/arxiv_2310_09727/Witnesses.lean`), constructing a $2$-player, $2$-state, $2$-action identical-interest Markov potential game (`suboptCounterGame`) with $\gamma = 19/20$, rewards $r_i(s, \mathbf{a}) = \mathbf{1}_{s=1} \in \{0, 1\}$, additive transition $P(1 \mid s, \mathbf{a}) = \frac{1}{2}(\mathbf{1}_{a_0=1} + \mathbf{1}_{a_1=1})$, and uniform initial state distribution $\rho$, satisfying `HasIsolatedStationaryPolicies` and all other hypotheses of Theorem 2, initialized at the strictly interior non-equilibrium policy `suboptCounterPolicy`, for which $\delta^0 = \delta_1 = 95/48 > 1$.
  - Sharp repair: The convergence bound of Theorem 2 (`Papers.arxiv_2310_09727.StochasticGame.npg_thm` in `MarkovPotentialGames.lean`) requires only the strict positivity condition $\delta_K > 0$ (and $c > 0$), without needing $\delta_K < 1$ or isolated stationary points.
  - Sharpness remark on $c \in (0, 1)$ (`neurips_2023.tex:531`): Under the paper's standing softmax parameterization (`IsInteriorPolicy π₀`, `neurips_2023.tex:324-327`) and $\delta^0 > 0$, `Papers.arxiv_2310_09727.mpgInfBestActionMass_lt_one_of_isInteriorPolicy` (`Witnesses.lean`) confirms that $c < 1$ holds automatically; relaxing either softmax interiority (`exists_mpgInfBestActionMass_eq_one_pure`) or $\delta^0 > 0$ (`exists_mpgInfBestActionMass_eq_one_interior`) permits $c = 1$.
