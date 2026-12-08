# Towards More Suitable Personalization in Federated Learning via Decentralized Partial Model Training (`arXiv:2305.15157v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the decentralized partially personalized federated learning framework (`DFedAlt` and `DFedSalt`) from the source archive, proved entirely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) using canonical shared Hilbert-space, gossip-matrix, smoothness, and block-filtration probability carriers from `Mathlib`, `TauCeti`, and `PaperLib`.

## Formalization Notes

The entries below document mathematical discrepancies noted while formalizing the compiled LaTeX source of *Towards More Suitable Personalization in Federated Learning via Decentralized Partial Model Training* (`arXiv:2305.15157v1`). Each affected statement is accompanied by a `0`-`sorry` counterexample theorem under standard Lean axioms and an amended theorem in `namespace Papers.arxiv_2305_15157`.

### 1. Algorithm 1 Gossip Summation Index Typo (`content/05_algorithm.tex:53`)

- **Source text**: Line 13 of Algorithm 1 (`\label{DFedSAlt}`, `content/05_algorithm.tex:53`, `arXiv:2305.15157v1`) prints $u^{t+1}_i = \sum_{l \in \mathcal{N}(i)} w_{i,l} z^t_i$, repeating client index $i$ inside the sum instead of $z^t_l$.
- **Conflict**: Contradicts line 12 ("Receive neighbors' shared models $z^t_j$"), prose at `content/05_algorithm.tex:17` ("averaging its neighbors' shared parameters (including itself)"), Figure 2 (`images/algo.pdf`), and the mixing expansion in `content/09_appendix.tex:292`.
- **Formalization repair**: `Papers.arxiv_2305_15157.dfedRound` (`Algorithm.lean`) and `Papers.arxiv_2305_15157.dfedU_succ` use neighbor-indexed gossip mixing `∑ j : Fin m, W i j • z j ω`.

### 2. Literal Lemma 3 — DFedAlt Local `u`-Drift (`\label{le:u_i_t_k_alt}`, `content/09_appendix.tex:184`)

- **Note**: The literal statement of Lemma 3 (`content/09_appendix.tex:184`, `arXiv:2305.15157v1`) omits any stepsize upper bound on $\eta_u$ (and relies on stochastic-gradient unbiasedness, which is omitted from the compiled statement of Assumption 2 at `content/06_theory.tex:30-44` while relied upon in `content/09_appendix.tex:402,475,552,632`). In the proof (`09_appendix.tex:202,214`), `2 K_u^2 η_u^2` and `∇_u F_i` vs `∇_u F` are also miswritten. Without a cap on $K_u L_u \eta_u$, local SGD diverges exponentially in $K_u$ and violates the $O(\eta_u^2 K_u^2)$ bound.
- **Disproof theorem**: `Papers.arxiv_2305_15157.not_literal_lemma3_u_drift_alt` (`DriftCounterexamples.lean`) exhibits an explicit 2-client smooth deterministic quadratic model at $K_u = 3$, $\eta_u = 100$, $k = 2$ violating the stated inequality.
- **Formalization**: `Papers.arxiv_2305_15157.avg_dfedULocal_sub_dfedU_sq_le_alt` (`LocalUDriftAlt.lean`) proves the exact bound for all $k \le K_u$ under `4 * K_u * L_u * η_u ≤ 1` and unbiasedness (`IsBoundedStocGradVar`).

### 3. Literal Lemma 4 — DFedSalt Local `u`-Drift (`\label{le:u_i_t_k}`, `content/09_appendix.tex:234`)

- **Note**: Even under `6 * K_u * L_u * η_u ≤ 1`, consensus initialization, and per-sample $L_u$-smoothness (`IsPerSampleUSmooth`, needed at `09_appendix.tex:258` but omitted from Assumption 1), the SAM perturbation bias accumulates coherently across $K_u$ local steps as $\Theta(\eta_u^2 K_u^2 L_u^2 \rho^2)$ rather than $6 \eta_u^2 K_u L_u^2 \rho^2$. Additionally, `09_appendix.tex:258` drops the cross inner-product term when bounding $\text{I}$.
- **Disproof theorem**: `Papers.arxiv_2305_15157.not_literal_lemma4_u_drift_salt` (`DriftCounterexamples.lean`) constructs a 2-client smooth deterministic model with $K_u = 100$, $\eta_u = 1/600$, $\rho = 100$, $L_u = 1$ (so $6 K_u L_u \eta_u = 1$) violating `le:u_i_t_k` at $k = 99$.
- **Formalization**: `Papers.arxiv_2305_15157.avg_dfedULocal_sub_dfedU_sq_le_salt` (`LocalUDrift.lean`) proves the bound with `18 * η_u^2 * K_u^2 * L_u^2 * ρ^2` under `IsPerSampleUSmooth` and `6 * K_u * L_u * η_u ≤ 1`.

### 4. Literal Lemma 5 — DFedAlt Consensus Shift (`\label{le:gossip_alt}`, `content/09_appendix.tex:286`)

- **Note**: The literal inequality in `content/09_appendix.tex:286` (`arXiv:2305.15157v1`) fails both at $t = 0$ (when clients start from distinct $u_i^0 \neq u_j^0$, since the paper does not state consensus initialization) and at $t = 1$ even with consensus initialization $u_i^0 = u_j^0$ (because $u_i^1 - \bar{u}^1$ is governed by round-$0$ gradients at $u^0$, not round-$1$ gradients at $u^1$, and the derivation in `09_appendix.tex:293-305` replaces $u_i^j, V^{j+1}$ by $u_i^t, V^{t+1}$ and drops both the $1/m$ factor and the $\lambda$-discount weights inside $\sum_{j<t}$).
- **Counterexample theorems**: `Papers.arxiv_2305_15157.not_literal_lemma5_consensus_shift_alt` (at $t = 0$, under `6 K_u L_u η_u ≤ 1`) and `Papers.arxiv_2305_15157.not_literal_lemma5_consensus_shift_alt_of_consensus_init` (at $t = 1$, under consensus initialization) in `DriftCounterexamples.lean`.
- **Formalization**: `Papers.arxiv_2305_15157.avg_dfedU_sub_dfedUBar_sq_le_alt` (`ConsensusShift.lean`) proves the exact $\lambda$-discounted history bound over rounds $j < t$ under consensus initialization and `4 K_u L_u η_u ≤ 1`, and `Papers.arxiv_2305_15157.sum_consensus_shift_and_grad_sq_le` establishes the summed finite-horizon bound eliminating both consensus disagreement and local-point gradient norms under `12 K_u L_u η_u ≤ 1 - λ`.

### 5. Literal Lemma 6 — DFedSalt Consensus Shift (`\label{le:gossip}`, `content/09_appendix.tex:323`)

- **Note**: Combines all discrepancies of Lemmas 4 and 5: missing `K_u` factor in `L_u^2 ρ^2`, missing consensus initialization, missing `6 K_u L_u η_u ≤ 1` cap, unstated `IsPerSampleUSmooth`, and round-$t$ vs discounted history ($j < t$) gradient indexing.
- **Counterexample theorems**: `Papers.arxiv_2305_15157.not_literal_lemma6_consensus_shift_salt` (at $t = 0$) and `Papers.arxiv_2305_15157.not_literal_lemma6_consensus_shift_salt_of_consensus_init` (at $t = 1$, with consensus initialization and `IsPerSampleUSmooth`) in `DriftCounterexamples.lean`.
- **Formalization**: `Papers.arxiv_2305_15157.avg_dfedU_sub_dfedUBar_sq_le_salt` and `Papers.arxiv_2305_15157.sum_consensus_shift_and_grad_sq_le` (`ConsensusShift.lean`).

### 6. Literal Theorem 1 — DFedAlt Convergence Rate (`\label{th:conver_alt1}`, `content/06_theory.tex:78`)

- **Note**: Even assuming consensus initialization, `IsPerSampleUSmooth`, $1 \le (1 - \lambda)\sqrt{T}$, and explicit stepsize caps $\eta_u = 1/(12 L_u K_u \sqrt{T})$, $\eta_v = 1/(40 L_v K_v \sqrt{T})$, the literal bound in `content/06_theory.tex:78` (`arXiv:2305.15157v1`) is false for every hidden constant $C > 0$. In the appendix (`09_appendix.tex:431,444`), the quadratic smoothness variance term $\mathcal{T}_{2,u} \le 2 \eta_u^2 K_u L_u (\sigma_u^2 + \dots)$ contributes a non-vanishing $\Theta(\sigma_u^2 / (L_u K_u \sqrt{T}))$ floor (arising from stochastic gradient variance even when $L_{vu} = \sigma_v = \delta = 0$ and $F(\bar{u}^0, V^0) = F^*$), which is dropped between `09_appendix.tex:444` and `09_appendix.tex:516-518`. In addition:
  - `06_theory.tex:78` writes $F(\bar{u}^1, V^1)$ and $\sum_{i=1}^T \Delta^t$ instead of 0-based $F(\bar{u}^0, V^0)$ and $\sum_{t=0}^{T-1}$, omits consensus initialization, leaves stepsize caps in $\mathcal{O}(\cdot)$ form, and carries a dimensionally inhomogeneous $L_v + 1$ factor in $\sigma_1^2$ from unweighted Young's inequality in `09_appendix.tex:472,493`.
  - `09_appendix.tex:443-444` also drops factors of $\eta_u L_u^2$ in combining $\mathcal{T}_{1,u} + \mathcal{T}_{4,u}$.
- **Disproof theorem**: `Papers.arxiv_2305_15157.not_literal_theorem1_conver_alt` (`ConvergenceCounterexamples.lean`) proves that for every $C > 0$, a 2-client Rademacher quadratic instance on `Measure.infinitePi` with $T = K^2$, $\sigma_u = 1$, $L_u = L_v = 1$, $L_{vu} = 0$ satisfies all amended hypotheses while its Cesàro gradient average is $\ge 1/(576 K)$ and the literal RHS is $O(C / K^2)$.
- **Formalization**: `Papers.arxiv_2305_15157.conver_alt_repaired` (`Convergence.lean`) establishes the valid $\mathcal{O}(1/\sqrt{T})$ convergence bound explicitly retaining the $\sigma_u^2 / (L_u K_u \sqrt{T})$ term (and without the spurious $L_v + 1$ artifact).

### 7. Literal Theorem 2 — DFedSalt Convergence Rate (`\label{th:conver_salt1}`, `content/06_theory.tex:109`)

- **Note**: Fails for every hidden constant $C > 0$ for the same omitted $\Theta(\sigma_u^2 / (L_u K_u \sqrt{T}))$ variance floor from $\mathcal{T}_{2,u}$ (`09_appendix.tex:584,663` vs `09_appendix.tex:673-676`), and additionally exhibits:
  - Omitted `IsPerSampleUSmooth`, consensus initialization, explicit stepsize constants, and 0-based initial objective $F(\bar{u}^0, V^0)$;
  - The spurious $L_v + 1$ artifact (`06_theory.tex:109`, `09_appendix.tex:650`);
  - Inconsistent $K_u$ powers in $\sigma^2$ (`09_appendix.tex:675,680,684,691` vs Lemma 6) and a missing $K_u^2$ drift contribution from SAM.
- **Disproof theorem**: `Papers.arxiv_2305_15157.not_literal_theorem2_conver_salt` (`ConvergenceCounterexamples.lean`) provides a counterexample to the literal inequality for every $C > 0$ with $\rho = 1/\sqrt{T}$.
- **Adjusted formulation & non-vacuity**: `Papers.arxiv_2305_15157.conver_salt_repaired` (`Convergence.lean`) proves the repaired $\mathcal{O}(1/\sqrt{T})$ convergence rate under `IsPerSampleUSmooth` and $0 \le \rho \le R/\sqrt{T}$, and `Papers.arxiv_2305_15157.dfed_hypotheses_nonvacuous` (`ConvergenceCounterexamples.lean`) witnesses joint satisfiability of all standing and amended hypotheses on a coupled non-degenerate smooth model ($L_{uv} = L_{vu} = 1/4 > 0$, $\sigma_u = \sigma_v = \delta = 1 > 0$, $0 < \lambda = 1/2 < 1$, $K_u = K_v = 2$).

## Source & Attribution

- **Title**: *Towards More Suitable Personalization in Federated Learning via Decentralized Partial Model Training*
- **Author(s)**: Yifan Shi, Yingqi Liu, Yan Sun, Zihao Lin, Li Shen, Xueqian Wang, Dacheng Tao
- **Copyright**: Copyright © 2023 Yifan Shi, Yingqi Liu, Yan Sun, Zihao Lin, Li Shen, Xueqian Wang, Dacheng Tao (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.15157 (`arXiv:2305.15157v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Repaired Formalization Notes

Every compiled mathematical definition, construction, assumption, lemma, and theorem in `arXiv:2305.15157v1` (pinned to the latest non-withdrawn version, `2023-05-24`, English) is formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with **0** `sorry`, **0** `PaperLib` external megatheorem axioms, and **0** conjecture axioms:

- **Sound Definitions and Lemmas**: Definition 1 (`def:gossip_matrix`), Assumptions 1–3 (`assmp:smoothness`, `assmp:stoc-grad-var`, `assmp:grad-diversity.`), Algorithm 1 (`DFedSAlt`, using the intended neighbor-indexed gossip sum `∑_j W_{i,j} z^t_j` confirmed by `images/algo.pdf` at `content/05_algorithm.tex:3`), Lemma 1 (`mi`), and Lemma 2 (`le:v`) hold and are formalized cleanly.
- **Disproved Literal Statements & Amended Theorems**: As detailed in [Formalization Notes](#formalization-notes), the literal statements of Lemmas 3–6 (`content/09_appendix.tex:184,234,286,323`) and Theorems 1–2 (`content/06_theory.tex:78,109`) do not hold as stated. We prove standard-Lean-axioms counterexamples for every literal claim (`DriftCounterexamples.lean` and `ConvergenceCounterexamples.lean`), prove joint non-vacuity of all standing and amended hypotheses on a coupled non-degenerate model (`dfed_hypotheses_nonvacuous`), and formalize full sharp amended theorems (`avg_dfedULocal_sub_dfedU_sq_le_alt`, `avg_dfedULocal_sub_dfedU_sq_le_salt`, `avg_dfedU_sub_dfedUBar_sq_le_alt`, `avg_dfedU_sub_dfedUBar_sq_le_salt`, `sum_consensus_shift_and_grad_sq_le`, `conver_alt_repaired`, and `conver_salt_repaired`).
- **Non-Theorem Sections & Figures**: Figure 2 (`images/algo.pdf`, `content/05_algorithm.tex:3`) was inspected to verify the alternating `v`-phase → `u`-phase (`Option I`/`II`) → neighbor gossip structure of Algorithm 1. Sections 5 (`content/07_exper.tex`), 6 (`content/08_conclusion.tex`), and Appendix B (`content/09_appendix.tex:27–156`) consist of empirical evaluations, plots, and qualitative remarks without mathematical theorem claims.

## Module Map

All declarations live in `namespace Papers.arxiv_2305_15157`, re-exported by [`Papers/arxiv_2305_15157/`](Papers/arxiv_2305_15157/):

| Module | Paper Target | Key Declarations |
| --- | --- | --- |
| [`GossipMatrix.lean`](Papers/arxiv_2305_15157/GossipMatrix.lean) | Def 1 (`def:gossip_matrix`), Lemma 1 (`mi`) | `IsPaperGossipMatrix`, `spectralMixingParam`, `spectralGap`, `IsPaperGossipMatrix.norm_toEuclideanCLM_pow_sub_completeConsensus_le`, `twoClientAvgGossip`, `isPaperGossipMatrix_twoNodeGossip`, `spectralMixingParam_twoNodeGossip` |
| [`Assumptions.lean`](Papers/arxiv_2305_15157/Assumptions.lean) | Eq. (2) (`eqn:pfl-partial`), Assumptions 1–3 (`assmp:smoothness`, `assmp:stoc-grad-var`, `assmp:grad-diversity.`) | `avgObj`, `avgGradU`, `crossSensitivity`, `IsPartialSmooth`, `IsBoundedStocGradVar`, `IsPartialGradDiversity`, `IsPerSampleUSmooth` |
| [`Algorithm.lean`](Papers/arxiv_2305_15157/Algorithm.lean) | Algorithm 1 (`DFedSAlt`), filtration index sets | `samPerturb`, `vLocalIter`, `uLocalStep`, `uLocalIter`, `dfedRound`, `dfedU`, `dfedV`, `dfedVLocal`, `dfedULocal`, `dfedUBar`, `beforeRound`, `beforeVStep`, `afterVPhase`, `beforeUStep` |
| [`Measurability.lean`](Papers/arxiv_2305_15157/Measurability.lean) | Causal measurability & Fubini orthogonality | `stronglyMeasurable_samPerturb`, `IsPartialSmooth.integrable_avgObj`, `indepFun_of_blockSigma`, `integral_norm_sub_step_sq_eq_of_indepFun`, `integral_inner_eq_inner_mean_of_indepFun` |
| [`IterateMemLp.lean`](Papers/arxiv_2305_15157/IterateMemLp.lean) | Recursive `StronglyMeasurable` & `MemLp _ 2 P` | `dfedRound_stronglyMeasurable`, `dfedVLocal_memLp`, `dfedULocal_memLp`, `dfedU_memLp`, `dfedV_memLp`, `dfedUBar_memLp` |
| [`NoiseVariance.lean`](Papers/arxiv_2305_15157/NoiseVariance.lean) | Stochastic gradient `L²` & space-time orthogonality | `dfedVLocal_stocGradV_memLp`, `dfedULocal_stocGradU_memLp`, `dfedULocal_samGradU_memLp`, `dfedULocal_sum_noise_var_le` |
| [`LocalVDrift.lean`](Papers/arxiv_2305_15157/LocalVDrift.lean) | Lemma 2 (`le:v`) & drift helpers | `norm_add_sq_le_young`, `linear_recurrence_le`, `dfedVLocal_sub_dfedV_memLp_sq_le`, `avg_dfedVLocal_sub_dfedV_sq_le` |
| [`LocalUDriftAlt.lean`](Papers/arxiv_2305_15157/LocalUDriftAlt.lean) | Amended Lemma 3 (`le:u_i_t_k_alt`) | `dfedULocal_clean_step_sq_le`, `avg_dfedULocal_sub_dfedU_sq_le_alt` |
| [`LocalUDrift.lean`](Papers/arxiv_2305_15157/LocalUDrift.lean) | Amended Lemma 4 (`le:u_i_t_k`) | `avg_dfedULocal_sub_dfedU_sq_le_salt`, `avg_dfedULocal_sub_dfedU_sq_le` |
| [`DriftCounterexamples.lean`](Papers/arxiv_2305_15157/DriftCounterexamples.lean) | Disproofs of literal Lemmas 3–6 | `not_literal_lemma3_u_drift_alt`, `not_literal_lemma4_u_drift_salt`, `not_literal_lemma5_consensus_shift_alt`, `not_literal_lemma5_consensus_shift_alt_of_consensus_init`, `not_literal_lemma6_consensus_shift_salt`, `not_literal_lemma6_consensus_shift_salt_of_consensus_init` |
| [`VPhaseDescent.lean`](Papers/arxiv_2305_15157/VPhaseDescent.lean) | Appendix `v`-phase descent (`09_appendix.tex:450–496`) | `integrable_real_inner`, `v_phase_descent_le` |
| [`UPhaseStep.lean`](Papers/arxiv_2305_15157/UPhaseStep.lean) | Appendix `u`-phase inner-product bound | `uEffGrad`, `u_phase_step_inner_le` |
| [`UPhaseDescent.lean`](Papers/arxiv_2305_15157/UPhaseDescent.lean) | Appendix `u`-phase descent (`09_appendix.tex:387–447,537–603`) | `u_phase_descent_le` |
| [`ConsensusShift.lean`](Papers/arxiv_2305_15157/ConsensusShift.lean) | Amended Lemmas 5–6 (`le:gossip_alt`, `le:gossip`) & horizon sum | `avg_dfedU_sub_dfedUBar_sq_le_alt`, `avg_dfedU_sub_dfedUBar_sq_le_salt`, `avg_dfedU_sub_dfedUBar_sq_le`, `sum_consensus_shift_and_grad_sq_le` |
| [`Convergence.lean`](Papers/arxiv_2305_15157/Convergence.lean) | Amended Theorems 1–2 (`th:conver_alt1`, `th:conver_salt1`) | `dfed_round_descent_le`, `dfed_convergence_finite`, `dfed_convergence_rate`, `conver_alt_repaired`, `conver_salt_repaired` |
| [`ConvergenceCounterexamples.lean`](Papers/arxiv_2305_15157/ConvergenceCounterexamples.lean) | Non-vacuity & disproofs of literal Theorems 1–2 | `dfed_hypotheses_nonvacuous`, `not_literal_theorem1_conver_alt`, `not_literal_theorem2_conver_salt` |
