# Particle Swarm Optimization-Based Co-State Initialization for Low-Thrust Minimum-Fuel Trajectory Optimization

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical formulation, optimal control analysis, variational
state-transition and saltation calculus, and particle swarm optimization (PSO) stationary-point
theory from Hecht and Botta (`arXiv:2302.04128`, 2023-02-08), verified in Lean with standard
axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Particle Swarm Optimization-Based Co-State Initialization for Low-Thrust Minimum-Fuel Trajectory Optimization*
- **Author(s)**: Grant R. Hecht, Eleonora M. Botta
- **Copyright**: Copyright © 2023 Grant R. Hecht, Eleonora M. Botta (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.04128 (`arXiv:2302.04128v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All analytical definitions and theorems in Sections 2–4 of `arXiv:2302.04128` are formalized
and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`):

- Synodic Circular Restricted Three-Body Problem (CR3BP) equations of motion, effective
  pseudopotential, spatial and velocity Jacobians, $C^\infty$ smoothness off the primary bodies,
  and conservation of the ballistic Jacobi integral.
- Indirect Pontryagin optimal control formulation with energy-to-fuel homotopy continuation
  ($\epsilon \in [0, 1]$), exact costate differential equations $-(\partial H / \partial
  \mathbf{x})^T$, Lawden's primer-vector thrust direction and unique Hamiltonian minimization,
  switching function $S$ and its 14D gradient, optimal throttling law $u^*$, transversality
  nonnegativity of $\lambda_m$, and $C^\infty$ smoothness of the 14D state-costate ODE on each
  throttling regime.
- Single-shooting two-point boundary-value problem (TPBVP), quadratic continuation schedule
  $\epsilon_j = (j^2 - 1) / (N^2 - 1)$ ($N = 25$), variational state-transition matrix (STM)
  differential equation, Liouville–Jacobi unit-determinant conservation ($\det \boldsymbol{\Phi} =
  1$), implicit-function derivation of the unimodular rank-one saltation jump matrix
  $\boldsymbol{\Psi}(t_n)$, multi-jump STM products, and extraction of the 7-by-7 shooting
  Jacobian.
- Weighted quadratic PSO residual objective $J_{\mathrm{PSO}} = \mathbf{e}^T \mathbf{W}
  \mathbf{e}$ ($\mathbf{W} = \mathrm{diag}(10,10,10,1,1,1,1)$), tight norm equivalence with the
  $\ell_\infty$ convergence criterion $\|\mathbf{e}(t_f)\|_\infty < 10^{-10}$, the stationary-point
  rank-deficiency dichotomy ($2 J^T \mathbf{W}\mathbf{e} = 0 \implies \mathbf{e} = 0$ or
  $\mathrm{rank}(J) < 7$ with $\mathbf{W}\mathbf{e} \in \ker J^T$), absence of a Newton step at
  nonzero stationary points, and bounded Hilbert-projected PSO trajectories over the co-state
  search box.
- Earth–Moon physical constants (Table 1), Scenario 1 (GTO to $L_1$ halo orbit) and Scenario 2
  ($L_2$ halo orbit to $L_1$ halo orbit) specifications and Tables 3 and 5 extremal co-states with
  regular-domain memberships, plus exact Lean witnesses (a $C^\infty$ rank-6 stationary witness,
  a 2-particle Hilbert-projected PSO descent trace, and a concrete CR3BP 14D ODE saltation/STM/
  shooting witness).

The numerical floating-point experiments in Section 4 — adaptive Runge–Kutta 9(8) integrations,
trust-region nonlinear solves (`NLsolve.jl`), wall-clock timing tables, and 100-trial stochastic
PSO convergence statistics — are computational simulations outside Lean's exact symbolic scope;
their reported parameters and co-state vectors are encoded in `CR3BP.lean` and `Scenarios.lean`.

## Module Mapping

| Module | Paper Section(s) | Main Contents |
|:--- |:--- |:--- |
| [`Papers/arxiv_2302_04128/`](Papers/arxiv_2302_04128/) | Sections 1–4 | Public umbrella exporting all five formalization modules. |
| [`CR3BP.lean`](Papers/arxiv_2302_04128/CR3BP.lean) | §2.1 (Eqs. 2–5), §2.2 (Eqs. 11–19), §4 (Table 1) | Synodic CR3BP fields $\mathbf{g}, \mathbf{h}$, Jacobians $\mathbf{G}, \mathbf{H}$, regularity, Jacobi integral, Table 1 constants. |
| [`OptimalControl.lean`](Papers/arxiv_2302_04128/OptimalControl.lean) | §2.1–§2.2 (Eqs. 1, 6–27), §3.3 (Eq. 37) | 7D/14D state-costate packing, homotopy cost, Hamiltonian, primer vector, switching function, $u^*$, 14D ODEs. |
| [`ShootingAndSTM.lean`](Papers/arxiv_2302_04128/ShootingAndSTM.lean) | §3.2–§3.3 (Eqs. 29–30, 32–40) | Continuation law ($N = 25$), variational STM ODE, $\det \boldsymbol{\Phi} = 1$, IFT saltation jump matrix, multi-jump STM, shooting Jacobian. |
| [`PSO.lean`](Papers/arxiv_2302_04128/PSO.lean) | §2.1–§2.2 ($\epsilon = 1$), §3.2 (Eqs. 28–31), §4 (Eqs. 41–42) | Minimum-energy cost, non-dimensionalization, $J_{\mathrm{PSO}}$, $\ell_\infty$ equivalence, stationary dichotomy, Newton obstruction, Hilbert-projected PSO boxes. |
| [`Scenarios.lean`](Papers/arxiv_2302_04128/Scenarios.lean) | §4.1–§4.2 (Tables 3 & 5) | `TransferProblem`, Scenario 1 & 2 admissibility, Tables 3 & 5 co-states, rank-6 stationary witness, 2-particle PSO trace, CR3BP 14D ODE witness. |
