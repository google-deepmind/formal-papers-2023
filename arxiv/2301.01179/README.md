# A Fast Multipole Method for Axisymmetric Domains

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Michael J. Carley, *"A Fast Multipole Method for axisymmetric domains"* (`arXiv:2301.01179v1`, submitted 2023-01-03).

## Source & Attribution

- **Title**: *A Fast Multipole Method for axisymmetric domains*
- **Author(s)**: Michael J. Carley
- **Copyright**: Copyright © 2023 Michael J. Carley (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.01179 (`arXiv:2301.01179v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every formalizable mathematical definition, identity, recursion, operator symmetry, algorithm specification, convergent Taylor series expansion, and deterministic error bound in the compiled manuscript (`carley2023.tex`) is formalized faithfully:

- Section 2: cylindrical coordinate embedding into `EuclideanSpace ℝ (Fin 3)`, azimuthal ring sources, conjugate symmetry for real sources, modal Green's functions $G^{(n)}(r, r_1, x)$, Cohl–Tohline Fourier expansion, coordinate scaling invariance, and multi-ring modal summation.
- Section 2.1: uniform $2^\ell \times 2^\ell$ quadtree subdivision of $[0, L] \times [0, L]$ on canonical `Quadtree.Box` from `PaperLib.NumericalAnalysis.FastMultipole.Quadtree`, Morton Z-order indexing (`Quadtree.mortonEquiv`, `Quadtree.globalMortonIdx`), parent/ancestor/child relations, neighbor (`D`, `Quadtree.nearField`) and far-field (`S2L`, `Quadtree.interactionList`) interaction lists, source moments, multipole expansion, upward `M2M` shift, local expansion, downward `L2L` shift, and `S2L` operators.
- Section 2.2: forward/backward and outward/inward (`FO`, `BO`, `FI`, `BI`) `S2L` operators, four-quadrant symmetry reduction to $12$ canonical nonnegative shift offsets (`canonicalS2LPositiveOffsets`, `absOffset_mem_canonicalS2LPositiveOffsets`), and trivariate Taylor equivalence.
- Section 3 (, Algorithm 1 ): leaf initialization, upward `M2M` pass, downward `L2L` + four-quadrant `S2L` pass, and combined near-field direct + far-field local evaluation.
- Section 4: self-contained analytic geometric truncation error bounds (`norm_fmmModalField_sub_directModalField_le_analytic`, `tendsto_fmmModalField_atTop`) and the maximum relative modal error measure $\epsilon^{(n)}$ (, `relativeModalError_le`, `relativeModalError_le_analytic`, `tendsto_relativeModalError_atTop`). Experimental timing benchmarks and empirical floating-point plots on C/BLAS runs (lines 789–893) are outside deductive formalization scope.
- Appendix A: complete elliptic integral initial values for $G^{(0)}$ and $G^{(1)}$, three-term Legendre recurrence, backward-recursion rescaling, $C^\infty$-smoothness on the off-collision domain, convergent trivariate Taylor series (, `hasSum_trivariateTaylor_modalGreens`) and uniform geometric FMM remainder bounds (`abs_trivariateTaylorReal_sub_modalGreens_le_of_fmm_sep`), arbitrary-order derivative recursions for $(0, 0, k+1)$, $(1, 0, k)$, $(0, 1, k)$, and $(1, 1, k)$, the cylindrical Laplace PDE, and the repaired radial derivative recursions.

## Module Overview

- [`Papers/arxiv_2301_01179/`](Papers/arxiv_2301_01179/): Root umbrella importing all seven paper modules.
- [`Papers/arxiv_2301_01179/Quadtree.lean`](Papers/arxiv_2301_01179/Quadtree.lean): Uniform $2^\ell \times 2^\ell$ quadtree boxes on canonical `Quadtree.Box` from `PaperLib.NumericalAnalysis.FastMultipole.Quadtree`, Morton Z-order equivalence (`Quadtree.mortonEquiv`), parent/ancestor/child hierarchy, `D` and `S2L` interaction lists (`card_directList_eq_nine`, `card_s2lList_eq_twentySeven`, `card_canonicalS2LPositiveOffsets`, `absOffset_mem_canonicalS2LPositiveOffsets`), well-separation bounds (`s2lList_sep_boxCenter`), and multilevel tree partitioning (`fmm_tree_partition`).
- [`Papers/arxiv_2301_01179/Potential.lean`](Papers/arxiv_2301_01179/Potential.lean): Cylindrical embedding (`cylPoint`), ring sources and potentials (`ringSource`, `ringPotential`), conjugate symmetry characterization (`ringSource_im_eq_zero_of_conj_symm`), modal Green's function (`modalGreens`), Cohl–Tohline Fourier series (`hasSum_inv_dist_cohlTohline`, `modalGreens_eq_legendreQHalf`), symmetries, radial scaling (`modalGreens_scale`), and multi-ring summation (`sum_ringPotential_eq_fourier_directModalField`).
- [`Papers/arxiv_2301_01179/Moments.lean`](Papers/arxiv_2301_01179/Moments.lean): Source moments (`sourceMoments`), multipole expansion (`evalMultipole`), `M2M` upward shift (`m2mShift`, `m2mShift_eq_sourceMoments`), local expansion (`evalLocal`), `L2L` downward shift (`l2lShift`, `evalLocal_l2lShift`), `FO`/`BO`/`FI`/`BI` `S2L` operators (`s2lFO`, `s2lBO`, `s2lFI`, `s2lBI`), four-quadrant symmetry reduction (`s2lShift_eq_s2lFO_of_symm`), and trivariate Taylor equivalence (`evalLocal_s2lFO_trunc_eq_trivariateTaylor`).
- [`Papers/arxiv_2301_01179/Derivatives.lean`](Papers/arxiv_2301_01179/Derivatives.lean): Complete elliptic integral evaluations of $G^{(0)}$ and $G^{(1)}$ (`modalGreens_zero_eq_completeEllipticK`, `modalGreens_one_eq_completeElliptic`), three-term Legendre recurrence (`modalGreens_three_term_recurrence`), backward-recursion rescaling (`backwardRecursion_rescale_eq_modalGreens`), $C^\infty$-smoothness on `greensDomain`, and exact Leibniz recursions (`gnbar_zero_zero_succ`, `gnbar_one_zero_k`, `gnbar_zero_one_k`, `gnbar_one_one_k`).
- [`Papers/arxiv_2301_01179/LaplaceRecursion.lean`](Papers/arxiv_2301_01179/LaplaceRecursion.lean): Cylindrical Laplace PDE (`modalGreens_cylindrical_laplace`, `modalGreens_cylindrical_laplace_op`), repaired radial and source-radial recursions (`gnbar_add_two_left`, `gnbar_add_two_mid`), and concrete counterexample (`gnbar_add_two_left_unrepaired_ne_witness`).
- [`Papers/arxiv_2301_01179/Taylor.lean`](Papers/arxiv_2301_01179/Taylor.lean): Trivariate Taylor polynomials (`trivariateTaylorReal`, `trivariateTaylorHomog`), affine-slice directional derivatives (`iteratedDeriv_modalGreensVec_slice_div_factorial`), Lagrange/mean-value Taylor remainder bounds on segments (`abs_trivariateTaylorReal_sub_modalGreens_le_of_segment`), complex analyticity (`differentiableOn_modalGreensSliceC`), mode-uniform convergence of  (`hasSum_trivariateTaylor_modalGreens`), and uniform geometric FMM truncation error bounds (`abs_trivariateTaylorReal_sub_modalGreens_le_of_fmm_sep`).
- [`Papers/arxiv_2301_01179/Algorithm.lean`](Papers/arxiv_2301_01179/Algorithm.lean): Algorithm 1 upward and downward passes (`upwardMoments`, `downwardLocal`, `fmmModalField`), exactness under exact truncated Taylor expansions (`fmmModalField_eq_directModalField_of_taylorExact`), general and self-contained analytic geometric truncation error bounds (`norm_fmmModalField_sub_directModalField_le`, `norm_fmmModalField_sub_directModalField_le_analytic`, `tendsto_fmmModalField_atTop`), relative modal error (`relativeModalError`, `relativeModalError_le`, `relativeModalError_le_analytic`, `tendsto_relativeModalError_atTop`), and end-to-end concrete witnesses (`concrete_fmm_end_to_end_witness`, `concrete_fmm_off_center_witness`).

### Reusable Library Modules

- [`PaperLib/Analysis/SpecialFunctions/CompleteElliptic/Basic.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/CompleteElliptic/Basic.lean): Complete elliptic integrals $K(k)$ and $E(k)$ on $(-1, 1)$, symmetry, comparison bounds, local Lipschitz continuity, and strict inequalities.
- [`PaperLib/Analysis/SpecialFunctions/CompleteElliptic/Toroidal.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/CompleteElliptic/Toroidal.lean): Cohl–Tohline evaluations of $\mathfrak{Q}_{-1/2}(\chi)$ and $\mathfrak{Q}_{1/2}(\chi)$ for $\chi > 1$, three-term recurrence, exact first derivatives, zero-mode strict monotonicity, and $C^\infty$-smoothness on $(1, \infty)$.
- [`PaperLib/Analysis/SpecialFunctions/ToroidalLegendre/Basic.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/ToroidalLegendre/Basic.lean): Half-integer toroidal Legendre functions $\mathfrak{Q}_{n-1/2}(\chi)$ for $\chi > 1$, integral representation, positivity, continuity, and integration-by-parts identities.
- [`PaperLib/Analysis/SpecialFunctions/ToroidalLegendre/Asymptotics.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/ToroidalLegendre/Asymptotics.lean): Decay and integrability bounds for $\mathfrak{Q}_{n-1/2}(\chi)$ used in Cohl–Tohline Fourier series convergence.
- [`PaperLib/NumericalAnalysis/FastMultipole/Quadtree.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumericalAnalysis/LinearAlgebra/FastMultipole/Quadtree.lean): Uniform $2^\ell \times 2^\ell$ quadtree boxes (`Quadtree.Box`), parent/child hierarchy, Morton Z-order indexing (`Quadtree.mortonEquiv`, `Quadtree.globalMortonIdx`), neighbor (`Quadtree.nearField`) and far-field (`Quadtree.interactionList`) interaction lists.

## Formalization Notes

All references below are to the compiled manuscript `carley2023.tex` of Michael J. Carley, *"A Fast Multipole Method for axisymmetric domains"*, `arXiv:2301.01179v1` (submitted `2023-01-03`).

### 1. Omitted Axial Second-Derivative Term in  (Appendix A, lines 1181–1196)

- **Source statement**: In Appendix A, the cylindrical Laplace equation (, lines 1166–1177) is stated as
  $$\frac{1}{r}\frac{\partial}{\partial r}\left(r\frac{\partial G^{(n)}}{\partial r}\right) - \frac{n^2}{r^2}G^{(n)} + \frac{\partial^2 G^{(n)}}{\partial x^2} = 0.$$
  The subsequent display  (lines 1181–1196) states the radial derivative recursion for $\bar{g}^{(n)}_{i+2,j,k} = \frac{1}{(i+2)!\,j!\,k!}\frac{\partial^{i+j+k+2} G^{(n)}}{\partial r^{i+2}\partial r_1^j\partial x^k}$ as
  $$\bar{g}^{(n)}_{i+2,j,k} = \sum_{u=0}^{i} \frac{(-1)^u}{r^{u+1}} \frac{1}{(i+1)(i+2)} \left[\frac{(u+1)n^2}{r}\bar{g}^{(n)}_{i-u,j,k} - (i-u+1)\bar{g}^{(n)}_{i-u+1,j,k}\right],$$
  which omits the contribution from $\partial^2 G^{(n)} / \partial x^2$.
- **Note**: Differentiating $\partial_r^2 G^{(n)} + r^{-1}\partial_r G^{(n)} - n^2 r^{-2} G^{(n)} + \partial_x^2 G^{(n)} = 0$ $i$ times with respect to $r$, $j$ times with respect to $r_1$, and $k$ times with respect to $x$, and dividing by $(i+2)!\,j!\,k!$, introduces the axial second-derivative term
  $$-\frac{(k+1)(k+2)}{(i+1)(i+2)}\,\bar{g}^{(n)}_{i,j,k+2}.$$
- **Lean counterexample**: In [`Papers/arxiv_2301_01179/LaplaceRecursion.lean`](Papers/arxiv_2301_01179/LaplaceRecursion.lean), `Papers.arxiv_2301_01179.gnbarLaplaceRecursionUnrepaired` encodes the printed right-hand side, and `Papers.arxiv_2301_01179.gnbar_add_two_left_unrepaired_ne_witness` proves at the axisymmetric off-collision point $(n, i, j, k, r, r_1, x) = (0, 0, 0, 0, 1, 1, 3)$ (where $r > 0$, $r_1 > 0$, and $(r - r_1)^2 + x^2 = 9 > 0$) that
  $$\bar{g}^{(0)}_{0,0,2}(1, 1, 3) = \int_0^{2\pi} \frac{3\cdot 3^2 - (2 - 2\cos\theta_1 + 9)}{8\pi(2 - 2\cos\theta_1 + 9)^{5/2}}\,\mathrm{d}\theta_1 > 0,$$
  and therefore $\bar{g}^{(0)}_{2,0,0}(1, 1, 3) \neq \mathrm{gnbarLaplaceRecursionUnrepaired}(0, 0, 0, 0, 1, 1, 3)$.
- **Amended formalization**: `Papers.arxiv_2301_01179.gnbar_add_two_left` (and its $r_1$-swapped counterpart `Papers.arxiv_2301_01179.gnbar_add_two_mid`) proves the complete recursion including $-\frac{(k+1)(k+2)}{(i+1)(i+2)}\,\bar{g}^{(n)}_{i,j,k+2}$.

### 2. Intermediate Fourier Exponent Sign Slip in Section 2 (line 255; typographical slips on lines 238 and 246)

- **Source statement**: In Section 2, substituting the ring source Fourier series $s(\theta_1) = \sum_{n=-N}^{N} S^{(n)} \mathrm{e}^{\mathrm{i} n \theta_1}$ (, line 235) into the ring potential integral produces the intermediate display on line 255:
  $$\phi(r, \theta, z) = \sum_{n=-N}^{N} S^{(n)} \mathrm{e}^{-\mathrm{i} n \theta} \int_0^{2\pi} \frac{\mathrm{e}^{\mathrm{i} n \theta_1}}{4\pi R}\,\mathrm{d}\theta_1,$$
  before reverting to the positive exponent $S^{(n)} \mathrm{e}^{\mathrm{i} n \theta}$ in  (lines 264–267). Additionally, line 238 writes $\phi(r, z)$ omitting the azimuthal angle $\theta$, and line 246 writes $r_i^2$ in place of $r_1^2$ for the single ring of radius $r_1$ (restored to $r_1^2$ on line 257).
- **Note**: Under the $2\pi$-periodic change of variables $\theta_1 \mapsto \theta - \theta_1$, $\mathrm{e}^{\mathrm{i} n (\theta - \theta_1)} = \mathrm{e}^{\mathrm{i} n \theta} \mathrm{e}^{-\mathrm{i} n \theta_1}$, and since $R(\theta_1)$ is even in $\theta_1$, the integral of $\mathrm{e}^{-\mathrm{i} n \theta_1}/(4\pi R)$ equals $G^{(n)}(r, r_1, z - z_1)$, giving the factor $\mathrm{e}^{\mathrm{i} n \theta}$ rather than $\mathrm{e}^{-\mathrm{i} n \theta}$.
- **Lean counterexample**: In [`Papers/arxiv_2301_01179/Potential.lean`](Papers/arxiv_2301_01179/Potential.lean), `Papers.arxiv_2301_01179.ringPotential_ne_neg_exp_fourier_sum_witness` and `Papers.arxiv_2301_01179.ringPotential_ne_line255_witness` evaluate the real ring source $s(\theta_1) = \sin\theta_1$ ($N = 1$, $S^{(1)} = -\mathrm{i}/2$, $S^{(-1)} = \mathrm{i}/2$) at $(r, \theta, z) = (2, \pi/2, 0)$ and $(r_1, z_1) = (1, 0)$, proving that the negative-exponent sum equals $-G^{(1)}(2, 1, 0)$ whereas $\phi(2, \pi/2, 0) = G^{(1)}(2, 1, 0) \neq -G^{(1)}(2, 1, 0)$.
- **Amended formalization**: `Papers.arxiv_2301_01179.ringPotential_eq_fourier_sum` establishes the Fourier expansion with the positive exponent $\exp(\mathrm{i} n \theta)$ matching .
