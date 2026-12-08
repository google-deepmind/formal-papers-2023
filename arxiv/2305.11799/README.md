# Formalization of `arXiv:2305.11799v4`

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Corentin Léna and Jonathan Rohleder, *"Estimates for the lowest Neumann
eigenvalues of parallelograms and domains of constant width"* (`arXiv:2305.11799v4`), proving every
compiled definition, conjecture, proposition, lemma, theorem, corollary, example, and remark in
`main.tex` **under standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`).

All results are stated on canonical `EuclideanSpace ℝ (Fin 2)` domains, Lebesgue area `volume.real`,
1-dimensional Euclidean Hausdorff perimeter `Measure.euclideanHausdorffMeasure 1 (frontier Ω)`,
Sobolev spaces `TauCeti.W1p volume Ω 2`, and variational Neumann eigenvalues
`TauCeti.PDE.neumannEigenvalue`, inside `namespace Papers.arxiv_2305_11799`.

## Source & Attribution

- **Title**: *Estimates for the lowest Neumann eigenvalues of parallelograms and domains of constant width*
- **Author(s)**: Corentin Léna, Jonathan Rohleder
- **Copyright**: Copyright © 2023 Corentin Léna, Jonathan Rohleder (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.11799 (`arXiv:2305.11799v4`); arXiv math.SP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Rigorization Notes

- **Standard Lean axioms only**: Every declaration across `Papers/arxiv_2305_11799/` and all
  17 leaf modules depends only on `propext`, `Classical.choice`, and `Quot.sound`.
- **Section 5 boundary perturbation**: In Section 5 (`main.tex:944-1003`), the preprint sketches a
  formal Hadamard-type derivative calculation without proving analytic differentiability of the split
  eigenvalue branches. Rather than assuming an external shape-differentiability axiom, this
  formalization proves rigorous $O(t^2)$ upper and lower variational bounds
  (`mu2_perturbed_upper_bound`, `mu2_perturbed_lower_bound`) via pullback forms, orthogonal projection
  onto `{1, u₁, u₂}`, and the `2π²` spectral gap (`two_mul_pi_sq_le_grad_sq_of_ortho`), deducing the
  exact left shape derivative `(μ₂(Ω_t))'_-(0) = -α₁` (`hasDerivWithinAt_mu2_perturbedSquareOpen`),
  `F'_-(0) = -16 α₁ < 0` (`left_deriv_F_at_zero`), and both a general Section 5 theorem
  (`eventually_nonconvex_perturbedSquareOpen_exceeds_square_bound`) and an explicit $C^\infty$
  bump-function family (`nonconvex_perturbation_exceeds_square_bound`) showing that for all
  sufficiently small `t < 0`, `Ω_t = Φ_t(Q)` is connected, bounded, Lipschitz
  (`IsBoundedLipschitzDomain`), $C^\infty$-diffeomorphic to `Q`, non-convex, and satisfies
  `L(Ω_t)² μ₂(Ω_t) > 16 π²`.
- **Source Discrepancies**: See [Formalization Notes](#formalization-notes) for the statement
  discrepancy at `main.tex:796` and Remark 4.6 (`main.tex:929-930`) concerning convexity of
  constant-width domains, together with its sharp repair
  `Papers.arxiv_2305_11799.constantWidth_convex_iff_affine` and standard-Lean-axioms
  counterexample `Papers.arxiv_2305_11799.remark18_counterexample`.

## Module Overview

- [`Papers/arxiv_2305_11799/`](Papers/arxiv_2305_11799/): Root umbrella re-exporting all 17 leaf
  modules.
- [`Defs.lean`](Papers/arxiv_2305_11799/Defs.lean): Planar quantities `mu1`, `mu2`, `mu3`, `planarArea`, `planarPerimeter`,
  `squareOpen`, `unitSquareOpen`, `Conjecture1` (Conjecture 1.1, Laugesen–Siudeja conjecture),
  square equality `planarPerimeter_sq_mul_mu2_of_isPlanarSquare`, Hausdorff perimeter helpers, and
  `Parallelogram` geometry/spectrum.
- [`Domains.lean`](Papers/arxiv_2305_11799/Domains.lean): `GraphSlabDomain` (Assumption 4.1), `ConstantWidthDomain`, exact
  area and perimeter formulas (`planarArea_toOpens`, `planarPerimeter_toOpens`), `M_rho`, and
  `classA_rho`.
- [`Preliminaries.lean`](Papers/arxiv_2305_11799/Preliminaries.lean): Section 2 (`weightedL2NormSq`, `weightedL2Inner`,
  `proposition1_form_properties` [Proposition 2.1], `lemma2_norm_equiv` [Lemma 2.2],
  `IsOpTAOmegaPair`, `opTAOmegaDomain`, `HasDistributionalDivInL2`, `genConormalDeriv`,
  `generalized_green_formula`, `proposition3_opTAOmega_char` [Proposition 2.3],
  `isUniformlyEllipticMatrix_pullbackMatrix_of_bounds`,
  `isUniformlyBoundedPosWeight_pullbackWeight_of_bounds`, `lemma4_trafo` [Lemma 2.4],
  `corollary5_rayleigh_k`, `corollary5_rayleigh_mu2`, `corollary5_mu2_eq_sInf`,
  `corollary5_mu2_attained`, `corollary5_minimizer_iff` [Corollary 2.5]).
- [`ParallelogramBounds.lean`](Papers/arxiv_2305_11799/ParallelogramBounds.lean): Definitions and algebra of `lambdaPlus`,
  `lambdaMinus`, `etaPlus`, `etaMinus`.
- [`ParallelogramTrial.lean`](Papers/arxiv_2305_11799/ParallelogramTrial.lean): Affine pullback of a parallelogram onto `Q`
  and Dirichlet/`L²` form evaluations on cosinoidal and affine trial functions.
- [`ParallelogramEquality.lean`](Papers/arxiv_2305_11799/ParallelogramEquality.lean): Distributional PDE / eigenfunction
  elimination for Theorem 3.1 equality cases.
- [`Parallelograms.lean`](Papers/arxiv_2305_11799/Parallelograms.lean): Remark 3.2 (`remark_equality_lambda_eq`) and
  Theorem 3.1 (`theorem_parallel_bounds`, `theorem_parallel_eq_mu2_iff`,
  `theorem_parallel_eq_mu3_iff`, `theorem_parallel_eq_mean_iff`).
- [`ParallelogramIsoperimetric.lean`](Papers/arxiv_2305_11799/ParallelogramIsoperimetric.lean): Remarks 3.3–3.4, Corollary 3.5
  (Rhombus), Corollary 3.6 (scaling-invariant bound, Eq. (3.11)), Theorem 3.7
  (`theorem_parallel_isoperimetric`), and Corollary 3.8 (Area, `corollary_parallel_area`).
- [`ConstantWidthPullback.lean`](Papers/arxiv_2305_11799/ConstantWidthPullback.lean): `cwLambdaPlus`, `cwLambdaMinus`,
  `C¹` straightening diffeomorphism `cwPhi : D → Q`, and cosinoidal trial form evaluations.
- [`ConstantWidthEquality.lean`](Papers/arxiv_2305_11799/ConstantWidthEquality.lean): Eigenfunction and distributional
  linearity proof (`isRectangle_of_cosTrial_mem_genEigenspace`) for Theorem 4.2 equality cases.
- [`ConstantWidth.lean`](Papers/arxiv_2305_11799/ConstantWidth.lean): Theorem 4.2 (`theorem_constant_width_bounds`,
  `theorem_constant_width_eq_lambdaMinus_iff`, `theorem_constant_width_eq_min_iff`), Example 4.3
  (`exampleDomain`, `example_domain_estimates`), Corollary 4.4 (`corollary_long`), Proposition 4.5
  (`proposition_non_convex_class`), `constantWidth_convex_iff_affine`, and `remark18_counterexample`
  (Remark 4.6).
- [`Perturbation.lean`](Papers/arxiv_2305_11799/Perturbation.lean): Boundary deformation `deformMap`, `boundaryPerturbField`,
  `perturbedSquareOpen`, perimeter formula and `hasDerivAt_planarPerimeter_perturbedSquareOpen`,
  `squareEig1`, `squareEig2`, `mu2_unitSquareOpen`, `mu3_unitSquareOpen`.
- [`PerturbationSpectralGap.lean`](Papers/arxiv_2305_11799/PerturbationSpectralGap.lean): Weak eigenvalue equations for
  `squareEig1W1p`, `squareEig2W1p` and `2π²` spectral gap `two_mul_pi_sq_le_grad_sq_of_ortho`.
- [`PerturbationPullback.lean`](Papers/arxiv_2305_11799/PerturbationPullback.lean): Global `C^∞` inverse `perturbInv`,
  Jacobian bounds, and pullback metric expansion `I + t B + t² R_t`.
- [`PerturbationHadamard.lean`](Papers/arxiv_2305_11799/PerturbationHadamard.lean): Hadamard matrix `hadamardMatrix`,
  diagonalization `hadamardMatrix_eq_diag`, `0 < α₁ < α₂` (`hadamardMatrix_alpha_ineq`),
  `hadamardBilin`, and `weightedL2Bilin` perturbation estimates.
- [`PerturbationBounds.lean`](Papers/arxiv_2305_11799/PerturbationBounds.lean): Quadratic Dirichlet expansion, `O(t²)` upper
  and lower bounds (`mu2_perturbed_upper_bound`, `mu2_perturbed_lower_bound`),
  `hasDerivWithinAt_mu2_perturbedSquareOpen`, and `left_deriv_F_at_zero`.
- [`PerturbationCounterexample.lean`](Papers/arxiv_2305_11799/PerturbationCounterexample.lean): General Section 5
  perturbation result (`eventually_nonconvex_perturbedSquareOpen_exceeds_square_bound`) and explicit
  $C^\infty$ bump construction (`nonconvex_perturbation_exceeds_square_bound`) showing
  `Ω_t = Φ_t(Q)` is connected, bounded Lipschitz, $C^\infty$-diffeomorphic to `Q`, non-convex, and
  satisfies `L(Ω_t)² μ₂(Ω_t) > 16 π²` for all `t ∈ (-δ, 0)`.

## Theorem-to-Source Mapping (`main.tex`)

| Paper item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2305_11799` |
| :--- | :--- |
| Conjecture 1.1 (`main.tex:302-308`) & square equality (`main.tex:295`) | `Conjecture1`, `planarPerimeter_sq_mul_mu2_of_isPlanarSquare` |
| Proposition 2.1 (`main.tex:344-354`) | `proposition1_form_properties` |
| Lemma 2.2 (`main.tex:358-361`) | `lemma2_norm_equiv` |
| Operator `T_{A,Ω}` & generalized Green formula (Eq. (2.1), `main.tex:367-390`) | `IsOpTAOmegaPair`, `opTAOmegaDomain`, `HasDistributionalDivInL2`, `genConormalDeriv`, `generalized_green_formula` |
| Proposition 2.3 (`main.tex:394-398`) | `proposition3_opTAOmega_char` |
| Lemma 2.4 (`main.tex:402-412`) | `isUniformlyEllipticMatrix_pullbackMatrix_of_bounds`, `isUniformlyBoundedPosWeight_pullbackWeight_of_bounds`, `lemma4_trafo` |
| Corollary 2.5 (`main.tex:426-436`) | `corollary5_rayleigh_k`, `corollary5_rayleigh_mu2`, `corollary5_mu2_eq_sInf`, `corollary5_mu2_attained`, `corollary5_minimizer_iff` |
| Theorem 3.1 (`main.tex:443-468`) | `theorem_parallel_bounds`, `theorem_parallel_eq_mu2_iff`, `theorem_parallel_eq_mu3_iff`, `theorem_parallel_eq_mean_iff` |
| Remark 3.2 (`main.tex:470-471`) | `remark_equality_lambda_eq` |
| Remark 3.3 (`main.tex:596-601`) & Remark 3.4 (`main.tex:603-605`) | `remark_mu3_le_etaPlus`, `remark_lambdaPlus_lt_etaPlus`, `remark_pi_div_four_rhombus_comparison`, `remark_sharpness` |
| Corollary 3.5 (Rhombus, `main.tex:609-624`) | `corollary_rhombus` |
| Corollary 3.6 (scaling-invariant bound, Eq. (3.11), `main.tex:628-634`) | `corollary_scaling_inv` |
| Theorem 3.7 (`main.tex:642-648`) | `theorem_parallel_isoperimetric` |
| Corollary 3.8 (Area, `main.tex:730-736`) | `corollary_parallel_area` |
| Assumption 4.1 (`main.tex:753-759`) | `GraphSlabDomain`, `ConstantWidthDomain` |
| Convexity remark (`main.tex:796`) & Remark 4.6 (`main.tex:929-930`) | `constantWidth_convex_iff_affine` (repair), `remark18_counterexample` (counterexample) |
| Theorem 4.2 (`main.tex:798-817`) | `theorem_constant_width_bounds`, `theorem_constant_width_eq_lambdaMinus_iff`, `theorem_constant_width_eq_min_iff` |
| Example 4.3 ($\Omega_\varepsilon$, `main.tex:886-905`) | `exampleDomain`, `example_domain_estimates` |
| Corollary 4.4 (`main.tex:910-916`) | `corollary_long` |
| Proposition 4.5 (`main.tex:920-927`) | `M_rho`, `classA_rho`, `proposition_non_convex_class` |
| Section 5 perturbation (`main.tex:944-1003`) | `hasDerivAt_planarPerimeter_perturbedSquareOpen`, `hadamardMatrix_eq_diag`, `hadamardMatrix_alpha_ineq`, `hasDerivWithinAt_mu2_perturbedSquareOpen`, `left_deriv_F_at_zero`, `eventually_nonconvex_perturbedSquareOpen_exceeds_square_bound`, `nonconvex_perturbation_exceeds_square_bound` |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system Papers.arxiv_2305_11799
```

## Formalization Notes

Source: Corentin Léna and Jonathan Rohleder, *"Estimates for the lowest Neumann eigenvalues of
parallelograms and domains of constant width"*, `arXiv:2305.11799v4` (`2023-05-19`), compiled
TeX file `main.tex`.

### 1. Convexity of Constant-Width Domains (`main.tex:796`, Remark 4.6 at `main.tex:929-930`)

- **Compiled claims**:
  - `main.tex:796` (Section 4, following Assumption 4.1 and Figure 1): *"Let us point out that all
    these domains are non-convex, except for the rectangle."*
  - `main.tex:929-930` (Section 4, Remark 4.6 following Proposition 4.5):
    *"For any $\rho\in(0,1)$, $\mathcal A_\rho$ mostly contains non-convex domains. Indeed, the only
    convex domains in $\mathcal A_\rho$ are rectangles."*
- **Discrepancy**: For a planar domain $\Omega = \{(x, y)^\top : 0 < x < \ell,\; g(x) < y < h(x)\}$
  satisfying Assumption 4.1 with constant vertical width $h(x) - g(x) = d > 0$, convexity holds if
  and only if $g$ is affine on $[0, \ell]$ (i.e. $g(x) = a + bx$ for constants $a, b \in \mathbb{R}$),
  which characterizes **parallelograms with two vertical sides** rather than only rectangles
  ($b = 0$). Whenever $0 < |b| \le M_\rho = \sqrt{(2 - \rho)^2 - 1}$ and $d / \ell \le \rho$, the
  resulting slanted parallelogram belongs to $\mathcal{A}_\rho$ and is convex without being a
  rectangle.
- **Formal counterexample (`Papers/arxiv_2305_11799/ConstantWidth.lean`)**:
  `Papers.arxiv_2305_11799.remark18_counterexample` exhibits under standard Lean axioms
  (`propext`, `Classical.choice`, `Quot.sound`) the slanted parallelogram with $\rho = 1/2$
  ($M_{1/2} = \sqrt{5}/2 > 1$), $\ell = 2$, $d = 1$, $g(x) = x$, and $h(x) = x + 1$, proving that
  `D ∈ classA_rho (1 / 2)` and `Convex ℝ (D.toOpens : Set E2)` while `¬ D.IsRectangle`.
- **Sharp repair (`Papers/arxiv_2305_11799/ConstantWidth.lean`)**:
  `Papers.arxiv_2305_11799.constantWidth_convex_iff_affine` proves that a domain
  `D : ConstantWidthDomain` is convex if and only if `D.g` is affine on `[0, D.ℓ]`.
- **Downstream impact**: None of Theorem 4.2, Example 4.3, Corollary 4.4, or Proposition 4.5 depend
  on the convexity remark. Indeed, `Papers.arxiv_2305_11799.proposition_non_convex_class` holds
  across all of $\mathcal{A}_\rho$ (including convex non-rectangular slanted parallelograms),
  because $d / \ell \le \rho < 1$ prevents any member of $\mathcal{A}_\rho$ from being a square.
