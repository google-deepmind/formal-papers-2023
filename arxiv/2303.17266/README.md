# Coskewness under Dependence Uncertainty (`arXiv:2303.17266`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, lemmas, propositions, theorems, corollaries, and analytical table bounds in Carole Bernard, Jinghui Chen, Ludger Rüschendorf, and Steven Vanduffel, *Coskewness under dependence uncertainty* (`arXiv:2303.17266`).

## Formalization Notes

Formal record of mathematical discrepancies identified in `ARXIV.tex` (Carole Bernard, Jinghui Chen, Ludger Rüschendorf, and Steven Vanduffel, *Coskewness under dependence uncertainty*, `arXiv:2303.17266`).

### 1. Higher-Order Uniform Lower Bound in Remark 3.2 (Section 3.1.2)

- **Source location**: `ARXIV.tex`, Section 3.1.2, Remark 3.2 (lines 284–286), referencing Eq. (2.3) (Section 2, lines 134–137).
- **Source statement**: Following Proposition 3.1, Remark 3.2 considers $k$-th order mixed moments $\mathbb{E}\!\left[X_1^{k_1} X_2^{k_2} \cdots X_d^{k_d}\right]$ for $X_i \sim F_i$ with non-negative domains, states that under a mixing assumption on $k_1 \ln X_1, \dots, k_d \ln X_d$ the lower bound is attained, and asserts:
  > *In particular, this holds true in case $k_1 = k_2 = \cdots = k_d = l$ in which $l$ is an integer and $l \ge 1$, and the lower bound is $m^l$, where $m$ is the value in Eq. (2.3).*
- **Note**: In Eq. (2.3), $m$ is the sharp lower bound for $\mathbb{E}\!\left[\prod_{i=1}^d X_i\right]$ when $X_i \sim U[0, 1]$ ($i = 1, \dots, d$), given by
  $$m = \frac{1}{(d - 1)^2}\!\left(\frac{1}{d + 1} - (1 - (d - 1)c_d)^d + \frac{d}{d + 1}(1 - (d - 1)c_d)^{d + 1}\right) + (1 - d c_d)c_d(1 - (d - 1)c_d)^{d - 1},$$
  where $c_d$ solves $\log(1 - d + 1/c_d) = d - d^2 c_d$. Applying Jensen's inequality in Proposition 3.1(2) to obtain the lower bound $m^l$ requires $\sum_{i=1}^d l \ln X_i$ (equivalently $\sum_{i=1}^d \ln X_i$) to be almost surely constant, i.e., $\ln X_1, \dots, \ln X_d$ to be $d$-mixable. However, for $X_i \sim U[0, 1]$, the distributions of $\ln X_i$ are never $d$-mixable for any $d \ge 1$, so Jensen's inequality is strict for $l \ge 2$ and the sharp lower bound strictly exceeds $m^l$:
  - At $d = 2$, $c_2 = 1/2$ solves $\log(1 - 2 + 1/c_2) = 2 - 4 c_2$ and Eq. (2.3) evaluates to $m = 1/6$.
  - For $d = 2$ and $l = 2$, Remark 3.2 predicts $m^2 = (1/6)^2 = 1/36$, whereas over all couplings of $X_1, X_2 \sim U[0, 1]$ the sharp lower bound of $\mathbb{E}[X_1^2 X_2^2]$ is attained by the antithetic coupling $(U, 1 - U)$ and equals
    $$\int_0^1 u^2 (1 - u)^2 \, du = \frac{1}{30} > \frac{1}{36} = m^2.$$
- **Formalized counterexamples and repair** ([`Papers/arxiv_2303_17266/Errata.lean`](Papers/arxiv_2303_17266/Errata.lean)):
  - `Papers.arxiv_2303_17266.uniform_two_min_formula_check`: verifies that $c = 1/2$ solves $\log(1 - 2 + 1/c) = 2 - 4c$, that Eq. (2.3) evaluates to $m = 1/6$, and that $1/6$ equals the sharp coupling infimum of $\mathbb{E}[X_1 X_2]$ for `uniformMeasure 0 1`.
  - `Papers.arxiv_2303_17266.erratum_remark32_uniform_two_sq_lower_bound`: proves that every coupling $\pi$ of `uniformMeasure 0 1` satisfies $1/30 \le \int z_1^2 z_2^2 \, d\pi(z)$, with attainment by the antithetic coupling and strict separation $(1/6)^2 < 1/30$.
  - `Papers.arxiv_2303_17266.erratum_remark32_not_log_mixable_uniform`: proves that for every $d \ge 1$ and every $c \in \mathbb{R}$, no multi-coupling $\pi$ of $d$ copies of `uniformMeasure 0 1` satisfies $\sum_{i=1}^d \ln X_i = c$ $\pi$-almost surely.
  - `Papers.arxiv_2303_17266.erratum_remark32_repaired_uniform_two_pow`: proves the sharp amended formula for $d = 2$ and all $l \in \mathbb{N}$: the sharp coupling infimum of $\mathbb{E}[X_1^l X_2^l]$ for `uniformMeasure 0 1` is $\int_0^1 u^l (1 - u)^l \, du$, attained by the antithetic coupling, bounded below by $(1/6)^l$ for $l \ge 1$, and strictly greater than $(1/6)^l$ at $l = 2$.

## Source & Attribution

- **Title**: *Coskewness under dependence uncertainty*
- **Author(s)**: Carole Bernard, Jinghui Chen, Ludger Rüschendorf, Steven Vanduffel
- **Copyright**: Copyright © 2023 Carole Bernard, Jinghui Chen, Ludger Rüschendorf, Steven Vanduffel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.17266 (`arXiv:2303.17266v1`, submitted 2023-03-30); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map & Source Correspondence

All declarations live in `namespace Papers.arxiv_2303_17266` under [`Papers/arxiv_2303_17266/`](Papers/arxiv_2303_17266/).

| Module | Source Reference (`ARXIV.tex`) | Main Declarations |
| --- | --- | --- |
| [`ProductBounds.lean`](Papers/arxiv_2303_17266/ProductBounds.lean) | Section 2 & 3.1, Eq. (2.1)–(2.2), Lemma 3.1 (Eq. (3.1)), Lemma 3.2 (Eq. (3.2)), `d = 2` case | `expectedProduct`, `productExpectationSet`, `minExpectedProduct`, `maxExpectedProduct`, `IsComonotoneFamilyLaw`, `IsComonotoneFamily`, `comonotoneMultiCoupling`, `maxExpectedProduct_le_integral_quantile_abs`, `maxExpectedProduct_eq_of_comonotone_abs_nonneg`, `neg_integral_quantile_abs_le_minExpectedProduct`, `minExpectedProduct_eq_of_comonotone_abs_nonpos`, `maxExpectedProduct_two_eq`, `minExpectedProduct_two_eq` |
| [`DomainBounds.lean`](Papers/arxiv_2303_17266/DomainBounds.lean) | Section 3.1.2, Proposition 3.1, mixed-moment remark, Proposition 3.2, odd-`d` Jensen bound | `maxExpectedProduct_nonneg_eq`, `expectedProduct_quantile_eq_maxExpectedProduct_nonneg`, `exp_sum_integral_log_le_expectedProduct`, `minExpectedProduct_nonneg_of_log_sum_eq_const`, `maxExpectedProduct_pow_nonneg_eq`, `minExpectedProduct_pow_nonneg_of_weighted_log_sum_eq_const`, `maxExpectedProduct_nonpos_odd_of_log_abs_sum_eq_const`, `minExpectedProduct_nonpos_odd_eq`, `maxExpectedProduct_nonpos_odd_le_neg_exp_sum_integral_log_abs`, `maxExpectedProduct_nonpos_even_eq`, `minExpectedProduct_nonpos_even_of_log_abs_sum_eq_const` |
| [`UniformAsymmetric.lean`](Papers/arxiv_2303_17266/UniformAsymmetric.lean) | Section 3.1.2, Proposition 3.3, Eq. (3.7)–(3.8) | `asymUniformMaxCoord`, `asymUniformMinCoord`, `hasLaw_asymUniformMaxCoord`, `hasLaw_uniformMeasure_asymUniformMax`, `isComonotoneFamily_abs_asymUniformMax`, `ae_nonneg_prod_asymUniformMax`, `asymUniformMax_attains_maxExpectedProduct`, `maxExpectedProduct_uniform_neg_pos_of_abs_lt`, `hasLaw_asymUniformMinCoord`, `hasLaw_uniformMeasure_asymUniformMin`, `isComonotoneFamily_abs_asymUniformMin`, `ae_nonpos_prod_asymUniformMin`, `asymUniformMin_attains_minExpectedProduct`, `minExpectedProduct_uniform_neg_pos_of_lt_abs` |
| [`Rearrangement.lean`](Papers/arxiv_2303_17266/Rearrangement.lean) | Section 3.2, Lemma 3.3, Algorithm 3.1 | `blockProdFun`, `exists_isMultiCoupling_blockProd_quantileCoupling`, `exists_isMultiCoupling_blockProd_antitheticCoupling`, `isComonotoneLaw_blockProd_of_maximizes`, `isCountermonotoneLaw_blockProd_of_minimizes`, `isComonotone_blockProd_of_maximizes_expectedProduct`, `isCountermonotone_blockProd_of_minimizes_expectedProduct`, `braBlockProd`, `braObjective`, `IsVecComonotone`, `IsVecAntimonotone`, `braStepMax`, `braStepMin`, `braStepMax_col_perm`, `braStepMin_col_perm`, `braObjective_le_braStepMax`, `braStepMin_le_braObjective` |
| [`Errata.lean`](Papers/arxiv_2303_17266/Errata.lean) | Section 3.1.2, Remark 3.2 (lines 284–286) & Eq. (2.3) (line 135) | `uniform_two_min_formula_check`, `erratum_remark32_uniform_two_sq_lower_bound`, `erratum_remark32_not_log_mixable_uniform`, `erratum_remark32_repaired_uniform_two_pow` (see `## Formalization Notes`) |
| [`SymmetricBounds.lean`](Papers/arxiv_2303_17266/SymmetricBounds.lean) | Section 3.1.1, Eq. (3.3)–(3.6), Theorem 3.1, Theorem 3.2 | `crossProductMaxOddCoord`, `crossProductMinOddCoord`, `crossProductMinEvenCoord`, `hasLaw_crossProductMaxOddCoord`, `hasLaw_crossProductMinOddCoord`, `hasLaw_crossProductMinEvenCoord`, `hasLaw_quantile_crossProductMaxOdd`, `hasLaw_quantile_crossProductMinOdd`, `crossProductMaxOdd_attains_maxExpectedProduct`, `comonotoneEven_attains_maxExpectedProduct`, `maxExpectedProduct_eq_integral_quantile_abs_of_isNegInvariant`, `crossProductMinOdd_attains_minExpectedProduct`, `minEven_attains_minExpectedProduct`, `minExpectedProduct_eq_neg_integral_quantile_abs_of_isNegInvariant` |
| [`SymmetricExamples.lean`](Papers/arxiv_2303_17266/SymmetricExamples.lean) | Section 3.1.1, Corollary 3.1, Remark 3.1 | `maxExpectedProduct_uniform_neg_sqrt_three`, `minExpectedProduct_uniform_neg_sqrt_three`, `remark31_asymmetric_twoPoint_counterexample` |
| [`Coskewness.lean`](Papers/arxiv_2303_17266/Coskewness.lean) | Section 4 & 4.1, coskewness definition, Eq. (4.1)–(4.4), Proposition 4.1, Proposition 4.2 | `coskewness`, `standardizedMeasure`, `coskewnessSet`, `minCoskewness`, `maxCoskewness`, `maxCoskewness_eq_maxExpectedProduct_standardized`, `minCoskewness_eq_minExpectedProduct_standardized`, `maxCoskewness_symmetric_eq`, `minCoskewness_symmetric_eq`, `minCoskewness_eq_neg_maxCoskewness_of_symmetric` |
| [`RankCoskewness.lean`](Papers/arxiv_2303_17266/RankCoskewness.lean) | Section 4.2, Definition 4.1, Eq. (4.5), Proposition 4.3 | `standardizedRankCoskewness`, `nullSingletonClass_of_continuous_cdf`, `hasLaw_cdf_uniformMeasure`, `standardizedRankCoskewness_eq_thirtyTwo_mul`, `standardizedRankCoskewness_mem_Icc`, `standardizedRankCoskewness_crossProductMaxOdd_eq_one`, `standardizedRankCoskewness_crossProductMinOdd_eq_neg_one`, `standardizedRankCoskewness_comp_strictMono`, `standardizedRankCoskewness_eq_zero_of_iIndepFun` |
| [`CoskewnessTable.lean`](Papers/arxiv_2303_17266/CoskewnessTable.lean) | Section 4.1, Table 1 | `maxCoskewness_eq_integral_abs_cube_of_standardized_eq`, `minCoskewness_eq_neg_integral_abs_cube_of_standardized_eq`, `maxCoskewness_uniform`, `minCoskewness_uniform`, `maxCoskewness_gaussian`, `minCoskewness_gaussian`, `maxCoskewness_laplace`, `minCoskewness_laplace`, `maxCoskewness_studentT`, `minCoskewness_studentT` |

## Scope & Verification

- Every formal mathematical definition, lemma, proposition, theorem, corollary, analytical remark, and closed-form table entry in `ARXIV.tex` is formalized in `Papers/arxiv_2303_17266/` and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- Empirical Monte Carlo runtime/standard-error tables (Table 2, reporting sample means over 1,000 random draws of Algorithm 3.1) and numerical scatter plots (Figure 3, displaying numerical support approximations for $\log N(0,1)$ marginals) are empirical simulation illustrations rather than mathematical theorems and are not formalized as theorem claims.
