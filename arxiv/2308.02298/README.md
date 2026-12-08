# Efficient Spectrum Sharing Between Coexisting OFDM Radar and Downlink Multiuser Communication Systems

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2308.02298v2` under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Efficient Spectrum Sharing Between Coexisting OFDM Radar and Downlink Multiuser Communication Systems*
- **Author(s)**: Jia Zhu, Yifeng Xiong, Junsheng Mu, Ronghui Zhang, Xiaojun Jing
- **Copyright**: Copyright © 2023 Jia Zhu, Yifeng Xiong, Junsheng Mu, Ronghui Zhang, Xiaojun Jing (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.02298 (`arXiv:2308.02298v2`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and the companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This directory formalizes the mathematical definitions, optimization problem formulations,
continuous penalty reformulation, matrix fractional programming representation, quadratic transform
relaxation, and radar-SINR-constrained communication power saturation of `arXiv:2308.02298v2` under
standard Lean axioms:

1. **System Model and Mixed-Integer Formulation (Section II, Equations (1)–(6))**:
   Complex baseband downlink multiuser OFDM communication signals (`cuReceivedSignal` over
   $\mathbb{C}$), per-subcarrier and per-user data rates (`subcarrierRate`, `userRate`), complex
   baseband radar receiver signal (`radarReceivedSignal` over $\mathbb{C}$), radar receiver SINR
   constraint (`radarSINR`), the original mixed-integer sum-rate maximization problem
   (`IsOrigFeasible`, `origSumRate`), and joint non-vacuity (`exists_nondegenerate_origFeasible`).
2. **Equivalent Continuous Penalty Reformulation (Section III-A, Equations (7)–(17) and Proposition 1)**:
   Continuous auxiliary variables $w_{n,k} = f_{n,k} P_n^c$ with multiplexing penalty $\eta$,
   subcarrier power decomposition $W_n = w_{n,k} + \delta_{n,k}$, weak and strict two-user rational
   and logarithmic concentration inequalities (`twoUserShareFn_le`, `twoUserShareFn_lt`,
   `twoUser_logb_rate_le`, `twoUser_logb_rate_lt`), derivative analysis of $f(\delta_{n,1})$
   (`hasDerivAt_twoUserShareFn`, `twoUserShareDerivDiff_le_zero`,
   `twoUserShareDerivTerm1_le_zero_iff_eta`), three-user and general $K$-user weak and strict
   inductive single-subcarrier concentration (`threeUser_logb_rate_le`,
   `multiUser_logb_rate_le_single_user`, `multiUser_logb_rate_lt_single_user`), zero-penalty and
   single-user optimality characterization for optimal solutions of Problem (8)
   (`optimal_relaxed_at_most_one_pos`, `optimal_relaxed_penalty_eq_zero`), optimal-value equality
   (`sSup_relaxedSumRate_eq_sSup_origSumRate`), and Proposition 1 (`proposition_equivalence`,
   `proposition_equivalence_of_pcMax_le_pc`).
3. **Matrix Reformulation, Quadratic Transform, and Power Saturation (Section III-B, Equations (18)–(23), Algorithm 1, and Sections IV–V)**:
   Combined $(K+1) \times N$ power allocation matrix $\bm{P} = [\bm{w}_1; \dots; \bm{w}_K;
   \bm{p}^r]$, matrix-form rates and radar SINR (`matrixUserRate`, `matrixAlignedUserRate`,
   `matrixAlignedSumRate`, `matrixRadarSINR`, `IsMatrixFeasible`,
   `IsMatrixSubcarrierSumFeasible`), quadratic-transform objective $Q(\bm{P}, \bm{Y})$
   (`quadTransformObj`, `quadTransformAlignedObj`), closed-form auxiliary update $y_{n,k}^*(\bm{P})$
   (`optimalAuxY`, `optimalAlignedAuxY`), equivalence between the quadratic-transform problem and
   the matrix fractional program (`quadTransformObj_optimalAuxY_eq_matrixSumRate`,
   `quadTransformObj_le_matrixSumRate`,
   `quadTransformAlignedObj_optimalAuxY_eq_matrixAlignedSumRate`), monotone sum-rate ascent and
   objective convergence of Algorithm 1 (`algorithm1_monotone_improvement`, `algorithm1_tendsto`),
   convexity of the feasible set and full fixed-$\bm{Y}$ concavity of $Q(\bm{P}, \bm{Y})$
   (`convex_setOf_isMatrixFeasible`, `convex_setOf_isMatrixSubcarrierSumFeasible`,
   `concaveOn_quadTransformObj`, `concaveOn_quadTransformObj_subcarrierSum`), and the Section IV–V
   radar-SINR-induced communication power ceiling, interference monotonicity, and sum-rate
   saturation theorems (`total_commPower_le_radarSINRPowerThreshold`,
   `isOrigFeasible_iff_of_pcMax_ge_threshold`, `origSumRate_le_zero_radarInterf`,
   `isOrigFeasible_mono_mu`, `radarSINRPowerThreshold_anti_mu`,
   `exists_nondegenerate_matrixFeasible_and_threshold`).

Empirical simulation curves (Figures 2–5 and Table I numerical pathloss parameters in Section IV)
are numerical evaluations of Algorithm 1; the analytical saturation and interference monotonicity
theorems underlying Figures 2–3 and Section V are proved in `QuadraticTransform.lean`.

## Section-to-Module Mapping

| Paper Section | Content | Lean Module |
| :--- | :--- | :--- |
| Section II-A, II-B (Eqs. (1)–(6)) and Section III-A (Eqs. (7)–(8)) | Complex baseband signal models, rates, radar SINR, original mixed-integer problem, continuous relaxation, and non-vacuity | `Papers/arxiv_2308_02298/Defs.lean` |
| Section III-A (Eqs. (9)–(14)) | Subcarrier power decomposition, weak and strict two-user concentration inequalities, and derivative analysis of $f(\delta_{n,1})$ | `Papers/arxiv_2308_02298/TwoUserConcentration.lean` |
| Section III-A (Eqs. (15)–(17), Proposition 1) | Three-user and $K$-user weak and strict inductive concentration, zero-penalty optimality, `sSup` optimal-value equality, and equivalence of Problem (6) and Problem (8) | `Papers/arxiv_2308_02298/ContinuousReformulation.lean` |
| Section III-B (Eqs. (18)–(20)) | Combined $(K+1) \times N$ matrix reformulation of user and sum rates, radar SINR, and feasibility constraints | `Papers/arxiv_2308_02298/MatrixFormulation.lean` |
| Section III-B (Eqs. (21)–(23), Algorithm 1) and Sections IV–V | Multi-ratio quadratic transform, closed-form $y_{n,k}^*$, fixed-$\bm{Y}$ concavity, Algorithm 1 monotone ascent and convergence, and radar-constrained power saturation | `Papers/arxiv_2308_02298/QuadraticTransform.lean` |
| Umbrella export | Top-level re-export of all paper modules | `Papers/arxiv_2308_02298/` |

## Formalization Notes

This section records minor statement and formula discrepancies encountered while formalizing the
compiled LaTeX source `Main-Sharing_V1.2.tex` of `arXiv:2308.02298v2`, together with their
formalized counterexamples and repaired statements.

### 1. Per-Subcarrier Peak Power Constraint in Proposition 1 (Constraint (8e))

- **Location**: Section III-A, Proposition 1 (lines 155–169) and constraint (8e) (line 164) of
  `Main-Sharing_V1.2.tex` in `arXiv:2308.02298v2`.
- **Discrepancy**: In the original mixed-integer Problem (6), each subcarrier $n$ is assigned to at
  most one user ($\sum_{k=1}^K f_{n,k} \le 1$, $f_{n,k} \in \{0, 1\}$) with communication power
  $0 \le P_n^c \le P_c$, so the auxiliary variables $w_{n,k} = f_{n,k} P_n^c$ satisfy the
  per-subcarrier total power bound $W_n = \sum_{k=1}^K w_{n,k} \le P_c$. In Problem (8), constraint
  (8e) is written componentwise as $0 \le w_{n,k} \le P_c$ for each user $k$.
  When $K \ge 2$ and $P_c < P_c^{\max}$, a componentwise feasible point of Problem (8) can have
  $W_n = \sum_{k=1}^K w_{n,k} > P_c$, which cannot be concentrated onto a single user without
  violating $0 \le P_n^c \le P_c$, and can achieve a strictly larger objective value in Problem (8)
  than the maximum over all feasible solutions of Problem (6) even for $\eta = 1/2$.
- **Lean Counterexample**: `Papers.arxiv_2308_02298.exists_relaxedFeasible_gt_origFeasible` in
  `Papers/arxiv_2308_02298/ContinuousReformulation.lean` (with strictly positive system parameters
  $N = 1, K = 2, h_{n,k} = 2, s_{n,k} = 1, g_n = 1, u_n = 1, \sigma_{c,k} = 2, \sigma_r = 1,
  \mu = 1/4, P_c = 1, P_c^{\max} = 2, P_r = 2, P_r^{\max} = 2, \eta = 1/2$, where every binary
  feasible solution of Problem (6) has sum rate $\le 1$, while $w_{1,1} = w_{1,2} = 1, P_1^r = 1$
  satisfies componentwise $0 \le w_{n,k} \le P_c$ and achieves sum rate
  $2 \log_2(11/7) = \log_2(121/49) > 1$).
- **Repaired Statements**: Enforcing the per-subcarrier sum constraint $w_{n,k} \ge 0$ and
  $\sum_{k=1}^K w_{n,k} \le P_c$ (`IsRelaxedSubcarrierSumFeasible`), or adding $P_c^{\max} \le P_c$
  on `IsRelaxedFeasible`, guarantees $W_n \le P_c$ when concentrating power onto a single user and
  makes Problem (6) and Problem (8) equivalent for all $\eta \ge 1/2$, including zero-penalty
  single-user optimality and equal optimal values
  (`Papers.arxiv_2308_02298.proposition_equivalence`,
  `Papers.arxiv_2308_02298.proposition_equivalence_of_pcMax_le_pc`,
  `Papers.arxiv_2308_02298.optimal_relaxed_at_most_one_pos`,
  `Papers.arxiv_2308_02298.optimal_relaxed_penalty_eq_zero`, and
  `Papers.arxiv_2308_02298.sSup_relaxedSumRate_eq_sSup_origSumRate`).

### 2. Derivative Formula and Half-Interval Sign in the Proof of Proposition 1 (Equations (12)–(14) and (17))

- **Location**: Section III-A, Proof of Proposition 1, Equations (12)–(14) and (17) (lines 187–199,
  216–219, and 235–251 of `Main-Sharing_V1.2.tex` in `arXiv:2308.02298v2`).
- **Discrepancy**:
  1. In Equation (12), the denominator of the first term of $f'(\delta_{n,1})$ is
     printed as $(\eta \delta_{n,1} + \zeta_{n,1})(\zeta_{n,1}(W_n - \delta_{n,1}) + \zeta_{n,2})$,
     with $\zeta_{n,1}(W_n - \delta_{n,1})$ in place of $\eta(W_n - \delta_{n,1})$.
  2. In Equation (14) and Equation (17), dividing
     $-2\eta(W_n - 2\delta_{n,1}) + (W_n - 2\delta_{n,1}) + (\zeta_{n,1} - \zeta_{n,2}) \le 0$ by
     $2(W_n - 2\delta_{n,1})$ yields the threshold
     $\frac{1}{2} + \frac{\zeta_{n,1} - \zeta_{n,2}}{2(W_n - 2\delta_{n,1})}$ (with a factor of $2$
     in the denominator), and Equations (13), (14), and (17) rely on $W_n - 2\delta_{n,1} > 0$
     (i.e., $\delta_{n,1} < W_n / 2$). For $\delta_{n,1} > W_n / 2$, $f'(\delta_{n,1})$ can be
     strictly positive as $f(\delta_{n,1})$ increases toward
     $f(W_n) = W_n / \zeta_{n,2} \le W_n / \zeta_{n,1}$, even though the target inequality
     $f(\delta_{n,1}) \le W_n / \zeta_{n,1}$ of Equation (11) holds on the entire interval
     $[0, W_n]$.
- **Lean Counterexamples**:
  `Papers.arxiv_2308_02298.twoUserShareDerivTerm1Verbatim_ne_true_deriv` and
  `Papers.arxiv_2308_02298.twoUserShareDeriv_pos_near_W` in
  `Papers/arxiv_2308_02298/TwoUserConcentration.lean`.
- **Repaired Statements**:
  `Papers.arxiv_2308_02298.hasDerivAt_twoUserShareFn`,
  `Papers.arxiv_2308_02298.twoUserShareDerivDiff_le_zero`,
  `Papers.arxiv_2308_02298.twoUserShareDerivTerm1_le_zero_iff_eta`,
  `Papers.arxiv_2308_02298.twoUserShareDeriv_le_zero_of_lt_half`,
  `Papers.arxiv_2308_02298.twoUserShareFn_le` in
  `Papers/arxiv_2308_02298/TwoUserConcentration.lean`, and
  `Papers.arxiv_2308_02298.threeUser_eta_bound_le_half` in
  `Papers/arxiv_2308_02298/ContinuousReformulation.lean`.

### 3. Radar Interference Basis Vector $\bm{\beta}_{n,k}$ and Multiplexing Penalty Weights in the Matrix Formulation (Equation (18))

- **Location**: Section III-B, line 264 and Equation (18) (line 267) of `Main-Sharing_V1.2.tex` in
  `arXiv:2308.02298v2`.
- **Discrepancy**:
  1. Line 264 defines $\bm{\beta}_{n,k} = \frac{s_{n,k}^2}{\sigma_{c,k}^2} \bm{e}_k$ where
     $\bm{P} = [\bm{w}_1; \dots; \bm{w}_K; \bm{p}^r]$. Because row $k$ ($1 \le k \le K$) of
     $\bm{P}$ contains user $k$'s communication power $\bm{w}_k^T$ and row $K+1$ contains the radar
     power $(\bm{p}^r)^T$, multiplying by $\bm{e}_k^T$ gives
     $\bm{\beta}_{n,k}^T \bm{P} \bm{v}_n = \frac{s_{n,k}^2}{\sigma_{c,k}^2} w_{n,k}$ instead of
     the radar interference term $\frac{s_{n,k}^2}{\sigma_{c,k}^2} P_n^r$ from Equation (7).
     Selecting the radar row requires $\bm{\beta}_{n,k} = \frac{s_{n,k}^2}{\sigma_{c,k}^2}
     \bm{e}_{K+1}$.
  2. In the denominator of Equation (18), the multiplexing penalty is written as
     $\eta \sum_{i \ne k}^K \bm{\alpha}_{n,i}^T \bm{P} \bm{v}_n = \eta \sum_{i \ne k}^K
     \frac{h_{n,i}^2}{\sigma_{c,i}^2} w_{n,i}$, whereas dividing Equation (7) by $\sigma_{c,k}^2$
     weights each $w_{n,i}$ by user $k$'s channel-to-noise ratio $\frac{h_{n,k}^2}{\sigma_{c,k}^2}$.
- **Lean Counterexamples**:
  `Papers.arxiv_2308_02298.vecMatrixCol_betaVecVerbatim_ne_radar_term` and
  `Papers.arxiv_2308_02298.matrixSubcarrierRate_ne_relaxedSubcarrierRate_of_cnr_ne` (with
  strictly positive parameters $h_{0,0} = 1, h_{0,1} = 2, s = 1, \sigma_c = 1, \eta = 1, w = 1,
  p^r = 1$, yielding $\log_2(7/6) \ne \log_2(4/3)$) in
  `Papers/arxiv_2308_02298/MatrixFormulation.lean`.
- **Repaired Statements**:
  `Papers.arxiv_2308_02298.betaVec`,
  `Papers.arxiv_2308_02298.matrixUserRate_powerMatrix_eq_relaxedUserRate_of_cnr_eq`,
  `Papers.arxiv_2308_02298.matrixSumRate_powerMatrix_eq_relaxedSumRate_of_cnr_eq`,
  `Papers.arxiv_2308_02298.matrixAlignedSubcarrierRate`,
  `Papers.arxiv_2308_02298.matrixAlignedUserRate`,
  `Papers.arxiv_2308_02298.matrixAlignedSumRate`, and
  `Papers.arxiv_2308_02298.matrixAlignedSumRate_powerMatrix_eq_relaxedSumRate` in
  `Papers/arxiv_2308_02298/MatrixFormulation.lean`.

### 4. Minor Notational Typographical Conventions

- **Constraint (6e) (line 131)**: Prints $P_n$ instead of $P_n^c$ for the communication subcarrier
  power variable (confirmed by $w_{n,k} = f_{n,k} P_n^c$ in (8c), line 162).
- **Penalty term description (line 154)**: Prose writes $\eta \sum_{i \ne k}^K h_{n,i}^2 w_{n,i}$
  whereas Equation (7) (lines 151–152) uses $h_{n,k}^2 w_{n,i}$.
- **Three-user shifted ratios (line 210)**: Prose defines $\widetilde{\zeta}_{n,1},
  \widetilde{\zeta}_{n,2}$ with $(1/2)\delta_{n,1}$ (corresponding to the specialization
  $\eta = 1/2$ of $\zeta_{n,j} + \eta\delta_{n,1}$ for general $\eta \ge 1/2$ in
  `threeUser_logb_rate_le`).
- **Equation (22) (lines 294–295)**: Omits the transpose superscript ${}^T$ in
  $\bm{\alpha}_{n,k} \bm{P}\bm{v}_n$ and $\bm{\beta}_{n,k} \bm{P}\bm{v}_n$ (written
  $\bm{\alpha}_{n,k}^T \bm{P}\bm{v}_n$ and $\bm{\beta}_{n,k}^T \bm{P}\bm{v}_n$ in Equations (18)
  and (23)).
