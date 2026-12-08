# Dedicated Maintenance and Repair Shop Control for Spare Parts Networks

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical model, steady-state queueing equations, stochastic monotonicity lemmas, optimization algorithms, and multi-class decomposition procedures in Kouki, Drent, Drent, and Babai (`arXiv:2308.12640v1`).

## Source & Attribution

- **Title**: *Dedicated maintenance and repair shop control for spare parts networks*
- **Author(s)**: Chaaben Kouki, Melvin Drent, Collin Drent, Mohamed Zied Babai
- **Copyright**: Copyright © 2023 Chaaben Kouki, Melvin Drent, Collin Drent, Mohamed Zied Babai (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.12640 (`arXiv:2308.12640v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized scope**: All mathematical definitions, equations, lemmas, algorithms, and proofs in Sections 3 and 4 of `Paper.tex` (`arXiv:2308.12640v1`) are formalized in Lean 4 inside `namespace Papers.arxiv_2308_12640` and exported via `Papers/arxiv_2308_12640/` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Sections 1–2 and 6 provide prose introduction, literature review, and conclusions; Section 5 and Appendices A–C report numerical experiments and tables (Gamma-versus-Weibull comparisons in Appendix A, Arena Rockwell discrete-event simulation comparisons in Appendix B, and priority-versus-age-threshold tables in Appendix C) rather than mathematical theorems.
- **Discrepancies documented**: Seven mathematical discrepancies in compiled formulas and algorithms of `arXiv:2308.12640v1` (Lemma 1 atom omission, Equation (6) denominator index, the unnumbered $n = 0, 1, 2$ display following Equation (6) sign and denominator slips, Algorithm 1 missing $S^*$ update and nested increment, Algorithm 2 stopping lower bound, Algorithm 3 signed stopping condition and notation slips, and Lemma 3 summation limit and diagonal index condition) are documented with compiling genuine-carrier counterexamples and sharp repairs in [Formalization Notes](#formalization-notes).

## Module Map

### Paper Modules (`Papers/arxiv_2308_12640/`)

- [`Papers/arxiv_2308_12640/`](Papers/arxiv_2308_12640/): Top-level umbrella re-exporting all eight paper modules.
- [`Papers/arxiv_2308_12640/AgeInstallation.lean`](Papers/arxiv_2308_12640/AgeInstallation.lean): Section 3.1–3.2 opening — random and deterministic age-replacement installation laws $Z = \min(X, Y)$ and $\min(X, \tau)$, Lemma 1 CDF/PDF/LST (plus point-mass atom repair and counterexample), and mean installation time $1/\mu = \int_0^\tau (1 - F(x))\,dx$ (Equation (2)).
- [`Papers/arxiv_2308_12640/SingleCapitalGood.lean`](Papers/arxiv_2308_12640/SingleCapitalGood.lean): Section 3.2.1, Section 3.2.2, and Lemma 2 — cyclic repair arrival rates $\lambda_n = \mu_r \min(S - n, K)$, ample-capacity (Equations (3), (4), (5)) and capacitated (Equation (6), the unnumbered $n = 0, 1, 2$ display following Equation (6), and Equation (7)) steady-state distributions, telescoped $P(0)$ and throughput conservation identities, counterexamples to Equation (6) and the unnumbered $n = 0, 1, 2$ display, and Lemma 2 stochastic monotonicity of $P(0 \mid S, \tau, K)$ in $S$ and $K$.
- [`Papers/arxiv_2308_12640/CostOptimization.lean`](Papers/arxiv_2308_12640/CostOptimization.lean): Section 3.1 (Equation (1)) and Section 3.3 (Algorithms 1 and 2) — MIPP expected cost rate, strict monotonicity and coercivity in $S$, global optimality of repaired Algorithm 1 over $S \in \mathbb{N}$, literal Algorithm 1 infinite-loop and $S^*$ witness (`algo0_literal_fixed_point_and_sBest_bug`), counterexamples to Algorithm 2 stopping early when $S^*(K)$ varies with $K$, and globally optimal repaired branch-and-bound search over $(S, K) \in \mathbb{N} \times \mathbb{N}_{\ge 1}$.
- [`Papers/arxiv_2308_12640/MultipleFCFS.lean`](Papers/arxiv_2308_12640/MultipleFCFS.lean): Section 4.1 (Equations (8)–(13) and Algorithm 3) — two-node closed Jackson subnetwork product-form stationary distribution (Equation (8)), CTMC generator and balance equations, state-dependent arrival rates (Equation (9)), isolated capital-good conditional throughput (Equation (10)), multi-class FCFS $K$-server BCMP repair shop distribution (Equation (11)), marginal (Equation (12)), conditional throughput (Equation (13)), Marie–Baynat–Dallery iteration (Algorithm 3), and literal signed-stopping counterexample (`algo3_signed_stopping_terminates_at_step_one`).
- [`Papers/arxiv_2308_12640/PriorityGenerator.lean`](Papers/arxiv_2308_12640/PriorityGenerator.lean): Section 4.2 generator and operators (Lemma 3) — two-class preemptive-resume $M_n/M/1$ CTMC generator on `Fin (S₁ + 1) × Fin (S₂ + 1)`, Class-1 marginal distribution, and Bitran–Caldentey tridiagonal-rank-1 matrices $A_k, B_k$, right nullvector $C_0$, invertibility of $B_k$, and inverse positivity.
- [`Papers/arxiv_2308_12640/MultiplePriority.lean`](Papers/arxiv_2308_12640/MultiplePriority.lean): Section 4.2 two-class stationary analysis (Lemma 3) — recursive vectors $C_k$, exact two-class joint stationary distribution and uniqueness (`π ᵥ* Q = 0`), Class-1 and Class-2 marginal identities, and counterexamples to the Lemma 3 summation-limit and diagonal-index typos.
- [`Papers/arxiv_2308_12640/InfinitePriorityQBD.lean`](Papers/arxiv_2308_12640/InfinitePriorityQBD.lean): Section 4.2 infinite-buffer two-class QBD analysis ($S_1 = \infty$, `Paper.tex:695`) — QBD generator on `ℕ × Fin (S₂ + 1)`, upper-triangular Neuts rate matrix $R$ solving $A_0 + R A_1 + R^2 A_2 = 0$, fundamental matrix $U = (I - R)^{-1}$, spectral-sum identities, normalized boundary vector $\alpha_0$, CTMC global balance, unit total mass, exact $M/M/1$ Class-1 marginal, and Class-2 marginal.
- [`Papers/arxiv_2308_12640/MultiClassPriority.lean`](Papers/arxiv_2308_12640/MultiClassPriority.lean): Section 4.2 extension to $J > 2$ priority classes (`Paper.tex:691–696`) — higher-priority aggregate Poisson arrival rate `aggregateHigherPriorityRate`, three-way recursive approximation `multiClassPriorityApproxProb`, stability-based positivity and normalization across all classes, and concrete three-class witness.

### Shared Queueing Library Modules (`PaperLib/Probability/Queueing/`)

- [`PaperLib/Probability/Queueing/StateDependentMG1.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/Queueing/StateDependentMG1.lean): State-dependent $M_n/G/1/S$ conditional residual service-time measures, densities, Laplace–Stieltjes transforms (Kerner 2008; Economou–Manou 2015; Oz–Adan–Haviv 2017), and higher-derivative equal-rate identities.
- [`PaperLib/Probability/Queueing/MG1Stationary.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/Queueing/MG1Stationary.lean): Finite-capacity $M_n/G/1/S$ stationary distribution (Abouee-Mehrizi–Baron 2016), mean residual service recursion, telescoped empty-queue probability, throughput balance, and exponential birth–death reduction.
- [`PaperLib/Probability/Queueing/MG1Monotone.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/Queueing/MG1Monotone.lean): Stochastic ordering and antitonicity of $P(0)$ in state-dependent arrival rates and system capacity $S$ for $M_n/G/1/S$ queues.

## Source-to-Lean Correspondence

| Compiled Source Item (`Paper.tex`) | Lean Declaration(s) |
| :--- | :--- |
| Section 3.1, Equation (1) (`L286`, `L413`) | `correctiveFailureRate`, `singleGoodLowerBound`, `singleGoodTotalCost` |
| Section 3.1, Equation (2) (`L291`) | `meanInstallationTime`, `installationRate`, `meanInstallationTime_eq_integral_one_sub_cdf`, `meanInstallationTime_pos` |
| Section 3.2, Lemma 1 (`L297–315`) | `installationLaw`, `ageTruncatedLaw`, `cdf_installationLaw_eq`, `hasDerivAt_cdf_installationLaw`, `installationLaw_eq_withDensity`, `serviceLaplace_ageTruncatedLaw_eq_ibp`, `serviceLaplace_ageTruncatedLaw_eq_of_withDensity`, `not_serviceLaplace_ageTruncatedLaw_eq_integral_only_expMeasure` |
| Section 3.2.1, Equation (3) (`L325–332`) | `singleGoodResidualLaplace`, `singleGoodResidualLaplace_zero`, `singleGoodResidualLaplace_eq_of_ne` |
| Section 3.2.1, Equation (4) (`L335–342`) | `singleGoodMeanResidual`, `singleGoodMeanResidual_one`, `singleGoodMeanResidual_succ` |
| Section 3.2.1, Equation (5) (`L346–356`) | `singleGoodStationaryProb`, `singleGoodStationaryProb_zero_eq_aboueeMehrizi`, `singleGoodStationaryProb_of_pos_lt`, `singleGoodStationaryProb_top`, `sum_singleGoodStationaryProb` |
| Section 3.2.2, Equation (6) (`L361–368`) | `singleGoodResidualMeasure_eq_withDensity`, `paper_eq5_expMeasure_correct`, `paper_eq5_typo_truncatedExp_ne`, `paper_eq5_typo_uniform_not_pdf` |
| Section 3.2.2, unnumbered $n = 0, 1, 2$ display following Equation (6) & derivative chain (`L370–396`) | `singleGoodResidualDensity_capacitated_one`, `singleGoodResidualDensity_capacitated_two`, `singleGoodResidualLaplace_capacitated_one`, `singleGoodResidualLaplace_capacitated_two`, `iteratedDeriv_singleGoodResidualLaplace_capacitated_self`, `paper_eq6_sign_and_denom_counterexample` |
| Section 3.2.2, Equation (7) (`L398–406`) | `singleGoodResidualLaplace_capacitated_self`, `singleGoodResidualLaplace_eq_of_ne` |
| Section 3.3, Lemma 2 (`L415–444`) | `singleGoodStationaryProb_zero_eq_telescoped`, `sum_mul_singleGoodStationaryProb_eq_throughput`, `singleGoodStationaryProb_zero_antitone_S`, `singleGoodStationaryProb_zero_antitone_K`, `singleGood_stationary_witness` |
| Section 3.3, Algorithm 1 (`L474–491`) | `singleGoodLowerBound_strictMono_S`, `singleGoodTotalCost_coercive_S`, `algo0Search`, `algo0Search_eq_argmin_totalCost`, `algo0LiteralStep`, `algo0_literal_fixed_point_and_sBest_bug` |
| Section 3.3, Algorithm 2 (`L494–510`) | `singleGoodLowerBound_algo1_not_lower_bound`, `algo1_literal_suboptimal_counterexample`, `algo1RepairedSearch`, `algo1RepairedSearch_eq_argmin_totalCost` |
| Section 4.1, Equations (8) & (9) (`L553–586`) | `subnetworkWeight`, `subnetworkProb`, `subnetworkGenerator`, `subnetworkProb_vecMul_generator`, `marieNodeArrivalRate_eq_shopService`, `marieShopArrivalRate_eq_nodeService` |
| Section 4.1, Equation (10) (`L590–596`) | `isolatedNodeThroughput`, `isolatedNodeThroughput_pos`, `sum_isolatedNodeThroughput_mul_prob` |
| Section 4.1, Equations (11)–(13) (`L601–618`) | `FcfsShopState`, `fcfsShopWeight`, `fcfsShopProb`, `fcfsShopGenerator`, `fcfsShopProb_vecMul_generator`, `fcfsShopMarginal`, `marieShopThroughput`, `marieShopThroughput_mul_marginal_eq` |
| Section 4.1, Algorithm 3 (`L622–645`) | `marieInitRates`, `marieIterationStep`, `marieIter`, `marieIter_pos`, `marieConverged`, `marieIter_expMeasure_pos`, `algo3_signed_stopping_terminates_at_step_one` |
| Section 4.2, Lemma 3 (`L656–689`) | `preemptiveTwoClassGenerator`, `isMarkovGenerator_preemptiveTwoClassGenerator`, `priorityClass1Prob`, `bitranMatrixA`, `bitranMatrixB`, `bitranNullVecC0`, `isUnit_bitranMatrixB`, `bitranVecC`, `priorityJointProb`, `priorityClass2Prob`, `priorityJointProb_vecMul_generator`, `eq_priorityJointProb_of_vecMul_eq_zero`, `sum_priorityJointProb_snd_eq_class1`, `sum_priorityJointProb_fst_eq_class2`, `priorityClass1_lower_limit_one_counterexample`, `bitranDiag_i_pos_typo_counterexample` |
| Section 4.2, $S_1 = \infty$ QBD (`L695`) | `infPriorityQBDGen`, `infPriorityRateMat`, `isRateMatrix_infPriorityRateMat`, `infPriorityFundMat`, `infPriorityRateMat_mulVec_one`, `infPriorityFundMat_mulVec_one`, `infPriorityBoundVec`, `infPriorityJointProb`, `infPriorityClass2Prob`, `hasSum_infPriorityJointProb_mul_gen`, `hasSum_infPriorityJointProb_fst_eq_class2`, `sum_infPriorityJointProb_snd_eq_class1`, `sum_infPriorityClass2Prob`, `hasSum_infPriorityJointProb` |
| Section 4.2, $J > 2$ extension (`L691–696`) | `aggregateHigherPriorityRate`, `aggregateHigherPriorityRate_eq_sum_range_succ`, `multiClassPriorityApproxProb`, `multiClassPriorityApproxProb_zero`, `multiClassPriorityApproxProb_one`, `multiClassPriorityApproxProb_ge_two`, `multiClassPriorityApproxProb_nonneg_and_sum`, `multiClassPriorityApproxProb_threeClass_witness` |

## Formalization Notes

This section records mathematical discrepancies between compiled formulas or algorithms in Chaaben Kouki, Melvin Drent, Collin Drent, and Mohamed Zied Babai, *"Dedicated maintenance and repair shop control for spare parts networks"* (`arXiv:2308.12640v1`, `Paper.tex`) and the exact mathematical identities verified in Lean 4. Every discrepancy below is accompanied by a compiling Lean counterexample on genuine domain carriers satisfying the standing hypotheses of the preprint, together with the repaired theorem proved in `Papers/arxiv_2308_12640/`.

---

### 1. Lemma 1 (`Paper.tex:305`) — Omission of the Point-Mass Atom at $\tau$ in $G^*(s)$

- **Compiled statement (`arXiv:2308.12640v1`, `Paper.tex:303–307`)**: For a component lifetime $X$ with density $f$ and CDF $F$, and a degenerate preventive maintenance threshold at $\tau > 0$, Lemma 1 writes the Laplace transform of $Z = \min(X, \tau)$ as
  $$G^*(s) = \int_0^\tau f(x)e^{-sx}\,dx.$$
- **Mathematical discrepancy**: Because $Z = \min(X, \tau)$ equals $\tau$ on the event $\{X \ge \tau\}$, the law of $Z$ has a discrete atom of mass $1 - F(\tau) = \mathbb{P}(X > \tau)$ at $z = \tau$ whenever $F(\tau) < 1$ (including all standard positive-support lifetime densities such as Exponential, Weibull, and Gamma). Its Laplace–Stieltjes transform is therefore
  $$G^*(s) = \mathbb{E}[e^{-s\min(X,\tau)}] = \int_0^\tau f(x)e^{-sx}\,dx + e^{-s\tau}(1 - F(\tau)).$$
  (Note that differentiating the corrected formula at $s = 0$ yields $-\left.\frac{\mathrm{d}}{\mathrm{d}s}G^*(s)\right|_{s=0} = \int_0^\tau x f(x)\,dx + \tau(1 - F(\tau)) = \int_0^\tau (1 - F(x))\,dx$, matching the paper's own mean installation time formula, Equation (2) at `Paper.tex:291`.)
- **Lean counterexample and repair (`Papers/arxiv_2308_12640/AgeInstallation.lean`)**:
  - `not_serviceLaplace_ageTruncatedLaw_eq_integral_only_expMeasure`: For $X \sim \mathrm{Exp}(1)$, $\tau = 1$, and $s = 0$, `serviceLaplace (ageTruncatedLaw (expMeasure 1) 1) 0 = 1`, whereas `∫ x in (0 : ℝ)..1, (if 0 < x then Real.exp (-x) else 0) * Real.exp (-(0 * x)) = 1 - Real.exp (-1)`.
  - `serviceLaplace_ageTruncatedLaw_eq_integral_only_iff`: Proves that the truncated integral formula holds if and only if $e^{-s\tau}(1 - F(\tau)) = 0$ (i.e. $F(\tau) = 1$).
  - `serviceLaplace_ageTruncatedLaw_eq_ibp` and `serviceLaplace_ageTruncatedLaw_eq_of_withDensity`: Prove the exact Laplace–Stieltjes transform for general nonnegative lifetime laws and absolutely continuous lifetime laws.

---

### 2. Equation (6) (`Paper.tex:365`) — Denominator Index $1 - F_n^*(\lambda)$ Instead of $1 - F_{n-1}^*(\lambda)$

- **Compiled statement (`arXiv:2308.12640v1`, `Paper.tex:361–368`)**: Citing Theorem 6 of Oz, Adan, and Haviv (2017), Equation (6) writes for $n \ge 1$:
  $$f_n(x) = \lambda e^{\lambda x} \int_x^\infty e^{-\lambda x_0} g(x_0)\,dx_0 + \frac{G^*(\lambda)\left(\lambda e^{\lambda x}\int_x^\infty e^{-\lambda x_0} f_{n-1}(x_0)\,dx_0\right)}{1 - F_n^*(\lambda)}.$$
- **Mathematical discrepancy**: In the conditional residual service-time recursion of Oz, Adan, and Haviv (2017) (and in the paper's own specialization for $n = 0, 1, 2$ in the unnumbered display immediately following Equation (6) at `Paper.tex:375, 377`), the normalizing denominator in the second term is $1 - F_{n-1}^*(\lambda)$, not $1 - F_n^*(\lambda)$. Using $1 - F_n^*(\lambda)$ makes the recursion circular and violates unit total mass $\int_0^\infty f_n(x)\,dx = 1$.
- **Lean counterexamples and repair (`Papers/arxiv_2308_12640/SingleCapitalGood.lean`)**:
  - `paper_eq5_typo_truncatedExp_ne`: For $X \sim \mathrm{Exp}(1)$, $\tau = 1$, $\mu_r = 1$, $S = 3$, $K = 1$ ($\lambda_1 = 1$), proves $F_0^*(1) = \frac{1 + e^{-2}}{2} \ne \frac{1 + e^{-2}}{2(1 - e^{-2})} = F_1^*(1)$.
  - `paper_eq5_typo_uniform_not_pdf`: For $X \sim \mathrm{Uniform}(0, 1)$, $\tau = 1$, $\mu_r = 1$, $S = 3$, $K = 1$ ($\lambda_1 = 1$), proves that substituting $1 - F_1^*(1)$ in place of $1 - F_0^*(1)$ in the $n = 1$ formula produces a function $f_1^{\mathrm{typo}}$ with $\int_0^\infty f_1^{\mathrm{typo}}(x)\,dx \ne 1$.
  - `singleGoodResidualMeasure_eq_withDensity` and `paper_eq5_expMeasure_correct`: Prove the repaired Lebesgue density recursion using $1 - F_{n-1}^*(\lambda)$.

---

### 3. Unnumbered $n = 0, 1, 2$ Display Following Equation (6) (`Paper.tex:376, 378`) — Sign and Denominator Slips in $F_1^*(s)$ and $F_2^*(s)$

- **Compiled statement (`arXiv:2308.12640v1`, `Paper.tex:370–380`)**: Evaluating the capacitated recursion at $\lambda = K\mu_r$, the unnumbered display immediately following Equation (6) writes
  $$F_1^*(s) = \frac{\lambda \int_0^\infty \left(\int_x^\infty e^{-sx_0} g(x_0)\,dx_0\right) dx}{1 - F_0^*(\lambda)} = \frac{\lambda \int_0^\infty x e^{-sx} g(x)\,dx}{1 - F_0^*(\lambda)} = \frac{\lambda}{1 - F_0^*(\lambda)} \frac{\mathrm{d}F_0^*(s)}{\mathrm{d}s},$$
  $$F_2^*(s) = -\lambda \frac{\mathrm{d}G^*(s)}{\mathrm{d}s} - \frac{\lambda^2 G^*(\lambda)}{(1 - F_1^*(\lambda))F_0^*(\lambda)} \frac{\mathrm{d}^2 F_0^*(s)}{2\,\mathrm{d}s^2}.$$
- **Mathematical discrepancy**:
  1. The closed-form derivative expressions in this display hold at the equal-rate point $s = \lambda = K\mu_r$ (for general $s \ne \lambda$, the Laplace transform is governed by Equations (3) and (7)).
  2. Even at $s = \lambda$, $\frac{\mathrm{d}F_0^*}{\mathrm{d}s}(\lambda) = -\int_0^\infty x e^{-\lambda x} g(x)\,dx$, so `Paper.tex:376` omits the minus sign in $\frac{\lambda}{1 - F_0^*(\lambda)}\frac{\mathrm{d}F_0^*}{\mathrm{d}s}(\lambda)$ (which would otherwise make $F_1^*(\lambda) < 0$).
  3. At $s = \lambda$, differentiating Equation (7) (`Paper.tex:384, 393`) gives
     $$F_2^*(\lambda) = -\lambda \frac{\mathrm{d}G^*}{\mathrm{d}s}(\lambda) + \frac{\lambda^2 G^*(\lambda)}{(1 - F_1^*(\lambda))(1 - F_0^*(\lambda))} \frac{\mathrm{d}^2 F_0^*}{2\,\mathrm{d}s^2}(\lambda),$$
     with a $+$ sign before the second term and $(1 - F_1^*(\lambda))(1 - F_0^*(\lambda))$ in the denominator, whereas `Paper.tex:378` prints $-$ and $(1 - F_1^*(\lambda))F_0^*(\lambda)$.
- **Lean counterexample and repair (`Papers/arxiv_2308_12640/SingleCapitalGood.lean`)**:
  - `paper_eq6_sign_and_denom_counterexample`: On $X \sim \mathrm{Uniform}(0, 1)$, $\tau = 1$, $\mu_r = 1$, $S = 3$, $K = 1$ ($\lambda = 1$), proves that the literal `Paper.tex:376` expression evaluates to $-(e - 2) < 0 \ne e - 2 = F_1^*(1)$, and the literal `Paper.tex:378` expression is strictly less than $F_2^*(1)$.
  - `singleGoodResidualLaplace_capacitated_one` and `singleGoodResidualLaplace_capacitated_two`: Prove the exact repaired $n = 1$ and $n = 2$ formulas at $s = K\mu_r$.

---

### 4. Algorithm 1 (`Paper.tex:479–489`) — Missing Update of $S^*$ and Nested Increment `S := S + 1`

- **Compiled statement (`arXiv:2308.12640v1`, `Paper.tex:479–489`)**: Algorithm 1 initializes $S := 0$, $S^* := 0$, and $TC_{\min} := \infty$ in Step 1. In Step 2, inside `if TC < TC_min`, it assigns $TC_{\min} := TC$ and $S := S + 1$ without updating $S^* := S$, and jumps to Step 3, which checks whether $LB(S, K) < TC_{\min}$ to return to Step 2. Thus after the first iteration at $S = 0$ (since $TC(0, K, \tau) < \infty$), the state becomes $S = 1$, $S^* = 0$, $TC_{\min} = TC(0, K, \tau)$.
- **Mathematical discrepancy**:
  1. Because $S^*$ is initialized to $0$ and never updated when $TC(S, K, \tau) < TC_{\min}$, literal Algorithm 1 always returns $S^* = 0$ even when $TC(1, K, \tau) < TC(0, K, \tau)$.
  2. Because $S := S + 1$ is placed inside the conditional `if TC < TC_min`, reaching any stock level $S$ where $TC(S, K, \tau) \ge TC_{\min}$ while $LB(S, K) < TC_{\min}$ leaves $S$ unchanged and returns to Step 2 with the identical state `(S, S^*, TC_{\min})`, creating an infinite fixed-point loop.
- **Lean counterexample and repair (`Papers/arxiv_2308_12640/CostOptimization.lean`)**:
  - `algo0_literal_fixed_point_and_sBest_bug`: On $X \sim \mathrm{Exp}(1)$, $\tau = 1$, $\mu_r = 1$, $K = 1$ with strictly positive cost rates, proves both literal bugs: (1) for $C_u = 1, C_d = 1000, C_a = 550, C_w = 1$, `algo0LiteralStep TC1 LB1 (1, 0, TC1 0) = Sum.inl (1, 0, TC1 0)` (an exact fixed point looping infinitely at $S = 1$ after Step 2 evaluates $S = 0$); and (2) for $C_u = 1, C_d = 1000, C_a = 100, C_w = 1$, $TC(1, 1) < TC(0, 1)$ while $S^*$ remains $0$.
  - `algo0Search` and `algo0Search_eq_argmin_totalCost`: Updates $S^* := S$ whenever $TC(S) < TC_{\min}$, advances $S := S + 1$ unconditionally, and proves exact termination and global optimality over $S \in \mathbb{N}$.

---

### 5. Algorithm 2 (`Paper.tex:470, 494–510`) — Non-Monotonicity of the Step 3 Stopping Lower Bound $LB(S^*(K), K)$

- **Compiled statement (`arXiv:2308.12640v1`, `Paper.tex:494–510`)**: To find a globally optimal pair $(S^*, K^*)$ for fixed $\tau$, Algorithm 2 calls Algorithm 1 at $K = 1, 2, \dots$ to obtain $S^*(K)$ and $TC(S^*(K), K, \tau)$, and terminates in Step 3 whenever
  $$LB(S^*(K), K) := C_u(1 - P(0 \mid S^*(K), \tau, K))\mu \mathbb{P}(X < \tau) + C_a S^*(K) + C_w K \ge TC_{\min}.$$
- **Mathematical discrepancy**: By Lemma 2(ii), $P(0 \mid S, \tau, K)$ is non-increasing in $K$ for **fixed** $S$, so $LB(S, K)$ is increasing in $K$ when $S$ is held constant. In Step 2 of Algorithm 2, however, $S^*(K)$ is re-optimized for each $K$ and can decrease when $K$ increases. Consequently, $LB(S^*(K), K)$ is neither monotone in $K$ nor a valid lower bound on $\min_{S \in \mathbb{N}} TC(S, K', \tau)$ for $K' > K$, causing Algorithm 2 to terminate prematurely at a strictly suboptimal solution.
- **Lean counterexamples and repair (`Papers/arxiv_2308_12640/CostOptimization.lean`)**:
  - `singleGoodLowerBound_algo1_not_lower_bound`: On the exact `singleGoodStationaryProb` model with $X \sim \mathrm{Exp}(1)$, $\tau = 1$, $\mu_r = 4$, $C_u = 1$, $C_d = 1000$, $C_a = 44$, $C_w = 1$, Algorithm 1 (`algo0Search`) yields $S^*(1) = 3$ and $S^*(2) = 2$, yet $LB(S^*(1), 1) \ge 133 > 131 \ge TC(S^*(2), 2)$.
  - `algo1_literal_suboptimal_counterexample`: On an empty-queue probability table $P_0(S, K) \in [0, 1]$ satisfying all monotonicity hypotheses of Lemma 2 (antitone in both $S$ and $K$), with strictly positive cost rates $C_u = 1$, $C_d = 100$, $C_a = 1$, $C_w = 2$, and $\mu\mathbb{P}(X < \tau) = 1$, literal Algorithm 2 (`algo1LiteralSearch`) finds $S^*(1) = 1$ ($TC = 179/20 = 8.95$) and $S^*(2) = 5$ ($TC = 10$), sees $LB(5, 2) = 10 \not< 179/20$, and terminates at $K = 2$ returning $(1, 1)$ with cost $179/20 > 8 = TC(1, 3)$.
  - `algo1RepairedSearch` and `algo1RepairedSearch_eq_argmin_totalCost`: Replaces the Step 3 test with the uniform capacity lower bound $C_w(K + 1) < TC_{\min}$ and proves termination and exact global optimality over all $(S, K) \in \mathbb{N} \times \mathbb{N}_{\ge 1}$.

---

### 6. Algorithm 3 (`Paper.tex:633, 639–641`) — Signed Stopping Condition Without $|\cdot|$, Index Range, and Superscript Slips

- **Compiled statement (`arXiv:2308.12640v1`, `Paper.tex:633–641`)**: In the Marie–Baynat–Dallery iteration (Algorithm 3), Step 2 writes $\mu_{0,i}^r(n_i)$ (using superscript $r$ instead of $v$), Step 3 updates rates over $n_i = 0, \dots, S_i - 1$, and Step 4 tests convergence via the signed inequality $\mu_{0,i}^v(n_i) - \mu_{0,i}^{v-1}(n_i) > \epsilon$ (`Paper.tex:641`) to continue to Step 2. (Also Equations (8) and (9) alternate between $\mu_{i,0}$ and $\mu_{0,i}$.)
- **Mathematical discrepancy**: Because the convergence test at `Paper.tex:641` omits the absolute value $|\mu_{0,i}^v(n_i) - \mu_{0,i}^{v-1}(n_i)| > \epsilon$, whenever the updated shop conditional throughput decreases on iteration $v = 1$ ($\mu_{0,i}^1(n_i) < \mu_{0,i}^0(n_i)$), the signed difference is strictly negative and satisfies $\mu_{0,i}^1(n_i) - \mu_{0,i}^0(n_i) \le \epsilon$ for every $\epsilon \ge 0$, causing the literal algorithm to terminate after a single iteration. Moreover, conditional repair-shop departure rates are defined on $n_i = 1, \dots, S_i$ (not $0, \dots, S_i - 1$).
- **Lean counterexample and repair (`Papers/arxiv_2308_12640/MultipleFCFS.lean`)**:
  - `algo3_signed_stopping_terminates_at_step_one`: On $J = 2$, $S = (1, 1)$, $K = 1$, $X_i \sim \mathrm{Exp}(1)$, $\tau = (1, 1)$, $\mu_r = 1$, proves `(marieIter 2 S 1 μX τ 1 1).1 0 1 < (marieIter 2 S 1 μX τ 1 0).1 0 1`, so for every $\varepsilon \ge 0$ the literal signed inequality $\mu_{0,0}^1(1) - \mu_{0,0}^0(1) > \varepsilon$ fails at $v = 1$.
  - `marieConverged`: Formalizes the repaired absolute-difference convergence predicate $|\mu_{0,i}^{v+1}(k) - \mu_{0,i}^v(k)| \le \varepsilon$ over all $i < J$ and $1 \le k \le S_i$, and `marieIter_pos` / `marieIter_expMeasure_pos` verify positivity across all iterations.

---

### 7. Lemma 3 (`Paper.tex:659, 663, 683`) & $J > 2$ Extension (`Paper.tex:693`) — Lower Summation Limit, Diagonal Index Condition, and Colliding Indices

- **Compiled statement (`arXiv:2308.12640v1`, `Paper.tex:656–689`)**: Summarizing Bitran and Caldentey (2002) for a two-class preemptive-resume $M_n/M/1$ queue, Lemma 3 writes
  $$P_1(0) = \left[\sum_{n=1}^{S_1} \left((1/\mu_r)^k \prod_{k=0}^{n-1} \lambda_1(k)\right)\right]^{-1}$$
  (`Paper.tex:659`), writes $P_2(n)$ using $C_k$ (`Paper.tex:663`), defines the diagonal entries of $A_j$ (`Paper.tex:682–686`) by
  $$a_{i,j} = \begin{cases} \lambda_1(0) + \lambda_2(0) & i = j = 0, \\ \lambda_1(0) + \lambda_2(j) + \mu_r & i, j > 0, \\ \lambda_2(j) + \mu_r & i = S_1, j \ge 0, \\ \lambda_1(i) + \lambda_2(j) + \mu_r & \text{otherwise,} \end{cases}$$
  and in the $J > 2$ extension (`Paper.tex:693`) writes $\sum_{i=1}^{j-1}\sum_{i=0}^{S_i} \lambda_i(n) P_i(n)$.
- **Mathematical discrepancy**:
  1. In `Paper.tex:659`, the normalizing sum for $P_1(0)$ begins at $1$ instead of $0$, omitting the empty-queue weight $1$ (in addition to reusing dummy index $n$ and exponent $k$). Without the $0$-th term, $\sum_{n=0}^{S_1} P_1(n) = 1 + P_1(0) > 1$.
  2. In `Paper.tex:683`, the second branch specifies $i, j > 0$ instead of **$i = 0, j > 0$**. In the two-class preemptive-resume Markov chain, $\lambda_1(0) + \lambda_2(j) + \mu_r$ is the total departure rate from state $(0, j)$ ($j > 0$), where no Class-1 part is present and a Class-2 part is in service; for $0 < i < S_1$ and $j > 0$, the total departure rate from $(i, j)$ is $\lambda_1(i) + \lambda_2(j) + \mu_r$ (and $\lambda_2(j) + \mu_r$ when $i = S_1$).
  3. At `Paper.tex:663`, $P_2(n)$ is indexed by $n$ while the numerator uses $C_k$; at `Paper.tex:693`, the inner sum reuses the outer class index $i$ in $\sum_{i=0}^{S_i}$ instead of summing over $n = 0, \dots, S_i$.
- **Lean counterexamples and repair (`Papers/arxiv_2308_12640/MultiplePriority.lean`, `Papers/arxiv_2308_12640/MultiClassPriority.lean`)**:
  - `priorityClass1_lower_limit_one_counterexample`: At $S_1 = 1$, $\lambda_1 \equiv 1$, $\mu_r = 1$, starting the normalizing sum at $1$ gives $P_1(0) = 1$ and $P_1(1) = 1$, so $P_1(0) + P_1(1) = 2 \ne 1$.
  - `bitranDiag_i_pos_typo_counterexample`: At $S_1 = 2$, $S_2 = 1$, $\lambda_1 = (2, 1, 0)$, $\lambda_2 = (1, 0)$, $\mu_r = 1$, defining $a_{i,j}$ with $i, j > 0$ instead of $i = 0, j > 0$ violates the Bitran–Caldentey matrix recursion $B_1 C_1 = \lambda_2(0) C_0$.
  - `priorityJointProb_vecMul_generator`, `eq_priorityJointProb_of_vecMul_eq_zero`, `sum_priorityJointProb_snd_eq_class1`, `sum_priorityJointProb_fst_eq_class2`, and `aggregateHigherPriorityRate`: Prove that with the repaired $P_1(0)$ normalization, $i = 0, j > 0$ diagonal branch, and disambiguated summation indices, `priorityJointProb` is the unique stationary probability distribution of `preemptiveTwoClassGenerator` and recovers both class marginals.

---

### 8. Non-Substantive Typesetting and Delimiter Notes

In addition to the seven mathematical discrepancies above, the compiled LaTeX source contains minor typesetting slips that do not alter the intended mathematical content and are formalized cleanly in Lean:
- Equation (1) (`Paper.tex:282–283, 286, 413, 480, 486–487, 505–506`): prose at `L282–283` refers to $C_h > 0$ and "three cost rates" while the displayed objective sums $C_u, C_d, C_a, C_w$ (without $C_h$), and `C_u(1 - P(0|S, τ, K)` omits its closing parenthesis.
- Equation (3) (`Paper.tex:329`), Equation (5) (`Paper.tex:352`), and Equation (7) (`Paper.tex:393, 402–403`): extra/missing parentheses and missing `*` superscripts on Laplace transforms ($G^*(s)$, $F_{n-1}^*(s)$), and `≤ n ≤ S - 1` omitting the lower limit $1$ in Equation (5).
