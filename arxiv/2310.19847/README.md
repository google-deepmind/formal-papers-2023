# Integrals of Hyperbolic Tangent Function (`arXiv:2310.19847v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jing Li and Wenchang Chu, *Integrals of Hyperbolic Tangent Function* (`arXiv:2310.19847v1`). All compiled definitions, intermediate contour-integration limits, Maclaurin residue expansions, Lemma 1, Theorem 2 (closed-form evaluation of `J(m, n)`), and all ten initial evaluations `J(2, 2)` through `J(7, 7)` (including Holland's Monthly Problem 12332) are formalized and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Reference: Jing Li and Wenchang Chu, *Integrals of Hyperbolic Tangent Function*, `arXiv:2310.19847v1` (`main.tex`, compiled lines 1–820).

None.

## Source & Attribution

- **Title**: *Integrals of Hyperbolic Tangent Function*
- **Author(s)**: Jing Li, Wenchang Chu
- **Copyright**: Copyright © 2023 Jing Li, Wenchang Chu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.19847 (`arXiv:2310.19847v1`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Formalizes all compiled mathematical content in `main.tex` up to `\end{document}` (line 820) for integer parameters `m, n ∈ ℕ` satisfying `m ≥ n ≥ 2` and `m ≡ n (mod 2)`.

## Module Map

- [`Papers/arxiv_2310_19847/`](Papers/arxiv_2310_19847/): Root export module importing all paper modules.
- [`Papers/arxiv_2310_19847/Defs.lean`](Papers/arxiv_2310_19847/Defs.lean): Definitions of the improper integral `J(m, n)` (`tanhPowDivPowIntegral`), complex integrand `T_{m,n}(z)` (`tanhIntegrand`) and its removable-singularity extension (`tanhIntegrandExt`), imaginary poles `z_k = (k - 1/2)πi` (`imaginaryPole`), upper semicircular contour integral (`upperSemicircleIntegral`), quadruplicate sum (`resQuadruplicateSum`), closed-form zeta linear combination (`zetaLinearCombination`), and integrability on `(0, ∞)`.
- [`Papers/arxiv_2310_19847/Contour.lean`](Papers/arxiv_2310_19847/Contour.lean): Characterization of the poles of `T_{m,n}(z)`, holomorphicity of `tanhIntegrandExt` away from `{z_k | k ∈ ℤ}`, small semicircular contour limit along `C(ε)` as `ε → 0⁺`, uniform lower bound `1 - e⁻¹ ≤ ‖1 + e^{2z}‖` and large semicircular contour limit along `C(πM)` as `M → ∞`, and the half-disc contour residue limit (Lemma 1).
- [`Papers/arxiv_2310_19847/Residue.lean`](Papers/arxiv_2310_19847/Residue.lean): Maclaurin coefficient extraction around `z_k = (k - 1/2)πi` via `U(y) = cosh(y)^m` and `V(y) = (sinh(y)/y)^{-m}`, negative binomial truncation and absorption identities, the explicit quadruplicate-sum residue formula, `O(1/(k - 1/2)^2)` decay bound, and summability over `k ≥ 1`.
- [`Papers/arxiv_2310_19847/Main.lean`](Papers/arxiv_2310_19847/Main.lean): Lemma 1, reciprocal odd-pole Riemann zeta series identity, Theorem 2 (`tanhPowDivPowIntegral_eq_zetaLinearCombination` and its real-valued form `tanhPowDivPowIntegral_eq_real_zeta`), and all ten explicit initial evaluations `J(2, 2)` through `J(7, 7)`.

## Source Correspondence (`arXiv:2310.19847v1`)

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2310_19847`) |
|:--- |:--- |
| Improper integral `J(m, n)` (Equation (1), line 485) | `tanhPowDivPowIntegral`, `integrableOn_real_tanhPow_div_pow` |
| Complex integrand `T_{m,n}(z)` (Equation (2), line 504) | `tanhIntegrand`, `tanhIntegrand_eq_exp`, `tanhIntegrand_neg` |
| Imaginary poles `z_k = (k - 1/2)πi` (line 516) | `imaginaryPole`, `exp_two_mul_add_one_eq_zero_iff` |
| Subsection A: Half-disc contour & Lemma 1 (lines 500–545) | `halfDisc_contour_residue_tanhIntegrand`, `tendsto_sum_range_residue_tanhIntegrand`, `tanhPowDivPowIntegral_eq_pi_mul_I_mul_tsum_residue` |
| Subsection B: Integral along `C(ε)` (lines 548–565) | `tendsto_tanhIntegrand_zero`, `tendsto_upperSemicircleIntegral_zero` |
| Subsection C: Integral along `C(πM)` (lines 567–594) | `norm_one_add_exp_two_mul_ge`, `tendsto_upperSemicircleIntegral_pi_mul_nat_zero` |
| Subsection D: Explicit residue formula (lines 596–719) | `residue_tanhIntegrand_explicit`, `residue_tanhIntegrand`, `summable_residue_tanhIntegrand` |
| Subsection E: Reciprocal pole zeta series (lines 724–728) | `tsum_inv_imaginaryPole_pow` |
| Subsection E: Theorem 2 (lines 731–744) | `tanhPowDivPowIntegral_eq_zetaLinearCombination`, `tanhPowDivPowIntegral_eq_real_zeta` |
| Initial evaluations `J(2, 2)` through `J(7, 7)` (lines 752–762) | `tanhPowDivPowIntegral_two_two` through `tanhPowDivPowIntegral_seven_seven` |
