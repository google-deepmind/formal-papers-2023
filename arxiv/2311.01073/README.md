# Fourier Analysis of Signals on Directed Acyclic Graphs (DAG) Using Graph Zero-Padding (`arXiv:2311.01073v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, graph Fourier transform and filter identities, connected and general directed acyclic graph (DAG) zero-padding theorems, weighted DAG extensions, polynomial Chinese Remainder Theorem boundary characterization, and worked examples from Ljubiša Stanković, Miloš Daković, Ali Bagheri Bardi, Miloš Brajović, and Isidora Stanković, *Fourier Analysis of Signals on Directed Acyclic Graphs (DAG) Using Graph Zero-Padding* (`arXiv:2311.01073v3`).

## Formalization Notes

All notes below refer to the compiled LaTeX source of Ljubiša Stanković, Miloš Daković, Ali Bagheri Bardi, Miloš Brajović, and Isidora Stanković, *Fourier Analysis of Signals on Directed Acyclic Graphs (DAG) Using Graph Zero-Padding* (`arXiv:2311.01073v3`, `GraphZeroPadding_V12_DSP_Arxiv.tex`). Machine-checked Lean 4 counterexamples are proved in [`Papers/arxiv-2311.01073/ExamplesAndErrata.lean`](Papers/arxiv_2311_01073/ExamplesAndErrata.lean).

### 1. Source Removal Placement and Inter-Layer Edges in Algorithm 1 (Section 6, lines 420–428)

- **Source statement**: In Algorithm 1 (Section 6, lines 420–428), the `while` loop states:
  - find the list $s$ of all sources in $\mathcal{G}_1$;
  - **if** there is more than one source in $s$, connect the sources in $s$ by a path in $\mathcal{G}_2$;
  - **else** remove source $s$ from $\mathcal{G}_1$.
- **Note**: Two aspects of Algorithm 1 require adjustment to obtain a terminating algorithm that produces a connected DAG:
  1. Because `remove source s from \mathcal{G}_1` is placed inside the `\Else` branch rather than after `\EndIf`, any iteration in which $\mathcal{G}_1$ has two or more sources leaves $\mathcal{G}_1$ completely unchanged, so the `while` loop never terminates whenever the input DAG has at least two sources (`literalAlg1Step_fixes_two_source_dag` in `ExamplesAndErrata.lean`). By contrast, the surrounding prose (line 400: *"we search for all sources in a DAG, then proceed with determining the edges that will link these sources, subsequently removing these sources from the DAG"*) and iteration bound (line 403: *"at most $N$ times, since at least one vertex is removed from $\mathcal{G}_1$ in each iteration"*) specify removing all sources in $s$ from $\mathcal{G}_1$ in every iteration.
  2. Connecting only intra-layer sources in arbitrary or sorted order is insufficient for unilateral connectivity when a vertex in a later layer is unreachable from the last vertex of an earlier layer (for instance, on `{0 -> 1, 2}` or `exampleDisconnectedDAG8`).
- **Formalization resolution**: `sourcePeelingLayers` and `connectDAGBySourcePeeling` in [`Papers/arxiv_2311.01073/GeneralDAG.lean`](Papers/arxiv_2311_01073/GeneralDAG.lean) remove all sources of the current layer in every iteration and add consecutive edges along `(sourcePeelingOrder D).zip (sourcePeelingOrder D).tail` (including inter-layer edges between consecutive peeled layers), proving termination in at most $|V|$ iterations (`sourcePeelingLayers_univ_length_le`), acyclicity (`isAcyclic_connectDAGBySourcePeeling`), unilateral connectivity (`isConnectedDAG_connectDAGBySourcePeeling`), and uniqueness of the resulting Hamiltonian path (`connectDAGBySourcePeeling_hamiltonian_unique`).

### 2. Geometric Multiplicity and Jordan Block Count in Section 6.1 (line 469)

- **Source statement**: Section 6.1 (line 469) states that for a DAG adjacency matrix $\mathbf{A}$ with nilpotency index $P$ ($\mathbf{A}^P = \mathbf{0}$ and $\mathbf{A}^{P-1} \neq \mathbf{0}$), *"the geometrical multiplicity of the unique eigenvalue $0$ is exactly $P+1$. This, in turn, implies that in the Jordan normal form, there are precisely $P+1$ nontrivial Jordan blocks associated with the eigenvalue $0$."*
- **Note**: For an $N \times N$ nilpotent matrix $\mathbf{A}$ of nilpotency index $P$, the geometric multiplicity $\dim \ker(\mathbf{A}) = N - \operatorname{rank}(\mathbf{A})$ equals the total number of Jordan blocks (of all sizes $\ge 1$), which is determined by $\operatorname{rank}(\mathbf{A})$ rather than $P + 1$:
  - On the 3-vertex path DAG (`pathDigraph 3`), $\mathbf{A}$ has nilpotency index $P = 3$ ($\mathbf{A}^3 = \mathbf{0}$, $\mathbf{A}^2 \neq \mathbf{0}$), yet $\dim \ker(\mathbf{A}) = 1 \neq 4 = P + 1$ (`pathDigraph3_nilpotency_and_finrank_ker` in `ExamplesAndErrata.lean`).
  - On the 3-vertex edgeless DAG (`⊥ : Digraph (Fin 3)`), $\mathbf{A}$ has nilpotency index $P = 1$ ($\mathbf{A}^1 = \mathbf{0}$, $\mathbf{A}^0 \neq \mathbf{0}$), yet $\dim \ker(\mathbf{A}) = 3 \neq 2 = P + 1$ and $\mathbf{A}$ has $0$ Jordan blocks of size $\ge 2$ (`emptyDigraph3_nilpotency_and_finrank_ker` in `ExamplesAndErrata.lean`).
- **Formalization resolution**: Our formalization uses the true nilpotency index $P$ (`A ^ P = 0` with `1 ≤ P ≤ N`, `exists_nilpotencyIndex_adjMatrix_of_isAcyclic` in `ConnectedDAG.lean`) and does not rely on the inaccurate $P + 1$ geometric multiplicity identity.

### 3. Nilpotency Index Bound in Section 3 Remark

- **Source statement**: The Remark in Section 3 states that the adjacency matrix of a DAG is nilpotent with nilpotency index *"smaller than $N$"* ($m < N$).
- **Note**: On the $N$-vertex directed path DAG (`pathDigraph N`, $N \ge 1$), $\mathbf{A}^{N-1} \neq \mathbf{0}$ and $\mathbf{A}^N = \mathbf{0}$, so the nilpotency index is $N$, not strictly smaller than $N$.
- **Formalization resolution**: `exists_nilpotencyIndex_adjMatrix_of_isAcyclic` in [`Papers/arxiv_2311_01073/ConnectedDAG.lean`](Papers/arxiv_2311_01073/ConnectedDAG.lean) repairs the bound to $1 \le m \le N$, with sharpness ($m = N$) proved in `nilpotencyClass_pathDigraph_adjMatrix`.

## Source & Attribution

- **Title**: *Fourier Analysis of Signals on Directed Acyclic Graphs (DAG) Using Graph Zero-Padding*
- **Author(s)**: Ljubiša Stanković, Miloš Daković, Ali Bagheri Bardi, Miloš Brajović, Isidora Stanković
- **Copyright**: Copyright © 2023 Ljubiša Stanković, Miloš Daković, Ali Bagheri Bardi, Miloš Brajović, Isidora Stanković (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.01073 (`arXiv:2311.01073`, `arXiv:2311.01073v3`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

- [`Papers/arxiv_2311_01073/`](Papers/arxiv_2311_01073/): Top-level umbrella module re-exporting all formalization modules.
- [`Papers/arxiv-2311.01073/Defs.lean`](Papers/arxiv_2311_01073/Defs.lean):
  - Polynomial graph shift filter `graphSystemOutput`, GFT/IGFT transforms `gft`, `igft`, and spectral transfer filter `spectralFilter` (Section 2, Eqs. (2)–(5)).
  - Unilaterally connected DAGs `IsConnectedDAG`, canonical Hamiltonian-ordered DAGs `IsCanonicalConnectedDAG`, directed path and cycle graphs `pathDigraph`, `cycleDigraph`, and eigenvalue total variation `totalVariationEigenvalue` (Sections 3–4).
  - Connected DAG block zero-padding `connectedZeroPadBlocks`, `zeroPadConnectedDigraph`, `zeroPadSignal`, and general DAG subdivision zero-padding `generalZeroPadDigraph` (Sections 5–6).
- [`Papers/arxiv-2311.01073/GraphSignalProcessing.lean`](Papers/arxiv_2311_01073/GraphSignalProcessing.lean):
  - GFT/IGFT mutual inversion, Cayley–Hamilton filter order bound `exists_graphSystemOutput_order_lt` ($S < N$), and spectral filter equivalence `gft_graphSystemOutput`, `graphSystemOutput_eq_igft_spectralFilter` (Section 2).
  - Path digraph nilpotency `A ^ N = 0`, characteristic polynomial `X ^ N`, and non-diagonalizability for $N \ge 2$ (Section 4).
  - Cycle digraph circulant representation (Section 4, matrix $\mathbf{A}_C$), DFT Vandermonde diagonalization `adjMatrix_cycleDigraph_eq_conj_diagonal`, distinct $N$-th root eigenvalues, phase-frequency relation, conjugate-frequency symmetry of $E_{TV}$, and classical FIR zero-padding recovery `igft_spectralFilter_gft_zeroPad_pathDigraph` (Section 4).
- [`Papers/arxiv-2311.01073/ConnectedDAG.lean`](Papers/arxiv_2311_01073/ConnectedDAG.lean):
  - Topological ordering `exists_equiv_fin_adjMatrix_strictlyUpperTriangular`, unique source/sink existence, unique Hamiltonian path numbering `IsConnectedDAG.existsUnique_hamiltonian_equiv`, isomorphism rigidity, and exact enumeration `card_canonicalConnectedDAG`, `card_canonicalConnectedDAG_eq_formula` ($N_{\mathrm{ConDAG}} = 2^{N(N-3)/2 + 1}$ for $N \ge 3$, Eq. (6)) (Section 3).
  - DAG nilpotency index bounds `exists_nilpotencyIndex_adjMatrix_of_isAcyclic`, sharpness on `pathDigraph N`, characteristic polynomial `X ^ N`, and filter truncation `graphSystemOutput_eq_trunc_of_pow_eq_zero` (Section 3, Eq. (7)).
  - Connected DAG zero-padded determinant `det_connectedZeroPadBlocks` ($\det(\mathbf{A}_{ZP}) = (-1)^{N+M-1} \in \{1, -1\}$), invertibility, non-vanishing eigenvalues, exact shift invariance `connectedZeroPadBlocks_pow_mulVec_inl`, output preservation `graphSystemOutput_connectedZeroPadBlocks_inl` ($S \le M$), spectral recovery `igft_spectralFilter_connectedZeroPad`, and order-independent recovery for nilpotent DAGs (Section 5, Eq. (8)).
- [`Papers/arxiv-2311.01073/GeneralDAG.lean`](Papers/arxiv_2311_01073/GeneralDAG.lean):
  - Repaired iterative source-peeling connectivity algorithm `sourcePeelingLayers`, `connectDAGBySourcePeeling`, termination in at most $|V|$ iterations, acyclicity, unilateral connectivity, and unique Hamiltonian path (Section 6, Algorithm 1).
  - General zero-padded vertex count $N + (K + 1)M$, explicit Hamiltonian-cycle ordering `generalZeroPadOrderEquiv`, determinant `det_generalZeroPadDigraph_adjMatrix` ($(-1)^{N+(K+1)M-1} \in \{1, -1\}$), invertibility, non-zero eigenvalues, exact shift and filter output preservation (`generalZeroPad_pow_mulVec_inl`, `graphSystemOutput_generalZeroPad_inl`), and spectral recovery `igft_spectralFilter_generalZeroPad` (Section 6).
  - Weighted DAG sink-to-source determinant `det_weightedSinkToSourceMatrix` and weighted zero-padded filter output preservation `graphSystemOutput_weightedGeneralZeroPad_inl` (Section 6).
  - Chinese Remainder Theorem polynomial boundary algebra isomorphism `boundaryQuotientAlgEquiv` ($K[X]/(p(X)) \simeq_{\mathrm{alg}} K^N$) and Vandermonde degree-$< N$ polynomial transform `polyEvalEquiv` (Section 6.1).
- [`Papers/arxiv-2311.01073/ExamplesAndErrata.lean`](Papers/arxiv_2311_01073/ExamplesAndErrata.lean):
  - Worked 8-vertex disconnected and connected DAG examples (`exampleDisconnectedDAG8`, `exampleConnectedDAG8`) from Sections 3, 5, and 6.2, verifying nilpotency index $5$, zero-padded determinants $-1$, and second-order filter output preservation for $M = 2$ and $M = 4$.
  - Compiling counterexamples witnessing statement discrepancies in Algorithm 1 (Section 6) and Section 6.1.
- `## Formalization Notes`: Summary of source statement discrepancies and formal resolutions.

## Scope

- **Scope**: Formalizes all mathematical definitions, algebraic and spectral graph signal processing theorems, connected and general DAG zero-padding constructions, weighted DAG extensions, polynomial boundary CRT characterizations, and worked 8-vertex examples in Sections 2–6 of `arXiv:2311.01073v3`. Empirical eigenvalue scatter plots and Monte Carlo simulation tables for $N = 7, 8, 20$ and the USA temperature network in Sections 5 and 6 (Table 1 and Figs. 6, 11–13) are numerical experiments rather than mathematical theorems, and are not part of the formalized claims.
