# Analytical Approximations in Short Times of Exact Operational Solutions to Reaction–Diffusion Problems on Bounded Intervals

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Kwassi Anani's paper (`arXiv:2305.12911`, 2023-05-22) on exact operational solutions and short-time analytical approximations for one-dimensional linear reaction–diffusion problems on bounded and unbounded intervals, proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero additional axioms.

## Formalization Notes

The notes below record mathematical discrepancies identified between the compiled preprint `template.tex` (`arXiv:2305.12911`, 2023-05-22) and the Lean 4 formalization under `Papers.arxiv_2305_12911`, together with compiling Lean counterexamples on genuine admissible parameters and the corresponding amended statements.

### 1. Cross-Term Denominators in the Boundary System Determinant (Eq. 31)

- **Source location**: `template.tex`, eq. (31), lines 367–373 (`arXiv:2305.12911`).
- **Note**: Expanding the $4 \times 4$ determinant $\det(\mathcal{S}(p))$ of eq. (30) prints both the $a^2 \alpha_1 \alpha_2$ terms and the linear cross-terms $a \alpha_1 \beta_2 - a \alpha_2 \beta_1$ over the denominator $b + p$:
  $$-\frac{1}{4}(a^2 \alpha_1 \alpha_2 - a \alpha_1 \beta_2 + a \alpha_2 \beta_1)\frac{\chi(2(l_2 - l_1), p)}{b + p} + \frac{1}{4}\beta_1 \beta_2 \chi(2(l_2 - l_1), p) + \frac{1}{4}\frac{a^2 \alpha_1 \alpha_2 + a \alpha_1 \beta_2 - a \alpha_2 \beta_1}{b + p} - \frac{1}{4}\beta_1 \beta_2.$$
  Because column 1 of eq. (30) carries $\frac{a}{2\sqrt{b+p}}$ while column 3 carries $\frac{1}{2}$, and column 0 carries $\frac{1}{2}$ while column 2 carries $\frac{a}{2\sqrt{b+p}}$, the cross-terms $a \alpha_1 \beta_2 - a \alpha_2 \beta_1$ actually carry denominator $\sqrt{b + p}$ rather than $b + p$.
- **Lean counterexample**: `Papers.arxiv_2305_12911.det_systemMatrix_paperEq31_ne` in [`Papers/arxiv_2305_12911/LaplaceSystemSolution.lean`](Papers/arxiv_2305_12911/LaplaceSystemSolution.lean) evaluates $\det(\mathcal{S}(4))$ on the admissible mixed Dirichlet–Neumann parameter choice `P = ⟨1, 0, 0, 1, 1, 0, 0, 1⟩` (`IsAdmissibleParams P`, where $a = 1$, $b = 0$, $l_1 = 0$, $l_2 = 1$, $\alpha_1 = 1$, $\beta_1 = 0$, $\alpha_2 = 0$, $\beta_2 = 1$) and proves strict inequality with the printed right-hand side of eq. (31).
- **Formalized statement**: `Papers.arxiv_2305_12911.det_systemMatrix` proves the corrected expansion with $\sqrt{b + p}$ in the cross-term denominators, and `Papers.arxiv_2305_12911.det_systemMatrix_eq_factored` records its factored form.

### 2. Unconditional Determinant Nonvanishing Claim (Post-Eq. 35)

- **Source location**: `template.tex`, lines 374–418, following eqs. (31)–(35) (`arXiv:2305.12911`).
- **Note**: After eq. (31), the text infers that $\det(\mathcal{S}(p)) = 0$ if and only if every coefficient group in eq. (32) vanishes simultaneously, deduces the equivalence to eqs. (33)–(35) (and hence $(\alpha_1 = \beta_1 = 0) \lor (\alpha_2 = \beta_2 = 0)$), and concludes that $\det(\mathcal{S}(p)) \neq 0$ in all cases whenever $\alpha_1^2 + \beta_1^2 \neq 0$ and $\alpha_2^2 + \beta_2^2 \neq 0$. While the algebraic equivalence of the coefficient systems eqs. (32)–(35) is valid (`det_systemMatrix_coeff_iff`, `det_systemMatrix_coeff_ne_zero`), the $p$-dependent basis functions in $\det(\mathcal{S}(p))$ are not prevented from cancelling at isolated positive frequencies $p > 0$ when the Robin weights fail the standard dissipative sign conditions ($\alpha_1 \beta_1 \le 0$ and $\alpha_2 \beta_2 \ge 0$).
- **Lean counterexample**: `Papers.arxiv_2305_12911.exists_nonDissipative_det_systemMatrix_eq_zero` in [`Papers/arxiv_2305_12911/LaplaceSystemSolution.lean`](Papers/arxiv_2305_12911/LaplaceSystemSolution.lean) exhibits the admissible parameter choice `P = ⟨1, 0, 0, 1, 2, 1, 1, 0⟩` (`IsAdmissibleParams P`, with $\alpha_1 \beta_1 = 2 > 0$ and $\alpha_2 \beta_2 = 0$) and proves by continuity and sign change on $[1/4, 4]$ that there exists $p > 0$ with $\det(\mathcal{S}(p)) = 0$.
- **Amended statements**:
  - `Papers.arxiv_2305_12911.det_systemMatrix_ne_zero_of_dissipative` proves $\det(\mathcal{S}(p)) \neq 0$ for all $p > 0$ under the dissipative Robin boundary sign conditions `P.α₁ * P.β₁ ≤ 0` and `0 ≤ P.α₂ * P.β₂` (covering Dirichlet, Neumann, and standard cooling Robin problems).
  - `Papers.arxiv_2305_12911.det_systemMatrix_ne_zero_eventually` proves that for arbitrary admissible parameters `P` (without sign assumptions), there exists $p_0 > 0$ such that $\det(\mathcal{S}(p)) \neq 0$ for all $p \ge p_0$.

### 3. Time-Limit Variable in the Right-Boundary Short-Time Derivative (Eq. 55)

- **Source location**: `template.tex`, Example 6.1, eq. (55), line 927 (`arXiv:2305.12911`).
- **Note**: Comparing the short-time boundary flux approximation $u_x^a(10, t) = \frac{1}{2}\mathrm{erf}(10 / \sqrt{t}) - \mathrm{erf}(5 / \sqrt{t})$ from eq. (53) against the initial slope $\varphi'(10) = -1/2$, eq. (55) prints
  $$\lim_{t \to 10} u_x^a(10, t) = \varphi'(10) = -\frac{1}{2},$$
  writing $t \to 10$ (matching the spatial endpoint $l_2 = 10$) instead of the short-time limit $t \to 0^+$. For every $t > 0$, since $\mathrm{erf}$ is strictly increasing and bounded by $1$, one has $-1/2 < u_x^a(10, t)$, so neither the value at $t = 10$ nor the limit as $t \to 10$ equals $-1/2$.
- **Lean counterexamples**: `Papers.arxiv_2305_12911.tentFluxApprox1010_ten_ne` and `Papers.arxiv_2305_12911.not_tendsto_tentFluxApprox1010_ten` in [`Papers/arxiv_2305_12911/ExampleTentShortTime.lean`](Papers/arxiv_2305_12911/ExampleTentShortTime.lean) prove `tentFluxApprox1010 10 ≠ -(1 / 2)` and `¬ Tendsto tentFluxApprox1010 (𝓝 10) (𝓝 (-1 / 2))`.
- **Formalized statement**: `Papers.arxiv_2305_12911.tendsto_tentFluxApprox1010_nhdsGT` proves `Tendsto tentFluxApprox1010 (𝓝[>] 0) (𝓝 (-1 / 2))`, matching `derivWithin_tentPhi10_ten : derivWithin tentPhi10 (Set.Iic 10) 10 = -1 / 2`.

### Notational Clarifications

A few typographical symbol slips in `template.tex` carry unambiguous mathematical intent from context and are formalized accordingly:

- **Eq. (39)** (line 454): the left-hand side prints $U_x(l_x, p)$ instead of $U_x(l_2, p)$ (formalized as `cramerUxL2` in [`Papers/arxiv_2305_12911/LaplaceSystemSolution.lean`](Papers/arxiv_2305_12911/LaplaceSystemSolution.lean)).
- **Line 354**: the fourth unknown of the $4 \times 4$ boundary system is printed twice as $U(l_2, p)$ instead of $U_x(l_2, p)$.
- **Eq. (45)** (line 813): the homogeneous Dirichlet conditions on $[0, l]$ print $u(0, t) = u(0, t) = 0$ instead of $u(0, t) = u(l, t) = 0$.
- **Line 913**: the parenthetical formula for $\mathrm{erf}(x)$ omits the minus sign in the Gaussian integrand ($\mathrm{e}^{y^2}$ instead of $\mathrm{e}^{-y^2}$); eqs. (52)–(54) use the standard error function (`TauCeti.Real.erf`).

## Source & Attribution

- **Title**: *Analytical approximations in short times of exact operational solutions to reaction diffusion problems on bounded intervals*
- **Author(s)**: Anani Kwassi
- **Copyright**: Copyright © 2023 Anani Kwassi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.12911 (`arXiv:2305.12911v1`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all analytical mathematical content of Sections 2–6.2 in compiled `template.tex` (`\end{document}` at line 1073), proved under standard Lean axioms inside `namespace Papers.arxiv_2305_12911` and exported by [`Papers/arxiv_2305_12911/`](Papers/arxiv_2305_12911/):

- **Axiom profile**: Standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`); zero custom or external axioms are introduced.
- **Unformalized numerical plots**: Section 6.1 references two MATLAB-generated numerical plots (`Figure1.png`, `Figure2.png`) and an inline author icon (`orcid.png`) that are absent from the source distribution. The numerical figures themselves are not formalized, while every analytical equation and boundary limit discussed in Section 6.1 (eqs. 44–55) is formalized.
- **Source discrepancies**: Three mathematical discrepancies in compiled `template.tex` (the cross-term denominator in eq. (31), the unconditional determinant nonvanishing deduction after eq. (35), and the $t \to 10$ limit typo in eq. (55)) are documented with compiling Lean counterexamples on genuine admissible parameters and sharp amended theorems in `## Formalization Notes`.

## Shared Mathematical Infrastructure

The formalization reuses general Laplace-transform, Volterra-convolution, diffusion-kernel, and error-function primitives from `Mathlib`, `TauCeti`, and `PaperLib`:

- [`PaperLib/Analysis/LaplaceTransform/VolterraConvolution.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/LaplaceTransform/VolterraConvolution.lean): unilateral real Laplace transform API, causal Volterra convolution theorem (`realLaplaceTransform_posConvolution`), fundamental-theorem derivative transform, power-law and `erfc` transforms, and $O(t^{\alpha+1})$ Volterra remainder estimates.
- [`PaperLib/Analysis/LaplaceTransform/DiffusionKernels.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/LaplaceTransform/DiffusionKernels.lean): unitary $L^1$ Fourier inversion, symmetric and frequency-weighted Gaussian Fourier integrals, single- and double-layer heat kernels, Robin/Dirichlet boundary resolvent kernels, and short-time asymptotic bounds.
- `PaperLib.Analysis.LaplaceTransform.AbateWhitt.DiniFourier`, `PaperLib.Analysis.LaplaceTransform.LerchLaplaceUniqueness`, `PaperLib.Analysis.Convolution.Titchmarsh.InitialZero`, and `TauCeti.Analysis.SpecialFunctions.Erf`.

## Section-to-Module Mapping

| Paper Section (`template.tex`) | Equations / Results | Lean Module(s) |
|:--- |:--- |:--- |
| Section 2 (`sec:2`) & Section 4 (`sec:4`) setup | Problem setup, Robin/Dirichlet/Neumann parameters, time- & Laplace-domain PDE/ODE BVP predicates (eqs. 1–4, 23–26) | [`Papers/arxiv_2305_12911/Problem.lean`](Papers/arxiv_2305_12911/Problem.lean) |
| Section 3 (`sec:3`), FIT derivation | Finite-interval spatial FIT, second-derivative integration by parts, integrating-factor ODE (eqs. 5–13) | [`Papers/arxiv_2305_12911/FourierTransform.lean`](Papers/arxiv_2305_12911/FourierTransform.lean) |
| Section 3 (`sec:3`), integral kernels | Single-layer, double-layer, and initial-condition integral terms and frequency-domain pieces (eqs. 14–17) | [`Papers/arxiv_2305_12911/FourierKernelTerms.lean`](Papers/arxiv_2305_12911/FourierKernelTerms.lean) |
| Section 3 (`sec:3`), Fourier inversion | Gaussian Fourier inversion of `F₁`, `F₂`, `F₃` (eqs. 14–17) | [`Papers/arxiv_2305_12911/FourierInversion.lean`](Papers/arxiv_2305_12911/FourierInversion.lean) |
| Section 3 (`sec:3`), Green kernel & initial trace | Homogeneous integral representation, heat Green kernel `G`, Dirac initial trace limit (eqs. 17–18) | [`Papers/arxiv_2305_12911/FourierRepresentation.lean`](Papers/arxiv_2305_12911/FourierRepresentation.lean) |
| Section 3 (`sec:3`), Duhamel principle | Volume potential `u₂`, remainder `r(x, t)`, full nonhomogeneous representation (eqs. 19–20) | [`Papers/arxiv_2305_12911/DuhamelPrinciple.lean`](Papers/arxiv_2305_12911/DuhamelPrinciple.lean) |
| Section 4 (`sec:4`), operational solution | Time-derivative Laplace transform, exact operational formula `U(x, p)`, $4 \times 4$ boundary system $\mathcal{S}(p)$ (eqs. 21–30) | [`Papers/arxiv_2305_12911/LaplaceDomain.lean`](Papers/arxiv_2305_12911/LaplaceDomain.lean) |
| Section 4 (`sec:4`), system determinant & Cramer | Repaired $\det(\mathcal{S}(p))$, eq. (31) refutation, eqs. (32–35) equivalence, dissipative/high-$p$ nonvanishing & non-dissipative zero counterexample, Cramer traces & energy uniqueness (eqs. 31–39) | [`Papers/arxiv_2305_12911/LaplaceSystemSolution.lean`](Papers/arxiv_2305_12911/LaplaceSystemSolution.lean) |
| Section 5 (`sec:5`), Laplace asymptotics | Exponential kernel $\chi$, $\Gamma(t)$ inverse, reduced matrix $\mathcal{S}^a(p)$, interior expansion $U^a(x, p) = R(x, p) + o(p^{-n})$, ten boundary kernels (eqs. 40–42) | [`Papers/arxiv_2305_12911/ShortTimeLaplace.lean`](Papers/arxiv_2305_12911/ShortTimeLaplace.lean) |
| Section 5 (`sec:5`), Cases 1–4 Laplace bounds | Rational multiplier $O(p^{-2})$ / $O(p^{-5/2})$ bounds, reduced-system solutions, Cases 1–4 Laplace-domain approximations | [`Papers/arxiv_2305_12911/ShortTimeBoundaryApprox.lean`](Papers/arxiv_2305_12911/ShortTimeBoundaryApprox.lean) |
| Section 5 (`sec:5`), exact Cramer bridge | Perturbation bridge $\mathcal{S}(p) \to \mathcal{S}^a(p)$, polynomial Cramer bounds, eq. (42) for `laplaceExactOperationalSol`, Cases 1–4 directly on exact Cramer traces | [`Papers/arxiv_2305_12911/ShortTimeOperationalBridge.lean`](Papers/arxiv_2305_12911/ShortTimeOperationalBridge.lean) |
| Section 5 (`sec:5`), time-domain expansions | Interior approximation `u^a(x, t) = r(x, t) + o((Δt)^n)` (eq. 43) for general nonhomogeneous `f`, Cases 1–4 time-domain approximations & Laplace matching | [`Papers/arxiv_2305_12911/ShortTimeDomain.lean`](Papers/arxiv_2305_12911/ShortTimeDomain.lean) |
| Section 5 (`sec:5`), quantitative error bounds | Exact reduced-system time-domain traces and sharp $O(t^2)$ / $O(t^{3/2})$ / $O(\Delta t)$ error bounds across Cases 1–4 | [`Papers/arxiv_2305_12911/ShortTimeErrorBounds.lean`](Papers/arxiv_2305_12911/ShortTimeErrorBounds.lean) |
| Section 6.1 (`sec:6`), Example 6.1 series | Tent initial datum $\varphi$, admissibility, Fourier sine series solution & full time-domain IBVP (eqs. 44–47, 49) | [`Papers/arxiv_2305_12911/ExampleTent.lean`](Papers/arxiv_2305_12911/ExampleTent.lean) |
| Section 6.1 (`sec:6`), Example 6.1 operational | Closed-form Laplace remainder & operational solution `U(x, p)`, ODE/BVP verification, series matching (eqs. 48, 50–51) | [`Papers/arxiv_2305_12911/ExampleTentLaplace.lean`](Papers/arxiv_2305_12911/ExampleTentLaplace.lean) |
| Section 6.1 (`sec:6`), Example 6.1 short-time | Short-time `erf` remainder, causal Volterra convolution, boundary derivative limits $t \to 0^+$, eq. (55) refutation (eqs. 52–55) | [`Papers/arxiv_2305_12911/ExampleTentShortTime.lean`](Papers/arxiv_2305_12911/ExampleTentShortTime.lean) |
| Section 6.2 (`sec:6`), unbounded domains | Whole-line ($l_1 = -\infty, l_2 = +\infty$) and semi-infinite ($l_1 = 0, l_2 = +\infty$) limits and initial traces (eqs. 56–57) | [`Papers/arxiv_2305_12911/UnboundedDomains.lean`](Papers/arxiv_2305_12911/UnboundedDomains.lean) |
| Section 6.2 (`sec:6`), Luikov comparison | Constant-data semi-infinite specialization reducing to Luikov eq. (8.1.11) under $a \mapsto \sqrt{a}$ | [`Papers/arxiv_2305_12911/LuikovSpecialization.lean`](Papers/arxiv_2305_12911/LuikovSpecialization.lean) |
