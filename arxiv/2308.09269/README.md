# Formalization of `arXiv:2308.09269v2`: *Transition to anomalous dynamics in a simple random map*

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Transition to anomalous dynamics in a simple random map*
- **Author(s)**: Jin Yan, Moitrish Majumdar, Stefano Ruffo, Yuzuru Sato, Christian Beck, Rainer Klages
- **Copyright**: Copyright © 2023 Jin Yan, Moitrish Majumdar, Stefano Ruffo, Yuzuru Sato, Christian Beck, Rainer Klages (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.09269 (`arXiv:2308.09269v2`); DOI: https://doi.org/10.1063/5.0176310; Chaos 34, 023128 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all analytical definitions, equations, derivations, and mathematical
claims in `rds_arxiv.tex` (`arXiv:2308.09269v2`, Sections 2–3 and
Appendices A–E) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no
`sorry`, no custom axioms, and no megatheorems. Two local statement discrepancies in the source
preprint (Table I at $p = 2/3$ and Appendix B's spurious $(s - 1)$ normalization factor) are
proved via explicit counterexamples and sharply repaired in `Papers/arxiv_2308_09269/ErrataExamples.lean`
and documented in [Formalization Notes](#formalization-notes). Numerical C/MPFR and MATLAB simulation figures,
empirical histogram plots, and qualitative discussion in the conclusion/outlook are simulation
and prose commentary outside theorem scope.

Upstream canonical carriers reused from `Mathlib`, `TauCeti`, and `PaperLib`:
- `Dynamics.betaMap` and `Dynamics.measurePreserving_betaMap_parryMeasure`
  (`PaperLib.Dynamics.IntervalMap.BetaTransformation`) for the expanding branch $T_1(x) = s_1 x \bmod 1$
  and Lebesgue measure preservation of the doubling map at $p = 1$.
- `ProbabilityTheory.randomMapKernel`, `ProbabilityTheory.integral_bindProbMeasure_bcf`,
  `ProbabilityTheory.integral_randomMapKernel_bcf`, and
  `ProbabilityTheory.randomMapKernel_invariant_iff`
  (`PaperLib.Probability.MarkovChain.KrylovBogolyubov`) for the Markov random-map transition
  kernel and stationarity of `pelikanInvariantMeasure p` and $\delta_0$.
- `TauCeti.Probability.strong_law_ae_infinitePi` (`TauCeti.Probability.StrongLaw`) for
  almost-sure convergence of finite-time Lyapunov exponents under the i.i.d. Bernoulli($p$)
  process measure.
- `ProbabilityTheory.bernoulliMeasure`, `MeasureTheory.Measure.infinitePi`, `birkhoffSum`,
  `ordinaryHypergeometric`, `StrictConcaveOn`, `StrictConvexOn`, and Bochner/Lebesgue integration
  (`Mathlib`).

## Module Map

- [`Papers/arxiv_2308_09269/`](Papers/arxiv_2308_09269/): umbrella module re-exporting all eight
  formalization leaves.
- [`Basic.lean`](Papers/arxiv_2308_09269/Basic.lean): component maps `expandingBranch`, `contractingBranch`, `genStep`,
  `genOrbit`, `pelikanExpand`, `pelikanContract`, random step/word orbits, deterministic limits
  $p = 0, 1$, commutator $(T_2 T_1 - T_1 T_2)(x)$, Perron–Frobenius and expectation operators
  (`genTransferOp`, `pelikanTransferOp`, `genExpectOp`, `pelikanExpectOp`), and the dyadic and
  general $s$-ary partitions (`dyadicInterval`, `genInterval`).
- [`InvariantDensity.lean`](Papers/arxiv_2308_09269/InvariantDensity.lean): piecewise-constant invariant density
  `pelikanDensity`, amplitudes `pelikanAmplitude`, masses `pelikanMass`, recursion ratios,
  normalization $\sum_{n=0}^\infty r_n = 1$, Perron–Frobenius invariance, critical infinite density
  `pelikanCriticalDensity` at $p = 1/2$, monotonicity/boundedness regimes across $p = 2/3$, and
  the general symmetric slope family $s_1 = s = 1 / s_2$ (`genDensity`, `genTransferOp_genDensity`,
  `genCriticalDensity`, `genTransferOp_genCriticalDensity`, `tendsto_genDensity_div_half_right`,
  `not_summable_genCriticalMass`, boundedness regimes) (Sec. 2.2, Table I, Apps. A–B).
- [`CoarseDensity.lean`](Papers/arxiv_2308_09269/CoarseDensity.lean): coarse-grained midpoint interpolation curve
  `coarseDensity`, affine specialization at $p = 4/5$, limits $p \to 1^-$ and $p \to (1/2)^+$,
  strict anti-monotonicity, concavity/convexity change at $p = 4/5$, and symmetric-slope
  thresholds $p = s / (s + 1)$ and $p = s^2 / (s^2 + 1)$ (Secs. 2.2–2.3, Apps. A–B).
- [`GenLyapunov.lean`](Papers/arxiv_2308_09269/GenLyapunov.lean): local logarithmic slopes `genLogSlope`, branch
  differentiability `hasDerivAt_genStep`, finite-time Lyapunov exponents `genFiniteTimeLyapunov`,
  trajectory growth bounds, Strong Law convergence `ae_tendsto_genFiniteTimeLyapunov_bernoulli`,
  and almost-sure trajectory collapse to $0$ for $0 \le p < 1/2$ under symmetric slopes
  $s_1 = s = 1 / s_2$ (Sec. 2.3).
- [`LyapunovAndErgodicity.lean`](Papers/arxiv_2308_09269/LyapunovAndErgodicity.lean): Bernoulli step and process measures,
  normalizable invariant measure `pelikanInvariantMeasure`, critical infinite measures
  `pelikanCriticalMeasure` and `genCriticalMeasure`, dynamical time- and ensemble-averaged Lyapunov
  exponents ($\lambda_t = \lambda_e = (2p - 1)\ln 2$ for $p \in [0, 1] \setminus \{1/2\}$),
  strong-law convergence and almost-sure collapse for $p < 1/2$, finite-time chaotic transients,
  symmetric-slope dynamical exponent `genTimeAvgLyapunov`, shift-cocycle trajectory identity and
  `pelikanTransitionKernel` invariance (for both `pelikanInvariantMeasure` across $p \neq 1/2$ and
  $\delta_0$ across all $p \in [0, 1]$ including $p = 1/2$, via `ProbabilityTheory.randomMapKernel`),
  and centered Birkhoff sum weak ergodicity breaking criteria across stationary, arbitrary, and
  uniform initial ensembles as $p \to (1/2)^+$ vs. $p = 1$ (Secs. 2.3–2.4, Table I).
- [`MomentsAndExactACF.lean`](Papers/arxiv_2308_09269/MomentsAndExactACF.lean): stationary expectation `pelikanExpect`,
  dyadic integration decomposition, closed-form $m$-th moments `pelikanMoment_eq`, mean/variance,
  time-translation invariance `pelikanACF_time_translation`, and exact analytical position
  autocorrelation and normalized correlation functions for $k = 1, 2, 3$ and $p = 1$
  (Secs. 3.1–3.2, Apps. C–D).
- [`ApproxACF.lean`](Papers/arxiv_2308_09269/ApproxACF.lean): commutative (semi-Markovian) step operator `commOrbit`,
  binomial approximation `approxACF`, exact rational formulas for $k = 2, 3$, general-$k$
  representation via Gauss hypergeometric functions ${}_2F_1$ (`approxACF_eq_paper`, even and odd
  $k$ specializations), and exact general-$k$ doubling-map decay $(1/12)(1/2)^k$ at $p = 1$
  (Sec. 3.3, App. E).
- [`ErrataExamples.lean`](Papers/arxiv_2308_09269/ErrataExamples.lean): compiling counterexamples and sharp repairs for the
  two local discrepancies in `arXiv:2308.09269v2` (Table I at $p = 2/3$ and Appendix B's $(s - 1)$
  normalization factor).
- [Formalization Notes](#formalization-notes): detailed documentation of both local source statement discrepancies.

## Formalization Notes

All items below concern compiled statements in `rds_arxiv.tex`
(`arXiv:2308.09269v2`, Jin Yan, Moitrish Majumdar, Stefano Ruffo, Yuzuru Sato, Christian Beck,
and Rainer Klages, *Transition to anomalous dynamics in a simple random map*, DOI
`10.1063/5.0176310`, `Chaos 34, 023128 (2024)`). Both discrepancies are local and sharply
repaired in the formalization (`Papers/arxiv_2308_09269/ErrataExamples.lean`), under standard Lean
axioms.

### 1. Table I boundary boundedness at $p = 2 / 3$

- **Location**: `rds_arxiv.tex:634` (Section 2.3, Table I, `arXiv:2308.09269v2`).
- **Compiled statement**: Table I classifies the closed lower-endpoint parameter interval
  $1 > p \ge \frac{2}{3}$ as having an invariant density $\rho_p(x)$ that is "bounded and
  normalisable".
- **Formalization note**: At the boundary value $p = \frac{2}{3}$, the Pelikan invariant
  density $\rho_{2/3}$ is indeed a normalizable Perron–Frobenius fixed point of total mass $1$,
  with ratio $2(1 - p) / p = 1$. Consequently, its dyadic amplitudes grow linearly as
  $a_n = (n + 1) / 2$ on the dyadic subintervals $I_n = [2^{-(n+1)}, 2^{-n})$, so
  $\rho_{2/3}(3 / 2^{n+2}) = (n + 1) / 2 \to \infty$ as $n \to \infty$ and $\rho_{2/3}$ is
  unbounded above on $(0, 1)$. Boundedness holds precisely on the half-open interval
  $p \in (2/3, 1]$, while unboundedness holds on $(1/2, 2/3]$.
- **Lean verification**:
  - `Papers.arxiv_2308_09269.pelikanDensity_two_thirds_dyadicMidpoint` and
    `Papers.arxiv_2308_09269.pelikanDensity_two_thirds_unbounded_witness` establish explicit
    evaluation $(n + 1) / 2$ at $3 / 2^{n+2} \in (0, 1)$ and witnesses strictly exceeding any real
    bound $M$.
  - `Papers.arxiv_2308_09269.pelikanDensity_bddAbove_of_mem_Ioc` establishes the sharp bound
    $\rho_p(x) \le (2p - 1) / (3p - 2)$ on $(0, 1)$ throughout $p \in (2/3, 1]$.
  - `Papers.arxiv_2308_09269.errata_table1_two_thirds_unbounded` packages the complete
    counterexample and sharp $(2/3, 1]$ repair under standard Lean axioms.

### 2. Appendix B spurious $(s - 1)$ normalization factor

- **Location**: `rds_arxiv.tex:1189-1201` (Appendix B, "Derivation of the convexity change for a general case", `arXiv:2308.09269v2`).
- **Compiled statement**: For general symmetric slopes $s_1 = s = 1 / s_2$ (with $s \ge 2$),
  Appendix B writes the normalization condition as
  $1 = \sum_{j=0}^\infty r_j = a_0 \frac{p}{(s - 1)(2p - 1)}$, leading to
  $a_0 = \frac{(s - 1)(2p - 1)}{p}$,
  $a_n = \frac{(s - 1)(2p - 1)}{s - (s + 1)p}\left[-1 + \left(\frac{s(1 - p)}{p}\right)^{n+1}\right]$,
  and $A_s(p) = \frac{(s - 1)(2p - 1)}{(s + 1)p - s}$.
- **Formalization note**: Since the subinterval length is
  $s^{-n} - s^{-(n+1)} = \frac{s - 1}{s^{n+1}}$, the subinterval mass satisfies
  $r_n = \frac{s - 1}{s^{n+1}} a_n$. The factor $(s - 1)$ cancels in the geometric summation
  $\sum_{n=0}^\infty r_n = a_0 \frac{p}{2p - 1}$, so unit normalization gives
  $a_0 = \frac{2p - 1}{p}$ (independent of $s$), $a_n = \frac{2p - 1}{p} \sum_{j=0}^n
  \left(\frac{s(1 - p)}{p}\right)^j$, and $A_s(p) = \frac{2p - 1}{(s + 1)p - s}$. Including an
  extra factor $(s - 1)$ in $a_0$ scales all masses by $s - 1$, yielding total mass
  $\sum_{n=0}^\infty r_n^{\mathrm{paper}} = s - 1 \neq 1$ whenever $s \neq 2$ (for example,
  summing to $2 \neq 1$ at $s = 3, p = 1$). Note that at $s = 2$ (the Pelikan case),
  $s - 1 = 1$, so the main Pelikan formulas are unaffected.
- **Lean verification**:
  - `Papers.arxiv_2308_09269.hasSum_paperUnnormGenMass` and
    `Papers.arxiv_2308_09269.tsum_paperUnnormGenMass_ne_one` prove that the unnormalized
    Appendix B masses sum to $s - 1 \neq 1$ for every $s > 1$ with $s \neq 2$ and
    $p \in (1/2, 1]$.
  - `Papers.arxiv_2308_09269.hasSum_genMass` and `Papers.arxiv_2308_09269.tsum_genMass_eq_one`
    (in `Papers/arxiv_2308_09269/InvariantDensity.lean`) establish exact unit normalization
    $\sum_{n=0}^\infty r_n = 1$ for the repaired amplitudes and masses, while
    `Papers.arxiv_2308_09269.genCoarseDensity_midpoint` confirms midpoint interpolation with
    the repaired prefactor $A_s(p)$.
  - `Papers.arxiv_2308_09269.errata_appendixB_unnormalized_mass` gives the concrete witness at
    $s = 3, p = 1$ with total mass $2 \neq 1$ vs. repaired mass $1$ under standard Lean axioms.
