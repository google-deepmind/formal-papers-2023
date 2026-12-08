# Lean 4 Formalization of "A Spectral Extremal Problem on Non-Bipartite Triangle-Free Graphs" (`arXiv:2304.00716v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory formalizes in Lean 4 (under standard Lean axioms) the complete solution for all even $m \ge 258$ (strengthening the manuscript's threshold $m \ge 4.7 \times 10^5$) to Zhai and Shu's spectral extremal question for even-size non-bipartite triangle-free graphs (`arXiv:2304.00716v2`, published in *The Electronic Journal of Combinatorics* 31 (1) (2024), `#P1.52`, DOI [`10.37236/12009`](https://doi.org/10.37236/12009)), by Yongtao Li, Lihua Feng, and Yuejian Peng.

## Main Result

Let $G$ be a finite simple triangle-free non-bipartite graph with $m$ edges, where $m \ge 258$ is even, and let $\rho(G)$ denote the adjacency spectral radius of $G$ (`SimpleGraph.adjSpectralRadius`). Theorem 1.7 (Section 1.3, formalized as `Papers.arxiv_2304_00716.thm_main` and its isolated-vertex-free form `thm_main_of_degree_pos`, strengthening the manuscript's $m \ge 4.7 \times 10^5$ threshold down to $m \ge 258$) characterizes the sharp spectral upper bound and unique extremal graph up to isolated vertices (`nonIsolatedInduce G`) in each residue class modulo $3$:

* **(a) $m = 3t$ ($t \ge 1$):** $\rho(G) \le \rho(Y_m)$, with equality if and only if $\mathrm{nonIsolatedInduce}\; G \simeq_g Y_m$ (`graphYm m`).
* **(b) $m = 3t + 1$ ($t \ge 1$):** $\rho(G) \le \rho(T_m)$, with equality if and only if $\mathrm{nonIsolatedInduce}\; G \simeq_g T_m$ (`graphTm m`).
* **(c) $m = 3t + 2$ ($t \ge 1$):** $\rho(G) \le \rho(L_m)$, with equality if and only if $\mathrm{nonIsolatedInduce}\; G \simeq_g L_m$ (`graphLm m`).

Following footnote 2 of the paper (`2023-11-29-non-bipartite_triangle-free.tex`, Section 1.1, lines 239–241), isolated vertices are ignored in the equality characterizations via `nonIsolatedInduce G`, and `thm_main_of_degree_pos` states the direct isomorphism `G ≃g Y_m / T_m / L_m` when every vertex of `G` has positive degree.

## Formalization Notes

* **Strengthening the threshold from $m \ge 4.7 \times 10^5$ to $m \ge 258$ and Appendix A analysis for $L_3$ (`2023-11-29-non-bipartite_triangle-free.tex`, Section 3 and Appendix A, Proof of Lemma 3.5):**
  In `arXiv:2304.00716v2`, Theorem 1.7, Section 3, and the Appendix A proof of Lemma 3.5 explicitly restrict to even $m \ge 4.7 \times 10^5$. For $L_3$, Appendix A derives the triangle-count lower bound
  $$t(G) > \frac{1}{6}\Bigl(5.005\sqrt{m - 2.5} - 5\sqrt{m - 1.85} - 3.412\Bigr) > 0$$
  for $m \ge 4.7 \times 10^5$. Both the certified eigenvalue bounds for $L_3$ (`Papers.arxiv_2304_00716.adjEigenvalues_graphL3_bounds`) and this displayed inequality hold on the paper's stated range: `Papers.arxiv_2304_00716.appendix_L3_inequality_iff` proves the sharp integer equivalence `0 < LHS ↔ 466323 ≤ m` (confirming positivity for all $m \ge 4.7 \times 10^5$, while the displayed expression is strictly negative for $258 \le m \le 466322$, as also recorded in `appendix_L3_inequality_false` on $258 \le m \le 465670$ and `appendix_L3_inequality_false_258` at $m = 258$).
  Since all other forbidden subgraphs in Lemmas 3.1–3.5 ($C_s$ for odd $s \ge 7$, $H_1..H_3$, $T_1..T_4$, $J_1..J_4$, and $L_1, L_2, L_4$) are already excluded by the Ning–Zhai and Cauchy-interlacing method for all $m \ge 258$, this formalization strengthens Theorem 1.7 and Lemmas 3.1–3.5 down to all even $m \ge 258$ by proving $L_3$-freeness unconditionally for every spectral extremal graph of even size $m \ge 258$ in `Papers.arxiv_2304_00716.isEmpty_embedding_graphL3_of_isSpectralExtremal` and `Papers.arxiv_2304_00716.lem_L1234` (`Papers/arxiv_2304_00716/ForbiddenL3.lean`) via local structural analysis around an induced copy of $L_3$ and Perron-vector upper bounds (`adjSpectralRadius_subcase11Mixed_lt_sqrt` and `adjSpectralRadius_subcase12TwoSided_lt_sqrt`).

## Statement Correspondence

Source locations refer to `2023-11-29-non-bipartite_triangle-free.tex` (`arXiv:2304.00716v2`).

| Source Item | Paper Location | Lean Declaration | Status | Notes |
|---|---|---|---|---|
| Theorem 1.1 (Nosal–Nikiforov) | Section 1.1, L245–253 | `Papers.arxiv_2304_00716.thm_nosal_nikiforov` | Formalized | Uses `nonIsolatedInduce G` per footnote 2 (`0 < m` for equality). |
| Conjecture 1.2 (Bollobás–Nikiforov) | Section 1.1, L299–306 | `Papers.arxiv_2304_00716.conj_bollobas_nikiforov` | Stated | Recalls `SimpleGraph.BollobasNikiforovCliqueFreeConjecture`. |
| Theorem 1.3 (Lin–Ning–Wu) | Section 1.2, L332–337 | `Papers.arxiv_2304_00716.thm_lin_ning_wu` | Formalized | Uses `nonIsolatedInduce G` per footnote 2. |
| Theorem 1.4 (Zhai–Shu) | Section 1.2, L371–376 | `Papers.arxiv_2304_00716.thm_zhai_shu` | Formalized | Uses `nonIsolatedInduce G` per footnote 2. |
| Question 1.5 (Zhai–Shu question) | Section 1.3, L403–407 | `Papers.arxiv_2304_00716.IsSpectralExtremal` | Formalized | Extremal optimization target for even $m$ (solved for $m \ge 258$). |
| Definition 1.6 (Spectral extremal graphs) | Section 1.3, L418–441 (Figure 2) | `graphLm`, `graphYm`, `graphTm` | Formalized | Defined in `Defs.lean`; degree & size verified in `ExtremalPoly.lean`. |
| Theorem 1.7 (Main result) | Section 1.3, L444–457 | `Papers.arxiv_2304_00716.thm_main` | Formalized | Strengthens $m \ge 4.7 \times 10^5$ to $m \ge 258$; plus `thm_main_of_degree_pos`, `isSpectralExtremal_unique_structure`, and witnesses `witness_thm_main_mod{0,1,2}`. |
| Lemma 2.1 ($L_m$ bounds) | Section 2.1, L575–581 | `lem_Lm_gt_sqrt_sub_two_small`, `lem_Lm_bounds`, `lem_Lm_decimal_bounds` | Formalized | Includes certified decimal enclosures for $m \in \{6, 8, 10\}$. |
| Lemma 2.2 ($L_m$ vs $Y_m$) | Section 2.1, L602–605 | `Papers.arxiv_2304_00716.lem_Lm_lt_Ym` | Formalized | Even $m \ge 38$, $m = 3t$. |
| Lemma 2.3 ($L_m$ vs $T_m$) | Section 2.1, L623–626 | `Papers.arxiv_2304_00716.lem_Lm_lt_Tm` | Formalized | Even $m \ge 10$, $m = 3t + 1$. |
| Lemma 2.4 ($\beta(m)$ bounds) | Section 2.1, L641–644 | `Papers.arxiv_2304_00716.lem_beta_m_bounds` | Formalized | Holds for all $m \ge 62$ ($1.85 = 37/20$). |
| Lemma 2.5 (Cauchy interlacing) | Section 2.1, L668–674 | `Papers.arxiv_2304_00716.lem_cauchy_interlacing` | Formalized | Hermitian principal submatrix interlacing. |
| Lemma 2.6 (Ning–Zhai counting) | Section 2.1, L697–704 | `Papers.arxiv_2304_00716.lem_ning_zhai` | Formalized | Exact spectral triangle-counting identity. |
| Lemma 2.7 (Auxiliary cubic $f$) | Section 2.1, L712–718 | `Papers.arxiv_2304_00716.lem_fx_ge_min` | Formalized | Minimum of $f(x) = (\sqrt{m - 5/2} + x)x^2$ on $[a, b] \subseteq (-\infty, 0]$. |
| Lemma 2.8 (Wu–Xiao–Hong) | Section 2.1, L732–740 | `Papers.arxiv_2304_00716.lem_wu_xiao_hong` | Formalized | Strict increase of spectral radius under `SimpleGraph.rotateEdges`. |
| Lemma 3.1 ($C_s$-freeness, $s \ge 7$) | Section 3, L871–876 | `Papers.arxiv_2304_00716.lem_C5_no_odd_cycle_ge_seven` | Formalized | Strengthens to $m \ge 258$; covers $C_7$ and $P_8 \hookrightarrow C_s$ ($s \ge 9$). |
| Lemma 3.2 ($\{H_1,H_2,H_3\}$-free) | Section 3, L957–961 & Appendix A | `Papers.arxiv_2304_00716.lem_H123` | Formalized | Strengthens to $m \ge 258$; certified integer diagonal-dominance eigenvalues + Ning–Zhai. |
| Lemma 3.3 ($\{T_1..T_4\}$-free) | Section 3, L973–977 & Appendix A | `Papers.arxiv_2304_00716.lem_T1234` | Formalized | Strengthens to $m \ge 258$; includes explicit isomorphism $T_3 \simeq_g H_2$. |
| Lemma 3.4 ($\{J_1..J_4\}$-free) | Section 3, L993–997 & Appendix A | `Papers.arxiv_2304_00716.lem_J1234` | Formalized | Strengthens to $m \ge 258$; certified eigenvalues + Ning–Zhai. |
| Lemma 3.5 ($\{L_1..L_4\}$-free) | Section 3, L1009–1013 & Appendix A | `Papers.arxiv_2304_00716.lem_L1234` | Formalized | Strengthens to $m \ge 258$: $L_1, L_2, L_4$ via eigenvalues (`ForbiddenJL.lean`); $L_3$ via local structure + Perron bounds (`ForbiddenL3.lean`; see Formalization Notes). |
| Claim 4.1 (Shortest odd cycle $C_5$) | Section 4, L1066–1068 | `Papers.arxiv_2304_00716.claim_4_1_oddGirth_eq_five` | Formalized | Proves `(nonIsolatedInduce G).oddGirth = 5` and induced $C_5$. |
| Claim 4.2 (Distance to $S$) | Section 4, L1089–1092 | `Papers.arxiv_2304_00716.claim_4_2_dist_le_two_and_at_most_one_dist_two` | Formalized | Distance $\le 2$ and at most one vertex at distance $2$. |
| Section 4, Case 2 | Section 4, L1320–1372 | `Papers.arxiv_2304_00716.case2_impossible` | Formalized | Eliminates distance-$2$ vertex via `not_two_pendant_hosts` and $\rho(G_2) < \rho(L_m)$. |
| Section 4, Case 1 | Section 4, L1154–1315 | `Papers.arxiv_2304_00716.case1_classification` | Formalized | Classifies Subcases 1.1 and 1.2 into $Y_m, T_m, L_m$. |

## Module Layout

### Reusable Library Modules (`PaperLib/`)

* `PaperLib/Combinatorics/SpectralGraph/TriangleCounting.lean`: Ning–Zhai spectral triangle-counting identity, induced-subgraph eigenvalue interlacing wrappers, Courant–Fischer integer diagonal-dominance eigenvalue certification, and the Bollobás–Nikiforov conjecture.
* `PaperLib/Combinatorics/SpectralGraph/SubdividedBipartiteExt.lean`: construction, invariants, odd girth, and equitable quotient polynomial characterization of $SK_{a, b}$.
* `PaperLib/Combinatorics/SpectralGraph/ZhaiShu.lean`: analytic theory of $\beta(m)$ and complete proofs of the Lin–Ning–Wu and Zhai–Shu spectral Turán theorems.

### Paper Modules (`Papers/arxiv_2304_00716/`)

* `Papers/arxiv_2304_00716/Defs.lean`: `nonIsolatedSet`, `nonIsolatedInduce`, `IsTriangleFreeNonBipartiteOfSize`, `IsSpectralExtremal`, and the extremal graphs $L_m, Y_m, T_m$.
* `Papers/arxiv_2304_00716/ForbiddenDefs.lean`: candidate comparison graphs ($G_2, G_4, G_5, G_6$, `graphSubcase12Aux`) and the $15$ forbidden induced subgraphs ($H_1..H_3, T_1..T_4, J_1..J_4, L_1..L_4$).
* `Papers/arxiv_2304_00716/ExtremalPoly.lean`: connectedness, degrees, edge counts, and characteristic polynomials for $L_m, Y_m, T_m, G_4, G_6$.
* `Papers/arxiv_2304_00716/ExtremalBounds.lean`: Nosal–Nikiforov theorem, spectral comparisons (Lemmas 2.1–2.3), Cauchy interlacing, Ning–Zhai, Lemma 2.7, Wu–Xiao–Hong, comparison inequalities for $G_2, G_4, G_5, G_6, SK_{a, b}$, `graphSubcase12Aux`, and existence of extremal graphs.
* `Papers/arxiv_2304_00716/ForbiddenHT.lean`: Ning–Zhai + Courant–Fischer exclusion engine and proofs excluding $C_s$ ($s \ge 7$), $H_1..H_3$, and $T_1..T_4$.
* `Papers/arxiv_2304_00716/ForbiddenJL.lean`: exclusions of $J_1..J_4$ and $L_1, L_2, L_4$, plus the certified eigenvalues and sharp threshold analysis for the Appendix A $L_3$ inequality.
* `Papers/arxiv_2304_00716/LocalStructure.lean`: Lin–Ning–Wu, Zhai–Shu, $\beta(m)$ bounds, spectral window, connectedness, Claims 4.1–4.2, and local $C_5$-attachment helpers.
* `Papers/arxiv_2304_00716/ForbiddenL3.lean`: Perron-vector bounds for mixed/two-sided configurations and unconditional exclusion of $L_3$ for all even $m \ge 258$ (`lem_L1234`).
* `Papers/arxiv_2304_00716/CaseHelpers.lean`: shared induced-subgraph exclusions, `not_two_pendant_hosts`, graph-isomorphism builders, and handshaking edge-count helper.
* `Papers/arxiv_2304_00716/CaseAnalysis.lean`: Section 4 Case 2 (`case2_impossible`).
* `Papers/arxiv_2304_00716/Case1Complete.lean`: Section 4 Subcase 1.1(a) (`case1_subcase1_complete`).
* `Papers/arxiv_2304_00716/Case1Pendant.lean`: Section 4 Subcase 1.1(b) (`case1_subcase1_pendant`).
* `Papers/arxiv_2304_00716/Case1Analysis.lean`: Section 4 Case 1 (`case1_classification`).
* `Papers/arxiv_2304_00716/MainTheorem.lean`: `conj_bollobas_nikiforov`, `isSpectralExtremal_unique_structure`, `thm_main`, `thm_main_of_degree_pos`, extremality of $Y_m, T_m, L_m$, and non-degenerate witnesses at $m \in \{258, 260, 262\}$.
* `Papers/arxiv_2304_00716/`: top-level re-export umbrella.

## Source & Attribution

* **Title:** *A Spectral Extremal Problem on Non-Bipartite Triangle-Free Graphs* (original v1 title: *A solution of Zhai--Shu's question on spectral extremal problems*)
* **Authors:** Yongtao Li, Lihua Feng, Yuejian Peng
* **Publication:** *The Electronic Journal of Combinatorics* 31 (1) (2024), `#P1.52`; DOI: `https://doi.org/10.37236/12009`
* **Source URL:** `https://arxiv.org/abs/2304.00716` (`arXiv:2304.00716v2`)
* **Copyright:** Copyright © 2024 the author(s)
* **License:** Creative Commons Attribution 4.0 International (`CC BY 4.0`, `https://creativecommons.org/licenses/by/4.0/`), full legal code at `https://creativecommons.org/licenses/by/4.0/legalcode`.
* **Warranty Disclaimer:** Per Section 5 of the Creative Commons Attribution 4.0 International Public License, the source material and this adapted work are provided as-is, without warranties of any kind.
* **Adaptation & Non-Endorsement:** This Lean 4 formalization is an AI-authored adapted work translating and formalizing the mathematical definitions, statements, and proofs into Lean 4 (including a strengthening of Theorem 1.7 and Lemmas 3.1–3.5 from $m \ge 4.7 \times 10^5$ down to all even $m \ge 258$ via local structure and Perron-vector bounds for $L_3$). No endorsement by the original authors is implied.
