# Insights from Exact Social Contagion Dynamics on Networks with Higher-Order Structures

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of István Z. Kiss, Iacopo Iacopini, Péter L. Simon, and Nicos Georgiou,
*Insights from exact social contagion dynamics on networks with higher-order structures*,
`arXiv:2309.12752v1` (<https://arxiv.org/abs/2309.12752>), verified under standard Lean axioms.

## Overview & Scope

This formalization covers all analytical definitions, exact continuous-time Markov chain (CTMC)
formulations, hydrodynamic mean-field limits, bifurcation classifications, and stability/asymptotic
results in `arXiv:2309.12752v1`:

- **Exact CTMC & Simplicial Complex Model (`Model.lean`)**: Complete simplicial $M$-complex
  (`Combinatorics.AbstractSimplicialComplex`), active simplex counting (`Fig. 1`), pairwise,
  triadic, tetrahedral, and general $M$-simplex transition rates (`Eqs. (2.1)–(2.4), (2.19)–(2.22),
  (2.30)`), Kolmogorov forward ODE system (`Eqs. (2.6)–(2.8), (2.23)`), probability mass
  conservation, and the exact matrix-exponential solution via `NormedSpace.exp`.
- **Hydrodynamic Mean-Field Limits (`Hydrodynamic.lean`)**: Exact finite-$N$ first-moment drift
  identities (`Eq. (2.9)`, `Appendix A.1–A.2`), uniform derivative-limit exchange, hydrodynamic
  mean-field ODE convergence and concentration in probability (`PMF`) for $2$-simplex, $3$-simplex,
  and general $M$-simplex contagion (`Theorems 2.1–2.3`, `Eqs. (2.15)–(2.18), (2.24)–(2.31)`), and
  a counterexample demonstrating why `Eq. (2.16)` requires $L^1$ fluctuation control rather than
  uncentered moment vanishing.
- **Non-Degenerate Hydrodynamic Limit Witnesses (`HydrodynamicWitness.lean`)**: Nonnegativity and
  normalization of the matrix-exponential birth-death CTMC semigroup on $[0, T]$, exact
  second-moment drift bounds, and strictly positive endemic-trajectory non-vacuity witnesses
  ($0 < m_I(t) < 1$) for `Theorems 2.1–2.3`.
- **$2$-Simplex Bifurcation & Stability (`BifurcationTwoSimplex.lean`)**: Complete steady-state
  classification across Regions $A, B, C, D$ (`Fig. 3`, `Eqs. (3.1)–(3.3)`), linear stability
  eigenvalues, global nonlinear basins of attraction, the critical triadic threshold $\mu_c = 2\gamma$
  (`Eqs. (3.4)–(3.5)`), the pairwise SIS limit $\mu = 0$ (`Eq. (3.6)`), and the small-$\mu$
  asymptotic expansion (`Eq. (3.7)`).
- **$3$-Simplex Bifurcation & Discriminant Geometry (`BifurcationThreeSimplex.lean`)**: Parametric
  discriminant curve $(\lambda(x), \mu(x))$ (`Eqs. (3.8)–(3.14)`), exact correction to a missing
  factor of $2$ in `Eq. (3.14)` (see `## Formalization Notes`), cusp singularity existence
  (`Eqs. (3.16)–(3.17)`), tangential property and normal orthogonality (`Propositions 3.1–3.2`,
  `Eq. (3.15)`), Vieta's formulas, and Descartes' rule of signs necessary conditions (`Eq. (3.18)`).
- **Multistability, Basins of Attraction & Asymptotics (`StabilityThreeSimplex.lean`)**: Explicit
  four-steady-state witness at $(\gamma, \lambda, \mu, \theta) = (1, 1.003, 1.81, 10)$ with
  alternating linear stability and nonlinear basins of attraction (`Fig. 6`, bottom panel), general
  stability of the largest positive steady state $x_{\max}$, and the small-$(\mu, \theta)$
  perturbative expansion with $O(1/\lambda^2)$ correction decay (`Eq. (3.19)`).

Numerical Gillespie stochastic simulations and bifurcation diagram plots (`Figs. 2, 4, 5` and the
numerical curves in `Fig. 6`) are not theorems and are outside the scope of formal proof.

## Module Map

- `Papers/arxiv_2309_12752/`: Public umbrella re-exporting all six modules.
- `Papers/arxiv_2309_12752/Model.lean`: Complete simplicial complex, transition rates, Kolmogorov
  forward equations, conservation of probability, and matrix-exponential solution.
- `Papers/arxiv_2309_12752/Hydrodynamic.lean`: Moment drift identities, uniform convergence of
  derivatives, hydrodynamic limits (`Theorems 2.1–2.3`), and `Eq. (2.16)` counterexample.
- `Papers/arxiv_2309_12752/HydrodynamicWitness.lean`: Matrix-exponential CTMC positivity on $[0, T]$,
  second-moment concentration bounds, and strictly positive non-vacuity witnesses for
  `Theorems 2.1–2.3`.
- `Papers/arxiv_2309_12752/BifurcationTwoSimplex.lean`: Regions $A$–$D$ steady states, stability,
  basins of attraction, $\mu_c = 2\gamma$, and small-$\mu$ asymptotics.
- `Papers/arxiv_2309_12752/BifurcationThreeSimplex.lean`: Parametric discriminant curve, cusp
  characterization, tangential property (`Propositions 3.1–3.2`), and Descartes' rule conditions.
- `Papers/arxiv_2309_12752/StabilityThreeSimplex.lean`: Four-state multistability witness (`Fig. 6`),
  stability of $x_{\max}$, and small-$(\mu, \theta)$ asymptotics (`Eq. (3.19)`).

## Formalization Notes

Mathematical discrepancies identified in István Z. Kiss, Iacopo Iacopini, Péter L. Simon, and
Nicos Georgiou, *Insights from exact social contagion dynamics on networks with higher-order
structures* (`arXiv:2309.12752v1`), together with machine-checked counterexamples and corrected
statements in Lean 4:

1. **Parametric Discriminant Curve Formula (`Section 3.2`, `Eq. (3.14)`, `main_arxiv.tex:474–477`, `arXiv:2309.12752v1`)**:
   - **Printed claim**: Equation `(3.14)` expresses the parametric discriminant curve $\mu(x)$ for
     double positive steady states of the $3$-simplex mean-field equation as
     $$\mu(x) = \frac{2\gamma}{(1 - x)^2} - \frac{\theta}{3}x.$$
   - **Note**: Differentiating the cubic steady-state factor
     $f(x) = (\lambda - \gamma) - \lambda x + \frac{\mu}{2}(x - x^2) + \frac{\theta}{6}(x^2 - x^3)$
     gives $f'(x) = -\lambda + \frac{\mu}{2}(1 - 2x) + \frac{\theta}{6}(2x - 3x^2)$. Eliminating
     $\lambda$ from $f(x) = 0$ and $f'(x) = 0$ yields
     $$\frac{\mu}{2}(1 - x)^2 + \frac{\theta}{3}x(1 - x)^2 = \gamma \implies \mu(x) = \frac{2\gamma}{(1 - x)^2} - \frac{2\theta}{3}x,$$
     so the printed coefficient $-\theta/3$ omits a factor of $2$. At $(\gamma, \theta, x) = (1, 10, 1/3)$,
     the printed formula gives $\mu = 9/2 - 10/9 = 61/18$ and $\lambda = 101/108$, at which
     $f(1/3) = 10/81 \neq 0$ and $f'(1/3) = 5/27 \neq 0$ (not a double root), whereas the corrected
     formula gives $\mu = 9/2 - 20/9 = 41/18$ and $\lambda = 101/108$, where $f(1/3) = f'(1/3) = 0$.
   - **Formalization**:
     - Counterexample to printed formula: `Papers.arxiv_2309_12752.printed_discriminantMu_counterexample`
       in `Papers/arxiv_2309_12752/BifurcationThreeSimplex.lean`.
     - Corrected equivalence: `Papers.arxiv_2309_12752.discriminantCurve_iff_doubleRoot` in
       `Papers/arxiv_2309_12752/BifurcationThreeSimplex.lean`.

2. **Fluctuation Hypothesis in Hydrodynamic Limit (`Section 2.1`, `Eq. (2.16)`, `Theorem 2.1`, `main_arxiv.tex:254–256`, `arXiv:2309.12752v1`; analogously `Eq. (2.25)` in `Theorem 2.2` and `Eq. (2.29)` in `Theorem 2.3`)**:
   - **Printed claim**: Equation `(2.16)` writes the vanishing-fluctuation
     hypothesis for `Theorem 2.1` in uncentered form $\lim_{N \to \infty} \sup_{t \le T} \mathbb{E}[\eta^N_t] = 0$,
     where $\eta^N_t = I^N_t / N - \mathbb{E}[I^N_t / N]$ (`Eq. (2.10)`).
   - **Note**: Because $\mathbb{E}[\eta^N_t] = 0$ holds identically for every distribution by
     linearity of expectation, uncentered moment vanishing does not prevent macroscopic variance or
     higher-moment separation. For instance, placing probability mass $1/2$ at $k = 0$ and $1/2$ at
     $k = N$ gives $\mathbb{E}[I^N_t / N] = 1/2$ and $\mathbb{E}[\eta^N_t] = 0$ for all $N \ge 1$,
     while for $(\gamma, \lambda, \mu) = (1, 2, 4)$ the exact prelimit drift converges to
     $-1/2 \neq 1/4 = F_{1,2,4}(1/2)$. Requiring $L^1$ fluctuation control
     $\mathbb{E}[|\eta^N_t|] \to 0$ uniformly on $[0, T]$ (consistent with the paper's preceding
     discussion in `Section 2.1`, `main_arxiv.tex:235–238`, which invokes $\operatorname{Var}(\eta^N_t) \to 0$
     and upgrades weak convergence of the bounded fluctuations to $\mathcal{L}^3$ convergence in
     `Eq. (2.13)`) restores `Theorems 2.1–2.3` and concentration in probability.
   - **Formalization**:
     - Counterexample to uncentered moment condition:
       `Papers.arxiv_2309_12752.theorem_2_1_uncentered_fluctuation_counterexample` in
       `Papers/arxiv_2309_12752/Hydrodynamic.lean`.
     - Corrected hydrodynamic limit theorems: `Papers.arxiv_2309_12752.twoSimplex_hydrodynamicLimit`,
       `threeSimplex_hydrodynamicLimit`, and `mSimplex_hydrodynamicLimit` in
       `Papers/arxiv_2309_12752/Hydrodynamic.lean` (with strictly positive CTMC trajectory witnesses
       in `Papers/arxiv_2309_12752/HydrodynamicWitness.lean`).

## Source & Attribution

- **Title**: *Insights from exact social contagion dynamics on networks with higher-order structures*
- **Authors**: István Z. Kiss, Iacopo Iacopini, Péter L. Simon, and Nicos Georgiou
- **Source**: `arXiv:2309.12752v1` (<https://arxiv.org/abs/2309.12752>, submitted 2023-09-22)
- **Copyright**: Copyright © 2023 the author(s).
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`),
  <https://creativecommons.org/licenses/by/4.0/> (legal code:
  <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Warranty Disclaimer**: The original material is provided without warranties of any kind
  (Section 5 of `CC BY 4.0`).
- **Adaptation Notice**: This directory and `Papers/arxiv_2309_12752/` constitute an
  AI-generated Lean 4 formalization adapted from the original preprint, translating the informal
  definitions, statements, and proofs into machine-checked Lean 4 code.
- **Non-Endorsement**: No endorsement of this adapted formalization by the original authors or
  licensors is implied.
