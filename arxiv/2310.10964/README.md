# Spectral-Efficiency and Energy-Efficiency of Variable-Length XP-HARQ (`arXiv:2310.10964v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, lemmas, theorems, analytical derivations,
and optimization subproblems in *Spectral-Efficiency and Energy-Efficiency of Variable-Length
XP-HARQ* (`arXiv:2310.10964v1`).

## Source & Attribution

- **Title**: *Spectral-Efficiency and Energy-Efficiency of Variable-Length XP-HARQ*
- **Author(s)**: Jiahui Feng, Zheng Shi, Yaru Fu, Hong Wang, Guanghua Yang, Shaodan Ma
- **Copyright**: Copyright © 2023 Jiahui Feng, Zheng Shi, Yaru Fu, Hong Wang, Guanghua Yang, Shaodan Ma (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.10964 (`arXiv:2310.10964v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized version**: `arXiv:2310.10964v1` (`variable_length_HARQ.tex`).
- **Mathematical coverage**: Covers all compiled mathematical definitions, lemmas, theorems,
  analytical derivations, and convex-relaxation subproblems in Sections II–IV and Appendices A–D,
  together with analytical non-vacuity verifications on the Section V benchmark configurations
  ($K = 2$ and $K = 3$). Monte Carlo simulation plots in Section V (`Fig. 2`–`Fig. 9`) are
  empirical numerical illustrations outside deductive scope; their analytical expressions and
  parameter regimes are formalized.
- **Namespace & indexing convention**: All declarations live in `namespace Papers.arxiv_2310_10964`.
  Per-round sequences `b N P : ℕ → ℝ` are `0`-indexed in Lean (`b 0, …, b (K - 1)` correspond to
  the paper's $b_1, \dots, b_K$), while the round-count index `k` on cumulative quantities (`pOut`,
  `accumBits`, `accumMutualInfo`, `outageVol`, `asympOutageProb`) matches the paper's $k \in \{0,
  \dots, K\}$ (`pOut b N P σ_sq 0 = 1`). In Theorem 2's backward recursion (`hbar`, `hbarCoeff`),
  `1 ≤ k ≤ K` follows the paper's `1`-based recursion index directly. In Appendix A, Lemma 1
  (`HarqAchievability.lean`), the finite-blocklength Gaussian ensemble error bound
  (`twoRoundEnsembleError_le`) holds for arbitrary blocklengths, and deterministic unit-power code
  existence with arbitrarily small per-message error (`exists_twoRoundHarqCode_maxErrorProb_lt`) is
  stated under the standard Shannon blocklength-scaling regime $L \to \infty$ on strict interior
  rate tuples.

## Module Structure and Source Correspondence

Package modules: [`Papers/arxiv_2310_10964/`](Papers/arxiv_2310_10964/).

| Source section & topic | Mathematical content | Module & main declarations |
| :--- | :--- | :--- |
| Section II (received signal & SNR) & Section III (outage probability) | Rayleigh block-fading channel, received SNR, exponential law & PDF, per-round and accumulated MI, multi-round outage event & probability, prefix-sum decoding failure equivalence (Appendix A) | [`ChannelModel.lean`](Papers/arxiv_2310_10964/ChannelModel.lean): `receivedSignal`, `receivedCodeword`, `roundSNR`, `expMeasure_map_roundSNR`, `exponentialPDFReal_roundSNR`, `roundMutualInfo`, `accumBits`, `outageEvent`, `pOut`, `pOut_eq_setIntegral_exp`, `twoRoundOutage_iff`, `multiRoundOutage_iff_prefixSums`, `outageVol_pos_of_b_zero_pos` |
| Appendix A, Lemma 1 (achievable rate region & packing bound) | Proper complex Gaussian codebook & AWGN channel measures (`TauCeti.Probability.properComplexGaussianMeasure`), unit-power two-round HARQ codes over `receivedCodeword`, differential-entropy joint typicality $A_\varepsilon^{\star N}$, continuous Gaussian Packing Lemma & Chebyshev $E_0$ bound, ensemble error bound, deterministic expurgation | [`HarqAchievability.lean`](Papers/arxiv_2310_10964/HarqAchievability.lean): `TwoRoundHarqCode`, `IsUnitPowerHarqCode`, `twoRoundErrorProb`, `gaussianJointTypicalSet`, `properComplexGaussianMeasure_map_receivedCodeword`, `gaussianJointTypicalSet_packing_le`, `gaussianJointTypicalSet_compl_prob_le`, `gaussianCodebookMeasure`, `twoRoundEnsembleError_le`, `exists_twoRoundHarqCode_maxErrorProb_lt` |
| Section III intro (LTAT & renewal-reward throughput) & Section IV (energy efficiency) | Renewal-reward spectral efficiency & energy efficiency, Abel summation, fixed-length & VL-IR-HARQ reductions, per-cycle random variables (`cycleRoundsRV`, reward, time, energy), cycle-level & slot-level almost-sure SLLN limits | [`RenewalThroughput.lean`](Papers/arxiv_2310_10964/RenewalThroughput.lean): `expectedRewardFromSuc_eq_expectedReward`, `spectralEfficiency`, `spectralEfficiency_const_blocklength`, `spectralEfficiency_vl_ir_harq`, `cycleRoundsRV`, `integral_cycleRewardRV`, `integral_cycleTimeRV`, `ae_tendsto_iid_cycleRatio_spectralEfficiency`, `ae_tendsto_iid_slotRatio_spectralEfficiency` |
| Section III-A (ergodic capacity & asymptotic limits) | Measure-theoretic stopping-round PMF & expectation bridge on `pOut`, Rayleigh ergodic capacity $\bar{C}$, exact Wald stopping-time bound $\mathcal{T}_K \le \bar{C}$, overshoot sandwich & `pOut` squeeze theorem, growing-prefix divergence/ratio limits, bounded-bit achievability of $\bar{C}$ for variable blocklengths | [`ErgodicCapacity.lean`](Papers/arxiv_2310_10964/ErgodicCapacity.lean): `measureReal_cycleRoundsRV_eq_stoppingRoundProb`, `integral_lastSymbols_eq_expectedLastSymbols`, `ergodicCapacity`, `spectralEfficiency_pOut_le_ergodicCapacity`, `expectedTime_mul_ergodicCapacity_sub_expectedLastMutualInfo_le`, `tendsto_spectralEfficiency_pOut_ergodicCapacity`, `exists_vl_xp_harq_tendsto_ergodicCapacity` |
| Section III-B, Theorem 1 & Appendix B (exact outage for $K = 1, 2$) | Closed-form $K = 1, 2$ exact outage probabilities, conditional threshold $\gamma_{\mathrm{th}}$, generalized upper incomplete Fox's $H_{1,1}^{1,1}$, Mellin–Barnes residue series & bounds | [`ExactOutage.lean`](Papers/arxiv_2310_10964/ExactOutage.lean): `pOut_one_closed_form`, `twoRoundGammaTh`, `pOut_two_eq_decomp`, `upperIncompleteFoxH11`, `pOut_two_closed_form_foxH`, `hasSum_upperIncompleteFoxH11_residues`, `upperIncompleteFoxH11_series_approx_le` |
| Section III-B, Theorem 2 & Appendix C (high-SNR asymptotic outage) | High-SNR asymptotic outage for $K = 1, 2$ and general $K \ge 1$, incomplete Gamma limits, Jacobian determinant, recursive sequence $\hbar_{K,k}(x)$ & $c_{k,i}$, Fubini volume bridge | [`AsymptoticOutage.lean`](Papers/arxiv_2310_10964/AsymptoticOutage.lean): `tendsto_pOut_one_div_asympOutageProb_one`, `outageVol_two`, `asympOutageProb_two`, `tendsto_twoRoundOutagePhi_sub_asymp_div_sq`, `det_outageJacobianMatrix`, `hbar_eq_hbarClosedForm`, `outageVol_eq_inv_prod_mul_hbar`, `tendsto_pOut_div_asympOutageProb`, `tendsto_pOut_div_hbarClosedForm` |
| Section III-B, Theorem 3 & Appendix D (outage convexity & SE optimization) | Monotonicity & convexity of $f_K$ and $\tilde{p}_{\mathrm{out},K}$ in $b_r$, punctured volume $f_{K/r}$, general-$K$ first- and second-derivative identities, Dinkelbach & SCA concave SE subproblem | [`OutageConvexity.lean`](Papers/arxiv_2310_10964/OutageConvexity.lean): `monotoneOn_asympOutageProb_update_bits`, `convexOn_asympOutageProb_update_bits`, `puncturedOutageVol`, `hasDerivAt_outageVol_update`, `deriv_deriv_outageVol_update`, `deriv_deriv_outageVol_update_nonneg`, `convex_seCoordFeasibleSet`, `hasDerivAt_seScaRewardSurrogate`, `concaveOn_seScaSubproblemObj` |
| Section IV-A, IV-B & Section V (EE bounds, power allocation, & benchmarks) | Equal-power EE bounds $\eta_K \le \bar{C}(P)/P < \mathbb{E}\{\lvert h_1\rvert^2\}/(\sigma^2 \ln 2)$ & equality iff, strict antitonicity in $P$, $P \to 0^+$ attainability for bounded variable blocklengths, Dinkelbach/SCA EE power subproblem, $K = 2, 3$ benchmarks | [`EnergyEfficiency.lean`](Papers/arxiv_2310_10964/EnergyEfficiency.lean): `energyEfficiency_pOut_const_power_le_ergodicCapacity_div`, `energyEfficiency_pOut_const_power_eq_ergodicCapacity_div_iff`, `energyEfficiency_pOut_const_power_le_channelGain_bound`, `exists_vl_xp_harq_tendsto_ee_bound`, `convex_eeCoordFeasibleSet`, `concaveOn_eeScaSubproblemObj`, `benchmark_twoRound_joint_nonvacuity`, `benchmark_threeRound_joint_nonvacuity` |

## Formalization Notes

Four statement discrepancies in `arXiv:2310.10964v1` (the product subscript
$\prod_{i=0}^{K-k} N_{K-k}$ vs. $\prod_{i=0}^{K-k} N_{K-i}$ in Theorem 2;
$\vee$ vs. $\wedge$ inside the negated second-round decoding condition in Appendix A;
the dependence-omitting upper inequality in Section III-A; and the uniform pre-terminal outage infimum
condition in Section III-A, lines 701–704) are documented with formal counterexamples and repaired
statements below.

Reference source: `variable_length_HARQ.tex` (Jiahui Feng,
Zheng Shi, Yaru Fu, Hong Wang, Guanghua Yang, and Shaodan Ma, *"Spectral-Efficiency and
Energy-Efficiency of Variable-Length XP-HARQ"*, `arXiv:2310.10964v1`).

Only active compiled TeX strictly preceding `\end{document}` (line 1558) is considered below;
`%`-commented lines are excluded from both the formalization and these notes.

### Statement Discrepancies

### 1. Product subscript in the closed-form expansion of $\hbar_{K, k}(x_{k-1})$ (Section III-B, Theorem 2, line 857)

- **Source location**: `variable_length_HARQ.tex`, Section III-B,
  Theorem 2, closed-form expansion of $\hbar_{K, k}(x_{k-1})$ (lines 855–859, specifically
  line 857), in `arXiv:2310.10964v1`.
- **Discrepancy**: Line 857 writes the leading term of $\hbar_{K, k}(x_{k-1})$ as
  $$(-1)^{K - k + 1} \prod_{i=0}^{K - k} N_{K - k}\, x_{k - 1}^{1 / N_k},$$
  where the subscript $K - k$ on $N_{K - k}$ does not vary with the product index $i$ (at $k = K$,
  $N_{K - K} = N_0$ lies outside $\{1, \dots, K\}$, and for $1 \le k < K$ the product evaluates to
  $N_{K - k}^{K - k + 1}$). By contrast, the constant term $c_{k, 0}$ immediately below in line
  868 writes $\prod_{i=0}^{K - k} N_{K - i}$, and the inductive derivation in Appendix C-B
  (line 1434) obtains
  $$(-1)^{K - k + 1} N_k x_{k - 1}^{1 / N_k} \prod_{i=1}^{K - k} N_{K - i + 1}
    = (-1)^{K - k + 1} \left(\prod_{i=0}^{K - k} N_{K - i}\right) x_{k - 1}^{1 / N_k}.$$
  Whenever $1 \le k < K$ and the blocklengths $N_1, \dots, N_K$ are pairwise distinct as assumed
  in Theorem 2 (`line 872`), $N_{K - k}^{K - k + 1}$ and $\prod_{i=0}^{K - k} N_{K - i}$ can
  differ, so the literal line-857 expression (`hbarPrintedClosedForm`) does not equal the
  recursive integral $\hbar_{K, k}(x_{k - 1})$ (`hbar`).
- **Lean counterexamples**:
  - `Papers.arxiv_2310_10964.hbarPrintedClosedForm_sub_hbar` in
    [`AsymptoticOutage.lean`](Papers/arxiv_2310_10964/AsymptoticOutage.lean) establishes the exact difference
    $$\hbar_{K, k}^{\mathrm{printed}}(x) - \hbar_{K, k}(x)
      = (-1)^{K - k + 1} \left(N_{K - k}^{K - k + 1} - \prod_{i=0}^{K - k} N_{K - i}\right)
        x^{1 / N_k}$$
    for all $1 \le k < K$, pairwise distinct positive blocklengths, and $x > 0$.
  - `Papers.arxiv_2310_10964.hbarPrintedClosedForm_two_ne_hbar` and
    `Papers.arxiv_2310_10964.hbarPrintedClosedForm_three_ne_hbar` in
    [`AsymptoticOutage.lean`](Papers/arxiv_2310_10964/AsymptoticOutage.lean) instantiate this on the Section V benchmark
    blocklengths $(N_1, N_2) = (100, 200)$ ($K = 2, k = 1, x_0 = 1$) and
    $(N_1, N_2, N_3) = (100, 200, 250)$ ($K = 3, k = 1, x_0 = 1$), where
    $\hbar_{K, 1}^{\mathrm{printed}}(1) - \hbar_{K, 1}(1)$ equals $-10{,}000$ and $-3{,}000{,}000$,
    respectively, for any bit allocation $\mathbf{b}$.
- **Repaired formalization**: `Papers.arxiv_2310_10964.hbarClosedForm` and
  `Papers.arxiv_2310_10964.hbar_eq_hbarClosedForm` in
  [`AsymptoticOutage.lean`](Papers/arxiv_2310_10964/AsymptoticOutage.lean) use the product $\prod_{i=0}^{K - k} N_{K - i}$
  from lines 868 and 1434 and prove equality with the recursive integral $\hbar_{K, k}(x)$ for all
  $1 \le k \le K$ and $x > 0$, yielding the general-$K$ high-SNR asymptotic ratio limit
  `Papers.arxiv_2310_10964.tendsto_pOut_div_hbarClosedForm`.

### 2. Connective inside the negated second-round decoding condition (Appendix A, line 1244)

- **Source location**: `variable_length_HARQ.tex`, Appendix A (two-round outage equivalence,
  lines 1243–1247, specifically line 1244), in `arXiv:2310.10964v1`.
- **Discrepancy**: Line 1244 writes the two-round decoding failure event as
  $$I(\mathbf{x}_1; \mathbf{y}_1) < b_1 \;\wedge\;
    \overline{\bigl(I(\mathbf{x}_2; \mathbf{y}_2) \ge b_2 \;\vee\;
      (I(\mathbf{x}_1; \mathbf{y}_1) + I(\mathbf{x}_2; \mathbf{y}_2) \ge b_1 + b_2)\bigr)},$$
  and equates it in line 1245 to
  $$I(\mathbf{x}_1; \mathbf{y}_1) < b_1 \;\wedge\;
    \bigl(I(\mathbf{x}_1; \mathbf{y}_1) + I(\mathbf{x}_2; \mathbf{y}_2) < b_1 + b_2\bigr).$$
  By Lemma 1 (lines 1193–1202), successful joint-typicality decoding in
  the second round requires the conjunction
  $I(\mathbf{x}_2; \mathbf{y}_2) \ge b_2 \;\wedge\;
  I(\mathbf{x}_1; \mathbf{y}_1) + I(\mathbf{x}_2; \mathbf{y}_2) \ge b_1 + b_2$. With the printed
  disjunction $\vee$ inside the negation, De Morgan's law yields the extra condition
  $I(\mathbf{x}_2; \mathbf{y}_2) < b_2$, which does not match line 1245 whenever
  $I_1 < b_1$, $I_2 \ge b_2$, and $I_1 + I_2 < b_1 + b_2$.
- **Lean counterexample**: `Papers.arxiv_2310_10964.twoRoundOutage_printed_or_counterexample` in
  [`ChannelModel.lean`](Papers/arxiv_2310_10964/ChannelModel.lean) exhibits positive bit counts $b_1 = 4, b_2 = 1$ and
  realizable per-round mutual informations $I_1 = 1 = \mathrm{roundMutualInfo}(1, 1)$ and
  $I_2 = 2 = \mathrm{roundMutualInfo}(1, 3)$ ($N_1 = N_2 = 1$, $\gamma_1 = 1, \gamma_2 = 3$) for
  which line 1244 (with $\vee$) is false while line 1245 is true.
- **Repaired formalization**: `Papers.arxiv_2310_10964.twoRoundOutage_iff` and
  `Papers.arxiv_2310_10964.twoRoundOutage_iff_not_achievableRate` in
  [`ChannelModel.lean`](Papers/arxiv_2310_10964/ChannelModel.lean) replace $\vee$ by $\wedge$ inside the negated
  second-round achievability condition (consistent with Lemma 1) and prove the equivalence with
  $I_1 < b_1 \wedge I_1 + I_2 < b_1 + b_2$, generalized to arbitrary $K$ in
  `Papers.arxiv_2310_10964.multiRoundOutage_iff_prefixSums`.

### 3. Dependence-omitting strict lower bound in Section III-A (Eqs. (13a), (14a), and (15), lines 649–671)

- **Source location**: `variable_length_HARQ.tex`, Section III-A, Eqs. (13a) (line 653), (14a)
  (line 661), and the upper inequality of Eq. (15) (line 669), in `arXiv:2310.10964v1`.
- **Discrepancy**: At line 649, after assuming equal power $P_1 = \dots = P_K = P$ and
  $p_{\mathrm{out}, K} \to 0$, the derivation explicitly drops the statistical dependence between
  the per-symbol SNRs $x_l$ and the stopping round $\mathcal{K}$ to write
  $$(\mathbb{E}\{T\} - \mathbb{E}\{N_{\mathcal{K}}\})\bar{C}
    < \mathbb{E}\{\mathcal{R}\} - \mathbb{E}\{b_{\mathcal{K}}\}
    \quad\text{and}\quad
    \bar{C} < \mathcal{T}_K \left(1 - \frac{\mathbb{E}\{b_{\mathcal{K}}\}}{\mathbb{E}\{\mathcal{R}\}}\right)
      \left(1 - \frac{\mathbb{E}\{N_{\mathcal{K}}\}}{\mathbb{E}\{T\}}\right)^{-1}.$$
  While the companion upper bound $\mathcal{T}_K \le \bar{C}$ (Eq. (14b) and the lower inequality of
  Eq. (15)) holds unconditionally because `{K ≥ k}` depends only on rounds $< k$ (stopping-time
  independence), $\mathcal{K} - 1$ is not a stopping time: the exact Wald identity retains the
  terminal-round mutual information $\mathbb{E}\{I_{\mathcal{K}}\}$ (which is conditioned on
  decoding success at round $\mathcal{K}$ and need not equal
  $\bar{C}\mathbb{E}\{N_{\mathcal{K}}\}$), so both strict inequalities above can fail on the
  Rayleigh channel even as $p_{\mathrm{out}, K} \to 0$.
- **Lean counterexample**:
  `Papers.arxiv_2310_10964.heuristic_ergodic_lower_and_eac_upper_counterexample` in
  [`ErgodicCapacity.lean`](Papers/arxiv_2310_10964/ErgodicCapacity.lean) shows that for equal blocklengths $N_k = 1$,
  equal power $P_k = 1$, $\sigma^2 = 1$, and constant positive bit rate $b_k = 1/10 < \bar{C}(1, 1)$,
  $p_{\mathrm{out}, K} \to 0$ as $K \to \infty$, yet for every $K \ge 2$ both Eq. (14a) and the
  upper inequality of Eq. (15) fail strictly on `pOut` and `ergodicCapacity`.
- **Repaired formalization**: In [`ErgodicCapacity.lean`](Papers/arxiv_2310_10964/ErgodicCapacity.lean),
  `Papers.arxiv_2310_10964.spectralEfficiency_pOut_le_ergodicCapacity` proves the exact upper
  bound $\mathcal{T}_K \le \bar{C}$ unconditionally for every finite $K$, while
  `Papers.arxiv_2310_10964.expectedTime_mul_ergodicCapacity_sub_expectedLastMutualInfo_le`,
  `Papers.arxiv_2310_10964.expectedLastMutualInfo_le_sqrt_expectedTime`, and
  `Papers.arxiv_2310_10964.tendsto_spectralEfficiency_pOut_ergodicCapacity` retain the exact
  terminal-round mutual information $\mathbb{E}\{I_{\mathcal{K}}\}$ and terminal outage term
  $p_{\mathrm{out}, K} b_K^\Sigma$, bound $\mathbb{E}\{I_{\mathcal{K}}\} = O(\sqrt{\mathbb{E}\{T\}})$
  for bounded blocklengths, and establish the squeeze limit $\mathcal{T}_{K_n} \to \bar{C}$ directly
  on `pOut`.

### 4. Simultaneous uniform pre-terminal outage infimum and vanishing terminal outage (Section III-A, lines 701–704)

- **Source location**: `variable_length_HARQ.tex`, Section III-A
  (`lines 701–704`), in `arXiv:2310.10964v1`.
- **Discrepancy**: Lines 701–704 propose ensuring $\mathbb{E}\{T\} \to \infty$ and
  $\mathbb{E}\{\mathcal{R}\} \to \infty$ with bounded positive per-round bit counts $b_1, \dots, b_K$
  by setting $\sup_{K > 0} \inf_{k \le K - 1} p_{\mathrm{out}, k} > 0$ together with
  $p_{\mathrm{out}, K} \to 0$ as $K \to \infty$. On the i.i.d. Rayleigh block-fading channel with
  equal power $P > 0$, $\sigma^2 > 0$, $b_k \ge b_{\min} > 0$, and $0 < N_k \le N_{\max}$,
  independence of round $K$'s channel gain implies
  $$p_{\mathrm{out}, K} \ge p_{\mathrm{out}, K - 1}
    \Bigl(1 - \exp\bigl(-(2^{b_{\min}/N_{\max}} - 1)\sigma^2 / P\bigr)\Bigr),$$
  so $p_{\mathrm{out}, K} \to 0$ forces $p_{\mathrm{out}, K - 1} \to 0$ and precludes any uniform
  positive lower bound $p_{\mathrm{out}, k} \ge c > 0$ across all $k \le K - 1$.
- **Lean counterexample**: `Papers.arxiv_2310_10964.pOut_succ_ge_mul` and
  `Papers.arxiv_2310_10964.not_uniform_preterminal_pOut_lowerBound_and_tendsto_zero` in
  [`ErgodicCapacity.lean`](Papers/arxiv_2310_10964/ErgodicCapacity.lean) prove the one-step product-measure lower bound on
  `pOut` and establish that $\forall K \ge 1, \forall k < K, p_{\mathrm{out}}(b_K, N_K, k) \ge c > 0$
  and $p_{\mathrm{out}}(b_K, N_K, K) \to 0$ are mutually incompatible whenever
  $b_{K, K - 1} \ge b_{\min} > 0$ and $0 < N_{K, K - 1} \le N_{\max}$.
- **Repaired formalization**: Replacing $k < K$ by a growing prefix $k < M_K$ with $M_K \le K$ and
  $M_K \to \infty$ suffices for $\mathbb{E}\{T\} \to \infty$, $\mathbb{E}\{\mathcal{R}\} \to \infty$,
  and vanishing last-round ratios (`tendsto_expectedTime_pOut_atTop_of_prefix_lowerBound`,
  `tendsto_expectedReward_pOut_atTop_of_prefix_lowerBound`,
  `tendsto_lastSymbols_div_expectedTime_pOut_zero`,
  `tendsto_lastBits_div_expectedReward_pOut_zero`), and
  `Papers.arxiv_2310_10964.exists_vl_xp_harq_tendsto_ergodicCapacity` constructs an explicit
  uniformly bounded positive bit schedule ($0 < b_{\min} \le b_{n, k} \le b_{\max}$) for any bounded
  variable blocklength sequence $0 < N_{\min} \le N_k \le N_{\max}$ satisfying $p_{\mathrm{out}, k} \ge 1/2$
  for $k < M_n \to \infty$, $p_{\mathrm{out}, K_n} \to 0$, vanishing last-round ratios, and
  $\mathcal{T}_{K_n} \to \bar{C}$.
