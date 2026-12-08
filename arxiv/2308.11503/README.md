# Multi-level Neural Networks for Accurate Solutions of Boundary-Value Problems (`arXiv:2308.11503`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical foundations, network architectures, multi-level residual
telescoping and convergence analysis, Extreme Learning Machine (ELM) least-squares amplitude
normalization, and analytical benchmark boundary-value problems from Ziad Aldirany, Régis
Cottereau, Marc Laforest, and Serge Prudhomme, *Multi-level Neural Networks for Accurate Solutions
of Boundary-Value Problems* (`arXiv:2308.11503`), verified under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Multi-level Neural Networks for Accurate Solutions of Boundary-Value Problems*
- **Author(s)**: Ziad Aldirany, Régis Cottereau, Marc Laforest, Serge Prudhomme
- **Copyright**: Copyright © 2023 Ziad Aldirany, Régis Cottereau, Marc Laforest, Serge Prudhomme (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.11503 (`arXiv:2308.11503v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Coverage

This formalization covers all analytical definitions, equations, network architectures, parameter
counts, multi-level residual and error identities, convergence estimates, ELM least-squares
normalization properties, and exact benchmark boundary-value problem solutions in `arXiv:2308.11503`
under standard Lean axioms:

- **Feedforward & Fourier-feature architectures (`Section 2.1`, `Section 2.2`, `Section 3.2`)**:
  exact scalar parameter-count formulas for standard FNNs (Eq. (1), `eqn:FNN`), strong-BC trial
  networks (Eq. (5), `eqn:FNN_g`), scalar Fourier-feature networks (Eq. (10), `eqn:FNN_hf1`), and
  multi-output sine-Fourier networks (Eq. (12), `eqn:FNN_hf2`); $C^\infty$ smoothness of `Real.tanh`
  realizations; boundary vanishing of product sine features (Eq. (11), `eq:gamma_g`) on
  $\partial(0, \ell)^d$ under geometric wave numbers $\omega_m = 2^m \pi / \ell$; inhomogeneous
  Dirichlet boundary lifts; and second-derivative frequency amplification
  $\frac{d^2}{dx^2}\sin(\omega x) = -\omega^2 \sin(\omega x)$.
- **Multi-level residual-correction scheme (`Section 2.2`, `Section 4`)**:
  single-step unscaled and $\mu$-scaled error BVP equations, cumulative scaling products
  $\prod_{j=0}^i \mu_j$, recursive level residuals $R_i$, multi-level approximation
  $\tilde{u}^{(L)} = \sum_{i=0}^L (\prod_{j=0}^i \mu_j)^{-1} \tilde{u}_i$, preservation of
  boundary conditions, the fundamental telescoping identity
  $R(\tilde{u}^{(L)}) = (\prod_{j=0}^L \mu_j)^{-1} R_L$, exact level-$L$ solution and error
  representations under $\ker A \cap \ker B = \{0\}$, geometric decay of residuals and solution
  errors under per-level relative residual reduction and operator stability, inhomogeneous
  boundary-lift extensions, and continuous $L^2(\Omega)$ PINN loss scaling identities
  (Eq. (4) `eq:losspinn`, Eq. (6) `eq:losspinn_strong_R`, Eq. (20) `eq:losspinn_strong_Ri`).
- **Extreme Learning Machine (ELM) amplitude normalization (`Section 3.1`, `Section 4`)**:
  output-layer linear least-squares minimization in both continuous $L^2(\Omega)$ (Gram normal
  equations, quadratic perturbation identity, uniqueness under positive-definite Gram matrix) and
  discrete collocation (`Matrix.IsLeastSquaresSol`, normal equations, and minimum-norm
  pseudoinverse weights), linear homogeneity under source rescaling $f \mapsto c f$, unit-amplitude
  normalization $\mu = \|v\|^{-1}$, and strict invariance of normalized level sources under positive
  rescaling.
- **Analytical benchmark BVPs (`Section 2.3`, `Section 3.1`–`3.2`, `Section 4`, `Section 5.1`–`5.4`)**:
  exact solutions, $C^\infty$ regularity, pointwise PDE/ODE verification, classical $C^2$ uniqueness
  proofs, boundary quotient singularity asymptotics $\lim_{x \to 0} u(x)/(x(1-x)) = k\pi - 1$,
  boundary-layer slope bounds $\partial_x u(1) < 1 - \varepsilon^{-1}$, inhomogeneous boundary-lift
  decompositions, and architecture parameter-count verifications for the 1D Poisson problems
  (`Examples 1–4`, `Table 1`), 1D convection-diffusion boundary-layer problems (`Tables 2–3`), 1D
  Helmholtz problem with $\kappa = \sqrt{9200}$ (`Table 4`), and 2D Poisson problem on $(0, 1)^2$
  (`Table 5`).

Empirical training curves produced by PyTorch Adam and L-BFGS numerical runs (loss histories and
floating-point error plots in Figures 2–17) are numerical experiment outputs rather than formal
theorems and are outside the scope of formal proof.

## Module Map

- [`Papers/arxiv_2308_11503/`](Papers/arxiv_2308_11503/): Root umbrella importing all five
  formalization modules.
- [`Papers/arxiv_2308_11503/FourierNetworks.lean`](Papers/arxiv_2308_11503/FourierNetworks.lean): Feedforward network
  templates, parameter counts, Fourier and sine feature maps, boundary vanishing on boxes, and
  frequency amplification.
- [`Papers/arxiv_2308_11503/MultiLevelPINN.lean`](Papers/arxiv_2308_11503/MultiLevelPINN.lean): Linear BVP residuals,
  single-step error equations, multi-level telescoping and convergence theorems, continuous PINN
  losses, and unit-square $C^2$ instantiation.
- [`Papers/arxiv_2308_11503/ELMNormalization.lean`](Papers/arxiv_2308_11503/ELMNormalization.lean): ELM output-layer
  linear least squares, Gram normal equations, collocation pseudoinverse bridge, and
  scale-independent amplitude normalization.
- [`Papers/arxiv_2308_11503/PoissonExamples.lean`](Papers/arxiv_2308_11503/PoissonExamples.lean): 1D and 2D Poisson
  benchmark BVPs, $C^2$ uniqueness, loss scaling, boundary quotient limit, and architecture
  parameter counts (`Examples 1–4`, `Table 1`, `Table 5`).
- [`Papers/arxiv_2308_11503/BoundaryLayerAndHelmholtz.lean`](Papers/arxiv_2308_11503/BoundaryLayerAndHelmholtz.lean): 1D
  convection-diffusion boundary-layer BVP (`Tables 2–3`) and 1D Helmholtz BVP with boundary lift
  (`Table 4`).

## Formalization Notes

None.
