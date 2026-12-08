# Network Analysis with the Aid of the Path Length Matrix (`arXiv:2305.07978v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Silvia Noschese and Lothar Reichel, *Network analysis with the aid of the path length matrix* (`arXiv:2305.07978v1`, staged `2023-05-13`), built on `Mathlib`, `TauCeti`, and `PaperLib` under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record statement discrepancies identified while formalizing Silvia Noschese and Lothar Reichel, *Network analysis with the aid of the path length matrix* (`arXiv:2305.07978v1`, staged `2023-05-13`, `main.tex`). All counterexamples below are formalized on genuine `SimpleGraph` and `Matrix` carriers in `Papers/arxiv_2305_07978/ErrataWitnesses.lean`.

### 1. Weighted Stabilization Upper Bound and Omitted Reachability Hypothesis (Section 1, lines 156–161)

- **Compiled source**: For distinct vertices $v_i$ and $v_j$ in a weighted graph, the text states that there exists an integer $\widehat{k}$ with $1 \le \widehat{k} < n - 1$ such that $a_{ij}^{(n-1,\star)} \le \dots \le a_{ij}^{(\widehat{k},\star)} < \infty$ and $a_{ij}^{(h,\star)} = \infty$ for $1 \le h < \widehat{k}$.
- **Note**:
  1. For unweighted or unit-weight path graphs on $n \ge 2$ vertices (such as `pathGraph 3`, where $n = 3$ and $n - 1 = 2$), the unique path between the endpoints has $n - 1$ edges, so $a_{0,n-1}^{(h,\star)} = \infty$ for all $1 \le h < n - 1$ and the sharp upper bound is $\widehat{k} \le n - 1$ (for $n = 2$, the open interval $1 \le \widehat{k} < 1$ is empty).
  2. Unlike the preceding paragraph (line 144), the weighted paragraph omits the hypothesis that $v_j$ is reachable from $v_i$; on a disconnected weighted graph, $a_{ij}^{(h,\star)} = \infty$ for every $h \ge 1$.
- **Counterexample and formalization**: Formalized in `Papers.arxiv_2305_07978.erratum_weighted_stabilization_bound` (exhibiting `pathGraph 3`, `pathGraph 2`, and a disconnected symmetric `Fin 3` simple weight matrix). The amended theorem `exists_stabilize_pathLengthMatrix_of_reachable` (`MinPlusPathLength.lean`) assumes reachability in `A.supportDigraph` and proves `1 ≤ kHat ≤ Fintype.card V - 1`.

### 2. Negative Edge Weights in Algorithm 1 (Section 1, lines 176–177 and Algorithm 1, lines 197, 207–209)

- **Compiled source**: Lines 176–177 state that Algorithm 1 (`pathlength_matrix`) can be applied to determine shortest paths in a weighted graph having positive or negative weights. However, line 197 skips `j = i` and lines 207–209 unconditionally reset `A(i, i) = 0` after every iteration.
- **Note**: When negative cycles exist, resetting diagonal entries to `0` prevents diagonal entries from becoming negative and alters subsequent off-diagonal shortest-walk values relative to min-plus matrix powers $A^{k,\star}$.
- **Counterexample and formalization**: Formalized in `Papers.arxiv_2305_07978.erratum_alg1_negative_weights` on the zero-diagonal symmetric `Fin 3` matrix with edge `0 ↔ 1` of weight `-1` and edge `1 ↔ 2` of weight `1`: `pathLengthMatrix A 2 0 0 = -2` and `pathLengthMatrix A 3 0 1 = -3`, whereas `pathlengthMatrixAlg A 2 0 0 = 0` and `pathlengthMatrixAlg A 3 0 1 = -1`. Theorem `pathlengthMatrixAlg_eq_pathLengthMatrix` (`BellmanFordAndGraphDist.lean`) proves exact agreement under `IsSimpleWeightMatrix A` (nonnegative weights and zero diagonal) and `1 ≤ level`.

### 3. Early-Exit Unweighted Diameter Loop Termination (Section 1, lines 219–222)

- **Compiled source**: Lines 219–222 state that for an unweighted connected graph, Algorithm 1 can be modified by inserting a `break` before the final `end for` when no entry is $\infty$, and returning `count + 1` as the diameter.
- **Note**: The outer loop runs over `count = 1 : level - 1` (`1 : n - 2`) after initializing $A^{1,\star}$ before the loop. For a complete graph $K_n$ ($n \ge 3$, diameter $1$), $A^{1,\star}$ already has no $\infty$ entries before entering the loop; breaking inside iteration `count = 1` returns `count + 1 = 2 ≠ 1` (and for $n \le 2$, the loop `1 : n - 2` has zero iterations).
- **Counterexample and formalization**: Formalized in `Papers.arxiv_2305_07978.erratum_unweighted_diam_completeGraph_fin3` on `completeGraph (Fin 3)`. The amended definition `unweightedDiamAlg` (`BellmanFordAndGraphDist.lean`) checks `Fintype.card V ≤ 1` (returning `0`) and `pathLengthMatrix A 1` (returning `1` when no `⊤` entry occurs) before entering the loop, and `unweightedDiamAlg_eq_diam` proves equality with `SimpleGraph.diam` for every nonempty finite connected simple graph.

### 4. Omitted Distinct-Vertex Hypothesis in Proposition 1 (Section 2, Proposition 1, lines 331–343)

- **Compiled source**: Proposition 1 assumes $1 \le \widehat{k} < n$ is the smallest integer power with $a_{ij}^{(\widehat{k})} = p > 0$, without assuming $i \ne j$, and concludes $a_{ij}^{(h,\star)} = \infty$ for $h < \widehat{k}$ and $a_{ij}^{(h,\star)} = \widehat{k}$ for $h \ge \widehat{k}$.
- **Note**: For $i = j$ at any non-isolated vertex in an unweighted simple graph, $a_{ii}^{(1)} = 0$ and $a_{ii}^{(2)} = \deg(v_i) > 0$, giving $\widehat{k} = 2$, whereas diagonal entries of $A^{h,\star}$ are $0$ for all $h \ge 1$ (and the graph distance from $v_i$ to itself is $0 \ne 2$).
- **Counterexample and formalization**: Formalized in `Papers.arxiv_2305_07978.erratum_prop1_diag_counterexample` on `pathGraph 3` at `(0, 0)`. Theorem `pathLengthMatrix_of_least_pos_adjMatrix_pow` (`PowersVsTropical.lean`) supplies `hij : i ≠ j`, from which `1 ≤ kHat < Fintype.card V` and the exact tropical stabilization and shortest-path count follow.

### 5. Matrix-Vector Closeness Centrality Formula (Section 3.1, line 465)

- **Compiled source**: Line 465 writes $c_i = \bigl(\sum_{j \ne i} a_{ij}^{(n-1,\star)}\bigr)^{-1} = [A^{n-1,\star}\mathbf{1}_i]^{-1}$, where $\mathbf{1}_i \in \mathbb{R}^n$ is the $i$-th standard basis vector.
- **Note**: The product $A^{n-1,\star}\mathbf{1}_i$ is the $i$-th column vector of $A^{n-1,\star}$ rather than a scalar (and for a symmetric graph, the sum of row $i$ is $(A^{n-1,\star}\mathbf{1})_i = \mathbf{1}^T A^{n-1,\star}\mathbf{1}_i$).
- **Counterexample and formalization**: Formalized in `Papers.arxiv_2305_07978.erratum_closeness_vec_not_scalar` on `pathGraph 2`, showing `pathLengthMatrixReal A 1 *ᵥ Pi.single 0 1 = ![0, 1]`. Theorems `closenessOut_eq_inv_mulVec_ones` and `closenessOut_eq_inv_ones_dotProduct_mulVec_single` (`CentralityAndMeasures.lean`) establish the exact scalar matrix-vector identities.

### 6. Left/Right Perron Vector Symbol Order in Wilkinson Perturbation (Section 4.1.2, lines 761–763 vs. line 796)

- **Compiled source**: Line 762 refers to "its left and right Perron vectors $\mathbf{x}_K = (x_{K,i})$ and $\mathbf{y}_K = (y_{K,i})$" (naming the left eigenvector first and right eigenvector second) and then writes $W_K = \mathbf{y}_K \mathbf{x}_K^T$ in line 763, whereas Algorithm `eKG2` (`[X,D,Y] = eig(Pr)`, line 796) assigns right eigenvectors to `X` and left eigenvectors to `Y` before forming `W = y * x'`.
- **Note**: For a non-symmetric matrix where the left Perron vector $v$ ($M^T v = \rho v$) and right Perron vector $u$ ($M u = \rho u$) differ, first-order eigenvalue sensitivity is governed by $W_K = v u^T$ (`leftVec * rightVecᵀ`); reversing the factors to $u v^T$ gives a different matrix.
- **Counterexample and formalization**: Formalized in `Papers.arxiv_2305_07978.erratum_wilkinson_left_right_swap` on a strongly connected `Fin 3` simple weight matrix (`M = !![0, 4, 0; 0, 0, 2; 1, 0, 0]`, Perron root `ρ = 2`), where `u = ![2, 1, 1]` is the right Perron vector, `v = ![1, 2, 2]` is the left Perron vector, and `(vecMulVec u v) 0 1 = 4 ≠ 1 = (vecMulVec v u) 0 1`. Definition `wilkinsonMatrix` and theorem `eigenvalue_perturbation_exact` (`AlgorithmEKG2.lean`) place the left eigenvector on the left and the right eigenvector on the right.

## Source & Attribution

- **Title**: *Network analysis with the aid of the path length matrix*
- **Author(s)**: Silvia Noschese, Lothar Reichel
- **Copyright**: Copyright © 2023 Silvia Noschese, Lothar Reichel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.07978 (`arXiv:2305.07978v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All declarations live inside `namespace Papers.arxiv_2305_07978` and are verified unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

- **Formalized mathematical content (`main.tex`, Sections 1–4 and Section 5 theory)**:
  - **Section 1 (Introduction)**: Simple/unweighted weight matrices (`IsSimpleWeightMatrix`, `IsUnweightedSimpleMatrix`), min-plus matrix powers `A^{k,⋆}` over `MinTropical (WithTop ℝ)`, directed-walk cycle shortcutting, stabilization at `|V| - 1`, the path-length triangle inequality, weighted stabilization thresholds, failure of the triangle inequality for `1 < K < n - 1`, dynamic-programming Algorithm 1 (`pathlengthMatrixAlg`), repaired early-exit unweighted diameter (`unweightedDiamAlg`), reciprocal path length matrices `A^{k,⋆,-1}`, and exact `SimpleGraph.edist` / `SimpleGraph.diam` bridges.
  - **Section 2 (Powers versus tropical powers)**: Walk counting, weighted walk-product expansion, modified matrix exponential `exp₀(A) := exp(A) - I`, coefficient monotonicity (`0 ≤ c_{k+1} ≤ c_k`), strict communicability positivity between distinct reachable vertices, Proposition 1, Example 1 (graphs `G₁`, `G₂`, matrices `A₁`, `A₂`, and Eq. (3)), Remark 1, and Remark 2 (weighted walk products and weighted counterexample to Proposition 1).
  - **Section 3 (Measures that depend on the path length matrix)**: Closeness out/in-centrality (including matrix-vector forms), extended and real eccentricity, diameter, out/in-radius (`r ≤ d ≤ 2r`), out/in-centers, average shortest path length and the extremal Wiener upper bound `(n + 1) / 3` attained on `SimpleGraph.pathGraph n`, harmonic `K`-out/in-centrality, global `K`-efficiency, Harary index, `h^K`-centers, disconnected-block cut decompositions (Remark 3), reindexing equivariance, and Example 2 (Tables 1 and 2).
  - **Section 4 (Enhancing network communication) & Section 5 (Numerical tests)**: Edge-weight perturbations (Eqs. (6)–(7)), monotonicity of path lengths, diameter, average shortest path length, and global `K`-efficiency under weight reduction, strict diameter decrease when scaling an edge common to all maximal shortest paths, degree-1 endpoint diameter reduction (`Connected.graphDiam_halveSymmEdge_of_degree_one`, used in Example 6), Example 3 (Table 3), Algorithm `eKG1`, unit left/right Perron vectors, Wilkinson perturbation matrices and exact first-order eigenvalue sensitivity, Algorithm `eKG2`, Collatz–Wielandt bounds in Remarks 4 and 5 (Eq. (8)), and Example 4 exact Perron roots and eigenvectors on `A₁` and `A₂`.
- **Empirical dataset benchmarks excluded**: The numerical experiments on external real-world network datasets in Section 5 (`Example 5` on `Air500` with 500 vertices and 24,009 directed edges, and `Example 6` Tables `T₁` and `T₂` on `Autobahn` with 1,168 vertices and 1,243 edges) report floating-point outputs on external data files rather than self-contained mathematical claims, and are therefore outside the formal scope (while the mathematical degree-1 diameter drop theorem stated in Example 6 is formalized).
- **Source discrepancies**: Six minor statement discrepancies in `arXiv:2305.07978v1` are documented in `## Formalization Notes` with compiling counterexamples in `Papers/arxiv_2305_07978/ErrataWitnesses.lean`.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2305_07978/` | Root umbrella importing all 13 paper modules |
| `Papers/arxiv_2305_07978/PathGraphWiener.lean` | Section 3.3 path-graph distance sum and Wiener upper bound `(n + 1) / 3` |
| `Papers/arxiv_2305_07978/MinPlusPathLength.lean` | Section 1 weight matrices, `tropAdjMatrix`, `pathLengthMatrix`, `arrowWalkWeight`, `reciprocalPathLengthMatrix` |
| `Papers/arxiv_2305_07978/BellmanFordAndGraphDist.lean` | Section 1 Algorithm 1 (`pathlengthMatrixAlg`), `unweightedDiamAlg`, `SimpleGraph` distance/stabilization bridges |
| `Papers/arxiv_2305_07978/PowersVsTropical.lean` | Section 2 `modifiedExp`, walk-product expansions, communicability positivity, Proposition 1 |
| `Papers/arxiv_2305_07978/PowersVsTropicalExamples.lean` | Section 2 Example 1 (`G₁`, `G₂`, `A₁`, `A₂`, Eq. (3)), Remark 1, Remark 2 |
| `Papers/arxiv_2305_07978/CentralityAndMeasures.lean` | Sections 3.1–3.3 and 3.6 closeness, eccentricity, diameter, radius (`r ≤ d ≤ 2r`), centers, average shortest path length |
| `Papers/arxiv_2305_07978/HarmonicEfficiency.lean` | Sections 3.4–3.6 harmonic `K`-centrality, global `K`-efficiency, Harary index, `h^K`-centers, Remark 3 |
| `Papers/arxiv_2305_07978/GraphCentralityExamples.lean` | Section 3 Example 2 (Tables 1 and 2) on `K_{2,3}`, `P_3`, `A₁`, and `A₂` |
| `Papers/arxiv_2305_07978/EdgePerturbation.lean` | Section 1 non-triangle `A^{K,⋆}`, Section 4 intro perturbations, monotonicity, strict diameter decrease, degree-1 drop |
| `Papers/arxiv_2305_07978/AlgorithmEKG1AndEx3.lean` | Section 4 Example 3 (Table 3) and Section 4.1.1 Algorithm `eKG1` |
| `Papers/arxiv_2305_07978/AlgorithmEKG2.lean` | Section 4.1.2 Perron vectors, Wilkinson sensitivity, Algorithm `eKG2`, Remarks 4 and 5 (Eq. (8)) |
| `Papers/arxiv_2305_07978/ExampleFourPerron.lean` | Section 4.1.2 Example 4 exact Perron roots/vectors and `eKG1`/`eKG2` analyses on `A₁` and `A₂` |
| `Papers/arxiv_2305_07978/ErrataWitnesses.lean` | Compiling counterexample witnesses on genuine carriers for the six items in `## Formalization Notes` |
