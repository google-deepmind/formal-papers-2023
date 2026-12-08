# Formalization of *Maker-Breaker domination game on Cartesian products of graphs* (`arXiv:2310.04103v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Pakanun Dokyeesun, *Maker-Breaker
domination game on Cartesian products of graphs* (`arXiv:2310.04103v3`), proved under **standard
Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) on canonical `Mathlib` and `PaperLib`
`SimpleGraph`, Maker–Breaker domination game, and path-cover carriers.

## Source & Attribution

- **Title**: *Maker-Breaker domination game on Cartesian products of graphs*
- **Author(s)**: Pakanun Dokyeesun
- **Copyright**: Copyright © 2023 Pakanun Dokyeesun (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.04103 (`arXiv:2310.04103`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (including [Formalization Notes](#formalization-notes)) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Formalizes all 20 core compiled results (Definition 2.1, Theorems 2.2–2.3, Lemmas
  2.4–2.5, Lemma 2.7, Corollary 2.8, Theorems 2.9–2.11, Theorems 3.1–3.2, Propositions 3.3–3.4,
  Theorem 3.5, Proposition 4.1, Corollary 4.2, and Theorems 4.3–4.5), Remark 2.6, Equations
  (1)–(3), and the inline remarks on $P_{2m} \mathbin{\square} P_n$, unbalanced $K_{r,s}$, and
  stars $K_{1,n}$ from `main.tex` (`arXiv:2310.04103v3`), including
  the constructive finite-game and geometric arguments in Figures 1–4.
- **Discrepancy repaired ([Formalization Notes](#formalization-notes))**: Theorem 4.5 (`main.tex:2130–2159`, `arXiv:2310.04103v3`)
  gives $\gamma_{\mathrm{SMB}}(K_{1,m} \mathbin{\square} K_{1,3}) = 5$ for all $m \ge 3$, which
  fails when $m \ge 4$. We prove the sharp repaired formula `smbdNumber_star_boxProd`
  ($m + 2$ for $n = 3$ and $4$ for $n \ge 4$), retain `smbdNumber_star_three_three` ($5$ at $m = n = 3$)
  and Theorem 4.3 (`mbdOutcome_star_boxProd`), and commit standard-Lean-axiom counterexamples
  `smbdNumber_star_four_three_eq_six`, `smbdNumber_star_four_three_ne_five`, and
  `not_forall_smbdNumber_star_boxProd_eq_five`. See [Formalization Notes](#formalization-notes).

## Module Map

### Shared `PaperLib` Infrastructure

- `PaperLib/Combinatorics/Domination/MakerBreaker.lean`: MBD winning predicates
  (`DominatorWinsIn`, `StallerTurnDomWinsIn`, `StallerWinsIn`, `DominatorTurnStallerWinsIn`),
  game invariants (`mbdNumber`, `mbdSecondNumber`, `smbdNumber`, `smbdSecondNumber`, `mbdOutcome`),
  disjoint-union theorems, edge-deletion monotonicity, generalized pairing, and the No-Skip Lemma.
- `PaperLib/Combinatorics/SimpleGraph/MakerBreakerDomination.lean`: Cartesian-product upper
  bounds, Forcan–Qi product outcome theorem (`mbdOutcome_boxProd_eq_D`), and path/star endpoints.
- `PaperLib/Combinatorics/SimpleGraph/PathCover.lean`: Disjoint/nontrivial path covers, Lovász's
  path-cover criterion (`hasNontrivialPathCover_iff_forall_deletedIsolatedCard_le`), and complete
  bipartite path-cover characterization.

### Paper Modules (`namespace Papers.arxiv_2310_04103`)

- `Papers/arxiv_2310_04103/`: Umbrella entry point re-exporting all eight paper modules.
- `Papers/arxiv-2310.04103/Preliminaries.lean`: Section 2 preliminaries (Definition 2.1, Theorems
  2.2–2.3, Lemmas 2.4–2.5, Remark 2.6, Lemma 2.7, Corollary 2.8, Equations (1)–(2), and Theorems
  2.9 and 2.11).
- `Papers/arxiv-2310.04103/ThinGridHypergraph.lean`: Hypergraph transversal game equivalence,
  pullback simulation, forcing/double-threat bounds, pairing combination, and decidable pairing-tree
  verifier `UStrat`.
- `Papers/arxiv-2310.04103/ThinGridLowerBounds.lean`: Inductive Staller lower bounds on
  $P_2 \mathbin{\square} P_n$ for the S-game ($n - 1$ steps) and D-game ($n - 3$ steps).
- `Papers/arxiv-2310.04103/ThinGrids.lean`: Section 2 proof of Theorem 2.10 ($\gamma_{\mathrm{MB}}'(P_2 \mathbin{\square} P_n) = n$ for $n \ge 1$ and $\gamma_{\mathrm{MB}}(P_2 \mathbin{\square} P_n) = n - 2$ for $n \ge 13$).
- `Papers/arxiv-2310.04103/GridGraphs.lean`: Section 3 grid outcomes, path-cover product theorem,
  exact invariants on $P_3 \mathbin{\square} P_2$, $P_3 \mathbin{\square} P_3$, and
  $P_3 \mathbin{\square} P_4$, Equation (3) ($\gamma(P_3 \mathbin{\square} P_n)$), and Theorem 3.5 bounds.
- `Papers/arxiv-2310.04103/StarProductStrategies.lean`: Section 4 complete bipartite outcome
  classification (Proposition 4.1, Corollary 4.2, star path-cover remark), star-product geometry,
  and $\gamma_{\mathrm{SMB}}'(P_3 \mathbin{\square} K_{1,n}) = n + 2$.
- `Papers/arxiv-2310.04103/StarProductsLarge.lean`: $\gamma_{\mathrm{SMB}}'(K_{1,m} \mathbin{\square} K_{1,n}) = 4$
  ($m, n \ge 3$), D-game 4-move bounds for $m, n \ge 4$, and Theorem 4.4
  ($\gamma_{\mathrm{MB}}(P_3 \mathbin{\square} K_{1,n}) = \gamma_{\mathrm{SMB}}'(P_3 \mathbin{\square} K_{1,n}) = n + 2$).
- `Papers/arxiv-2310.04103/CompleteBipartiteProducts.lean`: D-game bounds on $K_{1,m} \mathbin{\square} K_{1,3}$,
  Theorem 4.5 sharp D-game formula and `(4, 3)` counterexamples, and complete Theorem 4.3 outcome
  classification `mbdOutcome_star_boxProd`.

## Source-to-Lean Correspondence

| Source item (`main.tex`) | Lean declaration(s) | Module |
| :--- | :--- | :--- |
| Def 2.1 (L122) | `mbdOutcome_spec` | `Preliminaries` |
| Thm 2.2 (L135) | `mbdOutcome_disjointUnion` | `Preliminaries` |
| Thm 2.3 (L146) | `mbdNumber_disjointUnion_bounds`, `mbdSecondNumber_disjointUnion_bounds` | `Preliminaries` |
| Lem 2.4 (L157) | `mbd_deleteEdge_of_D`, `smbd_deleteEdge_of_S` | `Preliminaries` |
| Lem 2.5 & Rem 2.6 (L168–175) | `generalized_pairing_dominator`, `generalized_pairing_stallerTurn` | `Preliminaries` |
| Lem 2.7 (L178) | `no_skip_dominator`, `no_skip_staller` | `Preliminaries` |
| Cor 2.8 (L188) | `mbdNumber_le_mbdSecondNumber_and_smbdSecondNumber_le_smbdNumber` | `Preliminaries` |
| Eqs (1)–(2) (L195–201) | `mbdNumber_bounds_of_ne_top`, `mbdSecondNumber_bounds_of_ne_top` | `Preliminaries` |
| Thm 2.9 & $P_{2m} \mathbin{\square} P_n$ remark (L205–209) | `mbdOutcome_cartesianProduct_eq_D`, `mbdOutcome_pathGraph_even_boxProd` | `Preliminaries` |
| Thm 2.10 (L210) | `mbdSecondNumber_pathGraph_two_boxProd`, `mbdNumber_pathGraph_two_boxProd`, `mbd_pathGraph_two_boxProd` | `ThinGrids` |
| Thm 2.11 & $K_{r,s}$ remark (L216–220) | `hasNontrivialPathCover_iff_lovasz`, `not_hasNontrivialPathCover_completeBipartite` | `Preliminaries` |
| Thm 3.1 (L226) | `mbdOutcome_pathGraph_boxProd_of_le`, `mbdOutcome_pathGraph_boxProd` | `GridGraphs` |
| Thm 3.2 (L252) | `mbdOutcome_boxProd_of_hasNontrivialPathCover` | `GridGraphs` |
| Prop 3.3 (L263) | `mbdNumber_pathGraph_three_boxProd_three`, `mbdSecondNumber_pathGraph_three_boxProd_three`, `mbd_pathGraph_three_boxProd_three` | `GridGraphs` |
| Prop 3.4 & Figs 1–2 (L284–589, L887–1633) | `mbdNumber_pathGraph_three_boxProd_four`, `mbdSecondNumber_pathGraph_three_boxProd_four`, `mbd_pathGraph_three_boxProd_four` | `GridGraphs` |
| Eq (3) (L859) | `dominationNumber_pathGraph_three_boxProd` | `GridGraphs` |
| Thm 3.5 (L861) | `mbd_pathGraph_three_boxProd_two`, `gridModThreeOffset`, `mbdNumber_pathGraph_three_boxProd_bounds`, `mbdNumber_pathGraph_three_boxProd_int_bounds` | `GridGraphs` |
| Prop 4.1 (L1641) | `mbdOutcome_completeBipartiteGraph_one_one`, `mbdOutcome_completeBipartiteGraph_one_right`, `mbdOutcome_completeBipartiteGraph_of_two_le`, `mbdOutcome_completeBipartiteGraph` | `StarProductStrategies` |
| Cor 4.2 & star path-cover remark (L1661–1665) | `mbdOutcome_completeBipartiteGraph_boxProd_of_two_le`, `mbdOutcome_completeBipartiteGraph_boxProd`, `not_hasNontrivialPathCover_star` | `StarProductStrategies` |
| Thm 4.3 & Figs 3–4 (L1755–2085) | `mbdOutcome_star_boxProd_two_two`, `mbdOutcome_star_boxProd_two_right`, `mbdOutcome_star_boxProd_of_three_le`, `mbdOutcome_star_boxProd` | `CompleteBipartiteProducts` |
| Thm 4.4 (L2088) | `smbdSecondNumber_pathGraph_three_boxProd_star`, `mbdNumber_pathGraph_three_boxProd_star`, `mbd_pathGraph_three_boxProd_star` | `StarProductStrategies`, `StarProductsLarge` |
| Thm 4.5 (L2130–2159, repaired; see [Formalization Notes](#formalization-notes)) | `smbdSecondNumber_star_boxProd`, `smbdNumber_star_three_three`, `smbdNumber_star_boxProd`, `smbdNumber_star_four_three_eq_six`, `smbdNumber_star_four_three_ne_five`, `not_forall_smbdNumber_star_boxProd_eq_five` | `StarProductsLarge`, `CompleteBipartiteProducts` |

## Verification

All checks run on the committed `HEAD` under Lean `v4.36.0` (`warningAsError = true`):

- Scoped build: `lake build` and the three `PaperLib` leaf modules.
- Scoped linters and module-system checks: `lake exe runLinter --no-build` and `lake exe module-system`.
- Scoped axiom audit: `lake exe axioms --module` confirming only `propext`, `Classical.choice`, and `Quot.sound`.

## Formalization Notes

This document records the sole statement discrepancy identified during formalization of Pakanun
Dokyeesun, *Maker-Breaker domination game on Cartesian products of graphs*
(`arXiv:2310.04103v3`, `main.tex`). All other definitions, lemmas,
propositions, theorems, corollaries, remarks, and equations in the compiled source are formalized
as stated under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Theorem 4.5 (`main.tex:2130–2159`, `arXiv:2310.04103v3`): D-game formula for $\gamma_{\mathrm{SMB}}(K_{1,m} \mathbin{\square} K_{1,3})$

### Source statement

For integers $m \ge n \ge 3$, Theorem 4.5 (`main.tex`, lines
2130–2143) states:
$$\gamma_{\mathrm{SMB}}(K_{1,m} \mathbin{\square} K_{1,n}) = \begin{cases} 5; & n = 3,\\ 4; & n \ge 4, \end{cases} \qquad \text{and} \qquad \gamma_{\mathrm{SMB}}'(K_{1,m} \mathbin{\square} K_{1,n}) = 4.$$

### Formalization note and counterexample

- The S-game formula $\gamma_{\mathrm{SMB}}'(K_{1,m} \mathbin{\square} K_{1,n}) = 4$ for all
  $m \ge n \ge 3$ and the D-game formula $\gamma_{\mathrm{SMB}}(K_{1,m} \mathbin{\square} K_{1,n}) = 4$
  for $m \ge n \ge 4$ hold as stated (`smbdSecondNumber_star_boxProd` and the $n \ge 4$ branch of
  `smbdNumber_star_boxProd`). At $m = n = 3$, $\gamma_{\mathrm{SMB}}(K_{1,3} \mathbin{\square} K_{1,3}) = 5$
  also holds (`smbdNumber_star_three_three`).
- For $n = 3$ and $m \ge 4$, however, $\gamma_{\mathrm{SMB}}(K_{1,m} \mathbin{\square} K_{1,3}) = m + 2 \ne 5$.
  In `main.tex:2146`, Case 1 of Theorem 4.5 cites the proof of Theorem 4.3 Case 4 (`main.tex:2079–2082`)
  on $K_{1,3} \mathbin{\square} K_{1,m}$ ($m \ge 4$) for a 5-move D-game upper bound. In Case 4,
  after Dominator opens at $(1, b)$ and Staller plays $(2, b)$, if Dominator replies $(3, b)$ then
  vertex $(3, b)$ is already occupied by Dominator when Case 4 later directs Staller to play
  $(i', b) = (3, b)$ on her fourth turn. While Staller still wins the D-game (so Theorem 4.3,
  $o(K_{1,m} \mathbin{\square} K_{1,n}) = \mathcal{S}$, holds unchanged), Dominator can prolong the
  D-game to $m + 2$ Staller moves by opening at $(a, 1)$ and defending the third column via row-wise
  pairing, and Staller can force a win in $m + 2$ moves.

### Formal counterexamples, non-vacuity witness, and sharp repair

All counterexample and repaired declarations live in `Papers/arxiv-2310.04103/CompleteBipartiteProducts.lean`
inside `namespace Papers.arxiv_2310_04103` under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`):

- `Papers.arxiv_2310_04103.smbdNumber_star_four_three_eq_six`: proves that on the genuine
  Cartesian product $K_{1,4} \mathbin{\square} K_{1,3}$ (non-vacuously satisfying the standing
  hypotheses $3 \le 3 \le 4$ of Theorem 4.5),
  $\gamma_{\mathrm{SMB}}(K_{1,4} \mathbin{\square} K_{1,3}) = 6$.
- `Papers.arxiv_2310_04103.smbdNumber_star_four_three_ne_five`: proves
  $\gamma_{\mathrm{SMB}}(K_{1,4} \mathbin{\square} K_{1,3}) \ne 5$.
- `Papers.arxiv_2310_04103.not_forall_smbdNumber_star_boxProd_eq_five`: proves the negation of the
  universal `n = 3 ↦ 5` clause for $m \ge n \ge 3$.
- `Papers.arxiv_2310_04103.smbdNumber_star_boxProd`: establishes the sharp formula for all
  $m \ge n \ge 3$:
  $$\gamma_{\mathrm{SMB}}(K_{1,m} \mathbin{\square} K_{1,n}) = \begin{cases} m + 2, & n = 3, \\ 4, & n \ge 4. \end{cases}$$
- `Papers.arxiv_2310_04103.smbdNumber_star_three_three` and
  `Papers.arxiv_2310_04103.mbdOutcome_star_boxProd`: verify that $m = n = 3$ still gives $5$ and
  that Theorem 4.3 (`mbdOutcome_star_boxProd`) holds unconditionally as stated.
