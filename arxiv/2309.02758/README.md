# Pumping Lemmata for Recognizable Weighted Languages over Artinian Semirings

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Pumping Lemmata for Recognizable Weighted Languages over Artinian
Semirings* by Andreas Maletti and Nils Oskar Nuernbergk (`arXiv:2309.02758v1`). Every compiled
definition, example, lemma, theorem, and corollary from `main.tex` (`arXiv:2309.02758v1`,
including the recalled infinite-alphabet vector-space theorem of Reutenauer) is formalized
unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with one
clarified non-emptiness hypothesis noted in [Formalization Notes](#formalization-notes).

## Source & Attribution

- **Title**: *Pumping Lemmata for Recognizable Weighted Languages over Artinian Semirings*
- **Author(s)**: Andreas Maletti, Nils Oskar Nuernbergk
- **Copyright**: Copyright © 2023 Andreas Maletti, Nils Oskar Nuernbergk (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.02758 (`arXiv:2309.02758v1`); DOI: https://doi.org/10.4204/EPTCS.386.13
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

All declarations live inside `namespace Papers.arxiv_2309_02758` and are exported by
`Papers/arxiv_2309_02758/`:

- `Papers/arxiv_2309_02758/Defs.lean` — Core definitions and API: `BooleanSemiring`,
  `semimoduleLength` (via `Order.height (⊤ : Submodule S M)`, agreeing with `Module.length` for
  modules over rings), `HasFiniteLength`, Lemma 3.3 (`semimoduleLength_range_le`),
  `IsArtinianSemiring`, `IsPseudoregular`, `piDualEquiv`, `LinearRepresentation`, `IsRecognizable`,
  `wordLength`, `IsSubword`, and `IsQuasipower`.
- `Papers/arxiv_2309_02758/Semimodules.lean` — Section 3 results and examples: vector-space length
  (`semimoduleLength_eq_finrank`, `hasFiniteLength_of_finiteDimensional`), `ℓ(ℤ) = ∞`
  (`semimoduleLength_int_eq_top`), `AddInftyNNRat` (`Example 3.2(iii)`), `QMax` (`Example 3.4`),
  `ℓ(ℚᵐᵃˣ ⊕ ℚᵐᵃˣ) = ∞` (`Lemma 3.5`), length over rings (`Theorem 3.6`), equivalence with
  `IsArtinianRing` and the `DualNumber ℚ` (`ℚ[x]/(x^2)`) example, and `Theorem 3.8` (`inj=surj`).
- `Papers/arxiv_2309_02758/Pseudoregular.lean` — Section 4 results: `Lemma 4.1`
  (`isPseudoregular_iff_exists_factor`), `Lemma 4.3` (`isPseudoregular_iff_bijective_restrictRange`,
  `isPseudoregular_iff_range_inf_ker_eq_bot`), `Theorem 4.4`
  (`pseudoregular_seq_nonvanishing_window`, `pseudoregular_seq_infinite`), and `Lemma 4.5`
  (`isPseudoregular_pow_semimoduleLength`).
- `Papers/arxiv_2309_02758/Reutenauer.lean` — Unconditional exterior-power proof of `Theorem 5.7`
  (`reutenauer_exists_subword_isPseudoregular`, after Reutenauer [REUT80, Theorem 3]) using
  `Mathlib.LinearAlgebra.ExteriorPower`.
- `Papers/arxiv_2309_02758/Pumping.lean` — Section 5 pumping lemmata: `Theorem 5.1`
  (`classic_pumping_lemma` via `DFA.pumping_lemma`, plus `isRegular_iff_isRecognizable_boolean`),
  `Lemma 5.3` (`exists_subword_isQuasipower`, `exists_subword_isQuasipower_of_finite`), `Lemma 5.4`
  (`exists_subword_isPseudoregular_of_isQuasipower`), `Theorem 5.5`
  (`pumping_lemma_of_hasFiniteLength`), unnumbered `Corollary` of Theorem 5.5
  (`pumping_lemma_of_isArtinianSemiring`), `Example 5.6` (`not_isRecognizable_anbn`),
  `Theorem 5.8` (`pumping_lemma_pow_of_hasFiniteLength`,
  `pumping_lemma_pow_of_hasFiniteLength_letter`, `pumping_lemma_pow_counterexample_empty`),
  `Theorem 5.9` (`pumping_lemma_of_finite_semiring_rep`, `pumping_lemma_of_finite_semiring`), and
  the non-degenerate intended-domain witness `dualNumber_rat_pumping_witness`.

## Source Correspondence

| Source item (`main.tex`) | Lean declaration(s) |
| :--- | :--- |
| Section 2 (`main.tex:247-401`) | `BooleanSemiring`, `piDualEquiv`, `LinearRepresentation`, `IsRecognizable`, `isRecognizable_iff_exists_finite` |
| Definition 3.1 (`main.tex:411-427`) | `semimoduleLength`, `HasFiniteLength`, `semimoduleLength_eq_moduleLength` |
| Example 3.2 (`main.tex:431-458`) | `semimoduleLength_eq_finrank`, `hasFiniteLength_of_finiteDimensional`, `semimoduleLength_int_eq_top`, `hasFiniteLength_of_finite`, `AddInftyNNRat.semimoduleLength_addInftyNNRat`, `AddInftyNNRat.not_exists_injective_addMonoidHom_addInftyNNRat` |
| Lemma 3.3 (`finitemap`, `main.tex:464-468`) | `semimoduleLength_range_le` |
| Example 3.4 (`main.tex:500-516`) | `semimoduleLength_self_of_semifield`, `QMax`, `QMax.semimoduleLength_qMax` |
| Lemma 3.5 (`counterexample`, `main.tex:518-521`) | `QMax.semimoduleLength_qMax_prod_eq_top` |
| Theorem 3.6 (`artinrings`, `main.tex:576-588`) | `semimoduleLength_eq_add_quotient`, `semimoduleLength_prod_ring`, `hasFiniteLength_prod_ring`, `semimoduleLength_le_mul_of_fin_gen` |
| Definition 3.7 (`main.tex:652-673`) | `IsArtinianSemiring`, `isArtinianSemiring_iff_fin_free`, `isArtinianSemiring_iff_isArtinianRing`, `isArtinianSemiring_of_finite`, `isArtinianSemiring_of_field`, `isArtinianSemiring_dualNumber_rat` |
| Theorem 3.8 (`inj=surj`, `main.tex:679-684`) | `surjective_iff_injective_of_isArtinianSemiring`, `surjective_of_injective_of_hasFiniteLength`, `injective_of_surjective_of_isArtinianSemiring` |
| Lemma 4.1 (`pseudocharacterization`, `main.tex:749-758`) | `isPseudoregular_iff_exists_factor` |
| Definition 4.2 (`main.tex:778-782`) | `IsPseudoregular` |
| Lemma 4.3 (`main.tex:805-812`) | `isPseudoregular_iff_bijective_restrictRange`, `isPseudoregular_iff_range_inf_ker_eq_bot` |
| Theorem 4.4 (`sequence`, `main.tex:831-842`) | `pseudoregular_seq_nonvanishing_window`, `pseudoregular_seq_infinite` |
| Lemma 4.5 (`pseudopower`, `main.tex:917-921`) | `isPseudoregular_pow_semimoduleLength` |
| Theorem 5.1 (`thm:classic`, `main.tex:948-954`) | `classic_pumping_lemma`, `isRegular_iff_isRecognizable_boolean` |
| Definition 5.2 (`main.tex:980-990`) | `IsQuasipower` |
| Lemma 5.3 (`quasipower`, `main.tex:999-1006`) | `quasipowerBound`, `exists_subword_isQuasipower`, `exists_subword_isQuasipower_of_finite` |
| Lemma 5.4 (`quasi=pseudo`, `main.tex:1012-1020`) | `exists_subword_isPseudoregular_of_isQuasipower` |
| Theorem 5.5 (`pumping1`, `main.tex:1048-1059`) | `pumping_lemma_of_hasFiniteLength` |
| Corollary of Theorem 5.5 (unnumbered, `cor:pump`, `main.tex:1093-1102`) | `pumping_lemma_of_isArtinianSemiring` |
| Example 5.6 (`main.tex:1104-1121`) | `not_isRecognizable_anbn` |
| Theorem 5.7 (`main.tex:1131-1137`) | `reutenauer_exists_subword_isPseudoregular` |
| Theorem 5.8 (`main.tex:1146-1153`) | `pumping_lemma_pow_of_hasFiniteLength`, `pumping_lemma_pow_of_hasFiniteLength_letter` (see [Formalization Notes](#formalization-notes)) |
| Theorem 5.9 (`main.tex:1160-1170`) | `pumping_lemma_of_finite_semiring_rep`, `pumping_lemma_of_finite_semiring` |

## Formalization Notes

- **Non-emptiness hypothesis in Theorem 5.8 (`main.tex:1146-1153`, `arXiv:2309.02758v1`)**:
  The compiled statement writes "If there exists $w \in \mathrm{supp}\, L$ with
  $w = a b^N c$, then the set $\{a b^k c \mid k \in \mathbb{N}\} \cap \mathrm{supp}\, L$ is
  infinite" without specifying $b \neq \varepsilon$ (or stating $b \in \Sigma$). When $a, b, c \in
  \Sigma^*$ are arbitrary words, taking $b = \varepsilon$ yields a singleton set
  $\{a c\} \cap \mathrm{supp}\, L$, which is finite even when $a c \in \mathrm{supp}\, L$.
  This is witnessed under standard Lean axioms by the 1-state constant-$1$ linear representation
  over $\mathbb{Q}$ in `Papers.arxiv_2309_02758.pumping_lemma_pow_counterexample_empty`. Adding
  the sharp hypothesis $b \neq \varepsilon$ (`hb : b ≠ 1`) yields
  `Papers.arxiv_2309_02758.pumping_lemma_pow_of_hasFiniteLength`, and when $b \in \Sigma$ is a
  single letter, non-emptiness holds automatically
  (`Papers.arxiv_2309_02758.pumping_lemma_pow_of_hasFiniteLength_letter`).
