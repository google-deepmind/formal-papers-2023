# Zero Coordinate Shift: Whetted Automatic Differentiation for Physics-informed Operator Learning

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, algorithms, and theorems from
`arXiv:2311.00860v3`.

## Formalization Notes

None. All formalized statements in `arXiv:2311.00860v3` hold mathematically under standard
smoothness hypotheses as stated.

Two minor notational notes in the source preprint are handled directly in the formalization without
altering mathematical content:

- In Section 2.3 (Equation at `main.tex`, line 315), the evaluation
  subscript `|_{z_x=0, z_t=0}` appears as a minor typographical slip for `|_{z_x=0, z_y=0}` (matching
  lines 292 and 304). Theorem `zcs2D_exampleNonlinearPDE_collected` evaluates both shift scalars at
  `z_x = 0, z_y = 0`.
- For the higher-order PINN/loop/data-vectorisation scalar-sum identities (Section 2.2, line 199),
  differentiating the scalar sum coincides with differentiating the single collocation output for all
  derivative orders `n ≥ 1`; at `n = 0` the scalar sum adds the remaining constant terms, so
  `pinn_iteratedDeriv_eq_iteratedDeriv_sum`, `pino_loop_iteratedDeriv_eq`, and
  `pino_dataVect_iteratedDeriv_eq` explicitly carry the intended guard `1 ≤ n`.

## Source & Attribution

- **Title**: *Zero Coordinate Shift: Whetted Automatic Differentiation for Physics-informed Operator Learning*
- **Author(s)**: Kuangdai Leng, Mallikarjun Shankar, Jeyan Thiyagalingam
- **Copyright**: Copyright © 2023 Kuangdai Leng, Mallikarjun Shankar, Jeyan Thiyagalingam (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.00860 (`arXiv:2311.00860v3`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization verifies the complete mathematical theory of Zero Coordinate Shift (ZCS) under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **PINN & PINO Baselines** (`FirstOrder.lean`): PINN reverse-mode scalar-sum differentiation
  (`eq:pinn`), degeneration of PINOs to PINNs on a singleton parameter space (`[Unique ιp]`),
  function-loop (`eq:loop`), and data-vectorisation (`eq:dvec`) reverse-mode identities, including
  higher-order extensions (`1 ≤ n`).
- **First-Order ZCS & Reverse-Mode Factorization** (`FirstOrder.lean`): step-by-step symmetry and
  evaluation chain (`eq:zcs`), Fréchet derivative generalizations on arbitrary normed spaces,
  shared-increment difference-quotient limits, and arbitrary-weight reverse-mode
  factorization (`eq:zcs_a`).
- **Higher-Order & Nonlinear Product ZCS** (`HigherOrder.lean`): arbitrary-order scalar and
  multi-dimensional Fréchet ZCS factorization (`eq:high`), Appendix A proofs, vanishing second
  derivatives of `∂^n ω / ∂z^n` in dummy adjoint weights, nonlinear quadratic product identity
  (`eq:mul`), and simultaneous collection of linear and quadratic PDE terms.
- **Multi-Dimensional PDEs, Algorithm 1 & Structured-Grid Invariance** (`MultiDimPDE.lean`): 2D
  termwise and collected ZCS identities for `u_x + u_y + u_{xy} + u_x u_y + u_{xx} u_{yy}`,
  correctness and equivalence of Algorithm 1 against the loop-based Laplacian
  baseline, bridges to `TauCeti.PDE.partialDeriv` and `Δ` on `EuclideanSpace ℝ (Fin 2)`, and
  bidirectional structured-grid translation invariance including interior
  invariance and ZCS recovery for zero-padded stencils/CNNs away from near-edge pixels.
- **DeepONet & PDE Benchmarks** (`BenchmarksPDE.lean`): ZCS theorems and multi-layer `Real.tanh`
  instantiation on canonical `DeepOperator.DeepONet`, arbitrary-order `P` linear scaling PDE, reaction–diffusion, viscous Burgers, fourth-order Kirchhoff–Love
  biharmonic PDE (`TauCeti.PDE.biharmonic` bridge, ZCS fourth-order recovery, and Navier
  analytical solution), and the 2D incompressible Stokes system.

Empirical GPU memory/timing benchmarks and PDE neural-network training curves in Section 3 are
experimental software evaluations rather than mathematical theorems and are outside the scope of
formal proof, while all mathematical smoothness, PDE formulations, and analytical solutions are
verified.

## Module Map

| Module | Contents |
|:--- |:--- |
| [Papers/arxiv_2311_00860/](Papers/arxiv_2311_00860/) | Public umbrella module re-exporting all submodules |
| [Defs.lean](Papers/arxiv_2311_00860/Defs.lean) | Forward passes, scalarized ZCS root `zcsOmega`, 2D partials, Algorithm 1 defs |
| [FirstOrder.lean](Papers/arxiv_2311_00860/FirstOrder.lean) | PINN/PINO baselines, first-order ZCS (`eq:zcs`), reverse-mode factorization (`eq:zcs_a`) |
| [HigherOrder.lean](Papers/arxiv_2311_00860/HigherOrder.lean) | Scalar & Fréchet higher-order ZCS (`eq:high`), Appendix A, nonlinear product rule (`eq:mul`) |
| [MultiDimPDE.lean](Papers/arxiv_2311_00860/MultiDimPDE.lean) | 2D PDE collection, Algorithm 1 equivalence, `TauCeti.PDE` bridge, grid translation invariance |
| [BenchmarksPDE.lean](Papers/arxiv_2311_00860/BenchmarksPDE.lean) | `DeepOperator.DeepONet` ZCS witness, scaling PDE, reaction–diffusion, Burgers, Kirchhoff–Love, Stokes |
