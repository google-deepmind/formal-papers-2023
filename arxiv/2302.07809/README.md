# Formalization of `arXiv:2302.07809v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Constantin Bacuta, Daniel Hayes, and Tyler O'Grady, *Notes on Finite Element Discretization for a Model Convection-Diffusion Problem* (`arXiv:2302.07809v1`, `NotesArxivFE4CD-V2.tex`).

## Source & Attribution

- **Title**: *Notes on Finite Element Discretization for a Model Convection-Diffusion Problem*
- **Author(s)**: Constantin Bacuta, Daniel Hayes, Tyler O'Grady
- **Copyright**: Copyright © 2023 Constantin Bacuta, Daniel Hayes, Tyler O'Grady (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.07809 (`arXiv:2302.07809`, formalized version: `arXiv:2302.07809v1`); arXiv math.NA
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Mathematical coverage**: All compiled definitions, formulations, propositions, theorems, corollaries, matrix reductions, discrete inf–sup estimates, Green's function stability bounds, and $L^2$ interpolation bounds from Sections 1–4, Section 6 (data splitting `f = (f - \overline{f}) + \overline{f}`), and Appendix Sections 7.1–7.2 of `NotesArxivFE4CD-V2.tex` (`arXiv:2302.07809v1`) are formalized on canonical `Mathlib`, `TauCeti`, and `PaperLib` Sobolev and finite-element carriers.
- **Statement discrepancies & repairs**: Four source statement discrepancies found in `NotesArxivFE4CD-V2.tex` (Section 4.3 Eq. (4.22) and line-922 intermediate calculation, Section 4.4 Eq. (4.26) missing `\varepsilon \lesssim h` hypothesis, and the final index of `F_{SD}`) have compiling counterexample theorems, sharp repairs, and non-vacuity witnesses documented in [Formalization Notes](#formalization-notes).
- **Excluded empirical / commented sections**: Section 5 (`Numerical experiments`: Figures 1–10, `fig:LinearDino`, `fig:LinearvsSPLS`, and numerical tables `table:Test1`, `table:Test1.5`, `table:Test1.5P2`, `table:Test2`, `table:Test3`) consists of empirical simulation outputs and qualitative commentary, while the commented-out `lemma:op` block in Section 2 is uncompiled; the mathematical mechanisms discussed in Section 5–6 (odd/even reduced-system decoupling, bubble stabilization, data splitting, and zero-mean $L^2$ interpolation) are formalized.

## Module Architecture

### Reusable Library Module (`PaperLib/`)

- `PaperLib/NumericalAnalysis/FiniteElement/SaddlePoint/LeastSquares.lean`: General Hilbert-space compatible inf–sup well-posedness (`existsUnique_of_compatible_infSup`, `compatibleSolution`), saddle-point equivalence (`compatible_eq_saddlePoint_iff`), Petrov–Galerkin kernel compatibility (`existsUnique_pg_of_discreteInfSup_of_ker_subset`), Saddle Point Least Squares (SPLS) unique solvability and sharp error bounds (`existsUnique_spls`, `spls_error_bounds`, `spls_error_bounds_with_form`), and non-degenerate witnesses.

### Paper Modules (`namespace Papers.arxiv_2302_07809`)

- `Papers/arxiv_2302_07809/`: Root export module importing all ten paper modules.
- `Papers/arxiv-2302.07809/Defs.lean`: Continuous Sobolev space `H01` (`TauCeti.D1p0 volume ⟨Ioo 0 1, isOpen_Ioo⟩ 2`), continuous representative `h01Rep`, bilinear forms (`h01InnerForm`, `convectionForm`, `convDiffForm`), `L^2` forcing `l2Forcing`, and PDE/variational predicates (`IsVariational1D`, `IsSimplified1D`, `IsReducedIVP1D`, `IsReducedFinalIVP1D`, `IsClassicalSolution1D`, `IsMultiDimRDWeak`).
- `Papers/arxiv-2302.07809/MeshDefs.lean`: Uniform 1D mesh, `C^0-P^1` and `C^0-P^2` trial/test spaces (`p1Subspace`, `p2Subspace`, `pgTestSubspace`, `pgWeightedTestSubspace`), stiffness/convection matrices (`stiffnessMatrixS`, `convectionMatrixC`), load vectors, and streamline-diffusion forms and norms.
- `Papers/arxiv-2302.07809/AbstractSPLS.lean`: Multi-dimensional reaction-diffusion coercivity and well-posedness (Section 1), abstract mixed/SPLS well-posedness and sharp error bounds (Sections 2–3: Proposition 2.1, Theorem 3.1), 1D `H_0^1(0, 1)` variational instantiation, and Section 6 mean-zero/constant data splitting (`variationalSolution1D_split`).
- `Papers/arxiv-2302.07809/Linear1D.lean`: Standard $C^0$-$P^1$ finite element discretization (Section 4.1 Eqs. (4.1)–(4.2)), exact stiffness/convection assembly, Lax–Milgram well-posedness, and `constOneL2` load evaluation.
- `Papers/arxiv-2302.07809/ReducedSystem1D.lean`: Simplified and reduced 1D problems (Section 4.1 Eqs. (4.3), (4.4), (4.10)), odd/even decoupling of `C U = F`, forward/backward solution formulas, midpoint-rule correspondence, and even-`n` singularity/non-uniqueness.
- `Papers/arxiv-2302.07809/SPLS1D.lean`: Continuous and discrete $(P^1\text{–}P^2)$-SPLS formulations (Section 4.2 Eqs. (4.11), (4.12), (4.13)), bubble orthogonality, discrete inf–sup condition for the pure-convection case (`p1_p2_convectionForm_infSup`), and error bounds.
- `Papers/arxiv-2302.07809/PetrovGalerkin1D.lean`: Bubble-enriched upwinding Petrov–Galerkin method (Section 4.3 Eqs. (4.14)–(4.22)), bubble properties Eq. (4.16), energy identity Eq. (4.21), counterexamples to the line-922 and Eq. (4.22) typos, and the repaired linear system.
- `Papers/arxiv-2302.07809/StreamlineDiffusion1D.lean`: Streamline-diffusion (SD) discretization (Section 4.4 Eqs. (4.23)–(4.26)), equivalence condition Eq. (4.25) with Petrov–Galerkin, load-vector boundary-index clarification, counterexample to Eq. (4.26) without `\varepsilon \lesssim h`, unconditional error bound, repaired `O(h^{3/2})` estimate under `\varepsilon \le C_0 h`, and non-vacuity witness.
- `Papers/arxiv-2302.07809/GreenStability.lean`: Appendix Section 7.1 Green's function `G(x, s)` (Eqs. (7.1), (7.2)), classical/variational equivalence, pointwise maximum-principle and `L^1`/`L^2`/`L^\infty` stability bounds (Theorem 7.1), uniform derivative bound `|u'(x)| ≤ ‖f‖_\infty` for zero-mean forcing (Theorem 7.2), and second-derivative bound Eq. (7.3) (Corollary 7.3).
- `Papers/arxiv-2302.07809/InterpolationEstimates.lean`: Appendix Section 7.2 `L^2` interpolation estimates for `fullP1Interp` (Eqs. (7.4), (7.5), and Proposition 7.4: Eqs. (7.6), (7.7)), zero-mean Poincaré–Wirtinger Eq. (7.8), and `O(h^2)` bounds (Eqs. (7.9), (7.10)–(7.11)).

## Formalization Notes

**Source**: Constantin Bacuta, Daniel Hayes, Tyler O'Grady, *Notes on Finite Element Discretization for a Model Convection-Diffusion Problem*, `arXiv:2302.07809v1` (`NotesArxivFE4CD-V2.tex`).

All counterexamples, repairs, and non-vacuity witnesses below are formalized in Lean 4 inside `namespace Papers.arxiv_2302_07809` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Discrete Petrov–Galerkin Matrix Coefficient (`Eq. (4.22)`, `NotesArxivFE4CD-V2.tex:931–933`)

- **Compiled statement**: Equation (4.22) prints the discrete upwinding Petrov–Galerkin linear system as
  $$\left(\left(\frac{\varepsilon}{h} + \frac{2h}{3}\right) S + C\right) U = F_{PG}.$$
- **Statement discrepancy**: In the preceding reduced variational identity Eq. (4.20) (`NotesArxivFE4CD-V2.tex:911–913`), the diffusion–bubble bilinear term is $(\varepsilon + 2h/3)(u'_h, w'_h) + (u'_h, w_h)$. Expressing $(u'_h, w'_h) = \frac{1}{h} V^T S U$ via the scaled stiffness matrix $S$ divides $\varepsilon + 2h/3$ by $h$, yielding $\frac{\varepsilon}{h} + \frac{2}{3}$ rather than $\frac{\varepsilon}{h} + \frac{2h}{3}$.
- **Counterexamples & sharp repair** (`Papers/arxiv-2302.07809/PetrovGalerkin1D.lean`):
  - `Papers.arxiv_2302_07809.exists_counterexample_paper_1d_PG_ls`: explicit counterexample at `n = 2`, `ε = 1`, `f = constOneL2`, and `U = fun _ ↦ 3 / 32`, where `∑ i, U i • hatBasisH01 n i` solves Eq. (4.15) (`IsDiscretePG1D`) while `((ε / meshStep n + 2 * meshStep n / 3) • stiffnessMatrixS n + convectionMatrixC n) *ᵥ U ≠ pgLoadVec n f`.
  - `Papers.arxiv_2302_07809.not_paper_1d_PG_ls`: universal refutation of the Eq. (4.22) equivalence with the `2h / 3` term.
  - `Papers.arxiv_2302_07809.isDiscretePG1D_sum_iff_matrixEq`, `Papers.arxiv_2302_07809.isDiscretePG1D_iff_matrixEq`, `Papers.arxiv_2302_07809.bijective_mulVec_pgMatrix`, and `Papers.arxiv_2302_07809.isUnit_det_pgMatrix`: prove the repaired matrix equivalence `((ε / meshStep n + 2 / 3) • stiffnessMatrixS n + convectionMatrixC n) *ᵥ U = pgLoadVec n f` and its invertibility whenever `0 < ε + 2 * meshStep n / 3`.

### 2. Intermediate Bubble Energy Identity (`NotesArxivFE4CD-V2.tex:922`)

- **Compiled statement**: In deriving Eq. (4.21), line 922 writes
  $$(w'_h, w'_h) + \frac{16}{3} \sum_{i=1}^n \left(\int_{x_{i-1}}^{x_i} (w'_h)^2 \right)^2 = (w'_h, w'_h) + \frac{16}{3} (w'_h, w'_h).$$
- **Statement discrepancy**: From line 921 (`(w'_h, w'_h) + (16h / 3) \sum_{i=1}^n ((\beta_i - \beta_{i-1}) / h)^2`) and $\int_{x_{i-1}}^{x_i} (w'_h)^2\,dx = h ((\beta_i - \beta_{i-1}) / h)^2$, substituting the cell integral cancels the factor of $h$ without squaring $\int_{x_{i-1}}^{x_i} (w'_h)^2$. Thus the middle sum should omit the outer exponent `2`. The resulting final identity Eq. (4.21) (`|v_h|^2 = (19 / 3) |w_h|^2`) holds as stated.
- **Counterexample & proved downstream identity** (`Papers/arxiv-2302.07809/PetrovGalerkin1D.lean`):
  - `Papers.arxiv_2302_07809.not_sum_sq_cellIntegral_eq_norm_sq`: refutes `\sum_{i=1}^n (\int_{x_{i-1}}^{x_i} (w'_h)^2)^2 = |w_h|^2` at `n = 2`, `w_h = hatBasisH01 2 0` (LHS `= 8 ≠ 4 =` RHS).
  - `Papers.arxiv_2302_07809.norm_pgBubblePart_sq` and `Papers.arxiv_2302_07809.norm_add_pgBubblePart_sq`: prove `‖pgBubblePart n w_h‖ ^ 2 = (16 / 3) * ‖w_h‖ ^ 2` and Eq. (4.21) (`‖w_h + pgBubblePart n w_h‖ ^ 2 = (19 / 3) * ‖w_h‖ ^ 2`).

### 3. Step-Size Regime for Streamline-Diffusion `O(h^{3/2})` Estimate (`Eq. (4.26)`, `NotesArxivFE4CD-V2.tex:997–999`)

- **Compiled statement**: With $\delta = 2h/3$ and $\|v\|_{sd}^2 = (\varepsilon + \delta)|v|^2$, Eq. (4.26) states
  $$\|u - u_h\|_{sd} \leq c_{sd}\, h^{3/2} \|u''\|.$$
- **Statement discrepancy**: In the diffusion-resolved regime where $\varepsilon > 0$ is fixed and $h \to 0$, best-approximation in the $H^1$ seminorm scales like $O(h)$ rather than $O(h^{3/2})$, so $\|u - u_h\|_{sd} = \sqrt{\varepsilon + 2h/3} |u - u_h|_{H^1}$ is bounded below by a positive multiple of $\sqrt{\varepsilon}\, h \|u''\|$ and cannot satisfy a universal $c_{sd} h^{3/2} \|u''\|$ bound independent of $\varepsilon$ and $n$. Adding the convection-dominated regime hypothesis $\varepsilon \leq C_0 h$ yields the $O(h^{3/2})$ rate with an explicit constant depending only on $C_0$.
- **Counterexample, unconditional bound, repair & non-vacuity** (`Papers/arxiv-2302.07809/StreamlineDiffusion1D.lean`):
  - `Papers.arxiv_2302_07809.not_universal_sd_error_bound_without_eps_le_h`: proves no constant `c_sd` exists independent of `n ≥ 2` and `ε > 0` satisfying Eq. (4.26) (constructed on `u(x) = x(1 - x)` with `ε = 1` as `n → ∞`).
  - `Papers.arxiv_2302_07809.sdNorm_sub_le_unconditional`: sharp unconditional bound holding for all `1 ≤ n` and `0 ≤ ε`, giving explicit `√(ε + d)(h/π) + ε√d + (h^2/π)/√(ε + d)` dependence.
  - `Papers.arxiv_2302_07809.sdNorm_sub_le_of_eps_le`: repaired `O(h^{3/2})` error estimate under `ε ≤ C₀ * meshStep n`.
  - `Papers.arxiv_2302_07809.exists_sd1d_nonvacuity_witness`: verifies that all hypotheses of `sdNorm_sub_le_of_eps_le` hold jointly on a non-degenerate `W^{2,2}(0, 1)` quadratic solution with `u_h01 ≠ u_h` and `‖u''‖ > 0` for all `2 ≤ n`.

### 4. Streamline-Diffusion Load Vector `F_{SD}` Last Basis Index (`NotesArxivFE4CD-V2.tex:1005–1008`)

- **Compiled statement**: In comparing load vectors, the second column vector in $F_{SD} \in \mathbb{R}^{n-1}$ is displayed as $[(f, \varphi'_1), (f, \varphi'_2), \dots, (f, \varphi'_n)]^T$.
- **Statement discrepancy**: The trial and test space $V_h = \mathrm{span}\{\varphi_1, \dots, \varphi_{n-1}\} \subset H_0^1(0, 1)$ has dimension $n - 1$, and its entries pair $f$ with the interior hat basis functions $\varphi_1, \dots, \varphi_{n-1}$; the boundary hat function $\varphi_n$ satisfies $\varphi_n(1) = 1 \neq 0$ and does not belong to $V_h$. Thus the final entry of the derivative vector is $(f, \varphi'_{n-1})$.
- **Formalized declarations** (`Papers/arxiv-2302.07809/MeshDefs.lean` & `Papers/arxiv-2302.07809/StreamlineDiffusion1D.lean`):
  - `Papers.arxiv_2302_07809.sdLoadVec` indexes interior basis elements via `i : Fin (n - 1)` (`hatBasisH01 n i`).
  - `Papers.arxiv_2302_07809.hatFun_right_boundary_eq_one`: proves `hatFun n n 1 = 1` (`1 ≤ n`).
  - `Papers.arxiv_2302_07809.sdLoadVec_const_one`: proves `sdLoadVec n constOneL2 i = meshStep n` for every interior index `i : Fin (n - 1)`.
