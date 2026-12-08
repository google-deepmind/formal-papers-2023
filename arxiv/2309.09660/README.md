# Formalization of *A family of stabilizer-free virtual elements on triangular meshes* (`arXiv:2309.09660v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A family of stabilizer-free virtual elements on triangular meshes*
- **Author(s)**: Xuejun Xu, Shangyou Zhang
- **Copyright**: Copyright © 2023 Xuejun Xu, Shangyou Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.09660 (`arXiv:2309.09660`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all analytical definitions, function spaces, interpolation operators, well-posedness proofs, optimal-order error estimates, unit-square benchmark convergence theorems, and standard-VEM theoretical comparisons in `main.tex` (`arXiv:2309.09660v2`, submitted `2023-09-18`), proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero extra axioms.

In Section 4 (`Numerical test`), the benchmark PDE Eq. (4.1) on $\Omega = (0, 1)^2$, uniform triangular meshes (Figure 4), unconditional $H^2$-regularity, $O(N^{-k})$ / $O(N^{-(k+1)})$ asymptotic convergence, and the theoretical analysis of standard VEM (Eq. (4.2), Eqs. (4.3), (4.5)–(4.6), and Eqs. (4.4), (4.7)) are formally proved; the floating-point numerical error and condition-number tables (Tables 1–10) and heuristic harmonic-enrichment experiments from `[Berrone]` are empirical numerical test data.

## Reusable `PaperLib` Foundations

General conforming planar Sobolev and nodal-interpolation prerequisites extracted for this formalization live in `PaperLib/NumericalAnalysis/FiniteElement/ConformingMesh/`:

- [`PlanarSobolevKernel.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumericalAnalysis/FiniteElement/ConformingMesh/PlanarSobolevKernel.lean): Isometric transport of $W^{m,p}$ spaces, planar Lipschitz domain regularity on bounded convex opens, punctured-disk connectivity, and polynomial characterization of $\ker(\nabla^{k+1}_{\mathrm{weak}})$.
- [`BrambleHilbert.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumericalAnalysis/FiniteElement/ConformingMesh/BrambleHilbert.lean): Local degree-$k$ ($k \ge 1$) simplicial Lagrange nodal interpolation, Peetre compactness on `refTriangle2D`, and shape-regular $L^2$/$H^1$ element error bounds.
- [`Interpolation.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumericalAnalysis/FiniteElement/ConformingMesh/Interpolation.lean): Equispaced edge polynomial uniqueness, $W^{k+1,2}(\Omega) \cap H^1_0(\Omega)$ boundary trace vanishing up to pinch/fan vertices, and shared-point continuity across conforming mesh elements.
- [`GlobalInterpolation.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumericalAnalysis/FiniteElement/ConformingMesh/GlobalInterpolation.lean): Global conforming nodal interpolants (`globalNodalInterpW1p0`, `globalNodalInterpConvex`), global $O(h^{k+1})$ / $O(h^k)$ bounds, uniform-mesh instantiation, and sharpness counterexamples.

## Module Structure

- [`Papers/arxiv_2309_09660/`](Papers/arxiv_2309_09660/): Root module re-exporting all formalization modules under `Papers.arxiv_2309_09660`.
- [`MacroElement.lean`](Papers/arxiv_2309_09660/MacroElement.lean): Hsieh–Clough–Tocher (HCT) 3-split (`hctSubTriangle`, `hctMesh`, `hctRefinedMesh`), boundary trace space $\mathbb{B}_k(\partial K)$ (`boundaryPolySpace`, Eq. (1.3)), local HCT space $\mathbb{V}_k(K)$ (`hctLocalSpace`, Eq. (1.7), Figure 1), barycentric center hat $\phi_{\mathbf{x}_0}$ (`hctBarycenterHat`, `hctBarycenterMul`, Eq. (2.6), Figure 2), and local gradient projection $\Pi^\nabla_K$ (`localHctGradInterp`, Eq. (1.8), Eq. (2.1)).
- [`BoundaryElimination.lean`](Papers/arxiv_2309_09660/BoundaryElimination.lean): Simplicial frontier and facet traces, weak Laplacian `HasWeakLaplacian`, local virtual element space $\tilde{V}_k(K)$ (`localVemSpace`, `localVemSpaceEquiv`), and local injectivity of $\Pi^\nabla_K$ (`localHctGradInterp_injective_on_localVemSpace`).
- [`GlobalHctMesh.lean`](Papers/arxiv_2309_09660/GlobalHctMesh.lean): Global HCT macro-mesh (`globalHctMesh`), conforming zero-boundary HCT space (`globalHctZeroSpace`), canonical Sobolev/L² embeddings (`globalHctZeroToW1p`, `globalHctZeroToW1p0`, `globalHctZeroToL2`), Lagrange inclusion (`lagrangeZeroToGlobalHctZero`), and edge-compatible gluing (`globalHctZeroOfLocalFamily`).
- [`WellPosedness.lean`](Papers/arxiv_2309_09660/WellPosedness.lean): Global virtual element space $\tilde{V}_h$ (`globalVemSpace`, Eq. (1.3)), global HCT projection $\Pi_h^\nabla$ (`globalHctGradInterp`), discrete space $V_h$ (`vemInterpSpace`, Eq. (1.4)), Lemma 2.1 (`globalHctGradInterp_lagrangeZero`, `globalHctGradInterp_injective`), and Lemma 2.2 (`existsUnique_sfVemSolution`, `sfVemSolution`, `existsUnique_sfVemTildeSolution`, `sfVemTildeSolution`, Eq. (1.6)).
- [`Convergence.lean`](Papers/arxiv_2309_09660/Convergence.lean): Degree monotonicity (`lagrangeZeroCastLE`), Galerkin orthogonality (`sfVem_galerkin_orthogonality`), Céa best approximation (`sfVem_cea_best_approx`), Theorem 3.1 (`sfVem_h1_error_bound`, Eq. (3.1)), dual $H^2$-regularity predicate (`HasDualH2Regularity`, Eq. (3.2)), and Theorem 3.2 (`sfVem_l2_error_bound`, Eq. (3.3)).
- [`UnitSquareRegularity.lean`](Papers/arxiv_2309_09660/UnitSquareRegularity.lean): Unconditional Dirichlet $H^2$-regularity on $(0, 1)^2$ via Fourier sine expansion (`exists_wkp2_isWeakSolutionDirichlet_unitSquareOpen`) and verification of the Section 4 benchmark `benchmarkExactFun` ($u(x,y) = \sin(\pi x)\sin(\pi y)$, Eq. (4.1)).
- [`UnitSquareBenchmark.lean`](Papers/arxiv_2309_09660/UnitSquareBenchmark.lean): Unconditional `hasDualH2Regularity_unitSquareOpen`, uniform-mesh $O(N^{-k})$ / $O(N^{-(k+1)})$ convergence (`sfVem_h1_error_bound_uniformTriMesh`, `sfVem_l2_error_bound_uniformTriMesh`, `tendsto_sfVem_h1_error_uniformTriMesh`, `tendsto_sfVem_l2_error_uniformTriMesh`), Section 4 benchmark bounds (`sfVem_benchmark_h1_error_bound_uniformTriMesh`, `sfVem_benchmark_l2_error_bound_uniformTriMesh`), and non-degeneracy witness (`sfVemSolution_benchmark_ne_zero`).
- [`StandardComparison.lean`](Papers/arxiv_2309_09660/StandardComparison.lean): $k = 1$ exact coincidence with $P_1$ Lagrange FEM (`localVemSpace_one_eq_poly`, `vemInterpSpace_one_eq_lagrangeZero`), $k \ge 2$ dimension deficit (`finrank_lagrangeZeroSpace_lt_globalVemSpace_of_two_le`), and standard VEM $H^1$ projection $\Pi_h^1$ (`stdH1Proj`, Eq. (4.2), `stdH1Proj_green_identity`, `finrank_ker_stdH1Proj`, `exists_nonconst_localVemSpace_stdH1Proj_eq_zero`).
- [`StandardDofComparison.lean`](Papers/arxiv_2309_09660/StandardDofComparison.lean): Standard VEM vertex, edge, and barycentric moment DOFs (`StdDofIdx`, `StdDofScaling`, `stdDof`, `stdDofEquiv`, Eqs. (4.3), (4.5)–(4.6)) and $h^\alpha$-scaled stabilizers (`stdStabilizer`, `stdScaledStabilizer`, `stdStabilizedLocalForm`, Eqs. (4.4), (4.7), coercivity `exists_pos_mul_norm_gradient_sq_le_stdStabilizedLocalForm`, `refTriangle2D_k2_stdComparison_witness`).
- [Formalization Notes](#formalization-notes): Compiled source discrepancies (`None.`).

## Formalization Notes

**Title**: *A family of stabilizer-free virtual elements on triangular meshes*
**Authors**: Xuejun Xu, Shangyou Zhang
**Source**: `main.tex` (`arXiv:2309.09660v2`)
