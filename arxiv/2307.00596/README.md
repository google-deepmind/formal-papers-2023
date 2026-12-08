# On the Role of the Integrable Toda Model in One-Dimensional Molecular Dynamics

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Giancarlo Benettin, Giuseppe Orsatti, and Antonio Ponno,
*On the role of the integrable Toda model in one-dimensional molecular dynamics*,
`arXiv:2307.00596v1` (published in *J. Stat. Phys.* **190**, 131 (2023),
DOI `10.1007/s10955-023-03147-x`).

## Formalization Notes

All locations refer to the compiled LaTeX source `role_of_toda.tex`
of Giancarlo Benettin, Giuseppe Orsatti, and Antonio Ponno, *On the role of the integrable Toda
model in one-dimensional molecular dynamics* (`arXiv:2307.00596v1`).

### 1. Omitted factor `1 / 4` in the Section 1 quartic remainder display

- **Location**: Section 1, unnumbered display immediately following Eq. `(2)` (,
  `role_of_toda.tex`, lines 199–200).
- **Note**: With `\phi(\xi) = \xi^2 / 2 + \alpha \xi^3 / 3 + \beta \xi^4 / 4 + \cdots`
  (Eq. `(1)`) and `\mathcal{T}(\xi) = (e^{\lambda \xi} - \lambda \xi - 1) / \lambda^2` at
  `\lambda = 2 \alpha` (whose quartic term is `\lambda^2 \xi^4 / 24 = \alpha^2 \xi^4 / 6 =
  \beta_T \xi^4 / 4` with `\beta_T = \frac{2}{3} \alpha^2`), the quartic difference is
  `\frac{1}{4}(\beta - \beta_T) \xi^4` rather than `(\beta - \beta_T) \xi^4`.
- **Compiling Lean witness**:
  `Papers.arxiv_2307_00596.fpu_quartic_contact_omitted_fourth_counterexample` in
  `Papers/arxiv_2307_00596/TodaCharacterization.lean` evaluates the fourth derivative at `0` of
  `\phi(\xi) - \mathcal{T}(\xi) - (\beta - \beta_T)\xi^4` at `\alpha = -1, \beta = 0, \gamma = 0`
  (a generic-minimum FPU potential with `\lambda = -2`), obtaining `12 \ne 0`.
- **Formalized statement**: `Papers.arxiv_2307_00596.fpuQuarticPotential_sub_toda_isBigO` proves
  that subtracting `\frac{1}{4}(\beta - \beta_T) \xi^4 + \frac{1}{5}(\gamma - \gamma_T) \xi^5`
  leaves an `O(\xi^6)` remainder as `\xi \to 0`.

### 2. Omitted parameter `\lambda` in the scale-reduced normal form Eq. `(9)`

- **Location**: Section 2.1 Lemma, Eq. `(9)` (, `role_of_toda.tex`,
  lines 381–385).
- **Note**: Substituting `f(r) = c g(r / a)` with `g(1) = -1` into Eq. `(7)` retains `\lambda` in the rescaled argument and `\lambda^2` in the
  denominator:
  `\tilde f(\xi) = (g(1 + \lambda g''(1) \xi / g'''(1)) + 1) / (\lambda^2 g''(1)^3 / g'''(1)^2)`.
  The printed Eq. `(9)` omits `\lambda`, which produces the `1`-normal form (third derivative `1`
  at `0`) rather than the `\lambda`-normal form whenever `\lambda \ne 1`. (Eq. `(15)` in
  Section 2.2 restores `\lambda` and `\lambda^2`.)
- **Compiling Lean witnesses**:
  `Papers.arxiv_2307_00596.lambdaNormalForm_scaleReduced_printed_eq`
  (`Papers/arxiv_2307_00596/PotentialNormalForm.lean`) and
  `Papers.arxiv_2307_00596.mlj_tilf2_printed_omits_lambda_counterexample`
  (`Papers/arxiv_2307_00596/MieLennardJones.lean`) verify on the classical `12`–`6` MLJ potential
  (`\varepsilon_0 = 1, a = 1, \lambda = -2`) that the printed Eq. `(9)` expression has third
  derivative `1 \ne -2` at `0`.
- **Formalized statement**: `Papers.arxiv_2307_00596.lambdaNormalForm_scaleReduced` proves the
  scale-reduced normal form identity with `\lambda` and `\lambda^2` intact.

### 3. Omitted factor `1 / \lambda^2` in the Morse limit Eq. `(17)`

- **Location**: Section 2.2 Remark (*on the limit at constant `m / n`*), Eq. `(17)`
  (, `role_of_toda.tex`, lines 487–490).
- **Note**: Evaluating Eq. `(16)` at `\delta = 1 / 2` yields
  `\frac{9}{2 \lambda^2} (e^{\lambda \xi / 3} - 1)^2`. The printed Eq. `(17)` omits the factor
  `1 / \lambda^2`, giving a second derivative at `0` equal to `\lambda^2` instead of `1` whenever
  `|\lambda| \ne 1`.
- **Compiling Lean witness**:
  `Papers.arxiv_2307_00596.morse_printed_omits_inv_lam_sq_counterexample` in
  `Papers/arxiv_2307_00596/ConstantRatioLimit.lean` shows at `\lambda = -2` that the printed
  expression has second derivative `4 \ne 1` at `0` and differs at `\xi = 1` from the actual limit
  `morseNormalForm (-2)`.
- **Formalized statement**: `Papers.arxiv_2307_00596.mljConstantRatioLimit_one_half`,
  `Papers.arxiv_2307_00596.isLambdaNormalForm_morseNormalForm`, and
  `Papers.arxiv_2307_00596.tendstoUniformlyOn_mljNormalForm_two_mul_morseNormalForm` establish
  the exact limit `morseNormalForm lam ξ = 9 / (2 * lam ^ 2) * (exp (lam * ξ / 3) - 1) ^ 2` with
  its uniform `O(1 / k)` rate.

### 4. Original FPU `\Delta_4` evaluation (`\beta = 0`) in Section 3A

- **Location**: Section 3A (*Some coefficients*), `role_of_toda.tex`, lines 629–630.
- **Note**: Substituting `\beta = 0` into the paper's immediately preceding identity
  `\Delta_4 = \beta / \beta_T - 1 = 3 \beta / (2 \alpha^2) - 1` (lines 622–623) gives
  `\Delta_4 = -1`, whereas the parenthetical remark states `\Delta_4 = -2 / 3` (which instead
  equals `-\beta_T` at `\alpha = -1`).
- **Compiling Lean witness**:
  `Papers.arxiv_2307_00596.fpu_original_beta_zero_delta_four_witness` in
  `Papers/arxiv_2307_00596/TodaCharacterization.lean` proves on the original FPU potential
  `fpuQuarticPotential (-1) 0 0` that `IsGenericMinimumAt` holds at `0` and
  `potentialInvariantCoeff (fpuQuarticPotential (-1) 0 0) 0 4 - 1 = -1`.
- **Formalized statement**:
  `Papers.arxiv_2307_00596.potentialInvariantCoeff_fpuQuarticPotential_four_sub_one` proves
  `\Delta_4 = \beta / \beta_T - 1 = 3 \beta / (2 \alpha^2) - 1` for all `\alpha \ne 0`.

### 5. Sign of `\Delta_5` for the `12`–`6` MLJ potential in Section 3A prose

- **Location**: Section 3A (*Some coefficients*), `role_of_toda.tex`, line 632.
- **Note**: For `(n, m) = (12, 6)`, the prose writes `\Delta_5 \simeq 0.30` without a minus
  sign, whereas `\Delta_j = k_{nm, j} - 1` (and Figure 1's plot for `j = 5`) is negative:
  `k_{12, 6, 5} - 1 = -403 / 1323 \approx -0.3046`.
- **Compiling Lean witness & exact statement**:
  `Papers.arxiv_2307_00596.potentialInvariantCoeff_mljPotential_twelve_six_five` in
  `Papers/arxiv_2307_00596/HardCoreConvergence.lean` proves
  `potentialInvariantCoeff (mljPotential 1 1 12 6) 1 5 - 1 = -403 / 1323`, `< 0`, and
  `0.304 < |-403 / 1323| < 0.305`.

## Source & Attribution

- **Title**: *On the role of the Integrable Toda model in one-dimensional molecular dynamics*
- **Author(s)**: Giancarlo Benettin, Giuseppe Orsatti, Antonio Ponno
- **Copyright**: Copyright © 2023 Giancarlo Benettin, Giuseppe Orsatti, Antonio Ponno (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.00596 (`arXiv:2307.00596v1`); DOI: https://doi.org/10.1007/s10955-023-03147-x; *J. Stat. Phys.* **190**, 131 (2023).
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Namespace**: All declarations live inside `namespace Papers.arxiv_2307_00596`.
- **Formalized analytical scope**: All mathematical definitions, lemmas, propositions, remarks, and
  dynamical identities in Sections 1, 2.1, 2.2, 2.3, and 3A–3D of `arXiv:2307.00596v1` are
  formalized on canonical real-analytic, calculus, normed-space, and symplectic-geometry types.
- **Numerical experiments outside scope**: Section 3's numerical ODE integrations and figures
  (Figures 1–7: potential plots, Poincaré sections of the three-particle ring at `E = 1` and
  `E = 100`, and empirical finite-time Lyapunov curves for `N = 1024` averaged over 24 random
  initial data at `\varepsilon = 0.1`) are not reproduced in Lean; all analytical formulas, exact
  rational evaluations, conserved quantities, canonical reductions, and asymptotic decay bounds
  underlying Section 3A–3D are proved.

## Section-to-Module Mapping

| Paper section (`arXiv:2307.00596v1`) | Lean module(s) | Main results |
|:--- |:--- |:--- |
| Section 1 | `TodaCharacterization.lean`, `MieLennardJones.lean` | Toda potential `todaPotential`, FPU polynomial `fpuQuarticPotential`, order-3 contact and sharp `O(\xi^6)` remainder (`fpuQuarticPotential_sub_toda_isBigO`), and MLJ pair potential `mljPotential` |
| Section 2.1 (, Lemma & Remark) | `Defs.lean`, `PotentialNormalForm.lean`, `TodaCharacterization.lean` | Generic-minimum potentials `IsGenericMinimumAt`, positive-scale affine group `AffinePotentialTransform`, `\lambda`-normal form `lambdaNormalForm`, invariant sequence `potentialInvariantCoeff`, local-equivalence classification (`isLocalAffinePotentialEquiv_iff_forall_potentialInvariantCoeff_eq`), and Dubrovin's ODE characterization (`dubrovinInvariant_eq_one_iff_exp_add_affine`, `eqOn_todaPotential_of_dubrovinInvariant`) |
| Section 2.2 Proposition | `MieLennardJones.lean`, `HardCoreConvergence.lean` | MLJ potentials `mljPotential` and `mljReducedPotential`, strict global well minimum (`neg_le_mljPotential`, `mljPotential_eq_neg_iff`), closed forms for `k_{nm, j}` and `V_{nm}`, `k_{nm, j} = 1 + O(1 / n)` (`potentialInvariantCoeff_mljPotential_sub_one_isBigO`), and uniform `V_{nm} = \mathcal{T} + O(1 / n)` on bounded sets (`exists_mljNormalForm_sub_todaPotential_le`, `sSup_abs_lambdaNormalForm_mljPotential_sub_todaPotential_isBigO`, `tendstoUniformlyOn_mljNormalForm_todaPotential`) |
| Section 2.2 Remarks (tails & constant ratio `m / n = \delta`) | `GeneralizedTail.lean`, `ConstantRatioLimit.lean` | Generalized attractive tails `generalizedMljPotential` (`eventually_isGenericMinimumAt_generalizedMljPotential`, `sSup_abs_lambdaNormalForm_generalizedMljPotential_sub_todaPotential_isBigO`), constant-ratio limit `mljConstantRatioLimit` (`tendstoUniformlyOn_mljRealReduced_constRatio`, `tendstoUniformlyOn_mljNormalForm_constRatio`), Morse specialization `morseNormalForm` (`mljConstantRatioLimit_one_half`, `tendstoUniformlyOn_mljNormalForm_two_mul_morseNormalForm`), and `\delta \to 0^+` Toda recovery (`tendsto_mljConstantRatioLimit_nhdsWithin_zero`) |
| Section 2.3 | `SymplecticValence.lean`, `FixedEndsChain.lean`, `MLJChain.lean` | Canonical transformations with valence `IsCanonicalWithValence`, two-step fixed-ends chain normalization, collision-free Hamilton's equations equivalence (`hasDerivAt_mljChainNormalization_iff`), uniform `O(1 / n)` Toda chain approximation (`mlj_chain_canonical_toda_approximation`, `generalizedMlj_chain_canonical_toda_approximation`), and concrete `12`–`6` witness (`mlj_twelve_six_chain_intended_domain_witness`) |
| Section 3A & 3B (coefficients & `\mathcal{T}_j`) | `TodaCharacterization.lean`, `HardCoreConvergence.lean` | Exact `\Delta_4 = (2 - n m) / (n + m + 3)^2` and rational/decimal bounds for `n = 12, 24, 48` at `m = 6`, exact `\Delta_5 = -403 / 1323` for `12`–`6`, MLJ vs. FPU comparisons, and contact order plus uniform convergence of `todaTrunc` |
| Section 3C (three-particle ring) | `ThreeParticleRing.lean` | Three-particle periodic ring `threeParticleRingHamiltonian`, total-momentum conservation, Hénon's conserved third integral `henonTodaThirdIntegral` (`henonTodaThirdIntegral_conserved_todaPotential`), and Ford–Stoddard–Turner Jacobi reduction of `\mathcal{T}_3` to `6 * henonHeilesHamiltonian` (`threeParticleRingHamiltonian_todaTrunc_three_henonHeilesToRing3`, `hasDerivAt_henonHeilesToRing3_todaTrunc_three_iff`) |
| Section 3D (Lyapunov indicators) | `SymplecticValence.lean` | Finite-time indicator `finiteTimeLyapunov`, cocycle additivity (`finiteTimeLyapunov_add_mul`), sample average `sampleAvgFiniteTimeLyapunov`, asymptotic Lyapunov exponent `HasLyapunovExponent`, and `O(\log t / t)` decay under polynomial tangent growth (`finiteTimeLyapunov_isBigO_log_div_of_polynomial_growth`, `hasLyapunovExponent_zero_of_polynomial_growth`) |

## Entry Point and Notes

- Umbrella import: `Papers.arxiv_2307_00596` (`Papers/arxiv_2307_00596/`).
- Minor formula and numerical evaluation discrepancies in `arXiv:2307.00596v1` are recorded in
  `## Formalization Notes`.
