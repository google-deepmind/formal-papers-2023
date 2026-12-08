# An approximation of matrix exponential by a truncated Laguerre series (`arXiv:2312.07291`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of E. D. Khoroshikh and V. G. Kurbatov, *An approximation of matrix exponential by a truncated Laguerre series* (`arXiv:2312.07291`), carried out under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2312_07291`.

## Formalization Notes

Source file: `LO.tex` (`arXiv:2312.07291`).

### 1. Formal Differentiation Identity in the Proof of Proposition 2 (`LO.tex`, Section 3, lines 322–323)

- **Location**: `LO.tex`, Section 3, proof of Proposition 2, lines 322–323.
- **Source claim**: From $s_{n,\tau,\alpha,\lambda} = \int_0^\infty e^{\lambda t} l_{n,\tau}^\alpha(t)\,dt$, the text writes
  $$\frac{\partial s_{n,\tau,\alpha,\lambda}}{\partial \lambda} = t\,s_{n,\tau,\alpha,\lambda}, \qquad \frac{\partial^j s_{n,\tau,\alpha,\lambda}}{\partial \lambda^j} = t^j\,s_{n,\tau,\alpha,\lambda}.$$
- **Note**: The factor $t^j$ belongs inside the integral sign (from differentiating $\lambda \mapsto e^{\lambda t}$ with respect to $\lambda$), whereas $s_{n,\tau,\alpha,\lambda}$ is independent of $t$ and $t$ is unbound on the right-hand side.
- **Counterexample (`MatrixApproximation.lean`)**: `Papers.arxiv_2312_07291.deriv_scalarLaguerreCoeff_ne_mul_self` proves under all standing assumptions ($n = 0$, $\tau = 2 > 0$, $\alpha = 0 > -1$, $\lambda = -1$ with $\operatorname{Re}\lambda < 0$, and $t = 0$) that
  $$\frac{\partial s_{0,2,0,\lambda}}{\partial \lambda}(-1) \neq 0 \cdot s_{0,2,0,-1}.$$
- **Formalized statement (`ScalarCoefficients.lean`)**: `Papers.arxiv_2312_07291.iteratedDeriv_scalarLaguerreCoeff` proves the intended identity
  $$\frac{\partial^j s_{n,\tau,\alpha,\lambda}}{\partial \lambda^j} = \int_0^\infty t^j e^{\lambda t} l_{n,\tau}^\alpha(t)\,dt = q_{n,\tau,\alpha,j,\lambda}.$$

### 2. Denominator Exponent in Remark 2 (`LO.tex`, Section 3, line 300)

- **Location**: `LO.tex`, Section 3, Remark 2, line 300.
- **Source claim**: For $q_{n,\tau,\alpha,\lambda} = \int_0^\infty t^j e^{\lambda t} l_{n,\tau}^\alpha(t)\,dt$, the denominator is printed as $(\tau/2 - \lambda)^{\alpha/2 + 1}$.
- **Note**: Applying the Srivastava–Mavromatis–Alassar integral identity with $\beta = \alpha/2 + j$ and $\sigma = \tau/2 - \lambda$ yields $\sigma^{\beta + 1} = (\tau/2 - \lambda)^{\alpha/2 + j + 1}$ (for example, at $n = 0$, $\alpha = 0$, $\tau = 2$, $\lambda = -1$, $j = 1$, the integral equals $\tfrac{1}{4}\sqrt{2} \neq \tfrac{1}{2}\sqrt{2}$).
- **Formalized statement (`ScalarCoefficients.lean`)**: `Papers.arxiv_2312_07291.weightedLaguerreCoeff_eq_hypergeometric` proves the exact formula with $(\tau/2 - \lambda)^{\alpha/2 + j + 1}$.

### 3. Summation Variable in Section 1 (`LO.tex`, lines 130 and 156)

- **Location**: `LO.tex`, Section 1, lines 130 and 156 (equation (1)).
- **Note**: The summation variable inside the series for $L_n^\alpha(t)$ and $l_{n,\tau}^\alpha(t)$ is printed as $\lambda^k$ and $(\tau\lambda)^{k+\alpha/2}$ instead of $t^k$ and $(\tau t)^{k+\alpha/2}$; the formalization in `LaguerreFunctions.lean` uses $t$.

### 4. Parameter $\alpha$ in Parseval Tail Identity (`LO.tex`, line 382)

- **Location**: `LO.tex`, Section 4, line 382 (equation (10)).
- **Note**: The middle step drops $\alpha$ from $s_{n,\tau,\alpha,\lambda} l_{n,\tau}^\alpha$; `LaguerreBasis.lean` formalizes the identity for general $\alpha > -1$.

## Source & Attribution

- **Title**: *An approximation of matrix exponential by a truncated Laguerre series*
- **Author(s)**: E. D. Khoroshikh, V. G. Kurbatov
- **Copyright**: Copyright © 2023 E. D. Khoroshikh, V. G. Kurbatov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.07291 (`arXiv:2312.07291v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, propositions, theorems, corollaries, and the stability analysis of the discrete $RLCG$ transmission-line system in `LO.tex` (`arXiv:2312.07291`) are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero extra axioms. The floating-point `Wolfram Mathematica` root-finding outputs and Monte-Carlo spectral illustrations in Section 8 are numerical experiments rather than formal mathematical claims.

## Module Map

- [`Papers/arxiv_2312_07291/`](Papers/arxiv_2312_07291/): umbrella module re-exporting the entire formalization.
- [`Papers/arxiv_2312_07291/LaguerreFunctions.lean`](Papers/arxiv_2312_07291/LaguerreFunctions.lean): generalized Laguerre polynomials $L_n^\alpha(t)$ (`genLaguerrePoly`), scaled generalized Laguerre functions $l_{n,\tau}^\alpha(t)$ (`genLaguerreFun`), derivative and three-term contiguous relations, and $L_2(0,\infty)$ orthonormality (`orthonormal_genLaguerreLp`).
- [`Papers/arxiv_2312_07291/ScalarCoefficients.lean`](Papers/arxiv_2312_07291/ScalarCoefficients.lean): scalar exponential kernel $h_\lambda(t) = e^{\lambda t}$ (`expKernel`), $L_2$ norm (`norm_expKernel_sq_Ioi`), hypergeometric formulas for $s_{n,\tau,\alpha,\lambda}$ and $q_{n,\tau,\alpha,j,\lambda}$ (Proposition 1, Remarks 1–2), Schwarz reflection (`star_scalarLaguerreCoeff`), analyticity (`analyticAt_scalarLaguerreCoeff`), and higher $\lambda$-derivatives (`iteratedDeriv_scalarLaguerreCoeff`).
- [`Papers/arxiv_2312_07291/LaguerreBasis.lean`](Papers/arxiv_2312_07291/LaguerreBasis.lean): Hilbert basis $\{l_{n,\tau}^\alpha\}_{n \ge 0}$ of $L_2(0,\infty)$ (`genLaguerreHilbertBasis`) and Parseval tail identity $\zeta(N,\tau,\alpha,\lambda) = \sum_{n=N+1}^\infty \lvert s_{n,\tau,\alpha,\lambda}\rvert^2$ (`hasSum_scalarApproxErrorSq`, `scalarApproxErrorSq_eq_tsum`, `scalarApproxErrorSq_eq_sub_sum`).
- [`Papers/arxiv_2312_07291/TauDerivatives.lean`](Papers/arxiv_2312_07291/TauDerivatives.lean): $\tau$-derivatives of $l_{n,\tau}^\alpha$, $s_{n,\tau,\alpha,\lambda}$, $\zeta(N,\tau,\alpha,\lambda)$, and $\varphi(N,\tau,\alpha)$ (Proposition 5, Corollaries 6–7, Section 7), and the closed-form geometric error formula at $\alpha = 0$ (Corollary 10).
- [`Papers/arxiv_2312_07291/MatrixNorms.lean`](Papers/arxiv_2312_07291/MatrixNorms.lean): Frobenius and $L_2$-operator norm inequalities, stability predicate (`IsStableMatrix`), matrix exponential kernel $H_A(t) = e^{At}$ (`matrixExpKernel`), matrix Laguerre coefficients $S_{n,\tau,\alpha,A}$ (`matrixLaguerreCoeff`), and $L_2(0,\infty)$ Frobenius approximation error (`matrixExpApproxError`).
- [`Papers/arxiv_2312_07291/MatrixCalculus.lean`](Papers/arxiv_2312_07291/MatrixCalculus.lean): holomorphic functional calculus representation $S_{n,\tau,\alpha,A} = s_{n,\tau,\alpha,\cdot}(A)$ (Proposition 2, `matrixLaguerreCoeff_eq_holomorphicCalculus`) and eigenvector action (`matrixLaguerreCoeff_mulVec_of_eigenvector`, `matrixExpApprox_mulVec_of_eigenvector`).
- [`Papers/arxiv_2312_07291/MatrixApproximation.lean`](Papers/arxiv_2312_07291/MatrixApproximation.lean): $\alpha = 0$ matrix recurrence (Corollary 9), diagonal matrix error formula (Proposition 3), main eigenvalue and condition-number error estimates (Theorem 4, `matrixExpApproxError_ge_sqrt_sup_scalarApproxErrorSq`, `matrixExpApproxError_le_condNumber2_mul`, `matrixExpApproxError_le_condNumber2_mul_sup`), discrete $RLCG$ transmission-line stability (`rlcgTransmissionMatrix`, `isStableMatrix_rlcgTransmissionMatrix`), joint non-vacuity witness (`theorem1_joint_nonvacuity`), and formal differentiation counterexample (`deriv_scalarLaguerreCoeff_ne_mul_self`).

## Verification

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2312_07291'
lake exe axioms --module 'Papers.arxiv_2312_07291'
```
