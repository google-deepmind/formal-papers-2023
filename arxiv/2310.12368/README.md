# Isomorphism Classes of Idempotent Evolution Algebras (`arXiv:2310.12368v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Yangjiang Wei and Yi Ming Zou**, *"Isomorphism classes of idempotent
evolution algebras"*, `arXiv:2310.12368v1` (*Linear Algebra and its Applications*, 2023, DOI:
https://doi.org/10.1016/j.laa.2023.06.006), proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2310_12368`.

## Formalization Notes

The notes below record three statement and arithmetic discrepancies identified in Section 6 of the
compiled preprint `main.tex` (`arXiv:2310.12368v1`, Yangjiang Wei
and Yi Ming Zou, *Isomorphism classes of idempotent evolution algebras*, *Linear Algebra and its
Applications*, 2023, DOI: https://doi.org/10.1016/j.laa.2023.06.006), together with their
formalized finite-field counterexamples and amended statements under standard Lean axioms. All
results in Sections 1–5 hold verbatim as stated in `arXiv:2310.12368v1`.

---

### 1. Normalized `p = 2` Contribution `b_1` in Equation (6.38) and Theorem 6.1

- **Source location**: `main.tex` (`arXiv:2310.12368v1`),
  Section 6, Equation (6.38) (line 1426) and the `p = 2` row of Theorem 6.1 (lines 1448–1468).
- **Note**: In Subsection 6.2, Equation (6.15) (line 1041)
  derives for characteristic `p = 2` the Burnside contribution
  $$B(\{1, 1, 2\}) = \frac{1}{4} q (q - 1)^4 (q^6 + q^5 + 2 P_3).$$
  When dividing by `(q - 1)^4` in Equation (6.38) (line 1426), an extra factor of
  `q` is written in front of `2 P_3`:
  $$b_1 := \frac{1}{4} q (q^6 + q^5 + 2 q P_3) \quad \text{(printed)}$$
  instead of
  $$b_1 = \frac{1}{4} q (q^6 + q^5 + 2 P_3).$$
- **Formalized counterexample**: Over `𝔽_4` (`GaloisField 2 2`, `p = 2`, `q = 4`, `P_3(3) = 1`),
  `Papers.arxiv_2310_12368.partitionContribution_part112_div_galoisField_2_2`
  (`Papers/arxiv_2310_12368/DimFourTransposition.lean`) proves
  `B({1, 1, 2}) / (4 - 1)^4 = 5122`, whereas the printed expression evaluates to `5128`
  (`5122 ≠ 5128`).
- **Amended formalization**: `Papers.arxiv_2310_12368.dimFourTermB1` (`Defs.lean`),
  `Papers.arxiv_2310_12368.partitionContribution_part112_div` (`DimFourTransposition.lean`), and
  `Papers.arxiv_2310_12368.numIsoClasses_dim_four_char_two` (`DimFourSummary.lean`).

---

### 2. Subcase (6.3a2) Count `b_2({1, 3}, t)` in Equations (6.20)–(6.22), (6.39), and Theorem 6.1

- **Source location**: `main.tex` (`arXiv:2310.12368v1`),
  Section 6.3, Equations (6.20)–(6.22) (lines 1137–1162), Equation
  (6.39) (lines 1430–1435), and the `p = 2` and `p > 3` rows of Theorem 6.1
  (lines 1448–1468) whenever `3 ∣ (q - 1)`.
- **Note**: In subcase (6.3a2) (`t_1 = t_2 t_3 t_4 = 1`, `x_{11} = 0`, `p ≠ 3`,
  `x_{14}, x_{41} ∈ 𝔽_q^×`), row operations reduce nonsingularity to that of the `3 × 3` row
  circulant matrix with first row `(x_{42} - b', t_2^2 x_{43} - b', t_2^2 t_3^2 x_{44} - b')`,
  where `b' = \frac{1}{3}(1 + x_{42} + t_2^2 x_{43} + t_2^2 t_3^2 x_{44})` and the row sum
  `(x_{42} - b') + (t_2^2 x_{43} - b') + (t_2^2 t_3^2 x_{44} - b') = -1` is fixed. When
  `3 ∣ (q - 1)` and `ω ∈ 𝔽_q^×` has multiplicative order `3`, nonsingularity of this `3 × 3`
  circulant matrix holds if and only if its three eigenvalues `(-1, v_1, v_2)` at `(1, ω, ω^2)`
  lie in `{-1} × 𝔽_q^× × 𝔽_q^×` (`(q - 1)^2` choices), while the shift parameter `b' ∈ 𝔽_q`
  ranges freely over all `q` elements of `𝔽_q` (since `x_{42} + t_2^2 x_{43} + t_2^2 t_3^2 x_{44}
  = 3 b' - 1` determines `(x_{42}, x_{43}, x_{44})` bijectively from `(b', v_1, v_2)`). Together
  with `(q - 1)^2` choices of `(x_{14}, x_{41}) ∈ (𝔽_q^×)^2`, this yields
  $$b_2(\{1, 3\}, t) = q (q - 1)^4$$
  rather than `(q - 1)^5` in Equation (6.20) (line 1138). Adding
  `b_1({1, 3}, t) = q^2 (q - 1)^4` from Equation (6.19) gives:
  - Equation (6.21): `b({1, 3}, t) = q (q + 1) (q - 1)^4` (rather than `(q - 1)^4 (q^2 + q - 1)`)
    when `3 ∣ (q - 1)`;
  - Equation (6.22): `B({1, 3}) = \frac{1}{3} q (q + 1) (q - 1)^6` (rather than
    `\frac{1}{3} (q - 1)^6 (q^2 + q - 1)`) when `3 ∣ (q - 1)`;
  - Equation (6.39):
    $$b_2' = \frac{1}{3}\bigl[P_3 q (q + 1) (q - 1)^2 + (1 - P_3) q (q - 1) (q + 1)^2\bigr]$$
    (rather than `\frac{1}{3}[P_3 (q - 1)^2 (q^2 + q - 1) + (1 - P_3) q (q - 1) (q + 1)^2]`).
- **Formalized counterexamples**:
  - Over `𝔽_4` (`GaloisField 2 2`, `p = 2`, `q = 4`, `3 ∣ 3`):
    `Papers.arxiv_2310_12368.fixedMatrixCount_part13_one_galoisField_2_2`
    (`DimFourThreeCycle.lean`) proves `b({1, 3}, 1) = 1620 ≠ 1539` and
    `B({1, 3}) / 3^4 = 60 ≠ 57`; combined with Item 1,
    `Papers.arxiv_2310_12368.numIsoClasses_dim_four_galoisField_2_2_discrepancy`
    (`DimFourSummary.lean`) proves `\mathcal{N}(4, 𝔽_4) = 1529152 ≠ 1529155`.
  - Over `𝔽_7` (`ZMod 7`, `p = 7 > 3`, `q = 7`, `3 ∣ 6`, isolating `b_2'` alone since `p > 3`):
    `Papers.arxiv_2310_12368.fixedMatrixCount_part13_one_zmod7` (`DimFourThreeCycle.lean`) proves
    `b({1, 3}, 1) = 72576 ≠ 71280` and `B({1, 3}) / 6^4 = 672 ≠ 660`, and
    `Papers.arxiv_2310_12368.numIsoClasses_dim_four_zmod7_discrepancy` (`DimFourSummary.lean`)
    proves `\mathcal{N}(4, 𝔽_7) = 894382692 ≠ 894382680`.
- **Amended formalization**: `Papers.arxiv_2310_12368.dimFourTermB2'` (`Defs.lean`),
  `Papers.arxiv_2310_12368.fixedMatrixCountPart13ZeroDiag_eq`,
  `Papers.arxiv_2310_12368.fixedMatrixCount_part13_of_eq_one`,
  `Papers.arxiv_2310_12368.partitionContribution_part13`, and
  `Papers.arxiv_2310_12368.partitionContribution_part13_div` (`DimFourThreeCycle.lean`), and
  `Papers.arxiv_2310_12368.numIsoClasses_dim_four` (`DimFourSummary.lean`).

---

### 3. Factor-Indicator Substitution for `𝔽_5` in Example 6.1

- **Source location**: `main.tex` (`arXiv:2310.12368v1`),
  Section 6, Example 6.1 (lines 1476–1482).
- **Note**: By Equation (6.8) (lines 926–928), the factor
  indicator is `P_m = P_m(q - 1)` (equal to `1` if `m ∣ (q - 1)` and `0` otherwise). For `q = 5`,
  `q - 1 = 4`, so `P_5(5 - 1) = P_5(4) = 0` (`5 ∤ 4`) and `P_4(5 - 1) = P_4(4) = 1` (`4 ∣ 4`).
  In the displayed calculation for `\mathcal{N}(4, 𝔽_5)` (lines 1478–1481), `+ 24` (`24 P_5` with
  `P_5 = 1`, contributing `+1` after division by `24`) is included in `b_0`, and
  `\frac{1}{4}(5 - 1)^2 (5 + 1) = 24` (`P_4 = 0`) is written in `b_4'` instead of
  `\frac{1}{4}(5 - 1)^3 = 16` (`P_4 = 1`), yielding `18,915,940` instead of
  `18,915,940 - 1 - 8 = 18,915,931` (note that `b_2'` is unaffected for `q = 5` since `3 ∤ 4`).
- **Formalized counterexample and repaired value**:
  `Papers.arxiv_2310_12368.numIsoClasses_dim_four_zmod5` and
  `Papers.arxiv_2310_12368.numIsoClasses_dim_four_zmod5_discrepancy` (`DimFourSummary.lean`)
  prove `numIsoClasses 4 (ZMod 5) = 18915931`, `18915931 ≠ 18915940`,
  `factorIndicator 5 (5 - 1) = 0`, and `factorIndicator 4 (5 - 1) = 1`.

## Source & Attribution

- **Title**: *Isomorphism classes of idempotent evolution algebras*
- **Author(s)**: Yangjiang Wei, Yi Ming Zou
- **Copyright**: Copyright © 2023 Yangjiang Wei, Yi Ming Zou (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.12368 (`arXiv:2310.12368v1`); DOI: https://doi.org/10.1016/j.laa.2023.06.006; *Linear Algebra and its Applications* (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` form an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: Formalizes Sections 1–6 of `arXiv:2310.12368v1`, including the Elduque–Labra
  monomial-congruence criterion and semidirect-product orbit bijection over arbitrary fields
  (Section 1), the partition-indexed Burnside counting formula in general dimension `n` over finite
  fields (Section 2), the block-diagonal and reduced cycle-matrix linear systems and vanishing
  criterion (Section 3), and the explicit closed-form isomorphism-class enumerations in dimensions
  `n = 2` (Section 4), `n = 3` (Section 5), and `n = 4` (Section 6), together with concrete
  finite-field evaluations across every characteristic and divisibility regime.
- **Source discrepancies**: Three Section 6 formula/evaluation discrepancies in `arXiv:2310.12368v1`
  — the extra factor `q` on `2 P_3` in Equation (6.38) (`b_1`), the `3 ∣ (q - 1)` subcase count in
  Equations (6.20)–(6.22) and (6.39) (`b_2'`), and the `P_5(4)` / `P_4(4)` substitution for `𝔽_5`
  in Example 6.1 — are repaired and paired with compiling counterexamples over `𝔽_4`, `𝔽_7`, and
  `𝔽_5`; see `## Formalization Notes` for full details.

## Canonical Upstream Carriers

The formalization states all results directly on shared `Mathlib`, `TauCeti`, and `PaperLib`
carriers:

- `PaperLib.Algebra.EvolutionAlgebra.Basic` and
  `PaperLib.Algebra.EvolutionAlgebra.Automorphism`: `EvolutionAlgebra.IsEvolutionAlgebra`,
  `EvolutionAlgebra.IsNaturalBasis`, `EvolutionAlgebra.structureMatrix`, and
  `NonAssocAlgebra.IsPerfect`.
- `PaperLib.LinearAlgebra.Matrix.CirculantSpectral`: `Matrix.rowCirculant`,
  `Matrix.circulantPoly`, and coprimality criteria for invertibility of circulant matrices.
- `TauCeti.GroupTheory.Perm.Partition` and `TauCeti.LinearAlgebra.Matrix.Block`:
  `Equiv.Perm.fullCycleType`, `Equiv.Perm.partition`, and block-diagonal matrix operations.
- `Mathlib`: `SemidirectProduct`, `MulAction.orbitRel.Quotient`, `Nat.Partition`, `GL (Fin n) F`,
  `NonUnitalAlgEquiv`, `ZMod`, and `GaloisField`.

## Module Map

All declarations reside in `namespace Papers.arxiv_2310_12368` and are re-exported by
`Papers/arxiv_2310_12368/`:

| Module | Paper Section | Highlights |
|:--- |:--- |:--- |
| `Defs.lean` | Sections 1–6 | `IdempotentEvolutionModel`, `IdempotentEvolutionIsoClass`, `numIsoClasses`, `MonomialSemidirect`, `permOfPartition`, `partitionDenom`, `fixedMatrixCount`, `partitionContribution`, `factorIndicator`, `dimFourTermB0`..`dimFourTermB4'` |
| `OrbitBijection.lean` | Section 1 | `isPerfect_colEvolutionAlgebra_iff_isUnit` (`(1.1)`), `elduque_labra_isomorphic_iff` (Theorem 1.1), `isoClassEquivOrbit` & `numIsoClasses_eq_card_orbits` (Corollary 1.1) |
| `BurnsideCounting.lean` | Section 2 | `sum_card_fixedBy_eq_of_isConj` (Lemma 2.1), `card_conjClassOfPartition`, `numIsoClasses_one`, `numIsoClasses_eq_sum_partitionContribution` (Theorem 2.1) |
| `BlockSystem.lean` | Section 3 | `systemMatrix`, `cycleBlock`, `systemMatrix_det_eq_prod_cycleBlock_det`, `reducedCycleMatrix`, `fixedMatrixCount_eq_zero_of_not_conditions` (Theorem 3.1), Examples 3.1 & 3.2 |
| `DimTwo.lean` | Section 4 | `partitionContribution_part11`, `partitionContribution_part2`, `numIsoClasses_dim_two` (Theorem 4.1 & Table 1), finite-field witnesses |
| `DimThree.lean` | Section 5.1–5.3 | `univ_partition_three`, `partitionContribution_part111`, `partitionContribution_part12`, `partitionContribution_part3`, `sum_partitionContribution_dim_three` |
| `DimThreeSummary.lean` | Section 5 | `numIsoClasses_dim_three` (Theorem 5.1 & Tables 2–4) and concrete evaluations across all 10 table regimes |
| `DimFourFixed.lean` | Section 6.1 | `sum_fixedMatrixCount_part1111`, `partitionContribution_part1111`, `partitionContribution_part1111_div` (`b_0`) |
| `DimFourTransposition.lean` | Section 6.2 | `partitionContribution_part112`, `partitionContribution_part112_div` (repaired `b_1`, `b_1'`), `partitionContribution_part112_div_galoisField_2_2` |
| `DimFourThreeCycle.lean` | Section 6.3 | `fixedMatrixCount_part13_of_eq_one`, `partitionContribution_part13`, `partitionContribution_part13_div` (`b_2`, repaired `b_2'`), `𝔽_4` and `𝔽_7` witnesses |
| `DimFourCycles.lean` | Sections 6.4–6.5 | `partitionContribution_part22_div` (`b_3`, `b_3'`), `partitionContribution_part4_div` (`b_4`, `b_4'`) |
| `DimFourSummary.lean` | Section 6 | `univ_partition_four`, `numIsoClasses_dim_four` (Theorem 6.1 & Table 5), Example 6.1 (`𝔽_2` and repaired `𝔽_5`), and `𝔽_4` / `𝔽_5` / `𝔽_7` counterexample witnesses |
