# Formalization of `arXiv:2308.11293v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of the mathematical definitions, cross-covariation formulas, and modified Yule-Walker parameter-estimation equations from Prashant Giri, Aleksandra Grzesiek, Wojciech Żuławiński, S. Sundar, and Agnieszka Wyłomańska, *The modified Yule-Walker method for multidimensional infinite-variance periodic autoregressive model of order 1* (`arXiv:2308.11293v2`).

## Source & Attribution

- **Title**: *The modified Yule-Walker method for multidimensional infinite-variance periodic autoregressive model of order 1*
- **Author(s)**: Prashant Giri, Aleksandra Grzesiek, Wojciech Żuławiński, S. Sundar, Agnieszka Wyłomańska
- **Copyright**: Copyright © 2023 Prashant Giri, Aleksandra Grzesiek, Wojciech Żuławiński, S. Sundar, Agnieszka Wyłomańska (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.11293 (`arXiv:2308.11293v2`); DOI: https://doi.org/10.1007/s42952-022-00191-3; Journal of the Korean Statistical Society 52 (2023), 462-493
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Content

All formalizations are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) using shared multivariate symmetric $\alpha$-stable ($S\alpha S$) and covariation foundations in `PaperLib.Probability.MultivariateStable`:

- **Section 2 (`PaperLib.Probability.MultivariateStable.{Basic,Covariation,CovariationProperties}`)**:
  - Characteristic function $\Phi_\alpha(\boldsymbol{\theta}) = \exp\bigl(-\int_{S_m} |\langle \boldsymbol{\theta}, \mathbf{s}\rangle|^\alpha \, \Gamma(\mathrm{d}s)\bigr)$ of multivariate $S\alpha S$ random vectors with $0 < \alpha \le 2$ and symmetric finite spectral measure $\Gamma$, one-dimensional projections, fractional moment thresholds, and finite symmetric Dirac spectral realizations.
  - Spectral covariation, empirical scale power $\sigma_Y^\alpha$, covariation $\mathrm{CV}(X, Y)$, normalized covariation, and covariation norm $\|X\|_\alpha = \mathrm{CV}(X, X)^{1/\alpha}$ for $1 < \alpha \le 2$; three-way equivalence between spectral, directional-derivative, and fractional-moment ($1 \le q < \alpha$) representations; left linearity, right signed-power homogeneity, Gaussian reduction $2\mathrm{CV}(X, Y) = \mathrm{Cov}(X, Y)$ at $\alpha = 2$, spectral independence criteria, right additivity under independence, non-symmetry and zero-covariation-without-independence counterexamples, seminorm properties, and Hölder inequality.
- **Section 3 (`Papers.arxiv_2308_11293.Model` and `Papers.arxiv_2308_11293.CrossCovariation`)**:
  - Definitions of one-dimensional and multidimensional $S\alpha S$ `PAR(p)` and `PAR(1)` models with period $T \in \mathbb{N}$ (Definitions 1–2) and period-$1$ reduction to constant-coefficient `AR(p)` / `VAR(p)` models (Remark 1).
  - Causal moving-average solution $\mathbf{X}(t) = \sum_{j=0}^{\infty} g(t, t-j+1)\mathbf{Z}(t-j)$ for $1 < \alpha \le 2$ under entrywise absolute transition summability $\sum_{j=0}^{\infty} |g_{rl}(t, t-j+1)| < \infty$, $L^1$ convergence of partial sums, uniqueness among $L^1$-bounded solutions, period-block contraction criterion, and diagonal coefficient specialization ($|P_r| < 1$).
  - General cross-covariation series formulas for $\mathrm{CV}(X_r(s), X_l(t))$ when $s \ge t$ and $s \le t$ (Lemma 1 and Appendix A), closed-form diagonal cross-covariation formulas (Lemma 2), and simultaneous $T$-period shift invariance.
- **Section 2.2, Section 4 & Appendix B (`Papers.arxiv_2308_11293.YuleWalker`)**:
  - Stationary empirical normalized auto-covariation $\widehat{\mathrm{NCV}}(h)$, normalized cross-covariation $\widehat{\mathrm{NCV}}_{i,j}(h)$, and spectral covariation estimator $\widehat{\mathrm{CV}}(X_1, X_2)$.
  - Past-measurability and independence of $\mathbf{Z}(nT+v)$ from $\mathbf{X}(nT+v-1)$ for the causal solution, yielding the population modified Yule-Walker matrix equation $\mathbf{NCV}^v(1) = \mathbf{\Theta}(v)\mathbf{NCV}^{(v-1)}(0)$ and its closed-form inversion $\mathbf{\Theta}(v) = \mathbf{NCV}^v(1)\bigl(\mathbf{NCV}^{(v-1)}(0)\bigr)^{-1}$ when $\mathbf{NCV}^{(v-1)}(0)$ is invertible.
  - Periodic subsample normalized covariation matrices $\widehat{\mathbf{NCV}}^v(h)$, Y-W-CV and Y-W-T matrix estimators, and the transpose-system equivalence $X A = B \iff A^\top X^\top = B^\top$ underlying `SOLUTION_1` (Algorithm 1 in Appendix B) for consistent linear systems.
- **Boundary of Formalized Scope**:
  - Sections 5–6 and Appendices C–D present Monte Carlo simulations (boxplots and empirical confidence-interval plots) and an empirical study of hourly electricity prices and volumes in the Swedish SE2 Nord Pool market; those numerical experiments and empirical figures do not state mathematical theorems, though concrete parameter choices from Section 5 (Model 1 and diagonal periodic systems) are instantiated as constructive witnesses in `Model.lean` and `YuleWalker.lean`.

## Module Map

- `Papers/arxiv_2308_11293/`: Top-level umbrella module exporting `Model`, `CrossCovariation`, and `YuleWalker`.
- `Papers/arxiv_2308_11293/Model.lean`: Periodic autoregressive model definitions, period-$1$ reduction, causal moving-average solution, uniqueness, period-block stability, diagonal specialization, and Model 1 concrete witness.
- `Papers/arxiv_2308_11293/CrossCovariation.lean`: Finite-sum spectral covariation identity, general causal `PAR(1)` cross-covariation series (Lemma 1), diagonal closed-form cross-covariation formulas (Lemma 2), and periodicity invariance.
- `Papers/arxiv_2308_11293/YuleWalker.lean`: Empirical covariation estimators, population modified Yule-Walker matrix equation, periodic subsample estimators, Y-W-CV / Y-W-T estimators, transpose linear-system solver equivalence, and non-degenerate Yule-Walker witness.

## Formalization Notes

- **Explicit Stability, Summability, and Nondegeneracy Hypotheses**:
  - In the source manuscript (`arXiv:2308.11293v2`), the causal moving-average representation (Eq. (19)) is stated for $1 < \alpha < 2$, and Lemma 1 and Lemma 2 assume $r \neq l$ with implicit coordinate nondegeneracy so that the moment-based covariation formula (Eq. (4)) is well-defined.
  - In `CrossCovariation.lean`, `covariation_par1CausalSolution_coord_ge` and `covariation_par1CausalSolution_coord_le` (Lemma 1), as well as `covariation_par1CausalSolution_diagonal_ge` and `covariation_par1CausalSolution_diagonal_le` (Lemma 2), make explicit the standing hypotheses `1 < α` (covering $1 < \alpha \le 2$), `IsAbsSummableTransition Θ` (Eq. (21)), and coordinate scale nondegeneracy `0 < par1CoordScalePow α Γ Θ t l`, while generalizing $r \neq l$ to arbitrary `r, l : Fin m`. The periodicity result `covariation_par1CausalSolution_diagonal_add_period` does not require the positivity hypothesis `0 < par1CoordScalePow α Γ Θ t l`.
  - In `Model.lean` and `YuleWalker.lean`, positive period (`0 < T`) is stated explicitly wherever periodic indexing or period-block products are formed, empirical normalized covariation theorems carry explicit non-zero denominator hypotheses, and matrix-inversion forms of the modified Yule-Walker equations carry explicit invertibility (`IsUnit`) hypotheses on $\mathbf{NCV}^{(v-1)}(0)$, $\widehat{\mathbf{NCV}}^{(v-1)}(0)$, and $\widehat{\mathbf{CV}}^{(v-1)}(0)$.
- **$L^1$-Bounded Uniqueness of the Causal Solution**:
  - The manuscript characterizes $\mathbf{X}(t) = \sum_{j=0}^{\infty} g(t, t - j + 1)\mathbf{Z}(t - j)$ in Eq. (19) as the bounded solution in the space of symmetric $\alpha$-stable random variables with $1 < \alpha < 2$ under the covariation norm $\|X\|_\alpha = \mathrm{CV}(X, X)^{1/\alpha}$.
  - In `Model.lean`, `par1CausalSolution_unique_of_L1_bdd` formalizes uniqueness among $L^1$-bounded solutions (solutions whose coordinates have uniformly bounded $L^1$ norms across $t \in \mathbb{Z}$) for $1 < \alpha \le 2$ under `IsAbsSummableTransition Θ`, established via $L^1$ partial-sum convergence, a.s. series convergence, and dominated convergence.
