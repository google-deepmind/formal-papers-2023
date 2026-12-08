# An elementary proof of the dual representation of Expected Shortfall (`arXiv:2306.14506v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Martin Herdegen and Cosimo Munari, *An elementary proof of the dual representation of Expected Shortfall* (`arXiv:2306.14506v1`).

## Scope & Verification

All definitions, intermediate steps, propositions, theorems, and remarks in the compiled paper are formalized in Lean 4 on canonical `Mathlib` and `TauCeti` carriers under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external `megatheorem` axioms.

- An intermediate pointwise step inside the proof of Lemma 5(a) (`|q^+_β(X)| ≤ 2 q^+_β(|X|)` in Appendix A) is false as written; a verified counterexample and the sharp corrected bound `|q^+_β(X)| ≤ q^+_β(|X|) + q^+_{1 - β}(|X|)` are documented in [Formalization Notes](#formalization-notes) and proved in [`Quantiles.lean`](Papers/arxiv_2306_14506/Quantiles.lean).

## Module Map

| File | Paper Coverage | Main Declarations (`Papers.arxiv_2306_14506`) |
| :--- | :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2306_14506/Defs.lean) | Section 1 (eq. (1)–(2)), Appendix A | `cdfRV`, `upperQuantile`, `vaR`, `es`, `IsDualProbMeasure`, `dualExpectationSet`, `IsDiscreteRV` |
| [`Quantiles.lean`](Papers/arxiv_2306_14506/Quantiles.lean) | Appendix A (Lemma 5(a)–(e)) | `integral_eq_setIntegral_upperQuantile`, `upperQuantile_mono_ae`, `upperQuantile_add_const`, `integrableOn_abs_upperQuantile`, `integrableOn_upperQuantile`, `antitone_upperQuantile_of_antitone`, `tendsto_upperQuantile_of_tendsto_ae`, `exists_nat_upperQuantile_min_eq`, `counterexample_abs_upperQuantile_le_two_mul` |
| [`DualMeasures.lean`](Papers/arxiv_2306_14506/DualMeasures.lean) | Section 1 (`𝒫_α`), Proposition 2 Steps 1 & 2 | `withDensity_isDualProbMeasure`, `integrable_of_isDualProbMeasure`, `integral_abs_le_of_isDualProbMeasure`, `es_discrete_eq`, `key_inequality_discrete_nonpos`, `key_inequality_discrete_pos`, `exists_discrete_approx_above` |
| [`Properties.lean`](Papers/arxiv_2306_14506/Properties.lean) | Section 2, Proposition 1(a)–(e) | `integrableOn_vaR`, `es_mono_ae`, `es_add_const`, `monotone_es_of_antitone`, `tendsto_es_of_tendsto_ae`, `exists_nat_es_min_eq` |
| [`DualRepresentation.lean`](Papers/arxiv_2306_14506/DualRepresentation.lean) | Section 2, Proposition 2 Steps 2–3, Theorem 3, Remark 4 | `key_inequality_bounded_nonpos`, `key_inequality_bounded_pos`, `key_inequality_nonpos`, `key_inequality_pos`, `key_inequality`, `dual_representation`, `es_subadditive`, `dual_representation_bounded`, `dual_representation_bernoulli_example` |
| [`Papers/arxiv_2306_14506/`](Papers/arxiv_2306_14506/) | Root export umbrella | Re-exports all five modules |

## Source & Attribution

- **Title**: *An elementary proof of the dual representation of Expected Shortfall*
- **Author(s)**: Martin Herdegen, Cosimo Munari
- **Copyright**: Copyright © 2023 Martin Herdegen, Cosimo Munari (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.14506 (`arXiv:2306.14506v1`); arXiv q-fin.RM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

This document records a localized discrepancy observed in the compiled LaTeX source of Martin Herdegen and Cosimo Munari, *An elementary proof of the dual representation of Expected Shortfall* (`arXiv:2306.14506v1`), together with the verified counterexample and repair implemented in the formalization.

### 1. Pointwise bound inside the proof of Lemma 5(a) (Appendix A, `main.tex:414`)

- **Compiled claim**: In the proof of Lemma 5(a) (Appendix A), after writing `|q^+_β(X)| = q^+_β(X^+) - q^+_β(-X^-)` for `β ∈ (0, 1)`, the text concludes that
  $$|q^+_\beta(X)| = q^+_\beta(X^+) - q^+_\beta(-X^-) \le 2 q^+_\beta(|X|)$$
  by monotonicity (Lemma 5(b)).
- **Discrepancy**: While `q^+_β(X^+) ≤ q^+_β(|X|)` holds, `-q^+_β(-X^-)` is not bounded above by `q^+_β(|X|)` in general. Instead, passing from `-X^-` to `X^-` reflects the quantile level from `β` to `1 - β`, giving `-q^+_β(-X^-) ≤ q^+_{1 - β}(X^-) ≤ q^+_{1 - β}(|X|)`.
- **Counterexample**: Let `Ω = ℝ`, `P = 0.1 δ_{-10} + 0.9 δ_{-1}`, `X(ω) = ω`, and `β = 0.05`. Then `q^+_{0.05}(X) = -10`, so `|q^+_{0.05}(X)| = 10`, whereas `|X|` takes values `1` and `10` with probabilities `0.9` and `0.1`, giving `q^+_{0.05}(|X|) = 1` and `2 q^+_{0.05}(|X|) = 2 < 10`. This is formally verified in `Papers.arxiv_2306_14506.counterexample_abs_upperQuantile_le_two_mul` (`Quantiles.lean`).
- **Repair**: Lemma 5(a) itself (`∫_0^1 |q^+_β(X)| dβ < ∞`) remains completely true via the sharp pointwise inequality
  $$|q^+_\beta(X)| \le q^+_\beta(|X|) + q^+_{1 - \beta}(|X|)$$
  proved in `Papers.arxiv_2306_14506.abs_upperQuantile_le`, because integrating both `β ↦ q^+_β(|X|)` and `β ↦ q^+_{1 - β}(|X|)` over `(0, 1)` yields `2 E_P[|X|] < ∞` (`Papers.arxiv_2306_14506.integrableOn_abs_upperQuantile`).
