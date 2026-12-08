# Optimal Density Compensation Factors for Bandlimited Fourier Reconstruction (`arXiv:2304.00094`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Melanie Kircheis and Daniel Potts, *"Optimal density compensation factors for the reconstruction of the Fourier transform of bandlimited functions"* (`arXiv:2304.00094`).

## Formalization Notes

The notes below record two mathematical discrepancies identified in the compiled LaTeX source (`doc.tex`) of Melanie Kircheis and Daniel Potts, *"Optimal density compensation factors for the reconstruction of the Fourier transform of bandlimited functions"* (`arXiv:2304.00094`), together with compiling Lean 4 counterexamples on genuine carriers and sharp amended theorems in [Errata.lean](Papers/arxiv_2304_00094/Errata.lean) and [Bandlimited.lean](Papers/arxiv_2304_00094/Bandlimited.lean).

---

### 1. Necessity of $|\mathcal{I}_{2\mathbf{M}}| \le N$ for Exact Quadrature Solvability (Proof of Theorem 2.1)

- **Source location**: `doc.tex`, Section 2, proof of Theorem 2.1, equation `\eqref{eq:exactness_cond_trig_poly}` (lines 379–380).
- **Source claim**: The proof states that an exact solution $\mathbf{w} \in \mathbb{C}^N$ to the linear system
  $$\mathbf{A}_{|\mathcal{I}_{2\mathbf{M}}|}^T \mathbf{w} = \mathbf{e}_{\mathbf{0}} \coloneqq (\delta_{\mathbf{0}, \mathbf{k}})_{\mathbf{k} \in \mathcal{I}_{2\mathbf{M}}}$$
  can only be found if the system is underdetermined with $|\mathcal{I}_{2\mathbf{M}}| \le N$.
- **Note**: While $|\mathcal{I}_{2\mathbf{M}}| \le N$ is necessary for $\mathbf{A}_{|\mathcal{I}_{2\mathbf{M}}|}^T$ to be surjective onto *all* right-hand sides in $\mathbb{C}^{|\mathcal{I}_{2\mathbf{M}}|}$, the specific right-hand side $\mathbf{e}_{\mathbf{0}}$ can lie in $\mathrm{range}(\mathbf{A}_{|\mathcal{I}_{2\mathbf{M}}|}^T)$ even when $N < |\mathcal{I}_{2\mathbf{M}}|$. Moreover, Theorem 2.1's implication from $\mathbf{A}_{|\mathcal{I}_{2\mathbf{M}}|}^T \mathbf{w} = \mathbf{e}_{\mathbf{0}}$ to exact trigonometric polynomial reconstruction holds regardless of whether $|\mathcal{I}_{2\mathbf{M}}| \le N$.
- **Counterexamples in Lean**:
  - `counterexample_underdetermined_d1_M2_N3` ([Errata.lean](Papers/arxiv_2304_00094/Errata.lean)): For $d = 1$ and $M = 2$, we have $|\mathcal{I}_{2\mathbf{M}}| = |\mathcal{I}_4| = 4$. Taking $N = 3 < 4$ equispaced nodes $x_j = j/3 \in [0, 1)$ ($j \in \{0, 1, 2\}$) and weights $w_j = 1/3$ satisfies `IsDoubleExactWeights 2 x w` (equivalently `(nfftMatrix 1 4 3 x)ᵀ *ᵥ w = e₀`) and yields exact Fourier reconstruction for all degree-$2$ trigonometric polynomials.
  - `counterexample_underdetermined_general` ([Errata.lean](Papers/arxiv_2304_00094/Errata.lean)): For any $d \ge 1$ and any even integer $M \ge 2$, taking $N = (2M - 1)^d < (2M)^d = |\mathcal{I}_{2\mathbf{M}}|$ equispaced nodes on $[0, 1)^d$ and uniform weights $w_{\mathbf{j}} = N^{-1}$ satisfies `IsDoubleExactWeights M x w`.
- **Amended statements in Lean**:
  - `repaired_exactness_cond_trig_poly`: `IsDoubleExactWeights M x w` is solvable in $\mathbf{w} \in \mathbb{C}^N$ if and only if $\mathbf{e}_{\mathbf{0}} \in \mathrm{range}\big((\mathrm{nfftMatrix}\;d\;(2M)\;N\;x)^T.\mathrm{mulVecLin}\big)$.
  - `card_double_le_of_surjective_transpose_mulVec` & `two_mul_pow_le_of_surjective_transpose_mulVec`: When $(\mathrm{nfftMatrix}\;d\;(2M)\;N\;x)^T.\mathrm{mulVecLin}$ is surjective onto all right-hand sides, $|\mathcal{I}_{2\mathbf{M}}| = (2M)^d \le N$ is indeed necessary.
  - `exact_trig_poly` ([TrigPoly.lean](Papers/arxiv_2304_00094/TrigPoly.lean)): Formalizes Theorem 2.1 without requiring the unnecessary hypothesis $|\mathcal{I}_{2\mathbf{M}}| \le N$.

---

### 2. Non-Absolute Convergence and Left-Endpoint Boundary Value in Remark 3.1

- **Source location**: `doc.tex`, Section 3.1, Remark 3.1, equations `\eqref{eq:fourier_series_exp}` and `\eqref{eq:operator_CF}` (lines 542–621).
- **Source claims**:
  1. For fixed $\mathbf{x} \in \mathbb{C}^d$ and $\mathbf{t} \in [-M/2, M/2)^d$, the sinc series
     $$e^{2\pi i \mathbf{t} \cdot \mathbf{x}} = \sum_{\boldsymbol{\ell} \in \mathbb{Z}^d} e^{2\pi i \mathbf{t} \cdot \mathbf{y}_{\boldsymbol{\ell}}} \, \mathrm{sinc}\big(M\pi(\mathbf{x} - \mathbf{y}_{\boldsymbol{\ell}})\big), \qquad \mathbf{y}_{\boldsymbol{\ell}} = M^{-1}\boldsymbol{\ell},$$
     is claimed to be "absolutely and uniformly convergent".
  2. Evaluating at $\mathbf{t} = \mathbf{k} \in \mathcal{I}_{\mathbf{M}}$ and $\mathbf{x} = \mathbf{x}_j$ is claimed to yield $(\mathcal{C}\mathcal{F})_{j, \mathbf{k}} = \mathbf{A}_{j, \mathbf{k}}$ for all $\mathbf{k} \in \mathcal{I}_{\mathbf{M}}$.
- **Note**:
  1. *Failure of absolute (and unconditional $\ell^1$) convergence*: Because $|\mathrm{sinc}(u)| = O(|u|^{-1})$, for any coordinate where $M x_r \notin \mathbb{Z}$ the coefficients decay only like $\|\boldsymbol{\ell}\|^{-1}$ along that axis and are not absolutely summable over $\mathbb{Z}^d$.
  2. *Boundary mismatch at $t_r = -M/2 \in \mathcal{I}_{\mathbf{M}}$*: Extending $\mathbf{t} \mapsto e^{2\pi i \mathbf{t} \cdot \mathbf{x}}$ periodically from $[-M/2, M/2)^d$ to $\mathbb{R}^d$ introduces a jump discontinuity along hyperplanes $t_r = -M/2$ whenever $e^{-\pi i M x_r} \ne e^{\pi i M x_r}$ (i.e., $M x_r \notin \mathbb{Z}$). Under symmetric partial sums $\lim_{L \to \infty} \sum_{\ell = -L}^L$, the 1D Fourier series converges at $t_r = -M/2$ to the Dirichlet midpoint $\frac{1}{2}(e^{-\pi i M x_r} + e^{\pi i M x_r}) = \cos(\pi M x_r)$ rather than $e^{-\pi i M x_r}$. Because $-M/2 \in [-M/2, M/2) \cap \mathbb{Z}$, boundary modes $\mathbf{k} \in \mathcal{I}_{\mathbf{M}}$ with $k_r = -M/2$ fail $(\mathcal{C}\mathcal{F})_{j, \mathbf{k}} = \mathbf{A}_{j, \mathbf{k}}$ whenever $M x_{j,r} \notin \mathbb{Z}$.
- **Counterexamples in Lean**:
  - `counterexample_remark31_not_summable` ([Errata.lean](Papers/arxiv_2304_00094/Errata.lean)): For $d = 1$, $M = 2$, $x_1 = 1/4$, and any $t \in \mathbb{R}$, proves both `¬ Summable (fun ℓ ↦ ‖...‖)` and `¬ Summable (fun ℓ ↦ ...)`.
  - `counterexample_remark31_boundary_mismatch` ([Errata.lean](Papers/arxiv_2304_00094/Errata.lean)): For $d = 1$, $M = 2$, $N = 1$, $x_0 = 1/4$, and the boundary mode $k = -1 = -M/2 \in \mathcal{I}_2$, proves that the symmetric rectangular Dirichlet partial sums `rectSymmPartialSum` converge to $\cos(\pi/2) = 0$, whereas `nfftMatrix 1 2 1 x 0 ⟨k, hk⟩ = -Complex.I ≠ 0`.
- **Amended statements in Lean**:
  - `repaired_remark31_fourier_series_exp` ([Errata.lean](Papers/arxiv_2304_00094/Errata.lean)) & `tendsto_rectSymmPartialSum_exp_Ico` / `tendsto_rectSymmPartialSum_exp_interior` ([Bandlimited.lean](Papers/arxiv_2304_00094/Bandlimited.lean)): For $\mathbf{x} \in \mathbb{R}^d$ and $\mathbf{t} \in [-M/2, M/2)^d$, the rectangular symmetric Dirichlet partial sums converge pointwise to $\prod_{r=1}^d \mathrm{remark31BoundaryVal}\;M\;t_r\;x_r$, which equals $e^{2\pi i \langle \mathbf{t}, \mathbf{x} \rangle}$ for every interior frequency $\mathbf{t} \in (-M/2, M/2)^d$ and equals $\cos(\pi M x_r)$ in any coordinate where $t_r = -M/2$.
  - `repaired_remark31_operator_CF` ([Errata.lean](Papers/arxiv_2304_00094/Errata.lean)) & `tendsto_rectSymmPartialSum_CF_eq_nfftMatrix` ([Bandlimited.lean](Papers/arxiv_2304_00094/Bandlimited.lean)): For $\mathbf{k} \in \mathcal{I}_{\mathbf{M}}$, the rectangular symmetric partial sums of $(\mathcal{C}\mathcal{F})_{j, \mathbf{k}}$ converge to $\mathbf{A}_{j, \mathbf{k}}$ if and only if for every coordinate $r$ with $k_r = -M/2$, we have $M x_{j, r} \in \mathbb{Z}$ (in particular, for all interior modes $\mathbf{k} \in (-M/2, M/2)^d$ and for all $\mathbf{k} \in \mathcal{I}_{\mathbf{M}}$ when $M \mathbf{x}_j \in \mathbb{Z}^d$).

## Source & Attribution

- **Title**: *Optimal density compensation factors for the reconstruction of the Fourier transform of bandlimited functions*
- **Author(s)**: Melanie Kircheis, Daniel Potts
- **Copyright**: Copyright © 2023 Melanie Kircheis, Daniel Potts (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.00094 (`arXiv:2304.00094v2`); Fourteenth International Conference on Sampling Theory and Applications (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized Content**:
  - **Section 2 (`TrigPoly.lean`)**: Symmetric multi-index grids $\mathcal{I}_{\mathbf{M}}$ and $\mathcal{I}_{2\mathbf{M}}$, multivariate trigonometric polynomials on $\mathbb{T}^d$, the nonequispaced Fourier matrix $\mathbf{A}$, exact Fourier coefficient reconstruction from doubled-grid quadrature weights (Theorem 2.1, together with the exact difference-grid equivalence), normal equations of the second and first kind (minimum-norm and least-squares characterizations), and global equivalence of the Frobenius minimization problem $\min_{\mathbf{w}} \|\mathbf{A}^* \mathrm{diag}(\mathbf{w}) \mathbf{A} - \mathbf{I}\|_{\mathrm{F}}^2$ with $\mathbf{S}\mathbf{w} = \mathbf{b}$.
  - **Section 3.1 & Remark 3.1 (`Bandlimited.lean`, `FourierKernel.lean`)**: Convolution reproducing formula via the $d$-dimensional de la Vallée Poussin kernel, uniform $\ell^1(\mathbb{Z}^d)$ summability and continuity of the $1$-periodization $\tilde{f}(\mathbf{x}) = \sum_{\mathbf{r} \in \mathbb{Z}^d} f(\mathbf{x} + \mathbf{r})$ for bandlimited $f \in L^1(\mathbb{R}^d) \cap C_0(\mathbb{R}^d)$, equality of torus Fourier coefficients with $\hat{f}(\mathbf{k})$, finite trigonometric polynomial representation and exact reconstruction of $\hat{f}(\mathbf{k})$ from $\tilde{f}(\mathbf{x}_j)$, and rectangular symmetric Dirichlet partial sum convergence for $\mathcal{C}\mathcal{F}$.
  - **Section 3.2, Remark 3.2 & Example 4.2 (`SincSampling.lean`)**: Bandlimited extension $\tilde{h}$, nonequispaced sinc matrix $\mathbf{C}_{\mathrm{n}}$, characterization and impossibility of $|\mathcal{I}_{\mathbf{M}}| \cdot \mathbf{C}_{\mathrm{n}} \mathbf{W} = \mathbf{I}_N$ (for non-equispaced nodes and for $N > M^d$ nodes in $[-1/2, 1/2)^d$), strict global optimality and uniqueness of the Greengard–Lee–Inati least-squares weights, multivariate Shannon–Whittaker–Kotelnikov sampling on $L^2([-M/2, M/2)^d)$, operator factorization $\mathbf{C}_{\mathrm{n}} = \mathcal{C}\mathcal{C}^*$, and the 2D tensorized triangular pulse $f(\mathbf{x}) = b^2 \mathrm{sinc}^2(b\pi x_1)\mathrm{sinc}^2(b\pi x_2)$ with its finite periodization.
  - **Source Statement Discrepancies (`Errata.lean`, `## Formalization Notes`)**: Compiling counterexamples on genuine carriers and sharp amended theorems for two mathematical discrepancies in the compiled source.
- **Outside Scope**: Numerical NFFT/CG iterations on the $64 \times 64$ Shepp–Logan phantom (Example 4.1), plotted figures, and empirical relative-error tables in Section 4 are not formalized.

## Module Structure

| Module | Source Section | Main Declarations |
|:--- |:--- |:--- |
| [Papers/arxiv_2304_00094/](Papers/arxiv_2304_00094/) | Root umbrella | Re-exports all five formalization modules |
| [TrigPoly.lean](Papers/arxiv_2304_00094/TrigPoly.lean) | Section 2 | `multiIndexBox`, `fourierExp`, `trigPoly`, `trigPolyCont`, `nfftMatrix`, `IsDoubleExactWeights`, `IsDiffExactWeights`, `exact_trig_poly`, `exact_trig_poly_mulVec`, `isDoubleExactWeights_of_secondKindNormal`, `norm_sq_le_of_secondKindNormal`, `firstKindNormal_iff_isLeastSquaresSol`, `wcfSystemMatrix`, `isMin_frobenius_iff_wcfSystem` |
| [FourierKernel.lean](Papers/arxiv_2304_00094/FourierKernel.lean) | Preliminaries | `halfOpenFreqCube`, `openFreqCube`, `dSinc`, `equispacedGrid`, `fourierIntegral_prod_euclidean`, `fourierInv_indicator_halfOpenFreqCube`, `triangularPulse1D`, `fourierInv_triangularPulse1D`, `fourier_sinc_sq` |
| [Bandlimited.lean](Papers/arxiv_2304_00094/Bandlimited.lean) | Section 3.1, Remark 3.1 | `deLaValleePoussinKernel`, `eq_convolution_deLaValleePoussin`, `summable_comp_zLatticeVec_of_bandlimited`, `periodizeBandlimited`, `mFourierCoeff_periodizeBandlimited`, `periodizeBandlimited_eq_trigPoly`, `reconstr_exact_bandlimited`, `rectSymmPartialSum`, `remark31BoundaryVal`, `tendsto_rectSymmPartialSum_exp_Ico`, `tendsto_rectSymmPartialSum_CF_eq_nfftMatrix` |
| [SincSampling.lean](Papers/arxiv_2304_00094/SincSampling.lean) | Section 3.2, Remark 3.2, Example 4.2 | `bandlimitedExt`, `integral_bandlimitedExt_mul_exp`, `nonequiSincMatrix`, `not_exists_weights_of_sinc_ne_zero`, `not_exists_weights_of_card_gt_pow`, `greengardWeights`, `existsUnique_greengard_frobenius_min`, `greengardWeights_eq_pinv`, `scaledFreqBasis`, `shannon_whittaker_kotelnikov`, `hasSum_sinc_mul_sinc`, `sincOperator`, `sincOperator_comp_adjoint_eq_nonequiSincMatrix`, `tensorTriangularSpectrum`, `tensorTriangularSpatial`, `fourierInv_tensorTriangularSpectrum`, `periodizeBandlimited_tensorTriangularSpatial` |
| [Errata.lean](Papers/arxiv_2304_00094/Errata.lean) | Statement discrepancies | `counterexample_underdetermined_d1_M2_N3`, `counterexample_underdetermined_general`, `repaired_exactness_cond_trig_poly`, `counterexample_remark31_not_summable`, `counterexample_remark31_boundary_mismatch`, `repaired_remark31_fourier_series_exp`, `repaired_remark31_operator_CF` |

## Building & Checking

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2304_00094'
lake exe axioms --module 'Papers.arxiv_2304_00094'
```
