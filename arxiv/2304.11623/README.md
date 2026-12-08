# Cache-Aided Communications in MISO Networks with Dynamic User Behavior: A Universal Solution

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Milad Abolpour, MohammadJavad Salehi, and Antti Tölli, *Cache-Aided Communications in MISO Networks with Dynamic User Behavior: A Universal Solution* (`arXiv:2304.11623v1`).

## Source & Attribution

- **Title**: *Cache-Aided Communications in MISO Networks with Dynamic User Behavior: A Universal Solution*
- **Author(s)**: Milad Abolpour, MohammadJavad Salehi, Antti Tölli
- **Copyright**: Copyright © 2023 Milad Abolpour, MohammadJavad Salehi, Antti Tölli (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.11623 (`arXiv:2304.11623v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification

All analytical definitions, transmission algorithms, zero-forcing decoding proofs, service-multiplicity and subpacket conservation laws, degrees-of-freedom (DoF) theorems, remarks, and worked examples from `main.tex` (`arXiv:2304.11623v1`) are formalized in `Papers.arxiv_2304_11623` and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

- **Empirical simulation plots (Section 5)**: The Monte Carlo / numerical curves in Section 5 (Figures 2 and 3) are empirical benchmarks and are not formalized as theorems (though the uniform case $\sigma = 0$ achieving $\mathrm{DoF} = 12$ is an immediate instance of the formalized uniform optimality result `rem_optimal_alpha_gt_etaHat_nonint`).
- **Errata and statement clarifications**: See [Formalization Notes](#formalization-notes) for formally verified boundary conditions and unit-normalization notes (including both the literal slot-count ratio `strategyADoFSlot` / `strategyBDoFSlot` and the subpacket-rate normalized DoF `strategyADoFRate` / `strategyBDoFRate` when $K_U \neq 0$, the feasibility bound $Q \le P$ in Remark 2, the positive-leading-profiles condition in the Section 4 DoF-loss formula, and the feasibility ($Q_B \le P$), non-empty profile ($\eta_p > 0$), and $K_U = 0$ conditions and counterexamples for Section 3.B Footnote 2).

## Module Map

| Module | Contents | Source Correspondence |
| :--- | :--- | :--- |
| [Papers/arxiv_2304_11623/](Papers/arxiv_2304_11623/) | Public umbrella exporting all paper modules | `arXiv:2304.11623v1` |
| [Basic.lean](Papers/arxiv_2304_11623/Basic.lean) | Shared-cache model, hockey-stick & Pascal identities, ZF precoders on `EuclideanSpace ℂ (Fin L)`, parameter bounds, greedy UC round count | Sections 2, 3, 3.C; Remark 1; Lemma 1 |
| [StrategyAElevation.lean](Papers/arxiv_2304_11623/StrategyAElevation.lean) | Strategy A elevation blocks $R_{p,j}$, padded slots $S_{p,j}$, profile groups, ZF signal & decoding | Section 3.A |
| [StrategyACounting.lean](Papers/arxiv_2304_11623/StrategyACounting.lean) | Strategy A service multiplicity and uncached mini-file delivery bijection | Appendix D.1 |
| [StrategyADoF.lean](Papers/arxiv_2304_11623/StrategyADoF.lean) | Strategy A $T_M, J_M, J_U, T_U$, conservation law, and DoF theorems | Section 4 (Theorem 1, Strategy A), Appendix D.1 |
| [StrategyAExample.lean](Papers/arxiv_2304_11623/StrategyAExample.lean) | Concrete Strategy A worked example ($P=3, \alpha=6, \beta=3, \hat{\eta}=4$) and ZF decoding in $\mathbb{C}^6$ | Appendix B |
| [StrategyBElevation.lean](Papers/arxiv_2304_11623/StrategyBElevation.lean) | Strategy B parameters $\theta, \nu_1, \nu_2$, phantom-user padding $\mathcal{Y}_r$, circular shifts, $\mathcal{I}_c^r$, $\mathcal{B}$ | Section 3.B, Appendix D.2 |
| [StrategyBDecoding.lean](Papers/arxiv_2304_11623/StrategyBDecoding.lean) | Strategy B $\mathcal{C}(n)$, $\Theta_n$, $I^+$, active-user bound $\le \alpha$, ZF signal & decoding | Section 3.B |
| [StrategyBCounting.lean](Papers/arxiv_2304_11623/StrategyBCounting.lean) | Strategy B per-user counts ($r = u.1$, $r \neq u.1$, total) and uncached mini-file multiplicity | Appendix D.2 |
| [StrategyBDoF.lean](Papers/arxiv_2304_11623/StrategyBDoF.lean) | Strategy B $N_M, J_M, J_U, N_U$, conservation law, and DoF theorems | Section 4 (Theorem 1, Strategy B), Appendix D.2 |
| [StrategyBExample.lean](Papers/arxiv_2304_11623/StrategyBExample.lean) | Concrete Strategy B worked example ($P=3, \alpha=6, \hat{\eta}=4, \theta=2$) and ZF decoding across all user groups | Appendix C |
| [Optimality.lean](Papers/arxiv_2304_11623/Optimality.lean) | Regime feasibility, uniform optimality across all 3 regimes, Section 3.B Footnote 2 uniform and non-uniform comparisons, DoF loss, no-SIC comparison, $\hat{\eta} = \eta_1$ optimality, errata counterexamples & joint non-vacuity | Sections 3.A–B (including Footnote 2), 4; Remarks 2–3; Appendices E–F |

## Key Formalized Results

- **Combinatorial identities & parameter bounds** (`Basic.lean`): `sum_choose_sub_succ_eq`, `sum_fin_choose_sub_eq` (Lemma 1), `rem_conditions_beta_le`, `rem_conditions_full_Q_le`, `rem_conditions_partial_Q_le_iff` (Remark 1), and `ucRounds_eq_ceil` (exactness of greedy unicast round count $\lceil K_U M / \min(K_U, \alpha) \rceil$).
- **Zero-forcing decoding** (`Basic.lean`, `StrategyAElevation.lean`, `StrategyBDecoding.lean`): `zfPrecoder` biorthogonality on `EuclideanSpace ℂ (Fin L)` (`inner_zfPrecoder_self`, `inner_zfPrecoder_ne`), `strategyA_received_signal_eq`, and `strategyB_received_signal_eq`.
- **Main DoF theorems** (`StrategyADoF.lean`, `StrategyBDoF.lean`): `thm_dof_strategyA_slot`, `thm_dof_strategyA_rate`, `strategyADoFRate_eq_slot_of_eq`, `thm_dof_strategyB_slot`, `thm_dof_strategyB_rate`, `strategyBDoFRate_eq_slot_of_eq`, and total missing-subpacket conservation (`strategyA_total_uncached_deliveries` and `thm_dof_strategyB_rate`).
- **Optimality & regime comparisons** (`Optimality.lean`): `rem_optimal_alpha_le_etaHat`, `rem_optimal_alpha_gt_etaHat_int`, `rem_optimal_alpha_gt_etaHat_nonint` (Remark 2), `strategyA_lt_strategyB_uniform_nonint` and `strategyA_lt_strategyB_nonuniform_nonint` (Section 3.B Footnote 2), `strategyA_dof_loss_nonuniform`, `strategyA_no_sic_uniform_comparison`, and `rem_dof_max_etaHat_le_alpha` / `rem_dof_max_etaHat_global_opt` (Remark 3).

## Formalization Notes

### Statement Clarifications and Formalization Notes (`arXiv:2304.11623v1`)

The items below document minor statement discrepancies and implicit boundary conditions observed when formalizing `main.tex` (`arXiv:2304.11623v1`) in Lean 4 under standard Lean axioms. All items are backed by explicit verified theorems inside `namespace Papers.arxiv_2304_11623`.

### 1. Unit Mismatch in Theorem 1 When $K_U \neq 0$ (Section 4, Eqs. (11)–(12); Appendices D.1–D.2)

- **Compiled claim (`arXiv:2304.11623v1`)**: In Appendix D.1, $J_M + J_U = K_M \binom{P-1}{Q-1}\beta + K_U(1-\gamma)\binom{P}{t}\beta'$ is described as the total number of transmitted subpackets across the CC and UC phases, and Theorem 1 (Eqs. (11)–(12)) writes $\mathrm{DoF} = (J_M + J_U) / (T_M + T_U)$ (and $(J_M + J_U) / (N_M + N_U)$).
- **Discrepancy**: Each CC transmission delivers $m_A = \binom{Q-1}{Q-t-1}$ subpackets per served CC user in Strategy A (and $\nu_1 = \binom{Q-2}{Q-t-2}$ subpackets per served CC user in Strategy B), whereas each UC transmission delivers $1$ subpacket per served UC user. Hence $J_M$ counts CC user-transmission service events while $J_U$ counts UC subpackets, so total delivered subpackets equal $m_A J_M + J_U$ (resp. $\nu_1 J_M + J_U$), and normalizing CC multi-subpacket MAC transmissions to unit-rate channel uses gives $(m_A J_M + J_U)/(m_A T_M + T_U)$ (resp. $(\nu_1 J_M + J_U)/(\nu_1 N_M + N_U)$). The two DoF expressions coincide precisely when $K_U = 0$ or $m = 1$ ($Q = t + 1$ in Strategy A; $Q = t + 2$ or $t = 0$ in Strategy B).
- **Formalized counterexamples and repairs**:
  - `Papers.arxiv_2304_11623.errata_strategyA_slot_ne_rate_of_uc_pos` (`Optimality.lean`): for $P = 4, t = 1, Q = 3, \alpha = 2, \beta = 1, \hat{\eta} = 1, \eta = (2, 1, 1, 1)$ ($K_U = 1, m_A = 2$), `strategyAJM + strategyAJU = 18` whereas `2 * strategyAJM + strategyAJU = 30`, and `strategyADoFSlot = 9/5 ≠ 15/7 = strategyADoFRate`.
  - `Papers.arxiv_2304_11623.errata_strategyB_slot_ne_rate_of_uc_pos` (`Optimality.lean`): for $P = 5, t = 1, Q = 4, \alpha = 5, \hat{\eta} = 2, \eta = (3, 2, 2, 2, 2)$ ($K_U = 1, \nu_1 = 2$), `strategyBJM + strategyBJU = 1008 ≠ 1848 = 2 * strategyBJM + strategyBJU`, and `strategyBDoFSlot = 7/2 ≠ 77/17 = strategyBDoFRate`.
  - Both formulas are proved in `thm_dof_strategyA_slot`, `thm_dof_strategyA_rate`, `thm_dof_strategyB_slot`, and `thm_dof_strategyB_rate`, with regime agreement in `strategyADoFRate_eq_slot_of_eq` and `strategyBDoFRate_eq_slot_of_eq`.

### 2. Profile-Count Feasibility Bound $Q \le P$ in Remark 2 (Section 4; Appendix E)

- **Compiled claim (`arXiv:2304.11623v1`)**: Remark 2 (Section 4, proved in Appendix E, and stated in the Abstract) states that for uniform user assignment $K = P\hat{\eta}$ and $\alpha > \hat{\eta}$, the achievable DoF simplifies to $K\gamma + \alpha$ without stating an upper bound on $\alpha$ (or $Q \le P$).
- **Discrepancy**: Choosing $Q = t + \alpha / \hat{\eta}$ (Strategy A) or $Q = t + \lceil \alpha / \hat{\eta} \rceil$ (Strategy B) requires $Q \le P$ (equivalently $\alpha \le K(1-\gamma)$ for integer $\alpha / \hat{\eta}$, and $\alpha < K(1-\gamma)$ for non-integer $\alpha / \hat{\eta}$). When $Q > P$, the delivery profile subsets $\mathcal{M}_r$ and $\mathcal{I}_c^r$ cannot select $Q$ distinct profiles, and moreover $K\gamma + \alpha > K$ exceeds the total user count $K$.
- **Formalized counterexample and repairs**:
  - `Papers.arxiv_2304_11623.errata_rem_optimal_requires_Q_le_P` (`Optimality.lean`): for $P = 3, t = 1, \hat{\eta} = 2, \alpha = 5, \eta = (2, 2, 2)$ ($K = 6, \gamma = 1/3$), $Q = t + \lfloor \alpha/\hat{\eta} \rfloor + 1 = 4 > P = 3$ and $K\gamma + \alpha = 7 > 6 = K$.
  - `Papers.arxiv_2304_11623.rem_optimal_alpha_gt_etaHat_int` and `Papers.arxiv_2304_11623.rem_optimal_alpha_gt_etaHat_nonint` (`Optimality.lean`) prove the $K\gamma + \alpha$ identity under the explicit feasibility hypothesis `Q ≤ P`.

### 3. Positivity of Leading Profiles in Section 4 Non-Uniform DoF Loss

- **Compiled claim (`arXiv:2304.11623v1`)**: Section 4 states that for $\alpha > \hat{\eta}$, $K_U = 0$, $\beta = \hat{\eta}$, $Q = t + \lfloor \alpha/\hat{\eta} \rfloor$, $\eta_{\mathrm{avg}} = K/P$, and $\alpha$ divisible by $\hat{\eta}$ and $\eta_{\mathrm{avg}}$, the DoF loss relative to $K\gamma + \alpha$ is $\alpha(1 - \eta_{\mathrm{avg}} / \hat{\eta})$.
- **Discrepancy**: If any profile $r \in \{1, \dots, P - Q + 1\}$ is empty ($\eta_r = 0$), Strategy A skips transmissions rooted at $r$ ($D(\delta_r) = 0$), strictly reducing $T_M$ below $\hat{\eta}\binom{P}{Q}$ and yielding a strictly higher DoF (strictly smaller DoF loss).
- **Formalized counterexamples and repair**:
  - `Papers.arxiv_2304_11623.errata_dof_loss_requires_pos_profiles` (`Optimality.lean`, $P=4, t=1, \hat{\eta}=2, \alpha=2, Q=2, \eta=(2,2,0,0)$) and `Papers.arxiv_2304_11623.errata_dof_loss_requires_pos_profiles_strict` (`Optimality.lean`, $P=6, t=1, \hat{\eta}=2, \alpha=4, Q=3, \eta=(2,2,2,0,0,0)$, strict $\hat{\eta} < \alpha$): all stated hypotheses hold, yet `strategyADoFSlot` equals $12/5 \neq 2$ and $60/19 \neq 3$, respectively.
  - `Papers.arxiv_2304_11623.strategyA_dof_loss_nonuniform` (`Optimality.lean`) proves the exact identity under the missing positivity hypothesis `∀ r : Fin (P - Q + 1), 0 < eta ⟨r.1, ...⟩`.

### 4. Feasibility, Non-Empty Profiles, and $K_U = 0$ in Section 3.B Footnote 2

- **Compiled claim (`arXiv:2304.11623v1`)**: Section 3.B Footnote 2 states without qualification: *"For $\alpha > \hat{\eta}$ and non-integer $\frac{\alpha}{\hat{\eta}}$, we can still serve users with Strategy A. However, the achievable DoF is less than the one with Strategy B."*
- **Discrepancy**: Three boundary conditions are required for this strict DoF inequality to hold as stated:
  1. **Non-empty profiles ($\eta_p > 0$ for all $p \in [P]$)**: If trailing profiles are empty ($\eta_p = 0$), Strategy A skips transmissions rooted at empty profiles ($D(\delta_r) = 0$), whereas Strategy B keeps phantom-padded transmissions active whenever $I^+(\bar{\delta}_c, \mathcal{E}_r^m) = 1$, which can reduce Strategy B's DoF below Strategy A's.
  2. **Strategy B profile-count feasibility ($Q_B \le P$)**: Strategy B requires $Q_B = t + \lceil \alpha / \hat{\eta} \rceil \le P$, whereas Strategy A remains feasible for $t + 1 \le Q_A \le t + \lfloor \alpha / \hat{\eta} \rfloor \le P$ even when $Q_B > P$.
  3. **Zero uncached excess ($K_U = 0$) for unnormalized `strategyADoFSlot < strategyBDoFSlot`**: When $K_U > 0$, even with $\eta_p > 0$ for all $p$ and $Q_B \le P$, the unnormalized slot-count ratio $(J_M + J_U)/(N_M + N_U)$ (`strategyBDoFSlot`) underweights CC subpackets relative to UC transmissions by $\nu_1 > 1$ and can fall strictly below `strategyADoFSlot`.
- **Formalized counterexamples and repairs**:
  - `Papers.arxiv_2304_11623.errata_footnote2_strategyB_lt_strategyA_of_empty_profile` (`Optimality.lean`): for $P = 3, t = 1, \hat{\eta} = 3, \alpha = 4, Q_A = 2, Q_B = 3, \eta = (3, 0, 0)$ ($\gcd(t, P) = 1$, $P \le K$, $K_U = 0$, $\eta$ antitone, $Q_B \le P$), `strategyBDoFSlot = 7/3 < 3 = strategyADoFSlot` and `strategyBDoFRate = 7/3 < 3 = strategyADoFRate`.
  - `Papers.arxiv_2304_11623.errata_footnote2_strategyB_infeasible_of_Q_gt_P` (`Optimality.lean`): for uniform $P = 3, t = 1, \hat{\eta} = 2, \alpha = 5, Q_A = 3, \eta = (2, 2, 2)$, Strategy A is feasible ($Q_A \le P$) and achieves `strategyADoFSlot = strategyADoFRate = 6`, whereas Strategy B requires $Q_B = 4 > 3 = P$.
  - `Papers.arxiv_2304_11623.errata_footnote2_slot_lt_of_uc_pos` (`Optimality.lean`): for $P = 5, t = 2, \hat{\eta} = 2, \alpha = 5, Q_A = 3, Q_B = 5, \eta = (3, 2, 2, 2, 2)$ ($\gcd(t, P) = 1$, $P \le K$, $\eta_p > 0$ for all $p$, $Q_B \le P$, $K_U = 1$), `strategyBDoFSlot = 117/37 < 33/8 = strategyADoFSlot` (while under subpacket-rate normalization `strategyADoFRate = 33/8 < 99/19 = strategyBDoFRate`).
  - `Papers.arxiv_2304_11623.strategyA_lt_strategyB_uniform_nonint` and `Papers.arxiv_2304_11623.strategyA_lt_strategyB_nonuniform_nonint` (`Optimality.lean`) establish the sharp strict inequality under both `strategyADoFSlot < strategyBDoFSlot` and `strategyADoFRate < strategyBDoFRate` whenever $Q_B \le P$, $K_U = 0$, and $\eta_p > 0$ for all $p$, yielding $(K/P) \cdot Q_A < (K/P) \cdot (t + \alpha / \hat{\eta})$.

### 5. Minor Derivation and Indexing Notes

- **Appendix A (Eq. (14))**: The inequality $\alpha - 1 \ge Q\beta - 1 - t\beta$ yields the floor bound $Q \le t + \lfloor \alpha/\beta \rfloor$, which implies the stated ceiling bound $Q \le t + \lceil \alpha/\beta \rceil$ of Remark 1; the ceiling bound is recovered as the sharp necessary condition when $Q - 1$ profiles serve $\beta$ users and the $Q$-th serves at least one user (`Basic.lean`: `rem_conditions_full_Q_le`, `rem_conditions_partial_Q_le_iff`).
- **Strategy B circular shift index (Section 3.B, Eq. (8))**: The union index written as $i = 0, \dots, \nu_2$ repeats $i = 0$ and $i = \nu_2$ modulo $\nu_2$; the intended length-$\nu_2$ block uses $i \in \{0, \dots, \nu_2 - 1\}$ (`Fin (nu2 Q t)` in `StrategyBElevation.lean`: `strategyBKShift`).
- **Appendix D.2 per-`(r, c)` multiplicity indexing**: For a user in profile $p \neq r$ positioned at rank $k$ in $\overline{\mathcal{P}}_r$, the per-$c$ count of $(Q-2)$-subsets containing $p$ is $\binom{P-c-2}{Q-3}$ for $c < k$, $\binom{P-k-1}{Q-2}$ for $c = k$, and $0$ for $c > k$; the total over $c$ equals $\binom{P-2}{Q-2} = \sum_{c=1}^{P-Q+1}\binom{P-c-2}{Q-3}$ by Pascal's identity (`StrategyBCounting.lean`: `strategyB_user_count_other`).
