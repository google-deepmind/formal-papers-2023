# Bit-Interleaved Multiple Access: Improved Fairness, Reliability, and Latency for Massive IoT Networks (`arXiv:2304.05599v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ferdi Kara, Hakan Kaya, Halim Yanikomeroglu, Benjamin K. Ng, and
Chan-Tong Lam, *"Bit-Interleaved Multiple Access: Improved Fairness, Reliability, and Latency for
Massive IoT Networks"* (`arXiv:2304.05599v1`, https://arxiv.org/abs/2304.05599). All Theorems 1–3,
Propositions 1–5, Corollaries 1–2, Remarks 2, 3, and 5, and Appendices A–D are formalized under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`); the unconditional sum-rate
and universal fairness dominance claims in Section V-B Remark 1 and Section V-C Remark 4 are
formally disproved on valid system parameters (see `## Formalization Notes`).

## Source & Attribution

- **Title**: *Bit-Interleaved Multiple Access: Improved Fairness, Reliability, and Latency for Massive IoT Networks*
- **Author(s)**: Ferdi Kara, Hakan Kaya, Halim Yanikomeroglu, Chan-Tong Lam, Ben K. Ng
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2304.05599 (`arXiv:2304.05599v1`); arXiv cs.IT (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Summary

This formalization covers all analytical definitions, theorems, propositions, corollaries,
derivations, and asymptotic claims in `main.tex` (`arXiv:2304.05599v1`):

- **System & Channel Models (Section II, Fig. 1, Fig. 16):** Conventional NOMA superposition
  coding, maximum-likelihood (ML) and downward successive interference cancellation (SIC) receivers,
  conventional NOMA SINR, BIMA bitwise multiaccess interleaving/deinterleaving over a single IQ
  constellation, BIMA SNR, and Instantaneous / Statistical Channel Ordering (ICO / SCO).
- **Finite-Alphabet Power Allocation (Section II-A, Theorem 1, Appendix A, Table I, Remark 2):**
  Unit-average-energy square $M$-QAM constellation geometry, Voronoi open-box ML detectability,
  necessity and sufficiency of the finite-alphabet power allocation constraint
  `ValidPowerAllocation`, verification of the proposed three-user $4$-QAM allocation vs. the
  Shannon benchmark, and exponential $O(M^{-(L-1)})$ decay of the weakest-device power coefficient
  in conventional NOMA contrasted with unconstrained single-stage ML detection in BIMA.
- **Performance Analysis (Section III, Theorems 2–3, Appendices B–D):** Complex AWGN Shannon
  capacity (converse and achievability via Kullback–Leibler divergence), per-device BIMA achievable
  rate, Rayleigh order-statistic densities and CDFs, closed-form ICO and SCO ergodic capacities and
  outage probabilities, exact Gray-coded $4$-QAM ML bit error probability and general $2k$-PAM
  nearest-neighbor averaging, Craig's trigonometric representation of the Gaussian $Q$-function,
  ICO/SCO moment-generating functions and closed-form average BERs, and conventional NOMA benchmark
  KPIs.
- **Fairness & Receiver Complexity (Section IV, Propositions 1–5, Corollaries 1–2; Section VI, Table III):**
  Jain's fairness index and the proportional fairness index across ergodic capacity, outage
  probability, and BER, SNR monotonicity and similarity/divergence limits, and exact ML/SIC
  operation counts.
- **High-SNR Asymptotics & Fairness Limits (Section V, Remarks 1, 3, 4, 5):** High-SNR divergence of
  BIMA ergodic capacity vs. the conventional NOMA interference ceiling, BIMA outage and BER
  diversity orders ($L - i$ under ICO and $1$ under SCO) vs. zero diversity order on conventional
  NOMA outage-ceiling branches, and high-SNR limits of $\mathsf{JFI}_{\mathsf{v}}^{\mathsf{BIMA}}$
  and $\mathsf{PFI}_{\mathsf{v}}^{\mathsf{BIMA}}$ ($\mathsf{v} \in \{\mathsf{EC}, \mathsf{OP}, \mathsf{BER}\}$)
  contrasted with conventional NOMA asymptotic unfairness.

Empirical Monte Carlo plots (Figs. 2–15) and MATLAB Communications Toolbox wall-clock latency
measurements (Table IV) are numerical simulation artifacts rather than analytical theorems.
Devices are indexed 0-based by `i : Fin L` (corresponding to paper index $i_{\mathrm{paper}} = i.1 + 1 \in \{1, \dots, L\}$).

## Formalization Notes

The following minor typographical discrepancies and counterexample-refuted simulation-section
remarks in `main.tex` (`arXiv:2304.05599v1`) were verified with concrete separation witnesses
and formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`; see
`Papers.arxiv_2304_05599.validPowerAllocation_three_qpsk_proposed` for non-vacuity of the standing
NOMA hypotheses):

1. **Omitted square root in conditional BER (Theorem 3, Eq. (24), `main.tex:749-756`):**
   Eq. (24) prints $\mathrm{Q}(3\rho\gamma_i / (M_{bw} - 1))$ without the square root inside
   $\mathrm{Q}(\cdot)$, whereas applying Craig's identity in Eqs. (26), (28), and (30)
   (`main.tex:769-770, 791-792, 802-803`) with $g = \frac{3\rho}{2(M_{bw}-1)}$ uses
   $\mathrm{Q}(\sqrt{3\rho\gamma_i / (M_{bw} - 1)})$. Verified by
   `Papers.arxiv_2304_05599.qpsk_exact_condBER_eq_bimaCondBER`, pointwise separation witness
   `Papers.arxiv_2304_05599.bimaCondBERPrinted_ne_exact`, integrated Rayleigh separation witness
   `Papers.arxiv_2304_05599.errata_integral_bimaCondBERPrinted_ne_bimaAvgBER`, and downstream
   theorems `Papers.arxiv_2304_05599.bimaAvgBER_eq_mgf_integral`,
   `Papers.arxiv_2304_05599.bimaAvgBER_ico_eq`, and `Papers.arxiv_2304_05599.bimaAvgBER_sco_eq`.
2. **Sign and variance factors in intermediate MGF formulas (Eqs. (27), (29), (D.3), `main.tex:778-779, 798, 1420`):**
   Appendix D Eq. (D.3) prints $(p + i + s\sigma^2)^{-1}$ instead of $(p + i - s\sigma^2)^{-1}$
   (carrying into Eq. (27) with $-g\sigma^2/\sin^2\theta$ instead of $+g\sigma^2/\sin^2\theta$),
   and Eq. (29) prints $\mathcal{M}_{\gamma_i}(s) = (1 + s)^{-1}$ instead of $(1 - s\sigma_i^2)^{-1}$,
   whereas Eqs. (28) and (30) use the exact MGFs. Verified by
   `Papers.arxiv_2304_05599.mgf_icoGainMeasure_eq`,
   `Papers.arxiv_2304_05599.bimaAvgBER_ico_eq_integral`,
   `Papers.arxiv_2304_05599.mgf_scoGainMeasure_eq`, and separation witnesses
   `Papers.arxiv_2304_05599.errata_mgf_ico_printed_ne` and
   `Papers.arxiv_2304_05599.errata_mgf_sco_printed_ne`.
3. **Spurious $\gamma_i$ factor and missing ceiling branch in conventional NOMA outage (Eq. (34), `main.tex:830`):**
   Eq. (34) retains $\gamma_i$ inside the scalar CDF argument and omits the ceiling branch
   $\alpha_i \le \eta_i I_i$ (where `convOutageProb = 1`). Repaired in
   `Papers.arxiv_2304_05599.convOutageProb_eq` and separated on the Table I valid 3-user 16-QAM
   power allocation in `Papers.arxiv_2304_05599.convOutageProb_eq34_counterexample`.
4. **Swapped $\nu_\lambda$ and $\varsigma_\lambda$ parameters in two-user 4-QAM conventional NOMA BER (`main.tex:838`):**
   The probability weights $\nu_\lambda$ and squared-distance coefficients $\varsigma_\lambda$ are
   interchanged in the prose for both users 1 and 2. Formalized in
   `Papers.arxiv_2304_05599.convCondBER_two_qpsk_user1_exact` and
   `Papers.arxiv_2304_05599.convCondBER_two_qpsk_user2_exact`, and separated in
   `Papers.arxiv_2304_05599.errata_convCondBER_two_qpsk_printed_ne`.
5. **Omitted $1/L$ normalization factor in modified Jain fairness indices (Propositions 1–2, Eqs. (38)–(39), `main.tex:875, 885`):**
   Eqs. (38)–(39) omit the $1/L$ factor present in Eq. (37) (`main.tex:868`), which causes the
   unnormalized ratio to equal $L > 1$ for identical users when $L \ge 2$. Formalized with the
   $1/L$ normalization (`jainFairnessOP`, `jainFairnessBER`, `jainFairnessOP_le_one`,
   `jainFairnessBER_le_one`, `tendsto_jainFairnessOP_bima_ico_one`,
   `tendsto_jainFairnessBER_bima_ico_one`) and separated via
   `Papers.arxiv_2304_05599.unnormalizedJainOP_gt_one` and
   `Papers.arxiv_2304_05599.unnormalizedJainBER_gt_one`.
6. **Exponential integral sign (`main.tex:709`) and Table III `(4, 4)` arithmetic (`main.tex:1274`):**
   Inline text at `main.tex:709` omits the leading minus sign in
   $\mathrm{Ei}(-x) = -\int_x^\infty \frac{e^{-t}}{t}\,dt$ ($x > 0$), formalized in
   `Papers.arxiv_2304_05599.cauchyExpIntegral_neg_eq_neg_integral_Ioi`; Table III row `(4, 4)`
   prints BIMA complexities $(768, 3072)$ where Eqs. (44)–(45) (`main.tex:1244, 1248`) give
   $(4 \cdot 4^4, 4 \cdot 4 \cdot 4^4) = (1024, 4096)$, verified in
   `Papers.arxiv_2304_05599.errata_table3_L4_M4`.
7. **Unconditional sum-rate dominance inequality (Section V-B Remark 1, `main.tex:1058-1060`):**
   The inequality $C_{\mathrm{sum}}^{\mathrm{BIMA}} \ge C_{\mathrm{sum}}^{(\mathrm{conv})}$ does not
   hold unconditionally across all valid power allocations and statistical channel orderings;
   disproved under standard Lean axioms in
   `Papers.arxiv_2304_05599.remark1_conv_sum_rate_gt_bima_counterexample` at $L = 2$,
   $M = (4, 4)$, valid power allocation $\alpha = (1/5, 4/5)$, Rayleigh SCO variances
   $\sigma_0^2 = 10000 > \sigma_1^2 = 1$, $\delta = 0$, and $\rho = 1$.
8. **Universal finite-SNR fairness dominance inequalities (Section V-C Remark 4, `main.tex:1169-1171`):**
   The strict fairness inequalities $\mathsf{JFI}_{\mathsf{v}}^{\mathrm{BIMA}} >
   \mathsf{JFI}_{\mathsf{v}}^{(\mathrm{conv})}$ and $\mathsf{PFI}_{\mathsf{v}}^{\mathrm{BIMA}} >
   \mathsf{PFI}_{\mathsf{v}}^{(\mathrm{conv})}$ fail at finite SNR in both ergodic-capacity ICO
   and outage-probability SCO regimes; disproved under standard Lean axioms in
   `Papers.arxiv_2304_05599.errata_remark4_ico_ec_fairness_counterexample` (ICO ergodic capacity
   for $L = 2, M = (4, 4), \alpha = (1/5, 4/5)$) and
   `Papers.arxiv_2304_05599.errata_remark4_sco_op_pfi_counterexample` (SCO outage proportional
   fairness for $L = 2, M = (4, 4), \alpha = (1/5, 4/5), \sigma^2 = (3, 1), R_{\mathrm{target}} = (1, 1), \rho = 1$).

Downstream results not formalized (depend on Remark 1 / Remark 4): None — all Theorems 1–3,
Propositions 1–5, Corollaries 1–2, Remarks 2, 3, and 5, and Appendices A–D are formalized in full.

## Module Map

- `Papers/arxiv_2304_05599/` — Root umbrella re-exporting all formalization modules.
- `Papers/arxiv_2304_05599/Defs.lean` — Core system, $M$-QAM constellation, NOMA SIC, BIMA bit
  interleaving, channel gain measure, KPI, fairness, and complexity definitions.
- `Papers/arxiv_2304_05599/PowerAllocation.lean` — Square $M$-QAM geometry, Voronoi detectability,
  SIC recursion, Theorem 1 & Appendix A power allocation constraint, Table I checks, and Remark 2
  exponential power decay.
- `Papers/arxiv_2304_05599/CapacityOutage.lean` — Complex AWGN capacity (Theorem 2), Rayleigh
  order statistics (Appendices B–C), closed-form ICO/SCO ergodic capacities and outage
  probabilities, and repaired conventional NOMA outage formula (Eq. (34)).
- `Papers/arxiv_2304_05599/BitErrorRate.lean` — Gray-coded $4$-QAM ML BER and $2k$-PAM error
  averaging (Theorem 3), Craig's integral, ICO/SCO MGFs and average BERs (Appendix D), and
  two-user $4$-QAM conventional NOMA BER analysis.
- `Papers/arxiv_2304_05599/FairnessComplexity.lean` — Jain and proportional fairness indices
  (Propositions 1–5, Corollaries 1–2) and ML/SIC receiver complexity formulas (Section VI, Table III).
- `Papers/arxiv_2304_05599/HighSNRAsymptotics.lean` — High-SNR capacity divergence vs. interference
  ceiling (Remark 1), outage and BER diversity orders (Remark 3), and finite-SNR counterexamples to
  universal fairness dominance (Remark 4).
- `Papers/arxiv_2304_05599/AsymptoticFairness.lean` — High-SNR limits of BIMA Jain and proportional
  fairness indices and asymptotic unfairness of conventional NOMA (Remark 5).
