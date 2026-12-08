# Stochastic Trip Planning in High Dimensional Public Transit Network (`arXiv:2306.15941`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical statement discrepancies observed while formalizing
`main.tex` (`arXiv:2306.15941`, submitted 2023-06-28), together with
the compiling Lean counterexamples and amended statements.

### 1. Two-Time Cross-Covariance Coefficient in Equation (I) (Section 4.2)

- **Source location**: `main.tex`, Section 4.2 (*s-t Path as a
  Gaussian process*), lines 172–177 (`arXiv:2306.15941`).
- **Note**: The paper writes for distinct times $t$ and $t^*$:
  $$\mathrm{cov}_{|\Pi|}(t, t^*) = \sum_{j=1}^l \mathrm{cov}_{w_{i_j}}(t, t^*) + 2 \sum_{j < j'} \mathrm{cov}(w_{i_j}(t), w_{i_{j'}}(t^*)).$$
  For $t = t^*$, symmetry of covariance yields the factor $2$. For $t \neq t^*$, however,
  $\mathrm{cov}(w_{i_j}(t), w_{i_{j'}}(t^*))$ need not equal $\mathrm{cov}(w_{i_{j'}}(t), w_{i_j}(t^*))$,
  so the off-diagonal $(j, j')$ and $(j', j)$ cross-terms sum to
  $\mathrm{cov}(w_{i_j}(t), w_{i_{j'}}(t^*)) + \mathrm{cov}(w_{i_{j'}}(t), w_{i_j}(t^*))$ rather
  than $2\,\mathrm{cov}(w_{i_j}(t), w_{i_{j'}}(t^*))$.
- **Counterexample (`exists_jointGaussianProcess_cov_eq_I_counterexample` in `GaussianPath.lean`)**:
  Taking independent standard normals $(Z_1, Z_2)$ and the rotated bivariate Gaussian process
  $w_0(t) = Z_1 \cos t + Z_2 \sin t$, $w_1(t) = Z_1 \sin t - Z_2 \cos t$ at $t = 0$ and
  $t^* = \pi/2$, the true left-hand side is $\mathrm{cov}(Z_1 - Z_2, Z_2 + Z_1) = 0$, whereas
  Equation (I) evaluates to $0 + 0 + 2 \cdot \mathrm{cov}(Z_1, Z_1) = 2 \neq 0$.
- **Formalized statement**: `covariance_sum_process` (general two-time identity) and
  `covariance_sum_process_self` (recovering the factor $2$ when $t = t^*$) in `GaussianPath.lean`.

### 2. Pairwise Independence vs. Mutual Independence in the Optimality-Index Integral (Section 4.5)

- **Source location**: `main.tex`, Section 4.5 (*Stochastic Shortest
  Path*), lines 280–293 (`arXiv:2306.15941`).
- **Note**: The paper assumes that the path-length random variables $|\Pi_i(s, t)|$ are
  *pairwise independent*, and then claims that conditional on $|\Pi_j(s, t)| = \pi$,
  $$\mathbb{P}\!\left(\bigcap_{i \neq j} \{ \pi < |\Pi_i(s, t)| \} \,\middle|\, |\Pi_j(s, t)| = \pi\right) = \prod_{i \neq j} \mathbb{P}(|\Pi_i(s, t)| > \pi) = \prod_{i \neq j}\left(1 - \Phi\!\left(\frac{\pi - \mu_i(\tau)}{\sigma_i(\tau)}\right)\right).$$
  Pairwise independence does not imply mutual independence (nor conditional independence of the
  remaining $|\Pi_i|$ given $|\Pi_j|$), so the factorization of the conditional joint survival
  probability does not hold in general under pairwise independence alone.
- **Counterexample (`exists_pairwiseIndep_gaussian_optimalityIndex_ne_integral` in
  `GaussianPath.lean`)**: For mutually independent standard normal variables $Y_1, Y_2, Z \sim
  \mathcal{N}(0, 1)$, setting $L_0 = Y_1$, $L_1 = Y_2$, and
  $L_2 = 1 + \mathrm{sgn}(Y_1)\,\mathrm{sgn}(Y_2)\,|Z|$ yields a triple of pairwise independent
  Gaussian random variables with $L_0, L_1 \sim \mathcal{N}(0, 1)$ and $L_2 \sim \mathcal{N}(1, 1)$,
  yet $\mathbb{P}(L_2 < \min(L_0, L_1))$ differs strictly from the product integral
  $\int_{\mathbb{R}} (1 - \Phi(x))^2 \phi_{1, 1}(x)\,dx$. (Specifically, swapping the sign in $L_2$
  gives a second pairwise-independent triple with the same marginals whose sum of optimality indices
  equals twice the integral while its difference is strictly positive.)
- **Formalized statement**: `optimalityIndex_eq_integral_of_iIndepFun_gaussian` in `GaussianPath.lean`,
  proved under mutual independence (`ProbabilityTheory.iIndepFun`).

### 3. Algebraic and Index Discrepancies in the WISKI Equations (Section 4.7)

- **Source location**: `main.tex`, Section 4.7 (*Online Learning*),
  lines 320–333 (`arXiv:2306.15941`).
- **Discrepancies**: Relative to exact GP inference with SKI covariance
  $C = \sigma^2 I_n + W K_{UU} W^\top$ ($W \in \mathbb{R}^{n \times m}$,
  $K_{UU} \in \mathbb{R}^{m \times m}$ PSD, $\sigma > 0$, rank-$r$ root $W^\top W = L L^\top$ with
  $L \in \mathbb{R}^{m \times r}$, and $Q = I_r + \sigma^{-2} L^\top K_{UU} L$):
  1. Line 328 writes $L L^\top \approx W W^\top$ ($n \times n$) instead of $W^\top W = L L^\top$
     ($m \times m$), and lines 331–332 write $\mathbf{a} = L \sigma^{-2} K_{UU} W^\top \mathbf{y}$
     and $\mathbf{b}' = Q^{-1} L \sigma^{-2} K_{UU} \mathbf{w}_{x_j^*}$ with $L$ instead of
     $L^\top$ (dimension mismatch whenever $r \neq m$).
  2. Lines 321–322 write the marginal log-likelihood as
     $$\frac{1}{2\sigma^2}(\mathbf{y}^\top \mathbf{y} - \mathbf{y}^\top W K_{UU} W^\top \mathbf{y} + \mathbf{a}^\top Q^{-1}\mathbf{a}) - \frac{1}{2}(-\log|Q| + (n - m)\log\sigma^2),$$
     which flips the overall sign on the quadratic term, omits $\sigma^{-2}$ on
     $\mathbf{y}^\top W K_{UU} W^\top \mathbf{y}$, negates $\log|Q|$, uses $(n - m)\log\sigma^2$
     instead of $n\log\sigma^2$, and omits $-\frac{n}{2}\log(2\pi)$. The exact identity is
     $$\log p(\mathbf{y} \mid X, \theta) = -\frac{1}{2}\left[\sigma^{-2}\mathbf{y}^\top\mathbf{y} - \sigma^{-4}\mathbf{y}^\top W K_{UU} W^\top \mathbf{y} + \sigma^{-2}\mathbf{a}^\top Q^{-1}\mathbf{a} + n\log\sigma^2 + \log|Q| + n\log(2\pi)\right].$$
  3. Line 324 writes $\sigma^2_{f|D}(\mathbf{x}_i^*, \mathbf{x}_j^*) = \sigma^2 \mathbf{w}_{x_j^*}^\top (K_{UU}(\mathbf{w}_{x_j^*} - L \mathbf{b}'))$,
     including a spurious factor $\sigma^2$ and repeating $\mathbf{w}_{x_j^*}$ on the left instead
     of $\mathbf{w}_{x_i^*}^\top K_{UU}(\mathbf{w}_{x_j^*} - L\mathbf{b}')$.
- **Counterexamples (`OnlineWISKI.lean`)**:
  - `exists_wiski_literal_mll_ne`: explicit $(n = 2, m = 1, r = 1)$ positive-definite instance
    ($\sigma = 2$, $W = [1, 0]^\top$, $K_{UU} = [1]$, $L = [1]$, $\mathbf{y} = [1, 0]^\top$) showing
    the literal expression differs strictly from exact GP MLL (both with and without
    $-\frac{n}{2}\log(2\pi)$).
  - `exists_wiski_literal_predVar_ne` and `exists_wiski_literal_predCov_ne`: explicit
    $(n = 2, m = 1, r = 1)$ positive-definite instances refuting the spurious $\sigma^2$ factor
    ($16/5 \neq 4/5$ at $\sigma = 2$) and repeated test index ($1/2 \neq 1$ at $\sigma = 1$,
    $\mathbf{w}_i = [2]$, $\mathbf{w}_j = [1]$).
- **Amended statements**: `skiGramMatrix_inv_eq`, `wiski_quadForm_eq`, `wiski_det_eq`,
  `wiski_log_det_eq`, `wiski_mll_eq`, `wiski_predictiveMean_eq`, and `wiski_predictiveCov_eq` in
  `OnlineWISKI.lean`.

## Source & Attribution

- **Title**: *Stochastic Trip Planning in High Dimensional Public Transit Network*
- **Author(s)**: Raashid Altaf, Pravesh Biyani
- **Copyright**: Copyright © 2023 Raashid Altaf, Pravesh Biyani (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.15941v1 (`arXiv:2306.15941v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope

This formalization covers all formal mathematical definitions, identities, theorems, and examples
in `main.tex` (`arXiv:2306.15941`, submitted 2023-06-28), proved
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

Three statement discrepancies discovered during formalization (the two-time covariance factor in
Section 4.2, the sufficiency of pairwise independence in Section 4.5, and algebraic/index typos
in the WISKI equations in Section 4.7) are documented with explicit Lean counterexamples and
amended theorems; see `## Formalization Notes`.

Sections 5 and 6 report empirical measurements on a 190 GB Delhi bus GPS dataset (6,747 stops,
116,316 edges, TensorFlow training/runtime benchmarks, and visual/empirical Q-Q, P-P, and relative
KL experiments); those empirical benchmarks and numerical plots are outside formal proof scope,
while their mathematical definitions (2D Euclidean GPS stop-visit thresholding, one-sample
Kolmogorov–Smirnov statistic, and affine Gaussian standardization under relative KL divergence) are
formalized.

## Module Architecture

| Paper Section | Module | Main Formalized Content |
|:--- |:--- |:--- |
| Sec. 3.1–3.3, 4.4, 4.6, 5.1 | [`Network.lean`](Papers/arxiv_2306_15941/Network.lean) | Directed transit network `TransitNetwork`, `StochasticTransitNetwork`, arrival times, dynamic/static path lengths, shortest-path CDF, optimality index & variance-regularized selection, transfer probability, hub vs. non-hub classification, concrete graph/network witnesses (`exGraph`, `hubNonHubGraph`, `exStochasticNetwork`), ETA-shifted `rankedTravelTime`, and 100 m GPS proximity filter (`isValidStopVisit`). |
| Sec. 4.1–4.3, 4.5 | [`GaussianPath.lean`](Papers/arxiv_2306_15941/GaussianPath.lean) | Squared-exponential kernel `rbfKernel` and PSD proof, Gaussian marginal likelihood & NLL equivalence, jointly Gaussian path-sum closure, mean additivity, two-time covariance decomposition (+ Note 1 counterexample), Pearson correlation scaling, and optimality-index product integral under mutual independence (+ Note 2 counterexample). |
| Sec. 4.7, Appendix | [`OnlineWISKI.lean`](Papers/arxiv_2306_15941/OnlineWISKI.lean) | Repaired WISKI Woodbury matrix inverse, quadratic form, determinant, log-determinant, MLL, predictive mean, predictive covariance, concrete `(3, 2, 2)` witness, literal-formula counterexamples (Note 3), one-sample KS statistic `ksStatistic` bridged to `empiricalCdf`, and standardized Gaussian relative KL divergence. |
| Umbrella | [`Papers/arxiv_2306_15941/`](Papers/arxiv_2306_15941/) | Re-exports all three paper modules. |
