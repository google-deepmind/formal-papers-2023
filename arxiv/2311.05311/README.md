# Newton-GSOR Method for Solving Large-Scale Unconstrained Optimization Problems (`arXiv:2311.05311`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (with standard Lean axioms `propext`, `Classical.choice`, `Quot.sound`) of the
analytical framework, iterative schemes, convergence guarantees, and benchmark test objectives from
Ray and Saha's preprint on the Newton-GSOR method.

## Formalization Notes

The notes below record mathematical discrepancies identified during the Lean 4 formalization of the
compiled preprint source:

* **Source**: Santoshi Subhalaxmi Ray and Manideepa Saha, *"Newton-GSOR method for solving
  large-scale unconstrained optimization problems"*, `arXiv:2311.05311` (staged source
  `SubS23.tex`, lines `1–506` strictly before `\end{document}`, dated
  `2023-11-09` in `SOURCE_LICENSE.txt`; no `vN` version suffix is recorded).

Each mathematical statement discrepancy below is accompanied by a compiling Lean 4 counterexample on
genuine `EuclideanSpace ℝ (Fin n)` objectives satisfying the paper's standing hypotheses, together
with the repaired formal statement.

---

### 1. Sign choices in line-search preconditioner `C_k` (`SubS23.tex`, lines 135–138)

* **Compiled source statement**: Under `d_k = -C_k ∇f(x^{(k)})` (`(1.4)`, line 136), line
  138 states: *"If `C_k = -I`, then equation `(1.3)` is known as the steepest descent method. By
  taking `-C_k` as the exact Hessian matrix and approximate Hessian matrix, the method `(1.2)` is
  respectively, known as Newton and quasi-newton method."*
* **Note**: Substituting `C_k = -I` gives `d_k = +∇f(x^{(k)})`, which is the steepest ascent
  direction; similarly taking `-C_k = H(x^{(k)})` gives `d_k = +H(x^{(k)}) ∇f(x^{(k)})` rather than
  the Newton direction `-H(x^{(k)})⁻¹ ∇f(x^{(k)})`.
* **Lean witness**: [`Papers.arxiv_2311_05311.erratum_steepest_ascent_and_neg_hessian`](Papers/arxiv_2311_05311/OptimalityAndNewton.lean)
  exhibits the smooth `1`-strongly convex objective `f(x) = ½ ‖x‖²` on `EuclideanSpace ℝ (Fin 2)` at
  `x = !₂[1, 0]` (`∇f(x) = x`, `H(x) = I`), showing `matrixDescentDir (-1) f x = x`,
  `matrixDescentDir (-H(x)) f x = x`, `⟪∇f(x), x⟫ > 0`, and `f(x + x) > f(x)`.
* **Formalized statement**: [`Papers.arxiv_2311_05311.matrixDescentDir_one_left`](Papers/arxiv_2311_05311/OptimalityAndNewton.lean) (`C_k = I`
  yields `-∇f(x)`) and [`Papers.arxiv_2311_05311.inner_grad_matrixDescentDir_neg_of_posDef`](Papers/arxiv_2311_05311/OptimalityAndNewton.lean)
  (`⟪∇f(x), -C ∇f(x)⟫ < 0` whenever `C` is positive definite and `∇f(x) ≠ 0`, including `C = H(x)⁻¹`).

---

### 2. Undamped pure Newton monotone decrease claim (`SubS23.tex`, line 140)

* **Compiled source statement**: Equation `(1.5)` (line 140) asserts without step-size
  damping that the search direction in Newton's method ensures `f(x^{(k+1)}) < f(x^{(k)})`.
* **Note**: With unit step size `α_k = 1`, even a smooth (`C^∞`) strictly convex function whose
  Hessian is everywhere positive definite can satisfy `f(x + d_k) > f(x)` when `x` lies outside the
  quadratic attraction basin.
* **Lean witness**: [`Papers.arxiv_2311_05311.erratum_newton_step_increases_strictly_convex`](Papers/arxiv_2311_05311/OptimalityAndNewton.lean)
  exhibits `f(x) = √(1 + x₀²)` on `EuclideanSpace ℝ (Fin 1)` (proved `ContDiff ℝ ⊤`,
  `StrictConvexOn ℝ univ`, and everywhere positive definite Hessian) at `x = !₂[2]`, where
  `newtonStep f x = !₂[-8]` and `f(x) = √5 < √65 = f(newtonStep f x)`.
* **Formalized statement**: [`Papers.arxiv_2311_05311.exists_step_lt_of_posDef_newtonDir`](Papers/arxiv_2311_05311/OptimalityAndNewton.lean)
  proves that whenever `f` is differentiable at `x`, `H(x)` is positive definite, and `∇f(x) ≠ 0`,
  there exists `δ > 0` such that `f(x + α d_k) < f(x)` for every damped step size `α ∈ (0, δ)`.

---

### 3. Sign and update formula in Algorithm 1 (`SubS23.tex`, lines 185 & 187)

* **Compiled source statement**: Step 2(i) (line 185) sets `d_k := -H(x^{(k)})⁻¹ ∇f(x^{(k)}) = -H⁻¹ f̂`
  (where line 176 defines `f̂ = -∇f(x^{(k)})`), and Step 2(iii) (line 187) writes
  `x^{(k+1)} := x^{(k)} + α_k x^{(k)}`.
* **Note**:
  1. Substituting `f̂ = -∇f` into `-H⁻¹ f̂` flips the sign to `+H⁻¹ ∇f`, yielding an ascent direction.
  2. Adding `α_k x^{(k)}` at `α_k = 1` doubles the iterate (`x^{(k+1)} = 2 x^{(k)}`) instead of
     stepping along `d_k`.
* **Lean witness**: [`Papers.arxiv_2311_05311.erratum_alg1_sign_and_update`](Papers/arxiv_2311_05311/OptimalityAndNewton.lean) verifies on
  `f(x) = ½ ‖x‖²` over `EuclideanSpace ℝ (Fin 2)` that `-H⁻¹ f̂ = x₀` satisfies `⟪∇f(x₀), x₀⟫ > 0`
  and `x ↦ x + x` gives `‖x^{(k)}‖ = 2^k ‖x₀‖` for every `x₀ ≠ 0`.
* **Formalized statement**: [`Papers.arxiv_2311_05311.newtonDir`](Papers/arxiv_2311_05311/OptimalityAndNewton.lean) computes `-H(x)⁻¹ ∇f(x) =
  H(x)⁻¹ (-∇f(x))`, [`Papers.arxiv_2311_05311.newtonStep`](Papers/arxiv_2311_05311/OptimalityAndNewton.lean) uses `x + d_k`, and
  [`Papers.arxiv_2311_05311.newtonStep_quadratic_eq_min`](Papers/arxiv_2311_05311/OptimalityAndNewton.lean) proves exact one-step convergence
  on arbitrary SPD quadratics.

---

### 4. Relaxation parameter upper endpoint `ω = 2` in Algorithm 2 (`SubS23.tex`, line 256)

* **Compiled source statement**: Algorithm 2 Step 1 (line 256) initializes `ω ∈ (1, 2]`.
* **Note**: Generalized SOR fails the Stein–Lyapunov contraction condition (`0 < ω < 2`) at the
  right endpoint `ω = 2`. At `ω = 2`, the inner GSOR sequence can oscillate with constant nonzero step
  differences and never satisfy the inner stopping criterion `‖d^{(k+1)} - d^{(k)}‖ < ε₂`. (Note
  also that Algorithm 2 handles generalized over-relaxation for `ω ∈ (0, 2)`, where `ω ∈ (0, 1]` also
  covers under-relaxation and GGS.)
* **Lean witness**: [`Papers.arxiv_2311_05311.erratum_alg2_omega_two_oscillates`](Papers/arxiv_2311_05311/NewtonGSOR.lean) proves for every
  `n ≥ 1`, `c : ℝ`, `m : ℕ`, and `x ≠ 0` on `f(x) = ½ ‖x‖² + c` that at `ω = 2` from `d₀ = 0`, the
  inner iterates alternate between `0` and `-2x` with `‖d^{(k+1)} - d^{(k)}‖ = 2‖x‖` for all `k`. In
  [`Matrix.PosDef.mem_Ioo_zero_two_of_spectralRadius_gsorMatrix_lt_one`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumericalAnalysis/LinearAlgebra/GeneralizedSplitting.lean)
  also establishes `0 < ω < 2` as a necessary condition whenever `A.PosDef` and
  `(bandedPart m A).PosSemidef`.
* **Formalized statement**: Restricting to `ω ∈ Set.Ioo (0 : ℝ) 2`,
  [`Papers.arxiv_2311_05311.gsorInnerIter_tendsto_newtonDir_of_posDef`](Papers/arxiv_2311_05311/NewtonGSOR.lean) and
  [`Papers.arxiv_2311_05311.exists_gsorInnerIter_succ_sub_lt_of_posDef`](Papers/arxiv_2311_05311/NewtonGSOR.lean) guarantee inner convergence
  and finite-step termination for all `ε₂ > 0`.

---

### 5. Objective-value outer stopping criterion in Algorithm 2 (`SubS23.tex`, line 258)

* **Compiled source statement**: Algorithm 2 Step 3 (line 258) terminates the outer loop when
  `‖f(x^{(k)})‖ < ε₁`.
* **Note**: Testing the scalar function value `|f(x^{(k)})|` instead of the gradient norm
  `‖∇f(x^{(k)})‖` fails in both directions: adding a positive constant to `f` leaves all iterates and
  the minimizer unchanged while preventing termination at the exact minimizer (`|f(x^*)| ≥ ε₁`), and a
  zero-crossing of `f` away from critical points causes premature termination (`f(x) = 0` with
  `∇f(x) ≠ 0`).
* **Lean witness**: [`Papers.arxiv_2311_05311.erratum_alg2_stopping_value_vs_grad`](Papers/arxiv_2311_05311/NewtonGSOR.lean) constructs both
  failures on `EuclideanSpace ℝ (Fin 2)`: `f(x) = ½ ‖x‖² + 10` has unique global minimizer `0` with
  `∇f(0) = 0` yet `¬ ‖f(0)‖ < ε₁` for all `ε₁ ≤ 10`; `g(x) = ½ ‖x‖² - ½` satisfies `‖g(!₂[1, 0])‖ =
  0 < ε₁` for every `ε₁ > 0` while `∇g(!₂[1, 0]) ≠ 0` and `g(0) < g(!₂[1, 0])`.
* **Formalized statement**: [`Papers.arxiv_2311_05311.newtonGSORAlgStep`](Papers/arxiv_2311_05311/NewtonGSOR.lean) stops on `‖∇f(x)‖ < ε₁`
  ([`Papers.arxiv_2311_05311.newtonGSORAlgIter_fixed_of_norm_grad_lt`](Papers/arxiv_2311_05311/NewtonGSOR.lean)).

---

### 6. RHS Laplacian symbol and sign in Algorithm 2 (`SubS23.tex`, line 261)

* **Compiled source statement**: Algorithm 2 Step 3(b) (line 261) computes `f̂ := Δf(x^{(k)})` instead
  of `-∇f(x^{(k)})`.
* **Note**: `Δf` denotes the scalar Laplacian `∑_i H_{ii}(x)` rather than the negative gradient
  vector `-∇f(x)` (`n`-vector). Even interpreting `Δ` as a typographical substitute for `∇`, omitting
  the minus sign solves `H(x) d = +∇f(x)`, producing an ascent direction.
* **Lean witness**: [`Papers.arxiv_2311_05311.erratum_alg2_laplacian_sign`](Papers/arxiv_2311_05311/NewtonGSOR.lean) shows on
  `f(x) = ½ ‖x‖²` over `EuclideanSpace ℝ (Fin 2)` that the scalar Laplacian `∑ i, H_{ii}(x₀)` equals `2`
  and that `d = H(x₀)⁻¹ (+∇f(x₀)) = x₀` satisfies `⟪∇f(x₀), d⟫ > 0` with `‖(x ↦ x + d)^[k] x₀‖ =
  2^k ‖x₀‖` for every `x₀ ≠ 0`.
* **Formalized statement**: [`Papers.arxiv_2311_05311.gsorInnerStep`](Papers/arxiv_2311_05311/NewtonGSOR.lean) uses `f̂ = -∇f(x)` throughout
  the inner loop, yielding first-step strict descent from `d₀ = 0`
  ([`Papers.arxiv_2311_05311.inner_grad_gsorInnerIter_one_neg_of_posDef`](Papers/arxiv_2311_05311/NewtonGSOR.lean)) and SPD quadratic
  convergence ([`Papers.arxiv_2311_05311.norm_newtonGSORStep_quadratic_sub_min_le`](Papers/arxiv_2311_05311/NewtonGSOR.lean)).

---

### 7. Non-convexity of Section 3 test objectives and non-uniqueness of `DIAG-AUP1` minimizers (`SubS23.tex`, lines 121, 281–283, 366–369)

* **Compiled source statements**:
  - Line 121 restricts attention to objectives `f : ℝ^n → ℝ` that are *"convex and twice
    continuously differentiable"*.
  - Example 3.1 (`LIARWHD`, lines 281–283) takes `f(x) = ∑_{i=1}^n 4(x_i^2 - x_1)^2 + ∑_{i=1}^n (x_i - 1)^2`.
  - Example 3.2 (`DIAG-AUP1`, lines 366–369) takes `f(x) = ∑_{i=1}^n 4(x_i^2 - x_1)^2 + ∑_{i=1}^n (x_i^2 - 1)^2`
    and writes *"This function also achieves global minimum `f^* = 0` at `x^* = (1, 1, …, 1)`"*.
* **Discrepancy / Formalization Notes**:
  1. Neither `LIARWHD` nor `DIAG-AUP1` is globally convex on `ℝ^n` in any dimension `n ≥ 1`, because
     each includes the quartic non-convex coupling `4(x_i^2 - x_1)^2` (and `DIAG-AUP1` also includes
     `(x_i^2 - 1)^2`). Thus Section 1's global convexity assumption does not hold globally for the
     Section 3 test problems, although both functions remain locally strictly convex near `(1, …, 1)`
     where their Hessians are positive definite.
  2. While `LIARWHD` has the unique global minimizer `(1, …, 1)` (`isMinOn_liarwhd_iff`), `DIAG-AUP1`
     achieves `f(x) = 0` at all `2^{n - 1}` points satisfying `x_1 = 1` and `x_i ∈ {1, -1}` for
     `i = 2, …, n`. For `n ≥ 2`, `(1, -1, …, -1)` is a distinct global minimizer with `f = 0`.
* **Lean witnesses**:
  - [`Papers.arxiv_2311_05311.not_convexOn_liarwhd`](Papers/arxiv_2311_05311/NumericalExperiments.lean) proves `¬ ConvexOn ℝ univ liarwhd` for
    all `n ≥ 1` (`½ f(¼,…) + ½ f(¾,…) < f(½,…)`).
  - [`Papers.arxiv_2311_05311.not_convexOn_diagAup1`](Papers/arxiv_2311_05311/NumericalExperiments.lean) proves `¬ ConvexOn ℝ univ diagAup1`
    for all `n ≥ 1` (`½ f(0,…) + ½ f(1,…) < f(½,…)`).
  - [`Papers.arxiv_2311_05311.isMinOn_diagAup1_iff`](Papers/arxiv_2311_05311/NumericalExperiments.lean) and
    [`Papers.arxiv_2311_05311.diagAup1_alt_minimizers_Fin_ge_two`](Papers/arxiv_2311_05311/NumericalExperiments.lean) classify all global
    minimizers of `diagAup1` and construct `(1, -1, …, -1) ≠ onesVec n` with `diagAup1 xAlt = 0` for
    all `n ≥ 2`.

---

### Minor Typographical Notes in `SubS23.tex`

The following minor formatting slips in the compiled TeX are adjusted silently in the formalization:

* Line 205–220 (`E_m`): the `(n, n - m - 1)` off-band block displays `-a_{n-m-1, n}` where row/column
  indices are transposed relative to the lower part `E_m` (`j + m < i`), whereas lines 224–229 (`F_m`)
  correctly have `-a_{1, m+2}, …, -a_{n-m-1, n}` (`i + m < j`).
* Line 262: `H = T_m - E_m, F_m` prints a comma instead of `-` (`H = T_m - E_m - F_m`, as at line 194).
* Lines 267–268: Step 3 contains two items labeled `e.)`; step (e) redirects failed inner convergence to
  step (b) (recomputing `f̂, H` in place of repeating inner step (d)) and uses `d^{(k)}` rather than
  `d^{(k+1)}` in the second `e.)`.

## Source & Attribution

* **Title**: *Newton-GSOR method for solving large-scale unconstrained optimization problems*
* **Authors**: Santoshi Subhalaxmi Ray and Manideepa Saha
* **Copyright**: Copyright © 2023 Santoshi Subhalaxmi Ray and Manideepa Saha (retained by the
  authors under the source license; no copyright notice appears inside `SubS23.tex`)
* **Source**: <https://arxiv.org/abs/2311.05311> (`arXiv:2311.05311v1`, staged source dated
  `2023-11-09` in `SOURCE_LICENSE.txt`; no `vN` version suffix is recorded in the staged source)
* **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`),
  <https://creativecommons.org/licenses/by/4.0/> (legal text:
  <https://creativecommons.org/licenses/by/4.0/legalcode>)
* **Disclaimer of Warranties**: The source work and this adaptation are provided on an "as-is"
  basis without warranties or representations of any kind (see Section 5 of the CC BY 4.0 legal
  code).
* **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2311_05311/`,
  the modules under `Papers/arxiv_2311_05311/`, and the accompanying `README.md`)
  is an AI-generated adaptation translated from `SubS23.tex`
  (compiled lines `1–506`, stopping strictly at `\end{document}`), with minor sign, update,
  stopping-criterion, and domain corrections explicitly documented and witnessed in
  `## Formalization Notes`. No endorsement by or affiliation with the original authors or
  copyright holders is implied.

## Mathematical Scope

This formalization covers all analytical results, algorithms, convergence theorems, and test
functions in the compiled source `SubS23.tex` (`lines 1–506`):

1. **First-order optimality, line search, Taylor model, and Newton iteration** (Sections 1–2):
   - Fermat's necessary and sufficient first-order optimality condition (`∇ f x = 0`) for
     unconstrained convex differentiable and `C²` objectives on `EuclideanSpace ℝ (Fin n)`.
   - Line-search steps `x + α • d`, matrix-preconditioned descent directions `-C ∇f(x)`, strict
     descent for positive definite preconditioners `C`, and small-step decrease guarantees.
   - Exact Hessian matrix `hessianMatrix f x`, second-order Taylor quadratic model `quadTaylorModel`,
     exact `C²` Peano remainder `o(‖y - x‖²)` and `C³` remainder `O(‖y - x‖³)`, global
     minimization of `quadTaylorModel` at `newtonStep f x`, and one-step quadratic convergence.
2. **Banded Generalized Splittings and Newton-GSOR Convergence** (Section 2):
   - General banded stationary splitting theory in
     `PaperLib.NumericalAnalysis.LinearAlgebra.GeneralizedSplitting`: three-way decomposition
     `A = T_m - E_m - F_m`, GJ/GGS/GSOR iteration matrices, `m = 0` and `ω = 1` reductions,
     strict row diagonal dominance spectral-radius contraction (`ω ∈ (0, 1]`), Generalized
     Ostrowski–Reich convergence (`A.PosDef`, `(bandedPart m A).PosDef`, `ω ∈ (0, 2)`), and the
     Stein–Lyapunov relaxation barrier (`0 < ω < 2`).
   - Application to the inner Newton linear system `H(x) d = -∇f(x)`: residual identities at steps
     `k` and `k + 1`, exact error representation `d_{k+1} - d^* = -H⁻¹ N_ω (d_{k+1} - d_k)`,
     strict row diagonal dominance and Generalized Ostrowski–Reich convergence to `newtonDir f x`,
     finite-step inner termination (`‖d_{k+1} - d_k‖ < ε₂`), first-step strict descent from
     `d₀ = 0`, asymptotic and explicit-tolerance descent, and repaired Algorithm 2 convergence on
     SPD quadratics.
3. **Numerical Experiment Benchmark Objectives** (Section 3):
   - Exact formalization of the `LIARWHD` (Example 3.1) and `DIAG-AUP1` (Example 3.2) functions on
     `EuclideanSpace ℝ (Fin n)` (`n ≥ 1`): `C^∞` smoothness, nonnegativity, exact zero-level and
     global minimizer characterizations (showing `2^{n - 1}` distinct global minimizers for
     `DIAG-AUP1` when `n ≥ 2`), closed-form gradients and Hessians, uniform SPD properties of both
     full Hessians and all `m`-band truncations at `(1, …, 1)`, failure of strict row diagonal
     dominance for `LIARWHD` when `n ≥ 3`, Generalized Ostrowski–Reich inner convergence at
     `(1, …, 1)`, and non-convexity witnesses on `ℝ^n`.

**Empirical tables out of scope**: The MATLAB R2022b floating-point wall-clock timings and iteration
counts reported in Section 3 (Tables 1–4) are empirical benchmark measurements rather than
mathematical theorems and are not executed or reproduced in Lean. Section 4 is a brief prose
summary containing no further mathematical statements.

## Module Structure

| Module / File | Source Mapping (`SubS23.tex`) | Summary |
|:--- |:--- |:--- |
| `Papers/arxiv_2311_05311/` | Umbrella (`lines 1–506`) | Re-exports all paper modules with full attribution and scope |
| [`OptimalityAndNewton.lean`](Papers/arxiv_2311_05311/OptimalityAndNewton.lean) | Sec. 1 `(1.1)`–`(1.5)`, Sec. 2 Thm. 2.1, `(2.1)`–`(2.4)`, Alg. 1 | First-order optimality, Taylor quadratic model, exact Newton step, and Sec. 1–2 discrepancy witnesses |
| [`NewtonGSOR.lean`](Papers/arxiv_2311_05311/NewtonGSOR.lean) | Sec. 2 `(2.5)`–`(2.7)`, `H_k = T_m - E_m - F_m`, Alg. 2 | Banded inner GJ/GGS/GSOR schemes, convergence & descent proofs, repaired Alg. 2, and Alg. 2 discrepancy witnesses |
| [`NumericalExperiments.lean`](Papers/arxiv_2311_05311/NumericalExperiments.lean) | Sec. 3 Examples 3.1–3.2 | `LIARWHD` & `DIAG-AUP1` calculus, SPD bandings, non-diagonal-dominance, GSOR convergence, and non-convexity |

Reusable banded matrix splitting and Generalized Ostrowski–Reich results are hosted in
`PaperLib.NumericalAnalysis.LinearAlgebra.GeneralizedSplitting`.

## Verification

All Lean modules are `sorry`-free and verified with Lean `v4.36.0` using only the three
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2311_05311
```
