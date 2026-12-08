# Formalization of `arXiv:2303.04414v2`: Unified Semi-Blind Detection for Sourced and Unsourced Random Access

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of the mathematical system model, rank-selection
theory, Bayesian MMSE posterior derivations, BiG-AMP and EM update equations, cyclic redundancy
check (CRC) coding, successive interference cancellation (SIC) ambiguity elimination, SRA-URA
coexistence mode dispatch, computational complexity expressions, URLLC enhancements, and evaluation
metrics in *Next-Generation URLLC with Massive Devices: A Unified Semi-Blind Detection Framework
for Sourced and Unsourced Random Access* (`arXiv:2303.04414v2`).

All declarations live in `namespace Papers.arxiv_2303_04414` and are proved under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`). Five compiled formula discrepancies in
`manuscript.tex` (`Eq_interVarL`, `Eq_postMeanSig`/`Eq_postVarSig`,
`Step_varN`, `Eq_estErr`, and `Eq_metricURA`) are formalized with explicit counterexamples and exact
repaired expressions in [Formalization Notes](#formalization-notes).

## Source & Attribution

- **Title**: *Next-Generation URLLC with Massive Devices: A Unified Semi-Blind Detection Framework for Sourced and Unsourced Random Access*
- **Author(s)**: Malong Ke, Zhen Gao, Mingyu Zhou, Dezhi Zheng, Derrick Wing Kwan Ng, H. Vincent Poor
- **Copyright**: Copyright © 2023 Malong Ke, Zhen Gao, Mingyu Zhou, Dezhi Zheng, Derrick Wing Kwan Ng, H. Vincent Poor (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.04414 (`arXiv:2303.04414v2`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Formalization Notes

- **Canonical carriers**: Complex matrix rank (`Matrix.rank`), Frobenius inner product and norm
  (`Matrix.frobeniusNormedAddCommGroup`, `Matrix.frobeniusInnerProductSpace`), unitary discrete
  Fourier transform (`ZMod.unitaryDFT`), complex singular value decomposition
  (`LinearMap.singularValues`, `LinearMap.exists_linearIsometryEquiv_eq_comp_toLin_comp`),
  polynomial cyclic codes (`TauCeti.cyclicCodeOfGenPoly`), and proper complex Gaussian distributions
  and conjugate posteriors (`TauCeti.Probability.properComplexGaussianPDFReal`,
  `ProbabilityTheory.properComplexGaussianPosteriorMean`).
- **Proposition 1 hypotheses**: The proof in `manuscript.tex:539-540` invokes linear independence of
  the active channel columns and active access signals. In `RankSelection.lean`,
  `prop_rank_noiseless_signal` and `prop_rank_noiseless_angular_mra` include these linear-independence
  hypotheses explicitly (backed by the joint non-vacuity witness
  `nonvacuity_prop_rank_noiseless_angular_mra`), and `sharpness_rank_without_linear_independence`
  exhibits a `5 × 4` / `4 × 5` BPSK example with distinct device rows and a common pilot symbol
  where `N > K_a`, `L > K_a`, yet `rank(Z) < K_a`.
- **Minor index typo in `Step_meanR` (`manuscript.tex:681`)**: Line 20 of `Algorithm 1` prints
  $\hat{g}_{k,l}(u)$ and $v_{k,l}^g(u)$ inside the sum over $n \in [N]$, whereas `Step_varR` on
  line 19 uses the dimensionally consistent index $(n, l)$ of the $N \times L$ matrices
  $\widehat{\mathbf{G}}$ and $\mathbf{V}^g$. `bigampSignalPseudoMean` in `BiGAMPAlgorithm.lean`
  uses the consistent index `(n, l)`.
- **Empirical Monte Carlo plots**: Section VIII (`Sec_simResults`, Figs. 8–17) reports empirical
  Monte Carlo simulation curves for iterative convergence, while all closed-form equations,
  Algorithm 1 and Algorithm 2 steps, complexity formulas (`Section V-E`), URLLC enhancements
  (`Section VII`), and evaluation metrics (`Eq_lenRef`, `Eq_AER`, `Eq_BER`, `Eq_PE_`, `Eq_PE1`,
  `Eq_PE2`, `Eq_metricURA`, `Eq_delayNCD`, `Eq_delaySBD`) are formalized across the six modules.

## Module Guide

- [SystemModel.lean](Papers/arxiv_2303_04414/SystemModel.lean) — Slot/frame signal models (`Eq_rxSlot`, `Eq_rxFrame`),
  unit-norm ULA steering vectors (`Eq_chModel`), unitary angular-domain DFT (`Eq_rxFrameAng`),
  angular-domain row/column support bounds (`Eq_chSupp`, `Eq_chSupp2`), active submatrix reduction
  (`Eq_rxAngAct`), unsourced codebook reformulation (`Eq_rxUnsourced`), coherent pseudoinverse
  detection (`Eq_dataDet`), and phase/permutation ambiguity invariance.
- [RankSelection.lean](Papers/arxiv_2303_04414/RankSelection.lean) — Rank upper/lower bounds (`InEq_rank1`, `InEq_rank2`),
  Proposition 1 (`prop_rank_noiseless_signal`, `prop_rank_noiseless_angular_mra`), joint non-vacuity
  and sharpness examples, complex SVD signal/noise subspace splitting, Frobenius Pythagorean
  identity, Weyl's singular value perturbation bound, and high-SNR recovery of `K_a` via the
  adjacent singular value ratio estimator (`Eq_rankSel`) with joint non-vacuity witness.
- [BayesianJCSE.lean](Papers/arxiv_2303_04414/BayesianJCSE.lean) — Factorized complex Gaussian AWGN likelihood (`Eq_likelihood`),
  scalar conjugate Gaussian posterior mean/variance (`Eq_postVarRx`, `Eq_postMeanRx`), exact
  spike-and-slab posterior derivations (`Eq_chPri`, `chMarPost`, `Eq_varD`–`Eq_postVarCh`) with
  disproof/repair of `Eq_interVarL`, and discrete constellation posterior derivations (`Eq_sigPri`,
  `Eq_postMeanSig`, `Eq_postVarSig`) with disproof/repair.
- [BiGAMPAlgorithm.lean](Papers/arxiv_2303_04414/BiGAMPAlgorithm.lean) — Algorithm 1 (`Alg_BiG-AMP`) plug-in signal mean and
  variance updates (`Step_varP1`–`Step_meanP2`), scaled residual updates (`Step_varG`, `Step_meanG`),
  channel/signal pseudo-observation updates (`Step_varQ`–`Step_meanR`), stopping criterion, and EM
  hyper-parameter updates (`Eq_EM1`, `Step_varChGain`, `Step_meanChGain`) with disproof/repair of
  `Step_varN`.
- [SICAndCoding.lean](Papers/arxiv_2303_04414/SICAndCoding.lean) — Cyclic CRC encoding and error-detection characterization
  (`Eq_crcCodeSourced`, `Eq_crcCodeUnsourced`, `Eq_crc`, `Eq_crc2`), binary ID round-trip recovery,
  non-orthogonal SRA-URA one-bit mode dispatch (`Section VI-B`), exact SIC residual decomposition
  (`Eq_sigRes`) with disproof of `Eq_estErr`, pilot-based phase cancellation (`Step_phaseCorrect`),
  nearest-neighbor `M`-PSK demodulation (`Step_deMod`), sourced permutation recovery
  (`Step_estUpdate1`–`Step_estUpdate2`), and payload efficiency, `AER`, and `PUPE` (`Eq_metricURA`).
- [ComplexityAndURLLC.lean](Papers/arxiv_2303_04414/ComplexityAndURLLC.lean) — Computational complexity functions
  (`cmplt_amp`, `cmplt_ls`, `cmplt_svd`, `cmplt_init`, `cmplt_jcse`, `cmplt_basic`), multi-carrier
  and sub-band URLLC complexity (`cmplt_mc`, `Section VII`), 5G NR flexible frame slot/subframe
  durations (`Fig_FlxFrameStr`), adaptive transmit power control (ATPC) received-power equalization,
  `BER` (`Eq_BER`), non-coherent payload efficiency (`Eq_PE1`), and latency metrics (`Eq_delayNCD`,
  `Eq_delaySBD`).
- [Papers/arxiv_2303_04414/](Papers/arxiv_2303_04414/) — Umbrella module re-exporting all six files.

## Formalization Notes

This section documents mathematical statement discrepancies observed while formalizing Malong Ke,
Zhen Gao, Mingyu Zhou, Dezhi Zheng, Derrick Wing Kwan Ng, and H. Vincent Poor, *Next-Generation
URLLC with Massive Devices: A Unified Semi-Blind Detection Framework for Sourced and Unsourced
Random Access* (`manuscript.tex`, `arXiv:2303.04414v2`). Each
entry below is backed by a compiling counterexample and a repaired statement inside
`namespace Papers.arxiv_2303_04414` under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`).

### 1. Spike-and-Slab Log-Likelihood Ratio (`Eq_interVarL`, `manuscript.tex:735-736`)

- **Compiled statement**: In `manuscript.tex:735-736`, the log-likelihood ratio $\mathcal{L}$
  governing the posterior sparsity probability $\pi_{n,k}(u)$ in `Eq_postSparseRatio` is written
  with a positive sign on the third term:
  $$\mathcal{L} = \ln\frac{v_{n,k}^q(u)}{\tau_{n,k}(u) + v_{n,k}^q(u)}
    + \frac{|\hat{q}_{n,k}(u)|^2}{v_{n,k}^q(u)}
    + \frac{|\hat{q}_{n,k}(u) - \mu(u)|^2}{\tau_{n,k}(u) + v_{n,k}^q(u)}.$$
- **Discrepancy**: For a spike-and-slab prior $(1 - \gamma)\delta_0 + \gamma\,\mathcal{CN}(\mu,
  \tau)$ observed under circularly symmetric complex Gaussian noise $\mathcal{CN}(0, v^q)$, the
  ratio of the slab marginal density $\mathcal{CN}(\hat{q}; \mu, \tau + v^q)$ to the spike
  marginal density $\mathcal{CN}(\hat{q}; 0, v^q)$ has logarithm
  $$\ln\frac{v^q}{\tau + v^q} + \frac{|\hat{q}|^2}{v^q} - \frac{|\hat{q} - \mu|^2}{\tau + v^q},$$
  with a minus sign before the third term (and component-indexed mean $\mu_{n,k}(u)$). With the
  compiled plus sign, e.g. at $\tau = 1$, $v^q = 1$, $\mu = 2$, $\hat{q} = 0$, $\gamma = 1/2$, the
  compiled formula yields $\pi_{\mathrm{paper}} > 1/2$ even though the exact Bayesian posterior
  slab probability satisfies $\pi_{\mathrm{true}} < 1/2$.
- **Formalization**:
  - Counterexample: `Papers.arxiv_2303_04414.disproof_eq_interVarL`
    (`Papers/arxiv_2303_04414/BayesianJCSE.lean`).
  - Repaired formulation: `Papers.arxiv_2303_04414.spikeSlabTrueLLR` and
    `Papers.arxiv_2303_04414.spikeSlabPostRatio_trueLLR_eq_bayes`.

### 2. Discrete Constellation Posterior Mean and Variance (`Eq_postMeanSig`, `Eq_postVarSig`, `manuscript.tex:753-754`)

- **Compiled statements**: In `manuscript.tex:753-754`, the scalar MMSE mean and variance for a
  uniform discrete constellation $\{s_1, \dots, s_M\}$ under AWGN $\mathcal{CN}(0, v^r)$ are
  written with exponent $-\lvert s_m \rvert^2 - \frac{2\mathcal{R}(\hat{r}_{k,l}^*(u) s_m)}{v_{k,l}^r(u)}$,
  and `Eq_postVarSig` computes $\sum_m p_m \lvert s_m \rvert^2$ without subtracting
  $\lvert \hat{x}_{k,l}(u+1) \rvert^2$.
- **Discrepancies**:
  1. Expanding $-\lvert \hat{r} - s_m \rvert^2 / v^r$ and cancelling the common factor
     $\exp(-\lvert \hat{r} \rvert^2 / v^r)$ yields exponent
     $\frac{-\lvert s_m \rvert^2 + 2\mathcal{R}(\hat{r}^* s_m)}{v^r}$; the compiled equations
     omit division by $v^r$ on $-\lvert s_m \rvert^2$ and invert the sign of
     $2\mathcal{R}(\hat{r}^* s_m) / v^r$. Under BPSK $\{+1, -1\}$ at $\hat{r} = 1$, $v^r = 1$, the
     compiled mean `paperConstellationMean` is strictly negative whereas the Bayesian MMSE mean
     is strictly positive.
  2. `Eq_postVarSig` omits $-\lvert \hat{x}_{k,l}(u+1) \rvert^2$, computing the posterior second
     moment $\mathbb{E}[\lvert x \rvert^2 \mid \hat{r}]$ rather than the variance. Under BPSK
     $\{+1, -1\}$ ($M = 2$) at $\hat{r} = 1$, $v^r = 1$, the compiled formula evaluates to $1$
     whereas the exact Bayesian posterior variance is strictly less than $1$.
- **Formalization**:
  - Counterexamples: `Papers.arxiv_2303_04414.disproof_eq_postMeanSig` and
    `Papers.arxiv_2303_04414.disproof_eq_postVarSig`
    (`Papers/arxiv_2303_04414/BayesianJCSE.lean`).
  - Repaired formulation: `Papers.arxiv_2303_04414.discreteBayesMean`,
    `Papers.arxiv_2303_04414.discreteBayesVar`,
    `Papers.arxiv_2303_04414.discreteBayes_exponent_identity`, and
    `Papers.arxiv_2303_04414.discreteBayesVar_eq_secondMoment_sub_normSq`.

### 3. SIC Residual Estimation Error (`Eq_sigRes`, `Eq_estErr`, `manuscript.tex:805-814`)

- **Compiled statement**: In `manuscript.tex:805-814`, the residual signal after subtracting the
  prior SIC estimate $\hat{\mathbf{H}}^{j-1}\hat{\mathbf{X}}^{j-1}$ is decomposed as
  $\tilde{\mathbf{Y}}^j = [\mathbf{H}]_{:,\mathcal{A}^j}[\mathbf{X}]_{\mathcal{A}^j,:} + \hat{\mathbf{N}} + \mathbf{N}$
  with $\hat{\mathbf{N}} = (\mathbf{H}_0 - \hat{\mathbf{H}}_0)(\mathbf{X}_0 - \hat{\mathbf{X}}_0)$
  over the previously detected active index set $\hat{\mathcal{A}}^{j-1}$.
- **Discrepancy**: Algebraically,
  $$\mathbf{H}_0 \mathbf{X}_0 - \hat{\mathbf{H}}_0 \hat{\mathbf{X}}_0 =
    (\mathbf{H}_0 - \hat{\mathbf{H}}_0)(\mathbf{X}_0 - \hat{\mathbf{X}}_0)
    + (\mathbf{H}_0 - \hat{\mathbf{H}}_0)\hat{\mathbf{X}}_0
    + \hat{\mathbf{H}}_0(\mathbf{X}_0 - \hat{\mathbf{X}}_0),$$
  so `Eq_estErr` omits the two first-order cross terms $(\mathbf{H}_0 - \hat{\mathbf{H}}_0)\hat{\mathbf{X}}_0 + \hat{\mathbf{H}}_0(\mathbf{X}_0 - \hat{\mathbf{X}}_0)$.
  For instance, with $N = 3$, $K_0 = 1$, $K_r = 1$, $L = 3$ ($N > K_a = 2$, $L > K_a = 2$),
  non-zero BPSK signals $\hat{\mathbf{X}}_0 = \mathbf{X}_0 = [1,1,1]$, residual signal
  $\mathbf{X}_{\mathrm{rem}} = [1,-1,1]$, linearly independent channels
  $\mathbf{H}_0 = [2,0,0]^{\mathrm{T}}$, $\mathbf{H}_{\mathrm{rem}} = [0,1,0]^{\mathrm{T}}$,
  estimate $\hat{\mathbf{H}}_0 = [1,0,0]^{\mathrm{T}}$, and $\mathbf{N} = 0$, the compiled
  $\hat{\mathbf{N}}$ vanishes while the true residual error at entry $(0,0)$ is $1$.
- **Formalization**:
  - Counterexample: `Papers.arxiv_2303_04414.disproof_eq_estErr`
    (`Papers/arxiv_2303_04414/SICAndCoding.lean`).
  - Exact identity: `Papers.arxiv_2303_04414.sic_residual_exact` and
    `Papers.arxiv_2303_04414.sic_residual_activeSub`.

### 4. Per-User Probability of Error Formula (`Eq_metricURA`, `manuscript.tex:1517-1519`)

- **Compiled statement**: In `manuscript.tex:1516-1519`, PUPE is described in prose as *"the
  average fraction of transmitted messages not contained in the detected message list"*, and
  written as
  $$\mathrm{PUPE} = \frac{K_a - \lvert \mathcal{M} - \hat{\mathcal{M}} \rvert_c}{K_a}.$$
- **Discrepancy**: Since $\lvert \mathcal{M} - \hat{\mathcal{M}} \rvert_c$ counts the transmitted
  messages not in $\hat{\mathcal{M}}$, $(K_a - \lvert \mathcal{M} - \hat{\mathcal{M}} \rvert_c)/K_a$
  equals $1 - \lvert \mathcal{M} \setminus \hat{\mathcal{M}} \rvert / K_a$, which measures the
  correctly detected fraction rather than the error fraction $\lvert \mathcal{M} \setminus \hat{\mathcal{M}} \rvert / K_a$.
  When $K_a = 2$ and $\mathcal{M} = \hat{\mathcal{M}} = \{0, 1\}$ (zero missed messages), the true
  PUPE is $0$ whereas the compiled formula evaluates to $1$.
- **Formalization**:
  - Counterexample: `Papers.arxiv_2303_04414.disproof_eq_metricURA`
    (`Papers/arxiv_2303_04414/SICAndCoding.lean`).
  - Relation and corrected metric: `Papers.arxiv_2303_04414.truePupeMetric` and
    `Papers.arxiv_2303_04414.paperPupe_eq_one_sub_truePupe`.

### 5. EM Noise Variance Update (`Step_varN`, `manuscript.tex:690`)

- **Compiled statement**: In `manuscript.tex:690` (`Algorithm 1`, line 24), the expectation-maximization
  (EM) noise variance update is written as
  $$\sigma^2(u+1) = \frac{1}{NL}\sum_{n=1}^N \sum_{l=1}^L
    \left[\frac{\lvert y_{n,l} - \hat{p}_{n,l}(u)\rvert^2}{1 + v_{n,l}^p(u)/\sigma^2(u)}
    + \frac{\sigma^2(u) v_{n,l}^p(u)}{\sigma^2(u) + v_{n,l}^p(u)}\right].$$
- **Discrepancy**: Maximizing the expected complete-data log-likelihood (`Eq_EM1`, `manuscript.tex:768`)
  with respect to $\sigma^2$ sets $\sigma^2(u+1)$ to the average conditional second moment
  $\frac{1}{NL}\sum_{n,l}\mathbb{E}[\lvert y_{n,l} - z_{n,l}\rvert^2 \mid y_{n,l}; \hat{p}_{n,l}(u),
  v_{n,l}^p(u), \sigma^2(u)]$. Under the decoupled scalar Gaussian model
  $z_{n,l} \sim \mathcal{CN}(\hat{p}_{n,l}, v_{n,l}^p)$, $y_{n,l} \mid z_{n,l} \sim \mathcal{CN}(z_{n,l}, \sigma^2)$,
  the posterior of $z_{n,l}$ given $y_{n,l}$ has variance $v_{n,l}^z = \sigma^2 v_{n,l}^p / (\sigma^2 + v_{n,l}^p)$
  and bias $y_{n,l} - \hat{z}_{n,l} = (y_{n,l} - \hat{p}_{n,l}) / (1 + v_{n,l}^p / \sigma^2)$, giving
  $$\mathbb{E}[\lvert y_{n,l} - z_{n,l}\rvert^2 \mid y_{n,l}]
    = \frac{\lvert y_{n,l} - \hat{p}_{n,l}(u)\rvert^2}{\bigl(1 + v_{n,l}^p(u)/\sigma^2(u)\bigr)^2}
    + \frac{\sigma^2(u) v_{n,l}^p(u)}{\sigma^2(u) + v_{n,l}^p(u)},$$
  with a squared denominator $(1 + v_{n,l}^p/\sigma^2)^2$ on the first term rather than a first power.
  For instance, at $y = 2$, $\hat{p} = 0$, $\sigma^2 = 1$, $v^p = 1$, the exact conditional second moment
  equals $3/2$ whereas the compiled summand evaluates to $5/2$.
- **Formalization**:
  - Counterexample: `Papers.arxiv_2303_04414.disproof_step_varN`
    (`Papers/arxiv_2303_04414/BiGAMPAlgorithm.lean`).
  - Exact conditional second moment and repaired update:
    `Papers.arxiv_2303_04414.rxPosterior_condSqErr_eq`,
    `Papers.arxiv_2303_04414.trueEmNoiseVarTerm`, and
    `Papers.arxiv_2303_04414.trueEmNoiseVarUpdate`.
