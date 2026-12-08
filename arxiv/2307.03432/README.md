# Gibbs Measures for a Hard-Core Model with a Countable Set of States

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of U. A. Rozikov, R. M. Khakimov, and M. T. Makhammadaliev,
*"Gibbs measures for a Hard-Core model with a countable set of states"*,
`arXiv:2307.03432` (https://arxiv.org/abs/2307.03432).

## Formalization Notes

Source: U. A. Rozikov, R. M. Khakimov, M. T. Makhammadaliev, *"Gibbs measures for a Hard-Core model with a countable set of states"*, `arXiv:2307.03432` (`RKhM-jezl-eng.tex`), proved under standard Lean axioms.

### 1. Odd Spin Period $q$ in Lemma 1, Corollary 1, Lemma 3, and Corollary 4

- **Compiled location**: Section 2, Lemma 1 and Corollary 1 (`RKhM-jezl-eng.tex`, lines 137–166, Eqs. (4)–(5)) and Section 3, Lemma 3 and Corollary 4 (`RKhM-jezl-eng.tex`, lines 409–445, Eq. (19)).
- **Statement in source**: Lemma 1 asserts that for *any* $q \ge 1$ in Eq. (3), (1) if $z_{i+q} = z_i$ for all $i \in \mathbb{Z}$, then $\lambda_{i+q} = \lambda_i$, and (2) if $q$ is odd, Eq. (3) has no $q$-periodic positive solutions; Corollary 1 immediately concludes that if a normalized solution ($z_0 = \lambda_0 = 1$) has period $q$, then $\lambda_i \in \{1, \lambda_1, \dots, \lambda_{q-1}\}$ for all $i \in \mathbb{Z}$. Lemma 3 and Corollary 4 state the analogous claims for $(z_{i+q}, \widetilde{z}_{i+q}) = (z_i, \widetilde{z}_i)$ in Eq. (18).
- **Mathematical analysis**: In Eq. (3) (and Eq. (18)), even spin indices $2i$ use the two-term branch numerator $z_{2i-1} + z_{2i+1}$, whereas odd spin indices $2i+1$ use the three-term branch numerator $z_{2i} + z_{2i+1} + z_{2i+2}$. When $q$ is even, shifting by $q$ preserves spin parity, so $z_{i+q} = z_i$ cancels identical branch factors, implying $\lambda_{i+q} = \lambda_i$ and hence $\lambda_i \in \{\lambda_0, \lambda_1, \dots, \lambda_{q-1}\}$ as asserted in Corollaries 1 and 4. When $q$ is odd, shifting by $q$ swaps even and odd spin indices, so Eq. (4) (lines 146–148) does not hold as written; instead Eq. (5) equates an odd-index branch factor with an even-index branch factor. Consequently, without assuming $\lambda_{i+q} = \lambda_i$ on the model's activity sequence (or restricting to even $q$), Lemma 1, Corollary 1, Lemma 3, and Corollary 4 all fail for odd $q$: at $q = 1$, $z_i = \widetilde{z}_i = 1$ solves both normalized systems with positive bounded activities $\lambda_{2i} = 1$ and $\lambda_{2i+1} = (2/3)^k$, giving $\lambda_1 = (2/3)^k \notin \{\lambda_0\} = \{1\}$ for every $k \ge 1$. Conversely, once the activity sequence satisfies $\lambda_{i+q} = \lambda_i$, Part 2 of Lemmas 1 and 3 goes through verbatim for every odd $q$ and $k \ge 1$.
- **Formal counterexamples**:
  - `Papers.arxiv_2307_03432.odd_periodic_counterexample` (`Papers/arxiv_2307_03432/Periodicity.lean`) — refutes Lemma 1 and Corollary 1 at $q = 1$ for every $k \ge 1$.
  - `Papers.arxiv_2307_03432.odd_periodic_pair_counterexample` (`Papers/arxiv_2307_03432/Periodicity.lean`) — refutes Lemma 3 and Corollary 4 at $q = 1$ for every $k \ge 1$.
- **Formalized repairs**:
  - Even $q$ (`Even q`): `IsTISolution.activity_periodic_of_even`, `IsTIBoundaryLaw.activity_mem_range_of_even`, `IsTwoPeriodicTreeSolution.activity_periodic_of_even`, and `IsTwoPeriodicTreeBoundaryLaw.activity_mem_range_of_even` (`Papers/arxiv_2307_03432/Periodicity.lean`).
  - Odd $q$ (`Odd q`) under $q$-periodic positive activities $\lambda_{i+q} = \lambda_i$: `IsTISolution.not_odd_periodic_of_activity_periodic` and `IsTwoPeriodicTreeSolution.not_odd_periodic_of_activity_periodic` (`Papers/arxiv_2307_03432/Periodicity.lean`).

### 2. Coordinate $z_{4i+2}$ in Equation (16) and Theorem 2

- **Compiled location**: Section 2, Case $q = 4$, Eq. (16) (`RKhM-jezl-eng.tex`, lines 366–369) and Theorem 2 (`RKhM-jezl-eng.tex`, line 383).
- **Statement in source**: For $k \ge 2$, $\lambda_2 > 0$, and $0 < \lambda \le \lambda_{cr}^{(1)}(k, \lambda_2)$, Eq. (16) displays the unique $4$-periodic translation-invariant boundary-law solution as $(\dots, 1, a^*, 1, a^*, 1, a^*, \dots)$, placing $1$ at every index $4i + 2$, whereas Eq. (17) (line 373) writes $(\dots, 1, a^*, \lambda_2, a^*, 1, \dots)$ for the same diagonal solution $(a^*, a^*)$ when $\lambda > \lambda_{cr}^{(1)}$.
- **Mathematical analysis**: By Corollary 3 (`RKhM-jezl-eng.tex`, lines 173–175), any normalized $4$-periodic solution of Eq. (3) satisfies $z_{4i} = 1$, $z_{4i+1} = a^*$, $z_{4i+2} = \lambda_2$, and $z_{4i+3} = c^*$. When $(a, c) = (a^*, a^*)$, the $(4i+2)$-entry is $\lambda_2$, which equals $1$ only in the special case $\lambda_2 = 1$ (treated in `[RM1]`, cf. Remark 3). For $\lambda_2 \neq 1$, the alternating vector $(\dots, 1, a^*, 1, a^*, \dots)$ has $z_2 = 1 \neq \lambda_2$ and therefore does not satisfy the $i = 1$ even-spin equation $z_2 = \lambda_2 ((z_1 + z_3)/(z_{-1} + z_1))^k = \lambda_2$.
- **Formal counterexample**:
  - `Papers.arxiv_2307_03432.eq16_general_lam2_counterexample` (`Papers/arxiv_2307_03432/TranslationInvariant.lean`)
- **Formalization**:
  - `Papers.arxiv_2307_03432.theorem2_q4_ti_classification` (`Papers/arxiv_2307_03432/TranslationInvariant.lean`) states the unique $4$-periodic boundary law for $0 < \lambda \le \lambda_{cr}^{(1)}(k, \lambda_2)$ with $z_{4i+2} = \lambda_2$ (`q4Seq lam2 aStar aStar`), matching Corollary 3 and the first branch of Eq. (17).

## Source & Attribution

- **Title**: *Gibbs measures for a Hard-Core model with a countable set of states*
- **Author(s)**: U. A. Rozikov, R. M. Khakimov, M. T. Makhammadaliev
- **Copyright**: Copyright © 2023 U. A. Rozikov, R. M. Khakimov, M. T. Makhammadaliev (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.03432 (`arXiv:2307.03432v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Verification Scope

All definitions, lemmas, propositions, corollaries, and theorems of `arXiv:2307.03432` are
formalized inside `namespace Papers.arxiv_2307_03432` and proved solely from standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero external megatheorems,
and zero unproved conjecture hypotheses. In particular, Kesten's two-cycle lemma, the $S$-shaped
three-fixed-point bound, and the Kolmogorov construction of infinite-volume non-probability Gibbs
measures on `MeasureTheory.Measure (V → ℤ)` from boundary laws are all proved constructively.

Minor mathematical discrepancies in the preprint regarding odd spin periods $q$ in Lemmas 1 and 3
(and Corollaries 1 and 4) and the $(4i+2)$-coordinate in Eq. (16) are documented
with formal counterexamples and amended statements in `## Formalization Notes`.

## Module Map

- `Papers/arxiv_2307_03432/` — Root umbrella exporting all modules of the formalization.
- `Papers/arxiv_2307_03432/Defs.lean` — Cayley trees (`IsCayleyTree`, `CayleyTreeVertex`,
  `cayleyTreeGraph`), the countable $\mathrm{wand}$ graph (`wandAdj`, `IsWandAdmissible`),
  Hamiltonian (`hamiltonian`), general and specialized boundary laws (`IsBoundaryLaw`,
  `IsTIBoundaryLaw`, `IsTwoPeriodicTreeBoundaryLaw`), finite-volume cylinder specifications and
  infinite-volume Gibbs measures (`finiteVolumeWeight`, `finiteVolumeGibbsMeasure`,
  `IsGibbsMeasureOfBoundaryLaw`, `IsQPeriodicTIGibbsMeasure`, `IsQPeriodicTwoPeriodicGibbsMeasure`),
  normalisability (`IsNormalisable`), and critical thresholds (`lambdaCr1`, `lambdaCr2`,
  `lambdaCr3`).
- `Papers/arxiv_2307_03432/Periodicity.lean` — Section 2 Lemma 1 and Corollaries 1–3 for
  translation-invariant boundary laws, Section 3 Lemma 3 and Corollaries 4–6 for $2$-periodic tree
  boundary laws, and counterexamples `odd_periodic_counterexample` and
  `odd_periodic_pair_counterexample`.
- `Papers/arxiv_2307_03432/BoundaryLawMeasure.lean` — Constructive existence and scalar uniqueness
  of infinite-volume Gibbs measures associated with positive boundary laws on locally finite trees
  (`exists_isGibbsMeasureOfBoundaryLaw`, `existsUnique_isGibbsMeasureOfBoundaryLaw`,
  `isGibbsMeasureOfBoundaryLaw_unique_up_to_scalar`), infinite total mass `μ Set.univ = ⊤` for
  non-normalisable and spin-periodic boundary laws, and tree realization bridges for
  translation-invariant and $2$-periodic boundary laws.
- `Papers/arxiv_2307_03432/SShapedKesten.lean` — Section 3 Definition 4 (`IsSShaped`) and the
  at-most-three fixed-point theorem (`IsSShaped.card_fixedPoints_le_three`), Lemma 4
  (`kesten_lemma_Icc`, `kesten_lemma_unit`), and parametric $S$-shaped bifurcation
  (`isSShaped_paramComp`, `paramSystem_classification`).
- `Papers/arxiv_2307_03432/TranslationInvariant.lean` — Section 2 translation-invariant
  classification: Case $q = 2$ (`existsUnique_pos_root_q2`, `theorem1_q2_ti_uniqueness`) and Case
  $q = 4$ (`lemma2_existsUnique_pos_root`, `proposition1_q4_solutions`,
  `eq16_general_lam2_counterexample`, `theorem2_q4_ti_classification`).
- `Papers/arxiv_2307_03432/PeriodicMeasures.lean` — Section 3 $2$-periodic tree classification:
  Case $q = 2$ (`remark5_q2Map_mapsTo`, `q2Delta_properties`, `isSShaped_q2Composite`,
  `proposition2_q2_solutions`, `theorem3_q2_periodic_classification`, `theorem3_q2_gibbs_measures`)
  and Case $q = 4$ (`lemma5_q4_symmetry`, `quadOperatorW`, `lemma6_invariant_sets`,
  `remark6_I1_I2_to_TI`, `proposition3_I3_unique`, `q4I4AuxR_properties`, `isSShaped_q4I4Composite`,
  `proposition4_I4_solutions`, `theorem4_q4_periodic_classification`, `theorem4_q4_gibbs_measures`).
