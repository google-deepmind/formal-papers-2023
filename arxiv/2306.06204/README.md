# Spectrahedral Geometry of Graph Sparsifiers (`arXiv:2306.06204`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source: Catherine Babecki, Stefan Steinerberger, and Rekha R. Thomas, *"Spectrahedral Geometry of Graph Sparsifiers"*, `arXiv:2306.06204v1` (DOI `10.1137/23m1610069`).

Under Definition 1.1, a $k$-isospectral subgraph $\tilde{G} = ([n], \tilde{E}, \tilde{w})$ of $G = ([n], E, w)$ is a **$k$-sparsifier** if $\tilde{E} \subsetneq E$ (strict edge deletion), whereas by Lemma 4.2 (the tree rigidity lemma) a tree admits no $k$-sparsifier for any $k \ge 2$. In three spanning-tree statements, the underlying construction yields a $k$-isospectral spanning tree in all cases, which is a strict subgraph ($k$-sparsifier) once $G$ itself is not already a tree:

---

### 1. Theorem 4.4: Unweighted Complete Graph Missing One Edge at $n = 3$

- **Compiled source statement (`arXiv:2306.06204`, `main.tex:764–766`)**:
  > Let $G = ([n], E)$ be the unweighted complete graph missing an edge. Then $\mathrm{Sp}_G(2)$ contains a spanning tree sparsifier for any choice of eigenbasis.
- **Boundary discrepancy at $n = 3$**:
  When $n = 3$, the unweighted complete graph $K_3$ missing one edge has $3$ vertices and $\binom{3}{2} - 1 = 2$ edges, so it is connected and satisfies all standing assumptions at $k = 2$, but is already isomorphic to the $3$-vertex path/star tree $P_3 \cong K_{1,2}$. The proof's star construction (`main.tex:1525–1535`, weight $n - 2 = 1$ centered at vertex $n - 2 = 1$) recovers $G$ itself, deleting $\binom{n}{2} - 1 - (n - 1) = \frac{n(n - 3)}{2} = 0$ edges, and by the tree rigidity lemma (`main.tex:691–693`) no strict subgraph of $G$ is $2$-isospectral to $G$.
- **Formalized counterexample and amended statements (`Papers/arxiv-2306.06204/MaximalBounds.lean`)**:
  - Counterexample at $n = 3$: `Papers.arxiv_2306_06204.completeMinusLastEdge_three_counterexample` proves that `completeMinusLastEdge 3` on `Fin 3` is connected, misses exactly one edge of `⊤`, carries unit positive edge weights, is a tree (`starGraph 0`), and admits no `2`-sparsifier for any Laplacian eigenbasis.
  - Unconditional `2`-isospectral spanning tree (`3 ≤ n`): `Papers.arxiv_2306_06204.starGraph_isKIsospectralSubgraph_two_of_missing_one_edge` proves that for all $n \ge 3$ and every vertex $r \notin \{u_0, v_0\}$, `(starGraph r, (n - 2) • unitEdgeWeight (starGraph r))` is a spanning tree that is `2`-isospectral to $G$ for every Laplacian eigenbasis.
  - Sharp `2`-sparsifier statement (`4 ≤ n`): `Papers.arxiv_2306_06204.exists_isTree_isKSparsifier_two_of_missing_one_edge` proves that for all $n \ge 4$ and every Laplacian eigenbasis of $G$, $\mathrm{Sp}_G(2)$ contains a spanning-tree `2`-sparsifier.

---

### 2. Theorem 5.3: General Spanning-Tree Principle When $G$ Is Already a Tree

- **Compiled source statement (`arXiv:2306.06204`, `main.tex:850–854`)**:
  > Let $G = ([n], E, w)$ be a connected, weighted graph and let $T = ([n], E_T, w|_{E_T})$ be a spanning tree of $G$. Let $k \in [n]$ be arbitrary and let $\phi_1, \dots, \phi_k$ be eigenvectors corresponding to the $k$ smallest eigenvalues of the spanning tree $T$. Suppose that for all $(u, v) \in E$ either $(u, v) \in E_T$ or $\phi_i(u) = \phi_i(v)$ for all $1 \le i \le k$, then the spanning tree $T$ is a $k$-sparsifier of $G$ with respect to $\{\phi_1, \dots, \phi_k\}$.
- **Boundary discrepancy when $G$ is a tree**:
  If $G$ itself is a tree (for instance $G = P_3$ on `Fin 3` with unit edge weights and $k = 2$), its unique spanning tree is $T = G$, for which every edge $(u, v) \in E$ satisfies $(u, v) \in E_T$. Thus $(T, w|_{E_T}) = (G, w)$ is $k$-isospectral to $G$, but $E_T = E$ is not a proper subset of $E$, so $T$ is a $k$-sparsifier if and only if $G$ is not a tree (`¬G.IsTree`, equivalently `T < G`).
- **Formalized counterexample and amended statements (`Papers/arxiv-2306.06204/Families.lean`)**:
  - Counterexample on a tree: `Papers.arxiv_2306_06204.counterexample_general_principle_isTree_fin_three` exhibits `G = T = starGraph (0 : Fin 3)` with unit weights at `k = 2`, satisfying `G.Connected`, `IsPosEdgeWeight G w`, `T ≤ G`, `T.IsTree`, and the edge condition `(u, v) ∈ E_T`, while `¬IsKSparsifier G w lamG phiG 2 T (restrictEdgeWeight T w)` for every eigenbasis `(lamG, phiG)`.
  - Unconditional $k$-isospectrality: `Papers.arxiv_2306_06204.exists_isLaplacianEigenbasis_and_isKIsospectralSubgraph_of_isTree`.
  - Sharp $k$-sparsifier statement (`¬G.IsTree`): `Papers.arxiv_2306_06204.exists_isLaplacianEigenbasis_and_isKSparsifier_of_isTree`.

---

### 3. Corollary 5.4: Barbell Graph Double-Star Corollary at $n = 2$

- **Compiled source statement (`arXiv:2306.06204`, `main.tex:897–899`)**:
  > Let $G = B_{n,n}$. The spanning tree given by the two copies of the star graph $K_{1, n-1}$ together with the bridge (every edge has weight $1$) is a $2$-sparsifier.
- **Boundary discrepancy at $n = 2$**:
  For $n = 2$, $B_{2,2}$ consists of two $2$-cliques ($K_2 \cong K_{1,1}$, each a single edge) joined by a bridge, i.e., the connected $4$-vertex path graph $P_4$ with spectrum $0, 2 - \sqrt{2}, 2, 2 + \sqrt{2}$ matching Table 1 (`main.tex:903–914`). Because $K_{1,1} = K_2$, the double-star spanning tree has $2(n - 1) + 1 = 3$ edges and coincides with $B_{2,2}$ itself (deleting $2\binom{n-1}{2} = 0$ edges), so it is `2`-isospectral to $B_{2,2}$ rather than a strict-subgraph `2`-sparsifier. For all $n \ge 3$, it deletes $2\binom{n-1}{2} \ge 2$ edges and is a spanning-tree `2`-sparsifier.
- **Formalized counterexample and amended statements (`Papers/arxiv-2306.06204/BarbellGraph.lean`)**:
  - Counterexample at $n = 2$: `Papers.arxiv_2306_06204.counterexample_barbellGraph_two` proves `(barbellGraph 2).Connected`, `barbellDoubleStar 2 = barbellGraph 2`, `(barbellGraph 2).IsTree`, and absence of any `2`-sparsifier of `barbellGraph 2`.
  - Unconditional `2`-isospectrality (`2 ≤ n`): `Papers.arxiv_2306_06204.isKIsospectralSubgraph_barbellDoubleStar`.
  - Sharp `2`-sparsifier corollary (`3 ≤ n`): `Papers.arxiv_2306_06204.isKSparsifier_barbellDoubleStar`.

## Source & Attribution

- **Title**: *Spectrahedral Geometry of Graph Sparsifiers*
- **Author(s)**: Catherine Babecki, Stefan Steinerberger, Rekha R. Thomas
- **Copyright**: Copyright © 2025 Catherine Babecki, Stefan Steinerberger, Rekha R. Thomas (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.06204v1 (`arXiv:2306.06204v1`); DOI: https://doi.org/10.1137/23m1610069; *SIAM Journal on Discrete Mathematics* (2025-02-18)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Mathematical Scope & Verification

This directory formalizes the definitions, lemmas, propositions, theorems, corollaries, spectral tables, and worked examples of *"Spectrahedral Geometry of Graph Sparsifiers"* (`arXiv:2306.06204v1`) in Lean 4 inside `namespace Papers.arxiv_2306_06204`, exported via `Papers/arxiv_2306_06204/`.

- **Axiomatic foundation**: All declarations are proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero megatheorems, and zero `sorry`s.
- **Canonical carriers**: Graph Laplacians, conic PSD geometry, polyhedral faces, and graph families are stated on shared upstream carriers:
  - `SimpleGraph`, `SimpleGraph.IsTree`, `SimpleGraph.starGraph`, `SimpleGraph.cycleGraph`, and `SimpleGraph.lapMatrix` (`Mathlib`),
  - `SimpleGraph.weightedLapMatrix`, `SimpleGraph.eraseOrderEmb`, and the weighted Matrix–Tree identities (`PaperLib.Combinatorics.MatrixTree.Laplacian`),
  - `Matrix.SymmFrobenius` and `ProperCone.psdCone` (`PaperLib.Optimization.Conic.SemidefiniteCone`),
  - `Optimization.PolyhedralRep`, `Optimization.IsFace`, and `TauCeti.IsConvexPolyhedron` (`PaperLib.Optimization.TrustRegion.PolyhedralFace`),
  - `SimpleGraph.hypercubeGraph` (`PaperLib.Combinatorics.SimpleGraph.HammingGraph`) and `SimpleGraph.wheelGraph` (`PaperLib.Combinatorics.FailedZeroForcing.Products`).
- **Informal heuristic prose**: The "Linear Algebra Heuristic" (`main.tex:703–708`, stated as an informal `\begin{principle}` for "generic" graphs) is discussed via the upper-triangular parameter dimension $\binom{n - k + 1}{2}$ (`card_upperTriIndex`) and the proved exception families in Section 4 (`MaximalBounds.lean`, `HypercubeRigidity.lean`); Section 8 (`Conclusion`, `main.tex:1727–1757`) consists of motivational remarks.
- **Boundary notes**: Three boundary cases where a $k$-isospectral spanning-tree construction equals $G$ itself rather than deleting at least one edge ($K_3 \setminus \{e\}$ at $n = 3$, Theorem 5.3 when $G$ is already a tree, and $B_{n,n}$ at $n = 2$) are documented with compiling counterexamples and sharp amended theorems in `## Formalization Notes`.

---

## Section-to-Module Mapping

| Paper section & items | Lean 4 module | Key declarations (`namespace Papers.arxiv_2306_06204`) |
|:--- |:--- |:--- |
| §1.1–§1.2 Weighted Laplacians, reconstruction, quadratic form, connectivity | `Papers/arxiv-2306.06204/WeightedLaplacian.lean` | `IsPosEdgeWeight`, `unitEdgeWeight`, `restrictEdgeWeight`, `graphOfLaplacian`, `weightOfLaplacian`, `exists_le_isPosEdgeWeight_weightedLapMatrix_eq_iff`, `weightedQuadForm`, `weightedQuadForm_eq_half_sum`, `IsPosEdgeWeight.connected_iff_ker_eq_const` |
| §1.2 Def. 1.1 (`def:k-sparsifier`), Lem. 1.2 (`lem: cant disconnect`), Lem. 1.3 (`lem:low spec equality implies quadratic form equality`), §4 Tree Lemma (`main.tex:691`) | `Papers/arxiv-2306.06204/Defs.lean` | `IsOrderedEigenbasis`, `IsLaplacianEigenbasis`, `lowEigenSpan`, `IsKIsospectralSubgraph`, `IsKSparsifier`, `isospectralLaplacianSet`, `IsKIsospectralSubgraph.connected`, `IsKIsospectralSubgraph.weightedQuadForm_eq_on_lowEigenSpan`, `eq_of_isKIsospectralSubgraph_of_isTree`, `not_isKSparsifier_of_isTree` |
| §2.1 Butterfly (`ex:butterfly`), §2.2 $K_4$ boat (`ex:K4`), §3.3 $K_5$ ($k = 3, 4$, `subsec:example K5`) | `Papers/arxiv-2306.06204/Examples.lean` | `butterflyGraph`, `isospectralLaplacianSet_butterfly`, `isOrderedEigenbasis_butterfly_five_halves_five`, `k4BoatMatrix`, `isospectralLaplacianSet_k4`, `k5Phi`, `mem_sparsifierPolyhedron_k5_three_iff`, `k5_three_adj_four_of_isKIsospectralSubgraph`, `k5_four_last4_unique_isKSparsifier`, `k5_four_last3_no_tree_isKSparsifier`, `k5_four_last1_not_isKSparsifier` |
| §3.1–§3.2 Matrix pencil $F + \Phi_{>k} Y \Phi_{>k}^\top$ & upper-triangular coordinates $\mathbb{R}^{\binom{n-k+1}{2}}$ | `Papers/arxiv-2306.06204/SpectralPencil.lean` | `lowEigenMatrix`, `highEigenMatrix`, `lowEigenDiag`, `isospectralFixedMatrix`, `isospectralPencilEval`, `isospectralPencilRecover`, `isospectralSymmRecover`, `isospectralSymmPair`, `symmFrobeniusUpperTriEquiv`, `card_upperTriIndex` |
| §3.1 Thm. 3.1 (`thm:k sparsifier`), §3.2 $P_G(k)$ & $S_G(k)$, Cor. 3.2 (`cor:nestedness`), Cor. 3.3 (`cor:23`), Thm. 3.4 (`thm: Sp2 independent of basis`), §3.3 Lem. 3.5 (`lem: F for one fixed eigenval`) | `Papers/arxiv-2306.06204/StructureTheorem.lean` | `isospectralLaplacianSet_eq_pencilSet`, `sparsifierPolyhedron`, `sparsifierSpectrahedron`, `isospectralLaplacianSet_eq_image_inter`, `convex_isospectralLaplacianSet`, `isospectralLaplacianSet_subset_pred`, `IsKSparsifier.face_ssubset_and_not_adj_iff`, `isospectralLaplacianSet_eq_of_lam_lt`, `isospectralFixedMatrix_eq_smul_top_lapMatrix_of_lam_const` |
| §4 Thm. 4.1 (`thm:Kn sparsifies for all k`), §7 Prop. (`prop:n-1 sparsifier`), §4.2 Thm. (`thm: graphs with no n-2 sparsifiers`), Thm. (`thm: unweighted complete minus one edge, SP2`) | `Papers/arxiv-2306.06204/MaximalBounds.lean` | `exists_isKSparsifier_top`, `exists_isKSparsifier_top_pred_of_three_le_support`, `completeMinusLastEdge`, `noSparsifierWeight`, `not_isKSparsifier_noSparsifierWeight`, `infinite_isospectralLaplacianSet_noSparsifierWeight`, `starGraph_isKIsospectralSubgraph_two_of_missing_one_edge`, `exists_isTree_isKSparsifier_two_of_missing_one_edge` |
| §4.2 Thm. (`thm:cube`, proof `pf:cube`) | `Papers/arxiv-2306.06204/HypercubeRigidity.lean` | `hypercubeWalsh`, `weightedLapMatrix_hypercubeGraph_mulVec_hypercubeWalsh`, `IsLaplacianEigenbasis.lowEigenSpan_hypercubeGraph_eq`, `eq_hypercubeGraph_of_isKIsospectralSubgraph`, `not_isKSparsifier_hypercubeGraph` |
| §5.1 Thm. 5.1 (`thm: Kn spanning tree`), §5.2 Thm. 5.2 (`thm:wheel` & Table 3), §5.3 Thm. 5.3 (`thm:examples`) | `Papers/arxiv-2306.06204/Families.lean` | `exists_isLaplacianEigenbasis_top_starGraph_isKSparsifier`, `isLaplacianEigenbasis_wheelGraph`, `exists_isLaplacianEigenbasis_wheelGraph_isKSparsifier`, `isKSparsifier_wheelGraph_of_four_le`, `exists_isLaplacianEigenbasis_and_isKIsospectralSubgraph_of_isTree`, `exists_isLaplacianEigenbasis_and_isKSparsifier_of_isTree` |
| §5.3 Barbell Graph $B_{n,n}$, Table 1 (`tab: barbell spectrum`), Barbell Corollary | `Papers/arxiv-2306.06204/BarbellGraph.lean` | `barbellGraph`, `barbellDoubleStar`, `barbellAlpha`, `barbellBeta`, `isLaplacianEigenbasis_barbellGraph`, `isKIsospectralSubgraph_barbellDoubleStar`, `isKSparsifier_barbellDoubleStar` |
| §6 Def. 6.1 (`def:Q(x)k sparsifier`), Lem. 6.2 (`lem:SALambda is a spectrahedron`), Lem. 6.3 (`lem:facts about Lw`), Thm. 6.4 (`thm:last`), Containment Lemma (`main.tex:1023`) | `Papers/arxiv-2306.06204/QuadraticForm.lean` | `IsQkSparsifier`, `quadFormMatchSet_eq_psdCone_inter`, `symbolicLaplacian`, `qkWeightPolyhedron`, `qkSparsifierLaplacianSet_eq_image_qkWeightPolyhedron`, `det_reducedSymbolicLaplacian_nonneg`, `bijOn_faceSparsityGraph_isQkSparsifier`, `connected_faceSparsityGraph_iff_forall_intrinsicInterior_det_pos`, `isospectralLaplacianSet_subset_image_qkWeightPolyhedron` |
| §6 Ex. (`ex: cube Qk(x)`) & Ex. (`ex:triangle`) | `Papers/arxiv-2306.06204/QuadraticFormExamples.lean` | `q3QkTree`, `isQkSparsifier_q3QkTree`, `q3QkTree_no_shared_nontrivial_eigenvector`, `not_isKIsospectralSubgraph_q3QkTree`, `q3QkTree_second_eigenvalue_bounds`, `triangleExampleWeight`, `triangleParamLaplacian_mem_qkSparsifierLaplacianSet_iff`, `det_triangleParamLaplacian_reduced`, `isospectralLaplacianSet_triangleExample`, `isQkSparsifier_triangleAlt`, `not_isKIsospectralSubgraph_triangleAlt` |
