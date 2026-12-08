# `arXiv:2306.03281v1` — Exceptional Set of Transcendental Entire Functions in Several Variables

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under standard Lean axioms of D. Alves, J. Lelis, D. Marques, and P. Trojovský,
*On the Exceptional Set of Transcendental Entire Functions in Several Variables*
(`main.tex`, `arXiv:2306.03281v1`).

## Source & Attribution

- **Title**: *On the Exceptional Set of Transcendental Entire Functions in Several Variables*
- **Author(s)**: Diego Alves, Jean Lelis, Diego Marques, Pavel Trojovský
- **Copyright**: Copyright © 2023 Diego Alves, Jean Lelis, Diego Marques, Pavel Trojovský (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.03281 (`arXiv:2306.03281v1`); DOI: https://doi.org/10.1017/S0004972723001041; Bull. Aust. Math. Soc. 110 (2024) 64-71
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Upstream PaperLib Dependencies

- `Complex.holomorphicTaylorCoeff`, `Complex.hasSum_holomorphicTaylorCoeff_zero_of_isCompleteReinhardt`,
  `Complex.differentiableOn_tsum_monomialConvDomain`, `Complex.existsUnique_hasSum_monomial_of_isCompleteReinhardt`,
  `Complex.monomialBoundedSet`, `Complex.monomialConvDomain`,
  `Complex.pi_ball_subset_monomialConvDomain_of_mem_monomialBoundedSet`
  from `PaperLib.Analysis.SeveralComplexVariables.MonomialSeries.CauchyTaylor`;
- `Complex.IsTranscendentalEntire`, `Complex.isTranscendentalEntire_iff`
  from `PaperLib.Analysis.Complex.CasoratiWeierstrass`;
- `Complex.IsTranscendentalEntireOn`, `Complex.isTranscendentalEntireOn_iff`
  from `PaperLib.Analysis.SeveralComplexVariables.FiniteOrder.Basic`;
- `Complex.transcendental_rat_exp_of_isAlgebraic`, `Complex.transcendental_rat_pi`
  from `PaperLib.NumberTheory.SiegelShidlovsky.Defs`.

## Module Structure

Umbrella: [`Papers.arxiv_2306_03281`](Papers/arxiv_2306_03281/) (`Papers/arxiv_2306_03281/`).

| Module | Contents & Main Declarations | Source Anchor |
| :--- | :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2306_03281/Defs.lean) | Polydiscs (`polydisc`), algebraic/transcendental relations & functions (`SatisfiesAlgebraicRelationOn`, `IsAlgebraicOn`, `IsAlgebraicEntire`, `IsTranscendentalOn`, `IsTranscendentalEntire`), entire & polydisc power series (`HasPowerSeriesOnPolydiscIn`, `HasPowerSeriesCoeffIn`, `HasPowerSeriesOnPolydiscIn.differentiableOn`, `hasPowerSeriesCoeffIn_rat_iff`), exceptional sets (`exceptionalSetOn`, `exceptionalSet`), conjugation/countability/density helpers. | `main.tex:161-174` |
| [`AlgebraicEntire.lean`](Papers/arxiv_2306_03281/AlgebraicEntire.lean) | `differentiable_mvPolynomial_eval`, `isAlgebraicEntire_iff_exists_mvPolynomial_eval`, `isTranscendentalEntire_iff_differentiable_and_not_mvPolynomial`, `isTranscendentalEntire_finOne_iff`, `isTranscendentalEntire_iff_complexIsTranscendentalEntireOn`, `isTranscendentalEntire_of_infinite_holomorphicTaylorCoeff`, `isTranscendentalEntire_of_hasSum_infinite_support`, `not_isTranscendentalEntire_finZero`. | `main.tex:165` |
| [`Theorem2Poly.lean`](Papers/arxiv_2306_03281/Theorem2Poly.lean) | Polynomial $\ell^1$ length (`polyLength`), hyperplane avoidance (`hyperplanePoly`, `avoidingPoly`), positive-exponent combinatorics (`posExpFinset`, `pivotExp`), majorant bounds (`seqBound`), recursive polynomial/series construction (`StageInv`, `stagePoly`, `limitCoeff`, `limitFun`, `hasSum_limitFun`, `limitFun_eval_eq`, `limitFun_eq_zero_of_exists_zero`, `limitCoeff_injective_on_pivot`). | `main.tex:265-345` |
| [`Examples.lean`](Papers/arxiv_2306_03281/Examples.lean) | `isTranscendentalEntire_exp_mvPolynomial`, `isTranscendentalEntire_exp_add`, `isTranscendentalEntire_exp_mul`, `exceptionalSet_exp_add`, `exceptionalSet_exp_mul`, `exceptionalSet_exp_fin_prod`, `isTranscendentalEntire_exp_fin_prod`. | `main.tex:175-190` |
| [`Theorem2.lean`](Papers/arxiv_2306_03281/Theorem2.lean) | Multivariate and repaired univariate interpolation theorems (`teo2_exists_uncountable_transcendentalEntire`, `lemma1_exists_uncountable_transcendentalEntire`), counterexample to the unguarded univariate statement (`erratum_lemma1_missing_zero_inter`), joint non-vacuity witnesses (`teo2_nonvacuity_witness`, `lemma1_nonvacuity_witness`). | `main.tex:153-155, 201-203, 241-345` |
| [`Theorem1.lean`](Papers/arxiv_2306_03281/Theorem1.lean) | Main exceptional-set realization theorem (`teo1_exists_uncountable_transcendentalEntire_rat_exceptionalSet`) and joint non-vacuity witness (`teo1_nonvacuity_witness`). | `main.tex:195-197, 210-239` |

## Joint Intended-Domain Non-Vacuity Witnesses

* **`Papers.arxiv_2306_03281.teo2_nonvacuity_witness`** ([`Theorem2.lean:857-887`](Papers/arxiv_2306_03281/Theorem2.lean#L857-L887)): at `m = 2`, takes `X = {![0, 0], ![1, 0], ![0, 1]} ∪ range (n ↦ ![n + 1, n + 1])`, `K = ℚ* + iℚ` (explicitly avoiding `0`), and `E _ = ℚ̄`, proving all hypotheses simultaneously together with uncountability of solutions.
* **`Papers.arxiv_2306_03281.lemma1_nonvacuity_witness`** ([`Theorem2.lean:892-913`](Papers/arxiv_2306_03281/Theorem2.lean#L892-L913)): takes `A = ℕ`, `K = ℚ* + iℚ` (explicitly avoiding `0`), and `E _ = ℚ̄`, proving all hypotheses of the repaired univariate lemma simultaneously together with uncountability of solutions.
* **`Papers.arxiv_2306_03281.teo1_nonvacuity_witness`** ([`Theorem1.lean:380-423`](Papers/arxiv_2306_03281/Theorem1.lean#L380-L423)): at `m = 2`, takes `S = {![0, 0], ![Complex.I, 0], ![-Complex.I, 0]}` (a proper conjugation-invariant subset of `ℚ̄²` containing both `0` and non-real points), proving all hypotheses simultaneously together with uncountability of `ψ ∈ ℚ[[z₁, z₂]]` satisfying `exceptionalSet ψ = S`.

## Formalization Notes

1. **Origin compatibility hypothesis in `\label{lemma1}` (`main.tex:153-155`, `arXiv:2306.03281v1`)**:
   The stated univariate lemma assumes only that $A \subseteq \mathbb{C}$ is countable and $\mathbb{K}, E_\alpha \subseteq \mathbb{C}$ are dense ($\alpha \in A$), and concludes that there exist uncountably many transcendental entire functions $f \in \mathbb{K}[[z]]$ satisfying $f(\alpha) \in E_\alpha$ for all $\alpha \in A$. Because every power series $f(z) = \sum_{n=0}^\infty c_n z^n \in \mathbb{K}[[z]]$ evaluates at $0$ to $f(0) = c_0 \in \mathbb{K}$, taking $A = \{0\}$, $\mathbb{K} = \mathbb{Q} + i\mathbb{Q}$, and $E_\alpha = (\mathbb{Q} + \sqrt{2}) + i\mathbb{Q}$ gives $E_0 \cap \mathbb{K} = \emptyset$ by irrationality of $\sqrt{2}$, leaving an empty (hence countable) solution set. Notably, the authors explicitly include the corresponding condition $(0,\dots,0) \in X \implies E_{(0,\dots,0)} \cap \mathbb{K} \neq \emptyset$ in the multivariate generalization `\label{teo2}` (`main.tex:202`).
   - **Counterexample (under standard Lean axioms)**: [`Papers.arxiv_2306_03281.erratum_lemma1_missing_zero_inter`](Papers/arxiv_2306_03281/Theorem2.lean#L88-L137) in [`Theorem2.lean`](Papers/arxiv_2306_03281/Theorem2.lean).
   - **Sharp repaired theorem & downstream completeness**: [`Papers.arxiv_2306_03281.lemma1_exists_uncountable_transcendentalEntire`](Papers/arxiv_2306_03281/Theorem2.lean#L808-L852) adds the exact necessary and sufficient origin compatibility hypothesis `(h0 : (0 : ℂ) ∈ A → (E 0 ∩ K).Nonempty)` and proves uncountability of solutions under standard Lean axioms (with joint intended-domain non-vacuity verified by [`Papers.arxiv_2306_03281.lemma1_nonvacuity_witness`](Papers/arxiv_2306_03281/Theorem2.lean#L892-L913)); all multivariate results (`\label{teo2}` and `\label{teo1}`) are proved with zero omissions.
