# Numerical Approximation of Andrews Plots with Optimal Spatial-Spectral Smoothing

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Mitchell Rimerman and Nate Strawn, *Numerical Approximation of Andrews
Plots with Optimal Spatial-Spectral Smoothing* (`arXiv:2304.13239`).

## Source & Attribution

- **Title**: *Numerical Approximation of Andrews Plots with Optimal Spatial-Spectral Smoothing*
- **Author(s)**: Mitchell Rimerman, Nate Strawn
- **Copyright**: Copyright © 2023 Mitchell Rimerman, Nate Strawn (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.13239 (`arXiv:2304.13239v1`); arXiv math.NA
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Axiom footprint**: Every declaration in `Papers.arxiv_2304_13239` uses only standard Lean
  axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero external megatheorems and zero
  conjecture axioms.
- **Repaired statements**: Two source discrepancies (`Theorem 1` requiring vanishing imaginary
  parts for $\mathbb{R}$-linear isometries into $\ell^2(\mathbb{Z}; \mathbb{C})$, and the
  `Theorem 2` proof block size $B_\alpha^{\mathcal{E}}(N+1) \oplus B_\alpha^{\mathcal{O}}(N)$)
  have explicit formalized counterexamples and sharp repairs documented in
  [Formalization Notes](#formalization-notes).
- **Numerical dataset plots**: Figures `fig1`–`fig12` (`numericalAndrews.tex:54-753`, `plots/`) are
  empirical visualizations on the Iris, Wisconsin Breast Cancer, and Diabetes datasets and contain
  no mathematical definitions or theorem statements; all mathematical envelope-band results in
  Section 4 are formalized in `EnvelopeBands.lean`.

## Module Map (`namespace Papers.arxiv_2304_13239`)

- [`Papers/arxiv_2304_13239/`](Papers/arxiv_2304_13239/): top-level entry module re-exporting all
  13 submodules.
- [`DataMatrixSVD.lean`](Papers/arxiv_2304_13239/DataMatrixSVD.lean): Section 1.4 data matrix `dataMatrix`, left singular
  basis `leftSingularBasis`, zero-padded singular values `sigmaPad`, zigzag bijection `intEquivNat`,
  standard basis `lpZBasis`, and diagonal operator `diagLpZOp`.
- [`IsometryOptimality.lean`](Papers/arxiv_2304_13239/IsometryOptimality.lean): `Lemma 1` (`lemIsoFac`, `lemIsoFac_complex`,
  `isoOfBasis`), `Theorem 1` counterexample (`thm1_complex_counterexample`), and sharp trace bounds
  and unique minimizer characterization (`thm1_quadForm_lower_bound`, `thm1_lower_bound`,
  `thm1_attained`, `thm1_quadForm_unique_minimizer`, `thm1_unique_minimizer`, `thm1_hermitian_l2Z`,
  `thm1_quadForm_hermitian_l2Z`).
- [`SpatialSpectralForm.lean`](Papers/arxiv_2304_13239/SpatialSpectralForm.lean): Fourier sequence isometry `fourierSeqCLM`
  and spatial-spectral quadratic variation `spatialSpectralQuadForm` on `AddCircle.Sobolev 1 1`
  (`tsum_fourierDiff_sq_eq_integral`, `spatialSpectralQuadForm_eq_h1Energy`).
- [`AndrewsMMQV.lean`](Papers/arxiv_2304_13239/AndrewsMMQV.lean): Section 2 `Corollary 1` (`corMMQV_lower_bound`,
  `corMMQV_attained`, `corMMQV_attained_of_pairs`, `corMMQV_unique_minimizer`) on
  `AddCircle.Sobolev 1 1`.
- [`EnvelopeBands.lean`](Papers/arxiv_2304_13239/EnvelopeBands.lean): Section 4 convex-hull preservation and envelope band
  containment (`mem_convexHull_range_lp_ae_envelope`, `mem_convexHull_range_sobolev_envelope`,
  `andrewsPlot_convexHull_in_envelope_bands`, `andrewsPlot_isometry_convexHull_in_envelope_bands`,
  `envelopeBands_witness`).
- [`EvenOddIsometry.lean`](Papers/arxiv_2304_13239/EvenOddIsometry.lean): unitary even-odd equivalence `evenOddIsometry` on
  $\ell^2(\mathbb{Z}; \mathbb{C})$ and orthogonal direct sums `prodDirectOp` of unbounded operators.
- [`EvenOddOperators.lean`](Papers/arxiv_2304_13239/EvenOddOperators.lean): half-line Jacobi operators `opEven`, `opOdd`,
  whole-line operator `wholeLineSSQVOp`, and Section 3 `Lemma 2` (`lemEvenOdd_spectral`,
  `spatialSpectralQuadForm_eq_re_inner`, `lemEvenOdd_quadForm`, `lemEvenOdd`).
- [`JacobiFiniteSection.lean`](Papers/arxiv_2304_13239/JacobiFiniteSection.lean): finite-section Jacobi matrices
  `finiteEvenMat`, `finiteOddMat`, `Lemma 3` (`lemDiscSpec`), and `Lemma 4` (`lemEigVec_even`,
  `lemEigVec_odd`, `lemEigVec`).
- [`SSQVEigenbasis.lean`](Papers/arxiv_2304_13239/SSQVEigenbasis.lean): Sobolev lifting `sobolevOfSSQVDomain`, ordered
  eigenbasis `ssqvEigenbasis`, strict monotonicity of `ssqvEigenvalue`, and Sobolev eigenvectors
  `ssqvEigenSobolev`.
- [`TruncatedSSQV.lean`](Papers/arxiv_2304_13239/TruncatedSSQV.lean): truncated operator `truncSSQVOp α N`, exact block
  decomposition (`truncSSQVOp_evenPad`, `truncSSQVOp_oddPad`), $(N + 1) \oplus N$ block-size
  repair (`truncSSQVOp_block_size_repair`), and truncated eigenfunctions (`truncSSQVEigenSobolev`).
- [`MMSSQVMinimizer.lean`](Papers/arxiv_2304_13239/MMSSQVMinimizer.lean): `mmssqv`, `mmssqv_lower_bound`, `mmssqv_attained`,
  `mmssqv_unique_minimizer`, and `eq_sum_sign_ssqvEigenSobolev_of_minimizer`.
- [`TruncatedConvergence.lean`](Papers/arxiv_2304_13239/TruncatedConvergence.lean): merge-tag stabilization
  (`truncMergeTag_eventually_inl`, `truncMergeTag_eventually_inr`), eigenvalue convergence
  (`tendsto_truncSSQVEigenvalue`), and sign-aligned $H^1 / L^2 / C^0$ eigenvector convergence
  (`exists_sign_aligned_tendsto_truncSSQVEigenSobolev`, `tendsto_truncSSQVEigenSobolev_canonical`).
- [`SSQVApproximation.lean`](Papers/arxiv_2304_13239/SSQVApproximation.lean): Section 3 `Theorem 2` (`thm2`,
  `thm2_of_minimizer`) and Section 5 optimal sign-choice counts (`OptimalMMSSQVIsometry`,
  `signFlipSetoid`, `optimalSignChoices_card`, `optimalSignChoices_quotient_card`).

## Statement Correspondence (`numericalAndrews.tex`)

| Paper Reference | `numericalAndrews.tex` Lines | Formalized Declarations |
| --- | --- | --- |
| `Lemma 1` (`lemIsoFac`) | `156-162` | `lemIsoFac`, `lemIsoFac_complex`, `isoOfBasis` |
| `Theorem 1` (`thm1,eqnIsoFac`) | `174-184` | `thm1_complex_counterexample` (disproof), `thm1_lower_bound`, `thm1_attained`, `thm1_unique_minimizer`, `thm1_hermitian_l2Z` (sharp repairs) |
| `Corollary 1` (`corMMQV`) | `241-255` | `corMMQV_lower_bound`, `corMMQV_attained`, `corMMQV_attained_of_pairs`, `corMMQV_unique_minimizer` |
| `Lemma 2` (`lemEvenOdd`) | `330-356` | `lemEvenOdd`, `lemEvenOdd_quadForm`, `lemEvenOdd_spectral`, `spatialSpectralQuadForm_eq_re_inner` |
| `Theorem 2` (`thm2`) | `387-416` | `truncSSQVOp_block_size_repair` (proof block-size repair), `thm2`, `thm2_of_minimizer` |
| `Lemma 3` (`lemDiscSpec`) | `420-422` | `lemDiscSpec`, `finiteEvenEigenvalue_down_tendsto`, `finiteOddEigenvalue_down_tendsto` |
| `Lemma 4` (`lemEigVec`) | `534-545` | `lemEigVec`, `lemEigVec_even`, `lemEigVec_odd` |
| Section 4 (Envelope Bands) | `640-755` | `andrewsPlot_convexHull_in_envelope_bands`, `andrewsPlot_isometry_convexHull_in_envelope_bands`, `envelopeBands_witness` |
| Section 5 (Sign Multiplicity) | `756-766` | `OptimalMMSSQVIsometry`, `signFlipSetoid`, `optimalSignChoices_card`, `optimalSignChoices_quotient_card` |

## Upstream PaperLib Infrastructure

Reusable paper-independent foundations in `PaperLib/`:

- **Added for this formalization**:
  `PaperLib.Analysis.Spectral.JacobiOperator.{DiscreteEigenbasis,ConfiningOperators,FiniteSection,TridiagonalInterlacing}`
- **Reused from upstream `PaperLib`**:
  - `PaperLib.Analysis.Matrix.CompactSVD` and `PaperLib.Analysis.Matrix.Interlacing`
  - `PaperLib.Analysis.Sobolev.AddCircle.Basic` and `PaperLib.Analysis.Sobolev.AddCircle.Algebra`
  - `PaperLib.Analysis.UnboundedOperator.EssentialSelfAdjoint`

## Formalization Notes

Source paper: Mitchell Rimerman, Nate Strawn, *Numerical Approximation of Andrews Plots with Optimal
Spatial-Spectral Smoothing*, `arXiv:2304.13239` (publication date `2023-04-25`, source file
`numericalAndrews.tex`).

This note records source statements that fail as written under the stated hypotheses together with
verified Lean 4 counterexamples and sharp repairs, as well as minor typographic corrections
encountered during formalization.

### Repaired Statements and Formalized Counterexamples

1. **Complex vs. real inner-product / Hermitian condition in `Theorem 1`**
   (`numericalAndrews.tex:174-184`, `arXiv:2304.13239`):
   - **Compiled claim**: States that if $\Phi : \mathbb{R}^d \to \ell^2(\mathbb{Z})$ is a linear
     isometry and $A$ is a self-adjoint positive semi-definite operator with eigenvalues
     $0 \le \lambda_1 \le \lambda_2 \le \cdots$, then
     $\sum_{i=1}^n \langle A \Phi x_i, \Phi x_i \rangle \ge \sum_{j=1}^d \lambda_j \sigma_j(X)^2$,
     with equality characterizing minimizers when singular values are distinct and positive.
   - **Discrepancy**: In the paper's setting, $\ell^2(\mathbb{Z})$ denotes the complex sequence space
     $\ell^2(\mathbb{Z}; \mathbb{C})$ (used for complex Fourier coefficients $\hat{f}_k \in \mathbb{C}$),
     whereas $\Phi$ is an $\mathbb{R}$-linear map from $\mathbb{R}^d$. An unrestricted
     $\mathbb{R}$-linear isometry $\Phi : \mathbb{R}^d \to \ell^2(\mathbb{Z}; \mathbb{C})$ need not
     preserve the complex inner product (hence $\{\Phi u_j\}$ need not be $\mathbb{C}$-orthonormal):
     $\mathbb{R}$-orthonormality only enforces $\operatorname{Re} \langle \Phi u_j, \Phi u_k \rangle_{\mathbb{C}} = \delta_{jk}$.
   - **Formalized counterexample (`Papers.arxiv_2304_13239.thm1_complex_counterexample` in
     `Papers/arxiv_2304_13239/IsometryOptimality.lean`)**: For $d = 2$, $n = 2$, data vectors
     $x_0 = (2, 0)$ and $x_1 = (0, 1)$ (singular values $2 > 1 > 0$), diagonal self-adjoint
     operator $A = \operatorname{diag}(k^2 + 1)_{k \in \mathbb{Z}}$ on $\ell^2(\mathbb{Z}; \mathbb{C})$
     (with eigenvalues $\lambda_0 = 1$, $\lambda_1 = 2$, $\ldots$), and the genuine
     $\mathbb{R}$-linear isometry $\Phi(y_1, y_2) = (y_1 + i y_2) e_0$, all standing and local
     hypotheses hold, yet
     $$\sum_{i=0}^{1} \operatorname{Re}\langle A \Phi x_i, \Phi x_i \rangle_{\mathbb{C}} = 5 < 6 = \sum_{j=0}^{1} \lambda_j(A)\,\sigma_j(X)^2.$$
   - **Sharp repair**: Add the vanishing-imaginary-part hypothesis
     $\operatorname{Im} \langle \Phi y, \Phi z \rangle_{\mathbb{C}} = 0$ for all $y, z \in \mathbb{R}^d$
     (equivalently, Hermitian symmetry $(\Phi y)(-k) = \overline{(\Phi y)(k)}$, which automatically
     holds for Fourier coefficients of real-valued $L^2([0, 1])$ / $H^1$ Andrews plots via
     `inner_fourierSeqCLM_im` and `inner_im_zero_of_hermitian_l2Z`). Under this sharp condition,
     both the trace lower bound and unique-minimizer characterization hold cleanly
     (`thm1_quadForm_lower_bound`, `thm1_lower_bound`, `thm1_attained`,
     `thm1_unique_minimizer`, `thm1_hermitian_l2Z`, `thm1_quadForm_hermitian_l2Z`).

2. **Truncated block dimensions in the proof of `Theorem 2`**
   (`numericalAndrews.tex:406-409`, proof of `\label{thm2}`, `arXiv:2304.13239`):
   - **Compiled text**: Writes the truncated operator $B_\alpha^{(N)}$ (defined on modes
     $-N \le k \le N$, dimension $2N + 1$) as the direct sum $B_\delta^{\mathcal{E}}(N) \oplus B_\delta^{\mathcal{O}}(N)$,
     having total dimension $2N$ and subscript $\delta$ instead of $\alpha$.
   - **Discrepancy**: The even-symmetry subspace on $\{-N, \ldots, N\}$ includes the $k = 0$
     frequency in addition to the $N$ symmetric pairs $\{k, -k\}$ ($1 \le k \le N$), giving dimension
     $N + 1$ rather than $N$. Thus the core of $B_\alpha^{(N)}$ decomposes as
     $B_\alpha^{\mathcal{E}}(N + 1) \oplus B_\alpha^{\mathcal{O}}(N)$, matching the total dimension
     $(N + 1) + N = 2N + 1$.
   - **Formalized counterexample and repair (`truncSSQVOp_evenPad`, `truncSSQVOp_oddPad`, and
     `truncSSQVOp_block_size_repair` in `Papers/arxiv_2304_13239/TruncatedSSQV.lean`)**: For
     $\alpha = 1$ and $N = 1$, $\psi_0 = e_{-1} + 2 e_0 + e_1 \neq 0$ satisfies
     $B_1^{(1)} \psi_0 = \psi_0$; $B_1^{\mathcal{E}}(2) \oplus B_1^{\mathcal{O}}(1)$ has dimension
     $3 = 2 \cdot 1 + 1$ and trace $8$, whereas $B_1^{\mathcal{E}}(1) \oplus B_1^{\mathcal{O}}(1)$
     has dimension $2 \neq 3$, trace $5 \neq 8$, and neither $1 \times 1$ block admits eigenvalue $1$.
     All convergence conclusions of `Theorem 2` hold with the repaired $(N + 1) \oplus N$
     decomposition (`thm2`, `thm2_of_minimizer`).

### Minor Typographical and Boundary Notes

- `numericalAndrews.tex:67`: Writes `"orthonormal basis of \R^n"` where `"orthonormal basis of \R^d"`
  is intended.
- `numericalAndrews.tex:90`: Writes $u_2^T x$ and $b_1 \cos(2\pi t) - b_1 \sin(2\pi t)$ where
  $u_3^T x$ and $b_1 \cos(2\pi t) - a_1 \sin(2\pi t)$ are intended.
- `numericalAndrews.tex:205,211`: In the proof of `Theorem 1`, writes $\psi_i$ for $\varphi_i$ at
  line 205 and has a repeated $\lambda_i$ summation index at line 211.
- `numericalAndrews.tex:479`: Writes $k \ge N$ in an index inequality where $N \ge k$ is intended.
- `numericalAndrews.tex:766` (`Section 5`): States there are $2^{d-1}$ possible optimal plots. Under
  distinct positive singular values ($\alpha > 0$, $n \ge 1$), there are $2^d$ distinct optimal
  $L^2$-isometric MMSSQV embeddings in `OptimalMMSSQVIsometry α x` (`optimalSignChoices_card`);
  the count $2^{d-1}$ holds for $d \ge 1$ modulo global sign flip $\Phi \leftrightarrow -\Phi$
  under `signFlipSetoid α x` (`optimalSignChoices_quotient_card`).
