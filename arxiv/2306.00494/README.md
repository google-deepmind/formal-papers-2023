# Graph Decomposition Techniques for Solving Combinatorial Optimization Problems with Variational Quantum Algorithms

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Moises Ponce, Rebekah Herrman, Phillip C. Lotshaw, Sarah Powers, George Siopsis, Travis Humble, and James Ostrowski, *Graph decomposition techniques for solving combinatorial optimization problems with variational quantum algorithms* (`arXiv:2306.00494v1`, 2023), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record mathematical statement discrepancies identified while formalizing Moises Ponce, Rebekah Herrman, Phillip C. Lotshaw, Sarah Powers, George Siopsis, Travis Humble, and James Ostrowski, *Graph decomposition techniques for solving combinatorial optimization problems with variational quantum algorithms* (`arXiv:2306.00494v1`, `Main.tex`).

### 1. Cross-Term Factor of $2$ in Ordered-Pair QUBO Cut Decoupling (`Main.tex`, Eq. (3), lines 371 and 426–432)

- **Source location**: Section III, Equation (`\eqref{eq:qubo}`, line 371) and Equation (`\eqref{eq:decomp}`, lines 426–432) of `Main.tex` (`arXiv:2306.00494v1`).
- **Note**: Equation (`\eqref{eq:qubo}`) sums quadratic terms over all ordered pairs $i \neq j$, counting each undirected edge $\{i, j\}$ twice (`J_{ij} z_i z_j + J_{ji} z_j z_i` with symmetric `J`), whereas line 431 defines the shifted vertex weights $\overline{J}_{ii} = J_{ii} + \sum_{j \in F_1} J_{ij}$ without a factor of $2$ on the cross-sum between $V_l$ and $F_1$. Under the ordered-pair objective (`orderedQuboObj`), fixing $z_j = 1$ for $j \in F_1$ contributes $2 J_{ij} z_i$ per neighbor $j \in F_1$. Under the single-sum undirected-edge objective (`edgeQuboObj`, matching Eq. (`\eqref{eq:soq}`) on line 457), the un-doubled shift holds verbatim.
- **Lean verification**:
  - `Papers.arxiv_2306_00494.orderedQubo_decomp_undoubled_counterexample` (`Papers/arxiv_2306_00494/QuboDecomposition.lean`) exhibits the connected 3-vertex unit-weight path graph $P_3$ (`path3WeightedGraph`) with $V_1 = \{0\}$, $K = \{1\}$, $V_2 = \{2\}$, $F_0 = \emptyset$, and $F_1 = \{1\}$, where `restrictedMaxOrderedQubo` equals `4` while the un-doubled ordered-pair decomposition evaluates to `2`.
  - `Papers.arxiv_2306_00494.restrictedMaxOrderedQubo_eq_add_subproblems` proves the exact ordered-pair decoupling with `overlineOrderedWeight` (factor $2$ on cross-terms), and `Papers.arxiv_2306_00494.restrictedMaxEdgeQubo_eq_add_subproblems` proves the un-doubled identity for `edgeQuboObj`.

### 2. General Asymmetric QUBO Reweighting Solvability at $|K| = 3$ (`Main.tex`, Eq. (7) and line 468)

- **Source location**: Section III, Equation (`\eqref{eq:soq}`, line 457) and line 468 of `Main.tex` (`arXiv:2306.00494v1`).
- **Note**: Line 468 states in the general QUBO setting that zero error in (`\eqref{eq:soq_approx}`) is achievable for cut sets of size at most three. When $|K| = 3$, Equation (`\eqref{eq:soq}`) imposes $2^3 = 8$ linear equations on $7$ real parameters (three symmetric off-diagonal weights $\hat{J}_{ij}$, three vertex weights $\hat{J}_{ii}$, and $\hat{c}$). Exact solvability therefore holds if and only if the alternating degree-3 Möbius invariant vanishes (`cubicMobius f = 0`). While bit-flip symmetric targets (such as pure MaxCut, where $\hat{J}_{ii} = 0$) always satisfy `cubicMobius f = 0`, general asymmetric QUBOs with nonzero vertex weights need not admit an exact zero-error reweighting.
- **Lean verification**:
  - `Papers.arxiv_2306_00494.not_exists_exact_qubo_reweighting_card_three_asymmetric` (`Papers/arxiv_2306_00494/QuboDecomposition.lean`) constructs a connected 5-vertex weighted graph (`asymmetricCard3WeightedGraph`) with 3-vertex cut `{1, 2, 3}` separating `{0}` from `{4}` whose subproblem target satisfies `cubicMobius = 1 ≠ 0`, ruling out any symmetric matrix `JhatK` and scalar `chat` solving (`\eqref{eq:soq}`).
  - `Papers.arxiv_2306_00494.existsUnique_qubo_reweighting_of_card_le_two`, `Papers.arxiv_2306_00494.exists_qubo_reweighting_fin3_iff`, and `Papers.arxiv_2306_00494.cubicMobius_eq_zero_of_bitFlipAll` establish exact solvability for $|K| \le 2$ and for arbitrary bit-flip symmetric targets at $|K| = 3$.

### 3. Missing Scalar Offset $\hat{c}$ and Subproblem Optimality Hypothesis in Theorem 1 (`Main.tex`, lines 471–473)

- **Source location**: Section III, Theorem 1 (`\label{thm:reweight}`, lines 471–473) of `Main.tex` (`arXiv:2306.00494v1`).
- **Note**: Theorem 1 omits the constant offset $\hat{c}$ when stating equality between the optimal MaxCut objective on $G$ and on the reduced graph $G'$, and states an equivalence between optimal bitstrings on $G$ and projected bitstrings on $G'$ without specifying that the deleted $V_2$ variables must attain the optimal value of the $V_2$-subproblem conditioned on the cut assignment $z|_K$.
- **Lean verification**:
  - `Papers.arxiv_2306_00494.maxWeightedCut_fig4WeightedGraph_ne_fig3WeightedGraph` (`Papers/arxiv_2306_00494/MaxCutReweighting.lean`) proves on the paper's worked $K_{3,3}$ example (`fig3Graph`) that `maxWeightedCut fig4WeightedGraph = 6 ≠ 9 = maxWeightedCut fig3WeightedGraph` (`chat = 3`).
  - `Papers.arxiv_2306_00494.fig3SuboptimalLift_reweighted_optimal_and_not_optimal` exhibits a full bitstring `fig3SuboptimalLift` on $K_{3,3}$ whose projection onto $V_1 \cup K$ is optimal on `fig4WeightedGraph` (`6`) yet achieves cut value `6 < 9` on `fig3WeightedGraph`.
  - `Papers.arxiv_2306_00494.maxWeightedCut_eq_reweightedMaxCutGraph_add_offset`, `Papers.arxiv_2306_00494.isMaxWeightedCutBitstring_reweightedMaxCutGraph_iff`, and `Papers.arxiv_2306_00494.isMaxWeightedCutBitstring_iff_reweightedMaxCutGraph_and_subproblem` establish the exact amended Theorem 1.

### 4. Small-Order Vertex Lower Bounds and General-$k$ Neighbor Degree Increase (`Main.tex`, Abstract line 182 and Section IV.B line 896)

- **Source location**: Abstract (line 182) and Section IV.B (line 896) of `Main.tex` (`arXiv:2306.00494v1`).
- **Note**:
  1. The bound of at most $nk / (k + 1)$ remaining vertices for a $k$-regular graph on $n$ vertices requires small-order lower bounds on $n$: when $n = k + 1$ ($K_4$ for $k = 3$), the graph is complete and admits no splitting vertex cut at all ($4 > 3$), and when $k$ is even and $n = k + 2$ ($C_4$ for $k = 2$), a single balanced cut produces $K_3$ on $3 > 8 / 3$ vertices with no further splitting cut.
  2. Line 896 states that eliminating a vertex $v$ across its $k$-element neighborhood $K = N(v)$ increases the degree of each neighbor by at most $1$; in general $k$-regular graphs, turning $K$ into a clique replaces $1$ neighbor ($v$) by up to $k - 1$ neighbors in $K \setminus \{u\}$, increasing neighbor degrees by up to $k - 2$ (which equals $1$ when $k = 3$, and $2 > 1$ when $k = 4$).
- **Lean verification**:
  - `Papers.arxiv_2306_00494.completeGraph_four_counterexample`, `Papers.arxiv_2306_00494.cycleFourGraph_reduction_counterexample`, and `Papers.arxiv_2306_00494.k44Graph_neighbor_degree_increases_by_two` (`Papers/arxiv_2306_00494/RegularReduction.lean`) verify the $K_4$, $C_4$, and $K_{4,4}$ witnesses.
  - `Papers.arxiv_2306_00494.kRegular_exists_validKCutReduction` proves the sharp $\lfloor kn / (k + 1) \rfloor \le kn / (k + 1)$ reduction bound for all $k \ge 1$ and $n \ge k + 3$ (and `threeRegular_exists_exact_maxCut_reduction` proves the exact 3-regular MaxCut reduction for all $n \ge 6$, complemented by `not_exists_isRegularOfDegree_three_fin_five` showing $n = 4$ is the sole nonempty 3-regular exception).

### 5. Single-Layer Ising QAOA Expectation Formulas (`Main.tex`, Appendix A, lines 965–974)

- **Source location**: Appendix A (`\label{app:formula}`, unnumbered display equations on lines 965–974) of `Main.tex` (`arXiv:2306.00494v1`).
- **Note**:
  1. Line 966 prints $\langle C_i \rangle = J_{ii} \sin(2\beta)\sin(2\gamma) \prod_{(ik) \in E} \cos(2\gamma J_{ik})$, omitting the diagonal field coefficient $J_{ii}$ inside $\sin(2\gamma J_{ii})$ (from Ozaeta, van Dam, and McMahon, 2022). While both vanish when $J_{ii} = 0$ (such as pure MaxCut), they differ when $J_{ii} \neq 0$.
  2. Line 971 prints subscript $(i, j) \in E, k \neq j$ on the first neighbor product (a typographical slip for $(i, k) \in E, k \neq j$), and line 972 writes $(ik) \in E, (jk) \notin E$ and $(jk) \in E, (ik) \notin E$ without excluding $k = j$ (resp. $k = i$), even though $(i, j) \in E$ and $(j, j) \notin E$ hold on every loopless graph.
- **Lean verification**:
  - `Papers.arxiv_2306_00494.appendixA_vertex_expectation_unscaled_sin_counterexample` (`Papers/arxiv_2306_00494/Qaoa.lean`) exhibits a connected weighted $K_2$ with positive edge weight `2`, vertex field `J_{00} = 2`, and `γ = β = π / 4`, where `<C_0> = 0` while the unscaled expression evaluates to `-2`.
  - `Papers.arxiv_2306_00494.appendixA_edge_unpunctured_sdiff_counterexample` exhibits unit-weight $K_2$ (`appendixAEdgeK2Graph`) at `γ = β = π / 4`, where `<C_{01}> = 1` while the unpunctured exclusive-neighbor product evaluates to `0`.
  - `Papers.arxiv_2306_00494.expectationValue_isingVertexTermOp_qaoaLayer_plusState` and `Papers.arxiv_2306_00494.expectationValue_isingEdgeTermOp_qaoaLayer_plusState` prove the exact formulas with `sin(2γ J_{ii})` and punctured neighbor sets.

## Source & Attribution

- **Title**: *Graph decomposition techniques for solving combinatorial optimization problems with variational quantum algorithms*
- **Author(s)**: Moises Ponce, Rebekah Herrman, Phillip C. Lotshaw, Sarah Powers, George Siopsis, Travis Humble, and James Ostrowski
- **Copyright**: Copyright © 2023 Moises Ponce, Rebekah Herrman, Phillip C. Lotshaw, Sarah Powers, George Siopsis, Travis Humble, and James Ostrowski (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.00494 (`arXiv:2306.00494v1`); arXiv quant-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all mathematical definitions, structural decomposition theorems, algorithmic invariants, and analytical QAOA formulas in `arXiv:2306.00494v1` (`Main.tex`) under standard Lean axioms:

- **Section II (Background)**: Weighted undirected graphs $G = (V, E, J)$, splitting and minimum vertex cut sets, balanced vertex separations, weighted MaxCut (bridged to `SimpleGraph.maxCutSize`), the worked 5-vertex Figure 1 graph, QAOA alternating unitaries and cost Hamiltonians $C_{ij} = \frac{1}{2}(\mathbb{I} - \sigma_i^z \sigma_j^z)$, the initial mixer eigenstate $|+\rangle^{\otimes n}$, and the approximation ratio $\langle H_C \rangle / C_{\max}$.
- **Section III (Graph Decomposition on QUBO and MaxCut Problems)**: QUBO variable restrictions (`restrictedBitstrings`) and cut-set decoupling into independent subproblems on $V_1$ and $V_2$ (with both undirected-edge and repaired ordered-pair shifts), exact and relaxed nonnegative-slack LP reweighting guarantees, unique solvability of general QUBO reweighting for $|K| \le 2$ and the degree-3 Möbius solvability criterion at $|K| = 3$, **Theorem 1** (`maxCut_reweighting_of_card_le_three`) for MaxCut cut sets with $|K| \le 3$, sharpness at $|K| = 4$ (`starFourExtGraph`), the worked $K_{3,3}$ 3-cut example (Figure 3, Table I, Equations (9)–(12), Figure 4), and multi-step execution, $\le |V|$ iteration, termination, and MaxCut bounds for **Algorithms 1 and 2**.
- **Abstract & Section IV (QAOA Implementation, Uniform Sampling, and Regular-Graph Reduction)**: Uniform optimal-solution sampling probability $N^{\mathrm{opt}} / 2^n$ and $2^{n - n'}$ probability enhancement under qubit reduction, neighborhood-cut degree preservation outside $v \cup N(v)$, small-order sharpness ($K_4$, nonexistence of 5-vertex 3-regular graphs, $C_4$, and $K_{4,4}$), and the sharp $k$-regular vertex-reduction bound $\lfloor kn / (k + 1) \rfloor \le kn / (k + 1)$ for $k \ge 1$ and $n \ge k + 3$ together with its exact 3-regular MaxCut corollary for $n \ge 6$.
- **Appendix A (Closed-Form Single-Layer Ising Expectations)**: Single-layer ($p = 1$) QAOA expectations $\langle C_i \rangle$ and $\langle C_{ij} \rangle$ in `QuantumInformation.plusState` (following Ozaeta, van Dam, and McMahon, 2022), proved from reusable results in `PaperLib.LinearAlgebra.QuantumInformation.IsingQaoaExpectation`.

Empirical numerical benchmarks and hardware experiments (NetworkX min-cut solver, BFGS angle optimization, Gurobi LP/QUBO runs on 25 random 100-vertex 3-regular graphs, and Quantinuum H1-1 trapped-ion shots in Section IV and Table II) are experimental evaluations rather than mathematical theorems and are not formalized.

## Module Map

| Source section | Lean module | Key declarations |
|:--- |:--- |:--- |
| Section II.A, Figure 1, Section III Eqs. (1)–(2) | `Papers/arxiv_2306_00494/Defs.lean` | `WeightedSimpleGraph`, `IsSplittingVertexCut`, `IsMinSplittingVertexCut`, `VertexSeparation`, `weightedCut`, `maxWeightedCut`, `maxWeightedCut_ofSimpleGraph`, `orderedQuboObj`, `edgeQuboObj`, `restrictedMaxOrderedQubo`, `restrictedMaxEdgeQubo`, `fig1Graph` |
| Section III Eqs. (2)–(8) | `Papers/arxiv_2306_00494/QuboDecomposition.lean` | `maxCutRestrictedEdgeQubo_eq_maxEdgeQubo`, `restrictedMaxEdgeQubo_eq_add_subproblems`, `restrictedMaxOrderedQubo_eq_add_subproblems`, `exact_reweighting_maxEdgeQubo`, `IsApproxQuboReweighting`, `approx_reweighting_maxEdgeQubo_le`, `existsUnique_qubo_reweighting_of_card_le_two`, `cubicMobius`, `exists_qubo_reweighting_fin3_iff`, `orderedQubo_decomp_undoubled_counterexample`, `not_exists_exact_qubo_reweighting_card_three_asymmetric` |
| Section III Theorem 1, Section III.B (`K_{3,3}`) | `Papers/arxiv_2306_00494/MaxCutReweighting.lean` | `subproblemMaxCut`, `reweightMatrix3`, `existsUnique_maxCut_patch_of_card_le_three`, `decompSimpleGraph`, `reweightedMaxCutGraph`, `maxCut_reweighting_of_card_le_three`, `starFourExtGraph_not_exists_exact_maxCut_patch`, `fig3Graph`, `fig3Graph_table_subproblemMaxCut`, `fig4WeightedGraph`, `fig4WeightedGraph_maxWeightedCut_and_opt` |
| Section II.B–C, Section IV.B (Fig. 9), Appendix A | `Papers/arxiv_2306_00494/Qaoa.lean` | `maxCutClauseOp`, `weightedMaxCutHamiltonian`, `maxCutHamiltonian`, `qaoaApproxRatio`, `shiftedQaoaApproxRatio`, `optimalMaxCutFinset`, `optimalBornProb`, `optimalBornProb_plusState`, `isingVertexTermOp`, `isingEdgeTermOp`, `expectationValue_isingVertexTermOp_qaoaLayer_plusState`, `expectationValue_isingEdgeTermOp_qaoaLayer_plusState`, `appendixA_vertex_expectation_unscaled_sin_counterexample`, `appendixA_edge_unpunctured_sdiff_counterexample` |
| Section III.A (Algorithms 1–2), Section III.B | `Papers/arxiv_2306_00494/DecompAlgorithm.lean` | `IsDecompTerminal`, `ApproxDecompStep`, `ExactDecompStep`, `ApproxDecompTrace`, `ExactDecompTrace`, `ApproxDecompTrace.steps_lt_card`, `exists_terminating_approxDecompTrace`, `exists_terminating_exactDecompTrace_of_le_four`, `ApproxDecompTrace.maxWeightedCut_add_le`, `ExactDecompTrace.maxWeightedCut_add_eq`, `fig3_two_step_terminating_exactDecompTrace` |
| Abstract, Section IV.B ($k$-regular reduction) | `Papers/arxiv_2306_00494/RegularReduction.lean` | `vertexSeparation_neighborFinset`, `degree_decompSimpleGraph_eq_of_not_mem_insert_neighborFinset`, `degree_decompSimpleGraph_add_two_le_of_mem_neighborFinset`, `k44Graph_neighbor_degree_increases_by_two`, `completeGraph_four_counterexample`, `not_exists_isRegularOfDegree_three_fin_five`, `cycleFourGraph_reduction_counterexample`, `kRegular_exists_validKCutReduction`, `threeRegular_exists_exact_maxCut_reduction` |
| Reusable QAOA Ising expectation theory | `PaperLib/LinearAlgebra/QuantumInformation/IsingQaoaExpectation.lean` | `QuantumInformation.plusState`, `QuantumInformation.qaoaMixerUnitary_conj_pauliZOp`, `QuantumInformation.pairwiseIsingPotential`, `QuantumInformation.expectationValue_pauliZOp_qaoaLayer_plusState`, `QuantumInformation.expectationValue_pauliZZ_qaoaLayer_plusState` |
| Root export | `Papers/arxiv_2306_00494/` | Re-exports all six paper modules in `namespace Papers.arxiv_2306_00494` |
