# Modelling, Analysis and Numerical Simulation of a Spring-Rods System with Unilateral Constraints

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Anna Ochal, Wiktor Prządka, Mircea Sofonea, and Domingo A. Tarzia,
*Modelling, Analysis and Numerical Simulation of a Spring-Rods System with Unilateral Constraints*
(`arXiv:2309.04365v1`, 2023), verified under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`).

## Formalization Notes

1. **Section 2, Theorem 2 (`main.tex` lines 341–366)**:
   - **Note**: Theorem 2 asserts that under assumptions `(2.2)`–`(2.6)` and `(2.9)`–`(2.14)`, the unique solutions `u_n` of the penalized problems `(2.7)` (with right-hand sides `f_n \in X`) converge strongly in `X` to the unique solution `u^*` of Problem `\mathcal{Q}^*` (`(2.8)`, with right-hand side `f \in X`), omitting the strong convergence hypothesis `f_n \to f` in `X` required in the Sofonea–Tarzia convergence theorem.
   - **Counterexample and formalization**: Taking `X = \mathbb{R}`, `K = K^* = \mathbb{R}`, `A = \mathrm{id}`, `j = 0`, `G = 2I - P_{K^*} - P_K = 0`, `\lambda_n = 1 / (n + 1) \to 0`, `f = 0`, and constant `f_n = 1` satisfies all listed assumptions `(2.2)`–`(2.6)` and `(2.9)`–`(2.14)`, yet `u_n = 1` does not converge to `u^* = 0` (`Papers.arxiv_2309_04365.not_tendsto_penalized_of_const_force_offset`, wrapping `Variational.Quasivariational.not_tendsto_penalized_of_const_force_offset`). Including `f_n \to f` in `X` restores strong convergence `u_n \to u^*` (`Variational.Quasivariational.existsUnique_and_tendsto_isQuasivariationalSol_penalized`).

2. **Section 4, Equation `(4.7)`, and Proof of Theorem 4 (`main.tex` lines 623–625, 731–738, and Section 6 line 1095)**:
   - **Note**: In the proof of Theorem 4, the product elasticity operator `A : V \to V` (`(4.11)`) is stated to satisfy `(Au - Av, u - v)_V \ge (m_1 + m_2)\|u - v\|_V^2` for all `u, v \in V`, and equation `(4.7)` states the smallness condition as `m_1 + m_2 > 2 L_p L`.
   - **Counterexample and formalization**: Because `\|u - v\|_V^2 = \|u_1 - v_1\|_{V_1}^2 + \|u_2 - v_2\|_{V_2}^2` and `m_1, m_2 > 0`, the sum `m_1 \|u_1 - v_1\|_{V_1}^2 + m_2 \|u_2 - v_2\|_{V_2}^2` is bounded below by `\min\{m_1, m_2\}\|u - v\|_V^2` and is strictly less than `(m_1 + m_2)\|u - v\|_V^2` whenever `u \ne v`. For `a = -2`, `l = 1`, `b = 2`, `\mathcal{F}_1(x, r) = \mathcal{F}_2(x, r) = r` (`m_1 = m_2 = 1`), `u = (x \mapsto x + 2, 0)`, and `v = 0`, we have `(Au - Av, u - v)_V = \|u - v\|_V^2 < 2\|u - v\|_V^2` (`Papers.arxiv_2309_04365.not_stronglyMonotone_elasticityOp_add`). Replacing `m_1 + m_2` by `\min\{m_1, m_2\}` gives the sharp coercivity bound `Papers.arxiv_2309_04365.stronglyMonotone_elasticityOp` and smallness condition `2 L_p L < \min\{m_1, m_2\}` in `Papers.arxiv_2309_04365.existsUnique_isSpringRodsVariationalSol` (which for the Section 6 benchmark parameters `a = -1`, `b = 1`, `l = 0.5`, `E_1 = E_2 = 1` corresponds to `k_i \in (0, 1)` rather than `k_i \in (0, 2)` in `main.tex` line 1095; see `Papers.arxiv_2309_04365.benchmarkGeometry_admissible`).

3. **Section 5, Equation `(5.18)` (`main.tex` lines 988–996)**:
   - **Note**: In the mechanical interpretation of the rigid-in-extension limit problem `\mathcal{P}''_V` (`K'' = \{v \in V : 0 \le \theta(v) \le 2l\}`), equation `(5.18)` writes the unilateral contact condition at `\theta(u) = 2l` as `\sigma_1(-l) = \sigma_2(l) \le -p(\theta(u))`.
   - **Counterexample and formalization**: Since admissible test displacements `v \in K''` satisfy `\theta(v) \le 2l = \theta(u)`, we have `\theta(u) - \theta(v) \ge 0` at `\theta(u) = 2l`, so variational compatibility `(\sigma_1(-l) + p(\theta(u)))(\theta(u) - \theta(v)) \le 0` requires `\sigma_1(-l) = \sigma_2(l) \ge -p(\theta(u))` at `\theta(u) = 2l` (a tensile reaction pulling the rods inward to prevent extension beyond `2l`). For `a = -2`, `l = 1`, `b = 2`, `\mathcal{F}_1(x, r) = \mathcal{F}_2(x, r) = r`, `f_1 = 1`, `f_2 = -1`, and `p(r) = -(r - 2)`, the smooth configuration `u_1(x) = -\frac{1}{2}(x + 2)(x + 1)`, `u_2(x) = -\frac{1}{2}(2 - x)(x - 1)` satisfies `\theta(u) = 2 = 2l` and `\sigma_1(-1) = \sigma_2(1) = -1/2 \le 0 = -p(2)`, yet fails to solve `\mathcal{P}''_V` (`Papers.arxiv_2309_04365.not_isRigidExtensionVariationalSol_of_le_at_natLen`). Reversing the inequality at `\theta(u) = 2l` to `\sigma_1(-l) = \sigma_2(l) \ge -p(\theta(u))` yields `Papers.arxiv_2309_04365.isRigidExtensionVariationalSol_of_isRigidExtensionStrongContactSol`.

## Source & Attribution

- **Title**: *Modelling, Analysis and Numerical Simulation of a Spring-Rods System with Unilateral Constraints*
- **Author(s)**: Anna Ochal, Wiktor Prządka, Mircea Sofonea, Domingo A. Tarzia
- **Copyright**: Copyright © 2023 Anna Ochal, Wiktor Prządka, Mircea Sofonea, Domingo A. Tarzia (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.04365 (`arXiv:2309.04365v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers the mathematical modeling, variational formulation, well-posedness,
penalty convergence, mechanical limit interpretations, energy minimization equivalence, and
analytical benchmark equilibria of `arXiv:2309.04365v1` under standard Lean axioms:

- **Abstract Hilbert-space elliptic quasivariational inequality & penalty theory (Section 2)**:
  Formalized in reusable form in `PaperLib.Analysis.Variational.Quasivariational.Basic` and
  `PaperLib.Analysis.Variational.Quasivariational.Penalty` (`Variational.Quasivariational`
  namespace), proving
  constrained proximal resolvents, metric projections, Sofonea–Matei existence and uniqueness
  (Theorem 1), Sofonea–Tarzia strong penalty convergence (Theorem 2),
  and double-projection penalty operators (Example 3).
- **Physical model, Sobolev spaces & variational derivation (Sections 3–4)**:
  One-sided clamped Sobolev spaces `V₁ = {v₁ ∈ H¹(a, -l) : v₁(a) = 0}` and
  `V₂ = {v₂ ∈ H¹(l, b) : v₂(b) = 0}`, product Hilbert space `V = V₁ × V₂`, endpoint trace
  inequalities (`(4.1)`, `(4.2)`), Carathéodory elasticity laws (`(4.3)`,
  `(4.4)`), nonlinear spring law (`(4.5)`), strong contact Problem `𝒫`
  (`(3.1)`–`(3.7)`), and integration-by-parts derivation of variational Problem `𝒫_V`
  (`(4.19)`).
- **Unique weak solvability (Section 4)**:
  Piecewise-linear spring realization (`(4.6)`), strong monotonicity (`min {m₁, m₂}`) and
  `(M₁ + M₂)`-Lipschitz continuity of the elasticity operator, the `2 L_p L` four-point bound
  (`(4.20)`), Theorem 4, and existence and almost-everywhere uniqueness of weak
  displacement-stress solutions `(u, σ)` to Problem `𝒫`.
- **Penalty convergence & mechanical limit interpretations (Section 5)**:
  Riesz-represented spring penalty operators (`(5.2)`–`(5.4)`), penalized problems
  `𝒫_V^n` (`(5.5)`), limit constraint sets `K'`, `K''`, `K'''`
  (`(5.6)`–`(5.8)`), concrete penalty realizations (`(5.13)`, `(5.14)`, and
  `r ↦ 2l - r`), all three parts of Theorem 5, and variational derivations from the
  strong mechanical boundary laws (`(5.16)`–`(5.19)`).
- **Convex potential, variational minimization & analytical benchmarks (Section 6)**:
  Hookean linear elasticity symmetry and linearity, primitive spring potential
  `\hat{p}(r) = -\int_{2l}^r p(s)\,ds` (`(6.1)`), subgradient inequality (`(6.2)`),
  equivalence of `𝒫_V` (`(4.19)`) with a variational inequality of the second kind
  (`(6.4)`) and energy minimization Problem `\hat{𝒫}_V` (`(6.6)`), and closed-form
  analytical equilibria for the symmetric benchmark configurations (`a = -1`, `b = 1`, `l = 0.5`,
  `E₁ = E₂ = 1`). Finite-element discretization and SciPy SLSQP plots (Section 6, Figures 2–8) are
  numerical simulations rather than mathematical theorems and are not part of the formalization.

Three statement discrepancies identified in `arXiv:2309.04365v1` are documented with compiling
counterexamples and adjusted formulations in [Formalization Notes](#formalization-notes).

## Module Map

- [`Papers/arxiv_2309_04365/`](Papers/arxiv_2309_04365/): root module re-exporting the formalization.
- [`Papers/arxiv_2309_04365/Spaces.lean`](Papers/arxiv_2309_04365/Spaces.lean): rod geometry constants, pinned Hilbert Sobolev spaces `V₁`, `V₂`, product space `V`, and endpoint trace bounds.
- [`Papers/arxiv_2309_04365/ModelAndSpaces.lean`](Papers/arxiv_2309_04365/ModelAndSpaces.lean): Carathéodory elasticity and spring hypotheses, variational operators, strong Problem `𝒫`, and integration-by-parts derivation of `𝒫_V`.
- [`Papers/arxiv_2309_04365/WellPosedness.lean`](Papers/arxiv_2309_04365/WellPosedness.lean): linear elasticity and piecewise-linear spring realizations, Theorem 4, weak solvability of `𝒫`, and product-coercivity counterexample.
- [`Papers/arxiv_2309_04365/PenaltyConvergence.lean`](Papers/arxiv_2309_04365/PenaltyConvergence.lean): penalty operators, limit problems `𝒫'_V`, `𝒫''_V`, `𝒫'''_V`, Theorem 5, mechanical boundary derivations, and counterexamples.
- [`Papers/arxiv_2309_04365/VariationalMinimization.lean`](Papers/arxiv_2309_04365/VariationalMinimization.lean): primitive potential `\hat{p}`, second-kind VI and energy minimization equivalence, and closed-form analytical benchmark equilibria.
