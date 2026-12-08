# An Achievable and Analytic Solution to Information Bottleneck for Gaussian Mixtures

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2302.03549v3` in `namespace Papers.arxiv_2302_03549`.

## Formalization Notes

The notes below record statement discrepancies encountered while formalizing *An Achievable and Analytic Solution to Information Bottleneck for Gaussian Mixtures* (`arXiv:2302.03549v3`, compiled file `paper_v7.tex`).

### 1. Natural-Unit Boundary Expression in Section III-A, Remark 1

- **Source location**: `paper_v7.tex`, Section III-A, Remark 1 (line 449) of `arXiv:2302.03549v3`.
- **Source statement**:
  > *"Similarly, for $R = \ln 2$ nats, the optimal value of $q$ that satisfies (16) can be either $0$ or $1$. From (15), we obtain $I(Y; T) = 1 - H(p)$ in this case."*
- **Observation**: Throughout `arXiv:2302.03549v3` — including Proposition 1 (Section III-A, Eqs. (15)–(16), `paper_v7.tex:428–435`) — binary entropy and mutual information are defined in natural units (nats):
  $$H(q) = -q\ln q - (1 - q)\ln(1 - q), \qquad \ln 2 - H(q) = R, \qquad I_1(q) = \ln 2 - H\bigl(p(1 - q) + q(1 - p)\bigr).$$
  Substituting $q = 0$ or $q = 1$ (corresponding to $R = \ln 2$ nats, since $H(0) = H(1) = 0$) into Eq. (15) yields
  $$I_1(0) = I_1(1) = \ln 2 - H(p) \text{ nats},$$
  whereas the expression $1 - H(p)$ mixes the 1-bit constant $1$ with natural-unit binary entropy $H(p)$ (strictly exceeding the natural-unit value $\ln 2 - H(p)$ by $1 - \ln 2 > 0$ for every $\beta \in \mathbb{R}$, and remaining strictly positive since $0 < H(p) \le \ln 2 < 1$ for $p = Q(\beta) \in (0, 1)$).
- **Lean formalization (`Papers/arxiv_2302_03549/TwoLevelQuantization.lean`)**:
  - **Amended evaluations**: `Papers.arxiv_2302_03549.twoLevelAchievableRate_zero` and `Papers.arxiv_2302_03549.twoLevelAchievableRate_one` prove that for every $\beta \in \mathbb{R}$,
    `twoLevelAchievableRate β 0 = Real.log 2 - Real.binEntropy (missProb β)` and `twoLevelAchievableRate β 1 = Real.log 2 - Real.binEntropy (missProb β)`.
  - **Counterexample / non-equality witness**: `Papers.arxiv_2302_03549.twoLevelAchievableRate_zero_ne_one_sub_binEntropy` proves on the genuine BPSK-AWGN two-level channel carrier that for every $\beta \in \mathbb{R}$ (in particular for any $\beta > 0$, such as $\beta = 1$),
    `twoLevelAchievableRate β 0 ≠ 1 - Real.binEntropy (missProb β)`.

## Source & Attribution

- **Title**: *An Achievable and Analytic Solution to Information Bottleneck for Gaussian Mixtures*
- **Author(s)**: Yi Song, Kai Wan, Zhenyu Liao, Giuseppe Caire (compiled TeX author list: Yi Song, Kai Wan, Zhenyu Liao, Hao Xu, Giuseppe Caire, Shlomo Shamai (Shitz))
- **Copyright**: Copyright © 2023 Yi Song, Kai Wan, Zhenyu Liao, Giuseppe Caire (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.03549 (`arXiv:2302.03549v3`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, propositions, theorems, analytical remarks, and appendix derivations in `arXiv:2302.03549v3` (`paper_v7.tex`) are proved in Lean 4 **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems and no unproved conjecture or preprint hypotheses.

- **Analytical sections formalized**:
  - **Section II-A**: BPSK-modulated symmetric Bernoulli source over an AWGN channel, scalar symmetric Gaussian mixture observation measure/density/CDF, remote source coding log-loss identity $H(Y \mid T) = \ln 2 - I(Y; T)$, measure-theoretic information bottleneck (IB) problem $I^\star(Y; T) = \sup_{I(X; T) \le R} I(Y; T)$, and data-processing upper bound $I^\star(Y; T) \le I(Y; X) \le \ln 2$.
  - **Section III-A & Appendix A**: Two-level random quantization $T = \mathbb{1}_{X \ge 0} \oplus \overline{N}$ (Proposition 1), exact complexity $\ln 2 - H(q)$ and relevance $I_1(q) = \ln 2 - H(p(1-q) + q(1-p))$ with $p = Q(\beta)$, existence and uniqueness of $q(R) \in [0, 1/2]$ on $R \in [0, \ln 2]$, and Remark 1 boundary evaluations at $R = 0$ and $R = \ln 2$ (with the natural-unit discrepancy $1 - H(p)$ vs. $\ln 2 - H(p)$ documented in `## Formalization Notes`).
  - **Section III-B**: Multi-level equiprobable deterministic quantization with $L = \lceil e^R \rceil$ levels and quantile thresholds from the inverse Gaussian mixture CDF (Proposition 2), exact entropy budget $H(T) = R$, achievable relevance $I_2(\Delta)$, and Remark 2 limiting evaluations at $R = 0$ and as $R \to \infty$ ($\lim_{R \to \infty} I_2(\Delta) = I(Y; X)$).
  - **Section III-C, Appendix B & Appendix G**: Posterior expectation $\widehat{X} = \mathbb{E}[Y \mid X] = \tanh(\beta X)$, soft quantization channel $T = \alpha \tanh(\beta X) + \widehat{N}$, pushforward density $p_{\widehat{X}}$ on $(-1, 1)$, moments $f(\beta)$ and $g(\beta)$ with strict positivity $1 + f(\beta) - 2 g(\beta) > 0$, Gaussian variational KL bound on $I(X; T)$, global $\ln\cosh$ bounds yielding explicit quadratic gains $\alpha_{\mathrm{lb}_1}(\beta, R)$ and $\alpha_{\mathrm{lb}_2}(\beta, R)$ (Proposition 3), and Remark 3 limits at $R = 0$ and $R \to \infty$.
  - **Section III-D**: Unified analytic achievable rate $\max\{I_1(q), I_2(\Delta), I_3(\alpha_{\mathrm{lb}_1}), I_4(\alpha_{\mathrm{lb}_2})\} \le I^\star(Y; T)$ realized by an explicit Markov kernel (Theorem 1), asymptotic optimality $\lim_{R \to \infty} I^\star(Y; T) = I(Y; X)$, and Remark 4 parallel QPSK channel decomposition.
  - **Section IV & Appendix C**: Vector Gaussian mixture IB formulation $\mathbf{X} = \boldsymbol{\beta} Y + \boldsymbol{\epsilon}$, coordinatewise product Markov kernels, mutual-information subadditivity $I(\mathbf{X}; \mathbf{T}) \le \sum_{i=1}^{d_0} I(X_i; T_i)$ (Appendix C), coordinate-to-vector achievability transfer under $\sum_{i=1}^{d_0} R_i = R$, coordinate relevance lower bounds, and a concrete $d_0 = 3$ intended-domain positivity witness ($\boldsymbol{\beta} = (0.9, 1.0, 1.1)$, $R = 1.5$).
  - **Section V & Appendices D, E, F**: Binary Gaussian mixture classification error $\mathbb{P}(Y \ne \widehat{Y})$ under two-level quantization (Proposition 4), multi-level deterministic quantization (Proposition 5), and $\tanh$ soft quantization (Proposition 6).
- **Numerical baseline & empirical plot sections**: Iterative numerical baseline descriptions (discretized Blahut–Arimoto, Agg-IB, Seq-IB, Det-IB, and neural-network information dropout in Sections II-B, II-C, and VI-A) and numerical simulation figures / MNIST preprocessing scripts (Sections VI-B–VI-D and Appendix H) are empirical evaluation discussions without formal theorem claims.

## Module Structure

| Module | Lines | Description |
|:--- | ---: |:--- |
| [`Papers/arxiv_2302_03549/Defs.lean`](Papers/arxiv_2302_03549/Defs.lean) | 778 | Scalar BPSK-AWGN model, Gaussian mixture measure/density/CDF, log-loss reduction, IB functionals, and classification error |
| [`Papers/arxiv_2302_03549/TwoLevelQuantization.lean`](Papers/arxiv_2302_03549/TwoLevelQuantization.lean) | 747 | Two-level random quantization (Proposition 1), Remark 1, and binary classification error (Proposition 4) |
| [`Papers/arxiv_2302_03549/DeterministicQuantization.lean`](Papers/arxiv_2302_03549/DeterministicQuantization.lean) | 780 | Multi-level deterministic quantizer (Proposition 2), Remark 2 limits ($R = 0$ and $R \to \infty$), and classification error (Proposition 5) |
| [`Papers/arxiv_2302_03549/SoftQuantizationChannel.lean`](Papers/arxiv_2302_03549/SoftQuantizationChannel.lean) | 778 | Additive Gaussian channel relevance, MMSE $\tanh(\beta X)$ pushforward density, variational KL bound, and soft classification error (Proposition 6) |
| [`Papers/arxiv_2302_03549/SoftQuantizationBounds.lean`](Papers/arxiv_2302_03549/SoftQuantizationBounds.lean) | 778 | Analytical $\ln\cosh$ bounds, gains $\alpha_{\mathrm{lb}_1}$ and $\alpha_{\mathrm{lb}_2}$, Proposition 3, and Remark 3 / Appendix G asymptotics |
| [`Papers/arxiv_2302_03549/VectorGaussianIB.lean`](Papers/arxiv_2302_03549/VectorGaussianIB.lean) | 750 | Parallel QPSK extension, multivariate Gaussian mixture IB, and Appendix C mutual-information subadditivity |
| [`Papers/arxiv_2302_03549/UnifiedScheme.lean`](Papers/arxiv_2302_03549/UnifiedScheme.lean) | 502 | Unified achievable bound (Theorem 1), realizing Markov kernel, QPSK/vector schemes, and intended-domain positivity witnesses |
| [`Papers/arxiv_2302_03549/`](Papers/arxiv_2302_03549/) | 75 | Top-level umbrella exporting `Papers.arxiv_2302_03549` |

## Paper-to-Lean Correspondence

| Source result (`paper_v7.tex`) | Lean declaration(s) (`Papers.arxiv_2302_03549`) |
|:--- |:--- |
| Sec. II-A, Eqs. (1)–(7) | `awgnBpskKernel`, `gmmMeasure`, `gmmDensity`, `gmmCDF`, `condEntropyReal_bpsk_eq_log_two_sub_ibRelevance`, `ibComplexity`, `ibRelevance`, `ibOptimalRate` |
| Proposition 1 (Sec. III-A, App. A) | `twoLevelKernel`, `twoLevelAchievableRate`, `existsUnique_twoLevelFlipProb`, `twoLevelFlipProb`, `prop_one_bit_of_eq`, `prop_one_bit` |
| Remark 1 (Sec. III-A) | `twoLevelFlipProb_zero`, `twoLevelRateAt_zero`, `twoLevelFlipProb_log_two`, `twoLevelAchievableRate_zero`, `twoLevelAchievableRate_one`, `twoLevelAchievableRate_zero_ne_one_sub_binEntropy` |
| Proposition 2 (Sec. III-B) | `detQuantLevels`, `detQuantThresholds`, `detQuantFinKernel`, `detQuantKernel`, `detQuantAchievableRate`, `prop_det_quant` |
| Remark 2 (Sec. III-B, `paper_v7.tex:513–515`) | `detQuantAchievableRate_zero`, `tendsto_detQuantAchievableRate_atTop` |
| Sec. III-C (posterior expectation, soft channel, variational KL bound) | `bpskPosteriorMean_eq_tanh`, `softQuantKernel`, `tanhGmmDensity`, `softMomentF`, `softMomentG`, `one_add_softMomentF_sub_two_softMomentG_pos`, `toReal_ibComplexity_softQuantKernel_le_variational` |
| Proposition 3 (Sec. III-C, App. B) | `alphaLb1`, `alphaLb2`, `softUpperBound1_alphaLb1`, `softUpperBound2_alphaLb2`, `softQuantRateLb1`, `softQuantRateLb2`, `softQuantAchievableRate`, `prop_soft_quant` |
| Remark 3 (Sec. III-C, App. G) | `alphaLb1_zero`, `softQuantAchievableRate_zero`, `tendsto_alphaLb1_atTop`, `tendsto_alphaLb2_atTop`, `tendsto_softQuantRelevance_atTop`, `tendsto_softQuantAchievableRate_atTop` |
| Theorem 1 (Sec. III-D) | `unifiedAchievableRate`, `unifiedSchemeKernel`, `thm_unified_ib_achievable`, `thm_unified_ib_achievable_of_lt_log_two`, `thm_unified_ib_achievable_of_log_two_le`, `tendsto_unifiedAchievableRate_atTop` |
| Remark 4 (QPSK, Sec. III-D, `paper_v7.tex:687–689`) | `qpskSourceMeasure`, `awgnQpskKernel`, `qpskProductChannel`, `mutualInfo_gmmProd_compProd_qpskProductChannel`, `toReal_mutualInfo_qpskSource_compProd_qpskProductChannel`, `qpsk_unified_scheme_achievable` |
| Sec. IV & App. C (vector Gaussian mixture IB & subadditivity) | `vectorAwgnBpskKernel`, `vectorGmmMeasure`, `coordProductKernel`, `mutualInfo_compProd_coordProductKernel_le_sum`, `vectorIbComplexity_coordProductKernel_le_sum`, `vectorCoordIbOptimalRate_le_vectorIbOptimalRate`, `vector_softQuantLb1_achievable`, `vector_unified_scheme_achievable` |
| Proposition 4 (Sec. V, App. D) | `misclassProb_twoLevelKernel`, `twoLevelAchievableRate_eq_log_two_sub_binEntropy_misclass` |
| Proposition 5 (Sec. V, App. E) | `misclassProb_detQuantKernel` |
| Proposition 6 (Sec. V, App. F) | `misclassProb_softQuantKernel` |
