# Numerical Methods For PDEs Over Manifolds Using Spectral Physics Informed Neural Networks

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical theory, definitions, architectures, and theorems of
`arXiv:2302.05322v3`, verified under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) with zero `sorry`s and zero custom axioms.

## Formalization Notes

All entries below refer to the compiled LaTeX source `paper-revision-for-upload.tex` of
Yuval Zelig and Shai Dekel, *Numerical Methods For PDEs Over Manifolds Using Spectral Physics
Informed Neural Networks*, `arXiv:2302.05322v3`.

### 1. Initial-condition notation in Theorem 1

- **Location**: Section 2.2, Theorem 1 (`paper-revision-for-upload.tex`, line 235).
- **Note**: The statement of Theorem 1 prints the initial condition for the heat equation as
  $u(x, t) = f(x)$, where $u(x, 0) = f(x)$ is intended (matching Section 3, line 276, and
  Section 4, line 375).
- **Formalized statement**: `Papers.arxiv_2302_05322.thm1_general_spectral_closed` and
  `Papers.arxiv_2302_05322.thm1_general_spectral_dirichlet`
  (`Papers/arxiv_2302_05322/Architecture.lean`) prove the intended initial condition
  $u(\cdot, 0) = f$ in $L^2$ via `spectralHeatOp_zero`.

### 2. Decay exponent factor in the Appendix proof of Theorem 2

- **Location**: Appendix, proof of Theorem 2 (`paper-revision-for-upload.tex`, line 1549 and lines
  1593–1596).
- **Note**: The displayed exponential-approximation bound in the Appendix proof of Theorem 2
  (line 1549) prints $|E_k(t) - e^{-2\pi^2 k^2 t}| \le \epsilon / 2$, and lines 1593–1596 apply the
  approximation estimate to $f(t) = e^{-2\pi^2 k^2 \alpha t}$. By contrast, the exact time-stepping
  operator Eq. (4) (Section 4.1, lines 492 and 517) and the triangle-inequality step immediately
  following line 1549 (line 1553) use the heat-equation eigenvalue decay factor
  $e^{-4\pi^2 k^2 \alpha t}$ corresponding to
  $\partial_{xx} \sin(2\pi k x) = -4\pi^2 k^2 \sin(2\pi k x)$.
- **Formal counterexample**: `Papers.arxiv_2302_05322.heatTimeStepOp_misprint_ne_concrete`
  (`Papers/arxiv_2302_05322/HeatTimeStepping.lean`) proves that for $\alpha = 1$, $K = 1$, $t = 1$,
  and $c = (1)$, the operator with exponent $-2\pi^2 k^2 \alpha t$ disagrees with
  `heatTimeStepOp 1 1 1 ![1] 0` ($e^{-4\pi^2}$).
- **Amended proof**: `Papers.arxiv_2302_05322.thm2_timeStepping_approx` proves Theorem 2 for the
  intended exact operator `heatTimeStepOp` with decay factor $e^{-4\pi^2 k^2 \alpha t}$ across all
  $K \ge 1$ and $0 < \epsilon < 1$.

### 3. Regularity hypothesis $r \ge 1$ in Theorem 5

- **Location**: Section 4.1, Theorem 5 (`paper-revision-for-upload.tex`, line 580; cf. Appendix
  proof, line 1665).
- **Note**: The statement of Theorem 5 writes $r \in \mathbb{N}$, whereas the Appendix proof
  explicitly assumes $r \ge 1$ and sets $K := (3/\epsilon)^{1/r}$ (line 1667). Under the convention
  $0 \in \mathbb{N}$, the truncation bound $\|u(f, \cdot, t) - u_K(\cdot, t)\|_{L^2} \le K^{-r}$
  does not decay as $K \to \infty$ when $r = 0$, and no finite cutoff $K$ uniformly approximates the
  $L^2$-unit ball of odd-sine initial data.
- **Formal counterexample**: `Papers.arxiv_2302_05322.thm4_r_zero_counterexample`
  (`Papers/arxiv_2302_05322/HeatReconstruction.lean`) shows that for every cutoff $K \in \mathbb{N}$,
  the odd-sine function $f(x) = \sin(2\pi (K + 1) x)$ has $r = 0$ Sobolev energy $\le 1$ yet
  satisfies $\|u(f, \cdot, 0) - u_K(f, \cdot, 0)\|_{L^2} > 1/2$.
- **Formalized statement**: `Papers.arxiv_2302_05322.thm4_spectral_pinn_heat_approx` (and
  `thm4_spectral_pinn_heat_approx_of_pos`) state and prove Theorem 5 for all $r \ge 1$.

### 4. Derivative order in the embedded torus Laplace–Beltrami formula

- **Location**: Section 6 (`paper-revision-for-upload.tex`, line 1130).
- **Note**: The displayed coordinate formula for $\Delta_{\mathbb{T}}$ prints the middle
  term as $-\frac{\sin\theta}{r(R + r\cos\theta)}\frac{\partial^2}{\partial\theta}$ (second-order
  derivative notation in the numerator). From the induced Riemannian metric $ds^2 = r^2 d\theta^2 +
  (R + r\cos\theta)^2 d\phi^2$ on $\mathbb{T} \subset \mathbb{R}^3$, the divergence formula
  $\frac{1}{\sqrt{\det g}} \partial_i (\sqrt{\det g}\, g^{ij} \partial_j u)$ produces a first-order
  derivative $-\frac{\sin\theta}{r(R + r\cos\theta)}\frac{\partial u}{\partial\theta}$.
- **Formal counterexample**: `Papers.arxiv_2302_05322.torusLaplacianMisprint_ne_torusLaplacian`
  (`Papers/arxiv_2302_05322/ManifoldArchitectures.lean`) proves that for every $0 < r < R$, the
  second-derivative misprint disagrees with the intrinsic torus Laplacian on $u(\theta, \phi) =
  \sin\theta$ at $(\theta, \phi) = (\pi/2, 0)$.
- **Amended formula**: `Papers.arxiv_2302_05322.torusLaplacianDiv_eq_torusLaplacian` proves that
  the divergence-form Laplace–Beltrami operator of the induced metric on $\mathbb{T}$ equals
  `torusLaplacian` with the first-order middle term $-\frac{\sin\theta}{r(R + r\cos\theta)}
  \partial_\theta u$.

## Source & Attribution

- **Title**: *Numerical Methods For PDEs Over Manifolds Using Spectral Physics Informed Neural Networks*
- **Author(s)**: Yuval Zelig, Shai Dekel
- **Copyright**: Copyright © 2023 Yuval Zelig, Shai Dekel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.05322 (`arXiv:2302.05322v3`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all mathematical definitions, architectures, lemmas, and theorems of
`arXiv:2302.05322v3` (Sections 2, 3, 4.1, 5.1, 6, and the Appendix proofs of Theorems 2, 3, and 5)
under standard Lean axioms. Empirical training experiments, TensorFlow/SPHARAPY numerical tables,
and benchmark plots (Sections 4.2, 5.2, and the empirical subsections of Section 6) are outside the
scope of formal mathematical proof.

For Theorem 1, both the closed smooth Riemannian manifold setting (compact boundaryless manifold
without an orientability assumption) and the proper open Dirichlet domain setting
($\mathrm{vol}_g(\Omega^c) > 0$) are formalized in full generality.

## Module Map

All declarations for this paper live inside `namespace Papers.arxiv_2302_05322` and are exported
by `Papers/arxiv_2302_05322/`:

| Module | Paper Sections | Key Declarations |
| --- | --- | --- |
| `Papers/arxiv_2302_05322/Architecture.lean` | Sections 2.1, 2.2 (Theorem 1), 3 (Figure 1) | `evolutionPDEResidual`, `mlpLayerStep`, `pinnAggregatedLoss`, `spectralHeatOp`, `thm1_general_spectral_closed`, `thm1_general_spectral_dirichlet`, `SpectralPINNArchitecture`, `exactSpectralHeatArchitecture` |
| `Papers/arxiv_2302_05322/HeatTimeStepping.lean` | Section 4.1 (Eq. (4), Theorem 2) & Appendix | `heatTimeStepOp`, `heatTimeStepRealizedBlock`, `thm2_timeStepping_approx`, `contDiff_thm2_network`, `heatTimeStepOp_misprint_ne_concrete` |
| `Papers/arxiv_2302_05322/HeatReconstruction.lean` | Section 4.1 (Theorem 3, Definition 4 for $W_2^r$, Theorem 5, losses) & Appendix | `heatReconstructOp`, `thm3_reconstruction_approx`, `IsOddSinePeriodic`, `norm_heatSolutionL2_sub_heatTruncL2_le`, `thm4_spectral_pinn_heat_approx`, `thm4_r_zero_counterexample` |
| `Papers/arxiv_2302_05322/ManifoldArchitectures.lean` | Sections 5.1 (Sphere $\mathbb{S}^2$, Figure 2) & 6 (Torus $\mathbb{T} \subset \mathbb{R}^3$) | `laplaceBeltrami_unitSphereTwo_eq_sphereCoordLaplacian`, `sphereComplexHarmonic`, `sphereRealHarmonic`, `laplaceBeltrami_unitSphereTwo_eigenfunction`, `SphereSpectralPINN`, `torusLaplacian`, `torusLaplacianDiv_eq_torusLaplacian`, `TorusSpectralPINN` |

## Supporting Mathematical Library Modules

General, paper-independent analytical and geometric prerequisites used by the proofs are organized
in reusable `PaperLib/` modules:

- `PaperLib/NumericalAnalysis/NeuralNetwork/TanhApproximation.lean` — `tanh` MLP polynomial and
  nonzero-parameter algebra.
- `PaperLib/NumericalAnalysis/NeuralNetwork/TanhFunctionApprox.lean` — analytic `tanh` MLP
  approximation of products, exponentials, and trigonometric modes.
- `PaperLib/Geometry/Riemannian/ClosedEigenbasis.lean` — oriented closed-manifold
  Laplace–Beltrami eigenbases and Weyl counting functions.
- `PaperLib/Geometry/Riemannian/OrientationCoverL2.lean` &
  `PaperLib/Geometry/Riemannian/OrientationCoverEigenbasis.lean` — unoriented closed-manifold
  Laplace–Beltrami eigenbases via the orientation double cover.
- `PaperLib/Geometry/Riemannian/DirichletEigenbasis.lean` &
  `PaperLib/Geometry/Riemannian/DirichletDomainMonotonicity.lean` — Rellich–Kondrachov
  compactness, Poincaré coercivity, Dirichlet eigenbases, and domain monotonicity on open domains.
