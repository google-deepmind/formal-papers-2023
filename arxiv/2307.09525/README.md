# Growth and Decay of Hölder Moduli (`arXiv:2307.09525`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of James Michael Wilson, *"Growth and decay of Hölder moduli"*
(`arXiv:2307.09525`, submitted `2023-07-18`), verified `sorry`-free under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All statements below refer to `main.tex` (`arXiv:2307.09525`,
submitted `2023-07-18`). No theorem statement in the paper requires weakening or modification; the
notes below record minor typographical slips inside the proof text of Theorem 2 and clarify the
compiled document boundary.

### 1. Proof of Theorem 2 (`main.tex`, line 142): leading constant after applying Lemma 1

- **Source location**: `main.tex`, lines 141–142 (proof of Theorem 2).
- **Source text**: Applying Lemma 1 to a function $f$ satisfying
  $|f(x) - f(x')| \le D_1 |x - x'|^\alpha (1 + \max(|x|, |x'|))^M$ with $\rho := R / (2M)$ (when $M > R/2$),
  the proof writes
  $$|f(x) - f(x')| \le D_1 |x - x'|^\alpha (1 + \max(|x|, |x'|))^{R/2}$$
  (both omitting the $\max(2, D_1)$ factor produced by Lemma 1 and keeping $\alpha$ instead of $\rho\alpha$).
- **Mathematical correction**: When $M > R/2$, setting $\rho := R / (2M) \in (0, 1)$ in Lemma 1 gives
  $$|f(x) - f(x')| \le \max(2, D_1) |x - x'|^{\rho\alpha} (1 + \max(|x|, |x'|))^{R/2},$$
  so the subsequent two-case split produces exponent $\rho\alpha / 2$ and constant $D_3 := \max(2, \max(2, D_1) 2^{R/2})$ (while for $M \le R/2$ one directly has $(1 + \max(|x|, |x'|))^M \le (1 + \max(|x|, |x'|))^{R/2}$ with exponent $\alpha/2$). Both cases are formalized faithfully in `holderModulus_uniform_of_polyGrowth`.

### 2. Proof of Theorem 2 (`main.tex`, line 170): exponent typo in Case (a)

- **Source location**: `main.tex`, line 170 (proof of Theorem 2, Case (a)).
- **Source text**:
  $$|f(x) - f(x')| \le |f(x)| + |f(x')| \le (1 + |x|)^{-R} + (1 + |x'|)^{-R'}.$$
- **Mathematical correction**: By assumption, $|f(x')| \le (1 + |x'|)^{-R}$ (not $-R'$), which is then bounded by $|x - x'|^{\rho - \gamma} (1 + |x'|)^{-R'} \le |x - x'|^{\rho - \gamma} (1 + |x|)^{-R'}$ as stated in the immediately preceding display (line 167). The formalization in `holderModulus_decay_of_polyGrowth_normed` uses the exact bound $(1 + |x'|)^{-R}$.

### 3. Compiled Document Boundary (`main.tex`, line 240)

- **Source location**: `main.tex`, lines 240–248.
- **Note**: `\end{document}` occurs at line 240. Lines 242–248 contain uncompiled draft text after `\end{document}` and are excluded from the formalization.

## Source & Attribution

- **Title**: *Growth and decay of H\"older moduli*
- **Author(s)**: James Michael Wilson
- **Copyright**: Copyright © 2023 James Michael Wilson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.09525 (`arXiv:2307.09525v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
- **Scope**: Complete formalization of all definitions, lemmas, propositions, theorems, remarks, and corollaries in the compiled paper (`main.tex`, lines 1–240 up to `\end{document}`), including a self-contained proof of Coifman–Meyer vaguelet almost-orthogonality, verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Guide

All declarations live in `namespace Papers.arxiv_2307_09525` under [`Papers/arxiv_2307_09525/`](Papers/arxiv_2307_09525/).

- [`Basic.lean`](Papers/arxiv_2307_09525/Basic.lean): Dyadic cubes on `EuclideanSpace ℝ (Fin d)` (bridged to `TauCeti.dyadicCube`), $L^2$-normalized vaguelets `vaguelet`, conditions `(I)`–`(IV)` (`HasConditionI`–`HasConditionIV`), norm comparison lemmas, radial integrability, and Haar scaling/translation identities.
- [`HolderModulus.lean`](Papers/arxiv_2307_09525/HolderModulus.lean): Exponent scaling for polynomially weighted Hölder moduli of bounded functions (`holderModulus_rpow`, Lemma 1), uniform Hölder extraction (`holderModulus_uniform_of_polyGrowth`), conversion of polynomial Hölder modulus growth into rapid decay (`holderModulus_decay_of_polyGrowth`, Theorem 2), and equivalence of conditions `(I)`–`(IV)` up to multiplicative constants (`conditionI_tfae`).
- [`DyadicKernelBounds.lean`](Papers/arxiv_2307_09525/DyadicKernelBounds.lean): Shifted lattice decay estimates (`tsum_int_shift_rpow_le`, `tsum_dyadic_center_decay_le`), off-diagonal and cross-scale Gram inner-product decay for vaguelet families (`vaguelet_gram_bound_of_le`), conjugate symmetry (`norm_integral_vaguelet_mul_star_symm`), and uniform weighted Schur row-sum bounds (`vaguelet_weighted_schur_sum_le`).
- [`VagueletAlmostOrthogonality.lean`](Papers/arxiv_2307_09525/VagueletAlmostOrthogonality.lean): Weighted Schur test for Hermitian quadratic forms (`weighted_schur_quadratic_le`), Coifman–Meyer vaguelet almost-orthogonality for `0 < α < ε` (`coifmanMeyer_vaguelet_almostOrthogonal_of_lt`, Theorem 1), removal of the `α < ε` hypothesis (`coifmanMeyer_vaguelet_almostOrthogonal`), extension to polynomially growing Hölder moduli (`vaguelet_almostOrthogonal_of_polyGrowth`), the gradient criterion (`vaguelet_almostOrthogonal_of_fderiv`, Corollary 1), and an explicit non-degenerate witness family in every dimension `d ≥ 1` (`exists_nondegenerate_vaguelet_example`).

## Source-to-Lean Correspondence

| Source Reference (`main.tex`) | Mathematical Content | Lean Declaration (`Papers.arxiv_2307_09525.*`) |
|:--- |:--- |:--- |
| Lines 86–94, Theorem 1 | Coifman–Meyer vaguelet almost-orthogonality for `0 < α < ε` | `coifmanMeyer_vaguelet_almostOrthogonal_of_lt` |
| Line 96 & Line 138, Remark | Removal of the `α < ε` hypothesis in Theorem 1 via Lemma 1 | `coifmanMeyer_vaguelet_almostOrthogonal` |
| Lines 102–109, Theorem 2 | Polynomial growth `(1 + max(|x|, |x'|))^M` implies rapid decay `(1 + min(|x|, |x'|))^(-R')` for `0 ≤ R' < R` | `holderModulus_decay_of_polyGrowth_normed`, `holderModulus_decay_of_polyGrowth` |
| Line 111, Remark | Almost-orthogonality of vaguelets with polynomially growing Hölder moduli | `vaguelet_almostOrthogonal_of_polyGrowth` |
| Lines 113–118, Corollary 1 | Almost-orthogonality of differentiable families with polynomially bounded gradients | `vaguelet_almostOrthogonal_of_fderiv` |
| Lines 122–126, Lemma 1 | Exponent scaling `(ρ α, ρ M)` (`0 < ρ ≤ 1`) for bounded functions | `holderModulus_rpow` |
| Lines 183–215, Conditions `(I)`–`(IV)` | Equivalence of conditions `(I)`, `(II)`, `(III)`, and `(IV)` up to multiplicative constants | `HasConditionI`–`HasConditionIV`, `conditionI_tfae` |
