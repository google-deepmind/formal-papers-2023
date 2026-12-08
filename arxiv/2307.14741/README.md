# Optimality of Split Covariance Intersection Fusion (`arXiv:2307.14741`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of the paper *Optimality of Split Covariance Intersection Fusion* (`cros_optimality_2023.tex`). Every definition, lemma, theorem, corollary, problem equivalence, special case, and numerical example from the paper is formalized inside `namespace Papers.arxiv_2307_14741` and proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms.

## Formalization Notes

All entries below reference the compiled source `cros_optimality_2023.tex` (`arXiv:2307.14741`, local source metadata carries no separate version suffix). None of the three printed formula discrepancies affects the main theorems or corollaries of the paper.

### 1. Derivative Formula $H_{\mathrm{SCI}}'(\omega)$ (Section 4, eq. `(22b)`)

- **Source location**: `cros_optimality_2023.tex`, Section 4, line 279, eq. `(22b)`.
- **Printed statement vs. amended identity**:
  The printed formula for the first derivative of $H_{\mathrm{SCI}}(\omega) = \omega A(\omega) + \bar{\omega} B(\bar{\omega})$ writes
  $$H_{\mathrm{SCI}}'(\omega) = A(\omega) P_A A(\omega) - B(\omega) P_B B(\bar{\omega}),$$
  where $\bar{\omega} = 1 - \omega$, $A(\omega) = (P_A + \omega Q_A)^{-1}$, and $B(\omega) = (P_B + \omega Q_B)^{-1}$.
  Differentiating $\bar{\omega} B(\bar{\omega}) = (1 - \omega) (P_B + (1 - \omega) Q_B)^{-1}$ with respect to $\omega$ by the chain rule actually gives $-B(\bar{\omega}) P_B B(\bar{\omega})$ rather than $-B(\omega) P_B B(\bar{\omega})$:
  $$H_{\mathrm{SCI}}'(\omega) = A(\omega) P_A A(\omega) - B(1 - \omega) P_B B(1 - \omega).$$
  (Note that $B(\omega) P_B B(1 - \omega)$ remains symmetric when $P_B, Q_B$ are symmetric positive definite, because $(P_B + (1 - \omega) Q_B) P_B^{-1} (P_B + \omega Q_B) = P_B + Q_B + \omega(1 - \omega) Q_B P_B^{-1} Q_B$; the discrepancy is in the scalar evaluation point of the left factor. Moreover, the paper itself uses the corrected expression $B(1) P_B B(1)$ at $\omega = 0$ in the proof of Theorem 8 on line 330.)
- **Lean counterexample**: `Papers.arxiv_2307_14741.sciPrecisionDeriv_ne_printed_asym_witness` (`Papers/arxiv_2307_14741/SCICalculus.lean`), evaluated at $P_A = Q_A = P_B = Q_B = I$ on $\mathbb{R}^2$ (`Fin 2`) and $\omega = 0$, where the true derivative is $\frac{3}{4} I$ while the printed expression gives $\frac{1}{2} I$.
- **Amended formalization**: `Papers.arxiv_2307_14741.sciPrecisionDeriv` and `hasDerivAt_sciPrecision_of_det_ne_zero` (`Papers/arxiv_2307_14741/SCICalculus.lean`).

### 2. Woodbury Sign in Proof of Theorem 8, Case 1 (Section 4)

- **Source location**: `cros_optimality_2023.tex`, Section 4, Proof of Theorem 8, Case 1, lines 340–343.
- **Printed statement vs. amended identity**:
  Applying the Woodbury matrix inversion formula to $C_F^*(P_{AB}) = C_B - (C_B - P_{AB}^\intercal) R^{-1} (C_B - P_{AB})$ (eq. `(24b)`), the printed display writes a minus sign:
  $$M_F^*(P_{AB}) = B(1) - (I - B(1) P_{AB}^\intercal) R_B^{-1} (I - P_{AB} B(1)),$$
  with $B(1) = C_B^{-1}$ and $R_B = C_A - P_{AB} C_B^{-1} P_{AB}^\intercal$. Because the outer subtraction in eq. `(24b)` negates a symmetric positive-semidefinite update, the subtractive Woodbury identity produces a plus sign:
  $$M_F^*(P_{AB}) = B(1) + (I - B(1) P_{AB}^\intercal) R_B^{-1} (I - P_{AB} B(1)).$$
  (Because Case 1 chooses $P_{AB}^*$ satisfying $(I - P_{AB}^* B(1)) x = 0$, the quadratic identity $x^\intercal M_F^*(P_{AB}^*) x = x^\intercal B(1) x$ required later in the proof is unaffected by the printed sign.)
- **Lean counterexample**: `Papers.arxiv_2307_14741.case1_woodbury_printed_ne_witness` (`Papers/arxiv_2307_14741/DiscussionAndWitnesses.lean`), providing two positive-definite `Fin 2` witnesses:
  1. $P_A = Q_A = P_B = Q_B = I$ with $P_{AB} = 0 \in \mathcal{A}_{\mathrm{Split}}$, where $M_F^*(0) = I$ whereas the printed minus-sign formula evaluates to $0$.
  2. A Case 1 witness $P_A = 9I$, $Q_A = P_B = Q_B = I$, $x = (1, 0)^\intercal$ satisfying $x^\intercal H_{\mathrm{SCI}}'(0) x < 0$, and Case 1's rank-one matrix $P_{AB}^* = \mathrm{diag}(2, 0) \in \mathcal{A}_{\mathrm{Split}}$, where entry $(2, 2)$ (0-indexed `(1, 1)` on `Fin 2`) of $M_F^*(P_{AB}^*)$ is $3/5$ whereas the printed minus-sign formula yields $2/5$.
- **Amended formalization**: `Papers.arxiv_2307_14741.barShalomInfo_eq_woodbury_B` (and symmetrically `barShalomInfo_eq_woodbury_A` in `Papers/arxiv_2307_14741/BarShalom.lean`).

### 3. Weight Index in Proof of Theorem 8, Case 3 (Section 4)

- **Source location**: `cros_optimality_2023.tex`, Section 4, Proof of Theorem 8, Case 3, line 362.
- **Printed statement vs. amended identity**:
  In the second displayed identity of Case 3, the leading right-hand term for $\bar{\omega}_0^2 x^\intercal B(\bar{\omega}_0) C_F^{**} B(\bar{\omega}_0) x$ is printed as $\bar{\omega}_0 x^\intercal B(\omega_0) x$ instead of $\bar{\omega}_0 x^\intercal B(\bar{\omega}_0) x$:
  $$\bar{\omega}_0^2 x^\intercal B(\bar{\omega}_0) C_F^{**} B(\bar{\omega}_0) x = \bar{\omega}_0 x^\intercal B(\bar{\omega}_0) x - \omega_0 \bar{\omega}_0 \gamma - C.$$
  Substituting the identity $\bar{\omega}_0 B(\bar{\omega}_0) C_B = I - \omega_0 B(\bar{\omega}_0) P_B$ stated on line 370 confirms that the leading matrix is $B(\bar{\omega}_0)$.
- **Lean counterexample**: `Papers.arxiv_2307_14741.case3_printed_formula_ne_witness` (`Papers/arxiv_2307_14741/MinimalVolume.lean`), taking $P_A = 9I$, $Q_A = 12I$, $P_B = I$, $Q_B = 4I$ on $\mathbb{R}^2$ (`Fin 2`), $x = (1, 0)^\intercal \ne 0$, and $\omega_0 = 1/4 \in [0, 1]$ satisfying $x^\intercal H_{\mathrm{SCI}}'(\omega_0) x = 0$, where $(1 - \omega_0) x^\intercal B(\omega_0) x = 3/8$ while $(1 - \omega_0) x^\intercal B(1 - \omega_0) x = 3/16$.
- **Amended formalization**: `Papers.arxiv_2307_14741.minQuadForm_eq_sciPrecision_of_deriv_eq_zero` (`Papers/arxiv_2307_14741/MinimalVolume.lean`).

## Source & Attribution

- **Title**: *Optimality of Split Covariance Intersection Fusion*
- **Author(s)**: Colin Cros, Pierre-Olivier Amblard, Christophe Prieur, Jean-François Da Rocha
- **Copyright**: Copyright © 2023 Colin Cros, Pierre-Olivier Amblard, Christophe Prieur, Jean-François Da Rocha (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.14741 (`arXiv:2307.14741v1`, local metadata carries no separate version suffix); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Complete formalization of all compiled results in `cros_optimality_2023.tex` (`arXiv:2307.14741`): Sections 1–7 and Appendices A.1–A.5, including the probabilistic split-estimation model (`SplitEstimators` via `TauCeti.covMatrix`), Problem 1, Theorem 2, Corollary 3, Lemmas 4–7, Theorem 8, Theorem 9, Lemma 10, Theorem 11, Problem 12, Lemma 13, the unit-covariance uniqueness example, the Covariance Intersection (CI) and Information Filter (IF) limit cases, the Wu bounded-correlation reduction and monotonicity in $\rho$ (Figure 5), and concrete $2 \times 2$ witnesses matching Figures 1–4.
- **Discrepancies**: Three minor printed formula discrepancies in `cros_optimality_2023.tex` (eq. `(22b)` and two displayed steps inside the proof of Theorem 8) do not affect any theorem statements; they are documented with compiling Lean counterexamples and amended identities in `## Formalization Notes`.

## Module Overview

| Module | Contents |
|:--- |:--- |
| [`MatrixCalculus.lean`](Papers/arxiv_2307_14741/MatrixCalculus.lean) | Symmetric congruence in the Loewner order, split-pencil parallel sums, square roots and rank-one outer products, Woodbury identities, matrix differentiation, and second-derivative concavity/convexity criteria |
| [`Model.lean`](Papers/arxiv_2307_14741/Model.lean) | Covariance ellipsoids, fused MSE, admissible cross-covariance sets, probabilistic split estimators (`SplitEstimators`), conservativeness characterization `V(K) ⊆ E(B_F)`, CI/SCI fusion rules, Loewner-increasing costs, and Problem 1 |
| [`BarShalom.lean`](Papers/arxiv_2307_14741/BarShalom.lean) | Bar–Shalom–Campo optimality (Lemma 4), alternative covariance/Woodbury precision formulas, compactness of `admissibleSplit`, continuity of `barShalomInfo`, minimal quadratic form `minQuadForm`, and minimal volume `minimalVolume` (Lemma 5) |
| [`SCICalculus.lean`](Papers/arxiv_2307_14741/SCICalculus.lean) | First and second derivatives of `H_SCI` and `B_SCI`, `C^∞` smoothness on an open neighborhood of `[0, 1]`, strict concavity (Lemma 6), correlation-matrix admissibility (Lemma 7), positive definiteness of `B_SCI''`, and eq. `(22b)` witness |
| [`MinimalVolume.lean`](Papers/arxiv_2307_14741/MinimalVolume.lean) | Three-case characterization of `minQuadForm` (`expression_of_minQuadForm`), supremum formula, intersection characterization `V^* = ⋂ E(B_SCI(ω))` (Theorem 8), and Case 3 printed-formula witness |
| [`TightnessAndOptimality.lean`](Papers/arxiv_2307_14741/TightnessAndOptimality.lean) | Tightly circumscribing ellipsoids, directional second-order tightness criteria (Lemma 10), classification of all tight ellipsoids as SCI bounds via the implicit function theorem (Theorem 9), pointwise contact tightness criterion (Theorem 11), and universal SCI optimality (Theorem 2, Corollary 3) |
| [`DiscussionAndWitnesses.lean`](Papers/arxiv_2307_14741/DiscussionAndWitnesses.lean) | 1D scalarization reduction (Problem 12), convexity and strict convexity of `trace(B_SCI(ω))` (Lemma 13, Appendix A.5), unit-covariance uniqueness, CI and IF limits, Wu bounded-correlation family and monotonicity (Fig. 5), `Fin 2` numerical examples for Figs. 1–4, joint Problem 1 witnesses, and Case 1 Woodbury sign witnesses |
| [`Papers/arxiv_2307_14741/`](Papers/arxiv_2307_14741/) | Umbrella module re-exporting all seven submodules |

## Source-to-Module Mapping

All statements below are formalized in `namespace Papers.arxiv_2307_14741` (Theorem/Lemma numbers follow the shared `[thm]` counter in `header.tex`).

| Source item (`cros_optimality_2023.tex`) | Primary Lean declaration(s) | Module |
|:--- |:--- |:--- |
| Section 1, ellipsoid $\mathcal{E}(P)$ | `ellipsoid`, `ellipsoid_subset_ellipsoid_iff` | `Model.lean` |
| Eqs. `(1)`, `(C_1)`, `(2)`, `(10)–(13)` | `IsUnbiasedGains`, `fusedMSE`, `SplitEstimators`, `exists_splitEstimators_of_admissibleSplit` | `Model.lean` |
| Eqs. `(4)`, `(7)`, `(8)` | `admissibleGeneral`, `admissibleBoundedCorr`, `admissibleSplit` | `Model.lean` |
| Eqs. `(6a)–(6b)`, `(9a)–(9b)` | `ciPrecision`, `ciBound`, `sciA`, `sciB`, `sciPrecision`, `sciBound`, `sciGainA`, `sciGainB` | `Model.lean` |
| Conservativeness & $\mathcal{V}(K) \subseteq \mathcal{E}(B_F)$ | `IsConservativeFusion`, `fusedVolume`, `fusedVolume_subset_ellipsoid_iff`, `isConservativeFusion_sci` | `Model.lean` |
| Problem 1 (`pro: Main problem`) | `LoewnerIncreasing`, `IsProblem1Solution` | `Model.lean` |
| Theorem 2 (`the: Main result`) | `exists_sciBound_le_of_isConservativeFusion`, `isProblem1Solution_iff_sci` | `TightnessAndOptimality.lean` |
| Corollary 3, eqs. `(14a)–(14c)` | `sci_isProblem1Solution_of_isMinOn`, `exists_sci_isProblem1Solution` | `TightnessAndOptimality.lean` |
| Lemma 4 (`lem: Optimal gain for a cross-covariance`), eqs. `(3a)–(3c)`, `(15)–(16)`, App. A.1 | `barShalomR`, `barShalomGainA`, `barShalomGainB`, `barShalomMSE`, `barShalomMSE_le_fusedMSE` | `BarShalom.lean` |
| Lemma 5 (`lem: Minumal volume`), eqs. `(17)–(21)` | `minQuadForm`, `minimalVolume`, `le_minQuadForm_of_conservative`, `minimalVolume_subset_ellipsoid` | `BarShalom.lean` |
| Eqs. `(22a)–(23)` | `sciPrecisionDeriv`, `sciPrecisionSecondDeriv`, `hasDerivAt_sciPrecision_of_det_ne_zero` | `SCICalculus.lean` |
| Lemma 6 (`lem: Concavity`), App. A.2 | `sciPrecisionSecondDeriv_negDef`, `strictConcaveOn_dotProduct_sciPrecision`, `sciPrecisionDeriv_trichotomy` | `SCICalculus.lean` |
| Lemma 7 (`lem: Correlation matrices`), App. A.3 | `sqrt_mul_mul_sqrt_mem_admissibleSplit`, `cfcSqrt_mul_mul_cfcSqrt_mem_admissibleSplit` | `SCICalculus.lean` |
| Theorem 8 (`the: Expression of g`), eqs. `(24a)–(27)` | `barShalomMSE_eq_sub_A`, `barShalomMSE_eq_sub_B`, `barShalomMSE_eq_add_AB`, `barShalomInfo_eq_woodbury_B`, `expression_of_minQuadForm`, `minQuadForm_eq_sSup_sci`, `minimalVolume_eq_iInter_sci` | `BarShalom.lean`, `MinimalVolume.lean` |
| Theorem 9 (`the: Tight inclusion`) | `TightlyCircumscribes`, `exists_tightlyCircumscribes_le`, `exists_eq_sciBound_of_tightlyCircumscribes` | `TightnessAndOptimality.lean` |
| Lemma 10 (`lem: (Pr) Main lemma`), App. A.4 | `mulVec_sciPrecision_sub_inv_eq_zero`, `mainTightnessLemma` | `TightnessAndOptimality.lean` |
| Theorem 11 (`the: Condition for tightness`) | `sciBound_tightlyCircumscribes_iff` | `TightnessAndOptimality.lean` |
| Problem 12 (1D SCI reformulation) | `IsProblem12Solution`, `isProblem12Solution_iff_isProblem1Solution`, `sInf_problem1_eq_sInf_problem12` | `DiscussionAndWitnesses.lean` |
| Lemma 13 (`lem: Convexity Trace`), App. A.5 | `sciBoundSecondDeriv_posDef`, `convexOn_trace_sciBound`, `strictConvexOn_trace_sciBound` | `SCICalculus.lean`, `DiscussionAndWitnesses.lean` |
| Section 7 unit covariance ($P_A = P_B = Q_A = Q_B = I$) | `tightlyCircumscribes_one_iff`, `isProblem1Solution_one_iff_eq`, `isProblem1Solution_one_half` | `DiscussionAndWitnesses.lean` |
| Section 7 CI & IF limits, eqs. `(28a)–(28b)` | `sciBound_zero_right`, `admissibleSplit_eq_admissibleGeneral`, `sciBound_zero_left`, `isProblem1Solution_if`, `minimalVolume_zero_left` | `DiscussionAndWitnesses.lean` |
| Section 7 Wu family, eqs. `(29a)–(30c)` & Fig. 5 | `wuWeight`, `sciPrecision_boundedCorr_eq`, `isProblem1Solution_boundedCorr_iff`, `exists_wu_isProblem1Solution`, `minimalVolume_boundedCorr_mono`, `minimalVolume_boundedCorr_subset_inter_ci` | `DiscussionAndWitnesses.lean` |
| Figs. 1–4 concrete $2 \times 2$ witnesses | `figPA`, `figQA`, `figPB`, `figQB`, `figPAB0`, `fig_conservative_bound`, `fig_sciPrecisionDeriv_zero_posDef`, `fig_case2_witness`, `fig_case3_witness`, `exists_fig_splitEstimators`, `exists_fig_problem1_solution_trace`, `exists_fig_problem1_solution_det` | `DiscussionAndWitnesses.lean` |
