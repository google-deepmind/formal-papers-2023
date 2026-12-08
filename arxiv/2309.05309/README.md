# Simba: A Scalable Bilevel Preconditioned Gradient Method for Fast Evasion of Flat Areas and Saddle Points (`arXiv:2309.05309v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All items below refer to the compiled source `template.tex` (`arXiv:2309.05309v1`, strictly preceding `\end{document}` at line 723).

1. **Missing exponent `2` on Euclidean norms (`template.tex`, lines 291, 336, 340, 344)**
   - **Source text**: In Assumption 3.1 (line 291), equation (7) (line 336), the unnumbered gradient-difference display (line 340), and equation (8) (line 344), the paper prints $\|\mathbf{y} - \mathbf{x}\|_2$, $\|\nabla f(\mathbf{x}) - \nabla f(\mathbf{y})\|_2$, and $\|\nabla f(\mathbf{x}_k)\|_2$ without the exponent `2` (whereas the commentary and subsequent steps use the squared norms $\|\cdot\|_2^2$).
   - **Counterexamples**: Proved not holding as written on `diagQuadObj` ($\mu = 1$, $L = 3$ on $\mathbb{R}^1$):
     - [`not_unsquared_strong_convexity_bound_diagQuadObj`](Papers/arxiv_2309_05309/Objectives.lean)
     - [`not_unsquared_lipschitz_upper_bound_diagQuadObj`](Papers/arxiv_2309_05309/Objectives.lean)
     - [`not_unsquared_grad_diff_bound_diagQuadObj`](Papers/arxiv_2309_05309/Witnesses.lean)
     - [`not_unsquared_pl_bound_diagQuadObj`](Papers/arxiv_2309_05309/Objectives.lean)
   - **Amended formalization**: `IsStronglyConvexSmooth` and all smooth descent / Polyak–Łojasiewicz inequalities in [`Objectives.lean`](Papers/arxiv_2309_05309/Objectives.lean) use the standard squared Euclidean norms `‖y - x‖ ^ 2`, `‖gradient f x - gradient f y‖ ^ 2`, and `‖gradient f x‖ ^ 2`.

2. **Unsatisfiability of the positive threshold $e > 0$ in Assumption 3.3 (`template.tex`, lines 302–308)**
   - **Source text**: Assumption 3.3 requires $e > 0$ and $\xi \in (0, \min(1, \|\mathbf{R}\|_2))$ such that whenever $\|\nabla f(\mathbf{x})\|_2 \neq 0$, both $\|\mathbf{R}\nabla f(\mathbf{x})\|_2 > \xi \|\nabla f(\mathbf{x})\|_2$ and $\|\mathbf{R}\nabla f(\mathbf{x})\|_2 > e$ hold.
   - **Note**: For any $\mu$-strongly convex $L$-smooth function $f$ on $\mathbb{R}^n$ ($n \ge 1$) and any restriction operator $\mathbf{R}$, $\nabla f(\mathbf{x}) \to 0$ as $\mathbf{x} \to \mathbf{x}^*$ while $\nabla f(\mathbf{x}) \neq 0$ for $\mathbf{x} \neq \mathbf{x}^*$. Thus no $e > 0$ can satisfy $\|\mathbf{R}\nabla f(\mathbf{x})\|_2 > e$ globally on $\{\mathbf{x} : \nabla f(\mathbf{x}) \neq 0\}$, nor even along the deterministic coarse trajectory $(\mathbf{x}_k)_{k \in \mathbb{N}}$ whenever $\mathbf{x}_0 \neq \mathbf{x}^*$ (since $\|\mathbf{R}_k \nabla f(\mathbf{x}_k)\|_2 \to 0$ while $\nabla f(\mathbf{x}_k) \neq 0$ for every $k$).
   - **Counterexamples**:
     - [`assumption_coarse_unsatisfiable_global`](Papers/arxiv_2309_05309/Witnesses.lean)
     - [`assumption_coarse_unsatisfiable_along_iter`](Papers/arxiv_2309_05309/Witnesses.lean)
   - **Amended formalization**: Theorem 3.4 in [`Convergence.lean`](Papers/arxiv_2309_05309/Convergence.lean) retains only the directional capture condition $\xi \|\nabla f(\mathbf{x}_k)\|_2 < \|\mathbf{R}_k \nabla f(\mathbf{x}_k)\|_2$ along the iterate sequence (jointly inhabited on `quad3Obj` in [`witness_coarse_steps_linear_convergence`](Papers/arxiv_2309_05309/Witnesses.lean)), while `IsEffectiveCoarseDir` preserves both conditions as the adaptive coarse/fine switching criterion in `simbaAdaptiveIter` (where switching to fine steps once $\|\mathbf{R}_k \nabla f(\mathbf{x}_k)\|_2 \le e$ is the intended deterministic behavior).

3. **Reversed contraction-factor inequality in the proof of Theorem 3.5 (`template.tex`, line 438)**
   - **Source text**: The proof of Theorem 3.5 sets $c := 1 - \frac{m\mu}{ML}$ and states "$0 < \hat{c} \le c < 1$", where $\hat{c} := 1 - \frac{\xi^4 m\mu}{\omega^4 ML}$ from Theorem 3.4 (line 381).
   - **Note**: Because $0 < \xi < \omega$ (from $\xi < \|\mathbf{R}\|_2 \le \omega$), we have $\frac{\xi^4}{\omega^4} < 1$, and therefore $0 < c < \hat{c} < 1$ (smaller contraction factor means faster linear convergence, matching the prose on line 440).
   - **Counterexample**: [`not_coarseContractionFactor_le_fineContractionFactor`](Papers/arxiv_2309_05309/Witnesses.lean).
   - **Amended formalization**: [`fineContractionFactor_lt_coarseContractionFactor`](Papers/arxiv_2309_05309/Convergence.lean) proves $0 < c < \hat{c} < 1$ and [`fineIterationBound_lt_coarseIterationBound`](Papers/arxiv_2309_05309/Convergence.lean) proves $K < \hat{K}$.

4. **Coarse direction $\hat{\mathbf{d}}_k$ printed in place of $\mathbf{d}_k$ in Theorem 3.5 (`template.tex`, line 425)**
   - **Source text**: Theorem 3.5 defines the fine direction $\mathbf{d}_k := -\mathbf{Q}_k^{-1/2} \nabla f(\mathbf{x}_k)$ (line 423) and then writes $\mathbf{x}_{k+1} = x_k + \frac{m}{L\sqrt{M}} \hat{\mathbf{d}}_k$ (line 425), using the coarse direction $\hat{\mathbf{d}}_k$ from Theorem 3.4.
   - **Note**: Without coarse directional capture, stepping along $\hat{\mathbf{d}}_k$ can stall completely when $\nabla f(\mathbf{x}_0) \in \ker(\mathbf{R}) \setminus \{0\}$, failing any contraction $c \in (0, 1)$.
   - **Counterexample**: [`not_fine_convergence_using_coarseDir`](Papers/arxiv_2309_05309/Witnesses.lean).
   - **Amended formalization**: `simbaFineStep` and Theorem 3.5 in [`Convergence.lean`](Papers/arxiv_2309_05309/Convergence.lean) use the fine direction `simbaFineDir` ($\mathbf{d}_k$).

5. **Unparenthesized logarithmic numerator and omitted ceiling/positivity guards in iteration bounds (`template.tex`, lines 323, 387, 432)**
   - **Source text**: The iteration bounds are printed as $\hat{K} = \frac{\log(f(\mathbf{x}_0) - f(\mathbf{x}^*) / \epsilon)}{\log(1/\hat{c})}$ (lines 323, 387) and $K = \frac{\log(f(\mathbf{x}_0) - f(\mathbf{x}^*) / \epsilon)}{\log(1/c)}$ (line 432), without parentheses around $f(\mathbf{x}_0) - f(\mathbf{x}^*)$, without ceiling rounding, and without guarding $\epsilon > 0$ and $\mathbf{x}_0 \neq \mathbf{x}^*$. (Line 385 also writes "at least $\hat{K}$" in the proof where "at most $\hat{K}$" is meant, as in the theorem statements.)
   - **Counterexamples**:
     - [`unparenthesized_iteration_bound_ne`](Papers/arxiv_2309_05309/Witnesses.lean) (omitting parentheses changes the numerator from $(f(\mathbf{x}_0) - f(\mathbf{x}^*))/\epsilon = 2$ to $f(\mathbf{x}_0) - f(\mathbf{x}^*)/\epsilon = -4$).
     - [`iteration_bound_needs_ceil`](Papers/arxiv_2309_05309/Witnesses.lean) (truncating to `Nat.floor` fails to reach $\epsilon$-accuracy, whereas `Nat.ceil` succeeds).
   - **Amended formalization**: `coarseIterationBound` and `fineIterationBound` parenthesize $(f(\mathbf{x}_0) - f(\mathbf{x}^*)) / \epsilon$, and [`coarse_steps_ceil_accuracy`](Papers/arxiv_2309_05309/Convergence.lean) / [`fine_steps_ceil_accuracy`](Papers/arxiv_2309_05309/Convergence.lean) establish $\epsilon$-accuracy at `Nat.ceil` steps under `0 < ε` and `x0 ≠ minimizer hf`.

## Source & Attribution

- **Title**: *Simba: A Scalable Bilevel Preconditioned Gradient Method for Fast Evasion of Flat Areas and Saddle Points*
- **Author(s)**: Nick Tsipinakis, Panos Parpas
- **Copyright**: Copyright © 2023 Nick Tsipinakis, Panos Parpas (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.05309 (`arXiv:2309.05309v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalized definitions and theorems are verified in Lean 4 (`v4.36.0`, `module` system) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no extra axioms.

- **Formalized**:
  - **Sections 1 & 2.1**: Finite-sum empirical risk minimization (`empiricalRisk`), decoupled layerwise Euclidean parameter equivalence (`decoupledParamEquiv`), full-rank transpose transfer pairs $P = R^T$ (`IsTransferPair`), and unique minimization of the Galerkin coarse quadratic model (`galerkinCoarseModel`, `coarseSearchDir_galerkin`).
  - **Section 2.2 & Algorithm 1**: Spectral-ordered truncated-SVD eigenvalue-floored inverse-square-root preconditioners $Q_{\ell,k}^{-1/2}$ (`regInvSqrtPrecond`) with Loewner bounds and exact rank-one action laws, Simba coarse and fine models and directions (`simbaCoarseDir`, `simbaFineDir`), exponential-moving-average momentum iterates (`simbaMomentumIter`), matrix-valued outer-product preconditioners (`matrixOuterProd`), and uniform-without-replacement coordinate restriction and prolongation (`coordRestriction`, `coordProlongation`, `CoordSample`, `expectation_norm_coordSample_sq`).
  - **Section 3**: Smooth strong-convexity characterization (`IsStronglyConvexSmooth` and `isStronglyConvexSmooth_iff_grad_lipschitz_and_tangent`), unique global minimizer (`minimizer`), Polyak–Łojasiewicz and self-bounding gradient inequalities, deterministic coarse-step linear convergence (`coarse_steps_linear_convergence`, `coarse_steps_ceil_accuracy`), randomized expectation convergence for general measurable transfer sequences (`simbaCoarseIter_expected_suboptimality_le`) and unconditionally for i.i.d. uniform coordinate sampling on `Measure.infinitePi` (`simbaUniformRandomIter_expected_suboptimality_le`, `simbaUniformRandomIter_expected_tendsto`), fine-step linear convergence (`fine_steps_linear_convergence`, `fine_steps_ceil_accuracy`), sharp contraction-factor and complexity comparisons (`fineContractionFactor_lt_coarseContractionFactor`, `fineIterationBound_lt_coarseIterationBound`), and unconditional global convergence of adaptive coarse/fine switching (`adaptive_steps_linear_convergence`, `adaptive_steps_eventually_fine`).
  - **Section 4.1**: Closed-form gradient (`gradient_sigmoidNLLS`) and non-convexity (`exists_not_convexOn_sigmoidNLLS`) of the sigmoid nonlinear least-squares objective.
  - **Joint Witnesses & Statement-Discrepancy Counterexamples**: Non-degenerate intended-domain instantiations (`n = 3`, $n_\ell = 2$, $r = 1$) for all main theorems and compiling counterexamples for every item in `## Formalization Notes`.
- **Not formalized**: Numerical experiments, GPU wall-clock benchmarks, and dataset plots/tables in Sections 4–5 and Appendix A (`Gisette`, `CURVES`, `MNIST`, `CIFAR-10/100`, ResNets).

## Module Map

| Source section | Lean module | Key declarations |
|:--- |:--- |:--- |
| §§2.1–2.2, Alg. 1, Def. 2.1 | [`Defs.lean`](Papers/arxiv_2309_05309/Defs.lean) | `euclidCLM`, `IsTransferPair`, `galerkinCoarseModel`, `regInvSqrtPrecond`, `simbaCoarseDir`, `simbaFineDir`, `simbaMomentumIter`, `coordRestriction`, `CoordSample`, `expectation_norm_coordSample_sq` |
| §§1, 3 (Ass. 3.1), 4.1 | [`Objectives.lean`](Papers/arxiv_2309_05309/Objectives.lean) | `empiricalRisk`, `decoupledParamEquiv`, `IsStronglyConvexSmooth`, `isStronglyConvexSmooth_iff_grad_lipschitz_and_tangent`, `minimizer`, `diagQuadObj`, `sigmoidNLLS`, `exists_not_convexOn_sigmoidNLLS` |
| §3 (Thms. 3.4 & 3.5, adaptive switching) | [`Convergence.lean`](Papers/arxiv_2309_05309/Convergence.lean) | `coarse_steps_linear_convergence`, `coarse_steps_ceil_accuracy`, `fine_steps_linear_convergence`, `fine_steps_ceil_accuracy`, `fineContractionFactor_lt_coarseContractionFactor`, `simbaAdaptiveIter`, `adaptive_steps_linear_convergence`, `adaptive_steps_eventually_fine` |
| §3 (randomized expectation convergence) | [`Randomized.lean`](Papers/arxiv_2309_05309/Randomized.lean) | `simbaCoarseIter_expected_suboptimality_le`, `CoordDraw`, `simbaRandomMeasure`, `simbaUniformRandomIter_expected_suboptimality_le`, `simbaUniformRandomIter_expected_tendsto` |
| §§2–4 witnesses & formalization notes disproofs | [`Witnesses.lean`](Papers/arxiv_2309_05309/Witnesses.lean) | `witness_coarse_steps_linear_convergence`, `witness_fine_steps_linear_convergence`, `witness_uniform_random_expected_convergence`, `witness_adaptive_steps_convergence`, `assumption_coarse_unsatisfiable_global`, `not_coarseContractionFactor_le_fineContractionFactor` |
| Public export | [`Papers/arxiv_2309_05309/`](Papers/arxiv_2309_05309/) | Re-exports all modules in `Papers.arxiv_2309_05309` |

## Build and Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2309_05309
lake exe axioms --module Papers.arxiv_2309_05309
```
