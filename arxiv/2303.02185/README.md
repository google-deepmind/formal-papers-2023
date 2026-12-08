# Algebraic Lyapunov Functions for Homogeneous Dynamic Systems (`arXiv:2303.02185v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Hassan Abdelraouf, Eric Feron, and Jeff Shamma, *"Algebraic Lyapunov
Functions for Homogeneous Dynamic Systems"* (`arXiv:2303.02185v1`), constructing degree-`1`
homogeneous algebraic Lyapunov functions $\tau(x)$ implicitly as the unique positive root of the
homogenized polynomial $\tilde{P}(x, \tau) = 0$ associated with a star-convex invariant polynomial
sublevel set $\{x \mid P(x) \le 0\}$.

All results are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record mathematical discrepancies identified in `main.tex`
(`arXiv:2303.02185v1`), together with compiling counterexamples and adjusted formulations formalized in
`Papers/arxiv-2303.02185/Errata.lean`.

### 1. Missing Right-Hand-Side Function Application in Definition 1

- **Location**: Section 2 (*Preliminaries*), Definition 1 (`main.tex`, lines 58–61).
- **Source statement**:
  > *"For a function $f: \mathbb{R}^n \to \mathbb{R}^n$, if $\forall \lambda$ and $\forall x$ is homogeneous of degree $\nu$ if for every $\lambda$ and for every $x\in \mathbb{R}^n$ $f(\lambda x) =\lambda^{\nu+1} x$."*
- **Note**: The right-hand side of the displayed scaling equation omits $f$, writing $\lambda^{\nu + 1} x$ rather than $\lambda^{\nu + 1} f(x)$ (and the prose repeats `"if \forall \lambda and \forall x"`). Under the literal equation $f(\lambda x) = \lambda^{\nu + 1} x$, a linear system $f(x) = A x$ of degree $\nu = 0$ would be forced to satisfy $A(\lambda x) = \lambda x$ for all $\lambda, x$, i.e., $A = I$, contradicting lines 62–67 and Section 5 Eq. (8) ($A = -I_2$).
- **Counterexample & repair (`Papers/arxiv-2303.02185/Errata.lean`)**:
  - `not_literal_homogeneity_eq_one_neg_eye` proves that for the planar linear system $f(x) = -x$ (`exampleVecField`, homogeneous of degree $\nu = 0$), $\forall (\lambda : \mathbb{R})\ (x : \mathbb{R}^2),\ f(\lambda x) = \lambda^{0 + 1} x$ is false.
  - `IsPosHomogeneousField` and `IsHomogeneousField` (`Papers/arxiv-2303.02185/HomogeneousSystem.lean`) formalize the intended scaling law $f(\lambda x) = \lambda^{\nu + 1} f(x)$, verified for arbitrary linear systems in `linearVecField_satisfies_repaired_homogeneity`.

### 2. Global Gram Representation and Radial Gradient Positivity in the Proof of Proposition 1

- **Location**: Section 4 (*Contribution: Algebraic Lyapunov functions*), Proof of Proposition 1 (`main.tex`, lines 117–139).
- **Source statement**:
  Line 117 states that because the invariant set contains the origin, $P(x/c) - M_0 > 0$ and can be written globally as $z^{\mathsf{T}} Q z$ with $Q > 0$, where $z$ is the vector of monomials up to degree $p/2$. Lines 134–139 then deduce $(\nabla_y P)^{\mathsf{T}} y = 2 z^{\mathsf{T}} T Q z > 0$ for all $y \ne 0$ from $Q > 0$ and $T = \mathrm{diag}(n/2 I_{n/2+1}, (n/2-1) I_{n/2}, \dots, I_2) > 0$.
- **Discrepancies**:
  1. **Pointwise boundary positivity vs. global positive semidefiniteness**: $P(y) - M_0 > 0$ on the level set $\{y \mid P(y) = 0\}$ does not imply $P(y) - M_0 \ge 0$ globally on $\mathbb{R}^2$. In the paper's own Section 5 example $P(y_1, y_2) = (y_1 - 1)^2 + (y_2 + 1)^2 - 4$, $M_0 = P(0, 0) = -2$, so $P(1, -1) - M_0 = -2 < 0$, precluding any global representation $P(y) - M_0 = z(y)^{\mathsf{T}} Q z(y)$ with $Q \ge 0$.
  2. **Product of two symmetric positive definite matrices need not be positive definite**: For non-homogeneous polynomials of degree $2k \ge 4$, $T$ is not a scalar multiple of the identity, so $Q > 0$ and $T > 0$ do not imply $2 z(y)^{\mathsf{T}} T Q z(y) = z(y)^{\mathsf{T}} (T Q + Q T) z(y) > 0$ for all $y \ne 0$.
- **Counterexamples & repairs (`Papers/arxiv-2303.02185/Errata.lean`)**:
  - `examplePoly_sub_const_not_nonneg` verifies $P(1, -1) - P(0, 0) = -2 < 0$ for the Section 5 example polynomial `examplePoly`.
  - `exists_posDef_gram_with_radial_grad_neg` constructs an explicit symmetric positive definite matrix $Q_{\mathrm{ce}} \in \mathbb{R}^{5 \times 5}$ (`counterexampleGramMatrix2D_posDef`) and quartic polynomial $P_{\mathrm{ce}}(y_1, y_2) = y_1^4 - \frac{14}{5} y_1^3 + 2 y_1^2 + y_1^2 y_2^2 + y_2^4 + y_2^2 - 1$ satisfying $P_{\mathrm{ce}}(y) - P_{\mathrm{ce}}(0) = z(y)^{\mathsf{T}} Q_{\mathrm{ce}} z(y)$ for all $y \in \mathbb{R}^2$, yet at $y_0 = (1, 0) \ne 0$,
    $$\langle \nabla P_{\mathrm{ce}}(y_0), y_0 \rangle = 2 z(y_0)^{\mathsf{T}} T Q_{\mathrm{ce}} z(y_0) = -\frac{2}{5} < 0.$$
  - `repaired_radial_grad_pos_of_symmPart` (`inner_euclideanGrad_pos_of_symmPart_posDef`) proves $\langle \nabla P(y), y \rangle > 0$ for all $y \ne 0$ under the symmetrized condition $(T Q + Q T) > 0$ (which holds automatically in the homogeneous degree-$2k$ case $T = k I$, formalized in `inner_euclideanGrad_pos_of_homogeneous_gramQuadForm`).
  - `repaired_radial_grad_pos_of_starConvex` (`inner_euclideanGrad_self_pos_of_starConvex`) proves $\langle \nabla P(y), y \rangle > 0$ on $\{P = 0\}$ in arbitrary finite dimension directly from star-convexity of $\{P \le 0\}$ about $0$ and radial transversality $\langle \nabla P(y), y \rangle \ne 0$, avoiding any global SOS assumption in the proof of Proposition 1 (`algebraicLyapunovFun_isLyapunov_of_homogeneous`).

## Source & Attribution

- **Title**: *Algebraic Lyapunov Functions for Homogeneous Dynamic Systems*
- **Author(s)**: Hassan Abdelraouf, Eric Feron, Jeff Shamma
- **Copyright**: Copyright © 2023 Hassan Abdelraouf, Eric Feron, Jeff Shamma (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.02185 (`arXiv:2303.02185v1`); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Content

Every mathematical definition, proposition, proof construction, and worked example in
`main.tex` is formalized inside `namespace Papers.arxiv_2303_02185`:

1. **Homogeneous Systems and Linear Preliminaries (Section 2, Eqs. (1) and (2), Definition 1)**:
   Positively homogeneous (`IsPosHomogeneousField`, real degree $\nu \in \mathbb{R}$) and
   all-scalar homogeneous (`IsHomogeneousField`, integer degree $\nu \in \mathbb{N}$) autonomous
   vector fields on real normed spaces, trajectory dilation symmetry, linear time-invariant
   systems $\dot{x} = A x$ on `EuclideanSpace ℝ σ`, and the equivalence between Hurwitz stability
   and existence of a strict symmetric quadratic Lyapunov function $V(x) = x^{\mathsf{T}} P x$.
2. **Invariant Polynomial Sublevel Sets, S-Procedure, and Homogenization (Sections 3–4, Eq. (3))**:
   Polynomial sublevel sets $\{P \le 0\}$, strict boundary crossing ($\mathcal{L}_f P(x) < 0$ on
   $\{P = 0\}$), local and global forward invariance, S-procedure and Sum-of-Squares relaxations
   $U_1 (\nabla P \cdot f) + U_2 P < 0$, and the degree-$p$ homogenization
   $\tilde{P}(x, \tau) = \sum_{i=0}^p M_i(x) \tau^{p-i}$.
3. **Star-Convex Radial Root Unicity and Star-Body Geometry (Section 4)**:
   The radial root unicity condition `IsStarRadialRoot p P`, its equivalence with star-convexity of
   $\{P \le 0\}$ about the origin under $P(0) < 0$, boundedness, and radial transversality
   $\langle \nabla P(y), y \rangle \ne 0$ on $\{P = 0\}$, identification of $\{P \le 0\}$ as a
   star body (`Convex.IsStarBody`) with $\tau(x) = \rho_{\{P \le 0\}}(x)^{-1}$, linear norm
   sandwich bounds $c_1 \|x\| \le \tau(x) \le c_2 \|x\|$, and global continuity of $\tau(x)$.
4. **Bivariate Monomial Vectors and Gram-Matrix Radial Gradient Identity (Section 4, Proof of Proposition 1)**:
   The homogeneous degree-$d$ bivariate monomial vector $v_d(y)$, stacked monomial vector $z(y)$ up
   to degree $k = p/2$, degree-weight diagonal matrix
   $T = \mathrm{diag}(k I_{k+1}, (k-1) I_k, \dots, I_2) > 0$, and the Euler chain-rule identity
   $\langle \nabla P(y), y \rangle = 2 z(y)^{\mathsf{T}} T Q z(y) = z(y)^{\mathsf{T}} (T Q + Q T) z(y)$.
5. **Implicit Differentiation and Proposition 1 (Section 4, Eqs. (4), (5), and (6))**:
   Implicit differentiation of $\tilde{P}(x(t), \tau(x(t))) = 0$ along trajectories, strict
   negativity $\dot{\tau}(x) = \tau(x)^{\nu + 1} \mathcal{L}_f P(x / \tau(x)) /
   \langle \nabla P(x / \tau(x)), x / \tau(x) \rangle < 0$ for $x \ne 0$, monotone decrease,
   sublevel forward invariance, and Lyapunov and asymptotic stability of the origin.
6. **Planar Linear System Example (Section 5, Eqs. (8) and (9), Figure 1)**:
   Complete verification for $\dot{x} = -x$ on $\mathbb{R}^2$ with invariant disk
   $P(x_1, x_2) = (x_1 - 1)^2 + (x_2 + 1)^2 - 4$, homogenization
   $\tilde{P}(x_1, x_2, \tau) = -2 \tau^2 + 2 \tau (-x_1 + x_2) + (x_1^2 + x_2^2)$, closed-form
   $\tau(x_1, x_2) = (x_2 - x_1 + \sqrt{(-x_1 + x_2)^2 + 2(x_1^2 + x_2^2)}) / 2$, and level-set
   contours $\tau(x) = r \iff (x_1 - r)^2 + (x_2 + r)^2 = (2 r)^2$ for $r \in \{0.25, 0.5, 1\}$.

## Module Map

- `Papers/arxiv_2303_02185/`: Root export module importing all formalization modules below.
- `Papers/arxiv-2303.02185/HomogeneousSystem.lean`: Homogeneous vector fields, trajectory dilation
  symmetry, linear dynamical systems, and the Hurwitz–quadratic-Lyapunov equivalence.
- `Papers/arxiv-2303.02185/InvariantPolySet.lean`: Polynomial sublevel sets, strict boundary
  crossing, forward invariance, S-procedure/SOS certificates, and homogenization $\tilde{P}(x, \tau)$.
- `Papers/arxiv-2303.02185/StarRadialRoot.lean`: `IsStarRadialRoot`, star-convexity equivalence,
  `Convex.IsStarBody` radial identification, norm sandwich bounds, and continuity of $\tau(x)$.
- `Papers/arxiv-2303.02185/MonomialGram.lean`: Bivariate monomial vectors $v_d(y)$, stacked vector
  $z(y)$, weight matrix $T$, and the Euler Gram-matrix radial gradient identity.
- `Papers/arxiv-2303.02185/AlgebraicLyapunov.lean`: Implicit differentiation, trajectory derivative
  negativity, monotone decrease, and Lyapunov and asymptotic stability (Proposition 1).
- `Papers/arxiv-2303.02185/Example.lean`: Worked planar linear example, closed-form $\tau(x_1, x_2)$,
  and Figure 1 shifted circle contours.
- `Papers/arxiv-2303.02185/Errata.lean`: Compiling counterexamples and adjusted formulations for the source
  statement discrepancies documented in `## Formalization Notes`.
