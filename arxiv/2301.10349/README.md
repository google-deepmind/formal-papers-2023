# Rainbow Numbers of $[m] \times [n]$ for $x_1 + x_2 = x_3$ (`arXiv:2301.10349`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

This document records minor statement discrepancies identified while formalizing `FinalDraftJan2023_2.tex` (`arXiv:2301.10349`), together with the amended formulations and machine-checked counterexamples included in the Lean modules.

### 1. Color Disjointness in Lemma  (Section 2, line 509)

- **Source statement**: Lemma  states that if $c$ is a rainbow-free coloring of $[m] \times [n]$ with $m \le n$, then there are no contributing disjoint corners $P = P_v \cup P_h$ in $[m] \times [n]$. In the proof (line 515), the colors $c_3, c_4$ of $P_v$ and $c_5, c_6$ of $P_h$ are asserted to be pairwise distinct.
- **Note**: For an arbitrary rainbow-free coloring (not assumed to be an exact $(m + n + 1)$-coloring), two distinct contributing off-diagonals can share a non-main color, or a non-contributing point of one pair can repeat the color contributed by the other pair. Without color disjointness between $P_v$ and $P_h$, the final intersection $\{2, c_3, c_4\} \cap \{1, c_5, c_6\}$ need not be empty.
- **Resolution & counterexample**:
  - `lem_hor_vert_pairs` (`Papers/arxiv_2301_10349/Preliminaries.lean`) adds the explicit hypothesis `Disjoint ({v₁, v₂}.image c) ({h₁, h₂}.image c)`. In Section 3 (`thm_main3colors`), color disjointness holds automatically because $P_v$ and $P_h$ lie in disjoint diagonal intervals ($L, L+1 \ge m+1$ versus $K-1, K \le m-1$) and $|c(D_m)| = 3$ forces every off-diagonal's non-main color to be unique to that diagonal (`lem_eachdiagcontributes`); in Section 5 (`lem_upperbound_steps`), distinct representative diagonals carry distinct contributed colors (`c_contribDiagRep_ne`).
  - `counterexample_lem_hor_vert_pairs_unrepaired` (`Papers/arxiv_2301_10349/Preliminaries.lean`) verifies that `unrepairedCornerCounterexample` on $[4] \times [4]$ (with $s_2 = 2$) is rainbow-free yet admits the contributing disjoint corner $P_v = \{(3, 1), (2, 1)\}$ (colors $\{3, 4\}$) and $P_h = \{(4, 2), (4, 3)\}$ (colors $\{3, 4\}$).

### 2. Boundary Inequalities for $Y_1$ and $Y_2$ (Section 2, line 436)

- **Source statement**: Preceding Figure , the prose defines $Y_1 = \{(x, y) \in [m] \times [n] : m < x + s_2 \text{ and } y - s_2 < 0\}$ and $Y_2 = \{(x, y) \in [m] \times [n] : x - s_2 < 0 \text{ and } m < y + s_2\}$.
- **Note**: Because $W_1$ requires $x + s_2 \le m$ and $y + s_2 \le n$, and $W_2$ requires $s_2 < x$ and $s_2 < y$, the complementary bottom-left and top-right blocks in Figure  have boundaries $y \le s_2$ (rather than $y - s_2 < 0$, i.e., $y < s_2$), $x \le s_2$ (rather than $x - s_2 < 0$, i.e., $x < s_2$), and $n < y + s_2$ (rather than $m < y + s_2$). With strict $y < s_2$, points with $y = s_2$ and $m < x + s_2$ lie outside both $W$ and the strict-$<$ prose definition of $Y$; symmetrically, with strict $x < s_2$, points with $x = s_2$ and $n < y + s_2$ also fall outside both $W$ and the strict-$<$ prose definition of $Y$; and with $m < y + s_2$ when $m < n$, points with $x < s_2$ and $m - s_2 < y \le n - s_2$ (when $2s_2 \le m$) lie in both $W_1$ and the prose $Y_2$.
- **Resolution & counterexample**:
  - `inBlockY1` and `inBlockY2` (`Papers/arxiv_2301_10349/Preliminaries.lean`) use `p.2 ≤ mainFirstIndex c m 2` in `inBlockY1` alongside both `p.1 ≤ mainFirstIndex c m 2` and `n < p.2 + mainFirstIndex c m 2` in `inBlockY2`, matching Figure  and yielding the partition `inBlockW_or_inBlockY` (with disjointness `not_inBlockY_of_inBlockW`).
  - `counterexample_prose_Y_blocks` (`Papers/arxiv_2301_10349/RainbowNumber.lean`) verifies on `proseYCounterexample` ($m = 4, n = 5, s_2 = 2$) that $(3, 2) \notin W$ fails the strict-$<$ prose inequalities for $Y_1, Y_2$, while $(1, 3) \in W_1$ satisfies the $m$-bound prose inequality for $Y_2$.

### 3. Intermediate Bound in Proposition  and Corollary  (Section 4, lines 679 and 839)

- **Source statement**: In the proof of Proposition  (line 683, assuming $3 \le m \le n$ and $c(\delta) \notin c(D_m)$ for $\delta = (d_1, d_2)$), it is asserted that $|\mathbb{D}_\delta| \ge m + n - 2d_1 - 2d_2$, yielding Inequality `(\ref{ineq3})` ($(4m + 9 - 6\lfloor\log_2(m) + 1\rfloor)/4 \le (2m + 2n + 9 - 6\lfloor\log_2(m) + 1\rfloor)/4 \le d_1 + d_2$). Corollary  (line 839) omits $3 \le m$ in its stated hypotheses ($m \le n$), while its proof invokes Proposition  and Proposition  (which both assume $3 \le m$) and deduces $n \le 13$ from Inequality `(\ref{ineq3})`.
- **Note**:
  - When $2d_1 > m$ or $2d_2 > n$, the boundary strips of $S_\delta = \{\gamma \in [m] \times [n] : \gamma + \delta, \gamma - \delta \notin [m] \times [n]\}$ overlap in the middle of the grid (rows $m - d_1 < x \le d_1$ or columns $n - d_2 < y \le d_2$), so every diagonal can intersect $S_\delta$ and $|\mathbb{D}_\delta|$ can be $0$ even when $m + n - 2d_1 - 2d_2 > 0$. Consequently, for $m \ge 3$, the proof of Proposition  establishes Inequality `(\ref{ineq3})` (and hence the $n \le 13$ bound deduced from it in Corollary ) only when $2d_1 \le m$ and $2d_2 \le n$.
  - Corollary  omits $3 \le m$ from its stated hypotheses even though its proof applies Propositions  and  (which require $3 \le m$); the statement itself still holds for $m \le 2$ vacuously, since $[1] \times [n]$ (and $[0] \times [n]$) admits no jumps and $\mathrm{rb}([2] \times [n], eq) = n + 3$ by Corollary  (so no exact, rainbow-free $(n + 3)$-coloring of $[2] \times [n]$ exists).
- **Resolution & counterexample**:
  - `counterexample_upperleftlem_step` (`Papers/arxiv_2301_10349/JumpBounds.lean`) verifies that for $m = n = 11$ and $\delta = (1, 6)$, $|\mathbb{D}_\delta| = 0 < 11 + 11 - 2 \cdot 1 - 2 \cdot 6 = 8$.
  - `prop_upperleftlem_of_two_mul_le` (`Papers/arxiv_2301_10349/JumpBounds.lean`) establishes Inequality `(\ref{ineq3})` and Proposition  under $2d_1 \le m$ and $2d_2 \le n$; `cor_m_le_10_of_jump` (`Papers/arxiv_2301_10349/JumpDistance.lean`) proves $m \le 10$, $|c(D_m)| = 4$, and $5 \le d_1 + d_2 \le 7$ cleanly across both regimes (handling the boundary regime $2d_1 > m$ or $2d_2 > n$ directly via `not_sum_eq_seven_of_card_eq_four` and `prop_upperboundjumps_aux`); and `thm_nojumpsever` (`Papers/arxiv_2301_10349/NoJumps.lean`) eliminates jumps unconditionally for $3 \le m \le n$ without circularity.
  - `prop_upperleftlem` (`Papers/arxiv_2301_10349/RainbowNumber.lean`, for the boundary $2d_1 > m \lor 2d_2 > n$ regime) and `cor_m_lt_10` (`Papers/arxiv_2301_10349/NoJumps.lean`, handling $m < 2$ directly, $m = 2$ via `cor_m_eq_two`, and $n \le 13$ for $3 \le m$) are completed via `thm_final` / `thm_nojumpsever`.

### 4. Counting Arbitrary Consecutive Pairs vs. Representative Steps in Section 5 (lines 957 and 969)

- **Source statement**: Lemma  and Lemma  count all horizontal pairs $\{\alpha, \beta\}$ and vertical pairs $\{\alpha, \beta\}$ in $[m] \times [n]$ (elements $\alpha \in D_a, \beta \in D_{a+1}$ with $c(\alpha), c(\beta) \notin c(D_m)$).
- **Note**: When a contributing diagonal contains more than one element colored outside $c(D_m)$, multiple distinct horizontal pairs can share the same pair of adjacent columns $(i, i+1)$ even in a rainbow-free coloring with no jumps between distinctly colored non-main elements.
- **Resolution & counterexample**:
  - `counterexample_adjacent_horiz_pairs` (`Papers/arxiv_2301_10349/RainbowNumber.lean`) verifies that `adjacentHorizCounterexample` on $[4] \times [4]$ is rainbow-free and has no jumps between distinctly colored non-main elements, yet admits two distinct horizontal pairs `((4, 1), (4, 2))` and `((3, 1), (3, 2))` in columns $1$ and $2$.
  - To keep the proof of `thm_upperbound` and `thm_final` completely non-circular, `lem_max_hor_vert_steps` and `lem_upperbound_steps` (`Papers/arxiv_2301_10349/RainbowNumber.lean`) select a single representative point `contribDiagRep c m n k` with $c(x_k) \notin c(D_m)$ on each contributing off-diagonal $D_k$ and count horizontal and vertical steps $(x_k, x_{k+1})$ along the resulting monotone lattice path; `lem_upperbound_vert_hor_pairs` and `lem_max_hor_vert_pairs` record the unconditional statements deduced from `thm_final`.

## Source & Attribution

- **Title**: *Rainbow numbers of $[m] \times [n]$ for $x_1 + x_2 = x_3$*
- **Author(s)**: Kean Fallon, Ethan Manhart, Joe Miller, Hunter Rehm, Nathan Warnberg, Laura Zinnel
- **Copyright**: Copyright © 2023 Kean Fallon, Ethan Manhart, Joe Miller, Hunter Rehm, Nathan Warnberg, Laura Zinnel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.10349 (`arXiv:2301.10349v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers the complete mathematical content of `FinalDraftJan2023_2.tex` (`arXiv:2301.10349`, Sections 2–5) in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), proving the main theorem:

$$\mathrm{rb}([m] \times [n], x_1 + x_2 = x_3) = m + n + 1 \quad \text{for all } 2 \le m \le n.$$

Shared 1D and 2D additive rainbow Schur definitions and foundational bounds are stated on canonical types in `PaperLib.Combinatorics.Additive.RainbowSchur.Basic` and `PaperLib.Combinatorics.Additive.RainbowSchur.Grid` (`Finset.gridBox`, `Finset.gridDiag`, `Finset.IsRainbowAddFree`, `Finset.IsExactColoring`, `Finset.rainbowSchurNumber`, `Nat.firstColorIndex`), while all paper-specific definitions, intermediate lemmas, theorems, and counterexamples reside inside `namespace Papers.arxiv_2301_10349`.

## Module Structure

- [`Papers/arxiv_2301_10349/Preliminaries.lean`](Papers/arxiv_2301_10349/Preliminaries.lean): Section 2 — diagonal color sets, contributing off-diagonals, main-diagonal first-appearance positions $s_k$, logarithmic color bounds, lower bound $m + n + 1 \le \mathrm{rb}([m] \times [n])$, $m = 2$ evaluation, $|c(D_m)| \ge 3$ for $3 \le m \le n$, jump geometry and surrounding diagonals $S$, Landing Lemma for sums and differences, block decompositions $W = W_1 \cup W_2$ and $Y = Y_1 \cup Y_2$, and the contributing disjoint corner lemma (`lem_hor_vert_pairs` + `counterexample_lem_hor_vert_pairs_unrepaired`).
- [`Papers/arxiv_2301_10349/ThreeColors.lean`](Papers/arxiv_2301_10349/ThreeColors.lean): Section 3 — proof that every off-diagonal contributes a unique color when $|c(D_m)| = 3$ (`lem_eachdiagcontributes`), elimination of jumps between distinctly colored non-main elements (`lem_3colornojumps`), the $s_3$-block property (`lem_s3block`), and elimination of $|c(D_m)| \le 3$ (`thm_main3colors`).
- [`Papers/arxiv_2301_10349/JumpBounds.lean`](Papers/arxiv_2301_10349/JumpBounds.lean): Section 4 Part 1 — diagonal-avoidance set $\mathbb{D}_\delta$, counterexample to the intermediate bound $|\mathbb{D}_\delta| \ge m + n - 2d_1 - 2d_2$ (`counterexample_upperleftlem_step`), alternating bound (`alternating_lem`), repaired jump-distance lower bound under $2d_1 \le m, 2d_2 \le n$ (`prop_upperleftlem_of_two_mul_le`), surrounding-diagonal jump uniqueness (`lem_jump_with_alpha`, `lem_jump_with_beta`), and least-index color representatives $G$ (`lem_G`).
- [`Papers/arxiv_2301_10349/JumpDistance.lean`](Papers/arxiv_2301_10349/JumpDistance.lean): Section 4 Part 2 — surrounding-diagonal cardinality bounds (`prop_upperboundjumps_aux`), boundary distance-$7$ elimination (`not_sum_eq_seven_of_card_eq_four`), logarithmic jump-distance upper bound (`prop_upperboundjumps`), and reduction of any jump to $m \le 10$, $|c(D_m)| = 4$, and $5 \le d_1 + d_2 \le 7$ (`cor_m_le_10_of_jump`).
- [`Papers/arxiv_2301_10349/NoJumps.lean`](Papers/arxiv_2301_10349/NoJumps.lean): Section 4 Part 3 — proof of $2m - t = b$ (`lem_2m_sub_t_eq_b`), the general no-jumps theorem for $3 \le m \le n$ (`thm_nojumpsever`), and Corollary  (`cor_m_lt_10`).
- [`Papers/arxiv_2301_10349/RainbowNumber.lean`](Papers/arxiv_2301_10349/RainbowNumber.lean): Section 5 — consecutive contributing off-diagonal lower bound (`lem_consecutivecontributing`), non-circular monotone representative-path step bounds (`lem_max_hor_vert_steps`, `lem_upperbound_steps`), the $8 \le m \le n$ upper bound (`thm_upperbound`), the main theorem $\mathrm{rb}([m] \times [n]) = m + n + 1$ (`thm_final`), unconditional forms of earlier propositions, and formalization notes/counterexamples (`## Formalization Notes`).
- [`Papers/arxiv_2301_10349/`](Papers/arxiv_2301_10349/): top-level module importing and exporting all components.
