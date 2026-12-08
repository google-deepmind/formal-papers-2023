# Singular Lagrangians and the Faddeev–Jackiw Formalism in Classical Mechanics

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Jorge Mauricio Paulin Fuentes, Carlos Manuel López Arellano, and Jaime Manuel Cabrera**, *"Singular Lagrangians and the Faddeev-Jackiw Formalism in Classical Mechanics"* (`arXiv:2311.09407v2`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms, megatheorems, or unproved hypotheses.

## Formalization Notes

The notes below record five typographical and algebraic discrepancies in the compiled source `Main.tex` of Jorge Mauricio Paulin Fuentes, Carlos Manuel López Arellano, and Jaime Manuel Cabrera, *"Singular Lagrangians and the Faddeev-Jackiw Formalism in Classical Mechanics"* (`arXiv:2311.09407v2`). Each item is paired in `namespace Papers.arxiv_2311_09407` with both the repaired mathematical statement and a compiling counterexample under positive physical parameters.

---

### 1. Section 2.1, Equation `(12)` (`Main.tex`, lines 203–216): Fourth Row of $\tilde{f}^{(1)}$

- **Source statement**: For $\Omega^{(0)}_1 = k_1(x_1 - l_1) - k_2(x_2 - l_2)$ in Eq. `(8)` (`Main.tex`, lines 180–183), the stacked $4 \times 3$ Liao–Huang consistency matrix $\tilde{f}^{(1)} = \binom{f^{(0)}_{ij}}{\partial \Omega^{(0)}_1 / \partial \xi^i}$ in Eq. `(12)` prints the fourth row $\partial \Omega^{(0)}_1 / \partial \xi^i$ as $(1, 1, 0)$.
- **Mathematical resolution**: Differentiating $\Omega^{(0)}_1(x_1, x_2, p_1) = k_1(x_1 - l_1) - k_2(x_2 - l_2)$ gives $\partial \Omega^{(0)}_1 / \partial \xi = (k_1, -k_2, 0)$. For every positive spring constant $k_2 > 0$, $-k_2 < 0 < 1$, so the fourth row differs from $(1, 1, 0)$; moreover, when $k_1 + k_2 \neq 0$, the true Liao–Huang matrix has rank $3$, whereas the displayed matrix with fourth row $(1, 1, 0)$ has rank $2$. Both matrices share the left zero mode $\tilde{v}^{(1)}_1 = (-1, 1, 0, 0)$ because its fourth entry is $0$.
- **Lean declarations (`CompoundSpringConstraint.lean`)**:
  - Amended statements: `compoundSpringLiaoHuangMatrix`, `liaoHuangMatrix_compoundSpring0`, `rank_compoundSpringLiaoHuangMatrix`, `transpose_mulVec_compoundSpringLiaoHuangMatrix_eq_zero_iff`.
  - Discrepancy & counterexample: `compoundSpringPaperEq12Matrix`, `liaoHuangMatrix_compoundSpring0_ne_paperEq12` (for all $k_2 > 0$), `liaoHuangMatrix_compoundSpring0_benchmark_ne_paperEq12` ($k_1 = 2, k_2 = 3$), `rank_compoundSpringPaperEq12Matrix`.

---

### 2. Section 2.1, Equation `(16)` (`Main.tex`, lines 245–255): Sign of Entry $(p_1, x_2)$ in $[f^{(1)}]^{-1}$

- **Source statement**: In the displayed $4 \times 4$ inverse matrix $[f^{(1)}]^{-1}$ of Eq. `(16)`, row $p_1$, column $x_2$ (zero-based index $(2, 1)$) is printed with a plus sign as $+\dfrac{k_1}{k_1 + k_2}$.
- **Mathematical resolution**: Because $f^{(1)}$ in Eq. `(15)` is skew-symmetric and nonsingular for $k_1 + k_2 \neq 0$, its inverse $[f^{(1)}]^{-1}$ is also skew-symmetric; since entry $(x_2, p_1)$ is $+\dfrac{k_1}{k_1 + k_2}$, entry $(p_1, x_2)$ must be $-\dfrac{k_1}{k_1 + k_2}$ (as used in the paper's subsequent momentum equation of motion `(19)` on line 272 via $\{p_1, x_2\}_{\mathrm{FJ}} = -\dfrac{k_1}{k_1 + k_2}$). For all $k_1 > 0$ and $k_2 > 0$, the matrix printed in Eq. `(16)` is neither skew-symmetric nor an inverse of $f^{(1)}$.
- **Lean declarations (`CompoundSpringDynamics.lean`)**:
  - Amended statements: `compoundSpringInverse1`, `faddeevJackiwBracketMatrix_compoundSpringOneForm1`, `isPoissonOperatorField_compoundSpringOneForm1`.
  - Discrepancy & counterexamples: `compoundSpringPaperEq16Matrix`, `transpose_compoundSpringPaperEq16Matrix_ne_neg`, `compoundSpringSymplectic1_mul_paperEq16_ne_one`, `transpose_compoundSpringPaperEq16Matrix_benchmark_ne_neg` ($k_1 = 2, k_2 = 3$), `compoundSpringSymplectic1_mul_paperEq16_benchmark_ne_one`.

---

### 3. Section 2.2, Equation `(29)` (`Main.tex`, lines 345–358): Sign of Entry $(\theta, \lambda)$ in $f^{(1)}$

- **Source statement**: In the extended $6 \times 6$ symplectic matrix $f^{(1)}$ of Eq. `(29)`, both row $\theta$, column $\lambda$ (entry $(2, 5)$) and row $\lambda$, column $\theta$ (entry $(5, 2)$) are printed with a minus sign as $-2kl(y\cos\theta - x\sin\theta)$.
- **Mathematical resolution**: For $a^{(1)}_5 = 2kl(x\cos\theta + y\sin\theta)$ and $\partial_\lambda a^{(1)}_2 = 0$, the exterior-curl definition $f^{(1)}_{2, 5} = \partial_\theta a^{(1)}_5 - \partial_\lambda a^{(1)}_2$ evaluates to $+2kl(y\cos\theta - x\sin\theta)$, while $f^{(1)}_{5, 2} = -2kl(y\cos\theta - x\sin\theta)$ (matching the paper's symbolic output in Appendix Figure `codefaddeev4` / `fjmcode3.pdf` and inverting to Eqs. `(30)`–`(31)`). Whenever $k \neq 0$, $l \neq 0$, and $y\cos\theta \neq x\sin\theta$, the matrix printed in Eq. `(29)` fails skew-symmetry and is not inverted by Eqs. `(30)`–`(31)`. (In addition, inline text on line 298 omits the factor $l$ on $p_x \cos\theta$ in $a^{(0)}_3$, whereas Eqs. `(22)` and `(24)` include $p_x l \cos\theta$, and Appendix screenshot `fjvars5.pdf` inputs `p2 * l * Cos[x3]` rather than `Sin[x3]`, which remains singular with determinant $0$.)
- **Lean declarations (`PendulumSpringsDynamics.lean`, `AppendixAlgorithm.lean`)**:
  - Amended statements: `pendulumSpringsSymplectic1`, `faddeevJackiwMatrix_pendulumSpringsOneForm1`, `faddeevJackiwBracketMatrix_pendulumSpringsOneForm1`.
  - Discrepancy & counterexamples: `pendulumSpringsPaperEq29Matrix`, `faddeevJackiwMatrix_pendulumSpringsOneForm1_ne_paperEq29`, `transpose_pendulumSpringsPaperEq29Matrix_ne_neg`, `pendulumSpringsPaperEq29Matrix_mul_antiDiagBlockF_ne_one`, `faddeevJackiwMatrix_pendulumSpringsOneForm1_benchmark_ne_paperEq29` ($k = 1, l = 1, x = 0, y = 1, \theta = 0$), and `pendulumSpringsScreenshotOneForm0`.

---

### 4. Section 3, Equation `(42)` (`Main.tex`, lines 467–481): Entry $(\lambda^2, p_3)$ of $f^{(1)}$

- **Source statement**: In the $8 \times 8$ extended symplectic matrix $f^{(1)}$ of Eq. `(42)`, row $p_3$, column $\lambda^2$ (entry $(4, 7)$, line 475) is $+1$, whereas row $\lambda^2$, column $p_3$ (entry $(7, 4)$, line 478) is printed as $0$.
- **Mathematical resolution**: Since $a^{(1)}_7 = \Omega^{(0)}_2 = q_1 + q_2 + q_4 + p_3$ and $a^{(1)}_4 = 0$, the curl entry $f^{(1)}_{7, 4} = \partial_{\lambda^2} a^{(1)}_4 - \partial_{p_3} \Omega^{(0)}_2 = -1$ (as printed in the top-left $8 \times 8$ block of $f^{(2)}$ in Eq. `(46)`, line 513). With $0$ at entry $(7, 4)$, the displayed matrix in Eq. `(42)` is not skew-symmetric and fails the left zero-mode relation $(v^{(1)}_1)^{\top} f^{(1)} = 0$ for the gauge generator $v^{(1)}_1 = (0, 0, 2, 0, 0, 0, 1, -2)^{\top}$ of Eq. `(52)`, whereas the true skew-symmetric $f^{(1)}$ has rank $6$ and nullspace spanned by $v^{(1)}_1$ and $v^{(1)}_2$.
- **Lean declarations (`GaugeSystemConstraints.lean`, `GaugeSystemDynamics.lean`)**:
  - Amended statements: `gaugeSystemSymplectic1`, `faddeevJackiwMatrix_gaugeSystemOneForm1`, `rank_gaugeSystemSymplectic1`, `mulVec_gaugeSystemSymplectic1_eq_zero_iff`, `transpose_mulVec_gaugeSystemSymplectic1_eq_zero_iff`.
  - Discrepancy & counterexamples: `gaugeSystemPaperEq42Matrix`, `faddeevJackiwMatrix_gaugeSystemOneForm1_ne_paperEq42`, `transpose_gaugeSystemPaperEq42Matrix_ne_neg`, `transpose_gaugeSystemPaperEq42Matrix_mulVec_gaugeMode1_ne_zero`, `vecMul_gaugeMode1_gaugeSystemPaperEq42Matrix_ne_zero`.

---

### 5. Section 3 (`Main.tex`, lines 569–573): Castellani Relation for Second-Order Gauge Invariance

- **Source statement**: Lines 569–573 state that for arbitrary time-dependent parameters $\epsilon^\alpha(t)$ ($\alpha = 1, 2$), the coordinate gauge transformations $\delta q_1 = 2\epsilon^2(t)$, $\delta q_2 = -\epsilon^2(t)$, $\delta q_3 = 2\epsilon^1(t) + \epsilon^2(t)$, $\delta q_4 = -\epsilon^2(t)$ keep the Lagrangian and the equations of motion invariant.
- **Mathematical resolution**:
  1. On the **extended first-order** $8$-variable system $\mathcal{L}^{(1)}$ of Eq. `(40)` (where $\lambda^1, \lambda^2$ transform via $\delta \lambda^1 = \epsilon^1(t)$, $\delta \lambda^2 = -2\epsilon^1(t)$ per Eq. `(53)`), both $\mathcal{L}^{(1)}$ and the first-order equation $f^{(1)}\dot{\xi}^{(1)} = \nabla V^{(1)}$ are strictly invariant for **all** independent differentiable functions $\epsilon^1, \epsilon^2 : \mathbb{R} \to \mathbb{R}$.
  2. On the **second-order** Lagrangian $L(q, \dot{q})$ of Eq. `(34)` and its second-order Euler–Lagrange equations, however, shifting $q$ by $\delta q = (2\epsilon^2, -\epsilon^2, 2\epsilon^1 + \epsilon^2, -\epsilon^2)$ produces
     \[
       L(q + \delta q, \dot{q} + \delta\dot{q}) - L(q, \dot{q})
       = 2\bigl(\epsilon^2(t) + \dot{\epsilon}^1(t)\bigr)\bigl(q_1(t) + \dot{q}_2(t) + \dot{q}_3(t)\bigr)
         + 2\bigl(\epsilon^2(t) + \dot{\epsilon}^1(t)\bigr)^2,
     \]
     so second-order Lagrangian and Euler–Lagrange invariance hold when $\epsilon^1$ and $\epsilon^2$ satisfy the Castellani–Dirac compatibility relation $\epsilon^2(t) + \dot{\epsilon}^1(t) = 0$ (linking the two first-class generators into a single arbitrary gauge function $\epsilon(t) = \epsilon^1(t)$ with $\epsilon^2(t) = -\dot{\epsilon}(t)$, as in Brown [24]). Choosing independent parameters $\epsilon^1(t) = 0$ and $\epsilon^2(t) = 1$ around the equilibrium Euler–Lagrange solution $q(t) = 0$ yields $L(q + \delta q, \dot{q} + \delta\dot{q}) = 2 \neq 0 = L(q, \dot{q})$ and violates the first Euler–Lagrange equation.
- **Lean declarations (`GaugeSystemDynamics.lean`)**:
  - Extended first-order unconditional invariance: `faddeevJackiwLagrangian_gaugeSystem1_gauge_eq`, `faddeevJackiwEOM_gaugeSystem1_gauge_iff`.
  - Second-order exact shift & Castellani invariance: `gaugeSystemLagrangian_gauge_sub`, `gaugeSystemLagrangian_gauge_eq_of_castellani`, `eulerLagrange_gaugeSystemLagrangian_gauge_iff_of_castellani`, `castellani_of_eulerLagrange_gaugeSystemLagrangian`.
  - Independent-parameter counterexample: `eulerLagrange_gaugeSystemLagrangian_zero`, `gaugeSystemLagrangian_const_eps2_eq_two`, `not_eulerLagrange_gaugeSystemLagrangian_const_eps2`.

## Source & Attribution

- **Title**: *Singular Lagrangians and the Faddeev-Jackiw Formalism in Classical Mechanics*
- **Author(s)**: Jorge Mauricio Paulin Fuentes (Jorge Paulin Fuente), Carlos Manuel López Arellano, Jaime Manuel Cabrera
- **Copyright**: Copyright © 2023 Jorge Mauricio Paulin Fuentes, Carlos Manuel López Arellano, Jaime Manuel Cabrera (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.09407 (`arXiv:2311.09407v2`); DOI: https://doi.org/10.1007/s10773-024-05626-7; Paulin-Fuentes, J.M., López Arellano, C.M. & Cabrera, J.M., *Int. J. Theor. Phys.* 63, 95 (2024).
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint (`arXiv:2311.09407v2`). Mathematical statements and proofs have been translated and formalized in Lean 4; no endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

Every mathematical definition, singular second-order Lagrangian, first-order Faddeev–Jackiw linearization, symplectic two-form matrix, zero-mode constraint extraction, Liao–Huang consistency check, Barcelos-Neto–Wotzasek symplectic extension, generalized Faddeev–Jackiw bracket, reduced equation of motion, closed-form trajectory, Montani–Wotzasek gauge transformation analysis, and symbolic matrix-construction procedure in `arXiv:2311.09407v2` (Sections 1–3 and Appendix) is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

General paper-independent foundations for finite-dimensional singular Lagrangians and the Faddeev–Jackiw formalism are developed in `PaperLib.Dynamics.Hamiltonian.FaddeevJackiw`:

- `PaperLib.Dynamics.Hamiltonian.FaddeevJackiw.Defs`: coordinate conjugate momenta, velocity Hessian matrices, singular Lagrangians, first-order Faddeev–Jackiw Lagrangians, symplectic curl matrices, generalized bracket fields, Liao–Huang consistency matrices, Barcelos-Neto–Wotzasek phase-space lifts and extended one-forms, anti-diagonal skew block matrices, and Montani–Wotzasek gauge zero modes.
- `PaperLib.Dynamics.Hamiltonian.FaddeevJackiw.Variational`: Legendre pairing, velocity Hessian symmetry, curl skew-symmetry and cyclic Bianchi closure, Euler–Lagrange and stationary-action equivalence, and symplectic potential conservation.
- `PaperLib.Dynamics.Hamiltonian.FaddeevJackiw.PoissonBracket`: skew-symmetry of nonsingular matrix inverses, bracket form of the equations of motion, and the Closed-Symplectic Inverse Jacobi Theorem establishing that the inverse of a pointwise-invertible closed skew-symmetric matrix field is a Poisson operator field.
- `PaperLib.Dynamics.Hamiltonian.FaddeevJackiw.ConstraintReduction`: zero-mode algebraic constraint extraction, Liao–Huang consistency identities, exact four-block structure of the Barcelos-Neto–Wotzasek extended symplectic matrix, Dirac-type constraint commutation, physical Hamiltonian vector-field invariance under constraint-surface potential reduction, and $2k \times 2k$ anti-diagonal skew-block inversion.
- `PaperLib.Dynamics.Hamiltonian.FaddeevJackiw.GaugeSymmetry`: gauge zero-mode algebra, Montani–Wotzasek infinitesimal Lagrangian variation up to an exact time derivative, and finite constant-matrix gauge symmetry.

## Paper Module Map (`namespace Papers.arxiv_2311_09407`)

All paper-specific definitions, theorems, and statement-discrepancy analyses reside inside `namespace Papers.arxiv_2311_09407` under `Papers/arxiv_2311_09407/`:

| Module | Source Coverage (`Main.tex`) | Mathematical Highlights |
|:--- |:--- |:--- |
| `CompoundSpringConstraint.lean` | Section 2.1, Eqs. `(1)`–`(13)` | Singular compound-spring Lagrangian, velocity Hessian degeneracy, first-order linearization and Legendre recovery, $3 \times 3$ singular matrix $f^{(0)}$ of rank $2$, Hooke force-balance constraint $\Omega^{(0)}_1 = k_1(x_1 - l_1) - k_2(x_2 - l_2)$, $2$-DOF constraint surface equivalence, and $4 \times 3$ Liao–Huang consistency termination. |
| `CompoundSpringDynamics.lean` | Section 2.1, Eqs. `(14)`–`(20)` | Extended $4 \times 4$ symplectic matrix $f^{(1)}$ ($\det = (k_1 + k_2)^2$), skew-symmetric inverse and Poisson property, generalized Faddeev–Jackiw brackets, physical equations of motion, closed-form harmonic oscillator trajectories at $\omega = \sqrt{k_1 k_2 / (m(k_1 + k_2))}$, and first-order and second-order Euler–Lagrange verification. |
| `PendulumSpringsConstraint.lean` | Section 2.2, Eqs. `(21)`–`(26)` | Singular pendulum-and-two-springs Lagrangian, momentum relation $p_\theta = l\cos\theta\,p_x + l\sin\theta\,p_y$, $5 \times 5$ singular matrix $f^{(0)}$ of rank $4$, zero mode $v^{(0)}_1(\theta) = (-l\cos\theta, -l\sin\theta, 1, 0, 0)$ extracting $\Omega^{(0)}_1 = 2kl(x\cos\theta + y\sin\theta)$, and $6 \times 5$ Liao–Huang consistency check. |
| `PendulumSpringsDynamics.lean` | Section 2.2, Eqs. `(27)`–`(31)`, `(32)`, EOM | Extended $6 \times 6$ symplectic matrix $f^{(1)}$ with $\det f^{(1)} = 4k^2 l^2 (l + x\sin\theta - y\cos\theta)^2$, anti-diagonal block inverse $\mathcal{A}(\mathcal{F})$, agreement with the trigonometric block `(31)` off coordinate axes, all nine polar-branch Faddeev–Jackiw brackets `(32)`, and all four reduced planar equations of motion. |
| `GaugeSystemConstraints.lean` | Section 3, Eqs. `(34)`–`(42)` | Brown's $4$-coordinate singular gauge Lagrangian (velocity Hessian rank $2$), first-order linearization, $6 \times 6$ singular matrix $f^{(0)}$ of rank $4$, two constraints $\Omega^{(0)}_1, \Omega^{(0)}_2$, $8 \times 6$ Liao–Huang matrix of rank $5$ with three left zero modes generating no new constraints, and rank-$6$ singularity of the $8 \times 8$ extended matrix $f^{(1)}$. |
| `GaugeSystemDynamics.lean` | Section 3, Eqs. `(43)`–`(53)` & gauge analysis | Canonical gauge-fixing conditions $\Phi_1 = q_1 - q_2$, $\Phi_2 = q_3 + p_4$, $10 \times 10$ symplectic matrix $f^{(2)}$ ($\det = 36$) and exact rational inverse, generalized brackets, reduced oscillator equations and trajectories `(51)`, Montani–Wotzasek gauge zero modes `(52)`–`(53)`, unconditional gauge invariance of the extended first-order system $\mathcal{L}^{(1)}$, and Castellani compatibility $\epsilon^2 + \dot{\epsilon}^1 = 0$ for the second-order Lagrangian `(34)`. |
| `AppendixAlgorithm.lean` | Appendix (`Main.tex` lines 598–705 & Figs.) | Piecewise triangular `faddeevJackiwOperator` and conditional-inversion `faddeevJackiwMatrixAlgorithm` / `faddeevJackiwMatrixChecked` procedures, entrywise equality with `faddeevJackiwMatrix`, and verification on both the singular 5D and extended nonsingular 6D Section 2.2 systems. |

See `## Formalization Notes` for collegial notes on five typographical and algebraic statement discrepancies in `arXiv:2311.09407v2`.
