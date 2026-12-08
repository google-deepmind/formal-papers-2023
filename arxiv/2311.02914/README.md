# Tight Upper Bound on the Clique Size in the Square of 2-Degenerate Graphs

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Seog-Jin Kim and Xiaopan Lian, *"Tight Upper Bound on the Clique Size in the Square of 2-Degenerate Graphs"* (`arXiv:2311.02914v1`, 2023; Journal of Graph Theory, 2024, DOI: `10.1002/jgt.23201`).

All results are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external axioms.

## Formalization Notes

The notes below record four intermediate proof-step and auxiliary-claim discrepancies identified during the Lean 4 formalization of Seog-Jin Kim and Xiaopan Lian, *"Tight Upper Bound on the Clique Size in the Square of 2-Degenerate Graphs"* (`arXiv:2311.02914v1`, `Clique-bound-2-generate-graph-Nov6.tex`). All main results of the paper — including Theorem 1.6 with the exact constant $D_0 = 3{,}292{,}872$, Theorem 1.5, Theorem 2.3, Theorem 2.4, and Theorem 2.5 — hold unconditionally as stated and are proved under standard Lean axioms.

---

### 1. Non-$2$-Degeneracy of the Auxiliary Graph $J^*$ When $U \neq \emptyset$

- **Source location**: `arXiv:2311.02914v1`, Section 3.3, Claim 3.25 (lines 1717–1719): *"$J^*$ is a $2$-degenerate bipartite graph."*
- **Note**: In the construction of $J^*$ (lines 1666–1680), each vertex $u \in U \subseteq T^*$ is duplicated as $u^*$ in the left bipartition class $W \cup U^*$ and joined to $N_G[u] \cap T^*$ (including its own copy $u \in T^*$). When $U$ contains edges inside $G[T^*]$, duplicating $u$ replaces a $2$-degenerate induced subgraph of $G[T^*]$ by a bipartite double cover with self-loops resolved into matching edges $u^* u$, which need not remain $2$-degenerate. In particular, if $G[T^*]$ contains a triangle on $U$, the induced subgraph of $J^*$ on $\{u_1^*, u_2^*, u_3^*\} \cup \{u_1, u_2, u_3\}$ is $K_{3,3}$, whose minimum degree is $3$.
- **Lean counterexample**: `Papers/arxiv_2311_02914/Errata.lean`, `counterexampleGraphK3`, `counterexampleGraphK3_not_jStar_isDegenerate`, and `counterexample_jStar_not_isDegenerate` (two vertex-disjoint triangles on `Fin 6` with $W = \emptyset$ and $U = T^* = \mathrm{univ}$, satisfying $2$-degeneracy of $G$, $|T^*| = 6$, and Claim 3.18(1)–(2), yet `¬ (jStar ...).IsDegenerate 2`).
- **Formalization**: `JStar.lean` proves that $J^*$ is always bipartite (`jStar_isBipartite`) and is $2$-degenerate when $U = \emptyset$ (`jStar_isDegenerate_two_of_U_empty`). For arbitrary $U \subseteq T^*$, the proof works directly with the $2$-degenerate subgraph $G[W \cup T^*]$ (which is a genuine subgraph of $G$) rather than passing through $2$-degeneracy of $J^*$.

---

### 2. Parts (1)–(3) of Claim 3.26 When $U \neq \emptyset$

- **Source location**: `arXiv:2311.02914v1`, Section 3.3, Claim 3.26 (lines 1751–1760), asserting for $(x, y, z) = (\alpha_2 + \beta_2, \alpha_3 + \beta_3, \alpha_4 + \beta_4 + \alpha_5 + \beta_5)$:
  1. $x + y + z \le 8$, and if $x + y + z = 8$, then $y = z = 0$ and $x = 8$;
  2. $y + z \le 4$, and if $y + z = 4$, then $z = 0$ and $y = 4$;
  3. $z \le 2$.
- **Note**: The proof in the paper deduces (1)–(3) from the $2$-degeneracy of $J^*$, which can fail when $U \neq \emptyset$. Under all standing assumptions of Section 3.3 ($G$ is $2$-degenerate, $|T^*| = 6$, $U \subseteq T^*$, $W \cap T^* = \emptyset$, and Claim 3.18(1)–(2)), each of (1), (2), and (3) admits a counterexample when $U \neq \emptyset$:
  - Part (1): a $12$-vertex $2$-degenerate graph with $T^* = \{0, \dots, 5\}$, $U = \{0, 1, 2\}$ inducing a triangle, and $W = \{6, \dots, 11\}$ consisting of three pairs of degree-$3$ vertices adjacent to $\{0, 1, 3\}$, $\{1, 2, 4\}$, and $\{0, 2, 5\}$ respectively gives $(x, y, z) = (9, 0, 0)$, so $x + y + z = 9 > 8$.
  - Part (2): a $6$-vertex, $9$-edge $2$-degenerate graph with edges $01, 02, 12, 03, 23, 04, 24, 35, 45$ and degree sequence $(4, 2, 4, 3, 3, 2)$ with $W = \emptyset$ and $U = T^*$ gives $(x, y, z) = (2, 2, 2)$, so $y + z = 4$ while $z = 2 \neq 0$.
  - Part (3): a $6$-vertex, $9$-edge $2$-degenerate graph (the $3$-sun: triangle $\{0, 1, 2\}$ with vertices $3, 4, 5$ joined to $\{0, 1\}$, $\{1, 2\}$, $\{0, 2\}$ respectively, degree sequence $(4, 4, 4, 2, 2, 2)$) with $W = \emptyset$ and $U = T^*$ gives $(x, y, z) = (3, 0, 3)$, so $z = 3 > 2$.
- **Lean counterexamples**: `Papers/arxiv_2311_02914/Errata.lean`, `counterexample_claim_valueofxyz_part1`, `counterexample_claim_valueofxyz_part2`, and `counterexample_claim_valueofxyz_part3`.
- **Formalization**: `JStar.lean` proves Claim 3.26 verbatim whenever $J^*$ is $2$-degenerate, and in particular whenever $U = \emptyset$ (`claim_valueofxyz_of_isDegenerate_bipartite`, `claim_valueofxyz_of_U_empty`). For general $U \subseteq T^*$, `JStar.lean` proves the unconditional linear bound
  $$3x + 5y + 6z \le 30$$
  (`three_mul_jStarX_add_five_mul_jStarY_add_six_mul_jStarZ_le_thirty`) directly from the $2$-degeneracy of $G[W \cup T^*]$ (using $|E(G[T^*])| \le 2 \cdot 6 - 3 = 9$, handshaking on $T^*$, and $|E(G[W_+ \cup T^*])| \le 2(|W_+| + 6) - 3$ for the subset $W_+ \subseteq W$ of vertices with at least $3$ neighbors in $T^*$). Combined with the main inequality $3x + 5y + 6z > 30$ (`weighted_count_gt_thirty` in `FinalStep.lean`), this yields the contradiction needed for Theorem 1.6 without needing Claim 3.26 when $U \neq \emptyset$.

---

### 3. Algebraic Reduction in the Proof of Claim 5.8 (Appendix)

- **Source location**: `arXiv:2311.02914v1`, Appendix, Claim 5.8 (lines 2158–2171, display at line 2168), together with the minor threshold discrepancy $D \ge 1733$ (Section 2, line 337) vs. $D \ge 1732$ (Appendix restatement, line 1848).
- **Note**: In line 2168, the proof writes
  $$\frac{15 D + 6 \cdot 72}{D/4 - 4} = 60 + \frac{12 \cdot 144}{D - 4} < 61$$
  for $D > 1732$. Multiplying numerator and denominator by $4$ instead gives
  $$\frac{15 D + 6 \cdot 72}{D/4 - 4} = \frac{60 D + 1728}{D - 16} = 60 + \frac{60 \cdot 16 + 1728}{D - 16} = 60 + \frac{2688}{D - 16},$$
  which is strictly less than $61$ if and only if $D > 2704$ (i.e., $D \ge 2705$). At $D = 1733$, the left-hand side is $\frac{26427}{1717/4} \approx 61.566 > 61$, while $60 + \frac{12 \cdot 144}{1733 - 4} \approx 60.9994 < 61$.
- **Lean counterexample**: `Papers/arxiv_2311_02914/Errata.lean`, `discharge_exact_identity`, `discharge_bound_exceeds_61_at_1733`, and `discharge_bound_lt_61_iff`.
- **Formalization**: `Discharging.lean` proves Claim 5.8 at the paper's fixed threshold $t = D - 16$ for all $D \ge 2705$ (`card_sdiff_cySubset_lt_61_of_ge_2705`). Furthermore, using the tighter token lower bound (`card_le_token_bound_sharp` in `Tokens.lean`, which improves the $+7$ constant in Claim 5.1 to $+3$) and choosing threshold $t = D$ when $2 |S| > 5 D + 6$ and $t = D - 6$ when $5 D < 2 |S| \le 5 D + 6$, `Discharging.lean` proves Theorem 1.5 (part 2), Theorem 2.4, and Theorem 2.5 (`exists_nice_decomp_of_gt_five_halves`, `thm_modify_exists_nice_subgraph`) for all $D \ge 1729$ (hence in particular for both $D \ge 1732$ and $D \ge 1733$).

---

### 4. Excluding $w \in R_v$ via Remark 3.3 in the Proof of Claim 3.23

- **Source location**: `arXiv:2311.02914v1`, Section 3.3, proof of Claim 3.23 (line 1585): *"Additionally, recall that for $v \in V_{i,j}$ each vertex in $R_v$ has one neighbor $v$ and another neighbor in $D_{i,j} \subseteq S$. Thus, by Remark 3.3 with $w \in R^*$, we have that $w \in R^* \setminus R_v$."*
- **Note**: Remark 3.3 (line 381) bounds $|N_G(w) \cap S^*| \le 2$, not $|N_G(w) \cap S| \le 2$. A vertex $w \in R_v \subseteq R^*$ has two neighbors in $S^*$ (namely $v \in V_{i,j} \subseteq S^*$ and a vertex $s' \in D_{i,j} \subseteq S^*$), which does not preclude $w$ from also being adjacent to a vertex $u \in Z \subseteq S_{i,j} \subseteq S \setminus S^*$. Consequently, properties (a)–(e) of Section 3 and Remark 3.3 do not by themselves rule out $w \in R_v$.
- **Lean counterexample**: `Papers/arxiv_2311_02914/Errata.lean`, `counterexampleGraphRv`, `counterexampleGraphRv_isDegenerate`, and `counterexample_rv_step_fails` (an $8$-vertex $2$-degenerate graph with $S = \{4, 5, 7\}$, $S^* = \{4, 5\}$, $T^* = \{0, 1, 2, 3\}$, and $R^* = \{6, 7\}$ satisfying (a)–(e) and Remark 3.3, where $v = 4 \in V_{0,1}$, $u = 7 \in S_{0,1}$, and the unique common neighbor $w = 6$ of $v$ and $u$ belongs to $R_v$).
- **Formalization**: In the Appendix Cranston–Yu construction (lines 2114–2121), any vertex $w \in R^*$ adjacent to two distinct vertices of $S^*$ and to a vertex of $S \setminus S^*$ cannot lie in $\textsc{Big}$ and must belong to the set $W_{\mathrm{CY}} = \mathrm{laterOfNonbasic}$ (`mem_laterOfNonbasic_of_not_mem_bigSet` in `Tokens.lean`), which satisfies $|W_{\mathrm{CY}}| \le 60$ (`exists_nice_decomp_of_gt_five_halves` in `Discharging.lean`). Defining $V_1 = \{s \in V_{i,j} : N_G(s) \cap (W_{\mathrm{CY}} \cap R^*) \neq \emptyset\}$ gives $|V_1| \le 2 |W_{\mathrm{CY}}| \le 120$ by Remark 3.3. Because $|Z| \le 328 < 331$ (saving $10 \bigl(\binom{331}{2} - \binom{328}{2}\bigr) = 9{,}870 \gg 120$ in the bound on $|Q|$), the set $V_{i,j} \setminus (V_0 \cup V_1 \cup Q)$ remains nonempty under the exact threshold $D_0 = 3{,}292{,}872$, and every common neighbor $w$ of $s \in V_{i,j} \setminus (V_0 \cup V_1 \cup Q)$ and $z \in Z$ lies in $R^* \setminus R_v$. This completes the proof of Claim 3.23 (`card_sPair_add_card_dPair_add_two_le` in `FinalStep.lean`) with the paper's exact constant $D_0$.

## Source & Attribution

- **Title**: *Tight Upper Bound on the Clique Size in the Square of 2‐Degenerate Graphs*
- **Author(s)**: Seog-Jin Kim, Xiaopan Lian
- **Copyright**: Copyright © 2023–2024 Seog-Jin Kim, Xiaopan Lian (`arXiv:2311.02914v1`, 2023; Journal of Graph Theory, 2024; retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.02914 (`arXiv:2311.02914v1`); DOI: https://doi.org/10.1002/jgt.23201; Journal of Graph Theory (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Main Results

Every formalizable theorem, claim, remark, construction, and proof argument in the compiled source (`Clique-bound-2-generate-graph-Nov6.tex`, including the Appendix) is formalized inside `namespace Papers.arxiv_2311_02914` on canonical `SimpleGraph` carriers (`SimpleGraph`, `SimpleGraph.maxDegree`, `SimpleGraph.cliqueNum`, `SimpleGraph.IsBipartite`, `SimpleGraph.IsDegenerate`, `SimpleGraph.graphPower`, `SimpleGraph.maxAverageDegree`):

- **Theorem 1.6** (`MainTheorem.lean`): For every finite $2$-degenerate graph $G$ with $\Delta(G) \le D$ and $D \ge D_0 = 6 \cdot \bigl(331 \cdot 2 + 10 \binom{331}{2} + 2000\bigr) = 3{,}292{,}872$, we have $2 \omega(G^2) \le 5 D$, i.e. $\omega(G^2) \le \frac{5}{2} D$ (`cliqueNum_graphPower_two_le_five_halves`, `cliqueNum_graphPower_two_le_five_halves_rat`, `cliqueNum_graphPower_two_le_five_halves_real`, `thm_main`, `thm_main_real`), and the extremal function satisfies $f(D) = \lfloor \frac{5}{2} D \rfloor$ (`maxSquareCliqueNum_eq_five_halves`).
- **Tightness (`TightConstruction.lean`, `MainTheorem.lean`)**: Construction 2.1 (the Hocquard–Kim–Pierron construction) produces a finite $2$-degenerate nice graph $G_D$ (`hkpGraph D`) with $\Delta(G_D) = D$ and $\omega(G_D^2) = \lfloor \frac{5}{2} D \rfloor$ for all $D \ge 8$ (`hkpGraph_isDegenerate_two`, `hkpGraph_maxDegree_eq`, `hkpGraph_cliqueNum_graphPower_two_eq`, `thm_main_tight`).
- **Cranston–Yu bounds and structural modification (`NiceBound.lean`, `Tokens.lean`, `Discharging.lean`)**: Self-contained proofs of Theorem 2.3 (`two_mul_cliqueNum_le_five_mul_of_isNice_max`), Theorem 1.5 (`two_mul_cliqueNum_le_five_mul_add_144`, `two_mul_cliqueNum_le_five_mul_add_120`), Theorem 2.4 (`exists_nice_graph_card_ge_sub_60`), and Theorem 2.5 (`thm_modify_exists_nice_subgraph`, proved for all $D \ge 1729$).
- **Verified intermediate discrepancies (`Errata.lean`, `## Formalization Notes`)**: Four intermediate proof-step and auxiliary-claim discrepancies in `arXiv:2311.02914v1` are certified by compiling Lean counterexamples and repaired cleanly in `Discharging.lean`, `JStar.lean`, and `FinalStep.lean` while preserving all main theorem statements and the exact constant $D_0 = 3{,}292{,}872$.

## Module Map

| Module | Paper Section | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2311_02914/Defs.lean` | Sections 1–3, Appendix | `squareCliqueThreshold`, `deleteEdgesOutside`, `IsLaterDegeneracyOrdering`, `IsNice`, `IsNiceWithOrder`, `maxSquareCliqueNum`, `firstIndexIn`, edge and `3 D - 1` clique bounds |
| `Papers/arxiv_2311_02914/Multigraph.lean` | Sections 3.1–3.2 | `EdgeMultigraph`, `IsSquareAuxMultigraph`, `testMultigraph_bound`, Claim 3.9, Claim 3.13, Claim 3.10 |
| `Papers/arxiv_2311_02914/TightConstruction.lean` | Section 1 remark, Section 2 (Construction 2.1) | `isDegenerate_two_maxAverageDegree_lt_four`, `HKPVertex`, `hkpGraph`, `hkpClique`, `hkpGraph_isDegenerate_two`, `hkpGraph_isNice`, `hkpGraph_maxDegree_eq`, `hkpGraph_cliqueNum_graphPower_two_eq` |
| `Papers/arxiv_2311_02914/H0Complete.lean` | Section 3.2 | `three_le_underlying_degree` (Claim 3.12), `compl_underlying_triangleFree` (Claim 3.15), `underlying_eq_top` (Claim 3.16, all 8 Figure 3 multigraphs), `two_mul_edgeCount_le_five_mul` |
| `Papers/arxiv_2311_02914/NiceBound.lean` | Section 2 (Theorem 2.3), Section 3.1 | `afterSet`, `restSet`, Remark 3.3, Claims 3.4 and 3.5, `auxMultigraph` (Construction 3.6), `two_mul_card_le_five_mul_of_isNice`, `two_mul_cliqueNum_le_five_mul_of_isNice_max` |
| `Papers/arxiv_2311_02914/Tokens.lean` | Appendix | `primaryTokens`, `secondaryTokens`, `totalTokens`, Claim 5.1 (token lower and upper bounds), `bigSet`, `basicSet`, `nonbasicSet`, `cySubset`, `cyGraph`, `cyOrder`, Claims 5.3, 5.6, 5.7 |
| `Papers/arxiv_2311_02914/Discharging.lean` | Section 1 (Theorem 1.5), Section 2 (Theorems 2.4, 2.5), Appendix (Claim 5.8) | `two_mul_cliqueNum_le_five_mul_add_144`, `two_mul_cliqueNum_le_five_mul_add_120`, `exists_nice_graph_card_ge_sub_60`, `card_sdiff_cySubset_lt_61_of_ge_2705`, `exists_nice_decomp_of_gt_five_halves`, `thm_modify_exists_nice_subgraph` |
| `Papers/arxiv_2311_02914/BasicFramework.lean` | Section 3.1, Section 3.2 specialization | Remark 3.1, Claims 3.10, 3.11, Claim 1, `hstar_underlying_eq_top` |
| `Papers/arxiv_2311_02914/JStar.lean` | Section 3.3 ($J^*$ and Claim 3.26) | `jStar`, `jStarX`, `jStarY`, `jStarZ`, `jStar_isBipartite`, `jStar_isDegenerate_two_of_U_empty`, `claim_valueofxyz_of_U_empty`, `three_mul_jStarX_add_five_mul_jStarY_add_six_mul_jStarZ_le_thirty` |
| `Papers/arxiv_2311_02914/FinalStep.lean` | Section 3.3 | Claims 3.17, 3.18, 3.20, 3.21, 3.23, $D_{i,j}$/$S_{i,j}$/$V_{i,j}$ definitions, `rvSet`, $s_{i,j}$ counting inequality, $3x + 5y + 6z > 30$, `weighted_count_le_thirty`, `not_exists_counterexample_ge_threshold` |
| `Papers/arxiv_2311_02914/Errata.lean` | Verified counterexamples | Compiling counterexamples for all four intermediate discrepancies listed in `## Formalization Notes` |
| `Papers/arxiv_2311_02914/MainTheorem.lean` | Section 1 (Theorem 1.6) | `cliqueNum_graphPower_two_le_five_halves`, `thm_main`, `thm_main_real`, `maxSquareCliqueNum_eq_five_halves`, `thm_main_tight`, and joint intended-domain non-vacuity witnesses |
| `Papers/arxiv_2311_02914/` | Paper entry point | Re-exports all 12 submodules |

## Building

```bash
lake build
```
