# Higher-Order Allan Variance for Atomic Clocks of Arbitrary Order (`arXiv:2302.05556v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical foundations, stationarizing aggregation characterization,
and analytical higher-order Allan variance theory of arbitrary-order atomic clock models from
`arXiv:2302.05556v3` (`manuscript4.0.tex`).

## Formalization Notes

All definitions, intermediate lemmas (Lemma 1 and Lemma 2), main theorems
(Theorem 1, Theorem 2, and Theorem 3), and closed-form third-order Allan
and Hadamard variance identities (equations `(24a)`, `(24b)`, and `N = n`) in
`arXiv:2302.05556v3` (`manuscript4.0.tex`) hold as stated under the
paper's standing hypotheses. One asymptotic remainder exponent in the proof of Theorem 3 requires a
minor correction recorded below.

### 1. Subleading asymptotic remainder in the proof of Theorem 3 (`manuscript4.0.tex:1191`)

- **Source location**: `arXiv:2302.05556v3`,
  `manuscript4.0.tex`, line 1191 (proof of Theorem 3, Section IV.C).
- **Note**: For `N < n`, the proof writes the expansion of $\sigma_N^2(\tau; t)$ as
  $$\sigma_N^2(\tau; t) = \frac{\bigl(\gamma_{N+1}^{(N)}\bigr)^2}{r_0^{(N)}} \rho_{(N+1)(N+1)}^{(n)} q_n^2 t^{2n - 2N - 1} + o\bigl(t^{2n - 2N - 2}\bigr).$$
  Because $\sigma_N^2(\tau; t)$ is a polynomial of degree $2n - 2N - 1$ in $t \ge 0$, the remaining
  terms have degree at most $2n - 2N - 2$, so the remainder is $O(t^{2n - 2N - 2})$ (equivalently
  $o(t^{2n - 2N - 1})$) rather than $o(t^{2n - 2N - 2})$. Under the paper's standing assumptions
  ($q_i \ne 0$ for all $i$, line 297, and $\tau > 0$), the $t^{2n - 2N - 2}$ term is strictly
  nonzero in general; in particular, at $n = 3$ and $N = 2$ (where $2n - 2N - 2 = 0$), equation
  `(24a)` (line 1208) gives
  $$\sigma_2^2(\tau; t) - \frac{1}{2} q_3^2 \tau^2 t = \frac{1}{2} c_3^2 \tau^2 + q_1^2 \tau^{-1} + \frac{1}{3} q_2^2 \tau + \frac{23}{60} q_3^2 \tau^3 > 0,$$
  which does not tend to $0$ as $t \to \infty$ (i.e., is not $o(1)$).
- **Lean counterexample**: `Papers.arxiv_2302_05556.not_higherOrderAllanVar_sub_leading_isLittleO`
  in `Papers/arxiv-2302.05556/AllanVariance.lean` exhibits an explicit witness on the canonical
  $3$-dimensional glued Wiener space (`piGluedWienerProcess (Fin 3)`, `piGluedWienerMeasure (Fin 3)`)
  with $n = 3$, $N = 2$, $\tau = 1$, $c = (1, 2, 3)$, and $q = (1, 1, 1)$ (satisfying $q_i \ne 0$
  for every $i$), proving that the subleading remainder is not $o(t^{2 \cdot 3 - 2 \cdot 2 - 2})$.
- **Sharp formal repair**: `Papers.arxiv_2302_05556.higherOrderAllanVar_sub_leading_isBigO` and
  `Papers.arxiv_2302_05556.higherOrderAllanVar_sub_leading_isLittleO` in
  `Papers/arxiv-2302.05556/AllanVariance.lean` prove for all $1 \le N < n$ and $\tau > 0$ that the
  subleading remainder is $O(t^{2n - 2N - 2})$ and hence $o(t^{2n - 2N - 1})$, which suffices for
  `tendsto_higherOrderAllanVar_atTop` and Theorem 3 (`higherOrderAllanVar_timeIndependent_iff`).

## Source & Attribution

- **Title**: *Higher-Order Allan Variance for Atomic Clocks of Arbitrary Order: Mathematical Foundation*
- **Author(s)**: Takayuki Ishizaki, Taichi Ichimura, Takahiro Kawaguchi, Yuichiro Yano, Yuko Hanado
- **Copyright**: Copyright © 2023 Takayuki Ishizaki, Taichi Ichimura, Takahiro Kawaguchi, Yuichiro Yano, Yuko Hanado (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.05556 (`arXiv:2302.05556`, version formalized: `arXiv:2302.05556v3`); DOI: https://doi.org/10.1088/1681-7575/ad02fe; Metrologia 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, intermediate lemmas, main theorems, and closed-form Section IV.D examples in
`arXiv:2302.05556v3` are formalized and verified under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`). No custom axioms or external `megatheorem`s are
used.

- Numerical table entries in `Table 1` and the logarithmic plot in `Fig. 2` (`coefficients2.pdf`)
  of `manuscript4.0.tex` are numerical illustrations rather than formal symbolic claims; the exact
  analytical rational coefficients for $N = 2, 3$ (`1/3`, `23/60`, `1/6`, `11/120`) and the closed
  formulas for general $N, m$ are formally proved.
- One asymptotic remainder exponent slip in the proof of Theorem 3 (`manuscript4.0.tex:1191`) is
  documented with a formal counterexample and adjusted formulation in `## Formalization Notes`.

## Module Map

- **`Papers.arxiv_2302_05556`** (`Papers/arxiv_2302_05556/`): Umbrella module re-exporting
  all seven submodules below.
- **`Papers/arxiv-2302.05556/Coefficients.lean`**:
  - Binomial weights `binomialAggWeights`, iterated forward-difference expansion
    `fwdDiff_iter_eq_sum_binomialAggWeights`, and explicit $N = 2, 3$ formulas.
  - Rectangular Vandermonde matrix `clockVandermonde` and kernel characterizations
    `clockVandermonde_mulVec_eq_zero_iff_of_lt` and `clockVandermonde_mulVec_rev_eq_zero_iff`.
  - Normalization constant `allanNormConst`, noise coefficients `allanCoeff` (including exact
    values for $N = 2, 3$), drift coefficients `allanGamma`, and Lemma 2
    (`allanGamma_eq_zero_iff`) via Stirling numbers of the second kind.
- **`Papers/arxiv-2302.05556/StateMatrix.lean`**:
  - Continuous-time drift matrix `clockDriftMatrix`, output matrix `clockOutputMatrix`, noise
    covariance `clockNoiseCov`, transition matrix `clockTransitionMatrix`, polynomial expansion
    `clockTransitionMatrix_eq_sum`, Cayley–Hamilton annihilation `clockTransitionMatrix_sub_one_pow_eq_zero`,
    covariance integrals `clockDiscreteNoiseCov`, and iterated time integrals
    `iteratedTimeIntegral`.
- **`Papers/arxiv-2302.05556/IIDGaussian.lean`**:
  - Discrete-time scalar and vector IID Gaussian processes (`IsIIDGaussianProcess`,
    `IsIIDGaussianVecProcess`, Definition 1), equivalence with mean-zero i.i.d. Gaussian sequences
    (`isIIDGaussianProcess_iff_iIndepFun`, `isIIDGaussianVecProcess_iff_iIndepFun`), disjoint-block
    linear aggregation invariance, almost-sure strong law (`IsIIDGaussianProcess.strong_law_ae`),
    and non-vacuity/sharpness witnesses.
- **`Papers/arxiv-2302.05556/IteratedBrownian.lean`**:
  - $L^2$ and pathwise theory of arbitrary-order iterated Brownian time integrals
    `iteratedBrownianL2`, shifted independent Brownian processes `shiftBrownian`, orthogonality and
    moment identities `inner_iteratedBrownianL2`, and closed Gaussian submodules
    `gaussianSpanSubmodule`.
- **`Papers/arxiv-2302.05556/ClockProcess.lean`**:
  - Continuous-time clock state `clockState` and reading `clockReading` (integral and
    state-space models), integrated SDE equivalence `clockState_integral_sde_ae`, semigroup
    propagation `clockState_add_ae`, sampled discrete-time model `discreteClockState` /
    `discreteClockReading` / `discreteClockNoise`, exact second-moment formula
    `integral_clockState_mul_eq_sum` (Lemma 1), and discrete noise
    IID Gaussianity `isIIDGaussianVecProcess_discreteClockNoise`.
- **`Papers/arxiv-2302.05556/Stationarizing.lean`**:
  - Linearly aggregated process `aggregatedClockProcess` (Section III.A), forward-difference
    identity `aggregatedClockProcess_binomial_eq_fwdDiff`, uncorrelated decomposition
    `aggregatedClockProcess_eq_add_ae`, and Theorem 1: existence
    (`exists_weights_isIIDGaussianProcess_iff`, `exists_all_ne_zero_weights_isIIDGaussianProcess_iff`),
    essential uniqueness at $N = n$ (`unique_weights_isIIDGaussianProcess_eq`), and joint
    non-vacuity witness `exists_nontrivial_stationarizedClockProcess`.
- **`Papers/arxiv-2302.05556/AllanVariance.lean`**:
  - Higher-order Allan variance `higherOrderAllanVar` (Definition 2) and
    low-order specializations `higherOrderAllanVar_two` and `higherOrderAllanVar_three`.
  - Complete analytical expression `higherOrderAllanVar_eq` (Theorem 2).
  - Polynomial representation `higherOrderAllanPoly`, leading-degree characterization, and Theorem 3
    time-independence criterion `higherOrderAllanVar_timeIndependent_iff`.
  - Section IV.D formulas (`higherOrderAllanVar_eq_sum_of_eq`, `higherOrderAllanVar_orderThree_two`,
    `higherOrderAllanVar_orderThree_three`), joint non-vacuity witness
    `exists_nontrivial_higherOrderAllanVar`, and proof-step asymptotic repair
    (`higherOrderAllanVar_sub_leading_isBigO`, `not_higherOrderAllanVar_sub_leading_isLittleO`).
