# Analyzing Inexact Hypergradients for Bilevel Learning (`arXiv:2301.04764`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Matthias J. Ehrhardt and Lindon Roberts, *Analyzing Inexact Hypergradients for Bilevel Learning*.

## Formalization Notes

Mathematical statement discrepancies and minor editorial notes identified in the compiled LaTeX source `main_arxiv_revised2.tex` of Matthias J. Ehrhardt and Lindon Roberts, *Analyzing Inexact Hypergradients for Bilevel Learning* (`arXiv:2301.04764`), together with compiling Lean 4 counterexamples and amended statements.

### Mathematical Statement Discrepancies

### 1. Continuity-Only Hypotheses in Assumption 1 (Section 2, lines 220–228)

- **Compiled statement**: Assumption 1 states that each $g_i$ is $C^2$ and uniformly $\mu_i(\theta)$-strongly convex / $L_i(\theta)$-smooth in $y$, and that $g_i$, $\partial_y g_i$, and $\partial_{yy} g_i$ are continuous in $\theta$. The immediately following paragraph (line 228) concludes that under Assumption 1, $\theta \mapsto x_i^*(\theta)$ is $C^1$ with derivative $\partial x_i^*(\theta) = D_i(x_i^*(\theta), \theta)^T$ involving $B_i = \partial_y \partial_\theta g_i$.
- **Note**: Mere continuity in $\theta$ does not ensure differentiability with respect to $\theta$ of either $\partial_y g_i(y, \theta)$ or the minimizer $\theta \mapsto x_i^*(\theta)$.
- **Counterexample**: `Papers.arxiv_2301_04764.errata_ass_smoothness_continuity_only_counterexample` (`WitnessesAndErrata.lean`) exhibits $g(y, \theta) = \tfrac{1}{2} y_0^2 - |\theta_0| y_0$ on $\mathbb{R}^1 \times \mathbb{R}^1$, where $y \mapsto g(y, \theta)$ is $C^\infty$ with Hessian $1$ ($\mu = L = 1$) and $g$, $\partial_y g$, $\partial_{yy} g$ are all continuous in $\theta$, yet $x^*(\theta) = |\theta_0|$ is not differentiable at $\theta = 0$.
- **Amended formalization**: `ParametricLowerSmoothStrongConvex` (`Background.lean`) adds joint $C^1$ regularity of $(\theta, y) \mapsto \partial_y g(y, \theta)$, under which `hasFDerivAt_lowerMin`, `contDiff_lowerMin`, and `hasGradientAt_bilevelObj` are proved.

### 2. Non-Strict Upper Step-Size Bound in IAD+HB Convergence (Theorem 6, Section 2.2, line 446)

- **Compiled statement**: The second bullet of Theorem 6 (line 446) assumes $\beta \in [0, 1)$, $\alpha \le 2(1 + \beta)/L$, and $\gamma > 0$, concluding linear contraction of IAD+HB at rate $\lambda_{HB} + \gamma$ with $\lambda_{HB} \in [0, 1)$.
- **Note**: At the boundary $\alpha = 2(1 + \beta)/L$, the Heavy Ball companion matrix attains spectral radius $1$ on the eigenmode $L$ and need not contract.
- **Counterexample**: `Papers.arxiv_2301_04764.errata_iadHb_boundary_stepsize_counterexample` (`WitnessesAndErrata.lean`) constructs a $1$-dimensional quadratic bilevel problem ($\mu = L = 1$, $B_{\max} = 1$, $g(y, \theta) = \tfrac{1}{2} y_0^2 - \theta_0 y_0$, $f(y) = y_0$, $\theta = 1$, $\beta = 0 \in [0, 1)$, $\alpha = 2 = 2(1 + \beta)/L$) satisfying all smoothness, bounded-Jacobian, and Lipschitz assumptions where the hypergradient error equals $1 = \|\nabla f(x^{(K)})\|$ for every $K \ge 0$, giving a counterexample to every $\lambda_{HB} \in [0, 1)$.
- **Amended formalization**: `iadHbEstimate_sub_iftMatrix_le_rate` and `iadHbEstimate_sub_iftMatrix_le` (`SpecializedRates.lean`) enforce the strict inequality $0 < \alpha < 2(1 + \beta)/L$ (following the corresponding strict companion-radius analysis) and prove uniform contraction with a constant $c > 0$ independent of both $y$ and $K$.

### 3. Inverse-Hessian Norm Bound Typo (Lemmas 12 & 14, Section 4.1, lines 639, 653, 694)

- **Compiled statement**: Lemmas 12 (lines 639, 653) and 14 (line 694) state the hypothesis $\|A(x)^{-1}\| \le \mu$ while deriving the bounds $L_D(x) = \|B(x)\| L_{A^{-1}} + L_B / \mu$ and $L_{A^{-1}} \le L_A / \mu^2$.
- **Note**: The correct inverse-Hessian bound established earlier in (2.4) (line 239) and used in Lemma 11 (line 618) is $\|A(x)^{-1}\| \le \mu^{-1}$, not $\|A(x)^{-1}\| \le \mu$. Under the literal inequality $\|A(x)^{-1}\| \le \mu$, both conclusions fail whenever $\mu > 1$.
- **Counterexamples**:
  - `Papers.arxiv_2301_04764.errata_hessYY_inv_lipschitz_mu_typo_counterexample` (`ErrorBounds.lean`) constructs $g(y, \theta) = \tfrac{3}{8} y_0^2 - \tfrac{1}{4}\cos y_0$ on $\mathbb{R}^1$ (`LowerSmoothStrongConvex g 0 (1 / 2) 1`, $L_A = 1/4$, $\|(A(y))^{-1}\| \le \mu := 2$), where $\|A(0)^{-1} - A(\pi)^{-1}\| = 1 > \tfrac{\pi}{16} = (L_A / \mu^2) \|0 - \pi\|$.
  - `Papers.arxiv_2301_04764.errata_iftMatrix_lipschitz_mu_typo_counterexample` (`ErrorBounds.lean`) constructs $g(y, \theta) = \tfrac{1}{4} y_0^2 + \tfrac{1}{2} y_0^2 \theta_0$ on $\mathbb{R}^1$ ($\mu := 2$, $L_{A^{-1}} = 0$, $L_B = 1$, $\|A(y)^{-1}\| = 2 \le \mu$), where $\|D(0) - D(1)\| = 2 > \tfrac{1}{2} = L_D(0) \|0 - 1\|$.
- **Amended formalization**: `l2_opNorm_hessYY_inv_sub_le` and `l2_opNorm_iftMatrix_sub_le` (`ErrorBounds.lean`) use the corrected hypothesis `‖(hessYY g θ y)⁻¹‖ ≤ μ⁻¹`.

### 4. Non-Quadratic Heavy Ball Convergence Claim ((4.3), Section 4.2, lines 772–775)

- **Compiled statement**: Section 4.2 writes that for general strongly convex smooth lower-level objectives $g$, Polyak's Heavy Ball method with optimal parameters $\alpha = 4 / (\sqrt{L} + \sqrt{\mu})^2$ and $\beta = (\lambda_{HB}^*)^2$ satisfies $\|x^{(k)} - x^*\| \le c (\lambda_{HB}^* + \gamma)^k \|x^{(0)} - x^*\|$ for every $\gamma > 0$.
- **Note**: As established by Lessard–Recht–Packard (2016), optimal Heavy Ball can fail to converge globally on $C^2$ strongly convex smooth non-quadratic functions.
- **Counterexample**: `Papers.arxiv_2301_04764.errata_hb_nonquadratic_threeCycle_counterexample` (`WitnessesAndErrata.lean`, lifting `Optimization.heavyBall_nonquadratic_threeCycle_counterexample`) constructs a $C^2$ $1$-strongly convex, $121$-smooth lower-level objective $g(y, \theta) = g_0(y_0) - \theta_0 y_0$ on $\mathbb{R}^1$ (`ParametricLowerSmoothStrongConvex g (fun _ ↦ 1) (fun _ ↦ 121)`, constant coupling $B = -1$) for which optimal Heavy Ball ($\alpha = 1/36$, $\beta = 25/36$) initialized at $(0, 0)$ is trapped in a $3$-cycle with $\|x^{(14 + 3 j)} - x^*\| \ge 1$ for all $j \in \mathbb{N}$ and does not converge to $x^*$.
- **Amended formalization**: `lowerHbIter_quad_sub_lowerMin_le_optimal` and `lowerHbIter_quad_sub_lowerMin_le_optimal_same` (`SpecializedRates.lean`) formalize the bound for quadratic lower-level objectives ($\partial_y g(y, \theta) = A y - b$ with $\mu I \preceq A \preceq L I$).

### Minor Notation and Presentation Notes

- **Theorem 6 (Section 2.2, lines 436–452)**:
  - The literal inequalities $\alpha \le 1/L$ (line 441) and $\alpha \le 2(1+\beta)/L$ (line 446) tacitly require positive step size $\alpha > 0$, which is made explicit in Lean.
  - Line 446 prints $H_K$ for $h^{(K)}$.
  - Assumption 2 (`LowerJacobianLipschitz`) is assumed in the theorem header (line 437) but is not needed for fixed-$y$ convergence of IAD+GD or IAD+HB; `iadGdEstimate_sub_iftMatrix_le` and `iadHbEstimate_sub_iftMatrix_le` omit the unused hypothesis.
- **Theorem 5 (Section 2.1, line 340)**: The theorem prose states IFT+CG while the preceding sentence (line 336) notes that any linear solver achieving residual at most $\delta$ suffices; `ift_hypergrad_linear_bound_of_lt` (`ErrorBounds.lean`) covers arbitrary `qtilde` satisfying the residual bound.
- **Proofs of Theorems 9 and 10 (Section 4.1, lines 713–749)**: $\|\tilde h - h\|$ is written in place of $\|\tilde h - h^*\|$.

## Source & Attribution

- **Title**: *Analyzing Inexact Hypergradients for Bilevel Learning*
- **Authors**: Matthias J. Ehrhardt and Lindon Roberts
- **Source**: [https://arxiv.org/abs/2301.04764](https://arxiv.org/abs/2301.04764) (`arXiv:2301.04764v2`, compiled source `main_arxiv_revised2.tex`; published 2023-01-11, `math.OC`)
- **Copyright**: Copyright © 2023 Matthias J. Ehrhardt and Lindon Roberts (retained under the Creative Commons Attribution 4.0 International license)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (full legal text: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source work and this formalization are provided as-is without warranties of any kind (see Section 5 of CC BY 4.0 at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv-2301.04764/`, the umbrella `Papers/arxiv_2301_04764/`, this `README.md` are an AI-generated formalization adapted from the source preprint, translating its definitions, theorems, and proofs into Lean 4 (including documented statement refinements recorded in [Formalization Notes](#formalization-notes)). No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope

- **Zero `sorry`s and zero external axioms**: Every theorem, lemma, witness, and counterexample is proved from Mathlib, TauCeti, and add-only PaperLib modules under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Formalized content (compiled Sections 1–4)**: Every formal mathematical definition, assumption, algorithm, theorem, lemma, and specialized convergence rate in the compiled text (`main_arxiv_revised2.tex`, Sections 1–4) is formalized inside `namespace Papers.arxiv_2301_04764`:
  - Parametric bilevel optimization objectives, implicit function theorem (IFT) differentiation of lower-level minimizers, and upper-level hypergradient calculus (`Background.lean`).
  - IFT+CG, IAD+GD, IAD+HB, and the unified IFT algorithm (`Background.lean`, `UnifiedAlgorithm.lean`).
  - Exact equivalence between IAD+GD / IAD+HB and gradient descent / Polyak Heavy Ball on the quadratic linear-system subproblem (`UnifiedAlgorithm.lean`).
  - Linear-system stability, inverse-Hessian and IFT-matrix Lipschitz bounds, computable a posteriori error bounds, and solver-independent a priori error bounds, together with classical $\mathcal{O}(\varepsilon)$ and $C(\varepsilon + \delta)$ IFT literature bounds (`ErrorBounds.lean`).
  - Fixed-point linear convergence of IAD+GD and IAD+HB, lower-level convergence rates for GD, quadratic Heavy Ball, and strongly convex FISTA, linear-system residual bounds for GD, Heavy Ball, and Conjugate Gradients, and combined end-to-end a priori hypergradient bounds (`SpecializedRates.lean`).
- **Concrete problem witness and discrepancies**: The Section 5.1 non-diagonal linear least-squares bilevel problem class is formally instantiated as a joint non-vacuity witness in `WitnessesAndErrata.lean`, alongside compiling counterexamples for four statement discrepancies identified during formalization (see [Formalization Notes](#formalization-notes)).
- **Excluded empirical material**: Section 5 computational experiments (random Gaussian least-squares plots, MNIST data hypercleaning, and input-convex neural network image denoising) and Appendix A empirical plots are numerical experiments outside the formal theorem scope.

## Section-to-Module Mapping

| Paper Section / Labels | Lean Module | Key Declarations (`Papers.arxiv_2301_04764.*`) |
|:--- |:--- |:--- |
| Sections 1–2 (Problem (1.1), Assumption 1, (2.5), Algorithms 1–3) | [Background.lean](Papers/arxiv_2301_04764/Background.lean) | `bilevelObj`, `lowerMin`, `LowerSmoothStrongConvex`, `ParametricLowerSmoothStrongConvex`, `LowerJacobianLipschitz`, `UpperGradLipschitz`, `hasFDerivAt_lowerMin`, `hasGradientAt_bilevelObj`, `iftEstimate`, `iadGdEstimate`, `iadHbEstimate`, `lowerGdIter`, `lowerHbIter` |
| Section 3 (Theorems 7–8, Algorithm 4) | [UnifiedAlgorithm.lean](Papers/arxiv_2301_04764/UnifiedAlgorithm.lean) | `quadSubproblem`, `quadGdIter`, `quadHbIter`, `iadGdEstimate_eq_iftEstimate_of_isSymm`, `iadHbEstimate_eq_iftEstimate_of_isSymm`, `unified_algorithm_anisotropic_witness` |
| Section 4.1 & Section 2.1 (Theorems 4–5, 9–10) | [ErrorBounds.lean](Papers/arxiv_2301_04764/ErrorBounds.lean) | `lipD`, `errCoeff`, `l2_opNorm_hessYY_inv_sub_le`, `l2_opNorm_iftMatrix_sub_le`, `aposteriori_hypergrad_bound`, `apriori_hypergrad_bound`, `ift_hypergrad_bigO_of_le`, `ift_cg_hypergrad_bigO_of_le`, `ift_hypergrad_linear_bound_of_lt`, `hypergrad_error_bounds_fin_two_witness` |
| Section 2.2 & Section 4.2 (Theorem 6, Equations (4.2)–(4.4), (4.6)) | [SpecializedRates.lean](Papers/arxiv_2301_04764/SpecializedRates.lean) | `iadGdEstimate_sub_iftMatrix_le*`, `iadHbEstimate_sub_iftMatrix_le*`, `lowerGdIter_sub_lowerMin_le_optimal`, `lowerHbIter_quad_sub_lowerMin_le_optimal`, `scFistaX_sub_lowerMin_sq_le`, `quadGdIter_residual_le_optimal`, `quadHbIter_residual_le_optimal`, `cgIterate_residual_le`, `ift_fista_cg_apriori_bound`, `iadHb_quadHb_apriori_bound` |
| Section 5.1 & Formalization notes Disproofs | [WitnessesAndErrata.lean](Papers/arxiv_2301_04764/WitnessesAndErrata.lean) | `sec51_least_squares_witness`, `errata_ass_smoothness_continuity_only_counterexample`, `errata_hb_nonquadratic_threeCycle_counterexample`, `errata_iadHb_boundary_stepsize_counterexample` |

## Reusable Infrastructure Built Alongside This Paper

- **Polyak Heavy Ball Momentum (`PaperLib.Optimization.FirstOrder.HeavyBall`)**: companion-matrix spectral convergence via Gelfand's formula (`Optimization.heavyBallIter_linearSystem_sub_le_rate`, `Optimization.heavyBallIter_linearSystem_sub_le_optimal`), quadratic-objective bridge, Jordan-block sharpness witness, boundary oscillation witness, and a $C^2$ $1$-strongly convex $121$-smooth $3$-cycle counterexample.
- **Strongly Convex FISTA (`PaperLib.Optimization.FirstOrder.StronglyConvexFista`)**: Chambolle–Pock Algorithm 5 adaptive momentum schedule, Lyapunov contraction, and mixed linear/$O(1/k^2)$ convergence (`Optimization.scFista_obj_sub_le`, `Optimization.scFista_norm_sub_sq_le`).
- **Conjugate Gradients (`PaperLib.NumericalAnalysis.LinearAlgebra.Krylov.ConjugateGradient`)**: finite termination (`Matrix.cgIterate_eq_of_card_le`) and Chebyshev energy-norm convergence (`Matrix.energyNorm_cgIterate_sub_le_chebyshev`).

## Verification

Check the full paper umbrella with:

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2301_04764'
```
