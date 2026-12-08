# Infimum Values of Exceedance Probabilities for Infinitely Divisible Distributions (`arXiv:2308.07678`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization (under standard Lean axioms: `propext`, `Classical.choice`, `Quot.sound`) of the results in Ze-Chun Hu, Peng Lu, Qian-Qian Zhou, and Xing-Wang Zhou, *"The infimum values of the probability functions for some infinitely divisible distributions motivated by Chv\'{a}tal's theorem"* (`arXiv:2308.07678`, submitted 2023-08-15).

## Formalization Notes

The notes below record mathematical discrepancies identified while formalizing Ze-Chun Hu, Peng Lu, Qian-Qian Zhou, and Xing-Wang Zhou, *"The infimum values of the probability functions for some infinitely divisible distributions motivated by Chv\'{a}tal's theorem"* (`arXiv:2308.07678`, submitted 2023-08-15).

### 1. Proof-Step Limit Discrepancy in Section 3.2 (Proposition 3.2(i), $\kappa < 1$)

- **Source location**: `main.tex` (`arXiv:2308.07678`), Section 3.2 (*Gumbel distribution*), proof of Proposition 3.2, line 341.
- **Note**: For $\kappa < 1$, the function
  $$g_\kappa(x) = e^{-e^{-[(\kappa - 1)x + \kappa \gamma]}}, \qquad x \in \mathbb{R},$$
  has derivative $g_\kappa'(x) = (\kappa - 1)e^{-h_\kappa(x)}e^{-e^{-h_\kappa(x)}} < 0$, so $g_\kappa$ is strictly decreasing on $\mathbb{R}$. Consequently, its infimum over $\mathbb{R}$ is attained in the right-tail limit $x \to +\infty$, as stated in Proposition 3.2(i) (line 315):
  $$\inf_{x \in \mathbb{R}} g_\kappa(x) = \lim_{x \to \infty} g_\kappa(x) = 0.$$
  In the proof on line 341, however, the text states
  $$\inf_{x \in \mathbb{R}} g_\kappa(x) = \lim_{x \to -\infty} g_\kappa(x) = 0.$$
  In fact, when $\kappa < 1$, we have $-(\kappa - 1) > 0$, so as $x \to -\infty$ the inner exponent $-[(\kappa - 1)x + \kappa\gamma]$ tends to $-\infty$, $e^{-[(\kappa - 1)x + \kappa\gamma]} \to 0$, and therefore $\lim_{x \to -\infty} g_\kappa(x) = e^0 = 1$.
- **Lean counterexample**: In `Papers/arxiv_2308_07678/GumbelLogistic.lean` (within `namespace Papers.arxiv_2308_07678`):
  - `gumbelProbFn_tendsto_atBot_one_of_lt_one` proves $\lim_{x \to -\infty} g_\kappa(x) = 1$ for every $\kappa < 1$.
  - `gumbelProbFn_not_tendsto_atBot_zero` proves $\neg \mathrm{Tendsto}\,(g_\kappa)\,\mathrm{atBot}\,(\mathcal{N}\,0)$ for every $\kappa < 1$.
  - `gumbelProbFn_half_not_tendsto_atBot_zero` provides an explicit witness satisfying the paper's standing positivity assumption $0 < \kappa$ and the case hypothesis $\kappa < 1$, namely $\kappa = 1/2$:
    $$(0 : \mathbb{R}) < 1/2 \;\wedge\; (1/2 : \mathbb{R}) < 1 \;\wedge\; \neg\,\mathrm{Filter.Tendsto}\,(g_{1/2})\,\mathrm{Filter.atBot}\,(\mathrm{nhds}\,0).$$
- **Amended formalization**: `gumbelProbFn_tendsto_atTop_of_lt_one` proves the right-tail limit $\lim_{x \to +\infty} g_\kappa(x) = 0$ for $\kappa < 1$, which combines with `gumbelProbFn_strictAnti_of_lt_one` to establish `sInf_gumbelProbFn_of_lt_one` and `sInf_gumbel_prob_of_lt_one`, matching the statement of Proposition 3.2(i).

## Source & Attribution

- **Title**: *The infimum values of the probability functions for some infinitely divisible distributions motivated by Chv\'{a}tal's theorem*
- **Author(s)**: Ze-Chun Hu, Peng Lu, Qian-Qian Zhou, Xing-Wang Zhou
- **Copyright**: Copyright © 2023 Ze-Chun Hu, Peng Lu, Qian-Qian Zhou, Xing-Wang Zhou (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.07678 (`arXiv:2308.07678v2`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

For a random variable $X$ with finite expectation $\mathbb{E}[X]$ and a parameter $\kappa > 0$, the paper studies the infimum over distribution parameters of the exceedance-complement probability $\mathbb{P}(X \le \kappa \mathbb{E}[X])$ across four infinitely divisible parametric families:

1. **Inverse Gaussian distribution** (`InverseGaussian.lean`, Section 2):
   Using the canonical `TauCeti.Probability.inverseGaussianMeasure` family with mean $\mu > 0$ and shape $\lambda > 0$, $\mathbb{P}(X_{\mu,\lambda} \le \kappa \mathbb{E}[X_{\mu,\lambda}])$ reduces to $g_\kappa(x)$ at $x = \sqrt{\lambda/\mu} > 0$, where
   $$g_\kappa(x) = \Phi\!\left(\sqrt{\frac{1}{\kappa}}(\kappa - 1)x\right) + e^{2x^2}\Phi\!\left(-\sqrt{\frac{1}{\kappa}}(\kappa + 1)x\right).$$
   - For $0 < \kappa \le 1$, $g_\kappa$ is strictly decreasing on $(0, \infty)$, so $\inf_{x > 0} g_\kappa(x) = \lim_{x \to \infty} g_\kappa(x)$, which equals $0$ when $\kappa < 1$ and $1/2$ when $\kappa = 1$.
   - For $\kappa > 1$, the derivative factor $h_\kappa$ increases strictly on $(0, \sqrt{\kappa/(\kappa^2-1)}]$ and decreases strictly on $[\sqrt{\kappa/(\kappa^2-1)}, \infty)$ to $0$, admitting a unique root $x_0(\kappa) \in (0, \sqrt{\kappa/(\kappa^2-1)})$. Consequently $g_\kappa$ attains a unique global minimum $g_\kappa(x_0(\kappa)) > 1/2$ on $(0, \infty)$, exhibiting a phase transition at $\kappa = 1$.

2. **Log-normal distribution** (`LogNormal.lean`, Section 3.1):
   Using `TauCeti.Probability.logNormalMeasure` with parameters $\mu \in \mathbb{R}$ and $\sigma^2$ ($\sigma > 0$), $\mathbb{P}(X_{\mu,\sigma} \le \kappa \mathbb{E}[X_{\mu,\sigma}])$ reduces independently of $\mu$ to $\Phi((\ln \kappa)/\sigma + \sigma/2)$.
   - For $0 < \kappa \le 1$, this function is strictly increasing on $(0, \infty)$ with right-hand limit $0$ (if $\kappa < 1$) or $1/2$ (if $\kappa = 1$) as $\sigma \to 0^+$.
   - For $\kappa > 1$, it attains its unique global minimum $\Phi(\sqrt{2\ln \kappa}) > 1/2$ at $\sigma = \sqrt{2\ln \kappa}$.

3. **Gumbel distribution** (`GumbelLogistic.lean`, Section 3.2):
   Using `TauCeti.Probability.gumbelMeasure` with location $\mu \in \mathbb{R}$ and scale $\beta > 0$, $\mathbb{P}(X_{\mu,\beta} \le \kappa \mathbb{E}[X_{\mu,\beta}])$ reduces to $\exp(-\exp(-[(\kappa - 1)x + \kappa \gamma]))$ at $x = \mu/\beta$, where $\gamma$ is the Euler–Mascheroni constant (`Real.eulerMascheroniConstant`).
   - The infimum over $\mathbb{R}$ is $0$ for $\kappa < 1$ (attained as $x \to +\infty$) and for $\kappa > 1$ (attained as $x \to -\infty$), while at $\kappa = 1$ the function is constant and equal to $\exp(-\exp(-\gamma)) > 1/2$.
   - Includes a formal counterexample (`gumbelProbFn_half_not_tendsto_atBot_zero`) for the $\kappa < 1$ left-tail limit typo in the proof text of Proposition 3.2(i); see `## Formalization Notes`.

4. **Logistic distribution** (`GumbelLogistic.lean`, Section 3.3):
   Using `TauCeti.Probability.logisticMeasure` with location $\mu \in \mathbb{R}$ and scale $\beta > 0$, $\mathbb{P}(X_{\mu,\beta} \le \kappa \mathbb{E}[X_{\mu,\beta}])$ reduces to $(1 + \exp(-(\kappa - 1)y))^{-1}$ at $y = \mu/\beta$.
   - The infimum over $\mathbb{R}$ is $0$ for $\kappa < 1$ (as $y \to +\infty$) and for $\kappa > 1$ (as $y \to -\infty$), and constant $1/2$ at $\kappa = 1$.

Section 1 of the paper provides historical background on Chvátal's binomial conjecture and general motivational remarks (Remark 1.1), while all mathematical propositions, theorems, and quantitative remarks in Sections 2 and 3 are formalized unconditionally under standard Lean axioms.

## Module Structure

| Source Section | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Umbrella export | `Papers/arxiv_2308_07678/` | Exports all submodules under `Papers.arxiv_2308_07678` |
| Section 2 (Theorem 2.1, Remark 2.2(i)) | `Papers/arxiv_2308_07678/InverseGaussian.lean` | `invGaussProbFn`, `invGaussAuxFn`, `invGaussDerivFactor`, `inverseGaussian_prob_le_mul_expectation`, `hasLaw_inverseGaussian_prob_le_mul_expectation`, `hasDerivAt_invGaussProbFn`, `hasDerivAt_invGaussAuxFn`, `sInf_inverseGaussian_prob_of_le_one`, `invGaussMinPoint`, `sInf_inverseGaussian_prob_of_gt_one`, `invGaussProbFn_min_gt_half` |
| Section 3.1 (Proposition 3.1) | `Papers/arxiv_2308_07678/LogNormal.lean` | `logNormalAuxFn`, `logNormalProbFn`, `logNormal_prob_le_mul_expectation`, `hasLaw_logNormal_prob_le_mul_expectation`, `sInf_logNormal_prob_of_le_one`, `isMinOn_logNormalProbFn`, `logNormalProbFn_min_gt_half`, `sInf_logNormal_prob_of_gt_one` |
| Sections 3.2–3.3 (Propositions 3.2–3.3) | `Papers/arxiv_2308_07678/GumbelLogistic.lean` | `gumbelProbFn`, `gumbel_prob_le_mul_expectation`, `hasLaw_gumbel_prob_le_mul_expectation`, `sInf_gumbel_prob_of_lt_one`, `sInf_gumbel_prob_of_gt_one`, `sInf_gumbel_prob_one`, `gumbelProbFn_one_gt_half`, `gumbelProbFn_half_not_tendsto_atBot_zero`, `logisticProbFn`, `logistic_prob_le_mul_expectation`, `hasLaw_logistic_prob_le_mul_expectation`, `sInf_logistic_prob_of_lt_one`, `sInf_logistic_prob_of_gt_one`, `sInf_logistic_prob_one` |
