# Lean 4 Formalization of `arXiv:2312.04797`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Distribution of signless Laplacian eigenvalues and graph invariants*
- **Author(s)**: Leyou Xu, Bo Zhou
- **Copyright**: Copyright © 2024 Leyou Xu, Bo Zhou (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.04797 (`arXiv:2312.04797v2`); DOI: https://doi.org/10.1016/j.laa.2024.06.019; Linear Algebra and its Applications
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification Status

All compiled definitions, intermediate lemmas, main theorems, corollaries, claims, sharpness remarks, and proof arguments of `main.tex` (`arXiv:2312.04797v2`) are formalized in Lean 4 inside `namespace Papers.arxiv_2312_04797` and verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external axiomatized theorems and no unproved hypothesis assumptions. In particular, the cited external bound `[Theorem 4]{GH}` of Ghodrati and Hosseinzadeh is proved from first principles (`signlessLapEigenvalues_le_card_sub_three_of_minDegree`).

Four statement or proof-step discrepancies found in the literal preprint text are refuted by compiling counterexamples on genuine `SimpleGraph` and matrix carriers and paired with verified repairs; see [Formalization Notes](#formalization-notes) for full details.

## Module Map

Package modules: [`Papers/arxiv_2312_04797/`](Papers/arxiv_2312_04797/) (`Papers.arxiv_2312_04797`).

- [`Defs.lean`](Papers/arxiv_2312_04797/Defs.lean): Complete graph minus one edge (`completeGraphMinusEdge`), extremal diameter families $G_{n, d, r, a}$ (`graphGndra`) and $G_{n, d, t}$ (`graphGndt`), longest path length (`longestPathLength`), and diametral paths (`IsDiametralPath`, `exists_diametral_path`), together with symmetry, connectedness, diameter, and edge-deletion isomorphisms.
- [`EquitableAndDiamThree.lean`](Papers/arxiv_2312_04797/EquitableAndDiamThree.lean): Matrix and signless Laplacian interlacing (`weyl_inequality`, `cauchy_interlacing`, `signlessLap_edge_interlacing`, `signlessLap_vertex_delete_bound`), equitable quotient matrices (`signlessQuotientMatrix`, `IsEquitableSignlessPartition`, `equitable_quotient_spectrum_subset`, and the `pawGraph` counterexample to strictly upper-triangular equitability), $G_{6, 3, 1, 1}$, $G_{6, 3, 2, 1}$, $G_{n, 3, 2, a}$, and $G_{n, 3, 2}$ spectral analyses, and the diameter-three theorem (`signlessLapEigenvalueCount_diam_three_ge_two`) with $7$-vertex sharpness witnesses (`exists_diam_three_fin_seven_sharpness_witnesses`).
- [`DiameterExtremal.lean`](Papers/arxiv_2312_04797/DiameterExtremal.lean): Canonical spectral bridges for $C_n$, $P_n$, and $K_n - e$ (`range_signlessLapEigenvalues_cycleGraph`, `signlessLapEigenvalues_pathGraph_lt_four`, `signlessLapEigenvalues_top_deleteEdges_eq_and_lt`, `signlessLapEigenvalueCount_top_deleteEdges_Ico`) and the extremal family bounds `signlessLapEigenvalueCount_graphGndt_ge`, `signlessLapEigenvalue_four_graphGndra_lt_four`, and `signlessLapEigenvalueCount_graphGndra_ge`.
- [`ThetaTwoThreeThree.lean`](Papers/arxiv_2312_04797/ThetaTwoThreeThree.lean): Preliminary matching bounds for $C_n$, $K_{2, n - 2}$, $P_6$, and non-isolated graphs (`signlessLapEigenvalueCount_cycleGraph_le_maxMatchingSize_sub_one`, `signlessLapEigenvalueCount_completeBipartiteGraph_fin_two_eq`, `signlessLapEigenvalueCount_pathGraph_six_eq`, `signlessLapEigenvalueCount_le_maxMatchingSize`), together with the theta graph `thetaTwoThreeThreeGraph` ($\Theta(2, 3, 3)$), its `[0, 1)` eigenvalue count and matching number, and the counterexample `erratum_thetaTwoThreeThreeGraph_isolated_after_cycle_swap`.
- [`MatchingBounds.lean`](Papers/arxiv_2312_04797/MatchingBounds.lean): Main matching bound for graphs with $\delta(G) \ge 2$ (`signlessLapEigenvalueCount_Ico_zero_one_le_maxMatchingSize_sub_one`), independence-number eigenvalue bounds (`indepNum_le_min_signlessLapEigenvalueCount`, `signlessLapEigenvalueCount_le_indepNum_le_of_minDegree_eq_one`), and sharpness/non-vacuity witnesses (`exists_matchingBounds_sharpness_witnesses`).
- [`DiameterBounds.lean`](Papers/arxiv_2312_04797/DiameterBounds.lean): Longest-path and diameter bounds on $m_G(2, 2n - 2]$ (`longestPathLength_div_two_le_signlessLapEigenvalueCount`, `diam_div_two_le_signlessLapEigenvalueCount`), elementary proof of `[Theorem 4]{GH}` (`signlessLapEigenvalues_le_card_sub_three_of_minDegree`), diametral-path overlap claim (`diametralPath_large_external_neighbors_bound`), and the main diameter bounds `diam_sub_one_le_signlessLapEigenvalueCount` and `signlessLapEigenvalueCount_diam_piecewise_ge`.
- [`DiameterSharpness.lean`](Papers/arxiv_2312_04797/DiameterSharpness.lean): Complete-graph signless Laplacian roots and multiplicity erratum (`roots_charpoly_signlessLapMatrix_completeGraph`, `erratum_completeGraph_eig_multiplicity`), sharpness for $d = 1, 2$ (`completeGraph_diam_one_sharpness`, `completeGraphMinusEdge_diam_two_sharpness`), threshold counterexamples for $d \in \{n - 2, n - 1\}$ (`pathGraph_diam_sub_one_counterexample`, `induced_path_pred_counterexample`, `graphGndt_sub_two_two_induced_path_witness`), disproof of the intermediate inequality on `pathGraphPlusPendant9` (`erratum_induced_path_pred_ineq_counterexample`), and a non-vacuity witness (`diameter_bounds_nonvacuity_witness`).

## Source-to-Lean Correspondence

| Source Reference (`main.tex`) | Lean Declaration (`Papers.arxiv_2312_04797.*`) |
| :--- | :--- |
| Lemma 2.1 (`102`) | `weyl_inequality` |
| Lemma 2.2 (`110`) | `cauchy_interlacing` |
| Lemma 2.3 (`125`) | `signlessLap_edge_interlacing` |
| Lemma 2.4 (`134`) | `signlessLap_vertex_delete_bound` |
| Def. & Lemma 2.5 (`138–143`) | `equitable_quotient_spectrum_subset`, `erratum_strictlyUpperEquitable_spectrum_not_subset` |
| Lemma 2.6(i)–(iii) (`150–153`) | `range_signlessLapEigenvalues_cycleGraph`, `signlessLapEigenvalues_pathGraph_lt_four`, `signlessLapEigenvalues_top_deleteEdges_eq_and_lt`, `signlessLapEigenvalueCount_top_deleteEdges_Ico` |
| Lemma 2.6(iv)–(v) (`154–155`) | `signlessLapEigenvalues_graphGndra_six_three_two_one`, `signlessLapEigenvalues_graphGndra_three_two` |
| Lemma 2.7 (`266`) | `signlessLapEigenvalueCount_graphGndt_ge` |
| Lemma 2.8 (`298`) | `signlessLapEigenvalue_four_graphGndra_lt_four` |
| Lemma 2.9 (`317`) | `signlessLapEigenvalueCount_graphGndra_ge` |
| Lemma 3.1 (`347`) | `signlessLapEigenvalueCount_cycleGraph_le_maxMatchingSize_sub_one` |
| Lemma 3.2 (`363`) | `signlessLapEigenvalueCount_completeBipartiteGraph_fin_two_eq`, `signlessLapEigenvalueCount_pathGraph_six_eq` |
| Lemma 3.3 (`395`) | `signlessLapEigenvalueCount_le_maxMatchingSize` |
| Theorem 3.1 (`406`) | `signlessLapEigenvalueCount_Ico_zero_one_le_maxMatchingSize_sub_one`, `erratum_thetaTwoThreeThreeGraph_isolated_after_cycle_swap` |
| Theorem 3.2 (`471–473`) | `indepNum_le_min_signlessLapEigenvalueCount` |
| Consequence of Theorem 3.2 (`482–483`) | `signlessLapEigenvalueCount_le_indepNum_le_of_minDegree_eq_one` |
| Corollary before Theorem 3.3 (`489–490`) | `diam_div_two_le_signlessLapEigenvalueCount` |
| Theorem 3.3 (`493–496`) | `longestPathLength_div_two_le_signlessLapEigenvalueCount` |
| Theorem 3.4 (`515–524`) | `diam_sub_one_le_signlessLapEigenvalueCount`, `signlessLapEigenvalueCount_diam_piecewise_ge` |
| Cited `[Theorem 4]{GH}` (`531`) | `signlessLapEigenvalues_le_card_sub_three_of_minDegree` |
| Claim in Theorem 3.4 (`585–587`) | `diametralPath_large_external_neighbors_bound` |
| Sharpness Remarks after Theorem 3.4 (`707–712`) | `completeGraph_diam_one_sharpness`, `completeGraphMinusEdge_diam_two_sharpness`, `pathGraph_diam_sub_one_counterexample`, `induced_path_pred_counterexample`, `erratum_completeGraph_eig_multiplicity`, `erratum_induced_path_pred_ineq_counterexample` |
| Theorem 3.5 (`715`) | `signlessLapEigenvalueCount_diam_three_ge_two`, `signlessLapEigenvalueCount_eq_two_of_iso_graphGndt`, `signlessLapEigenvalueCount_eq_two_of_iso_graphGndra`, `exists_diam_three_fin_seven_sharpness_witnesses` |

## Shared Library Modules Built On

The formalization builds on canonical graph, spectral, domination, and matrix modules from `Mathlib`, `TauCeti`, and `PaperLib`:

- `PaperLib.Combinatorics.Domination.StarCover` (domination number, Hall-type matching bounds, star covers, matching sizes of $P_n$, $C_n$, $K_{m, n}$)
- `PaperLib.Combinatorics.SimpleGraph.FeedbackVertexSet` (cycle-free / forest bounds)
- `PaperLib.Combinatorics.SpectralGraph.SignlessInterlacing` (signless Laplacian matrices, ordered eigenvalues, eigenvalue counts, edge/vertex interlacing, disjoint-union spectra)
- `PaperLib.Combinatorics.SpectralGraph.SignlessSpectra` (signless Laplacian spectra of $C_n$, $P_n$, $K_n - e$, $K_{2, n-2}$, $K_{1, s}$, and non-isolated matching bound)
- `PaperLib.LinearAlgebra.Matrix.EquitablePartition` (equitable partitions, shifted block equitable matrices, quotient matrix characteristic polynomial divisibility)
- `TauCeti.Analysis.Matrix.Eigenvalues.{Basic,Interlacing}`, `TauCeti.Combinatorics.SimpleGraph.{Acyclic,CycleGraph}`, and `TauCeti.LinearAlgebra.Matrix.Determinant.FinFour`

## Formalization Notes

Source: `main.tex` (`arXiv:2312.04797v2`; published as Leyou Xu and Bo Zhou, *Distribution of signless Laplacian eigenvalues and graph invariants*, *Linear Algebra and its Applications*, DOI `10.1016/j.laa.2024.06.019`).

During formalization of `main.tex`, four statement or proof-step discrepancies were identified under the literal text of the preprint. Each discrepancy is accompanied by a compiling counterexample on genuine `SimpleGraph` and matrix carriers satisfying all standing paper hypotheses, together with a verified repair, all proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### Summary of Statement and Proof-Step Discrepancies

### 1. Equitable quotient definition before Lemma 2.5 (`main.tex:138–143`)

- **Literal source text**: For a vertex partition $V(G) = V_1 \cup \dots \cup V_m$, the text restricts $1 \le i < j \le m$ when defining the blocks $Q_{i,j}$ and states: *"If $Q_{i,j}$ has constant row sum, then we say $B$ is an equitable quotient matrix (with respect to the above partition of $V(G)$)."* It omits constant row sums on the diagonal blocks $Q_{i,i}$ and lower-triangular blocks $Q_{i,j}$ ($i > j$).
- **Discrepancy**: Requiring constant row sums only for $1 \le i < j \le m$ (`IsStrictlyUpperEquitable`) does not ensure $\sigma(B) \subseteq \sigma_Q(G)$.
- **Lean counterexample**: `Papers.arxiv_2312_04797.erratum_strictlyUpperEquitable_spectrum_not_subset` (`Papers/arxiv_2312_04797/EquitableAndDiamThree.lean`). On the connected $4$-vertex `pawGraph` with surjective partition `pawPartition = ![0, 1, 1, 1]` ($\{\{0\}, \{1, 2, 3\}\}$), $Q_{0,1}$ has constant row sum $2$, so `IsStrictlyUpperEquitable pawGraph pawPartition` holds. Its quotient matrix $B = \begin{pmatrix} 2 & 2 \\ 2/3 & 10/3 \end{pmatrix}$ has eigenvalue $4$, whereas $4 \notin \sigma_Q(\mathrm{pawGraph})$.
- **Repair**: `Papers.arxiv_2312_04797.equitable_quotient_spectrum_subset` imposes constant row sums across all pairs $(i, j)$ (`IsEquitableSignlessPartition`), under which $\det(x I_m - B) \mid \det(x I_n - Q(G))$ and $\sigma(B) \subseteq \sigma_Q(G)$ hold.

### 2. Longer-path cycle replacement in Theorem 3.1 (`main.tex:424`)

- **Literal source text**: In the case $|V(C)| = 5$, $W = \emptyset$, and $H - v$ having a unique isolated vertex $v'$, the proof sets $C' = v v' v_1' P v_1 v$ where $P$ denotes the *longer* path on $C$ from $v_1'$ to $v_1$ when $v_1 \neq v_1'$, and claims that $G - V(C')$ has no isolated vertices.
- **Discrepancy**: When $\mathrm{dist}_C(v_1, v_1') = 2$, the longer $C$-path $P$ skips a single vertex $u$ on $C$ whose two $C$-neighbors lie in $V(C')$. If $u$ has degree $2$ in $G$, then $G - V(C') = (G - V(C) - \{v, v'\}) \cup \{u\}$ can leave $u$ isolated.
- **Lean counterexample**: `Papers.arxiv_2312_04797.erratum_thetaTwoThreeThreeGraph_isolated_after_cycle_swap` (`Papers/arxiv_2312_04797/ThetaTwoThreeThree.lean`) exhibits the connected $7$-vertex theta graph $\Theta(2, 3, 3)$ (`thetaTwoThreeThreeGraph`), which has $\delta = 2$, is not isomorphic to $C_5$, and has $H = \{5, 6\}$ non-isolated after removing $C = 0\text{-}1\text{-}2\text{-}3\text{-}4\text{-}0$; yet the $6$-cycle $C' = 5\text{-}6\text{-}2\text{-}3\text{-}4\text{-}0\text{-}5$ leaves $\{1\}$ isolated in $G - V(C')$.
- **Repair**: `Papers.arxiv_2312_04797.signlessLapEigenvalueCount_Ico_zero_one_le_maxMatchingSize_sub_one` (`Papers/arxiv_2312_04797/MatchingBounds.lean`) resolves the $\mathrm{dist}_C(v_1, v_1') = 2$ subcase directly using the spanning subgraph $\Theta(2, 3, 3)$ (`signlessLapEigenvalueCount_thetaTwoThreeThreeGraph` $= 2 \le 3 - 1 =$ `maxMatchingSize_thetaTwoThreeThreeGraph` $- 1$) combined with `signlessLapEigenvalueCount_le_maxMatchingSize` on the rest of the graph.

### 3. Multiplicity of $n - 2$ in $\sigma_Q(K_n)$ (`main.tex:708`)

- **Literal source text**: The tightness remark after Theorem 3.4 states for $d = 1$ that $G \cong K_n$ and $\sigma_Q(K_n) = \{2n - 2, n - 2^{[n - 2]}\}$.
- **Discrepancy**: On an $n$-vertex graph ($n \ge 2$), the eigenvalue $n - 2$ has multiplicity $n - 1$ rather than $n - 2$, giving $n$ eigenvalues in total. (The tightness equality $m_{K_n}[0, n - 2) = 0 = d - 1$ remains true.)
- **Lean counterexample & repair**: `Papers.arxiv_2312_04797.erratum_completeGraph_eig_multiplicity`, `Papers.arxiv_2312_04797.roots_charpoly_signlessLapMatrix_completeGraph`, and `Papers.arxiv_2312_04797.completeGraph_diam_one_sharpness` (`Papers/arxiv_2312_04797/DiameterSharpness.lean`).

### 4. Intermediate inequality for induced $P_{n - 1}$ at $d = n - 2$ (`main.tex:711`)

- **Literal source text**: To show that the restriction $d \le n - 3$ in the second part of Theorem 3.4 cannot be weakened to $d = n - 2$ ($n \ge 9$), the remark claims that $G$ contains $P_{n - 1}$ as an induced subgraph and $m_G[0, 2) \le m_{P_{n - 1}}[0, 2) < n - 3 = d - 1$.
- **Discrepancy**: Passing to a vertex-induced subgraph $P_{n - 1} = G - w$ shifts signless Laplacian eigenvalues by one index via Cauchy interlacing, so $m_G[0, 2)$ need not be bounded by $m_{P_{n - 1}}[0, 2)$ and can exceed it by $1$.
- **Lean counterexample**: `Papers.arxiv_2312_04797.erratum_induced_path_pred_ineq_counterexample` (`Papers/arxiv_2312_04797/DiameterSharpness.lean`) constructs the $9$-vertex tree `pathGraphPlusPendant9` (a path $P_8$ on $\{0, \dots, 7\}$ with a pendant vertex $8$ adjacent to $1$), which is connected, has diameter $7 = 9 - 2$, contains an induced $P_8$, and satisfies $4 = m_{P_8}[0, 2) < 5 \le m_G[0, 2) < 6 = d - 1$.
- **Repair**: `Papers.arxiv_2312_04797.induced_path_pred_counterexample` establishes $m_G[0, 2) \le m_{P_{n - 1}}[0, 2) + 1 < n - 3$ via Cauchy interlacing (`signlessLapEigenvalues_induce_le`), recovering the threshold failure $m_G[0, 2) < d - 1$ for all $n \ge 9$, and `graphGndt_sub_two_two_induced_path_witness` exhibits $G_{n, n - 2, 2}$ as an explicit witness for every $n \ge 9$.

### Minor Algebraic, Indexing, and Boundary Notes

The following typographical slips in `main.tex` do not invalidate their respective lemma or theorem conclusions and are handled directly in the Lean proofs:

- **`main.tex:267, 299, 318` (boundary parameter ranges)**: `DiameterExtremal.lean` also covers the edge cases omitted by parts of the prose proofs (`d = 2` in Lemma 2.7, `t ≥ n - 3` in Lemma 2.8 where $G_{n, n - 3, t, 1}$ still makes sense and embeds in $G_{n, n - 3, n - 3}$, and `d ∈ {n - 4, n - 3}` in Lemma 2.9).
- **`main.tex:313`**: $q_3(G_{6, 3, 3, 1})$ written instead of $q_3(G_{6, 3, 2, 1})$.
