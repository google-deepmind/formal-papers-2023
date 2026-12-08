# Formalization of `arxiv-2305.00275`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source files: `main.tex` (`arXiv:2305.00275v1`, *A spectral method for a Fokker-Planck equation in neuroscience with applications in neural networks with learning rules* by Pei Zhang, Yanli Wang, and Zhennan Zhou).

---

### 1. Sign Discrepancy in the Reset Derivative Jump Condition Eq. (3.2)

1. **Source location**: Section 3.1.1, Eq. (3.2) (`\label{boudary_condition}`, `scheme.tex`, line 23).
2. **Note**:
   Eq. (3.2) writes the trial-space boundary and reset conditions as
   $$\partial_v p(V_R^-) = \partial_v p(V_R^+) + \partial_v p(V_F).$$
   However, Eq. (1.2) (`introduction.tex`, line 27) defines $N(t) = -a(N(t))\,\partial_v p(V_F, t)$ with $a > 0$, and Eq. (2.1) (`weak_formulation.tex`, line 15) prescribes the reset derivative jump
   $$\partial_v p(V_R^-, t) = \partial_v p(V_R^+, t) + \frac{N(t)}{a(N(t))} = \partial_v p(V_R^+, t) - \partial_v p(V_F, t),$$
   which agrees with Eq. (2.6) (`weak_formulation.tex`, line 64) and with the paper's own explicit cubic basis function $g_3$ in Eq. (3.9) (`scheme.tex`, lines 90–105) and Appendix A.1 (`appendix.tex`, lines 20–23), where $\partial_v g_3(V_R^-) = 0$, $\partial_v g_3(V_R^+) = 1$, and $\partial_v g_3(V_F^-) = 1$ satisfy $\partial_v g_3(V_R^-) = \partial_v g_3(V_R^+) - \partial_v g_3(V_F^-)$ (with Eq. (3.10) at `scheme.tex`, lines 131–133 containing the corresponding slip $\partial_v p(V_R^-) = \lambda_3$ beside $\partial_v p(V_R^-) = \lambda_2$).
3. **Compiling Lean verification**:
   `Papers.arxiv_2305_00275.derivWithin_basisG3` and `Papers.arxiv_2305_00275.basisG3_jump_sign_discrepancy` in `Papers/arxiv_2305_00275/ShenBasis.lean` verify for all $V_{\min} < V_R < V_F$ that `basisG3` satisfies $\partial_v g_3(V_R^-) = \partial_v g_3(V_R^+) - \partial_v g_3(V_F^-)$ and that the printed `+` relation holds only when $\partial_v g_3(V_F^-) = 0$ (which is false since $\partial_v g_3(V_F^-) = 1 \neq 0$).

---

### 2. Reverse Implication in Proposition 1(1)

1. **Source location**: Section 3.2, Proposition 1(1) (`\label{prop1}`, `scheme.tex`, lines 364 and 389–395).
2. **Statement discrepancy and counterexample**:
   For $a = 1, b = 0$ and a $(2N+3)$-dimensional test space $V_N = \mathrm{span}\{\phi_0, \dots, \phi_{2N+2}\}$ with invertible mass matrix $\hat{S}$, Proposition 1(1) asserts that $\hat{K} = \hat{S}^{-1}(\hat{A} + \hat{C})$ has a zero eigenvalue *if and only if* $V_N$ contains constant functions. While the forward implication ($1 \in V_N \implies 0$ is an eigenvalue of $\hat{K}$) and the mass-conservation consequence in Proposition 1(2) hold unconditionally, the reverse proof at lines 389–395 deduces $\partial_v \phi = 0$ from
   $$\int_{V_{\min}}^{V_F} \bigl(v \varphi_i + \partial_v \varphi_i\bigr)\,\partial_v \phi\,dv = 0 \qquad \forall \varphi_i \in W_N.$$
   For any fixed finite truncation degree $N$, $W_N$ has finite dimension $2N + 3$, so orthogonality in $L^2(V_{\min}, V_F)$ to $\{\partial_v(v w) + \partial_{vv} w : w \in W_N\}$ is a $(2N + 3)$-dimensional linear condition rather than density in $L^2(V_{\min}, V_F)$:
   - Take $V_{\min} = -1$, $V_R = 0$, $V_F = 1$, and $N = 0$ ($\dim W_0 = 3$, spanned by $g_1, g_2, g_3$).
   - Define the 3-element piecewise-polynomial test basis `counterexampleTestBasis` on $(-1, 1)$ by three linearly independent functions in $H^1(-1, 1)$ whose derivatives are $L^2$-orthogonal to $\{v g_k + \partial_v g_k : k = 1, 2, 3\}$.
   - Then the $3 \times 3$ mass matrix $\hat{S}$ is invertible ($\det \hat{S} \neq 0$), the constant function $1$ does not belong to $V_0 = \mathrm{span}\{\phi_0, \phi_1, \phi_2\}$, and $\hat{A} + \hat{C} = 0$, so $\hat{K} = \hat{S}^{-1}(\hat{A} + \hat{C}) = 0$ has eigenvalue $0$ despite $1 \notin V_0$.
3. **Compiling Lean counterexample and adjusted formulation**:
   - Counterexample: `Papers.arxiv_2305_00275.exists_counterexample_hasEigenvalue_zero_not_one_mem` (built from `Papers.arxiv_2305_00275.counterexampleTestBasis`) in `Papers/arxiv_2305_00275/SpectralStability.lean`.
   - Adjusted formulation: `Papers.arxiv_2305_00275.hasEigenvalue_zero_iff_exists_testFun_orthogonal` in `Papers/arxiv_2305_00275/SpectralStability.lean` proves that when $\hat{S}$ is invertible and $\{\phi_j\}_{j=0}^{2N+2}$ is linearly independent, $0$ is an eigenvalue of $\hat{K}$ if and only if there exists a nonzero $\psi \in V_N$ such that $\int_{V_{\min}}^{V_F} (\partial_v(v w) + \partial_{vv} w)\,\psi\,dv = 0$ for every $w \in W_N$ (equivalently $\int_{V_{\min}}^{V_F} (v w + \partial_v w)\,\partial_v \psi\,dv = 0$ for $\psi \in H^1(V_{\min}, V_F)$).

## Source & Attribution

- **Title**: *A spectral method for a Fokker-Planck equation in neuroscience with applications in neural networks with learning rules*
- **Author(s)**: Pei Zhang, Yanli Wang, Zhennan Zhou
- **Copyright**: Copyright © 2023 Pei Zhang, Yanli Wang, Zhennan Zhou (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.00275 (`arXiv:2305.00275v1`, submitted 2023-04-29); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

**Umbrella module**: `Papers.arxiv_2305_00275` (`Papers/arxiv_2305_00275/`)

---

## Scope

This formalization covers every mathematical definition, basis construction, variational formulation, discrete scheme, conservation law, eigenvalue stability criterion, multiscale learning-rule reduction, stationary density, relative entropy inequality, and analytical benchmark signal in `main.tex` (`arXiv:2305.00275v1`, Sections 1–5 and Appendix A.1), proved entirely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero extra axioms. Empirical runtime tables and floating-point PDE solver plots in Section 5 (`numerical_test.tex`) are outside the scope of symbolic theorem formalization, while all analytical formulas and equations defined in Section 5 (`Eqs. (5.1)–(5.14)`) are formalized and proved.

---

## Module Architecture

| Module | File | Scope in the source archive |
|:--- |:--- |:--- |
| `Papers.arxiv_2305_00275.Defs` | `Defs.lean` | `introduction.tex` Eqs. (1.2)–(1.3) and `weak_formulation.tex` Eqs. (2.1), (2.3), (2.6)–(2.7), Definition 1, Definition 2: drift `driftCoeff`, diffusion `diffusionCoeff`, firing rate `firingRateFromSlope` / `firingRate`, 1D Sobolev spaces `H1Space` / `H1ZeroSpace` on `TauCeti.W1p` / `TauCeti.W1p0`, zero-endpoint trace equivalence, `IsClassicalSolution`, `SatisfiesLeftNeumann`, and `IsWeakSolution` / `IsWeakSolutionOnIoc`. |
| `Papers.arxiv_2305_00275.SobolevLift` | `SobolevLift.lean` | `weak_formulation.tex` Section 2 & `scheme.tex` Section 3.1.1: lifting piecewise `C¹` profiles on `[V_min, V_R] ∪ [V_R, V_F]` to `H¹(V_min, V_F)` and `H¹₀(V_min, V_F)` and space-time `C¹` regularity transfer. |
| `Papers.arxiv_2305_00275.WeakFormulation` | `WeakFormulation.lean` | `weak_formulation.tex` Eqs. (2.2)–(2.6) & Theorem 1 (forward): piecewise integration by parts `variationalForm_eq_piecewise_ibp`, equivalence `mass_conservation_iff_satisfiesLeftNeumann` between mass conservation and `∂_v p(V_min, t) = 0`, and classical-to-weak theorems `weakSolutionOnIoc_of_classicalSolution` and `weakSolution_of_classicalSolution`. |
| `Papers.arxiv_2305_00275.WeakConverse` | `WeakConverse.lean` | `weak_formulation.tex` Theorem 1 (converse, lines 77–135): Du Bois–Reymond localization, three-subspace test-function proof (`\mathbb{V}_1`, `\mathbb{V}_2`, `\mathbb{V}_3`) of `classicalSolution_of_weakSolutionOnIoc` and `classicalSolution_of_weakSolution`, and closed-form joint non-vacuity witness `exists_classical_and_weak_solution_example`. |
| `Papers.arxiv_2305_00275.ShenBasis` | `ShenBasis.lean` | `scheme.tex` Eqs. (3.2)–(3.15), (3.23) & `appendix.tex` Eq. (A.1): piecewise cubic boundary basis `basisG1`, `basisG2`, `basisG3` of `W₁`, Eq. (3.2) jump sign verification `basisG3_jump_sign_discrepancy`, homogeneous spaces `homogPolySubmodule` (`X_{(a,b)}`) and `truncHomogPolySubmodule` (`X_{N(a,b)}`), and Shen's compact Legendre basis `shenBasis`. |
| `Papers.arxiv_2305_00275.TrialSpace` | `TrialSpace.lean` | `scheme.tex` Eqs. (3.10), (3.24)–(3.25), line 418 & `numerical_test.tex` Eq. (5.6): truncated `(2N + 3)`-dimensional trial space `trialSpace` (`W_N`), `finrank_trialSpace = 2N + 3`, boundary/reset slope formulas, blow-up coefficient relation `trialCombination_firingRate_coeff`, and `const_mem_trialSpace_iff`. |
| `Papers.arxiv_2305_00275.TrialVariational` | `TrialVariational.lean` | `introduction.tex` Eq. (1.5) & `scheme.tex` Eqs. (3.17)–(3.21), (3.27), (3.32): continuous linear embedding `trialToH1ZeroCLM : W_N →L[ℝ] H¹₀`, strong-to-weak residual agreement `trialResidual_piecewise_integral_eq_variationalForm`, stiffness matrices `massMatrixS`, `driftMatrixA`, `convMatrixB`, `diffMatrixC`, and vanishing row-1 boundary integrals. |
| `Papers.arxiv_2305_00275.SpectralScheme` | `SpectralScheme.lean` | `scheme.tex` Eqs. (3.16)–(3.35) (Sections 3.1.2 & 3.2): semi-discrete variational ODE equivalence `semiDiscreteVariational_iff_matrix_ode`, semi-implicit temporal discretization `fullyDiscreteVariational_iff_linear_system`, Legendre-Galerkin (`lgmTestSpace`), modified constant-replacement (`tildeTestSpace`), and Modified Petrov-Galerkin (`mpgmTestSpace`) normal equations (`mpgm_isLeastSquaresSol_iff_eq_mpgmEvolutionMatrix`). |
| `Papers.arxiv_2305_00275.SpectralStability` | `SpectralStability.lean` | `scheme.tex` Proposition 1, Proposition 2, & test-space analysis (lines 361–460): forward zero-eigenvalue and mass-conservation theorems when `1 ∈ V_N`, sharp orthogonal-complement equivalence and `N = 0` counterexample `exists_counterexample_hasEigenvalue_zero_not_one_mem` to Proposition 1(1) converse, `Ṽ_N` and MPGM spectral properties, and real/complex positive-real-part exponential instability modes. |
| `Papers.arxiv_2305_00275.LearningRules` | `LearningRules.lean` | `NNLIF_lr.tex` Section 4.1, Eqs. (4.1)–(4.7): weight-structured drift, subnetwork and total firing rates, synaptic-weight marginal `H(w, t)` invariance `weightMarginal_const_of_no_learning` without learning rules, generalized Hebbian rule `hebbianRule`, and `t ↦ t / ε` rescaling equivalence `rescaledLearningPDE_iff`. |
| `Papers.arxiv_2305_00275.LearningScheme` | `LearningScheme.lean` | `NNLIF_lr.tex` Section 4.2, Eqs. (4.8)–(4.20): uniform weight-time discretization, `v`-wise spectral expansion and `L²` least-squares initial projection, Godunov numerical flux in `w`, fully discrete linear system `learningSchemeVariational_iff_linearSystem`, exact discrete `w`-flux cancellation, joint `(v, w)` discrete mass conservation, and `ε → 0⁺` asymptotic-preserving quasi-stationary limit. |
| `Papers.arxiv_2305_00275.StationaryEntropy` | `StationaryEntropy.lean` | `numerical_test.tex` Section 5.3.2, Eqs. (5.7)–(5.9): analytical stationary density `stationaryDensity` (ODE, self-consistent firing rate, reset slope jump, nonlinear witness) and convex/quadratic relative entropy nonnegativity (`relativeEntropy_nonneg_of_convex`, `relativeEntropy_quadratic_stationaryDensity_nonneg`). |
| `Papers.arxiv_2305_00275.SignalModels` | `SignalModels.lean` | `numerical_test.tex` Sections 5.1 & 5.4, Eqs. (5.1)–(5.3), (5.10)–(5.14): normalized truncated Gaussian initial profile, `L²`-orthogonal heterogeneous inputs `inputSignalOne` / `inputSignalTwo`, periodic switching input `periodicLearningInput` with period-averaging law `integral_periodicLearningInput_eq_average`, and discrimination indicator `discriminationIndicator`. |

---

## Canonical Library Reuse

- **`Mathlib`**: `ContDiffOn`, `HasDerivAt` / `HasDerivWithinAt`, `intervalIntegral`, `ConvexOn`, `Polynomial`, `Matrix.PosDef`, `Module.End.HasEigenvalue`, `Function.Periodic`.
- **`TauCeti`**: `TauCeti.W1p` and `TauCeti.W1p0` (`TauCeti.Analysis.Sobolev.W1p.Interval.{Representative,Trace,AbsolutelyContinuous}`, `TauCeti.Analysis.Sobolev.W1p.Zero`) for the 1D Sobolev spaces $\mathbb{H}^1(V_{\min}, V_F)$ and $\mathbb{H}^1_0(V_{\min}, V_F)$ and continuous endpoint trace evaluation.
- **`PaperLib`**:
  - `Polynomial.legendre` (`PaperLib.Analysis.SpecialFunctions.SphericalHarmonics.Legendre`) for Shen's compact Legendre basis functions.
  - `Matrix.IsLeastSquaresSol` (`PaperLib.NumericalAnalysis.LinearAlgebra.LeastSquares`) for the overdetermined MPGM least-squares normal equations.
  - `MeasureTheory.IsL2LeastSquaresCoeff` (`PaperLib.NumericalAnalysis.Approximation.LeastSquares`) for the $L^2(V_{\min}, V_F)$ initial-condition projection.

---

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2305_00275'
lake exe axioms --module 'Papers.arxiv_2305_00275'
```
