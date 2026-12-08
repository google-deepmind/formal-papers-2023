# Entropy-Aware Non-Oscillatory High-Order Finite Volume Methods Using the Dafermos Entropy Rate Criterion (`arXiv:2302.08971v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Simon-Christian Klein and Thomas Sonar, *Entropy-aware non-oscillatory high-order finite volume methods using the Dafermos entropy rate criterion* (`arXiv:2302.08971v1`), built under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on top of `PaperLib.NumericalAnalysis.OptimalRecovery`.

## Formalization Notes

### Formalization notes: `arXiv:2302.08971v1`

Source: Simon-Christian Klein and Thomas Sonar, *Entropy-aware non-oscillatory high-order finite volume methods using the Dafermos entropy rate criterion* (`arXiv:2302.08971v1`, `Dafermos.tex`).

### 1. Viscosity Upper Bound in Lemma 3 (`lem:viscbound`, `3b_fluxes.tex`, lines 233–271)

- **Source location**: `3b_fluxes.tex`, Lemma 3 (labeled `lem:viscbound` in the source), lines 233–271 of `arXiv:2302.08971v1`.
- **Note**: The published statement asserts that under
  $\mathcal{S}(u) \le C_1 \mathrm{TV}_S(\mathcal{I}u)$,
  $\min_{l \in S} \sigma_l > C_2$,
  $C_3 \|u_l - u_r\| \le \|U'(u_l) - U'(u_r)\| \le C_4 \|u_l - u_r\|$, and
  $\sup_u \|f'(u)\| \le C_5$ with scaling constant $A$, the redistributed viscosity satisfies
  \[
    \bigl(\sigma \overgroup{*} \mu\bigr)_{k + 1/2} \le A C_1 C_2^{-1} C_3^{-2} C_4 C_5.
  \]
  In the proof (`3b_fluxes.tex`, line 264), the discrete $\ell^2$ sum over the stencil $S$ of width $2p + 1$ is equated with the squared $\ell^1$ total variation $(\mathrm{TV}_S \mathcal{I}u)^2$:
  \[
    \sum_{l \in S} \|u_{l+1} - u_l\|^2 = (\mathrm{TV}_S \mathcal{I}u)^2.
  \]
  When $p \ge 1$ (so $|S| = 2p + 1 \ge 3$) and multiple interfaces on $S$ have nonzero jumps, $\sum_{l \in S} a_l^2$ is strictly smaller than $(\sum_{l \in S} a_l)^2$. In fact, maximizing $a_0 \sum_{l = -p}^p a_l / \sum_{l = -p}^p a_l^2$ over $a_l \ge 0$ shows the exact optimal ratio across a $(2p + 1)$-edge window is $(1 + \sqrt{2p + 1}) / 2 > 1$.
- **Compiling counterexample**: [`Papers.arxiv_2302_08971.lemma_viscbound_counterexample`](Papers/arxiv_2302_08971/ViscosityDistributor.lean) instantiates the periodic $6$-cell scalar conservation law $f(u) = u$ with strictly convex entropy $U(u) = \frac{1}{2} u^2$ on $\mathbb{Z}/6\mathbb{Z}$, stencil half-width $p = 1$, $A = 1$, uniform normalized kernel $\sigma_{-1} = \sigma_0 = \sigma_1 = 1/3$, $C_2 = 8/25 < 1/3$, $C_1 = C_3 = C_4 = C_5 = 1$, $\mathcal{S}(m) = \mathrm{TV}_{S_m}(u)$, and cell averages $(0, 1, 3, 4, 6, 7)$. Every hypothesis of Lemma 3 holds, while at interface $2 \in \mathbb{Z}/6\mathbb{Z}$ the redistributed viscosity evaluates to $29/9 \approx 3.222 > 25/8 = 3.125 = A C_1 C_2^{-1} C_3^{-2} C_4 C_5$.
- **Sharp amended statement**: [`Papers.arxiv_2302_08971.lemma_viscbound_sharp_repair`](Papers/arxiv_2302_08971/ViscosityDistributor.lean) proves the sharp bound for every $p \in \mathbb{N}$:
  \[
    \bigl(\sigma \overgroup{*} \mu\bigr)_{i} \le \frac{1 + \sqrt{2p + 1}}{2} \cdot A C_1 C_2^{-1} C_3^{-2} C_4 C_5.
  \]
  (At $p = 0$, $(1 + \sqrt{1}) / 2 = 1$, recovering the unadjusted constant; sharpness of the ratio $(1 + \sqrt{2p + 1}) / 2$ for every $p \in \mathbb{N}$ is verified in [`Papers.arxiv_2302_08971.cauchy_schwarz_stencil_sq_ratio_sharp`](Papers/arxiv_2302_08971/ViscosityDistributor.lean).)

## Source & Attribution

- **Title**: Entropy-aware non-oscillatory high-order finite volume methods using the Dafermos entropy rate criterion
- **Authors**: Simon-Christian Klein, Thomas Sonar
- **Copyright**: Copyright © 2023 the authors (retained under the source license)
- **Source**: [https://arxiv.org/abs/2302.08971](https://arxiv.org/abs/2302.08971) (`arXiv:2302.08971v1`, submitted 2023-02-17)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source preprint and adapted material are provided as-is without warranties of any kind (see Section 5 of CC BY 4.0 at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2302_08971/`, `Papers/arxiv-2302.08971/*.lean`, and `README.md`) is an AI-generated adaptation translating the mathematical definitions, theorems, and proofs of `arXiv:2302.08971v1` into Lean 4. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all compiled mathematical sections of `Dafermos.tex` (`0_abstract.tex`, `1_intro.tex`, `2_prelim.tex`, `3_overview.tex`, `3a_reconstruction.tex`, `3b_fluxes.tex`, `5_tests.tex`, `6_conclusion.tex`):

- **Uncompiled draft material excluded**: `4_systems.tex` (not `\input`ed in `Dafermos.tex`) and the `\begin{comment}...\end{comment}` figure block in `5_tests.tex` lines 62–81 are uncompiled and excluded.
- **Numerical experiment plots**: The analytical test setup of Section 5 (Burgers' flux/entropy, initial data $u_1, u_2, u_3$, breaking time $1/\pi$, rarefaction fan, Banach fixed-point existence, uniqueness, differentiability, and PDE verification of the implicit characteristic solution for $u_3$, and the 11-point Hann window weights with $A = 5$) is formalized rigorously; floating-point Dormand–Prince (DP8) simulation plots (`5_tests.tex` figures) are empirical solver artifacts outside the formal theorem scope.
- **Statement discrepancies**: One bound in Lemma 3 (`3b_fluxes.tex`, labeled `lem:viscbound` in the source) omits a $(1 + \sqrt{2p + 1}) / 2$ stencil-width factor; a compiling $\mathbb{Z}/6\mathbb{Z}$ counterexample, the sharp amended theorem, and sharpness attainment for every $p \in \mathbb{N}$ are formalized and documented in [Formalization Notes](#formalization-notes).

## Section-to-Module Mapping

| Paper section (`Dafermos.tex`) | Lean module | Key formalized results |
|:--- |:--- |:--- |
| §2 (`2_prelim.tex`) | `Papers/arxiv-2302.08971/Preliminaries.lean` | `IsHyperbolicConservationLawSol`, `IsStrictlyHyperbolic`, `IsEntropyPair`, `smooth_entropy_equality`, `viscous_entropy_inequality_scalar`, `SatisfiesWeakEntropyIneq`, `burgersVec_isEntropyPair_and_strictlyHyperbolic`, `linearAdvection_conservationLaw_witness`, `integral_conservation_law`, `fv_update_of_integral_conservation_law`, `semi_discrete_fv_hasDerivAt`, `polyReconstruction`, `fvCellAverage_polyReconstruction`, `polyReconstruction_const`, `polyReconstruction_unique`, `polyReconstruction_add`, `polyReconstruction_smul`, `fvInfoOp`, `l2EntropySublevel_isAdmissible`, `optimal_recovery_error_eq_infoRadius`, `optimal_recovery_error_eq_infoRadius_of_isOptimal`, `hasDerivAt_totalFVEntropy`, `totalFVEntropy_deriv_isolate_interface`, `scalar_dafermos_godunov_min_iff`, `scalar_dafermos_godunov_max_iff` |
| §3 (`3_overview.tex`) | `Papers/arxiv-2302.08971/Fluxes.lean` | `IsDafermosFluxMinimizer`, `IsDafermosConservedMinimizer`, `dafermosConserved_iff_dafermosFlux`, `exists_dafermosConservedMinimizer_of_isCompact`, `localInfoEDiam`, `localInfoERadius`, `localInfoERadius_le_infoERadius`, `localInfoEDiam_le_two_mul_localInfoERadius`, `modifiedLaxFriedrichsFlux`, `mlfAdmissibleFluxSet`, `isDafermosFluxMinimizer_modifiedLaxFriedrichsFlux`, `scalar_modifiedLaxFriedrichsFlux_quadratic`, `scalar_modifiedLaxFriedrichsFlux_monotone`, `lemma_mlf_more_dissipative_than_dafermos`, `lemma_mlf_more_dissipative_than_dafermos_of_isCompact_convex`, `mlf_burgers_witness_not_mem_image`, `remark_llf_comparison` |
| §3a (`3a_reconstruction.tex`) | `Papers/arxiv-2302.08971/Reconstruction.lean` | `classicalMidpoint`, `classicalJumpRadius`, `weightedMean`, `unweightedMean`, `varianceRadius`, `varianceRadius_eq_zero_iff`, `varianceRadius_unweighted_le_chebyshevRadius`, `boundingSphereCenter`, `boundingSphereRadius`, `boundingSphereCenter_unique`, `boundingSphereCenter_mem_convexHull`, `boundingSphereRadius_eq_zero_iff`, `boundingSphereRadius_le_infoRadius`, `surfaceDiscardStep`, `surfaceDiscardIter`, `chebyshevRadius_surfaceDiscardStep_le`, `card_surfaceDiscardIter`, `surfaceDiscard_outlier_witness` |
| §3b (`3b_fluxes.tex`) | `Papers/arxiv-2302.08971/ViscosityDistributor.lean` | `burgersDafermosOptimizer`, `burgersDafermosOptimizer_isMinimizer`, `viscositySplit`, `mlfViscosity`, `unbounded_mlfViscosity_counterexample`, `redistributedViscosity`, `lemma_viscosity_distributor_entropy_monotone`, `lemma_viscosity_distributor_totalFVEntropy_le`, `lemma_viscbound_counterexample`, `lemma_viscbound_sharp_repair`, `cauchy_schwarz_stencil_sq_ratio_sharp`, `linear_const_exact_tv_bound`, `linear_const_exact_tv_bound_poly_witness`, `single_spike_redistributed_viscosity_eq`, `single_spike_redistributed_viscosity_witness` |
| §5 (`5_tests.tex`) | `Papers/arxiv-2302.08971/BurgersTests.lean` | `burgersIC1`, `burgersIC1_characteristic_breaking_time`, `burgersIC2`, `burgersRarefactionFan`, `continuousOn_burgersRarefactionFan`, `burgersRarefactionFan_sol`, `burgersIC3`, `burgersCharSol3`, `burgersCharSol3_fixedPoint`, `burgersCharSol3_unique`, `burgersCharSol3_hasDerivAt_x`, `burgersCharSol3_hasDerivWithinAt_t`, `burgersCharSol3_hasDeriv_pde`, `burgersCharSol3_satisfies_pde`, `hannWindow`, `hannWindow_symm`, `hannWindow_zero`, `hannWindow_pos_interior`, `hannWindow_sum`, `hannWindow_inv_zero` |
| Umbrella | `Papers/arxiv_2302_08971/` | Re-exports all five section modules above |
| Reusable optimal recovery | `PaperLib/NumericalAnalysis/OptimalRecovery/ChebyshevCenter.lean`, `PaperLib/NumericalAnalysis/OptimalRecovery/InformationRadius.lean` | `ChebyshevCenter` and `InformationRadius` (Golomb–Weinberger duality, Micchelli–Rivlin kernel radius, Garkavi uniqueness, compact Chebyshev centers, `C([a, b], ℝ)` Banach instances) |
