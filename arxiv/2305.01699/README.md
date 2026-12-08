# On the Growth of Lebesgue Constants for Degree One Fekete Points in terms of the Dimension (`arXiv:2305.01699`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Len Bos, *"On the Growth of Lebesgue Constants for Degree One Fekete Points in terms of the Dimension"* (`arXiv:2305.01699`). Every definition, lemma, proposition, example, and remark in the paper is formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Notes on minor typographical and proof-step discrepancies encountered while formalizing Len Bos, *"On the Growth of Lebesgue Constants for Degree One Fekete Points in terms of the Dimension"* (`arXiv:2305.01699`, `Degree1.tex`). All theorem statements in the paper hold as stated.

### 1. Kronecker Factorization Remark in the Complex Torus Proof (`Degree1.tex:593`)

- **Location**: `Degree1.tex`, lines 593–601 (proof of the final proposition, `lebesgueConstant_complexTorus_sq_eq_sqrt` in [`ComplexTorus.lean`](Papers/arxiv_2305_01699/ComplexTorus.lean)).
- **Note**: The proof states *"using the fact that for $d + 1 = m^2$, $F_{d+1} = F_m \otimes F_m$"*. For $m \ge 2$, the discrete Fourier matrix $F_{m^2} = [\omega_{m^2}^{jk}]_{0 \le j, k < m^2}$ is not equal to the literal Kronecker product $F_m \otimes F_m$: writing $j = q_1 m + r_1$ and $k = q_2 m + r_2$ with $0 \le q_i, r_i < m$, one has
  $$\omega_{m^2}^{jk} = \omega_{m^2}^{r_1 r_2} \, \omega_m^{q_1 r_2 + r_1 q_2},$$
  which differs from $(F_m \otimes F_m)_{(q_1, r_1), (q_2, r_2)} = \omega_m^{q_1 q_2 + r_1 r_2}$ (and even after transposing tensor factors, carries the twiddle factor $\omega_{m^2}^{r_1 r_2}$).
- **Counterexample**: For $m = 2$, $(F_4)_{1, 1} = \exp(2\pi i / 4) = i$, whereas $(F_2 \otimes F_2)_{(0,1),(0,1)} = (-1)^{1 \cdot 1} = -1 \ne i$. This is formalized in `Papers.arxiv_2305_01699.fourierMatrix_four_ne_kronecker` in [`ComplexTorus.lean`](Papers/arxiv_2305_01699/ComplexTorus.lean).
- **Resolution**: The proposition statement $\Lambda_1(X_d; \mathbb{T}^d) = \sqrt{d + 1}$ for $d = m^2 - 1$ remains completely valid for the true Fourier matrix $F_{d+1}$. In `Papers.arxiv_2305_01699.lebesgueConstant_complexTorus_sq_eq_sqrt`, we prove the lower bound directly for $F_{m^2}$ using the chirp witness $\epsilon_{q m + r} = \omega_m^{-q r}$ and $z_j = \omega_{m^2}^{j (j \bmod m)}$, which yields $(F_{m^2} \boldsymbol{\epsilon})_j = m \, \omega_{m^2}^{j (j \bmod m)}$ for every $0 \le j < m^2$.

### 2. Minor Typographical Notes & Indexing Convention

- **Subscript in Section 1 (`Degree1.tex:210`)**: The concluding display of Section 1 ("$K$ a Simplex") writes $\Lambda_n(X; K) \equiv 1, \forall d \ge 1$ in place of $\Lambda_1(X; K) \equiv 1$ (since $n = 1$ throughout the paper). Formalized as `Papers.arxiv_2305_01699.lebesgueConstant_simplex_eq_one` in [`Simplex.lean`](Papers/arxiv_2305_01699/Simplex.lean).
- **Inner-product typo in Section 2 Remark (`Degree1.tex:316`)**: The intermediate algebraic expansion of $\|\mathbf{x}_i - \mathbf{x}_j\|_2^2$ prints $\mathbf{x}_i^t \mathbf{x}_j - 2 \mathbf{x}_i \mathbf{x}_j + \mathbf{x}_j^t \mathbf{x}_j$ instead of $\mathbf{x}_i^t \mathbf{x}_i - 2 \mathbf{x}_i^t \mathbf{x}_j + \mathbf{x}_j^t \mathbf{x}_j$; the next line evaluates it correctly to $1 - 2(-1/d) + 1 = 2(d+1)/d$. Formalized in `Papers.arxiv_2305_01699.regularSimplexPoints_dist_sq` in [`UnitBall.lean`](Papers/arxiv_2305_01699/UnitBall.lean).
- **Missing transpose in Section 3 Proof (`Degree1.tex:530`)**: The sign choice for $\mathbf{x}$ is printed as $x_j := \mathrm{sgn}(H_{d+1}\boldsymbol{\epsilon})_{j+1}$ rather than $\mathrm{sgn}(H_{d+1}^t \boldsymbol{\epsilon})_{j+1}$ as used on lines 526 and 533. Formalized with `H_{d+1}ᵀ *ᵥ ε` in `Papers.arxiv_2305_01699.lebesgueConstant_unitCube_kronecker_eq_sqrt` in [`Cube.lean`](Papers/arxiv_2305_01699/Cube.lean).
- **0-based indexing in Section 4 (`Degree1.tex:547`)**: Definition 4.1 prints $F_n := [\omega^{jk}]_{1 \le j, k \le n}$ with 1-based indices, whereas the subsequent construction in Section 4 (deleting the first column of $F_{d+1}$ so that the augmented Vandermonde matrix $[1, \mathbf{z}_1, \dots, \mathbf{z}_d]$ has $1 = \omega^0$ in column $0$) uses 0-based indexing $0 \le j, k < n$. The formalization adopts `Fin n` (0-based indexing $0 \le j, k < n$) in `Papers.arxiv_2305_01699.fourierMatrix` in [`ComplexTorus.lean`](Papers/arxiv_2305_01699/ComplexTorus.lean).

## Source & Attribution

- **Title**: *On the Growth of Lebesgue Constants for Degree One Fekete Points in terms of the Dimension*
- **Author(s)**: Len Bos
- **Copyright**: Copyright © 2023 Len Bos (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.01699 (`arXiv:2305.01699v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Modules

All declarations live inside `namespace Papers.arxiv_2305_01699` under [`Papers/arxiv_2305_01699/`](Papers/arxiv_2305_01699/):

- **[`Basic.lean`](Papers/arxiv_2305_01699/Basic.lean)** (`Degree1.tex:159–202`): Degree-one Vandermonde matrices `vdmMatrix` and determinants `vdmDet`, fundamental Lagrange polynomials `lagrangePoly`, Lebesgue functions `lebesgueFunction` and constants `lebesgueConstant`, Fekete sets `IsFeketeSet` (Definition 1) and Fejér sets `IsFejerSet` (Definition 2), the theorem `IsFejerSet.isFeketeSet` that every Fejér set is a Fekete set (proved via Hadamard's determinant inequality), the uniform upper bound `IsFejerSet.lebesgueConstant_le_sqrt` ($\Lambda_1(X; K) \le \sqrt{d + 1}$), and the unitary Vandermonde sum-of-squares identity.
- **[`Simplex.lean`](Papers/arxiv_2305_01699/Simplex.lean)** (`Degree1.tex:205–211`, Section 1): Non-degeneracy of the vertex Vandermonde determinant for any $d$-simplex `Affine.Simplex ℝ (EuclideanSpace ℝ (Fin d)) d`, identification of the degree-one Lagrange polynomials with barycentric coordinates, Fekete optimality of the simplex vertices `isFeketeSet_simplex`, and dimension-independent Lebesgue constant `lebesgueConstant_simplex_eq_one` ($\Lambda_1(X; K) = 1$).
- **[`UnitBall.lean`](Papers/arxiv_2305_01699/UnitBall.lean)** (`Degree1.tex:212–431`, Section 2): Recursive regular simplex matrix `regularSimplexMatrix` ($X_d$) and vertex family `regularSimplexPoints`, centroid identity `regularSimplexMatrix_transpose_mulVec_one` (Lemma 1), column Gram identity `regularSimplexMatrix_transpose_mul` (Lemma 2), row Gram identity `regularSimplexMatrix_mul_transpose` (Lemma 3), unit-sphere membership, equi-angular inner products $-1/d$, and squared edge lengths $2(d+1)/d$, barycentric/Lagrange representation (Lemma 4a), Fejér sum-of-squares identity (Lemma 4b), and the two-sided Lebesgue constant bound `lebesgueConstant_unitBall_bounds` ($\sqrt{d} \le \Lambda_1(X_d; \overline{B}_d) \le \sqrt{d + 1}$ for all $d \ge 1$, Proposition 1).
- **[`Cube.lean`](Papers/arxiv_2305_01699/Cube.lean)** (`Degree1.tex:432–539`, Section 3): Normalized Hadamard matrix point sets `hadamardCubePoints` on $[-1, 1]^d$, Fejér and Fekete optimality both on $[-1, 1]^d$ and on the circumball $B_d = \{\mathbf{x} \in \mathbb{R}^d : \|\mathbf{x}\|_2 \le \sqrt{d}\}$, explicit verification of the $d = 3$ tetrahedron example (`lebesgueConstant_unitCube_hadamardFour`: $\Lambda_1 = 2$), and exact attainment `lebesgueConstant_unitCube_kronecker_eq_sqrt` ($\Lambda_1(X_d; [-1, 1]^d) = \sqrt{d + 1}$) when $d = m^2 - 1$ admits a Kronecker-square Hadamard matrix $H_{d+1} = H_m \otimes H_m$.
- **[`ComplexTorus.lean`](Papers/arxiv_2305_01699/ComplexTorus.lean)** (`Degree1.tex:540–602`, Section 4): Discrete Fourier matrix `fourierMatrix` and torus nodes `fourierTorusPoints` on $\mathbb{T}^d = \{\mathbf{z} \in \mathbb{C}^d : |z_j| = 1\}$, Fejér and Fekete optimality on $\mathbb{T}^d$, and exact attainment `lebesgueConstant_complexTorus_sq_eq_sqrt` ($\Lambda_1(X_d; \mathbb{T}^d) = \sqrt{d + 1}$) whenever $d = m^2 - 1$ for any positive integer $m$.

See `## Formalization Notes` for formalization notes and minor discrepancies in the source preprint.
