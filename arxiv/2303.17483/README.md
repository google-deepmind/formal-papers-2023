# On the Absence and Non-Uniqueness of Classical Solutions of Mixed Problems for the Telegraph Equation with a Nonlinear Potential

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of V. I. Korzyuk and J. V. Rudzko, *"On the Absence and Non-Uniqueness of Classical Solutions of Mixed Problems for the Telegraph Equation with a Nonlinear Potential"* (`arXiv:2303.17483v1`).

## Formalization Notes

The notes below record three mathematical discrepancies identified in the compiled LaTeX source `main.tex` of V. I. Korzyuk and J. V. Rudzko, *"On the Absence and Non-Uniqueness of Classical Solutions of Mixed Problems for the Telegraph Equation with a Nonlinear Potential"* (`arXiv:2303.17483v1`), together with their repairs and compiling Lean 4 counterexamples in `Papers.arxiv_2303_17483`.

---

### 1. Missing Second Derivative in the Corner Matching Condition (Section 3, Assertion 1)

- **Source location**: `main.tex`, Section 3, Assertion 1 (lines 135–140).
- **Printed statement**: For the first mixed problem ($B = I$), Assertion 1 states that if the matching conditions
  $$
  \mu(0) = \varphi(0), \qquad \mu'(0) = \psi(0), \qquad
  \mu''(0) = \frac{1}{2}\big(f(0, 0, \varphi(0)) + f(0, 0, \mu(0))\big) + F(0, 0) + a^2 \varphi(0)
  $$
  fail, then no classical solution on $\overline{Q}$ exists.
- **Note**: Evaluating the telegraph equation $(\partial_t^2 - a^2 \partial_x^2) u - f(t, x, u) = F(t, x)$ at the corner $(0, 0)$ yields $\partial_t^2 u(0, 0) = \mu''(0)$ and $\partial_x^2 u(0, 0) = \varphi''(0)$, so the final term must be $a^2 \varphi''(0)$ rather than $a^2 \varphi(0)$ (additionally assuming continuity of $F$ and $f$ at $(0, 0)$ within $\overline{Q}$ so the PDE limit to $(0, 0)$ holds).
- **Counterexample and formalization**:
  - `Papers.arxiv_2303_17483.assertion1_counterexample` (`Papers/arxiv_2303_17483/MatchingConditions.lean`) constructs the $C^\infty(\overline{Q})$ classical solution $u(t, x) = t^2 + x^2$ for $a = 1$, $f \equiv 0$, $F \equiv 0$, $\varphi(x) = x^2$, $\psi \equiv 0$, $\mu(t) = t^2$, for which $\mu''(0) = 2 \neq 0 = a^2 \varphi(0)$.
  - `Papers.arxiv_2303_17483.assertion1_repaired` proves the nonexistence theorem with the corrected condition $\mu''(0) = \frac{1}{2}(f(0, 0, \varphi(0)) + f(0, 0, \mu(0))) + F(0, 0) + a^2 \varphi''(0)$.

---

### 2. Swapped Integrand in the Initial Energy Display (Section 4, Assertion 3)

- **Source location**: `main.tex`, Section 4, displayed energy definition (lines 166–169) vs. Assertion 3 (line 177).
- **Printed statement**: The energy functional is defined for $t \ge 0$ by
  $$
  E(t) = \int_0^\infty \left(\frac{1}{2}\Big((\partial_t u(t, x))^2 + a^2 (\partial_x u(t, x))^2\Big) + G(u(t, x))\right) dx,
  $$
  whereas line 177 writes
  $$
  E(0) = \int_0^\infty \left(\frac{1}{2}\Big((\varphi'(x))^2 + a^2 (\psi(x))^2\Big) + G(\varphi(x))\right) dx < 0.
  $$
- **Note**: Substituting $u(0, x) = \varphi(x)$ and $\partial_t u(0, x) = \psi(x)$ into $E(t)$ at $t = 0$ produces $(\psi(x))^2 + a^2 (\varphi'(x))^2$; the coefficients $1$ and $a^2$ on $(\psi(x))^2$ and $(\varphi'(x))^2$ are transposed in line 177. When $a \neq 1$, the two integrals disagree and can have opposite signs.
- **Counterexample and formalization**:
  - `Papers.arxiv_2303_17483.paperInitialEnergy_ne_telegraphEnergy_zero` (`Papers/arxiv_2303_17483/EnergyCounterexample.lean`) exhibits compactly supported $C^2([0, \infty))$ data with $a = 10$ and $g(z) = -z^3$ for which the printed expression (`paperInitialEnergy`) is strictly negative while the true initial energy $E(0)$ (`telegraphInitialEnergy`) is strictly positive.
  - `Papers.arxiv_2303_17483.telegraphInitialEnergy` and `Papers.arxiv_2303_17483.assertion3_repaired` use the consistent integrand $\frac{1}{2}((\psi(x))^2 + a^2 (\varphi'(x))^2) + G(\varphi(x))$.

---

### 3. Omitted Lower Bound $\lambda > 2$ in Levine's Concavity Condition (Section 4, Assertion 3)

- **Source location**: `main.tex`, Section 4, Assertion 3 (lines 171–179).
- **Printed statement**: Assertion 3 states that under Condition 1, if for *some* constant $\lambda$ the inequality $z g(z) \le \lambda G(z)$ holds for all $z \in \mathbb{R}$ and $E(0) < 0$, then the mixed problem (1)–(3) has no classical solution on $\overline{Q}$.
- **Note**: Levine's concavity method requires $\lambda > 2$ (specifically, $r = (\lambda + 2)/4 > 1$ so that $M(t)^{1-r}$ is concave and blows up in finite time). For $\lambda = 2$ and $g(z) = -z$ ($G(z) = -z^2/2$), we have $z g(z) = -z^2 = 2 G(z)$ for all $z \in \mathbb{R}$, and the equation becomes the linear Klein–Gordon equation $(\partial_t^2 - a^2 \partial_x^2) u - u = 0$, which admits global classical solutions on $\overline{Q}$ for arbitrary smooth compactly supported data even when $E(0) < 0$.
- **Counterexample and formalization**:
  - `Papers.arxiv_2303_17483.assertion3_missing_lambda_counterexample` (`Papers/arxiv_2303_17483/EnergyCounterexample.lean`) takes $a = 1$, $\lambda = 2$, $g(z) = -z$, $B = I$, $\psi \equiv 0$, and an explicit compactly supported $C^2([0, \infty))$ profile $\varphi$ with $E(0) < 0$, and constructs a global $C^2(\overline{Q})$ classical solution via the Riemann–Hadamard Bessel kernel `riemannSol` (`Papers/arxiv_2303_17483/RiemannKernel.lean`).
  - `Papers.arxiv_2303_17483.assertion3_repaired` (`Papers/arxiv_2303_17483/EnergyBlowup.lean`) adds the hypothesis `2 < lam` and proves nonexistence of global classical solutions on $\overline{Q}$.

## Source & Attribution

- **Title**: *On the Absence and Non-Uniqueness of Classical Solutions of Mixed Problems for the Telegraph Equation with a Nonlinear Potential*
- **Author(s)**: V. I. Korzyuk, J. V. Rudzko
- **Copyright**: Copyright © 2023 V. I. Korzyuk, J. V. Rudzko (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.17483v1 (`arXiv:2303.17483v1`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

All results in `Papers.arxiv_2303_17483` are proved completely **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero additional axioms or `sorry` placeholders.

The paper investigates classical $C^2(\overline{Q})$ solutions on the first quadrant $Q = (0, \infty) \times (0, \infty)$, $\overline{Q} = [0, \infty) \times [0, \infty)$, to the semilinear telegraph equation
$$
(\partial_t^2 - a^2 \partial_x^2) u(t, x) - f(t, x, u(t, x)) = F(t, x), \qquad (t, x) \in Q,
$$
subject to initial conditions $u(0, x) = \varphi(x)$, $\partial_t u(0, x) = \psi(x)$ ($x \ge 0$) and either Dirichlet ($B = I$) or Neumann ($B = \partial_x$) boundary condition $B[u](t, 0) = \mu(t)$ ($t \ge 0$):

1. **Corner matching conditions (Section 3)**: Necessity of the compatibility conditions at $(0, 0)$ for the first and second mixed problems (`assertion1_repaired`, `assertion2`), repairing a typographical `+ a^2 \varphi(0)` to `+ a^2 \varphi''(0)` in Assertion 1.
2. **Blow-up for negative initial energy (Section 4)**: Finite speed of propagation (`eq_zero_of_isClassicalMixedSol_ge_add_mul`), energy conservation (`telegraphEnergy_eq_initial`), and Levine's concavity blow-up argument (`assertion3_repaired`), repairing the omitted lower bound $\lambda > 2$ and the swapped initial energy integrand in Assertion 3.
3. **Non-uniqueness for Hölder potentials (Section 5)**: For $f(t, x, z) = z^\alpha$ ($0 < \alpha < 1$) and homogeneous Neumann data, construction of the trivial solution $u \equiv 0$, the self-similar solution $u_p(t, x) = \beta t^\gamma$, and the continuum of glued solutions $u_{p;s}$ ($s > 0$) (`infinite_isClassicalMixedSol_holder`).

See `## Formalization Notes` for detailed statements, mathematical repairs, and compiling Lean 4 counterexamples for the three source discrepancies.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2303_17483/` | Top-level umbrella exporting all submodules in `Papers.arxiv_2303_17483`. |
| `Papers/arxiv_2303_17483/Defs.lean` | First quadrant `Q`, closure `Q̄`, quadrant partial derivatives, `BoundaryOp`, `IsClassicalMixedSol`, `Condition1`, `potentialPrimitive`, and `telegraphEnergy`. |
| `Papers/arxiv_2303_17483/QuadrantCalculus.lean` | Interior Fréchet derivative identifications, Schwarz–Clairaut symmetry on `Q`, and moving-endpoint interval integral differentiation. |
| `Papers/arxiv_2303_17483/MatchingConditions.lean` | Section 3 corner matching conditions and nonexistence results (`firstMixed_matching_conditions_of_sol`, `assertion1_repaired`, `assertion1_counterexample`, `assertion2`). |
| `Papers/arxiv_2303_17483/FiniteSpeed.lean` | Section 4 finite speed of propagation via characteristic-cone energy estimates and Grönwall's inequality (`eq_zero_of_isClassicalMixedSol_ge_add_mul`). |
| `Papers/arxiv_2303_17483/EnergyConservation.lean` | Section 4 conservation of total energy `E(t) = E(0)` along classical solutions under Condition 1 (`telegraphEnergy_eq_initial`). |
| `Papers/arxiv_2303_17483/LevineConcavity.lean` | Section 4 half-line integral truncation, spatial integration by parts, and Levine's concavity differential inequality (`levine_concavity_contradiction`). |
| `Papers/arxiv_2303_17483/EnergyBlowup.lean` | Section 4 nonexistence of global classical solutions under negative initial energy (`assertion3_repaired`) and joint non-vacuity witness (`exists_condition1_negative_energy_witness`). |
| `Papers/arxiv_2303_17483/RiemannKernel.lean` | Bessel–Clifford Riemann kernel `₀F₁(; 1; τ / 4)` and explicit global `C²(Q̄)` Klein–Gordon solver `riemannSol`. |
| `Papers/arxiv_2303_17483/EnergyCounterexample.lean` | Compiling counterexamples verifying the `λ > 2` threshold (`assertion3_missing_lambda_counterexample`) and initial energy integrand (`paperInitialEnergy_ne_telegraphEnergy_zero`). |
| `Papers/arxiv_2303_17483/Nonuniqueness.lean` | Section 5 Hölder potential setup, power-law solution `particularSol`, and infinite glued family `gluedSol` (`infinite_isClassicalMixedSol_holder`). |

## Source Correspondence

| Source (`main.tex`) | Lean Declaration(s) (`Papers.arxiv_2303_17483`) |
|:--- |:--- |
| Section 2, Eqs. (1)–(3) (Mixed problems on $\overline{Q}$) | `openQuadrant`, `closedQuadrant`, `BoundaryOp`, `IsClassicalMixedSol` |
| Section 3, Assertion 1 (Dirichlet matching conditions) | `firstMixed_matching_conditions_of_sol`, `assertion1_repaired`, `assertion1_counterexample` |
| Section 3, Assertion 2 (Neumann matching conditions) | `secondMixed_matching_conditions_of_sol`, `assertion2` |
| Section 4, Condition 1 & Energy $E(t)$ | `HasCompactSupportOnNonneg`, `Condition1`, `potentialPrimitive`, `telegraphEnergy`, `telegraphInitialEnergy` |
| Section 4, Assertion 3 (Blow-up for $E(0) < 0$) | `eq_zero_of_isClassicalMixedSol_ge_add_mul`, `telegraphEnergy_eq_initial`, `assertion3_repaired`, `exists_condition1_negative_energy_witness` |
| Section 5, Eqs. (4)–(7) & $u_{p;s}$ (Non-uniqueness) | `holderPotential`, `zero_isClassicalMixedSol_holder`, `ansatzBeta`, `ansatzGamma`, `particularSol_isClassicalMixedSol`, `gluedSol_isClassicalMixedSol`, `infinite_isClassicalMixedSol_holder` |
