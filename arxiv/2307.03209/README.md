# Formalization of `arXiv:2307.03209v1` — Laplacian Spectra of Semigraphs

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Pralhad M. Shinde, *Laplacian Spectra of Semigraphs* (`arXiv:2307.03209v1`,
submitted July 2023). All definitions, theorems, counterexamples, and sharp repairs are proved
under standard Lean axioms inside `namespace Papers.arxiv_2307_03209` and exported by
[`Papers/arxiv_2307_03209/`](Papers/arxiv_2307_03209/).

## Scope & Summary

Every compiled mathematical definition, worked example, observation, lemma, remark, and theorem of
`main.tex` is formalized under standard Lean axioms:

- **Preliminaries & Matrix Definitions**: ordered semigraph edges modulo reversal (`SemigraphEdge`),
  semigraphs (`Semigraph`, Definition 1.1), vertex and edge classifications, graph skeleton `G^S`,
  edge-chain connectivity (Definition 1.3) and its equivalence with adjacency-graph connectivity,
  adjacency matrix `A` (Definition 1.4), degree matrix `D`, Laplacian `L = D - A`, signless
  Laplacian `Q = D + A`, and per-edge decompositions `L = ∑ L_e`, `Q = ∑ Q_e`.
- **Section 2 (Positive Semidefiniteness & Algebraic Connectivity)**: worked 7-vertex example
  (Examples 1.2 and 2.1, with exact corrected entries), quadratic forms for 2-vertex edges
  (Observation 2.2) and length-`≥ 3` edges (Lemma 2.3), positive semidefiniteness of `L`
  (Theorem 2.4) and `Q` (Remark 2.5), and algebraic connectivity `G connected ↔ λ₂ > 0`
  (Theorem 2.6).
- **Section 3 (Largest Eigenvalue Bounds — Repairs & Counterexamples)**: the literal printed
  statements of Theorems 3.1 and 3.3 are false for general connected semigraphs with partial half
  or quarter edges (see [Formalization Notes](#formalization-notes)). Both literal statements are formally refuted
  under all standing hypotheses (`not_theorem_3_1_literal`, `not_theorem_3_3_literal`) alongside
  non-vacuity witnesses and sharp repairs covering general semigraphs, quarter-edge-free
  semigraphs, weighted common neighbors `C_w(i, j)`, and full-edge semigraphs / ordinary graphs
  (Remarks 3.2 and 3.4).
- **Section 4 (Spectra of Special Semigraphs)**: exact Laplacian matrices, characteristic
  polynomials, and complete eigenvalue multiplicities for the star semigraph `S^3_{2, n}`
  (Lemma 4.1) and the rooted 3-uniform semigraph tree `T^3_n` (Lemma 4.2).

## Module Map

| Module | Contents |
| --- | --- |
| [`Papers/arxiv_2307_03209/`](Papers/arxiv_2307_03209/) | Top-level export umbrella |
| [`Edge.lean`](Papers/arxiv_2307_03209/Edge.lean) | `SemigraphEdge`, reversal quotient, `IsEnd`, `IsMiddle`, `edgeDist`, `ConsecAdj` |
| [`Defs.lean`](Papers/arxiv_2307_03209/Defs.lean) | `Semigraph`, vertex/edge types, `IsConnected`, `adjMatrix`, `laplacianMatrix`, `signlessLaplacianMatrix`, `laplacianEigenvalues`, `maxDegree` |
| [`LaplacianPSD.lean`](Papers/arxiv_2307_03209/LaplacianPSD.lean) | Observation 2.2, Lemma 2.3, Theorem 2.4, Remark 2.5, Theorem 2.6, Examples 1.2 & 2.1 |
| [`EigenvalueBounds.lean`](Papers/arxiv_2307_03209/EigenvalueBounds.lean) | Exact Cholesky/Rayleigh lower bound, repaired Theorems 3.1 & 3.3, degree decomposition, full-edge graph specializations (Remarks 3.2 & 3.4) |
| [`StarSpectra.lean`](Papers/arxiv_2307_03209/StarSpectra.lean) | Eigenvalue–characteristic polynomial bridge, `starSemigraph` (`S^3_{2, n}`), Lemma 4.1, `n = 5` spectral bound |
| [`TreeSpectra.lean`](Papers/arxiv_2307_03209/TreeSpectra.lean) | `rootedTreeSemigraph` (`T^3_n`), exact Laplacian entries, Lemma 4.2 |
| [`Counterexamples.lean`](Papers/arxiv_2307_03209/Counterexamples.lean) | Formal disproofs `not_theorem_3_1_literal` (`S^3_{2, 5}`) and `not_theorem_3_3_literal` (`cyclicCounterexample` on `Fin 20`) |

## Paper-to-Lean Correspondence

| Paper Reference (`main.tex`) | Lean Declaration (`Papers.arxiv_2307_03209.*`) |
| --- | --- |
| Definition 1.1 (`main.tex:60-71`) | `SemigraphEdge`, `Semigraph` |
| Examples 1.2 & 2.1 (`main.tex:79-105, 132-143`) | `exampleSemigraph`, `exampleSemigraph_isPureEnd_iff`, `exampleSemigraph_isMiddleEnd_iff`, `exampleSemigraph_laplacianMatrix` |
| Definition 1.3 (`main.tex:106-108`) | `Semigraph.IsConnected`, `Semigraph.isConnected_iff_adjGraph_connected` |
| Definition 1.4 (`main.tex:117-126`) | `Semigraph.edgeWeight`, `Semigraph.adjMatrix`, `Semigraph.degree` |
| Observation 2.2 (`main.tex:150-166`) | `Semigraph.edgeLaplacianMatrix_quadForm_length_two` (+ `_pureEnd`, `_middleEnd`, `_half`) |
| Lemma 2.3 (`main.tex:169-242`) | `Semigraph.edgeLaplacianMatrix_quadForm_of_length_ge_three`, `Semigraph.edgeLaplacianMatrix_quadForm_of_length_ge_three_range` |
| Theorem 2.4 (`main.tex:244-265`) | `Semigraph.laplacianMatrix_posSemidef`, `Semigraph.laplacianEigenvalues_nonneg` |
| Remark 2.5 (`main.tex:266-270`) | `Semigraph.signlessLaplacianMatrix_quadForm`, `Semigraph.signlessLaplacianMatrix_posSemidef` |
| Theorem 2.6 (`main.tex:274-289`) | `Semigraph.laplacianEigenvalues_zero`, `Semigraph.isConnected_iff_second_laplacianEigenvalue_pos` |
| Theorem 3.1 & Remark 3.2 (`main.tex:293-313`) | `not_theorem_3_1_literal`, `Semigraph.maxLaplacianEigenvalue_ge_maxDegree_add_sq_div`, `Semigraph.maxLaplacianEigenvalue_ge_maxDegree_add_quarter`, `Semigraph.maxLaplacianEigenvalue_ge_maxDegree_add_half`, `Semigraph.maxLaplacianEigenvalue_ge_maxDegree_add_one_of_full` |
| Theorem 3.3 & Remark 3.4 (`main.tex:314-359`) | `not_theorem_3_3_literal`, `Semigraph.degree_eq_sum_parts`, `Semigraph.exists_adj_maxLaplacianEigenvalue_le_weighted`, `Semigraph.exists_adj_maxLaplacianEigenvalue_le_sum_min`, `Semigraph.exists_adj_maxLaplacianEigenvalue_le_literal_of_full` |
| Lemma 4.1 (`main.tex:406-434`) | `starSemigraph`, `starSemigraph_laplacianMatrix_apply`, `starSemigraph_charpoly`, `starSemigraph_spectrum_multiplicities` |
| Lemma 4.2 (`main.tex:473-503`) | `rootedTreeSemigraph`, `rootedTreeSemigraph_laplacianMatrix_apply`, `rootedTreeSemigraph_charpoly`, `rootedTreeSemigraph_spectrum_multiplicities` |

## Source & Attribution

- **Title**: *Laplacian Spectra of Semigraphs*
- **Author(s)**: Pralhad M. Shinde
- **Copyright**: Copyright © 2023 Pralhad M. Shinde (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.03209v1 (`arXiv:2307.03209v1`, submitted July 2023); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

This section records mathematical discrepancies found in the compiled LaTeX source
(`main.tex`) of Pralhad M. Shinde, *Laplacian Spectra of Semigraphs*
(`arXiv:2307.03209v1`, July 2023), together with the corresponding formal counterexamples and sharp
repairs proved under standard Lean axioms in `Papers/arxiv_2307_03209/`.

### 1. Theorem 3.1 (`main.tex:293-310`): Overstated Lower Bound on `λₙ`

- **Source statement (`main.tex:293-295`)**: For any semigraph $G = (V, E)$ with at least one edge,
  $\lambda_n \ge \Delta + 1$, where $\Delta$ is the largest vertex degree.
- **Discrepancy**: The proof at `main.tex:305` asserts $\sum_{i=2}^n l_{i1}^2 \ge \sum_{i=2}^n |l_{i1}|$.
  This inequality holds whenever every nonzero off-diagonal entry satisfies $|l_{i1}| \ge 1$ (e.g.,
  for ordinary graphs and full-edge semigraphs), but fails for partial half edges ($|l_{i1}| = 1/2$,
  where $(1/2)^2 = 1/4 < 1/2$) and quarter edges ($|l_{i1}| = 1/4$, where $(1/4)^2 = 1/16 < 1/4$).
- **Formal counterexample**: On the connected 8-vertex star semigraph $S^3_{2, 5}$
  (`Papers.arxiv_2307_03209.starSemigraph 5`), the maximum degree is $\Delta = 9/2$
  (`starSemigraph_five_maxDegree`) while the largest Laplacian eigenvalue is
  $\lambda_8 = 3 + \sqrt{5} \approx 5.236 < 11/2 = \Delta + 1$
  (`starSemigraph_five_maxEigenvalue_lt`). The literal statement under all standing hypotheses
  ($|V| \ge 2$, connected, nonempty edge set) is formally refuted in
  `Papers.arxiv_2307_03209.not_theorem_3_1_literal` (with non-vacuity witness
  `Papers.arxiv_2307_03209.theorem_3_1_standing_hypotheses_nonvacuous`).
- **Sharp repairs proved in `EigenvalueBounds.lean`**:
  - Exact bound from `main.tex:303`:
    $\lambda_n \ge \Delta + \frac{1}{\Delta} \sum_{v \ne v_0} a_{v_0 v}^2$ for any maximum-degree
    vertex $v_0$ (`Semigraph.maxLaplacianEigenvalue_ge_maxDegree_add_sq_div`).
  - Universal semigraph bound: $\lambda_n \ge \Delta + \frac{1}{4}$
    (`Semigraph.maxLaplacianEigenvalue_ge_maxDegree_add_quarter`).
  - Quarter-edge-free semigraphs: $\lambda_n \ge \Delta + \frac{1}{2}$
    (`Semigraph.maxLaplacianEigenvalue_ge_maxDegree_add_half`).
  - Full-edge semigraphs (and any semigraph whose maximum-degree vertex has no incident partial
    half or quarter edges, recovering Remark 3.2 at `main.tex:311-313`): $\lambda_n \ge \Delta + 1$
    (`Semigraph.maxLaplacianEigenvalue_ge_maxDegree_add_one_of_no_half_quarter`,
    `Semigraph.maxLaplacianEigenvalue_ge_maxDegree_add_one_of_full`).

### 2. Theorem 3.3 (`main.tex:316, 319-356`): Missing Weights in `C(i, j)`

- **Source statement (`main.tex:316, 319-322`)**: Defines
  $C(i, j) = C_S(i, j) + C_{1/2}(i, j) + C_{1/4}(i, j) + \sum_{l=2}^{r-1} l C_l(i, j)$ and states
  $\lambda_n \le \max \{d_i + d_j - C(i, j)\}$.
- **Discrepancy**: The definition on `main.tex:316` omits the weight factors $1/2$ and $1/4$ on
  $C_{1/2}(i, j)$ and $C_{1/4}(i, j)$, whereas the proof derivation on `main.tex:350-351` actually
  produces the weighted quantity
  $C_w(i, j) = C_S(i, j) + \frac{1}{2} C_{1/2}(i, j) + \frac{1}{4} C_{1/4}(i, j) + \sum_{l=2}^{r-1} l C_l(i, j)$.
  (In addition, `main.tex:345` swaps the subscripts $i$ and $j$ on $d^l_j$ and $d^l_i$ before
  combining them correctly at `main.tex:350-351`.)
- **Formal counterexample**: On the connected 20-vertex cyclic semigraph `cyclicCounterexample`
  whose edges are the 20 triples $(i, i + 1, i + 3) \bmod 20$ together with all remaining vertex
  pairs as quarter edges, every vertex has degree $37/4$ (`cyclicCounterexample_degree`), the
  alternating vector $v_k = (-1)^k$ is a Laplacian eigenvector with eigenvalue $13 \le \lambda_{20}$
  (`cyclicCounterexample_alt_eigenvector`,
  `thirteen_le_cyclicCounterexample_maxLaplacianEigenvalue`), and pigeonhole yields
  $C_{1/4}(i, j) \ge 6$ for every pair $(i, j)$, giving
  $d_i + d_j - C(i, j) \le 25/2 < 13 \le \lambda_{20}$ (`cyclicCounterexample_literal_bound_le`).
  The literal statement is formally refuted in
  `Papers.arxiv_2307_03209.not_theorem_3_3_literal` (with non-vacuity witness
  `Papers.arxiv_2307_03209.theorem_3_3_standing_hypotheses_nonvacuous`).
- **Sharp repairs proved in `EigenvalueBounds.lean`**:
  - Weighted common-neighbor bound matching `main.tex:350-351`:
    $\exists i \sim j,\ \lambda_n \le d_i + d_j - C_w(i, j)$
    (`Semigraph.exists_adj_maxLaplacianEigenvalue_le_weighted`).
  - Stronger pairwise-minimum bound:
    $\exists i \sim j,\ \lambda_n \le d_i + d_j - \sum_k \min(a_{ik}, a_{jk})$
    (`Semigraph.exists_adj_maxLaplacianEigenvalue_le_sum_min`).
  - Full-edge semigraphs (recovering Remark 3.4 at `main.tex:357-359`): $C_w(i, j) = C(i, j)$ and
    $\exists i \sim j,\ \lambda_n \le d_i + d_j - C(i, j)$
    (`Semigraph.exists_adj_maxLaplacianEigenvalue_le_literal_of_full`).

### 3. Example 1.2 (`main.tex:79-82, 105`) and Example 2.1 (`main.tex:132-143`)

- **Source text**: For $V = \{w_1,\dots,w_7\}$ and
  $E = \{(w_1,w_2,w_3,w_4), (w_2,w_5,w_6), (w_3,w_7,w_6), (w_5,w_7)\}$, `main.tex:105` describes
  $w_3$ as a pure middle vertex and $(w_2, w_6)$ as a partial half edge of $(w_2, w_5, w_6)$, and
  the matrix display in Example 2.1 (`main.tex:134-142`) prints $+2$ at entry $(w_2, w_6)$, $-1$ at
  entries $(w_3, w_7)$ and $(w_7, w_3)$, $7$ at $(w_3, w_3)$, and $2.25$ at $(w_7, w_7)$.
- **Discrepancy**: Because $w_3$ is a middle vertex of $(w_1, w_2, w_3, w_4)$ and an end vertex of
  $(w_3, w_7, w_6)$, $w_3$ is a middle-end vertex rather than a pure middle vertex
  (`exampleSemigraph_w3_isMiddleEnd`, `exampleSemigraph_w3_not_isPureMiddle`). Consequently
  $(w_3, w_7)$ is a partial half edge of weight $1/2$ (not $1$), so $L_{3, 7} = L_{7, 3} = -1/2$,
  $d_3 = 13/2$ (not $7$), and $d_7 = 7/4$ (not $9/4$). Furthermore, the partial half edge of
  $(w_2, w_5, w_6)$ is $(w_2, w_5)$ (not $(w_2, w_6)$, which has distance $2$), and entry
  $(w_2, w_6)$ of $L$ is $-2$ (not $+2$). All 49 exact entries of $L$ are verified in
  `exampleSemigraph_laplacianMatrix` (`LaplacianPSD.lean`).

### 4. Laplacian Matrix Display for `T^3_n` (`main.tex:460-470`)

- **Source text**: The displayed matrix $L(T^3_n)$ at `main.tex:460-470` prints positive
  off-diagonal entries $+1$ and $+2$ instead of $-1$ and $-2$.
- **Discrepancy**: Since $L = D - A$, the nonzero off-diagonal entries of $L(T^3_n)$ are $-1$ and
  $-2$ (consistent with the characteristic matrix $\lambda I - L$ at `main.tex:480-491` and Lemma
  4.2, which are both correct). The exact signed entries are proved in
  `rootedTreeSemigraph_laplacianMatrix_apply` (`TreeSpectra.lean`).
