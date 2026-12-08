# Equivalence of Lattice Operators and Graph Matrices

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Jun Yumoto and Tatsuhiro Misumi**, *"Equivalence of lattice operators and
graph matrices"*, `arXiv:2311.11320v3` (*Prog. Theor. Exp. Phys.* **2024**, 023B03;
DOI: https://doi.org/10.1093/ptep/ptae009).

## Formalization Notes

This file records two mathematical discrepancies encountered when formalizing the compiled source
`draft_lesson.tex` of Jun Yumoto and Tatsuhiro Misumi, *"Equivalence
of lattice operators and graph matrices"* (`arXiv:2311.11320v3`), together with their compiling
counterexamples and repairs in `namespace Papers.arxiv_2311_11320`.

### 1. Face-Augmented Combinatorial Laplacian and First Betti Number

- **Compiled location**: Section 2.2, Definition 10, Eq. (`\ref{eq:Lap1}`) (`draft_lesson.tex`,
  lines 394–406), worked matrix Eq. (`\ref{eq:nlcm}`) (lines 411–419), and Section 3.1, Theorem 2
  (`Betti numbers and combinatorial Laplacian`, lines 491–499).
- **Note**: Definition 10 defines the $|E| \times |E|$ combinatorial Laplacian
  matrix $L_1$ (`faceCombLapMatrix`) on a directed graph with 2-dimensional faces by adding the
  incident face count $\mathrm{deg}(F_l)$ only to the diagonal entry $2 + \mathrm{deg}(F_l)$ while
  leaving off-diagonal entries equal to the 1-skeleton entries $(B_1^{\mathsf{T}} B_1)_{lk} \in
  \{0, \pm 1\}$. Section 3.1, Theorem 2 (and line 498) then asserts that $|E| - \mathrm{rank}(L_1)
  = \beta_1$ counts the number of 1-dimensional holes.
  - When no 2-cell faces are attached ($\mathrm{deg}(F_l) = 0$, so $L_1 = B_1^{\mathsf{T}} B_1$,
    formalized as `edgeCombLapMatrix`), $|E| - \mathrm{rank}(L_1) = \beta_1(G)$ holds for every
    finite simple graph and orientation (`card_arcSet_sub_rank_edgeCombLapMatrix`), and on the
    single-triangle example of Figure 2 (`fig2CombLapWithFace`, Eq. `\ref{eq:nlcm}`) the diagonal
    formula also happens to have full rank $4$ (`four_sub_rank_fig2CombLapWithFace`).
  - However, when a graph has multiple independent cycles and only a proper subset of cycles are
    filled by 2-cell faces, $x^{\mathsf{T}} (B_1^{\mathsf{T}} B_1 + \mathrm{diag}(\mathrm{deg}\,F))
    x = \|B_1 x\|^2 + \sum_e \mathrm{deg}(F_e) x_e^2 = 0$ forces every edge touching any face to
    carry zero weight rather than quotienting $\ker B_1$ by the face-boundary subspace
    $\mathrm{im}\,B_2$. On the standard 2-cell chain complex $C_2 \xrightarrow{B_2} C_1
    \xrightarrow{B_1} C_0$ ($B_1 B_2 = 0$), the Hodge 1-Laplacian includes the off-diagonal
    face-coboundary matrix $B_2 B_2^{\mathsf{T}}$, namely $L_1^{\mathrm{Hodge}} =
    B_1^{\mathsf{T}} B_1 + B_2 B_2^{\mathsf{T}}$.
- **Counterexample and repair in Lean** (`Papers/arxiv_2311_11320/LaplacianBetti.lean`):
  - **Counterexample**: `diamondDigraph` / `diamondGraph` is the connected, loopless, oriented
    4-vertex, 5-edge diamond graph (`connected_diamondGraph`,
    `isOrientationOf_diamondDigraph_diamondGraph`, `card_arcSet_diamondDigraph`,
    `cyclomaticNumber_diamondGraph`) with two triangles sharing arc $(0, 2)$, where triangle
    $(0, 2, 3)$ is filled by a single 2-cell face (`diamondFaceBoundary`, `diamondFaceDeg`,
    `dirIncMatrix_mul_diamondFaceBoundary`, `rank_diamondFaceBoundary`) and triangle $(0, 1, 2)$
    remains an unfilled 1-dimensional hole ($\beta_1 = 2 - 1 = 1$). Theorem
    `five_sub_rank_faceCombLapMatrix_diamond` proves that the literal formula of Eq. (`\ref{eq:Lap1}`)
    gives $5 - \mathrm{rank}(L_1) = 0 \neq 1$, and
    `diamond_faceCombLapMatrix_nullity_ne_hodgeCombLapMatrix` proves its discrepancy against the
    cellular first Betti number.
  - **Adjusted formulations**: `card_arcSet_sub_rank_edgeCombLapMatrix` proves Theorem 2 for all face-free
    graphs ($L_1 = B_1^{\mathsf{T}} B_1$), while `card_arcSet_sub_rank_hodgeCombLapMatrix` and
    `card_arcSet_sub_rank_hodgeCombLapMatrix_eq_finrank_quotient` prove for every finite oriented
    graph and 2-boundary matrix $B_2$ satisfying $B_1 B_2 = 0$ that
    $|E| - \mathrm{rank}(B_1^{\mathsf{T}} B_1 + B_2 B_2^{\mathsf{T}}) =
    \dim_{\mathbb{R}}(\ker B_1 / \mathrm{im}\,B_2) = \beta_1(G) - \mathrm{rank}(B_2)$
    (`five_sub_rank_hodgeCombLapMatrix_diamond` = $1$).

### 2. Hopping Sign Convention in the Naive Lattice Fermion Action

- **Compiled location**: Section 4.2, Eq. (52) (`draft_lesson.tex`, lines 1291–1297; cf. also
  Eq. (55), line 1324).
- **Note**: Under Definition 11 (, lines 438–449) and the cycle
  digraph matrix Eq. (24) (lines 572–584), $(A_{\mathrm{as}})_{n, n+\hat{\mu}} = +1$ and
  $(A_{\mathrm{as}})_{n, n-\hat{\mu}} = -1$, so $(\mathcal{D}\psi)_n = \sum_\mu \gamma_\mu
  (\psi_{n+\hat{\mu}} - \psi_{n-\hat{\mu}})$. Consequently, the bilinear form $\bar{\psi}
  \mathcal{D} \psi$ in the second and third lines of Eq. (52) (lines 1294–1296) equals
  $\sum_{n,\mu} \bar{\psi}_n \gamma_\mu (\psi_{n+\hat{\mu}} - \psi_{n-\hat{\mu}})$, which is
  the negative of the display sum $\sum_{n,\mu} \bar{\psi}_n \gamma_\mu (\psi_{n-\hat{\mu}} -
  \psi_{n+\hat{\mu}})$ written in the first line of Eq. (52) (line 1292; the same hopping sign
  appears in the first term of the Wilson action Eq. (55), line 1324, which also prints
  $\phi_{n+\hat{\mu}}$ for $\psi_{n+\hat{\mu}}$ in the Wilson term). Since
  $\ker(-\mathcal{D}) = \ker(\mathcal{D})$, all zero-mode counts and Theorem 8 (lines 1307–1317)
  are unaffected.
- **Counterexample and repair in Lean** (`Papers/arxiv_2311_11320/LatticeFermion.lean`):
  - **Counterexample**: On the 1D 4-vertex cycle digraph `Digraph.directedCycle 4` with
    `euclideanGamma1D` and $\psi_n = i^n$, $\bar{\psi}_n = (-i)^n$ (`hoppingCounterexamplePsi`,
    `hoppingCounterexamplePsibar`), `naiveFermionAction_hoppingCounterexample` evaluates
    $\bar{\psi}\mathcal{D}\psi = 8i$ while `naiveTorusHoppingSum_hoppingCounterexample` evaluates
    the first line of Eq. (52) to $-8i$, yielding
    `naiveTorusHoppingSum_ne_naiveFermionAction_hoppingCounterexample`.
  - **Exact identity**: `naiveFermionAction_torus_eq_forward_sub_backward` and
    `naiveTorusHoppingSum_eq_neg_naiveFermionAction` establish the exact forward-minus-backward
    site expansion on any $D$-dimensional torus lattice (`∀ μ, 3 ≤ N μ`).

## Source & Attribution

- **Title**: *Equivalence of lattice operators and graph matrices*
- **Author(s)**: Jun Yumoto, Tatsuhiro Misumi
- **Copyright**: Copyright © 2023 Jun Yumoto, Tatsuhiro Misumi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.11320 (`arXiv:2311.11320v3`); DOI: https://doi.org/10.1093/ptep/ptae009; *Prog. Theor. Exp. Phys.* 023B03, 2024 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification

All definitions, intermediate spectral and topological lemmas, concrete worked examples, and
theorems of `arXiv:2311.11320v3` are proved inside `namespace Papers.arxiv_2311_11320` under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external axiom pillars
or unproved hypotheses. Minor statement/sign discrepancies in the source paper (the off-diagonal
2-cell coboundary term in the face-augmented combinatorial Laplacian and the hopping sign
convention in the naive lattice fermion action) are documented in `## Formalization Notes` with compiling
counterexamples and adjusted formulations.

## Module Map

- `Papers/arxiv_2311_11320/`: Public umbrella module re-exporting all seven formalization
  leaves.
- `Papers/arxiv_2311_11320/Defs.lean`: Graph and digraph matrices (directed in-degree matrix,
  undirected and directed incidence matrices, weighted adjacency matrix, 1-skeleton, diagonal
  face-degree, and 2-complex Hodge combinatorial Laplacians, and anti-symmetrized adjacency matrix
  $A_{\mathrm{as}} = A - A^{\mathsf{T}}$), Cartesian box products, directional Kronecker lifts,
  Clifford and Euclidean gamma-matrix families, and massless scalar, naive Dirac, and Wilson Dirac
  operators and actions (reusing upstream `Digraph.directedCycle` and `Digraph.orientedPath`).
- `Papers/arxiv_2311_11320/LaplacianBetti.lean`: Factorization $L = D - A = B B^{\mathsf{T}}$,
  complex Dirichlet energy and zero-mode characterization (Appendix A.1), graph Laplacian and
  combinatorial Laplacian Betti-number theorems (Sections 3.1 and 4.1, including the 2-complex
  Hodge 1-Laplacian repair and four-vertex diamond counterexample), concrete four-vertex examples
  from Figures 1–3, and massless free lattice scalar boson zero modes.
- `Papers/arxiv_2311_11320/OneDimAsymAdj.lean`: Unitary Fourier diagonalization of
  $A_{\mathrm{as}}$ on `Digraph.directedCycle` ($D_{\mathrm{c}}$) and unitary discrete-sine
  diagonalization on `Digraph.orientedPath` ($D_{\mathrm{p}}$), exact parity formulas for zero-mode
  counts, first-Betti lower bounds, special-parity Betti-sum equalities, and general 1D upper
  bounds (Sections 3.2.1–3.2.2).
- `Papers/arxiv_2311_11320/GammaAndBoxDirac.lean`: Cartesian box-product orientations, directional
  Kronecker lifts, Clifford and Euclidean gamma-matrix algebra with inhabited 1D, 2D Pauli, 2D
  non-Hermitian Clifford, and arbitrary-$D$ Jordan–Wigner representations, Fourier–Dirac momentum
  symbol square identity, and tensor-product unitary block-diagonalization of the $D$-dimensional
  naive Dirac matrix (Section 3.2.3 and Appendix A.2).
- `Papers/arxiv_2311_11320/KunnethTopology.lean`: Singular homology Betti numbers
  (`TauCeti.bettiNumber ℚ`) of genuine topological product manifolds $M = \prod_{\mu=1}^D M_\mu$
  with circle ($T^1$) and interval ($B^1$) factors via the Künneth formula, proving
  $\beta_r(M) = \binom{d}{r}$, $\sum_{r=0}^D \beta_r(M) = 2^d$, and $\sum_{r=0}^D \beta_r(S^D) = 2$
  (Section 3.2.3, Section 5, and Appendix A.3).
- `Papers/arxiv_2311_11320/HigherDimDirac.lean`: Product lattice digraphs and graphs, Appendix A.2
  parity index sets and exact closed-form zero-mode count, higher-dimensional Dirac zero-mode
  theorems and minimum bounds over arbitrary Clifford gamma families, and concrete 2D torus (Pauli
  and non-Hermitian Clifford), disk, and cylinder examples from Figure 5.
- `Papers/arxiv_2311_11320/LatticeFermion.lean`: Section 4.1 torus scalar hopping expansion,
  Section 4.2 naive lattice fermion zero-mode theorem linked to singular Betti numbers, torus
  hopping-action sign analysis, Wilson commutator $[\mathcal{D}, \mathcal{W}] = 0$, cycle
  $L_1 = L$ equivalence, Wilson doubler-removal theorem preserving $\beta_0 = 1$ zero mode on
  $D$-dimensional torus lattices over arbitrary Clifford gamma families, Section 5
  $D$-cylinder/sphere specialization, and concrete 2D non-Hermitian and 4D spacetime torus
  benchmarks.
