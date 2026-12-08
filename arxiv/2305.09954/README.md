# Asynchronous Grant-Free Random Access (`arXiv:2305.09954`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical models, message-passing derivations, algorithm invariants,
interference suppression analysis, and timing-mismatch decompositions in
Zhaoji Zhang, Yuhao Chi, Qinghua Guo, Ying Li, Guanghui Song, and Chongwen Huang,
*"Asynchronous Grant-Free Random Access: Receiver Design with Partially Uni-Directional Message
Passing and Interference Suppression Analysis"* (`arXiv:2305.09954v1`).

## Source & Attribution

- **Title**: *Asynchronous Grant-Free Random Access: Receiver Design with Partially Uni-Directional Message Passing and Interference Suppression Analysis*
- **Author(s)**: Zhaoji Zhang, Yuhao Chi, Qinghua Guo, Ying Li, Guanghui Song, Chongwen Huang
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2305.09954 (`arXiv:2305.09954v1`); arXiv cs.IT (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalized Scope

- **Section II** (*System Model*): unit-energy compactly supported pulse-shaping waveforms
  (`PulseWaveform`), Cauchy–Schwarz auto-correlation and multi-user interference (MUI) bounds,
  rectangular pulse formulas and uniform-delay expected MUI factor (`rectWaveform`, Fig. 2),
  continuous-time baseband received signal, carrier-phase Gaussian invariance, modulo-$T_s$ delay
  reduction, guard-interval pilot-data separation, matched-filter sampling, and effective pilot
  matrices (Eqs. 1–3).
- **Section III-A & III-B** (*Problem Formulation, Sample Correlation, and PUD Factor Graph*):
  three-layer sparse Bayesian learning (SBL) scalar and multi-antenna row-sparse Student-$t$
  marginal priors (Eq. 4), joint a posteriori factorization on both the correlated multi-filter
  likelihood (`trueJointPosteriorUnnorm`) and per-filter factorization (`jointPosteriorUnnorm`,
  Eq. 5, Table I), per-filter likelihood factorization (Eq. 7), matched-filter noise covariance
  and Pearson correlation coefficients (Eqs. 8–9), positive semidefiniteness and strict positive
  definiteness, non-factorization of the joint multi-filter likelihood, and the bipartite
  partially uni-directional (PUD) factor graph built on `ProbabilityTheory.FactorGraph` together
  with its synchronous reduction, vertex degrees, and directional message schedule (Figs. 4–5,
  Remark 1).
- **Section III-C** (*Message Passing Procedure and Message Update Rules*): equality-node complex
  Gaussian linear pushforwards and Dirac kernel marginalization (`fnDeltaMeasure`), product and
  cavity Gaussian belief factorizations (single-symbol, directional two-symbol, unified
  three-symbol, and arbitrary subset exclusion windows), mean-field exponential-log
  forward/backward messages and Gamma belief factorizations at $f^{m,k}_h$, $\gamma_k$,
  $f^k_\gamma$, $\epsilon$, $f^{m,k}_{y(l)}$, $z^{m,k}_l$, and $\lambda_k$, Gamma posterior
  expectation updates, and concavity/Jensen nonnegativity and strict positivity of $\hat{\epsilon}$.
- **Section III-D** (*Algorithm Summary and Complexity Analysis*): Algorithm 1
  (`PUDMP-SBL-aUADCE`), multi-iteration strict positivity invariants (`pudmpRun_pos`), synchronous
  `MP-BSBL` specialization (`syncMpStep`), total $\mathcal{O}(N_{\mathrm{it}} K^2 L_p M)$
  operation count, and linear $\mathcal{O}(K L_p M)$ per-processor distributed complexity.
- **Section III-E** (*SINR Analysis for Synchronous and Asynchronous Case*): deterministic
  unit-energy pilot interference expansions and bounds, i.i.d. $\mathcal{CN}(0, 1)$ pilot
  interference expectation and strict Cauchy–Schwarz suppression, **Proposition 1**
  (`expected_sinrSyn_lt_expected_sinrAsy`, `expected_sinrSyn_lt_expected_sinrAsy_of_strictMono`),
  forward-message precision equivalence, posterior belief variance reliability comparison, and
  end-to-end instantiation along `pudmpRun`.
- **Section III-F** (*Asynchronous Case with Imperfect Delay Information*): exact four-regime
  matched-filter integral decomposition under $|\tilde{\tau}^{\mathrm{err}}_k| \le T_s / 2$ and
  its extension to $|\tilde{\tau}^{\mathrm{err}}_k| < T_s$, equivalent noise consolidation,
  half-symbol mismatch power threshold $|\tilde{\tau}^{\mathrm{err}}_k| > T_s / 2$, and
  multi-antenna SBL precision absorption of $\rho^2_{|\tilde{\tau}^{\mathrm{err}}_k|}$.
- **Section IV** (*Metrics, Stacked Linear Mixing & Whitening*): analytical performance metrics
  (`activityErrorRate`, `channelEstMSE`), equivalence between stacked matrix mixing
  $\bar{\bm{Y}} = \bar{\bm{P}}\bm{H} + \bar{\bm{N}}$ and per-filter vector models, and exact
  noise whitening $\bm{\Sigma}^{-1/2}$ via `Matrix.IsWhiteningMatrix` (Figs. 6–11 are Monte Carlo
  numerical simulation plots rather than mathematical claims).

## Module Map

| Module | Contents | Source (`WCL.tex`) |
| :--- | :--- | :--- |
| `Papers/arxiv_2305_09954/` | Umbrella module re-exporting all leaf modules | Full paper |
| `Papers/arxiv_2305_09954/Waveform.lean` | `PulseWaveform`, auto-correlation bounds, `rectWaveform`, MUI suppression | Sec. II-A, III-E, Fig. 2 |
| `Papers/arxiv_2305_09954/MatchedFilter.lean` | `noiselessSignal`, `matchedFilterSample`, `effPilot`, stacked linear model | Sec. II-A, II-B, III-B, IV-F |
| `Papers/arxiv_2305_09954/NoiseCorrelation.lean` | `noiseCorrMatrixReal`, `noiseCovMatrix`, Pearson correlation, whitening, non-factorization | Sec. III-B, IV-F |
| `Papers/arxiv_2305_09954/FactorGraph.lean` | `cnormalPDF`, `gammaPDFReal`, `jointPosteriorUnnorm`, `trueJointPosteriorUnnorm`, Student-$t$ SBL priors | Sec. III-A, III-B, Table I |
| `Papers/arxiv_2305_09954/PudGraph.lean` | `PudVarNode`, `PudFacNode`, `pudFactorGraph`, `pudGraph`, synchronous reduction, vertex degrees, `pudForwardAllowed` | Sec. III-B, III-E, Figs. 4–5 |
| `Papers/arxiv_2305_09954/MessageRules.lean` | Message update rules, cavity windows, `fnDeltaMeasure`, equality-node Gaussian pushforwards | Sec. III-C.1–4 |
| `Papers/arxiv_2305_09954/MessageDerivations.lean` | Gaussian belief & cavity factorizations, MF integrals, Jensen bound on $\hat{\epsilon}$ | Sec. III-C.2–4 |
| `Papers/arxiv_2305_09954/MeanFieldMessages.lean` | Gamma log-integrability and remaining MF message/belief factorizations | Sec. III-C.3–4 |
| `Papers/arxiv_2305_09954/PudmpAlgorithm.lean` | Algorithm 1 (`pudmpRun`), positivity invariants, `syncMpStep`, AER/CE-MSE metrics, complexity bounds | Sec. III-D, III-E, IV |
| `Papers/arxiv_2305_09954/SinrDeterministic.lean` | `sinrAsy`, `sinrSyn`, unit-energy interference expansions and rectangular-pulse bounds | Sec. III-E |
| `Papers/arxiv_2305_09954/SinrAnalysis.lean` | `gaussianPilotMeasure`, i.i.d. $\mathcal{CN}(0, 1)$ MUI bound, Proposition 1 | Sec. III-E |
| `Papers/arxiv_2305_09954/SinrReliability.lean` | Baseband phase rotation invariance, precision/reliability bounds, `pudmpRun` SINR bridge | Sec. II-B, III-E |
| `Papers/arxiv_2305_09954/ImperfectDelay.lean` | Four-regime matched-filter decomposition under $|\tilde{\tau}^{\mathrm{err}}_k| \le T_s / 2$, equivalent noise | Sec. III-F |
| `Papers/arxiv_2305_09954/ImperfectDelayThreshold.lean` | Extended $|\tilde{\tau}^{\mathrm{err}}_k| < T_s$ decomposition, SBL variance absorption, $T_s / 2$ breakdown threshold | Sec. III-F |
| `Papers/arxiv_2305_09954/Errata.lean` | Repaired statements and counterexamples for the four compiled display-formula discrepancies | Sec. II-B, III-C |

## Formalization Notes

During formalization of `WCL.tex` (`arXiv:2305.09954v1`), four
localized typographical/algebraic discrepancies were identified in intermediate display formulas.
All four are intermediate formula slips whose repaired forms are used in the main
formalization; no downstream results depend on the unedited slips or are omitted. Each item below
is paired with both a repaired theorem and a concrete counterexample on the paper's canonical
carriers under standard Lean axioms in `Papers/arxiv_2305_09954/Errata.lean`:

1. **Auto-correlation subscript order for later-arriving interferers ($k' > k$)**
   (`WCL.tex:152`, Eq. (2)(b), and `WCL.tex:161`, Eq. (3), `arXiv:2305.09954v1`):
   - *Printed*: $\bar{p}^l_{k,k'} = p^{l-1}_{k'}\,\rho_{\tau_{k'} - \tau_k} + p^l_{k'}\,\rho_{T_s - (\tau_{k'} - \tau_k)}$ (`Papers.arxiv_2305_09954.effPilotPrintedGt`).
   - *Repaired*: Substituting Eq. (1) into Eq. (2)(a) over $[(l - 1)T_s + \tau_k,\, l T_s + \tau_k]$
     gives correlation shift $T_s - (\tau_{k'} - \tau_k)$ (overlap length $\tau_{k'} - \tau_k$)
     against the $(l - 1)$-th pulse of user $k'$ and correlation shift $\tau_{k'} - \tau_k$
     (overlap length $T_s - (\tau_{k'} - \tau_k)$) against the $l$-th pulse (matching Fig. 3
     and the zero-delay-error specialization of Eq. (41)(e) at `WCL.tex:542`):
     $$\bar{p}^l_{k,k'} = p^{l-1}_{k'}\,\rho_{T_s - (\tau_{k'} - \tau_k)} + p^l_{k'}\,\rho_{\tau_{k'} - \tau_k}.$$
   - *Lean declarations*: `Papers.arxiv_2305_09954.effPilot`,
     `Papers.arxiv_2305_09954.matchedFilterSample_noiselessSignal_eq`,
     `Papers.arxiv_2305_09954.matchedFilterSample_noiselessSignal_split` (`MatchedFilter.lean`),
     `Papers.arxiv_2305_09954.erratum_effPilot_gt_repaired`,
     `Papers.arxiv_2305_09954.erratum_effPilot_gt_counterexample` (`Errata.lean`; `rectWaveform 1
     one_pos`, $K = 2$ active users, $L_p = 3$, $\tau = [0, 1/4]$, $|p^l_k|^2 = 1$, interior index
     $l = 1$).

2. **Scaling variance factor in the backward cavity mean $\mu^t_{h^m_k \to f^{m,k'}_{\delta(l)}}$**
   (`WCL.tex:330`, Eq. (19), `arXiv:2305.09954v1`):
   - *Printed*: Multiplies the precision-weighted residual by the full belief variance $v^t_{h^m_k}$
     (`Papers.arxiv_2305_09954.bwdHToDeltaMeanWritten`).
   - *Repaired*: Completing the square in Eq. (18) scales the precision-weighted
     residual by the cavity variance $v^t_{h^m_k \to f^{m,k'}_{\delta(l)}}$:
     $$\mu^t_{h^m_k \to f^{m,k'}_{\delta(l)}} = v^t_{h^m_k \to f^{m,k'}_{\delta(l)}} \left(\frac{\mu^t_{h^m_k}}{v^t_{h^m_k}} - \sum_{\zeta = l - 1}^{l + 1} \frac{\mu^t_{f^{m,k}_{\delta(\zeta)} \to h^m_k}}{v^t_{f^{m,k}_{\delta(\zeta)} \to h^m_k}}\right).$$
   - *Lean declarations*: `Papers.arxiv_2305_09954.bwdHToDeltaMean` (`MessageRules.lean`),
     `Papers.arxiv_2305_09954.cnormalPDF_bwd_cavity_eq` (`MessageDerivations.lean`),
     `Papers.arxiv_2305_09954.erratum_backward_mean_repaired`,
     `Papers.arxiv_2305_09954.erratum_backward_mean_counterexample` (`Errata.lean`; $L_p = 4$,
     interior index $l = 1$, $\hat{\gamma}_k = 1$, unit incoming means and variances).

3. **Exponent factorization in the shape-parameter belief $b^t(\epsilon)$**
   (`WCL.tex:373`, Eq. (25), `arXiv:2305.09954v1`):
   - *Printed*: Factors $(\epsilon - 1)$ outside $\sum_{k=1}^K (\mathbb{E}_{b^t(\gamma_k)}[\ln \gamma_k] - \eta \hat{\gamma}_k)$ (`Papers.arxiv_2305_09954.beliefEpsPrinted`).
   - *Repaired*: In each incoming message (Eq. (24), `WCL.tex:366`), $-\eta \hat{\gamma}_k$ is independent of
     $\epsilon$, so the exact $K$-user product leaves $-\sum_{k=1}^K \eta \hat{\gamma}_k$ outside
     $(\epsilon - 1)$ (Algorithm 1 uses Eq. (27) rather than this display):
     $$\prod_{k=1}^K I^t_{f^k_\gamma \to \epsilon}(\epsilon) = \left(\frac{\eta^\epsilon}{\Gamma(\epsilon)}\right)^K \exp\!\left\{(\epsilon - 1)\sum_{k=1}^K \mathbb{E}_{b^t(\gamma_k)}[\ln \gamma_k] - \sum_{k=1}^K \eta \hat{\gamma}_k\right\}.$$
   - *Lean declarations*: `Papers.arxiv_2305_09954.belief_eps_prod_eq` (`MeanFieldMessages.lean`),
     `Papers.arxiv_2305_09954.erratum_belief_eps_repaired`,
     `Papers.arxiv_2305_09954.erratum_belief_eps_counterexample` (`Errata.lean`; $K = 2$,
     $a = [1, 2]$, $r = [1, 1]$, $\eta = 1$).

4. **Mean-field forward message $I^t_{f^{m,k}_{y(l)} \to \lambda_k}(\lambda_k)$**
   (`WCL.tex:419`, Eq. (32), `arXiv:2305.09954v1`):
   - *Printed*: Repeats $\propto \mathcal{CN}(z^{m,k}_l; y^m_k(l), \hat{\lambda}_k^{-1})$ from
     Eq. (28) (`WCL.tex:391`, independent of $\lambda_k$).
   - *Repaired*: Evaluating the mean-field integral against $b^t(z^{m,k}_l)$ yields the Gamma-type
     likelihood factor in $\lambda_k > 0$ used immediately afterward in Eq. (33):
     $$I^t_{f^{m,k}_{y(l)} \to \lambda_k}(\lambda_k) = \frac{\lambda_k}{\pi}\exp\!\Big(-\lambda_k\big(\lvert y^m_k(l) - \mu^t_{z^{m,k}_l}\rvert^2 + v^t_{z^{m,k}_l}\big)\Big).$$
   - *Lean declarations*: `Papers.arxiv_2305_09954.mf_fy_to_lam_eq` (`MessageDerivations.lean`),
     `Papers.arxiv_2305_09954.erratum_mf_lambda_message_repaired`,
     `Papers.arxiv_2305_09954.erratum_mf_lambda_message_counterexample` (`Errata.lean`; $y = 1$,
     $\mu_z = 1$, $v_z = 1$, $\hat{\lambda}_k = 1$).
