# Partial-Information $Q$-Learning for General Two-Player Stochastic Games (`arXiv:2302.10830v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of Negash Medhin, Andrew Papanicolaou, and Marwen
Zrida, *"Partial-Information Q-Learning for General Two-Player Stochastic Games"*,
`arXiv:2302.10830v1`.

All declarations are proved under **standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`) with zero `sorry` declarations and zero external megatheorem axioms. **Important
note on refuted claims**: Three key convergence claims in Section 3.3 — **Lemma 3.1, Part 1**,
**Lemma 3.2**, and **Theorem 3.1** — do not hold in full generality under the paper's
standing hypotheses (`IsPartialInfoGameProcess`). Each is refuted by an explicit
standard-Lean-axioms counterexample theorem in `Papers.arxiv_2302_10830.Counterexamples` (see
`## Formalization Notes` below); no conditional wrappers assuming those refuted convergence claims
are introduced. All sound definitions, propositions, examples, quantitative bounds, compactness
results, refutations, and standing-hypothesis non-vacuity witnesses are proved faithfully across
the seven modules below.

## Source & Attribution

- **Title**: *Partial-Information Q-Learning for General Two-Player Stochastic Games*
- **Author(s)**: Negash Medhin, Andrew Papanicolaou, and Marwen Zrida
- **Copyright**: Copyright © 2023 Negash Medhin, Andrew Papanicolaou, and Marwen Zrida (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.10830 (`arXiv:2302.10830v1`); arXiv cs.GT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2302_10830/` and `Papers/arxiv_2302_10830/*.lean`) and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint, translating and formalizing the mathematical definitions, statements, proofs, and counterexamples in Lean 4. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

1. **Lemma 3.1, Part 1 (`main.tex:371–397`, `arXiv:2302.10830v1`)**:
   Square-summability $\sum_{t=0}^\infty \|\overline{Q}_{t+1}^i - \overline{Q}_t^i\|^2 < \infty$
   implies $\|\overline{Q}_{t+1}^i - \overline{Q}_t^i\| \to 0$ and, together with uniform
   boundedness $\|\overline{Q}_t^i\| \le C(\|\overline{Q}_0^i\|, M)$, yields precompactness (so a
   joint convergent subsequence $(\overline{Q}_{\varphi(\ell)}^i, \overline{Q}_{\varphi(\ell)+1}^i,
   \overline{\pi}_{\varphi(\ell)}^i) \to (\overline{Q}_\infty^i, \overline{Q}_\infty^i,
   \overline{\pi}_\infty^i)$ with $\overline{\pi}_\infty^i \in \mathcal{M}^i(\overline{Q}_\infty^i)$
   always exists). However, under all standing probabilistic and stochastic-approximation
   hypotheses (`IsPartialInfoGameProcess`, bounded stage rewards $|r^i| \le 1$, and Robbins–Monro
   step sizes $c_t = 1/(t+2)$ with $\sum_{t=0}^\infty \alpha_t^i(s, a) = \infty$ almost surely for
   all state-action pairs), square-summable step differences do not force convergence of the full
   sequence: when the opposing player's optimal strategy set $\mathcal{M}^j(\overline{Q}_t^j)$ has
   multiple tied optimal actions, the opponent can switch between optimal actions across diverging
   step-size epochs ($\sum_t c_t = \infty$), causing $\overline{Q}_t^i$ to oscillate indefinitely
   inside $(1/8, 7/8)$ for $t \ge 1$. Formalized in
   `Papers.arxiv_2302_10830.refutes_lemma_partial_info_convergence1` (building on
   `Papers.arxiv_2302_10830.exists_oscillating_sgPartialInfoQSeq_under_standing_assumptions`) on
   $S = \mathrm{Unit}$, $A^1 = \mathrm{Unit}$, $A^2 = \mathrm{Bool}$, $\gamma_1 = \gamma_2 = 1/2$,
   $P \equiv 1$, $r^1((), (), \mathrm{false}) = 0$, $r^1((), (), \mathrm{true}) = 1/2$, $r^2 \equiv 0$,
   and $c_t = 1/(t+2)$, with all sound bounds and unconditional subsequence compactness proved in
   `Papers/arxiv_2302_10830/StochasticBounds.lean`.
   - *Downstream results not formalized (depend on Lemma 3.1, Part 1)*: full-sequence convergence
     $(\overline{Q}_t^1, \overline{Q}_t^2) \to (\overline{Q}_\infty^1, \overline{Q}_\infty^2)$
     (`main.tex:376`) and Theorem 3.1 (`main.tex:444`).
2. **Lemma 3.2 (`main.tex:403–442`, `arXiv:2302.10830v1`)**:
   Eq. (11) (`main.tex:404`) defines the auxiliary sequence
   $\widetilde{Q}_{t+1}^i(s, a) = \overline{r}_t^i(s, a) + \gamma_i \sum_{s' \in S}
   \max_{\pi \in \mathcal{P}(A^i)} \pi \widetilde{Q}_t^i(s')\, \overline{p}_t^i(s' \mid s, a)$
   using $\overline{\pi}_t^j$. (Note that `main.tex:411` writes $\overline{\pi}_t^j(s_t, a^j)$ in
   $\overline{p}_t^i(s' \mid s, a)$, whereas Eq. (6) at `main.tex:258` uses
   $\overline{\pi}_t^j(s, a^j)$; on the singleton state space $S = \mathrm{Unit}$ both expressions
   coincide.) Because Eq. (7) updates $\overline{Q}_{t+1}^1(s, a^1)$
   via a convex combination with step size $\alpha_t^1(s, a^1)$ while Eq. (11)
   replaces $\widetilde{Q}_{t+1}^1(s, a^1)$ in full at each step using the current opponent strategy
   $\overline{\pi}_t^2$, the exact recurrence for $\Delta_{t+1}(s, a^1) = \overline{Q}_{t+1}^1(s, a^1)
   - \widetilde{Q}_{t+1}^1(s, a^1)$ carries an additional drift term
   $(1 - \alpha_t^1(s, a^1))(\widetilde{Q}_t^1(s, a^1) - \widetilde{Q}_{t+1}^1(s, a^1))$. When
   Player 2 alternates between two tied optimal pure actions `decide (t % 2 = 1)` on $r^2 \equiv 0$,
   $\widetilde{Q}_{t+1}^1 - \widetilde{Q}_t^1$ remains bounded away from zero while
   $\|\overline{Q}_{t+1}^1 - \overline{Q}_t^1\| = O(c_t) \to 0$, preventing
   $\|\overline{Q}_t^1 - \widetilde{Q}_t^1\| \to 0$ for both `sgAuxFixedPointSeq` and
   the literal max-operator recursion `sgMaxAuxFixedPointSeq` (`main.tex:415`;
   `Papers.arxiv_2302_10830.refutes_lemma_partial_info_convergence2`, building on
   `Papers.arxiv_2302_10830.not_tendsto_norm_sub_sgAuxFixedPointSeq_of_alternating_opponent`).
   When $(\overline{\pi}_t^i, \overline{\pi}_t^j)$ converges to a stationary limit, the drift
   vanishes and $\widetilde{Q}_t^i$ converges (`Papers.arxiv_2302_10830.tendsto_sgAuxFixedPointSeq_of_policy_tendsto`).
   All sound noise/moment bounds and stationary-limit tracking are formalized in
   `Papers/arxiv_2302_10830/StochasticBounds.lean`.
   - *Downstream results not formalized (depend on Lemma 3.2)*: unconditional auxiliary Bellman
     tracking $\|\overline{Q}_t^i - \widetilde{Q}_t^i\| \to 0$ (`main.tex:418`) and Theorem 3.1
     (`main.tex:444`).
3. **Theorem 3.1 (`main.tex:444–473`, `arXiv:2302.10830v1`)**:
   On the oscillating `IsPartialInfoGameProcess` of Item 1, $\overline{Q}_t^1$ does not converge and
   no strictly increasing subsequence $\varphi$ converges to any `IsMarginalQFixedPoint`, because any
   limit of pure opponent policies $\pi_t^2 \in \{0, 1\}$ forces any fixed-point value
   $Q_\infty^1((), ()) \in \{0, 1\}$, contradicting $1/8 < \overline{Q}_t^1((), ()) < 7/8$ for
   $t \ge 1$ (`Papers.arxiv_2302_10830.refutes_thm_partial_info_convergence`). Because Lemma 3.1,
   Lemma 3.2, and Theorem 3.1 are refuted above, no conditional wrapper assuming their convergence
   is introduced. Additionally, Eq. (12) (`main.tex:461–469`) drops the finite
   cardinality factor $|A^2|$ when converting row sums against
   $\overline{\pi}_t^2 - \overline{\pi}_\infty^2$ to matrix supremum norms (and drops an
   $|A^1| \|\overline{\pi}_t^1 - \overline{\pi}_\infty^1\|$ term when evaluating
   `sgMarginalBellmanOp` at $\overline{\pi}_t^1$ rather than taking
   $\max_{\pi \in \mathcal{P}(A^1)}$; no $|S|$ factor is needed since
   $\sum_{s' \in S} p(s' \mid s, a^1, a^2) = 1$).
   `Papers.arxiv_2302_10830.abs_sub_sgMaxMarginalBellmanOp_le_proofCalc` proves the sharp
   $|S|$-free residual bound for the literal $\max_\pi$ operator of Eq. (12) with
   explicit $|B|$ factor (and no $\|\overline{\pi}_t^1 - \overline{\pi}_\infty^1\|$ term),
   `Papers.arxiv_2302_10830.abs_sub_sgMarginalBellmanOp_le_proofCalc` proves the sharp
   $|S|$-free residual bound for `sgMarginalBellmanOp` with explicit $|A|$ and $|B|$ factors,
   `Papers.arxiv_2302_10830.norm_sgMaxAuxFixedPointSeq_le` proves the uniform bound
   $\|\widetilde{Q}_t^{\max}\| \le \max(\|Q_0\|, M/(1-\gamma)) \le M/(1-\gamma) + \|Q_0\|$
   (`main.tex:441`), and
   `Papers.arxiv_2302_10830.exists_multiState_partial_info_qLearning_witness` establishes
   non-vacuity of `IsPartialInfoGameProcess` on $|S| = |A^1| = |A^2| = 2$ (all in
   `Papers/arxiv_2302_10830/StochasticBounds.lean`).
   - *Downstream results not formalized (depend on Theorem 3.1)*: Theorem 3.1's convergence claim to
     a solution of Eq. (6) (`main.tex:447`) and informal references to that convergence in
     Section 3.1 (`main.tex:320`) and Section 5 (`main.tex:689`).
4. **Remark 1 (`main.tex:304–306`, `arXiv:2302.10830v1`)**:
   Because maximizing a linear functional over $\mathcal{P}(A^i)$ is governed by extreme pure actions,
   every pure marginal $Q$-fixed point (`IsPureMarginalQFixedPoint`) already induces a mixed
   marginal $Q$-fixed point (`IsMarginalQFixedPoint`) for `(sgPurePolicy a₁, sgPurePolicy a₂)` and a
   full discounted value-function Nash equilibrium (`IsValueNashEquilibrium`) robust to arbitrary
   mixed unilateral deviations (`Papers.arxiv_2302_10830.IsPureMarginalQFixedPoint.isMarginalQFixedPoint_and_valueNash`),
   while finite games such as Matching Pennies need not admit pure Nash equilibria
   (`Papers.arxiv_2302_10830.exists_game_no_pure_nash`), and multi-state games with pure equilibria
   are non-vacuously inhabited (`Papers.arxiv_2302_10830.exists_multiState_pureNash_witness`).
5. **Marginal Bellman Index Typo (Eq. (6), `main.tex:251, 269`, `arXiv:2302.10830v1`)**:
   In Eq. (6) (`main.tex:251`), the term $\overline{\pi}_*^i(s)\overline{Q}_*^i(s')$
   appears as a typographical slip for $\overline{\pi}_*^i(s')\overline{Q}_*^i(s')$ (matching
   Eq. (7) at `main.tex:289`, Eq. (11) at `main.tex:404`, Eq. (12) at `main.tex:453`, and
   Proposition 3.1); similarly, in the proof of Proposition 3.1 (`main.tex:269`),
   $\overline{\pi}_*^2(s')\overline{\pi}_*^2(s')$ appears for
   $\overline{\pi}_*^1(s')\overline{\pi}_*^2(s')$. Both `sgMarginalBellmanOp` and
   `IsMarginalQFixedPoint.existsUnique_fullInfoNashQ` use the intended `s'` evaluation.
6. **Section 4 Gridworld Collision Semantics (`main.tex:567, 577–581`), Algorithm 2 (`main.tex:623–652`), and Section 3.2 EM Likelihood (`main.tex:337`)**:
   In Section 4 (`main.tex:567`), the prose specifies that colliding or off-grid agents bounce back
   with negative reward, whereas the display at `main.tex:577–581` lists `10` if $L^i = \mathrm{Target}^i$
   before `-0.5` if $L^1 = L^2$ or moving off-grid; `gridworldJointStep`, `gridworldPlayerReward`, and
   `gridworldGame` implement the bounce-back collision-before-destination rule
   (`gridworldJointStep_collision_bounce_back`, `gridworldPlayerReward_collision_at_dest`), with
   cumulative reward `20` on the collision-free $16$-step optimal trajectory `gridworldOptTraj`
   (`gridworldGame_optTraj_totalReward_eq_twenty`). Algorithm 2 (`main.tex:623–652`) starts at
   $t = 1$ ($\epsilon_1 = 1$, $\epsilon_{t+1} = \epsilon_t - 1/t$), avoiding division at $t = 0$
   (`sgDQNExplorationStep_one`, `sgDQNExplorationStep_lt`). In Section 3.2 (`main.tex:337`),
   `FilteringEM.lean` proves monotone nondecreasing convergence of observed log-likelihoods
   `sgEMObservedLogLikelihood` along `sgEMPolicyIter` (`monotone_sgEMObservedLogLikelihood_sgEMPolicyIter`,
   `sgEMObservedLogLikelihood_le_zero`, `exists_tendsto_sgEMObservedLogLikelihood_sgEMPolicyIter`).

## Mathematical Scope

All sound content across Sections 2–4 is formalized under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) in `namespace Papers.arxiv_2302_10830` (building on the
reusable discounted Markov game Nash existence module
`PaperLib.Probability.MarkovGame.DiscountedNash` in `namespace ProbabilityTheory`):

1. **Formulation of Two-Player Discounted Stochastic Games and Nash Equilibria (Section 2)**:
   - Finite-state two-player general-sum discounted stochastic games
     $\langle S, A^1, A^2, r^1, r^2, p \rangle$ (`TwoPlayerStochasticGame`), simplex probability
     distributions $\mathcal{P}(S)$ and $\mathcal{P}(A^i)$ (`IsProbDist`), deterministic
     point-mass strategies (`sgDiracDist`, `sgPurePolicy`), and infinite-horizon discounted value
     functions $v^i(s, \pi^1, \pi^2)$ (`sgPolicyValue`, `sgPlayerOneValue`, `sgPlayerTwoValue`),
     verified via both the Neumann-series resolvent $(1 - \gamma_i P_{\pi^1,\pi^2})^{-1} r^i_{\pi^1,\pi^2}$
     and the trajectory expectation series on `TauCeti.Probability.markovChainLaw`
     (`sgPolicyValue_eq_tsum`, `sgPolicyValue_bellman_eq`, `eq_sgPolicyValue_of_bellman_eq`,
     `sgPolicyValue_le_of_bellman_ge`, `sgPolicyValue_eq_tsum_integral`).
   - Value-function Nash equilibrium (`IsValueNashEquilibrium`), full-information pure and mixed
     Nash $Q$-functions and state $Q$-matrices (`IsFullInfoPureNashQ`, `IsPureBimatrixNash`,
     `sgStateQMatrix`, `sgDistVecMul`, `IsStateMixedNashEquilibrium`, `IsFullInfoMixedNashQ`,
     `isFullInfoPureNashQ_iff_isFullInfoMixedNashQ`), bridge to `GameTheory.IsMixedNashEquilibrium`
     with Nash's existence theorem (`isStateMixedNashEquilibrium_iff_isMixedNashEquilibrium`,
     `exists_isStateMixedNashEquilibrium`, `exists_statewise_isStateMixedNashEquilibrium`), the
     $3 \times 4$ bimatrix expansion of Example 2.1 (`example21_threeByFour_expansion`), Fink's
     1964 stationary mixed Nash equilibrium existence theorem via Kakutani's fixed-point theorem
     (`exists_isValueNashEquilibrium`, `exists_isFullInfoMixedNashQ`, instantiating
     `ProbabilityTheory.exists_stationary_mixed_nash_discounted_markov_game`), and the
     full-information Nash $Q$-learning update (`fullInfoQLearningUpdate`).
2. **Partial-Information Marginal $Q$-Equations, Proposition 3.1, and Spurious State Dependence
   (Sections 3 and 3.1)**:
   - Marginal rewards (`sgMarginalReward`), marginal transition probabilities
     (`sgMarginalTransition`), marginal Bellman operator (`sgMarginalBellmanOp`), optimal
     mixed-strategy correspondence $\mathcal{M}^i(\overline{Q})$ (`sgOptimalMixedStrategies`,
     `sgTableOptimalMixedStrategies`), partial-information fixed-point system
     (`IsMarginalQFixedPoint`) and unconditional existence (`exists_isMarginalQFixedPoint`),
     stochastic $Q$-learning recursion (`sgStepSize`, `sgPartialInfoQUpdate`, `sgPartialInfoQSeq`),
     and auxiliary Bellman sequence (`sgAuxFixedPointSeq`, `sgMaxAuxFixedPointSeq`).
   - **Proposition 3.1** (`IsMarginalQFixedPoint.existsUnique_fullInfoNashQ`,
     `IsFullInfoMixedNashQ.isMarginalQFixedPoint`,
     `isValueNashEquilibrium_iff_isFullInfoMixedNashQ`) and **Remark 1**
     (`IsFullInfoPureNashQ.isPureMarginalQFixedPoint_and_valueNash`,
     `isPureValueNashEquilibrium_iff_isValueNashEquilibrium`,
     `isPureValueNashEquilibrium_iff_exists_isFullInfoPureNashQ`,
     `IsPureMarginalQFixedPoint.isMarginalQFixedPoint_and_valueNash`, `exists_game_no_pure_nash`,
     `exists_multiState_pureNash_witness`).
   - **Section 3.1**: state-independent bimatrix Nash induction
     (`isMarginalQFixedPoint_of_stateIndependent_bimatrixNash`), Grim Trigger Prisoner's Dilemma
     witness (`exists_nonBimatrixNash_stateDependent_isMarginalQFixedPoint`), and state-independent
     coordination witness (`exists_stateDependent_isMarginalQFixedPoint_of_stateIndependent`).
3. **Bayesian Filtering, Expectation-Maximization (EM), and Fictitious Play (Section 3.2)**:
   - Measure-theoretic history conditioning and Bayes posterior (`sgCondProb_action_eq_bayes`,
     `sgCondIntegral_completeLogLik_eq`, `sgActionPosterior`, `isProbDist_sgActionPosterior`),
     iterative EM opponent-policy estimator (`sgEMPolicyUpdate`, `sgEMPolicyIter`,
     `isProbDist_sgEMPolicyUpdate`, `sgEMPolicyIter_visited_invariants`), **Proposition 3.2**
     (`sgEMPolicyUpdate_iff_lagrangian_stationary`, `sgEMExpectedLogLikelihood_le_of_isProbDist`,
     `sgEMObservedLogLikelihood_le_update`), unconditional monotone convergence of observed
     log-likelihoods (`monotone_sgEMObservedLogLikelihood_sgEMPolicyIter`,
     `sgEMObservedLogLikelihood_le_zero`,
     `exists_tendsto_sgEMObservedLogLikelihood_sgEMPolicyIter`), inference-based $Q$-learning
     (`sgInferredFullInfoQUpdate`, `sgInferredFullInfoQUpdate_of_indep_opp`), and fictitious play
     (`sgFictitiousPlayPolicy`, `sgEMPolicyUpdate_eq_sgFictitiousPlayPolicy_of_identifiable`).
4. **Section 3.3 Quantitative Bounds, Compactness, Non-Vacuity, and Refutations**:
   - All sound quantitative estimates, closed-graph upper hemicontinuity, unconditional single- and
     two-player simultaneous subsequence compactness, literal $\max$-operator auxiliary bounds,
     sharp $|S|$-free Eq. (12) residual estimates, and max-noise bounds in
     `StochasticBounds.lean` (`exists_joint_subseq_tendsto_sgPartialInfoQSeq`,
     `exists_simultaneous_subseq_tendsto_sgTableOptimalMixedStrategies`,
     `IsPartialInfoGameProcess.ae_bounded_summable_sq_and_joint_subseq`,
     `sgMaxMarginalBellmanOp`, `sgMaxAuxFixedPointSeq`, `norm_sgMaxAuxFixedPointSeq_le`,
     `sgAuxNoise_target_eq_max`, `abs_sgAuxNoiseCondExp_le`, `abs_sgMaxAuxNoiseCondExp_le`,
     `abs_sub_sgMaxMarginalBellmanOp_le_proofCalc`, `abs_sub_sgMarginalBellmanOp_le_proofCalc`),
     together with the multi-state `IsPartialInfoGameProcess` non-vacuity witness
     (`exists_multiState_partial_info_qLearning_witness`) and the three formal refutations in
     `Counterexamples.lean`.
5. **Algorithmic Schedules and $9 \times 9$ Gridworld Model (Section 4)**:
   - Block-harmonic learning rate (`sgGridworldBlockStepSize`), $\varepsilon$-greedy exploration
     (`sgEpsGreedyPolicy`), DQN exploration and decay updates (`sgDQNExplorationStep`,
     `sgDQNExplorationStep_one`, `sgDQNExplorationStep_lt`, `sgDQNLearningRateStep`), and the
     $9 \times 9$ two-player Gridworld dynamics, reward structure, and `TwoPlayerStochasticGame`
     instantiation with collision and off-grid bounce-back (`GridworldCell`, `GridworldAction`,
     `gridworldStep`, `gridworldJointStep`, `gridworldPlayerReward`, `gridworldGame`,
     `isMarkovGameKernel_gridworldGame`, `gridworldOptTraj_totalReward_eq_twenty`,
     `gridworldGame_optTraj_totalReward_eq_twenty`).
     The empirical neural-network simulation plots and Keras/RLcard experiments (random bimatrix,
     Gridworld, Leduc Hold'em) in Section 4 are numerical illustrations.

## Section-to-Module Mapping

All paper declarations below reside in `namespace Papers.arxiv_2302_10830` (while
`PaperLib/Probability/MarkovGame/DiscountedNash.lean` resides in `namespace ProbabilityTheory`).

| Paper Section / Result (`arXiv:2302.10830v1`) | Lean Module | Primary Declarations |
| :--- | :--- | :--- |
| Section 2 (Defs. 2.1–2.2, Eq. (1)) | `Papers/arxiv_2302_10830/Defs.lean`, `TrajectoryLaw.lean` | `TwoPlayerStochasticGame`, `sgDiracDist`, `sgPurePolicy`, `sgPolicyValue`, `sgPolicyValue_eq_tsum`, `sgPolicyValue_bellman_eq`, `sgGamePathLaw`, `sgPolicyValue_eq_tsum_integral` |
| Section 2.1 (Defs. 2.3–2.6, Ex. 2.1, Not. 2.1, Fink 1964) | `Defs.lean`, `PartialInfoNash.lean`, `PaperLib/Probability/MarkovGame/DiscountedNash.lean` | `IsValueNashEquilibrium`, `sgStateQMatrix`, `IsPureBimatrixNash`, `IsFullInfoPureNashQ`, `isFullInfoPureNashQ_iff_isFullInfoMixedNashQ`, `example21_threeByFour_expansion`, `sgDistVecMul`, `IsStateMixedNashEquilibrium`, `exists_isStateMixedNashEquilibrium`, `IsFullInfoMixedNashQ`, `exists_isValueNashEquilibrium`, `exists_isFullInfoMixedNashQ` |
| Section 2.2 (Nash $Q$-Learning, Eq. (5)) | `Papers/arxiv_2302_10830/Defs.lean` | `fullInfoStepSize`, `fullInfoQLearningUpdate`, `exists_statewise_isStateMixedNashEquilibrium` |
| Section 3 (Eq. (6), Prop. 3.1, Def. 3.1, Remark 1) | `Defs.lean`, `PartialInfoNash.lean`, `TrajectoryLaw.lean` | `sgMarginalValue`, `sgMarginalReward`, `sgMarginalTransition`, `sgMarginalBellmanOp`, `sgOptimalMixedStrategies`, `IsMarginalQFixedPoint`, `exists_isMarginalQFixedPoint`, `sgPartialInfoQSeq`, `IsPartialInfoGameProcess`, `IsMarginalQFixedPoint.existsUnique_fullInfoNashQ`, `IsFullInfoMixedNashQ.isMarginalQFixedPoint`, `IsFullInfoPureNashQ.isPureMarginalQFixedPoint_and_valueNash`, `isPureValueNashEquilibrium_iff_isValueNashEquilibrium`, `IsPureMarginalQFixedPoint.isMarginalQFixedPoint_and_valueNash`, `exists_game_no_pure_nash`, `exists_multiState_pureNash_witness` |
| Section 3.1 (Spurious State Dependence) | `Papers/arxiv_2302_10830/PartialInfoNash.lean` | `isMarginalQFixedPoint_of_stateIndependent_bimatrixNash`, `exists_nonBimatrixNash_stateDependent_isMarginalQFixedPoint`, `exists_stateDependent_isMarginalQFixedPoint_of_stateIndependent` |
| Section 3.2 (Filtering, EM Eq. (9), Prop. 3.2, Eq. (10), Fictitious Play) | `Papers/arxiv_2302_10830/TrajectoryLaw.lean`, `FilteringEM.lean` | `sgCondProb_action_eq_bayes`, `sgCondIntegral_completeLogLik_eq`, `sgActionPosterior`, `sgEMPolicyUpdate`, `sgEMPolicyIter`, `sgEMPolicyUpdate_iff_lagrangian_stationary`, `sgEMExpectedLogLikelihood_le_of_isProbDist`, `sgEMObservedLogLikelihood_le_update`, `monotone_sgEMObservedLogLikelihood_sgEMPolicyIter`, `exists_tendsto_sgEMObservedLogLikelihood_sgEMPolicyIter`, `sgInferredFullInfoQUpdate`, `sgInferredFullInfoQUpdate_of_indep_opp`, `sgFictitiousPlayPolicy`, `sgEMPolicyUpdate_eq_sgFictitiousPlayPolicy_of_identifiable` |
| Section 3.3 Sound Bounds & Non-Vacuity (Lemma 3.1, Eq. (11), Lemma 3.2, Eq. (12)) | `Papers/arxiv_2302_10830/StochasticBounds.lean` | `norm_sgPartialInfoQSeq_le`, `summable_sq_norm_sgPartialInfoQSeq_succ_sub`, `tendsto_norm_sgPartialInfoQSeq_succ_sub_zero`, `mem_sgTableOptimalMixedStrategies_of_tendsto`, `exists_joint_subseq_tendsto_sgPartialInfoQSeq`, `exists_simultaneous_subseq_tendsto_sgTableOptimalMixedStrategies`, `IsPartialInfoGameProcess.ae_bounded_summable_sq_and_joint_subseq`, `sgMaxMarginalBellmanOp`, `sgMaxAuxFixedPointSeq`, `norm_sgAuxFixedPointSeq_le`, `norm_sgMaxAuxFixedPointSeq_le`, `sgAuxNoise_target_eq_max`, `abs_sgAuxNoiseCondExp_le`, `abs_sgMaxAuxNoiseCondExp_le`, `sq_sgAuxNoise_add_le`, `tendsto_sgAuxFixedPointSeq_of_policy_tendsto`, `abs_sub_sgMaxMarginalBellmanOp_le_proofCalc`, `abs_sub_sgMarginalBellmanOp_le_proofCalc`, `exists_multiState_partial_info_qLearning_witness` |
| Section 3.3 Refuted Convergence Claims (Lemma 3.1, Lemma 3.2, Theorem 3.1) | `Papers/arxiv_2302_10830/Counterexamples.lean` | `exists_oscillating_sgPartialInfoQSeq_under_standing_assumptions`, `not_tendsto_norm_sub_sgAuxFixedPointSeq_of_alternating_opponent`, `sgMaxAuxFixedPointSeq_eq_sgAuxFixedPointSeq_unit`, `refutes_lemma_partial_info_convergence1`, `refutes_lemma_partial_info_convergence2`, `refutes_thm_partial_info_convergence` |
| Section 4 (Algorithms 1–2, $9 \times 9$ Gridworld) | `Papers/arxiv_2302_10830/SimulatedExamples.lean` | `sgGridworldBlockStepSize`, `sgEpsGreedyPolicy`, `GridworldCell`, `GridworldAction`, `gridworldStep`, `gridworldJointStep`, `gridworldPlayerReward`, `gridworldGame`, `isMarkovGameKernel_gridworldGame`, `gridworldJointStep_collision_bounce_back`, `gridworldPlayerReward_collision_at_dest`, `gridworldOptTraj_totalReward_eq_twenty`, `gridworldGame_optTraj_totalReward_eq_twenty`, `sgDQNExplorationStep`, `sgDQNExplorationStep_one`, `sgDQNLearningRateStep` |
