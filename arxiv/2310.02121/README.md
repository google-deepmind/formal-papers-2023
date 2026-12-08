# Fast Algorithm for Centralized Multi-Agent Maze Exploration (`arXiv:2310.02121v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the discrete maze formulation, Heat Equation-Driven Area Coverage (HEDAC)
Neumann finite-difference discretization, Jacobi convergence and discrete maximum principles,
Black-Red Successive Over-Relaxation (BR SOR) solver, and centralized multi-agent exploration
algorithm from `arXiv:2310.02121v2`, verified under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

Source paper: Bojan Crnković, Stefan Ivić, and Mila Zovko, *Fast algorithm for centralized
multi-agent maze exploration*, `arXiv:2310.02121v2`.

### 1. Theorem 3.1 (Section 3.2)

- **Compiled statement and proof step**: Theorem 3.1 states that the Jacobi iterations in
  Equation (8) converge to a unique solution $\tilde{u}$ for arbitrary initial values and
  that the local maxima of $\tilde{u}$ are located at unvisited nodes. At a visited node $(i, j)$
  (where $s(x_{i,j}, t_k) = 0$), the proof argues via the strict inequality
  $$\tilde{u}_{i,j} = \frac{\sum_{l \in L} a_{i,j}(l) \tilde{u}_l}{\sum_{l \in L} a_{i,j}(l) + \alpha}
    < \frac{\sum_{l \in L} a_{i,j}(l) \tilde{u}_l}{\sum_{l \in L} a_{i,j}(l)}
    \le \max_{l \in L} (\tilde{u}_l).$$
- **Formalization note**: For $\alpha > 0$ and $\sum_{l \in L} a_{i,j}(l) \ge 2$, the strict
  inequality $\frac{X}{D + \alpha} < \frac{X}{D}$ holds if and only if
  $X = \sum_{l \in L} a_{i,j}(l) \tilde{u}_l > 0$. Under positive source scaling $S(t_k) > 0$, this
  positivity holds at a visited node $v$ if and only if at least one unvisited node is reachable
  from $v$ in the graph (`hedacSolution_pos_iff_exists_reachable_pos`), matching the post-proof
  reachability remark following Theorem 3.1. When the linear system is solved on a multi-agent
  discovered domain $I(t_k)$ (Section 3.2 and Algorithm 1) whose connected components have
  not yet merged, a component whose discovered nodes are all visited has $\tilde{u} = 0$ identically
  even while unvisited nodes remain in another component ($\sum_{I(t_k)} s > 0$), producing weak
  local maxima ($\tilde{u}_w \le \tilde{u}_v$ on all open neighbors $w$) at visited nodes.
- **Counterexample and formalized theorems** (`Papers/arxiv_2310_02121/JacobiConvergence.lean`):
  - `counterexample_thm_jacobi_disconnected_discovered`: on the 4-node discovered sub-maze
    `{(0, 0), (1, 0), (3, 0), (4, 0)}` of a 5-node corridor (with $2 \le \sum_{l \in L} a_{i,j}(l)
    \le 4$ at every node, $\alpha = 3 / 10$, $S = 1$, `(0, 0)` and `(1, 0)` visited, and `(3, 0)`
    unvisited), `hedacSolution` attains a weak local maximum at the visited node `(0, 0)`.
  - `hedacJacobiStep_tendsto_hedacSolution` and
    `existsUnique_solution_and_hedacJacobiStep_tendsto`: unconditional uniqueness and global
    Jacobi convergence for all $\alpha > 0$.
  - `hedacSolution_strictLocalMax_not_isVisitedBy` and
    `hedacSolution_globalMax_not_isVisitedBy`: unconditional strict-local-maximum (on non-isolated
    nodes) and global-maximum principles without connectivity assumptions.
  - `hedacSolution_lt_avg_of_reachable`, `exists_adj_hedacSolution_gt_of_reachable`,
    `hedacSolution_localMax_not_isVisitedBy_of_reachable`, and
    `hedacSolution_localMax_not_isVisitedBy_of_connected`: the sharp reachability and
    connected-maze local-maximum theorems.

### 2. Three-Wall Stencil Display Equation (6) (Section 3.2)

- **Compiled display**: For the three-wall node at coordinate $(i, j + 1)$ in Figure 2b,
  Equation (6) writes $(2 + \alpha) u_{i,j+1} - 2 u_{i+1,j+1} = s(x_{i,j}, t_k)$ with subscript
  $(i, j)$ on the right-hand side rather than $(i, j + 1)$, whereas the general stencil Equation (7)
  evaluates the source at $(i, j + 1)$.
- **Counterexample and formalized stencil**:
  - `counterexample_eq_iteration3_rhs` (`Papers/arxiv_2310_02121/JacobiConvergence.lean`): on the
    connected 6-node Figure 2b grid maze with $\alpha = 1$, $S = 1$, $(0, 0)$ visited, and $(0, 1)$
    unvisited, $(2 + 1)\tilde{u}_{0,1} - 2\tilde{u}_{1,1} = s(x_{0,1}, t_0) = 1 \ne 0 =
    s(x_{0,0}, t_0)$.
  - `hedacMatrix_mulVec_three_walls` (`Papers/arxiv_2310_02121/Defs.lean`): proves the exact
    left-hand stencil identity `(hedacMatrix G α *ᵥ u) v = (2 + α) * u v - 2 * u wR` at the
    three-wall node `v` itself.

## Source & Attribution

- **Title**: *Fast algorithm for centralized multi-agent maze exploration*
- **Author(s)**: Bojan Crnković, Stefan Ivić, Mila Zovko
- **Copyright**: Copyright © 2025 Bojan Crnković, Stefan Ivić, Mila Zovko (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.02121 (`arXiv:2310.02121v2`); DOI: https://doi.org/10.3390/math14193613; Crnković, Bojan, Stefan Ivić, and Mila Zovko. 2026. "Fast Algorithm for Centralized Multi-Agent Maze Exploration" *Mathematics* 14, no. 19: 3613.
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized mathematical content**:
  - Discrete rectilinear maze graphs (`IsGridMaze`) and acyclic connected perfect mazes
    (`IsPerfectMaze`) on finite sub-lattices `V : Finset (ℤ × ℤ)` of `Combinatorics.Grid.gridGraphZ2`
    (Section 3.1, Section 4.1).
  - Cumulative multi-agent visit counts $c(x_{i,j}, t_k)$, discrete source field
    $s(x_{i,j}, t_k) = \max(0, 1 - c(x_{i,j}, t_k)) \cdot S(t_k)$, second-order ghost-node Neumann
    interface weights $a_{i,j}(l) \in \{0, 1, 2\}$, stencil degree bounds
    $0 \le \sum_{l \in L} a_{i,j}(l) \le 4$ and $2 \le \sum_{l \in L} a_{i,j}(l) \le 4$, discrete
    modified Helmholtz matrix `hedacMatrix` and its four-neighbor, single-wall, and three-wall
    finite-difference specializations, and point Jacobi operator `hedacJacobiStep` (Section 2,
    Section 3.2, Equations (4)–(8)).
  - Theorem 3.1: strict row diagonal dominance of `hedacMatrix` for $\alpha > 0$, existence and
    uniqueness of the stationary potential $\tilde{u}$ (`hedacSolution`), unconditional geometric
    convergence of Jacobi iterations from arbitrary initial states, discrete positivity
    characterization, strict neighbor ascent at visited nodes, and local, strict-local, and global
    maximum principles placing potential maxima at unvisited nodes (Section 3.2).
  - Black-Red Successive Over-Relaxation (`hedacBRSORStep`, Equations (9)–(10)): checkerboard
    bipartition into black ($i + j \equiv 0 \pmod 2$) and red ($i + j \equiv 1 \pmod 2$) nodes,
    bipartite decoupling and within-color parallelizability, exact equivalence with the canonical
    matrix splitting `Matrix.sorM` / `Matrix.sorN` under Black-before-Red node ordering, Kahan's
    necessary relaxation interval $0 < \omega < 2$, and explicit $\ell_\infty$ contraction and
    global convergence on $0 < \omega < \frac{2(4 + \alpha)}{8 + \alpha}$ covering under-relaxation,
    Gauss-Seidel ($\omega = 1$), and strict over-relaxation $1 < \omega < 1 + \frac{\alpha}{8 + \alpha}$
    (Section 3.2).
  - Centralized multi-agent exploration (Algorithm 1): sensor-driven expanding domain
    $I(t_1) \subseteq I(t_2) \subseteq V$, equivalence of the local stopping test
    $\sum_{I(t)} s_{i,j} = 0$ with complete exploration of an unknown connected maze, sequential
    within-step source updates, pairwise collision-avoidance invariance when anti-collision is
    enabled (`acOn = true`), deadlock-free strict coverage growth, and guaranteed finite-time
    complete maze exploration and stationary target discovery within $|V|^2$ steps (Abstract,
    Section 3.2, Section 5).
- **Non-theorem boundaries**: Section 2 motivates the discrete model via a continuous kinematic and
  stationary heat PDE before discretizing space and time in Section 3. In Section 3.2, closed-form
  determination of the theoretically optimal over-relaxation parameter $\omega$ for BR SOR on the
  Neumann modified Helmholtz grid system is noted by the authors as an open problem and tuned
  empirically. Section 4 consists of empirical simulation benchmarks, CPU runtime plots comparing
  `DGESV` against NumPy BR SOR, and Wilcoxon statistical comparisons against the Kivelevitch–Cohen
  and Alian algorithms. See `## Formalization Notes` for formalization notes on Theorem 3.1 and
  Equation (6).

## Module Map

- `Papers/arxiv_2310_02121/` — Top-level umbrella re-exporting all modules in
  `namespace Papers.arxiv_2310_02121`.
- `Papers/arxiv_2310_02121/Defs.lean` — Grid maze and perfect maze predicates, cumulative coverage
  and discrete HEDAC source fields, second-order Neumann interface weights and degree bounds,
  `hedacMatrix` finite-difference stencils (Equations (4)–(7)), and `hedacJacobiStep` (Equation (8)).
- `Papers/arxiv_2310_02121/JacobiConvergence.lean` — Strict row diagonal dominance, unique
  stationary potential `hedacSolution`, `Matrix.splittingStep` / `Matrix.jacobiMatrix` bridge,
  Theorem 3.1, maximum principles, L-corridor perfect-maze witness, and counterexamples supporting
  `## Formalization Notes`.
- `Papers/arxiv_2310_02121/BlackRedSOR.lean` — Checkerboard black/red node partition, bipartite
  stencil decoupling, two-stage `hedacBRSORStep` (Equations (9)–(10)), equivalence with canonical
  `Matrix.sorM` / `Matrix.sorN`, Kahan barrier, and $\ell_\infty$ contraction and convergence.
- `Papers/arxiv_2310_02121/Algorithm.lean` — Sensor-discovered sub-maze `discoveredMaze`, local
  stopping criterion $\sum_{I(t)} s_{i,j} = 0$, Algorithm 1 sequential multi-agent dynamics, solver
  convergence bridges, reachability invariants, and collision-avoidance theorem
  (`alg1Pos_injective_of_acOn`).
- `Papers/arxiv_2310_02121/Exploration.lean` — Lyapunov progress theorem (`alg1Visited_strict_growth`),
  finite-time complete exploration (`alg1Visited_complete_exploration`), target discovery
  (`alg1Visited_finds_target`), combined collision-free exploration theorem, and multi-agent
  perfect-maze witness.
- `## Formalization Notes` — Statement and display notes on Theorem 3.1 and Equation (6).
