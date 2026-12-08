# Formalization of `arXiv:2310.13958v2` (*Joseph Carter Corbin: Arkansas's "Profound Mathematician''*)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All citations below refer to the compiled LaTeX source `CorbinToArxiv.tex` of Jesse Leo Kass, *Joseph Carter Corbin: Arkansas's "Profound Mathematician''*, `arXiv:2310.13958v2`.

### 1. Parametric Family of Fraction Separations (Section *Corbin's mathematical work*, Footnote 14, line 110)

- **Compiled source statement**:
  In discussing Corbin's 1882 fraction separation problem ("Separate the fraction $a/b$ into two parts, $c/d$ and $e/f$ such that $c+e=d+f$"), Footnote 14 states:
  > Although this is the only solution that was published, there are others. For example, $c/d=(a n - b n - 1)/(n b - 1)$ and $e/d=(n b^2 + b - a)/( n b^2 - b)$ is a solution for any integer $n \in \mathbf{Z}$.

- **Note**:
  1. The second fraction is printed as $e/d$ rather than $e/f$.
  2. Even after reading the second fraction as $e/f = (n b^2 + b - a)/(n b^2 - b)$ with unreduced representatives $c = a n - b n - 1$, $d = n b - 1$, $e = n b^2 + b - a$, and $f = n b^2 - b$, while the rational sum $\frac{c}{d} + \frac{e}{f} = \frac{a}{b}$ holds identically (for $b \ne 0$ and $n b - 1 \ne 0$), the numerator-denominator condition $c + e = d + f$ does not hold in general because
     $$(c + e) - (d + f) = \big(n b^2 + (1 - n) b + (n - 1) a - 1\big) - \big(n b^2 + (n - 1) b - 1\big) = (n - 1)(a - 2b).$$
     For example, at $a = 1$, $b = 2$, and $n = 2$ (where both denominators $d = 3$ and $f = 6$ are nonzero), one has $\frac{-3}{3} + \frac{9}{6} = \frac{1}{2}$, whereas $c + e = (-3) + 9 = 6 \ne 9 = 3 + 6 = d + f$.

- **Lean counterexample & amended statements**:
  - Counterexample: `Papers.arxiv_2310_13958.footnote14_unscaled_family_counterexample` in `Papers/arxiv_2310_13958/Algebra.lean`.
  - Amended statements in `Papers/arxiv_2310_13958/Algebra.lean`:
    - `Papers.arxiv_2310_13958.fractionSeparation_family_scaled_eq` (and `fractionSeparation_family_scaled_sum`), which scales the two fractions by $b/b$ and $(nb)/(nb)$ to $c = b(a n - b n - 1)$, $d = b(n b - 1)$, $e = n b(n b^2 + b - a)$, and $f = n b(n b^2 - b)$, preserving both fraction values while satisfying $c + e = b(n^2 b^2 - 1) = d + f$ for every $n$.
    - `Papers.arxiv_2310_13958.fractionSeparation_multiplier_family`, which gives the direct multiplier-$n$ family $c = n a - n b - b$, $d = b(n - 1)$, $e = n(n b + b - a)$, $f = n b(n - 1)$ satisfying both $\frac{c}{d} + \frac{e}{f} = \frac{a}{b}$ and $c + e = d + f$.

### 2. Difference Formula in the First Solution Method (Section *Corbin's mathematical work*, Footnote 15, line 110)

- **Compiled source statement**:
  Footnote 15 summarizes the first published solution method from the 1882 issue of *The Mathematical Magazine*:
  > The method is to solve for $e/f$ as $a/b- c/d = (a d-b c)/(a d)$, substitute this expression into the equation $c+e=d+f$, and then solve for $c/d$.

- **Note**:
  The common denominator of $\frac{a}{b} - \frac{c}{d}$ is $b d$ rather than $a d$: for instance, at $a = 1$, $b = 2$, $c = 1$, and $d = 3$, $\frac{a}{b} - \frac{c}{d} = \frac{1}{6} \ne \frac{1}{3} = \frac{a d - b c}{a d}$. Setting $e = a d - b c$ and $f = a d$ in $c + e = d + f$ would give $c(1 - b) = d$, whereas using the common denominator $f = b d$ yields $c + (a d - b c) = d + b d$, i.e., $\frac{c}{d} = \frac{a - b - 1}{b - 1}$.

- **Lean counterexample & amended statement**:
  - Counterexample: `Papers.arxiv_2310_13958.footnote15_difference_counterexample` in `Papers/arxiv_2310_13958/Algebra.lean`.
  - Amended statement: `Papers.arxiv_2310_13958.fractionSeparation_difference_method` in `Papers/arxiv_2310_13958/Algebra.lean`.

## Source & Attribution

- **Title**: *Joseph Carter Corbin: Arkansas's "Profound Mathematician''*
- **Author(s)**: Jesse Leo Kass
- **Copyright**: Copyright © 2023 Jesse Leo Kass (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.13958 (`arXiv:2310.13958v2`); DOI: https://doi.org/10.1090/noti2612; Notices Amer. Math. Soc. 70 (2023), no. 2, 293-300
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete Lean 4 formalization, proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), of every mathematical problem, identity, differential equation, geometric configuration, determinant reduction, and algebraic system in Jesse Leo Kass's article *Joseph Carter Corbin: Arkansas's "Profound Mathematician''* (`arXiv:2310.13958v2`, compiled source `CorbinToArxiv.tex`).

All paper-specific definitions, lemmas, and theorems live inside `namespace Papers.arxiv_2310_13958`. The biographical and historical sections of the article (*Early Life*, *Education*, *Career*, *Corbin's Legacy*, and the historical notes on Ouachita Academy and Corbin's university degrees) consist of historical narrative without formal mathematical assertions and are not modeled by artificial algebraic proxies.

## Module & Section Correspondence

| Source Section & Problem (`CorbinToArxiv.tex`, `arXiv:2310.13958v2`) | Lean Module | Main Declarations (`Papers.arxiv_2310_13958`) |
|:--- |:--- |:--- |
| Section *Corbin's mathematical work* (lines 105–110): 1882 Fraction Separation Problem (`corbin82`, `corbin82b`, Footnotes 14–15) | `Papers/arxiv_2310_13958/Algebra.lean` | `fractionSeparation_num_den_sum`, `fractionSeparation_add_eq`, `fractionSeparation_iff_of_den_mul`, `fractionSeparation_difference_method`, `footnote15_difference_counterexample`, `fractionSeparation_family_scaled_sum`, `fractionSeparation_family_scaled_eq`, `fractionSeparation_multiplier_family`, `footnote14_unscaled_family_counterexample` |
| Section *Corbin's mathematical work* (lines 112–118): 1898 Third-Order Linear ODE (`corbin98a`, `corbin98b`, `corbin98c`) | `Papers/arxiv_2310_13958/CalculusAndGeometry.lean` | `corbinOdePoly_eq_prod`, `realPolyDiffOp_corbinOdePoly`, `corbinOde_primitive_solves`, `corbinOde_complete_primitive_iff`, `corbinOde_primitive_unique` |
| Section *Corbin's mathematical work* (lines 121–125): 1907 Triangle Medians & Midpoint-Triangle Parallelograms (`corbin07`) | `Papers/arxiv_2310_13958/CalculusAndGeometry.lean` | `parallelogram_AEFD_vsub`, `parallelogram_BFED_vsub`, `parallelogram_CEDF_vsub`, `parallelogram_law_affine_two`, `parallelogram_law_affine`, `corbin_parallelogram_AEFD`, `corbin_parallelogram_BFED`, `corbin_parallelogram_CEDF`, `corbin_triangle_parallelogram_diagonals_sum_sq`, `corbin_triangle_medians_eq_three_midpoint_sides`, `corbin_triangle_medians_eq_three_fourths_sides`, `corbin_triangle_planar_witness` |
| Section *Corbin's mathematical work* (line 128): 1896 Note on Elimination (`corbin96e`) | `Papers/arxiv_2310_13958/Algebra.lean` | `linearSystem2x2_elim_diff`, `linearSystem2x2_elim_sum`, `linearSystem2x2_iff_cramer` |
| Section *Corbin's mathematical work* (lines 130–203): 1895 Determinant Quotient & Bordered Arrowhead Reduction (`corbin95f`) | `Papers/arxiv_2310_13958/Determinants.lean` | `corbinNumMatrix`, `corbinDenMatrix`, `arrowheadMatrix`, `det_arrowheadMatrix`, `det_corbinNumMatrix_eq_arrowhead`, `det_corbinDenMatrix_eq_arrowhead`, `det_corbinNumMatrix_eq_sum`, `det_corbinDenMatrix_eq_sum`, `det_corbinNumMatrix_mul_eq`, `det_corbinDenMatrix_ne_zero`, `det_corbinNumMatrix_div_det_corbinDenMatrix`, `corbinDetQuotient_witness_fin_three` |
| Section *Corbin's mathematical work* (lines 206–226): 1908 Muir Determinant Identity (`corbin08`) | `Papers/arxiv_2310_13958/Determinants.lean` | `muirMatrix4`, `muirMatrix3`, `det_muirMatrix4`, `muirDet_witness` |
| Section *Added after publication* (lines 252–261): 1879 Matz Radical/Quadratic System (`queries79a`, `queries79b`) | `Papers/arxiv_2310_13958/Algebra.lean` | `MatzRadicalSystem`, `matzRadicalSystem_def`, `matzRadicalSystem_iff`, `matzRadicalSystem_elim_quad`, `matzRadicalSystem_necessary`, `matzRadicalSystem_sufficient`, `matzRadicalSystem_witness` |
| Umbrella re-export | `Papers/arxiv_2310_13958/` | Re-exports `Algebra`, `CalculusAndGeometry`, and `Determinants` |
