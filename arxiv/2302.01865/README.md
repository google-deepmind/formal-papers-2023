# Formalization of "On a Weighted Series of the Hurwitz Zeta Function" (`arXiv:2302.01865`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *On a Weighted Series of the Hurwitz Zeta Function*
- **Author(s)**: Matthew Fox, Chaitanya Karamchedu
- **Copyright**: Copyright © 2023 Matthew Fox, Chaitanya Karamchedu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.01865 (`arXiv:2302.01865v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete Lean 4 formalization of every compiled definition, lemma, proposition, theorem, displayed identity, and application in Matthew Fox and Chaitanya Karamchedu, *"On a Weighted Series of the Hurwitz Zeta Function"* (`arXiv:2302.01865v1`, `Hurwitz.tex`), placed inside `namespace Papers.arxiv_2302_01865` and exported through [`Papers/arxiv_2302_01865/`](Papers/arxiv_2302_01865/).

All definitions reuse canonical `Mathlib` and `PaperLib` carriers (`fwdDiff`, `Lagrange.dividedDiff`, `Polynomial ℝ`, `Polynomial.bernoulli`, `bernoulli'`, `Polynomial.euler`, `eulerNumber`, `riemannZeta`, and `lerchZeta`). Every statement is proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and non-vacuity witnesses for every hypothesis bundle.

## Formalization Notes

1. **First parameter of the Lerch zeta function in Lemma 7 (`Hurwitz.tex`:323, 337) and Theorem 4 (`Hurwitz.tex`:195, 387), `arXiv:2302.01865`:**
   - Under Eq. (8) (`Hurwitz.tex`:179), $L(\lambda, s, x) \coloneqq \sum_{n \ge 0} \exp(2\pi i \lambda n)(n + x)^{-s}$.
   - Lemma 7 and Theorem 4 write $L(-1, s - \ell, x + 1)$ for $\sum_{k \ge 1} (-1)^{k+1} (k + x)^{-(s - \ell)} = \sum_{n \ge 0} (-1)^n (n + x + 1)^{-(s - \ell)}$. Since $\exp(2\pi i (-1) n) = 1$, $L(-1, s - \ell, x + 1) = \zeta(s - \ell, x + 1)$ is non-alternating, whereas $(-1)^n = \exp(2\pi i (1/2) n)$ corresponds to $\lambda = 1/2$.
   - At $a = 0$, $x = 0$, $s = 3$ (all standing and local hypotheses satisfied), $\mathcal{Z}_-(3, 0, 0) = -\frac{7}{8}\zeta(3)$ whereas the literal $L(-1, 3, 1)$ formula yields $-\zeta(3)$, and the Lemma 7 left-hand side equals $\frac{3}{4}\zeta(3)$ whereas the literal $L(-1, 3, 1)$ right-hand side equals $\zeta(3)$.
   - Compiling counterexamples: `Papers.arxiv_2302_01865.weightedHurwitzMinus_literal_lerch_neg_one_ne` and `Papers.arxiv_2302_01865.dirichlet_hurwitz_euler_literal_lerch_neg_one_ne` (`MainSeriesIdentities.lean`). Repaired identities with $\lambda = 1/2$: `Papers.arxiv_2302_01865.dirichlet_hurwitz_euler` (`ConvergenceAndPolynomials.lean`) and `Papers.arxiv_2302_01865.weightedHurwitzMinus_eq` (`MainSeriesIdentities.lean`).

2. **Strict supremum inequality in Eq. (5) (`Hurwitz.tex`:153), `arXiv:2302.01865`:**
   - For every fixed $s \in \Omega_\epsilon = \{s \in \mathbb{C} : \operatorname{Re}(s) > 2 + \epsilon\}$ ($\epsilon > 0$) and $n \ge 1$, the strict pointwise bound $\left|\sum_{k=1}^n \zeta(s, k)\right| < \sum_{k=1}^n \zeta(2 + \epsilon, k)$ holds (`Papers.arxiv_2302_01865.norm_sum_hurwitzZetaReal_lt` in `MainSeriesIdentities.lean`).
   - Taking the supremum over $s \in \Omega_\epsilon$ yields equality rather than strict inequality as $s \to 2 + \epsilon$ along the real axis; `Papers.arxiv_2302_01865.not_iSup_norm_sum_hurwitzZetaReal_lt` (`BohrMollerupWitnesses.lean`) refutes the strict `<` with $\sup_{s \in \Omega_\epsilon}$.

3. **Higher-order convexity parity for $p = 0$ in Proposition 3 (`Hurwitz.tex`:141–144), Lemma 2 (`Hurwitz.tex`:235–246), Proposition 4 (`Hurwitz.tex`:205–212), and proof assertions (`Hurwitz.tex`:245, 248), `arXiv:2302.01865`:**
   - For $Q \in \mathbb{R}[X]$ with leading coefficient $\omega_\ell > 0$ and $s > \ell + 2$, $Q(x)\zeta(s, x)$ is positive and eventually $0$-concave (decreasing) and $1$-convex (convex), so solutions to $\Delta f(x) = Q(x)\zeta(s, x)$ are eventually **$0$-convex** (increasing) and **$1$-concave** (concave); no eventually $0$-concave solution exists (symmetrically, for $\omega_\ell < 0$, no eventually $0$-convex solution exists). Thus the $p = 0$ case of the literal `eventually p-concave` (resp. `p-convex`) uniqueness statements holds vacuously (`not_exists_eventuallyPConcave_zero_poly_hurwitzZeta`, `not_exists_eventuallyPConvex_zero_poly_hurwitzZeta_neg`, `not_exists_eventuallyPConcave_zero_hurwitzZeta` in `BohrMollerupWitnesses.lean`), while $p = 1$ is non-vacuous and witnessed by `polyZetaParticular s Q`.
   - Both the literal $p \in \{0, 1\}$ uniqueness theorems and the sharp non-vacuous $p = 0$ parity counterparts (`eventuallyPConvex_zero_*`, `eventuallyPConcave_zero_*` in `BohrMollerupApplications.lean`) are proved along with non-vacuity witnesses for both $p = 1$ and the sharp $p = 0$ parity (`BohrMollerupWitnesses.lean`).
   - Explicit counterexamples are also provided for the intermediate proof claims at `Hurwitz.tex`:245 (`not_eventuallyPConvex_zero_monomial_mul_hurwitzZetaR`: $\omega x^a \zeta(s, x)$ is not $0$-convex for $\omega > 0$) and `Hurwitz.tex`:248 (`not_eventuallyPConvex_one_X_mul_hurwitzZetaR_three_halves`: $x \zeta(3/2, x)$ is not $1$-convex; `not_eventuallyPConvex_zero_one_mul_hurwitzZetaR`: $\zeta(2, x)$ is not $0$-convex).
   - Minor notation note: Lemma 2 (`Hurwitz.tex`:237) writes $s > \ell + 2$ where line 245 clarifies $s > a + 2$ for the monomial exponent $a \in \mathbb{N}$.

4. **Domain positivity guard in Lemma 1 (`Hurwitz.tex`:226–232), `arXiv:2302.01865`:**
   - Under the paper's convention that $\mathbb{N}$ includes $0$, the literal quantifier $x \in \mathbb{R}_+ \cup \{0\}$, $k \in \mathbb{N}$ in Lemma 1 permits the boundary point $k = 0, x = 0$, at which the $n = 0$ summand $(n + k + x)^{-s}$ is undefined.
   - Our formalization `Papers.arxiv_2302_01865.hurwitzZetaReal_nat_add` (`Defs.lean`) adds the domain guard `0 < (k : ℝ) + x`, covering all $k \ge 1, x \ge 0$ and all $k = 0, x > 0$ while excluding the undefined $k = 0, x = 0$ case.

## Module Map

| File | Role |
| :--- | :--- |
| [`Papers/arxiv_2302_01865/`](Papers/arxiv_2302_01865/) | Root module exporting all seven submodules |
| [`Defs.lean`](Papers/arxiv_2302_01865/Defs.lean) | Forward differences $\Delta^n$ (`fwdDiff`), divided differences (`Lagrange.dividedDiff`), (eventual) $p$-convexity/$p$-concavity, Hurwitz/Lerch zeta (`lerchZeta`), Lemma 1, and $\mathcal{Z}_\pm(s, a, x)$ |
| [`HigherOrderConvexity.lean`](Papers/arxiv_2302_01865/HigherOrderConvexity.lean) | Low-order divided differences, equivalences for $p \in \{-1, 0, 1\}$, neighborhood characterization, Theorem 1, and Newton interpolation remainder bounds |
| [`HigherOrderBohrMollerup.lean`](Papers/arxiv_2302_01865/HigherOrderBohrMollerup.lean) | Theorem 2 for all $p \in \mathbb{N}$, all-$p$ witnesses, and Proposition 1 |
| [`ConvergenceAndPolynomials.lean`](Papers/arxiv_2302_01865/ConvergenceAndPolynomials.lean) | Convergence and holomorphy of $\sum_{k \ge 1} \zeta(s, k) = \zeta(s - 1)$ (Eqs. (4)–(5)), Lemma 3, triangular rearrangement (Eq. (11)), and Lemmas 4–7 |
| [`MainSeriesIdentities.lean`](Papers/arxiv_2302_01865/MainSeriesIdentities.lean) | Theorem 3, $x = 0$ Riemann zeta specialization, Theorem 4 (repaired to $\lambda = 1/2$), $\lambda = -1$ counterexamples, strict pointwise Eq. (5) bound, and Paris-sum decompositions |
| [`BohrMollerupApplications.lean`](Papers/arxiv_2302_01865/BohrMollerupApplications.lean) | Particular solution $F_{s,Q}(x)$ for `Q : Polynomial ℝ`, Proposition 4, Lemma 2, Proposition 3, Proposition 2, and sharp $p = 0$ parity theorems |
| [`BohrMollerupWitnesses.lean`](Papers/arxiv_2302_01865/BohrMollerupWitnesses.lean) | Hurwitz zeta bounds and derivatives, asymptotic monotonicity/convexity of $Q(x)\zeta(s, x)$, full non-vacuity witnesses across all parities and $p \in \{0, 1\}$, source-note refutations, and converse Paris-sum expansions |

## Source-to-Lean Correspondence

| Source Item (`Hurwitz.tex`) | Lean Declaration (`namespace Papers.arxiv_2302_01865`) | Module |
| :--- | :--- | :--- |
| Section 1, forward difference $\Delta$ (line 84) | `forwardDiff`, `iterForwardDiff` | `Defs.lean` |
| Section 1, Theorem 1 (lines 85–88) | `bohrMollerup_additive`, `exists_bohrMollerup_additive_solution` | `HigherOrderConvexity.lean` |
| Section 1, Definition 1 ($p$-convexity / eventual $p$-convexity, lines 103–105) | `dividedDiff`, `IsPConvexOn`, `IsPConcaveOn`, `EventuallyPConvex`, `EventuallyPConcave`, `EventuallyMonotone` | `Defs.lean` |
| Section 1, Definition 1 ($p \in \{-1, 0, 1\}$ & neighborhood characterizations) | `isPConvexOn_neg_one_iff`, `isPConvexOn_zero_iff`, `isPConvexOn_one_iff` (+ concave), `eventuallyPConvex_iff_exists_open_convex_nhd` | `HigherOrderConvexity.lean` |
| Section 1, Theorem 2 & Eq. (2) (lines 108–115) | `marichalZenaidiApprox`, `marichalZenaidi_of_eventuallyPConvex`, `marichalZenaidi_of_eventuallyPConcave`, `eq_add_of_marichalZenaidi_eventuallyPConvex`, `eq_add_of_marichalZenaidi_eventuallyPConcave`, `exists_marichalZenaidi_eventuallyPConvex`, `exists_marichalZenaidi_eventuallyPConcave` | `HigherOrderConvexity.lean`, `HigherOrderBohrMollerup.lean` |
| Section 1, Hurwitz zeta $\zeta(s, x)$ (lines 120–122) | `hurwitzZetaReal`, `hurwitzZetaR`, `hasSum_hurwitzZetaReal`, `hasSum_hurwitzZetaR` | `Defs.lean` |
| Section 1, Proposition 1 (lines 124–127) | `eventuallyMonotone_neg_rpow_solutions`, `exists_eventuallyMonotone_neg_rpow_solution` | `HigherOrderBohrMollerup.lean` |
| Section 1, Proposition 2 & Eq. (3) (lines 130–138) | `eventuallyMonotone_hurwitzZeta_solutions`, `exists_eventuallyMonotone_hurwitzZeta_solution` | `BohrMollerupApplications.lean`, `BohrMollerupWitnesses.lean` |
| Section 1, convexity of $\zeta(s, x)$ (line 140) | `antitoneOn_hurwitzZetaR`, `convexOn_hurwitzZetaR` | `BohrMollerupWitnesses.lean` |
| Section 1, Proposition 3 (lines 141–144) | `eventuallyPConcave_hurwitzZeta_solutions`, `eventuallyPConvex_zero_hurwitzZeta_solutions`, `exists_isPConcaveOn_hurwitzZeta_solution`, `exists_eventuallyPConcave_one_hurwitzZeta_solution`, `exists_eventuallyPConvex_zero_hurwitzZeta_solution`, `not_exists_eventuallyPConcave_zero_hurwitzZeta` | `BohrMollerupApplications.lean`, `BohrMollerupWitnesses.lean` |
| Section 1, Eq. (4) (lines 147–150, 158) | `summable_hurwitzZetaReal_nat_add`, `tsum_hurwitzZetaReal_nat_eq_riemannZeta_sub_one` | `ConvergenceAndPolynomials.lean` |
| Section 1, Eq. (5) (lines 151–156) | `differentiableOn_tsum_hurwitzZetaReal`, `norm_sum_hurwitzZetaReal_lt`, `not_iSup_norm_sum_hurwitzZetaReal_lt` | `ConvergenceAndPolynomials.lean`, `MainSeriesIdentities.lean`, `BohrMollerupWitnesses.lean` |
| Section 1, Eq. (6) (lines 162, 175–176) | `weightedHurwitzPlus_eq_sum_paris`, `weightedHurwitzMinus_eq_sum_paris`, `parisSumPlus_eq_sum_weightedHurwitzPlus`, `parisSumMinus_eq_sum_weightedHurwitzMinus` | `MainSeriesIdentities.lean`, `BohrMollerupWitnesses.lean` |
| Section 1, Eq. (7) (lines 171–174) | `weightedHurwitzPlus`, `weightedHurwitzMinus`, `weightedHurwitzAbs` | `Defs.lean` |
| Section 1, Eq. (8) (lines 178–181) | `lerchZetaPaper`, `hasSum_lerchZetaPaper` | `Defs.lean` |
| Section 1, Theorem 3 (lines 183–189) & Section 2 proof (lines 340–366) | `weightedHurwitzPlus_eq` | `MainSeriesIdentities.lean` |
| Section 1, Theorem 4 (lines 191–197) & Section 2 proof (lines 368–389) | `weightedHurwitzMinus_eq` (repaired $\lambda = 1/2$), `weightedHurwitzMinus_literal_lerch_neg_one_ne` | `MainSeriesIdentities.lean` |
| Section 1, $x = 0$ specialization (lines 200–203) | `weightedHurwitzPlus_zero_eq` | `MainSeriesIdentities.lean` |
| Section 1, Proposition 4 (lines 205–212) & Section 2 proof (line 248) | `polyZetaParticular`, `forwardDiff_polyZetaParticular`, `eventuallyPConcave_poly_hurwitzZeta_solutions`, `eventuallyPConvex_poly_hurwitzZeta_solutions`, `eventuallyPConvex_zero_poly_hurwitzZeta_solutions`, `eventuallyPConcave_zero_poly_hurwitzZeta_solutions`, poly witnesses & `not_eventuallyPConvex_one_X_mul_hurwitzZetaR_three_halves` | `BohrMollerupApplications.lean`, `BohrMollerupWitnesses.lean` |
| Section 2, Lemma 1 (lines 226–232) | `hurwitzZetaReal_nat_add` | `Defs.lean` |
| Section 2, Lemma 2 & Eq. (10) (lines 235–246) | `eventuallyPConcave_monomial_hurwitzZeta_solutions`, `eventuallyPConvex_monomial_hurwitzZeta_solutions`, `eventuallyPConvex_zero_monomial_hurwitzZeta_solutions`, `eventuallyPConcave_zero_monomial_hurwitzZeta_solutions`, monomial witnesses & `not_eventuallyPConvex_zero_monomial_mul_hurwitzZetaR` | `BohrMollerupApplications.lean`, `BohrMollerupWitnesses.lean` |
| Section 2, Lemma 3 (lines 250–273) | `summable_weightedHurwitz_double`, `weightedHurwitzAbs_le_riemannZeta`, `summable_weightedHurwitzAbs` | `ConvergenceAndPolynomials.lean` |
| Section 2, Eq. (11) (lines 276–279) | `weightedHurwitzPlus_eq_tsum_triangular`, `weightedHurwitzMinus_eq_tsum_triangular` | `ConvergenceAndPolynomials.lean` |
| Section 2, Lemma 4 (lines 282–288) | `bernoulliFun_add_one_eq`, `bernoulliFun_nat_add_add_one`, `aeval_bernoulli_nat_add_add_one` | `ConvergenceAndPolynomials.lean` |
| Section 2, Lemma 5 (lines 290–296) | `eulerFun_add_one_eq`, `neg_one_pow_mul_eulerFun_nat_add_add_one`, `aeval_euler_add_one_eq`, `neg_one_pow_mul_aeval_euler_nat_add_add_one` | `ConvergenceAndPolynomials.lean` |
| Section 2, Lemma 6 (lines 298–316) | `aeval_bernoulli_eq_neg_mul_add_sum_bernoulli'`, `dirichlet_hurwitz_bernoulli` | `ConvergenceAndPolynomials.lean` |
| Section 2, Lemma 7 (lines 318–338) | `aeval_euler_add_one_eq_sum_eulerNumber`, `dirichlet_hurwitz_euler` (repaired $\lambda = 1/2$), `dirichlet_hurwitz_euler_literal_lerch_neg_one_ne` | `ConvergenceAndPolynomials.lean`, `MainSeriesIdentities.lean` |
