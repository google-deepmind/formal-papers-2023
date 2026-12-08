# Formalization of `arXiv:2306.14239v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Paper**: A. A. Khartov and I. A. Limar, *Asymptotic analysis in multivariate worst case
approximation with Gaussian kernels* (`arXiv:2306.14239v1`,
`main.tex`).

**Root Umbrella**: `Papers/arxiv_2306_14239/` (`Papers.arxiv_2306_14239`).

**Namespace**: `Papers.arxiv_2306_14239`.

## Formalization Notes

See [Formalization Notes](#formalization-notes) for the `1 / √π` vs. `1 / √(2π)` normalization formalization note in
Proposition 2 (`main.tex:519`, `arXiv:2306.14239v1`), compiling disproofs
(`Papers.arxiv_2306_14239.not_tendsto_sup_abs_cdf_wrong_norm` and
`Papers.arxiv_2306_14239.not_tendsto_sup_abs_cdf_wrong_norm_canonical`), and amended statements
(`Papers.arxiv_2306_14239.proposition_normal` and
`Papers.arxiv_2306_14239.proposition_normal_canonical`).

Source: `main.tex` (`arXiv:2306.14239v1`, A. A. Khartov and
I. A. Limar, *Asymptotic analysis in multivariate worst case approximation with Gaussian kernels*).

### Verified Formalization note

### 1. Missing Factor `2` in Standard Normal CDF Normalization (`main.tex:519`, `arXiv:2306.14239v1`)

1. **Source location**: `main.tex` (`arXiv:2306.14239v1`),
   Section 3, Proposition 2 (lines 512–521, specifically line 519):
   $$\Phi(x) \defeq \frac{1}{\sqrt{\pi}} \int_{-\infty}^x e^{-u^2/2}\, \mathrm{d}u, \qquad x \in \R.$$
2. **Counterexample and mathematical explanation**: The standard normal density is
   $\frac{1}{\sqrt{2\pi}} e^{-u^2/2}$, not $\frac{1}{\sqrt{\pi}} e^{-u^2/2}$. Writing
   $\Phi_{\mathrm{wrong}}(x) := (\sqrt{\pi})^{-1} \int_{-\infty}^x e^{-u^2/2}\,\mathrm{d}u$, we have
   $\Phi_{\mathrm{wrong}}(x) = \sqrt{2}\,\Phi_{\mathrm{true}}(x)$ for all $x \in \R$, so
   $\lim_{x \to +\infty} \Phi_{\mathrm{wrong}}(x) = \sqrt{2} \ne 1$. For any dimension $d \ge 1$ and
   any probability measure $\mathbf{P}_d$ (such as the distribution of the standardized sum
   $(S_{d, \varepsilon_d} - \mathbf{E} S_{d, \varepsilon_d}) / \sqrt{\mathbf{Var} S_{d, \varepsilon_d}}$
   satisfying all standing and local hypotheses of Proposition 2), taking $x \to +\infty$ gives
   $$\sup_{x \in \R} \bigl|\mathbf{P}_d(Z_d \le x) - \Phi_{\mathrm{wrong}}(x)\bigr| \ge \sqrt{2} - 1 > 0.$$
   Hence uniform (and pointwise for large $x$) convergence to $\Phi_{\mathrm{wrong}}$ fails for
   every valid input $(\gamma, (\varepsilon_d)_{d \ge 1})$. In Section 4 (`main.tex:726–727`), the
   authors evaluate $\Phi(0) - \Phi(-1)$ using the intended factor $\frac{1}{\sqrt{2\pi}}$.
3. **Compiling Lean disproof (under standard Lean axioms)**: Committed in
   `Papers/arxiv-2306.14239/NormalLimit.lean`:
   - `Papers.arxiv_2306_14239.wrongNormalCdf`: defines the literal `main.tex:519` integral
     `(Real.sqrt Real.pi)⁻¹ * ∫ u in Set.Iic x, Real.exp (-(u ^ 2 / 2))`.
   - `Papers.arxiv_2306_14239.cdf_gaussianReal_zero_one_eq_inv_sqrt_two_pi` and
     `Papers.arxiv_2306_14239.wrongNormalCdf_eq_sqrt_two_mul_cdf`: prove
     `wrongNormalCdf x = Real.sqrt 2 * cdf (gaussianReal 0 1) x` for all `x : ℝ`.
   - `Papers.arxiv_2306_14239.not_tendsto_sup_abs_cdf_wrong_norm`: proves that for **all**
     `γ > 0`, **all** sequences `ε d ∈ (0, 1)`, and **all** independent families `U ν`, the uniform
     supremum distance to `wrongNormalCdf` does not tend to `0`.
   - `Papers.arxiv_2306_14239.not_tendsto_sup_abs_cdf_wrong_norm_canonical`: instantiates the
     disproof on the canonical product probability space `geomInfSpace` with `γ = 1` and
     `ε d = 1 / (d + 2)`.
4. **Sharp amended theorem and downstream results**: Committed in
   `Papers/arxiv-2306.14239/NormalLimit.lean` and `Papers/arxiv-2306.14239/MainTheorems.lean`:
   - `Papers.arxiv_2306_14239.proposition_normal` and
     `Papers.arxiv_2306_14239.proposition_normal_canonical` replace `wrongNormalCdf` with the
     standard normal cumulative distribution function `ProbabilityTheory.cdf (gaussianReal 0 1)`
     ($\frac{1}{\sqrt{2\pi}} \int_{-\infty}^x e^{-u^2/2}\,\mathrm{d}u$) under the exact original
     hypotheses and prove uniform convergence on `ℝ`.
   - `Papers.arxiv_2306_14239.logarithmic_nonfixed_error_theorem` and
     `Papers.arxiv_2306_14239.logarithmic_nonfixed_error_theorem_exists` establish Theorem 2
     (`main.tex:246–257`) using the amended Proposition 2.

## Source & Attribution

- **Title**: *Asymptotic analysis in multivariate worst case approximation with Gaussian kernels*
- **Author(s)**: A. A. Khartov, I. A. Limar
- **Copyright**: Copyright © 2023 A. A. Khartov, I. A. Limar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.14239 (`arXiv:2306.14239v1`); published in *Journal of
  Complexity* (2024), DOI: `10.1016/j.jco.2024.101838`.
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes)
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map & Source Correspondence

| Module | Mathematical Scope | Primary `.tex` Correspondence |
|:--- |:--- |:--- |
| `Constants.lean` | Spectral decay ratio `omega` and inverse-log scale `cOmega` | Eq. (4) (`ω`), Eq. (6) (`c_ω`) (`main.tex:164, 211`) |
| `GaussianKernel.lean` | 1D/`d`-D Gaussian kernels, Hermite eigenfunctions, Mehler–Mercer sums, `GaussianL2`, `gaussL2Basis` | Eq. (1) (`K_d`), $L_{2,d}$, $\lambda_k$, $\psi_k$, $\lambda_{k_1,\dots,k_d}$ (`main.tex:110–183`) |
| `GaussianRKHS.lean` | Canonical Kolmogorov RKHS `GaussRKHS`, embedding `gaussAppCLM` (`APP_d`), integral operator `gaussIntegralOp` (`I_d`) | $H_{d,\gamma}$, $\mathrm{APP}_d$, $I_d$, $e(d,0)=\sqrt{(1-\omega)^d}$ (`main.tex:107–184`) |
| `MGFCalculus.lean` | Exponential-tilting MGF `expTiltMgf`, `lemma_second_step`, optimal tilt `nuOpt`, distributional bridges, `geomInfSpace` witness | Lemma 2, Eq. (13) (`ν_{d,ε}`), Eq. (14) (`main.tex:316–381, 429–437`) |
| `PoissonLimit.lean` | Quantitative `O(1/d)` Poisson limit for tilted sums at `nuOpt` | Proposition 1 (`main.tex:452–509`) |
| `WorstCaseComplexity.lean` | `IsNRankAlgorithm`, worst-case errors, spectral ranking (`sortedEigenval_*`), `optimalAlgorithm`, `infoComplexity`, tilted integral identities | Eq. (2) (`n(d,ε)`), Eq. (3), Lemmas 1 & 3, Eq. (15) (`main.tex:121–160, 182–183, 278–447`) |
| `NormalLimit.lean` | Uniform normal CDF convergence via Lévy continuity + Pólya uniformity, plus disproof of `1 / √π` typo | Proposition 2 (`main.tex:512–643`) & [Formalization Notes](#formalization-notes) |
| `MainTheorems.lean` | `IsQPT`, `IsPT`, `IsSPT`, `IsECQPT`, fixed-error Theorem 1, logarithmic non-fixed-error Theorem 2, negative tractability, joint intended-domain witness | Section 2 (Eq. (5) for QPT; Theorem 1; Theorem 2; `main.tex:204–271, 648–740`) |
