# Revisiting the Toda-Brumer-Duff Criterion for Order-Chaos Transition in Dynamical Systems

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of F. Sattin and L. Salasnich, *Revisiting the Toda-Brumer-Duff criterion for order-chaos transition in dynamical systems*, `arXiv:2310.01915v2` (`Physica D` 460, 134067 (2024)).

## Formalization Notes

All references below are to the compiled LaTeX source `toda5.tex` (`arXiv:2310.01915v2`).

### 1. Powers of $Q$ in the Characteristic Polynomial Coefficients (`Eq:7a`, `toda5.tex`, lines 226–233)

- **Source statement**: For the $3 \times 3$ projected variational matrix $W_{ij} = \mathbf{e}_i \cdot \hat{\mathbf{M}} \cdot \mathbf{e}_j$ ($i, j \in \{1, 2, 3\}$), `Eq:7` (`toda5.tex`, line 222) writes $\det(\hat{\mathbf{W}} - \lambda \hat{\mathbf{I}}) = -\lambda^3 + c_2 \lambda^2 + c_1 \lambda + c_0 = 0$, and `Eq:7a` (`toda5.tex`, lines 228–231) states
  $$c_1 = -\frac{\partial_{xx} V (p_y^2 + (\partial_y V)^2) + \partial_{yy} V (p_x^2 + (\partial_x V)^2) - 2 \partial_{xy} V (p_x p_y + \partial_x V \partial_y V)}{Q^3},$$
  $$c_0 = -\frac{p_x \partial_x V ((\partial_{xy} V)^2 + \partial_{yy} V - \partial_{xx} V \partial_{yy} V) + p_y \partial_y V ((\partial_{xy} V)^2 + \partial_{xx} V - \partial_{xx} V \partial_{yy} V) - \partial_{xy} V (p_y \partial_x V + p_x \partial_y V)}{Q^4},$$
  where $Q = \sqrt{(\partial_x V)^2 + (\partial_y V)^2 + p_x^2 + p_y^2}$.
- **Note**: Each basis vector $\mathbf{e}_i$ carries a factor $Q^{-1}$, so each matrix entry $W_{ij}$ has denominator $Q^2$ and numerator homogeneous of degree $2$ in $(p_x, p_y, \partial_x V, \partial_y V)$. Consequently, the trace $c_2 = \mathrm{tr}(\hat{\mathbf{W}})$, the negative sum of principal $2 \times 2$ minors $c_1 = -m_2(\hat{\mathbf{W}})$, and the determinant $c_0 = \det(\hat{\mathbf{W}})$ are all homogeneous of degree $0$ in $(p_x, p_y, \partial_x V, \partial_y V)$ and share the common denominator $Q^2$ rather than $Q^2, Q^3, Q^4$ (factors of $Q^2$ and $Q^4$ cancel between the numerators and denominators of $m_2(\hat{\mathbf{W}})$ and $\det(\hat{\mathbf{W}})$, respectively).
- **Counterexample & Lean formalization**: At the non-equilibrium phase-space point $(\partial_x V, \partial_y V, p_x, p_y) = (1, 0, 1, 0)$ with symmetric Hessian $(\partial_{xx} V, \partial_{xy} V, \partial_{yy} V) = (2, 0, 3)$ ($Q = \sqrt{2}$), the true coefficients are $c_1 = -3 \ne -3/\sqrt{2}$ and $c_0 = 3/2 \ne 3/4$; at $(\partial_x V, \partial_y V, p_x, p_y) = (0, 0, 2, 0)$ with $(3, 0, 5)$ ($Q = 2$), $-m_2(\hat{\mathbf{W}}) = -5 \ne -5/2$. Formalized in `Papers.arxiv_2310_01915.erratum_eq7a_counterexample`, `Papers.arxiv_2310_01915.erratum_eq7a_counterexample_projectedMatrixW`, `Papers.arxiv_2310_01915.charpoly_projectedMatrixW_eq`, and `Papers.arxiv_2310_01915.det_projectedMatrixW_sub_scalar` (`Papers/arxiv_2310_01915/AdaptedFrame2D.lean`).

### 2. Non-Orthogonality of Eigenvectors in the Modal Expansion (`Eq:8`, `toda5.tex`, lines 215–218)

- **Source statement**: `Eq:8` writes the solution of $\dot{\bm{\alpha}}(t) = \hat{\mathbf{W}} \bm{\alpha}(t)$ with initial condition $\bm{\alpha}(0) = \bm{\alpha}_0$ as
  $$\bm{\alpha}(t) = \sum_{i=1}^3 (\bm{\alpha}_0 \cdot \mathbf{w}^{(i)}) \exp(\lambda^{(i)} t) \mathbf{w}^{(i)},$$
  where $\mathbf{w}^{(i)}$ are the normalized right eigenvectors of $\hat{\mathbf{W}}$.
- **Note**: Because $\hat{\mathbf{W}}$ is the restriction of the non-symmetric $4 \times 4$ variational matrix $\hat{\mathbf{M}} = \begin{pmatrix} 0 & I_2 \\ -\hat{\mathbf{H}} & 0 \end{pmatrix}$ to $\mathrm{span}\{\mathbf{e}_1, \mathbf{e}_2, \mathbf{e}_3\}$, $\hat{\mathbf{W}}$ is not symmetric in general and its right eigenvectors $\{\mathbf{w}^{(1)}, \mathbf{w}^{(2)}, \mathbf{w}^{(3)}\}$ are not mutually orthogonal. Evaluating `Eq:8` at $t = 0$ yields the orthogonal projection $\sum_{i=1}^3 (\bm{\alpha}_0 \cdot \mathbf{w}^{(i)}) \mathbf{w}^{(i)}$, which differs from $\bm{\alpha}_0$; the exact modal coefficients are the dual (biorthogonal) coordinates $\chi_i = \bm{\alpha}_0 \cdot \tilde{\mathbf{w}}^{(i)}$ determined by $\bm{\alpha}_0 = \sum_{i=1}^3 \chi_i \mathbf{w}^{(i)}$.
- **Counterexample & Lean formalization**: For the harmonic-saddle potential $V(x, y) = \frac{3}{2} x^2 - \frac{5}{2} y^2$ at the regular phase-space point $(x, y, p_x, p_y) = (0, 0, 2, 0)$, $\hat{\mathbf{W}}$ has three distinct real eigenvalues $(0, \sqrt{5}, -\sqrt{5})$, and for any choice of unit right eigenvectors $\mathbf{w}^{(1)}, \mathbf{w}^{(2)}, \mathbf{w}^{(3)}$, the initial vector $\bm{\alpha}_0 = (0, 1, 0)$ satisfies $\sum_{i=1}^3 (\bm{\alpha}_0 \cdot \mathbf{w}^{(i)}) \mathbf{w}^{(i)} = (0, 1/3, 0) \ne \bm{\alpha}_0$. Formalized in `Papers.arxiv_2310_01915.erratum_eq8_nonorthogonal_counterexample` and `Papers.arxiv_2310_01915.hasDerivAt_modalExpansion2D` (`Papers/arxiv_2310_01915/ModalEvolution2D.lean`).

### 3. Real vs. Complex-Conjugate Roots of the Cubic Characteristic Polynomial (`toda5.tex`, line 235)

- **Source statement**: Following `Eq:7a`, `toda5.tex` (line 235) states that one eigenvalue $\Lambda_R$ of $\hat{\mathbf{W}}$ is purely real and "The other two eigenvalues are complex-valued, conjugated to each other: $\Lambda_I = \Lambda_{I,r} + i \Lambda_{I,i}$, $\Lambda_I^* = \Lambda_{I,r} - i \Lambda_{I,i}$."
- **Note**: Over $\mathbb{C}$, the remaining two roots of a real cubic polynomial are mutually conjugate ($\lambda_3 = \overline{\lambda_2}$), which encompasses both a non-real conjugate pair ($\Lambda_{I,i} \ne 0$) and two real roots ($\Lambda_{I,i} = 0$, not necessarily equal).
- **Counterexample & Lean formalization**: At the same regular phase-space point $(x, y, p_x, p_y) = (0, 0, 2, 0)$ for $V(x, y) = \frac{3}{2} x^2 - \frac{5}{2} y^2$, the characteristic polynomial of $\hat{\mathbf{W}}$ is $\lambda^3 - 5\lambda = \lambda(\lambda - \sqrt{5})(\lambda + \sqrt{5})$, which has three distinct real roots $0$, $\sqrt{5}$, and $-\sqrt{5}$ (so the two roots besides $\Lambda_R = 0$ are distinct real numbers rather than non-real complex conjugates). Formalized in `Papers.arxiv_2310_01915.erratum_three_real_eigenvalues_counterexample`, `Papers.arxiv_2310_01915.cubic_root_conjugate_splitting`, and `Papers.arxiv_2310_01915.hasDerivAt_complexModalVec` (`Papers/arxiv_2310_01915/ModalEvolution2D.lean`).

## Source & Attribution

- **Title**: *Revisiting the Toda-Brumer-Duff criterion for order-chaos transition in dynamical systems*
- **Author(s)**: F. Sattin, L. Salasnich
- **Copyright**: Copyright © 2023 F. Sattin, L. Salasnich (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.01915 (`arXiv:2310.01915v2`); DOI: https://doi.org/10.1016/j.physd.2024.134067; Physica D 460, 134067 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All definitions, analytical derivations, stability thresholds, integrability proofs, and source-statement repairs in `toda5.tex` (`arXiv:2310.01915v2`) are formalized in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms. Numerical Monte Carlo scatter plots and Poincaré-section point clouds in Section 3 (`fig:1`–`fig:5`) are backed by exact analytical proofs of the corresponding energy thresholds, Liouville integrability, coercivity, Hessian indefiniteness/positivity, and sublevel-set non-convexity.

Three statement discrepancies in Subsection 2.1 (`Eq:7a`, `Eq:8`, and the root-reality statement at `toda5.tex`, line 235) are documented with compiling counterexamples and exact replacements in `## Formalization Notes`.

## Module Map

- [`Papers/arxiv_2310_01915/`](Papers/arxiv_2310_01915/): Top-level umbrella re-exporting all five modules in `namespace Papers.arxiv_2310_01915`.
- [`Papers/arxiv_2310_01915/HamiltonianVariational.lean`](Papers/arxiv_2310_01915/HamiltonianVariational.lean): Separable mechanical Hamiltonians (`eq:1`), Hamilton's equations and canonical symplectic form (`Eq:2a`–`Eq:2b`), energy conservation (`Eq:5.1`), nonlinear displacement equations (`Eq:3a`–`Eq:3b`), $2N \times 2N$ Toda-Brumer-Duff variational matrix and linearization (`Eq:4`), frozen-coordinate exponential modal expansion (`Eq:mu`), and the $N = 1$ isoenergetic dimensional obstruction and pendulum false positive (Section 2).
- [`Papers/arxiv_2310_01915/AdaptedFrame2D.lean`](Papers/arxiv_2310_01915/AdaptedFrame2D.lean): Local phase-space orthonormal frame $\{\mathbf{e}_0, \mathbf{e}_1, \mathbf{e}_2, \mathbf{e}_3\}$ (`Eq:5`), energy-surface tangency (`Eq:5.11`), projected $3 \times 3$ variational matrix $\hat{\mathbf{W}}$ and reduced ODE (`Eq:5.2a`), exact characteristic polynomial coefficients (`Eq:7`–`Eq:7a`), and counterexample to the typeset $Q^3, Q^4$ denominators in `Eq:7a`.
- [`Papers/arxiv_2310_01915/ModalEvolution2D.lean`](Papers/arxiv_2310_01915/ModalEvolution2D.lean): Existence of a real eigenvalue and unit eigenvector $\mathbf{w}_R$, conjugate factorization of the cubic characteristic polynomial, corrected modal expansion (`Eq:8`) with non-orthogonality and three-real-eigenvalue counterexamples, complex-conjugate trigonometric evolution (`Eq:8a`), parallel and transverse dilatations $D_\parallel(t), D_\perp(t)$ (`eq:d1`–`eq:d3`), asymptotic dominance as $t \to +\infty$, and the amended TBD chaos criterion (`toda5.tex`, line 273).
- [`Papers/arxiv_2310_01915/HenonHeiles.lean`](Papers/arxiv_2310_01915/HenonHeiles.lean): Hénon–Heiles potential (`Eq:9`, Subsection 3.1), Hessian determinant $1 - 4(x^2 + y^2)$, exact TBD instability threshold $E = 1/12$ in the bounded central well, critical points, equilateral triangle sublevel characterization and escape threshold $E = 1/6$; anti-Hénon–Heiles potential (`Eq:10`, Subsection 3.2), coordinate separation in $x \pm y$, explicit second conserved integral in Poisson involution (`{H, I} = 0`), functional independence, exact TBD threshold $E = 1/24$, and false-positive witness at $E = 0.05$.
- [`Papers/arxiv_2310_01915/MixedBoundaryPotential.lean`](Papers/arxiv_2310_01915/MixedBoundaryPotential.lean): Mixed convex-concave potential (`Eq:11`, Subsection 3.3), integrable hyperbolic limit $a = 0$ with exponentially growing trajectories, coercivity and compactness of energy sublevel sets for $a > 0$, indefinite Hessian at $(0, 0)$ versus positive-definite Hessian at large radius for $0 < a < 1/2$, non-convexity of $\{V \le E\}$ at $a = 2 \times 10^{-4}, E = 0.5$, and nonemptiness of the $y = 0, \dot{y} < 0$ Poincaré section.
