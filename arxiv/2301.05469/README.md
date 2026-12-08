# Multi-Active/Passive-IRS Enabled Wireless Information and Power Transfer: Active IRS Deployment and Performance Analysis

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Min Fu, Weidong Mei, and Rui Zhang, *"Multi-Active/Passive-IRS Enabled Wireless Information and Power Transfer: Active IRS Deployment and Performance Analysis"*, `arXiv:2301.05469v2` (`Deployment_CL_final.tex`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Multi-Active/Passive-IRS Enabled Wireless Information and Power Transfer: Active IRS Deployment and Performance Analysis*
- **Author(s)**: Min Fu, Weidong Mei, Rui Zhang
- **Copyright**: Copyright © 2023 Min Fu, Weidong Mei, Rui Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.05469 (`arXiv:2301.05469v2`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all mathematical models, closed-form channel factorizations, stochastic second-order expectations, optimal BS/IRS beamforming designs, closed-form active IRS (AIRS) deployment theorems (Propositions 1 and 2), asymptotic scaling laws, analytical benchmark comparisons, and Section V numerical parameter instantiations from `arXiv:2301.05469v2` under standard Lean axioms (no custom axioms or external axiomatic assumptions).

Specifically, the formalization establishes:

1. **Physical-Layer Multi-Reflection Channel Model (Section II, Equations 1–7)**:
   - Uniform linear array (ULA) and uniform planar array (UPA) steering vectors (`ulaSteeringVec`, `bsTransmitSteering`, `upaSteeringMatrix`, `upaSteeringVec`) constructed via Kronecker products over $x$- and $z$-axis steering vectors on `InformationTheory.steeringVector` and `InformationTheory.upaResponse` (`PaperLib.InformationTheory.ArrayChannel.Defs`).
   - Rank-one line-of-sight (LoS) channel matrices $\bm H_{0,1}$, $\bm S_{k-1,k}$, and $\bm g^{\sf H}_{J,J+1}$ (Equations 1–3, linked to `InformationTheory.losChannelMatrix`) and exact inductive matrix-product factorizations for the BS-to-AIRS channel $\bm h_{TA}(l)$ (Equation 4) and AIRS-to-user channel $\bm h^{\sf H}_{AR}(l)$ (Equation 5).
   - A circularly-symmetric complex Gaussian probability space (`ComplexGaussianSpace Na`, `complexGaussianMeasure Na σ`) instantiated on `TauCeti.Probability.properComplexGaussianMeasure` and `ProbabilityTheory.circularComplexGaussianMeasure` (`PaperLib.Probability.Distributions.CircularGaussian`), realizing independent $s \sim \mathcal{CN}(0, 1)$, $\bm n_a \sim \mathcal{CN}(\boldsymbol{0}, \sigma^2 \mathbf{I}_{N_a})$, and $z \sim \mathcal{CN}(0, \sigma^2)$, proving exact second-moment bridges for the AIRS reflection power constraint (Equation 7), received WIT SNR (Equation 8), and received WPT RF power (Equation 24).

2. **Optimal BS/IRS Beamforming & All-Passive-IRS Benchmark (Sections III.A, III.D.2, IV.A, IV.D.2)**:
   - Global optimality of maximum-ratio transmit beamforming $\bm w^\star$, coherent IRS phase alignment $\theta_{k,n}^\star$, and budget-saturating AIRS amplification gain $\eta^\star$ (Equations 9–11), over both phase vectors and arbitrary unimodular diagonal matrices (`InformationTheory.IsUnimodularDiag`), reducing the WIT SNR and WPT harvested power to their closed-form functions $\gamma(l)$ (Equation 12) and $Q(l)$ (Equation 25).
   - End-to-end modeling and global optimality of the all-passive-IRS (all-PIRS) benchmark with total BS power $P_t + N_a P_a$ (Scheme 2, Equations 22 and 31).

3. **Optimal AIRS Deployment for WIT (Section III.B–D, Proposition 1, Equations 13–23)**:
   - Effective single-antenna channel gain $f(l)$ (Equation 14), denominator reduction $G(l)$ (Equations 15 and 18), continuous relaxation derivative, and closed-form global optimality of $l_1^\star$ across Case I ($C_a < C_t$), Case II ($C_a = C_t$), and Case III ($C_a > C_t$) (Proposition 1, Equations 16–17), together with half-array localization and monotonicity/anti-monotonicity in $N_p$.
   - Monotonicity of $\gamma(l)$ in $N_p$, large-$N_p$ asymptotic SNR limits in all regimes including the midpoint $l = (J+1)/2$ (Equation 13), and analytical performance ratios and monotonicity remarks comparing $\gamma_{\mathrm{A}}^\star$ against middle-IRS deployment $\gamma_{\mathrm{A}}^{\mathrm{mid}}$ (Scheme 1, Equations 19–21) and all-PIRS deployment $\gamma_{\mathrm{P}}$ (Scheme 2, Equations 22–23).

4. **Optimal AIRS Deployment for WPT (Section IV.B–D, Proposition 2, Equations 24–33)**:
   - Reformulation of $Q(l)$ in terms of $f(l)$ (Equation 27), exact derivative of its continuous relaxation, strict monotonicity in $l \in \{1, \dots, J\}$, and global optimality of deploying the AIRS at the final surface $l_2^\star = J$ (Proposition 2).
   - Large-$N_p$ harvested-power asymptotics across $l > 1$ and $l = 1$ plus uniform big-O scaling (Equation 26), and analytical performance ratios and monotonicity remarks comparing $Q_{\mathrm{A}}^\star$ against $Q_{\mathrm{A}}^{\mathrm{mid}}$ (Scheme 1, Equations 28–30) and $Q_{\mathrm{P}}$ (Scheme 2, Equations 31–33), including the exact small-$N_p$ threshold equivalence (Equation 33).

5. **Section V Benchmark Instantiation**:
   - Exact evaluation of the Section V simulation parameters ($J = 7$, $M = 10$, $N_a = 150$, $d_B = d_U = 4\text{ m}$, $d_I = 10\text{ m}$, $\lambda = 0.087\text{ m}$, $\alpha = 2$, $P_t = 30\text{ dBm}$, $P_a = -10\text{ dBm}$, $\sigma^2 = -60\text{ dBm}$), verifying Case I ($C_a < C_t$), passive attenuation $N_p \kappa_I < 1$ for $N_p \le 1444$, strict separation $l_1^\star < 7 = l_2^\star$ at $N_p = 100$, concrete SNR/power gains over Schemes 1 and 2, and a complete end-to-end physical model witness with genuine ULA/UPA steering vectors and beamforming (`sim_physical_model_witness_Np100`).

## Module Structure

| Module | Source Section(s) | Main Contents |
| :--- | :--- | :--- |
| `Papers/arxiv_2301_05469/GaussianNoise.lean` | Sections II, III.A, IV.A | `ComplexGaussianSpace`, `complexGaussianMeasure`, `gaussSignal`, `gaussAirsNoise`, `gaussAwgn`, second-order expectation identities |
| `Papers/arxiv_2301_05469/SystemModel.lean` | Section II (Eqs. 1–5) | `ulaSteeringVec`, `bsTransmitSteering`, `upaSteeringVec`, `bsToIrsChannel`, `irsToIrsChannel`, `irsToUserRow`, `txAirsChannel_eq`, `airsRxRow_eq`, `airsRxRow_paperEq_counterexample` |
| `Papers/arxiv_2301_05469/Beamforming.lean` | Sections II, III.A, IV.A (Eqs. 6–12, 24–25) | `airsPowerConstraint`, `optimalAmpSq`, `optimalBsBeam`, `optimalIrsPhase`, `irsPhase_paperEq_counterexample`, `gammaOpt`, `powerOpt`, `receivedSnr_le_gammaOpt`, `receivedPowerWpt_le_powerOpt` |
| `Papers/arxiv_2301_05469/AllPassiveBenchmark.lean` | Sections III.D.2, IV.D.2 (Eqs. 22, 31) | `allPassiveScalar`, `allPassiveSnr`, `allPassivePowerWpt`, `gammaPassive`, `powerPassive`, `allPassiveSnr_le_gammaPassive`, `allPassivePowerWpt_le_powerPassive` |
| `Papers/arxiv_2301_05469/WitOptimization.lean` | Sections III.B–C (Prop. 1, Eqs. 14–18) | `effectiveGainF`, `witDenomG`, `witContinuousOptIndex`, `witOptimalIndex`, `witOptimalIndex_global_max`, `receivedSnr_le_gammaOpt_witOptimal` |
| `Papers/arxiv_2301_05469/WitAsymptotics.lean` | Sections III.A, III.C (Eq. 13) | `case1_iff_airsElements_lt`, `witOptimalIndex_ge_mid`, `witOptimalIndex_le_mid`, `witOptimalIndex_mono_Np`, `witOptimalIndex_anti_Np`, `gammaOpt_strictMono_Np`, `tendsto_gammaOpt_ratio_left`, `tendsto_gammaOpt_ratio_right`, `tendsto_gammaOpt_ratio_mid`, `gammaOpt_asymptotic_mid_paperEq_counterexample` |
| `Papers/arxiv_2301_05469/WitComparison.lean` | Section III.D (Eqs. 19–23) | `gammaOptimalAirs`, `gammaMidAirs`, `gammaOptimalAirs_div_gammaMidAirs_eq`, `gammaOptimalAirs_div_gammaMidAirs_ge`, `witMidHighSnrBoundLimit_strictMono_Ct`, `witMidHighSnrBoundLimit_strictAnti_Ca`, `gammaOptimalAirs_div_gammaPassive_eq`, `gammaOptimalAirs_div_gammaPassive_ge`, `witPassiveLowerBound_strictAnti_Np` |
| `Papers/arxiv_2301_05469/WptOptimization.lean` | Section IV (Prop. 2, Eqs. 26–33) | `powerOpt_eq_effectiveGainF`, `hasDerivAt_powerOptReal`, `powerOpt_deriv_paperEq_counterexample`, `wptOptimalIndex`, `powerOpt_strictMono`, `powerOpt_le_powerOpt_J`, `tendsto_powerOpt_ratio_of_one_lt`, `tendsto_powerOpt_one_ratio`, `powerOpt_asymptotic_one_paperEq_counterexample`, `powerOpt_isBigO`, `powerOptimalAirs_div_powerMidAirs_eq`, `wptMidResidualRho1_paperEq_counterexample`, `powerOptimalAirs_div_powerPassive_eq`, `wptHighSnrOutperformsAllPassive_iff` |
| `Papers/arxiv_2301_05469/NumericalValidation.lean` | Section V | Section V simulation constants, `sim_case1_holds`, `sim_wit_wpt_optimal_indices_differ_Np100`, `sim_wit_beats_mid_and_allPassive_Np100`, `sim_wpt_beats_mid_and_allPassive_Np100`, `sim_physical_model_witness_Np100` |
| `Papers/arxiv_2301_05469/` | Umbrella | Public root import re-exporting all nine modules |

## Formalization Notes

All references below refer to the compiled LaTeX source `Deployment_CL_final.tex` (`arXiv:2301.05469v2`). In each case, a concrete Lean counterexample under standard Lean axioms witnesses the literal printed expression, and the formalization proves the exact repaired statement (with all downstream results remaining valid):

1. **Trailing Steering Vector Index in AIRS-to-User Channel (Equation 5, `Deployment_CL_final.tex:170`, `arXiv:2301.05469v2`)**:
   Expanding $\bm h^{\sf H}_{AR}(l) = \bm g^{\sf H}_{J,J+1} \prod_{k=l}^{J-1} \bm \Phi_{k+1} \bm S_{k,k+1}$ leaves the outgoing transmit steering vector $\tilde{\bm s}^{\sf H}_{l,l+1,t}$ of AIRS $l$ on the right, whereas `\eqref{Eq:AIRS-Rx channel}` writes $\tilde{\bm s}^{\sf H}_{J,J+1,t}$ (which agrees when $l = J$ or when the two steering vectors coincide). Repaired in `Papers.arxiv_2301_05469.airsRxRow_eq` and witnessed by `Papers.arxiv_2301_05469.airsRxRow_paperEq_counterexample` ($J = 2, l = 1, N_a = N_p = 2$, genuine `upaSteeringVec` vectors).

2. **Sign of Optimal IRS Phase Shift (Equation 11, `Deployment_CL_final.tex:216`, `arXiv:2301.05469v2`)**:
   Maximizing $|A_k| = \left|\sum_{n=1}^{N_k} e^{j\theta_{k,n}} [\tilde{\bm s}_{k-1,k,r}]_n [\tilde{\bm s}^{\sf H}_{k,k+1,t}]_n\right|$ requires cancelling the phase via $\theta_{k,n} \equiv -\arg([\tilde{\bm s}_{k-1,k,r}]_n [\tilde{\bm s}^{\sf H}_{k,k+1,t}]_n) \pmod{2\pi}$, whereas `\eqref{Eq:IRS phase}` omits the minus sign. Repaired in `Papers.arxiv_2301_05469.optimalIrsPhase` and `Papers.arxiv_2301_05469.steeringAlignment_optimalIrsPhase`, and witnessed by `Papers.arxiv_2301_05469.irsPhase_paperEq_counterexample` ($N = 2$, genuine `ulaSteeringVec` vectors).

3. **Midpoint $l = (J+1)/2$ Asymptotic Prefactor in WIT SNR (Equation 13, `Deployment_CL_final.tex:229`, `arXiv:2301.05469v2`)**:
   The second branch of `\eqref{Eq:SNR-Np}` states $\gamma(l) \to C_a N_a (N_p \kappa_I)^{2(J-l)}/\sigma^2$ for all $l \ge (J+1)/2$. The big-O order $\mathcal{O}(N_p^{2(J-l)})$ holds for all $l \ge (J+1)/2$ (`Papers.arxiv_2301_05469.gammaOpt_isBigO_right`) and the ratio limit $1$ holds for strict inequality $l > (J+1)/2$ (`Papers.arxiv_2301_05469.tendsto_gammaOpt_ratio_right`), but at the midpoint $l = (J+1)/2$ (for odd $J > 1$) both denominator terms $C_a (N_p \kappa_I)^{2(J-l)}$ and $C_t (N_p \kappa_I)^{2(l-1)}$ share order $(N_p \kappa_I)^{J-1}$, giving the exact asymptotic prefactor $\frac{C_a C_t}{C_a + C_t}$ (`Papers.arxiv_2301_05469.tendsto_gammaOpt_ratio_mid`). Witnessed at $C_a = C_t = \sigma^2 = \kappa_I = N_a = 1$, $J = 3$, $l = 2$ by `Papers.arxiv_2301_05469.gammaOpt_asymptotic_mid_paperEq_counterexample`.

4. **Asymptotic Prefactor at $l = 1$ in WPT Received Power (Equation 26, `Deployment_CL_final.tex:392`, `arXiv:2301.05469v2`)**:
   Equation `\eqref{Eq:power-Np}` states $Q(l) \to C_a N_a (N_p \kappa_I)^{2(J-l)}$ as $N_p \to \infty$. The big-O order $\mathcal{O}(N_p^{2(J-l)})$ holds uniformly for all $1 \le l \le J$ (`Papers.arxiv_2301_05469.powerOpt_isBigO`) and the ratio limit $1$ holds for all $1 < l \le J$ (`Papers.arxiv_2301_05469.tendsto_powerOpt_ratio_of_one_lt`). At $l = 1$, however, $(N_p \kappa_I)^{2(l-1)} = 1$, so the AIRS amplification noise matches the signal power order and contributes to the prefactor: $Q(1) = \frac{C_a (C_t N_a + \sigma^2)}{C_t + \sigma^2} (N_p \kappa_I)^{2(J-1)}$ (`Papers.arxiv_2301_05469.powerOpt_one_eq`, `Papers.arxiv_2301_05469.tendsto_powerOpt_one_ratio`), whose ratio against $C_a N_a (N_p \kappa_I)^{2(J-1)}$ is $(C_t N_a + \sigma^2)/(N_a(C_t + \sigma^2)) \neq 1$ whenever $N_a \neq 1$ and $\sigma^2 > 0$. Witnessed at $C_a = C_t = \sigma^2 = \kappa_I = 1$, $N_a = 2$, $J = 2$, $l = 1$ by `Papers.arxiv_2301_05469.powerOpt_asymptotic_one_paperEq_counterexample`.

5. **Missing $\kappa_B^2$ Factors in the Derivative of $Q(l)$ (Proof of Proposition 2, `Deployment_CL_final.tex:421`, `arXiv:2301.05469v2`)**:
   Differentiating $Q(l)$ yields numerator $C_t^2 N_a f^2(l) + 2 C_t \sigma^2 \kappa_B^2 f(l) + \sigma^4 \kappa_B^4$; line 421 omits a factor of $\kappa_B^2$ on the last two terms (leaving the sign $\frac{\partial Q(l)}{\partial l} > 0$ and the conclusion $l_2^\star = J$ unaffected). Repaired in `Papers.arxiv_2301_05469.hasDerivAt_powerOptReal` and `Papers.arxiv_2301_05469.powerOpt_le_powerOpt_J`, and witnessed at $\kappa_B = 2$ by `Papers.arxiv_2301_05469.powerOpt_deriv_paperEq_counterexample`.

6. **Parenthesization in $\rho_1$ for WPT Comparison with Scheme 1 (Equation 30, `Deployment_CL_final.tex:478-481`, `arXiv:2301.05469v2`)**:
   In $Q_{\mathrm{A}}^\star / Q_{\mathrm{A}}^{\mathrm{mid}} = (N_p \kappa_I)^{1-J}(1 + \rho_1)$, the numerator factor of $\rho_1$ is $1 - (N_p \kappa_I)^{J-1}$ rather than $(1 - N_p \kappa_I)^{J-1}$. Repaired in `Papers.arxiv_2301_05469.wptMidResidualRho1` and `Papers.arxiv_2301_05469.powerOptimalAirs_div_powerMidAirs_eq`, and witnessed at $J = 3, N_p \kappa_I = 1/2$ by `Papers.arxiv_2301_05469.wptMidResidualRho1_paperEq_counterexample`.
