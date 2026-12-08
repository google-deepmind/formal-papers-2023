# Formalization of `arXiv:2305.07434v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A branch cut approach to the probability density and distribution functions of a linear combination of central and non-central Chi-square random variables*
- **Author(s)**: Alfred Kume, Tomonari Sei, Andrew T. A. Wood
- **Copyright**: Copyright © 2023 Alfred Kume, Tomonari Sei, Andrew T. A. Wood (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.07434 (`arXiv:2305.07434v1`); arXiv stat.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all compiled mathematical definitions, constructions, intermediate lemmas, propositions, theorems, corollaries, and proofs in `Univariate_integral_reduced.tex` (up to `\end{document}`, `arXiv:2305.07434v1`), proved entirely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms or external axiomatized theorems:

- **Section 1 (Equations `(1)–(7)`)**: independent multivariate Gaussian quadratic-form block representations (`eqn:gen:rep`), complex Laplace transforms and conditional/absolute symmetric Bromwich inversion (`eqn:dens`), the CDF-to-augmented-PDF identity (`eqn:pdf:cdf`), rescale-and-shift identities (`eqn:property:rescale`), Fisher–Bingham and Bingham spherical normalizing constant links (`eqn:dens:FBnc`, `eqn:dens:sph_nc`), and recursive multiplicity differentiation (`eqn:diff:property`).
- **Section 2 & Appendix (Theorems 1–2, `§§2.1–2.2`)**: branch-cut pairing, odd/even multiplicity decomposition, Type 1 / Type 2 even-multiplicity classification (`eqn:alp`), holomorphicity and Schwarz reflection, Theorem 1 contour reductions and repaired CDF identities, Theorem 2 (`Theo:Bingh`) central unit-degree branch-cut density and all-unit-degree augmented CDF identity, bounded and unbounded real reparametrizations (`eqn:uni:repar`, `eqn:uni:repar:inf`), Type-1 coalescence limits (`eqn:uni:onepair`), and multiplicity differentiation formulas (`§2.2`).
- **Section 3 (`§§3.1–3.4`)**: Bingham normalizing constants for general `p`, `p = 3`, and `p = 4` (`eqn:Bingh`, `eqn:explicit:c4`), diagonal `SO(3)` Matrix Fisher reductions and log-partition gradients (`§3.2`), Kent's complex Bingham formula with pairwise coalescence and distinct-rate exponential linear combinations (`eqn:complex:Bingh`, `§3.3`), and the `p = 3` Kent distribution circular-plus-unbounded integral representation (`§3.4`).
- **Section 4 & Appendix (Theorem 3 `Theorem:diff`, `\if\showdiff1`)**: convolution density, absence of atoms, positivity, symmetric Bromwich inversion, contour reduction isolated to positive-part singularities, repaired CDF/tail identity (`Theorem:diff`), and the exponential-difference Corollary.
- **Section 5 (exact `θ₂` case, `\if\myknitr1`)**: closed-form PDF and CDF evaluation for `θ₂ = (5/6, 5/6, 5/3, 5/3, 5, 5)` (`n = (2, 2, 2)`, `γ = 0`).

**Out-of-scope source content**:
- Disabled conditional blocks (`\if\GenExp0` and `\if\ComQuart 0`) and `%`-commented draft notes in `Univariate_integral_reduced.tex` are excluded from the compiled preprint and omitted.
- Empirical numerical benchmarks, software remarks (R / GMP Romberg quadrature), saddlepoint comparison plots (Figures 1–2), Imhof numerical tables (Table 1), and numerical distribution curves (Figure 8) in Section 5 lie outside formal Lean theorem proving (beyond the exact closed-form `θ₂` formula proved in `ComplexBinghamApplications.lean`).

Several compiled equations in `arXiv:2305.07434v1` contain typographical exponent, sign, domain-dimension, or Jacobian discrepancies under the paper's standing assumptions; each discrepancy is formally refuted by a compiling counterexample and proved in sharp repaired form — see [Formalization Notes](#formalization-notes).

## Module Map

### Shared Probability Foundations (`PaperLib/`)

- `PaperLib/Probability/Distributions/FisherBingham.lean`: Fisher–Bingham, Bingham, and complex Bingham normalizing constants and measures on Euclidean spheres, Gaussian squared-norm polar densities, and complex-to-real Bingham reductions.
- `PaperLib/Probability/Distributions/ChiSquaredSum.lean`: `scaledNoncentralChiSqMeasure`, `chiSquaredLinCombMeasure`, `chiSquaredLinCombPDFReal`, Laplace transforms, Gaussian block equivalence, and Fisher–Bingham density representation.
- `PaperLib/Probability/Distributions/MatrixFisher.lean`: quaternion–`SU(2)`–`S³`–`SO(3)` Haar measure transport, `matrixFisherConst`, and exact reduction of `matrixFisherConst (Matrix.diagonal φ)` to `binghamConst`.

### Paper Formalization (`Papers.arxiv_2305_07434`)

All paper declarations reside strictly inside `namespace Papers.arxiv_2305_07434` under [`Papers/arxiv_2305_07434/`](Papers/arxiv_2305_07434/):

- [`Defs.lean`](Papers/arxiv_2305_07434/Defs.lean): shared core definitions (`kappa`, `naiveIntegrand`, `pairInvSqrt`, `oddIndices`, `evenIndices`, `isTypeOneEven`, `isTypeTwoEven`, `branchCutSegments`, `branchCutIntegrand`, `chiSquaredDiffMeasure`, `chiSquaredDiffPDFReal`).
- [`QuadraticFormAndSpherical.lean`](Papers/arxiv_2305_07434/QuadraticFormAndSpherical.lean): Equation `(1)` Gaussian block representations, Equation `(4)` rescale-and-shift identity, Equations `(5)–(6)` Fisher–Bingham spherical links, and the Equation `(5)` `S^{p-1}` counterexample.
- [`ComplexLaplace.lean`](Papers/arxiv_2305_07434/ComplexLaplace.lean): analytic continuation of the Laplace transform (`eqn:dens`), absolute Bromwich inversion (`∑ n_i ≥ 3`), and Laplace uniqueness on `(0, ∞)`.
- [`BromwichInversion.lean`](Papers/arxiv_2305_07434/BromwichInversion.lean): symmetric principal-value Bromwich inversion `tendsto_bromwich_integral_chiSquaredLinCombPDFReal` for all `n_i ≥ 1` (covering conditional convergence when `∑ n_i ∈ {1, 2}`).
- [`CdfToPdf.lean`](Papers/arxiv_2305_07434/CdfToPdf.lean): Equation `(3)` (`eqn:pdf:cdf`) CDF-to-augmented-PDF identity and exponential-tilt shift identities.
- [`MultiplicityDiffOperator.lean`](Papers/arxiv_2305_07434/MultiplicityDiffOperator.lean): Equation `(7)` (`eqn:diff:property`) central and noncentral multiplicity differentiation operators (`diff_property_repaired`) and disproofs of both printed errors.
- [`CentralComputation.lean`](Papers/arxiv_2305_07434/CentralComputation.lean): `§§2.1–2.2` bounded and unbounded branch-cut reparametrizations (`eqn:uni:repar`, `eqn:uni:repar:inf`), Type-1 coalescence limits (`eqn:uni:onepair`), multiplicity derivatives (`hasDerivAt_branchCutIntegralPlus_*`), and printed-formula disproofs.
- [`BranchCutHolomorphicity.lean`](Papers/arxiv_2305_07434/BranchCutHolomorphicity.lean): holomorphicity of `pairInvSqrt` and `branchCutIntegrand`, Schwarz reflection, asymptotic vertical bounds, and contour cycles for bounded and unbounded cuts.
- [`BranchCutTheoremOne.lean`](Papers/arxiv_2305_07434/BranchCutTheoremOne.lean): Theorem 1 contour reductions (`theorem_one_pdf_even`, `theorem_one_pdf_odd`), rescaling (`theorem_one_pdf_rescale`), repaired CDF identities (`theorem_one_cdf`), and the `L586`/`L589` counterexample.
- [`BranchCutTheorems.lean`](Papers/arxiv_2305_07434/BranchCutTheorems.lean): Theorem 2 (`Theo:Bingh`) `ν → 0⁺` central unit-degree branch-cut density (`theorem_two_pdf`) and all-unit-degree augmented CDF identity (`theorem_two_cdf`).
- [`DirectionalApplications.lean`](Papers/arxiv_2305_07434/DirectionalApplications.lean): `§3.1` Bingham normalizing constants (`binghamConst_diagonal_branchCut_eq`, `p = 3`, `p = 4` `eqn:explicit:c4`) and `§3.4` repaired `p = 3` Kent normalizing constant plus disproof of printed `L1103–1104`.
- [`MatrixFisherApplications.lean`](Papers/arxiv_2305_07434/MatrixFisherApplications.lean): `§3.2` diagonal `SO(3)` Matrix Fisher–Bingham identity, log-partition gradients, and disproofs of printed `L1020` and `L1036–1038`.
- [`ComplexBinghamApplications.lean`](Papers/arxiv_2305_07434/ComplexBinghamApplications.lean): `§3.3` Kent's complex Bingham formula (`complexBingham_kent_formula`), pairwise coalescence limit, disproof of both printed expressions in `eqn:complex:Bingh`, distinct-rate exponential sum PDF/CDF, and `§5` exact `θ₂` formulas.
- [`DifferenceChiSquaresDensity.lean`](Papers/arxiv_2305_07434/DifferenceChiSquaresDensity.lean): `§4` convolution Lebesgue density `chiSquaredDiffPDFReal`, atomlessness, reflection symmetry, and positivity on `ℝ \ {0}` (and at `0` for `2 < ∑ n₁ + ∑ n₂`).
- [`DifferenceChiSquaresBromwich.lean`](Papers/arxiv_2305_07434/DifferenceChiSquaresBromwich.lean): `§4` continuity on `(0, ∞)` and at `0`, measurability, exponential-tilt Fourier transform, and symmetric principal-value Bromwich inversion for `Z = X - Y`.
- [`DifferenceChiSquaresContour.lean`](Papers/arxiv_2305_07434/DifferenceChiSquaresContour.lean): `§4` negative-argument holomorphicity, Schwarz reflection, and branch-cut contour reductions (`z ≥ 0` when `Even` or `2 < ∑ n₁ + ∑ n₂`) isolating `θ₁` singularities.
- [`DifferenceChiSquares.lean`](Papers/arxiv_2305_07434/DifferenceChiSquares.lean): `§4` Theorem 3 (`Theorem:diff`) repaired CDF identity `chiSquaredDiffMeasure_Iic_eq_pdf` and disproofs of printed `L1352` (`z = 0`), `L1363`, and `L1793`.
- [`DifferenceChiSquaresCorollary.lean`](Papers/arxiv_2305_07434/DifferenceChiSquaresCorollary.lean): `§4` repaired exponential-difference Corollary PDF and tail probabilities plus disproof of printed `L1381` and `L1388`.

## Formalization Notes

All entries below document mathematical discrepancies verified in the compiled LaTeX source `Univariate_integral_reduced.tex` (`arXiv:2305.07434v1`) under the paper's standing assumptions. Inactive conditional blocks (`\if\GenExp0` and `\if\ComQuart 0`) and `%`-commented draft notes are excluded from the compiled preprint and omitted here. Every declaration mentioned below lives in `namespace Papers.arxiv_2305_07434` and compiles under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Section 1, Equation `(5)` (`eqn:dens:FBnc`, line 381): Sphere Dimension in Differential Measure

- **Source location**: `Univariate_integral_reduced.tex:381` (`eqn:dens:FBnc`).
- **Discrepancy**: The integral over $\mathcal{S}^{\sum_{i=1}^p n_i - 1}$ prints the integration measure as $d_{\mathcal{S}^{p-1}}(\mathbf{x})$ rather than $d_{\mathcal{S}^{\sum_{i=1}^p n_i - 1}}(\mathbf{x})$ (corrected in the prose immediately following on line 384).
- **Formal counterexample**: [`fisherBingham_eq_five_literal_sphere_counterexample`](Papers/arxiv_2305_07434/QuadraticFormAndSpherical.lean) shows that for $p = 1$, $n = ![2]$, $\theta = ![1]$, $\gamma = 0$, integrating over $\mathcal{S}^{p-1} = \mathcal{S}^0$ yields $2 e^{-1}$ on the left-hand side whereas the right-hand side equals $2\pi e^{-1}$.
- **Repaired formalization**: [`fisherBinghamConst_eq_chiSquaredLinCombPDFReal_one`](Papers/arxiv_2305_07434/QuadraticFormAndSpherical.lean) and [`binghamConst_eq_chiSquaredLinCombPDFReal_one`](Papers/arxiv_2305_07434/QuadraticFormAndSpherical.lean).

---

### 2. Section 1, Equation `(7)` (`eqn:diff:property`, lines 401–405): Missing Half in `𝒟'` and Tilted Exponential Sign

- **Source location**: `Univariate_integral_reduced.tex:401–405` (`eqn:diff:property`).
- **Discrepancies**:
  1. Line 405 writes the denominator factors in $\mathcal{D}'$ as $n_i^0 (n_i^0 + 1) \cdots (n_i^0 + r_i - 1)$ instead of $\frac{n_i^0}{2}\bigl(\frac{n_i^0}{2} + 1\bigr)\cdots\bigl(\frac{n_i^0}{2} + r_i - 1\bigr)$.
  2. Line 401 prints $-\sum_{i=1}^p \frac{\gamma_i^2}{4\theta_i}$ in the exponential factor on both sides instead of $+\sum_{i=1}^p \frac{\gamma_i^2}{4\theta_i}$ on the left-hand side together with $+\sum_{i=1}^p \frac{v_i}{\theta_i}$ (at $v_i = \gamma_i^2 / 4$) inside the differentiated noncentral kernel on the right-hand side.
- **Formal counterexamples**:
  - [`diff_property_printed_missing_half_disproof`](Papers/arxiv_2305_07434/MultiplicityDiffOperator.lean) refutes the missing factor of $1/2$ at $\iota = \mathrm{Fin}\,1$, $\theta = ![1]$, $n_0 = ![1]$, $r = ![1]$, $\gamma = ![0]$, $s = 1$, $S_1 = \{0\}$ (where the printed expression differs by a factor of $2$).
  - [`diff_property_printed_wrong_sign_disproof`](Papers/arxiv_2305_07434/MultiplicityDiffOperator.lean) refutes the negated exponential tilt at $\iota = \mathrm{Fin}\,1$, $\theta = ![1]$, $n_0 = ![2]$, $r = ![1]$, $\gamma = ![2]$, $s = 1$, $S_1 = \emptyset$.
- **Repaired formalization**: [`diff_property_repaired`](Papers/arxiv_2305_07434/MultiplicityDiffOperator.lean).

---

### 3. Section 2, Theorem 1 CDF Display (lines 586, 589): Missing Multiplicity Exponents `n_i / 2`

- **Source location**: `Univariate_integral_reduced.tex:586, 589` (Theorem 1).
- **Discrepancy**: Both displayed CDF lines write $\prod_{i=1}^p \frac{\sqrt{\theta_i}}{\sqrt{\theta_i + \theta_0}}$, omitting the exponent $n_i$ inside the square root (equivalently $\prod_{i=1}^p (\theta_i / (\theta_i + \theta_0))^{n_i / 2}$, which is present in Equation `(3)` on line 346 and in the Appendix proof display `eqn:dist` on line 1682).
- **Formal counterexample**: [`theorem_one_printed_cdf_counterexample`](Papers/arxiv_2305_07434/BranchCutTheoremOne.lean) refutes both printed lines under all standing hypotheses at $p = 1$, $\theta = ![1]$, $n = ![2]$, $\gamma = ![0]$, $\theta_0 = 1$, $x = 1$, where the true ratio factor is $1/2 \ne \sqrt{1}/\sqrt{2}$.
- **Repaired formalization**: [`theorem_one_cdf`](Papers/arxiv_2305_07434/BranchCutTheoremOne.lean), [`theorem_one_cdf_contour_even`](Papers/arxiv_2305_07434/BranchCutTheoremOne.lean), and [`theorem_one_cdf_contour_odd`](Papers/arxiv_2305_07434/BranchCutTheoremOne.lean).

---

### 4. Section 2.1, Equation `(11)` (`eqn:uni:onepair`, line 742): Real Product of Square Roots Under Coalescence

- **Source location**: `Univariate_integral_reduced.tex:742` (`eqn:uni:onepair`).
- **Discrepancy**: The coalescence limit as $\alpha_r = \theta_{2r} - \theta_{2r-1} \to 0^+$ writes the denominator as $\prod_{2r-1 \ne i \ne 2r}^p \sqrt{\theta_i - \theta_{2r}}$ rather than $\sqrt{\prod_{2r-1 \ne i \ne 2r}^p (\theta_i - \theta_{2r-1})}$. Whenever $r \ge 2$ (for instance $p = 4$, $r = 2$), the terms with $i < 2r - 1$ satisfy $\theta_i - \theta_{2r-1} < 0$, so the real product of square roots vanishes (and the complex principal square-root product carries an inverted sign), whereas the true limit is strictly positive.
- **Formal counterexamples**: [`eq_nine_printed_denom_eq_zero`](Papers/arxiv_2305_07434/CentralComputation.lean), [`eq_nine_printed_rhs_refuted`](Papers/arxiv_2305_07434/CentralComputation.lean), [`eq_nine_printed_refuted_concrete`](Papers/arxiv_2305_07434/CentralComputation.lean) ($p = 4$, $k = 1$, $\theta = ![1, 2, 3, 4]$, $s = 1$), and [`eq_nine_complex_sqrt_sign_mismatch`](Papers/arxiv_2305_07434/CentralComputation.lean).
- **Repaired formalization**: [`tendsto_branchCutIntegral_onepair`](Papers/arxiv_2305_07434/CentralComputation.lean).

---

### 5. Section 2.2, Multiplicity Differentiation (lines 912, 917–920): Endpoint Swaps, Signs, and `s` Scaling

- **Source location**: `Univariate_integral_reduced.tex:912, 917–920` (`§2.2`).
- **Discrepancies**:
  1. Line 912 differentiates $\int_{C_r} e^t / \sqrt{-\prod (\theta_i + t)}\,dt$ (corresponding to $s = 1$), whereas the right-hand side lines 917–920 write $e^{st}$ for general $s$.
  2. Lines 918 ($j = \theta_{2r-1}$) and 920 ($j = \theta_{2r}$) swap the linear numerator factors $(\theta_{2r} + t)$ and $(\theta_{2r-1} + t)$, omit a minus sign on the $j = \theta_{2r}$ branch (at $j = \theta_{2r-1}$ the prefactor is $+(\theta_{2r} - \theta_{2r-1})^{-1}$ with numerator $(\theta_{2r} + t)$, while at $j = \theta_{2r}$ the prefactor is $-(\theta_{2r} - \theta_{2r-1})^{-1}$ with numerator $(\theta_{2r-1} + t)$), and write $-1$ instead of $-s$ inside the bracket.
- **Formal counterexamples**: [`section_two_two_printed_left_refuted`](Papers/arxiv_2305_07434/CentralComputation.lean) ($p = 2, \theta = ![1, 2], s = 1$), [`section_two_two_printed_right_refuted`](Papers/arxiv_2305_07434/CentralComputation.lean) ($p = 2, \theta = ![1, 2], s = 1$), and [`section_two_two_printed_s_mismatch`](Papers/arxiv_2305_07434/CentralComputation.lean) ($p = 3, \theta = ![1, 2, 3], k = 0, j = 2, s = 2$).
- **Repaired formalization**: [`hasDerivAt_branchCutIntegralPlus_of_ne`](Papers/arxiv_2305_07434/CentralComputation.lean), [`hasDerivAt_branchCutIntegralPlus_left`](Papers/arxiv_2305_07434/CentralComputation.lean), [`hasDerivAt_branchCutIntegralPlus_right`](Papers/arxiv_2305_07434/CentralComputation.lean), and the corresponding `fderiv_branchCutIntegralPlus_apply_*` lemmas.

---

### 6. Section 3.2, Matrix Fisher Constant and Log-Partition Gradient (lines 1020, 1036–1038)

- **Source location**: `Univariate_integral_reduced.tex:1020, 1036–1038` (`§3.2`).
- **Discrepancies**:
  1. Line 1020 prints $\int_{SO(3)} e^{\mathrm{tr}(\Phi R)}\,dR = \frac{1}{2} e^{\phi_1 + \phi_2 + \phi_3} \mathcal{C}(\boldsymbol\theta)$ for $\boldsymbol\theta = -2(\phi_1, \phi_2, \phi_3, \phi_1 + \phi_2 + \phi_3)$. With normalized Haar probability measure on $SO(3)$ and standard unnormalized surface measure on $\mathcal{S}^3$ (mass $2\pi^2$), the normalizing factor is $(2\pi^2)^{-1}$ (or $\pi^{-2}$ if $\mathcal{S}^3$ is normalized to mass $2$, never $1/2$), and the exponential factor is $e^{-(\phi_1 + \phi_2 + \phi_3)}$ rather than $e^{+(\phi_1 + \phi_2 + \phi_3)}$.
  2. Lines 1036–1038 propagate the inverted exponential sign into $\nabla_\Phi \log \int_{SO(3)} e^{\mathrm{tr}(\Phi R)}\,dR$, printing $+1 - \frac{2}{\mathcal{C}(\boldsymbol\theta)}\frac{\partial \mathcal{C}(\boldsymbol\theta)}{\partial \theta_i} - \frac{2}{\mathcal{C}(\boldsymbol\theta)}\frac{\partial \mathcal{C}(\boldsymbol\theta)}{\partial \theta_4}$ instead of $-1 - \frac{2}{\mathcal{C}(\boldsymbol\theta)}\frac{\partial \mathcal{C}(\boldsymbol\theta)}{\partial \theta_i} - \frac{2}{\mathcal{C}(\boldsymbol\theta)}\frac{\partial \mathcal{C}(\boldsymbol\theta)}{\partial \theta_4}$.
- **Formal counterexamples**:
  - [`matrixFisher_printed_eq_disproof`](Papers/arxiv_2305_07434/MatrixFisherApplications.lean) refutes line 1020 literally at $\Phi = 0$ ($1 \ne \pi^2$) and proves that no scalar Haar constant $c \in \mathbb{R}$ can make $c \int_{SO(3)} e^{\mathrm{tr}(\Phi R)}\,dR = e^{\phi_1+\phi_2+\phi_3}\mathcal{C}(\boldsymbol\theta)$ hold across both $\Phi = 0$ and $\Phi = \mathrm{diag}(1, 0, 0)$.
  - [`matrixFisher_printed_grad_disproof`](Papers/arxiv_2305_07434/MatrixFisherApplications.lean) proves via $SO(3)$ left Haar symmetry at $\Phi = 0$ that the true log-gradient coordinate vanishes while the printed lines 1036–1038 evaluate to $2$.
- **Repaired formalization**: [`matrixFisherConst_diagonal_eq_bingham`](Papers/arxiv_2305_07434/MatrixFisherApplications.lean), [`hasFDerivAt_log_matrixFisherConst_diag`](Papers/arxiv_2305_07434/MatrixFisherApplications.lean), and [`hasDerivAt_log_matrixFisherConst_diag_coord`](Papers/arxiv_2305_07434/MatrixFisherApplications.lean).

---

### 7. Section 3.3, Equation `(15)` (`eqn:complex:Bingh`, line 1082): Sign Discrepancies in Kent's Formula

- **Source location**: `Univariate_integral_reduced.tex:1082` (`eqn:complex:Bingh`, `§3.3`).
- **Discrepancy**: Equation `(15)` prints two formulas for $\mathcal{C}(\boldsymbol\theta)$ (with product upper limit $p$ instead of $k$): the middle sum includes an extraneous $(-1)^{r+1}$ factor (which already cancels against the negative terms in $\prod_{i \ne r} (\theta_i - \theta_r)$ upon coalescence), while the rightmost sum replaces $(\theta_i - \theta_r)$ by $(\theta_r - \theta_i)$ without $(-1)^{k-1}$, negating the expression whenever $k$ is even.
- **Formal counterexample**: [`complexBingham_kent_printed_disproof`](Papers/arxiv_2305_07434/ComplexBinghamApplications.lean) refutes both printed expressions at $k = 2$, $\theta = ![1, 2]$.
- **Repaired formalization**: [`complexBingham_kent_formula`](Papers/arxiv_2305_07434/ComplexBinghamApplications.lean) (proved for arbitrary distinct real eigenvalues, alongside the coalescence proof [`complexBingham_coalescence_fin_four`](Papers/arxiv_2305_07434/ComplexBinghamApplications.lean)).

---

### 8. Section 3.4, Kent Distribution `p = 3` (lines 1103–1104): Circular Prefactor and Jacobian `i e^{iu}`

- **Source location**: `Univariate_integral_reduced.tex:1103–1104` (`§3.4`).
- **Discrepancy**: Combining Equation `(5)`'s $2\pi^{3/2}$ spherical factor with Theorem 1's anticlockwise Cauchy prefactor $+\frac{\kappa}{2\pi i}$ and dividing by $2 e^{-\theta_1}\sqrt{\pi}$ gives (after shifting $\boldsymbol{\theta}' = (1, 1+\alpha, 1+2\alpha)$) a net circular-contour prefactor $\frac{e}{2i}$; parametrizing the shifted circle $t = -1 - \frac{\alpha}{2} + r e^{iu}$ introduces $dt = i r e^{iu}\,du$ and $e^t = e^{-1 - \alpha/2 + r e^{iu}}$, yielding $\frac{e}{2i} \cdot e^{-1 - \alpha/2} \cdot (i r e^{iu}) = +\frac{r e^{-\alpha/2}}{2} e^{iu}$ and thus $+\frac{r e^{-\alpha/2}}{2} \int_0^{2\pi} \mathrm{Re}\bigl(e^{r e^{iu} + iu} g_0(-\frac{\alpha}{2} + r e^{iu})\bigr)\,du$. Line 1103 instead omits the Jacobian factor $i e^{iu}$, takes $\mathrm{Im}$ rather than $\mathrm{Re}(\cdot\,e^{iu})$, and prints prefactor $-\frac{r e^{-\alpha/2}}{2\pi}$ rather than $+\frac{r e^{-\alpha/2}}{2}$.
- **Formal counterexample**: [`kent_p3_printed_disproof`](Papers/arxiv_2305_07434/DirectionalApplications.lean) shows that at $\theta_1 = 0$, $\alpha = 2$, $\gamma_2 = 0$, $r = 3/2$ (satisfying $0 < \alpha$ and $\alpha/2 < r < \alpha$), conjugation symmetry $u \mapsto 2\pi - u$ forces the printed $\mathrm{Im}$ integral over $[0, 2\pi]$ to vanish identically, making the printed right-hand side strictly negative while the true left-hand side is strictly positive.
- **Repaired formalization**: [`kent_p3_const_repaired`](Papers/arxiv_2305_07434/DirectionalApplications.lean).

---

### 9. Section 4, Theorem 3 (`Theorem:diff`, lines 1363, 1793): Tail Direction, Missing Exponents, and Tilted Signs

- **Source location**: `Univariate_integral_reduced.tex:1363, 1793` (`Theorem:diff`, `§4` and Appendix).
- **Discrepancies**:
  1. Line 1363 states the formula for the right tail $P(X - Y > z \ge 0)$ rather than the cumulative distribution function $P(X - Y \le z)$ (corrected to $P(Z < z)$ in the Appendix on line 1793).
  2. Both line 1363 and line 1793 print square-root factors $\prod \frac{\sqrt{\theta_i}}{\sqrt{\theta_i + \theta_0}} \prod \frac{\sqrt{\theta'_i}}{\sqrt{\theta'_i - \theta_0}}$ missing the multiplicity exponents $n_i/2$ and $n'_i/2$, and negate both noncentral exponential shift terms ($\frac{\gamma_i^2}{4\theta_i} - \frac{\gamma_i^2}{4(\theta_i + \theta_0)}$ instead of $\frac{\gamma_i^2}{4(\theta_i + \theta_0)} - \frac{\gamma_i^2}{4\theta_i}$, and similarly for $\gamma'_i, \theta'_i - \theta_0$). (In addition, lines 1343, 1346, and 1354 print upper index $p$ instead of $p'$ in the second sum/product.)
- **Formal counterexamples**:
  - [`diff_tail_printed_L1363_disproof`](Papers/arxiv_2305_07434/DifferenceChiSquares.lean) refutes line 1363 at $\theta_1 = ![1]$, $n_1 = ![2]$, $\gamma_1 = 0$, $\theta_2 = ![2]$, $n_2 = ![2]$, $\gamma_2 = 0$, $\theta_0 = 1$, $z = 0$ ($2/3 \ne 1/3$).
  - [`diff_cdf_printed_L1793_disproof`](Papers/arxiv_2305_07434/DifferenceChiSquares.lean) refutes line 1793 separately against the missing $n_i/2, n'_j/2$ exponents ($\theta_1 = ![1], n_1 = ![2], \theta_2 = ![3], n_2 = ![2], \gamma_1 = \gamma_2 = 0, \theta_0 = 1, z = 1$, giving $3/4 \ne \sqrt{3}/2$) and the negated noncentral exponential tilt ($\theta_1 = ![1], n_1 = ![1], \gamma_1 = ![2], \theta_2 = ![2], n_2 = ![1], \gamma_2 = 0, \theta_0 = 1, z = 1$, giving $e^{-1/2} \ne e^{1/2}$).
- **Repaired formalization**: [`chiSquaredDiffMeasure_Iic_eq_pdf`](Papers/arxiv_2305_07434/DifferenceChiSquares.lean).

---

### 10. Section 4, Exponential-Difference Corollary (lines 1381, 1388): Extraneous `(-1)^i` and Wrong Sign in `θ'_k - θ_i`

- **Source location**: `Univariate_integral_reduced.tex:1381, 1388` (Corollary to `Theorem:diff`).
- **Discrepancies**:
  1. Both the density formula (line 1381) and the right-tail probability formula (line 1388) write $\theta'_k - \theta_i$ in the denominator instead of $\theta'_k + \theta_i$ (because $g'(-t)$ evaluates at $t = -\theta_i$, turning $\theta'_k - t$ into $\theta'_k + \theta_i$).
  2. Both formulas include an extraneous alternating sign factor $(-1)^i$.
- **Formal counterexample**: [`diff_exp_corollary_printed_disproof`](Papers/arxiv_2305_07434/DifferenceChiSquaresCorollary.lean) refutes both printed lines under both 0-based $(-1)^i$ and 1-based $(-1)^{i+1}$ conventions: first at $\theta_1 = ![1]$, $\theta_2 = ![2]$, $z = 0$ (where the printed formulas give $\pm 2$ vs. $2/3$), and second even after correcting $\theta'_k - \theta_i \mapsto \theta'_k + \theta_i$ at $\theta_1 = ![1, 3]$, $\theta_2 = ![2]$, $z = 1$.
- **Repaired formalization**: [`chiSquaredDiffPDFReal_exp_diff_eq_of_nonneg`](Papers/arxiv_2305_07434/DifferenceChiSquaresCorollary.lean), [`chiSquaredDiffPDFReal_exp_diff_eq_of_nonpos`](Papers/arxiv_2305_07434/DifferenceChiSquaresCorollary.lean), [`chiSquaredDiffMeasure_Ioi_exp_diff_eq`](Papers/arxiv_2305_07434/DifferenceChiSquaresCorollary.lean), and [`chiSquaredDiffMeasure_Iic_exp_diff_eq_of_nonpos`](Papers/arxiv_2305_07434/DifferenceChiSquaresCorollary.lean).

---

### 11. Section 4, Theorem 3 (`Theorem:diff`, line 1352): Divergence of the PDF Contour Formula at `z = 0` When `∑ n_i + ∑ n'_j = 2`

- **Source location**: `Univariate_integral_reduced.tex:1352` (`Theorem:diff`, `§4`).
- **Discrepancy**: Theorem 3 states its contour-integral density representation for $Z = X - Y$ *"at $z \ge 0$"* without a degree condition. Whenever $\sum_{i=1}^p n_i + \sum_{j=1}^{p'} n'_j > 2$ (which automatically holds in the even-odd-indices case and fails in the odd case only when $p = p' = 1$ and $n_1 = n'_1 = 1$), both the convolution density and the unbounded branch-cut contour integral converge at $z = 0$ and agree. When $p = p' = 1$ and $n_1 = n'_1 = 1$ ($\sum n_i + \sum n'_j = 2$), however, the true density diverges logarithmically as $z \to 0^+$, and at $z = 0$ both the defining convolution integral and the unbounded branch-cut jump integral diverge (their Bochner totalizations evaluate to $0$, whereas the vertical bridge integral around $x_{\mathrm{split}}$ remains strictly positive).
- **Formal counterexample**: [`theorem_three_z_zero_deg_two_disproof`](Papers/arxiv_2305_07434/DifferenceChiSquares.lean) verifies all standing Theorem 3 contour hypotheses at $p = p' = 1$, $\theta_1 = ![1]$, $n_1 = ![1]$, $\gamma_1 = 0$, $\theta_2 = ![2]$, $n_2 = ![1]$, $\gamma_2 = 0$, $x_{\mathrm{split}} = -1/2$, $r = \delta = 1/2$, $\nu = 1$, $z = 0$, proves non-integrability of both the convolution integrand on $(0, \infty)$ and the unbounded branch-cut jump on $(-\infty, x_{\mathrm{split}}]$, and proves strict inequality between the left- and right-hand sides.
- **Repaired formalization**: [`chiSquaredDiffPDFReal_eq_contour_even`](Papers/arxiv_2305_07434/DifferenceChiSquaresContour.lean) (for all $z \ge 0$), [`chiSquaredDiffPDFReal_eq_contour_odd_zero`](Papers/arxiv_2305_07434/DifferenceChiSquaresContour.lean) (for $z = 0$ under $\sum n_i + \sum n'_j > 2$), and [`chiSquaredDiffPDFReal_eq_contour_odd_of_nonneg`](Papers/arxiv_2305_07434/DifferenceChiSquaresContour.lean).
