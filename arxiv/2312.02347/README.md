# Some New Results on Pseudo $n$-Strong Drazin Inverses in Rings (`arXiv:2312.02347v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of Jian Cui, Peter Danchev, and Yuedi Zeng, *Some New Results on Pseudo $n$-Strong Drazin Inverses in Rings* (`arXiv:2312.02347v1`, DOI `10.1142/s0219498826502725`, *Journal of Algebra and Its Applications*, 2025).

## Formalization Notes

This section records statement discrepancies discovered during formalization of Jian Cui, Peter Danchev, and Yuedi Zeng, *Some New Results on Pseudo $n$-Strong Drazin Inverses in Rings* (`arXiv:2312.02347v1`, DOI `10.1142/s0219498826502725`, *Journal of Algebra and Its Applications*, 2025) against `main.tex`, together with machine-checked counterexamples and amended formulations proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Fixed-$y$ Conditions in Corollary 2.7 (`main.tex:562–574`)

- **Compiled source claim** (`main.tex:562–574`, Corollary 2.7):
  Given $a, y \in R$, $e = a y$, and $n \in \mathbb{N}$ ($n \ge 1$), the paper states that the following four conditions are equivalent:
  1. $y \in \mathrm{comm}^2(a)$, $y a y = y$, and $a^n - a y \in \sqrt{J(R)}$;
  2. $e^2 = e \in \mathrm{comm}^2(a)$ and $a^n - e \in \sqrt{J(R)}$;
  3. $y \in \mathrm{comm}^2(a)$, $y a y = y$, $a - a^2 y \in \sqrt{J(R)}$, and $a - a^{n+1} \in \sqrt{J(R)}$;
  4. $(1 - e)^2 = 1 - e \in \mathrm{comm}^2(a)$, $a + (1 - e) \in U(R)$, $a (1 - e) \in \sqrt{J(R)}$, and $a - a^{n+1} \in \sqrt{J(R)}$.

- **Note**:
  Because $y$ and $a$ are fixed and $e$ is defined by $e = a y$, items (2) and (4) constrain $y$ only through the product $a y$. Neither (2) nor (4) requires $y a y = y$ or $y \in \mathrm{comm}^2(a)$ (or even $a y = y a$), so (2) and (4) do not imply (1) or (3).

- **Machine-checked counterexample** (`Papers.arxiv_2312_02347.exists_counterexample_pnsDrazin_fixed_y_cor` in `Papers/arxiv_2312_02347/PseudoPolarBridge.lean`):
  In the commutative ring $R = \mathbb{Q} \times \mathbb{Q}$, take $a = (1, 0) \ne 0$ and $y = (1, 1)$, so $e = a y = (1, 0)$. Then for every $n \ge 1$, conditions (2) and (4) hold, while $y a y = (1, 0) \ne (1, 1) = y$, so both (1) and (3) fail.

- **Repaired formalizations** (`Papers/arxiv_2312_02347/PseudoPolarBridge.lean`):
  - `isPnsDrazinInverseOf_iff_isPseudoDrazinInverseOf_and_sub_pow`: items (1) and (3) are equivalent unconditionally for arbitrary fixed $a, y \in R$ ($1 \le n$).
  - `isPnsDrazinInverseOf_tfae_fixed_y`: adjoining `Commute a y` and `y * a * y = y` to items (2) and (4) yields the full four-way equivalence for fixed $a, y \in R$.
  - `isPnsDrazinInvertible_four_tfae`: existentially quantifying over $y$ in (1), (3) and over idempotents $e$ in (2), (4) recovers the intended elementwise equivalence.

---

### 2. Example on $\mathbb{Z}_6$ in Remark 3.10(2) (`main.tex:937–945`)

- **Compiled source claim** (`main.tex:937–945`, Remark 3.10(2)):
  To illustrate that $a \in R^\diamond$ need not imply $1 - a \in R^\diamond$, the paper considers $R = \mathbb{Z}_6$ with trivial involution $* = 1_R$ and asserts that:
  1. $0$ and $1$ are the only projections of $R$; and
  2. for $n = 2$ and $a = -1 \in \mathbb{Z}_6$, the element $1 - a = 2 \in \mathbb{Z}_6$ is not $pns$-$*$-Drazin invertible.

- **Note**:
  Both assertions about $\mathbb{Z}_6$ fail because $6$ is composite:
  1. $3^2 = 9 \equiv 3 \pmod 6$ and $4^2 = 16 \equiv 4 \pmod 6$, with $3^* = 3$ and $4^* = 4$, so $3$ and $4$ are nontrivial projections in $\mathbb{Z}_6$;
  2. for $n = 2$ and $1 - (-1) = 2 \in \mathbb{Z}_6$, taking $p = 4$ gives a projection in $\mathrm{comm}^2(2)$ with $2^2 - 4 = 0 \in \sqrt{J(\mathbb{Z}_6)}$, so $2$ *is* $pns$-$*$-Drazin invertible at $n = 2$ with $2^\diamond = 2$ (indeed, since $x^2$ is idempotent for every $x \in \mathbb{Z}_6$, every element of $\mathbb{Z}_6$ is $pns$-$*$-Drazin invertible at $n = 2$).

- **Machine-checked counterexamples and valid repairs** (`Papers/arxiv_2312_02347/StarJacobson.lean`):
  - `zmod6_erratum_remark_3_10_of_star_eq_id` and `zmod6_erratum_remark_3_10`: formally prove that in $\mathbb{Z}_6$ with trivial involution, $\sqrt{J(\mathbb{Z}_6)} = \{0\}$, $3$ and $4$ are projections distinct from $0$ and $1$, $1 - (-1) = 2$ is $pns$-$*$-Drazin invertible at $n = 2$ with $2^\diamond = 2$, and every $x \in \mathbb{Z}_6$ is $pns$-$*$-Drazin invertible at $n = 2$.
  - `zmod5_starPnsDrazin_not_one_sub` (finite repair in $\mathbb{Z}_5$ with $* = \mathrm{id}$) and `rat_starPnsDrazin_not_one_sub` (characteristic-zero repair in $\mathbb{Q}$ with $* = \mathrm{id}$): formally verify the paper's general thesis that $a \in R^\diamond$ does not imply $1 - a \in R^\diamond$ — in both $\mathbb{Z}_5$ and $\mathbb{Q}$, $\sqrt{J(R)} = \{0\}$, $0$ and $1$ are the only projections, $a = -1$ is $pns$-$*$-Drazin invertible at $n = 2$, while $1 - (-1) = 2$ is not.

## Source & Attribution

- **Title**: *Some New Results on Pseudo n-Strong Drazin Inverses in Rings*
- **Author(s)**: Jian Cui, Peter Danchev, Yuedi Zeng
- **Copyright**: Copyright © 2025 Jian Cui, Peter Danchev, Yuedi Zeng (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.02347 (`arXiv:2312.02347v1`); DOI: https://doi.org/10.1142/s0219498826502725; Journal of Algebra and Its Applications
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every compiled definition, lemma, proposition, theorem, corollary, example, and remark in Sections 1–4 of `main.tex` (`arXiv:2312.02347v1`) is formalized in `namespace Papers.arxiv_2312_02347` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms and zero `sorry`s.
- The open question in Section 4 (Conjecture 4.3, `main.tex:1053–1054`) is formalized as a `Prop` predicate `Papers.arxiv_2312_02347.PseudoPiPolarPiUUConjecture.{u}`, together with its unconditional resolution under a nil Jacobson radical (`pseudoPiPolarPiUUConjecture_of_forall_jacobson_nil`).
- Two local statement discrepancies in the source preprint (fixed-$y$ conditions in Corollary 2.7, and the $\mathbb{Z}_6$ example in Remark 3.10(2)) are witnessed by machine-checked counterexamples and paired with amended formulations in [Formalization Notes](#formalization-notes); all downstream results are proved in full.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** `Papers.arxiv_2312_02347.PseudoPiPolarPiUUConjecture.{u}` (Conjecture 4.3, `main.tex:1053–1054`, formalized as a `Prop` predicate and resolved unconditionally for rings with nil Jacobson radical in `pseudoPiPolarPiUUConjecture_of_forall_jacobson_nil`).

## Module Map

### Paper Modules (`Papers/arxiv_2312_02347/`)

- [`Papers/arxiv_2312_02347/`](Papers/arxiv_2312_02347/) — top-level umbrella module re-exporting all six submodules.
- [`Defs.lean`](Papers/arxiv_2312_02347/Defs.lean) — definitions and basic API for `IsPnsDrazinInverseOf`, `IsPnsDrazinInvertible`, `pnsDrazinInverse`, `pnsSpectralIdem`, `IsStarPnsDrazinInverseOf`, `IsStarPnsDrazinInvertible`, `starPnsDrazinInverse`, Remark 3.2 equivalence, `IsPseudoPiPolarRing`, `IsSpecialLocalRing`, and `PseudoPiPolarPiUUConjecture`.
- [`SpectralEquality.lean`](Papers/arxiv_2312_02347/SpectralEquality.lean) — Section 2 radical calculus (Lemma 2.1), Mosić's idempotent characterization and explicit inverse formula (Lemma 2.2), seven-way `List.TFAE` characterization of $a^\Pi = b^\Pi$ (Theorem 2.3), specializations (Corollary 2.4 and Corollary 2.5), and a noncommutative $M_3(\mathbb{Q})$ joint witness.
- [`PseudoPolarBridge.lean`](Papers/arxiv_2312_02347/PseudoPolarBridge.lean) — Section 2 four-way characterization bridging $pns$-Drazin and pseudo Drazin invertibility (Theorem 2.6), fixed-$y$ counterexample and repairs (Corollary 2.7), $M_k(F)$ separation example (Example 2.8), and pseudo-polar power characterization (Corollary 2.9).
- [`StarCline.lean`](Papers/arxiv_2312_02347/StarCline.lean) — Section 3 star-projection criterion (Proposition 3.3), radical/nilpotent/Jacobson/idempotent examples (Example 3.4), Mosić's generalized Cline formula for $pns$-Drazin inverses under $a b a = a c a$ (Lemma 3.5), $M_2(S)$ failure example (Example 3.6), Cline's formula for $pns$-$*$-Drazin inverses under $a b a = b a^2 = a^2 c = a c a$ (Theorem 3.7), the $b = c$ corollary (Corollary 3.8), and a noncommutative $M_3(\mathbb{Q})$ joint witness.
- [`StarJacobson.lean`](Papers/arxiv_2312_02347/StarJacobson.lean) — Section 3 extended Jacobson's lemma for $pns$-Drazin inverses (Lemma 3.9), the $M_2(S)$ and $\mathbb{Z}_6$/$\mathbb{Z}_5$/$\mathbb{Q}$ remarks (Remark 3.10(1)–(2)), extended Jacobson's lemma for $pns$-$*$-Drazin inverses (Theorem 3.11), the $b = c$ corollary (Corollary 3.12), and a noncommutative $M_3(\mathbb{Q})$ joint witness.
- [`PseudoPiPolar.lean`](Papers/arxiv_2312_02347/PseudoPiPolar.lean) — Section 4 theory of pseudo $\pi$-polar rings, characterization of periodic rings (Theorem 4.1), $\sqrt{J(R)} = R^{\mathrm{qnil}}$ proposition (Proposition 4.2), displayed three-way `List.TFAE` (line 1044), $\mathbb{Z}_{(p)}$ example, nil-radical resolution of Conjecture 4.3, corner hereditariness (Proposition 4.4), special local rings and characteristic-zero field non-examples, upper-triangular $T_n(R)$ equivalence (Proposition 4.5), Chen–Yang–Zhou $M_2(\mathbb{Z}_{(2)})$ counterexample, and $M_n(R)$ permanence under $a - a^m \in R^{\mathrm{nil}}$ (Proposition 4.6).

### Reusable `PaperLib/` Library Modules

- `PaperLib.RingTheory.Jacobson.SqrtJacobson` — radical of the Jacobson radical `Ring.sqrtJacobson`, commuting/unit/power/perturbation calculus, quasinilpotence inclusion, isomorphism/opposite/corner/local bridges, and upper-triangular diagonal criterion.
- `PaperLib.RingTheory.GeneralizedInverse.PseudoDrazin` — bicommutant helpers, `Ring.IsPseudoDrazinInverseOf`, `Ring.IsPseudoDrazinInvertible`, `Ring.pseudoDrazinInverse`, `Ring.IsPseudoPolarElem`, `Ring.IsPseudoPolarRing`, strong cleanness, corner hereditariness, and upper-triangular pseudo-polarity over commutative local rings.
- `PaperLib.RingTheory.Artinian.PeriodicRing` — `Ring.IsPeriodicRing`, `Ring.IsPiUURing`, strong $\pi$-regularity bridges, Borooah–Diesl–Dorsey matrix strong $\pi$-regularity, Chacron's criterion / Bell's theorem, and the Cui–Danchev characterization.

## Source Correspondence

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2312_02347` |
|:--- |:--- |
| §1 def. of $pns$-Drazin inverse (`main.tex:212–219`) & §2 $a^\Pi$ (`292–295`) | `IsPnsDrazinInverseOf`, `IsPnsDrazinInvertible`, `pnsDrazinInverse`, `pnsSpectralIdem` (`Defs.lean`) |
| Lemma 2.1 (`main.tex:272–279`) | `Commute.mul_mem_sqrtJacobson_left`, `Commute.add_mem_sqrtJacobson`, `Commute.isUnit_add_of_mem_sqrtJacobson`, `Ring.mem_sqrtJacobson_mul_unit_iff`, `Ring.mem_sqrtJacobson_pow_iff` (`SqrtJacobson.lean`); `mem_sqrtJacobson_tfae` (`SpectralEquality.lean`) |
| Lemma 2.2 (`main.tex:283–290`) | `isPnsDrazinInvertible_iff_exists_idempotent`, `eq_pnsSpectralIdem_of_isIdempotentElem_sub_mem_sqrtJacobson`, `pnsDrazinInverse_eq_ringInverse_mul_pow_mul`, `IsPnsDrazinInvertible.pnsDrazinInverse_eq_ringInverse_mul` (`SpectralEquality.lean`) |
| Theorem 2.3 (`main.tex:301–318`) | `pnsSpectralIdem_eq_tfae` (`SpectralEquality.lean`) |
| Corollary 2.4 (`main.tex:442–446`) | `isPnsDrazinInvertible_and_pnsSpectralIdem_eq_iff` (`SpectralEquality.lean`) |
| Corollary 2.5 (`main.tex:466–472`) | `isPnsDrazinInvertible_and_pnsSpectralIdem_eq_one_iff`, `isPnsDrazinInvertible_and_pnsSpectralIdem_eq_zero_iff` (`SpectralEquality.lean`) |
| Theorem 2.6 (`main.tex:493–500`) | `isPnsDrazinInvertible_tfae`, `isPnsDrazinInvertible_iff_isPseudoDrazinInvertible_and_sub_pow` (`PseudoPolarBridge.lean`) |
| Corollary 2.7 (`main.tex:562–574`) | `exists_counterexample_pnsDrazin_fixed_y_cor` (counterexample), `isPnsDrazinInverseOf_iff_isPseudoDrazinInverseOf_and_sub_pow`, `isPnsDrazinInverseOf_tfae_fixed_y`, `isPnsDrazinInvertible_four_tfae` (`PseudoPolarBridge.lean`; see [Formalization Notes](#formalization-notes)) |
| Example 2.8 on $M_k(F)$ (`main.tex:576–581`) | `matrix_sqrtJacobson_eq_nilpotents_field`, `matrix_isPseudoDrazinInvertible_field`, `matrix_not_isPnsDrazinInvertible_of_not_isNilpotent_sub_pow`, `matrix_exists_isPseudoDrazinInvertible_not_isPnsDrazinInvertible` (`PseudoPolarBridge.lean`) |
| Corollary 2.9 (`main.tex:583–587`) | `isPnsDrazinInvertible_iff_exists_pseudoPolar_pow` (`PseudoPolarBridge.lean`) |
| Definition 3.1 & Remark 3.2 (`main.tex:620–643`) | `IsStarPnsDrazinInverseOf`, `IsStarPnsDrazinInvertible`, `starPnsDrazinInverse`, `isStarPnsDrazinInvertible_iff_isPnsDrazinInvertible_and_star_pnsSpectralIdem`, `isStarPnsDrazinInvertible_iff_isPnsDrazinInvertible_and_isStarProjection` (`Defs.lean`) |
| Proposition 3.3 (`main.tex:649–655`) | `isStarPnsDrazinInvertible_iff_exists_isStarProjection`, `starPnsDrazinInverse_eq_ringInverse_mul_pow_mul`, `IsStarPnsDrazinInvertible.starPnsDrazinInverse_eq_ringInverse_mul` (`StarCline.lean`) |
| Example 3.4 (`main.tex:671–674`) | `isStarPnsDrazinInvertible_of_mem_sqrtJacobson`, `starPnsDrazinInverse_of_mem_sqrtJacobson`, `isStarPnsDrazinInvertible_of_isNilpotent`, `isStarPnsDrazinInvertible_of_mem_jacobson`, `IsIdempotentElem.isStarPnsDrazinInvertible_iff_isStarProjection` (`StarCline.lean`) |
| Lemma 3.5 (`main.tex:704–710`) | `cline_isPnsDrazinInvertible_iff`, `cline_pnsDrazinInverse_left`, `cline_pnsDrazinInverse_right` (`StarCline.lean`) |
| Example 3.6 (`main.tex:714–726`) | `clineFailureMatrixA`, `clineFailureMatrixB`, `clineFailure_example_trivialStar`, `clineFailure_example_transpose` (`StarCline.lean`) |
| Theorem 3.7 (`main.tex:730–736`) | `starCline_isStarPnsDrazinInvertible_iff`, `starCline_starPnsDrazinInverse_left`, `starCline_starPnsDrazinInverse_right` (`StarCline.lean`) |
| Corollary 3.8 (`main.tex:767–769`) | `starCline_mul_comm_isStarPnsDrazinInvertible_iff`, `starCline_mul_comm_starPnsDrazinInverse_left`, `starCline_mul_comm_starPnsDrazinInverse_right` (`StarCline.lean`) |
| Lemma 3.9 (`main.tex:777–795`) | `jacobsonLemma_isPnsDrazinInvertible_iff`, `jacobsonLemma_pnsDrazinInverse_right`, `jacobsonLemma_pnsDrazinInverse_left` (`StarJacobson.lean`) |
| Remark 3.10(1) (`main.tex:928–936`) | `starJacobsonFailure_example_trivialStar`, `starJacobsonFailure_example_transpose` (`StarJacobson.lean`) |
| Remark 3.10(2) (`main.tex:937–945`) | `zmod6_erratum_remark_3_10_of_star_eq_id`, `zmod6_erratum_remark_3_10` (counterexample), `zmod5_starPnsDrazin_not_one_sub`, `rat_starPnsDrazin_not_one_sub` (`StarJacobson.lean`; see [Formalization Notes](#formalization-notes)) |
| Theorem 3.11 (`main.tex:949–964`) | `starJacobson_isStarPnsDrazinInvertible_iff`, `starJacobson_starPnsDrazinInverse_right`, `starJacobson_starPnsDrazinInverse_left` (`StarJacobson.lean`) |
| Corollary 3.12 (`main.tex:986–988`) | `starJacobson_mul_comm_isStarPnsDrazinInvertible_iff`, `starJacobson_mul_comm_starPnsDrazinInverse_right`, `starJacobson_mul_comm_starPnsDrazinInverse_left` (`StarJacobson.lean`) |
| §4 pseudo $\pi$-polar rings & strong cleanness (`main.tex:999–1001`) | `IsPseudoPiPolarRing` (`Defs.lean`), `isPseudoPiPolarRing_iff_exists_idempotent`, `IsPseudoPiPolarRing.isPseudoPolarRing`, `IsPseudoPiPolarRing.isStronglyCleanRing`, `isPseudoPiPolarRing_iff_isPseudoPolarRing_and_forall_sub_pow`, `isPseudoPiPolarRing_iff_isPseudoPolarRing_and_forall_isUnit_pow_sub_one` (`PseudoPiPolar.lean`) |
| Theorem 4.1 (`main.tex:1010–1012`) | `isPeriodicRing_iff_isPseudoPiPolarRing_and_jacobson_nil`, `IsPeriodicRing.isPseudoPiPolarRing` (`PseudoPiPolar.lean`) |
| Proposition 4.2 (`main.tex:1027–1029`) | `IsPseudoPiPolarRing.sqrtJacobson_eq_quasinilpotentSet` (`PseudoPiPolar.lean`) |
| Displayed equivalence (`main.tex:1044`) | `isPeriodicRing_tfae` (`PseudoPiPolar.lean`) |
| $\mathbb{Z}_{(p)}$ example (`main.tex:1048–1050, 1072`) | `localization_int_atPrime_isSpecialLocalRing`, `localization_int_atPrime_isPseudoPiPolarRing`, `localization_int_atPrime_not_isPiUURing` (`PseudoPiPolar.lean`) |
| Conjecture 4.3 & nil-radical remark (`main.tex:1053–1056`) | `PseudoPiPolarPiUUConjecture` (`Defs.lean`), `isStronglyPiRegular_and_isPeriodicRing_of_isPseudoPiPolarRing_of_jacobson_nil`, `pseudoPiPolarPiUUConjecture_of_forall_jacobson_nil` (`PseudoPiPolar.lean`) |
| Proposition 4.4 (`main.tex:1062–1064`) | `IsIdempotentElem.isPseudoPiPolarRing_corner` (`PseudoPiPolar.lean`) |
| Special local rings & non-examples (`main.tex:1071–1073`) | `IsSpecialLocalRing` (`Defs.lean`), `isSpecialLocalRing_iff_exists_add_jacobson`, `isLocalRing_isPseudoPiPolarRing_iff_isSpecialLocalRing`, `not_isPseudoPiPolarRing_of_charZero`, `rat_not_isPseudoPiPolarRing` (`PseudoPiPolar.lean`) |
| Proposition 4.5 on $T_n(R)$ (`main.tex:1078–1083`) | `isSpecialLocalRing_tfae_upperTriangularSubring` (`PseudoPiPolar.lean`) |
| $M_2(\mathbb{Z}_{(2)})$ counterexample (`main.tex:1094`) | `not_isStronglyCleanRing_two_localization_int_two`, `not_isPseudoPiPolarRing_two_localization_int_two` (`PseudoPiPolar.lean`) |
| Proposition 4.6 on $M_n(R)$ (`main.tex:1098–1100`) | `matrix_isPseudoPiPolarRing_of_forall_isNilpotent_sub_pow`, `matrix_isPeriodicRing_of_forall_isNilpotent_sub_pow` (`PseudoPiPolar.lean`) |
