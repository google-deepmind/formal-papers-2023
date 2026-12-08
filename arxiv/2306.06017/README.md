# Formalization of *The Lights Out Game on Directed Graphs* (`arXiv:2306.06017v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

**Source**: T. Elise Dettling and Darren B. Parker, *The Lights Out Game on Directed Graphs*, `arXiv:2306.06017v1` (compiled source `Dettling-Parker_arXiv.tex`; published in *Involve* 19 (2026), 33–50, DOI: `10.2140/involve.2026.19.33`).

During the Lean 4 formalization under standard Lean axioms, three statement discrepancies in `arXiv:2306.06017v1` were identified, each accompanied by a compiling finite counterexample and a sharp amended theorem in `namespace Papers.arxiv_2306_06017`:

---

### 1. Section 2, Proposition 2.1(1) (`Dettling-Parker_arXiv.tex`, lines 78–86): Neighborhood Matrix Transpose

- **Compiled statement (`lines 78–83`)**:
  Line 78 defines $N = [a_{ij}]$ with $a_{ij} = 1$ when $i = j$ or $v_i v_j \in A(D)$ (so $N = A + I_n$, where $A$ is the adjacency matrix of $D$) and writes the net label of $v_j$ under toggle vector $\mathbf{x}$ as $\lambda(v_j) + \sum_{i=1}^n a_{ij} x_i$. Proposition 2.1(1) then states that $\mathbf{b}$ is $k$-winnable if and only if $N \mathbf{x} = -\mathbf{b}$ has a solution.
- **Note**:
  Because the sum $\sum_{i=1}^n a_{ij} x_i$ contracts over the first index $i$ of $a_{ij}$, the column-vector form of the system is $N^{\mathsf{T}} \mathbf{x} = -\mathbf{b}$ (equivalently, the row-vector form $\mathbf{x}^{\mathsf{T}} N = -\mathbf{b}^{\mathsf{T}}$), rather than $N \mathbf{x} = -\mathbf{b}$. On asymmetric/non-symmetric digraphs where $\mathrm{col}(N) \ne \mathrm{col}(N^{\mathsf{T}})$, solvability of $N \mathbf{x} = -\mathbf{b}$ is neither necessary nor sufficient for $k$-winnability of $\mathbf{b}$. (Proposition 2.1(2), asserting that $D$ is $k$-AW if and only if $N$ is invertible over $\mathbb{Z}_k$, holds as written because $N$ is invertible if and only if $N^{\mathsf{T}}$ is invertible.)
- **Compiling counterexample (`Papers/arxiv_2306_06017/Defs.lean`)**:
  On the loopless $3$-vertex digraph `errataPropTwoOneDigraph` (`Fin 3` with arcs $\{(0,1), (1,0), (0,2)\}$) over $\mathbb{Z}_2$, `errata_prop_two_one_counterexample` and `not_forall_isWinnable_iff_exists_mulVec_eq_neg` verify both directions of failure: $\mathbf{b} = (1, 0, 1)^{\mathsf{T}}$ admits a solution $\mathbf{x} = (0, 0, 1)^{\mathsf{T}}$ to $N \mathbf{x} = -\mathbf{b}$ yet is not $2$-winnable, while $\mathbf{b}' = (0, 0, 1)^{\mathsf{T}}$ is $2$-winnable yet $N \mathbf{x} = -\mathbf{b}'$ has no solution.
- **Amended theorems (`Papers/arxiv_2306_06017/Defs.lean`)**:
  `isWinnable_iff_exists_transpose_mulVec_eq_neg` (`(neighborhoodMatrix D (ZMod k))ᵀ *ᵥ x = -b`) and `isWinnable_iff_exists_vecMul_eq_neg` (`x ᵥ* neighborhoodMatrix D (ZMod k) = -b`).

---

### 2. Section 4, Proposition 4.1 (`\label{feedbackprop}`, `Dettling-Parker_arXiv.tex`, lines 198–202): Asymmetry Hypothesis for Consecutive-Index Separation

- **Compiled statement (`lines 200–202`)**:
  "Let $D$ be a digraph, let $S$ be a minimum feedback arc set, and let $\sigma = v_1, v_2, \ldots, v_n$ be an ordering of the vertices whose feedback arc set is $S$. If $v_j v_i \in S$, then $j - i \ge 2$."
- **Note**:
  The argument on lines 198–199 swaps consecutive vertices $v_i$ and $v_{i+1}$ joined by a backward arc $v_{i+1} v_i \in S$ and states that doing so creates no new feedback arcs. In a loopless digraph with a symmetric $2$-cycle ($v_i v_{i+1} \in A(D)$ and $v_{i+1} v_i \in A(D)$), reversing the relative order of $v_i$ and $v_{i+1}$ turns the forward arc $v_i v_{i+1}$ into a new backward arc, leaving the feedback arc cardinality unchanged. Note that Section 5 applies Proposition 4.1 exclusively to tournaments, which are asymmetric (`IsOriented`).
- **Compiling counterexample (`Papers/arxiv_2306_06017/FeedbackArcSet.lean`)**:
  On the loopless symmetric $2$-cycle `errataPropFourOneDigraph` on `Fin 2` (`0 ↔ 1`), `errata_prop_four_one_counterexample` and `not_forall_two_le_sub_of_mem_minFeedbackArcSet` show that $S = \{(1, 0)\}$ is a minimum feedback arc set for $\sigma = (0, 1)$, yet $(1, 0) \in S$ has index gap $1 - 0 = 1 < 2$.
- **Amended theorems (`Papers/arxiv_2306_06017/FeedbackArcSet.lean`)**:
  `index_add_two_le_of_mem_minFeedbackArcSet_of_isOriented` and `two_le_sub_of_mem_minFeedbackArcSet_of_isOriented` (assuming `D.IsOriented`), together with tournament specializations `index_add_two_le_of_mem_minFeedbackArcSet` and `two_le_sub_of_mem_minFeedbackArcSet`.

---

### 3. Section 5, Theorem 5.4 (`Dettling-Parker_arXiv.tex`, lines 351–353): Tournament Hypothesis in the Directed-Star Criterion

- **Compiled statement (`lines 351–353`)**:
  "Let $D$ be a strongly connected digraph, let $\sigma = v_1, v_2, \ldots, v_n$ be an ordering of the vertices, and let $S$ be a minimum feedback arc set with respect to $\sigma$ such that $D_S$ is a directed star. Let $m$ be the number of feedback intervals of $S$. Then $D$ is $k$-AW if and only if $\gcd(k, m) = 1$."
- **Note**:
  Although Section 5 (`\label{strong}`, "Winnability in Strongly Connected Tournaments") restricts attention to strongly connected tournaments and the proof on line 358 explicitly uses tournament completeness ("Since the vertices in $H_1$ dominate every vertex after $H_1$ besides $v$..."), line 351 writes "strongly connected digraph" in place of "strongly connected tournament". For non-tournament strongly connected oriented digraphs, the conclusion does not hold.
- **Compiling counterexample (`Papers/arxiv_2306_06017/DirectedStar.lean`)**:
  On the directed $4$-cycle `errataThmFiveFourDigraph` (`0 → 1 → 2 → 3 → 0` on `Fin 4`) with identity ordering $\sigma = (0, 1, 2, 3)$ and $S = \{(3, 0)\}$, `errata_thm_five_four_counterexample` and `not_forall_isStronglyConnected_isAlwaysWinnable_iff_gcd_eq_one` prove that $D$ is loopless, oriented, and strongly connected, $S$ is a minimum feedback arc set whose arc-induced subdigraph $D_S$ is a $(1, 0)$-directed star with $m = 2$ feedback intervals ($\{0\}$ and $\{3\}$), and $\gcd(3, 2) = 1$, yet $D$ is not $3$-Always Winnable.
- **Amended theorems (`Papers/arxiv_2306_06017/StarTournament.lean`)**:
  `isAlwaysWinnable_iff_gcd_feedbackIntervalCount_eq_one` and `isAlwaysWinnable_iff_gcd_eq_one_of_feedbackIntervalCount_eq`, establishing the equivalence for every finite strongly connected tournament `D` (`hD : D.IsTournament`) and every $(s, t)$-directed star minimum feedback arc set ($s, t \ge 0$).

---

*(Minor proof-prose typo, not affecting any theorem statement: in the proof of Theorem 5.2 on lines 315 and 321 of `Dettling-Parker_arXiv.tex`, the final-row expression is printed with $+x_{m-1}$ instead of $-x_{m-1}$, whereas the defined matrix $A_m$ on line 240, Lemma 5.1, and the statement of Theorem 5.2 all use the subdiagonal entry $-1$, i.e. $-x_{m-1} + 2 x_m$.)*

## Source & Attribution

- **Title**: *The Lights Out Game on Directed Graphs*
- **Author(s)**: T. Elise Dettling, Darren B. Parker
- **Copyright**: Copyright © 2023 T. Elise Dettling, Darren B. Parker (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.06017 (`arXiv:2306.06017v1`, formalized version `arXiv:2306.06017v1`); DOI: https://doi.org/10.2140/involve.2026.19.33; Involve 19 (2026) 33-50 (Rank #128)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Scope & Foundations

This directory contains a Lean 4 formalization of every definition, algorithm, lemma, proposition, and theorem in T. Elise Dettling and Darren B. Parker, *The Lights Out Game on Directed Graphs* (`arXiv:2306.06017v1`), inside `namespace Papers.arxiv_2306_06017` (exported via `Papers/arxiv_2306_06017/`).

- **Axiomatic foundation**: All declarations are proved unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external `megatheorem` axioms and no unproved conjecture or preprint hypotheses.
- **Canonical carriers**: Directed graphs, tournaments, acyclicity, strongly connected components, matrices, modular arithmetic, and Fibonacci numbers are represented directly on `Digraph V` (`Mathlib.Combinatorics.Digraph.Basic` and `PaperLib.Combinatorics.Digraph.*`), `Matrix` (`Mathlib`), `ZMod k` (`Mathlib`), and `Nat.fib` (`Mathlib.Data.Nat.Fib.Basic`).
- **Statement discrepancies**: Three minor statement omissions in `arXiv:2306.06017v1` (the transpose in Proposition 2.1(1), asymmetry in Proposition 4.1, and the tournament hypothesis in Theorem 5.4) are documented in `## Formalization Notes` alongside compiling finite counterexamples and sharp amended theorems.

---

## Module Map & Main Results

| Module | Paper Section | Principal Formalized Results (`namespace Papers.arxiv_2306_06017`) |
|:--- |:--- |:--- |
| `Defs.lean` | Sections 1–2 | `arcIncidentVerts`, `arcInduced`, `toggleVertex`, `applyToggles`, `IsWinnable`, `isWinnable_iff_exists_list_foldl`, `IsAlwaysWinnable`, `neighborhoodMatrix`, Proposition 2.1 (`isWinnable_iff_exists_transpose_mulVec_eq_neg`, `isWinnable_iff_exists_vecMul_eq_neg`, `isAlwaysWinnable_iff_isUnit_neighborhoodMatrix`), and counterexample `errata_prop_two_one_counterexample` |
| `RowOperations.lean` | Sections 2–3 | Proposition 2.2 (`isUnit_matrix_iff_isUnit_det`, `addRowMultiple`, `det_addRowMultiple`, `swapRows`, `det_swapRows`, `scaleRow`, `det_scaleRow`) and Algorithm 1 (`greedyToggles`, `applyToggles_greedyToggles_eq_zero_of_forall_gt_not_adj`) |
| `Components.lean` | Section 3 | Theorem 3.1 (`isAlwaysWinnable_of_isAcyclic`), Proposition 3.2 (`exists_scc_acyclic_ordering`), Theorem 3.3 (`isAlwaysWinnable_iff_forall_scc`), and multi-component `Fin 4` tournament witness `sccWitnessDigraphFinFour` |
| `FeedbackArcSet.lean` | Section 4 | Ordering-based feedback arc sets (`feedbackArcSetOf`, `IsFeedbackArcSet`, `IsMinFeedbackArcSet`, `IsTailFeedbackVertex`, `IsHeadFeedbackVertex`), counterexample `errata_prop_four_one_counterexample`, and amended Proposition 4.1 (`index_add_two_le_of_mem_minFeedbackArcSet_of_isOriented`, `two_le_sub_of_mem_minFeedbackArcSet`) |
| `PrefixToggling.lean` | Section 4 | Lemma 4.2(1)–(2) (`exists_applyToggles_eq_zero_of_not_isHeadFeedbackVertex`, `prefixLabel`, `eq_neg_prefixLabel_of_not_isHeadFeedbackVertex`, `eq_of_applyToggles_eq_on_not_isHeadFeedbackVertex`) and arc-disjoint $3$-cycle optimality (`isMinFeedbackArcSet_of_disjoint_threeCycles`) |
| `PathMatrix.lean` | Section 5 | Directed-path digraphs (`IsDirectedPathDigraph`), tridiagonal matrix $A_n$ (`pathSystemMatrix`), and explicit row-reduction proof of Lemma 5.1 (`pathRowReduce`, `det_pathRowReduce`, `isUpperTriangular_pathRowReduce`, `det_pathSystemMatrix_eq_fib`) |
| `PathTournament.lean` | Section 5 | Theorem 5.2 (`isAlwaysWinnable_iff_gcd_fib_eq_one`, `isAlwaysWinnable_iff_gcd_fib_ncard_eq_one`) and $7$-vertex strongly connected tournament witness `pathFeedbackTournamentFinSeven` ($m = 3$, $F_5 = 5$) |
| `DirectedStar.lean` | Section 5 | $(s, t)$-directed stars (`IsDirectedStarOf`, `IsDirectedStar`), Lemma 5.3 (`lowerOnesMatrix`, `rowReduceAdjacentUp_lowerOnesMatrix`, `det_lowerOnesMatrix`), feedback intervals (`IsHeadFeedbackInterval`, `IsTailFeedbackInterval`, `IsFeedbackInterval`, `feedbackIntervalCount`), and counterexample `errata_thm_five_four_counterexample` |
| `FeedbackInterval.lean` | Section 5 | Block star system matrix (`starSystemMatrix`), determinant identity $\det(A) = r + s + 1$ (`det_starSystemMatrix`), and star interval count decomposition (`feedbackIntervalCount_eq_of_star_intervals`) |
| `StarTournament.lean` | Section 5 | Amended Theorem 5.4 (`isAlwaysWinnable_iff_gcd_feedbackIntervalCount_eq_one`, `isAlwaysWinnable_iff_gcd_eq_one_of_feedbackIntervalCount_eq`) and $7$-vertex tournament witnesses `starSplitTournamentFinSeven` ($m = 4$) and `starMergedTournamentFinSeven` ($m = 3$) |
