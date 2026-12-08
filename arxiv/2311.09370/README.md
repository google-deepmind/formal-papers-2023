# On Correlation Bounds Against Polynomials (`arXiv:2311.09370`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *On correlation bounds against polynomials* by Peter Ivanov, Liam Pavlovic,
and Emanuele Viola (`arXiv:2311.09370`, CCC 2023) under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *On correlation bounds against polynomials*
- **Author(s)**: Peter Ivanov, Liam Pavlovic, Emanuele Viola
- **Copyright**: Copyright © 2023 Peter Ivanov, Liam Pavlovic, Emanuele Viola (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.09370 (`arXiv:2311.09370v1`); CCC 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This package formalizes all sections (§§1–8) of `arXiv:2311.09370` in `namespace Papers.arxiv_2311_09370`,
building on Boolean function analysis and Razborov polynomial approximations from `Cslib` and
`CslibFrontier` together with shared textbook theory in
`PaperLib.Combinatorics.BooleanFunction.SymmetricCorrelation`:

1. **Counterexample to the CHHLZ conjecture (§2, Theorem 9)**: balanced `Tribes` is `(n - O(log^2 n))`-resilient
   (Lemma 11) yet admits low-degree polynomial approximations of correlation `1 - o(1)` via
   Razborov's `orApprox` construction (Lemma 12), refuting Conjecture 8 (`not_chhlzConjecture`).
2. **Exact optimality of symmetric quadratics for modular exponential sums (§§3–5, Theorem 5)**:
   using directional derivatives `p_y(x) = p(x) + p(x ⊕ y)`, directional contributions `c_y(p)`,
   graph-degree/handshaking parity bounds, and independent-set restrictions (Lemmas 28–33,
   Theorem 21, Lemmas 22–24), symmetric quadratic polynomials maximize `C_φ(p)` among all quadratic
   polynomials over `𝔽_2` for every angle `φ ∈ ℝ` (`quadratic_modCorr_main`,
   `quadratic_symmetric_maximizes_modCorr_all_angles`, proving Conjecture 2 for `d = 2`).
3. **Correlation of quadratic polynomials with Boolean `Mod_m` (§6, Theorem 6)**: discrete Fourier
   expansion (Proposition 36, Claims 37–38, Lemma 39) and Gaussian phase evaluation of `E_φ(e^2)`
   (Lemma 40, Corollary 41) yield tight upper bounds `(1 + o(1)) ψ(n, m)` for all odd `m ≥ 3`
   (Item 1), exact symmetric optimality for all odd `m ≥ 3` when `n ≡ m, 3m (mod 4m)` (Item 2),
   and strict superiority of non-symmetric quadratics over all symmetric quadratics along
   arithmetic progressions of `n` for odd `m ≥ 3` (Item 3).
4. **Correlation bounds for symmetric degree-`d` polynomials (§7, Theorem 42)**: Lucas binomial
   periodicity modulo `2^δ` and modular Hamming-weight equidistribution establish
   `C_φ(s) ≤ 2 m d · (cos(π / (2 m d)))^n` for every symmetric degree-`d` polynomial `s` and
   angle `φ = 2π k / m` (`Odd m`).
5. **Structured cubic polynomials lose to quadratics (§8, Theorem 44)**: analyzing directional
   derivatives of `e^3 + q` (`q` quadratic) and Dickson/quadratic bias bounds (Fact 47,
   Propositions 48–49, Lemmas 45–46) proves `C_φ(e^3 + q) ≤ (3 / 4) max_{s ∈ {0, e^1, e^2, e^2+e^1}} C_φ(s)`
   for every angle `φ` with `|sin φ| ≠ |cos φ|` (including all odd-modulus angles `2π k / m`).

## Module Structure

- `Papers/arxiv_2311_09370/`: top-level umbrella module exporting the formalization.
- `Papers/arxiv_2311_09370/Defs.lean`: core definitions (`BoolPoly`, `modExp`, `modCorr`, `bmodFunc`,
  `bmodCorr`, `esymmPoly`, `vPhi`, `polyDeriv`, `contrib`), Conjectures 2 & 8, Claim 19, Example 4,
  and angle symmetries (§§1, 3).
- `Papers/arxiv_2311_09370/CHHLZCounterexample.lean`: Lemma 11, Lemma 12, and Theorem 9 (§2).
- `Papers/arxiv_2311_09370/SymmetricQuadratic.lean`: Proposition 14, Claim 16, Lemma 17, Theorem 5
  Items 1(a)–(c), Corollary 20, and restriction operators (§§3–5.1).
- `Papers/arxiv_2311_09370/RestrictedParity.lean`: Claim 34 and Lemmas 28–31 (§5.1).
- `Papers/arxiv_2311_09370/LowDegreeIndep.lean`: Lemmas 32–33 and Theorem 21 (§5.1).
- `Papers/arxiv_2311_09370/QuadraticOptimality.lean`: Lemmas 22–24, Theorem 5, and all-angle
  Conjecture 2 for `d = 2` (§5).
- `Papers/arxiv_2311_09370/BooleanModCorrelation.lean`: Proposition 36, Claims 37–38, and Lemma 39 (§6.1).
- `Papers/arxiv_2311_09370/BooleanModItems12.lean`: Lemma 40, Corollary 41, and Theorem 6 Items 1–2 (§6.2).
- `Papers/arxiv_2311_09370/BooleanModItem3.lean`: Theorem 6 Item 3, combined Theorem 6, Section 7
  equidistribution claim (Claim 43), and Theorem 42 (§§6.3, 7).
- `Papers/arxiv_2311_09370/StructuredCubic.lean`: Fact 47, Propositions 48–49, and Lemmas 45–46 (§8.1–8.2).
- `Papers/arxiv_2311_09370/StructuredCubicMain.lean`: Theorem 44 and odd-modulus corollary (§8).

## Main Results

| Paper Statement | Lean Declaration (`namespace Papers.arxiv_2311_09370`) |
| :--- | :--- |
| Conjecture 2 (`d = 2`, all `φ ∈ ℝ`) | `quadratic_symmetric_maximizes_modCorr_all_angles` |
| Example 4 (`C_φ(0)`, `C_φ(e^1)`, `C_{2π/3}(BMod_3)`) | `modCorr_zero`, `modCorr_e1`, `half_le_modCorr_bmodFunc_three` |
| Theorem 5 (`thm:main-general`) | `quadratic_modCorr_main` |
| Theorem 6 (`thm:boolean-theorem-modm`) | `boolean_modm_main` (`boolean_modm_item1`, `boolean_modm_item2`, `boolean_modm_item3`) |
| Theorem 9 (`thm:counterex-CHLLZ`) | `counterexample_chhlz`, `not_chhlzConjecture` |
| Theorem 21 (`thm:c(p)-upper-bound`) | `expect_norm_contrib_le_of_not_e2_add_linear` |
| Theorem 42 (`thm:symm_corr_mod3`) | `symm_poly_modCorr_le` |
| Theorem 44 (`thm:symm_deg3_part_loses`) | `symm_deg3_part_loses`, `symm_deg3_part_loses_mod_m` |

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** `Papers.arxiv_2311_09370.SymmetricMaximizesModCorrelationConjecture` (Conjecture 2, defined as a `Prop`; proved for `d = 2` across all angles in `Papers.arxiv_2311_09370.quadratic_symmetric_maximizes_modCorr_all_angles`) and `Papers.arxiv_2311_09370.CHHLZConjecture` (Conjecture 8, defined as a `Prop` and disproved in `Papers.arxiv_2311_09370.not_chhlzConjecture`).

## Formalization Notes

During formalization of `arXiv:2311.09370` (`corr_may17.tex`), six minor local statement details were
clarified with paired counterexamples and sharp statements under standard Lean axioms, leaving all
main conclusions intact:

1. **Constant `+ 1` shift invariance (`Theorem 5(1)(d)`, `corr_may17.tex:407`; `Theorem 5(2)`, `corr_may17.tex:412`; `Lemma 22`, `corr_may17.tex:1076`; `Lemma 24`, `corr_may17.tex:1109`)**:
   Since `C_φ(p + 1) = ‖-E_φ(p)‖ = C_φ(p)` (`Papers.arxiv_2311_09370.modCorr_add_constPoly`),
   `e^2 + 1` and `1` attain the same correlation as `e^2` and `0` while differing as functions
   (`Papers.arxiv_2311_09370.modCorr_const_shift_witness`). Both the up-to-constant-shift
   exclusion (`Papers.arxiv_2311_09370.modCorr_quadratic_le_of_high_angle`,
   `Papers.arxiv_2311_09370.modCorr_quadratic_le_of_low_angle`) and the constant-free
   specialization `p 0 = 0` (`Papers.arxiv_2311_09370.modCorr_quadratic_le_of_high_angle_zero_const`)
   are proved.
2. **All-ones exponent in `Lemma 17(4)` (`corr_may17.tex:974`) and general `cos φ` base in `Corollary 20` (`corr_may17.tex:1045`)**:
   In Lemma 17(4) for `w(y) = n` and `n ≡ 3 (mod 4)`, `c_y(e^2 + e^1) = +(cos φ)^n` matching
   Theorem 5(1)(c) rather than the unpowered `+\gamma` (`Papers.arxiv_2311_09370.contrib_e2_add_e1_three_ne_unpowered_cos`,
   repaired in `Papers.arxiv_2311_09370.contrib_e2_of_weight_eq_odd`). Similarly, in Corollary 20
   for odd `n`, the additive term under the square root is `(cos φ / 2)^n` matching Theorem 5(1)(b)–(c)
   rather than `1 / 4^n` (`Papers.arxiv_2311_09370.odd_max_symm_modCorr_pi_div_two_ne_inv_four_pow`,
   repaired in `Papers.arxiv_2311_09370.max_symmetric_quadratic_modCorr`).
3. **Endpoint `φ = π / 2` in `Lemma 33` (`corr_may17.tex:1247, 1574`)**:
   At `φ = π / 2`, `sin φ - cos φ = 1`, so `(1 - (σ - γ)) v_φ(*^n) = 0` while `c(0, *^n) = 2^{-n} > 0`
   (`Papers.arxiv_2311_09370.low_degree_loses_all_pi_div_two_counterexample`). The literal factor
   `1 - (σ - γ)` holds on the open interval `(π / 4, π / 2)` (`Papers.arxiv_2311_09370.low_degree_loses_all_lt_pi_div_two`),
   and `1 - (σ - γ) / 2` holds on all of `(π / 4, π / 2]` (`Papers.arxiv_2311_09370.low_degree_loses_all`),
   yielding Theorem 21 (`Papers.arxiv_2311_09370.expect_norm_contrib_le_of_not_e2_add_linear`) on
   the full half-open interval `(π / 4, π / 2]`.
4. **Zero-frequency factor in `Proposition 36` (`corr_may17.tex:1700`)**:
   In the discrete Fourier expansion of `Corr(p, BMod_m)`, the `k = 0` residue offset `(1 / m - b)`
   multiplies `Real(E_0(p)) = 𝔼_x (-1)^{p(x)}` rather than standing as an unmultiplied constant
   (`Papers.arxiv_2311_09370.bmodCorr_three_one_ne_literal_prop32`; exact identity in
   `Papers.arxiv_2311_09370.bmodCorr_eq_sum_re_modExp`), which still has magnitude at most
   `|1 / m - b|` and leaves Lemma 39 (`Papers.arxiv_2311_09370.abs_bmodCorr_sub_re_domAngle_le`)
   and Theorem 6 unchanged.
5. **Residue split `m mod 4` in `Theorem 6(3)` (`corr_may17.tex:478` vs. `corr_may17.tex:2020-2021`)**:
   As noted in the proof text (`corr_may17.tex:2020-2021`), the `(n - 1)`-variable non-symmetric
   improvement takes the form `x_1 + s'(x_2, ..., x_n)` when `m ≡ 3 (mod 4)` (`Papers.arxiv_2311_09370.boolean_modm_item3_mod4_eq_3`)
   and `s'(x_2, ..., x_n)` without `x_1` when `m ≡ 1 (mod 4)` (for `m ≡ 1 (mod 4)`, adding `x_1`
   shrinks the modulus `|(1 - ω^{ℓ_1})/2| = (cos(π / (4m)) - sin(π / (4m))) / √2` below `1 / √2`
   rather than merely flipping the dominant real part negative, which would not affect `|Re(...)|`:
   `Papers.arxiv_2311_09370.boolean_modm_item3_literal_x1_counterexample`,
   `Papers.arxiv_2311_09370.boolean_modm_item3_five_counterexample`; unified all-odd-`m` theorem
   in `Papers.arxiv_2311_09370.boolean_modm_item3`).
6. **Boundary `w(y) < n`, Fact-47 exponent, and `|sin φ| ≠ |cos φ|` in Section 8 (`Lemmas 45–46` and `Theorem 44`, `corr_may17.tex:2084-2124`)**:
   In Lemma 45(1), the bound `(|σ|^{w(y)} + |γ|^{w(y)}) / 2` requires `w(y) < n` so `V_0` is
   nonempty (`Papers.arxiv_2311_09370.e3_even_allOnes_counterexample`); in Lemma 45(2), applying
   Fact 47 (`2^{-(m_0 - 1) / 2}` on `m_0 = n - w(y)` variables) gives `2^{-(n - w(y) - 1) / 2}`
   (`Papers.arxiv_2311_09370.e3_odd_exponent_counterexample`); and in Lemma 46, `‖c_y(e^3 + q)‖`
   satisfies the same Lemma-45 upper bound rather than pointwise `≤ ‖c_y(e^3)‖`
   (`Papers.arxiv_2311_09370.cubic_symmetric_wins_literal_counterexample`; sharp unified bound in
   `Papers.arxiv_2311_09370.norm_contrib_e3_add_quadratic_le`). Because the odd-weight sum
   `2^{-n} ∑_{y ∈ O} 2^{-(n - w(y) - 1) / 2}` has base `(1 + 1 / √2) / 2`, at `|sin φ| = |cos φ|`
   (`φ = π / 4`) and `n = 8k + 2` one has `C_{π/4}(e^3) = C_{π/4}(0) = max_{s} C_{π/4}(s)`
   (`Papers.arxiv_2311_09370.e3_modCorr_pi_div_four_eq_max_quad`,
   `Papers.arxiv_2311_09370.not_symm_deg3_part_loses_at_pi_div_four`), whereas for every angle
   `φ` with `|sin φ| ≠ |cos φ|` (including all odd-modulus angles `2π k / m`), Theorem 44 holds
   with factor `3 / 4` (`Papers.arxiv_2311_09370.symm_deg3_part_loses`,
   `Papers.arxiv_2311_09370.symm_deg3_part_loses_mod_m`).
