# Forward and Inverse Problems for Subdiffusion Equation with Time-Dependent Coefficients

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Ravshan Ashurov, Yusuf Fayziev, and Muattar Khudoykulova**, *"Forward and inverse problems for subdiffusion equation with time-dependent coefficients"* (`arXiv:2304.00998v2`).

## Source & Attribution

- **Title**: *Forward and Inverse Problems for Subdiffusion Equation with Time-Dependent Coefficients*
- **Author(s)**: Ravshan Ashurov, Yusuf Fayziev, Muattar Khudoykulova
- **Copyright**: Copyright © 2023 Ravshan Ashurov, Yusuf Fayziev, Muattar Khudoykulova (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.00998 (`arXiv:2304.00998v2`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All main definitions, analytical estimates needed for the existence and uniqueness theorems, and all main theorems of `arXiv:2304.00998v2` are formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Spectral Operator Scale and Solution Definitions (`Basic.lean`)**: models an unbounded positive self-adjoint operator $A$ on a real separable Hilbert space $H$ via an orthonormal eigenbasis $\{v_k\}_{k \in \mathbb{N}}$ (`HilbertBasis ℕ ℝ H`) and discrete non-decreasing positive eigenvalues $0 < \lambda_0 \le \lambda_1 \le \dots \to +\infty$ (`IsDiscretePositiveSpectrum`), defining the fractional power spaces $D(A^\tau)$ (`InFractionalDomain`, `fractionalDomainSubmodule`), norms $\|\cdot\|_\tau$ (`fractionalNorm`), and operators $A^\tau$ (`fractionalPowApply`) from Section 2 (`main.tex:294–314`). Formalizes Definitions 1.1 (`\label{def}`) and 1.3 (`\label{defIN}`) (`IsForwardSolution`, `IsInverseSolution`), faithfully interpreting $u \in C((0, \infty); H)$ as `ContinuousOn u (Ioi 0)` (`main.tex:157` writes "continuously differentiable" for $C((a, b); H)$ in prose while `main.tex:188, 414, 466` treat $C((0, \infty); H)$ and $C([0, \infty); H)$ as continuous), together with Fourier-mode projections onto each eigenmode $v_k$ and the exact Kilbas–Saigo scalar mode solutions (`modeKernelSolution`, `inverseSourceCoeff`).
- **Fourier Partial-Sum Estimates and Strong Continuity (`ForwardConvergence.lean`)**: establishes the Bessel/Parseval partial-sum decomposition and uniform partial-sum decay estimates (`norm_sq_forwardPartialSum_le_bessel`, `norm_sq_forwardPartialSum_le`, `norm_sq_operator_forwardPartialSum_le`, using the sufficient order-$1$ upper bound `kilbasSaigo_neg_le_one_div_sub_inv` giving decay $t^{-2(1+\beta)}$ and $t^{2(\mu-\beta)}$ rather than the cited Boudabsa–Simon `(2.1)` exponent $1 + 1/m$), $\ell^2$ convergence of `forwardSolutionSeries`, strong continuity $u \in C((0, \infty); H)$ (`continuousOn_forwardSolutionSeries`), domain regularity $u(t) \in D(A)$ for $t > 0$ (`inFractionalDomain_forwardSolutionSeries`), and strong continuity $A u \in C((0, \infty); H)$ (`continuousOn_operator_forwardSolutionSeries`) from Section 3 (`main.tex:367–470`).
- **Forward Problem Existence and Uniqueness (`ForwardProblem.lean`)**: proves term-by-term Riemann–Liouville fractional integration and differentiation of `forwardSolutionSeries`, the initial boundary trace $\lim_{t \to 0^+} I_{0^+}^{1 - \alpha} u(t) = \varphi$ (`tendsto_riemannLiouvilleIntegral_forwardSolutionSeries`), satisfaction of the fractional PDE $\partial_t^\alpha u(t) + t^\beta A u(t) = t^\mu f$ (`pde_forwardSolutionSeries`), existence (`forwardSolutionSeries_isForwardSolution`), uniqueness on $(0, T]$ (`eq_forwardSolutionSeries_of_isForwardSolution`), and Theorem 1.2 (`\label{th1}`, `existsUnique_forwardSolution`).
- **Inverse Source Problem Existence and Uniqueness (`InverseProblem.lean`)**: proves square-summability and Hilbert-space convergence of the reconstructed source series $f = \sum_{k=0}^\infty f_k v_k$ for data $\varphi, \Psi \in D(A)$ (`summable_inverseSourceCoeff_sq`, `hasSum_inverseSourceSeries`), verification of the final-time overdetermination condition $u(T) = \Psi$ (`forwardSolutionSeries_at_T_eq`), existence (`forwardSolutionSeries_isInverseSolution`), uniqueness of the solution pair $\{u, f\}$ (`eq_inverseSolution_of_isInverseSolution`), Theorem 1.4 (`\label{th4}`, `existsUnique_inverseSolution`), and the unconditional non-degenerate joint-hypothesis witness on $\ell^2(\mathbb{N}, \mathbb{R})$ (`nonvacuity_forward_and_inverse`).

## Module Structure

- `Papers/arxiv_2304_00998/`: top-level module re-exporting all paper formalization files.
- `Papers/arxiv-2304.00998/Basic.lean`: fractional power scales $D(A^\tau)$ and $A^\tau$ (Section 2), solution definitions (Definitions 1.1 and 1.3), Fourier-mode ODE projections, scalar Kilbas–Saigo mode solutions, and the equation `(1.8)` statement discrepancy check.
- `Papers/arxiv-2304.00998/ForwardConvergence.lean`: Fourier partial-sum decay bounds and strong continuity of $u$ and $A u$ on $(0, \infty)$ (Section 3, lines 367–470).
- `Papers/arxiv-2304.00998/ForwardProblem.lean`: term-by-term fractional calculus, initial boundary trace, PDE verification, existence, and uniqueness for the forward problem (Section 3 and Theorem 1.2 `\label{th1}`, eq. `(1.5)`).
- `Papers/arxiv-2304.00998/InverseProblem.lean`: source series convergence, final-time overdetermination, existence, uniqueness, and non-vacuity witness for the inverse problem (Section 4 and Theorem 1.4 `\label{th4}`, eqs. `(1.7)`–`(1.9)`).

Supporting reusable special-function theory for the Kilbas–Saigo three-parameter Mittag-Leffler function $E_{\alpha, m, l}(z)$, its Riemann–Liouville fractional ODE kernels, parameter-shift identities, scalar fractional ODE uniqueness, complete monotonicity, rational upper bound (`kilbasSaigo_neg_le`, matching the upper bound of cited Boudabsa–Simon 2021 eq. `(2.2)`), rational lower bound on $l > m - 1/\alpha$ (`exists_rational_lower_bound_kilbasSaigo_neg`), and explicit shifted-regime rational lower bound matching the `(2.2)` Gamma-ratio constant for $l \ge 2m - 1/\alpha$ (`le_kilbasSaigo_neg_of_two_mul_sub_inv_le`) is formalized in:

- `PaperLib/Analysis/SpecialFunctions/KilbasSaigo.lean`
- `PaperLib/Analysis/SpecialFunctions/KilbasSaigoBounds.lean`
- `PaperLib/Analysis/SpecialFunctions/KilbasSaigoMonotonicity.lean`
- `PaperLib/Analysis/SpecialFunctions/KilbasSaigoLower.lean`

## Formalization Notes

- **Third parameter of $E_{\alpha, m, l}$ in equation `(1.8)` (`\label{fk}`)**: In `main.tex` (Section 1, Theorem 1.4 `\label{th4}`, equation `(1.8)` `\label{fk}`, line 282, `arXiv:2304.00998v2`), the $\varphi_k$ numerator term prints $E_{\alpha, 1 + \frac{\beta}{\alpha}, \frac{\beta}{\alpha}}(-\lambda_k T^{\alpha + \beta})$ with third parameter $\frac{\beta}{\alpha}$ instead of $1 + \frac{\beta - 1}{\alpha}$. By comparison, equation `(1.5)` of Theorem 1.2, equation `(1.7)` of Theorem 1.4, and the Section 4 derivation (`main.tex:512, 522`) all carry $1 + \frac{\beta - 1}{\alpha}$ in the homogeneous $\varphi_k$ kernel. Since $\alpha \in (0, 1)$, $(1 + \frac{\beta - 1}{\alpha}) - \frac{\beta}{\alpha} = 1 - \frac{1}{\alpha} < 0$, so the two parameters are strictly unequal.
  - `Papers.arxiv_2304_00998.erratum_eq_fk_third_param_ne` (`Papers/arxiv-2304.00998/Basic.lean`) proves $1 + \frac{\beta - 1}{\alpha} \neq \frac{\beta}{\alpha}$ for all $\alpha \in (0, 1)$ and $\beta \in \mathbb{R}$.
  - `Papers.arxiv_2304_00998.erratum_eq_fk_coeff_witness` and `Papers.arxiv_2304_00998.erratum_eq_fk_func_witness` (`Papers/arxiv-2304.00998/Basic.lean`) exhibit an explicit parameter point ($\alpha = 1/2$, $\beta = 1$) where the first Taylor coefficients and function values $E_{1/2, 3, 1}(-t)$ and $E_{1/2, 3, 2}(-t)$ differ strictly for some $t > 0$.
  - `Papers.arxiv_2304_00998.inverseSourceCoeff` (`Papers/arxiv-2304.00998/Basic.lean`) uses the derived third parameter $1 + \frac{\beta - 1}{\alpha}$ from Section 4, matching the final-time overdetermination condition $u(T) = \Psi$ in `Papers.arxiv_2304_00998.modeKernelSolution_at_T_eq_iff` and `Papers.arxiv_2304_00998.existsUnique_inverseSolution`.
