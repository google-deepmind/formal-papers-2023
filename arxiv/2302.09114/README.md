# Smoothly Giving up: Robustness for Simple Models (`arXiv:2302.09114v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

This document records mathematical statement discrepancies identified while formalizing the compiled source `main.tex` of Tyler Sypherd, Nathan Stromberg, Richard Nock, Visar Berisha, and Lalitha Sankar, *Smoothly Giving up: Robustness for Simple Models* (`arXiv:2302.09114v1`). Each item below is accompanied by a compiling Lean 4 counterexample on genuine domain carriers together with a amended theorem proved under standard Lean axioms.

---

### 1. Theorem 1 and Appendix A.1

**Source location**: Section 3.2, Theorem 1 (`main.tex`, lines 566–570) and Appendix A.1 (`main.tex`, lines 1276–1302).

1. **Non-stationarity on the slice $\theta_2 = 0$**:
   - *Statement in source*: Theorem 1 states that for $\alpha \in (1, \infty)$, $\tilde{l}^\alpha$ has an optimum $H_{\alpha, \gamma_{\hat{\alpha}}} = (\theta_1^\alpha, \theta_2^\alpha)$ with $\theta_2^\alpha = 0$ (obtained in Appendix A.1, `\eqref{eq:LSapproximatedsolution}`, by substituting $\theta_2 = 0$ into the reduced equation $B_N^\alpha(\theta_1) = -6\gamma B_N^\alpha(\gamma(\theta_1 + 5\theta_2))$).
   - *Discrepancy*: Eliminating between $P_1^\alpha(\theta_1, \theta_2) = 0$ and $P_2^\alpha(\theta_1, \theta_2) = 0$ yields a necessary consequence, not a sufficient one, when $\theta_2$ is fixed to $0$. At $\theta_2 = 0$, the second partial derivative equals $P_2^\alpha(\theta_1, 0) = 3\gamma B_N^\alpha(\gamma \theta_1)$, which is strictly negative at every solution $\theta_1$ of $B_N^\alpha(\theta_1) = -6\gamma B_N^\alpha(\gamma \theta_1)$ (and vanishes only at $\theta_1 = \alpha \gamma^{-1} \log N$, where $P_1^\alpha(\theta_1, 0) = B_N^\alpha(\theta_1) > 0$). Consequently, $(\theta_1, 0)$ is never a stationary point of $R_\alpha^p$ for $1 < \alpha < \infty$, $N > 1$, and $0 < \gamma < 1$.
   - *Lean counterexamples*: `Papers.arxiv_2302_09114.theorem_1_erratum_theta2_zero_not_stationary` and `Papers.arxiv_2302_09114.theorem_1_erratum_partial2_neg_at_reduced_sol` (`Papers/arxiv_2302_09114/LongServedioFailure.lean`).

2. **Direction of the crossover inequality for $\tilde{\theta}_1$**:
   - *Statement in source*: Appendix A.1 (`main.tex`, lines 1281, 1298, 1310) states that a solution $\tilde{\theta}_1$ of $B_N^\alpha(\tilde{\theta}_1) = -6\gamma B_N^\alpha(\gamma \tilde{\theta}_1)$ satisfies $\tilde{\theta}_1 > \alpha \gamma^{-1} \log N$.
   - *Discrepancy*: By Lemma 2, $B_N^\alpha(x) > 0 \iff x > \alpha \log N$. Since $-6\gamma < 0$, equality in $B_N^\alpha(\tilde{\theta}_1) = -6\gamma B_N^\alpha(\gamma \tilde{\theta}_1)$ requires $B_N^\alpha(\tilde{\theta}_1)$ and $B_N^\alpha(\gamma \tilde{\theta}_1)$ to have opposite signs, forcing $\alpha \log N < \tilde{\theta}_1 < \alpha \gamma^{-1} \log N$ (which still satisfies the stated upper-bound rate $\tilde{\theta}_1 = \mathcal{O}(\alpha \gamma^{-1} \log(p^{-1} - 1))$).
   - *Lean counterexample & repair*: `Papers.arxiv_2302_09114.theorem_1_erratum_crossover_upper_bound` and `Papers.arxiv_2302_09114.theorem_1_repaired_reduced_eq` (`Papers/arxiv_2302_09114/LongServedioFailure.lean`).

3. **Lower threshold on $\alpha > 1$ for genuine critical points in the clean-accuracy cone**:
   - *Statement in source*: Theorem 1 asserts existence of a clean-accurate optimum for every $\alpha \in (1, \infty)$.
   - *Discrepancy*: By continuity from the convex regime $\alpha = 1$, when $\alpha > 1$ is sufficiently close to $1$ (concretely at $N = 101/100$, i.e., $p = 100/201 \in (0, 1/2)$, $\gamma = 1/20 \in (0, 1/6)$, and $\alpha = 11/10$), the noisy risk $R_\alpha^p$ has no critical point anywhere in the perfect-classification cone $\theta_1 > 0$, $\theta_1 > \theta_2$, $\theta_1 > -5\theta_2$. For all sufficiently large $\alpha > a_0(p, \gamma) > 1$, a genuine critical point and strict local minimizer $\theta = (\theta_1, \theta_2)$ with $0 < \theta_2 < \theta_1 / 5$, $\theta_1 < \alpha \gamma^{-1} \log((1 - p)/p)$, and $100\%$ clean accuracy exists, matching the small-$\theta_2$ perturbation remark in Appendix A.1 (`main.tex`, lines 1308–1320).
   - *Lean counterexample & repair*: `Papers.arxiv_2302_09114.theorem_1_erratum_no_good_stationary_small_alpha` (`Papers/arxiv_2302_09114/LongServedioFailure.lean`) and `Papers.arxiv_2302_09114.theorem_1_repaired_local_min` (`Papers/arxiv_2302_09114/LongServedioRobustness.lean`).

---

### 2. Theorem 2 and Appendix A.2

**Source location**: Section 4, Theorem 2 (`main.tex`, lines 657–678) and Appendix A.2 (`main.tex`, lines 1846–1853).

1. **Incompatibility of $\nabla_\theta R_\alpha^p(\hat{\theta}^\alpha) = \mathbf{0}$ with uniform positive margins**:
   - *Statement in source*: Theorem 2 assumes $0 < p < 1/2$, $\nabla_\theta R_1^p(\hat{\theta}^1) = \mathbf{0} = \nabla_\theta R_\infty^p(\hat{\theta}^\infty)$, and $\langle yx, \hat{\theta}^\infty \rangle \ge \langle yx, \hat{\theta}^1 \rangle > \ln(2 + \sqrt{3})$ across $(x, y) \in \mathcal{X} \times \{-1, +1\}$.
   - *Discrepancy*: For $\alpha = \infty$, `\eqref{eq:noisyfirstorderequationforinfinity}` gives $\nabla_\theta R_\infty^p(\theta) = (1 - 2p)\,\mathbb{E}[\tilde{l}^{\infty'}(\langle YX, \theta \rangle) YX]$ with $\tilde{l}^{\infty'}(z) = -\sigma(z)\sigma(-z) < 0$. Whenever $\langle YX, \hat{\theta}^\infty \rangle > \ln(2 + \sqrt{3}) > 0$ almost surely on a probability space and $p < 1/2$, taking the inner product with $\hat{\theta}^\infty$ gives $\langle \nabla_\theta R_\infty^p(\hat{\theta}^\infty), \hat{\theta}^\infty \rangle < 0$, so $\nabla_\theta R_\infty^p(\hat{\theta}^\infty) \neq \mathbf{0}$. Similarly, for $\alpha = 1$, $\tilde{l}^{1'}(z) + p = p - \sigma(-z) > 0$ on $(\ln(2 + \sqrt{3}), \infty)$ whenever $p \ge (3 - \sqrt{3})/6$, precluding $\nabla_\theta R_1^p(\hat{\theta}^1) = \mathbf{0}$ in that noise range. Stating `\eqref{eq:taylorlagrangeinfinitynormalpha}` for the gradient difference $\|\nabla_\theta R_\alpha^p(\theta^*) - \nabla_\theta R_\alpha^p(\hat{\theta}^\alpha)\|_\infty / C_\alpha$ makes the theorem non-vacuous across all $p < 1/2$ and reduces to $\|\nabla_\theta R_\alpha^p(\theta^*)\|_\infty / C_\alpha$ whenever stationarity holds (such as $\alpha = 1$ with $p < (3 - \sqrt{3})/6$).
   - *Lean counterexamples & repairs*: `Papers.arxiv_2302_09114.theorem_2_erratum_stationarity_top_unsatisfiable`, `Papers.arxiv_2302_09114.theorem_2_erratum_stationarity_one_unsatisfiable`, `Papers.arxiv_2302_09114.theorem_2_erratum_stationarity_unsatisfiable`, `Papers.arxiv_2302_09114.theorem_2_repaired_grad_diff_bound`, `Papers.arxiv_2302_09114.theorem_2_repaired_grad_bound_one_of_eq_zero`, `Papers.arxiv_2302_09114.theorem_2_nonvacuity_witness`, and `Papers.arxiv_2302_09114.theorem_2_nonvacuity_witness_two_dim` (`Papers/arxiv_2302_09114/LinearModelUpper.lean`).

2. **Non-monotonicity of $|\tilde{l}^{\infty'''}(z)|$ on $(\ln(2 + \sqrt{3}), \infty)$**:
   - *Statement in source*: Appendix A.2 (`main.tex`, line 1846) asserts that $|\tilde{l}^{\infty'''}(z)|$ is monotonically decreasing for $z > \ln(2 + \sqrt{3})$.
   - *Discrepancy*: Setting $u = \sigma(z)\sigma(-z) \in (0, 1/6)$ for $z > \ln(2 + \sqrt{3})$, one has $|\tilde{l}^{\infty'''}(z)| = u(1 - 6u)$, which vanishes at $z = \ln(2 + \sqrt{3})$ ($u = 1/6$) and strictly increases on $(\ln(2 + \sqrt{3}), \ln(5 + 2\sqrt{6}))$ to its local maximum $1/24$ at $u = 1/12$; concretely, $|\tilde{l}^{\infty'''}(\ln 4)| = 4/625 < 5/216 = |\tilde{l}^{\infty'''}(\ln 5)|$. Both the $\alpha = \infty$ gradient-difference bound (proved via the first-order Mean Value Theorem using strict antitonicity of $|\tilde{l}^{\infty''}|$ on $(\ln(2 + \sqrt{3}), \infty)$) and the strict ratio bound `\eqref{eq:taylorlagrangeupperboundsinequality}` (proved via $w(1 - 6w) \le 1/24$) remain valid without changing the RHS formulas.
   - *Lean counterexample & repairs*: `Papers.arxiv_2302_09114.theorem_2_erratum_third_deriv_not_antitone`, `Papers.arxiv_2302_09114.abs_marginAlphaLossDeriv3_top_lt_one_of_le`, and `Papers.arxiv_2302_09114.theorem_2_repaired_ratio_bound` (`Papers/arxiv_2302_09114/LinearModelUpper.lean`).

---

### 3. Theorem 3 and Appendix A.3

**Source location**: Section 4, Theorem 3 (`main.tex`, lines 690–726) and Appendix A.3 (`main.tex`, lines 2029–2105).

1. **Missing $(1 - 2p)$ factor on $\|\mathbb{E}[X^{[1]}]\|_2$ in `\eqref{eq:lowerboundresult}`**:
   - *Statement in source*: Theorem 3 states $\|\nabla_\theta R_\alpha^p(\theta)\|_2 \ge \|\mathbb{E}[X^{[1]}]\|_2 - \chi \mathbb{E}[\|X^{[1]}\|_2] > 0$ under $(1 - 2p)(1 - \sigma'(r\sqrt{d})) < \|\mathbb{E}[X^{[1]}]\|_2 / \mathbb{E}[\|X^{[1]}\|_2]$ (`\eqref{eq:lowerboundassumps0}`).
   - *Discrepancy*: In Appendix A.3 (`main.tex`, lines 2029–2030), subtracting $\mathbb{E}[X^{[1]}]$ rewrites $-1 = -p - (1 - p)$ and factors the second group as $-(1 - p)(g_\theta(X^{[1]})^{1 - 1/\alpha} g_\theta(-X^{[1]}) - 1)$, reversing the sign of $-(1 - p)$ to $+(1 - p)$. Since $p(A - 1) - (1 - p)(B - 1) = pA - (1 - p)B + (1 - 2p)$, the centered identity adds $(1 - 2p)\mathbb{E}[X^{[1]}]$ rather than subtracting $\mathbb{E}[X^{[1]}]$, yielding the lower bound $(1 - 2p)\|\mathbb{E}[X^{[1]}]\|_2 - \chi \mathbb{E}[\|X^{[1]}\|_2]$ under $1 - \sigma'(r\sqrt{d}) < \|\mathbb{E}[X^{[1]}]\|_2 / \mathbb{E}[\|X^{[1]}\|_2]$. Under the unamended hypotheses, the stated inequality fails at a concrete 1D skew-symmetric distribution where $\nabla_\theta R_1^p(\theta) = \mathbf{0}$.
   - *Lean counterexample & repairs*: `Papers.arxiv_2302_09114.theorem_3_erratum_missing_one_sub_two_p`, `Papers.arxiv_2302_09114.theorem_3_repaired_lower_bound`, and `Papers.arxiv_2302_09114.theorem_3_repaired_lower_bound_cond` (`Papers/arxiv_2302_09114/LinearModelLower.lean`).

2. **Sign omission in `\eqref{eq:cerainlowerbound}` for $\alpha \in (1, \infty)$**:
   - *Statement in source*: Equation `\eqref{eq:cerainlowerbound}` (`main.tex`, lines 708–714) defines $\tilde{\chi} := \sigma(r\sqrt{d})^{1 - 1/\alpha}\sigma(-r\sqrt{d}) - 1$ and sets $\chi := p\tilde{\chi} - (1 - p)\tilde{\chi}$ for $\alpha \in (1, \infty)$, asserting that $\chi$ is monotonically increasing in $\alpha \in [1, \infty]$.
   - *Discrepancy*: Compared with Appendix A.3 `\eqref{eq:lowerboundcera}` (`main.tex`, line 2069), which has $p(\sigma(-r\sqrt{d})^{1 - 1/\alpha}\sigma(r\sqrt{d}) - 1) - (1 - p)(\sigma(r\sqrt{d})^{1 - 1/\alpha}\sigma(-r\sqrt{d}) - 1)$, the main-body display omits the sign flip inside the first term. As $\alpha \to 1^+$, `chiTypo` converges to $(1 - 2p)\sigma(r\sqrt{d}) < \sigma(r\sqrt{d}) - p = \chi|_{\alpha=1}$, failing monotonicity for every $p > 0$ and $r\sqrt{d} > 0$, whereas the Appendix A.3 coefficient `chiCoeff` is continuous and strictly increasing on $[1, \infty]$ under `\eqref{eq:lowerboundassumps1}`.
   - *Lean counterexamples & repair*: `Papers.arxiv_2302_09114.theorem_3_erratum_typo_chi_not_monotone`, `Papers.arxiv_2302_09114.theorem_3_erratum_typo_chi_two_lt_one_witness`, `Papers.arxiv_2302_09114.theorem_3_erratum_typo_chi_smallRadius_witness`, and `Papers.arxiv_2302_09114.strictMonoOn_chiCoeff` (`Papers/arxiv_2302_09114/LinearModelLower.lean`).

3. **Feature-norm bound $\|X^{[1]}\|_2 \le \sqrt{d}$ under skew-symmetry**:
   - *Statement in source*: Section 4 (`main.tex`, line 605) assumes $X \in [0, 1]^d$, while Theorem 3 assumes $X^{[1]} \stackrel{\mathrm{d}}{=} -X^{[-1]}$ with $\mathbb{E}[X^{[1]}] \neq \mathbf{0}$ without restating a bounded-norm condition on $X^{[1]}$ (used in Appendix A.3, line 2066, as $|\langle \theta, X^{[1]} \rangle| \le r\sqrt{d}$).
   - *Discrepancy*: Both classes cannot simultaneously lie in $[0, 1]^d$ when $X^{[1]} \stackrel{\mathrm{d}}{=} -X^{[-1]}$ and $\mathbb{E}[X^{[1]}] \neq \mathbf{0}$, and without $\|X^{[1]}\|_2 \le \sqrt{d}$ almost surely, heavy-tailed or large-norm skew-symmetric distributions violate even the repaired lower bound. Explicitly assuming $\|X^{[1]}\|_2 \le \sqrt{d}$ almost surely (e.g., $X \in [-1, 1]^d$) makes the repaired lower bound sound and jointly satisfiable.
   - *Lean counterexamples & repairs*: `Papers.arxiv_2302_09114.not_mem_Icc_of_skewSymmetric_mean_ne_zero`, `Papers.arxiv_2302_09114.theorem_3_erratum_unbounded_support_fails`, `Papers.arxiv_2302_09114.theorem_3_repaired_lower_bound`, `Papers.arxiv_2302_09114.theorem_3_nonvacuity_witness`, and `Papers.arxiv_2302_09114.theorem_3_cond_nonvacuity_witness` (`Papers/arxiv_2302_09114/LinearModelLower.lean`).

## Source & Attribution

- **Title**: *Smoothly Giving up: Robustness for Simple Models*
- **Author(s)**: Tyler Sypherd, Nathan Stromberg, Richard Nock, Visar Berisha, Lalitha Sankar
- **Copyright**: Copyright © 2023 Tyler Sypherd, Nathan Stromberg, Richard Nock, Visar Berisha, Lalitha Sankar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.09114 (`arXiv:2302.09114v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All Lean 4 declarations in `Papers/arxiv_2302_09114/`, `Papers/arxiv_2302_09114/`, and the shared prerequisite module `PaperLib/Statistics/Classification/AlphaLoss.lean` are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems and no unproved conjecture hypotheses.

- **Formalized mathematical content**:
  - **Margin-based $\alpha$-loss & calibration** (Section 2.1, Appendix A): Definition 1, Proposition 1, Lemma 1, continuous interpolation at $\alpha \in \{1/2, 1, \infty\}$, strict convexity for $0 < \alpha \le 1$, global quasiconvexity and non-convexity for $\alpha > 1$, and classification-calibration for $\alpha \in (0, \infty]$.
  - **`AdaBoost.\alpha` algorithm** (Section 2.2, Section 3.1, Appendix A): Algorithm 1, functional-gradient sample weights, large-negative-margin giving-up limits ($\alpha > 1$ vs. $\alpha = 1$ and $\alpha = 1/2$), normalized sample distributions, weighted weak-learner error, step weights, and recursive $T$-round ensemble classifiers.
  - **Long–Servedio boosting landscape & robustness** (Section 3.2, Appendix A.1, Appendix B.1.1): 2D theoretical and 21D experimental Long–Servedio datasets, noisy $\alpha$-risk landscape and partial derivatives, Lemma 2 on $B_N^\alpha$, convex-regime failure ($0 < \alpha \le 1$), statement-discrepancy counterexamples, and repaired reduced-equation and large-$\alpha$ strict local-minimizer theorems for Theorem 1.
  - **Linear model noisy-gradient upper & lower bounds** (Section 4, Appendix A.2, Appendix A.3): Clean and Rademacher-noisy $\alpha$-risks and Fréchet gradients on $\mathbb{B}_d(r) \subset \mathbb{R}^d$, Lemmas 3 and 4, skew-symmetric class-conditional decomposition, strict monotonicity of $\chi = C_{p, r\sqrt{d}, \alpha}$, statement-discrepancy counterexamples, amended formulations of Theorem 2 and Theorem 3, and joint non-vacuity witnesses.
  - **Experimental analytical models & metrics** (Section 5.2, Appendix B.2.1): Two-class isotropic Gaussian mixture model (GMM) log-likelihood ratio and Bayes-optimal linear separator, Euclidean parameter mean squared error (MSE), and binary classification sensitivity.
- **Empirical boundary**: Empirical training runs, confidence-interval plots, and dataset preprocessing pipelines in Section 5 and Appendix B (decision-tree sweeps on the Long–Servedio and Wisconsin Breast Cancer datasets, and logistic regression experiments on synthetic GMM samples and the US CTIS COVID-19 survey dataset) are empirical evaluations rather than mathematical theorems and are outside formal proof scope beyond their analytical definitions and metrics above. See `## Formalization Notes` for statement discrepancies documented during formalization.

## Module Map

| Module | Contents |
|:--- |:--- |
| `PaperLib/Statistics/Classification/AlphaLoss.lean` | Reusable extended-order margin $\alpha$-loss (`ProbabilityTheory.marginAlphaLoss`), first three derivatives, convexity/quasiconvexity phase transitions, parity and tail derivative comparisons, and conditional $\alpha$-risk calibration (`ProbabilityTheory.condAlphaRisk`). |
| `Papers/arxiv_2302_09114/AdaBoostAlpha.lean` | Binary labels, hard decisions, sigmoid identities, exponential higher-order derivative formulas and Bayes-optimal margin sign consistency on `ProbabilityTheory.marginAlphaLoss`, and Algorithm 1 (`AdaBoost.\alpha`) sample weights, tail limits, and ensemble classifier. |
| `Papers/arxiv_2302_09114/LongServedio.lean` | 2D and 21D Long–Servedio datasets, noisy $\alpha$-loss risk $R_\alpha^p$, scaled landscape $4(N+1)R_\alpha^p$, partial derivatives $P_1^\alpha, P_2^\alpha$, reduced stationary system, and Lemma 2 on $B_N^\alpha$. |
| `Papers/arxiv_2302_09114/LongServedioFailure.lean` | Theorem 1 convex-regime failure ($0 < \alpha \le 1$), formal counterexamples to the unamended $\alpha > 1$ subclaims of Theorem 1, and repaired reduced-equation solution in $(a \log N, a \gamma^{-1} \log N)$ for all $a > 1$. |
| `Papers/arxiv_2302_09114/LongServedioRobustness.lean` | Repaired Part 2 of Theorem 1 (`theorem_1_repaired_local_min`): for all sufficiently large $\alpha > a_0(p, \gamma) > 1$, existence of a genuine critical point and strict local minimizer of $R_\alpha^p$ achieving $100\%$ clean accuracy on the 2D Long–Servedio dataset. |
| `Papers/arxiv_2302_09114/LinearModelUpper.lean` | Euclidean parameter ball $\mathbb{B}_d(r)$, Rademacher label-flip measure, clean and noisy $\alpha$-risk Fréchet gradients, Lemmas 3 and 4, counterexamples for Theorem 2, repaired gradient-difference and ratio upper bounds, and 1D/2D non-vacuity witnesses. |
| `Papers/arxiv_2302_09114/LinearModelLower.lean` | Skew-symmetric class-conditional distribution bridge, strict monotonicity of $\chi = C_{p, r\sqrt{d}, \alpha}$ on $[1, \infty]$, counterexamples for Theorem 3, repaired conditional and joint-measure uniform gradient lower bounds, and non-vacuity witnesses. |
| `Papers/arxiv_2302_09114/ExperimentsGMM.lean` | Isotropic Gaussian density, exact log-likelihood ratio, linear Bayes decision boundary for symmetric means (including the 2D $86:14$ GMM benchmark), parameter MSE, and binary sensitivity. |
| `Papers/arxiv_2302_09114/` | Top-level umbrella module re-exporting all submodules of `Papers.arxiv_2302_09114`. |
