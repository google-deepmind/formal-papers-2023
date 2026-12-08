# Formalization of *On ordered beta distribution and the generalized incomplete beta function* (`arXiv:2305.00846v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *On ordered beta distribution and the generalized incomplete beta function*
- **Author(s)**: Mayad Al-Saidi, Alexey Kuznetsov, Mikhail Nediak
- **Copyright**: Copyright © 2023 Mayad Al-Saidi, Alexey Kuznetsov, Mikhail Nediak (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.00846 (`arXiv:2305.00846v1`); arXiv stat.ME (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This Lean 4 formalization covers every mathematical definition, proposition, theorem, identity, algorithm, and convergence proof in Sections 1–4 of Al-Saidi, Kuznetsov, and Nediak (`arXiv:2305.00846v1`). All declarations reside in `namespace Papers.arxiv_2305_00846` and are verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero additional axioms. Two minor typographical slips in the source preprint (the subscript in Equation (10) of Theorem 1(v) and the upper endpoint $3 + 8\sqrt{8}$ in the Remark following Theorem 2) are accompanied by formal counterexamples and repaired statements under `## Formalization Notes` below. Section 5 of the paper reports empirical runtime and numerical precision comparisons in Fortran and Matlab and contains no mathematical theorems or proofs.

## Formalization Notes

1. **Subscript Typo in Joint Product Moment Formula (`beta_distribution_in_simplex.tex:330`, `arXiv:2305.00846v1`, Section 2, Theorem 1(v), Equation (10)):**
   - **Printed statement:**
     $$\mathbb{E}\!\left[\prod_{i=1}^n X_i^{\alpha_i}(1 - X_k)^{\beta_i}\right] = C^{-1} B(a + \alpha; b + \beta),$$
     where $C = B(a; b)$ and the factor $(1 - X_k)^{\beta_i}$ carries subscript $k$ instead of $i$.
   - **Counterexample (`Papers.arxiv_2305_00846.thm1_eqn6_printed_counterexample` in `Papers/arxiv_2305_00846/OrderedBetaLaws.lean`):** Taking $n = 2$, $a = (1, 1)$, $b = (1, 1)$, $\alpha = (0, 0)$, $\beta = (1, 0)$, and $k = 1$ (zero-indexed second coordinate), all standing and local hypotheses ($a_i, b_i > 0$, $\alpha_i > -a_i$, $\beta_i > -b_i$) hold, yet the printed left-hand side equals $\mathbb{E}[1 - X_1] = \frac{1/6}{1/2} = \frac{1}{3}$ while the right-hand side equals $\frac{1/3}{1/2} = \frac{2}{3} \ne \frac{1}{3}$.
   - **Repaired statement (`Papers.arxiv_2305_00846.orderedBetaMeasure_expectation_prod_rpow` in `Papers/arxiv_2305_00846/OrderedBetaLaws.lean`):** Replacing $(1 - X_k)^{\beta_i}$ with $(1 - X_i)^{\beta_i}$ gives $\mathbb{E}\!\left[\prod_{i=1}^n X_i^{\alpha_i}(1 - X_i)^{\beta_i}\right] = C^{-1} B(a + \alpha; b + \beta)$ for all $n \ge 0$, $a_i, b_i > 0$, $\alpha_i > -a_i$, and $\beta_i > -b_i$.

2. **Typographical Slip in Remark Following Theorem 2 (`beta_distribution_in_simplex.tex:850`, `arXiv:2305.00846v1`, Section 4.2):**
   - **Printed statement:** In the Remark following Theorem 2, the convergence rate $\max_{0 \le k \le N} |\hat{\xi}_k^{(n)} - \xi_k^{(n)}| = O(\rho^{-N})$ is stated "for every $\rho \in (0, 3 + 8\sqrt{8})$", followed immediately in the same sentence by "Note that $3^{8/5} = 5.7995\dots$ and $3 + \sqrt{8} = 5.8284\dots$".
   - **Counterexample (`Papers.arxiv_2305_00846.thm_Chebyshev_remark_printed_counterexample` in `Papers/arxiv_2305_00846/ChebyshevRemarkCounterexample.lean`):** Taking $n = 1$, $a = (1)$, $b = (1/2)$, and $\rho = 9 \in (3 + \sqrt{8}, 3 + 8\sqrt{8})$, the normalized function $\beta(1; 1/2 \mid z) = 2 / (1 + \sqrt{1 - z})$ has a branch point at $z = 1$, so $|\hat{\xi}_N^{(1)} - \xi_N^{(1)}| \ge \frac{1}{40(N + 1)^2} 8^{-N}$ for all $N \ge 1$, refuting an $O(9^{-N})$ bound.
   - **Repaired statement (`Papers.arxiv_2305_00846.thm_Chebyshev_bound_of_lt` in `Papers/arxiv_2305_00846/ChebyshevConvergence.lean`):** Replacing the upper endpoint $3 + 8\sqrt{8}$ with $3 + \sqrt{8}$ (matching the numerical value $3 + \sqrt{8} = 5.8284\dots$ in the same sentence and the Fact at `beta_distribution_in_simplex.tex:861`), the bound $\max_{0 \le k \le N} |\hat{\xi}_k^{(n)} - \xi_k^{(n)}| \le C \rho^{-N}$ holds for every $\rho \in (0, 3 + \sqrt{8})$ and all $N \ge 1$.

## Module Map

- **`Papers/arxiv_2305_00846/`**: Public root umbrella re-exporting all submodules.
- **`Papers/arxiv_2305_00846/Defs.lean`** (Sections 1–3):
  - Ordered simplex $\Delta_*^n$ and truncated ordered simplex $\Delta_*^n(z)$ (`orderedSimplex`, `orderedSimplexUpTo`).
  - Generalized incomplete beta function $B(a; b \mid z)$, generalized beta function $B(a; b) = B(a; b \mid 1)$, and normalized function $\beta(a; b \mid z) = z^{-\sum a_i} B(a; b \mid z)$ (`genIncompleteBeta`, `genBeta`, `genBetaReg`), including the $n = 0$ empty convention and $n = 1$ classical Beta reduction.
  - Ordered beta distribution (`orderedBetaMeasure`), equivalence with the conditioned product of independent Beta distributions (`orderedBetaMeasure_eq_cond_pi_betaMeasure`), and Bayesian conjugacy under conditionally independent Binomial observations (`orderedBeta_binomial_conjugate`).
- **`Papers/arxiv_2305_00846/Properties.lean`** (Section 2, Section 3 Proposition 1(i)–(iv), & Section 4):
  - Parameter-reversal symmetry $B(b_n, \dots, b_1; a_n, \dots, a_1) = B(a_1, \dots, a_n; b_1, \dots, b_n)$ (`genBeta_symm`).
  - Prefix/reversed-suffix decomposition identities (`genIncompleteBeta_sum_symm`, `genBeta_eq_sum_genIncompleteBeta`, `alternating_simplex_indicator_sum`, `genIncompleteBeta_sum_symm2`).
  - Inductive integral identity $B(a_1, \dots, a_{n+1}; b_1, \dots, b_{n+1} \mid z) = \int_0^z x^{a_{n+1}-1}(1 - x)^{b_{n+1}-1} B(a_1, \dots, a_n; b_1, \dots, b_n \mid x)\,dx$ (`genIncompleteBeta_succ_eq_integral`).
- **`Papers/arxiv_2305_00846/OrderedBetaLaws.lean`** (Section 2 Theorem 1(i)–(v) & Section 3 Proposition 1(v)):
  - Reflection law of $(1 - X_n, \dots, 1 - X_1)$ (`orderedBetaMeasure_map_reflect`, Theorem 1(i)).
  - Gap probabilities $\mathbb{P}(X_k \le z < X_{k+1})$ (`orderedBetaMeasure_gap_prob`, Theorem 1(ii)).
  - Coordinate marginal densities (`orderedBetaMeasure_marginal_eq`, Theorem 1(iii)) and coordinate-splitting integral identity (`genBeta_eq_integral_split`, Proposition 1(v)).
  - Cumulative and survival probabilities $\mathbb{P}(X_k \le z)$ and $\mathbb{P}(z < X_k)$ (`orderedBetaMeasure_coord_le_prob`, `orderedBetaMeasure_coord_gt_prob`, Theorem 1(iv)).
  - Joint and marginal Beta moments (`orderedBetaMeasure_expectation_prod_rpow`, `orderedBetaMeasure_expectation_coord_rpow`, Theorem 1(v)) and a verified counterexample (`thm1_eqn6_printed_counterexample`) for the index typo in printed Equation (10).
- **`Papers/arxiv_2305_00846/AnalyticTaylor.lean`** (Section 3, Proposition 2, Proposition 3, & Section 4.1):
  - Complex continuation $\beta(a; b \mid z)$ on $\mathbb{C} \setminus [1, \infty)$ and $B(a; b \mid z)$ on $\mathbb{C} \setminus ((-\infty, 0] \cup [1, \infty))$, inductive integral identity, and polynomiality for positive integer parameters (`genBetaRegComplex`, `genIncompleteBetaComplex`, `genBetaReg_succ_eq_integral`, `differentiableOn_genBetaRegComplex`, `differentiableOn_genIncompleteBetaComplex`, `exists_polynomial_genBetaReg_of_nat_pos`, `exists_polynomial_genIncompleteBeta_of_nat_pos`).
  - Taylor series expansion, convolution recurrence for $c_k^{(n)}$, complex disk series expansion (`hasSum_taylorBetaCoeff_complex`, `hasSum_taylorBetaCoeff_one_complex`, Proposition 3), coefficient decay $c_k^{(n)} \to 0$ (`tendsto_taylorBetaCoeff_zero`), and $O(2^{-N})$ truncation bound on $(0, 1/2]$ (`taylorBetaCoeff`, `taylorBetaCoeff_one`, `taylorBetaCoeff_succ`, `hasSum_taylorBetaCoeff`, `taylorBetaApprox`, `taylorBetaApprox_error_bound`).
- **`Papers/arxiv_2305_00846/ChebyshevAlgo.lean`** (Section 4.2):
  - Shifted Chebyshev basis $T_k(4z - 1)$, Chebyshev–Fourier coefficients $\xi_k^{(n)}$, discrete cosine and backward recurrence algorithm (`chebAlgoInit`, `chebAlgoStep1`–`chebAlgoStep4`, `chebAlgoApprox`), ODE coefficient recurrences (`cheb_ode_coeff_zero`, `cheb_ode_coeff_succ`, `cheb_ode_coeff_rec`), and backward recurrence matrix stability (`cheb_backward_stability`).
- **`Papers/arxiv_2305_00846/ChebyshevConvergence.lean`** (Section 4.2, Theorem 2):
  - Differential equation $A_m F(z) + z F'(z) = (1 - z)^{b_m - 1} f(z)$ (`genBetaReg_ode`).
  - Bernstein-ellipse exponential decay $w_k = O(\rho^{-k})$ for $\rho \in (0, 3 + \sqrt{8})$ (`chebCoeff_decay_of_analytic_slit`, `chebBetaCoeff_decay`) and pointwise Chebyshev expansion (`hasSum_chebCoeff_shiftedChebyshevT`, `hasSum_chebBetaCoeff`).
  - Discrete cosine quadrature error (`chebAlgoStep2_quadrature_error`), Theorem 2 convergence bound $\max_{0 \le k \le N} |\hat{\xi}_k^{(n)} - \xi_k^{(n)}| < C \cdot 3^{-8N/5}$ (`thm_Chebyshev_bound`), and the improved $O(\rho^{-N})$ bound for all $\rho \in (0, 3 + \sqrt{8})$ (`thm_Chebyshev_bound_of_lt`).
- **`Papers/arxiv_2305_00846/ChebyshevRemarkCounterexample.lean`** (Section 4.2, Remark following Theorem 2):
  - Concrete counterexample (`thm_Chebyshev_remark_printed_counterexample`) refuting the printed upper endpoint $3 + 8\sqrt{8}$ at $n = 1$, $a = (1)$, $b = (1/2)$, and $\rho = 9 \in (3 + \sqrt{8}, 3 + 8\sqrt{8})$.
