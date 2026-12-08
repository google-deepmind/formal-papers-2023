# Formalization of *Bayes Hilbert Spaces for Posterior Approximation* (`arXiv:2304.09053`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of George Wynne, *Bayes Hilbert Spaces for Posterior Approximation* (`arXiv:2304.09053`, 2023-04-18 release), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Bayes Hilbert Spaces for Posterior Approximation*
- **Author(s)**: George Wynne
- **Copyright**: Copyright © 2023 George Wynne (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.09053 (`arXiv:2304.09053v1`); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every mathematical definition, lemma, theorem, corollary, and worked example in the compiled source preprint (`main.tex` and included `.tex` sections) is formalized in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero extra axioms. Three statement discrepancies discovered in the source preprint are documented with compiling `Bool` counterexamples and proved sharp repairs in [Formalization Notes](#formalization-notes).

## Module Map

### Paper Modules (`Papers.arxiv_2304_09053`)

- [Papers/arxiv_2304_09053/](Papers/arxiv_2304_09053/): Top-level umbrella module exporting all paper modules.
- [Defs.lean](Papers/arxiv_2304_09053/Defs.lean) *(Sections 2.2, 3, 4)*: Bayes' rule density and `BayesHilbertSpace` representation (`bayesPosterior`, `postBHS`, `postBHS_represents_bayesPosterior`), Bayesian coreset posteriors (`coresetPosterior`, `coresetBHS`, `coresetBHS_represents_coresetPosterior`), exact recovery at unit weights (`coresetPosterior_ones`, `coresetBHS_ones`), centered log-ratio expansions (`clrEquiv_postBHS_ae`, `clrEquiv_coresetBHS_ae`), norm/inner-product identities, centered log-likelihood feature map (`phiMu`, `phiMuLp`), and the logistic regression model (`logisticLikelihood`, `logisticPosterior`, `logisticBayesTheoremExample`).
- [PosteriorBounds.lean](Papers/arxiv_2304_09053/PosteriorBounds.lean) *(Section 3 & Appendix)*: Second-moment size (`normP2`), CLR partition integral bounds (`partitionCLR`, `one_le_partitionCLR_of_rep`), Radon–Nikodym representation (`clr_rnDeriv_eq`), Hellinger / KL / $1$-Wasserstein discrepancy bounds (`hellinger_le_of_bhs`, `toReal_klDiv_le_of_bhs`, `wassersteinEDist_one_le_of_bhs`, unified `posterior_bounds`), logistic regression bound (`logisticCLR_ae_le`), and log-likelihood evidence bounds (`partitionCLR_post_eq`, `inv_evidence_le_exp_of_logLikelihood_nonpos`).
- [BayesianCoresetBounds.lean](Papers/arxiv_2304_09053/BayesianCoresetBounds.lean) *(Section 4)*: Genuine discrete `Bool` counterexamples (`counterexample_cor_bounds_mixed_signs`, `counterexample_cor_bounds_positive_C`, `counterexample_cor_bounds_nonprior_base`) showing the failure modes of the raw Section 4 bound, sharp repaired upper bound (`cor_bounds_repaired`, `cor_bounds_repaired_self_zero`), and downstream Hellinger / KL / $1$-Wasserstein coreset bounds (`coreset_posterior_bounds`).
- [MMDBridge.lean](Papers/arxiv_2304_09053/MMDBridge.lean) *(Section 5 & Appendix)*: Bayes Hilbert space positive semidefinite kernel (`bhsKernel`, `bhsKernel_posSemidef`), canonical Kolmogorov RKHS (`bhsRKHS`, `bhsRKHSFeature`), weighted/data empirical measures (`weightedEmpiricalMeasure`, `dataEmpiricalMeasure`), MMD expansions, exact BHS–MMD norm equality for both nonnegative weights and general signed weights across `bhsRKHS` and arbitrary realizing RKHSs (`mmd_bhsRKHS_eq_norm_coresetBHS_sub_postBHS`, `mmd_weightedEmpiricalMeasure_eq_norm_coresetBHS_sub_postBHS`, `norm_weightedFeatureSub_eq_norm_coresetBHS_sub_postBHS`), and uniform without-replacement concentration bounds (`powersetCard_coreset_concentration`, `sampleWithoutReplacement_coreset_concentration`, plus sharper `log (2 / δ)` versions).
- [HilbertCoresets.lean](Papers/arxiv_2304_09053/HilbertCoresets.lean) *(Section 6)*: Frank–Wolfe coreset polytope (`fwWeightPolytope`, `fwDictSet`, `fwVertexWeight`), vertex linear minimization oracle characterization (`isLinearMinOracle_fwDictSet_vertex_iff`, `isLinearMinOracle_fwDictSet_of_argmax`), `Bool` counterexample for the `argmin`/`argmax` typo (`counterexample_fw_argmin_not_lmo`), isometric trajectory equivalences linking Bayes Hilbert space coresets, $L^2(\mu)$, `bhsRKHS` kernel herding, and short-step Frank–Wolfe (`fw_bhsRKHS_l2_trajectory_equiv`, `fw_bayesHilbertSpace_l2_trajectory_equiv`, `fw_coreset_kernel_herding_equiv`), and iterative hard thresholding MMD objective equivalence (`ihtSparseSet`, `ihtSparse_objective_eq`, `ihtSparse_isMinOn_iff`).
- [KLCoresets.lean](Papers/arxiv_2304_09053/KLCoresets.lean) *(Section 7)*: Variational exponential family (`variationalExpProb`), closed-form KL divergence (`toReal_klDiv_variationalExpProb_eq`), exact coordinate KL derivative equal to minus covariance (`hasDerivAt_toReal_klDiv_variationalExpProb`, `localExpDom_of_bounded`), `Bool` counterexample distinguishing tangent covariances from literal $B^2(\nu_t)$ inner products (`counterexample_kl_literal_bhs_inner`), tangent Bayes Hilbert space inner-product coincidence (`tangentBHS`, `cov_eq_bhs_inner_tangent`), Barfoot–D'Eleuterio projection cancellation (`barfoot_projection_cancellation`), and Naik's nonnegatively thresholded KL coreset update (`naikCoresetUpdate`, `klDiv_coresetPosterior_bayesPosterior_eq`).

### Shared Mathematical Library Modules Added

- [../../PaperLib/Statistics/Bayesian/BayesHilbertSpace.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Statistics/Bayesian/BayesHilbertSpace.lean) *(Section 2.1)*: Vector-space quotient `BayesLinearSpace` (van den Boogaart et al. 2010, Theorem 5), Hilbert space `BayesHilbertSpace`, centered log-ratio linear isometric equivalence `clrEquiv : BayesHilbertSpace μ ≃ₗᵢ[ℝ] meanZeroLp ℝ μ` (van den Boogaart et al. 2014, Theorem 1), Radon–Nikodym reconstruction (`clrEquiv_rnDeriv_eq_exp`), and completeness.
- [../../PaperLib/Probability/Concentration/HilbertWithoutReplacement.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/Concentration/HilbertWithoutReplacement.lean) *(Section 5 Appendix)*: Without-replacement concentration inequalities in Hilbert spaces via Serfling martingales and Pinelis's $\cosh$ bound (`powersetCard_hilbert_tail`, `sampleWithoutReplacement_hilbert_tail`).

## Formalization Notes

Notes on mathematical discrepancies identified while formalizing George Wynne, *Bayes Hilbert Spaces for Posterior Approximation* (`arXiv:2304.09053`, 2023-04-18 release).

### Summary

1. **Section 4 (`Bayesian_Coresets.tex:31–41`, Lemma `cor:bounds`)**: The stated CLR upper bound $B = -\max(1, W)\,\mathbb{E}_\mu[\mathcal{L}] + C$ from $\mathcal{L} \le C$ and $0 \le w_n \le W$ fails in three distinct regimes (mixed individual log-likelihood signs, $C > 0$ with $W > 1$, and $\mu \neq \pi_0$); repaired via per-datum bounds $\log l_{x_n} \le C_n$ and an explicit prior offset $\Psi_\mu(\pi_0) \le B_0$.
2. **Section 6.1 (`Hilbert_Coresets.tex:25, 36–37`, Eqs. `eq:FW_update`, `eq:FW_kernel_update`, `eq:FW_kernel_con`)**: The specialized Frank–Wolfe vertex selection step prints `\argmin` in place of `\argmax` (whereas Eq. `eq:inner_opt` in `Hilbert_Coresets.tex:14` uses `\argmax`); repaired to `\argmax` for the linear minimization oracle.
3. **Section 7 (`KL_Coresets.tex:14–18, 32`, Eq. `eq:Barfoot_update`)**: Evaluating $\langle b_n, b_m \rangle_{B^2(\nu_t)}$ and $\langle b_n, \nu \ominus \nu_t \rangle_{B^2(\nu_t)}$ literally with fixed $b_n$ inside the re-based space $B^2(\nu_t)$ (without shifting/embedding into the tangent space at $\nu_t$ via $\exp(\log p_{b_n,\mu}) \odot \nu_t$) can collapse to zero when $\nu_t = b_1$; repaired via the tangent Bayes Hilbert space representation matching the covariance inner product.

---

### 1. Coreset CLR Upper Bound (`Bayesian_Coresets.tex:31–41`, Lemma `cor:bounds`)

**Source statement**: Under the assumptions of `thm:bounds`, assuming $\mathcal{L} \le C$ for a constant $C$, $M = N$, $z_n = x_n$, $w_n \ge 0$, and $\|w\|_\infty \le W$, Lemma `cor:bounds` sets $B = -\max(1, W)\,\mathbb{E}_\mu[\mathcal{L}] + C$.

**Discrepancies** (formalized as genuine `Bool` counterexamples in [BayesianCoresetBounds.lean](Papers/arxiv_2304_09053/BayesianCoresetBounds.lean)):
1. **Total vs. individual log-likelihood bounds (`counterexample_cor_bounds_mixed_signs`)**: Having $\mathcal{L} = \sum_{n=1}^N \log l_{x_n} \le C$ does not control individual summands $\log l_{x_n}$ when terms have mixed signs. On $\Theta = \mathrm{Bool}$ with uniform probability measure $\mu$, prior $\pi_0 = \mu$, $N = 2$, $l_1(\mathrm{false}) = e^{-1}$, $l_1(\mathrm{true}) = e$, $l_2(\mathrm{false}) = e$, $l_2(\mathrm{true}) = e^{-1}$, $w = (1, 0)$, $W = 1$, and $C = 0$, we have $\mathcal{L} \equiv 0 \le C$ and $B_{\mathrm{paper}} = 0$, yet $\Psi_\mu(\pi_{w,x})(\mathrm{true}) = 1 > 0$ on $\{\mathrm{true}\}$ (of $\mu$-measure $1/2$). (The proof at `Bayesian_Coresets.tex:37` also omits $\log$ inside $\mathbb{E}_\mu[l_{z_m}]$ and $\mathbb{E}_\mu[l_{x_n}]$, and lines `14` and `24` write $z_m = w_m$ instead of $z_m = x_m$.)
2. **Scaling of positive $C$ when $W > 1$ (`counterexample_cor_bounds_positive_C`)**: With $\mu = \pi_0$ uniform on $\mathrm{Bool}$, $N = 1$, $l_1 \equiv e$, $w = (2)$, $W = 2$, and $C = 1$, we have $\mathcal{L} \equiv 1 \le C$ and $B_{\mathrm{paper}} = -2 \cdot 1 + 1 = -1$, whereas $\Psi_\mu(\pi) = 0 > -1$ $\mu$-a.e.
3. **Prior contribution when $\mu \neq \pi_0$ (`counterexample_cor_bounds_nonprior_base`)**: When $\mu$ is uniform on $\mathrm{Bool}$ and $\pi_0 = \frac{1}{4}\delta_{\mathrm{false}} + \frac{3}{4}\delta_{\mathrm{true}}$ with $N = 1$, $l_1 \equiv 1$, $w = (1)$, $W = 1$, and $C = 0$, we have $B_{\mathrm{paper}} = 0$, whereas $\Psi_\mu(\pi)(\mathrm{true}) = \frac{1}{2}\log 3 > 0$.

**Sharp repair (`cor_bounds_repaired`, `cor_bounds_repaired_self_zero`, `coreset_posterior_bounds`)**:
Assuming $\Psi_\mu(\pi_0) \le B_0$ $\mu$-a.e. and per-datum bounds $\log l_{x_n} \le C_n$ $\mu$-a.e., setting
$$B = B_0 + \max(1, W) \sum_{n=1}^N \bigl(C_n - \mathbb{E}_\mu[\log l_{x_n}]\bigr)$$
yields both $\Psi_\mu(\pi) \le B$ and $\Psi_\mu(\pi_{w,x}) \le B$ $\mu$-a.e., reducing to $-\max(1, W)\,\mathbb{E}_\mu[\mathcal{L}]$ when $\mu = \pi_0$ ($B_0 = 0$) and $C_n = 0$.

---

### 2. Frank–Wolfe Update Sign (`Hilbert_Coresets.tex:25, 36–37`)

**Source statement**: Eq. `eq:inner_opt` (`Hilbert_Coresets.tex:14`) defines the Frank–Wolfe direction $\overline{u}_t = \argmax_{v_n} \langle f - g_{u_t}, g_{v_n} \rangle_H$, whereas Eqs. `eq:FW_update`, `eq:FW_kernel_update`, and `eq:FW_kernel_con` write $n = \argmin_{n \in [N]} \langle \dots, (\sigma / \sigma_{x_n})\,\phi_\mu(x_n) \rangle_{L^2(\mu)}$ (and similarly in $\mathcal{H}_k$).

**Discrepancy (`counterexample_fw_argmin_not_lmo` in [HilbertCoresets.lean](Papers/arxiv_2304_09053/HilbertCoresets.lean))**:
Minimizing $\frac{1}{2}\|f - g_w\|_H^2$ at $u_t$ over the polytope $\mathcal{W}$ has gradient $g_{u_t} - f$, so the Frank–Wolfe linear minimization oracle minimizes $\langle 2(g_{u_t} - f), v \rangle_H$, which maximizes $\langle f - g_{u_t}, v \rangle_H$. On uniform $\mathrm{Bool}$ with $N = 2$ likelihoods of norms $\sigma = (1, 2)$ and $u_t = 0$, the index $n = 0$ achieves inner product $-3 < 3$, violating `Optimization.IsLinearMinOracle` across $L^2(\mu)$, `bhsRKHS`, and `BayesHilbertSpace`, while $n = 1$ ($\argmax$) satisfies it.

**Repair**: `isLinearMinOracle_fwDictSet_of_argmax` and the trajectory equivalence theorems in [HilbertCoresets.lean](Papers/arxiv_2304_09053/HilbertCoresets.lean) use `\argmax`.

---

### 3. Literal vs. Tangent $B^2(\nu_t)$ Inner Products (`KL_Coresets.tex:14–18, 32`)

**Source statement**: `KL_Coresets.tex:14–18` writes the quasi-Newton update
$$w_{t+1} = w_t + G_{\nu_t}(\mathbf{b})^{-1}\langle \mathbf{b}, \nu \ominus \nu_t \rangle_{B^2(\nu_t)} = G_{\nu_t}(\mathbf{b})^{-1}\langle \mathbf{b}, \nu \rangle_{B^2(\nu_t)}$$
with Gram entries $\langle b_n, b_m \rangle_{B^2(\nu_t)}$ and states at line `32` that the covariance terms in Naik et al. (2022) coincide with these $B^2(\nu_t)$ inner products.

**Discrepancy (`counterexample_kl_literal_bhs_inner` in [KLCoresets.lean](Papers/arxiv_2304_09053/KLCoresets.lean))**:
On uniform $\mu$ over $\mathrm{Bool}$ with $M = 1$, $b_1$ of $\mu$-density $(e^{-1}, e^1)$, $\nu_0 = b_1$ ($w_0 = 1$), and $\nu$ of $\mu$-density proportional to $(e^{-2}, e^2)$ ($\nu \neq \nu_0$), viewing $b_1$ literally as an element of $B^2(\nu_0)$ identifies $b_1$ with $\nu_0 = 0_{B^2(\nu_0)}$ (since Radon–Nikodym derivative $p_{b_1,\nu_0} \equiv 1$ after normalization), giving vanishing inner products $\langle b_1, b_1 \rangle_{B^2(\nu_0)} = 0$, $\langle b_1, \nu \ominus \nu_0 \rangle_{B^2(\nu_0)} = 0$, and $\langle b_1, \nu \rangle_{B^2(\nu_0)} = 0$, so the literal $1 \times 1$ Gram matrix $G_{\nu_0}(\mathbf{b}) = (0)$ is identically zero and singular (leaving $G_{\nu_0}(\mathbf{b})^{-1}$ undefined despite $\nu \neq \nu_0$).

**Repair (`tangentBHS`, `cov_eq_bhs_inner_tangent`, `barfoot_projection_cancellation`)**:
Embedding each basis log-density $f_n = \log p_{b_n,\mu}$ as the tangent element $b_n^{\mathrm{tan}} = \exp(f_n) \odot \nu_t \in B^2(\nu_t)$ (equivalently shifting $b_n \oplus \nu_t$ before evaluating in $B^2(\nu_t)$) yields $\langle b_n^{\mathrm{tan}}, b_m^{\mathrm{tan}} \rangle_{B^2(\nu_t)} = \mathrm{Cov}_{\nu_t}(f_n, f_m)$ and $\langle b_n^{\mathrm{tan}}, \nu \rangle_{B^2(\nu_t)} = \mathrm{Cov}_{\nu_t}(f_n, \log(\mathrm{d}\nu/\mathrm{d}\nu_t))$. In the `Bool` example this gives tangent covariance $4 / (e^{-1} + e)^2 > 0$ and sends $w_0 = 1$ in one step to $w_1 = 2$, recovering $\nu$ exactly. Note that the projection rewrite at `KL_Coresets.tex:18` also holds in this tangent covariance geometry (`barfoot_projection_cancellation`).
