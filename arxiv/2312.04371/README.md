# Formalization of *A Scalable Network-Aware Multi-Agent Reinforcement Learning Framework for Decentralized Inverter-based Voltage Control* (`arXiv:2312.04371v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of the mathematical model, theoretical guarantees,
and scalability analysis of `arXiv:2312.04371v1` by Han Xu, Jialin Zheng, and Guannan Qu.

## Formalization Notes

The notes below record a formalization note encountered while formalizing Han Xu, Jialin Zheng, and
Guannan Qu, *"A Scalable Network-Aware Multi-Agent Reinforcement Learning Framework for
Decentralized Inverter-based Voltage Control"*, `arXiv:2312.04371v1` (`math.OC`, submitted
2023-12-07; https://arxiv.org/abs/2312.04371).

---

### 1. Reward Lower/Oscillation Hypothesis in Proposition 1

- **Source location**: `main.tex`, Section IV-A.1, Proposition 1
  (, lines 232–234), applied to the inverter
  voltage-control stage reward in Section II-B.4, Eq. (3) (,
  lines 127–136), in `arXiv:2312.04371v1`.
- **Statement in `arXiv:2312.04371v1`**:
  > *Proposition 1 (Lemma 2 in [20]). Assume $\forall i$, $r_i$ is upper bounded by $\overline{r}$.
  > Then the $(\frac{\overline{r}}{1-\gamma}, \gamma)$-exponential decay property holds.*
- **Note**:
  In the cited reference [20] — Guannan Qu, Adam Wierman, and Na Li, *"Scalable Reinforcement
  Learning for Multi-Agent Networked Systems"* (`arXiv:1912.02906`, Lemma 2) — stage rewards are
  assumed to be nonnegative and upper bounded ($0 \le r_i(s_i, a_i) \le \overline{r}$), so the
  pointwise oscillation $|r_i(s_i, a_i) - r_i(\tilde{s}_i, \tilde{a}_i)|$ at each future step
  $t \ge \kappa + 1$ is bounded by $\overline{r}$. Transcribing only the upper bound
  $r_i \le \overline{r}$ omits a lower bound on $r_i$. In particular, the paper's own piecewise
  voltage-regulation stage reward in Eq. (3) takes values in $[-10, 0.05]$: it satisfies
  $r_i \le \overline{r}$ with $\overline{r} = 0.05$ (or $\overline{r} = 1$), whereas single-step
  reward differences between nominal voltage ($v_{o,i} = 1$, $r_i = 0.05$) and large voltage
  deviations ($|1 - v_{o,i}| > 0.2$, $r_i = -10$) equal $10.05$, exceeding
  $\frac{\overline{r}}{1 - \gamma} \gamma^{\kappa + 1}$ at $\kappa = 0$, $\gamma = 1 / 2$
  ($5.025 > 0.05$ for $\overline{r} = 0.05$, and $5.025 > 1$ for $\overline{r} = 1$).
- **Counterexample in Lean**:
  `Papers.arxiv_2312_04371.not_hasExponentialDecay_sixDG_canonicalMDP_of_upper_bound_only`
  (in `Papers/arxiv_2312_04371/VoltageControlBenchmark.lean`) instantiates the 6-DG voltage-control
  networked MDP `canonicalDGVoltageMDP sixDGPathGraph (1 / 2)` with the Eq. (3) stage reward
  `dgStageReward`, verifies all networked-MDP standing assumptions and both upper bounds
  $r_i \le 1 / 20$ and $r_i \le 1$, and proves that neither
  $\left(\frac{1/20}{1 - 1/2}, \frac{1}{2}\right)$-exponential decay nor
  $\left(\frac{1}{1 - 1/2}, \frac{1}{2}\right)$-exponential decay holds.
- **Sharp amended statements in Lean**:
  - `Papers.arxiv_2312_04371.NetworkedMDP.hasExponentialDecay_of_nonneg_and_le` and
    `Papers.arxiv_2312_04371.NetworkedMDP.hasExponentialDecay_obsIndividualQ_of_nonneg_and_le`
    (`Papers/arxiv_2312_04371/ExponentialDecay.lean`): under $0 \le r_i(o_i, a_i) \le \overline{r}$
    (matching Lemma 2 of [20]), the exact $\left(\frac{\overline{r}}{1 - \gamma}, \gamma\right)$
    exponential decay property holds.
  - `Papers.arxiv_2312_04371.NetworkedMDP.hasExponentialDecay_stateIndividualQ_of_oscillation_le`
    and `Papers.arxiv_2312_04371.NetworkedMDP.hasExponentialDecay_obsIndividualQ_of_oscillation_le`
    (`Papers/arxiv_2312_04371/ExponentialDecay.lean`): under bounded reward oscillation
    $m_i \le r_i(o_i, a_i) \le m_i + \overline{r}$ (including $|r_i| \le \overline{r}$ with span
    $2\overline{r}$ in `NetworkedMDP.hasExponentialDecay_of_abs_le`), the
    $\left(\frac{\overline{r}}{1 - \gamma}, \gamma\right)$-exponential decay property holds.
  - `Papers.arxiv_2312_04371.dgVoltageControlMDP_hasExponentialDecay` and
    `Papers.arxiv_2312_04371.canonicalDGVoltageMDP_hasExponentialDecay`
    (`Papers/arxiv_2312_04371/ExponentialDecay.lean`): for the Eq. (3) voltage-control reward in
    $[-10, 0.05]$, the tight $\left(\frac{201 / 20}{1 - \gamma}, \gamma\right)$-exponential decay
    property holds unconditionally for every localized policy.

## Source & Attribution

- **Title**: *A Scalable Network-Aware Multi-Agent Reinforcement Learning Framework for Decentralized Inverter-based Voltage Control*
- **Author(s)**: Han Xu, Jialin Zheng, Guannan Qu
- **Copyright**: Copyright © 2023 Han Xu, Jialin Zheng, Guannan Qu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.04371 (`arXiv:2312.04371v1`, submitted 2023-12-07); arXiv `math.OC` (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All mathematical definitions, networked Markov decision process (MDP) constructions, numerical
discretization locality properties, propositions, critic truncation error bounds, Soft Actor-Critic
(SAC) Kullback-Leibler divergence reformulations, Appendix perturbation proofs, and analytic critic
input-dimension formulas in `arXiv:2312.04371v1` are proved **under standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`), with **no custom axioms, imported megatheorems, or
open-conjecture assumptions**.

- **Formalized mathematical content**:
  - Section II: undirected graph $\kappa$-hop neighborhoods $\mathcal{N}_i^\kappa$ and complements
    $\mathcal{N}_{-i}^\kappa$, general measurable-space partially observed networked MDPs with
    1-hop product transition kernels (Eq. (1)), decentralized stochastic policies, Ionescu-Tulcea
    infinite-horizon trajectory measures, discounted global welfare objective (Eq. (2)), the
    9-dimensional inverter measurement space and piecewise voltage-regulation stage reward (Eq. (3)),
    and the 3-DG circuit state-variable graph locality proof showing graph distance $\ge 4$ between
    non-adjacent DGs and exact invariance under explicit numerical discretizations of order $< 4$
    such as the 2nd-order trapezoidal predictor-corrector method (Section II-C, Figure 2).
  - Section IV-A: global and individual Q-functions (Eq. (4)), the $(c, \rho)$-exponential decay
    property (Eq. (5)), light-cone marginal indistinguishability and Proposition 1 under nonnegative
    bounded rewards as well as general bounded reward oscillation (with a companion sharpness
    counterexample on the 6-DG voltage-control MDP documented in `## Formalization Notes`), expectation-truncated
    $\kappa$-hop critics $\hat{Q}_i^\pi$ (Eq. (6)), the $c \rho^{\kappa+1}$ critic truncation error
    bound (Eq. (7)), and $\kappa$-hop neighbor critic sums (Eq. (8)).
  - Section IV-B: squashed Gaussian actor reparameterization $\tanh(\mu + \sigma \odot \epsilon)$
    under $\epsilon \sim \mathcal{N}(0, I)$ (Eqs. (9)–(10)), Polyak target updates, soft Bellman
    critic targets and regression loss (Eqs. (11)–(12)), and the SNA soft actor objective (Eq. (13)).
  - Section IV-C & Appendix: partition functions $Z(f)$ (Eq. (15)), Boltzmann-Gibbs tilted measures
    $e^f \nu / Z(f)$, exact equivalence between soft actor objectives and Kullback-Leibler
    divergences up to action-independent log-partition terms (Eqs. (14) & (16)), Appendix critic
    decompositions $f, \overline{f}, \hat{f}, \Delta\overline{f}, \Delta\hat{f}$ and oscillation
    bounds (Eqs. (17)–(25)), and Proposition 2 bounding the expected KL-divergence gap between CTDE
    and SNA actor objectives by $(1 + |\mathcal{N}_i^\kappa| / N) c \rho^{\kappa+1} \le
    2 c \rho^{\kappa+1}$.
  - Section V (analytic scalability & benchmark): centralized vs. $\kappa$-hop SNA critic input
    dimension formulas (`10 N` vs. `10 |\mathcal{N}_i^\kappa|`), verification of the Table I CTDE
    input dimensions (`60, 540, 840, 1140` for `N = 6, 54, 84, 114`), strict $\kappa = 1$ dimension
    reduction on the 6-DG feeder network, and an unconditional end-to-end trajectory theorem on
    `canonicalDGVoltageMDP sixDGPathGraph`.
- **Empirical material outside formal scope**:
  - Deep neural network training curves in PyTorch and dynamic MATPOWER electromagnetic transient
    simulation plots in Section V (Figures 5–8, compatibility plots with MATD3/MAAC/QMIX, and
    empirical neighborhood averages on external IEEE 118/145-bus MATPOWER case files in Table I).
- **Minor notation notes**:
  - In Eq. (3), the piecewise cases $|1 - v_{o,i}| \le 0.05$ and $0.05 \le |1 - v_{o,i}| \le 0.2$
    share the endpoint $|1 - v_{o,i}| = 0.05$; `dgVoltageReward` evaluates them sequentially
    (`|1 - v| ≤ 1 / 20`, then `|1 - v| ≤ 1 / 5`, else `-10`).
  - In Eq. (16), the subscript $\mathcal{N}_j$ omits the superscript $\kappa$ written in Eqs. (13),
    (17c), and (19); `snaCriticPotential` and `snaPointKL` use the $\kappa$-hop neighborhood
    $\mathcal{N}_j^\kappa$ matching Eqs. (13) and (17c).

## Section-to-Module Mapping

| Paper Section | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Umbrella export | `Papers/arxiv_2312_04371/` | Re-exports all modules under `namespace Papers.arxiv_2312_04371` |
| Section II (Networked MDP, Eqs. (1)–(3), Figs. 1–2) | `Papers/arxiv_2312_04371/NetworkedMDP.lean` | `hopNeighborhood`, `hopComplement`, `NetworkedMDP`, `LocalizedPolicy`, `globalTransKernel_apply_pi`, `discountedObjective`, `DGObservation`, `dgVoltageReward`, `four_le_edist_of_dg0_dg2`, `rkStep_dg0_invariant_of_dg2_perturbation`, `dgVoltageControlMDP`, `canonicalDGVoltageMDP` |
| Section IV-A (Exponential Decay & Truncation, Eqs. (4)–(8), Prop. 1) | `Papers/arxiv_2312_04371/ExponentialDecay.lean` | `avgGlobalQ`, `HasExponentialDecay`, `NetworkedMDP.stateIndividualQ`, `NetworkedMDP.obsIndividualQ`, `NetworkedMDP.hasExponentialDecay_of_nonneg_and_le`, `NetworkedMDP.hasExponentialDecay_stateIndividualQ_of_oscillation_le`, `canonicalDGVoltageMDP_hasExponentialDecay`, `truncatedQ`, `abs_sub_truncatedQ_le`, `neighborCriticSum` |
| Section IV-B & IV-C Gibbs/KL Core (Eqs. (9)–(16)) | `Papers/arxiv_2312_04371/GibbsKLDivergence.lean` | `squashedGaussianMap`, `squashedGaussianLaw`, `softTargetUpdate`, `sacCriticTarget`, `sacCriticLoss`, `snaActorPointObjective`, `snaActorObjective`, `partitionFunction`, `gibbsDistribution`, `gibbsKLReal`, `snaActorPointObjective_eq_gibbsKLReal`, `abs_gibbsKLReal_sub_le_two_step` |
| Section IV-C & Appendix (Actor Rationale, Prop. 2, Eqs. (17)–(25)) | `Papers/arxiv_2312_04371/ActorRationale.lean` | `ctdeCriticPotential`, `neighborExactPotential`, `snaCriticPotential`, `remoteCriticDiff_sub_le`, `truncCriticDiff_sub_le`, `abs_ctdePointKL_sub_snaPointKL_le`, `abs_ctdeExpectedKL_sub_snaExpectedKL_le`, `abs_ctdeJointExpectedKL_sub_snaJointExpectedKL_le`, `abs_ctdeJointExpectedKL_sub_snaJointExpectedKL_truncatedQ_le` |
| Section V Table I, Soft Actor Corollaries & 6-DG Benchmark | `Papers/arxiv_2312_04371/VoltageControlBenchmark.lean` | `NetworkedMDP.abs_stateIndividualQ_jointExpectedKL_sub_le`, `abs_normalizedActorObjective_sub_le`, `ctdeCriticInputDim`, `snaCriticInputDim`, `table1_ctdeCriticInputDims`, `sixDGPathGraph`, `sixDG_canonicalMDP_jointExpectedKL_bound`, `not_hasExponentialDecay_sixDG_canonicalMDP_of_upper_bound_only` |
