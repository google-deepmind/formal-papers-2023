# An MCMC Sampling of Densest $k$-Sub-Graphs of Regular Graphs with Connected Complement Graph

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Jens Walter Fischer**, *"An MCMC sampling of densest $k$-sub-graphs of regular graphs with connected complement graph"* (`arXiv:2301.04367v1`, 2023-01-11), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record statement discrepancies identified while formalizing Jens Walter Fischer, *An MCMC sampling of densest $k$-sub-graphs of regular graphs with connected complement graph* (`arXiv:2301.04367v1`, 2023-01-11). Each item cites the compiled LaTeX source location in `arXiv:2301.04367v1`, provides a compiling Lean 4 counterexample satisfying the standing and local hypotheses of the paper, and identifies the amended statement proved in `namespace Papers.arxiv_2301_04367`.

---

### 1. Definition 2.1: Off-Diagonal Jump Indicator and Joint Transition Normalization

- **Source location (`arXiv:2301.04367v1`)**: Section 2, Definition 2.1 (`chapters_adjusted/montecarlo_AAG.tex:2–13`, specifically line `9`).
- **Note**:
  1. For $\eta \neq \mu$, equation (2.1) writes the off-diagonal indicator condition as $\eta(v) = 1 = \mu(w)$, $\eta(w) = 0 = \mu(v)$, and $\eta(u) = \mu(v)$ for all $u \notin \{v, w\}$. Because $\mu(v) = 0$, the literal condition $\eta(u) = \mu(v)$ forces $\eta(u) = 0$ for every $u \neq v$, so $|\eta| = 1$. Consequently, for every particle count $k \ge 2$ on $\mathcal{S}_k = \{\eta \in \{0, 1\}^V \mid |\eta| = k\}$, no pair of configurations satisfies the literal off-diagonal indicator. The intended single-particle jump condition is $\eta(u) = \mu(u)$ for all $u \notin \{v, w\}$.
  2. Definition 2.1 lets $(P^{(\eta)})$ be an arbitrary family of $V \times V$ row-stochastic matrices and sets $q_{\eta, \eta} = 1 - \sum_{\mu \neq \eta} q_{\eta, \mu}$. Summing over all occupied $v$ ($\eta(v) = 1$) and vacant $w$ ($\eta(w) = 0$) yields up to $k$ row sums of $P^{(\eta)}$, which can exceed $1$ when $k \ge 2$ and make $q_{\eta, \eta} < 0$; row-stochasticity of $Q$ requires $\sum_{\eta(v)=1,\, \eta(w)=0} P^{(\eta)}(v, w) \le 1$ (satisfied automatically by the uniform distribution over the looped bipartite edge set $\Sigma'_{k, t}$ constructed in `montecarlo_AAG.tex:19–69`).
- **Lean counterexamples** (`ExclusionProcess.lean`):
  - `Papers.arxiv_2301_04367.not_exists_isLiteralOffDiagIndicator_of_two_le` (general $k \ge 2$) and `Papers.arxiv_2301_04367.not_exists_isLiteralOffDiagIndicator_figOneConfig` (on the Figure 1 $6$-vertex $3$-regular connected graph `figOneGraph` with connected complement at $k = 3$).
  - `Papers.arxiv_2301_04367.exists_rowStochastic_not_isStochasticMatrix_gepMatrix_figOne` (an explicit row-stochastic kernel family on `figOneGraph` at $k = 3$ for which `gepMatrix` has negative diagonal entries).
- **Amended Lean declarations** (`ExclusionProcess.lean`):
  - `Papers.arxiv_2301_04367.IsSingleParticleJump` (single-particle jump predicate with $\eta(u) = \mu(u)$ for $u \notin \{v, w\}$).
  - `Papers.arxiv_2301_04367.isStochasticMatrix_gepMatrix_iff` (exact nonnegativity and joint occupied-to-vacant sum characterization for `gepMatrix` to be stochastic) and `Papers.arxiv_2301_04367.isStochasticMatrix_gepLoopedMatrix` (stochasticity of the uniform looped bipartite GEP).

---

### 2. Appendix Theorem B.1 and Section 5: Token-Graph Vertex Connectivity and Cut Degree Lower Bound

- **Source location (`arXiv:2301.04367v1`)**: Appendix B, Theorem B.1 (`chapters_adjusted/montecarlo_appendix.tex:32–34`) and Section 5 (`chapters_adjusted/montecarlo_Proofs.tex:48, 58`).
- **Note**:
  1. Theorem B.1 states that for every connected simple graph $L$ on $\bar{n}$ vertices and every $k \in \{1, \dots, \bar{n} - 1\}$, the vertex connectivity of $\mathfrak{L}_k$ satisfies $\kappa(\mathfrak{L}_k) = \min_{\mathfrak{v} \in \mathfrak{V}_k} \mathrm{deg}_k(\mathfrak{v})$, with a minimum vertex cut given by the open neighborhood of a minimum-degree vertex $\mathfrak{v}_*$. Even when $L$ is $\bar{d}$-regular, connected, and has connected complement $L^c$, $\kappa(\mathfrak{L}_k)$ can be strictly smaller than $\min_{\mathfrak{v}} \mathrm{deg}_k(\mathfrak{v})$: for example, two $K_4$'s minus one edge each joined by a $2$-edge bridge (`counterexampleGraph8`, $\bar{n} = 8$, $\bar{d} = 3$) has $\mathfrak{L}_1 \cong L$ with $\kappa(\mathfrak{L}_1) = 2 < 3 = \min_{\mathfrak{v}} \mathrm{deg}_1(\mathfrak{v})$, and a $10$-vertex $3$-regular analog (`counterexampleGraph10`) has $\kappa(\mathfrak{L}_2) \le 3 < 4 = \min_{\mathfrak{v}} \mathrm{deg}_2(\mathfrak{v})$. Moreover, under Theorem B.1's stated hypotheses ($L$ connected simple), when $\mathfrak{v}_*$ is universal in $\mathfrak{L}_k$ (such as any vertex of $\mathfrak{L}_1(K_3) \cong K_3$), deleting its open neighborhood leaves a $1$-vertex graph rather than a disconnected graph.
  2. Line `58` of `montecarlo_Proofs.tex` asserts $\min_{\mathfrak{v} \in \mathfrak{V}_k} \mathrm{deg}_k(\mathfrak{v}) \ge \bar{d}$ on any $\bar{d}$-regular graph with $1 \le k \le \bar{n} - 1$. On `counterexampleGraph8` ($\bar{d} = 3$, $L$ and $L^c$ connected) at $k = 4$, the $4$-vertex half $\mathfrak{v} = \{0, 1, 2, 3\}$ crosses only the two bridge edges, so $\mathrm{deg}_4(\mathfrak{v}) = 2 < 3$. The bound $\mathrm{deg}_k(\mathfrak{v}) \ge \bar{d}$ holds whenever the edge connectivity satisfies $\lambda(L) \ge \bar{d}$.
- **Lean counterexamples** (`TokenGraphExamples.lean`):
  - `Papers.arxiv_2301_04367.vertexConnectivity_tokenGraph_counterexampleGraph8_one_lt_minDegree` ($\bar{n} = 8, \bar{d} = 3, k = 1$, $L$ and $L^c$ connected, $\kappa(\mathfrak{L}_1) = 2 < 3$).
  - `Papers.arxiv_2301_04367.vertexConnectivity_tokenGraph_counterexampleGraph10_two_lt_minDegree` ($\bar{n} = 10, \bar{d} = 3, k = 2$, $L$ and $L^c$ connected, $\kappa(\mathfrak{L}_2) \le 3 < 4$).
  - `Papers.arxiv_2301_04367.preconnected_induce_compl_neighborSet_top_one` (universal neighborhood complement on $\mathfrak{L}_1(K_3)$).
  - `Papers.arxiv_2301_04367.degree_tokenGraph_counterexampleGraph8_four` and `Papers.arxiv_2301_04367.minDegree_tokenGraph_counterexampleGraph8_four_lt` ($\bar{n} = 8, \bar{d} = 3, k = 4$, $L$ and $L^c$ connected, $\min_{\mathfrak{v}} \mathrm{deg}_4(\mathfrak{v}) < 3$).
- **Amended Lean declarations** (`TokenGraph.lean`):
  - `Papers.arxiv_2301_04367.vertexConnectivity_tokenGraph_le_minDegree` (universal upper bound $\kappa(\mathfrak{L}_k) \le \min_{\mathfrak{v}} \mathrm{deg}_k(\mathfrak{v})$ for $1 \le k < |V|$).
  - `Papers.arxiv_2301_04367.not_preconnected_induce_compl_neighborSet` (neighborhood cut disconnects whenever the vertex is not universal), `Papers.arxiv_2301_04367.vertexConnectivity_tokenGraph_one_eq_minDegree`, `Papers.arxiv_2301_04367.vertexConnectivity_tokenGraph_top_one`, and `Papers.arxiv_2301_04367.vertexConnectivity_tokenGraph_cycleGraph_one`.
  - `Papers.arxiv_2301_04367.degree_tokenGraph_ge_of_le_edgeConnectivity` ($\mathrm{deg}_k(\mathfrak{v}) \ge m$ for $1 \le k < |V|$ whenever $\lambda(L) \ge m$).

---

### 3. Theorem 3.2 (Case 1): Non-Lazy Pointwise Relative-Error Convergence Bound

- **Source location (`arXiv:2301.04367v1`)**: Section 3, Theorem 3.2 (`chapters_adjusted/montecarlo_RES.tex:15–22`) and Section 5 (`chapters_adjusted/montecarlo_Proofs.tex:36–95`).
- **Note**: In the non-lazy regime $\min_{\mathfrak{v} \in \mathfrak{V}_k} \mathrm{avg\,deg}_k(L_{\mathfrak{v}}) < \bar{d} - 1$, Theorem 3.2 claims that $|(p_{k; \mathfrak{v}, \mathfrak{w}}^{\mathrm{MC}})^{(t)} - \pi_k^{\mathrm{MC}}(\mathfrak{w})| / \pi_k^{\mathrm{MC}}(\mathfrak{w}) \le \varepsilon$ for all $\mathfrak{v}, \mathfrak{w} \in \mathfrak{V}_k$ once $t \ge 1 + \rho(\bar{n}, \bar{d}, k)(\log(4/\varepsilon) + \xi(\bar{n}, \bar{d}, k))$. In `montecarlo_Proofs.tex:75–86`, $\Phi_k(u)$ is written with the unnormalized edge-cut count $\partial(\bar{S}, \bar{S}^c)$ rather than the ergodic edge flow $Q(\bar{S}, \bar{S}^c) = \sum_{s \in \bar{S}, t \notin \bar{S}} \pi_k^{\mathrm{MC}}(s) P_k^{\mathrm{MC}}(s, t) = \partial(\bar{S}, \bar{S}^c) / (2|\mathfrak{E}_k| + k|\mathfrak{V}_k|)$, inflating the conductance lower bound by $2|\mathfrak{E}_k| + k|\mathfrak{V}_k|$ (and lines `48, 58` also invoke the unguarded bounds from Item 2). On $L = C_{27}^c$ ($\bar{n} = 27$, $\bar{d} = 24$, $k = 24$, $\varepsilon = 1/2$), both $L$ and $L^c = C_{27}$ are connected, $L$ is $24$-regular, $\min_{\mathfrak{v}} \mathrm{avg\,deg}_{24}(L_{\mathfrak{v}}) < 23$, and $1 + \rho(27, 24, 24)(\log 8 + \xi(27, 24, 24)) = 1 + \frac{169}{2304} \log 88200 < 2$, so $t = 2$ satisfies the hypothesis; however, $\mathfrak{v} = \{0, 1, 2\}^c$ and $\mathfrak{w} = \{3, 4, 5\}^c$ have $|\mathfrak{w} \setminus \mathfrak{v}| = 3$ and therefore $(P_{24}^{\mathrm{MC}})^2(\mathfrak{v}, \mathfrak{w}) = 0$, giving relative error $1 > 1/2$.
- **Lean counterexample** (`ConvergenceSpeed.lean`):
  - `Papers.arxiv_2301_04367.not_literal_convergence_speed_case_one` (on $L = C_{27}^c$, $\bar{n} = 27, \bar{d} = 24, k = 24, \varepsilon = 1/2, t = 2$).
- **Amended Lean declarations** (`ConvergenceSpeed.lean`):
  - `Papers.arxiv_2301_04367.edgeIsoperimetric_div_maxDegree_add_le_matrixConductance` (properly normalized conductance lower bound $h_E(\mathfrak{L}_k) / (\Delta(\mathfrak{L}_k) + k) \le \Phi_*(P_k^{\mathrm{MC}}, \pi_k^{\mathrm{MC}})$).
  - `Papers.arxiv_2301_04367.sq_div_mul_sq_matrixConductance_le_absSpectralGap` and `Papers.arxiv_2301_04367.relaxationTime_le_repairedNonlazyRate`.
  - `Papers.arxiv_2301_04367.convergence_speed_relaxationTime_repaired` and `Papers.arxiv_2301_04367.convergence_speed_nonlazy_repaired` (with intended-domain witness `Papers.arxiv_2301_04367.figOneGraph_nonlazy_domain_witness`).

---

### 4. Theorem 3.2 (Case 2): Lazy Total-Variation Mixing-Time Bound

- **Source location (`arXiv:2301.04367v1`)**: Section 3, Theorem 3.2 (`chapters_adjusted/montecarlo_RES.tex:23–26`).
- **Note**: In the lazy regime $\min_{\mathfrak{v} \in \mathfrak{V}_k} \mathrm{avg\,deg}_k(L_{\mathfrak{v}}) \ge \bar{d} - 1$, equation (3.3) bounds the $\varepsilon$-mixing time by $C \log_2(\varepsilon^{-1}) (\xi(\bar{n}, \bar{d}, k) - (\bar{n} - 1)^2 / \bar{d}^4)$ for some $C > 0$. The factor $\xi(\bar{n}, \bar{d}, k) - (\bar{n} - 1)^2 / \bar{d}^4$ can be strictly negative in the lazy regime: for $L = C_{10}$ ($\bar{n} = 10$, $\bar{d} = 2$, $k = 9$, $\varepsilon = 1/4$), both $L$ and $L^c$ are connected, $L$ is $2$-regular, and every $9$-vertex induced subgraph is a $9$-vertex path of average degree $16/9 \ge 1 = \bar{d} - 1$, yet $\xi(10, 2, 9) - 9^2 / 2^4 = \log 55 - 81/16 < 0$. For every $C > 0$ the stated right-hand side is strictly negative, whereas $\tau_{\mathrm{mix}}(1/4) \ge 0$.
- **Lean counterexample** (`ConvergenceSpeed.lean`):
  - `Papers.arxiv_2301_04367.not_literal_mixingTime_case_two` (on $L = C_{10}$, $\bar{n} = 10, \bar{d} = 2, k = 9, \varepsilon = 1/4$, giving a counterexample to the inequality for all $C > 0$).
- **Amended Lean declarations** (`ConvergenceSpeed.lean`):
  - `Papers.arxiv_2301_04367.mixingTime_lazy_repaired` ($\tau_{\mathrm{mix}}(\varepsilon) \le \frac{2(\Delta(\mathfrak{L}_k) + k)^2}{h_E(\mathfrak{L}_k)^2} (\log(\varepsilon^{-1}) + \xi(|V|, d, k))$ for $0 < \varepsilon \le 1$).
  - `Papers.arxiv_2301_04367.mixingTime_lazy_logb_repaired` ($\tau_{\mathrm{mix}}(\varepsilon) \le \frac{4(\Delta(\mathfrak{L}_k) + k)^2}{h_E(\mathfrak{L}_k)^2} \log_2(\varepsilon^{-1}) \xi(|V|, d, k)$ for $0 < \varepsilon \le 1/2$, with intended-domain witness `Papers.arxiv_2301_04367.cycleGraph_five_lazy_domain_witness`).

---

### 5. Section 6 Outlook: Complement Connectedness of the Glued-Cliques Example at $k = 1$

- **Source location (`arXiv:2301.04367v1`)**: Section 6 (`chapters_adjusted/montecarlo_Outlook.tex:2`).
- **Note**: For $k < \lfloor \bar{n} / 2 \rfloor$, Section 6 forms a non-regular graph $L$ on $\bar{n}$ vertices by joining two disjoint complete graphs $K_k$ and $K_{\bar{n} - k}$ via a single bridge edge and states that $L^c$ is connected ("being the complete bipartite graph minus one edge"). When $k = 1$ and $\bar{n} \ge 4$ (so $1 < \lfloor \bar{n} / 2 \rfloor$), $K_1$ has a single vertex, so the bridge endpoint inside $K_{\bar{n} - 1}$ is adjacent in $L$ to every other vertex of $L$ and is therefore isolated in $L^c$. When $k \ge 2$ and $2k + 1 \le \bar{n}$, no vertex is universal in $L$ and $L^c$ is connected as stated.
- **Lean counterexample** (`TokenGraphExamples.lean`):
  - `Papers.arxiv_2301_04367.not_connected_compl_outlookGluedGraph_one` (disconnectedness of $L^c$ at $k = 1$ for $\bar{n} \ge 2$).
- **Amended Lean declarations** (`TokenGraphExamples.lean`):
  - `Papers.arxiv_2301_04367.connected_compl_outlookGluedGraph` (connectedness of $L^c$ for $2 \le k$ and $2k + 1 \le \bar{n}$), together with `Papers.arxiv_2301_04367.not_exists_isRegularOfDegree_outlookGluedGraph`, `Papers.arxiv_2301_04367.isDensestKSubgraph_outlookLeftSet`, `Papers.arxiv_2301_04367.isDensestKSubgraph_outlookRightSet`, and `Papers.arxiv_2301_04367.degree_tokenGraph_outlookLeftSet_lt_outlookRightSet`.

## Source & Attribution

- **Title**: *An MCMC sampling of densest $k$-sub-graphs of regular graphs with connected complement graph*
- **Author(s)**: Jens Walter Fischer
- **Copyright**: Copyright © 2023 Jens Walter Fischer (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.04367 (`arXiv:2301.04367v1`, `arXiv:2301.04367`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Mathematical Scope

This formalization covers all sections and appendices of `arXiv:2301.04367v1` in `namespace Papers.arxiv_2301_04367` on Mathlib's `SimpleGraph`, `Finset`, and matrix Markov-chain foundations, with zero custom axioms or external megatheorems:

1. **Token graphs and vertex-induced subgraph density** (Sections 1, 2, 4, 5, and Appendix B): vertex-induced subgraph density $\rho(\mathfrak{v}) = |E_{\mathfrak{v}}| / |\mathfrak{v}|$, densest and least dense $k$-subgraphs, complement duality between $L$ and $L^c$, the $k$-token graph $\mathfrak{L}_k$ (with isomorphisms $\mathfrak{L}_1(L) \cong L$, $\mathfrak{L}_k(K_{\bar{n}}) \cong J(\bar{n}, k)$, and $\mathfrak{L}_k(L) \cong \mathfrak{L}_{\bar{n}-k}(L)$), cut-edge degree identities, connectedness of $\mathfrak{L}_k$ when $L$ is connected, edge-set cardinality formulas, average-degree quotients, and vertex-connectivity bounds.
2. **Generalized exclusion processes and looped bipartite Markov chains** (Sections 2, 3, and 5): configuration space $\mathcal{S}_k = \{\eta \in \{0, 1\}^V \mid |\eta| = k\}$, single-particle jump matrices $Q$, the looped bipartite transition graph $B'_t$ of size $\mathrm{deg}_k(\mathfrak{v}) + k$ (including the $6$-vertex $3$-regular Figure 1 graph), equivariance between the GEP transition matrix and the token-graph Markov kernel $P_k^{\mathrm{MC}}$, irreducibility, aperiodicity, primitivity, reversibility, uniqueness of the stationary law $\pi_k^{\mathrm{MC}}(\mathfrak{v}) = \frac{\mathrm{deg}_k(\mathfrak{v}) + k}{2|\mathfrak{E}_k| + k\binom{\bar{n}}{k}}$, and total-variation convergence.
3. **Complement-graph MCMC sampling and classical exclusion comparison** (Section 4 and Appendix A): monotone alignment between $\pi_k^{\mathrm{MC}}$ on $L^c$ and induced subgraph density on $L$, local neighborhood bound $|\Sigma'_{k,t}| \le \bar{d} k + k$, post-burn-in MCMC empirical multiset convergence for Algorithm 1, and symmetry/uniform stationarity of the classical exclusion process on $B_t$ of constant size $\bar{d} k$ (Figure 2).
4. **Lazy phase transition, conductance, convergence speed, and examples** (Sections 3, 5, 6, and Appendix B): the exact laziness threshold $\min_{\mathfrak{v}} \mathrm{avg\,deg}_k(L_{\mathfrak{v}}) \ge \bar{d} - 1$, unconditional stationary log-inverse bound $\log(\pi_k^{\mathrm{MC}}(\mathfrak{w})^{-1}) \le \xi(\bar{n}, \bar{d}, k)$, Mohar edge/vertex-connectivity lower bounds on $h_E(\mathfrak{L}_k)$, properly normalized conductance and spectral-gap bounds, repaired non-lazy pointwise relative-error and lazy total-variation mixing-time bounds (with standing-assumption-compliant counterexamples to the literal inequalities and concrete domain witnesses), finite $3$-regular connectivity counterexamples, and the Section 6 glued-cliques non-regular example.

Statement discrepancies in `arXiv:2301.04367v1` (together with compiling counterexamples and amended theorems) are documented in `## Formalization Notes`.

---

## Module Structure & Section Mapping

| Module | Source Coverage | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2301_04367/` | Umbrella re-export | Re-exports all five modules under `Papers.arxiv_2301_04367` |
| `Papers/arxiv_2301_04367/TokenGraph.lean` | Sections 1, 2, 4, 5 & Appendix B (`montecarlo_PIDS.tex`, `montecarlo_AAG.tex`, `montecarlo_ALG.tex`, `montecarlo_Proofs.tex`, `montecarlo_appendix.tex:31–50`) | `subgraphDensity`, `IsDensestKSubgraph`, `tokenGraph`, `tokenGraphTopIsoJohnson`, `degree_tokenGraph_eq_real`, `connected_tokenGraph`, `card_edgeFinset_tokenGraph_real`, `avgDegree_tokenGraph_div`, `vertexConnectivity_tokenGraph_le_minDegree` |
| `Papers/arxiv_2301_04367/ExclusionProcess.lean` | Sections 2, 3 & 5 (`montecarlo_AAG.tex`, `montecarlo_RES.tex:1–8`, `montecarlo_Proofs.tex:1–11`, Figure 1) | `ParticleConfig`, `IsSingleParticleJump`, `gepMatrix`, `loopedBipartiteEdges`, `gepLoopedMatrix`, `figOneGraph`, `tokenChainMatrix`, `reindex_gepLoopedMatrix_eq_tokenChainMatrix`, `tokenStationaryDist`, `tokenChain_ergodic_reversible_stationary` |
| `Papers/arxiv_2301_04367/SamplingAndClassical.lean` | Sections 1, 3, 4 & Appendix A (`montecarlo_ALG.tex`, `montecarlo_appendix.tex:1–30`, Algorithm 1 & Figure 2) | `tokenChainMatrix_eq_tokenGraph_piecewise`, `tokenStationaryDist_eq_degree_div_edges`, `tokenStationaryDist_compl_lt_iff_subgraphDensity_lt`, `forall_tokenStationaryDist_compl_le_iff_isDensestKSubgraph`, `mcmcEmpiricalLaw`, `tendsto_mcmcEmpiricalLaw_compl`, `classicalTokenMatrix`, `eq_uniformTokenDist_of_isStationaryMeasure_classicalTokenMatrix` |
| `Papers/arxiv_2301_04367/ConvergenceSpeed.lean` | Sections 3 & 5 (`montecarlo_RES.tex:9–29`, `montecarlo_Proofs.tex:12–97`) | `paperRho`, `paperXi`, `isLazy_tokenChainMatrix_iff`, `holdingLowerBound_le_tokenChainMatrix_self`, `log_inv_tokenStationaryDist_le_paperXi`, `edgeIsoperimetric_div_maxDegree_add_le_matrixConductance`, `convergence_speed_nonlazy_repaired`, `mixingTime_lazy_repaired`, `mixingTime_lazy_logb_repaired`, `not_literal_convergence_speed_case_one`, `not_literal_mixingTime_case_two` |
| `Papers/arxiv_2301_04367/TokenGraphExamples.lean` | Sections 5, 6 & Appendix B (`montecarlo_Outlook.tex`, `montecarlo_appendix.tex:32–34`) | `counterexampleGraph8`, `vertexConnectivity_tokenGraph_counterexampleGraph8_one_lt_minDegree`, `counterexampleGraph10`, `vertexConnectivity_tokenGraph_counterexampleGraph10_two_lt_minDegree`, `outlookGluedGraph`, `connected_compl_outlookGluedGraph`, `degree_tokenGraph_outlookLeftSet_lt_outlookRightSet` |

---

## Verification

From the repository root, build and verify the umbrella target and its axiom footprint with:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2301_04367
lake exe axioms --module Papers.arxiv_2301_04367
```
