# Edge General Position Sets in Fibonacci and Lucas Cubes

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Sandi Klavžar and Elif Tan, *"Edge general position sets in Fibonacci and Lucas cubes"* (`arXiv:2304.10114v1`, 2023-04-20, `math.CO`).

## Overview & Scope

This formalization covers all definitions, examples, lemmas, propositions, theorems, and the open conjecture of Sections 2–4 of `arXiv:2304.10114v1`, proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Preliminaries (Section 2)**: General position sets (`IsGeneralPositionSet`), general position number (`generalPositionNum`), edge general position sets (`IsEdgeGeneralPositionSet`), maximal edge general position sets (`IsMaximalEdgeGeneralPositionSet`), edge general position number (`edgeGeneralPositionNum`), the Djoković–Winkler relation $\Theta$ (`DjokovicWinkler`), isometric embeddings into hypercubes (`IsIsometricEmbedding`), partial cubes (`IsPartialCube`), coordinate $\Theta$-classes (`coordThetaClass`), and Lemma 2.1 (`hosoya_fib_ineq`: $F_n \ge F_i F_{n-i+1}$ for $1 \le n$ and $0 \le i \le \lfloor n/2 \rfloor$).
- **Edge General Position Sets in Partial Cubes (Section 3)**:
  - **Lemma 3.1** (`isEdgeGeneralPositionSet_coordThetaClass_union`): the union $\Theta_i(G) \cup \Theta_j(G)$ of any two coordinate $\Theta$-classes of a partial cube $G$ is an edge general position set.
  - **Lemma 3.2** (`not_djokovicWinkler_of_ne_isBlock`): edges lying in distinct blocks of an isometric subgraph $H$ of $G$ are not in the Djoković–Winkler relation $\Theta$ in $G$.
  - **Proposition 3.3** (`isEdgeGeneralPositionSet_iUnion_leafBlock_theta`): for a finite partial cube $G$ with end blocks $B_1, \dots, B_k$, choosing one $\Theta$-class $\Theta^i(G)$ meeting each $B_i$ yields an edge general position set $\bigcup_{i \in [k]} \Theta^i(G)$.
  - **Figure 3 Partial-Cube Example** (`examplePartialCube12`, `edgeGeneralPositionNum_examplePartialCube12`): the 12-vertex grid-minus-corners partial cube has $\mathrm{gp}_e(G) = 8$, achieved both by the union of its two largest $\Theta$-classes and by the union of its four outer $\Theta$-classes, and bounded above by $8$ via a 4-geodesic edge cover.
- **Fibonacci and Lucas Cubes (Section 4)**:
  - **Proposition 4.1** (`ncard_coordThetaClass_fibonacciCube`, `ncard_coordThetaClass_lucasCube`): $|\Theta_i(\Gamma_n)| = F_i F_{n-i+1}$ and $|\Theta_i(\Lambda_n)| = F_{n-1}$ (in $1$-based indexing).
  - **Proposition 4.2** (`ncard_coordThetaClass_fibonacciCube_le_fib`, `max_ncard_coordThetaClass_add_fibonacciCube`): for $n \ge 2$, $\max \{|\Theta_i(\Gamma_n)| + |\Theta_j(\Gamma_n)| : i \ne j\} = 2 F_n$.
  - **Theorem 4.3** (`isMaximalEdgeGeneralPositionSet_fibonacciCube_endpoints`, `two_mul_fib_le_edgeGeneralPositionNum_fibonacciCube`): for $n \ge 2$, $\Theta_1(\Gamma_n) \cup \Theta_n(\Gamma_n)$ is a maximal edge general position set of $\Gamma_n$ and $\mathrm{gp}_e(\Gamma_n) \ge 2 F_n$.
  - **Proposition 4.4** (`edgeGeneralPositionNum_fibonacciCube_five`, `edgeGeneralPositionNum_fibonacciCube_eq_of_le_five`): $\mathrm{gp}_e(\Gamma_5) = 10$ and $\mathrm{gp}_e(\Gamma_n) = 2 F_n$ for all $2 \le n \le 5$.
  - **Conjecture 4.5** (`FibonacciCubeEdgeGeneralPositionConjecture`): stated as an explicit `Prop` predicate asserting $\mathrm{gp}_e(\Gamma_n) = 2 F_n$ for all $n \ge 2$.
  - **Theorem 4.6** (`isMaximalEdgeGeneralPositionSet_lucasCube_endpoints`, `two_mul_fib_pred_le_edgeGeneralPositionNum_lucasCube`): for $n \ge 4$, $\Theta_1(\Lambda_n) \cup \Theta_n(\Lambda_n)$ is a maximal edge general position set of $\Lambda_n$ and $\mathrm{gp}_e(\Lambda_n) \ge 2 F_{n-1}$.
  - **Proposition 4.7** (`edgeGeneralPositionNum_lucasCube_five`, `not_forall_edgeGeneralPositionNum_lucasCube_eq`): $\mathrm{gp}_e(\Lambda_5) = 7 > 6 = 2 F_4$, refuting the direct analogue of Conjecture 4.5 for Lucas cubes.

## Module Map

| Source Section | Lean Module | Key Declarations |
| --- | --- | --- |
| Root export | `Papers/arxiv_2304_10114/` | Re-exports `Basic`, `PartialCubes`, `FibonacciCubes`, `LucasCubes`, `LucasFive` |
| Section 2 | `Papers/arxiv_2304_10114/Basic.lean` | `IsGeneralPositionSet`, `generalPositionNum`, `IsEdgeGeneralPositionSet`, `IsMaximalEdgeGeneralPositionSet`, `edgeGeneralPositionNum`, `DjokovicWinkler`, `IsIsometricEmbedding`, `IsPartialCube`, `coordThetaClass`, `hosoya_fib_ineq` |
| Section 3 | `Papers/arxiv_2304_10114/PartialCubes.lean` | `isEdgeGeneralPositionSet_coordThetaClass_union`, `not_djokovicWinkler_of_ne_isBlock`, `isEdgeGeneralPositionSet_iUnion_leafBlock_theta`, `examplePartialCube12`, `edgeGeneralPositionNum_examplePartialCube12` |
| Section 4 (`\label{sec:Fibonacci-Lucas}`, $\Gamma_n$) | `Papers/arxiv_2304_10114/FibonacciCubes.lean` | `isIsometricEmbedding_fibonacciCube`, `ncard_coordThetaClass_fibonacciCube`, `max_ncard_coordThetaClass_add_fibonacciCube`, `isMaximalEdgeGeneralPositionSet_fibonacciCube_endpoints`, `two_mul_fib_le_edgeGeneralPositionNum_fibonacciCube`, `edgeGeneralPositionNum_fibonacciCube_five`, `edgeGeneralPositionNum_fibonacciCube_eq_of_le_five`, `FibonacciCubeEdgeGeneralPositionConjecture` |
| Section 4 (`\label{sec:Fibonacci-Lucas}`, $\Lambda_n$) | `Papers/arxiv_2304_10114/LucasCubes.lean` | `isIsometricEmbedding_lucasCube`, `ncard_coordThetaClass_lucasCube`, `isMaximalEdgeGeneralPositionSet_lucasCube_endpoints`, `two_mul_fib_pred_le_edgeGeneralPositionNum_lucasCube` |
| Section 4 (`\label{prop:Lambda_5}`, $\Lambda_5$) | `Papers/arxiv_2304_10114/LucasFive.lean` | `edgeGeneralPositionNum_lucasCube_five`, `not_forall_edgeGeneralPositionNum_lucasCube_eq` |

## Source & Attribution

- **Title**: *Edge general position sets in Fibonacci and Lucas cubes*
- **Authors**: Sandi Klavžar, Elif Tan
- **Source**: https://arxiv.org/abs/2304.10114 (`arXiv:2304.10114v1`, 2023-04-20, `math.CO`)
- **Copyright**: Copyright © 2023 Sandi Klavžar and Elif Tan (retained under CC BY 4.0)
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), https://creativecommons.org/licenses/by/4.0/ (legal code: https://creativecommons.org/licenses/by/4.0/legalcode), provided without warranties pursuant to Section 5 of CC BY 4.0
- **Adaptation Notice**: The Lean 4 files (`Papers/arxiv_2304_10114/` and `Papers/arxiv_2304_10114/*.lean`) and documentation (`Papers/arxiv_2304_10114/README.md`) are an AI-generated formalization adapted from the source preprint.
- **Non-Endorsement**: No endorsement of this formalization by the original authors or by arXiv is implied.
