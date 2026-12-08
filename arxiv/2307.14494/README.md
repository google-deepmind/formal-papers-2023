# Finding Roots of Complex Analytic Functions via Generalized Colleague Matrices

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization under standard Lean axioms of:

- **Authors**: Hanwen Zhang and Vladimir Rokhlin
- **Title**: *Finding roots of complex analytic functions via generalized colleague matrices*
- **Publication**: *Advances in Computational Mathematics* **50**, 71 (2024), DOI `10.1007/s10444-024-10174-z`
- **Source**: `arXiv:2307.14494v4` (`main.tex`)
- **Entry module**: [`Papers/arxiv_2307_14494/`](Papers/arxiv_2307_14494/)

## Formalization Notes

The notes below record two discrepancies identified while formalizing Hanwen Zhang and Vladimir Rokhlin, *Finding roots of complex analytic functions via generalized colleague matrices* (`arXiv:2307.14494`, `main.tex`), along with the corresponding Lean counterexamples and amended theorems.

### 1. Self-Adjointness Hypothesis in Complex Lanczos Orthogonalization

- **Source location**: Section 2.3, `\label{lem:lanczos}` (`main.tex`, lines 315–337).
- **Note**: The lemma assumes that $Z \in \mathbb{C}^{m \times m}$ is complex symmetric ($Z = Z^T$) and states that, provided the $w$-weighted complex orthogonalization process (`\label{eq:mult}`–`\label{eq:normal}`) does not break down, the generated vectors $q_0, q_1, \ldots, q_n \in \mathbb{C}^m$ satisfy $[q_i, q_j]_w = 0$ for all $i \ne j$. When the weight vector $w \in \mathbb{C}^m$ is non-constant, unweighted symmetry $Z = Z^T$ does not imply self-adjointness $[Z u, v]_w = [u, Z v]_w$ with respect to the weighted bilinear form $[u, v]_w = \sum_{k=1}^m w_k u_k v_k$ (which requires $(W Z)^T = W Z$ for $W = \mathrm{diag}(w)$). Consequently, the three-term recurrence can lose $w$-orthogonality at step $j = 2$, yielding $[q_0, q_2]_w \ne 0$. (In Section 3.2.1, `Z = \mathrm{diag}(z_1, \ldots, z_m)` is diagonal, so $W Z = Z W$ holds automatically.)
- **Lean counterexample**: `Complex.exists_counterexample_lanczos_unsymmetric_weights` in [`ComplexLanczos.lean`](Papers/arxiv_2307_14494/ComplexLanczos.lean) constructs $m = 3$, $w = (1, 2, 1)^T$, $b = (1, 0, 0)^T$, and the symmetric tridiagonal matrix
  $$Z = \begin{pmatrix} 0 & 1 & 0 \\ 1 & 0 & 1 \\ 0 & 1 & 0 \end{pmatrix}$$
  with $Z^T = Z$, verifies that the Lanczos recurrence does not break down through step $2$, and proves $[q_0, q_2]_w = -(\sqrt{2})^{-1} \ne 0$ and that no choice of square-root branches yields a $w$-orthonormal three-term Lanczos sequence.
- **Amended formalization**: `Complex.isComplexOrthonormal_of_lanczos_recurrence`, `Complex.isComplexOrthonormal_lanczosVec`, and `Complex.exists_lanczos_orthonormal_three_term` in [`ComplexLanczos.lean`](Papers/arxiv_2307_14494/ComplexLanczos.lean) replace $Z = Z^T$ with $w$-self-adjointness $\forall u, v,\, [Z u, v]_w = [u, Z v]_w$ (characterized by `(Matrix.diagonal w * Z).IsSymm` in `Complex.weightedBilin_mulVec_eq_iff_isSymm` and satisfied unconditionally by diagonal matrices in `Complex.weightedBilin_diagonal_mulVec_symm`).

### 2. Subdiagonal Index in the Piecewise Representation of $A$

- **Source location**: Section 2.4, Eq. `\label{eq:structA}` (`main.tex`, lines 346–360).
- **Note**: In Eq. `\label{eq:structA}`, the entries of a complex symmetric matrix $A \in \mathbb{C}^{n \times n}$ with $A + p q^T$ lower Hessenberg are written in terms of its diagonal $d$ and superdiagonal $\tau_k = a_{k, k+1}$ ($1 \le k \le n - 1$) with the $j = i - 1$ branch printed as $a_{ij} = \tau_i$. Because $A = A^T$, the subdiagonal entry at $(i, i - 1)$ is $a_{i, i-1} = a_{i-1, i} = \tau_{i-1}$ (as noted in the proof on line 363; moreover, $\tau_n$ is out of bounds when $i = n$). Similarly, in `\label{lem:triang}`, Eq. `\label{eq:triang}` writes $b_{ij} = \gamma_i$ for $j = i - 1$, whereas under Section 4.1's indexing $\gamma_k = b_{k+1, k}$ ($1 \le k \le n - 1$) the entry at $(i, i - 1)$ is $\gamma_{i-1}$.
- **Lean counterexample**: `Matrix.exists_counterexample_tridiag_subdiag_index` in [`RankOneHessenberg.lean`](Papers/arxiv_2307_14494/RankOneHessenberg.lean) constructs a $3 \times 3$ complex symmetric matrix $A$ and nonzero vectors $p, q \in \mathbb{C}^3$ with $A + p q^T$ lower Hessenberg whose superdiagonal entries are $\tau_0 = 1$ and $\tau_1 = 2$ (0-indexed), and proves $A_{1, 0} = \tau_0 \ne \tau_1$.
- **Amended formalization**: `Matrix.symm_apply_of_add_vecMulVec_isLowerHessenberg` and `Matrix.eq_symmFromGenerators_of_isSymm_of_isLowerHessenberg` in [`RankOneHessenberg.lean`](Papers/arxiv_2307_14494/RankOneHessenberg.lean) use the shifted index $\tau_{i-1}$ (`τ ⟨j, _⟩` for `(j : ℕ) + 1 = (i : ℕ)`) and prove the exact five-branch entrywise formula and generator reconstruction.

## Source & Attribution

- **Title**: *Finding roots of complex analytic functions via generalized colleague matrices*
- **Author(s)**: Hanwen Zhang, Vladimir Rokhlin
- **Copyright**: Copyright © 2023 Hanwen Zhang, Vladimir Rokhlin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.14494 (`arXiv:2307.14494`); DOI: https://doi.org/10.1007/s10444-024-10174-z; Adv Comput Math 50, 71 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization establishes under standard Lean axioms all mathematical theorems, algebraic generator representations, and exact-arithmetic root-capture guarantees in Sections 2–6 of `arXiv:2307.14494`:

- Maximum modulus principle on compact domains and axis-aligned squares, affine scaling, and four-subsquare dyadic subdivision.
- Complex symmetric bilinear forms $[u, v]_w = \sum_{j=1}^m w_j u_j v_j$, complex quasi-norms, linear independence of complex orthonormal vectors, $w$-self-adjointness, and three-term complex Lanczos orthogonalization.
- Generator representations of complex symmetric plus rank-one lower Hessenberg matrices and lower triangular matrices, and $2 \times 2$ complex orthogonal eliminators.
- Generalized colleague matrices $C = A + e_n q^T$ for arbitrary three-term polynomial bases, eigenvalue-root equivalence, and characteristic-polynomial identity, together with complex Lanczos polynomial bases on discrete nodes, first-step breakdown for symmetric square-boundary quadrature weights, and exact-arithmetic reorthogonalization.
- The $O(n)$ generator-based complex orthogonal QR step, rounding-error correction when $\|p q^T\|$ is large, explicit Wilkinson shifts, trailing-submatrix deflation, and diagonal eigenvalue readout.
- Weighted basis matrices $G_{ij} = \sqrt{\tilde{w}_i} P_j(z_i)$, normal equations and Euclidean least-squares optimality of $c = R^{-1} Q^H g$, non-adaptive and adaptive quadtree rootfinding, Newton refinement, and the step-size error indicator $\eta(\hat{z}) = \|f(\hat{z})/f'(\hat{z})\|$.

As noted in the paper itself (Sections 3.2.2, 4, 6, and 7), empirical condition-number plots for random weights, floating-point runtime measurements, and open backward-stability conjectures for complex orthogonal QR are experimental observations or open problems rather than proved theorems, and are therefore outside the formalization scope.

## Module Structure

| Module | Paper Section | Content |
|:--- |:--- |:--- |
| [`MaximumPrinciple.lean`](Papers/arxiv_2307_14494/MaximumPrinciple.lean) | Section 2.2, Section 5 | Maximum modulus principle on compact sets and squares, `squareDomain`, `unitSquare`, `extendedSquareDomain`, `squareAffine`, dyadic `subSquareCenter` partition. |
| [`ComplexBilinear.lean`](Papers/arxiv_2307_14494/ComplexBilinear.lean) | Section 2.3 | Complex weighted bilinear form `[u, v]_w`, quasi-norm `[u]_w`, `IsComplexOrthonormal`, linear independence, and $w$-self-adjointness `(Matrix.diagonal w * Z).IsSymm`. |
| [`ComplexLanczos.lean`](Papers/arxiv_2307_14494/ComplexLanczos.lean) | Section 2.3 | Three-term complex Lanczos recurrence, branch-independence, `w`-self-adjointness counterexample, and constructive complex orthonormality. |
| [`ComplexRotations.lean`](Papers/arxiv_2307_14494/ComplexRotations.lean) | Section 2.4 | $2 \times 2$ complex orthogonal eliminators `planarComplexRot`, `complexEliminator`, and $(k, k+1)$-plane embeddings `planeOrthogonal` in $\mathrm{SO}_n(\mathbb{C})$. |
| [`RankOneHessenberg.lean`](Papers/arxiv_2307_14494/RankOneHessenberg.lean) | Section 2.4, Section 4.1 | `Matrix.IsLowerHessenberg`, `Matrix.symmFromGenerators`, entrywise characterizations of complex symmetric plus rank-one lower Hessenberg/triangular matrices, and subdiagonal index counterexample. |
| [`ColleagueMatrix.lean`](Papers/arxiv_2307_14494/ColleagueMatrix.lean) | Section 3.1 | `Polynomial.IsThreeTermPolyBasis`, `Matrix.colleagueMatrix`, eigenvalue-root equivalence, and characteristic-polynomial identity `charpoly_colleagueMatrix`. |
| [`LanczosBasis.lean`](Papers/arxiv_2307_14494/LanczosBasis.lean) | Section 3.2.1, Section 5.1 | `Complex.lanczosPoly`, three-term polynomial basis construction, symmetric square-side breakdown, `reorthogonalize`, and quadratic witness on `frontier unitSquare`. |
| [`ComplexPlaneProd.lean`](Papers/arxiv_2307_14494/ComplexPlaneProd.lean) | Sections 4.1–4.2 | Adjacent-plane complex orthogonal suffix products `planeSuffixProd`, Hessenberg restoration, and sub-subdiagonal inference. |
| [`ComplexQRSweep.lean`](Papers/arxiv_2307_14494/ComplexQRSweep.lean) | Sections 4.1–4.3 | $O(n)$ generator-based superdiagonal elimination sweep, large-`‖p q^T‖` rounding correction, reverse rotation back to Hessenberg form, and similarity invariance. |
| [`ComplexQRShift.lean`](Papers/arxiv_2307_14494/ComplexQRShift.lean) | Section 4.4 | Explicit Wilkinson shift `wilkinsonShift2x2`, shifted QR compatibility, trailing-submatrix deflation, eigenvalue readout, and $3 \times 3$ non-Hermitian witness. |
| [`Rootfinding.lean`](Papers/arxiv_2307_14494/Rootfinding.lean) | Sections 5–6 | Weighted basis matrix `G`, QR least-squares optimality, non-adaptive and adaptive quadtree root-capture soundness, Newton step and `newtonStepError`, and benchmark polynomials. |
