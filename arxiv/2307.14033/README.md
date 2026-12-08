# $3$-Neighbor Bootstrap Percolation on Grids (`arXiv:2307.14033v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jaka Hedžet and Michael A. Henning, *"$3$-Neighbor bootstrap percolation on grids"* (`arXiv:2307.14033v1`), proved in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and zero `sorry`s. All paper declarations live inside `namespace Papers.arxiv_2307_14033`.

## Formalization Notes

The following four statement discrepancies appear in the compiled text of Jaka Hedžet and Michael A. Henning, *"$3$-Neighbor bootstrap percolation on grids"* (`arXiv:2307.14033v1`, dated `2023-07-26`). Each item below cites the source location, explains the discrepancy, and identifies the compiling Lean counterexample and amended statement.

### 1. Boundary non-consecutiveness lemma (Lemma 3.4)

- **Source location**: `main.tex`, Section 3, Lemma 3.4 (line 250, `arXiv:2307.14033v1`, 2023-07-26).
- **Note**: Lemma 3.4 is stated for all $m, n \in \mathbb{N}$ (under the paper's standing boundary-vertex convention $n, m \ge 2$). However, for $G = P_2 \mathbin{\square} P_3$, every vertex lies on the boundary and $m(G, 3) = 5$: every minimum $3$-percolating set contains all four degree-$2$ corners together with one degree-$3$ midpoint, which forms three consecutive collinear boundary vertices centered at that degree-$3$ vertex. (In the proof at line 252, swapping a middle vertex $v$ for its third neighbor $x$ assumes $x$ is an interior vertex of degree $4$, which fails when $n \le 2$ or $m \le 2$ or when $v$ is a corner.)
- **Counterexample in Lean**:
  - `Papers.arxiv_2307_14033.percolationNumber_three_pathBox_two_three` and `Papers.arxiv_2307_14033.not_exists_min_pathBox_two_three_no_consec_boundary` in [Prelim.lean](Papers/arxiv_2307_14033/Prelim.lean).
- **Amended statement in Lean**:
  - `Papers.arxiv_2307_14033.exists_min_three_grid_no_consec_nonCorner` in [Prelim.lean](Papers/arxiv_2307_14033/Prelim.lean), restricting to $n, m \ge 3$ and forbidding three consecutive boundary vertices centered at a non-corner boundary vertex (which strictly implies no three consecutive collinear boundary vertices along any side).

### 2. Sign reversal in Claim 2

- **Source location**: `main.tex`, Section 3.1, Claim 2 (line 511, `arXiv:2307.14033v1`, 2023-07-26).
- **Note**: Claim 2 states $S \cap \{a_2, c_2\} \neq \emptyset$ for an extremal minimum $3$-percolating set $S$ of $P_3 \mathbin{\square} P_m$ ($m \ge 4$), whereas the proof immediately below assumes $S \cap \{a_2, c_2\} \neq \emptyset$ for contradiction and proves $S \cap \{a_2, c_2\} = \emptyset$, which is then applied in subsequent steps.
- **Counterexample in Lean**:
  - `Papers.arxiv_2307_14033.grid3_claim2_counterexample` in [Grid3xm.lean](Papers/arxiv_2307_14033/Grid3xm.lean), exhibiting `targetSet3 4` on $P_3 \mathbin{\square} P_4$ satisfying `IsOptimalMinSet3` with `(0, 1) ∉ S ∧ (2, 1) ∉ S`.
- **Amended statement in Lean**:
  - `Papers.arxiv_2307_14033.grid3_claim2_repaired` in [Grid3xm.lean](Papers/arxiv_2307_14033/Grid3xm.lean), proving `(0, 1) ∉ S ∧ (2, 1) ∉ S` ($S \cap \{a_2, c_2\} = \emptyset$).

### 3. Sign reversal in Claim 4

- **Source location**: `main.tex`, Section 3.1, Claim 4 (line 766, `arXiv:2307.14033v1`, 2023-07-26).
- **Note**: Claim 4 states $S \cap \{a_4, c_4\} \neq \emptyset$ for an extremal minimum $3$-percolating set $S$ of $P_3 \mathbin{\square} P_m$ ($m \ge 6$), whereas the proof and downstream uniqueness argument establish and use $S \cap \{a_4, c_4\} = \emptyset$.
- **Counterexample in Lean**:
  - `Papers.arxiv_2307_14033.grid3_claim4_counterexample` in [Grid3xm.lean](Papers/arxiv_2307_14033/Grid3xm.lean), exhibiting `targetSet3 6` on $P_3 \mathbin{\square} P_6$ satisfying `IsOptimalMinSet3` with `(0, 3) ∉ S ∧ (2, 3) ∉ S`.
- **Amended statement in Lean**:
  - `Papers.arxiv_2307_14033.grid3_claim4_repaired` in [Grid3xm.lean](Papers/arxiv_2307_14033/Grid3xm.lean), proving `(0, 3) ∉ S ∧ (2, 3) ∉ S` ($S \cap \{a_4, c_4\} = \emptyset$).

### 4. Interior column bound in Claim 11(b)

- **Source location**: `main.tex`, Section 3.3, Claim 11(b) (line 2228, `arXiv:2307.14033v1`, 2023-07-26).
- **Note**: Item (b) states $|S \cap V_i| \ge 2$ for all $2 \le i \le m - 1$ by citing Corollary 3.3(b), which gives only $|S \cap V_i| \ge 1$ (and indeed $|S \cap V_i| \ge 1$ is the bound actually cited in the proofs of Claim 11(d) at lines 2239 and 2245 and Claim 12 at line 2258). On $P_4 \mathbin{\square} P_5$, the minimum $3$-percolating set of size $11$ shown in Figure 12(a) avoids three consecutive boundary vertices and has $|S \cap V_2| = 1 < 2$.
- **Counterexample in Lean**:
  - `Papers.arxiv_2307_14033.grid4_claim11b_counterexample` in [Grid4xmLower.lean](Papers/arxiv_2307_14033/Grid4xmLower.lean), showing `targetFour5` on $P_4 \mathbin{\square} P_5$ is a minimum $3$-percolating set satisfying `NoThreeConsecNonCornerBoundary` with `gridColCard targetFour5 1 = 1`.
- **Amended statement in Lean**:
  - `Papers.arxiv_2307_14033.grid4_claim11b_repaired` in [Grid4xmClaim11.lean](Papers/arxiv_2307_14033/Grid4xmClaim11.lean), proving `1 ≤ gridColCard S j` for every $3$-percolating finset `S` and column `j < m`.

## Source & Attribution

- **Title**: $3$-Neighbor bootstrap percolation on grids
- **Authors**: Jaka Hedžet and Michael A. Henning
- **Copyright**: Copyright © 2023 Jaka Hedžet and Michael A. Henning (retained by the authors under CC BY 4.0)
- **Source**: <https://arxiv.org/abs/2307.14033> (`arXiv:2307.14033v1`, dated `2023-07-26`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0), <https://creativecommons.org/licenses/by/4.0/> (full legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: The source paper is provided without warranties of any kind (see Section 5 of CC BY 4.0 at <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (all `.lean` modules under `Papers/arxiv_2307_14033/` and `Papers/arxiv_2307_14033/`, together with `README.md`) is an AI-generated adaptation translating the mathematical definitions, theorem statements, and proofs of the source preprint into Lean 4. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers every theorem, lemma, corollary, claim, and subclaim of `arXiv:2307.14033v1` (`2023-07-26`), built directly on canonical simple-graph and rectangular-grid definitions (`SimpleGraph.percolationClosure`, `SimpleGraph.IsPercolatingSet`, `SimpleGraph.percolationNumber`, `SimpleGraph.pathGraph n □ SimpleGraph.pathGraph m`, `Combinatorics.Grid.rectGridGraph`):

- **Preliminary forbidden-subgraph criteria** (Section 3, Lemma 3.1, Corollaries 3.2–3.3, Lemma 3.4): general $r$-forbidden subgraph intersection, boundary-to-boundary paths, cycles, adjacent boundary pairs, row/column fibers, $4$-cycles, and the repaired boundary non-consecutiveness lemma (`n, m ≥ 3`, non-corner middle vertices).
- **$3 \times m$ grids** (Theorem 2.1, Section 3.1, Claims 1–4): exact $3$-percolation number $m(P_3 \mathbin{\square} P_m, 3)$ for all $m \ge 3$ ($3(m+1)/2 - 1$ for odd $m$, $3m/2 + 1$ for even $m$).
- **$5 \times m$ grids** (Theorem 2.2, Section 3.2, Claims 5–10 and Claims 9.1–9.4): exact $3$-percolation number $m(P_5 \mathbin{\square} P_m, 3)$ for all $m \ge 5$ ($2m + 2$ for odd $m$, $2m + 3$ for even $m$).
- **$4 \times m$ grids** (Theorem 2.3, Section 3.3, Theorems 3.5–3.6, Claims 11–17): bounds
  $$
  \left\lfloor \frac{5(m+1)}{3} \right\rfloor + 1 \le m(P_4 \mathbin{\square} P_m, 3) \le \left\lfloor \frac{5(m+1)}{3} \right\rfloor + 2
  $$
  for all $m \ge 4$, sharpening to equality at $\Phi_m(G) = 1$ for $m \in \{5, 7, 11\}$.

Four minor statement discrepancies in `arXiv:2307.14033v1` are amended in the formalized statements and accompanied by compiling Lean counterexamples; see `## Formalization Notes`.

## Module Map

| Module | Source section / results | Main declarations |
|:--- |:--- |:--- |
| [Papers/arxiv_2307_14033/](Papers/arxiv_2307_14033/) | Umbrella re-export | Re-exports all fifteen submodules |
| [Prelim.lean](Papers/arxiv_2307_14033/Prelim.lean) | Section 3 (Lemma 3.1, Corollaries 3.2–3.3, Lemma 3.4) | `percolatingSet_inter_nonempty_of_forbidden`, `isForbiddenSubgraph_three_of_path_boundary_boxProd`, `isForbiddenSubgraph_three_of_cycle_boxProd`, `isForbiddenSubgraph_three_of_p2_boundary_boxProd`, `isForbiddenSubgraph_three_of_col_fiber_boxProd`, `isForbiddenSubgraph_three_of_row_fiber_boxProd`, `isForbiddenSubgraph_three_of_c4_boxProd`, `exists_min_three_grid_no_consec_nonCorner`, `not_exists_min_pathBox_two_three_no_consec_boundary` |
| [Grid3xmSetup.lean](Papers/arxiv_2307_14033/Grid3xmSetup.lean) | Section 3.1 setup | `aOdd3`, `bEven3`, `cOdd3`, `IsOptimalMinSet3`, `exists_isOptimalMinSet3`, `targetSet3`, `card_targetSet3`, `isPercolatingSet_targetSet3` |
| [Grid3xmSymmetry.lean](Papers/arxiv_2307_14033/Grid3xmSymmetry.lean) | Section 3.1 symmetry & swap lemmas | `isOptimalMinSet3_image_revRow`, `corners_mem_of_isMin`, `b0_blast_notMem`, `resolve_row_triple_in_swap` |
| [Grid3xmSwap.lean](Papers/arxiv_2307_14033/Grid3xmSwap.lean) | Section 3.1 odd-column forcing | `grid3_b_odd_mem_of_prev_even` |
| [Grid3xm.lean](Papers/arxiv_2307_14033/Grid3xm.lean) | Theorem 2.1; Section 3.1 (Claims 1–4) | `grid3_claim1`, `grid3_claim2_repaired`, `grid3_claim2_counterexample`, `grid3_claim3`, `grid3_claim4_repaired`, `grid3_claim4_counterexample`, `eq_targetSet3_of_isOptimalMinSet3`, `percolationNumber_three_pathBox_three` |
| [Grid5xmConstructions.lean](Papers/arxiv_2307_14033/Grid5xmConstructions.lean) | Section 3.2 constructions | `exists_mem_chain_shift`, `targetOdd5`, `card_targetOdd5`, `isPercolatingSet_targetOdd5`, `targetEven5`, `card_targetEven5`, `isPercolatingSet_targetEven5` |
| [Grid5xmLower.lean](Papers/arxiv_2307_14033/Grid5xmLower.lean) | Section 3.2 (Claims 5–8) | `grid5_claim5a`, `grid5_claim5b`, `grid5_claim6`, `grid5_claim7`, `grid5_claim8` |
| [Grid5xmEvenBase.lean](Papers/arxiv_2307_14033/Grid5xmEvenBase.lean) | Section 3.2 (Claim 9.1) | `grid5_subclaim9_1` |
| [Grid5xmSubclaims.lean](Papers/arxiv_2307_14033/Grid5xmSubclaims.lean) | Section 3.2 (Claims 9.2–9.3) | `grid5_subclaim9_2`, `grid5_subclaim9_3` |
| [Grid5xm.lean](Papers/arxiv_2307_14033/Grid5xm.lean) | Theorem 2.2; Section 3.2 (Claim 9.4, Claims 9–10) | `grid5_subclaim9_4`, `grid5_claim9`, `grid5_claim10`, `percolationNumber_three_pathBox_five` |
| [Grid4xmClaim11.lean](Papers/arxiv_2307_14033/Grid4xmClaim11.lean) | Section 3.3 (Claim 11(a)–(c)) | `grid4_claim11a`, `grid4_claim11b_repaired`, `grid4_claim11c` |
| [Grid4xmLower.lean](Papers/arxiv_2307_14033/Grid4xmLower.lean) | Section 3.3 (Theorem 3.5, Claim 11(d), Claims 12–14) | `grid4_claim11d`, `grid4_claim12`, `grid4_claim13`, `grid4_claim14`, `grid4_lower_bound`, `targetFour5`, `grid4_claim11b_counterexample` |
| [Grid4xmSpecial.lean](Papers/arxiv_2307_14033/Grid4xmSpecial.lean) | Section 3.3 special sets ($m=7,11$) | `targetFour7`, `card_targetFour7`, `isPercolatingSet_targetFour7`, `targetFour11`, `card_targetFour11`, `isPercolatingSet_targetFour11` |
| [Grid4xmChain.lean](Papers/arxiv_2307_14033/Grid4xmChain.lean) | Section 3.3 alternating chains (Claim 15) | `blockX`, `blockY`, `altChainXY`, `col0Four`, `targetFourMod2`, `grid4_claim15` |
| [Grid4xm.lean](Papers/arxiv_2307_14033/Grid4xm.lean) | Theorem 2.3; Section 3.3 (Theorem 3.6, Claims 16–17) | `tailMod1`, `targetFourMod1`, `tailMod0`, `targetFourMod0`, `grid4_claim16`, `grid4_claim17`, `grid4_upper_bound`, `percolationNumber_three_pathBox_four` |
