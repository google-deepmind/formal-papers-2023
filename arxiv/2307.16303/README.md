# Formalization of *HODLR3D: Hierarchical matrices for $N$-body problems in three dimensions* (`arXiv:2307.16303v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All line numbers and labels below refer to the compiled preprint source `mainArticle.tex` (`arXiv:2307.16303v1`, 2023-07-30). Every statement discrepancy listed below is verified by one or more compiling counterexamples in the Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), alongside the repaired formalization used in the main theorems.

### 1. Section 1.1 (Theorem 1, lines 191 & 193) and Section 3.2 (Corollary 1, line 438): Index Typo and Redundant Dimension Hypothesis

- **Printed statement (`arXiv:2307.16303v1`)**: The sum defining the potential is written $\phi_i = \sum_{j=1}^N \frac{q_j}{|w_j - z_j|}$ with matrix entry $A_{ij} = \frac{1}{|w_j - z_j|}$, alongside the hypothesis $M \ge N$ (repeated as $N \le M$ in Corollary 1, line 438).
- **Note**: Using $w_j$ instead of $w_i$ makes every row $i$ of $A$ identical and independent of the target location $w_i$, contradicting the intended target-dependent potential $\phi_i = \sum_{j=1}^N \frac{q_j}{\|w_i - z_j\|_2}$. Additionally, the multipole rank proofs hold for arbitrary target and source counts $M, N \in \mathbb{N}$ without requiring $M \ge N$.
- **Counterexample**: `tm_ranks3D_index_typo_counterexample` ([RankScalingAndErrata.lean](Papers/arxiv_2307_16303/RankScalingAndErrata.lean)) exhibits two quasi-uniform unit charges in $[0, 1]^3$ and two well-separated targets $w_0 = (2, 0, 0)$, $w_1 = (3, 0, 0)$ where the literal $A_{ij} = 1/\|w_j - z_j\|_2$ fails to match the true potential.
- **Formalized statement**: `laplacePotential`, `kernelBlock`, `tm_ranks3D`, and `laplace_multipole_rank_approx` use $\|w_i - z_j\|_2$ and drop the redundant $M \ge N$ hypothesis.

### 2. Section 3.2 (Corollary 1, line 444): Unqualified `"for any p"` Quantifier

- **Printed statement (`arXiv:2307.16303v1`)**: States that $\tilde{A}$ has maximum rank $\tau = (p + 1)^2$ "and for any $p$, we have $|\phi_i - (\tilde{A}\vec{q})_i| < \epsilon$, where $\epsilon > 0$ and $1 \le i \le M$."
- **Note**: The truncation error bound requires choosing $p$ sufficiently large ($p \ge \mathrm{multipoleOrder}(Q, a, r_{\min}, \varepsilon)$) rather than holding uniformly for all $p \in \mathbb{N}$.
- **Counterexample**: `tm_prank_forall_p_counterexample` ([RankScalingAndErrata.lean](Papers/arxiv_2307_16303/RankScalingAndErrata.lean)) constructs a single unit charge at $(1/2, 0, 0)$ inside the unit ball ($a = 1$) and target $(2, 0, 0)$ with $\varepsilon = 1/100$, proving that the degree-$p$ multipole matrix fails `< 1/100` at $p = 0$ (error $1/6$) and $p = 1$ (error $1/24$).
- **Formalized statement**: `laplace_multipole_rank_approx` ([MultipoleRank.lean](Papers/arxiv_2307_16303/MultipoleRank.lean)) states the threshold hypothesis `multipoleOrder Q a rmin ε ≤ p`.

### 3. Section 3.2 (Proof of Theorem 1, Cases (ii)–(iv), lines 504, 563, 657–661): Intermediate Geometric and Error-Budget Constants

- **Case (ii) sphere radius (line 504)**: For the 7 non-vertex-sharing level-1 subcubes $\mathbf{B}_1^{(1)}$ of $[0, l]^3$, the text prints center $(l/4, l/4, l/4)$ and radius $r_s^{(1)} = l\sqrt{17}/4$ (while immediately stating $c = \sqrt{27/19}$). The tight circumscribing radius of $\mathbf{B}_1^{(1)}$ around $(l/4, l/4, l/4)$ is $l\sqrt{19}/4$, matching $c = (3l\sqrt{3}/4) / (l\sqrt{19}/4) = \sqrt{27/19}$.
  - *Counterexample*: `proof_case_ii_sphere_counterexample` ([RankScalingAndErrata.lean](Papers/arxiv_2307_16303/RankScalingAndErrata.lean)) shows point $(39l/40, l/40, 39l/40)$ in subcube $(1, 0, 1)$ lies strictly outside radius $l\sqrt{17}/4$ around $(l/4, l/4, l/4)$.
  - *Repaired proof*: `tm_ranks3D_case_ii` ([RankBounds.lean](Papers/arxiv_2307_16303/RankBounds.lean)) uses radius $l\sqrt{19}/4$.
- **Case (iii) sphere center (line 563)**: For $\mathbf{B}_1 = [0, l]^3$ and $\mathbf{B}_2 = [l, 2l]^2 \times [0, l]$ sharing the edge $x = l, y = l$, the printed sphere center $(l/2, l/4, l/4)$ with radius $l\sqrt{7/8}$ permutes the coordinates relative to the shared $z$-edge: around $(l/2, l/4, l/4)$ the sphere fails to enclose subcube $(0, 1, 1)$ and enters $\mathbf{B}_2$. Splitting along the shared $z$-edge gives two level-$k$ subboxes at height $b$ with center $(l - 3l/2^{k+2}, l - 3l/2^{k+2}, (b + 1/2)l/2^k)$ (at $k=1$, center $(l/4, l/4, l/2)$ for the coarse sphere of $[0,l/2]\times[0,l/2]\times[0,l]$) and enclosing radius $l\sqrt{7/8}/2^k < 3l/(2^{k+1}\sqrt{2})$, yielding the intended ratio $c = 3/\sqrt{7}$.
  - *Counterexample*: `proof_case_iii_sphere_counterexample` ([RankScalingAndErrata.lean](Papers/arxiv_2307_16303/RankScalingAndErrata.lean)) verifies both failure to enclose subcube $(0, 1, 1)$ at $(l/40, 39l/40, 39l/40)$ and penetration into $\mathbf{B}_2$ at $(101l/100, 101l/100, l/4)$.
  - *Repaired proof*: `tm_ranks3D_case_iii` ([RankBounds.lean](Papers/arxiv_2307_16303/RankBounds.lean)) partitions each level-$k$ strip into $2^k$ $z$-slabs enclosed in spheres of radius $l\sqrt{7/8}/2^k$ separated by $3l/(2^{k+1}\sqrt{2})$.
- **Case (iv) geometric error sum (lines 657–661)**: With $\epsilon_1 = \epsilon_k / 2^k$ ($\epsilon_k = 2^k \epsilon_1$), the level sum is $\sum_{k=1}^\kappa 4^k (2^k \epsilon_1) = \frac{8}{7}(8^\kappa - 1)\epsilon_1$ rather than the printed $\frac{4}{7}(8^\kappa - 1)\epsilon_1$, so setting $\epsilon_1 = \epsilon / 8^\kappa$ fails `< ε` for all $\kappa \ge 1$ and exceeds $8^\kappa \epsilon_1$ for all $\kappa \ge 2$.
  - *Counterexample*: `proof_case_iv_eps_sum_counterexample` ([RankScalingAndErrata.lean](Papers/arxiv_2307_16303/RankScalingAndErrata.lean)).
  - *Repaired proof*: `tm_ranks3D_case_iv` ([RankBounds.lean](Papers/arxiv_2307_16303/RankBounds.lean)) indexes levels by $0 \le k < L$ with $4^{k+1}$ sub-blocks at level $k$ and allocates $\epsilon_k = 2^k (\epsilon / 8^L)$ per block, whose total error sum satisfies $\sum_{k=0}^{L-1} 4^{k+1} \cdot 2^k \frac{\epsilon}{8^L} = \frac{4}{7}(8^L - 1)\frac{\epsilon}{8^L} < \epsilon$.

### 4. Section 4, Tables 3–6 (lines 736–801) and Comparison Remark (line 734)

Direct enumeration of all ordered octree block pairs at level $L \ge 1$ (`PairCounts.lean` and `BlockCounts.lean`) confirms exact closed-form counts satisfying the `64^L` conservation law (`leafCoverage_hodlr3d`). Eleven of the thirteen printed formulas in Tables 3–6 disagree with these exact counts (including an undefined symbol `x` in Table 4 row 4), and the prose comparison at line 734 reverses at $L = 1$:

| Table & Scheme | Printed Expression (`arXiv:2307.16303v1`) | Exact Octree Count (`L ≥ 0`) | Counterexample Theorem (`BlockCounts.lean`) |
|:--- |:--- |:--- |:--- |
| Table 3: HODLR(EV) dense | $9 \cdot 8^L - 2 \cdot 4^{L+1}$ | $7 \cdot 8^L - 6 \cdot 4^L$ | `table3_ev_counterexample` ($L=1$: $40 \ne 32$) |
| Table 3: HODLR3D dense | $\frac{1}{3}(67 \cdot 8^L - 120 \cdot 4^L + 56 \cdot 2^L)$ | $19 \cdot 8^L - 30 \cdot 4^L + 12 \cdot 2^L$ | `table3_hodlr3d_counterexample` ($L=2$: $864 \ne 784$) |
| Table 3: $\mathcal{H}$-matrix ($\eta=\sqrt{3}$) dense | $\frac{1}{7}(223 \cdot 8^L - 126 \cdot 4^{L+1} + 49 \cdot 2^{L+3} - 104)$ | $27 \cdot 8^L - 54 \cdot 4^L + 36 \cdot 2^L - 8$ | `table3_hmat_counterexample` ($L=2$: $1096 \ne 1000$) |
| Table 4: HODLR(EV) well-sep | $\frac{1}{21}(18 \cdot 8^{L+2} - 42 \cdot 4^{L+3} + 1536)$ | $\frac{1}{7}(288 \cdot 8^L - 672 \cdot 4^L + 384)$ | `table4_ev_counterexample` ($L=2$: $1536 \ne 1152$) |
| Table 4: HODLR3D well-sep | $\frac{1}{21}(444 \cdot 8^{L+1} - 63 \cdot 4^{L+4} + 735 \cdot 2^{L+5} - 10944)$ | $144 \cdot 8^L - 576 \cdot 4^L + 720 \cdot 2^L - 288$ | `table4_hodlr3d_counterexample` ($L=2$: $2496 \ne 2592$) |
| Table 4: $\mathcal{H}$-matrix ($\eta=\sqrt{3}$) well-sep | $\frac{1}{7}(223 \cdot 8^{L+1} - 630 \cdot 4^{L+2}x + 1519 \cdot 2^{L+4} - 6552L - 16008)$ | $216 \cdot 8^L - 1080 \cdot 4^L + 2232 \cdot 2^L - 504L - 1368$ | `table4_hmat_counterexample` (fails for all $x \in \mathbb{Q}$ across $L=1, 2$) |
| Table 5: HODLR(EV) vertex | $\frac{1}{21}(15 \cdot 8^{L+1} - 14 \cdot 4^{L+2} + 104)$ | $\frac{1}{7}(32 \cdot 8^L - 56 \cdot 4^L + 24)$ | `table5_ev_counterexample` ($L=2$: $200 \ne 168$) |
| Table 5: HODLR3D vertex | $\frac{1}{21}(25 \cdot 8^{L+1} - 42 \cdot 4^{L+2} + 49 \cdot 2^{L+4} - 312)$ | $8(2^L - 1)^3$ | `table5_hodlr3d_counterexample` ($L=2$: $232 \ne 216$) |
| Table 6: HODLR(EVF) edge | $\frac{16}{7}(8^L - 1)$ | $\frac{24}{7}(8^L - 1)$ | `table6_evf_edge_counterexample` ($L=1$: $16 \ne 24$) |
| Table 6: HODLR(EVF) face | $\frac{32}{7}(8^L - 1)$ | $\frac{24}{7}(8^L - 1)$ | `table6_evf_face_counterexample` ($L=1$: $32 \ne 24$) |
| Table 6: HODLR(EV) edge | $\frac{1}{21}(30 \cdot 8^{L+1} - 7 \cdot 4^{L+3} + 208)$ | $\frac{1}{7}(72 \cdot 8^L - 112 \cdot 4^L + 40)$ | `table6_ev_edge_counterexample` ($L=1$: $16 \ne 24$) |

- **Line 734 comparison (`L = 1` vs `L ≥ 2`)**: The prose states that the total number of low-rank compressed blocks is higher for $\mathcal{H}$-matrix ($\eta = \sqrt{3}$) than for HODLR3D. While this holds strictly for every $L \ge 2$ (`totalILAllCount_hodlr3d_lt_hmat`), at $L = 1$ HODLR3D compresses $8$ vertex-sharing blocks whereas $\mathcal{H}$-matrix compresses $0$ blocks (`totalILAllCount_hodlr3d_one_gt_hmat`).

### 5. Section 4.1, Algorithm 1 (lines 831 & 838): Leaf Threshold Inequality and Pivot LU Matrix Order

- **Line 831 (`< N_max` vs `≤ N_max`)**: Algorithm 1 prints $L = \min\{l : |\mathcal{C}_i^{(l)}| < N_{\max}\ \forall i\}$, whereas Section 2.1 (line 212) defines a leaf as containing "at most $N_{\max}$ particles." For $N_{\max} = 1$ and $N \ge 1$ particles, no level satisfies $|\mathcal{C}_i^{(l)}| < 1$ (`alg1_leaf_lt_empty_counterexample` in [ComplexityAndErrata.lean](Papers/arxiv_2307_16303/ComplexityAndErrata.lean)); replacing `< N_max` by `≤ N_max` yields `minLeafDepth` (`minLeafDepth_spec`).
- **Line 838 (`K(τ_XY, σ_XY)` vs `K(σ_XY, τ_XY)`)**: Algorithm 1 prints $K(\tau_{XY}, \sigma_{XY}) = L_{XY} R_{XY}$, which is the transpose of the submatrix $K(\sigma_{XY}, \tau_{XY}) = L_{XY} R_{XY}$ in the pivot LU factorization equation (Section 4.1, line 815) and Algorithm 2 (line 869). Substituting the transposed LU factors into Algorithm 2 fails to recover the CUR approximant on asymmetric off-diagonal Laplace blocks (`alg1_transposed_pivot_counterexample` in [ComplexityAndErrata.lean](Papers/arxiv_2307_16303/ComplexityAndErrata.lean)).

### 6. Section 7 (Conclusions, line 1034): Hypercube Intersection Dimension Indexing

- **Printed statement (`arXiv:2307.16303v1`)**: Describes $n$-dimensional hypercube neighbors as sharing "$1$-cube (vertex), $2$-cube (edge), $3$-cube (face), ..., $(n-2)$-cube, $(n-1)$-cube" and states that "$n'$-cube sharing interactions ($1 \le n' \le n - 1$) scale with $\mathcal{O}(N^{n'/n}\log^n(N))$."
- **Note**: In $\mathbb{R}^n$, two distinct intersecting level-$l$ subcubes differing in $n - m$ coordinates by $1$ and agreeing in $m$ coordinates intersect in an $m$-dimensional cube of diameter $(B.\mathrm{side}/2^l)\sqrt{m}$ with $0 \le m \le n - 1$: $0$-cube (vertex, diameter $0$), $1$-cube (edge, diameter $s$), $2$-cube (face, diameter $s\sqrt{2}$), ..., $(n-1)$-cube (facet), while $m = n$ is self-intersection. Under geometric $0$-based dimension $m$, the power scaling $\mathcal{O}(N^{m/n}\log^n N)$ applies to $1 \le m \le n - 1$ (edge through facet), whereas $0$-cube (vertex) interactions scale polylogarithmically.
- **Formalization**: `CubeND.subcube_inter_diam_eq` and `section7_dimension_indexing_erratum` ([IntegralAndParallel.lean](Papers/arxiv_2307_16303/IntegralAndParallel.lean)).

## Source & Attribution

- **Title**: *HODLR3D: Hierarchical matrices for $N$-body problems in three dimensions*
- **Author(s)**: V A Kandappan, Vaishnavi Gujjula, Sivaram Ambikasaran
- **Copyright**: Copyright © 2023 V A Kandappan, Vaishnavi Gujjula, Sivaram Ambikasaran (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.16303 (`arXiv:2307.16303v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all mathematical definitions, theorems, lemmas, corollaries, combinatorial counts, algorithms, asymptotic complexity bounds, integral-equation well-posedness/GMRES convergence properties, parallel allocation identities, and higher-dimensional extensions in `mainArticle.tex` (`arXiv:2307.16303v1`).

All declarations in `Papers.arxiv_2307_16303` and the supporting 3D Laplace multipole module [`PaperLib.Analysis.SpecialFunctions.SphericalHarmonics.Multipole`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/SphericalHarmonics/Multipole.lean) are verified strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero extra axioms, and zero megatheorems.

- **Formalized mathematical content**:
  - Balanced 3D octree subcubes, hierarchical ancestor/parent/child/sibling relations, Euclidean diameter/distance bounds, and strong admissibility (Section 2.2).
  - Five-way interaction classification (`self`, `face`, `edge`, `vertex`, `wellSeparated`), exact boundary-intersection characterizations, weak admissibility (Definition 1), and hierarchical block partitions for HODLR3D, HODLR(EVF), HODLR(EV), and $\mathcal{H}$-matrix ($\eta = \sqrt{3}$).
  - Exact closed-form level-wise and cumulative block counts across depths $1 \dots L$, the $64^L$ leaf-pair conservation law, and rigorous HODLR3D vs $\mathcal{H}$-matrix block comparisons.
  - 3D Laplace multipole expansion (Lemma 1), rank-$(p + 1)^2$ multipole approximation (Corollary 1), full non-asymptotic proofs of Theorem 1 across all four distinct-box cases without assuming $M \ge N$, and `Asymptotics.IsBigO` scaling (including $\mathcal{O}(\log^3 N)$ for vertex-sharing blocks under Footnote 3).
  - Octree particle clusters, leaf-depth stopping, sharp uniform `133` interaction-list and `19` kept-neighbor bounds, forward/backward triangular substitutions, pivot CUR equivalence, in-place transpose-LU solves, HODLR3D matrix-vector recovery, global `< ε` 3D Laplace approximation with $\mathcal{O}(\log^3 N)$ ranks, almost-linear complexity (`Footnote 1`, `Remark 1`), and non-asymptotic operation bounds.
  - Benchmark kernel/metric definitions (Section 5.1, Appendix A), 3D Fredholm integral operator integrability, uniform-in-depth Frobenius norm bounds, accretivity, GMRES convergence, and conditioning sensitivity (Section 5.2), parallel processor/unit counts, three-stage matvec/MPI gather equivalence, and initialization work distribution (Section 6, Appendix B), and the $n$-dimensional HODLR$n$D $2^n$-tree partition and interaction-list bound (Section 7).
- **Non-theorem empirical content**: Experimental plots, runtimes, and empirical singular-value measurements in Sections 3.1, 5, 6, and Appendices A–B are benchmark observations rather than formal mathematical theorems and are reflected through the exact definitions of the kernels, relative numerical rank, metrics, and operation bounds.
- **Discrepancies documented in `## Formalization Notes`**: Verified literal statement/formula discrepancies in `arXiv:2307.16303v1` (Tables 3–6, Section 4 comparison at $L = 1$, Theorem 1/Corollary index typo and `"for any p"` quantifier, Section 3 Cases (ii)–(iv) proof parameters, Algorithm 1 stopping/pivot-order lines, and Section 7 dimension indexing) are amended in the formalization and accompanied by compiling Lean 4 counterexamples in `## Formalization Notes`.

## Module Map

| Module | Paper Section(s) | Main Contents |
|:--- |:--- |:--- |
| [Papers/arxiv_2307_16303/](Papers/arxiv_2307_16303/) | All | Root export of all formalization modules (`Papers.arxiv_2307_16303`). |
| [Multipole.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/SphericalHarmonics/Multipole.lean) | Sec. 3.2 (Lemma 1) | Shared 3D spherical coordinates, Greengard–Rokhlin semi-normalized complex/real harmonics, and shifted `closedBall` 3D Laplace multipole truncation bounds. |
| [Octree.lean](Papers/arxiv_2307_16303/Octree.lean) | Sec. 2.1–2.2 (Strong admissibility) | `Cube3D`, `OctreeCoord`, hierarchical octree maps, covering, and strong admissibility equivalence at $\eta = \sqrt{3}$. |
| [InteractionList.lean](Papers/arxiv_2307_16303/InteractionList.lean) | Sec. 2.2–2.3, 4 (Definition 1) | `InteractionKind`, `classify`, intersection geometry, `finsetV`/`finsetE`/`finsetF`/`finsetW`, `clanSet`, `interactionList`, and block partition theorems. |
| [PairCounts.lean](Papers/arxiv_2307_16303/PairCounts.lean) | Sec. 4 (Table 3) | Exact level-$l$ ordered pair counts by interaction kind and exact leaf dense block counts. |
| [BlockCounts.lean](Papers/arxiv_2307_16303/BlockCounts.lean) | Sec. 4 (Tables 4–6) | Cumulative interaction-list counts, `64^L` leaf coverage law, HODLR3D vs $\mathcal{H}$-matrix comparisons, and 11 Table 3–6 counterexamples. |
| [MultipoleRank.lean](Papers/arxiv_2307_16303/MultipoleRank.lean) | Sec. 3 (Lemma 1, Corollary 1) | `kernelMatrix`, `kernelBlock`, relative numerical rank, multipole lemma, repaired rank-$(p+1)^2$ approximation, `octreeCell`, `IsQuasiUniformInCube`, and isometries. |
| [RankBounds.lean](Papers/arxiv_2307_16303/RankBounds.lean) | Sec. 1.1, 3.2 (Theorem 1) | Non-asymptotic proofs of Theorem 1 Cases (i)–(iv), unified `tm_ranks3D`, and 8-charge witness `tm_ranks3D_concrete_witness`. |
| [RankScalingAndErrata.lean](Papers/arxiv_2307_16303/RankScalingAndErrata.lean) | Sec. 1.1, 3.2 (Theorem 1, Footnote 3) | `Asymptotics.IsBigO` scaling (`tm_ranks3D_quasiUniform_scaling*`) and 5 Section 1.1 / Section 3 counterexamples. |
| [PivotAndClusters.lean](Papers/arxiv_2307_16303/PivotAndClusters.lean) | Sec. 4 (Algorithm 1, Table 2) | `cluster`, `minLeafDepth`, uniform `133` interaction-list bound (`card_interactionList_le`) and `19` kept-neighbor bound, `forwardSubst`, `backwardSubst`, and pivot CUR/in-place LU solves. |
| [HODLR3D.lean](Papers/arxiv_2307_16303/HODLR3D.lean) | Sec. 4 (Algorithm 2) | `hodlr3dMatVec`, `hodlr3dCURMatVec`, exact recovery (`hodlr3dMatVec_exact`, `hodlr3dCURMatVec_exact_of_blockRank`), and global `< ε` 3D Laplace approximation with $\mathcal{O}(\log^3 N)$ ranks. |
| [ComplexityAndErrata.lean](Papers/arxiv_2307_16303/ComplexityAndErrata.lean) | Sec. 1, 4 (Footnote 1, Remark 1, Algorithm 1) | `IsAlmostLinearComplexity`, Remark 1 scalings, non-asymptotic matvec ops bound (`hodlr3d_matvec_ops_bound`), 4-particle witness, and 2 Algorithm 1 counterexamples. |
| [IntegralAndParallel.lean](Papers/arxiv_2307_16303/IntegralAndParallel.lean) | Sec. 5–7, App. A–B | Kernels/metrics, 3D Fredholm collocation GMRES solver, parallel allocation/MPI gather/initialization counts, and HODLR$n$D partition/indexing analysis. |
