# Comparative Analysis of Jacobi and Gauss–Seidel Iterative Methods (`arXiv:2307.09809`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Pavel Khrapov and Nikita Volkov, *Comparative analysis of Jacobi and Gauss-Seidel iterative methods*.

## Formalization Notes

Source analyzed: `KhrapovVolkovComparativeAnalysis.tex` (`arXiv:2307.09809`; *International Journal of Open Information Technologies*, 12 (2) (2024), 23–34).

Four minor typographical and principal-branch discrepancies were identified in Section 4: three in Section 4.1 (`ThreeUnknownsJacobi.lean`) and one in Section 4.2 (`ThreeUnknownsGaussSeidel.lean`). All four are formalized with compiling Lean 4 counterexamples alongside their corrected statements.

### 1. Omitted `±π` Quadrant Shift in Eq. `(19)` and Real-Phase Deduction on Line 371 (Section 4.1, lines 268 & 369–372)

- **Source statement**: From Eq. `(17)` ($p = -q e^{-i\varphi_1} - e^{2i\varphi_1} = -(r_q e^{i(\varphi_q - \varphi_1)} + e^{2i\varphi_1})$), Eq. `(19)` (line 268) writes:
  $$\arg(p) = \arctan\left(\frac{r_q \sin(\varphi_q - \varphi_1) + \sin(2\varphi_1)}{r_q \cos(\varphi_q - \varphi_1) + \cos(2\varphi_1)}\right),$$
  and lines 369–372 assert that it follows from `(19)` that when $\varphi_q \in \{0, \pm\pi\}$ and $\varphi_1 \in \{0, \pm\pi\}$, $\arg(p) \in \{0, \pm\pi\}$. Because $p$ carries a leading minus sign (canceling in $\operatorname{Im}(p) / \operatorname{Re}(p)$) and the principal arctangent satisfies $\arctan(\cdot) \in (-\pi/2, \pi/2)$, Eq. `(19)` omits the $\pm\pi$ half-plane shift whenever $\operatorname{Re}(p) < 0$ (and is undefined as written when $\operatorname{Re}(p) = 0$), and for $\varphi_q, \varphi_1 \in \{0, \pm\pi\}$ the right-hand side of `(19)` evaluates identically to $\arctan(0) = 0$, missing the $\pm\pi$ case when $p < 0$.
- **Counterexample (`Papers.arxiv_2307_09809.exists_counterexample_jacobi_eq19_line268`)**: Taking $r_2 = r_3 = 1/2$, $\varphi_1 = 0$, $\varphi_2 = \varphi_3 = \pi$ satisfies the first boundary Vieta system `(13)` with $q = -1/4 = (1/4) e^{i\pi}$ ($r_q = 1/4$, $\varphi_q = \pi$) and $p = -3/4 < 0$, so $\arg(p) = \pi$, whereas Eq. `(19)`'s unshifted `arctan` expression evaluates to $\arctan(0) = 0 \neq \pi$.
- **Amended formalization**: `Papers.arxiv_2307_09809.jacobi_first_boundary_eqs` proves both the tangent identity $\operatorname{Im}(p) / \operatorname{Re}(p) = t$ (for $\operatorname{Re}(p) \neq 0$) and the exact piecewise principal-argument formula (`0 < p.re → p.arg = Real.arctan t`, `p.re < 0 → 0 ≤ p.im → p.arg = Real.arctan t + π`, `p.re < 0 → p.im < 0 → p.arg = Real.arctan t - π`), together with the exact real-phase conclusion `p.im = 0 ∧ (p = 0 ∨ p.arg = 0 ∨ p.arg = π)` for $\varphi_q, \varphi_1 \in \{0, \pm\pi\}$ directly from Eq. `(17)`.

### 2. Omitted Imaginary Unit in Eq. `(25)` (Section 4.1, line 315)

- **Source statement**: Comparing $(\lambda - r_1 e^{i\varphi_1})(\lambda - e^{i(\varphi_2 + \varphi_1)})(\lambda - e^{i(-\varphi_2 + \varphi_1)}) = 0$ (Eq. `(24)`, line 308) with $\lambda^3 + p\lambda + q = 0$, Eq. `(25)` (line 315) writes:
  $$e^{2i\varphi_1} + r_1 e^{(\varphi_1 + \varphi_2)} e^{i\varphi_1} + r_1 e^{(\varphi_1 - \varphi_2)} e^{i\varphi_1} = p,$$
  omitting the imaginary unit $i$ in the middle exponents $e^{i(\varphi_1 + \varphi_2)}$ and $e^{i(\varphi_1 - \varphi_2)}$ (whereas Eq. `(24)` on line 308 and Eq. `(27)` on line 324 include $i$, and Eq. `(28)` on line 328 follows from the corrected Eq. `(25)`).
- **Counterexample (`Papers.arxiv_2307_09809.exists_counterexample_jacobi_eq25_line315`)**: Taking $r_1 = 1$, $\varphi_1 = 0$, $\varphi_2 = 2\pi / 3$ gives $(p, q) = (0, -1)$ for $(\lambda - 1)(\lambda - e^{2\pi i / 3})(\lambda - e^{-2\pi i / 3}) = \lambda^3 - 1$, whereas the printed real-exponent sum evaluates to $1 + 2\cosh(2\pi / 3) > 3 \neq 0 = p$.
- **Amended formalization**: `Papers.arxiv_2307_09809.jacobi_second_boundary_vieta` restores the factor `Complex.I` in both exponents (`Complex.exp (Complex.I * (φ₁ + φ₂))` and `Complex.exp (Complex.I * (φ₁ - φ₂))`), from which Eqs. `(28)`–`(33)` follow identically.

### 3. Sign Slip in Parabola Specialization (Section 4.1, line 382)

- **Source statement**: At the specialization $\varphi_1 \in \{0, \pm\pi\}$, line 382 writes that Eq. `(30)` ($p = -q^2 e^{-4i\varphi_1} + e^{2i\varphi_1}$) takes the form:
  $$p = q^2 + 1.$$
  Since $e^{2i\varphi_1} = 1$ and $e^{-4i\varphi_1} = 1$ for $\varphi_1 \in \{0, \pm\pi\}$, Eq. `(30)` actually yields $p = -q^2 + 1$, which is the form used subsequently in Eq. `(34)` (line 394).
- **Counterexample (`Papers.arxiv_2307_09809.exists_counterexample_jacobi_parabola_line382`)**: The nonsingular real $3 \times 3$ matrix
  $$A = \begin{pmatrix} 1 & 1 & 0 \\ -2 & 1 & 1 \\ 1 & 0 & 1 \end{pmatrix}$$
  satisfies $\det A \neq 0$, $a_{ii} = 1 \neq 0$, and $(q, p) = (1, 2)$, so $p = q^2 + 1$ with $|q| = 1 \le 1$; yet $p \neq -q^2 + 1$, $\lambda^3 + 2\lambda + 1 = 0$ has no root of unit modulus $|\lambda| = 1$ (it has real root $\lambda \approx -0.453$ and complex roots of modulus $> 1$), and Jacobi iteration diverges (`¬ ConvergesJacobi`).
- **Amended formalization**: `Papers.arxiv_2307_09809.jacobi_second_boundary_eqs` proves the corrected real boundary equation `p = -(q ^ 2) + 1` at `φ₁ = 0` and `φ₁ = ±π`, matching Eq. `(34)` and `forall_norm_lt_one_cubic_depressed_iff`.

### 4. Omitted `±π` Quadrant Shift in Eq. `(43)` (Section 4.2, line 496)

- **Source statement**: For $d_1 = d / a = -(e^{i\varphi_1} + r_{b_1} e^{i\varphi_2})$ on the Gauss–Seidel boundary `(41)`, Eq. `(43)` (line 496) writes:
  $$\arg(d_1) = \arctan\left(\frac{\sin\varphi_1 + r_{b_1}\sin\varphi_2}{\cos\varphi_1 + r_{b_1}\cos\varphi_2}\right).$$
  Because $d_1$ carries a leading minus sign and $\arctan(\cdot) \in (-\pi/2, \pi/2)$, Eq. `(43)` omits the $\pm\pi$ half-plane shift whenever $\operatorname{Re}(d_1) < 0$.
- **Counterexample (`Papers.arxiv_2307_09809.exists_counterexample_gs_eq43_line496`)**: Taking $a = 1$, $r_2 = r_{b_1} = 1/2$, $\varphi_1 = \varphi_2 = \varphi_{b_1} = 0$ satisfies Eq. `(41)` with $d = -3/2$, $b = 1/2$, and $d_1 = -3/2 < 0$, so $\arg(d_1) = \pi$, whereas Eq. `(43)`'s unshifted `arctan` expression evaluates to $\arctan(0) = 0 \neq \pi$.
- **Amended formalization**: `Papers.arxiv_2307_09809.gs_complex_boundary` proves both the tangent identity $\operatorname{Im}(d_1) / \operatorname{Re}(d_1) = t$ (for $\operatorname{Re}(d_1) \neq 0$) and the exact piecewise principal-argument formula (`0 < d₁.re → d₁.arg = Real.arctan t`, `d₁.re < 0 → 0 ≤ d₁.im → d₁.arg = Real.arctan t + π`, `d₁.re < 0 → d₁.im < 0 → d₁.arg = Real.arctan t - π`).

## Source & Attribution

- **Title**: *Comparative analysis of Jacobi and Gauss-Seidel iterative methods*
- **Author(s)**: Pavel Khrapov, Nikita Volkov
- **Copyright**: Copyright © 2023 Pavel Khrapov, Nikita Volkov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.09809 (`arXiv:2307.09809v1`); International Journal of Open Information Technologies, 12 (2) (2024), 23-34
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalized mathematical definitions, characterizations, boundary derivations, worked examples, and comparisons are proved unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms and zero `sorry`s.

**Scope boundary for empirical and code-figure artifacts:**
- Section 6 reports empirical convergence frequencies across 100,000 uniformly sampled random real matrices on `[-100, 100]` for `n = 2, 3, 4, 5`.
- Section 5 (lines 735–739) includes a figure `codeeng.pdf` displaying a Python script (this auxiliary PDF figure is not present in the staged arXiv LaTeX archive).

Those Monte Carlo simulation counts and external code screenshot are numerical/software implementation artifacts outside formal deduction; every mathematical derivation, convergence region equivalence, complex Bilharz–Hurwitz criterion, degree-reduction theorem, worked example (`Example 1` and `Example 2`), and qualitative comparison across Sections 2–7 is proved formally.

## Module Overview

### General Complex Bilharz–Hurwitz Theory (`PaperLib`)

- `PaperLib.Analysis.Complex.BilharzStability.Basic` — complex left-half-plane stability (`Polynomial.IsLeftHalfPlaneStable`), open unit-disk stability (`Polynomial.IsComplexUnitDiskStable`), the degree-`n` Cayley–Möbius transform (`Polynomial.cayleyHalfPlaneTransform`), imaginary-axis decompositions (`Polynomial.imagAxisRealPoly`, `Polynomial.imagAxisImagPoly`, `Polynomial.bilharzMainPoly`, `Polynomial.bilharzAuxPoly`), parity rules, and the bidirectional Hermite–Biehler Cauchy-index theorem (`Polynomial.isLeftHalfPlaneStable_iff_cauchyIndex_eq`).
- `PaperLib.Analysis.Complex.BilharzStability.HurwitzMatrix` — the `2n × 2n` Bilharz–Hurwitz matrix (`Polynomial.bilharzHurwitzMatrix`), even-order leading principal minors (`Polynomial.bilharzHurwitzDet`), Euclidean minor reduction (`Polynomial.bilharzHurwitzDet_succ_succ`), bidirectional complex Hurwitz stability criteria (`Polynomial.isLeftHalfPlaneStable_iff_bilharzHurwitzDet_pos`, `Polynomial.isComplexUnitDiskStable_iff_bilharzHurwitzDet_pos`), and explicit low-degree witnesses and sharpness counterexamples.

### Paper Formalization (`Papers.arxiv_2307_09809`)

All declarations in `Papers/arxiv_2307_09809/` live inside `namespace Papers.arxiv_2307_09809` and reuse the canonical shared carriers `PaperLib.NumericalAnalysis.LinearAlgebra.Splitting`, `PaperLib.Analysis.Complex.UnitDiskStability`, and `PaperLib.Analysis.Complex.BilharzStability.{Basic,HurwitzMatrix}`:

- [`Papers/arxiv_2307_09809/`](Papers/arxiv_2307_09809/) — root export module importing all five paper leaves.
- [`Papers/arxiv_2307_09809/Criteria.lean`](Papers/arxiv_2307_09809/Criteria.lean) — additive decomposition `A = L + D + R`, trajectory convergence predicates (`ConvergesJacobi`, `ConvergesGaussSeidel`), spectral-radius and characteristic-pencil polynomial equivalences (`jacobiDetPoly`, `gaussSeidelDetPoly`), real Schur-stability bridges, Gauss–Seidel last-row degree reduction (`gaussSeidelReducedPoly`), and qualitative `2 × 2` / `3 × 3` convergence/divergence witnesses.
- [`Papers/arxiv_2307_09809/TwoUnknowns.lean`](Papers/arxiv_2307_09809/TwoUnknowns.lean) — Section 3 analysis of `2 × 2` complex and real linear systems, polar Vieta parametrization, and proof of `ConvergesJacobi A ↔ ConvergesGaussSeidel A`.
- [`Papers/arxiv_2307_09809/ThreeUnknownsJacobi.lean`](Papers/arxiv_2307_09809/ThreeUnknownsJacobi.lean) — Section 4.1 analysis of `3 × 3` Jacobi systems, depressed cubic reduction `(p, q)`, complex Vieta boundary components, real convergence region `-q - 1 < p ∧ q - 1 < p ∧ p < -q ^ 2 + 1`, matrix realizability and parametric line intersection, plus formalization notes counterexamples.
- [`Papers/arxiv_2307_09809/ThreeUnknownsGaussSeidel.lean`](Papers/arxiv_2307_09809/ThreeUnknownsGaussSeidel.lean) — Section 4.2 analysis of `3 × 3` Gauss–Seidel systems, quadratic reduction `(a, d, b)`, complex boundary equations, real convergence region `|d| < |a + b| ∧ |b / a| < 1` and `(q, p)` band bounds, regional containment (`1/8 ≤ b / a < 1` and `1/2 ≤ b / a < 1`), and explicit proofs of `Example 1` and `Example 2`.
- [`Papers/arxiv_2307_09809/ComplexHurwitz.lean`](Papers/arxiv_2307_09809/ComplexHurwitz.lean) — Section 5 general Bilharz–Hurwitz convergence criteria for Jacobi (`2n × 2n`) and reduced Gauss–Seidel (`2(n - 1) × 2(n - 1)`), even/odd parity splitting rules, explicit Cayley–Möbius `6 × 6` cubic Hurwitz matrix identification, and real cubic minor equivalence to Eq. `(34)`.

## Source Correspondence

Source file: `KhrapovVolkovComparativeAnalysis.tex` (`arXiv:2307.09809`).

| Source Section / Equation | Lines | Lean Declarations |
|:--- |:--- |:--- |
| Section 2, `A = L + D + R`, Eq. `(1)` | 85–116 | `strictLowerPart`, `strictUpperPart`, `eq_strictLowerPart_add_diagPart_add_strictUpperPart`, `ConvergesJacobi`, `ConvergesGaussSeidel`, `convergesJacobi_iff_spectralRadius_lt_one`, `convergesGaussSeidel_iff_spectralRadius_lt_one` |
| Section 2, Jacobi determinant criterion Eq. `(2)` | 103–112 | `jacobiDetMatrix`, `jacobiDetPoly`, `jacobiDetPoly_eq_C_prod_mul_charpoly`, `convergesJacobi_iff_forall_det_eq_zero_norm_lt_one`, `convergesJacobi_iff_jacobiDetPoly_roots` |
| Section 2, Gauss–Seidel determinant criterion Eq. `(3)` | 117–126 | `gaussSeidelDetMatrix`, `gaussSeidelDetPoly`, `gaussSeidelDetPoly_eq_C_prod_mul_charpoly`, `convergesGaussSeidel_iff_forall_det_eq_zero_norm_lt_one`, `convergesGaussSeidel_iff_gaussSeidelDetPoly_roots` |
| Section 3.1, Eqs. `(4)`–`(7)` | 131–166 | `jacobiDetMatrix_fin_two_det`, `jacobiDetPoly_fin_two`, `fin_two_polar_vieta`, `jacobiDetMatrix_fin_two_roots_iff`, `convergesJacobi_fin_two_iff`, `convergesJacobi_map_ofReal_fin_two_iff` |
| Section 3.2, Eqs. `(8)`–`(9)` & `2 × 2` equivalence | 167–189 | `gaussSeidelDetMatrix_fin_two_det`, `gaussSeidelDetPoly_fin_two`, `gaussSeidelReducedDetMatrix_fin_two_det`, `convergesGaussSeidel_fin_two_iff`, `convergesJacobi_fin_two_iff_convergesGaussSeidel` |
| Section 4.1, Eqs. `(10)`–`(11)` | 194–213 | `jacobiDetMatrix_fin_three_det`, `jacobiDetPoly_fin_three`, `jacobiParamP`, `jacobiParamQ`, `jacobiRealParamP`, `jacobiRealParamQ`, `jacobiDetMatrix_fin_three_root_iff` |
| Section 4.1, first boundary Eqs. `(12)`–`(23)` & lines 369–372 | 218–291, 369–372 | `jacobi_first_boundary_vieta`, `jacobi_first_boundary_eqs` |
| Section 4.1, second boundary Eqs. `(24)`–`(33)` | 307–368 | `jacobi_second_boundary_vieta`, `jacobi_second_boundary_eqs` |
| Section 4.1, Eq. `(34)` real convergence region | 380–402 | `forall_norm_lt_one_cubic_depressed_iff`, `convergesJacobi_map_ofReal_fin_three_iff`, `exists_unit_norm_root_on_jacobi_boundary` |
| Section 4.1, Eqs. `(35)`–`(36)` realizability | 403–434 | `exists_fin_three_real_matrix_of_jacobiParams`, `jacobiParam_line_param` |
| Section 4.1, lines 268/371, 315 & 382 formalization notes | 268, 315, 371, 382 | `exists_counterexample_jacobi_eq19_line268`, `exists_counterexample_jacobi_eq25_line315`, `exists_counterexample_jacobi_parabola_line382` |
| Section 4.2, Eqs. `(37)`–`(38)` quadratic reduction | 436–454 | `gsParamA`, `gsParamD`, `gsParamB`, `gaussSeidelDetMatrix_fin_three_det`, `gaussSeidelReducedDetMatrix_fin_three_det` |
| Section 4.2, Eqs. `(39)`–`(43)` complex Vieta, boundary & line 496 formalization note | 456–497 | `gs_complex_vieta`, `gs_complex_boundary`, `exists_counterexample_gs_eq43_line496` |
| Section 4.2, Eqs. `(44)`–`(47)` real region & comparison | 498–554 | `gsParamD_eq_add_mul_sub`, `forall_norm_lt_one_quadratic_ne_zero_iff`, `forall_norm_lt_one_quadratic_neg_disc_iff`, `convergesGaussSeidel_map_ofReal_fin_three_iff`, `convergesGaussSeidel_map_ofReal_fin_three_qp_iff`, `gs_band_bounds`, `convergesGaussSeidel_of_convergesJacobi_of_ratio_ge_one_eighth`, `convergesGaussSeidel_of_convergesJacobi_of_ratio_ge_half` |
| Section 4.2, Examples 1 and 2 | 556–613 | `example1_gs_contains_jacobi`, `example2_jacobi_not_gs` |
| Section 5, Eqs. `(48)`–`(49)` & parity | 617–685 | `jacobiDetPoly_isComplexUnitDiskStable_iff`, `convergesJacobi_iff_bilharzHurwitzDet_pos`, `cayley_bilharzPoly_even`, `cayley_bilharzPoly_odd` |
| Section 5, cubic `6 × 6` Hurwitz matrix & real minors | 686–734 | `cayley_cubicDepressed`, `monic_cayley_cubicDepressed`, `cubicDepressed_bilharzPoly_eq`, `bilharzHurwitzMatrix_cubicDepressed_apply`, `bilharzHurwitzDet_cubicDepressed_real_minors`, `bilharzHurwitzDet_cubicDepressed_real_iff_jacobi_region` |
| Section 5, Gauss–Seidel degree reduction `n - 1` | 741 | `gaussSeidelReducedPoly`, `gaussSeidelDetPoly_eq_X_mul_reduced`, `jacobiDetPoly_natDegree_eq_gaussSeidelReducedPoly_add_one`, `gaussSeidelReducedPoly_isComplexUnitDiskStable_iff`, `convergesGaussSeidel_iff_bilharzHurwitzDet_pos` |
| Sections 6–7, qualitative claims | 743–772 | `exists_converges_and_diverges_fin_two`, `exists_convergesGaussSeidel_and_not_convergesJacobi_fin_three`, `exists_convergesJacobi_and_not_convergesGaussSeidel_fin_three` |

## Verification

Verified on frozen `HEAD` under Lean `v4.36.0`:
- `lake build --no-ansi -q PaperLib.Analysis.Complex.BilharzStability.Basic PaperLib.Analysis.Complex.BilharzStability.HurwitzMatrix 'Papers.arxiv_2307_09809'`
- `lake exe runLinter --no-build PaperLib.Analysis.Complex.BilharzStability.Basic PaperLib.Analysis.Complex.BilharzStability.HurwitzMatrix 'Papers.arxiv_2307_09809'`
- `lake exe module-system PaperLib.Analysis.Complex.BilharzStability.Basic PaperLib.Analysis.Complex.BilharzStability.HurwitzMatrix 'Papers.arxiv_2307_09809'`
- `lake exe axioms --module PaperLib.Analysis.Complex.BilharzStability.Basic`
- `lake exe axioms --module PaperLib.Analysis.Complex.BilharzStability.HurwitzMatrix`
- `lake exe axioms --module 'Papers.arxiv_2307_09809'`
