# Reducing Aggregate Electric Vehicle Battery Capacity through Sharing (`arXiv:2304.10461v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the chance-constrained electric vehicle (EV) battery capacity planning
framework with and without a shared range-extender battery resource.

## Source & Attribution

- **Title**: *Reducing Aggregate Electric Vehicle Battery Capacity through Sharing*
- **Author(s)**: Polina Alexeenko, Vasileios Charisopoulos
- **Copyright**: Copyright © 2023 Polina Alexeenko, Vasileios Charisopoulos (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.10461 (`arXiv:2304.10461v2`); arXiv eess.SY (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, optimization formulations, theorems, allocation rules, algorithms,
scenario approximations, and appendix analyses in `arXiv:2304.10461v2` are formalized inside
`namespace Papers.arxiv_2304_10461` and proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`):

- **System model and chance-constrained formulations** (`formulation.tex`, Section 2): non-shared
  problem `(P-NS)` and its aggregate quantile formula (Eq. (2)), shared allocation problem
  `(P-S)`, and validity/budget conditions for allocation rules (Section 2.3).
- **Tractable inner approximation** (`results.tex`, Section 3.1): convexity of the aggregate
  shortfall constraint in `(P-SI)` and its scenario approximation (Eq. (6)), Definition 3.1 of
  shortfall-minimizing allocation rules (Eq. (3)), and Theorem 3.1 showing that every feasible
  solution of `(P-SI)` is feasible for `(P-S)` under any shortfall-minimizing allocation rule,
  together with `sInf` capacity comparisons.
- **Scenario approximation & conservatism reduction** (`results.tex`, Section 3): Calafiore–Campi
  $O((N / (1 - \alpha)) \log(1 / \delta))$ sample complexity for `(P-SI)` and `(P-S)` on closed
  convex domains and under Tikhonov regularization (`ScenarioApprox.lean`), pushforward bridge from
  arbitrary probability spaces `(Ω, P, ξ)` to `Measure (Fin N → ℝ)`, and end-to-end wiring with
  the binary-search and multi-trial conservatism-reduction routines (`ConservatismReduction.lean`).
- **Concrete allocation rules** (`results.tex`, `study_results.tex`, Section 4.2): budget validity,
  measurability, and the shortfall-minimizing property for proportional, arrival-ordered
  first-come first-served (FCFS), and shortfall-sorted utilitarian allocation rules (together with
  satisfaction-cardinality optimality of utilitarian allocation), plus a counterexample showing equal
  allocation is not shortfall-minimizing (Footnote 2).
- **Conservatism-reduction algorithms** (`results.tex`, Section 3.2): empirical client and system
  reliability estimators, bracket-narrowing and termination invariants for the binary search routine
  (Algorithm 2), and minimum-reliability trial selection (Algorithm 1).
- **Appendix analyses** (`appendix.tex`): bilinear constraint equivalence and nonconvexity for
  two-driver proportional allocation (Appendix A), sharp $\sigma$-sub-Gaussian concentration via
  Gaussian log-Sobolev/Herbst and $\Omega(N\sigma)$ capacity savings in the independent Gaussian
  benchmark (Appendix B), and Hoeffding/union-bound sample complexity for empirical reliability
  estimation (Appendix C, Eq. (9)).

Numerical plots from the empirical Puget Sound mobility dataset study (`data_model.tex` and
Figures 1–3 in `study_results.tex`) are empirical illustrations rather than mathematical theorems
and are not part of the formalization.

## Formalization Notes

The formalization preserves all results in `arXiv:2304.10461v2` and records the following minor
preprint statement refinements alongside formal counterexamples to literal readings:

1. **Strict vs. non-strict `(P-NS)` quantile attainment under atoms (`formulation.tex:14-27`,
   Section 2.1, Problem `(P-NS)` and Eq. (2))**:
   - **Preprint statement**: `(P-NS)` is written with strict chance constraints
     $\Pr(\xi_i < x_i) \ge \alpha_i$, while Eq. (2) gives optimal individual capacities as
     $x_i^* = F_i^{-1}(\alpha_i)$.
   - **Counterexample**: When the marginal distribution `P.map (ξ i)` places positive mass at its
     `α_i`-quantile (e.g. a Dirac mass at `0` with `α = 1 / 2`), `quantileCapacity` evaluates to `0`
     and fails the strict inequality `Pr(ξ_0 < 0) ≥ 1 / 2`
     (`Papers.arxiv_2304_10461.not_isFeasibleNonSharedStrict_quantileCapacity_dirac` in
     `InnerApprox.lean`).
   - **Resolution**: `quantileCapacity` attains the exact minimum for the non-strict formulation
     (`isLeast_nonSharedCapacity_quantileCapacity`, `sInf_nonSharedCapacity_eq`), equals the
     exact infimum `sInf` of strict `(P-NS)` capacities for arbitrary marginals
     (`sInf_nonSharedStrictCapacity_eq`), and is directly strictly feasible whenever each marginal
     assigns zero mass to its quantile point
     (`isFeasibleNonSharedStrict_quantileCapacity_of_measure_singleton_zero`, `_of_noAtoms`,
     `_of_continuous_cdf`).

2. **First-come first-served (FCFS) cumulative sum index (`study_results.tex:20-32`)**:
   - **Preprint statement**: For an arrival-order permutation $\pi : [N] \to [N]$, the FCFS rule is
     written with threshold condition $\sum_{j=1}^{\pi(i)} (\xi_j - x_j)_+ \le s$, summing over
     raw driver indices $j \le \pi(i)$ rather than over drivers arriving at or before position
     $\pi(i)$.
   - **Counterexample**: For $N = 2$, $\pi = (1\; 2)$ ($\pi(1) = 2, \pi(2) = 1$), $x = (0, 0)$,
     $\xi = (0, 3)$, and $s = 2$, the literal threshold at $i = 2$ evaluates
     $\sum_{j=1}^{1} (\xi_j - x_j)_+ = 0 \le 2$, assigning $f_2 = 3 > s$ and violating the
     shared capacity budget $\sum_{i=1}^2 f_i \le s$
     (`Papers.arxiv_2304_10461.not_isValidAllocation_fcfsLiteralRule` in
     `AllocationRules.lean`).
   - **Resolution**: Summing over drivers arriving at or before driver $i$'s position,
     $\sum_{k : \pi(k) \le \pi(i)} (\xi_k - x_k)_+ \le s$, restores budget validity, measurability,
     and the shortfall-minimizing property for every permutation $\pi$ (`fcfsRule`,
     `isValidAllocation_fcfsRule`, `isShortfallMinimizing_fcfsRule`, `measurable_fcfsRule`).

3. **Utilitarian cumulative sum index and tie-breaking (`study_results.tex:36-49`)**:
   - **Preprint statement**: The utilitarian rule uses a sorting permutation $\pi^\star$ described via
     the biconditional $\pi^\star(i) \le \pi^\star(j) \iff (\xi_i - x_i)_+ \le (\xi_j - x_j)_+$ and
     writes the cumulative threshold as $\sum_{j=1}^{\pi^\star(i)} (\xi_j - x_j)_+ \le s$.
   - **Counterexamples**: Whenever two distinct drivers have equal shortfall, no bijection can
     satisfy the bidirectional inequality (`not_exists_perm_iff_shortfall_le_of_tie`); furthermore,
     summing over raw driver indices `j ≤ π.symm i` (`utilitarianLiteralRule`) fails
     satisfaction-count optimality on $N = 3$, $x = (0, 0, 0)$, $\xi = (1, 2, 1)$, $s = 2$
     (`utilitarianLiteralRule_satisfied_lt_utilitarianRule`,
     `not_maximizes_satisfied_utilitarianLiteralRule`), even though it remains valid and
     shortfall-minimizing (`isValidAllocation_utilitarianLiteralRule`,
     `isShortfallMinimizing_utilitarianLiteralRule`).
   - **Resolution**: Using a stable sorting permutation `π := Tuple.sort (fun j ↦ shortfall (x j) (ξ j))`
     ensures monotone nondecreasing shortfalls (`utilitarianRule_sort_monotone`), and summing over
     sorted positions `π.symm k ≤ π.symm i` (`utilitarianRule`) yields budget validity, the
     shortfall-minimizing property, measurability, and satisfaction-count optimality
     (`utilitarianRule_maximizes_satisfied`).

4. **Gaussian tail threshold and savings algebraic factors (`appendix.tex:62-73`)**:
   - **Preprint statement**: In the independent Gaussian benchmark
     $\bm{\xi} \sim \mathcal{N}(\mu\bm{1}, \sigma^2 I_N)$ with $\mathsf{opt}_{\mathrm{ns}}^* =
     N\mu(1 + \sigma)$, the tail bound $\exp(-c t^2 / (\sigma^2 N)) \le 1 - \alpha$ is solved
     with $t \asymp \sigma\sqrt{N}\log(\frac{1}{1-\alpha})$ (omitting the square root on the
     logarithm), and when subtracting $\mathsf{opt}_{\mathrm{s}}^*$ from
     $\mathsf{opt}_{\mathrm{ns}}^*$ in `appendix.tex:72-73`, the leading coefficient inside
     $N\sigma(\cdots)$ is printed as $1$ instead of $\mu$ alongside an extra factor of $\sigma$
     in the last term.
   - **Counterexamples**: Substituting $t = K \sigma \sqrt{N} \log(\frac{1}{1-\alpha})$ violates
     $\exp(-c t^2 / (\sigma^2 N)) \le 1 - \alpha$ for all
     $\alpha \in (0, 1 - \exp(-1 / (c K^2)))$ (`not_exp_tail_le_of_log_threshold`), and when
     $0 < \mu < 1/\sqrt{2\pi}$ the aggregate capacity difference is strictly negative for all
     $N \ge 1$ (`gaussian_capacity_reduction_false_of_small_mean` in `GaussianBenchmark.lean`).
   - **Resolution**: Using Gaussian log-Sobolev/Herbst concentration yields sharp
     $\sigma$-sub-Gaussianity (`hasSubgaussianMGF_halfNormal`), exact feasibility of
     $(x_i = \mu, s = \frac{N\sigma}{\sqrt{2\pi}} + \sigma\sqrt{2 N \log(\frac{1}{1-\alpha})})$
     for `(P-SI)` and `(P-S)` across all $\alpha \in (0, 1)$ (`gaussian_innerApprox_feasible`,
     `gaussian_shared_feasible`), and the exact/asymptotic `sInf` capacity savings
     $N\sigma(\mu - \frac{1}{\sqrt{2\pi}} - \sqrt{\frac{2\log(1/(1-\alpha))}{N}})$, which is
     $\Omega(N\sigma)$ whenever $\mu > \frac{1}{\sqrt{2\pi}}$ (`gaussian_capacity_reduction_omega`,
     `gaussian_capacity_reduction_sInf_innerApprox`, `gaussian_capacity_reduction_sInf_shared`,
     `gaussian_capacity_reduction_sInf_shared_nonneg`).

## Module Map

- [`Papers/arxiv_2304_10461/`](Papers/arxiv_2304_10461/): Root export module importing all
  submodules below.
- [`Papers/arxiv_2304_10461/Defs.lean`](Papers/arxiv_2304_10461/Defs.lean): Individual and aggregate shortfall, allocation
  rules, validity and shortfall-minimizing predicates, feasibility predicates for `(P-NS)`,
  `(P-S)`, `(P-SI)`, and scenario approximations, quantile capacities, and relative capacity
  reduction.
- [`Papers/arxiv_2304_10461/InnerApprox.lean`](Papers/arxiv_2304_10461/InnerApprox.lean): Quantile optimality for `(P-NS)`,
  convexity of `(P-SI)` and its scenario feasible set, and Theorem 3.1 (`inner_approx_feasible` and
  `sInf_sharedCapacity_le_sInf_innerApprox`).
- [`Papers/arxiv_2304_10461/AllocationRules.lean`](Papers/arxiv_2304_10461/AllocationRules.lean): Proportional, FCFS,
  utilitarian (with greedy satisfaction-count optimality and measurability), and equal allocation
  rules.
- [`Papers/arxiv_2304_10461/Algorithms.lean`](Papers/arxiv_2304_10461/Algorithms.lean): Empirical reliability estimator,
  binary search invariants and termination (`binarySearchRun`), and multi-trial selection
  (`selectMinReliabilityTrial`).
- [`Papers/arxiv_2304_10461/GaussianBenchmark.lean`](Papers/arxiv_2304_10461/GaussianBenchmark.lean): Appendix B half-normal
  expectation, sharp $\sigma$-sub-Gaussianity via Gaussian log-Sobolev/Herbst, Gaussian
  `(P-SI)`/`(P-S)` feasibility, `sInf` and relative $\Omega(N\sigma)$ capacity reduction, and
  formal refutations of the literal preprint tail threshold and savings coefficients.
- [`Papers/arxiv_2304_10461/AppendixAnalysis.lean`](Papers/arxiv_2304_10461/AppendixAnalysis.lean): Appendix A two-driver
  proportional nonconvexity and Appendix C Hoeffding/union-bound empirical reliability sample
  complexity.
- [`Papers/arxiv_2304_10461/ScenarioApprox.lean`](Papers/arxiv_2304_10461/ScenarioApprox.lean): Calafiore–Campi scenario
  approximation sample complexity for `(P-SI)` and `(P-S)` on closed convex sets and under
  Tikhonov regularization.
- [`Papers/arxiv_2304_10461/ConservatismReduction.lean`](Papers/arxiv_2304_10461/ConservatismReduction.lean): Pushforward
  bridge from arbitrary probability spaces `(Ω, P, ξ)` to `Measure (Fin N → ℝ)`, end-to-end wiring
  between `Algorithms` and `ScenarioApprox`, and unconditional non-degenerate scenario/algorithm
  witnesses.
