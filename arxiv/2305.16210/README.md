# Constrained Radius Estimates Of Certain Analytic Functions (`arXiv:2305.16210v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`,
with zero `sorry`s and zero external axioms) of Meghna Sharma, Naveen Kumar Jain, and Sushil Kumar,
*"Constrained Radius Estimates Of Certain Analytic Functions"*
(`2022-RadiusEstimates-Meghna.tex`, `arXiv:2305.16210v1`).

## Scope & Formalization Status

- **Sound definitions, disc bounds, and universal radius lower bounds**: All three constrained
  classes (`InClassK1`, `InClassK2`, `InClassK3`, corresponding to Definitions 2.1–2.3), universal
  non-emptiness witnesses via `Complex.mccartyExtremal`, the transform disc identity (Eq. (3.12)),
  Carathéodory factorizations (Eqs. (3.13), (3.26), and (3.40)), Euclidean disc bounds (Eqs. (3.14),
  (3.27), and (3.42)), and all 30 universal starlike radius lower bounds across the ten Ma–Minda
  subclasses in Theorems 3.1, 3.3, and 3.5 are formally proved under standard Lean axioms.
- **Statement repair (Theorem 3.3(vii), Eq. (3.22))**: The printed lune polynomial
  (`thm2PolyLunePrinted`, Eq. (3.22)) is strictly negative on `[0, 1]` (`thm2PolyLunePrinted_neg`);
  the formalization proves the repaired polynomial `thm2PolyLune` derived from the proof's disc
  condition.
- **Valid sharpness cases**: Exact sharpness is formally proved for all ten subclasses at `b = 0`
  (Theorem 3.1) and `(b, c) = (0, 0)` (Theorem 3.3), for the four right-boundary subclasses
  (`lemniscateKernel`, `sineKernel`, `nephroidKernel`, `sigmoidKernel`) across real `|b| ≤ 1`
  (Theorem 3.1) and real `|c| ≤ 1`, `|2 * b - c| ≤ 1`, `0 ≤ c * (2 * b - c)` (Theorem 3.3), and
  for the six left-boundary subclasses at `(b, c) = (0, 0)` (Theorem 3.5).
- **Refuted universal sharpness claims & witness typos**: As documented in `## Formalization Notes`,
  the `"All estimates are sharp."` claims in Theorem 3.1 and Theorem 3.3 do not hold across all
  admissible parameters (and non-sharpness is likewise verified at `(b, c) = (1 / 3, 1)` for
  Theorem 3.5); four explicit printed witness formulas with `i`/sign typos (Eqs. (2.1), (2.3),
  (3.15), and (3.29)) are also refuted and replaced.

## Formalization Notes

Notes on statement discrepancies and witness formula errors in
`2022-RadiusEstimates-Meghna.tex` (`arXiv:2305.16210v1`, Meghna
Sharma, Naveen Kumar Jain, Sushil Kumar, *"Constrained Radius Estimates Of Certain Analytic
Functions"*). All refutations and counterexamples below are formally proved in Lean 4 under
**standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) using genuine canonical
carriers satisfying all standing and local hypotheses of the preprint.

### 1. Theorem 3.1 — Over-Claimed Universal Sharpness (Theorem 3.1, Remark 3.2, Figure 1)

- **Statement in source (Theorem 3.1)**: After stating the ten radius equations `(i)–(x)`
  (Eqs. (3.1)–(3.10)) for `InClassK1 b` (`|b| ≤ 1`), Theorem 3.1 concludes:
  `"All estimates are sharp."`, and the proof's Remark 3.2 states that sharpness for
  `S*_P`, `S*(α)`, `S*_e`, `S*_c`, `S*_{\leftmoon}`, and `S*_R` is attained at `z = -i * ρ` when
  `b < 0` (illustrated in Figure 1 at `b = -1` for `S*_P` and `S*(0.5)`).
- **Note**: For all six left-boundary subclasses `(i)`, `(ii)` (`0 ≤ α < 1`), `(iv)`,
  `(v)`, `(vii)`, and `(viii)`, universal sharpness fails already at the admissible boundary
  parameter `b = -1` (`‖(-1 : ℂ)‖ = 1`), where `InClassK1 (-1)` is non-empty
  (`Papers.arxiv_2305_16210.inClassK1_nonempty_neg_one`) and collapses by Carathéodory boundary
  rigidity to the single function `z ↦ z / (1 + z) ^ 2`
  (`Papers.arxiv_2305_16210.inClassK1_neg_one_logDerivNormalized_eq`). Moreover, even at the
  strictly interior negative parameter `b = -1 / 2` (`‖(-1 / 2 : ℂ)‖ = 1 / 2 < 1`, non-empty via
  `Papers.arxiv_2305_16210.inClassK1_nonempty_neg_half`) with `α = 0`, the Theorem 3.1(ii) root
  `thm1RadiusStarlikeOrder 0 1` is strictly smaller than the actual `S*(0)` starlike radius of
  `InClassK1 (-1 / 2)`. In Figure 1 (`K1b_SP.pdf`, `K1b_Salpha.pdf`), the outer shaded disc
  reaches the boundary `1 / 2`, whereas the actual mapped region of `z * f_{-1}' / f_{-1}` stays
  strictly inside the half-plane/parabola (`> 0.6` in `K1b_Salpha.pdf`).
- **Formal disproofs (under standard Lean axioms)**:
  - `Papers.arxiv_2305_16210.thm1RadiusParabolic_lt_starlikeRadius_neg_one`,
    `Papers.arxiv_2305_16210.not_forall_thm1_parabolic_sharp`
  - `Papers.arxiv_2305_16210.thm1RadiusStarlikeOrder_lt_starlikeRadius_neg_one`,
    `Papers.arxiv_2305_16210.not_forall_thm1_starlikeOrder_sharp` (`0 ≤ α < 1`)
  - `Papers.arxiv_2305_16210.thm1RadiusExponential_lt_starlikeRadius_neg_one`,
    `Papers.arxiv_2305_16210.not_forall_thm1_exponential_sharp`
  - `Papers.arxiv_2305_16210.thm1RadiusCardioid_lt_starlikeRadius_neg_one`,
    `Papers.arxiv_2305_16210.not_forall_thm1_cardioid_sharp`
  - `Papers.arxiv_2305_16210.thm1RadiusLune_lt_starlikeRadius_neg_one`,
    `Papers.arxiv_2305_16210.not_forall_thm1_lune_sharp`
  - `Papers.arxiv_2305_16210.thm1RadiusRational_lt_starlikeRadius_neg_one`,
    `Papers.arxiv_2305_16210.not_forall_thm1_rational_sharp`
  - `Papers.arxiv_2305_16210.thm1RadiusStarlikeOrder_zero_lt_starlikeRadius_neg_half`
- **Valid cases formalized**: All ten subclasses are sharp at `b = 0`, and the four right-boundary
  subclasses `(iii)`, `(vi)`, `(ix)`, `(x)` are sharp for all real `|b| ≤ 1` (`Theorem1.lean`).

### 2. Theorem 3.3 — Over-Claimed Universal Sharpness (Theorem 3.3, Remark 3.4)

- **Statement in source (Theorem 3.3)**: For `InClassK2 b c` (`|b| ≤ 1`,
  `|c| ≤ 1`, `m = |4b - 2c| ≤ 2`, `n = |2c|`), Theorem 3.3 concludes after `(i)–(x)`
  (Eqs. (3.16)–(3.25)): `"All estimates are sharp."`
- **Note**: At `(b, c) = (0, 1)` (`‖0‖ ≤ 1`, `‖1‖ ≤ 1`, `‖4 * 0 - 2 * 1‖ = 2 ≤ 2`, where
  `InClassK2 0 1` is non-empty by `Papers.arxiv_2305_16210.inClassK2_nonempty_zero_one`), the
  two Carathéodory factors cancel so that every member collapses uniquely to `z ↦ z / (1 - z ^ 2)`
  (`Papers.arxiv_2305_16210.inClassK2_zero_one_logDerivNormalized_eq`), whose logarithmic
  derivative `(1 + z ^ 2) / (1 - z ^ 2)` stays strictly inside all ten Ma–Minda starlike domains
  beyond the Theorem 3.3 polynomial roots.
- **Formal disproofs (under standard Lean axioms, all ten subclasses)**:
  - `Papers.arxiv_2305_16210.thm2RadiusParabolic_lt_starlikeRadius_zero_one` &
    `Papers.arxiv_2305_16210.not_forall_thm2_parabolic_sharp`
  - `Papers.arxiv_2305_16210.thm2RadiusStarlikeOrder_lt_starlikeRadius_zero_one` &
    `Papers.arxiv_2305_16210.not_forall_thm2_starlikeOrder_sharp` (`0 ≤ α < 1`)
  - `Papers.arxiv_2305_16210.thm2RadiusLemniscate_lt_starlikeRadius_zero_one` &
    `Papers.arxiv_2305_16210.not_forall_thm2_lemniscate_sharp`
  - `Papers.arxiv_2305_16210.thm2RadiusExponential_lt_starlikeRadius_zero_one` &
    `Papers.arxiv_2305_16210.not_forall_thm2_exponential_sharp`
  - `Papers.arxiv_2305_16210.thm2RadiusCardioid_lt_starlikeRadius_zero_one` &
    `Papers.arxiv_2305_16210.not_forall_thm2_cardioid_sharp`
  - `Papers.arxiv_2305_16210.thm2RadiusSine_lt_starlikeRadius_zero_one` &
    `Papers.arxiv_2305_16210.not_forall_thm2_sine_sharp`
  - `Papers.arxiv_2305_16210.thm2RadiusLune_lt_starlikeRadius_zero_one` &
    `Papers.arxiv_2305_16210.not_forall_thm2_lune_sharp`
  - `Papers.arxiv_2305_16210.thm2RadiusRational_lt_starlikeRadius_zero_one` &
    `Papers.arxiv_2305_16210.not_forall_thm2_rational_sharp`
  - `Papers.arxiv_2305_16210.thm2RadiusNephroid_lt_starlikeRadius_zero_one` &
    `Papers.arxiv_2305_16210.not_forall_thm2_nephroid_sharp`
  - `Papers.arxiv_2305_16210.thm2RadiusSigmoid_lt_starlikeRadius_zero_one` &
    `Papers.arxiv_2305_16210.not_forall_thm2_sigmoid_sharp`
- **Valid cases formalized**: All ten subclasses are sharp at `(b, c) = (0, 0)`, and the four
  right-boundary subclasses `(iii)`, `(vi)`, `(ix)`, `(x)` are sharp when `b, c : ℝ` satisfy
  `|c| ≤ 1`, `|2 * b - c| ≤ 1`, and `0 ≤ c * (2 * b - c)` (`Theorem2Sharpness.lean`).

### 3. Theorem 3.3(vii) — Lune Radius Polynomial Sign Discrepancy (Eq. (3.22))

- **Statement in source (Theorem 3.3(vii), Eq. (3.22))**: The printed `S*_{\leftmoon}`
  radius polynomial for `InClassK2 b c` is:
  `(-2 + √2) + (-3 + √2)(m + n) r + (2(-7 + √2) + (-4 + √2) m n) r^2 + (-11 + √2)(m + n) r^3 +`
  `(-22 - 6 m n) r^4 - (9 + √2)(m + n) r^5 + (-2(5 + √2) - (2 + √2) m n) r^6 -`
  `(1 + √2)(m + n) r^7 - √2 r^8 = 0`.
- **Discrepancy and repair**: For all `m, n ≥ 0` and all `r ∈ [0, 1]`, the printed expression
  `Papers.arxiv_2305_16210.thm2PolyLunePrinted m n r` is strictly negative
  (`Papers.arxiv_2305_16210.thm2PolyLunePrinted_neg`), hence possesses no root in `[0, 1]`.
  Rearranging the proof's disc-containment inequality (Theorem 3.3(vii) proof) as right-hand side
  minus disc radius `≥ 0` and clearing the positive denominator
  `(1 + m r + r^2)(1 + n r + r^2)(1 - r^4)` yields the exact repaired polynomial
  `Papers.arxiv_2305_16210.thm2PolyLune` (`Theorem2.lean`), whose smallest positive root
  `thm2RadiusLune` gives the valid lower bound `thm2RadiusLune_le_starlikeRadius` and exact
  sharpness at `b = c = 0` (`starlikeRadius_lune_zero`).

### 4. Non-Emptiness and Sharpness Witness Formula Discrepancies

Four explicit rational witness definitions in `2022-RadiusEstimates-Meghna.tex` contain minor
imaginary-unit (`i`) or sign discrepancies, each formally verified in `WitnessErrata.lean`
(and in `Defs.lean`, `nonempty_inClassK1`, `nonempty_inClassK2`, and `nonempty_inClassK3` use
corrected `Complex.mccartyExtremal` constructions):

1. **Eq. (2.1) (`paperWitnessK1`)**: Printed as
   `z (1 + z^2) / ((1 - z^2)(1 - 2 b i z - z^2))`. Its second Taylor coefficient is `2 * I * b`
   rather than `2 * b` (`taylorCoeffZero_paperWitnessK1_two`), so `paperWitnessK1 1 ∉ InClassK1 1`
   (`not_inClassK1_paperWitnessK1_one`). Replaced by `Complex.mccartyExtremal 0 b` (`nonempty_inClassK1`)
   and `k1SharpRight` / `k1SharpZero` (`Theorem1.lean`).
2. **Eq. (2.3) (`paperWitnessK2`)**: Printed with factors `(1 - 2 c i z - z^2)` and
   `(1 - (4b - 2c) i z - z^2)`. Its second Taylor coefficient is `4 * I * b` rather than `4 * b`
   (`taylorCoeffZero_paperWitnessK2_two`), so `paperWitnessK2 (-1) (-1) ∉ InClassK2 (-1) (-1)`
   (`not_inClassK2_paperWitnessK2_neg_one`). Replaced by `nonempty_inClassK2` (`Defs.lean`) and
   `k2SharpRight` (`Theorem2Sharpness.lean`).
3. **Eq. (3.15) (`paperWitnessK1L`)**: Printed with an overall minus sign as
   `-z (1 - 2 b z + z^2) / (-1 + z^2)^2`, giving derivative `-1` at `0`
   (`deriv_paperWitnessK1L_zero`), hence failing normalization (`not_isNormalizedAnalytic_paperWitnessK1L`).
   Repaired by `k1SharpRight` (`Theorem1.lean`).
4. **Eq. (3.29) (`paperWitnessK2L`)**: Printed with negative middle-term signs
   `z (1 - 2 c z + z^2)(1 - (4b - 2c) z + z^2) / (1 - z^2)^3`, giving second Taylor coefficient
   `-4 * b` instead of `4 * b` (`taylorCoeffZero_paperWitnessK2L_two`), so
   `paperWitnessK2L (-1) (-1) ∉ InClassK2 (-1) (-1)` (`not_inClassK2_paperWitnessK2L_neg_one`).
   Repaired by `k2SharpRight` (`Theorem2Sharpness.lean`).

### 5. Additional Source Notes

- **Theorem 3.5 non-sharpness at `(b, c) = (1 / 3, 1)` (Theorem 3.5, Conclusion)**: Theorem 3.5
  states the radius equations (Eqs. (3.30)–(3.39)) without claiming `"All estimates are sharp."`
  while the Conclusion states that `"Several sharp radii estimates were determined"`. At
  `(b, c) = (1 / 3, 1)` (`‖1 / 3‖ ≤ 1`, `‖1‖ ≤ 1`, `‖2 * 1 - 3 * (1 / 3)‖ = 1 ≤ 1`, non-empty by
  `inClassK3_nonempty_one_third_one`), every member of `InClassK3 (1 / 3) 1` collapses to
  `z ↦ z / (1 - z)` (`inClassK3_one_third_one_logDerivNormalized_eq`), and all ten Theorem 3.5
  roots are strictly smaller than the actual starlike radii
  (`Papers.arxiv_2305_16210.thm3RadiusParabolic_lt_starlikeRadius_one_third_one` through
  `Papers.arxiv_2305_16210.thm3RadiusSigmoid_lt_starlikeRadius_one_third_one` in `Theorem2And3Refutation.lean`), whereas the six
  left-boundary estimates are sharp at `(b, c) = (0, 0)` (`Theorem3Sharpness.lean`).
- **Downstream results not formalized (depend on the Theorem 3.1 and Theorem 3.3 universal sharpness claims)**:
  Unconditional universal-sharpness claims for the affected subclasses/parameters (and for Theorem 3.5 at general `(b, c)`, corroborated as non-sharp at `(b, c) = (1 / 3, 1)` across all ten subclasses via `Papers.arxiv_2305_16210.thm3RadiusParabolic_lt_starlikeRadius_one_third_one` through `Papers.arxiv_2305_16210.thm3RadiusSigmoid_lt_starlikeRadius_one_third_one`) are omitted rather than wrapped conditionally; all sound lower bounds and all valid sharpness theorems (`b = 0`, `(b, c) = (0, 0)`, and valid real right-boundary regimes) are formally proved.
- **Coefficient convention (Section 2)**: At the start of Section 2, `A_b` is introduced with
  `|a_2| = 2b` (`0 ≤ b ≤ 1`), whereas Definitions 2.1–2.3 take `a_2 = 2b`, `f_2 = 4b`,
  `f_2 = 3b` for complex `|b| ≤ 1`; the formalization uses the latter definitions faithfully.
  Before Definition 2.2, `|f_2| < 4` is written instead of `|f_2| ≤ 4` (equality holds e.g. at
  `b = ±1`, `c = ±1`).
- **Display and caption typos inside proofs**: In the proof of Theorem 3.1(ii), the numerator is
  printed with `+4 \tilde{n} r^3` rather than `-4 \tilde{n} r^3`; in Theorem 3.1(vi) and
  Theorem 3.3(vi), the real-axis `z = \rho_6` sharpness displays copy-paste the `-i \rho_6`
  expressions (with `(1 - \rho_6^4)` in the denominator) rather than the `z = \rho_6` formulas
  analogous to Theorem 3.1(iii) and Theorem 3.3(iii); in Theorem 3.3(x), `\log` is omitted inside
  the absolute value and `+32 b \rho_{10}^3`, `+32 b \rho_{10}^5` carry `+` signs instead of `-`;
  and the Figure 2(a) caption (`K2b,c_SL.pdf`) prints `\rho_3 = 0.116675` (matching
  `thm2RadiusParabolic 2 2` rather than `thm2RadiusLemniscate 2 2 ≈ 0.097783`).

## Source & Attribution

- **Title**: *Constrained Radius Estimates Of Certain Analytic Functions*
- **Author(s)**: Meghna Sharma, Naveen Kumar Jain, Sushil Kumar
- **Copyright**: Copyright © 2023 Meghna Sharma, Naveen Kumar Jain, Sushil Kumar (retained under
  CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.16210v1 (`arXiv:2305.16210v1`); arXiv math.CV
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes)
  are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Inventory

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2305_16210/` | Root umbrella module exporting all paper modules |
| `Papers/arxiv_2305_16210/Defs.lean` | `InClassK1`, `InClassK2`, `InClassK3` (Definitions 2.1–2.3), Carathéodory factorizations (Eqs. (3.13), (3.26), (3.40)), disc bounds (Eqs. (3.12), (3.14), (3.27), (3.42)), non-emptiness |
| `Papers/arxiv_2305_16210/KernelBounds.lean` | Sign-flipped root lemmas, real-axis boundary criteria, generic disc-to-radius bridges |
| `Papers/arxiv_2305_16210/Theorem1.lean` | Theorem 3.1 polynomials, universal lower bounds, `b = 0` & real right-boundary sharpness |
| `Papers/arxiv_2305_16210/Theorem2.lean` | Theorem 3.3 polynomials, lune repair (`thm2PolyLunePrinted_neg`, Eq. (3.22)), universal lower bounds |
| `Papers/arxiv_2305_16210/Theorem2Sharpness.lean` | Theorem 3.3 `(0, 0)` & real right-boundary sharpness via `k2SharpRight` |
| `Papers/arxiv_2305_16210/Theorem3.lean` | Theorem 3.5 polynomials, root localization, and universal lower bounds |
| `Papers/arxiv_2305_16210/Theorem3Sharpness.lean` | Theorem 3.5 left-boundary sharpness at `(0, 0)` via `k3SharpZero` |
| `Papers/arxiv_2305_16210/WitnessErrata.lean` | Formal refutations of printed witness typos in Eqs. (2.1), (2.3), (3.15), and (3.29) |
| `Papers/arxiv_2305_16210/Theorem1Refutation.lean` | Boundary rigidity, non-vacuity witnesses, Cayley estimates, Theorem 3.1 `b = -1` refutations |
| `Papers/arxiv_2305_16210/Theorem1Interior.lean` | Interior Theorem 3.1(ii) refutation at `b = -1 / 2`, `α = 0` |
| `Papers/arxiv_2305_16210/Theorem2And3Refutation.lean` | Theorem 3.3 refutations at `(0, 1)` and Theorem 3.5 non-sharpness at `(1 / 3, 1)` (all 10 subclasses) |
| `## Formalization Notes` | Detailed mathematical notes on source discrepancies and formal disproofs |
