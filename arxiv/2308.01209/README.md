# The Exponentiated Hypoexponential Distribution

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2308.01209v1` under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record mathematical discrepancies encountered while formalizing
`arXiv:2308.01209v1` (*"The Exponentiated Hypoexponential Disribution"*,
`EHYPO.tex`), together with the corresponding compiling Lean 4
counterexamples and amended theorems in `Papers.arxiv_2308_01209`.

### 1. Real-Exponent Series Expansion of the `MEE` CDF, Reliability, and Hazard Functions (Section 3, Theorem 1)

- **Location in `arXiv:2308.01209v1`**: Section 3, Theorem 1 (lines 239–269);
  repeated in Corollary 1 immediately following Theorem 1 (lines 270–279) and in the
  unnumbered real-exponent reliability and hazard displays (lines 311–327).
- **Observation**: For positive real shape exponents $\alpha_j \in \mathbb{R}_+^*$ and distinct
  positive rates $\lambda_j > 0$, Theorem 1 prints the cumulative distribution function of
  $N = \max\{X_1, \dots, X_n\}$ ($X_j \sim \mathrm{EE}(\lambda_j, \alpha_j)$ independent) as
  $$F_N(t) = \prod_{j=1}^n \left(\sum_{i=0}^\infty \binom{\alpha_j}{i} (-1)^{\alpha_j - i} e^{-\lambda_j (\alpha_j - i) t}\right).$$
  The exponent $(\alpha_j - i)$ arises from applying the finite-sum index reversal
  $i \leftrightarrow g_j - i$ (valid for positive integers $g_j \in \mathbb{N}^*$ in Corollary 2)
  to an infinite series for non-integer real $\alpha_j > 0$. For non-integer
  $\alpha_j > 0$ and $\lambda_j, t > 0$:
  1. The factor $(-1)^{\alpha_j - i}$ is non-real in $\mathbb{C}$ (e.g. $(-1)^{1/2} = \mathrm{i}$).
  2. The factor $e^{-\lambda_j(\alpha_j - i)t} = e^{-\lambda_j \alpha_j t} e^{i \lambda_j t}$
     grows exponentially as $i \to \infty$, causing the summands to diverge in norm rather than
     tend to $0$.
  Expanding $(1 - e^{-\lambda_j t})^{\alpha_j}$ via Newton's generalized binomial series for
  $|e^{-\lambda_j t}| < 1$ ($t > 0$) gives the convergent series
  $$F_N(t) = \prod_{j=1}^n \left(\sum_{i=0}^\infty \binom{\alpha_j}{i} (-1)^i e^{-i \lambda_j t}\right).$$
  The unnumbered real-exponent reliability display (line 314) also prints the real exponent
  $\alpha_j$ as the finite upper summation bound alongside the same reversed summand, and the
  unnumbered real-exponent hazard display (line 326) uses the divergent series in its denominator.
- **Formalization, Counterexamples & Repair** (`Papers.arxiv_2308_01209.MaxExpExp`):
  - `Papers.arxiv_2308_01209.complex_neg_one_cpow_half_im` proves that
    $((-1 : \mathbb{C})^{1/2}).\mathrm{im} = 1$.
  - `Papers.arxiv_2308_01209.not_summable_complexPaperMeeSeriesTerm_half` proves that the
    complex-valued printed summand at $\lambda = 1$, $\alpha = 1/2$, $t = 1$ is not summable.
  - `Papers.arxiv_2308_01209.not_summable_paperMeeSeriesTerm_third` proves that under real-valued
    `Real.rpow` at $\lambda = 1$, $\alpha = 1/3$, $t = 1$, the printed series is not summable.
  - `Papers.arxiv_2308_01209.tsum_paperMeeSeriesTerm_half_ne_cdf_fin2` constructs a two-stage
    witness with pairwise distinct positive rates $\vec{\lambda} = (1, 2)$, shapes
    $\vec{\alpha} = (1/2, 1/2)$, and $t = 1$ on which the real-valued printed series evaluates to
    $0$, strictly differing from `cdf (meeMeasure rate shape) 1 > 0`.
  - The convergent real-exponent expansions are proved in
    `Papers.arxiv_2308_01209.cdf_meeMeasure_eq_prod_tsum`,
    `Papers.arxiv_2308_01209.survivalFun_meeMeasure_eq_one_sub_prod_tsum`, and
    `Papers.arxiv_2308_01209.meeHazard_eq_div_one_sub_prod_tsum`.

### 2. Implicit Rate Score Equation $\partial \log L / \partial \alpha_q = 0$ (Section 5)

- **Location in `arXiv:2308.01209v1`**: Section 5, unnumbered implicit score displays (lines
  619–624, lines 728–762, and Subsection 5.1 lines 837–849).
- **Observation**: When differentiating the distinct-rate log-likelihood
  $$\ell(k, \vec{\alpha}) = N \log k + \sum_{j=1}^N \log\!\left(\sum_{i=1}^n A_i \alpha_i e^{-\alpha_i x_j}\right) + (k - 1) \sum_{j=1}^N \log\!\left(\sum_{i=1}^n A_i (1 - e^{-\alpha_i x_j})\right)$$
  with respect to $\alpha_q$, every partial-fraction weight $A_i = \prod_{v \neq i} \frac{\alpha_v}{\alpha_v - \alpha_i}$ depends on $\alpha_q$:
  $$\frac{\partial A_q}{\partial \alpha_q} = A_q \sum_{v \neq q} \frac{1}{\alpha_v - \alpha_q}, \qquad \frac{\partial A_i}{\partial \alpha_q} = A_i \frac{\alpha_i}{\alpha_q (\alpha_i - \alpha_q)} \quad (i \neq q).$$
  The printed implicit score equation (even after normalizing the dummy index slips
  $f_X(x_i) \to f_{X_i}(x_j)$, $F_X(x_i) \to F_{X_i}(x_j)$, and $\alpha_p \to \alpha_q$) omits the
  $\partial A_i / \partial \alpha_q$ terms for $i \neq q$, multiplies
  $A_q \sum_{v \neq q} \frac{1}{\alpha_v - \alpha_q}$ across all $i = 1, \dots, n$ instead of only
  $i = q$, and sums $A_i (1 - \alpha_q x_j) e^{-\alpha_q x_j}$ and $A_i x_j e^{-\alpha_q x_j}$
  against $\sum_{i=1}^n A_i = 1$ rather than weighting by $A_q$.
- **Formalization, Counterexamples & Repair** (`Papers.arxiv_2308_01209.MaximumLikelihood`):
  - `Papers.arxiv_2308_01209.hasDerivAt_hypoexpCoeff_self`,
    `Papers.arxiv_2308_01209.hasDerivAt_hypoexpCoeff_of_ne`, and
    `Papers.arxiv_2308_01209.hasDerivAt_ehypoLogLikelihood_rate` prove that the exact partial
    derivative $\partial \ell / \partial \alpha_q$ equals
    `Papers.arxiv_2308_01209.trueScoreAlpha α k x q`.
  - `Papers.arxiv_2308_01209.exists_trueScoreAlpha_eq_zero_and_paperScoreAlpha_ne_zero` exhibits
    distinct positive rates $\vec{\alpha} = (1, 2)$, positive sample $x = (1)$, and positive shape
    $k = 1 - \frac{(e - 2)(e - 1)}{2} > 0$ at which $\partial \ell / \partial \alpha_0 = 0$
    (verified via `HasDerivAt`) while `paperScoreAlpha α k x 0 ≠ 0`.
  - `Papers.arxiv_2308_01209.exists_trueScoreAlpha_ne_paperScoreAlpha_at_mle` further shows that
    on $\vec{\alpha} = (1, 2)$ and $x = (1)$, `trueScoreAlpha` and `paperScoreAlpha` disagree at
    the closed-form shape MLE $k = \hat{k}(\vec{\alpha}, x)$.

### 3. Sign Reversal in the Two-Stage ($n = 2$) Likelihood Formula (Subsection 5.1)

- **Location in `arXiv:2308.01209v1`**: Subsection 5.1, unnumbered likelihood display (lines
  822–827).
- **Observation**: For $n = 2$ distinct rates $\alpha_1 \neq \alpha_2$, the partial-fraction
  weights are $A_1 = \frac{\alpha_2}{\alpha_2 - \alpha_1}$ and
  $A_2 = \frac{\alpha_1}{\alpha_1 - \alpha_2}$, so the hypoexponential density factor is
  $$A_1 \alpha_1 e^{-\alpha_1 x_j} + A_2 \alpha_2 e^{-\alpha_2 x_j} = \frac{e^{-x_j \alpha_2} \alpha_1 \alpha_2}{\alpha_1 - \alpha_2} + \frac{e^{-x_j \alpha_1} \alpha_1 \alpha_2}{\alpha_2 - \alpha_1}.$$
  Lines 823 and 825 print a minus sign between these two fractions instead of a plus sign:
  $$\frac{e^{-x_j \alpha_2} \alpha_1 \alpha_2}{\alpha_1 - \alpha_2} - \frac{e^{-x_j \alpha_1} \alpha_1 \alpha_2}{\alpha_2 - \alpha_1}.$$
  Whenever $0 < \alpha_1 < \alpha_2$ and $x_j > 0$, both terms are negative, so for any odd sample
  size $N$ the printed expression is strictly negative whereas the likelihood is strictly positive.
- **Formalization, Counterexample & Repair** (`Papers.arxiv_2308_01209.MaximumLikelihood`):
  - `Papers.arxiv_2308_01209.exists_ehypoLikelihood_pos_and_paperLikelihoodFin2_neg` proves that
    for $\vec{\alpha} = (1, 2)$, $x = (1)$, and $k = 1$, `ehypoLikelihood α k x > 0` whereas
    `paperLikelihoodFin2 α k x < 0`.
  - The exact two-stage likelihood formulas with the plus sign are proved in
    `Papers.arxiv_2308_01209.ehypoLikelihood_fin2` and
    `Papers.arxiv_2308_01209.ehypoLikelihood_fin2_eq_pow_mul_prod`.

### Typographical Notes on Intermediate Displays

In addition to the three discrepancies above, `EHYPO.tex`
(`arXiv:2308.01209v1`) contains several typographical slips in intermediate expressions that do not
affect the final mathematical formulas formalized in Lean:
- Section 2.2 (line 220) prints $R_\alpha(z) - 1 - G_\alpha(z)$ with `-` in place of `=`.
- Section 3, Corollary 1 (lines 270–279) writes $g_i \in \mathbb{N}^*$ in prose while
  repeating Theorem 1's $\alpha_j$ displays (and writes $(\alpha)_j / i!$ with $j$ for $i$),
  before Corollary 2 (lines 284–296) states the intended integer-exponent case.
- Section 4 nests Proposition 1 (a duplicate of Proposition 2) inside the block of Theorem 3 (lines
  406–410). In Example 4.1, intermediate displays print $1 - e^{-g \alpha_j t}$ and $g_{i,j}$
  (lines 499, 504), $(1 - e^{-\lambda_j t})^{\alpha_j}$ (line 519), and
  $e^{-\lambda_i (n - g_j) t_j}$ (line 541), whereas the four final closed-form expressions (lines
  505, 520, 545, 570–571) are exact and proved verbatim in
  `Papers.arxiv_2308_01209.ExponentiatedHypoexponential`.
- Section 5 intermediate expansions (lines 643–647, 664–670, 680–683, 717–718) omit the inner
  summation $\sum_{i=1}^n$ in the $(k - 1)$ CDF factor, reuse $j$ as both sample and product
  index, and write $n$ for $N$ in lines 680–683; the valid distinct-rate expansions are proved in
  `ehypoPDFReal_eq_sum_hypoexpCoeff` and `ehypoLogLikelihood_eq_sum_hypoexpCoeff`.

## Source & Attribution

- **Title**: *The Exponentiated Hypoexponential Disribution*
- **Author(s)**: Anass Nassabein, Therrar Kadri, Seifideen Kadry, Khaled Smaili
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2308.01209 (`arXiv:2308.01209v1`); arXiv stat.ME (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This directory formalizes all analytical definitions, theorems, corollaries, propositions,
closed-form application identities, and maximum likelihood derivations of `arXiv:2308.01209v1`
(`EHYPO.tex`) under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with zero custom axioms and zero external megatheorems. All
distributions are modeled on canonical Borel probability measures, cumulative distribution
functions, Lebesgue densities (`MeasureTheory.HasPDF` / `MeasureTheory.pdf`), and survival
functions from `Mathlib`, `TauCeti` (`TauCeti.Probability.hypoexponentialMeasure`,
`ProbabilityTheory.expMeasure`), and the shared library module
`PaperLib.Probability.Distributions.Exponentiated` (`ProbabilityTheory.exponentiatedMeasure`,
`ProbabilityTheory.expExpMeasure`).

- **Section 2 (Preliminaries, Equations (1)–(6))**: exponentiated exponential (`EE`) CDF and PDF
  (`cdf_expExpMeasure_of_pos`, `expExpPDFReal_eq_of_pos`), distinct-rate hypoexponential
  partial-fraction coefficients $A_i = \prod_{j \neq i} \frac{\alpha_j}{\alpha_j - \alpha_i}$
  (`hypoexpCoeff`, `hypoexpCoeff_sum_eq_one`, `hypoexpCoeff_fin2`,
  `hypoexponentialPDFReal_eq_sum_hypoexpCoeff`, `cdf_hypoexponentialMeasure_eq_sum_hypoexpCoeff`),
  and general Lehmann-alternative exponentiated distribution identities
  (`cdf_exponentiatedMeasure_eq`, `exponentiatedPDFReal_cdf_of_pos`,
  `survivalFun_exponentiatedMeasure_eq`, `exponentiatedHazard_cdf_eq`).
- **Section 3 (Maximum Exponentiated Exponential Distribution, Theorem 1, Corollaries 1–2,
  Equations (9)–(12))**: construction of `meeMeasure rate shape` as the law of the coordinatewise
  maximum of independent `expExpMeasure (rate j) (shape j)` random variables
  (`hasLaw_sup'_meeMeasure`), product CDF `cdf_meeMeasure_eq_prod` / `cdf_meeMeasure_of_nonneg`,
  Lebesgue density `meePDFReal` / `meePDF` (`hasDerivAt_cdf_meeMeasure`,
  `meeMeasure_eq_withDensity`, `hasPDF_of_hasLaw_meeMeasure`,
  `pdf_eq_meePDF_of_hasLaw_meeMeasure`), the repaired real-exponent generalized binomial series
  `cdf_meeMeasure_eq_prod_tsum` together with compiling counterexamples to the divergent printed
  series of Theorem 1 (`## Formalization Notes` §1), positive-integer specializations
  (`cdf_meeMeasure_nat_eq_prod_sum`, `meePDFReal_nat_of_pos`), reliability and hazard rate formulas
  (`survivalFun_meeMeasure_eq_one_sub_prod_tsum`, `survivalFun_meeMeasure_nat_of_nonneg`,
  `meeHazard_eq_div_one_sub_prod_tsum`, `meeHazard_nat_of_pos`), and the multi-index extension
  `meeNatMeasure` permitting zero shape coordinates via point masses at `0`.
- **Section 4 (Exponentiated Hypoexponential Distribution, Theorems 2–4, Propositions 1–2,
  Subsection 4.1 Example 4.1)**: construction of `ehypoMeasure α k` as
  `exponentiatedMeasure (hypoexponentialMeasure α) k` with i.i.d. finite-maximum realization
  `ehypoMeasure_natCast_eq_map_sup'`, Lebesgue density `ehypoPDFReal` / `ehypoPDF`, and hazard rate
  `ehypoHazard`; the simplex index set `simplexIndices` and multinomial-partial-fraction
  coefficients `ehypoCoeff` summing to `1` (`sum_ehypoCoeff_eq_one`, **Proposition 2** and its
  duplicate **Proposition 1**); exact
  `MEE` mixture decompositions for positive integer exponent $k \in \mathbb{N}^*$ covering the CDF
  (`cdf_ehypoMeasure_nat_eq_sum_meeNatMeasure`, **Theorem 2**), PDF
  (`ehypoPDFReal_nat_eq_sum_meePDFReal`, **Theorem 3**, proved via term-by-term differentiation),
  reliability function (`survivalFun_ehypoMeasure_nat_eq_sum`, **Theorem 4**), and hazard rate
  (`ehypoHazard_nat_eq_div_sum`, **Theorem 4**); and the complete three-stage application
  $\vec{\alpha} = (5, 4, 3)$, $k = 3$ (**Example 4.1**: `hypoexpCoeff_exampleAlpha`,
  `card_simplexIndices_fin3_three`, `ehypoPDFReal_exampleAlpha`, `cdf_ehypoMeasure_exampleAlpha`,
  `survivalFun_ehypoMeasure_exampleAlpha`, `ehypoHazard_exampleAlpha`).
- **Section 5 (Maximum Likelihood Estimation & Subsection 5.1)**: distinct-rate density expansion
  `ehypoPDFReal_eq_sum_hypoexpCoeff`, sample likelihood `ehypoLikelihood` and log-likelihood
  `ehypoLogLikelihood` (`log_ehypoLikelihood_eq`, `ehypoLogLikelihood_eq_sum_hypoexpCoeff`);
  closed-form shape MLE `ehypoShapeMLE` with strict positivity (`ehypoShapeMLE_pos`), exact score
  derivative (`hasDerivAt_ehypoLogLikelihood_shape`), stationary-point equivalence
  (`deriv_ehypoLogLikelihood_shape_eq_zero_iff`), strict concavity
  (`strictConcaveOn_ehypoLogLikelihood_shape`), and unique global maximality on $(0, \infty)$
  (`ehypoLogLikelihood_le_ehypoShapeMLE`, `ehypoLogLikelihood_eq_ehypoShapeMLE_iff`); the exact
  rate score derivative `trueScoreAlpha` (`hasDerivAt_ehypoLogLikelihood_rate`) together with
  counterexamples to the printed implicit rate score equation (`## Formalization Notes` §2); and the exact
  two-stage ($n = 2$) likelihood `ehypoLikelihood_fin2` / `ehypoLikelihood_fin2_eq_pow_mul_prod`
  together with a counterexample to the printed sign-reversed expression (`## Formalization Notes` §3).

**Non-theorem scope boundary**: The illustrative function plots (Figures 1–5), graphical reading
$R_Y(2) \approx 0.0588886$, Mathematica numerical root-finding on the 128-patient bladder-cancer
remission dataset, and empirical goodness-of-fit comparison tables (Tables 1–2: $-2\log L$, AIC,
AICC, BIC, $A^*$, $W^*$) in Subsections 4.1 and 5.1 are empirical/numerical illustrations rather
than mathematical theorems and are not formalized.

## Module Map

| Module | Source Coverage (`arXiv:2308.01209v1`) | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2308_01209/` | Umbrella re-export | Re-exports all three leaf modules |
| `Papers/arxiv_2308_01209/MaxExpExp.lean` | Sections 2–3 (Preliminaries, Theorem 1, Corollaries 1–2, Eqs. (1)–(6), (9)–(12)) | `hypoexpCoeff`, `meeMeasure`, `meePDFReal`, `meeHazard`, `meeNatMeasure`, `cdf_meeMeasure_eq_prod_tsum`, `cdf_meeMeasure_nat_eq_prod_sum`, `meePDFReal_nat_of_pos`, `tsum_paperMeeSeriesTerm_half_ne_cdf_fin2`, `not_summable_complexPaperMeeSeriesTerm_half` |
| `Papers/arxiv_2308_01209/ExponentiatedHypoexponential.lean` | Section 4 (Theorems 2–4, Propositions 1–2, Subsection 4.1 Example 4.1, Eqs. (13)–(18)) | `ehypoMeasure`, `ehypoPDFReal`, `ehypoHazard`, `simplexIndices`, `ehypoCoeff`, `sum_ehypoCoeff_eq_one`, `cdf_ehypoMeasure_nat_eq_sum_meeNatMeasure`, `ehypoPDFReal_nat_eq_sum_meePDFReal`, `survivalFun_ehypoMeasure_nat_eq_sum`, `ehypoHazard_nat_eq_div_sum`, `ehypoPDFReal_exampleAlpha`, `cdf_ehypoMeasure_exampleAlpha`, `survivalFun_ehypoMeasure_exampleAlpha`, `ehypoHazard_exampleAlpha` |
| `Papers/arxiv_2308_01209/MaximumLikelihood.lean` | Section 5 & Subsection 5.1 (MLE, rate score equation, two-stage likelihood) | `ehypoLikelihood`, `ehypoLogLikelihood`, `ehypoShapeMLE`, `ehypoLogLikelihood_le_ehypoShapeMLE`, `ehypoLogLikelihood_eq_ehypoShapeMLE_iff`, `trueScoreAlpha`, `hasDerivAt_ehypoLogLikelihood_rate`, `ehypoLikelihood_fin2`, `exists_trueScoreAlpha_eq_zero_and_paperScoreAlpha_ne_zero`, `exists_ehypoLikelihood_pos_and_paperLikelihoodFin2_neg` |
| `PaperLib/Probability/Distributions/Exponentiated.lean` | Reusable textbook foundation (Lehmann alternatives and Gupta–Kundu `EE` family) | `ProbabilityTheory.exponentiatedMeasure`, `ProbabilityTheory.exponentiatedPDFReal`, `ProbabilityTheory.exponentiatedHazard`, `ProbabilityTheory.expExpMeasure`, `ProbabilityTheory.expExpPDFReal` |
