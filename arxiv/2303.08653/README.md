# On the Robustness of Posterior Means (`arXiv:2303.08653v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jiafeng Chen, *"On the robustness of posterior means"* (`arXiv:2303.08653v2`, 2023), proven under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

- **Degenerate noise $\sigma = 0$**: The location kernel `normalLocationKernel σ` uses variance `(σ ^ 2).toNNReal`, which equals `0` when `σ = 0` (`Dirac θ`). Both `posteriorMeanSecondMoment_le_six_mul_add_four_mul_sq` and `posteriorMeanSecondMoment_le_robustPosteriorMeanBound` hold for all `σ : ℝ` (including `σ = 0` and `σ < 0`).
- **Unconditional posterior second-moment integrability**: Theorem 1 in `paper.tex` states the hypothesis that $\mathbb{E}_{G_1}[\theta^2 \mid X]$ exists almost surely. In Lean, `integrable_sq_normalPosteriorKernel` proves that $\theta \mapsto \theta^2$ is integrable under `normalPosteriorKernel G₁ σ x` for every finite measure $G_1$ and every $\sigma, x \in \mathbb{R}$, so `exists_uniform_bound_posteriorMeanSecondMoment` holds without needing an extra almost-sure integrability assumption.
- **Concrete scale-free constant**: In the proof of Theorem 1, `RobustnessBound.lean` chooses the truncation radius $u = 5 \sigma \sqrt{\log s}$ and threshold $K(k) = \exp(\max(1, 100 / (k - 2)^2))$ (`tailCutoff k`), giving the closed-form constant `robustPosteriorMeanBound C_G₁ k V` for every $k > 2$. This choice ensures the Gaussian tail exponent $-(5/2)^2/2 + 1 = -17/8 < -1$ converges for all $k > 2$ (whereas the intermediate display in `paper.tex` lines 263–268 omits the factor of $1/2$ in $\bar\Phi(u / (2\sigma))$ when setting $C = k$, which would otherwise require $C > 4$ when $2 < k \le 4$); the formalization likewise handles the boundary $|\mu| = \sigma$ (where `paper.tex` line 174 writes $|\mu| < \sigma$) and the symmetric lower tail $\theta < -s$ (where `paper.tex` line 144 writes $-\theta > -s$).

## Source & Attribution

- **Title**: *On the robustness of posterior means*
- **Author(s)**: Jiafeng Chen
- **Copyright**: Copyright © 2023 Jiafeng Chen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.08653 (`arXiv:2303.08653v2`); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview & Scope

Consider the scalar normal location model $X \mid \theta \sim \mathcal{N}(\theta, \sigma^2)$ where $\theta$ is drawn from a true prior $G_0$ on $\mathbb{R}$, while an analyst computes the squared-error Bayes decision rule $\mathbb{E}_{G_1}[\theta \mid X]$ under a possibly misspecified working prior $G_1$ on $\mathbb{R}$. Both priors are assumed to have mean zero and variance bounded by $V$ (`IsCenteredVarLe G V`).

This formalization covers all mathematical definitions, intermediate estimates, lemmas, and theorems in `arXiv:2303.08653v2` (`paper.tex`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Bayes risk under prior disagreement & second-moment reduction**: Defines the Bayes risk $R(G_1, \sigma; G_0) = \mathbb{E}_{(\theta, X) \sim G_0 \otimes \mathcal{N}(\theta, \sigma^2)}[(\mathbb{E}_{G_1}[\theta \mid X] - \theta)^2]$ (`disagreementBayesRisk`), proves Bayes optimality at $G_1 = G_0$ (`disagreementBayesRisk_self_le`), and establishes the reduction $R(G_1, \sigma; G_0) \le 2 V + 2\,\mathbb{E}_{G_0}[\mathbb{E}_{G_1}[\theta \mid X]^2]$ (`disagreementBayesRisk_le_two_mul_var_add`).
2. **Small-noise bound (Lemma 1)**: Using Jensen's lower bound on the Gaussian-smoothed marginal density $f_{G_1, \sigma}(x)$ (Lemma 2), Tweedie's formula, and Jiang's score-negentropy inequality, proves $\mathbb{E}_{G_0}[\mathbb{E}_{G_1}[\theta \mid X]^2] \le 6 V + 4 \sigma^2$ uniformly over all centered bounded-variance priors $(G_0, G_1)$ and all $\sigma \in \mathbb{R}$ (`posteriorMeanSecondMoment_le_six_mul_add_four_mul_sq`, `posteriorMeanSecondMoment_condDistrib_le_six_mul_add_four_mul_sq`).
3. **Scale-free uniform robustness bound (Theorem 1)**: Assuming in addition that $G_1$ satisfies the two-sided polynomial tail condition $\max(1 - G_1(s), G_1(-s)) \le C_{G_1} s^{-k}$ for all $s > 0$ (`HasTwoSidedPowerTail G₁ C_G₁ k`) with $k > 2$, constructs an explicit noise-independent constant `robustPosteriorMeanBound C_G₁ k V` such that
   $$\mathbb{E}_{G_0}[\mathbb{E}_{G_1}[\theta \mid X]^2] \le \mathrm{robustPosteriorMeanBound}\;C_{G_1}\;k\;V$$
   and
   $$R(G_1, \sigma; G_0) \le 2 V + 2\,\mathrm{robustPosteriorMeanBound}\;C_{G_1}\;k\;V$$
   uniformly over all $(G_0, G_1)$ and all $\sigma \in \mathbb{R}$ (`posteriorMeanSecondMoment_le_robustPosteriorMeanBound`, `exists_uniform_bound_posteriorMeanSecondMoment`, `exists_uniform_bound_posteriorMeanSecondMoment_condDistrib`, `exists_uniform_bound_disagreementBayesRisk`, `exists_uniform_bound_disagreementBayesRisk_condDistrib`), together with the moment-based specialization from $\int |\theta|^k\,\mathrm{d}G_1(\theta) < m$ (`exists_uniform_bound_posteriorMeanSecondMoment_of_moment`).
4. **Heavy-tailed benchmark instantiation**: Instantiates the main theorem on the heavy-tailed Student-$t$ prior $G_1 = t_4$ (`TauCeti.Probability.studentTMeasure 4`, $\nu = 4$, $k = 4$, $C_{G_1} = 3$, $V = 2$) against the distinct prior $G_0 = \mathcal{N}(0, 1)$ (`exists_disagreeing_priors_satisfying_hypotheses`, `exists_disagreeing_priors_satisfying_moment_hypotheses`, `posteriorMeanSecondMoment_studentTMeasure_four_le`, `disagreementBayesRisk_studentTMeasure_four_le`), demonstrating that the joint hypotheses hold non-vacuously on genuinely disagreeing priors with divergent fourth and exponential moments.

## Source-to-Formalization Mapping

All declarations live inside `namespace Papers.arxiv_2303_08653` under `Papers/arxiv_2303_08653/`.

| Source Item (`arXiv:2303.08653v2`, `paper.tex`) | Lean Module | Key Declarations |
| --- | --- | --- |
| Standing model: $X \mid \theta \sim \mathcal{N}(\theta, \sigma^2)$, centered priors with $\operatorname{Var}(G_i) \le V$ | `Model.lean` | `IsCenteredVarLe`, `normalLocationKernel`, `normalMarginalLaw`, `normalPosteriorKernel`, `normalPosteriorMean`, `condDistrib_normalLocation`, `normalPosteriorMean_ae_eq_condExp` |
| Bayes risk $R(G_1, \sigma; G_0)$ & inline reduction ($R \le 2V + 2\,\mathbb{E}_{G_0}[\mathbb{E}_{G_1}[\theta \mid X]^2]$) | `Model.lean` | `disagreementBayesRisk`, `posteriorMeanSecondMoment`, `disagreementBayesRisk_self_le`, `disagreementBayesRisk_le_two_mul_add`, `disagreementBayesRisk_le_two_mul_var_add` |
| **Lemma 1**: $\mathbb{E}_{G_0}[\mathbb{E}_{G_1}[\theta \mid X]^2] \le 6V + 4\sigma^2$ | `Model.lean` | `sq_deriv_div_gaussianSmoothedPDF_le`, `sq_normalPosteriorMean_sub_le`, `posteriorMeanSecondMoment_le_six_mul_add_four_mul_sq`, `posteriorMeanSecondMoment_condDistrib_le_six_mul_add_four_mul_sq`, `disagreementBayesRisk_le_fourteen_mul_add_eight_mul_sq` |
| Two-sided polynomial tail condition & Markov moment implication | `TailHelpers.lean` | `HasTwoSidedPowerTail`, `HasTwoSidedPowerTail.map_neg`, `hasTwoSidedPowerTail_of_integral_abs_rpow_le`, `hasTwoSidedPowerTail_of_integral_abs_rpow_lt` |
| **Theorem 1**: scale-free uniform bound on $\mathbb{E}_{G_0}[\mathbb{E}_{G_1}[\theta \mid X]^2]$ and $R(G_1, \sigma; G_0)$ | `RobustnessBound.lean` | `normalPosteriorKernel_real_Ioi_eq`, `normalPosteriorKernel_real_Ioi_le_exp_mul`, `normalPosteriorKernel_real_Ioi_le_exp_mul_sub_sq`, `upperTailSecondMomentTerm_le`, `robustPosteriorMeanBound`, `posteriorMeanSecondMoment_le_robustPosteriorMeanBound`, `exists_uniform_bound_posteriorMeanSecondMoment`, `exists_uniform_bound_posteriorMeanSecondMoment_condDistrib`, `exists_uniform_bound_posteriorMeanSecondMoment_of_moment`, `disagreementBayesRisk_le_two_mul_var_add_robustPosteriorMeanBound`, `exists_uniform_bound_disagreementBayesRisk`, `exists_uniform_bound_disagreementBayesRisk_condDistrib` |
| **Lemma 2**: Jensen lower bound on $f_{G_1, \sigma}(x)$ | `Model.lean` | `gaussianSmoothedPDF_ge_of_isCenteredVarLe`, `inv_gaussianSmoothedPDF_le_of_isCenteredVarLe` |
| **Lemma 3**: $\bar{\Phi}(x) \le \frac{1}{2} e^{-x^2/2}$ for $x \ge 0$ | `TailHelpers.lean` | `one_sub_cdf_gaussianReal_zero_one_le_half_exp`, `measureReal_Ioi_gaussianReal_sq_eq_gaussianQ`, `measureReal_abs_gt_gaussianReal_le_exp` |
