# Oscillatory Behaviour of the RBF-FD Approximation Accuracy under Increasing Stencil Size

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the analytical problem formulation, cubic polyharmonic spline (PHS)
radial-basis-function-generated finite-difference (RBF-FD) discretization, sparse Dirichlet
collocation error equations, and signed-count error indicator from `arXiv:2303.02252v3`.

## Source & Attribution

- **Title**: *Oscillatory behaviour of the RBF-FD approximation accuracy under increasing stencil size*
- **Author(s)**: Andrej Kolar-Požun, Mitja Jančič, Miha Rot, Gregor Kosec
- **Copyright**: Copyright © 2023 Andrej Kolar-Požun, Mitja Jančič, Miha Rot, Gregor Kosec (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.02252v3 (`arXiv:2303.02252v3`); DOI: https://doi.org/10.1007/978-3-031-36027-5_40; In conference proceedings, *Computational Science – ICCS 2023*, Lecture Notes in Computer Science, vol. 14074, pages 515–522.
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All formalized definitions and theorems are proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with no custom axioms, open-conjecture hypotheses, or external
megatheorems.

**Scope boundary for empirical experiments**: `arXiv:2303.02252v3` is a computational-science
conference study investigating numerical error oscillations as the nearest-neighbour stencil size
$n$ varies on scattered discretizations of a planar disk, noting in Section 4 that rigorous
theoretical explanations of the observed stencil-size oscillations remain future work. This
formalization covers all analytical, geometric, linear-algebraic, and error-indicator constructs
and mathematical relationships stated in the paper:

1. **Planar disk domain and analytical Dirichlet-Poisson benchmark (Section 2, Equation `(1)`, and
   Section 3 two-region split)**:
   - The closed disk $\Omega = \{\mathbf{x} \in \mathbb{R}^2 : \|\mathbf{x} - (0.5, 0.5)\| \le 0.5\}$
     in `EuclideanSpace ℝ (Fin 2)`, its topological interior $\mathring{\Omega}$ and boundary
     $\partial\Omega$, convexity, compactness, and the radial partition into the interior core
     $\|\mathbf{x} - (0.5, 0.5)\| \le 0.4$ and near-boundary annulus $\|\mathbf{x} - (0.5, 0.5)\| > 0.4$.
   - Smoothness ($C^\infty$), exact Euclidean Laplacian identity
     $\Delta(\sin(\pi x)\sin(\pi y)) = -2\pi^2\sin(\pi x)\sin(\pi y)$ on $\mathbb{R}^2$, interior
     positivity and extremum bounds on $\Omega$, and classical Dirichlet uniqueness on $\Omega$.
2. **$n$-nearest-neighbour stencils and cubic PHS ($m = 3$) RBF-FD discretization (Sections 1–3)**:
   - Nearest-neighbour stencil selection (`IsNearestNeighbourStencil`), unconditional existence for
     $n \le |\kappa|$, center self-membership, uniqueness under a strict radial gap, monotonicity of
     stencil radius in $n$, and two-region stencil-size assignment (`regionStencilSize`).
   - Radial cubic PHS ($\phi(r) = r^3$) augmented with bivariate polynomials of total degree at
     most $m = 3$: saddle-point invertibility iff cubic polynomial unisolvency ($n \ge 10$), exact
     Laplacian reproduction on $\Pi_3(\mathbb{R}^2)$, zero row-sum, sparse global Dirichlet
     collocation matrix and right-hand side with row-sparsity bounds, and $O(h^2)$ local
     truncation consistency under stencil scaling $h \to 0^+$ with convergence exponent $p = 2$
     independent of stencil size $n$ and proportionality constant determined by the normalized
     stencil geometry.
3. **Pointwise/maximum/average errors, global collocation coupling, and the signed-count indicator
   $\delta N^\pm$ (Sections 2–3, Equation `(8)`)**:
   - Interior discretization node set and count $N_{\mathrm{int}}$, signed pointwise Poisson and
     Laplacian errors $e_{\mathrm{poiss}}^\pm$ and $e_{\mathrm{lap}}^\pm$, maximum and average
     absolute interior errors $e^{\mathrm{max}}$ and $e^{\mathrm{avg}}$, attainment and norm
     equivalence inequalities, and the global sparse collocation error equation
     $A e_{\mathrm{poiss}}^\pm = -\mathbf{1}_{\mathring{\Omega}} e_{\mathrm{lap}}^\pm$ with
     inverse $\ell_1$-stability bounds.
   - The normalized signed-count indicator
     $\delta N^\pm = \frac{1}{N_{\mathrm{int}}}(|\{e^\pm > 0\}| - |\{e^\pm < 0\}|)$, its exact
     representation as the interior mean of `Real.sign`, $[-1, 1]$ bounds, quantitative
     sign-cancellation inequality, sharp characterizations of the constant-sign regimes
     $\delta N^\pm = 1$, $\delta N^\pm = -1$, and $|\delta N^\pm| = 1$, and mixed-sign root
     characterizations when $\delta N^\pm = 0$ (or $|\delta N^\pm| < 1$ without zeros).
   - A concrete 15-node scattered discretization inside $\Omega$ (`diskBenchmarkNodes`) inhabiting
     all domain regions, whose 10-point triangular core is the unique $n = 10$ nearest-neighbour
     stencil of its center node and has an invertible cubic PHS ($r^3, m = 3$) saddle-point matrix.

Empirical C++ simulation sweeps at spacing $h = 0.01$ generated via the external advancing-front
discretization repository and plotted in `FiguresPaper/*.png` (such as the empirically observed
local error extrema at $n = 17, 28, 46, \dots$ and SparseLU versus BiCGSTAB solver comparisons in
Section 3) are numerical experiments outside deductive formalization scope.

## Module Structure & Source Mapping

| Module | Paper Sections | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv-2303.02252/Discretization.lean` | Sections 1–3 (Equation `(1)`, domain, stencils, cubic PHS RBF-FD, $O(h^2)$ scaling) | `poissonCenter`, `poissonDisk`, `nearBoundaryRegion`, `interiorCoreRegion`, `analyticSolution`, `poissonForcing`, `laplacian_analyticSolution`, `eqOn_poissonDisk_analyticSolution_of_dirichlet`, `IsNearestNeighbourStencil`, `exists_isNearestNeighbourStencil`, `stencilRadius`, `regionStencilSize`, `cubicPhsStencilWeights`, `discreteCubicPhsLaplacian`, `poissonCollocationMatrix`, `poissonCollocationRhs`, `abs_cubicPhsLaplacian_sub_laplacian_le`, `exists_cubicPhsLaplacian_analyticSolution_error_le_sq` |
| `Papers/arxiv-2303.02252/ErrorIndicator.lean` | Sections 2–3 (Equation `(8)`, error norms, global coupling, $\delta N^\pm$, 15-node disk benchmark) | `interiorNodes`, `numInteriorNodes`, `signedPoissonError`, `signedLaplacianError`, `maxInteriorError`, `avgInteriorError`, `maxPoissonError`, `avgPoissonError`, `maxLaplacianError`, `avgLaplacianError`, `poissonCollocationMatrix_mulVec_signedPoissonError`, `maxPoissonError_le_of_isUnit`, `signedCountIndicator`, `deltaNPoiss`, `deltaNLap`, `signedCountIndicator_eq_avg_sign`, `abs_signedCountIndicator_le_one`, `signedCountIndicator_eq_one_iff`, `signedCountIndicator_eq_neg_one_iff`, `exists_pos_and_neg_of_signedCountIndicator_eq_zero`, `diskBenchmarkNodes`, `isNearestNeighbourStencil_benchmarkCenterStencil`, `isUnit_cubicPhsSaddleMatrix_benchmarkCenterStencil` |
| `Papers/arxiv_2303_02252/` | Umbrella | Re-exports `Discretization` and `ErrorIndicator` |
