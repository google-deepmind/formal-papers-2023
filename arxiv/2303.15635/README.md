# Spectral Turán Problems for Intersecting Even Cycles (`arXiv:2303.15635`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Dheer Noal Desai, *Spectral Turán problems for intersecting even cycles* (`main.tex`).

All definitions, lemmas, theorems, remarks, external Turán bounds, minor-free applications, and source-statement counterexamples are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms.

## Formalization Notes

Minor missing hypotheses and statement discrepancies in `main.tex` are documented with verified counterexamples and adjusted formulations in `## Formalization Notes`.

This file records compiled statement discrepancies observed in Dheer Noal Desai, *Spectral Turán problems for intersecting even cycles* (`main.tex`, `arXiv:2303.15635`, DOI `10.1016/j.laa.2023.11.018`). Each item is paired with a counterexample theorem proved under standard Lean axioms in `Papers/arxiv_2303_15635/SourceErrata.lean` and a sharp amended theorem in `Papers/arxiv_2303_15635/LiteratureBounds.lean`, `SpectralAndConnectedLemmas.lean`, or `MainTheorems.lean`.

### 1. Theorem 1.1 (`\label{alonturan}`, `main.tex:77–83`): Missing Side-Size Hypothesis $r \le \lvert A\rvert$

- **Source statement**: For a bipartite graph $H = (A \cup B, F)$ with $\lvert A\rvert = a$, $\lvert B\rvert = b$, right-side maximum degree at most $r$, and a graph $G$ on $n$ vertices with average degree $d = 2\lvert E(G)\rvert / n$, if $d^r / n^{r-1} - \binom{n}{r}((a + b - 1)/n)^r > a - 1$, then $H \subseteq G$.
- **Note**: Theorem 2.2 of Alon–Krivelevich–Sudakov (2003) relies on $r \le \lvert A\rvert$ (equivalently $r \le a$ when $a \ge 1$). Without $r \le \lvert A\rvert$, the inequality can hold while $G$ avoids $H$: take the connected $6$-vertex star $H = K_{1,5}$ ($\lvert A\rvert = 1$, $\lvert B\rvert = 5$, right degrees $1 \le 6$) and the connected $4$-regular octahedron $G = K_{2,2,2}$ on $n = 6$ vertices ($\lvert E(G)\rvert = 12$, $d = 4$) at $r = 6$. Then $d^6 / 6^5 - \binom{6}{6}(5/6)^6 = 8951 / 46656 > 0 = a - 1$, yet $H \not\subseteq G$ since $\Delta(G) = 4 < 5$.
- **Formalized counterexample**: `Papers.arxiv_2303_15635.alonturan_counterexample_octahedron`, `Papers.arxiv_2303_15635.alonturan_counterexample_without_le_card_left`, and `Papers.arxiv_2303_15635.not_alonturan_without_le_card_left`.
- **Formalized statement**: Adding `r ≤ #A` (with `1 ≤ r`) yields `Papers.arxiv_2303_15635.isContained_of_bipartite_maxDegree_le_avgDegree_repaired` (backed by `SimpleGraph.isContained_of_bipartite_maxDegree_le_avgDegree`).

### 2. Theorem 1.2 (`\label{bounds on turan number for max degree r no C4}`, `main.tex:96–101`): Missing Lower Bound $r \ge 2$

- **Source statement**: Let $H$ be a $C_4$-free bipartite graph such that all degrees in one part are at most $r$; then $\mathrm{ex}(n, H) = o(n^{2 - 1/r})$.
- **Note**: Conlon–Janzer–Lee (2021) requires $r \ge 2$. When $r = 1$, the connected $C_4$-free bipartite path $H = P_3$ on bipartition $(\{1\}, \{0, 2\})$ has right-side maximum degree $1$, yet $\mathrm{ex}(n, P_3) = \lfloor n/2 \rfloor$, which is not $o(n^{2 - 1/1}) = o(n)$.
- **Formalized counterexample**: `Papers.arxiv_2303_15635.conlonJanzerLee_counterexample_at_one` and `Papers.arxiv_2303_15635.not_isLittleO_extremalNumber_without_two_le`.
- **Formalized statement**: Adding `2 ≤ r` yields `Papers.arxiv_2303_15635.isLittleO_extremalNumber_of_bipartite_maxDegree_free_cycleGraph_four` and `Papers.arxiv_2303_15635.tendsto_extremalNumber_div_of_bipartite_maxDegree_free_cycleGraph_four`.

### 3. Theorem 1.7 (`\label{theorem intersecting even cycles and paths 4 vert}`, `main.tex:161–165`): Missing $p_j = 2$ Quantifier and $t_1 \ge 1$

- **Source statement**: Let $k_i = p_j = 2$ for $1 \le i \le t_1$ and $t := t_1 + t_2$. If $G$ has sufficiently large order $n$ and $\lambda(G) \ge \lambda(F_{n,t})$, then $G$ contains $\mathcal{CP}_{2k_1,\dots,2k_{t_1}; 2p_1,\dots,2p_{t_2}}$ unless $G = F_{n,t}$.
- **Note**:
  1. The quantifier $1 \le j \le t_2$ for $p_j = 2$ is omitted, leaving $p_j$ unconstrained when $t_1 = 0$: at $t_1 = 0, t_2 = 1, p_1 = 3$ ($\mathcal{CP}_{;6} \cong P_6$), the graph $S_{n,2}$ is $P_6$-free and satisfies $\lambda(S_{n,2}) \ge \lambda(F_{n,1})$ while $S_{n,2} \not\cong F_{n,1}$ for all $n \ge 10$.
  2. Even with $p_j = 2$ for all $j$, the hypothesis $t_1 \ge 1$ is necessary: at $t_1 = 0, t_2 = 2, p_1 = p_2 = 2$, the graph $\mathcal{CP}_{;4,4} \cong P_7$ is contained in $F_{n,2}$ for every $n \ge 7$ (using two independent edges in the matching part together with the two vertices of $K_2$), so $F_{n,2}$ is neither $P_7$-free nor spectrally extremal.
- **Formalized counterexamples**: `Papers.arxiv_2303_15635.disproof_theorem_iec_path_4_vert_without_pj_bound`, `Papers.arxiv_2303_15635.intersectingEvenCyclePath_zero_two_two_isContained_fnkGraph_two`, and `Papers.arxiv_2303_15635.not_isSpexExtremal_fnkGraph_two_iec_path_zero_two_two`.
- **Formalized statement**: Adding `1 ≤ t₁`, `∀ i, k i = 2`, and `∀ j, p j = 2` yields `Papers.arxiv_2303_15635.spex_intersectingEvenCyclePath_const_two_repaired` and `Papers.arxiv_2303_15635.isSpexExtremal_intersectingEvenCyclePath_const_two_iff_repaired`.

### 4. Remark 3 (`\label{remark three on intersecting cycles and paths}`, `main.tex:172–177`) and Theorem 1.8 (`\label{theorem small subgraph of intersecting even cycle}`, `main.tex:181–184`): $H \subseteq F_{n,t}$ vs. $H \subseteq S_{n,t}^+$

- **Source statements**: Remark 3 asserts that for every connected bipartite subgraph $H \subseteq C_{4,\dots,4}$, $H \subseteq F_{n,t}$ implies $H \subseteq S_{n,t}^+$. Relying on Remark 3, the second branch of Theorem 1.8 states that if $k_1 = \dots = k_t$ (intended $= 2$), $H \subseteq C_{2k_1,\dots,2k_t}$ is connected with smallest color class of size $\kappa + 1$, and $H \subseteq F_{n,\kappa}$, then $\mathrm{SPEX}(n, H) = \{S_{n,\kappa}\}$ for sufficiently large $n$.
- **Note**: For $t = 2$ ($\kappa = 2$), the path $H = \mathcal{CP}_{;4,4} \cong P_7$ is a connected bipartite subgraph of $C_{4,4}$ whose unique bipartition has color classes of sizes $3 = \kappa + 1$ and $4$. For every $n \ge 7$, $H \subseteq F_{n,2}$, yet $S_{n,2}^+$ is $H$-free for every $n$ (since $S_{n,2}^+$ has only one edge outside $K_2$). Because $\lambda(S_{n,2}) < \lambda(S_{n,2}^+)$ for all $n \ge 4$, $S_{n,2}$ is not spectrally $H$-extremal for any $n \ge 4$.
- **Formalized counterexample**: `Papers.arxiv_2303_15635.free_iecPath_zero_two_two_snkPlusGraph_two`, `Papers.arxiv_2303_15635.not_isSpexExtremal_snkGraph_two_iecPath_zero_two_two`, and `Papers.arxiv_2303_15635.disproof_remark_three_and_small_subgraph`.
- **Formalized statement**: Replacing $H \subseteq F_{n,\kappa}$ by $H \subseteq S_{n_0,\kappa}^+$ uniformly across both branches yields `Papers.arxiv_2303_15635.isSpexExtremal_smallSubgraph_iff_repaired`, while the literal first branch ($\max_i k_i \ge 3$ and $H \subseteq S_{n_0,\kappa}^+$) is formalized unchanged in `Papers.arxiv_2303_15635.isSpexExtremal_smallSubgraph_iff_of_exists_three_le`.

### 5. Lemma 3.8 (`\label{bounds on turan number for 1-subdivisions}`, `main.tex:341–346`) and Lemma 3.9 (`\label{extremal not containing C4}`, `main.tex:349–355`): Literal Equality vs. Upper Bound

- **Source statements**: Both lemmas are printed with literal equality $\mathrm{ex}(n, H) = C n^{3/2 - \delta}$ (rather than the upper bound $\mathrm{ex}(n, H) \le C n^{3/2 - \delta}$ proved by Conlon–Lee 2021, Theorem 1.3, and used in Section 3).
- **Note**: For $H = C_6 \cong C_{2 \cdot 3}$ (which is $C_4$-free and bipartite with maximum degree $2$), no constants $C > 0$, $\delta > 0$, and $N_0 \in \mathbb{N}$ can satisfy the exact identity $\mathrm{ex}(n, C_6) = C n^{3/2 - \delta}$ for all $n \ge N_0$ (the integer-valued function $\mathrm{ex}(n, C_6)$ cannot match a single non-constant power function $C n^{3/2 - \delta}$ on all sufficiently large $n$).
- **Formalized counterexamples**: `Papers.arxiv_2303_15635.not_exists_eventually_extremalNumber_eq_cycleGraph_six`, `Papers.arxiv_2303_15635.not_exists_eventually_extremalNumber_eq_intersectingEvenCycle_three`, `Papers.arxiv_2303_15635.not_exists_const_delta_extremalNumber_eq_cycleGraph_six`, and `Papers.arxiv_2303_15635.not_exists_const_delta_extremalNumber_eq_intersectingEvenCycle_three`.
- **Amended statements**: Upper bounds `≤ C * n ^ (3 / 2 - δ)` are proved in `Papers.arxiv_2303_15635.exists_const_delta_extremalNumber_le_of_free_cycleGraph_four_deg_le_two` and `Papers.arxiv_2303_15635.exists_const_delta_extremalNumber_le_intersectingEvenCycle`.

### 6. Lemma 3.10 (`\label{bounds on lambda}`, `main.tex:359–361`): First Inequality at $\kappa = 1$

- **Source statement**: $\sqrt{\kappa n} \le \frac{\kappa - 1 + \sqrt{(\kappa - 1)^2 + 4\kappa(n - \kappa)}}{2} = \lambda(S_{n,\kappa}) \le \lambda(G)$.
- **Note**: When $\kappa = 1$ (corresponding to $t = 1, k_1 = 2$, i.e. $C_4$), $\lambda(S_{n,1}) = \sqrt{n - 1} < \sqrt{n}$ for every $n \ge 1$. Moreover, at $n = 2$, $F_{2,1} \cong K_2$ is spectrally $C_4$-extremal with $\lambda(F_{2,1}) = 1 < \sqrt{2}$.
- **Formalized counterexamples**: `Papers.arxiv_2303_15635.not_bounds_on_lambda_first_ineq_at_one` and `Papers.arxiv_2303_15635.isSpexExtremal_fnkGraph_two_one_c4`.
- **Amended statements**: For $\kappa \ge 2$ and $n \ge 4\kappa$ (sufficient for $(\kappa - 1)n \ge \kappa^2$), $\sqrt{\kappa n} \le \lambda(S_{n,\kappa}) \le \lambda(G)$ holds (`Papers.arxiv_2303_15635.sqrt_mul_le_adjSpectralRadius_snkGraph` and `sqrt_kappa_mul_le_adjSpectralRadius_of_isSpexExtremal`); for $\kappa = 1$, $\lambda(S_{n,1}) \le \lambda(G)$ still holds for all $n \ge 1$ (`adjSpectralRadius_snkGraph_le_of_isSpexExtremal`), and $\sqrt{n} < \lambda(F_{n,1})$ holds for all $n \ge 3$ (`sqrt_lt_adjSpectralRadius_fnkGraph_one`).

## Source & Attribution

- **Title**: *Spectral Turán problems for intersecting even cycles*
- **Author(s)**: Dheer Noal Desai
- **Copyright**: Copyright © 2024 Dheer Noal Desai (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.15635 (`arXiv:2303.15635v2`); DOI: https://doi.org/10.1016/j.laa.2023.11.018; Linear Algebra and its Applications (Rank #116)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Main Formalized Results

All paper declarations live inside `namespace Papers.arxiv_2303_15635` under `Papers/arxiv_2303_15635/`.

| Paper item (`main.tex`) | Lean declaration(s) | Notes |
|:--- |:--- |:--- |
| Theorem 1.1 | `isContained_of_bipartite_maxDegree_le_avgDegree_repaired`, `alonturan_counterexample_octahedron` | Repaired with $r \le \lvert A\rvert$ (see `## Formalization Notes`) |
| Eq. (1) | `extremalNumber_intersectingEvenCycle_le_aks_exact`, `extremalNumber_intersectingEvenCycle_le_aks_asymp` | Quantitative Alon–Krivelevich–Sudakov upper bound |
| Theorem 1.2 | `isLittleO_extremalNumber_of_bipartite_maxDegree_free_cycleGraph_four`, `conlonJanzerLee_counterexample_at_one` | Repaired with $r \ge 2$ (see `## Formalization Notes`) |
| Theorem 1.3 | `isBigO_extremalNumber_of_bipartite_maxDegree_le` | $O(n^{2-1/t})$ Turán bound |
| Theorem 1.4 | `spex_intersectingEvenCycle_of_exists_three_le`, `isSpexExtremal_intersectingEvenCycle_iff_of_exists_three_le` | $\mathrm{SPEX}(n, C_{2k_1,\dots,2k_t}) = \{S_{n,\kappa}^+\}$ for $\max k_i \ge 3$ |
| Theorem 1.5 | `spex_intersectingEvenCycle_const_two`, `isSpexExtremal_intersectingEvenCycle_const_two_iff` | $\mathrm{SPEX}(n, C_{4,\dots,4}) = \{F_{n,t}\}$ |
| Turán Corollary (`main.tex:141`) | `eventually_extremalNumber_intersectingEvenCycle_le_sqrt`, `eventually_extremalNumber_intersectingEvenCycle_le` | $\mathrm{ex}(n, C_{2k_1,\dots,2k_t}) \le \frac{1}{2}(\sqrt{\kappa}+o(1))n^{3/2} \le \frac{1}{2}(\kappa+o(1))n^{3/2}$ |
| Remark 1 | `isSpexExtremal_iff_iso_of_isContained_of_spectral_unique`, `min_card_bipartition_eq_kappaVal_add_one_of_connected_free_snkPlusGraph`, `min_card_bipartition_eq_kappaVal_add_one_of_connected_free_fnkGraph`, `min_card_bipartition_eq_kappaVal_add_one_of_connected_free_snkGraph` | Subgraph transfer and minimum color-class size $\kappa + 1$ |
| Theorem 1.6 | `spex_intersectingEvenCyclePath_of_exists_three_le`, `isSpexExtremal_intersectingEvenCyclePath_iff_of_exists_three_le` | $\mathrm{SPEX}(n, \mathcal{CP}) = \{S_{n,\kappa}^+\}$ for $\max\{k_i, p_j\} \ge 3$ |
| Theorem 1.7 | `spex_intersectingEvenCyclePath_const_two_repaired`, `isSpexExtremal_intersectingEvenCyclePath_const_two_iff_repaired` | Repaired with $t_1 \ge 1$ and $p_j = 2$ (see `## Formalization Notes`) |
| Remark 2 | `iecDeleteNoncenterEdges_isContained_snkPlusGraph`, `iecDeleteNoncenterEdges_isContained_fnkGraph`, `free_iecDeleteNoncenterEdges_snkGraph` | Non-center edge-deleted subgraphs |
| Remark 3 & Theorem 1.8 | `isSpexExtremal_smallSubgraph_iff_of_exists_three_le`, `isSpexExtremal_smallSubgraph_iff_repaired`, `disproof_remark_three_and_small_subgraph` | First branch faithful; second branch repaired to $H \sqsubseteq S_{n_0,\kappa}^+$ (see `## Formalization Notes`) |
| Section 3 (`main.tex:217–513`) | `TemplatePathLemmas`, `FourCycleSpex`, `SpectralAndConnectedLemmas`, `PrelimLemmas` | Lemmas 3.1–3.12 and Remarks 4–5 (with Lemma 3.8–3.10 repairs in `## Formalization Notes`) |
| Section 4 (`main.tex:515–724`) | `StructuralWeightLemmas`, `ExceptionalSetEmpty`, `AlmostBipartiteAndMinors` | Lemmas 4.1–4.7, Claims 4.2.1 & 4.3.1, $\lvert L'\rvert = \kappa$, $\mathcal{E} = \emptyset$ |
| Section 6 (`main.tex:733–772`) | `adjSpectralRadius_le_snkPlusGraph_of_not_isMinor_iec`, `remark_snkPlusGraph_and_fnkGraph_not_isMinor`, `theorem_minor_free_iff`, `minorSpex_of_iso_join_disjointCliques_and_isSpexExtremal` | Remarks 6–7, Theorem 6.1, and closing clique-join minor-extremality criterion |

## Module Map

### Paper Modules (`Papers/arxiv_2303_15635/`)

- `Papers/arxiv_2303_15635/`: Umbrella entry point re-exporting all 15 paper modules.
- `Papers/arxiv_2303_15635/IntersectingCycles.lean`: Definitions and bipartition/containment API for $C_{2k_1,\dots,2k_t}$, $\mathcal{CP}_{2k_1,\dots,2k_{t_1};2p_1,\dots,2p_{t_2}}$, and non-center edge-deleted subgraphs.
- `Papers/arxiv_2303_15635/Definitions.lean`: Extremal templates ($M_k$, $S_{n,k}$, $S_{n,k}^+$, $F_{n,k}$, $K_{a,b}^p$, $K_{a,b}^m$), Section 2 auxiliary constants (`sectionTwoBounds`), and Perron-weight/distance-layer subsets.
- `Papers/arxiv_2303_15635/TemplatePathLemmas.lean`: Intersecting-cycle containment, template freeness, bipartite path slicing (Lemmas 3.4–3.5), and neighborhood edge/degree-sum bounds.
- `Papers/arxiv_2303_15635/FourCycleFreeCore.lean` & `FourCycleSpex.lean`: Self-contained proofs of $\mathrm{SPEX}(n, C_4) = \{F_{n,1}\}$ and $\mathrm{SPEX}(n, P_4) = \{S_{n,1}\}$.
- `Papers/arxiv_2303_15635/LiteratureBounds.lean`: External Turán bounds from Sections 1 and 3 and repaired template freeness for $F_{n, t_1+t_2}$.
- `Papers/arxiv_2303_15635/SpectralAndConnectedLemmas.lean` & `PrelimLemmas.lean`: Section 3 spectral inequalities, degree-square bounds, Turán bounds, Perron weight-set cardinality bounds, and connectedness.
- `Papers/arxiv_2303_15635/StructuralWeightLemmas.lean`: Section 4 degree lower bounds, closed two-ball edge bounds, and $\lvert L'\rvert = \kappa$ (Lemmas 4.1–4.4).
- `Papers/arxiv_2303_15635/ExceptionalSetEmpty.lean`: Neighborhood eigenweight lower bound (Lemma 4.5) and $\mathcal{E} = \emptyset$ with spanning $K_{\kappa, n-\kappa}$ (Lemma 4.7).
- `Papers/arxiv_2303_15635/AlmostBipartiteAndMinors.lean`: Embeddings of $C_{2k_1,\dots,2k_t}$ into $K_{a,b}^p$ and $K_{a,b}^m$ (Lemma 4.6) and clique-join minor-to-subgraph reduction.
- `Papers/arxiv_2303_15635/SmallSubgraphAndTuran.lean`: Small-subgraph swap engine, spectral-to-Turán bridge (`main.tex:141`), and Section 1 remarks.
- `Papers/arxiv_2303_15635/MainTheorems.lean`: Theorems 1.4, 1.5, Turán corollary, Theorem 1.6, amended Theorem 1.7, and Theorem 1.8.
- `Papers/arxiv_2303_15635/MinorFreeApplications.lean`: Section 6 minor-free spectral Turán results (Remarks 6–7, Theorem 6.1, and the clique-join criterion).
- `Papers/arxiv_2303_15635/SourceErrata.lean`: Genuine-carrier counterexamples and universal refutations for the compiled source discrepancies documented in `## Formalization Notes`.

### Supporting Library Modules (`PaperLib/`)

- `PaperLib/Combinatorics/SpectralGraph/NonnegMatrixBounds.lean`: Collatz–Wielandt and row/column-sum spectral-radius bounds for nonnegative real matrices, max-normalized Perron eigenvectors, and canonical `SimpleGraph.spexRadius`, `IsSpexExtremal`, and `IsMinorSpexExtremal` APIs.
- `PaperLib/Combinatorics/ExtremalGraphTheory/BipartiteMaxDegree/Basic.lean`: Greedy bipartite copy extension, Alon–Krivelevich–Sudakov (2003, Thm. 2.2), and Füredi/AKS $O(n^{2-1/t})$ extremal bounds.
- `PaperLib/Combinatorics/ExtremalGraphTheory/BipartiteMaxDegree/ConlonLee.lean`: Conlon–Lee (2021, Thm. 1.3) sub-$n^{3/2}$ Turán bound for $C_4$-free bipartite graphs of right maximum degree at most $2$.
- `PaperLib/Combinatorics/ExtremalGraphTheory/SubdivisionAsymptotics/{PaddingPeeling,RamseyComplex,Basic}.lean`: Linear hypergraph padding/peeling, Ramsey complex extraction, and the Conlon–Janzer–Lee (2021) $o(n^{2-1/r})$ theorem for $C_4$-free bipartite graphs of right maximum degree at most $r \ge 2$.
