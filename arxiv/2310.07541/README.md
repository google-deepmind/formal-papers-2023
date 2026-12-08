# Formalization of `arXiv:2310.07541v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Building Hierarchies of Semiclassical Jacobi Polynomials for Spectral Methods in Annuli* (`arXiv:2310.07541v2`), verified completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record five localized typographical or algebraic discrepancies identified in `annulus-ops.tex` (`arXiv:2310.07541v2`) during formalization. Each entry cites the exact compiled source location, states the discrepancy, gives a compiling Lean counterexample satisfying the source assumptions, and identifies the amended statement formalized in Lean 4.

### 1. Phase sign in the polar formula for $2\bar{\partial}$

- **Source location**: `annulus-ops.tex`, Section 4, line 991 (`arXiv:2310.07541v2`).
- **Note**: Line 991 prints
  $$2\bar{\partial} = \partial_x + \mathrm{i}\partial_y = \mathrm{e}^{-\mathrm{i}\theta}\left(\partial_r + \frac{\mathrm{i}}{r}\partial_\theta\right)$$
  with a negative exponent $-\mathrm{i}\theta$ instead of $+\mathrm{i}\theta$. Since $z = r\mathrm{e}^{\mathrm{i}\theta}$ implies $\partial_x + \mathrm{i}\partial_y = \mathrm{e}^{\mathrm{i}\theta}\left(\partial_r + \frac{\mathrm{i}}{r}\partial_\theta\right)$, the printed sign disagrees on anti-holomorphic functions such as $g(z) = \bar{z}$.
- **Counterexample**: In `Papers.arxiv_2310_07541.two_mul_conjWirtingerDeriv_ne_printed_polar` (`Papers/arxiv-2310.07541/PlanarHarmonic.lean`), for $g(z) = \bar{z}$ at $r = 1, \theta = \pi / 2$ ($z = \mathrm{i}$), the true value $2\bar{\partial} g(\mathrm{i}) = 2$ differs from the printed expression $\mathrm{e}^{-\mathrm{i}\pi/2}\left(\partial_r + \mathrm{i}\partial_\theta\right)(r\mathrm{e}^{-\mathrm{i}\theta}) = 2\mathrm{e}^{-2\mathrm{i}\cdot(\pi/2)} = -2$.
- **Formalization**: Formalized with $\mathrm{e}^{+\mathrm{i}\theta}$ in `Papers.arxiv_2310_07541.two_mul_conjWirtingerDeriv_polar` (`Papers/arxiv-2310.07541/PlanarHarmonic.lean`).

### 2. Radial argument typo in the fourth identity of Lemma 4.4

- **Source location**: `annulus-ops.tex`, Section 4, Lemma 4.4, line 1000 (`arXiv:2310.07541v2`).
- **Note**: The middle expression of the fourth identity on line 1000 prints
  $$\bar{\partial}[\bar{z}^m f(\tau)] = \bar{z}^{m-1}\bigl(m f(r^2) - t r^2 f'(r^2)\bigr) = \bar{z}^{m-1}(\tau - t)^{1-m}\frac{\mathrm{d}}{\mathrm{d}\tau}\bigl[(\tau - t)^m f(\tau)\bigr],$$
  evaluating $f$ and $f'$ at $r^2$ rather than at $\tau = (1 - r^2)/(1 - \rho^2)$ (the right-hand expression in line 1000 is consistent with $f(\tau)$ and $f'(\tau)$).
- **Counterexample**: In `Papers.arxiv_2310_07541.conjWirtingerDeriv_conj_mul_annularTau_ne_printed_middle` (`Papers/arxiv-2310.07541/PlanarHarmonic.lean`), for $m = 1$, $f = \mathrm{id}$, $\rho = 1/2$, $t = 4/3$, and $z = 1$ ($r = 1$, $\tau = 0$), the true derivative evaluates to $-4/3$ whereas the printed middle expression evaluates to $1 - 4/3 = -1/3$.
- **Formalization**: Formalized with $f(\tau)$ and $f'(\tau)$ in `Papers.arxiv_2310_07541.conjWirtingerDeriv_conj_pow_succ_mul_annularTau` and `Papers.arxiv_2310_07541.conjWirtingerDeriv_conj_pow_mul_annularTau` (`Papers/arxiv-2310.07541/PlanarHarmonic.lean`).

### 3. Transposed basis placement in the Chebyshev–ultraspherical Euler differentiation relation

- **Source location**: `annulus-ops.tex`, Section 5.1, line 1229 (`arXiv:2310.07541v2`).
- **Note**: Line 1229 prints
  $$\left[r^2 \frac{\partial^2}{\partial r^2} + r \frac{\partial}{\partial r}\right]\mathbf{C}^{(2)}(r_\rho) = \mathbf{T}(r_\rho) D,$$
  transposing the roles of $\mathbf{C}^{(2)}(r_\rho)$ and $\mathbf{T}(r_\rho)$. Because $R$ converts $\mathbf{T}(r_\rho) = \mathbf{C}^{(2)}(r_\rho) R$ and Algorithm 5.1 (line 1244) acts on the right-hand side in the $\mathbf{C}^{(2)}$ basis via $R$ and combines $D - m^2 R + \lambda X^2 R$, the differential operator maps $\mathbf{T}(r_\rho)$ to $\mathbf{C}^{(2)}(r_\rho) D$:
  $$\left[r^2 \frac{\partial^2}{\partial r^2} + r \frac{\partial}{\partial r}\right]\mathbf{T}(r_\rho) = \mathbf{C}^{(2)}(r_\rho) D.$$
  (For $n \ge 2$, $[r^2 \partial_r^2 + r \partial_r] C^{(2)}_n(r_\rho)$ has degree $n$ while the printed right-hand side truncated with the 5-banded matrix $D$ from Algorithm 5.1 already fails on the first nonconstant degree-1 mode.)
- **Counterexample**: In `Papers.arxiv_2310_07541.printedEulerDiffRelation_forces_col_one` and `Papers.arxiv_2310_07541.erratum3_dirichlet_annulus_counterexample` (`Papers/arxiv-2310.07541/ChebyshevFourier.lean`), taking $\rho = 1/2$ forces inconsistent values on column $j = 1$ ($12 \neq 3$ and $4 \neq 1/4$), and applying the printed form on $u(r) = T_2(r_{1/2}) - T_0(r_{1/2})$ at $r = 3/4$ yields $192 \neq 36$.
- **Formalization**: Formalized with $\mathbf{T}(r_\rho)$ on the left and $\mathbf{C}^{(2)}(r_\rho) D$ on the right in `Papers.arxiv_2310_07541.eulerRadialDiff_eval_chebyshev_T_annularChebCoord` and `Papers.arxiv_2310_07541.chebyshevFourierSystemMatrix_mulVec_eq_iff` (`Papers/arxiv-2310.07541/ChebyshevFourier.lean`).

### 4. Sine-branch index $j = 0$ in rows 1–3 of the spectral element matrix $A_m$

- **Source location**: `annulus-ops.tex`, Section 6, defining equation for $A_m$, lines 1550–1552 (`arXiv:2310.07541v2`).
- **Note**: Rows 1–3 of the spectral element matrix $A_m$ (Section 6, lines 1550–1552) evaluate the basis functions at $(1, 0)$ and $(\rho, 0)$ with hardcoded Fourier branch $j = 0$:
  $$\mathbf{Z}_{m,0}^{\rho,(0,0)}(1,0), \qquad \tilde{\mathbf{Z}}_{m,0}^{(0)}(\rho, 0), \qquad \frac{\mathrm{d}}{\mathrm{d}r}\tilde{\mathbf{Z}}_{m,0}^{(0)}(\rho, 0), \qquad \dots$$
  Because $Y_{m,0}(r, 0) = r^m \sin(m \cdot 0) = 0$ for all $m \in \mathbb{N}$ and all $r \in \mathbb{R}$, both rows 0 and 2 (and all polynomial columns in row 1) vanish identically, making the printed square truncation singular for every $\rho$, $m$, and $k$. Using the cosine branch $j = 1$ at $\theta = 0$ ($Y_{m,1}(r, 0) = r^m \cos(m \cdot 0) = r^m$) extracts the exact common radial factor shared by both $j = 0$ (for $m \ge 1$) and $j = 1$ (for $m \ge 0$).
- **Counterexample**: In `Papers.arxiv_2310_07541.det_printedSpectralElementMatrix_eq_zero` and `Papers.arxiv_2310_07541.not_isUnit_printedSpectralElementMatrix` (`Papers/arxiv-2310.07541/SpectralElement.lean`), the literal $j = 0$ truncation satisfies $\det(\text{printed } A_m) = 0$ for all $\rho, \lambda \in \mathbb{R}$ and $m, k \in \mathbb{N}$.
- **Formalization**: Replaced the hardcoded evaluation branch $j = 0$ with $j = 1$ in `Papers.arxiv_2310_07541.spectralElementMatrix`, verified invertible in `Papers.arxiv_2310_07541.isUnit_spectralElementMatrix_zero_zero_one` and sound for every admissible mode $(m, j) \neq (0, 0)$ in `Papers.arxiv_2310_07541.spectralElement_helmholtz_soundness` (`Papers/arxiv-2310.07541/SpectralElement.lean`).

### 5. Missing radial cutoff factor and cross-gradient terms in the discontinuous forcing definitions $f_1$ and $f_2$

- **Source location**: `annulus-ops.tex`, Section 7.3, forcing definitions for $f_1$ and $f_2$, lines 1859–1869 (`arXiv:2310.07541v2`).
- **Note**: Writing the manufactured solution on the unit disk (Section 7.3; Figure 1(c)) as $u(x,y) = G(x,y)\,\psi(r)$, where $G(x,y) = \sum_{i=1}^5 d_i \mathrm{e}^{-a_i((x-b_i)^2 + (y-c_i)^2)}$ and
  $$\psi(r) = \begin{cases} \kappa_0 r^2 / 4 + (\kappa_1 - \kappa_0)\rho^2 / 4 - \kappa_1 / 4 + (\kappa_0 - \kappa_1)\rho^2 \log(\rho) / 2, & 0 \le r \le \rho, \\ \kappa_1 r^2 / 4 - \kappa_1 / 4 + (\kappa_0 - \kappa_1)\rho^2 \log(r) / 2, & \rho < r \le 1, \end{cases}$$
  the function $\psi$ satisfies $\Delta\psi(r) = \kappa(r)$ away from $r = \rho$ and hence $\Delta u = \psi(r)\,\Delta G + 2\langle \nabla G, \nabla \psi \rangle + \kappa(r) G$. Lines 1859–1862 write
  $$f_1(x,y) = \sum_{i=1}^5 d_i \mathrm{e}^{-a_i((x-b_i)^2 + (y-c_i)^2)} \left(-4a_i(-a_i(b_i^2 - 2b_i x + c_i^2 - 2c_i y + x^2 + y^2) + 1) + \kappa(r)\right),$$
  dropping both the factor $\psi(r)$ multiplying $\Delta G$ and the cross-gradient term $2\langle \nabla G, \nabla \psi \rangle$, and the companion Helmholtz forcing formula (lines 1859–1869) inherits this in $f_2 = f_1 + \kappa(r)u$.
- **Counterexample**: In `Papers.arxiv_2310_07541.laplacian_piecewiseManufacturedSol_ne_printedPiecewisePoissonRHS` and `Papers.arxiv_2310_07541.laplacian_add_helmholtz_ne_printedPiecewiseHelmholtzRHS` (`Papers/arxiv-2310.07541/ManufacturedSolutions.lean`), evaluated at $p = 0$ with the Section 7.3 disk parameters (`diskDataD`, `diskDataA`, `diskDataB`, `diskDataC`, $\rho = 1/2$, $\kappa_0 = 100$, $\kappa_1 = 1$), $\Delta u(0) \neq f_1(0)$ and $(\Delta + \kappa_0)u(0) \neq f_2(0)$.
- **Formalization**: Defined the exact product-rule forcing functions `repairedPiecewisePoissonRHS` and `repairedPiecewiseHelmholtzRHS` and proved $\Delta u = f_{1,\text{rep}}$ and $(\Delta + \kappa(r))u = f_{2,\text{rep}}$ on both $\lVert p \rVert < \rho$ and $\rho < \lVert p \rVert$ in `laplacian_piecewiseManufacturedSol_eq` and `laplacian_add_helmholtz_piecewiseManufacturedSol_eq` (`Papers/arxiv-2310.07541/ManufacturedSolutions.lean`).

## Source & Attribution

- **Title**: *Building Hierarchies of Semiclassical Jacobi Polynomials for Spectral Methods in Annuli*
- **Author(s)**: Ioannis P. A. Papadopoulos, Timon S. Gutleb, Richard M. Slevinsky, Sheehan Olver
- **Copyright**: Copyright © 2023 Ioannis P. A. Papadopoulos, Timon S. Gutleb, Richard M. Slevinsky, Sheehan Olver (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.07541v2 (`arXiv:2310.07541v2`, updated 2024-07-10; v1 submitted 2023-10-11); DOI: https://doi.org/10.1137/23m160846x; SIAM Journal on Scientific Computing
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Mathematical scope**: Covers Sections 2–7 of `annulus-ops.tex` (`arXiv:2310.07541v2`):
  - Scaled-and-shifted Chebyshev–Fourier tensor-product series and the $C^{(2)}$ ultraspherical Helmholtz solver (Section 2, Algorithm 5.1).
  - General Cholesky and QR weight-modification factorizations (Theorem 3.1) and semiclassical Jacobi polynomials $Q_n^{t,(a,b,c)}$ with two-diagonal differentiation matrices (Theorem 3.2), `p`-step QR synthesis, and triple-product recursion.
  - Planar harmonic polynomials $Y_{m,j}$, Wirtinger polar calculus (Lemma 4.4), generalised Zernike annular polynomials $Z^{\rho,(a,b)}_{n,m,j}$ (Definition 4.1, eq. (4.6)), 2D annular orthogonality and norms (Proposition 4.2), sparse lowering/Laplacian matrices (Propositions 4.3, 4.5, and 4.6), Jacobi multiplication matrices (Propositions 4.7 and 4.8), the sparse Zernike annular Helmholtz solver (Algorithm 5.2), and the Clenshaw non-constant coefficient operator (Section 5.2).
  - Two-element disk–annulus spectral element method (Section 6), including disk Zernike lowering and single-band Laplacian, exact Lanczos tau row elimination, bidirectional strong-form PDE soundness, and nonsingularity.
  - Section 7 manufactured solutions and discontinuous-coefficient Poisson/Helmholtz benchmarks (Sections 7.2–7.4).
- **Source repairs**: Five localized typographical/algebraic discrepancies in the compiled preprint source are documented with Lean counterexamples and amended theorems in `## Formalization Notes`.
- **Non-formalized numerical experiments**: Empirical floating-point condition-number, runtime, and error-convergence figures (including Figures 3 and 4) report numerical runs and are outside the scope of the formal theorems.

## Section-to-Module Mapping

| Source Section / Statements | Formalization Module | Main Contents |
|:--- |:--- |:--- |
| Section 3.1 (Theorem 3.1; eqs. (3.5)–(3.6)) | `PaperLib.Analysis.OrthogonalPolynomials.SemiClassical.Connection` | Positive-leading orthonormal systems, Jacobi operators, Cholesky & QR factorizations, Jacobi similarity |
| Section 3.2–3.5 (Theorem 3.2; Sections 3.3 and 3.5) | `PaperLib.Analysis.OrthogonalPolynomials.SemiClassical.Jacobi` | Semiclassical Jacobi polynomials $Q^{t,(a,b,c)}_n$, $c=0$ differentiation, $p$-step QR synthesis, 8 two-diagonal differentiation matrices, triple-product recursion |
| Section 4 (eq. (4.2), Lemma 4.4, eqs. (4.17)–(4.18)) | `Papers/arxiv-2310.07541/PlanarHarmonic.lean` | Planar harmonics $Y_{m,j}$, Wirtinger polar calculus, radial-harmonic Laplacian identity, Zernike grid |
| Section 2 & Section 5.1 (Algorithm 5.1) | `Papers/arxiv-2310.07541/ChebyshevFourier.lean` | Chebyshev–Fourier tensor-product series, $C^{(2)}$ operators $R, X, D$, bandedness, Algorithm 5.1 soundness |
| Section 4 (Definition 4.1, Propositions 4.2–4.8) & Section 5.2 (Algorithm 5.2) | `Papers/arxiv-2310.07541/ZernikeAnnular.lean` | Generalised Zernike annular polynomials, 2D orthogonality, lowering/Laplacian/Jacobi operators, Algorithm 5.2 Helmholtz solver, NCC Clenshaw operator |
| Section 4 & Section 6 | `Papers/arxiv-2310.07541/DiskZernike.lean` | Classical and scaled disk Zernike polynomials, unit-disk orthogonality, lowering $R^{(2)}_{m,(0)}$, single-band Laplacian $\tilde{D}^{(2)}_{m,(0)}$ |
| Section 6 (spectral element $A_m$ and Lanczos tau) | `Papers/arxiv-2310.07541/SpectralElement.lean` | Two-element matrix $A_m$ ($j=1$ repair), Lanczos tau elimination, strong-form PDE soundness, nonsingularity |
| Section 7 (Sections 7.2–7.4) | `Papers/arxiv-2310.07541/ManufacturedSolutions.lean` | Gaussian bump and piecewise $C^1$ manufactured solutions for discontinuous Poisson/Helmholtz benchmarks |
| Top-level re-export | `Papers/arxiv_2310_07541/` | Re-exports all paper modules under `Papers.arxiv_2310_07541` |
