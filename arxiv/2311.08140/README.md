# `arxiv-2311.08140`: On the Existence of Extreme Coherent Distributions with No Atoms

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

> Stanisław Cichomski and Adam Osękowski, *On the existence of extreme coherent distributions with no atoms*, Journal of Theoretical Probability **37** (2024), 2171–2181 (`arXiv:2311.08140`).

## Source & Attribution

- **Title**: *On the existence of extreme coherent distributions with no atoms*
- **Author(s)**: Stanisław Cichomski, Adam Osękowski
- **Copyright**: Copyright © 2023 Stanisław Cichomski, Adam Osękowski (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.08140 (`arXiv:2311.08140v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

For $n \ge 1$, an $n$-variate random vector $(X_1, \dots, X_n)$ on a probability space $(\Omega, \mathcal{F}, \mathbb{P})$ is *coherent* if there exist an event $E \in \mathcal{F}$ and sub-$\sigma$-algebras $\mathcal{G}_1, \dots, \mathcal{G}_n \subseteq \mathcal{F}$ such that $X_i = \mathbb{P}(E \mid \mathcal{G}_i)$ almost surely for each $i$. Writing $\mathcal{C} = \mathcal{C}_2$ for the convex, weak$^*$-compact set of bivariate coherent probability distributions on $[0, 1]^2$, Cichomski and Osękowski construct for every $r \in (0, 1)$ an atomless coherent probability measure $m_r = \mu_r + \nu_r$ supported on the union of the main diagonal segment $\Delta_r = \{(x, x) : x \in [0, r]\}$ and the graph $\Gamma_r = \{(x, t_r(x)) : x \in [0, r]\}$ of the rescaled full tent map $t_r(x) = 2 \min\{x, r - x\}$, and prove using the ergodicity of $t_r$ with respect to the uniform measure $\mathcal{U}(r)$ that $m_r \in \mathrm{ext}(\mathcal{C})$.

## Module Architecture

- `Papers/arxiv_2311_08140/`: top-level umbrella module exporting all six modules below.
- `Papers/arxiv_2311_08140/TentErgodic.lean`: uniform interval measures $\mathcal{U}(s)$ (`Dynamics.uniformIccMeasure`), rescaled tent map $t_r$ (`Dynamics.rescaledTentMap`, `Dynamics.rescaledTentMapIcc`), scaling conjugacy `Dynamics.scaleIccHomeomorph`, irrational orbit injectivity, invariance and ergodicity characterizations (Definition 2.3), ergodicity of $\mathcal{U}(1)$ under $T_2$ (Proposition 2.3) and of $\mathcal{U}(r)$ under $t_r$ (Corollary 2.1), and uniqueness/proportionality of absolutely continuous invariant measures (Remark 3.1).
- `Papers/arxiv_2311_08140/Coherent.lean`: multivariate and bivariate coherent random vectors and laws $\mathcal{C}_n, \mathcal{C}$ (Eq. 1.1), representation cone $\mathcal{R}$ (`ProbabilityTheory.coherentRepSet`, Definition 2.1), representation characterization of $\mathcal{C}$ (Proposition 2.1), unique and minimal representations (Definition 2.2), extreme-point characterization of $\mathrm{ext}(\mathcal{C})$ (Theorem 2.1), convexity, and Prokhorov weak$^*$ compactness and closedness (`ProbabilityTheory.coherentProbMeasures`).
- `Papers/arxiv_2311_08140/Construction.lean`: normalization constant $c_r = -\log(1 - r)$ (Eq. 1.4), sets $\Delta_r$ and $\Gamma_r$, component measures $\mu_r$ and $\nu_r$ (Eqs. 1.2–1.3), probability and atomlessness instances for $m_r = \mu_r + \nu_r$, exact topological supports, uncountability and zero 2D Lebesgue measure of $\mathrm{supp}(m_r)$, marginal identities (Eq. 2.1), small-$s$ quadratic bound, and diagonal/tent-graph concentration lemmas.
- `Papers/arxiv_2311_08140/Uniqueness.lean`: Proposition 2.2 ($(\mu_r, \nu_r) \in \mathcal{R}$ and $m_r \in \mathcal{C}$), Jordan decomposition bounds $\delta_- \le \nu_r$ and $\delta_+ \le \mu_r$ (Proposition 3.1), $t_r$-invariance of $\alpha_- \cdot \delta_-^x$ (Proposition 3.2), and Section 3 uniqueness (`ProbabilityTheory.isUniqueCoherentRep_coherentTentMeasure`).
- `Papers/arxiv_2311_08140/Minimality.lean`: Section 4 dominated support inclusions, Radon–Nikodym positive-weight marginal cancellation (Eq. 4.4), ergodic proportionality of $\tilde{\nu}^x$ (Eq. 4.6), and minimality (`ProbabilityTheory.isMinimalCoherentRep_coherentTentMeasure`).
- `Papers/arxiv_2311_08140/ExtremePoint.lean`: Theorem 1.1 (`ProbabilityTheory.coherentTentMeasure_mem_extremePoints`), existence of non-atomic extreme coherent distributions with uncountable Lebesgue-null support (`ProbabilityTheory.exists_extremePoint_coherentDistributions_noAtoms_uncountable_support`), finite $N$-step cobweb conditional probabilities (Eqs. 2.2–2.3), concrete $r = 1 / 2$ benchmark witness, and atomic vs non-extremal mixture contrast witnesses.

## Source Note

A minor typographical slip in explanatory prose at `Ergodicity.tex` line 120 ($\pi^x(A) = \mu(A \times [0, 1])$ where $\pi(A \times [0, 1])$ is intended) requires no hypothesis repair.
