# SHEEP: Signed Hamiltonian Eigenvector Embedding for Proximity

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, spectral characterizations, energy bounds,
dimensionality results, and structural properties from Shazia'Ayn Babul and Renaud Lambiotte,
*SHEEP: Signed Hamiltonian Eigenvector Embedding for Proximity* (`arXiv:2302.07129v1`).

## Formalization Notes

All references below are to the compiled source `main.tex` of
Shazia'Ayn Babul and Renaud Lambiotte, *SHEEP: Signed Hamiltonian Eigenvector Embedding for
Proximity* (`arXiv:2302.07129v1`).

### 1. Factor of 2 Between Ordered-Pair Sums and Laplacian Quadratic Forms

- **Location**: `main.tex`, Section III.B, Eqs. (5)–(6), and Section V.B, Eqs. (22)–(29).
- **Note**: In Eq. (2), the Hamiltonian is defined as a double sum over all ordered pairs
  $(i, j) \in V \times V$:
  $$H = \sum_{i,j} A^+_{ij} |\mathbf{x}_i - \mathbf{x}_j|^2 + \sum_{i,j} A^-_{ij} |\mathbf{x}_i - \mathbf{x}_j|^2.$$
  Because $A^+_{ij} = A^+_{ji}$, $A^-_{ij} = A^-_{ji}$, and $(x_i \pm x_j)^2 = (x_j \pm x_i)^2$,
  each undirected edge $\{i, j\}$ contributes twice to the double sum over ordered pairs.
  Consequently, the exact algebraic identities relating the double sums to the quadratic forms of
  $L_o = D^+ - A^+ + D^- - A^-$ and $L_r = D^+ - A^+ - D^- - A^-$ carry a factor of $2$:
  $$\sum_{i,j} A^+_{ij} (x_i - x_j)^2 - \sum_{i,j} A^-_{ij} (x_i + x_j)^2 = 2\,\mathbf{x}^T L_o \mathbf{x},$$
  $$\sum_{i,j} A^+_{ij} (x_i - x_j)^2 + \sum_{i,j} A^-_{ij} (x_i - x_j)^2 = 2\,\mathbf{x}^T L_r \mathbf{x},$$
  and for the $k$-dimensional distance matrix $D(k)$ built from the $k$ smallest orthonormal
  eigenvectors of $L_r$,
  $$H(D(k)) = \sum_{i,j} A^+_{ij} D(k)_{ij} + \sum_{i,j} A^-_{ij} D(k)_{ij} = 2 \sum_{r=0}^{k-1} \lambda_{n-r},$$
  so on the $n$-complete negative graph $\hat{G}$ ($1 \le k \le n - 1$),
  $\sum_{i,j} D(k)_{ij} = -H(D(k)) = 2kn$ rather than $kn$ (unless $H$ is defined with a
  $\frac{1}{2}$ prefactor). Note that in the Frobenius-normalized ratio $\tilde{H}(D(k))$
  (Eq. (25)), the factor of $2$ in the numerator does not cancel against the denominator
  $\sqrt{\sum_{i,j} D(k)_{ij}^2}$, so $\tilde{H}(D(k)) \ge -\sqrt{n(n-1)}$ holds without
  modification.
- **Verification**: `Papers.arxiv_2302_07129.errata_two_node_quad_form_factor_two`
  (`Papers/arxiv_2302_07129/Applications.lean`) verifies on the 2-node complete negative graph
  $K_2^-$ (`V = Fin 2`) with normalized vector $\mathbf{x} = (1, 0)^T$ that
  $\mathbf{x}^T L_r \mathbf{x} = -1$ whereas the ordered-pair double sum equals $-2$.
- **Formalization**: Both conventions are formalized explicitly:
  - `springHamiltonian`, `distHamiltonian`, and `generalizedHamiltonian` preserve the unscaled
    ordered-pair sums of Eqs. (2), (21), and (25), proved equal to $2\,\mathbf{x}^T L_r \mathbf{x}$
    and $2 \sum_{r < k} \lambda_r$ in `sum_opposing_quad_eq_two_mul_dotProduct_opposingLaplacian`,
    `sum_repelling_quad_eq_two_mul_dotProduct_repellingLaplacian`,
    `springHamiltonian_one_eq_two_mul_dotProduct`, and `distHamiltonian_distMatrix_eq`.
  - `normSpringHamiltonian`, `normDistHamiltonian`, and `normGeneralizedHamiltonian` incorporate
    the $\frac{1}{2}$ prefactor, satisfying `normSpringHamiltonian_one_eq_dotProduct` and
    `normDistHamiltonian_distMatrix_eq`.

### 2. Indexing Typographical Notes in Section V

- **Location**: `main.tex`, Section V.B, Eqs. (19)–(20) and (23)–(26), and Section V.C, Eq. (31).
- **Note**:
  1. In Eqs. (19)–(20) and (23)–(26), the sum over the first $k$ eigenvectors is printed as
     $\sum_{l=n}^{n-k}$ (which spans $k + 1$ indices rather than $k$), and Eq. (19) includes an
     extraneous inner $\sum_{i,j}$ inside the entrywise formula for $D(k)_{ij}$. The surrounding
     prose ("using the first $k$ eigenvectors") and Eq. (27) use the $k$-term sum over the $k$
     smallest eigenvalues/eigenvectors.
  2. In Eq. (31), the zero-sum constraint on $\xi \in \mathbb{R}^n$ is written
     $\sum_{i=1}^N \xi_i = 0$ with $N$ in place of $n$.
- **Formalization**: `distMatrix`, `distMatrix_eq_sum_rankOneDistMatrix`,
  `normDistHamiltonian_distMatrix_eq`, and `schoenbergCondition` use exact `Fin k` and `V`
  summation ranges.

## Source & Attribution

- **Title**: *SHEEP: Signed Hamiltonian Eigenvector Embedding for Proximity*
- **Author(s)**: Shazia'Ayn Babul, Renaud Lambiotte
- **Copyright**: Copyright © 2023 Shazia'Ayn Babul, Renaud Lambiotte (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.07129 (`arXiv:2302.07129v1`); arXiv physics.soc-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized mathematical content** (`main.tex`, `arXiv:2302.07129v1`):
  - **Signed graph operators and Hamiltonians (Sections I.A and III, Eqs. (2)–(10))**: signed
    adjacency decomposition $A = A^+ + A^-$, positive/negative/net degrees, positive Laplacian
    $L^+$, opposing Laplacian $L_o$, repelling Laplacian $L_r$, quadratic form identities for
    $L_o$ and $L_r$, positive semidefiniteness of $L_o$, zero-mode $L_r \mathbf{1} = 0$ and
    indefiniteness of $L_r$, orthogonal spectral diagonalization, and global minimization of
    $\mathbf{x}^T L_r \mathbf{x}$ over spheres $\mathbf{x}^T \mathbf{x} = R$.
  - **Ground state energy and strong balance (Section IV and Appendix A, Theorems 1–3,
    Eqs. (11)–(13) and (35)–(43))**: complete spectrum of the $n$-complete all-negative graph
    $\hat{G}$, positive semidefiniteness of edge-flip shift matrices $L^{\mathrm{shift}}_{ij}$,
    Weyl's inequality lower bound $E^0(G) \ge -n$ (Theorem 1), Harary balance bridge and equality
    $E^0(G) = -n$ on strongly balanced $n$-complete signed graphs (Theorem 2), rank-two update
    $L^{\mathrm{switch}}$ under two-edge sign switching, spectral gap bound, strict increase
    $E^0(G_{\mathrm{frus}}) > -n$ for any positive and negative edge pair when
    $|V_1|, |V_2| > 2$ ($n > 4$, Theorem 3), sign-reshuffling null ensemble preservation
    (`signReshuffleEnsemble`), bi-polarization z-score $Z(G)$ (Eq. (13)), boundary sharpness on
    $K_3$, and joint non-vacuity on $K_6$.
  - **Higher-dimensional embeddings and Schoenberg dimension (Section V, Eqs. (14)–(33))**:
    regular $(n - 1)$-simplex geometry of the $(n - 1)$-dimensional SHEEP embedding of $\hat{G}$
    ($\langle \mathbf{a}_i, \mathbf{a}_j \rangle = -\frac{1}{n}$ for $i \ne j$,
    $\|\mathbf{a}_i - \mathbf{a}_j\|^2 = 2$; Eqs. (14)–(18)), additive rank-one distance
    decomposition $D(k) = \sum_{r < k} D(w_r)$, eigenvalue-sum identity
    $H_{\mathrm{norm}}(D(k)) = \sum_{r < k} \lambda_r$, global optimality of $k = n - 1$ for
    $\tilde{H}(D(k))$ on $\hat{G}$ (Eqs. (19)–(30)), full Schoenberg equivalence between negative
    type and Euclidean distance realizability (Eq. (31)), rank agreement with the
    $(n - 1) \times (n - 1)$ centered Gram matrix $C^*$ (`EuclideanGeometry.centeredGramMatrix`,
    Eq. (32)), minimal embedding dimension $k_{\min} = \mathrm{rank}(C^*)$ (`IsLeast`, Eq. (33)),
    and the three-node collinear example.
  - **Proximity attributes and node extremism (Section VI)**: sign-reshuffling null ensemble
    mean $\langle E_0 \rangle$, standard deviation $\sigma$, and bi-polarization z-score $Z(G)$
    (Section IV.B, Eq. (13)), symmetry, sign-flip invariance, $[-1, 1]$ bound, monotone
    agreement, and tie-free `ProbabilityTheory.kendallTauB` agreement for Kendall's $\tau$,
    threshold signed complete graphs, net-degree identity
    $\mathrm{deg}^-_i - \mathrm{deg}^+_i = -(L_r)_{ii}$, node extremism norm-squared sum
    $\sum_i \|\mathbf{x}_i\|^2 = k$, and uniform extremism on $\hat{G}$.
- **Numerical and empirical experiments**: Monte Carlo simulations on signed stochastic block
  models, signed configuration model simulations, empirical correlations on the Australian rainfall
  and US House of Representatives datasets, and illustrative figures in Appendix B are numerical
  evaluations rather than mathematical theorems and are not formalized.

## Module Map

- `Papers/arxiv_2302_07129/`: top-level import module re-exporting all formalization leaves.
- `Papers/arxiv_2302_07129/Defs.lean`: signed adjacency matrices, degrees, Laplacians, Hamiltonians,
  SHEEP embedding, generalized distance Hamiltonian, Kendall's $\tau$, and threshold signed graphs.
- `Papers/arxiv_2302_07129/Hamiltonian.lean`: Laplacian quadratic forms, positive semidefiniteness
  of $L_o$, indefiniteness of $L_r$, and spherical constraint minimization.
- `Papers/arxiv_2302_07129/StrongBalance.lean`: spectrum of $\hat{G}$, Theorem 1, Harary balance
  bridge, and Theorem 2.
- `Papers/arxiv_2302_07129/Frustration.lean`: two-edge switching update, Theorem 3, boundary
  sharpness on `Fin 3`, and witness on `Fin 6`.
- `Papers/arxiv_2302_07129/HigherDim.lean`: regular simplex embedding of $\hat{G}$ and global
  optimality of $k = n - 1$ for $\tilde{H}(D(k))$.
- `Papers/arxiv_2302_07129/Schoenberg.lean`: Schoenberg's criterion, minimal Euclidean embedding
  dimension $k_{\min} = \mathrm{rank}(C^*)$, and three-node collinear example.
- `Papers/arxiv_2302_07129/Applications.lean`: Kendall's $\tau$ properties, threshold signed graphs,
  node extremism identities, and the two-node verification witness for `## Formalization Notes`.
- `## Formalization Notes`: statement discrepancies and notational notes in
  `arXiv:2302.07129v1`.
