# Sharp Estimates for the Number of Limit Cycles in Discontinuous Generalized Liénard Equations

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Tiago M. P. de Abreu, Ricardo Miranda Martins
- **Paper**: *Sharp estimates for the number of limit cycles in discontinuous generalized Liénard equations*, `arXiv:2307.09599` (<https://arxiv.org/abs/2307.09599>)
- **Root Namespace**: `Papers.arxiv_2307_09599`
- **Axioms**: Standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`); zero `sorry`s, zero custom axioms.

## Overview

This formalization establishes the results of de Abreu and Martins (`arXiv:2307.09599`) for the discontinuous generalized Liénard differential system on $\mathbb{R}^2$ with switching manifold $\Sigma = \{y = 0\}$:
$$\dot{x} = y, \qquad \dot{y} = -x - \varepsilon\bigl(f(x)\,y + \mathrm{sgn}(y)\,g(x)\bigr),$$
where $f, g \in \mathbb{R}[X]$ are real polynomials of degrees $n \ge 1$ and $m \ge 1$, respectively, and $\varepsilon \neq 0$ is a small real perturbation parameter.

Passing to polar coordinates $(x, y) = (r\cos\theta, r\sin\theta)$ and reparametrizing by the angle $\theta$ produces a $2\pi$-periodic piecewise-smooth scalar differential equation with switching on $\sin\theta = 0$ whose first-order averaged function is
$$F_0(r) = \frac{1}{2\pi}\int_0^{2\pi} F(r, \theta)\,d\theta = \frac{1}{2\pi}\bigl(I(f, r) + 2\,J(g, r)\bigr),$$
where $I(f, r)$ is an odd polynomial of degree at most $2\lfloor n/2\rfloor + 1$ and $J(g, r)$ is an even polynomial of degree at most $2\lfloor m/2\rfloor$. By Descartes' rule of signs and explicit coefficient realization, $F_0(r)$ has at most $\lfloor n/2\rfloor + \lfloor m/2\rfloor + 1$ positive roots, and this bound is achieved with simple zeros, which lift via discontinuous averaging to $\lfloor n/2\rfloor + \lfloor m/2\rfloor + 1$ pairwise disjoint limit cycles bifurcating from periodic orbits of the unperturbed linear center $\dot{x} = y, \dot{y} = -x$.

## Module Map

| Module | Contents |
| :--- | :--- |
| [`Papers/arxiv_2307_09599/`](Papers/arxiv_2307_09599/) | Top-level public re-export module |
| [`Defs.lean`](Papers/arxiv_2307_09599/Defs.lean) | Filippov piecewise-smooth vector field, Sotomayor–Teixeira regularization $\varphi_w$, crossing region $\Sigma^c$, periodic orbits, limit cycles, center-circle bifurcation, polar transformation, and $F_0(r)$ |
| [`AveragedPoly.lean`](Papers/arxiv_2307_09599/AveragedPoly.lean) | Trigonometric integral formulas, polynomial representation of $F_0(r)$, Descartes' rule of signs (Theorem 4), and constructive realization of $\lfloor n/2\rfloor + \lfloor m/2\rfloor + 1$ simple positive zeros |
| [`Example.lean`](Papers/arxiv_2307_09599/Example.lean) | Section 4 worked example ($n = 4, m = 2$): linear system for $a_0, a_2, a_4, b_0$, exact roots $r = 1, 2, 3, 4$, nonvanishing derivatives, and stability sign profile |
| [`PolarReduction.lean`](Papers/arxiv_2307_09599/PolarReduction.lean) | Polar Jacobian identities, first-order Taylor expansion in $\varepsilon$, Filippov Lie derivatives $Xh(p), Yh(p)$, Proposition 1, and Proposition 2 |
| [`TwoZoneFlow.lean`](Papers/arxiv_2307_09599/TwoZoneFlow.lean) | Two-zone zone-flow existence, $F_0$ derivative, second-order Poincaré displacement bound, and periodic gluing |
| [`TwoZoneUniqueness.lean`](Papers/arxiv_2307_09599/TwoZoneUniqueness.lean) | Gronwall Lipschitz dependence and local uniqueness of $T$-periodic two-zone crossing solutions |
| [`DiscontinuousAveraging.lean`](Papers/arxiv_2307_09599/DiscontinuousAveraging.lean) | First-order averaging theorem for discontinuous crossing systems (Theorem 3) |
| [`LiftHelpers.lean`](Papers/arxiv_2307_09599/LiftHelpers.lean) | Piecewise-smooth Gronwall uniqueness, annulus bounds, and bi-Lipschitz angle-time inversion |
| [`LimitCycleLift.lean`](Papers/arxiv_2307_09599/LimitCycleLift.lean) | Forward lifting of $2\pi$-periodic crossing radial solutions to planar periodic orbits |
| [`OrbitIsolation.lean`](Papers/arxiv_2307_09599/OrbitIsolation.lean) | Reverse lifting of planar periodic orbits in an annulus, isolation of limit cycles, and construction of bifurcating limit-cycle families $\Gamma_i(\varepsilon)$ |
| [`MainTheorems.lean`](Papers/arxiv_2307_09599/MainTheorems.lean) | Theorem 1 discontinuous $m = 1$ corollary, Theorem 2 (Main Result), Remark 1, Proposition 1, Proposition 2, and Section 4 four-cycle theorem |
| [`GeneralAveragingFlow.lean`](Papers/arxiv_2307_09599/GeneralAveragingFlow.lean) | Finite-dimensional piecewise discontinuous vector fields, uniform compactness/Lipschitz extraction, and forward Picard–Lindelöf crossing flow |
| [`GeneralAveragingGronwall.lean`](Papers/arxiv_2307_09599/GeneralAveragingGronwall.lean) | Switching-function Lipschitz estimates, transverse anchor times, and multi-crossing piecewise Gronwall stability |
| [`GeneralDiscontinuousAveraging.lean`](Papers/arxiv_2307_09599/GeneralDiscontinuousAveraging.lean) | Continuity of $F_0$ on $\overline{C}$ and full finite-dimensional Theorem 3 (`TauCeti.brouwerDegree`) |
| [`RegularizedAveraging.lean`](Papers/arxiv_2307_09599/RegularizedAveraging.lean) | Sotomayor–Teixeira regularized Liénard averaging $F_{0,w}(r)$, $O(w^2)$ $C^k$-convergence on compact subsets of $(0, \infty)$, small-$w$ root bounds, and $w = 1, \deg f = 2$ three-root example |
| [`RegularizedLienard.lean`](Papers/arxiv_2307_09599/RegularizedLienard.lean) | Polar Jacobian identities, remainder decomposition, uniform annulus bounds, and local radial uniqueness for the regularized Martins–Mereu system |
| [`RegularizedLimitCycleLift.lean`](Papers/arxiv_2307_09599/RegularizedLimitCycleLift.lean) | Existence of regularized $2\pi$-periodic radial solutions, everywhere-$C^1$ forward/reverse orbit lifting, isolation, and center-circle bifurcation |
| [`MartinsMereu.lean`](Papers/arxiv_2307_09599/MartinsMereu.lean) | Full small-$w$ regularized Theorem 1 on the regularized Martins–Mereu system and fixed-$w$ counterexample (`w = 1, deg f = 2`) |
| [Formalization Notes](#formalization-notes) | Compiled TeX discrepancies verified with counterexamples and repairs |

## Source Correspondence

| Compiled Result (`main.tex`) | Lean Declaration (`Papers.arxiv_2307_09599`) |
| :--- | :--- |
| Theorem 1 / Martins–Mereu (`main.tex:90-102`) | `regularizedSign_tendsto_sign_of_ne_zero`, `regularizedSign_zero_eq_sign`, `regularizedLienardVectorField_tendsto_of_snd_ne_zero`, `regularizedLienardVectorField_snd_zero`, `martins_mereu_sharp_limit_cycles`, `regularized_bifurcation_radius_root`, `martins_mereu_regularized_upper_bound`, `martins_mereu_regularized_first_order_disjoint_upper_bound`, `martins_mereu_regularized_sharp_limit_cycles`, `erratum_martins_mereu_fixed_w_counterexample` |
| Theorem 2 / Main Result (`main.tex:103-109`) | `main_result_sharp_limit_cycles` |
| Remark 1 (`main.tex:110-112`) | `first_order_averaging_upper_bound` |
| Theorem 3 / Discontinuous Averaging (`main.tex:140-178`) | `continuousOn_discontinuousAvgFunc`, `first_order_averaging_discontinuous_general`, `first_order_averaging_two_zone_crossing`, `first_order_averaging_crossing_periodic_radial` |
| Theorem 4 / Descartes' Rule (`main.tex:182-184`) | `descartes_pos_roots_le_signVariations`, `exists_sparse_poly_exact_pos_roots` |
| Proposition 1 (`main.tex:262-278`) | `prop_h1_crossing_annulus`, `prop_h1_crossing_open_set` |
| Proposition 2 (`main.tex:279-281`) | `prop_h3_brouwer_degree_ne_zero`, `prop_h3_exists_polys_brouwer_degree` |
| Section 4 Example (`main.tex:304-360`) | `example_averagedFunc_eq`, `example_roots_linear_system_iff`, `exampleFourCycles_pos_roots_iff`, `exampleFourCycles_deriv_at_roots`, `exampleFourCycles_sign_intervals`, `section4_example_four_limit_cycles` |

## Scope & Verification

- Every numbered proposition, theorem, remark, and worked-example derivation proved or cited in `main.tex` is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), including the full finite-dimensional discontinuous first-order averaging theorem (Theorem 3, `first_order_averaging_discontinuous_general`) and both the regularized small-$w$ Theorem 1 (`martins_mereu_regularized_upper_bound`, `martins_mereu_regularized_first_order_disjoint_upper_bound` for eventually distinct families at nondegenerate zeros of $F_{0,w}$ within Remark 1's first-order averaging scope, and `martins_mereu_regularized_sharp_limit_cycles` on the regularized Martins–Mereu system) and its $w \to 0^+$ discontinuous $m = 1$ corollary (`martins_mereu_sharp_limit_cycles` on the discontinuous Martins–Mereu system).
- Numerical plots generated in Wolfram Mathematica for $\varepsilon = 1/100$ (`Figure 1` and `Figure 2`) are illustrative visualizations; the underlying Section 4 four-cycle algebraic system, its four positive zeros $r = 1, 2, 3, 4$, stability signs across $(0, 1), (1, 2), (2, 3), (3, 4), (4, \infty)$, and existence of four nested limit cycles for all sufficiently small $|\varepsilon| \neq 0$ are proved symbolically in `Example.lean` and `MainTheorems.lean`.
- Five compiled discrepancies in `main.tex`—including the omitted small-bandwidth restriction $0 < w < w_0$ in Theorem 1 for the regularized Martins–Mereu system (`erratum_martins_mereu_fixed_w_counterexample` at $w = 1, \deg f = 2$) and four sign/index/label errors in intermediate formulas—are documented in [Formalization Notes](#formalization-notes) together with verified counterexamples and repairs.

## Source & Attribution

- **Title**: *Sharp estimates for the number of limit cycles in discontinuous generalized Liénard equations*
- **Author(s)**: Tiago M. P. de Abreu, Ricardo Miranda Martins
- **Copyright**: Copyright © 2023 Tiago M. P. de Abreu, Ricardo Miranda Martins (retained under `CC BY 4.0`).
- **Source**: <https://arxiv.org/abs/2307.09599> (`arXiv:2307.09599v1`); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`, <https://creativecommons.org/licenses/by/4.0/>, legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: Provided without warranties (as-is without representations or warranties of any kind; see Section 5 of `CC BY 4.0` at <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

This document records discrepancies identified in the compiled LaTeX source (`main.tex`, `arXiv:2307.09599`) during formalization, together with their verified repairs in `Papers.arxiv_2307_09599`.

### 1. Sign of the Second Averaged Integral $J(g, r)$ (`main.tex:253-257, 291, 301`)

- **Compiled statement (`main.tex:253-257`)**: Substituting $u = \cos\theta$ with $du = \sin\theta\,d\theta$ (omitting the minus sign), the paper evaluates
  $$\int_0^\pi \cos^j\theta \sin\theta\,d\theta = \int_1^{-1} u^j\,du = \frac{(-1)^{j+1} - 1}{j+1},$$
  concluding that $J = \sum_{j=0}^{\lfloor m/2 \rfloor} \frac{-2 b_{2j} r^{2j}}{2j+1}$ (repeated in `main.tex:291` and `main.tex:301`).
- **Counterexample**: For $g(x) = 1$ ($m = 0$, $b_0 = 1$) and $r = 1$,
  $$\int_0^\pi \sin\theta\,d\theta = [-\cos\theta]_0^\pi = 2 \neq -2.$$
  Verified in `Papers.arxiv_2307_09599.erratum_evenPolarIntegral_sign_counterexample` (`Papers/arxiv-2307.09599/AveragedPoly.lean`). Note that the worked example in Section 4 (`main.tex:323`) uses the positive sign $+32 b_2 r + 96 b_0$.
- **Repair**: Since $du = -\sin\theta\,d\theta$, $\int_0^\pi \cos^j\theta \sin\theta\,d\theta = \int_{-1}^1 u^j\,du = \frac{1 - (-1)^{j+1}}{j+1}$, giving
  $$J(g, r) = \sum_{j=0}^{\lfloor m/2 \rfloor} \frac{2 b_{2j} r^{2j}}{2j+1}.$$
  Verified in `Papers.arxiv_2307_09599.integral_cos_even_mul_sin_zero_pi` and `Papers.arxiv_2307_09599.evenPolarIntegral_eq_sum` (`Papers/arxiv-2307.09599/AveragedPoly.lean`).

### 2. Subscript Index $\alpha_{2i}$ vs. $\alpha_i$ in $I(f, r)$ (`main.tex:246, 291, 301`)

- **Compiled statement (`main.tex:242, 246`)**: After defining $\pi \alpha_k = \int_0^{2\pi} \cos^{2k}\theta \sin^2\theta\,d\theta$ (`main.tex:242`), `main.tex:246` writes $I = \sum_{i=0}^{\lfloor n/2 \rfloor} \pi a_{2i} \alpha_{2i} r^{2i+1}$ (repeated in `main.tex:291` and `main.tex:301`).
- **Counterexample**: For $f(x) = x^2$ ($n = 2$, $a_2 = 1$, $a_0 = 0$) and $r = 1$, $\int_0^{2\pi} \cos^2\theta \sin^2\theta\,d\theta = \pi / 4 = \pi \alpha_1$, whereas $\pi \alpha_2 = \pi / 8$. Verified in `Papers.arxiv_2307_09599.erratum_oddPolarIntegral_index_counterexample` (`Papers/arxiv-2307.09599/AveragedPoly.lean`).
- **Repair**: The $i$-th term has coefficient $\pi a_{2i} \alpha_i$, where $\alpha_i = \frac{1}{\pi}\int_0^{2\pi} \cos^{2i}\theta \sin^2\theta\,d\theta > 0$. Verified in `Papers.arxiv_2307_09599.integral_cos_even_mul_sin_sq` and `Papers.arxiv_2307_09599.oddPolarIntegral_eq_sum` (`Papers/arxiv-2307.09599/AveragedPoly.lean`).

### 3. Swapped Lie Derivative Labels $Xh(p)$ and $Yh(p)$ (`main.tex:274-275`)

- **Compiled statement (`main.tex:267-275`)**: For $X(x, y) = (y, -x - \varepsilon(f(x)y + g(x)))$, $Y(x, y) = (y, -x - \varepsilon(f(x)y - g(x)))$, and $h(x, y) = y$, `main.tex:274-275` writes $Xh(p) = -x + \varepsilon g(x)$ and $Yh(p) = -x - \varepsilon g(x)$ at $p = (x, 0)$.
- **Counterexample**: Evaluating at $p = (0, 0)$ with $g(0) = 1$ and $\varepsilon = 1$ gives $X(0, 0) = (0, -1)$ and $Y(0, 0) = (0, 1)$, so $Xh(0, 0) = -1$ and $Yh(0, 0) = +1$, opposite to the displayed labels. Verified in `Papers.arxiv_2307_09599.erratum_lieDeriv_labels_counterexample` (`Papers/arxiv-2307.09599/PolarReduction.lean`).
- **Repair**: $Xh(x, 0) = -x - \varepsilon g(x)$ and $Yh(x, 0) = -x + \varepsilon g(x)$; their product $Xh(p) \cdot Yh(p) = x^2 - \varepsilon^2 g(x)^2$ (`main.tex:277`) is unchanged. Verified in `Papers.arxiv_2307_09599.lieDeriv_switching_upper`, `Papers.arxiv_2307_09599.lieDeriv_switching_lower`, and `Papers.arxiv_2307_09599.lieDeriv_switching_prod` (`Papers/arxiv-2307.09599/PolarReduction.lean`).

### 4. Stray Factor of $\varepsilon$ in the Section 4 Formula for $F_0(r)$ (`main.tex:323`)

- **Compiled statement (`main.tex:323`)**: Defining $F(r, \theta)$ as the coefficient multiplying $\varepsilon$ in $dr/d\theta$ (`main.tex:318-321`, consistent with `main.tex:217-219`), `main.tex:323` displays
  $$F_0(r) = \frac{\varepsilon\bigl(r(3\pi(8 a_0 + 2 a_2 r^2 + a_4 r^4) + 32 b_2 r) + 96 b_0\bigr)}{48\pi}.$$
- **Counterexample**: For $a_0 = a_2 = a_4 = b_0 = 0$, $b_2 = 1$, $r = 1$, and $\varepsilon = 2$, $F(1, \theta) = \mathrm{sgn}(\sin\theta)\cos^2\theta$ is independent of $\varepsilon$, so $F_0(1) = \frac{1}{2\pi}\int_0^{2\pi} \mathrm{sgn}(\sin\theta)\cos^2\theta\,d\theta = \frac{2}{3\pi} = \frac{32}{48\pi}$, whereas the displayed formula with the leading factor of $\varepsilon$ evaluates to $2 \cdot \frac{32}{48\pi} = \frac{4}{3\pi} \neq \frac{2}{3\pi}$. Verified in `Papers.arxiv_2307_09599.erratum_example_averagedFunc_stray_eps_counterexample` (`Papers/arxiv-2307.09599/Example.lean`).
- **Repair**: $F_0(r) = \frac{r(3\pi(8 a_0 + 2 a_2 r^2 + a_4 r^4) + 32 b_2 r) + 96 b_0}{48\pi}$, matching the Section 4 root-forcing linear system (`main.tex:326-333`). Verified in `Papers.arxiv_2307_09599.example_averagedFunc_eq` (`Papers/arxiv-2307.09599/Example.lean`).

### 5. Missing Small-$w$ Hypothesis in Theorem 1 for the Regularized System (`main.tex:92-101`)

- **Compiled statement (`main.tex:92-101`)**: For the Sotomayor–Teixeira regularized system,
  $$\dot{x} = y, \qquad \dot{y} = -x - \varepsilon\bigl(f(x) y + \varphi_w(y)(k_1 x + k_2)\bigr),$$
  Theorem 1 asserts without restricting the regularization width $w > 0$ that for $n = \deg f \ge 1$ and $|\varepsilon|$ sufficiently small, the maximum number of limit cycles bifurcating from periodic orbits of the linear center is $\lfloor n/2 \rfloor + 1$.
- **Counterexample**: Fix $w = 1$ with $f_{\mathrm{ce}}(x) = (-10\pi - \frac{1}{2}) + 8 x^2$ (`ceF`, $\deg f_{\mathrm{ce}} = 2$) and $g_{\mathrm{ce}}(x) = x + 10\pi$ (`ceG`, $\deg g_{\mathrm{ce}} = 1$). Then the regularized first-order averaged function $F_{0,1}(r)$ admits three simple positive zeros $r = \frac{1}{2}$, $r_1 \in (1, 2)$, and $r_2 \in (2, 5)$ (`Papers.arxiv_2307_09599.ce_three_simple_pos_roots` in `Papers/arxiv-2307.09599/RegularizedAveraging.lean`), which lift for all sufficiently small $|\varepsilon| \neq 0$ to $3 > \lfloor 2/2 \rfloor + 1 = 2$ pairwise disjoint limit-cycle families bifurcating from center circles. Verified in `Papers.arxiv_2307_09599.erratum_martins_mereu_fixed_w_counterexample` (`Papers/arxiv-2307.09599/MartinsMereu.lean`).
- **Repair**: Restricting to $0 < w < w_0$ for a sufficiently small $w_0 = w_0(f, g) > 0$ yields uniform $O(w^2)$ $C^k$-convergence $F_{0,w} \to F_0$ (`Papers.arxiv_2307_09599.regularizedAveragedFunc_iteratedDeriv_converges`), restoring the upper bound $\lfloor n/2 \rfloor + 1$ and exact $\lfloor n/2 \rfloor + 1$-cycle realization for all $w \in (0, w_0)$. Verified in `Papers.arxiv_2307_09599.martins_mereu_regularized_upper_bound`, `Papers.arxiv_2307_09599.martins_mereu_regularized_first_order_disjoint_upper_bound`, and `Papers.arxiv_2307_09599.martins_mereu_regularized_sharp_limit_cycles` (`Papers/arxiv-2307.09599/MartinsMereu.lean`).
