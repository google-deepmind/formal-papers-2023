# Application of the Deffuant Model in Money Exchange (`arXiv:2307.02512v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Hsin-Lun Li, *Application of the Deffuant model in money exchange* (`arXiv:2307.02512v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Source paper: Hsin-Lun Li, *Application of the Deffuant model in money exchange*, `arXiv:2307.02512v1` (https://arxiv.org/abs/2307.02512).

Note on numbering: the source LaTeX shares a single counter across definitions, theorems, and lemmas, yielding the compiled numbering:
- Definitions 1–2 (Section 1: social graphs and $\delta$-triviality),
- Theorem 3 (Section 2: equal-wealth convergence),
- Theorem 4 (Section 2: order-statistic asymptotic stability),
- Lemma 5 (Section 3: one-step dispersion identity),
- Lemma 6 (Section 3: eventual componentwise $\delta$-triviality).

### 1. Regime Hypothesis for Monotonicity of $Z(t)$ in Lemma 5

- **Source location**: `arXiv:2307.02512v1`, Section 3, Lemma 5.
- **Observation**: Lemma 5 states that $Z(t) = \sum_{i, j \in [n]} (m_i(t) - m_j(t))^2$ is monotone with respect to $t$ and satisfies
  $$Z(t) - Z(t + 1) = 2n \left(\frac{1}{\mu(t)} - 1\right) \mathbbm{1}\{\mu(t) \neq 0\} \sum_{i \in [n]} (m_i(t) - m_i(t + 1))^2.$$
  The displayed one-step identity holds unconditionally for all real sequences $\mu(t)$. However, because Section 1 introduces $\mu(t)$ ($t \ge 0$) as independent continuous real-valued random variables without requiring all $\mu(t)$ to lie on the same side of $\{0, 1\}$, the factor $\frac{1}{\mu(t)} - 1$ is positive when $\mu(t) \in (0, 1)$ and negative when $\mu(t) \in (-\infty, 0) \cup (1, \infty)$. When $\mu(0)$ is supported in $[1/4, 3/4]$ and $\mu(1)$ is supported in $[3/2, 5/2]$, a three-agent process satisfying all standing assumptions of Section 1 has $Z(1) < Z(0)$ and $Z(1) < Z(2)$ on an event of strictly positive probability, so $t \mapsto Z(t)$ is neither nonincreasing nor nondecreasing.
- **Counterexample in Lean**: `Papers.arxiv_2307_02512.instIsMoneyExchangeThreeAgent` and `Papers.arxiv_2307_02512.measure_not_monotone_and_not_antitone_threeAgent_ne_zero` in `Papers/arxiv_2307_02512/Basic.lean`.
- **Amended statements**:
  - Unconditional one-step identity: `Papers.arxiv_2307_02512.pairwiseSqDispersion_sub_moneyStep` and `Papers.arxiv_2307_02512.pairwiseSqDispersion_moneyTrajectory_sub_succ`.
  - Nonincreasing dispersion (`Antitone`) when $\mu(t) \in [0, 1]$ for all $t$: `Papers.arxiv_2307_02512.antitone_pairwiseSqDispersion_of_mem_Icc`.
  - Nondecreasing dispersion (`Monotone`) when $\mu(t) \le 0 \lor 1 \le \mu(t)$ (equivalently $|\mu(t) - 1/2| \ge 1/2$) for all $t$: `Papers.arxiv_2307_02512.monotone_pairwiseSqDispersion_of_le_zero_or_one_le` and `Papers.arxiv_2307_02512.monotone_pairwiseSqDispersion_of_half_le_abs_sub_half`.
  Both downstream results in the paper (Lemma 6 / Theorem 3 and Theorem 4) impose uniform bounds fixing one of these two regimes, so all subsequent theorem statements are unaffected.

### 2. Intermediate Limit Claim in the Proof of Theorem 4

- **Source location**: `arXiv:2307.02512v1`, Section 3, Proof of Theorem 4.
- **Observation**: The proof of Theorem 4 opens with the claim $\lim_{t \to \infty} |\mu(t) - 1/2| = 1/2$, arguing by contradiction along an increasing sequence $(t_k)_{k \ge 0}$ with $|\mu(t_k) - 1/2| \ge 1/2 + \delta$ via the second Borel–Cantelli lemma. Because Theorem 4 only assumes that the social graph $G(t)$ is complete infinitely many times rather than at every step, $G(t_k)$ may have no edges along $(t_k)$: when $G(2k)$ is complete and $G(2k + 1)$ is the empty graph while $\mu(2k) \in [-2^{-(2k+3)}, -2^{-(2k+4)}]$ and $\mu(2k + 1) \in [3/2, 5/2]$, all standing and local hypotheses of Theorem 4 are satisfied, yet $|\mu(2k + 1) - 1/2| \ge 1$ prevents $|\mu(t) - 1/2|$ from converging to $1/2$.
- **Counterexample to the intermediate proof step in Lean**: `Papers.arxiv_2307_02512.instIsMoneyExchangeOrderStabilityAlt` and `Papers.arxiv_2307_02512.orderStability_not_tendsto_abs_sub_half_when_empty_steps` in `Papers/arxiv_2307_02512/OrderStability.lean`.
- **Proof of Theorem 4 without extra hypotheses**: The statement of Theorem 4 itself holds in full generality (and without requiring completeness infinitely often or full candidate-support coverage). Whenever $|\mu(t) - 1/2| \ge 1/2$, the pre-transaction wealth vector $m(t)$ is a convex combination of $m(t + 1)$ and a coordinate transposition of $m(t + 1)$, yielding reverse majorization $m(t) \prec m(t + 1)$ (`Papers.arxiv_2307_02512.majorizedBy_self_moneyStep_of_half_le_abs_sub_half`). Consequently, for every $k$, the sum of the $k$ smallest wealths is nonincreasing in $t$ and bounded below by the debt credibility limits, whence every order statistic $m_{(i)}(t)$ converges as $t \to \infty$ almost surely (`Papers.arxiv_2307_02512.ae_exists_tendsto_orderStatistic`).

## Source & Attribution

- **Title**: *Application of the Deffuant model in money exchange*
- **Author(s)**: Hsin-Lun Li
- **Copyright**: Copyright © 2023 Hsin-Lun Li (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.02512 (`arXiv:2307.02512v1`); arXiv q-fin.MF (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, lemmas, theorems, and corollaries of `arXiv:2307.02512v1` under standard Lean axioms, with zero custom axioms or external assumptions. All paper-specific declarations reside in `namespace Papers.arxiv_2307_02512`.

The paper adapts the bounded-confidence Deffuant opinion-dynamics interaction to a conservative discrete-time money-exchange process among $n$ agents (`Fin n`) over a sequence of undirected social graphs $G(t)$ (`SimpleGraph (Fin n)`). At each time step $t \in \mathbb{N}$, a candidate unordered pair of distinct agents is sampled independently and identically (`candidateSupport`), and socially connected candidates update their wealths via parameter $\mu(t)$ subject to finite debt credibility bounds $m_i(t) \ge -d_i$ ($d_i > 0$).

Two complementary dynamical regimes are established:

1. **Equal-wealth convergence (Theorem 3)**: When $\sup_{t \ge 0} |\mu(t) - 1/2| < 1/2$ almost surely, the social graph $G(t)$ is connected infinitely many times, and every off-diagonal pair of agents belongs to the union of the candidate support, all agents' wealths converge almost surely to the conserved average wealth $\frac{1}{n} \sum_{j=1}^n m_j(0)$. For a constant connected social graph $H$, it suffices that all edges of $H$ lie in the union of the candidate support.
2. **Order-statistic asymptotic stability (Theorem 4)**: When $\inf_{t \ge 0} |\mu(t) - 1/2| \ge 1/2$ almost surely, each wealth vector $m(t)$ is majorized by $m(t + 1)$; combined with the credibility lower bounds $m_i(t) \ge -d_i$, every sorted wealth order statistic $m_{(i)}(t)$ converges almost surely as $t \to \infty$.

See [Formalization Notes](#formalization-notes) for details regarding regime-wise monotonicity in Lemma 5 and an intermediate step in the proof of Theorem 4.

## Module Structure

- `Papers/arxiv_2307_02512/`: Top-level umbrella module re-exporting all submodules.
- `Papers/arxiv_2307_02512/Basic.lean`:
  - Section 1 original Deffuant opinion step (`deffuantStep`, `sum_deffuantStep`, `deffuantStep_mem_Icc`; Equation (1)).
  - Section 1 update graphs (`updateGraph`) and componentwise $\delta$-triviality (`IsDeltaTrivial`, `AllComponentsDeltaTrivial`; Definitions 1–2).
  - Section 1 money-exchange step and trajectory (`moneyStep`, `moneyTrajectory`, `sum_moneyTrajectory`; Equation (2)), order preservation/reversal, richer-agent transaction regimes ($\mu \in (0, 1)$, $\mu > 1$, $\mu < 0$), candidate support (`candidateSupport`), and standing stochastic hypotheses (`IsMoneyExchange`).
  - Section 3 pairwise squared dispersion (`pairwiseSqDispersion`), exact one-step difference identity (`pairwiseSqDispersion_sub_moneyStep`, `pairwiseSqDispersion_moneyTrajectory_sub_succ`; Lemma 5), regime-wise monotonicity theorems (`antitone_pairwiseSqDispersion_of_mem_Icc`, `monotone_pairwiseSqDispersion_of_le_zero_or_one_le`), and a three-agent probability-space instantiation (`instIsMoneyExchangeThreeAgent`, `measure_not_monotone_and_not_antitone_threeAgent_ne_zero`).
- `Papers/arxiv_2307_02512/EqualWealth.lean`:
  - Section 3 eventual componentwise $\delta$-triviality of update graphs (`eventually_allComponentsDeltaTrivial_of_sup_lt_half`, `ae_eventually_allComponentsDeltaTrivial`; Lemma 6).
  - Majorization contraction and coordinatewise convergence (`majorizedBy_moneyStep_of_mem_Icc`, `exists_tendsto_coord_of_sup_lt_half`), finite-graph pigeonhole (`exists_connected_and_frequently_eq`), and second Borel–Cantelli edge recurrence (`ae_frequently_U_eq_of_mem_candidateSupport`).
  - Section 2 equal-wealth theorem (`ae_tendsto_average_wealth`; Theorem 3), constant-connected corollary (`ae_tendsto_average_wealth_of_const_connected`), and three-agent non-vacuity witness (`equalWealth_threeAgent_nonvacuous`).
- `Papers/arxiv_2307_02512/OrderStability.lean`:
  - Reverse majorization step (`majorizedBy_convex_swap`, `majorizedBy_self_moneyStep_of_half_le_abs_sub_half`) and sorted prefix-sum convergence (`exists_tendsto_incSort_of_majorizedBy_succ`).
  - Section 2 order-statistic stability theorem (`ae_exists_tendsto_orderStatistic`, `ae_exists_monotone_sum_eq_tendsto_orderStatistic`; Theorem 4), together with three-agent intended-domain and proof-step witnesses (`orderStability_joint_nonvacuity`, `orderStability_not_tendsto_abs_sub_half_when_empty_steps`).
