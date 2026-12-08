# Formalization of *An introduction on the multivariate normal-ratio distribution* (`arXiv:2310.14306`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record three mathematical formulation discrepancies and several minor notational
notes identified while formalizing Sheng Yang and Zhengtao Gui, *An introduction on the
multivariate normal-ratio distribution* (`arXiv:2310.14306`,
`main.tex`). Each discrepancy cites the exact compiled LaTeX
location, exhibits a compiling Lean 4 counterexample satisfying all standing assumptions of the
preprint, and points to the amended theorem proved in `Papers/arxiv-2310.14306/`.

---

### 1. Determinant Exponent in the Normalizing Constant

- **Compiled source location (`arXiv:2310.14306`)**: `main.tex`, Section 1, line 48 (displayed
  multivariate normal density) and Section 2.1, line 62
  ($c = \frac{1}{(2\pi)^{\frac{p}{2}} |\boldsymbol{\Sigma}|^{-\frac{1}{2}}}$).
- **Note**: Placing $|\boldsymbol{\Sigma}|^{-1/2}$ in the denominator multiplies the density
  by $|\boldsymbol{\Sigma}|^{1/2}$ instead of $|\boldsymbol{\Sigma}|^{-1/2}$, yielding an overall
  factor of $|\boldsymbol{\Sigma}|$ relative to the normalized multivariate normal density
  $c_{\mathrm{true}} = (2\pi)^{-p/2} |\boldsymbol{\Sigma}|^{-1/2}$. Whenever
  $|\boldsymbol{\Sigma}| \neq 1$, both the literal multivariate normal formula and the resulting
  literal normal-ratio formula integrate to $|\boldsymbol{\Sigma}| \neq 1$ rather than $1$.
- **Lean counterexamples (`Defs.lean`, `PushforwardDensity.lean`)**:
  - `Papers.arxiv_2310_14306.normalRatioNormConstLit_eq_det_mul_normalRatioNormConst`,
    `Papers.arxiv_2310_14306.integral_multivariateGaussianPDFLitReal_eq_det`, and
    `Papers.arxiv_2310_14306.integral_normalRatioPDFLitReal_eq_det`.
  - `Papers.arxiv_2310_14306.exists_normConstLit_counterexample` (exhibiting $\mu = 0$ and
    $\boldsymbol{\Sigma} = 2 I_{d+1} \succ 0$, where both literal densities integrate to
    $2^{d+1} \neq 1$).
- **Amended statements (`Defs.lean`, `PushforwardDensity.lean`)**:
  - `Papers.arxiv_2310_14306.normalRatioNormConst`, `Papers.arxiv_2310_14306.normalRatioPDFReal`,
    `Papers.arxiv_2310_14306.normalRatioMeasure_eq_withDensity`, and
    `Papers.arxiv_2310_14306.integral_normalRatioPDFReal_eq_one` (proving total integral $1$ for all
    $\boldsymbol{\Sigma} \succ 0$).

---

### 2. Sign of the Second Sum and Omitted $b = 0$ Boundary in Even Dimensions

- **Compiled source location (`arXiv:2310.14306`)**: `main.tex`, Section 2.2, lines 137, 141,
  144–149, 168, 175–181 ($b < 0$), and 184–192 ($b > 0$).
- **Note**:
  1. **Sign discrepancy for $b < 0$**: On line 146, splitting $-\int_{-\infty}^{-b/a}$ produces
     $-\int_{b/a}^{-b/a}$, which for even exponents $u^{2i}$ equals $-2\int_0^{-b/a}$. Dropping
     this minus sign yields a `+` in front of the second sum on lines 178–179. Because $p$ is even
     ($p - 1$ odd) and $b < 0$, the outer factor $b^{p-1}$ is strictly negative while $b^{-2i} > 0$,
     so the `+` sign makes the even-power contribution negative and can make the entire formula
     strictly negative.
  2. **Omitted $b = 0$ boundary and $b^{-i}$ factors**: Factoring out $b^{p-1}$ and dividing by
     $b^i$ on lines 137, 177–179, and 188–190 leaves $b = 0$ (i.e. $W'\boldsymbol{\Sigma}^{-1}
     \boldsymbol{\mu} = 0$, which occurs in particular for every centered Gaussian
     $\boldsymbol{\mu} = 0$) outside both the $b < 0$ and $b > 0$ branches, where $b^{p-1}$
     vanishes and $b^{-i}$ is singular.
- **Lean counterexamples (`Defs.lean`, `OddAndEvenDensity.lean`)**:
  - `Papers.arxiv_2310_14306.normalRatioPDFEvenNegLit_lt_zero_witness` (for $p = 2$,
    $\boldsymbol{\Sigma} = I_2 \succ 0$, $\boldsymbol{\mu} = (-2, 0)$, and $y = (0)$, where
    $b = -2 < 0$, proving `normalRatioPDFEvenNegLit μ 1 y < 0 < normalRatioPDFReal μ 1 y`).
  - `Papers.arxiv_2310_14306.normalRatioPDFEvenPos_zero_witness` (for $p = 2$,
    $\boldsymbol{\Sigma} = I_2 \succ 0$, $\boldsymbol{\mu} = (0, 0)$, and $y = (0)$, where
    $b = 0$, showing `normalRatioPDFEvenPos 0 1 0 = 0` and `normalRatioPDFEvenNegLit 0 1 0 = 0`
    while `normalRatioPDFReal 0 1 0 = normalRatioPDFEvenZero 0 1 0 = π⁻¹ > 0`).
- **Amended statements (`Defs.lean`, `OddAndEvenDensity.lean`)**:
  - `Papers.arxiv_2310_14306.normalRatioPDFEvenNegRepaired` (replacing `+` with `-` in the second sum),
    `Papers.arxiv_2310_14306.normalRatioPDFEvenZero` (explicit $b = 0$ closed form), and
    `Papers.arxiv_2310_14306.normalRatioPDFEven` (unified all-$b$ formula avoiding $b^{-i}$), with
    `Papers.arxiv_2310_14306.normalRatioPDFReal_eq_even`,
    `Papers.arxiv_2310_14306.normalRatioPDFReal_eq_even_neg`,
    `Papers.arxiv_2310_14306.normalRatioPDFReal_eq_even_pos`,
    `Papers.arxiv_2310_14306.normalRatioPDFReal_eq_even_zero`, and
    `Papers.arxiv_2310_14306.normalRatioPDFReal_eq_even_evaluated`.

---

### 3. Off-Diagonal Covariance Entry in the Section 3 Example

- **Compiled source location (`arXiv:2310.14306`)**: `main.tex`, Section 3, lines 233 and 235–239.
- **Note**: For normal random variables $(x, y, z)$ with means $(10, 0, 0)$, unit variances
  ($\sigma^2 = 1$), and pairwise correlations $\rho_{xy} = \rho_{xz} = \rho_{yz} = 0.5$, and
  threshold $\boldsymbol{t} = (2, 3)$, line 233 writes
  $$\mathrm{Cov}(y - 2x, z - 3x) = \mathrm{Cov}(y, z) - 2\mathrm{Cov}(x, z) - 3\mathrm{Cov}(x, y)
    + 6\mathrm{Var}(x) = 4.5$$
  and lines 235–239 display $\boldsymbol{\Sigma} = \begin{bmatrix} 3 & 4.5 \\ 4.5 & 7
  \end{bmatrix}$. Substituting the stated variances and covariances gives
  $0.5 - 2(0.5) - 3(0.5) + 6(1) = 4$, so the transformed covariance matrix is
  $\begin{bmatrix} 3 & 4 \\ 4 & 7 \end{bmatrix}$.
- **Lean counterexample (`Defs.lean`, `NormalApproximation.lean`)**:
  - `Papers.arxiv_2310_14306.exampleOutCov_zero_one` (`= 4`),
    `Papers.arxiv_2310_14306.exampleOutCov2_zero_one` (`= 4`),
    `Papers.arxiv_2310_14306.exampleOutCov2Lit_zero_one` (`= 9/2`), and
    `Papers.arxiv_2310_14306.exampleOutCov2_ne_exampleOutCov2Lit`
    (`exampleOutCov2 ≠ exampleOutCov2Lit`), verified directly on `exampleCov3_posDef`.
- **Amended statements (`NormalApproximation.lean`)**:
  - `Papers.arxiv_2310_14306.exampleOutCov_eq`, `Papers.arxiv_2310_14306.map_ratioLinearDiff_example`, and
    `Papers.arxiv_2310_14306.abs_normalRatioMeasure_example_lt_sub_le`.

---

### 4. Minor Typographical and Standing-Convention Notes

- **Line 74 (`main.tex`)**: $L = u'\Sigma^{-1}\mu + 1$ writes $u'$ as a typographical misprint for
  $\mu'$; `ratioQuadL` uses $\langle \mu, \Sigma^{-1} \mu \rangle + 1$.
- **Line 76 (`main.tex`)**: $(L/M) - 4(K^2/4M^2)$ contains an extraneous factor $4$ on the left
  side of the identity whose right side matches $L/M - K^2/(4M^2)$ (`ratioDiscrA`).
- **Line 107 (`main.tex`)**: The index list $j = 1, 2, \dots, (p-1)/2$ omits $j = 0$, which is
  included in the final sum on line 123 (`Finset.range (m + 1)` in `normalRatioPDFOdd`).
- **Line 220 (`main.tex`)**: The heuristic condition that $x_1$ remains strictly positive cannot
  hold everywhere for a nondegenerate normal coordinate; `NormalApproximation.lean` formalizes both
  the exact equality under almost-sure positivity (`measureReal_normalRatioMap_lt_eq_of_ae_pos`)
  and the unconditional bound by $\Pr(x_1 \le 0)$
  (`abs_normalRatioMeasure_lt_sub_ratioLinearDiff_lt_le`).
- **Line 225 (`main.tex`)**: The second occurrence of `$\mu_x = 0$` is a misprint for `$\mu_z = 0$`.
- **Line 267 (`main.tex`)**: Stating that $(\varepsilon_p, \varepsilon_m)$ has the multivariate
  normal-ratio distribution implicitly requires joint normality of $(y, \beta_1 p, \beta_2 m)$
  rather than merely marginal normality; `Applications.lean` derives joint normality directly from
  joint normality of $(p, m, \varepsilon)$ (and from bivariate normal $(p, m)$ with independent
  normal error $\varepsilon$).

## Source & Attribution

- **Title**: *An introduction on the multivariate normal-ratio distribution*
- **Authors**: Sheng Yang and Zhengtao Gui
- **Source**: [https://arxiv.org/abs/2310.14306](https://arxiv.org/abs/2310.14306) (`arXiv:2310.14306v2`, submitted 2023-10-22)
- **Copyright**: Copyright © 2023 Sheng Yang and Zhengtao Gui, retained under the license below.
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (full legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: Pursuant to Section 5 (*Disclaimer of Warranties and Limitation of Liability*) of `CC BY 4.0`, the original work is licensed "as-is" and "as-available", without warranties or conditions of any kind.
- **Modifications & Adaptation**: These Lean 4 modules (`Papers/arxiv_2310_14306/` and `Papers/arxiv-2310.14306/*.lean`) together with `README.md` constitute an AI-generated mathematical formalization adapted from the `arXiv:2310.14306` LaTeX preprint (`main.tex`).
- **Non-Endorsement**: Nothing in this formalization or documentation implies endorsement, approval, or sponsorship by the original authors or licensors.

---

## Scope

Every declaration in `Papers.arxiv_2310_14306` is proved under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`), with no custom axioms, megatheorems, or conditional
conjecture hypotheses.

- **Formalized mathematical content**:
  - **Sections 1–2**: Canonical ratio pushforward `normalRatioMeasure` of
    `ProbabilityTheory.multivariateGaussian` on `EuclideanSpace ℝ (Fin (d + 1))` along
    $Y = (x_2/x_1, \dots, x_p/x_1)$, the ray Jacobian determinant $z^{p-1}$ (`|z|^{p-1}`), the
    joint density of $(x_1, Y)$ and marginal density `normalRatioPDFReal`, strict positivity of
    $a = L/M - K^2/(4M^2)$ via Cauchy–Schwarz, the closed-form Gamma-polynomial density
    `normalRatioPDFOdd` for odd dimensions $p = 2m + 1$, the unified and regime-split density
    formulas (`normalRatioPDFEven`, `normalRatioPDFEvenPos`, `normalRatioPDFEvenNegRepaired`,
    `normalRatioPDFEvenZero`) and `TauCeti.lowerIncompleteGamma` / `Real.Gamma` evaluation
    `normalRatioPDFEvenEvaluated` for even dimensions $p = 2m + 2$, and non-existence of a finite
    first moment in the standard Cauchy specialization ($p = 2, \mu = 0, \Sigma = I_2$).
  - **Section 3 (Normal Approximation & Worked Example)**: Exact orthant equivalence when $x_1 > 0$
    almost surely, the general quantitative approximation bound
    $\lvert \Pr(Y < t) - \Pr(x_{i+1} - t_i x_1 < 0) \rvert \le \Pr(x_1 \le 0)$, the exact
    multivariate Gaussian law of the linear combination $x_{i+1} - t_i x_1$, verification of the
    trivariate normal example (mean $(-20, -30)$, covariance $\begin{bmatrix} 3 & 4 \\ 4 & 7
    \end{bmatrix}$), and the Chernoff bound $\Pr(x_1 \le 0) \le e^{-50}$.
  - **Section 4 (Economic Demand Elasticities)**: Partial derivatives and elasticity formulas for
    $y = \beta_0 + \beta_1 p + \beta_2 m + \varepsilon$, the trivariate Gaussian law of
    $(y, \beta_1 p, \beta_2 m)$ derived from joint normality of $(p, m, \varepsilon)$ (including
    bivariate normal $(p, m)$ with independent $\varepsilon \sim \mathcal{N}(0, v_\varepsilon)$),
    identification of $(\varepsilon_p, \varepsilon_m)$ with `normalRatioMeasure` and the explicit
    $p = 3$ odd density `normalRatioPDFOdd`, and a concrete correlated non-degenerate economic
    witness.
  - **Section 5 (Marsaglia Bivariate Reduction)**: Exact reduction of a bivariate correlated
    Gaussian ratio $x_0 / x_1$ to $c + d (a + X) / (b + Y)$ with independent standard normals
    $X, Y \sim \mathcal{N}(0, 1)$ and $a, b \ge 0$, together with a singular-covariance sharpness
    witness.
- **Outside formalization scope**: Numerical table lookups for bivariate normal CDFs cited from
  Owen (1956) in Section 3 and informal open research directions in Section 5.

---

## Section-to-Module Mapping

| Preprint Section (`arXiv:2310.14306`) | Lean 4 Module | Key Contents |
|:--- |:--- |:--- |
| Sections 1–4 | `Papers.arxiv_2310_14306.Defs` | `ratioDirection`, `ratioTransform`, `normalRatioMap`, `normalRatioMeasure`, `jointRatioPDFReal`, `normalRatioPDFReal`, quadratic parameters (`M, K, L, b, a`) with `ratioDiscrA_pos`, odd/even density formulas, `ratioLinearDiff`, `demandLinearModel`, `elasticityPair` |
| Sections 1–2 | `Papers.arxiv_2310_14306.PushforwardDensity` | Fréchet derivative & Jacobian `z ^ d`, `normalRatioMeasure_eq_withDensity`, `hasPDF_normalRatioMeasure`, `integral_normalRatioPDFReal_eq_one`, Cauchy moment non-existence, normalizing-constant discrepancy witness |
| Sections 2.1–2.2 | `Papers.arxiv_2310_14306.OddAndEvenDensity` | Gaussian odd/even polynomial integrals, `normalRatioPDFReal_eq_odd`, reflection lemmas, `normalRatioPDFReal_eq_even`, sign-regime specializations, incomplete-Gamma evaluation, Section 2.2 counterexamples and witnesses |
| Sections 3 & 5 | `Papers.arxiv_2310_14306.NormalApproximation` | Orthant error bound `abs_normalRatioMeasure_lt_sub_multivariateGaussian_le`, `map_ratioLinearDiff_multivariateGaussian`, trivariate example & Chernoff bound `≤ exp (-50)`, `exampleOutCov2_ne_exampleOutCov2Lit`, Marsaglia reduction |
| Section 4 | `Papers.arxiv_2310_14306.Applications` | Regression partial derivatives, `hasLaw_demand_and_scaled_inputs`, `hasLaw_elasticityPair_normalRatioMeasure`, `pdf_elasticityPair_ae_eq_odd`, correlated economic witness |
| Sections 1–5 (Umbrella) | `Papers.arxiv_2310_14306` | Re-exports all five submodules |

See `## Formalization Notes` for details on the statement discrepancies identified
during formalization and their repaired counterparts.

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2310_14306'
```
