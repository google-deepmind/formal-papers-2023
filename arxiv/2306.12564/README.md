# A Threshold for the Best Two-term Underapproximation by Egyptian Fractions

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2306.12564v2` inside `namespace Papers.arxiv_2306_12564`.

## Formalization Notes

Source: Hùng Việt Chu, *"A Threshold for the Best Two-term Underapproximation by Egyptian Fractions"*, `arXiv:2306.12564v2` (`https://arxiv.org/abs/2306.12564`).

None.

## Source & Attribution

- **Title**: *A Threshold for the Best Two-term Underapproximation by Egyptian Fractions*
- **Author(s)**: Hùng Việt Chu (Hung Viet Chu)
- **Copyright**: Copyright © 2023 Hùng Việt Chu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.12564 (`arXiv:2306.12564v2`, submitted 2023-06-18); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope

Every definition, lemma, claim, proposition, theorem, corollary, and concrete example in
`arXiv:2306.12564v2` is formalized and proved under **standard Lean axioms** (`propext`,
`Classical.choice`, and `Quot.sound`), with no additional axioms or external conjecture hypotheses.

### Indexing Convention

The paper indexes greedy Egyptian fraction expansions 1-based as $\mathcal{G}(\theta) = (a_n)_{n=1}^\infty$
with $m$-th error term $e_m = \theta - \sum_{n=1}^m 1 / a_n$ ($e_0 = \theta$). In Lean, the
canonical shared greedy expansion `Real.egyptianGreedy θ : ℕ → ℕ` is 0-based while the remainder
sequence `Real.egyptianGreedyRem θ : ℕ → ℝ` matches $e_m$ directly:

- `Real.egyptianGreedy θ k` corresponds to $a_{k+1}$ ($k \ge 0$), so $a_1, a_2$ are indices `0, 1`.
- `Real.egyptianGreedyRem θ m` equals $e_m = \theta - \sum_{i < m} 1 / a_{i+1}$ ($m \ge 0$, with
  `Real.egyptianGreedyRem θ 0 = θ = e_0`).
- Finite $m$-term underapproximations are indexed over `Fin m`.
- In `Defs.lean`, `minIntInvStep θ` formalizes $\Delta(\theta) \in \mathbb{Z}_{\ge 0}$ (the
  smallest $m \in \mathbb{N}$ such that $e_m^{-1} \in \mathbb{N}$), paired with
  `upsilonNonneg p q` for the smallest $\ell \in \mathbb{N}$ with $p \mid q + \ell$, so
  $\Delta(p / q) \le \ell$ takes the direct form `minIntInvStep (p / q) ≤ upsilonNonneg p q`.

## Module Structure

### Shared Prerequisite Modules (`PaperLib`)

- `PaperLib.NumberTheory.DiophantineApproximation.EgyptianGreedy.Basic`:
  Greedy step `Real.egyptianGreedyStep`, remainder `Real.egyptianGreedyRem`, expansion
  `Real.egyptianGreedy`, quadratic growth and series convergence on $(0, 1]$, Nathanson's growth
  characterization `Real.exists_mem_Ioc_egyptianGreedy_eq_iff`, unit-fraction seeds, and Sylvester's
  sequence.
- `PaperLib.NumberTheory.DiophantineApproximation.EgyptianGreedy.Underapprox`:
  Finite-length optimality predicates `Real.IsBestEgyptianUnderapprox` and
  `Real.IsUniqueBestEgyptianUnderapprox`, Nathanson's two-term greedy bounds
  `Real.two_term_egyptianGreedy_bounds`, and the Ambro–Barcău–Muirhead reciprocal-product inequality
  `Real.sum_inv_lt_sum_inv_of_prod_le` / `Real.sum_inv_lt_sum_inv_of_prod_le_nat` with sharpness
  `Real.not_sum_inv_lt_of_not_monotone_fin_two`.
- `PaperLib.NumberTheory.DiophantineApproximation.EgyptianGreedy.RationalOptimality`:
  Product-plus-one greedy recurrence `Real.egyptianGreedy_div_add_one_eq_prod_add_one` and all-length
  unique best underapproximation `Real.isUniqueBestEgyptianUnderapprox_of_dvd_add_one` when
  $p \mid q + 1$ (Nathanson 2023, Theorems 1 and 5).

### Paper Modules (`Papers/arxiv_2306_12564/`)

- `Papers/arxiv_2306_12564/`:
  Public umbrella re-exporting all six modules below.
- `Papers/arxiv_2306_12564/Defs.lean`:
  Core definitions `upsilon`, `upsilonNonneg`, `bestNumDenom`, `phi`, `minIntInvStep`, and
  `gammaSet`; boundary limits `tendsto_phi_nhdsGT_inv_nat`, `tendsto_phi_nhdsLT_inv_nat` and
  discontinuity characterization `continuousWithinAt_phi_Ioc_iff` (Figure 1); and introductory
  examples `example_one_seventh`, `example_five_sixteenths`, and `example_one_step_two`.
- `Papers/arxiv_2306_12564/TwoTermUpsilonTwo.lean`:
  $\Upsilon(p, q) = 1$ remark `isUniqueBest_of_upsilon_eq_one`, Section 2.1 reduction lemmas
  `lp2` and `lp3`, Section 2.2 floor inequality `lp1`, and Theorem `mk01` ($\Upsilon(p, q) = 2$).
- `Papers/arxiv_2306_12564/TwoTermUpsilonThree.lean`:
  Appendix 6.1 and Section 2.3 floor bounds `lp50`, `lp11`, and `lp12`; Theorem `lc` and combined
  uniqueness `isUniqueBest_two_of_upsilon_le_three` for $\Upsilon(p, q) \le 3$, $p / q \ne 10 / 17$;
  and the exact tie classification at $10 / 17$ (`isBest_ten_seventeenths_two`,
  `ten_seventeenths_two_term_eq_iff`, `not_isUniqueBest_ten_seventeenths_two`).
- `Papers/arxiv_2306_12564/TwoTermGeFour.lean`:
  Section 3 and Appendix 6.2 threshold inequality `fthmIneq`, modular residue claims `cls1`, `cls2`,
  `cll5`, Theorem `fthm3`, Theorem `fthm`, counterexample construction
  `exists_upsilon_eq_not_isBest_two`, and the three-part main threshold Theorem `mk0`.
- `Papers/arxiv_2306_12564/Stepwise.lean`:
  Section 4 stepwise equivalence Theorem `mk` (`mk_tfae`), cubic-growth corollary `cor_cube_growth`,
  Proposition `mk2`, rational eventual strictness `cor_rational_eventually_lt`, full-agreement set
  characterization and irrationality (`cor_gammaSet_iff`, `gammaSet_eq`,
  `irrational_of_mem_gammaSet`), upper bound `minIntInvStep_le_upsilonNonneg`, sharpness Proposition
  `mk3`, and `example_seven_fifty_fourths`.
- `Papers/arxiv_2306_12564/FamilyRecurrence.lean`:
  Section 5 product-plus-one recurrences Theorem `mk4` ($\Upsilon(p, q) \mid q$) and Proposition
  `pl1` ($q$ odd, $\Upsilon(p, q) = 2$), counterexample `example_nine_twenty_eighths` ($\theta = 9/28$),
  prefix-product Claim `clll1`, and all-length unique optimality Theorem `fthm2` (with concrete
  witness `example_three_sevenths_unique_best`).

## Main Theorems

| Paper reference (`arXiv:2306.12564v2`) | Lean declaration (`Papers.arxiv_2306_12564`) |
|:--- |:--- |
| Theorem 1.3 (`mk0`) | `mk0` |
| Theorem 1.5 (`mk`) | `mk`, `mk_tfae` |
| Proposition 1.6 (`mk2`) | `mk2` |
| Corollaries 1.7 & 1.8 (rational eventual `<` & $\Gamma_N$) | `cor_rational_eventually_lt`, `cor_gammaSet_iff`, `gammaSet_eq` |
| Theorem 1.9 (`mk4`) | `mk4`, `mk4_succ`, `mk4_dvd_sub_one` |
| Proposition 1.10 (`pl1`) | `pl1`, `pl1_succ`, `pl1_dvd_sub_one` |
| Theorem 1.12 (`fthm2`) | `fthm2` |
| Theorem 2.5 (`mk01`) | `mk01` |
| Theorem 2.8 (`lc`) | `lc` |
| Theorem 3.1 (`fthm`) | `fthm` |
| Proposition 4.4 (`mk3`) | `mk3` |
