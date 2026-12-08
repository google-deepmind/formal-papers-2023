# Formalization of `arXiv:2306.13086v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Arzu Ahmadova's paper on the convergence
of continuous-time gradient flow equations and discrete-time gradient descent schemes for
$C^1$ potentials on $\mathbb{R}^d$.

## Source & Attribution

- **Title**: *Convergence results for gradient flow and gradient descent systems in the artificial
  neural network training*
- **Author(s)**: Arzu Ahmadova
- **Copyright**: Copyright © 2023 Arzu Ahmadova (retained under CC BY 4.0).
- **Source**: <https://arxiv.org/abs/2306.13086> (`arXiv:2306.13086v1`); arXiv `math.FA` (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (<https://creativecommons.org/licenses/by/4.0/>,
  <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0;
  see <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: These Lean 4 modules under `Papers/arxiv_2306_13086/` and
  `Papers/arxiv_2306_13086/`, together with `README.md`, are an AI-generated mathematical
  formalization adapted from the source preprint (repository code licensed under Apache-2.0). No
  endorsement by or affiliation with the original author or copyright holder is implied.

## Scope & Coverage

Every compiled mathematical statement in `main.tex` (`arXiv:2306.13086v1`, strictly prior to `\end{document}`, excluding `%`-commented draft passages) is formalized faithfully in `namespace Papers.arxiv_2306_13086` on canonical `EuclideanSpace ℝ (Fin d)` carriers, arbitrary definite seminorms `Seminorm ℝ _`, and reusable `PaperLib` first-order and gradient-flow abstractions (`PaperLib.Analysis.GradientFlow.SmoothGradientFlow` and `PaperLib.Optimization.FirstOrder.OneSidedHolder.*`), together with finite-dimensional real inner product space generalizations, multi-dimensional joint-satisfiability witnesses, a step-size sharpness counterexample, and compiling counterexamples and sharp repairs for two intermediate proof-step discrepancies.

## Module Structure & Source Mapping

| Module | Source correspondence (`main.tex`) | Main declarations (`Papers.arxiv_2306_13086`) |
| :--- | :--- | :--- |
| [`Prelims.lean`](Papers/arxiv_2306_13086/Prelims.lean) | Finite-dimensional norm equivalence, `EReal`/real `limsup` criteria, and series helpers | `exists_pos_norm_equiv`, `ereal_limsup_eq_zero_iff_tendsto_zero`, `tendsto_zero_iff_isBoundedUnder_le_and_limsup_eq_zero`, `exists_tendsto_and_summable_abs_sub_of_sub_le`, `summable_of_partial_sum_sub_pow_le`, `summable_rpow_mul_of_summable_sq` |
| [`GradientFlow.lean`](Papers/arxiv_2306_13086/GradientFlow.lean) | Section 1 (`\eqref{eq0}`, line 74) and Section 2 (, Theorems , ) | `IsGradientFlowSol`, `isGradientFlowSol_iff_isIntegralCurveOn`, `antitoneOn_comp_gradientFlow`, `eq_const_of_const_comp_gradientFlow`, `gradientFlow_converges`, `gradientFlow_bounded_converges` |
| [`GradientDescent.lean`](Papers/arxiv_2306_13086/GradientDescent.lean) | Section 3 (, `\eqref{FTC}`, `\eqref{**}`, Theorems , ) | `HasOneSidedHolderGrad`, `IsGradientDescentSeq`, `isGradientDescentSeq_iff_spanFirstOrderIter`, `gradientDescent_step_identity`, `gradientDescent_step_le`, `gradientDescent_converges`, `gradientDescent_bounded_converges` |
| [`Witnesses.lean`](Papers/arxiv_2306_13086/Witnesses.lean) | Weighted $\ell^1$ definite seminorm, intended-domain $d = 2$ witnesses ($\alpha = 1$ and $\alpha = 1/2$), and  (iii) sharpness | `weightedL1Norm`, `isDefinite_weightedL1Norm`, `gradientFlow_anisotropic_ell1_witness`, `gradientDescent_quadratic_ell1_witness`, `gradientDescent_fractional_holder_witness`, `gradientDescent_not_tendsto_zero_of_summable_gamma` |
| [`Errata.lean`](Papers/arxiv_2306_13086/Errata.lean) | Proof-step discrepancy witnesses and sharp repairs | `not_hasDerivWithinAt_comp_gradientFlow_nonEuclidean`, `not_integral_seminorm_sq_eq_sub_nonEuclidean`, `integral_seminorm_sq_le_mul_sub`, `not_tsum_abs_diff_le_oneSided_holder_step_bound`, `gradientDescent_tsum_abs_diff_le_repaired` |

## Formalization Notes

All four main theorems in `main.tex` (`arXiv:2306.13086v1`:
, , , and ) hold mathematically as stated
without additional assumptions or weakened conclusions. Two intermediate proof steps in the
compiled preprint admit strict counterexamples as written and are replaced by sharp repaired
arguments in our formalization; both counterexamples and their repaired statements are formalized
in [`Errata.lean`](Papers/arxiv_2306_13086/Errata.lean).

1. **Non-Euclidean norm in intermediate gradient-flow and gradient-descent identities**
   (`main.tex:118,123,197`, `arXiv:2306.13086v1`, proofs of
    and ): The theorem statements allow an arbitrary norm
   $\|\cdot\| \colon \mathbb{R}^d \to [0, \infty)$, while $\nabla F$ is defined with respect to
   the Euclidean inner product. The intermediate steps write
   $\frac{\mathrm{d}}{\mathrm{d}t}(F \circ x)(t) = -\|(\nabla F)(x(t))\|^2$ and
   $\int_0^t \|(\nabla F)(x(s))\|^2\,\mathrm{d}s = F(x(0)) - F(x(t))$ (and similarly in line 197)
   as if $\|\cdot\|$ were the Euclidean norm $\|\cdot\|_2$. For $d = 1$,
   $F(v) = \frac{1}{2}\|v\|_2^2$, $x(t) = e^{-t} e_0$, and $N(v) = 2\|v\|_2$, all hypotheses of
    hold while
   $\int_0^1 N(\nabla F(x(s)))^2\,\mathrm{d}s = 2(1 - e^{-2}) \ne \frac{1}{2}(1 - e^{-2}) = F(x(0)) - F(x(1))$
   (`Papers.arxiv_2306_13086.gradientFlow_nonEuclidean_integral_counterexample_values`,
   `Papers.arxiv_2306_13086.not_integral_seminorm_sq_eq_sub_nonEuclidean`,
   `Papers.arxiv_2306_13086.not_hasDerivWithinAt_comp_gradientFlow_nonEuclidean`).
   *Sharp repair*: The exact identity holds for the ambient Euclidean norm
   (`Papers.arxiv_2306_13086.integral_normSeminorm_sq_eq_sub`), and for any seminorm $N$ with
   $N(v) \le c_2 \|v\|_2$,
   $\int_0^t N(\nabla F(x(s)))^2\,\mathrm{d}s \le c_2^2 (F(x(0)) - F(x(t)))$
   (`Papers.arxiv_2306_13086.integral_seminorm_sq_le_mul_sub`,
   `Papers.arxiv_2306_13086.exists_pos_integral_seminorm_sq_le_mul_sub`), which by
   finite-dimensional norm equivalence yields the stated theorems for every definite seminorm.

2. **One-sided increment bound used for $|F(x_{n+1}) - F(x_n)|$ in Step 2 of **
   (`main.tex:237-245`, `arXiv:2306.13086v1`, $\alpha < 1$):
   Step 2 invokes `\eqref{**}` to assert
   $\sum_{n=0}^{\infty} |F(x_{n+1}) - F(x_n)| \le \sum_{n=0}^{\infty} \gamma_n \|\nabla F(x_n)\|^2 + \frac{c}{1+\alpha} \sum_{n=0}^{\infty} \gamma_n^{1+\alpha} \|\nabla F(x_n)\|^{1+\alpha}$.
   Because `\eqref{eq5.1}` is one-sided, `\eqref{**}` bounds $F(x_{n+1}) - F(x_n)$ only from above,
   not $|F(x_{n+1}) - F(x_n)|$ when $F(x_{n+1}) - F(x_n) < 0$. With $d = 1$, $c = 1$,
   $\alpha = 1/2$, $C = \mathbb{R}$, $F(t) = \int_0^t g(s)\,\mathrm{d}s$ (where $g(s) = 0$ on
   $(-\infty, 0]$, $g(s) = -2s$ on $(0, 2]$, and $g(s) = \min(0, -4 + \sqrt{s - 2})$ on
   $(2, \infty)$), $x_0 = 1$, $\gamma_0 = 1/2$, and $\gamma_{k+1} = 10^{-3} \cdot 2^{-(k+1)}$,
   every hypothesis of  holds while $|F(x_1) - F(x_0)| = 3$ makes the left-hand side
   at least $3$ whereas the entire right-hand side is strictly less than $3$
   (`Papers.arxiv_2306_13086.errataGrad`, `Papers.arxiv_2306_13086.errataPotential`,
   `Papers.arxiv_2306_13086.errataPotential_gd_counterexample`,
   `Papers.arxiv_2306_13086.not_tsum_abs_diff_le_oneSided_holder_step_bound`).
   *Sharp repair*: From $F(x_{n+1}) - F(x_n) \le \varepsilon_n$ with summable
   $\varepsilon_n = \frac{c}{1+\alpha} \gamma_n^{1+\alpha} N(\nabla F(x_n))^{1+\alpha} \ge 0$ and
   $\inf_{n \in \mathbb{N}_0} F(x_n) > -\infty$, both convergence of $(F(x_n))$ and summability of
   $|F(x_{n+1}) - F(x_n)|$ follow with the sharp bound
   $\sum_{n=0}^{\infty} |F(x_{n+1}) - F(x_n)| \le 2 \sum_{n=0}^{\infty} \varepsilon_n + F(x_0) - \inf_{n \in \mathbb{N}_0} F(x_n)$
   valid for all $\alpha \in (0, 1]$
   (`Papers.arxiv_2306_13086.exists_tendsto_and_summable_abs_sub_of_sub_le`,
   `Papers.arxiv_2306_13086.gradientDescent_tsum_abs_diff_le_repaired`).
