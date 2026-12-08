# Boundedness in $L_p$ Spaces for the Hartley–Fourier Convolutions Operator and Their Applications

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Trinh Tuan, *"Boundedness in $L_p$ spaces for the Hartley-Fourier
convolutions operator and their applications"*, `arXiv:2306.12378v3` (compiled LaTeX source
`edited_Boundedness_Lp_for_Hartley_Fourier_convolutions.tex`).

## Source & Attribution

- **Title**: *Boundedness in $L_p$ spaces for the Hartley-Fourier convolutions operator and their applications*
- **Author(s)**: Trinh Tuan
- **Copyright**: Copyright © 2023 Trinh Tuan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.12378 (`arXiv:2306.12378v3`); DOI: https://doi.org/10.1007/s10958-023-06422-0; Journal of Mathematical Sciences (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Coverage

- **Axiom footprint**: Every declaration across `Papers/arxiv_2306_12378/` and the supporting
  reusable library module `PaperLib/Analysis/Fourier/WienerResolvent.lean` relies strictly on
  standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Coverage**: All compiled definitions, propositions, lemmas, theorems, corollaries, remarks,
  and Section 5 numerical examples in `arXiv:2306.12378v3` are formalized on canonical
  `Mathlib`, `TauCeti`, and `PaperLib` carriers (`MeasureTheory.Lp`, `MeasureTheory.MemLp`,
  `MeasureTheory.eLpNorm`, `MeasureTheory.Integrable`, `Measure.withDensity`, `Real.fourierIntegral`,
  `TauCeti.Analysis.Convolution.Young`, `TauCeti.Analysis.Fourier.ExpNegAbs`,
  `PaperLib.Analysis.Fourier.PaleyWienerConvex`, and
  `PaperLib.Analysis.Fourier.WienerResolvent`).
- **Statement discrepancies**: Four compiled-source statement discrepancies are documented under
  [`## Formalization Notes`](#formalization-notes), each paired with compiling Lean counterexamples
  on genuine carriers and sharp repaired theorems proved under standard Lean axioms.

## Module Overview

| Module | Mathematical Content |
| :--- | :--- |
| [`PaperLib/Analysis/Fourier/WienerResolvent.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Fourier/WienerResolvent.lean) | Paper-independent $L^1(E, \mathbb{C})$ convolution Banach algebra `MeasureTheory.AddL1ConvAlgebra`, Gelfand character classification, and Wiener's $1 + \mathcal{F}f(\xi) \ne 0$ resolvent theorem |
| [`Defs.lean`](Papers/arxiv_2306_12378/Defs.lean) | Normalized Fourier & Hartley transforms ($H_1, H_2$), Eqs. `(2.2)`–`(2.3)`, $L^1$ uniqueness, `hartleyFourierConv`, `hartleyConv`, Proposition 2.1, Lemma 2.2, exponential kernel `stdExpKernel`, weighted $L_p$ & $L_1(\mathbb{R}, e^{\|x\|})$ |
| [`YoungInequalities.lean`](Papers/arxiv_2306_12378/YoungInequalities.lean) | Subsections 3.1–3.2: Theorems 3.1–3.4, Corollaries 3.1–3.2, Eq. `(3.13)`, and $r = \infty$ bounds for both convolutions |
| [`WeightedBoundedness.lean`](Papers/arxiv_2306_12378/WeightedBoundedness.lean) | Subsection 3.3: `hartleyAbsWeightConv`, repaired Saitoh-type Theorem 3.5 and Corollary 3.3, Hartley–Fourier analogues, and compiling counterexamples |
| [`NormedRingTitchmarsh.lean`](Papers/arxiv_2306_12378/NormedRingTitchmarsh.lean) | Subsection 4.1: `L1HartleyFourier` (`NonUnitalNonAssocRing`), associativity counterexample & mixed/even repairs, `L1Hartley` (`NonUnitalNormedCommRing`), `stripOne` analytic extensions, and Titchmarsh theorems (Theorem 4.2) |
| [`IntegralEquations.lean`](Papers/arxiv_2306_12378/IntegralEquations.lean) | Lemma 2.1 (Wiener–Lévy for Fourier & Hartley), Fredholm (Theorem 4.3), `greenOp` calculus, Barbashin (Theorem 4.4), and Cauchy-type IVP (Theorem 4.5 & continuous-data extension) |
| [`Examples.lean`](Papers/arxiv_2306_12378/Examples.lean) | Remarks 2–5 solution bounds, counterexample to Remark 4, Section 5 Examples 5.1–5.3, non-$C^2$ disproof for `stdExpKernel`, and $C^2$ Gaussian witness `smoothGaussian` |
| [`Papers/arxiv_2306_12378/`](Papers/arxiv_2306_12378/) | Public umbrella importing all six paper modules |

## Source-to-Lean Correspondence

| Compiled Source Item | Key Lean Declarations (`Papers.arxiv_2306_12378`) |
| :--- | :--- |
| Section 2, Eqs. `(2.1)`–`(2.3)` | `cas`, `HartleyKind`, `fourierTransform`, `hartleyTransform`, `hartley1`, `hartley2`, `hartleyTransform_eq_fourierTransform`, `fourierTransform_eq_hartleyTransform` |
| Definitions 1–2 & Proposition 2.1 | `hartleyFourierConv`, `hartleyConv`, `integrable_hartleyFourierConv`, `hartley1_hartleyFourierConv`, `integrable_hartleyConv`, `hartleyTransform_hartleyConv`, `hartleyConv_comm_ae` |
| Lemma 2.1 | `MeasureTheory.Integrable.exists_fourier_eq_div_one_add_iff` (`WienerResolvent`), `wiener_levy_fourierTransform`, `wiener_levy_hartleyTransform` |
| Lemma 2.2, Eqs. `(2.10)`–`(2.11)` | `hartleyTransform_deriv_deriv`, `hartleyTransform_one_sub_deriv_deriv_hartleyConv`, `hartley1_one_sub_deriv_deriv_hartleyFourierConv` |
| Section 2 weighted spaces | `weightedMeasure`, `lpNorm`, `weightedLpNorm`, `lpNorm_rpow_eq_integral_norm_rpow`, `weightedLpNorm_rpow_eq_integral` |
| Subsection 3.1: Theorem 3.1, Corollary 3.1, Theorems 3.2–3.3 | `young_trilinear_hartleyFourierConv`, `memLp_hartleyFourierConv`, `young_hartleyFourierConv_lp_le`, `young_hartleyFourierConv_l1_le`, `norm_hartleyFourierConv_le`, `eLpNorm_top_hartleyFourierConv_le` |
| Subsection 3.2: Theorem 3.4, Corollary 3.2, Eq. `(3.13)`, $r=\infty$ | `young_trilinear_hartleyConv`, `memLp_hartleyConv`, `young_hartleyConv_lp_le`, `young_hartleyConv_l1_le`, `norm_hartleyConv_le`, `eLpNorm_top_hartleyConv_le` |
| Subsection 3.3: Theorem 3.5, Corollary 3.3 | `hartleyAbsWeightConv`, `saitoh_hartleyConv_absWeight_le`, `saitoh_hartleyConv_even_weight_le`, `saitoh_hartleyFourierConv_absWeight_le`, `weighted_hartleyConv_lp_le`, `weighted_hartleyFourierConv_lp_le` |
| Subsection 4.1: Definition 3, Theorem 4.1, $\ast_H$ algebra | `L1HartleyFourier`, `rescaledL1Norm_mul_le`, `exists_mul_ne_comm_l1HartleyFourier`, `exists_not_mul_assoc_l1HartleyFourier`, `hartleyFourierConv_assoc_fourierConv`, `mul_assoc_of_even_l1HartleyFourier`, `not_exists_unit_l1HartleyFourier`, `L1Hartley`, `not_exists_unit_l1Hartley` |
| Subsection 4.1: Definition 4, Theorem 4.2 | `MemExpWeightedL1`, `expWeightedL1Norm`, `stripOne`, `complexFourierTransform`, `complexHartley1Transform`, `titchmarsh_hartleyFourierConv_ae`, `titchmarsh_hartleyFourierConv`, `titchmarsh_hartleyConv_ae`, `titchmarsh_hartleyConv` |
| Subsection 4.2: Theorem 4.3 | `exists_unique_fredholm_l1` |
| Subsection 4.2: Remark 2 | `fredholm_solution_lr_le`, `fredholm_solution_linfty_le` |
| Subsection 4.3: Theorem 4.4 | `greenOp`, `hartleyTransform_one_sub_deriv_deriv_hartleyConv_stdExpKernel`, `exists_unique_barbashin_l1` |
| Subsection 4.3: Remarks 3–4 | `barbashin_solution_lr_le` (Remark 3), `barbashin_solution_weighted_lp_le` (repaired Remark 4), `counterexample_remark3_as_printed` (refutes printed Remark 4) |
| Subsection 4.4: Theorem 4.5 | `IsCauchyTypeSolution`, `existsUnique_cauchyTypeSolution`, `existsUnique_cauchyTypeSolution_of_continuous` |
| Subsection 4.4: Remark 5 | `cauchyTypeSolution_ls_le` |
| Section 5: Examples 5.1, 5.2, 5.3 | `stdExpKernel`, `resolventExpKernel`, `example51Solution`, `example51_unique_l1_solution`, `example52Solution`, `example52_unique_l1_solution`, `example52_lp_le`, `example53Solution`, `example53_unique_solution`, `example53_ls_le`, `smoothGaussian_cauchyType_witness` |

## Formalization Notes

All references below are to the compiled LaTeX source of `arXiv:2306.12378v3`
(`edited_Boundedness_Lp_for_Hartley_Fourier_convolutions.tex`). Each source discrepancy has a
compiling Lean counterexample or disproof on genuine function-space carriers satisfying the
paper's standing assumptions, together with a sharp repaired theorem proved under standard Lean
axioms; all downstream results and Section 5 examples are proved.

### 1. Theorem 3.5 (Eq. `(3.14)`)

- **Source location (`arXiv:2306.12378v3`)**: Section 3.3, Theorem 3.5, Eq. `(3.14)`
  (`edited_Boundedness_Lp_for_Hartley_Fourier_convolutions.tex:400–405`; proof Eq. `(3.15)` at
  line 412, Eq. `(3.16)` at line 431, and final step at lines 441–443).
- **Mathematical note**:
  1. The printed weight factor $\rho_1 \ast_H \rho_2$ contains the minus sign $-\rho_2(-x - y)$ in
     Definition 2 (Eq. `(2.5)`), whereas the proof replaces it by the positive four-term kernel
     $\rho_1(y)\bigl(\rho_2(x + y) + \rho_2(x - y) + \rho_2(-x + y) + \rho_2(-x - y)\bigr)$ in
     $\mathscr{T}^{1-p}_{(x,y)}$ at `edited_Boundedness_Lp_for_Hartley_Fourier_convolutions.tex:423`
     (after writing $-\rho_2(-x - y)$ inside $|\int \dots|^{1 - p}$ in Eq. `(3.15)` at line 412).
     Consequently, even for continuous strictly positive integrable weights $\rho_1, \rho_2 > 0$,
     $\rho_1 \ast_H \rho_2$ can vanish and take negative values.
  2. Raising the $L_p$-norm to the $p$-th power gives the factor $\sqrt{2/\pi}$ at lines 441–443;
     taking $1/p$-th powers yields $\bigl(\sqrt{2/\pi}\bigr)^{1/p}$ rather than $\sqrt{2/\pi}$
     (for $p > 1$, $\sqrt{2/\pi} < (\sqrt{2/\pi})^{1/p}$).
- **Lean counterexamples & repaired theorems**:
  - `Papers.arxiv_2306_12378.counterexample_saitoh_hartleyConv_sign`
    ([`WeightedBoundedness.lean`](Papers/arxiv_2306_12378/WeightedBoundedness.lean)): exhibits continuous positive
    integrable weights $\rho_1(y) = e^{-10|y-1|}$ and $\rho_2(z) = e^{-10|z+2|}$ satisfying
    $(\rho_1 \ast_H \rho_2)(1) < 0$ and $(\rho_1 \ast_H \rho_2)(x_0) = 0$ for some $x_0 \in [0,1]$.
  - `Papers.arxiv_2306_12378.counterexample_saitoh_unrooted_constant`
    ([`WeightedBoundedness.lean`](Papers/arxiv_2306_12378/WeightedBoundedness.lean)): at $p = 5$ with even positive
    integrable weights $\rho_1 = \rho_2 = e^{-|x|}$ (for which $\rho_1 \ast_H \rho_2 > 0$
    everywhere) and $F_1 = F_2 \equiv 1$, the strict reverse inequality holds against the un-rooted
    constant $\sqrt{2/\pi}$.
  - Repaired theorems: `Papers.arxiv_2306_12378.saitoh_hartleyConv_absWeight_le` and
    `Papers.arxiv_2306_12378.saitoh_hartleyFourierConv_absWeight_le` using the positive symmetric
    kernel `hartleyAbsWeightConv` and constant $\bigl(\sqrt{2/\pi}\bigr)^{1/p}$, plus
    `Papers.arxiv_2306_12378.saitoh_hartleyConv_even_weight_le` for even positive weights using
    $\rho_1 \ast_H \rho_2$ directly with constant $2^{1 - 1/p}\bigl(\sqrt{2/\pi}\bigr)^{1/p}$.

### 2. Corollary 3.3 (Eq. `(3.17)`), Remark 4, and Example 5.2 (intermediate display)

- **Source location (`arXiv:2306.12378v3`)**: Section 3.3, Corollary 3.3, Eq. `(3.17)`
  (`edited_Boundedness_Lp_for_Hartley_Fourier_convolutions.tex:449–454`); Section 4.3, Remark 4
  (`edited_Boundedness_Lp_for_Hartley_Fourier_convolutions.tex:636–639`); and Section 5,
  Example 5.2 (`edited_Boundedness_Lp_for_Hartley_Fourier_convolutions.tex:765–767`).
- **Mathematical note**:
  1. The weighted norm factor on the right-hand side is printed with an extra $\rho_1$ as
     $\|F_1 \rho_1\|_{L_p(\mathbb{R}, \rho_1)}$ in Eq. `(3.17)` (and
     $\|\varphi \cdot \xi\|_{L_p(\mathbb{R}, \rho)}$ in Remark 4) rather than
     $\|F_1\|_{L_p(\mathbb{R}, \rho_1)}$ (resp. $\|\varphi\|_{L_p(\mathbb{R}, \rho)}$); in the
     intermediate display of Example 5.2 (`edited_Boundedness_Lp_for_Hartley_Fourier_convolutions.tex:766`)
     invoking Remark 4, the last norm factor also writes $\frac{\sqrt{\pi}}{2}e^{-\frac{\sqrt{2}}{2}|t|}$
     in place of $\xi(t) = \sqrt{\pi/2}\,e^{-|t|}$.
  2. The printed prefactor $\frac{1}{\pi}(\sqrt{2\pi})^{1/p}$ (resulting from combining the un-rooted
     $\sqrt{2/\pi}$ from Theorem 3.5 with $(1/\sqrt{2\pi})^{1 - 1/p}$) is smaller than the true
     bound and fails even after replacing $\|F_1 \rho_1\|_{L_p(\mathbb{R}, \rho_1)}$ by
     $\|F_1\|_{L_p(\mathbb{R}, \rho_1)}$; the repaired prefactor is $\sqrt{2/\pi}$.
  3. The final explicit $L_p$ estimate $\|f\|_{L_p(\mathbb{R})} \le \sqrt{2}\bigl(\frac{2\sqrt{2\pi}}{p(p+1)}\bigr)^{1/p}$
     for all $p > 1$ in Example 5.2 (`edited_Boundedness_Lp_for_Hartley_Fourier_convolutions.tex:767`)
     holds as printed and is proved directly in `Papers.arxiv_2306_12378.example52_lp_le`.
- **Lean counterexamples & repaired theorems**:
  - `Papers.arxiv_2306_12378.counterexample_corollary38_as_printed`
    ([`WeightedBoundedness.lean`](Papers/arxiv_2306_12378/WeightedBoundedness.lean)): refutes Corollary 3.3, Eq. `(3.17)`
    as printed at $p = 2$, $\rho_1(x) = \frac{1}{10}e^{-|x|}$, $F_1 \equiv 1$, $F_2(x) = e^{-|x|}$.
    *(Identifier note: the `corollary38` suffix reflects an earlier draft numbering; the theorem
    targets compiled Corollary 3.3, Eq. `(3.17)`.)*
  - `Papers.arxiv_2306_12378.counterexample_corollary38_prefactor`
    ([`WeightedBoundedness.lean`](Papers/arxiv_2306_12378/WeightedBoundedness.lean)): refutes the Corollary 3.3 prefactor
    $\frac{1}{\pi}(\sqrt{2\pi})^{1/p}$ even with $\|F_1\|_{L_p(\mathbb{R}, \rho_1)}$ at $p = 20$,
    $\rho_1(x) = e^{-|x|}$, $F_1 \equiv 1$, $F_2(x) = e^{-|x|/20}$. *(As above, the `corollary38`
    identifier suffix refers to compiled Corollary 3.3.)*
  - `Papers.arxiv_2306_12378.counterexample_remark3_as_printed`
    ([`Examples.lean`](Papers/arxiv_2306_12378/Examples.lean)): refutes printed Remark 4 at $p = 2$ on a genuine Barbashin
    solution $f = \eta \ast_H \xi$ with $h = \sqrt{\pi/2}\,e^{-|x|}$,
    $\rho(x) = e^{-(\sqrt{2}/2)|x|}$, $\varphi(x) = \frac{\sqrt{\pi}}{2}e^{-(\sqrt{2}/2)|x|}$,
    and $\xi(x) = \frac{1}{100}\sqrt{\pi/2}\,e^{-|x|}$. *(Identifier note: the `remark3` suffix
    reflects the source file's internal label name; the declaration targets compiled Remark 4 in
    Section 4.3, not Remark 3.)*
  - Repaired theorems: `Papers.arxiv_2306_12378.weighted_hartleyConv_lp_le`,
    `Papers.arxiv_2306_12378.weighted_hartleyFourierConv_lp_le`,
    `Papers.arxiv_2306_12378.weighted_hartleyConv_l2_le`, and
    `Papers.arxiv_2306_12378.barbashin_solution_weighted_lp_le` with prefactor $\sqrt{2/\pi}$ and
    un-multiplied weight norms $\|F_1\|_{L_p(\mathbb{R}, \rho_1)}$ /
    $\|\varphi\|_{L_p(\mathbb{R}, \rho)}$.

### 3. Theorem 4.1 and the Commutativity Claim for $\ast_H$ (Section 4.1)

- **Source location (`arXiv:2306.12378v3`)**: Section 4.1, Definition 3 and Theorem 4.1
  (`edited_Boundedness_Lp_for_Hartley_Fourier_convolutions.tex:460–465`), and the closing paragraph
  of the normed-ring subsection (`edited_Boundedness_Lp_for_Hartley_Fourier_convolutions.tex:488`).
- **Mathematical note**:
  1. Definition 3 defines a normed ring (following Naimark) as a ring equipped with a submultiplicative
     norm. However, multiplication $\ast_{H_1, F}$ on $L_1(\mathbb{R})$ is non-associative:
     $H_1\bigl((f \ast_{H_1, F} g) \ast_{H_1, F} h\bigr) = (H_1 f)(Fg)(Fh)$, whereas
     $H_1\bigl(f \ast_{H_1, F} (g \ast_{H_1, F} h)\bigr) = (H_1 f)\,F(g \ast_{H_1, F} h)$, and
     $F(g \ast_{H_1, F} h)(y) = \frac{1-i}{2}(H_1 g)(y)(Fh)(y) + \frac{1+i}{2}(H_1 g)(-y)(Fh)(-y)$
     need not equal $(Fg)(y)(Fh)(y)$ unless $h$ is a.e. even.
  2. Line 488 states that $(L_1(\mathbb{R}), \ast_H)$ is likewise a non-commutative normed ring
     without unit. In fact, $H_k(f \ast_H g) = (H_k f)(H_k g) = (H_k g)(H_k f) = H_k(g \ast_H f)$
     by Eq. `(2.7)` and $L^1$ injectivity of $H_k$, so $(L_1(\mathbb{R}), \ast_H)$ is commutative
     (a commutative non-unital Banach algebra).
- **Lean witness & repaired structures**:
  - `Papers.arxiv_2306_12378.exists_not_mul_assoc_l1HartleyFourier`
    ([`NormedRingTitchmarsh.lean`](Papers/arxiv_2306_12378/NormedRingTitchmarsh.lean)): proves
    $(v \ast_{H_1, F} v) \ast_{H_1, F} v \ne v \ast_{H_1, F} (v \ast_{H_1, F} v)$ for
    $v = \mathbf{1}_{(0, 1]} \in L_1(\mathbb{R})$.
  - `Papers.arxiv_2306_12378.L1HartleyFourier` carries `NonUnitalNonAssocRing` and
    submultiplicative norm bounds (`Papers.arxiv_2306_12378.L1HartleyFourier.norm_mul_le`,
    `Papers.arxiv_2306_12378.rescaledL1Norm_mul_le`), together with mixed associativity
    `Papers.arxiv_2306_12378.hartleyFourierConv_assoc_fourierConv` and right-even associativity
    `Papers.arxiv_2306_12378.mul_assoc_of_even_l1HartleyFourier`.
  - `Papers.arxiv_2306_12378.L1Hartley` carries `NonUnitalNormedCommRing`
    (`Papers.arxiv_2306_12378.hartleyConv_comm_ae` and
    `Papers.arxiv_2306_12378.not_exists_unit_l1Hartley`).

### 4. Example 5.3 ($C^2$ Regularity of $\sqrt{\pi/2}\,e^{-|x|}$)

- **Source location (`arXiv:2306.12378v3`)**: Section 5, Example 5.3
  (`edited_Boundedness_Lp_for_Hartley_Fourier_convolutions.tex:770–771`).
- **Mathematical note**: Example 5.3 takes $g(x) = h(x) = \sqrt{\pi/2}\,e^{-|x|}$ and states
  $h \in C^2(\mathbb{R}) \cap L_1(\mathbb{R})$ with $h', h'' \in L_1(\mathbb{R})$ in order to
  apply Theorem 4.5. However, $x \mapsto \sqrt{\pi/2}\,e^{-|x|}$ is not differentiable at $x = 0$
  (having right derivative $-\sqrt{\pi/2}$ and left derivative $+\sqrt{\pi/2}$), so
  $h \notin C^2(\mathbb{R})$.
- **Lean disproof, strengthened theorem, & $C^2$ witness**:
  - `Papers.arxiv_2306_12378.not_contDiff_two_stdExpKernel`
    ([`Examples.lean`](Papers/arxiv_2306_12378/Examples.lean)): proves `¬ ContDiff ℝ 2 stdExpKernel`.
  - `Papers.arxiv_2306_12378.existsUnique_cauchyTypeSolution_of_continuous`
    ([`IntegralEquations.lean`](Papers/arxiv_2306_12378/IntegralEquations.lean)): establishes the same unique classical
    solution $f \in C^2(\mathbb{R}) \cap L_1(\mathbb{R})$ and $L_1$ estimate whenever
    $h \in C(\mathbb{R}) \cap L_1(\mathbb{R}) \cap L_\infty(\mathbb{R})$, verifying every
    conclusion and norm bound of Example 5.3 (`Papers.arxiv_2306_12378.example53_unique_solution`,
    `Papers.arxiv_2306_12378.example53_ls_le`).
  - `Papers.arxiv_2306_12378.smoothGaussian_cauchyType_witness` ([`Examples.lean`](Papers/arxiv_2306_12378/Examples.lean)):
    exhibits a genuine $C^2(\mathbb{R}) \cap L_1(\mathbb{R})$ witness $h(x) = e^{-x^2}$ with
    $g = \sqrt{\pi/2}\,e^{-|x|}$ satisfying all hypotheses of Theorem 4.5
    (`Papers.arxiv_2306_12378.existsUnique_cauchyTypeSolution`).
