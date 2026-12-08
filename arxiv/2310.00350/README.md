# Cluster-Persistence for Weighted Graphs (`arXiv:2310.00350v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Omer Bobrowski** and **Primoz Skraba**, *Cluster-Persistence for Weighted Graphs* (`arXiv:2310.00350v1`), exported via `Papers/arxiv_2310_00350/` inside `namespace Papers.arxiv_2310_00350`.

## Scope

- Every mathematical definition, lemma, proposition, theorem, algorithm, and proof in Sections 2–6 and Appendices A–C of `main.tex` is formalized under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero external axiomatized theorems.
- The open supercritical connectivity threshold for $G^{(k)}(n, r)$ ($d \ge 2$, $k \ge 2$, Conjecture 6.4 of the paper) is represented as the canonical named proposition `ProbabilityTheory.TorusGeometricKClusterConjecture` in `PaperLib/Probability/StochasticGeometry/ClusterConnectivityConjecture.lean`: its $0$-branch is proved unconditionally for all $d, k \ge 1$, its $k = 1$ case is proved unconditionally for all $d \ge 2$, its $d = 1$ case is disproved for all $k \ge 1$, and its $1$-branch for general $k$ is stated conditionally on `TorusGeometricKClusterConjecture d k`.
- Empirical experiments, simulated point-cloud plots, clustering benchmarks, and heuristic universality discussions in Section 5 (`sec:exp`, Figures 2–9) are non-theorem experimental illustrations and are not formalized; the two mathematical observations in Section 5.1 comparing $\tau_k$ against the $(k - 1)$-degree filtration $\delta_{k - 1}$ are proved in `Basic.lean`.
- Two compiled source discrepancies (the literal `>` guard in Algorithm 1 line 8 at `main.tex:223`, and the missing $d \ge 2$ hypothesis in Theorem 6.1 for $G(n, r)$ and Conjecture 6.4 at `main.tex:479–485, 520–526`) are documented with formal counterexamples and adjusted formulations in `## Formalization Notes`.

## Module Map

| Module | Paper Section | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2310_00350/` | Umbrella | Public re-export of all paper modules |
| `Papers/arxiv_2310_00350/Basic.lean` | Sec. 2, 3, 4, 5.1 | `IsGraphFiltration`, `kClusterVertexTime`, `kClusterFiltration`, `kClusterFiltration_mono_k` (Lemma 3.1), `canonicalComponentRep` (Remark 4.1), `isSpanningTree_kCluster_of_isSpanningTree_standard` (Lemma 4.2), `kClusterVertexTime_le_kDegreeVertexTime` (Sec. 5.1 Obs. 1–2) |
| `Papers/arxiv_2310_00350/Persistence.lean` (+ `Persistence/{Betti,Diagram,Stability}.lean`) | Sec. 2, 3, App. C | `persistentBettiZero`, `kClusterPersistentBetti`, `kClusterDiagram`, Appendix C add-one edge stability (`abs_kClusterPersistentBetti_addEdge_sub_le_one`), vertex-boundary stability, `kClusterMaxPi` |
| `Papers/arxiv_2310_00350/Algorithm.lean` (+ `Algorithm/{Core,Invariants,Diagram,Counterexample}.lean`) | Sec. 4 (Algorithm 1) | `onePassRun`, `onePassRun_tau_eq_kClusterVertexTime`, `onePassRun_mst_min_cost_kCluster`, `onePassRun_dgm_filter_eq_kClusterDiagram`, `onePassRun_tauUpdates_le_card`, `onePassRunLiteral_counterexample_tau_ne`, `onePassRunLiteral_counterexample_dgm_ne` |
| `Papers/arxiv_2310_00350/ErdosRenyi.lean` (+ `ErdosRenyi/{Components,Moments,Asymptotics}.lean`) | Sec. 6.1, App. A | `tendsto_erdosRenyi_kCluster_connected_one`, `tendsto_erdosRenyi_kCluster_connected_zero` (Theorem 6.2, `thm:pt_er`), `tendsto_erdosRenyi_connected_one`, `tendsto_erdosRenyi_connected_zero` (Theorem 6.1, `thm:rg_conn` for $G(n, p)$) |
| `Papers/arxiv_2310_00350/TorusGeometry.lean` (+ `TorusGeometry/{MeasurableEnum,FlatTorusMeasure,VolumeBounds,IsolatedSubclusters}.lean`) | Sec. 6.1, 6.3, App. A–B | Measurable configuration enumeration on $\mathbb{T}^d$, ball/crescent/endpoint-zone volume bounds, multivariate Slivnyak–Mecke helpers |
| `Papers/arxiv_2310_00350/GeometricConnectivity.lean` (+ `GeometricConnectivity/{ComponentMoments,SecondMoment,TorusPenrose,LargeDiameter,DimOneDisproof}.lean`) | Sec. 6.1, App. A | `tendsto_torusNumComponents_dichotomy` (Proposition 6.3, `prop:N_k`), `tendsto_torus_connected_dichotomy` (Theorem 6.1, `thm:rg_conn` for $G(n, r)$, $d \ge 2$), `tendsto_torusKClusterGraph_connected_zero` (Conjecture 6.4, 0-branch), `not_torusGeometricKClusterConjecture_one` and `exists_torus_dimOne_rg_conn_counterexample` ($d = 1$ disproofs) |
| `Papers/arxiv_2310_00350/LimitingDiagram.lean` (+ `LimitingDiagram/{Windowed,DiagramMeasure,BettiLimits,ExpectedLimit,ErgodicLimit}.lean`) | Sec. 6.2, App. C | `limitingKClusterDiagramMeasure`, `tendsto_expectedKClusterDiagramMeasure_of_hasAllFiniteMoments`, `tendsto_scaledKClusterDiagramMeasure_ae_of_hasAllFiniteMoments`, `thm_limit_pd` (Theorem 6.5, `thm:limit_pd`) |
| `Papers/arxiv_2310_00350/MaximalCycles.lean` (+ `MaximalCycles/{Measurability,GridConnectivity,IsolatedMoments,UpperBound,LowerBound}.lean`) | Sec. 6.3, App. B | `torusKClusterMaxPi`, `tendsto_torusKClusterMaxPi_upper`, `tendsto_torusKClusterMaxPi_lower`, `tendsto_torusKClusterMaxPi_scaling` (Theorem 6.6) |
| `PaperLib/Probability/StochasticGeometry/ClusterConnectivityConjecture.lean` | Shared carrier & conjecture | `SimpleGraph.kClusterSubgraph`, `ProbabilityTheory.TorusGeometricKClusterConjecture` |

## Formalization Notes

This note records statements that do not hold as stated in the compiled source `main.tex` (*Cluster-Persistence for Weighted Graphs*, Omer Bobrowski and Primoz Skraba, `arXiv:2310.00350v1`) together with compiling counterexamples and adjusted formulations in the formalization.

### 1. Strict inequality in Algorithm 1, line 8 (`main.tex:223`)

- **Compiled location**: Section 4, Algorithm 1, line 8 (`main.tex:223`):
  ```latex
  \If{$\text{SIZE}(u)+\text{SIZE}(v)>k$}
  ```
- **Issue**: When two components of sizes $|C_u|, |C_v| < k$ merge into a component of exact size $|C_u| + |C_v| = k$, the strict condition $\mathrm{SIZE}(u) + \mathrm{SIZE}(v) > k$ skips the filtration update $\tau(x) \leftarrow W(e)$, contradicting both the definition $\tau_k(v) := \inf\{t : N_t(v) \ge k\}$ (Equation (1), `main.tex:129`) and the prose description of Case 2 ($|C_u \cup C_v| \ge k$, `main.tex:196`). Subsequent merges then observe stale vertex filtration values, producing both an incorrect vertex filtration $\tau$ and an incorrect persistence diagram $\mathrm{Dgm}_0$.
- **Counterexample**: On the connected 4-vertex path `0 —(1)— 1 —(3)— 2 —(2)— 3` with strictly distinct positive edge weights and $k = 2$ (`counterexamplePath4`, `counterexampleWeight4`, `counterexampleEdges4` in `Papers/arxiv_2310_00350/Algorithm/Counterexample.lean`), the literal `> k` variant fails to recover both $\tau_2$ and $\mathrm{Dgm}_0(\mathcal{G}^{(2)})$ under either $\top$-initialization (`onePassRunLiteral_counterexample_tau_ne`, `onePassRunLiteral_counterexample_dgm_ne`) or $0$-initialization (`onePassRunLiteralZeroInit_counterexample_tau_ne`, `onePassRunLiteralZeroInit_counterexample_dgm_ne`).
- **Formalization**: Replacing `SIZE(u) + SIZE(v) > k` with `SIZE(u) + SIZE(v) ≥ k` (matching `main.tex:196`) yields `onePassRun`, which recovers the exact $k$-cluster vertex filtration (`onePassRun_tau_eq_kClusterVertexTime`), minimum spanning tree (`onePassRun_mst_min_cost_kCluster`), persistence diagram (`onePassRun_dgm_filter_eq_kClusterDiagram`, `onePassRun_dgm_eq_kClusterDiagram_of_injOn`), and $O(|V|)$ update count (`onePassRun_tauUpdates_le_card`) in `Papers/arxiv_2310_00350/Algorithm/{Invariants,Diagram}.lean`.

### 2. Missing $d \ge 2$ hypothesis in Theorem 6.1 ($G(n, r)$) and Conjecture 6.4 (`main.tex:479–485, 520–526`)

- **Compiled location**: Section 6.1 (`Connectivity`), Theorem 6.1 (`\label{thm:rg_conn}`, `main.tex:479–485`) for the random geometric graph $G(n, r)$ on the $d$-dimensional flat torus $\mathbb{T}^d$, and Conjecture 6.4 (`main.tex:520–526`) for $G^{(k)}(n, r)$.
- **Issue**: Both statements are stated for a general $d$-dimensional flat torus $\mathbb{T}^d$ with $\Lambda = n \omega_d r^d$ without restricting to $d \ge 2$. In dimension $d = 1$ ($\mathbb{T}^1$, where $\omega_1 = 2$ and $\Lambda = 2 n r$), the $(d - 1)(k - 1)\log\log n$ term vanishes and the supercritical regime becomes $2 n r_n = \log n + w(n)$. Whenever $w(n) \to \infty$ with $w(n) = o(\log n)$, vacant arcs of length $1.2 r_n > r_n$ occur at density $\sim n \exp(-0.6 \Lambda_n) \gg 1$, breaking $\mathbb{T}^1$ into multiple cliques of size at least $k$ with probability tending to $1$. Consequently, $\mathbb{P}(G^{(k)}(n, r_n) \text{ is connected}) \to 0$ (rather than $1$) for every $k \ge 1$, giving a counterexample to both the $d = 1$ case of Theorem 6.1 ($G(n, r)$) and the $d = 1$ case of Conjecture 6.4. (In contrast, Proposition 6.3 for $N_k(n, r)$ and Theorem 6.6 for $\Pi^{(k)}_{\max}$ remain valid for all $d \ge 1$.)
- **Counterexample**: Formalized in `Papers/arxiv_2310_00350/GeometricConnectivity/DimOneDisproof.lean`:
  - `tendsto_torus_dimOne_kCluster_connected_zero`: for $d = 1$ and every $k \ge 1$, if $w(n) \to \infty$, $w(n) = o(\log n)$, and $2 n r_n = \log n + w(n)$, then $\mathbb{P}(G^{(k)}(n, r_n) \text{ is connected}) \to 0$.
  - `exists_torus_dimOne_rg_conn_counterexample`: explicit sequence $(w, r)$ refuting Theorem 6.1 for $G(n, r)$ in $d = 1$.
  - `not_torusGeometricKClusterConjecture_one`: disproof of `ProbabilityTheory.TorusGeometricKClusterConjecture 1 k` for every $k \ge 1$.
- **Formalization**: Restricting to $d \ge 2$ (matching Penrose 1997), Theorem 6.1 for $G(n, r)$ holds for all $d \ge 2$ and arbitrary $w(n) \to \infty$ (`tendsto_torus_connected_one`, `tendsto_torus_connected_zero`, `tendsto_torus_connected_dichotomy` in `Papers/arxiv_2310_00350/GeometricConnectivity.lean`), giving the exact characterization `torusGeometricKClusterConjecture_one_iff_two_le_dim` (`TorusGeometricKClusterConjecture d 1 ↔ 2 ≤ d` for `1 ≤ d`).

## Source & Attribution

- **Title**: *Cluster-Persistence for Weighted Graphs*
- **Author(s)**: Omer Bobrowski, Primoz Skraba
- **Copyright**: Copyright © 2023 Omer Bobrowski, Primoz Skraba (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.00350 (`arXiv:2310.00350v1`); arXiv math.AT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
