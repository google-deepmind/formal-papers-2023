# Dickman Multiple Polylogarithms and the Lindemann--Furry Letters

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of David Broadhurst and Stephan Ohlmeyer, *Dickman multiple polylogarithms and the Lindemann--Furry letters* (`arXiv:2305.00563`, submitted 30 April 2023).

## Formalization Notes

All items below refer to the compiled LaTeX source `whf19.tex` of David Broadhurst and Stephan Ohlmeyer, *Dickman multiple polylogarithms and the Lindemann--Furry letters* (`arXiv:2305.00563`, submitted 30 April 2023). Each discrepancy is verified by a compiling Lean 4 counterexample on the paper's actual objects alongside a proved amended statement.

### 1. Weight-2 Specializations of Algorithms 1 and 2 (Section 2.2, `whf19.tex`, lines 200--201)

- **Printed statements**:
  - Line 200: $P_2(n) = P_2(n - 1) + M_{2, n}(1) - \log(n - 1)\,\mathrm{Li}_1(1/n)$ for $n \in [3, N]$.
  - Line 201: $P_2(u) = P_2(N) - M_{2, N}(N - u) + \log(N - 1)\log(N/u)$ for $N = \lceil u \rceil$.
- **Note**: In both formulas, the signs of the $M_{2, n}$ and $\log(n - 1)$ terms are reversed relative to Algorithms 1 and 2 (Eqs. , , and ). Extracting the coefficient of $\lambda^2$ in Algorithm 1 gives $P_2(n) = P_2(n - 1) + P_1(n - 1) M_{1, n}(1) - P_0(n - 2) M_{2, n}(1)$, and specializing Algorithm 2 at $k = 2$ gives $P_2(u) = P_2(N) - P_1(N - 1) M_{1, N}(N - u) + P_0(N - 2) M_{2, N}(N - u)$.
- **Counterexamples** (`Papers/arxiv_2305_00563/FurryPolylog.lean`):
  - `Papers.arxiv_2305_00563.errata_line200_counterexample`: at $n = 3$, the printed right-hand side equals $-P_2(3) < 0 < P_2(3)$.
  - `Papers.arxiv_2305_00563.errata_line201_counterexample` (at $N = 3, u = 2$) and `Papers.arxiv_2305_00563.errata_line201_counterexample_ceil` (at the interior point $u = 5/2$ with $N = \lceil 5/2 \rceil = 3$): the printed formula differs from $P_2(u)$.
- **Amended statements** (`Papers/arxiv_2305_00563/FurryPolylog.lean`):
  - `Papers.arxiv_2305_00563.furryP_two_step_repaired`: $P_2(n) = P_2(n - 1) - M_{2, n}(1) + \log(n - 1)\,\mathrm{Li}_1(1/n)$ for $n \ge 3$.
  - `Papers.arxiv_2305_00563.furryP_two_alg2_repaired`: $P_2(u) = P_2(N) + M_{2, N}(N - u) - \log(N - 1)\log(N/u)$ for $N \ge 3$ and $u \in [N - 1, N]$.

### 2. Sign of Second Argument in Charlton's $C_4(y)$ Formula (Section 2.2, `whf19.tex`, Eq. , line 266)

- **Printed statement**: In Eq.  (lines 260--270), the seventh term of $C_4(y)$ is printed as $+\mathrm{Li}_{3, 1}(y, 2)$.
- **Note**: With $+\mathrm{Li}_{3, 1}(y, 2)$, the identity $H_4(y) = \tfrac{1}{2} C_2(y) \log^2 y + C_3(y) \log y + C_4(y)$ (Eq. ) fails for every $y \in (0, 1/2)$: the printed expression exceeds $H_4(y)$ by $\mathrm{Li}_{3, 1}(y, 2) - \mathrm{Li}_{3, 1}(y, -2) \ge \tfrac{1}{2} y^2 > 0$. The derivative relation $y C_4'(y) + C_3(y) = -\log(1 + 2y)\,\mathrm{Li}_2(y)/(1 + y)$ requires the term $+\mathrm{Li}_{3, 1}(y, -2)$, matching the derivative of $+\mathrm{Li}_{1, 2, 1}(-y, -1, -2)$ on line 268.
- **Counterexamples** (`Papers/arxiv_2305_00563/CharltonExpansion.lean`):
  - `Papers.arxiv_2305_00563.errata_C4_counterexample` (all $y \in (0, 1/2)$) and `Papers.arxiv_2305_00563.errata_C4_counterexample_one_fourth` (at $y = 1/4$).
- **Amended statement** (`Papers/arxiv_2305_00563/CharltonExpansion.lean`):
  - `Papers.arxiv_2305_00563.weightFourH4_eq_charlton`: Eq.  holds identically for all $y \in (0, 1/2)$ when $+\mathrm{Li}_{3, 1}(y, 2)$ is replaced by $+\mathrm{Li}_{3, 1}(y, -2)$ in `charltonC4`.

### 3. Right-Hand Argument in the Differential Equation for Auxiliary Functions $F_k(u)$ (Section 2.2, `whf19.tex`, line 278)

- **Printed statement**: Line 278 states that the auxiliary functions $F_k(u)$ (with $F_0(u) = 1$, $F_k(k) = 0$) solve $(u - k) F_{k + 1}'(u) = F_k(u - 1)$ for $u + 1 > k \ge 0$.
- **Note**: Both the recursion Eq.  (line 281), Theorem 6 (Eq. , lines 294--295), and the paper's own proof of Theorem 6 (line 466: "Since $F_n(x)/(x - n)$ is the differential of $F_{n + 1}(x)$") require $(u - k) F_{k + 1}'(u) = F_k(u)$ for $u > k \ge 0$ (without the $-1$ shift in $F_k$, and avoiding the pole at $u = k$). At $k = 1$, solving $(u - 1)\widetilde{F}_2'(u) = F_1(u - 1) = \log(u - 1)$ with $\widetilde{F}_2(2) = 0$ produces $\widetilde{F}_2(u) = \tfrac{1}{2}\log^2(u - 1)$, which violates Eq.  ($F_2(u) = \log(u - 1)\log u - P_2(u)$).
- **Counterexamples** (`Papers/arxiv_2305_00563/DickmanAsymptotics.lean`):
  - `Papers.arxiv_2305_00563.errata_line278_counterexample`: $(3 - 1) F_2'(3) \ne F_1(3 - 1)$ for `auxF`.
  - `Papers.arxiv_2305_00563.errata_line278_alt_counterexample`: $\widetilde{F}_2(u) = \tfrac{1}{2}\log^2(u - 1)$ solves the printed ODE at $k = 1$ with $\widetilde{F}_2(2) = 0$ yet violates Eq.  at $u = 3$.
- **Amended statement** (`Papers/arxiv_2305_00563/DickmanAsymptotics.lean`):
  - `Papers.arxiv_2305_00563.mul_deriv_auxF`: $(u - k) F_{k + 1}'(u) = F_k(u)$ for $u > k$, from which Theorem 6 (`theorem6_auxIntegralI`) and Eq.  (`auxF_recursion`) follow.

### 4. Missing Derivative Prime in the Goncharov Differential Relation (Section 2.4, `whf19.tex`, line 360)

- **Printed statement**: Line 360 states: "Differentiating with respect to $y$, we obtain $(y - a_1) G_k(\mathbf{a}, y) = G_{k - 1}(\mathbf{b}, y)$."
- **Note**: A differentiation prime is omitted on $G_k$: the relation is $(y - a_1) G_k'(\mathbf{a}, y) = G_{k - 1}(\mathbf{b}, y)$. Without the prime, the equality fails already at $k = 1$, $\mathbf{a} = [2]$, $y = 1$, where $(1 - 2) G_1([2], 1) = \log 2 \ne 1 = G_0(\varnothing, 1)$.
- **Counterexample** (`Papers/arxiv_2305_00563/FurryPolylog.lean`):
  - `Papers.arxiv_2305_00563.errata_line360_counterexample`: $(1 - 2) G_1([2], 1) \ne G_0(\varnothing, 1)$.
- **Amended statement** (`PaperLib/NumberTheory/MultipleZeta/GoncharovIntegral.lean`):
  - `MultipleZeta.mul_deriv_goncharovIntegral`: $(y - a_1) G_k'(\mathbf{a}, y) = G_{k - 1}(\mathbf{b}, y)$.

## Source & Attribution

- **Title**: *Dickman multiple polylogarithms and the Lindemann-Furry letters*
- **Author(s)**: David Broadhurst, Stephan Ohlmeyer
- **Copyright**: Copyright © 2023 David Broadhurst, Stephan Ohlmeyer (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.00563 (`arXiv:2305.00563v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All six numbered theorems (Theorems 1--6), Algorithms 1 and 2, the terminating Dickman and Buchstab polylogarithm series, the Soundararajan asymptotic expansion and exact evaluation of $D_9$, the weight-2, weight-3, and weight-4 polylogarithm reductions (including the trilogarithm constant relations, the evaluation of $16\,H_4(1/2)$, the small-$y$ asymptotic $H_4(y) = O(y \log^2 y)$, and Charlton's multiple polylogarithm expansion of $H_4(y)$), the Section 3 analytical identities (Mertens' third theorem, Furry's dilogarithm formula and $1.25 \times 10^{-6}$ approximation to $e^{-\gamma}$, and BM's integral equation), and the Section 4 analytical results (the Dickman sum rule $\sum_{n=1}^\infty n\,\rho(n) = e^\gamma$, $\rho(u) < u^{-u}$ and $0 > a(u) > b(u)$ for $u \ge 6$, the Mertens discrepancy delay differential equation, signs at $u = 1, 2, 3$, unique first and second zeros $u_1 \in (1, 2)$ and $u_2 \in (2, 3)$, critical-point characterization $u = u_n + 1$, global minimum $\Delta(e^\gamma) = e^{-\gamma} - \gamma$ on $[1, \infty)$, $|\Delta(u)| < u^{-u}$ for $u \ge 1$, and the weight-tail bounds $P_k(k + 1) < 1/(k!)^2$ and $(k!)^2 P_k(k + y) = y^k(1 + O(y))$) are proved unconditionally with zero `sorry`s.

Historical biographical narrative (Section 3 prose), floating-point precision tables (Tables 1--4 and timing benchmarks in Section 2.3), plots (Figures 1--3), and empirical integer factorization counts around $10^{24}$ and $10^{36}$ (Section 5) are non-theorem exposition outside formal proof scope.

Four minor statement discrepancies found in the compiled LaTeX source `whf19.tex` (`arXiv:2305.00563`) are documented with Lean counterexamples and amended theorems in `## Formalization Notes`.

## Shared Library Foundations

Every theorem is stated on canonical `Mathlib` and `PaperLib` carriers, including `dickmanRho`, `Real.eulerMascheroniConstant`, `Real.expIntegralE1`, `Real.polygamma`, `Real.boseEinsteinIntegral`, `MultipleZeta.polylog`, `MultipleZeta.mvPolylog`, and `EulerProduct.tendsto_prod_prime_one_sub_one_div_mul_log`. Three paper-independent library modules were added to support this formalization:

- `PaperLib.NumberTheory.SmoothNumbers.BuchstabFunction`: integrated and classical Buchstab functions $\sigma(u)$ and $\omega(u)$, delay differential equations, de Bruijn's convolution $\int_0^u \rho(t)\sigma(u - t)\,\mathrm{d}t = u$, the Dickman Laplace transform and total integral $\int_0^\infty \rho(u)\,\mathrm{d}u = e^\gamma$, and Buchstab's limit $\lim_{u \to \infty} \omega(u) = e^{-\gamma}$.
- `PaperLib.NumberTheory.MultipleZeta.PolylogIdentities`: real polylogarithm differentiation for $k \ge 2$, duplication identities and evaluations at $-1$, Landen's dilogarithm and trilogarithm identities (including $\mathrm{Li}_3(1/2)$), and negative-axis inversion formulas for `Real.boseEinsteinIntegral`.
- `PaperLib.NumberTheory.MultipleZeta.GoncharovIntegral`: first-variable differentiation of `MultipleZeta.mvPolylog`, real Goncharov iterated integrals $G_k(\mathbf{a}, y)$, path-reversal substitution, and the Goncharov-to-multiple-polylogarithm nested-sum dictionary.

## Section-to-Module Map

All declarations for this paper live inside `namespace Papers.arxiv_2305_00563` under `Papers/arxiv_2305_00563/`.

| Paper section / result (`whf19.tex`) | Lean module | Main declarations |
|:--- |:--- |:--- |
| §1, §2.1, §2.4: $M_{j,n}(y)$, Theorems 1--3, Eqs. (`both`), (`P2`), (`rec`), (`P14`)--(`P34`), (`alg2`) | `FurryPolylog.lean` | `dickmanM`, `furryP`, `theorem1_dickman_expansion`, `theorem2_buchstab_expansion`, `theorem3_furryP_nested_sum`, `buchstabSigma_eq_sum_furryP`, `dickmanRho_eq_alternating_sum_furryP`, `furryP_two_eq`, `algoPoly`, `algoPoly_coeff_eq_furryP`, `algorithm2_furryP`, `furryP_one_four`, `furryP_two_four`, `furryP_three_four` |
| §2.2: Generating function $D(z)$, $D_k$, Eq. (`D9`), Laplace transform of $Q_k$ | `DickmanConstants.lean` | `dickmanGenFun`, `dickmanConst`, `dickmanAsympPoly`, `hasSum_dickmanConst_mul_pow`, `mul_dickmanConst_succ`, `dickmanConst_nine`, `integral_dickmanAsympPoly_mul_exp_neg` |
| §2.2, §2.4: Eq. (`db`), $F_k(u)$, Eq. (`frec`), Theorem 6 (`Th6`) | `DickmanAsymptotics.lean` | `integral_furryP_mul_exp_neg`, `furryP_asymptotic_expansion`, `furryP_three_asymptotic`, `furryP_four_asymptotic`, `auxF`, `auxIntegralI`, `theorem6_auxIntegralI`, `auxF_recursion` |
| §2.2, §2.4: Theorem 4 (`Th4`), Eqs. (`T1`), (`T2`), (`id3`), (`SK`) | `WeightThree.lean` | `weightTwoA2`, `weightTwoB2`, `weightTwoA2_eq_zero`, `weightTwoB2_eq_zero`, `theorem4_furryP_three`, `trilog_one_third_identity`, `spence_kummer_lewin_identity` |
| §2.2, §2.4: Eqs. (`E4`), (`H4`), (`w3`), Charlton's expansion (`H4e`)--(`C4`) | `CharltonExpansion.lean` | `weightFourE4`, `weightFourH4`, `mul_deriv_weightFourE4`, `eq_w3_identity`, `isBigO_weightFourH4`, `weightFourH4_isBigO_mul_log_sq`, `charltonC2`, `charltonC3`, `charltonC4`, `weightFourH4_eq_charlton` |
| §2.2, §2.4: Theorem 5 (`Th5`), Eq. (`H4h`) | `WeightFour.lean` | `theorem5_furryP_four`, `weightFourH4_one_half`, `furryP_four_charlton` |
| §1, §3.5--3.6, §4.1--4.3: Eqs. (`M3`), (`Fk`), (`FD3`), (`BM`), (`SR`), $\Delta(u)$ zeros/extrema, weight tails | `LindemannFurry.lean` | `mertens_third_theorem`, `furryP_two_three_eq_furry`, `mertensDiscrepancy_three_eq_furryP`, `bm_integral_equation_iff`, `hasSum_mul_dickmanRho`, `hasSum_mul_alternating_furryP`, `furryP_add_one_lt_inv_factorial_sq`, `isBigO_factorial_sq_mul_furryP_sub_pow`, `mertensDiscrepancy_one_pos`, `mertensDiscrepancy_two_neg`, `deriv_mertensDiscrepancy_add_one_eq_zero_iff`, `existsUnique_mertensDiscrepancy_zero_Ioo_one_two`, `existsUnique_mertensDiscrepancy_zero_Ioo_two_three` |
| §1, §4.1--4.2: $I(u)$, $a(u)$, $b(u)$, $\Delta(u)$, $\rho(u) < u^{-u}$, $|\Delta(u)| < u^{-u}$, Furry error bound | `QuantitativeBounds.lean` | `dickmanLogExcessA`, `dickmanLogExcessB`, `mertensDiscrepancy`, `mul_deriv_mertensDiscrepancy`, `dickmanRho_lt_rpow_neg_self`, `dickmanLogExcessB_lt_dickmanLogExcessA`, `mertensDiscrepancy_min_on_Ici_one`, `abs_mertensDiscrepancy_lt_rpow_neg_self`, `furry_exp_neg_eulerMascheroni_approx` |
