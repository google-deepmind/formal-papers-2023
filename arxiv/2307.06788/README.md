# Formalization of Michelen–Vu (`arXiv:2307.06788`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of Marcus Michelen and Xuan-Truong Vu,
*Almost sure behavior of the zeros of iterated derivatives of random polynomials*
(`arXiv:2307.06788`, `main.tex`), proved completely under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Almost sure behavior of the zeros of iterated derivatives of random polynomials*
- **Author(s)**: Marcus Michelen, Xuan-Truong Vu
- **Copyright**: Copyright © 2024 Marcus Michelen, Xuan-Truong Vu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.06788v1 (`arXiv:2307.06788`); DOI: https://doi.org/10.1214/24-ecp596; Electronic Communications in Probability
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

Every definition, intermediate lemma, proposition, fact, corollary, and Theorem 1.1 of the paper
is formalized on canonical `Mathlib` and `PaperLib` carriers inside
`namespace Papers.arxiv_2307_06788`. All supporting analytic and probabilistic foundations in
`PaperLib/` are proved unconditionally under standard Lean axioms:

- `PaperLib.Analysis.Complex.MobiusPotential` (`ENNReal.logMinus`, `ENNReal.logPlus`,
  `Complex.mobiusModulus`, rational Jensen inequality `Complex.circle_max_log_ratPoly_le`)
- `PaperLib.Analysis.Complex.MobiusUniqueness` (Angst–Malicet–Poly one-sided Möbius potential
  uniqueness `Complex.amp_sphere_measure_eq_of_lintegral_logMinus_le`)
- `PaperLib.Probability.Combinatorics.Decoupling` (Costello–Tao–Vu decoupling inequality
  `ProbabilityTheory.ctv_decoupling_prod_rpow_le` and sharpness counterexample)
- `PaperLib.Probability.Concentration.MultivariateEsseen` and
  `PaperLib.Probability.Concentration.ComplexMultivariateEsseen` (multivariate Esseen small-ball
  bounds `ProbabilityTheory.esseen_multivariate_complex_smallBall_le` under non-degeneracy)

Three minor statement-level hypothesis omissions in `main.tex` (in
Lemma 1.3, Lemma 2.1, and Fact 3.1) are repaired in the main formalization and documented with
standard-Lean-axioms counterexample theorems in [`Errata.lean`](Papers/arxiv_2307_06788/Errata.lean) and under
[Formalization Notes](#formalization-notes) below.

## Formalization Notes

Three intermediate statements in `main.tex` omit auxiliary hypotheses
that are implicitly satisfied where applied in the proof of Theorem 1.1. Each literal omission is
verified by an explicit counterexample theorem under standard Lean axioms in
[`Errata.lean`](Papers/arxiv_2307_06788/Errata.lean), and the sharpened statements needed for Theorem 1.1 are proved in
full:

1. **Lemma 1.3 (`lem:small-ball-n2`, `main.tex:211-214`)**:
   - **Compiled source statement**: States that for $\mu$ without finite support, $k \in \mathbb{N}$,
     $L = 2^{k+2} k$, and all pairwise distinct $(z_1, \dots, z_L) \in \mathbb{C}^L$,
     $\mathbb{P}(|S_n(z_j)| \le 1 \text{ for all } j \in [L]) \le C / n^2$, where "$C > 0$ depends on
     $k$ and $\mu$" (omitting dependence on $(z_1, \dots, z_L)$ as well as $k \ge 1$).
   - **Counterexample (`Papers.arxiv_2307_06788.not_small_ball_n2_uniform_in_points`)**: Taking
     $(Z_j)_{j \ge 0}$ i.i.d. uniform on $[0, 1] \subseteq \mathbb{C}$ (continuous, hence lacking
     finite support), $k = 1$, $L = 8$, and $z_m = n + m + 2$ ($m = 0, \dots, 7$), every root lies
     at distance at least $n$ from $z_m$ almost surely, so $|S_n(z_m)| \le 1$ almost surely and
     $\mathbb{P}(|S_n(z_m)| \le 1 \text{ for all } m) = 1 > C / n^2$ once $n^2 > C$.
   - **Repaired theorem**: `Papers.arxiv_2307_06788.small_ball_n2` in
     [`Anticoncentration.lean`](Papers/arxiv_2307_06788/Anticoncentration.lean) assumes $1 \le k$ and places $\exists C > 0$
     inside the quantifier over $(z_1, \dots, z_L)$.

2. **Lemma 2.1 (`lem:CTV`, `main.tex:244-247`)**:
   - **Compiled source statement**: States the Costello–Tao–Vu decoupling inequality for random
     variables $(Y_1, \dots, Y_r)$ and an independent copy $(Y'_1, \dots, Y'_r)$ with the same joint
     distribution, omitting mutual independence of $(Y_1, \dots, Y_r)$.
   - **Counterexample (`Papers.arxiv_2307_06788.not_ctv_decoupling_without_indep`)**: Taking $r = 2$,
     $Y_0 = Y_1 \sim \mathrm{Ber}(1/2)$, an independent copy $Y'_0 = Y'_1 \sim \mathrm{Ber}(1/2)$, and
     $E = \{y : y_0 = y_1\}$, $(Y'_0, Y'_1)$ is an independent copy of $(Y_0, Y_1)$ with the same
     joint distribution, yet
     $\mathbb{P}(\forall \alpha \subseteq [2], Y^\alpha \in E)^{1/4} = (1/2)^{1/4} < 1 = \mathbb{P}(Y \in E)$.
   - **Repaired theorem**: `Papers.arxiv_2307_06788.ctv_decoupling` in
     [`Anticoncentration.lean`](Papers/arxiv_2307_06788/Anticoncentration.lean) (via
     `ProbabilityTheory.ctv_decoupling_prod_rpow_le`) includes mutual independence `iIndepFun Y P`.

3. **Fact 3.1 (`fact:Jensen`, `main.tex:326-329`)**:
   - **Compiled source statement**: States the Möbius Jensen inequality for $S = Q/P$ without
     requiring $\deg Q \le \deg P$ (and omits $ad - bc \ne 0$, $\|a\| \ne \|c\|$, non-vanishing at
     $\psi^{-1}(0)$ rather than $0$, and no roots on $\psi^{-1}(C(0, 1))$).
   - **Counterexample (`Papers.arxiv_2307_06788.not_jensen_mobius_of_deg_gt`)**: Taking
     $P(X) = X - 2$, $Q(X) = (X - 2)^2$ ($\deg Q = 2 > 1 = \deg P$), and
     $\psi(z) = z / (10 z + 1)$ satisfies $P(0) \ne 0$, $Q(0) \ne 0$, $\psi^{-1}(0) = 0$,
     $ad - bc = 1 \ne 0$, $\|a\| = 1 \ne 10 = \|c\|$, and no zeros on $\psi^{-1}(C(0, 1))$, yet
     $\sum_\rho \log_- |\psi(\rho)| - \sum_\zeta \log_- |\psi(\zeta)| = \log(21/2) > \log(19/18)
     \ge \max_{z \in \psi^{-1}(C(0, 1))} \log |S(z)| - \log |S(\psi^{-1}(0))|$.
   - **Repaired theorem**: `Papers.arxiv_2307_06788.jensen_mobius_ratDerivRatio_le` in
     [`PotentialEstimates.lean`](Papers/arxiv_2307_06788/PotentialEstimates.lean) (via `Complex.circle_max_log_ratPoly_le`)
     explicitly carries $\deg Q \le \deg P$ (which holds for $Q = P_n^{(k)}$, $P = P_n$ with $k \le n$)
     together with the Möbius and non-vanishing conditions.

## Module Map

- [`Papers/arxiv_2307_06788/`](Papers/arxiv_2307_06788/): umbrella module exporting all paper
  modules.
- [`Defs.lean`](Papers/arxiv_2307_06788/Defs.lean): standing definitions of $P_n$, $P_n^{(k)}$, $S_n$, empirical root
  measures $\mu_n$ and $\nu_n^{(k)}$ on $\mathbb{C}$ and $\widehat{\mathbb{C}} = \mathrm{OnePoint}\;\mathbb{C}$,
  finite-support predicate `HasFiniteSupport`, threshold $L(k) = 2^{k+2} k$, and small-ball/pole
  event `IsSmallOrPole`.
- [`PotentialEstimates.lean`](Papers/arxiv_2307_06788/PotentialEstimates.lean): rational Jensen bound (`Fact 3.1`,
  `jensen_mobius_ratDerivRatio_le`), Apollonius circle parametrization of $\psi^{-1}(C(0, 1))$,
  fixed-center potential bound (`Lemma 3.2`), and single-transformation SLLN (`Fact 3.4`).
- [`Anticoncentration.lean`](Papers/arxiv_2307_06788/Anticoncentration.lean): Costello–Tao–Vu decoupling (`Lemma 2.1`,
  `ctv_decoupling`), high-dimensional linear anti-concentration (`Proposition 2.2`,
  `amp_linear_anticoncentration`), alternating-sum bound (`Lemma 2.3`, `Corollary 2.4`),
  algebraic non-degeneracy (`Fact 2.5`), and $O(n^{-2})$ small-ball bound (`Lemma 1.3`,
  `small_ball_n2`).
- [`ProductNullSets.lean`](Papers/arxiv_2307_06788/ProductNullSets.lean): joint product-space potential bound (`Lemma 3.2`,
  `upper_bound_potential`, `upper_bound_potential_mobius`) and anti-concentration null set
  (`Lemma 3.3`, `anti_con_application_of_smallBall`).
- [`ClusterInequality.lean`](Papers/arxiv_2307_06788/ClusterInequality.lean): Möbius uniqueness wrapper (`Lemma 1.2`,
  `amp_sphere_equality`), joint product SLLN (`Fact 3.4`, `lln_application_joint`), Möbius
  pullback of Lemma 3.3 (`anti_con_application_mobius`), and cluster-point equality/inequality
  (`Lemma 3.5`, `cluster_point_eq_sphereLaw`, `cluster_inequality`).
- [`MainTheorem.lean`](Papers/arxiv_2307_06788/MainTheorem.lean): finite-support convergence
  (`tendsto_derivRootEmpiricalSphereMeasure_of_hasFiniteSupport`), $k = 0$ convergence
  (`tendsto_derivRootEmpiricalSphereMeasure_zero`), and Theorem 1.1 on $\widehat{\mathbb{C}}$ and
  $\mathbb{C}$ (`main_theorem_sphere`, `main_theorem`).
- [`Errata.lean`](Papers/arxiv_2307_06788/Errata.lean): explicit counterexamples under standard Lean axioms for the three
  statement-level omissions in Lemma 1.3, Lemma 2.1, and Fact 3.1.
