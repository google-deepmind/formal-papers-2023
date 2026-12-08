# A Useful Inequality for the Binary Entropy Function

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ravi B. Boppana, *"A Useful Inequality for the Binary Entropy Function"*
(`arXiv:2301.09664v1`, January 23, 2023).

## Formalization Notes

None. All definitions, differentiability-domain claims, derivative formulas, polynomial root bounds,
applications of Rolle's theorem, and inequalities in Ravi B. Boppana, *"A Useful Inequality for the
Binary Entropy Function"* (`arXiv:2301.09664v1`, January 23, 2023;
`main.tex`) hold as stated and are formalized directly on
`Real.binEntropy` and `Real.goldenRatio`.

## Source & Attribution

- **Title**: *A Useful Inequality for the Binary Entropy Function*
- **Author(s)**: Ravi B. Boppana
- **Copyright**: Copyright © 2023 Ravi B. Boppana (retained under CC BY 4.0; no separate verbatim
  copyright notice appears in the compiled LaTeX source).
- **Source**: https://arxiv.org/abs/2301.09664 (`arXiv:2301.09664v1`, 2023-01-23); arXiv math.CO
  (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2301_09664/` and
  `Papers/arxiv_2301_09664/BinaryEntropyInequality.lean`) and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint.
- **Non-Endorsement Notice**: No endorsement by or affiliation with the original authors or
  copyright holders is implied.

## Scope

- **Formalized version**: `arXiv:2301.09664v1` (2023-01-23; staged from the January 23, 2023 LaTeX
  source `main.tex`, covering all compiled mathematical content in
  Sections 1–2 prior to `\end{document}`).
- **Canonical carriers**: The binary entropy function $h$ is represented directly by Mathlib's
  natural-logarithm Shannon binary entropy `Real.binEntropy`, and the golden ratio
  $\phi = \frac{\sqrt{5} + 1}{2}$ is represented directly by `Real.goldenRatio`. All paper-specific
  definitions, intermediate lemmas, and theorems are placed in `namespace Papers.arxiv_2301_09664`.
- **Formalization notes**: None (see `## Formalization Notes`).

## Mathematical Overview

For $0 \le x \le 1$, let $h(x) = -x \log x - (1 - x) \log(1 - x)$ (with $h(0) = h(1) = 0$) be the
binary entropy function in nats, and let $\phi = \frac{\sqrt{5} + 1}{2}$ be the golden ratio. The
main theorem establishes the sharp inequality

$$h(x^2) \ge \phi x h(x) \qquad \text{for all } x \in [0, 1],$$

following Boppana's differential-calculus proof step by step:

1. **Global extension and gap function**: Extending $h$ to all of $\mathbb{R}$ by
   $h(x) = -x \log |x| - (1 - x) \log |1 - x|$ for $x \notin \{0, 1\}$ (`binEntropy_eq_ite_abs`),
   define $f(x) = h(x^2) - \phi x h(x)$ (`entropyGap`).
2. **Differentiability domains and third derivative**: $f$ is differentiable precisely on
   $\mathbb{R} \smallsetminus \{-1, 1\}$ with $f'(0) = 0$ (`differentiableAt_entropyGap_iff`,
   `hasDerivAt_entropyGap_zero`), while $f'$ and $f''$ are differentiable precisely on
   $\mathbb{R} \smallsetminus \{-1, 0, 1\}$ (`differentiableAt_deriv_entropyGap`,
   `not_differentiableAt_deriv_entropyGap_zero`, `differentiableAt_deriv_entropyGap_iff`,
   `differentiableAt_iteratedDeriv_two_entropyGap`,
   `differentiableAt_iteratedDeriv_two_entropyGap_iff`), and for $x \notin \{-1, 0, 1\}$,
   $$f'''(x) = \frac{p(x)}{x (1 - x^2)^2}, \qquad
     p(x) = -\phi x^3 - 4 x^2 + 3 \phi x + 2 \phi - 4.$$
3. **Cubic root bound and three-fold Rolle's theorem**: Since $p$ has negative leading coefficient
   $-\phi < 0$ and $p(0) = 2\phi - 4 < 0$, the intermediate value theorem yields a strictly negative
   root of $p$ (`exists_neg_root_cubicPoly`), leaving at most two nonnegative roots counting
   multiplicity (`card_nonneg_roots_cubicPoly_le_two`) and hence at most two roots of $f'''$ in
   $(0, 1)$ (`not_exists_three_roots_iteratedDeriv_three_Ioo`). Applying Rolle's theorem three times
   shows that $\{0, \phi^{-1}, 1\}$ are the only zeroes of $f$ in $[0, 1]$
   (`entropyGap_eq_zero_iff_of_mem_Icc`) and that $f''(\phi^{-1}) \ne 0$
   (`iteratedDeriv_two_entropyGap_inv_goldenRatio_ne_zero`).
4. **Uniform sign and positivity near $0^+$**: Because $\phi^{-1}$ has exact multiplicity two, $f$
   has the same sign on $(0, \phi^{-1})$ and $(\phi^{-1}, 1)$ (`entropyGap_nonneg_or_nonpos_on_Icc`).
   For small $x > 0$, $f(x) > 0$ (`exists_pos_entropyGap_pos`), concluding $f(x) \ge 0$ on $[0, 1]$
   (`entropyGap_nonneg`, `goldenRatio_mul_mul_binEntropy_le_binEntropy_sq`), with equality if and
   only if $x \in \{0, \phi^{-1}, 1\}$ (`binEntropy_sq_eq_goldenRatio_mul_mul_binEntropy_iff`) and
   optimal constant $\phi$ (`forall_Icc_mul_mul_binEntropy_le_binEntropy_sq_iff`).

## Module Structure & Source Correspondence

| Module | Paper sections & content | Key declarations (in `Papers.arxiv_2301_09664`) |
|:--- |:--- |:--- |
| [BinaryEntropyInequality.lean](Papers/arxiv_2301_09664/BinaryEntropyInequality.lean) | Section 1 (`main.tex:40–98`) & Section 2 (`main.tex:99–165`): piecewise & global $h$, gap function $f$, exact differentiability domains of $f, f', f''$, derivatives $f', f'', f'''$, cubic polynomial $p$, root count, three-fold Rolle's theorem, double root at $\phi^{-1}$, positivity near $0^+$, main inequality, equality characterization, and optimality of $\phi$ | `binEntropy_eq_ite_Icc`, `binEntropy_eq_ite_abs`, `entropyGap`, `differentiableAt_entropyGap_iff`, `deriv_entropyGap`, `differentiableAt_deriv_entropyGap_iff`, `iteratedDeriv_two_entropyGap`, `differentiableAt_iteratedDeriv_two_entropyGap_iff`, `cubicPoly`, `iteratedDeriv_three_entropyGap`, `exists_neg_root_cubicPoly`, `card_nonneg_roots_cubicPoly_le_two`, `entropyGap_eq_zero_iff_of_mem_Icc`, `iteratedDeriv_two_entropyGap_inv_goldenRatio_ne_zero`, `entropyGap_nonneg_or_nonpos_on_Icc`, `exists_pos_entropyGap_pos`, `goldenRatio_mul_mul_binEntropy_le_binEntropy_sq`, `goldenRatio_mul_mul_binEntropy_lt_binEntropy_sq`, `binEntropy_sq_eq_goldenRatio_mul_mul_binEntropy_iff`, `forall_Icc_mul_mul_binEntropy_le_binEntropy_sq_iff`, `goldenRatio_mul_half_mul_log_two_lt_binEntropy_quarter` |
| [Papers/arxiv_2301_09664/](Papers/arxiv_2301_09664/) | Paper umbrella module | Re-exports `Papers.arxiv_2301_09664.BinaryEntropyInequality` |
