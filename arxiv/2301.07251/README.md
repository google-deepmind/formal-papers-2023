# No Infinite Tail Beats Optimal Spatial Search (`arXiv:2301.07251`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Weichen Xie and Christino Tamon, *No Infinite Tail Beats Optimal Spatial
Search* (`arXiv:2301.07251`, Physical Review A 107, 032416, 2023). All results—including the cited
Jacobi spectral theorem of Golinskii (Theorem 2)—are proved unconditionally under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero megatheorem
axioms.

## Source & Attribution

- **Title**: *No Infinite Tail Beats Optimal Spatial Search*
- **Author(s)**: Weichen Xie, Christino Tamon
- **Copyright**: Copyright © 2023 Weichen Xie, Christino Tamon (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.07251 (`arXiv:2301.07251v2`); DOI: https://doi.org/10.1103/PhysRevA.107.032416
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Structure

Every declaration lives in `namespace Papers.arxiv_2301_07251` and is exported through
`Papers/arxiv_2301_07251/`. Bounded self-adjoint adjacency operators are constructed directly on
Mathlib's canonical `ℓ²(V)` space (`lp (fun _ : V ↦ ℂ) 2`), and continuous-time quantum walks
`e^{-itH}` use `NormedSpace.exp` together with `TauCeti.Analysis.Normed.Operator.Exponential`.

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2301_07251/Defs.lean` | Standard basis `basisVec`, bounded-degree adjacency operator `adjOpOfBddDegree`, unitary graph isomorphism intertwining `equivUnitary`, `graphWithTail`, `infiniteLollipop`, `coneGraph`, `coneWithTail`, oracle projection `rankOneProj`, `searchHamiltonian`, `quantumWalk`, unitarity, Schrödinger derivative `hasDerivAt_quantumWalk_apply`, two-eigenstate approximation `fidelity_two_eigenstate_approx`, `IsExponentiallyDecaying`, `HasOptimalSpatialSearch`. |
| `Papers/arxiv_2301_07251/JacobiJost.lean` | Eventually-free Jacobi operators `EventuallyFreeJacobi`, Jost polynomials `jostPoly`, Jost function `jostFunction`, Jost solutions `jostVec`, discrete Wronskian simplicity (`jostFunction_root_deriv_ne_zero`), and full proof of **Theorem 2** (`golinskii_jacobi_spectral_theorem`). |
| `Papers/arxiv_2301_07251/LollipopJacobi.lean` | Two-eigenstate fidelity limit `tendsto_fidelity_one_of_two_eigenstates`, invariant subspace isometry `lollipopSubspaceIso`, rank-3 Jacobi operator `lollipopJacobi`, intertwining `lollipopHamiltonian_subspaceIso`, exact quartic Jost polynomial `lollipopJostScaledPoly`, `lollipopJacobi_jostPolys`, and Table 1 sign evaluations `lollipopJostScaledPoly_table_values`. |
| `Papers/arxiv_2301_07251/LollipopSearch.lean` | Sharp root localization `lollipop_jost_root_exists` (`x_± = 1/n ± 1/n^{3/2} + O(1/n²)`), bound-state overlap limits, and **Theorem 1** (`thm_lollipop_tendsto_one`, `thm_lollipop`). |
| `Papers/arxiv_2301_07251/GatewaySearch.lean` | Section 4 rank-2 Jacobi reduction `gatewayJacobi`, `gatewaySubspaceIso`, `lollipopHamiltonian_gateway_subspaceIso`, cubic Jost polynomial `gatewayJostScaledPoly`, `gateway_jost_root_exists`, gateway fidelity limit `thm_gateway_lollipop_tendsto_one`, clique automorphism `lollipopSwapIso`, oblivious spatial search `thm_lollipop_oblivious_tendsto_one`, and `hasOptimalSpatialSearch_completeGraph_withTail`. |
| `Papers/arxiv_2301_07251/LowerBound.lean` | Bound eigenstate `coneBoundState` with exact eigenvalue `x̂ + x̂⁻¹` and exponential tail decay `isTailExponentiallyDecaying_coneBoundState`, Farhi–Gutmann derivative bound `hasDerivAt_norm_sq_quantumWalk_sub` / `norm_sq_quantumWalk_sub_le`, **Theorem 3** (`thm_lower_bound`, `thm_lower_bound_nonneg`), matching lollipop lower bound `lollipop_lower_bound`, and joint non-vacuity witnesses (`witness_golinskii`, `witness_thm_lollipop`, `witness_thm_lower_bound`). |

## Main Results Correspondence

| Paper Reference (`main.tex`) | Lean 4 Declaration(s) |
| :--- | :--- |
| Section 2, Optimal spatial search (`main.tex:255-265`) | `HasOptimalSpatialSearch`, `hasOptimalSpatialSearch_completeGraph_withTail` |
| **Theorem 1** (, `main.tex:300-307, 473-474`) | `thm_lollipop`, `thm_lollipop_tendsto_one` |
| **Theorem 2** (Golinskii, `main.tex:399-409`) | `golinskii_jacobi_spectral_theorem`, `isEigenvalue_toOp_iff`, `jostFunction_root_deriv_ne_zero` |
| Table 1 (`main.tex:413-423`) | `lollipopJostScaledPoly_table_values` |
| Section 4, Oracle at the edge of infinity (`main.tex:479-556`) | `lollipopHamiltonian_gateway_subspaceIso`, `gatewayJacobi_jostPolys`, `gateway_jost_root_exists`, `thm_gateway_lollipop_tendsto_one`, `thm_lollipop_oblivious_tendsto_one` |
| Section 5, Exponentially decaying states (`main.tex:620-622, 650`) | `IsExponentiallyDecaying`, `IsTailExponentiallyDecaying`, `isTailExponentiallyDecaying_coneBoundState` |
| **Theorem 3** (, `main.tex:571-582`) | `thm_lower_bound`, `thm_lower_bound_nonneg` |
| Section 5, Lollipop optimality (`main.tex:683-686`) | `lollipop_lower_bound` |

## Indexing & Generalization Conventions

- Vertices of the infinite lollipop `ℒ_n = K_n(P_∞)` are 0-indexed on `ℕ`: clique vertices are
  `0, ..., n - 1`, vertex `n - 1` is the gateway (attachment) vertex, and `n, n + 1, ...` form the
  infinite tail (corresponding to `1, ..., n` and `n + 1, ...` in the paper).
- In **Theorem 3** (`thm_lower_bound`), the formalization requires only `|V k| → ∞` and
  `d k / √|V k| → ∞` (`d = ω(√n)`), without needing the paper's extra assumption
  `1 / (γ ε_1) = o(1)` or a sign restriction on `γ t_0`, and yields the sharp asymptotic constant
  `|γ k * t_0 k| ≥ c / ε_1 k` for every `c < 1` (with signed corollary `thm_lower_bound_nonneg`).
