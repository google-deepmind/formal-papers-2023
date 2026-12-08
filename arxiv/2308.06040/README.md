# Algebraic Connectivity of Kronecker Products of Line Graphs (`arXiv:2308.06040`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All references below refer to the compiled source `main.tex` (`arXiv:2308.06040v1`, dated 2023-08-11). Each discrepancy is accompanied by a compiling Lean 4 counterexample on genuine graphs satisfying all standing assumptions of the paper in [`ErrataCounterexamples.lean`](Papers/arxiv_2308_06040/ErrataCounterexamples.lean) and a sharp amended statement proved under standard Lean axioms.

### 1. Star Exceptions in Theorem 6 and Corollary 7, and Eigenvalue Misprint in Corollary 7

- **Source locations**: Theorem 6 (`main.tex:444-446`), Corollary 7 (`main.tex:495-501`), and the proof of Corollary 7 (`main.tex:514`).
- **Note**:
  1. Theorem 6 asserts that for $X \in \mathfrak{S}_m$, $a(\beta_m(X)) = m - 1$ if and only if $X$ is a double star $T(1,s,t)$ with $s, t \ge 2$. However, when $m = 2$, the star $K_{1,3}$ belongs to $\mathfrak{S}_2$ with $a(\beta_2(K_{1,3})) = (4 - 2)(2 - 1) - 1 = 1 = m - 1$ (`main.tex:115`), whereas $T(1,s,t)$ with $s, t \ge 2$ has at least $6$ vertices. (The paper's proof assumes $a(L(X)) \le 1$, which holds when $L(X)$ has a cut vertex, i.e. when $X$ is not a star.)
  2. Corollary 7 asserts that for $X \in \mathfrak{S}_m$, $\beta_m(X)$ is Laplacian integral if and only if $X$ is $T(1,s,t)$ ($s, t \ge 2$) and the cubic factor `doubleStarCubic m s t` has integer roots. In addition to $K_{1,3}$ for $m = 2$ (whose Laplacian eigenvalues are $\{0, 1, 3, 4\}$), the path $K_{1,2} = P_3$ for any $m \ge 3$ lies in $\mathfrak{S}_m$ (with $a(\beta_m(P_3)) = m - 2 \in (0, m - 1]$) and has Laplacian-integral $\beta_m(P_3)$ (Laplacian eigenvalues $\{0, m - 2, m, 2m - 2\}$).
  3. At `main.tex:514` inside the proof of Corollary 7, the Laplacian eigenvalues of $L(T(1,s,t))$ are listed as $1, s+1, t+1$, and $s + t - 1$; the fourth eigenvalue is $s + t + 1$ rather than $s + t - 1$.
- **Lean counterexamples**: `cor_integral2_counterexample_star_four`, `cor_integral2_counterexample_star_three`, and `cor_integral2_eigenvalue_typo_counterexample` in [`ErrataCounterexamples.lean`](Papers/arxiv_2308_06040/ErrataCounterexamples.lean), plus `starGraph_fin_four_classS_two_witness` in [`DoubleStars.lean`](Papers/arxiv_2308_06040/DoubleStars.lean).
- **Amended formalization**: `algebraicConnectivity_betaProd_eq_sub_one_iff`, `isLaplacianIntegral_betaProd_iff`, and `charpoly_lapMatrix_lineGraph_doubleStar_one` (alongside the non-star characterizations `algebraicConnectivity_betaProd_eq_sub_one_iff_of_not_isStarGraph` and `isLaplacianIntegral_betaProd_iff_of_not_isStarGraph`) in [`DoubleStars.lean`](Papers/arxiv_2308_06040/DoubleStars.lean).

### 2. Sharp $k$-Sum Condition in Definition 8 ($P(\delta)$) and Theorem 9

- **Source locations**: Definition 8 (`main.tex:545-550`, defining $P(\delta)$ after de Lima et al. 2011) and Theorem 9 (`main.tex:551-554`).
- **Note**: Clause (b) of Definition 8 (`main.tex:548`) writes the $k$-sum overlap condition as $r - 2 \ge k \ge 0$. Under this weakened bound, taking $\delta = 4$, $r = 5$, and $k = 3$ satisfies $r > \delta$ and $r - 2 = 3 \ge k \ge 0$, so the $7$-vertex $3$-sum $K_5 \oplus_3 K_5$ (`kSumFiveThreeFive`) would lie in $P(4)$; moreover, $K_5 \oplus_3 K_5$ has two distinct vertices of degree $\delta = 4$ sharing the same closed neighborhood, yet its least signless Laplacian eigenvalue satisfies $q_{\min}^1(K_5 \oplus_3 K_5) \le 20/7 < 3 = \delta - 1$ (tested by $y = (1, 1, -1, -1, -1, 1, 1)$), violating the conclusion $q_{\min}^1(X) = \delta - 1$ of Theorem 9. The sharp condition from de Lima et al. (2011) is $2k \le 2r - \delta - 1$ (with $k \le r$). Note that the paper's subsequent application in Theorem 10 only uses $1$-sums ($k = 1$), where $2 \le 2r - \delta - 1$ automatically holds for $r \ge \delta + 1 \ge 3$.
- **Lean counterexample**: `deLima_kSum_bound_counterexample` on `kSumFiveThreeFive` in [`ErrataCounterexamples.lean`](Papers/arxiv_2308_06040/ErrataCounterexamples.lean).
- **Amended formalization**: `InDeLimaFamily` in [`Defs.lean`](Papers/arxiv_2308_06040/Defs.lean), together with `dotProduct_signlessLapMatrix_ge_of_inDeLimaFamily` and `minSignlessLapEigenvalue_eq_sub_one_of_inDeLimaFamily` in [`RestrictedGraphs.lean`](Papers/arxiv_2308_06040/RestrictedGraphs.lean).

### 3. Radical Inequality $\lambda_5 - \lambda_3 \ge 1$ in Remark 13 on $W'(\eta, 2) \times K_2$

- **Source location**: Remark 13 (`main.tex:819-821`, following Theorem 12).
- **Note**: While Remark 13's algebraic connectivity equality $a(W'(\eta, 2) \times K_2) = \lambda_3 = \frac{\eta - \sqrt{\eta^2 - 4\eta + 8}}{2}$ and strict ordering $\lambda_3 < \lambda_5$ hold for all $\eta \ge 3$ (with $a(W'(2, 2) \times K_2) = 0 = \lambda_3$ at $\eta = 2$), the intermediate claim at `main.tex:820` that
  $$\lambda_5 - \lambda_3 = \frac{\eta + \sqrt{\eta^2 - 4\eta + 8} - \sqrt{4\eta^2 - 8\eta + 8}}{2} \ge \frac{\eta + \eta - 2 - 2\eta + 4}{2} \ge 1$$
  is false for every $\eta \ge 2$: both radical bounds are inverted ($\sqrt{\eta^2 - 4\eta + 8} < \eta$ and $\sqrt{4\eta^2 - 8\eta + 8} > 2\eta - 2$), and in fact $\lambda_5 < 1$ while $\lambda_3 \ge 0$, so $\lambda_5 - \lambda_3 < 1$ for every $\eta \ge 2$ (including $\eta = 3$).
- **Lean counterexample**: `windmill_two_remark_counterexample` in [`ErrataCounterexamples.lean`](Papers/arxiv_2308_06040/ErrataCounterexamples.lean) and `windRoot5_sub_windRoot3_lt_one` in [`WindmillGraphs.lean`](Papers/arxiv_2308_06040/WindmillGraphs.lean).
- **Formalization of the valid part of Remark 13**: `windRoot3_two_two_lt_windRoot1`, `windRoot3_two_two_lt_windRoot5`, `algebraicConnectivity_extendedWindmillGraph_two_tensorProd_two` ($\eta \ge 3$), and `algebraicConnectivity_extendedWindmillGraph_two_two_tensorProd_two` ($\eta = 2$) in [`WindmillGraphs.lean`](Papers/arxiv_2308_06040/WindmillGraphs.lean).

### 4. Omitted Factor $(m - 1)$ and Parent Degree vs. Child Count in Corollary 14

- **Source locations**: Corollary 14, Parts 1 and 2 (`main.tex:923-931`).
- **Note**:
  1. Both Part 1 (`main.tex:927`) and Part 2 (`main.tex:930`) of Corollary 14 state $a(\beta_m(T)) \le a(W'(\eta, \mu + 1))$, omitting the scaling factor $(m - 1)$ on the right-hand side (i.e. $(m - 1)a(W'(\eta, \mu + 1))$, which equals $a(W'(\eta, \mu + 1) \times K_m)$ when $\eta \ge 3$ and $\mu \ge 2$). The factor $(m - 1)$ is strictly required whenever $m \ge 3$: for $T = T(10, 3; 2, 2, 2)$ and $m = 3$, we have $a(W'(3, 3)) = 3 - \sqrt{6} < 2(3 - \sqrt{6}) = a(\beta_3(T))$.
  2. In Part 2 (`main.tex:929-930`), $\eta \ge 3$ is defined as the number of children of the common parent vertex $w$ ("that has $\eta \ge 3$ children"). However, in the line graph $L(T)$, the central clique at $w$ has order $\deg_T(w)$: this equals $\eta$ when $w$ is the root of $T$, and $\eta + 1$ when $w$ is a non-root vertex. Consequently, on the $9$-vertex rooted tree `nonrootTree` (rooted at `0`, where the non-root vertex `1` has $\eta = 3$ children $\{2, 3, 4\}$, degree $\deg(1) = 4$, and $2, 3$ each have $2$ leaf children) with $m = 2$, we have
     $$a(W'(3, 3)) = 3 - \sqrt{6} \approx 0.5505 < \frac{3}{5} \le a(\beta_2(\mathrm{nonrootTree})) \le a(W'(4, 3) \times K_2).$$
- **Lean counterexamples**: `cor_child1_omitted_factor_counterexample` and `cor_child2_nonroot_counterexample` in [`ErrataCounterexamples.lean`](Papers/arxiv_2308_06040/ErrataCounterexamples.lean).
- **Amended formalization**: `algebraicConnectivity_betaProd_diameterFourTree_le`, `algebraicConnectivity_betaProd_diameterFourTree_le_tensorProd`, `algebraicConnectivity_betaProd_rootedTree_le`, `algebraicConnectivity_betaProd_rootedTree_le_tensorProd`, `algebraicConnectivity_betaProd_rootedTree_root_le`, and `algebraicConnectivity_betaProd_rootedTree_nonroot_le` in [`DiameterFourTrees.lean`](Papers/arxiv_2308_06040/DiameterFourTrees.lean).

## Source & Attribution

- **Title**: *Algebraic connectivity of Kronecker products of line graphs*
- **Author(s)**: Shivani Chauhan, A. Satyanarayana Reddy
- **Copyright**: Copyright © 2023 Shivani Chauhan, A. Satyanarayana Reddy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.06040 (`arXiv:2308.06040v1`, source dated 2023-08-11); DOI: https://doi.org/10.1142/S1793830923500751; Discrete Mathematics, Algorithms and Applications, Vol. 16, No. 06, 2350075 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This repository formalizes the definitions, constructions, intermediate lemmas, propositions, theorems, corollaries, examples, and remark from `main.tex` (Sections 1–3) inside `namespace Papers.arxiv_2308_06040`, verified completely **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.

- **Formalized results**: All numbered and named results in Sections 1–3 of `main.tex` (including Kirkland's cut-vertex criterion, Das's twin-clique Laplacian spectral shift theorem, the double-star characterization of $a(L(T)) = 1$ and $a(\beta_m(G)) = m - 1$, the Laplacian integrality criterion for $\beta_m(G)$, de Lima et al.'s signless Laplacian bound and the restricted-graph characterization of $a(X \times K_m) = m - 1$, explicit spectra and algebraic connectivity for $W(\eta, \mu) \times K_m$, $W'(\eta, \mu) \times K_m$, and $W'(\eta, 2) \times K_2$, the twin-pendant-star upper bounds for diameter-4 and rooted trees together with the Table 1 structural sanity check, and the book-graph line-graph spectrum and algebraic connectivity $a(L(\mathbb{B}_k))$).
- **Amended statements**: Four mathematical statement discrepancies (and one eigenvalue misprint in the proof of Corollary 7) discovered during formalization are documented with compiling Lean counterexamples on genuine paper-domain graphs in [Formalization Notes](#formalization-notes) and [`ErrataCounterexamples.lean`](Papers/arxiv_2308_06040/ErrataCounterexamples.lean), and sharp amended statements are proved in the main modules.
- **Unformalized empirical table**: Table 2 (`main.tex:1042-1357`, after the Acknowledgement) lists rounded decimal approximations for small graphs and is not formalized as a theorem.

## Module Structure

All modules live under [`Papers/arxiv_2308_06040/`](Papers/arxiv_2308_06040/):

- [`Defs.lean`](Papers/arxiv_2308_06040/Defs.lean): Generalized signless Laplacian `genSignlessLapMatrix` ($Q_r(G)$) and `minGenSignlessLapEigenvalue` ($q_{\min}^r(G)$), `IsLaplacianIntegral` (via `Matrix.HasIntegralSpectrum`), `betaProd` ($\beta_m(G) = L(G) \times K_m$), `classS` ($\mathfrak{S}_m$), graph families (`doubleStarPathGraph`, `extendedWindmillGraph`, `diameterFourTree`), `IsRestrictedGraph`, `blockStructureGraph`, and the repaired de Lima family `InDeLimaFamily` (reusing canonical `SimpleGraph.generalizedCompleteGraph` for $W(\eta, \mu)$, `SimpleGraph.squareBookGraph` for $\mathbb{B}_k$, and `SimpleGraph.doubleStar` at $k = 1$).
- [`Isomorphisms.lean`](Papers/arxiv_2308_06040/Isomorphisms.lean): Tree and connectedness proofs for paper families, line-graph and canonical family isomorphisms ($L(K_{1,r}) \simeq K_r$, $L(P_{n+1}) \simeq P_n$, $T(1,s,t) \simeq \mathrm{doubleStar}\;s\;t$, $L(T(k,s,t))$ equivalence, $L(T(n,\eta;\mu-1,\dots,\mu-1)) \simeq W'(\eta,\mu)$), unique universal cut vertex of $L(T(1,s,t))$, and bipartiteness / cut-vertex characterizations for tree line graphs.
- [`KroneckerSpectrum.lean`](Papers/arxiv_2308_06040/KroneckerSpectrum.lean): Kronecker Laplacian block decomposition and spectral union (`charpoly_lapMatrix_tensorProd_top`, `algebraicConnectivity_tensorProd_top`, `algebraicConnectivity_betaProd`), complete-graph Kronecker spectrum (Example 1: `charpoly_lapMatrix_top_tensorProd_top`, `algebraicConnectivity_top_tensorProd_top`), Horn–Johnson Weyl lower bound, Weichsel connectivity / positivity criterion, and cut-vertex upper bounds.
- [`CutpointAndDas.lean`](Papers/arxiv_2308_06040/CutpointAndDas.lean): Kirkland's cut-vertex characterization (Proposition 2), Das's twin-clique Laplacian eigenvalue shift theorem (Theorem 3), characterization $a(L(T)) = 1 \iff T \simeq T(1,s,t)$ (Lemma 5), zero-connectivity and star characterizations for $\beta_m(T)$, and $a(L(T(k,s,t))) = a(T(k-1,s,t)) < 0.49$.
- [`DoubleStars.lean`](Papers/arxiv_2308_06040/DoubleStars.lean): Characteristic polynomials of $\mathfrak{L}(L(T(1,s,t)))$ and $Q_{m-1}(L(T(1,s,t)))$ with cubic factor `doubleStarCubic`, sharp spectral bounds on $T(1,1,t)$ and $T(1,s,t)$, repaired Theorem 6, and repaired Corollary 7.
- [`RestrictedGraphs.lean`](Papers/arxiv_2308_06040/RestrictedGraphs.lean): De Lima et al. signless Laplacian bound (Theorem 9, repaired), proof that `blockStructureGraph` is a tree (`blockStructureGraph_isTree`), restricted-graph characterization of $a(X \times K_m) = m - 1$ (Theorem 10), and application to `SimpleGraph.generalizedCompleteGraph` ($W(\eta, \mu) \times K_m$).
- [`WindmillGraphs.lean`](Papers/arxiv_2308_06040/WindmillGraphs.lean): Complete Laplacian and generalized signless Laplacian characteristic polynomials and algebraic connectivity for `SimpleGraph.generalizedCompleteGraph` ($W(\eta, \mu) \times K_m$, Theorem 11), $W'(\eta, \mu) \times K_m$ (Theorem 12), and $W'(\eta, 2) \times K_2$ (Remark 13, `main.tex:819-821`).
- [`DiameterFourTrees.lean`](Papers/arxiv_2308_06040/DiameterFourTrees.lean): Twin-pendant-star eigenvector bound and repaired upper bounds for diameter-4 and rooted trees (Corollary 14, Parts 1–2), plus Table 1 structural verification (`tabDiameter4Tree`).
- [`BookGraph.lean`](Papers/arxiv_2308_06040/BookGraph.lean): Davis `[A B; B A]` block determinant (`det_fromBlocks_symm_eq`), edge indexing and block Laplacian on canonical `SimpleGraph.squareBookGraph` (Example 15), Schur-complement characteristic polynomial and algebraic connectivity $a(L(\mathbb{B}_k)) = (4 + k - \sqrt{k^2 + 8})/2$ (Theorem 16), and upper bound for $a(\beta_m(\mathbb{B}_k))$ (`main.tex:1037`).
- [`ErrataCounterexamples.lean`](Papers/arxiv_2308_06040/ErrataCounterexamples.lean): Compiling counterexamples on genuine paper-domain graphs for each discrepancy documented in [Formalization Notes](#formalization-notes).

## Source-to-Lean Correspondence

| Compiled Source Item (`main.tex`) | Module | Lean Declaration(s) |
|:--- |:--- |:--- |
| Sec. 1: $\mathfrak{L}(X \times K_m)$ spectrum, $Q_{m-1}$, $\beta_m$, $\mathfrak{S}_m$ (`L92-120`) | `Defs.lean`, `KroneckerSpectrum.lean`, `CutpointAndDas.lean` | `genSignlessLapMatrix`, `minGenSignlessLapEigenvalue`, `betaProd`, `classS`, `charpoly_lapMatrix_tensorProd_top`, `algebraicConnectivity_tensorProd_top`, `algebraicConnectivity_betaProd`, `algebraicConnectivity_betaProd_eq_zero_iff`, `algebraicConnectivity_betaProd_eq_star_iff` |
| Example 1: $K_{n-1} \times K_m$ (`L111-113`) | `KroneckerSpectrum.lean` | `genSignlessLapMatrix_top`, `charpoly_genSignlessLapMatrix_top`, `charpoly_lapMatrix_top_tensorProd_top`, `algebraicConnectivity_top_tensorProd_top` |
| Sec. 2: $T(k, s, t)$ and canonical $k = 1$ bridge (`L282`) | `Defs.lean`, `Isomorphisms.lean` | `doubleStarPathGraph`, `isTree_doubleStarPathGraph`, `doubleStarPathGraphOneIsoDoubleStar`, `lineGraphDoubleStarEquiv` |
| Proposition 2 (`L375-378`) | `CutpointAndDas.lean` | `algebraicConnectivity_eq_one_iff_isUniversal_of_isCutVertex` |
| Theorem 3 (`L380-384`) | `CutpointAndDas.lean` | `laplacian_eigenvalues_add_edges_on_twins`, `charpoly_lapMatrix_add_clique_on_twins`, `algebraicConnectivity_eq_of_add_edges_on_twins_of_lt` |
| Example 4 & Figure 3 (`L386-434`) | `Isomorphisms.lean` | `lineGraphDoubleStarCutVertex`, `existsUnique_isCutVertex_lineGraph_doubleStar` |
| Lemma 5 (`L437-439`) | `CutpointAndDas.lean` | `algebraicConnectivity_lineGraph_eq_one_iff` |
| Sec. 2: $a(L(T(k,s,t))) = a(T(k-1,s,t)) < 0.49$ (`L441-442`) | `CutpointAndDas.lean` | `algebraicConnectivity_lineGraph_doubleStarPathGraph`, `algebraicConnectivity_doubleStarPathGraph_lt`, `algebraicConnectivity_lineGraph_doubleStarPathGraph_lt` |
| Theorem 6 (`L444-446`, repaired) | `DoubleStars.lean` | `algebraicConnectivity_betaProd_eq_sub_one_iff`, `algebraicConnectivity_betaProd_eq_sub_one_iff_of_not_isStarGraph`, `starGraph_fin_four_classS_two_witness` |
| Corollary 7 (`L493-541`, repaired) | `Defs.lean`, `DoubleStars.lean` | `IsLaplacianIntegral`, `doubleStarCubic`, `charpoly_lapMatrix_lineGraph_doubleStar_one`, `charpoly_genSignlessLapMatrix_lineGraph_doubleStar_one`, `isLaplacianIntegral_betaProd_iff`, `isLaplacianIntegral_betaProd_iff_of_not_isStarGraph`, `isLaplacianIntegral_betaProd_two_iff_of_not_isStarGraph` |
| Definition 8 ($P(\delta)$) & Theorem 9 (`L545-554`, repaired) | `Defs.lean`, `RestrictedGraphs.lean` | `InDeLimaFamily`, `dotProduct_signlessLapMatrix_ge_of_inDeLimaFamily`, `minSignlessLapEigenvalue_eq_sub_one_of_inDeLimaFamily` |
| Sec. 2: Block structure tree (`L543`) | `Defs.lean`, `RestrictedGraphs.lean` | `IsRestrictedGraph`, `blockStructureGraph`, `blockStructureGraph_isTree` |
| Theorem 10 (`L556-558`) | `RestrictedGraphs.lean` | `algebraicConnectivity_tensorProd_top_eq_sub_one_of_isRestrictedGraph`, `algebraicConnectivity_windmillGraph_tensorProd_top_of_restricted` |
| Theorem 11 & $a(W(\eta,\mu)\times K_m) = m-1$ (`L736-785`) | `WindmillGraphs.lean` | `charpoly_lapMatrix_windmillGraph_tensorProd_top`, `algebraicConnectivity_windmillGraph_tensorProd_top` (on `SimpleGraph.generalizedCompleteGraph`) |
| Theorem 12 (`L787-818`) | `WindmillGraphs.lean` | `windRoot1`, `windRoot3`, `windRoot5`, `charpoly_lapMatrix_extendedWindmillGraph_tensorProd_top`, `algebraicConnectivity_extendedWindmillGraph_tensorProd_top` |
| Remark 13: $W'(\eta, 2) \times K_2$ (`L819-821`, note in `## Formalization Notes`) | `WindmillGraphs.lean` | `windRoot3_two_two_lt_windRoot1`, `windRoot3_two_two_lt_windRoot5`, `windRoot5_sub_windRoot3_lt_one`, `algebraicConnectivity_extendedWindmillGraph_two_tensorProd_two`, `algebraicConnectivity_extendedWindmillGraph_two_two_tensorProd_two` |
| Table 1 (`L823-921`) | `DiameterFourTrees.lean` | `tabDiameter4Tree`, `tabDiameter4Tree_isTree`, `tabDiameter4Tree_card_verts`, `tabDiameter4Tree_card_edges`, `betaProd_tabDiameter4Tree_card_verts`, `algebraicConnectivity_betaProd_tabDiameter4Tree_pos`, `algebraicConnectivity_betaProd_tabDiameter4Tree_le` |
| Corollary 14, Parts 1–2 (`L923-931`, repaired) | `DiameterFourTrees.lean` | `algebraicConnectivity_lineGraph_le_of_twin_pendant_stars`, `algebraicConnectivity_betaProd_diameterFourTree_le`, `algebraicConnectivity_betaProd_diameterFourTree_le_tensorProd`, `algebraicConnectivity_betaProd_rootedTree_le`, `algebraicConnectivity_betaProd_rootedTree_le_tensorProd`, `algebraicConnectivity_betaProd_rootedTree_root_le`, `algebraicConnectivity_betaProd_rootedTree_nonroot_le` |
| Example 15 (`L950-976`) | `BookGraph.lean` | `BookEdgeIndex`, `bookEdgeEquiv`, `bookLineGraph`, `bookLineGraphIso`, `reindex_lapMatrix_lineGraph_bookGraph`, `bookGraph_three_example` (on `SimpleGraph.squareBookGraph`) |
| Theorem 16 & `L1037` bound (`L978-1037`) | `BookGraph.lean` | `det_fromBlocks_symm_eq`, `charpoly_lapMatrix_lineGraph_bookGraph`, `algebraicConnectivity_lineGraph_bookGraph`, `algebraicConnectivity_betaProd_bookGraph_le` (on `SimpleGraph.squareBookGraph`) |
