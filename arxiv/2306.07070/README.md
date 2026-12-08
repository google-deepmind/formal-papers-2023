# Formalization of *The lifespan of classical solutions of one dimensional wave equations with semilinear terms of the spatial derivative* (`arXiv:2306.07070v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The following minor typographical discrepancies appear in the compiled LaTeX source `main.tex` (`arXiv:2306.07070v1`); all main theorems (Theorem 2.1, Theorem 2.2, Proposition 2.1, Proposition 3.1, and equation (1.2)) hold as stated.

1. **Temporal differentiation of the conjugate Duhamel operator $\overline{L'}(v)$ in eqs. (2.12) and (3.2)** (`main.tex`, Section 2, eq. (2.12), and Section 3, eq. (3.2)):
   - **Source statement**: Differentiating $u_x(x, t) = \varepsilon u_x^0(x, t) + \overline{L'}(|u_x|^p)(x, t)$ and $w_{j+1}(x, t) = \varepsilon u_x^0(x, t) + \overline{L'}(|w_j|^p)(x, t)$ with respect to $t$, the source writes
     $$u_{xt}(x, t) = \varepsilon u_{xt}^0(x, t) + L'\bigl(p |u_x|^{p - 2} u_x u_{xt}\bigr)(x, t), \qquad (w_{j+1})_t = \varepsilon u_{xt}^0 + L'\bigl(p |w_j|^{p - 2} w_j (w_j)_t\bigr).$$
   - **Note**: Substituting $\sigma = t - s$ in $\overline{L'}(v)(x, t) = \frac{1}{2} \int_0^t \bigl(v(x + t - s, s) - v(x - t + s, s)\bigr)\,\mathrm{d}s$ and differentiating with respect to $t$ yields both an initial boundary trace from the upper limit $s = t$ and the conjugate operator $\overline{L'}$ rather than $L'$:
     $$\partial_t \overline{L'}(v)(x, t) = \frac{1}{2}\bigl(v(x + t, 0) - v(x - t, 0)\bigr) + \overline{L'}(v_t)(x, t).$$
     For any smooth compactly supported profile $v(y, s) = \phi(y)$ independent of $s$ with $\phi(1) = 1$ and $\phi(-1) = 0$ (e.g. $v = |\varepsilon u_x^0|^p$ with $g \equiv 0$ and $f'(1) = \varepsilon^{-1}$, $f'(-1) = 0$), $v_t \equiv 0$ so $L'(v_t)(0, 1) = 0$, whereas $\partial_t \overline{L'}(v)(0, 1) = \frac{1}{2}(\phi(1) - \phi(-1)) = \frac{1}{2} \ne 0$ (verified by `errata_duhamelConjDerivOp_time_counterexample` in `Papers/arxiv_2306_07070/DuhamelTimeDeriv.lean`). Because the initial trace $\frac{1}{2}(|\varepsilon f'(x + t)|^p - |\varepsilon f'(x - t)|^p)$ is bounded in $L^\infty$ by $(\varepsilon M)^p \le M \varepsilon$ and is independent of the iteration index $j$ (canceling in $(w_{j+1})_t - (w_j)_t$), every downstream estimate in Section 3 goes through unchanged.
   - **Formalization**: `hasDerivWithinAt_duhamelConjDerivOp_time_eq_vt` in `Papers/arxiv_2306_07070/DuhamelTimeDeriv.lean` establishes the exact identity with the initial boundary trace and $\overline{L'}(v_t)$, and `picardPair` in `Papers/arxiv_2306_07070/LowerBound.lean` incorporates the exact initial trace.

2. **Typographical dummy integration variable in eq. (4.1)** (`main.tex`, Section 4, eq. (4.1)):
   - **Source statement**: The first line of eq. (4.1) prints $H''(t) = \int_{t + R_0}^{t + R} u(x, s)\,\mathrm{d}x$ with $s$ in place of $t$ (immediately evaluated at $t$ on the next line).
   - **Formalization**: `rammahaFunctionalSecondDeriv` in `Papers/arxiv_2306_07070/RammahaFunctional.lean` defines $H''(t) = \int_{t + R_0}^{t + R} u(x, t)\,\mathrm{d}x$.

## Source & Attribution

- **Title**: *The lifespan of classical solutions of one dimensional wave equations with semilinear terms of the spatial derivative*
- **Author(s)**: Takiko Sasaki, Shu Takamatsu, Hiroyuki Takamura
- **Copyright**: Copyright © 2023 Takiko Sasaki, Shu Takamatsu, Hiroyuki Takamura (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.07070 (`arXiv:2306.07070v1`); DOI: https://doi.org/10.3934/math.20231300; AIMS Mathematics, 8(11), 2023, 25477–25486
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` constitute an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This development is a complete, `sorry`-free Lean 4 formalization proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of the Cauchy problem for the one-dimensional semilinear wave equation with spatial-derivative nonlinearity:
$$u_{tt} - u_{xx} = |u_x|^p \quad \text{in } \mathbb{R} \times (0, T), \qquad u(x, 0) = \varepsilon f(x), \quad u_t(x, 0) = \varepsilon g(x),$$
where $p > 1$, $R \ge 1$, $(f, g) \in C^2(\mathbb{R}) \times C^1(\mathbb{R})$ are compactly supported in $[-R, R]$, and $\varepsilon > 0$ is sufficiently small. Every definition, intermediate estimate, proposition, and main theorem in `main.tex` (`arXiv:2306.07070v1`) is formalized:

1. **Finite propagation speed and Duhamel integral equivalence (Section 2)**: backward light-cone energy Gronwall uniqueness (`energy_cone_vanish`), support propagation inside `waveCone R T` (eq. 2.2), integral representations for $u$ and $u_x$ (eqs. 2.3–2.11), and reconstruction of a classical $C^2(\mathbb{R} \times [0, T])$ solution from a $C^1$ fixed point of $w = \varepsilon u_x^0 + \overline{L'}(|w|^p)$ (Proposition 2.1).
2. **Small-data lifespan lower bound $T \ge C_1 \varepsilon^{-(p - 1)}$ (Theorem 2.1 / Section 3)**: the uniform $L^\infty$ a priori bound $\|L'(|w|^p)\| \le \|w\|^p (T + R)$ (Proposition 3.1), coupled Picard iteration for $(w_n, \partial_t w_n)$, uniform $L^\infty$ bounds and geometric contraction in both regimes $p \ge 2$ and $1 < p < 2$, passage to a $C^1$ limit, and local existence up to $C_1 \varepsilon^{-(p - 1)}$.
3. **Small-data lifespan upper bound $T \le C_2 \varepsilon^{-(p - 1)}$ (Theorem 2.2 / Section 4)**: Rammaha's characteristic-weighted spatial integral functional $H(t)$, the quadratic linear-data lower bound $H(t) \ge C_f \varepsilon t^2$, Fubini characteristic-cone lower bounds for $t \ge R_1 = (R - R_0)/2$, integration by parts and Hölder's inequality yielding $H''(t) \ge \frac{1}{2} R_1^{-2(p - 1)} t^{1 - 2p} |H(t)|^p$, spatial shift reduction, and finite-time blow-up via Kato–Rammaha differential inequalities (`ODE.exists_rammaha_wave_blowup_thresholds`).

## Module Map

| Module | Source Correspondence | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2306_07070/` | Root umbrella | Re-exports all 14 formalization modules |
| `Papers/arxiv_2306_07070/SlabDomains.lean` | Eqs. (1.1), (2.1)–(2.2) | `slab`, `waveCone`, `tsupport_subset_abs_le_iff`, `IsClassicalSolution`, `IsClassicalSolution.comp_sub_space` |
| `Papers/arxiv_2306_07070/SlabCalculus.lean` | Sections 2–3 regularity | `contDiffOn_one_slab_iff_partials`, `contDiffOn_two_slab_of_c1_partials`, `deriv_derivWithin_slab_comm`, `IsClassicalSolution.pde_eq_Icc` |
| `Papers/arxiv_2306_07070/FreeWave.lean` | Eqs. (2.4), (2.7), (2.10), (2.13) | `freeWave`, `freeWave_eq_dAlembert`, `freeWaveT`, `freeWaveX`, `freeWaveXT`, `deriv_deriv_freeWave` |
| `Papers/arxiv_2306_07070/DuhamelOperators.lean` | Eqs. (2.5), (2.8), (2.11) | `duhamelWaveOp`, `duhamelDerivOp`, `duhamelConjDerivOp`, `abs_duhamelConjDerivOp_le` |
| `Papers/arxiv_2306_07070/DuhamelTimeDeriv.lean` | Eqs. (2.12), (3.2) | `hasDerivWithinAt_duhamelConjDerivOp_time_eq_vt`, `hasDerivAt_duhamelConjDerivOp_space_of_time_deriv` |
| `Papers/arxiv_2306_07070/DuhamelSpaceDeriv.lean` | Proposition 2.1 calculus | `contDiffOn_two_duhamelWaveOp_of_c1_space`, `deriv_deriv_duhamelWaveOp_sub_deriv_deriv` |
| `Papers/arxiv_2306_07070/PowerNonlinearity.lean` | Section 3 difference bounds | `contDiff_one_abs_rpow`, `abs_rpow_sub_abs_rpow_le`, `abs_signed_rpow_sub_le_of_two_le`, `abs_signed_rpow_sub_le_of_lt_two` |
| `Papers/arxiv_2306_07070/EnergyCone.lean` | Eq. (2.2) | `energy_cone_vanish`, `IsClassicalSolution.eq_zero_of_outside_waveCone`, `IsClassicalSolution.eq_zero_at_cone_boundary` |
| `Papers/arxiv_2306_07070/IntegralSystem.lean` | Eqs. (2.3), (2.9), Props. 2.1, 3.1 | `IsClassicalSolution.eq_freeWave_add_duhamelWaveOp`, `isClassicalSolution_of_duhamelConj_eq`, `duhamelDerivOp_abs_rpow_le` |
| `Papers/arxiv_2306_07070/LowerBound.lean` | Eqs. (3.1)–(3.6) | `initialDataNorm`, `picardPair`, `picard_reg`, `picard_cone`, `picard_bounds` |
| `Papers/arxiv_2306_07070/LowerBoundConvergence.lean` | Theorem 2.1 | `picard_w_diff`, `picard_vt_diff`, `exists_classicalSolution_of_smallness`, `exists_classicalSolution_lower_bound` |
| `Papers/arxiv_2306_07070/RammahaFunctional.lean` | Eqs. (4.1)–(4.2) | `rammahaFunctional`, `hasDerivWithinAt_rammahaFunctional`, `rammahaFunctional_ge_seed` |
| `Papers/arxiv_2306_07070/UpperBound.lean` | Eqs. (4.3)–(4.4), Theorem 2.2 | `rammahaNonlinearIntegral_ge_weighted`, `rammahaFunctionalSecondDeriv_ge_rpow`, `not_exists_classicalSolution_upper_bound` |
| `Papers/arxiv_2306_07070/Lifespan.lean` | Eq. (1.2) | `lifespan_lower_and_upper_bounds` |
| `PaperLib/Analysis/ODE/KatoBlowUp.lean` | Section 4 ODE blow-up lemma | `ODE.kato_rammaha_lifespan_le`, `ODE.exists_rammaha_wave_blowup_thresholds` |
