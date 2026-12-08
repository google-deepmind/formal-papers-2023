# Simultaneous Wireless Information and Power Transfer in Near-Field Communications (`arXiv:2305.03775v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical system model, optimization formulations, semidefinite
relaxation (SDR) rank-reduction theory, penalty-based two-layer (PTL) hybrid beamforming algorithm,
and two-stage low-complexity design from *Simultaneous Wireless Information and Power Transfer in
Near-Field Communications* (`arXiv:2305.03775v1`).

## Formalization Notes

All citations below refer to compiled text in `NF_SWIPT.tex`
(`arXiv:2305.03775v1`).

### 1. Proposition 3 and Dedicated-Energy-Beam Non-Necessity Hold Sharply for `L ≤ 2` and Fail for `L ≥ 3`

- **Source location**: `NF_SWIPT.tex:479–545` (Proposition 3, Proof of
  Proposition 3, Eqs. (23)–(27)) and `NF_SWIPT.tex:564–573` (dedicated energy-beam
  non-necessity, $\bar{L}^* = 0$).
- **Note**: In the proof of Proposition 3 (`NF_SWIPT.tex:522–527`), the authors note that
  the horizontal block concatenation $\bar{\mathbf{B}}_k = [\mathbf{T}_k^H \bar{\mathbf{A}}_{1,k}
  \mathbf{T}_k, \dots, \mathbf{T}_k^H \bar{\mathbf{A}}_{K+L,k} \mathbf{T}_k]$ of $b_k \times b_k$
  matrices satisfies $\mathrm{rank}(\bar{\mathbf{B}}_k) \le b_k$ and deduce that only $b_k$
  matrices among $\{\mathbf{T}_k^H \bar{\mathbf{A}}_{n,k} \mathbf{T}_k\}_{n=1}^{K+L}$ are linearly
  independent, leaving $b_k$ real linear equations for $b_k^2$ real variables so that rank
  reduction continues whenever $b_k \ge 2$ regardless of $K$ and $L$. In reality, the column-space
  rank bound $\mathrm{rank}(\bar{\mathbf{B}}_k) \le b_k$ does not bound the real linear-span
  dimension of the $K + L$ blocks $\{\mathbf{T}_k^H \bar{\mathbf{A}}_{n,k} \mathbf{T}_k\}_{n=1}^{K+L}$:
  when $K = 1, b_k = 2$, $b_k^2 = 4$ Hermitian degrees of freedom can be spanned by $K + L = 4$
  rank-one matrices (as occurs for $L = 3$), even though each individual block has rank $1$ and the
  concatenation has only $2$ rows. By the Huang–Palomar rank-reduction theorem (Huang–Palomar 2010,
  cited as `[Y.Huang_SSDP]`), the unconditional tight bound is
  $\sum_{k=1}^{K} \mathrm{rank}(\mathbf{W}'_k)^2 \le K + L$, which yields $\mathrm{rank}(\mathbf{W}'_k) = 1$
  for all $k$ whenever $L \le 2$ (assuming positive noise power $\sigma^2 > 0$ and rate targets
  $\bar{C}_k > 0$), and admits strict higher-rank optima for $L \ge 3$.
- **Adjusted formulation & counterexample**:
  - Repaired positive theorems in `Papers/arxiv_2305_03775/EnergyBeamOptimality.lean`:
    `proposition_three_rank_sq_bound` ($\sum_{k=1}^K \mathrm{rank}(\breve{\mathbf{W}}_k)^2 \le K + L$
    for arbitrary $K, L$), `proposition_three_of_eh_le_two`, `no_dedicated_energy_beams_of_eh_le_two`,
    and `joint_p1_no_dedicated_energy_beams_of_eh_le_two` (establishing rank-one optimality and
    $\bar{L}^* = 0$ for $L \le 2$), plus `rank_reduction_step_block_p13` (also using the extremal-magnitude
    eigenvalue sign in Eq. (25) when the perturbation matrix $M_k$ has negative eigenvalues).
  - Compiling near-field spherical-wave counterexample at $K = 1, L = 3$:
    `proposition_three_counterexample_nearField_L_eq_three` in
    `Papers/arxiv_2305_03775/NearFieldCounterexample.lean` constructs an explicit $M = 8$ ULA,
    $M_{\mathrm{RF}} = 4$, $K = 1$, $L = 3$, $C = 2$ multi-path spherical-wave near-field SWIPT
    instance (all users and clusters strictly inside the Rayleigh distance $d_{\mathrm{R}} = 24.5$,
    with free-space LoS path losses, unit-modulus orthogonal $\mathbf{P}$, $\sigma^2 = 2$, $\eta = 1/2$,
    $\bar{C}_0 = 1$, $\bar{Q} = [1, 1/2, 3/2]$) whose global `(P1.3)` optimum has rank $2$ and power $16$,
    whose `(P1.2)`/`(P1.1)` global optimum requires $\bar{L} = 1$ dedicated energy beam at power $16$,
    and where every rank-one $V = 0$ feasible covariance / every $\bar{L} = 0$ feasible beamformer has
    transmit power strictly greater than $88/5 = 17.6$.

### 2. Isolated Display `(A-3)` in Appendix A

- **Source location**: `NF_SWIPT.tex:1137–1142` (Appendix A, Eq. (A-3)).
- **Note**: Eq. `(A-3)` writes $\mathrm{Tr}(\bar{\mathbf{H}}_{\mathrm{ID},k}\hat{\mathbf{V}})
  = \sum_{k=1}^K \bar{\mathbf{h}}_{\mathrm{ID},k}^H \hat{\mathbf{W}}_k \bar{\mathbf{h}}_{\mathrm{ID},k}
  + \mathrm{Tr}(\bar{\mathbf{H}}_{\mathrm{ID},k}\mathbf{V}^*) - \sum_{k=1}^K
  \bar{\mathbf{h}}_{\mathrm{ID},k}^H \mathbf{W}_k^* \bar{\mathbf{h}}_{\mathrm{ID},k}
  = \mathrm{Tr}(\bar{\mathbf{H}}_{\mathrm{ID},k}\mathbf{V}^*)$. Here the outer user index $k$ is
  reused as the dummy summation index, which incorrectly evaluates $\hat{\mathbf{W}}_i$ against
  user $i$'s channel $\bar{\mathbf{h}}_{\mathrm{ID},i}$ instead of user $k$'s channel
  $\bar{\mathbf{h}}_{\mathrm{ID},k}$ for $i \neq k$. When $\hat{\mathbf{W}}_i \neq \mathbf{W}_i^*$ for
  some $i \neq k$, $\mathrm{Tr}(\bar{\mathbf{H}}_{\mathrm{ID},k}\hat{\mathbf{V}})$ need not equal
  $\mathrm{Tr}(\bar{\mathbf{H}}_{\mathrm{ID},k}\mathbf{V}^*)$; however, the combined sum
  $\sum_{i \neq k} \mathrm{Tr}(\bar{\mathbf{H}}_{\mathrm{ID},k}\hat{\mathbf{W}}_i) +
  \mathrm{Tr}(\bar{\mathbf{H}}_{\mathrm{ID},k}\hat{\mathbf{V}})$ in Eq. (A-4) holds identically
  without index shadowing, so Proposition 1 itself remains completely true.
- **Repair & counterexample**:
  - Corrected interference-plus-energy identity `sum_erase_prop1Mat_add_prop1EnergyMat` and full
    `proposition_one` in `Papers/arxiv_2305_03775/RankOneSDR.lean`.
  - Compiling $K = 2, M = 2, M_{\mathrm{RF}} = 2$ counterexample `appendixA_eq_A3_counterexample`
    in `Papers/arxiv_2305_03775/RankOneSDR.lean` showing $\mathrm{Tr}(\bar{\mathbf{H}}_{\mathrm{ID},0}
    \hat{\mathbf{V}}) = 4 \neq 0 = \mathrm{Tr}(\bar{\mathbf{H}}_{\mathrm{ID},0}\mathbf{V}^*)$ while
    Eq. (A-4) and `(P1.2)` feasibility hold.

### 3. Section IV Element-Wise Analog BCD Update Identities

- **Source location**: `NF_SWIPT.tex:731–759` (Section IV, Eqs. (37a), (38a), and (41)).
- **Note**:
  1. Eq. (37a) writes $\mathrm{Tr}(\mathbf{P}^H \mathbf{P} \mathbf{Y}) -
     2\Re(\mathrm{Tr}(\mathbf{P}\mathbf{Z}))$ with $\mathbf{Z} = \mathbf{U}_{\mathrm{I}}\mathbf{W}^H$,
     which requires $\mathrm{Tr}(\mathbf{P}^H \mathbf{Z})$ for dimensional compatibility ($M_{\mathrm{RF}}
     \times M_{\mathrm{RF}}$) and exact trace equality with $\|\mathbf{P}\mathbf{W}_{\mathrm{I}} -
     \mathbf{U}_{\mathrm{I}}\|_F^2 - \|\mathbf{U}_{\mathrm{I}}\|_F^2$.
  2. Eq. (38a) maximizes $\Re\{\psi_{i,j}\mathbf{P}^{[i,j]}\}$ instead of
     $\Re\{(\mathbf{P}^{[i,j]})^H \psi_{i,j}\}$ (matching Eq. (39), $\mathbf{P}^{[i,j]} =
     \psi_{i,j} / |\psi_{i,j}|$).
  3. Eq. (41) writes $\psi_{i,j} = \mathbf{Z}^{[j,j]} - (\dot{\mathbf{P}}\mathbf{X})^{[i,j]}
     + \dot{\mathbf{P}}^{[i,j]}\mathbf{Y}^{[j,j]}$ instead of $\mathbf{Z}^{[i,j]} -
     (\dot{\mathbf{P}}\mathbf{Y})^{[i,j]} + \dot{\mathbf{P}}^{[i,j]}\mathbf{Y}^{[j,j]}$.
- **Repair & counterexample**:
  - Corrected trace expansion `frobenius_norm_sq_sub_eq_trace_ptlMatYZ`, corrected coefficient
    `ptlPsi`, and proved global single-entry optimality `frobenius_norm_sq_ptlAnalogStep_le` and
    full-sweep descent `ptlObjective_ptlAnalogSweep_le` in
    `Papers/arxiv_2305_03775/HybridBeamforming.lean`.
  - Compiling $2 \times 2$ unit-modulus counterexample `eq_41_literal_index_counterexample` in
    `Papers/arxiv_2305_03775/HybridBeamforming.lean` showing that evaluating literal
    $\mathbf{Z}^{[j,j]}$ at $(i, j) = (0, 1)$ increases $\|\mathbf{P}\mathbf{W}_{\mathrm{I}} -
    \mathbf{U}_{\mathrm{I}}\|_F^2$ from $0$ to $4$, violating step $\ge_c$ of Eq. (43).

### 4. Minor Typographical Notes Handled Quietly in Definitions

- `NF_SWIPT.tex:667` (Eq. (31e)) references Eq. (30d) on eliminated $\mathbf{W}_k$ alongside
  Eq. (30e); `NF_SWIPT.tex:710` (Algorithm 1) cites `(P3.1)` instead of `(P3.2)`;
  `NF_SWIPT.tex:896, 902` (Eqs. (44)–(45)) overlap at $1$-based column $j = K + L$
  (resolved cleanly in `twoStageAnalogPrecoder` by placing `< K + L` in Eq. (44) and `≥ K + L`
  in Eq. (45)); `NF_SWIPT.tex:215` defines $\tilde{m} = \frac{M}{2} - m + \frac{d}{2}$ and
  `NF_SWIPT.tex:183` writes $2 D_1^2 / \lambda$ for $2 D^2 / \lambda$. These notational points do not
  affect the theorem statements.

## Source & Attribution

- **Title**: *Simultaneous Wireless Information and Power Transfer in Near-Field Communications*
- **Author(s)**: Zheng Zhang, Yuanwei Liu, Zhaolin Wang, Xidong Mu, Jian Chen
- **Copyright**: Copyright © 2023 Zheng Zhang, Yuanwei Liu, Zhaolin Wang, Xidong Mu, Jian Chen
  (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.03775 (`arXiv:2305.03775v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion
  `README.md` files are an AI-generated mathematical formalization adapted from the
  source preprint. No endorsement by or affiliation with the original authors or copyright holders
  is implied.

## Scope

All theorems in `Papers.arxiv_2305_03775` and the supporting library module
`PaperLib.Optimization.Conic.SeparableHermitianSDP` are proved under **standard Lean axioms**
only (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external
axiomatized theorems.

- **Exact formalized scope**: All compiled physical-layer models (spherical-wave ULA near-field
  channels, Rayleigh distance, free-space gains, hybrid analog-digital SWIPT transmit/receive
  signals, achievable rates, harvested RF power), problem reductions `(P1)`, `(P1.1)`, `(P1.2)`,
  `(P1.3)`, `(P1.4)`, Proposition 1 & Remark 1 (with Appendix A), Proposition 2 (with Appendix B),
  Section III-B conic duality, complementarity, per-block rank reduction, the unconditional
  Huang–Palomar bound `∑ k, rank(W_k)^2 ≤ K + L`, the sharp `L ≤ 2` rank-one and
  dedicated-energy-beam elimination theorem (`Lbar = 0`), rank-one sum collinearity, Section IV-A
  PTL updates and monotonic inner-layer descent (Eqs. (30)–(43)), and Section IV-B two-stage
  analog-digital beamforming (Eqs. (44)–(45)) are formalized.
- **Discrepancy note (see `## Formalization Notes`)**: As shown in
  `NearFieldCounterexample.lean`, Proposition 3's rank-one reduction and dedicated-energy-beam
  non-necessity hold sharply whenever the number of energy harvesters satisfies `L ≤ 2`, whereas
  at `L = 3` (`K = 1`) an explicit `8`-antenna near-field spherical-wave SWIPT configuration
  admits a rank-`2` optimal `(P1.3)` solution (power `16`) while every rank-one `V = 0` `(P1.2)`
  / `Lbar = 0` `(P1.1)` feasible design requires transmit power strictly exceeding `88/5 = 17.6`.
- **Out of mathematical theorem scope**: Section V Monte Carlo / CVX empirical performance plots
  (Figs. 2–8, Table I) and interior-point big-O complexity estimates (`O((M M_RF + K^2 + K L)^3.5)`,
  `O(M_RF^3.5)`) are simulation benchmarks rather than mathematical theorems; the complexity and
  empirical convergence claims in Section IV–V are not formalized.

## Module Inventory

- `Papers/arxiv_2305_03775/`: Umbrella export (`Papers.arxiv_2305_03775`).
- `Papers/arxiv_2305_03775/Defs.lean`: ULA spherical-wave geometry, multi-path near-field
  channels, hybrid SWIPT signal model, and optimization problems `(P1)`, `(P1.1)`, `(P1.2)`,
  `(P1.3)`/`(P1.4)` (`Optimization.SeparableHermitianSDP`).
- `Papers/arxiv_2305_03775/RankOneSDR.lean`: `(P1.1) ↔ (P1.2)` equivalence, Proposition 1 and
  Remark 1 (Appendix A, plus `appendixA_eq_A3_counterexample`), and Proposition 2 (Appendix B).
- `Papers/arxiv_2305_03775/HybridBeamforming.lean`: PTL augmented-Lagrangian formulations `(P2)`,
  `(P2.1)`, `(P3.1)`, `(P3.2)`, SCA descent, least-squares digital update, element-wise
  unit-modulus analog BCD sweep (`eq_41_literal_index_counterexample`), outer penalty schedule,
  inner three-step descent (Eq. (43)), and two-stage analog precoder (Eqs. (44)–(45)).
- `Papers/arxiv_2305_03775/EnergyBeamOptimality.lean`: Strong duality, complementary slackness,
  per-block nullspace rank reduction, unconditional bound `∑ k, rank(W_k)^2 ≤ K + L`, sharp
  `L ≤ 2` rank-one and `Lbar = 0` optimality, rank-one sum collinearity, Stage-2 synthesis, and
  an `8`-antenna `L = 2` near-field witness.
- `Papers/arxiv_2305_03775/NearFieldCounterexample.lean`: Explicit `8`-antenna, `K = 1`, `L = 3`
  near-field spherical-wave counterexample establishing the sharp `L ≤ 2` threshold.
- `PaperLib/Optimization/Conic/SeparableHermitianSDP.lean`: Reusable library infrastructure for
  complex Hermitian Frobenius spaces, Cauchy–Schwarz rank-one PSD splitting, conic duality, primal
  attainment, and Huang–Palomar rank reduction.
