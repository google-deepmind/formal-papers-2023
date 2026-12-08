# Formalization of `arXiv:2307.02613`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Infinite affine, hyperbolic and Lorentzian Weyl groups with their associated Calogero models*
- **Author(s)**: Francisco Correa, Andreas Fring, Octavio Quintana
- **Copyright**: Copyright © 2023 Francisco Correa, Andreas Fring, Octavio Quintana (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.02613 (`arXiv:2307.02613v1`); DOI: https://doi.org/10.1088/1751-8121/ad1d8f; J. Phys. A: Math. Theor. 57 055203 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory formalizes the mathematical definitions, constructions, identities, orbit
formulas, polynomial invariant classifications, Calogero potential equivalences, and closed-form
partial sums of Correa–Fring–Quintana (`arXiv:2307.02613v1`, `LorentzianWeyl.tex`; published in
J. Phys. A: Math. Theor. 57 055203 (2024)) inside `namespace Papers.arxiv_2307_02613`.

All theorems and counterexamples are proved **under standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`), with zero `sorry`s and no custom axioms.
Several localized typographical and algebraic discrepancies in the printed equations are repaired
alongside verified counterexample theorems and downstream proofs; see
[Formalization Notes](#formalization-notes). In Section 5 (*Conclusions*), the authors explicitly leave open the
systematic generation of all hyperbolic/Lorentzian orbit representatives and closed-form summation
of those full orbit potentials, which correspond to the finite-level verified correspondences in
`CalogeroModels.lean`.

## Module Map

| Module | Paper Coverage | Main Contents |
| :--- | :--- | :--- |
| `Papers/arxiv_2307_02613/` | Umbrella | Re-exports all 10 formalization modules below. |
| `Papers/arxiv_2307_02613/Defs.lean` | §2 (`LorentzianWeyl.tex:72–141`) | `a2ExtCartanMatrix` (`det = -6`), cubic/eigenvalue spectrum, `3 + 4` Lorentzian `BilinForm` `lorentzianBilin7`, simple roots, Diophantine equation (`LorentzianWeyl.tex:126`), orthogonal `CoxeterSystem.lift` representation `a2ExtWeylRep`, and Coxeter elements `σ_{A2}, σ_{A3}, σ_{A4}, σ_{A12}, σ_a, σ_h, σ_L`. |
| `Papers/arxiv_2307_02613/FiniteAffineOrbits.lean` | §§2.1–2.2 (`LorentzianWeyl.tex:142–296`) | Finite Coxeter orbits and exact orders (`3`, `4`, `5`, `6`), integer unit `sigmaAUnit`, 4th-order affine recurrence (repaired from `LorentzianWeyl.tex:269`), closed-form polynomial/alternating orbit formula for all `k : ℤ`, and infinite order of `σ_a`. |
| `Papers/arxiv_2307_02613/HyperbolicOrbits.lean` | §2.3 (`LorentzianWeyl.tex:297–431`) | Integer unit `sigmaHUnit`, 5th-order recurrence, characteristic factorization, two-sided Lucas/trig closed-form orbit formula `sigmaH_zpow_eq_closed` for all `k : ℤ` (repaired from `LorentzianWeyl.tex:375–423`), infinite order of `σ_h`, and 4 verified counterexamples (`eq409`, `eq415`, `eq418`, `eq420`). |
| `Papers/arxiv_2307_02613/LorentzianOrbits.lean` | §2.4 (`LorentzianWeyl.tex:432–533`) | Integer unit `sigmaLUnit`, 5th-order recurrence, factorization `(X+1)(X^2-3X+1)(X^2+X+1)`, Lucas/Fibonacci/trig closed-form orbit formula `sigmaL_zpow_eq_closed` for all `k : ℤ`, shift identities (`LorentzianWeyl.tex:527`), infinite order of `σ_L`, and 7 verified counterexamples (`eq507`, `eq510`, `eq514`–`eq516`, `eq518`, `eq524`). |
| `Papers/arxiv_2307_02613/A3Lorentzian.lean` | §3 (`LorentzianWeyl.tex:534–643`) | `(A₃)_{-2}` Cartan matrix (`det = -8`), `4 + 4` Lorentzian `BilinForm` `lorentzianBilin8`, Diophantine equation (`LorentzianWeyl.tex:590`), bipartite Coxeter element `σ_{L'}`, Kostant identity (`LorentzianWeyl.tex:609`), characteristic polynomial, pairwise `π`-summed Coxeter angles, irrationality & infinite order of `σ_{L'}`, and counterexample `eq638_printed_counterexample`. |
| `Papers/arxiv_2307_02613/A3Invariants.lean` | §3.1 (`LorentzianWeyl.tex:644–656`) | Coordinate Weyl representation on `MvPolynomial (Fin 6) ℝ`, nonexistence of nonzero degree-1 invariants, uniqueness of the quadratic invariant `a3QuadInvariant` up to scaling, and counterexample `eq653_printed_counterexample`. |
| `Papers/arxiv_2307_02613/A3Eigenbasis.lean` | §3.1 (`LorentzianWeyl.tex:657–662`) | Complexified `(σ_{L'}, σ_-)` eigenbasis `a3EigVec` in `ℂ⁶`, linear independence and surjectivity, and vanishing of every odd-degree `(A₃)_{-2}` Weyl invariant (`a3Invariant_odd`). |
| `Papers/arxiv_2307_02613/A3DegFourInvariant.lean` | §3.1 (`LorentzianWeyl.tex:663–667`) | Eigenbasis formula for `I_2`, counterexample `eq665_printed_counterexample`, and degree-4 uniqueness theorem `a3Invariant_deg_four` (`I_4 ∈ ℝ · I_2^2`) certified via integer matrix inversion. |
| `Papers/arxiv_2307_02613/CalogeroAffine.lean` | §4, §4.1.1 (`LorentzianWeyl.tex:670–801`) | Weyl invariance of `calogeroKin`, coordinate reflection/Coxeter formulas + verified counterexamples (`eq684`, `eq693_694`, `eq695`), 9-orbit `affPot` `HasSum` evaluation, full `(A₂)_0` Weyl invariance, `q₅ → ±∞` Calogero limit, affine level-5 correspondence (`30` solutions + completeness), and verified counterexamples (`eq790_v122`, `eq792_v233`). |
| `Papers/arxiv_2307_02613/CalogeroModels.lean` | §§4.1.2–4.1.4 (`LorentzianWeyl.tex:802–940`) | Hyperbolic `32`-orbit level-5 correspondences (`30` for `q = 0` + `54` for `1 ≤ q ≤ 5`) & verified counterexamples (`eq820_v0233`, `eq822_v0334`), Lorentzian `39`-orbit level-3 correspondence (`77` solutions) & completeness, and trigamma/Euler-reflection partial sums + verified counterexamples (`eq914`, `eq919_938`). |

## Formalization Notes

Source: Francisco Correa, Andreas Fring, Octavio Quintana, *"Infinite affine, hyperbolic and
Lorentzian Weyl groups with their associated Calogero models"* (`arXiv:2307.02613v1`,
`LorentzianWeyl.tex`; published in J. Phys. A: Math. Theor. 57 055203 (2024)).
All discrepancies below are localized: every affected identity has a sharp corrected
version proved in `Papers/arxiv_2307_02613/`, paired with a `0`-`sorry` counterexample theorem
proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on the canonical
carriers of the paper. Line citations below refer to line numbers in `LorentzianWeyl.tex`.

### Verified Formula Repairs

1. **Hyperbolic `b_1^n(k)` coefficient (§2.3, `LorentzianWeyl.tex:409`)**:
   Printed `-τ_+ μ_-^3 / (3 √21) Λ_4^k` carries a spurious factor `1 / √21`; the true coefficient
   of `Λ_4^k` is `-τ_+ μ_-^3 / 3`.
   - Counterexample: `Papers.arxiv_2307_02613.eq409_printed_counterexample` (`k = 1, n = 1`).
   - Repaired theorem: `Papers.arxiv_2307_02613.sigmaH_zpow_eq_closed` (`HyperbolicOrbits.lean`).

2. **Hyperbolic `b_2^q(k)` coefficient (§2.3, `LorentzianWeyl.tex:415`)**:
   Printed `2 μ_- / √21 Λ_4^k` carries a spurious factor `1 / √21`; the true coefficient of
   `Λ_4^k` is `2 μ_-`.
   - Counterexample: `Papers.arxiv_2307_02613.eq415_printed_counterexample` (`k = 1, q = 1`).
   - Repaired theorem: `Papers.arxiv_2307_02613.sigmaH_zpow_eq_closed` (`HyperbolicOrbits.lean`).

3. **Hyperbolic `b_2^m(k)` coefficient (§2.3, `LorentzianWeyl.tex:418`)**:
   Printed `-μ_- / (3 √7) Λ_2^k` carries a spurious factor `1 / √21` (since `√(3 ⋅ 7) = √21`
   vs `√3`); the true coefficient of `Λ_2^k` is `-μ_- / √3`.
   - Counterexample: `Papers.arxiv_2307_02613.eq418_printed_counterexample` (`k = 1, m = 1`).
   - Repaired theorem: `Papers.arxiv_2307_02613.sigmaH_zpow_eq_closed` (`HyperbolicOrbits.lean`).

4. **Hyperbolic `b_2^n(k)` prefactor (§2.3, `LorentzianWeyl.tex:420`)**:
   Printed overall prefactor `-1 / 126` carries a spurious factor `1 / √21` (`-1 / (6 ⋅ 21)` vs
   `-1 / (6 √21)`).
   - Counterexample: `Papers.arxiv_2307_02613.eq420_printed_counterexample` (`k = 1, n = 1`).
   - Repaired theorem: `Papers.arxiv_2307_02613.sigmaH_zpow_eq_closed` (`HyperbolicOrbits.lean`).

5. **Lorentzian `c_{-2}^n(k)` sine sign (§2.4, `LorentzianWeyl.tex:507`)**:
   Printed `+ 10 sin(2πk/3 - π/6)` has the wrong sign on the trigonometric term; the true term is
   `- 10 sin(2πk/3 - π/6)` (giving `20 c_{-2}^n(1) = -40` vs printed `-20`).
   - Counterexample: `Papers.arxiv_2307_02613.eq507_printed_counterexample` (`LorentzianOrbits.lean`).
   - Repaired theorem: `Papers.arxiv_2307_02613.sigmaL_zpow_eq_closed` (`LorentzianOrbits.lean`).

6. **Lorentzian `c_{-1}^m(k)` sine sign (§2.4, `LorentzianWeyl.tex:510`)**:
   Printed `- 10 sin(2πk/3 - π/6)` has the wrong sign; the true term is `+ 10 sin(2πk/3 - π/6)`
   (giving `20 c_{-1}^m(1) = 20` vs printed `0`).
   - Counterexample: `Papers.arxiv_2307_02613.eq510_printed_counterexample` (`LorentzianOrbits.lean`).
   - Repaired theorem: `Papers.arxiv_2307_02613.sigmaL_zpow_eq_closed` (`LorentzianOrbits.lean`).

7. **Lorentzian `c_0^m(k)` Lucas/Fibonacci formula (§2.4, `LorentzianWeyl.tex:514`)**:
   Printed `4 (L_{2k} - 2) = F_k^2` omits the alternating sign `(-1)^k` on `2` and the factor `20`
   on `F_k^2`; the exact identity for `20 c_0^m(k)` is `4 (L_{2k} - 2 (-1)^k) = 20 F_k^2`.
   - Counterexample: `Papers.arxiv_2307_02613.eq514_printed_counterexample` (`k = 1`).
   - Repaired theorem: `Papers.arxiv_2307_02613.sigmaL_zpow_eq_closed` and
     `Papers.arxiv_2307_02613.lorCTilde_c0m_eq_fibSq` (`LorentzianOrbits.lean`).

8. **Lorentzian `c_0^n(k)` Lucas/Fibonacci formula (§2.4, `LorentzianWeyl.tex:515`)**:
   Printed `4 (L_{2k} - 3 L_{2k+1} + 1) = F_k F_{k-1}` omits `(-1)^k`, omits `20`, and swaps the
   Fibonacci right-hand side with the `c_0^p(k)` formula (`LorentzianWeyl.tex:516`); the exact
   identity for `20 c_0^n(k)` is `4 (L_{2k} - 3 L_{2k+1} + (-1)^k) = 20 F_k (F_k - 3 F_{k+1})`.
   - Counterexample: `Papers.arxiv_2307_02613.eq515_printed_counterexample` (`k = 1`).
   - Repaired theorem: `Papers.arxiv_2307_02613.sigmaL_zpow_eq_closed` and
     `Papers.arxiv_2307_02613.lorCTilde_c0n_eq_fib` (`LorentzianOrbits.lean`).

9. **Lorentzian `c_0^p(k)` Lucas/Fibonacci formula (§2.4, `LorentzianWeyl.tex:516`)**:
   Printed `4 (L_{2k-1} + 1) = F_k (F_k - 3 F_{k+1})` omits `(-1)^k`, omits `20`, and swaps the
   Fibonacci right-hand side with the `c_0^n(k)` formula (`LorentzianWeyl.tex:515`); the exact
   identity for `20 c_0^p(k)` is `4 (L_{2k-1} + (-1)^k) = 20 F_k F_{k-1}`.
   - Counterexample: `Papers.arxiv_2307_02613.eq516_printed_counterexample` (`k = 1`).
   - Repaired theorem: `Papers.arxiv_2307_02613.sigmaL_zpow_eq_closed` and
     `Papers.arxiv_2307_02613.lorCTilde_c0p_eq_fib` (`LorentzianOrbits.lean`).

10. **Lorentzian `c_1^m(k)` cosine phase (§2.4, `LorentzianWeyl.tex:518`)**:
    Printed `+ (10 / √3) cos(2πk/3 + π/6)` has `+ π/6` instead of `- π/6` (giving `20 c_1^m(1) = 0`
    vs printed `-5`).
    - Counterexample: `Papers.arxiv_2307_02613.eq518_printed_counterexample` (`LorentzianOrbits.lean`).
    - Repaired theorem: `Papers.arxiv_2307_02613.sigmaL_zpow_eq_closed` (`LorentzianOrbits.lean`).

11. **Lorentzian `c_2^n(k)` cosine phase (§2.4, `LorentzianWeyl.tex:524`)**:
    Printed `+ (10 / √3) cos(π/6 - 2πk/3)` has `- 2πk/3` instead of `+ 2πk/3` (giving
    `20 c_2^n(1) = -20` vs printed `-15`).
    - Counterexample: `Papers.arxiv_2307_02613.eq524_printed_counterexample` (`LorentzianOrbits.lean`).
    - Repaired theorem: `Papers.arxiv_2307_02613.sigmaL_zpow_eq_closed` (`LorentzianOrbits.lean`).

12. **Reality of `(A₃)_{-2}` Coxeter angles `θ₁, θ₆` (§3, `LorentzianWeyl.tex:638`)**:
    Printed `θ₁ = arcsec(-2 / √(3 + √3))` has `|-2 / √(3 + √3)| < 1`, corresponding to
    `cos² θ₁ = (3 + √3) / 4 > 1`, so `θ₁, θ₆` are complex rather than real (matching the
    hyperbolic eigenvalue pair `e^{±2 i θ₁} ∈ ℝ \ {±1}`).
    - Counterexample: `Papers.arxiv_2307_02613.eq638_printed_counterexample` (`A3Lorentzian.lean`).
    - Repaired theorem: `Papers.arxiv_2307_02613.a3CoxeterAngle_pair` (`A3Lorentzian.lean`).

13. **Quadratic `(A₃)_{-2}` Weyl invariant `I_2` (§3.1, `LorentzianWeyl.tex:653`)**:
    Printed `∑ x_i^2 + ∑ K_{ij} x_i x_j` includes an extra `∑ x_i^2` term and fails
    `σ_{-1}`-invariance (`3 ≠ 4` on `e₀`, i.e., `α_{-2}`, tested via `a3ExtCoordRefl 1`); the
    unique quadratic invariant up to scaling is `I_2(x) = ∑ K_{ij} x_i x_j`.
    - Counterexample: `Papers.arxiv_2307_02613.eq653_printed_counterexample` (`A3Invariants.lean`).
    - Repaired theorem: `Papers.arxiv_2307_02613.a3Invariant_deg_two` (`A3Invariants.lean`).

14. **Eigenbasis expansion of `I_2(w)` (§3.1, `LorentzianWeyl.tex:665`)**:
    Printed expression omits the fourth `-1`-eigenvector coordinate `w₄` (`v₄ = (0, 0, 0, 1, 0, -1)`),
    evaluating to `0` instead of `4` on `v₄`.
    - Counterexample: `Papers.arxiv_2307_02613.eq665_printed_counterexample` (`A3DegFourInvariant.lean`).
    - Repaired theorem: `Papers.arxiv_2307_02613.a3Invariant_deg_four` (`A3DegFourInvariant.lean`).

15. **Coordinate action `σ_{-2}(q)` (§4, `LorentzianWeyl.tex:684`)**:
    Printed `q₆ ↦ -q₅ - q₆`, `q₇ ↦ q₅ - q₇` swaps/mis-signs `q₆, q₇`; the exact reflection from
    `α_{-2} = (0, 0, 0; 1, 0, -1, 1)` is `q₆ ↦ -q₅ + q₇`, `q₇ ↦ q₅ + q₆`.
    - Counterexample: `Papers.arxiv_2307_02613.eq684_printed_counterexample` (`CalogeroAffine.lean`).
    - Repaired theorem: `Papers.arxiv_2307_02613.a2ExtSimpleRefl_coord_explicit` (`CalogeroAffine.lean`).

16. **Coordinate action `σ_h(q)` (§4, `LorentzianWeyl.tex:693–694`)**:
    Printed `q₄ ↦ q₁ - q₃ + q₄ - q₅` has `- q₅` instead of `+ q₅` in `σ_h⁻¹(q)`.
    - Counterexample: `Papers.arxiv_2307_02613.eq693_694_printed_counterexample` (`CalogeroAffine.lean`).
    - Repaired theorem: `Papers.arxiv_2307_02613.coxeter_coord_inv_explicit` (`CalogeroAffine.lean`).

17. **Coordinate action `σ_L(q)` (§4, `LorentzianWeyl.tex:695`)**:
    Printed `σ_L(q)` prints `- 2 q₅` instead of `+ 2 q₅` in `q₄` and inherits the `q₆, q₇`
    transposition/sign errors from `σ_{-2}(q)` (`LorentzianWeyl.tex:684`).
    - Counterexample: `Papers.arxiv_2307_02613.eq695_printed_counterexample` (`CalogeroAffine.lean`).
    - Repaired theorem: `Papers.arxiv_2307_02613.coxeter_coord_inv_explicit` (`CalogeroAffine.lean`).

18. **Affine level-5 term `v_{122}` (§4.1.1, `LorentzianWeyl.tex:790`)**:
    Printed `v_{122} = v₉(0) = v_{135}^-(1)` conflates `v₉(0) = v_{135}^+(1)` (`v_{100}`) with
    `v_{122} = v₁(-1) = v_{135}^-(1)`.
    - Counterexample: `Papers.arxiv_2307_02613.eq790_v122_printed_counterexample` (`CalogeroAffine.lean`).
    - Repaired theorem: `Papers.arxiv_2307_02613.aff_level5_correspondence` (`CalogeroAffine.lean`).

19. **Affine level-5 term `v_{233}` (§4.1.1, `LorentzianWeyl.tex:792`)**:
    Printed `v_{233} = v₇(2) = v_{235}^-(2)` mislabels `v₇(2) = v_{135}^-(2)` as `v_{235}^-(2)`.
    - Counterexample: `Papers.arxiv_2307_02613.eq792_v233_printed_counterexample` (`CalogeroAffine.lean`).
    - Repaired theorem: `Papers.arxiv_2307_02613.aff_level5_correspondence` (`CalogeroAffine.lean`).

20. **Hyperbolic level-5 term `v_{0233}` (§4.1.2, `LorentzianWeyl.tex:820`)**:
    Printed `v_{0233} = v_{235}^-(2) = γ_4^{-3}` mislabels the rational form as `v_{235}^-(2)`;
    `γ_4^{-3}` equals `v_{0233} = v_{135}^-(2)`.
    - Counterexample: `Papers.arxiv_2307_02613.eq820_v0233_printed_counterexample` (`CalogeroModels.lean`).
    - Repaired theorem: `Papers.arxiv_2307_02613.hyp_level5_q0_correspondence` (`CalogeroModels.lean`).

21. **Hyperbolic level-5 term `v_{0334}` (§4.1.2, `LorentzianWeyl.tex:822`)**:
    Printed `v_{0334} = v_{235}^-(3) = γ_1^{-3}` uses the wrong orbit representative; the correct
    orbit term is `γ_2^{-3}`.
    - Counterexample: `Papers.arxiv_2307_02613.eq822_v0334_printed_counterexample` (`CalogeroModels.lean`).
    - Repaired theorem: `Papers.arxiv_2307_02613.hyp_level5_q0_correspondence` (`CalogeroModels.lean`).

22. **Second partial sum `V(q)` (§4.1.4, `LorentzianWeyl.tex:914`)**:
    Printed `Ψ((q₂ - q₁) / (q₄ + q₅ + q₆ - q₇))` has `q₂ - q₁` instead of `q₃ - q₁`.
    - Counterexample: `Papers.arxiv_2307_02613.eq914_printed_counterexample` (`CalogeroModels.lean`).
    - Repaired theorem: `Papers.arxiv_2307_02613.hasSum_partialSum2` (`CalogeroModels.lean`).

23. **Combined partial sums `V₁(q)` and `V₂(q)` (§4.1.4, `LorentzianWeyl.tex:919–938`)**:
    Printed formulas omit the coupling constant `g` throughout and print `(-q₁ + q₃ - 7 q₅) q₇`
    instead of `(-q₁ + q₃ - q₅) q₇` in the denominator polynomial
    `(q₁ - q₃ + q₅)(q₁ - q₃ + 2 q₄ + q₅ + q₆ - q₇)`.
    - Counterexample: `Papers.arxiv_2307_02613.eq919_938_printed_counterexample` (`CalogeroModels.lean`).
    - Repaired theorems: `Papers.arxiv_2307_02613.hasSum_partialSum_V1`, `hasSum_partialSum_V1_factored`,
      `hasSum_partialSum_V2`, and `hasSum_partialSum_V1_add_V2` (`CalogeroModels.lean`).

### Minor Typographical & Notational Notes

* §2.2, `LorentzianWeyl.tex:269`: prints `b_\nu^\mu(k - 3)` as a single-letter typo for
  `a_\nu^\mu(k - 3)` (`sigmaAUnit_recurrence` in `FiniteAffineOrbits.lean`,
  `sigmaAMat_recurrence` in `Defs.lean`).
* §2.3, `LorentzianWeyl.tex:340`: prints `bc_{-1}^q(0)` as a typo for `b_{-1}^q(0)`.
* §2.3, `LorentzianWeyl.tex:426`: prints the symbol `\mu_\pm` twice instead of `\varphi_\pm`
  for the second pair `\sqrt{2\sqrt{21} \pm 3}`.
* §3, `LorentzianWeyl.tex:575`: prints nine entries `(0, 0, 1, -1, 0; 0, 0, 0, 0)` for
  `(A₃)_{-2}` simple root `α₃` (one extra `0` before the semicolon; `a3ExtSimpleRoot` in
  `A3Lorentzian.lean` uses the `4 + 4` root `(0, 0, 1, -1; 0, 0, 0, 0)`).
* §3, `LorentzianWeyl.tex:639`: omits `=` before `\operatorname{arcsec}`.
* §4.1.2, `LorentzianWeyl.tex:855`: prose mentions "35 up to level 5", whereas the tables at
  `LorentzianWeyl.tex:816–853` list `32` distinct Coxeter orbit representatives `γ_1..γ_{32}`
  (`hypReps_pairwise_distinct_up_to_neg` in `CalogeroModels.lean`).
