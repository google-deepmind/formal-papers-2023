# On two-term hypergeometric recursions with free lower parameters (`arXiv:2305.00626v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *On two-term hypergeometric recursions with free lower parameters*
- **Author(s)**: John M. Campbell, Paul Levrie
- **Copyright**: Copyright © 2023 John M. Campbell, Paul Levrie (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.00626 (`arXiv:2305.00626v2`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope

This formalization covers all definitions, two-term hypergeometric recurrences, series acceleration identities, and special-value series evaluations in `arXiv:2305.00626v2` (Sections 2–5), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Section 2 (Motivating results and background)**: All ten motivating series identities (Equations (4)–(13)) and Ramanujan's series (Equation (14)), derived via the general acceleration theorems of Section 4.
- **Section 3 (A Zeilberger-based series acceleration method)**: P-recursive sequences (`IsPRecursive`), Markov--WZ pairs (Definition 3.1, `IsMarkovWZPair`), Zeilberger difference telescoping, and general step-1 and step-2 series acceleration theorems (`hasSum_twoTermRecurrence_of_tendsto_g2`, `tsum_twoTermRecurrence_of_tendsto_g2`, `hasSum_twoTermRecurrence_step2`, `tsum_twoTermRecurrence_step2`).
- **Section 4.1 (`(a)_k (b)_k / (n)_k^2`, rate `1/4`)**: Theorem 4.1 (`tsum_poch_two_div_sq_rec`), general acceleration (`hasSum_poch_two_div_sq_accel`, `tsum_poch_two_div_sq_accel`), Examples 4.2–4.10 (including Ramanujan's `4/π`, Guillera's `π^2/4`, Chu–Zhang's `6G`, `3 ln 2`, and algebraic multiples of `1/π` and `√2`, `√3`), and the shifted variant `(a)_k (b)_k / ((k + n) (n)_k^2)` (Equation (26)) with Example 4.11 (`16384 √2 / (105 π)`).
- **Section 4.2 (`(a)_k (b)_k / ((n)_k (2 n)_k)`, rate `4/27`)**: Theorem 4.12 (`familyTwo_recurrence`), general acceleration (`familyTwo_acceleration`), and Examples 4.13–4.20.
- **Section 4.3 (`(a)_k (b)_k / ((n)_k (3 n)_k)`, rate `27/256`)**: Examples 4.21–4.23 (`hasSum_rate_27_256_quarter`, `hasSum_rate_27_256_half`, `hasSum_rate_27_256_sixth`).
- **Section 4.4 (`(a)_k (b)_k / ((2 n)_k (3 n)_k)`, rate `108/3125`)**: Examples 4.24–4.26 (`hasSum_rate_108_3125_half`, `hasSum_rate_108_3125_third`, `hasSum_rate_108_3125_quarter`).
- **Section 4.5 (`(a)_k (b)_k / ((n)_k (a + n)_k)`, rate `1/4`)**: Theorem 4.27 (`tsum_poch_two_div_add_rec`), general acceleration (`tsum_poch_two_div_add_accel`), and Examples 4.28–4.31 (including the `{}_2 F_1(1/4)` evaluation for `(4/3) · 2^(1/3)` in Equation (9)).
- **Section 4.6 (`(a)_k (b)_k / ((n)_k (a + 2 n)_k)`, rate `4/27`)**: Theorem 4.32 (`familySix_recurrence`), general acceleration (`familySix_acceleration`), and Examples 4.33–4.35.
- **Section 4.7 (`(a)_k (b)_k / ((2 n)_k (a + n)_k)`, rate `4/27`)**: Certified recurrences, accelerations, and Examples 4.36–4.38 (`45 √2`, `320 π / (9 √3)`, `28 · 2^(1/3)`).
- **Section 4.8 (`(-1)^k (a)_k (b)_k / ((a + n + 1)_k (b + n + 1)_k)`, rate `-1/4`)**: Theorem 4.39 (`alternatingPochSum_step2_recurrence`), general step-2 acceleration (`hasSum_alternatingPochSum_accel`), and Examples 4.40–4.43 (including Lupaș' series for `18G`).
- **Section 4.9 (`(a)_k^3 / (n)_k^3`, rate `-1/27`)**: Step-2 recurrence `f(n) = g_1(n) + g_2(n) f(n + 2)` (Equation (34), `tsum_poch_cubed_step2_recurrence`), general acceleration (`hasSum_poch_cubed_accel`), and Examples 4.44–4.45 (Amdeberhan's `24 ζ(3)` and `567 ζ(3)`).
- **Section 5 (Conclusion)**: The two `{}_4 F_3(1)` recurrences (`genHypergeom_four_three_cubed_step2`, `genHypergeom_four_three_cubed_shift_x`), Mohammed's `ζ(3)` series (`hasSum_mohammed_apery`), Wedeniwski's `-8 ζ(3)` series (`hasSum_wedeniwski_apery`), the symmetric `{}_3 F_2(1)` recurrence (`genHypergeom_three_two_half_shift_y`), and the two concluding series for `√2 / 2` (`hasSum_concluding_sqrt2_div_two`) and `π^2 / 2` (`hasSum_concluding_pi_sq_div_two`).

## File Map

| File | Contents |
|:--- |:--- |
| `Papers/arxiv_2305_00626/` | Top-level module re-exporting all formalization modules |
| `Papers/arxiv_2305_00626/Pochhammer.lean` | Pochhammer symbols, Chu-style ratios, `{}_p F_q`, and Gamma reflection values |
| `Papers/arxiv_2305_00626/Acceleration.lean` | P-recursive sequences, Markov--WZ pairs (Def. 3.1), Zeilberger telescoping, and series acceleration |
| `Papers/arxiv_2305_00626/SeedEvaluations.lean` | Gauss `{}_2 F_1(1)` theorem, contiguous evaluations, and classical seed sums |
| `Papers/arxiv_2305_00626/CatalanKummerSeeds.lean` | Integral representations for Catalan's constant `G` and Kummer's `{}_2 F_1(-1)` evaluation |
| `Papers/arxiv_2305_00626/RateQuarter.lean` | Sections 4.1 & 4.5: rate `1/4` recursions, accelerations, and Examples 4.2–4.11, 4.28–4.31 |
| `Papers/arxiv_2305_00626/RateFourTwentySeventh.lean` | Section 4.2: rate `4/27` recursion, acceleration, and Examples 4.13–4.20 |
| `Papers/arxiv_2305_00626/RateFourTwentySeventhFamilies.lean` | Sections 4.6 & 4.7: rate `4/27` recursions, accelerations, and Examples 4.33–4.38 |
| `Papers/arxiv_2305_00626/HigherRates.lean` | Sections 4.3 & 4.4: rates `27/256` and `108/3125` accelerations and Examples 4.21–4.26 |
| `Papers/arxiv_2305_00626/AlternatingRates.lean` | Sections 4.8 & 4.9: rates `-1/4` and `-1/27` step-2 accelerations and Examples 4.40–4.45 |
| `Papers/arxiv_2305_00626/ConcludingEvaluations.lean` | Section 5: `{}_4 F_3(1)` and `{}_3 F_2(1)` recurrences and concluding `ζ(3)`, `√2`, and `π^2` series |
