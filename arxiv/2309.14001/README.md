# Formalization of *A discrete model for layered growth* (`arXiv:2309.14001v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Davide Renzi, Sonia Marfia, Giuseppe Tomassetti, and Giuseppe Zurlo, *"A discrete model for layered growth"* (`arXiv:2309.14001v1`).

## Formalization Notes

The notes below record mathematical discrepancies identified during the formalization of Davide Renzi, Sonia Marfia, Giuseppe Tomassetti, and Giuseppe Zurlo, *"A discrete model for layered growth"* (`arXiv:2309.14001v1`, `RMTZ_EJSMA_2023_main.tex`), together with the corresponding Lean 4 counterexamples and repairs.

1. **Boundary condition in Eq. (4new) (Section 2.2, `RMTZ_EJSMA_2023_main.tex:261–270`)**:
   - *Source statement*: For a weightless stack of `n = 20` blocks with a single nonzero incompatibility `\delta_{10} = \delta`, Eq. (4new) prints `\sigma_x^i = -E \delta / 2` for `i < 10` and `E \delta / 2` for `i \ge 11`, leaving the 10th block (`i = 10` in 1-based indexing, `⟨9, _⟩` in 0-based `Fin 20` indexing) unspecified.
   - *Verification and repair*: Evaluating Eq. (3) (`weightlessStressX`) at `i = 10` (0-based `⟨9, _⟩`) gives `-E \delta / 2`, so the lower branch condition should read `i \le 10`. Formalized in [`weightless_singular_incompatibility_twenty`](Papers/arxiv_2309_14001/Equilibrium.lean).

2. **Intermediate equality in Eq. (159) (Section 3.1, `RMTZ_EJSMA_2023_main.tex:444–447`)**:
   - *Source statement*: The second equality in Eq. (159) prints `\delta_j = \mathring{\epsilon}_x^{j+1} - \epsilon_x^{j,j} = -(b_{j+1} + \nu \mathring{\sigma}_x^{j+1}) / E - \epsilon_x^{j,j}`, substituting `\mathring{\epsilon}_y^{j+1}` from Eq. (14) in place of `\mathring{\epsilon}_x^{j+1} = (\mathring{\sigma}_x^{j+1} + \nu b_{j+1}) / E`.
   - *Counterexample and repair*: Appendix B (Eqs. (309)–(312)) and Eq. (17) use the horizontal pre-strain `\mathring{\epsilon}_x^{j+1} = (\mathring{\sigma}_x^{j+1} + \nu b_{j+1}) / E`. For `j = 1`, `E = 1`, `\nu = 1/3`, `\mathring{\sigma}_x = 0`, and `b_1 = b_2 = 1`, the true fast-glue incompatibility is `0`, whereas `-(b_2 + \nu \mathring{\sigma}_x^2)/E - \epsilon_x^{1,1}` evaluates to `-4/3 ≠ 0`. Formalized in [`fastGlue_printed_159_counterexample`](Papers/arxiv_2309_14001/Accretion.lean).

3. **Missing factor `k` on `b_{k+1}` in Eq. (new) and the unnumbered recurrence in Section 5.1 (`RMTZ_EJSMA_2023_main.tex:624–627, 650–656`)**:
   - *Source statement*: Printed Eq. (new) reads `\mathring{\sigma}_x^i = \frac{1}{i-1} \sum_{k=1}^{i-1} (\nu(2 k b_k - b_k - b_{k+1}) + E k \delta_k)`, and the unnumbered recurrence at `RMTZ_EJSMA_2023_main.tex:651` reads `b_k + b_{k+1} = 2 k b_k`.
   - *Counterexample and repair*: Inverting Eq. (17) yields `\mathring{\sigma}_x^i = \frac{1}{i-1} \sum_{k=1}^{i-1} (\nu(2 k b_k - b_k - k b_{k+1}) + E k \delta_k)` (which is the formula plotted in Figure 10c), and the corresponding weight-independence condition is `b_k + k b_{k+1} = 2 k b_k`, whose unique solution is the unnumbered Gamma-function weight formula at `RMTZ_EJSMA_2023_main.tex:655` (`\tilde{b}_i = b_1 (2^{i-1} / \Gamma(i)) \prod_{k=0}^{i-2} (1/2 + k)`). For `E = 1`, `\nu = 1`, `\delta = 0`, and `b = (0, 0, 1, 0, ...)`, printed Eq. (new) yields `\mathring{\sigma}_x^3 = -1/2` (producing `\delta_2 = 1/2 ≠ 0`), whereas the corrected inverse (`fastInversePreStress`) yields `\mathring{\sigma}_x^3 = -1` (producing `\delta_2 = 0`). Moreover, for any `b_1 ≠ 0`, the Gamma-function sequence satisfies `b_2 + b_3 = (5/2) b_1 ≠ 4 b_1 = 2 \cdot 2 \cdot b_2`, violating the printed recurrence `b_k + b_{k+1} = 2 k b_k`. Formalized in [`fastGlueIncomp_eq_iff_fastInversePreStress`](Papers/arxiv_2309_14001/InverseProblem.lean), [`weightIndepSeq_satisfies_rec`](Papers/arxiv_2309_14001/InverseProblem.lean), and [`section5_1_printed_new_and_651_erratum`](Papers/arxiv_2309_14001/InverseProblem.lean).

4. **Monotonicity claim for zero-average target stresses (Section 5.2, `RMTZ_EJSMA_2023_main.tex:669`)**:
   - *Source statement*: The prose states that because `\sum_{i=1}^n \tau_x^i = 0`, `\tau_x^i` "cannot be neither constant, nor strictly increasing or decreasing on the stack," and concludes there must exist increasing zones requiring negative weights under Eq. (bslow).
   - *Counterexamples and repair*: The identically zero stress is constant with zero sum, and strictly decreasing (as well as strictly increasing) zero-sum profiles exist for every `n ≥ 2`. For `n = 2`, `\tau = (1, -1)` is strictly decreasing with zero sum and gives `b_1 = 2 / \nu > 0` for every `\nu > 0` ([`section5_2_strictly_decreasing_counterexample`](Papers/arxiv_2309_14001/InverseProblem.lean)). More generally, `\tau_x^i = (n + 1)/2 - i` is strictly decreasing with zero sum for every `n ≥ 2` and requires uniform positive weights `b_k = 1 / \nu > 0` ([`section5_2_general_decreasing_counterexample`](Papers/arxiv_2309_14001/InverseProblem.lean)). The valid conditions are that any nonzero zero-sum target must attain both strictly positive and strictly negative values ([`isTargetStress_sign_change`](Papers/arxiv_2309_14001/InverseProblem.lean)), and for `\nu > 0`, negative weights occur precisely at interfaces where `\tau_x^k < \tau_x^{k+1}` ([`slowInverseWeight_neg_iff`](Papers/arxiv_2309_14001/InverseProblem.lean)).

## Source & Attribution

- **Title**: *A discrete model for layered growth*
- **Author(s)**: Davide Renzi, Sonia Marfia, Giuseppe Tomassetti, Giuseppe Zurlo
- **Copyright**: Copyright © 2023 Davide Renzi, Sonia Marfia, Giuseppe Tomassetti, Giuseppe Zurlo (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.14001 (`arXiv:2309.14001v1`); arXiv cond-mat.soft (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, closed-form derivations, protocol comparisons, and inverse-problem results in Sections 2–5 and Appendices A–C of `RMTZ_EJSMA_2023_main.tex` are formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) using canonical `Mathlib` types (`Fin n`, `Fin (n - 1)`, `ℝ`, `Finset`, `Real.sin`, `Real.Gamma`). Non-mathematical prose, graphical plots (Figures 1–10), and a passing reference to Tresca's resistance criterion in the Introduction (which does not appear in Sections 2–6 of the source manuscript) lie outside the formalized mathematical claims.

### Index Convention

Paper 1-based block indices `i ∈ {1, ..., n}` correspond to 0-based `i : Fin n` (representing `(i : ℕ) + 1`), and paper 1-based interface indices `k ∈ {1, ..., n - 1}` correspond to `k : Fin (n - 1)`.

## Module Map

- [Papers/arxiv_2309_14001/](Papers/arxiv_2309_14001/): root export module re-exporting all four paper modules.
- [Equilibrium.lean](Papers/arxiv_2309_14001/Equilibrium.lean): Section 2 & Appendix A (`constitutiveEx`, `constitutiveEy`, `IsConstitutive`, `IsCompatible`, `IsWeightlessEquilibrium`, `virtual_work_iff_weightless_equilibrium`, `weightlessStressX`, `weightless_equilibrium_iff`, `weightless_uniform_incompatibility`, `weightless_singular_incompatibility_twenty`, `IsHeavyEquilibrium`, `heavyStressY`, `heavyStressX`, `heavy_vertical_stress_iff`, `heavy_horizontal_stress_eq`, `heavy_equilibrium_iff`, `heavy_superposition`, `heavy_stress_independent_of_top_weight`, `heavy_uniform_stress_and_strain`, `heavy_horizontal_stress_eq_zero_iff`).
- [Accretion.lean](Papers/arxiv_2309_14001/Accretion.lean): Section 3 & Appendices B–C (`preStrainX`, `preStrainY`, `preStrain_eq_constitutive`, `step_one_state`, `IsStepEquilibrium`, `isStepEquilibrium_iff`, `heavyStressX_top_eq`, `heavyStrainX_top_eq`, `fastGlueIncompRec`, `fastGlueIncomp`, `fastGlueIncompRec_eq_fastGlueIncomp`, `fastGlue_two_point_locality`, `fastGlue_stress_eq`, `IsSlowGlueStepEquilibrium`, `IsSlowGlueHistory`, `slowGlueIncomp`, `slowGlue_unique`, `slowGlue_exists`, `slowGlue_unloaded_residual`).
- [DirectExamples.lean](Papers/arxiv_2309_14001/DirectExamples.lean): Section 4 (`weightInc`, `weightUnif`, `weightDec`, equal-total-weight identities, monotonicity/concavity/non-monotonicity and midpoint/pencil decompositions for fast-glue stresses, pre- vs post-deposition stress bounds for `b_i = E`, and fast vs slow incompatibility and unloaded residual-stress comparisons).
- [InverseProblem.lean](Papers/arxiv_2309_14001/InverseProblem.lean): Section 5 (`IsTargetStress`, `targetIncomp`, `weightless_stress_eq_target_iff`, `fastInversePreStress`, `fastGlueIncomp_eq_iff_fastInversePreStress`, `sinusoidalTarget`, `sinusoidalTarget_isTargetStress`, `sinusoidalTarget_realized_by_weightless`, `sinusoidalTarget_realized_by_linear_weights`, `weightIndepSeq`, `weightIndepSeq_eq_gamma`, `slowInverseWeight`, `slowInverseWeight_iff`, and counterexamples documented in `## Formalization Notes`).
- `## Formalization Notes`: statement discrepancies identified in `arXiv:2309.14001v1` with compiling counterexamples and repairs.
