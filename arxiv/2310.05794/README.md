# Computation-Limited Signals: A Channel Capacity Regime Constrained by Computational Complexity

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Saulo Queiroz, João P. Vilela, and Edmundo Monteiro**, *Computation-Limited Signals: A Channel Capacity Regime Constrained by Computational Complexity* (`arXiv:2310.05794v3`).

## Formalization Notes

- **Title**: *Computation-Limited Signals: A Channel Capacity Regime Constrained by Computational Complexity*
- **Authors**: Saulo Queiroz, João P. Vilela, and Edmundo Monteiro
- **Version**: `arXiv:2310.05794v3`

None.

## Source & Attribution

- **Title**: *Computation-Limited Signals: A Channel Capacity Regime Constrained by Computational Complexity*
- **Author(s)**: Saulo Queiroz, João P. Vilela, and Edmundo Monteiro
- **Copyright**: Copyright © 2023 Saulo Queiroz, João P. Vilela, and Edmundo Monteiro (retained under the Creative Commons Attribution 4.0 International license)
- **Source**: https://arxiv.org/abs/2310.05794 (`arXiv:2310.05794v3`, submitted 2023-10-09, revised 2024-03-25; published in *IEEE Communications Letters*, 2024, DOI: `10.1109/LCOMM.2024.3417711`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`, https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original work is licensed without warranties of any kind, as set forth in Section 5 of the Creative Commons Attribution 4.0 International Public License (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2310_05794/` and `Papers/arxiv_2310_05794/*.lean`) and companion documentation (`Papers/arxiv_2310_05794/README.md`) constitute an AI-generated mathematical formalization adapted from `arXiv:2310.05794v3`. All mathematical definitions, equations, case studies, lemmas, and theorems have been translated and formalized in Lean 4. No endorsement by, or affiliation with, the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, equations, case studies, lemmas, and theorems of `arXiv:2310.05794v3` (Sections II through V) in namespace `Papers.arxiv_2310_05794`, proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Section II (Background and Rationale)**:
  - Limit-based asymptotic growth relations $f = \Theta(g)$, $f = o(g)$, $f = \omega(g)$, $f = O(g)$, and $f = \Omega(g)$ (`Eqs. (1)–(3)`), their symmetry, reflexivity, transitivity, mutual exclusivity, trichotomy under ratio-limit existence, and full `↔` equivalences with Mathlib's `Asymptotics` predicates (`IsBigO`, `IsLittleO`, `IsTheta`).
  - Classical Shannon AWGN channel capacity $C = W \log_2(1 + \mathsf{SNR})$ and $\mathsf{SNR} = \mathcal{P}/(W N_0)$ (`Eqs. (4)–(5)`), bridged directly to `PaperLib.InformationTheory.GaussianChannel` (`InformationTheory.complexAWGNCapacityBits`, mutual-information converse, and Gaussian attainment), classic symbol data rate $R = B(W)/T_{\mathrm{sym}}$ (`Eq. (6)`), and spectral efficiency $SE = R/W$ (`Eq. (7)`).
  - Power-Limited Regime (PLR) bound $\log_2(1 + \mathsf{SNR}) \le \mathsf{SNR} \log_2 e$ and infinite-bandwidth capacity limit $\lim_{W \to \infty} C(\mathcal{P}, W, N_0) = (\mathcal{P}/N_0) \log_2 e$, Bandwidth-Limited Regime (BLR) logarithmic asymptotics and BLR-to-PLR transition as $W$ increases at fixed power, and the fixed-SNR scaling regime $\mathsf{SNR} = c_0 > 0$ where $C(W) = \Theta(W) \to \infty$.
  - Time-complexity-constrained data rate $R_{\mathrm{comp}}(W) = B(W)/(t T(W) + T_{\mathrm{sym}}(W))$ (`Eq. (8)`, formalized for both constant and bounded-function symbol duration $T_{\mathrm{sym}}$), its asymptotic equivalence $R_{\mathrm{comp}}(W) = \Theta(B(W)/T(W))$ as $T(W) \to \infty$, its divergence $\lim_{W \to \infty} R_{\mathrm{comp}}(W) = \infty$ when $B(W) = \omega(T(W))$, and its vanishing limit $\lim_{W \to \infty} R_{\mathrm{comp}}(W) = 0$ when $B(W) = o(T(W))$.
- **Section III (Fundamentals of Spectro-Computational Complexity)**:
  - Baseband processing runtime $T_{\mathrm{comp}}(W) = T(W)/\mathcal{I}$ (`Eq. (9)`), algorithmic throughput $A(W) = B(W)/T_{\mathrm{comp}}(W) = \mathcal{I} B(W)/T(W)$ (`Eq. (10)`), spectro-computational (SC) throughput $SC_R(W) = B(W)/(T(W)/\mathcal{I} + T_{\mathrm{sym}}(W))$ (`Eq. (11)`), hardware-normalized reduction $A(W) = SC_R(W) = B(W)/T(W)$ at $\mathcal{I} = 1$ and $T_{\mathrm{sym}} = 0$ (`Eq. (12)`), and SC efficiency $SC_{SE}(W) = SC_R(W)/W$ (`Eq. (13)`).
  - Strict rate hierarchy $SC_R(W) < R(W) < C(W, \mathsf{SNR})$ (Fig. 1), exact coincidence $R_{\mathrm{comp}}(W) = SC_R(W)$ at $t = \mathcal{I}^{-1}$, and asymptotic interchangeability $SC_R(W) \sim A(W) = \Theta(B(W)/T(W))$ as $T(W) \to \infty$.
- **Section IV (Computation-Limited Signals)**:
  - SC algorithmic capacity $SC_C(W) = B_{\max}(W)/\mathcal{L}(W)$ (`Eq. (14)`), pointwise and asymptotic upper-bound relations $SC_R(W) = O(SC_C(W))$ (`Eq. (15)`, for both normalized and unnormalized SC throughput in Mathlib's `IsBigO` and limit-based `IsLimitBigO`), and fixed-SNR maximum bit growth $B_{\max}(W) = \Theta(C) = c W$ (`Eq. (16)`).
  - **Lemma 1 (Condition of Scalability, `Eq. (17)`)**: Under the asymptotic ratio-limit hypothesis (and under fixed-SNR Shannon feasibility with $T(W) = \omega(W)$), normalized and unnormalized SC throughput nullify as $W \to \infty$ if and only if $B(W) \neq \Omega(T(W))$.
  - **Definition 1 (Comp-Limited Signal Regime)**: A waveform is computation-limited (`IsCompLimited`) if $\lim_{W \to \infty} SC_C(W) = 0$, implying that every compliant fixed-rate processor experiences vanishing throughput ($\lim_{W \to \infty} SC_R(W) = 0$) and that sustaining a positive throughput floor requires the processor instruction rate to diverge ($\mathcal{I}(W) \to \infty$).
- **Section V (Examples)**:
  - **Subsection V-A (Common Parameters)**: $N$-subcarrier OFDM bandwidth $W = N \Delta f$, symbol duration $T_{\mathrm{sym}} = 1/\Delta f$, $\log_2 M$ bits per subcarrier, frame bits $N \log_2 M$, and DFT complexity $T_{\mathrm{DFT}}(N) = N \log_2 N$, bridged directly to `PaperLib.NumericalAnalysis.FastFourier.Basic` (`Fourier.cooleyTukeyFFT1D_eq_dft1D`, `Fourier.cooleyTukeyFFT1DOps = (3/2) * T_DFT(2^L)`).
  - **Subsection V-B (A Fairer Wi-Fi Data Rate Comparison, Fig. 2)**: Comparison of 64-subcarrier IEEE 802.11a and 512-subcarrier IEEE 802.11ac at $T_{\mathrm{sym}} = 3.2\ \mu\mathrm{s}$, verifying the $8\times$ classic data rate ratio ($160$ vs. $20$ bits/$\mu$s), the $12\times$ DFT complexity ratio ($4608$ vs. $384$ instructions) and exact Cooley–Tukey FFT operation ratio ($6912 / 576 = 12$), minimum real-time instruction rates $\mathcal{I}_{512} = 1440$ and $\mathcal{I}_{64} = 120$ instructions/$\mu$s, and equitable SC throughput comparison at $\mathcal{I} = 1440$ instructions/$\mu$s ($SC_R(512) = 80$ bits/$\mu$s, $SC_R(64) = 240/13 \approx 18.46$ bits/$\mu$s, and gain $SC_R(512)/SC_R(64) = 13/3 \approx 4.3$).
  - **Subsection V-C (Is OFDM a Comp-Limited Signal? — Theorem 1)**: Maximum uncoded OFDM frame bits $B_{\max\text{-OFDM}}(N) = c N$, dominance of $T_{\mathrm{DFT}}(N)$ in total uncoded OFDM complexity $T_{\mathrm{OFDM}}(N) = T_{\mathrm{DFT}}(N) + T_{\mathrm{aux}}(N)$ when auxiliary stages are $O(N)$, OFDM SC capacity in both reduced (`ofdmScCapacity`) and full-complexity (`ofdmTotalScCapacity`) models, **Theorem 1** (uncoded OFDM is comp-limited under $\mathcal{L}_{\mathrm{DFT}}(N) = \Omega(N \log_2 N)$, is not comp-limited under a linear $\Theta(N)$ lower bound, and is comp-limited if and only if the $N$-point DFT lower bound is not linear $\Theta(N)$ / $O(N)$, both with and without $O(N)$ auxiliary complexity retained), and `ofdm_intended_domain_nonvacuity` checking joint satisfiability on concrete IEEE 802.11 and Cooley–Tukey FFT parameters.

## Module Structure & Source Correspondence

| Module | Paper Section(s) | Key Formalized Contents (`Papers.arxiv_2310_05794`) |
|:--- |:--- |:--- |
| `Papers/arxiv_2310_05794/Asymptotics.lean` | Section II-A (`\label{subsec:asymptotic}`, `Eqs. (1)–(3)`) & Section II-B (`\label{subsec:rationale}`, `Eqs. (4)–(8)`) | `IsLimitTheta`, `IsLimitLittleO`, `IsLimitLittleOmega`, `IsLimitBigO`, `IsLimitBigOmega`, `HasAsymptoticRatioLimit`, `awgnCapacity`, `awgnSnr`, `awgnChannelCapacity`, `awgnChannelCapacity_eq_complexAWGNCapacityBits`, `classicDataRate`, `spectralEfficiency`, `compDataRate`, `compDataRateFun`, PLR/BLR/fixed-SNR and $R_{\mathrm{comp}}$ limit theorems |
| `Papers/arxiv_2310_05794/Throughput.lean` | Section III (`\label{subsec:scanalysis}`, `Fig. 1`, `Eqs. (9)–(13)`) & Section II–III bridges | `compTime`, `algThroughput`, `scThroughput`, `scThroughputFun`, `normScThroughput`, `scEfficiency`, `eq_sc_normalized`, `scThroughput_lt_classicDataRate_lt_awgnCapacity`, `compDataRateFun_inv_eq_scThroughputFun`, `isEquivalent_scThroughputFun_algThroughput`, `isLimitTheta_scThroughputFun_normScThroughput` |
| `Papers/arxiv_2310_05794/CompLimited.lean` | Section IV-A (`\label{subsec:algcapacity}`, `Eqs. (14)–(16)`) & Section IV-B (`\label{subsec:complim}`, Lemma 1 `\label{def:conditionscalability}`, `Eq. (17)`, Definition 1 `\label{def:complimited}`) | `scCapacity`, `fixedSnrMaxBits`, `isBigO_normScThroughput_scCapacity`, `isLimitBigO_normScThroughput_scCapacity`, `isLimitTheta_fixedSnrMaxBits_awgnCapacity`, `tendsto_normScThroughput_zero_iff_not_isLimitBigOmega`, `tendsto_scThroughputFun_zero_iff_not_isLimitBigOmega`, `tendsto_scThroughputFun_zero_of_fixed_snr`, `IsCompLimited`, `tendsto_processor_rate_atTop_of_isCompLimited_fun` |
| `Papers/arxiv_2310_05794/Ofdm.lean` | Section V-A, Section V-B (`\label{subsec:fairwifi}`, `Fig. 2`), & Section V-C | `ofdmBandwidth`, `ofdmSymbolPeriod`, `ofdmBitsPerSubcarrier`, `ofdmFrameBits`, `dftComplexity`, `cooleyTukeyFFT1D_eq_dft1D_and_ops`, `wifi_classic_rate_gain`, `wifi_dftComplexity_ratio`, `wifi_cooleyTukeyFFT1DOps_ratio`, `wifi80211ac_min_processor_rate`, `wifi_equitable_scThroughput_gain`, `ofdmMaxBits`, `ofdmTotalComplexity`, `ofdmScCapacity`, `ofdmTotalScCapacity`, `isCompLimited_ofdm_dftComplexity`, `isCompLimited_ofdmTotal_dftComplexity`, `isCompLimited_ofdmTotal_iff_not_linear`, `ofdm_intended_domain_nonvacuity` |
| `Papers/arxiv_2310_05794/` | Umbrella module | Re-exports `Asymptotics`, `Throughput`, `CompLimited`, and `Ofdm` |
