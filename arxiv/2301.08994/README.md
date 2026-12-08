# How to Measure Statistical Evidence and Its Strength: Bayes Factors or Relative Belief Ratios?

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Luai Al-Labadi, Ayman Alzaatreh, and Michael Evans, *How to Measure Statistical Evidence and Its Strength: Bayes Factors or Relative Belief Ratios?* (`arXiv:2301.08994v2`, version `arXiv:2301.08994v2`).

All declarations are housed inside `namespace Papers.arxiv_2301_08994` and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

During formalization of Luai Al-Labadi, Ayman Alzaatreh, and Michael Evans, *How to Measure Statistical Evidence and Its Strength: Bayes Factors or Relative Belief Ratios?* (`arXiv:2301.08994v2`, `main.tex`), four localized algebraic or inequality discrepancies were identified in intermediate or secondary displayed formulas. Each discrepancy has a verified Lean 4 counterexample satisfying all standing hypotheses of the paper together with a sharp amended theorem, while all qualitative conclusions of the paper remain intact.

### 1. Linear Contamination Bayes Factor Expectation (`Corollary 1`, lines 729–743)

- **Source location**: Section 2.5.1, `Corollary 1` (`main.tex`, lines 729–743).
- **Note**: In the equal-prior-odds case $\pi(\theta_0) = q_*(\theta_0) = 1/2$, the displayed formula states
  $$E_{m_T}\!\left(\left.\frac{\partial \log BF_\epsilon(\theta_0 \mid T(x))}{\partial \epsilon}\right\vert_{\epsilon = 0}\right) = c_q \left(E_{m_T^{(q_*)}}\!\left(RB(\theta_0 \mid t)\right) - 1\right).$$
  In the proof (lines 736–742), the substitution $m_T(t)\,BF(\theta_0 \mid t) = f_{\theta_0,T}(t)$ applies to $RB(\theta_0 \mid t) = f_{\theta_0,T}(t)/m_T(t)$ rather than $BF(\theta_0 \mid t) = f_{\theta_0,T}(t)/(2m_T(t) - f_{\theta_0,T}(t))$, and the subtraction sign is reversed between lines 739 and 731.
- **Counterexample and repair (`Papers/arxiv_2301_08994/Robustness.lean`)**:
  - `linContamBF_expectation_erratum_counterexample` exhibits a probability model on $\Theta = \mathrm{Fin}\,3$ and $\mathcal{T} = \mathrm{Bool}$ satisfying all hypotheses where the left-hand side evaluates to $-1/16$, whereas $c_q(E_{m_T^{(q_*)}}[RB(0 \mid t)] - 1) = 1/30$ (and its negation is $-1/30$).
  - `integral_predictive_mul_deriv_log_linContamBF_zero_of_half` and `integral_predictive_mul_deriv_log_linContamBF_zero_alt_of_half` prove the exact amended identities:
    $$E_{m_T}\!\left(\left.\frac{\partial \log BF_\epsilon(\theta_0 \mid T(x))}{\partial \epsilon}\right\vert_{\epsilon = 0}\right) = c_q\left(E_{m_T}[BF(\theta_0 \mid t)] - E_{m_T^{(q_*)}}[BF(\theta_0 \mid t)]\right) = \frac{c_q}{2}\left(1 - E_{m_{T,c}^{(q_*)}}[BF(\theta_0 \mid t)]\right),$$
    which still vanishes when $q_* = \pi$ (`integral_predictive_mul_deriv_log_linContamBF_zero_eq_zero_of_eq`) and is nonzero in general.

### 2. Geometric Contamination Bayes Factor Derivative Sign (`Proposition 9`, `Corollary 2`, and Appendix, lines 800–822, 1292–1309)

- **Source location**: Section 2.5.2, `Proposition 9` (`main.tex`, lines 800–808), `Corollary 2` (`main.tex`, lines 815–822), and the Appendix proof of `Proposition 9` (`main.tex`, lines 1292–1309).
- **Note**: In the Appendix derivation (line 1296), the logarithmic derivative
  $$\left.\frac{\partial \log RB_\epsilon(\theta \mid x)}{\partial \epsilon}\right\vert_{\epsilon = 0} = E_\pi(\log r) - E_{\pi(\cdot \mid x)}(\log r)$$
  is substituted with the reversed difference $E_{\pi(\cdot \mid x)}(\log r) - E_\pi(\log r)$, introducing a minus sign in front of $\left.\partial \log RB_\epsilon(\theta \mid x)/\partial \epsilon\right\vert_{\epsilon = 0}$ in both `Proposition 9` and `Corollary 2`.
- **Counterexample and repair (`Papers/arxiv_2301_08994/GeometricRobustness.lean`)**:
  - `geomContamBF_sign_erratum_counterexample` constructs a probability model on $\Theta = \mathrm{Fin}\,3$ and $\mathcal{T} = \mathrm{Bool}$ with $\pi(0) = q(0) = 1/2$ and $BF(0 \mid \mathrm{true}) = 1$ in which the true logarithmic derivative is $-(\log 3)/4$ while the printed minus-sign formula yields $+(\log 3)/4$.
  - `hasDerivAt_log_geomContamBF_zero`, `deriv_log_geomContamBF_zero`, and `deriv_log_geomContamBF_zero_of_half` prove the sign-corrected identities with a plus sign on the leading $\left.\partial \log RB_\epsilon(\theta \mid x)/\partial \epsilon\right\vert_{\epsilon = 0}$ term, consistent with the general smooth-perturbation formula `hasDerivAt_log_perturbedBF_zero` and `Corollary 1`.

### 3. Normal–Gamma Intermediate Student-$t$ Density Ratio (`Section 2.6`, lines 868–877)

- **Source location**: Section 2.6, intermediate displayed ratio for $RB_\Psi(\mu_0 \mid x)$ (`main.tex`, lines 868–877).
- **Note**: Under the conjugate prior $\mu \mid \sigma^2 \sim N(\mu_0, \tau_0^2 \sigma^2)$ and $1/\sigma^2 \sim \mathrm{gamma}_{\mathrm{rate}}(\alpha_0, \beta_0)$, the marginal prior and posterior densities of $\mu$ are Student-$t$ distributions with degrees of freedom $\nu_0 = 2\alpha_0$, $\nu_{\mathrm{post}} = n + 2\alpha_0$ and scale parameters $s_0 = \sqrt{\tau_0^2 \beta_0 / \alpha_0}$, $s_{\mathrm{post}} = \sqrt{(n + 1/\tau_0^2)^{-1}\beta(x)/(n + 2\alpha_0)}$. Relative to the exact Student-$t$ ratio $\pi_\mu(\mu_0 \mid x)/\pi_\mu(\mu_0)$, the intermediate displayed formula in lines 868–877 has three typographical discrepancies:
  1. The numerator Gamma ratio is printed with $(n - 1 + 2\alpha_0)/2$ and $(n + 2\alpha_0)/2$ in place of $(n + 2\alpha_0)/2$ and $(n + 1 + 2\alpha_0)/2$.
  2. Both Student-$t$ normalizing constants omit the $1/\sqrt{\nu}$ factor accompanying $1/s$, so $s_0 / s_{\mathrm{post}}$ lacks $\sqrt{2\alpha_0 / (n + 2\alpha_0)}$.
  3. Inside the posterior quadratic factor, an extra factor $(n + 2\alpha_0)$ multiplies $(\mu_0 - \mu(x))^2 / ((n + 1/\tau_0^2)^{-1}\beta(x))$.
- **Counterexample and repair (`Papers/arxiv_2301_08994/InformationInconsistency.lean`)**:
  - `normalGammaRelativeBelief_ne_displayedFormula_zero_sample` and `normalGammaRelativeBelief_ne_displayedFormula_nonconstant_sample` verify that the genuine relative belief ratio differs from the printed expression at $n = 2, \mu_0 = 0, \tau_0^2 = 1, \alpha_0 = 1, \beta_0 = 1$ (for both $x = (0, 0)$ and the non-constant sample $x = (-1, 1)$ with $s^2 = 2 > 0$).
  - `normalGammaRelativeBelief_eq_studentTRatio` proves the exact closed-form Student-$t$ ratio, and `tendsto_normalGammaRelativeBelief_zero_of_tendsto_abs_sampleMean` and `tendsto_normalGammaRelativeBelief_atTop_of_tauSq` confirm both asymptotic limits stated in Sections 2.6 and 3.2.

### 4. Kullback–Leibler Lower Bound for Evidence Strength (`Proposition 12`, lines 1170–1172 and 1191–1194)

- **Source location**: Section 3.2, `Proposition 12` (`main.tex`, lines 1170–1172 and 1191–1194, ).
- **Note**: The second lower bound states
  $$1 - \frac{KL(\Pi_\Psi(\cdot \mid x), \Pi_\Psi)}{\log RB_\Psi(\psi_0 \mid x)} \leq Str_{\Psi,\psi_0}(x)$$
  when $RB_\Psi(\psi_0 \mid x) > 1$. The proof applies Markov's inequality to $\log RB_\Psi(\psi \mid x)$, which is not nonnegative on the region where $RB_\Psi(\psi \mid x) < 1$.
- **Counterexample and repair (`Papers/arxiv_2301_08994/Inferences.lean`)**:
  - `evidenceStrength_kl_erratum_counterexample` constructs a three-point space $\Psi = \mathrm{Fin}\,3$ with prior $(1/2, 1/4, 1/4)$ and relative belief values $(17/20, 11/10, 12/10)$ at $\psi_0 = 1$, where $RB(\psi_0 \mid x) = 11/10 > 1$ and $Str_{\Psi,\psi_0}(x) = 7/10 < 1 - KL(\Pi_\Psi(\cdot \mid x), \Pi_\Psi) / \log(11/10)$.
  - `one_sub_integral_posPart_log_rb_div_le_evidenceStrength` and `one_sub_klDiv_sub_log_div_le_evidenceStrength` establish sharp repaired lower bounds by replacing $\log RB_\Psi$ with $\max(\log RB_\Psi, 0)$ or assuming a positive lower bound $RB_\Psi(\psi \mid x) \ge c$ with $0 < c \le 1$ (giving $1 - (KL(\Pi_\Psi(\cdot \mid x), \Pi_\Psi) - \log c)/\log RB_\Psi(\psi_0 \mid x) \le Str_{\Psi,\psi_0}(x)$).

## Source & Attribution

- **Title**: *How to Measure Statistical Evidence and Its Strength: Bayes Factors or Relative Belief Ratios?*
- **Author(s)**: Luai Al-Labadi, Ayman Alzaatreh, Michael Evans
- **Copyright**: Copyright © 2023 Luai Al-Labadi, Ayman Alzaatreh, Michael Evans (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.08994 (`arXiv:2301.08994v2`); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

| Module | Paper Coverage | Key Formalized Results |
|:--- |:--- |:--- |
| `Papers/arxiv_2301_08994/` | Umbrella export | Publicly imports all seven formalization modules in `Papers.arxiv_2301_08994`. |
| `Papers/arxiv_2301_08994/Basic.lean` | Sections 1, 2.1, 3.1, 3.2 | Principle of evidence (`Proposition 1`), valid evidence measures, discrete predictive ratios, Bayes factor vs. relative belief factorization (`Proposition 2`), non-monotonicity (`Proposition 10`, `Example 3.1.1`, `Proposition 11`), and the Prosecutor's Fallacy (`Example 3.2.1`, Jeffreys' scale). |
| `Papers/arxiv_2301_08994/Continuous.lean` | Section 2.2 (first half) | Vitali/Besicovitch shrinking-ball limits, Radon–Nikodym and density relative belief ratios, atomic agreement, standard Borel conditional prior disintegration (`Proposition 3`), Savage–Dickey predictive ratios, and the coarea conditional prior density formula. |
| `Papers/arxiv_2301_08994/MixturePriors.lean` | Section 2.2 (second half) | Shrinking-neighborhood limiting Bayes factors (`Proposition 4`) and point-null mixture priors (`Proposition 5`): $p$-invariance of $BF_{\psi_0,\Psi}$, strict $p$-dependence of $RB_{\psi_0,\Psi}$, and agreement with the uncontaminated Savage–Dickey relative belief ratio. |
| `Papers/arxiv_2301_08994/Inferences.lean` | Sections 2.3, 2.4, 3.2 | Relative belief estimation, plausible regions, evidence strength, reparameterization invariance, likelihood equivalence, $\gamma$-credible regions, score and Fisher information identities, discrete Bayes factor non-proportionality, KL divergence / mutual information identities, and strength bounds (`Proposition 12`, including counterexample and sharp lower-bound repairs). |
| `Papers/arxiv_2301_08994/Robustness.lean` | Section 2.5, 2.5.1, Appendix | Fisher–Neyman sufficient-statistic invariance, linear prior contamination logarithmic derivatives (`Proposition 6`, `Proposition 7`, Appendix derivative formula), and equal-prior-odds sensitivity comparisons (`Corollary 1`, including counterexample and sharp repaired expectation identities). |
| `Papers/arxiv_2301_08994/GeometricRobustness.lean` | Section 2.5.2, Appendix | Geometric prior contamination, parametric differentiation at $\varepsilon = 0$, logarithmic derivatives of the relative belief ratio (`Proposition 8`) and discrete Bayes factor (`Proposition 9`, `Corollary 2`, including counterexample and sharp sign-corrected identities). |
| `Papers/arxiv_2301_08994/InformationInconsistency.lean` | Sections 2.6, 3.2 | Univariate Normal–Gamma location-scale model, Cochran sufficient-statistic factorization, spike-and-slab Bayes factor information inconsistency limit, conjugate Student-$t$ relative belief ratio consistency (with counterexamples and repaired closed-form density ratio), and the Jeffreys–Lindley divergence limit as $\tau_0^2 \to \infty$. |

## Mathematical Scope & Verification Notes

- Every mathematical proposition, corollary, example, and structural identity in `main.tex` (`arXiv:2301.08994v2`) is formalized on Mathlib, TauCeti, and PaperLib measure-theoretic, probability-kernel, differential, and statistical carriers under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- Four localized algebraic or inequality discrepancies in the compiled source text (`Corollary 1`, `Proposition 9` / `Corollary 2`, the intermediate Student-$t$ ratio in `Section 2.6`, and the second lower bound in `Proposition 12`) are accompanied by explicit counterexample theorems on finite or Euclidean models and sharp amended theorems; see `## Formalization Notes` for full details.
