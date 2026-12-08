# Formalization of *A Principle for Global Optimization with Gradients* (`arXiv:2308.09556v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`module` system) formalization of Nils Müller, *A Principle for Global Optimization with
Gradients* (`arXiv:2308.09556v1`, 2023), constructed in namespace `Papers.arxiv_2308_09556` under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero
external or project-specific axioms.

## Formalization Notes

The items below record statement or proof adjustments identified while formalizing `main.tex`
(`arXiv:2308.09556v1`). Each entry cites the exact source location, points to an explicit Lean 4
counterexample illustrating the issue under the stated hypotheses, and records the verified Lean
statements.

### 1. Missing step-size scaling $\sigma_t$ in Algorithm 1 line 3 relative to Theorem 2.1

- **Source location (`arXiv:2308.09556v1`)**: `main.tex`, Algorithm 1 (line 96) and proof of
  Theorem 2.1 (line 160), contrasted with Theorem 2.1 (lines 144 and 154) and Assumption 2.1
  (line 271).
- **Note**: Line 96 writes the empirical least-squares subproblem as minimizing
  $\sum_{j=1}^k \lVert \nabla q_{A,b}(z_j) - \nabla f(x_t + \sigma_t z_j) \rVert^2$ (evaluating
  $\nabla q_{A,b}$ at $z_j$ rather than $\sigma_t z_j$), and line 160 repeats this unscaled form on
  the left-hand side while expanding the right-hand side via $Z_{\cdot, j} := 2\sigma_t z_j$
  (line 144) and $\nabla q_{A,b}(\sigma_t z_j) = (A + A^\top) 2\sigma_t z_j + b$ (line 154). When
  $\sigma_t \neq \pm 1$, minimizing the unscaled objective does not agree with the matrix normal
  equations of Theorem 2.1.
- **Lean counterexample**: `Papers.arxiv_2308_09556.erratum_alg_nlqn_unscaled_mismatch` in
  `Papers/arxiv_2308_09556/WitnessesAndErrata.lean`. On $n = 1$, $k = 2$, $\sigma = 2$, $x = 0$,
  $z = (0, 1)$, and $f(t) = t^2$ (smooth quadratic), $(A, b) = (1/2, 0)$ satisfies
  `IsNscSystem` and minimizes `approxLeastSquaresObj` (`IsBestQuadApprox`) while failing
  `IsUnscaledBestQuadApprox`, whereas $(A', b) = (1, 0)$ satisfies `IsUnscaledBestQuadApprox` while
  failing `IsNscSystem`.
- **Verified Lean statements**: Both objectives are formalized (`approxLeastSquaresObj` and
  `unscaledApproxLeastSquaresObj`). Theorem 2.1 is proved for the scaled objective
  (`Papers.arxiv_2308_09556.isBestQuadApprox_iff_isNscSystem`, matching `main.tex:135–154`) and
  also proved in unscaled form using `unscaledPointMatrix` with columns $2z_j$
  (`Papers.arxiv_2308_09556.isUnscaledBestQuadApprox_iff_isNscSystem`).

### 2. Sampling measure $\Pr$ vs. $\Pr_\sigma$ in Remark (ii) to Theorem 2.2

- **Source location (`arXiv:2308.09556v1`)**: `main.tex`, Remark (ii) to Theorem 2.2 (line 299).
- **Note**: Remark (ii) states that among quadratic candidates having the same second
  derivative as $r$, precisely the optimal ones (for the $\Pr_\sigma$-residual minimization of
  Theorem 2.2) share the first derivative of $r$, provided $\int_{\mathbb{R}^n} \nabla g \,
  \mathrm{d}\Pr = 0$. The expectation hypothesis needs to hold under the scaled measure
  $\Pr_\sigma := \Pr(\sigma^{-1}\cdot)$ appearing in the residual objective rather than under
  the unscaled measure $\Pr$. For nonlinear disturbances $g$ and $\sigma \neq 1$, vanishing mean
  under $\Pr$ does not imply vanishing mean under $\Pr_\sigma$. (Separately, on the same line,
  $\nabla \lVert g \rVert$ is printed for $\lVert \nabla g \rVert$.)
- **Lean counterexample**: `Papers.arxiv_2308_09556.erratum_remark_ii_counterexample` in
  `Papers/arxiv_2308_09556/WitnessesAndErrata.lean`. On $n = 1$ with $\Pr = \tfrac{1}{2}\delta_{-1}
  + \tfrac{1}{2}\delta_1$, $r = 0$, $g(u) = \tfrac{2}{\pi}\sin(\pi u / 2)$, $M = 1$, and
  $\sigma = 2$, every standing hypothesis of Theorem 2.2 holds together with
  $\int \nabla g \, \mathrm{d}\Pr = 0$. Yet $q^*(u) = -u$ uniquely minimizes the
  $\Pr_\sigma$-residual among quadratics with the same second derivative as $r$, with
  $\nabla q^*(0) \neq \nabla r(0)$, while $r$ itself is suboptimal.
- **Verified Lean statements**: `Papers.arxiv_2308_09556.argmin_sameSecondDeriv_iff_eq_firstDeriv`
  and `Papers.arxiv_2308_09556.argmin_sameSecondDeriv_iff_eq_gradient` prove the equivalence for
  an arbitrary probability measure $\mu$ (in particular $\mu = \Pr_\sigma$) satisfying
  $\int \nabla g \, \mathrm{d}\mu = 0$.

### 3. Missing factor $1/2$ in the characteristic-function identity of Theorem 2.3

- **Source location (`arXiv:2308.09556v1`)**: `main.tex`, proof of Theorem 2.3 (lines 436–441,
  evaluated from lines 424–432).
- **Note**: Combining the Euler formula prefactor $\tfrac{1}{4}$ at lines 424–432 with the
  symmetric characteristic-function pairs $\varphi_\sigma(u) + \varphi_\sigma(-u)$ for
  $\cos(\theta) = \tfrac{1}{2}(e^{i\theta} + e^{-i\theta})$ yields an overall prefactor of
  $\tfrac{1}{2}$ in front of $\cos(\psi_j - \psi_\ell) e^{-\frac{1}{2}\sigma^2 \lVert s_j - s_\ell
  \rVert_\Sigma^2} - \cos(\psi_j + \psi_\ell) e^{-\frac{1}{2}\sigma^2 \lVert s_j + s_\ell
  \rVert_\Sigma^2}$. Lines 436–441 omit this factor $\tfrac{1}{2}$, producing an expression twice
  as large as the integral. Because the resulting bound is looser by a factor of $2$, the theorem
  statement Theorem 2.3 (lines 384–385) remains true and holds in sharper form with leading
  factor $1$ instead of $2$.
- **Lean counterexample**: `Papers.arxiv_2308_09556.erratum_resb_factor_half_discrepancy` in
  `Papers/arxiv_2308_09556/WitnessesAndErrata.lean`. For $n = 1$, $m = 2$, $\Sigma = 1$,
  $\sigma = 1$, $a = (1, 0)$, $s = (1, 2)$, $\psi = (\pi/2, 0)$, and $r = 0$, every hypothesis of
  Theorem 2.3 holds, the exact gradient residual is $\tfrac{1}{2}(1 + e^{-2})$, whereas the
  displayed sum at line 436 evaluates to $1 + e^{-2}$.
- **Verified Lean statements**: `Papers.arxiv_2308_09556.integral_sin_mul_sin_multivariateGaussian`
  proves the exact expectation identity with the factor $1/2$, `rastrigin_residual_bound_sharp`
  proves the sharper bound with leading factor $1$, and `rastrigin_residual_bound` proves the
  published theorem (`main.tex:384–385`) with leading factor $2$.

## Source & Attribution

- **Title**: *A Principle for Global Optimization with Gradients*
- **Author(s)**: Nils Müller
- **Copyright**: Copyright © 2023 Nils Müller (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.09556 (`arXiv:2308.09556v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All formalizable theoretical definitions, assumptions, lemmas, theorems, corollaries, and analytical
remarks from Sections 1–2 of `main.tex` (`arXiv:2308.09556v1`) are proved unconditionally under
standard Lean axioms, together with the benchmark objective functions, experimental
line-search/scaling operators, and global minimum proofs for Section 3:

- **Formalized in full (Sections 1–2 & Section 3 definitions/minima)**:
  - Quadratic model $q_{A,b}(x) = \langle x, (A + A^\top) x \rangle + \langle b, x \rangle$ from
    Algorithm 1, bridged to `Optimization.quadraticModel` and `Optimization.qpObj`, alongside both
    scaled and unscaled least-squares gradient-matching objectives.
  - Theorem 2.1 (`isBestQuadApprox_iff_isNscSystem`, `isUnscaledBestQuadApprox_iff_isNscSystem`)
    via the Frobenius-norm representation, mean-centering orthogonality, and symmetric
    completing-the-square identities.
  - Corollary 2.1 (`exists_isNscSystem_iff_exists_lyapunov`, `cor_nsc_unique_step`,
    `cor_nsc_existsUnique_step`) and Remark 1 (`exists_trustRegion_minimizer_of_nonneg` for
    arbitrary radius $\delta \ge 0$, `exists_trustRegion_minimizer` for the unit ball $D^n$, and
    `exists_trustRegion_bestQuadApprox_of_lyapunov`).
  - Assumption 2.1 (`GlivenkoCantelliAssump`, formalized directly as in the source: pointwise in
    $(A, b)$ for a probability measure $\Pr_\infty$ on $(\mathbb{R}^n)^{\mathbb{N}}$, serving as
    the paper's conceptual bridge from empirical to population residuals rather than a logical
    hypothesis of Theorem 2.2) and Theorem 2.2 (`consistency_of_con`) establishing second-moment
    integrability of squared gradient residuals for quadratic models and asymptotic suboptimality
    of any candidate satisfying condition `(CON)`, plus Remark (ii)
    (`argmin_sameSecondDeriv_iff_eq_firstDeriv`, `argmin_sameSecondDeriv_iff_eq_gradient`) stated
    for the scaled sampling measure $\Pr_\sigma$.
  - Theorem 2.3 via `integral_sin_mul_sin_multivariateGaussian` (using Euler's formula and
    `ProbabilityTheory.charFun_multivariateGaussian`), establishing both a sharp factor-$1$ bound
    (`rastrigin_residual_bound_sharp`) and the paper's factor-$2$ bound
    (`rastrigin_residual_bound`).
  - Section 3 benchmark functions (`exp1Objective`, `levyFun`, `salomonFun`,
    `rcigarFunWith`/`rcigarFun`, `siamFun`), operators (`vecAngle`, `exp2LineSearchCandidates`,
    `exp2Linesearch`, `exp2Scaling`, `exp3Scaling`), global minimum proofs (`levyFun_nonneg`,
    `levyFun_one`, `salomonFun_nonneg`, `salomonFun_zero`, `rcigarFunWith_nonneg`,
    `rcigarFunWith_zero`, `rcigarFun_nonneg`, `rcigarFun_zero`, `isMinOn_exp1Objective_zero`),
    concrete $n = 2$ instances, and counterexamples illustrating the three items in
    `## Formalization Notes`.
- **Outside formal scope**:
  - Empirical Monte Carlo plots and finite-budget benchmark comparisons in Section 3 (Figures 1–3)
    and the floating-point global minimum of `siamFun` quoted in Figure 3's caption.
  - On `main.tex:483` and `main.tex:579`, the printed ellipsis $\mathrm{diag}(1, 1 + 100/(n-1),
    \dots, 100)$ leaves the terminal diagonal entry ambiguous between $1 + 100$ and $100$;
    `rcigarFunWith` supports arbitrary nonnegative diagonal weights, while `exp1Objective` and
    `rcigarFun` adopt the stated step formula $1 + i \cdot 100/(n-1)$ (well-defined at $n = 20, 50$
    used in Experiments 1–2). On `main.tex:299`, Remark (ii) writes $\nabla \lVert g \rVert$ for
    $\lVert \nabla g \rVert$.

## Canonical Upstream Carriers

- `EuclideanSpace ℝ (Fin n)` (`Mathlib.Analysis.InnerProductSpace.PiL2`)
- `gradient`, `HasGradientAt` (`Mathlib.Analysis.Calculus.Gradient.Basic`)
- `Matrix.PosDef`, `Matrix.PosSemidef` (`Mathlib.Analysis.Matrix.PosDef`,
  `Mathlib.LinearAlgebra.Matrix.PosDef`)
- `Matrix.Norms.Frobenius`, `Matrix.frobeniusInnerProductSpace`,
  `Matrix.frobenius_inner_eq_trace_conjTranspose_mul`, `Matrix.frobenius_real_inner_eq_sum_mul`
  (`Mathlib.Analysis.Matrix.Normed`, `TauCeti.Analysis.Matrix.Frobenius`)
- `Matrix.toEuclideanCLM` (`Mathlib.Analysis.CStarAlgebra.Matrix`)
- `ProbabilityTheory.multivariateGaussian`, `ProbabilityTheory.stdGaussian`,
  `ProbabilityTheory.charFun_multivariateGaussian`, `ProbabilityTheory.IsGaussian.memLp_two_id`,
  `ProbabilityTheory.variance_eval_multivariateGaussian`
  (`Mathlib.Probability.Distributions.Gaussian.*`, `Mathlib.Probability.Moments.Variance`)
- `MeasureTheory.TendstoInMeasure` (`Mathlib.MeasureTheory.Function.ConvergenceInMeasure`)
- `Optimization.quadraticModel`, `Optimization.hasGradientAt_quadraticModel`
  (`PaperLib.Optimization.TrustRegion.QuadraticModel`)
- `Optimization.qpObj`, `Optimization.qpUnconstrainedMin`,
  `Optimization.existsUnique_isMinOn_qpObj_univ_of_posDef`
  (`PaperLib.Optimization.NonlinearProgramming.QuadraticProgram`)

## Module Structure

| Module | Source Coverage (`main.tex`, `arXiv:2308.09556v1`) | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2308_09556/Defs.lean` | Algorithm 1, Theorem 2.1, Corollary 2.1, Assumption 2.1, Theorem 2.2, Theorem 2.3, Sec. 3 | `quadApprox`, `IsQuadraticFun`, `IsBestQuadApprox`, `IsNscSystem`, `IsPosQuadratic`, `IsLyapunovStepSystem`, `scaledMeasure`, `quadGradResidual`, `GlivenkoCantelliAssump`, `sigmaNorm`, `rastriginDisturbance`, `rastriginMinSep`, `exp1Objective`, `levyFun`, `salomonFun`, `rcigarFunWith`, `rcigarFun`, `siamFun` |
| `Papers/arxiv_2308_09556/LyapunovConditions.lean` | Theorem 2.1 (`130-210`), Corollary 2.1 (`213-263`), Remark 1 (`225-232`) | `approxLeastSquaresObj_eq_frobenius`, `isBestQuadApprox_iff_isNscSystem`, `isUnscaledBestQuadApprox_iff_isNscSystem`, `isNscSystem_of_lyapunovEq`, `exists_isNscSystem_iff_exists_lyapunov`, `cor_nsc_unique_step`, `cor_nsc_existsUnique_step`, `exists_trustRegion_minimizer_of_nonneg`, `exists_trustRegion_minimizer`, `exists_trustRegion_bestQuadApprox_of_lyapunov` |
| `Papers/arxiv_2308_09556/ConsistencyAndRastrigin.lean` | Theorem 2.2 & Remarks (`275-366`), Theorem 2.3 (`370-475`) | `integrable_quadGradResidual_of_secondMoment`, `quadGradResidual_self_le_sq`, `quadGradResidual_affine_lower_bound`, `consistency_of_con`, `argmin_sameSecondDeriv_iff_eq_firstDeriv`, `scaledMeasure_multivariateGaussian_zero`, `integral_sin_mul_sin_multivariateGaussian`, `rastrigin_residual_bound_sharp`, `rastrigin_residual_bound` |
| `Papers/arxiv_2308_09556/WitnessesAndErrata.lean` | Sec. 3 minima (`483, 560, 571-604, 659`), concrete instances, formalization-note counterexamples | `levyFun_nonneg`, `levyFun_one`, `salomonFun_nonneg`, `salomonFun_zero`, `rcigarFunWith_nonneg`, `rcigarFun_nonneg`, `isMinOn_exp1Objective_zero`, `thm_nsc_cor_nsc_witness_fin2`, `thm_lanc_witness_fin2`, `thm_resb_witness_fin2`, `erratum_*` |
| `Papers/arxiv_2308_09556/` | Public umbrella | Re-exports all four submodules |

## Verification

Verified on `HEAD` with `lake build`, `lake exe runLinter --no-build`, `lake exe module-system Papers.arxiv_2308_09556`, and `lake exe axioms
--module Papers.arxiv_2308_09556`. All declarations depend solely on the standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).
