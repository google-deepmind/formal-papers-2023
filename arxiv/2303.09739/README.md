# New Results About the Inverse Eigenvalue Problem of a Graph

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **New results about the Inverse Eigenvalue Problem of a Graph** by
Roberto C. Díaz and Ana I. Julio (`arXiv:2303.09739v1`, *Journal of Algebra and Its Applications*,
DOI `10.1142/s0219498827502483`), verified under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *New results about the Inverse Eigenvalue Problem of a Graph*
- **Authors**: Roberto C. Díaz and Ana I. Julio
- **Source**: <https://arxiv.org/abs/2303.09739> (`arXiv:2303.09739v1`), published in
  *Journal of Algebra and Its Applications* (2026), DOI `10.1142/s0219498827502483`
- **Copyright / Dedication**: Released by the authors under the Creative Commons CC0 1.0 Universal
  Public Domain Dedication
- **Source Paper License**: Creative Commons CC0 1.0 Universal (`CC0-1.0`),
  <https://creativecommons.org/publicdomain/zero/1.0/> (legal code:
  <https://creativecommons.org/publicdomain/zero/1.0/legalcode>)
- **Disclaimer of Warranties**: The original work is provided "as-is", without warranties of any
  kind, as set forth in Section 4(b) of the CC0 1.0 Universal legal code.
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2303_09739/` and
  `Papers/arxiv_2303_09739/` together with this `README.md` constitute an AI-generated Lean 4
  formalization adapted from `arXiv:2303.09739v1`. No endorsement by or affiliation with the
  original authors is implied.

## Module Architecture

- `Papers/arxiv_2303_09739/` — Umbrella module re-exporting all formalization modules.
- `Papers/arxiv_2303_09739/Defs.lean` — Core graph-matrix carriers and definitions: `matrixGraph`,
  normalized adjacency/Laplacian/signless-Laplacian matrices in `G.symmPattern ℝ`,
  `principalSubmatrix`, `symmSpectrum`, `distinctEigenvalueCount`, `IsCluster`, `clusterInsert`,
  `clusterInsertClique`, `Interlaces`, `StrictInterlaces`, `RealizesLambdaMuIEP`,
  `HasStrongSpectralProperty`, `IsJacobiMatrix`, `IsPeriodicJacobiMatrix`, `HasConstRowSum`,
  `lollipopGraph`, `vertexSum`, `genBarbellGraph`, and `joinCliqueUnionGraph`.
- `Papers/arxiv_2303_09739/SpectralTools.lean` — Edge-deleted complete-graph distinct-eigenvalue
  invariant (`minDistinctEigenvalues_deleteSingleEdge`), bordered diagonal matrix characteristic
  polynomial and strict-interlacing star realization (`charpoly_borderedDiagMatrix`,
  `exists_borderedDiagMatrix_of_interlaces`, `realizesLambdaMuIEP_starGraph_of_strictInterlaces`),
  and rank-one symmetric block gluing (`smigocBlockMatrix`, `charpoly_mul_smigocBlockMatrix`,
  `symmSpectrum_smigocBlockMatrix`).
- `Papers/arxiv_2303_09739/CompleteMatrix.lean` — Orthogonal-column matrix $R_n$ (`diazJulioR`,
  `diazJulioEigvec`) and similarity family $A = R_n D R_n^{-1}$ (`diazJulioMatrix`), proving
  symmetry, characteristic polynomial, eigenpairs, constant row sums, and bottom-right diagonal
  formula (`diazJulioMatrix_last_diag`).
- `Papers/arxiv_2303_09739/SpectrumOrdering.lean` — Prefix-average validity engine characterizing
  when `diazJulioMatrix d` has no zero off-diagonal entries, solving the prescribed-position
  diagonal ordering problems (`exists_completeGraph_matrix_first_eq`,
  `exists_completeGraph_matrix_first_two_eq`, `exists_completeGraph_matrix_second_eq`,
  `exists_completeGraph_matrix_pos_eq`) and general complete-graph realization
  (`exists_completeGraph_matrix_of_two_distinct`).
- `Papers/arxiv_2303_09739/JacobiPath.lean` — Distance-level walk lower bound on distinct
  eigenvalues (`distinctEigenvalueCount_ge_of_levelWalk`), Krylov–Gram–Schmidt solution of the
  strict-interlacing inverse Jacobi problem with explicit Lagrange barycentric terminal diagonal
  formula (`exists_isJacobiMatrix_of_strictInterlaces`), and simultaneous leaf-diagonal avoidance
  (`exists_isJacobiMatrix_avoiding_leaves`).
- `Papers/arxiv_2303_09739/LollipopGraphs.lean` — Zero-forcing propagation of the strong spectral
  property on lollipop graphs (`hasStrongSpectralProperty_of_mem_symmPattern_lollipopGraph`) and
  full spectral characterization with SSP (`exists_mem_symmPattern_lollipopGraph_ssp_iff`).
- `Papers/arxiv_2303_09739/BarbellGraphs.lean` — Full spectral characterization for generalized
  barbell graphs $B_{k_1,p,k_2}$ (`exists_mem_symmPattern_genBarbellGraph_iff`), SSP realization
  when $k_1 = 2$ or $k_2 = 2$ (`exists_mem_symmPattern_genBarbellGraph_ssp_of_two`), and explicit
  SSP obstruction on $B_{4,0,4}$ (`not_exists_ssp_genBarbellGraph_four_zero_four`).
- `Papers/arxiv_2303_09739/ClusterSpectra.lean` — Sufficient conditions for spectral realization on
  graphs with a $k$-clique and a disjoint cluster (`exists_mem_symmPattern_of_clique_cluster`),
  surplus-distinct-eigenvalue and star strengthenings (`exists_mem_symmPattern_of_clique_cluster_gt`,
  `exists_mem_symmPattern_of_clique_full_cluster`, `exists_mem_symmPattern_star_cluster`), the
  five-vertex $r = 1$ obstruction (`not_exists_mem_symmPattern_clique_cluster_r_eq_one`), and the
  single-edge-deleted complete-graph theorems (`exists_mem_symmPattern_deleteSingleEdge_of_three_le`,
  `mem_symmPattern_deleteSingleEdge_card_three_iff`).
- `Papers/arxiv_2303_09739/ClusterCliqueInsert.lean` — Structural isomorphism
  `clusterInsertClique G C ≃g joinCliqueUnionGraph n (n - k) r`
  (`clusterInsertCliqueIsoJoinCliqueUnion`) and spectral realization across all parameter regimes
  for $G(K_{n-k})$ and $\mathcal{G}(i) = K_i \vee (K_j \cup K_{n-i-j})$
  (`exists_mem_symmPattern_clusterInsertClique`, `exists_mem_symmPattern_joinCliqueUnionGraph`).
- `Papers/arxiv_2303_09739/Examples.lean` — Concrete verification of all five 9-vertex graph and
  matrix examples (`example1Graph`, `example2Graph`, `example3Matrix`, `example4Matrix`,
  `example5Matrix`).

## Source-to-Lean Correspondence

| Source Item | Lean Declaration(s) | Module |
| :--- | :--- | :--- |
| Section 1 — Symmetric pattern $\mathcal{S}(G)$, graph of a matrix, canonical matrices | `matrixGraph`, `mem_symmPattern_iff_matrixGraph_eq`, `normSignlessLapMatrix`, `normMatrices_mem_symmPattern` | `Defs.lean` |
| Definition 1.1 — Cluster $(C, S)$ | `IsCluster`, `isCluster_iff_eq_setOf_neighborSet_eq` | `Defs.lean` |
| Example 1 — 9-vertex cluster graph $G$ | `example1Graph`, `isCluster_example1Graph` | `Examples.lean` |
| Definition 1.2 — Cluster graph insertion $G(H)$, $G(K_{|C|})$ | `clusterInsert`, `clusterInsertClique`, `clusterInsert_top_eq_clusterInsertClique` | `Defs.lean` |
| Example 2 — Clique-inserted graph $G(K_3)$ | `example2Graph`, `example2GraphIso` | `Examples.lean` |
| Section 2, Equation (1) — Jacobi and periodic Jacobi matrices | `IsJacobiMatrix`, `IsPeriodicJacobiMatrix` | `Defs.lean` |
| Problem 1 — $\lambda,\mu$-IEP-G | `Interlaces`, `StrictInterlaces`, `RealizesLambdaMuIEP` | `Defs.lean` |
| Definition 2.1 — Strong Spectral Property (SSP) | `HasStrongSpectralProperty`, `hasStrongSpectralProperty_of_mem_symmPattern_top` | `Defs.lean` |
| Theorem 2.1 — Lollipop graph $L_{k,p}$ IEP with SSP | `exists_mem_symmPattern_lollipopGraph_ssp_iff`, `hasStrongSpectralProperty_of_mem_symmPattern_lollipopGraph` | `LollipopGraphs.lean` |
| Section 2 — Vertex sum $G_1 \oplus_v G_2$ and generalized barbell $B_{k_1,p,k_2}$ | `vertexSum`, `genBarbellGraph` | `Defs.lean` |
| Theorem 2.2 — Generalized barbell $B_{k_1,p,k_2}$ IEP and SSP | `exists_mem_symmPattern_genBarbellGraph_iff`, `exists_mem_symmPattern_genBarbellGraph_ssp_of_two`, `not_exists_ssp_genBarbellGraph_four_zero_four` | `BarbellGraphs.lean` |
| Proposition 1 — $q(K_n - \{e\})$ | `minDistinctEigenvalues_deleteSingleEdge` | `SpectralTools.lean` |
| Lemma 1 — Bordered diagonal matrix from interlacing | `borderedDiagMatrix`, `charpoly_borderedDiagMatrix`, `exists_borderedDiagMatrix_of_interlaces` | `SpectralTools.lean` |
| Remark 2.1 — Strict-interlacing $\lambda,\mu$-IEP for $S_n$ | `realizesLambdaMuIEP_starGraph_of_strictInterlaces` | `SpectralTools.lean` |
| Lemma 2 — Rank-one symmetric block gluing | `smigocBlockMatrix`, `charpoly_mul_smigocBlockMatrix`, `symmSpectrum_smigocBlockMatrix` | `SpectralTools.lean` |
| Section 3, Equation (4) — Orthogonal-column matrix $R_n$ and $\mathcal{CS}_\mu$ | `diazJulioEigvec`, `diazJulioR`, `diazJulioMatrix`, `HasConstRowSum` | `Defs.lean`, `CompleteMatrix.lean` |
| Theorem 3.1 — Complete-graph matrix $A = R D R^{-1} \in \mathcal{S}(K_n)$ | `exists_completeGraph_matrix_of_two_distinct`, `exists_completeGraph_matrix_pos_eq`, `hasConstRowSum_diazJulioMatrix`, `diazJulioMatrix_last_diag` | `CompleteMatrix.lean`, `SpectrumOrdering.lean` |
| Theorem 3.2 — Cluster-clique spectral realization in $\mathcal{S}(G)$ | `exists_mem_symmPattern_of_clique_cluster`, `not_exists_mem_symmPattern_clique_cluster_r_eq_one` | `ClusterSpectra.lean` |
| Remark 3.1 — Surplus distinct eigenvalues and star case | `exists_mem_symmPattern_of_clique_cluster_gt`, `exists_mem_symmPattern_of_clique_full_cluster`, `exists_mem_symmPattern_star_cluster` | `ClusterSpectra.lean` |
| Corollary 3.1 — Single-edge-deleted complete graph $K_n - \{e\}$ | `exists_mem_symmPattern_deleteSingleEdge_of_three_le`, `mem_symmPattern_deleteSingleEdge_card_three_iff` | `ClusterSpectra.lean` |
| Example 3 — Explicit $9 \times 9$ realization in $\mathcal{S}(G)$ | `example3Matrix`, `example3_spec` | `Examples.lean` |
| Theorem 3.3 — Clique-inserted cluster realization in $\mathcal{S}(G(K_{n-k}))$ | `exists_mem_symmPattern_clusterInsertClique`, `exists_mem_symmPattern_clusterInsert_top` | `ClusterCliqueInsert.lean` |
| Example 4 — Explicit $9 \times 9$ realization in $\mathcal{S}(G(K_3))$ | `example4Matrix`, `example4_spec` | `Examples.lean` |
| Corollary 3.2, Equation (8) — Join-clique-union $\mathcal{G}(i) = K_i \vee (K_j \cup K_{n-i-j})$ | `joinCliqueUnionGraph`, `joinCliqueUnionGraphIso`, `exists_mem_symmPattern_joinCliqueUnionGraph` | `Defs.lean`, `ClusterCliqueInsert.lean` |
| Example 5 — Explicit $9 \times 9$ realization in $\mathcal{S}(\mathcal{G}(4))$ | `example5Matrix`, `example5_spec` | `Examples.lean` |

## Formalization Notes

### Strong Spectral Property on Generalized Barbell Graphs

In Theorem 2.2 (Section 2), the spectral realization equivalence—that a multiset $\Lambda$ of
$k_1 + p + k_2$ reals is realized by a matrix $A \in \mathcal{S}(B_{k_1,p,k_2})$ if and only if
$\Lambda$ contains at least $p + 4$ distinct elements—holds unconditionally for all $k_1, k_2 \ge 2$
and $p \ge 0$ (`exists_mem_symmPattern_genBarbellGraph_iff`). Moreover, whenever $k_1 = 2$ or
$k_2 = 2$, $B_{k_1,p,k_2}$ is isomorphic to a lollipop graph $L_{k, p+2}$, so every matrix in
$\mathcal{S}(B_{k_1,p,k_2})$ automatically satisfies the strong spectral property
(`exists_mem_symmPattern_genBarbellGraph_ssp_of_two`). When $k_1, k_2 \ge 4$, however, the
parenthetical SSP strengthening does not hold for all spectra with $p + 4$ distinct eigenvalues: for
$B_{4,0,4}$ and $\Lambda_0 = \{0, 0, 0, 0, 0, 1, 2, 3\}$ ($8$ eigenvalues, $4 = 0 + 4$ distinct),
any $A \in \mathcal{S}(B_{4,0,4})$ with spectrum $\Lambda_0$ has $\dim \ker A = 5$, forcing nonzero
kernel vectors supported on the two non-cut $3$-vertex subsets whose rank-$2$ symmetric outer
product $X = x y^T + y x^T \ne 0$ satisfies $[A, X] = 0$, $A \circ X = 0$, and $I \circ X = 0$
(`not_exists_ssp_genBarbellGraph_four_zero_four`).

### Cluster-Clique Disjointness and the Single-Neighbor Boundary

In Theorems 3.2 and 3.3, the block decomposition places the $(n - k) \times (n - k)$ cluster block
on $C$ and the $k \times k$ clique block $B \in \mathcal{S}(K_k)$ on its complement $V \setminus C$,
implicitly assuming $C \cap Q = \emptyset$ (`Disjoint C (Q : Set V)`), which together with
$|C| = n - k$ and $|Q| = k$ partitions $V = C \sqcup Q$ with $S \subseteq Q$. In the proof of
Theorem 3.2, placing $a$ at diagonal index $k - r + 2$ of the $k \times k$ matrix $D$ requires
$k - r + 2 \le k$, i.e., $r \ge 2$ (`exists_mem_symmPattern_of_clique_cluster`). At the boundary
$r = 1$, `not_exists_mem_symmPattern_clique_cluster_r_eq_one` shows that the literal statement does
not extend: on the $5$-vertex graph `clusterR1CounterexampleGraph` with twin cluster $C = \{0, 1\}$,
triangle $Q = \{2, 3, 4\}$, shared neighbor $S = \{2\}$ ($r = 1 \le 3$), and
$\Lambda_0 = \{0, 0, 1, 2, 2\}$ ($3 = 5 - 3 + 1$ distinct elements, two of multiplicity $2$), no
realizing matrix exists in $\mathcal{S}(G)$. By contrast, Corollary 3.1 on $K_n - \{e\}$ has
$r = k = n - 2 \ge 2$ for all $n \ge 4$, where $a$ sits at the first diagonal entry of $D$
(`exists_mem_symmPattern_of_clique_full_cluster`), so
`exists_mem_symmPattern_deleteSingleEdge_of_three_le` holds unconditionally for every $n$-element
multiset with at least $3$ distinct elements (without requiring any multiplicity $\ge 2$).

### Complete Coverage of Clique-Inserted Clusters and Join-Clique Unions

In the proof of Theorem 3.3, the bottom-right entry of the $(n - k + 1) \times (n - k + 1)$ matrix
$A = R D_1 R^{-1}$ is printed as $\frac{1}{n}(\lambda_{1,1} - \lambda_{1,2}) + \lambda_{1,2}$ rather
than $\frac{1}{n - k + 1}(\lambda_{1,1} - \lambda_{1,2}) + \lambda_{1,2}$ (as used in Example 4),
and the $r = 1$ placement index $k - r + 2$ again exceeds $k$. Unlike Theorem 3.2, however,
Theorem 3.3 and Corollary 3.2 are mathematically valid for **all** $0 \le r \le k$ and all
$1 \le j \le n - 2$, $1 \le i \le n - j - 1$ (including $r = 1$ and $i = 1$):

- `clusterInsertCliqueIsoJoinCliqueUnion` establishes the canonical isomorphism
  $G(K_{n-k}) \cong K_r \vee (K_{n-k} \cup K_{k-r})$.
- For $2 \le r < k$, choosing $\lambda_{1,1} > \lambda_{1,2}$ as the two smallest distinct elements
  of $\Lambda$ guarantees $a = \frac{1}{n - k + 1}(\lambda_{1,1} - \lambda_{1,2}) + \lambda_{1,2}
  \in (\lambda_{1,2}, \lambda_{1,1})$, which automatically avoids $\Lambda$ without auxiliary side
  conditions.
- For $r = 1$, $K_1 \vee (K_j \cup K_{n - 1 - j})$ consists of two cliques sharing a single cut
  vertex and is realized by gluing two complete-graph blocks onto the two leaves of a $3 \times 3$
  Jacobi matrix (`exists_mem_symmPattern_joinCliqueUnionGraph_general`), completing
  `exists_mem_symmPattern_clusterInsertClique` and `exists_mem_symmPattern_joinCliqueUnionGraph` at
  full generality.

### Worked Numerical Matrix Constructions

All five 9-vertex examples (Examples 1–5) are formalized in `Examples.lean`. In Example 3, the
displayed $4 \times 4$ bordered matrix prints $-\frac{\sqrt{22}}{2}$ in entry $(4, 3)$ and
$-\frac{\sqrt{22}}{4}$ in entry $(3, 4)$; the exact symmetric border value required by
$\mu = (6, 0, -4)$ and $\Lambda_1 = \{7, 1, -3, -5\}$ is $b_3 = -\frac{\sqrt{22}}{4}$
($b_3^2 = 11 / 8$), which produces the exact $-\frac{\sqrt{11}}{4}$ entries displayed in the final
$9 \times 9$ matrix (`example3_spec`).
