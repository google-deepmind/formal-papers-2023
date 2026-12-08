# Stochastic Evolution Equations with Wick-Analytic Nonlinearities (`arXiv:2303.07348`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Tijana Levajković, Stevan Pilipović, Dora Seleši, and Milica Žigić, *Stochastic evolution equations with Wick-analytic nonlinearities* (`arXiv:2303.07348`, DOI: `10.1080/17442508.2024.2347844`), built on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers.

## Source & Attribution

- **Title**: *Stochastic evolution equations with Wick-analytic nonlinearities*
- **Author(s)**: Tijana Levajkovic, Stevan Pilipovic, Dora Selesi, Milica Zigic
- **Copyright**: Copyright © 2023 Tijana Levajkovic, Stevan Pilipovic, Dora Selesi, Milica Zigic (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.07348 (`arXiv:2303.07348v2`); DOI: https://doi.org/10.1080/17442508.2024.2347844; Published (math.PR, DOI 10.1080/17442508.2024.2347844)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

During formalization of `main.tex`, several minor localized inequalities, index/coefficient conventions, and application formulas were clarified, counterexample-witnessed, and repaired without affecting the main existence and uniqueness theory (Theorem 2.1):

1. **Majorant factorial bound at `k = 0` (Subsection 1.3, `AnalyticFn.lean`)**: For `k = 0`, `C^0 * 0! = 1`, whereas `majorantDeriv a 0 0 = ‖a 0‖` can exceed `1` (witnessed by `exists_majorantDeriv_zero_gt_pow_factorial` for `a = fun n ↦ if n = 0 then 2 else 0`). The formalized Cauchy-type bound `exists_bound_majorantDeriv_div_factorial_compact` holds for all `k ≥ 1` (`|majorantDeriv a k ξ| / k! ≤ C^k`, which suffices for the Wick remainder `k ∈ [2, |α|]`), and up to a prefactor `M * k!` for all `k ≥ 0` (`exists_bound_majorantDeriv_le_mul_factorial_bounded`).
2. **Shifted power-series derivative index (Subsection 1.3, `AnalyticFn.lean`)**: Dropping the `(n + 1)` differentiation factor in a power-series index shift yields `∑' n, a (n + 1) u^n ≠ Φ'(u)` (witnessed by `tsum_shifted_ne_entireDeriv_one` for `Φ(u) = u^2` at `u = 1`, giving `0 ≠ 2`). The derivative operator `entireDeriv a 1` uses `derivCoeff a 1 n = ((n : ℝ) + 1) • a (n + 1)` (`hasAlgebraDerivAt_entireEval`).
3. **Exponential series & Fujita-type heat equation (Subsection 3.1, `main.tex:869–915`, `Applications.lean`)**:
   - Dropping the `n = 0` constant term in the exponential series (`main.tex:878`) gives `∑' n, u^(n+1)/(n+1)! = exp u - 1 ≠ exp u` (witnessed by `exp_series_drop_zero_ne` and `exp_series_drop_zero_at_zero_ne`). The formalization introduces the exact family `expLinearCoeff a b` (`entireEval_expLinearCoeff : entireEval (expLinearCoeff a b) u = a + b * exp u`).
   - For the zero-mode Fujita profile `fujitaZeroMode t x = -2 log (1 + exp (-x - t))`, `fujitaZeroMode_satisfies_pde` verifies the exact PDE `∂_t u = ∂_{xx} u + 2 - 2 exp u`, while `fujitaZeroMode_unbounded` proves `¬ BddAbove (Set.range fun x ↦ |fujitaZeroMode 0 x|)` on `ℝ` (requiring a bounded spatial domain or weighted space to fit `X = C_b` / `L^∞`).
   - The candidate two-parameter kernel `fujitaPaperPropOne t s x = exp (-2 * t * (1 + exp (-x - s))^(-2))` (`main.tex:892–898`) satisfies `fujitaPaperPropOne 1 1 0 ≠ 1` (`fujitaPaperPropOne_self_ne_one`, failing the propagator identity `S(t, t) = I`) and fails the corresponding linear PDE (`fujitaPaperPropOne_ne_pde` at `(t, x) = (1, 0)`).
4. **Logarithmic nonlinearities (Subsection 3.3, `main.tex:952–970`, `Applications.lean`)**:
   - The Taylor series `logOneAddCoeff` of `log (1 + u)` has finite radius of convergence (`not_isEntireCoeffSeq_logOneAddCoeff`) and is not entire.
   - The function `u ↦ u * log |u|` (`main.tex:964`) is not differentiable at `0` (`not_differentiableAt_mul_log_abs_zero`), placing it outside the unregularized entire-nonlinearity class of Theorem 2.1.
5. **Cosine–hyperbolic-cosine series (Subsection 3.4, `main.tex:971–986`, `Applications.lean`)**: The series `∑' n, (1 / (4n)!) * u^(4n)` evaluates to `(cos u + cosh u) / 2` (`cos_add_cosh_ne_paper_series`: equals `1 ≠ 2 = cos 0 + cosh 0` at `u = 0`). The formalization repairs the missing factor of `2` via `cosAddCoshCoeff n = if 4 ∣ n then 2 / n! else 0` (`entireEval_cosAddCoshCoeff`).

## Module Structure & Paper Mapping

Every compiled definition, lemma, theorem, corollary, remark, and application in `main.tex` is formalized in `namespace Papers.arxiv_2303_07348` and re-exported by `Papers/arxiv_2303_07348/`:

| Source Item (`main.tex`) | Module | Lean Declaration(s) |
|---|---|---|
| Multi-index combinatorics `(2ℕ)^α`, `α!`, chains | `Basic.lean` | `miUnit`, `miLen`, `miFact`, `twoN`, `orderedDecomp`, `nestedChains`, `wickConv`, `wickPow` |
| Definition 1.1 (`main.tex:140–157`): `(FS)_{r,p}`, `(FS)`, `(FS)'` | `HidaSpace.lean` | `HidaTestSpace`, `HidaDistSpace`, `InHidaTestHilbert`, `InHidaDistHilbert`, `hidaTestToL2`, `l2ToHidaDist` |
| Lemma 1.1 (`main.tex:186–188`): nuclearity of `(FS)` & `(FS)'` | `HidaSpace.lean` | `isNuclearSpace_hidaTestSpace`, `isNuclearSpace_hidaDistSpace` |
| Theorem 1.1 (`main.tex:223–225`) & Corollary 1.1 (`main.tex:262–264`) | `WickAlgebra.lean` | `InBanachHidaDist`, `wickProdDist`, `wickProdDist_inHidaDistHilbert`, `hidaDistNormSq_wickProdDist_le`, `wickPowDist`, `wickPow_inBanachHidaDist`, `wickPowDist_inHidaDistHilbert` |
| Subsec 1.1.3 & Definition 1.2 (`main.tex:272–296`) | `GenProcess.lean` | `BanachHidaDist`, `hidaTensorEquivCLM`, `hidaTensorProjectiveEquivInjective`, `InGenProcessC0`, `InGenProcessC0Union`, `InGenProcessC1`, `InGenProcessC1Union`, `continuousOn_genProcess_of_inGenProcessC0` |
| Subsec 1.3 & Definition 1.3 (`main.tex:347–360`): Banach-algebra entire functions | `AnalyticFn.lean` | `HasAlgebraDerivAt`, `IsAlgebraAnalyticAt`, `IsEntireAlgebraFn`, `IsEntireCoeffSeq`, `entireEval`, `entireDeriv`, `majorantDeriv`, `exists_bound_majorantDeriv_div_factorial_compact` |
| Wick-analytic power series & Taylor remainder | `WickProduct.lean` | `wickAnalyticCoeff`, `wickRemainder`, `wickAnalyticCoeff_eq_deriv_add_remainder`, `norm_wickRemainder_le`, `wickAnalyticCoeff_inBanachHidaDist` |
| Subsec 1.2 (`main.tex:300–343`): perturbed evolution families | `EvolutionSystem.lean` | `IsPerturbedClassicalSolution`, `IsC1PerturbedClassicalSolution`, `pertEvolOp`, `pertVariationOfConstants`, `isC1PerturbedClassicalSolution_pertVariationOfConstants`, `isPerturbedClassicalSolution_unique` |
| Definition 2.1 & Assumptions `(A1)–(A4)` (`main.tex:505–541`) | `PropagatorSystem.lean` | `AssumptionA1`, `AssumptionA2`, `AssumptionA3`, `AssumptionA4`, `IsZeroModeClassicalSol`, `IsCoordClassicalSol`, `IsAlmostClassicalSol`, `IsClassicalSol`, `propagatorCoeff` |
| Lemma 2.1 (`main.tex:546–547`) | `PropagatorSystem.lean` | `lemma_2_1_c1ClassicalSol`, `lemma_2_1_classicalSol`, `lemma_2_1_unique` |
| Lemma 2.2 (`main.tex:581–585`) | `PropagatorSystem.lean` | `lemma_2_2_card_orderedDecomp_le`, `lemma_2_2_card_nestedChains_le` |
| Theorem 2.1 (`main.tex:615–617`) & Remark 2.1 (`main.tex:856–858`) | `MainTheorem.lean` | `theorem_2_1_supNorm_bound`, `theorem_2_1_inGenProcessC0`, `theorem_2_1_exists`, `theorem_2_1_unique`, `theorem_2_1`, `exists_almostClassicalSol_of_zeroModeSol`, `equiv_almostClassicalSol_zeroModeSol` |
| Section 3 Applications (`main.tex:862–1002`, Subsecs 3.1–3.5) | `Applications.lean` | `expLinearCoeff`, `fujitaZeroMode`, `polyNonlinCoeff`, `entireEval_fisherKPP`, `entireEval_allenCahn`, `entireEval_newellWhiteheadSegel`, `logOneAddCoeff`, `cosAddCoshCoeff`, `wickConv_eq_sum_miUnit_of_support_miLen_eq_one` |
| Non-degenerate joint `(A1)–(A4)` witness on `C([0, 1], ℝ)` | `Witnesses.lean` | `WitnessAlg`, `witness_assumptionA1`–`A4`, `witness_nondegenerate`, `witness_classicalSol`, `nonvacuity_theorem_2_1` |

## Verification

Build the full package and run scope/hygiene gates:

```bash
lake build
```
