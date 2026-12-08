# A Symmetric Multigrid-Preconditioned Krylov Subspace Solver for Stokes Equations

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of the mathematical algorithms, discrete domain operators, smoother symmetry theorems, recursive V-cycle preconditioner symmetry, and preconditioned SQMR algebraic identities from Tao and Sifakis (`arXiv:2312.10615`).

## Formalization Notes

All mathematical results in Yutian Tao and Eftychios Sifakis, *A Symmetric Multigrid-Preconditioned Krylov Subspace Solver for Stokes Equations* (`arXiv:2312.10615`, `MGPSQMR.tex`), hold as intended. Below we record five minor typographical discrepancies in the compiled LaTeX source that were clarified during formalization, each accompanied by an explicit finite-dimensional matrix example in `Papers/arxiv_2312_10615/ErrataExamples.lean`.

### 1. Right-Hand Side Vector in Theorem Statements (`\label{theorem1}`–`\label{theorem4}`)

- **Source location**: `MGPSQMR.tex`, lines 705, 738, 755, and 802.
- **Note**: Each theorem statement prints *"when $\mathbf{L}$ is symmetric and $\mathbf{x}^{(0)} = \mathbf{0}$, then $\mathbf{x}^{(n)} = \mathbf{C}\mathbf{x}^{(0)}$ and $\mathbf{C}$ is a symmetric matrix"*. Since $\mathbf{x}^{(0)} = \mathbf{0}$, $\mathbf{C}\mathbf{x}^{(0)}$ evaluates to $\mathbf{0}$, whereas the derivations immediately following each theorem (lines 731, 748, 788, and 865) establish linearity in the right-hand side vector $\mathbf{b}$, namely $\mathbf{x}^{(n)} = \mathbf{C}\mathbf{b}$.
- **Formalization & Counterexample**: Theorems 1–4 are formalized with $\mathbf{x}^{(n)} = \mathbf{C}\mathbf{b}$. `erratum1_rhs_vs_zero_init` verifies on $\mathbf{L} = [2]$, $\mathbf{P} = [1/2]$, and $\mathbf{b} = [4]$ that one step from $\mathbf{x}^{(0)} = \mathbf{0}$ produces $[2] = \mathbf{C}\mathbf{b} \neq \mathbf{C}\mathbf{x}^{(0)} = [0]$.

### 2. Summation Index in Binomial Expansion (`\label{sec:pDGS}`–`\label{sec:pVDV}`)

- **Source location**: `MGPSQMR.tex`, lines 731, 748, 788, 835, and 868.
- **Note**: In the expansion $\sum_{i=0}^{n-1}(\mathbf{I}-\mathbf{P}\mathbf{L})^i\mathbf{P}\mathbf{b} = \sum_{i=0}^{n-1}\sum_{j=0}^i \binom{i}{j}(-\mathbf{P}\mathbf{L})^i\mathbf{P}\mathbf{b}$, the inner summand is printed with exponent $i$ instead of $j$. Each power $(-\mathbf{P}\mathbf{L})^j\mathbf{P}$ is symmetric for every $j \ge 0$, so the symmetry conclusion is unaffected.
- **Formalization & Counterexample**: `one_sub_mul_pow_mul_right_eq_sum` proves the exact expansion with $(-\mathbf{P}\mathbf{L})^j\mathbf{P}$. `erratum2_binomial_exponent` verifies for $i = 1$, $\mathbf{L} = [1]$, and $\mathbf{P} = [2]$ that $(\mathbf{I} - \mathbf{P}\mathbf{L})^1\mathbf{P} = [-2] \neq [-4] = \sum_{j=0}^1 \binom{1}{j}(-\mathbf{P}\mathbf{L})^1\mathbf{P}$.

### 3. Intermediate Iterate in Symmetric Multiplicative Vanka

- **Source location**: `MGPSQMR.tex`, line 768.
- **Note**: The second half-step of symmetric multiplicative Vanka is printed as $\mathbf{x}^{(k+1)} = (\mathbf{I} - \mathbf{S}_{MV}^{(2)}\mathbf{L})\mathbf{x}^{(k)} + \mathbf{S}_{MV}^{(2)}\mathbf{b}$ with $\mathbf{x}^{(k)}$ in place of the intermediate iterate $\mathbf{x}^{(k+\frac{1}{2})}$, whereas line 781 substitutes $\mathbf{x}^{(k+\frac{1}{2})}$ into the second equation to obtain $\mathbf{P} = \mathbf{S}_{MV}^{(1)} + [\mathbf{S}_{MV}^{(1)}]^T - [\mathbf{S}_{MV}^{(1)}]^T\mathbf{L}\mathbf{S}_{MV}^{(1)}$.
- **Formalization & Counterexample**: `symMultVankaStep` composes the forward and reverse sweeps via $\mathbf{x}^{(k+\frac{1}{2})}$. `erratum3_single_sweep_vanka_not_symm` shows on the $2 \times 2$ symmetric positive definite matrix $\mathbf{L} = \begin{pmatrix} 2 & 1 \\ 1 & 2 \end{pmatrix}$ with coordinate selectors $\mathbf{C}_1 = [1, 0]$ and $\mathbf{C}_2 = [0, 1]$ that a single reverse sweep $\mathbf{S}_{MV}^{(2)}$ has $(0, 1)$ entry $-1/4$ and $(1, 0)$ entry $0$, hence is not symmetric.

### 4. Block-Level Iteration Matrix and Matching Boundary Sweeps

- **Source location**: `MGPSQMR.tex`, lines 835, 837, 846, 858, and 868.
- **Note**: Line 837 has a typographical $[\mathbf{x}_2, \mathbf{x}_2]^T$ on the left-hand side instead of $[\mathbf{x}_1, \mathbf{x}_2]^T$, and lines 835, 846, 858, and 868 write $(\mathbf{I} - \mathbf{P}\mathbf{L})^n$ for the boundary-block iteration matrix $(\mathbf{I} - \mathbf{P}_1\mathbf{L}_{11})^{n_1}$ on $V_1$. Furthermore, symmetry of the three-stage operator in Alg. 3 relies on applying the same symmetric boundary Vanka smoother ($\mathbf{P}_1, n_1$) before and after the interior distributive smoother ($\mathbf{P}_2, n_2$).
- **Formalization & Counterexample**: `integratedSmoothOp` and `isSymm_integratedSmoothOp` formalize the exact $2 \times 2$ block operator with matching boundary smoother parameters $(\mathbf{P}_1, n_1)$. `erratum4_unmatched_boundary_sweeps_not_symm` demonstrates on $\mathbf{L} = \begin{pmatrix} 2 & 1 \\ 1 & 2 \end{pmatrix}$ that omitting the post-smoothing Vanka step on $V_1$ breaks operator symmetry, whereas `integratedSmoothOp` is symmetric.

### 5. Triangular Part Naming in Distributive Gauss–Seidel

- **Source location**: `MGPSQMR.tex`, line 363 vs. line 713.
- **Note**: Section 3.1 (line 363) refers to $\tilde{\mathbf{G}}$ as the "upper triangular" component of $\mathbf{L}\mathbf{M}$, whereas Appendix A (line 713) defines $\tilde{\mathbf{G}}$ as the lower triangular part of $\mathbf{L}\mathbf{M}$, matching the forward sweep order $j = 1, 2, \dots$ in Alg. 2.
- **Formalization & Counterexample**: `dgsSweep_eq_residualStep` proves that forward-order `dgsSweep` inverts the lower-triangular part $\tilde{\mathbf{G}}$ of $\mathbf{L}\mathbf{M}$. `erratum5_dgs_lower_vs_upper_triangular` illustrates this on $\mathbf{L}\mathbf{M} = \begin{pmatrix} 2 & 0 \\ 1 & 2 \end{pmatrix}$.

## Source & Attribution

- **Title**: *A Symmetric Multigrid-Preconditioned Krylov Subspace Solver for Stokes Equations*
- **Author(s)**: Yutian Tao, Eftychios Sifakis
- **Copyright**: Copyright © 2023 Yutian Tao, Eftychios Sifakis (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.10615 (`arXiv:2312.10615v3`); DOI: https://doi.org/10.1016/j.camwa.2024.08.018; Computers & Mathematics with Applications Volume 172 , 15 October
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Mathematical scope**:
  - Formalizes all mathematical definitions, algorithms (`Alg. 1`–`Alg. 4`), lemmas (`Lemma 1`–`Lemma 2`), and theorems (`Theorem 1`–`Theorem 4`) in `MGPSQMR.tex`, together with the MAC staggered grid differential commutation identities, cell/DOF classification and coarsening rules (including 1-cell hollow-square channel closing), 2D MAC restriction/prolongation partition of unity, recursive V-cycle preconditioner symmetry, and MG-SQMR Krylov subspace containment and residual recurrences.
  - Sections 6–7 consist of empirical C++ benchmark plots and iteration/timing tables; their underlying mathematical mechanisms (such as channel closure under 2-to-1 cell coarsening) are formalized, while numerical benchmark figures are outside deductive theorem scope.

## Module Structure

| Module | Source Coverage (`MGPSQMR.tex`) | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2312_10615/DiscreteDomain.lean` | Sections 2, 3.1, 5 | `CellLabel`, `DofStatus`, `pressureStatus`, `velocityStatus`, `coarsenCellLabel`, `coarsenCellLabel_channel_closing`, `active_mem_V1_or_V2`, `not_isBoundaryDof_and_isInteriorDof`, `macDiv_macGrad`, `macLaplacian2D_macGradX`, `macLaplacian2D_macGradY`, `macRestrictP2D_const`, `macRestrictU2D_const`, `macRestrictV2D_const` |
| `Papers/arxiv_2312_10615/StationaryIteration.lean` | Section 3, Appendices A–D | `affineIter`, `affineIter_zero_init`, `affineIter_eq`, `residualStep`, `symmetrizedOperator`, `residualStep_comp`, `isSymm_symmetrizedOperator`, `neumannPrecondOp`, `isSymm_neumannPrecondOp`, `one_sub_mul_pow_mul_neumannPrecondOp_comm` |
| `Papers/arxiv_2312_10615/DistributiveSmoother.lean` | Section 3.1, Section 4, Appendix A | `stokesSaddleMatrix`, `penaltyStokesMatrix`, `distributiveMatrix`, `stokesSaddleMatrix_mul_distributiveMatrix_of_comm`, `distributiveMatrix_transpose_mul_symm`, `dgsSweep`, `dgsSweep_eq_residualStep`, `symDgsIter`, `symDgsPrecondOp`, `isSymm_symDgsPrecondOp`, `symDgs_symmetric` |
| `Papers/arxiv_2312_10615/VankaSmoother.lean` | Sections 3.2–3.3, Appendices B–D | `additiveVankaOp`, `additiveVankaOp_eq_additiveSchwarzPrecondInv`, `additiveVanka_symmetric`, `multVankaSweepOp`, `multVankaSweepOp_eq_one_sub_prod_mul_inv`, `transpose_multVankaSweepOp`, `symMultVanka_symmetric`, `integratedSmoothStep`, `integratedSmoothOp`, `isSymm_integratedSmoothOp`, `integratedSmooth_symmetric` |
| `Papers/arxiv_2312_10615/MultigridPreconditioner.lean` | Sections 2, 3, 4 | `VcycleHierarchy`, `vCycle`, `vCyclePrecondMatrix`, `vCycle_zero_init`, `VcycleHierarchy.IsSymmetricPrecond`, `VcycleHierarchy.isSymm_vCyclePrecondMatrix`, `isSymm_vCyclePrecondMatrix_cons_penalty_additiveVanka`, `MgSqmrState`, `mgSqmrIter`, `mgSqmr_krylov_containment`, `mgSqmr_true_residual_rec`, `mgSqmr_exact_of_quasi_residual_zero`, `stokesTwoLevelExample`, `stokesTwoLevelExample_vCyclePrecondMatrix_isSymm` |
| `Papers/arxiv_2312_10615/ErrataExamples.lean` | Appendices A–D, Section 3.1 | `erratum1_rhs_vs_zero_init`, `erratum2_binomial_exponent`, `erratum3_single_sweep_vanka_not_symm`, `erratum4_unmatched_boundary_sweeps_not_symm`, `erratum5_dgs_lower_vs_upper_triangular` |
| `Papers/arxiv_2312_10615/` | Umbrella export | Re-exports all six submodules above |
