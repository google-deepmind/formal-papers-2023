# Regularization Techniques for Inhomogeneous Spatial Point Processes Intensity and Conditional Intensity Estimation (`arXiv:2305.13470v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jean-François Coeurjolly, Ismaïla Ba, and Achmad Choiruddin, *"Regularization techniques for inhomogeneous (spatial) point processes intensity and conditional intensity estimation"* (`arXiv:2305.13470v1`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All line and label references below refer to the compiled source `main.tex` (`arXiv:2305.13470v1`).

### 1. Local Stability Sign Convention for the Inhomogeneous Strauss Model (`main.tex`, Section 2.3, line 251)

- **Source statement**: In Section 2.3 (line 251), the paper writes that the inhomogeneous Strauss model with $l = 1$ and $s_1(u, \mathbf{x}) = \sum_{v \in \mathbf{x}} \mathbf{1}(\|v - u\| \le R)$ satisfies the finite-range and local stability conditions `\eqref{eq:lsfr}` *"for any $\psi \in [0, 1]$ and $R < \infty$"*.
- **Note**: Under the exponential parameterization $\lambda(u, \mathbf{x}; \boldsymbol{\beta}_\lambda) = \exp\{\boldsymbol{\beta}^\top \mathbf{z}(u) + \psi s_1(u, \mathbf{x})\}$ (`\eqref{eq:model}`), positive $\psi \in (0, 1]$ gives $\lambda(u, \mathbf{x}) = \exp\{\boldsymbol{\beta}^\top \mathbf{z}(u)\} \exp\{\psi \, \#(\mathbf{x} \cap \bar{B}(u, R))\}$, which grows exponentially without bound as configurations pack arbitrarily many points into $\bar{B}(u, R)$. Thus local stability ($\lambda(u, \mathbf{x}) \le \bar{\lambda} < \infty$) fails for every $\psi > 0$. In standard spatial statistics notation (e.g., Baddeley, Rubak, and Turner, *Spatial Point Patterns*, 2015), the inhibitory Strauss interaction parameter is $\gamma = e^\psi \in [0, 1]$, corresponding to $\psi \le 0$.
- **Counterexample and formalization**:
  - `Papers.arxiv_2305_13470.strauss_not_isLocallyStable_of_pos` (`Papers/arxiv_2305_13470/Counterexamples.lean`) constructs finite point configurations $\omega_m \in \mathrm{PointConfig}(\mathbb{R}^1)$ with $m$ points in $\bar{B}(0, 1)$ and proves that for $\psi = 1 \in [0, 1]$, $R = 1$, $\mathbf{z}(u) = 0$, and $\boldsymbol{\beta} = 0$, $\lambda(0, \omega_m) = e^m$ violates `IsLocallyStable` for every $\bar{\lambda} \in \mathbb{R}$.
  - `Papers.arxiv_2305_13470.strauss_satisfiesLSFR_of_nonpos` (`Papers/arxiv_2305_13470/SpatialPointProcesses.lean`) proves `SatisfiesLSFR` under the amended hypothesis $\psi \le 0$ (assuming $\boldsymbol{\beta}^\top \mathbf{z}(u) \le M$).

### 2. Two-Sided Symmetry of the Conditional-Intensity Hessian Fluctuation Bound (`main.tex`, Section 4.2, Condition `(\mathcal{C}.4)`, `\ref{C:cov}`, lines 369–372)

- **Source statement**: Condition `(\mathcal{C}.4)` (`\ref{C:cov}`, lines 369–372) requires
  $$\sup_{\boldsymbol{\phi} \in \mathbb{R}^{p_n},\, \|\boldsymbol{\phi}\| = 1} \boldsymbol{\phi}^\top \left\{ \mathbf{H}_\lambda(\boldsymbol{\beta}_{0,\lambda}; \mathbf{X}) - \mathbf{H}_\lambda(\boldsymbol{\beta}_{0,\lambda}) \right\} \boldsymbol{\phi} = o_{\mathrm{P}}(\mu_n)$$
  without absolute values around the quadratic form.
- **Note**: In Appendix A (lines 501–505), bounding $T_{11,\lambda} = -\frac{1}{2}\frac{p_n}{\mu_n}\mathbf{k}^\top \mathbf{H}_\lambda(\boldsymbol{\beta}_{0,\lambda}; \mathbf{X})\mathbf{k}$ from above requires controlling $\boldsymbol{\phi}^\top \{\mathbf{H}_\lambda(\boldsymbol{\beta}_{0,\lambda}) - \mathbf{H}_\lambda(\boldsymbol{\beta}_{0,\lambda}; \mathbf{X})\} \boldsymbol{\phi}$ from above—that is, the *lower* tail of $\mathbf{H}_\lambda(\boldsymbol{\beta}_{0,\lambda}; \mathbf{X}) - \mathbf{H}_\lambda(\boldsymbol{\beta}_{0,\lambda})$. Without absolute values, a downward collapse $\mathbf{H}_\lambda(\boldsymbol{\beta}_{0,\lambda}; \mathbf{X}) = 0$ makes the one-sided supremum equal to $-\lambda_{\min}(\mathbf{H}_\lambda(\boldsymbol{\beta}_{0,\lambda})) < 0$, which trivially satisfies the one-sided $o_{\mathrm{P}}(\mu_n)$ bound while destroying positive-definite coercivity of $\mathbf{H}_\lambda(\boldsymbol{\beta}_{0,\lambda}; \mathbf{X})$.
- **Counterexample and formalization**:
  - `Papers.arxiv_2305_13470.oneSided_hessian_fluctuation_not_sufficient` (`Papers/arxiv_2305_13470/Counterexamples.lean`) exhibits $p_n = 1$, $\mu_n = n + 1$, $\mathbf{H}_\lambda(\boldsymbol{\beta}_{0,\lambda}) = \mu_n I_1$, and $\mathbf{H}_\lambda(\boldsymbol{\beta}_{0,\lambda}; \mathbf{X}) = 0$, showing that the one-sided supremum is $-\mu_n < 0$ (hence $o_{\mathrm{P}}(\mu_n)$) while $\mu_n^{-1}\boldsymbol{\phi}^\top \mathbf{H}_\lambda(\boldsymbol{\beta}_{0,\lambda}; \mathbf{X})\boldsymbol{\phi} = 0$ fails coercivity.
  - `Papers.arxiv_2305_13470.symmQuadSup` (`Papers/arxiv_2305_13470/PenalizedObjectives.lean`) and `Papers.arxiv_2305_13470.penalizedPseudoObj_oracle_consistency_and_sparsity` (`Papers/arxiv_2305_13470/MainTheorem.lean`) use the symmetric spectral-norm supremum $\sup_{\|\boldsymbol{\phi}\| = 1} |\boldsymbol{\phi}^\top \{\mathbf{H}_\lambda(\boldsymbol{\beta}_{0,\lambda}; \mathbf{X}) - \mathbf{H}_\lambda(\boldsymbol{\beta}_{0,\lambda})\} \boldsymbol{\phi}| = o_{\mathrm{P}}(\mu_n)$.

### 3. Closed-Ball Neighborhood vs. Scalar Shifts in Condition `(\mathcal{C}.6)` (`main.tex`, Section 4.2, `\ref{C:zcube}`, line 377)

- **Source statement**: Condition `(\mathcal{C}.6)` (`\ref{C:zcube}`, line 377) writes *"For any $c \in \mathbb{R}$, $\tilde{\boldsymbol{\beta}}_\bullet = \boldsymbol{\beta}_{0,\bullet} + c\sqrt{p_n / \mu_n}$"*, evaluating the cubic and cross covariate-moment integrals only along scalar shifts by multiples of the all-ones vector $\mathbf{1} \in \mathbb{R}^{p_n}$.
- **Note**: In Appendix A (lines 506 and 576), the intermediate Taylor point $\tilde{\boldsymbol{\beta}}_\bullet$ lies on the line segment between $\boldsymbol{\beta}_{0,\bullet}$ and $\boldsymbol{\beta}_{0,\bullet} + t\sqrt{p_n / \mu_n}\,\mathbf{k}$ for general unit-sphere directions $\mathbf{k}$ scaled by $K > 0$, i.e., in the closed Euclidean ball $\bar{B}(\boldsymbol{\beta}_{0,\bullet}, K\sqrt{p_n/\mu_n})$. When covariates have opposing signs across coordinates (for example, $z_{n,1}(u) = -z_{n,2}(u)$), every scalar shift $\boldsymbol{\beta}_{0,\bullet} + c\sqrt{p_n/\mu_n}\,\mathbf{1}$ is orthogonal to $\mathbf{z}_n(u)$ and leaves $\exp(\tilde{\boldsymbol{\beta}}_\bullet^\top \mathbf{z}_n(u))$ unchanged, whereas general perturbations inside $\bar{B}(\boldsymbol{\beta}_{0,\bullet}, K\sqrt{p_n/\mu_n})$ align with $\mathbf{z}_n(u)$ and amplify the exponential factor.
- **Counterexample and formalization**:
  - `Papers.arxiv_2305_13470.scalarShift_cubicInt_not_controlling_closedBall` (`Papers/arxiv_2305_13470/Counterexamples.lean`) constructs $D_n = [0, (n+1)^{-1}] \subset \mathbb{R}^1$, $p_n = 2$, $\mu_n = n + 1$, $\boldsymbol{\beta}_0 = 0$, and $\mathbf{z}_n(u) = (\mu_n^{2/3}, -\mu_n^{2/3})$, proving that the cubic moment integral equals $p_n^{3/2}\mu_n$ identically at every scalar shift $c \in \mathbb{R}$ while the closed-ball supremum `cubicIntSup` at radius $\sqrt{p_n/\mu_n}$ exceeds $C p_n^{3/2}\mu_n$ for every constant $C$ and all sufficiently large $n$.
  - `Papers.arxiv_2305_13470.cubicIntSup` and `Papers.arxiv_2305_13470.crossIntSup` (`Papers/arxiv_2305_13470/PenalizedObjectives.lean`) take the supremum over $\tilde{\boldsymbol{\beta}}_\bullet \in \bar{B}(\boldsymbol{\beta}_{0,\bullet}, K\sqrt{p_n/\mu_n})$ for every $K > 0$.

## Source & Attribution

- **Title**: *Regularization techniques for inhomogeneous (spatial) point processes intensity and conditional intensity estimation*
- **Author(s)**: Jean-François Coeurjolly, Ismaïla Ba, Achmad Choiruddin
- **Copyright**: Copyright © 2023 Jean-François Coeurjolly, Ismaïla Ba, Achmad Choiruddin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.13470 (`arXiv:2305.13470v1`); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Summary

This formalization covers all definitions, constructions, asymptotic theorems, adaptive lasso scaling results, composite information criteria, and Appendix A proofs in `main.tex` (`arXiv:2305.13470v1`):

1. **Spatial point processes & Campbell / GNZ characterizations (`SpatialPointProcesses.lean`)**:
   - $k$-th order intensity functions (`HasIntensityFun`, Campbell's theorem `\eqref{eq:Campbell}`), $k$-th order Papangelou conditional intensities (`HasPapangelouIntensity`, Georgii–Nguyen–Zessin formula `\eqref{eq:GNZ}`), signed Bochner extensions, equivalence with `SatisfiesGNZ`, and the marginal identity $\rho^{(k)}(u) = \mathbb{E}[\lambda^{(k)}(u, \mathbf{X})]$.
   - Inhomogeneous Poisson point processes (`IsInhomPoissonPointProcess`, Definition 1 `\label{def:poisson}`), canonical realization via `poissonConfigMeasure`, and verification of the product formula $\rho^{(k)}(u_1,\dots,u_k) = \lambda^{(k)}(\{u_1,\dots,u_k\}, \mathbf{X}) = \prod_i \rho(u_i)$.
   - Exponential-family intensity and Papangelou conditional intensity models (`\eqref{eq:model}`, `\eqref{eq:model2}`), finite-range and local stability properties (`HasFiniteRange`, `IsLocallyStable`, `SatisfiesLSFR`, `\eqref{eq:lsfr}`), Gibbs existence bridge, and the inhomogeneous Strauss model (`straussStat`, proved for $\psi \le 0$; see `## Formalization Notes` for $\psi > 0$).
2. **Low-dimensional inference & Berman–Turner quadrature (`LowDimInference.lean`)**:
   - Eroded observation domains $D \ominus R$ (`erodedDomain`), Poisson log-likelihood $\ell_\rho$ (`\eqref{eq:lrho}`), log-pseudolikelihood $\ell_\lambda$ (`\eqref{eq:llambda}`), score vectors $\ell^{(1)}_\bullet$, Hessian matrices $\mathbf{H}_\bullet = -\ell^{(2)}_\bullet$, global concavity, positive semidefiniteness, and unbiasedness of the score equations.
   - Berman–Turner quadrature approximation (`\eqref{eq:appx:pois}`, `\eqref{eq:appx:pseudo}`) and exact algebraic equivalence with weighted Poisson GLM quasi-likelihood (`bermanTurnerLogLik_eq_weightedPoissonQuasiLogLik`).
3. **High-dimensional $\ell^1$-penalized estimation & composite information criteria (`PenalizedObjectives.lean`, `VariationalOracle.lean`, `MainTheorem.lean`, `AdaptiveLasso.lean`)**:
   - Expected window counts $\mu_n$ (`\eqref{eq:mun}`), $\ell^1$-regularized objectives $Q_\bullet(\boldsymbol{\beta}; \mathbf{X})$ (`\eqref{eq:Qbullet}`), composite Bayesian and extended regularized information criteria (`cBIC`, `cERIC`, effective degrees of freedom `effectiveDOF`), the Poisson score covariance identity $\mathbf{V}_\rho = \mathbf{H}_\rho$, and the reduction $d_\rho(\tau) = p$.
   - Theorem 2 and Appendix A: $\sqrt{p_n/\mu_n}$-consistency (`penalizedPoissonObj_consistency`, `penalizedPseudoObj_consistency`, including unregularized MLE and standard lasso) and oracle support recovery $\mathrm{P}(\hat{\boldsymbol{\beta}}_{1,\bullet} = 0) \to 1$ (`penalizedPoissonObj_sparsity`, `penalizedPseudoObj_sparsity`) under amended Conditions `(\mathcal{C}.4)` and `(\mathcal{C}.6)` (see `## Formalization Notes`).
   - Adaptive lasso weights $\tau_{n,j} = \tau_n / |(\check{\boldsymbol{\beta}}_\bullet)_j|^\gamma$ and verification of Condition `(\mathcal{C}.7)` in the power-law regime $\tau_n = \mu_n^{-\alpha}$ with $1/2 < \alpha < 1/4 + 3\gamma/8$ ($\gamma > 2/3$).
4. **Intended-domain non-vacuity & source discrepancy counterexamples (`Witnesses.lean`, `PseudoWitness.lean`, `Counterexamples.lean`)**:
   - Concrete constructions (`exists_inhomPoisson_penalizedPoissonObj_witness`, `exists_lsfr_penalizedPseudoObj_witness`) on `PointConfig (EuclideanSpace ℝ (Fin 1))` jointly satisfying all hypotheses and conclusions of Theorem 2 for both `Q_\rho` and `Q_\lambda`.
   - Compiling counterexamples (`Counterexamples.lean`) for the three statement discrepancies documented in `## Formalization Notes`.

*Note on empirical figures and R software remarks*: Informative data/illustrative figures (`fig:int`, `fig:bei`, whose image files are absent from the arXiv TeX source bundle), informal model-taxonomy prose (`tab:models`), and R package implementation notes (`spatstat`, `glmnet`, `ncvreg`) are non-theorem exposition and are not formalized.

## Module Map

| Module | Description |
|:--- |:--- |
| `Papers/arxiv_2305_13470/` | Umbrella export importing all formalized modules. |
| `Papers/arxiv_2305_13470/RegularizedCalculus.lean` | Dependently-typed stochastic order (`O_P` / `o_P`), concave sphere-domination and $\ell^1$-KKT sparsity, and integral-exponential calculus. |
| `Papers/arxiv_2305_13470/SpatialPointProcesses.lean` | Campbell/GNZ equations, Poisson point processes, exponential-family models, `LSFR`, Gibbs existence bridge, and Strauss model. |
| `Papers/arxiv_2305_13470/LowDimInference.lean` | Eroded domains, log-(pseudo)likelihoods, score unbiasedness, Hessians, and Berman–Turner weighted Poisson GLM equivalence. |
| `Papers/arxiv_2305_13470/PenalizedObjectives.lean` | Expected counts `\mu_n`, penalized objectives `Q_\bullet`, penalty extrema, uniform moment suprema, `cBIC`, and `cERIC`. |
| `Papers/arxiv_2305_13470/VariationalOracle.lean` | Shared sphere-domination consistency and coordinate-wise KKT sparsity variational engine. |
| `Papers/arxiv_2305_13470/MainTheorem.lean` | Theorem 2 consistency and oracle sparsity for `Q_\rho` and `Q_\lambda`. |
| `Papers/arxiv_2305_13470/AdaptiveLasso.lean` | Adaptive lasso tuning-weight scaling and power-law regime (`\gamma > 2/3`). |
| `Papers/arxiv_2305_13470/Witnesses.lean` | Intended-domain non-vacuity witness on `PointConfig (EuclideanSpace ℝ (Fin 1))` for `Q_\rho`. |
| `Papers/arxiv_2305_13470/PseudoWitness.lean` | Intended-domain non-vacuity witness on `PointConfig (EuclideanSpace ℝ (Fin 1))` for `Q_\lambda`. |
| `Papers/arxiv_2305_13470/Counterexamples.lean` | Compiling counterexamples to the three source discrepancies in `## Formalization Notes`. |
