# Formalization of *Memory Efficient And Minimax Distribution Estimation Under Wasserstein Distance Using Bayesian Histograms* (`arXiv:2307.10099v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of Peter Matthew Jacobs, Lekha Patel, Anirban Bhattacharya, and Debdeep Pati, *Memory Efficient And Minimax Distribution Estimation Under Wasserstein Distance Using Bayesian Histograms* (`arXiv:2307.10099v1`, July 2023).

All formalized definitions, theorems, counterexamples, and repairs are verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Scope

Every compiled mathematical definition, assumption, auxiliary result, lemma, and theorem of `arXiv:2307.10099v1` is formalized inside `namespace Papers.arxiv_2307_10099`, including:

- **Section 1 & Section 2** (`UnitCube.lean`, `BayesianHistogram.lean`): the metric space $[0, 1)^d$ under the $\ell^p$ metric ($1 \le p \le \infty$), regular grid cells, $v$-Wasserstein distance $W_v$, the Bayesian histogram model with Dirichlet prior on $[b_n]^d$ bins, Dirichlet–multinomial conjugacy, and the posterior mean histogram $\bar{P}_n$.
- **Section 3 & Appendices A–B** (`DyadicPartitions.lean`, `ConcentrationBounds.lean`, `FrequentistRate.lean`, `CentralContraction.lean`, `PosteriorContraction.lean`):
  - Definitions 1–2 (nested partition sequences and partition resolution), Result 3.1 (multiresolution Wasserstein upper bound), and Lemma 1 (`nestedPartitionDetails`, nested dyadic grid partitions);
  - Results 3.2–3.3 (multinomial and Dirichlet $\ell^1$ concentration inequalities);
  - Assumptions 1–2 (resolution sequence $k_n$ and prior total-mass bound) and Theorem 1 (`frequentistDwasser`, minimax frequentist $W_v$ convergence rate of $\bar{P}_n$ across $d < 2v$, $d = 2v$, and $d > 2v$);
  - Lemma 2 (`closeInParamHelper`, with a sharp sample-size threshold repair in the critical regime $d = 2v$; see [Formalization Notes](#formalization-notes)) and Theorem 2 (`contractionAroundCentralEstimatorDwasser`, posterior contraction around $\bar{P}_n$ in almost-sure and $L^1$ senses);
  - Theorem 3 (`concludingTheoremDwasser_l1` and `concludingTheoremDwasser`, posterior contraction around $P_0$ in $L^1$ and in probability), together with joint non-vacuity instantiations on the uniform distribution `unitCubeVolume d p` across all three dimension regimes (`nonvacuity_lowDim`, `nonvacuity_criticalDim`, `nonvacuity_highDim`).
- **Section 4** (`MemoryEfficiency.lean`): the discretized cell-representative estimator $\tilde{P}_n$ (including cell-center specialization) achieving the same uniform minimax $W_v$ rate, symmetric prior parameterizations in all three regimes, the streaming memory bound in $d < 2v$, and one-sample and two-sample Wasserstein distance estimation bounds.
- **Section 5 & Appendix C** (`HaarWavelet.lean`): the $d$-dimensional Haar wavelet basis, Lemma 3 (`nwbLemma`, equivalence of the Niles-Weed–Berthet histogram with the zero-prior Bayesian histogram posterior mean) and asymptotic bin-count comparison, the 1D histogram CDF and repaired quantile inversion (see [Formalization Notes](#formalization-notes)), and the Split density.

Empirical numerical simulations, timing benchmarks, and diagnostic plots in Section 5 (Figures 1–4) are outside the scope of formalization. Three minor repairable discrepancies identified in the compiled LaTeX source (in Lemma 2 for $d = 2v$ at small $n$, the intermediate display Eq. (B.18) in the proof of Theorem 2, and the 1D quantile indicator in Eq. (5.1)) are documented with formal counterexamples and sharp repairs in [Formalization Notes](#formalization-notes); Theorems 1, 2, and 3 hold verbatim.

## Module Map

- [Papers/arxiv_2307_10099/](Papers/arxiv_2307_10099/): top-level export module re-exporting all nine submodules.
- [UnitCube.lean](Papers/arxiv_2307_10099/UnitCube.lean): `UnitCube d p`, $\ell^p$ metric and diameter, `GridIdx`, `gridCell`, `binIndex`, `unitCubeVolume`, `ProbSpace`, and `wassersteinDist`.
- [ConcentrationBounds.lean](Papers/arxiv_2307_10099/ConcentrationBounds.lean): Result 3.2 (`multinomialConcentration`) and Result 3.3 (`dirichletConcentration`, partition variants).
- [DyadicPartitions.lean](Papers/arxiv_2307_10099/DyadicPartitions.lean): Definitions 1–2 (`IsNestedPartitionSeq`, `partitionResolution`), Result 3.1 (`wassersteinMultiRes`), and dyadic grid partitions with Lemma 1 (`nestedPartitionDetails`, `dyadicCell`, `wassersteinDist_rpow_le_dyadic`).
- [BayesianHistogram.lean](Papers/arxiv_2307_10099/BayesianHistogram.lean): `AsymptoticLe`, `AsymptoticEquiv`, `histogramDensity`, `histogramMeasure`, `psiMap`, `knSeq`, `KnSeq`, `bnSeq`, `PriorTotalBound`, `binCount`, `posteriorHistogramMeasure`, `posteriorMeanHistogram`, and Dirichlet–multinomial conjugacy (`dirichlet_histogram_conjugacy`).
- [HaarWavelet.lean](Papers/arxiv_2307_10099/HaarWavelet.lean): $d$-dimensional Haar wavelets, Lemma 3 (`nwbLemma`), bin-count asymptotics, 1D histogram CDF/quantile inversion (`eq_6_1_quantile_counterexample`, `histQuantile1D_repaired`, `histCDF1D_histQuantile1D_repaired`), and `splitDensity`.
- [FrequentistRate.lean](Papers/arxiv_2307_10099/FrequentistRate.lean): `frequentistRate` and Theorem 1 (`frequentistDwasser_rpow`, `frequentistDwasser_uniform`, `frequentistDwasser_uniform_pi`, `frequentistDwasser`, `frequentistDwasser_pi`).
- [MemoryEfficiency.lean](Papers/arxiv_2307_10099/MemoryEfficiency.lean): `discretizedHistogram`, `discretizedHistogramCenter`, Theorem 1 for discretized estimators (`frequentistDwasser_discretized_uniform`, `frequentistDwasser_discretized`, `frequentistDwasser_discretizedCenter`), symmetric prior bounds, `streaming_memory_bound`, and Wasserstein distance estimation (`estWassDist_rate`, `estWassDist_twoSample_rate`).
- [CentralContraction.lean](Papers/arxiv_2307_10099/CentralContraction.lean): `C1Min`, `C2Min`, `C3Min`, `tauThreshold`, repaired Lemma 2 (`closeInParamHelper`), literal counterexample (`closeInParamHelper_literal_counterexample`), Eq. (B.18) counterexample (`eq_B19_step_counterexample`), and Theorem 2 (`contractionAroundCentralEstimatorDwasser_ae`, `contractionAroundCentralEstimatorDwasser`).
- [PosteriorContraction.lean](Papers/arxiv_2307_10099/PosteriorContraction.lean): `epsilonThreshold`, Theorem 3 (`concludingTheoremDwasser_l1`, `concludingTheoremDwasser`), and intended-domain joint non-vacuity theorems (`nonvacuity_lowDim`, `nonvacuity_criticalDim`, `nonvacuity_highDim`).

## Source & Attribution

- **Title**: *Memory Efficient And Minimax Distribution Estimation Under Wasserstein Distance Using Bayesian Histograms*
- **Authors**: Peter Matthew Jacobs, Lekha Patel, Anirban Bhattacharya, Debdeep Pati
- **Copyright**: Copyright © 2023 Peter Matthew Jacobs, Lekha Patel, Anirban Bhattacharya, Debdeep Pati (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.10099 (`arXiv:2307.10099v1`, arXiv math.ST, 2023)
- **License**: Creative Commons Attribution 4.0 International (CC BY 4.0), https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode). Provided as-is without warranties (see CC BY 4.0 Section 5).
- **Adaptation Notice**: This Lean 4 formalization and accompanying documentation are an AI-generated adaptation derived from the original preprint (`arXiv:2307.10099v1`), translating and verifying its mathematical definitions, theorems, and proofs in Lean 4 with the minor repairs noted in [Formalization Notes](#formalization-notes). No endorsement by the original authors is implied.

## Formalization Notes

This file records three minor, repairable discrepancies identified in the compiled LaTeX source of Peter Matthew Jacobs, Lekha Patel, Anirban Bhattacharya, and Debdeep Pati, *Memory Efficient And Minimax Distribution Estimation Under Wasserstein Distance Using Bayesian Histograms* (`arXiv:2307.10099v1`). All main theorems (Theorems 1, 2, and 3) hold verbatim. Each counterexample and repair below is formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Small-sample threshold in Lemma 2 for the critical regime $d = 2v$

- **Source location**: Lemma 2, `memory_efficiency/appendix.tex:168-207` (`arXiv:2307.10099v1`).
- **Issue**: In the $d = 2v$ branch, the proof bounds $K_n = \lceil \log_2(n^{1/d}) \rceil$ by $\frac{2}{d \log 2} \log n$ (`appendix.tex:204`). While $\lceil x \rceil \le 2x$ holds for all $x \ge 1/2$, it fails for $0 < x < 1/2$, i.e., for $1 < n < 2^{d/2}$, where $K_n = 1 > \frac{2}{d \log 2} \log n$. Consequently, the literal statement of Lemma 2 for all $n \in \mathbb{N}$ with $C_2 \ge \frac{2}{d \log 2}$ does not hold when $1 < n < 2^{d/2}$.
- **Formal counterexample**: `Papers.arxiv_2307_10099.closeInParamHelper_literal_counterexample` (`CentralContraction.lean`), at $d = 4$, $v = 2$, $n = 2$, $\gamma = 2$, $C_2 = \frac{2}{4 \log 2}$, uniform $\alpha_j = 1/160$, and explicit probability simplex vectors $\pi_1, \pi_2$ satisfying all levelwise $\ell^1$ hypotheses while violating the claimed upper bound.
- **Sharp repair**: Requiring $n = 1$ or $2^d \le n^2$ (equivalently $n = 1$ or $n \ge 2^{d/2}$) in the $d = 2v$ regime makes $K_n \le \frac{2}{d \log 2} \log n$ and Lemma 2 hold sharply for all $d \ge 1$ and $v \ge 1$, proved in `Papers.arxiv_2307_10099.closeInParamHelper` (`CentralContraction.lean`). Since $2^d \le n^2$ holds eventually as $n \to \infty$, all downstream results (Theorems 2 and 3) are unaffected.

---

### 2. Scaling direction in intermediate display Eq. (B.18) in the proof of Theorem 2

- **Source location**: Proof of Theorem 2, Eq. (B.18), `memory_efficiency/appendix.tex:252-256` (`arXiv:2307.10099v1`).
- **Issue**: Moving from
  $$\sum_{k=1}^{K_n} \frac{1}{2^{(k-1)v}} S_k \ge \frac{1}{2} d^{-v/p} \tau_n(d, v)^v$$
  to an event involving $\sum_{k=1}^{K_n} \frac{1}{2^{kv}} S_k$ requires dividing both sides by $2^v$ (since $2^{-(k-1)v} = 2^v \cdot 2^{-kv}$), which yields threshold $2^{-(v+1)} d^{-v/p} \tau_n(d, v)^v$ rather than $2^{v-1} d^{-v/p} \tau_n(d, v)^v$. For $v \ge 1$ and positive threshold, $2^{-(v+1)} < 2^{v-1}$, so the claimed event inclusion and probability inequality reverse.
- **Formal counterexample**: `Papers.arxiv_2307_10099.eq_B19_step_counterexample` (`CentralContraction.lean`), showing for $d = 1$, $v = 2$, $K = 1$, $T = 1/2$ under $\mathrm{Dir}(1, 1)$ that the event $\{2^{-2} S_1 \ge 2^{2-1} T\}$ has probability $0$ whereas $\{2^0 S_1 \ge \frac{1}{2} T\}$ has strictly positive probability.
- **Repair**: Theorem 2 itself (`contractionAroundCentralEstimatorDwasser`) holds verbatim with the paper's original constants $C_4, C_5, C_6$ (in fact for any positive constants). Applying the repaired Lemma 2 with intermediate exponent $\gamma' = (1 + \gamma) / 2 \in (1, \gamma)$ absorbs the factor $2^{-(v+1)}$ eventually in $n$ because $(\log n)^{\gamma' - \gamma} \to 0$, yielding the deterministic bound $\Pi_n(\{W_v(P, \bar{P}_n) \ge \tau_n\} \mid Y) \le K_n (\log n)^{-\gamma'} \to 0$ in `Papers.arxiv_2307_10099.posterior_contraction_central_deterministic_bound` and `Papers.arxiv_2307_10099.contractionAroundCentralEstimatorDwasser` (`CentralContraction.lean`).

---

### 3. Uniform bin indicators in the 1D histogram quantile formula Eq. (5.1)

- **Source location**: Section 5.1, Eq. (5.1), `memory_efficiency/6simulations.tex:20-23` (`arXiv:2307.10099v1`).
- **Issue**: The displayed quantile formula for a 1D histogram density with weights $\hat{\pi}_{1, b_n}, \dots, \hat{\pi}_{b_n, b_n}$ on $[0, 1)$ selects bin $j$ via the uniform indicator $\mathbb{I}((j-1)/b_n \le z < j/b_n)$ instead of the cumulative-probability interval $\sum_{t < j} \hat{\pi}_{t, b_n} \le z < \sum_{t \le j} \hat{\pi}_{t, b_n}$. Whenever the histogram weights are non-uniform, the literal formula fails to invert the histogram CDF $F_{\bar{P}_n}$ and can even output negative values outside $[0, 1]$.
- **Formal counterexample**: `Papers.arxiv_2307_10099.eq_6_1_quantile_counterexample` (`HaarWavelet.lean`), showing for $b = 2$, $\hat{\pi} = (1/4, 3/4)$, and $z = 3/8 \in (0, 1)$ that the literal Eq. (5.1) formula evaluates to $3/4$, whose histogram CDF is $5/8 \ne 3/8$.
- **Sharp repair**: Replacing the uniform bin intervals with the cumulative-weight intervals $\sum_{t < j} \hat{\pi}_{t, b_n} \le z < \sum_{t \le j} \hat{\pi}_{t, b_n}$ defines `Papers.arxiv_2307_10099.histQuantile1D_repaired` (`HaarWavelet.lean`), which satisfies exact CDF inversion (`histCDF1D_histQuantile1D_repaired`) and equals the generalized inverse $\inf \{x \in [0, 1] \mid F_{\bar{P}_n}(x) \ge z\}$ (`histQuantile1D_repaired_eq_sInf`) for all strictly positive probability weights.
