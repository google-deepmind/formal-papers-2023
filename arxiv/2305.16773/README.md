# Formalization of `arXiv:2305.16773v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Geometric and spectral analysis on weighted digraphs*
- **Author(s)**: Fernando Lledó, Ignacio Sevillano
- **Copyright**: Copyright © 2023 Fernando Lledó, Ignacio Sevillano (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.16773 (`arXiv:2305.16773v2`); DOI: https://doi.org/10.1016/j.laa.2024.01.016; Linear Algebra and its Applications 687 (2024) 252-280
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory formalizes Fernando Lledó and Ignacio Sevillano, *Geometric and spectral analysis on
weighted digraphs* (`arXiv:2305.16773v2`), covering all definitions, propositions, lemmas,
theorems, corollaries, remarks, and concrete examples in Sections 2–4 under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorem axioms or conjecture
hypotheses.

All declarations live inside `namespace Papers.arxiv_2305_16773` and are built on canonical
carriers:

- `DirectedMultigraph V A` (`PaperLib.Combinatorics.MatrixTree.Directed`) for finite
  multidigraphs $G = (V, A, \partial)$ allowing loops and parallel arcs;
- `Digraph V`, `Digraph.SCC`, `Digraph.IsAcyclic`, `Digraph.IsUnilateral`, and `Digraph.SCC.IsSink`
  (`PaperLib.Combinatorics.Digraph.*`) for reachability, strongly connected components, and
  acyclicity;
- `InnerProductSpace ℂ`, `OrthonormalBasis`, `LinearMap.adjoint`, `Submodule.orthogonal`,
  `Matrix.BlockTriangular.charpoly`, and `Module.End.IsSimpleEigenvalue` (`Mathlib` and
  `PaperLib.LinearAlgebra.Eigenspace.Defective`).

Minor repairable discrepancies in the source text (`arXiv:2305.16773v2`) are documented collegially
with compiling counterexamples and sharp repairs under `## Formalization Notes` below.

## Module Map

| Module | Contents |
|---|---|
| `Papers/arxiv_2305_16773/` | Root module re-exporting all 10 leaf modules. |
| `Papers/arxiv_2305_16773/Defs.lean` | `WeightedDigraph`, incidence subsets, measures, relative weights $\mathrm{rel}^\pm$, weighted Hilbert spaces $\ell_2(X, m)$, and canonical orthonormal basis $\delta_x$. |
| `Papers/arxiv_2305_16773/Operators.lean` | Evaluation maps $d^\pm$, discrete gradient $d = d^+ + d^-$, adjoints $(d^\pm)^*, d^*$, degree/adjacency/Laplacian operators $\mathcal{D}^\pm, \mathcal{A}^\pm, \mathcal{L}^\pm, \mathcal{L}$, Proposition 2.10, Corollary 2.11, and Remark 2.12 matrix formulas. |
| `Papers/arxiv_2305_16773/Connectivity.lean` | Directed paths, reachability preorder $\rightsquigarrow$, chains and maximal chains, sources, sinks, stream, directed components, Propositions 3.3, 3.6, 3.8, 3.11, and Remark 3.10. |
| `Papers/arxiv_2305_16773/Compression.lean` | Operator compressions, block-triangular structure of $\mathcal{L}^\pm$, Proposition 3.14, and Proposition 3.16 (unconditional complement factorization and disjoint-source/sink form, both as spectra and as eigenvalue multisets). |
| `Papers/arxiv_2305_16773/ZeroSpectrum.lean` | Lemma 3.18, Theorem 3.19 (algebraic and geometric multiplicity of $0$ in $\mathcal{L}^+/\mathcal{L}^-$ equals the number of sources/sinks), and Corollary 3.20. |
| `Papers/arxiv_2305_16773/AcyclicSpectrum.lean` | Proposition 3.22 (topological vertex ordering, lower/upper triangular $\mathcal{L}^\pm$, $\sigma(\mathcal{L}^\pm) \subset [0, \infty)$, and $\sigma(\mathcal{L}^\pm) \subset \mathbb{N}_0$ for combinatorial weights). |
| `Papers/arxiv_2305_16773/Flows.lean` | Circulations $\mathcal{C} = \ker d^* = \mathrm{ran}(d)^\perp$, Dirichlet $(V_0, V_1)$-flows $\mathcal{C}_{V_0, V_1} = \ker d_0^* = \mathrm{ran}(d_0)^\perp$, cut capacity $\operatorname{cap}(K^+) = \langle \mathbf{1}_X, \mathcal{L}^- \mathbf{1}_X \rangle$, flow value $\operatorname{val}(\eta) = -\langle d\mathbf{1}_X, \eta/c \rangle$, and weak max-flow/min-cut inequality. |
| `Papers/arxiv_2305_16773/ExamplesGraph.lean` | Concrete verifications of Examples 2.2, 2.13, 3.4, 3.7, and 3.12. |
| `Papers/arxiv_2305_16773/ExamplesSpectral.lean` | Concrete spectral and compression verifications of Examples 3.17 ($G_1, G_2$) and 3.21. |
| `Papers/arxiv_2305_16773/ExamplesFlowErrata.lean` | Section 4 transportation-network example, non-degenerate witnesses, and compiling source-discrepancy counterexamples. |

## Paper-to-Lean Correspondence

| Paper item (`main.tex`) | Lean declaration (`Papers.arxiv_2305_16773.*`) | Module |
|---|---|---|
| Def. 2.1 (`def:disc_graphs`, L867) | `WeightedDigraph`, `inArcs`, `outArcs`, `deg`, `inNeighbors`, `outNeighbors`, `neighbors` | `Defs.lean` |
| Ex. 2.2 (`exa:graphs_1`, L902) | `graphs1Exa`, `graphs1Exa_indeg`, `graphs1Exa_outdeg`, `graphs1Exa_neighbors` | `ExamplesGraph.lean` |
| Def. 2.3 & Ex. 2.4 (`def:weight_func`, L926–944) | `WeightedDigraph`, `ofCombinatorial`, `relIn`, `relOut`, `relTotal` | `Defs.lean` |
| Def. 2.5 (`def:hil_spaces`, L954) | `WeightedL2`, `WeightedDigraph.vertexSpace`, `arcSpace`, `WeightedL2.onb` | `Defs.lean` |
| Def. 2.6 (`def:eva_der`, L970) | `dIn`, `dOut`, `dGrad`, `dGrad_adjoint_eq_add` | `Operators.lean` |
| Ex. 2.7, Def. 2.8–2.9 (`ex:deg_op_comb`, `def:adj_op`, `def:lap_op`, L999–1029) | `degInOp`, `degOutOp`, `degOp`, `adjInOp`, `adjOutOp`, `adjOp`, `lapIn`, `lapOut`, `lapTotal` | `Operators.lean` |
| Prop. 2.10 (`prop:lap_d_exp`, L1036) | `prop_lapIn_exp`, `prop_lapIn_exp_rel`, `prop_lapOut_exp`, `prop_lapOut_exp_rel` | `Operators.lean` |
| Cor. 2.11 (`cor:lap_exp`, L1066) | `prop_lapTotal_exp`, `prop_lapTotal_exp_rel`, `lapIn_eq_lapOut_of_symmetric_involution` | `Operators.lean` |
| Rem. 2.12 (`rem:ONB`, L1077) | `incidenceMatrix`, `adjInMatrix`, `adjOutMatrix`, `lapInMatrix`, `lapOutMatrix` | `Operators.lean` |
| Ex. 2.13 (`exa:w_digrph`, L1142) | `wDigrphExa`, `wDigrphExa_lapInMatrix`, `wDigrphExa_lapOutMatrix`, `wDigrphExa_lapOut_charpoly` | `ExamplesGraph.lean` |
| Def. 3.1–3.2 (`def:dir_path`, `def:prechains`, L1231–1244) | `Reaches`, `DirectedPath`, `IsDConnected`, `IsStronglyConnected`, `IsChain`, `IsMaximalChain` | `Connectivity.lean` |
| Prop. 3.3 (`prop:d_con_one_mp`, L1249) | `WeightedDigraph.isDConnected_iff_unique_maximal_chain` | `Connectivity.lean` |
| Ex. 3.4 (`exa:chains`, L1257) | `chainsExa`, `chainsExa_sources`, `chainsExa_sinks`, `chainsExa_maximalChains`, `chainsExa_isMaximalChain_iff` | `ExamplesGraph.lean` |
| Def. 3.5 (`def:sink_source`, L1295) | `IsSourceSCC`, `IsSinkSCC`, `sourceUnion`, `sinkUnion`, `stream` | `Connectivity.lean` |
| Prop. 3.6 (`prop:ss_mp`, L1302) | `isDConnected_induce_of_isMaximalChain`, `existsUnique_source_induce_of_isMaximalChain`, `existsUnique_sink_induce_of_isMaximalChain` | `Connectivity.lean` |
| Ex. 3.7 (`exa:sss`, L1317) | `directedPathGraph_*`, `directedCycleGraph_*`, `sssEightExa_*` | `ExamplesGraph.lean` |
| Prop. 3.8 (`prop:ss_existence`, L1399) | `WeightedDigraph.exists_connected_source_sink` | `Connectivity.lean` |
| Def. 3.9 & Rem. 3.10 (`def:dir_comp`, `rem:dir_com`, L1407–1423) | `dirComponentVerts`, `dirComponentWalkVerts`, `iUnion_dirComponentWalkVerts`, `vertex_partition_source_sink_stream`, `unique_dirComponentVerts_iff` | `Connectivity.lean` |
| Prop. 3.11 & Ex. 3.12 (`prop:d-connected`, `exa:counter_exa_1s1f`, L1425–1451) | `IsDConnected.unique_source_and_sink`, `IsDConnected.unique_dirComponentVerts`, `diamondExa_unique_source_sink_dirComponent_not_isDConnected` | `Connectivity.lean`, `ExamplesGraph.lean` |
| Def. 3.13 & Prop. 3.14 (`def:compression`, `prop:compression_on_SF`, L1456–1488) | `WeightedL2.compress`, `IsSourceSCC.compress_lapIn_eq_induce`, `IsSinkSCC.compress_lapOut_eq_induce`, `compress_adjInOp_eq_induce`, `compress_adjOutOp_eq_induce` | `Compression.lean` |
| Prop. 3.16 (`prop:spec_par`, L1492) | `charpoly_lapIn_eq_compress_mul_prod_sources`, `charpoly_lapOut_eq_compress_mul_prod_sinks`, `prop_spec_par_lapIn`, `prop_spec_par_lapOut`, `prop_spec_par_roots_lapIn`, `prop_spec_par_roots_lapOut` | `Compression.lean` |
| Ex. 3.17 (`exa:spec_par`, L1529) | `specParG1_*`, `specParG1_compress_spectrum`, `specParG2_*`, `specParG2_compress_spectrum`, `specParG2_spectrum_lapOut` | `ExamplesSpectral.lean` |
| Lem. 3.18 (`lem:phi_in_ker`, L1635) | `const_on_source_of_mem_ker_lapIn`, `const_on_sink_of_mem_ker_lapOut`, `lem_phi_in_ker_max_lapIn`, `lem_phi_in_ker_max_lapOut` | `ZeroSpectrum.lean` |
| Thm. 3.19 (`theo:zero_io_lap`, L1681) | `charpoly_rootMultiplicity_zero_lapIn`, `charpoly_rootMultiplicity_zero_lapOut`, `finrank_ker_lapIn`, `finrank_ker_lapOut`, `not_isDefectiveEigenvalue_zero_lapIn`, `not_isDefectiveEigenvalue_zero_lapOut` | `ZeroSpectrum.lean` |
| Cor. 3.20 (L1743) | `unique_dirComponentVerts_iff_isSimpleEigenvalue_zero`, `IsDConnected.isSimpleEigenvalue_zero_lapIn_and_lapOut` | `ZeroSpectrum.lean` |
| Ex. 3.21 (`exa:ef_l_d_est`, L1750) | `efEstExa_*` | `ExamplesSpectral.lean` |
| Prop. 3.22 (L1807) | `roots_charpoly_lapIn_of_isAcyclic`, `roots_charpoly_lapOut_of_isAcyclic`, `spectrum_lapIn_subset_nonneg_of_isAcyclic`, `spectrum_lapOut_subset_nonneg_of_isAcyclic`, `spectrum_lapIn_ofCombinatorial_subset_nat_of_isAcyclic`, `spectrum_lapOut_ofCombinatorial_subset_nat_of_isAcyclic` | `AcyclicSpectrum.lean` |
| Sec. 4 circulations & flows (`sec:flows`, L1879–1922) | `IsCirculation`, `circulations_eq_orthogonal_range_dGrad`, `IsFlow`, `flows_eq_orthogonal_range_dDirichlet` | `Flows.lean` |
| Sec. 4 (i)–(ii) cut capacity & flow value (L1932–1955) | `cutCapOut_eq_inner_lapOut`, `cutCapIn_eq_inner_lapIn`, `netFlowOut_eq_neg_inner_dGrad`, `netFlowOut_re_le_cutCapOut_of_isFeasibleFlow` | `Flows.lean` |
| Sec. 4 example (`fig:exa:flow`, L1961–2035) | `flowExa_incidenceMatrix`, `flowExa_flows_basis`, `flowExa_cut_and_value` | `ExamplesFlowErrata.lean` |

## Formalization Notes

All discrepancies noted below between the compiled source `main.tex`
(`arXiv:2305.16773v2`) and the formalized results are repairable, so every theorem, proposition,
lemma, corollary, and example in Sections 2–4 is proved in full under standard Lean axioms:

1. **Proposition 3.16 (`prop:spec_par`, `main.tex:1492–1499`, `arXiv:2305.16773v2`) — coincident source and sink:**
   The statement writes $\sigma(\mathcal{L}_G^+) = \bigcup_{i=1}^f \sigma(\mathcal{L}_{F_i}^+) \cup \sigma(\mathcal{L}_{T \sqcup S}^+)$ (where $\sigma$ counts algebraic multiplicities, `main.tex:848`) without excluding $F_i = S_j$. Whenever a strongly connected component is both a source and a sink, $F$ and $T \cup S$ overlap and the multiset union double-counts its eigenvalues (witnessed on the directed 3-cycle in `Papers.arxiv_2305_16773.prop_spec_par_counterexample_of_coincident_source_sink`, where the summed root multiset has cardinality $6 \neq 3$). The proof at `main.tex:1501` explicitly restricts to non-coincident sources and sinks. We formalize both the unconditional complement factorizations on $V \setminus F$ and $V \setminus S$ (`WeightedDigraph.charpoly_lapIn_eq_compress_mul_prod_sources`, `WeightedDigraph.roots_charpoly_lapIn_eq_compress_add_sum_sources`, and `lapOut` duals in `Compression.lean`) and the exact paper identities under `F ≠ S` disjointness (`WeightedDigraph.prop_spec_par_lapIn`, `WeightedDigraph.prop_spec_par_lapOut`, `WeightedDigraph.prop_spec_par_roots_lapIn`, `WeightedDigraph.prop_spec_par_roots_lapOut`).

2. **Section 4 (`sec:flows`), item (ii) (`main.tex:1947`, `arXiv:2305.16773v2`) — incoming arcs at the source:**
   The text defines $\operatorname{val}(\eta)$ as the net flow out of the source $x$ (`main.tex:1943–1944`), but displays $\sum_{a \in A_x^-} \eta(a) = \sum_{a \in K^+} \eta(a) - \sum_{a \in K^-} \eta(a) = -\langle d\mathbf{1}_X, \eta/c \rangle_{\ell_2(A, c)}$ without subtracting $\sum_{a \in A_x^+} \eta(a)$. On networks where $x$ carries a self-loop (`Papers.arxiv_2305_16773.flow_val_counterexample_of_selfLoop`) or a nonzero incoming arc (`Papers.arxiv_2305_16773.flow_val_counterexample_of_inArc`), $\sum_{a \in A_x^-} \eta(a) = 2 \neq 1 = -\langle d\mathbf{1}_X, \eta/c \rangle$. Using `Papers.arxiv_2305_16773.netFlowOut` (outgoing minus incoming sum) makes the entire equality chain unconditional (`netFlowOut_eq_cut_sub`, `netFlowOut_eq_neg_inner_dGrad_adjoint`, `netFlowOut_eq_neg_inner_dGrad` in `Flows.lean`), and the outgoing-only formula holds under `G.inEdges x = ∅` or `∑ a ∈ G.inEdges x, η a = 0` (`sum_outEdges_eq_neg_inner_dGrad_of_inEdges_empty`, `sum_outEdges_eq_neg_inner_dGrad_of_sum_inEdges_eq_zero`).

3. **Abstract (`main.tex:763`) and Introduction (`main.tex:831`, `arXiv:2305.16773v2`) — `0 ∈ σ(L±)`:**
   Both passages state that for an acyclic digraph with combinatorial weights the spectrum lies in the set of "non-zero integers", whereas Proposition 3.22 (`main.tex:1808–1809`) proves $\sigma(\mathcal{L}^\pm) \subset \mathbb{N}_0$. For any nonempty finite digraph, constant functions lie in $\ker \mathcal{L}^\pm$ so $0 \in \sigma(\mathcal{L}^\pm)$ (`Papers.arxiv_2305_16773.WeightedDigraph.not_spectrum_lapIn_ofCombinatorial_subset_nonzero_int`, `Papers.arxiv_2305_16773.WeightedDigraph.not_spectrum_lapOut_ofCombinatorial_subset_nonzero_int`, and `Papers.arxiv_2305_16773.zero_mem_spectrum_ofCombinatorial_acyclic`). Proposition 3.22 holds as stated with $\mathbb{N}_0$ (`WeightedDigraph.spectrum_lapIn_ofCombinatorial_subset_nat_of_isAcyclic`, `WeightedDigraph.spectrum_lapOut_ofCombinatorial_subset_nat_of_isAcyclic`).

4. **Remark 3.10 (`rem:dir_com`) (i) (`main.tex:1414–1415`, `arXiv:2305.16773v2`) — simple directed paths vs. walks:**
   Definition 3.9 (`def:dir_comp`, `main.tex:1407–1409`) defines directed components via directed paths from $F$ to $S$, where Definition 3.1 (`def:dir_path`, `main.tex:1231–1235`) requires pairwise distinct vertices, and Remark 3.10 (`rem:dir_com`) (i) asserts $G = \bigcup_j \vec{G}_j'$. With vertex-simple paths, an interior cycle vertex need not lie on any simple path from $F$ to $S$ (`Papers.arxiv_2305_16773.WeightedDigraph.exists_not_covered_by_simple_dirComponentVerts` in `Connectivity.lean`). Replacing simple paths by directed walks (`WeightedDigraph.dirComponentWalkVerts`) yields full vertex and arc covering (`iUnion_dirComponentWalkVerts`, `exists_dirComponentWalkVerts_of_arc`), while Remark 3.10 (`rem:dir_com`) (iii) and Proposition 3.11 (`prop:d-connected`) hold for `dirComponentVerts` directly (`unique_dirComponentVerts_iff`, `IsDConnected.unique_dirComponentVerts`).

5. **Displayed matrix, spectrum, and set-notation discrepancies in examples and definitions (`arXiv:2305.16773v2`):**
   - Example 2.13 (`exa:w_digrph`, `main.tex:1170–1185`) and Section 3 (`main.tex:1224`): On `wDigrphExa`, the $(1,1)$-entry of $\mathcal{L}^+$ is $3$ rather than $2$ (`wDigrphExa_lapInMatrix_zero_zero`), the $(1,1)$-entry of $\mathcal{L}^-$ is $2$ rather than $1$, row 2 of $\mathcal{L}^-$ is $(-\frac{3}{\sqrt{2}}, 6, -\frac{4}{\sqrt{6}}, -\frac{5}{\sqrt{8}})$ rather than $(-\frac{\sqrt{3}}{\sqrt{2}}, \frac{3}{2}, -\frac{\sqrt{4}}{\sqrt{6}}, -\frac{\sqrt{5}}{\sqrt{8}})$ (`wDigrphExa_lapOutMatrix_entries`, matching the paper's displayed $\mathcal{L} = \mathcal{L}^+ + \mathcal{L}^-$ at `main.tex:1195–1201`), and the characteristic polynomial of $\mathcal{L}^-$ is $X^2(X^2 - 8X + 9)$ so $-0.5 \notin \sigma(\mathcal{L}^-)$ and $3 \notin \sigma(\mathcal{L}^-)$ (`wDigrphExa_lapOut_charpoly`, `wDigrphExa_neg_half_not_mem_spectrum_lapOut`, `wDigrphExa_three_not_mem_spectrum_lapOut`).
   - Example 3.17 (`exa:spec_par`) (2) (`main.tex:1620–1621`): $\sigma(\mathcal{L}_{G_2}^-)$ lists $0$ once rather than twice; its algebraic multiplicity is $2$, matching the two sinks (`specParG2_charpoly_lapOut`, `specParG2_rootMultiplicity_zero_lapOut`).
   - Example 3.21 (`exa:ef_l_d_est`, `main.tex:1797`): $\sigma(\mathcal{L}^+)$ lists $-1$ instead of a second $1$; its exact characteristic polynomial is $X(X - 1)^2(X^2 - 3X + 1)^2$, so $-1 \notin \sigma(\mathcal{L}^+)$ and $1$ has multiplicity $2$ (`efEstExa_charpoly_lapIn`, `efEstExa_spectrum_and_multiplicities`).
   - Figure `fig:exa:flow:mat` (`main.tex:1990–2001`): Under Remark 2.12 (`rem:ONB`)'s sign convention $(d\varphi)(a) = \varphi(\partial_+ a) - \varphi(\partial_- a)$, the displayed matrix $\mathcal{B}^*$ equals $-\mathcal{B}^{\mathsf{T}}$ (`flowExa_incidenceMatrix`), leaving $\ker d_0^*$ unchanged.
   - Definition 2.1 (`def:disc_graphs`, `main.tex:888`): Prints $N_v := \{u \in V \mid A(u, v) \subset A\}$ instead of $A(u, v) \neq \varnothing$; formalized with nonempty `arcsBetween` (`WeightedDigraph.neighbors` in `Defs.lean`).
