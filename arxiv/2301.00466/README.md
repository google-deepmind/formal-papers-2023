# Formalization of `arXiv:2301.00466v1` — *A Gathering of Barbalat's Lemmas and Their (Unsung) Cousins*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 (`v4.36.0`, `module` system) formalization of every definition,
lemma, and mathematical remark in Zhiyong Sun, *A gathering of Barbalat's lemmas and their (unsung)
cousins* (`arXiv:2301.00466v1`), proved unconditionally under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with zero `megatheorem` or open-conjecture assumptions. All
declarations live strictly inside `namespace Papers.arxiv_2301_00466`.

## Formalization Notes

None. See `## Formalization Notes`.

## Source & Attribution

- **Title**: *A gathering of Barbalat's lemmas and their (unsung) cousins*
- **Author**: Zhiyong Sun (Control Systems Group, Department of Electrical Engineering, Eindhoven University of Technology)
- **Copyright**: Copyright © 2023 Zhiyong Sun, retained under the license below.
- **Source**: [https://arxiv.org/abs/2301.00466](https://arxiv.org/abs/2301.00466) (formalized version: `arXiv:2301.00466v1`, `Barbalat_lemmas.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: Pursuant to Section 5 of `CC BY 4.0`, the original preprint is provided without warranties of any kind (see [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode), Section 5).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2301_00466/` and `Papers/arxiv_2301_00466/*.lean`) and companion documentation (`README.md`) constitute an AI-generated formalization adapted from `arXiv:2301.00466v1`, translating its informal mathematical definitions, statements, remarks, and proofs into machine-checked Lean 4. No endorsement by or affiliation with the original author is implied.

## Scope & Foundations

- **Package modules**: [`Papers/arxiv_2301_00466/`](Papers/arxiv_2301_00466/) (`namespace Papers.arxiv_2301_00466`)
- **Coverage**: All five sections (Section 1 definitions, norms, and Footnote 1 vector-norm invariance; Sections 2–4 Lemmas 1–7 and Remarks 1–3; Section 5 Lemmas 8–9 and Remark 4) are formalized in full for scalar functions (`ℝ → ℝ`), Euclidean vector signals (`ℝ → EuclideanSpace ℝ (Fin n)`), and general real normed/Banach spaces, accompanied by non-degenerate intended-domain witnesses and hypothesis-sharpness counterexamples.
- **Reused upstream modules**: `Mathlib` (`MeasureTheory.MemLp`, `MeasureTheory.IntegrableOn`, `MeasureTheory.LocallyIntegrableOn`, `UniformContinuousOn`, `DifferentiableOn`, `EuclideanSpace`) and `PaperLib` (`PaperLib.Analysis.ODE.BarbalatSplit`, `PaperLib.Analysis.ODE.LyapunovComparison`).

## Mathematical Highlights

All symbols below are in `namespace Papers.arxiv_2301_00466`.

1. **Half-Line $L^p$ / $L^\infty$ Spaces, Vector-Norm Equivalence & Universal $L^p$ Engine ([`Defs.lean`](Papers/arxiv_2301_00466/Defs.lean), [`HalfLineLp.lean`](Papers/arxiv_2301_00466/HalfLineLp.lean))**:
   - Defines Section 1's half-line $p$-norm `halfLineLpNorm` and pointwise supremum norm `halfLineSupNorm` (`IsBoundedOnHalfLine`) on `[0, ∞)`, and connects them to `MeasureTheory.MemLp` and `MeasureTheory.eLpNorm`, proving exact norm agreement for all $p \in (0, \infty)$ and, for continuous signals, at $p = \infty$.
   - Formalizes Footnote 1 (`memLp_Ici_euclideanSpace_iff_pi`, `memLp_Ici_iff_of_finiteDimensional`, `isBoundedOnHalfLine_iff_of_finiteDimensional`), proving that $L^p_n([0, \infty))$ membership for $p \in (0, \infty]$ is invariant across all vector-space norms on $\mathbb{R}^n$ and finite-dimensional real vector spaces.
   - Proves automatic `AEStronglyMeasurable` measurability of half-line derivatives (`aestronglyMeasurable_deriv_of_hasDerivWithinAt_Ici`, `aestronglyMeasurable_derivWithin_Ici`) without extra measurability assumptions, direct limit vanishing for convergent $L^p$ signals (`tendsto_zero_of_tendsto_of_memLp`), the universal $L^p$ ($0 < p < \infty$) + uniform continuity vanishing and $L^\infty$-boundedness theorem (`bddAbove_and_memLp_top_and_tendsto_zero_of_memLp_of_uniformContinuousOn`), and half-line $L^p \cap L^\infty \subseteq L^r$ interpolation (`memLp_of_ge_of_memLp_of_memLp_top`).
2. **Derivative-$L^q$ Uniform Continuity & Farkas--Wegner Theorem ([`FarkasWegner.lean`](Papers/arxiv_2301_00466/FarkasWegner.lean))**:
   - Establishes the bounded-derivative uniform-continuity criterion, the quantitative $(1 - 1/q)$-Hölder continuity bound for $\dot{f} \in L^q([0, \infty))$ ($1 < q < \infty$), and unified uniform continuity for all $q \in [1, \infty]$.
   - Proves Farkas and Wegner's Lemma 7 ($p \in [1, \infty)$, $q \in (1, \infty]$) and all Remark 3 extensions: Euclidean $\mathbb{R}^n$ and Banach-space versions, convergence of $f(t)$ to $f(0) + \int_0^\infty \dot{f}(s)\,ds$ when $\dot{f} \in L^1([0, \infty))$, the direct $q = 1$ deduction `tendsto_zero_of_hasDerivWithinAt_of_integrableOn_of_memLp`, the endpoint $q = 1$ ($q \in [1, \infty]$), the unified $p \in (0, \infty)$, $q \in [1, \infty]$ theorem, and the sub-$L^2$ algebraic decay witness `farkas_wegner_sub_l2_algebraic_witness`.
3. **Classical Barbalat's Lemma & Derivative Cousins ([`DerivativeVariants.lean`](Papers/arxiv_2301_00466/DerivativeVariants.lean))**:
   - Proves Khalil's conditional-integral Barbalat lemma (Lemma 1) with its oscillatory non-$L^1$ witness (`lemma1_oscillatory_non_integrable_witness`), the $L^1$/$L^\infty$ variation (Lemma 2), Tao's $L^2$/$L^\infty$ lemma and Remark 1 $L^p \cap L^\infty$ ($p \ge 2$) interpolation plus $(1 + t)^{-1}$ sharpness (`exists_memLp_two_bdd_deriv_not_integrableOn`), Desoer--Vidyasagar's $H^1([0, \infty))$ lemma (Lemma 4), Krstić--Kokotović--Kanellakopoulos's $L^p \cap L^\infty$ corollary via its genuine even-power inner-product reduction (Lemma 5), and Tao's $0 < p < \infty$ lemma (Lemma 6).
4. **Nonlinear Function-Composition Variants & Witnesses ([`CompositionVariants.lean`](Papers/arxiv_2301_00466/CompositionVariants.lean), [`CompositionWitnesses.lean`](Papers/arxiv_2301_00466/CompositionWitnesses.lean))**:
   - Formalizes Teel's comparison-function lemma (Lemma 8, both in unpacked-hypothesis form via Heine--Cantor truncation and via `IsHalfLineComparison`) together with Remark 4's vector-valued extension (`α(‖f(t)‖) ∈ L^1`) and the non-strictly-increasing comparison witness `lemma8_non_strictly_increasing_witness`.
   - Formalizes Hou, Duan, and Guo's positive-definite composition lemma (Lemma 9) on closed balls `{z ∈ ℝ^n : ‖z‖ ≤ r}`, on `{z ∈ ℝ^n : ‖z‖ ≤ ‖f‖_∞}` for `f ∈ L^∞_n`, and for globally positive-definite maps on `ℝ^n` and proper normed spaces, alongside Remark 4's $L^p$ ($0 < p < \infty$) relaxations.
   - Exhibits a 2D non-monotone positive-definite rotating-spiral witness in `EuclideanSpace ℝ (Fin 2)` outside $L^1_2 \cup L^2_2$ (`lemma9_rotating_spiral_witness_fin2`) and proves sharpness of both `f ∈ L^∞_n` in Lemma 9 (`not_tendsto_zero_of_posDef_comp_integrableOn_without_bounded_fin2`) and monotonicity of `α` in Lemma 8 (`not_tendsto_zero_of_not_monotoneOn_comp_integrableOn_real`).

## Source-to-Lean Correspondence

All declaration names below are prefixed by `Papers.arxiv_2301_00466.`.

| Source Item (`Barbalat_lemmas.tex`, `arXiv:2301.00466v1`) | Module | Key Declarations |
|:--- |:--- |:--- |
| Sec. 1, $L^p$ / $L^\infty$ definitions & norms (lines 130–133) | [`Defs.lean`](Papers/arxiv_2301_00466/Defs.lean), [`HalfLineLp.lean`](Papers/arxiv_2301_00466/HalfLineLp.lean) | `halfLineLpNorm`, `IsBoundedOnHalfLine`, `halfLineSupNorm`, `memLp_Ici_iff_integrableOn_rpow_of_locallyIntegrableOn`, `toReal_eLpNorm_Ici_eq_halfLineLpNorm`, `isBoundedOnHalfLine_iff_memLp_top_of_continuousOn`, `toReal_eLpNorm_top_Ici_eq_halfLineSupNorm_of_continuousOn` |
| Sec. 1, Footnote 1 vector-norm equivalence (line 133) | [`HalfLineLp.lean`](Papers/arxiv_2301_00466/HalfLineLp.lean) | `memLp_Ici_comp_continuousLinearEquiv_iff`, `memLp_Ici_euclideanSpace_iff_pi`, `isBoundedOnHalfLine_euclideanSpace_iff_pi`, `memLp_Ici_iff_of_finiteDimensional`, `isBoundedOnHalfLine_iff_of_finiteDimensional` |
| Sec. 2, Lemma 1 (Khalil, lines 137–140) | [`DerivativeVariants.lean`](Papers/arxiv_2301_00466/DerivativeVariants.lean) | `tendsto_zero_of_uniformContinuousOn_of_exists_tendsto_integral_real`, `tendsto_zero_of_uniformContinuousOn_of_exists_tendsto_integral_euclidean`, `tendsto_zero_of_uniformContinuousOn_of_tendsto_integral`, `lemma1_oscillatory_non_integrable_witness` |
| Sec. 2, Bounded $\dot{f} \implies$ UC & Lemma 2 (lines 142–146) | [`FarkasWegner.lean`](Papers/arxiv_2301_00466/FarkasWegner.lean), [`DerivativeVariants.lean`](Papers/arxiv_2301_00466/DerivativeVariants.lean) | `uniformContinuousOn_Ici_of_differentiableOn_isBoundedOnHalfLine_derivWithin`, `uniformContinuousOn_Ici_of_hasDerivWithinAt_memLp_top`, `tendsto_zero_of_integrableOn_of_bdd_derivWithin_real`, `tendsto_zero_of_integrableOn_of_hasDerivWithinAt_memLp_top` |
| Sec. 3, Lemma 3 & Remark 1 (Tao 1997, lines 151–161) | [`DerivativeVariants.lean`](Papers/arxiv_2301_00466/DerivativeVariants.lean) | `tendsto_zero_of_memLp_two_of_bdd_derivWithin_real`, `tendsto_zero_of_memLp_two_of_hasDerivWithinAt_memLp_top`, `tendsto_zero_of_memLp_two_of_uniformContinuousOn`, `isBoundedOnHalfLine_and_memLp_of_ge_two_of_memLp_two_of_uniformContinuousOn`, `isBoundedOnHalfLine_and_memLp_of_memLp_two_of_hasDerivWithinAt`, `exists_memLp_two_bdd_deriv_not_integrableOn` |
| Sec. 3, Lemma 4 (Desoer & Vidyasagar, lines 164–167) | [`DerivativeVariants.lean`](Papers/arxiv_2301_00466/DerivativeVariants.lean) | `isBoundedOnHalfLine_and_tendsto_zero_of_differentiableOn_of_memLp_two_real`, `isBoundedOnHalfLine_and_tendsto_zero_of_memLp_two_euclidean`, `isBoundedOnHalfLine_and_tendsto_zero_of_hasDerivWithinAt_memLp_two` |
| Sec. 3, Lemma 5 (Krstić et al., lines 170–172) | [`DerivativeVariants.lean`](Papers/arxiv_2301_00466/DerivativeVariants.lean) | `tendsto_zero_of_isBoundedOnHalfLine_of_memLp_ge_one_real`, `tendsto_zero_of_isBoundedOnHalfLine_of_memLp_ge_one_euclidean` |
| Sec. 3, Lemma 6 & Remark 2 (lines 176–183) | [`DerivativeVariants.lean`](Papers/arxiv_2301_00466/DerivativeVariants.lean) | `tendsto_zero_of_memLp_pos_of_bdd_derivWithin_real`, `tendsto_zero_of_memLp_pos_of_bdd_derivWithin_euclidean`, `tendsto_zero_of_memLp_pos_of_hasDerivWithinAt_memLp_top` |
| Sec. 4, Lemma 7 & Remark 3 (lines 187–200) | [`FarkasWegner.lean`](Papers/arxiv_2301_00466/FarkasWegner.lean), [`HalfLineLp.lean`](Papers/arxiv_2301_00466/HalfLineLp.lean) | `norm_sub_le_eLpNorm_mul_rpow_of_hasDerivWithinAt`, `uniformContinuousOn_Ici_of_hasDerivWithinAt_memLp`, `bdd_and_uc_and_tendsto_zero_of_differentiableOn_real`, `bdd_and_uc_and_tendsto_zero_of_differentiableOn_euclidean`, `bdd_and_uc_and_tendsto_zero_of_memLp_of_hasDerivWithinAt`, `tendsto_add_setIntegral_of_hasDerivWithinAt_of_integrableOn`, `exists_tendsto_of_hasDerivWithinAt_of_integrableOn`, `tendsto_zero_of_tendsto_of_memLp`, `tendsto_zero_of_hasDerivWithinAt_of_integrableOn_of_memLp`, `bdd_and_uc_and_tendsto_zero_of_memLp_of_hasDerivWithinAt_ge_one`, `bdd_and_uc_and_tendsto_zero_of_memLp_pos_of_hasDerivWithinAt_ge_one`, `farkas_wegner_sub_l2_algebraic_witness` |
| Sec. 5, Lemma 8 (, lines 203–205) | [`CompositionVariants.lean`](Papers/arxiv_2301_00466/CompositionVariants.lean), [`CompositionWitnesses.lean`](Papers/arxiv_2301_00466/CompositionWitnesses.lean) | `IsHalfLineComparison`, `tendsto_zero_of_continuousOn_monotoneOn_comp_integrableOn_real`, `tendsto_zero_of_isHalfLineComparison_comp_integrableOn_real`, `lemma8_non_strictly_increasing_witness`, `not_tendsto_zero_of_not_monotoneOn_comp_integrableOn_real` |
| Sec. 5, Lemma 9 (Hou, Duan & Guo, lines 208–210) | [`CompositionVariants.lean`](Papers/arxiv_2301_00466/CompositionVariants.lean), [`CompositionWitnesses.lean`](Papers/arxiv_2301_00466/CompositionWitnesses.lean) | `IsPositiveDefiniteOn`, `IsPositiveDefinite`, `tendsto_zero_of_posDef_closedBall_comp_integrableOn_euclidean`, `tendsto_zero_of_isPositiveDefiniteOn_closedBall_supNorm_euclidean`, `tendsto_zero_of_isPositiveDefinite_of_isBoundedOnHalfLine_euclidean`, `tendsto_zero_of_isPositiveDefinite_of_memLp_top_comp_integrableOn_euclidean`, `tendsto_zero_of_isPositiveDefiniteOn_closedBall_comp_integrableOn`, `lemma9_rotating_spiral_witness_fin2`, `not_tendsto_zero_of_posDef_comp_integrableOn_without_bounded_fin2` |
| Sec. 5, Remark 4 vector & $L^p$ extensions (lines 211–218) | [`CompositionVariants.lean`](Papers/arxiv_2301_00466/CompositionVariants.lean) | `tendsto_zero_of_isHalfLineComparison_norm_comp_integrableOn_euclidean`, `tendsto_zero_of_isHalfLineComparison_norm_comp_integrableOn`, `tendsto_zero_of_isHalfLineComparison_norm_comp_memLp`, `tendsto_zero_of_isHalfLineComparison_comp_memLp_real`, `tendsto_zero_of_isPositiveDefiniteOn_closedBall_comp_memLp_euclidean`, `tendsto_zero_of_isPositiveDefiniteOn_closedBall_comp_memLp`, `tendsto_zero_of_isPositiveDefinite_of_isBoundedOnHalfLine_comp_memLp_euclidean` |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2301_00466'
```
