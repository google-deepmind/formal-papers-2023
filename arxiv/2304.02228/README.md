# Formalization of `arXiv:2304.02228` — *Galerkin-Koornwinder approximations of delay differential equations for physicists*

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Formalization notes for Mickaël D. Chekroun and Honghu Liu, *Galerkin-Koornwinder approximations of delay differential equations for physicists*, `arXiv:2304.02228v2` (staged compiled source `GK_Tutorial_v2.tex`, initial arXiv publication date `2023-04-05`, updated `2023-04-19`).

### 1. Extraneous Outer Summation over $n$ in the Entrywise Matrix Formula Eq. (I.23) and the Opening Display of Appendix A

- **Source location**:
  1. Subsection I.D, Eq. (I.23) (`GK_Tutorial_v2.tex`, lines 433–437):
     ```latex
     (A(\tau))_{j,n} = \frac{1}{\|\mathcal{K}_j\|_{\mathcal{E}}^2 } \sum_{n=0}^{N-1} \Bigl( 1 - 3 T_{+}^2 - \alpha K_n(-1)
       + \frac{2}{\tau}\sum_{k=0}^{n-1} a_{n,k} \left( \delta_{j,k} \|\mathcal{K}_j\|^2_{\mathcal{E}} - 1 \right ) \Bigr),
     \quad j, n = 0, \cdots, N-1.
     ```
  2. Appendix A (`GK_Tutorial_v2.tex`, lines 496–498):
     ```latex
     $$\frac{1}{\|\mathcal{K}_j\|_{\mathcal{E}}^2 } \sum_{n=0}^{N-1} ( 1 - 3 T_{+}^2 - \alpha K_n(-1)),$$
     ```
- **Note**:
  In the general $N \times N$ Galerkin-Koornwinder matrix formula Eq. (I.16) (`GK_Tutorial_v2.tex`, lines 376–383), the $(j, n)$ entry has no outer summation over the column index $n$ (that summation belongs to the matrix-vector product $(A_N(\tau)\boldsymbol{y})_j = \sum_{n=0}^{N-1} (A_N(\tau))_{j,n} y_n(t)$ in Eq. (I.14)). In Eq. (I.23) and the corresponding unlabelled display at the start of Appendix A, an outer $\sum_{n=0}^{N-1}$ was retained on the right-hand side of the entrywise expression for $(A(\tau))_{j,n}$ (and $(M_1)_{j,n}$), which binds the column index $n$ and sums all $N$ columns together rather than giving the $(j, n)$ matrix entry. As confirmed by both Eq. (I.16) specialized to the Suarez–Schopf parameters $a = 1 - 3 T_+^2$, $b = -\alpha$, $c = 0$ (Eq. (I.21)) and the $6 \times 6$ matrices $M_1, M_2$ reported in Eqs. (I.26)–(I.27), the intended $(j, n)$ entry omits the outer $\sum_{n=0}^{N-1}$.
- **Counterexample under all standing and local assumptions (`Papers/arxiv_2304_02228/SuarezSchopf.lean`)**:
  At the paper's benchmark parameters $\alpha = 3/4 \in (0, 1)$, $T_+ = \sqrt{1 - \alpha} = 1/2$, $\tau = 1 > 0$, $N = 6$, and $(j, n) = (0, 0)$:
  - `Papers.arxiv_2304_02228.suarezSchopfMatrix_ne_literal_outer_sum`: the true $(0, 0)$ entry of $A(\tau)$ specialized from Eq. (I.16) is $-1/4 = -0.25$ (matching $(M_1)_{0,0} + (M_2)_{0,0} = -0.25 + 0$ in Eqs. (I.26)–(I.27)), whereas the literal outer-summed right-hand side written in Eq. (I.23) evaluates to $39/2 = 19.5 \neq -1/4$.
  - `Papers.arxiv_2304_02228.suarezSchopfParam_ne_literal_outer_sum`: at the same parameters, the $(0, 0)$ entry of $M_1$ is $-1/4$, whereas the outer-summed parameter expression at the start of Appendix A evaluates to $15/2 = 7.5 \neq -1/4$.
- **Amended statement (`Papers/arxiv_2304_02228/SuarezSchopf.lean`)**:
  `Papers.arxiv_2304_02228.suarezSchopfMatrix_apply` proves the exact entrywise specialization of Eq. (I.16) without the outer summation over $n$:
  $$(A(\tau))_{j,n} = \frac{1}{\|\mathcal{K}_j\|_{\mathcal{E}}^2}\left(1 - 3 T_+^2 - \alpha K_n(-1) + \frac{2}{\tau}\sum_{k=0}^{n-1} a_{n,k}\left(\delta_{j,k}\|\mathcal{K}_j\|_{\mathcal{E}}^2 - 1\right)\right), \quad 0 \le j, n \le N - 1,$$
  and `Papers.arxiv_2304_02228.suarezSchopfM1_eq`, `Papers.arxiv_2304_02228.suarezSchopfM2_eq`, `Papers.arxiv_2304_02228.suarezSchopfM1_abs_sub_printed_lt`, and `Papers.arxiv_2304_02228.suarezSchopfM2_abs_sub_printed_lt` verify that this repaired entrywise formula reproduces all $36$ entries of $M_1$ and $M_2$ in Eqs. (I.26)–(I.27) (identically on rows $0, 1, 2$ and within $5 \times 10^{-5}$ four-decimal rounding on rows $3, 4, 5$).

## Source & Attribution

- **Title**: *Galerkin-Koornwinder approximations of delay differential equations for physicists*
- **Authors**: Mickaël D. Chekroun and Honghu Liu
- **Copyright**: Copyright © 2023 Mickaël D. Chekroun and Honghu Liu, retained under the Creative Commons Attribution 4.0 International license.
- **Source**: https://arxiv.org/abs/2304.02228 (`arXiv:2304.02228v2`, staged compiled TeX `GK_Tutorial_v2.tex`, initial arXiv publication date `2023-04-05`, updated `2023-04-19`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original work is provided without warranties of any kind pursuant to Section 5 of the CC BY 4.0 license (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2304_02228/` and `Papers/arxiv_2304_02228/*.lean`) and companion documentation (`README.md`) constitute an AI-generated Lean 4 mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Mathematical Scope**: Every definition, polynomial identity, Hilbert-space orthogonality and norm formula, space-time PDE reformulation, Galerkin-Koornwinder (GK) ODE system, Appendix A proposition, and Suarez–Schopf 6-D numerical benchmark in `GK_Tutorial_v2.tex` is formalized. As explicitly noted in the source abstract, infinite-dimensional nonlinear semigroup convergence proofs as $N \to \infty$ (established in Chekroun, Ghil, Liu, and Wang 2016) are intentionally omitted from `arXiv:2304.02228` and cited only in passing without a theorem statement; this formalization proves complete `HilbertBasis` density of the Koornwinder and rescaled Koornwinder families in $\mathcal{E} = L^2([-1, 1); \mathbb{R}) \times \mathbb{R}$ and $\mathcal{H}_\tau = L^2([-\tau, 0); \mathbb{R}) \times \mathbb{R}$, the exact Hilbert-space Galerkin projection derivation of the $N$-dimensional GK ODEs, and Picard–Lindelöf local existence for $C^1$ nonlinearities.

## Module Architecture

1. **`PaperLib/Analysis/OrthogonalPolynomials/Koornwinder/`** (`Basic.lean`, `HilbertBasis.lean`):
   - Reusable theory of right-endpoint Koornwinder polynomials $K_n(s) = -(1 + s)L_n'(s) + (n^2 + n + 1)L_n(s)$, their Legendre expansion $K_n(s) = (n^2 + 1)L_n(s) - \sum_{i=0}^{n-1}(2i + 1)L_i(s)$, degree and endpoint evaluations $K_n(1) = 1$ and $K_n(-1) = (n^2 + n + 1)(-1)^n$, the upper triangular derivative system $\mathbf{T}\boldsymbol{a}_n = \boldsymbol{b}_n$ with $K_n'(s) = \sum_{k=0}^{n-1} a_{n,k} K_k(s)$, the point-mass measure $\mu(\mathrm{d}s) = \frac{1}{2}\mathrm{d}s + \delta_1$, isometric equivalence with $\mathcal{E} = L^2([-1, 1); \mathbb{R}) \times \mathbb{R}$, squared norm $\|\mathcal{K}_n\|_{\mathcal{E}}^2 = \frac{(n^2+1)((n+1)^2+1)}{2n+1}$, `HilbertBasis` completeness, and affine delay rescaling $K_n^\tau(\theta) = K_n(1 + 2\theta/\tau)$ on $\mathcal{H}_\tau = L^2([-\tau, 0); \mathbb{R}) \times \mathbb{R}$.
2. **`Papers/arxiv_2304_02228/SpaceTime.lean`**:
   - Scalar nonlinear DDE Eq. (I.1), Subsection I.A Koornwinder and rescaled Koornwinder properties (Eqs. (I.2)–(I.9)), Subsection I.B bidirectional equivalence between scalar DDE solutions and the space-time transport PDE with nonlocal nonlinear boundary condition (Eqs. (I.10)–(I.11)) via the method of characteristics, and the $N$-mode GK ansatz $u_N(t, \theta)$ and $x_N(t)$ (Eqs. (I.12)–(I.13)).
3. **`Papers/arxiv_2304_02228/GalerkinApproximation.lean`**:
   - Subsection I.C analytic and compact GK ODE systems (Eqs. (I.14)–(I.17)), decomposition $A_N(\tau) = \frac{2}{\tau}P_N + Q_N$, exact Hilbert-space Galerkin projection identities on $\mathcal{H}_\tau$, Appendix A Eq. (A.1) and Proposition A.1 (Eqs. (A.2)–(A.5)), and Picard–Lindelöf local existence for $C^1$ nonlinearities.
4. **`Papers/arxiv_2304_02228/SuarezSchopf.lean`**:
   - Subsection I.D and Appendix A $M_1, M_2$ determination for the Suarez–Schopf delayed ENSO oscillator $\frac{\mathrm{d}T}{\mathrm{d}t} = T(t) - \alpha T(t - \tau) - T^3(t)$ (Eqs. (I.18)–(I.27)): fixed-point characterization $\{0, \sqrt{1 - \alpha}, -\sqrt{1 - \alpha}\}$, perturbation $x = T - T_+$, $N$-D GK equations (repairing the extraneous outer $\sum_{n=0}^{N-1}$ in Eq. (I.23); see `## Formalization Notes`), exact rational 6-D matrices $M_1$ and $M_2$ at $\alpha = 3/4$, $T_+ = 1/2$, $N = 6$ with 4-decimal rounding verification ($< 5 \times 10^{-5}$) against Eqs. (I.26)–(I.27), and local existence of non-stationary 6-D trajectories.

## Source-to-Lean Correspondence

| Source Item (`GK_Tutorial_v2.tex`) | Module | Key Declarations |
|:--- |:--- |:--- |
| Sec. I, Eq. (I.1) (lines 224–230) | `SpaceTime.lean` | `Papers.arxiv_2304_02228.ddeRhs`, `Papers.arxiv_2304_02228.IsScalarDdeSolution`, `Papers.arxiv_2304_02228.isScalarDdeSolution_exp_witness` |
| Subsec. I.A, Eqs. (I.2)–(I.6) (lines 238–276) | `Koornwinder/`, `SpaceTime.lean` | `Polynomial.koornwinderReal`, `Polynomial.koornwinderAugmented`, `Polynomial.koornwinderProductHilbertBasis`, `Papers.arxiv_2304_02228.koornwinder_legendre_formula`, `Papers.arxiv_2304_02228.koornwinder_pointMass_orthogonality`, `Papers.arxiv_2304_02228.koornwinderAugmented_norm_eq` |
| Subsec. I.A, Eqs. (I.7)–(I.9) (lines 280–297) | `Koornwinder/`, `SpaceTime.lean` | `Polynomial.rescaledKoornwinder`, `Polynomial.rescaledKoornwinderAugmented`, `Polynomial.rescaledKoornwinderHilbertBasis`, `Papers.arxiv_2304_02228.rescaledKoornwinder_orthogonality`, `Papers.arxiv_2304_02228.rescaledKoornwinder_eval_zero`, `Papers.arxiv_2304_02228.rescaledKoornwinderAugmented_norm_eq` |
| Subsec. I.B, Eqs. (I.10)–(I.11) (lines 300–314) | `SpaceTime.lean` | `Papers.arxiv_2304_02228.ddeHistorySegment`, `Papers.arxiv_2304_02228.IsDdeTransportSolution`, `Papers.arxiv_2304_02228.IsDdeBoundarySolution`, `Papers.arxiv_2304_02228.isDdeTransportSolution_ddeHistorySegment`, `Papers.arxiv_2304_02228.isDdeBoundarySolution_ddeHistorySegment`, `Papers.arxiv_2304_02228.ddeCharacteristicTrace`, `Papers.arxiv_2304_02228.isScalarDdeSolution_ddeCharacteristicTrace` |
| Subsec. I.B, Eqs. (I.12)–(I.13) (lines 325–335) | `SpaceTime.lean` | `Papers.arxiv_2304_02228.gkHistoryApprox`, `Papers.arxiv_2304_02228.gkStateApprox`, `Papers.arxiv_2304_02228.gkHistoryApprox_zero_right`, `Papers.arxiv_2304_02228.gkHistoryApprox_neg_delay`, `Papers.arxiv_2304_02228.integral_gkHistoryApprox_succ` |
| Subsec. I.C, Eqs. (I.14)–(I.17) (lines 342–397) | `GalerkinApproximation.lean` | `Papers.arxiv_2304_02228.gkTransportMatrix`, `Papers.arxiv_2304_02228.gkParamMatrix`, `Papers.arxiv_2304_02228.gkLinearMatrix`, `Papers.arxiv_2304_02228.gkLinearMatrix_eq_smul_add`, `Papers.arxiv_2304_02228.gkNonlinearMap_succ_apply`, `Papers.arxiv_2304_02228.IsGkAnalyticSolution`, `Papers.arxiv_2304_02228.IsGkCompactSolution`, `Papers.arxiv_2304_02228.isGkAnalyticSolution_iff_isGkCompactSolution`, `Papers.arxiv_2304_02228.galerkin_inner_ddeBasisLinearAction`, `Papers.arxiv_2304_02228.galerkin_inner_ddeNonlinearAction`, `Papers.arxiv_2304_02228.hasDerivAt_gkVectorField_iff_galerkin_orthogonality` |
| Subsec. I.D, Suarez–Schopf DDE & Perturbation, Eqs. (I.18)–(I.21) (lines 401–425) | `SuarezSchopf.lean` | `Papers.arxiv_2304_02228.IsSuarezSchopfSolution`, `Papers.arxiv_2304_02228.isSuarezSchopfSolution_const_iff`, `Papers.arxiv_2304_02228.suarezSchopf_fixedPoints_nodup`, `Papers.arxiv_2304_02228.IsSuarezSchopfPerturbedSolution`, `Papers.arxiv_2304_02228.isSuarezSchopfSolution_iff_perturbed`, `Papers.arxiv_2304_02228.isSuarezSchopfPerturbedSolution_iff_isScalarDdeSolution` |
| Subsec. I.D, $N$-D & 6-D GK Benchmark, Eqs. (I.22)–(I.27) (lines 426–487) | `SuarezSchopf.lean` | `Papers.arxiv_2304_02228.suarezSchopfMatrix_apply`, `Papers.arxiv_2304_02228.suarezSchopfMatrix_ne_literal_outer_sum`, `Papers.arxiv_2304_02228.gkNonlinearMap_suarezSchopf_eq`, `Papers.arxiv_2304_02228.suarezSchopfMatrix_six_eq`, `Papers.arxiv_2304_02228.suarezSchopf_six_vectorField_eq`, `Papers.arxiv_2304_02228.suarezSchopfM1_eq`, `Papers.arxiv_2304_02228.suarezSchopfM2_eq`, `Papers.arxiv_2304_02228.suarezSchopfM1_abs_sub_printed_lt`, `Papers.arxiv_2304_02228.suarezSchopfM2_abs_sub_printed_lt`, `Papers.arxiv_2304_02228.exists_suarezSchopf_six_solution` |
| Appendix A, Endpoint Eq. (A.1) & Proposition A.1, Eqs. (A.2)–(A.5) (lines 495–548) | `Koornwinder/`, `GalerkinApproximation.lean` | `Polynomial.koornwinderTransMatrix_mulVec_koornwinderDerivCoeff`, `Polynomial.derivative_koornwinderReal_eq_sum`, `Papers.arxiv_2304_02228.koornwinder_eval_neg_one_formula`, `Papers.arxiv_2304_02228.koornwinder_deriv_prop` |
