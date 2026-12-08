# Privacy Loss of Noisy Stochastic Gradient Descent Might Converge Even for Non-Convex Losses

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Shahab Asoodeh and Mario Diaz
- **Source**: [`arXiv:2305.09903v1`](https://arxiv.org/abs/2305.09903) (submitted May 16, 2023)
- **Umbrella Module**: [`Papers/arxiv_2305_09903/`](Papers/arxiv_2305_09903/)
- **Formalization notes**: [Formalization Notes](#formalization-notes)

## Overview & Scope

This directory contains a complete Lean 4 formalization of `arXiv:2305.09903v1`, proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) without external megatheorems or conditional hypotheses.

The paper analyzes the differential privacy loss of noisy stochastic gradient descent (`DP-SGD`) across $T$ iterations without convexity or smoothness assumptions on the loss function $\ell : \mathbb{R}^d \times \mathcal{X} \to \mathbb{R}$, by modeling `DP-SGD` as a composition of sub-sampling operators, isotropic $d$-dimensional Gaussian Markov kernels $\mathsf{K}_{\mathrm{G}}^\sigma(x) = \mathcal{N}(x, \sigma^2 \mathbf{I}_d)$, and domain projections on $\mathbb{R}^d$:

1. **Contraction of Input-Constrained Gaussian Kernels (Section II.B, Proposition 1)**:
   For any bounded nonempty domain $\mathcal{W} \subset \mathbb{R}^d$ of diameter $D = \mathrm{dia}(\mathcal{W})$, $\sigma > 0$, and $\varepsilon \ge 0$, the hockey-stick divergence contraction coefficient of the $\mathcal{W}$-constrained Gaussian Markov kernel $\mathsf{K}_{\mathrm{G}}^\sigma$ equals
   $$\eta_\varepsilon(\mathsf{K}_{\mathrm{G}}^\sigma) = \sup_{w_1, w_2 \in \mathcal{W}} \mathsf{E}_\varepsilon(\mathsf{K}_{\mathrm{G}}^\sigma(w_1) \Vert \mathsf{K}_{\mathrm{G}}^\sigma(w_2)) = \theta_\varepsilon\!\left(\frac{\mathrm{dia}(\mathcal{W})}{\sigma}\right),$$
   where $\theta_\varepsilon(r) = Q(\varepsilon / r - r / 2) - e^\varepsilon Q(\varepsilon / r + r / 2) < 1$.
2. **Coupled Non-Linear Data-Processing Recursion and Projected DP-SGD (Sections I.A, III, and III.A, Lemma 1, Lemma 2, Propositions 2–3, Theorems 1–2, Main Theorem, and Appendix A)**:
   Under both Poisson sub-sampling with rate $p \in [0, 1]$ and fixed-size sampling without replacement with batch size $1 \le b \le n$ ($p = b / n$), projected `DP-SGD` on a bounded domain $\mathcal{W} \subset \mathbb{R}^d$ of diameter $D$ with learning rate $\eta \ge 0$, clipping threshold $C \ge 0$, and noise scale $\sigma > 0$ satisfies a coupled non-linear data-processing inequality with contraction factor $(1 - p)\theta$ and additive innovation $p\theta$, where $\theta = \theta_\varepsilon((D + 2\eta C)/\sigma)$. Iterating over $T$ steps yields $(\varepsilon, \delta)$-differential privacy with
   $$\delta_T = \frac{1 - [(1 - p)\theta]^T}{1 - (1 - p)\theta}\, p\theta \le \frac{p\theta}{1 - (1 - p)\theta} < 1,$$
   converging exponentially as $T \to \infty$ independently of convexity, together with explicit $(\varepsilon, \delta)$ inversion and standard normal quantile upper bounds (Appendix A, Eqs. (22)–(23)).
3. **Regularized Unprojected DP-SGD (Section III.C, Propositions 4–5 and Theorem 3)**:
   Unprojected regularized `DP-SGD` with regularization parameter $\lambda \in (0, 1]$ is coupled with an auxiliary ball-projected process on $\mathbb{B}_d(r_t)$ of radius $r_t = (\eta C + \kappa\sigma)\frac{1 - (1 - \lambda)^t}{\lambda}$. Proposition 4 bounds the total variation distance between the unprojected and ball-projected iterate distributions at step $t$ by $1 - \mathbb{P}(\chi^2_d \le \kappa^2)^t$. In Proposition 5 and Theorem 3, because the batch-updated support $\mathbb{B}_d(r_t - \sigma\kappa)$ has radius $r_t - \sigma\kappa$ and diameter $2(r_t - \sigma\kappa)$, applying Proposition 1 requires the diameter factor of $2$ inside $\theta_\varepsilon(2(r_t - \sigma\kappa)/\sigma)$; we prove both the amended bounds and compiling counterexamples to the un-doubled formulas (documented in [Formalization Notes](#formalization-notes)).

## Section-to-Module Mapping

| Paper Section / Result | Source Location (`arXiv.tex`) | Lean 4 Module | Key Declarations (`namespace Papers.arxiv_2305_09903`) |
|:--- |:--- |:--- |:--- |
| Clipping $\mathrm{Clip}_C$ | Section I, Eq. (2), line 81 | [`GaussianContraction.lean`](Papers/arxiv_2305_09903/GaussianContraction.lean) | `clip`, `clip_def`, `norm_clip_le`, `measurable_clip` |
| Main Theorem (Informal / Projected SWR) | Section I.A, Eq. (5), lines 101–111 | [`GaussianContraction.lean`](Papers/arxiv_2305_09903/GaussianContraction.lean), [`ProjectedDPSGD.lean`](Papers/arxiv_2305_09903/ProjectedDPSGD.lean) | `dpSgdPrivacyBound`, `dpSgdAsymptoticBound`, `hockeyStickDiv_projectedSWRIterates_le`, `isDifferentiallyPrivate_projectedSWRIterates` |
| Definition 1 (Hockey-Stick Divergence) | Section II.A, lines 153–158 | [`HockeyStick.lean`](Papers/arxiv_2305_09903/HockeyStick.lean) | `ennrealHockeyStickDiv`, `hockeyStickDiv`, `signedDiffMeasure`, `toJordanDecomposition_posPart_real_univ_eq_hockeyStickDiv`, `hockeyStickDiv_zero_eq_tvDistProb` |
| Definition 2 ($(\varepsilon, \delta)$-Differential Privacy) | Section II.A, lines 160–162 | [`HockeyStick.lean`](Papers/arxiv_2305_09903/HockeyStick.lean) | `InformationTheory.AdjacentDatasets`, `InformationTheory.IsDifferentiallyPrivate`, `isApproxIndistinguishable_iff_hockeyStickDiv_le`, `isDifferentiallyPrivate_iff_hockeyStickDiv_le` |
| Contraction Coefficient & Asoodeh et al. Theorem 2 | Section II.B, Eq. (6), lines 170–179 | [`HockeyStick.lean`](Papers/arxiv_2305_09903/HockeyStick.lean) | `contractionCoeff`, `pairwiseContractionCoeff`, `hockeyStickDiv_comp_le_of_pairwise_le`, `contractionCoeff_eq_pairwiseContractionCoeff`, `isDifferentiallyPrivate_postprocess_contraction` |
| Proposition 1 (Gaussian Kernel Contraction) | Section II.B, lines 180–194 | [`GaussianContraction.lean`](Papers/arxiv_2305_09903/GaussianContraction.lean), [`ProjectedDPSGD.lean`](Papers/arxiv_2305_09903/ProjectedDPSGD.lean) | `theta`, `gaussianMeasure`, `gaussianKernel`, `gaussianKernel_sub_exp_mul_le_theta`, `exists_measurableSet_gaussianKernel_sub_exp_mul_eq_theta`, `hockeyStickDiv_gaussianKernel`, `pairwiseContractionCoeff_gaussianKernel`, `contractionCoeff_gaussianKernel`, `hockeyStickDiv_gaussianKernel_comp_le` |
| Lemma 1 (Hockey-Stick Divergence Recursion) | Section III, Eqs. (10)–(11), lines 226–238; Appendix B, lines 497–511 | [`HockeyStick.lean`](Papers/arxiv_2305_09903/HockeyStick.lean) | `iteratedKernelPushforward`, `hockeyStickDiv_iteratedKernelPushforward_le`, `sum_Icc_mul_prod_const`, `hockeyStickDiv_iteratedKernelPushforward_const_le` |
| Lemma 2 (Projected DP-SGD Domain Diameter) | Section III.A, Eq. (12), lines 251–266; Appendix B, lines 513–524 | [`GaussianContraction.lean`](Papers/arxiv_2305_09903/GaussianContraction.lean) | `projectedBatchUpdate`, `norm_projectedBatchUpdate_sub_self_le`, `norm_projectedBatchUpdate_sub_le`, `iSup_norm_projectedBatchUpdate_sub_le` |
| Proposition 2 & Theorem 1 (Projected DP-SGD, Poisson Sampling) | Section III.A.1, Eqs. (13)–(14), lines 271–300; Appendix B, lines 526–564 | [`ProjectedDPSGD.lean`](Papers/arxiv_2305_09903/ProjectedDPSGD.lean) | `poissonBatchWeight`, `poissonSubsamplingOp`, `projectedPoissonStepOp`, `hockeyStickDiv_projectedPoissonStepOp_le`, `projectedPoissonIterates`, `hockeyStickDiv_projectedPoissonIterates_le`, `isDifferentiallyPrivate_projectedPoissonIterates`, `isDifferentiallyPrivate_projectedPoissonIterates_asymptotic` |
| Proposition 3 & Theorem 2 (Projected DP-SGD, Sampling Without Replacement) | Section III.A.2, Eq. (15), lines 302–332; Appendix B, lines 566–609 | [`ProjectedDPSGD.lean`](Papers/arxiv_2305_09903/ProjectedDPSGD.lean) | `swrBatchFinset`, `swrSubsamplingOp`, `projectedSWRStepOp`, `hockeyStickDiv_projectedSWRStepOp_le`, `projectedSWRIterates`, `hockeyStickDiv_projectedSWRIterates_le`, `isDifferentiallyPrivate_projectedSWRIterates`, `isDifferentiallyPrivate_projectedSWRIterates_asymptotic` |
| Proposition 4 (Regularized DP-SGD Coupling Control) | Section III.C, Eqs. (16)–(20), lines 336–381; Appendix B, lines 606–660 | [`GaussianContraction.lean`](Papers/arxiv_2305_09903/GaussianContraction.lean), [`RegularizedDPSGD.lean`](Papers/arxiv_2305_09903/RegularizedDPSGD.lean) | `ballProj`, `regularizedBatchUpdate`, `regularizedRadius`, `regularizedSWRSubsamplingOp`, `regularizedUnprojectedIterates`, `regularizedProjectedIterates`, `chiSqCDF`, `tvDistProb_regularizedUnprojectedIterates_regularizedProjectedIterates_le` |
| Proposition 5 & Theorem 3 (Regularized DP-SGD SDPI & Privacy Bound) | Section III.C, Eq. (21), lines 385–403; Appendix B, Eq. (26), lines 662–717 | [`HockeyStick.lean`](Papers/arxiv_2305_09903/HockeyStick.lean), [`RegularizedDPSGD.lean`](Papers/arxiv_2305_09903/RegularizedDPSGD.lean) | `hockeyStickDiv_le_tvDistProb_add_add_exp_mul_tvDistProb`, `hockeyStickDiv_regularizedProjectedStepOp_le`, `hockeyStickDiv_regularizedUnprojectedIterates_le`, `hockeyStickDiv_regularizedUnprojectedIterates_le_div_sub`, `isDifferentiallyPrivate_regularizedUnprojectedIterates`, `isDifferentiallyPrivate_regularizedUnprojectedIterates_div_sub`, `not_proposition5_undoubled`, `not_theorem3_undoubled` |
| Appendix A ($(\varepsilon, \delta)$-DP Conversion Bounds) | Appendix A, Eqs. (22)–(23), lines 458–485 | [`GaussianContraction.lean`](Papers/arxiv_2305_09903/GaussianContraction.lean), [`ProjectedDPSGD.lean`](Papers/arxiv_2305_09903/ProjectedDPSGD.lean) | `epsQuantileUpperBound`, `eps_le_eps_star_of_theta_eq`, `eps_star_lt_epsQuantileUpperBound`, `isDifferentiallyPrivate_projectedPoissonIterates_of_theta_eq`, `isDifferentiallyPrivate_projectedPoissonIterates_epsQuantileUpperBound`, `isDifferentiallyPrivate_projectedSWRIterates_of_theta_eq`, `isDifferentiallyPrivate_projectedSWRIterates_epsQuantileUpperBound` |

## Formalization Notes

This section records three substantive adjustments made when formalizing `arXiv:2305.09903v1` (*Privacy Loss of Noisy Stochastic Gradient Descent Might Converge Even for Non-Convex Losses* by Shahab Asoodeh and Mario Diaz): a boundary-condition repair in Proposition 1, and two related radius-versus-diameter discrepancies in Section III.C (Proposition 5 and Theorem 3), together with their repaired Lean 4 statements and compiling counterexamples on genuine carriers satisfying all standing assumptions of the paper.

---

### 1. Proposition 1: Strict Positivity of the Noise Scale ($\sigma > 0$ vs. $\sigma \ge 0$)

- **Source Location (`arXiv:2305.09903v1`)**:
  `arXiv.tex`, Section II.B, definition of $\mathsf{K}_{\mathrm{G}}^\sigma$ (line 181) and Proposition 1 (lines 185–194).
- **Source Statement**:
  Line 181 introduces the $\mathcal{W}$-constrained Gaussian kernel $\mathsf{K}_{\mathrm{G}}^\sigma(x) = \mathcal{N}(x, \sigma^2 \mathbf{I}_d)$ for $\sigma > 0$, whereas Proposition 1 immediately below states "Let $\mathcal{W} \subset \mathbb{R}^d$ and $\sigma \ge 0$" and asserts $\eta_\varepsilon(\mathsf{K}_{\mathrm{G}}^\sigma) = \theta_\varepsilon(\mathrm{dia}(\mathcal{W})/\sigma)$.
- **Mathematical Explanation**:
  The strict condition $\sigma > 0$ (matching line 181) is required for soundness at the boundary $\sigma = 0$. When $\sigma = 0$, the ratio $\mathrm{dia}(\mathcal{W})/\sigma$ is undefined in standard real arithmetic (and evaluates to $0$ under Lean's totalized division, giving $\theta_\varepsilon(0) = 0$), whereas the degenerate kernel $\mathsf{K}_{\mathrm{G}}^0(x) = \delta_x$ is the identity channel and satisfies $\eta_\varepsilon(\mathsf{K}_{\mathrm{G}}^0) = 1$ on any domain $\mathcal{W}$ containing at least two distinct points.
- **Lean 4 Formalization**:
  [`Papers.arxiv_2305_09903.hockeyStickDiv_gaussianKernel`](Papers/arxiv_2305_09903/ProjectedDPSGD.lean), [`Papers.arxiv_2305_09903.pairwiseContractionCoeff_gaussianKernel`](Papers/arxiv_2305_09903/ProjectedDPSGD.lean), and [`Papers.arxiv_2305_09903.contractionCoeff_gaussianKernel`](Papers/arxiv_2305_09903/ProjectedDPSGD.lean) in [`ProjectedDPSGD.lean`](Papers/arxiv_2305_09903/ProjectedDPSGD.lean) assume `hσ : 0 < σ`, alongside the standing hypotheses `hε : 0 ≤ ε`, `hW : Bornology.IsBounded W` (finite diameter, as noted on line 194 of `arXiv.tex`), and (for `contractionCoeff_gaussianKernel`) `hW_meas : MeasurableSet W`.

---

### 2. Proposition 5: Radius vs. Diameter in the Argument of $\theta_\varepsilon$

- **Source Location (`arXiv:2305.09903v1`)**:
  `arXiv.tex`, Section III.C, Proposition 5 (lines 385–391) and Appendix B (*Proof of Proposition 5*, lines 662–699, specifically lines 674–680).
- **Source Statement**:
  For neighboring datasets $\mathcal{X}, \mathcal{X}'$, batch size $1 \le b \le n$, regularization parameter $\lambda \in (0, 1)$, learning rate $\eta \ge 0$, clipping threshold $C \ge 0$, coupling parameter $\kappa > 0$, noise scale $\sigma > 0$, radius sequence $r_t = (\eta C + \kappa\sigma)\frac{1 - (1 - \lambda)^t}{\lambda}$, and projected regularized step kernels $\mathsf{K}_t = \Pi_t \circ \mathsf{K}_{\mathrm{G}}^\sigma \circ \Psi$ and $\mathsf{K}'_t = \Pi_t \circ \mathsf{K}_{\mathrm{G}}^\sigma \circ \Psi'$, Proposition 5 states that for all $\mu, \nu \in \mathcal{P}(\mathcal{W}_{t-1})$ (where $\mathcal{W}_{t-1} = \mathbb{B}_d(r_{t-1})$):
  $$\mathsf{E}_\varepsilon(\mathsf{K}_t \mu \Vert \mathsf{K}'_t \nu) \le \left(1 - \frac{b}{n}\right) \theta_\varepsilon\!\left(\frac{r_t - \sigma\kappa}{\sigma}\right) \mathsf{E}_\varepsilon(\mu \Vert \nu) + \frac{b}{n} \theta_\varepsilon\!\left(\frac{r_t - \sigma\kappa}{\sigma}\right).$$
- **Mathematical Explanation**:
  In Appendix B (lines 674–680), the proof establishes that for every $w \in \mathbb{B}_d(r_{t-1})$ and $B \subset [n]$,
  $$\|\psi_B(w)\| \le (1 - \lambda) r_{t-1} + \eta C = r_t - \sigma\kappa,$$
  so that $\mathrm{Supp}(\psi_B \mu) \subseteq \mathbb{B}_d(r_t - \sigma\kappa)$ and $\mathrm{Supp}(\psi'_B \nu) \subseteq \mathbb{B}_d(r_t - \sigma\kappa)$. The proof then invokes Proposition 1 on $\mathbb{B}_d(r_t - \sigma\kappa)$ with argument $(r_t - \sigma\kappa)/\sigma$. However, Proposition 1 characterizes the contraction coefficient of the Gaussian kernel $\mathsf{K}_{\mathrm{G}}^\sigma$ on a domain $\mathcal{W}$ in terms of its **diameter** $\mathrm{dia}(\mathcal{W}) = \sup_{u_1, u_2 \in \mathcal{W}} \|u_1 - u_2\|$, and the Euclidean ball $\mathbb{B}_d(r_t - \sigma\kappa)$ of radius $r_t - \sigma\kappa$ has diameter $2(r_t - \sigma\kappa)$ rather than $r_t - \sigma\kappa$. In particular, at $t = 1$ (where $r_0 = 0$, $\mathcal{W}_0 = \{0\}$, and $r_1 - \sigma\kappa = \eta C$), opposite clipped gradients produce updated points $\psi_B(0)$ and $\psi'_B(0)$ at distance $2\eta C = 2(r_1 - \sigma\kappa)$ apart.
- **Compiling Lean 4 Counterexample**:
  [`Papers.arxiv_2305_09903.not_proposition5_undoubled`](Papers/arxiv_2305_09903/RegularizedDPSGD.lean) in [`RegularizedDPSGD.lean`](Papers/arxiv_2305_09903/RegularizedDPSGD.lean) instantiates $d = 1$, $n = 4$, $b = 1$, $\lambda = 1/2$, $\eta = 1/2$, $C = 1$, $\sigma = 1$, $\varepsilon = 0$, $t = 1$, $\mu = \nu = \delta_0 \in \mathcal{P}(\mathcal{W}_0)$, the 1D linear loss gradient $\nabla_w \ell(w, a) = a e_0$ (`ceGradLoss`), and the neighboring datasets $x' = (-1, 1, 1, 1)$ and $x = (1, 1, 1, 1)$ (`ceDatasetX'`, `ceDatasetX`). Because $r_1 - \sigma\kappa = \eta C = 1/2$, the un-doubled right-hand side equals $\frac{1}{4}\theta_0(1/2)$, whereas on the half-space $\{w \in \mathbb{R}^1 : w_0 > 0\}$ (which is invariant under the radial ball projection $\Pi_{r_1}$ for every $\kappa > 0$) the left-hand side is at least $\frac{1}{4}\theta_0(1) > \frac{1}{4}\theta_0(1/2)$ for every $\kappa > 0$.
- **Amended Lean 4 Statement**:
  [`Papers.arxiv_2305_09903.hockeyStickDiv_regularizedProjectedStepOp_le`](Papers/arxiv_2305_09903/RegularizedDPSGD.lean) in [`RegularizedDPSGD.lean`](Papers/arxiv_2305_09903/RegularizedDPSGD.lean) proves the sharp bound with the diameter factor $2$:
  $$\mathsf{E}_\varepsilon(\mathsf{K}_t \mu \Vert \mathsf{K}'_t \nu) \le \left(1 - \frac{b}{n}\right) \theta_\varepsilon\!\left(\frac{2(r_t - \sigma\kappa)}{\sigma}\right) \mathsf{E}_\varepsilon(\mu \Vert \nu) + \frac{b}{n} \theta_\varepsilon\!\left(\frac{2(r_t - \sigma\kappa)}{\sigma}\right).$$

---

### 3. Theorem 3 (Eq. (21)): Propagation of the Missing Diameter Factor of $2$

- **Source Location (`arXiv:2305.09903v1`)**:
  `arXiv.tex`, Section III.C, Theorem 3 and Eq. (21) (lines 395–403) and Appendix B (*Proof of Theorem 3*, lines 701–717).
- **Source Statement**:
  For $\varepsilon \ge 0$ and $\kappa > 0$, after $T \in \mathbb{N}$ iterations, regularized `DP-SGD` under sampling without replacement is $(\varepsilon, \delta)$-differentially private with
  $$\delta \le (1 + e^\varepsilon)\Big[1 - \mathbb{P}(\chi^2_d \le \kappa^2)^T\Big] + \frac{b}{n - b} \sum_{t=1}^T \left(1 - \frac{b}{n}\right)^{T-t} \prod_{s=t}^T \theta_\varepsilon\!\left(\frac{r_s - \sigma\kappa}{\sigma}\right).$$
- **Mathematical Explanation**:
  The proof of Theorem 3 in Appendix B (lines 713–717) combines the coupling bound of Proposition 4 and Liu et al.'s triangle inequality (Eq. (26)) with Proposition 5 and the recursion of Lemma 1. Consequently, the un-doubled argument $(r_s - \sigma\kappa)/\sigma$ from Proposition 5 propagates directly into Eq. (21); replacing $(r_s - \sigma\kappa)/\sigma$ by the diameter ratio $2(r_s - \sigma\kappa)/\sigma$ restores the bound. (In addition, Lemma 1 with $b_t = \frac{b}{n}\theta_t$ yields the tighter prefactor $\frac{b}{n}$ for all $1 \le b \le n$, which implies the paper's $\frac{b}{n - b}$ prefactor whenever $1 \le b < n$.)
- **Compiling Lean 4 Counterexample**:
  [`Papers.arxiv_2305_09903.not_theorem3_undoubled`](Papers/arxiv_2305_09903/RegularizedDPSGD.lean) in [`RegularizedDPSGD.lean`](Papers/arxiv_2305_09903/RegularizedDPSGD.lean) shows that on the same genuine 1D configuration ($d = 1$, $n = 4$, $b = 1$, $\lambda = 1/2$, $\eta = 1/2$, $C = 1$, $\sigma = 1$, $\varepsilon = 0$, $T = 1$, $\kappa = 10$, neighboring datasets `ceDatasetX'` and `ceDatasetX`), the true 1-step unprojected hockey-stick divergence is at least $\frac{1}{4}\theta_0(1) \ge \frac{7}{32\sqrt{2\pi}}$, whereas the un-doubled right-hand side of Eq. (21) (even with the larger prefactor $\frac{b}{n - b} = \frac{1}{3}$) is at most $2(1 - F_{\chi^2_1}(100)) + \frac{1}{3}\theta_0(1/2) \le \frac{2}{1000} + \frac{1}{6\sqrt{2\pi}} < \frac{7}{32\sqrt{2\pi}}$.
- **Amended Lean 4 Statements**:
  [`Papers.arxiv_2305_09903.hockeyStickDiv_regularizedUnprojectedIterates_le`](Papers/arxiv_2305_09903/RegularizedDPSGD.lean) and [`Papers.arxiv_2305_09903.isDifferentiallyPrivate_regularizedUnprojectedIterates`](Papers/arxiv_2305_09903/RegularizedDPSGD.lean) prove the sharp amended bound with prefactor $\frac{b}{n}$ for all $1 \le b \le n$, and [`Papers.arxiv_2305_09903.hockeyStickDiv_regularizedUnprojectedIterates_le_div_sub`](Papers/arxiv_2305_09903/RegularizedDPSGD.lean) and [`Papers.arxiv_2305_09903.isDifferentiallyPrivate_regularizedUnprojectedIterates_div_sub`](Papers/arxiv_2305_09903/RegularizedDPSGD.lean) prove the amended bound with the paper's $\frac{b}{n - b}$ prefactor for $1 \le b < n$.

## Source & Attribution

- **Title**: *Privacy Loss of Noisy Stochastic Gradient Descent Might Converge Even for Non-Convex Losses*
- **Authors / Creators**: Shahab Asoodeh and Mario Diaz
- **Source Preprint**: [`https://arxiv.org/abs/2305.09903`](https://arxiv.org/abs/2305.09903), version `arXiv:2305.09903v1` (submitted May 16, 2023)
- **Copyright Notice**: Copyright © 2023 Shahab Asoodeh and Mario Diaz, retained under the Creative Commons Attribution 4.0 International License.
- **License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) (full legal code: [`https://creativecommons.org/licenses/by/4.0/legalcode`](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Disclaimer of Warranties**: Consistent with Section 5 of CC BY 4.0, the original work and this adapted formalization are provided "as-is" and "as-available", without representations or warranties of any kind.
- **Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2305_09903/`, `Papers/arxiv_2305_09903/`, and the accompanying documentation files `README.md` are an AI-generated formalization adapted from `arXiv:2305.09903v1`, translating the paper's definitions, propositions, lemmas, and theorems into machine-checked Lean 4 proofs.
- **Non-Endorsement Notice**: Nothing in this formalization constitutes or implies permission to assert or imply that the original authors endorse this adaptation or any downstream use.
