# Formalization of *Comment on WKB Series Of All Orders* (`arXiv:2302.03515v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Comment on WKB series of all orders*
- **Author(s)**: C. V. Sukumar
- **Copyright**: Copyright © 2023 C. V. Sukumar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.03515 (`arXiv:2302.03515v1`); arXiv quant-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all mathematical definitions, equations, and derivations in the compiled
body of C. V. Sukumar, *Comment on WKB Series Of All Orders* (`arXiv:2302.03515v1`,
`main.tex`, lines 1–138 up to `\end{document}`), formalized inside
`namespace Papers.arxiv_2302_03515` and re-exported from [`Papers/arxiv_2302_03515/`](Papers/arxiv_2302_03515/).

Tacit analytic and index hypotheses from the paper—such as `1 ≤ n` in the rescaled odd-term
recurrence `(eq:A1)`, analyticity of `Q` on an open neighborhood of the branch cut `[x₁, x₂]` with
simple real turning points `x₁ < x₂`, uniform convergence of the WKB partial sums on the contour
trace for the general open-domain limit `dunham_tendstoUniformlyOn_integral_eq`, and convergence
of the contour-integral partial sums for the branch-cut Dunham series limit
`dunham_integral_series_branchCut_quantization`—are stated explicitly.
One minor source discrepancy in the left-hand side integrand at `main.tex:61` (an omitted `1/4`
factor) is noted, disproved, and repaired under [`## Formalization Notes`](#formalization-notes).

## Formalization Notes

### 1. Omitted `1/4` factor in the `n = 1` contour integrand (`main.tex:61`, `arXiv:2302.03515v1`)

- **Compiled location**: Section 1, `main.tex:61` (`arXiv:2302.03515v1`):
  $$\frac{1}{2i} \oint -\frac{Q'(z)}{Q(z)} \, dz = -\frac{1}{8i} [\ln Q(z)]\big|_z^z \Longrightarrow -\frac{1}{8i}\, 4\pi i = -\frac{\pi}{2}.$$
- **Source divergence**: In equation `(eq:I6)` (`main.tex:49`), the first-order WKB term is derived
  as $S_1' = -Q'/(4Q) = -\tfrac{1}{4}\tfrac{d}{dx}[\ln Q]$. On line 61, when substituting $S_1'$
  into $\frac{1}{2i} \oint \sum_{n=0}^{\infty} S_n'(z)\, dz$, the printed left-hand side integrand
  omits the factor $\tfrac{1}{4}$ and writes $-\frac{Q'(z)}{Q(z)}$ instead of
  $-\frac{Q'(z)}{4 Q(z)}$, whereas the right-hand side retains the factor $\tfrac{1}{4}$ via the
  prefactor $-\frac{1}{8i}$ and evaluates to $-\frac{\pi}{2}$. Under the paper's standing
  hypotheses (a holomorphic function $Q$ with two simple real turning points $x_1 < x_2$ enclosed
  with winding number $1$), the printed left-hand side integral equals $-2\pi \neq -\frac{\pi}{2}$.
- **Counterexample (`standard Lean axioms`)**: In
  [`Papers.arxiv_2302_03515.n1_unscaled_integral_counterexample`](Papers/arxiv_2302_03515/LowOrderQuantization.lean),
  for $Q(z) = z^2 - 1$ (which has two simple real zeros at $x_1 = -1$ and $x_2 = 1$, with
  $Q'(-1) = -2 \neq 0$ and $Q'(1) = 2 \neq 0$) and the contour cycle `circleCycle 0 2` enclosing
  both zeros with winding number $1$, we prove:
  $$\frac{1}{2i} \oint_{C(0,2)} -\frac{Q'(z)}{Q(z)} \, dz = -2\pi \neq -\frac{\pi}{2}.$$
- **Repair and downstream results**: Replacing the integrand by $S_1'(z) = -\frac{Q'(z)}{4 Q(z)}$
  restores exact equality, proved generally for any analytic $Q$ with two simple zeros enclosed with
  winding number $1$ in
  [`Papers.arxiv_2302_03515.quantization_n1_of_two_simple_zeros`](Papers/arxiv_2302_03515/LowOrderQuantization.lean) and
  [`Papers.arxiv_2302_03515.quantization_n1_wkbT_of_two_simple_zeros`](Papers/arxiv_2302_03515/LowOrderQuantization.lean),
  and specifically for $Q(z) = z^2 - 1$ in
  [`Papers.arxiv_2302_03515.n1_scaled_integral_repaired`](Papers/arxiv_2302_03515/LowOrderQuantization.lean). All
  downstream leading-order and Dunham quantization theorems use the repaired $S_1'$ expression.

## Module Overview

| Module | Mathematical Content |
| :--- | :--- |
| [`WkbRecursion.lean`](Papers/arxiv_2302_03515/WkbRecursion.lean) | Formal power-series, truncated, infinite-series, and asymptotic WKB substitution (`eq:I1`–`eq:I4`), Riccati recursions (`eq:B1`–`eq:B3`), rescaling `F_j = 2 T_{2j+1}`, `G_j = -T_{2j}/T_0`, and odd recurrence (`eq:A1`). |
| [`WkbRational.lean`](Papers/arxiv_2302_03515/WkbRational.lean) | Branch-free rational differential sequence `(wkbRatG, wkbRatF)`, holomorphy on `{Q ≠ 0}`, real-axis reality and real-rational representation of odd terms `S_{2n+1}'`, pure imaginariness of even terms when `Q < 0`, and reality of even terms when `Q > 0` (`L69`–`L70`). |
| [`CompositionExpansion.lean`](Papers/arxiv_2302_03515/CompositionExpansion.lean) | Composition block products `compBlockProd`, `compMarkedProd`, `compLastDerivProd`, general recurrence expansion over `Composition n`, index-symmetry derivative identities, nested `Finset.Icc` sums, and the `PowerSeries.logOf` generating-series bridge. |
| [`ExactDerivative.lean`](Papers/arxiv_2302_03515/ExactDerivative.lean) | Small-order expansions and exact derivatives for `F_1`–`F_4` (`L95–101`), three-step partial iterations (`L105–108`), `r = 2, 3` index-symmetry derivatives (`L119–120`), and the general exact-differential theorem `hasDerivAt_wkbOddPotential` (`L124–127`). |
| [`LowOrderQuantization.lean`](Papers/arxiv_2302_03515/LowOrderQuantization.lean) | Explicit formulas for `S_1'`, `S_2'`, and `S_3'` (`eq:I6`, `L50–51`), `dslope` factorization at two simple zeros, the argument-principle integral (`4πi` / `-π / 2`), and the `main.tex:61` counterexample and repair. |
| [`BranchCutSqrt.lean`](Papers/arxiv_2302_03515/BranchCutSqrt.lean) | Single-valued branch-cut square root `wkbBranchSqrt` on `ℂ \ [x₁, x₂]`, branch uniqueness on punctured open rectangles, boundary jump limits, and local neighborhood existence of `(V₀, S₀, C)` (`L55–58`). |
| [`BranchCutQuantization.lean`](Papers/arxiv_2302_03515/BranchCutQuantization.lean) | Order-`0` branch-cut contour integral (`L57`) and leading WKB quantization identity, `↔` equivalence, and existential neighborhood rules (`L65`). |
| [`DunhamVanishing.lean`](Papers/arxiv_2302_03515/DunhamVanishing.lean) | Global antiderivatives `wkbOddPotential (wkbRatG Q) n / 2` on `{Q ≠ 0}` and `wkbT T₀ (2n + 1)` on cut domains, contour vanishing `∮ S_{2n+1}' = 0` (`n ≥ 1`), Dunham series drop-out (`eq:I5`, `L43, 69–70`), and the concrete harmonic-oscillator witness `Q_K(z) = z^2 - (2K + 1)` including `∮ T_n = 0` (`n ≥ 2`). |

## Main Results

- **WKB ODE substitution and recursion (`eq:I1`–`eq:I4`, `eq:B1`–`eq:B3`, `eq:A1`)**:
  `wkb_powerSeries_coeff_iff`, `wkb_truncated_residual_eq_complex`, `wkb_truncated_residual_eq_real`,
  `wkb_series_residual_eq_complex`, `wkb_series_ode_eq_zero_complex`,
  `wkb_series_schrodinger_eq_zero`, `wkb_truncated_asymptotic_iff_complex`, `wkbT_riccati_rec`,
  `wkb_truncated_residual_wkbT_complex`, `wkbT_eq_of_riccati_rec`, `wkbT_eq_deriv_div_sub`,
  `wkbF_rec` ([`WkbRecursion.lean`](Papers/arxiv_2302_03515/WkbRecursion.lean)).
- **Branch-free rational form and reality (`L69`–`L70`, `L85–91`)**:
  `wkbG_eq_wkbRatG_complex`, `wkbF_eq_wkbRatF_complex`, `differentiableOn_wkbRatF_complex`,
  `wkbRatG_eq_ofReal`, `wkbRatF_eq_ofReal`, `wkbT_odd_im_eq_zero_of_realOn`,
  `wkbT_odd_eq_ofReal_wkbRatF`, `wkbT_even_re_eq_zero_of_neg`, `wkbT_even_im_eq_zero_of_pos`
  ([`WkbRational.lean`](Papers/arxiv_2302_03515/WkbRational.lean)).
- **Explicit exact-derivative representation (`L95–128`)**:
  `wkbF_eq_sum_composition`, `hasDerivAt_sum_compBlockProd`, `sum_compLastDerivProd_length_one`–`self`,
  `coeff_neg_logOf_one_sub_mk`
  ([`CompositionExpansion.lean`](Papers/arxiv_2302_03515/CompositionExpansion.lean));
  `hasDerivAt_wkbF_one`–`hasDerivAt_wkbF_four`, `wkbF_iter_one`–`wkbF_iter_three`,
  `hasDerivAt_third_sum_Icc_mul`, `wkbOddPotential`, `hasDerivAt_wkbOddPotential`
  ([`ExactDerivative.lean`](Papers/arxiv_2302_03515/ExactDerivative.lean)).
- **Low-order terms and `n = 1` quantization (`eq:I6`, `L50–51`, `L61`)**:
  `wkbT_one_eq_neg_deriv_div`, `wkbT_two_cpow_eq`, `wkbT_three_eq`,
  `argument_principle_two_simple_zeros`, `quantization_n1_of_two_simple_zeros`,
  `quantization_n1_wkbT_of_two_simple_zeros`, `n1_unscaled_integral_counterexample`,
  `n1_scaled_integral_repaired`
  ([`LowOrderQuantization.lean`](Papers/arxiv_2302_03515/LowOrderQuantization.lean)).
- **Branch-cut square root, `n = 0` integral, and leading quantization (`L55–58`, `L65`)**:
  `wkbBranchSqrt_sq`, `differentiableOn_wkbBranchSqrt`, `eq_neg_wkbBranchSqrt_on_openRectangle`,
  `exists_wkbBranchSqrt_on_neighborhood`, `exists_wkbBranchSqrt_rect_on_neighborhood`
  ([`BranchCutSqrt.lean`](Papers/arxiv_2302_03515/BranchCutSqrt.lean));
  `n0_branchCut_integral`, `n0_branchCut_integral_wkbT`, `n0_branchCut_integral_exists`,
  `n0_branchCut_potential_integral_exists`, `leading_wkb_quantization_identity`,
  `leading_wkb_quantization_iff`, `leading_wkb_quantization_rule`,
  `leading_wkb_quantization_rule_potential`, `leading_wkb_quantization_rule_exists`,
  `leading_wkb_quantization_rule_potential_exists` ([`BranchCutQuantization.lean`](Papers/arxiv_2302_03515/BranchCutQuantization.lean)).
- **All-orders contour vanishing, Dunham drop-out, and harmonic oscillator witness (`L26`, `L43`, `L69–71`)**:
  `hasDerivAt_wkbOddPotential_wkbRatF`, `hasDerivAt_wkbOddPotential_wkbT`,
  `wkbRatF_cycle_integral_eq_zero`, `wkbT_odd_cycle_integral_eq_zero`,
  `dunham_truncated_quantization_with_branchCut`, `dunham_integral_series_branchCut_quantization`,
  `hermiteFunction_schrodinger`, `harmonic_oscillator_sqrt_integral`,
  `harmonic_oscillator_higher_cycle_integral_eq_zero`, `dunham_harmonic_oscillator_witness`
  ([`DunhamVanishing.lean`](Papers/arxiv_2302_03515/DunhamVanishing.lean)).
